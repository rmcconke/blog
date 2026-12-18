# Local-only editor for the site: markdown on the left, rendered page on the right.
# Run with ./edit.sh. Never deployed: _editor/ is ignored by Jekyll and the server
# binds to 127.0.0.1 only.
require "jekyll"
require "jekyll/commands/serve/servlet"
require "webrick"
require "json"

ROOT = File.expand_path("..", __dir__)
# Build output lives outside the synced folder, so it is not copied around on every save.
DEST = File.expand_path("~/.cache/blog-editor/_site")
PORT = Integer(ENV.fetch("EDIT_PORT", "4010"))
PAGES = %w(index.md research.md mentoring.md teaching.md writing.md merch.md about.md).freeze

def editable_files
  PAGES.select { |f| File.file?(File.join(ROOT, f)) } +
    Dir.children(File.join(ROOT, "_posts")).grep(/\.md\z/).sort.reverse.map { |f| "_posts/#{f}" }
end

# Build state, updated after every (re)build.
$build = { "count" => 0, "urls" => {} }
Jekyll::Hooks.register :site, :post_write do |site|
  urls = {}
  (site.pages + site.posts.docs).each { |d| urls[d.relative_path] = d.url }
  $build = { "count" => $build["count"] + 1, "urls" => urls }
end

options = Jekyll.configuration(
  "source" => ROOT, "destination" => DEST, "watch" => true, "serving" => true,
  "incremental" => false, "livereload" => false
)
site = Jekyll::Site.new(options)
Jekyll::Commands::Build.build(site, options)
Jekyll::Commands::Build.watch(site, options) # returns at once because "serving" is set

def json(res, obj, status = 200)
  res.status = status
  res["Content-Type"] = "application/json"
  res["Cache-Control"] = "no-store"
  res.body = JSON.generate(obj)
end

server = WEBrick::HTTPServer.new(
  BindAddress: "127.0.0.1", Port: PORT, JekyllOptions: options,
  AccessLog: [], Logger: WEBrick::Log.new($stderr, WEBrick::Log::WARN)
)
server.mount("/", Jekyll::Commands::Serve::Servlet, DEST, WEBrick::Config::FileHandler)

server.mount_proc("/__edit/api") do |req, res|
  case [req.request_method, req.path]
  when ["GET", "/__edit/api/state"]
    json(res, "files" => editable_files, "build" => $build["count"], "urls" => $build["urls"])
  when ["GET", "/__edit/api/file"]
    path = req.query["path"].to_s
    next json(res, { "error" => "not an editable file" }, 403) unless editable_files.include?(path)

    res["Content-Type"] = "text/plain; charset=utf-8"
    res["Cache-Control"] = "no-store"
    res.body = File.binread(File.join(ROOT, path))
  when ["POST", "/__edit/api/file"]
    # Refuse cross-site requests (a page on another site posting to localhost).
    origin = req["Origin"]
    next json(res, { "error" => "bad origin" }, 403) unless origin.nil? || ["http://127.0.0.1:#{PORT}", "http://localhost:#{PORT}"].include?(origin)
    next json(res, { "error" => "expected JSON" }, 415) unless req.content_type.to_s.start_with?("application/json")

    data = JSON.parse(req.body.to_s.force_encoding("UTF-8"))
    path = data["path"].to_s
    next json(res, { "error" => "not an editable file" }, 403) unless editable_files.include?(path)

    content = data["content"].to_s
    file = File.join(ROOT, path)
    current = File.binread(file)
    # The file changed on disk since the editor loaded it (e.g. edited elsewhere): don't overwrite.
    next json(res, { "error" => "file changed on disk since you opened it" }, 409) if current != data["base"].to_s.b

    changed = current != content.b
    File.binwrite(file, content) if changed
    json(res, "saved" => changed, "build" => $build["count"])
  else
    json(res, { "error" => "not found" }, 404)
  end
end

server.mount("/__edit", WEBrick::HTTPServlet::FileHandler, File.join(__dir__, "page"))

$stdout.sync = true
trap("INT") { server.shutdown }
trap("TERM") { server.shutdown }
puts "\nEditor running at http://127.0.0.1:#{PORT}/__edit/   (Ctrl+C to stop)\n\n"
server.start

# Editing locally

    ./edit.sh

Then open http://127.0.0.1:4010/__edit/ (the script prints the URL).

Pick a page, edit the markdown on the left, press Ctrl+S (or Save). The file
is written exactly as typed, the site rebuilds, and the real rendered page on
the right reloads at the same scroll position. Edits made to the files
elsewhere (e.g. by Claude) also trigger a rebuild. If a file changed on disk
after you opened it, Save refuses rather than overwrite it; press Reload file.

- Local only: the server listens on 127.0.0.1, and `_editor/`, `edit.sh` and
  this file are excluded from the site build, so nothing here is deployed.
- First run downloads Ruby (the same build GitHub Actions uses) and the gems
  into `vendor/` (gitignored). Later runs start in a few seconds.
- Use another port with `EDIT_PORT=4011 ./edit.sh`.
- Nothing is committed: review and push as usual.

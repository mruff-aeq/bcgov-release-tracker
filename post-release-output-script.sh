# Every table's PR list is read from a local git clone of its repo (see
# ensure_clone in post-release-watch.sh). bcgov/lear is big and used by SIX
# tables (whole repo + five queue_services/*), so clone it ONCE into a shared
# dir and pass it via REPO_CLONE_DIR to each lear invocation only (the var is
# scoped to a single repo, so it must NOT be exported around the other repos).
# stdout is the report HTML, so mktemp's path is captured into the var (not
# printed). Removed at the end; the other repos use their own private clones.
LEAR_CLONE_DIR="$(mktemp -d)"
lear_watch() { REPO_CLONE_DIR="$LEAR_CLONE_DIR" ./post-release-watch.sh "$@"; }

echo '<!DOCTYPE html>'
echo '<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Post-release | BC Gov Release Reports</title><link rel="stylesheet" href="../report.css"></head>'
echo '<body data-report="post">'
echo "<h1>Post-Release Report (PRs that have been pushed into TEST this release cycle)</h1>"
echo "<p>Generated: $(TZ='America/Vancouver' date '+%A, %B %-d, %Y at %-I:%M %p %Z')</p>"

# bcgov/lear (whole repo)
echo "<!-- bcgov/lear -->"
echo "<h2>"
echo "bcgov/lear"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-api-cd.yml bcgov/lear test-release --html
echo "</pre>"
echo "<hr>"

# bcgov/business-filings-ui
echo "<!-- bcgov/business-filings-ui -->"
echo "<h2>"
echo "bcgov/business-filings-ui"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 cd.yml bcgov/business-filings-ui test-release --html
echo "</pre>"
echo "<hr>"

# bcgov/business-create-ui
echo "<!-- bcgov/business-create-ui -->"
echo "<h2>"
echo "bcgov/business-create-ui"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 cd.yml bcgov/business-create-ui test-release --html
echo "</pre>"
echo "<hr>"

# bcgov/business-edit-ui
echo "<!-- bcgov/business-edit-ui -->"
echo "<h2>"
echo "bcgov/business-edit-ui"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 cd.yml bcgov/business-edit-ui test-release --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui (web/business-registry-dashboard)
echo "<!-- bcgov/business-ui web/business-registry-dashboard -->"
echo "<h2>"
echo "bcgov/business-ui (web/business-registry-dashboard)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 business-registry-ui-cd.yaml bcgov/business-ui test-release --in-dirs=web/business-registry-dashboard --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui apps — one table per web/<app>, each deployed by its own CD
# workflow (push on web/<app>/**) and filtered with --in-dirs=web/<app>. Repo
# Versions / Repo CD key = the full path web/<app> (bulletKeys in report-view.js).
# business-dashboard-ui (separate repo) is deprecated: CD manual-only since its
# PR 321, the dashboard now lives in web/business-dashboard here.

# bcgov/business-ui (web/corps)
echo "<!-- bcgov/business-ui web/corps -->"
echo "<h2>"
echo "bcgov/business-ui (web/corps)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 corps-cd.yaml bcgov/business-ui test-release --in-dirs=web/corps --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui (web/coops)
echo "<!-- bcgov/business-ui web/coops -->"
echo "<h2>"
echo "bcgov/business-ui (web/coops)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 coops-cd.yaml bcgov/business-ui test-release --in-dirs=web/coops --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui (web/person-roles)
echo "<!-- bcgov/business-ui web/person-roles -->"
echo "<h2>"
echo "bcgov/business-ui (web/person-roles)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 person-roles-cd.yaml bcgov/business-ui test-release --in-dirs=web/person-roles --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui (web/registry-home)
echo "<!-- bcgov/business-ui web/registry-home -->"
echo "<h2>"
echo "bcgov/business-ui (web/registry-home)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 registry-home-cd.yaml bcgov/business-ui test-release --in-dirs=web/registry-home --html
echo "</pre>"
echo "<hr>"

# bcgov/business-ui (web/business-dashboard)
echo "<!-- bcgov/business-ui web/business-dashboard -->"
echo "<h2>"
echo "bcgov/business-ui (web/business-dashboard)"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 business-dashboard-cd.yaml bcgov/business-ui test-release --in-dirs=web/business-dashboard --html
echo "</pre>"
echo "<hr>"

# bcgov/lear queue_services — one table per child dir (excluding common), shown
# last so the whole-lear table above keeps its original first position. Each is
# deployed by its own CD workflow and filtered with --in-dirs=queue_services/
# <child> so the table denotes only the PRs that changed that component.

# bcgov/lear (queue_services/business-bn)
echo "<!-- bcgov/lear queue_services/business-bn -->"
echo "<h2>"
echo "bcgov/lear (queue_services/business-bn)"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-bn-cd.yml bcgov/lear test-release --in-dirs=queue_services/business-bn --html
echo "</pre>"
echo "<hr>"

# bcgov/lear (queue_services/business-digital-credentials)
echo "<!-- bcgov/lear queue_services/business-digital-credentials -->"
echo "<h2>"
echo "bcgov/lear (queue_services/business-digital-credentials)"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-digital-credentials-cd.yml bcgov/lear test-release --in-dirs=queue_services/business-digital-credentials --html
echo "</pre>"
echo "<hr>"

# bcgov/lear (queue_services/business-emailer)
echo "<!-- bcgov/lear queue_services/business-emailer -->"
echo "<h2>"
echo "bcgov/lear (queue_services/business-emailer)"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-emailer-cd.yml bcgov/lear test-release --in-dirs=queue_services/business-emailer --html
echo "</pre>"
echo "<hr>"

# bcgov/lear (queue_services/business-filer)
echo "<!-- bcgov/lear queue_services/business-filer -->"
echo "<h2>"
echo "bcgov/lear (queue_services/business-filer)"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-filer-cd.yml bcgov/lear test-release --in-dirs=queue_services/business-filer --html
echo "</pre>"
echo "<hr>"

# bcgov/lear (queue_services/business-pay)
echo "<!-- bcgov/lear queue_services/business-pay -->"
echo "<h2>"
echo "bcgov/lear (queue_services/business-pay)"
echo "</h2>"
echo "<pre>"
lear_watch 6 business-pay-cd.yml bcgov/lear test-release --in-dirs=queue_services/business-pay --html
echo "</pre>"
echo "<hr>"

# Done with lear's tables — drop the shared clone.
rm -rf "$LEAR_CLONE_DIR"

# Repo Versions
echo "<!-- repo versions -->"
echo "<h2>"
echo "Repo Versions"
echo "</h2>"
echo "<ul>"
echo "  <li><strong>business-edit-ui</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-edit-ui/main/package.json      | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>business-filings-ui</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-filings-ui/main/package.json   | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>business-create-ui</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-create-ui/main/package.json    | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/business-registry-dashboard</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/business-registry-dashboard/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/corps</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/corps/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/coops</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/coops/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/person-roles</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/person-roles/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/registry-home</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/registry-home/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/business-dashboard</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/business-ui/refs/heads/main/web/business-dashboard/package.json | jq -r .version)</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>legal-api</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/legal-api/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-bn</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/queue_services/business-bn/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-digital-credentials</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/queue_services/business-digital-credentials/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-emailer</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/queue_services/business-emailer/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-filer</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/queue_services/business-filer/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-pay</strong>"
echo "    <ul>"
echo "      <li>$(curl -fsSL https://raw.githubusercontent.com/bcgov/lear/refs/heads/main/queue_services/business-pay/pyproject.toml | grep -E '^version' | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')</li>"
echo "    </ul>"
echo "  </li>"
echo "</ul>"
echo "<hr>"

# Repo CD — static map of each component to its CD workflow on GitHub.
echo "<!-- repo cd -->"
echo "<h2>"
echo "Repo CD"
echo "</h2>"
echo "<ul>"
echo "  <li><strong>business-edit-ui</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-edit-ui/actions/workflows/cd.yml\">https://github.com/bcgov/business-edit-ui/actions/workflows/cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>business-filings-ui</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-filings-ui/actions/workflows/cd.yml\">https://github.com/bcgov/business-filings-ui/actions/workflows/cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>business-create-ui</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-create-ui/actions/workflows/cd.yml\">https://github.com/bcgov/business-create-ui/actions/workflows/cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/business-registry-dashboard</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/business-registry-ui-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/business-registry-ui-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/corps</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/corps-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/corps-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/coops</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/coops-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/coops-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/person-roles</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/person-roles-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/person-roles-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/registry-home</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/registry-home-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/registry-home-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>web/business-dashboard</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/business-ui/actions/workflows/business-dashboard-cd.yaml\">https://github.com/bcgov/business-ui/actions/workflows/business-dashboard-cd.yaml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>legal-api</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-api-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-api-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-bn</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-bn-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-bn-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-digital-credentials</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-digital-credentials-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-digital-credentials-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-emailer</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-emailer-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-emailer-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-filer</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-filer-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-filer-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "  <li><strong>queue_services/business-pay</strong>"
echo "    <ul>"
echo "      <li><a href=\"https://github.com/bcgov/lear/actions/workflows/business-pay-cd.yml\">https://github.com/bcgov/lear/actions/workflows/business-pay-cd.yml</a></li>"
echo "    </ul>"
echo "  </li>"
echo "</ul>"
echo "<hr>"
# Miscellaneous business-ui — every PR across the whole monorepo (no --in-dirs),
# for spotting changes outside the normal release protocol. Bounded by the
# registry dashboard's CD workflow. Deliberately not a Repo Versions / Repo CD
# entry, and its heading doesn't match bulletKeysFor in index.html.
echo "<!-- bcgov/business-ui miscellaneous -->"
echo "<h2>"
echo "Miscellaneous business-ui"
echo "</h2>"
echo "<pre>"
./post-release-watch.sh 6 business-registry-ui-cd.yaml bcgov/business-ui test-release --html
echo "</pre>"
echo "<hr>"

echo '<script src="../report-view.js"></script>'
echo '</body></html>'

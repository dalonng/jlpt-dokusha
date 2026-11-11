# List available commands.
default:
    @just --list

# Install locked TypeSpec dependencies.
install:
    npm --prefix jlpt-spec ci

# Check TypeSpec definitions without emitting files.
check:
    npm --prefix jlpt-spec run check

# Generate the HTML Viewer, OpenAPI, and model diagrams.
doc:
    npm --prefix jlpt-spec run doc

# Generate documentation and serve the Viewer locally (Ctrl-C to stop).
view: doc
    @echo 'TypeSpec Viewer: http://127.0.0.1:8080/typespec-program.html'
    python3 -m http.server 8080 --bind 127.0.0.1 --directory docs/viewer

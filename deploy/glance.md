# Glance widget

`glance-widget.yml` is a `custom-api` widget showing note counts and the five
most recently updated notes. It reads `/api/nors/summary`.

1. Copy the list item from `glance-widget.yml` into the `widgets:` list of a
   small column in your Glance config, and adjust the indentation to match.
2. Replace `notes.example.com` with your hostname.
3. Keep `url:` on `127.0.0.1:8090`. Glance has to run on the same host as
   PocketBase, and the public proxy must return 404 for that path (see
   [access-caddy.md](access-caddy.md)).
4. Restart Glance.

# Optional Nginx redirects (manual, separate from static deployment)

The shipped menu/index.html already redirects /menu/ and /menu/index.html to the homepage #menu section using a relative meta refresh, including on GitHub Pages and with JavaScript disabled. No Nginx change is required.

If an HTTP redirect is preferred after review, back up the existing Petit Marché HTTPS server configuration, then add these exact locations INSIDE that site's existing HTTPS server block (not another site's block):

```nginx
location = /menu { return 302 "/#menu"; }
location = /menu/ { return 302 "/#menu"; }
location = /menu/index.html { return 302 "/#menu"; }
```

Use temporary 302 redirects initially. The #menu fragment is sent in Location for the browser to follow. Keep the static fallback file for GitHub Pages and rollback. Validate with `sudo nginx -t` before `sudo systemctl reload nginx`; inspect Location with `curl -I https://petitmarcheflagstaff.com/menu/`. If validation fails, restore the backed-up config and do not reload. To undo, restore the original config, test, and reload. No server/configuration changes have been made during this task.

# Hugo Baseplate

Build your own Hugo theme without starting from scratch.
Baseplate loads your styles and scripts,
adds page metadata for search and social sharing, and sets up your favicons.
Write your content in Markdown and add your own design.
Baseplate includes default layouts, or you can supply your own.

## Installation

Initialize the site's module, if needed:

```sh
hugo mod init example.com/my-site
```

Import Baseplate in `hugo.yaml`:

```yaml
module:
  imports:
    - path: github.com/razor-x/hugo-baseplate
```

After selecting a published version with `hugo mod get`,
vendor it to keep the site self-contained:

```sh
hugo mod vendor
```

## Create your first page

Set your site's name, language, and published URL in `hugo.yaml`:

```yaml
title: My Site
locale: en-US
baseURL: https://example.com/
```

Baseplate provides the minimal layouts Hugo needs, so you can add pages right away.
For example, create your homepage at `content/_index.md`:

```markdown
---
title: Home
description: Welcome to my site.
---

Welcome to my site.
```

Run `hugo server` and open the local URL to see your homepage.

To add navigation above your content, create `layouts/_partials/header.html`:

```html
<header>
  <nav><a href="/">Home</a></nav>
</header>
```

To add a shared footer below your content, create `layouts/_partials/footer.html`:

```html
<footer>
  <p>Made with Hugo Baseplate.</p>
</footer>
```

To add your own content to the page's `<head>`,
create `layouts/_partials/head-extra.html`.
For example:

```html
<meta name="author" content="Your Name">
```
Baseplate includes these files on every page that uses its layout.

## Customize your pages

Baseplate's `home.html` and `single.html` layouts show the page title and content.
The `list.html` layout also links to the pages in a section, taxonomy, or term.
Hugo uses `all.html` as a fallback. It shows the title and content.

To change just the homepage, create `layouts/home.html` and define the `main` block:

```html
{{ define "main" }}
  {{ .Content }}
{{ end }}
```

This omits the heading but keeps the surrounding `<main>` element, header, and footer.
See the [example homepage](example/layouts/home.html) for a custom layout that also displays the page description.

To provide a description for pages without their own, set it in `hugo.yaml`:

```yaml
params:
  description: Welcome to my site.
```

For right-to-left text, set `direction: rtl` in Hugo's configuration for that language.
For example, set `languages.ar.direction` to `rtl` for Arabic.

To suggest a color for the browser's interface, set `params.theme.color`:

```yaml
params:
  theme:
    color: "#123456"
```

Add these settings to your existing `params` block rather than creating a second one.

## Adding styles and scripts

Put your CSS and JavaScript files under `assets/`,
then list them in `hugo.yaml` in the order you want them loaded.
Organize files however you prefer.
Add as many files as you need; paths are relative to `assets/`:

```yaml
params:
  css:
    - css/main.css
    - nav/menu.css
  js:
    - js/main.js
    - nav/toggle.js
```

To style the main content area, add a class in `hugo.yaml` and target it in your CSS:

```yaml
params:
  mainClass: container
```

To style an individual page differently,
add body classes to that page's front matter:

```yaml
---
title: About me
classes:
  - about
---
```

Want to use a library alongside your own styles or scripts?
Add its URL to `params.remoteCss` or `params.remoteJs`.
Hugo downloads it during the build and publishes it with your site,
so visitors fetch it from your site rather than a third-party CDN.
Remote styles load before your own styles,
letting you customize a library's appearance.
The [example](example) uses Pico CSS and jQuery this way.

Production builds fingerprint assets with content hashes for cache busting,
so you can use long-lived cache headers while ensuring changed assets get new URLs.
During local development with `hugo server`,
Baseplate requests readable versions of remote libraries.
The local URL includes the remote hostname and path, as in `/cdn.example.com/lib/main.js`.
If the URL has a query string, Baseplate uses Hugo's generated filename in the same directory
so different versions don't overwrite each other.
If a remote asset references a source map, Baseplate downloads and serves that map with the asset.

You can also use Hugo template expressions in your local CSS and JavaScript, for example,
to share a configured color between your site and its stylesheet.
Local JavaScript runs as a browser module;
use `remoteJs` for libraries that provide browser globals,
as jQuery does in the example.

Hugo minifies local CSS and JavaScript before fingerprinting them in production builds by default.
To keep your local assets unminified, disable minification in `hugo.yaml`:

```yaml
params:
  minify: false
```
Local CSS and JavaScript stay unminified during development with `hugo server`.
Remote assets are unchanged.
This uses Hugo's built-in minifier and does not generate source maps.

For files you simply want to publish unchanged, put them under `static/`.

## Adding a favicon

Place your icon at `assets/img/favicon.svg`, `assets/img/favicon.png`, or both.
Baseplate adds the browser icon links to every page automatically.

## Example

The [`example`](example) directory is a minimal site using Baseplate as a local Hugo module.
With Hugo and Go installed, build it with:

```sh
cd example
hugo
```

## Development and Testing

### Quickstart

With Hugo, Go, and [just](https://just.systems/) installed, run:

```sh
git clone https://github.com/razor-x/hugo-baseplate.git
cd hugo-baseplate
just build
```

The example uses the module from your local checkout.
`just build` fails on Hugo warnings, just as it does in CI.
Run `just watch` to preview changes in your browser.

### Source code

The [source code] is hosted on GitHub.
Clone the project with

```sh
git clone https://github.com/razor-x/hugo-baseplate.git
```

[source code]: https://github.com/razor-x/hugo-baseplate

### Requirements

[Hugo] and [Go].

[Hugo]: https://gohugo.io
[Go]: https://go.dev

## Contributing

Please submit and comment on bug reports and feature requests.

To submit a patch:

1. Fork it (https://github.com/razor-x/hugo-baseplate/fork).
2. Create your feature branch (`git checkout -b my-new-feature`).
3. Make changes.
4. Commit your changes (`git commit -am 'Add some feature'`).
5. Push to the branch (`git push origin my-new-feature`).
6. Create a new Pull Request.

## License

This Hugo module plugin is licensed under the MIT license.

## Warranty

This software is provided by the copyright holders and contributors "as is" and
any express or implied warranties, including, but not limited to, the implied
warranties of merchantability and fitness for a particular purpose are
disclaimed. In no event shall the copyright holder or contributors be liable for
any direct, indirect, incidental, special, exemplary, or consequential damages
(including, but not limited to, procurement of substitute goods or services;
loss of use, data, or profits; or business interruption) however caused and on
any theory of liability, whether in contract, strict liability, or tort
(including negligence or otherwise) arising in any way out of the use of this
software, even if advised of the possibility of such damage.

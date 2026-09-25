require "./base"
require "./svelte"

module LuneCLI
  module Scaffolds
    ecr_resource SvelteKitPackage, "package.json", "./templates/sveltekit/package.ecr"
    ecr_resource SvelteKitViteConfig, "vite.config.js", "./templates/sveltekit/vite.config.ecr"
    ecr_resource SvelteKitConfig, "svelte.config.js", "./templates/sveltekit/svelte.config.ecr"
    ecr_resource SvelteKitJSConfig, "jsconfig.json", "./templates/sveltekit/jsconfig.ecr"
    ecr_resource SvelteKitAppHtml, "src/app.html", "./templates/sveltekit/app.html.ecr"
    ecr_resource SvelteKitLayout, "src/routes/+layout.svelte", "./templates/sveltekit/layout.svelte.ecr"
    ecr_resource SvelteKitPage, "src/routes/+page.svelte", "./templates/sveltekit/page.svelte.ecr"

    # SvelteKit renders `src/app.html` itself, so the shared Vite `index.html` is omitted.
    resource_group SvelteKit, SvelteKitPackage, SvelteKitViteConfig, SvelteKitConfig, SvelteKitJSConfig, SvelteKitAppHtml, SvelteKitLayout, SvelteKitPage, StyleCSS, LuneLogo, SvelteLogo
  end
end

# sv

Everything you need to build a Svelte project, powered by [`sv`](https://github.com/sveltejs/cli).

## Creating a project

If you're seeing this, you've probably already done this step. Congrats!

```sh
# create a new project
npx sv create my-app
```

To recreate this project with the same configuration:

```sh
# recreate this project
pnpm dlx sv@1.1.1 create --template minimal --types ts --add prettier eslint tailwindcss="plugins:none" enhanced-img sveltekit-adapter="adapter:cloudflare+cfTarget:workers" ai-tools="ide:claude-code,other,vscode+delivery:plugin+tools:mcp,svelte-code-writer,svelte-core-bestpractices,svelte-file-editor+mcpSetup:remote" --install pnpm ./
```

## Adding features

Add features to your project with `sv add`:

```sh
npx sv add
```

For example, to add Tailwind CSS:

```sh
npx sv add tailwindcss
```

## Developing

Once you've created a project and installed dependencies with `npm install` (or `pnpm install` or `yarn`), start a development server:

```sh
npm run dev

# or start the server and open the app in a new browser tab
npm run dev -- --open
```

## Building

To create a production version of your app:

```sh
npm run build
```

You can preview the production build with `npm run preview`.

## Docker deployment

The Deploy workflow publishes `ghcr.io/skycryptwebsite/skycrypt-maintenance-page`
for both `linux/amd64` and `linux/arm64`. Docker automatically selects the matching
architecture when pulling the image.

After merging deployment changes into `main`, wait for the Deploy workflow to
successfully publish `ghcr.io/skycryptwebsite/skycrypt-maintenance-page:main`, then
pull the updated image and redeploy. Existing tags are not updated until the
workflow completes.

To verify the published architectures:

```sh
docker buildx imagetools inspect ghcr.io/skycryptwebsite/skycrypt-maintenance-page:main
```

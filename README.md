# Adapton Observatory

**Explore the space and time of computation.**

Adapton Observatory is an interactive, programmable environment for exploring incremental computation: write and run
[Fumola](https://fumola.org/) programs in the browser, and explore the demanded computation graphs and histories they
leave behind, in three dimensions. It is meant to become a common visual language for Adapton across languages and
implementations: histories from any implementation that agrees with
[adapton-consensus](https://github.com/Adapton/adapton-consensus) (Fumola, [adapton-rs](https://github.com/Adapton/adapton-rs),
[adapton-ml](https://github.com/Adapton/adapton-ml), and future ones), visualized by programs written in Fumola.

The project brief, with its mission, principles and phases, is [docs/BRIEF.md](docs/BRIEF.md).

## Three projects

| | | |
|---|---|---|
| [Fumola](https://github.com/Adapton/fumola) | a language with Adapton execution semantics, its wasm runtime, and a language for programming visualizations | the runtime the Observatory runs |
| [adapton-consensus](https://github.com/Adapton/adapton-consensus) | the shared representation of computational histories, and the agreement of the implementations on them | the format the Observatory reads |
| Adapton Observatory | executing, visualizing, inspecting, replaying and comparing computations | this repository |

## Status

**Phase 1, independence: under way.** The Observatory is Fumola's Web Play, extracted
([its first commit](https://github.com/Adapton/adapton-observatory/commits/main) is Web Play unchanged), running on its
own: no site navigation, its own name, its own deployment, the Fumola runtime pinned. Everything Web Play did still
works: editing and running Fumola, the library beside the editor, keeping state between runs, scenes in three
dimensions, outlines and events.

Next, from the brief: **Phase 2**, loading histories from all three implementations in the consensus format, with a
default visualization; **Phase 3**, Fumola programs that visualize a history from any implementation; **Phase 4**,
comparing histories, where they agree and where they diverge.

## The Fumola runtime

[`fumola-runtime.json`](fumola-runtime.json) pins a version of the Fumola wasm runtime that Fumola's own Pages workflow
built and published (on its `gh-pages` branch, under `v/HASH/`). [`tools/fetch-runtime.sh`](tools/fetch-runtime.sh)
copies it into `site/runtime/`; nothing is built here. A new Fumola is a new pin.

## Running it locally

```
tools/fetch-runtime.sh
python3 -m http.server -d site 8790
```

then open http://localhost:8790/. Scenes need WebGL.

## Deployment

[`pages.yml`](.github/workflows/pages.yml) deploys `site/` with the pinned runtime to GitHub Pages on every push to
`main`. The intended address is https://observatory.adapton.org.

## License

Apache-2.0, as Fumola. three.js (r160) and its OrbitControls, in `site/vendor/`, are MIT-licensed (their headers).

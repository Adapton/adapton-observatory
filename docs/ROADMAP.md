# Roadmap

What each phase of the [brief](BRIEF.md) takes, from what the code does now. Revised as the work goes.

## Phase 1, independence: done (2026-12-13)

Web Play extracted unchanged (the repository's first commit), then: no site navigation, its own identity, links to the
related projects, the Fumola runtime pinned (`fumola-runtime.json`), and its own Pages deployment. Live at
https://adapton.github.io/adapton-observatory/; https://observatory.adapton.org once its DNS record exists.

Still to check by eye in a browser with WebGL: the 3D scenes and the crossfader for paired scenes.

## Phase 2, interoperability: how a history becomes a scene

**How a scene reaches the screen today.** A Fumola program's result is a scene when it is a record with `objects` and
`outline` fields (`sceneOf` in `site/index.html`; the shape is `fumola/system/webPlay`'s, with `Adapton.Scene` and
`Adapton.Outline` types). Fumola code lays the graph out (the scene objects carry positions); the page only draws what
it is given, and shows the events, outline and objects in its side panels. A pair (`#[examplePair]`) is two such scenes
and their node diff, drawn in one canvas with a crossfader.

**So a consensus history should enter as Fumola data, not as a JavaScript structure.** The plan:

1. **Read a consensus history into Fumola** (a Fumola pull request): a `fumola_wasm` entry point that parses the
   consensus JSON (adapton-consensus's shape: Fumola's `IntoJSON`, `{ "events", "nodes", "edges" }`) into Fumola's own
   `PeekInfo.History` value, the type Fumola programs already read their own histories as (`A.peekHistory()`). Values
   and thunk bodies arrive as text, as each producer printed them; identities (node ids, edge ids, meta-times) as
   Fumola's own.
2. **A default visualization, in Fumola**: a library function from a `PeekInfo.History` to a scene (`objects`,
   `outline`), using what the history alone says (nodes by name and version, edges, the event order for playback), so
   any conforming history is a scene with no producer-specific code.
3. **Loading in the page**: open a file, or a URL (for example a consensus run's artifact), validate it as the consensus
   shape, hand it to the runtime, and run the default visualization over it.
4. **Fixtures**: one history each from Fumola, adapton-rs and adapton-ml for adapton-consensus's merge sort experiment
   (they agree item for item, which makes them a good first test: one scene, three sources).

Kept apart, as the brief asks: the history (from the producer), the layout and scene objects (from a Fumola program),
and the playback state (the page's).

## Phase 3, programmable visualization

With histories as Fumola data, a visualization is a Fumola function from a history to a scene. The default one is the
first; specialized ones can read names, levels and the shapes of particular algorithms (the merge sort's `CL`, `CR`,
`orec1` thunks, for example). The demonstration in the brief: one Fumola visualization applied to the Rust and the
OCaml history of the same experiment.

## Phase 4, comparative exploration

The paired-scene machinery (two scenes, their node diff, the crossfader) is the starting point. adapton-consensus's
comparator already finds where two histories first differ; the same alignment can drive a coordinated playback.

## Open questions, from the brief, with what is known

- **The minimal common representation** is adapton-consensus's: events, node versions and edges, with Fumola's
  identities; values and thunk bodies as producer text.
- **How histories enter the runtime**: step 1 above.
- **A visualization program's own history** is the instance's history; the observed one is a value it was handed.
  Keeping them apart is natural if the observed history is data, never replayed into the graph.

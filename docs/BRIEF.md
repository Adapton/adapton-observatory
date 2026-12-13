# Adapton Observatory — Project Brief

*(Matthew Hammer, 2026-12-13. The repository was created as Adapton/adapton-observatory.)*

## Identity

- Project name: Adapton Observatory
- Short name: Observatory
- Proposed repository: Adapton/observatory
- Proposed website: https://observatory.adapton.org
- Tagline: Explore the space and time of computation.
- Interactive playback component: Replayground

## Mission

Adapton Observatory is an interactive, programmable environment
for exploring the space and time of incremental computation.

It provides a common visual language for understanding Adapton
across programming languages and implementations.

Users can write and execute Fumola programs, load computational
histories from any conforming Adapton implementation, explore
demanded computation graphs in three dimensions, navigate their
histories, and examine how computations respond to change.

## Starting point

Extract and evolve the existing Web Play application from:

https://github.com/Adapton/fumola/tree/main/pages/web-play

Current deployment:
https://fumola.org/web-play/

Also examine the existing Replayground implementation:

https://github.com/Adapton/fumola/tree/main/replayground-www

Preserve the existing functionality wherever practical.
This is an evolution of working software. Avoid unnecessary
rewrites.

## Organizational independence

Create a standalone project within the Adapton GitHub
organization.

- Independent repository.
- Independent deployment and release lifecycle.
- Independent visual identity.
- Full-window application interface.
- Remove dependencies on Matthew Hammer's personal website
  navigation and the surrounding Fumola website navigation.
- Retain appropriate links to related projects.

Fumola remains a central dependency and capability, while
Observatory serves the broader Adapton ecosystem.

## Architectural foundation

Three projects have distinct responsibilities:

1. Fumola
   https://github.com/Adapton/fumola

   A programming language with Adapton execution semantics,
   an executable Wasm runtime, and a language for programming
   computational visualizations.

2. Adapton Consensus
   https://github.com/Adapton/adapton-consensus

   The shared representation and agreement about computational
   histories across implementations.

3. Adapton Observatory
   https://github.com/Adapton/observatory (proposed)

   An interactive environment for executing, visualizing,
   inspecting, replaying, and comparing computations.

Inspect the current adapton-consensus repository before making
decisions about data formats. Treat its actual conventions and
fixtures as authoritative.

## Implementation-independent input

Observatory must be able to load JSON computational histories
produced by any implementation conforming to the standard
established by adapton-consensus.

Initial implementations include:

- Fumola
- adapton-rs
- adapton-ml

Future implementations should work through the same interface.

A conforming producer should not need to know anything about
Three.js, browser rendering, spatial layout, or Observatory's
internal representation.

Keep the distinction between:

- Computational history.
- Spatial layout.
- Visual representation.
- Interactive playback state.

Do not require producers to emit visualization-specific data
to participate in the ecosystem.

## Fumola has two roles

### 1. A language for producing computations

Preserve the existing Web Play programming experience:

- Edit and execute Fumola source.
- Execute locally using the Wasm runtime.
- Preserve optional interpreter state between runs.
- Support incremental re-execution.
- Explore resulting computations and their histories.
- Render existing Fumola-generated scenes.

### 2. A language for programming visualization

This is a central architectural goal.

Users should be able to write Fumola programs that describe
how to visualize a computational history, regardless of which
implementation originally produced it.

For example:

    adapton-rs computation
        → consensus JSON history
        → Fumola visualization program
        → 3D scene
        → interactive exploration

The same should work for adapton-ml, Fumola itself, and other
conforming implementations.

Investigate how existing Fumola scene, outline, history, and
WebPlay abstractions can support this separation.

Provide useful default visualizations so that loading a
history does not require writing a visualization program.

Allow specialized Fumola programs to exploit knowledge of
particular algorithms, naming conventions, data structures,
and computational patterns.

Ultimately, users should be able to program their own
instruments for observing incremental computation.

## Three principal activities

### Play

Write, edit, and execute Fumola programs interactively.

Explore their results, demanded computation graphs, and
execution histories.

### Replay

Load a recorded computational history from any conforming
Adapton implementation.

Navigate and inspect the computation through space and time.

Preserve and develop the Replayground concept, including:

- Three-dimensional graph visualization.
- Timeline navigation.
- Forward and backward playback.
- Event inspection.
- Node and edge inspection.
- Node versions and computational identities.
- Signaling, repair, reuse, and realignment.
- Coordination between spatial views, outlines, and events.

### Compare

Explore relationships and differences between computational
histories.

Potential comparisons include:

- Different Adapton implementations.
- Different naming strategies.
- Different algorithms.
- Different input edits.
- Different demand patterns.
- From-scratch execution and incremental repair.
- Different visualization programs applied to one history.

Investigate existing Web Play support for paired scenes and
crossfading before designing additional comparison mechanisms.

The consensus project provides a particularly useful foundation
for understanding where histories agree and where they diverge.

## Design principles

- Computation histories are first-class data.
- Visualization is programmable.
- Spatial layout is separable from computational semantics.
- A single history can admit many visualizations.
- A single visualization program can apply to histories from
  multiple implementations.
- Preserve computational identity across time wherever the
  underlying history supports it.
- Support both scientific investigation and playful exploration.
- Keep the application useful to researchers, implementers,
  language designers, students, and curious newcomers.
- Preserve the distinctive visual and interactive qualities of
  the existing Web Play and Replayground work.

## Suggested implementation phases

### Phase 1 — Independence

Extract Web Play into the standalone Observatory repository.

Preserve existing functionality, remove website navigation
dependencies, establish independent builds and deployment,
and introduce the new identity.

### Phase 2 — Interoperability

Study the consensus format and representative histories.

Implement loading, validation, and inspection of standard
histories from all three existing implementations.

Provide a default visualization for histories without
producer-supplied spatial information.

### Phase 3 — Programmable visualization

Make imported histories available as data to Fumola programs.

Develop the interfaces through which Fumola programs produce
spatial layouts, scene objects, outlines, and other views of
those histories.

Demonstrate a Fumola visualization program operating on a
history produced by Rust and another produced by OCaml.

### Phase 4 — Comparative exploration

Develop coordinated playback and comparison of histories,
including consensus and divergence exploration.

## Initial acceptance criteria

- Observatory runs independently of the Fumola website.
- Existing Web Play examples continue to work.
- Fumola code remains editable and executable.
- State retention between executions remains available.
- Existing 3D scenes and playback functionality remain usable.
- Standard consensus JSON histories load without requiring
  implementation-specific visualization code from producers.
- Histories from Fumola, adapton-rs, and adapton-ml can each
  be explored.
- At least one Fumola-authored visualization works across
  histories from different implementations.

## Open architectural questions

Investigate these before committing to specific solutions:

- What is the minimal common history representation?
- How should consensus histories enter the Fumola runtime?
- Which existing Fumola types and Wasm interfaces can be reused?
- How should visualization programs be stored and shared?
- How should a visualization program's own computational
  history be distinguished from the history it visualizes?
- How should spatial identity persist across edits and repairs?
- Can visualization programs themselves benefit from Adapton's
  incremental semantics as the observed history changes?
- How should histories with genuinely different event sequences
  be aligned for comparison?

## Guiding metaphor

An astronomical observatory offers multiple instruments for
examining the same underlying phenomena.

Adapton Observatory offers programmable instruments for
examining incremental computation.

The instruments themselves can be programs written in a
language whose execution follows the very computational
principles being observed.

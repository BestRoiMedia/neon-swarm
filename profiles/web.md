# Websites and web apps

If the project uses Google's DESIGN.md schema, run `designmd lint --format json DESIGN.md` and read the individual findings, including contrast warnings. For interactive Chrome QA, Antigravity's native `/browser` and the installed accessibility and browser-testing skills are available alongside the project's test runner.

- @frontend owns the requested routes, components or content. Trace the primary visitor action and use the site's existing styling, assets and package scripts for implementation work.
- @browser works in parallel on a reproducible local browser check using the project's existing runner or Playwright when available. Exercise the affected interaction at desktop and mobile sizes. For a rendering or motion defect, record the trigger and capture the frame sequence or trace that shows it.
- @verifier independently exercises the resulting local build. Check the expected destination or state after the interaction, inspect screenshots for visible regressions, and check console or request failures that affect the flow. Post the route, viewport, reproduction steps, screenshot or trace paths, and observed outcome.

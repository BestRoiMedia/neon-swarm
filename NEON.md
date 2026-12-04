# Gemini 4 Neon field guide

Checked against Google’s documentation on December 2, 2026.

## Running a team from Terminal

Use Neon High to coordinate work that spans code, reference art and a playable build. Give Hydrogen the independent, well-defined jobs. Give an independent Neon verifier the original brief and the actual artifacts. For a small fix, a single worker and a verifier are enough. Add a second worker when it can make progress without touching the first worker’s files.

Google Antigravity includes a native swarm in preview. In a project’s `agy` session, enter `/swarm`, press Tab and describe the outcome. Workers initially inherit the coordinator’s model and share its workspace, so identify each worker’s model and file ownership in the brief. Open `/swarm board` to inspect the roster, selected models, assignments and evidence. A quota-paused worker can resume when you message it after the quota refreshes. [Swarm guide](https://antigravity.google/docs/swarm)

| Work | Suggested division | Acceptance evidence |
| --- | --- | --- |
| Game mechanics | One worker owns the input or simulation change. A second can own the replay fixture. | The verifier plays the original repro and records the seed, inputs and before/after behavior. |
| Forge models | One worker investigates the failing pipeline stage. A visual reviewer compares the source sheet, candidate and available Tripo reference. | Matched front, side, back and close-up views. Identify each visible discrepancy, where it occurs and whether it survives the next build. |
| Character animation | One worker prepares the clip and frame evidence. The reviewer handles timing and anatomy. | For 2D, inspect onion output and whole frames up close. For 3D, check contact, grip, foot sliding and transitions in-engine. |
| Websites | One worker owns the component. A second can capture the browser repro at mobile and desktop widths. | Verify the same interaction in both viewports. For flicker, inspect a recording or successive frames. |

The Antigravity model picker documents up to 512K tokens for Neon and a Medium default. This launcher explicitly selects High. The direct API has its own limits and defaults, covered below. [Antigravity model guide](https://antigravity.google/docs/models)

## Access and cost

Antigravity’s native swarm uses the signed-in account’s model access and quota. Paid Google AI Pro and Ultra include frontier model access under their respective quotas. Enterprise administrators can control swarm availability. Each active agent consumes quota. Any overage depends on the account’s credit settings. The installed CLI’s model picker is the place to confirm which model can be assigned. [Antigravity plans](https://antigravity.google/docs/plans) · [Swarm availability](https://antigravity.google/docs/swarm)

For direct API integration, the Cloud model ID is `gemini-4-neon`. Google lists it as generally available to verified enterprise customers in `global`, `us` and `eu`. The quickstart supports Application Default Credentials or a suitable API key. The separate Gemini Developer API also offers Neon on its paid tier. Choose the backend that owns the credentials and billing for the application. [Cloud model card](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/gemini/4-neon) · [Developer API model](https://aistudio.google.com/docs/models/gemini-4-neon) · [Developer API pricing](https://aistudio.google.com/docs/pricing#gemini-4-neon)

Standard global Cloud list prices in USD per million tokens are below. Output includes reasoning. For example, two Neon turns plus three Hydrogen turns, each using 10,000 uncached input and 2,000 total output tokens, cost about **$0.21** before tools and discounts. This estimate applies to direct API calls. [Cloud pricing](https://cloud.google.com/model-garden/pricing)

| Model | Input | Cached input read | Output |
| --- | ---: | ---: | ---: |
| Neon | $3.00 | $0.15 | $15.00 |
| Hydrogen | $1.50 | $0.075 | $7.50 |

## Using images, recordings and documents

Neon accepts images, video, audio and documents and returns text. For a Forge review, label each reference and render with its view and version. Pair a full-body frame with original-resolution crops of a problem area. Ask the reviewer to cite the image and location for each finding, and flag surfaces absent from the evidence. For motion, send a short recording around the defect and include frames bracketing a contact or transition. Agentic video analysis is opt-in on the API through `media_processing="agentic"`. PDF, Word, PowerPoint, Excel and OpenDocument inputs can carry briefs or QA reports. [Model capabilities](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/gemini/4-neon) · [Media conventions](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/guides/gemini-4-neon)

## Building an API integration

- **Orchestration.** On the Interactions API, store a Neon planning turn and pass its ID as `previous_interaction_id` to each Hydrogen worker. Give the verifier the worker findings explicitly so it sees every branch. Stored interactions have a seven-day default lifetime on Cloud. For stateless calls, use `store=false` and supply the needed context yourself. [Interactions API](https://docs.cloud.google.com/gemini-enterprise-agent-platform/reference/models/interactions-api) · [Neon orchestration examples](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/guides/gemini-4-neon)
- **Reasoning and output.** Use low for routing, medium for routine tool work, high for multi-step analysis, and extra high for difficult multi-file reasoning. The Interactions API spells these `low`, `medium`, `high` and `xhigh`. Use a response schema for machine-readable findings. Each call has 1,048,576 tokens shared across input, thinking, tool calls and final text. Reserve space for the final result. [Gemini 4 developer guide](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/start/get-started-with-gemini-4)
- **Long outputs.** A foreground segment tops out at 65,536 output tokens. Cloud long decoding requires `v1beta1`. Automatic continuation on Interactions needs Python `google-genai >= 2.34.0` or JavaScript `@google/genai >= 2.32.0`. Small, scoped turns make worker costs easier to predict. [Continuation and SDK versions](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/guides/gemini-4-neon)
- **Migration.** Remove sampling overrides, legacy thinking budgets, repetition penalties and extra candidates. Put stable instructions first for implicit caching of repeated prefixes of at least 4,096 tokens. Replay tool responses in original order with matching IDs and names. Preserve thought signatures in their original parts, including the first call of a parallel group. [Migration guidance](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/migrate) · [Tool-call rules](https://docs.cloud.google.com/gemini-enterprise-agent-platform/models/guides/gemini-4-neon)

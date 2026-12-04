# Neon Swarm

A Terminal launcher for Google Antigravity’s native swarm. It selects a project, gives the coordinator a production brief, and opens an interactive session where you can watch workers, redirect them, and read an independent verifier’s findings. It uses the installed `agy` and its signed-in account.

## Start a job

Type `clg` in any folder. The menu lists its immediate, visible subfolders. Select one by name or number, or type `.` to use the current folder. If there are no visible subfolders, the launcher uses the current folder and asks for your task.

Run `clg --choose` to pick a different project, or open **Neon Swarm.command** in Finder. The picker reads the work folder and its Games, apps and websites collections each time it opens. Type a project name, pick its number, or drag any existing folder into Terminal. Matching names show their folder paths so you can select the right checkout. Enter the task and what success looks like. Antigravity may ask you to trust a project on its first use.

From the project folder you can pass the task directly.

```sh
neon-swarm "Find where the rear shell disappears. Compare the existing front, side and back renders with the approved sheet. Report the first failing pipeline stage."
```

To pick the project and team explicitly, use a path and one of the four profiles.

```sh
neon-swarm --project "$HOME/Desktop/work/Games/Dojo" --profile game \
  "Reproduce the foot slide after a parry. Fix the transition and verify the same replay at gameplay distance."

neon-swarm --project "$HOME/Desktop/work/websites/roe-renovations" --profile web \
  "Reproduce the homepage flash at desktop and phone widths, fix it locally and capture the same interaction after the fix."
```

| Profile | Specialist workers | Independent verification |
| --- | --- | --- |
| `forge` | Geometry pipeline and reference comparison | Inspect matched render views, close-ups and applicable geometry checks |
| `game` | Gameplay change and replay or capture | Rerun the affected route and inspect the motion or playable room |
| `web` | Frontend change and browser reproduction | Exercise the local site at both viewport sizes and inspect the result |
| `general` | Deliverable and supporting evidence | Check representative cases or consult the primary sources |

The coordinator runs Gemini 4 Neon High. The brief requests Gemini 4 Hydrogen Medium specialists and a second Neon High agent as verifier. Antigravity starts in sandboxed `accept-edits` mode. It can apply workspace edits and asks for approval when terminal commands require it. Review requests call for inspection and reporting. A fix request authorizes the team to edit the selected project. Workers have separate file assignments within the shared workspace. [Google’s execution modes](https://antigravity.google/docs/cli/modes)

The [Mac and Windows toolkit guide](GEMINI-TOOLS.md) lists the installed workflows, verified checks, and the 16 reviewed tools.

## Watch a run

Type `/swarm board` inside the session. The roster shows the model each worker actually received. The posts show assignments, evidence, and the verifier’s conclusion. Message a worker with `@name` or give the coordinator a change of direction. A report is complete when the verifier has posted its checks and the coordinator has summarized the result. [Google’s board guide](https://antigravity.google/docs/swarm)

```sh
neon-swarm --doctor
agy usage
neon-swarm --project . --profile forge --preview "Compare the face close-up with the sheet."
```

`--doctor` checks the installed CLI and account model catalog. `agy usage` shows quota. `--preview` prints the brief locally. Profiles live in the adjacent `profiles/` folder. Keep this directory together if moving the launcher. To put a clone on your shell path, run the following from this directory with Antigravity CLI installed.

```sh
mkdir -p "$HOME/.local/bin"
ln -s "$PWD/neon-swarm" "$HOME/.local/bin/neon-swarm"
ln -s "$HOME/.local/bin/neon-swarm" "$HOME/.local/bin/clg"
```

The [Neon field guide](NEON.md) covers the Cloud and Developer APIs, model limits, costs and visual inputs.

# local-config
Basic everyday software for configuring my local machine

## Tooling

- [Homebrew](https://brew.sh/)
- [powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [pi](https://pi.dev) (see [Pi configuration](#pi-configuration))

## How to install tooling

1. Install [Homebrew](https://brew.sh/)
2. Run `$ brew bundle install --file=Brewfile --zap --force-cleanup`
3. Configure [ohmyzsh](https://github.com/ohmyzsh/ohmyzsh)
4. Configure [powerlevel10k](https://github.com/romkatv/powerlevel10k)

### Suggested ohmyzsh plugins

``` text
plugins=(
  zsh-autosuggestions
  git
  gradle
  safe-paste
  brew
  docker
  docker-compose
  kubectl
  kubectx
  helm
  terraform
  aws
)
```

## Pi configuration

`pi/` holds my pi skills, prompts and MCP servers. `scripts/link-pi.sh` symlinks them into `~/.pi/agent`, so editing them in either place changes the files in this repo.

```mermaid
flowchart TD
    A(["Linear ticket or description"]) --> B{"Fits in one session?"}
    B -->|yes| Q["/quick<br>plan, approve, implement and prove here"]
    B -->|no| W["/work<br>plan, approve, delegate each phase, review by running it"]
    Q -->|more than one phase| W
    Q -->|you review the diff| D{"How does this repo ship?"}
    W -->|all phases pass review| D
    D -->|trunk-based development| E["/cp<br>commit and push to trunk"]
    D -->|pull requests| F["/pr<br>branch, commit, push, draft PR"]
    E --> G(["On trunk"])
    F -->|review and merge| G
```

| Command | What it does |
|---|---|
| `/quick` | Simple task: plan it, then implement it in the same session once you approve |
| `/work` | Complex task: plan it in phases, have child agents implement and review each one, then ship with `/cp` or `/pr` |
| `/gather-specs` | Only plan: clarify a ticket or description and save a plan for `/quick` or `/work` |
| `/cp` | Commit and push on the current branch (trunk-based development) |
| `/pr` | Branch, commit, push and open a draft PR |
| `/skill:commit` | Commit with a one-line message, without pushing |

### What happens in each step

| Step | What the agent does |
|---|---|
| Plan | Reads the code and its history, runs throwaway experiments to answer what it can, then asks the rest. The plan names the data shape, a proof that the change works for real and, for bugs, how to reproduce them |
| Implement | Reproduces bugs before fixing them, makes the smallest change that works and runs the tests and the proof |
| Review (`/work`) | Tries to break each phase. Every finding comes with a run that shows it, and unproven concerns are listed separately |
| When stuck | After two failed fixes, tests the assumption they shared |
| Ship | States how the work was verified and what was not |

The shared rules for `/quick` and `/work` are in `pi/skills/engineering/`, adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack).

### Set up a new computer

1. Install pi: `$ curl -fsSL https://pi.dev/install.sh | sh`
2. Clone this repo into `~/local-config`
3. Run `$ ~/local-config/scripts/link-pi.sh`. Anything already in place is moved to `<name>.backup-<timestamp>`, and it is safe to run again
4. Install the plugin that lets the agent ask you questions with options: `$ pi install npm:@juicesharp/rpiv-ask-user-question`
5. Start `pi` and log in with `/login`, then log in to the MCP servers with `/mcp`
6. `/work` also needs T3 Code to start child agents. Without it, it offers to run the phases in the same session

### Update

- After changing a skill or prompt, commit and push this repo
- On the other computers, run `local-config` (see [Useful](#useful)), then restart pi

### Not synced

This repo is public. Never commit `auth.json`, `mcp-auth.json` or `sessions/` from `~/.pi/agent`, or put tokens in `pi/mcp.json`. `settings.json` and `trust.json` stay local to each computer.

## Useful

1. For quick access and avoiding conflicts, consider adding this shortcut to the `.zshrc`

```
local-config() {
  cd ~/local-config && git pull -r --autostash && ./scripts/link-pi.sh && brew bundle install --file=Brewfile --zap --force-cleanup
}
```

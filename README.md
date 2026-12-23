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
    A(["Linear ticket or description"]) --> B["/gather-specs<br>explore, ask questions, save plan"]
    B -->|open questions| B
    B -->|plan approved| C["/work<br>implement in a new thread"]
    C -->|review each phase| C
    C -->|all phases reviewed| D{"How does this repo ship?"}
    D -->|trunk-based development| E["/cp<br>commit and push to trunk"]
    D -->|pull requests| F["/pr<br>branch, commit, push, draft PR"]
    E --> G(["On trunk"])
    F -->|review and merge| G
```

| Command | What it does |
|---|---|
| `/gather-specs` | Clarify a ticket or description and save a plan |
| `/work` | Implement a saved plan in a new T3 Code thread |
| `/cp` | Commit and push on the current branch (trunk-based development) |
| `/pr` | Branch, commit, push and open a draft PR |
| `/skill:commit` | Commit with a one-line message, without pushing |

### Set up a new computer

1. Install pi: `$ curl -fsSL https://pi.dev/install.sh | sh`
2. Clone this repo into `~/local-config`
3. Run `$ ~/local-config/scripts/link-pi.sh`. Anything already in place is moved to `<name>.backup-<timestamp>`, and it is safe to run again
4. Start `pi` and log in with `/login`, then log in to the MCP servers with `/mcp`
5. `/work` also needs T3 Code. Without it, it only gives you a message to paste into a new thread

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

# modules/linux/packages-llm.nix — Linux-only LLM and AI packages
{ pkgs, pkgs-llm-agents, pkgs-unstable, ... }:
{
  environment.systemPackages = with pkgs; [
      pkgs-unstable.lmstudio                                  # desktop app for running local LLMs
      pkgs-unstable.huggingface-cli
      pkgs-llm-agents.agent-deck                # terminal session manager for coding agents
      pkgs-llm-agents.agentsview                # desktop viewer for managing AI agent sessions
      pkgs-llm-agents.aionui                    # graphical interface for multiple AI agents
      pkgs-llm-agents.amp                       # Sourcegraph's agentic coding CLI
      pkgs-llm-agents.antigravity-cli           # CLI for Google Antigravity agent workflows
      pkgs-llm-agents.claude-agent-acp          # exposes Claude Code through the Agent Client Protocol
      pkgs-llm-agents.claude-code               # Anthropic coding agent CLI; declared in common packages
      pkgs-llm-agents.claude-code-router        # routes Claude Code requests among model providers
      pkgs-llm-agents.claude-desktop            # desktop client for Anthropic Claude
      #pkgs-llm-agents.claude-plugins            # plugin collection and manager for Claude Code
      pkgs-llm-agents.copilot-cli               # GitHub Copilot agent in the terminal
      pkgs-llm-agents.copilot-language-server   # language server backing Copilot integrations
      pkgs-llm-agents.chatgpt                   # ChatGPT
      #pkgs-llm-agents.annot                    # terminal annotation tool for agent workflows
      #pkgs-llm-agents.agent-browser            # browser automation CLI for AI agents
      #pkgs-llm-agents.aperant                  # autonomous software-development agent
      #pkgs-llm-agents.apm                      # package manager for agent prompts and tools
      #pkgs-llm-agents.backlog-md               # Markdown-native task manager for coding agents
      #pkgs-llm-agents.beads                    # dependency-aware issue tracker for agents
      #pkgs-llm-agents.beads-rust               # Rust implementation of the Beads issue tracker
      #pkgs-llm-agents.beads-viewer             # graphical viewer for Beads task data
      #pkgs-llm-agents.bernstein                # orchestration tool for parallel coding agents
      #pkgs-llm-agents.but                      # command-line interface for GitButler
      #pkgs-llm-agents.catnip                   # development environment for coding agents
      #pkgs-llm-agents.cc-sdd                   # spec-driven development tools for Claude Code
      #pkgs-llm-agents.cc-switch-cli            # switches Claude Code accounts and configurations
      #pkgs-llm-agents.ccstatusline             # customizable Claude Code status-line utility
      #pkgs-llm-agents.claudebox                 # sandboxed environment for running Claude Code
      #pkgs-llm-agents.claw-code                # terminal-based AI coding assistant
      #pkgs-llm-agents.cli-proxy-api            # OpenAI-compatible proxy for multiple AI CLIs
      #pkgs-llm-agents.code                     # terminal coding-agent client
      #pkgs-llm-agents.code-review-graph        # graph-based AI code-review tool
      #pkgs-llm-agents.codegraph                # builds code graphs for agent context and navigation
      #pkgs-llm-agents.coderabbit-cli           # AI code reviews from the command line
      #pkgs-llm-agents.codex                     # OpenAI's terminal coding agent
      #pkgs-llm-agents.codex-acp                 # exposes Codex through the Agent Client Protocol
      #pkgs-llm-agents.codex-auth                # authentication helper for Codex clients
      #pkgs-llm-agents.context-hub              # collects and shares context among AI agents
      #pkgs-llm-agents.ccusage                   # reports Claude Code token usage and cost
      #pkgs-llm-agents.chainlink                 # links agent tasks into repeatable workflows
      #pkgs-llm-agents.ck                       # semantic code-search and context tool
      #pkgs-llm-agents.crush                    # terminal AI coding agent from Charm
      #pkgs-llm-agents.ctx                       # manages compact reusable context for AI agents
      #pkgs-llm-agents.cubic                    # AI coding assistant and agent workflow tool
      #pkgs-llm-agents.cursor-agent              # Cursor's headless coding-agent CLI
      #pkgs-llm-agents.droid                    # Factory's autonomous coding-agent CLI
      #pkgs-llm-agents.eca                       # editor-integrated coding agent
      #pkgs-llm-agents.entire                    # captures and manages AI-generated development history
      #pkgs-llm-agents.fence                    # sandbox and permission guard for AI agents
      #pkgs-llm-agents.forgecode                 # terminal-based agentic coding assistant
      #pkgs-llm-agents.gascity                  # multi-agent software-development orchestration tool
      #pkgs-llm-agents.gastown                  # workspace manager for fleets of coding agents
      #pkgs-llm-agents.gemini-cli               # Google's Gemini coding CLI; declared in common packages
      #pkgs-llm-agents.git-surgeon              # AI-assisted Git history repair tool
      #pkgs-llm-agents.gitbutler                # Git client for branch and change management
      #pkgs-llm-agents.gitclaw                  # AI-assisted Git workflow tool
      #pkgs-llm-agents.gitnexus                 # code-intelligence graph for repositories
      #pkgs-llm-agents.gnhf                      # terminal utility for agent-assisted development
      #pkgs-llm-agents.gno                       # command-line AI coding agent
      #pkgs-llm-agents.goose-cli                 # Block's extensible local AI agent
      pkgs-llm-agents.grok                     # xAI Grok command-line client
      pkgs-llm-agents.grok-bot                 # Grok Bot desktop agent UI
      #pkgs-llm-agents.handy                     # desktop speech-to-text assistant
      #pkgs-llm-agents.happy-coder               # mobile and web companion for coding agents
      #pkgs-llm-agents.herdr                    # orchestrates teams of coding agents
      #pkgs-llm-agents.hermes-agent             # Nous Research's general-purpose AI agent
      #pkgs-llm-agents.hermes-desktop           # desktop interface for Hermes Agent
      #pkgs-llm-agents.hermes-hud               # heads-up display for Hermes Agent activity
      #pkgs-llm-agents.hunk                     # terminal tool for AI-assisted code changes
      #pkgs-llm-agents.icm                      # context-management utility for coding agents
      #pkgs-llm-agents.iflow-cli                # terminal-based agentic coding assistant
      #pkgs-llm-agents.jscpd                    # copy/paste detector for source code
      #pkgs-llm-agents.jules                    # CLI for Google's asynchronous coding agent
      #pkgs-llm-agents.junie                    # JetBrains AI coding-agent CLI
      #pkgs-llm-agents.kilocode-cli              # command-line client for the Kilo Code agent
      #pkgs-llm-agents.kimi-code                 # Moonshot AI's terminal coding agent
      #pkgs-llm-agents.lean-ctx                 # reduces code context sent to language models
      #pkgs-llm-agents.letta-code               # stateful coding agent built on Letta
      #pkgs-llm-agents.localgpt                 # private assistant backed by local language models
      #pkgs-llm-agents.mardi-gras               # multi-agent orchestration tool; disabled due to missing dependency
      #pkgs-llm-agents.mcporter                 # discovers and invokes MCP servers from the CLI
      #pkgs-llm-agents.memvid-cli               # CLI for building and querying portable AI memory
      #pkgs-llm-agents.mimo-code                # Xiaomi MiMo terminal coding agent
      #pkgs-llm-agents.mistral-vibe             # Mistral's terminal coding assistant
      #pkgs-llm-agents.nanocoder                # lightweight terminal AI coding agent
      #pkgs-llm-agents.nono                     # safety sandbox for agent-executed commands
      #pkgs-llm-agents.officecli                 # command-line automation for Microsoft 365
      #pkgs-llm-agents.oh-my-claudecode         # workflow and agent extensions for Claude Code
      #pkgs-llm-agents.oh-my-codex              # workflow and configuration extensions for Codex
      #pkgs-llm-agents.oh-my-opencode           # workflow and agent extensions for OpenCode
      #pkgs-llm-agents.omp                      # terminal prompt and agent workflow manager
      #pkgs-llm-agents.open-code-review         # open-source AI code-review tool
      #pkgs-llm-agents.openclaw                 # open-source autonomous AI agent
      #pkgs-llm-agents.opencode                 # terminal coding agent; declared in common packages
      #pkgs-llm-agents.openfang                 # open-source agent orchestration framework
      #pkgs-llm-agents.openspec                  # spec-driven development workflow for AI agents
      #pkgs-llm-agents.openspecui                # graphical interface for OpenSpec projects
      #pkgs-llm-agents.openskills                # open format and tooling for reusable agent skills
      #pkgs-llm-agents.parallel-cli              # command-line client for Parallel's AI platform
      #pkgs-llm-agents.paseo-desktop            # desktop interface for AI coding workflows
      #pkgs-llm-agents.pi                       # minimal extensible terminal coding agent
      #pkgs-llm-agents.picoclaw                 # lightweight autonomous AI agent
      #pkgs-llm-agents.plannotator              # visual review and annotation tool for agent plans
      #pkgs-llm-agents.qmd                      # indexes and searches Markdown knowledge bases
      #pkgs-llm-agents.qoder-cli                # command-line client for the Qoder coding agent
      #pkgs-llm-agents.qwen-code                # Qwen terminal coding agent; declared in common packages
      #pkgs-llm-agents.ralph-tui                # terminal UI for autonomous Ralph coding loops
      #pkgs-llm-agents.reasonix                 # Nix-focused AI reasoning and assistance tool
      #pkgs-llm-agents.rtk                      # token-saving wrapper around developer commands
      #pkgs-llm-agents.sandbox-runtime          # isolated runtime for safely executing agent code
      #pkgs-llm-agents.semble                   # agentic software-development workflow tool
      #pkgs-llm-agents.showboat                 # records and presents reproducible coding demos
      #pkgs-llm-agents.sidecar                  # companion process for local coding agents
      #pkgs-llm-agents.skills                    # collection and manager for reusable agent skills
      #pkgs-llm-agents.skills-installer          # installs reusable skills for coding agents
      #pkgs-llm-agents.spec-kit                 # GitHub toolkit for specification-driven development
      #pkgs-llm-agents.td                       # task and dependency tracker for coding agents
      #pkgs-llm-agents.terminal-use             # library and CLI for agents controlling terminals
      #pkgs-llm-agents.toon                     # token-efficient object notation tooling
      #pkgs-llm-agents.trellis                  # structured workflow framework for coding agents
      #pkgs-llm-agents.tuicr                    # terminal UI for reviewing code changes
      #pkgs-llm-agents.vessel-browser           # browser environment designed for AI agents
      #pkgs-llm-agents.vibe-kanban              # Kanban board for orchestrating coding agents
      #pkgs-llm-agents.vix                      # terminal interface for AI-assisted development
      #pkgs-llm-agents.voxterm                  # voice-controlled terminal assistant
      #pkgs-llm-agents.voxtype                  # local voice dictation and text-entry tool
      #pkgs-llm-agents.workmux                  # manages parallel agent workspaces and Git worktrees
      #pkgs-llm-agents.zaly                     # AI coding-agent command-line tool
      #pkgs-llm-agents.zat                      # terminal agent workflow utility
      #pkgs-llm-agents.zeroclaw                 # lightweight autonomous AI agent



  ];
}

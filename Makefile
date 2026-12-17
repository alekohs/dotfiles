.PHONY: help nvim fish

help: ## Show available targets
	@awk 'BEGIN{FS=":.*## "} /^[a-zA-Z_-]+:.*## / {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

fish: ## Install fish plugins and config
	@plugins="gazorby/fish-abbreviation-tips rose-pine/fish PatrickF1/fzf.fish oh-my-fish/plugin-foreign-env jorgebucaran/nvm.fish icezyclon/zoxide.fish"; \
	for plugin in $$plugins; do \
		echo "Fish installing $$plugin"; \
		fish -c "fisher install $$plugin"; \
	done
	cp ./fish/config.fish "${HOME}/.config/fish/config.fish"
	mkdir -p "${HOME}/.config/fish/functions"
	rsync -a ./fish/functions/ "${HOME}/.config/fish/functions/"
	mkdir -p "${HOME}/.config/fish/completions"
	rsync -a ./fish/completions/ "${HOME}/.config/fish/completions/"

nvim: ## Sync nvim config
	mkdir -p "${HOME}/.config/nvim"
	rsync -a --delete ./nvim/ "${HOME}/.config/nvim/"

brew: ## Install brew packages and casks
	echo "Installing brew apps"
	brew install bat bitwarden-cli coreutils eza fastfetch fd \
	fish fisher fzf imagemagick jq jj lazydocker lazygit librsvg \
	mono-libgdiplus neovim opencode podman \
	swiftlint telnet tmux tree-sitter-cli xcbeautify \
	xcode-build-server xcodegen mise difftastic bash

	brew install --cask aerospace claude-code gcloud-cli hyperkey \
	obsidian sf-symbols tailscale-app \
	android-platform-tools cyberduck ghostty microsoft-edge \
	raycast slack temurin@21 zed claude discord \
	google-chrome mitmproxy rectangle tailscale tuist

install: ## Copy APP=<folder> to ~/.config
	@if [ -z "$(APP)" ]; then \
	    echo "Error: APP is required. Usage: make install APP=<app-folder>"; \
	    exit 1; \
	fi
	mkdir -p "${HOME}/.config/$(APP)"
	rsync -a ./$(APP)/ "${HOME}/.config/$(APP)/"

copy: ## Copy ~/.config/APP=<folder> into repo
	mkdir -p "./$(APP)"
	rsync -a --exclude 'conf.d/local.toml' --exclude 'repos/' "${HOME}/.config/$(APP)/" ./$(APP)/

configure-mac: brew ## Install and configure mac for the first time
	@echo 'Copy aerospace'
	@cp .aerospace.toml ~/.aerospace.toml
	@mkdir -p ~/Library/Application\ Support/Rectangle

	@echo 'Copy rectangle'
	@cp rectangle/RectangleConfig.json ~/Library/Application\ Support/Rectangle/

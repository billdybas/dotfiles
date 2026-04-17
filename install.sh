#############################################################
# System Settings                                           #
#############################################################

# Create Directory for Projects
mkdir -p ~/dev

# Change where screenshots are saved by default (~/Desktop) to ~/Downloads
defaults write com.apple.screencapture location ~/Downloads

# Mouse Settings
# Turn Off Natural Scrolling
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

# Change "Secondary click" to "Click Right Side"
# Change "Tracking speed" to 7 (4th away from "Fast")

# Lock Screen
# Change "Start Screen Saver when inactive"
# Change "Turn display off when inactive"
# Change "Require password after screen saver begins or display is turned off"

# Desktop & Dock
# Make "Size" smaller
# Make "Magnification" "Large"
# Turn Off "Show suggested and recent apps in Dock"
# Hot Corners: Bottom Right -> "Start Screen Saver", Bottom Left -> "Launchpad"

# Control Center
# Bluetooth: "Show in Menu Bar"
# Sound: "Always Show in Menu Bar"

#############################################################
# Homebrew                                                  #
#############################################################

# Install Homebrew
# See: https://brew.sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

echo >> /Users/bill/.zprofile
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> /Users/bill/.zprofile
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# See: https://docs.brew.sh/Analytics
brew analytics off

brew bundle --verbose

#############################################################
# Software Development                                      #
#############################################################

# Set Up Git
cp .gitconfig ~/.gitconfig

# Install Bun
curl -fsSL https://bun.com/install | bash

# Install Claude Code
curl -fsSL https://claude.ai/install.sh | bash

echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc && source ~/.zshrc

# Set up VSCode
extensions=(
    "alefragnani.Bookmarks"
    "Anthropic.claude-code"
    "astro-build.astro-vscode"
    "bbenoist.Nix"
    "bierner.markdown-mermaid"
    "bradlc.vscode-tailwindcss"
    "bradymholt.pgformatter"
    "dbaeumer.vscode-eslint"
    "DigitalBrainstem.javascript-ejs-support"
    "eamodio.gitlens"
    "esbenp.prettier-vscode"
    "expo.vscode-expo-tools"
    "file-icons.file-icons"
    "github.vscode-github-actions"
    "GraphQL.vscode-graphql"
    "GraphQL.vscode-graphql-syntax"
    "hashicorp.terraform"
    "johnpapa.vscode-peacock"
    "kkozee.theme-one-dark-vivid"
    "meta.relay"
    "ms-vscode.atom-keybindings"
    "naumovs.color-highlight"
    "oderwat.indent-rainbow"
    "unifiedjs.vscode-mdx"
)

for extension in "${extensions[@]}"; do
    code --install-extension "$extension"
done

echo "Set up the 1Password CLI"
echo "https://developer.1password.com/docs/cli/get-started/#step-2-turn-on-the-1password-desktop-app-integration"

#############################################################
# ssh                                                       #
#############################################################

# Generate SSH Key & Add to GitHub Account
# https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent
ssh-keygen -t ed25519 -C "$(git config user.email)"
echo -e "Host github.com\n  AddKeysToAgent yes\n  UseKeychain yes\n  IdentityFile ~/.ssh/id_ed25519" >> ~/.ssh/config
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
# https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account
echo "Copying ssh Public Key to Clipboard"
pbcopy < ~/.ssh/id_ed25519.pub

#############################################################
# Applications                                              #
#############################################################

# Install Any Software Updates
# Install Xcode, TestFlight, Apple Developer from the App Store
# Install Postico from: https://releases.eggerapps.at/postico2/downloads

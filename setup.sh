#!/bin/bash

# Shell Script Utilities Setup
# This script sets up the shell utility environment
# Usage: 
#   ./setup.sh           - Normal setup
#   ./setup.sh cleanup   - Remove existing configuration

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Configuration
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$SCRIPT_DIR/config"
SCRIPTS_DIR="$SCRIPT_DIR/scripts"

# Handle cleanup mode
if [ "$1" = "cleanup" ]; then
    echo -e "${BLUE}Cleaning up Shell Script Utilities configuration...${NC}"
    
    if [ -f ~/.bashrc ]; then
        # Remove lines between and including the markers
        sed '/# Shell Script Utilities - CONFIGURED/,/^$/d' ~/.bashrc > ~/.bashrc.tmp && mv ~/.bashrc.tmp ~/.bashrc
        echo -e "${GREEN}Removed Shell Script Utilities configuration from ~/.bashrc${NC}"
    fi
    
    # Remove generated config files
    rm -f "$CONFIG_DIR/bash-config.txt"
    rm -f "$CONFIG_DIR/gitconfig-personal.txt"
    echo -e "${GREEN}Removed generated configuration files${NC}"
    
    echo -e "${GREEN}Cleanup completed!${NC}"
    exit 0
fi

echo -e "${BLUE}Setting up Shell Script Utilities...${NC}"

# Check if already configured
check_if_configured() {
    if [ -f ~/.bashrc ] && grep -q "# Shell Script Utilities - CONFIGURED" ~/.bashrc; then
        echo -e "${YELLOW}Shell Script Utilities already configured in ~/.bashrc${NC}"
        echo -e "${YELLOW}If you want to reconfigure, please run cleanup first:${NC}"
        echo -e "${BLUE}  ./setup.sh cleanup${NC}"
        echo -e "${BLUE}Then run the setup again:${NC}"
        echo -e "${BLUE}  ./setup.sh${NC}"
        exit 0
    fi
}

# Function to prompt for user input
prompt_for_input() {
    local prompt="$1"
    local var_name="$2"
    local default_value="$3"
    
    if [ -n "$default_value" ]; then
        read -p "$prompt [$default_value]: " user_input
        eval "$var_name=\"\${user_input:-\$default_value}\""
    else
        read -p "$prompt: " user_input
        eval "$var_name=\"\$user_input\""
    fi
}

# Collect user information
echo -e "${YELLOW}Please provide the following information:${NC}"

# Check if already configured first
check_if_configured

prompt_for_input "Your first.last name" "USERNAME" "$(whoami)"
prompt_for_input "Your org/employee ID (optional, press Enter to skip)" "USERID" ""
prompt_for_input "Your JIRA account ID (optional, press Enter to skip)" "JIRA_USERID" ""
prompt_for_input "Your GitHub username" "CODE_ID" ""
prompt_for_input "Your workspace path" "WORKSPACE" "/Users/$USERNAME/workspace"

# Create personalized bash template
echo -e "${BLUE}Creating personalized bash configuration...${NC}"
BASH_CONFIG="$CONFIG_DIR/bash-config.txt"

cat > "$BASH_CONFIG" << EOF
#!/bin/bash
# Shell Script Utilities - CONFIGURED
# Generated Shell Script Utilities Configuration
# Generated on: $(date)

UserName="$USERNAME"
UserId="$USERID"
JiraUserid="$JIRA_USERID"
CodeId="$CODE_ID"
Workspace="$WORKSPACE"
Me="/Users/\$UserName"
BashShells="$SCRIPT_DIR"

# Load all shell scripts (with proper glob handling)
# Helpers must load first as other scripts depend on its functions
if [ -f "\$BashShells/scripts/helpers.sh" ]; then
    source "\$BashShells/scripts/helpers.sh"
fi

# Check if we're in bash or zsh and handle accordingly
if [ -n "\$BASH_VERSION" ]; then
    # Bash
    shopt -s nullglob
    for f in "\$BashShells/scripts"/*.sh; do 
        # Skip helpers.sh as it's already loaded
        if [ -f "\$f" ] && [ "\$(basename "\$f")" != "helpers.sh" ]; then
            source "\$f"
        fi
    done
    shopt -u nullglob
elif [ -n "\$ZSH_VERSION" ]; then
    # Zsh - use different approach
    setopt NULL_GLOB
    for f in "\$BashShells/scripts"/*.sh; do 
        # Skip helpers.sh as it's already loaded
        if [ -f "\$f" ] && [ "\$(basename "\$f")" != "helpers.sh" ]; then
            source "\$f"
        fi
    done
    unsetopt NULL_GLOB
else
    # Generic shell - check if files exist first
    if ls "\$BashShells/scripts"/*.sh 1> /dev/null 2>&1; then
        for f in "\$BashShells/scripts"/*.sh; do 
            # Skip helpers.sh as it's already loaded
            if [ -f "\$f" ] && [ "\$(basename "\$f")" != "helpers.sh" ]; then
                source "\$f"
            fi
        done
    fi
fi

# Load contrib script if it exists
if [ -f "\$BashShells/scripts/contrib.txt" ]; then
    alias contrib="bash \$BashShells/scripts/contrib.txt"
fi
EOF

# Backup existing configurations
echo -e "${BLUE}Backing up existing configurations...${NC}"
if [ -f ~/.bashrc ]; then
    cp ~/.bashrc ~/.bashrc.backup.$(date +%Y%m%d_%H%M%S)
    echo -e "${GREEN}Backed up existing .bashrc${NC}"
fi

if [ -f ~/.gitconfig ]; then
    cp ~/.gitconfig ~/.gitconfig.backup.$(date +%Y%m%d_%H%M%S)
    echo -e "${GREEN}Backed up existing .gitconfig${NC}"
fi

# Setup Git configuration
echo -e "${BLUE}Setting up Git configuration...${NC}"
prompt_for_input "Your Git email" "GIT_EMAIL" "$USERNAME@example.com"

# Create personalized gitconfig
sed "s/githubUserName/$USERNAME/g; s/your\.email@example\.com/$GIT_EMAIL/g" \
    "$CONFIG_DIR/gitconfig-template.txt" > "$CONFIG_DIR/gitconfig-personal.txt"

# Ask user if they want to apply configurations
echo -e "${YELLOW}Do you want to apply the configurations now? (y/n)${NC}"
read -r apply_config

if [ "$apply_config" = "y" ] || [ "$apply_config" = "Y" ]; then
    # Apply bash configuration
    cat "$BASH_CONFIG" >> ~/.bashrc
    echo -e "${GREEN}Applied bash configuration to ~/.bashrc${NC}"
    
    # Apply git configuration
    cat "$CONFIG_DIR/gitconfig-personal.txt" > ~/.gitconfig
    echo -e "${GREEN}Applied git configuration to ~/.gitconfig${NC}"
    
    echo -e "${GREEN}Setup complete! Please run 'source ~/.bashrc' or restart your terminal.${NC}"
    echo -e "${BLUE}You can now use 'go' command to reload configurations.${NC}"
else
    echo -e "${YELLOW}Configurations created but not applied.${NC}"
    echo -e "${YELLOW}Manual setup files created in: $CONFIG_DIR${NC}"
fi

# Make scripts executable
chmod +x "$SCRIPTS_DIR"/*.sh 2>/dev/null || true

echo -e "${GREEN}Setup script completed successfully!${NC}"

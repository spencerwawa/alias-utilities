#!/bin/sh
# BASE UTILITIES
# Core aliases and functions for workspace navigation and common tasks
# This module provides essential navigation, file operations, and development shortcuts

# WORKSPACE NAVIGATION
alias app="cd $Workspace && ls" #navigate to workspace folder
alias cls="clear" #clear screen

unalias confirmmessage 2>/dev/null
unalias howmanyshells 2>/dev/null

count_aliases() {
    alias | wc -l | tr -d ' '
}

howmanyshells() {
    count_aliases
}

confirmmessage() {
    cls
    printf 'Setup complete: '
    whoami
    printf 'Bash sync confirmed\n= Shell Count => '
    howmanyshells
    export PS1='>: '
}
#common confirmation messaging
alias desktop="cd ~/ && cd Desktop" #go to desktop
alias detach="unalias -a && printf 'aliases have been detached\n'" #detach current terminal from alias (use to ensure cleanup)
alias dk="desktop" #go to desktop
alias go="source ~/.bashrc && confirmmessage" #reconnect to alias (used when after adding a new alias)
alias grabvids="printf 'Moved all videos to current folder\n' && mv ~/Desktop/*Rec* ." #grabs all screen recording video files and add them to the current folder
alias hashes="printf '#############################\n'" #comment line
alias savebash="cp ~/.bashrc saved-bash-latest.txt && printf 'Bash saved\n' && ok" #shortcut used during initial configuration - see personal.sh to add shells navigation
# MAC-SPECIFIC UTILITIES
alias ew="open ." # open current directory in Finder (macOS)
alias vers="printf 'NPM: ' && npm --version && printf 'Node: ' && node --version && git --version && printf 'Yarn: ' && yarn --version && printf 'NVM: ' && nvm --version" #show versions
# WEB HELPERS (uses trigger function from helpers.sh)
alias chromestore="trigger 'https://chrome.google.com/webstore/category/extensions'" #open chrome extensions
alias clearhistory="history -c && printf 'history has been cleared\n' && history && printf '\n'" #reset history
alias emoji="trigger https://gist.github.com/rxaviers/7360908" #opens the browser with emoji reference
alias flexboxhelp="trigger 'https://css-tricks.com/snippets/css/a-guide-to-flexbox/'" #flexbox
alias fontawesomehelp="trigger 'https://fontawesome.com/icons?d=gallery'" #trigger fa
alias mdhelp="trigger https://confluence.atlassian.com/bitbucketserver/markdown-syntax-guide-776639995.html"  # comment
alias myip="curl http://ipecho.net/plain; echo" #comment
alias notes="app && cd notes && printf 'Notes Loaded\n' && ls -ltra" #opens the defined notes folder
alias shellhelp="trigger https://www.shellscript.sh/" #launch the DOCS on shellscripts
alias vimhelp=" trigger https://vim.rtorr.com" #vim helper comment
# FILES
alias countfiles="ls -l | grep -v ^l | wc -l" #count files
alias list="alias" #shortcut for alias
alias lsF="typeset -f" #list all functional aliases
alias lsf="typeset -F" #list all non function aliases
alias ok="ls -la && printf 'File count:' && countfiles" #list files
# DEVELOPMENT
alias cvg="trigger coverage/lcov-report/index.html" #launch coverage report for a project
alias nocors="open -n -a /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --args --user-data-dir="/tmp/chrome_dev_test" --disable-web-security" #open non coors browser
# SCREENSHOT UTILITIES
alias grabshots="printf 'Moved files to new folder\n' && mv ~/Desktop/Scre* ." #grabs all screenshot files from the desktop and drops them in the current folder
alias mvshots="desktop && mv Scre* ../_screenshots && printf 'Screenshots moved to updated image folder\n'" #comment
alias shots="printf 'Image Listing for Screenshots\n' && ls -ltra ~/Desktop/Sc*" #prints a list all screenshots on the desktop
alias working="cat | gd > ~/Desktop/lastdiff.txt && cd ~/Desktop && start lastdiff.txt" #last - create a list of current changes
# GIT FUNCTIONS
unalias cleanbranches 2>/dev/null
cleanbranches() {
    git fetch --prune
    printf 'Checking for branches to clean up...\n'
    
    # Clean up branches marked as [gone] (tracked branches deleted from remote)
    local gone_branches=$(git branch --v | grep '\[gone\]' | awk '{print $1}')
    if [ -n "$gone_branches" ]; then
        echo "$gone_branches" | xargs git branch -D
        printf 'Cleaned up tracked branches that were deleted from remote\n'
    fi
    
    # Find local branches that don't exist on remote (excluding master/main and current branch)
    local current_branch=$(git branch --show-current)
    local orphaned_count=0
    
    # Get all local branches except master/main
    git branch | sed 's/^\*/ /' | awk '{print $1}' | grep -v -E '^(master|main)$' | while read -r branch; do
        # Skip current branch
        if [ "$branch" = "$current_branch" ]; then
            continue
        fi
        
        # Check if branch exists on remote
        if ! git ls-remote --heads origin "refs/heads/$branch" | grep -q "$branch"; then
            printf "  Orphaned: %s\n" "$branch"
            orphaned_count=$((orphaned_count + 1))
        fi
    done
    
    # Count orphaned branches separately for final message
    local total_orphaned=$(git branch | sed 's/^\*/ /' | awk '{print $1}' | grep -v -E '^(master|main)$' | while read -r branch; do
        if [ "$branch" != "$current_branch" ]; then
            if ! git ls-remote --heads origin "refs/heads/$branch" 2>/dev/null | grep -q "$branch"; then
                echo "$branch"
            fi
        fi
    done | wc -l | tr -d ' ')
    
    if [ "$total_orphaned" -gt 0 ]; then
        printf '\nFound %d local branch(es) not on remote.\n' "$total_orphaned"
        printf 'Run "cleanorphans" to delete them.\n'
    else
        printf 'No orphaned branches found.\n'
    fi
}

unalias cleanorphans 2>/dev/null
cleanorphans() {
    local current_branch=$(git branch --show-current)
    local deleted_count=0
    
    git branch | sed 's/^\*/ /' | awk '{print $1}' | grep -v -E '^(master|main)$' | while read -r branch; do
        # Skip current branch
        if [ "$branch" = "$current_branch" ]; then
            continue
        fi
        
        # Check if branch exists on remote
        if ! git ls-remote --heads origin "refs/heads/$branch" 2>/dev/null | grep -q "$branch"; then
            git branch -D "$branch" && printf "Deleted: %s\n" "$branch"
        fi
    done
    
    printf 'Orphaned branches cleanup complete\n'
}

alias cleanprune="git config --get-all branch.master.remote" #config clean up prune
alias gbr="git br" #git branch info
alias gcom="git fetch && git checkout master && git pull && git bv" #checkout and update master - show results
alias gmm="git merge master" #pull in master branch
alias gsl="git stash list" #list stashes
alias gpod="yb && git push origin HEAD --no-verify" #push master branch
alias grpo="git remote prune origin" #remove local branches not on remote
alias msg="git bv && hashes && git s && git ld -3 && hashes && hashes && git r" #show my git status
alias tags="git tag" #show tag info
alias savegit="cp ~/.gitconfig gitconfig-backup.txt && printf 'Git config saved\n' && ok" #save git config to backup file - see personal.sh to add shells navigation
# YARN
alias ya="yarn audit" #check the status of yarn packages
alias yb="yarn build" #local yarn build
alias ycuui="yarn check-updates -u -i" #check for yarn updates interactively
alias yd="yarn dev" #run yarn in dev mode
alias yl="yarn lint" #local yarn lint
alias yt="yarn test" #local yarn test
alias yta="yarn test -o --bail --watch" #local yarn test with watch flag
alias ytc="yarn test:coverage && cvg" #local yarn test and opens the coverage report
alias ytcn="yarn test:coverage" #local yarn test but does NOT open the coverage report
alias ytu="yarn test -u" #local yarn test - updating screenshots
alias ytf="yarn test 2>&1 | grep -E '^FAIL |^Test Suites:'" #local yarn test - only show failed tests

alias projects="app && ls -ltra" #show current projects in workspace

alias gfom="git fetch origin && msg" #fetch origin master and show git status
alias orm="open README.md" #open readme.md in default app (macOS: override in personal.sh to set a specific app)

alias gs="grabshots" #shortcut for grabshots
alias grh="git reset --hard" #git reset hard (use with caution)

alias gls="git stash list" #list the stashes

# File listing shortcuts
alias llt="ls -la" #show current projects with detailed listing in alphabetical order

# Git workflow shortcuts
alias gfmsg="git fetch && msg" #fetch and show git status
alias gfm="git fetch && msg" #fetch and show git status (alternate)
# Set upstream for current branch to origin (fix branch tracking error)
unalias sub 2>/dev/null
sub() {
    local branch
    branch=$(git rev-parse --abbrev-ref HEAD)
    git branch --set-upstream-to="origin/$branch" "$branch"
}
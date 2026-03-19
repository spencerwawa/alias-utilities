#!/bin/sh
# AUTOMATION FUNCTIONS
# Workflow automation and interactive functions for development tasks
# This module provides enhanced git workflows, PR navigation, and test runners

# Enhanced newbranch function for branch creation workflow
# Usage: newbranch
# Interactively prompts for branch type, project, ticket, and summary
newbranch() {
	# Prompt for TYPE
	echo "Select branch TYPE:"
	echo "1) bug"
	echo "2) defect"
	echo "3) spike"
	echo "4) feature"
	echo "5) debt"
	printf "Enter number (1-5): "
	read TYPE_NUM
	case "$TYPE_NUM" in
		1) TYPE="bugfix" ;;
		2) TYPE="defect" ;;
		3) TYPE="spike" ;;
		4) TYPE="feature" ;;
		5) TYPE="techdebt" ;;
		*)
			echo "Invalid selection." >&2
			return 1
			;;
	esac

	echo -n "Enter project name: "
	read PROJECT
	if [ -z "$PROJECT" ]; then
		echo "Project name required." >&2
		return 1
	fi

	echo -n "Enter ticket number: "
	read TICKET
	if [ -z "$TICKET" ]; then
		echo "Ticket number required." >&2
		return 1
	fi

	echo -n "Enter branch summary (multiple words): "
	read SUMMARY
	if [ -z "$SUMMARY" ]; then
		echo "Summary required." >&2
		return 1
	fi

	SUMMARY_HYPHENATED=$(echo "$SUMMARY" | tr ' ' '-')
	BRANCH_NAME="${TYPE}/${PROJECT}-${TICKET}/${SUMMARY_HYPHENATED}"

	# Validate branch name
	if ! git check-ref-format --branch "$BRANCH_NAME"; then
		echo "Invalid branch name: $BRANCH_NAME" >&2
		return 1
	fi

	# Check if branch already exists
	if git rev-parse --verify "$BRANCH_NAME" >/dev/null 2>&1; then
		echo "Branch already exists: $BRANCH_NAME" >&2
		printf "Switch to it? (y/n): "
		read SWITCH
		if [ "$SWITCH" = "y" ] || [ "$SWITCH" = "Y" ]; then
			git checkout "$BRANCH_NAME"
			return 0
		else
			return 1
		fi
	fi

	if git branch "$BRANCH_NAME" && git checkout "$BRANCH_NAME"; then
		printf "New branch created: %s\n" "$BRANCH_NAME"
		if command -v hashes >/dev/null 2>&1; then
			hashes
		fi
		return 0
	else
		echo "Failed to create branch: $BRANCH_NAME" >&2
		return 1
	fi
}

# List changed files for SonarQube analysis
# Usage: sonarcheck
# This command lists all changed files and prompts you to request SonarQube analysis via Copilot
sonarcheck() {
	echo "==================================="
	echo "SonarQube Quality Check"
	echo "==================================="
	echo ""
	
	# Get list of changed files (both staged and unstaged)
	CHANGED_FILES=$(git diff --name-only HEAD && git diff --name-only --cached)
	
	if [ -z "$CHANGED_FILES" ]; then
		echo "No changed files found."
		echo ""
		echo "Run 'git status' to verify your changes."
		return 0
	fi
	
	echo "Changed files requiring analysis:"
	echo ""
	echo "$CHANGED_FILES" | while read -r file; do
		if [ -n "$file" ] && [ -f "$file" ]; then
			echo "  • $file"
		fi
	done
	
	echo ""
	echo "==================================="
	echo "Next Steps:"
	echo "==================================="
	echo "1. Copy the file paths above"
	echo "2. Ask Copilot to analyze them:"
	echo "   'Run SonarQube analysis on these files'"
	echo ""
	echo "Or use the /prReady prompt for full validation"
	echo ""
}


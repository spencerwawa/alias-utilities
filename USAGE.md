# Shell Script Utilities - Usage Guide

## Quick Start Commands

After setup, these are the most commonly used commands:

### Essential Commands

| Command | Description | Example |
|---------|-------------|---------|
| `go` | Reload shell configurations | `go` |
| `showme <keyword>` | Search for aliases containing keyword | `showme git` |
| `list` | Show all available aliases | `list` |
| `msg` | Show git status and recent commits | `msg` |

### Navigation Commands

| Command | Description | Example |
|---------|-------------|---------|
| `app` | Go to workspace and list projects | `app` |
| `projects` | List all projects in workspace | `projects` |
| `app1` | Navigate to your first app project | `app1` |
| `app2` | Navigate to your second app project | `app2` |
| `lib` | Navigate to your shared library project | `lib` |
| `tools` | Navigate to this utility project | `tools` |

> **Note**: Project navigation shortcuts are personal — define yours in `scripts/personal.sh`.

### Development Commands

| Command | Description | Example |
|---------|-------------|---------|
| `nocors` | Open Chrome with CORS disabled | `nocors` |
| `ticket <number>` | Open JIRA ticket in browser | `ticket 1234` |
| `cvg` | Open test coverage report | `cvg` |
| `vers` | Show versions of dev tools | `vers` |

### Git Commands

| Command | Description | Example |
|---------|-------------|---------|
| `gcom` | Checkout and update master branch | `gcom` |
| `newbranch <name>` | Create and checkout new branch | `newbranch feature/new-thing` |
| `gpod` | Push current branch to origin | `gpod` |
| `cleanbranches` | Clean up merged branches | `cleanbranches` |

### Testing Commands

| Command | Description | Example |
|---------|-------------|---------|
| `yt` | Run tests | `yt` |
| `ytc` | Run tests with coverage report | `ytc` |
| `ytf` | Run tests, show only failures | `ytf` |
| `yw <file>` | Run tests in watch mode for a file | `yw src/button.test.ts` |

> **Note**: Add project-specific test runners in `scripts/personal.sh`.

### Utility Commands

| Command | Description | Example |
|---------|-------------|---------|
| `cg` | Clear screen and go to project root | `cg` |
| `cls` | Clear screen | `cls` |
| `ok` | List files with count | `ok` |
| `grabshots` | Move screenshots to current folder | `grabshots` |

## File Organization

```
tool-development-utility/
├── README.md              # Main documentation
├── USAGE.md              # This usage guide
├── setup.sh              # Main setup script
├── config/               # Configuration templates
│   ├── bash-template.txt
│   └── gitconfig-template.txt
├── scripts/              # All shell script modules
│   ├── helpers.sh       # Shared utility functions (loaded first)
│   ├── base.sh          # Core utilities and aliases
│   ├── automation.sh    # Workflow automation functions
│   ├── personal.sh      # Your personal customizations (git-ignored)
│   └── contrib.txt      # Git contribution analysis
└── examples/            # Usage examples
```

## Customization

### Adding New Aliases

1. Edit the appropriate script in `scripts/` directory
2. Add your alias following the existing pattern
3. Run `go` to reload configurations

### Creating New Script Modules

1. Create a new `.sh` file in the `scripts/` directory
2. Add your aliases and functions
3. The setup will automatically load it on next `go` command

### Environment Variables

The following variables are available in all scripts:
- `$UserName` - Your username
- `$UserId` - Your org/employee ID (optional)
- `$JiraUserid` - Your JIRA account ID (optional)
- `$CodeId` - Your GitHub username
- `$Workspace` - Your workspace path
- `$BashShells` - Path to this utility

## Troubleshooting

### Commands Not Found
- Run `go` to reload configurations
- Check if setup was completed successfully
- Verify scripts have execute permissions

### Git Issues
- Run `git config --list` to verify git configuration
- Check if your git credentials are properly set

### Path Issues
- Ensure workspace paths are correct in configuration
- Use absolute paths when in doubt

## Security Notes

- Personal configuration files are git-ignored
- Backup files are created before modifications
- Sensitive information should not be committed

## Contributing

1. Create a new branch for your changes
2. Test your modifications thoroughly
3. Update documentation if needed
4. Submit a pull request

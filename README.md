# 🔧 Shell Script Utilities

A comprehensive suite of shell scripts and aliases designed to streamline development workflows, automate common tasks, and enhance productivity for web development projects.

[![Version](https://img.shields.io/badge/version-2.1.0-blue.svg)](CHANGELOG.md)
[![Shell](https://img.shields.io/badge/shell-bash%2Fzsh-green.svg)](setup.sh)
[![Platform](https://img.shields.io/badge/platform-macOS%2FLinux-lightgrey.svg)](#prerequisites)

## ✨ Features

- **🚀 Project Navigation** - Quick shortcuts to navigate between projects
- **🔄 Git Utilities** - Enhanced git commands and branch management  
- **🧪 Development Tools** - Testing, building, and debugging helpers
- **⚡ Automation** - Common task automation and workflow optimization
- **📚 Interactive Setup** - Guided configuration with automatic backups
- **🔒 Security-First** - Personal data separation and safe configuration

## 🎯 Quick Start

### One-Command Setup

```bash
git clone <repository-url>
cd tool-development-utility
./setup.sh
```

The interactive setup will:
- ✅ Check for existing configurations (prevents duplicate setups)
- ✅ Backup your existing configurations automatically
- ✅ Guide you through personalization with smart defaults
- ✅ Generate shell-compatible configuration (bash/zsh)
- ✅ Set up all aliases and shortcuts
- ✅ Verify everything works correctly

### Cleanup and Reconfiguration

```bash
./setup.sh cleanup  # Remove existing configuration
./setup.sh          # Run fresh setup
```

### Start Using Immediately

```bash
source ~/.bashrc  # or restart terminal
go               # reload configurations  
showme help      # discover available commands
```

## 📋 Prerequisites

- **Terminal Knowledge** - Basic familiarity with terminal/bash
- **Git** - Git should be installed and configured
- **macOS/Linux** - Designed for Unix-based systems
- **Shell** - Works with bash, zsh, and most POSIX shells

## 🎮 Most Used Commands

| Command | Purpose | Example |
|---------|---------|---------|
| `go` | Reload all configurations | `go` |
| `showme <keyword>` | Search for commands | `showme git` |
| `list` | Show all available aliases | `list` |
| `msg` | Git status and recent commits | `msg` |
| `app` | Navigate to workspace | `app` |
| `nocors` | Open Chrome without CORS | `nocors` |
| `ticket <number>` | Open JIRA ticket | `ticket 1234` |

## 📁 Project Structure

```
tool-development-utility/
├── 📄 README.md              # This getting started guide
├── 📖 USAGE.md               # Comprehensive command reference  
├── 📝 CHANGELOG.md           # Version history and changes
├── 🔧 setup.sh               # Interactive setup script with cleanup
├── ⚙️  config/               # Configuration templates
│   ├── bash-template.txt     # Shell configuration template
│   └── gitconfig-template.txt# Git aliases and settings
├── 📜 scripts/               # Modular shell scripts
│   ├── helpers.sh            # Shared utility functions (loaded first)
│   ├── base.sh               # Core utilities and aliases
│   ├── automation.sh         # Workflow automation functions
│   ├── personal.sh           # Your personal customizations (git-ignored)
│   └── contrib.txt           # Git contribution analysis
└── 📚 examples/              # Usage examples and scenarios
    └── usage-examples.md     # Common workflow examples
```

## 🎯 Key Capabilities

### Project Navigation
```bash
# Define shortcuts to your own projects in personal.sh:
app1       # → your-app-project
app2       # → your-other-app
lib        # → your-shared-library
tools      # → this utility project
```

### Git Enhancement
```bash
msg        # Enhanced git status with recent commits
gcom       # Checkout and update master
newbranch  # Create and switch to new branch
gpod       # Push current branch to origin
cleanbranches # Clean up merged branches
```

### Development Tools
```bash
nocors     # Chrome without CORS restrictions
vers       # Show versions of dev tools
cvg        # Open test coverage report
```

### Testing
```bash
yt         # Run tests
ytc        # Run tests with coverage report
ytf        # Run tests, show only failures
yw <file>  # Run tests in watch mode for a file
# Add project-specific test runners in personal.sh
```

## 🔄 Migration from v1.x

If you're upgrading from the previous version:

1. **Automatic Backup**: Setup creates backups of your existing configs
2. **Guided Migration**: Interactive prompts help you through the process
3. **Backward Compatibility**: All your existing aliases continue to work
4. **New Features**: Gain access to enhanced documentation and modular structure

```bash
# Your existing setup will be preserved
./setup.sh  # Follow the prompts
go          # Reload and verify
```

## 🛠 Customization

### Adding New Commands
1. Edit the appropriate script in `scripts/` directory
2. Add your alias following the existing pattern:
   ```bash
   alias mycommand="echo 'Hello World'" # description
   ```
3. Run `go` to reload configurations

### Creating New Modules
1. Create a new `.sh` file in the `scripts/` directory
2. Add your functions and aliases
3. The setup automatically loads it on next `go` command

### Environment Variables
Available in all scripts:
- `$UserName` - Your username
- `$Workspace` - Your workspace path
- `$BashShells` - Path to this utility
- `$UserId` - Your org/employee ID (optional)
- `$CodeId` - Your GitHub username

## 🔒 Security & Best Practices

- **🔐 Personal Data**: Configuration files are git-ignored
- **💾 Automatic Backups**: Created before any modifications  
- **🔍 No Sensitive Data**: Repository contains only templates
- **✅ Safe Permissions**: Proper file permission management
- **🛡️ Modular Design**: Easy to review and customize

## 📚 Documentation

- **[USAGE.md](USAGE.md)** - Complete command reference with examples
- **[CHANGELOG.md](CHANGELOG.md)** - Version history and migration guides
- **[examples/](examples/)** - Common workflow scenarios
- **[config/](config/)** - Template configurations

## 🤝 Contributing

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/amazing-feature`)
3. **Test** your changes thoroughly
4. **Update** documentation as needed
5. **Submit** a pull request

### Development Guidelines
- Follow existing code style and patterns
- Add comments explaining complex logic
- Test aliases in clean environment
- Update documentation for new features

## 🆘 Troubleshooting

### Commands Not Found
- Run `go` to reload configurations
- Check if setup completed successfully: `which go`
- Verify scripts have execute permissions: `ls -la scripts/`

### Shell Compatibility Issues
- **"shopt: command not found"**: The script automatically detects bash/zsh and uses appropriate commands
- **"no matches found"**: This is fixed by proper glob pattern handling in the updated setup
- **Duplicate configurations**: Use `./setup.sh cleanup` to remove existing setup before reconfiguring

### Git Issues  
- Verify git configuration: `git config --list`
- Check credentials are properly set
- Run `contrib` to test git access

### Path Issues
- Ensure workspace paths are correct in configuration
- Use absolute paths when in doubt
- Check `$Workspace` variable: `echo $Workspace`

### Setup Issues
- **Already configured**: The setup script now detects existing configurations and prevents duplicates
- **Permission denied**: Ensure the setup script has execute permissions: `chmod +x setup.sh`

## 📞 Support

- **📖 Documentation**: Check [USAGE.md](USAGE.md) for detailed command reference
- **🔍 Search**: Look through existing repository issues
- **🐛 Report Issues**: Create detailed issue reports with steps to reproduce
- **💡 Feature Requests**: Describe your use case and desired functionality

## 📈 What's Next

- Enhanced project detection and auto-configuration
- Additional development tool integrations  
- Team-shared configuration templates
- Performance optimizations and caching
- Cross-platform compatibility improvements

---

**💡 Pro Tip**: Use `showme <keyword>` to discover commands - it's one of the most powerful features for exploring what's available!

**⭐ Star this repo** if it helps streamline your development workflow!


---

> **⚡ Quick Start**: Most developers are productive within 5 minutes of setup.

> **🔄 Always Evolving**: Regular updates based on team feedback and new workflow optimizations.

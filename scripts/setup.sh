#!/usr/bin/env bash

set -euo pipefail

info() {
    printf '[INFO] %s\n' "$*"
}

success() {
    printf '[OK] %s\n' "$*"
}

error() {
    printf '[ERROR] %s\n' "$*" >&2
    exit 1
}

has_command() {
    command -v "$1" >/dev/null 2>&1
}

install_if_missing() {
    local command_name="$1"
    local package_name="$2"

    if has_command "$command_name"; then
        success "$command_name is already installed."
    else
        info "Installing $package_name..."
        brew install "$package_name"
    fi
}

# Platform validation

info "Initializing PageLab development environment..."

[[ "$(uname -s)" == "Darwin" ]] ||
    error "Only macOS is currently supported."

[[ "$(uname -m)" == "arm64" ]] ||
    error "Only Apple Silicon is currently supported."

success "Platform: macOS ARM64"

# Xcode developer tools

if ! xcode-select -p >/dev/null 2>&1 ||
   ! xcrun --find clang++ >/dev/null 2>&1; then
    info "Installing Xcode Command Line Tools..."
    xcode-select --install

    info "Complete the installation and run this script again."
    exit 1
fi

success "Xcode developer tools are available."

# Homebrew

if ! has_command brew; then
    if [[ ! -x /opt/homebrew/bin/brew ]]; then
        info "Installing Homebrew..."

        /bin/bash -c "$(curl -fsSL \
            https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

has_command brew || error "Homebrew is unavailable."

success "Homebrew is available."

# Development dependencies

install_if_missing git git
install_if_missing cmake cmake
install_if_missing ninja ninja

# LLVM tools

LLVM_BIN="$(brew --prefix)/opt/llvm/bin"

export PATH="$PATH:$LLVM_BIN"

if ! has_command clang-format || ! has_command clang-tidy; then
    info "Installing LLVM..."
    brew install llvm
fi

export PATH="${PATH%:$LLVM_BIN}:$LLVM_BIN"

# Environment validation

info "Validating development tools..."

for tool in git cmake ctest ninja clang-format clang-tidy; do
    has_command "$tool" || error "$tool is unavailable."
done

printf '\n'
git --version
cmake --version
ninja --version
/usr/bin/clang++ --version
clang-format --version
clang-tidy --version
/usr/bin/lldb --version

# Shell configuration

printf '\n'
info "To make Homebrew and LLVM available in new terminal sessions,"
info "ensure the following lines are present in ~/.zshrc:"

cat <<'EOF'

eval "$(/opt/homebrew/bin/brew shellenv)"
export PATH="$PATH:$(brew --prefix llvm)/bin"

EOF

success "PageLab development environment is ready."

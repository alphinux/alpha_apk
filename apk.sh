#!/usr/bin/env bash

# Exit immediately if a command exits with a non-zero status,
# treat unset variables as an error, and catch pipe failures.
set -euo pipefail

# ==============================================================================
# Global Variables & Styling
# ==============================================================================
SCRIPT_NAME="alpha-apk"
DESCRIPTION="Web to App Converter"
AUTHOR="@alphinux"
VERSION="2.4"

# Color definitions
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
LIGHT_PURPLE='\033[1;35m'
NC='\033[0m' # No Color

# ==============================================================================
# Core Functions
# ==============================================================================

show_banner() {
    echo -e "${CYAN}"
    cat << "EOF"
█████╗  ██╗     ██████╗ ██╗  ██╗██████╗     █████╗  ██████╗ ██╗  ██╗
██╔══██╗██║     ██╔══██╗██║  ██║██╔══██╗    ██╔══██╗██╔══██╗██║ ██╔╝
███████║██║     ██████╔╝███████║███████║    ███████║██████╔╝█████═╝
██╔══██║██║     ██╔═══╝ ██╔══██║██╔══██║    ██╔══██║██╔═══╝ ██╔═██╗
██║  ██║███████╗██║     ██║  ██║██║  ██║    ██║  ██║██║     ██║  ██╗
╚═╝  ╚═╝╚══════╝╚═╝     ╚═╝  ╚═╝╚═╝  ╚═╝    ╚═╝  ╚═╝╚═╝     ╚═╝  ╚═╝
EOF
    echo -e "${NC}${CYAN}                  === $DESCRIPTION ===${NC}"
    echo -e "Created by: ${LIGHT_PURPLE}$AUTHOR${NC} | ${YELLOW}v$VERSION${NC}\n"
}

log_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

log_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

log_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

log_error() {
    echo -e "${RED}[ERROR]${NC} $1" >&2
}

# ==============================================================================
# Main Execution Flow
# ==============================================================================

main() {
    clear
    show_banner
    log_info "Initializing $SCRIPT_NAME..."

    read -p "Do you want to Continue? (y/n): " confirm
    if [[ "$confirm" =~ ^[Yy]$ ]]; then
        log_info "Executing target command..."
        cd ~/alpha_apk && ./alpha-apk
        log_success "Task completed successfully."
    else
        log_warning "Operation canceled."
    fi
}

# Run script entrypoint
main "$@"


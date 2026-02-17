#!/bin/bash
###############################################################################
# Red-OSINT Security Toolkit - Installation Script
# 
# This script automates the installation of Red-OSINT on Linux systems
###############################################################################

set -e  # Exit on error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
check_root() {
    if [ "$EUID" -ne 0 ]; then
        print_error "This script must be run as root"
        print_info "Please run: sudo $0"
        exit 1
    fi
}

# Detect Linux distribution
detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO=$ID
        VERSION=$VERSION_ID
    else
        print_error "Cannot detect Linux distribution"
        exit 1
    fi
    
    print_info "Detected: $DISTRO $VERSION"
}

# Install dependencies for Debian/Ubuntu/Kali
install_deps_debian() {
    print_info "Installing dependencies for Debian-based system..."
    
    apt-get update
    apt-get install -y \
        g++ \
        cmake \
        make \
        libcurl4-openssl-dev \
        nlohmann-json3-dev \
        libssl-dev \
        build-essential \
        pkg-config
    
    print_success "Dependencies installed"
}

# Install dependencies for Red Hat/Fedora/CentOS
install_deps_redhat() {
    print_info "Installing dependencies for Red Hat-based system..."
    
    yum install -y \
        gcc-c++ \
        cmake \
        make \
        libcurl-devel \
        json-devel \
        openssl-devel
    
    print_success "Dependencies installed"
}

# Install dependencies based on distribution
install_dependencies() {
    case $DISTRO in
        ubuntu|debian|kali)
            install_deps_debian
            ;;
        rhel|centos|fedora)
            install_deps_redhat
            ;;
        *)
            print_warning "Unknown distribution: $DISTRO"
            print_info "Please install dependencies manually:"
            print_info "  - g++ or gcc-c++ (C++17 support)"
            print_info "  - cmake (3.10+)"
            print_info "  - libcurl development files"
            print_info "  - nlohmann-json development files"
            print_info "  - openssl development files"
            read -p "Continue anyway? (y/N) " -n 1 -r
            echo
            if [[ ! $REPLY =~ ^[Yy]$ ]]; then
                exit 1
            fi
            ;;
    esac
}

# Compile the toolkit
compile_toolkit() {
    print_info "Compiling Red-OSINT Toolkit..."
    
    # Check if CMake is available
    if command -v cmake &> /dev/null; then
        print_info "Using CMake build system..."
        mkdir -p build
        cd build
        cmake ..
        make -j$(nproc)
        cd ..
        print_success "Compilation complete (CMake)"
    else
        print_info "CMake not found, using Make..."
        make release
        print_success "Compilation complete (Make)"
    fi
}

# Install the toolkit
install_toolkit() {
    print_info "Installing Red-OSINT Toolkit..."
    
    # Install binary
    if [ -f "build/red-osint" ]; then
        install -m 755 build/red-osint /usr/local/bin/
    elif [ -f "bin/red-osint" ]; then
        install -m 755 bin/red-osint /usr/local/bin/
    else
        print_error "Compiled binary not found"
        exit 1
    fi
    
    # Install configuration
    mkdir -p /etc/red-osint
    if [ -f "config/default_config.json" ]; then
        install -m 644 config/default_config.json /etc/red-osint/
    fi
    
    # Create log directory
    mkdir -p /var/log/red-osint
    chmod 750 /var/log/red-osint
    
    # Create reports directory
    mkdir -p /var/lib/red-osint/reports
    chmod 750 /var/lib/red-osint/reports
    
    # Install documentation
    mkdir -p /usr/share/doc/red-osint
    if [ -f "README.md" ]; then
        install -m 644 README.md /usr/share/doc/red-osint/
    fi
    if [ -f "LICENSE" ]; then
        install -m 644 LICENSE /usr/share/doc/red-osint/
    fi
    
    print_success "Installation complete"
}

# Post-installation configuration
post_install() {
    print_info "Post-installation configuration..."
    
    # Add to PATH if not already there
    if ! echo $PATH | grep -q "/usr/local/bin"; then
        print_warning "/usr/local/bin not in PATH"
        print_info "Add to PATH: export PATH=\$PATH:/usr/local/bin"
    fi
    
    print_success "Red-OSINT Toolkit installed successfully!"
    echo ""
    print_info "Quick Start:"
    print_info "  1. Configure API keys in /etc/red-osint/default_config.json"
    print_info "  2. Run: red-osint --help"
    print_info "  3. Example: red-osint --mode osint 8.8.8.8"
    echo ""
    print_warning "IMPORTANT: Only use on systems you are authorized to test!"
}

# Uninstall function
uninstall() {
    print_warning "Uninstalling Red-OSINT Toolkit..."
    
    rm -f /usr/local/bin/red-osint
    rm -rf /etc/red-osint
    rm -rf /var/log/red-osint
    rm -rf /var/lib/red-osint
    rm -rf /usr/share/doc/red-osint
    
    print_success "Uninstallation complete"
}

# Main installation flow
main() {
    echo ""
    echo "╔══════════════════════════════════════════════════╗"
    echo "║  Red-OSINT Security Toolkit Installation        ║"
    echo "║  Professional Security Assessment Framework      ║"
    echo "╚══════════════════════════════════════════════════╝"
    echo ""
    
    # Check for uninstall flag
    if [ "$1" == "uninstall" ]; then
        check_root
        uninstall
        exit 0
    fi
    
    check_root
    detect_distro
    install_dependencies
    compile_toolkit
    install_toolkit
    post_install
}

# Run main function
main "$@"

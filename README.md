# Red-OSINT Security Toolkit

<div align="center">

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![Language](https://img.shields.io/badge/language-C++17-orange.svg)
![Platform](https://img.shields.io/badge/platform-Linux-lightgrey.svg)

**Professional Security Assessment Framework**

[Features](#features) • [Installation](#installation) • [Usage](#usage) • [Documentation](#documentation) • [Contributing](#contributing)

</div>

---

## 🎯 Overview

Red-OSINT is a comprehensive, enterprise-grade security assessment toolkit designed for professional penetration testers, security analysts, and red team operators. Built with modern C++17, it combines multiple security assessment methodologies into a single, unified platform.

### Why Red-OSINT?

- **Modular Architecture**: Four independent yet integrated modules for complete security assessments
- **Professional-Grade**: Built to industry standards with enterprise features
- **High Performance**: Multi-threaded scanning with async I/O capabilities
- **Extensible**: Plugin system for custom scanners and vulnerability checks
- **Compliant**: Comprehensive audit logging and compliance reporting

## ✨ Features

### 🔍 OSINT Module
- **Passive Reconnaissance**: Gather intelligence without touching the target
- **API Integration**: Shodan, VirusTotal, Censys, and more
- **IP Enrichment**: Comprehensive device and service information
- **Domain Intelligence**: Subdomain enumeration and DNS analysis
- **Threat Intelligence**: CVE correlation and vulnerability feeds

### 🌐 Network Scanner
- **Host Discovery**: Intelligent network mapping and live host detection
- **Port Scanning**: TCP/UDP scanning with service detection
- **OS Fingerprinting**: TCP/IP stack analysis for OS identification
- **Service Versioning**: Banner grabbing and version detection
- **Multi-threaded**: Concurrent scanning for maximum performance

### 🔓 Vulnerability Scanner
- **CVE Database**: Automatic correlation with known vulnerabilities
- **Web Application Testing**: OWASP Top 10 vulnerability checks
- **Network Analysis**: Misconfiguration and exposure detection
- **Custom Signatures**: Extensible vulnerability check system
- **Risk Scoring**: Contextual vulnerability prioritization

### 📊 Report Generator
- **Multiple Formats**: HTML, PDF, JSON, Markdown output
- **Executive Summaries**: Management-ready security reports
- **Technical Reports**: Detailed findings for security teams
- **Compliance Reports**: PCI-DSS, HIPAA, SOC 2 mapping
- **Customizable Templates**: Brand and customize report output

## 🚀 Quick Start

### Prerequisites

- Linux OS (Debian 10+, Ubuntu 20.04+, Kali Linux, Red Hat 8+)
- C++17 compatible compiler (GCC 7+, Clang 5+)
- CMake 3.10+
- 2GB RAM minimum (8GB recommended)

### Installation

```bash
# Clone the repository
git clone https://github.com/your-org/red-osint-toolkit.git
cd red-osint-toolkit

# Install dependencies (Debian/Ubuntu/Kali)
sudo apt-get update
sudo apt-get install -y g++ cmake libcurl4-openssl-dev \
    nlohmann-json3-dev libssl-dev build-essential

# Build with CMake
mkdir build && cd build
cmake ..
make -j$(nproc)
sudo make install

# Or build with Make
make release
sudo make install
```

### First Scan

```bash
# Full security assessment
red-osint 192.168.1.1

# OSINT reconnaissance only
red-osint --mode osint example.com

# Network scan with custom ports
red-osint --mode scan --ports 80,443,8080,3306 10.0.0.1

# Vulnerability assessment
red-osint --mode vuln --config config.json target.com
```

## 📖 Usage

### Command Line Options

```
Usage: red-osint [OPTIONS] <target>

OPTIONS:
  -m, --mode <mode>        Assessment mode: full, osint, scan, vuln
  -o, --output <dir>       Output directory (default: ./reports)
  -c, --config <file>      Configuration file
  -t, --timeout <ms>       Scan timeout in milliseconds (default: 3000)
  -j, --threads <n>        Max concurrent threads (default: 10)
  -p, --ports <ports>      Custom port list (comma-separated)
  -f, --format <format>    Report format: html, pdf, json (default: html)
  -v, --verbose            Verbose output
  -h, --help               Show help message
```

### Assessment Modes

#### Full Assessment (`--mode full`)
Complete security assessment including OSINT, network scanning, vulnerability assessment, and reporting.

```bash
red-osint --mode full --output ./my_reports target.com
```

#### OSINT Mode (`--mode osint`)
Passive reconnaissance using external APIs without sending packets to the target.

```bash
red-osint --mode osint --config api_keys.json 8.8.8.8
```

#### Scan Mode (`--mode scan`)
Active network reconnaissance with port scanning and service detection.

```bash
red-osint --mode scan --ports 1-1000 --threads 50 192.168.1.0/24
```

#### Vulnerability Mode (`--mode vuln`)
Security vulnerability assessment and CVE correlation.

```bash
red-osint --mode vuln --format json target.com
```

### Configuration

Create a configuration file to customize behavior and store API keys:

```json
{
  "api_keys": {
    "shodan_api_key": "YOUR_API_KEY_HERE",
    "virustotal_api_key": "YOUR_API_KEY_HERE"
  },
  "scanner": {
    "timeout_ms": 3000,
    "max_threads": 10,
    "common_ports": [21, 22, 23, 25, 53, 80, 443, 3306, 3389, 8080]
  },
  "report": {
    "format": "html",
    "output_directory": "./reports"
  }
}
```

Load configuration:

```bash
red-osint --config myconfig.json target.com
```

## 📚 Documentation

- **[User Guide](docs/Red-OSINT_Documentation.docx)**: Complete user documentation
- **[Architecture Analysis](docs/Architectural_Analysis_And_Improvements.docx)**: Technical architecture and improvements
- **[API Reference](docs/api-reference.md)**: Programmatic API documentation
- **[Plugin Development](docs/plugin-development.md)**: Guide to creating custom plugins

## 🔒 Security & Ethics

### Authorized Use Only

**This toolkit is designed exclusively for authorized security assessments.** Use only on systems you own or have explicit written permission to test.

### Ethical Guidelines

✅ **DO:**
- Obtain written authorization before any assessment
- Follow responsible disclosure practices
- Respect privacy and confidentiality
- Comply with all applicable laws and regulations

❌ **DON'T:**
- Scan systems without permission
- Use for malicious purposes
- Violate terms of service
- Cause service disruption

### Compliance

Red-OSINT supports compliance requirements including:
- PCI-DSS
- HIPAA
- SOC 2
- ISO 27001

## 🛠️ Development

### Building from Source

```bash
# Debug build
make debug

# Release build with optimizations
make release

# Run tests
make test

# Clean build artifacts
make clean
```

### Project Structure

```
red-osint-toolkit/
├── src/                    # Source code
│   ├── main.cpp
│   ├── osint_module.cpp
│   ├── network_scanner.cpp
│   ├── vulnerability_scanner.cpp
│   ├── report_generator.cpp
│   └── security_toolkit.cpp
├── include/                # Header files
│   └── security_toolkit.hpp
├── config/                 # Configuration files
│   └── default_config.json
├── docs/                   # Documentation
├── scripts/                # Utility scripts
├── tests/                  # Test suite
├── CMakeLists.txt         # CMake build configuration
├── Makefile               # Direct make build
└── README.md              # This file
```

### Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📊 Roadmap

### Version 1.1 (Q2 2026)
- [ ] Secure credential vault
- [ ] Database backend for results
- [ ] Async I/O implementation
- [ ] Enhanced error handling

### Version 1.2 (Q3 2026)
- [ ] Plugin system
- [ ] REST API
- [ ] Web interface
- [ ] Advanced caching

### Version 2.0 (Q4 2026)
- [ ] Distributed scanning
- [ ] Machine learning integration
- [ ] Cloud platform support
- [ ] Advanced analytics

## 🤝 Community

- **Issues**: [GitHub Issues](https://github.com/your-org/red-osint-toolkit/issues)
- **Discussions**: [GitHub Discussions](https://github.com/your-org/red-osint-toolkit/discussions)
- **Security**: Report security issues to security@red-osint.local

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Inspired by Kali Linux tool taxonomy
- Built on the shoulders of giants: Nmap, Shodan, OWASP
- Community contributors and security researchers

## ⚠️ Disclaimer

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND. The developers assume no liability for misuse or damage caused by this software. By using this tool, you agree to use it only for lawful purposes with proper authorization.

---

<div align="center">

**Red-OSINT Security Toolkit** • Built with ❤️ by security professionals, for security professionals

</div>

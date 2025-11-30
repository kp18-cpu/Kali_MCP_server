# Kali Pentest MCP Server - Educational Use Only

⚠️ **LEGAL WARNING**: This MCP server provides access to penetration testing tools. Only use on systems you own or have explicit written authorization to test. Unauthorized security testing is illegal in most jurisdictions.

## Purpose

This MCP server provides a secure interface for AI assistants to perform web application penetration testing using industry-standard Kali Linux tools. Designed for educational purposes and authorized security assessments only.

## Features

### Current Implementation

- **`nmap_scan`** - Network port scanning and service detection
- **`nikto_scan`** - Web server vulnerability scanning
- **`sqlmap_test`** - SQL injection vulnerability testing
- **`wpscan_check`** - WordPress security assessment
- **`dirb_enumerate`** - Directory and file enumeration
- **`searchsploit_lookup`** - Exploit database search
- **`searchsploit_details`** - Detailed exploit information retrieval

### Security Features

- Input sanitization to prevent command injection
- Target validation (localhost and private IPs only by default)
- Configurable allowed targets list
- Timeout protection on all commands
- Runs as non-root user in container
- Comprehensive logging

## Prerequisites

- Docker Desktop with MCP Toolkit enabled
- Docker MCP CLI plugin (`docker mcp` command)
- Basic understanding of penetration testing concepts
- Legal authorization to test target systems

## Installation

See the step-by-step instructions provided with the files.

## Usage Examples

In Claude Desktop, you can ask:

- "Scan localhost port 8080 for vulnerabilities using nmap"
- "Run a basic nikto scan on http://192.168.1.100"
- "Test http://localhost/login.php?id=1 for SQL injection"
- "Scan http://192.168.1.50 for WordPress vulnerabilities"
- "Enumerate directories on http://localhost:8080"
- "Search for Apache 2.4 exploits in searchsploit"
- "Get details for exploit EDB-12345"

### Scan Types

**Nmap scan types:**
- `basic` - Fast service version detection
- `service` - Service detection with default scripts
- `vuln` - Vulnerability scanning scripts
- `full` - Comprehensive scan with OS detection

**WPScan enumerate options:**
- `vp` - Vulnerable plugins
- `vt` - Vulnerable themes
- `u` - Users
- `ap` - All plugins
- `at` - All themes

**DIRB wordlist options:**
- `common` - Fast common paths scan
- `medium` - Medium wordlist
- `big` - Comprehensive wordlist

## Architecture


#!/bin/bash
# ============================================================
# ស្គ្រីបដំឡើងឧបករណ៍ Pentest ទាំងអស់ដោយស្វ័យប្រវត្តិ
# សាកល្បងលើ Kali Linux / Parrot OS / Debian-based
# រត់ដោយ: sudo bash install_missing_tools.sh
# ============================================================

# ពណ៌សម្រាប់បង្ហាញ
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}"
echo "╔══════════════════════════════════════════╗"
echo "║   🔧 INSTALL MISSING PENTEST TOOLS      ║"
echo "║   ដំឡើងឧបករណ៍ដែលបាត់ទាំងអស់        ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${NC}"

# ============================================================
# 1. UPDATE SYSTEM
# ============================================================
echo -e "\n${YELLOW}[1/10] កំពុងធ្វើបច្ចុប្បន្នភាពប្រព័ន្ធ...${NC}"
sudo apt update -y && sudo apt upgrade -y
echo -e "${GREEN}✅ បច្ចុប្បន្នភាពប្រព័ន្ធរួចរាល់!${NC}"

# ============================================================
# 2. INSTALL PYTHON & PIP
# ============================================================
echo -e "\n${YELLOW}[2/10] កំពុងដំឡើង Python3, Pip, និងកញ្ចប់ចាំបាច់...${NC}"
sudo apt install -y python3 python3-pip python3-venv python3-dev
sudo apt install -y build-essential libssl-dev libffi-dev
pip3 install --upgrade pip
echo -e "${GREEN}✅ Python3 & Pip រួចរាល់!${NC}"

# ============================================================
# 3. INSTALL GO LANGUAGE (សម្រាប់ Go tools)
# ============================================================
echo -e "\n${YELLOW}[3/10] កំពុងដំឡើង Go Language...${NC}"
if ! command -v go &> /dev/null; then
    wget -q https://go.dev/dl/go1.22.5.linux-amd64.tar.gz -O /tmp/go.tar.gz
    sudo rm -rf /usr/local/go
    sudo tar -C /usr/local -xzf /tmp/go.tar.gz
    echo 'export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin' >> ~/.bashrc
    echo 'export GOPATH=$HOME/go' >> ~/.bashrc
    export PATH=$PATH:/usr/local/go/bin:$HOME/go/bin
    rm /tmp/go.tar.gz
    echo -e "${GREEN}✅ Go Language រួចរាល់! (v1.22.5)${NC}"
else
    echo -e "${GREEN}✅ Go Language មានរួចហើយ ($(go version))${NC}"
fi

# ============================================================
# 4. INSTALL APT TOOLS (ឧបករណ៍ពី apt repository)
# ============================================================
echo -e "\n${YELLOW}[4/10] កំពុងដំឡើងឧបករណ៍ពី apt repository...${NC}"

# Core network tools
sudo apt install -y dnsutils whois curl wget jq netcat-openbsd
echo -e "  ✅ dnsutils, whois, curl, wget, jq, netcat"

# Scanning tools
sudo apt install -y nmap masscan
echo -e "  ✅ nmap, masscan"

# Web tools
sudo apt install -y nikto whatweb
echo -e "  ✅ nikto, whatweb"

# Fuzzing
sudo apt install -y dirsearch
echo -e "  ✅ dirsearch"

# SQL Injection
sudo apt install -y sqlmap
echo -e "  ✅ sqlmap"

# Brute force
sudo apt install -y hydra medusa
echo -e "  ✅ hydra, medusa"

# SSL/TLS
sudo apt install -y testssl.sh openssl
echo -e "  ✅ testssl.sh, openssl"

# Programming
sudo apt install -y git
echo -e "  ✅ git"

echo -e "${GREEN}✅ APT tools ទាំងអស់រួចរាល់!${NC}"

# ============================================================
# 5. INSTALL GO-BASED TOOLS
# ============================================================
echo -e "\n${YELLOW}[5/10] កំពុងដំឡើង Go-based tools...${NC}"

# Subdomain discovery
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest 2>/dev/null
echo -e "  ✅ subfinder"

go install -v github.com/tomnomnom/assetfinder@latest 2>/dev/null
echo -e "  ✅ assetfinder"

# URL discovery
go install -v github.com/lc/gau/v2/cmd/gau@latest 2>/dev/null
echo -e "  ✅ gau (Get All Urls)"

go install -v github.com/tomnomnom/waybackurls@latest 2>/dev/null
echo -e "  ✅ waybackurls"

go install -v github.com/projectdiscovery/katana/cmd/katana@latest 2>/dev/null
echo -e "  ✅ katana"

# Fuzzing
go install -v github.com/ffuf/ffuf@latest 2>/dev/null
echo -e "  ✅ ffuf"

go install -v github.com/OJ/gobuster/v3@latest 2>/dev/null
echo -e "  ✅ gobuster"

# Nuclei (template scanner)
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest 2>/dev/null
echo -e "  ✅ nuclei"

# KXSS (parameter XSS)
go install -v github.com/tomnomnom/hacks/kxss@latest 2>/dev/null
echo -e "  ✅ kxss"

# Haktrails
go install -v github.com/hakluke/haktrails@latest 2>/dev/null
echo -e "  ✅ haktrails"

# Unfurl
go install -v github.com/tomnomnom/unfurl@latest 2>/dev/null
echo -e "  ✅ unfurl"

# QSreplace
go install -v github.com/tomnomnom/qsreplace@latest 2>/dev/null
echo -e "  ✅ qsreplace"

echo -e "${GREEN}✅ Go tools ទាំងអស់រួចរាល់!${NC}"

# ============================================================
# 6. INSTALL PYTHON-BASED TOOLS
# ============================================================
echo -e "\n${YELLOW}[6/10] កំពុងដំឡើង Python-based tools...${NC}"

# Sublist3r
pip3 install sublist3r 2>/dev/null
echo -e "  ✅ sublist3r"

# Dalfox (XSS scanner)
pip3 install dalfox 2>/dev/null
echo -e "  ✅ dalfox"

# XSStrike
if [ ! -d "/opt/xsstrike" ]; then
    git clone https://github.com/s0md3v/XSStrike.git /opt/xsstrike 2>/dev/null
    cd /opt/xsstrike && pip3 install -r requirements.txt 2>/dev/null
    chmod +x xsstrike.py
    ln -sf /opt/xsstrike/xsstrike.py /usr/local/bin/xsstrike
fi
echo -e "  ✅ XSStrike"

# Arjun (parameter discovery)
pip3 install arjun 2>/dev/null
echo -e "  ✅ arjun"

# Dirsearch (already installed via apt, but ensure pip version)
pip3 install dirsearch 2>/dev/null
echo -e "  ✅ dirsearch (pip)"

# Telegram bot library
pip3 install python-telegram-bot aiofiles 2>/dev/null
echo -e "  ✅ python-telegram-bot"

# Requests, BeautifulSoup, etc
pip3 install requests beautifulsoup4 lxml 2>/dev/null
echo -e "  ✅ requests, beautifulsoup4"

# Colorama
pip3 install colorama termcolor 2>/dev/null
echo -e "  ✅ colorama, termcolor"

# httpx
pip3 install httpx 2>/dev/null
echo -e "  ✅ httpx"

echo -e "${GREEN}✅ Python tools ទាំងអស់រួចរាល់!${NC}"

# ============================================================
# 7. INSTALL ADDITIONAL RECON TOOLS
# ============================================================
echo -e "\n${YELLOW}[7/10] កំពុងដំឡើង Additional Recon Tools...${NC}"

# Amass
if ! command -v amass &> /dev/null; then
    sudo apt install -y amass 2>/dev/null || {
        go install -v github.com/OWASP/Amass/v3/...@master 2>/dev/null
    }
fi
echo -e "  ✅ amass"

# httprobe
go install -v github.com/tomnomnom/httprobe@latest 2>/dev/null
echo -e "  ✅ httprobe"

# meg
go install -v github.com/tomnomnom/meg@latest 2>/dev/null
echo -e "  ✅ meg"

# Ffuf (already installed, ensure latest)
echo -e "  ✅ ffuf (latest)"

# Httpx
go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest 2>/dev/null
echo -e "  ✅ httpx (Go)"

# Chaos
go install -v github.com/projectdiscovery/chaos-client/cmd/chaos@latest 2>/dev/null
echo -e "  ✅ chaos"

# Dnsx
go install -v github.com/projectdiscovery/dnsx/cmd/dnsx@latest 2>/dev/null
echo -e "  ✅ dnsx"

# Notify
go install -v github.com/projectdiscovery/notify/cmd/notify@latest 2>/dev/null
echo -e "  ✅ notify"

# Uncover (search engines API)
go install -v github.com/projectdiscovery/uncover/cmd/uncover@latest 2>/dev/null
echo -e "  ✅ uncover"

# Interactsh
go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest 2>/dev/null
echo -e "  ✅ interactsh-client"

echo -e "${GREEN}✅ Additional recon tools រួចរាល់!${NC}"

# ============================================================
# 8. INSTALL WORDLISTS
# ============================================================
echo -e "\n${YELLOW}[8/10] កំពុងដំឡើង Wordlists...${NC}"

# SecLists (បើគ្មាន)
if [ ! -d "/usr/share/seclists" ] && [ ! -d "/usr/share/wordlists/seclists" ]; then
    echo -e "  📥 កំពុងទាញយក SecLists (ប្រហែល 500MB)..."
    git clone https://github.com/danielmiessler/SecLists.git /usr/share/wordlists/seclists 2>/dev/null
    echo -e "  ✅ SecLists រួចរាល់! (ពាក្យរាប់លាន)"
else
    echo -e "  ✅ SecLists មានរួចហើយ"
fi

# RockYou (បើគ្មាន)
if [ ! -f "/usr/share/wordlists/rockyou.txt" ] && [ ! -f "/usr/share/wordlists/rockyou.txt.gz" ]; then
    echo -e "  📥 កំពុងទាញយក RockYou... (ប្រហែល 140MB)"
    wget -q "https://github.com/praetorian/secbff/raw/main/data/rockyou.txt" \
      -O /usr/share/wordlists/rockyou.txt 2>/dev/null || \
    apt install -y wordlist-rockyou 2>/dev/null
    echo -e "  ✅ RockYou រួចរាល់!"
else
    echo -e "  ✅ RockYou មានរួចហើយ"
    # Unzip if needed
    if [ -f "/usr/share/wordlists/rockyou.txt.gz" ]; then
        gunzip -f /usr/share/wordlists/rockyou.txt.gz 2>/dev/null
    fi
fi

# Dirb common
if [ ! -f "/usr/share/wordlists/dirb/common.txt" ]; then
    sudo apt install -y dirb 2>/dev/null
fi
echo -e "  ✅ dirb common wordlist"

# Dirbuster
if [ ! -d "/usr/share/wordlists/dirbuster" ]; then
    sudo apt install -y dirbuster 2>/dev/null
fi
echo -e "  ✅ dirbuster wordlists"

# FuzzDB
if [ ! -d "/usr/share/fuzzdb" ]; then
    git clone https://github.com/fuzzdb-project/fuzzdb.git /usr/share/fuzzdb 2>/dev/null
fi
echo -e "  ✅ FuzzDB"

echo -e "${GREEN}✅ Wordlists ទាំងអស់រួចរាល់!${NC}"

# ============================================================
# 9. INSTALL ADDITIONAL UTILITIES
# ============================================================
echo -e "\n${YELLOW}[9/10] កំពុងដំឡើង Utilities បន្ថែម...${NC}"

# Screen / Tmux
sudo apt install -y screen tmux
echo -e "  ✅ screen, tmux"

# Htop
sudo apt install -y htop btop
echo -e "  ✅ htop, btop"

# Zip/Unzip
sudo apt install -y zip unzip p7zip-full
echo -e "  ✅ zip, unzip, p7zip"

# Text processing
sudo apt install -y ripgrep fd-find bat exa
echo -e "  ✅ ripgrep, fd-find, bat, exa"

# Network
sudo apt install -y net-tools iperf3 mtr traceroute
echo -e "  ✅ net-tools, iperf3, mtr, traceroute"

# HTTPie
pip3 install httpie 2>/dev/null
echo -e "  ✅ httpie"

# yq (YAML processor)
sudo apt install -y yq 2>/dev/null || pip3 install yq 2>/dev/null
echo -e "  ✅ yq"

# Tmuxinator
gem install tmuxinator 2>/dev/null || sudo apt install -y tmuxinator 2>/dev/null
echo -e "  ✅ tmuxinator"

# JQ (already installed, but ensure)
echo -e "  ✅ jq"

echo -e "${GREEN}✅ Utilities ទាំងអស់រួចរាល់!${NC}"

# ============================================================
# 10. VERIFY ALL INSTALLATIONS
# ============================================================
echo -e "\n${YELLOW}[10/10] កំពុងផ្ទៀងផ្ទាត់ឧបករណ៍ទាំងអស់...${NC}"

# បញ្ជីឧបករណ៍ដែលត្រូវផ្ទៀងផ្ទាត់
TOOLS=(
    "dig" "nslookup" "host"
    "nmap" "masscan"
    "whatweb"
    "ffuf" "gobuster" "dirsearch"
    "sqlmap"
    "dalfox" "xsstrike"
    "subfinder" "sublist3r" "amass" "assetfinder"
    "gau" "katana" "waybackurls"
    "hydra" "medusa"
    "testssl.sh"
    "nikto" "nuclei"
    "curl" "jq" "whois"
    "git"
    "python3" "pip3"
    "go"
    "httpx" "dnsx" "chaos"
    "kxss" "unfurl"
    "interactsh-client"
)

echo ""
echo -e "${BLUE}╔══════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║         📊 VERIFICATION RESULTS          ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════╝${NC}"
echo ""

INSTALLED=0
MISSING=0
MISSING_LIST=""

for tool in "${TOOLS[@]}"; do
    if command -v "$tool" &> /dev/null; then
        echo -e "  ${GREEN}✅${NC} $tool"
        ((INSTALLED++))
    else
        echo -e "  ${RED}❌${NC} $tool"
        ((MISSING++))
        MISSING_LIST="$MISSING_LIST $tool"
    fi
done

# ពិនិត្យបណ្ណាល័យ Python
PYTHON_PACKAGES=(
    "python-telegram-bot" "requests" "beautifulsoup4" 
    "colorama" "termcolor" "httpx" "aiofiles" "arjun"
)

for pkg in "${PYTHON_PACKAGES[@]}"; do
    if pip3 show "$pkg" &> /dev/null; then
        echo -e "  ${GREEN}✅${NC} $pkg (Python)"
        ((INSTALLED++))
    else
        echo -e "  ${RED}❌${NC} $pkg (Python)"
        ((MISSING++))
        MISSING_LIST="$MISSING_LIST $pkg (Python)"
    fi
done

echo ""
echo -e "${BLUE}════════════════════════════════════════════${NC}"
echo -e "${GREEN}✅ ឧបករណ៍ដែលបានដំឡើង: $INSTALLED${NC}"
echo -e "${RED}❌ ឧបករណ៍ដែលនៅបាត់: $MISSING${NC}"
echo -e "${BLUE}════════════════════════════════════════════${NC}"

# ============================================================
# SUMMARY & SAVE TO FILE
# ============================================================
SUMMARY_FILE="$HOME/tool_installation_report.txt"
{
    echo "=========================================="
    echo "📊 TOOL INSTALLATION REPORT"
    echo "Date: $(date)"
    echo "=========================================="
    echo ""
    echo "✅ Installed: $INSTALLED"
    echo "❌ Missing: $MISSING"
    echo ""
    if [ -n "$MISSING_LIST" ]; then
        echo "Missing tools:"
        for t in $MISSING_LIST; do
            echo "  - $t"
        done
    fi
    echo ""
    echo "=========================================="
    echo "System Info:"
    echo "OS: $(cat /etc/os-release | grep PRETTY_NAME | cut -d'=' -f2 | tr -d '\"')"
    echo "Kernel: $(uname -r)"
    echo "Arch: $(uname -m)"
} > "$SUMMARY_FILE"

echo ""
echo -e "${GREEN}📄 របាយការណ៍ត្រូវបានរក្សាទុកក្នុង: ${SUMMARY_FILE}${NC}"
echo ""

# ============================================================
# GENERATE INSTALL COMMANDS FOR REMAINING TOOLS
# ============================================================
if [ $MISSING -gt 0 ]; then
    echo -e "${YELLOW}⚠️ មានឧបករណ៍ $MISSING នៅបាត់!${NC}"
    echo -e "${YELLOW}សូមដំឡើងតាមពាក្យបញ្ជាខាងក្រោម៖${NC}"
    echo ""
    
    for tool in $MISSING_LIST; do
        case "$tool" in
            "xsstrike") echo "  # XSStrike: cd /opt/xsstrike && python3 xsstrike.py" ;;
            "dalfox") echo "  # dalfox: pip3 install dalfox" ;;
            "sublist3r") echo "  # sublist3r: pip3 install sublist3r" ;;
            "arjun") echo "  # arjun: pip3 install arjun" ;;
            "dirsearch") echo "  # dirsearch: sudo apt install -y dirsearch" ;;
            "katana") echo "  # katana: go install -v github.com/projectdiscovery/katana/cmd/katana@latest" ;;
            "nuclei") echo "  # nuclei: go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest" ;;
            "httpx") echo "  # httpx: go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest" ;;
            "dnsx") echo "  # dnsx: go install -v github.com/projectdiscovery/dnsx/cmd/dnsx@latest" ;;
            "masscan") echo "  # masscan: sudo apt install -y masscan" ;;
            "testssl.sh") echo "  # testssl.sh: sudo apt install -y testssl.sh" ;;
            "medusa") echo "  # medusa: sudo apt install -y medusa" ;;
            "interactsh-client") echo "  # interactsh: go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest" ;;
            "kxss") echo "  # kxss: go install -v github.com/tomnomnom/hacks/kxss@latest" ;;
            "unfurl") echo "  # unfurl: go install -v github.com/tomnomnom/unfurl@latest" ;;
            *) echo "  # $tool: sudo apt install -y $tool 2>/dev/null || pip3 install $tool 2>/dev/null" ;;
        esac
    done
else
    echo -e "${GREEN}🎉 ឧបករណ៍ទាំងអស់ត្រូវបានដំឡើងដោយជោគជ័យ!${NC}"
    echo -e "${GREEN}🎉 All tools installed successfully!${NC}"
fi

echo ""
echo -e "${BLUE}════════════════════════════════════════════${NC}"
echo -e "${GREEN}💡 ឥឡូវអ្នកអាចរត់ Telegram Bot បានហើយ!${NC}"
echo -e "${GREEN}💡 Run: python3 boostroyal_pentest_bot.py${NC}"
echo -e "${BLUE}════════════════════════════════════════════${NC}"

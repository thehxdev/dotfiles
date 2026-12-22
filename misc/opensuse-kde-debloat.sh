#!/usr/bin/env bash
# Debloat an openSUSE Tumbleweed KDE Plasma installation to a minimal Plasma
# desktop by removing optional KDE applications, add-ons, services, and
# integration packages, using openSUSE patterns where possible and optional
# zypper locking to keep them out.

set -euo pipefail

LOCK_COMMENT="KDE Plasma minimal debloat"

DRY_RUN=0
LOCK=0
LOCK_ONLY=0
SHOW_LIST=0

usage() {
    cat <<EOF
Usage: $0 [OPTIONS]

Remove optional KDE Plasma applications and extras while keeping the core
Plasma desktop intact.

Options:
  --lock        Add zypper locks for the blacklisted packages/patterns.
  --lock-only   Only add zypper locks; do not remove installed packages.
  --dry-run     Show what would be done without changing the system.
  -l, --list    Print the blacklisted package list and exit.
  -h, --help    Show this help.

Actual changes require root (for example: sudo $0).
EOF
}

while (( $# > 0 )); do
    case "$1" in
        --lock)      LOCK=1 ;;
        --lock-only) LOCK=1; LOCK_ONLY=1 ;;
        --dry-run)   DRY_RUN=1 ;;
        -l|--list)   SHOW_LIST=1 ;;
        -h|--help)   usage; exit 0 ;;
        *)
            printf 'error: unknown argument: %s\n' "$1" >&2
            usage >&2
            exit 2
            ;;
    esac
    shift
done

# Packages removed and locked to keep Plasma minimal. Core Plasma components
# required by plasma6-session, plasma6-desktop, or plasma6-workspace are
# intentionally not listed.
PACKAGES=(
    # Basic desktop applications
    drkonqi6                           # KDE crash handler and reporter
    keditbookmarks                     # bookmark editor
    krename                            # batch file renamer
    kwrite                             # lightweight KDE text editor
    okular-mobile                      # mobile UI for the Okular document viewer
    oxygen6-cursors                    # Oxygen cursor theme
    yakuake                            # drop-down terminal emulator

    # Accessibility
    kmouth                             # speech synthesizer frontend

    # Utilities and system tools
    kbackup                            # simple backup utility
    kcalc                              # scientific calculator
    kcron                              # cron job configuration tool
    kdebugsettings                     # debug logging configuration for KDE applications
    kdiff3                             # file and directory comparison tool
    kgpg                               # GnuPG encryption frontend
    khelpcenter                        # KDE help and documentation viewer
    kjournald                          # Qt browser for journald logs
    kalm                               # breathing techniques helper
    kronometer                         # stopwatch application
    krusader                           # twin-panel file manager
    kshutdown                          # graphical shutdown utility
    ksshaskpass6                       # ssh-askpass helper for Plasma
    ksystemlog                         # system log viewer
    ktimer                             # countdown timer
    ktimetracker                       # personal time tracker
    kwalletmanager                     # KDE Wallet manager
    kweather                           # weather application for Plasma
    partitionmanager                   # disk and partition manager

    # Development tools
    kdesdk-scripts                     # KDE development scripts
    kdesdk-scripts-kf6-porting         # scripts for porting applications to KF6
    kdesdk-thumbnailers                # translation file thumbnail generators
    kdesvn                             # Subversion client for KDE
    kdevelop                           # C/C++ and multi-language IDE
    kdevelop-pg-qt                     # parser generator for Qt/KDE applications
    kdevelop-plugin-php                # PHP language support for KDevelop
    kdevelop-plugin-python3            # Python language support for KDevelop
    kdevplatform                       # base libraries for KDevelop
    kommit                             # graphical Git client
    kpartloader                        # development tool for testing KParts
    kuiviewer                          # Qt Designer UI file viewer

    # Education and science
    cantor                             # worksheet GUI for mathematical software
    kdeedu-data                        # shared data files for KDE education applications
    kstars                             # desktop planetarium
    marble-kde                         # KDE frontend for Marble with additional Plasmoids and wallpapers

    # Games
    bomber                             # Game involving the invasion of cities with a plane
    kajongg                            # 4 Player Mahjongg game
    kdegames-carddecks-default         # Default Card Decks for KDE Games
    kdegames-carddecks-other           # Further Card Decks for KDE Games

    # Graphics and photography
    kgeotag                            # A photo geotagging utility
    kimagemapeditor                    # HTML Image Map Editor
    koko                               # Kirigami based gallery application
    kphotoalbum                        # A photo administration utility
    krita-plugin-gmic                  # GMIC plugin for krita
    skanlite                           # Image Scanner Application

    # Internet and communication
    falkon                             # Modern web browser
    falkon-kde                         # Plugin for tighter integration of KDE technologies
    kaccounts-integration              # KDE online accounts integration
    kaccounts-providers                # online account providers for KDE
    kaddressbook-doc                   # documentation for KAddressBook
    kaidan                             # A XMPP client based on KDE Framework
    kasts                              # Kirigami-based podcast player
    kdepim-addons                      # add-ons for KDE PIM applications
    kdepim-runtime                     # Akonadi resources for KDE PIM applications
    kget                               # download manager
    kmail-account-wizard               # account setup wizard for KMail
    kmail-application-icons            # icon set for KMail
    konqueror                          # KDE File Manager and Browser
    konqueror-plugins                  # extra plugins for Konqueror
    krdc                               # remote desktop client
    krdp6                              # RDP Server for Plasma
    krfb                               # VNC/RFB screen sharing server
    ktnef                              # viewer for TNEF email attachments
    ktorrent                           # BitTorrent client
    ktrip                              # public transport assistant
    neochat                            # A chat client for Matrix, the decentralized communication protocol
    pim-data-exporter                  # data exporter for KDE PIM applications
    pim-sieve-editor                   # Sieve script editor for KDE PIM applications
    tokodon                            # Mastodon client by KDE

    # Multimedia
    dragonplayer                       # multimedia player
    elisa                              # music player and collection organizer
    haruna                             # Qt/QML video player based on libmpv
    juk                                # jukebox music player
    k3b                                # CD/DVD/Blu-ray burning application
    kaffeine                           # VLC-based multimedia player
    kamoso                             # webcam photo and video application
    kdenlive                           # non-linear video editor
    kmix                               # sound mixer
    kwave                              # sound editor
    plasma-camera                      # camera application for Plasma Mobile
    webcamoid                          # webcam application and Plasma applet

    # Office, notes, and personal organization
    calligraplan                       # project management application
    kalarm                             # personal alarm scheduler
    kbibtex                            # BibTeX bibliography manager
    kile                               # LaTeX source editor and TeX shell
    klevernotes                        # note taking and management application
    kmymoney                           # personal finance manager
    kontrast                           # color contrast checker
    marknote                           # rich text notes editor

    # Plasma add-ons, optional services, and integrations
    colord-kde                         # color management integration for KDE
    discover6                          # KDE Plasma software center
    discover6-backend-flatpak          # Flatpak backend for Discover
    discover6-backend-fwupd            # fwupd firmware backend for Discover
    discover6-backend-packagekit       # PackageKit backend for Discover
    discover6-notifier                 # update notifier for Discover
    kde-inotify-survey                 # monitor inotify limits and notify the user
    kdeplasma6-addons                  # additional Plasma 6 widgets
    kdenetwork-filesharing             # KDE network file sharing integration
    kdegraphics-thumbnailers           # graphics file thumbnail generators
    kgamma6                            # display gamma configuration module
    kio-gdrive                         # Google Drive KIO integration
    kio-stash                          # KIO slave for stashing temporary files
    kio_audiocd                        # KIO slave for audio CDs
    kio_iso                            # KIO slave for ISO images
    kio_perldoc                        # KIO slave for browsing Perl documentation
    koi                                # theme scheduling for KDE Plasma
    merkuro-plasmoid                   # Plasma widget for viewing address book contacts
    plasma-pass                        # Plasma widget for the pass password manager
    plasma-phonebook                   # Plasma Mobile phonebook
    plasma-settings                    # Plasma Mobile settings application
    plasma6-bigscreen                  # Plasma shell for TVs
    plasma6-firewall                   # Plasma firewall configuration module
    plasma6-kup                        # KDE frontend for bup backups
    plasma6-mobile                     # Plasma shell for mobile devices
    plasma6-nano                       # minimal Plasma shell for embedded devices
    plasma6-nm-fortisslvpn             # FortiGate SSL VPN plugin for plasma6-nm
    plasma6-nm-iodine                  # Iodine VPN plugin for plasma6-nm
    plasma6-nm-l2tp                    # L2TP VPN plugin for plasma6-nm
    plasma6-nm-libreswan               # Libreswan VPN plugin for plasma6-nm
    plasma6-nm-sstp                    # SSTP VPN plugin for plasma6-nm
    plasma6-nm-strongswan              # strongSwan VPN plugin for plasma6-nm
    plasma6-nm-vpnc                    # vpnc VPN plugin for plasma6-nm
    plasma6-sdk                        # Plasma SDK tools
    plasma6-thunderbolt                # Plasma frontend for Thunderbolt security levels
    plasma6-vault                      # Plasma applet and services for encrypted vaults
    plasma6-vault-backend-cryfs        # cryfs backend for plasma6-vault
    plasma6-vault-backend-encfs        # encfs backend for plasma6-vault
    plasma6-vault-backend-gocryptfs    # gocryptfs backend for plasma6-vault
    plasma6-welcome                    # onboarding wizard for Plasma
    supergfxctl-plasmoid               # Plasma applet for supergfxctl
)

# Patterns whose KDE applications are covered by this blacklist. Locking these
# patterns replaces many individual package locks; their installable packages
# are also expanded at runtime so installed applications are still removed.
PATTERNS=(
    patterns-kde-kde_games             # KDE games
    patterns-kde-kde_edutainment       # KDE education applications
    patterns-kde-kde_ide               # KDE development tools
    patterns-kde-kde_imaging           # KDE graphics applications
    patterns-kde-kde_internet          # KDE internet applications
    patterns-kde-kde_pim               # KDE PIM suite
    patterns-kde-kde_utilities         # KDE utility applications
)

# Packages referenced by the patterns above that must never be removed.
PRESERVE_PACKAGES=(
    kate                               # basic text editor
    gwenview                           # basic image viewer
    okular                             # basic document viewer
    libjpeg-turbo                      # system JPEG library
)

pattern_packages() {
    (( $# > 0 )) || return 0
    LC_ALL=C zypper --non-interactive --no-refresh info \
        --requires --recommends --suggests "$@" 2>/dev/null |
        awk '
            /^Information for package / {
                in_deps = 0
                next
            }
            /^(Requires|Recommends|Suggests)[[:space:]]*:/ {
                in_deps = 1
                next
            }
            /^[[:space:]]*$/ {
                in_deps = 0
                next
            }
            /^[^[:space:]]/ {
                in_deps = 0
                next
            }
            in_deps && /^[[:space:]]+[^[:space:]]/ {
                line = $0
                sub(/^[[:space:]]+/, "", line)
                if (line ~ /^\(/ || line ~ /^pattern\(\)/) next
                split(line, fields, /[[:space:]]+/)
                if (fields[1] ~ /^[A-Za-z0-9_.+-]+$/) print fields[1]
            }
        ' | sort -u
}

if ! command -v zypper >/dev/null 2>&1; then
    printf 'error: zypper not found\n' >&2
    exit 1
fi

pattern_pkg_list=$(pattern_packages "${PATTERNS[@]}")

declare -A preserve=()
for pkg in "${PRESERVE_PACKAGES[@]}"; do
    preserve["$pkg"]=1
done

declare -A seen=()
effective_packages=()
for pkg in "${PACKAGES[@]}"; do
    if [[ -z "${preserve[$pkg]:-}" && -z "${seen[$pkg]:-}" ]]; then
        seen["$pkg"]=1
        effective_packages+=("$pkg")
    fi
done

while IFS= read -r pkg; do
    if [[ -z "$pkg" || -n "${preserve[$pkg]:-}" || -n "${seen[$pkg]:-}" ]]; then
        continue
    fi
    seen["$pkg"]=1
    effective_packages+=("$pkg")
done <<< "$pattern_pkg_list"

if (( SHOW_LIST == 1 )); then
    printf '%s\n' "${effective_packages[@]}"
    exit 0
fi

if ! command -v rpm >/dev/null 2>&1; then
    printf 'error: rpm not found\n' >&2
    exit 1
fi

if (( DRY_RUN == 0 )) && (( EUID != 0 )); then
    printf 'error: run as root (for example: sudo %s)\n' "$0" >&2
    exit 1
fi

declare -A installed=()
while IFS= read -r pkg; do
    installed["$pkg"]=1
done < <(rpm -qa --qf '%{NAME}\n')

declare -A locked=()
while IFS= read -r pkg; do
    if [[ -n "$pkg" ]]; then
        locked["$pkg"]=1
    fi
done < <(
    zypper --non-interactive locks 2>/dev/null | awk -F'|' '
        NR > 2 {
            name = $2
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", name)
            if (name != "") print name
        }
    '
)

if (( LOCK_ONLY == 0 )); then
    to_remove=()
    for pkg in "${effective_packages[@]}"; do
        if [[ -n "${installed[$pkg]:-}" ]]; then
            to_remove+=("$pkg")
        fi
    done

    if (( ${#to_remove[@]} == 0 )); then
        echo "No blacklisted packages are installed."
    elif (( DRY_RUN == 1 )); then
        echo "Would remove these installed packages:"
        printf '  %s\n' "${to_remove[@]}"
    else
        to_unlock=()
        for pkg in "${to_remove[@]}"; do
            if [[ -n "${locked[$pkg]:-}" ]]; then
                to_unlock+=("$pkg")
            fi
        done

        if (( ${#to_unlock[@]} > 0 )); then
            echo "Removing existing locks for packages to be removed:"
            printf '  %s\n' "${to_unlock[@]}"
            zypper --non-interactive removelock --type package "${to_unlock[@]}"
            for pkg in "${to_unlock[@]}"; do
                unset "locked[$pkg]"
            done
        fi

        echo "Removing installed packages:"
        printf '  %s\n' "${to_remove[@]}"
        zypper --non-interactive remove --clean-deps --type package "${to_remove[@]}"
    fi
fi

if (( LOCK == 1 )); then
    lock_targets=("${PATTERNS[@]}" "${PACKAGES[@]}")
    to_lock=()
    for pkg in "${lock_targets[@]}"; do
        if [[ -z "${locked[$pkg]:-}" ]]; then
            to_lock+=("$pkg")
        fi
    done

    if (( ${#to_lock[@]} == 0 )); then
        echo "All blacklisted packages are already locked."
    elif (( DRY_RUN == 1 )); then
        echo "Would add zypper locks for:"
        printf '  %s\n' "${to_lock[@]}"
    else
        echo "Adding zypper locks for:"
        printf '  %s\n' "${to_lock[@]}"
        zypper --non-interactive addlock --type package --comment "$LOCK_COMMENT" "${to_lock[@]}"
        echo "Done. View locks with: zypper locks"
    fi
fi

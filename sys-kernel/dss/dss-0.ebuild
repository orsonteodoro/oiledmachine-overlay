# Copyright 2025-2026 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# This ebuild and metadata.xml uses AI based synthetic data or clarification/notes.

# This package is WIP

# TODO package:
# prowler

# For the compliant, only certified components (e.g. FIPS) should be listed.

#
# The differences and capabilities between open-source EDRs to evaluate
# capabilities coverage required by different data security policies.
#
# OSSEC
#
#   Logging
#   FIM
#   Policy enforcement
#   Older implementation
#
# Wazuh
#
#   Secure config (check tampering)
#   Secure system (deps -> CVE mapping)
#   Track & monitor (log)
#   Regular test (FIM)
#   Recent implementation, a fork of OSSEC
#

#HOST_TYPE_IUSE:
#	"audit"		# Computer #1
#	"+production"	# Computer #2, same as !audit

# Assets - Hardware, servers, endpoints, cloud workloads, network devices under SOC protection
# EDR - Endpoint Detection and Response [behavioral analysis, remediation, active containment]
# Endpoint - User facing devices (laptops, mobile phones, workstations)
# FIM - File Integrity Monitoring.  In OSSEC, FIM is a feature/module of HIDS.
# DMZ - Demilitarized Zone [network Segment in the middle between internal and external network]
# IC - Internal Chokepoint [between critical network segments and VLANs to detect lateral movement]
# IE - Internet Edge [inside or outside the perimeter of the firewall]
# IDS - Intrustion Detection System [alert of signature/policy violations on system or network]
#   HIDS - Host-based IDS
#   NIDS - Network-based IDS
# SEIM - Security Information and Event Management [the software in SOC]
# SOC - Security Operations Center [monitoring center]
# XDR - Extended Detection and Response [aggregates and correlates across assets beyond endpoints]

inherit secure-version

ANTIVIRUS_IUSE=(
	"clamav"
)

AUDITING_IUSE=(
	"lynis"
	"openscap"
)

CLOUD_COMPLIANCE_IUSE=(
	"prowler"
)

DATA_ENCRYPTION_IUSE=(
	"dm-crypt"
	"ecryptfs"
	"veracrypt"
)

FIM_IUSE=(
	"aide"
	"ossec"
	"samhain"
	"tripwire"
	"wazuh"
)

FIREWALL_IUSE=(
	"firewalld"
	"iptables"
	"nftables"
	"shorewall"
	"ufw"
)

HIDS_IUSE=(
	"ossec"
	"wazuh"
)

NIDS_IUSE=(
	"snort"
)

LOGGER_IUSE=(
	"auditd"
	"ossec"
	"rsyslog"
	"syslog-ng"
	"wazuh"
)

LSM_IUSE=(
	"apparmor"
	"selinux"
	"smack"
	"tomoyo"
)

NTP_IUSE=(
	"chrony"
	"ntpsec"
)

PASSWORD_MANAGER_IUSE=(
	"keepass"
	"keepassxc"
	"kpcli"
	"secrets"
)

PROFILES_IUSE=(
	"casual"
	"compliant"
	"flexible"
)

SANDBOX_IUSE=(
	"firejail"
)

SECURITY_ARCHITECTURE_ROLE=(
	"dmz"
	"endpoint"
	"internal-chokepoint"
	"internet-edge"
	"soc"
)

inherit chkl secure-timestamp secure-version verify-binutils

DESCRIPTION="Requirements for security-critical secure data storage"
KEYWORDS="~amd64 ~arm64"
LICENSE="metapackage"
IUSE="
${ANTIVIRUS_IUSE[@]}
${AUDITING_IUSE[@]}
${CLOUD_COMPLIANCE_IUSE[@]}
${DATA_ENCRYPTION_IUSE[@]}
${FIM_IUSE[@]}
${FIREWALL_IUSE[@]}
${HIDS_IUSE[@]}
${LOGGER_IUSE[@]}
${LSM_IUSE[@]}
${NIDS_IUSE[@]}
${NTP_IUSE[@]}
${PASSWORD_MANAGER_IUSE[@]}
${PROFILES_IUSE[@]}
${SANDBOX_IUSE[@]}
${SECURITY_ARCHITECTURE_ROLE[@]}
audit +file-transfers +enforce
ebuild_revision_72
"
REQUIRED_USE="
	?? (
		rsyslog
		syslog-ng
	)
	^^ (
		${PROFILES_IUSE[@]}
	)

	^^ (
		${SECURITY_ARCHITECTURE_ROLE[@]}
	)

	!audit? (
		!lynis
		!openscap
		casual? (
			!auditd
			!aide
			!nftables
		)
	)

	audit? (
		casual? (
			auditd
			aide
			nftables
		)
		|| (
			lynis
			openscap
		)
	)

	compliant? (
		!aide
		!ecryptfs
		!iptables
		!keepass
		!keepassxc
		!kpcli
		!samhain
		!secrets
		!shorewall
		!smack
		!tomoyo
		!veracrypt
	)

	aide? (
		!casual
		^^ (
			compliant
			flexible
		)
	)
	apparmor? (
		!selinux
		^^ (
			casual
			compliant
			flexible
		)
	)
	auditd? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	chrony? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	clamav? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	dm-crypt? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	ecryptfs? (
		!compliant
		^^ (
			casual
			flexible
		)
	)
	firejail? (
		casual
		!compliant
	)
	firewalld? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	iptables? (
		!casual
		^^ (
			compliant
			flexible
		)
	)
	keepass? (
		!compliant
	)
	keepassxc? (
		!compliant
	)
	kpcli? (
		!compliant
	)
	lynis? (
		audit
	)
	nftables? (
		!casual
		^^ (
			compliant
			flexible
		)
	)
	ntpsec? (
		^^ (
			casual
			flexible
		)
	)
	openscap? (
		!casual
		audit
		audit? (
			^^ (
				compliant
				flexible
			)
		)
	)
	ossec? (
		!casual
		^^ (
			compliant
			flexible
		)
	)
	rsyslog? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	samhain? (
		!casual
		!compliant
		flexible
	)
	shorewall? (
		!casual
		^^ (
			flexible
		)
	)
	secrets? (
		!compliant
	)
	selinux? (
		!apparmor
		!casual
		^^ (
			compliant
			flexible
		)
	)
	shorewall? (
		^^ (
			flexible
		)
	)
	smack? (
		!casual
		!compliant
		flexible
	)
	snort? (
		!endpoint
		!soc
		^^ (
			internal-chokepoint
			internet-edge
			dmz
		)
	)
	syslog-ng? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	tomoyo? (
		!casual
		!compliant
		flexible
	)
	tripwire? (
		!casual
		!compliant
		flexible
	)
	ufw? (
		^^ (
			casual
			compliant
			flexible
		)
	)
	veracrypt? (
		!compliant
		^^ (
			casual
			flexible
		)
	)
	wazuh? (
		!casual
		^^ (
			endpoint
			soc
		)
		^^ (
			compliant
			flexible
		)
	)

	casual? (
		!audit? (
			|| (
				${PASSWORD_MANAGER_IUSE[@]}
			)
			firejail

			!iptables
			!nftables
			!shorewall

			!ossec
			!wazuh

			!snort

			!aide
			!samhain
			!tripwire

			!lynis
			!openscap

			!selinux
			!smack
			!tomoyo
		)

		audit? (
			auditd
			lynis

			aide
		)

		?? (
			rsyslog
			syslog-ng
		)

		?? (
			firewalld
			ufw
		)

		^^ (
			chrony
			ntpsec
		)
	)
	compliant? (
		audit? (
			|| (
				lynis
				openscap
			)
		)

		^^ (
			ossec
			tripwire
			wazuh
		)
		clamav

		dm-crypt

		^^ (
			firewalld
			nftables
			ufw
		)

		auditd
		^^ (
			rsyslog
			syslog-ng
		)

		^^ (
			apparmor
			selinux
		)
		|| (
			apparmor
			selinux
		)

		^^ (
			chrony
			ntpsec
		)

	)
	flexible? (
		audit? (
			|| (
				lynis
				openscap
			)
		)

		|| (
			aide
			ossec
			samhain
			tripwire
			wazuh
		)
		clamav

		|| (
			dm-crypt
			ecryptfs
			veracrypt
		)

		^^ (
			chrony
			ntpsec
		)

		^^ (
			firewalld
			iptables
			nftables
			shorewall
			ufw
		)

		auditd
		^^ (
			rsyslog
			syslog-ng
		)

		^^ (
			apparmor
			selinux
		)
		|| (
			apparmor
			selinux
			smack
			tomoyo
		)
	)
"
SLOT="0"

# Never leave the audit tool in production because can be weaponized for
# reconnaissance to find other weaknesses to chain to increase the impact.

AUDIT_DEPENDS="
	!lynis (
		!app-forensics/lynis
	)
	!openscap? (
		!app-forensics/openscap
	)
	lynis? (
		app-forensics/lynis[audit]
	)
	openscap? (
		app-forensics/openscap[oscap,python]
	)
"

ANTIVIRUS_DEPENDS="
	!clamav? (
		!app-antivirus/clamav
	)
	clamav? (
		app-antivirus/clamav[milter,unrar]
	)
"

CLOUD_COMPLIANCE_DEPENDS="
	!prowler? (
		!app-admin/prowler
	)
	prowler? (
		app-admin/prowler
	)
"

FIM_DEPENDS="
	!aide? (
		app-forensics/aide
	)
	!samhain? (
		!app-forensics/samhain
	)
	!tripwire? (
		!app-admin/tripwire
	)
	aide? (
		app-forensics/aide[acl,zlib]
	)
	samhain? (
		app-forensics/samhain[mysql,postgres]
	)
	tripwire? (
		app-admin/tripwire[ssl]
	)
"

NIDS_DEPENDS="
	!snort? (
		!net-analyzer/snort
	)
	snort? (
		!audit? (
			net-analyzer/snort[flexresp]
		)
		audit? (
			net-analyzer/snort[openappid]
		)
	)
"

DATA_ENCRYPTION_DEPENDS="
	!dm-crypt? (
		!sys-fs/cryptsetup
	)
	!ecryptfs? (
		!sys-fs/ecryptfs-utils
	)
	!veracrypt? (
		!app-crypt/veracrypt
	)
	app-crypt/gnupg[smartcard,ssl]
	dm-crypt? (
		sys-fs/cryptsetup
	)
	ecryptfs? (
		sys-fs/ecryptfs-utils
	)
	veracrypt? (
		app-crypt/veracrypt
	)
"

HIDS_DEPENDS="
	!ossec? (
		!net-analyzer/ossec-hids
	)
	!wazuh? (
		!app-admin/wazuh-agent
		!app-admin/wazuh-docker
	)
	ossec? (
		net-analyzer/ossec-hids
	)
	wazuh? (
		endpoint? (
			>=app-admin/wazuh-agent-${WAZUH_PV}
		)
		soc? (
			>=app-admin/wazuh-docker-${WAZUH_PV}
		)
	)
"

FIREWALL_DEPENDS="
	!firewalld? (
		!net-firewall/firewalld
	)
	!iptables? (
		!net-firewall/iptables
	)
	!nftables? (
		!net-firewall/nftables
	)
	!shorewall? (
		!net-firewall/shorewall
	)
	!ufw? (
		!net-firewall/ufw
	)
	firewalld? (
		net-firewall/firewalld
	)
	iptables? (
		net-firewall/iptables
	)
	nftables? (
		net-firewall/nftables
	)
	shorewall? (
		net-firewall/shorewall
	)
	ufw? (
		net-firewall/ufw
	)
"

LOGGER_DEPENDS="
	!auditd? (
		!sys-process/audit
	)
	!ossec? (
		!app-admin/ossec-hids
	)
	!rsyslog? (
		!app-admin/rsyslog
	)
	!syslog-ng? (
		!app-admin/syslog-ng
	)

	auditd? (
		sys-process/audit[python]
	)
	ossec? (
		!audit? (
			net-analyzer/ossec-hids[agent,-mysql,-server]
		)
		audit? (
			net-analyzer/ossec-hids[mysql,server]
		)
	)
	rsyslog? (
		!app-admin/syslog-ng
		app-admin/rsyslog[mysql,relp,ssl]
		virtual/logger
	)
	syslog-ng? (
		!app-admin/rsyslog
		app-admin/syslog-ng[mongodb,redis,ssl]
		virtual/logger
	)
"

NTP_DEPENDS="
	!net-misc/ntp
	!chrony? (
		!net-misc/chrony
	)
	!ntpsec? (
		!net-misc/ntpsec
	)
	chrony? (
		net-misc/chrony
	)
	ntpsec? (
		net-misc/ntpsec
	)
"

LSM_DEPENDS="
	!apparmor? (
		!sys-apps/apparmor
	)
	!selinux? (
		!sec-policy/selinux-base
	)
	!smack? (
		!sys-apps/smack-utils
	)
	!tomoyo? (
		!sys-apps/tomoyo-tools
	)
	apparmor? (
		sys-apps/apparmor
	)
	selinux? (
		sec-policy/selinux-base
	)
	smack? (
		sys-apps/smack-utils
	)
	tomoyo? (
		sys-apps/tomoyo-tools
	)
"

PASSWORD_MANAGER_DEPENDS="
	!keepass? (
		!app-admin/keepass
	)
	!keepassxc? (
		!app-admin/keepassxc
	)
	!kpcli? (
		!app-admin/kpcli
	)
	!secrets? (
		!gnome-extra/secrets
	)
	keepass? (
		app-admin/keepass
	)
	keepassxc? (
		app-admin/keepassxc
	)
	kpcli? (
		app-admin/kpcli
	)
	secrets? (
		gnome-extra/secrets
	)
"

SANDBOX_DEPENDS="
	!firejail? (
		!sys-apps/firejail
	)
	firejail? (
		sys-apps/firejail
	)
"

# Reduce on device, lateral movement, social engineering, physical location recon.
# Prevent leaking hardware vulnerabilties for unpatched systems.
# Prevent leaking the kernel version for unpatched or unsigned kernel module systems.
# Reduce leaking via LotL.
BANNED_RECONNAISSANCE_TOOLS="
	!app-admin/facter
	!app-admin/ohai
	!app-admin/puppet-agent
	!app-benchmarks/geekbench
	!app-benchmarks/phoronix-test-suite
	!app-benchmarks/sysbench
	!app-containers/ducker
	!app-misc/cpufetch
	!app-misc/elfx86exts
	!app-misc/fastfetch
	!app-misc/hyfetch
	!app-misc/macchina
	!app-misc/mirafetch
	!app-misc/neofetch
	!app-misc/nerdfetch
	!app-misc/onefetch
	!app-misc/pfetch
	!app-misc/resolve-march-native
	!app-misc/rustormy
	!app-misc/screenfetch
	!app-misc/ufetch
	!app-misc/wego
	!dev-python/archey4
	!dev-python/py-cpuinfo
	!dev-util/cpuinfo-collection
	!net-analyzer/iftop
	!net-analyzer/iptraf-ng
	!net-analyzer/jnettop
	!net-analyzer/nethogs
	!net-analyzer/nettop
	!net-analyzer/nload
	!net-analyzer/traceroute
	!net-misc/iputils
	!net-wireless/iw
	!sys-apps/cpuid
	!sys-apps/dmidecode
	!sys-apps/hardinfo
	!sys-apps/hwinfo
	!sys-apps/inxi
	!sys-apps/lshw
	!sys-apps/lsvpd
	!sys-apps/pciutils
	!sys-cluster/k9scli
	!sys-libs/geoclue
	!sys-process/ctop
	!sys-process/glances
	!sys-process/iotop
	!sys-process/iotop-c
	!sys-process/lsof
	!x11-apps/mesa-progs
	!x11-misc/gammastep
	!x11-misc/redshift
"

# Some are dual use between red team and dev team.
BANNED_RED_TEAM_TOOLS="
	!app-crypt/hashcat
	!app-crypt/hashtopolis
	!app-crypt/john
	!app-crypt/johntheripper
	!app-crypt/libzc
	!app-crypt/mimikatz
	!app-crypt/webhashcat
	!dev-python/frida
	!dev-python/frida-bin
	!dev-python/impacket
	!dev-util/ghidra
	!dev-util/ghidra-mcp-bin
	!dev-util/radare2
	!dev-util/scanmem
	!net-analyzer/arp-scan
	!net-analyzer/bettercap
	!net-analyzer/cewl
	!net-analyzer/dsniff
	!net-analyzer/dnsreaper
	!net-analyzer/ettercap
	!net-analyzer/eyewitness
	!net-analyzer/gobuster
	!net-analyzer/hydra
	!net-analyzer/impacket
	!net-analyzer/ncrack
	!net-analyzer/masscan
	!net-analyzer/medusa
	!net-analyzer/metasploit
	!net-analyzer/metasploit-framework
	!net-analyzer/ncrack
	!net-analyzer/netcat
	!net-analyzer/nmap
	!net-analyzer/responder
	!net-analyzer/routersploit
	!net-analyzer/scapy
	!net-analyzer/sliver
	!net-analyzer/tcpdump
	!net-analyzer/wireshark
	!net-misc/iodine
	!net-misc/socat
	!net-proxy/chisel
	!net-wireless/aircrack-ng
	!net-wireless/sliver
	!virtual/frida
"

# Ban process injection, sensitive data dumps, or input hijacking
# Some are dual use between red team and dev team.
BANNED_DEBUGGING_TOOLS="
	!dev-debug/gdb
	!dev-debug/ltrace
	!dev-debug/strace
	!dev-python/frida
	!dev-python/frida-bin
	!dev-util/ROCgdb
	!dev-util/scanmem
	!dev-util/strace
	!llvm-core/lldb
	!virtual/frida
	!x11-misc/xdotool
	!x11-misc/ydotool
"

# Prevent password keyboard snooping, show password screen grabs
BANNED_X11="
	!x11-base/xlibre
	!x11-base/xorg-server
"

# Ban unapproved ciphers
BANNED_CIPHERS="
	!sys-kernel/gostcrypt-linux-crypto
"

# Ban alleged backdoor or misconfiguration that enables it.
BANNED_TERMS="
	!x11-terms/kitty
"

# Alleged by AI
BANNED_UNVALIDATED_FIPS="
	compliant? (
		!app-crypt/sequoia-chameleon-gnupg
	)
"

# Ban anonymous networks
# Ban routing networks
# Ban evasion proxies
# Ban ofuscation tools
BANNED_NETWORKS="
	!net-misc/socat
	!net-misc/chisel
	!net-misc/httptunnel
	!net-misc/iodine
	!net-misc/rclone
	!net-p2p/freenet
	!net-p2p/gnunet
	!net-p2p/loco-share
	!net-p2p/onionutils
	!net-p2p/quiet
	!net-p2p/ricochet
	!net-p2p/zeronet
	!net-proxy/dante
	!net-proxy/privoxy
	!net-proxy/proxychains
	!net-proxy/proxychains-ng
	!net-proxy/shadowsocks-libev
	!net-proxy/squid
	!net-proxy/tsocks
	!net-proxy/v2ray
	!net-proxy/xray
	!net-vpn/i2p
	!net-vpn/i2p-bin
	!net-vpn/i2pd
	!net-vpn/freenet
	!net-vpn/safing-portmaster
	!net-vpn/shadowsocks-libev
	!net-vpn/nyx
	!net-vpn/onioncat
	!net-vpn/tor
	!net-vpn/torsocks
	!net-vpn/v2ray
	!net-vpn/wireguard-tools
	!net-vpn/xray
	!www-client/torbrowser
	!www-client/torbrowser-launcher
"

# Ban downloaders to mitigate drop zone creation
# Ban uploaders to mitigate full exfiltration
# Enterprise tools only qualify for conditional file-transfers exclusion.
BANNED_FILE_TRANSFERS="
	!net-analyzer/netcat
	!net-fs/btfs
	!net-ftp/filezilla-pro
	!net-ftp/filezillapro
	!net-ftp/ftp
	!net-ftp/lftp
	!net-ftp/tftp-hpa
	!net-misc/aria2
	!net-misc/mulk
	!net-misc/rclone-bin
	!net-misc/socat
	!net-misc/sshpass
	!net-misc/wput
	!net-vpn/openvpn
	!net-vpn/wireguard-tools
	!net-p2p/amule
	!net-p2p/aria2
	!net-p2p/ctorrent
	!net-p2p/deluge
	!net-p2p/ktorrent
	!net-p2p/mktorrent
	!net-p2p/mldonkey
	!net-p2p/opentracker
	!net-p2p/rtorrent
	!net-p2p/qbittorrrent
	!net-p2p/qbittorrent-enhanced
	!net-p2p/retroshare
	!net-p2p/selene
	!net-p2p/soulseek
	!net-p2p/transmission
	!net-p2p/transmission-cli
	!net-p2p/yggdrasil-go
	!www-client/uget
	!file-transfers? (
		!app-admin/awscli-bin
		!app-backup/bareos
		!app-backup/bacula
		!app-backup/borgbackup
		!app-backup/restic
		!app-backup/tsm
		!net-ftp/vsftpd
		!net-misc/curl
		!net-misc/rsync
		!net-misc/wget
		!compliant? (
			!app-admin/awscli
			!app-arch/rclone
			!net-ftp/filezilla
			!net-misc/dropbox-cli
			!net-misc/ncftp
			!net-misc/onedrive
			!net-misc/wget2
			!sys-fs/google-drive-ocamlfuse
		)
	)
	compliant? (
		!app-admin/awscli
		!app-arch/rclone
		!net-ftp/filezilla
		!net-misc/dropbox-cli
		!net-misc/ncftp
		!net-misc/onedrive
		!net-misc/wget2
		!sys-fs/google-drive-ocamlfuse
	)
"

BANNED_REMOTE_ADMIN="
	!net-misc/anydesk
	!net-misc/chrome-remote-desktop
	!net-misc/freerdp
	!net-misc/krfb
	!net-misc/rdesktop
	!net-misc/teamviewer
	!net-misc/tigervnc
	!net-misc/tightvnc
	!net-misc/turbovnc
	!net-misc/ultravnc
	!net-misc/vino
	!net-misc/x11vnc
	!net-misc/xrdp
	!x11-wm/xpra
"

RDEPEND="
	!virtual/dss
	enforce? (
		${BANNED_CIPHERS}
		${BANNED_DEBUGGING_TOOLS}
		${BANNED_FILE_TRANSFERS}
		${BANNED_NETWORKS}
		${BANNED_RECONNAISSANCE_TOOLS}
		${BANNED_RED_TEAM_TOOLS}
		${BANNED_REMOTE_ADMIN}
		${BANNED_TERMS}
		${BANNED_UNVALIDATED_FIPS}
		${BANNED_X11}
		${ANTIVIRUS_DEPENDS}
		${CLOUD_COMPLIANCE_DEPENDS}
		${DATA_ENCRYPTION_DEPENDS}
		${EDR_DEPENDS}
		${FIM_DEPENDS}
		${FIREWALL_DEPENDS}
		${HIDS_DEPENDS}
		${LOGGER_DEPENDS}
		${LSM_DEPENDS}
		${NIDS_DEPENDS}
		${NTP_DEPENDS}
		${PASSWORD_MANAGER_DEPENDS[@]}
		${SANDBOX_DEPENDS}
		sys-kernel/mitigate-id[enforce?]
		sys-kernel/mitigate-dos[enforce?]
		sys-kernel/mitigate-dt[enforce?]
	)
"

PDEPEND="
"


src_configure() {
	use enforce || return
	local is_flag_violation=0
	if is-flagq '-ffast-math' ; then
# Prevent non-deterministic floats or ensure integrity of mathematical/financial modeling.
eerror "-ffast-math is disallowed systemwide for CFLAGS/CXXFLAGS.  Remove from /etc/portage/make.conf and re-emerge @world to continue."
		is_flag_violation=1
	fi
	if is-flagq '-Ofast' ; then
# Prevent non-deterministic floats or ensure integrity of mathematical/financial modeling.
eerror "-Ofast is disallowed systemwide for CFLAGS/CXXFLAGS.  Remove from /etc/portage/make.conf and re-emerge @world to continue."
		is_flag_violation=1
	fi
	if is-flagq '-O3' ; then
# Prevent _FORTIFY_SOURCE checks from being optimized/dropped out at security-critical checkpoints.
eerror "-O3 is disallowed systemwide for CFLAGS/CXXFLAGS.  Remove from /etc/portage/make.conf and re-emerge @world to continue."
		is_flag_violation=1
	fi
	if is-flagq '-O0' ; then
# Ensure _FORTIFY_SOURCE checks are being used.
eerror "-O0 is disallowed systemwide for CFLAGS/CXXFLAGS.  Remove from /etc/portage/make.conf and re-emerge @world to continue."
		is_flag_violation=1
	fi

# 90% is security-critical.  A-grade security quality.
# Estimated _FORTIFY_SOURCE [lightweight ASan] coverage:
#    -O1:  95 - 98%
#    -Os:  93 - 98%
#    -Oz:  92 - 97%
#    -O2:  90 - 96%
#    -O3:  80 - 92%
# -Ofast:  50 - 70%
#    -O0:  0%

	if is-flagq '-O1' || is-flagq '-O2' || is-flagq '-Oz' || is-flagq '-Os' ; then
		:
	else
# If optimization level is not set, it defaults to -O0.
eerror "CFLAGS/CXXFLAGS requires an explicit optimization level.  Update /etc/portage/make.conf and re-emerge @world to continue."
eerror "Valid optimization levels for security-critical data security:  -O1, -O2, -Oz, -Os"
		is_flag_violation=1
	fi
	if (( ${is_flag_violation} == 1 )) ; then
		die
	fi

	if use linux-firmware ; then
		chkl_check_many_timestamps
	fi

	if which lscpu >/dev/null ; then
ewarn "The lscpu must have ACL, executible restrictions, or be removed to restrict reconnaissance against CPU vulnerabilities."
	fi
ewarn "Users of app-misc/rustormy need to sanitize location data to mitigate social engineering leverage."
ewarn "Users of app-misc/wego need to sanitize location data to mitigate social engineering leverage."
ewarn "Users of sys-libs/geoclue need to sanitize location, API keys, and BSSIDs to mitigate threat actor abuse or lateral movement."
ewarn "Users of x11-misc/gammastep need to sanitize latitude/longitude data to mitigate physical damage/harm."
ewarn "Users of x11-misc/redshift need to sanitize latitude/longitude data to mitigate physical damage/harm."
	if use audit ; then
ewarn
ewarn "The audit USE flag is not for production.  It should be disabled after"
ewarn "after USE prevent leaking weaknesses."
ewarn
	fi
	if use file-transfers ; then
ewarn
ewarn "The file-transfers is not for production but for maintenence mode only."
ewarn "It should be disabled to prevent full exfiltration."
ewarn
	fi
}

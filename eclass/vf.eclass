# Copyright 2024-2025 Orson Teodoro <orsonteodoro@hotmail.com>
# Copyright 1999-2025 Gentoo Authors
# @ECLASS: vf.eclass
# @MAINTAINER: Orson Teodoro <orsonteodoro@hotmail.com>
# @SUPPORTED_EAPIS: 7 8
# @BLURB: Report the latest Vulnerability Fixes (VF)
# @DESCRIPTION:
# This eclass is used to report vulnerabilities fixed to encourage to update
# vulnerable software, to educate about vulnerabilities, to encourage to
# mark KEYWORDS faster as stable.
#

# This eclass uses AI inference for improved clarification.

case ${EAPI:-0} in
	[78]) ;;
	*) die "${ECLASS}: EAPI ${EAPI:-0} not supported" ;;
esac

if [[ -z ${_VULNERABILITIES_FIXED_ECLASS} ]] ; then
_VULNERABILITIES_FIXED_ECLASS=1

# @ECLASS_VARIABLE: VULNERABILITIES_FIXED
# @DESCRIPTION:
# A list of vulnerabilities fixed for this release cycle.
#
# Example:
# VULNERABILITIES_FIXED=(
#	"<vuln-ids|vuln-name|exploit-name>;<vuln-classes|vuln-types>;<misc|severity|message>"
#	"CVE-2024-50262;DoS, DT, ID;High"
#	"CVE-2024-50260;DoS;Medium"
#	"CVE-2024-50083;ZC, DoS;High"
# )
#
# The CVE-xxxx-xxxxx can be replaced with a custom identifier such
# as a 7 digit git hash, GLSA, etc.
#

# @FUNCTION: vf_show
# @DESCRIPTION:
# Shows the vulnerabilities fixed for this release cycle.
vf_show() {
	if [[ -n "${MITIGATION_URI}" ]] ; then
einfo "Patched vulnerabilities:"
		IFS=$'\n'
		local x
		for x in ${VULNERABILITIES_FIXED[@]} ; do
			local id=$(echo "${x}" | cut -f 1 -d ";")
			local vulnerability_classes=$(echo "${x}" | cut -f 2 -d ";")
			local misc=$(echo "${x}" | cut -f 3 -d ";")
			local _misc=""

			if [[ -n "${misc}" ]] ; then
				_misc="; ${misc}"
			fi

			if [[ -n "${_misc}" || -n "${vulnerability_classes}" ]] ; then
				_delimiter=":"
			fi

einfo "${id}${_delimiter}  ${vulnerability_classes}${_misc}"
		done
		IFS=$' \t\n'
	#
	# Glossary
	#
	# Most rows just need DoS, DT, ID.
	#
	# The remaining are to be used as a fallback or temporary
	# placeholder when it is not clear that it is a DoS, DT, ID as
	# the CVSS is still being evaluated.
	#
	# The complex cases that are undecided, or that fit more than one
	# vulnerability class, or unable to be classified should deserve
	# a conditional, but trivial vulnerabilities should only use one
	# or more DoS, DT, ID impact vectors.
	#
einfo

#
# Naming rules:
#
# The oldest discovered has precedence over first letter abbreviation.
# If initials are the same, use asm instruction or C style consonant abbreviation as fallback.
# The common initials are preferred over custom initials.
# The common name or popular name is preferred over the formal taxonomic name to make it easier to understand.
# The abbreviation should be intuitive or easy to remember.
#
# Keep the list sorted so it appears organized in the output.
#

		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"A"($|" "|";"|",") ]] ; then
# Same as DoS
einfo "A = Availability Impacted"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AAL"($|" "|";"|",") ]] ; then
einfo "AAL = Arbitrary Account Login"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AB"($|" "|";"|",") ]] ; then
einfo "AB = Authentication Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ABO"($|" "|";"|",") ]] ; then
# Adjacent buffer integrity compromised
# BO is taken so ABO is used
einfo "ABO = Adjacent Buffer Overrun"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AC"($|" "|";"|",") ]] ; then
einfo "AC = Algorithmic Complexity Vulnerability"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ACB"($|" "|";"|",") ]] ; then
einfo "ACB = Access Control Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ACE"($|" "|";"|",") ]] ; then
einfo "ACE = Arbitrary Code Execution"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ACP"($|" "|";"|",") ]] ; then
einfo "ACP = Attack Chain Primitive"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AE"($|" "|";"|",") ]] ; then
# Alias for ITW.
# Not necessarily KEV.
einfo "AE = Actively Exploited" # More formal
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AEITW"($|" "|";"|",") ]] ; then
# Alias for ITW.
# Not necessarily KEV.
# See also KEV
einfo "AEITW = Actively Exploited In The Wild" # Most formal
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFA"($|" "|";"|",") ]] ; then
einfo "AFA = Arbitrary File Access"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFC"($|" "|";"|",") ]] ; then
einfo "AFC = Arbitrary File Create"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFD"($|" "|";"|",") ]] ; then
einfo "AFD = Arbitrary File Delete"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFO"($|" "|";"|",") ]] ; then
einfo "AFO = Arbitrary File Overwrite"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFR"($|" "|";"|",") ]] ; then
einfo "AFR = Arbitrary File Read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AFW"($|" "|";"|",") ]] ; then
einfo "AFW = Arbitrary File Write"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AIOOR"($|" "|";"|",") ]] ; then
einfo "AIOOR = Array Index Out Of Range"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ALSCPB"($|" "|";"|",") ]] ; then
einfo "ALSCPB = App Level Security Control Policy Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AR"($|" "|";"|",") ]] ; then
einfo "AR = Arbitrary Read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ASLRBP"($|" "|";"|",") ]] ; then
einfo "ASLRBP = ASLR Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ASPI"($|" "|";"|",") ]] ; then
# This is a general category of security policy for apps and not Manadatory Access Control (MAC).
# Same as ImageMagick Policy Bypass
# Same as Web Browser Security Policy Bypass
# Same as Missing Security Policy
einfo "ASPI = App Security Policy Issue"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ATO"($|" "|";"|",") ]] ; then
# Same as Account Hijack
einfo "ATO = Account Takeover"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"AW"($|" "|";"|",") ]] ; then
einfo "AW = Arbitrary Write"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BAC"($|" "|";"|",") ]] ; then
# Same as IAC (Inappropriate Access Control)
einfo "BAC = Broken Access Control"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BGC"($|" "|";"|",") ]] ; then
# See also JITM, MISCOMP, PGC
einfo "BGC = Badly Generated Code"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BLA"($|" "|";"|",") ]] ; then
# Same as XML Bomb (XMLBOMB) [by intuition]
# Same as Expodential Entity Expansion Attack (EEEA) [in commit messages]
# BLA is particular example but used interchangably with this class of attack.
einfo "BLA = Billion Laughs Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BO"($|" "|";"|",") ]] ; then
# Stack size insufficient
einfo "BO = Buffer Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BOR"($|" "|";"|",") ]] ; then
# General scope -- stack, heap, global/static data segment, BSS
einfo "BOR = Buffer Over-read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BU"($|" "|";"|",") ]] ; then
einfo "BU = Buffer Underflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"BUR"($|" "|";"|",") ]] ; then
# General scope -- stack, heap, global/static data segment, BSS
einfo "BUR = Buffer Under-read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"C"($|" "|";"|",") ]] ; then
# Same as ID
einfo "C = Confidentiality Impacted"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CB"($|" "|";"|",") ]] ; then
# Same as container escape
einfo "CB = Container Breakout"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CE"($|" "|";"|",") ]] ; then
# Alias for ACE, RCE
einfo "CE = Code Execution"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CEA"($|" "|";"|",") ]] ; then
einfo "CEA = CPU Exhaustion Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CBHJ"($|" "|";"|",") ]] ; then
einfo "CBHJ = Clipboard Hijacking"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CD"($|" "|";"|",") ]] ; then
einfo "CD = Confused Deputy"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CI"($|" "|";"|",") ]] ; then
einfo "CI = Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CJ"($|" "|";"|",") ]] ; then
# It means to be tricked into clicking button
einfo "CJ = Clickjack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CLOAK"($|" "|";"|",") ]] ; then
# General threat actor technique or fallback catch all
einfo "CLOAK = Cloaking"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CP"($|" "|";"|",") ]] ; then
einfo "CP = Corrupt Pointer"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CRLF"($|" "|";"|",") ]] ; then
einfo "CRLF = CR/LF Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CRSH"($|" "|";"|",") ]] ; then
einfo "CRSH = Crash"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"CSRF"($|" "|";"|",") ]] ; then
einfo "CSRF = Cross Site Request Forgery"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DATALOSS"($|" "|";"|",") ]] ; then
einfo "DATALOSS = Data Loss"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DBCI"($|" "|";"|",") ]] ; then
einfo "DBCI = Database Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("DbZ"|"DBZ")($|" "|";"|",") ]] ; then
einfo "DbZ = Divide by Zero"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DC"($|" "|";"|",") ]] ; then
# Not the same as Memory Corruption
# Use for HDD/SSD/filesystem storage
einfo "DC = Data Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DECBOMB"($|" "|";"|",") ]] ; then
einfo "DECBOMB = Decompression Bomb"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DF"($|" "|";"|",") ]] ; then
einfo "DF = Double Free"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("DI")($|" "|";"|",") ]] ; then
einfo "DI = Designed Insecurely"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DL"($|" "|";"|",") ]] ; then
einfo "DL = Deadlock"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DLH"($|" "|";"|",") ]] ; then
einfo "DLH = Dynamic Linker Hijacking"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("DoS"|"DOS")($|" "|";"|",") ]] ; then
# Same as A
einfo "DoS = Denial of Service"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DP"($|" "|";"|",") ]] ; then
einfo "DP = Dangling Pointer"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DR"($|" "|";"|",") ]] ; then
# DT
einfo "DR = Data Race"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DT"($|" "|";"|",") ]] ; then
# Same as I
einfo "DT = Data Tampering"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"DZ"($|" "|";"|",") ]] ; then
#
# Synonyms:
#
# Dead drop
# Drop server
# Exfiltration directory
# Staging area
# Staging directory
#
einfo "DZ = Drop Zone"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"EBR"($|" "|";"|",") ]] ; then
einfo "EBR = Extended Blast Radius"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"EEEA"($|" "|";"|",") ]] ; then
# Same as XML Bomb (XMLBOMB) [by intuition]
# Same as Billion Laughs Attack (BLA) [in AI chat]
# EEEA is used in commit messages.
einfo "EEEA = Expodential Entity Expansion Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"EEITW"($|" "|";"|",") ]] ; then
# Alias for AEITW.
# Not necessarily KEV.
einfo "EEITW = Exploit Exists In The Wild" # More informal but more commonly used
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("EM"|"EMA")($|" "|";"|",") ]] ; then
# CVSS 3.1 - AV:P/PR:N/UI:N/C:H
einfo "EMA = Evil Maid Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"EoP"($|" "|";"|",") ]] ; then
einfo "EoP = Escalation of Privileges"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"EP"($|" "|";"|",") ]] ; then
einfo "EP = Escalated Privileges"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"FS"($|" "|";"|",") ]] ; then
einfo "FS = Format String"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"GPF"($|" "|";"|",") ]] ; then
einfo "GPF = General Protection Fault"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"H"($|" "|";"|",") ]] ; then
einfo "H = Hang"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HBOR"($|" "|";"|",") ]] ; then
# See also BOR
einfo "HBOR = Heap Buffer Over-Read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HBOW"($|" "|";"|",") ]] ; then
einfo "HBOW = Heap Buffer Over-Write"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HC"($|" "|";"|",") ]] ; then
einfo "HC = Heap Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HF"($|" "|";"|",") ]] ; then
einfo "HF = Hardware Fault"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HHI"($|" "|";"|",") ]] ; then
einfo "HHI = HTTP Header Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HL"($|" "|";"|",") ]] ; then
einfo "HL = Hard Lockup"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HO"($|" "|";"|",") ]] ; then
einfo "HO = Heap Based Buffer Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HTTPRS"($|" "|";"|",") ]] ; then
einfo "HTTPRS = HTTP Request Smuggling"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HVE"($|" "|";"|",") ]] ; then
einfo "HVE = HyperVisor Escape"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"HWF"($|" "|";"|",") ]] ; then
einfo "HWF = Hardware Fault"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"I"($|" "|";"|",") ]] ; then
# Same as DT
einfo "I = Integrity Impacted"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IA"($|" "|";"|",") ]] ; then
einfo "IA = Improper Authentication"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IAC"($|" "|";"|",") ]] ; then
# Same as BAC (Broken Access Control)
einfo "IAC = Improper Access Control"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IBC"($|" "|";"|",") ]] ; then
einfo "IBC = Inappropriate Boundary Conditions"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IBCH"($|" "|";"|",") ]] ; then
# Deprecated
einfo "IBCH = Incorrect Bounds Check"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IBCO"($|" "|";"|",") ]] ; then
# Deprecated
einfo "IBCO = Incorrect Boundary Condition"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IB"($|" "|";"|",") ]] ; then
einfo "IB = Integrity Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ICU"($|" "|";"|",") ]] ; then
einfo "ICU = Improper CleanUp"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ICV"($|" "|";"|",") ]] ; then
einfo "ICV = Insufficient Certificate Validation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("IbD"|"IBD")($|" "|";"|",") ]] ; then
einfo "IbD = Insecure by Design"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ICA"($|" "|";"|",") ]] ; then
einfo "ICA = Improper Criticality Applied"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ICI"($|" "|";"|",") ]] ; then
# Created to differentiate from cryptographic weakness
einfo "ICI = Improper Cryptographic Implementation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ICP"($|" "|";"|",") ]] ; then
einfo "ICP = Insecure Coding Practices"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ID"($|" "|";"|",") ]] ; then
# Same as C
einfo "ID = Information Disclosure"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IIO"($|" "|";"|",") ]] ; then
# Same as OOOI (Out of Order Initalization)
einfo "IIO = Improper Initalization Order"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ISD"($|" "|";"|",") ]] ; then
einfo "ISD = Insecure Deserialization"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("IE")($|" "|";"|",") ]] ; then
einfo "IE = Insufficient Entropy"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("IEH")($|" "|";"|",") ]] ; then
einfo "IEH = Insufficient or Inappropriate Exception Handling"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IF"($|" "|";"|",") ]] ; then
einfo "IF = Improper Free"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IFM"($|" "|";"|",") ]] ; then
einfo "IFM = Improper Freed Memory"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IFR"($|" "|";"|",") ]] ; then
einfo "IFR = Improper Freed Resources"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"II"($|" "|";"|",") ]] ; then
einfo "II = Improper Implementation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"III"($|" "|";"|",") ]] ; then
# Deprecated.  Use II, ISI, or ICA
einfo "III = Improper and Insecure Implementation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IIS"($|" "|";"|",") ]] ; then
einfo "IIS = Insufficient Input Sanitiation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IL"($|" "|";"|",") ]] ; then
einfo "IL = Infinite Loop"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IMPRREL"($|" "|";"|",") ]] ; then
einfo "IMPRREL = Improper Release"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"INFOLEAK"($|" "|";"|",") ]] ; then
einfo "INFOLEAK = Sensitive Information Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"INJECT"($|" "|";"|",") ]] ; then
# Broader category includes or any type of injection
# CR/LF injection
# Code injection (code execution)
#  - SQL injection
#  - Interpreter injection
#  - Shell injection
# JavaScript injection (XSS, information disclosure)
# JIT injection (ASLR bypass)
# Log Injection
einfo "INJECT = Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"INSI"($|" "|";"|",") ]] ; then
# Created to differentiate from spoof attack
einfo "INSI = Inappropriate Security Indicators"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"INTRINJ"($|" "|";"|",") ]] ; then
einfo "INTRINJ = Interrupt Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IO"($|" "|";"|",") ]] ; then
einfo "IO = Integer Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IOOB"($|" "|";"|",") ]] ; then
# Deprecated.  Use AIOOR
einfo "IOOB = Index Out Of Bounds"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IOV"($|" "|";"|",") ]] ; then
einfo "IOV = Inadquate Origin Validation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IP"($|" "|";"|",") ]] ; then
einfo "IP = Improper Permissions"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IPR"($|" "|";"|",") ]] ; then
einfo "IPR = Invalid Pointer Release"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IAPC"($|" "|";"|",") ]] ; then
# Incorrect or missing.  Missing is still not correct/pass.
einfo "IAPC = Incorrect Authorized Permissions Check"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IPB"($|" "|";"|",") ]] ; then
einfo "IPB = Incorrect Parsing Behavior"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IPI"($|" "|";"|",") ]] ; then
einfo "IPI = Inadequate Process Isolation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IR"($|" "|";"|",") ]] ; then
einfo "IR = Infinite Recursion"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IRCSN"($|" "|";"|",") ]] ; then
einfo "IRCSN = Infinite Recursion"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IRMEM"($|" "|";"|",") ]] ; then
einfo "IRMEM = Improper Release of Memory"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("IRoM"|"IROM")($|" "|";"|",") ]] ; then
einfo "IRoM = Improper Release of Memory"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("IRoR"|"IROR")($|" "|";"|",") ]] ; then
einfo "IRoR = Improper Release of Resources"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IRR"($|" "|";"|",") ]] ; then
einfo "IRR = Invalid Reference Release"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IRRES"($|" "|";"|",") ]] ; then
einfo "IRRES = Improper Release of Resources"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IS"($|" "|";"|",") ]] ; then
einfo "IS = Insufficient Sanitiation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ISI"($|" "|";"|",") ]] ; then
einfo "ISI = Improper Secure Implementation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ISoI"|"ISOI")($|" "|";"|",") ]] ; then
# Deprecated, use USI
einfo "ISoI = Insufficient Sanitiation of Input"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ITD"($|" "|";"|",") ]] ; then
einfo "ITD = Improper Teardown"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IU"($|" "|";"|",") ]] ; then
einfo "IU = Integer Underflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IUIR"($|" "|";"|",") ]] ; then
einfo "IUIR = Improper UI Restriction"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"IV"($|" "|";"|",") ]] ; then
einfo "IV = Insufficient Validation of Input or Attack Vectors"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"JITM"($|" "|";"|",") ]] ; then
# See also MISCOMP, BGC, PGC
einfo "JITM = JIT Miscompilation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"JITS"($|" "|";"|",") ]] ; then
einfo "JITS = JIT Spray"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"KEV"($|" "|";"|",") ]] ; then
# Government recognition of AEITW
einfo "KEV = Known Exploited Vulnerabilities (CISA, U.S. Government Advisory)"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"KP"($|" "|";"|",") ]] ; then
# Equivalent to BSOD
einfo "KP = Kernel Panic"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"LEAK"($|" "|";"|",") ]] ; then
einfo "LEAK = Miscellaneous Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"LI"($|" "|";"|",") ]] ; then
einfo "LI = Log Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"LPE"($|" "|";"|",") ]] ; then
einfo "LPE = Local Privilege Escalation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"MC"($|" "|";"|",") ]] ; then
# Use for RAM storage
einfo "MC = Memory Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"MISCOMP"($|" "|";"|",") ]] ; then
# See also BGC, JITM, PGC
einfo "MISCOMP = Miscompilation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"MITM"($|" "|";"|",") ]] ; then
einfo "MITM = Man In The Middle"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ML"($|" "|";"|",") ]] ; then
einfo "ML = Memory Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"MT"($|" "|";"|",") ]] ; then
einfo "MT = Missing Terminator Character or Condition"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"NPD"($|" "|";"|",") ]] ; then
einfo "NPD = Null Pointer Dereference"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"NPE"($|" "|";"|",") ]] ; then
einfo "NPE = Null Pointer Exception"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"NSS"($|" "|";"|",") ]] ; then
einfo "NSS = Not Sufficiently Secure"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("Ob1"|"OB1")($|" "|";"|",") ]] ; then
einfo "Ob1 = Off-by-one"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ObM"|"OBM")($|" "|";"|",") ]] ; then
# Similar to Ob1 but with larger increment
einfo "ObM = Off-by-many"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OE"($|" "|";"|",") ]] ; then
# Same as incorrect offset
# Same as incorrect arbitrary offset
# Same as off-by-some
# Same as off-by-any
einfo "OE = Offset Error"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OF"($|" "|";"|",") ]] ; then
einfo "OF = Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OLF"($|" "|";"|",") ]] ; then
# Created to differentiate from memory leak
einfo "OLF = Object Lifecycle Flaw"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOB"($|" "|";"|",") ]] ; then
einfo "OOB = Out Of Bounds"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOBA"($|" "|";"|",") ]] ; then
einfo "OOBA = Out Of Bounds Access"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOBR"($|" "|";"|",") ]] ; then
einfo "OOBR = Out Of Bounds Read"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOBW"($|" "|";"|",") ]] ; then
einfo "OOBW = Out Of Bounds Write"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOPS"($|" "|";"|",") ]] ; then
einfo "OOPS = Panic On Oops"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OOOI"($|" "|";"|",") ]] ; then
# Same as IIO (Improper Initalization Order)
einfo "OOOI = Out Of Order Initalization"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"OORA"($|" "|";"|",") ]] ; then
einfo "OORA = Out Of Range Access"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PC"($|" "|";"|",") ]] ; then
einfo "PC = Pointer Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PCC"($|" "|";"|",") ]] ; then
einfo "PCC = Page Cache Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PE"($|" "|";"|",") ]] ; then
# Also includes LPE
einfo "PE = Privilege Escalation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PGC"($|" "|";"|",") ]] ; then
# See also BGC, JITM
einfo "PGC = Poorly Generated Code"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PI"($|" "|";"|",") ]] ; then
einfo "PI = Prompt Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PP"($|" "|";"|",") ]] ; then
einfo "PP = Prototype Pollution"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"PT"($|" "|";"|",") ]] ; then
einfo "PT = Path Traversal"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"R"($|" "|";"|",") ]] ; then
# DoS, DT, ID, PE
# Alias for Race Condition
# Less formal that Race Condition
einfo "R = Race"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"RC"($|" "|";"|",") ]] ; then
# DoS, DT, ID, PE
einfo "RC = Race Condition"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"RCE"($|" "|";"|",") ]] ; then
# Alias for ACE
einfo "RCE = Remote Code Execution"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("RE")($|" "|";"|",") ]] ; then
# Same as CWE-668
einfo "RE = Resource Exposure"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"REA"($|" "|";"|",") ]] ; then
einfo "REA = Resource Exhaustion Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ReDoS"|"REDOS")($|" "|";"|",") ]] ; then
einfo "ReDoS = Regular Expression Denial of Service"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("REFCNT")($|" "|";"|",") ]] ; then
einfo "REFCNT = Reference Count Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("REFLEAK")($|" "|";"|",") ]] ; then
einfo "REFLEAK = Reference Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"RL"($|" "|";"|",") ]] ; then
# Unreleased network, file, database, threads
einfo "RL = Resource Leak"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SA"($|" "|";"|",") ]] ; then
einfo "SA = Spoofing Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SAV"($|" "|";"|",") ]] ; then
# Deprecated use SA
einfo "SAV = Spoofing Attack Vulnerability"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SB"($|" "|";"|",") ]] ; then
einfo "SB = Security Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SBE"($|" "|";"|",") ]] ; then
einfo "SBE = SandBox Escape"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SBX"($|" "|";"|",") ]] ; then
einfo "SBX = SandBoX Escape"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("SC"|"SCV")($|" "|";"|",") ]] ; then
einfo "SC = Side Channel Vulnerability"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SCRPTCI"($|" "|";"|",") ]] ; then
einfo "SCRPTCI = Script Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SHFTOF"($|" "|";"|",") ]] ; then
einfo "SHFTOF = Shift Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SHFTU"($|" "|";"|",") ]] ; then
einfo "SHFTU = Shift Underflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SOF"($|" "|";"|",") ]] ; then
einfo "SOF = Shift Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"STCKCRRPTN"($|" "|";"|",") ]] ; then
einfo "STCKCRRPTN = Stack Corruption"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SE"($|" "|";"|",") ]] ; then
einfo "SE = Sandbox Escape"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SEA"($|" "|";"|",") ]] ; then
einfo "SEA = Social Engineering Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SEV"($|" "|";"|",") ]] ; then
# Informal
# Same as CWE-194
# Negative number gets 0 extended instead of 1 extended resulting in a large positive number.
# 0xFFFF01 is negative, 0x000001 is positive.
einfo "SEV = Sign Extension Vulnerability"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SHCI"($|" "|";"|",") ]] ; then
einfo "SHCI = Shell Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SL"($|" "|";"|",") ]] ; then
einfo "SL = Soft Lockup"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SO"($|" "|";"|",") ]] ; then
einfo "SO = Stack Based Buffer Overflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SOOB"($|" "|";"|",") ]] ; then
einfo "SOOB = Shift Out Of Bounds"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SOPB"($|" "|";"|",") ]] ; then
einfo "SOPB = Same-Origin Policy Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SQLCDI"($|" "|";"|",") ]] ; then
einfo "SQLCDI = SQL Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SQLCMDI"($|" "|";"|",") ]] ; then
einfo "SQLCMDI = SQL Code Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SQLI"($|" "|";"|",") ]] ; then
einfo "SQLI = SQL Injection"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SSRF"($|" "|";"|",") ]] ; then
einfo "SSRF = Server Side Request Forgery"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SUF"($|" "|";"|",") ]] ; then
einfo "SUF = Shift Underflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"SYM"($|" "|";"|",") ]] ; then
einfo "SYM = Symlink Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"TA"($|" "|";"|",") ]] ; then
einfo "TA = Timing Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"TC"($|" "|";"|",") ]] ; then
einfo "TC = Type Confusion"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ToCToU"|"TOCTOU")($|" "|";"|",") ]] ; then
einfo "ToCToU = Time-of-Check to Time-of-Use"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ToNToU"|"TONTOU")($|" "|";"|",") ]] ; then
einfo "TONTOU = Time-of-Neutralization to Time-of-Use"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"TSE"($|" "|";"|",") ]] ; then
einfo "TSE = Transient Speculative Execution"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"TSG"($|" "|";"|",") ]] ; then
einfo "TSG = Transient Speculative Execution Gadget"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UAF"($|" "|";"|",") ]] ; then
einfo "UAF = Use After Free"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UAR"($|" "|";"|",") ]] ; then
einfo "UAR = Use After Return"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UARR"($|" "|";"|",") ]] ; then
einfo "UARR = Use of Uninitialized Array"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UB"($|" "|";"|",") ]] ; then
einfo "UB = Undefined Behavior"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UBMA"($|" "|";"|",") ]] ; then
einfo "UBMA = Unbounded Memory Allocation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UBRA"($|" "|";"|",") ]] ; then
einfo "UBRA = Unbounded Resource Allocation"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UBRECUR"($|" "|";"|",") ]] ; then
einfo "UBRECUR = Unbounded Recursion"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UESE"($|" "|";"|",") ]] ; then
# Taxonomic name
# Same as CWE-194
# Negative number gets 0 extended instead of 1 extended resulting in a large positive number.
# 0xFFFF01 is negative, 0x000001 is positive.
einfo "UESE = UnExpected Sign Extension"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UF"($|" "|";"|",") ]] ; then
einfo "UF = Underflow"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UFN"($|" "|";"|",") ]] ; then
# Same as Use of Undefined Function
einfo "UFN = Use of Uninitialized Function"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UFNPTR"($|" "|";"|",") ]] ; then
einfo "UFNPTR = Use of Uninitialized Function Pointer"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UI"($|" "|";"|",") ]] ; then
# Deprecated use SAV
einfo "UI = UI Spoofing"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UM"($|" "|";"|",") ]] ; then
# See also WBUU, UPTR, UVAL, UVAR for non ID.
# UM should typically used when ID possible for proper association/implication.
einfo "UM = Use of Uninitialized Memory"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UMVAR"($|" "|";"|",") ]] ; then
einfo "UMVAR = Use of Uninitialized Member Variable"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UOBJ"($|" "|";"|",") ]] ; then
einfo "UOBJ = Use of Uninitialized Object"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UoRR"($|" "|";"|",") ]] ; then
einfo "UoRR = Use of Released Resource"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UPTR"($|" "|";"|",") ]] ; then
einfo "UPTR = Use of Uninitialized Pointer"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"URES"($|" "|";"|",") ]] ; then
einfo "URES = Use of Uninitialized Resource"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"USRC"($|" "|";"|",") ]] ; then
# Undefined Behavior (UB)
einfo "USRC = Unsound Safe Rust Code"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UTB"($|" "|";"|",") ]] ; then
einfo "UTB = Unterminated Buffer"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UTS"($|" "|";"|",") ]] ; then
einfo "UTS = Unterminated String"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"USI"($|" "|";"|",") ]] ; then
einfo "USI = UnSanitized Input"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"USM"($|" "|";"|",") ]] ; then
einfo "USM = Use of Uninitialized Struct Member"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UVAL"($|" "|";"|",") ]] ; then
einfo "UVAL = Use of Uninitialized Value"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"UVAR"($|" "|";"|",") ]] ; then
einfo "UVAR = Use of Uninitialized Variable"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"VME"($|" "|";"|",") ]] ; then
einfo "VME = Virtual Machine Escape"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WARN"($|" "|";"|",") ]] ; then
einfo "WARN = Panic On Warning"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WC"($|" "|";"|",") ]] ; then
einfo "WC = Weak Cipher"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WBSPB"($|" "|";"|",") ]] ; then
einfo "WBSPB = Web Browser Security Policy Bypass"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WBSPI"($|" "|";"|",") ]] ; then
einfo "WBSPI = Web Browser Security Policy Inadequate/Inappropriate"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WBUU"($|" "|";"|",") ]] ; then
# Created to differentiate from UM (msan)
einfo "WBUU = Web Browser Uninitialized Use"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WPP2BWBUI"($|" "|";"|",") ]] ; then
einfo "WPP2BWBUI = Web Page Pretends to be Web Browser UI"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WRNG"($|" "|";"|",") ]] ; then
einfo "WRNG = Weak CSRNG"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WSD"($|" "|";"|",") ]] ; then
# For Weak Security Implementation (WSI), use ISI
einfo "WSD = Weak Security Design"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"WWWC"($|" "|";"|",") ]] ; then
einfo "WWWC = Write What Where Condition"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"XMLBOMB"($|" "|";"|",") ]] ; then
# Same as Billion Laughs Attack (BLA) [in AI chat, particular example]
# Same as Expodential Entity Expansion Attack (EEEA) [in commit messages]
einfo "XMLBOMB = XML Bomb"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"XORPRA"($|" "|";"|",") ]] ; then
einfo "XORPRA = XOR Plaintext Recovery Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"XSRF"($|" "|";"|",") ]] ; then
einfo "XSRF = Cross Site Request Forgery"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"XSS"($|" "|";"|",") ]] ; then
einfo "XSS = Cross Site Scripting Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ZC")($|" "|";"|",") ]] ; then
# CVSS 3.1 - AV:N/PR:N/UI:N
einfo "ZC = Zero Click"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ZCA")($|" "|";"|",") ]] ; then
einfo "ZCA = Zero Click Attack"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")("ZCV")($|" "|";"|",") ]] ; then
einfo "ZCV = Zero Click Vulnerability"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ZCLOAK"($|" "|";"|",") ]] ; then
einfo "ZCLOAK = Zip Cloaking"
		fi
		if [[ "${VULNERABILITIES_FIXED[@]}" =~ (^|" "|";"|",")"ZSA"($|" "|";"|",") ]] ; then
einfo "ZSA = Zip Slip Attack"
		fi

einfo
einfo "Tip:  Ask the AI/LLM this question to fill in the blanks for the table"
einfo "for possible impact vectors:"
einfo
einfo "Give me the y, n, n/a in a table if <cve-id> causes code execution,"
einfo "elevated privileges, data tampering, denial of service, information"
einfo "disclosure. This one is a <universally recognized bug name (e.g. use"
einfo "after free)>.  Also give me a CVSS 3.1 estimate and severity as a"
einfo "column.  The package in question is <package-name>."
einfo
einfo "Tip:  Ask the AI/LLM this question to fill in the blanks for"
einfo "percentages:"
einfo
einfo "What are the chances or the proportion of a <vulnerability name> to"
einfo "become a denial of service, data tampering, information disclosure,"
einfo "code execution, privilege escalation, or zero click attack?"
einfo
	fi
}
fi

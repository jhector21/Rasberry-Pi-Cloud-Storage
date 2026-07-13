# Secure Raspberry Pi NAS

## Overview

This project documents the design and deployment of a Raspberry Pi network-attached storage server using OpenMediaVault, external USB storage, SMB file sharing, SSH key authentication, and UFW firewall controls.

The NAS provides centralized storage for personal files, photos, videos.

## Project Goals

- Create centralized network storage
- Store files on an external drive instead of the Raspberry Pi SD card
- Configure SMB shares for authorized devices
- Secure remote administration using SSH keys
- Limit network access using firewall rules
- Monitor drive usage and service availability
- Practice Linux, networking, storage administration, and security hardening

## Technologies

- Raspberry Pi 5
- Raspberry Pi OS Lite 64-bit
- Debian Linux
- OpenMediaVault
- SMB and Samba
- External USB storage
- SSH public-key authentication
- UFW firewall
- Bash scripting

## Architecture

```text
Authorized Laptop or Desktop
            |
            | SMB / SSH
            |
       Home Network
            |
       Raspberry Pi 5
            |
   OpenMediaVault and Samba
            |
    External USB Storage
            |
  Your photos and video

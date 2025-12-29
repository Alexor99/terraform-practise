#!/bin/bash

set -e

exec > /var/log/user-data.log 2>&1

OS_distro=$(awk -F= '/^ID=/{gsub("\"", "", $2); print $2}' /etc/os-release)

ssm_up() {
  if [[ "$OS_distro" == "ubuntu" ]]; then
    if ! command -v amazon-ssm-agent >/dev/null 2>&1; then
        echo "Installing and starting ssm-agent"
        sudo snap install amazon-ssm-agent
        echo "ssm-agent was installed"
    else
        echo "ssm-agent already installed"
    fi
    sudo systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service
    sudo systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service
    echo "ssm-agent was started on Ubuntu"
  elif [[ "$OS_distro" == "amzn" ]]; then
    echo "Installing and starting ssm-agent"
    yum update -y
    yum install -y amazon-ssm-agent
    systemctl enable amazon-ssm-agent
    systemctl start amazon-ssm-agent
    echo "ssm-agent was started on Amazon Linux"
  else
    echo "Doesn't support Linux OS: $OS_distro"
  fi
}

configure_chrony() {
  echo "Commenting default NTP and adding custom"

  if [[ "$OS_distro" == "ubuntu" ]]; then
    sed -i 's/^\s*\(pool\|server\)/# \1/' /etc/chrony/chrony.conf
    cat <<EOF >> /etc/chrony/chrony.conf
    # --- Custom NL NTP servers ---
    pool 0.nl.pool.ntp.org iburst
    pool 1.nl.pool.ntp.org iburst
    pool 2.nl.pool.ntp.org iburst
    pool 3.nl.pool.ntp.org iburst
EOF
  elif [[ "$OS_distro" == "amzn" ]]; then
    sed -i 's/^\s*\(pool\|server\)/# \1/' /etc/chrony.conf
    cat <<EOF >> /etc/chrony.conf
    # --- Custom NL NTP servers ---
    pool 0.nl.pool.ntp.org iburst
    pool 1.nl.pool.ntp.org iburst
    pool 2.nl.pool.ntp.org iburst
    pool 3.nl.pool.ntp.org iburst
EOF
  else
    echo "Doesn't support Linux OS: $OS_distro"
  fi
  systemctl restart chronyd 2>/dev/null || systemctl restart chrony
  echo "Chrony configured and restarted with custom servers"
}


if [[ "$OS_distro" == "ubuntu" ]]; then

    ssm_up

    if ! command -v chronyd >/dev/null 2>&1; then
        echo "Installing chrony on Ubuntu"
        apt-get update -y
        apt-get install -y chrony
        systemctl enable chrony
        systemctl start chrony
    echo "Installed chrony on Ubuntu"
    else
        echo "Chrony already installed on Ubuntu"
    fi

    configure_chrony

elif [[ "$OS_distro" == "amzn" ]]; then

    ssm_up

    if ! command -v chronyd >/dev/null 2>&1; then
        echo "Installing chrony on Amaxon Linux"
        if command -v yum >/dev/null 2>&1; then
            yum install -y chrony
            echo "Installed chrony on Amaxon Linux by yum"
        elif command -v dnf >/dev/null 2>&1; then
            dnf install -y chrony
            echo "Installed chrony on Amaxon Linux by dnf"
        fi
        systemctl enable chronyd
        systemctl start chronyd
    else
        echo "Chrony already installed on Amaxon Linux"
    fi

    configure_chrony

else
    echo "user-data doesn't support Linux OS: $OS_distro"
fi
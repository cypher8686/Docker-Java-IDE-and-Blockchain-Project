# Base OS
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive

# Install System Utilities, GUI (XFCE), and VNC
RUN apt-get update && \
    apt-get install -y git vim build-essential wget nano xfce4 xfce4-goodies tigervnc-standalone-server dbus-x11 libgtk-3-0 libwebkit2gtk-4.0-37 dos2unix curl && \
    # Install Node.js for Blockchain tools
    curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs openjdk-17-jdk && \
    apt-get clean

# Configure Java
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV PATH=$PATH:$JAVA_HOME/bin

# Install Eclipse IDE (Enterprise Java Edition)
RUN wget https://download.eclipse.org/technology/epp/downloads/release/2023-09/R/eclipse-jee-2023-09-R-linux-gtk-x86_64.tar.gz -O /tmp/eclipse.tar.gz && \
    mkdir -p /opt/eclipse && \
    tar -xvzf /tmp/eclipse.tar.gz -C /opt/eclipse --strip-components=1 && \
    rm /tmp/eclipse.tar.gz

# Install Blockchain Tools (Truffle & Ganache)
RUN npm install -g truffle ganache-cli

# Expose Ports (VNC and Ganache)
EXPOSE 5901 8545
WORKDIR /app

# Startup Script
COPY start-vnc.sh /app/start-vnc.sh
RUN dos2unix /app/start-vnc.sh
RUN chmod +x /app/start-vnc.sh
CMD ["/app/start-vnc.sh"]
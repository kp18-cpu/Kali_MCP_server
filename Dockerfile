# Use Kali Linux rolling as base
FROM kalilinux/kali-rolling

# Set working directory
WORKDIR /app

# Set Python unbuffered mode
ENV PYTHONUNBUFFERED=1

# Update and install required tools
RUN apt-get update && \
    apt-get install -y \
    python3 \
    python3-pip \
    nmap \
    nikto \
    sqlmap \
    wpscan \
    dirb \
    exploitdb \
    curl \
    wget \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements first for better caching
COPY requirements.txt .

# Install Python dependencies
RUN pip3 install --no-cache-dir -r requirements.txt --break-system-packages

# Copy the server code
COPY pentest_server.py .

# Create non-root user with specific UID
RUN useradd -m -u 1000 pentester && \
    chown -R pentester:pentester /app

# Switch to non-root user
USER pentester

# Run the server
CMD ["python3", "pentest_server.py"]

FROM blaize/retroarch

# Install nano
RUN apt-get update && apt-get install -y nano \
    && rm -rf /var/lib/apt/lists/*

# Create cleanup script
RUN mkdir -p /usr/local/bin
COPY cleanup-xlocks.sh /usr/local/bin/cleanup-xlocks.sh
RUN chmod +x /usr/local/bin/cleanup-xlocks.sh

# Add supervisor program block at the top of supervisord.conf
RUN sed -i '1i [program:cleanup-xlocks]\ncommand=/usr/local/bin/cleanup-xlocks.sh\npriority=1\nautostart=true\nstartsecs=0\nstartretries=0\nautorestart=false\nstdout_logfile=/dev/stdout\nstderr_logfile=/dev/stderr\n' /etc/supervisor/supervisord.conf

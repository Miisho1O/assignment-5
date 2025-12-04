FROM racket/racket:8.18

# Install system dependencies and clean up in one layer
RUN apt-get update && \
    apt-get install -y git curl && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /workspace

# Create a non-root user
RUN useradd -m -s /bin/bash racketuser && \
    chown -R racketuser:racketuser /workspace

USER racketuser

# Install Racket packages as the user
RUN raco pkg install --auto rackunit && \
    raco pkg install --auto debug && \
    raco pkg install --auto racket-langserver && \
    raco pkg install --auto fmt

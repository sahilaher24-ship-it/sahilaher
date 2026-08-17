#!/bin/bash

# Simple helper script for the TCP Client-Server Chat project.
# The project uses server.c and client.c on Linux/AlmaLinux.

set -e

case "$1" in
    build)
        echo "Compiling server..."
        gcc server.c -o server

        echo "Compiling client..."
        gcc client.c -o client

        echo
        echo "Build completed successfully."
        echo "Start the server with: ./run.sh server"
        echo "Then open another terminal and run: ./run.sh client"
        ;;

    server)
        if [ ! -f ./server ]; then
            echo "Server executable not found. Building first..."
            gcc server.c -o server
        fi

        echo "Starting TCP server on port 8080..."
        ./server
        ;;

    client)
        if [ ! -f ./client ]; then
            echo "Client executable not found. Building first..."
            gcc client.c -o client
        fi

        echo "Connecting to server at 127.0.0.1:8080..."
        ./client
        ;;

    clean)
        echo "Removing compiled files..."
        rm -f server client
        echo "Clean completed."
        ;;

    *)
        echo "TCP Client-Server Chat"
        echo
        echo "Usage:"
        echo "  ./run.sh build   - Compile server and client"
        echo "  ./run.sh server  - Start the server"
        echo "  ./run.sh client  - Start the client"
        echo "  ./run.sh clean   - Remove compiled files"
        echo
        echo "Typical workflow:"
        echo "  1. ./run.sh build"
        echo "  2. ./run.sh server"
        echo "  3. Open another terminal"
        echo "  4. ./run.sh client"
        ;;
esac

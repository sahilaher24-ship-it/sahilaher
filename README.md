# TCP Client-Server Chat Application

A simple TCP client-server chat application written in C using socket programming on Linux/AlmaLinux.

This project was created to understand how a client and a server communicate over TCP. The server listens on port **8080**, while the client connects through **127.0.0.1**.

## What is included?

```text
.
├── server.c
├── client.c
├── run.sh
└── README.md
```

- `server.c` - creates the TCP server, accepts a client, receives messages and sends replies.
- `client.c` - connects to the server, sends messages and receives replies.
- `run.sh` - makes compiling and running the project easier.
- `README.md` - project information and commands.

## Requirements

You need:

- Linux / AlmaLinux
- GCC compiler
- Two terminal windows

Check GCC:

```bash
gcc --version
```

## Run the project

### 1. Give permission to the shell script

```bash
chmod +x run.sh
```

### 2. Compile both programs

```bash
./run.sh build
```

This runs:

```bash
gcc server.c -o server
gcc client.c -o client
```

You can also compile manually:

```bash
gcc server.c -o server
gcc client.c -o client
```

### 3. Start the server

In Terminal 1:

```bash
./run.sh server
```

or directly:

```bash
./server
```

You should see messages similar to:

```text
Server socket created.
Server started on port 8080.

Waiting for client...
```

### 4. Start the client

Open a second terminal and go to the same project folder.

Then run:

```bash
./run.sh client
```

or directly:

```bash
./client
```

The client connects to:

```text
127.0.0.1:8080
```

The server should then show:

```text
Client connected.
```

## Chat

After the connection is established, type a message in the client terminal.

Example:

```text
You : hello
Server: hi
You : how are you?
Server: I am fine
```

To close the chat, type:

```text
exit
```

The project uses `exit` as the simple chat termination command.

## Useful Linux commands used for this project

Move to the project folder:

```bash
cd project-folder
```

List files:

```bash
ls
```

Check the current directory:

```bash
pwd
```

Compile the server:

```bash
gcc server.c -o server
```

Compile the client:

```bash
gcc client.c -o client
```

Make the script executable:

```bash
chmod +x run.sh
```

Run the server:

```bash
./server
```

Run the client:

```bash
./client
```

Run everything through the helper script:

```bash
./run.sh build
./run.sh server
./run.sh client
```

Remove compiled executables:

```bash
rm -f server client
```

## How the project works

The basic flow is:

```text
Client
   |
   |  TCP connection
   v
Server : 8080
   |
   |  Send / Receive messages
   v
Client
```

### Server side

The server:

1. Creates a socket.
2. Assigns port `8080`.
3. Binds the socket to the address.
4. Starts listening for a client.
5. Accepts the client connection.
6. Receives messages using `recv()`.
7. Sends replies using `send()`.
8. Closes the connection when the chat ends.

### Client side

The client:

1. Creates a socket.
2. Sets the server address to `127.0.0.1`.
3. Connects to port `8080`.
4. Sends messages using `send()`.
5. Receives replies using `recv()`.
6. Closes the socket when the user enters `exit`.

## Important socket functions

The main socket functions used in the project are:

```text
socket()    -> creates a socket
bind()      -> assigns the server address and port
listen()    -> waits for incoming connections
accept()    -> accepts a client
connect()   -> connects the client to the server
send()      -> sends data
recv()      -> receives data
close()     -> closes the socket
```

## Learning outcome

This project gave practical experience with:

- C socket programming
- TCP communication
- Client-server architecture
- Linux terminal commands
- GCC compilation
- Sending and receiving data
- Handling client/server disconnection
- Working with IP addresses and ports

The main idea we learned is simple: **the server waits for a connection, the client connects to it, and both sides can exchange messages through the TCP socket.**

## Troubleshooting

### `Permission denied` for `run.sh`

Run:

```bash
chmod +x run.sh
```

Then:

```bash
./run.sh build
```

### `Connection failed` on the client

Make sure the server is already running in another terminal:

```bash
./run.sh server
```

Then start the client:

```bash
./run.sh client
```

### `gcc: command not found`

Install GCC using the package manager available on your Linux system, then check:

```bash
gcc --version
```

### Port 8080 is already in use

Check which process is using the port:

```bash
ss -ltnp | grep 8080
```

Stop the old server process if necessary, then start the project again.

## Project reference

The project report describes this application as a TCP client-server chat application implemented in C on AlmaLinux, using TCP communication on port 8080. It also confirms that messages were successfully sent and received between the client and server.


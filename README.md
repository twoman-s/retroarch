# RetroArch Docker with X11 Lock Cleanup

This project provides a Dockerized setup for running **RetroArch** with an automatic cleanup mechanism for stale X11 lock files.

## Why this setup?

When the Docker container stops, it can leave behind **X11 lock files** in `/tmp` (e.g., `.X*-lock` and `.X11-unix/*`).  
On restart, these stale lock files cause conflicts that prevent the **VNC server** inside the RetroArch container from starting correctly.

To solve this, we add:

- A **cleanup script** (`cleanup-xlocks.sh`) that removes these files.
- A **Supervisor service** (`cleanup-xlocks`) configured to run **before RetroArch starts**, ensuring a clean environment every time the container starts.

---

## Features

- Based on [`blaize/retroarch`](https://hub.docker.com/r/blaize/retroarch).
- Installs `nano` for easy editing inside the container.
- Adds an automatic **X11 lock cleanup service** managed by Supervisor.
- Supports mounting your ROMs folder into the container.

---

## How to Build

Clone this repository:

```bash
git clone https://github.com/twoman-s/retroarch.git
cd retroarch
```

Build the Docker image:

```bash
docker-compose build
```

---

## How to Run

Start the container:

```bash
docker-compose up -d
```

The container will:

1. Run the cleanup script to remove any old X11 lock files.
2. Start RetroArch with a clean X11 environment.
3. Expose the RetroArch web interface on **port 6280**.

---

## Accessing RetroArch

Open your browser and navigate to:

```
http://localhost:6280
```

Your ROMs should be accessible inside the container via `/roms`.

---

## File Overview

- **Dockerfile**  
  Extends `blaize/retroarch`, installs `nano`, adds cleanup script, and configures Supervisor.

- **docker-compose.yml**  
  Defines the container service, volume for ROMs, and port mapping.

- **cleanup-xlocks.sh**  
  The script that clears stale X11 lock files.

---

## Example Workflow

1. Stop the container:
   ```bash
   docker-compose down
   ```
2. Start it again:
   ```bash
   docker-compose up -d
   ```
3. The cleanup service ensures no X11 lock conflicts, and RetroArch starts normally.

---

## Notes

- The cleanup runs **only at startup** (not as a recurring job).
- If you want to inspect the logs:
  ```bash
  docker logs retroarch
  ```

---

### License

MIT

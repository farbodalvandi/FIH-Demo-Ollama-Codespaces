# FIH Demo 29.3.27-ollama.1

A standalone demo of Farbod Infrastructure Hub with synthetic inventory and the local Ollama model `qwen2.5:1.5b`. This edition uses web port `8458` and its own database, backups, and model cache.

## GitHub Codespaces

1. Select **Code → Codespaces → Create codespace on main**.
2. The startup command extracts the release and starts the FIH and Ollama services. The first run downloads the Docker images and model. If startup reports an error, open the terminal and run `bash start-demo.sh`.
3. Open port `8458` from the **Ports** tab. In the terminal, run the following command to display the initial password for the `admin` account.

   ```bash
   bash FIH_Demo_29.3.27-ollama.1_Codespaces/.devcontainer/password.sh
   ```

4. In FIH, open **Administration → Ollama Settings → Test saved connection**. Ask Copilot `What is the installed memory of DEMO-SRV-001?` and check its answer against Asset Manager.

Keep the forwarded port private for personal testing. Stop and start the same Codespace to reuse the database and model cache. The application connects to Ollama internally on port `11434`.

## Local Docker Desktop

Download and extract [the release ZIP](FIH_Demo_29.3.27-ollama.1_Codespaces.zip). On a Mac with Docker Desktop running, execute `bash RUN_MAC.command` from the extracted directory and open `http://localhost:8458`. Instructions in Persian are included in `README_CODESPACES_FA.md`.

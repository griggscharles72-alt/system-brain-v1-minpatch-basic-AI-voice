# **System Brain v1 with TTS Integration**

## **Overview:**

System Brain v1 is a local CLI reasoning engine that utilizes **Ollama** for model inference, processes input, and speaks the results using **TTS** when the `--tts` flag is set. This setup can handle engineering-related queries, provide observations, recommendations, and speak them aloud.

### **Features:**

* Local reasoning engine based on **Ollama**.
* Speaks **summary** and **observations** via TTS (Text-to-Speech).
* Optionally logs results into a local SQLite database for memory retrieval.
* No background loops or web server; it’s designed to be simple and deterministic.

---

## **Requirements:**

### **Supported OS:**

* **Ubuntu 22.04+** (Tested on Ubuntu 24.04)
* **Debian-based distros** should work fine.

### **System Requirements:**

* **CPU-only is fine** (slower performance compared to GPU).
* Disk space: Model pull (~4+ GB depending on model).
* **Network required** only for installing and pulling the model (no cloud API calls).

### **Dependencies:**

* **Python 3.x**
* **SQLite3** (for memory logging)
* **pyttsx3** (for Text-to-Speech)

---

## **Setup Instructions:**

### **Step 1: Install System Dependencies**

Run the following commands from inside your project folder (`~/system-brain-v1-minpatch`):

```bash
# Navigate to the project folder (if not already there)
cd ~/system-brain-v1-minpatch

# Install necessary system dependencies
bash scripts/install_system_deps.sh
bash scripts/install_ollama.sh
bash scripts/install_tts.sh    # Install TTS (Text-to-Speech) support
bash scripts/checks.sh         # Verify everything is set up properly
```

### **Step 2: Pull the Model**

If you haven't done this already, pull the model you want to use:

```bash
ollama pull mistral       # Recommended starter model
# OR
ollama pull phi3         # Lighter model, faster on CPU
```

### **Step 3: Verify Model Installation**

Make sure the model was successfully pulled and is available for inference:

```bash
ollama list               # List available models
```

### **Step 4: Test the System**

Run the following command to test everything is set up correctly and TTS works:

```bash
echo "How do I debug a failed systemd service?" | python3 brain.py --model mistral --timeout 120 --tts
```

This should speak the **summary** and **observations** aloud.

---

## **Usage Instructions:**

### **Running the Brain with TTS:**

You can run your queries through the engine and have it speak the results using:

```bash
echo "Your question here" | python3 brain.py --model mistral --timeout 120 --tts
```

This will:

1. **Run the query** through **Ollama**.
2. **Speak the response** aloud using **TTS** (if `--tts` is set).

### **Available Flags:**

* `--model <model_name>`: Specify the model you want to use (default: `mistral`).
* `--timeout <seconds>`: Set the timeout for the query (default: 120 seconds).
* `--tts`: Enable Text-to-Speech output for spoken responses.
* `--memory`: Store and retrieve past queries in a local SQLite database (for version 2).

### **Run in Plan Mode:**

You can change the behavior to get **step-by-step recommendations** instead of just observations by using `--mode plan`:

```bash
echo "Give a step-by-step plan to debug DNS." | python3 brain.py --model mistral --timeout 120 --mode plan --tts
```

---

## **Memory Functionality (Optional):**

If you enable the `--memory` flag, the engine will **store** input/output into an SQLite database (`data/memory.sqlite`) and **retrieve the last few turns** to inject context into future queries.

### **Override Memory Depth:**

By default, **6 turns** of memory are stored. You can override this by setting the environment variable `SABLE_MEMORY_K`:

```bash
SABLE_MEMORY_K=10 echo "continue" | python3 brain.py --memory --tts
```

This will retrieve and inject the last **10 turns** instead of the default 6.

---

## **Resetting and Uninstalling:**

### **Resetting Project Artifacts (SQLite only):**

```bash
bash scripts/reset_project.sh
```

This will reset the memory and clear the database entries.

### **Uninstalling All Dependencies (Best-Effort):**

```bash
bash scripts/uninstall_all.sh
```

This will stop the **Ollama service**, remove **TTS** packages, and attempt to remove **Ollama binary/service** files. Be sure to **read the script** before running it.

---

## **Important Notes:**

* **TTS will only speak** if you use the `--tts` flag in the command.
* **Do not forget to be in the correct directory** when running the scripts and commands. Always navigate to `~/system-brain-v1-minpatch` or your project folder before running any of the setup or usage commands.

---

### **The Future of System Brain:**

This version (v1) is **basic and deterministic**. It doesn't do background tasks, doesn't automatically update, and doesn't make changes to system files.

* **Version 2** will incorporate more advanced features like **multi-engine fallback**, **automated updates**, and **more complex memory handling**.
* **Integrating LlamaCPP**: If you want to experiment with the **Llama model**, you can set up **llama.cpp** as a fallback engine for model inference.

---

### **Conclusion:**

You now have a fully functional, simple **offline reasoning engine** that can **speak back** with observations and summaries. Enjoy running queries, debugging systems, or building more complex use cases!


### **Let me know if you need any more tweaks or explanations, and happy coding!**

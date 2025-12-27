#!/bin/bash

# ---------------------------------------------------------------------------------------------------

# ComfyUI Setup Script for WAN 2.2 Models
# This script installs dependencies and downloads all required models

# ---------------------------------------------------------------------------------------------------

set -e  # Exit on any error

echo "=================================="
echo "ComfyUI WAN 2.2 Setup Script"
echo "=================================="
echo ""

# ---------------------------------------------------------------------------------------------------

# Activate virtual environment
echo "[1/8] Activating virtual environment..."
cd /workspace/madapps/ComfyUI/
source .venv/bin/activate
echo "✓ Virtual environment activated"
echo "Python: $(which python)"
echo ""

# ---------------------------------------------------------------------------------------------------

# Navigate to ComfyUI directory
echo "[2/8] Installing Python dependencies..."
cd /workspace/madapps/ComfyUI
pip install -r requirements.txt
pip install torchsde
pip install einops transformers safetensors aiohttp pyyaml Pillow scipy tqdm psutil triton
echo "✓ Dependencies installed"
echo ""

# ---------------------------------------------------------------------------------------------------

# Create model directories
echo "[3/8] Creating model directories..."
mkdir -p /workspace/madapps/ComfyUI/models/unet
mkdir -p /workspace/madapps/ComfyUI/models/clip
mkdir -p /workspace/madapps/ComfyUI/models/vae
mkdir -p /workspace/madapps/ComfyUI/models/loras
echo "✓ Directories created"
echo ""

# ---------------------------------------------------------------------------------------------------

# Download UNET models
echo "[4/8] Downloading UNET models (this will take a while - ~56GB)..."
cd /workspace/madapps/ComfyUI/models/unet/
wget -c https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_t2v_low_noise_14B_fp16.safetensors
wget -c https://huggingface.co/Comfy-Org/Wan_2.2_ComfyUI_Repackaged/resolve/main/split_files/diffusion_models/wan2.2_t2v_high_noise_14B_fp16.safetensors
echo "✓ UNET models downloaded"
echo ""

# ---------------------------------------------------------------------------------------------------

# Download CLIP model
echo "[5/8] Downloading CLIP text encoder..."
cd /workspace/madapps/ComfyUI/models/clip/
wget -c https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/text_encoders/umt5_xxl_fp8_e4m3fn_scaled.safetensors
echo "✓ CLIP model downloaded"
echo ""

# ---------------------------------------------------------------------------------------------------

# Download VAE model
echo "[6/8] Downloading VAE..."
cd /workspace/madapps/ComfyUI/models/vae/
wget -c https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged/resolve/main/split_files/vae/wan_2.1_vae.safetensors
echo "✓ VAE downloaded"
echo ""

# ---------------------------------------------------------------------------------------------------

# Download LoRA models
echo "[7/8] Downloading LoRA models..."
cd /workspace/madapps/ComfyUI/models/loras/
wget -c https://huggingface.co/allyourtech/instagirl/resolve/main/Instagirlv2.5-HIGH.safetensors
wget -c https://huggingface.co/allyourtech/instagirl/resolve/main/Instagirlv2.5-LOW.safetensors
wget -c https://huggingface.co/Danrisi/Lenovo_Qwen/resolve/main/lenovo.safetensors
wget -c https://huggingface.co/Kijai/WanVideo_comfy/resolve/main/Wan21_T2V_14B_lightx2v_cfg_step_distill_lora_rank32.safetensors
wget -c https://huggingface.co/voyyagency/Ana/resolve/main/madgirl7.safetensors

# Rename lenovo to match workflow
mv /workspace/madapps/ComfyUI/models/loras/lenovo.safetensors /workspace/madapps/ComfyUI/models/loras/Lenovo.safetensors
echo "✓ LoRA models downloaded"
echo ""

# ---------------------------------------------------------------------------------------------------


# Download ComfyUI Missing Custom Nodes
echo "[8/8] Downloading ComfyUI Missing Custom Nodes..."

# Navigate to the custom_nodes directory
cd /workspace/madapps/ComfyUI/custom_nodes

# Clone and install rgthree-comfy (no dependencies needed)
git clone https://github.com/rgthree/rgthree-comfy.git

# Clone and install comfyui-propost with its dependencies
git clone https://github.com/digitaljohn/comfyui-propost.git
cd comfyui-propost
pip install numpy Pillow opencv-python colour-science
cd ..

# Clone and install RES4LYF with its dependencies
git clone https://github.com/ClownsharkBatwing/RES4LYF.git
cd RES4LYF
pip install matplotlib pywavelets "numpy>=1.26.4"
cd ..

# Restart  ComfyUI if it's running
pkill -f "python main.py" && nohup python /workspace/madapps/ComfyUI/main.py --listen 0.0.0.0 &

# ---------------------------------------------------------------------------------------------------

echo "=================================="
echo "✓ Setup Complete!"
echo "=================================="
echo ""
echo "Next steps:"
echo "1. Go to your Runpod Pods and select this running pod (https://console.runpod.io/pods)"
echo "2. Open a NEW ComfyUI Port 8188 tab. (In case you never opened it, just open it)"
echo "3. Enjoy!"
echo ""
echo "---------------------------------------------------------------------------------------------------"
echo ""
echo "Do you have a trained LORA and want to upload it?"
echo "1. Open the Runpod <File Browser> tab (Port 8080)"
echo "2. Go to the following folder (madapps > ComfyUI > models > loras)"
echo "3. Click on the Upload Icon at the top right, and then upload your custom .safetensors lora FILE that you will use in your custom workflow."
echo "4. Wait for it to upload (information in the window at the bottom left)"
echo "5. Done! your .safetensors lora is ready to use in ComfyUI!"
echo ""
echo "(In case you don't see your uploaded .safetensors lora in your comfyui workflow, just open the ComfyUI Port 8188 tab again)"
echo ""

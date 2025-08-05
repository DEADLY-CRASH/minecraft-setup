#!/bin/bash

# Update & upgrade
sudo apt update && sudo apt upgrade -y

# Install Java 21
sudo apt install openjdk-21-jdk unzip -y

# Create minecraft directory
mkdir -p ~/minecraft
cd ~/minecraft

# Download PaperMC latest build (1.21.1 - Build 120)
wget https://api.papermc.io/v2/projects/paper/versions/1.21.1/builds/120/downloads/paper-1.21.1-120.jar -O paper.jar

# Accept EULA
echo "eula=true" > eula.txt

# Ask for single player world zip file
read -p "Do you want to upload your single player world now? (y/n): " upload_choice
if [[ "$upload_choice" == "y" ]]; then
    echo "Please upload your world ZIP to ~/minecraft folder using SCP before starting the server."
    echo "Example (Windows PowerShell): scp MyWorld.zip username@server-ip:~/minecraft/"
    read -p "Enter the name of your world ZIP file (with .zip): " world_zip
    if [[ -f "$world_zip" ]]; then
        unzip "$world_zip"
        world_folder=$(unzip -Z1 "$world_zip" | head -1 | cut -f1 -d"/")
        mv "$world_folder" world
        echo "✅ World imported successfully!"
    else
        echo "⚠ File not found. Server will start with a new world."
    fi
fi

# Create start script
cat <<EOL > start.sh
#!/bin/bash
java -Xmx4G -Xms2G -jar paper.jar --nogui
EOL

chmod +x start.sh

echo "✅ Minecraft server setup complete!"
echo "➡ To start the server, run: cd ~/minecraft && ./start.sh"

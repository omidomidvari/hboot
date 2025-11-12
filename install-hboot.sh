#!/bin/bash

echo "🔧 Setting up hboot environment..."

# Update package list
sudo apt update

# Install required packages
sudo apt install -y dialog tmux ranger busybox

# Create placeholder scripts if missing
for script in start.sh flex.sh install.sh; do
  if [ ! -f "$script" ]; then
    echo "#!/bin/bash" > "$script"
    echo "echo Running $script..." >> "$script"
    chmod +x "$script"
    echo "✅ Created $script"
  fi
done

# Create hboot script if missing
if [ ! -f "hboot" ]; then
  echo "⚠️ hboot script not found. Please paste the final hboot menu script into a file named 'hboot' and make it executable:"
  echo "chmod +x hboot"
else
  chmod +x hboot
  echo "✅ hboot script is ready to run"
fi

echo "✅ Setup complete. You can now launch the boot menu with:"
echo "./hboot.sh"


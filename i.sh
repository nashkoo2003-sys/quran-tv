wget -O c.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install -y ./c.deb
sed -i 's/chromium-browser/google-chrome/g' start.sh
bash start.sh

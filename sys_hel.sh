# ===== Custom Linux Dashboard =====
echo "------------------------------------"
echo "   Welcome, $USER!"
echo "   System Info on $(date)"
echo "------------------------------------"

# Uptime
echo "⏱ Uptime: $(uptime -p)"

# CPU Usage (top line from top/grep)
echo "💻 CPU Load: $(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}')%"

# Memory Usage
echo "🧠 Memory: $(free -h | awk '/^Mem:/ {print $3 "/" $2}')"

# Disk Usage
echo "💾 Disk: $(df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}')"

# Temperatures (needs lm-sensors installed & configured)
if command -v sensors &> /dev/null; then
    echo "🌡 Temp: $(sensors | grep 'Package id 0:' | awk '{print $4}')"
fi

echo "------------------------------------"

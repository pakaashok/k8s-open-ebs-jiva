#═══════════════════════════════════════════════════════════════════════════════
# 🔵 RUN ON: MASTER NODE - Install on all nodes at once
#═══════════════════════════════════════════════════════════════════════════════

# On Master (run directly)
sudo apt update && sudo apt install -y open-iscsi
sudo systemctl enable iscsid && sudo systemctl start iscsid

# On Workers (via SSH)
for node in worker1 worker2; do
  echo "=== Installing iSCSI on $node ==="
  ssh vagrant@$node "sudo apt update && sudo apt install -y open-iscsi && sudo systemctl enable iscsid && sudo systemctl start iscsid"
done

# Verify on all nodes
echo ""
echo "=== Verifying iSCSI ==="
echo "Master:"
sudo systemctl is-active iscsid
for node in worker1 worker2; do
  echo "$node:"
  ssh vagrant@$node "sudo systemctl is-active iscsid"
done
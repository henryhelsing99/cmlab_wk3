
#!/bin/bash


LOG_FILE="logjune10.log"
DATE=$(date)

# ── Functions ──────────────────────────────

print_header() {
    echo "======================================"
    echo "  LOG ANALYSIS"
    echo " Generated: $DATE"
    echo "======================================"
   grep -i "failed password" "logjune10.log"
}

check_failed_logins() {

    echo ""
    echo "--- FAILED PASSWORD ATTEMPTS ---"

    FAIL_COUNT=$(grep -i "Failed password" "$LOG_FILE"| wc -l)

    echo "Total:Failed Login Attempts: $FAIL_COUNT"

    if [ "$FAIL_COUNT" -gt 15 ]
    then
        echo "STATUS: HIGH — Possible brute force attack"
    elif [ "$FAIL_COUNT" -lt 16 ]
    then
        echo "STATUS: NORMAL"
    else
        echo "STATUS: CLEAN — No failed login attempts"
    fi
}


check_successful_logins() {

    echo ""
    echo "--- SUCCESSFUL LOGINS ---"

    grep "Accepted password" "$LOG_FILE" \
    | awk '{print $8, ":" $10}'
}
check_sudo_usage() {

    echo ""
    echo "--- SUDO USAGE ---"

    grep "sudo" "$LOG_FILE"

    if [ $? -ne 0 ]
    then
        echo "No sudo activity found"
    fi
}

# ── Main Program ───────────────────────────

print_header

check_failed_logins

check_successful_logins
check_sudo_usage

echo ""
echo "======================================"
echo " LOG ANALYSIS COMPLETED."
echo "======================================"

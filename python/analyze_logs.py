import csv
from collections import Counter
from pathlib import Path

LOG_FILE = Path(__file__).parent / "auth_log.csv"
THRESHOLD = 3

def main():
    failed_by_ip = Counter()
    failed_by_user = Counter()
    total = 0
    failed = 0

    with LOG_FILE.open(newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            total += 1
            if row["status"].strip().upper() == "FAILED":
                failed += 1
                failed_by_ip[row["ip_address"].strip()] += 1
                failed_by_user[row["username"].strip()] += 1

    print(f"Total log entries: {total}")
    print(f"Failed logins: {failed}")
    print("\nTop Failed IPs:")
    for ip, count in failed_by_ip.most_common():
        flag = "  [ALERT: POSSIBLE BRUTE-FORCE]" if count >= THRESHOLD else ""
        print(f"  - {ip}: {count}{flag}")

    print("\nTop Targeted Users:")
    for user, count in failed_by_user.most_common():
        print(f"  - {user}: {count}")

if __name__ == "__main__":
    main()

# IP Tracker

A simple Bash script that fetches **geolocation information** of any IP address using the API from **ip-api.com**.  
It displays details like **Country, Region, City, ZIP Code**, and more.

---

## ✅ Requirements

This tool requires the following packages:

- **curl** – to send HTTP requests  
- **jq** – to parse JSON responses

### Install `jq`

#### On Arch / Manjaro / Garuda (pacman-based)
```bash
sudo pacman -S jq
```

#### On Ubuntu / Debian (apt-based)
```bash
sudo apt update
sudo apt install -y jq
```

> Make the script executable if needed:
```bash
chmod +x tracker.sh
```

---

## 📌 Usage

```bash
./tracker.sh <IP_ADDRESS>
```

### Example:
```bash
./tracker.sh XX.XX.XXX.XXX
```

---

## 📝 Example Output

```
COUNTRY: YYYY
COUNTRYCODE: XXXX
REGION: YYYY
CITY: YYYY
ZIPCODE: XXX
```

---

## ❗ Error Handling

- If **no IP is provided**, the script prints:
```bash
Usage: ./tracker.sh IP
```

- If an **invalid or unreachable IP** is provided, the script prints:
```
Write a valid IP!
```

---

## 🔍 How It Works

The script sends a request to:
```
http://ip-api.com/json/<IP>
```
Then it extracts fields from the JSON response using `jq`.

---

## ⚠️ Disclaimer

This script is intended **for educational and research purposes only.**  
Do **not** use it to track people without their permission.

# 🖥️ TICK Monitoring Stack

A production-ready monitoring and alerting setup using the TICK stack:

- **Telegraf** → Collects metrics from servers, databases, and applications  
- **InfluxDB** → Time-series database for storing metrics  
- **Chronograf** → UI for exploring data and building dashboards  
- **Kapacitor** → Real-time alerting and processing engine  

---

## 🚀 Features
- Collects system and application metrics with **Telegraf**  
- Stores time-series data in **InfluxDB**  
- Visualize metrics in **Chronograf** and **Grafana**  
- Define **alerts** and thresholds using **Kapacitor (TICKscripts)**  
- Fully containerized with **Docker Compose**  

---

## 📂 Project Structure
```
tick-monitoring-stack/
│── docker-compose.yml
│── .env
│── telegraf/
│    └── telegraf.conf
│── kapacitor/
│    └── kapacitor.conf
│── README.md
```

---

## ⚡ Quick Start

### 1️⃣ Clone the repo
```bash
git clone https://github.com/saikumaradapa/tick-monitoring-stack.git
cd tick-monitoring-stack
```

### 2️⃣ Start services
```bash
docker-compose up -d
```

### 3️⃣ Access the services
- **InfluxDB** → [http://localhost:8086](http://localhost:8086)  
- **Chronograf** → [http://localhost:8888](http://localhost:8888)  
- **Kapacitor** → [http://localhost:9092](http://localhost:9092)  
- **Grafana** → [http://localhost:3000](http://localhost:3000)  

---

## 🔔 Example Alert (Kapacitor)
```tick
stream
    |from()
        .measurement('cpu')
        .where(lambda: "cpu" == 'cpu-total')
    |window()
        .period(10s)
        .every(10s)
    |mean('usage_idle')
    |alert()
        .crit(lambda: "mean" < 20)
        .log('/tmp/cpu_alerts.log')
```

---

## 📊 Dashboards
- Import Grafana dashboards for CPU, Memory, Disk, and Database monitoring.  
- Use Chronograf’s query builder to explore metrics.  

---

## 🤝 Contributing
Pull requests are welcome!

---

## 📜 License
MIT License © 2025 Sai Kumar Adapa

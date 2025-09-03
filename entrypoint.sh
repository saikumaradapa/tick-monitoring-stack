#!/bin/bash
set -e

echo ">>> Waiting for InfluxDB to start..."
sleep 10

echo ">>> Creating InfluxDB users and database..."
influx -execute "CREATE DATABASE $INFLUXDB_DB"
influx -execute "CREATE USER $INFLUXDB_ADMIN_USER WITH PASSWORD '$INFLUXDB_ADMIN_PASSWORD' WITH ALL PRIVILEGES"
influx -execute "CREATE USER $INFLUXDB_USER WITH PASSWORD '$INFLUXDB_USER_PASSWORD'"
influx -execute "GRANT ALL ON $INFLUXDB_DB TO $INFLUXDB_USER"
influx -execute "CREATE USER $KAPACITOR_USER WITH PASSWORD '$KAPACITOR_PASSWORD'"
influx -execute "GRANT ALL ON $INFLUXDB_DB TO $KAPACITOR_USER"

echo ">>> InfluxDB setup completed!"
exec "$@"

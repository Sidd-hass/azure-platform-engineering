# Observability & Monitoring Stack

This directory contains configuration for Prometheus, Grafana, OpenTelemetry, and Loki.

## Configurations
- **`kube-prometheus-stack-values.yaml`**: Helm values for Prometheus Operator, Grafana, and Alertmanager.
- **`otel-collector.yaml`**: OpenTelemetry Collector DaemonSet and ConfigMap for logs, metrics, and traces.
- **`loki-stack-values.yaml`**: Loki & Promtail stack parameters for centralized logging.
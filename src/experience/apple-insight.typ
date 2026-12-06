#let bear = (
  title: "Distributed Data Ingestion & Edge Systems",
  name: "Bear",
  bullets: (
    "Designed and built a lightweight Go daemon deployed to secure manufacturing sites for high-volume data extraction",
    "Built fault-tolerant coordination for edge nodes handling network partitions, retries, and state recovery",
    "Scaled the ingestion pipeline to collect multiple terabytes of manufacturing compliance and research data",
    "Designed an AWS IAM credential vending model for dynamic S3 access control",
    "Built CI/CD and packaging pipelines for deployment to isolated environments",
  ),
)

#let ipa-ray = (
  title: "Distributed ML Compute & Ray Platform",
  name: "IPA",
  bullets: (
    "Built a Python SDK wrapping Ray cluster provisioning and job execution for distributed data analysis",
    "Integrated Ray datasets with custom Iceberg/S3 indexing to support predicate pushdown and selective reads",
    "Worked with ML researchers to migrate single-node workloads to distributed Ray clusters",
  ),
)

#let insight-lab = (
  title: "Large-Scale Analytics & Lakehouse Architecture",
  name: "Insight Lab",
  bullets: (
    "Co-led the implementation of an Iceberg-based data lakehouse for manufacturing analytics",
    "Tuned EKS bin-packing and autoscaling policies to reduce idle compute costs",
    "Built custom indexes in Rust and Polars to speed up data lookups",
    "Defined cross-team SLOs, query performance benchmarks, and observability standards",
  ),
)

#let argus = (
  title: "Real-Time ML & Inference Infrastructure",
  name: "Argus",
  bullets: (
    "Designed and built a real-time ML inference pipeline to run arbitrary containerized models",
    "Built ELT pipelines to aggregate and structure manufacturing telemetry",
    "Designed an HA monitoring stack using Prometheus, Grafana, and Splunk",
    "Developed cross-language S3 client-side encryption libraries for service-to-service data exchange",
  ),
)

#let apple-insight = (
  title: "Software Engineer",
  company: "Apple (Manufacturing Data Insight)",
  location: "Austin, Texas",
  date: "May 2019 - October 2025",
  tools: "Go, Python, Kubernetes, Docker, AWS (EKS, EC2, S3, IAM), Linux Tooling, Kafka, Spark, Iceberg, Ray, Rust, Prometheus, Grafana",
  projects: (
    bear,
    ipa-ray,
    insight-lab,
    argus,
  ),
)

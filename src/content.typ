// Resume content data

#let job-title = "Software Engineer"

#let header-data = (
  name: "Morgan Watson-Morris",
  title: job-title,
  title_exp: job-title + " | 10 Years Professional Experience",
  email: "morgan@morganw.com",
  phone: "(989) 430-8935",
  github: "github.com/morganwm",
)

#let overview-items = (
  "6+ Years at Apple: Infrastructure/Services on Manufacturing data (Current Job)",
  "2 Years at Startups: Application/Services",
  "2 Years at Dow Chemical: Robotics/Automation",
)

// Company-specific overview paragraphs. Select at compile time with:
//   typst compile resume.typ --input company=<key>
// No --input flag (or company=base) produces the generic resume.
#let overviews = (
  base: [
    Senior Software Engineer with 10+ years of experience building data platforms, distributed systems, and ML infrastructure on AWS and Kubernetes. Built high-throughput ingestion pipelines, Iceberg analytics platforms, and real-time inference services across manufacturing and research teams. Comfortable working directly with engineers and researchers to scope open-ended problems and ship reliable production software.
  ],
  temporal: [
    Senior Software Engineer with 10+ years of experience building distributed systems, fault-tolerant infrastructure, and developer platforms. Built high-throughput Go coordination and ingestion services, multi-tenant AWS and Kubernetes workloads, and HA monitoring stacks. Focused on services that recover cleanly from failure and internal tooling that helps other teams ship reliably.
  ],
  chainguard: [
    Senior Software Engineer with 10+ years of experience building cloud-native infrastructure, build and packaging pipelines, and internal platforms. Shipped Go and Python services on AWS and Kubernetes, including CI/CD and packaging pipelines for isolated environments and AWS IAM credential vending for least-privilege S3 access. Experienced debugging toolchain and infrastructure failures in production.
  ],
  overland: [
    Senior Software Engineer with 10+ years of experience building real-time ML infrastructure, edge systems, and sensor data platforms. Built fault-tolerant edge daemons, real-time inference pipelines for containerized models, and large-scale telemetry ingestion on AWS and Kubernetes. Started career writing control software for industrial robotics and lab automation, with hands-on experience deploying software to physical hardware.
  ],
  gable: [
    Senior Software Engineer with 10+ years of experience building data platforms, ingestion pipelines, and Iceberg-based lakehouse infrastructure on AWS and Kubernetes. Built compliance-grade telemetry collection and strongly typed schema systems with clear data ownership. Experienced working closely with the engineers generating telemetry and the researchers consuming it.
  ],
  stoke: [
    Senior Software Engineer with 10+ years of experience building manufacturing and test data systems, analytics platforms, and real-time telemetry, with a background in mechanical engineering. Built high-throughput ingestion pipelines, Iceberg lakehouse analytics, and Prometheus/Grafana monitoring stacks on AWS and Kubernetes. Started career in industrial robotics and lab automation, working directly with hardware and test systems.
  ],
)

#let company = sys.inputs.at("company", default: "base")

#let overview-description = if company in overviews {
  overviews.at(company)
} else {
  panic("Unknown company '" + company + "'; expected one of: " + overviews.keys().join(", "))
}

// Work experience entries live in src/experience/, one file per role.
// Order on the page is set by the work-experience list below.
#import "experience/apple-sds.typ": apple-sds
#import "experience/apple-insight.typ": apple-insight
#import "experience/social-solutions.typ": social-solutions
#import "experience/axial.typ": axial
#import "experience/dow.typ": dow

#let work-experience = (
  apple-sds,
  apple-insight,
  social-solutions,
  axial,
  dow,
)

#let education = (
  (
    degree: "B.S. Mechanical Engineering",
    institution: "The University of Texas at Austin",
    date: "2015",
  ),
)

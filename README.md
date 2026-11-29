# DevOps Portfolio Demo

A small end-to-end demo showing how I approach infrastructure: containerization,
CI/CD, Kubernetes, IaC, and monitoring — each piece modeled on patterns from
real production work.

This isn't a live production system — it's a compact reference implementation
built to show the *patterns*, not a business. Feel free to clone it, break it,
and run it locally.

## What's in here

```
app/                    Simple Flask API (health check + metrics endpoints)
Dockerfile              Multi-stage build with layer caching
.github/workflows/      CI/CD pipeline: lint → test → build → push → deploy
k8s/                    Deployment, Service, Ingress, HPA
terraform/              VPC + EKS cluster, with cost-saving scheduled scaling
monitoring/             Prometheus alert rules
```

## The patterns, and where they came from

**Dockerfile — multi-stage build + layer caching**
On a real project, a monolithic app's CI pipeline took ~40 minutes per deploy
because dependencies were reinstalled on every build. Splitting the build into
a dependency stage and a runtime stage, plus caching layers in CI, cut that to
~6 minutes. The `Dockerfile` here follows the same separation.

**CI/CD pipeline — parallel jobs + GHA layer caching**
`ci-cd.yml` runs lint and test in parallel, then builds with `cache-from`/`cache-to`
so unchanged layers aren't rebuilt. Same principle as above, applied at the
pipeline level.

**Kubernetes manifests — health checks + autoscaling**
`k8s/deployment.yaml` includes readiness/liveness probes and an HPA. These
aren't decorative — a missing readiness probe is a common cause of traffic
being routed to pods that aren't actually ready yet.

**Terraform — scheduled scaling for non-prod**
`terraform/scheduled_scaling.tf` scales staging node groups to zero outside
work hours. On a real project, this kind of scheduling (combined with Spot
instances and right-sizing) reduced monthly AWS spend by roughly 35%.

**Monitoring — connection pool alerts**
`monitoring/alerts.yaml` includes alerts on database connection pool
saturation. These are modeled directly on a Friday-evening production
outage caused by pool exhaustion after a bad release — the kind of alert
that, in hindsight, should have existed before the incident, not after.

## Running it locally

```bash
docker build -t devops-demo .
docker run -p 5000:5000 devops-demo
curl http://localhost:5000/health
```

## About me

I'm a DevOps engineer with 3+ years of experience with CI/CD, Kubernetes,
Terraform, and cloud cost optimization. I build infrastructure that's
reliable, documented, and easy for a team to maintain — not just something
that works today.

[Link to Fiverr profile]

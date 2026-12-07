# cen4802 Project

## Author

Russell Alexander

## Project Description

This is a DMS application for managing personal / portfolio projects.
Its primary purpose is to serve as the starter repo for CEN4802 lessons and assignments.

## Running the Application

The frontend always runs locally for now (`npm run dev`) and talks to the backend at `http://localhost:8080`
(override with `NEXT_PUBLIC_API_URL`). The backend can be started in any of the ways below.

### Prerequisites

| Option                   | Requires                                        |
|--------------------------|---------------------------------------------    |
| 1. Maven                 | JDK 24, Maven                                   |
| 2. Docker                | Docker                                          |
| 3. Kubernetes (Terraform)| Terraform >= 1.5, kubectl, a cluster (Minikube) |
| 4. Kubernetes (manifest) | kubectl, a cluster (Minikube)                   |
| Frontend                 | Node.js and npm                                 |

### Backend

#### 1. Locally with Maven

```bash
  # start backend on localhost:8080
  cd backend
  mvn spring-boot:run
```

#### 2. Docker

```bash
  # build the image (runs the tests) and run it on localhost:8080
  cd backend
  docker build -t cen4802-backend .
  docker run --rm -p 8080:8080 cen4802-backend
```

Or run the image published by CI instead of building it:

```bash
  docker run --rm -p 8080:8080 ghcr.io/ralexander-dev/cen4802-backend:latest
```

#### 3. Kubernetes with Terraform (recommended)

Terraform creates the `cen4802` namespace and the backend Deployment, Service, and PodMonitor.
See `terraform/variables.tf` for the settings you can override (copy `terraform/terraform.tfvars.example` to `terraform/terraform.tfvars`).

```bash
  # start the cluster if it isn't running
  minikube start

  cd terraform
  terraform init
  terraform apply

  # the Service is cluster-internal only; expose it on localhost:8080
  kubectl -n cen4802 port-forward svc/backend 8080:8080
```

The PodMonitor needs the Prometheus Operator CRDs (kube-prometheus-stack). On a cluster without them, run
`terraform apply -var enable_pod_monitor=false`.

To stop the backend: `terraform destroy`.

#### 4. Kubernetes with the raw manifest

Applies `backend/k8s/backend.yaml` to the `default` namespace without Terraform.

```bash
  kubectl apply -f backend/k8s/backend.yaml
  kubectl port-forward svc/backend 8080:8080
```

The manifest also creates a PodMonitor, so it requires the Prometheus Operator CRDs and a `monitoring` namespace.
To stop the backend: `kubectl delete -f backend/k8s/backend.yaml`.

> Use either option 3 or option 4, not both. They deploy to different namespaces, so running both would create two
> backends and duplicate metrics, and the PodMonitors have the same name and would conflict.

### Frontend

Start the backend using one of the options above, then in a new terminal session:

```bash
  # start frontend on localhost:3000
  cd frontend
  npm install
  npm run dev
```

The backend only allows requests from `http://localhost:3000` (CORS).

### Verify

```bash
  curl http://localhost:8080/actuator/health   # {"status":"UP",...}
```

# helm-toolbox

Image Docker basée sur Debian Bookworm, fournissant les outils nécessaires pour interagir avec un cluster Kubernetes et déployer des charts Helm depuis une CI ou un poste de travail.

## Outils inclus

- `helm` (canal stable, repo `baltocdn.com`)
- `kubectl` v1.32.0 (linux/amd64)
- `curl`, `gnupg2`, `net-tools`, `ssh`, `apt-transport-https`
- `sshpass`
- `infisical` (CLI)

## Image

L'image est publiée sur GitHub Container Registry :

```
ghcr.io/lunifyfr/helm-toolbox:<tag>
```

Tags disponibles à chaque release :

- `X.Y.Z` (version exacte)
- `X.Y`
- `X`
- `latest`

## Usage

```sh
docker run --rm -it ghcr.io/lunifyfr/helm-toolbox:latest helm version
docker run --rm -it ghcr.io/lunifyfr/helm-toolbox:latest kubectl version --client
docker run --rm -it ghcr.io/lunifyfr/helm-toolbox:latest infisical --version
```

Exemple en CI (GitLab, GitHub Actions, etc.), montage du kubeconfig :

```sh
docker run --rm \
  -v "$HOME/.kube:/root/.kube" \
  -v "$PWD:/workdir" -w /workdir \
  ghcr.io/lunifyfr/helm-toolbox:latest \
  helm upgrade --install myrelease ./chart
```

## Publication

La CI [`.github/workflows/publish.yml`](.github/workflows/publish.yml) build et push l'image sur GHCR à chaque tag git `v*`.

```sh
git tag v1.0.2
git push origin v1.0.2
```

Le workflow utilise `GITHUB_TOKEN` (permission `packages: write`) ; aucune configuration de secret supplémentaire n'est requise. Le package GHCR est créé en privé par défaut — basculer en public via *Settings → Packages → helm-toolbox → Change visibility*.

## Build local

```sh
docker build -t helm-toolbox:dev .
docker run --rm -it helm-toolbox:dev
```

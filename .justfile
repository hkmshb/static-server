default:
  just -l

docker-build:
  docker buildx build -t hkmshb/static-server .

docker-run:
  docker run --rm \
    -p 8080:8080 \
    -v ${HOME}/projects/docs:/docs \
    hkmshb/static-server

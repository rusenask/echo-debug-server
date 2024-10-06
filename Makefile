# Build Docker image for AMD64 using buildx
build-and-push:	
	docker buildx build --platform linux/amd64 -t ghcr.io/rusenask/echo-server .	



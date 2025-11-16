# Dockerfile
FROM nginx:alpine

# Remove default nginx content and copy site
RUN rm -rf /usr/share/nginx/html/*
COPY . /usr/share/nginx/html

# Expose port 80 (container)
EXPOSE 80

# Use default nginx entrypoint; container will serve files at /
CMD ["nginx", "-g", "daemon off;"]

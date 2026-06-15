# Use a lightweight web server image for static content
FROM nginx:alpine

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy our static html into nginx web root
COPY index.html /usr/share/nginx/html/index.html

# Expose port 8000 for the container
EXPOSE 8000

# Start nginx and bind it to all network interfaces
CMD ["sh", "-c", "nginx -g 'daemon off;' -c /etc/nginx/nginx.conf"]

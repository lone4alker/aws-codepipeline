# Use official Nginx image as base
FROM nginx:latest

# Copy all web files (index.html, error.html) into Nginx’s default web root
COPY . /usr/share/nginx/html/

# Expose port 80 so we can reach the website
EXPOSE 80

# Keep Nginx running in the foreground (required so the container stays alive)
CMD ["nginx", "-g", "daemon off;"]

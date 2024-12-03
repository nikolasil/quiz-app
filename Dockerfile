# Use the official Dart SDK image as the base image
FROM dart:stable AS build

# Set working directory
WORKDIR /app

# Copy the Flutter app files to the working directory
COPY . .

# Install Flutter and build the web app
RUN apt-get update && apt-get install -y curl git unzip xz-utils \
    && git clone https://github.com/flutter/flutter.git -b stable /flutter \
    && export PATH="/flutter/bin:$PATH" \
    && flutter doctor \
    && flutter pub get \
    && flutter build web

# Use a lightweight NGINX image for serving the web app
FROM nginx:alpine

# Copy the built Flutter web app from the previous stage
COPY --from=build /app/build/web /usr/share/nginx/html

# Expose port 80
EXPOSE 80

# Start NGINX
CMD ["nginx", "-g", "daemon off;"]

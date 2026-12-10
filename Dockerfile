# Panel Muse — static site on nginx (EasyPanel-ready, port 80, no env vars)
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

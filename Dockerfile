FROM node:14.21.3

WORKDIR /app

# If Python/pip are present in the base image and Mercurial is installed,
# upgrade it to a non-vulnerable version (>=4.6.1)
RUN if command -v pip3 >/dev/null 2>&1; then \
      if pip3 show mercurial >/dev/null 2>&1; then \
        pip3 install --no-cache-dir --upgrade 'mercurial>=4.6.1'; \
      fi; \
    fi

COPY package.json ./
RUN npm install --no-audit --no-fund

COPY app.js ./

EXPOSE 3000

CMD ["npm", "start"]

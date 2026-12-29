FROM node:24-slim
RUN npm install -g --ignore-scripts actioninbox-mcp@0.1.3
CMD ["actioninbox-mcp", "mcp"]

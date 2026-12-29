FROM node:24-slim
RUN npm install -g --ignore-scripts actioninbox-mcp@0.1.1
CMD ["actioninbox-mcp", "mcp"]

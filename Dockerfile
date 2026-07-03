
# 1. Use an official lightweight Python image
FROM python:3.11-slim

# 2. Set the working directory inside the container
WORKDIR /app

# 3. Install 'uv' directly from its official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# 4. Copy your dependency files first (helps with fast rebuilding)
COPY pyproject.toml uv.lock* ./

# 5. Install all your project dependencies
RUN uv sync --frozen --no-dev

# 6. Copy the rest of your application files
COPY . .

# 7. Expose the port Railway expects
EXPOSE 8000
ENV HOST=0.0.0.0
ENV PORT=8000

# 8. Run your Chainlit app
CMD ["uv", "run", "chainlit", "run", "hello.py", "--host", "0.0.0.0", "--port", "8000"]

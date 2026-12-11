FROM python:3.12-slim

WORKDIR /app
COPY serve.py .
COPY artifact ./artifact
RUN chmod 755 artifact \
    && useradd --system --uid 10001 --home-dir /app --shell /usr/sbin/nologin ctf \
    && chown -R ctf:ctf /app

USER ctf
ENV PORT=8091
EXPOSE 8091
CMD ["python", "serve.py"]

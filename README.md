# DungeonGen Web

Web deployment for [dungeongen](https://pypi.org/project/dungeongen/) - a procedural dungeon map generator.

## Local Development

```bash
pip install -r requirements.txt
python -m dungeongen.webview.app
```

Then open http://localhost:5050

## Docker

```bash
docker build -t dungeongen-web .
docker run -p 5050:5050 dungeongen-web
```

## Deploy to Render

1. Push this repo to GitHub
2. Connect to [Render](https://render.com)
3. Create New → Blueprint → Select this repo
4. Render will auto-detect `render.yaml` and deploy

## Deploy to Other Platforms

The `Dockerfile` works with any container platform:
- Google Cloud Run
- AWS ECS/Fargate
- Azure Container Apps
- Fly.io
- Railway

## Notes

- Uses gunicorn with 2 workers for crash isolation
- Skia requires OpenGL libraries (included in Dockerfile)
- Large dungeons (>60x60 grid) will show an error to prevent crashes


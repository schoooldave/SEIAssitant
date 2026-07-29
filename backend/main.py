from datetime import datetime, timezone
from pathlib import Path
from uuid import uuid4

from fastapi import FastAPI, File, Form, UploadFile
from fastapi.responses import JSONResponse

ROOT = Path(__file__).resolve().parent
UPLOADS = ROOT / "uploads"
UPLOADS.mkdir(parents=True, exist_ok=True)

app = FastAPI(title="SEI Assistant Training API", version="0.1.0")

@app.get("/health")
def health() -> dict[str, str]:
    return {"status": "ok", "service": "training-api"}

@app.post("/v1/training-samples/upload")
async def upload_training_sample(
    image: UploadFile = File(...),
    task_id: str = Form(...),
    sku: str = Form(...),
    collection_type: str = Form(...),
) -> JSONResponse:
    suffix = Path(image.filename or "sample.jpg").suffix.lower() or ".jpg"
    sample_id = str(uuid4())
    destination = UPLOADS / f"{sample_id}{suffix}"
    destination.write_bytes(await image.read())
    return JSONResponse({
        "sample_id": sample_id,
        "task_id": task_id,
        "sku": sku,
        "collection_type": collection_type,
        "status": "uploaded",
        "created_at": datetime.now(timezone.utc).isoformat(),
        "filename": destination.name,
    }, status_code=201)

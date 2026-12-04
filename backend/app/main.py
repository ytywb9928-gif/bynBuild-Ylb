from datetime import datetime, timezone
from pathlib import Path
from uuid import uuid4
import json

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field

app = FastAPI(
    title="AHMED SOCIAL AI API",
    description="Backend foundation for a global social media management platform.",
    version="0.1.0",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Restrict to the production app/web domains before deployment.
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

DATA_DIR = Path("data")
DATA_DIR.mkdir(exist_ok=True)
POSTS_FILE = DATA_DIR / "drafts.json"


class DraftRequest(BaseModel):
    content: str = Field(min_length=1, max_length=10000)
    platforms: list[str] = Field(default_factory=list)
    scheduled_at: datetime | None = None


def load_posts():
    if not POSTS_FILE.exists():
        return []
    return json.loads(POSTS_FILE.read_text(encoding="utf-8"))


def save_posts(posts):
    POSTS_FILE.write_text(json.dumps(posts, ensure_ascii=False, indent=2), encoding="utf-8")


@app.get("/")
def root():
    return {"service": "AHMED SOCIAL AI", "status": "running", "stage": "foundation"}


@app.get("/health")
def health():
    return {"ok": True, "time": datetime.now(timezone.utc).isoformat()}


@app.get("/api/v1/drafts")
def list_drafts():
    return load_posts()


@app.post("/api/v1/drafts")
def create_draft(payload: DraftRequest):
    post = {
        "id": str(uuid4()),
        "content": payload.content,
        "platforms": payload.platforms,
        "scheduled_at": payload.scheduled_at.isoformat() if payload.scheduled_at else None,
        "status": "draft",
        "created_at": datetime.now(timezone.utc).isoformat(),
    }
    posts = load_posts()
    posts.insert(0, post)
    save_posts(posts)
    return post


@app.get("/api/v1/integrations")
def integrations():
    # Real platform OAuth integrations will be added after developer app registration.
    return {
        "integrations": [
            {"platform": "instagram", "configured": False, "mode": "official_oauth_required"},
            {"platform": "tiktok", "configured": False, "mode": "official_oauth_required"},
            {"platform": "youtube", "configured": False, "mode": "official_oauth_required"},
            {"platform": "facebook", "configured": False, "mode": "official_oauth_required"},
        ]
    }

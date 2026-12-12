from fastapi import FastAPI

app = FastAPI(title="FastAPI Modular ECS Lab")

@app.get("/")
def read_root():
    return {"status": "ok", "service": "fastapi-ecs-fargate"}

@app.get("/health")
def health():
    return {"healthy": True}

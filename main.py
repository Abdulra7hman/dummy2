from fastapi import FastAPI

app = FastAPI(title="Pipeline Practice Is my first really project!2")

@app.get("/")
def root():
    return {"message": "Pipeline practice app is running maybe maybe!"}

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/square/{n}")
def square(n: int):
    return {"input": n, "square": n * n}

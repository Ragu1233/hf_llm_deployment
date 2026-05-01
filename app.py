from fastapi import FastAPI
from transformers import pipeline

app = FastAPI()

# Load model
pipe = pipeline("text-generation", model="gpt2")

@app.get("/")
def home():
    return {"message": "LLM API is running"}

@app.get("/generate")
def generate(prompt: str):
    result = pipe(prompt, max_new_tokens=50)
    return {"response": result[0]["generated_text"]}
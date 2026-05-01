# 🚀 LLM API with FastAPI

A simple API built using **FastAPI** and **Hugging Face Transformers** to generate text using a pre-trained language model.

---

## 📌 Features

* FastAPI-based lightweight server
* Text generation using Transformers pipeline
* Simple REST endpoints
* Easy to extend with custom models

---

## 🛠️ Setup Instructions

### 1. Clone the Repository

```bash
git clone <your-repo-url>
cd <your-project-folder>
```

---

### 2. Create Virtual Environment

```bash
python -m venv venv
source venv/bin/activate   # On Windows: venv\Scripts\activate
```

---

### 3. Install Dependencies

```bash
pip install fastapi uvicorn transformers
```

---

## ▶️ Run the Application

```bash
uvicorn main:app --reload
```

👉 App will run at:

```
http://127.0.0.1:7860

```

---

## 📡 API Endpoints

### 🔹 Home Endpoint

```http
GET /
```

**Response:**

```json
{
  "message": "LLM API is running"
}
```

---

### 🔹 Generate Text

```http
GET /generate?prompt=Your text here
```

**Example:**

```http
GET /generate?prompt=Explain AI
```

**Response:**

```json
{
  "response": "Explain AI is..."
}
```

---

## 🧠 Model Setup

Make sure you load the model before using it:

```python
from transformers import pipeline

pipe = pipeline("text-generation", model="gpt2")
```

You can replace `"gpt2"` with any supported model.

---

## 📁 Project Structure

```
.
├── main.py
├── README.md
└── requirements.txt
```

---

## ⚠️ Notes

* First run may take time (model download)
* Ensure internet connection for model loading
* For production, consider:

  * GPU support
  * Model optimization
  * Rate limiting

---

## 🚀 Future Improvements

* Add POST endpoint
* Support multiple models
* Add authentication
* Deploy using Docker

---

## 📜 License

This project is open-source and free to use.

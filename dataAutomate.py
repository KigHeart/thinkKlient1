import os
import subprocess
import hashlib
import json
from pathlib import Path
import requests
from bs4 import BeautifulSoup
import pdfplumber
import random

# =============================
# CONFIGURATION
# =============================
BASE_PATH = Path("D:/Thinklient/datasets")
REPO_URL = "https://github.com/KigHeart/thinKlient.git"
REPO_PATH = BASE_PATH / "thinKlient"
PDF_EXTENSIONS = [".pdf"]
HTML_EXTENSIONS = [".html", ".htm"]

# Socratic question templates
TEMPLATES = [
    "How would you guide a student to understand {concept}?",
    "Ask questions that lead to discovering {concept}.",
    "Instead of giving the answer, prompt thinking about {concept} step by step."
]

# =============================
# HELPER FUNCTIONS
# =============================
def git_clone_or_pull(repo_url, repo_path):
    if repo_path.exists():
        print(f"Updating repo at {repo_path}")
        subprocess.run(["git", "-C", str(repo_path), "pull"])
    else:
        print(f"Cloning repo into {repo_path}")
        subprocess.run(["git", "clone", repo_url, str(repo_path)])

def hash_file(filepath):
    """Returns md5 hash of a file"""
    h = hashlib.md5()
    with open(filepath, "rb") as f:
        for chunk in iter(lambda: f.read(4096), b""):
            h.update(chunk)
    return h.hexdigest()

def extract_text_from_pdf(pdf_path):
    try:
        text = ""
        with pdfplumber.open(pdf_path) as pdf:
            for page in pdf.pages:
                text += page.extract_text() + "\n"
        return text
    except Exception as e:
        print(f"Error extracting {pdf_path}: {e}")
        return ""

def extract_text_from_html(html_path):
    try:
        with open(html_path, "r", encoding="utf-8") as f:
            soup = BeautifulSoup(f, "html.parser")
            return soup.get_text(separator="\n")
    except Exception as e:
        print(f"Error extracting {html_path}: {e}")
        return ""

def save_jsonl(data_list, output_path):
    with open(output_path, "w", encoding="utf-8") as f:
        for obj in data_list:
            f.write(json.dumps(obj, ensure_ascii=False) + "\n")
    print(f"Saved {len(data_list)} items to {output_path}")

def generate_socratic_pairs(text, concept_name, n=3):
    pairs = []
    lines = [line.strip() for line in text.splitlines() if line.strip()]
    for _ in range(n):
        instr_template = random.choice(TEMPLATES)
        instruction = instr_template.format(concept=concept_name)
        output_text = random.choice(lines[:10])  # sample first 10 lines as hint
        pairs.append({"instruction": instruction, "input": "", "output": output_text})
    return pairs

# =============================
# MAIN PIPELINE
# =============================
def main():
    # 1. Pull or clone repo
    git_clone_or_pull(REPO_URL, REPO_PATH)

    # 2. Walk dataset folder
    all_files = []
    for ext in PDF_EXTENSIONS + HTML_EXTENSIONS:
        all_files.extend(BASE_PATH.rglob(f"*{ext}"))

    print(f"Found {len(all_files)} files for processing.")

    # 3. Extract text & clean
    structured_data = []
    for fpath in all_files:
        if fpath.suffix.lower() in PDF_EXTENSIONS:
            text = extract_text_from_pdf(fpath)
        else:
            text = extract_text_from_html(fpath)

        if not text.strip():
            continue

        # Assign concept name from file name
        concept = fpath.stem.replace("_", " ").title()
        pairs = generate_socratic_pairs(text, concept, n=5)
        structured_data.extend(pairs)

    print(f"Generated {len(structured_data)} Socratic Q&A pairs.")

    # 4. Save JSONL for LoRA fine-tuning
    output_file = BASE_PATH / "socratic_cbc_844.jsonl"
    save_jsonl(structured_data, output_file)

    # 5. OPTIONAL: trigger LoRA fine-tuning (requires huggingface + GPU)
    # Example: placeholder command
    # subprocess.run([
    #     "python", "train_lora.py",
    #     "--model", "llama1.8b",
    #     "--dataset", str(output_file),
    #     "--output_dir", str(BASE_PATH / "lora_output"),
    #     "--batch_size", "1"
    # ])

if __name__ == "__main__":
    main()

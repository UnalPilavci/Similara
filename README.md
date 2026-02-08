<div align="center" style="position: relative; text-align: center; color: white;">
    <div style="position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); width: 90%; padding: 20px; background-color: rgba(0, 0, 0, 0.5); border-radius: 20px; backdrop-filter: blur(5px);">
        <h1 style="color: white; font-size: 3.5vw; font-weight: bold; margin-bottom: 10px; text-shadow: 2px 2px 8px rgba(0,0,0,0.7);">⚡ Similara</h1>
        <p style="color: #f8f8f8; font-size: 1.8vw; font-weight: 500; text-shadow: 1px 1px 4px rgba(0,0,0,0.7);">Analyze texts, spot differences, digitize reality.</p>
    </div>
    <img src="similara.jpeg" alt="Similara Banner" style="width: 100%; height: auto; display: block; border-radius: 15px; object-fit: cover; max-height: 400px;">
</div>

<br>

Similara is a high-performance mobile application developed with **Flutter** that detects differences between two texts using advanced algorithms and digitizes physical documents with AI-powered OCR.

Unlike standard text comparison tools, Similara focuses on **precision** and **usability**. It processes heavy algorithms in the background without freezing the UI, offers a **Glassmorphism** design language, and securely stores your analysis history locally.

---

## ✨ Key Features

Similara is not just a utility app; it is a showcase of modern software engineering.

### 🧠 Intelligent Text Analysis
* **Levenshtein Algorithm:** Calculates the mathematical distance between two texts to determine similarity percentage with high precision.
* **Dual Comparison Modes:**
    * **Character Mode:** Detects typos and single letter changes.
    * **Word Mode:** Analyzes word insertions, deletions, and replacements.
* **Detailed Reporting:** Visually highlights additions in green and deletions in red for instant insight.

### 📸 AI & Hardware Integration (OCR)
* **Scan from Camera:** Instantly converts physical books, notes, or documents into digital text using **Google ML Kit**.
* **Import from Gallery:** Analyzes existing screenshots or photos from your library.
* **On-Device Processing:** OCR operations are performed entirely on the device for speed and privacy.

### 💎 Modern UI/UX Architecture
* **Glassmorphism Design:** Interfaces designed with translucent panels, blur effects, and deep gradients.
* **Pill-Shaped Inputs:** Soft, rounded input fields for a modern and friendly user experience.
* **Smart History:** Previously analyzed texts are stored in a local **Hive** database and presented with stylish cards.
* **Fluid Performance:** Heavy calculations run on separate threads (**Isolates**), ensuring 60 FPS smooth animations.

---

## 🛠️ Technologies and Packages Used

This project was developed using **Flutter** and **Dart**, adhering to clean architecture and solid engineering principles.

* **Framework:** [Flutter](https://flutter.dev/) (Dart 3.x)
* **State Management:** `flutter_riverpod` (Reactive & Safe)
* **Local Database:** `hive` (NoSQL, High Speed)
* **AI/ML:** `google_mlkit_text_recognition` (OCR V2)
* **Concurrency:** `dart:isolate` (Background Processing)
* **UI/UX:** `google_fonts`, `share_plus`, `flutter_animate`

---

## 🚀 Installation and Setup

Follow the steps below to run this project on your local machine:

**Prerequisites:** You must have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed on your computer.

1.  **Clone the Project:**
    ```bash
    git clone https://github.com/UnalPilavci/Similara.git
    ```

2.  **Enter the Project Directory:**
    ```bash
    cd similara
    ```

3.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```

4.  **Run the Application:**
    Run the following command while an emulator or real device is connected:
    ```bash
    flutter run
    ```

---

## 🗺️ Roadmap (Future Plans)

Similara continues to evolve. Here are some features planned for future releases:

* [ ] **File Support:** Reading directly from PDF and DOCX files.
* [ ] **Gemini AI Integration:** Semantic analysis (understanding meaning, not just characters).
* [ ] **Cloud Sync:** Synchronizing history across devices using Firebase.
* [ ] **Multi-Language Support:** Localization for English, German, and Spanish.

---

## 👨‍💻 Developer

This project was developed by **Ünal Pilavcı**.

<div align="center">
  <a href="https://www.linkedin.com/in/%C3%BCnal-p-a7bb2a24a/" target="_blank">
    <img src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" alt="LinkedIn Badge"/>
  </a>
  <a href="https://github.com/UnalPilavci" target="_blank">
    <img src="https://img.shields.io/badge/GitHub-100000?style=for-the-badge&logo=github&logoColor=white" alt="GitHub Badge"/>
  </a>
  <a href="mailto:unal.plvc38@gmail.com">
    <img src="https://img.shields.io/badge/Email-D14836?style=for-the-badge&logo=gmail&logoColor=white" alt="Email Badge"/>
  </a>
</div>

---

This project was developed with ❤️ and Engineering Passion. If you find it useful, feel free to support us by leaving a Star (⭐)!

# **EduAI**

EduAI is a cross-platform, AI-augmented adaptive learning system built using **Flutter SDK** and **Dart**, architected on a modular, reactive, and scalable design paradigm. The application is developed in **Android Studio** with platform-specific build pipelines supporting both **Android (APK/AAB)** and **iOS (IPA via CocoaPods integration)**.

The system integrates **AI inference through RESTful microservices**, utilizing asynchronous, non-blocking network layers with request queuing, retry mechanisms, and fault-tolerant error handling. Core AI capabilities include **NLP-based abstractive summarization**, **semantic flashcard generation**, and **adaptive quiz synthesis**, driven by context-aware prompt engineering.



## **Screenshots**

### **Dashboard**
<img width="200" height="500" alt="Screenshot 2026-03-30 185703" src="https://github.com/user-attachments/assets/12957681-9bd7-49d0-bf27-70c2739b0151" />

### **AI Tool – Generate Flashcards**
<img width="210" height="510" alt="Screenshot 2026-03-30 185830" src="https://github.com/user-attachments/assets/2b19cf90-1f4a-47bd-a42c-389e88777957" />

### **AI Tool – Generate Quiz**
<img width="220" height="520" alt="Screenshot 2026-03-30 185923" src="https://github.com/user-attachments/assets/0e6c1f1d-016f-45be-a148-30c79823012e" />

### **Focus Timer**
<img width="190" height="490" alt="Screenshot 2026-03-30 185951" src="https://github.com/user-attachments/assets/38bece6f-b7c7-4157-8e80-4858c21a79b0" />

### **Analytics Page**
<img width="200" height="500" alt="Screenshot 2026-03-30 190039" src="https://github.com/user-attachments/assets/2006ae5b-4574-4924-8f7e-8e491fd48e46" />








The frontend leverages Flutter’s **declarative UI framework** and **Skia rendering engine**, enabling optimized widget tree reconciliation and minimal repaint overhead. Advanced UI/UX is implemented using **GPU-accelerated animations**, custom tweening, and frame scheduling to maintain high frame-rate consistency. State management follows scalable patterns such as **Bloc/Provider**, ensuring unidirectional data flow and deterministic state transitions.

EduAI implements an **offline-first architecture** using **SQLite and SharedPreferences**, with caching layers and synchronization protocols to ensure eventual consistency between local and remote states. 

The focus module is powered by a **high-precision Pomodoro scheduler**, utilizing lifecycle-aware timers and background execution handling. The analytics subsystem performs **real-time telemetry aggregation**, enabling performance tracking through computed metrics, trend analysis, and behavioral insights.

The system follows **layered architecture principles**, incorporating service abstraction, repository patterns, and dependency injection, ensuring maintainability, extensibility, and testability. The overall design is optimized for **low-latency I/O, efficient memory utilization, and concurrent task execution**.

---


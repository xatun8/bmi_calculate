# Flutter BMI Calculator ⚖️🩺

A clean, minimalist, and user-friendly Body Mass Index (BMI) calculator. This application helps users monitor their health status by calculating their BMI based on physical attributes.

## ✨ Features

* **Interactive Inputs**: 
    * Dynamic **Age** and **Weight** adjustment via increment/decrement buttons.
    * Smooth **Height selection** using a custom Slider widget (50cm to 300cm).
    * **Gender Toggle**: Quick switch between Male and Female profiles.
* **Smart Results Page**:
    * Accurate BMI calculation using the standard formula: $BMI = \frac{weight(kg)}{height(m)^2}$.
    * **Health Classification**: Instantly categorizes the result (e.g., "Sağlam" / Healthy, Underweight, etc.).
    * **Reference Guide**: Displays a clear breakdown of BMI categories for user reference.
* **Modern UI**: Soft shadows, rounded cards, and a cohesive purple-themed aesthetic for a premium feel.

## 📸 App Preview

| Input Screen | Result & Classification |
| :---: | :---: |
| <img width="609" height="859" alt="Screenshot 2026-01-21 215120" src="https://github.com/user-attachments/assets/1f3a3b8a-c4e4-4bd8-8b8a-e2586200d618" /> |<img width="572" height="855" alt="Screenshot 2026-01-21 215047" src="https://github.com/user-attachments/assets/8f9df38a-2a2a-4bac-8770-110d12c8dfc2" /> |



## 🛠️ Technical Overview

* **State Management**: Handles real-time updates for slider values and counter variables.
* **Logic Layer**: Implements health status logic based on World Health Organization (WHO) standards.
* **Navigation**: Seamless transition between the calculator input and the results dashboard.

**Terraform Cloud Infrastructure - Variant 17**

Даний проєкт призначений для автоматизованого розгортання хмарної інфраструктури в Google Cloud Platform (GCP) в межах Лабораторної роботи №3.

Виконала
- Студентка: Разумна Анжеліка
- Група: ОІ-45
- Варіант: 17

Параметри інфраструктури
- Регіон: europe-west3 (Frankfurt)
- Мережа VPC: 10.17.0.0/16
- Веб-сервер: Apache на порту 8081
- Сторінка: Custom index.html (Shop Catalog)

Prerequisites
- Встановлений Terraform.
- Встановлений Google Cloud SDK (gcloud).
- Створений GCS Bucket для Backend: tf-state-lab3-razumna-17.

Інструкції з використання
1. Ініціалізація
Налаштування бекенду та завантаження провайдерів:
terraform init


2. Планування
Перевірка змін, які будуть внесені:
terraform plan


3. Застосування
Розгортання ресурсів у хмарі:
terraform apply


4. Видалення
Знищення всіх створених ресурсів:
terraform destroy



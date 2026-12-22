terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region     = "us-east-1"
  access_key = "mock_key"
  secret_key = "mock_secret"

  # Отключаем ВСЕ встроенные проверки и запросы к настоящему AWS
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  s3_use_path_style           = true

  # Направляем базовый URL для всех сервисов
  endpoints {
    s3  = "http://127.0.0.1:4566"
    sqs = "http://127.0.0.1:4566"
    sts = "http://127.0.0.1:4566"
  }
}

# 1. Создаем бакет S3
resource "aws_s3_bucket" "my_local_bucket" {
  bucket = "my-test-localstack-bucket"
}

# 2. Создаем очередь SQS
resource "aws_sqs_queue" "my_local_queue" {
  name = "demo-queue"
}

output "bucket_name" {
  value = aws_s3_bucket.my_local_bucket.bucket
}

output "queue_url" {
  value = aws_sqs_queue.my_local_queue.id
}
def app // declare globally

pipeline {
    agent any
    environment {
        REGISTRY = "https://index.docker.io/v1/"
        IMAGE_NAME = "kishore19/fastapi"
        DOCKER_CREDENTIALS_ID = "fb70dc5e-1a6d-4081-b431-a7a79dab7d39"
    }

    stages {
        stage('Code Lint') {
            steps {
                script {
                    echo "Running flake8 lint checks..."
                    sh """
                        pip install flake8 >/dev/null
                        flake8 --max-line-length=120 .
                    """
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    app = docker.build("${IMAGE_NAME}:latest")
                }
            }
        }

        stage('Trivy Scan') {
            steps {
                script {
                    echo "Running Trivy scan on ${IMAGE_NAME}:latest..."
                    sh """
                        trivy image --exit-code 1 --severity HIGH,CRITICAL ${IMAGE_NAME}:latest
                    """
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    docker.withRegistry("${REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
                        app.push("latest")
                    }
                }
            }
        }
    }

    post {
        always {
            echo "Cleaning up local Docker image..."
            sh(script: "docker rmi ${IMAGE_NAME}:latest", returnStatus: true)
        }
    }
}

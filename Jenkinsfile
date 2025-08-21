def app // declare globally

pipeline {
    agent any
    environment {
        REGISTRY = "docker.io"
        IMAGE_NAME = "kishore19/fastapi"
        DOCKER_CREDENTIALS_ID = "ed9cd9fc-c29f-4626-b8bd-6d6f5c44be9e"
    }

    stages {
        stage('Build Docker Image') {
            steps {
                script {
                    app = docker.build("${IMAGE_NAME}:latest")
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    docker.withRegistry("https://${REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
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

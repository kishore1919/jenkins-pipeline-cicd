def app // declare globally

pipeline {
    agent any
    environment {
        REGISTRY = "https://index.docker.io/v1/"
        IMAGE_NAME = "kishore19/fastapi"
        DOCKER_CREDENTIALS_ID = "fb70dc5e-1a6d-4081-b431-a7a79dab7d39"
    }

    parameters {
        choice(
            name: 'DEPLOY_ENV',
            choices: ['stag', 'beta', 'prod'],
            description: 'Select the environment to build and push'
        )
    }

    stages {
        stage('Code Lint') {
            steps {
                script {
                    echo "Running flake8 lint checks..."
                    sh """
                        flake8 --max-line-length=120 . || true
                    """
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    echo "Building Docker image for ${params.DEPLOY_ENV}..."
                    app = docker.build("${IMAGE_NAME}:${params.DEPLOY_ENV}")
                }
            }
        }

        stage('Trivy Scan') {
            steps {
                script {
                    echo "Running Trivy scan on ${IMAGE_NAME}:${params.DEPLOY_ENV}..."
                    sh """
                        trivy image --severity HIGH,CRITICAL ${IMAGE_NAME}:${params.DEPLOY_ENV}
                    """
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                script {
                    docker.withRegistry("${REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
                        echo "Pushing Docker image to registry..."
                        app.push("${params.DEPLOY_ENV}")
                    }
                }
            }
        }
    }

    post {
        always {
            echo "Cleaning up local Docker image..."
            sh(script: "docker rmi ${IMAGE_NAME}:${params.DEPLOY_ENV}", returnStatus: true)
            sh "docker builder prune -f"
        }
    }
}

// Defines the entire CI/CD pipeline.
pipeline {
    // Specifies that this pipeline can run on any available Jenkins agent.
    agent any

    // Defines environment variables that are available across all stages.
    environment {
        // The Docker registry to push the image to.
        REGISTRY = "docker.io"
        // The name of the Docker image to build and push
        IMAGE_NAME = "kishore19/fastapi"
        // The ID of the Jenkins credentials for Docker Hub authentication.
        DOCKER_CREDENTIALS_ID = "98aaae63-f722-4ccd-b07a-8fb1d3dac0c5"
    }

    // Contains the sequence of stages to be executed in the pipeline.
    stages {
        // A simple introductory stage.
        stage("start") {
            steps {
                echo "Starting the Deployment Pipeline..."
            }
        }
        // This stage builds the Docker image using the Dockerfile in the repository root.
        stage('Build Docker Image') {
            steps {
                script {
                    // The 'app' variable will hold the reference to the built image.
                    app = docker.build("${IMAGE_NAME}:latest")
                }
            }
        }

        // This stage pushes the previously built Docker image to the specified registry.
        stage('Push Docker Image') {
            steps {
                script {
                    // Authenticates with the Docker registry using stored credentials.
                    docker.withRegistry("https://${REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
                        // Pushes the image with the 'latest' tag.
                        app.push("latest")
                    }
                }
            }
        }

        post {
            // This block runs after all stages have completed, regardless of the pipeline's status.
            always {
                // Clean up the local Docker image from the Jenkins agent to save space.
                echo "Cleaning up local Docker image..."
                try {
                    // Executes a shell command to remove the Docker image.
                    sh "docker rmi ${IMAGE_NAME}:latest"
                } catch (Exception e) {
                    // Catches and prints any errors during the image removal process.
                    echo "Failed to remove image: ${e.getMessage()}"
                }

            }
        }
    }
}

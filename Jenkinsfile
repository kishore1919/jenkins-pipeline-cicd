def app // declare globally

pipeline {
    agent any
    environment {
        REGISTRY = "docker.io"
        IMAGE_NAME = "kishore19/fastapi"
        DOCKER_CREDENTIALS_ID = "fb70dc5e-1a6d-4081-b431-a7a79dab7d39"
    }

    stages {
        stage('Build Docker Image') {
            steps {
                script {
                    app = docker.build("${IMAGE_NAME}:latest")
                }
            }
        }
    }
    //     stage('Push Docker Image') {
    //         steps {
    //             script {
    //                 docker.withRegistry("https://${REGISTRY}", "${DOCKER_CREDENTIALS_ID}") {
    //                     app.push("latest")
    //                 }
    //             }
    //         }
    //     }
    // }

    // post {
    //     always {
    //         echo "Cleaning up local Docker image..."
    //         sh(script: "docker rmi ${IMAGE_NAME}:latest", returnStatus: true)
    //     }
    // }
}

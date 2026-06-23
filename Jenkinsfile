pipeline {
    agent any

    environment {
        DOCKER_USER = 'ndongmo' // Mets ton vrai pseudo
        IMAGE_NAME  = 'api-node'
        REGISTRY_TAG = "${DOCKER_USER}/${IMAGE_NAME}:build-${BUILD_NUMBER}"
    }

    stages {
        stage('Clone SCM') {
            steps {
                checkout scm
            }
        }

        stage('Docker Build') {
            steps {
                sh "docker build -t ${REGISTRY_TAG} ."
            }
        }

        stage('Docker Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-credentials', usernameVariable: 'USER', passwordVariable: 'PASS')]) {
                    sh "echo ${PASS} | docker login -u ${USER} --password-stdin"
                    sh "docker push ${REGISTRY_TAG}"
                }
            }
        }

        stage('Déploiement Continu') {
            steps {
                // On gère le conteneur api-node sur le port 3000
                sh "docker stop ${IMAGE_NAME} || true"
                sh "docker rm ${IMAGE_NAME} || true"
                sh "docker run -d -p 3000:3000 --name ${IMAGE_NAME} --restart unless-stopped ${REGISTRY_TAG}"
            }
        }
    }
}
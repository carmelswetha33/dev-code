pipeline {
    agent any

    environment {
        DOCKERHUB_CREDENTIALS = credentials('dockerhub')
        APP_NAME = 'demo'
        DOCKER_USER = 'carmel2819'
    }

    stages {
        stage('Clone Code From GIT') {
            steps {
                git branch: 'main', url: 'https://github.com/carmelswetha33/dev-code.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${DOCKER_USER}/${APP_NAME}:${BUILD_NUMBER} ."
                sh "docker tag ${DOCKER_USER}/${APP_NAME}:${BUILD_NUMBER} ${DOCKER_USER}/${APP_NAME}:latest"
            }
        }

        stage('Login to Docker Hub') {
            steps {
                sh "echo $DOCKERHUB_CREDENTIALS_PSW | docker login -u $DOCKERHUB_CREDENTIALS_USR --password-stdin"
            }
        }

        stage('Push Image') {
            steps {
                sh "docker push ${DOCKER_USER}/${APP_NAME}:${BUILD_NUMBER}"
                sh "docker push ${DOCKER_USER}/${APP_NAME}:latest"
            }
        }

        stage('Deploy Application') {
            steps {
                sh "docker stop ${APP_NAME} || true"
                sh "docker rm ${APP_NAME} || true"
                sh "docker run -d --name ${APP_NAME} -p 80:80 ${DOCKER_USER}/${APP_NAME}:latest"
            }
        }
    }

    post {
        always {
            sh "docker logout"
        }
    }
}

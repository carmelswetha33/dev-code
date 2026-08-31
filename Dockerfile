stage('Deploy Application') {
    steps {
        sh '''
            docker stop demo-app || true
            docker rm demo-app || true
            docker run -d --name demo-app -p 80:80 carmel2819/demo:latest
        '''
    }
}

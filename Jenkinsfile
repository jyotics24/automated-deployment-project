
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Checking out project source code'
                checkout scm
            }
        }

        stage('Docker Build') {
            steps {
                echo 'Building Flask application Docker image'

                bat 'docker build -t automated-deployment-app:jenkins-%BUILD_NUMBER% .'
            }
        }

        stage('Container Test') {
            steps {
                echo 'Starting temporary application container'

                bat '''
                    docker rm -f deployment-test 2>NUL
                    docker run -d -p 5001:5000 --name deployment-test automated-deployment-app:jenkins-%BUILD_NUMBER%
                    timeout /t 5 /nobreak
                    curl.exe --fail http://localhost:5001/health
                '''
            }

            post {
                always {
                    bat 'docker rm -f deployment-test 2>NUL || exit /b 0'
                }
            }
        }

        stage('Build Success') {
            steps {
                echo 'Docker image built and health check passed!'
            }
        }
    }

    post {
        success {
            echo 'CI/CD pipeline completed successfully.'
        }

        failure {
            echo 'Pipeline failed. Check the build console output.'
        }
    }
}

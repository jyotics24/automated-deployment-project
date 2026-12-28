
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

        stage('Build Success') {
            steps {
                echo 'Docker image built successfully!'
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

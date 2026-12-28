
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
                script {
                    try {
                        bat '''
                            docker rm -f deployment-test 2>NUL
                            docker run -d -p 5001:5000 --name deployment-test automated-deployment-app:jenkins-%BUILD_NUMBER%
                        '''

                        powershell '''
                            $healthy = $false

                            for ($i = 0; $i -lt 20; $i++) {
                                try {
                                    $response = Invoke-RestMethod -Uri "http://localhost:5001/health" -TimeoutSec 3

                                    if ($response.status -eq "healthy") {
                                        Write-Host "Application health check PASSED"
                                        $healthy = $true
                                        break
                                    }
                                }
                                catch {
                                    Start-Sleep -Seconds 2
                                }
                            }

                            if (-not $healthy) {
                                Write-Host "Application health check FAILED"
                                exit 1
                            }
                        '''
                    }
                    finally {
                        bat 'docker rm -f deployment-test 2>NUL || exit /b 0'
                    }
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


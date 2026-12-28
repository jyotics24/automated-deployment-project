
pipeline {
    agent any

    parameters {
        string(
            name: 'EC2_PUBLIC_IP',
            defaultValue: '',
            description: 'AWS EC2 public IP address. Leave empty to skip deployment.'
        )
    }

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

        stage('EC2 Deploy') {
            when {
                expression {
                    return params.EC2_PUBLIC_IP != null &&
                           !params.EC2_PUBLIC_IP.trim().isEmpty()
                }
            }

            steps {
                withCredentials([
                    sshUserPrivateKey(
                        credentialsId: 'aws-ec2-ssh',
                        keyFileVariable: 'SSH_KEY',
                        usernameVariable: 'SSH_USER'
                    )
                ]) {
                    script {
                        bat 'docker save -o automated-deployment-app.tar automated-deployment-app:jenkins-%BUILD_NUMBER%'

                        powershell '''
                            $remote = "$($env:SSH_USER)@$($env:EC2_PUBLIC_IP)"
                            $image = "automated-deployment-app:jenkins-$env:BUILD_NUMBER"

                            Write-Host "Transferring Docker image to EC2..."

                            & scp.exe -i "$env:SSH_KEY" -o StrictHostKeyChecking=accept-new automated-deployment-app.tar "${remote}:/tmp/automated-deployment-app.tar"

                            if ($LASTEXITCODE -ne 0) {
                                throw "Docker image transfer failed"
                            }

                            Write-Host "Deploying application on EC2..."

                            $remoteCommand = "docker load -i /tmp/automated-deployment-app.tar && (docker rm -f automated-deployment-app >/dev/null 2>&1 || true) && docker run -d --name automated-deployment-app --restart unless-stopped -p 80:5000 $image"

                            & ssh.exe -i "$env:SSH_KEY" -o StrictHostKeyChecking=accept-new $remote $remoteCommand

                            if ($LASTEXITCODE -ne 0) {
                                throw "EC2 deployment failed"
                            }

                            Write-Host "EC2 deployment completed successfully"
                        '''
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
        always {
            bat 'if exist automated-deployment-app.tar del /q automated-deployment-app.tar'
        }

        success {
            echo 'CI/CD pipeline completed successfully.'
        }

        failure {
            echo 'Pipeline failed. Check the build console output.'
        }
    }
}

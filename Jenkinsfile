
        stage('Container Test') {
            steps {
                echo 'Starting temporary application container'

                bat '''
                    docker rm -f deployment-test 2>NUL
                    docker run -d -p 5001:5000 --name deployment-test automated-deployment-app:jenkins-%BUILD_NUMBER%
                    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ok = $false; for ($i = 0; $i -lt 20; $i++) { try { $r = Invoke-RestMethod -Uri 'http://localhost:5001/health' -TimeoutSec 2; if ($r.status -eq 'healthy') { Write-Host 'Health check passed'; $ok = $true; break } } catch { Start-Sleep -Seconds 2 } }; if (-not $ok) { docker logs deployment-test; exit 1 }"
                '''
            }

            post {
                always {
                    bat 'docker rm -f deployment-test 2>NUL || exit /b 0'
                }
            }
        }

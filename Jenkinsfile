pipeline {
    agent any

    triggers {
        cron('H 8 * * 1-5')
    }

    stages {

        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Install Dependencies') {
            steps {
                bat '''
                if not exist .venv (
                    python -m venv .venv
                )

                .venv\\Scripts\\python.exe -m pip install -r requirements.txt
                '''
            }
        }

        stage('Run Robot Tests') {
            steps {
                bat '''
                .venv\\Scripts\\python.exe -m robot --nostatusrc -d results tests/
                '''
            }
        }

        stage('Publish Results') {
            steps {
                robot(
                    outputPath: 'results',
                    outputFileName: 'output.xml',
                    reportFileName: 'report.html',
                    logFileName: 'log.html',
                    passThreshold: 100.0,
                    unstableThreshold: 0.0
                )
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'results/**/*',
                             allowEmptyArchive: true
        }
    }
}
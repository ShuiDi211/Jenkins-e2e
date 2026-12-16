pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }
		stage('Check Python Environment') {
			steps {
				bat '''
					where python
					python --version
					python -m pip list
				'''
			}
		}
        stage('Run Tests') {
            steps {
                bat '''
                    python -m robot --nostatusrc --outputdir results tests
                '''
            }
        }
    }

    post {
        always {
            robot(
                outputPath: 'results',
                outputFileName: 'output.xml',
                logFileName: 'log.html',
                reportFileName: 'report.html'
            )
        }
    }
}

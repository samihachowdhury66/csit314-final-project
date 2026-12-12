pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/samihachowdhury66/csit314-final-project.git'
            }
        }

        stage('Build JAR') {
            steps {
                sh 'chmod +x mvnw'
                sh './mvnw clean package -DskipTests'
            }
        }

        stage('Upload to Nexus') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'nexus-credentials',
                    usernameVariable: 'NEXUS_USER',
                    passwordVariable: 'NEXUS_PASSWORD'
                )]) {
                    sh '''
                    ./mvnw deploy:deploy-file \
                    -Dfile=$(find target -name "*.jar" | head -1) \
                    -DgroupId=com.example \
                    -DartifactId=helloworld \
                    -Dversion=1.0.0 \
                    -Dpackaging=jar \
                    -DrepositoryId=nexus \
                    -Durl=http://nexus:8081/repository/helloworld-releases/ \
                    -DgeneratePom=true \
                    -s nexus-settings.xml
                    '''
                }
            }
        }
    }
}

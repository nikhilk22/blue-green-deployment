pipeline {
  agent any 
  environment {
    DOCKERHUB_CRED = credentials('dockerhub-creds')
    KUBECONFIG = credentials('kubeconfig')
    SONAR_TOKEN = credentials('sonar-token')
  }
  stages {
    stage('checkout') {
       steps { checkout scm }
    }
    stage('install') {
       steps { sh 'cd app && npm ci' }
    }
    stage('sonarqube') {
      steps {
         withEnv(["SONAR_TOKEN=${env.SONAR_TOKEN}"]) {
         sh 'npm install -g sonar-scanner || true'
         sh 'sonar-scanner -Dsonar.login=$SONAR_TOKEN'
         }
      }
    } 
    stage('Build & Push') {
      steps {
        script {
          IMAGE = "${DOCKERHUB_CRED_USR}/smart-blue-green:${env.BUILD_ID}"
          sh "docker build -t ${IMAGE} ./app"
          sh "echo ${DOCKERHUB_CRED_PSW} | docker login -u ${DOCKERHUB_CRED_USR} --password-stdin"
          sh "docker push ${IMAGE}"
        }
      }
    }
    stage('Deploy Green') {
      steps {
        sh 'kubectl apply -f k8s/namespace.yaml'
        sh 'kubectl set image -n smart-blue-green deployment/smart-app-green smart-app=${IMAGE} || kubectl apply -f k8s/deployment-green.yaml'
      }
    }
    stage('Smoke Test') {
      steps {
        sh 'chmod +x tests/smoke_test.sh && ./tests/smoke_test.sh http://$(kubectl get svc -n smart-blue-green smart-app -o jsonpath="{.spec.clusterIP}"):3000'
      }
    }
    stage('Switch Traffic') {
      steps { sh 'kubectl patch svc smart-app -n smart-blue-green -p "{\"spec\":{\"selector\":{\"app\":\"smart-app\",\"version\":\"green\"}}}"' }
    }
  }
  post {
    failure {
      sh 'kubectl patch svc smart-app -n smart-blue-green -p "{\"spec\":{\"selector\":{\"app\":\"smart-app\",\"version\":\"blue\"}}}" || true'
      mail to: 'devops-team@example.com', subject: "Build failed: ${env.BUILD_ID}", body: 'See Jenkins logs.'
    }
  }
}

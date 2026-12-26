pipeline {
  agent any
  options { disableConcurrentBuilds() }
  triggers { githubPush() }
  environment {
    IMAGE = 'daniat05/a4-web'
    KUBECONFIG = '/var/lib/jenkins/.kube/config'
  }
  stages {
    stage('Build') {
      steps { sh 'docker build -t $IMAGE:$BUILD_NUMBER .' }
    }
    stage('Push') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'dockerhub', usernameVariable: 'U', passwordVariable: 'P')]) {
          sh 'echo $P | docker login -u $U --password-stdin'
          sh 'docker push $IMAGE:$BUILD_NUMBER'
        }
      }
    }
    stage('Deploy') {
      steps {
        sh 'kubectl set image deployment/web web=$IMAGE:$BUILD_NUMBER -n a4'
        sh 'kubectl rollout status deployment/web -n a4 --timeout=180s'
      }
    }
  }
}

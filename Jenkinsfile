pipeline {

    agent any

    environment {

        DOCKER_IMAGE = "abhijithhemanth/java-webapp-cicd"
        IMAGE_TAG = "${BUILD_NUMBER}"

    }


    stages {


        stage('Maven Build') {

            steps {

                echo "Building Java application"

                sh 'mvn clean package'

            }
        }


        stage('Docker Build') {

            steps {

                echo "Building Docker image"

                sh '''
                docker build -t $DOCKER_IMAGE:$IMAGE_TAG .
                '''

            }
        }


        stage('Docker Push') {

            steps {

                echo "Pushing image to Docker Hub"

                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-creds',
                        usernameVariable: 'DOCKER_USERNAME',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {

                    sh '''
                    echo $DOCKER_PASSWORD | docker login \
                    -u $DOCKER_USERNAME \
                    --password-stdin

                    docker push $DOCKER_IMAGE:$IMAGE_TAG
                    '''

                }

            }
        }


        stage('Deploy Container') {

            steps {

                echo "Deploying application container"

                sh '''

                docker stop java-webapp-container || true

                docker rm java-webapp-container || true


                docker run -d \
                --name java-webapp-container \
                -p 9090:8080 \
                $DOCKER_IMAGE:$IMAGE_TAG

                '''

            }
        }


    }


    post {

        success {

            echo "CI/CD Pipeline Completed Successfully"

        }


        failure {

            echo "Pipeline Failed"

        }

    }

}
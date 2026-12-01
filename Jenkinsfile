pipeline {
    agent any

    stages {
        stage('Check source') {
            steps {
                sh 'git submodule update --init --recursive'
                sh 'test -f tortoisebot_waypoints/package.xml'
            }
        }

        stage('Build image') {
            steps {
                sh 'docker build -t tortoisebot-ros-test .'
            }
        }

        stage('Run rostest') {
            steps {
                timeout(time: 10, unit: 'MINUTES') {
                    sh '''
                        docker run --rm --shm-size=1g tortoisebot-ros-test \
                          bash -lc 'source /simulation_ws/devel/setup.bash && rostest tortoisebot_gazebo test_tortoisebot_waypoints.launch'
                    '''
                }
            }
        }
    }
}
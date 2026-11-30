
pipeline {
    agent any

    stages {

        stage('Check Environment') {
            steps {
                sh '''#!/bin/bash
                    source /opt/ros/noetic/setup.bash
                    echo "ROS environment:"
                    echo $ROS_DISTRO
                    echo "Catkin version:"
                    catkin_make --help > /dev/null
                '''
            }
        }

        stage('Build ROS') {
            steps {
                sh '''#!/bin/bash
                    source /opt/ros/noetic/setup.bash
                    catkin init
		    catkin build
		    catkin test
		    catkin_test_result
                '''
            }
        }

    }
}

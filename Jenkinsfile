
pipeline {
    agent {
        docker {
            image 'osrf/ros:noetic-desktop-full-focal'
            args "--entrypoint=''"
        }
    }

    options {
        skipDefaultCheckout(true)
    }

    stages {
        stage('Checkout') {
            steps {
                dir('src/angles') {
                    checkout scm
                }
            }
        }

        stage('Build ROS') {
            steps {
                sh '''#!/bin/bash
                set -e

                source /opt/ros/noetic/setup.bash

                cd "$WORKSPACE"

                # 清除旧的构建配置和构建产物
                rm -rf build devel install logs .catkin_tools

                # 初始化 Jenkins 自己的工作空间
                catkin init

                # 编译
                catkin build
                '''
            }
        }

        stage('Test ROS') {
            steps {
                sh '''#!/bin/bash
                set -e

                source /opt/ros/noetic/setup.bash

                cd "$WORKSPACE"

                # 执行测试
                catkin test

                # 汇总测试结果
                catkin_test_results
                '''
            }
        }
    }
}

cmake_minimum_required(VERSION 3.8)

project(qrb_ros_people_reid_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(std_msgs REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/ExtractFeature.srv"
  "srv/ComputeSimilarity.srv"
  DEPENDENCIES
    sensor_msgs
    std_msgs
)

ament_export_dependencies(rosidl_default_runtime)

ament_package()

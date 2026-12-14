cmake_minimum_required(VERSION 3.5)
project(mirs_msgs)

find_package(ament_cmake REQUIRED)
find_package(rosidl_default_generators REQUIRED)

find_package(geometry_msgs REQUIRED)
find_package(builtin_interfaces REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/ParameterUpdate.srv"
  "srv/SimpleCommand.srv"
  "srv/BasicCommand.srv"
  "msg/BasicParam.msg"
  "msg/CleaningSchedule.msg"
  "srv/ManageCleaningSchedule.srv"
  "srv/StartScheduledCleaning.srv"
  DEPENDENCIES geometry_msgs builtin_interfaces
)
ament_export_dependencies(rosidl_default_runtime)

ament_package()

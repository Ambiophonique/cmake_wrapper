#!/bin/bash

MYPROJECT_HOME="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MYPROJECT_BUILD_DIR="${MYPROJECT_HOME}/build"

error_exit() {
  echo "${1:-"Unknown Error"}" 1>&2
  exit 1
}

help_myproject() {
  echo "Usage: $0 {configure|build|build-all|clean|clean-build|launch|build-launch}"
}

configure_myproject() {
  cmake "${MYPROJECT_HOME}" -B "${MYPROJECT_BUILD_DIR}" -DCMAKE_BUILD_TYPE=Debug
}

build_myproject() {
  cmake --build "${MYPROJECT_BUILD_DIR}"
}

clean_myproject() {
  rm -rf "${MYPROJECT_BUILD_DIR}"
}

launch_myproject() {
  "${MYPROJECT_BUILD_DIR}/myproject"  # TO-DO : CHANGE this according to the name of your executable
}

build_all() {
  configure_myproject || error_exit "Error during build_all"
  build_myproject || error_exit "Error during build_myproject"
}

clean_build() {
  clean_myproject || error_exit "Error during clean_myproject"
  build_all || error_exit "Error during build_all"
}

build_launch_myproject() {
  build_myproject || error_exit "Error during build_myproject"
  launch_myproject || error_exit "Error during launch_myproject"
}

case $1 in
  help)
    help_myproject || error_exit "Error during the help"
    ;;

  configure)
    configure_myproject || error_exit "Error while configuring the project"
    ;;

  build)
    build_myproject || error_exit "Error while building the project"
    ;;

  build-all)
    build_all || error_exit "Error while building all"
    ;;
  
  clean)
    clean_myproject || error_exit "Error while cleaning the project"
    ;;
  
  clean-build)
    clean_build || error_exit "Error while clean build the project"
    ;;

  launch)
    launch_myproject || error_exit "Error while launching the project"
    ;;
  
  build-launch)
    build_launch_myproject || error_exit "Error while build launch the project"
    ;;

  *)
    echo "$1 is an invalid option"
    help_myproject
    exit 1
    ;;
esac
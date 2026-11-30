#!/bin/sh

if [ -n "$DESTDIR" ] ; then
    case $DESTDIR in
        /*) # ok
            ;;
        *)
            /bin/echo "DESTDIR argument must be absolute... "
            /bin/echo "otherwise python's distutils will bork things."
            exit 1
    esac
fi

echo_and_run() { echo "+ $@" ; "$@" ; }

echo_and_run cd "/home/puppy/catkin_ws/src/angles"

# ensure that Python install destination exists
echo_and_run mkdir -p "$DESTDIR/home/puppy/catkin_ws/install/lib/python3/dist-packages"

# Note that PYTHONPATH is pulled from the environment to support installing
# into one location when some dependencies were installed in another
# location, #123.
echo_and_run /usr/bin/env \
    PYTHONPATH="/home/puppy/catkin_ws/install/lib/python3/dist-packages:/home/puppy/catkin_ws/build/angles/lib/python3/dist-packages:$PYTHONPATH" \
    CATKIN_BINARY_DIR="/home/puppy/catkin_ws/build/angles" \
    "/usr/bin/python3" \
    "/home/puppy/catkin_ws/src/angles/setup.py" \
    egg_info --egg-base /home/puppy/catkin_ws/build/angles \
    build --build-base "/home/puppy/catkin_ws/build/angles" \
    install \
    --root="${DESTDIR-/}" \
    --install-layout=deb --prefix="/home/puppy/catkin_ws/install" --install-scripts="/home/puppy/catkin_ws/install/bin"

set -e
set -u

CONTAINER_NAME="test"

if [ $# -eq 0 ]
then
    echo "running docker without display"
    docker run -it \
		--network=host \
		--gpus=all \
		--name=$CONTAINER_NAME \
		isaacgym\
		/bin/bash -c "/workspace/isaacgym/docker/setup.sh; exec /bin/bash"
else
    export DISPLAY=$DISPLAY
	echo "setting display to $DISPLAY"
	xhost +local:root 

	docker run -it \
		-v $HOME/.Xauthority:/root/.Xauthority \
		-v /tmp/.X11-unix:/tmp/.X11-unix \
		-v /home/liaoyingchun/workspace/gymRL:/workspace/gymRL \
		-e DISPLAY=$DISPLAY \
		-e XAUTHORITY=/root/.Xauthority \
		--network=host \
		--gpus=all \
		--name=$CONTAINER_NAME \
		gym\
		/bin/bash -c "/workspace/gymRL/isaacgym/docker/setup.sh; exec /bin/bash"

	xhost -local:root 
fi

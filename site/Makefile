# Lancer depuis site/ avec make ou make build.
.PHONY: preview build plans dessins
preview: plans
	hugo server -D --baseURL http://localhost:1313/
build: plans
	hugo --cleanDestinationDir
plans:
	bash plans.sh
dessins:
	bash dessins.sh

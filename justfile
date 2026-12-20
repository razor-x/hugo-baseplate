set working-directory := 'example'

default: build

@build:
    hugo --panicOnWarning

@watch:
    hugo server

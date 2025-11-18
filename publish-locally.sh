#!/bin/bash

sbt "set assembly / test := {}; set publishArtifact := true; set version := \"10.0.3\"" clean compile publishM2

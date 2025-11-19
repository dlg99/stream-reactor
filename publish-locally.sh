#!/bin/bash
export VERSION="10.0.3"
export SNAPSHOT_TAG=""

#projects=("common" "sql-common" "java-common" "cloud-common" "sink-reporting" "query-language" "redis" "mqtt" "mongodb" "jms" "influxdb" "http" "gcp-common" "gcp-storage" "ftp" "elastic7" "elastic6" "cassandra-sink" "cassandra" "azure-datalake" "azure-cosmosdb" "aws-s3")

sbt "set assembly / test := {}; set publish / skip := false; set publishArtifact := true; set version := \"10.0.3\"" clean compile assembly publishM2

#for proj in "${projects[@]}"; do
#  sbt "project $proj; set assembly / test := {}; set publish / skip := false; set publishArtifact := true; set version := \"10.0.3\"" compile assembly publishM2
#done



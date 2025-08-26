#!/bin/bash
psql -U admin -d dwh -f /docker-entrypoint-initdb.d/schema.sql


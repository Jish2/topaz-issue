curl 'https://localhost:9393/api/v3/directory/check' \
  -H 'content-type: application/json' \
  --data-raw '{"object_id":"document_1","object_type":"document","relation":"can_read","subject_id":"anonymous","subject_type":"user"}' \
  --insecure
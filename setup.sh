#!/bin/sh

# Commented out varia bles are injected runtime

if [[ $JAMENDO_SEEDED == "true" ]]; then
    echo "Already configured, exiting."
    exit 0
fi

# ===START storage init===

# STORAGE_API_HOST=""
# STORAGE_ACCESS_TOKEN=""
# STORAGE_IMAGE_BUCKET=""

# https://garagehq.deuxfleurs.fr/api/garage-admin-v2.html#tag/Bucket/operation/GetBucketInfo
BUCKET_INFO=$(curl --request GET \
  --url "$STORAGE_API_HOST/GetBucketInfo?globalAlias=$STORAGE_IMAGE_BUCKET" \
  --header "Authorization: Bearer $STORAGE_ACCESS_TOKEN")

BUCKET_ID=$(echo $BUCKET_INFO | jq -r '.id')

# https://garagehq.deuxfleurs.fr/api/garage-admin-v2.html#tag/Bucket/operation/UpdateBucket
# Bucket size is 50MB
curl --request POST \
  --url "$STORAGE_API_HOST/UpdateBucket?id=$BUCKET_ID" \
  --header "Authorization: Bearer $STORAGE_ACCESS_TOKEN" \
  --header 'Content-Type: application/json' \
  --data '{
  "websiteAccess": {
    "enabled": true,
    "indexDocument": "index.html"
  },
  "quotas": {
    "maxSize": 50000000
  }
}'

# ===END storage init===
# ===START search init===

# SEARCH_HOST=""
# SEARCH_COLLECTION=""
SEARCH_CONFIG_PATH=/etc/search-config.zip

SEARCH_CONFIG_NAME="$SEARCH_COLLECTION-config"

# https://solr.apache.org/guide/solr/latest/configuration-guide/configsets-api.html#configsets-upload
curl -X PUT --url "$SEARCH_HOST/api/configsets/$SEARCH_CONFIG_NAME" \
    --header "Content-Type:application/octet-stream" --data-binary @$SEARCH_CONFIG_PATH

# https://solr.apache.org/guide/solr/latest/deployment-guide/collection-management.html#create
curl "$SEARCH_HOST/api/collections" -H 'Content-Type: application/json' -d '
  {
    "name": "'"$SEARCH_COLLECTION"'",
    "config": "'"$SEARCH_CONFIG_NAME"'",
    "numShards": 1
  }
'

# ===END search init===

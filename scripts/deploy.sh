##### Common Deploy Script

echo "============================================================="

set -Eeuo pipefail

echo "===== Deploy Start ====="

echo "===== STEP 1 : Permission ====="

sudo chown -R bitnami:bitnami .

echo "===== STEP 2 : Build and start containers ====="

docker compose build --network=host

echo "===== STEP 3 : Wait for web container ====="

docker compose up -d 

echo "===== STEP 4 : Wait for web container ====="
docker compose ps

echo "===== STEP 5 : Apply database migrations ====="

docker compose exec -T web python manage.py migrate --noinput

echo "===== STEP 6 : Collect static files ====="

docker compose exec -T web python manage.py collectstatic --noinput

echo "===== STEP 7 : Restart Apache ====="

sudo /opt/bitnami/ctlscript.sh restart apache


echo " Deploy Finished Successfully"
echo "=============================================================="

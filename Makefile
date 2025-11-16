# Makefile สำหรับจัดการ Docker Compose

# เริ่มการทำงานของ services ทั้งหมดใน detached mode (-d)
# และทำการ build image ใหม่ถ้ามีการเปลี่ยนแปลง ( --build )
up:
	@echo "Starting Docker services..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env up -d --build

# หยุดการทำงานและลบ containers, networks, และ volumes ที่เกี่ยวข้อง
down:
	@echo "Stopping and removing Docker services..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env down -v

# หยุดการทำงานของ services (แต่ไม่ลบ)
stop:
	@echo "Stopping Docker services..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env stop

# ดู logs ของ services ทั้งหมดแบบ real-time
logs:
	@echo "Following logs..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env logs -f

# แสดงสถานะของ containers ที่กำลังทำงาน
ps:
	@echo "Listing running services..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env ps

migration:
	@echo "Running migrations..."
	docker compose -f docker-compose.server.yml --env-file ./env/.env run --rm flyway
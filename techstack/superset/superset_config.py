import os

SUPERSET_WEBSERVER_TIMEOUT = 120
SECRET_KEY = os.environ.get("SUPERSET_SECRET_KEY", os.environ.get("SUPERSET_SECRET_KEY"))

SQLALCHEMY_DATABASE_URI = os.environ.get("SQLALCHEMY_DATABASE_URI", os.environ.get("SQLALCHEMY_DATABASE_URI"))

# Cấu hình cache lưu trên Redis
CACHE_CONFIG = {
    "CACHE_TYPE": "RedisCache",
    "CACHE_DEFAULT_TIMEOUT": 86400, # 1 ngày
    "CACHE_KEY_PREFIX": "superset_results_",
    "CACHE_REDIS_HOST": os.environ.get("REDIS_HOST", "redis"),
    "CACHE_REDIS_PORT": os.environ.get("REDIS_PORT", "6379"),
    "CACHE_REDIS_DB": 1,
    "CACHE_REDIS_URL": f"redis://{os.environ.get('REDIS_HOST', 'redis')}:{os.environ.get('REDIS_PORT', '6379')}/1"
}

# Cấu hình các cơ chế cache khác nhằm tăng tốc Superset
DATA_CACHE_CONFIG = CACHE_CONFIG
FILTER_STATE_CACHE_CONFIG = CACHE_CONFIG
EXPLORE_FORM_DATA_CACHE_CONFIG = CACHE_CONFIG

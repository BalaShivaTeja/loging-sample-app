from decouple import config
from typing import List

class Settings:
    DATABASE_URL: str = config("DATABASE_URL", default="postgresql://postgres:postgres@localhost:5432/loginapp")
    SECRET_KEY: str = config("SECRET_KEY", default="your-secret-key-here")
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 30
    REFRESH_TOKEN_EXPIRE_DAYS: int = 7
    
    # CORS
    ALLOWED_ORIGINS: List[str] = config(
        "ALLOWED_ORIGINS", 
        default="http://localhost:3000,http://localhost:5173",
        cast=lambda v: [origin.strip() for origin in v.split(',')]
    )
    
    # Environment
    ENVIRONMENT: str = config("ENVIRONMENT", default="development")

settings = Settings()

from fastapi import FastAPI
from auth import router as auth_router
from pets import router as pets_router


app = FastAPI(title="Pets API")


app.include_router(auth_router, prefix="/auth", tags=["auth"])
app.include_router(pets_router, prefix="/pets", tags=["pets"])
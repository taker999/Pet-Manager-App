import motor.motor_asyncio
import os


MONGO_URI = os.getenv("MONGO_URI", "mongodb://localhost:27017")
client = motor.motor_asyncio.AsyncIOMotorClient(MONGO_URI)
db = client["pets_db"]


# Utility to convert MongoDB docs
def pet_helper(pet) -> dict:
    return {
    "id": str(pet["_id"]),
    "name": pet["name"],
    "type": pet["type"],
    "age": pet.get("age"),
    "notes": pet.get("notes"),
    "user_id": pet["user_id"]
    }
from fastapi import APIRouter, Depends, HTTPException, status
from models import PetRequest
from database import db, pet_helper
from auth import get_current_user


router = APIRouter()


@router.get("/")
async def list_pets(user=Depends(get_current_user)):
    pets = []
    async for pet in db.pets.find({"user_id": str(user["_id"])}):
        pets.append(pet_helper(pet))
    return pets


@router.post("/", status_code=status.HTTP_201_CREATED)
async def add_pet(data: PetRequest, user=Depends(get_current_user)):
    pet_doc = data.model_dump()
    pet_doc.update({"user_id": str(user["_id"])});
    result = await db.pets.insert_one(pet_doc)
    new_pet = await db.pets.find_one({"_id": result.inserted_id})
    return pet_helper(new_pet)
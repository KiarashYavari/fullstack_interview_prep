class UserCreate(BaseModel):
    name: str
    email: str

class UserResponse(BaseModel):
    id: int
    name: str
    email: str

    model_config = ConfigDict(from_attributes=True)
    
@app.post("/users", response_model=UserResponse, status_code=201)
def create_user(user_in: UserCreate, db: Session = Depends(get_db)):
    # Your implementation
    # Step 1: Check whether email exists
    existing_user = db.execute(
        select(User).where(User.email == user_in.email)
    ).scalar_one_or_none()

    if existing_user is not None:
        raise HTTPException(
            status_code=409,
            detail="Email already exists"
        )

    # Step 2: Create model instance
    new_user = User(
        name=user_in.name,
        email=user_in.email
    )

    # Step 3: Add to session
    db.add(new_user)

    # Step 4: Commit transaction
    db.commit()

    # Step 5: Refresh object
    db.refresh(new_user)

    # Step 6: Return created user
    return new_user    
        
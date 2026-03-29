#!/usr/bin/env python3
"""
Test script for the Login Sample App backend
"""

import os
import sys
import asyncio
import httpx

# Add the project root to Python path
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

async def test_api():
    """Test the API endpoints"""
    base_url = "http://localhost:8000"
    
    async with httpx.AsyncClient() as client:
        print("Testing API endpoints...")
        
        # Test health check
        try:
            response = await client.get(f"{base_url}/health")
            print(f"Health Check: {response.status_code} - {response.json()}")
        except Exception as e:
            print(f"Health Check failed: {e}")
        
        # Test root endpoint
        try:
            response = await client.get(f"{base_url}/")
            print(f"Root Endpoint: {response.status_code} - {response.json()}")
        except Exception as e:
            print(f"Root endpoint failed: {e}")
        
        # Test user registration
        test_user = {
            "email": "test@example.com",
            "username": "testuser",
            "password": "testpassword123",
            "first_name": "Test",
            "last_name": "User"
        }
        
        try:
            response = await client.post(f"{base_url}/api/auth/register", json=test_user)
            print(f"Registration: {response.status_code} - {response.json()}")
            
            if response.status_code == 201:
                # Test login
                login_data = {
                    "email": test_user["email"],
                    "password": test_user["password"]
                }
                
                response = await client.post(f"{base_url}/api/auth/login", json=login_data)
                print(f"Login: {response.status_code} - {response.json()}")
                
                if response.status_code == 200:
                    token = response.json()["access_token"]
                    headers = {"Authorization": f"Bearer {token}"}
                    
                    # Test protected endpoint
                    response = await client.get(f"{base_url}/api/users/me", headers=headers)
                    print(f"Protected Endpoint: {response.status_code} - {response.json()}")
                    
        except Exception as e:
            print(f"Registration/Login test failed: {e}")

if __name__ == "__main__":
    print("Make sure the server is running on http://localhost:8000")
    print("Run this after starting the server with: ./start.sh")
    asyncio.run(test_api())

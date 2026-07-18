import pytest
from fastapi.testclient import TestClient
from app import app

@pytest.fixture
def client():
    return TestClient(app)

def test_read_main(client):
    response = client.get("/")
    assert response.status_code == 200

def test_read_docs(client):
    response = client.get("/docs")
    assert response.status_code == 200

def test_read_openapi(client):
    response = client.get("/openapi.json")
    assert response.status_code == 200

def test_create_task(client):
    response = client.post("/tasks/", json={"name": "Test Task"})
    assert response.status_code == 200
    assert response.json()["name"] == "Test Task"

def test_read_tasks(client):
    response = client.get("/tasks/")
    assert response.status_code == 200
    assert isinstance(response.json(), list)

def test_read_task(client):
    response = client.post("/tasks/", json={"name": "Test Task"})
    task_id = response.json()["id"]
    response = client.get(f"/tasks/{task_id}")
    assert response.status_code == 200
    assert response.json()["id"] == task_id

def test_update_task(client):
    response = client.post("/tasks/", json={"name": "Test Task"})
    task_id = response.json()["id"]
    response = client.put(f"/tasks/{task_id}", json={"name": "Updated Test Task"})
    assert response.status_code == 200
    assert response.json()["name"] == "Updated Test Task"

def test_delete_task(client):
    response = client.post("/tasks/", json={"name": "Test Task"})
    task_id = response.json()["id"]
    response = client.delete(f"/tasks/{task_id}")
    assert response.status_code == 200
    assert response.json()["message"] == "Task deleted successfully"

def test_create_task_invalid_json(client):
    response = client.post("/tasks/", json={"invalid": "json"})
    assert response.status_code == 422

def test_read_tasks_invalid_id(client):
    response = client.get("/tasks/invalid_id")
    assert response.status_code == 404

def test_update_task_invalid_id(client):
    response = client.put("/tasks/invalid_id", json={"name": "Updated Test Task"})
    assert response.status_code == 404

def test_delete_task_invalid_id(client):
    response = client.delete("/tasks/invalid_id")
    assert response.status_code == 404
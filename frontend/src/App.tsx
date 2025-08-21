import React, { useState, useEffect } from 'react';
import axios from 'axios';
import { Todo } from './types/Todo';
import './App.css';

const API_URL = process.env.REACT_APP_API_URL || 'http://localhost:3000/api';

function App() {
    const [todos, setTodos] = useState<Todo[]>([]);
    const [newTodo, setNewTodo] = useState('');

    useEffect(() => {
        fetchTodos();
    }, []);

    const fetchTodos = async () => {
        try {
            const response = await axios.get(`${API_URL}/todos`);
            setTodos(response.data);
        } catch (error) {
            console.error('Erreur lors de la récupération des todos:', error);
        }
    };

    const addTodo = async (e: React.FormEvent) => {
        e.preventDefault();
        if (!newTodo.trim()) return;

        try {
            const response = await axios.post(`${API_URL}/todos`, { title: newTodo });
            setTodos([...todos, response.data]);
            setNewTodo('');
        } catch (error) {
            console.error('Erreur lors de l\'ajout du todo:', error);
        }
    };

    const toggleTodo = async (id: number, completed: boolean) => {
        try {
            const response = await axios.patch(`${API_URL}/todos/${id}`, { completed });
            setTodos(todos.map(todo => todo.id === id ? response.data : todo));
        } catch (error) {
            console.error('Erreur lors de la mise à jour du todo:', error);
        }
    };

    const deleteTodo = async (id: number) => {
        try {
            await axios.delete(`${API_URL}/todos/${id}`);
            setTodos(todos.filter(todo => todo.id !== id));
        } catch (error) {
            console.error('Erreur lors de la suppression du todo:', error);
        }
    };

    return (
        <div className="App">
            <h1>Liste de tâches</h1>

            <form onSubmit={addTodo} className="todo-form">
                <input
                    type="text"
                    value={newTodo}
                    onChange={(e) => setNewTodo(e.target.value)}
                    placeholder="Ajouter une nouvelle tâche"
                    className="todo-input"
                />
                <button type="submit" className="add-button">Ajouter</button>
            </form>

            <ul className="todo-list">
                {todos.map(todo => (
                    <li key={todo.id} className="todo-item">
                        <input
                            type="checkbox"
                            checked={todo.completed}
                            onChange={() => toggleTodo(todo.id, !todo.completed)}
                        />
                        <span className={todo.completed ? 'completed' : ''}>
                            {todo.title}
                        </span>
                        <button
                            onClick={() => deleteTodo(todo.id)}
                            className="delete-button"
                        >
                            Supprimer
                        </button>
                    </li>
                ))}
            </ul>
        </div>
    );
}

export default App; 
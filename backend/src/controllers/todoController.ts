import { Request, Response } from 'express';
import Todo from '../models/Todo';

export const getAllTodos = async (req: Request, res: Response) => {
  try {
    const todos = await Todo.findAll();
    res.json(todos);
  } catch (error) {
    res.status(500).json({ message: 'Erreur lors de la récupération des todos' });
  }
};

export const createTodo = async (req: Request, res: Response) => {
  try {
    const { title } = req.body;
    const todo = await Todo.create({ title });
    res.status(201).json(todo);
  } catch (error) {
    res.status(400).json({ message: 'Erreur lors de la création du todo' });
  }
};

export const updateTodo = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;
    const { completed } = req.body;
    const todo = await Todo.findByPk(id);
    
    if (!todo) {
      return res.status(404).json({ message: 'Todo non trouvé' });
    }

    await todo.update({ completed });
    res.json(todo);
  } catch (error) {
    res.status(400).json({ message: 'Erreur lors de la mise à jour du todo' });
  }
};

export const deleteTodo = async (req: Request, res: Response) => {
  try {
    const { id } = req.params;
    const todo = await Todo.findByPk(id);
    
    if (!todo) {
      return res.status(404).json({ message: 'Todo non trouvé' });
    }

    await todo.destroy();
    res.status(204).send();
  } catch (error) {
    res.status(400).json({ message: 'Erreur lors de la suppression du todo' });
  }
}; 
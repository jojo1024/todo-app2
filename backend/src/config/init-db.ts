import sequelize from './database';
import Todo from '../models/Todo';

export const initializeDatabase = async () => {
  try {
    // Synchroniser les modèles avec la base de données
    await sequelize.sync({ force: true });
    console.log('Base de données synchronisée avec succès');

    // Créer quelques todos de test
    await Todo.bulkCreate([
      { title: 'Apprendre Docker', completed: false },
      { title: 'Créer une API REST', completed: false },
      { title: 'Développer une interface React', completed: false }
    ]);
    console.log('Données de test créées avec succès');
  } catch (error) {
    console.error('Erreur lors de l\'initialisation de la base de données:', error);
    throw error;
  }
}; 
import React from 'react';
import { createRoot } from 'react-dom/client';
import './style.css';

const lecteur = `${import.meta.env.BASE_URL}${import.meta.env.VITE_UNITY_PLAYER || 'unity'}/index.html`;

createRoot(document.getElementById('racine')).render(
  <iframe src={lecteur} title="CGLLMv0.1 · Jeu de drift" allow="autoplay; fullscreen; gamepad" allowFullScreen />
);

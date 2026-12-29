import { createHash } from 'node:crypto';
import { copyFile, cp, mkdir, readFile, readdir, stat } from 'node:fs/promises';
import { join } from 'node:path';
import { build } from 'vite';

const unite = process.env.RCK_UNITY_BUILD || 'Buildation';
const fichiers = (await readdir(join(unite, 'Build'))).sort();
const html = await readFile(join(unite, 'index.html'), 'utf8');
const empreinte = createHash('sha256').update(html);
const references = new Set();
const extensions = ['.loader.js', '.framework.js', '.data', '.wasm'];
for (const extension of extensions) {
  const fichier = fichiers.find(nom =>
    (nom.endsWith(extension) || nom.endsWith(extension + '.unityweb')) &&
    (html.includes(`"/${nom}"`) || html.includes(`"/Build/${nom}"`) || html.includes(`"Build/${nom}"`)));
  if (!fichier)
    throw new Error(`Fichier absent de l’export Unity WebGL : ${extension}`);
  references.add(fichier);
  empreinte.update(fichier).update(await readFile(join(unite, 'Build', fichier)));
}

const version = `unity-${empreinte.digest('hex').slice(0, 16)}`;
await build({
  base: './',
  publicDir: false,
  define: { 'import.meta.env.VITE_UNITY_PLAYER': JSON.stringify(version) },
});

const sortie = join('dist', version);
await mkdir(join(sortie, 'Build'), { recursive: true });
await copyFile(join(unite, 'index.html'), join(sortie, 'index.html'));
for (const fichier of references) {
  await copyFile(join(unite, 'Build', fichier), join(sortie, 'Build', fichier));
}
for (const dossier of ['TemplateData', 'StreamingAssets']) {
  const source = join(unite, dossier);
  const informations = await stat(source).catch(erreur => {
    if (erreur.code !== 'ENOENT') throw erreur;
  });
  if (informations?.isDirectory()) {
    await cp(source, join(sortie, dossier), { recursive: true });
  }
}

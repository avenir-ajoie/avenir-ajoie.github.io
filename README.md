# Avenir Ajoie

Site de l'association, généré par [Jekyll](https://jekyllrb.com) et publié par GitHub Pages à chaque push sur `main`.

## Où modifier quoi

| Pour changer… | Fichier |
|---|---|
| Un projet (texte, photo, liens) | `_projets/<projet>.md` |
| Ajouter un projet | Copier un fichier de `_projets/` ; `order` fixe sa place dans les listes |
| Les autres pages | `index.html`, `association.html`, `projets.html`, `actualites.html`, `contact.html` |
| Les menus | `_data/navigation.yml` |
| Facebook, Instagram et YouTube | `_data/social.yml` |
| L'e-mail et autres détails | `_config.yml` |
| Les couleurs et la mise en page | `assets/css/style.css` |
| Les photos | `assets/images/` |

## Aperçu local

```sh
./serve.sh
```

Le site est alors visible sur <http://localhost:4000>, et depuis un téléphone ou un autre ordinateur du même réseau à l'adresse affichée par le script (`./serve.sh --host 127.0.0.1` pour le limiter à cet ordinateur). Il se recharge tout seul à chaque modification (sauf `_config.yml` : relancer le script). Arrêter avec Ctrl-C.

Au premier lancement, le script installe les gems dans `vendor/bundle` (quelques minutes). Il faut Ruby, Bundler et de quoi compiler, par exemple sous Debian/Ubuntu : `sudo apt install ruby-full build-essential zlib1g-dev`.

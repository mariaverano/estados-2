# estado_2

Instrucciones para subir a GitHub:

1. Desde la raíz del proyecto:
   - git init
   - git add .
   - git commit -m "Initial commit"

2. Crear repo remoto:
   - Con GitHub CLI (recomendado): 
     gh repo create <usuario>/<repo> --public --source=. --remote=origin --push
   - O crear manualmente en https://github.com/new y luego:
     git remote add origin https://github.com/<usuario>/<repo>.git
     git push -u origin main

3. Si tu rama local es `master` y GitHub usa `main`:
   - git branch -M main
   - git push -u origin main

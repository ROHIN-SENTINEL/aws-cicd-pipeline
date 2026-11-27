# SENTINEL V6.0 deployment

Preview locally: from this folder run `python -m http.server 8000` then open http://localhost:8000/ .

Back up your existing repository (create a branch or tag). Copy the contents of this package into the repository root, keeping the existing README and screenshots. Replace index.html, buildspec.yml, appspec.yml and the two deployment scripts. Commit together to main after reviewing the changes. CodeBuild now validates all internal HTML links and includes the new directories. CodeDeploy copies only public site directories to Nginx and checks the home page and several directory URLs. Existing AWS resources and IAM roles are reused. Check pipeline execution and Nginx after deployment. If deployment fails, inspect the CodeDeploy logs and revert the commit if required.

The city, lessons and labs are independent educational content. The game and progress use browser local storage. No AWS API calls or real resources are created. Pricing notes are qualitative and not quotes. Lessons are introductory; check official AWS docs before real deployment.

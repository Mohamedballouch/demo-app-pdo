# Maquettes v1 — Dépenses d'équipe

Maquettes statiques (HTML + CSS, sans JavaScript), pensées pour un téléphone de 390 × 844 px. Ouvrir chaque fichier directement dans un navigateur.

Données d'exemple : équipe de 6 (Ali, Camille, Inès, Julien, Léa, Thomas), l'utilisateur courant est **Ali**, on est le **9 décembre 2026**.

Parcours principal : `01 → 02 → 09 → 10`. Autres parcours : saisie `02 → 03 / 04 / 05 → 02`, historique `02 → 06 → 07 → 02` et `02 → 08 → 02`.

| # | Écran | Ce que l'utilisateur y fait | Écran suivant |
|---|---|---|---|
| 01 | [Qui êtes-vous ?](01-qui-suis-je.html) | Au premier lancement, il choisit son nom dans la liste des membres (mémorisé sur l'appareil). Aussi atteint par « changer ». | 02 |
| 02 | [Saisir une dépense](02-saisir-une-depense.html) | Formulaire en haut : montant (clavier numérique), libellé ; payeur (= moi) et date (= aujourd'hui) pré-remplis. L'aperçu de la répartition à parts égales montre l'arrondi au payeur (10,00 € → 1,70 € + 5 × 1,66 €). Dessous : dépenses du mois en cours, total, mois précédent/suivant. | 02 (dépense ajoutée), 03, 04, 05, 06 (appui sur une dépense), 08 (mois suivant), 09 (onglet Soldes) |
| 03 | [Erreur de saisie](03-erreur-de-saisie.html) | Montant à 3 décimales et libellé vide : les champs sont signalés avec un message chacun ; la saisie est conservée. | 02 après correction |
| 04 | [Répartir autrement](04-repartir-autrement.html) | L'interrupteur « Répartir autrement » affiche un montant par membre ; l'écart restant (20,00 €) est affiché et le bouton reste désactivé tant qu'il n'est pas nul. | 02 |
| 05 | [Erreur réseau](05-erreur-reseau.html) | « Pas de connexion, la dépense n'a pas été enregistrée. Réessayez. » Le formulaire reste rempli, le bouton est actif. | 02 (après réussite) |
| 06 | [Modifier une dépense](06-modifier-une-depense.html) | Le même formulaire, pré-rempli avec la dépense choisie ; enregistrer les modifications, ou supprimer. | 02 (enregistrer / retour), 07 (supprimer) |
| 07 | [Confirmer la suppression](07-confirmer-la-suppression.html) | Feuille de confirmation avec le rappel de la dépense ; « Supprimer » ou « Annuler ». | 02 (supprimée) ou 06 (annulé) |
| 08 | [Mois sans dépense](08-mois-sans-depense.html) | État vide de la liste (janvier 2027), total 0,00 €. | 02 (mois précédent) |
| 09 | [Soldes et remboursements](09-soldes-et-remboursements.html) | Solde continu de chaque membre (somme nulle) et 5 virements suggérés « A doit X € à B », chacun avec « Marquer payé ». | 10 |
| 10 | [Remboursement enregistré](10-remboursement-enregistre.html) | Après « Marquer payé » sur Ali → Léa 12,40 € : confirmation, soldes et suggestions mis à jour (4 virements). | 09 / 02 |

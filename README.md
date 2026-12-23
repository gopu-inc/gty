# gty

Bibliothèque de tests et de benchmarks pour Goscript. Elle fournit des assertions simples, une structure de configuration `Scan` et un chronomètre en millisecondes.

## Installation avec Golem

Dans le manifeste du projet qui utilise gty, ajouter

```toml
[dev.dependencies]
gty = "0.1.0"

[dev.preinstall]
gty = ["test.gjs"]
```

Puis lancer

```sh
golem install --dev test.gjs
gd test.gjs
```

La commande de développement prépare les dépendances associées au fichier indiqué. Cette installation suppose que la version demandée de gty est disponible dans le registre.

## Assertions

```goscript
import gty

fn main() {
    gty::equal(2 + 2, 4, "addition")
    gty::expect(10 > 3, "comparaison")
    println("Tests terminés")
}
```

`equal(actual, expected, message)` vérifie l’égalité. `expect(condition, message)` vérifie une condition booléenne. Les deux lèvent une erreur avec le message fourni si la vérification échoue.

## Benchmark

`Scan` contient le nombre de répétitions et le nombre d’itérations de préchauffage.

```goscript
import gty

fn addition() {
    ret 2 + 2
}

fn main() {
    gty::equal(addition(), 4, "addition")
    lt scan = new Scan { iterations: 1000, warmup: 10 }
    lt task = gty::bench("addition", scan)

    muts i = 0
    while (i < scan.warmup) {
        addition()
        i = i + 1
    }

    i = 0
    lt started = gty::begin()
    while (i < scan.iterations) {
        addition()
        i = i + 1
    }
    gty::report(gty::runMark(task, started))
}
```

Exemple de sortie

```text
addition | iterations: 1000 | elapsed ms: 3
```

La durée varie selon la machine. La boucle et le préchauffage sont gérés par le programme appelant. Le nombre indiqué dans le rapport provient de `Scan.iterations`, avec un minimum de 1. Le programme doit effectuer le nombre correspondant de répétitions pour obtenir un rapport cohérent.

Le chronomètre utilise une horloge monotone en millisecondes. Une mesure très courte peut afficher 0 ms. Augmenter le nombre de répétitions pour les opérations rapides. Les mesures incluent le coût de la boucle. Le suivi mémoire et processeur n’est pas disponible.

## API

| Élément | Description |
|---|---|
| `Scan` | Structure avec `iterations: int` et `warmup: int` |
| `version()` | Version de gty |
| `expect(condition, message)` | Vérifie une condition |
| `equal(actual, expected, message)` | Vérifie une égalité |
| `bench(name, scan)` | Prépare les informations du benchmark |
| `begin()` | Renvoie l’instant de départ |
| `runMark(task, started)` | Renvoie le nom, le nombre déclaré et la durée écoulée |
| `report(result)` | Affiche les résultats |

Après `import gty`, instancier la structure avec `new Scan { ... }`. La syntaxe `new gty::Scan()` dépend d’une évolution du parseur Goscript.

## Développement

Depuis le dossier de gty

```sh
gd test.gjs
golem build
```

Les assertions sont dans `src/assert.gjs`, les mesures dans `src/bench.gjs` et l’API publique dans `__self__.gjs`.

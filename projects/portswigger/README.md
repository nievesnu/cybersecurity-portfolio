# PortSwigger Web Security Academy

> 🇬🇧 [English version](en/README.md)

Write-ups de los labs de [PortSwigger Web Security Academy](https://portswigger.net/web-security) que voy completando. Cada write-up explica la vulnerabilidad, el payload usado, por qué funciona y cómo se mitiga.

## Apuntes

- [SQL injection](sql-injection/README.md): detección, tipos de ataque, prevención y ruta de labs.

## Progreso

Este es el único sitio donde llevo el progreso de los labs.

### SQL injection

| # | Lab | Nivel | Estado | Write-up |
|---|-----|-------|--------|----------|
| 1 | SQL injection vulnerability in WHERE clause allowing retrieval of hidden data | Apprentice | Completado | [Lab 1](sql-injection/lab1/README.md) |
| 2 | SQL injection vulnerability allowing login bypass | Apprentice | Completado | [Lab 2](sql-injection/lab2/README.md) |
| 3 | UNION attacks (varios) | Practitioner | Pendiente | - |
| 4 | Examining the database (varios) | Practitioner | Pendiente | - |
| 5 | Blind SQL injection (varios) | Practitioner | Pendiente | - |
| 6 | SQL injection with filter bypass via XML encoding | Practitioner | Pendiente | - |

## Estructura

```
projects/portswigger/
├── README.md          # este índice y el progreso
└── sql-injection/
    └── README.md      # apuntes de SQL injection
```

## Ética

Solo ataco los laboratorios de PortSwigger, que están hechos para practicar. PortSwigger publica las soluciones de sus labs; aquí documento mi propio proceso.

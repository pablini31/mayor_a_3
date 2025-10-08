# Documentación de Lógica de Negocio - Max Number Feature

## 📋 Resumen General

Esta feature implementa la lógica para determinar el mayor de tres números usando Clean Architecture con Cubit para el manejo de estado.

## 🏗️ Arquitectura de Componentes

### 1. **NumberEntity** (Domain Layer)
Entidad inmutable que representa los tres números y contiene la lógica de cálculo.

#### Campos:
- `double number1` - Primer número
- `double number2` - Segundo número  
- `double number3` - Tercer número

#### Métodos Principales:
- `maxNumber` (getter) - Calcula y retorna el número mayor
- `maxNumberLabel` (getter) - Retorna la etiqueta del número mayor
- `copyWith()` - Crea una copia con valores actualizados
- `allNumbers` (getter) - Lista con los tres números

### 2. **NumberCubit** (Presentation Layer)
Cubit que maneja el estado y las transiciones de la lógica de negocio.

#### Estados Disponibles:
- `NumberInitial` - Estado inicial con números en 0
- `NumberUpdated` - Estado después de actualizar números
- `NumberError` - Estado de error con mensaje

#### Métodos Públicos:

##### `updateNumber1(String value)`
**Propósito:** Actualiza el primer número y recalcula automáticamente el mayor.
**Transición de Estado:**
```
Estado Actual → Validación → NumberUpdated | NumberError
```
**Lógica:**
1. Parsea el string a double
2. Si es inválido → emite `NumberError`
3. Si es válido → crea nueva entidad con `copyWith()` → emite `NumberUpdated`

##### `updateNumber2(String value)`
**Propósito:** Actualiza el segundo número y recalcula automáticamente el mayor.
**Transición:** Idéntica a `updateNumber1` pero para `number2`.

##### `updateNumber3(String value)`
**Propósito:** Actualiza el tercer número y recalcula automáticamente el mayor.
**Transición:** Idéntica a `updateNumber1` pero para `number3`.

##### `calculateMax()`
**Propósito:** Fuerza el recálculo del número mayor (aunque ya se calcula automáticamente).
**Transición:**
```
Estado Actual → NumberUpdated (con mismos números)
```

##### `clearNumbers()`
**Propósito:** Reinicia todos los números a 0.
**Transición:**
```
Cualquier Estado → NumberInitial
```

##### `updateAllNumbers({String? number1, String? number2, String? number3})`
**Propósito:** Actualiza múltiples números simultáneamente.
**Transición:**
```
Estado Actual → Validación de todos → NumberUpdated | NumberError
```

#### Getters de Conveniencia:
- `currentMaxNumber` - Número mayor actual
- `currentMaxNumberLabel` - Etiqueta del número mayor
- `hasValidNumbers` - Siempre true (usa 0.0 por defecto)
- `allNumbers` - Lista de los tres números

### 3. **NumberRepositoryImpl** (Data Layer)
Repositorio con utilidades para validación y creación de entidades.

#### Métodos:
- `isValidNumber(String)` - Valida si un string es número válido
- `parseNumber(String)` - Convierte string a double (0.0 si inválido)
- `createNumberEntity()` - Crea nueva entidad NumberEntity
- `findMaxNumber()` - Encuentra el mayor entre tres números
- `findMaxNumberPosition()` - Retorna posición (1,2,3) del número mayor
- `validateAllNumbers()` - Valida que todos los strings sean números válidos

## 🔄 Flujo de Estados

### Flujo Normal:
```
NumberInitial (0,0,0)
    ↓ updateNumber1("5")
NumberUpdated (5,0,0) [max: 5]
    ↓ updateNumber2("10")  
NumberUpdated (5,10,0) [max: 10]
    ↓ updateNumber3("7")
NumberUpdated (5,10,7) [max: 10]
```

### Flujo con Error:
```
NumberUpdated (5,10,7)
    ↓ updateNumber1("abc")
NumberError (mensaje: "El primer número debe ser un valor numérico válido")
    ↓ updateNumber1("15")
NumberUpdated (15,10,7) [max: 15]
```

### Flujo de Limpieza:
```
NumberUpdated (15,10,7)
    ↓ clearNumbers()
NumberInitial (0,0,0)
```

## ⚡ Características Clave

### Recálculo Automático
- **Cada vez que se actualiza un número, el mayor se recalcula automáticamente**
- No es necesario llamar `calculateMax()` manualmente
- La lógica está en `NumberEntity.maxNumber` (getter calculado)

### Inmutabilidad
- `NumberEntity` es completamente inmutable
- Cada actualización crea una nueva instancia usando `copyWith()`
- Estados son inmutables y comparables con `Equatable`

### Validación Robusta
- Strings vacíos se convierten a 0.0
- Valores inválidos generan estados de error específicos
- Mensajes de error descriptivos para cada campo

### Separación de Responsabilidades
- **Entity:** Contiene la lógica de cálculo del mayor
- **Cubit:** Maneja estados y transiciones
- **Repository:** Utilidades de validación y creación
- **Widgets:** Solo presentación, sin lógica de negocio

## 🎯 Principios Aplicados

1. **Single Responsibility:** Cada clase tiene una responsabilidad específica
2. **Immutability:** Entidades y estados inmutables
3. **Automatic Calculation:** El mayor se calcula automáticamente en cada cambio
4. **Error Handling:** Manejo robusto de errores con mensajes específicos
5. **Clean Architecture:** Separación clara entre capas
6. **Reactive Programming:** Estados reactivos con Cubit/BLoC pattern
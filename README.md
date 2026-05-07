# 🚀 Flutter: Otimização de Listas e Performance

## 🛠️ Melhorias Implementadas

### 1. Renderização Eficiente (Lazy Loading)
Substituímos o uso de `Column` e `ListView(children: [])` por construtores dinâmicos:
* **`ListView.builder`**: Utilizado no "App de Notícias" para renderizar apenas os itens visíveis na tela.
* **`GridView.builder`**: Implementado no "App de Catálogo" para gerenciar grades de produtos de forma otimizada.
* **Impacto**: Redução drástica no uso de memória de O(n) para O(1) em relação ao número de itens.

### 2. Paginação e Infinite Scroll
Para evitar o carregamento de milhares de dados simultaneamente:
* **Detecção de Scroll**: Utilizamos um `ScrollController` com um *listener* para identificar quando o usuário atinge o final da lista.
* **Carregamento Sob Demanda**: Novos itens são adicionados à lista apenas quando necessário, acompanhados de um `CircularProgressIndicator` para sinalizar o progresso ao usuário.

### 3. Pull-to-Refresh
Implementamos o widget **`RefreshIndicator`** em ambas as telas:
* Permite ao usuário atualizar os dados (notícias ou catálogo) manualmente através do gesto de puxar para baixo.
* Integração nativa com o comportamento de scroll do Android e iOS.

### 4. Otimização de Imagens e Cache
Imagens de rede são frequentemente as maiores vilãs da performance:
* **`cached_network_image`**: Package utilizado para salvar imagens no disco local, evitando redownloads desnecessários.
* **Redimensionamento em Memória**: Uso de `memCacheWidth` e `memCacheHeight` para garantir que o Flutter não decodifique imagens em resoluções maiores do que o necessário para o layout, prevenindo erros de "Out of Memory".

### 5. Arquitetura e Navegação
* **Correção de Navegação**: Substituímos o uso incorreto de `runApp()` por `Navigator.push()`, mantendo uma única árvore de widgets saudável a partir do `MaterialApp` principal.
* **Uso de `const`**: Aplicamos construtores constantes em widgets estáticos para que o Flutter pule a reconstrução desses elementos durante os ciclos de *build*, economizando CPU.
* **Filtros de Categoria**: Adição de `ChoiceChip` para filtragem dinâmica no catálogo, simulando um ambiente real de e-commerce.

## 📈 Resultados (Performance Profiler)
A aplicação agora mantém uma taxa de quadros estável (**60/120 FPS**) mesmo durante rolagem rápida, eliminando o *jank* (engasgos) presente na versão anterior.

---

### Como rodar o projeto
1. Certifique-se de ter o Flutter instalado.
2. Adicione as dependências necessárias executando na raiz do projeto:
```bash
   flutter pub add cached_network_image
```
3. Execute o app::
```bash
   flutter run
```

> by drypzz
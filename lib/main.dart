import 'package:flutter/material.dart';

void main() {
  runApp(const RaccoonFactsApp());
}

class RaccoonFactsApp extends StatelessWidget {
  const RaccoonFactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Raccoon Facts',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        colorScheme: const ColorScheme.dark(
          primary: Colors.grey,
          secondary: Colors.blueGrey,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E1E1E),
          elevation: 6,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            color: Colors.white70,
          ),
        ),
      ),
      home: const RaccoonHomePage(),
    );
  }
}

// ----------------------------------------------------------
// MODELO
// ----------------------------------------------------------

class RaccoonFact {
  final String title;
  final String description;
  final String imageAsset;

  RaccoonFact({
    required this.title,
    required this.description,
    required this.imageAsset,
  });
}

// ----------------------------------------------------------
// PANTALLA PRINCIPAL
// ----------------------------------------------------------

class RaccoonHomePage extends StatelessWidget {
  const RaccoonHomePage({super.key});

  List<RaccoonFact> get facts => [
        RaccoonFact(
          title: '1. Expertos con las manos',
          description:
              'Los mapaches tienen unas patas delanteras súper hábiles. '
              'Pueden abrir frascos, puertas simples e incluso manipular objetos '
              'con mucha precisión.',
          imageAsset: 'assets/images/raccoon1.jpg',
        ),
        RaccoonFact(
          title: '2. “Máscara” natural',
          description:
              'La mancha negra alrededor de sus ojos actúa como una especie '
              'de antirreflejo y les ayuda a ver mejor de noche.',
          imageAsset: 'assets/images/raccoon2.jpg',
        ),
        RaccoonFact(
          title: '3. Animales súper nocturnos',
          description:
              'Son principalmente nocturnos. Salen de noche a buscar comida '
              'y pueden recorrer grandes distancias explorando su entorno.',
          imageAsset: 'assets/images/raccoon3.jpg',
        ),
        RaccoonFact(
          title: '4. Lavadores de comida',
          description:
              'Se les conoce por “lavar” su comida en el agua. En realidad, '
              'lo que hacen es usar más el tacto para sentir mejor lo que comen.',
          imageAsset: 'assets/images/raccoon4.jpg',
        ),
        RaccoonFact(
          title: '5. Adaptados a la vida urbana',
          description:
              'Se han adaptado muy bien a las ciudades: pueden vivir en techos, '
              'desvanes y aprovechar la comida que tiran los humanos.',
          imageAsset: 'assets/images/raccoon5.jpg',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        // Layout responsive según el ancho
        final bool isWide = constraints.maxWidth > 900;
        final int crossAxisCount = isWide
            ? 3
            : constraints.maxWidth > 600
                ? 2
                : 1;

        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF0D0D0D),
                  Color(0xFF202020),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // HEADER
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24.0, vertical: 16.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.grey.shade500,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.6),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.pets,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Raccoon Facts',
                                style: theme.textTheme.headlineMedium,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Top 5 datos curiosos sobre mapaches',
                                style: theme.textTheme.bodyMedium!
                                    .copyWith(color: Colors.grey[400]),
                              ),
                            ],
                          ),
                        ),
                        if (isWide)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Colors.grey.shade700,
                              ),
                              color: Colors.black.withOpacity(0.3),
                            ),
                            child: const Row(
                              children: [
                                Icon(Icons.dark_mode, size: 18),
                                SizedBox(width: 8),
                                Text('Tema oscuro mapachoso'),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  // CONTENIDO SCROLLEABLE
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24.0, vertical: 8.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildIntroSection(theme),
                            const SizedBox(height: 16),
                            _buildFactsGrid(crossAxisCount),
                            const SizedBox(height: 24),
                            _buildFooter(theme),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // --------------------------------------------------------
  // SECCIONES
  // --------------------------------------------------------

  Widget _buildIntroSection(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B1B),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade800),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.6),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          // Imagen circular
          ClipRRect(
            borderRadius: BorderRadius.circular(60),
            child: Image.asset(
              'assets/images/raccoon_intro.jpg',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20),
          // Texto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Bienvenido al rincón mapachoso',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Aquí encontrarás una pequeña colección de datos curiosos '
                  'sobre mapaches, acompañados de imágenes y un estilo oscuro '
                  'que va perfecto con su famosa “máscara” negra.',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFactsGrid(int crossAxisCount) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        // sin childAspectRatio para que la altura se adapte al contenido
      ),
      itemCount: facts.length,
      itemBuilder: (context, index) {
        final fact = facts[index];
        return _FactCard(fact: fact);
      },
    );
  }

  Widget _buildFooter(ThemeData theme) {
    return Center(
      child: Text(
        'Hecho con Flutter Web',
        style: theme.textTheme.bodyMedium!
            .copyWith(color: Colors.grey.shade500, fontSize: 12),
      ),
    );
  }
}

// ----------------------------------------------------------
// TARJETA INDIVIDUAL
// ----------------------------------------------------------

class _FactCard extends StatelessWidget {
  final RaccoonFact fact;

  const _FactCard({required this.fact});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: const Color(0xFF181818),
          border: Border.all(color: Colors.grey.shade800),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.7),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Imagen
              SizedBox(
                height: 140,
                child: Image.asset(
                  fact.imageAsset,
                  fit: BoxFit.cover,
                ),
              ),
              // Texto
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        fact.title,
                        style:
                            theme.textTheme.titleLarge!.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        fact.description,
                        style: theme.textTheme.bodyMedium,
                        softWrap: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

#!/bin/bash

# =============================================================================
# Flutter Clean Architecture Feature Generator
# =============================================================================
# Usage:
#   chmod +x create_feature.sh
#   ./create_feature.sh <feature_name>
#
# Example:
#   ./create_feature.sh auth
#   ./create_feature.sh home
#   ./create_feature.sh profile
# =============================================================================

set -e  # Exit immediately on any error

# ── Validation ────────────────────────────────────────────────────────────────

if [ -z "$1" ]; then
  echo "❌  Error: Feature name is required."
  echo "    Usage: ./create_feature.sh <feature_name>"
  exit 1
fi

FEATURE_NAME="$1"
# Convert to snake_case (lowercase, spaces → underscores)
FEATURE_SNAKE=$(echo "$FEATURE_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '_')

# PascalCase helper (e.g. auth → Auth, my_feature → MyFeature)
to_pascal() {
  echo "$1" | sed 's/_/ /g' | awk '{for(i=1;i<=NF;i++) $i=toupper(substr($i,1,1)) substr($i,2); print}' | tr -d ' '
}

FEATURE_PASCAL=$(to_pascal "$FEATURE_SNAKE")

# ── Resolve destination ───────────────────────────────────────────────────────

# Works whether you run the script from the project root or lib/src/features/
if [ -d "lib/src/features" ]; then
  BASE_DIR="lib/src/features/$FEATURE_SNAKE"
elif [ -d "features" ]; then
  BASE_DIR="features/$FEATURE_SNAKE"
else
  BASE_DIR="lib/src/features/$FEATURE_SNAKE"
fi

if [ -d "$BASE_DIR" ]; then
  echo "⚠️  Feature '$FEATURE_SNAKE' already exists at $BASE_DIR"
  read -r -p "   Overwrite? [y/N] " confirm
  [[ "$confirm" =~ ^[Yy]$ ]] || { echo "Aborted."; exit 0; }
fi

echo ""
echo "🚀  Creating feature: $FEATURE_PASCAL"
echo "    Path: $BASE_DIR"
echo ""

# ── Directory scaffold ────────────────────────────────────────────────────────

mkdir -p "$BASE_DIR/cubit"
mkdir -p "$BASE_DIR/data/service"
mkdir -p "$BASE_DIR/presentation/${FEATURE_SNAKE}_screen"
mkdir -p "$BASE_DIR/presentation/widgets"

# ── cubit / ${feature}_state.dart ─────────────────────────────────────────────

cat > "$BASE_DIR/cubit/${FEATURE_SNAKE}_state.dart" << EOF
part of '${FEATURE_SNAKE}_cubit.dart';

/// Sealed base class for all ${FEATURE_PASCAL} states.
/// Add new states by extending this class.
sealed class ${FEATURE_PASCAL}State extends Equatable {
  const ${FEATURE_PASCAL}State();

  @override
  List<Object?> get props => [];
}

/// Initial / idle state — emitted right after the cubit is created.
final class ${FEATURE_PASCAL}Initial extends ${FEATURE_PASCAL}State {
  const ${FEATURE_PASCAL}Initial();
}

/// Emitted while an async operation is in progress.
final class ${FEATURE_PASCAL}Loading extends ${FEATURE_PASCAL}State {
  const ${FEATURE_PASCAL}Loading();
}

/// Emitted when data is successfully loaded.
final class ${FEATURE_PASCAL}Loaded extends ${FEATURE_PASCAL}State {
  // TODO: replace with your actual data model
  // final YourModel data;
  const ${FEATURE_PASCAL}Loaded(/*{required this.data}*/);

  // @override
  // List<Object?> get props => [data];
}

/// Emitted when an error occurs.
final class ${FEATURE_PASCAL}Error extends ${FEATURE_PASCAL}State {
  final String message;
  const ${FEATURE_PASCAL}Error({required this.message});

  @override
  List<Object?> get props => [message];
}
EOF

# ── cubit / ${feature}_cubit.dart ─────────────────────────────────────────────

cat > "$BASE_DIR/cubit/${FEATURE_SNAKE}_cubit.dart" << EOF
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part '${FEATURE_SNAKE}_state.dart';

class ${FEATURE_PASCAL}Cubit extends Cubit<${FEATURE_PASCAL}State> {
  // TODO: inject your use-case / repository here
  // final Get${FEATURE_PASCAL}UseCase _get${FEATURE_PASCAL};

  ${FEATURE_PASCAL}Cubit(
    // this._get${FEATURE_PASCAL},
  ) : super(const ${FEATURE_PASCAL}Initial());

  Future<void> load${FEATURE_PASCAL}() async {
    emit(const ${FEATURE_PASCAL}Loading());
    try {
      // final result = await _get${FEATURE_PASCAL}();
      // result.fold(
      //   (failure) => emit(${FEATURE_PASCAL}Error(message: failure.message)),
      //   (data)    => emit(${FEATURE_PASCAL}Loaded(data: data)),
      // );
      emit(const ${FEATURE_PASCAL}Loaded());
    } catch (e) {
      emit(${FEATURE_PASCAL}Error(message: e.toString()));
    }
  }
}
EOF

# ── data/service / ${feature}_service.dart ───────────────────────────────────

cat > "$BASE_DIR/data/service/${FEATURE_SNAKE}_service.dart" << EOF
import 'package:dio/dio.dart';

/// Raw HTTP layer for the ${FEATURE_PASCAL} feature.
/// This class talks directly to the API — no business logic here.
///
/// Inject [Dio] via your DI container (get_it / injectable).
class ${FEATURE_PASCAL}Service {
  ${FEATURE_PASCAL}Service(this._dio);

  final Dio _dio;

  // TODO: replace with real endpoints
  Future<Response<dynamic>> fetch${FEATURE_PASCAL}Data() {
    return _dio.get('/${FEATURE_SNAKE}');
  }
}
EOF

# ── presentation / ${feature}_screen / ${feature}_screen.dart ─────────────────

cat > "$BASE_DIR/presentation/${FEATURE_SNAKE}_screen/${FEATURE_SNAKE}_screen.dart" << EOF
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/${FEATURE_SNAKE}_cubit.dart';
import '../widgets/${FEATURE_SNAKE}_body.dart';

/// Entry-point screen for the ${FEATURE_PASCAL} feature.
///
/// Provides [${FEATURE_PASCAL}Cubit] to the widget tree and
/// triggers the initial data load via [initState].
class ${FEATURE_PASCAL}Screen extends StatefulWidget {
  const ${FEATURE_PASCAL}Screen({super.key});

  /// Named route — register in your GoRouter / AppRouter.
  static const routeName = '/${FEATURE_SNAKE}';

  @override
  State<${FEATURE_PASCAL}Screen> createState() => _${FEATURE_PASCAL}ScreenState();
}

class _${FEATURE_PASCAL}ScreenState extends State<${FEATURE_PASCAL}Screen> {
  @override
  void initState() {
    super.initState();
    context.read<${FEATURE_PASCAL}Cubit>().load${FEATURE_PASCAL}();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('${FEATURE_PASCAL}')),
      body: BlocConsumer<${FEATURE_PASCAL}Cubit, ${FEATURE_PASCAL}State>(
        listener: (context, state) {
          if (state is ${FEATURE_PASCAL}Error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          return switch (state) {
            ${FEATURE_PASCAL}Loading() => const Center(child: CircularProgressIndicator()),
            ${FEATURE_PASCAL}Loaded() => const ${FEATURE_PASCAL}Body(),
            ${FEATURE_PASCAL}Error()  => Center(child: Text(state.message)),
            _                       => const SizedBox.shrink(),
          };
        },
      ),
    );
  }
}
EOF

# ── presentation / widgets / ${feature}_body.dart ─────────────────────────────

cat > "$BASE_DIR/presentation/widgets/${FEATURE_SNAKE}_body.dart" << EOF
import 'package:flutter/material.dart';

/// Main body widget for the ${FEATURE_PASCAL} screen.
///
/// Keep this widget as a pure presenter — all business logic
/// stays in [${FEATURE_PASCAL}Cubit].
class ${FEATURE_PASCAL}Body extends StatelessWidget {
  const ${FEATURE_PASCAL}Body({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('${FEATURE_PASCAL} — build your UI here'),
    );
  }
}
EOF

# ── Summary ───────────────────────────────────────────────────────────────────

echo "✅  Feature '$FEATURE_PASCAL' created successfully!"
echo ""
echo "📂  Structure:"
find "$BASE_DIR" | sed "s|$BASE_DIR||" | sort | while read -r line; do
  echo "    $FEATURE_SNAKE$line"
done
echo ""
echo "📝  Next steps:"
echo "    1. Add your DI registration in injection_container.dart"
echo "    2. Register '${FEATURE_SNAKE}_screen.dart' route in your AppRouter"
echo "    3. Replace TODO placeholders with real use-cases / endpoints"
echo ""
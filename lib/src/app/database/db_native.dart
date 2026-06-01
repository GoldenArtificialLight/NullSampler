import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

const String databaseName = "nullSampler.db";

Future<Database> getDatabase() async {
  return await openDatabase(
    join(await getDatabasesPath(), databaseName),
    version: 1,
    onCreate: (db, version) async {
      await db.execute("""
                CREATE TABLE tile (
                    idTile INTEGER PRIMARY KEY NOT NULL,
                    posicao TEXT
                );
                """
      );
      await db.execute("""
                CREATE TABLE sample (
                    idSample INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
                    filename TEXT NOT NULL,
                    bytes BLOB NOT NULL
                );
                """
      );
      await db.execute("""
                CREATE TABLE grid (
                    idGrid INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
                    idTile INTEGER NOT NULL,
                    idSample INTEGER,
                    FOREIGN KEY (idTile) REFERENCES tile(idTile),
                    FOREIGN KEY (idSample) REFERENCES sample(idSample)
                );
                """
      );
      await db.execute("""
                INSERT INTO tile VALUES
                (1, 'topLeft'),
                (2, 'topCenter'),
                (3, 'topRight'),
                (4, 'middleLeft'),
                (5, 'middleCenter'),
                (6, 'middleRight'),
                (7, 'bottomLeft'),
                (8, 'bottomCenter'),
                (9, 'bottomRight');
            """
      );
    },
  );
}

Future<void> cleanDatabase() async {
  await deleteDatabase(join(await getDatabasesPath(), databaseName));
}

This script acts as the client bootstrap loader for the game. It automatically loads and initializes all controller modules located inside the Controllers folder.

When the client starts, the script iterates through every ModuleScript in the folder, requires each controller, and calls its Init() function if it exists. This ensures that all client-side systems are properly initialized in a centralized and organized way.

Loaded controllers are stored in a table for potential future use. After initialization, the script prints a confirmation message indicating that the client bootstrap has successfully loaded.

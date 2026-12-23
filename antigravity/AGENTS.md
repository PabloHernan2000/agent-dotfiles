# Global Indexing Rule

When asked to search code or you need to find something in a project, YOU MUST ALWAYS prioritize using the `codebase-memory` MCP server (using its lazy tools such as `search_code`, `search_graph`, etc.).

Any project with code must be indexed using `index_repository`.

From now on, `grep` search (`grep_search` tool) MUST ONLY be used as a secondary fallback in case the `codebase-memory` MCP is unavailable or fails.

Additionally, whenever a branch change, new commits, or code differences are detected in the repository, you MUST fully reindex the project using `index_repository`.

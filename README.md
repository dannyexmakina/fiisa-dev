# fiisa-dev

[English](#english) | [日本語](#日本語)

---

## English

`fiisa-dev` is a development environment for developing fiisa subcommands with `fiisa-subcommand`.
It installs `fiisa` and `fiisa-subcommand` from the following repositories.

- https://github.com/dannyexmakina/fiisa-core
- https://github.com/dannyexmakina/fiisa-subcommand

### Prerequisites

- Docker

### Usage

```
docker build -t fiisa-dev <path to fiisa-dev>
docker run -it --name fiisa-dev -v "$PWD:/work" fiisa-dev
```

- Mounts the current directory at `/work`
- Includes Go, Python, Node.js, and Rust
- The versions of `fiisa` and `fiisa-subcommand` are specified with `--build-arg FIISA_CORE_VERSION=<version>` and `--build-arg FIISA_SUBCOMMAND_VERSION=<version>`. Defaults to `v0.1.0`

#### Creating a Subcommand

Run the following in the container.

```
fiisa-subcommand new <language> <name>
cd fiisa-<name>
```

#### Testing and Installation

Run the following in `fiisa-<name>/`.

| Language | Test | Installation |
|---|---|---|
| `go` | `go test ./...` | `go install .` |
| `pip` | `python -m unittest` | `pip install -e .` |
| `npx` | `node --test` | `npm link` |
| `cargo` | `cargo test` | `cargo install --path .` |

- For `go` and `cargo`, run the installation again after changing the source

#### Execution

Create `/work/fiisa.yml` and run `fiisa run`.

```yaml
version: 1

steps:
  - name: example
    subcommand: <name>
    overwrite: true
```

```
fiisa run
```

- `overwrite: true`
  - Executes the step without using the cache

#### Restarting the Container

```
docker start -ai fiisa-dev
```

- Installed subcommands are retained

---

## 日本語

`fiisa-dev` は、`fiisa-subcommand` を使用して fiisa のサブコマンドを開発するための開発環境。
次のリポジトリから `fiisa`・`fiisa-subcommand` をインストールする。

- https://github.com/dannyexmakina/fiisa-core
- https://github.com/dannyexmakina/fiisa-subcommand

### 前提

- Docker

### 使用方法

```
docker build -t fiisa-dev <fiisa-dev のパス>
docker run -it --name fiisa-dev -v "$PWD:/work" fiisa-dev
```

- カレントディレクトリを `/work` にマウントする
- Go・Python・Node.js・Rust を含む
- `fiisa`・`fiisa-subcommand` のバージョンは `--build-arg FIISA_CORE_VERSION=<バージョン>`・`--build-arg FIISA_SUBCOMMAND_VERSION=<バージョン>` で指定する。省略時は `v0.1.0`

#### サブコマンドの作成

コンテナ内で次を実行する。

```
fiisa-subcommand new <言語> <名前>
cd fiisa-<名前>
```

#### テストとインストール

`fiisa-<名前>/` で次を実行する。

| 言語 | テスト | インストール |
|---|---|---|
| `go` | `go test ./...` | `go install .` |
| `pip` | `python -m unittest` | `pip install -e .` |
| `npx` | `node --test` | `npm link` |
| `cargo` | `cargo test` | `cargo install --path .` |

- `go`・`cargo` は、ソースの変更後にインストールを再実行する

#### 実行

`/work/fiisa.yml` を作成し、`fiisa run` を実行する。

```yaml
version: 1

steps:
  - name: example
    subcommand: <名前>
    overwrite: true
```

```
fiisa run
```

- `overwrite: true`
  - キャッシュを使用せずにステップを実行する

#### コンテナの再開

```
docker start -ai fiisa-dev
```

- インストールしたサブコマンドは保持される

# Documentation

JLPT 试卷结构化项目的文档入口。目录按架构、时序、类图和接口契约组织。

```text
docs/
├── README.md
├── glossary.md
├── architecture/
│   ├── overview.md
│   ├── packages.md
│   └── dependencies.md
├── sequence/
│   └── document-generation.md
├── uml/
│   ├── class-model.puml
│   └── class-model.mermaid
├── viewer/
│   ├── typespec-program.html
│   └── style.css
├── api/
│   └── openapi.yaml
└── guides/
    └── structuring.md
```

## 导航

| 文档 | 内容 |
| --- | --- |
| [Overview](architecture/overview.md) | 架构概览、领域模型及字段约束 |
| [Packages](architecture/packages.md) | TypeSpec 模块职责和源码位置 |
| [Dependencies](architecture/dependencies.md) | 模块依赖与编译工具依赖 |
| [生成时序](sequence/document-generation.md) | `just doc` 的执行顺序与输出 |
| [PlantUML 类图](uml/class-model.puml) | 自动生成的完整类图源码 |
| [Mermaid 类图](uml/class-model.mermaid) | 自动生成的完整类图源码 |
| [TypeSpec Viewer](viewer/typespec-program.html) | 官方生成的本地 HTML 类型视图 |
| [OpenAPI](api/openapi.yaml) | 自动生成的领域类型契约，当前没有 API 路由 |
| [结构化指南](guides/structuring.md) | PDF 处理流程与验收规则 |
| [Glossary](glossary.md) | 三大分类、问题类型、小题及字段术语 |

## 更新文档

在仓库根目录执行：

```sh
just install  # 首次安装锁定的项目依赖
just doc      # 生成 HTML Viewer、OpenAPI 和两种类图
just view     # 生成文档并启动本地 Viewer 服务
```

`api/openapi.yaml`、`uml/class-model.*` 和 `viewer/` 是生成产物，不要手动修改。修改 `jlpt-spec/src/` 中的类型后运行 `just doc`，将生成文档与类型一起提交。架构、时序、指南和术语表为人工维护，模型或流程变化时同步更新。

源码与构建说明见 [TypeSpec 项目](../jlpt-spec/README.md)。原始 PDF、音频和 JSON 示例保留在考试年月目录，例如 [2026-07](../2026-07/)。

日常命令保留 `just install`、`just check`、`just doc` 和 `just view`。`just view` 先生成所有文档，再通过 Python 3 在 `127.0.0.1:8080` 启动本地服务。浏览器打开 `http://127.0.0.1:8080/typespec-program.html`，按 Ctrl-C 停止服务。也可直接打开 HTML 文件，保持同目录的 `style.css` 即可。

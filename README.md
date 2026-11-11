# JLPT

将 JLPT 试卷、答案和听力资料整理为结构化题库，使用 TypeSpec 定义数据类型，并生成 OpenAPI 和模型图。

- [文档索引](docs/README.md)
- [结构化指南](docs/guides/structuring.md)
- [数据模型](docs/architecture/overview.md)
- [TypeSpec 项目](jlpt-spec/README.md)

在仓库根目录运行：

```sh
just install  # 首次安装依赖
just doc      # 生成 HTML Viewer、OpenAPI 和两种类图
just view     # 生成文档并启动本地 TypeSpec Viewer 服务
```

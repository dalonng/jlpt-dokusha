# Packages

模型代码集中在 `jlpt-spec`，按领域分模块。这里的包指源码组织边界；目前只有一个 npm 项目。

| 路径 | 命名空间 | 职责 |
| --- | --- | --- |
| [src/main.tsp](../../jlpt-spec/src/main.tsp) | `JLPT` | 统一导入入口、OpenAPI service 声明 |
| [common/scalars.tsp](../../jlpt-spec/src/common/scalars.tsp) | `JLPT.Common` | 正整数和非负音频秒数 |
| [common/enums.tsp](../../jlpt-spec/src/common/enums.tsp) | `JLPT.Common` | 复核状态枚举 |
| [modules/materials](../../jlpt-spec/src/modules/materials/) | `JLPT.Materials` | 来源文件集合、PDF 页码引用、音频区间 |
| [modules/exams](../../jlpt-spec/src/modules/exams/) | `JLPT.Exams` | 试卷、固定分类、问题类型、小题、选项和文章 |
| [scripts](../../jlpt-spec/scripts/) | Node.js ES modules | 图形转换、测试及 Viewer 的 Node ESM 加载兼容入口 |

每个业务模块通过 `index.tsp` 导入自身文件。试卷模块将固定分类枚举放在 `enums.tsp`，考试年月放在 `scalars.tsp`，实体及聚合结构放在 `models.tsp`。

三大分类固定为 `language_knowledge`、`reading`、`listening`。每个分类包含问题类型 `QuestionType`，对应原卷的每个「問題」；每个问题类型再包含小题 `Question`。字段及约束见 [Overview](overview.md)。

新增模型时，在对应领域模块修改类型；跨模块共享的基础类型放入 `common`。增加新模块时，创建模块入口并在 `src/main.tsp` 导入。

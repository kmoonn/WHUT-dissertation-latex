# 武汉理工大学专业学位研究生新形式硕士论文 LaTeX 模板

本项目仅保留 **2025 专业学位研究生新形式硕士** 论文入口，基于 `ctexbook` 与 XeLaTeX。

## 环境要求

- TeX Live 2022+、MacTeX 或 Overleaf
- 必须使用 XeLaTeX，不要使用 pdfLaTeX
- 参考文献采用 GB/T 7714 数字制，所需样式文件已随项目提供

## 论文信息

在 `tex/info-newform.tex` 中填写题目、作者、学院、专业学位类别、专业领域、论文形式、导师和副导师等信息。

主文件为 `main-2025-newform.tex`，文档类保持：

```latex
\documentclass[newform]{whut-thesis}
```

## 正文结构

```text
tex/chap01-intro.tex       第一章 绪论
tex/chap02-work-1.tex      第二章 创新点一
tex/chap02-work-2.tex      第三章 创新点二
tex/chap04-system.tex      第四章 系统设计与开发
tex/chap05-conclusion.tex  第五章 总结与建议
```

摘要、致谢、科研成果和附录分别位于：

```text
tex/abstract.tex
tex/acknowledgement.tex
tex/publications.tex
tex/appendix.tex
```

参考文献条目写入 `ref.bib`，正文使用 `\cite{文献键}` 引用。

## 编译

推荐：

```bash
latexmk -xelatex main-2025-newform.tex
```

也可以运行：

```bash
make
```

手动编译流程：

```bash
xelatex main-2025-newform
bibtex main-2025-newform
xelatex main-2025-newform
xelatex main-2025-newform
```

生成文件为 `main-2025-newform.pdf`。

## 官方格式参考

`official-format/专硕新形式_2025.docx` 为本项目保留的官方格式参考文件。正式提交前，请以学校和学院当年发布的最新要求为准。

## 许可

项目原创代码采用 Apache License 2.0。随附的 `gbt7714`、`multirow` 等第三方宏包仍遵循各自许可。

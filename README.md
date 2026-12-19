# chinasci-chem-template

《中国科学：化学》中文评述的非官方 LaTeX 模板。参照 2018 年中文稿件的 Word 版式独立实现，用于起草和校阅。示例中的卷期、日期及署名均为占位信息。

## 编译

在安装了完整 TeX Live 的环境中，进入模板目录并依次执行以下命令。

```sh
xelatex -no-shell-escape main.tex
bibtex main
xelatex -no-shell-escape main.tex
xelatex -no-shell-escape main.tex
```

打开生成的 `main.pdf`。首次编译时，文献编号与页码范围要等到末次运行才会确定。如果改动后末页页码变化，请再运行一次 XeLaTeX。示例图使用 TeX Live 的 `mwe` 示例资源。类文件优先使用本机中文字体、Times New Roman 和 Arial，缺少时由 CTeX 与 TeX Gyre 提供替代字体，换行可能不同。

## 使用

- `chinasci-chem.cls` 定义 A4 版心、双栏正文、页眉页脚和双语题录。修改 `main.tex` 中的 `\ChemInfo`、`\ChemEN`、`\ChemDates`、`\ChemIssue` 和 `\ChemTopic`。默认示例为一位通讯作者。
- `\ChemFront{摘要}{关键词}` 生成首页。图表置于 `ChemColumns` 环境内时为单栏，放在两个环境之间时为通栏。连续双栏会自动平衡，较高的表格和图片请在校样中检查分页。
- `\ChemFigure[宽度]{文件}{中文图注}{英文图注}` 与 `ChemTable` 分别用于双语图表。用 `\ChemTOC{文件}` 给出文末目录图，最大尺寸为 80 mm × 50 mm。
- `chinasci-chem.bst` 按首次引用顺序排列文献。使用 `\ChemCite{key}`，连续或并列引文可用逗号分隔。期刊论文优先读取 `shortjournal`，页码使用 `pages` 或 `eid`，待编卷页的条目可用 DOI。双语题录可填 `addendum`。非期刊条目请另行核对。
- `\ChemReferences` 后接 `\ChemEnglish{Abstract}{Keywords}` 和目录图。示例不包含出版社标识。课程作业与正式出版物的元数据应分别按实际情况填写。

## 与排版工具配合

使用 paper-compiler 时，先运行 `compile_paper.py inspect`，核对题录后用 `render --normalized-only` 生成正文和图件。把标准化的引文键映射到 `\ChemCite`，将标题、摘要和图表放入示例中的对应命令。请勿直接将 Markdown 当作 TeX 输入。

在 latex-typesetting-system 中创建独立的 paper 工作区，将本仓库四个源文件和本地图片复制到该工作区的 `source/paper`。在技能目录运行以下命令，将 TASK 替换为实际工作区路径。

```sh
python scripts/workspace.py build --task TASK --source source/paper/main.tex --bibliography bibtex
```

## 许可

原创代码与示例采用 MIT 许可证。刊名和商标归各自权利人所有。本项目与期刊及出版社无隶属关系，投稿时请核对期刊现行要求。

# 河南科技大学计算机系本科毕业论文 LaTeX 模板

> **推荐使用 [KeepResearch](https://www.keepresearch.com) 在线编译。** 导入模板后，将**编译文件**设为 `main.tex`，**编译器**选 **XeLaTeX**。

[下载快速版](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.2/HAUST-Overleaf-Fast.zip) · [下载完整版](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.2/HAUST-Overleaf-Full.zip) · [下载完整仓库 ZIP](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/archive/refs/heads/main.zip) · [查看 14 页 PDF 预览](模板预览.pdf) · [使用注意事项](注意事项.txt) · [反馈问题](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/issues)

由玄兎根据自己的河南科技大学本科毕业设计论文整理。模板包含双面排版、两种封面、学位论文声明与授权说明、中英文摘要、自动目录、六章示例、参考文献、致谢和附录。

> 个人整理的非官方模板。提交前请按所在学院当年的要求核对封面、声明和参考文献格式。示例中的测试数据仅用于展示排版。

[![模板预览，从左到右为封面、目录和正文插图](docs/preview.png)](模板预览.pdf)

## 在线编译

### 首选 KeepResearch

1. 从下表下载快速版或完整版 ZIP，导入 [KeepResearch](https://www.keepresearch.com)，保留模板的目录结构。
2. 将编译文件设为项目根目录下的 [main.tex](main.tex)，编译器选择 **XeLaTeX**。
3. 先编译示例，确认能生成 PDF，再修改 [info.tex](info.tex) 中的论文信息。

| 适用场景 | 下载 | 编译方式 |
| --- | --- | --- |
| 首次试用或出现编译超时 | [快速版 ZIP](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.2/HAUST-Overleaf-Fast.zip) | XeLaTeX + BibTeX，直接读取第三章的矢量图 |
| 编辑 TikZ、使用原文献格式或定稿 | [完整版 ZIP](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.2/HAUST-Overleaf-Full.zip) | XeLaTeX + Biber，编译 TikZ 源码 |

### 备选 Overleaf

1. 在 Overleaf 选择 **New Project → Upload Project**，直接上传一个 ZIP。两个版本均保留源码和注释。Word 封面和预览文件在完整仓库中。
2. 在 **Settings → Compiler** 中选择 **XeLaTeX**，主文件选 [main.tex](main.tex)。确认 [latexmkrc](latexmkrc)、[haustthesis.cls](haustthesis.cls) 和主文件在同一层。
3. 看到 **Your project needs more compile time** 表示编译超时。先用快速版，日常编辑时保留编译缓存。切换文献工具后如有旧缓存报错，再执行一次 **Recompile from scratch**。

### 已有项目如何升级

先复制项目备份。若只想去掉 xeCJK 字体重复定义，更新 [haustthesis.cls](haustthesis.cls) 即可。新版本沿用 ctex 的中文字体，避免在 Fandol 之外重复加载 Noto。自定义过类文件的项目请先比较差异。

启用快速版时，在主文件使用 `\documentclass[fast]{haustthesis}`，并在本地编辑器使用 BibTeX。两个版本都读取 `references.bib`。快速版采用 IEEEtran.bst，作者列表、断行和排序细节可能不同，不支持 biblatex 专用指令。快速版不加载 TikZ，原示例图位置的条件分支见 [第三章](chapters/03-design.tex)，需要 [search-flow.pdf](figures/search-flow.pdf)。已有自绘 TikZ 图时，请先导出 PDF 并用 `\includegraphics` 引用，或保留完整版。请勿覆盖已写好的章节。

切回完整版时，将主文件改回 `\documentclass{haustthesis}`，将文件头的文献工具注释改为 `% !BIB program = biber`。定稿前请核对参考文献、字体和分页。

## 第一次使用

1. 本地使用请解压完整仓库，保留目录结构。在线导入请按上节操作。
2. 将 [main.tex](main.tex) 设为主文件，选择 **XeLaTeX** 编译。仓库默认使用完整版和 **Biber**。先编译一次示例，确认可以生成 PDF。
3. 打开 [info.tex](info.tex) 填写中英文题目、姓名、学院、专业、导师、日期和关键词。中文题目只排一行时，把第二行保留为 `\newcommand*{\TitleSecond}{}`。题目较长时，可在同一文件里设置页眉简称。
4. 替换摘要、各章正文、参考文献、致谢和附录。增删章节时同步修改 `main.tex` 中的 `\input` 和 `\clearpage`。

**准备公开自己的论文仓库时，请先检查个人信息、签名、截图和 PDF 元数据。** 建议在私有仓库中撰写论文。

## 本地编译

推荐安装含中文支持的完整 TeX Live。在 `main.tex` 所在目录执行以下命令，生成 `main.pdf`。

```sh
latexmk -xelatex main.tex
```

没有 latexmk 时，完整版依次运行下面四条命令。快速版将第二条换成 `bibtex main`。第二条只写文件名，不加扩展名。

```sh
xelatex main.tex
biber main
xelatex main.tex
xelatex main.tex
```

## 去哪里修改

| 内容 | 文件 | 说明 |
| --- | --- | --- |
| 个人信息与关键词 | [info.tex](info.tex) | 统一设置封面、摘要标题和偶数页页眉 |
| 封面与声明 | [front/](front/) | 默认用 LaTeX 生成封面，校徽及校名在 [figures/](figures/) |
| 摘要 | [中文](front/abstract-cn.tex) · [英文](front/abstract-en.tex) | 摘要和目录用罗马数字编页 |
| 正文 | [chapters/](chapters/) | 从第 1 页开始，章、节、小节对应 `\section`、`\subsection`、`\subsubsection` |
| 参考文献 | [references.bib](references.bib) | 沿用原稿的 IEEE 样式，正文用 `\cite{sentencebert2019}` 生成上标引用 |
| 致谢与附录 | [back/](back/) | 包含测试记录和代码片段示例 |
| 版式 | [haustthesis.cls](haustthesis.cls) | 页面、字号、行距、页眉页脚和编号规则，保留原稿排版注释 |

### 切换到 Word 封面

填写 [cover.docx](cover.docx)，将封面单独导出为一页的 `cover.pdf`，放到 `main.tex` 旁边。把 `info.tex` 中的 `\UsePDFCoverfalse` 改为 `\UsePDFCovertrue`。Word 不会自动读取 `info.tex`，请核对两处信息。

## 排版示例

- [公式与交叉引用](chapters/02-background.tex) · [流程图与外部图片](chapters/03-design.tex) · [Python 代码](chapters/04-implementation.tex) · [三线表](chapters/05-testing.tex)
- [examples/](examples/) 收录原论文的五张 TikZ 图及注释，默认不参与编译。下例插入架构图，也可将 `architecture` 换成 `pipeline`、`connection`、`cycle` 或 `flowchart`。

```tex
\begin{figure}[H]
  \centering
  \resizebox{0.96\linewidth}{!}{\input{examples/architecture}}
  \caption{系统总体架构}
  \label{fig:architecture}
\end{figure}
```

正文用 `图~\ref{fig:architecture}` 引用。图、表和公式按章自动编号。

## 常见问题

**TeXCraft 提示 `haustthesis.cls 中出现 Emergency stop` 怎么办？**

模板使用 xeCJK，需要 XeLaTeX。当前 TeXCraft 内置编译器无法选择 XeLaTeX，可以保存源码后在本地编译，或导入 [KeepResearch](https://www.keepresearch.com) 并将编译文件设为 `main.tex`。请保留类文件中的引擎检查。

**目录为空或引用显示问号怎么办？**

先执行完整编译流程。若仍有问号，检查 `main.blg` 中的 Biber 报错、文献键名和 `\label` 是否匹配。默认只列出已引用的文献。

**为什么和预览的分页不同？**

系统缺少指定字体时会使用替代字体，可能影响换行和页数。请在最终提交环境中检查 PDF，尤其是封面标题、页眉和目录。

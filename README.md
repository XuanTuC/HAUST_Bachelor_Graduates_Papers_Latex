# 河南科技大学计算机系本科毕业论文 LaTeX 模板

[下载 Overleaf 导入包](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.1/HAUST-Overleaf.zip) · [下载完整仓库 ZIP](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/archive/refs/heads/main.zip) · [查看 14 页 PDF 预览](模板预览.pdf) · [使用注意事项](注意事项.txt) · [反馈问题](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/issues)

由玄兎根据自己的河南科技大学本科毕业设计论文整理。模板包含双面排版、两种封面、学位论文声明与授权说明、中英文摘要、自动目录、六章示例、参考文献、致谢和附录。

> 个人整理的非官方模板。提交前请按所在学院当年的要求核对封面、声明和参考文献格式。示例中的测试数据仅用于展示排版。

[![模板预览，从左到右为封面、目录和正文插图](docs/preview.png)](模板预览.pdf)

## 导入 Overleaf

1. 下载 [HAUST-Overleaf.zip](https://github.com/XuanTuC/HAUST_Bachelor_Graduates_Papers_Latex/releases/download/v1.0.1/HAUST-Overleaf.zip)。在 Overleaf 选择 **New Project → Upload Project**，直接上传这个 ZIP，无需解压。导入包包含全部编译源文件及示例，Word 封面和预览文档在完整仓库中。
2. 确认文件树顶层有 [main.tex](main.tex)、[latexmkrc](latexmkrc) 和 [haustthesis.cls](haustthesis.cls)。主文件选 `main.tex`。项目配置会让 latexmk 在默认 PDF 模式下也调用 XeLaTeX，参考文献由 Biber 处理。
3. 如果日志开头仍显示 `This is pdfTeX`，或提示 `XeTeX is required`，在 **Settings → Compiler** 中选择 **XeLaTeX**，然后点 **Recompile from scratch**。请勿删除类文件中的引擎检查。

**已经在写论文？** 只需把 [latexmkrc](latexmkrc) 的原始文件放在项目根目录，与 `main.tex` 同级，文件名没有前导点和扩展名。已有同名配置时请合并，保留自己的规则。无需覆盖正文、个人信息或样式文件。

## 第一次使用

1. 本地使用请解压完整仓库，保留目录结构。在线导入请按上节操作。
2. 将 [main.tex](main.tex) 设为主文件，选择 **XeLaTeX** 编译。文献工具使用 **Biber**。先编译一次示例，确认可以生成 PDF。
3. 打开 [info.tex](info.tex) 填写中英文题目、姓名、学院、专业、导师、日期和关键词。中文题目只排一行时，把第二行保留为 `\newcommand*{\TitleSecond}{}`。题目较长时，可在同一文件里设置页眉简称。
4. 替换摘要、各章正文、参考文献、致谢和附录。增删章节时同步修改 `main.tex` 中的 `\input` 和 `\clearpage`。

**准备公开自己的论文仓库时，请先检查个人信息、签名、截图和 PDF 元数据。** 建议在私有仓库中撰写论文。

## 本地编译

推荐安装含中文支持的完整 TeX Live。在 `main.tex` 所在目录执行以下命令，生成 `main.pdf`。

```sh
latexmk -xelatex main.tex
```

没有 latexmk 时，依次运行下面四条命令。第二条只写文件名，不加扩展名。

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

**TeXCraft 提示 `haustthesis.cls:5: Emergency stop` 怎么办？**

模板使用 xeCJK，需要 XeLaTeX。当前 TeXCraft 内置编译器无法选择 XeLaTeX，可以保存源码后在本地编译，或使用 Overleaf 的 XeLaTeX 选项。请保留第 5 行的引擎检查。

**目录为空或引用显示问号怎么办？**

先执行完整编译流程。若仍有问号，检查 `main.blg` 中的 Biber 报错、文献键名和 `\label` 是否匹配。默认只列出已引用的文献。

**为什么和预览的分页不同？**

系统缺少指定字体时会使用替代字体，可能影响换行和页数。请在最终提交环境中检查 PDF，尤其是封面标题、页眉和目录。

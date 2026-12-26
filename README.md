![中山大学 SYSUThesis](docs/assets/banner-b8.png)

# 中山大学 MBA 学位论文 LaTeX 模板

SysuThesis · Sun Yat-sen University MBA Thesis Template

本项目的主要维护者是中山大学 MBA 2012 级校友，目前旅居加拿大。

这是一份面向中山大学工商管理硕士（MBA）的非官方模板，排版参照[管理学院公布的《中山大学研究生学位论文格式要求》](https://bus.sysu.edu.cn/sites/default/files/2020-09/中山大学研究生学位论文格式要求.pdf)。示例《门店高峰时段的排班优化研究》使用虚构数据，仅演示排版。提交时以所在 MBA 项目当期通知为准。

**快速入口**　[论文主文件](sysuthesis.tex) · [排版类](sysuthesis.cls) · [编译步骤](#编译) · [SYSUThesis 模板合集](https://github.com/sysuthesis?tab=repositories)

## 提交前核对

- **封面和扉页**。学校统一印制的外封面单独处理。默认 PDF 从扉页开始，预留答辩委员会签名位置。若需合并电子封面，将学院封面保存为 `body/cover.pdf`，取消主文件中对应的 `\includepdf` 注释。
- **声明与授权**。默认文字是排版示例，不能直接签署提交。请把学院正式的原创性声明和使用授权声明合并为 `body/declaration.pdf`，首次加入后在主文件中改动一行注释并保存，触发重新编译以替换示例。两份个人 PDF 均已加入 Git 忽略列表。
- **题目与摘要**。中英文题目应一致，中文题目控制在 25 字以内。硕士论文摘要一般不超过 1200 字，关键词一般为 3 至 5 个。
- **正文与文后部分**。根据选题补充引言、文献综述、研究方法、分析与结论。参考文献排在附录和致谢之前。扉页、声明和目录后可能出现双面打印用的空白页。
- **送审**。PDF 标题和作者默认取自 `\ctitle` 和 `\cauthor`。如需匿名送审，须同时检查扉页、摘要、声明、致谢和 PDF 属性，默认输出包含作者信息。

## 编译

在仓库根目录选择以下一种方式。输出均为 `build/sysuthesis.pdf`，首次编译后即可在本地打开。脚本只在 `build/` 下生成文件，不会删除已有 PDF。

### 已安装 TeX Live 或 MacTeX

建议使用完整发行版。需要 XeLaTeX、latexmk、Biber 和 Perl，以及 ctex、pdfpages、Fandol、biblatex-gb7714-2015、titlesec 等宏包。中文用 Fandol，西文优先使用 TeX Gyre Termes，缺少时回退到 Latin Modern Roman。

```sh
./make
```

Windows 可在 PowerShell 中直接执行以下命令。

```powershell
New-Item -ItemType Directory -Force build/body
latexmk -xelatex -outdir=build -interaction=nonstopmode -halt-on-error -file-line-error sysuthesis.tex
```

### 使用本地 Docker

首次构建需联网下载 Debian 和 TeX 软件包。构建只读取 Dockerfile。编译时挂载当前目录并关闭容器网络。

```sh
docker build -t local/sysuthesis-tex:debian13 - < Dockerfile
docker run --rm --network none -v "$PWD:/work" -w /work local/sysuthesis-tex:debian13 ./make
```

### VS Code + LaTeX Workshop

1. 启动 Docker，按上一节构建一次 `local/sysuthesis-tex:debian13` 镜像。已有该镜像可跳过构建。
2. 在 VS Code 中打开整个仓库文件夹，安装推荐扩展 `James-Yu.latex-workshop`，打开 `sysuthesis.tex`。
3. 保存 LaTeX 源文件即可触发 Docker 编译。首次编译也可点击编辑器右上角的 **Build LaTeX project**。看到状态栏对勾后，在主文件中按 macOS 的 `⌘⌥V` 或 Windows/Linux 的 `Ctrl+Alt+V`，在右侧打开 PDF 预览。

工作区设置通过 Docker 运行 `./make`，容器内外使用相同的项目路径。若日志出现 `spawn xelatex ENOENT`，请确认已打开仓库根目录，且选中的配方为 **Docker · XeLaTeX + Biber**。若出现 `spawn docker ENOENT`，请确认 VS Code 能在 PATH 中找到 Docker 命令。

## 从示例开始写作

| 文件 | 修改内容 |
| --- | --- |
| `sysuthesis.tex` | 中英文题目、专业、作者、导师、PDF 属性及章节顺序 |
| `body/declaration.tex` | 声明排版示例和正式 PDF 导入逻辑 |
| `body/cabstract.tex`、`body/eabstract.tex` | 两种语言的摘要和关键词 |
| `body/c01.tex` 至 `body/c03.tex` | 正文。第二章包含三线表、公式、图和交叉引用 |
| `body/refs.bib` | BibLaTeX 文献库 |
| `body/appendix.tex`、`body/thanking.tex` | 附录和致谢 |
| `sysuthesis.cls` | 页面尺寸、字体、标题、目录、图表编号与文献样式 |

新增章节时，在 `body/` 下创建 `c04.tex`，以 `\chapter{章节标题}` 开始，然后在主文件的 `\mybibliography` 前添加 `\include{body/c04}`。第二导师字段可以留空。

在正文中用 `\ucite{little1961}` 插入上标引用，也可直接用 `\cite{little1961}`。行内引用使用 `\parencite{little1961}`。latexmk 会调用 Biber，并按需重复运行 XeLaTeX。参考文献使用 GB/T 7714—2015 数字样式，按首次引用顺序编号。

## 编译排查

- 找不到中文类或文献样式时，运行 `kpsewhich ctexbook.cls` 和 `kpsewhich gb7714-2015.bbx`。若无输出，请安装相应宏包或改用 Docker。
- 引用显示为问号时，核对文献键名，检查 `build/sysuthesis.blg`，并确认 Biber 和 biblatex 来自同一套发行版。
- 更换编译环境后，可将旧的 `build/` 移到仓库外再编译。排版错误请查看 `build/sysuthesis.log` 中的首条错误。

## 许可

见 [LICENSE](LICENSE)。

# 小说原始材料与文字版

- 井上真伪《那种可能性早已料及》，东惠子译。
- [Markdown OCR 文字版](./novel/那种可能性早已料及-OCR.md)：按 PDF 页码分为 307 节，并保留地图、目录和文字稀少页面的原页图像。
- [转换记录与逐页指纹](./novel/extraction-manifest.json)。
- [转换脚本](./novel/convert_novel_pdf.py)。

文字版提取自原 PDF 自带的 OCR 层，识别错字和排版错误保留原样，尚未逐字人工校对。PDF 第 7、82 页没有可提取文字，这两页以原页图像保留。

原 PDF 为 307 页、22,296,421 字节，SHA-256：

```text
b90ed91df90a5aac770cdba60d453d9976af3c0a071ad4d684e8c5bb2576ecbe
```

[原始 PDF](../%E9%82%A3%E7%A7%8D%E5%8F%AF%E8%83%BD%E6%80%A7%E6%97%A9%E5%B7%B2%E6%96%99%E5%8F%8A%E5%8D%83%E6%9C%AC%E6%A8%B1%E6%8E%A8%E7%90%86%E6%96%87%E5%BA%9303%20%E3%81%9D%E3%81%AE%E5%8F%AF%E8%83%BD%E6%80%A7%E3%81%AF%E3%81%99%E3%81%A7%E3%81%AB%E8%80%83%E3%81%88%E3%81%9F%20%28%E4%BA%95%E4%B8%8A%E7%9C%9F%E4%BC%AA%2C%E4%B8%9C%E6%83%A0%E5%AD%90%29%20%28z-library.sk%2C%201lib.sk%2C%20z-lib.sk%29.pdf) 已存入仓库根目录，下载后的 SHA-256 与上述指纹一致。

转换需要 `pdftotext`、PyMuPDF 和 Pillow，可使用：

```bash
python3 sources/novel/convert_novel_pdf.py /path/to/source.pdf /path/to/output
```

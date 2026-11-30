# pics_for_blog

博客画廊用的图床仓库。按「年-月/板块」归档，图都是 WebP。

> 转图与生成相册页的工具拆出来放到了 [webpify](https://github.com/Nyacchan/webpify)，本仓库只存图。
>
> Co-authored-by: 雫酱 <shizuku@nyacchan.qzz.io>

## 结构

```
2026-11/
├── 照片/
├── 插画/
├── netmeme/      页面上显示为「网图 + meme」
└── _清单.md      每个板块一份，记文件名、尺寸、备注
```

三板块：**照片**、**插画**、**netmeme**（网图 + meme）。

## 本地怎么跑

图片和转换脚本在 `E:\blog素材\画廊\`，这个仓库就是那个目录本身。

1. 把图按板块丢进 `待处理/照片/ `、`待处理/插画/ `、`待处理/netmeme/ `
2. 在画廊根目录执行 `python gallery.py`
3. 脚本把图转成 WebP（宽 1600、质量 85），按**处理当天**归到 `YYYY-MM/板块/`（陈年老图也算这个月），
   往该板块的 `_清单.md` 追加一行，然后**删掉原图**
4. `git add -A && git commit -m "画廊：2026-11 新增 N 张" && git push`

原图想留着就加 `--keep`，只想看看会怎么转就加 `--dry`。

## 直链

图片走 GitHub Pages，开在 main 分支根目录：

```
https://nyacchan.github.io/pics_for_blog/2026-11/插画/20261129-234156_xxx.webp
```

博客的 `/gallery/` 页面直接引用这个地址。

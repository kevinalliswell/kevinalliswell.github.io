#!/usr/bin/env python3
"""
自动为博客文章补全分类（categories）。

规则：
  content/news/     → ["日报"]
  content/posts/work/     → ["工作"]
  content/posts/life/     → ["生活"]
  content/posts/*.md      → ["技术"]  (根目录默认)

只处理 categories 为空或缺失的文章，不会覆盖已有分类。
"""

import re
from pathlib import Path

# 路径 → 分类 映射
CATEGORY_RULES = {
    ("content", "news"): '["日报"]',
    ("content", "posts", "news"): '["日报"]',
    ("content", "posts", "work"): '["工作"]',
    ("content", "posts", "life"): '["生活"]',
}
DEFAULT_CATEGORY = '["技术"]'


def detect_category(filepath: str) -> str:
    """根据文件路径确定分类。"""
    parts = Path(filepath).parts
    if "content" in parts:
        parts = parts[parts.index("content"):]
    for prefix, category in CATEGORY_RULES.items():
        if parts[:len(prefix)] == prefix:
            return category
    return DEFAULT_CATEGORY


def needs_category_fix(content: str) -> bool:
    """检查文章是否缺少分类或分类为空。"""
    # 提取 frontmatter
    match = re.match(r"^---\r?\n(.*?)\r?\n---(?:\r?\n|$)", content, re.DOTALL)
    if not match:
        return False

    frontmatter = match.group(1)

    # 没有 categories 字段
    category_line = re.search(r"^categories:[ \t]*([^\r\n]*)", frontmatter, re.MULTILINE)
    if not category_line:
        return True

    value = category_line.group(1).split("#", 1)[0].strip()
    if value:
        return value in {"null", "~", '""', "''"} or bool(re.fullmatch(r"\[\s*\]", value))
    # 空标量与 YAML 多行列表必须区分，不能覆盖已有分类。
    for line in frontmatter[category_line.end():].splitlines():
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        return not bool(re.match(r"^\s*-\s+\S", line))
    return True


def fix_category(content: str, category: str) -> str:
    """补全或修复文章的分类。"""
    match = re.match(r"^---\r?\n(.*?)\r?\n---(?:\r?\n|$)", content, re.DOTALL)
    if not match or not needs_category_fix(content):
        return content

    frontmatter = match.group(1)
    newline = "\r\n" if content.startswith("---\r\n") else "\n"

    if re.search(r"^categories:", frontmatter, re.MULTILINE):
        # 替换空分类
        new_frontmatter = re.sub(
            r'^categories:[^\r\n]*',
            f'categories: {category}',
            frontmatter,
            flags=re.MULTILINE,
        )
    else:
        new_frontmatter = frontmatter + newline + f"categories: {category}"

    return content[:match.start(1)] + new_frontmatter + content[match.end(1):]


def main():
    fixed_files = []

    for md_file in sorted(Path("content").rglob("*.md")):
        if md_file.parts[1:2] not in [("posts",), ("news",)] or md_file.name == "_index.md":
            continue
        # Hugo leaf bundle 中的配图 prompt/outline 是资源，不是文章。
        if any((parent / "index.md").is_file() and parent / "index.md" != md_file
               for parent in md_file.parents):
            continue
        filepath = str(md_file)
        content = md_file.read_text(encoding="utf-8")

        if not needs_category_fix(content):
            continue

        category = detect_category(filepath)
        new_content = fix_category(content, category)

        if new_content != content:
            md_file.write_text(new_content, encoding="utf-8")
            fixed_files.append(f"  {filepath} → {category}")

    if fixed_files:
        print(f"Auto-categorized {len(fixed_files)} file(s):")
        for f in fixed_files:
            print(f)
    else:
        print("All posts already have categories, nothing to fix.")

    # 修改是成功结果；CI 用 git diff 判断是否需要提交，异常仍返回非零。


if __name__ == "__main__":
    main()

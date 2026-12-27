import re

from . import config


def is_bytecode(path):
    try:
        with path.open("rb") as file:
            return file.read(3) == config.LUA_BYTECODE_HEADER
    except OSError:
        return False


def read_text(path):
    for encoding in ("utf-8-sig", "utf-8"):
        try:
            return path.read_text(encoding=encoding)
        except UnicodeDecodeError:
            continue

    return None


def has_bytecode_lua():
    for path in config.GAME_DIR.rglob("*.lua"):
        if not path.is_file():
            continue

        try:
            with path.open("rb") as file:
                if file.read(3) == config.LUA_BYTECODE_HEADER:
                    return True
        except OSError:
            continue

    return False


def apply_text_patch(path, backup, description, transform):
    if not path.exists():
        print(f"⚠️ 缺少文件，跳过：{description} ({config.rel(path)})")
        return False

    if is_bytecode(path):
        print(f"⚠️ 仍是字节码，跳过：{description} ({config.rel(path)})")
        return False

    text = read_text(path)

    if text is None:
        print(f"⚠️ 不是 UTF-8 文本，跳过：{description} ({config.rel(path)})")
        return False

    new_text, status = transform(text)

    if status == "already":
        print(f"ℹ️ 已处理：{description}")
        return False

    if status == "missing":
        print(f"⚠️ 未找到预期内容，跳过：{description} ({config.rel(path)})")
        return False

    backup.save(path)
    path.write_text(new_text, encoding="utf-8")
    print(f"🔧 {description}")
    return True


def patch_version(path, backup):
    release = re.compile(r'version\.build\s*=\s*["\']RELEASE["\']')
    debug = re.compile(r'version\.build\s*=\s*["\']DEBUG["\']')

    def transform(text):
        if debug.search(text):
            return text, "already"

        if not release.search(text):
            return text, "missing"

        return release.sub('version.build = "DEBUG"', text, count=1), "changed"

    return apply_text_patch(path, backup, "开启 DEBUG 模式", transform)


def patch_conf(path, backup):
    console_true = re.compile(r"(\bt\.console\s*=\s*)true\b")
    console_false = re.compile(r"(\bt\.console\s*=\s*)false\b")

    def transform(text):
        if console_true.search(text):
            return console_true.sub(r"\1false", text, count=1), "changed"

        if console_false.search(text):
            return text, "already"

        return text, "missing"

    return apply_text_patch(path, backup, "关闭游戏自带控制台", transform)


def patch_main(path, backup):
    loop = re.compile(
        r"(?P<indent>[ \t]*)while true do[ \t]*\r?\n(?P<inner>[ \t]*)love\.event\.pump\(\)"
    )

    def transform(text):
        if "if LLDEBUGGER then" in text:
            return text, "already"

        match = loop.search(text)

        if not match:
            return text, "missing"

        indent = match.group("indent")
        injection = (
            f"{indent}if LLDEBUGGER then\n"
            f"{indent}\tLLDEBUGGER.start()\n"
            f"{indent}end\n\n"
        )

        return text[: match.start()] + injection + text[match.start():], "changed"

    return apply_text_patch(path, backup, "开启报错自动断点（main.lua）", transform)


def patch_systems(path, backup):
    target = 'if coroutine.status(store.level.co) == "dead" or error ~= nil then'
    patched = 'if coroutine.status(store.level.co) == "dead" or not success then'

    def transform(text):
        if patched in text:
            return text, "already"

        if target not in text:
            return text, "missing"

        return text.replace(target, patched, 1), "changed"

    return apply_text_patch(path, backup, "开启报错自动断点（systems.lua）", transform)

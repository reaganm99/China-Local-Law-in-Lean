# 欢迎贡献地方性法规

从[地区表](README.md)选择家乡。优先为只有施行日期的市、州增加第一条具体规则。只贡献一条也很有帮助。

- **补原文或校勘**　请附上法规全名、制定机关、版本、条款项和官方原文链接。可通过 [Issues](https://github.com/reaganm99/China-Local-Law-in-Lean/issues/new) 提交。
- **写 Lean**　参考[浙江省婚假规定](LocalLaw/浙江省/本级/浙江省婚假规定.lean)和[配套记录](LocalLaw/浙江省/本级/浙江省婚假规定.json)。省级放入 `LocalLaw/省级全称/本级/`，市、州放入 `LocalLaw/省级全称/市州全称/`。手写文件以法规全称命名。先贴中文条文，节选须注明，再写适用条件、例外、定义、具名定理和边界测试。JSON 的 text 与注释原文保持一致。每条只登记一次。
- **补充数值规则**　先看当地的 `数值规则.json`。已列条号可在逐部编写的模型中扩展并移除对应批量记录，保留原有测试。补充同一法规的其他条号时，可直接新增同名 Lean 和 JSON 文件。地区的 `数值规则.lean` 由脚本生成，请勿直接修改。
- **更新进度**　安装 Lean 4.24.0 与 Python 3.9+ 后执行以下两步。脚本会重建目录页、施行日期模块、总入口和首页。请通过 Pull Request 提交源文件及生成文件。主页文字在 `scripts/home.md` 修改。

```sh
python3 -B scripts/refresh.py --verify
python3 -B scripts/refresh.py --check
```

若目录缺少某件地方性法规，请先附正式公布文本和制定机关信息。全国性法律、行政法规和政府规章不进入本库。版本与统计口径见 [SCOPE.md](SCOPE.md)。

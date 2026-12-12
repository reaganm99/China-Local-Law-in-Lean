# 巴音郭楞蒙古自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 14 件合计 **530 条**，0 件条数待核。已开始 5 件，含 37 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd)

按索引 2025-04-16 公布版本，2025-04-16 施行。

> 第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2)

索引公布日 2026-08-20。

> 第三十五条　本条例自2026年10月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例](原文/巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd) | 72 | [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 31 条 · 分句条件义务](条文补录601.lean#L14) · [第 40 条 · 条件义务](条文补录401.lean#L15) · [44](巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 50 条 · 过半数](条文补录101.lean#L26) · [第 54 条 · 日数余量](条文补录001.lean#L27) · [第 58 条 · 日数余量](条文补录001.lean#L40) · [第 64 条 · 日数余量](条文补录001.lean#L54) · [第 65 条 · 条件义务](条文补录401.lean#L28) · [第 66 条 · 条件义务](条文补录401.lean#L41) · [第 68 条 · 条件义务](条文补录401.lean#L54) · [第 72 条 · 施行日](条文补录001.lean#L67) |
| [巴音郭楞蒙古自治州人民代表大会议事规则](原文/巴音郭楞蒙古自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b560b6b21e4) | 62 | [第 6 条 · 比例下限](条文补录101.lean#L40) · [第 11 条 · 过半数](条文补录101.lean#L53) · [第 13 条 · 过半数](条文补录101.lean#L67) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 18 条 · 条件义务](条文补录401.lean#L67) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L82) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 条件义务](条文补录401.lean#L80) · [第 50 条 · 条件义务](条文补录401.lean#L93) · [第 52 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 条件义务](条文补录401.lean#L106) · [第 54 条 · 义务](行为规范001.lean#L12) · [第 59 条 · 过半数](条文补录101.lean#L93) |
| [巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例](原文/巴音郭楞蒙古自治州博斯腾湖水生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017699a319d72d11) | 26 | [第 7 条 · 义务](行为规范001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L30) · [第 12 条 · 并列五项任务](条文补录1101.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L34) · [第 14 条 · 义务](行为规范001.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 24 条 · 罚款区间](数值规则.lean#L11) |
| [巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例](原文/巴音郭楞蒙古自治州塔里木胡杨国家级自然保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f221a975f0246) | 19 | [第 4 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 义务与禁止](条文补录601.lean#L27) · [第 18 条 · 条件许可行为](条文补录901.lean#L38) |
| [巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例](原文/巴音郭楞蒙古自治州巴音布鲁克羊保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a32384f052b2) | 35 | [35](施行日期.lean#L1) |
| [巴音郭楞蒙古自治州农田防护林建设保护条例](原文/巴音郭楞蒙古自治州农田防护林建设保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881eb1c9a957a5) | 17 | — |
| [巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定](原文/巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8) | 10 | — |
| [巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例](原文/巴音郭楞蒙古自治州库尔勒香梨产业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a82c0e17c2015) | 45 | — |
| [巴音郭楞蒙古自治州文化旅游促进条例](原文/巴音郭楞蒙古自治州文化旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b53b70457685e) | 33 | — |
| [巴音郭楞蒙古自治州燃气管理条例](原文/巴音郭楞蒙古自治州燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03) | 48 | — |
| [巴音郭楞蒙古自治州物业管理办法](原文/巴音郭楞蒙古自治州物业管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008) | 38 | — |
| [巴音郭楞蒙古自治州红枣产业促进条例](原文/巴音郭楞蒙古自治州红枣产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a82496ade66a4) | 38 | — |
| [库尔勒市城区养犬管理条例](原文/库尔勒市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc) | 47 | — |
| [开都河流域生态环境保护条例](原文/开都河流域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9c3170a00a61) | 40 | — |

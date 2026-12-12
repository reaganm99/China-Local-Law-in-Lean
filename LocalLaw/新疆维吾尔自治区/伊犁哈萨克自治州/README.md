# 伊犁哈萨克自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 14 件合计 **523 条**，2 件条数待核。已开始 3 件，含 27 条规则和 1 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [伊犁哈萨克自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908)

按索引 2025-04-11 公布版本，2025-05-01 施行。

> 第三十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [伊犁哈萨克自治州民宿管理与促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437)

索引公布日 2024-12-31。

> 第二十六条　本条例自2025年2月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250201 day

theorem boundary : ¬ started 20250131 ∧ started 20250201 := by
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
| [伊犁哈萨克自治州人民代表大会及其常务委员会立法条例](原文/伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908) | 50 | [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 13 条 · 分句条件义务](条文补录601.lean#L14) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 分句条件义务](条文补录601.lean#L27) · [第 25 条 · 分句条件义务](条文补录601.lean#L40) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [36](伊犁哈萨克自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 过半数](条文补录101.lean#L41) · [第 42 条 · 及时办理](条文补录1201.lean#L13) · [第 43 条 · 义务](行为规范001.lean#L19) · [第 46 条 · 日数余量](条文补录001.lean#L14) · [第 48 条 · 分句条件义务](条文补录601.lean#L53) |
| [伊犁哈萨克自治州人民代表大会议事规则](原文/伊犁哈萨克自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3) | 62 | [第 6 条 · 比例下限](条文补录101.lean#L57) · [第 12 条 · 过半数](条文补录101.lean#L70) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 条件许可行为](条文补录901.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 40 条 · 数量下限](条文补录101.lean#L83) · [第 46 条 · 条件义务](条文补录401.lean#L41) · [第 52 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 55 条 · 条件义务](条文补录401.lean#L67) · [第 56 条 · 义务](行为规范001.lean#L12) · [第 60 条 · 过半数](条文补录101.lean#L95) · [第 61 条 · 主体权利行使](条文补录901.lean#L51) |
| [伊犁哈萨克自治州民宿管理与促进条例](原文/伊犁哈萨克自治州民宿管理与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ad11c4c6437) | 26 | [26](施行日期.lean#L1) |
| [伊犁哈萨克自治州乡村清洁条例](原文/伊犁哈萨克自治州乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc7fb7a821ee) | 41 | — |
| [伊犁哈萨克自治州伊犁马保护与利用条例](原文/伊犁哈萨克自治州伊犁马保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d6b89173021c) | 27 | — |
| [伊犁哈萨克自治州全域旅游促进条例](原文/伊犁哈萨克自治州全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b) | 63 | — |
| [伊犁哈萨克自治州各民族交往交流交融促进条例](原文/伊犁哈萨克自治州各民族交往交流交融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cec8d60225d7e) | 19 | — |
| [伊犁哈萨克自治州新疆黑蜂遗传资源保护条例](原文/伊犁哈萨克自治州新疆黑蜂遗传资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6) | 31 | — |
| [伊犁哈萨克自治州渔业资源保护条例](原文/伊犁哈萨克自治州渔业资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba) | 38 | — |
| [伊犁哈萨克自治州绿化管理条例](原文/伊犁哈萨克自治州绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172fe334a8d206c) | 37 | — |
| [伊犁哈萨克自治州野生果林资源保护条例](原文/伊犁哈萨克自治州野生果林资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e186383341) | 24 | — |
| [伊犁哈萨克自治州饮用水水源保护条例](原文/伊犁哈萨克自治州饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb94c151743b) | 24 | — |
| [伊犁河谷生态环境保护条例](原文/伊犁河谷生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48) | 58 | — |
| [吉木乃县萨吾尔山冰川水资源保护区域管理条例](原文/吉木乃县萨吾尔山冰川水资源保护区域管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1d81e5201558) | 待核 | — |
| [塔城市河流生态保护条例](原文/塔城市河流生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df301860c7f0b3c4c99) | 待核 | — |
| [库鲁斯台草原生态保护条例](原文/库鲁斯台草原生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d85201879e4f5f4c68f3) | 23 | — |

# 昌吉回族自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 19 件合计 **687 条**，0 件条数待核。已开始 7 件，含 33 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [昌吉回族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c)

按索引 2025-04-30 公布版本，2025-05-01 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [昌吉回族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a)

索引公布日 2026-10-30。

> 第二十八条　本条例自2026年11月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [昌吉回族自治州人民代表大会及其常务委员会立法条例](原文/昌吉回族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c) | 68 | [第 8 条 · 义务](行为规范001.lean#L12) · [第 23 条 · 日数余量](条文补录001.lean#L14) · [39](昌吉回族自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 45 条 · 日数余量](条文补录001.lean#L27) · [第 49 条 · 日数余量](条文补录001.lean#L40) · [第 63 条 · 义务](行为规范001.lean#L16) · [第 64 条 · 日数余量](条文补录001.lean#L54) · [第 65 条 · 义务](行为规范001.lean#L20) |
| [昌吉回族自治州人民代表大会议事规则](原文/昌吉回族自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544) | 83 | [第 5 条 · 义务](行为规范001.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L31) · [第 31 条 · 义务](行为规范001.lean#L35) · [第 70 条 · 义务](行为规范001.lean#L39) · [第 83 条 · 施行日](条文补录001.lean#L67) |
| [昌吉回族自治州全民参与公益活动条例](原文/昌吉回族自治州全民参与公益活动条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9b0b4087bc5) | 33 | [第 9 条 · 义务](行为规范001.lean#L46) · [第 15 条 · 任一情形](条文补录001.lean#L80) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 义务](行为规范001.lean#L58) · [第 26 条 · 义务](行为规范001.lean#L62) · [第 28 条 · 义务](行为规范001.lean#L66) · [第 33 条 · 施行日](条文补录001.lean#L98) |
| [昌吉回族自治州北庭故城遗址保护条例](原文/昌吉回族自治州北庭故城遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d2450c95770a) | 27 | [第 7 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 义务](行为规范001.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 义务](行为规范001.lean#L85) · [第 24 条 · 罚款区间](数值规则.lean#L11) |
| [昌吉回族自治州城乡规划条例](原文/昌吉回族自治州城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e) | 58 | [第 15 条 · 日数余量](条文补录001.lean#L111) · [第 16 条 · 日数余量](条文补录001.lean#L125) · [第 18 条 · 义务](行为规范001.lean#L92) · [第 32 条 · 期限余量](数值规则.lean#L24) · [第 35 条 · 义务](行为规范001.lean#L96) · [第 36 条 · 任一情形](条文补录001.lean#L140) · [第 40 条 · 义务](行为规范001.lean#L100) |
| [昌吉回族自治州天山天池风景名胜区保护管理条例](原文/昌吉回族自治州天山天池风景名胜区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a33235825305) | 29 | [第 14 条 · 义务](行为规范001.lean#L107) · [第 21 条 · 禁止行为](条文补录001.lean#L156) |
| [昌吉回族自治州文明行为促进条例](原文/昌吉回族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a9dc11ce562a) | 28 | [28](施行日期.lean#L1) |
| [昌吉回族自治州优质农产品生产条例](原文/昌吉回族自治州优质农产品生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f81fc601ebd) | 24 | — |
| [昌吉回族自治州促进农作物种子产业发展条例](原文/昌吉回族自治州促进农作物种子产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019155a273b30c67) | 22 | — |
| [昌吉回族自治州全域旅游促进条例](原文/昌吉回族自治州全域旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc) | 58 | — |
| [昌吉回族自治州地下水保护管理条例](原文/昌吉回族自治州地下水保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9261538ae) | 24 | — |
| [昌吉回族自治州城乡人居环境绿化条例](原文/昌吉回族自治州城乡人居环境绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff) | 43 | — |
| [昌吉回族自治州城乡容貌和环境卫生治理条例](原文/昌吉回族自治州城乡容貌和环境卫生治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ba74f43c0e2a) | 46 | — |
| [昌吉回族自治州居住区公共服务配套设施建设管理条例](原文/昌吉回族自治州居住区公共服务配套设施建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0a101994cdd545d0091) | 25 | — |
| [昌吉回族自治州居家养老服务条例](原文/昌吉回族自治州居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197cefa52d847d7) | 27 | — |
| [昌吉回族自治州居民燃气安全管理条例](原文/昌吉回族自治州居民燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4) | 23 | — |
| [昌吉回族自治州平安建设促进条例](原文/昌吉回族自治州平安建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53) | 25 | — |
| [昌吉回族自治州煤矿安全智能化建设促进条例](原文/昌吉回族自治州煤矿安全智能化建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6) | 17 | — |
| [江布拉克景区保护管理条例](原文/江布拉克景区保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95) | 27 | — |

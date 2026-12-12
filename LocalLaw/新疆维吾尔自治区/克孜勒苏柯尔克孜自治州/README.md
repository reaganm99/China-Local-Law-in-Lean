# 克孜勒苏柯尔克孜自治州地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **330 条**，0 件条数待核。已开始 3 件，含 32 条规则和 2 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758)

按索引 2025-04-23 公布版本，2025-05-01 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13)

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

### [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c)

索引公布日 2026-06-10。

> 第十七条　本条例自2026年7月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例](原文/克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758) | 67 | [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 日数余量](条文补录001.lean#L29) · [第 25 条 · 分句条件义务](条文补录601.lean#L14) · [第 32 条 · 条件许可行为](条文补录901.lean#L25) · [35](克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例.lean#L13) · [第 42 条 · 日数余量](条文补录001.lean#L42) · [第 43 条 · 条件义务](条文补录401.lean#L15) · [第 49 条 · 日数余量](条文补录001.lean#L55) · [第 51 条 · 阶段义务](条文补录501.lean#L15) · [第 56 条 · 过半数](条文补录101.lean#L13) · [第 60 条 · 日数余量](条文补录001.lean#L69) · [第 61 条 · 义务](行为规范001.lean#L12) · [第 62 条 · 条件义务](条文补录401.lean#L28) |
| [克孜勒苏柯尔克孜自治州人民代表大会议事规则](原文/克孜勒苏柯尔克孜自治州人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5) | 63 | [第 5 条 · 比例下限](条文补录101.lean#L26) · [第 10 条 · 过半数](条文补录101.lean#L40) · [第 12 条 · 过半数](条文补录101.lean#L54) · [第 14 条 · 过半数](条文补录101.lean#L82) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 条件许可行为](条文补录901.lean#L38) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 数量上限](条文补录101.lean#L101) · [第 38 条 · 主体许可行为](条文补录901.lean#L51) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 49 条 · 条件义务](条文补录401.lean#L67) · [第 51 条 · 主体许可行为](条文补录901.lean#L64) · [第 52 条 · 条件义务](条文补录401.lean#L80) · [第 53 条 · 义务](行为规范001.lean#L19) · [第 57 条 · 过半数](条文补录101.lean#L114) · [第 63 条 · 施行日](条文补录001.lean#L82) |
| [克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例](原文/克孜勒苏柯尔克孜自治州防范和治理拖欠中小企业款项和农民工工资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3aa108f1424c) | 17 | [17](施行日期.lean#L1) |
| [克孜勒苏柯尔克孜自治州乡村环境治理条例](原文/克孜勒苏柯尔克孜自治州乡村环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176999c0d132cf2) | 41 | — |
| [克孜勒苏柯尔克孜自治州城市供热管理条例](原文/克孜勒苏柯尔克孜自治州城市供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181835a53bb01835a5fb29d00da) | 40 | — |
| [克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例](原文/克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e) | 21 | — |
| [克孜勒苏柯尔克孜自治州燃气管理条例](原文/克孜勒苏柯尔克孜自治州燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fae908621e) | 23 | — |
| [克孜勒苏柯尔克孜自治州绿色矿山建设促进条例](原文/克孜勒苏柯尔克孜自治州绿色矿山建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191bc99f0256f05) | 26 | — |
| [克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例](原文/克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904) | 21 | — |
| [克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定](原文/克孜勒苏柯尔克孜自治州餐饮服务业环境污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019402418b392069) | 11 | — |

# 凉山彝族自治州地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **468 条**，0 件条数待核。已开始 5 件，含 32 条规则和 2 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [凉山彝族自治州立法条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa)

按索引 2017-06-16 公布版本，2017-06-16 施行。

> 第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作委员会应当将法规草案发送相关领域的人大代表、县市人民代表大会常务委员会以及有关部门、组织和专家征求意见。

[第 35 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](凉山彝族自治州立法条例.lean#L13)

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

### [凉山彝族自治州电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8)

索引公布日 2026-09-29。

> 第三十二条　本条例自2026年12月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [凉山彝族自治州立法条例](原文/凉山彝族自治州立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa) | 52 | [第 7 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 直接负责事项](条文补录801.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 23 条 · 过半数](条文补录101.lean#L25) · [第 24 条 · 条件义务](条文补录401.lean#L41) · [第 31 条 · 条件义务](条文补录401.lean#L54) · [第 33 条 · 阶段义务](条文补录501.lean#L28) · [35](凉山彝族自治州立法条例.lean#L13) · [第 43 条 · 条件义务](条文补录401.lean#L67) · [第 44 条 · 日数余量](条文补录001.lean#L27) · [第 45 条 · 分句条件义务](条文补录601.lean#L27) · [第 46 条 · 任一情形](条文补录001.lean#L44) · [第 49 条 · 阶段义务](条文补录501.lean#L41) |
| [凉山彝族自治州民族团结进步条例](原文/凉山彝族自治州民族团结进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017567c91f2f32ec) | 31 | [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L24) · [第 31 条 · 施行日](条文补录001.lean#L14) |
| [凉山彝族自治州电动自行车管理条例](原文/凉山彝族自治州电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570bb6354cc8) | 32 | [32](施行日期.lean#L1) |
| [凉山彝族自治州禁毒条例](原文/凉山彝族自治州禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7d440aa8243a) | 43 | [第 9 条 · 义务](行为规范001.lean#L31) · [第 10 条 · 义务](行为规范001.lean#L35) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 未满周岁](条文补录101.lean#L13) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 职责分工事项](条文补录801.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L39) · [第 36 条 · 义务](行为规范001.lean#L43) · [第 40 条 · 义务](行为规范001.lean#L47) |
| [凉山彝族自治州艾滋病防治条例](原文/凉山彝族自治州艾滋病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3) | 33 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 21 条 · 直接负责事项](条文补录801.lean#L56) |
| [凉山彝族自治州中医药保护条例](原文/凉山彝族自治州中医药保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38) | 29 | — |
| [凉山彝族自治州优化营商环境条例](原文/凉山彝族自治州优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c0ec4e7b51) | 29 | — |
| [凉山彝族自治州城市市容和环境卫生管理条例](原文/凉山彝族自治州城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041f74a0a4eef) | 60 | — |
| [凉山彝族自治州安宁河流域保护条例](原文/凉山彝族自治州安宁河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7827e3e0a75) | 70 | — |
| [凉山彝族自治州文明行为促进条例](原文/凉山彝族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5) | 37 | — |
| [凉山彝族自治州森林草原防灭火条例](原文/凉山彝族自治州森林草原防灭火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b3408dbb24b3) | 52 | — |

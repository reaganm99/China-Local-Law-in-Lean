# 内江市地方性法规

[返回四川省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **375 条**，0 件条数待核。已开始 11 件，含 48 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [内江市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c)

按索引 2025-04-03 公布版本，2025-04-03 施行。

> 第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 47 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](内江市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [内江市石窟石刻保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47)

索引公布日 2026-07-30。

> 第二十八条　本条例自2026年10月1日起施行。

[第 28 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [内江市人民代表大会及其常务委员会立法条例](原文/内江市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c) | 74 | [第 7 条 · 义务](行为规范001.lean#L12) · [第 32 条 · 过半数](条文补录101.lean#L13) · [47](内江市人民代表大会及其常务委员会立法条例.lean#L13) · [第 51 条 · 过半数](条文补录101.lean#L26) · [第 56 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 日数余量](条文补录001.lean#L27) |
| [内江市优化营商环境条例](原文/内江市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8) | 36 | [第 36 条 · 施行日](条文补录001.lean#L40) |
| [内江市城区农贸市场管理条例](原文/内江市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9) | 26 | [第 6 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 数量下限](条文补录101.lean#L39) · [第 19 条 · 义务](行为规范001.lean#L23) · [第 23 条 · 罚款区间](条文补录001.lean#L53) · [第 24 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 施行日](条文补录001.lean#L68) |
| [内江市城市园林绿化条例](原文/内江市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9) | 23 | [第 4 条 · 工作日数余量](条文补录001.lean#L81) · [第 7 条 · 比例下限](条文补录101.lean#L59) · [第 14 条 · 比例下限](条文补录101.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L30) · [第 18 条 · 义务](行为规范001.lean#L34) · [第 20 条 · 罚款区间](数值规则.lean#L24) · [第 23 条 · 施行日](条文补录001.lean#L95) |
| [内江市城市市容和环境卫生管理条例](原文/内江市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L39) · [第 8 条 · 义务](行为规范001.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L45) · [第 26 条 · 罚款区间](条文补录001.lean#L108) · [第 27 条 · 罚款区间](条文补录001.lean#L121) · [第 28 条 · 罚款区间](数值规则.lean#L41) · [第 30 条 · 罚款区间](条文补录001.lean#L134) · [第 31 条 · 罚款区间](条文补录001.lean#L147) · [第 34 条 · 施行日](条文补录001.lean#L160) |
| [内江市文明行为促进条例](原文/内江市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dda84c36d2000) | 28 | [第 11 条 · 义务](行为规范001.lean#L52) · [第 28 条 · 施行日](条文补录001.lean#L173) |
| [内江市海绵城市建设管理条例](原文/内江市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01890b941e896b42) | 29 | [第 18 条 · 义务](行为规范001.lean#L59) · [第 20 条 · 分项义务](条文补录301.lean#L55) · [第 22 条 · 分项禁止](条文补录301.lean#L73) · [第 29 条 · 施行日](条文补录001.lean#L186) |
| [内江市甜城湖保护条例](原文/内江市甜城湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0429757a4551d) | 31 | [第 27 条 · 分项禁止](条文补录301.lean#L14) |
| [内江市生活垃圾管理条例](原文/内江市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0429757370f67) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 10 条 · 义务](行为规范001.lean#L66) · [第 13 条 · 义务](行为规范001.lean#L70) · [第 14 条 · 禁止](行为规范001.lean#L74) · [第 23 条 · 分项义务](条文补录301.lean#L111) · [第 26 条 · 分项义务](条文补录301.lean#L133) · [第 27 条 · 分项义务](条文补录301.lean#L156) · [第 30 条 · 罚款区间](条文补录001.lean#L199) · [第 31 条 · 罚款区间](数值规则.lean#L54) · [第 32 条 · 任一情形](条文补录001.lean#L214) |
| [内江市石窟石刻保护条例](原文/内江市石窟石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428e4d130f47) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L177) · [第 18 条 · 禁止行为](条文补录001.lean#L230) · [第 19 条 · 禁止行为](条文补录001.lean#L248) · [第 26 条 · 罚款上限](条文补录101.lean#L93) · [28](施行日期.lean#L1) |
| [内江市违法建设治理条例](原文/内江市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209) | 31 | [第 7 条 · 禁止](行为规范001.lean#L81) · [第 11 条 · 义务](行为规范001.lean#L85) · [第 24 条 · 数量下限](条文补录101.lean#L104) · [第 27 条 · 罚款区间](数值规则.lean#L67) · [第 31 条 · 施行日](条文补录001.lean#L268) |

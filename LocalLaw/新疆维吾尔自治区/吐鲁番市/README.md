# 吐鲁番市地方性法规

[返回新疆维吾尔自治区](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **368 条**，0 件条数待核。已开始 12 件，含 49 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吐鲁番市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a)

按索引 2024-10-10 公布版本，2024-10-10 施行。

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等，在报纸或者其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吐鲁番市制定地方性法规条例.lean#L13)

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

### [吐鲁番市百里风区公路极端天气防范应对规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64)

索引公布日 2025-10-23。

> 第十九条　本规定自2025年12月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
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
| [吐鲁番市制定地方性法规条例](原文/吐鲁番市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a) | 68 | [第 10 条 · 义务](行为规范001.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L92) · [43](吐鲁番市制定地方性法规条例.lean#L13) · [第 62 条 · 日数余量](条文补录001.lean#L14) |
| [吐鲁番市人民代表大会议事规则](原文/吐鲁番市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d) | 62 | [第 6 条 · 比例下限](条文补录101.lean#L13) · [第 12 条 · 过半数](条文补录101.lean#L26) · [第 14 条 · 过半数](条文补录101.lean#L39) · [第 33 条 · 数量上限](条文补录101.lean#L54) · [第 40 条 · 数量下限](条文补录101.lean#L65) · [第 56 条 · 义务](行为规范001.lean#L12) · [第 60 条 · 过半数](条文补录101.lean#L77) |
| [吐鲁番市地下水资源保护条例](原文/吐鲁番市地下水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50) | 23 | [第 11 条 · 义务](行为规范001.lean#L33) · [第 12 条 · 义务](行为规范001.lean#L37) · [第 23 条 · 施行日](条文补录001.lean#L29) |
| [吐鲁番市城乡环境卫生管理条例](原文/吐鲁番市城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062) | 31 | [第 18 条 · 禁止](行为规范001.lean#L44) · [第 20 条 · 义务](行为规范001.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L56) · [第 27 条 · 义务](行为规范001.lean#L60) · [第 28 条 · 罚款区间](条文补录001.lean#L42) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 施行日](条文补录001.lean#L55) |
| [吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定](原文/吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031) | 11 | [第 5 条 · 义务](行为规范001.lean#L67) · [第 8 条 · 义务](行为规范001.lean#L71) · [第 9 条 · 罚款区间](数值规则.lean#L24) · [第 11 条 · 施行日](条文补录001.lean#L68) |
| [吐鲁番市大风灾害防御条例](原文/吐鲁番市大风灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed) | 17 | [第 17 条 · 施行日](条文补录001.lean#L81) |
| [吐鲁番市婚丧事宜移风易俗规定](原文/吐鲁番市婚丧事宜移风易俗规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf) | 12 | [第 8 条 · 义务](行为规范001.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L82) · [第 12 条 · 施行日](条文补录001.lean#L94) |
| [吐鲁番市文明行为促进条例](原文/吐鲁番市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d) | 43 | [第 9 条 · 义务](行为规范001.lean#L89) · [第 17 条 · 义务](行为规范001.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L97) · [第 27 条 · 义务](行为规范001.lean#L101) · [第 33 条 · 罚款区间](条文补录001.lean#L107) · [第 35 条 · 罚款区间](条文补录001.lean#L120) · [第 36 条 · 罚款区间](数值规则.lean#L37) · [第 37 条 · 罚款区间](条文补录001.lean#L133) · [第 38 条 · 任一情形](条文补录001.lean#L146) · [第 43 条 · 施行日](条文补录001.lean#L162) |
| [吐鲁番市林木保护管理条例](原文/吐鲁番市林木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa) | 29 | [第 24 条 · 倍数罚款](条文补录101.lean#L105) · [第 29 条 · 施行日](条文补录001.lean#L175) |
| [吐鲁番市百里风区公路极端天气防范应对规定](原文/吐鲁番市百里风区公路极端天气防范应对规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64) | 19 | [第 4 条 · 义务](行为规范001.lean#L108) · [第 10 条 · 任一情形](条文补录001.lean#L188) · [第 12 条 · 义务](行为规范001.lean#L112) · [第 17 条 · 义务](行为规范001.lean#L116) · [19](施行日期.lean#L1) |
| [吐鲁番市艾丁湖湿地保护条例](原文/吐鲁番市艾丁湖湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8) | 21 | [第 8 条 · 义务](行为规范001.lean#L123) · [第 9 条 · 义务](行为规范001.lean#L127) · [第 10 条 · 义务](行为规范001.lean#L131) · [第 11 条 · 禁止行为](条文补录001.lean#L204) · [第 12 条 · 义务](行为规范001.lean#L135) · [第 18 条 · 义务](行为规范001.lean#L139) · [第 21 条 · 施行日](条文补录001.lean#L224) |
| [吐鲁番市葡萄干质量管理条例](原文/吐鲁番市葡萄干质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774) | 32 | [第 5 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 数量下限](条文补录101.lean#L120) · [第 15 条 · 数量下限](条文补录101.lean#L136) · [第 18 条 · 数量下限](条文补录101.lean#L153) |

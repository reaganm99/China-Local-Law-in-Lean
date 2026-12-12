# 湘潭市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **478 条**，0 件条数待核。已开始 14 件，含 45 条规则和 10 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [湘潭市人民代表大会及其常务委员会制定地方性法规条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07)

按索引 2018-04-18 公布版本，2018-06-01 施行。

> 第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案、法规草案修改稿及其起草、修改的说明等通过《湘潭日报》、湘潭人大网等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 28 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](湘潭市人民代表大会及其常务委员会制定地方性法规条例.lean#L13)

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

### [湘潭市烟花爆竹管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75)

索引公布日 2026-08-28。

> 第十七条　本规定自2026年9月1日起施行。

[第 17 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [湘潭市人民代表大会及其常务委员会制定地方性法规条例](原文/湘潭市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07) | 51 | [28](湘潭市人民代表大会及其常务委员会制定地方性法规条例.lean#L13) · [第 45 条 · 日数余量](条文补录001.lean#L45) |
| [湘潭市中小学校园餐管理若干规定](原文/湘潭市中小学校园餐管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87cb28116a63) | 14 | [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 14 条 · 施行日](条文补录001.lean#L32) |
| [湘潭市促进科技成果转化若干规定](原文/湘潭市促进科技成果转化若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc) | 9 | [第 9 条 · 施行日](条文补录001.lean#L59) |
| [湘潭市历史建筑和历史文化街区保护条例](原文/湘潭市历史建筑和历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3) | 43 | [第 15 条 · 期限余量](数值规则.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L72) · [第 41 条 · 罚款区间](条文补录001.lean#L88) |
| [湘潭市城市绿化条例](原文/湘潭市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9) | 46 | [第 42 条 · 罚款区间](数值规则.lean#L27) |
| [湘潭市大气污染防治若干规定](原文/湘潭市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0b20346cc3de5) | 16 | [第 2 条 · 日数余量](条文补录001.lean#L101) · [第 4 条 · 期限余量](数值规则.lean#L42) · [第 7 条 · 罚款区间](条文补录001.lean#L115) · [第 8 条 · 罚款区间](条文补录001.lean#L131) · [第 9 条 · 罚款区间](条文补录001.lean#L146) · [第 10 条 · 罚款区间](条文补录001.lean#L161) · [第 11 条 · 罚款区间](条文补录001.lean#L181) · [第 12 条 · 罚款区间](条文补录001.lean#L195) · [第 13 条 · 罚款区间](条文补录001.lean#L209) · [第 14 条 · 工作日数余量](条文补录001.lean#L226) · [第 16 条 · 施行日](条文补录001.lean#L242) |
| [湘潭市实施《湖南省韶山风景名胜区条例》办法](原文/湘潭市实施《湖南省韶山风景名胜区条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f) | 23 | [第 17 条 · 禁止行为](条文补录001.lean#L255) · [第 19 条 · 罚款区间](数值规则.lean#L56) · [第 20 条 · 罚款区间](条文补录001.lean#L278) · [第 21 条 · 任一情形](条文补录001.lean#L300) · [第 23 条 · 施行日](条文补录001.lean#L318) |
| [湘潭市居家养老服务若干规定](原文/湘潭市居家养老服务若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7) | 20 | [第 20 条 · 施行日](条文补录001.lean#L331) |
| [湘潭市机动车停车管理若干规定](原文/湘潭市机动车停车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db00191ee70553962ad) | 15 | [第 5 条 · 罚款区间](条文补录001.lean#L344) · [第 7 条 · 工作日数余量](条文补录001.lean#L360) · [第 9 条 · 罚款区间](条文补录001.lean#L373) · [第 11 条 · 罚款区间](数值规则.lean#L69) · [第 13 条 · 罚款区间](条文补录001.lean#L394) · [第 15 条 · 施行日](条文补录001.lean#L409) |
| [湘潭市村庄规划建设管理条例](原文/湘潭市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651) | 35 | [第 12 条 · 期限余量](数值规则.lean#L87) · [第 19 条 · 工作日数余量](条文补录001.lean#L422) · [第 20 条 · 工作日数余量](条文补录001.lean#L436) · [第 23 条 · 禁止行为](条文补录001.lean#L452) · [第 27 条 · 任一情形](条文补录001.lean#L468) · [第 28 条 · 任一情形](条文补录001.lean#L487) · [第 35 条 · 施行日](条文补录001.lean#L507) |
| [湘潭市烟花爆竹管理若干规定](原文/湘潭市烟花爆竹管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a441ba9d6c75) | 17 | [第 9 条 · 罚款区间](条文补录001.lean#L520) · [17](施行日期.lean#L1) |
| [湘潭市爱国卫生条例](原文/湘潭市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801) | 39 | [第 36 条 · 罚款区间](条文补录001.lean#L536) · [第 37 条 · 罚款区间](数值规则.lean#L101) · [第 38 条 · 罚款区间](条文补录001.lean#L550) · [第 39 条 · 施行日](条文补录001.lean#L564) |
| [湘潭市电梯安全管理条例](原文/湘潭市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72) | 19 | [第 7 条 · 罚款区间](条文补录001.lean#L577) · [第 9 条 · 罚款区间](条文补录001.lean#L595) · [第 11 条 · 期限余量](数值规则.lean#L115) · [第 12 条 · 罚款区间](条文补录001.lean#L620) · [第 14 条 · 罚款区间](条文补录001.lean#L639) · [第 16 条 · 罚款区间](条文补录001.lean#L658) · [第 19 条 · 施行日](条文补录001.lean#L674) |
| [湘潭市韶山灌区工程管护条例](原文/湘潭市韶山灌区工程管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848) | 35 | [第 23 条 · 禁止行为](条文补录001.lean#L687) · [第 31 条 · 罚款区间](数值规则.lean#L128) · [第 33 条 · 罚款区间](条文补录001.lean#L706) |
| [湘潭市住宅小区电动车充电和停放安全管理若干规定](原文/湘潭市住宅小区电动车充电和停放安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c) | 8 | — |
| [湘潭市平安建设条例](原文/湘潭市平安建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a) | 50 | — |
| [湘潭市文明行为促进条例](原文/湘潭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c) | 38 | — |

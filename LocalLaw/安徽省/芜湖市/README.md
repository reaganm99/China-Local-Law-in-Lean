# 芜湖市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **490 条**，0 件条数待核。已开始 14 件，含 40 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [芜湖市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf)

2018年10月31日通过，2018年11月23日安徽省人大常委会批准。

> 第二十二条  电梯维护保养单位应当建立二十四小时值班制度，接到乘客被困电梯报告后，应当在规定时间内到达现场实施救援。电梯位于市区的，应当在三十分钟内到达现场；电梯位于其他区域的，应当在一小时内到达现场。

[第 22 条 · 到场救援时限 · 查看 Lean 形式化](芜湖市电梯安全管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def arrivesOnTime (elapsedSeconds : Nat) (inUrbanArea : Bool) : Prop :=
  elapsedSeconds ≤ (if inUrbanArea then 1800 else 3600)

theorem between_deadlines_iff_outside_urban_area (elapsedSeconds : Nat) (inUrbanArea : Bool)
    (afterUrbanDeadline : 1800 < elapsedSeconds) (withinOutsideDeadline : elapsedSeconds ≤ 3600) :
    arrivesOnTime elapsedSeconds inUrbanArea ↔ inUrbanArea = false := by
  cases inUrbanArea <;> simp [arrivesOnTime, withinOutsideDeadline] <;> omega

example : arrivesOnTime 1800 true := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 1801 true := by unfold arrivesOnTime; decide
example : arrivesOnTime 3600 false := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 3601 false := by unfold arrivesOnTime; decide
```

</details>

### [芜湖市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5)

索引公布日 2026-01-13。

> 第二十九条　本条例自2026年7月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [芜湖市电梯安全管理条例](原文/芜湖市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf) | 35 | [第 16 条 · 禁止行为](条文补录001.lean#L464) · [22](芜湖市电梯安全管理条例.lean#L16) · [第 28 条 · 罚款区间](条文补录001.lean#L487) · [第 31 条 · 罚款区间](条文补录001.lean#L500) · [第 32 条 · 罚款区间](条文补录001.lean#L513) |
| [芜湖市人民代表大会及其常务委员会立法程序规定](原文/芜湖市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c61fcb06ec) | 32 | [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 日数余量](条文补录001.lean#L14) · [第 32 条 · 施行日](条文补录001.lean#L28) |
| [芜湖市优化营商环境条例](原文/芜湖市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c) | 34 | [第 8 条 · 期限余量](数值规则.lean#L24) · [第 34 条 · 施行日](条文补录001.lean#L41) |
| [芜湖市养犬管理条例](原文/芜湖市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba) | 40 | [第 14 条 · 工作日数余量](条文补录001.lean#L54) · [第 22 条 · 期限余量](数值规则.lean#L39) · [第 28 条 · 罚款区间](条文补录001.lean#L69) · [第 29 条 · 任一情形](条文补录001.lean#L83) · [第 30 条 · 罚款区间](条文补录001.lean#L99) · [第 31 条 · 任一情形](条文补录001.lean#L112) · [第 33 条 · 罚款区间](条文补录001.lean#L128) |
| [芜湖市城市管理条例](原文/芜湖市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78) | 40 | [第 20 条 · 期限余量](数值规则.lean#L53) · [第 31 条 · 罚款区间](条文补录001.lean#L141) · [第 32 条 · 罚款区间](条文补录001.lean#L154) · [第 33 条 · 罚款区间](条文补录001.lean#L169) · [第 36 条 · 罚款区间](条文补录001.lean#L183) · [第 40 条 · 施行日](条文补录001.lean#L196) |
| [芜湖市建筑垃圾管理条例](原文/芜湖市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f) | 32 | [第 14 条 · 禁止行为](条文补录001.lean#L209) · [第 18 条 · 禁止行为](条文补录001.lean#L225) · [第 26 条 · 罚款区间](条文补录001.lean#L241) · [第 27 条 · 罚款区间](数值规则.lean#L68) · [第 28 条 · 罚款区间](条文补录001.lean#L256) |
| [芜湖市房屋使用安全管理条例](原文/芜湖市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5) | 29 | [第 22 条 · 罚款区间](条文补录001.lean#L270) · [第 23 条 · 罚款区间](条文补录001.lean#L284) · [第 24 条 · 罚款区间](条文补录001.lean#L297) · [第 25 条 · 罚款区间](条文补录001.lean#L310) · [29](施行日期.lean#L1) |
| [芜湖市河道管理条例](原文/芜湖市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60) | 25 | [第 25 条 · 施行日](条文补录001.lean#L323) |
| [芜湖市海绵城市建设管理条例](原文/芜湖市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc) | 26 | [第 21 条 · 罚款区间](条文补录001.lean#L336) · [第 22 条 · 罚款区间](数值规则.lean#L82) · [第 26 条 · 施行日](条文补录001.lean#L352) |
| [芜湖市烟花爆竹燃放管理条例](原文/芜湖市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1) | 16 | [第 12 条 · 期限余量](数值规则.lean#L98) |
| [芜湖市爱国卫生条例](原文/芜湖市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2) | 23 | [第 23 条 · 施行日](条文补录001.lean#L365) |
| [芜湖市瓶装燃气管理条例](原文/芜湖市瓶装燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d) | 36 | [第 15 条 · 禁止行为](条文补录001.lean#L378) · [第 18 条 · 禁止行为](条文补录001.lean#L402) · [第 29 条 · 罚款区间](数值规则.lean#L112) · [第 31 条 · 罚款区间](条文补录001.lean#L421) |
| [芜湖市生活垃圾分类管理条例](原文/芜湖市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c) | 23 | [第 18 条 · 罚款区间](条文补录001.lean#L435) · [第 19 条 · 罚款区间](条文补录001.lean#L448) · [第 20 条 · 罚款区间](数值规则.lean#L125) |
| [芜湖铁画保护和发展条例](原文/芜湖铁画保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead) | 40 | [第 33 条 · 禁止行为](条文补录001.lean#L526) · [第 40 条 · 施行日](条文补录001.lean#L542) |
| [芜湖市居家养老服务条例](原文/芜湖市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d) | 30 | — |
| [芜湖市文明行为促进条例](原文/芜湖市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14) | 29 | — |

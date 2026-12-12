# 泰州市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **22 件**。其中 22 件合计 **970 条**，0 件条数待核。已开始 20 件，含 82 条规则和 4 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [泰州市托育服务条例](https://tzrd.taizhou.gov.cn/dflf/dfxfgtl/art/2024/art_69c5b2908f2c4c7d890fb881eea8c0c8.html)

2024年10月29日通过，2024年11月28日江苏省人大常委会批准。

> 第二十二条　托育机构收费应当区分不同托育机构的性质、服务类型，实行政府指导价和市场调节价。
> 公办托育机构的基本服务费实行政府指导价管理。社会力量举办的普惠托育机构的基本服务费，按照国家有关规定，由托育机构与政府以合同约定的方式合理确定具体收费标准，或者实行政府指导价管理。营利性民办托育机构收费实行市场调节价，由托育机构自主决定。
> 托育机构预先收取费用的，应当在托育服务合同中约定；按照小时收取费用的，不得一次性收取超过六十个小时的费用；按照周期收取费用的，不得一次性收取时间跨度超过三个月的费用。幼儿园开设托班提供托育服务的，可以按照学期收取费用。
> 市场监督管理部门应当加强对托育服务收费的监督和管理。

[第 22 条 · 第三款 · 查看 Lean 形式化](泰州市托育服务条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Basis where
  | hourly (hours : Nat)
  | periodic (months : Nat)
  | term

def withinLimit (kindergarten : Bool) : Basis → Prop
  | .hourly hours => hours ≤ 60
  | .periodic months => months ≤ 3
  | .term => kindergarten = true

def meets (agreed kindergarten : Bool) (basis : Basis) : Prop :=
  agreed = true ∧ withinLimit kindergarten basis

theorem payment_iff (agreed kindergarten : Bool) (h m : Nat) :
    (60 < h → ¬ meets agreed kindergarten (.hourly h)) ∧
    (3 < m → ¬ meets agreed kindergarten (.periodic m)) ∧
    (meets agreed kindergarten .term ↔ agreed = true ∧ kindergarten = true) := by
  simp [meets, withinLimit]
  omega

example : meets true false (.hourly 60) ∧ meets true false (.periodic 3) := by
  simp [meets, withinLimit]
example : ¬ meets true false .term ∧ ¬ meets false true .term ∧ meets true true .term := by
  simp [meets, withinLimit]
```

</details>

### [泰州市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca)

索引公布日 2026-01-26。

> 第三十七条　本条例自2026年3月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [泰州市托育服务条例](原文/泰州市托育服务条例.md) | [法源](https://tzrd.taizhou.gov.cn/dflf/dfxfgtl/art/2024/art_69c5b2908f2c4c7d890fb881eea8c0c8.html) | 46 | [22](泰州市托育服务条例.lean#L16) |
| [泰州市优化营商环境条例](原文/泰州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f) | 59 | [第 10 条 · 工作日数余量](条文补录001.lean#L14) · [第 27 条 · 期限余量](数值规则.lean#L11) |
| [泰州市住宅物业管理条例](原文/泰州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9) | 67 | [第 12 条 · 日数余量](条文补录001.lean#L31) · [第 13 条 · 日数余量](条文补录001.lean#L47) · [第 16 条 · 任一情形](条文补录001.lean#L63) · [第 22 条 · 日数余量](条文补录001.lean#L81) · [第 25 条 · 日数余量](条文补录001.lean#L96) · [第 28 条 · 期限余量](数值规则.lean#L27) · [第 33 条 · 日数余量](条文补录001.lean#L111) · [第 55 条 · 工作日数余量](条文补录001.lean#L126) · [第 61 条 · 任一情形](条文补录001.lean#L148) · [第 62 条 · 任一情形](条文补录001.lean#L166) · [第 63 条 · 罚款区间](条文补录001.lean#L185) |
| [泰州市全民健身条例](原文/泰州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L42) |
| [泰州市养老服务条例](原文/泰州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412) | 53 | [第 10 条 · 日数余量](条文补录001.lean#L210) · [第 35 条 · 禁止行为](条文补录001.lean#L226) · [第 50 条 · 罚款区间](数值规则.lean#L55) · [第 53 条 · 施行日](条文补录001.lean#L244) |
| [泰州市农业面源污染防治条例](原文/泰州市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07) | 39 | [第 37 条 · 罚款区间](数值规则.lean#L69) |
| [泰州市制定地方性法规条例](原文/泰州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c) | 78 | [第 14 条 · 日数余量](条文补录001.lean#L257) · [第 58 条 · 期限余量](数值规则.lean#L82) · [第 61 条 · 工作日数余量](条文补录001.lean#L272) |
| [泰州市历史文化名城名镇保护条例](原文/泰州市历史文化名城名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421) | 55 | [第 17 条 · 期限余量](数值规则.lean#L96) · [第 25 条 · 禁止行为](条文补录001.lean#L287) · [第 48 条 · 罚款区间](条文补录001.lean#L305) · [第 49 条 · 罚款区间](条文补录001.lean#L322) · [第 50 条 · 罚款区间](条文补录001.lean#L339) · [第 51 条 · 罚款区间](条文补录001.lean#L352) |
| [泰州市垛田保护条例](原文/泰州市垛田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L110) · [第 27 条 · 罚款区间](条文补录001.lean#L365) |
| [泰州市城市快速路管理条例](原文/泰州市城市快速路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b) | 17 | [第 7 条 · 禁止行为](条文补录001.lean#L383) · [第 13 条 · 罚款区间](条文补录001.lean#L400) · [第 15 条 · 罚款区间](数值规则.lean#L123) · [第 17 条 · 施行日](条文补录001.lean#L415) |
| [泰州市市区烟花爆竹燃放管理条例](原文/泰州市市区烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a) | 22 | [第 17 条 · 罚款区间](条文补录001.lean#L428) · [第 18 条 · 罚款区间](条文补录001.lean#L445) · [第 19 条 · 罚款区间](数值规则.lean#L137) |
| [泰州市房屋安全管理条例](原文/泰州市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79) | 48 | [第 21 条 · 期限余量](数值规则.lean#L150) · [第 36 条 · 罚款区间](条文补录001.lean#L460) · [第 37 条 · 罚款区间](条文补录001.lean#L473) · [第 38 条 · 罚款区间](条文补录001.lean#L486) · [第 39 条 · 罚款区间](条文补录001.lean#L500) · [第 40 条 · 罚款区间](条文补录001.lean#L513) · [第 41 条 · 罚款区间](条文补录001.lean#L526) · [第 42 条 · 罚款区间](条文补录001.lean#L539) · [第 43 条 · 罚款区间](条文补录001.lean#L552) |
| [泰州市文明行为条例](原文/泰州市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566) | 54 | [第 46 条 · 罚款区间](条文补录001.lean#L565) · [第 47 条 · 罚款区间](数值规则.lean#L163) · [第 48 条 · 罚款区间](条文补录001.lean#L578) · [第 49 条 · 罚款区间](条文补录001.lean#L591) |
| [泰州市水环境保护条例](原文/泰州市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39) | 40 | [第 29 条 · 罚款区间](条文补录001.lean#L611) · [第 30 条 · 任一情形](条文补录001.lean#L624) · [第 31 条 · 罚款区间](条文补录001.lean#L643) · [第 32 条 · 罚款区间](数值规则.lean#L176) · [第 33 条 · 罚款区间](条文补录001.lean#L656) · [第 34 条 · 罚款区间](条文补录001.lean#L672) · [第 35 条 · 罚款区间](条文补录001.lean#L686) · [第 36 条 · 罚款区间](条文补录001.lean#L700) |
| [泰州市消防条例](原文/泰州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f) | 40 | [第 32 条 · 罚款区间](条文补录001.lean#L713) · [第 33 条 · 罚款区间](条文补录001.lean#L726) · [第 34 条 · 罚款区间](数值规则.lean#L189) · [第 35 条 · 罚款区间](条文补录001.lean#L739) · [第 36 条 · 罚款区间](条文补录001.lean#L752) |
| [泰州市献血条例](原文/泰州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932) | 35 | [第 24 条 · 任一情形](条文补录001.lean#L765) |
| [泰州市电力保护条例](原文/泰州市电力保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0) | 43 | [第 23 条 · 期限余量](数值规则.lean#L202) · [第 34 条 · 罚款区间](条文补录001.lean#L785) · [第 35 条 · 罚款区间](条文补录001.lean#L798) |
| [泰州市电梯安全管理条例](原文/泰州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c) | 39 | [第 15 条 · 日数余量](条文补录001.lean#L811) · [第 21 条 · 日数余量](条文补录001.lean#L826) · [第 23 条 · 任一情形](条文补录001.lean#L841) · [第 24 条 · 期限余量](数值规则.lean#L218) · [第 33 条 · 罚款区间](条文补录001.lean#L858) · [第 34 条 · 罚款区间](条文补录001.lean#L871) · [第 35 条 · 罚款区间](条文补录001.lean#L884) · [第 36 条 · 罚款区间](条文补录001.lean#L897) · [第 39 条 · 施行日](条文补录001.lean#L914) |
| [泰州市知识产权促进和保护条例](原文/泰州市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca) | 37 | [37](施行日期.lean#L1) |
| [泰州市绿化条例](原文/泰州市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc) | 45 | [第 24 条 · 任一情形](条文补录001.lean#L927) · [第 25 条 · 工作日数余量](条文补录001.lean#L946) · [第 30 条 · 工作日数余量](条文补录001.lean#L961) · [第 35 条 · 罚款区间](条文补录001.lean#L976) · [第 36 条 · 任一情形](条文补录001.lean#L990) · [第 38 条 · 罚款区间](条文补录001.lean#L1005) · [第 39 条 · 罚款区间](条文补录001.lean#L1018) · [第 40 条 · 罚款区间](数值规则.lean#L231) |
| [泰州市标准化条例](原文/泰州市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8) | 43 | — |
| [泰州市河长制工作条例](原文/泰州市河长制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26) | 33 | — |

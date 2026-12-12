# 连云港市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **1,091 条**，0 件条数待核。已开始 21 件，含 20 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [连云港市住宅小区装饰装修管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202401/t20240130_1191769.shtml)

2023年12月29日通过，2024年1月12日江苏省人大常委会批准。

> 第十六条　禁止在十二时至十四时、十九时至次日八时以及法定休息日、节假日、中考日、高考日在住宅小区内进行产生噪声的装饰装修活动。法律、法规另有规定的除外。
> 在其他时间进行装饰装修活动的，应当采取有效措施，避免或者减轻对周围居民造成噪声污染。

[第 16 条 · 第一款 · 查看 Lean 形式化](连云港市住宅小区装饰装修管理条例.lean#L17)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def restricted (fullDay : Bool) (minute : Nat) : Prop :=
  fullDay = true ∨ (12 * 60 ≤ minute ∧ minute < 14 * 60) ∨
    19 * 60 ≤ minute ∨ minute < 8 * 60

theorem outside_iff (fullDay : Bool) (minute : Nat) :
    ¬ restricted fullDay minute ↔
      fullDay = false ∧ ((480 ≤ minute ∧ minute < 720) ∨ (840 ≤ minute ∧ minute < 1140)) := by
  cases fullDay <;> simp [restricted] <;> omega

example : restricted false 479 ∧ ¬ restricted false 480 := by unfold restricted; decide
example : restricted false 720 ∧ ¬ restricted false 840 := by unfold restricted; decide
example : restricted false 1140 ∧ restricted true 840 := by unfold restricted; decide
```

</details>

### [连云港市知识产权保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32)

索引公布日 2026-10-16。

> 第四十八条　本条例自2026年11月1日起施行。

[第 48 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [连云港市住宅小区装饰装修管理条例](原文/连云港市住宅小区装饰装修管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202401/t20240130_1191769.shtml) | 29 | [16](连云港市住宅小区装饰装修管理条例.lean#L17) |
| [连云港市东海水晶产业发展促进条例](原文/连云港市东海水晶产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65) | 55 | [第 51 条 · 罚款区间](数值规则.lean#L11) |
| [连云港市乡村清洁条例](原文/连云港市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c) | 30 | [第 28 条 · 罚款区间](数值规则.lean#L25) |
| [连云港市优化营商环境条例](原文/连云港市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bdc0bdc4c6e) | 57 | [第 24 条 · 期限余量](数值规则.lean#L38) |
| [连云港市养犬管理条例](原文/连云港市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b) | 47 | [第 12 条 · 期限余量](数值规则.lean#L53) |
| [连云港市养老服务促进条例](原文/连云港市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279) | 62 | [第 59 条 · 罚款区间](数值规则.lean#L67) |
| [连云港市农贸市场管理条例](原文/连云港市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca) | 31 | [第 28 条 · 罚款区间](数值规则.lean#L80) |
| [连云港市地方立法条例](原文/连云港市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b) | 77 | [第 64 条 · 期限余量](数值规则.lean#L93) |
| [连云港市市容和环境卫生管理条例](原文/连云港市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08510fe8011db) | 51 | [第 46 条 · 罚款区间](数值规则.lean#L106) |
| [连云港市文明行为促进条例](原文/连云港市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626) | 42 | [第 37 条 · 罚款区间](数值规则.lean#L119) |
| [连云港市旅游促进条例](原文/连云港市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8) | 54 | [第 51 条 · 罚款区间](数值规则.lean#L132) |
| [连云港市海岛保护条例](原文/连云港市海岛保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cad1f8b444221) | 37 | [第 28 条 · 期限余量](数值规则.lean#L146) |
| [连云港市海洋牧场管理条例](原文/连云港市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dff9fb1943cc) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L163) |
| [连云港市消防条例](原文/连云港市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874) | 47 | [第 44 条 · 罚款区间](数值规则.lean#L176) |
| [连云港市滨海湿地保护条例](原文/连云港市滨海湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L189) |
| [连云港市献血条例](原文/连云港市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847) | 40 | [第 36 条 · 罚款区间](数值规则.lean#L202) |
| [连云港市生活垃圾分类管理条例](原文/连云港市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7) | 44 | [第 40 条 · 罚款区间](数值规则.lean#L218) |
| [连云港市电梯安全管理条例](原文/连云港市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67) | 43 | [第 25 条 · 期限余量](数值规则.lean#L233) |
| [连云港市知识产权保护和促进条例](原文/连云港市知识产权保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32) | 48 | [48](施行日期.lean#L1) |
| [连云港市石刻保护条例](原文/连云港市石刻保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd) | 25 | [第 23 条 · 罚款区间](数值规则.lean#L248) |
| [连云港市集中式饮用水水源保护条例](原文/连云港市集中式饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac) | 54 | [第 48 条 · 罚款区间](数值规则.lean#L264) |
| [连云港市残疾人保障条例](原文/连云港市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7) | 46 | — |
| [连云港市河长制工作条例](原文/连云港市河长制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851) | 41 | — |
| [连云港石化产业基地高质量发展条例](原文/连云港石化产业基地高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616) | 44 | — |

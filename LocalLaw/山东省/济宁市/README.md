# 济宁市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **984 条**，0 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [济宁市古树名木保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0)

国家库镜像公布日 2019-06-05，施行日 2019-07-01。

> 第十六条　古树名木主管部门应当加强对古树名木养护技术规范的宣传和培训，指导养护人按照养护技术规范对古树名木进行养护，无偿提供技术服务。
> 古树名木主管部门应当加强对日常养护工作的巡查和监督检查，实行定期监测，组织对古树名木的专业养护和管理，对古树名木每年至少组织一次检查，发现病虫害或者其他生长异常情况时，应当及时救治和复壮。

[第 16 条 · 古树名木检查 · 查看 Lean 形式化](济宁市古树名木保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [济宁市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f)

索引公布日 2026-07-24。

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
| [济宁市古树名木保护条例](原文/济宁市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0) | 33 | [16](济宁市古树名木保护条例.lean#L12) |
| [济宁市养犬管理条例](原文/济宁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9) | 48 | [第 11 条 · 期限余量](数值规则.lean#L11) |
| [济宁市农村人居环境治理条例](原文/济宁市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb) | 49 | [第 36 条 · 罚款区间](数值规则.lean#L30) |
| [济宁市制定地方性法规条例](原文/济宁市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c641090710) | 62 | [第 56 条 · 期限余量](数值规则.lean#L44) |
| [济宁市城市绿化条例](原文/济宁市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c) | 51 | [第 44 条 · 罚款区间](数值规则.lean#L59) |
| [济宁市城镇容貌和环境卫生管理条例](原文/济宁市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836) | 68 | [第 47 条 · 罚款区间](数值规则.lean#L72) |
| [济宁市大气污染防治条例](原文/济宁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e44c2c5f36) | 30 | [第 29 条 · 罚款区间](数值规则.lean#L86) |
| [济宁市大运河文化遗产保护条例](原文/济宁市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f) | 28 | [28](施行日期.lean#L1) |
| [济宁市客运出租汽车管理若干规定](原文/济宁市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019153dd66c40480) | 10 | [第 9 条 · 罚款区间](数值规则.lean#L99) |
| [济宁市文明行为促进条例](原文/济宁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996) | 52 | [第 9 条 · 罚款区间](数值规则.lean#L113) |
| [济宁市智慧城市促进条例](原文/济宁市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d) | 74 | [第 69 条 · 罚款区间](数值规则.lean#L134) |
| [济宁市水环境保护条例](原文/济宁市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a) | 71 | [第 69 条 · 罚款区间](数值规则.lean#L147) |
| [济宁市湿地保护条例](原文/济宁市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35777f6709e2) | 31 | [第 26 条 · 期限余量](数值规则.lean#L160) |
| [济宁市烟花爆竹燃放管理条例](原文/济宁市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9) | 20 | [第 15 条 · 罚款区间](数值规则.lean#L173) |
| [济宁市物业管理条例](原文/济宁市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def527b018e073de3aa5210) | 67 | [第 19 条 · 期限余量](数值规则.lean#L187) |
| [济宁市电梯安全条例](原文/济宁市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L201) |
| [济宁市优化营商环境条例](原文/济宁市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132) | 57 | — |
| [济宁市大运河岸线保护管理条例](原文/济宁市大运河岸线保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117) | 36 | — |
| [济宁市文物保护条例](原文/济宁市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67) | 33 | — |
| [济宁市泗河保护管理条例](原文/济宁市泗河保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854) | 41 | — |
| [济宁市消防条例](原文/济宁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4) | 41 | — |
| [济宁市节约用水条例](原文/济宁市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11b80b450fd) | 28 | — |
| [济宁市鱼台大米保护管理条例](原文/济宁市鱼台大米保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c2087d21ce) | 16 | — |

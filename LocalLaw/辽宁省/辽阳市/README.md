# 辽阳市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **489 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [辽阳市学前教育条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5)

国家库镜像公布日 2019-05-15，施行日 2019-05-15。

> 第十七条　幼儿园应当按照幼儿园教职工配备标准配备保育教育人员。
> 幼儿园教职工应当具备国家和省、市规定的任职条件或者取得相应的职业资格。
> 幼儿园教职工应当经具备资质的医疗卫生机构健康检查，取得健康合格证后，方可上岗。
> 幼儿园教职工每年应当至少进行一次健康检查。

[第 17 条 · 教职工年度健康检查 · 查看 Lean 形式化](辽阳市学前教育条例.lean#L12)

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

### [辽阳市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9)

索引公布日 2025-04-24。

> 第三十条　本条例自2025年5月1日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250501 day

theorem boundary : ¬ started 20250430 ∧ started 20250501 := by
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
| [辽阳市学前教育条例](原文/辽阳市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd935ea377eb5) | 25 | [17](辽阳市学前教育条例.lean#L12) |
| [辽阳市不可移动文物保护条例](原文/辽阳市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dd92fcdd67e8d) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L11) |
| [辽阳市历史文化名城保护条例](原文/辽阳市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e) | 38 | [第 32 条 · 罚款区间](数值规则.lean#L25) |
| [辽阳市城乡规划条例](原文/辽阳市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c) | 64 | [第 40 条 · 期限余量](数值规则.lean#L38) |
| [辽阳市城市市容和环境卫生管理条例](原文/辽阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164834192b80214) | 41 | [第 17 条 · 罚款区间](数值规则.lean#L52) |
| [辽阳市旅游促进条例](原文/辽阳市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196d399360196f25fad1e10f9) | 30 | [30](施行日期.lean#L1) |
| [辽阳市汤河水库饮用水水源保护条例](原文/辽阳市汤河水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba84de4a71056) | 31 | [第 29 条 · 罚款区间](数值规则.lean#L66) |
| [辽阳市生活垃圾分类管理条例](原文/辽阳市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc) | 44 | [第 38 条 · 罚款区间](数值规则.lean#L81) |
| [辽阳市人民代表大会及其常务委员会立法条例](原文/辽阳市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c) | 80 | — |
| [辽阳市优化营商环境条例](原文/辽阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164833b538a0185) | 24 | — |
| [辽阳市文明行为促进条例](原文/辽阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083) | 37 | — |
| [辽阳市民营经济发展促进条例](原文/辽阳市民营经济发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61bf9acb27b6) | 39 | — |

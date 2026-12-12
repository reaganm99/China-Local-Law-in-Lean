# 淮北市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **592 条**，0 件条数待核。已开始 12 件，含 11 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [淮北市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c)

国家库镜像公布日 2018-12-07，施行日 2019-01-01。

> 第四十四条　维护保养单位接到电梯困人故障报告或者事故通知后，维护保养人员应当及时抵达现场实施救援，市区抵达时间不超过三十分钟，其他地区一般不超过一小时。
> 现场救援完成后，维护保养单位应当对电梯进行检修，排除故障。

[第 44 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮北市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的市区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide
```

</details>

### [淮北市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9)

索引公布日 2026-01-05。

> 第三十二条　本条例自2026年3月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [淮北市电梯安全条例](原文/淮北市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c) | 56 | [44](淮北市电梯安全条例.lean#L13) |
| [淮北市人民代表大会及其常务委员会立法程序规定](原文/淮北市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663) | 37 | [第 28 条 · 期限余量](数值规则.lean#L11) |
| [淮北市住宅小区物业管理条例](原文/淮北市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688) | 45 | [第 11 条 · 期限余量](数值规则.lean#L24) |
| [淮北市城乡规划条例](原文/淮北市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b) | 56 | [第 29 条 · 期限余量](数值规则.lean#L39) |
| [淮北市城镇排水管理条例](原文/淮北市城镇排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200) | 39 | [第 15 条 · 期限余量](数值规则.lean#L52) |
| [淮北市建筑装饰装修管理条例](原文/淮北市建筑装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c) | 30 | [第 26 条 · 罚款区间](数值规则.lean#L66) |
| [淮北市户外广告和牌匾标识管理条例](原文/淮北市户外广告和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98) | 37 | [第 18 条 · 期限余量](数值规则.lean#L81) |
| [淮北市文明行为促进条例](原文/淮北市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d) | 36 | [第 32 条 · 罚款区间](数值规则.lean#L94) |
| [淮北市燃放烟花爆竹管理条例](原文/淮北市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4) | 18 | [第 14 条 · 罚款区间](数值规则.lean#L107) |
| [淮北市科技创新促进条例](原文/淮北市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9) | 32 | [32](施行日期.lean#L1) |
| [淮北市绿化条例](原文/淮北市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe) | 45 | [第 41 条 · 罚款区间](数值规则.lean#L120) |
| [淮北市非机动车管理条例](原文/淮北市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9) | 26 | [第 10 条 · 期限余量](数值规则.lean#L133) |
| [淮北市优化营商环境条例](原文/淮北市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071) | 36 | — |
| [淮北市居家养老服务条例](原文/淮北市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd) | 35 | — |
| [淮北市淮海战役红色资源保护条例](原文/淮北市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd) | 44 | — |
| [淮北市爱国卫生条例](原文/淮北市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc) | 20 | — |

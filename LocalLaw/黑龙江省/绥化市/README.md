# 绥化市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **458 条**，0 件条数待核。已开始 11 件，含 10 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [绥化市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3)

国家库镜像公布日 2023-11-15，施行日 2024-01-01。

> 第十六条　居民住宅小区内，在不影响消防安全、道路通行的前提下，依照《中华人民共和国民法典》第二百七十八条规定，经业主大会同意后，可以在业主共有的道路或者其他场地上施划停车位，供业主有偿或者无偿使用。收取费用的，计费方式、收费标准、收益分配和管理等事项由业主大会决定。利用业主共有部分产生的停车服务收入，在扣除合理成本后，属于业主共有。
> 依法取得居民住宅小区规划外停车位经营管理资格的人应当以合理的方式向业主公开停车位经营、收益以及收益分配等情况，且每年不少于一次向业主大会、业主委员会报告，并及时答复业主提出的询问。

[第 16 条 · 停车经营报告 · 查看 Lean 形式化](绥化市机动车停车管理条例.lean#L12)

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

### [绥化市安肇新河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e)

索引公布日 2026-05-21。

> 第三十八条　本条例自2026年9月1日起施行。

[第 38 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [绥化市机动车停车管理条例](原文/绥化市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3) | 44 | [16](绥化市机动车停车管理条例.lean#L12) |
| [绥化市中小学校校园周边环境管理条例](原文/绥化市中小学校校园周边环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6) | 44 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [绥化市人民代表大会及其常务委员会立法条例](原文/绥化市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79) | 93 | [第 72 条 · 期限余量](数值规则.lean#L24) |
| [绥化市保护松花江新发饮用水水源规定](原文/绥化市保护松花江新发饮用水水源规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L38) |
| [绥化市城市供水用水管理条例](原文/绥化市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9) | 42 | [第 27 条 · 期限余量](数值规则.lean#L51) |
| [绥化市城市公园条例](原文/绥化市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163) | 38 | [第 36 条 · 罚款区间](数值规则.lean#L65) |
| [绥化市城市市容和环境卫生管理条例](原文/绥化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff) | 55 | [第 52 条 · 罚款区间](数值规则.lean#L78) |
| [绥化市安肇新河流域水污染防治条例](原文/绥化市安肇新河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e) | 38 | [38](施行日期.lean#L1) |
| [绥化市小型农田水利设施建设与管护条例](原文/绥化市小型农田水利设施建设与管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f) | 25 | [第 17 条 · 期限余量](数值规则.lean#L92) |
| [绥化市规模以下畜禽养殖污染防治条例](原文/绥化市规模以下畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014) | 24 | [第 20 条 · 罚款区间](数值规则.lean#L107) |
| [绥化市餐厨废弃物管理条例](原文/绥化市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c) | 33 | [第 30 条 · 罚款区间](数值规则.lean#L121) |

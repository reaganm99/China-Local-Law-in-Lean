# 宜春市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **434 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [宜春市城区农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a)

2022年10月28日通过，2022年11月25日江西省人大常委会批准，2022年12月7日公布，2023年1月1日施行。

> 第九条（节录）
> （三）按照步行十五分钟便民生活圈、服务半径一千至一千五百米的标准规划建设，新建农贸市场经营面积不少于一千平方米。

[第 9 条 · 第（三）项（节录） · 查看 Lean 形式化](宜春市城区农贸市场管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只核对本项中的经营面积门槛。用有理数记录平方米，可表示不足整平方米的面积。
步行生活圈、服务半径及其他选址条件另行核对。 -/
def MeetsOperatingAreaRequirement (isNew : Bool) (squareMetres : Rat) : Prop :=
  isNew = true → 1000 ≤ squareMetres

theorem new_market_meets_area_requirement (squareMetres : Rat) :
    MeetsOperatingAreaRequirement true squareMetres ↔ 1000 ≤ squareMetres := by
  simp [MeetsOperatingAreaRequirement]

example : MeetsOperatingAreaRequirement true 1000 := by
  rw [new_market_meets_area_requirement]
  decide
example : ¬ MeetsOperatingAreaRequirement true (1999 / 2) := by
  rw [new_market_meets_area_requirement]
  decide +kernel
example : MeetsOperatingAreaRequirement false (1999 / 2) := by
  simp [MeetsOperatingAreaRequirement]
```

</details>

### [宜春市居民住宅区消防安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11)

索引公布日 2026-04-09。

> 第十三条　本规定自2026年5月1日起施行。

[第 13 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [宜春市城区农贸市场管理条例](原文/宜春市城区农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a) | 33 | [9](宜春市城区农贸市场管理条例.lean#L13) |
| [宜春市住宅物业管理条例](原文/宜春市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb) | 62 | [第 20 条 · 期限余量](数值规则.lean#L11) |
| [宜春市四方井水库饮用水水源保护条例](原文/宜春市四方井水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L26) |
| [宜春市城市市容和环境卫生管理条例](原文/宜春市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586) | 48 | [第 35 条 · 罚款区间](数值规则.lean#L39) |
| [宜春市居民住宅区消防安全管理若干规定](原文/宜春市居民住宅区消防安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11) | 13 | [13](施行日期.lean#L1) |
| [宜春市文明行为促进条例](原文/宜春市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c) | 38 | [第 35 条 · 罚款区间](数值规则.lean#L52) |
| [宜春市温汤地热水资源保护条例](原文/宜春市温汤地热水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a0ba44109a9) | 35 | [第 30 条 · 罚款区间](数值规则.lean#L65) |
| [宜春市生活垃圾分类管理条例](原文/宜春市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L78) |
| [宜春市立法条例](原文/宜春市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7) | 60 | [第 41 条 · 期限余量](数值规则.lean#L91) |
| [江西武功山风景名胜区——宜春明月山景区条例](原文/江西武功山风景名胜区——宜春明月山景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L104) |
| [宜春市爱国卫生条例](原文/宜春市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1) | 32 | — |

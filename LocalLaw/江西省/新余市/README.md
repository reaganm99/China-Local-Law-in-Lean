# 新余市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **374 条**，0 件条数待核。已开始 11 件，含 40 条规则和 8 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [新余市颐养之家条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7)

2021年5月7日通过，2021年6月2日江西省人大常委会批准，2021年6月15日公布，2021年7月1日施行。

> 第十二条（节录）
> 没有配置电梯的，所在楼层不能高于二层。

[第 12 条 · 第二句（节录） · 查看 Lean 形式化](新余市颐养之家条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入是设施所在的楼层编号。这里只核对未配置电梯时的楼层上限，
条文第一句的出入、活动、通风、采光和消防安全条件仍需另行审查。 -/
def MeetsFloorRequirement (hasElevator : Bool) (floor : Int) : Prop :=
  hasElevator = false → floor ≤ 2

theorem without_elevator_meets_floor_requirement (floor : Int) :
    MeetsFloorRequirement false floor ↔ floor ≤ 2 := by
  simp [MeetsFloorRequirement]

example : MeetsFloorRequirement false 2 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : ¬ MeetsFloorRequirement false 3 := by
  rw [without_elevator_meets_floor_requirement]
  decide
example : MeetsFloorRequirement true 3 := by simp [MeetsFloorRequirement]
```

</details>

### [新余市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070)

索引公布日 2025-10-11。

> 第三十四条　本条例自2026年1月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [新余市颐养之家条例](原文/新余市颐养之家条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7) | 30 | [12](新余市颐养之家条例.lean#L13) · [第 30 条 · 施行日](条文补录001.lean#L529) |
| [新余市仙女湖水体保护条例](原文/新余市仙女湖水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13) | 39 | [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 禁止行为](条文补录001.lean#L32) · [第 29 条 · 任一情形](条文补录001.lean#L47) · [第 30 条 · 罚款区间](数值规则.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L64) · [第 32 条 · 罚款区间](条文补录001.lean#L85) · [第 33 条 · 罚款区间](条文补录001.lean#L101) · [第 34 条 · 罚款区间](条文补录001.lean#L115) · [第 37 条 · 罚款区间](条文补录001.lean#L128) · [第 39 条 · 施行日](条文补录001.lean#L141) |
| [新余市养犬管理条例](原文/新余市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070) | 34 | [第 15 条 · 工作日数余量](条文补录001.lean#L154) · [第 18 条 · 日数余量](条文补录001.lean#L178) · [第 27 条 · 日数余量](条文补录001.lean#L191) · [第 30 条 · 罚款区间](条文补录001.lean#L205) · [34](施行日期.lean#L1) |
| [新余市农村房屋建设管理条例](原文/新余市农村房屋建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e) | 37 | [第 12 条 · 任一情形](条文补录001.lean#L221) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 31 条 · 罚款区间](条文补录001.lean#L245) |
| [新余市城乡供水一体化管理条例](原文/新余市城乡供水一体化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77) | 24 | [第 19 条 · 禁止行为](条文补录001.lean#L258) · [第 21 条 · 任一情形](条文补录001.lean#L277) · [第 24 条 · 施行日](条文补录001.lean#L292) |
| [新余市孔目江水体保护条例](原文/新余市孔目江水体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d) | 39 | [第 15 条 · 禁止行为](条文补录001.lean#L305) · [第 16 条 · 禁止行为](条文补录001.lean#L327) · [第 21 条 · 禁止行为](条文补录001.lean#L343) · [第 22 条 · 禁止行为](条文补录001.lean#L360) · [第 24 条 · 禁止行为](条文补录001.lean#L380) · [第 34 条 · 罚款区间](数值规则.lean#L37) · [第 35 条 · 罚款区间](条文补录001.lean#L396) · [第 39 条 · 施行日](条文补录001.lean#L410) |
| [新余市文明行为促进条例](原文/新余市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72) | 29 | [第 29 条 · 施行日](条文补录001.lean#L423) |
| [新余市爱国卫生工作条例](原文/新余市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4) | 34 | [第 29 条 · 罚款区间](条文补录001.lean#L436) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 34 条 · 施行日](条文补录001.lean#L449) |
| [新余市畜禽养殖污染防治条例](原文/新余市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89) | 26 | [第 19 条 · 罚款区间](条文补录001.lean#L462) · [第 20 条 · 罚款区间](条文补录001.lean#L475) · [第 21 条 · 罚款区间](条文补录001.lean#L488) · [第 22 条 · 罚款区间](条文补录001.lean#L501) · [第 23 条 · 罚款区间](数值规则.lean#L64) · [第 26 条 · 施行日](条文补录001.lean#L516) |
| [新余市立法条例](原文/新余市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3) | 62 | [第 59 条 · 期限余量](数值规则.lean#L77) |
| [江西仰天岗国家森林公园保护条例](原文/江西仰天岗国家森林公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0900b9d11ed7) | 20 | [第 10 条 · 禁止行为](条文补录001.lean#L542) · [第 11 条 · 罚款区间](条文补录001.lean#L567) · [第 14 条 · 罚款区间](条文补录001.lean#L580) · [第 15 条 · 罚款区间](条文补录001.lean#L593) · [第 16 条 · 罚款区间](条文补录001.lean#L611) · [第 17 条 · 罚款区间](数值规则.lean#L91) |

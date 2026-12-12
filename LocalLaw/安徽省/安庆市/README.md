# 安庆市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 16 件合计 **569 条**，1 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [安庆市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7)

国家库镜像公布日 2024-01-09，施行日 2024-05-01。

> 第二十三条　物业服务企业应当在物业管理区域内显著位置公开并及时更新下列事项：
> （一）物业服务企业的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
> （二）物业服务内容和标准、收费标准和方式等；
> （三）物业管理区域内车位、车库的出售和出租情况；
> （四）电梯、消防等设施设备技术服务机构名称、资质、联系方式、维护方案和应急处置方案等；
> （五）法律、法规规定应当公开的其他事项。
> 物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。业主对公示内容有异议的，物业服务企业应当及时答复，经核查确认有误的，应当及时纠正。

[第 23 条 · 物业收支公示 · 查看 Lean 形式化](安庆市住宅小区物业管理条例.lean#L12)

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

### [安庆市机动车船和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05)

索引公布日 2025-12-12。

> 第三十条　本条例自2026年6月5日起施行。

[第 30 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260605 day

theorem boundary : ¬ started 20260604 ∧ started 20260605 := by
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
| [安庆市住宅小区物业管理条例](原文/安庆市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7) | 37 | [23](安庆市住宅小区物业管理条例.lean#L12) |
| [安庆市优化营商环境条例](原文/安庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce) | 45 | [第 9 条 · 期限余量](数值规则.lean#L11) |
| [安庆市养犬管理条例](原文/安庆市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205) | 26 | [第 21 条 · 罚款区间](数值规则.lean#L25) |
| [安庆市危险化学品安全管理条例](原文/安庆市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02) | 51 | [第 44 条 · 罚款区间](数值规则.lean#L41) |
| [安庆市城市管理条例](原文/安庆市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0) | 59 | [第 41 条 · 期限余量](数值规则.lean#L54) |
| [安庆市天柱山风景名胜区条例](原文/安庆市天柱山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L69) |
| [安庆市机动车船和非道路移动机械排气污染防治条例](原文/安庆市机动车船和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05) | 30 | [30](施行日期.lean#L1) |
| [安庆市燃放烟花爆竹管理条例](原文/安庆市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df) | 22 | [第 15 条 · 罚款区间](数值规则.lean#L82) |
| [安庆市花亭湖风景名胜区条例](原文/安庆市花亭湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L95) |
| [安庆市菱湖风景区条例](原文/安庆市菱湖风景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95) | 32 | [第 27 条 · 罚款区间](数值规则.lean#L108) |
| [安庆市乡村民宿促进条例](原文/安庆市乡村民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36) | 28 | — |
| [安庆市传统村落保护条例](原文/安庆市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0) | 29 | — |
| [安庆市实施林长制条例](原文/安庆市实施林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4113b51b15a5) | 待核 | — |
| [安庆市文明行为促进条例](原文/安庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294) | 42 | — |
| [安庆市无废城市建设条例](原文/安庆市无废城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321) | 36 | — |
| [安庆市长江江豚保护条例](原文/安庆市长江江豚保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394) | 23 | — |
| [安庆市黄梅戏保护传承条例](原文/安庆市黄梅戏保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda) | 22 | — |

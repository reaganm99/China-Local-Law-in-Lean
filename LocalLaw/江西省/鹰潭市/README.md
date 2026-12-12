# 鹰潭市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **355 条**，0 件条数待核。已开始 6 件，含 5 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [江西阳际峰国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658)

索引公布日 2026-08-13。

> 第三十七条　本条例自2026年12月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [江西阳际峰国家级自然保护区条例](原文/江西阳际峰国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658) | 37 | [37](施行日期.lean#L1) |
| [鹰潭市优化营商环境若干规定](原文/鹰潭市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7310636510b3) | 19 | [第 17 条 · 期限余量](数值规则.lean#L11) |
| [鹰潭市信江饮用水水源保护条例](原文/鹰潭市信江饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806) | 43 | [第 36 条 · 罚款区间](数值规则.lean#L24) |
| [鹰潭市建设工地扬尘污染防治管理办法](原文/鹰潭市建设工地扬尘污染防治管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62cd5f250baa) | 22 | [第 20 条 · 罚款区间](数值规则.lean#L37) |
| [鹰潭市烟花爆竹销售燃放管理条例](原文/鹰潭市烟花爆竹销售燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f42abe7431358) | 21 | [第 16 条 · 罚款区间](数值规则.lean#L50) |
| [鹰潭市耕地污染防治办法](原文/鹰潭市耕地污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01985ab043e67a7e) | 23 | [第 18 条 · 罚款区间](数值规则.lean#L63) |
| [鹰潭市大上清宫遗址保护管理规定](原文/鹰潭市大上清宫遗址保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f4054b84036b9) | 16 | — |
| [鹰潭市文明行为促进条例](原文/鹰潭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a) | 31 | — |
| [鹰潭市智慧城市促进条例](原文/鹰潭市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101725538892f6a0b) | 51 | — |
| [鹰潭市海绵城市规划建设管理条例](原文/鹰潭市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e) | 24 | — |
| [鹰潭市立法条例](原文/鹰潭市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49) | 68 | — |

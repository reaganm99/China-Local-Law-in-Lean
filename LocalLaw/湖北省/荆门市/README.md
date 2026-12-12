# 荆门市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **545 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [荆门市苏家垄遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83)

索引公布日 2026-04-09。

> 第二十九条　本条例自2026年6月13日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260613 day

theorem boundary : ¬ started 20260612 ∧ started 20260613 := by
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
| [荆门市苏家垄遗址保护条例](原文/荆门市苏家垄遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83) | 29 | [29](施行日期.lean#L1) |
| [荆门市人民代表大会及其常务委员会立法条例](原文/荆门市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519) | 68 | — |
| [荆门市农业面源污染防治条例](原文/荆门市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a) | 46 | — |
| [荆门市城市建筑垃圾管理条例](原文/荆门市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452) | 28 | — |
| [荆门市城市管理条例](原文/荆门市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d) | 75 | — |
| [荆门市实施《湖北省非物质文化遗产条例》办法](原文/荆门市实施《湖北省非物质文化遗产条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759) | 33 | — |
| [荆门市屈家岭遗址保护条例](原文/荆门市屈家岭遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd) | 29 | — |
| [荆门市文明行为促进条例](原文/荆门市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce) | 54 | — |
| [荆门市既有住宅加装电梯条例](原文/荆门市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6) | 33 | — |
| [荆门市民用建筑装饰装修管理条例](原文/荆门市民用建筑装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326) | 35 | — |
| [荆门市沮漳河流域保护条例](原文/荆门市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626) | 69 | — |
| [荆门市长湖保护条例](原文/荆门市长湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d) | 46 | — |

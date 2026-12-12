# 鄂州市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **10 件**。其中 10 件合计 **420 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [鄂州市现代物流业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698)

索引公布日 2025-10-13。

> 第三十五条　本条例自2025年12月20日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251220 day

theorem boundary : ¬ started 20251219 ∧ started 20251220 := by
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
| [鄂州市现代物流业发展促进条例](原文/鄂州市现代物流业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698) | 35 | [35](施行日期.lean#L1) |
| [鄂州市人民代表大会及其常务委员会立法条例](原文/鄂州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c) | 68 | — |
| [鄂州市养犬管理条例](原文/鄂州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c) | 39 | — |
| [鄂州市建筑垃圾管理条例](原文/鄂州市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da) | 39 | — |
| [鄂州市户外广告和招牌设置管理条例](原文/鄂州市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800) | 43 | — |
| [鄂州市扬尘污染防治条例](原文/鄂州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5) | 30 | — |
| [鄂州市文明行为促进条例](原文/鄂州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac) | 38 | — |
| [鄂州市湖泊保护条例](原文/鄂州市湖泊保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5) | 53 | — |
| [鄂州市长港河保护条例](原文/鄂州市长港河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed) | 45 | — |
| [鄂州市餐饮服务业油烟污染防治条例](原文/鄂州市餐饮服务业油烟污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0) | 30 | — |

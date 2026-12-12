# 随州市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **445 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [随州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea)

索引公布日 2026-04-14。

> 第四十条　本条例自2026年7月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [随州市电动自行车管理条例](原文/随州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b0e4def1fea) | 40 | [40](施行日期.lean#L1) |
| [随州市人民代表大会及其常务委员会立法条例](原文/随州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce) | 54 | — |
| [随州市住宅小区物业服务和管理条例](原文/随州市住宅小区物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196c792c3ac68fb) | 51 | — |
| [随州市历史文化街区和历史建筑保护条例](原文/随州市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228) | 38 | — |
| [随州市古银杏树保护条例](原文/随州市古银杏树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab) | 29 | — |
| [随州市城乡饮用水水源保护条例](原文/随州市城乡饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887) | 29 | — |
| [随州市城区燃放烟花爆竹管理条例](原文/随州市城区燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032aef0942885) | 19 | — |
| [随州市府澴河流域保护条例](原文/随州市府澴河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128) | 53 | — |
| [随州市文明行为促进条例](原文/随州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3) | 43 | — |
| [随州市曾随文化遗址保护条例](原文/随州市曾随文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ae981d2880) | 27 | — |
| [随州市机动车停车条例](原文/随州市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c1db969e70039) | 36 | — |
| [随州市矿山生态修复条例](原文/随州市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af73f7288f) | 26 | — |

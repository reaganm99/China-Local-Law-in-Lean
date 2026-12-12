# 盘锦市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **14 件**。其中 13 件合计 **477 条**，1 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [盘锦市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd)

索引公布日 2025-12-04。

> 第三十五条　本条例自2025年12月31日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251231 day

theorem boundary : ¬ started 20251230 ∧ started 20251231 := by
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
| [盘锦市气象灾害防御条例](原文/盘锦市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd) | 35 | [35](施行日期.lean#L1) |
| [盘锦市人民代表大会及其常务委员会立法条例](原文/盘锦市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818ff4159cb) | 待核 | — |
| [盘锦市城乡容貌和环境卫生管理条例](原文/盘锦市城乡容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b) | 59 | — |
| [盘锦市城镇绿化管理条例](原文/盘锦市城镇绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5) | 23 | — |
| [盘锦市大气污染防治条例](原文/盘锦市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e) | 55 | — |
| [盘锦市房屋建筑和市政基础设施工程质量管理条例](原文/盘锦市房屋建筑和市政基础设施工程质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af) | 37 | — |
| [盘锦市文明行为促进条例](原文/盘锦市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa) | 38 | — |
| [盘锦市机动车停放管理条例](原文/盘锦市机动车停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85) | 27 | — |
| [盘锦市殡葬管理条例](原文/盘锦市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515) | 33 | — |
| [盘锦市湿地保护条例](原文/盘锦市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282874916b41) | 35 | — |
| [盘锦市烟花爆竹燃放管理规定](原文/盘锦市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c4f1f647b19) | 15 | — |
| [盘锦市物业管理条例](原文/盘锦市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a62efbcda05cc) | 40 | — |
| [盘锦市生活垃圾分类管理条例](原文/盘锦市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f) | 42 | — |
| [盘锦市节约用水条例](原文/盘锦市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37) | 38 | — |

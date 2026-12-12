# 甘南藏族自治州地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **8 件**。其中 8 件合计 **347 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [甘南藏族自治州黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5)

索引公布日 2026-10-14。

> 第五十五条　本条例自2026年12月1日起施行。

[第 55 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [甘南藏族自治州黄河文化保护条例](原文/甘南藏族自治州黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5) | 55 | [55](施行日期.lean#L1) |
| [甘肃省甘南藏族自治州地方立法条例](原文/甘肃省甘南藏族自治州地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3) | 58 | [第 46 条 · 期限余量](数值规则.lean#L11) |
| [甘南藏族自治州住宅物业管理条例](原文/甘南藏族自治州住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61) | 39 | — |
| [甘南藏族自治州公共文化服务促进条例](原文/甘南藏族自治州公共文化服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288) | 44 | — |
| [甘南藏族自治州合作城区面山绿化条例](原文/甘南藏族自治州合作城区面山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4) | 32 | — |
| [甘南藏族自治州城镇供热用热条例](原文/甘南藏族自治州城镇供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f) | 37 | — |
| [甘南藏族自治州洮河流域生态保护条例](原文/甘南藏族自治州洮河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a) | 56 | — |
| [甘南藏族自治州草畜平衡条例](原文/甘南藏族自治州草畜平衡条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c) | 26 | — |

# 黑河市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **395 条**，0 件条数待核。已开始 8 件，含 7 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [黑河市网格化管理服务条例](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda)

索引公布日 2023-05-09。

> 第三十四条　本条例自2023年6月1日起施行。

[第 34 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230601 day

theorem boundary : ¬ started 20230531 ∧ started 20230601 := by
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
| [黑河市人民代表大会及其常务委员会立法条例](原文/黑河市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8) | 80 | [第 67 条 · 期限余量](数值规则.lean#L11) |
| [黑河市人民代表大会常务委员会议事规则](原文/黑河市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dff96bcd2043) | 57 | [第 32 条 · 期限余量](数值规则.lean#L25) |
| [黑河市反餐饮浪费条例](原文/黑河市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70184ac9d1b2d420f) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L38) |
| [黑河市城市供热用热办法](原文/黑河市城市供热用热办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L51) |
| [黑河市市容和环境卫生管理条例](原文/黑河市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad) | 67 | [第 30 条 · 期限余量](数值规则.lean#L66) |
| [黑河市文明行为促进条例](原文/黑河市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174a08a160174b9ca29d30bfb) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L80) |
| [黑河市网格化管理服务条例](原文/黑河市网格化管理服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda) | 34 | [34](施行日期.lean#L1) |
| [黑河市饮用水水源保护条例](原文/黑河市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196a3313c9b04af) | 29 | [第 23 条 · 罚款区间](数值规则.lean#L103) |
| [黑河市寒区试车产业服务条例](原文/黑河市寒区试车产业服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0076400452bf) | 33 | — |

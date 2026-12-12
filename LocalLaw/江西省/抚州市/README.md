# 抚州市地方性法规

[返回江西省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **9 件**。其中 9 件合计 **310 条**，0 件条数待核。已开始 7 件，含 6 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [抚州市住宅电梯安全管理若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f)

索引公布日 2025-10-10。

> 第二十二条　本规定自2026年1月1日起施行。

[第 22 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [抚州市住宅区物业管理条例](原文/抚州市住宅区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746) | 51 | [第 22 条 · 期限余量](数值规则.lean#L11) |
| [抚州市住宅电梯安全管理若干规定](原文/抚州市住宅电梯安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f) | 22 | [22](施行日期.lean#L1) |
| [抚州市养犬管理条例](原文/抚州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede) | 36 | [第 25 条 · 期限余量](数值规则.lean#L25) |
| [抚州市城市地下管线管理条例](原文/抚州市城市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7) | 43 | [第 37 条 · 罚款区间](数值规则.lean#L38) |
| [抚州市电动自行车通行管理条例](原文/抚州市电动自行车通行管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176a8200110344c) | 28 | [第 9 条 · 期限余量](数值规则.lean#L51) |
| [抚州市立法条例](原文/抚州市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d) | 62 | [第 52 条 · 期限余量](数值规则.lean#L67) |
| [抚州市门前三包管理规定](原文/抚州市门前三包管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264) | 21 | [第 18 条 · 罚款区间](数值规则.lean#L80) |
| [抚州市促进科技创新若干规定](原文/抚州市促进科技创新若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc) | 17 | — |
| [抚州市文明行为促进条例](原文/抚州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970) | 30 | — |

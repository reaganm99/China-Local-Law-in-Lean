# 延边朝鲜族自治州地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **5 件**。其中 5 件合计 **228 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [延边朝鲜族自治州养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054)

索引公布日 2020-12-18。

> 第三十七条　本条例自2021年3月1日起施行。

[第 37 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20210301 day

theorem boundary : ¬ started 20210228 ∧ started 20210301 := by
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
| [延边朝鲜族自治州养犬管理条例](原文/延边朝鲜族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054) | 37 | [37](施行日期.lean#L1) |
| [延边朝鲜族自治州城市管理条例](原文/延边朝鲜族自治州城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d) | 45 | — |
| [延边朝鲜族自治州安全生产条例](原文/延边朝鲜族自治州安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9) | 48 | — |
| [延边朝鲜族自治州文明行为促进条例](原文/延边朝鲜族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d) | 55 | — |
| [延边朝鲜族自治州立法规定](原文/延边朝鲜族自治州立法规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267) | 43 | — |

# 邵阳市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **426 条**，0 件条数待核。已开始 10 件，含 9 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [邵阳市社区戒毒社区康复条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6)

索引公布日 2025-12-21。

> 第十五条　本条例自2026年1月1日起施行。

[第 15 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [邵阳市乡村公路管理养护规定](原文/邵阳市乡村公路管理养护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018aac96204a334c) | 17 | [第 16 条 · 罚款区间](数值规则.lean#L11) |
| [邵阳市人民代表大会及其常务委员会制定地方性法规条例](原文/邵阳市人民代表大会及其常务委员会制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454) | 53 | [第 36 条 · 期限余量](数值规则.lean#L27) |
| [邵阳市城市公园广场管理条例](原文/邵阳市城市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920) | 31 | [第 21 条 · 罚款区间](数值规则.lean#L40) |
| [邵阳市城市绿化条例](原文/邵阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32) | 36 | [第 29 条 · 罚款区间](数值规则.lean#L53) |
| [邵阳市大气颗粒物污染防治条例](原文/邵阳市大气颗粒物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f) | 32 | [第 28 条 · 罚款区间](数值规则.lean#L66) |
| [邵阳市小广告发布管理若干规定](原文/邵阳市小广告发布管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732) | 11 | [第 5 条 · 期限余量](数值规则.lean#L79) |
| [邵阳市文明行为促进条例](原文/邵阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c) | 33 | [第 29 条 · 罚款区间](数值规则.lean#L94) |
| [邵阳市武冈历史文化名城保护条例](原文/邵阳市武冈历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7e1efc795a) | 16 | [第 15 条 · 罚款区间](数值规则.lean#L107) |
| [邵阳市社区戒毒社区康复条例](原文/邵阳市社区戒毒社区康复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda8753ec72d6) | 15 | [15](施行日期.lean#L1) |
| [邵阳市邵水保护条例](原文/邵阳市邵水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181831d248b01833f0b785d627e) | 30 | [第 27 条 · 罚款区间](数值规则.lean#L122) |
| [邵阳市乡村清洁条例](原文/邵阳市乡村清洁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783) | 20 | — |
| [邵阳市传统村落保护规定](原文/邵阳市传统村落保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686) | 14 | — |
| [邵阳市农村集中式饮用水安全管理若干规定](原文/邵阳市农村集中式饮用水安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca) | 10 | — |
| [邵阳市地方特色食品传承与发展条例](原文/邵阳市地方特色食品传承与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d) | 17 | — |
| [邵阳市崀山脐橙产业促进条例](原文/邵阳市崀山脐橙产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe) | 10 | — |
| [邵阳市村庄规划和村民建房管理条例](原文/邵阳市村庄规划和村民建房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e) | 35 | — |
| [邵阳市资江保护条例](原文/邵阳市资江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812) | 46 | — |

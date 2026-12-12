# 天水市地方性法规

[返回甘肃省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **379 条**，0 件条数待核。已开始 6 件，含 5 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [天水市花牛苹果产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d)

索引公布日 2026-10-16。

> 第二十五条　本条例自2026年10月20日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261020 day

theorem boundary : ¬ started 20261019 ∧ started 20261020 := by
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
| [天水市人民代表大会及其常务委员会立法条例](原文/天水市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235) | 66 | [第 51 条 · 期限余量](数值规则.lean#L11) |
| [天水市养犬管理条例](原文/天水市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf) | 47 | [第 20 条 · 期限余量](数值规则.lean#L25) |
| [天水市古树名木保护条例](原文/天水市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a) | 24 | [第 18 条 · 罚款区间](数值规则.lean#L38) |
| [天水市城区引洮供水工程设施保护条例](原文/天水市城区引洮供水工程设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83) | 17 | [第 13 条 · 罚款区间](数值规则.lean#L51) |
| [天水市海绵城市建设管理条例](原文/天水市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0667d377b190e) | 30 | [第 18 条 · 期限余量](数值规则.lean#L69) |
| [天水市花牛苹果产业发展促进条例](原文/天水市花牛苹果产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d) | 25 | [25](施行日期.lean#L1) |
| [天水市伏羲文化保护传承条例](原文/天水市伏羲文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d) | 33 | — |
| [天水市大地湾遗址保护条例](原文/天水市大地湾遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51) | 35 | — |
| [天水市文明行为促进条例](原文/天水市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06673dd421893) | 19 | — |
| [天水市武山旋鼓舞保护传承条例](原文/天水市武山旋鼓舞保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ae7ed4328f1) | 17 | — |
| [天水市渭河流域生态保护条例](原文/天水市渭河流域生态保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad) | 66 | — |

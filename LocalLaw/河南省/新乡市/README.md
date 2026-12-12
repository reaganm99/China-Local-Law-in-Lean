# 新乡市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **17 件**。其中 17 件合计 **654 条**，0 件条数待核。已开始 15 件，含 14 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [新乡市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4)

索引公布日 2025-12-30。

> 第二十九条　本条例自2026年3月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [新乡市不可移动文物保护条例](原文/新乡市不可移动文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a) | 36 | [第 13 条 · 期限余量](数值规则.lean#L11) |
| [新乡市中小学校幼儿园规划建设条例](原文/新乡市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a8e126d77) | 39 | [第 11 条 · 期限余量](数值规则.lean#L29) |
| [新乡市传统村落保护条例](原文/新乡市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4) | 29 | [29](施行日期.lean#L1) |
| [新乡市北部矿山生态保护与修复条例](原文/新乡市北部矿山生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7) | 34 | [第 30 条 · 罚款区间](数值规则.lean#L42) |
| [新乡市卫河保护条例](原文/新乡市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0) | 54 | [第 52 条 · 罚款区间](数值规则.lean#L55) |
| [新乡市古树名木保护条例](原文/新乡市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7) | 27 | [第 22 条 · 罚款区间](数值规则.lean#L68) |
| [新乡市城市市容和环境卫生管理条例](原文/新乡市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9) | 61 | [第 51 条 · 罚款区间](数值规则.lean#L81) |
| [新乡市城市建筑垃圾管理条例](原文/新乡市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4) | 21 | [第 17 条 · 罚款区间](数值规则.lean#L94) |
| [新乡市城市绿化条例](原文/新乡市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d) | 57 | [第 40 条 · 期限余量](数值规则.lean#L107) |
| [新乡市大气污染防治条例](原文/新乡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0) | 41 | [第 35 条 · 罚款区间](数值规则.lean#L120) |
| [新乡市居民住宅区消防安全管理条例](原文/新乡市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L133) |
| [新乡市户外广告设置管理条例](原文/新乡市户外广告设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f639510e0d7e) | 38 | [第 14 条 · 期限余量](数值规则.lean#L148) |
| [新乡市政务服务条例](原文/新乡市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a5d7acd0851) | 38 | [第 32 条 · 期限余量](数值规则.lean#L162) |
| [新乡市河道保护管理条例](原文/新乡市河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8) | 44 | [第 39 条 · 罚款区间](数值规则.lean#L177) |
| [新乡市集中供热条例](原文/新乡市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87) | 43 | [第 40 条 · 罚款区间](数值规则.lean#L190) |
| [新乡市文明行为促进条例](原文/新乡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213e87ca22778) | 28 | — |
| [新乡市社会治理网格化服务管理条例](原文/新乡市社会治理网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413) | 23 | — |

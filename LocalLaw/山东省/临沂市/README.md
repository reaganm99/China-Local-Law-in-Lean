# 临沂市地方性法规

[返回山东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **25 件**。其中 25 件合计 **1,160 条**，0 件条数待核。已开始 19 件，含 18 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [临沂市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9)

国家库镜像公布日 2025-07-31，施行日 2025-10-01。

> 第三十条　电梯维护保养单位应当服从电梯安全应急处置平台的指挥调度。除不可抗力外，电梯维护保养单位接到电梯安全应急处置平台调度指令后，城区范围内应当在三十分钟内、其他区域在一小时内到达现场。
> 现场救援完成后，电梯维护保养单位应当及时向电梯安全应急处置平台报告救援情况。

[第 30 条 · 维护保养人员到场时限 · 查看 Lean 形式化](临沂市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城区范围内，返回秒数上限。 -/
def deadline (inner : Bool) (forceMajeure : Bool) : Option Nat :=
  if forceMajeure then none else
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true false = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true false = some 1800 := by decide
example : deadline false false = some 3600 := by decide
example : deadline true true = none := by decide
```

</details>

### [临沂商城国际化促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f)

索引公布日 2026-09-23。

> 第四十六条　本条例自2026年11月25日起施行。

[第 46 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261125 day

theorem boundary : ¬ started 20261124 ∧ started 20261125 := by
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
| [临沂市电梯安全条例](原文/临沂市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9) | 34 | [30](临沂市电梯安全条例.lean#L13) |
| [临沂商城国际化促进条例](原文/临沂商城国际化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f) | 46 | [46](施行日期.lean#L1) |
| [临沂市优化营商环境条例](原文/临沂市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc) | 73 | [第 42 条 · 期限余量](数值规则.lean#L11) |
| [临沂市供热条例](原文/临沂市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59) | 45 | [第 39 条 · 罚款区间](数值规则.lean#L26) |
| [临沂市养老服务条例](原文/临沂市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688) | 72 | [第 69 条 · 罚款区间](数值规则.lean#L41) |
| [临沂市单用途预付消费卡管理规定](原文/临沂市单用途预付消费卡管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b) | 15 | [第 7 条 · 期限余量](数值规则.lean#L54) |
| [临沂市城乡规划条例](原文/临沂市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd) | 62 | [第 56 条 · 期限余量](数值规则.lean#L67) |
| [临沂市城镇容貌和环境卫生管理条例](原文/临沂市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5) | 52 | [第 18 条 · 期限余量](数值规则.lean#L81) |
| [临沂市大气污染防治条例](原文/临沂市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79) | 43 | [第 41 条 · 罚款区间](数值规则.lean#L95) |
| [临沂市文明行为促进条例](原文/临沂市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241e87a86a91) | 50 | [第 47 条 · 罚款区间](数值规则.lean#L108) |
| [临沂市法治乡村条例](原文/临沂市法治乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8) | 47 | [第 31 条 · 期限余量](数值规则.lean#L121) |
| [临沂市烟花爆竹燃放管理条例](原文/临沂市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075c612207c6d) | 20 | [第 18 条 · 罚款区间](数值规则.lean#L135) |
| [临沂市物业管理条例](原文/临沂市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490) | 45 | [第 43 条 · 罚款区间](数值规则.lean#L148) |
| [临沂市献血条例](原文/临沂市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L163) |
| [临沂市电力条例](原文/临沂市电力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31) | 42 | [第 40 条 · 罚款区间](数值规则.lean#L176) |
| [临沂市红色文化保护与传承条例](原文/临沂市红色文化保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d) | 56 | [第 51 条 · 罚款区间](数值规则.lean#L189) |
| [临沂市美丽乡村条例](原文/临沂市美丽乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194) | 63 | [第 61 条 · 罚款区间](数值规则.lean#L202) |
| [临沂市蒙山保护条例](原文/临沂市蒙山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f) | 43 | [第 37 条 · 期限余量](数值规则.lean#L215) |
| [临沂市饮用水水源地保护条例](原文/临沂市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93) | 34 | [第 31 条 · 罚款区间](数值规则.lean#L228) |
| [临沂市12345政务服务便民热线条例](原文/临沂市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4) | 47 | — |
| [临沂市健康乡村条例](原文/临沂市健康乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50) | 59 | — |
| [临沂市制定地方性法规条例](原文/临沂市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435) | 62 | — |
| [临沂市文明乡村条例](原文/临沂市文明乡村条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb) | 55 | — |
| [临沂市普惠金融服务乡村振兴促进条例](原文/临沂市普惠金融服务乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1) | 26 | — |
| [临沂市海绵城市建设管理条例](原文/临沂市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329) | 28 | — |

# 南阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **709 条**，0 件条数待核。已开始 14 件，含 13 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [南阳市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58)

国家库镜像公布日 2023-07-14，施行日 2023-08-01。

> 第二十五条　除不可抗力外，承担法定救援责任的电梯维护保养单位应急救援电话应当保持即时有效应答；接到乘客被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，电梯维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区外的其他区域的，应当在一小时内到达现场。

[第 25 条 · 维护保养人员到场时限 · 查看 Lean 形式化](南阳市电梯安全管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的城市建成区，返回秒数上限。 -/
def deadline (inner : Bool) : Option Nat :=
  if inner then some 1800 else some 3600

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true = some 1800 := by decide
example : deadline false = some 3600 := by decide
```

</details>

### [南阳市月季产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd)

索引公布日 2026-08-28。

> 第三十二条　本条例自2026年10月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [南阳市电梯安全管理条例](原文/南阳市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189ded646616d58) | 41 | [25](南阳市电梯安全管理条例.lean#L13) |
| [南阳市中小学校幼儿园规划建设条例](原文/南阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa) | 41 | [第 38 条 · 罚款区间](数值规则.lean#L11) |
| [南阳市优化营商环境条例](原文/南阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183836ac8f859d9) | 47 | [第 29 条 · 期限余量](数值规则.lean#L24) |
| [南阳市公共停车场建设与管理条例](原文/南阳市公共停车场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13b5fd8f3185) | 37 | [第 17 条 · 期限余量](数值规则.lean#L37) |
| [南阳市城市市容和环境卫生管理条例](原文/南阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808f4e121198) | 49 | [第 45 条 · 罚款区间](数值规则.lean#L53) |
| [南阳市城市管理综合执法条例](原文/南阳市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638) | 40 | [第 30 条 · 期限余量](数值规则.lean#L66) |
| [南阳市城市绿化条例](原文/南阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0) | 40 | [第 33 条 · 罚款区间](数值规则.lean#L79) |
| [南阳市大气污染防治条例](原文/南阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52) | 47 | [第 43 条 · 罚款区间](数值规则.lean#L92) |
| [南阳市学校食品安全管理规定](原文/南阳市学校食品安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f35c00d564c0) | 24 | [第 21 条 · 罚款区间](数值规则.lean#L105) |
| [南阳市居民住宅区消防安全管理条例](原文/南阳市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d73bea9cd78cc) | 42 | [第 39 条 · 罚款区间](数值规则.lean#L118) |
| [南阳市文物保护条例](原文/南阳市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd82fdc6449a2) | 33 | [第 12 条 · 期限余量](数值规则.lean#L132) |
| [南阳市月季产业发展促进条例](原文/南阳市月季产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd) | 32 | [32](施行日期.lean#L1) |
| [南阳市河湖保护管理条例](原文/南阳市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c68eee311dce) | 36 | [第 33 条 · 罚款区间](数值规则.lean#L149) |
| [南阳市白河水系水环境保护条例](原文/南阳市白河水系水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808e3170118d) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L163) |
| [南阳市中医药产业发展促进条例](原文/南阳市中医药产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a806486980b32) | 34 | — |
| [南阳市中心城区工业用地控制线管理规定](原文/南阳市中心城区工业用地控制线管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930957cc3c2078) | 17 | — |
| [南阳市文明行为促进条例](原文/南阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a763f82017a7938398d016a) | 44 | — |
| [南阳市生态文明建设促进条例](原文/南阳市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53) | 63 | — |

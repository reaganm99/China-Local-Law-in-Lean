# 平顶山市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **15 件**。其中 15 件合计 **560 条**，0 件条数待核。已开始 13 件，含 12 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [平顶山市住宅电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d)

国家库镜像公布日 2025-01-02，施行日 2025-03-01。

> 第十七条　电梯维护保养单位应当制定应急救援预案，应急救援电话应当保持二十四小时即时有效应答。接到电梯乘用人被困报告后，应当及时派出维护保养人员实施救援。电梯所在地为城市建成区的，维护保养人员应当在三十分钟内到达现场；电梯位于城市建成区以外区域的，应当在一个小时内到达现场，并采取必要的应急救援措施。

[第 17 条 · 维护保养人员到场时限 · 查看 Lean 形式化](平顶山市住宅电梯安全管理条例.lean#L13)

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

### [平顶山市农村自建住房建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4)

索引公布日 2025-01-02。

> 第二十四条　本条例自2025年3月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250301 day

theorem boundary : ¬ started 20250228 ∧ started 20250301 := by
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
| [平顶山市住宅电梯安全管理条例](原文/平顶山市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601945eba13c0499d) | 25 | [17](平顶山市住宅电梯安全管理条例.lean#L13) |
| [平顶山市传统村落保护条例](原文/平顶山市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03) | 27 | [第 9 条 · 期限余量](数值规则.lean#L11) |
| [平顶山市农村自建住房建设管理条例](原文/平顶山市农村自建住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4) | 24 | [24](施行日期.lean#L1) |
| [平顶山市城乡规划建设管理条例](原文/平顶山市城乡规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f) | 45 | [第 40 条 · 罚款区间](数值规则.lean#L27) |
| [平顶山市城区机动车停车服务管理条例](原文/平顶山市城区机动车停车服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f) | 30 | [第 15 条 · 期限余量](数值规则.lean#L40) |
| [平顶山市城市公共汽车客运条例](原文/平顶山市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e94d900544) | 51 | [第 34 条 · 期限余量](数值规则.lean#L55) |
| [平顶山市城市市容和环境卫生管理条例](原文/平顶山市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d) | 57 | [第 46 条 · 罚款区间](数值规则.lean#L68) |
| [平顶山市城市绿化条例](原文/平顶山市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf) | 47 | [第 41 条 · 罚款区间](数值规则.lean#L81) |
| [平顶山市居民住宅区消防安全管理条例](原文/平顶山市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19417844b9c) | 35 | [第 31 条 · 罚款区间](数值规则.lean#L94) |
| [平顶山市建设工地扬尘污染防治条例](原文/平顶山市建设工地扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b89881f465e) | 26 | [第 23 条 · 罚款区间](数值规则.lean#L107) |
| [平顶山市汝瓷文化保护条例](原文/平顶山市汝瓷文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711) | 38 | [第 34 条 · 罚款区间](数值规则.lean#L120) |
| [平顶山市河道保护条例](原文/平顶山市河道保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06be8661f1836) | 44 | [第 41 条 · 罚款区间](数值规则.lean#L133) |
| [平顶山市节约用水条例](原文/平顶山市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bec9e1249c1) | 34 | [第 32 条 · 罚款区间](数值规则.lean#L146) |
| [平顶山市优化营商环境条例](原文/平顶山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361) | 38 | — |
| [平顶山市文明行为促进条例](原文/平顶山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c) | 39 | — |

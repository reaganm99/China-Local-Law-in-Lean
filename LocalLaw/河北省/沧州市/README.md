# 沧州市地方性法规

[返回河北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **520 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [沧州市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1)

国家库镜像公布日 2024-12-05，施行日 2025-01-01。

> 第三十六条　除不可抗力外，电梯维护保养单位接到电梯困人故障报告后，应当在三十分钟内赶到现场实施救援，救援结束后应当及时做好记录，并对电梯进行检修，排除故障后，方可继续使用。

[第 36 条 · 维护保养人员到场时限 · 查看 Lean 形式化](沧州市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def within (sec : Nat) : Prop := sec ≤ 30 * 60

theorem last_second (sec : Nat) :
    (within sec ∧ ¬ within (sec + 1)) ↔ sec = 1800 := by
  unfold within
  omega

example : within 1800 := by unfold within; decide
example : ¬ within 1801 := by unfold within; decide

def result (forceMajeure : Bool) (sec : Nat) : Option Bool :=
  if forceMajeure then none else some (decide (sec ≤ 1800))

example : result true 1801 = none ∧ result false 1801 = some false := by decide
```

</details>

### [沧州市城市公共汽车客运管理规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9)

索引公布日 2025-12-01。

> 第二十四条　本规定自2026年1月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [沧州市电梯安全条例](原文/沧州市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1) | 42 | [36](沧州市电梯安全条例.lean#L13) |
| [沧州市城市公共汽车客运管理规定](原文/沧州市城市公共汽车客运管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b024bf93a12c9) | 24 | [24](施行日期.lean#L1) |
| [沧州市公共停车场管理规定](原文/沧州市公共停车场管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407e7517874c5) | 30 | — |
| [沧州市南大港湿地保护规定](原文/沧州市南大港湿地保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e) | 21 | — |
| [沧州市地下水管理条例](原文/沧州市地下水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78) | 32 | — |
| [沧州市地方立法条例](原文/沧州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156) | 75 | — |
| [沧州市城市建筑垃圾管理条例](原文/沧州市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e17372f3f26) | 23 | — |
| [沧州市城市绿化管理条例](原文/沧州市城市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00) | 42 | — |
| [沧州市大气污染防治若干规定](原文/沧州市大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790768f06c5fc0) | 18 | — |
| [沧州市大运河文化遗产保护若干规定](原文/沧州市大运河文化遗产保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e) | 35 | — |
| [沧州市快递条例](原文/沧州市快递条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026) | 27 | — |
| [沧州市排水与污水处理条例](原文/沧州市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59) | 42 | — |
| [沧州市文明行为促进条例](原文/沧州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44) | 27 | — |
| [沧州市爱国卫生条例](原文/沧州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034b2129d3573) | 33 | — |
| [沧州市禁止燃放烟花爆竹规定](原文/沧州市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987) | 18 | — |
| [沧州市餐厨垃圾管理条例](原文/沧州市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8) | 31 | — |

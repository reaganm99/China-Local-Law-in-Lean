# 淮安市地方性法规

[返回江苏省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **23 件**。其中 23 件合计 **916 条**，0 件条数待核。已开始 2 件，含 1 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [淮安市古树名木保护条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202512/t20251205_1191919.shtml)

2025年8月26日通过，2025年9月30日江苏省人大常委会批准。

> 第八条　对古树按照下列标准实行分级保护：
> （一）树龄五百年以上的古树，实行一级保护；
> （二）树龄三百年以上不满五百年的古树，实行二级保护；
> （三）树龄一百年以上不满三百年的古树，实行三级保护。
> 对省人民政府决定提级保护的古树，按照提级后的等级保护。

[第 8 条 · 第一款 · 查看 Lean 形式化](淮安市古树名木保护条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Level where
  | first | second | third

def assigned (age : Nat) : Level → Prop
  | .first => 500 ≤ age
  | .second => 300 ≤ age ∧ age < 500
  | .third => 100 ≤ age ∧ age < 300

theorem unique_level (age : Nat) (h : 100 ≤ age) :
    ∃ level : Level, assigned age level ∧ ∀ other, assigned age other → other = level := by
  by_cases high : 500 ≤ age
  · refine ⟨.first, high, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  by_cases mid : 300 ≤ age
  · refine ⟨.second, ⟨mid, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  · refine ⟨.third, ⟨h, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega

example : assigned 299 .third ∧ assigned 300 .second := by simp [assigned]
example : assigned 499 .second ∧ assigned 500 .first := by simp [assigned]
```

</details>

### [淮安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6)

索引公布日 2026-10-01。

> 第三十九条　本条例自2026年11月1日起施行。

[第 39 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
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
| [淮安市古树名木保护条例](原文/淮安市古树名木保护条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202512/t20251205_1191919.shtml) | 28 | [8](淮安市古树名木保护条例.lean#L16) |
| [淮安市养犬管理条例](原文/淮安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6) | 39 | [39](施行日期.lean#L1) |
| [淮安国家历史文化名城保护条例](原文/淮安国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55) | 27 | — |
| [淮安市乡村人居环境改善促进条例](原文/淮安市乡村人居环境改善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf) | 34 | — |
| [淮安市优化营商环境条例](原文/淮安市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49) | 46 | — |
| [淮安市住宅小区电动自行车充电安全管理条例](原文/淮安市住宅小区电动自行车充电安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4) | 10 | — |
| [淮安市住宅物业管理条例](原文/淮安市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df) | 93 | — |
| [淮安市住宅电梯安全条例](原文/淮安市住宅电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de) | 44 | — |
| [淮安市停车场管理条例](原文/淮安市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4) | 40 | — |
| [淮安市农贸市场管理条例](原文/淮安市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2) | 27 | — |
| [淮安市制定地方性法规条例](原文/淮安市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28) | 61 | — |
| [淮安市古淮河保护条例](原文/淮安市古淮河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805) | 42 | — |
| [淮安市周恩来纪念地保护条例](原文/淮安市周恩来纪念地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca) | 39 | — |
| [淮安市地下管线管理条例](原文/淮安市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687) | 49 | — |
| [淮安市地理标志促进和保护条例](原文/淮安市地理标志促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3) | 18 | — |
| [淮安市大运河文化遗产保护条例](原文/淮安市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8) | 39 | — |
| [淮安市市容管理条例](原文/淮安市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa) | 55 | — |
| [淮安市建筑垃圾管理条例](原文/淮安市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803) | 33 | — |
| [淮安市文明行为促进条例](原文/淮安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a) | 51 | — |
| [淮安市文物保护条例](原文/淮安市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc) | 52 | — |
| [淮安市永久性绿地保护条例](原文/淮安市永久性绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d) | 29 | — |
| [淮安市湿地保护条例](原文/淮安市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b) | 36 | — |
| [淮安市餐厨垃圾管理条例](原文/淮安市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b) | 24 | — |

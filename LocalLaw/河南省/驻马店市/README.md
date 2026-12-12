# 驻马店市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **606 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [驻马店市中小学校幼儿园餐饮管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052)

索引公布日 2025-10-23。

> 第三十五条　本条例自2026年1月1日起施行。

[第 35 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [驻马店市中小学校幼儿园餐饮管理条例](原文/驻马店市中小学校幼儿园餐饮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052) | 35 | [35](施行日期.lean#L1) |
| [驻马店市中小学校幼儿园规划建设条例](原文/驻马店市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0) | 38 | — |
| [驻马店市优化营商环境条例](原文/驻马店市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c) | 38 | — |
| [驻马店市农村生活垃圾治理条例](原文/驻马店市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c) | 20 | — |
| [驻马店市城市供水条例](原文/驻马店市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd) | 49 | — |
| [驻马店市城市公共汽车客运条例](原文/驻马店市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76) | 36 | — |
| [驻马店市城市市容和环境卫生管理条例](原文/驻马店市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5) | 62 | — |
| [驻马店市城市绿化条例](原文/驻马店市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9) | 45 | — |
| [驻马店市大气污染防治条例](原文/驻马店市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40) | 43 | — |
| [驻马店市居民住宅区消防安全管理规定](原文/驻马店市居民住宅区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a) | 18 | — |
| [驻马店市山体保护条例](原文/驻马店市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e) | 34 | — |
| [驻马店市市政设施管理条例](原文/驻马店市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489) | 48 | — |
| [驻马店市文明行为促进条例](原文/驻马店市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e) | 24 | — |
| [驻马店市燃气管理条例](原文/驻马店市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a) | 44 | — |
| [驻马店市电梯安全管理条例](原文/驻马店市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df) | 34 | — |
| [驻马店市饮用水水源保护条例](原文/驻马店市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85) | 38 | — |

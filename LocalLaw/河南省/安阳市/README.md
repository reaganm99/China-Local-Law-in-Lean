# 安阳市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **695 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [安阳市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07)

索引公布日 2026-06-18。

> 第二十六条　本条例自2026年9月1日起施行。

[第 26 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [安阳市餐厨垃圾管理条例](原文/安阳市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07) | 26 | [26](施行日期.lean#L1) |
| [安阳市中小学校幼儿园规划建设条例](原文/安阳市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3) | 37 | — |
| [安阳市南海泉域水资源保护条例](原文/安阳市南海泉域水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a) | 23 | — |
| [安阳市卫河保护条例](原文/安阳市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977) | 54 | — |
| [安阳市城市市容和环境卫生管理条例](原文/安阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e) | 56 | — |
| [安阳市城市更新条例](原文/安阳市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488) | 41 | — |
| [安阳市城市管理综合执法条例](原文/安阳市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb) | 47 | — |
| [安阳市城市绿化条例](原文/安阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5) | 43 | — |
| [安阳市城镇居民二次供水条例](原文/安阳市城镇居民二次供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10) | 33 | — |
| [安阳市大气污染防治条例](原文/安阳市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118) | 58 | — |
| [安阳市小型生产经营场所消防安全管理条例](原文/安阳市小型生产经营场所消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087) | 32 | — |
| [安阳市居家社区养老服务促进条例](原文/安阳市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25) | 34 | — |
| [安阳市政务服务条例](原文/安阳市政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27) | 58 | — |
| [安阳市文明行为促进条例](原文/安阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17) | 32 | — |
| [安阳市林州红旗渠保护条例](原文/安阳市林州红旗渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39) | 30 | — |
| [安阳市海绵城市建设管理条例](原文/安阳市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465) | 25 | — |
| [安阳市燃气管理条例](原文/安阳市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6) | 32 | — |
| [安阳市社会治理促进条例](原文/安阳市社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a) | 34 | — |

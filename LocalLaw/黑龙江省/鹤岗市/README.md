# 鹤岗市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **426 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [鹤岗市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29)

索引公布日 2025-11-27。

> 第二十四条　本条例自2026年3月1日起施行。

[第 24 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [鹤岗市建筑垃圾管理条例](原文/鹤岗市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9c912774e29) | 24 | [24](施行日期.lean#L1) |
| [鹤岗市人民代表大会及其常务委员会立法条例](原文/鹤岗市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a) | 83 | — |
| [鹤岗市公园广场管理条例](原文/鹤岗市公园广场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91e5303770fd) | 38 | — |
| [鹤岗市农村人居环境卫生管理条例](原文/鹤岗市农村人居环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda) | 28 | — |
| [鹤岗市嘟噜河湿地保护条例](原文/鹤岗市嘟噜河湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bf09e8e8b7dae) | 18 | — |
| [鹤岗市城乡规划条例](原文/鹤岗市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164ac4a60c60487) | 67 | — |
| [鹤岗市城市供热用热管理规定](原文/鹤岗市城市供热用热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e3406da017e41945d170a65) | 13 | — |
| [鹤岗市城市公共厕所管理办法](原文/鹤岗市城市公共厕所管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6) | 29 | — |
| [鹤岗市居民住宅区消防安全管理条例](原文/鹤岗市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dff3c8530579) | 28 | — |
| [鹤岗市文明祭祀条例](原文/鹤岗市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484) | 16 | — |
| [鹤岗市河道管理条例](原文/鹤岗市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c812de6cd1) | 35 | — |
| [鹤岗市餐厨垃圾管理条例](原文/鹤岗市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9df0e6491) | 17 | — |
| [鹤岗市饮用水水源保护条例](原文/鹤岗市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467) | 30 | — |

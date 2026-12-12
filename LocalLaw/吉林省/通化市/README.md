# 通化市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 19 件合计 **863 条**，0 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [通化市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5)

索引公布日 2026-03-25。

> 第七十八条　本条例自2026年5月1日起施行。

[第 78 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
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
| [通化市住宅物业管理条例](原文/通化市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5) | 78 | [78](施行日期.lean#L1) |
| [通化市人参产业高质量发展条例](原文/通化市人参产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391) | 42 | — |
| [通化市人才发展促进条例](原文/通化市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef) | 46 | — |
| [通化市人民代表大会常务委员会主任会议工作规则](原文/通化市人民代表大会常务委员会主任会议工作规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e) | 42 | — |
| [通化市人民代表大会常务委员会议事规则](原文/通化市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677) | 41 | — |
| [通化市人民代表大会议事规则](原文/通化市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7) | 61 | — |
| [通化市养犬管理条例](原文/通化市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd) | 40 | — |
| [通化市哈泥河饮用水水源保护条例](原文/通化市哈泥河饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968) | 58 | — |
| [通化市国有土地上房屋征收与补偿条例](原文/通化市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c) | 55 | — |
| [通化市地方立法条例](原文/通化市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46) | 68 | — |
| [通化市城乡规划管理条例](原文/通化市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e12e742014) | 53 | — |
| [通化市城市供热条例](原文/通化市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734) | 52 | — |
| [通化市城市市容和环境卫生管理条例](原文/通化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175f243315674) | 49 | — |
| [通化市文明祭祀条例](原文/通化市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83) | 12 | — |
| [通化市浑江流域水环境保护条例](原文/通化市浑江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9) | 39 | — |
| [通化市燃放烟花爆竹安全管理条例](原文/通化市燃放烟花爆竹安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a047723b56cda) | 20 | — |
| [通化市社区治理促进条例](原文/通化市社区治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6190c81d00) | 45 | — |
| [通化市红色旅游促进条例](原文/通化市红色旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966a7ccd7f1b3b) | 34 | — |
| [通化市网络虚假信息治理办法](原文/通化市网络虚假信息治理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a78b8f863dc) | 28 | — |

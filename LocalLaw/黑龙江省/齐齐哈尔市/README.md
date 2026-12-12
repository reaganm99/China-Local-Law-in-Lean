# 齐齐哈尔市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **26 件**。其中 24 件合计 **805 条**，2 件条数待核。已开始 1 件，含 0 条规则和 1 条施行日。

## 原文与 Lean 形式化

### [齐齐哈尔市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470)

索引公布日 2026-05-15。

> 第二十五条　本条例自2026年7月1日起施行。

[第 25 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [齐齐哈尔市城市绿化条例](原文/齐齐哈尔市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470) | 25 | [25](施行日期.lean#L1) |
| [齐齐哈尔市中小学校用地保护条例](原文/齐齐哈尔市中小学校用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969) | 18 | — |
| [齐齐哈尔市人民代表大会及其常务委员会立法条例](原文/齐齐哈尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890) | 52 | — |
| [齐齐哈尔市人民代表大会常务委员会议事规则](原文/齐齐哈尔市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259) | 37 | — |
| [齐齐哈尔市住宅物业管理条例](原文/齐齐哈尔市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e) | 33 | — |
| [齐齐哈尔市再生资源回收利用管理条例](原文/齐齐哈尔市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02) | 34 | — |
| [齐齐哈尔市农业技术推广条例](原文/齐齐哈尔市农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9) | 39 | — |
| [齐齐哈尔市历史街区历史建筑保护条例](原文/齐齐哈尔市历史街区历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60) | 53 | — |
| [齐齐哈尔市城乡规划条例](原文/齐齐哈尔市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d) | 61 | — |
| [齐齐哈尔市城市供水用水管理条例](原文/齐齐哈尔市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45) | 43 | — |
| [齐齐哈尔市城市供热管理规定](原文/齐齐哈尔市城市供热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c) | 24 | — |
| [齐齐哈尔市城市房屋安全管理条例](原文/齐齐哈尔市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123f2952ce) | 待核 | — |
| [齐齐哈尔市城市道路管理条例](原文/齐齐哈尔市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca) | 42 | — |
| [齐齐哈尔市城镇排水与污水处理条例](原文/齐齐哈尔市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480) | 21 | — |
| [齐齐哈尔市城镇燃气管理条例](原文/齐齐哈尔市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a) | 26 | — |
| [齐齐哈尔市市容和环境卫生管理条例](原文/齐齐哈尔市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9) | 40 | — |
| [齐齐哈尔市文明行为促进条例](原文/齐齐哈尔市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a) | 21 | — |
| [齐齐哈尔市旅游条例](原文/齐齐哈尔市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1) | 25 | — |
| [齐齐哈尔市档案条例](原文/齐齐哈尔市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40) | 19 | — |
| [齐齐哈尔市梅里斯达斡尔族区条例](原文/齐齐哈尔市梅里斯达斡尔族区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5) | 35 | — |
| [齐齐哈尔市残疾人保障条例](原文/齐齐哈尔市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9) | 44 | — |
| [齐齐哈尔市殡葬管理条例](原文/齐齐哈尔市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e) | 29 | — |
| [齐齐哈尔市水资源管理条例](原文/齐齐哈尔市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2) | 36 | — |
| [齐齐哈尔市违法建设治理条例](原文/齐齐哈尔市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc) | 21 | — |
| [齐齐哈尔市防震减灾条例](原文/齐齐哈尔市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818e3ac59a9) | 待核 | — |
| [齐齐哈尔市限制养犬规定](原文/齐齐哈尔市限制养犬规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08) | 27 | — |

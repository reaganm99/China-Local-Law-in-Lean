# 鞍山市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **36 件**。其中 36 件合计 **1,390 条**，0 件条数待核。已开始 23 件，含 22 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [鞍山市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43)

2024年5月20日公布，2024年7月1日施行。

> 第十二条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）昼夜温度不低于十八摄氏度，其他部位的温度应当符合设计规范标准要求。
> 非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 12 条 · 第一款（住宅用户卧室、起居室的最低温度） · 查看 Lean 形式化](鞍山市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只考察住宅的卧室和起居室。室温以十分之一摄氏度为单位。
单次读数达到最低温度并不能证明昼夜达标。 -/
def belowMinimum (heatingSeason forceMajeure userCause : Bool) (temperature : Int) : Prop :=
  heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ ¬ (180 ≤ temperature)

theorem below_minimum_iff (heatingSeason forceMajeure userCause : Bool) (temperature : Int) :
    belowMinimum heatingSeason forceMajeure userCause temperature ↔
      heatingSeason = true ∧ forceMajeure = false ∧ userCause = false ∧ temperature < 180 := by
  simp [belowMinimum]

example : belowMinimum true false false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false false 180 := by simp [belowMinimum]
example : ¬ belowMinimum true true false 179 := by simp [belowMinimum]
example : ¬ belowMinimum true false true 179 := by simp [belowMinimum]
example : ¬ belowMinimum false false false 179 := by simp [belowMinimum]
```

</details>

### [鞍山市城市道路挖掘管理条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2)

索引公布日 2025-12-17。

> 第三十三条　本条例自2026年5月1日起施行。

[第 33 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [鞍山市城市供热条例](原文/鞍山市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43) | 43 | [12](鞍山市城市供热条例.lean#L11) |
| [鞍山市人民代表大会及其常务委员会立法条例](原文/鞍山市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a) | 71 | [第 56 条 · 期限余量](数值规则.lean#L11) |
| [鞍山市优化营商环境条例](原文/鞍山市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3) | 70 | [第 33 条 · 期限余量](数值规则.lean#L29) |
| [鞍山市住房公积金管理条例](原文/鞍山市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0) | 45 | [第 24 条 · 期限余量](数值规则.lean#L43) |
| [鞍山市劳动争议调解条例](原文/鞍山市劳动争议调解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8) | 29 | [第 23 条 · 期限余量](数值规则.lean#L56) |
| [鞍山市古树名木保护条例](原文/鞍山市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31) | 31 | [第 21 条 · 罚款区间](数值规则.lean#L69) |
| [鞍山市地方铁路管理条例](原文/鞍山市地方铁路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71) | 27 | [第 8 条 · 期限余量](数值规则.lean#L82) |
| [鞍山市城乡规划条例](原文/鞍山市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd) | 60 | [第 55 条 · 期限余量](数值规则.lean#L96) |
| [鞍山市城市房产管理条例](原文/鞍山市城市房产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a) | 45 | [第 32 条 · 罚款区间](数值规则.lean#L109) |
| [鞍山市城市道路挖掘管理条例](原文/鞍山市城市道路挖掘管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2) | 33 | [33](施行日期.lean#L1) |
| [鞍山市城镇燃气管理条例](原文/鞍山市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0) | 61 | [第 13 条 · 期限余量](数值规则.lean#L122) |
| [鞍山市城镇绿化条例](原文/鞍山市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9) | 47 | [第 16 条 · 期限余量](数值规则.lean#L136) |
| [鞍山市扬尘污染防治条例](原文/鞍山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L151) |
| [鞍山市技术市场促进条例](原文/鞍山市技术市场促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2) | 30 | [第 15 条 · 期限余量](数值规则.lean#L164) |
| [鞍山市气象灾害防御条例](原文/鞍山市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7) | 35 | [第 16 条 · 期限余量](数值规则.lean#L179) |
| [鞍山市物业管理条例](原文/鞍山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212) | 52 | [第 20 条 · 期限余量](数值规则.lean#L193) |
| [鞍山市生活垃圾分类管理条例](原文/鞍山市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1) | 42 | [第 38 条 · 罚款区间](数值规则.lean#L206) |
| [鞍山市矿产资源保护条例](原文/鞍山市矿产资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62) | 31 | [第 14 条 · 期限余量](数值规则.lean#L219) |
| [鞍山市矿山地质环境治理恢复条例](原文/鞍山市矿山地质环境治理恢复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750) | 33 | [第 32 条 · 罚款区间](数值规则.lean#L235) |
| [鞍山市节约用水条例](原文/鞍山市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923) | 36 | [第 9 条 · 期限余量](数值规则.lean#L248) |
| [鞍山市节约能源条例](原文/鞍山市节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de) | 30 | [第 25 条 · 罚款区间](数值规则.lean#L265) |
| [鞍山玉佛山风景名胜区条例](原文/鞍山玉佛山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5) | 31 | [第 26 条 · 罚款区间](数值规则.lean#L278) |
| [鞍山高新技术产业开发区管理条例](原文/鞍山高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b) | 27 | [第 16 条 · 期限余量](数值规则.lean#L291) |
| [鞍山市人民代表大会常务委员会讨论决定重大事项的规定](原文/鞍山市人民代表大会常务委员会讨论决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821c86b639a) | 22 | — |
| [鞍山市促进中小企业发展条例](原文/鞍山市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329) | 36 | — |
| [鞍山市城市市容和环境卫生管理条例](原文/鞍山市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285) | 48 | — |
| [鞍山市大气污染防治条例](原文/鞍山市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8) | 41 | — |
| [鞍山市工业遗产保护条例](原文/鞍山市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488) | 36 | — |
| [鞍山市志愿服务条例](原文/鞍山市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208) | 38 | — |
| [鞍山市政务服务便民热线条例](原文/鞍山市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8) | 32 | — |
| [鞍山市文明行为促进条例](原文/鞍山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f) | 50 | — |
| [鞍山市水土保持条例](原文/鞍山市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8d1762012fd) | 29 | — |
| [鞍山市矿山扬尘污染防治规定](原文/鞍山市矿山扬尘污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45) | 14 | — |
| [鞍山市社会治安综合治理条例](原文/鞍山市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbe2593cd6) | 24 | — |
| [鞍山市科学技术进步条例](原文/鞍山市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e) | 53 | — |
| [鞍山市预防和制止家庭暴力办法](原文/鞍山市预防和制止家庭暴力办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47) | 15 | — |

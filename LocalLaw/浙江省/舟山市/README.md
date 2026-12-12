# 舟山市地方性法规

[返回浙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **19 件**。其中 18 件合计 **740 条**，1 件条数待核。已开始 16 件，含 15 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [舟山市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a)

2023年12月28日市人大常委会通过，2024年3月29日省人大常委会批准，7月1日起施行。

> 第二十九条　电梯维护保养单位应当实行二十四小时值班制度，除不可抗力外，应当在接到电梯困人故障报告或调度指令后三十分钟内到达现场实施救援，并及时向电梯安全应急处置指挥平台报告应急救援情况。
> 电梯维护保养单位未设立维护保养点的，应当指定应急救援人员，或者与设立维护保养点的其他电梯维护保养单位以及电梯使用单位签订互助救援协议。协议应当明确三方的应急救援责任和义务。

[第 29 条 · 第一款中的到场时限 · 查看 Lean 形式化](舟山市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第一款。不可抗力由外部认定。起点已确定，seconds 为到场实施救援
所用的整数秒数。只判断是否超出本款的到场时限，不判断其他救援、值班及报告义务。
原文对照 https://www.zstj.org.cn/page136?article_id=513 -/
def late (report dispatch forceMajeure : Prop) (seconds : Nat) : Prop :=
  (report ∨ dispatch) ∧ ¬ forceMajeure ∧ 30 * 60 < seconds

theorem dispatchAlone (forceMajeure : Prop) (seconds : Nat) :
    late False True forceMajeure seconds ↔ ¬ forceMajeure ∧ 1800 < seconds := by
  simp [late]

example : late False True False 1801 := by simp [late]
example : ¬ late False True False 1800 := by simp [late]
example : ¬ late False True True 1801 := by simp [late]
```

</details>

### [舟山市海岛民宿业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0)

索引公布日 2026-08-11。

> 第十九条　本条例自2026年10月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [舟山市电梯安全管理条例](原文/舟山市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a) | 49 | [29](舟山市电梯安全管理条例.lean#L11) |
| [舟山市养犬管理条例](原文/舟山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58) | 50 | [第 49 条 · 期限余量](数值规则.lean#L11) |
| [舟山市制定地方性法规条例](原文/舟山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d) | 63 | [第 49 条 · 期限余量](数值规则.lean#L24) |
| [舟山市国家级海洋特别保护区管理条例](原文/舟山市国家级海洋特别保护区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4) | 46 | [第 32 条 · 期限余量](数值规则.lean#L37) |
| [舟山市城市绿化条例](原文/舟山市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a) | 43 | [第 29 条 · 期限余量](数值规则.lean#L56) |
| [舟山市客运出租汽车管理条例](原文/舟山市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094) | 32 | [第 29 条 · 罚款区间](数值规则.lean#L75) |
| [舟山市居家养老服务促进条例](原文/舟山市居家养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c) | 53 | [第 50 条 · 罚款区间](数值规则.lean#L91) |
| [舟山市户外广告和招牌设置管理条例](原文/舟山市户外广告和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943) | 41 | [第 28 条 · 期限余量](数值规则.lean#L104) |
| [舟山市文明行为促进条例](原文/舟山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L117) |
| [舟山市普陀山风景名胜区条例](原文/舟山市普陀山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd) | 43 | [第 38 条 · 罚款区间](数值规则.lean#L130) |
| [舟山市海岛民宿业促进条例](原文/舟山市海岛民宿业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b4697d610a0) | 19 | [19](施行日期.lean#L1) |
| [舟山市港口船舶污染物管理条例](原文/舟山市港口船舶污染物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c) | 41 | [第 34 条 · 罚款区间](数值规则.lean#L143) |
| [舟山市烟花爆竹经营燃放管理规定](原文/舟山市烟花爆竹经营燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e4416134b) | 17 | [第 15 条 · 罚款区间](数值规则.lean#L156) |
| [舟山市物业管理条例](原文/舟山市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d) | 69 | [第 19 条 · 期限余量](数值规则.lean#L169) |
| [舟山市瓶装燃气运输与配送管理规定](原文/舟山市瓶装燃气运输与配送管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc) | 27 | [第 24 条 · 罚款区间](数值规则.lean#L183) |
| [舟山市网格化服务管理条例](原文/舟山市网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599) | 46 | [第 28 条 · 期限余量](数值规则.lean#L196) |
| [舟山市人民代表大会常务委员会关于暂时停止实施海钓经营许可的决定](原文/舟山市人民代表大会常务委员会关于暂时停止实施海钓经营许可的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171823938a65ae4) | 待核 | — |
| [舟山市科技创新促进条例](原文/舟山市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619) | 47 | — |
| [舟山市陆源污水间接排放海洋管理规定](原文/舟山市陆源污水间接排放海洋管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340) | 13 | — |

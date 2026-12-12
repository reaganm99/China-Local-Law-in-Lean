# 珠海市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 17 件合计 **684 条**，1 件条数待核。已开始 15 件，含 55 条规则和 3 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

### [珠海市文明行为条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4)

2020年11月27日通过，2021年1月20日广东省人大常委会批准。

> 第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
> 餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
> （二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
> （三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。

[第 23 条 · 餐饮经营者行为规范（节俭消费提示制度及最低消费） · 查看 Lean 形式化](珠海市文明行为条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide
```

</details>

### [珠海市固体废物污染防治区域协同规定](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355)

索引公布日 2025-12-08。

> 第十八条　本规定自2026年1月1日起施行。

[第 18 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [珠海市文明行为条例](原文/珠海市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4) | 46 | [23](珠海市文明行为条例.lean#L16) · [第 46 条 · 施行日](条文补录001.lean#L400) |
| [珠海市制定法规条例](原文/珠海市制定法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e) | 68 | [第 51 条 · 期限余量](数值规则.lean#L11) · [第 55 条 · 日数余量](条文补录001.lean#L14) |
| [珠海市前山河流域协同保护规定](原文/珠海市前山河流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429bf869218d7) | 20 | [第 20 条 · 施行日](条文补录001.lean#L28) |
| [珠海市商品交易市场管理条例](原文/珠海市商品交易市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857845016d6) | 40 | [第 10 条 · 全部条件](条文补录001.lean#L41) · [第 11 条 · 日数余量](条文补录001.lean#L59) · [第 12 条 · 日数余量](条文补录001.lean#L72) · [第 13 条 · 日数余量](条文补录001.lean#L85) · [第 28 条 · 禁止行为](条文补录001.lean#L98) · [第 34 条 · 罚款区间](数值规则.lean#L24) · [第 35 条 · 任一情形](条文补录001.lean#L116) |
| [珠海市固体废物污染防治区域协同规定](原文/珠海市固体废物污染防治区域协同规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bd94ce60d3355) | 18 | [18](施行日期.lean#L1) |
| [珠海市地下管线管理条例](原文/珠海市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9) | 58 | [第 17 条 · 工作日数余量](条文补录001.lean#L132) · [第 36 条 · 禁止行为](条文补录001.lean#L146) · [第 43 条 · 期限余量](数值规则.lean#L40) · [第 50 条 · 任一情形](条文补录001.lean#L166) |
| [珠海市大型群众性活动安全管理条例](原文/珠海市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215) | 33 | [第 15 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 任一情形](条文补录001.lean#L182) · [第 27 条 · 罚款区间](条文补录001.lean#L198) · [第 28 条 · 罚款区间](条文补录001.lean#L211) · [第 29 条 · 罚款区间](条文补录001.lean#L224) |
| [珠海市律师执业保障条例](原文/珠海市律师执业保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c) | 32 | [第 18 条 · 期限余量](数值规则.lean#L67) |
| [珠海市房地产登记条例](原文/珠海市房地产登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5) | 47 | [第 15 条 · 日数余量](条文补录001.lean#L237) · [第 16 条 · 日数余量](条文补录001.lean#L250) · [第 25 条 · 日数余量](条文补录001.lean#L264) · [第 26 条 · 日数余量](条文补录001.lean#L277) · [第 27 条 · 任一情形](条文补录001.lean#L291) · [第 29 条 · 日数余量](条文补录001.lean#L313) · [第 30 条 · 任一情形](条文补录001.lean#L326) · [第 32 条 · 期限余量](数值规则.lean#L80) · [第 34 条 · 日数余量](条文补录001.lean#L344) · [第 35 条 · 日数余量](条文补录001.lean#L357) · [第 37 条 · 日数余量](条文补录001.lean#L370) · [第 38 条 · 罚款区间](条文补录001.lean#L383) |
| [珠海市政府非税收入管理条例](原文/珠海市政府非税收入管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211) | 32 | [第 30 条 · 罚款区间](数值规则.lean#L93) |
| [珠海市服务业环境管理条例](原文/珠海市服务业环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740a96264e51aa) | 32 | [第 9 条 · 罚款区间](条文补录001.lean#L413) · [第 14 条 · 罚款区间](条文补录001.lean#L427) · [第 15 条 · 罚款区间](条文补录001.lean#L441) · [第 17 条 · 罚款区间](条文补录001.lean#L456) · [第 18 条 · 罚款区间](条文补录001.lean#L470) · [第 30 条 · 期限余量](数值规则.lean#L106) |
| [珠海市档案条例](原文/珠海市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0b7ab1f91) | 49 | [第 29 条 · 期限余量](数值规则.lean#L119) · [第 45 条 · 任一情形](条文补录001.lean#L484) · [第 47 条 · 罚款区间](条文补录001.lean#L502) |
| [珠海市水上交通安全管理条例](原文/珠海市水上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229) | 52 | [第 43 条 · 任一情形](条文补录001.lean#L518) · [第 44 条 · 罚款区间](条文补录001.lean#L535) · [第 46 条 · 罚款区间](数值规则.lean#L137) · [第 47 条 · 罚款区间](条文补录001.lean#L548) · [第 48 条 · 罚款区间](条文补录001.lean#L561) · [第 49 条 · 任一情形](条文补录001.lean#L574) |
| [珠海市港口管理条例](原文/珠海市港口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea) | 44 | [第 35 条 · 禁止行为](条文补录001.lean#L590) · [第 36 条 · 罚款区间](数值规则.lean#L150) · [第 38 条 · 罚款区间](条文补录001.lean#L607) |
| [珠海市防治船舶污染水域条例](原文/珠海市防治船舶污染水域条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4) | 56 | [第 45 条 · 罚款区间](条文补录001.lean#L622) · [第 46 条 · 罚款区间](条文补录001.lean#L635) · [第 49 条 · 罚款区间](数值规则.lean#L163) · [第 50 条 · 罚款区间](条文补录001.lean#L648) |
| [珠海市供水用水管理条例](原文/珠海市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178002f1dcd19cc) | 待核 | — |
| [珠海市妇女权益保障条例](原文/珠海市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b) | 32 | — |
| [珠海市社会保险基金监督条例](原文/珠海市社会保险基金监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac) | 25 | — |

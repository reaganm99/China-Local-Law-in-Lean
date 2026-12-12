# 吉林市地方性法规

[返回吉林省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **42 件**。其中 42 件合计 **1,640 条**，0 件条数待核。已开始 24 件，含 23 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

### [吉林市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2)

2025年11月18日通过，2026年3月24日吉林省人大常委会批准，2026年3月27日公布。

> 第十二条　电梯销售单位销售的电梯和电梯部件，应当符合安全技术规范及相关标准的要求；其设计文件、产品质量合格证明、安装及使用维护保养说明等相关技术资料和文件应当齐全。

[第 12 条 · 全文 · 查看 Lean 形式化](吉林市电梯安全管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsSaleRequirements (safetyStandardsMet documentsComplete : Bool) : Prop :=
  safetyStandardsMet = true ∧ documentsComplete = true

theorem incomplete_documents_preclude_compliance (safetyStandardsMet : Bool) :
    ¬ meetsSaleRequirements safetyStandardsMet false := by
  intro meets
  cases meets.2

example : meetsSaleRequirements true true := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements true false := by unfold meetsSaleRequirements; decide
example : ¬ meetsSaleRequirements false true := by unfold meetsSaleRequirements; decide
```

</details>

### [吉林市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325)

索引公布日 2026-08-04。

> 第三十一条　本条例自2026年8月15日起施行。

[第 31 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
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
| [吉林市电梯安全管理条例](原文/吉林市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89a893ad50f2) | 35 | [12](吉林市电梯安全管理条例.lean#L15) |
| [吉林市住宅物业管理条例](原文/吉林市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04603d7b5bd9) | 39 | [第 37 条 · 期限余量](数值规则.lean#L11) |
| [吉林市住房公积金管理条例](原文/吉林市住房公积金管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68) | 31 | [第 25 条 · 期限余量](数值规则.lean#L25) |
| [吉林市国有土地上房屋征收与补偿条例](原文/吉林市国有土地上房屋征收与补偿条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5) | 73 | [第 24 条 · 期限余量](数值规则.lean#L38) |
| [吉林市地方立法条例](原文/吉林市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5) | 69 | [第 48 条 · 期限余量](数值规则.lean#L52) |
| [吉林市城区供热管理条例](原文/吉林市城区供热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da) | 64 | [第 21 条 · 期限余量](数值规则.lean#L65) |
| [吉林市城区养犬管理条例](原文/吉林市城区养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf8ee95d2497) | 24 | [第 19 条 · 罚款区间](数值规则.lean#L78) |
| [吉林市城市客运出租汽车管理条例](原文/吉林市城市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334) | 38 | [第 32 条 · 期限余量](数值规则.lean#L99) |
| [吉林市城市房屋安全管理条例](原文/吉林市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282982256c5b) | 51 | [第 17 条 · 期限余量](数值规则.lean#L113) |
| [吉林市城镇国有土地有偿使用条例](原文/吉林市城镇国有土地有偿使用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234) | 62 | [第 60 条 · 罚款区间](数值规则.lean#L135) |
| [吉林市工业遗产保护与利用条例](原文/吉林市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325) | 31 | [31](施行日期.lean#L1) |
| [吉林市房屋权属登记条例](原文/吉林市房屋权属登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447) | 56 | [第 22 条 · 期限余量](数值规则.lean#L148) |
| [吉林市文明祭祀管理条例](原文/吉林市文明祭祀管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024e96018616603f426460) | 14 | [第 9 条 · 罚款区间](数值规则.lean#L161) |
| [吉林市旅游条例](原文/吉林市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a458a8fda40d5) | 63 | [第 58 条 · 期限余量](数值规则.lean#L177) |
| [吉林市档案管理条例](原文/吉林市档案管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2) | 36 | [第 22 条 · 期限余量](数值规则.lean#L190) |
| [吉林市民办教育促进条例](原文/吉林市民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a) | 41 | [第 27 条 · 期限余量](数值规则.lean#L211) |
| [吉林市气象灾害防御条例](原文/吉林市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b) | 40 | [第 35 条 · 期限余量](数值规则.lean#L226) |
| [吉林市水土保持条例](原文/吉林市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1) | 31 | [第 27 条 · 罚款区间](数值规则.lean#L239) |
| [吉林市清真食品管理条例](原文/吉林市清真食品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879) | 16 | [第 11 条 · 罚款区间](数值规则.lean#L260) |
| [吉林市烟草专卖管理若干规定](原文/吉林市烟草专卖管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a) | 17 | [第 7 条 · 期限余量](数值规则.lean#L273) |
| [吉林市爱国卫生工作条例](原文/吉林市爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191742807a961f1) | 39 | [第 38 条 · 罚款区间](数值规则.lean#L287) |
| [吉林市物业管理条例](原文/吉林市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824c167670e) | 91 | [第 21 条 · 期限余量](数值规则.lean#L303) |
| [吉林市防洪条例](原文/吉林市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7) | 24 | [第 22 条 · 罚款区间](数值规则.lean#L321) |
| [吉林市高危体育经营活动管理条例](原文/吉林市高危体育经营活动管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189bf93fbe02134) | 17 | [第 6 条 · 期限余量](数值规则.lean#L338) |
| [吉林市中小学校校园校舍管理条例](原文/吉林市中小学校校园校舍管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d5c16a290a1e) | 30 | — |
| [吉林市人民代表大会专门委员会工作条例](原文/吉林市人民代表大会专门委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470) | 28 | — |
| [吉林市人民代表大会议事规则](原文/吉林市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2) | 57 | — |
| [吉林市人民防空工程设施管理条例](原文/吉林市人民防空工程设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2) | 37 | — |
| [吉林市国民经济和社会发展计划审批监督条例](原文/吉林市国民经济和社会发展计划审批监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce) | 27 | — |
| [吉林市城市园林绿化条例](原文/吉林市城市园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666def3f501b6) | 25 | — |
| [吉林市工业节约能源条例](原文/吉林市工业节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf94d8221ecb) | 34 | — |
| [吉林市市政设施管理条例](原文/吉林市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59) | 67 | — |
| [吉林市文明行为促进条例](原文/吉林市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b) | 21 | — |
| [吉林市无偿献血条例](原文/吉林市无偿献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bf9ba50024d7) | 24 | — |
| [吉林市无规定动物疫病区建设管理条例](原文/吉林市无规定动物疫病区建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161283081d5740b) | 40 | — |
| [吉林市森林资源管理条例](原文/吉林市森林资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205) | 39 | — |
| [吉林市殡葬管理条例](原文/吉林市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae) | 27 | — |
| [吉林市河道管理条例](原文/吉林市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2) | 40 | — |
| [吉林市科学技术协会条例](原文/吉林市科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e713971d3) | 23 | — |
| [吉林市科学技术进步条例](原文/吉林市科学技术进步条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e) | 53 | — |
| [吉林市绿化管理条例](原文/吉林市绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b) | 36 | — |
| [吉林市餐厨垃圾管理条例](原文/吉林市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830d2207462) | 30 | — |

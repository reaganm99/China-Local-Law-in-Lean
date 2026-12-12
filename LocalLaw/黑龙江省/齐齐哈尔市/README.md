# 齐齐哈尔市地方性法规

[返回黑龙江省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **26 件**。其中 24 件合计 **805 条**，2 件条数待核。已开始 24 件，含 176 条规则和 7 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [齐齐哈尔市梅里斯达斡尔族区条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5)

施行日 1998-08-18。

> 第九条　梅里斯达斡尔族区人民代表大会代表中，各民族都应当有适当的名额，其中达斡尔族代表应占百分之二十以上。

[第 9 条 · 区人大代表民族名额 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人大代表民族名额。代表总数须为正，达斡尔族代表占比至少为五分之一，且各民族名额适当。各民族名额是否适当作为输入。 -/
def congressComposition (total daur : Nat) (appropriateSeats : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧ appropriateSeats = true

theorem congressDaurMinimum {total daur : Nat} {seats : Bool}
    (h : congressComposition total daur seats) : total ≤ 5 * daur :=
  h.2.2.1

example : congressComposition 20 4 true := by
  unfold congressComposition
  decide

example : ¬ congressComposition 21 4 true := by
  unfold congressComposition
  decide
```

</details>

> 第十条　梅里斯达斡尔族区人民代表大会常务委员会组成人员中，达斡尔族公民应当占百分之二十以上，其他少数民族也应有适当名额。区人大常务委员会中应当有达斡尔族公民担任主任或副主任。

[第 10 条 · 区人大常委会组成人员及领导职务 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人大常委会组成人员及领导职务。达斡尔族组成人员须占至少五分之一，其他少数民族名额须适当，且主任与副主任至少有一个职务由达斡尔族公民担任。副主任输入表示是否至少有一位达斡尔族公民。 -/
def standingCommitteeComposition (total daur : Nat)
    (otherSeatsAppropriate chairDaur anyDeputyDaur : Bool) : Prop :=
  0 < total ∧ daur ≤ total ∧ total ≤ 5 * daur ∧
    otherSeatsAppropriate = true ∧ (chairDaur = true ∨ anyDeputyDaur = true)

theorem deputyRequiredIfChairNonDaur {total daur : Nat}
    {seats deputy : Bool} (h : standingCommitteeComposition total daur seats false deputy) :
    deputy = true := by
  rcases h.2.2.2.2 with hChair | hDeputy
  · cases hChair
  · exact hDeputy

example : standingCommitteeComposition 15 3 true false true := by
  unfold standingCommitteeComposition
  decide

example : ¬ standingCommitteeComposition 15 3 true false false := by
  unfold standingCommitteeComposition
  decide
```

</details>

> 第十一条　梅里斯达斡尔族区人民政府区长由达斡尔族公民担任，副区长中至少有一名达斡尔族公民。政府组成人员应配备一定比例的达斡尔族和其他少数民族干部。

[第 11 条 · 区人民政府领导职务及组成人员 · 查看 Lean 形式化](齐齐哈尔市梅里斯达斡尔族区条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区人民政府领导职务及组成人员。区长须为达斡尔族，且至少有一名达斡尔族副区长。达斡尔族干部及其他少数民族干部所占比例是否符合规定分别作为输入。 -/
def governmentComposition (headDaur : Bool) (daurDeputyCount : Nat)
    (daurRatioMet otherMinorityRatioMet : Bool) : Prop :=
  headDaur = true ∧ 1 ≤ daurDeputyCount ∧
    daurRatioMet = true ∧ otherMinorityRatioMet = true

theorem noDaurDistrictDeputyFails : ¬ governmentComposition true 0 true true := by
  unfold governmentComposition
  decide

example : governmentComposition true 1 true true := by
  unfold governmentComposition
  decide

example : ¬ governmentComposition true 1 true false := by
  unfold governmentComposition
  decide
```

</details>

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
| [齐齐哈尔市梅里斯达斡尔族区条例](原文/齐齐哈尔市梅里斯达斡尔族区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818edf959b5) | 35 | [9](齐齐哈尔市梅里斯达斡尔族区条例.lean#L11) · [10](齐齐哈尔市梅里斯达斡尔族区条例.lean#L31) · [11](齐齐哈尔市梅里斯达斡尔族区条例.lean#L56) |
| [齐齐哈尔市中小学校用地保护条例](原文/齐齐哈尔市中小学校用地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818aabe5969) | 18 | [第 10 条 · 禁止](行为规范001.lean#L12) |
| [齐齐哈尔市人民代表大会及其常务委员会立法条例](原文/齐齐哈尔市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890) | 52 | [第 27 条 · 过半数](条文补录101.lean#L13) · [第 38 条 · 数量下限](条文补录101.lean#L26) · [第 42 条 · 过半数](条文补录101.lean#L38) · [第 47 条 · 期限余量](数值规则.lean#L11) |
| [齐齐哈尔市人民代表大会常务委员会议事规则](原文/齐齐哈尔市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259) | 37 | [第 7 条 · 过半数](条文补录101.lean#L53) · [第 9 条 · 义务](行为规范001.lean#L26) · [第 25 条 · 期限余量](数值规则.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L30) · [第 33 条 · 过半数](条文补录101.lean#L66) |
| [齐齐哈尔市住宅物业管理条例](原文/齐齐哈尔市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b9360c8f405e) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L37) · [第 11 条 · 日数余量](条文补录001.lean#L14) · [第 13 条 · 期限余量](数值规则.lean#L40) · [第 14 条 · 日数余量](条文补录001.lean#L28) · [第 15 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 18 条 · 日数余量](条文补录001.lean#L42) · [第 24 条 · 义务](行为规范001.lean#L41) · [第 28 条 · 罚款区间](条文补录001.lean#L57) · [第 29 条 · 罚款区间](条文补录001.lean#L70) · [第 30 条 · 罚款区间](条文补录001.lean#L83) |
| [齐齐哈尔市再生资源回收利用管理条例](原文/齐齐哈尔市再生资源回收利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02) | 34 | [第 5 条 · 义务](行为规范001.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L52) · [第 12 条 · 期限余量](数值规则.lean#L54) · [第 13 条 · 分项义务](条文补录301.lean#L30) · [第 19 条 · 义务](行为规范001.lean#L56) · [第 20 条 · 分项义务](条文补录301.lean#L52) · [第 22 条 · 日数余量](条文补录001.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L60) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 29 条 · 罚款区间](条文补录001.lean#L109) |
| [齐齐哈尔市农业技术推广条例](原文/齐齐哈尔市农业技术推广条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9) | 39 | [第 4 条 · 分项义务](条文补录301.lean#L74) · [第 7 条 · 义务](行为规范001.lean#L71) · [第 17 条 · 义务](行为规范001.lean#L75) · [第 18 条 · 义务](行为规范001.lean#L79) · [第 19 条 · 数量下限](条文补录101.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L83) · [第 28 条 · 义务](行为规范001.lean#L87) · [第 30 条 · 义务](行为规范001.lean#L91) · [第 39 条 · 施行日](条文补录001.lean#L124) |
| [齐齐哈尔市历史街区历史建筑保护条例](原文/齐齐哈尔市历史街区历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60) | 53 | [第 10 条 · 义务](行为规范001.lean#L98) · [第 17 条 · 义务](行为规范001.lean#L102) · [第 30 条 · 工作日数余量](条文补录001.lean#L137) · [第 35 条 · 日数余量](条文补录001.lean#L151) · [第 36 条 · 分项义务](条文补录301.lean#L95) · [第 40 条 · 期限余量](数值规则.lean#L67) · [第 42 条 · 分项禁止](条文补录301.lean#L114) · [第 47 条 · 罚款区间](条文补录001.lean#L164) · [第 48 条 · 罚款区间](条文补录001.lean#L182) |
| [齐齐哈尔市城乡规划条例](原文/齐齐哈尔市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d) | 61 | [第 6 条 · 义务](行为规范001.lean#L109) · [第 17 条 · 数量下限](条文补录101.lean#L91) · [第 18 条 · 期限余量](数值规则.lean#L80) · [第 23 条 · 列举情形之一](条文补录301.lean#L134) · [第 30 条 · 义务](行为规范001.lean#L113) · [第 40 条 · 数量上限](条文补录101.lean#L104) · [第 43 条 · 数量上限](条文补录101.lean#L116) · [第 45 条 · 义务](行为规范001.lean#L117) · [第 46 条 · 义务](行为规范001.lean#L121) · [第 51 条 · 任一情形](条文补录001.lean#L198) · [第 57 条 · 罚款区间](条文补录001.lean#L218) · [第 58 条 · 罚款区间](条文补录001.lean#L232) · [第 59 条 · 数量下限](条文补录101.lean#L127) |
| [齐齐哈尔市城市供水用水管理条例](原文/齐齐哈尔市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45) | 43 | [第 5 条 · 义务](行为规范001.lean#L128) · [第 15 条 · 义务](行为规范001.lean#L132) · [第 25 条 · 义务](行为规范001.lean#L136) · [第 26 条 · 义务](行为规范001.lean#L140) · [第 27 条 · 义务](行为规范001.lean#L144) · [第 28 条 · 义务](行为规范001.lean#L148) · [第 29 条 · 提前量](条文补录101.lean#L140) · [第 31 条 · 义务](行为规范001.lean#L152) · [第 32 条 · 禁止行为](条文补录001.lean#L247) · [第 33 条 · 数量下限](条文补录101.lean#L153) · [第 35 条 · 义务](行为规范001.lean#L156) · [第 36 条 · 罚款区间](数值规则.lean#L94) · [第 37 条 · 罚款区间](条文补录001.lean#L268) · [第 38 条 · 罚款区间](条文补录001.lean#L281) · [第 39 条 · 罚款区间](条文补录001.lean#L294) · [第 40 条 · 罚款区间](条文补录001.lean#L307) |
| [齐齐哈尔市城市供热管理规定](原文/齐齐哈尔市城市供热管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d019351a088c) | 24 | [第 15 条 · 任一情形](条文补录001.lean#L320) · [第 22 条 · 罚款区间](数值规则.lean#L107) |
| [齐齐哈尔市城市绿化条例](原文/齐齐哈尔市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8724282c4470) | 25 | [第 9 条 · 义务](行为规范001.lean#L163) · [第 11 条 · 义务](行为规范001.lean#L167) · [第 14 条 · 禁止](行为规范001.lean#L171) · [第 16 条 · 禁止](行为规范001.lean#L175) · [第 17 条 · 日数余量](条文补录001.lean#L339) · [第 19 条 · 倍数罚款](条文补录101.lean#L164) · [第 20 条 · 罚款区间](条文补录001.lean#L352) · [第 21 条 · 倍数罚款](条文补录101.lean#L178) · [第 22 条 · 罚款区间](条文补录001.lean#L365) · [第 23 条 · 倍数罚款](条文补录101.lean#L192) · [25](施行日期.lean#L1) |
| [齐齐哈尔市城市道路管理条例](原文/齐齐哈尔市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca) | 42 | [第 6 条 · 义务](行为规范001.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L186) · [第 14 条 · 义务](行为规范001.lean#L190) · [第 19 条 · 禁止](行为规范001.lean#L194) · [第 21 条 · 任一情形](条文补录001.lean#L382) · [第 22 条 · 数量上限](条文补录101.lean#L206) · [第 28 条 · 禁止行为](条文补录001.lean#L405) · [第 33 条 · 数量上限](条文补录101.lean#L217) · [第 36 条 · 义务](行为规范001.lean#L198) · [第 38 条 · 罚款区间](数值规则.lean#L123) · [第 39 条 · 罚款区间](条文补录001.lean#L423) |
| [齐齐哈尔市城镇排水与污水处理条例](原文/齐齐哈尔市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 13 条 · 义务](行为规范001.lean#L19) |
| [齐齐哈尔市城镇燃气管理条例](原文/齐齐哈尔市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L170) · [第 5 条 · 日数余量](条文补录001.lean#L445) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 9 条 · 义务](行为规范001.lean#L209) · [第 11 条 · 义务](行为规范001.lean#L213) · [第 13 条 · 义务](行为规范001.lean#L217) · [第 19 条 · 义务](行为规范001.lean#L221) · [第 21 条 · 罚款区间](条文补录001.lean#L460) · [第 22 条 · 罚款区间](数值规则.lean#L139) · [第 26 条 · 施行日](条文补录001.lean#L473) |
| [齐齐哈尔市市容和环境卫生管理条例](原文/齐齐哈尔市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 6 条 · 义务](行为规范001.lean#L228) · [第 7 条 · 义务](行为规范001.lean#L232) · [第 17 条 · 禁止](行为规范001.lean#L236) · [第 21 条 · 义务](行为规范001.lean#L240) · [第 22 条 · 义务](行为规范001.lean#L244) · [第 25 条 · 义务](行为规范001.lean#L248) · [第 35 条 · 罚款区间](数值规则.lean#L152) · [第 36 条 · 罚款区间](条文补录001.lean#L486) |
| [齐齐哈尔市文明行为促进条例](原文/齐齐哈尔市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a) | 21 | [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 21 条 · 施行日](条文补录001.lean#L499) |
| [齐齐哈尔市旅游条例](原文/齐齐哈尔市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca6f36e83aa1) | 25 | [第 5 条 · 义务](行为规范001.lean#L255) · [第 8 条 · 义务](行为规范001.lean#L259) · [第 12 条 · 义务](行为规范001.lean#L263) · [第 14 条 · 义务](行为规范001.lean#L267) · [第 15 条 · 义务](行为规范001.lean#L271) · [第 16 条 · 义务](行为规范001.lean#L275) · [第 19 条 · 任一情形](条文补录001.lean#L512) · [第 21 条 · 任一情形](条文补录001.lean#L530) · [第 24 条 · 罚款区间](数值规则.lean#L165) |
| [齐齐哈尔市档案条例](原文/齐齐哈尔市档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85c3f9b81e40) | 19 | [第 2 条 · 地域和事项](条文补录301.lean#L219) · [第 6 条 · 分项义务](条文补录301.lean#L236) · [第 11 条 · 义务](行为规范001.lean#L282) · [第 19 条 · 施行日](条文补录001.lean#L548) |
| [齐齐哈尔市残疾人保障条例](原文/齐齐哈尔市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 4 条 · 义务](行为规范001.lean#L289) · [第 11 条 · 义务](行为规范001.lean#L293) · [第 15 条 · 义务](行为规范001.lean#L297) · [第 17 条 · 义务](行为规范001.lean#L301) · [第 22 条 · 义务](行为规范001.lean#L305) · [第 24 条 · 义务](行为规范001.lean#L309) · [第 25 条 · 义务](行为规范001.lean#L313) · [第 27 条 · 义务](行为规范001.lean#L317) · [第 32 条 · 义务](行为规范001.lean#L321) · [第 33 条 · 义务](行为规范001.lean#L325) · [第 38 条 · 义务](行为规范001.lean#L329) · [第 44 条 · 施行日](条文补录001.lean#L561) |
| [齐齐哈尔市殡葬管理条例](原文/齐齐哈尔市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879308a368e) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L271) · [第 15 条 · 分项义务](条文补录301.lean#L287) · [第 22 条 · 罚款区间](数值规则.lean#L178) · [第 23 条 · 罚款区间](条文补录001.lean#L574) · [第 24 条 · 罚款上限](条文补录101.lean#L229) · [第 26 条 · 任一情形](条文补录001.lean#L588) |
| [齐齐哈尔市水资源管理条例](原文/齐齐哈尔市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4a7b1382bf2) | 36 | [第 3 条 · 地域和事项](条文补录301.lean#L304) · [第 16 条 · 日数余量](条文补录001.lean#L605) · [第 19 条 · 义务](行为规范001.lean#L336) · [第 20 条 · 义务](行为规范001.lean#L340) · [第 21 条 · 义务](行为规范001.lean#L344) · [第 23 条 · 日数余量](条文补录001.lean#L618) · [第 24 条 · 日数余量](条文补录001.lean#L632) · [第 25 条 · 义务](行为规范001.lean#L348) · [第 28 条 · 日数余量](条文补录001.lean#L645) · [第 31 条 · 禁止行为](条文补录001.lean#L659) · [第 32 条 · 任一情形](条文补录001.lean#L678) · [第 33 条 · 罚款区间](数值规则.lean#L191) |
| [齐齐哈尔市违法建设治理条例](原文/齐齐哈尔市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac54f7626fc) | 21 | [第 8 条 · 工作日数余量](条文补录001.lean#L696) · [第 10 条 · 义务](行为规范001.lean#L355) · [第 12 条 · 期限余量](数值规则.lean#L209) · [第 13 条 · 数量下限](条文补录101.lean#L240) · [第 21 条 · 施行日](条文补录001.lean#L709) |
| [齐齐哈尔市限制养犬规定](原文/齐齐哈尔市限制养犬规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a14d05b08) | 27 | [第 9 条 · 年满周岁](条文补录101.lean#L251) · [第 12 条 · 分项义务](条文补录301.lean#L320) · [第 17 条 · 罚款区间](条文补录001.lean#L722) · [第 20 条 · 罚款区间](数值规则.lean#L227) · [第 21 条 · 罚款区间](条文补录001.lean#L735) · [第 22 条 · 罚款区间](条文补录001.lean#L748) |
| [齐齐哈尔市城市房屋安全管理条例](原文/齐齐哈尔市城市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123f2952ce) | 待核 | — |
| [齐齐哈尔市防震减灾条例](原文/齐齐哈尔市防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818e3ac59a9) | 待核 | — |

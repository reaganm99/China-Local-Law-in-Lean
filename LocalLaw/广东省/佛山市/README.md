# 佛山市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 796 / 796 个可计条号，其中 776 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [佛山市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965)

索引公布日 2024-08-09，施行日 2024-08-09。

> 第三条　建立健全社区（村）党组织领导下的居民委员会、村民委员会、业主、业主委员会、物业服务人协调运行机制，推进综合网格管理，将物业管理纳入基层社会治理体系。

[第 3 条 · 协调运行机制和基层治理 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协调运行机制和基层治理。社区或村党组织领导下建立协调运行机制，并将物业管理纳入基层社会治理体系。 -/
def communityGovernanceMeasures (coordinatedUnderPartyLeadership includedInGovernance : Bool) : Bool := coordinatedUnderPartyLeadership && includedInGovernance
theorem communityGovernanceMeasuresCases : communityGovernanceMeasures true true = true ∧ communityGovernanceMeasures true false = false := by decide
example : communityGovernanceMeasures true true = true := by decide
example : communityGovernanceMeasures true false = false := by decide
```

</details>

> 第八条　居民委员会、村民委员会协助区人民政府住房城乡建设主管部门、街道办事处、镇人民政府，做好辖区内物业管理工作，依法对设立业主大会、选举业主委员会等给予指导和协助。

[第 8 条 · 设立和选举指导协助 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立和选举指导协助。居民委员会、村民委员会对设立业主大会和选举业主委员会依法给予指导与协助。 -/
def residentsCommitteeSupport (guidance assistance : Bool) : Bool := guidance && assistance
theorem residentsCommitteeSupportCases : residentsCommitteeSupport true true = true ∧ residentsCommitteeSupport true false = false := by decide
example : residentsCommitteeSupport true true = true := by decide
example : residentsCommitteeSupport true false = false := by decide
```

</details>

> 第十五条　首次业主大会会议未表决通过有关事项的，按照如下规定处理：
> （一）选举产生业主委员会，但是未通过管理规约、业主大会议事规则的，业主委员会应当根据业主大会会议讨论情况对管理规约、业主大会议事规则进行修改，并再次组织业主大会会议进行表决；
> （二）已经通过管理规约和业主大会议事规则，但未选举产生业主委员会的，街道办事处、镇人民政府应当协助召开业主大会会议，并组织选举产生业主委员会；
> （三）未通过管理规约、业主大会议事规则，且未选举产生业主委员会的，街道办事处、镇人民政府应当根据业主的申请，协助召开业主大会会议，通过管理规约或业主大会议事规则，选举产生业主委员会。
> 经全体业主依法决定共同履行业主大会、业主委员会职责的，不受前款规定限制。

[第 15 条 · 第一项及第二款例外 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项及第二款例外。已选出委员会且规约和议事规则均未通过、全体业主未依法决定共同履职时，委员会应修改后重新组织表决。 -/
def committeeMustReviseAndReconvene (elected covenantPassed proceduresPassed jointDecision : Bool) : Bool := elected && !covenantPassed && !proceduresPassed && !jointDecision
theorem committeeMustReviseAndReconveneCases : committeeMustReviseAndReconvene true false false false = true ∧ committeeMustReviseAndReconvene true false false true = false := by decide
example : committeeMustReviseAndReconvene true false false false = true := by decide
example : committeeMustReviseAndReconvene true false false true = false := by decide
```

</details>

> 第三十八条　物业服务人应当按照法律法规的规定和物业服务合同的约定，制定物业管理区域安全防范应急预案，做好物业管理区域内的公共秩序维护、安全管理等工作，采取必要的安全保障措施防止从建筑物中抛掷或者坠落物品，执行政府依法实施的应急处置措施和其他管理措施，积极协助有关部门开展工作。

[第 38 条 · 执行政府管理措施和部门协助 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执行政府管理措施和部门协助。物业服务人执行政府依法实施的管理措施，并协助有关部门开展工作。 -/
def propertyServiceAdministrativeCooperation (lawfulMeasuresImplemented departmentsAssisted : Bool) : Bool := lawfulMeasuresImplemented && departmentsAssisted
theorem propertyServiceAdministrativeCooperationCases : propertyServiceAdministrativeCooperation true true = true ∧ propertyServiceAdministrativeCooperation true false = false := by decide
example : propertyServiceAdministrativeCooperation true true = true := by decide
example : propertyServiceAdministrativeCooperation true false = false := by decide
```

</details>

> 第三十九条　物业服务人在物业服务活动中，不得有下列行为：
> （一）将一个物业管理区域内的全部物业管理业务整体转让；
> （二）挪用、擅自使用或者诱导业主挪用、滥用住宅专项维修资金；
> （三）擅自改变物业服务用房用途；
> （四）擅自改变物业管理区域内按照规划建设的共有部位和共用设施设备用途；
> （五）不按规定将依法收取的公共电信设施占用场地使用费，以及利用公共场地、共用部位、共用设施设备开展经营性活动的收益等列入公共收益；
> （六）将应当由物业服务人或者他人承担的用水、用电、用气等费用列入业主公摊费用；
> （七）以签订虚假合同的方式出租物业共用部位、共用设施设备；
> （八）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益；
> （九）擅自利用公共场地、共用部位、共用设施设备进行经营；超出物业服务合同约定占用业主共有停车位。
> （十）物业服务合同终止时，不按规定办理查验设施设备、移交资料财物、退出物业管理区域；
> （十一）与物业管理招标人或者其他物业管理投标人相互串通，以不正当手段谋取中标；
> （十二）指定业主购买特定商品或者服务，指定装修物料搬运队伍；
> （十三）发现业主实施违法建设或者违反管理规约的行为，不制止、不报告；
> （十四）限制通讯、有线电视等单位实施网络接入或者改造；
> （十五）无正当理由拒绝供水、供电、供气等公共经营企业员工开展安全检查、抢修、维修等活动；
> （十六）其他损害业主权益，影响住宅小区环境等行为。

[第 39 条 · 第一项整体转让 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项整体转让。物业服务人不得整体转让一个物业管理区域内的全部物业管理业务。 -/
def wholeTransferBanComplies (transferredAsWhole allAreaBusiness : Bool) : Bool := !(transferredAsWhole && allAreaBusiness)
theorem wholeTransferBanCompliesCases : wholeTransferBanComplies false true = true ∧ wholeTransferBanComplies true true = false := by decide
example : wholeTransferBanComplies false true = true := by decide
example : wholeTransferBanComplies true true = false := by decide
```

</details>

> 第四十六条　共用物业设施设备的维修、更新、改造和养护，除依法或者根据物业服务合同应当由建设单位或者物业服务人承担外，其费用按照下列规定划分：
> （一）物业管理区域内共用设施设备由全体业主按照拥有的物业专有部分面积占比共同承担；
> （二）单幢房屋共用设施设备由该幢房屋的业主按照拥有的专有部分房屋面积占比共同承担；
> （三）属于人为损坏的，由损坏者负责恢复原状，造成损失的依法承担赔偿责任。

[第 46 条 · 第一项费用分摊 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项费用分摊。排除建设单位或物业服务人依法或依约承担及人为损坏情形后，区域共有设施费用由区域内业主按专有面积占比分担。 -/
def commonAreaExpenseShare (totalExpense ownerArea totalExclusiveArea assessedShare : Nat) : Bool :=
  totalExclusiveArea > 0 && ownerArea ≤ totalExclusiveArea &&
  assessedShare * totalExclusiveArea == totalExpense * ownerArea
theorem commonAreaExpenseShareCases : commonAreaExpenseShare 100 20 50 40 = true ∧ commonAreaExpenseShare 100 20 50 41 = false := by decide
example : commonAreaExpenseShare 100 20 50 40 = true := by decide
example : commonAreaExpenseShare 100 20 50 41 = false := by decide
```

</details>

> 第七十一条　违反本条例第四十二条第一款有关规定，不再续聘的物业服务人不退出物业管理区域的，由市、区人民政府住房城乡建设主管部门责令限期退出；逾期拒不退出的，按照下列规定予以处罚：
> （一）强行提供物业服务并向业主收取物业服务费用的，责令退还已收取的物业服务费用，限期退出物业管理区域，并处五万元以上十万元以下罚款；
> （二）拒绝办理交接的，责令改正，拒不改正的处五万元以上十万元以下罚款。

[第 71 条 · 第一项罚款幅度 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项罚款幅度。逾期拒不退出且强行提供服务并向业主收费的，罚款金额介于五万元至十万元，包含两端。 -/
def forcedServiceFineInRange (fine : Nat) : Bool := 50000 ≤ fine && fine ≤ 100000
theorem forcedServiceFineInRangeCases : forcedServiceFineInRange 100000 = true ∧ forcedServiceFineInRange 100001 = false := by decide
example : forcedServiceFineInRange 100000 = true := by decide
example : forcedServiceFineInRange 100001 = false := by decide
```

</details>

> 第七十六条　本条例所称物业管理区域显著位置，包括但不限于物业管理区域出入口、楼宇出入口、公告栏、公共建筑物的立面、物业管理区域内道路的两侧、物业服务中心、公共休闲区域等位置。

[第 76 条 · 明列的显著位置 · 查看 Lean 形式化](佛山市住宅物业管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列的显著位置。物业管理区域或楼宇出入口、公告栏等明列位置可以作为显著位置。 -/
def expresslyListedNoticeLocation (areaEntrance buildingEntrance noticeBoard publicFacade roadSide serviceCenter recreationArea : Bool) : Bool := areaEntrance || buildingEntrance || noticeBoard || publicFacade || roadSide || serviceCenter || recreationArea
theorem expresslyListedNoticeLocationCases : expresslyListedNoticeLocation false false true false false false false = true ∧ expresslyListedNoticeLocation false false false false false false false = false := by decide
example : expresslyListedNoticeLocation false false true false false false false = true := by decide
example : expresslyListedNoticeLocation false false false false false false false = false := by decide
```

</details>

### [佛山市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4)

索引公布日 2020-04-02，施行日 2020-05-01。

> 第十二条　城市市区范围内禁止饲养烈性犬，盲人饲养的导盲犬、肢体重残人士饲养的扶助犬除外。
> 烈性犬的标准及名录，由市人民政府农业农村主管部门会同城市管理和综合执法部门、公安机关等确定，并自本条例实施之日起两个月内向社会公布。

[第 12 条 · 城市市区内烈性犬饲养禁令 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市市区内烈性犬饲养禁令。盲人饲养导盲犬和肢体重残人士饲养扶助犬例外 -/
def keepingProhibited (urban fierce blindGuide disabilityAssistance : Bool) : Bool :=
  urban && fierce && !(blindGuide || disabilityAssistance)

theorem guideDogException (urban fierce disabilityAssistance : Bool) :
    keepingProhibited urban fierce true disabilityAssistance = false := by
  simp [keepingProhibited]

example : keepingProhibited true true false false = true := by decide
example : keepingProhibited true true false true = false := by decide
```

</details>

> 第三十四条　设立从事犬只诊疗活动的机构，应当依法办理商事登记手续，并按照动物防疫相关规定向经营场所所在地的区人民政府农业农村主管部门提出申请，取得动物诊疗许可证。

[第 34 条 · 设立从事犬只诊疗活动的机构 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设立从事犬只诊疗活动的机构。应依法办理商事登记，并按动物防疫相关规定向经营场所所在区的农业农村主管部门申请并取得动物诊疗许可证。 -/
def establishmentRequirements (registered appliedToLocalDistrict
    preventionRulesFollowed licensed : Bool) : Bool :=
  registered && appliedToLocalDistrict && preventionRulesFollowed && licensed

theorem establishment_requires_license (registered district rules : Bool) :
    establishmentRequirements registered district rules false = false := by
  simp [establishmentRequirements]

example : establishmentRequirements true true true true = true := by decide
example : establishmentRequirements true true true false = false := by decide
example : establishmentRequirements true false true true = false := by decide
```

</details>

> 第四十一条　有下列行为之一的，由农业农村主管部门按照《中华人民共和国动物防疫法》的有关规定处罚：
> 违反本条例第十一条第一款规定，养犬人未送饲养的犬只接受狂犬病免疫接种的；
> 违反本条例第三十四条规定，未取得动物诊疗许可证设立从事犬只诊疗活动的机构的；
> 违反本条例第三十五条规定，销售的犬只未附有检疫证明的；
> 违反本条例第三十六条规定，展览、演出、比赛等大型活动的犬只未附有检疫证明的。

[第 41 条 · 农业农村主管部门依动物防疫法有关规定处罚的四类事由 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村主管部门依动物防疫法有关规定处罚的四类事由。对未送犬只接受狂犬病免疫接种、无证设立犬只诊疗机构、销售犬只未附检疫证明和大型活动犬只未附检疫证明，分别识别条文列举的处罚事由。 -/
def agriculturePenaltyGround (missedRabiesImmunization
    unlicensedEstablishment saleWithoutCertificate eventWithoutCertificate : Bool) : Bool :=
  missedRabiesImmunization || unlicensedEstablishment ||
    saleWithoutCertificate || eventWithoutCertificate

theorem event_without_certificate_triggers (missed unlicensed sale : Bool) :
    agriculturePenaltyGround missed unlicensed sale true = true := by
  simp [agriculturePenaltyGround]

example : agriculturePenaltyGround false false false true = true := by decide
example : agriculturePenaltyGround false true false false = true := by decide
example : agriculturePenaltyGround false false false false = false := by decide
```

</details>

> 第四十四条　有下列行为之一的，由公安机关按照《中华人民共和国治安管理处罚法》的有关规定处罚：
> 违反本条例第十四条第一款规定，伪造、变造或者买卖犬只备案证明、犬牌、电子识别标识，买卖或者使用伪造、变造的犬只备案证明、犬牌、电子识别标识的；
> （二）违反本条例第二十五条规定，因饲养犬只产生噪声干扰他人正常生活的；
> （三）违反本条例第二十六条第一款规定，驱使犬只伤害他人或者养犬人放任犬只恐吓他人的。

[第 44 条 · 公安机关依治安管理处罚法有关规定处罚的事由 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关依治安管理处罚法有关规定处罚的事由。分别识别第十四条第一款所列备案凭证及标识违法行为、犬只噪声干扰他人正常生活以及第二十六条第一款所列伤害或恐吓行为。 -/
def policePenaltyGround (identificationViolation noiseFromKeeping
    disruptsNormalLife directedHarm permittedIntimidation : Bool) : Bool :=
  identificationViolation || (noiseFromKeeping && disruptsNormalLife) ||
    directedHarm || permittedIntimidation

theorem disruptive_dog_noise_triggers (identification harm intimidation : Bool) :
    policePenaltyGround identification true true harm intimidation = true := by
  simp [policePenaltyGround]

example : policePenaltyGround false true true false false = true := by decide
example : policePenaltyGround false true false false false = false := by decide
example : policePenaltyGround false false false false true = true := by decide
```

</details>

> 第四十五条　违反本条例第十四条第二款规定，未申请补发犬只备案证明、犬牌的，由城市管理和综合执法部门责令三个工作日内申请办理补办手续；逾期不改正的，处每只五百元罚款。

[第 45 条 · 备案证明、犬牌未申请补发的行政处理 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案证明、犬牌未申请补发的行政处理。责令三个工作日内申请补办，逾期不改正按每只五百元罚款 -/
def replacementOrderDays (failedToApply : Bool) : Option Nat :=
  if failedToApply then some 3 else none

def replacementFine (failedToApply overdueUncorrected : Bool) (dogs : Nat) : Nat :=
  if failedToApply && overdueUncorrected then dogs * 500 else 0

theorem replacementFineAdd (a b : Nat) :
    replacementFine true true (a + b) =
      replacementFine true true a + replacementFine true true b := by
  simp [replacementFine, Nat.add_mul]

example : replacementOrderDays true = some 3 ∧ replacementFine true true 2 = 1000 := by decide
example : replacementFine true false 2 = 0 := by decide
```

</details>

> 第五十三条　违反本条例第三十八条规定，占用道路、桥梁、人行天桥、地下通道等公共场所饲养、经营犬只的，由城市管理和综合执法部门责令改正，处一千元以上五千元以下罚款。
> 附则

[第 53 条 · 占用公共场所饲养或经营犬只 · 查看 Lean 形式化](佛山市养犬管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用公共场所饲养或经营犬只。违规时责令改正并处一千至五千元罚款 -/
def occupationCorrectionOrdered (publicPlace keeping selling : Bool) : Bool :=
  publicPlace && (keeping || selling)

def occupationFineInRange (amount : Nat) : Prop :=
  1000 ≤ amount ∧ amount ≤ 5000

theorem publicPlaceFineEndpoints :
    occupationFineInRange 1000 ∧ occupationFineInRange 5000 := by
  unfold occupationFineInRange
  decide

example : occupationCorrectionOrdered true false true = true := by decide
example : ¬ occupationFineInRange 5001 := by
  unfold occupationFineInRange
  decide
```

</details>

### [佛山市养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce)

索引公布日 2025-04-07，施行日 2025-07-01。

> 第十五条　养老服务设施可以与社区其他公共服务设施统筹规划，应当设置在通行便利、通风采光良好、相对独立且便于老年人使用的位置；应当远离污染源、噪声源、危险品生产储运等设施，且符合适老化和无障碍环境要求。
> 养老服务设施应当优先设置在建筑物低层，不得设置在地下室、半地下室；设置在二层以上的，应当配置无障碍电梯，且至少一台能容纳担架。

[第 15 条 · 养老服务设施设置楼层与电梯 · 查看 Lean 形式化](佛山市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施设置楼层与电梯。禁止设于地下室或半地下室，二层以上应配置无障碍电梯且至少一台可容纳担架 -/
def floorElevatorCompliant (basement semiBasement : Bool) (floor : Nat)
    (accessibleLift stretcherLift : Bool) : Bool :=
  !basement && !semiBasement && (decide (floor < 2) || (accessibleLift && stretcherLift))

theorem secondFloorNeedsStretcher (accessibleLift : Bool) :
    floorElevatorCompliant false false 2 accessibleLift false = false := by
  simp [floorElevatorCompliant]

example : floorElevatorCompliant false false 2 true true = true := by decide
example : floorElevatorCompliant true false 1 true true = false := by decide
```

</details>

> 第三十八条　政府投资兴办的养老机构应当坚持公益属性，优先保障经济困难的孤寡、失能或者部分失能、高龄、计划生育特殊家庭老年人，以及特困老年人、低保家庭老年人、低收入老年人、老年优抚对象等特殊群体老年人的需求，剩余床位可以向社会开放。

[第 38 条 · 政府投资养老机构开放床位 · 查看 Lean 形式化](佛山市养老服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府投资养老机构开放床位。公益机构优先保障法定特殊群体需求，剩余床位可以向社会开放 -/
def canOpenBeds (publicInvestment priorityNeedsMet : Bool) (total reserved : Nat) : Bool :=
  publicInvestment && priorityNeedsMet && decide (reserved < total)

theorem noBedsAfterPriority (publicInvestment priorityNeedsMet : Bool) (total : Nat) :
    canOpenBeds publicInvestment priorityNeedsMet total total = false := by
  simp [canOpenBeds]

example : canOpenBeds true true 50 49 = true := by decide
example : canOpenBeds true false 50 49 = false := by decide
```

</details>

> 第四十二条　市、区人民政府在编制和完善区域卫生规划、养老服务设施规划时，应当统筹考虑养老服务设施与医疗卫生设施的布局，将两者同址或者邻近设置。

[第 42 条 · 市、区政府相关规划中的设施布局 · 查看 Lean 形式化](佛山市养老服务条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区政府相关规划中的设施布局。统筹设施布局并采用同址或邻近配置 -/
def planningLayoutCompliant (coordinated colocated nearby : Bool) : Bool :=
  coordinated && (colocated || nearby)

theorem nearbySuffices (colocated : Bool) :
    planningLayoutCompliant true colocated true = true := by
  simp [planningLayoutCompliant]

example : planningLayoutCompliant true true false = true := by decide
example : planningLayoutCompliant true false false = false := by decide
```

</details>

### [佛山市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f)

按索引 2024-08-09 公布版本，2024-08-09 施行。

> 第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当将法规草案及其起草、修改的说明等在互联网等媒体上公布征求意见，重要的地方性法规案还应当在本行政区域发行的报纸上全文公布征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
> 除前款规定的形式外，征求意见可以采取书面发送、召开座谈会、论证会、听证会，实地调研和委托社情民意调查机构调查等多种形式。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅材料。
> 地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门、人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
> 地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](佛山市制定地方性法规条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [佛山市历史文化街区和历史建筑保护条例](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957)

索引公布日 2020-05-12，施行日 2020-05-12。

> 第七条　市、区人民政府设立的历史文化保护专家委员会，由规划、建筑、文化、历史、土地、社会、法律和经济等领域的专业人士组成，负责历史文化街区和历史建筑保护管理中相关内容的审议，为市、区人民政府决策提供咨询意见。

[第 7 条 · 专家委员会职责 · 查看 Lean 形式化](佛山市历史文化街区和历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会职责。保护管理相关内容审议和决策咨询均属于专家委员会职责。 -/
inductive CommitteeTask where
  | protectionReview
  | governmentAdvice
  | buildingRepair
def committeeTask : CommitteeTask → Bool
  | .protectionReview | .governmentAdvice => true
  | .buildingRepair => false
theorem reviewAndAdvice :
    committeeTask .protectionReview && committeeTask .governmentAdvice = true := by rfl
example : committeeTask .governmentAdvice = true := by rfl
example : committeeTask .buildingRepair = false := by rfl
```

</details>

> 第三十七条　历史建筑由所有权人负责维护和修缮。所有权人、使用权人、管理人另有约定的，从其约定。所有权不明或者由政府代管的，由市、区人民政府负责维护和修缮。
> 经所有权人同意并签署历史建筑委托维护修缮协议的，区建设主管部门代为维护修缮，所需费用由所有权人承担。

[第 37 条 · 区建设主管部门委托代修 · 查看 Lean 形式化](佛山市历史文化街区和历史建筑保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区建设主管部门委托代修。所有权人同意且签署协议时，区建设主管部门代为维护修缮，费用由所有权人承担。 -/
inductive DelegatedRepair where
  | districtDepartmentOwnerPays
  | conditionsUnmet
def delegatedRepair (ownerConsents agreementSigned : Bool) : DelegatedRepair :=
  if ownerConsents && agreementSigned then .districtDepartmentOwnerPays else .conditionsUnmet
theorem unsignedNotDelegated (consent : Bool) :
    delegatedRepair consent false = .conditionsUnmet := by cases consent <;> rfl
example : delegatedRepair true true = .districtDepartmentOwnerPays := by rfl
example : delegatedRepair false true = .conditionsUnmet := by rfl
```

</details>

### [佛山市工业固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二条　本条例所称工业固体废物，是指工业生产活动中产生的固体废物，包括一般工业固体废物和工业危险废物。工业危险废物是指列入国家危险废物名录或者根据国家规定的危险废物鉴别标准和鉴别方法认定的具有危险特性的工业固体废物。

[第 2 条 · 第一款定义 · 查看 Lean 形式化](佛山市工业固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款定义。工业生产活动产生的固体废物属于工业固体废物。 -/
def industrialSolidWaste (industrialProduction solidWaste : Bool) : Bool := industrialProduction && solidWaste
theorem industrialSolidWasteCases : industrialSolidWaste true true = true ∧ industrialSolidWaste false true = false := by decide
example : industrialSolidWaste true true = true := by decide
example : industrialSolidWaste false true = false := by decide
```

</details>

> 第九条　市人民政府生态环境主管部门应当会同交通运输、商务、市场监督管理等部门，将本行政区域内从事工业固体废物收集、贮存、运输、利用、处置单位和其他生产经营者的经营范围、环境影响评价文件、排污许可、运输证照和危险废物经营资质等主体资格信息，以及工业固体废物收集、贮存、运输、利用、处置要求的工艺技术方案、污染防治措施、处理方式等技术能力信息，通过合理方式集中统一公开，方便产生工业固体废物的单位和其他生产经营者进行查询。

[第 9 条 · 统一公开事项 · 查看 Lean 形式化](佛山市工业固体废物污染环境防治条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一公开事项。集中公开同时包含主体资格信息和技术能力信息。 -/
def publicationIncludesBoth (qualification technicalCapacity : Bool) : Bool := qualification && technicalCapacity
theorem publicationIncludesBothCases : publicationIncludesBoth true true = true ∧ publicationIncludesBoth true false = false := by decide
example : publicationIncludesBoth true true = true := by decide
example : publicationIncludesBoth true false = false := by decide
```

</details>

> 第十九条　生态环境主管部门会同有关主管部门建立健全工业危险废物收集管理机制，统筹规划布局合理、规范安全、交售方便的工业危险废物收集网络，加强对工业危险废物收集单位的监督管理；可以根据产生工业危险废物单位的生产工艺、物耗、能耗等情况，按照有关规定的方法对产生工业危险废物单位申报的工业危险废物种类和数量进行核定。
> 工业危险废物收集单位应当符合前款工业危险废物收集网络的布设要求，依法对收集贮存设施开展建设项目环境影响评价，并配备气体报警装置、火灾报警装置和静电接地装置等安全设施。
> 工业危险废物收集单位在收集废铅蓄电池、废矿物油等工业危险废物的过程中应当采取有效措施，防止工业危险废物污染环境，防范环境风险。

[第 19 条 · 第一款申报核定权限 · 查看 Lean 形式化](佛山市工业固体废物污染环境防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款申报核定权限。生态环境主管部门可按有关规定的方法核定申报种类及数量。 -/
def mayVerifyWasteDeclaration (environmentAuthority prescribedMethod : Bool) : Bool := environmentAuthority && prescribedMethod
theorem mayVerifyWasteDeclarationCases : mayVerifyWasteDeclaration true true = true ∧ mayVerifyWasteDeclaration true false = false := by decide
example : mayVerifyWasteDeclaration true true = true := by decide
example : mayVerifyWasteDeclaration true false = false := by decide
```

</details>

> 第二十条　工业危险废物的综合利用，除按照本条例第十四条规定，还应当开展危险特性监测，未消除危险特性的仍按工业危险废物进行管理。
> 生态环境主管部门应当对工业危险废物综合利用产物的危险特性开展抽样检测，抽样检测不得收取任何费用。

[第 20 条 · 第二款抽样检测费用 · 查看 Lean 形式化](佛山市工业固体废物污染环境防治条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款抽样检测费用。主管部门对综合利用产物危险特性抽样检测不得收费。 -/
def samplingFeeComplies (fee : Nat) : Bool := fee == 0
theorem samplingFeeCompliesCases : samplingFeeComplies 0 = true ∧ samplingFeeComplies 1 = false := by decide
example : samplingFeeComplies 0 = true := by decide
example : samplingFeeComplies 1 = false := by decide
```

</details>

> 第二十四条　生态环境、公安、自然资源、城市管理和综合执法、交通运输、应急管理、市场监督管理等有关部门应当建立联合执法机制，实现信息及时、充分、有效共享，形成执法合力。
> 行政机关在行政执法中应当加强与司法机关的协调联动；发现违法行为涉嫌犯罪的，应当及时将案件移送司法机关，依法追究刑事责任。

[第 24 条 · 第二款案件移送 · 查看 Lean 形式化](佛山市工业固体废物污染环境防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款案件移送。行政执法发现涉嫌犯罪时，应及时移送司法机关。 -/
def timelyJudicialReferral (suspectedCrime referredPromptly : Bool) : Bool := !suspectedCrime || referredPromptly
theorem timelyJudicialReferralCases : timelyJudicialReferral true true = true ∧ timelyJudicialReferral true false = false := by decide
example : timelyJudicialReferral true true = true := by decide
example : timelyJudicialReferral true false = false := by decide
```

</details>

### [佛山市市场主体服务条例](https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d)

索引公布日 2022-06-07，施行日 2022-07-01。

> 第十四条　自然资源部门应当会同有关部门依法为市场主体提供建设用地使用权及房屋所有权首次登记、转移登记等不动产登记服务，并为市场主体提供不动产登记“线上一网通办”、“线下一窗通办”服务。
> 自然资源部门应当根据国家和省市不动产登记资料查询的相关规定，按照不动产坐落位置、不动产权属证书号、不动产单元号等索引信息，为市场主体免费提供非住宅类且权利人为法人和非法人组织的登记信息、地籍图信息以及不动产是否存在他项权利、查封等登记信息的查询服务，但涉及国家秘密的除外。

[第 14 条 · 不动产登记资料免费查询范围 · 查看 Lean 形式化](佛山市市场主体服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不动产登记资料免费查询范围。面向市场主体，权利人为法人或非法人组织的非住宅类不动产，按规定及索引提供免费查询，涉及国家秘密的除外。 -/
def freeRegistrySearch (marketApplicant nonResidential organizationalHolder secret : Bool) : Bool :=
  marketApplicant && nonResidential && organizationalHolder && !secret
theorem secretRecordExcluded (applicant property holder : Bool) :
    freeRegistrySearch applicant property holder true = false := by simp [freeRegistrySearch]
example : freeRegistrySearch true true true false = true := by rfl
example : freeRegistrySearch true false true false = false := by rfl
```

</details>

### [佛山市广府菜传承发展条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4)

索引公布日 2023-04-12，施行日 2023-05-01。

> 第十六条　市、区人民政府及其有关部门应当结合岭南广府文化、观光农业、都市农业以及"百里芳华"建设等开发广府菜文化乡村旅游项目，打造广府菜美食旅游精品路线，发布美食地图，推动广府菜产业与种养业、旅游业协同发展。
> 鼓励餐饮企业和食品生产企业开发乡村振兴项目，对接市场用工需求，开展定向就业帮扶，面向对口帮扶地区加强"粤菜师傅"技能培训和产业协作。

[第 16 条 · 第一款旅游项目与产业协同的行政职责，第二款企业参与的鼓励措施 · 查看 Lean 形式化](佛山市广府菜传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款旅游项目与产业协同的行政职责，第二款企业参与的鼓励措施。市、区人民政府及其有关部门承担四项广府菜文旅与产业发展任务。餐饮企业和食品生产企业参与第二款项目属于鼓励措施。 -/
inductive TourismActor where
  | municipalGovernment | districtGovernment | relevantDepartment
  | cateringEnterprise | foodProducer | other
  deriving DecidableEq

def governmentTourismDuty : TourismActor → Bool
  | .municipalGovernment | .districtGovernment | .relevantDepartment => true
  | _ => false

def encouragedRuralRevitalizationParticipant : TourismActor → Bool
  | .cateringEnterprise | .foodProducer => true
  | _ => false

def tourismDutiesSatisfied (actor : TourismActor)
    (ruralTourismProject featuredRoute foodMap industryCoordination : Bool) : Bool :=
  !governmentTourismDuty actor ||
    (ruralTourismProject && featuredRoute && foodMap && industryCoordination)

theorem tourismDuties_needIndustryCoordination (actor : TourismActor)
    (h : governmentTourismDuty actor = true) :
    tourismDutiesSatisfied actor true true true false = false := by
  simp [tourismDutiesSatisfied, h]

example : tourismDutiesSatisfied .districtGovernment true true true true = true := by decide
example : tourismDutiesSatisfied .relevantDepartment true true false true = false := by decide
example : encouragedRuralRevitalizationParticipant .foodProducer = true := by decide
example : encouragedRuralRevitalizationParticipant .municipalGovernment = false := by decide
```

</details>

### [佛山市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　扬尘污染防治工作坚持政府主导、预防为主、防治结合、属地管理、公众参与的原则。

[第 3 条 · 扬尘污染防治原则 · 查看 Lean 形式化](佛山市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治原则。政府主导、预防为主、防治结合、属地管理、公众参与均为明列原则。 -/
def dustControlPrinciples (governmentLead prevention combined territorial participation : Bool) : Bool := governmentLead && prevention && combined && territorial && participation
theorem dustControlPrinciplesCases : dustControlPrinciples true true true true true = true ∧ dustControlPrinciples true true true true false = false := by decide
example : dustControlPrinciples true true true true true = true := by decide
example : dustControlPrinciples true true true true false = false := by decide
```

</details>

> 第十三条　建设工程施工单位在施工时，应当采取以下措施：
> （一）将扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报方式与途径等信息张贴在施工围挡外围，接受社会监督；
> （二）在施工现场配备扬尘污染防治管理人员，按日做好包括覆盖面积、出入洗车次数及持续时间、洒水次数及持续时间等内容的扬尘污染防治措施实施情况记录；
> （三）在施工工地周围设置连续硬质密闭围挡或者围墙。施工工地位于城市主要干道、景观地区、繁华区域的，围挡或者围墙高度不低于两百五十厘米；其余区域的，围挡或者围墙高度不低于一百八十厘米。围挡底部设置不低于三十厘米的硬质防溢座。工程竣工验收阶段，需要拆除围挡、围墙及防溢座的，采取有效措施防治扬尘污染；
> （四）施工工地出入口通道不得有泥浆、泥土和建筑垃圾；出入口内侧应设置混凝土挠捣的洗车设施和沉淀池，配备高压冲洗装置；确实不具备条件设置混凝土挠捣的洗车设施和沉淀池的，应当设置车辆冲洗设施，确保驶离工地的机动车冲洗干净；
> （五）按时对作业的裸露地面进行洒水；四十八小时内不作业的裸露地面采取定时洒水等扬尘污染防治措施；超过四十八小时不作业的，采取覆盖等扬尘污染防治措施；超过三个月不作业的，采取绿化、铺装或者遮盖等扬尘污染防治措施；
> （六）在施工工地的出入口、材料堆放区、材料加工区、生活区、主要通道等区域进行硬底化，并安装喷淋设备等扬尘污染防治设施；
> （七）在施工工地堆放的砂石等工程材料密闭存放或者覆盖；及时清运建筑土方、工程渣土和建筑垃圾，无法及时清运的，采用封闭式防尘网遮盖，并定时洒水；不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输；
> （八）土石方、地下工程、拆除和爆破等易产生扬尘的工程作业时，采取洒水、湿法施工等扬尘污染防治措施；
> （九）设置泥浆池、泥浆沟，确保施工作业产生的泥浆不溢流；
> （十）在施工工地依法使用袋装水泥或现场搅拌混凝土的，采取封闭、降尘等有效的扬尘污染防治措施；运送散装物料、建筑垃圾和工程渣土的，采取覆盖措施，禁止高空抛掷、扬撒。

[第 13 条 · 第一项公示程序 · 查看 Lean 形式化](佛山市扬尘污染防治条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项公示程序。施工单位在施工围挡外围张贴防治措施、负责人、主管部门及举报方式与途径。 -/
def dustNoticeComplete (outsideFence measures contact authority reportingChannels : Bool) : Bool := outsideFence && measures && contact && authority && reportingChannels
theorem dustNoticeCompleteCases : dustNoticeComplete true true true true true = true ∧ dustNoticeComplete true true true true false = false := by decide
example : dustNoticeComplete true true true true true = true := by decide
example : dustNoticeComplete true true true true false = false := by decide
```

</details>

> 第十七条　轨道交通工程施工单位在施工时，还应当采取以下措施：
> （一）爆破作业时在基坑上部采用密闭式防尘网遮盖，爆破后及时洒水；
> （二）混凝土喷射作业时，采取有效扬尘污染防治措施；
> （三）回填沟槽，采取覆盖或者洒水等扬尘污染防治措施。

[第 17 条 · 第三项回填沟槽 · 查看 Lean 形式化](佛山市扬尘污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项回填沟槽。轨道交通工程回填沟槽时，可以采用覆盖或洒水等扬尘污染防治措施。 -/
def listedBackfillDustMeasure (covering watering : Bool) : Bool := covering || watering
theorem listedBackfillDustMeasureCases : listedBackfillDustMeasure false true = true ∧ listedBackfillDustMeasure false false = false := by decide
example : listedBackfillDustMeasure false true = true := by decide
example : listedBackfillDustMeasure false false = false := by decide
```

</details>

> 第二十二条　道路绿化的作业单位，应当采取以下措施：
> （一）不得在路面裸露堆放泥土，产生的垃圾及时清运，不能及时清运的，采取覆盖等有效扬尘污染防治措施；
> （二）树穴在四十八小时内不能栽植的，采取洒水、覆盖等有效扬尘污染防治措施；
> （三）道路中心隔离带、分车带及路边绿化时，回填土边缘应当低于路缘石；
> （四）裸露地面进行绿化或者透水铺装，绿化带实施翻土施肥、消毒时，应当采取定时洒水等有效扬尘污染防治措施。

[第 22 条 · 第三项道路绿化回填 · 查看 Lean 形式化](佛山市扬尘污染防治条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项道路绿化回填。道路中心隔离带、分车带及路边绿化时，回填土边缘须低于路缘石。 -/
def backfillBelowCurb (soilEdge curbTop : Nat) : Bool := soilEdge < curbTop
theorem backfillBelowCurbCases : backfillBelowCurb 19 20 = true ∧ backfillBelowCurb 20 20 = false := by decide
example : backfillBelowCurb 19 20 = true := by decide
example : backfillBelowCurb 20 20 = false := by decide
```

</details>

> 第三十四条　企业事业单位和其他生产经营者有下列情形之一的，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的主管部门可以自责令改正之日的次日起，按照原处罚数额按日连续处罚：
> （一）建设工程施工未采取扬尘污染防治措施的；
> （二）贮存易产生扬尘的物料未采取扬尘污染防治措施的；
> （三）建（构）筑物拆除未采取扬尘污染防治措施的；

[第 34 条 · 按日连续处罚的起算和数额 · 查看 Lean 形式化](佛山市扬尘污染防治条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按日连续处罚的起算和数额。对应所列行为，已处罚且被责令改正而拒不改正时，从责令改正次日起可以按原处罚数额按日连续处罚。 -/
def dailyDustPenaltyAvailable (listed fined ordered refused : Bool) (elapsedDays originalFine dailyFine : Nat) : Bool := listed && fined && ordered && refused && elapsedDays ≥ 1 && dailyFine == originalFine
theorem dailyDustPenaltyAvailableCases : dailyDustPenaltyAvailable true true true true 1 2000 2000 = true ∧ dailyDustPenaltyAvailable true true true true 0 2000 2000 = false := by decide
example : dailyDustPenaltyAvailable true true true true 1 2000 2000 = true := by decide
example : dailyDustPenaltyAvailable true true true true 0 2000 2000 = false := by decide
```

</details>

### [佛山市批发市场消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2)

索引公布日 2026-10-19，施行日 2026-11-01。

> 第十二条　批发市场内的经营者及其员工应当履行下列消防安全职责：
> （一）不更改或者占用经营场所的平面布置、疏散通道和疏散路线，不妨碍疏散设施及其他消防设施的使用；
> （二）主动接受消防安全宣传教育培训，遵守消防安全管理制度和操作规程；
> （三）熟悉本工作场所灭火器、消火栓等消防设施、器材的使用方法，掌握火场逃生自救基本技能，熟悉安全出口的位置，参加批发市场组织的灭火和应急疏散预案演练；
> （四）熟悉本批发市场的火灾危险性，会报火警、会扑救初起火灾、会组织疏散逃生和自救；
> （五）每日到岗后及下班前检查工作设施、设备、场地、电源插座、电气设备的使用状态等，发现隐患及时排除或者报告；
> （六）督促顾客访客遵守消防安全管理制度。

[第 12 条 · 消防安全宣传教育培训职责 · 查看 Lean 形式化](佛山市批发市场消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防安全宣传教育培训职责。批发市场内经营者和员工均应主动接受消防安全宣传教育培训。 -/
inductive MarketRole where
  | operator
  | employee
  | visitor
def articleTrainingDuty : MarketRole → Bool
  | .operator | .employee => true
  | .visitor => false
theorem bothMarketRolesTrain :
    articleTrainingDuty .operator && articleTrainingDuty .employee = true := by rfl
example : articleTrainingDuty .employee = true := by rfl
example : articleTrainingDuty .visitor = false := by rfl
```

</details>

> 第二十四条　本规定自2026年11月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [佛山市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff)

索引公布日 2022-01-27，施行日 2022-03-01。

> 第十七条　在维护网络文明方面，自觉遵守下列文明行为规范：
> （一）使用文明语言，不得侮辱、诽谤他人；
> （二）保守国家秘密，保护商业秘密，尊重他人隐私，未经授权，不得公开他人肖像、身份、家庭住址等个人信息；
> （三）不得编造、散布虚假信息，不得发布、传播低俗、淫秽、暴力、恐怖、赌博等信息；
> （四）尊重自主创新，不得侵犯他人知识产权；
> （五）其他维护网络文明的行为规范。

[第 17 条 · 网络文明规范中的授权例外 · 查看 Lean 形式化](佛山市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网络文明规范中的授权例外。公开他人个人信息前应取得授权 -/
def unauthorizedDisclosure (online personalInfo disclosed authorized : Bool) : Bool :=
  online && personalInfo && disclosed && !authorized

theorem authorizationBlocksDisclosureViolation (online personalInfo disclosed : Bool) :
    unauthorizedDisclosure online personalInfo disclosed true = false := by
  simp [unauthorizedDisclosure]

example : unauthorizedDisclosure true true true false = true := by decide
example : unauthorizedDisclosure true true false false = false := by decide
```

</details>

> 第四十一条　违反本条例实施不文明行为，违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚；初次违法且危害后果轻微并及时改正的，可以不予行政处罚。
> 违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻处罚。
> 实施不文明行为，拒不改正或者多次违反的，依法从重处罚。
> 附  则

[第 41 条 · 不文明行为的行政处罚裁量 · 查看 Lean 形式化](佛山市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不文明行为的行政处罚裁量。轻微及时改正且无危害后果应不罚，初次且危害后果轻微并及时改正可不罚 -/
def mandatoryNoPenalty (minor timely noHarm : Bool) : Bool :=
  minor && timely && noHarm

def discretionaryNoPenalty (first timely slightHarm : Bool) : Bool :=
  first && timely && slightHarm

theorem noExemptionWithoutTimelyCorrection (minor noHarm first slightHarm : Bool) :
    mandatoryNoPenalty minor false noHarm = false ∧
      discretionaryNoPenalty first false slightHarm = false := by
  simp [mandatoryNoPenalty, discretionaryNoPenalty]

example : mandatoryNoPenalty true true true = true := by decide
example : discretionaryNoPenalty false true true = false := by decide
```

</details>

### [佛山市河涌水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31)

索引公布日 2021-12-10，施行日 2022-01-01。

> 第十八条　各区人民政府确定的有关部门或者镇人民政府（街道办事处）组织开展本行政区域内的水面及岸线的保洁工作。

[第 18 条 · 水面及岸线保洁的组织职责 · 查看 Lean 形式化](佛山市河涌水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水面及岸线保洁的组织职责。各区人民政府确定的有关部门或者镇人民政府、街道办事处组织本行政区域内的水面和岸线保洁。 -/
inductive CleaningOrganizer where
  | districtDesignatedDepartment | townGovernment | subdistrictOffice | other
  deriving DecidableEq

def organizesRequiredCleaning (organizer : CleaningOrganizer)
    (withinJurisdiction waterSurface bank : Bool) : Bool :=
  (organizer != .other) && withinJurisdiction && waterSurface && bank

theorem townCleaning_requiresBothAreas (waterSurface bank : Bool) :
    organizesRequiredCleaning .townGovernment true waterSurface bank =
      (waterSurface && bank) := by
  rfl

example : organizesRequiredCleaning .districtDesignatedDepartment true true true = true := by decide
example : organizesRequiredCleaning .subdistrictOffice true true false = false := by decide
example : organizesRequiredCleaning .townGovernment false true true = false := by decide
```

</details>

> 第二十三条　医疗机构、学校、科研院所、企业等单位的实验室、检验室、化验室等产生的有毒有害废水，应当按照有关规定收集处置，不得违法倾倒、排放。

[第 23 条 · 特定来源有毒有害废水的规范收集处置义务和禁止违法倾倒、排放 · 查看 Lean 形式化](佛山市河涌水污染防治条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定来源有毒有害废水的规范收集处置义务和禁止违法倾倒、排放。对本条所指场所产生的有毒有害废水，收集和处置均须符合有关规定，且不得违法倾倒或排放。有关规定及违法事实作为外部输入。 -/
def article23Compliant (coveredWastewater collectedPerRules disposedPerRules
    unlawfulDumping unlawfulDischarge : Bool) : Bool :=
  !coveredWastewater ||
    (collectedPerRules && disposedPerRules && !unlawfulDumping && !unlawfulDischarge)

theorem unlawfulWastewaterDischarge_defeatsCompliance (unlawfulDumping : Bool) :
    article23Compliant true true true unlawfulDumping true = false := by
  cases unlawfulDumping <;> rfl

example : article23Compliant true true true false false = true := by decide
example : article23Compliant true true false false false = false := by decide
example : article23Compliant true true true true false = false := by decide
```

</details>

### [佛山市治理货物运输车辆超限超载条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915)

索引公布日 2020-05-12，施行日 2020-05-12。

> 第十四条　生产经营单位将生产经营项目、场所、设备发包或者出租给货运源头单位的，必须履行以下义务：
> （一）发包或者出租给具备安全生产条件或者相应资质的货运源头单位；
> （二）与承包或者承租的货运源头单位签订安全生产管理协议，或者在承包、租赁合同中约定相应的安全生产管理职责；
> （三）定期对承包或者承租的货运源头单位依法装载配载安全生产工作进行安全检查，发现安全问题的，应当及时督促整改；对拒不改正的，及时告知交通运输等行业主管部门。

[第 14 条 · 向货运源头单位发包或出租的安全生产管理义务 · 查看 Lean 形式化](佛山市治理货物运输车辆超限超载条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向货运源头单位发包或出租的安全生产管理义务。承包承租方需具备安全条件或资质，须约定职责并定期检查，发现问题须督促整改，拒不改正须告知主管部门 -/
def freightContractCompliant (safe qualified agreement contractTerms inspected
    problem urged refused notified : Bool) : Bool :=
  (safe || qualified) && (agreement || contractTerms) && inspected &&
    (!problem || (urged && (!refused || notified)))

theorem notificationRequiredAfterRefusal
    (safe qualified agreement contractTerms inspected urged : Bool) :
    freightContractCompliant safe qualified agreement contractTerms inspected
      true urged true false = false := by
  simp [freightContractCompliant]

example : freightContractCompliant true false false true true true true true true = true := by decide
example : freightContractCompliant true false true false false false false false false = false := by decide
```

</details>

> 第二十七条　货运源头单位违反本条例规定，有以下情形之一的，由交通运输主管部门责令改正，并按照以下规定给予处罚：
> （一）违反本条例第十三条第（一）项、第（二）项、第（三）项规定的，按照每辆次处两万元罚款；
> （二）违反本条例第十三条第（四）项规定，拒不改正的，按照每辆次处两万元罚款。
> 货运源头单位违反本条例第十三条的有关规定，超过货物运输车辆的核定载质量装载危险化学品的，由公安机关依法处理。

[第 27 条 · 货运源头单位违反第十三条的按辆次罚款 · 查看 Lean 形式化](佛山市治理货物运输车辆超限超载条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 货运源头单位违反第十三条的按辆次罚款。前三项违规或第四项违规且拒不改正时处每辆次两万元罚款 -/
def freightSourceFine (firstThree fourth refused : Bool) (vehicleTrips : Nat) : Nat :=
  if firstThree || (fourth && refused) then vehicleTrips * 20000 else 0

theorem correctedFourthItemNoFine (vehicleTrips : Nat) :
    freightSourceFine false true false vehicleTrips = 0 := by
  simp [freightSourceFine]

example : freightSourceFine false true true 3 = 60000 := by decide
example : freightSourceFine false false true 3 = 0 := by decide
```

</details>

### [佛山市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9)

索引公布日 2026-02-04，施行日 2026-05-01。

> 第十五条　海绵城市建设项目运行维护管理单位应当按照相关规定、技术标准和规范，建立健全运行维护管理制度和操作规程，采用技术监测手段，并配备专人管理；落实病媒生物预防控制管理相关规定；定期对设施进行监测评估，确保设施功能正常、安全运行，并根据需要在海绵城市设施和监测设施上设置提醒、警示标志。

[第 15 条 · 设施定期监测评估及按需设置标志 · 查看 Lean 形式化](佛山市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施定期监测评估及按需设置标志。运行维护单位应定期监测评估，并根据需要设置提醒、警示标志。 -/
def meetsMonitoringAndSignDuties (regularAssessment signsNeeded signsInstalled : Bool) : Bool :=
  regularAssessment && (!signsNeeded || signsInstalled)
theorem requiredSignMissing (regularAssessment : Bool) :
    meetsMonitoringAndSignDuties regularAssessment true false = false := by
  simp [meetsMonitoringAndSignDuties]
example : meetsMonitoringAndSignDuties true false false = true := by rfl
example : meetsMonitoringAndSignDuties false true true = false := by rfl
```

</details>

### [佛山市矛盾纠纷多元化解条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489)

索引公布日 2024-04-07，施行日 2024-06-01。

> 第四条　市、区平安建设组织协调机构在同级党委领导下负责统一部署、组织协调、指导监督辖区内的矛盾纠纷多元化解工作，引导社会力量参与矛盾纠纷多元化解工作，督促相关部门落实矛盾纠纷化解职责。
> 平安建设组织协调机构应当推动相关信息系统的对接，实现矛盾纠纷数据的整合；依托社会治安综合治理中心，整合调解力量资源，建立健全矛盾纠纷多元化解工作机制，强化一站式多元化解矛盾纠纷功能，逐步推进矛盾纠纷分级分类分办工作，完善矛盾纠纷受理、派单、办理、答复、督办、办结、回访、评价等环节的工作流程，实现矛盾纠纷处置的闭环运行。

[第 4 条 · 第二款闭环工作流程 · 查看 Lean 形式化](佛山市矛盾纠纷多元化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款闭环工作流程。完善受理、派单、办理、答复、督办、办结、回访、评价等环节。 -/
def resolutionWorkflowComplete (received assigned handled replied supervised closed revisited evaluated : Bool) : Bool := received && assigned && handled && replied && supervised && closed && revisited && evaluated
theorem resolutionWorkflowCompleteCases : resolutionWorkflowComplete true true true true true true true true = true ∧ resolutionWorkflowComplete true true true true true true false true = false := by decide
example : resolutionWorkflowComplete true true true true true true true true = true := by decide
example : resolutionWorkflowComplete true true true true true true false true = false := by decide
```

</details>

> 第八条　各级人民政府及相关部门、街道办事处应当依法建立健全矛盾纠纷排查预警机制，开展矛盾纠纷常态化排查，及时发现矛盾纠纷线索，科学研判预警矛盾纠纷风险隐患，做到矛盾纠纷早发现、早分析、早预防、早处置。
> 各级人民政府及相关部门、街道办事处应当将矛盾纠纷排查预警化解纳入网格化管理，组织相关部门、基层群众性自治组织、调解组织、网格员、信息员、村（居）工作者、村（居）法律顾问、志愿者等开展矛盾纠纷预防、排查和化解工作，重点排查婚姻家庭、邻里关系、房产物业、人身损害、民事合同、民间借贷、资源权属、医疗卫生、治安管理、城市管理等领域的矛盾纠纷，做到提前预防、及时化解。

[第 8 条 · 第一款排查预警 · 查看 Lean 形式化](佛山市矛盾纠纷多元化解条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款排查预警。有关主体建立排查预警机制，开展常态化排查并研判预警风险。 -/
def routineDisputeRiskWork (mechanism routineChecks riskAssessmentAndWarning : Bool) : Bool := mechanism && routineChecks && riskAssessmentAndWarning
theorem routineDisputeRiskWorkCases : routineDisputeRiskWork true true true = true ∧ routineDisputeRiskWork true false true = false := by decide
example : routineDisputeRiskWork true true true = true := by decide
example : routineDisputeRiskWork true false true = false := by decide
```

</details>

### [佛山市非户籍人口居住登记条例](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300)

索引公布日 2021-06-02，施行日 2021-08-01。

> 第二十五条　违反本条例第十一条规定，居所报送人未按照规定报送非本市户籍人口居住信息的，由公安机关责令限期改正，逾期未改正的，按照未报送人数每人二百元处以罚款。

[第 25 条 · 未按规定报送居住信息的责令改正与罚款 · 查看 Lean 形式化](佛山市非户籍人口居住登记条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未按规定报送居住信息的责令改正与罚款。居所报送人违反第十一条时由公安机关责令限期改正。逾期未改正时，按未报送人数每人二百元计罚。违规及逾期未改正作为外部输入。 -/
inductive ResidenceReportCorrection where
  | none | policeOrderByDeadline
  deriving DecidableEq

def residenceReportCorrection (article11Violation : Bool) : ResidenceReportCorrection :=
  if article11Violation then .policeOrderByDeadline else .none

def residenceReportFine (article11Violation uncorrectedAfterDeadline : Bool)
    (unreportedPeople : Nat) : Nat :=
  if article11Violation && uncorrectedAfterDeadline then unreportedPeople * 200 else 0

theorem lateResidenceReportFine_increasesPerPerson (unreportedPeople : Nat) :
    residenceReportFine true true (unreportedPeople + 1) =
      residenceReportFine true true unreportedPeople + 200 := by
  simp [residenceReportFine, Nat.add_mul]

example : residenceReportFine true true 3 = 600 := by decide
example : residenceReportFine false true 3 = 0 := by decide
example : residenceReportFine true false 3 = 0 := by decide
example : residenceReportCorrection true = .policeOrderByDeadline := by decide
example : residenceReportCorrection false = .none := by decide
```

</details>

> 第二十八条　违反本条例第十八条第二款规定，居所报送人未安装并正常运行符合相关标准的门禁和视频监控系统的，由公安机关责令限期改正，逾期未改正的，处一千元罚款。

[第 28 条 · 违反第十八条第二款后的行政处理 · 查看 Lean 形式化](佛山市非户籍人口居住登记条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十八条第二款后的行政处理。以第十八条第二款违规事实为输入。公安机关责令限期改正，逾期仍未改正时处一千元罚款。 -/
structure Article28Response where
  policeCorrectionOrder : Bool
  fineYuan : Nat
  deriving DecidableEq

def article28Response (article18Paragraph2Violation uncorrectedAfterDeadline : Bool) :
    Article28Response :=
  ⟨article18Paragraph2Violation,
    if article18Paragraph2Violation && uncorrectedAfterDeadline then 1000 else 0⟩

theorem uncorrectedArticle18Violation_hasFixedFine (violation : Bool)
    (h : violation = true) : article28Response violation true = ⟨true, 1000⟩ := by
  simp [article28Response, h]

example : article28Response true true = ⟨true, 1000⟩ := by decide
example : article28Response true false = ⟨true, 0⟩ := by decide
example : article28Response false true = ⟨false, 0⟩ := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [佛山市住宅物业管理条例](原文/佛山市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [3](佛山市住宅物业管理条例.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L15) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L12) · [8](佛山市住宅物业管理条例.lean#L21) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 11 条 · 日数余量](条文补录001.lean#L31) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 14 条 · 日数余量](条文补录001.lean#L47) · [15](佛山市住宅物业管理条例.lean#L31) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 数量下限](条文补录101.lean#L13) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L12) · [第 21 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 22 条 · 日数余量](条文补录001.lean#L61) · [第 23 条 · 日数余量](条文补录001.lean#L76) · [第 24 条 · 义务](行为规范001.lean#L16) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 日数余量](条文补录001.lean#L94) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 30 条 · 日数余量](条文补录001.lean#L110) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L41) · [第 33 条 · 条件义务](条文补录401.lean#L54) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 35 条 · 条件义务](条文补录401.lean#L67) · [第 36 条 · 阶段义务](条文补录501.lean#L15) · [第 37 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [38](佛山市住宅物业管理条例.lean#L45) · [39](佛山市住宅物业管理条例.lean#L55) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 41 条 · 期限余量](数值规则.lean#L11) · [第 42 条 · 日数余量](条文补录001.lean#L130) · [第 43 条 · 数量上限](条文补录101.lean#L34) · [第 44 条 · 分项禁止](条文补录301.lean#L14) · [第 45 条 · 条件义务](条文补录401.lean#L80) · [46](佛山市住宅物业管理条例.lean#L81) · [第 47 条 · 并列行为核对](条文补录2301.lean#L12) · [第 48 条 · 日数余量](条文补录001.lean#L144) · [第 49 条 · 日数余量](条文补录001.lean#L157) · [第 50 条 · 办理管理主体](条文补录2201.lean#L12) · [第 51 条 · 义务](行为规范001.lean#L20) · [第 52 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 53 条 · 义务](行为规范001.lean#L24) · [第 54 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 55 条 · 工作日数余量](条文补录001.lean#L175) · [第 56 条 · 数量下限](条文补录101.lean#L46) · [第 57 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 58 条 · 可选行为记录](条文补录9901.lean#L12) · [第 59 条 · 阶段义务](条文补录501.lean#L28) · [第 60 条 · 日数余量](条文补录001.lean#L195) · [第 61 条 · 条件许可行为](条文补录901.lean#L12) · [第 62 条 · 明确事项核对](条文补录3001.lean#L12) · [第 63 条 · 并列义务](条文补录401.lean#L93) · [第 64 条 · 组织实施主体](条文补录2201.lean#L25) · [第 65 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 66 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 67 条 · 罚款区间](条文补录001.lean#L211) · [第 68 条 · 罚款区间](条文补录001.lean#L224) · [第 69 条 · 罚款区间](条文补录001.lean#L237) · [第 70 条 · 罚款区间](条文补录001.lean#L250) · [71](佛山市住宅物业管理条例.lean#L96) · [第 72 条 · 罚款区间](条文补录001.lean#L268) · [第 73 条 · 罚款区间](条文补录001.lean#L281) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 75 条 · 同版引条前件](条文补录10201.lean#L12) · [76](佛山市住宅物业管理条例.lean#L108) · [第 77 条 · 并列行为核对](条文补录2301.lean#L26) · [第 78 条 · 何时开始施行](条文补录14201.lean#L14) |
| [佛山市养犬管理条例](原文/佛山市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L106) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 条件义务](条文补录401.lean#L119) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 及时办理](条文补录1201.lean#L13) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [12](佛山市养犬管理条例.lean#L11) · [第 13 条 · 日数余量](条文补录001.lean#L294) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L25) · [第 16 条 · 任一情形](条文补录001.lean#L310) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 24 条 · 主体许可行为](条文补录901.lean#L25) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 直接禁止行为](条文补录14806.lean#L13) · [第 29 条 · 义务](行为规范001.lean#L35) · [第 30 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 31 条 · 条件义务](条文补录401.lean#L158) · [第 32 条 · 工作日数余量](条文补录001.lean#L325) · [第 33 条 · 主语或事项与履行记录](条文补录14802.lean#L12) · [34](佛山市养犬管理条例.lean#L78) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 36 条 · 条件义务](条文补录401.lean#L171) · [第 37 条 · 明示途径核对](条文补录2701.lean#L12) · [第 38 条 · 禁止](行为规范001.lean#L39) · [第 39 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 40 条 · 责令事项核对](条文补录2601.lean#L12) · [41](佛山市养犬管理条例.lean#L95) · [第 42 条 · 责令事项核对](条文补录2601.lean#L26) · [第 43 条 · 责令事项核对](条文补录2601.lean#L40) · [44](佛山市养犬管理条例.lean#L117) · [45](佛山市养犬管理条例.lean#L27) · [第 46 条 · 罚款区间](条文补录001.lean#L340) · [第 47 条 · 责令事项核对](条文补录2601.lean#L54) · [第 48 条 · 责令事项及前提核对](条文补录14401.lean#L11) · [第 49 条 · 责令事项核对](条文补录2601.lean#L68) · [第 50 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 51 条 · 责令事项核对](条文补录2601.lean#L82) · [第 52 条 · 罚款区间](条文补录001.lean#L355) · [53](佛山市养犬管理条例.lean#L46) · [第 54 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 55 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 56 条 · 何时开始施行](条文补录001.lean#L369) |
| [佛山市养老服务条例](原文/佛山市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L38) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列五项任务](条文补录1101.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L46) · [第 8 条 · 义务](行为规范001.lean#L50) · [第 9 条 · 开展活动](条文补录1701.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 义务](行为规范001.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [15](佛山市养老服务条例.lean#L11) · [第 16 条 · 并列义务](条文补录401.lean#L197) · [第 17 条 · 组织实施主体](条文补录2201.lean#L38) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 19 条 · 明示途径核对](条文补录2701.lean#L25) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L58) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 27 条 · 义务](行为规范001.lean#L62) · [第 28 条 · 义务履行逐份记录核对](条文补录14805.lean#L12) · [第 29 条 · 村居委员会职责](条文补录701.lean#L40) · [第 30 条 · 支持事项](条文补录1501.lean#L54) · [第 31 条 · 支持事项](条文补录1501.lean#L68) · [第 32 条 · 加强工作](条文补录1701.lean#L25) · [第 33 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L25) · [38](佛山市养老服务条例.lean#L28) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 义务](行为规范001.lean#L66) · [第 41 条 · 义务](行为规范001.lean#L70) · [42](佛山市养老服务条例.lean#L43) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 44 条 · 主体许可行为](条文补录901.lean#L38) · [第 45 条 · 义务](行为规范001.lean#L74) · [第 46 条 · 并列两项任务](条文补录1101.lean#L26) · [第 47 条 · 义务](行为规范001.lean#L78) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L82) · [第 50 条 · 分项禁止](条文补录301.lean#L54) · [第 51 条 · 义务与禁止](条文补录601.lean#L66) · [第 52 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 53 条 · 组织开展活动](条文补录1701.lean#L38) · [第 54 条 · 明列前提下的处理依据转引核对](条文补录17101.lean#L11) · [第 55 条 · 会同办理](条文补录1201.lean#L26) · [第 56 条 · 义务](行为规范001.lean#L86) · [第 57 条 · 义务](行为规范001.lean#L90) · [第 58 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 60 条 · 义务](行为规范001.lean#L94) · [第 61 条 · 义务](行为规范001.lean#L98) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 63 条 · 支持事项](条文补录1501.lean#L82) · [第 64 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 65 条 · 比例下限](条文补录101.lean#L58) · [第 66 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 67 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 68 条 · 鼓励事项](条文补录1501.lean#L96) · [第 69 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 70 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 71 条 · 何时开始施行](条文补录001.lean#L382) |
| [佛山市制定地方性法规条例](原文/佛山市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 5 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 8 条 · 报告报送要求](条文补录2401.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L105) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 12 条 · 职责分工事项](条文补录801.lean#L56) · [第 13 条 · 日数余量](条文补录001.lean#L395) · [第 14 条 · 义务](行为规范001.lean#L109) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L40) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L74) · [第 29 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 30 条 · 条件许可行为](条文补录901.lean#L51) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 32 条 · 并列行为核对](条文补录2301.lean#L54) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 37 条 · 派员职责核对](条文补录2801.lean#L26) · [第 38 条 · 条件义务](条文补录401.lean#L210) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 按项核对办理要求](条文补录9301.lean#L63) · [41](佛山市制定地方性法规条例.lean#L13) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 44 条 · 过半数](条文补录101.lean#L87) · [第 45 条 · 可选办理方式](条文补录3101.lean#L96) · [第 46 条 · 可选决策程序](条文补录3101.lean#L110) · [第 47 条 · 推动职责核对](条文补录2801.lean#L39) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [第 50 条 · 条件义务](条文补录401.lean#L223) · [第 51 条 · 日数余量](条文补录001.lean#L408) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 54 条 · 决定审批主体](条文补录2201.lean#L51) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 日数余量](条文补录001.lean#L421) · [第 57 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 58 条 · 条件义务](条文补录401.lean#L236) · [第 59 条 · 报告报送要求](条文补录2401.lean#L37) · [第 60 条 · 报告报送要求](条文补录2401.lean#L50) · [第 61 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 62 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 63 条 · 何时开始施行](条文补录14201.lean#L28) |
| [佛山市历史文化街区和历史建筑保护条例](原文/佛山市历史文化街区和历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 组织实施主体](条文补录2201.lean#L64) · [7](佛山市历史文化街区和历史建筑保护条例.lean#L11) · [第 8 条 · 制定编制主体](条文补录2201.lean#L77) · [第 9 条 · 并列主体权利核对](条文补录5401.lean#L11) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L116) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L120) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 期限余量](数值规则.lean#L38) · [第 17 条 · 数量上限](条文补录101.lean#L102) · [第 18 条 · 义务](行为规范001.lean#L124) · [第 19 条 · 义务](行为规范001.lean#L128) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 21 条 · 数量下限](条文补录101.lean#L115) · [第 22 条 · 分项义务](条文补录301.lean#L91) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 24 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 28 条 · 规定要求核对](条文补录1401.lean#L26) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 30 条 · 分项义务](条文补录301.lean#L113) · [第 31 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 33 条 · 必经手续要求](条文补录3501.lean#L13) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 36 条 · 义务](行为规范001.lean#L132) · [37](佛山市历史文化街区和历史建筑保护条例.lean#L28) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 39 条 · 条件许可行为](条文补录901.lean#L64) · [第 40 条 · 触发事实下的可选路径记录](条文补录12301.lean#L30) · [第 41 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 43 条 · 义务](行为规范001.lean#L136) · [第 44 条 · 可选办理方式](条文补录3101.lean#L124) · [第 45 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 46 条 · 条件许可行为](条文补录901.lean#L77) · [第 47 条 · 周期办理](条文补录1201.lean#L39) · [第 48 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 49 条 · 责令事项核对](条文补录2601.lean#L96) · [第 50 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 51 条 · 罚款区间](条文补录001.lean#L434) · [第 52 条 · 罚款区间](条文补录001.lean#L449) · [第 53 条 · 罚款区间](条文补录001.lean#L462) · [第 54 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 55 条 · 何时开始施行](条文补录14201.lean#L42) |
| [佛山市工业固体废物污染环境防治条例](原文/佛山市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210420189334a) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](佛山市工业固体废物污染环境防治条例.lean#L11) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 分句条件义务](条文补录601.lean#L105) · [9](佛山市工业固体废物污染环境防治条例.lean#L21) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 12 条 · 周期办理](条文补录1201.lean#L52) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L151) · [第 16 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [19](佛山市工业固体废物污染环境防治条例.lean#L31) · [20](佛山市工业固体废物污染环境防治条例.lean#L43) · [第 21 条 · 日数余量](条文补录001.lean#L479) · [第 22 条 · 义务](行为规范001.lean#L155) · [第 23 条 · 义务](行为规范001.lean#L159) · [24](佛山市工业固体废物污染环境防治条例.lean#L54) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 26 条 · 罚款区间](条文补录001.lean#L499) · [第 27 条 · 罚款区间](数值规则.lean#L54) · [第 28 条 · 罚款区间](条文补录001.lean#L513) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L56) |
| [佛山市市场主体服务条例](原文/佛山市市场主体服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a4efb20c352d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 5 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L166) · [第 7 条 · 制定文件](条文补录1601.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L170) · [第 9 条 · 义务](行为规范001.lean#L174) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L178) · [第 12 条 · 支持事项](条文补录1501.lean#L110) · [第 13 条 · 支持职责核对](条文补录2801.lean#L52) · [14](佛山市市场主体服务条例.lean#L11) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 17 条 · 加强工作](条文补录1701.lean#L51) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L182) · [第 21 条 · 社会公开](条文补录1201.lean#L65) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 23 条 · 义务履行逐份记录核对](条文补录14805.lean#L30) · [第 24 条 · 加强工作](条文补录1701.lean#L64) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 数量上限](条文补录101.lean#L130) · [第 27 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 阶段义务](条文补录501.lean#L67) · [第 31 条 · 期限余量](数值规则.lean#L67) · [第 32 条 · 加强工作](条文补录1701.lean#L77) · [第 33 条 · 义务](行为规范001.lean#L186) · [第 34 条 · 任一情形](条文补录001.lean#L529) · [第 35 条 · 任一情形](条文补录001.lean#L546) · [第 36 条 · 何时开始施行](条文补录001.lean#L562) |
| [佛山市广府菜传承发展条例](原文/佛山市广府菜传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187f90972df02f4) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [第 3 条 · 鼓励事项](条文补录1501.lean#L124) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 层级履行核对](条文补录4701.lean#L28) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 支持事项](条文补录1501.lean#L152) · [第 10 条 · 期限余量](数值规则.lean#L81) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 12 条 · 义务](行为规范001.lean#L193) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 15 条 · 义务](行为规范001.lean#L197) · [16](佛山市广府菜传承发展条例.lean#L11) · [第 17 条 · 支持事项](条文补录1501.lean#L166) · [第 18 条 · 并列三项任务](条文补录1101.lean#L65) · [第 19 条 · 何时开始施行](条文补录001.lean#L575) |
| [佛山市扬尘污染防治条例](原文/佛山市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210507317055d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L150) · [3](佛山市扬尘污染防治条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 7 条 · 阶段义务](条文补录501.lean#L80) · [第 8 条 · 义务](行为规范001.lean#L204) · [第 9 条 · 分项义务](条文补录301.lean#L167) · [第 10 条 · 并列两项任务](条文补录1101.lean#L78) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 12 条 · 阶段义务](条文补录501.lean#L93) · [13](佛山市扬尘污染防治条例.lean#L21) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 15 条 · 条件义务](条文补录401.lean#L262) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [17](佛山市扬尘污染防治条例.lean#L41) · [第 18 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 并列行为核对](条文补录2301.lean#L82) · [第 21 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [22](佛山市扬尘污染防治条例.lean#L54) · [第 23 条 · 分句条件义务](条文补录601.lean#L131) · [第 24 条 · 义务](行为规范001.lean#L208) · [第 25 条 · 义务](行为规范001.lean#L212) · [第 26 条 · 阶段义务](条文补录501.lean#L106) · [第 27 条 · 组织实施主体](条文补录2201.lean#L90) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L588) · [第 31 条 · 罚款区间](条文补录001.lean#L605) · [第 32 条 · 罚款区间](数值规则.lean#L95) · [第 33 条 · 罚款区间](条文补录001.lean#L618) · [34](佛山市扬尘污染防治条例.lean#L68) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 36 条 · 何时开始施行](条文补录14201.lean#L70) |
| [佛山市批发市场消防安全管理规定](原文/佛山市批发市场消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b6646e069e2) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L188) · [第 3 条 · 村居委员会职责](条文补录701.lean#L66) · [第 4 条 · 周期办理](条文补录1201.lean#L78) · [第 5 条 · 条件义务](条文补录401.lean#L275) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 9 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 10 条 · 分项义务](条文补录301.lean#L204) · [第 11 条 · 条件义务](条文补录401.lean#L288) · [12](佛山市批发市场消防安全管理规定.lean#L11) · [第 13 条 · 标准规范核对](条文补录1401.lean#L52) · [第 14 条 · 禁止行为](条文补录001.lean#L631) · [第 15 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 16 条 · 并列义务](条文补录401.lean#L301) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 20 条 · 鼓励事项](条文补录1501.lean#L180) · [第 21 条 · 罚款区间](条文补录001.lean#L654) · [第 22 条 · 任一情形](条文补录001.lean#L667) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [24](施行日期.lean#L1) |
| [佛山市文明行为促进条例](原文/佛山市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181809e313801809e727c8300ff) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 机构身份与应办事项记录](条文补录14804.lean#L10) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L250) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 11 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L28) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 16 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L45) · [17](佛山市文明行为促进条例.lean#L11) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 22 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 23 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 24 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 25 条 · 义务](行为规范001.lean#L254) · [第 26 条 · 各级职责](条文补录701.lean#L79) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 28 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 30 条 · 鼓励事项](条文补录1501.lean#L208) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 32 条 · 指定主体实际经办的核对](条文补录14803.lean#L10) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 36 条 · 义务](行为规范001.lean#L258) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 38 条 · 适用语境与行使权利](条文补录14807.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L40) · [41](佛山市文明行为促进条例.lean#L31) · [第 42 条 · 何时开始施行](条文补录001.lean#L759) |
| [佛山市河涌水污染防治条例](原文/佛山市河涌水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e947bb5c72a31) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 明示途径核对](条文补录2701.lean#L129) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 7 条 · 直接负责事项](条文补录801.lean#L161) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 10 条 · 义务](行为规范001.lean#L296) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 12 条 · 制定编制主体](条文补录2201.lean#L116) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 14 条 · 适用语境与行使权利](条文补录14807.lean#L28) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 16 条 · 义务](行为规范001.lean#L300) · [第 17 条 · 义务](行为规范001.lean#L304) · [18](佛山市河涌水污染防治条例.lean#L11) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 禁止行为](条文补录001.lean#L785) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [23](佛山市河涌水污染防治条例.lean#L33) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 26 条 · 义务](行为规范001.lean#L308) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 条件禁止](条文补录401.lean#L444) · [第 29 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L312) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 34 条 · 任一情形](条文补录001.lean#L806) · [第 35 条 · 罚款上限](条文补录101.lean#L173) · [第 36 条 · 罚款区间](数值规则.lean#L121) · [第 37 条 · 何时开始施行](条文补录001.lean#L823) |
| [佛山市治理货物运输车辆超限超载条例](原文/佛山市治理货物运输车辆超限超载条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L259) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 按分工核对各方职责与具体任务](条文补录14801.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 义务](行为规范001.lean#L319) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 9 条 · 提前量](条文补录101.lean#L184) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 11 条 · 义务](行为规范001.lean#L323) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L27) · [14](佛山市治理货物运输车辆超限超载条例.lean#L11) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 21 条 · 任一情形](条文补录001.lean#L836) · [第 22 条 · 办理管理主体](条文补录2201.lean#L129) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 条件许可行为](条文补录901.lean#L129) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 26 条 · 罚款上限](条文补录101.lean#L197) · [27](佛山市治理货物运输车辆超限超载条例.lean#L33) · [第 28 条 · 罚款上限](条文补录101.lean#L208) · [第 29 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 30 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 31 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L39) · [第 32 条 · 何时开始施行](条文补录14402.lean#L14) |
| [佛山市海绵城市建设管理条例](原文/佛山市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd56c1132f9) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 并列两项任务](条文补录1101.lean#L104) · [第 6 条 · 并列义务](条文补录401.lean#L457) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 9 条 · 义务](行为规范001.lean#L330) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 13 条 · 义务](行为规范001.lean#L334) · [第 14 条 · 阶段义务](条文补录501.lean#L145) · [15](佛山市海绵城市建设管理条例.lean#L11) · [第 16 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 17 条 · 明示途径核对](条文补录2701.lean#L155) · [第 18 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 22 条 · 何时开始施行](条文补录001.lean#L854) |
| [佛山市矛盾纠纷多元化解条例](原文/佛山市矛盾纠纷多元化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0184177489) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 鼓励事项](条文补录1501.lean#L250) · [4](佛山市矛盾纠纷多元化解条例.lean#L11) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 6 条 · 鼓励事项](条文补录1501.lean#L264) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L207) · [8](佛山市矛盾纠纷多元化解条例.lean#L22) · [第 9 条 · 及时办理](条文补录1201.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L341) · [第 11 条 · 条件义务](条文补录401.lean#L470) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 条件义务](条文补录401.lean#L483) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 15 条 · 可选办理方式](条文补录3101.lean#L152) · [第 16 条 · 并列两项任务](条文补录1101.lean#L117) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 依规办理核对](条文补录3801.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L345) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 24 条 · 何时开始施行](条文补录001.lean#L867) |
| [佛山市非户籍人口居住登记条例](原文/佛山市非户籍人口居住登记条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36bc11b50300) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L375) · [第 3 条 · 义务](行为规范001.lean#L390) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 分项义务](条文补录301.lean#L392) · [第 6 条 · 机构身份与应办事项记录](条文补录14804.lean#L28) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L115) · [第 8 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 10 条 · 工作日数余量](条文补录001.lean#L963) · [第 11 条 · 期限余量](数值规则.lean#L160) · [第 12 条 · 工作日数余量](条文补录001.lean#L977) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [25](佛山市非户籍人口居住登记条例.lean#L11) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [28](佛山市非户籍人口居住登记条例.lean#L38) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 30 条 · 何时开始施行](条文补录001.lean#L991) |
| [佛山市排水管理条例](原文/佛山市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 主体权利行使](条文补录901.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L219) · [第 8 条 · 鼓励事项](条文补录1501.lean#L194) · [第 9 条 · 并列义务](条文补录401.lean#L314) · [第 10 条 · 阶段义务](条文补录501.lean#L119) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 12 条 · 条件义务](条文补录401.lean#L327) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 16 条 · 日数余量](条文补录001.lean#L684) · [第 17 条 · 全部条件](条文补录001.lean#L698) · [第 18 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 19 条 · 期限余量](数值规则.lean#L108) · [第 20 条 · 立即办理](条文补录1201.lean#L104) · [第 21 条 · 义务](行为规范001.lean#L223) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 23 条 · 公示公开要求](条文补录2401.lean#L63) · [第 24 条 · 义务](行为规范001.lean#L227) · [第 25 条 · 义务](行为规范001.lean#L231) · [第 26 条 · 义务](行为规范001.lean#L235) · [第 27 条 · 义务](行为规范001.lean#L239) · [第 28 条 · 办理管理主体](条文补录2201.lean#L103) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 30 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 31 条 · 条件义务](条文补录401.lean#L353) · [第 32 条 · 义务](行为规范001.lean#L243) · [第 33 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 35 条 · 罚款区间](条文补录001.lean#L717) · [第 36 条 · 罚款区间](条文补录001.lean#L732) · [第 37 条 · 罚款上限](条文补录101.lean#L148) · [第 38 条 · 罚款区间](条文补录001.lean#L746) · [第 39 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 40 条 · 何时开始施行](条文补录14201.lean#L84) |
| [佛山市残疾人保障条例](原文/佛山市残疾人保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c) | 51 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L243) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 义务](行为规范001.lean#L265) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 8 条 · 比例下限](条文补录101.lean#L159) · [第 9 条 · 义务](行为规范001.lean#L269) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 并列义务](条文补录401.lean#L366) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 14 条 · 义务](行为规范001.lean#L273) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 16 条 · 条件义务](条文补录401.lean#L379) · [第 17 条 · 条件许可行为](条文补录901.lean#L103) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 19 条 · 并列三项任务](条文补录1101.lean#L91) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 22 条 · 并列义务](条文补录401.lean#L392) · [第 23 条 · 加强工作](条文补录1701.lean#L103) · [第 24 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 25 条 · 可选办理方式](条文补录3101.lean#L138) · [第 26 条 · 会同办理](条文补录1201.lean#L117) · [第 27 条 · 义务](行为规范001.lean#L277) · [第 28 条 · 规定要求核对](条文补录1401.lean#L91) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L281) · [第 34 条 · 明示途径核对](条文补录2701.lean#L103) · [第 35 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 37 条 · 鼓励事项](条文补录1501.lean#L236) · [第 38 条 · 义务](行为规范001.lean#L285) · [第 39 条 · 义务](行为规范001.lean#L289) · [第 40 条 · 条件义务](条文补录401.lean#L405) · [第 41 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 42 条 · 条件义务](条文补录401.lean#L418) · [第 43 条 · 禁止事项正反记录核对](条文补录9701.lean#L132) · [第 44 条 · 并列义务](条文补录401.lean#L431) · [第 45 条 · 结合情形核对](条文补录2701.lean#L116) · [第 46 条 · 并列行为核对](条文补录2301.lean#L96) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 49 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 51 条 · 何时开始施行](条文补录001.lean#L772) |
| [佛山市窨井盖安全管理条例](原文/佛山市窨井盖安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ffa28d366ad) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 义务](行为规范001.lean#L352) · [第 5 条 · 义务](行为规范001.lean#L356) · [第 6 条 · 义务](行为规范001.lean#L360) · [第 7 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 8 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 9 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 10 条 · 期限余量](数值规则.lean#L134) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 12 条 · 分项义务](条文补录301.lean#L311) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 工作日数余量](条文补录001.lean#L880) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 16 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 17 条 · 罚款上限](条文补录101.lean#L219) · [第 18 条 · 罚款上限](条文补录101.lean#L230) · [第 19 条 · 何时开始施行](条文补录001.lean#L897) |
| [佛山市经营性自建房使用安全管理条例](原文/佛山市经营性自建房使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01990810ee9b252e) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L337) · [第 3 条 · 义务](行为规范001.lean#L367) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 6 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 7 条 · 可选行为记录](条文补录9901.lean#L31) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L232) · [第 10 条 · 分项禁止](条文补录301.lean#L354) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 13 条 · 义务](行为规范001.lean#L371) · [第 14 条 · 义务](行为规范001.lean#L375) · [第 15 条 · 义务](行为规范001.lean#L379) · [第 16 条 · 期限余量](数值规则.lean#L147) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 19 条 · 条件下的义务与禁止](条文补录601.lean#L235) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L383) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 23 条 · 制定编制主体](条文补录2201.lean#L142) · [第 24 条 · 社会公开](条文补录1201.lean#L143) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 27 条 · 罚款区间](条文补录001.lean#L910) · [第 28 条 · 罚款区间](条文补录001.lean#L923) · [第 29 条 · 罚款区间](条文补录001.lean#L936) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L75) · [第 31 条 · 何时开始施行](条文补录001.lean#L950) |
| [佛山市城市轨道交通管理条例](原文/佛山市城市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f95688f4229b) | 待核 | [原文第 46 行](原文/佛山市城市轨道交通管理条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L8) |
| [佛山市机动车和非道路移动机械排气污染防治条例](原文/佛山市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bdbd9bc5a3019) | 待核 | [原文第 54 行](原文/佛山市机动车和非道路移动机械排气污染防治条例.md?plain=1#L54) · [节选 · 适用范围](条文节选.lean#L28) |

# 泰州市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 970 / 970 个可计条号，其中 948 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [泰州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f)

索引公布日 2025-04-09，施行日 2025-04-09。

> 第十一条　市人民政府应当建立健全市场主体迁移综合服务协调机制，协调解决市场主体跨区域迁移中的重大事项。
> 有关部门应当优化市场主体在本市行政区域内跨区域迁移服务措施，依法及时办理市场主体变更登记手续。除法律、法规另有规定外，不得以任何形式限制市场主体自由迁移。

[第 11 条 · 第二款迁移限制的禁止 · 查看 Lean 形式化](泰州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款迁移限制的禁止。本市行政区域内的跨区域迁移，法律、法规无另行规定时不得限制。 -/
def localTransferRestrictionBar (localCrossAreaTransfer separateLegalRule : Bool) : Bool :=
  localCrossAreaTransfer && !separateLegalRule

theorem localTransferRestrictionBarApplies (localCrossAreaTransfer separateLegalRule : Bool) :
    localTransferRestrictionBar localCrossAreaTransfer separateLegalRule = true ↔
      localCrossAreaTransfer = true ∧ separateLegalRule = false := by
  cases localCrossAreaTransfer <;> cases separateLegalRule <;> decide

example : localTransferRestrictionBar true false = true := by decide
example : localTransferRestrictionBar true true = false := by decide
```

</details>

> 第四十五条　市、县级市（区）人民政府应当组织有关部门编制针对市场主体的年度行政执法检查计划，明确检查主体、检查对象范围、检查方式、检查项目和检查比例等内容，并于每年三月底前向社会公布。
> 针对市场主体的年度行政执法检查计划确需调整的，由有关部门提出调整方案，报同级人民政府批准后向社会公布。
> 除重点监管企业外，同一系统上级部门已对同一企业检查的，原则上下级部门不得再次实施检查。

[第 45 条 · 第三款重复检查限制 · 查看 Lean 形式化](泰州市优化营商环境条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款重复检查限制。同一系统上级部门已检查同一企业，且企业不属于重点监管企业时，下级部门原则上不得再次检查。 -/
def repeatInspectionBar (sameSystem superiorCheckedSameCompany keyRegulated : Bool) : Bool :=
  sameSystem && superiorCheckedSameCompany && !keyRegulated

theorem repeatInspectionBarApplies (sameSystem superiorCheckedSameCompany keyRegulated : Bool) :
    repeatInspectionBar sameSystem superiorCheckedSameCompany keyRegulated = true ↔
      sameSystem = true ∧ superiorCheckedSameCompany = true ∧ keyRegulated = false := by
  cases sameSystem <;> cases superiorCheckedSameCompany <;> cases keyRegulated <;> decide

example : repeatInspectionBar true true false = true := by decide
example : repeatInspectionBar true true true = false := by decide
```

</details>

### [泰州市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9)

索引公布日 2025-06-10，施行日 2025-06-10。

> 第六条　市、县级市（区）住宅物业管理主管部门应当对在住宅物业服务中取得显著成绩的物业服务人和在住宅物业管理中有突出贡献的业主委员会、业主，给予表彰和奖励。

[第 6 条 · 住宅物业管理主管部门的表彰奖励职责 · 查看 Lean 形式化](泰州市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅物业管理主管部门的表彰奖励职责。按物业服务人、业主委员会和业主分别判断成绩或贡献条件。 -/
inductive PropertyRecognitionRecipient where
  | serviceProvider | ownersCommittee | owner | other

def propertyRecognitionRequired (recipient : PropertyRecognitionRecipient)
    (significantService outstandingManagementContribution : Bool) : Bool :=
  match recipient with
  | .serviceProvider => significantService
  | .ownersCommittee | .owner => outstandingManagementContribution
  | .other => false

theorem propertyRecognitionByRecipient
    (recipient : PropertyRecognitionRecipient) (service contribution : Bool) :
    propertyRecognitionRequired recipient service contribution = true ↔
      (recipient = .serviceProvider ∧ service = true) ∨
      ((recipient = .ownersCommittee ∨ recipient = .owner) ∧ contribution = true) := by
  cases recipient <;> simp [propertyRecognitionRequired]

example : propertyRecognitionRequired .ownersCommittee false true = true := rfl
example : propertyRecognitionRequired .serviceProvider false true = false := rfl
```

</details>

> 第六十四条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。

[第 64 条 · 相对集中行政处罚权下的执行主体 · 查看 Lean 形式化](泰州市住宅物业管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相对集中行政处罚权下的执行主体。同时属于条例行政处罚且相对集中规定要求其他执法主体实施时，适用该规定。 -/
def applyCentralizedEnforcement
    (penaltyUnderRegulation assignedToOtherByCentralization : Bool) : Bool :=
  penaltyUnderRegulation && assignedToOtherByCentralization

theorem centralizedPenaltyRequiresBothConditions (covered assigned : Bool) :
    applyCentralizedEnforcement covered assigned = true ↔
      covered = true ∧ assigned = true := by
  simp [applyCentralizedEnforcement]

example : applyCentralizedEnforcement true true = true := rfl
example : applyCentralizedEnforcement true false = false := rfl
```

</details>

### [泰州市全民健身条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e)

索引公布日 2022-12-02，施行日 2023-03-01。

> 第十条　市、县级市（区）人民政府应当对在全民健身事业中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。

[第 10 条 · 表彰奖励的对象与依据 · 查看 Lean 形式化](泰州市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励的对象与依据。记录组织或个人是否在全民健身事业中作出突出贡献，以及表彰奖励是否按国家规定给予 -/
inductive Contributor where
  | organization | individual | other

def fitnessRecognitionUnderArt10
    (contributor : Contributor) (outstandingFitnessContribution followsNationalRules : Bool) : Bool :=
  match contributor with
  | .organization | .individual => outstandingFitnessContribution && followsNationalRules
  | .other => false

theorem fitnessRecognitionFollowsNationalRules (contributor : Contributor)
    (outstanding : Bool) :
    fitnessRecognitionUnderArt10 contributor outstanding false = false := by
  cases contributor <;> cases outstanding <;> rfl

example : fitnessRecognitionUnderArt10 .organization true true = true := by decide
example : fitnessRecognitionUnderArt10 .individual false true = false := by decide
example : fitnessRecognitionUnderArt10 .individual true false = false := by decide
```

</details>

> 第三十条　幼儿园应当为学前儿童提供适宜的室内外活动场地和体育设施、器材，开展符合学前儿童特点的体育活动，每年至少举办一次亲子运动会。

[第 30 条 · 幼儿园体育活动和亲子运动会 · 查看 Lean 形式化](泰州市全民健身条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 幼儿园体育活动和亲子运动会。核对适宜的室内外场地及体育设施器材、适龄体育活动和年度亲子运动会次数 -/
def kindergartenFitnessUnderArt30
    (suitableIndoorOutdoorVenues suitableFacilitiesAndEquipment ageAppropriateActivities : Bool)
    (annualFamilySportsMeets : Nat) : Bool :=
  suitableIndoorOutdoorVenues && suitableFacilitiesAndEquipment && ageAppropriateActivities &&
    decide (1 ≤ annualFamilySportsMeets)

theorem kindergartenRequiresAnnualFamilySportsMeet :
    kindergartenFitnessUnderArt30 true true true 0 = false := by decide

example : kindergartenFitnessUnderArt30 true true true 1 = true := by decide
example : kindergartenFitnessUnderArt30 false true true 2 = false := by decide
```

</details>

### [泰州市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412)

索引公布日 2025-12-09，施行日 2026-01-01。

> 第十九条　市、县级市（区）人民政府应当支持为老年人提供家庭适老化改造、适老产品安装、康复辅助器具配备和使用指导，安装必要的一键呼叫、信息传输和安全监控等智慧设备。
> 符合条件的老年人家庭进行适老化改造，由民政部门按照规定给予补贴。

[第 19 条 · 老年人家庭适老化改造补贴 · 查看 Lean 形式化](泰州市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老年人家庭适老化改造补贴。符合条件的老年人家庭进行适老化改造，由民政部门按照规定给予补贴。 -/
def homeAdaptationSubsidyDue (eligibleOlderHousehold conductsHomeAdaptation : Bool) : Bool :=
  eligibleOlderHousehold && conductsHomeAdaptation

theorem eligibilityAloneDoesNotTriggerSubsidy :
    homeAdaptationSubsidyDue true false = false := rfl

example : homeAdaptationSubsidyDue true true = true := rfl
example : homeAdaptationSubsidyDue false true = false := rfl
```

</details>

> 第四十三条　市、县级市（区）人民政府应当统筹发展银发经济，推进大健康产业和养老服务事业的深度融合，重点发展与老年人日常生活密切相关的食品、药品以及老年用品行业，扩大多层次、多样化、个性化的养老服务和产品供给。

[第 43 条 · 市、县级市（区）人民政府发展银发经济 · 查看 Lean 形式化](泰州市养老服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级市（区）人民政府发展银发经济。市、县级市（区）人民政府应重点发展与老年人日常生活密切相关的食品、药品以及老年用品行业。 -/
inductive SilverEconomyIndustry where
  | food
  | medicine
  | olderPersonsGoods
  | other

def listedPriorityIndustry (industry : SilverEconomyIndustry) (closelyRelatedToDailyLife : Bool) :
    Bool :=
  closelyRelatedToDailyLife && (match industry with
    | .food | .medicine | .olderPersonsGoods => true
    | .other => false)

theorem dailyRelevanceAloneDoesNotDetermineListedPriority :
    listedPriorityIndustry .other true = false := rfl

example : listedPriorityIndustry .olderPersonsGoods true = true := rfl
example : listedPriorityIndustry .food false = false := rfl
```

</details>

### [泰州市农业面源污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第二条　在本市行政区域内开展农业面源污染防治相关工作，应当遵守本条例。

[第 2 条 · 农业面源污染防治工作地域范围 · 查看 Lean 形式化](泰州市农业面源污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染防治工作地域范围。在本市行政区域内开展农业面源污染防治相关工作，应当遵守本条例。 -/
def inArticle2Scope (withinCity relevantWork : Bool) : Bool :=
  withinCity && relevantWork

theorem article2_scope (withinCity relevantWork : Bool)
    (localWork : withinCity = true) (related : relevantWork = true) :
    inArticle2Scope withinCity relevantWork = true := by
  simp [inArticle2Scope, localWork, related]

example : inArticle2Scope true true = true := by decide
example : inArticle2Scope false true = false := by decide
```

</details>

> 第二十九条　市、县级市（区）人民政府应当建立完善病死动物无害化处理体系。
> 染疫畜禽及其排泄物、染疫畜禽产品、病死或者死因不明的畜禽和水产养殖中大量死亡的鱼、蟹等，应当按照有关规定进行深埋、化制、焚烧或者交由无害化处理（收集）场所集中处理，严禁随意处置。
> 水产养殖户应当按照规定及时利用和处置养殖中产生的废弃水草，不得弃置于河道、湖泊、沟渠等水体及其最高水位线以下的滩地、岸坡。

[第 29 条 · 第一款人民政府职责 · 查看 Lean 形式化](泰州市农业面源污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款人民政府职责。市、县级市（区）人民政府应当建立完善病死动物无害化处理体系。 -/
inductive Article29Actor where
  | cityGovernment
  | countyLevelGovernment
  | other

def article29SystemDuty : Article29Actor → Bool
  | .cityGovernment | .countyLevelGovernment => true
  | .other => false

theorem article29_governments (actor : Article29Actor)
    (localGovernment : actor = .cityGovernment ∨ actor = .countyLevelGovernment) :
    article29SystemDuty actor = true := by
  rcases localGovernment with h | h <;> simp [h, article29SystemDuty]

example : article29SystemDuty .countyLevelGovernment = true := by decide
example : article29SystemDuty .other = false := by decide
```

</details>

### [泰州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c)

索引公布日 2024-04-02，施行日 2024-04-15。

> 第三十一条　列入市人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。

[第 31 条 · 市人民代表大会审议中的撤回 · 查看 Lean 形式化](泰州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会审议中的撤回。列入会议议程的法规案在交付表决前由提案人申请撤回时，书面说明理由、主席团同意并向大会报告后，审议即行终止。 -/
def article31ReviewEnds (onAgenda beforeVote requested writtenReasons consent reported : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && consent && reported

theorem article31WithdrawalNeedsPresidiumConsent (onAgenda beforeVote requested writtenReasons reported : Bool) :
    article31ReviewEnds onAgenda beforeVote requested writtenReasons false reported = false := by
  simp [article31ReviewEnds]

example : article31ReviewEnds true true true true true true = true := by decide
example : article31ReviewEnds true true true true true false = false := by decide
```

</details>

> 第五十二条　拟提请常务委员会会议审议通过的地方性法规案，经常务委员会会议审议后，仍有重大问题需要进一步研究的，由主任会议提出，经联组会议或者全体会议同意，可以暂不付表决，交法制委员会和有关专门委员会、常务委员会工作机构进一步审议或者审查。

[第 52 条 · 市人大常委会审议后的暂缓表决 · 查看 Lean 形式化](泰州市制定地方性法规条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会审议后的暂缓表决。拟提请常委会会议审议通过的法规案经会议审议后仍有重大问题需要进一步研究，主任会议提出并获联组会议或者全体会议同意的，可以暂缓表决并交有关机构进一步审查。 -/
def article52MayDefer (proposedForPassage reviewed majorIssue proposal jointConsent fullConsent : Bool) : Bool :=
  proposedForPassage && reviewed && majorIssue && proposal && (jointConsent || fullConsent)

theorem article52EitherMeetingMayConsent (jointConsent fullConsent : Bool) :
    article52MayDefer true true true true jointConsent fullConsent = (jointConsent || fullConsent) := by
  rfl

example : article52MayDefer true true true true true false = true := by decide
example : article52MayDefer true true true true false true = true := by decide
example : article52MayDefer true true true true false false = false := by decide
```

</details>

### [泰州市历史文化名城名镇保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421)

索引公布日 2018-12-04，施行日 2019-03-01。

> 第十二条　未被确定为历史文化街区，符合下列条件之一的区域，市、县级市人民政府可以确定为历史地段：
> （一）传统格局和历史风貌比较完整，并具有一定规模;
> （二）具有典型性和鲜明性，能够反映一定历史时期的民族和地方特色；
> （三）文物古迹较多或者泰州传统民居成片分布。

[第 12 条 · 历史地段的认定条件 · 查看 Lean 形式化](泰州市历史文化名城名镇保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史地段的认定条件。尚未确定为历史文化街区的区域，满足保护格局及规模条件、典型性条件或古迹与传统民居条件之一时，可以确定为历史地段。 -/
def mayDesignateHistoricArea
    (historicDistrict intactPatternAndCharacter sufficientScale representativeCharacter
      numerousRelics clusteredTraditionalDwellings : Bool) : Bool :=
  !historicDistrict &&
    ((intactPatternAndCharacter && sufficientScale) || representativeCharacter ||
      numerousRelics || clusteredTraditionalDwellings)

theorem clusterQualifiesOnlyOutsideHistoricDistrict (historicDistrict : Bool) :
    mayDesignateHistoricArea historicDistrict false false false false true =
      !historicDistrict := by
  cases historicDistrict <;> rfl

example : mayDesignateHistoricArea false true true false false false = true := rfl
example : mayDesignateHistoricArea false true false false false false = false := rfl
```

</details>

> 第十三条　建成三十年以上未公布为文物保护单位，并且未登记为不可移动文物，符合下列条件之一的建筑物、构筑物，市、县级市人民政府可以确定为历史建筑：
> （一）建筑样式与细部等具有一定的艺术价值和地方特色；
> （二）建筑材料、结构、施工技术反映当时的建筑工程技术和科技水平；
> （三）建筑形体组合或者空间布局在一定时期具有先进性；
> （四）具有其他历史价值。

[第 13 条 · 历史建筑的认定条件 · 查看 Lean 形式化](泰州市历史文化名城名镇保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑的认定条件。建筑物或构筑物须建成满三十年，未公布为文物保护单位且未登记为不可移动文物，并符合四项价值条件之一。 -/
def mayDesignateHistoricBuilding (age : Nat)
    (protectedUnit registeredRelic artisticAndLocalValue reflectsEngineering advancedLayout
      otherHistoricValue : Bool) : Bool :=
  decide (30 ≤ age) && !protectedUnit && !registeredRelic &&
    (artisticAndLocalValue || reflectsEngineering || advancedLayout || otherHistoricValue)

theorem otherHistoricValueAtThirty :
    mayDesignateHistoricBuilding 30 false false false false false true = true := rfl

example : mayDesignateHistoricBuilding 31 false false true false false false = true := rfl
example : mayDesignateHistoricBuilding 29 false false false false false true = false := rfl
example : mayDesignateHistoricBuilding 30 false true false false false true = false := rfl
```

</details>

> 第四十七条　违反本条例规定，有关主管部门及其工作人员不履行监督管理职责，发现违法行为不予查处或者有其他滥用职权、玩忽职守、徇私舞弊行为，对有关负责人和直接责任人由所在单位或者上级主管机关给予处分。

[第 47 条 · 责任人员处分 · 查看 Lean 形式化](泰州市历史文化名城名镇保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任人员处分。主管部门及工作人员违反条例规定，存在不履行监管职责、发现违法不查处或其他滥权、失职、徇私舞弊行为时，由所在单位或上级主管机关处分有关负责人、直接责任人。 -/
def heritageDisciplineRequired (violatesRegulation responsibleLeader directlyResponsible
    failsOversight knowinglyFailsToInvestigate abuseOfPower neglectOfDuty favoritism : Bool) : Bool :=
  violatesRegulation && (responsibleLeader || directlyResponsible) &&
    (failsOversight || knowinglyFailsToInvestigate || abuseOfPower || neglectOfDuty || favoritism)

def heritageDisciplinaryAuthority (personnelUnit superiorAuthority : Bool) : Bool :=
  personnelUnit || superiorAuthority

theorem failureToInvestigateTriggersDiscipline
    (failsOversight abuseOfPower neglectOfDuty favoritism : Bool) :
    heritageDisciplineRequired true false true failsOversight true abuseOfPower neglectOfDuty favoritism = true := by
  simp [heritageDisciplineRequired]

theorem heritageDisciplinaryAuthorityIff (personnelUnit superiorAuthority : Bool) :
    heritageDisciplinaryAuthority personnelUnit superiorAuthority = true ↔
    personnelUnit = true ∨ superiorAuthority = true := by
  simp [heritageDisciplinaryAuthority, Bool.or_eq_true]

example : heritageDisciplineRequired true true false false true false false false = true := by decide
example : heritageDisciplineRequired true false false false true false false false = false := by decide
example : heritageDisciplinaryAuthority false true = true := by decide
example : heritageDisciplinaryAuthority false false = false := by decide
```

</details>

### [泰州市垛田保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第三条　本条例所称垛田，又称垎田、垎岸等，是指在本市里下河地区人工开挖网状深沟，扒取湖荡、沼泽泥土堆垒形成，多面环水、水田交错、形态各异的垛状农田，以及与之相关的传统农业系统、生态系统和文化自然景观。

[第 3 条 · 垛田定义 · 查看 Lean 形式化](泰州市垛田保护条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垛田定义。垛状农田以里下河地域、形成方式和形态为要素，相关传统农业系统、生态系统及文化自然景观也在定义内 -/
def qualifiesAsDuoField (inLixiahe artificialNetworkDitches piledLakeOrMarshSoil
    waterOnSeveralSides interspersedPaddies moundFarmland : Bool) : Bool :=
  inLixiahe && artificialNetworkDitches && piledLakeOrMarshSoil &&
    waterOnSeveralSides && interspersedPaddies && moundFarmland

def fallsWithinDuoFieldDefinition (qualifyingFarmland associatedAgriculture
    associatedEcology associatedLandscape : Bool) : Bool :=
  qualifyingFarmland || associatedAgriculture || associatedEcology || associatedLandscape

theorem associatedEcosystemIncluded (farmland agriculture landscape : Bool) :
    fallsWithinDuoFieldDefinition farmland agriculture true landscape = true := by
  simp [fallsWithinDuoFieldDefinition]

example : qualifiesAsDuoField true true true true true true = true := by decide
example : qualifiesAsDuoField false true true true true true = false := by decide
example : fallsWithinDuoFieldDefinition false false false false = false := by decide
```

</details>

> 第九条　下列镇（街道）和村的垛田区域划为垛田保护区：
> （一）兴化市千垛镇、沙沟镇、中堡镇、垛田街道；
> （二）海陵区华港镇港口村、溪西村、溪东村；
> （三）姜堰区淤溪镇周庄村、杨庄村。
> 垛田保护区实行分级保护，分为一般保护区和重点保护区。

[第 9 条 · 保护区地域范围 · 查看 Lean 形式化](泰州市垛田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区地域范围。核对列明的镇、街道或村及地块是否为垛田 -/
def listedDuotianLocation (district locality village : String) : Bool :=
  (district == "兴化市" && (["千垛镇", "沙沟镇", "中堡镇", "垛田街道"].contains locality)) ||
  (district == "海陵区" && locality == "华港镇" && (["港口村", "溪西村", "溪东村"].contains village)) ||
  (district == "姜堰区" && locality == "淤溪镇" && (["周庄村", "杨庄村"].contains village))

def coveredDuotianParcel (district locality village : String) (isDuotian : Bool) : Bool :=
  listedDuotianLocation district locality village && isDuotian

theorem listedTownStillRequiresDuotian (village : String) :
    coveredDuotianParcel "兴化市" "千垛镇" village false = false := by
  simp [coveredDuotianParcel]

example : coveredDuotianParcel "海陵区" "华港镇" "溪西村" true = true := by decide
example : coveredDuotianParcel "姜堰区" "华港镇" "溪西村" true = false := by decide
```

</details>

> 第十九条　垛田一般保护区内禁止下列行为：
> （一）擅自取土、挖塘损毁垛田；
> （二）擅自平垛、填堵、围圈垛田水域，破坏垛田水系；
> （三）倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物，排放未经处理达标的污水以及其他有毒有害物质；
> （四）法律、法规规定的其他禁止行为。
> 垛田重点保护区内，除禁止前款所列行为外，还禁止下列行为：
> （一）建设畜禽养殖场；
> （二）投饵式水产养殖；
> （三）擅自架设杆线等设施，破坏垛田风貌。

[第 19 条 · 分级保护的禁止行为 · 查看 Lean 形式化](泰州市垛田保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分级保护的禁止行为。模型以行为已符合相应条文事实要件为输入，重点保护区沿用一般保护区所列禁止行为，并增加重点保护区三项禁止行为 -/
structure DuotianActivities where
  unauthorizedDamageToFields : Bool
  unauthorizedDamageToWaterSystem : Bool
  prohibitedWasteOrDischarge : Bool
  otherwiseProhibitedByLaw : Bool
  livestockOrPoultryFarmConstruction : Bool
  feedBasedAquaculture : Bool
  unauthorizedSceneryDamagingInstallations : Bool

def duotianActivityProhibited (keyZone : Bool) (activity : DuotianActivities) : Bool :=
  (activity.unauthorizedDamageToFields || activity.unauthorizedDamageToWaterSystem ||
    activity.prohibitedWasteOrDischarge || activity.otherwiseProhibitedByLaw) ||
  (keyZone && (activity.livestockOrPoultryFarmConstruction || activity.feedBasedAquaculture ||
    activity.unauthorizedSceneryDamagingInstallations))

theorem generalProhibitionAppliesInKeyZone (activity : DuotianActivities)
    (prohibited : duotianActivityProhibited false activity = true) :
    duotianActivityProhibited true activity = true := by
  simp [duotianActivityProhibited] at prohibited ⊢
  simp [prohibited]

example : duotianActivityProhibited true ⟨false, false, false, false, false, true, false⟩ = true := by decide
example : duotianActivityProhibited false ⟨false, false, false, false, false, true, false⟩ = false := by decide
```

</details>

### [泰州市城市快速路管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b)

索引公布日 2024-01-29，施行日 2024-03-01。

> 第八条　城市快速路禁止行人以及下列车辆通行：
> （一）非机动车；
> （二）摩托车、残疾人专用车、拖拉机、低速载货汽车、三轮汽车；
> （三）履带车、牵引车、专项作业车、轮式专用机械车、拖挂施工机具的车辆；
> （四）悬挂试车号牌、教练车号牌的车辆；
> （五）设计最高时速低于七十公里的车辆；
> （六）法律、法规和交通标志禁止通行的其他车辆。
> 执行交通治安管理、抢险救援等任务的警车、消防车、抢险救援车不受前款规定限制。

[第 8 条 · 城市快速路车辆通行限制 · 查看 Lean 形式化](泰州市城市快速路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市快速路车辆通行限制。车辆属于第一款列举类别或设计最高时速不足七十公里即受限，执行相关任务的警车、消防车、抢险救援车适用第二款例外。列举类别合并为一个外部判定。 -/
def vehiclePassageProhibited (listedVehicle : Bool) (designSpeedKmh : Nat)
    (policeFireOrRescueVehicle assignedMission : Bool) : Bool :=
  (listedVehicle || decide (designSpeedKmh < 70)) && !(policeFireOrRescueVehicle && assignedMission)

theorem qualifyingMissionVehicleIsExempt (listedVehicle : Bool) (designSpeedKmh : Nat) :
    vehiclePassageProhibited listedVehicle designSpeedKmh true true = false := by
  simp [vehiclePassageProhibited]

example : vehiclePassageProhibited false 69 false false = true := by decide
example : vehiclePassageProhibited false 70 false false = false := by decide
example : vehiclePassageProhibited true 69 true false = true := by decide
```

</details>

> 第十条　进入城市快速路的车辆，遇雨、雾、路面结冰或者其他有碍正常行驶情况时，应当减速行驶并加大行车间距。
> 进入城市快速路的车辆，能见度低于二百米时，应当开启雾灯和防眩目近光灯、示廓灯、前后位灯，时速不得超过五十公里，与同一车道内前车保持安全行车间距；能见度低于五十米时，还应当开启危险报警闪光灯，以不超过二十公里的时速就近驶离城市快速路。

[第 10 条 · 城市快速路低能见度限速与驶离 · 查看 Lean 形式化](泰州市城市快速路管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市快速路低能见度限速与驶离。能见度低于五十米时适用二十公里时速上限及就近驶离要求；从五十米到低于二百米适用五十公里时速上限。 -/
def visibilitySpeedAndExit (visibilityMeters : Nat) : Option Nat × Bool :=
  if visibilityMeters < 50 then (some 20, true)
  else if visibilityMeters < 200 then (some 50, false)
  else (none, false)

theorem underFiftyRequiresLowerLimitAndExit {visibilityMeters : Nat}
    (low : visibilityMeters < 50) :
    visibilitySpeedAndExit visibilityMeters = (some 20, true) := by
  simp [visibilitySpeedAndExit, low]

example : visibilitySpeedAndExit 49 = (some 20, true) := by decide
example : visibilitySpeedAndExit 50 = (some 50, false) := by decide
example : visibilitySpeedAndExit 200 = (none, false) := by decide
```

</details>

### [泰州市市区烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第三条　本条例所称烟花爆竹，是指用火药制成的，能产生烟光、声响的各种烟花、鞭炮和礼花弹等制品。

[第 3 条 · 术语定义的列举范围 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 术语定义的列举范围。条文明列烟花、鞭炮和礼花弹，并以“等”保留同类制品的纳入空间。模型接收经外部确认的其余法定要件及同类性，仅判断术语范围。 -/
inductive StatutoryProductClass where
  | fireworks | firecrackers | festivalDisplayShells | unlisted
  deriving DecidableEq

inductive TermScope where
  | expresslyEnumerated | coveredByOpenList | outsideDefinition | undetermined
  deriving DecidableEq

def articleThreeTermScope (category : StatutoryProductClass)
    (otherRequirements similarToEnumerated : Option Bool) : TermScope :=
  match otherRequirements with
  | some false => .outsideDefinition
  | none => .undetermined
  | some true =>
    match category with
    | .fireworks | .firecrackers | .festivalDisplayShells => .expresslyEnumerated
    | .unlisted =>
      match similarToEnumerated with
      | some true => .coveredByOpenList
      | some false => .outsideDefinition
      | none => .undetermined

theorem unlistedTermRequiresConfirmedSimilarity (otherRequirements similarToEnumerated : Option Bool) :
    articleThreeTermScope .unlisted otherRequirements similarToEnumerated = .coveredByOpenList ↔
      otherRequirements = some true ∧ similarToEnumerated = some true := by
  cases otherRequirements with
  | none => simp [articleThreeTermScope]
  | some precondition =>
    cases precondition <;> cases similarToEnumerated <;> simp [articleThreeTermScope]
    rename_i similarity
    cases similarity <;> decide

example : articleThreeTermScope .firecrackers (some true) none = .expresslyEnumerated := by decide
example : articleThreeTermScope .unlisted (some true) (some true) = .coveredByOpenList := by decide
example : articleThreeTermScope .unlisted (some true) none = .undetermined := by decide
example : articleThreeTermScope .unlisted (some true) (some false) = .outsideDefinition := by decide
example : articleThreeTermScope .fireworks (some false) none = .outsideDefinition := by decide
example : articleThreeTermScope .fireworks none none = .undetermined := by decide
```

</details>

> 第八条　禁止在下列地点燃放烟花爆竹：
> （一）文物保护单位、展览馆、纪念馆、图书馆、博物馆、档案馆等公共文化场所；
> （二）党政机关、事业单位驻地；
> （三）幼儿园、学校、医疗机构、敬老院、儿童福利院；
> （四）商品交易市场，住宅小区；
> （五）城市机动车道、非机动车道、人行道以及城市快速路沿线；
> （六）车站、码头等交通枢纽以及铁路线路安全保护区内；
> （七）城市绿地、河道，饮用水水源保护区；
> （八）易燃易爆物品生产、储存单位和销售场所，输气（油）设施，架空电力线和通讯线路、有线广播线下方以及输变电设施安全保护区内；
> （九）法律、法规规定的禁止燃放烟花爆竹的其他地点。
> 前款规定禁止燃放烟花爆竹的地点，由公安机关设置明显的警示标志。

[第 8 条 · 禁放场所及公示责任 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放场所及公示责任。所列场所及其他依法禁放地点由公安机关设置醒目警示标志 -/
inductive Venue where
  | publicCulture | publicAgency | educationMedicalCare | marketOrHousing
  | roadOrWalkway | transportOrRailProtection | greenSpaceRiverOrSource
  | regulatedHazardOrUtilitySite | otherwise

def venueRestricted (venue : Venue) (otherLawProhibits : Bool) : Bool :=
  match venue with
  | .otherwise => otherLawProhibits
  | _ => true

def policeSignsDutyMet (venue : Venue) (otherLawProhibits visibleSign : Bool) : Bool :=
  !venueRestricted venue otherLawProhibits || visibleSign

theorem publicCultureSiteRequiresSign (otherLawProhibits visibleSign : Bool) :
    policeSignsDutyMet .publicCulture otherLawProhibits visibleSign = visibleSign := rfl

example : policeSignsDutyMet .marketOrHousing false false = false := by decide
example : policeSignsDutyMet .otherwise false false = true := by decide
```

</details>

> 第九条　禁止在下列时段内燃放烟花爆竹：
> （一）中考、高考期间；
> （二）市人民政府发布的重污染天气预警期间；
> （三）市、区人民政府发布的重大活动保障期间。

[第 9 条 · 禁放时段 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放时段。中高考、依法发布的市级重污染预警和市区政府重大活动保障期间分别触发禁放 -/
def periodProhibited (entranceExam cityPollutionAlert cityOrDistrictEventProtection : Bool) : Bool :=
  entranceExam || cityPollutionAlert || cityOrDistrictEventProtection

theorem examPeriodProhibits (alert event : Bool) :
    periodProhibited true alert event = true := rfl

example : periodProhibited false true false = true := by decide
example : periodProhibited false false false = false := by decide
```

</details>

> 第十条　在禁止燃放烟花爆竹的区域、地点和时段外，每日六时至二十二时可以燃放烟花爆竹，其他时间不得燃放。农历腊月二十三至正月十八燃放烟花爆竹不受上述时间的限制。

[第 10 条 · 区域地点时段前置条件 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域地点时段前置条件。日常钟点限制及节期例外均以区域、地点及其他禁放时段条件为前提 -/
def timeRuleAllows (prohibitedArea prohibitedVenue prohibitedPeriod regularHours festival : Bool) : Bool :=
  !(prohibitedArea || prohibitedVenue || prohibitedPeriod) && (regularHours || festival)

theorem festivalDoesNotOverrideAreaRestriction (venue period hours : Bool) :
    timeRuleAllows true venue period hours true = false := rfl

example : timeRuleAllows false false false false true = true := by decide
example : timeRuleAllows false false false false false = false := by decide
```

</details>

> 第十二条　在禁止燃放烟花爆竹的区域内，禁止任何单位和个人销售烟花爆竹。
> 在禁止燃放烟花爆竹的区域内，本条例施行前已经核发、尚在有效期内的《烟花爆竹经营（批发）许可证》《烟花爆竹经营（零售）许可证》，由原发证部门依法撤回并给予补偿。

[第 12 条 · 销售限制和许可证补偿 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售限制和许可证补偿。禁放区域内禁止销售，原发证部门应依法撤回施行前核发且尚有效的经营许可证并补偿 -/
inductive SalesPermit where
  | wholesale | retail | other

def salesProhibited (restrictedArea : Bool) : Prop := restrictedArea = true

def withdrawalAndCompensationDue (area preEffective stillValid : Bool) (license : SalesPermit) : Bool :=
  area && preEffective && stillValid &&
    (match license with | .other => false | _ => true)

theorem expiredLicenseExcluded (area pre : Bool) (license : SalesPermit) :
    withdrawalAndCompensationDue area pre false license = false := by
  simp [withdrawalAndCompensationDue]

example : withdrawalAndCompensationDue true true true .retail = true := by decide
example : withdrawalAndCompensationDue true false true .wholesale = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹区域内的宾馆、酒店经营者应当承担下列烟花爆竹燃放管理责任：
> （一）在醒目位置明示禁止燃放烟花爆竹。
> （二）事先向消费者告知禁止燃放烟花爆竹的有关规定。
> （三）对在其市容环境卫生责任区内燃放烟花爆竹的行为予以劝阻；对不听劝阻的，及时向公安机关报告。

[第 14 条 · 第十四条第一、二项经营者的告示和事先告知义务 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条第一、二项经营者的告示和事先告知义务。位于禁放区域内的宾馆和酒店经营者须在醒目位置明示禁放，并事先向消费者告知有关规定 -/
def lodgingNoticeRequirementsMet (coveredLodging : Bool)
    (prominentSign advanceNotice : Bool) : Prop :=
  coveredLodging = true → prominentSign = true ∧ advanceNotice = true

theorem coveredLodgingNeedsBothNotices (sign notice : Bool) :
    lodgingNoticeRequirementsMet true sign notice ↔
      sign = true ∧ notice = true := by
  simp [lodgingNoticeRequirementsMet]

example : lodgingNoticeRequirementsMet true true true := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true true false := by
  simp [lodgingNoticeRequirementsMet]
example : ¬ lodgingNoticeRequirementsMet true false true := by
  simp [lodgingNoticeRequirementsMet]
```

</details>

> 第十五条　从事婚庆、生日、庆典等礼仪服务的经营者在禁止燃放烟花爆竹的区域内提供服务的，应当告知服务对象禁止燃放烟花爆竹的有关规定，并不得为服务对象提供购买、燃放烟花爆竹的相关服务。

[第 15 条 · 礼仪经营者义务 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 礼仪经营者义务。禁放区内提供礼仪服务时应告知相关规定，并不得提供购买或燃放相关服务 -/
def etiquetteServiceCompliant (inRestrictedArea isEtiquetteService notified purchaseService
    dischargeService : Bool) : Bool :=
  !(inRestrictedArea && isEtiquetteService) || (notified && !purchaseService && !dischargeService)

theorem noticeDoesNotExcusePurchaseService (dischargeService : Bool) :
    etiquetteServiceCompliant true true true true dischargeService = false := rfl

example : etiquetteServiceCompliant true true true false false = true := by decide
example : etiquetteServiceCompliant true true false false false = false := by decide
```

</details>

> 第十六条　任何单位和个人发现违反本条例规定销售、燃放烟花爆竹，有权进行劝阻，或者向公安机关、应急管理等部门举报。
> 公安机关、应急管理等部门接到举报后，应当及时查处，查证属实的，可以给予举报人奖励。

[第 16 条 · 第十六条第二款受理机关查处及举报奖励 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第二款受理机关查处及举报奖励。有关部门接到举报后应及时查处，查证属实的可以给予奖励 -/
def reportResponse (received verified : Bool) : Bool × Bool :=
  (received, received && verified)

theorem receivedReportsRequireTimelyHandling (verified : Bool) :
    (reportResponse true verified).1 = true := by
  rfl

example : reportResponse true true = (true, true) := by decide
example : reportResponse true false = (true, false) := by decide
example : reportResponse false false = (false, false) := by decide
```

</details>

> 第二十条　负有烟花爆竹燃放管理职责的部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊的，依法给予处分。

[第 20 条 · 管理责任 · 查看 Lean 形式化](泰州市市区烟花爆竹燃放管理条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理责任。有管理职责的部门和工作人员违规且有失职、滥权、徇私舞弊之一时依法处分 -/
def disciplinaryGround (managementDuty violatesRule negligence abuse favoritism : Bool) : Bool :=
  managementDuty && violatesRule && (negligence || abuse || favoritism)

theorem managementDutyRequired (violation negligence abuse favoritism : Bool) :
    disciplinaryGround false violation negligence abuse favoritism = false := rfl

example : disciplinaryGround true true false false true = true := by decide
example : disciplinaryGround true true false false false = false := by decide
```

</details>

### [泰州市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79)

索引公布日 2016-10-11。

> 第十四条　房屋所有权人、使用人对非住宅房屋装饰装修，实施本条例第十二条第一款所列行为的，应当在装饰装修工程开工前，依照本条例第十二条第二款规定办理相关手续后，向房屋所在地县级市（区）住房和城乡建设部门办理房屋安全备案登记。

[第 14 条 · 房屋所有权人、使用人的非住宅房屋装饰装修 · 查看 Lean 形式化](泰州市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋所有权人、使用人的非住宅房屋装饰装修。进行第十二条第一款所列行为的，须在工程开工前，按该条第二款办妥相关手续后办理房屋安全备案登记。 -/
def renovationFilingComplies (nonResidential listedWork proceduresBeforeFiling filingBeforeWork : Bool) :
    Bool :=
  !(nonResidential && listedWork) || (proceduresBeforeFiling && filingBeforeWork)

theorem nonResidentialFilingSequence (proceduresBeforeFiling filingBeforeWork : Bool)
    (h : renovationFilingComplies true true proceduresBeforeFiling filingBeforeWork = true) :
    proceduresBeforeFiling = true ∧ filingBeforeWork = true := by
  cases proceduresBeforeFiling <;> cases filingBeforeWork <;> simp_all [renovationFilingComplies]

example : renovationFilingComplies true true true true = true := rfl
example : renovationFilingComplies true true true false = false := rfl
```

</details>

> 第二十七条　房屋安全责任人拒绝或者怠于治理危险房屋，危及公共安全的，房屋所在地县级市（区）人民政府应当组织相关部门采取必要的应急排险措施，相关费用由房屋安全责任人承担。
> 特殊困难家庭无力治理危险房屋的，经申请后，市、县级市（区）人民政府可以对危险房屋进行置换，或者纳入公共租赁住房保障范围。

[第 27 条 · 特殊困难家庭无力治理危险房屋 · 查看 Lean 形式化](泰州市房屋安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊困难家庭无力治理危险房屋。特殊困难家庭无力治理危险房屋并提出申请的，市、县级市（区）人民政府可以置换危险房屋，或者将其纳入公共租赁住房保障范围。 -/
def housingAssistanceMayBeConsidered (specialHardship unableToRemedy applied : Bool) : Bool :=
  specialHardship && unableToRemedy && applied

theorem housingAssistanceRequiresApplication (specialHardship unableToRemedy applied : Bool)
    (h : housingAssistanceMayBeConsidered specialHardship unableToRemedy applied = true) :
    applied = true := by
  cases specialHardship <;> cases unableToRemedy <;> cases applied <;>
    simp_all [housingAssistanceMayBeConsidered]

example : housingAssistanceMayBeConsidered true true true = true := rfl
example : housingAssistanceMayBeConsidered true true false = false := rfl
```

</details>

### [泰州市托育服务条例](https://tzrd.taizhou.gov.cn/dflf/dfxfgtl/art/2024/art_69c5b2908f2c4c7d890fb881eea8c0c8.html)

2024年10月29日通过，2024年11月28日江苏省人大常委会批准。

> 第二十二条　托育机构收费应当区分不同托育机构的性质、服务类型，实行政府指导价和市场调节价。
> 公办托育机构的基本服务费实行政府指导价管理。社会力量举办的普惠托育机构的基本服务费，按照国家有关规定，由托育机构与政府以合同约定的方式合理确定具体收费标准，或者实行政府指导价管理。营利性民办托育机构收费实行市场调节价，由托育机构自主决定。
> 托育机构预先收取费用的，应当在托育服务合同中约定；按照小时收取费用的，不得一次性收取超过六十个小时的费用；按照周期收取费用的，不得一次性收取时间跨度超过三个月的费用。幼儿园开设托班提供托育服务的，可以按照学期收取费用。
> 市场监督管理部门应当加强对托育服务收费的监督和管理。

[第 22 条 · 第三款 · 查看 Lean 形式化](泰州市托育服务条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Basis where
  | hourly (hours : Nat)
  | periodic (months : Nat)
  | term

def withinLimit (kindergarten : Bool) : Basis → Prop
  | .hourly hours => hours ≤ 60
  | .periodic months => months ≤ 3
  | .term => kindergarten = true

def meets (agreed kindergarten : Bool) (basis : Basis) : Prop :=
  agreed = true ∧ withinLimit kindergarten basis

theorem payment_iff (agreed kindergarten : Bool) (h m : Nat) :
    (60 < h → ¬ meets agreed kindergarten (.hourly h)) ∧
    (3 < m → ¬ meets agreed kindergarten (.periodic m)) ∧
    (meets agreed kindergarten .term ↔ agreed = true ∧ kindergarten = true) := by
  simp [meets, withinLimit]
  omega

example : meets true false (.hourly 60) ∧ meets true false (.periodic 3) := by
  simp [meets, withinLimit]
example : ¬ meets true false .term ∧ ¬ meets false true .term ∧ meets true true .term := by
  simp [meets, withinLimit]
```

</details>

### [泰州市文明行为条例](https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第四十五条　国家机关、人民团体、企业事业单位、社会组织对其工作场所、营业场所或者服务区域内的不文明行为，应当予以劝阻；属于违法行为的，应当及时制止，向有关主管部门报告，并协助取证。

[第 45 条 · 单位场所或者服务区域内的不文明行为 · 查看 Lean 形式化](泰州市文明行为条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位场所或者服务区域内的不文明行为。有关单位应劝阻区域内的不文明行为。属于违法行为的，还应及时制止、报告并协助取证。 -/
def discourage (inArea uncivil : Bool) : Bool :=
  inArea && uncivil

def stopReportAndAssist (inArea uncivil unlawful : Bool) : Bool :=
  discourage inArea uncivil && unlawful

theorem unlawful_conduct_triggers_further_duties (inArea uncivil unlawful : Bool) :
    stopReportAndAssist inArea uncivil unlawful = true ↔
      inArea = true ∧ uncivil = true ∧ unlawful = true := by
  cases inArea <;> cases uncivil <;> cases unlawful <;> decide

example : stopReportAndAssist true true true = true := by decide
example : discourage true true = true ∧ stopReportAndAssist true true false = false := by decide
```

</details>

> 第五十条　违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为规范与倡导工作相关的社会服务的，有关主管部门可以按照规定安排其参加相应的社会服务；违法行为人参加并完成相应社会服务的，有关主管部门可以从轻、减轻或者免予处罚。

[第 50 条 · 罚款处罚与自愿参加相关社会服务 · 查看 Lean 形式化](泰州市文明行为条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款处罚与自愿参加相关社会服务。应受罚款处罚的违法行为人自愿参加相关社会服务时，主管部门可以依规安排。参加并完成相应服务后，可以从轻、减轻或者免予处罚。 -/
def mayArrangeService (subjectToFine volunteers : Bool) : Bool :=
  subjectToFine && volunteers

def mayGrantRelief (subjectToFine volunteers participated completed : Bool) : Bool :=
  mayArrangeService subjectToFine volunteers && participated && completed

theorem penalty_relief_requires_completed_service
    (subjectToFine volunteers participated : Bool) :
    mayGrantRelief subjectToFine volunteers participated false = false := by
  cases subjectToFine <;> cases volunteers <;> cases participated <;> decide

example : mayGrantRelief true true true true = true := by decide
example : mayGrantRelief true true true false = false := by decide
```

</details>

### [泰州市标准化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8)

索引公布日 2020-01-19，施行日 2020-05-01。

> 第七条　为满足本市自然条件、风俗习惯等特殊技术要求，经省标准化行政主管部门批准，市标准化行政主管部门可以制定泰州市地方标准（以下简称市地方标准）。
> 市地方标准为推荐性标准。

[第 7 条 · 泰州市标准化行政主管部门制定市地方标准的许可条件 · 查看 Lean 形式化](泰州市标准化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 泰州市标准化行政主管部门制定市地方标准的许可条件。将服务于本市特殊技术要求与省标准化行政主管部门批准分别抽象为布尔值，二者均具备时可以制定市地方标准。 -/
def mayFormulateCityStandard (meetsLocalTechnicalPurpose provincialApproval : Bool) : Bool :=
  meetsLocalTechnicalPurpose && provincialApproval

theorem cityStandardNeedsProvincialApproval (meetsLocalTechnicalPurpose : Bool) :
    mayFormulateCityStandard meetsLocalTechnicalPurpose false = false := by
  cases meetsLocalTechnicalPurpose <;> decide

example : mayFormulateCityStandard true true = true := by decide
example : mayFormulateCityStandard true false = false := by decide
example : mayFormulateCityStandard false true = false := by decide
```

</details>

> 第二十条　取得良好经济社会效益的市地方标准、企业标准、团体标准，可以由标准化行政主管部门和有关行政主管部门推荐申请转化为江苏省地方标准、行业标准或者国家标准。

[第 20 条 · 具备良好经济社会效益的标准申请转化的推荐范围 · 查看 Lean 形式化](泰州市标准化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具备良好经济社会效益的标准申请转化的推荐范围。将标准类别和目标类别分别建模。标准化行政主管部门和有关行政主管部门可以推荐取得良好经济社会效益的市地方标准、企业标准或团体标准申请转化为江苏省地方标准、行业标准或国家标准。模型判定推荐对象与目标范围，不判定转化结果。 -/
inductive ConversionStandardOrigin where
  | cityLocal | enterprise | group | other

inductive ConversionStandardTarget where
  | jiangsuLocal | industry | national | other

def eligibleForConversionRecommendation (origin : ConversionStandardOrigin)
    (target : ConversionStandardTarget) (goodBenefits : Bool) : Bool :=
  match origin, target with
  | .other, _ | _, .other => false
  | _, _ => goodBenefits

theorem conversionRecommendationRequiresBenefits (origin : ConversionStandardOrigin)
    (target : ConversionStandardTarget) :
    eligibleForConversionRecommendation origin target false = false := by
  cases origin <;> cases target <;> decide

example : eligibleForConversionRecommendation .enterprise .industry true = true := by decide
example : eligibleForConversionRecommendation .group .national false = false := by decide
example : eligibleForConversionRecommendation .cityLocal .other true = false := by decide
```

</details>

### [泰州市水环境保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39)

索引公布日 2016-08-11。

> 第十一条　市、县级市（区）人民政府应当在饮（备）用水水源保护区和准保护区的边界，设立符合国家有关标准的明确的地理界标和明显的警示标志。
> 市、县级市（区）人民政府应当在饮（备）用水水源一级保护区设置隔离设施，实行封闭式管理。
> 禁止任何单位和个人擅自改变、破坏饮（备）用水水源保护区和准保护区的地理界标、警示标志以及隔离设施。

[第 11 条 · 饮（备）用水水源保护标志及一级保护区管理 · 查看 Lean 形式化](泰州市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮（备）用水水源保护标志及一级保护区管理。市、县级市（区）人民政府须在保护区和准保护区边界设立符合相应要求的界标和警示标志，并在一级保护区设置隔离设施、实行封闭式管理。 -/
def Article11GovernmentProtectionDutiesMet
    (boundaryMarkersCompliant warningSignsCompliant levelOneProtectionZone
      isolationFacilitiesInstalled closedManagementImplemented : Bool) : Bool :=
  boundaryMarkersCompliant && warningSignsCompliant &&
    (!levelOneProtectionZone || (isolationFacilitiesInstalled && closedManagementImplemented))

theorem levelOneSourceProtectionAlsoRequiresClosedManagement (isolationFacilitiesInstalled : Bool) :
    Article11GovernmentProtectionDutiesMet true true true isolationFacilitiesInstalled false =
      false := by
  cases isolationFacilitiesInstalled <;> rfl

example : Article11GovernmentProtectionDutiesMet true true true true true = true := by rfl
example : Article11GovernmentProtectionDutiesMet true true true true false = false := by rfl
example : Article11GovernmentProtectionDutiesMet false true false false false = false := by rfl
```

</details>

> 第三十七条　企业事业单位和其他生产经营者有下列违法行为之一，受到罚款处罚，并被责令改正后，仍拒不改正的，依法作出处罚决定的行政机关应当自责令改正之日的次日起，按照原处罚数额按日连续处罚：
> （一）超过国家或者地方标准排放水污染物；
> （二）超过重点水污染物排放总量控制指标排放水污染物；
> （三）以逃避监管方式排放水污染物。

[第 37 条 · 水环境违法行为的按日连续处罚 · 查看 Lean 形式化](泰州市水环境保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水环境违法行为的按日连续处罚。出现所列任一违法排放行为，受到罚款处罚并被责令改正后仍拒不改正的，由原处罚机关自责令改正次日起按原处罚数额按日连续处罚。 -/
def Article37DailyPenalty
    (excessDischarge excessTotalDischarge evasiveDischarge fined orderedToCorrect
      stillRefusesCorrection : Bool)
    (correctionOrderDay originalFine : Nat) : Option (Nat × Nat) :=
  if (excessDischarge || excessTotalDischarge || evasiveDischarge) && fined &&
      orderedToCorrect && stillRefusesCorrection then
    some (correctionOrderDay + 1, originalFine)
  else
    none

theorem dailyWaterPollutionPenaltyStartsDayAfterOrder
    (excessTotalDischarge evasiveDischarge : Bool) (correctionOrderDay originalFine : Nat) :
    Article37DailyPenalty true excessTotalDischarge evasiveDischarge true true true
      correctionOrderDay originalFine = some (correctionOrderDay + 1, originalFine) := by
  rfl

example : Article37DailyPenalty false false true true true true 7 600 = some (8, 600) := by rfl
example : Article37DailyPenalty true false false true true false 7 600 = none := by rfl
example : Article37DailyPenalty false true false true false true 7 600 = none := by rfl
```

</details>

### [泰州市河长制工作条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26)

索引公布日 2021-10-11，施行日 2022-01-01。

> 第十五条　村（居）级河长负责落实上级总河长、河长决策和交办事项，开展河湖保护宣传教育和责任河湖巡查，劝阻、制止涉河湖违法行为。
> 市、县级市（区）、乡镇人民政府和街道办事处应当为村（居）级河长履行职责，开展河湖治理管护工作提供经费、技术等支持。

[第 15 条 · 村居级河长职责及履职支持 · 查看 Lean 形式化](泰州市河长制工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居级河长职责及履职支持。村居级河长开展宣传教育、巡查等工作，有关政府和街道办事处须提供经费和技术等支持。 -/
inductive VillageChiefSupportBody where
  | municipality | county | township | subdistrictOffice | other

def villageChiefSupportRequirementsMet (body : VillageChiefSupportBody)
    (funding technicalSupport : Bool) : Bool :=
  match body with
  | .municipality | .county | .township | .subdistrictOffice => funding && technicalSupport
  | .other => false

theorem fundingAloneInsufficient (body : VillageChiefSupportBody) :
    villageChiefSupportRequirementsMet body true false = false := by
  cases body <;> rfl

example : villageChiefSupportRequirementsMet .subdistrictOffice true true = true := rfl
example : villageChiefSupportRequirementsMet .township true false = false := rfl
```

</details>

> 第十九条　总河长、河长应当落实河湖巡查机制。
> 各级总河长对管辖区域内河湖开展巡查，每年不少于一次。
> 各级河长应当按照下列规定对责任河湖开展巡查：
> （一）市、县级市（区）级河长巡查责任河湖每季度不少于一次；
> （二）乡镇（街道）级河长巡查责任河湖每月不少于一次；
> （三）村（居）级河长巡查责任河湖每周不少于一次。
> 对作为饮用水源地、应急水源地、备用水源地的河湖或者巡查发现治理管护问题较多的河湖，河长应当增加巡查次数。

[第 19 条 · 责任河湖加密巡查 · 查看 Lean 形式化](泰州市河长制工作条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任河湖加密巡查。饮用、应急、备用水源地或治理管护问题较多的责任河湖应增加巡查次数。 -/
def requiresAdditionalPatrol (drinking emergency reserve manyIssues : Bool) : Bool :=
  drinking || emergency || reserve || manyIssues

def patrolFrequencyMet (baseline visits : Nat)
    (drinking emergency reserve manyIssues : Bool) : Prop :=
  baseline ≤ visits ∧
    (requiresAdditionalPatrol drinking emergency reserve manyIssues = true → baseline < visits)

theorem specialPatrolExceedsBaseline (baseline visits : Nat)
    (drinking emergency reserve manyIssues : Bool)
    (met : patrolFrequencyMet baseline visits drinking emergency reserve manyIssues)
    (extra : requiresAdditionalPatrol drinking emergency reserve manyIssues = true) :
    baseline < visits :=
  met.2 extra

example : patrolFrequencyMet 1 2 false true false false := by
  unfold patrolFrequencyMet requiresAdditionalPatrol
  decide

example : ¬ patrolFrequencyMet 1 1 false false true false := by
  unfold patrolFrequencyMet requiresAdditionalPatrol
  decide
```

</details>

### [泰州市消防条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f)

索引公布日 2023-04-10，施行日 2023-05-01。

> 第十八条　对城中村、老旧小区等区域进行更新、改造，应当同步规划、建设公共消防设施。暂未列入改造且公共消防设施不能满足消防安全需要的区域，市、县级市（区）人民政府应当采取下列消防安全措施，改善消防安全条件，提高火灾预防和扑救能力：
> （一）开辟消防车通道并保持畅通；
> （二）设置消防水源，配备轻便型消防车辆，配置消防水枪、水带和灭火器等消防设施、器材；
> （三）更新、改造老旧电气线路、燃气管道，并安装相关安全保护装置；
> （四）其他改善消防安全条件的措施。

[第 18 条 · 第二句政府改善职责 · 查看 Lean 形式化](泰州市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句政府改善职责。对于条文所指暂未列入改造且公共消防设施不足的区域，市、县级市（区）人民政府应当采取改善消防安全条件的措施 -/
def requiresGovernmentFireSafetyImprovements
    (listedGovernment listedArea includedInRenewal facilitiesInsufficient : Bool) : Bool :=
  listedGovernment && listedArea && !includedInRenewal && facilitiesInsufficient

theorem governmentImprovementRequiresBothAreaConditions
    (includedInRenewal facilitiesInsufficient : Bool) :
    requiresGovernmentFireSafetyImprovements true true includedInRenewal facilitiesInsufficient
      = true ↔ includedInRenewal = false ∧ facilitiesInsufficient = true := by
  cases includedInRenewal <;> cases facilitiesInsufficient <;> decide

example : requiresGovernmentFireSafetyImprovements true true false true = true := by decide
example : requiresGovernmentFireSafetyImprovements true true true true = false := by decide
```

</details>

> 第二十七条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的有关人员兼职承担专业处置工作，设置辅助应急救援指挥决策的专用资料箱，根据需要配备专用灭火器材、储备专用灭火药剂并保持完好有效；发生事故时，应当立即启动应急救援预案，调派专业处置人员及时采取措施，防止引发爆炸、中毒、环境污染等其他事故，并为消防救援提供技术支持，协助做好堵漏、关阀、输转等应急处置工作。

[第 27 条 · 重点单位人员指定职责 · 查看 Lean 形式化](泰州市消防条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点单位人员指定职责。生产、经营、储存相关危险品的重点单位应指定具备所要求资格的兼职处置人员 -/
def designationRequired (keyUnit produces trades stores : Bool) : Bool :=
  keyUnit && (produces || trades || stores)

def designationDutyMet (keyUnit produces trades stores designatedQualifiedPerson : Bool) : Bool :=
  !designationRequired keyUnit produces trades stores || designatedQualifiedPerson

theorem keyStorageUnitMustDesignate :
    designationRequired true false false true = true := by decide

example : designationDutyMet true false false true false = false := by decide
example : designationDutyMet true false false true true = true := by decide
```

</details>

> 第二十八条　大型商业综合体和生产、经营、储存易燃易爆危险品场所的集中区域组建的消防安全区域联防互助组织，应当建立完善区域联防制度和通讯联络、应急响应机制，共同开展消防安全检查、火灾隐患整改等活动，及时处置初起火灾。

[第 28 条 · 联防组织机制及协作职责 · 查看 Lean 形式化](泰州市消防条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联防组织机制及协作职责。适用的联防互助组织应建立联防制度、联络及应急响应机制，并共同开展检查及整改 -/
def mutualAidGovernanceMet (regionalRules communication response jointInspections jointRemediation :
    Bool) : Bool :=
  regionalRules && communication && response && jointInspections && jointRemediation

theorem communicationMechanismRequired (rules response inspections remediation : Bool) :
    mutualAidGovernanceMet rules false response inspections remediation = false := by
  simp [mutualAidGovernanceMet]

example : mutualAidGovernanceMet true true true true true = true := by decide
example : mutualAidGovernanceMet true true true true false = false := by decide
```

</details>

> 第三十八条　开发区、工业园区、风景名胜区等各类园区的管理机构依照本级人民政府赋予的职责，做好管理区域内的消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。

[第 38 条 · 园区管理机构依法履行消防监督管理职责的授权分支 · 查看 Lean 形式化](泰州市消防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园区管理机构依法履行消防监督管理职责的授权分支。各类园区管理机构依照本级政府赋予的职责开展辖区消防工作，条文另规定按照授权依法履行消防监督管理职责 -/
def satisfiesAuthorizedParkSupervisionBranch
    (parkManagementBody authorized actsLawfully : Bool) : Bool :=
  parkManagementBody && authorized && actsLawfully

theorem parkSupervisionRequiresAuthorizationAndLegality (authorized actsLawfully : Bool) :
    satisfiesAuthorizedParkSupervisionBranch true authorized actsLawfully = true ↔
      authorized = true ∧ actsLawfully = true := by
  cases authorized <;> cases actsLawfully <;> decide

example : satisfiesAuthorizedParkSupervisionBranch true true true = true := by decide
example : satisfiesAuthorizedParkSupervisionBranch true false true = false := by decide
```

</details>

### [泰州市献血条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932)

索引公布日 2021-12-10，施行日 2022-03-01。

> 第二条　本市行政区域内的献血、采血、供血、临床用血及其监督管理活动，适用本条例。

[第 2 条 · 地域及事项范围 · 查看 Lean 形式化](泰州市献血条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项范围。限市域内五类活动 -/
inductive BloodActivity where
  | donation | collection | supply | clinicalUse | supervision | other

def appliesToActivity (inCity : Bool) (activity : BloodActivity) : Bool :=
  inCity && match activity with
  | .other => false
  | _ => true

theorem outsideCityExcluded (activity : BloodActivity) :
    appliesToActivity false activity = false := rfl

example : appliesToActivity true .supervision = true := by decide
example : appliesToActivity true .other = false := by decide
```

</details>

> 第六条　市、县级市（区）人民政府应当根据本行政区域医疗水平、临床用血需求、人口数量和结构等情况，制定和下达年度献血计划，动员和组织公民献血，并加强监督考核，对年度献血计划完成情况进行通报。
> 国家机关、企业事业单位、社会团体、高等学校、村民委员会、居民委员会应当按照年度献血计划，动员和组织本单位、本居住区的适龄公民参加献血，保证年度献血计划的完成。

[第 6 条 · 年度献血计划行政职责 · 查看 Lean 形式化](泰州市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度献血计划行政职责。市、县级市（区）人民政府应制定并下达年度计划，动员组织公民献血，加强监督考核并通报计划完成情况。 -/
def annualPlanDutiesFulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment completionReported : Bool) : Bool :=
  formulated && issued && mobilizedAndOrganized && oversightAndAssessment && completionReported

theorem missingCompletionReportLeavesDutiesUnfulfilled
    (formulated issued mobilizedAndOrganized oversightAndAssessment : Bool) :
    annualPlanDutiesFulfilled formulated issued mobilizedAndOrganized oversightAndAssessment false = false := by
  simp [annualPlanDutiesFulfilled]

example : annualPlanDutiesFulfilled true true true true true = true := by decide
example : annualPlanDutiesFulfilled true false true true true = false := by decide
```

</details>

> 第十二条　血站应当开展献血宣传工作，通过设立开放日等活动，普及血液采集、储存、分离、检验和供应等知识，引导社会公众积极参加无偿献血。

[第 12 条 · 血站宣传义务 · 查看 Lean 形式化](泰州市献血条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 血站宣传义务。宣传包含知识普及和引导自愿献血，开放日仅为活动示例 -/
def outreachDutyMet (providesEducation encouragesUnpaidDonation : Bool) : Bool :=
  providesEducation && encouragesUnpaidDonation

theorem educationAloneInsufficient : outreachDutyMet true false = false := by decide

example : outreachDutyMet true true = true := by decide
example : outreachDutyMet false true = false := by decide
```

</details>

> 第十六条　血站应当向社会公开采血点服务时间、地址、联系方式、投诉举报受理方式及其程序，每月公布采血量、供血量、免交临床用血费用数额等信息。
> 对组织献血人数较多的单位，血站可以提供预约上门采血服务。

[第 16 条 · 公开义务 · 查看 Lean 形式化](泰州市献血条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开义务。公开采血点时间、地址、联系方式及投诉举报受理方式和程序，并每月发布采血量、供血量及免交费用数额等信息 -/
def stationDisclosureMet (hours address contact complaintChannel complaintProcedure
    collectionVolume supplyVolume waivedFees : Bool) : Bool :=
  hours && address && contact && complaintChannel && complaintProcedure &&
    collectionVolume && supplyVolume && waivedFees

theorem complaintProcedureRequired (h a c k x y z : Bool) :
    stationDisclosureMet h a c k false x y z = false := by
  simp [stationDisclosureMet]

example : stationDisclosureMet true true true true true true true true = true := by decide
example : stationDisclosureMet true true true true true true true false = false := by decide
```

</details>

> 第二十九条　公民在采血点献血可以享受免费停车服务。
> 鼓励商场、影院、餐饮等社会单位为无偿献血者、造血干细胞捐献者提供优惠或者优待服务。

[第 29 条 · 献血免费停车及社会优待 · 查看 Lean 形式化](泰州市献血条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 献血免费停车及社会优待。公民在采血点献血可以享受免费停车。鼓励社会单位为无偿献血者或造血干细胞捐献者提供优惠、优待。 -/
def qualifiesForFreeParking (citizen donatedAtSite : Bool) : Bool :=
  citizen && donatedAtSite

def encouragedToOfferPreferentialService
    (socialEntity voluntaryBloodDonor stemCellDonor : Bool) : Bool :=
  socialEntity && (voluntaryBloodDonor || stemCellDonor)

theorem citizenDonatingAtSiteQualifiesForFreeParking :
    qualifiesForFreeParking true true = true := by decide

example : qualifiesForFreeParking true false = false := by decide
example : encouragedToOfferPreferentialService true false true = true := by decide
example : encouragedToOfferPreferentialService true false false = false := by decide
```

</details>

> 第三十二条　违反本条例第十八条第二款规定，擅自阻止流动采血车停靠，干扰和妨碍流动采血车正常工作，构成违反治安管理行为的，由公安机关依法予以处罚。

[第 32 条 · 违法责任 · 查看 Lean 形式化](泰州市献血条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法责任。擅自阻止停靠并干扰妨碍正常工作且构成治安管理违法时，由公安机关依法处罚 -/
def policePenaltyTriggered (unauthorizedObstruction interferesWithWork publicOrderOffense : Bool) : Bool :=
  unauthorizedObstruction && interferesWithWork && publicOrderOffense

theorem publicOrderOffenseRequired (a b : Bool) :
    policePenaltyTriggered a b false = false := by simp [policePenaltyTriggered]

example : policePenaltyTriggered true true true = true := by decide
example : policePenaltyTriggered true false true = false := by decide
```

</details>

> 第三十四条　外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民在本市无偿献血以及捐献造血干细胞的，享受同等待遇。

[第 34 条 · 同等待遇 · 查看 Lean 形式化](泰州市献血条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同等待遇。列举身份人员在本市无偿捐献时享受同等待遇 -/
inductive ListedDonor where
  | foreignCitizen | overseasChinese | hongKong | macao | taiwan | other

inductive DonationKind where
  | unpaidBlood | stemCells | other

def receivesEqualTreatment (inCity : Bool) (person : ListedDonor) (donation : DonationKind) : Bool :=
  inCity && (match person with | .other => false | _ => true) &&
    (match donation with | .other => false | _ => true)

theorem localDonationRequired (person : ListedDonor) (donation : DonationKind) :
    receivesEqualTreatment false person donation = false := rfl

example : receivesEqualTreatment true .taiwan .unpaidBlood = true := by decide
example : receivesEqualTreatment true .foreignCitizen .other = false := by decide
```

</details>

### [泰州市电力保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0)

索引公布日 2025-10-10，施行日 2025-10-10。

> 第二十二条　对征收的房屋拆除前，房屋征收部门应当事先书面告知供电企业，由供电企业负责拆除用电计量装置等电力设施。

[第 22 条 · 征收房屋拆除前的书面告知 · 查看 Lean 形式化](泰州市电力保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收房屋拆除前的书面告知。在征收房屋拆除场景中，房屋征收部门须在拆除前以书面形式告知供电企业。 -/
def satisfiesPreDemolitionNotice
    (written deliveredToPowerSupplier deliveredBeforeDemolition : Bool) : Bool :=
  written && deliveredToPowerSupplier && deliveredBeforeDemolition

theorem oralNoticeBeforeDemolitionIsInsufficient :
    satisfiesPreDemolitionNotice false true true = false := rfl

example : satisfiesPreDemolitionNotice true true true = true := rfl
example : satisfiesPreDemolitionNotice true true false = false := rfl
example : satisfiesPreDemolitionNotice true false true = false := rfl
```

</details>

> 第三十九条　本条例规定由电力行政管理部门实施的行政处罚，电力行政管理部门可以依法书面委托符合法定条件的组织实施。

[第 39 条 · 电力行政管理部门书面委托实施行政处罚 · 查看 Lean 形式化](泰州市电力保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力行政管理部门书面委托实施行政处罚。本条例规定由电力行政管理部门实施的处罚，该部门可依法书面委托符合法定条件的组织实施。 -/
def mayDelegatePowerAdministrativePenalty
    (assignedByOrdinance lawful written recipientEligible : Bool) : Bool :=
  assignedByOrdinance && lawful && written && recipientEligible

theorem eligibleOrganizationStillRequiresWrittenDelegation :
    mayDelegatePowerAdministrativePenalty true true false true = false := rfl

example : mayDelegatePowerAdministrativePenalty true true true true = true := rfl
example : mayDelegatePowerAdministrativePenalty true true true false = false := rfl
example : mayDelegatePowerAdministrativePenalty false true true true = false := rfl
```

</details>

### [泰州市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c)

索引公布日 2024-08-07，施行日 2024-10-01。

> 第十三条　电梯安装、改造或者重大修理竣工并经监督检验合格后，施工单位将钥匙、相关技术资料和文件等移交给电梯所有权人或者使用单位的，即为交付使用。
> 施工单位应当在交付使用前采取措施，防止电梯被擅自使用。

[第 13 条 · 电梯交付使用 · 查看 Lean 形式化](泰州市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯交付使用。安装、改造或者重大修理竣工并经监督检验合格后，施工单位向所有权人或者使用单位移交钥匙和相关技术资料、文件等 -/
def deliveredForUse
    (workCompleted supervisionPassed builderHandedOverKeys builderHandedOverDocuments
      recipientIsOwner recipientIsUserUnit : Bool) : Bool :=
  workCompleted && supervisionPassed && builderHandedOverKeys && builderHandedOverDocuments &&
    (recipientIsOwner || recipientIsUserUnit)

theorem deliveryRequiresSupervisionPass
    (completed keys documents owner userUnit : Bool) :
    deliveredForUse completed false keys documents owner userUnit = false := by
  cases completed <;> rfl

example : deliveredForUse true true true true false true = true := rfl
example : deliveredForUse true true true true false false = false := rfl
example : deliveredForUse true true true false true false = false := rfl
```

</details>

> 第二十七条　电梯存在严重事故隐患未及时消除，或者存在其他安全管理问题的，市场监督管理部门可以约谈有关单位主要负责人，要求其落实电梯安全责任，采取有效措施消除隐患。

[第 27 条 · 市场监督管理部门约谈权限 · 查看 Lean 形式化](泰州市电梯安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场监督管理部门约谈权限。严重事故隐患未及时消除或者存在其他安全管理问题时，可以约谈有关单位主要负责人 -/
def mayInterviewUnitLead
    (seriousHazardExists timelyRemoved otherManagementIssue : Bool) : Bool :=
  (seriousHazardExists && !timelyRemoved) || otherManagementIssue

theorem otherManagementIssuePermitsInterview (hazard removed : Bool) :
    mayInterviewUnitLead hazard removed true = true := by
  cases hazard <;> cases removed <;> rfl

example : mayInterviewUnitLead true false false = true := rfl
example : mayInterviewUnitLead true true false = false := rfl
```

</details>

### [泰州市知识产权促进和保护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca)

索引公布日 2026-01-26，施行日 2026-03-01。

> 第二十四条　负有知识产权管理职责的部门应当会同商务、卫生健康等部门，加强泰州早茶习俗、淮剧、溱潼会船、靖江宝卷、传统木船制造技艺等非物质文化遗产以及老字号、中医药等领域的知识产权保护，优化名录管理和分类服务，支持、指导相关单位、个人通过著作权登记、专利申请、商标注册、商业秘密保护等方式维护自身合法权益，实现传承和创新发展。

[第 24 条 · 相关领域知识产权保护的列举途径 · 查看 Lean 形式化](泰州市知识产权促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关领域知识产权保护的列举途径。将著作权登记、专利申请、商标注册和商业秘密保护作为本条明确列举的支持指导途径，可同时采用多种。 -/
def article24UsesListedRoute (coveredField copyright patent trademark tradeSecret : Bool) :
    Bool :=
  coveredField && (copyright || patent || trademark || tradeSecret)

theorem article24TradeSecretRouteIsListed :
    article24UsesListedRoute true false false false true = true := by decide

example : article24UsesListedRoute true true false true false = true := by decide
example : article24UsesListedRoute true false false false false = false := by decide
example : article24UsesListedRoute false true false false false = false := by decide
```

</details>

> 第三十六条　自然人、法人和非法人组织有重复侵犯知识产权、拒不执行行政处理决定等知识产权违法行为，情节严重的，除依法承担法律责任外，负有知识产权管理职责的部门及有关部门可以采取下列措施：
> （一）不适用告知承诺等便利化行政管理措施；
> （二）列为重点监管对象，加强现场检查；
> （三）在其申请政府补贴、政策支持事项中，作出相应限制；
> （四）在政府知识产权表彰奖励活动中，作出相应限制；
> （五）法律、法规规定的其他措施。

[第 36 条 · 法定主体严重知识产权违法时可采取附加措施的条件 · 查看 Lean 形式化](泰州市知识产权促进和保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定主体严重知识产权违法时可采取附加措施的条件。以自然人、法人或非法人组织为主体，对重复侵权、拒不执行行政处理决定等违法行为核对情节严重条件。满足时相关部门可以采取本条列举的措施。 -/
def article36SupplementalMeasuresAvailable
    (eligibleSubject repeatInfringement refusedDecision otherViolation serious : Bool) : Bool :=
  eligibleSubject && (repeatInfringement || refusedDecision || otherViolation) && serious

theorem article36SeriousnessIsRequired
    (repeatInfringement refusedDecision otherViolation : Bool) :
    article36SupplementalMeasuresAvailable true repeatInfringement refusedDecision
      otherViolation false = false := by
  simp [article36SupplementalMeasuresAvailable]

example : article36SupplementalMeasuresAvailable true true false false true = true := by decide
example : article36SupplementalMeasuresAvailable true false true false true = true := by decide
example : article36SupplementalMeasuresAvailable true false true false false = false := by decide
example : article36SupplementalMeasuresAvailable true false false false true = false := by decide
```

</details>

> 第三十七条　本条例自2026年3月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [泰州市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc)

索引公布日 2026-08-07，施行日 2026-08-15。

> 第十一条　城市绿地系统规划应当安排与城市性质、规模和发展需要相适应的绿化用地面积。在城市新建区，城市绿地不得低于总用地面积的百分之三十；在旧城改造区，城市绿地不得低于总用地面积的百分之二十五。

[第 11 条 · 城市新建区和旧城改造区的最低绿地比例 · 查看 Lean 形式化](泰州市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市新建区和旧城改造区的最低绿地比例。城市新建区绿地比例最低为百分之三十，旧城改造区最低为百分之二十五。 -/
inductive PlanningArea where
  | newUrban
  | oldCityRedevelopment

def meetsGreenSpaceThreshold (area : PlanningArea) (green total : Nat) : Prop :=
  match area with
  | .newUrban => 30 * total ≤ 100 * green
  | .oldCityRedevelopment => 25 * total ≤ 100 * green

theorem meetsOldCityThreshold_only_of_between_thresholds (green total : Nat)
    (meetsOld : 25 * total ≤ 100 * green) (belowNew : 100 * green < 30 * total) :
    meetsGreenSpaceThreshold .oldCityRedevelopment green total ∧
    ¬meetsGreenSpaceThreshold .newUrban green total :=
  ⟨meetsOld, Nat.not_le_of_lt belowNew⟩

example : meetsGreenSpaceThreshold .newUrban 30 100 := by unfold meetsGreenSpaceThreshold; decide
example : ¬meetsGreenSpaceThreshold .newUrban 29 100 := by unfold meetsGreenSpaceThreshold; decide
example : meetsGreenSpaceThreshold .oldCityRedevelopment 25 100 := by unfold meetsGreenSpaceThreshold; decide
example : ¬meetsGreenSpaceThreshold .oldCityRedevelopment 24 100 := by unfold meetsGreenSpaceThreshold; decide
```

</details>

> 第三十二条　除抢险救灾外，经批准的单位或者个人进行过度修剪、移植、砍伐城镇树木以及临时占用绿地的，应当在现场显著位置设立公告牌，公告期自施工之日起至完工之日止。
> 过度修剪、移植、砍伐城镇树木以及临时占用绿地的，应当在施工范围周边设置警示标志。

[第 32 条 · 有关城镇树木作业及临时占用绿地的施工公告牌和警示标志 · 查看 Lean 形式化](泰州市绿化条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关城镇树木作业及临时占用绿地的施工公告牌和警示标志。经批准实施列举作业且不属于抢险救灾的，应在现场显著位置设公告牌，公告期自施工之日起至完工之日止。列举作业还须在施工范围周边设警示标志。 -/
inductive GreenSpaceWork where
  | excessivePruning
  | transplanting
  | felling
  | temporaryOccupation
  | other

def isSpecifiedWork : GreenSpaceWork → Bool
  | .excessivePruning | .transplanting | .felling | .temporaryOccupation => true
  | .other => false

def requiresSiteNotice (work : GreenSpaceWork) (approved emergencyResponse : Bool) : Bool :=
  isSpecifiedWork work && approved && !emergencyResponse

def requiresPerimeterWarnings (work : GreenSpaceWork) : Bool := isSpecifiedWork work

theorem emergencyWork_requires_warning_without_notice (work : GreenSpaceWork)
    (specified : isSpecifiedWork work = true) :
    requiresSiteNotice work true true = false ∧ requiresPerimeterWarnings work = true := by
  simp [requiresSiteNotice, requiresPerimeterWarnings, specified]

example : requiresSiteNotice .temporaryOccupation true false = true := by decide
example : requiresSiteNotice .felling true true = false := by decide
example : requiresPerimeterWarnings .excessivePruning = true := by decide
example : requiresPerimeterWarnings .other = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [泰州市优化营商环境条例](原文/泰州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L46) · [第 5 条 · 义务](行为规范001.lean#L50) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 各级职责](条文补录701.lean#L14) · [第 10 条 · 工作日数余量](条文补录001.lean#L14) · [11](泰州市优化营商环境条例.lean#L11) · [第 12 条 · 义务与禁止](条文补录601.lean#L14) · [第 13 条 · 并列三项任务](条文补录1101.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L54) · [第 15 条 · 周期办理](条文补录1201.lean#L13) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 23 条 · 并列五项任务](条文补录1101.lean#L26) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 25 条 · 阶段禁止](条文补录501.lean#L15) · [第 26 条 · 义务](行为规范001.lean#L58) · [第 27 条 · 期限余量](数值规则.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L62) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 数量上限](条文补录101.lean#L13) · [第 31 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 32 条 · 义务](行为规范001.lean#L66) · [第 33 条 · 义务](行为规范001.lean#L70) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 35 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 36 条 · 义务限定核对·时机与频次](条文补录10001.lean#L12) · [第 37 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 38 条 · 加强工作](条文补录1701.lean#L12) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 40 条 · 义务](行为规范001.lean#L74) · [第 41 条 · 推进职责核对](条文补录2801.lean#L13) · [第 42 条 · 并列三项任务](条文补录1101.lean#L52) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 44 条 · 并列两项任务](条文补录1101.lean#L65) · [45](泰州市优化营商环境条例.lean#L28) · [第 46 条 · 并列两项任务](条文补录1101.lean#L78) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 50 条 · 并列两项任务](条文补录1101.lean#L91) · [第 51 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 52 条 · 并列三项任务](条文补录1101.lean#L104) · [第 53 条 · 并列两项任务](条文补录1101.lean#L117) · [第 54 条 · 并列四项任务](条文补录1101.lean#L130) · [第 55 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 56 条 · 义务](行为规范001.lean#L78) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 59 条 · 何时开始施行](条文补录14201.lean#L14) |
| [泰州市住宅物业管理条例](原文/泰州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 村居委员会职责](条文补录701.lean#L27) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [6](泰州市住宅物业管理条例.lean#L11) · [第 7 条 · 并列四项任务](条文补录1101.lean#L143) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 9 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 10 条 · 组织实施主体](条文补录2201.lean#L12) · [第 11 条 · 公示公开要求](条文补录2401.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L31) · [第 13 条 · 日数余量](条文补录001.lean#L47) · [第 14 条 · 数量下限](条文补录101.lean#L26) · [第 15 条 · 并列三项任务](条文补录1101.lean#L156) · [第 16 条 · 任一情形](条文补录001.lean#L63) · [第 17 条 · 分项义务](条文补录301.lean#L48) · [第 18 条 · 分项禁止](条文补录301.lean#L73) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 20 条 · 数量下限](条文补录101.lean#L39) · [第 21 条 · 书面方式](条文补录1201.lean#L26) · [第 22 条 · 日数余量](条文补录001.lean#L81) · [第 23 条 · 数量下限](条文补录101.lean#L59) · [第 24 条 · 数量下限](条文补录101.lean#L76) · [第 25 条 · 日数余量](条文补录001.lean#L96) · [第 26 条 · 义务](行为规范001.lean#L85) · [第 27 条 · 并列义务](条文补录401.lean#L15) · [第 28 条 · 期限余量](数值规则.lean#L27) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 条件义务](条文补录401.lean#L28) · [第 31 条 · 阶段义务](条文补录501.lean#L41) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 日数余量](条文补录001.lean#L111) · [第 34 条 · 条件义务](条文补录401.lean#L41) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 36 条 · 数量下限](条文补录101.lean#L89) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 38 条 · 并列公开核对](条文补录2301.lean#L12) · [第 39 条 · 数量下限](条文补录101.lean#L111) · [第 40 条 · 义务](行为规范001.lean#L89) · [第 41 条 · 条件许可行为](条文补录901.lean#L12) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 43 条 · 义务](行为规范001.lean#L93) · [第 44 条 · 制定文件](条文补录1601.lean#L90) · [第 45 条 · 条件许可行为](条文补录901.lean#L25) · [第 46 条 · 可选办理方式](条文补录3101.lean#L12) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 48 条 · 并列原则核对](条文补录1401.lean#L13) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 50 条 · 数量下限](条文补录101.lean#L124) · [第 51 条 · 数量下限](条文补录101.lean#L138) · [第 52 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 53 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 55 条 · 工作日数余量](条文补录001.lean#L126) · [第 56 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 57 条 · 条件许可行为](条文补录901.lean#L38) · [第 58 条 · 义务](行为规范001.lean#L97) · [第 59 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 60 条 · 法律法规转致](条文补录1001.lean#L26) · [第 61 条 · 任一情形](条文补录001.lean#L148) · [第 62 条 · 任一情形](条文补录001.lean#L166) · [第 63 条 · 罚款区间](条文补录001.lean#L185) · [64](泰州市住宅物业管理条例.lean#L36) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 66 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 67 条 · 何时开始施行](条文补录14201.lean#L28) |
| [泰州市全民健身条例](原文/泰州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L99) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 各级职责](条文补录701.lean#L53) · [第 8 条 · 并列三项任务](条文补录1101.lean#L169) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [10](泰州市全民健身条例.lean#L11) · [第 11 条 · 并列两项任务](条文补录1101.lean#L182) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 13 条 · 标准规范核对](条文补录1401.lean#L26) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L67) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 数量下限](条文补录101.lean#L150) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 义务](行为规范001.lean#L104) · [第 21 条 · 条件义务](条文补录401.lean#L80) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L116) · [第 24 条 · 周期办理](条文补录1201.lean#L39) · [第 25 条 · 义务](行为规范001.lean#L108) · [第 26 条 · 加强工作](条文补录1701.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L112) · [第 28 条 · 义务](行为规范001.lean#L116) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L25) · [30](泰州市全民健身条例.lean#L34) · [第 31 条 · 普遍禁止](条文补录701.lean#L66) · [第 32 条 · 义务](行为规范001.lean#L120) · [第 33 条 · 并列三项任务](条文补录1101.lean#L195) · [第 34 条 · 义务](行为规范001.lean#L124) · [第 35 条 · 并列三项任务](条文补录1101.lean#L208) · [第 36 条 · 周期办理](条文补录1201.lean#L52) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L128) · [第 39 条 · 办理程度核对](条文补录2501.lean#L26) · [第 40 条 · 鼓励事项](条文补录1501.lean#L40) · [第 41 条 · 法律法规转致](条文补录1001.lean#L52) · [第 42 条 · 倍数罚款](条文补录101.lean#L164) · [第 43 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 44 条 · 罚款区间](数值规则.lean#L42) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 46 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 47 条 · 何时开始施行](条文补录14201.lean#L42) |
| [泰州市养老服务条例](原文/泰州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L138) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 7 条 · 会同办理](条文补录1201.lean#L65) · [第 8 条 · 主体许可行为](条文补录901.lean#L51) · [第 9 条 · 分句条件义务](条文补录601.lean#L53) · [第 10 条 · 日数余量](条文补录001.lean#L210) · [第 11 条 · 鼓励事项](条文补录1501.lean#L68) · [第 12 条 · 明示途径核对](条文补录2701.lean#L12) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 17 条 · 鼓励事项](条文补录1501.lean#L82) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L83) · [19](泰州市养老服务条例.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 21 条 · 义务](行为规范001.lean#L135) · [第 22 条 · 数量下限](条文补录101.lean#L178) · [第 23 条 · 义务](行为规范001.lean#L139) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 28 条 · 义务](行为规范001.lean#L143) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 32 条 · 义务](行为规范001.lean#L147) · [第 33 条 · 义务](行为规范001.lean#L151) · [第 34 条 · 义务](行为规范001.lean#L155) · [第 35 条 · 禁止行为](条文补录001.lean#L226) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 38 条 · 条件许可行为](条文补录901.lean#L64) · [第 39 条 · 周期办理](条文补录1201.lean#L104) · [第 40 条 · 义务](行为规范001.lean#L159) · [第 41 条 · 并列两项任务](条文补录1101.lean#L221) · [第 42 条 · 并列三项任务](条文补录1101.lean#L234) · [43](泰州市养老服务条例.lean#L26) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 45 条 · 并列两项任务](条文补录1101.lean#L247) · [第 46 条 · 义务](行为规范001.lean#L163) · [第 47 条 · 义务](行为规范001.lean#L167) · [第 48 条 · 周期办理](条文补录1201.lean#L117) · [第 49 条 · 法律法规转致](条文补录1001.lean#L65) · [第 50 条 · 罚款区间](数值规则.lean#L55) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 53 条 · 何时开始施行](条文补录001.lean#L244) |
| [泰州市农业面源污染防治条例](原文/泰州市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98ec307f07) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [2](泰州市农业面源污染防治条例.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L12) · [第 4 条 · 协调关系核对](条文补录2701.lean#L25) · [第 5 条 · 并列两项任务](条文补录1101.lean#L260) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 及时办理](条文补录1201.lean#L130) · [第 8 条 · 义务](行为规范001.lean#L174) · [第 9 条 · 职责分工事项](条文补录801.lean#L56) · [第 10 条 · 鼓励事项](条文补录1501.lean#L96) · [第 11 条 · 及时办理](条文补录1201.lean#L143) · [第 12 条 · 及时办理](条文补录1201.lean#L156) · [第 13 条 · 义务](行为规范001.lean#L178) · [第 14 条 · 义务](行为规范001.lean#L182) · [第 15 条 · 及时办理](条文补录1201.lean#L169) · [第 16 条 · 义务](行为规范001.lean#L186) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 义务](行为规范001.lean#L190) · [第 19 条 · 义务](行为规范001.lean#L194) · [第 20 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 21 条 · 并列两项任务](条文补录1101.lean#L273) · [第 22 条 · 并列两项任务](条文补录1101.lean#L286) · [第 23 条 · 义务](行为规范001.lean#L198) · [第 24 条 · 义务](行为规范001.lean#L202) · [第 25 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 27 条 · 及时办理](条文补录1201.lean#L182) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L139) · [29](泰州市农业面源污染防治条例.lean#L27) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 31 条 · 并列两项任务](条文补录1101.lean#L299) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 并列两项任务](条文补录1101.lean#L312) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 35 条 · 阶段义务](条文补录501.lean#L54) · [第 36 条 · 法律法规转致](条文补录1001.lean#L104) · [第 37 条 · 罚款区间](数值规则.lean#L69) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L56) |
| [泰州市制定地方性法规条例](原文/泰州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 12 条 · 办理程度核对](条文补录2501.lean#L39) · [第 13 条 · 决定审批主体](条文补录2201.lean#L25) · [第 14 条 · 日数余量](条文补录001.lean#L257) · [第 15 条 · 分句条件义务](条文补录601.lean#L79) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 18 条 · 可选行为记录](条文补录9901.lean#L12) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 20 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L191) · [第 26 条 · 听取职责核对](条文补录2801.lean#L26) · [第 27 条 · 派员职责核对](条文补录2801.lean#L39) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [31](泰州市制定地方性法规条例.lean#L11) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 33 条 · 过半数](条文补录101.lean#L204) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 35 条 · 条件许可行为](条文补录901.lean#L77) · [第 36 条 · 条件义务](条文补录401.lean#L93) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 39 条 · 阶段义务](条文补录501.lean#L67) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 41 条 · 制定编制主体](条文补录2201.lean#L51) · [第 42 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 43 条 · 派员职责核对](条文补录2801.lean#L52) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 45 条 · 条件义务](条文补录401.lean#L106) · [第 46 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 分句条件义务](条文补录601.lean#L92) · [第 49 条 · 数量下限](条文补录101.lean#L217) · [第 50 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 51 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [52](泰州市制定地方性法规条例.lean#L26) · [第 53 条 · 过半数](条文补录101.lean#L230) · [第 54 条 · 可选决策程序](条文补录3101.lean#L96) · [第 55 条 · 可选办理方式](条文补录3101.lean#L110) · [第 56 条 · 可选决策程序](条文补录3101.lean#L124) · [第 57 条 · 前件和对应事项之事前办理](条文补录19501.lean#L26) · [第 58 条 · 期限余量](数值规则.lean#L82) · [第 59 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 61 条 · 工作日数余量](条文补录001.lean#L272) · [第 62 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 63 条 · 分句条件义务](条文补录601.lean#L105) · [第 64 条 · 过半数](条文补录101.lean#L243) · [第 65 条 · 并列行为核对](条文补录2301.lean#L26) · [第 66 条 · 数量下限](条文补录101.lean#L259) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 68 条 · 加强工作](条文补录1701.lean#L38) · [第 69 条 · 可选组织及规划](条文补录3101.lean#L138) · [第 70 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 71 条 · 义务](行为规范001.lean#L209) · [第 72 条 · 义务](行为规范001.lean#L213) · [第 73 条 · 条件义务](条文补录401.lean#L119) · [第 74 条 · 报告报送要求](条文补录2401.lean#L37) · [第 75 条 · 阶段义务](条文补录501.lean#L80) · [第 76 条 · 主体许可行为](条文补录901.lean#L90) · [第 77 条 · 及时办理](条文补录1201.lean#L195) · [第 78 条 · 何时开始施行](条文补录14201.lean#L70) |
| [泰州市历史文化名城名镇保护条例](原文/泰州市历史文化名城名镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 并列两项任务](条文补录1101.lean#L325) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 10 条 · 会同办理](条文补录1201.lean#L208) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L46) · [12](泰州市历史文化名城名镇保护条例.lean#L11) · [13](泰州市历史文化名城名镇保护条例.lean#L34) · [第 14 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 15 条 · 并列义务](条文补录401.lean#L132) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 17 条 · 期限余量](数值规则.lean#L96) · [第 18 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 25 条 · 禁止行为](条文补录001.lean#L287) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 28 条 · 禁止](行为规范001.lean#L220) · [第 29 条 · 立即办理](条文补录1201.lean#L221) · [第 30 条 · 条件义务](条文补录401.lean#L145) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 32 条 · 分句条件义务](条文补录601.lean#L118) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 34 条 · 主体许可行为](条文补录901.lean#L103) · [第 35 条 · 制定编制主体](条文补录2201.lean#L64) · [第 36 条 · 条件义务](条文补录401.lean#L158) · [第 37 条 · 普遍禁止](条文补录701.lean#L92) · [第 38 条 · 适应关系核对](条文补录2701.lean#L38) · [第 39 条 · 可选办理方式](条文补录3101.lean#L152) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 41 条 · 条件义务](条文补录401.lean#L171) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 43 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 44 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 45 条 · 并列三项任务](条文补录1101.lean#L338) · [第 46 条 · 义务](行为规范001.lean#L224) · [47](泰州市历史文化名城名镇保护条例.lean#L66) · [第 48 条 · 罚款区间](条文补录001.lean#L305) · [第 49 条 · 罚款区间](条文补录001.lean#L322) · [第 50 条 · 罚款区间](条文补录001.lean#L339) · [第 51 条 · 罚款区间](条文补录001.lean#L352) · [第 52 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 53 条 · 法律法规转致](条文补录1001.lean#L117) · [第 54 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 55 条 · 何时开始施行](条文补录14201.lean#L84) |
| [泰州市垛田保护条例](原文/泰州市垛田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [3](泰州市垛田保护条例.lean#L82) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L51) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [9](泰州市垛田保护条例.lean#L11) · [第 10 条 · 组织实施主体](条文补录2201.lean#L77) · [第 11 条 · 普遍禁止](条文补录701.lean#L105) · [第 12 条 · 会同办理](条文补录1201.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L231) · [第 14 条 · 及时办理](条文补录1201.lean#L260) · [第 15 条 · 并列义务](条文补录401.lean#L184) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 17 条 · 分句条件义务](条文补录601.lean#L131) · [第 18 条 · 明示途径核对](条文补录2701.lean#L64) · [19](泰州市垛田保护条例.lean#L35) · [第 20 条 · 规划方案核对](条文补录1401.lean#L52) · [第 21 条 · 鼓励事项](条文补录1501.lean#L110) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 并列两项任务](条文补录1101.lean#L351) · [第 24 条 · 清单许可适用](条文补录2001.lean#L41) · [第 25 条 · 并列两项任务](条文补录1101.lean#L364) · [第 26 条 · 罚款区间](数值规则.lean#L110) · [第 27 条 · 罚款区间](条文补录001.lean#L365) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 29 条 · 法律法规转致](条文补录1001.lean#L130) · [第 30 条 · 何时开始施行](条文补录14201.lean#L98) |
| [泰州市城市快速路管理条例](原文/泰州市城市快速路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc561d3aa3a5b) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L155) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L238) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 7 条 · 禁止行为](条文补录001.lean#L383) · [8](泰州市城市快速路管理条例.lean#L11) · [第 9 条 · 分项禁止](条文补录301.lean#L171) · [10](泰州市城市快速路管理条例.lean#L35) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 12 条 · 法律法规转致](条文补录1001.lean#L143) · [第 13 条 · 罚款区间](条文补录001.lean#L400) · [第 14 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 15 条 · 罚款区间](数值规则.lean#L123) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 17 条 · 何时开始施行](条文补录001.lean#L415) |
| [泰州市市区烟花爆竹燃放管理条例](原文/泰州市市区烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a9935067f0a) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [3](泰州市市区烟花爆竹燃放管理条例.lean#L188) · [第 4 条 · 并列三项任务](条文补录1101.lean#L377) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列两项任务](条文补录1101.lean#L390) · [第 7 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [8](泰州市市区烟花爆竹燃放管理条例.lean#L62) · [9](泰州市市区烟花爆竹燃放管理条例.lean#L96) · [10](泰州市市区烟花爆竹燃放管理条例.lean#L113) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [12](泰州市市区烟花爆竹燃放管理条例.lean#L127) · [第 13 条 · 分句条件义务](条文补录601.lean#L144) · [14](泰州市市区烟花爆竹燃放管理条例.lean#L11) · [15](泰州市市区烟花爆竹燃放管理条例.lean#L149) · [16](泰州市市区烟花爆竹燃放管理条例.lean#L35) · [第 17 条 · 罚款区间](条文补录001.lean#L428) · [第 18 条 · 罚款区间](条文补录001.lean#L445) · [第 19 条 · 罚款区间](数值规则.lean#L137) · [20](泰州市市区烟花爆竹燃放管理条例.lean#L164) · [第 21 条 · 法律法规转致](条文补录1001.lean#L169) · [第 22 条 · 何时开始施行](条文补录14401.lean#L14) |
| [泰州市房屋安全管理条例](原文/泰州市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列四项任务](条文补录1101.lean#L403) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L245) · [第 9 条 · 条件义务](条文补录401.lean#L197) · [第 10 条 · 清单义务适用](条文补录2001.lean#L55) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 12 条 · 条件义务](条文补录401.lean#L210) · [第 13 条 · 周期办理](条文补录1201.lean#L273) · [14](泰州市房屋安全管理条例.lean#L11) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 列举情形之一](条文补录301.lean#L212) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L249) · [第 21 条 · 期限余量](数值规则.lean#L150) · [第 22 条 · 义务](行为规范001.lean#L253) · [第 23 条 · 条件权利行使](条文补录901.lean#L116) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [27](泰州市房屋安全管理条例.lean#L28) · [第 28 条 · 条件禁止](条文补录401.lean#L236) · [第 29 条 · 义务](行为规范001.lean#L257) · [第 30 条 · 并列两项任务](条文补录1101.lean#L416) · [第 31 条 · 条件义务](条文补录401.lean#L249) · [第 32 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 义务](行为规范001.lean#L261) · [第 35 条 · 义务](行为规范001.lean#L265) · [第 36 条 · 罚款区间](条文补录001.lean#L460) · [第 37 条 · 罚款区间](条文补录001.lean#L473) · [第 38 条 · 罚款区间](条文补录001.lean#L486) · [第 39 条 · 罚款区间](条文补录001.lean#L500) · [第 40 条 · 罚款区间](条文补录001.lean#L513) · [第 41 条 · 罚款区间](条文补录001.lean#L526) · [第 42 条 · 罚款区间](条文补录001.lean#L539) · [第 43 条 · 罚款区间](条文补录001.lean#L552) · [第 44 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 46 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 48 条 · 何时开始施行](条文补录14201.lean#L112) |
| [泰州市托育服务条例](原文/泰州市托育服务条例.md) | [法源](https://tzrd.taizhou.gov.cn/dflf/dfxfgtl/art/2024/art_69c5b2908f2c4c7d890fb881eea8c0c8.html) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录48101.lean#L37) · [第 2 条 · 完整前件与适用依据分支](条文补录48101.lean#L65) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录48101.lean#L93) · [第 4 条 · 政策表述与事项](条文补录48101.lean#L124) · [第 5 条 · 乡镇和街道职责](条文补录48101.lean#L179) · [第 6 条 · 依明示要求办理](条文补录48101.lean#L216) · [第 7 条 · 结合情形核对](条文补录48101.lean#L240) · [第 8 条 · 并列义务](条文补录48101.lean#L267) · [第 9 条 · 并列三项任务](条文补录48101.lean#L305) · [第 10 条 · 制定文件](条文补录48101.lean#L329) · [第 11 条 · 乡镇和街道职责](条文补录48101.lean#L192) · [第 12 条 · 条件义务](条文补录48101.lean#L356) · [第 13 条 · 条件许可行为](条文补录48101.lean#L406) · [第 14 条 · 根据实际情况办理](条文补录48101.lean#L430) · [第 15 条 · 条件义务](条文补录48101.lean#L369) · [第 16 条 · 条件义务](条文补录48101.lean#L382) · [第 17 条 · 根据实际情况办理](条文补录48101.lean#L443) · [第 18 条 · 列举情形之一](条文补录48101.lean#L469) · [第 19 条 · 两项禁止](条文补录48101.lean#L505) · [第 20 条 · 并列两项任务](条文补录48101.lean#L530) · [第 21 条 · 并列义务](条文补录48101.lean#L280) · [22](泰州市托育服务条例.lean#L16) · [第 23 条 · 前件合读与履行义务](条文补录48101.lean#L566) · [第 24 条 · 首项明确行为的履行义务](条文补录48101.lean#L594) · [第 25 条 · 分项核对（托育机构职责）](条文补录48101.lean#L617) · [第 26 条 · 提前量](条文补录48101.lean#L650) · [第 27 条 · 两项义务分句核对](条文补录48101.lean#L674) · [第 28 条 · 政策表述与事项](条文补录48101.lean#L138) · [第 29 条 · 两类引用要求核对](条文补录48101.lean#L702) · [第 30 条 · 可选行为记录](条文补录48101.lean#L728) · [第 31 条 · 政策表述与事项](条文补录48101.lean#L152) · [第 32 条 · 鼓励事项](条文补录48101.lean#L758) · [第 33 条 · 会同办理](条文补录48101.lean#L784) · [第 34 条 · 建立与健全事项](条文补录48101.lean#L808) · [第 35 条 · 统筹职责核对](条文补录48101.lean#L846) · [第 36 条 · 并列两项任务](条文补录48101.lean#L543) · [第 37 条 · 纳入或列入事项](条文补录48101.lean#L870) · [第 38 条 · 建立或设立事项](条文补录48101.lean#L894) · [第 39 条 · 建立与健全事项](条文补录48101.lean#L821) · [第 40 条 · 建立或设立事项](条文补录48101.lean#L907) · [第 41 条 · 周期办理](条文补录48101.lean#L932) · [第 42 条 · 法律法规转致](条文补录48101.lean#L957) · [第 43 条 · 罚款区间](条文补录48101.lean#L982) · [第 44 条 · 明示承办与办理环节](条文补录48101.lean#L1008) · [第 45 条 · 刑事责任分支](条文补录48101.lean#L1036) · [第 46 条 · 何时开始施行](条文补录48101.lean#L1061) |
| [泰州市文明行为条例](原文/泰州市文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 6 条 · 并列两项任务](条文补录1101.lean#L429) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L272) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 12 条 · 分项禁止](条文补录301.lean#L253) · [第 13 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 14 条 · 分项禁止](条文补录301.lean#L277) · [第 15 条 · 分项禁止](条文补录301.lean#L299) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L276) · [第 18 条 · 义务](行为规范001.lean#L280) · [第 19 条 · 义务](行为规范001.lean#L284) · [第 20 条 · 义务](行为规范001.lean#L288) · [第 21 条 · 义务](行为规范001.lean#L292) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 23 条 · 条件权利行使](条文补录901.lean#L129) · [第 24 条 · 义务](行为规范001.lean#L296) · [第 25 条 · 鼓励事项](条文补录1501.lean#L138) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 29 条 · 鼓励事项](条文补录1501.lean#L152) · [第 30 条 · 鼓励事项](条文补录1501.lean#L166) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 32 条 · 鼓励事项](条文补录1501.lean#L180) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 35 条 · 鼓励事项](条文补录1501.lean#L194) · [第 36 条 · 鼓励事项](条文补录1501.lean#L208) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 39 条 · 义务](行为规范001.lean#L300) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 41 条 · 村居委员会职责](条文补录701.lean#L183) · [第 42 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 44 条 · 义务](行为规范001.lean#L304) · [45](泰州市文明行为条例.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L565) · [第 47 条 · 罚款区间](数值规则.lean#L163) · [第 48 条 · 罚款区间](条文补录001.lean#L578) · [第 49 条 · 罚款区间](条文补录001.lean#L591) · [50](泰州市文明行为条例.lean#L30) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 52 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 53 条 · 法律法规转致](条文补录1001.lean#L195) · [第 54 条 · 何时开始施行](条文补录14201.lean#L126) |
| [泰州市标准化条例](原文/泰州市标准化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L323) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [7](泰州市标准化条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L64) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 鼓励事项](条文补录1501.lean#L222) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 16 条 · 支持事项](条文补录1501.lean#L236) · [第 17 条 · 鼓励事项](条文补录1501.lean#L250) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [20](泰州市标准化条例.lean#L28) · [第 21 条 · 并列两项任务](条文补录1101.lean#L442) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 23 条 · 并列两项任务](条文补录1101.lean#L455) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 29 条 · 周期办理](条文补录1201.lean#L286) · [第 30 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 31 条 · 并列两项任务](条文补录1101.lean#L468) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 35 条 · 条件许可行为](条文补录901.lean#L142) · [第 36 条 · 组织实施主体](条文补录2201.lean#L90) · [第 37 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 38 条 · 特定人义务与承担记录](条文补录21401.lean#L9) · [第 39 条 · 主体权利行使](条文补录901.lean#L155) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 42 条 · 法律法规转致](条文补录1001.lean#L221) · [第 43 条 · 何时开始施行](条文补录14201.lean#L140) |
| [泰州市水环境保护条例](原文/泰州市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L339) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 政策表述与方式](条文补录1901.lean#L349) · [第 7 条 · 各级职责](条文补录701.lean#L209) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 编制文件](条文补录1601.lean#L285) · [11](泰州市水环境保护条例.lean#L11) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 14 条 · 条件禁止](条文补录401.lean#L275) · [第 15 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 17 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 义务](行为规范001.lean#L311) · [第 20 条 · 直接负责事项](条文补录801.lean#L161) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 23 条 · 并列四项任务](条文补录1101.lean#L481) · [第 24 条 · 并列时效核对](条文补录2301.lean#L68) · [第 25 条 · 条件义务](条文补录401.lean#L288) · [第 26 条 · 义务](行为规范001.lean#L315) · [第 27 条 · 加强工作](条文补录1701.lean#L90) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 29 条 · 罚款区间](条文补录001.lean#L611) · [第 30 条 · 任一情形](条文补录001.lean#L624) · [第 31 条 · 罚款区间](条文补录001.lean#L643) · [第 32 条 · 罚款区间](数值规则.lean#L176) · [第 33 条 · 罚款区间](条文补录001.lean#L656) · [第 34 条 · 罚款区间](条文补录001.lean#L672) · [第 35 条 · 罚款区间](条文补录001.lean#L686) · [第 36 条 · 罚款区间](条文补录001.lean#L700) · [37](泰州市水环境保护条例.lean#L33) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 40 条 · 何时开始施行](条文补录14201.lean#L154) |
| [泰州市河长制工作条例](原文/泰州市河长制工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L355) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 6 条 · 并列两项任务](条文补录1101.lean#L494) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 8 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [15](泰州市河长制工作条例.lean#L11) · [第 16 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 17 条 · 条件义务](条文补录401.lean#L301) · [第 18 条 · 并列两项任务](条文补录1101.lean#L507) · [19](泰州市河长制工作条例.lean#L33) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 21 条 · 并列义务](条文补录401.lean#L314) · [第 22 条 · 并列两项任务](条文补录1101.lean#L520) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 24 条 · 并列三项任务](条文补录1101.lean#L533) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 义务](行为规范001.lean#L39) · [第 27 条 · 并列义务](条文补录401.lean#L327) · [第 28 条 · 周期办理](条文补录1201.lean#L312) · [第 29 条 · 并列义务](条文补录401.lean#L340) · [第 30 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 31 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 32 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 33 条 · 何时开始施行](条文补录14201.lean#L168) |
| [泰州市消防条例](原文/泰州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L371) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L107) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 8 条 · 义务](行为规范001.lean#L322) · [第 9 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 12 条 · 义务](行为规范001.lean#L326) · [第 13 条 · 周期办理](条文补录1201.lean#L325) · [第 14 条 · 义务](行为规范001.lean#L330) · [第 15 条 · 加强工作](条文补录1701.lean#L103) · [第 16 条 · 条件义务](条文补录401.lean#L353) · [第 17 条 · 义务](行为规范001.lean#L334) · [18](泰州市消防条例.lean#L11) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 20 条 · 规定要求核对](条文补录1401.lean#L91) · [第 21 条 · 本法规术语与完整定义的双向比对](条文补录14802.lean#L30) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 条件义务](条文补录401.lean#L366) · [第 24 条 · 列举情形之一](条文补录301.lean#L387) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 26 条 · 并列义务](条文补录401.lean#L379) · [27](泰州市消防条例.lean#L60) · [28](泰州市消防条例.lean#L77) · [第 29 条 · 提前量](条文补录101.lean#L272) · [第 30 条 · 并列义务](条文补录401.lean#L392) · [第 31 条 · 法律法规转致](条文补录1001.lean#L260) · [第 32 条 · 罚款区间](条文补录001.lean#L713) · [第 33 条 · 罚款区间](条文补录001.lean#L726) · [第 34 条 · 罚款区间](数值规则.lean#L189) · [第 35 条 · 罚款区间](条文补录001.lean#L739) · [第 36 条 · 罚款区间](条文补录001.lean#L752) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L54) · [38](泰州市消防条例.lean#L33) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 40 条 · 何时开始施行](条文补录14401.lean#L28) |
| [泰州市献血条例](原文/泰州市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0ac244372932) | 35 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [2](泰州市献血条例.lean#L59) · [第 3 条 · 可选决策程序](条文补录3101.lean#L180) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [6](泰州市献血条例.lean#L11) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 8 条 · 鼓励事项](条文补录1501.lean#L264) · [第 9 条 · 义务](行为规范001.lean#L341) · [第 10 条 · 并列两项任务](条文补录1101.lean#L546) · [第 11 条 · 义务](行为规范001.lean#L345) · [12](泰州市献血条例.lean#L78) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 鼓励事项](条文补录1501.lean#L278) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [16](泰州市献血条例.lean#L91) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 18 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 20 条 · 鼓励事项](条文补录1501.lean#L292) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 23 条 · 并列原则核对](条文补录1401.lean#L104) · [第 24 条 · 任一情形](条文补录001.lean#L765) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 26 条 · 指定主体实际经办的核对](条文补录14803.lean#L10) · [第 27 条 · 条件义务](条文补录401.lean#L405) · [第 28 条 · 条件许可行为](条文补录901.lean#L168) · [29](泰州市献血条例.lean#L29) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 31 条 · 法律法规转致](条文补录1001.lean#L273) · [32](泰州市献血条例.lean#L109) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L68) · [34](泰州市献血条例.lean#L123) · [第 35 条 · 何时开始施行](条文补录14201.lean#L182) |
| [泰州市电力保护条例](原文/泰州市电力保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5708594131b0) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L407) · [第 3 条 · 适应关系核对](条文补录2701.lean#L103) · [第 4 条 · 并列四项任务](条文补录1101.lean#L559) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 7 条 · 并列两项任务](条文补录1101.lean#L572) · [第 8 条 · 分句条件义务](条文补录601.lean#L183) · [第 9 条 · 及时办理](条文补录1201.lean#L338) · [第 10 条 · 义务](行为规范001.lean#L352) · [第 11 条 · 办理管理主体](条文补录2201.lean#L103) · [第 12 条 · 分项禁止](条文补录301.lean#L423) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 14 条 · 加强工作](条文补录1701.lean#L129) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 17 条 · 分项禁止](条文补录301.lean#L442) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 20 条 · 禁止](行为规范001.lean#L356) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [22](泰州市电力保护条例.lean#L11) · [第 23 条 · 期限余量](数值规则.lean#L202) · [第 24 条 · 义务](行为规范001.lean#L360) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 27 条 · 并列义务](条文补录401.lean#L418) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 29 条 · 义务](行为规范001.lean#L364) · [第 30 条 · 义务](行为规范001.lean#L368) · [第 31 条 · 义务](行为规范001.lean#L372) · [第 32 条 · 并列三项任务](条文补录1101.lean#L585) · [第 33 条 · 并列三项任务](条文补录1101.lean#L598) · [第 34 条 · 罚款区间](条文补录001.lean#L785) · [第 35 条 · 罚款区间](条文补录001.lean#L798) · [第 36 条 · 同版引款前件](条文补录10201.lean#L12) · [第 37 条 · 倍数罚款](条文补录101.lean#L284) · [第 38 条 · 罚款上限](条文补录101.lean#L298) · [39](泰州市电力保护条例.lean#L27) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 41 条 · 法律法规转致](条文补录1001.lean#L286) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 43 条 · 何时开始施行](条文补录14201.lean#L196) |
| [泰州市电梯安全管理条例](原文/泰州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d8f12b4708c) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L467) · [第 3 条 · 加强工作](条文补录1701.lean#L142) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 7 条 · 并列三项任务](条文补录1101.lean#L611) · [第 8 条 · 数量下限](条文补录101.lean#L309) · [第 9 条 · 鼓励事项](条文补录1501.lean#L306) · [第 10 条 · 鼓励事项](条文补录1501.lean#L320) · [第 11 条 · 数量下限](条文补录101.lean#L324) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [13](泰州市电梯安全管理条例.lean#L11) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 15 条 · 日数余量](条文补录001.lean#L811) · [第 16 条 · 清单义务适用](条文补录2001.lean#L111) · [第 17 条 · 数量下限](条文补录101.lean#L340) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 19 条 · 分项禁止](条文补录301.lean#L485) · [第 20 条 · 列举情形之一](条文补录301.lean#L511) · [第 21 条 · 日数余量](条文补录001.lean#L826) · [第 22 条 · 数量下限](条文补录101.lean#L355) · [第 23 条 · 任一情形](条文补录001.lean#L841) · [第 24 条 · 期限余量](数值规则.lean#L218) · [第 25 条 · 数量下限](条文补录101.lean#L375) · [第 26 条 · 义务](行为规范001.lean#L379) · [27](泰州市电梯安全管理条例.lean#L32) · [第 28 条 · 义务](行为规范001.lean#L383) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 30 条 · 立即办理](条文补录1201.lean#L351) · [第 31 条 · 义务](行为规范001.lean#L387) · [第 32 条 · 法律法规转致](条文补录1001.lean#L299) · [第 33 条 · 罚款区间](条文补录001.lean#L858) · [第 34 条 · 罚款区间](条文补录001.lean#L871) · [第 35 条 · 罚款区间](条文补录001.lean#L884) · [第 36 条 · 罚款区间](条文补录001.lean#L897) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 39 条 · 何时开始施行](条文补录001.lean#L914) |
| [泰州市知识产权促进和保护条例](原文/泰州市知识产权促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bb20d427ca) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 8 条 · 明示途径核对](条文补录2701.lean#L116) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 11 条 · 义务](行为规范001.lean#L394) · [第 12 条 · 周期办理](条文补录1201.lean#L364) · [第 13 条 · 义务](行为规范001.lean#L398) · [第 14 条 · 会同办理](条文补录1201.lean#L377) · [第 15 条 · 加强工作](条文补录1701.lean#L181) · [第 16 条 · 会同办理](条文补录1201.lean#L390) · [第 17 条 · 并列两项任务](条文补录1101.lean#L624) · [第 18 条 · 并列两项任务](条文补录1101.lean#L637) · [第 19 条 · 并列两项任务](条文补录1101.lean#L650) · [第 20 条 · 支持事项](条文补录1501.lean#L334) · [第 21 条 · 义务](行为规范001.lean#L402) · [第 22 条 · 会同办理](条文补录1201.lean#L403) · [第 23 条 · 义务](行为规范001.lean#L406) · [24](泰州市知识产权促进和保护条例.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L410) · [第 26 条 · 义务](行为规范001.lean#L414) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 28 条 · 义务](行为规范001.lean#L418) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 30 条 · 协同职责核对](条文补录2801.lean#L91) · [第 31 条 · 并列四项任务](条文补录1101.lean#L663) · [第 32 条 · 义务](行为规范001.lean#L422) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 35 条 · 义务](行为规范001.lean#L426) · [36](泰州市知识产权促进和保护条例.lean#L27) · [37](施行日期.lean#L1) |
| [泰州市绿化条例](原文/泰州市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L533) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 7 条 · 主体权利行使](条文补录901.lean#L181) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 并列公开核对](条文补录2301.lean#L82) · [11](泰州市绿化条例.lean#L11) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 14 条 · 并列行为核对](条文补录2301.lean#L96) · [第 15 条 · 分句条件义务](条文补录601.lean#L196) · [第 16 条 · 鼓励事项](条文补录1501.lean#L362) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L433) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 23 条 · 列举情形之一](条文补录301.lean#L549) · [第 24 条 · 任一情形](条文补录001.lean#L927) · [第 25 条 · 工作日数余量](条文补录001.lean#L946) · [第 26 条 · 义务与禁止](条文补录601.lean#L209) · [第 27 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 28 条 · 分句条件义务](条文补录601.lean#L222) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 工作日数余量](条文补录001.lean#L961) · [第 31 条 · 分句条件义务](条文补录601.lean#L248) · [32](泰州市绿化条例.lean#L36) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 34 条 · 义务](行为规范001.lean#L437) · [第 35 条 · 罚款区间](条文补录001.lean#L976) · [第 36 条 · 任一情形](条文补录001.lean#L990) · [第 37 条 · 倍数罚款](条文补录101.lean#L389) · [第 38 条 · 罚款区间](条文补录001.lean#L1005) · [第 39 条 · 罚款区间](条文补录001.lean#L1018) · [第 40 条 · 罚款区间](数值规则.lean#L231) · [第 41 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 43 条 · 法律法规转致](条文补录1001.lean#L338) · [第 44 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 45 条 · 何时开始施行](条文补录14201.lean#L210) |

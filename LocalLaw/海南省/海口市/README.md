# 海口市地方性法规

[返回海南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 53 件**　共归档 53 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 2,073 / 2,073 个可计条号，其中 2,022 条涉及具体规则，另有 51 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海口市万绿园保护管理规定](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142)

索引公布日 2021-06-11，施行日 2021-06-11。

> 第二条　万绿园是本市开放性的公共休闲娱乐公园。其保护管理区域为：东至海口市体育馆及其备用地，西至玉兰路，南至滨海中路，北至海岸，占地面积为72.48809公顷。
> 市人民政府决定扩大万绿园管辖范围的，其保护管理区域包括实际增加的占地面积。

[第 2 条 · 保护区域及扩大 · 查看 Lean 形式化](海口市万绿园保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域及扩大。保护区包括原范围和市政府决定扩大时实际新增的范围 -/
def withinParkProtectionArea (originalArea municipalExpansionDecision landActuallyAdded : Bool) : Bool :=
  originalArea || (municipalExpansionDecision && landActuallyAdded)

theorem withinParkProtectionAreaExamples : withinParkProtectionArea false true true = true ∧ withinParkProtectionArea false true false = false := by decide

example : withinParkProtectionArea false true true = true := by decide
example : withinParkProtectionArea false true false = false := by decide
```

</details>

### [海口市人民代表大会代表建议、批评和意见办理规定](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e)

索引公布日 2025-08-12，施行日 2025-08-12。

> 第十八条　承办单位对代表建议、批评和意见办理的书面答复，经单位主要负责人签发并加盖公章后，送交代表，抄送市人大常委会代表工作机构。市人民政府所属工作部门和直属机构的答复意见同时抄送市人民政府办公室。

[第 18 条 · 书面答复签发及送抄 · 查看 Lean 形式化](海口市人民代表大会代表建议、批评和意见办理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面答复签发及送抄。书面答复须主要负责人签发并盖章，送交代表、抄送常委会代表工作机构；市政府工作部门、直属机构还须抄送市政府办公室。 -/
def delegateReplyCompliance (governmentDepartment signed sealed delivered copiedCongress copiedGovernment : Bool) : Bool :=
  signed && sealed && delivered && copiedCongress && (!governmentDepartment || copiedGovernment)
theorem governmentDepartmentReplyRequirements (signed sealed delivered copiedCongress copiedGovernment : Bool) :
    delegateReplyCompliance true signed sealed delivered copiedCongress copiedGovernment = true ↔
    signed = true ∧ sealed = true ∧ delivered = true ∧ copiedCongress = true ∧ copiedGovernment = true := by
  simp [delegateReplyCompliance, Bool.and_eq_true, and_assoc]
example : delegateReplyCompliance true true true true true true = true := by decide
example : delegateReplyCompliance true true true true true false = false := by decide
example : delegateReplyCompliance false true true true true false = true := by decide
```

</details>

### [海口市人民代表大会常务委员会讨论决定重大事项办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d)

索引公布日 2026-08-10，施行日 2026-08-10。

> 第六条　市人大常委会主任会议、市人民政府、市人民代表大会专门委员会可以依法向市人大常委会提出有关重大事项的议案或者报告；市监察委员会、市中级人民法院、市人民检察院、海口海事法院可以依法向市人大常委会提出有关重大事项的报告；市人大常委会组成人员五人以上联名，可以依法向市人大常委会提出有关重大事项的议案。

[第 6 条 · 市人大常委会组成人员联名提出重大事项议案 · 查看 Lean 形式化](海口市人民代表大会常务委员会讨论决定重大事项办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会组成人员联名提出重大事项议案。达到五人以上的联名人数门槛。其他依法提出的条件另行适用。 -/
def jointMotionThreshold (members : Nat) : Prop := 5 ≤ members

theorem jointMotionThreshold_add (members additional : Nat)
    (eligible : jointMotionThreshold members) :
    jointMotionThreshold (members + additional) :=
  Nat.le_trans eligible (Nat.le_add_right members additional)

example : jointMotionThreshold 5 := by unfold jointMotionThreshold; decide
example : ¬ jointMotionThreshold 4 := by unfold jointMotionThreshold; decide
```

</details>

> 第九条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、海口海事法院应当在市人大常委会举行会议的十日前，将有关重大事项的议案、报告送交市人大常委会办公室。

[第 9 条 · 列明机关送交重大事项材料 · 查看 Lean 形式化](海口市人民代表大会常务委员会讨论决定重大事项办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明机关送交重大事项材料。市人民政府等列明机关须至少提前十日将材料送交市人大常委会办公室。日期参数取同一日历的日序。 -/
def submissionTimely (submissionDay meetingDay : Nat) : Prop :=
  submissionDay + 10 ≤ meetingDay

theorem submissionTimely_beforeMeeting (submissionDay meetingDay : Nat)
    (timely : submissionTimely submissionDay meetingDay) :
    submissionDay ≤ meetingDay :=
  Nat.le_trans (Nat.le_add_right submissionDay 10) timely

example : submissionTimely 20 30 := by unfold submissionTimely; decide
example : ¬ submissionTimely 21 30 := by unfold submissionTimely; decide
```

</details>

### [海口市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85)

索引公布日 2024-03-26，施行日 2024-03-26。

> 第一条　根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合市人民代表大会的实践经验，制定本规则。

[第 1 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。制定依据包括宪法及有关法律，并结合大会实践经验 -/
def rulesBasisRecorded (constitution relevantLaws assemblyExperience : Bool) : Bool := constitution && relevantLaws && assemblyExperience

theorem rulesBasisRecordedDecision (constitution relevantLaws assemblyExperience : Bool) :
    rulesBasisRecorded constitution relevantLaws assemblyExperience = (constitution && relevantLaws && assemblyExperience) := rfl

example : rulesBasisRecorded true true true = true := by decide
example : rulesBasisRecorded true true false = false := by decide
```

</details>

> 第二条　市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，依法集体行使职权。

[第 2 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。依法集体行使职权，实行民主集中制，坚持三者有机统一 -/
def exerciseOfAssemblyPowers (unifiedPrinciples democraticCentralism lawful collective : Bool) : Bool := unifiedPrinciples && democraticCentralism && lawful && collective

theorem exerciseOfAssemblyPowersDecision (unifiedPrinciples democraticCentralism lawful collective : Bool) :
    exerciseOfAssemblyPowers unifiedPrinciples democraticCentralism lawful collective = (unifiedPrinciples && democraticCentralism && lawful && collective) := rfl

example : exerciseOfAssemblyPowers true true true true = true := by decide
example : exerciseOfAssemblyPowers true true true false = false := by decide
```

</details>

> 第三条　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。

[第 3 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。大会坚持全过程人民民主，联系群众、听取意见、服务人民、对人民负责并受监督 -/
def assemblyPublicAccountability (wholeProcess contact listens serves accountable supervised : Bool) : Bool := wholeProcess && contact && listens && serves && accountable && supervised

theorem assemblyPublicAccountabilityDecision (wholeProcess contact listens serves accountable supervised : Bool) :
    assemblyPublicAccountability wholeProcess contact listens serves accountable supervised = (wholeProcess && contact && listens && serves && accountable && supervised) := rfl

example : assemblyPublicAccountability true true true true true true = true := by decide
example : assemblyPublicAccountability true true true true true false = false := by decide
```

</details>

> 第三十七条　审议和票决民生实事项目办法，另行规定。

[第 37 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。民生实事项目的审议及票决办法均另行规定 -/
def livelihoodMethodsSeparate (separateDeliberation separateVoting : Bool) : Bool := separateDeliberation && separateVoting

theorem livelihoodMethodsSeparateDecision (separateDeliberation separateVoting : Bool) :
    livelihoodMethodsSeparate separateDeliberation separateVoting = (separateDeliberation && separateVoting) := rfl

example : livelihoodMethodsSeparate true true = true := by decide
example : livelihoodMethodsSeparate true false = false := by decide
```

</details>

> 第四十三条　罢免案由主席团交各代表团审议后，提请全体会议表决；或者由主席团提议，经全体会议决定，组织调查委员会调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。

[第 43 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。罢免案可经各代表团审议后提交全体会议表决，或依主席团提议和全体会议决定调查并由下次会议依据报告审议决定 -/
def removalMotionRoute (referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport : Bool) : Bool := (referredToDelegations && plenaryVote) || (presidiumProposes && plenaryDecides && investigated && nextMeetingUsesReport)

theorem removalMotionRouteDecision (referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport : Bool) :
    removalMotionRoute referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport = ((referredToDelegations && plenaryVote) || (presidiumProposes && plenaryDecides && investigated && nextMeetingUsesReport)) := rfl

example : removalMotionRoute false false true true true true = true := by decide
example : removalMotionRoute false false true true true false = false := by decide
```

</details>

> 第五十三条　在主席团对质询案作出处理决定前，提案人要求撤回的，对该质询案的审议即行终止。

[第 53 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。提案人在主席团作出处理决定前要求撤回质询案，审议即行终止 -/
def endsInquiryDeliberation (beforeDecision proposerRequestsWithdrawal : Bool) : Bool := beforeDecision && proposerRequestsWithdrawal

theorem endsInquiryDeliberationDecision (beforeDecision proposerRequestsWithdrawal : Bool) :
    endsInquiryDeliberation beforeDecision proposerRequestsWithdrawal = (beforeDecision && proposerRequestsWithdrawal) := rfl

example : endsInquiryDeliberation true true = true := by decide
example : endsInquiryDeliberation false true = false := by decide
```

</details>

> 第五十八条　市人民代表大会或者常务委员会认为必要时，可以不公布调查情况和材料。

[第 58 条 · 所列行政规则 · 查看 Lean 形式化](海口市人民代表大会议事规则.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。市人代会或者常委会认为必要时，可以不公布调查情况和材料 -/
def mayWithholdInvestigationMaterial (assemblyFindsNecessary committeeFindsNecessary : Bool) : Bool := assemblyFindsNecessary || committeeFindsNecessary

theorem mayWithholdInvestigationMaterialDecision (assemblyFindsNecessary committeeFindsNecessary : Bool) :
    mayWithholdInvestigationMaterial assemblyFindsNecessary committeeFindsNecessary = (assemblyFindsNecessary || committeeFindsNecessary) := rfl

example : mayWithholdInvestigationMaterial false true = true := by decide
example : mayWithholdInvestigationMaterial false false = false := by decide
```

</details>

### [海口市公园条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a)

2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日。

> 第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

[第 13 条 · 全文 · 查看 Lean 形式化](海口市公园条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide
```

</details>

> 第二十一条　滨海、滨江、滨河公园应当具有完善的安全防护设施，园内建筑和服务设施应当符合防御台风、海浪冲击以及防洪、防涝的要求。

[第 21 条 · 滨海滨江滨河公园依法防灾的管理义务 · 查看 Lean 形式化](海口市公园条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滨海滨江滨河公园依法防灾的管理义务。滨海或沿江河公园须具有完善防护设施，建筑和服务设施应符合防台风海浪防洪防涝要求 -/
def coastalAndRiverParkSafetyObligation (coastalPark riverbankPark adequateSafetyProvision disasterSafetyCompliance : Bool) : Bool :=
  (coastalPark || riverbankPark) && adequateSafetyProvision && disasterSafetyCompliance

theorem coastalAndRiverParkSafetyObligationBoundary :
    coastalAndRiverParkSafetyObligation true true true true = true ∧ coastalAndRiverParkSafetyObligation true true true false = false := by decide

example : coastalAndRiverParkSafetyObligation true true true true = true := by decide
example : coastalAndRiverParkSafetyObligation true true true false = false := by decide
```

</details>

> 第三十条　公园管理机构（单位）应当加强与动植物检验检疫机构的协作，做好外来有害植物、动物的防治工作。

[第 30 条 · 公园管理机构的协作责任 · 查看 Lean 形式化](海口市公园条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园管理机构的协作责任。管理机构与动植物检验检疫机构协作开展外来有害动植物防治 -/
def parkAndQuarantineAgencyCoordination (parkManagementBody plantAnimalQuarantinePartner invasiveSpeciesPrevention : Bool) : Bool :=
  parkManagementBody && plantAnimalQuarantinePartner && invasiveSpeciesPrevention

theorem parkAndQuarantineAgencyCoordinationBoundary :
    parkAndQuarantineAgencyCoordination true true true = true ∧ parkAndQuarantineAgencyCoordination true true false = false := by decide

example : parkAndQuarantineAgencyCoordination true true true = true := by decide
example : parkAndQuarantineAgencyCoordination true true false = false := by decide
```

</details>

### [海口市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748)

索引公布日 2020-08-04，施行日 2021-01-01。

> 第二条　本市行政区域内犬只的免疫、登记、饲养、经营、收容以及相关管理活动，适用本条例。
> 军事机关、公安机关、消防救援机构以及动物园、专业表演团队和科研机构等饲养的特定用途犬只的管理，不适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](海口市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内的列举及相关管理活动适用，排除特定用途犬只管理 -/
def dogActivityInScope (withinCity coveredActivity excludedSpecialPurposeManagement : Bool) : Bool :=
  withinCity && coveredActivity && !excludedSpecialPurposeManagement

theorem dogActivityInScopeExamples : dogActivityInScope true true false = true ∧ dogActivityInScope true true true = false := by decide

example : dogActivityInScope true true false = true := by decide
example : dogActivityInScope true true true = false := by decide
```

</details>

> 第十条　本市养犬按照禁止养犬区、重点管理区和一般管理区实行分区域管理。
> 禁止养犬区是指机关办公区、医院、幼儿园、学校教学区、学生宿舍区、单位员工共同居住的集体宿舍区，以及由市公安机关划定并报市人民政府批准后向社会公布的其他禁止养犬区域。
> 重点管理区是指本市建成区以及由市公安机关划定并报市人民政府批准后向社会公布的其他区域。
> 一般管理区是指禁止养犬区和重点管理区以外的区域。

[第 10 条 · 增划区域的审批公布程序 · 查看 Lean 形式化](海口市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增划区域的审批公布程序。由市公安机关划定并报市政府批准后向社会公布 -/
def additionalZoneDulyDesignated (policeDesignation governmentApproval announcedAfterApproval : Bool) : Bool :=
  policeDesignation && governmentApproval && announcedAfterApproval

theorem additionalZoneDulyDesignatedExamples : additionalZoneDulyDesignated true true true = true ∧ additionalZoneDulyDesignated true false true = false := by decide

example : additionalZoneDulyDesignated true true true = true := by decide
example : additionalZoneDulyDesignated true false true = false := by decide
```

</details>

> 第十一条　禁止养犬区不得饲养、繁殖、携带、经营任何犬只。盲人、肢体重残人士等携带导盲犬等扶助犬的除外。

[第 11 条 · 扶助犬例外 · 查看 Lean 形式化](海口市养犬管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扶助犬例外。符合条件人士携带扶助犬适用例外 -/
def carryingExceptionApplies (eligiblePerson assistanceDog : Bool) : Bool :=
  eligiblePerson && assistanceDog

theorem carryingExceptionAppliesExamples : carryingExceptionApplies true true = true ∧ carryingExceptionApplies true false = false := by decide

example : carryingExceptionApplies true true = true := by decide
example : carryingExceptionApplies true false = false := by decide
```

</details>

> 第十二条　重点管理区实行犬只狂犬病强制免疫和养犬登记制度。
> 重点管理区内每户限养一只,超出限养数量的犬只不予办理登记。
> 重点管理区内不得饲养、繁殖、携带、经营禁养犬只。禁养犬只名录由市公安机关会同市农业农村部门确定，报市人民政府批准后向社会公布。盲人、肢体重残人士等饲养、携带导盲犬等扶助犬的除外。

[第 12 条 · 重点管理区限养登记 · 查看 Lean 形式化](海口市养犬管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区限养登记。超出每户一只限养数量的犬只不予登记 -/
def withinHouseholdLimit (dogCount : Nat) : Bool := decide (dogCount ≤ 1)

theorem householdDogLimitBoundary :
    withinHouseholdLimit 1 = true ∧ withinHouseholdLimit 2 = false := by decide

example : withinHouseholdLimit 1 = true := by decide
example : withinHouseholdLimit 2 = false := by decide
```

</details>

> 第十三条　一般管理区实行犬只狂犬病强制免疫制度。未经狂犬病免疫的犬只，不得饲养。

[第 13 条 · 一般管理区饲养资格 · 查看 Lean 形式化](海口市养犬管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区饲养资格。一般管理区内饲养应满足免疫条件 -/
def meetsGeneralZoneKeepingRequirement (generalZone immunized : Bool) : Bool :=
  generalZone && immunized

theorem meetsGeneralZoneKeepingRequirementExamples : meetsGeneralZoneKeepingRequirement true true = true ∧ meetsGeneralZoneKeepingRequirement true false = false := by decide

example : meetsGeneralZoneKeepingRequirement true true = true := by decide
example : meetsGeneralZoneKeepingRequirement true false = false := by decide
```

</details>

> 第十五条　养犬人应当在犬只出生满九十日起十五日内，携带犬只至农业农村部门设置或者委托的免疫点注射狂犬病疫苗，取得犬类免疫证明；已取得犬类免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只进行免疫。

[第 15 条 · 免疫证明续期时序 · 查看 Lean 形式化](海口市养犬管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明续期时序。已取得免疫证明的养犬人应在有效期届满前再次免疫 -/
def certificateRenewalTimely (hasCertificate renewedBeforeExpiry : Bool) : Bool :=
  hasCertificate && renewedBeforeExpiry

theorem certificateRenewalTimelyExamples : certificateRenewalTimely true true = true ∧ certificateRenewalTimely true false = false := by decide

example : certificateRenewalTimely true true = true := by decide
example : certificateRenewalTimely true false = false := by decide
```

</details>

> 第十七条　养犬登记遵循便民原则，公安机关应当利用在线政务服务平台为办理养犬登记、延续、变更、注销等手续提供便利，并会同农业农村部门实行免疫、登记的一站式便捷服务。

[第 17 条 · 政务服务方式 · 查看 Lean 形式化](海口市养犬管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政务服务方式。公安机关提供在线平台便利，并会同农业农村部门提供一站式服务 -/
def dogRegistrationConvenience (onlinePlatform jointOneStopService : Bool) : Bool :=
  onlinePlatform && jointOneStopService

theorem dogRegistrationConvenienceExamples : dogRegistrationConvenience true true = true ∧ dogRegistrationConvenience true false = false := by decide

example : dogRegistrationConvenience true true = true := by decide
example : dogRegistrationConvenience true false = false := by decide
```

</details>

> 第十九条　个人申请养犬登记，应当携犬到公安机关办理，并提供以下材料：
> （一）有效的犬类免疫证明；
> （二）犬只近期正面、侧身彩色照片；
> （三）养犬人身份证明；
> （四）养犬人住所证明。
> 盲人、肢体重残人士等申请办理饲养导盲犬等扶助犬登记的，还应当提供公安机关要求提供的其他材料。

[第 19 条 · 个人登记基础材料 · 查看 Lean 形式化](海口市养犬管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人登记基础材料。携犬到公安机关并提供有效证明、照片、身份证明及住所证明 -/
def personalRegistrationMaterialsComplete (dogPresented certificate photos identity addressProof : Bool) : Bool :=
  dogPresented && certificate && photos && identity && addressProof

theorem personalRegistrationMaterialsCompleteExamples : personalRegistrationMaterialsComplete true true true true true = true ∧ personalRegistrationMaterialsComplete true true true true false = false := by decide

example : personalRegistrationMaterialsComplete true true true true true = true := by decide
example : personalRegistrationMaterialsComplete true true true true false = false := by decide
```

</details>

> 第二十二条　禁止冒用、伪造、变造、买卖与养犬和从事犬只经营活动相关的证件、证明。
> 以伪造、变造的犬类检疫合格证明、犬类免疫证明或者其他方式骗取公安机关作出的养犬登记无效。

[第 22 条 · 骗取登记效力 · 查看 Lean 形式化](海口市养犬管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骗取登记效力。以欺骗方式取得公安机关所作养犬登记无效 -/
def registrationInvalidForFraud (registrationIssued fraudulentAcquisition : Bool) : Bool :=
  registrationIssued && fraudulentAcquisition

theorem registrationInvalidForFraudExamples : registrationInvalidForFraud true true = true ∧ registrationInvalidForFraud true false = false := by decide

example : registrationInvalidForFraud true true = true := by decide
example : registrationInvalidForFraud true false = false := by decide
```

</details>

> 第二十三条　养犬登记证有效期为一年。期满需要继续养犬的，养犬人应当在有效期届满前三十日内持养犬登记证、有效的犬类免疫证明以及公安机关要求提供的其他材料办理养犬登记延续手续。
> 养犬人及其饲养犬只的客观情况发生变化，已不符合养犬条件或者养犬登记要求的，公安机关不予办理养犬登记延续手续，并注销其养犬登记，收回智能犬牌。

[第 23 条 · 续办拒绝与注销条件 · 查看 Lean 形式化](海口市养犬管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 续办拒绝与注销条件。客观情况变化导致不符合养犬条件或登记要求的，不予延续并注销登记 -/
def renewalDeniedForChangedCircumstances (circumstancesChanged keepingEligible registrationEligible : Bool) : Bool :=
  circumstancesChanged && (!keepingEligible || !registrationEligible)

theorem renewalDeniedForChangedCircumstancesExamples : renewalDeniedForChangedCircumstances true true false = true ∧ renewalDeniedForChangedCircumstances true true true = false := by decide

example : renewalDeniedForChangedCircumstances true true false = true := by decide
example : renewalDeniedForChangedCircumstances true true true = false := by decide
```

</details>

> 第二十六条　公安机关应当建立养犬管理电子档案，记载下列信息：
> （一）养犬人姓名、住址、联系方式、照片；
> （二）犬只的品种、性别、出生时间、主要体貌特征和照片；
> （三）养犬登记证、智能犬牌和电子识别标识的编号，及其发放、换发、补发、补植等情况；
> （四）养犬登记延续、变更、注销等情况；
> （五）犬只检疫、免疫情况；
> （六）犬只绝育情况；
> （七）养犬人因违法养犬行为受到的行政处罚记录；
> （八）犬只伤人记录；
> （九）需要记载的其他信息。
> 公安机关应当与农业农村、综合行政执法等部门实现犬只登记、免疫和监管等信息的共享，为社会公众提供相关管理和服务信息。

[第 26 条 · 电子档案及部门共享 · 查看 Lean 形式化](海口市养犬管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子档案及部门共享。公安机关应建电子档案并与农业农村、综合行政执法等部门共享相关信息 -/
def recordsAndSharingComplete (electronicRecords interdepartmentalSharing : Bool) : Bool :=
  electronicRecords && interdepartmentalSharing

theorem recordsAndSharingCompleteExamples : recordsAndSharingComplete true true = true ∧ recordsAndSharingComplete true false = false := by decide

example : recordsAndSharingComplete true true = true := by decide
example : recordsAndSharingComplete true false = false := by decide
```

</details>

> 第三十七条　任何单位和个人发现犬只患有或者疑似患有狂犬病等犬类疫病的，应当立即向农业农村部门或者动物疫病预防控制机构报告；发现人员患有或者疑似患有狂犬病等人畜共患传染性疫病的，应当立即向卫生健康部门或者疾病预防控制机构报告。
> 接到报告的单位应当会同公安机关按照有关法律、法规的规定采取处理措施，防止疫情扩散。

[第 37 条 · 疑似犬病报告受理机关 · 查看 Lean 形式化](海口市养犬管理条例.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 疑似犬病报告受理机关。犬类疫病报告可以向农业农村部门或动物疫病预防控制机构提交 -/
def dogReportRecipient (agriculturalAuthority animalDiseaseControlAgency : Bool) : Bool :=
  agriculturalAuthority || animalDiseaseControlAgency

theorem dogReportRecipientExamples : dogReportRecipient false true = true ∧ dogReportRecipient false false = false := by decide

example : dogReportRecipient false true = true := by decide
example : dogReportRecipient false false = false := by decide
```

</details>

> 第四十条　违反本条例规定，在重点管理区内饲养犬只超过限养数量的，由公安机关责令限期改正，给予警告；逾期不改正的，没收超养犬只，每超养一只并处二千元的罚款。

[第 40 条 · 逾期不改正罚款 · 查看 Lean 形式化](海口市养犬管理条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改正罚款。在重点管理区超限饲养且逾期未改正，每超养一只并处罚款二千元 -/
def lateExcessFine (excessDogs : Nat) (uncorrectedAfterDeadline : Bool) : Nat :=
  if uncorrectedAfterDeadline then excessDogs * 2000 else 0

theorem lateExcessFineTest :
    lateExcessFine 2 true = 4000 ∧ lateExcessFine 2 false = 0 := by decide

example : lateExcessFine 2 true = 4000 := by decide
example : lateExcessFine 2 false = 0 := by decide
```

</details>

> 第四十二条　违反本条例规定，养犬人未对犬只进行狂犬病免疫或者无有效犬类免疫证明的，由农业农村部门依照动物防疫法律、法规的规定进行处罚。

[第 42 条 · 处罚主管部门条件 · 查看 Lean 形式化](海口市养犬管理条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚主管部门条件。未免疫或无有效免疫证明时，由农业农村部门依有关规定处罚 -/
def agriculturalAuthorityPenaltyReferral (immunized validCertificate : Bool) : Bool :=
  !immunized || !validCertificate

theorem agriculturalAuthorityPenaltyReferralExamples : agriculturalAuthorityPenaltyReferral true false = true ∧ agriculturalAuthorityPenaltyReferral true true = false := by decide

example : agriculturalAuthorityPenaltyReferral true false = true := by decide
example : agriculturalAuthorityPenaltyReferral true true = false := by decide
```

</details>

> 第五十一条　违法行为人未按照本条例规定履行行政处罚决定的，有关部门可以将其违法信息录入本市公共信用信息服务平台。

[第 51 条 · 信用信息平台记录 · 查看 Lean 形式化](海口市养犬管理条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用信息平台记录。未履行依条例作出的行政处罚决定时，有关部门可录入违法信息 -/
def creditEntryAuthorized (decisionUnderOrdinance performed : Bool) : Bool :=
  decisionUnderOrdinance && !performed

theorem creditEntryAuthorizedExamples : creditEntryAuthorized true false = true ∧ creditEntryAuthorized true true = false := by decide

example : creditEntryAuthorized true false = true := by decide
example : creditEntryAuthorized true true = false := by decide
```

</details>

> 第五十四条　本条例自2021年1月1日起施行，2008年2月9日海口市第十四届人民代表大会常务委员会第十一次会议通过的《海口市城市养犬管理条例》同时废止。

[第 54 条 · 何时开始施行 · 查看 Lean 形式化](海口市养犬管理条例.lean#L231)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。自2021年1月1日起施行且原条例同日废止，日期以年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def dogOrdinanceCommencement (date : Nat) : Bool := decide (20210101 ≤ date)

theorem dogOrdinanceCommencementBoundary : dogOrdinanceCommencement 20210101 = true ∧ dogOrdinanceCommencement 20201231 = false := by decide

example : dogOrdinanceCommencement 20210101 = true := by decide
example : dogOrdinanceCommencement 20201231 = false := by decide
```

</details>

### [海口市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3)

索引公布日 2024-08-12，施行日 2024-08-12。

> 第十六条　经省人民政府依法核定，海口骑楼建筑街区和府城传统建筑街区为历史文化街区。
> 海口骑楼建筑街区位于长堤路以南，龙华路以东，和平路以西，解放西路和文明中路以北，主要是得胜沙路、博爱路、中山路、新华路、长堤路等老街。府城传统建筑街区范围是以文庄路、忠介路为东西轴线，中山路为南北轴线组成的错位“十”字型街道，主要是北胜街、绣衣坊、马鞍街、达士巷、鼓楼街、忠介路、福地巷等街道。

[第 16 条 · 明列街区与范围描述 · 查看 Lean 形式化](海口市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明列街区与范围描述。记录省政府核定的两处街区，以及各自明列的地理描述。 -/
def listedHistoricDistrict (name : String) : Bool :=
  name == "海口骑楼建筑街区" || name == "府城传统建筑街区"

def districtGeography (name : String) : Option (List String × List String) :=
  if name == "海口骑楼建筑街区" then
    some (["长堤路以南", "龙华路以东", "和平路以西", "解放西路和文明中路以北"],
      ["得胜沙路", "博爱路", "中山路", "新华路", "长堤路"])
  else if name == "府城传统建筑街区" then
    some (["文庄路与忠介路为东西轴线", "中山路为南北轴线", "错位十字型街道"],
      ["北胜街", "绣衣坊", "马鞍街", "达士巷", "鼓楼街", "忠介路", "福地巷"])
  else none

theorem fucheng_is_listed : listedHistoricDistrict "府城传统建筑街区" = true := by decide

example : ((districtGeography "海口骑楼建筑街区").map (fun g => g.1.length)) = some 4 := by decide
example : districtGeography "其他街区" = none := by decide
```

</details>

> 第四十条　对非物质文化遗产的保护工作，贯彻“保护为主、抢救第一、合理利用、传承发展”的方针，坚持真实性和整体性的保护原则。

[第 40 条 · 非物质文化遗产保护方针及原则 · 查看 Lean 形式化](海口市历史文化名城保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护方针及原则。以布尔输入记录保护工作是否落实各项方针和原则。 -/
def observesHeritageRequirements (protection rescue rationalUse transmission authenticity integrity : Bool) : Bool :=
  protection && rescue && rationalUse && transmission && authenticity && integrity

theorem lack_of_integrity_fails (p r u t a : Bool) :
    observesHeritageRequirements p r u t a false = false := by
  simp [observesHeritageRequirements]

example : observesHeritageRequirements true true true true true true = true := rfl
example : observesHeritageRequirements true true true true false true = false := rfl
```

</details>

### [海口市古树名木保护管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1)

索引公布日 2007-01-06。

> 第十四条　禁止下列损害、破坏古树名木、古树后续资源及其附属设施的行为：
> （一）在划定的保护范围内修建建筑物或构筑物、挖坑取土、敷设管线、硬化地面、堆放杂物、使用明火、倾倒或排放有毒有害废渣废液废气；
> （二）挖根折枝、攀树摘果、剥损树皮；
> （三）借用树干作支撑物或固定物或在树上刻画、敲钉、悬挂物品、缠绕绳索、架设电线；
> （四）擅自移动或者破坏标志牌；
> （五）损坏古树名木及古树后续资源的支撑、围栏、避雷针、排水沟等相关保护设施；
> （六）其他损害和破坏古树名木、古树后续资源及其附属设施的行为。

[第 14 条 · 保护对象及禁止行为 · 查看 Lean 形式化](海口市古树名木保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护对象及禁止行为。对属于本条保护对象的行为，前述保护范围内项目限于划定区域；其余依所列行为认定。 -/
inductive ProtectedTreeConduct where
  | construction | soilRemoval | pipeline | paving | storage | openFlame | harmfulDischarge
  | directTreeHarm | useOfTree | unauthorizedSignMove | signDamage | facilityDamage | otherDamage | unrelated

def prohibitedTreeConduct (protectedTarget inZone : Bool) (conduct : ProtectedTreeConduct) : Bool :=
  protectedTarget && (match conduct with
    | .construction | .soilRemoval | .pipeline | .paving | .storage | .openFlame | .harmfulDischarge => inZone
    | .unrelated => false
    | _ => true)

theorem construction_in_zone_prohibited :
    prohibitedTreeConduct true true .construction = true := rfl

example : prohibitedTreeConduct true false .facilityDamage = true := rfl
example : prohibitedTreeConduct true false .construction = false := rfl
```

</details>

### [海口市噪声污染防治办法](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7)

索引公布日 2024-12-06，施行日 2025-02-01。

> 第十一条　生态环境行政主管部门会同公安机关根据声环境保护的需要，依法划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。

[第 11 条 · 声环境保护所需的机动车禁行和声响装置禁用管理 · 查看 Lean 形式化](海口市噪声污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 声环境保护所需的机动车禁行和声响装置禁用管理。生态环境行政主管部门会同公安机关依法划定禁行和禁用的路段、时间并公告，依法设置相关标志及标线由公安机关交通管理部门负责。 -/
def noiseControlProcedureComplete
    (jointLawfulDesignation publicNotice trafficPoliceSigns trafficPoliceMarkings : Bool) :
    Bool :=
  jointLawfulDesignation && publicNotice && trafficPoliceSigns && trafficPoliceMarkings

theorem noise_control_requires_public_notice
    (designation signs markings : Bool) :
    noiseControlProcedureComplete designation false signs markings = false := by
  simp [noiseControlProcedureComplete]

example : noiseControlProcedureComplete true true true true = true := rfl
example : noiseControlProcedureComplete true true true false = false := rfl
```

</details>

### [海口市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f)

索引公布日 2011-06-08。

> 第十五条　海口市城市总体规划和主城区以外的镇总体规划的强制性内容应当包括：规划区范围，规划区内建设用地规模，基础设施和公共服务设施用地，水源地、水系、基本农田和绿化用地，环境保护、自然与历史文化遗产保护以及综合防灾减灾设施用地等。

[第 15 条 · 总体规划强制性内容 · 查看 Lean 形式化](海口市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总体规划强制性内容。城市总体规划及主城区外镇总体规划至少涵盖条文明列的内容。 -/
structure GeneralPlanContents where
  zone : Bool
  constructionScale : Bool
  infrastructureLand : Bool
  publicServicesLand : Bool
  waterSources : Bool
  waterSystems : Bool
  basicFarmland : Bool
  greenLand : Bool
  environmentalProtection : Bool
  naturalHeritage : Bool
  culturalHeritage : Bool
  disasterFacilityLand : Bool

def hasRequiredGeneralPlanContents (p : GeneralPlanContents) : Bool :=
  p.zone && p.constructionScale && p.infrastructureLand && p.publicServicesLand &&
  p.waterSources && p.waterSystems && p.basicFarmland && p.greenLand &&
  p.environmentalProtection && p.naturalHeritage && p.culturalHeritage && p.disasterFacilityLand

theorem missing_farmland_incomplete (p : GeneralPlanContents) (h : p.basicFarmland = false) :
    hasRequiredGeneralPlanContents p = false := by
  simp [hasRequiredGeneralPlanContents, h]

example : hasRequiredGeneralPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : hasRequiredGeneralPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true,false⟩ = false := rfl
```

</details>

> 第二十一条　修建性详细规划应当包括以下内容：建设条件分析及综合技术论证；建筑、道路和绿地等的空间布局和景观规划设计，布置总平面图；根据交通影响分析，提出交通组织方案和设计；市政工程管线规划设计和管线综合；竖向规划设计；估算工程量、搬迁量和总造价，分析投资效益。

[第 21 条 · 修建性详细规划内容 · 查看 Lean 形式化](海口市城乡规划条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修建性详细规划内容。依条例明列事项检查详细规划文件的内容齐备性。 -/
structure DetailedPlanContents where
  conditions : Bool
  technicalAssessment : Bool
  layoutAndLandscape : Bool
  siteDrawing : Bool
  trafficBasedDesign : Bool
  utilityPlanAndCoordination : Bool
  verticalDesign : Bool
  workEstimate : Bool
  relocationEstimate : Bool
  costEstimate : Bool
  benefitAnalysis : Bool

def hasRequiredDetailedPlanContents (p : DetailedPlanContents) : Bool :=
  p.conditions && p.technicalAssessment && p.layoutAndLandscape && p.siteDrawing &&
  p.trafficBasedDesign && p.utilityPlanAndCoordination && p.verticalDesign &&
  p.workEstimate && p.relocationEstimate && p.costEstimate && p.benefitAnalysis

theorem missing_site_drawing_incomplete (p : DetailedPlanContents) (h : p.siteDrawing = false) :
    hasRequiredDetailedPlanContents p = false := by
  simp [hasRequiredDetailedPlanContents, h]

example : hasRequiredDetailedPlanContents
    ⟨true,true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : hasRequiredDetailedPlanContents
    ⟨true,true,true,true,true,true,true,true,false,true,true⟩ = false := rfl
```

</details>

### [海口市城市供水排水节约用水管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb)

索引公布日 2018-12-10，施行日 2018-12-10。

> 第二十九条　城市供水实行一户一表，分类计量，推行水表出户或使用智能水表。\
> 进户注册水表应当按规定定期校验，其正常检修、更换，由城市供水企业负责。因注册水表发生故障或者其他原因无法抄表计量的，按用户前三个月平均月用水量计量；因用户原因造成水表损坏无法抄表计量的，城市供水企业按用户前三个月平均月用水量的二倍计量。\

[第 29 条 · 注册水表无法抄表时的计量 · 查看 Lean 形式化](海口市城市供水排水节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注册水表无法抄表时的计量。无法抄表时，依前三个月平均月用水量计量；因用户造成水表损坏而无法抄表的，按该平均值的二倍计量。 -/
def estimatedWaterUsage (canRead userCausedDamage : Bool) (monthlyAverage : Nat) : Option Nat :=
  if canRead then none
  else if userCausedDamage then some (2 * monthlyAverage)
  else some monthlyAverage

theorem readableMeterUsesNoEstimate (userCausedDamage : Bool) (monthlyAverage : Nat) :
    estimatedWaterUsage true userCausedDamage monthlyAverage = none := rfl

example : estimatedWaterUsage false false 15 = some 15 := by decide
example : estimatedWaterUsage false true 15 = some 30 := by decide
example : estimatedWaterUsage true false 15 ≠ some 15 := by decide
```

</details>

> 第四十八条　排水许可证有效期为五年，排水户需要延长排水许可证有效期的，应当在期满三十日前申请续期。\
> 在排水许可证有效期内需要变更排水许可内容的，应当依法重新申请领取排水许可证。\

[第 48 条 · 排水许可证续期及许可内容变更 · 查看 Lean 形式化](海口市城市供水排水节约用水管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水许可证续期及许可内容变更。届满前至少三十日申请续期。有效期内需变更许可内容的，应当重新申请领取许可证。 -/
def timelyDrainageRenewal (daysBeforeExpiry : Nat) : Prop :=
  30 ≤ daysBeforeExpiry

def mustReapplyForDrainagePermit (permitInForce changeNeeded : Bool) : Bool :=
  permitInForce && changeNeeded

theorem renewalAtThirtyDaysIsTimely : timelyDrainageRenewal 30 := by
  unfold timelyDrainageRenewal
  decide

example : ¬ timelyDrainageRenewal 29 := by
  unfold timelyDrainageRenewal
  decide
example : mustReapplyForDrainagePermit true true = true := by decide
example : mustReapplyForDrainagePermit true false = false := by decide
```

</details>

### [海口市城市环境卫生管理办法](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f)

索引公布日 2018-12-10，施行日 2018-12-10。

> 第一条　为加强本市城市环境卫生管理，维护城市的整洁，保障人体健康，根据国家有关法律、法规的规定，结合本市实际，制定本办法。\

[第 1 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。制定考虑本市实际和国家法律法规，目的包括加强管理、维护整洁和保障健康 -/
def sanitationPurposeAndBasis (nationalBasis localCircumstances management cleanliness health : Bool) : Bool := nationalBasis && localCircumstances && management && cleanliness && health

theorem sanitationPurposeAndBasisDecision (nationalBasis localCircumstances management cleanliness health : Bool) :
    sanitationPurposeAndBasis nationalBasis localCircumstances management cleanliness health = (nationalBasis && localCircumstances && management && cleanliness && health) := rfl

example : sanitationPurposeAndBasis true true true true true = true := by decide
example : sanitationPurposeAndBasis true false true true true = false := by decide
```

</details>

> 第二条　本办法适用于本市城市建成区范围内所有单位、居民和过往人员。\

[第 2 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。适用对象为城市建成区内的单位、居民及过往人员 -/
def coveredBySanitationMeasures (inBuiltUpArea unit resident passerby : Bool) : Bool := inBuiltUpArea && (unit || resident || passerby)

theorem coveredBySanitationMeasuresDecision (inBuiltUpArea unit resident passerby : Bool) :
    coveredBySanitationMeasures inBuiltUpArea unit resident passerby = (inBuiltUpArea && (unit || resident || passerby)) := rfl

example : coveredBySanitationMeasures true false false true = true := by decide
example : coveredBySanitationMeasures false true true true = false := by decide
```

</details>

> 第三条　城市环境卫生管理工作，实行统一领导、分级负责和社会监督相结合的原则。\

[第 3 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。管理兼采统一领导、分级负责、社会监督 -/
def sanitationPrinciples (unified leadershipByLevel publicOversight : Bool) : Bool := unified && leadershipByLevel && publicOversight

theorem sanitationPrinciplesDecision (unified leadershipByLevel publicOversight : Bool) :
    sanitationPrinciples unified leadershipByLevel publicOversight = (unified && leadershipByLevel && publicOversight) := rfl

example : sanitationPrinciples true true true = true := by decide
example : sanitationPrinciples true true false = false := by decide
```

</details>

> 第五条　市环境卫生行政管理部门是本市环境卫生工作的主管部门。\
> 区人民政府的环境卫生行政管理部门负责本行政区域的环境卫生工作。\
> 各单位必须服从所在区环境卫生行政管理部门对环境卫生的管理，搞好本单位的环境卫生工作。\
> 市、区人民政府规划、公安、工商、园林、城建、房管、城管、卫生、环保等行政管理部门，根据各自的职责协助管理城市环境卫生。\

[第 5 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。单位须服从所在区管理并搞好本单位环卫 -/
def unitSanitationDuty (followsDistrictManagement maintainsOwnSanitation : Bool) : Bool := followsDistrictManagement && maintainsOwnSanitation

theorem unitSanitationDutyDecision (followsDistrictManagement maintainsOwnSanitation : Bool) :
    unitSanitationDuty followsDistrictManagement maintainsOwnSanitation = (followsDistrictManagement && maintainsOwnSanitation) := rfl

example : unitSanitationDuty true true = true := by decide
example : unitSanitationDuty true false = false := by decide
```

</details>

> 第六条　任何单位和个人应当维护环境卫生，尊重环境卫生工作人员的劳动，不得阻碍环境卫生工作人员履行公务。\

[第 6 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。维护环境卫生、尊重环卫劳动且不得阻碍环卫公务 -/
def publicSanitationDuty (maintainsSanitation respectsLabor obstructsDuty : Bool) : Bool := maintainsSanitation && respectsLabor && !obstructsDuty

theorem publicSanitationDutyDecision (maintainsSanitation respectsLabor obstructsDuty : Bool) :
    publicSanitationDuty maintainsSanitation respectsLabor obstructsDuty = (maintainsSanitation && respectsLabor && !obstructsDuty) := rfl

example : publicSanitationDuty true true false = true := by decide
example : publicSanitationDuty true true true = false := by decide
```

</details>

> 第八条　市、区人民政府城市环境卫生专业队伍负责主要街道、广场、桥梁以及公共厕所、公共垃圾容器等的清扫保洁工作。\
> 居民区、街巷、开发区由街道办事处、居民委员会以及开发区物业管理部门组织专人分片负责清扫保洁。\
> 机场、车站、码头、公园、文化娱乐活动中心等公共场所，由各自管理部门负责清扫保洁。\
> 集贸市场由其管理单位负责清扫保洁。
> 各种摊点，由从业者负责清扫保洁。\
> 机关、团体、部队、企事业单位、个体经营户和住户应执行门前卫生、绿化、秩序责任制，搞好责任区内的清洁卫生，积极参加消灭蚊蝇孳生地等环境卫生活动。并对门前乱吐、乱丢、乱贴、乱摆卖等行为进行批评监督。\
> 在城市建成区水域行驶或者停泊的各类船舶应当依照港口卫生管理有关规定处理船上的垃圾、粪便。城市建成区的海域（包括滩涂）、江河、湖泊、排洪沟等水体的保洁，由市环境卫生行政管理部门负责。\

[第 8 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。环卫专业队伍负责主要街道、广场、桥梁、公共厕所及公共垃圾容器的清扫保洁 -/
def professionalCrewCleaning (mainStreet square bridge publicToilet publicWasteContainer : Bool) : Bool := mainStreet || square || bridge || publicToilet || publicWasteContainer

theorem professionalCrewCleaningDecision (mainStreet square bridge publicToilet publicWasteContainer : Bool) :
    professionalCrewCleaning mainStreet square bridge publicToilet publicWasteContainer = (mainStreet || square || bridge || publicToilet || publicWasteContainer) := rfl

example : professionalCrewCleaning false false true false false = true := by decide
example : professionalCrewCleaning false false false false false = false := by decide
```

</details>

> 第十一条　市、区环境卫生行政管理部门应当及时清运城市生活垃圾和公共厕所的粪便。街道、人行道、小巷和公共厕所应当在每日七时前普遍清扫一次，专人巡回保洁。对公共厕所定时冲洗，经常保持清洁。
> 违反前款规定，责令限期改正；逾期不改正的，对负责清扫保洁的单位或者责任人处二百元以上五百元以下的罚款。\

[第 11 条 · 定量条件 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定量条件。经责令限期改正且逾期未改正，处二百至五百元罚款，指示值一表示该前提成立 -/
def sanitationCorrectionFine (overdueUncorrected amount : Nat) : Prop := overdueUncorrected = 1 ∧ 200 ≤ amount ∧ amount ≤ 500

theorem sanitationCorrectionFineConditions (overdueUncorrected amount : Nat) :
    sanitationCorrectionFine overdueUncorrected amount ↔ overdueUncorrected = 1 ∧ 200 ≤ amount ∧ amount ≤ 500 := Iff.rfl

example : sanitationCorrectionFine 1 500 := by unfold sanitationCorrectionFine; decide
example : ¬ sanitationCorrectionFine 0 500 := by unfold sanitationCorrectionFine; decide
```

</details>

> 第十二条　进入城市建成区的各种陆路交通工具，应当保持整洁，装载物不得沿途洒漏，污染街道。\
> 违反前款规定的，依照《[中华人民共和国固体废物污染环境防治法](javascript:SLC(56444,0))》的有关规定予以处罚。\

[第 12 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。在建成区内，陆路交通工具须保持整洁，装载物不得沿途洒漏污染街道 -/
def roadVehicleSanitation (inBuiltUpArea clean spilledPollutingLoad : Bool) : Bool := !inBuiltUpArea || (clean && !spilledPollutingLoad)

theorem roadVehicleSanitationDecision (inBuiltUpArea clean spilledPollutingLoad : Bool) :
    roadVehicleSanitation inBuiltUpArea clean spilledPollutingLoad = (!inBuiltUpArea || (clean && !spilledPollutingLoad)) := rfl

example : roadVehicleSanitation true true false = true := by decide
example : roadVehicleSanitation true true true = false := by decide
```

</details>

> 第十四条　清疏沟渠和下水道的污泥必须当日清运。\
> 违反前款规定，责令清运，并处二百元以上一千元以下的罚款。\

[第 14 条 · 定量条件 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定量条件。沟渠和下水道清疏污泥当天未清运时责令清运并罚二百至一千元 -/
def delayedSludgeFine (daysAfterDredging amount : Nat) : Prop := 0 < daysAfterDredging ∧ 200 ≤ amount ∧ amount ≤ 1000

theorem delayedSludgeFineConditions (daysAfterDredging amount : Nat) :
    delayedSludgeFine daysAfterDredging amount ↔ 0 < daysAfterDredging ∧ 200 ≤ amount ∧ amount ≤ 1000 := Iff.rfl

example : delayedSludgeFine 1 200 := by unfold delayedSludgeFine; decide
example : ¬ delayedSludgeFine 0 200 := by unfold delayedSludgeFine; decide
```

</details>

> 第十五条　农贸市场、工业品市场和夜市必须建立卫生制度，设专人清扫场地，营业产生的垃圾须当日清运，不准堆积或者倒入居民生活垃圾桶内。\
> 违反前款规定，责令责任单位或者直接负责人清扫干净，并处一百元以上五百元以下罚款。\

[第 15 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。市场应有卫生制度、专人清扫、当日清运营业垃圾，并不得堆积或倒入居民生活垃圾桶 -/
def marketSanitation (policy designatedCleaner sameDay hauledIntoResidentialBin piledUp : Bool) : Bool := policy && designatedCleaner && sameDay && !hauledIntoResidentialBin && !piledUp

theorem marketSanitationDecision (policy designatedCleaner sameDay hauledIntoResidentialBin piledUp : Bool) :
    marketSanitation policy designatedCleaner sameDay hauledIntoResidentialBin piledUp = (policy && designatedCleaner && sameDay && !hauledIntoResidentialBin && !piledUp) := rfl

example : marketSanitation true true true false false = true := by decide
example : marketSanitation true true true true false = false := by decide
```

</details>

> 第十六条　下水道、沙井口、污水沟等设施应当保持完好畅通。禁止任何单位和住户将污水排放到道路上。\
> 污水沟等设施有损坏或者堵塞的，主管部门或者业权人必须及时修复和疏浚。将污水排放到道路上的，依照《[中华人民共和国固体废物污染环境防治法](javascript:SLC(56444,0))》的有关规定予以处罚。\

[第 16 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。排水设施损坏或堵塞，主管部门或业权人须及时修复、疏浚 -/
def drainageRepairRequired (damaged blocked : Bool) : Bool := damaged || blocked

theorem drainageRepairRequiredDecision (damaged blocked : Bool) :
    drainageRepairRequired damaged blocked = (damaged || blocked) := rfl

example : drainageRepairRequired false true = true := by decide
example : drainageRepairRequired false false = false := by decide
```

</details>

> 第十八条　城市环境卫生设施工程竣工后，建设单位应当依法组织竣工验收，并在竣工验收后三个月内，依法向市建设和环境卫生行政管理部门报送建设工程项目档案。未经验收或者验收不合格的，不得交付使用。\

[第 18 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L168)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。城市环境卫生工程须经验收合格方可交用 -/
def mayDeliverSanitationFacility (accepted passed : Bool) : Bool := accepted && passed

theorem mayDeliverSanitationFacilityDecision (accepted passed : Bool) :
    mayDeliverSanitationFacility accepted passed = (accepted && passed) := rfl

example : mayDeliverSanitationFacility true true = true := by decide
example : mayDeliverSanitationFacility true false = false := by decide
```

</details>

> 第十九条　垃圾堆放场或者填埋场、储粪池等，必须远离居民集中的生活区、交通要道、公共娱乐场所、食品厂和水源防护地带，并定期喷洒药物，防止蚊蝇孳生和污染环境。\

[第 19 条 · 垃圾及储粪设施避让范围 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L284)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 垃圾及储粪设施避让范围。堆放、填埋及储粪设施须远离所列生活区、交通要道、娱乐场所、食品厂及水源防护带 -/
def sanitationFacilitySitingRestrictions (coveredWasteFacility denseResidentialArea majorRoad publicEntertainment foodFactory drinkingWaterBuffer : Bool) : Bool :=
  coveredWasteFacility && (denseResidentialArea || majorRoad || publicEntertainment || foodFactory || drinkingWaterBuffer)

theorem sanitationFacilitySitingRestrictionsBoundary :
    sanitationFacilitySitingRestrictions true true true true true true = true ∧ sanitationFacilitySitingRestrictions false true true true true true = false := by decide

example : sanitationFacilitySitingRestrictions true true true true true true = true := by decide
example : sanitationFacilitySitingRestrictions false true true true true true = false := by decide
```

</details>

> 第二十二条　任何单位和个人不得擅自拆除、迁移、毁损、停用公共环境卫生设施或者改变其用途。
> 违反前款规定的，责令恢复原状或者赔偿损失，处二千元以上二万元以下的罚款。\

[第 22 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。未经授权，禁止拆除、迁移、毁损、停用公共环卫设施或者改变其用途 -/
def unauthorizedFacilityInterference (authorized demolished moved damaged deactivated repurposed : Bool) : Bool := !authorized && (demolished || moved || damaged || deactivated || repurposed)

theorem unauthorizedFacilityInterferenceDecision (authorized demolished moved damaged deactivated repurposed : Bool) :
    unauthorizedFacilityInterference authorized demolished moved damaged deactivated repurposed = (!authorized && (demolished || moved || damaged || deactivated || repurposed)) := rfl

example : unauthorizedFacilityInterference false false false false true false = true := by decide
example : unauthorizedFacilityInterference true false false false true false = false := by decide
```

</details>

> 第二十三条　产生城市生活垃圾的单位和个人，应当按照城市人民政府确定的生活垃圾处理费收费标准和有关规定缴纳城市生活垃圾处理费。
> 违反前款规定的，责令限期改正，逾期不改正的，对单位处应交城市生活垃圾处理费三倍以下且不超过三万元的罚款；对个人处应交城市生活垃圾处理费三倍以下且不超过一千元的罚款。\

[第 23 条 · 定量条件 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L195)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定量条件。逾期不改正罚款不得超应缴费三倍，并同时受单位三万元、个人一千元的上限约束，单位指示值一，个人零 -/
def overdueSanitationFeeFine (overdueUncorrected unit fee amount : Nat) : Prop := overdueUncorrected = 1 ∧ (unit = 0 ∨ unit = 1) ∧ amount ≤ 3 * fee ∧ amount ≤ (if unit = 1 then 30000 else 1000)

theorem overdueSanitationFeeFineConditions (overdueUncorrected unit fee amount : Nat) :
    overdueSanitationFeeFine overdueUncorrected unit fee amount ↔ overdueUncorrected = 1 ∧ (unit = 0 ∨ unit = 1) ∧ amount ≤ 3 * fee ∧ amount ≤ (if unit = 1 then 30000 else 1000) := Iff.rfl

example : overdueSanitationFeeFine 1 1 20000 30000 := by unfold overdueSanitationFeeFine; decide
example : ¬ overdueSanitationFeeFine 1 0 20000 1001 := by unfold overdueSanitationFeeFine; decide
```

</details>

> 第二十四条　城市环境卫生行政管理部门设置卫生监察机构和监督电话、监督信箱，接受有关城市环境卫生管理事务的投诉、检举和控告，依法处理违反本办法的行为。\

[第 24 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L209)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。行政管理部门设卫生监察机构、监督电话和监督信箱 -/
def sanitationOversightChannels (inspectionBody hotline mailbox : Bool) : Bool := inspectionBody && hotline && mailbox

theorem sanitationOversightChannelsDecision (inspectionBody hotline mailbox : Bool) :
    sanitationOversightChannels inspectionBody hotline mailbox = (inspectionBody && hotline && mailbox) := rfl

example : sanitationOversightChannels true true true = true := by decide
example : sanitationOversightChannels true true false = false := by decide
```

</details>

> 第二十五条　本办法规定的行政处罚，由市、区环境卫生行政管理部门依法执行；根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。\

[第 25 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。市区环卫行政部门依法执行，处罚权已确定集中时依集中规定处理 -/
def sanitationDepartmentHandlesPenalty (isMunicipalOrDistrict alreadyCentralized : Bool) : Bool := isMunicipalOrDistrict && !alreadyCentralized

theorem sanitationDepartmentHandlesPenaltyDecision (isMunicipalOrDistrict alreadyCentralized : Bool) :
    sanitationDepartmentHandlesPenalty isMunicipalOrDistrict alreadyCentralized = (isMunicipalOrDistrict && !alreadyCentralized) := rfl

example : sanitationDepartmentHandlesPenalty true false = true := by decide
example : sanitationDepartmentHandlesPenalty true true = false := by decide
```

</details>

> 第二十七条　环境卫生管理人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管机关给予行政处分；构成犯罪的，由司法机关依法追究刑事责任。\

[第 27 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。环卫管理人员玩忽职守、滥用职权或徇私舞弊，由所在单位或上级主管机关处分 -/
def staffAdministrativeDiscipline (neglect abuse favoritism : Bool) : Bool := neglect || abuse || favoritism

theorem staffAdministrativeDisciplineDecision (neglect abuse favoritism : Bool) :
    staffAdministrativeDiscipline neglect abuse favoritism = (neglect || abuse || favoritism) := rfl

example : staffAdministrativeDiscipline false true false = true := by decide
example : staffAdministrativeDiscipline false false false = false := by decide
```

</details>

> 第二十八条　本办法的具体应用问题由海口市人民政府负责解释。\

[第 28 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。本办法的具体应用问题由海口市人民政府解释 -/
def mayInterpretApplication (haikouMunicipalGovernment specificApplicationIssue : Bool) : Bool := haikouMunicipalGovernment && specificApplicationIssue

theorem mayInterpretApplicationDecision (haikouMunicipalGovernment specificApplicationIssue : Bool) :
    mayInterpretApplication haikouMunicipalGovernment specificApplicationIssue = (haikouMunicipalGovernment && specificApplicationIssue) := rfl

example : mayInterpretApplication true true = true := by decide
example : mayInterpretApplication false true = false := by decide
```

</details>

> 第二十九条　本办法自公布之日起施行。

[第 29 条 · 定量条件 · 查看 Lean 形式化](海口市城市环境卫生管理办法.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定量条件。本办法从公布日开始施行 -/
def sanitationMeasuresEffective (publicationDay observedDay : Nat) : Prop := publicationDay ≤ observedDay

theorem sanitationMeasuresEffectiveConditions (publicationDay observedDay : Nat) :
    sanitationMeasuresEffective publicationDay observedDay ↔ publicationDay ≤ observedDay := Iff.rfl

example : sanitationMeasuresEffective 10 10 := by unfold sanitationMeasuresEffective; decide
example : ¬ sanitationMeasuresEffective 10 9 := by unfold sanitationMeasuresEffective; decide
```

</details>

### [海口市城市管理综合行政执法条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3)

索引公布日 2021-12-13，施行日 2021-12-13。

> 第一条　为规范城市管理综合行政执法行为，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》、《中华人民共和国行政强制法》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。根据有关法律法规并结合本地实际，制定条例以规范综合执法、促进依法行政并保护合法权益 -/
def enforcementOrdinancePurpose (statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights : Bool) : Bool := statutoryBasis && localCircumstances && regulatesEnforcement && lawfulAdministration && protectsRights

theorem enforcementOrdinancePurposeDecision (statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights : Bool) :
    enforcementOrdinancePurpose statutoryBasis localCircumstances regulatesEnforcement lawfulAdministration protectsRights = (statutoryBasis && localCircumstances && regulatesEnforcement && lawfulAdministration && protectsRights) := rfl

example : enforcementOrdinancePurpose true true true true true = true := by decide
example : enforcementOrdinancePurpose true true true true false = false := by decide
```

</details>

> 第四条　市城市管理综合行政执法部门（以下简称市综合执法部门）负责本条例的组织实施，统筹、协调、指导、监督、考核全市综合执法工作。
> 区城市管理综合行政执法部门（以下简称区综合执法部门）负责本辖区内综合执法工作，并可以根据省人民政府的有关规定和辖区工作需要在镇、街道派驻综合执法机构，履行综合执法的具体职责。

[第 4 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。区综合执法部门可根据省政府规定和辖区工作需要在镇街派驻执法机构 -/
def districtMayAssignEnforcementOffice (underProvincialRules districtWorkRequires townOrSubdistrict : Bool) : Bool := underProvincialRules && districtWorkRequires && townOrSubdistrict

theorem districtMayAssignEnforcementOfficeDecision (underProvincialRules districtWorkRequires townOrSubdistrict : Bool) :
    districtMayAssignEnforcementOffice underProvincialRules districtWorkRequires townOrSubdistrict = (underProvincialRules && districtWorkRequires && townOrSubdistrict) := rfl

example : districtMayAssignEnforcementOffice true true true = true := by decide
example : districtMayAssignEnforcementOffice true false true = false := by decide
```

</details>

> 第九条　鼓励社会公众参与城市管理，及时发现和报告各类城市管理违法行为，倡导城市管理志愿服务。

[第 9 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。鼓励公众参与城市管理、及时报告违法行为，倡导志愿服务 -/
def encouragedPublicParticipation (participates promptlyReports volunteers : Bool) : Bool := participates || promptlyReports || volunteers

theorem encouragedPublicParticipationDecision (participates promptlyReports volunteers : Bool) :
    encouragedPublicParticipation participates promptlyReports volunteers = (participates || promptlyReports || volunteers) := rfl

example : encouragedPublicParticipation false true false = true := by decide
example : encouragedPublicParticipation false false false = false := by decide
```

</details>

> 第十一条　在综合执法范围内的行政处罚权及相关的行政强制措施，有关行政管理部门不再行使；有关行政管理部门法定的其他行政管理和监督职责，应当继续履行。

[第 11 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。原主管部门继续履行综合执法权划转之外的法定管理及监督职责 -/
def departmentRetainsOtherLegalDuty (transferredEnforcementPower otherStatutoryDuty : Bool) : Bool := !transferredEnforcementPower && otherStatutoryDuty

theorem departmentRetainsOtherLegalDutyDecision (transferredEnforcementPower otherStatutoryDuty : Bool) :
    departmentRetainsOtherLegalDuty transferredEnforcementPower otherStatutoryDuty = (!transferredEnforcementPower && otherStatutoryDuty) := rfl

example : departmentRetainsOtherLegalDuty false true = true := by decide
example : departmentRetainsOtherLegalDuty true true = false := by decide
```

</details>

> 第二十八条　当事人未按照规定履行行政处罚决定的，综合执法部门可以依法采取下列措施：
> （一）逾期不缴纳罚款的，每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出原罚款数额；
> （二）根据法律规定，将查封、扣押的财物拍卖或者依法处理抵缴罚款；
> （三）当事人确有经济困难无法缴纳罚款的，经当事人申请和综合执法部门批准，可以暂缓或者分期缴纳；
> （四）通知社会保险、保障性住房、市场监管、金融监管、公共征信等机构将当事人违法信息录入公共信用信息服务平台；
> （五）根据法律规定，采取其他行政强制执行方式；
> （六）依照《中华人民共和国行政强制法》的规定申请人民法院强制执行。
> 综合执法部门批准延期、分期缴纳罚款的，申请人民法院强制执行的期限，自暂缓或者分期缴纳罚款期限结束之日起计算。

[第 28 条 · 定量条件 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定量条件。罚款逾期每日加收原罚款的百分之三，以原额为上限，结果用分计 -/
def lateFineInHundredthsOfYuan (originalYuan lateDays surchargeFen : Nat) : Prop := 0 < lateDays ∧ surchargeFen = min (100 * originalYuan) (3 * originalYuan * lateDays)

theorem lateFineInHundredthsOfYuanConditions (originalYuan lateDays surchargeFen : Nat) :
    lateFineInHundredthsOfYuan originalYuan lateDays surchargeFen ↔ 0 < lateDays ∧ surchargeFen = min (100 * originalYuan) (3 * originalYuan * lateDays) := Iff.rfl

example : lateFineInHundredthsOfYuan 100 40 10000 := by unfold lateFineInHundredthsOfYuan; decide
example : ¬ lateFineInHundredthsOfYuan 100 40 12000 := by unfold lateFineInHundredthsOfYuan; decide
```

</details>

> 第三十八条　市综合执法部门发现区综合执法部门有不当或者违法的具体行政行为，应当责令改正或者撤销，发现其不履行执法职责的，应当责令改正或者依法查处。

[第 38 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。区执法行为不当、违法或未履行执法职责，市级执法部门有纠正职责 -/
def cityMustRespondToDistrictFault (improperAct illegalAct omittedDuty : Bool) : Bool := improperAct || illegalAct || omittedDuty

theorem cityMustRespondToDistrictFaultDecision (improperAct illegalAct omittedDuty : Bool) :
    cityMustRespondToDistrictFault improperAct illegalAct omittedDuty = (improperAct || illegalAct || omittedDuty) := rfl

example : cityMustRespondToDistrictFault false false true = true := by decide
example : cityMustRespondToDistrictFault false false false = false := by decide
```

</details>

> 第三十九条　有关行政管理部门发现同级综合执法部门有违法、不履行法定职责等行为，或者综合执法部门发现同级有关行政管理部门有不配合综合执法、不履行法定职责等行为，应当向对方提出书面改正建议，提请同级人民政府或者上级行政管理部门予以纠正。

[第 39 条 · 所列行政规则 · 查看 Lean 形式化](海口市城市管理综合行政执法条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。同级部门发现条例列举的违法、欠缺配合或不履责时提出书面改正建议并提请纠正 -/
def peerCorrectionRequestRequired (sameLevel oversightTrigger : Bool) : Bool := sameLevel && oversightTrigger

theorem peerCorrectionRequestRequiredDecision (sameLevel oversightTrigger : Bool) :
    peerCorrectionRequestRequired sameLevel oversightTrigger = (sameLevel && oversightTrigger) := rfl

example : peerCorrectionRequestRequired true true = true := by decide
example : peerCorrectionRequestRequired false true = false := by decide
```

</details>

### [海口市城市绿线管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042)

索引公布日 2011-08-15。

> 第十一条　道路绿地、海岸带防护绿地、江河两岸绿地和水库周边绿地等划定绿线的具体标准，按照国家及省、市相关规定执行。

[第 11 条 · 道路、海岸带防护、江河两岸、水库周边等绿地 · 查看 Lean 形式化](海口市城市绿线管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路、海岸带防护、江河两岸、水库周边等绿地。具体划线标准依照国家、省、市各层级相关规定执行。 -/
def satisfiesApplicableRule (applicable followed : Bool) : Bool :=
  !applicable || followed

def greenLineStandardsMet
    (nationalApplies nationalFollowed provincialApplies provincialFollowed
      municipalApplies municipalFollowed : Bool) : Bool :=
  satisfiesApplicableRule nationalApplies nationalFollowed &&
  satisfiesApplicableRule provincialApplies provincialFollowed &&
  satisfiesApplicableRule municipalApplies municipalFollowed

theorem green_line_requires_applicable_provincial_rules
    (nationalApplies nationalFollowed municipalApplies municipalFollowed : Bool) :
    greenLineStandardsMet nationalApplies nationalFollowed true false
      municipalApplies municipalFollowed = false := by
  simp [greenLineStandardsMet, satisfiesApplicableRule]

example : greenLineStandardsMet true true false false true true = true := rfl
example : greenLineStandardsMet true true true false true true = false := rfl
```

</details>

### [海口市城镇园林绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093)

索引公布日 2021-06-11，施行日 2021-06-11。

> 第五十二条　本条例所称城镇绿地的含义：
> （一）公园绿地：指向公众开放，以游憩为主要功能，兼具生态、景观、文教和应急避险等功能，有一定游憩和服务设施的绿地。包括综合公园、社区公园、专类公园（动物园、植物园、历史名园、遗址公园、游乐公园和其他专类公园）、游园等；
> （二）防护绿地：指用地独立，具有卫生、隔离、安全、生态防护功能，游人不宜进入的绿地。主要包括卫生隔离防护绿地、道路及铁路防护绿地、高压走廊防护绿地、公用设施防护绿地等；
> （三）广场用地：指以游憩、纪念、集会和避险等功能为主的城市公共活动场地。绿化占地比例宜大于百分之三十五，小于百分之六十五；
> （四）附属绿地：指附属于各类城市建设用地（除"绿地与广场用地"）的绿化用地。包括居住用地、公共管理与公共服务设施用地，商业服务业设施用地、工业用地、物流仓储用地、道路与交通设施用地、公用设施用地中的绿地；
> （五）区域绿地：指位于城市建设用地之外，具有城乡生态环境及自然资源和文化资源保护、游憩健身、安全防护隔离、物种保护、园林苗木生产等功能的绿地。包括风景名胜区、森林公园、湿地公园、郊野公园、其他风景游憩绿地、生态保育绿地、区域设施防护绿地、生产绿地等。

[第 52 条 · 城镇绿地分类和广场绿化比例 · 查看 Lean 形式化](海口市城镇园林绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿地分类和广场绿化比例。按开放与游憩、防护、公共广场活动、建设用地附属、建成范围外区域等特征核对五类；广场的适宜绿化比例采用严格界值。 -/
inductive UrbanGreenSpace where
  | park | protection | square | attached | regional
def categoryRequirements (category : UrbanGreenSpace) (openPublic primaryRecreation recreationalFacilities
    independent protectiveFunction unsuitableForVisitors publicActivityGround attachedToOtherUrbanConstruction
    outsideUrbanConstruction regionalFunction : Bool) : Bool :=
  match category with
  | .park => openPublic && primaryRecreation && recreationalFacilities
  | .protection => independent && protectiveFunction && unsuitableForVisitors
  | .square => publicActivityGround
  | .attached => attachedToOtherUrbanConstruction
  | .regional => outsideUrbanConstruction && regionalFunction
def recommendedSquareGreenRatio (greenArea totalArea : Nat) : Bool :=
  decide (35 * totalArea < 100 * greenArea ∧ 100 * greenArea < 65 * totalArea)
theorem recommendedSquareGreenRatioIff (greenArea totalArea : Nat) :
    recommendedSquareGreenRatio greenArea totalArea = true ↔
    35 * totalArea < 100 * greenArea ∧ 100 * greenArea < 65 * totalArea := by
  simp [recommendedSquareGreenRatio]
example : recommendedSquareGreenRatio 50 100 = true := by decide
example : recommendedSquareGreenRatio 35 100 = false := by decide
example : recommendedSquareGreenRatio 65 100 = false := by decide
example : categoryRequirements .regional false false false false false false false false true true = true := by decide
```

</details>

### [海口市志愿服务条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e)

索引公布日 2019-06-06，施行日 2019-07-01。

> 第二十三条　志愿服务活动的范围主要包括扶贫助困、帮孤助残、支教助学、医疗救护、应急救援、法律援助、生态保护、文化保护、治安防范、交通疏导、展会服务、赛事服务、旅游服务、文明宣传、普法宣传、健康宣传等社会公益服务活动。

[第 23 条 · 志愿服务范围 · 查看 Lean 形式化](海口市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务范围。条文例示扶贫助困至健康宣传等社会公益服务，模型按活动类别核对。 -/
inductive VolunteerService where
  | povertyAssistance | orphanAndDisabilitySupport | tutoring | medicalAid | emergencyRescue
  | legalAid | ecologicalProtection | culturalProtection | publicSafety | trafficGuidance
  | exhibitions | sportsEvents | tourism | civilityCampaign | legalCampaign | healthCampaign
  | otherPublicService | unrelated
  deriving DecidableEq
def volunteerScope (publicInterest : Bool) (service : VolunteerService) : Bool :=
  publicInterest && (service != .unrelated)
theorem ecologicalVolunteerScopeIff (publicInterest : Bool) :
    volunteerScope publicInterest .ecologicalProtection = true ↔ publicInterest = true := by
  cases publicInterest <;> decide
example : volunteerScope true .legalAid = true := by decide
example : volunteerScope false .legalAid = false := by decide
```

</details>

### [海口市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18)

索引公布日 2014-08-13。

> 第三条　本条例所称的房屋安全管理包括房屋使用安全管理、房屋安全鉴定管理、危险房屋治理、白蚁防治管理等安全管理活动。

[第 3 条 · 房屋安全管理范围 · 查看 Lean 形式化](海口市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋安全管理范围。归纳原文明列的四项安全管理活动。 -/
inductive ManagementActivity where
  | safeUse | assessment | dangerousBuildingRemediation | termitePrevention | other
  deriving DecidableEq

def expresslyListed : ManagementActivity → Bool
  | .safeUse | .assessment | .dangerousBuildingRemediation | .termitePrevention => true
  | .other => false

theorem assessmentAndRemediationAreListed :
    expresslyListed .assessment = true ∧
    expresslyListed .dangerousBuildingRemediation = true := by decide

example : expresslyListed .safeUse = true := by decide
example : expresslyListed .other = false := by decide
```

</details>

> 第二十五条　房屋安全鉴定报告应当标明被鉴定房屋的危险等级：
> （一）A级为非危险房屋；
> （二）B级为有危险点的房屋；
> （三）C级为局部危险房屋；
> （四）D级为整幢危险房屋。

[第 25 条 · 鉴定报告标明危险等级 · 查看 Lean 形式化](海口市房屋安全管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鉴定报告标明危险等级。报告应标明与鉴定结论相应的等级，A级至D级依次对应非危险、有危险点、局部危险和整幢危险。 -/
inductive Condition where
  | nonDangerous | dangerPoints | partiallyDangerous | whollyDangerous

inductive Grade where
  | a | b | c | d
  deriving DecidableEq

def requiredGrade : Condition → Grade
  | .nonDangerous => .a
  | .dangerPoints => .b
  | .partiallyDangerous => .c
  | .whollyDangerous => .d

def correctGradeMark (condition : Condition) (marked : Option Grade) : Prop :=
  marked = some (requiredGrade condition)

theorem wholeBuildingRequiresGradeD (marked : Option Grade) :
    correctGradeMark .whollyDangerous marked ↔ marked = some .d := by
  rfl

example : correctGradeMark .dangerPoints (some .b) := by rfl
example : ¬ correctGradeMark .partiallyDangerous none := by
  unfold correctGradeMark requiredGrade
  decide
```

</details>

### [海口市扬尘污染防治办法](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23)

索引公布日 2022-04-02，施行日 2022-04-02。

> 第十六条　桥梁工程主体施工除符合本办法第十二条至第十四条的规定外，还应当采用密闭容器垂直清运或者管道清运的方式清运桥上的建筑垃圾等物料。

[第 16 条 · 桥梁主体施工的清运要求 · 查看 Lean 形式化](海口市扬尘污染防治办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 桥梁主体施工的清运要求。以第十二至十四条符合情况和清运方式为审查输入。 -/
inductive BridgeWasteRemoval where
  | sealedVerticalContainer | pipe | other

def bridgeRemovalCompliant (article12 article13 article14 : Bool) (mode : BridgeWasteRemoval) : Bool :=
  article12 && article13 && article14 && (match mode with
    | .sealedVerticalContainer | .pipe => true
    | .other => false)

theorem compliant_pipe_removal : bridgeRemovalCompliant true true true .pipe = true := rfl

example : bridgeRemovalCompliant true true true .sealedVerticalContainer = true := rfl
example : bridgeRemovalCompliant true true false .pipe = false := rfl
example : bridgeRemovalCompliant true true true .other = false := rfl
```

</details>

### [海口市智慧城市促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2)

索引公布日 2021-12-23，施行日 2022-02-01。

> 第十一条　各级政务部门、从事公共服务的企业应当按照"谁主管、谁提供、谁负责"和"同步归集、实时更新"原则，对在依法履职或者生产经营活动中产生的公共信息资源进行管理。

[第 11 条 · 各级政务部门和公共服务企业产生的公共信息资源 · 查看 Lean 形式化](海口市智慧城市促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级政务部门和公共服务企业产生的公共信息资源。依法履职或生产经营中产生的公共信息资源应按主管方提供并负责、同步归集及实时更新的原则管理。 -/
inductive ResourceProducer where
  | governmentDepartment | publicServiceEnterprise | other

def publicInformationManagementRequired
    (producer : ResourceProducer) (publicResource fromDutiesOrOperations : Bool) :
    Bool :=
  match producer with
  | .governmentDepartment | .publicServiceEnterprise =>
    publicResource && fromDutiesOrOperations
  | .other => false

def publicInformationManagementMet
    (required competentProvider competentResponsible synchronousCollection
      realTimeUpdates : Bool) : Bool :=
  !required ||
    (competentProvider && competentResponsible && synchronousCollection && realTimeUpdates)

theorem public_information_requires_real_time_updates
    (provider responsible collection : Bool) :
    publicInformationManagementMet true provider responsible collection false = false := by
  simp [publicInformationManagementMet]

example : publicInformationManagementMet
    (publicInformationManagementRequired .publicServiceEnterprise true true)
    true true true true = true := rfl
example : publicInformationManagementMet
    (publicInformationManagementRequired .governmentDepartment true true)
    true true false true = false := rfl
```

</details>

> 第二十九条　市、区人民政府及其有关部门应当推进智慧校园、智慧课堂、"互联网+教育"平台建设，探索开展网络化教学、区块链教育，打造智能化、数字化教育资源公共服务体系，推进线上线下教育常态化融合发展新模式。

[第 29 条 · 市、区人民政府及其有关部门的智慧教育工作 · 查看 Lean 形式化](海口市智慧城市促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人民政府及其有关部门的智慧教育工作。推进三项建设、探索两类教育方式、打造智能化数字化教育资源公共服务体系并推进线上线下教育常态化融合。 -/
structure SmartEducationWork where
  advancesSmartCampus : Bool
  advancesSmartClassroom : Bool
  advancesInternetEducationPlatform : Bool
  exploresOnlineTeaching : Bool
  exploresBlockchainEducation : Bool
  buildsSmartDigitalEducationResourceServices : Bool
  advancesRegularOnlineOfflineIntegration : Bool

def smartEducationWorkComplete (work : SmartEducationWork) : Bool :=
  work.advancesSmartCampus && work.advancesSmartClassroom &&
  work.advancesInternetEducationPlatform && work.exploresOnlineTeaching &&
  work.exploresBlockchainEducation && work.buildsSmartDigitalEducationResourceServices &&
  work.advancesRegularOnlineOfflineIntegration

theorem smart_education_requires_online_teaching_exploration
    (work : SmartEducationWork) (missing : work.exploresOnlineTeaching = false) :
    smartEducationWorkComplete work = false := by
  simp [smartEducationWorkComplete, missing]

example : smartEducationWorkComplete ⟨true, true, true, true, true, true, true⟩ =
    true := rfl
example : smartEducationWorkComplete ⟨true, true, true, true, false, true, true⟩ =
    false := rfl
```

</details>

### [海口市民办教育促进和管理办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5)

索引公布日 2006-10-26。

> 第二条　本市行政区域内，国家机构以外的社会组织或者个人，利用非国家财政性经费，面向社会举办中小学、幼儿园、中等职业技术学校、职业资格培训和职业技能培训等学校及其他文化教育机构的活动，适用本办法。

[第 2 条 · 适用范围 · 查看 Lean 形式化](海口市民办教育促进和管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市内由国家机构以外的社会组织或个人用非国家财政性经费面向社会举办文化教育机构。 -/
inductive Organizer where
  | nonStateOrganization | individual | stateAgency
  deriving DecidableEq

def applies (inCity nonStateFunding openToPublic culturalOrEducational : Bool)
    (organizer : Organizer) : Bool :=
  inCity && nonStateFunding && openToPublic && culturalOrEducational &&
    (organizer == .nonStateOrganization || organizer == .individual)

theorem stateFundingPrecludesCoverage (inCity openToPublic culturalOrEducational : Bool)
    (organizer : Organizer) :
    applies inCity false openToPublic culturalOrEducational organizer = false := by
  simp [applies]

example : applies true true true true .individual = true := by decide
example : applies true true true true .stateAgency = false := by decide
```

</details>

### [海口市湾长制规定](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f)

索引公布日 2019-10-10，施行日 2019-11-01。

> 第七条　市总湾长全面负责海湾管理保护的组织领导工作，组织开展巡查，协调和督促解决湾长制实施中的重大问题。
> 市级湾长、区级湾长组织对其责任海湾的管理保护工作，组织实施海湾管理保护方案，对其责任海湾开展巡查，协调和督促解决责任海湾管理保护重大问题。
> 镇（街道）级湾长负责对其责任海湾的管理保护工作，组织实施海湾管理保护方案，对其责任海湾开展巡查，协助有关行政管理部门执法，并按规定履行报告职责。

[第 7 条 · 各级湾长职责 · 查看 Lean 形式化](海口市湾长制规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级湾长职责。按市总湾长、市级或区级湾长、镇（街道）级湾长划分本条明列的组织领导、责任海湾管理保护、巡查、协调督促、协助执法和报告职责。 -/
inductive BayChief where
  | municipalGeneral | municipal | district | townOrSubdistrict

inductive Duty where
  | overallLeadership | responsibleBayProtection | implementPlan | inspect
  | coordinateSystemIssues | coordinateResponsibleBayIssues | assistEnforcement | report

def assignedDuty : BayChief → Duty → Bool
  | _, .inspect => true
  | .municipalGeneral, .overallLeadership | .municipalGeneral, .coordinateSystemIssues => true
  | .municipal, .responsibleBayProtection | .district, .responsibleBayProtection
  | .townOrSubdistrict, .responsibleBayProtection => true
  | .municipal, .implementPlan | .district, .implementPlan
  | .townOrSubdistrict, .implementPlan => true
  | .municipal, .coordinateResponsibleBayIssues | .district, .coordinateResponsibleBayIssues => true
  | .townOrSubdistrict, .assistEnforcement | .townOrSubdistrict, .report => true
  | _, _ => false

theorem allLevelsHaveInspectionDuty (chief : BayChief) :
    assignedDuty chief .inspect = true := by
  cases chief <;> rfl

example : assignedDuty .townOrSubdistrict .report = true := by decide
example : assignedDuty .municipalGeneral .implementPlan = false := by decide
```

</details>

### [海口市湿地保护若干规定](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880)

索引公布日 2018-10-10，施行日 2018-11-01。

> 第一条　为了加强湿地保护，维护和改善湿地生态功能和生物多样性，促进湿地资源的可持续利用，推进生态文明建设，根据《中华人民共和国环境保护法》《海南省湿地保护条例》等有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 所列行政规则 · 查看 Lean 形式化](海口市湿地保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。结合地方情况并依据有关法规制定规定，以保护湿地、维护和改善生态功能及生物多样性、促进可持续利用和生态文明建设 -/
def wetlandProtectionBasisAndPurposes (legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization : Bool) : Bool := legalBasis && localCircumstances && protection && ecologicalFunction && biodiversity && sustainability && ecologicalCivilization

theorem wetlandProtectionBasisAndPurposesDecision (legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization : Bool) :
    wetlandProtectionBasisAndPurposes legalBasis localCircumstances protection ecologicalFunction biodiversity sustainability ecologicalCivilization = (legalBasis && localCircumstances && protection && ecologicalFunction && biodiversity && sustainability && ecologicalCivilization) := rfl

example : wetlandProtectionBasisAndPurposes true true true true true true true = true := by decide
example : wetlandProtectionBasisAndPurposes true true true true true false true = false := by decide
```

</details>

> 第十二条　自然景观优美、生物种群丰富、人文景观集中，具有科普宣传教育意义的一般湿地，可以建立市级湿地公园。
> 禁止单位和个人擅自命名、挂牌市级湿地公园。

[第 12 条 · 所列行政规则 · 查看 Lean 形式化](海口市湿地保护若干规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列行政规则。一般湿地满足自然景观、生物种群、人文景观及科普意义条件时可建立市级湿地公园 -/
def eligibleMunicipalWetlandPark (generalWetland scenic richSpecies concentratedCulturalLandscapes educational : Bool) : Bool := generalWetland && scenic && richSpecies && concentratedCulturalLandscapes && educational

theorem eligibleMunicipalWetlandParkDecision (generalWetland scenic richSpecies concentratedCulturalLandscapes educational : Bool) :
    eligibleMunicipalWetlandPark generalWetland scenic richSpecies concentratedCulturalLandscapes educational = (generalWetland && scenic && richSpecies && concentratedCulturalLandscapes && educational) := rfl

example : eligibleMunicipalWetlandPark true true true true true = true := by decide
example : eligibleMunicipalWetlandPark true true true false true = false := by decide
```

</details>

### [海口市烟花爆竹管理若干规定](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3)

索引公布日 2020-10-14，施行日 2020-11-01。

> 第一条　为了加强烟花爆竹管理，保护和改善生态环境，保障公共安全和公民人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。兼顾生态环境保护改善和公共及人身财产安全 -/
def hasEnvironmentalAndSafetyPurposes (environment publicSafety personalPropertySafety : Bool) : Bool :=
  environment && publicSafety && personalPropertySafety

theorem hasEnvironmentalAndSafetyPurposesExamples : hasEnvironmentalAndSafetyPurposes true true true = true ∧ hasEnvironmentalAndSafetyPurposes true false true = false := by decide

example : hasEnvironmentalAndSafetyPurposes true true true = true := by decide
example : hasEnvironmentalAndSafetyPurposes true false true = false := by decide
```

</details>

> 第四条　镇人民政府、街道办事处应当将烟花爆竹管理纳入社会治理工作，加强组织协调和指导监督。
> 居（村）民委员会、物业服务企业应当配合做好烟花爆竹管理的相关工作。

[第 4 条 · 属地工作职责 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地工作职责。镇政府、街道办事处承担纳入治理、组织协调和指导监督职责 -/
def townOrSubdistrictDuty (townGovernment subdistrictOffice : Bool) : Bool :=
  townGovernment || subdistrictOffice

theorem townOrSubdistrictDutyExamples : townOrSubdistrictDuty false true = true ∧ townOrSubdistrictDuty false false = false := by decide

example : townOrSubdistrictDuty false true = true := by decide
example : townOrSubdistrictDuty false false = false := by decide
```

</details>

> 第六条　本市下列区域禁止燃放烟花爆竹：
> （一）绕城高速公路、212省道以北与海口市东、西行政界线围合的区域；
> （二）由市人民政府划定并向社会公布的其他区域。
> 禁止燃放烟花爆竹的区域范围应当依法合理逐步扩大至本市行政区域。
> 市人民政府可以根据重污染天气预警情况，在本市行政区域范围内采取全面禁止燃放烟花爆竹的应急措施。

[第 6 条 · 其他区域划定程序 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他区域划定程序。市政府划定其他区域并向社会公布 -/
def additionalAreaDulyDesignated (municipalDesignation publicAnnouncement : Bool) : Bool :=
  municipalDesignation && publicAnnouncement

theorem additionalAreaDulyDesignatedExamples : additionalAreaDulyDesignated true true = true ∧ additionalAreaDulyDesignated true false = false := by decide

example : additionalAreaDulyDesignated true true = true := by decide
example : additionalAreaDulyDesignated true false = false := by decide
```

</details>

> 第七条　本规定第六条规定区域以外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关、档案馆、图书馆、博物馆、文化馆、体育馆以及文物保护单位所在地；
> （二）幼儿园、学校、科研机构；
> （三）医疗机构、养老机构；
> （四）商业广场、集贸市场、文化娱乐场所；
> （五）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （六）输变电设施安全保护区内；
> （七）加油站、液化石油气站等易燃易爆物品生产、储存单位；
> （八）山林、风景名胜区等重点防火区；
> （九）法律、法规规定以及市人民政府划定并公布的其他地点。
> 前款规定地点的产权人或者管理人应当依法明确该地点的禁止燃放范围并做好管理工作，在出入口或者显著位置设置警示标识。

[第 7 条 · 警示标识位置 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警示标识位置。警示标识可以设置在出入口或显著位置 -/
def warningSignPlacement (entrance prominentLocation : Bool) : Bool :=
  entrance || prominentLocation

theorem warningSignPlacementExamples : warningSignPlacement false true = true ∧ warningSignPlacement false false = false := by decide

example : warningSignPlacement false true = true := by decide
example : warningSignPlacement false false = false := by decide
```

</details>

> 第八条　本规定第六条、第七条规定的禁止燃放烟花爆竹区域和地点以外的其他区域，除农历除夕、正月初一的全天以及其他每日的六时至二十二时外，其他时间禁止燃放烟花爆竹。
> 市人民政府可以根据法律、法规规定，结合实际情况调整前款规定的禁止燃放烟花爆竹时间，并向社会公布。

[第 8 条 · 市政府调整时间程序 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府调整时间程序。结合实际依法调整后应向社会公布 -/
def timeAdjustmentProceduralConditions (lawful localCircumstancesConsidered announced : Bool) : Bool :=
  lawful && localCircumstancesConsidered && announced

theorem timeAdjustmentProceduralConditionsExamples : timeAdjustmentProceduralConditions true true true = true ∧ timeAdjustmentProceduralConditions true true false = false := by decide

example : timeAdjustmentProceduralConditions true true true = true := by decide
example : timeAdjustmentProceduralConditions true true false = false := by decide
```

</details>

> 第十条　在重大公共庆典活动和其他节日期间，需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向公安部门提出申请，经批准后在指定时间、地点燃放。

[第 10 条 · 主办单位申请程序 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主办单位申请程序。主办单位向公安部门申请并取得批准 -/
def organizerApprovalProcedure (appliedToPublicSecurity approved : Bool) : Bool :=
  appliedToPublicSecurity && approved

theorem organizerApprovalProcedureExamples : organizerApprovalProcedure true true = true ∧ organizerApprovalProcedure true false = false := by decide

example : organizerApprovalProcedure true true = true := by decide
example : organizerApprovalProcedure true false = false := by decide
```

</details>

> 第十一条　在本市经营烟花爆竹应当依法向应急管理行政主管部门申请取得烟花爆竹经营许可，并严格按照确定的经营场所、烟花爆竹种类和限制存放量经营，不得采购和销售非法生产、经营的烟花爆竹。
> 应急管理行政主管部门依法变更或者撤回已经生效的烟花爆竹经营许可，造成公民、法人或者其他组织财产损失的，应当依法给予补偿。

[第 11 条 · 许可证变更或撤回补偿 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可证变更或撤回补偿。主管部门依法变更或者撤回生效许可并造成财产损失的，应依法补偿 -/
def compensationTriggered (effectivePermit lawfulChange lawfulWithdrawal propertyLoss : Bool) : Bool :=
  effectivePermit && (lawfulChange || lawfulWithdrawal) && propertyLoss

theorem compensationTriggeredExamples : compensationTriggered true false true true = true ∧ compensationTriggered true false true false = false := by decide

example : compensationTriggered true false true true = true := by decide
example : compensationTriggered true false true false = false := by decide
```

</details>

> 第十二条　在本规定第六条、第七条规定的禁止燃放烟花爆竹区域和地点，不得销售烟花爆竹。
> 本市烟花爆竹经营场所的设置，由市人民政府及其相关部门结合实际情况依法决定。

[第 12 条 · 经营场所设置决定 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所设置决定。由市政府及其相关部门结合实际依法决定 -/
def salesSiteDecisionProcedure (competentMunicipalDecision localCircumstancesConsidered lawful : Bool) : Bool :=
  competentMunicipalDecision && localCircumstancesConsidered && lawful

theorem salesSiteDecisionProcedureExamples : salesSiteDecisionProcedure true true true = true ∧ salesSiteDecisionProcedure false true true = false := by decide

example : salesSiteDecisionProcedure true true true = true := by decide
example : salesSiteDecisionProcedure false true true = false := by decide
```

</details>

> 第十四条　禁止携带烟花爆竹搭乘公共交通工具。
> 禁止邮寄烟花爆竹，禁止在托运的行李、包裹、邮件中夹带烟花爆竹。

[第 14 条 · 公共运输禁止行为 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共运输禁止行为。随身携带乘公共交通、邮寄或在托运物中夹带均在禁止之列 -/
def transportProhibitionApplies (carriedOnPublicTransit mailed includedInConsignment : Bool) : Bool :=
  carriedOnPublicTransit || mailed || includedInConsignment

theorem transportProhibitionAppliesExamples : transportProhibitionApplies false false true = true ∧ transportProhibitionApplies false false false = false := by decide

example : transportProhibitionApplies false false true = true := by decide
example : transportProhibitionApplies false false false = false := by decide
```

</details>

> 第十五条　任何单位和个人对违反本规定的行为有权进行劝阻，并可以通过12345市民服务热线或者直接向公安等有关部门投诉和举报。有关部门应当及时处理，对投诉人或者举报人的信息予以保密，并可以视情形给予适当奖励。

[第 15 条 · 投诉举报渠道 · 查看 Lean 形式化](海口市烟花爆竹管理若干规定.lean#L147)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投诉举报渠道。可以通过市民服务热线或直接向公安等有关部门投诉举报 -/
def hasComplaintRoute (viaHotline viaCompetentAuthority : Bool) : Bool :=
  viaHotline || viaCompetentAuthority

theorem hasComplaintRouteExamples : hasComplaintRoute true false = true ∧ hasComplaintRoute false false = false := by decide

example : hasComplaintRoute true false = true := by decide
example : hasComplaintRoute false false = false := by decide
```

</details>

### [海口市爱国卫生管理办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d)

国家库快照版本 4028abcc61277793016127fd35d13e3d。

> 第四十条　 报刊、广播、电视、网站等媒体通过设立媒体曝光栏、开展主题宣传报道等形式，对爱国卫生工作进行舆论监督。

[第 40 条 · 媒体舆论监督 · 查看 Lean 形式化](海口市爱国卫生管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体舆论监督。媒体通过曝光栏、主题报道等形式监督爱国卫生工作。 -/
def mediaSanitationOversight (coveredMedia exposureColumn thematicCoverage similarOversight : Bool) : Bool :=
  coveredMedia && (exposureColumn || thematicCoverage || similarOversight)
theorem thematicReportingForOversight (coveredMedia exposureColumn similarOversight : Bool) :
    mediaSanitationOversight coveredMedia exposureColumn true similarOversight = true ↔
    coveredMedia = true := by simp [mediaSanitationOversight]
example : mediaSanitationOversight true false true false = true := by decide
example : mediaSanitationOversight true false false false = false := by decide
```

</details>

### [海口市病媒生物预防控制管理办法](https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9)

索引公布日 2022-12-02，施行日 2022-12-02。

> 第一条　为了预防控制病媒生物的孳生和扩散，改善城乡卫生环境，防止疾病传播，保障公民身体健康，根据《中华人民共和国传染病防治法》《海南省爱国卫生管理条例》等有关法律法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。包括改善城乡卫生环境、防止疾病传播及保障健康 -/
def hasHealthAndSanitationPurposes (sanitation diseasePrevention healthProtection : Bool) : Bool :=
  sanitation && diseasePrevention && healthProtection

theorem hasHealthAndSanitationPurposesExamples : hasHealthAndSanitationPurposes true true true = true ∧ hasHealthAndSanitationPurposes true false true = false := by decide

example : hasHealthAndSanitationPurposes true true true = true := by decide
example : hasHealthAndSanitationPurposes true false true = false := by decide
```

</details>

> 第二条　本市行政区域内病媒生物的预防控制、监督管理等活动适用本办法。

[第 2 条 · 适用范围 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市行政区域内预防控制和监督管理活动适用 -/
def isWithinRegulatoryScope (withinCity preventionControl supervision : Bool) : Bool :=
  withinCity && (preventionControl || supervision)

theorem isWithinRegulatoryScopeExamples : isWithinRegulatoryScope true false true = true ∧ isWithinRegulatoryScope false false true = false := by decide

example : isWithinRegulatoryScope true false true = true := by decide
example : isWithinRegulatoryScope false false true = false := by decide
```

</details>

> 第三条　本办法所称病媒生物是指能够将病原体从人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及省爱国卫生运动委员会（以下简称爱卫会）规定的其他病媒生物。

[第 3 条 · 法定列举及补充类别 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定列举及补充类别。法定列举对象及省爱卫会补充规定对象纳入分类 -/
def isListedVectorCategory (enumerated designatedByProvincialCommittee : Bool) : Bool :=
  enumerated || designatedByProvincialCommittee

theorem isListedVectorCategoryExamples : isListedVectorCategory false true = true ∧ isListedVectorCategory false false = false := by decide

example : isListedVectorCategory false true = true := by decide
example : isListedVectorCategory false false = false := by decide
```

</details>

> 第十一条　市、区人民政府对在病媒生物预防控制工作中取得显著成绩的单位和个人给予表彰奖励。

[第 11 条 · 表彰奖励 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。市、区人民政府表彰奖励取得显著成绩的单位和个人 -/
def recognitionRequired (significantAchievement organization individual : Bool) : Bool :=
  significantAchievement && (organization || individual)

theorem recognitionRequiredExamples : recognitionRequired true false true = true ∧ recognitionRequired false false true = false := by decide

example : recognitionRequired true false true = true := by decide
example : recognitionRequired false false true = false := by decide
```

</details>

> 第十二条　病媒生物预防控制工作实行单位责任制。各单位的生产、经营、办公、教学、生活等区域内的病媒生物预防控制工作，由本单位负责。
> 机关、社会组织、企业事业单位和居民委员会、村民委员会等单位应当建立日常的病媒生物预防控制制度，采取有效措施，控制病媒生物密度，清除病媒生物孳生地，防止病媒生物孳生、繁殖和扩散，避免和减少病媒生物危害的发生。
> 下列病媒生物预防控制重点场所的经营管理单位除应当遵守前款的规定外，还应当指定专人负责病媒生物的预防控制工作，进行经常性病媒生物消杀，并设置病媒生物预防控制设施,定期自行检查，建立工作档案：
> （一）医疗卫生机构、学校、单位食堂、饭店、宾馆、机场、港口、火车站、汽车站、重点景区、公共交通工具等人员集中的场所；
> （二）文物保护单位、历史建筑、历史文化街区等需要重点保护的场所；
> （三）食品生产（加工）经营场所、农贸市场、粮库、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾转运站、垃圾处理场等易孳生病媒生物的场所。

[第 12 条 · 重点场所管理程序 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点场所管理程序。经营管理单位须指定专人、定期自查并建立档案 -/
def keySiteManagementRecords (designatedStaff regularSelfChecks workRecords : Bool) : Bool :=
  designatedStaff && regularSelfChecks && workRecords

theorem keySiteManagementRecordsExamples : keySiteManagementRecords true true true = true ∧ keySiteManagementRecords true true false = false := by decide

example : keySiteManagementRecords true true true = true := by decide
example : keySiteManagementRecords true true false = false := by decide
```

</details>

> 第十三条　居民住宅及庭院内的病媒生物预防控制工作，由房屋所有人或者使用人负责。
> 住宅小区内公共场所的病媒生物预防控制工作，由业主委托的物业服务企业负责实施；未聘请物业服务企业的，由居委会负责组织产权单位或者小区居民实施。
> 农村村民居住区内公共场所的病媒生物预防控制工作，由村民委员会组织实施。

[第 13 条 · 住宅小区公共场所 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区公共场所。由业主委托的物业公司负责小区公共场所相关工作 -/
def propertyServiceCompanyResponsible (commonArea entrustedPropertyCompany : Bool) : Bool :=
  commonArea && entrustedPropertyCompany

theorem propertyServiceCompanyResponsibleExamples : propertyServiceCompanyResponsible true true = true ∧ propertyServiceCompanyResponsible true false = false := by decide

example : propertyServiceCompanyResponsible true true = true := by decide
example : propertyServiceCompanyResponsible true false = false := by decide
```

</details>

> 第十七条　新城区开发建设和旧城区改造，应当同时规划建设病媒生物防范和杀灭设施。
> 建筑物管线、市政管井和下水道系统要设有防范病媒生物侵害的设施。

[第 17 条 · 规划建设时序 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划建设时序。新城区开发建设或旧城区改造均触发相关设施的同步规划建设要求 -/
def concurrentPlanningRequired (newDevelopment oldDistrictRenovation : Bool) : Bool :=
  newDevelopment || oldDistrictRenovation

theorem concurrentPlanningRequiredExamples : concurrentPlanningRequired false true = true ∧ concurrentPlanningRequired false false = false := by decide

example : concurrentPlanningRequired false true = true := by decide
example : concurrentPlanningRequired false false = false := by decide
```

</details>

> 第十八条　病媒生物的消杀工作在安全有效的前提下可以由各责任主体自行组织消杀；有条件的可以委托从事病媒生物预防控制有偿服务的单位进行专业消杀。

[第 18 条 · 委托方式 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委托方式。有条件的责任主体可以委托有偿服务单位 -/
def canCommissionPaidService (canCommission paidServiceProvider : Bool) : Bool :=
  canCommission && paidServiceProvider

theorem canCommissionPaidServiceExamples : canCommissionPaidService true true = true ∧ canCommissionPaidService true false = false := by decide

example : canCommissionPaidService true true = true := by decide
example : canCommissionPaidService true false = false := by decide
```

</details>

> 第十九条　市爱卫办应当定期组织镇人民政府、街道办事处、居民委员会、村民委员会、有关单位从事病媒生物预防控制工作的人员以及居民，进行相关业务知识及技能的培训，提高病媒生物预防控制工作效果和药物使用安全性。

[第 19 条 · 培训组织 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 培训组织。市爱卫办承担定期组织相关业务知识及技能培训的职责 -/
def municipalOfficeTrainingProcedure (municipalOfficeOrganizes regularTraining : Bool) : Bool :=
  municipalOfficeOrganizes && regularTraining

theorem municipalOfficeTrainingProcedureExamples : municipalOfficeTrainingProcedure true true = true ∧ municipalOfficeTrainingProcedure true false = false := by decide

example : municipalOfficeTrainingProcedure true true = true := by decide
example : municipalOfficeTrainingProcedure true false = false := by decide
```

</details>

> 第二十条　病媒生物预防控制应当采用科学方法，使用安全、环保、高效低毒低残留的防治病媒生物药剂，减少对人体健康和自然环境的影响。
> 病媒生物预防控制禁止使用国家明令禁止或者假冒伪劣的药剂和器械。

[第 20 条 · 禁止使用的产品类别 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止使用的产品类别。国家明令禁止或者假冒伪劣的药剂和器械不得使用 -/
def isProhibitedProduct (expresslyBanned counterfeitOrSubstandard : Bool) : Bool :=
  expresslyBanned || counterfeitOrSubstandard

theorem isProhibitedProductExamples : isProhibitedProduct false true = true ∧ isProhibitedProduct false false = false := by decide

example : isProhibitedProduct false true = true := by decide
example : isProhibitedProduct false false = false := by decide
```

</details>

> 第二十一条　销售病媒生物预防控制药剂和器械，应当符合产品质量的有关规范和标准，具有国家批准的药剂批号和质量合格证明，附具安全使用说明书和安全标签。

[第 21 条 · 销售随附文件 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售随附文件。相关销售要求包括质量合格证明、安全使用说明书和安全标签 -/
def saleDocumentationComplete (qualityCertificate instructions safetyLabel : Bool) : Bool :=
  qualityCertificate && instructions && safetyLabel

theorem saleDocumentationCompleteExamples : saleDocumentationComplete true true true = true ∧ saleDocumentationComplete true false true = false := by decide

example : saleDocumentationComplete true true true = true := by decide
example : saleDocumentationComplete true false true = false := by decide
```

</details>

> 第二十三条　市、区疾病预防控制机构应当积极协助同级爱卫办开展对病媒生物预防控制工作的技术指导和专业培训，组织开展病媒生物种群分布、密度和抗药性监测，重点开展登革热、疟疾等病媒生物传染病的媒介监测评估工作，建立病媒生物监测网络，定期开展风险评估、风险报告和控制效果评价，并将监测结果及时向同级爱卫办报告。
> 任何单位和个人无正当理由不得拒绝市、区疾病预防控制机构的监测，不得挪动、损坏监测器具。

[第 23 条 · 监测结果报送 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测结果报送。监测结果应及时报送同级爱卫办 -/
def resultReportingProcedure (timely sameLevelOffice : Bool) : Bool :=
  timely && sameLevelOffice

theorem resultReportingProcedureExamples : resultReportingProcedure true true = true ∧ resultReportingProcedure true false = false := by decide

example : resultReportingProcedure true true = true := by decide
example : resultReportingProcedure true false = false := by decide
```

</details>

> 第二十六条　从事病媒生物预防控制有偿服务的单位提供服务时，应当使用符合国家有关规定的药剂和器械，服务收费明码标价，建立服务档案，确保病媒生物预防控制质量；其从业人员应当培训合格。

[第 26 条 · 有偿服务行政要求 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L177)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有偿服务行政要求。明码标价、建立服务档案且从业人员应当培训合格 -/
def serviceAdministrativeRequirements (pricesDisplayed recordsKept qualifiedTraining : Bool) : Bool :=
  pricesDisplayed && recordsKept && qualifiedTraining

theorem serviceAdministrativeRequirementsExamples : serviceAdministrativeRequirements true true true = true ∧ serviceAdministrativeRequirements true false true = false := by decide

example : serviceAdministrativeRequirements true true true = true := by decide
example : serviceAdministrativeRequirements true false true = false := by decide
```

</details>

> 第二十七条　鼓励从事病媒生物预防控制有偿服务的单位加入行业协会，制定行业规范，加强行业自律。

[第 27 条 · 行业协会 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L190)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业协会。从事有偿服务的单位属于鼓励加入行业协会的对象 -/
def associationMembershipEncouraged (organization paidService : Bool) : Bool :=
  organization && paidService

theorem associationMembershipEncouragedExamples : associationMembershipEncouraged true true = true ∧ associationMembershipEncouraged true false = false := by decide

example : associationMembershipEncouraged true true = true := by decide
example : associationMembershipEncouraged true false = false := by decide
```

</details>

> 第二十九条　病媒生物预防控制工作实行部门监督与社会监督相结合、定期检查与随机抽查相结合的检查监督制度。

[第 29 条 · 检查监督制度 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L203)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查监督制度。结合部门和社会监督，并结合定期检查和随机抽查 -/
def supervisionCombinesModes (departmental publicOversight scheduled randomChecks : Bool) : Bool :=
  departmental && publicOversight && scheduled && randomChecks

theorem supervisionCombinesModesExamples : supervisionCombinesModes true true true true = true ∧ supervisionCombinesModes true true true false = false := by decide

example : supervisionCombinesModes true true true true = true := by decide
example : supervisionCombinesModes true true true false = false := by decide
```

</details>

> 第三十一条　市、区爱卫办应当采取下列措施加强病媒生物预防控制工作的监督检查：
> （一）组织对各有关单位落实病媒生物预防控制责任的情况进行检查，并适时予以通报；
> （二）组织有关部门和专家对病媒生物预防控制重点场所是否设置病媒生物防范和消杀设施，是否进行经常性病媒生物消杀等情况进行检查和评估，发现问题责令限期整改；
> （三）督促本辖区内的单位和个人做好病媒生物预防控制工作，定期开展预防控制效果检查，并向社会公布检查情况。

[第 31 条 · 检查及公布 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检查及公布。定期开展预防控制效果检查并向社会公布检查情况 -/
def inspectionResultsDisclosureProcedure (regularEffectivenessCheck publicDisclosure : Bool) : Bool :=
  regularEffectivenessCheck && publicDisclosure

theorem inspectionResultsDisclosureProcedureExamples : inspectionResultsDisclosureProcedure true true = true ∧ inspectionResultsDisclosureProcedure true false = false := by decide

example : inspectionResultsDisclosureProcedure true true = true := by decide
example : inspectionResultsDisclosureProcedure true false = false := by decide
```

</details>

> 第三十七条　违反本办法的行为，本办法未设定处罚但其他法律法规已设定处罚规定的，由有关行政主管部门依照有关法律法规的规定处罚。

[第 37 条 · 处罚衔接 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚衔接。本办法未设处罚且其他法律法规已规定处罚时适用其他规定 -/
def otherLawPenaltyApplies (violation localPenalty otherPenalty : Bool) : Bool :=
  violation && !localPenalty && otherPenalty

theorem otherLawPenaltyAppliesExamples : otherLawPenaltyApplies true false true = true ∧ otherLawPenaltyApplies true true true = false := by decide

example : otherLawPenaltyApplies true false true = true := by decide
example : otherLawPenaltyApplies true true true = false := by decide
```

</details>

> 第四十条　本办法自2012年3月1日起施行。
> PAGE
> 25

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](海口市病媒生物预防控制管理办法.lean#L245)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以正文2012年3月1日为起点，日期以年月日整数表示。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveFromTextDate (date : Nat) : Bool := decide (20120301 ≤ date)

theorem effectiveFromTextDateBoundary : effectiveFromTextDate 20120301 = true ∧ effectiveFromTextDate 20120229 = false := by decide

example : effectiveFromTextDate 20120301 = true := by decide
example : effectiveFromTextDate 20120229 = false := by decide
```

</details>

### [海口市非物质文化遗产保护规定](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82)

索引公布日 2025-10-15，施行日 2025-12-01。

> 第三条　非物质文化遗产保护坚持依法保护、守正创新，贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与，提升非物质文化遗产系统性保护水平，推动中华优秀传统文化创造性转化、创新性发展。

[第 3 条 · 非物质文化遗产保护原则 · 查看 Lean 形式化](海口市非物质文化遗产保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护原则。记录依法保护、守正创新、保护为主、抢救第一、合理利用、传承发展、政府主导及社会参与。 -/
structure HeritageApproach where
  lawfulProtection : Bool
  preserveIntegrityAndInnovate : Bool
  protectionPrimary : Bool
  rescueFirst : Bool
  reasonableUse : Bool
  transmissionAndDevelopment : Bool
  governmentLeadership : Bool
  publicParticipation : Bool

def followsPrinciples (approach : HeritageApproach) : Bool :=
  approach.lawfulProtection && approach.preserveIntegrityAndInnovate &&
    approach.protectionPrimary && approach.rescueFirst && approach.reasonableUse &&
    approach.transmissionAndDevelopment && approach.governmentLeadership &&
    approach.publicParticipation

theorem protectionRequiresGovernmentAndParticipation (approach : HeritageApproach)
    (agrees : followsPrinciples approach = true) :
    approach.governmentLeadership = true ∧ approach.publicParticipation = true := by
  simp only [followsPrinciples, Bool.and_eq_true] at agrees
  exact ⟨agrees.1.2, agrees.2⟩

example : followsPrinciples ⟨true, true, true, true, true, true, true, true⟩ = true := by decide
example : followsPrinciples ⟨true, true, true, true, true, true, true, false⟩ = false := by decide
```

</details>

### [海口市革命历史文化保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a)

索引公布日 2025-04-07，施行日 2025-05-10。

> 第九条　市、区人民政府可以根据革命历史文化遗存保护利用需要，在自愿、平等协商的基础上通过接受捐赠、划转、购买、交换、租赁等方式取得非国有革命历史文化遗存所有权或者使用权。

[第 9 条 · 市、区人民政府取得非国有革命历史文化遗存权利 · 查看 Lean 形式化](海口市革命历史文化保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区人民政府取得非国有革命历史文化遗存权利。以保护利用需要及自愿、平等协商为条件，可以取得所有权或使用权。取得方式的例示不作穷尽。 -/
inductive AcquisitionAuthority where
  | cityGovernment | districtGovernment | other

def canAcquireRemnant (authority : AcquisitionAuthority)
    (nonStateOwned protectionOrUseNeed voluntary equalNegotiation : Bool) : Bool :=
  match authority with
  | .cityGovernment | .districtGovernment =>
    nonStateOwned && protectionOrUseNeed && voluntary && equalNegotiation
  | .other => false

theorem acquisition_blocked_without_equal_negotiation
    (authority : AcquisitionAuthority) (need voluntary : Bool) :
    canAcquireRemnant authority true need voluntary false = false := by
  cases authority <;> simp [canAcquireRemnant]

example : canAcquireRemnant .districtGovernment true true true true = true := rfl
example : canAcquireRemnant .cityGovernment true true false true = false := rfl
```

</details>

### [海口市促进会展业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48)

索引公布日 2026-04-09。

> 第三十二条　本条例自2026年6月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [海口市万绿园保护管理规定](原文/海口市万绿园保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142) | 13 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](海口市万绿园保护管理规定.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L112) · [第 5 条 · 罚款区间](条文补录001.lean#L14) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 7 条 · 罚款区间](数值规则.lean#L11) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 9 条 · 分项禁止](条文补录301.lean#L14) · [第 10 条 · 罚款区间](条文补录001.lean#L29) · [第 11 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 何时开始施行](条文补录14201.lean#L14) |
| [海口市人民代表大会代表建议、批评和意见办理规定](原文/海口市人民代表大会代表建议、批评和意见办理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198d0db71937b0e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 3 条 · 并列行为核对](条文补录2301.lean#L12) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 6 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L26) · [第 9 条 · 期限余量](数值规则.lean#L25) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L46) · [第 12 条 · 义务](行为规范001.lean#L119) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 14 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 15 条 · 及时办理](条文补录1201.lean#L13) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 义务](行为规范001.lean#L123) · [18](海口市人民代表大会代表建议、批评和意见办理规定.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L60) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L12) · [第 22 条 · 阶段义务](条文补录501.lean#L15) · [第 23 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L127) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 26 条 · 办理管理主体](条文补录2201.lean#L25) · [第 27 条 · 并列三项任务](条文补录1101.lean#L13) · [第 28 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [海口市人民代表大会常务委员会讨论决定重大事项办法](原文/海口市人民代表大会常务委员会讨论决定重大事项办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085acb7823d9d) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [6](海口市人民代表大会常务委员会讨论决定重大事项办法.lean#L11) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L46) · [9](海口市人民代表大会常务委员会讨论决定重大事项办法.lean#L26) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 12 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [第 13 条 · 条件许可行为](条文补录901.lean#L12) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 15 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 何时开始施行](条文补录14201.lean#L42) |
| [海口市人民代表大会议事规则](原文/海口市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85) | 67 | [1](海口市人民代表大会议事规则.lean#L11) · [2](海口市人民代表大会议事规则.lean#L24) · [3](海口市人民代表大会议事规则.lean#L37) · [第 4 条 · 可选决策程序](条文补录3101.lean#L40) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 比例下限](条文补录101.lean#L13) · [第 7 条 · 清单义务适用](条文补录2001.lean#L27) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 11 条 · 组织职责核对](条文补录2801.lean#L13) · [第 12 条 · 过半数](条文补录101.lean#L26) · [第 13 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 14 条 · 过半数](条文补录101.lean#L42) · [第 15 条 · 按项核对审议与决定事项](条文补录9301.lean#L63) · [第 16 条 · 报告报送要求](条文补录2401.lean#L24) · [第 17 条 · 义务](行为规范001.lean#L12) · [第 18 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 21 条 · 办理程度核对](条文补录2501.lean#L26) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 23 条 · 条件许可行为](条文补录901.lean#L25) · [第 24 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 29 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 30 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 34 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [37](海口市人民代表大会议事规则.lean#L50) · [第 38 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 39 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 40 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 41 条 · 组织实施主体](条文补录2201.lean#L38) · [第 42 条 · 明示记载内容核对](条文补录3001.lean#L12) · [43](海口市人民代表大会议事规则.lean#L63) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 47 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 48 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 51 条 · 分句条件义务](条文补录601.lean#L14) · [第 52 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [53](海口市人民代表大会议事规则.lean#L76) · [第 54 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 55 条 · 主体许可行为](条文补录901.lean#L51) · [第 56 条 · 条件义务](条文补录401.lean#L28) · [第 57 条 · 义务](行为规范001.lean#L16) · [58](海口市人民代表大会议事规则.lean#L89) · [第 59 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 60 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 62 条 · 过半数](条文补录101.lean#L55) · [第 63 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 64 条 · 公告发布主体](条文补录2201.lean#L51) · [第 65 条 · 及时办理](条文补录1201.lean#L26) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 67 条 · 何时开始施行](条文补录14201.lean#L56) |
| [海口市公园条例](原文/海口市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 工作日数余量](条文补录001.lean#L120) · [第 10 条 · 会同办理](条文补录1201.lean#L52) · [第 11 条 · 数量上限](条文补录101.lean#L70) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [13](海口市公园条例.lean#L15) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L65) · [21](海口市公园条例.lean#L41) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 24 条 · 工作日数余量](条文补录001.lean#L136) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L185) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L13) · [30](海口市公园条例.lean#L55) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 32 条 · 清单义务适用](条文补录2001.lean#L41) · [第 33 条 · 清单义务适用](条文补录2001.lean#L55) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 35 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 36 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 39 条 · 提前量](条文补录101.lean#L82) · [第 40 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 41 条 · 禁止](行为规范001.lean#L189) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 44 条 · 禁止行为](条文补录001.lean#L155) · [第 45 条 · 罚款区间](条文补录001.lean#L179) · [第 46 条 · 罚款区间](条文补录001.lean#L192) · [第 47 条 · 罚款区间](条文补录001.lean#L205) · [第 48 条 · 罚款区间](条文补录001.lean#L218) · [第 49 条 · 罚款区间](条文补录001.lean#L231) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 51 条 · 任一情形](条文补录001.lean#L249) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 54 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 56 条 · 何时开始施行](条文补录14201.lean#L73) |
| [海口市养犬管理条例](原文/海口市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176888b79460748) | 54 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](海口市养犬管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L196) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 适用语境与选择办理](条文补录14402.lean#L28) · [10](海口市养犬管理条例.lean#L25) · [11](海口市养犬管理条例.lean#L41) · [12](海口市养犬管理条例.lean#L54) · [13](海口市养犬管理条例.lean#L69) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L39) · [15](海口市养犬管理条例.lean#L82) · [第 16 条 · 日数余量](条文补录001.lean#L268) · [17](海口市养犬管理条例.lean#L95) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [19](海口市养犬管理条例.lean#L108) · [第 20 条 · 工作日数余量](条文补录001.lean#L283) · [第 21 条 · 任一情形](条文补录001.lean#L298) · [22](海口市养犬管理条例.lean#L126) · [23](海口市养犬管理条例.lean#L140) · [第 24 条 · 日数余量](条文补录001.lean#L318) · [第 25 条 · 期限余量](数值规则.lean#L52) · [26](海口市养犬管理条例.lean#L154) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 分项义务](条文补录301.lean#L113) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 30 条 · 清单义务适用](条文补录2001.lean#L83) · [第 31 条 · 立即办理](条文补录1201.lean#L78) · [第 32 条 · 义务](行为规范001.lean#L200) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 34 条 · 工作日数余量](条文补录001.lean#L334) · [第 35 条 · 义务](行为规范001.lean#L204) · [第 36 条 · 义务](行为规范001.lean#L208) · [37](海口市养犬管理条例.lean#L177) · [第 38 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 39 条 · 罚款区间](条文补录001.lean#L349) · [40](海口市养犬管理条例.lean#L191) · [第 41 条 · 罚款区间](条文补录001.lean#L363) · [42](海口市养犬管理条例.lean#L205) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 44 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L65) · [第 45 条 · 罚款区间](条文补录001.lean#L376) · [第 46 条 · 罚款区间](条文补录001.lean#L390) · [第 47 条 · 罚款区间](条文补录001.lean#L403) · [第 48 条 · 任一情形](条文补录001.lean#L416) · [第 49 条 · 罚款区间](条文补录001.lean#L432) · [第 50 条 · 罚款区间](条文补录001.lean#L450) · [51](海口市养犬管理条例.lean#L218) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [54](海口市养犬管理条例.lean#L231) |
| [海口市历史文化名城保护条例](原文/海口市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 鼓励事项](条文补录1501.lean#L68) · [第 6 条 · 并列义务](条文补录401.lean#L145) · [第 7 条 · 义务](行为规范001.lean#L268) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L272) · [第 10 条 · 分项义务](条文补录301.lean#L184) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 义务](行为规范001.lean#L276) · [第 13 条 · 办理程度核对](条文补录2501.lean#L91) · [第 14 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L13) · [16](海口市历史文化名城保护条例.lean#L11) · [第 17 条 · 普遍禁止](条文补录701.lean#L27) · [第 18 条 · 规划方案核对](条文补录1401.lean#L65) · [第 19 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 22 条 · 制定编制主体](条文补录2201.lean#L129) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 并列五项任务](条文补录1101.lean#L130) · [第 25 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L280) · [第 27 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 29 条 · 分项禁止](条文补录301.lean#L204) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 32 条 · 普遍禁止](条文补录701.lean#L40) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 38 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 39 条 · 明示途径核对](条文补录2701.lean#L51) · [40](海口市历史文化名城保护条例.lean#L34) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 42 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 43 条 · 普遍禁止](条文补录701.lean#L53) · [第 44 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 45 条 · 清单义务适用](条文补录2001.lean#L125) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 47 条 · 并列两项任务](条文补录1101.lean#L143) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 49 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 50 条 · 责令事项核对](条文补录2601.lean#L12) · [第 51 条 · 罚款区间](条文补录001.lean#L680) · [第 52 条 · 罚款区间](条文补录001.lean#L693) · [第 53 条 · 罚款区间](条文补录001.lean#L709) · [第 54 条 · 罚款区间](条文补录001.lean#L724) · [第 55 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 56 条 · 罚款区间](数值规则.lean#L106) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 58 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L62) · [第 59 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 60 条 · 可选组织及规划](条文补录3101.lean#L124) · [第 61 条 · 何时开始施行](条文补录14201.lean#L115) |
| [海口市古树名木保护管理规定](原文/海口市古树名木保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f85814ff1) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 7 条 · 义务](行为规范001.lean#L287) · [第 8 条 · 鼓励事项](条文补录1501.lean#L96) · [第 9 条 · 并列四项任务](条文补录1101.lean#L156) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 12 条 · 义务](行为规范001.lean#L291) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L114) · [14](海口市古树名木保护管理规定.lean#L11) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L158) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 22 条 · 义务](行为规范001.lean#L295) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 24 条 · 条件禁止](条文补录401.lean#L171) · [第 25 条 · 罚款区间](条文补录001.lean#L737) · [第 26 条 · 罚款区间](条文补录001.lean#L751) · [第 27 条 · 罚款区间](条文补录001.lean#L767) · [第 28 条 · 罚款区间](数值规则.lean#L119) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 条件许可行为](条文补录901.lean#L103) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 办理管理主体](条文补录2201.lean#L142) · [第 33 条 · 何时开始施行](条文补录14201.lean#L129) |
| [海口市噪声污染防治办法](原文/海口市噪声污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ddd9d9650db7) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L224) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 及时办理](条文补录1201.lean#L91) · [第 6 条 · 义务](行为规范001.lean#L302) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L306) · [第 9 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 10 条 · 加强工作](条文补录1701.lean#L25) · [11](海口市噪声污染防治办法.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L310) · [第 13 条 · 明示途径核对](条文补录2701.lean#L77) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 16 条 · 条件禁止](条文补录401.lean#L184) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 19 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 罚款区间](数值规则.lean#L132) · [第 22 条 · 罚款区间](条文补录001.lean#L780) · [第 23 条 · 罚款区间](条文补录001.lean#L793) · [第 24 条 · 罚款区间](条文补录001.lean#L808) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 28 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 29 条 · 何时开始施行](条文补录14201.lean#L143) |
| [海口市城乡规划条例](原文/海口市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L242) · [第 3 条 · 结合特定情况办理](条文补录1801.lean#L64) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 8 条 · 普遍义务](条文补录701.lean#L66) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 10 条 · 日数余量](条文补录001.lean#L824) · [第 11 条 · 办理管理主体](条文补录2201.lean#L155) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 13 条 · 日数余量](条文补录001.lean#L837) · [第 14 条 · 通知告知要求](条文补录2401.lean#L76) · [15](海口市城乡规划条例.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L851) · [第 17 条 · 法律法规转致](条文补录1001.lean#L78) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 20 条 · 日数余量](条文补录001.lean#L865) · [21](海口市城乡规划条例.lean#L44) · [第 22 条 · 组织实施主体](条文补录2201.lean#L168) · [第 23 条 · 阶段义务](条文补录501.lean#L67) · [第 24 条 · 数量下限](条文补录101.lean#L133) · [第 25 条 · 阶段义务](条文补录501.lean#L80) · [第 26 条 · 义务](行为规范001.lean#L317) · [第 27 条 · 义务](行为规范001.lean#L321) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 31 条 · 组织职责核对](条文补录2801.lean#L52) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 33 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 34 条 · 工作日数余量](条文补录001.lean#L879) · [第 35 条 · 工作日数余量](条文补录001.lean#L892) · [第 36 条 · 工作日数余量](条文补录001.lean#L906) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 38 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 39 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 40 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 41 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 42 条 · 分句条件义务](条文补录601.lean#L118) · [第 43 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 44 条 · 工作日数余量](条文补录001.lean#L924) · [第 45 条 · 工作日数余量](条文补录001.lean#L947) · [第 46 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 48 条 · 数量上限](条文补录101.lean#L146) · [第 49 条 · 数量上限](条文补录101.lean#L159) · [第 50 条 · 工作日数余量](条文补录001.lean#L962) · [第 51 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 52 条 · 义务](行为规范001.lean#L325) · [第 53 条 · 工作日数余量](条文补录001.lean#L977) · [第 54 条 · 条件下的两项禁止](条文补录601.lean#L131) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 56 条 · 分句条件义务](条文补录601.lean#L144) · [第 57 条 · 阶段义务](条文补录501.lean#L93) · [第 58 条 · 并列行为核对](条文补录2301.lean#L54) · [第 59 条 · 任一情形](条文补录001.lean#L992) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 61 条 · 任一情形](条文补录001.lean#L1010) · [第 62 条 · 条件义务](条文补录401.lean#L197) · [第 63 条 · 任一情形](条文补录001.lean#L1026) · [第 64 条 · 条件义务](条文补录401.lean#L210) · [第 65 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 66 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 67 条 · 条件义务](条文补录401.lean#L223) · [第 68 条 · 直接负责事项](条文补录801.lean#L146) · [第 69 条 · 及时办理](条文补录1201.lean#L104) · [第 70 条 · 行使条件与完整事项](条文补录2101.lean#L77) · [第 71 条 · 并列公开核对](条文补录2301.lean#L68) · [第 72 条 · 倍数罚款](条文补录101.lean#L170) · [第 73 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 74 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 75 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 76 条 · 任一情形](条文补录001.lean#L1042) · [第 77 条 · 任一情形](条文补录001.lean#L1068) · [第 78 条 · 责令事项核对](条文补录2601.lean#L26) · [第 79 条 · 罚款区间](条文补录001.lean#L1084) · [第 80 条 · 罚款区间](条文补录001.lean#L1097) · [第 81 条 · 罚款区间](条文补录001.lean#L1111) · [第 82 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 83 条 · 期限余量](数值规则.lean#L147) · [第 84 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 85 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 86 条 · 数量上限](条文补录101.lean#L188) · [第 87 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 88 条 · 何时开始施行](条文补录14201.lean#L157) |
| [海口市城市供水排水节约用水管理条例](原文/海口市城市供水排水节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682d02e37706bb) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域边界与适用事项比对](条文补录14822.lean#L11) · [第 3 条 · 机构身份与可选事项记录](条文补录14814.lean#L28) · [第 4 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L23) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 7 条 · 适用语境与履行义务](条文补录14823.lean#L11) · [第 8 条 · 并列工作原则逐项记录](条文补录14817.lean#L12) · [第 9 条 · 适用语境与禁止行为](条文补录14823.lean#L28) · [第 10 条 · 同句分段核对义务与义务](条文补录14816.lean#L12) · [第 11 条 · 转引依据与办理记录](条文补录14810.lean#L10) · [第 12 条 · 主语或事项与履行记录](条文补录14807.lean#L12) · [第 13 条 · 适用语境与履行义务](条文补录14823.lean#L45) · [第 14 条 · 指定事件之后的办理记录](条文补录14808.lean#L10) · [第 15 条 · 禁止](行为规范001.lean#L27) · [第 16 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 17 条 · 报请批准或通过与结果记录](条文补录14819.lean#L13) · [第 18 条 · 制度运行与推行核对](条文补录14811.lean#L11) · [第 19 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 20 条 · 义务](行为规范001.lean#L31) · [第 21 条 · 义务](行为规范001.lean#L35) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 23 条 · 完整前件与应办分支](条文补录14804.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L39) · [第 25 条 · 同句分段核对义务与禁止](条文补录14816.lean#L30) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 28 条 · 并列工作原则逐项记录](条文补录14817.lean#L29) · [29](海口市城市供水排水节约用水管理条例.lean#L11) · [第 30 条 · 同句分段核对义务与可选行为](条文补录14816.lean#L48) · [第 31 条 · 适用语境与履行义务](条文补录14823.lean#L62) · [第 32 条 · 同句分段核对可选行为与义务](条文补录14816.lean#L66) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 34 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 35 条 · 机构身份与职责记录](条文补录14814.lean#L46) · [第 36 条 · 指定事件之后的办理记录](条文补录14808.lean#L26) · [第 37 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L33) · [第 38 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L54) · [第 39 条 · 适用语境与履行义务](条文补录14823.lean#L79) · [第 40 条 · 适用语境与履行义务](条文补录14823.lean#L96) · [第 41 条 · 限定方式与履行义务](条文补录14823.lean#L113) · [第 42 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 43 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 44 条 · 制度运行与推行核对](条文补录14811.lean#L26) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 46 条 · 机构身份与应办事项记录](条文补录14814.lean#L64) · [第 47 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [48](海口市城市供水排水节约用水管理条例.lean#L29) · [第 49 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 50 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L75) · [第 51 条 · 指定主体实际经办的核对](条文补录14813.lean#L10) · [第 52 条 · 同句分段核对义务与禁止](条文补录14816.lean#L84) · [第 53 条 · 主语或事项与履行记录](条文补录14807.lean#L30) · [第 54 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 55 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 56 条 · 义务](行为规范001.lean#L43) · [第 57 条 · 义务](行为规范001.lean#L47) · [第 58 条 · 适用语境与履行义务](条文补录14823.lean#L130) · [第 59 条 · 必经手续要求](条文补录14803.lean#L13) · [第 60 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 61 条 · 机构身份与应办事项记录](条文补录14814.lean#L82) · [第 62 条 · 义务](行为规范001.lean#L51) · [第 63 条 · 制度运行与推行核对](条文补录14811.lean#L41) · [第 64 条 · 可选行为记录](条文补录14815.lean#L12) · [第 65 条 · 适用语境与履行义务](条文补录14823.lean#L147) · [第 66 条 · 直接禁止行为](条文补录14821.lean#L13) · [第 67 条 · 主语或事项与履行记录](条文补录14807.lean#L48) · [第 68 条 · 义务](行为规范001.lean#L55) · [第 69 条 · 义务](行为规范001.lean#L59) · [第 70 条 · 义务](行为规范001.lean#L63) · [第 71 条 · 责令事项及前提核对](条文补录14805.lean#L11) · [第 72 条 · 责令事项及前提核对](条文补录14805.lean#L29) · [第 73 条 · 责令改正事项核对](条文补录14806.lean#L11) · [第 74 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 75 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L96) · [第 76 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L117) · [第 77 条 · 责令事项及前提核对](条文补录14805.lean#L47) · [第 78 条 · 刑事责任分支](条文补录14820.lean#L13) · [第 79 条 · 责令事项及前提核对](条文补录14805.lean#L65) · [第 80 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 81 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 82 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 83 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 84 条 · 追责前提及认定核对](条文补录14805.lean#L83) · [第 85 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L138) · [第 86 条 · 何时开始施行](条文补录14201.lean#L171) |
| [海口市城市环境卫生管理办法](原文/海口市城市环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401682cfd8b66060f) | 29 | [1](海口市城市环境卫生管理办法.lean#L11) · [2](海口市城市环境卫生管理办法.lean#L24) · [3](海口市城市环境卫生管理办法.lean#L37) · [第 4 条 · 义务](行为规范001.lean#L70) · [5](海口市城市环境卫生管理办法.lean#L50) · [6](海口市城市环境卫生管理办法.lean#L66) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [8](海口市城市环境卫生管理办法.lean#L79) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [11](海口市城市环境卫生管理办法.lean#L98) · [12](海口市城市环境卫生管理办法.lean#L112) · [第 13 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L9) · [14](海口市城市环境卫生管理办法.lean#L126) · [15](海口市城市环境卫生管理办法.lean#L140) · [16](海口市城市环境卫生管理办法.lean#L154) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [18](海口市城市环境卫生管理办法.lean#L168) · [19](海口市城市环境卫生管理办法.lean#L284) · [第 20 条 · 义务](行为规范001.lean#L74) · [第 21 条 · 义务](行为规范001.lean#L78) · [22](海口市城市环境卫生管理办法.lean#L181) · [23](海口市城市环境卫生管理办法.lean#L195) · [24](海口市城市环境卫生管理办法.lean#L209) · [25](海口市城市环境卫生管理办法.lean#L222) · [第 26 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [27](海口市城市环境卫生管理办法.lean#L235) · [28](海口市城市环境卫生管理办法.lean#L248) · [29](海口市城市环境卫生管理办法.lean#L261) |
| [海口市城市管理综合行政执法条例](原文/海口市城市管理综合行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e96678ebd42a3) | 47 | [1](海口市城市管理综合行政执法条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L324) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [4](海口市城市管理综合行政执法条例.lean#L24) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L378) · [第 8 条 · 配合职责核对](条文补录2801.lean#L65) · [9](海口市城市管理综合行政执法条例.lean#L38) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [11](海口市城市管理综合行政执法条例.lean#L51) · [第 12 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L382) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 分句条件禁止](条文补录601.lean#L196) · [第 16 条 · 数量下限](条文补录101.lean#L251) · [第 17 条 · 义务](行为规范001.lean#L386) · [第 18 条 · 义务](行为规范001.lean#L390) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 20 条 · 分句条件义务](条文补录601.lean#L222) · [第 21 条 · 日数余量](条文补录001.lean#L1574) · [第 22 条 · 条件许可行为](条文补录901.lean#L129) · [第 23 条 · 及时办理](条文补录1201.lean#L130) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 日数余量](条文补录001.lean#L1592) · [第 26 条 · 义务](行为规范001.lean#L394) · [第 27 条 · 分句条件义务](条文补录601.lean#L235) · [28](海口市城市管理综合行政执法条例.lean#L64) · [第 29 条 · 并列两项任务](条文补录1101.lean#L182) · [第 30 条 · 日数余量](条文补录001.lean#L1606) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 32 条 · 期限余量](数值规则.lean#L187) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 34 条 · 义务](行为规范001.lean#L398) · [第 35 条 · 及时办理](条文补录1201.lean#L143) · [第 36 条 · 加强工作](条文补录1701.lean#L38) · [第 37 条 · 义务](行为规范001.lean#L402) · [38](海口市城市管理综合行政执法条例.lean#L84) · [39](海口市城市管理综合行政执法条例.lean#L97) · [第 40 条 · 义务](行为规范001.lean#L406) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 条件义务](条文补录401.lean#L288) · [第 43 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 45 条 · 任一情形](条文补录001.lean#L1624) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 47 条 · 何时开始施行](条文补录14201.lean#L213) |
| [海口市城市绿线管理办法](原文/海口市城市绿线管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fd8095042) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 6 条 · 期限余量](数值规则.lean#L203) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 8 条 · 工作日数余量](条文补录001.lean#L1642) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [11](海口市城市绿线管理办法.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L413) · [第 13 条 · 工作日数余量](条文补录001.lean#L1656) · [第 14 条 · 条件义务](条文补录401.lean#L301) · [第 15 条 · 义务](行为规范001.lean#L417) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 18 条 · 禁止](行为规范001.lean#L421) · [第 19 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 20 条 · 单独分句中的履行义务](条文补录16401.lean#L65) · [第 21 条 · 并列公开核对](条文补录2301.lean#L82) · [第 22 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 23 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L1675) · [第 25 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L96) · [第 26 条 · 办理管理主体](条文补录2201.lean#L194) · [第 27 条 · 何时开始施行](条文补录14201.lean#L227) |
| [海口市城镇园林绿化条例](原文/海口市城镇园林绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dbd74d8076093) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 并列原则核对](条文补录1401.lean#L117) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 8 条 · 义务](行为规范001.lean#L439) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 10 条 · 义务](行为规范001.lean#L443) · [第 11 条 · 义务](行为规范001.lean#L447) · [第 12 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 13 条 · 比例下限](条文补录101.lean#L263) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 15 条 · 义务](行为规范001.lean#L451) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L245) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 19 条 · 并列两项任务](条文补录1101.lean#L195) · [第 20 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 21 条 · 两项禁止](条文补录601.lean#L248) · [第 22 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L140) · [第 23 条 · 阶段义务](条文补录501.lean#L132) · [第 24 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 25 条 · 数量下限](条文补录101.lean#L282) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 27 条 · 任一情形](条文补录001.lean#L1701) · [第 28 条 · 数量下限](条文补录101.lean#L294) · [第 29 条 · 义务与禁止](条文补录601.lean#L261) · [第 30 条 · 禁止行为](条文补录001.lean#L1721) · [第 31 条 · 工作日数余量](条文补录001.lean#L1745) · [第 32 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 33 条 · 义务](行为规范001.lean#L455) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 35 条 · 制定文件](条文补录1601.lean#L207) · [第 36 条 · 加强工作](条文补录1701.lean#L51) · [第 37 条 · 主体许可行为](条文补录901.lean#L142) · [第 38 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L113) · [第 39 条 · 罚款区间](条文补录001.lean#L1760) · [第 40 条 · 罚款区间](数值规则.lean#L231) · [第 41 条 · 罚款区间](条文补录001.lean#L1773) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 43 条 · 责令事项核对](条文补录2601.lean#L54) · [第 44 条 · 罚款区间](条文补录001.lean#L1786) · [第 45 条 · 罚款区间](条文补录001.lean#L1803) · [第 46 条 · 罚款区间](条文补录001.lean#L1816) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 48 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 51 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [52](海口市城镇园林绿化条例.lean#L11) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 54 条 · 何时开始施行](条文补录14201.lean#L241) |
| [海口市志愿服务条例](原文/海口市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L477) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 10 条 · 可选行为记录](条文补录9901.lean#L31) · [第 11 条 · 条件义务](条文补录401.lean#L405) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 13 条 · 分项义务](条文补录301.lean#L399) · [第 14 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 15 条 · 义务](行为规范001.lean#L481) · [第 16 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 17 条 · 分项义务](条文补录301.lean#L419) · [第 18 条 · 义务限定核对·行为方式](条文补录10001.lean#L54) · [第 19 条 · 义务](行为规范001.lean#L485) · [第 20 条 · 条件下的两项禁止](条文补录601.lean#L339) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [23](海口市志愿服务条例.lean#L11) · [第 24 条 · 并列义务](条文补录401.lean#L418) · [第 25 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 28 条 · 可选办理方式](条文补录3101.lean#L138) · [第 29 条 · 鼓励事项](条文补录1501.lean#L166) · [第 30 条 · 加强工作](条文补录1701.lean#L64) · [第 31 条 · 可选办理方式](条文补录3101.lean#L152) · [第 32 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L489) · [第 34 条 · 制定编制主体](条文补录2201.lean#L233) · [第 35 条 · 主体许可行为](条文补录901.lean#L168) · [第 36 条 · 鼓励事项](条文补录1501.lean#L180) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 39 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 40 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 42 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L147) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 44 条 · 何时开始施行](条文补录001.lean#L2003) |
| [海口市房屋安全管理条例](原文/海口市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280da8374e18) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [3](海口市房屋安全管理条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L311) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 义务](行为规范001.lean#L519) · [第 7 条 · 职责分工事项](条文补录801.lean#L326) · [第 8 条 · 分句条件义务](条文补录601.lean#L365) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 10 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 11 条 · 办理事项与权限核对](条文补录14812.lean#L12) · [第 12 条 · 依法办理主体核对](条文补录14809.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L431) · [第 14 条 · 分项禁止](条文补录301.lean#L441) · [第 15 条 · 及时办理](条文补录1201.lean#L208) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 17 条 · 条件义务](条文补录401.lean#L444) · [第 18 条 · 条件义务](条文补录401.lean#L457) · [第 19 条 · 清单义务适用](条文补录2001.lean#L167) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 21 条 · 义务](行为规范001.lean#L523) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L378) · [第 23 条 · 阶段义务](条文补录501.lean#L184) · [第 24 条 · 两项禁止](条文补录601.lean#L391) · [25](海口市房屋安全管理条例.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L527) · [第 27 条 · 期限余量](数值规则.lean#L278) · [第 28 条 · 完整前件与可选分支](条文补录14804.lean#L28) · [第 29 条 · 条件义务](条文补录401.lean#L470) · [第 30 条 · 日数余量](条文补录001.lean#L2159) · [第 31 条 · 及时办理](条文补录1201.lean#L221) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 33 条 · 阶段禁止](条文补录501.lean#L197) · [第 34 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 条件许可行为](条文补录901.lean#L194) · [第 36 条 · 机构身份与应办事项记录](条文补录14814.lean#L100) · [第 37 条 · 鼓励事项](条文补录1501.lean#L194) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 39 条 · 数量下限](条文补录101.lean#L321) · [第 40 条 · 分句条件义务](条文补录601.lean#L404) · [第 41 条 · 前件合读与选择办理](条文补录15301.lean#L299) · [第 42 条 · 阶段义务](条文补录501.lean#L223) · [第 43 条 · 义务](行为规范001.lean#L531) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 45 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 46 条 · 义务](行为规范001.lean#L535) · [第 47 条 · 分句条件义务](条文补录601.lean#L417) · [第 48 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 49 条 · 及时办理](条文补录1201.lean#L234) · [第 50 条 · 加强工作](条文补录1701.lean#L77) · [第 51 条 · 义务](行为规范001.lean#L539) · [第 52 条 · 阶段义务](条文补录501.lean#L236) · [第 53 条 · 立即办理](条文补录1201.lean#L247) · [第 54 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 56 条 · 罚款区间](条文补录001.lean#L2173) · [第 57 条 · 罚款区间](条文补录001.lean#L2186) · [第 58 条 · 罚款区间](条文补录001.lean#L2199) · [第 59 条 · 罚款区间](条文补录001.lean#L2212) · [第 60 条 · 罚款区间](条文补录001.lean#L2226) · [第 61 条 · 罚款区间](条文补录001.lean#L2242) · [第 62 条 · 罚款区间](条文补录001.lean#L2255) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 65 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 66 条 · 参照执行与事项核对](条文补录8501.lean#L67) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 68 条 · 何时开始施行](条文补录14401.lean#L14) |
| [海口市扬尘污染防治办法](原文/海口市扬尘污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 及时办理](条文补录1201.lean#L260) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 7 条 · 并列行为核对](条文补录2301.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L553) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 明确事项核对](条文补录3001.lean#L51) · [第 11 条 · 并列三项任务](条文补录1101.lean#L234) · [第 12 条 · 阶段义务](条文补录501.lean#L262) · [第 13 条 · 条件义务](条文补录401.lean#L509) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [16](海口市扬尘污染防治办法.lean#L11) · [第 17 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L522) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 21 条 · 分句条件义务](条文补录601.lean#L430) · [第 22 条 · 义务](行为规范001.lean#L557) · [第 23 条 · 义务](行为规范001.lean#L561) · [第 24 条 · 制定文件](条文补录1601.lean#L298) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 26 条 · 办理依据核对](条文补录3801.lean#L40) · [第 27 条 · 并列行为核对](条文补录2301.lean#L138) · [第 28 条 · 主体许可行为](条文补录901.lean#L220) · [第 29 条 · 义务](行为规范001.lean#L565) · [第 30 条 · 罚款区间](条文补录001.lean#L2344) · [第 31 条 · 罚款区间](数值规则.lean#L308) · [第 32 条 · 罚款区间](条文补录001.lean#L2360) · [第 33 条 · 罚款区间](条文补录001.lean#L2376) · [第 34 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L155) · [第 35 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 37 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 38 条 · 办理管理主体](条文补录2201.lean#L259) · [第 39 条 · 何时开始施行](条文补录14201.lean#L297) |
| [海口市智慧城市促进条例](原文/海口市智慧城市促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L87) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 并列四项任务](条文补录1101.lean#L247) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 推进职责核对](条文补录2801.lean#L91) · [第 7 条 · 并列三项任务](条文补录1101.lean#L260) · [第 8 条 · 义务](行为规范001.lean#L572) · [第 9 条 · 义务](行为规范001.lean#L576) · [第 10 条 · 直接负责事项](条文补录801.lean#L371) · [11](海口市智慧城市促进条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L580) · [第 13 条 · 义务](行为规范001.lean#L584) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 15 条 · 义务](行为规范001.lean#L588) · [第 16 条 · 并列两项任务](条文补录1101.lean#L273) · [第 17 条 · 义务](行为规范001.lean#L592) · [第 18 条 · 义务](行为规范001.lean#L596) · [第 19 条 · 义务](行为规范001.lean#L600) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 并列四项任务](条文补录1101.lean#L286) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 23 条 · 并列三项任务](条文补录1101.lean#L299) · [第 24 条 · 并列四项任务](条文补录1101.lean#L312) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 26 条 · 义务](行为规范001.lean#L604) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 并列五项任务](条文补录1101.lean#L325) · [29](海口市智慧城市促进条例.lean#L45) · [第 30 条 · 并列三项任务](条文补录1101.lean#L338) · [第 31 条 · 推动职责核对](条文补录2801.lean#L104) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 33 条 · 并列四项任务](条文补录1101.lean#L351) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 35 条 · 并列两项任务](条文补录1101.lean#L364) · [第 36 条 · 推进职责核对](条文补录2801.lean#L117) · [第 37 条 · 并列三项任务](条文补录1101.lean#L377) · [第 38 条 · 并列三项任务](条文补录1101.lean#L390) · [第 39 条 · 义务](行为规范001.lean#L608) · [第 40 条 · 并列三项任务](条文补录1101.lean#L403) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 42 条 · 何时开始施行](条文补录001.lean#L2389) |
| [海口市民办教育促进和管理办法](原文/海口市民办教育促进和管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f706860e5) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [2](海口市民办教育促进和管理办法.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L615) · [第 4 条 · 义务](行为规范001.lean#L619) · [第 5 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L623) · [第 7 条 · 组织职责核对](条文补录2801.lean#L130) · [第 8 条 · 数量下限](条文补录101.lean#L345) · [第 9 条 · 期限余量](数值规则.lean#L321) · [第 10 条 · 可选行为记录](条文补录9901.lean#L50) · [第 11 条 · 义务](行为规范001.lean#L627) · [第 12 条 · 义务](行为规范001.lean#L631) · [第 13 条 · 并列两项任务](条文补录1101.lean#L416) · [第 14 条 · 条件许可行为](条文补录901.lean#L233) · [第 15 条 · 分句条件义务](条文补录601.lean#L443) · [第 16 条 · 登记备案要求](条文补录2401.lean#L115) · [第 17 条 · 规定要求核对](条文补录1401.lean#L182) · [第 18 条 · 分句条件义务](条文补录601.lean#L456) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 23 条 · 义务](行为规范001.lean#L635) · [第 24 条 · 可选决策程序](条文补录3101.lean#L166) · [第 25 条 · 加强工作](条文补录1701.lean#L90) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 29 条 · 义务](行为规范001.lean#L639) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 31 条 · 可选办理方式](条文补录3101.lean#L180) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 33 条 · 责令改正主体](条文补录2201.lean#L272) · [第 34 条 · 条件义务](条文补录401.lean#L535) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 36 条 · 处理依据转引核对](条文补录13701.lean#L191) · [第 37 条 · 办理管理主体](条文补录2201.lean#L285) · [第 38 条 · 何时开始施行](条文补录14201.lean#L311) |
| [海口市湾长制规定](原文/海口市湾长制规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 明确事项核对](条文补录3001.lean#L64) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L250) · [7](海口市湾长制规定.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L715) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 10 条 · 公示公开要求](条文补录2401.lean#L154) · [第 11 条 · 周期办理](条文补录1201.lean#L273) · [第 12 条 · 组织职责核对](条文补录2801.lean#L143) · [第 13 条 · 并列方式核对](条文补录2301.lean#L152) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 15 条 · 条件义务](条文补录401.lean#L574) · [第 16 条 · 条件与行为同案核对](条文补录8201.lean#L41) · [第 17 条 · 并列依据核对](条文补录2301.lean#L166) · [第 18 条 · 义务](行为规范001.lean#L719) · [第 19 条 · 义务](行为规范001.lean#L723) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 22 条 · 义务](行为规范001.lean#L727) · [第 23 条 · 按项核对择一事由](条文补录9301.lean#L267) · [第 24 条 · 办理管理主体](条文补录2201.lean#L311) · [第 25 条 · 何时开始施行](条文补录001.lean#L2461) |
| [海口市湿地保护若干规定](原文/海口市湿地保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880) | 30 | [1](海口市湿地保护若干规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L524) · [第 3 条 · 数量上限](条文补录101.lean#L362) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 6 条 · 直接负责事项](条文补录801.lean#L401) · [第 7 条 · 义务](行为规范001.lean#L734) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 义务](行为规范001.lean#L738) · [第 10 条 · 义务与禁止](条文补录601.lean#L495) · [第 11 条 · 普遍禁止](条文补录701.lean#L92) · [12](海口市湿地保护若干规定.lean#L24) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L314) · [第 15 条 · 义务](行为规范001.lean#L742) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 17 条 · 义务](行为规范001.lean#L746) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 20 条 · 参照事件与行动次序核对](条文补录8201.lean#L56) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 22 条 · 义务](行为规范001.lean#L750) · [第 23 条 · 义务](行为规范001.lean#L754) · [第 24 条 · 义务](行为规范001.lean#L758) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 26 条 · 罚款区间](数值规则.lean#L376) · [第 27 条 · 罚款区间](条文补录001.lean#L2474) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 29 条 · 办理管理主体](条文补录2201.lean#L324) · [第 30 条 · 何时开始施行](条文补录001.lean#L2488) |
| [海口市烟花爆竹管理若干规定](原文/海口市烟花爆竹管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688821c1f14f3) | 24 | [1](海口市烟花爆竹管理若干规定.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L540) · [第 3 条 · 直接负责事项](条文补录801.lean#L416) · [4](海口市烟花爆竹管理若干规定.lean#L24) · [第 5 条 · 并列两项任务](条文补录1101.lean#L442) · [6](海口市烟花爆竹管理若干规定.lean#L38) · [7](海口市烟花爆竹管理若干规定.lean#L55) · [8](海口市烟花爆竹管理若干规定.lean#L78) · [第 9 条 · 条件义务](条文补录401.lean#L587) · [10](海口市烟花爆竹管理若干规定.lean#L92) · [11](海口市烟花爆竹管理若干规定.lean#L105) · [12](海口市烟花爆竹管理若干规定.lean#L119) · [第 13 条 · 条件义务](条文补录401.lean#L600) · [14](海口市烟花爆竹管理若干规定.lean#L133) · [15](海口市烟花爆竹管理若干规定.lean#L147) · [第 16 条 · 罚款区间](条文补录001.lean#L2501) · [第 17 条 · 罚款区间](数值规则.lean#L389) · [第 18 条 · 罚款区间](条文补录001.lean#L2514) · [第 19 条 · 罚款区间](条文补录001.lean#L2528) · [第 20 条 · 罚款区间](条文补录001.lean#L2541) · [第 21 条 · 处理依据转引核对](条文补录13701.lean#L245) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 23 条 · 办理管理主体](条文补录2201.lean#L337) · [第 24 条 · 何时开始施行](条文补录14401.lean#L28) |
| [海口市爱国卫生管理办法](原文/海口市爱国卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 5 条 · 义务](行为规范001.lean#L788) · [第 6 条 · 明示途径核对](条文补录2701.lean#L116) · [第 7 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 8 条 · 鼓励事项](条文补录1501.lean#L250) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 决定审批主体](条文补录2201.lean#L350) · [第 11 条 · 分项义务](条文补录301.lean#L619) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 13 条 · 村居委员会职责](条文补录701.lean#L118) · [第 14 条 · 义务](行为规范001.lean#L792) · [第 15 条 · 组织开展活动](条文补录1701.lean#L103) · [第 16 条 · 并列三项任务](条文补录1101.lean#L455) · [第 17 条 · 义务](行为规范001.lean#L796) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 19 条 · 义务](行为规范001.lean#L800) · [第 20 条 · 结合特定情况办理](条文补录1801.lean#L207) · [第 21 条 · 组织开展职责核对](条文补录2801.lean#L156) · [第 22 条 · 列举禁令的行为命中](条文补录12801.lean#L46) · [第 23 条 · 制定编制主体](条文补录2201.lean#L363) · [第 24 条 · 组织开展活动](条文补录1701.lean#L116) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 并列五项任务](条文补录1101.lean#L468) · [第 28 条 · 数量下限](条文补录101.lean#L386) · [第 29 条 · 标准规范核对](条文补录1401.lean#L234) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 32 条 · 分句条件义务](条文补录601.lean#L508) · [第 33 条 · 办理管理主体](条文补录2201.lean#L376) · [第 34 条 · 必经手续要求](条文补录3501.lean#L41) · [第 35 条 · 禁止行为](条文补录002.lean#L27) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 38 条 · 及时办理](条文补录1201.lean#L299) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L402) · [40](海口市爱国卫生管理办法.lean#L11) · [第 41 条 · 阶段义务](条文补录501.lean#L327) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L312) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 44 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 45 条 · 罚款区间](条文补录002.lean#L48) · [第 46 条 · 罚款区间](数值规则.lean#L415) · [第 47 条 · 罚款区间](条文补录002.lean#L62) · [第 48 条 · 罚款区间](条文补录002.lean#L77) · [第 49 条 · 罚款区间](条文补录002.lean#L93) · [第 50 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 51 条 · 罚款区间](条文补录002.lean#L106) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 54 条 · 办理管理主体](条文补录2201.lean#L389) · [第 55 条 · 何时开始施行](条文补录14201.lean#L356) |
| [海口市病媒生物预防控制管理办法](原文/海口市病媒生物预防控制管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01850fd61e4706a9) | 40 | [1](海口市病媒生物预防控制管理办法.lean#L11) · [2](海口市病媒生物预防控制管理办法.lean#L24) · [3](海口市病媒生物预防控制管理办法.lean#L37) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 5 条 · 分项义务](条文补录301.lean#L726) · [第 6 条 · 直接负责事项](条文补录801.lean#L476) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 8 条 · 并列义务](条文补录401.lean#L678) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 10 条 · 主体权利行使](条文补录901.lean#L376) · [11](海口市病媒生物预防控制管理办法.lean#L50) · [12](海口市病媒生物预防控制管理办法.lean#L63) · [13](海口市病媒生物预防控制管理办法.lean#L81) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L551) · [第 16 条 · 分项义务](条文补录301.lean#L748) · [17](海口市病媒生物预防控制管理办法.lean#L96) · [18](海口市病媒生物预防控制管理办法.lean#L110) · [19](海口市病媒生物预防控制管理办法.lean#L123) · [20](海口市病媒生物预防控制管理办法.lean#L136) · [21](海口市病媒生物预防控制管理办法.lean#L150) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [23](海口市病媒生物预防控制管理办法.lean#L163) · [第 24 条 · 条件许可行为](条文补录901.lean#L389) · [第 25 条 · 期限余量](数值规则.lean#L469) · [26](海口市病媒生物预防控制管理办法.lean#L177) · [27](海口市病媒生物预防控制管理办法.lean#L190) · [第 28 条 · 社会公开](条文补录1201.lean#L338) · [29](海口市病媒生物预防控制管理办法.lean#L203) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [31](海口市病媒生物预防控制管理办法.lean#L216) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 33 条 · 工作日数余量](条文补录002.lean#L437) · [第 34 条 · 前件合读与选择办理](条文补录15301.lean#L605) · [第 35 条 · 罚款区间](条文补录002.lean#L450) · [第 36 条 · 罚款区间](条文补录002.lean#L467) · [37](海口市病媒生物预防控制管理办法.lean#L232) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 39 条 · 办理管理主体](条文补录2201.lean#L441) · [40](海口市病媒生物预防控制管理办法.lean#L245) |
| [海口市非物质文化遗产保护规定](原文/海口市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2ac2cdce1d82) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [3](海口市非物质文化遗产保护规定.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L545) · [第 5 条 · 直接负责事项](条文补录801.lean#L536) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 7 条 · 义务](行为规范001.lean#L968) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L558) · [第 9 条 · 主体许可行为](条文补录901.lean#L428) · [第 10 条 · 义务](行为规范001.lean#L972) · [第 11 条 · 义务](行为规范001.lean#L976) · [第 12 条 · 禁止](行为规范001.lean#L980) · [第 13 条 · 义务](行为规范001.lean#L984) · [第 14 条 · 会同办理](条文补录1201.lean#L364) · [第 15 条 · 义务](行为规范001.lean#L988) · [第 16 条 · 义务](行为规范001.lean#L992) · [第 17 条 · 支持事项](条文补录1501.lean#L376) · [第 18 条 · 义务](行为规范001.lean#L996) · [第 19 条 · 鼓励事项](条文补录1501.lean#L390) · [第 20 条 · 并列三项任务](条文补录1101.lean#L572) · [第 21 条 · 鼓励事项](条文补录1501.lean#L404) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 23 条 · 明示途径核对](条文补录2701.lean#L168) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L571) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 27 条 · 何时开始施行](条文补录002.lean#L607) |
| [海口市革命历史文化保护传承条例](原文/海口市革命历史文化保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L102) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 5 条 · 依规办理核对](条文补录3801.lean#L54) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L1003) · [第 8 条 · 期限余量](数值规则.lean#L533) · [9](海口市革命历史文化保护传承条例.lean#L11) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L584) · [第 11 条 · 义务](行为规范001.lean#L1007) · [第 12 条 · 条件义务](条文补录401.lean#L756) · [第 13 条 · 禁止行为](条文补录002.lean#L620) · [第 14 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 15 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 16 条 · 分项义务](条文补录301.lean#L822) · [第 17 条 · 条件义务](条文补录401.lean#L769) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 20 条 · 免费办理](条文补录1201.lean#L377) · [第 21 条 · 义务](行为规范001.lean#L1011) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 25 条 · 责任转致核对](条文补录3301.lean#L96) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 27 条 · 何时开始施行](条文补录002.lean#L640) |
| [海口市传统村落保护规定](原文/海口市传统村落保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 分项义务](条文补录301.lean#L54) · [第 6 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 7 条 · 主体许可行为](条文补录901.lean#L64) · [第 8 条 · 规划方案核对](条文补录1401.lean#L13) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 规划方案核对](条文补录1401.lean#L26) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 12 条 · 禁止行为](条文补录001.lean#L74) · [第 13 条 · 普遍禁止](条文补录701.lean#L14) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 并列五项任务](条文补录1101.lean#L52) · [第 16 条 · 会同办理](条文补录1201.lean#L39) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L65) · [第 19 条 · 并列三项任务](条文补录1101.lean#L78) · [第 20 条 · 鼓励事项](条文补录1501.lean#L12) · [第 21 条 · 罚款区间](条文补录001.lean#L93) · [第 22 条 · 罚款区间](数值规则.lean#L39) · [第 23 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 24 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 25 条 · 何时开始施行](条文补录001.lean#L107) |
| [海口市促进会展业发展条例](原文/海口市促进会展业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e20afae019e2a2a22121f48) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L134) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L138) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L142) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L146) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L150) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 20 条 · 义务](行为规范001.lean#L154) · [第 21 条 · 义务](行为规范001.lean#L158) · [第 22 条 · 鼓励事项](条文补录1501.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L162) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L166) · [第 26 条 · 义务](行为规范001.lean#L170) · [第 27 条 · 分项禁止](条文补录301.lean#L92) · [第 28 条 · 并列义务](条文补录401.lean#L41) · [第 29 条 · 义务](行为规范001.lean#L174) · [第 30 条 · 义务](行为规范001.lean#L178) · [第 31 条 · 责任转致核对](条文补录3301.lean#L12) · [32](施行日期.lean#L1) |
| [海口市农村人居环境整治规定](原文/海口市农村人居环境整治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c9b11816b49ca) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 结合关系核对](条文补录2701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L215) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L219) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 10 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L223) · [第 12 条 · 义务](行为规范001.lean#L227) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 14 条 · 鼓励事项](条文补录1501.lean#L54) · [第 15 条 · 并列两项任务](条文补录1101.lean#L91) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L231) · [第 18 条 · 并列两项任务](条文补录1101.lean#L104) · [第 19 条 · 办理程度核对](条文补录2501.lean#L65) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L97) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 罚款区间](条文补录001.lean#L463) · [第 24 条 · 罚款区间](数值规则.lean#L65) · [第 25 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 26 条 · 何时开始施行](条文补录001.lean#L476) |
| [海口市出租汽车客运管理条例](原文/海口市出租汽车客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f96962dba) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 机构身份与可选事项记录](条文补录14814.lean#L10) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 全部条件](条文补录001.lean#L489) · [第 11 条 · 全部条件](条文补录001.lean#L509) · [第 12 条 · 全部条件](条文补录001.lean#L527) · [第 13 条 · 义务](行为规范001.lean#L238) · [第 14 条 · 义务](行为规范001.lean#L242) · [第 15 条 · 清单义务适用](条文补录2001.lean#L111) · [第 16 条 · 期限余量](数值规则.lean#L78) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 18 条 · 数量上限](条文补录101.lean#L95) · [第 19 条 · 日数余量](条文补录001.lean#L548) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 21 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 23 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 24 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 25 条 · 分项义务](条文补录301.lean#L135) · [第 26 条 · 为字限定与同案行为核对](条文补录8101.lean#L41) · [第 27 条 · 分项义务](条文补录301.lean#L158) · [第 28 条 · 两项禁止](条文补录601.lean#L53) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 31 条 · 义务](行为规范001.lean#L246) · [第 32 条 · 义务](行为规范001.lean#L250) · [第 33 条 · 阶段义务](条文补录501.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L254) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 37 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L30) · [第 38 条 · 日数余量](条文补录001.lean#L566) · [第 39 条 · 公示公开要求](条文补录2401.lean#L37) · [第 40 条 · 罚款区间](条文补录001.lean#L582) · [第 41 条 · 罚款区间](条文补录001.lean#L596) · [第 42 条 · 罚款区间](条文补录001.lean#L611) · [第 43 条 · 罚款区间](条文补录001.lean#L624) · [第 44 条 · 罚款区间](条文补录001.lean#L637) · [第 45 条 · 罚款区间](条文补录001.lean#L653) · [第 46 条 · 罚款区间](条文补录001.lean#L667) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 48 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 49 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 50 条 · 何时开始施行](条文补录14201.lean#L87) |
| [海口市制定地方性法规条例](原文/海口市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 5 条 · 结合情形核对](条文补录2701.lean#L25) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 7 条 · 义务](行为规范001.lean#L261) · [第 8 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L48) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 编制文件](条文补录1601.lean#L77) · [第 11 条 · 办理程度核对](条文补录2501.lean#L78) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 13 条 · 主体许可行为](条文补录901.lean#L77) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 21 条 · 条件义务](条文补录401.lean#L106) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 28 条 · 过半数](条文补录101.lean#L109) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 31 条 · 决定审批主体](条文补录2201.lean#L64) · [第 32 条 · 阶段义务](条文补录501.lean#L54) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 34 条 · 决定审批主体](条文补录2201.lean#L77) · [第 35 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 36 条 · 决定审批主体](条文补录2201.lean#L90) · [第 37 条 · 可选办理方式](条文补录3101.lean#L110) · [第 38 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 41 条 · 数量下限](条文补录101.lean#L122) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 报告报送要求](条文补录2401.lean#L50) · [第 44 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 45 条 · 期限余量](数值规则.lean#L93) · [第 46 条 · 制定编制主体](条文补录2201.lean#L103) · [第 47 条 · 登记备案要求](条文补录2401.lean#L63) · [第 48 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 50 条 · 决定审批主体](条文补录2201.lean#L116) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 53 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 54 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 55 条 · 并列行为核对](条文补录2301.lean#L40) · [第 56 条 · 条件义务](条文补录401.lean#L119) · [第 57 条 · 条件义务](条文补录401.lean#L132) · [第 58 条 · 主体许可行为](条文补录901.lean#L90) · [第 59 条 · 并列两项任务](条文补录1101.lean#L117) · [第 60 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 62 条 · 何时开始施行](条文补录14201.lean#L101) |
| [海口市城市公共交通客运管理条例](原文/海口市城市公共交通客运管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cff4f2b5e) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L161) · [第 4 条 · 并列原则核对](条文补录1401.lean#L78) · [第 5 条 · 办理程度核对](条文补录2501.lean#L143) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 7 条 · 并列两项任务](条文补录1101.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L332) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 10 条 · 义务](行为规范001.lean#L336) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 义务](行为规范001.lean#L340) · [第 13 条 · 任一情形](条文补录001.lean#L1124) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L104) · [第 16 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L344) · [第 18 条 · 规定要求核对](条文补录1401.lean#L91) · [第 19 条 · 禁止](行为规范001.lean#L348) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 21 条 · 清单义务适用](条文补录2001.lean#L139) · [第 22 条 · 义务](行为规范001.lean#L352) · [第 23 条 · 义务](行为规范001.lean#L356) · [第 24 条 · 日数余量](条文补录001.lean#L1139) · [第 25 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 26 条 · 并列禁止记录核对](条文补录10101.lean#L52) · [第 27 条 · 数量上限](条文补录101.lean#L203) · [第 28 条 · 数量上限](条文补录101.lean#L216) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 30 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 31 条 · 分项义务](条文补录301.lean#L260) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 33 条 · 未满周岁](条文补录101.lean#L227) · [第 34 条 · 分句条件义务](条文补录601.lean#L170) · [第 35 条 · 分项义务](条文补录301.lean#L282) · [第 36 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 37 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 38 条 · 提前量](条文补录101.lean#L240) · [第 39 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 41 条 · 及时办理](条文补录1201.lean#L117) · [第 42 条 · 日数余量](条文补录001.lean#L1160) · [第 43 条 · 义务](行为规范001.lean#L360) · [第 44 条 · 义务](行为规范001.lean#L364) · [第 45 条 · 罚款区间](条文补录001.lean#L1173) · [第 46 条 · 罚款区间](条文补录001.lean#L1186) · [第 47 条 · 罚款区间](条文补录001.lean#L1199) · [第 48 条 · 罚款区间](条文补录001.lean#L1212) · [第 49 条 · 罚款区间](条文补录001.lean#L1227) · [第 50 条 · 罚款区间](条文补录001.lean#L1244) · [第 51 条 · 罚款区间](条文补录001.lean#L1257) · [第 52 条 · 罚款区间](条文补录001.lean#L1270) · [第 53 条 · 罚款区间](数值规则.lean#L160) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 55 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 56 条 · 何时开始施行](条文补录14201.lean#L185) |
| [海口市城市容貌管理若干规定](原文/海口市城市容貌管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018489f794e0198c) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 4 条 · 直接负责事项](条文补录801.lean#L176) · [第 5 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 6 条 · 期限余量](数值规则.lean#L173) · [第 7 条 · 日数余量](条文补录001.lean#L1283) · [第 8 条 · 罚款区间](条文补录001.lean#L1298) · [第 9 条 · 罚款区间](条文补录001.lean#L1312) · [第 10 条 · 分句条件义务](条文补录601.lean#L183) · [第 11 条 · 罚款区间](条文补录001.lean#L1328) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 13 条 · 罚款区间](条文补录001.lean#L1341) · [第 14 条 · 罚款区间](条文补录001.lean#L1355) · [第 15 条 · 罚款区间](条文补录001.lean#L1368) · [第 16 条 · 罚款区间](条文补录001.lean#L1382) · [第 17 条 · 罚款区间](条文补录001.lean#L1396) · [第 18 条 · 罚款区间](条文补录001.lean#L1410) · [第 19 条 · 罚款区间](条文补录001.lean#L1424) · [第 20 条 · 条件义务](条文补录401.lean#L249) · [第 21 条 · 罚款区间](条文补录001.lean#L1438) · [第 22 条 · 条件义务](条文补录401.lean#L262) · [第 23 条 · 全部条件](条文补录001.lean#L1452) · [第 24 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 25 条 · 工作日数余量](条文补录001.lean#L1469) · [第 26 条 · 罚款区间](条文补录001.lean#L1484) · [第 27 条 · 分项义务](条文补录301.lean#L303) · [第 28 条 · 罚款区间](条文补录001.lean#L1499) · [第 29 条 · 罚款区间](条文补录001.lean#L1516) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 31 条 · 罚款区间](条文补录001.lean#L1529) · [第 32 条 · 罚款区间](条文补录001.lean#L1547) · [第 33 条 · 条件许可行为](条文补录901.lean#L116) · [第 34 条 · 罚款区间](条文补录001.lean#L1560) · [第 35 条 · 义务](行为规范001.lean#L371) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 39 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 40 条 · 办理管理主体](条文补录2201.lean#L181) · [第 41 条 · 何时开始施行](条文补录14201.lean#L199) |
| [海口市城市黄线管理办法](原文/海口市城市黄线管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L341) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 期限余量](数值规则.lean#L216) · [第 7 条 · 并列行为核对](条文补录2301.lean#L96) · [第 8 条 · 分项义务](条文补录301.lean#L357) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 10 条 · 规划方案核对](条文补录1401.lean#L104) · [第 11 条 · 禁止](行为规范001.lean#L428) · [第 12 条 · 义务](行为规范001.lean#L432) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 14 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 17 条 · 限期指令核对](条文补录2601.lean#L40) · [第 18 条 · 责令事项及前提核对](条文补录13701.lean#L119) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 20 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 21 条 · 办理管理主体](条文补录2201.lean#L207) · [第 22 条 · 何时开始施行](条文补录001.lean#L1688) |
| [海口市居家养老服务条例](原文/海口市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L376) · [第 3 条 · 村居委员会职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L85) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [第 10 条 · 阶段义务](条文补录501.lean#L145) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 13 条 · 鼓励事项](条文补录1501.lean#L110) · [第 14 条 · 义务](行为规范001.lean#L89) · [第 15 条 · 义务](行为规范001.lean#L93) · [第 16 条 · 鼓励事项](条文补录1501.lean#L124) · [第 17 条 · 义务](行为规范001.lean#L97) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 21 条 · 义务](行为规范001.lean#L101) · [第 22 条 · 义务](行为规范001.lean#L105) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 24 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 25 条 · 何时开始施行](条文补录14201.lean#L255) |
| [海口市市政设施管理条例](原文/海口市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b5180b0fd53c1) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 并列两项任务](条文补录1101.lean#L208) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 8 条 · 鼓励事项](条文补录1501.lean#L138) · [第 9 条 · 条件义务](条文补录401.lean#L314) · [第 10 条 · 决定审批主体](条文补录2201.lean#L220) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 12 条 · 义务](行为规范001.lean#L462) · [第 13 条 · 义务](行为规范001.lean#L466) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 15 条 · 分句条件义务](条文补录601.lean#L274) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 条件义务](条文补录401.lean#L327) · [第 18 条 · 标准规范核对](条文补录1401.lean#L130) · [第 19 条 · 并列行为核对](条文补录2301.lean#L110) · [第 20 条 · 条件禁止](条文补录401.lean#L340) · [第 21 条 · 条件义务](条文补录401.lean#L353) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L110) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 25 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L366) · [第 27 条 · 条件义务](条文补录401.lean#L379) · [第 28 条 · 禁止行为](条文补录001.lean#L1829) · [第 29 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L130) · [第 30 条 · 日数余量](条文补录001.lean#L1849) · [第 31 条 · 日数余量](条文补录001.lean#L1867) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 33 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 35 条 · 阶段义务](条文补录501.lean#L171) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 37 条 · 会同办理](条文补录1201.lean#L182) · [第 38 条 · 条件义务](条文补录401.lean#L392) · [第 39 条 · 标准规范核对](条文补录1401.lean#L143) · [第 40 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 41 条 · 义务](行为规范001.lean#L470) · [第 42 条 · 禁止行为](条文补录001.lean#L1887) · [第 43 条 · 期限余量](数值规则.lean#L244) · [第 44 条 · 分句条件义务](条文补录601.lean#L313) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 46 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 47 条 · 直接负责事项](条文补录801.lean#L266) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 50 条 · 禁止行为](条文补录001.lean#L1906) · [第 51 条 · 必经手续要求](条文补录3501.lean#L27) · [第 52 条 · 及时办理](条文补录1201.lean#L195) · [第 53 条 · 罚款区间](条文补录001.lean#L1927) · [第 54 条 · 罚款区间](条文补录001.lean#L1940) · [第 55 条 · 罚款上限](条文补录101.lean#L309) · [第 56 条 · 罚款区间](条文补录001.lean#L1953) · [第 57 条 · 罚款区间](条文补录001.lean#L1972) · [第 58 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 60 条 · 何时开始施行](条文补录001.lean#L1990) |
| [海口市房地产中介服务管理办法](原文/海口市房地产中介服务管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b1e3847018b26a28b4e15b7) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L156) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 7 条 · 清单义务适用](条文补录2001.lean#L153) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 9 条 · 日数余量](条文补录001.lean#L2016) · [第 10 条 · 期限余量](数值规则.lean#L265) · [第 11 条 · 工作日数余量](条文补录001.lean#L2034) · [第 12 条 · 公示公开要求](条文补录2401.lean#L89) · [第 13 条 · 任一情形](条文补录001.lean#L2048) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L172) · [第 17 条 · 禁止行为](条文补录001.lean#L2067) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L216) · [第 19 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L30) · [第 20 条 · 办理程度核对](条文补录2501.lean#L169) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 22 条 · 禁止行为](条文补录001.lean#L2082) · [第 23 条 · 义务](行为规范001.lean#L496) · [第 24 条 · 义务](行为规范001.lean#L500) · [第 25 条 · 义务](行为规范001.lean#L504) · [第 26 条 · 义务](行为规范001.lean#L508) · [第 27 条 · 义务](行为规范001.lean#L512) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 29 条 · 罚款区间](条文补录001.lean#L2105) · [第 30 条 · 罚款区间](条文补录001.lean#L2120) · [第 31 条 · 罚款区间](条文补录001.lean#L2133) · [第 32 条 · 罚款区间](条文补录001.lean#L2146) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L173) · [第 34 条 · 条件许可行为](条文补录901.lean#L181) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 36 条 · 办理管理主体](条文补录2201.lean#L246) · [第 37 条 · 何时开始施行](条文补录14201.lean#L269) |
| [海口市房屋租赁管理条例](原文/海口市房屋租赁管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 并列两项任务](条文补录1101.lean#L221) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 8 条 · 义务](行为规范001.lean#L546) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 10 条 · 任一情形](条文补录001.lean#L2271) · [第 11 条 · 条件义务](条文补录401.lean#L483) · [第 12 条 · 分项义务](条文补录301.lean#L463) · [第 13 条 · 分项义务](条文补录301.lean#L485) · [第 14 条 · 规定要求核对](条文补录1401.lean#L169) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 16 条 · 同句分段核对禁止与义务](条文补录15001.lean#L12) · [第 17 条 · 期限余量](数值规则.lean#L292) · [第 18 条 · 报告报送要求](条文补录2401.lean#L102) · [第 19 条 · 工作日数余量](条文补录001.lean#L2288) · [第 20 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 21 条 · 条件许可行为](条文补录901.lean#L207) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L182) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 27 条 · 并列义务](条文补录401.lean#L496) · [第 28 条 · 阶段义务](条文补录501.lean#L249) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 30 条 · 罚款区间](条文补录001.lean#L2305) · [第 31 条 · 罚款上限](条文补录101.lean#L334) · [第 32 条 · 罚款区间](条文补录001.lean#L2318) · [第 33 条 · 罚款区间](条文补录001.lean#L2331) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 37 条 · 何时开始施行](条文补录14201.lean#L283) |
| [海口市江东新区生态环境保护条例](原文/海口市江东新区生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b8081c6676a65) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 4 条 · 义务](行为规范001.lean#L646) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L650) · [第 9 条 · 义务](行为规范001.lean#L654) · [第 10 条 · 义务](行为规范001.lean#L658) · [第 11 条 · 义务](行为规范001.lean#L662) · [第 12 条 · 义务](行为规范001.lean#L666) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 14 条 · 义务](行为规范001.lean#L670) · [第 15 条 · 义务](行为规范001.lean#L674) · [第 16 条 · 义务](行为规范001.lean#L678) · [第 17 条 · 义务](行为规范001.lean#L682) · [第 18 条 · 义务](行为规范001.lean#L686) · [第 19 条 · 禁止行为](条文补录001.lean#L2402) · [第 20 条 · 义务](行为规范001.lean#L690) · [第 21 条 · 公示公开要求](条文补录2401.lean#L128) · [第 22 条 · 义务](行为规范001.lean#L694) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L209) · [第 24 条 · 罚款区间](数值规则.lean#L335) · [第 25 条 · 罚款区间](条文补录001.lean#L2422) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L227) · [第 27 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L173) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 29 条 · 何时开始施行](条文补录001.lean#L2435) |
| [海口市法律援助若干规定](原文/海口市法律援助若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4e22b49310e) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L137) · [第 3 条 · 阶段义务](条文补录501.lean#L275) · [第 4 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 5 条 · 条件许可行为](条文补录901.lean#L246) · [第 6 条 · 登记备案要求](条文补录2401.lean#L141) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 8 条 · 期限余量](数值规则.lean#L348) · [第 9 条 · 分句条件义务](条文补录601.lean#L469) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 11 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L701) · [第 13 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 14 条 · 何时开始施行](条文补录14201.lean#L325) |
| [海口市消防条例](原文/海口市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L508) · [第 3 条 · 职责分工事项](条文补录801.lean#L386) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 6 条 · 并列三项任务](条文补录1101.lean#L429) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 8 条 · 阶段义务](条文补录501.lean#L288) · [第 9 条 · 鼓励事项](条文补录1501.lean#L222) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 11 条 · 并列义务](条文补录401.lean#L548) · [第 12 条 · 规定要求核对](条文补录1401.lean#L195) · [第 13 条 · 阶段义务](条文补录501.lean#L301) · [第 14 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L66) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 16 条 · 鼓励事项](条文补录1501.lean#L236) · [第 17 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 18 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L45) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L194) · [第 20 条 · 主体许可行为](条文补录901.lean#L259) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L164) · [第 22 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 23 条 · 规定要求核对](条文补录1401.lean#L208) · [第 24 条 · 规定要求核对](条文补录1401.lean#L221) · [第 25 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 26 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L30) · [第 27 条 · 前件合读与选择办理](条文补录15301.lean#L335) · [第 28 条 · 条件义务](条文补录401.lean#L561) · [第 29 条 · 办理管理主体](条文补录2201.lean#L298) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 32 条 · 义务](行为规范001.lean#L708) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 34 条 · 条件许可行为](条文补录901.lean#L272) · [第 35 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 37 条 · 罚款区间](数值规则.lean#L361) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 39 条 · 何时开始施行](条文补录001.lean#L2448) |
| [海口市燃气管理条例](原文/海口市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L556) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 会同办理](条文补录1201.lean#L286) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 8 条 · 分项义务](条文补录301.lean#L572) · [第 9 条 · 条件义务](条文补录401.lean#L613) · [第 10 条 · 日数余量](条文补录001.lean#L2554) · [第 11 条 · 分项禁止](条文补录301.lean#L593) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 13 条 · 义务](行为规范001.lean#L765) · [第 14 条 · 提前量](条文补录101.lean#L373) · [第 15 条 · 义务](行为规范001.lean#L769) · [第 16 条 · 并列行为核对](条文补录2301.lean#L180) · [第 17 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L402) · [第 19 条 · 禁止行为](条文补录001.lean#L2572) · [第 20 条 · 义务](行为规范001.lean#L773) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 23 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 24 条 · 义务](行为规范001.lean#L777) · [第 25 条 · 义务](行为规范001.lean#L781) · [第 26 条 · 禁止行为](条文补录001.lean#L2596) · [第 27 条 · 普遍禁止](条文补录701.lean#L105) · [第 28 条 · 条件义务](条文补录401.lean#L626) · [第 29 条 · 条件权利行使](条文补录901.lean#L285) · [第 30 条 · 处理依据转引核对](条文补录13701.lean#L263) · [第 31 条 · 罚款区间](条文补录002.lean#L14) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L68) · [第 33 条 · 条件许可行为](条文补录901.lean#L298) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 35 条 · 何时开始施行](条文补录14201.lean#L339) |
| [海口市生活垃圾分类管理办法](原文/海口市生活垃圾分类管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501803a6cf17258e3) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 并列义务](条文补录401.lean#L639) · [第 6 条 · 职责分工事项](条文补录801.lean#L446) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 8 条 · 并列两项任务](条文补录1101.lean#L481) · [第 9 条 · 鼓励事项](条文补录1501.lean#L264) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 义务](行为规范001.lean#L807) · [第 12 条 · 义务](行为规范001.lean#L811) · [第 13 条 · 义务](行为规范001.lean#L815) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L247) · [第 16 条 · 经准许或通过后的事项时序](条文补录14818.lean#L12) · [第 17 条 · 并列两项任务](条文补录1101.lean#L494) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L284) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 20 条 · 义务](行为规范001.lean#L819) · [第 21 条 · 鼓励事项](条文补录1501.lean#L278) · [第 22 条 · 义务](行为规范001.lean#L823) · [第 23 条 · 分句条件义务](条文补录601.lean#L521) · [第 24 条 · 数量上限](条文补录101.lean#L398) · [第 25 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L199) · [第 26 条 · 清单义务适用](条文补录2001.lean#L181) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 28 条 · 并列义务](条文补录401.lean#L652) · [第 29 条 · 义务](行为规范001.lean#L827) · [第 30 条 · 义务](行为规范001.lean#L831) · [第 31 条 · 并列行为核对](条文补录2301.lean#L194) · [第 32 条 · 主体许可行为](条文补录901.lean#L311) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 34 条 · 罚款区间](数值规则.lean#L428) · [第 35 条 · 责令事项核对](条文补录2601.lean#L68) · [第 36 条 · 罚款区间](条文补录002.lean#L122) · [第 37 条 · 罚款区间](条文补录002.lean#L135) · [第 38 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L198) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L165) · [第 40 条 · 办理管理主体](条文补录2201.lean#L402) · [第 41 条 · 何时开始施行](条文补录14201.lean#L370) |
| [海口市电动自行车管理办法](原文/海口市电动自行车管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f9b112dbe) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L640) · [第 3 条 · 义务](行为规范001.lean#L838) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 标准规范核对](条文补录1401.lean#L247) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 8 条 · 及时办理](条文补录1201.lean#L325) · [第 9 条 · 日数余量](条文补录002.lean#L148) · [第 10 条 · 条件义务](条文补录401.lean#L665) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 12 条 · 分项禁止](条文补录301.lean#L658) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 14 条 · 日数余量](条文补录002.lean#L162) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 17 条 · 期限余量](数值规则.lean#L441) · [第 18 条 · 禁止](行为规范001.lean#L842) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 20 条 · 工作日数余量](条文补录002.lean#L182) · [第 21 条 · 工作日数余量](条文补录002.lean#L198) · [第 22 条 · 工作日数余量](条文补录002.lean#L214) · [第 23 条 · 任一情形](条文补录002.lean#L227) · [第 24 条 · 完整前件与适用依据分支](条文补录14804.lean#L45) · [第 25 条 · 阶段义务](条文补录501.lean#L340) · [第 26 条 · 义务](行为规范001.lean#L846) · [第 27 条 · 义务](行为规范001.lean#L850) · [第 28 条 · 条件许可行为](条文补录901.lean#L324) · [第 29 条 · 义务](行为规范001.lean#L854) · [第 30 条 · 禁止](行为规范001.lean#L858) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 33 条 · 义务](行为规范001.lean#L862) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 35 条 · 并列行动分别核对](条文补录6001.lean#L130) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 37 条 · 年满周岁](条文补录101.lean#L416) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L145) · [第 40 条 · 条件许可行为](条文补录901.lean#L337) · [第 41 条 · 同版引条前件](条文补录10201.lean#L12) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L281) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 44 条 · 罚款区间](条文补录002.lean#L243) · [第 45 条 · 罚款区间](条文补录002.lean#L257) · [第 46 条 · 罚款区间](条文补录002.lean#L271) · [第 47 条 · 处罚条件及认定核对](条文补录13701.lean#L299) · [第 48 条 · 同版引款前件](条文补录10201.lean#L30) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L317) · [第 50 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 51 条 · 处罚条件及认定核对](条文补录13701.lean#L335) · [第 52 条 · 罚款区间](条文补录002.lean#L284) · [第 53 条 · 处罚条件及认定核对](条文补录13701.lean#L353) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 55 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 56 条 · 条件许可行为](条文补录901.lean#L350) · [第 57 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 58 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 59 条 · 办理管理主体](条文补录2201.lean#L415) · [第 60 条 · 何时开始施行](条文补录14201.lean#L384) |
| [海口市电梯安全管理若干规定](原文/海口市电梯安全管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016304dbea9d2693) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L179) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 5 条 · 义务](行为规范001.lean#L869) · [第 6 条 · 义务](行为规范001.lean#L873) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 8 条 · 义务](行为规范001.lean#L877) · [第 9 条 · 直接禁止行为](条文补录14821.lean#L26) · [第 10 条 · 日数余量](条文补录002.lean#L297) · [第 11 条 · 数量下限](条文补录101.lean#L437) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 13 条 · 义务](行为规范001.lean#L881) · [第 14 条 · 分项禁止](条文补录301.lean#L677) · [第 15 条 · 义务](行为规范001.lean#L885) · [第 16 条 · 分项义务](条文补录301.lean#L703) · [第 17 条 · 期限余量](数值规则.lean#L456) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 19 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 21 条 · 义务](行为规范001.lean#L889) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 23 条 · 义务](行为规范001.lean#L893) · [第 24 条 · 义务](行为规范001.lean#L897) · [第 25 条 · 主体许可行为](条文补录901.lean#L363) · [第 26 条 · 罚款区间](条文补录002.lean#L311) · [第 27 条 · 罚款区间](条文补录002.lean#L326) · [第 28 条 · 罚款区间](条文补录002.lean#L342) · [第 29 条 · 罚款区间](条文补录002.lean#L355) · [第 30 条 · 罚款区间](条文补录002.lean#L368) · [第 31 条 · 罚款区间](条文补录002.lean#L383) · [第 32 条 · 罚款区间](条文补录002.lean#L396) · [第 33 条 · 罚款区间](条文补录002.lean#L409) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 35 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L215) · [第 36 条 · 办理管理主体](条文补录2201.lean#L428) · [第 37 条 · 何时开始施行](条文补录002.lean#L424) |
| [海口市社区居民委员会服务场所建设保障办法](原文/海口市社区居民委员会服务场所建设保障办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c62144ce2) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 义务](行为规范001.lean#L904) · [第 6 条 · 条件义务](条文补录401.lean#L691) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 8 条 · 分句条件义务](条文补录601.lean#L547) · [第 9 条 · 条件义务](条文补录401.lean#L704) · [第 10 条 · 任一情形](条文补录002.lean#L480) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 12 条 · 阶段义务](条文补录501.lean#L353) · [第 13 条 · 分句条件义务](条文补录601.lean#L560) · [第 14 条 · 条件禁止](条文补录401.lean#L717) · [第 15 条 · 义务](行为规范001.lean#L908) · [第 16 条 · 鼓励事项](条文补录1501.lean#L292) · [第 17 条 · 义务](行为规范001.lean#L912) · [第 18 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 19 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 20 条 · 追责前提及认定核对](条文补录13701.lean#L371) · [第 21 条 · 参照执行与事项核对](条文补录8501.lean#L207) · [第 22 条 · 办理管理主体](条文补录2201.lean#L454) · [第 23 条 · 何时开始施行](条文补录14201.lean#L398) |
| [海口市科学技术普及条例](原文/海口市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L770) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 5 条 · 加强工作](条文补录1701.lean#L155) · [第 6 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 7 条 · 协助职责核对](条文补录2801.lean#L169) · [第 8 条 · 义务](行为规范001.lean#L919) · [第 9 条 · 义务](行为规范001.lean#L923) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L233) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 12 条 · 办理程度核对](条文补录2501.lean#L208) · [第 13 条 · 义务](行为规范001.lean#L927) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 16 条 · 鼓励事项](条文补录1501.lean#L306) · [第 17 条 · 明示途径核对](条文补录2701.lean#L155) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 19 条 · 组织职责核对](条文补录2801.lean#L182) · [第 20 条 · 义务](行为规范001.lean#L931) · [第 21 条 · 义务](行为规范001.lean#L935) · [第 22 条 · 并列行为核对](条文补录2301.lean#L208) · [第 23 条 · 村居委员会职责](条文补录701.lean#L131) · [第 24 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 29 条 · 逐年办理](条文补录1201.lean#L351) · [第 30 条 · 并列两项任务](条文补录1101.lean#L507) · [第 31 条 · 清单权利适用](条文补录2001.lean#L195) · [第 32 条 · 禁止行为](条文补录002.lean#L495) · [第 33 条 · 鼓励事项](条文补录1501.lean#L320) · [第 34 条 · 条件许可行为](条文补录901.lean#L402) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 36 条 · 普遍禁止](条文补录701.lean#L144) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 40 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 44 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 50 条 · 何时开始施行](条文补录14201.lean#L412) |
| [海口市科技创新促进条例](原文/海口市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddccc1a40e4c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L787) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 4 条 · 并列五项任务](条文补录1101.lean#L520) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 8 条 · 义务](行为规范001.lean#L942) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 10 条 · 支持事项](条文补录1501.lean#L334) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L348) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 16 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 18 条 · 期限余量](数值规则.lean#L482) · [第 19 条 · 比例下限](条文补录101.lean#L460) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L480) · [第 21 条 · 鼓励事项](条文补录1501.lean#L362) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 26 条 · 机构身份与应办事项记录](条文补录14814.lean#L118) · [第 27 条 · 并列四项任务](条文补录1101.lean#L533) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 29 条 · 并列三项任务](条文补录1101.lean#L546) · [第 30 条 · 层级履行核对](条文补录4701.lean#L73) · [第 31 条 · 事项发生阶段核对](条文补录7001.lean#L86) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 33 条 · 何时开始施行](条文补录002.lean#L513) |
| [海口市美舍河保护管理规定](原文/海口市美舍河保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 并列义务](条文补录401.lean#L730) · [第 4 条 · 组织职责核对](条文补录2801.lean#L195) · [第 5 条 · 义务](行为规范001.lean#L949) · [第 6 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 义务](行为规范001.lean#L953) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 规定要求核对](条文补录1401.lean#L273) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 11 条 · 加强工作](条文补录1701.lean#L168) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 14 条 · 义务](行为规范001.lean#L957) · [第 15 条 · 义务](行为规范001.lean#L961) · [第 16 条 · 普遍义务](条文补录701.lean#L157) · [第 17 条 · 禁止行为](条文补录002.lean#L526) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 19 条 · 制定文件](条文补录1601.lean#L519) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 21 条 · 罚款区间](数值规则.lean#L497) · [第 22 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L232) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 24 条 · 办理管理主体](条文补录2201.lean#L467) · [第 25 条 · 何时开始施行](条文补录002.lean#L551) |
| [海口市防控和处置违法建筑若干规定](原文/海口市防控和处置违法建筑若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280df4624e63) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L506) · [第 6 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 并列两项任务](条文补录1101.lean#L559) · [第 8 条 · 适用语境与行使权利](条文补录13801.lean#L79) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L532) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 11 条 · 期限余量](数值规则.lean#L516) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 13 条 · 条件义务](条文补录401.lean#L743) · [第 14 条 · 条件许可行为](条文补录901.lean#L415) · [第 15 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L267) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 17 条 · 列举情形之一](条文补录301.lean#L803) · [第 18 条 · 阶段义务](条文补录501.lean#L366) · [第 19 条 · 提前量](条文补录101.lean#L477) · [第 20 条 · 罚款区间](条文补录002.lean#L564) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 22 条 · 制定编制主体](条文补录2201.lean#L480) · [第 23 条 · 数量下限](条文补录101.lean#L490) · [第 24 条 · 任一情形](条文补录002.lean#L577) · [第 25 条 · 阶段义务](条文补录501.lean#L379) · [第 26 条 · 罚款区间](条文补录002.lean#L593) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 29 条 · 办理管理主体](条文补录2201.lean#L493) · [第 30 条 · 何时开始施行](条文补录14201.lean#L426) |
| [海口市龙塘饮用水水源保护规定](原文/海口市龙塘饮用水水源保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682cea087a0696) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 义务](行为规范001.lean#L1018) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 5 条 · 机构身份与职责记录](条文补录14814.lean#L136) · [第 6 条 · 层级权限核对](条文补录4701.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L1022) · [第 8 条 · 层级履行核对](条文补录4701.lean#L103) · [第 9 条 · 分项义务](条文补录301.lean#L842) · [第 10 条 · 分项禁止](条文补录301.lean#L859) · [第 11 条 · 分项禁止](条文补录301.lean#L882) · [第 12 条 · 分项禁止](条文补录301.lean#L907) · [第 13 条 · 义务](行为规范001.lean#L1026) · [第 14 条 · 层级履行核对](条文补录4701.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L1030) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 18 条 · 义务](行为规范001.lean#L1034) · [第 19 条 · 义务](行为规范001.lean#L1038) · [第 20 条 · 加强工作](条文补录1701.lean#L181) · [第 21 条 · 加强工作](条文补录1701.lean#L194) · [第 22 条 · 并列两项任务](条文补录1101.lean#L585) · [第 23 条 · 办理程度核对](条文补录2501.lean#L234) · [第 24 条 · 义务](行为规范001.lean#L1042) · [第 25 条 · 完整前件与适用依据分支](条文补录13201.lean#L96) · [第 26 条 · 罚款区间](数值规则.lean#L546) · [第 27 条 · 罚款区间](条文补录002.lean#L653) · [第 28 条 · 罚款区间](条文补录002.lean#L667) · [第 29 条 · 处理依据转引核对](条文补录13701.lean#L389) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 31 条 · 列举行为处分核对](条文补录3401.lean#L82) · [第 32 条 · 办理管理主体](条文补录2201.lean#L506) · [第 33 条 · 何时开始施行](条文补录14201.lean#L440) |
| [海口市社会医疗机构管理办法](原文/海口市社会医疗机构管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c59cb4cd9) | 待核 | [原文第 48 行](原文/海口市社会医疗机构管理办法.md?plain=1#L48) · [节选 · 适用范围](条文节选.lean#L8) |

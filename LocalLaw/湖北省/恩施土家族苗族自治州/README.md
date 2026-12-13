# 恩施土家族苗族自治州地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **7 件**。其中 7 件合计 **284 条**，0 件条数待核。已开始 7 件，含 78 条规则和 1 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [恩施土家族苗族自治州传统村落和民族村寨保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十三条　具备下列条件的自然村或者行政村，可以申报县级民族村寨：
> （一）少数民族人口比例不低于百分之三十，村（居）民户数不低于二十户，特色民居比例不低于百分之三十且布局协调、风格典型；
> （二）民族传统习俗保存较好，民族风情浓郁；
> （三）民族民间传统艺术、工艺留存完好，或者保存有与民族传统文化以及重要历史事件、历史名人相关的文物古迹；
> （四）生态环境良好。
> 申报县级民族村寨应当经村（居）民会议或者村民代表会议讨论同意。

[第 13 条 · 县级民族村寨的申报条件及村内同意程序 · 查看 Lean 形式化](恩施土家族苗族自治州传统村落和民族村寨保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级民族村寨的申报条件及村内同意程序。以分子和分母交叉相乘表示两项百分之三十门槛。特色民居须兼具协调布局和典型风格。完整留存传统艺术工艺与保存相关文物古迹是同项下的替代条件。 -/
def countyEthnicVillageApplication
    (minorityPopulation totalPopulation householdCount distinctiveHomes totalHomes : Nat)
    (coordinatedLayout typicalStyle wellPreservedCustoms strongEthnicCharacter
     intactTraditionalArtsAndCrafts relevantRelicsOrSites goodEnvironment
     residentMeetingConsent representativeMeetingConsent : Prop) : Prop :=
  0 < totalPopulation ∧ 0 < totalHomes ∧
    30 * totalPopulation ≤ 100 * minorityPopulation ∧ 20 ≤ householdCount ∧
    30 * totalHomes ≤ 100 * distinctiveHomes ∧ coordinatedLayout ∧ typicalStyle ∧
    wellPreservedCustoms ∧ strongEthnicCharacter ∧
    (intactTraditionalArtsAndCrafts ∨ relevantRelicsOrSites) ∧ goodEnvironment ∧
    (residentMeetingConsent ∨ representativeMeetingConsent)

theorem countyEthnicVillageApplicationRequiresThresholdsAndConsent
    (minorityPopulation totalPopulation householdCount distinctiveHomes totalHomes : Nat)
    (coordinatedLayout typicalStyle wellPreservedCustoms strongEthnicCharacter
     intactTraditionalArtsAndCrafts relevantRelicsOrSites goodEnvironment
     residentMeetingConsent representativeMeetingConsent : Prop)
    (eligible : countyEthnicVillageApplication minorityPopulation totalPopulation
      householdCount distinctiveHomes totalHomes coordinatedLayout typicalStyle
      wellPreservedCustoms strongEthnicCharacter intactTraditionalArtsAndCrafts
      relevantRelicsOrSites goodEnvironment residentMeetingConsent representativeMeetingConsent) :
    30 * totalPopulation ≤ 100 * minorityPopulation ∧ 20 ≤ householdCount ∧
      30 * totalHomes ≤ 100 * distinctiveHomes ∧
      (residentMeetingConsent ∨ representativeMeetingConsent) := by
  rcases eligible with ⟨_, _, populationThreshold, householdThreshold, homeThreshold,
    _, _, _, _, _, _, consent⟩
  exact ⟨populationThreshold, householdThreshold, homeThreshold, consent⟩

example : countyEthnicVillageApplication 30 100 20 6 20 True True True True
    False True True False True := by
  unfold countyEthnicVillageApplication
  decide

example : ¬ countyEthnicVillageApplication 30 100 19 6 20 True True True True
    True False True True False := by
  unfold countyEthnicVillageApplication
  decide
```

</details>

> 第十六条　传统村落、民族村寨保护和利用方案应当经村（居）民会议或者村民代表会议讨论同意后公告，公告期不得少于三十日。公告期满报县（市）人民政府批准后公布实施。

[第 16 条 · 传统村落和民族村寨保护利用方案公布实施程序 · 查看 Lean 形式化](恩施土家族苗族自治州传统村落和民族村寨保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落和民族村寨保护利用方案公布实施程序。公告前须经一种法定会议讨论同意，公告至少三十日，期满后报县（市）人民政府批准，获批后公布实施。 -/
def protectionPlanPublicationProcedure (noticeDays : Nat)
    (residentMeetingConsentBeforeNotice representativeMeetingConsentBeforeNotice
     submittedAfterNoticeExpired countyApprovalBeforePublication : Prop) : Prop :=
  (residentMeetingConsentBeforeNotice ∨ representativeMeetingConsentBeforeNotice) ∧
    30 ≤ noticeDays ∧ submittedAfterNoticeExpired ∧ countyApprovalBeforePublication

theorem protectionPlanPublicationExcludedByShortNotice (noticeDays : Nat)
    (residentMeetingConsentBeforeNotice representativeMeetingConsentBeforeNotice
     submittedAfterNoticeExpired countyApprovalBeforePublication : Prop)
    (shortNotice : noticeDays < 30) :
    ¬ protectionPlanPublicationProcedure noticeDays residentMeetingConsentBeforeNotice
      representativeMeetingConsentBeforeNotice submittedAfterNoticeExpired
      countyApprovalBeforePublication := by
  intro procedure
  exact (Nat.not_le_of_lt shortNotice) procedure.2.1

example : protectionPlanPublicationProcedure 30 False True True True := by
  unfold protectionPlanPublicationProcedure
  decide

example : ¬ protectionPlanPublicationProcedure 29 True False True True := by
  unfold protectionPlanPublicationProcedure
  decide
```

</details>

### [恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e)

索引公布日 2024-04-03，施行日 2024-07-01。

> 第五条　州、县（市）人民政府应当安排茶产业发展专项资金，并纳入本级财政预算。

[第 5 条 · 茶产业专项资金的预算安排 · 查看 Lean 形式化](恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶产业专项资金的预算安排。州及县市政府须安排专项资金并纳入本级财政预算。 -/
def teaFundBudgetCompliant (fundArranged inSameLevelBudget : Bool) : Bool :=
  fundArranged && inSameLevelBudget

theorem appropriation_without_budget_insufficient :
    teaFundBudgetCompliant true false = false := by
  decide

example : teaFundBudgetCompliant true true = true := by decide
example : teaFundBudgetCompliant false true = false := by decide
```

</details>

> 第九条　州、县（市）人民政府应当加强区域公用品牌建设，健全公用品牌、企业品牌、产品品牌相结合的品牌体系，完善品牌运行、管理、推介、保护机制。
> 茶叶区域公用品牌持有者应当制定使用管理规范，明确统一的外在形态、内在品质、包装标识等内容，定期评估授权对象的品牌使用情况，对授权对象进行动态调整。
> 茶叶区域公用品牌授权使用者应当执行品牌管理规范。未经授权不得使用茶叶区域公用品牌。

[第 9 条 · 茶叶区域公用品牌使用 · 查看 Lean 形式化](恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 茶叶区域公用品牌使用。使用者须取得授权并执行品牌管理规范。 -/
def teaBrandUseCompliant (authorized followsRules : Bool) : Bool :=
  authorized && followsRules

theorem brand_use_without_authorization (followsRules : Bool) :
    teaBrandUseCompliant false followsRules = false := by
  rfl

example : teaBrandUseCompliant true true = true := by decide
example : teaBrandUseCompliant true false = false := by decide
```

</details>

> 第二十一条　本办法自2024年7月1日起施行。

[第 21 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20240701 day

theorem boundary : ¬ started 20240630 ∧ started 20240701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [恩施土家族苗族自治州爱国卫生工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十二条　各级人民政府应当组织开展无烟环境建设，国家机关、企业事业单位和其他组织应当积极参与无烟环境建设。
> 公共场所控制吸烟。在公共交通工具、电梯轿厢内以及法律、法规、规章规定的禁止吸烟的其他场所禁止吸烟。
> 禁止吸烟场所的经营者、管理者，应当在醒目位置设置禁止吸烟标识，不得在禁止吸烟场所摆放吸烟器具。

[第 12 条 · 第二、三款，禁烟场所经营或管理义务 · 查看 Lean 形式化](恩施土家族苗族自治州爱国卫生工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款，禁烟场所经营或管理义务。公共交通工具、电梯轿厢及另有规定的禁烟场所，其经营者和管理者须在醒目位置设置禁烟标识，并且不得在场所内摆放吸烟器具。 -/
inductive SmokingVenue where
  | publicTransport | elevatorCar | otherProhibited | other
  deriving DecidableEq

def smokingVenueDutiesMet (venue : SmokingVenue)
    (conspicuousSign smokingImplementsPresent : Bool) : Bool :=
  match venue with
  | .other => true
  | .publicTransport | .elevatorCar | .otherProhibited =>
      conspicuousSign && !smokingImplementsPresent

theorem ElevatorSignDoesNotSufficeWithSmokingImplements :
    smokingVenueDutiesMet .elevatorCar true true = false := rfl

example : smokingVenueDutiesMet .publicTransport true false = true := rfl
example : smokingVenueDutiesMet .otherProhibited false false = false := rfl
```

</details>

> 第二十八条　国家机关、企业事业单位、村（居）民委员会和其他组织应当建立卫生管理制度，确定爱国卫生工作责任人，并接受爱卫会的监督检查。
> 爱卫会应当组织开展多种形式的爱国卫生运动，定期检查或者随机抽查成员单位及辖区内的单位和个人开展爱国卫生工作的情况，公开通报检查结果，并将年度检查结果报同级人民政府。
> 爱卫会可以聘请志愿者担任爱国卫生监督员，开展爱国卫生监督。爱国卫生监督员进行监督时，应当佩戴标志或者出示证件。

[第 28 条 · 第三款，爱国卫生监督员履职 · 查看 Lean 形式化](恩施土家族苗族自治州爱国卫生工作条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款，爱国卫生监督员履职。爱国卫生监督员进行监督时，佩戴标志或者出示证件，两项满足其一即可。 -/
def supervisorIdentificationMet
    (conductingSupervision wearingBadge showingCredential : Bool) : Bool :=
  !conductingSupervision || wearingBadge || showingCredential

theorem CredentialSufficesWithoutBadge :
    supervisorIdentificationMet true false true = true := rfl

example : supervisorIdentificationMet true true false = true := rfl
example : supervisorIdentificationMet true false false = false := rfl
```

</details>

### [恩施土家族苗族自治州硒资源保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十一条　硒资源分布区域内，禁止以下行为：
> （一）擅自开采硒矿、破坏硒土壤；
> （二）擅自取水，但家庭生活和零星散养、圈养畜禽饮用等少量取水的除外；
> （三）法律法规规定的其他破坏硒资源的行为。

[第 11 条 · 硒资源分布区域内的擅自取水 · 查看 Lean 形式化](恩施土家族苗族自治州硒资源保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 硒资源分布区域内的擅自取水。擅自取水适用禁令，符合条文所述少量取水例外的除外。 -/
def unauthorizedWithdrawalProhibited
    (inDistributionArea unauthorized smallAmount qualifyingPurpose : Bool) : Bool :=
  inDistributionArea && unauthorized && !(smallAmount && qualifyingPurpose)

theorem nonSmallUnauthorizedWithdrawalProhibited (qualifyingPurpose : Bool) :
    unauthorizedWithdrawalProhibited true true false qualifyingPurpose = true := by
  rfl

example : unauthorizedWithdrawalProhibited true true true true = false := by decide
example : unauthorizedWithdrawalProhibited true true false true = true := by decide
example : unauthorizedWithdrawalProhibited true true true false = true := by decide
```

</details>

> 第二十八条　违反本条例，未经批准擅自取水或未依照批准的取水许可规定条件取水的，由水行政主管部门责令停止违法行为，限期采取补救措施，并处三万元以上十万元以下的罚款。

[第 28 条 · 违反条例取水的罚款区间 · 查看 Lean 形式化](恩施土家族苗族自治州硒资源保护与利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例取水的罚款区间。未经批准擅自取水和违反批准的取水许可条件取水均适用三万至十万元的罚款，另有责令停止和限期补救要求。 -/
def withdrawalFineWithinArticle
    (violatesRegulation approved contraryToPermit : Bool) (amount : Nat) : Prop :=
  violatesRegulation = true ∧
    (approved = false ∨ (approved = true ∧ contraryToPermit = true)) ∧
    30000 ≤ amount ∧ amount ≤ 100000

theorem permitConditionBreachFineBounds (amount : Nat) :
    withdrawalFineWithinArticle true true true amount ↔
      30000 ≤ amount ∧ amount ≤ 100000 := by
  simp [withdrawalFineWithinArticle]

example : withdrawalFineWithinArticle true true true 100000 := by
  unfold withdrawalFineWithinArticle
  decide
example : withdrawalFineWithinArticle true false false 30000 := by
  unfold withdrawalFineWithinArticle
  decide
example : ¬ withdrawalFineWithinArticle true false false 29999 := by
  unfold withdrawalFineWithinArticle
  decide
example : ¬ withdrawalFineWithinArticle true true false 30000 := by
  unfold withdrawalFineWithinArticle
  decide
```

</details>

### [恩施土家族苗族自治州酉水河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十一条　跨行政区域的水污染纠纷，由有关人民政府生态环境主管部门协商处理；协商不成的，可以报请本级人民政府启动跨行政区域联席会议处理，或者通过其他法定途径解决。

[第 21 条 · 跨行政区域水污染纠纷的处理 · 查看 Lean 形式化](恩施土家族苗族自治州酉水河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域水污染纠纷的处理。跨行政区域的水污染纠纷由有关人民政府生态环境主管部门协商处理；协商不成时，可以报请本级人民政府启动跨行政区域联席会议，或者通过其他法定途径解决。 -/
def mayRequestJointMeeting (crossRegionalWaterPollutionDispute consultationFailed : Bool) : Bool :=
  crossRegionalWaterPollutionDispute && consultationFailed

theorem jointMeetingRequestConditions (crossRegionalWaterPollutionDispute consultationFailed : Bool) :
    mayRequestJointMeeting crossRegionalWaterPollutionDispute consultationFailed = true ↔
      crossRegionalWaterPollutionDispute = true ∧ consultationFailed = true := by
  simp [mayRequestJointMeeting]

example : mayRequestJointMeeting true true = true := by decide
example : mayRequestJointMeeting true false = false := by decide
example : mayRequestJointMeeting false true = false := by decide
```

</details>

> 第三十四条　违反本条例第二十九条规定，对船舶未配备污水、废油和垃圾等污染物、废弃物收集设施的，由交通运输主管部门责令限期改正，处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。

[第 34 条 · 船舶收集设施违法的罚款及临时停航 · 查看 Lean 形式化](恩施土家族苗族自治州酉水河保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶收集设施违法的罚款及临时停航。对违反第二十九条且未配备规定收集设施的船舶，由交通运输主管部门责令限期改正并处五千元以上五万元以下的罚款；逾期不改正的，责令船舶临时停航。 -/
def vesselFineInRange (yuan : Nat) : Prop :=
  5000 ≤ yuan ∧ yuan ≤ 50000

def vesselSuspensionRequired (equipmentViolation uncorrectedAfterDeadline : Bool) : Bool :=
  equipmentViolation && uncorrectedAfterDeadline

theorem vesselPenaltyConditions (yuan : Nat) (equipmentViolation uncorrectedAfterDeadline : Bool) :
    (vesselFineInRange yuan ∧ vesselSuspensionRequired equipmentViolation uncorrectedAfterDeadline = true) ↔
      (5000 ≤ yuan ∧ yuan ≤ 50000) ∧
        (equipmentViolation = true ∧ uncorrectedAfterDeadline = true) := by
  simp [vesselFineInRange, vesselSuspensionRequired]

example : vesselFineInRange 5000 := by unfold vesselFineInRange; decide
example : vesselFineInRange 50000 := by unfold vesselFineInRange; decide
example : ¬ vesselFineInRange 4999 := by unfold vesselFineInRange; decide
example : ¬ vesselFineInRange 50001 := by unfold vesselFineInRange; decide
example : vesselSuspensionRequired true true = true := by decide
example : vesselSuspensionRequired true false = false := by decide
example : vesselSuspensionRequired false true = false := by decide
```

</details>

### [恩施土家族苗族自治州饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第三十四条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
> （一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
> （二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
> （三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量。

[第 34 条 · 饮用水水源一级、二级及准保护区内的建设项目 · 查看 Lean 形式化](恩施土家族苗族自治州饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源一级、二级及准保护区内的建设项目。分别以保护区层级、建设方式、项目性质及排放后果判断是否触发本条处理。 -/
inductive SourceZone where
  | primary | secondary | quasi
deriving DecidableEq

inductive Construction where
  | newBuild | alteration | expansion
deriving DecidableEq

def constructionTriggersArticle34 (zone : SourceZone) (work : Construction)
    (unrelated emitsPollutants seriouslyPollutes increasesDischarge : Bool) : Bool :=
  match zone, work with
  | .primary, _ => unrelated
  | .secondary, _ => emitsPollutants
  | .quasi, .alteration => increasesDischarge
  | .quasi, _ => seriouslyPollutes

theorem quasiZoneAlterationTriggersIffIncreasedDischarge
    (unrelated emitsPollutants seriouslyPollutes increasesDischarge : Bool) :
    constructionTriggersArticle34 .quasi .alteration unrelated emitsPollutants
      seriouslyPollutes increasesDischarge = true ↔ increasesDischarge = true := by
  rfl

example : constructionTriggersArticle34 .quasi .expansion false true true false = true := rfl
example : constructionTriggersArticle34 .quasi .alteration false true true false = false := rfl
example : constructionTriggersArticle34 .secondary .alteration false true false false = true := rfl
example : constructionTriggersArticle34 .primary .newBuild false true true true = false := rfl
```

</details>

> 第三十六条　违反本条例规定，在饮用水水源保护区内设置排污口的，由州、县（市）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。

[第 36 条 · 违法设置排污口并由州、县（市）人民政府责令限期拆除 · 查看 Lean 形式化](恩施土家族苗族自治州饮用水水源地保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法设置排污口并由州、县（市）人民政府责令限期拆除。限期拆除令届满仍未拆除的，进入强制拆除，由违法者承担费用。模型以排污口位于保护区、已下达限期拆除令及逾期未拆除为前提。 -/
def forcedOutfallRemoval
    (outfallInProtectedZone removalOrdered overdueAndStillPresent : Bool) : Bool :=
  outfallInProtectedZone && removalOrdered && overdueAndStillPresent

theorem forcedRemovalRequiresOverdueNonRemoval
    (outfallInProtectedZone removalOrdered overdueAndStillPresent : Bool) :
    forcedOutfallRemoval outfallInProtectedZone removalOrdered overdueAndStillPresent = true ↔
      outfallInProtectedZone = true ∧ removalOrdered = true ∧ overdueAndStillPresent = true := by
  simp [forcedOutfallRemoval, Bool.and_eq_true, and_assoc]

example : forcedOutfallRemoval true true true = true := rfl
example : forcedOutfallRemoval true true false = false := rfl
example : forcedOutfallRemoval true false true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [恩施土家族苗族自治州传统村落和民族村寨保护条例](原文/恩施土家族苗族自治州传统村落和民族村寨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30) | 48 | [13](恩施土家族苗族自治州传统村落和民族村寨保护条例.lean#L11) · [16](恩施土家族苗族自治州传统村落和民族村寨保护条例.lean#L59) |
| [恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法](原文/恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93d8621b0d9e) | 21 | [5](恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法.lean#L11) · [9](恩施土家族苗族自治州实施《湖北省促进茶产业发展条例》办法.lean#L26) · [21](施行日期.lean#L1) |
| [恩施土家族苗族自治州爱国卫生工作条例](原文/恩施土家族苗族自治州爱国卫生工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953) | 33 | [12](恩施土家族苗族自治州爱国卫生工作条例.lean#L11) · [28](恩施土家族苗族自治州爱国卫生工作条例.lean#L35) |
| [恩施土家族苗族自治州硒资源保护与利用条例](原文/恩施土家族苗族自治州硒资源保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961) | 33 | [11](恩施土家族苗族自治州硒资源保护与利用条例.lean#L11) · [28](恩施土家族苗族自治州硒资源保护与利用条例.lean#L31) |
| [恩施土家族苗族自治州酉水河保护条例](原文/恩施土家族苗族自治州酉水河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51) | 38 | [21](恩施土家族苗族自治州酉水河保护条例.lean#L11) · [34](恩施土家族苗族自治州酉水河保护条例.lean#L28) |
| [恩施土家族苗族自治州饮用水水源地保护条例](原文/恩施土家族苗族自治州饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47) | 40 | [34](恩施土家族苗族自治州饮用水水源地保护条例.lean#L11) · [36](恩施土家族苗族自治州饮用水水源地保护条例.lean#L46) |
| [恩施土家族苗族自治州人民代表大会及其常务委员会立法条例](原文/恩施土家族苗族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196767457bf6d2d) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 8 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 9 条 · 报告报送要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 主体许可行为](条文补录901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L20) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 派员职责核对](条文补录2801.lean#L13) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 日数余量](条文补录001.lean#L14) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 派员职责核对](条文补录2801.lean#L26) · [第 37 条 · 主体许可行为](条文补录901.lean#L25) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L15) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [第 42 条 · 数量下限](条文补录101.lean#L26) · [第 43 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 46 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 47 条 · 组织职责核对](条文补录2801.lean#L52) · [第 48 条 · 过半数](条文补录101.lean#L38) · [第 49 条 · 可选决策程序](条文补录3101.lean#L40) · [第 50 条 · 可选办理方式](条文补录3101.lean#L54) · [第 51 条 · 日数余量](条文补录001.lean#L27) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 54 条 · 决定审批主体](条文补录2201.lean#L12) · [第 55 条 · 日数余量](条文补录001.lean#L40) · [第 56 条 · 并列行为核对](条文补录2301.lean#L26) · [第 57 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 日数余量](条文补录001.lean#L54) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 61 条 · 并列行为核对](条文补录2301.lean#L40) · [第 62 条 · 条件义务](条文补录401.lean#L28) · [第 63 条 · 报告报送要求](条文补录2401.lean#L37) · [第 64 条 · 条件义务](条文补录401.lean#L41) · [第 65 条 · 期限余量](数值规则.lean#L11) · [第 66 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 67 条 · 义务](行为规范001.lean#L24) · [第 68 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 69 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 70 条 · 及时办理](条文补录1201.lean#L13) |

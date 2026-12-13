# 福州市地方性法规

[返回福建省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **82 件**。其中 71 件合计 **2,427 条**，11 件条数待核。已开始 71 件，含 2066 条规则和 66 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [福州保税区条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75)

国家库快照版本 4028abcc612777930161285e3f131d75。

> 第十条
> 转口贸易的货物在保税区内储存不得超过一年。如有特殊情况，经海关批准可适当延长，但延长期限最多不得超过一年。

[第 10 条 · 保税区内转口贸易货物的储存期限 · 查看 Lean 形式化](福州保税区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保税区内转口贸易货物的储存期限。以月为单位，储存不超过十二个月，或者存在特殊情况且获海关批准、总储存时间不超过二十四个月。 -/
def reexportStorageAllowed (months : Nat) (specialCase customsApproved : Bool) : Prop :=
  months ≤ 12 ∨ (specialCase = true ∧ customsApproved = true ∧ months ≤ 24)

theorem longerStorageRequiresApprovedException
    {months : Nat} {specialCase customsApproved : Bool}
    (overOneYear : 12 < months)
    (allowed : reexportStorageAllowed months specialCase customsApproved) :
    specialCase = true ∧ customsApproved = true ∧ months ≤ 24 := by
  rcases allowed with ordinary | extended
  · exact False.elim ((Nat.not_le_of_lt overOneYear) ordinary)
  · exact extended

example : reexportStorageAllowed 12 false false := by
  unfold reexportStorageAllowed
  decide

example : reexportStorageAllowed 24 true true := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 13 true false := by
  unfold reexportStorageAllowed
  decide

example : ¬ reexportStorageAllowed 25 true true := by
  unfold reexportStorageAllowed
  decide
```

</details>

> 第三十二条
> 进出保税区的人员、运输工具和交通工具，凭管委会签发的长期或临时通行证，在指定的出入口通行；进出的货物、物品和运输工具还必须向海关申报，接受海关检查。
> 进出保税区的人员，其携带物品应以自用合理数量为限。

[第 32 条 · 运输工具进出保税区 · 查看 Lean 形式化](福州保税区条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输工具进出保税区。运输工具须凭管委会签发的长期或临时通行证从指定出入口通行，并向海关申报及接受海关检查。 -/
def transportCrossingCompliant
    (longTermPass temporaryPass designatedGate customsDeclared customsInspected : Bool) : Prop :=
  (longTermPass = true ∨ temporaryPass = true) ∧ designatedGate = true ∧
    customsDeclared = true ∧ customsInspected = true

theorem vehiclePassCannotReplaceInspection (longTermPass temporaryPass : Bool) :
    ¬ transportCrossingCompliant longTermPass temporaryPass true true false := by
  intro compliant
  exact Bool.noConfusion compliant.2.2.2

example : transportCrossingCompliant false true true true true := by
  unfold transportCrossingCompliant
  decide

example : ¬ transportCrossingCompliant true false false true true := by
  unfold transportCrossingCompliant
  decide
```

</details>

> 第三十三条
> 除经管委会批准并办理有关手续的特定人员外，其它人员不得在保税区内居住留宿。

[第 33 条 · 保税区内居住留宿例外 · 查看 Lean 形式化](福州保税区条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保税区内居住留宿例外。属于特定人员范围、获管委会批准且办理有关手续，始符合本条许可例外。 -/
def overnightStayException (designated approved proceduresCompleted : Bool) : Prop :=
  designated = true ∧ approved = true ∧ proceduresCompleted = true

theorem committeeApprovalDoesNotSufficeForOvernightStay :
    ¬ overnightStayException true true false := by
  unfold overnightStayException
  decide

example : overnightStayException true true true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException true false true := by
  unfold overnightStayException
  decide

example : ¬ overnightStayException false true true := by
  unfold overnightStayException
  decide
```

</details>

### [福州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4)

索引公布日 2023-04-07，施行日 2023-04-07。

> 第三十九条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查和批准。

[第 39 条 · 已批准计划或者预算的部分调整 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准计划或者预算的部分调整。执行中必须作部分调整时，市政府须提请常委会审查和批准 -/
def mustSubmitAdjustment (approved implementing mustPartiallyAdjust : Bool) : Bool :=
  approved && implementing && mustPartiallyAdjust

theorem noStandingReviewWithoutPriorApproval (implementing mustPartiallyAdjust : Bool) :
    mustSubmitAdjustment false implementing mustPartiallyAdjust = false := rfl

example : mustSubmitAdjustment true true true = true := rfl
example : mustSubmitAdjustment true true false = false := rfl
```

</details>

> 第四十四条　市人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的，始得当选或者通过。
> 大会全体会议选举或者表决人选时，设秘密写票处。
> 选举或者表决结果、候选人的得票数当场宣布。

[第 44 条 · 选举与表决人选的方式和票数 · 查看 Lean 形式化](福州市人民代表大会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选举与表决人选的方式和票数。选举使用无记名投票，表决人选还可使用无记名电子表决。得票须超过全体代表半数。另要求同一人选的有效得票不超过全体代表数，排除不可能的输入。 -/
inductive CandidateVotingMethod where
  | secretBallot | secretElectronic | other
  deriving DecidableEq

def candidateVoteMeetsConditions
    (isElection : Bool) (method : CandidateVotingMethod) (votes delegates : Nat) : Prop :=
  (method = .secretBallot ∨ (isElection = false ∧ method = .secretElectronic)) ∧
    votes ≤ delegates ∧ delegates < 2 * votes

theorem halfOfDelegatesNeverQualifies
    (isElection : Bool) (method : CandidateVotingMethod) (votes : Nat) :
    ¬ candidateVoteMeetsConditions isElection method votes (2 * votes) := by
  intro qualification
  have strictMajority := qualification.2.2
  omega

example : candidateVoteMeetsConditions false .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions true .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 11 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : candidateVoteMeetsConditions true .secretBallot 10 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 0 0 := by
  unfold candidateVoteMeetsConditions
  decide
```

</details>

### [福州市保护城市中学小学幼儿园建设用地若干规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927)

国家库快照版本 4028abcc6127779301612859c6041927。

> 第九条　禁止将中学、小学、幼儿园的规划预留建设用地改作他用。因特殊情况需要调整的，市城乡规划主管部门必须征得市教育主管部门同意后，报市人民政府批准。

[第 9 条 · 规划预留建设用地改作他用 · 查看 Lean 形式化](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划预留建设用地改作他用。特殊情况须先取得教育主管部门同意，再取得市政府批准。 -/
def mayRedesignate (special education government : Bool)
    (consentOrder approvalOrder : Nat) : Prop :=
  special = true ∧ education = true ∧ government = true ∧ consentOrder < approvalOrder

theorem redesignation_requires_prior_education_consent
    {special education government : Bool} {consentOrder approvalOrder : Nat}
    (h : mayRedesignate special education government consentOrder approvalOrder) :
    consentOrder < approvalOrder := h.2.2.2

example : mayRedesignate true true true 1 2 := by
  unfold mayRedesignate
  decide

example : ¬ mayRedesignate true true true 2 1 := by
  unfold mayRedesignate
  decide
```

</details>

> 第十一条　不得在中学、小学、幼儿园的现有用地内兴建教工住宅。
> 不得在中学、小学、幼儿园的现有用地内兴建与教学无关的建筑物、构筑物和其他设施。因特殊情况确需建设的，须征得市教育主管部门和市城乡规划主管部门同意后，报市人民政府批准。

[第 11 条 · 现有用地内的建设活动 · 查看 Lean 形式化](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有用地内的建设活动。教工住宅禁止兴建，与教学无关的设施须满足特殊确需及三方同意或批准。 -/
def mayBuildOnExistingLand
    (staffHousing teachingRelated exceptionalNeed education planning government : Bool) : Prop :=
  staffHousing = false ∧
    (teachingRelated = true ∨
      (exceptionalNeed = true ∧ education = true ∧ planning = true ∧ government = true))

theorem staff_housing_remains_prohibited
    {teachingRelated exceptionalNeed education planning government : Bool} :
    ¬ mayBuildOnExistingLand true teachingRelated exceptionalNeed education planning government := by
  intro h
  cases h.1

example : mayBuildOnExistingLand false false true true true true := by
  unfold mayBuildOnExistingLand
  decide

example : ¬ mayBuildOnExistingLand false false true true false true := by
  unfold mayBuildOnExistingLand
  decide
```

</details>

### [福州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b)

索引公布日 2021-12-22，施行日 2021-12-22。

> 第十二条　市历史文化名城保护管理机构负责组织编制和调整历史文化名城保护名录。
> 市历史文化名城保护管理机构应当会同自然资源和规划、城乡建设、文化和旅游、文物、住房保障和房产管理等主管部门和园林部门，普查本市的历史文化资源，发现具有保护价值的，及时提出将其列入保护名录的意见。
> 除国务院和福建省人民政府批准公布的保护项目外，对拟列入保护名录的保护项目，市历史文化名城保护管理机构应当会同有关部门组织专家论证并向社会公示，报市人民政府批准后公布。

[第 12 条 · 拟列入保护名录的市级程序 · 查看 Lean 形式化](福州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟列入保护名录的市级程序。国务院或省政府批准公布的保护项目除外，其余拟列入项目须组织专家论证、向社会公示并报市政府批准后公布 -/
def requiresMunicipalListingProcedure
    (proposedForListing stateApprovedAndPublished provinceApprovedAndPublished : Bool) : Bool :=
  proposedForListing && !(stateApprovedAndPublished || provinceApprovedAndPublished)

theorem provincialPublicationExemptsMunicipalProcedure (proposed statePublished : Bool) :
    requiresMunicipalListingProcedure proposed statePublished true = false := by
  cases proposed <;> cases statePublished <;> rfl

example : requiresMunicipalListingProcedure true false false = true := rfl
example : requiresMunicipalListingProcedure true true false = false := rfl
```

</details>

> 第十八条　历史文化街区、名镇、名村，历史风貌区、传统村落和历史建筑群的保护范围包括核心保护范围、建设控制地带。必要时，可以在建设控制地带外划定环境协调区，具体范围由市历史文化名城保护管理机构会同自然资源和规划、城乡建设、文物等相关主管部门确定，并列入保护规划，依法报经批准后公布。

[第 18 条 · 环境协调区的划定与公布 · 查看 Lean 形式化](福州市历史文化名城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境协调区的划定与公布。必要时可在建设控制地带外划定环境协调区，具体范围由有关机构会同确定、列入保护规划并依法报经批准后公布 -/
def canPublishCoordinationZone
    (necessary outsideConstructionControl jointlyDetermined inProtectionPlan approved : Bool) : Prop :=
  necessary = true ∧ outsideConstructionControl = true ∧ jointlyDetermined = true ∧
    inProtectionPlan = true ∧ approved = true

theorem coordinationZonePublicationRequiresApproval
    (necessary outsideControl jointlyDetermined inPlan approved : Bool)
    (conditions : canPublishCoordinationZone necessary outsideControl jointlyDetermined inPlan approved) :
    approved = true :=
  conditions.2.2.2.2

example : canPublishCoordinationZone true true true true true := by
  unfold canPublishCoordinationZone
  decide

example : ¬ canPublishCoordinationZone true false true true true := by
  unfold canPublishCoordinationZone
  decide
```

</details>

### [福州市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15)

2023年8月29日通过，2023年9月22日福建省人大常委会批准。

> 第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
> 禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。

[第 18 条 · 第一款 · 查看 Lean 形式化](福州市城市养犬管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide
```

</details>

### [福州市寿山石资源保护办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33)

国家库快照版本 4028abcc612777930161285ad4641a33。

> 第十二条
> 除按照国家规定可以转让的情形外，寿山石探矿权、采矿权不得转让。确需转让的，应当经国家规定的行政主管部门批准。禁止将探矿权、采矿权倒卖牟利。

[第 12 条 · 探矿权和采矿权转让 · 查看 Lean 形式化](福州市寿山石资源保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探矿权和采矿权转让。转让须属于国家规定允许的情形、确需转让并经指定主管部门批准，禁止倒卖牟利 -/
def transferMeetsArticle12
    (permittedByNationalRules transferNeeded approved resaleForProfit : Bool) : Bool :=
  permittedByNationalRules && transferNeeded && approved && !resaleForProfit

theorem approvalDoesNotPermitResaleForProfit (nationalException transferNeeded : Bool) :
    transferMeetsArticle12 nationalException transferNeeded true true = false := by
  cases nationalException <;> cases transferNeeded <;> rfl

example : transferMeetsArticle12 true true true false = true := rfl
example : transferMeetsArticle12 true true false false = false := rfl
```

</details>

> 第十五条
> 违反本办法第七条规定，超过批准范围开采寿山石的，由福州市国土资源行政主管部门责令退回批准范围内开采，赔偿损失，没收越界开采的寿山石和违法所得；拒不退回批准范围内开采的，吊销采矿许可证，可以并处三万元以上五万元以下的罚款。

[第 15 条 · 越界开采并拒不退回的并处罚款 · 查看 Lean 形式化](福州市寿山石资源保护办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 越界开采并拒不退回的并处罚款。违反第七条且超批准范围开采并拒不退回时，可以并处三万元以上五万元以下的罚款 -/
def article15FineAvailable
    (violatesArticle7 beyondApprovedArea refusesToReturn : Bool) (yuan : Nat) : Prop :=
  violatesArticle7 = true ∧ beyondApprovedArea = true ∧ refusesToReturn = true ∧
    30000 ≤ yuan ∧ yuan ≤ 50000

theorem refusalFineHasMinimum (violatesArticle7 beyondApprovedArea refusesToReturn : Bool)
    (yuan : Nat)
    (available : article15FineAvailable violatesArticle7 beyondApprovedArea refusesToReturn yuan) :
    30000 ≤ yuan :=
  available.2.2.2.1

example : article15FineAvailable true true true 50000 := by
  unfold article15FineAvailable
  decide

example : ¬ article15FineAvailable true true false 40000 := by
  unfold article15FineAvailable
  decide
```

</details>

### [福州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481)

索引公布日 2020-07-31，施行日 2020-10-01。

> 第三十三条　任何单位和个人都有权对不文明行为进行劝阻、制止。不文明行为人应当听从劝阻，不得打击报复劝阻人、制止人。
> 市、县（市、区）人民政府应当通过举报电话、邮箱、微信平台等，受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息予以保密。

[第 33 条 · 第二款 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。市、县（市、区）人民政府应当受理市民对不文明行为的举报、投诉，并对举报人、投诉人的信息保密。 -/
inductive SubmissionKind where
  | report | complaint | other

def coveredSubmission (localGovernment resident uncivilConduct : Bool)
    (kind : SubmissionKind) : Bool :=
  localGovernment && resident && uncivilConduct &&
    (match kind with
     | .report | .complaint => true
     | .other => false)

def acceptanceRequired := coveredSubmission
def confidentialityRequired := coveredSubmission

theorem complaintTriggersAcceptanceAndConfidentiality
    (localGovernment resident uncivilConduct : Bool)
    (government : localGovernment = true) (citizen : resident = true)
    (conduct : uncivilConduct = true) :
    acceptanceRequired localGovernment resident uncivilConduct .complaint = true ∧
    confidentialityRequired localGovernment resident uncivilConduct .complaint = true := by
  simp [acceptanceRequired, confidentialityRequired, coveredSubmission,
    government, citizen, conduct]

example : confidentialityRequired true true true .report = true := by decide
example : acceptanceRequired true true false .complaint = false := by decide
```

</details>

> 第三十四条　违反本条例规定，实施不文明行为，情节严重或者社会影响恶劣的，相关行政主管部门可以将违法行为通过适当方式予以曝光，但是涉及个人隐私、国家秘密、商业秘密、未成年人个人信息以及法律、法规规定不得曝光的信息除外。

[第 34 条 · 全条 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。违反本条例的不文明行为情节严重或社会影响恶劣时，相关行政主管部门可以通过适当方式曝光。涉及个人隐私、国家秘密、商业秘密、未成年人个人信息或法规禁止曝光的信息除外。 -/
def protectedInformation (privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) :
    Bool :=
  privacy || stateSecret || tradeSecret || minorInfo || legallyBarred

def exposurePermitted (competentDepartment suitableMethod violation serious adverseImpact
    privacy stateSecret tradeSecret minorInfo legallyBarred : Bool) : Bool :=
  competentDepartment && suitableMethod && violation && (serious || adverseImpact) &&
    !(protectedInformation privacy stateSecret tradeSecret minorInfo legallyBarred)

theorem protectedInformationBlocksExposure
    (department suitable violation serious impact privacy state trade minor barred : Bool)
    (hasProtectedInformation : protectedInformation privacy state trade minor barred = true) :
    exposurePermitted department suitable violation serious impact privacy state trade minor barred =
      false := by
  simp [exposurePermitted, hasProtectedInformation]

example : exposurePermitted true true true false true false false false false false = true :=
  by decide
example : exposurePermitted true true true true true false false false true false = false :=
  by decide
```

</details>

> 第四十二条　有本条例第三十五条、第三十六条行为之一，拒不改正或者多次违反的，由有关行政主管部门在法律、法规规定的处罚幅度范围内从重处罚。

[第 42 条 · 全条 · 查看 Lean 形式化](福州市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条。有第三十五条或第三十六条所列行为且拒不改正或者多次违反的，由有关行政主管部门在法定幅度内从重处罚。 -/
def withinRangeAggravationRequired (article35 article36 refusal repeated : Bool) : Bool :=
  (article35 || article36) && (refusal || repeated)

theorem repeatedArticle36ViolationTriggersAggravation (article35 article36 refusal repeated : Bool)
    (trafficConduct : article36 = true) (repetition : repeated = true) :
    withinRangeAggravationRequired article35 article36 refusal repeated = true := by
  simp [withinRangeAggravationRequired, trafficConduct, repetition]

example : withinRangeAggravationRequired true false true false = true := by decide
example : withinRangeAggravationRequired false false true true = false := by decide
```

</details>

### [福州市湿地保护办法](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十一条　市、县（市、区）林业主管部门组织设立湿地保护专家委员会，为下列活动提供技术咨询以及评估、评审、论证等服务：
> （一）编制湿地保护规划；
> （二）拟定湿地名录、划定湿地保护范围；
> （三）监测评估湿地资源、制定湿地保护修复方案；
> （四）在湿地保护范围内开展建设和利用等活动。

[第 11 条 · 第四项 · 查看 Lean 形式化](福州市湿地保护办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。市、县（市、区）林业主管部门组织设立的湿地保护专家委员会，为在湿地保护范围内开展的建设和利用等活动提供技术咨询以及评估、评审、论证等服务。 -/
def itemFourExpertServicesApply (insideProtectedArea constructionUseOrSimilarActivity : Bool) :
    Bool :=
  insideProtectedArea && constructionUseOrSimilarActivity

theorem outsideProtectedAreaExcludesItemFour (insideProtectedArea activity : Bool)
    (outside : insideProtectedArea = false) :
    itemFourExpertServicesApply insideProtectedArea activity = false := by
  simp [itemFourExpertServicesApply, outside]

example : itemFourExpertServicesApply true true = true := by decide
example : itemFourExpertServicesApply true false = false := by decide
```

</details>

### [福州市气象灾害防御重点单位管理办法](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2)

索引公布日 2026-05-29。

> 第十九条　本办法自2026年9月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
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
| [福州保税区条例](原文/福州保税区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75) | 35 | [第 4 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 5 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 6 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 9 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [10](福州保税区条例.lean#L11) · [第 12 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 26 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [32](福州保税区条例.lean#L45) · [33](福州保税区条例.lean#L70) · [第 35 条 · 施行日](条文补录14201.lean#L14) |
| [福州市人民代表大会议事规则](原文/福州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 3 条 · 可选决策程序](条文补录3101.lean#L166) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 5 条 · 列举事项的分项归属](条文补录14202.lean#L12) · [第 6 条 · 组织职责核对](条文补录2801.lean#L52) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L180) · [第 13 条 · 比例下限](条文补录101.lean#L120) · [第 15 条 · 分项义务](条文补录301.lean#L30) · [第 16 条 · 比例下限](条文补录101.lean#L133) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 18 条 · 分项义务](条文补录301.lean#L55) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 21 条 · 可选行为记录](条文补录9901.lean#L69) · [第 22 条 · 阶段义务](条文补录501.lean#L41) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 25 条 · 办理程度核对](条文补录2501.lean#L26) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 28 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L194) · [第 30 条 · 说明与告知内容核对](条文补录3001.lean#L38) · [第 32 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 35 条 · 义务](行为规范001.lean#L12) · [第 36 条 · 前一环节结束后的事项时序](条文补录11201.lean#L48) · [第 37 条 · 阶段义务](条文补录501.lean#L54) · [第 38 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [39](福州市人民代表大会议事规则.lean#L11) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [第 43 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [44](福州市人民代表大会议事规则.lean#L25) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 47 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L96) · [第 50 条 · 登记备案要求](条文补录2401.lean#L63) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 53 条 · 登记备案要求](条文补录2401.lean#L76) · [第 54 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 56 条 · 条件义务](条文补录401.lean#L197) · [第 57 条 · 主体许可行为](条文补录901.lean#L90) · [第 59 条 · 义务](行为规范001.lean#L16) · [第 61 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 62 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 64 条 · 公告发布主体](条文补录2201.lean#L51) · [第 65 条 · 及时办理](条文补录1201.lean#L26) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 67 条 · 施行日](条文补录14201.lean#L104) |
| [福州市保护城市中学小学幼儿园建设用地若干规定](原文/福州市保护城市中学小学幼儿园建设用地若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 5 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 6 条 · 指定主体共同办理的核对](条文补录13901.lean#L95) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 分句条件义务](条文补录601.lean#L157) · [9](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L26) · [11](福州市保护城市中学小学幼儿园建设用地若干规定.lean#L33) · [第 12 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 13 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 16 条 · 施行日](条文补录14201.lean#L121) |
| [福州市历史文化名城保护条例](原文/福州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b) | 47 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 层级职责核对](条文补录4701.lean#L103) · [第 5 条 · 依规办理核对](条文补录3801.lean#L68) · [第 7 条 · 适用语境与履行义务](条文补录14813.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L294) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 11 条 · 制度运行与推行核对](条文补录14808.lean#L11) · [12](福州市历史文化名城保护条例.lean#L11) · [第 13 条 · 工作日数余量](条文补录001.lean#L358) · [第 14 条 · 义务](行为规范001.lean#L298) · [第 15 条 · 义务](行为规范001.lean#L302) · [第 16 条 · 义务](行为规范001.lean#L306) · [第 17 条 · 征求职责核对](条文补录2801.lean#L78) · [18](福州市历史文化名城保护条例.lean#L29) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 21 条 · 办理程度核对](条文补录2501.lean#L39) · [第 22 条 · 数量上限](条文补录101.lean#L159) · [第 23 条 · 并列四项任务](条文补录1101.lean#L117) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 26 条 · 开展活动](条文补录1701.lean#L51) · [第 27 条 · 义务](行为规范001.lean#L310) · [第 28 条 · 征求职责核对](条文补录2801.lean#L91) · [第 29 条 · 分句条件义务](条文补录601.lean#L222) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 34 条 · 分句条件义务](条文补录601.lean#L235) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 36 条 · 征求职责核对](条文补录2801.lean#L104) · [第 37 条 · 鼓励事项](条文补录1501.lean#L54) · [第 39 条 · 法律法规转致](条文补录1001.lean#L169) · [第 40 条 · 罚款区间](条文补录001.lean#L372) · [第 41 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 42 条 · 罚款区间](数值规则.lean#L159) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 46 条 · 义务](行为规范001.lean#L314) · [第 47 条 · 施行日](条文补录14201.lean#L183) |
| [福州市城市养犬管理条例](原文/福州市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 6 条 · 义务](行为规范001.lean#L420) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 8 条 · 社会公开](条文补录1201.lean#L143) · [第 9 条 · 并列两项任务](条文补录1101.lean#L143) · [第 10 条 · 日数余量](条文补录001.lean#L808) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 分项义务](条文补录301.lean#L239) · [第 14 条 · 条件义务](条文补录401.lean#L405) · [第 15 条 · 分句条件义务](条文补录601.lean#L443) · [第 16 条 · 日数余量](条文补录001.lean#L823) · [第 17 条 · 日数余量](条文补录001.lean#L836) · [18](福州市城市养犬管理条例.lean#L16) · [第 19 条 · 日数余量](条文补录001.lean#L853) · [第 20 条 · 义务](行为规范001.lean#L424) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 23 条 · 立即办理](条文补录1201.lean#L156) · [第 24 条 · 分项义务](条文补录301.lean#L259) · [第 25 条 · 禁止行为](条文补录001.lean#L866) · [第 26 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L114) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 28 条 · 分句条件义务](条文补录601.lean#L456) · [第 29 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 30 条 · 立即办理](条文补录1201.lean#L169) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 32 条 · 分项义务](条文补录301.lean#L283) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 34 条 · 义务](行为规范001.lean#L428) · [第 35 条 · 条件义务](条文补录401.lean#L418) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 37 条 · 条件义务](条文补录401.lean#L431) · [第 38 条 · 法律法规转致](条文补录1001.lean#L312) · [第 39 条 · 任一情形](条文补录001.lean#L886) · [第 40 条 · 任一情形](条文补录001.lean#L910) · [第 41 条 · 任一情形](条文补录001.lean#L927) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 44 条 · 义务](行为规范001.lean#L432) · [第 45 条 · 义务](行为规范001.lean#L436) · [第 46 条 · 施行日](条文补录001.lean#L944) |
| [福州市寿山石资源保护办法](原文/福州市寿山石资源保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ad4641a33) | 20 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14804.lean#L29) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14807.lean#L12) · [第 3 条 · 适用语境与履行义务](条文补录14813.lean#L28) · [第 4 条 · 机构身份与职责记录](条文补录14810.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L485) · [第 6 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 7 条 · 义务](行为规范001.lean#L489) · [第 8 条 · 义务](行为规范001.lean#L493) · [第 9 条 · 适用语境与履行义务](条文补录14813.lean#L45) · [第 10 条 · 完整前件与应办分支](条文补录14802.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L497) · [12](福州市寿山石资源保护办法.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录14812.lean#L12) · [第 14 条 · 责令事项及前提核对](条文补录14803.lean#L11) · [15](福州市寿山石资源保护办法.lean#L28) · [第 16 条 · 罚款区间](数值规则.lean#L291) · [第 17 条 · 责令事项及前提核对](条文补录14803.lean#L29) · [第 18 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 19 条 · 处分对象及认定核对](条文补录14803.lean#L47) · [第 20 条 · 施行日](条文补录14201.lean#L324) |
| [福州市文明行为促进条例](原文/福州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d017424e1ea337481) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L482) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L251) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L653) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 19 条 · 条件义务](条文补录401.lean#L574) · [第 20 条 · 鼓励事项](条文补录1501.lean#L152) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 支持事项](条文补录1501.lean#L166) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 29 条 · 并列义务](条文补录401.lean#L587) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L233) · [第 31 条 · 并列两项任务](条文补录1101.lean#L247) · [第 32 条 · 并列义务](条文补录401.lean#L600) · [33](福州市文明行为促进条例.lean#L11) · [34](福州市文明行为促进条例.lean#L42) · [第 35 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 36 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 38 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 39 条 · 列举事项的分项归属](条文补录12801.lean#L97) · [第 40 条 · 健全或完善事项](条文补录1601.lean#L246) · [第 41 条 · 法律法规转致](条文补录1001.lean#L546) · [42](福州市文明行为促进条例.lean#L68) · [第 43 条 · 罚款区间](条文补录001.lean#L1521) · [第 44 条 · 罚款区间](条文补录001.lean#L1536) · [第 45 条 · 罚款区间](数值规则.lean#L385) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 47 条 · 施行日](条文补录001.lean#L1550) |
| [福州市湿地保护办法](原文/福州市湿地保护办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99) | 46 | [第 2 条 · 数量上限](条文补录101.lean#L361) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 8 条 · 并列三项任务](条文补录1101.lean#L299) · [第 9 条 · 加强工作](条文补录1701.lean#L103) · [第 10 条 · 并列两项任务](条文补录1101.lean#L312) · [11](福州市湿地保护办法.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 13 条 · 并列行为核对](条文补录2301.lean#L208) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 15 条 · 义务与禁止](条文补录601.lean#L690) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 18 条 · 层级履行核对](条文补录4701.lean#L223) · [第 19 条 · 分句条件义务](条文补录601.lean#L703) · [第 20 条 · 普遍禁止](条文补录701.lean#L274) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 22 条 · 加强工作](条文补录1701.lean#L116) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 明示途径核对](条文补录2701.lean#L181) · [第 27 条 · 组织活动](条文补录1701.lean#L129) · [第 29 条 · 分项义务](条文补录301.lean#L607) · [第 30 条 · 普遍禁止](条文补录701.lean#L287) · [第 31 条 · 并列行为核对](条文补录2301.lean#L222) · [第 32 条 · 比例下限](条文补录101.lean#L373) · [第 33 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L754) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 37 条 · 并列两项任务](条文补录1101.lean#L325) · [第 38 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 39 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 罚款区间](条文补录001.lean#L1854) · [第 44 条 · 罚款区间](数值规则.lean#L465) · [第 45 条 · 任一情形](条文补录001.lean#L1869) · [第 46 条 · 施行日](条文补录14201.lean#L442) |
| [福州市专利保护与促进若干规定](原文/福州市专利保护与促进若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812a1115328) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列三项任务](条文补录1101.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L142) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L146) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 期限余量](数值规则.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L150) · [第 20 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 施行日](条文补录14201.lean#L31) |
| [福州市中小学校学生安全防范和伤害事故处理条例](原文/福州市中小学校学生安全防范和伤害事故处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f) | 33 | [第 4 条 · 义务](行为规范001.lean#L157) · [第 7 条 · 义务](行为规范001.lean#L161) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 义务与禁止](条文补录601.lean#L14) · [第 12 条 · 两项禁止](条文补录601.lean#L27) · [第 13 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L28) · [第 15 条 · 直接负责事项](条文补录801.lean#L11) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [第 18 条 · 期限余量](数值规则.lean#L24) · [第 19 条 · 禁止行为](条文补录001.lean#L34) · [第 20 条 · 分句条件义务](条文补录601.lean#L53) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 任一情形](条文补录001.lean#L50) · [第 23 条 · 任一情形](条文补录001.lean#L74) · [第 25 条 · 任一情形](条文补录001.lean#L92) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [福州市人民代表大会代表建议、批评和意见处理办法](原文/福州市人民代表大会代表建议、批评和意见处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L168) · [第 9 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L172) · [第 12 条 · 工作日数余量](条文补录001.lean#L108) · [第 13 条 · 期限余量](数值规则.lean#L39) · [第 14 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 15 条 · 工作日数余量](条文补录001.lean#L122) · [第 16 条 · 并列义务](条文补录401.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L176) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 19 条 · 条件义务](条文补录401.lean#L54) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 数量上限](条文补录101.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L67) · [第 23 条 · 说明与告知内容核对](条文补录3001.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 工作日数余量](条文补录001.lean#L137) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 义务](行为规范001.lean#L180) · [第 31 条 · 并列两项任务](条文补录1101.lean#L26) · [第 32 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 33 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 34 条 · 施行日](条文补录14201.lean#L45) |
| [福州市人民代表大会及其常务委员会立法条例](原文/福州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L187) · [第 6 条 · 义务](行为规范001.lean#L191) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 8 条 · 可选决策程序](条文补录3101.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L195) · [第 10 条 · 义务](行为规范001.lean#L199) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 14 条 · 日数余量](条文补录001.lean#L153) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 明确事项核对](条文补录3001.lean#L25) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 22 条 · 义务和选项分句分别核对](条文补录10301.lean#L60) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 28 条 · 过半数](条文补录101.lean#L26) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 条件许可行为](条文补录901.lean#L12) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L96) · [第 36 条 · 派员职责核对](条文补录2801.lean#L26) · [第 37 条 · 分句条件义务](条文补录601.lean#L79) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 39 条 · 征求职责核对](条文补录2801.lean#L39) · [第 40 条 · 报告报送要求](条文补录2401.lean#L11) · [第 41 条 · 数量下限](条文补录101.lean#L39) · [第 42 条 · 条件义务](条文补录401.lean#L93) · [第 43 条 · 过半数](条文补录101.lean#L50) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 可选决策程序](条文补录3101.lean#L110) · [第 46 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 47 条 · 可选决策程序](条文补录3101.lean#L124) · [第 49 条 · 期限余量](数值规则.lean#L53) · [第 50 条 · 及时办理](条文补录1201.lean#L13) · [第 51 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 52 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 过半数](条文补录101.lean#L63) · [第 56 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 57 条 · 条件义务](条文补录401.lean#L106) · [第 58 条 · 日数余量](条文补录001.lean#L166) · [第 59 条 · 义务](行为规范001.lean#L203) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 62 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 63 条 · 条件许可行为](条文补录901.lean#L38) · [第 64 条 · 提请决定与决定记录](条文补录11601.lean#L30) · [第 65 条 · 公告发布主体](条文补录2201.lean#L25) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 67 条 · 主体许可行为](条文补录901.lean#L51) · [第 68 条 · 条件义务](条文补录401.lean#L119) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 70 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 施行日](条文补录14201.lean#L59) |
| [福州市人民代表大会常务委员会任免国家机关工作人员条例](原文/福州市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 办理管理主体](条文补录2201.lean#L38) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 报告报送要求](条文补录2401.lean#L24) · [第 11 条 · 在字限定与同案行为核对](条文补录14801.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L132) · [第 13 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 14 条 · 分句条件义务](条文补录601.lean#L92) · [第 15 条 · 条件义务](条文补录401.lean#L145) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 18 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 19 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 21 条 · 可选办理方式](条文补录3101.lean#L152) · [第 22 条 · 过半数](条文补录101.lean#L78) · [第 23 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 24 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L77) · [第 28 条 · 分句条件义务](条文补录601.lean#L105) · [第 29 条 · 施行日](条文补录14201.lean#L76) |
| [福州市人民代表大会常务委员会立法听证办法](原文/福州市人民代表大会常务委员会立法听证办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 任一情形](条文补录001.lean#L180) · [第 6 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 9 条 · 公示公开要求](条文补录2401.lean#L37) · [第 10 条 · 数量下限](条文补录101.lean#L94) · [第 11 条 · 登记备案要求](条文补录2401.lean#L50) · [第 12 条 · 数量下限](条文补录101.lean#L108) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 条件许可行为](条文补录901.lean#L77) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 19 条 · 可选行为记录](条文补录9901.lean#L50) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L210) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 期限余量](数值规则.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L214) · [第 26 条 · 施行日](条文补录14201.lean#L90) |
| [福州市人民防空警报设施管理办法](原文/福州市人民防空警报设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286465a72356) | 17 | [第 3 条 · 地域和事项](条文补录301.lean#L75) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 会同办理](条文补录1201.lean#L39) · [第 7 条 · 条件义务](条文补录401.lean#L210) · [第 8 条 · 阶段义务](条文补录501.lean#L67) · [第 9 条 · 期限余量](数值规则.lean#L86) · [第 14 条 · 禁止行为](条文补录001.lean#L197) · [第 15 条 · 罚款区间](条文补录001.lean#L216) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L52) |
| [福州市住宅专项维修资金管理办法](原文/福州市住宅专项维修资金管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 义务](行为规范001.lean#L221) · [第 8 条 · 分句条件义务](条文补录601.lean#L131) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L225) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 日数余量](条文补录001.lean#L231) · [第 14 条 · 所列节点之后的承办核对](条文补录10601.lean#L97) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 日数余量](条文补录001.lean#L246) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 18 条 · 可选行为记录](条文补录9901.lean#L88) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 21 条 · 并列原则核对](条文补录1401.lean#L26) · [第 22 条 · 义务](行为规范001.lean#L229) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 24 条 · 列举禁令的行为命中](条文补录12801.lean#L29) · [第 25 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 28 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 29 条 · 期限余量](数值规则.lean#L100) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 31 条 · 义务](行为规范001.lean#L233) · [第 32 条 · 义务与禁止](条文补录601.lean#L144) · [第 33 条 · 条件许可行为](条文补录901.lean#L103) · [第 34 条 · 条件义务](条文补录401.lean#L223) · [第 35 条 · 加强工作](条文补录1701.lean#L12) · [第 36 条 · 并列行为核对](条文补录2301.lean#L40) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 38 条 · 法律法规转致](条文补录1001.lean#L65) · [第 39 条 · 罚款区间](条文补录001.lean#L260) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L237) · [第 44 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [第 45 条 · 施行日](条文补录001.lean#L274) |
| [福州市保障台湾同胞投资权益若干规定](原文/福州市保障台湾同胞投资权益若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804c3b34663) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 4 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 5 条 · 可选行为记录](条文补录9901.lean#L107) · [第 6 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 7 条 · 条件许可行为](条文补录901.lean#L116) · [第 8 条 · 条件许可行为](条文补录901.lean#L129) · [第 11 条 · 可选办理依据核对](条文补录6301.lean#L26) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 期限余量](数值规则.lean#L119) · [第 20 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 21 条 · 办理管理主体](条文补录2201.lean#L64) |
| [福州市全域治水条例](原文/福州市全域治水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 7 条 · 分项义务](条文补录301.lean#L91) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 义务](行为规范001.lean#L244) · [第 10 条 · 层级履行核对](条文补录4701.lean#L13) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 12 条 · 主体许可行为](条文补录901.lean#L142) · [第 13 条 · 主体权利行使](条文补录901.lean#L155) · [第 14 条 · 并列义务](条文补录401.lean#L249) · [第 15 条 · 周期办理](条文补录1201.lean#L52) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 义务与禁止](条文补录601.lean#L170) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 清单许可适用](条文补录2001.lean#L13) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L114) · [第 21 条 · 并列两项任务](条文补录1101.lean#L39) · [第 22 条 · 立即办理](条文补录1201.lean#L65) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 24 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 禁止行为](条文补录001.lean#L287) · [第 27 条 · 并列三项任务](条文补录1101.lean#L52) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 30 条 · 并列义务](条文补录401.lean#L262) · [第 31 条 · 义务](行为规范001.lean#L248) · [第 32 条 · 并列公开核对](条文补录2301.lean#L54) · [第 34 条 · 分句条件义务](条文补录601.lean#L183) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 会同办理](条文补录1201.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L252) · [第 38 条 · 制定文件](条文补录1601.lean#L38) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 并列两项任务](条文补录1101.lean#L78) · [第 41 条 · 并列两项任务](条文补录1101.lean#L91) · [第 42 条 · 层级履行核对](条文补录4701.lean#L58) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 45 条 · 义务](行为规范001.lean#L256) · [第 46 条 · 义务](行为规范001.lean#L260) · [第 47 条 · 各级职责](条文补录701.lean#L14) · [第 48 条 · 规划方案核对](条文补录1401.lean#L39) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 50 条 · 义务](行为规范001.lean#L264) · [第 51 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 52 条 · 鼓励事项](条文补录1501.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L268) · [第 54 条 · 并列原则核对](条文补录1401.lean#L52) · [第 55 条 · 义务](行为规范001.lean#L272) · [第 56 条 · 加强工作](条文补录1701.lean#L38) · [第 57 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L12) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 59 条 · 层级履行核对](条文补录4701.lean#L73) · [第 60 条 · 义务](行为规范001.lean#L276) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 62 条 · 责任转致核对](条文补录3301.lean#L12) · [第 63 条 · 责令事项核对](条文补录2601.lean#L12) · [第 64 条 · 罚款区间](条文补录001.lean#L304) · [第 65 条 · 罚款区间](数值规则.lean#L133) · [第 66 条 · 罚款区间](条文补录001.lean#L317) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 68 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 69 条 · 施行日](条文补录001.lean#L330) |
| [福州市全日制民办教育若干规定](原文/福州市全日制民办教育若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 各级职责](条文补录701.lean#L27) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 鼓励事项](条文补录1501.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L27) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 13 条 · 分句条件义务](条文补录601.lean#L196) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 19 条 · 并列义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范001.lean#L35) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 登记备案要求](条文补录2401.lean#L89) · [第 24 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 25 条 · 义务](行为规范001.lean#L43) · [第 26 条 · 义务](行为规范001.lean#L47) · [第 27 条 · 禁止](行为规范001.lean#L51) · [第 28 条 · 必经手续要求](条文补录3501.lean#L13) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 32 条 · 责令事项核对](条文补录2601.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 34 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 35 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 36 条 · 施行日](条文补录14201.lean#L138) |
| [福州市公共场所控制吸烟条例](原文/福州市公共场所控制吸烟条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 分项义务](条文补录301.lean#L146) · [第 6 条 · 选项中的两项关联记录](条文补录14806.lean#L12) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 8 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L80) · [第 10 条 · 分项义务](条文补录301.lean#L166) · [第 11 条 · 层级权限核对](条文补录4701.lean#L88) · [第 13 条 · 鼓励事项](条文补录1501.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L287) · [第 15 条 · 分项义务](条文补录301.lean#L185) · [第 17 条 · 罚款区间](数值规则.lean#L146) · [第 18 条 · 罚款区间](条文补录001.lean#L343) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 21 条 · 施行日](条文补录14201.lean#L152) |
| [福州市农业技术推广若干规定](原文/福州市农业技术推广若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4) | 22 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L30) · [第 2 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 4 条 · 并列三项任务](条文补录1101.lean#L104) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 8 条 · 原则适用核对](条文补录3801.lean#L54) · [第 9 条 · 重复规范词并列义务核对](条文补录8801.lean#L27) · [第 10 条 · 普遍禁止](条文补录701.lean#L40) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 13 条 · 数量下限](条文补录101.lean#L146) · [第 14 条 · 条件下的两项禁止](条文补录601.lean#L209) · [第 16 条 · 条件许可行为](条文补录901.lean#L168) · [第 19 条 · 禁止](行为规范001.lean#L58) · [第 21 条 · 办理管理主体](条文补录2201.lean#L77) · [第 22 条 · 施行日](条文补录14201.lean#L166) |
| [福州市古树名木保护管理办法](原文/福州市古树名木保护管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 16 条 · 日数余量](条文补录001.lean#L387) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 18 条 · 列举情形之一](条文补录301.lean#L220) · [第 19 条 · 及时办理](条文补录1201.lean#L104) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 禁止行为](条文补录001.lean#L409) · [第 25 条 · 任一情形](条文补录001.lean#L428) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L165) · [第 27 条 · 经准许或通过后的事项时序](条文补录11201.lean#L66) · [第 28 条 · 分句条件义务](条文补录601.lean#L248) · [第 29 条 · 条件下的义务与禁止](条文补录601.lean#L261) · [第 30 条 · 为字限定与同案行为核对](条文补录8101.lean#L41) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 法律法规转致](条文补录1001.lean#L195) · [第 33 条 · 罚款区间](条文补录001.lean#L445) · [第 34 条 · 罚款区间](条文补录001.lean#L458) · [第 35 条 · 任一情形](条文补录001.lean#L472) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 37 条 · 罚款区间](数值规则.lean#L172) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 39 条 · 施行日](条文补录001.lean#L491) |
| [福州市园林绿化管理条例](原文/福州市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 阶段义务](条文补录501.lean#L93) · [第 9 条 · 条件义务](条文补录401.lean#L314) · [第 10 条 · 条件义务](条文补录401.lean#L327) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 比例下限](条文补录101.lean#L171) · [第 14 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 16 条 · 层级履行核对](条文补录4701.lean#L118) · [第 17 条 · 工作日数余量](条文补录001.lean#L504) · [第 18 条 · 比例下限](条文补录101.lean#L192) · [第 19 条 · 分句条件义务](条文补录601.lean#L274) · [第 20 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 21 条 · 义务](行为规范001.lean#L321) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 24 条 · 义务](行为规范001.lean#L325) · [第 25 条 · 工作日数余量](条文补录001.lean#L520) · [第 26 条 · 禁止行为](条文补录001.lean#L535) · [第 27 条 · 禁止](行为规范001.lean#L329) · [第 28 条 · 工作日数余量](条文补录001.lean#L560) · [第 29 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 30 条 · 分句条件义务](条文补录601.lean#L300) · [第 31 条 · 义务](行为规范001.lean#L333) · [第 32 条 · 义务](行为规范001.lean#L337) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 34 条 · 法律法规转致](条文补录1001.lean#L234) · [第 35 条 · 罚款区间](数值规则.lean#L185) · [第 36 条 · 罚款区间](条文补录001.lean#L577) · [第 37 条 · 罚款区间](条文补录001.lean#L595) · [第 38 条 · 罚款区间](条文补录001.lean#L611) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 43 条 · 施行日](条文补录14201.lean#L197) |
| [福州市地下热水(温泉)管理办法](原文/福州市地下热水%28温泉%29管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 普遍禁止](条文补录701.lean#L66) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 9 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 11 条 · 义务](行为规范001.lean#L344) · [第 13 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 19 条 · 报请批准或通过与结果记录](条文补录11601.lean#L47) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 21 条 · 分句条件义务](条文补录601.lean#L313) · [第 22 条 · 决定审批主体](条文补录2201.lean#L90) · [第 24 条 · 办理管理主体](条文补录2201.lean#L103) · [第 25 条 · 罚款上限](条文补录101.lean#L205) · [第 27 条 · 期限余量](数值规则.lean#L198) · [第 28 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 29 条 · 义务](行为规范001.lean#L348) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 31 条 · 施行日](条文补录14201.lean#L211) |
| [福州市城乡规划条例](原文/福州市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479) | 55 | [第 2 条 · 办理程度核对](条文补录2501.lean#L52) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 各级职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L355) · [第 8 条 · 普遍义务](条文补录701.lean#L92) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 10 条 · 义务](行为规范001.lean#L359) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L182) · [第 12 条 · 组织实施主体](条文补录2201.lean#L116) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 15 条 · 决定审批主体](条文补录2201.lean#L129) · [第 16 条 · 决定审批主体](条文补录2201.lean#L142) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 18 条 · 可选承办与办理环节](条文补录6501.lean#L186) · [第 19 条 · 义务](行为规范001.lean#L363) · [第 20 条 · 标准规范核对](条文补录1401.lean#L78) · [第 21 条 · 数量下限](条文补录101.lean#L220) · [第 22 条 · 义务](行为规范001.lean#L367) · [第 23 条 · 工作日数余量](条文补录001.lean#L624) · [第 24 条 · 分句条件义务](条文补录601.lean#L326) · [第 26 条 · 日数余量](条文补录001.lean#L640) · [第 27 条 · 期限余量](数值规则.lean#L212) · [第 28 条 · 日数余量](条文补录001.lean#L654) · [第 29 条 · 阶段义务](条文补录501.lean#L132) · [第 30 条 · 日数余量](条文补录001.lean#L667) · [第 31 条 · 条件义务](条文补录401.lean#L340) · [第 32 条 · 数量上限](条文补录101.lean#L231) · [第 33 条 · 条件义务](条文补录401.lean#L353) · [第 34 条 · 条件义务](条文补录401.lean#L366) · [第 36 条 · 阶段义务](条文补录501.lean#L145) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 39 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 40 条 · 阶段义务](条文补录501.lean#L158) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 42 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 44 条 · 条件义务](条文补录401.lean#L379) · [第 45 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 46 条 · 数量下限](条文补录101.lean#L242) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 48 条 · 逐项可选行为核对](条文补录7901.lean#L47) · [第 49 条 · 义务](行为规范001.lean#L371) · [第 52 条 · 罚款上限](条文补录101.lean#L254) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L260) |
| [福州市城市供水管理办法](原文/福州市城市供水管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 3 条 · 加强工作](条文补录1701.lean#L64) · [第 4 条 · 职责分工事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L378) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L84) · [第 7 条 · 并列行为核对](条文补录2301.lean#L82) · [第 8 条 · 分句条件义务](条文补录601.lean#L365) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 10 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 11 条 · 义务](行为规范001.lean#L382) · [第 12 条 · 义务](行为规范001.lean#L386) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L390) · [第 17 条 · 义务](行为规范001.lean#L394) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 20 条 · 条件许可行为](条文补录901.lean#L181) · [第 21 条 · 分句条件义务](条文补录601.lean#L378) · [第 22 条 · 条件义务](条文补录401.lean#L392) · [第 23 条 · 义务](行为规范001.lean#L398) · [第 24 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 26 条 · 条件许可行为](条文补录901.lean#L194) · [第 27 条 · 禁止](行为规范001.lean#L402) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 30 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 32 条 · 列举禁令的行为命中](条文补录12801.lean#L46) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 34 条 · 阶段义务](条文补录501.lean#L171) · [第 35 条 · 办理管理主体](条文补录2201.lean#L155) · [第 36 条 · 罚款区间](条文补录001.lean#L682) · [第 37 条 · 罚款区间](条文补录001.lean#L695) · [第 38 条 · 罚款区间](条文补录001.lean#L715) · [第 39 条 · 罚款区间](数值规则.lean#L225) · [第 40 条 · 罚款区间](条文补录001.lean#L740) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 43 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 44 条 · 施行日](条文补录14201.lean#L228) |
| [福州市城市公园管理办法](原文/福州市城市公园管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a) | 33 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L29) · [第 2 条 · 公告发布主体](条文补录2201.lean#L168) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 7 条 · 会同办理](条文补录1201.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L409) · [第 9 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [第 11 条 · 批准或同意等前提](条文补录501.lean#L184) · [第 12 条 · 两项禁止](条文补录601.lean#L404) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 两项禁止](条文补录601.lean#L417) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 两项禁止](条文补录601.lean#L430) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L97) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 21 条 · 规定要求核对](条文补录1401.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L413) · [第 23 条 · 决定审批主体](条文补录2201.lean#L181) · [第 24 条 · 禁止行为](条文补录001.lean#L753) · [第 25 条 · 罚款区间](数值规则.lean#L238) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 27 条 · 罚款区间](条文补录001.lean#L777) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 29 条 · 罚款区间](条文补录001.lean#L792) · [第 30 条 · 条件许可行为](条文补录901.lean#L207) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 33 条 · 施行日](条文补录14201.lean#L245) |
| [福州市城市内河管理条例](原文/福州市城市内河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689) | 35 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 普遍禁止](条文补录701.lean#L118) · [第 8 条 · 主体权利行使](条文补录901.lean#L220) · [第 9 条 · 义务](行为规范001.lean#L443) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 分项义务](条文补录301.lean#L304) · [第 12 条 · 日数余量](条文补录001.lean#L957) · [第 13 条 · 义务](行为规范001.lean#L447) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 15 条 · 并列两项任务](条文补录1101.lean#L156) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L130) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 20 条 · 并列三项任务](条文补录1101.lean#L169) · [第 21 条 · 层级履行核对](条文补录4701.lean#L133) · [第 23 条 · 同一记录可选事项核对](条文补录6701.lean#L123) · [第 24 条 · 法律法规转致](条文补录1001.lean#L351) · [第 25 条 · 罚款区间](数值规则.lean#L251) · [第 26 条 · 罚款区间](条文补录001.lean#L972) · [第 27 条 · 任一情形](条文补录001.lean#L985) · [第 28 条 · 罚款区间](条文补录001.lean#L1004) · [第 29 条 · 任一情形](条文补录001.lean#L1018) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 32 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 33 条 · 可选参照与事项核对](条文补录8501.lean#L137) · [第 34 条 · 义务](行为规范001.lean#L451) · [第 35 条 · 施行日](条文补录14201.lean#L262) |
| [福州市城市排水设施建设与管理办法](原文/福州市城市排水设施建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L482) · [第 10 条 · 条件义务](条文补录401.lean#L444) · [第 11 条 · 并列行为核对](条文补录2301.lean#L96) · [第 12 条 · 条件禁止](条文补录401.lean#L457) · [第 13 条 · 期限余量](数值规则.lean#L264) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 15 条 · 分句条件禁止](条文补录601.lean#L495) · [第 16 条 · 并列行为核对](条文补录2301.lean#L110) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 18 条 · 立即办理](条文补录1201.lean#L182) · [第 20 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 21 条 · 按项核对办理规定](条文补录9301.lean#L199) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 26 条 · 禁止行为](条文补录001.lean#L1035) · [第 27 条 · 提前量](条文补录101.lean#L265) · [第 28 条 · 法律法规转致](条文补录1001.lean#L377) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L68) · [第 30 条 · 司法机关追究分支](条文补录1001.lean#L390) · [第 31 条 · 条件许可行为](条文补录901.lean#L233) · [第 32 条 · 办理管理主体](条文补录2201.lean#L194) · [第 33 条 · 施行日](条文补录14201.lean#L276) |
| [福州市城市部分社会事业设施建设和保护规定](原文/福州市城市部分社会事业设施建设和保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 4 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 6 条 · 禁止事项正反记录核对](条文补录9701.lean#L92) · [第 7 条 · 义务与禁止](条文补录601.lean#L521) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 10 条 · 决定审批主体](条文补录2201.lean#L207) · [第 11 条 · 禁止](行为规范001.lean#L65) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 13 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 15 条 · 施行日](条文补录14201.lean#L293) |
| [福州市大气污染防治办法](原文/福州市大气污染防治办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 7 条 · 并列四项任务](条文补录1101.lean#L182) · [第 8 条 · 并列两项任务](条文补录1101.lean#L195) · [第 9 条 · 主体权利行使](条文补录901.lean#L246) · [第 10 条 · 依规办理核对](条文补录3801.lean#L138) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 义务](行为规范001.lean#L458) · [第 14 条 · 普遍禁止](条文补录701.lean#L131) · [第 15 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 16 条 · 加强工作](条文补录1701.lean#L90) · [第 17 条 · 义务](行为规范001.lean#L462) · [第 18 条 · 义务](行为规范001.lean#L466) · [第 19 条 · 义务](行为规范001.lean#L470) · [第 20 条 · 鼓励事项](条文补录1501.lean#L96) · [第 21 条 · 义务](行为规范001.lean#L474) · [第 22 条 · 义务](行为规范001.lean#L478) · [第 23 条 · 清单义务适用](条文补录2001.lean#L27) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 25 条 · 层级履行核对](条文补录4701.lean#L163) · [第 26 条 · 同一记录可选事项核对](条文补录6701.lean#L155) · [第 27 条 · 周期办理](条文补录1201.lean#L195) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 30 条 · 分句条件义务](条文补录601.lean#L534) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 33 条 · 法律法规转致](条文补录1001.lean#L403) · [第 34 条 · 罚款区间](数值规则.lean#L278) · [第 35 条 · 罚款区间](条文补录001.lean#L1054) · [第 36 条 · 责令事项核对](条文补录2601.lean#L40) · [第 37 条 · 责令事项核对](条文补录2601.lean#L54) · [第 38 条 · 罚款区间](条文补录001.lean#L1067) · [第 39 条 · 罚款区间](条文补录001.lean#L1081) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 41 条 · 施行日](条文补录14201.lean#L310) |
| [福州市寿山石雕刻技艺保护规定](原文/福州市寿山石雕刻技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e08b162961bd3) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 并列四项任务](条文补录1101.lean#L208) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L504) · [第 8 条 · 义务](行为规范001.lean#L508) · [第 9 条 · 义务](行为规范001.lean#L512) · [第 10 条 · 义务](行为规范001.lean#L516) · [第 11 条 · 鼓励职责核对](条文补录2801.lean#L143) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 13 条 · 义务](行为规范001.lean#L520) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 15 条 · 义务](行为规范001.lean#L524) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L528) · [第 19 条 · 义务](行为规范001.lean#L532) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 24 条 · 按项核对政策支持](条文补录9301.lean#L216) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 27 条 · 施行日](条文补录001.lean#L1094) |
| [福州市市容和环境卫生管理办法](原文/福州市市容和环境卫生管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 4 条 · 并列义务](条文补录401.lean#L470) · [第 5 条 · 义务](行为规范001.lean#L539) · [第 6 条 · 义务](行为规范001.lean#L543) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 义务](行为规范001.lean#L547) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 14 条 · 条件义务](条文补录401.lean#L483) · [第 15 条 · 条件义务](条文补录401.lean#L496) · [第 17 条 · 日数余量](条文补录001.lean#L1107) · [第 20 条 · 组织实施主体](条文补录2201.lean#L220) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 24 条 · 释义及其明列示例核对](条文补录9201.lean#L71) · [第 25 条 · 义务](行为规范001.lean#L551) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 27 条 · 义务](行为规范001.lean#L555) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 30 条 · 法律法规转致](条文补录1001.lean#L442) · [第 31 条 · 罚款区间](数值规则.lean#L305) · [第 32 条 · 罚款区间](条文补录001.lean#L1126) · [第 33 条 · 罚款区间](条文补录001.lean#L1144) · [第 34 条 · 罚款区间](条文补录001.lean#L1169) · [第 35 条 · 任一情形](条文补录001.lean#L1187) · [第 36 条 · 罚款区间](条文补录001.lean#L1202) · [第 37 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 38 条 · 条件许可行为](条文补录901.lean#L259) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 41 条 · 施行日](条文补录14201.lean#L338) |
| [福州市广播电视设施建设与管理若干规定](原文/福州市广播电视设施建设与管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L360) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 义务](行为规范001.lean#L562) · [第 6 条 · 义务](行为规范001.lean#L566) · [第 7 条 · 分句条件义务](条文补录601.lean#L547) · [第 8 条 · 办理管理主体](条文补录2201.lean#L233) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 11 条 · 阶段义务](条文补录501.lean#L197) · [第 12 条 · 禁止行为](条文补录001.lean#L1215) · [第 13 条 · 按时办理](条文补录1201.lean#L208) · [第 14 条 · 日数余量](条文补录001.lean#L1234) · [第 15 条 · 义务](行为规范001.lean#L570) · [第 17 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L1249) · [第 19 条 · 罚款区间](数值规则.lean#L318) · [第 20 条 · 罚款上限](条文补录101.lean#L277) · [第 21 条 · 罚款区间](条文补录001.lean#L1263) · [第 22 条 · 条件许可行为](条文补录901.lean#L272) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 25 条 · 施行日](条文补录14201.lean#L352) |
| [福州市建筑垃圾管理规定](原文/福州市建筑垃圾管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 直接负责事项](条文补录801.lean#L191) · [第 4 条 · 条件义务](条文补录401.lean#L509) · [第 5 条 · 分项义务](条文补录301.lean#L377) · [第 6 条 · 期限余量](数值规则.lean#L332) · [第 7 条 · 分句条件义务](条文补录601.lean#L560) · [第 8 条 · 并列义务](条文补录401.lean#L522) · [第 9 条 · 义务](行为规范001.lean#L577) · [第 10 条 · 任一情形](条文补录001.lean#L1277) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 13 条 · 义务](行为规范001.lean#L581) · [第 14 条 · 普遍禁止](条文补录701.lean#L144) · [第 15 条 · 分项义务](条文补录301.lean#L400) · [第 16 条 · 阶段义务](条文补录501.lean#L210) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 20 条 · 公示公开要求](条文补录2401.lean#L102) · [第 21 条 · 责任转致核对](条文补录3301.lean#L26) · [第 22 条 · 罚款区间](条文补录001.lean#L1293) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 24 条 · 任一情形](条文补录001.lean#L1306) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 28 条 · 施行日](条文补录14201.lean#L366) |
| [福州市志愿服务条例](原文/福州市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 职责分工事项](条文补录801.lean#L206) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 8 条 · 义务与禁止](条文补录601.lean#L573) · [第 9 条 · 并列两项任务](条文补录1101.lean#L221) · [第 10 条 · 条件义务](条文补录401.lean#L535) · [第 11 条 · 义务](行为规范001.lean#L588) · [第 12 条 · 分项义务](条文补录301.lean#L419) · [第 13 条 · 义务](行为规范001.lean#L592) · [第 15 条 · 义务](行为规范001.lean#L596) · [第 16 条 · 适应关系核对](条文补录2701.lean#L129) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L236) · [第 18 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 19 条 · 分项义务](条文补录301.lean#L444) · [第 21 条 · 并列行为核对](条文补录2301.lean#L124) · [第 22 条 · 阶段义务](条文补录501.lean#L223) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 24 条 · 阶段义务](条文补录501.lean#L236) · [第 25 条 · 期限余量](数值规则.lean#L346) · [第 26 条 · 任一情形](条文补录001.lean#L1321) · [第 27 条 · 禁止](行为规范001.lean#L600) · [第 28 条 · 义务](行为规范001.lean#L604) · [第 29 条 · 义务](行为规范001.lean#L608) · [第 30 条 · 义务限定核对·处置对象](条文补录10001.lean#L54) · [第 31 条 · 制定编制主体](条文补录2201.lean#L246) · [第 32 条 · 将字限定与同案行为核对](条文补录8101.lean#L101) · [第 33 条 · 责令事项核对](条文补录2601.lean#L68) · [第 34 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 36 条 · 施行日](条文补录14201.lean#L380) |
| [福州市户外广告设置管理办法](原文/福州市户外广告设置管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe) | 45 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 并列原则核对](条文补录1401.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务](行为规范001.lean#L615) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L619) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 明确事项核对](条文补录3001.lean#L90) · [第 12 条 · 义务](行为规范001.lean#L623) · [第 13 条 · 并列行为核对](条文补录2301.lean#L138) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 15 条 · 任一情形](条文补录001.lean#L1337) · [第 16 条 · 制定编制主体](条文补录2201.lean#L259) · [第 17 条 · 日数余量](条文补录001.lean#L1357) · [第 18 条 · 条件许可行为](条文补录901.lean#L285) · [第 19 条 · 清单义务适用](条文补录2001.lean#L55) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 21 条 · 清单义务适用](条文补录2001.lean#L69) · [第 22 条 · 日数余量](条文补录001.lean#L1371) · [第 23 条 · 日数余量](条文补录001.lean#L1384) · [第 24 条 · 规定要求核对](条文补录1401.lean#L143) · [第 25 条 · 日数余量](条文补录001.lean#L1398) · [第 26 条 · 分项义务](条文补录301.lean#L464) · [第 27 条 · 数量上限](条文补录101.lean#L289) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L152) · [第 30 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 31 条 · 及时办理](条文补录1201.lean#L221) · [第 32 条 · 立即办理](条文补录1201.lean#L234) · [第 33 条 · 期限余量](数值规则.lean#L359) · [第 34 条 · 义务](行为规范001.lean#L627) · [第 35 条 · 义务](行为规范001.lean#L631) · [第 36 条 · 罚款区间](条文补录001.lean#L1412) · [第 37 条 · 罚款区间](条文补录001.lean#L1425) · [第 38 条 · 罚款区间](条文补录001.lean#L1438) · [第 39 条 · 罚款区间](条文补录001.lean#L1451) · [第 40 条 · 罚款区间](条文补录001.lean#L1465) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 42 条 · 分项释义同一对象核对](条文补录9201.lean#L101) · [第 43 条 · 制定编制主体](条文补录2201.lean#L272) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L221) · [第 45 条 · 施行日](条文补录001.lean#L1478) |
| [福州市摩崖石刻保护规定](原文/福州市摩崖石刻保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 原则适用核对](条文补录3801.lean#L180) · [第 5 条 · 制定文件](条文补录1601.lean#L207) · [第 6 条 · 职责分工事项](条文补录801.lean#L236) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 8 条 · 并列两项任务](条文补录1101.lean#L234) · [第 9 条 · 主体许可行为](条文补录901.lean#L298) · [第 10 条 · 义务](行为规范001.lean#L638) · [第 11 条 · 义务](行为规范001.lean#L642) · [第 12 条 · 并列义务](条文补录401.lean#L548) · [第 13 条 · 经准许或通过后的事项时序](条文补录11201.lean#L102) · [第 14 条 · 可选办理方式](条文补录3101.lean#L250) · [第 17 条 · 及时办理](条文补录1201.lean#L247) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 19 条 · 协调关系核对](条文补录2701.lean#L155) · [第 20 条 · 组织开展职责核对](条文补录2801.lean#L156) · [第 21 条 · 普遍禁止](条文补录701.lean#L183) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 24 条 · 及时办理](条文补录1201.lean#L260) · [第 25 条 · 条件禁止](条文补录401.lean#L561) · [第 26 条 · 义务](行为规范001.lean#L646) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 法律法规转致](条文补录1001.lean#L520) · [第 29 条 · 罚款区间](数值规则.lean#L372) · [第 30 条 · 罚款区间](条文补录001.lean#L1491) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 32 条 · 前件合读与选择办理](条文补录15301.lean#L191) · [第 33 条 · 施行日](条文补录001.lean#L1508) |
| [福州市殡葬管理办法](原文/福州市殡葬管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 3 条 · 义务](行为规范001.lean#L72) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 5 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 8 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 9 条 · 规定要求核对](条文补录1401.lean#L156) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 14 条 · 必经手续要求](条文补录3501.lean#L41) · [第 15 条 · 未办手续禁止分支](条文补录3501.lean#L55) · [第 16 条 · 并列行为核对](条文补录2301.lean#L152) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 18 条 · 普遍禁止](条文补录701.lean#L209) · [第 20 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 21 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 22 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 23 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L83) · [第 24 条 · 主体许可行为](条文补录901.lean#L311) · [第 25 条 · 施行日](条文补录14201.lean#L394) |
| [福州市气象灾害防御重点单位管理办法](原文/福州市气象灾害防御重点单位管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed54f0c020db2) | 19 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L498) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 会同办理](条文补录1201.lean#L273) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L660) · [第 9 条 · 并列义务](条文补录401.lean#L613) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 并列义务](条文补录401.lean#L626) · [第 13 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 14 条 · 会同职责核对](条文补录2801.lean#L169) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 16 条 · 法律法规转致](条文补录1001.lean#L572) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L598) · [19](施行日期.lean#L1) |
| [福州市水工程管理条例](原文/福州市水工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69) | 37 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L120) · [第 7 条 · 并列行为核对](条文补录2301.lean#L166) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 10 条 · 条件禁止](条文补录401.lean#L639) · [第 11 条 · 数量下限](条文补录101.lean#L300) · [第 12 条 · 办理管理主体](条文补录2201.lean#L285) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 16 条 · 办理管理主体](条文补录2201.lean#L298) · [第 17 条 · 普遍禁止](条文补录701.lean#L235) · [第 18 条 · 分句条件义务](条文补录601.lean#L599) · [第 19 条 · 禁止行为](条文补录001.lean#L1563) · [第 20 条 · 周期办理](条文补录1201.lean#L286) · [第 21 条 · 层级职责核对](条文补录4701.lean#L178) · [第 22 条 · 未办手续禁止分支](条文补录3501.lean#L69) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L83) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L612) · [第 25 条 · 禁止](行为规范001.lean#L667) · [第 26 条 · 责任转致核对](条文补录3301.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L1585) · [第 28 条 · 倍数罚款](条文补录101.lean#L311) · [第 29 条 · 罚款区间](条文补录001.lean#L1598) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 31 条 · 罚款上限](条文补录101.lean#L325) · [第 32 条 · 罚款区间](数值规则.lean#L399) · [第 33 条 · 罚款区间](条文补录001.lean#L1611) · [第 34 条 · 罚款区间](条文补录001.lean#L1624) · [第 35 条 · 罚款区间](条文补录001.lean#L1637) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 37 条 · 施行日](条文补录14201.lean#L411) |
| [福州市河道防洪岸线管理若干规定](原文/福州市河道防洪岸线管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 5 条 · 义务](行为规范001.lean#L674) · [第 6 条 · 规划方案核对](条文补录1401.lean#L169) · [第 7 条 · 办理管理主体](条文补录2201.lean#L311) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 11 条 · 并列义务](条文补录401.lean#L652) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L678) · [第 14 条 · 禁止行为](条文补录001.lean#L1650) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 16 条 · 罚款区间](数值规则.lean#L412) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L637) · [第 24 条 · 条件许可行为](条文补录901.lean#L324) · [第 25 条 · 施行日](条文补录14201.lean#L425) |
| [福州市海上丝绸之路史迹保护条例](原文/福州市海上丝绸之路史迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301654605741902ea) | 32 | [第 2 条 · 地域和事项](条文补录301.lean#L515) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 7 条 · 分项义务](条文补录301.lean#L532) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 9 条 · 鼓励事项](条文补录1501.lean#L208) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 12 条 · 并列义务](条文补录401.lean#L665) · [第 13 条 · 义务](行为规范001.lean#L685) · [第 14 条 · 征求职责核对](条文补录2801.lean#L182) · [第 16 条 · 义务](行为规范001.lean#L689) · [第 17 条 · 条件义务](条文补录401.lean#L678) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 19 条 · 禁止行为](条文补录001.lean#L1667) · [第 20 条 · 日数余量](条文补录001.lean#L1685) · [第 21 条 · 及时办理](条文补录1201.lean#L299) · [第 22 条 · 并列两项任务](条文补录1101.lean#L260) · [第 23 条 · 组织职责核对](条文补录2801.lean#L195) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 义务](行为规范001.lean#L693) · [第 27 条 · 罚款区间](条文补录001.lean#L1700) · [第 28 条 · 罚款区间](条文补录001.lean#L1715) · [第 29 条 · 罚款区间](数值规则.lean#L426) · [第 30 条 · 法律法规转致](条文补录1001.lean#L650) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 32 条 · 施行日](条文补录001.lean#L1728) |
| [福州市海上交通安全管理条例](原文/福州市海上交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 3 条 · 原则适用核对](条文补录3801.lean#L194) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 义务](行为规范001.lean#L700) · [第 6 条 · 义务](行为规范001.lean#L704) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 8 条 · 阶段义务](条文补录501.lean#L249) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 10 条 · 分句条件义务](条文补录601.lean#L625) · [第 11 条 · 分项义务](条文补录301.lean#L552) · [第 12 条 · 分项禁止](条文补录301.lean#L571) · [第 13 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 14 条 · 并列行为核对](条文补录2301.lean#L180) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 17 条 · 义务](行为规范001.lean#L708) · [第 18 条 · 数量上限](条文补录101.lean#L336) · [第 19 条 · 阶段义务](条文补录501.lean#L262) · [第 20 条 · 条件义务](条文补录401.lean#L691) · [第 21 条 · 阶段义务](条文补录501.lean#L275) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 27 条 · 义务](行为规范001.lean#L712) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 30 条 · 限定方式与履行义务](条文补录13801.lean#L147) · [第 31 条 · 编制文件](条文补录1601.lean#L285) · [第 32 条 · 立即办理](条文补录1201.lean#L312) · [第 33 条 · 并列时效核对](条文补录2301.lean#L194) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L638) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 37 条 · 阶段义务](条文补录501.lean#L288) · [第 38 条 · 义务](行为规范001.lean#L716) · [第 39 条 · 规划方案核对](条文补录1401.lean#L182) · [第 40 条 · 阶段义务](条文补录501.lean#L301) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 42 条 · 及时办理](条文补录1201.lean#L325) · [第 43 条 · 义务](行为规范001.lean#L720) · [第 44 条 · 义务](行为规范001.lean#L724) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 46 条 · 及时办理](条文补录1201.lean#L338) · [第 47 条 · 法律法规转致](条文补录1001.lean#L676) · [第 48 条 · 罚款区间](条文补录001.lean#L1741) · [第 49 条 · 罚款区间](条文补录001.lean#L1757) · [第 50 条 · 罚款区间](数值规则.lean#L439) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 53 条 · 分项释义同一对象核对](条文补录9201.lean#L131) · [第 54 条 · 施行日](条文补录001.lean#L1770) |
| [福州市消防条例](原文/福州市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L591) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 5 条 · 层级职责核对](条文补录4701.lean#L193) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L731) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 11 条 · 分句条件义务](条文补录601.lean#L664) · [第 12 条 · 并列义务](条文补录401.lean#L704) · [第 14 条 · 义务](行为规范001.lean#L735) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 18 条 · 义务](行为规范001.lean#L739) · [第 19 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 20 条 · 同案两步履行核对](条文补录14805.lean#L10) · [第 23 条 · 两项禁止](条文补录601.lean#L677) · [第 25 条 · 普遍禁止](条文补录701.lean#L248) · [第 27 条 · 标准规范核对](条文补录1401.lean#L195) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 29 条 · 义务](行为规范001.lean#L743) · [第 30 条 · 及时办理](条文补录1201.lean#L351) · [第 31 条 · 数量下限](条文补录101.lean#L349) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 33 条 · 条件义务](条文补录401.lean#L717) · [第 34 条 · 并列两项任务](条文补录1101.lean#L286) · [第 35 条 · 鼓励事项](条文补录1501.lean#L222) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 39 条 · 办理管理主体](条文补录2201.lean#L324) · [第 41 条 · 日数余量](条文补录001.lean#L1783) · [第 42 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 43 条 · 义务](行为规范001.lean#L747) · [第 44 条 · 指导职责核对](条文补录2801.lean#L221) · [第 45 条 · 法律法规转致](条文补录1001.lean#L702) · [第 46 条 · 罚款区间](条文补录001.lean#L1796) · [第 47 条 · 任一情形](条文补录001.lean#L1812) · [第 48 条 · 罚款区间](条文补录001.lean#L1828) · [第 49 条 · 罚款区间](数值规则.lean#L452) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 51 条 · 施行日](条文补录001.lean#L1841) |
| [福州市烟花爆竹销售和燃放管理办法](原文/福州市烟花爆竹销售和燃放管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfb3c7aec030c) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L629) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 6 条 · 义务](行为规范001.lean#L761) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L377) · [第 12 条 · 日数余量](条文补录001.lean#L1887) · [第 13 条 · 条件许可行为](条文补录901.lean#L337) · [第 14 条 · 禁止行为](条文补录001.lean#L1900) · [第 15 条 · 条件义务](条文补录401.lean#L730) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L299) · [第 17 条 · 罚款区间](条文补录001.lean#L1917) · [第 18 条 · 罚款区间](条文补录001.lean#L1932) · [第 19 条 · 罚款区间](数值规则.lean#L478) · [第 20 条 · 罚款区间](条文补录001.lean#L1948) · [第 22 条 · 施行日](条文补录001.lean#L1961) |
| [福州市燃气管理办法](原文/福州市燃气管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 4 条 · 直接负责事项](条文补录801.lean#L356) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 6 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 7 条 · 分句条件义务](条文补录601.lean#L716) · [第 9 条 · 标准规范核对](条文补录1401.lean#L208) · [第 10 条 · 全部条件](条文补录001.lean#L1974) · [第 11 条 · 条件禁止](条文补录401.lean#L743) · [第 12 条 · 分句条件禁止](条文补录601.lean#L729) · [第 13 条 · 提前量](条文补录101.lean#L392) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 18 条 · 禁止事项正反记录核对](条文补录9701.lean#L212) · [第 19 条 · 标准规范核对](条文补录1401.lean#L221) · [第 20 条 · 提前量](条文补录101.lean#L404) · [第 22 条 · 义务](行为规范001.lean#L768) · [第 23 条 · 义务](行为规范001.lean#L772) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L138) · [第 28 条 · 分句条件禁止](条文补录601.lean#L742) · [第 29 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 30 条 · 分项义务](条文补录301.lean#L645) · [第 31 条 · 办理管理主体](条文补录2201.lean#L337) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 34 条 · 完整前件与指定办理分支](条文补录14802.lean#L28) · [第 36 条 · 任一情形](条文补录001.lean#L1993) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 40 条 · 条件许可行为](条文补录901.lean#L350) · [第 41 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 42 条 · 办理管理主体](条文补录2201.lean#L350) · [第 43 条 · 施行日](条文补录14201.lean#L456) |
| [福州市物业管理若干规定](原文/福州市物业管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L249) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L665) · [第 5 条 · 职责分工事项](条文补录801.lean#L371) · [第 6 条 · 分项义务](条文补录301.lean#L684) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 8 条 · 按项核对权利行使](条文补录9301.lean#L250) · [第 9 条 · 清单义务适用](条文补录2001.lean#L97) · [第 10 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 11 条 · 办理程度核对](条文补录2501.lean#L117) · [第 12 条 · 日数余量](条文补录001.lean#L2013) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 14 条 · 逐年办理](条文补录1201.lean#L390) · [第 15 条 · 并列行为核对](条文补录2301.lean#L236) · [第 16 条 · 期限余量](数值规则.lean#L491) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L317) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 21 条 · 日数余量](条文补录001.lean#L2028) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 24 条 · 并列义务](条文补录401.lean#L756) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L779) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 28 条 · 可选组织及规划](条文补录3101.lean#L264) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 30 条 · 条件义务](条文补录401.lean#L769) · [第 31 条 · 职责分工事项](条文补录801.lean#L386) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L755) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L278) · [第 37 条 · 阶段义务](条文补录501.lean#L314) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 39 条 · 义务](行为规范001.lean#L783) · [第 40 条 · 条件义务](条文补录401.lean#L782) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 42 条 · 罚款区间](条文补录001.lean#L2047) · [第 43 条 · 罚款区间](条文补录001.lean#L2060) · [第 44 条 · 罚款区间](条文补录001.lean#L2073) · [第 45 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 47 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 48 条 · 施行日](条文补录14201.lean#L473) |
| [福州市环境噪声污染防治若干规定](原文/福州市环境噪声污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 职责分工事项](条文补录801.lean#L401) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L83) · [第 6 条 · 义务](行为规范001.lean#L87) · [第 7 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 8 条 · 条件义务](条文补录401.lean#L795) · [第 9 条 · 标准规范核对](条文补录1401.lean#L234) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 15 条 · 提前量](条文补录101.lean#L416) · [第 16 条 · 分句条件义务](条文补录601.lean#L768) · [第 17 条 · 逐项禁令核对](条文补录4301.lean#L92) · [第 18 条 · 责任转致核对](条文补录3301.lean#L68) · [第 19 条 · 列举行为行政处分核对](条文补录3401.lean#L40) · [第 21 条 · 施行日](条文补录14201.lean#L487) |
| [福州市生活垃圾分类管理条例](原文/福州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域和事项](条文补录301.lean#L704) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 职责分工事项](条文补录801.lean#L431) · [第 7 条 · 义务](行为规范001.lean#L790) · [第 8 条 · 义务](行为规范001.lean#L794) · [第 9 条 · 义务](行为规范001.lean#L798) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 11 条 · 机构身份与应办事项记录](条文补录15001.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L802) · [第 13 条 · 清单义务适用](条文补录2001.lean#L111) · [第 14 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 15 条 · 条件许可行为](条文补录901.lean#L363) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 17 条 · 分句条件义务](条文补录601.lean#L781) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 20 条 · 义务](行为规范001.lean#L806) · [第 21 条 · 分项义务](条文补录301.lean#L721) · [第 22 条 · 义务](行为规范001.lean#L810) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L164) · [第 24 条 · 标准规范核对](条文补录1401.lean#L247) · [第 25 条 · 分项义务](条文补录301.lean#L743) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 28 条 · 层级履行核对](条文补录4701.lean#L238) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 31 条 · 层级履行核对](条文补录4701.lean#L253) · [第 32 条 · 义务](行为规范001.lean#L814) · [第 33 条 · 并列两项任务](条文补录1101.lean#L338) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 36 条 · 义务](行为规范001.lean#L818) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 38 条 · 义务](行为规范001.lean#L822) · [第 39 条 · 鼓励事项](条文补录1501.lean#L236) · [第 40 条 · 鼓励事项](条文补录1501.lean#L250) · [第 41 条 · 并列三项任务](条文补录1101.lean#L351) · [第 42 条 · 并列义务](条文补录401.lean#L808) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 45 条 · 义务](行为规范001.lean#L826) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 47 条 · 完整前件与指定办理分支](条文补录13201.lean#L45) · [第 48 条 · 义务](行为规范001.lean#L830) · [第 49 条 · 罚款区间](数值规则.lean#L505) · [第 50 条 · 罚款区间](条文补录001.lean#L2086) · [第 51 条 · 任一情形](条文补录001.lean#L2099) · [第 52 条 · 任一情形](条文补录001.lean#L2119) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 54 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 55 条 · 施行日](条文补录14201.lean#L501) |
| [福州市私营企业工会若干规定](原文/福州市私营企业工会若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L768) · [第 3 条 · 主体权利行使](条文补录901.lean#L376) · [第 4 条 · 义务](行为规范001.lean#L98) · [第 5 条 · 条件许可行为](条文补录901.lean#L389) · [第 6 条 · 禁止行为与对象同案核对](条文补录7601.lean#L236) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 10 条 · 协助职责核对](条文补录2801.lean#L234) · [第 11 条 · 协助职责核对](条文补录2801.lean#L247) · [第 13 条 · 条件权利行使](条文补录901.lean#L402) · [第 14 条 · 通知告知要求](条文补录2401.lean#L115) · [第 16 条 · 行使条件与完整事项](条文补录2101.lean#L220) · [第 17 条 · 数量上限](条文补录101.lean#L427) · [第 18 条 · 条件与行为同案核对](条文补录14809.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L102) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 23 条 · 施行日](条文补录14201.lean#L515) |
| [福州市私营企业权益保护条例](原文/福州市私营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L146) · [第 3 条 · 义务](行为规范001.lean#L837) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 8 条 · 普遍禁止](条文补录701.lean#L313) · [第 9 条 · 禁止](行为规范001.lean#L841) · [第 10 条 · 权利行使正反记录核对](条文补录9701.lean#L252) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L292) · [第 13 条 · 条件许可行为](条文补录901.lean#L415) · [第 14 条 · 可选办理依据核对](条文补录6301.lean#L74) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 16 条 · 主体许可行为](条文补录901.lean#L428) · [第 17 条 · 并列义务](条文补录401.lean#L821) · [第 18 条 · 主体许可行为](条文补录901.lean#L441) · [第 19 条 · 组织实施主体](条文补录2201.lean#L363) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L335) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L267) · [第 24 条 · 按项核对明列禁止](条文补录9301.lean#L284) · [第 25 条 · 期限余量](数值规则.lean#L518) · [第 26 条 · 并列两项任务](条文补录1101.lean#L364) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 29 条 · 条件许可行为](条文补录901.lean#L454) · [第 30 条 · 施行日](条文补录14201.lean#L532) |
| [福州市科学技术进步若干规定](原文/福州市科学技术进步若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L784) · [第 4 条 · 直接负责事项](条文补录801.lean#L446) · [第 5 条 · 并列四项任务](条文补录1101.lean#L377) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [第 7 条 · 并列四项任务](条文补录1101.lean#L390) · [第 9 条 · 鼓励事项](条文补录1501.lean#L264) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L233) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 14 条 · 鼓励事项](条文补录1501.lean#L292) · [第 15 条 · 健全或完善事项](条文补录1601.lean#L350) · [第 16 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 17 条 · 支持事项](条文补录1501.lean#L306) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 20 条 · 基金或专项资金的设立记录](条文补录12001.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L109) · [第 24 条 · 条件许可行为](条文补录901.lean#L467) · [第 25 条 · 施行日](条文补录14201.lean#L549) |
| [福州市经济技术开发区条例](原文/福州市经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861d79320eb) | 39 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L47) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 7 条 · 可选事项明示除外核对](条文补录8601.lean#L29) · [第 9 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L250) · [第 11 条 · 可选办理方式](条文补录3101.lean#L306) · [第 16 条 · 可选行为记录](条文补录9901.lean#L126) · [第 17 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 20 条 · 数量上限](条文补录101.lean#L440) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 26 条 · 可选行为记录](条文补录9901.lean#L145) · [第 27 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L30) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 32 条 · 规定要求核对](条文补录1401.lean#L260) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 35 条 · 义务](行为规范001.lean#L116) · [第 36 条 · 行使条件与完整事项](条文补录2101.lean#L246) |
| [福州市结核病防治条例](原文/福州市结核病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718) | 22 | [第 2 条 · 地域和事项](条文补录301.lean#L800) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 4 条 · 直接负责事项](条文补录801.lean#L461) · [第 5 条 · 职责分工事项](条文补录801.lean#L476) · [第 6 条 · 义务](行为规范001.lean#L848) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 8 条 · 及时办理](条文补录1201.lean#L403) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L353) · [第 16 条 · 分句条件义务](条文补录601.lean#L794) · [第 19 条 · 罚款区间](数值规则.lean#L532) · [第 20 条 · 罚款区间](条文补录001.lean#L2136) · [第 22 条 · 施行日](条文补录14401.lean#L14) |
| [福州市统计工作管理条例](原文/福州市统计工作管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 3 条 · 日数余量](条文补录001.lean#L2154) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 6 条 · 实际情况和需要核对](条文补录7401.lean#L116) · [第 7 条 · 阶段义务](条文补录501.lean#L327) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 9 条 · 义务](行为规范001.lean#L855) · [第 10 条 · 分句条件义务](条文补录601.lean#L807) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 12 条 · 义务](行为规范001.lean#L859) · [第 13 条 · 主体权利行使](条文补录901.lean#L480) · [第 14 条 · 条件权利行使](条文补录901.lean#L493) · [第 15 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 16 条 · 罚款区间](数值规则.lean#L550) · [第 17 条 · 罚款区间](条文补录001.lean#L2168) · [第 18 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L267) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 22 条 · 日数余量](条文补录001.lean#L2187) · [第 23 条 · 施行日](条文补录14201.lean#L566) |
| [福州市绿化保护带若干规定](原文/福州市绿化保护带若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3435fa8d6264) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L138) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 6 条 · 办理管理主体](条文补录2201.lean#L376) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L195) · [第 8 条 · 办理程度核对](条文补录2501.lean#L208) · [第 10 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 11 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 13 条 · 禁止行为](条文补录001.lean#L2201) · [第 15 条 · 禁止](行为规范001.lean#L866) · [第 16 条 · 明示途径核对](条文补录2701.lean#L194) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L754) · [第 21 条 · 办理管理主体](条文补录2201.lean#L389) · [第 22 条 · 施行日](条文补录14201.lean#L583) |
| [福州市老年教育促进规定](原文/福州市老年教育促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L817) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L339) · [第 5 条 · 职责分工事项](条文补录801.lean#L506) · [第 6 条 · 明示途径核对](条文补录2701.lean#L207) · [第 7 条 · 直接负责事项](条文补录801.lean#L521) · [第 8 条 · 层级履行核对](条文补录4701.lean#L268) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L246) · [第 10 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 12 条 · 社会公开](条文补录1201.lean#L416) · [第 13 条 · 义务](行为规范001.lean#L873) · [第 14 条 · 义务](行为规范001.lean#L877) · [第 15 条 · 义务](行为规范001.lean#L881) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L307) · [第 17 条 · 禁止](行为规范001.lean#L885) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L321) · [第 19 条 · 许可条件与方式](条文补录2101.lean#L259) · [第 20 条 · 支持事项](条文补录1501.lean#L320) · [第 21 条 · 并列两项任务](条文补录1101.lean#L403) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 24 条 · 并列义务](条文补录401.lean#L834) · [第 25 条 · 法律法规转致](条文补录1001.lean#L767) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 27 条 · 未满周岁](条文补录101.lean#L452) · [第 28 条 · 施行日](条文补录001.lean#L2221) |
| [福州市脱胎漆器技艺保护规定](原文/福州市脱胎漆器技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283474017d36ff92fb3f38) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 地域和事项](条文补录301.lean#L835) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 4 条 · 并列三项任务](条文补录1101.lean#L416) · [第 5 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L892) · [第 8 条 · 义务](行为规范001.lean#L896) · [第 9 条 · 义务](行为规范001.lean#L900) · [第 10 条 · 义务](行为规范001.lean#L904) · [第 11 条 · 义务](行为规范001.lean#L908) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 13 条 · 义务](行为规范001.lean#L912) · [第 14 条 · 会同职责核对](条文补录2801.lean#L260) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L301) · [第 17 条 · 义务](行为规范001.lean#L916) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 19 条 · 义务](行为规范001.lean#L920) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 22 条 · 按项核对政策支持](条文补录9301.lean#L318) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 25 条 · 施行日](条文补录001.lean#L2234) |
| [福州市蔬菜基地保护条例](原文/福州市蔬菜基地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 3 条 · 义务](行为规范001.lean#L927) · [第 4 条 · 直接负责事项](条文补录801.lean#L536) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 6 条 · 层级职责核对](条文补录4701.lean#L283) · [第 7 条 · 禁止事项正反记录核对](条文补录9701.lean#L272) · [第 8 条 · 会同分工核对](条文补录4401.lean#L28) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 14 条 · 明确事项核对](条文补录3001.lean#L103) · [第 15 条 · 普遍禁止](条文补录701.lean#L352) · [第 16 条 · 期限余量](数值规则.lean#L564) · [第 17 条 · 办理管理主体](条文补录2201.lean#L402) · [第 18 条 · 办理管理主体](条文补录2201.lean#L415) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 21 条 · 分项义务](条文补录301.lean#L851) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L806) · [第 24 条 · 处分对象及认定核对](条文补录13701.lean#L101) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L819) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 29 条 · 司法机关追究分支](条文补录1001.lean#L832) · [第 30 条 · 制定编制主体](条文补录2201.lean#L428) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 33 条 · 施行日](条文补录14201.lean#L600) |
| [福州市轨道交通条例](原文/福州市轨道交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 地域和事项](条文补录301.lean#L869) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 4 条 · 并列原则核对](条文补录1401.lean#L273) · [第 5 条 · 义务](行为规范001.lean#L934) · [第 6 条 · 直接负责事项](条文补录801.lean#L551) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 8 条 · 鼓励事项](条文补录1501.lean#L348) · [第 9 条 · 并列两项任务](条文补录1101.lean#L429) · [第 10 条 · 义务](行为规范001.lean#L938) · [第 11 条 · 规划方案核对](条文补录1401.lean#L286) · [第 12 条 · 结合情形核对](条文补录2701.lean#L220) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L233) · [第 14 条 · 符合要求核对](条文补录3801.lean#L250) · [第 15 条 · 明示途径核对](条文补录2701.lean#L246) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L820) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L181) · [第 18 条 · 制定编制主体](条文补录2201.lean#L441) · [第 19 条 · 并列行为核对](条文补录2301.lean#L250) · [第 20 条 · 分句条件义务](条文补录601.lean#L833) · [第 21 条 · 义务](行为规范001.lean#L942) · [第 22 条 · 义务](行为规范001.lean#L946) · [第 23 条 · 义务](行为规范001.lean#L950) · [第 24 条 · 工作日数余量](条文补录001.lean#L2247) · [第 26 条 · 义务](行为规范001.lean#L954) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 28 条 · 并列行为核对](条文补录2301.lean#L264) · [第 29 条 · 擅自行为限制](条文补录1301.lean#L429) · [第 30 条 · 可选申请及提议](条文补录3101.lean#L334) · [第 33 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L301) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 38 条 · 阶段义务](条文补录501.lean#L340) · [第 39 条 · 禁止行为](条文补录001.lean#L2268) · [第 40 条 · 禁止行为](条文补录001.lean#L2286) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 42 条 · 条件义务](条文补录401.lean#L847) · [第 43 条 · 前件合读与选择办理](条文补录15301.lean#L407) · [第 44 条 · 及时办理](条文补录1201.lean#L429) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 46 条 · 罚款区间](条文补录001.lean#L2309) · [第 47 条 · 同版引款前件](条文补录10201.lean#L12) · [第 48 条 · 条件权利行使](条文补录901.lean#L506) · [第 49 条 · 罚款区间](条文补录001.lean#L2327) · [第 50 条 · 罚款区间](数值规则.lean#L579) · [第 52 条 · 罚款区间](条文补录001.lean#L2341) · [第 53 条 · 罚款区间](条文补录001.lean#L2357) · [第 54 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 56 条 · 施行日](条文补录14401.lean#L28) |
| [福州市软木画技艺保护规定](原文/福州市软木画技艺保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L885) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L191) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 5 条 · 并列三项任务](条文补录1101.lean#L442) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L961) · [第 9 条 · 义务](行为规范001.lean#L965) · [第 10 条 · 义务](行为规范001.lean#L969) · [第 11 条 · 义务](行为规范001.lean#L973) · [第 12 条 · 义务](行为规范001.lean#L977) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [第 14 条 · 义务](行为规范001.lean#L981) · [第 15 条 · 义务](行为规范001.lean#L985) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L352) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 25 条 · 施行日](条文补录001.lean#L2371) |
| [福州市闽剧保护规定](原文/福州市闽剧保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 地域和事项](条文补录301.lean#L901) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L41) · [第 5 条 · 并列三项任务](条文补录1101.lean#L455) · [第 6 条 · 直接负责事项](条文补录801.lean#L566) · [第 7 条 · 层级履行核对](条文补录4701.lean#L298) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L376) · [第 14 条 · 并列三项任务](条文补录1101.lean#L468) · [第 15 条 · 义务](行为规范001.lean#L992) · [第 16 条 · 层级履行核对](条文补录4701.lean#L313) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 18 条 · 并列三项任务](条文补录1101.lean#L481) · [第 19 条 · 层级履行核对](条文补录4701.lean#L328) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 21 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 22 条 · 可选参照与事项核对](条文补录8501.lean#L263) · [第 23 条 · 施行日](条文补录001.lean#L2384) |
| [福州市闽菜技艺文化保护规定](原文/福州市闽菜技艺文化保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e864a5fe0) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 5 条 · 义务](行为规范001.lean#L999) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L1003) · [第 8 条 · 会同办理](条文补录1201.lean#L442) · [第 9 条 · 义务](行为规范001.lean#L1007) · [第 10 条 · 并列公开核对](条文补录2301.lean#L278) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 12 条 · 可选行为记录](条文补录9901.lean#L164) · [第 13 条 · 清单义务适用](条文补录2001.lean#L125) · [第 14 条 · 制定编制主体](条文补录2201.lean#L454) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L362) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 20 条 · 任一情形](条文补录001.lean#L2397) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 22 条 · 施行日](条文补录001.lean#L2413) |
| [福州市除四害条例](原文/福州市除四害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L917) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L63) · [第 4 条 · 直接负责事项](条文补录801.lean#L581) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 6 条 · 义务](行为规范001.lean#L1014) · [第 7 条 · 义务](行为规范001.lean#L1018) · [第 8 条 · 义务](行为规范001.lean#L1022) · [第 9 条 · 直接负责事项](条文补录801.lean#L596) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 11 条 · 义务](行为规范001.lean#L1026) · [第 12 条 · 义务](行为规范001.lean#L1030) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L455) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 16 条 · 义务](行为规范001.lean#L1034) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 19 条 · 日数余量](条文补录001.lean#L2426) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L160) · [第 21 条 · 日数余量](条文补录001.lean#L2440) · [第 22 条 · 主体许可行为](条文补录901.lean#L519) · [第 23 条 · 义务](行为规范001.lean#L1038) · [第 24 条 · 义务](行为规范001.lean#L1042) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 26 条 · 罚款区间](数值规则.lean#L597) · [第 27 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 29 条 · 施行日](条文补录14201.lean#L617) |
| [福州市非物质文化遗产保护规定](原文/福州市非物质文化遗产保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域和事项](条文补录301.lean#L933) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 7 条 · 工作措施与目标分列核对](条文补录14811.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 9 条 · 条件义务](条文补录401.lean#L860) · [第 10 条 · 条件义务](条文补录401.lean#L873) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 14 条 · 明示途径核对](条文补录2701.lean#L259) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L1049) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 18 条 · 条件义务](条文补录401.lean#L886) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L386) · [第 20 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 21 条 · 组织活动](条文补录1701.lean#L168) · [第 22 条 · 层级履行核对](条文补录4701.lean#L343) · [第 23 条 · 罚款区间](数值规则.lean#L613) · [第 24 条 · 依法办理主体核对](条文补录5501.lean#L124) · [第 25 条 · 法律法规转致](条文补录1001.lean#L910) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 27 条 · 施行日](条文补录001.lean#L2455) |
| [福州市预防和查处窃电行为条例](原文/福州市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9c1853a83) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 2 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L234) · [第 6 条 · 适用语境与行使权利](条文补录13801.lean#L198) · [第 7 条 · 及时办理](条文补录1201.lean#L468) · [第 8 条 · 数量下限](条文补录101.lean#L463) · [第 9 条 · 条件许可行为](条文补录901.lean#L532) · [第 10 条 · 工作日数余量](条文补录001.lean#L2468) · [第 11 条 · 任一情形](条文补录001.lean#L2487) · [第 12 条 · 日数余量](条文补录001.lean#L2503) · [第 13 条 · 期限余量](数值规则.lean#L626) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L403) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L420) · [第 16 条 · 数量上限](条文补录101.lean#L474) · [第 18 条 · 倍数罚款](条文补录101.lean#L487) · [第 19 条 · 罚款区间](条文补录001.lean#L2522) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L936) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 22 条 · 倍数罚款](条文补录101.lean#L501) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 25 条 · 施行日](条文补录14201.lean#L631) |
| [福州市风景名胜区管理条例](原文/福州市风景名胜区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录301.lean#L949) · [第 3 条 · 加强工作](条文补录1701.lean#L181) · [第 4 条 · 分项义务](条文补录301.lean#L966) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 6 条 · 分项义务](条文补录301.lean#L988) · [第 7 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 8 条 · 义务](行为规范001.lean#L1056) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 10 条 · 条件义务](条文补录401.lean#L899) · [第 11 条 · 登记备案要求](条文补录2401.lean#L128) · [第 12 条 · 义务](行为规范001.lean#L1060) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 15 条 · 及时办理](条文补录1201.lean#L481) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 17 条 · 依规办理核对](条文补录3801.lean#L264) · [第 19 条 · 鼓励事项](条文补录1501.lean#L376) · [第 20 条 · 义务](行为规范001.lean#L1064) · [第 21 条 · 义务](行为规范001.lean#L1068) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L175) · [第 23 条 · 普遍禁止](条文补录701.lean#L378) · [第 24 条 · 义务](行为规范001.lean#L1072) · [第 25 条 · 义务](行为规范001.lean#L1076) · [第 26 条 · 义务](行为规范001.lean#L1080) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L264) · [第 29 条 · 分项禁止](条文补录301.lean#L1011) · [第 30 条 · 标准规范核对](条文补录1401.lean#L299) · [第 31 条 · 罚款区间](条文补录001.lean#L2535) · [第 32 条 · 罚款区间](条文补录001.lean#L2548) · [第 33 条 · 罚款区间](数值规则.lean#L643) · [第 34 条 · 罚款区间](条文补录001.lean#L2561) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L137) · [第 36 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L137) · [第 37 条 · 施行日](条文补录14201.lean#L645) |
| [福州市食用农产品质量安全管理办法](原文/福州市食用农产品质量安全管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286085741fa2) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 规定要求核对](条文补录1401.lean#L312) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 5 条 · 义务](行为规范001.lean#L1087) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 8 条 · 标准规范核对](条文补录1401.lean#L325) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 15 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L190) · [第 19 条 · 并列两项任务](条文补录1101.lean#L494) · [第 20 条 · 义务](行为规范001.lean#L1091) · [第 21 条 · 限期指令核对](条文补录2601.lean#L82) · [第 22 条 · 罚款区间](条文补录001.lean#L2575) · [第 23 条 · 罚款区间](数值规则.lean#L657) · [第 24 条 · 罚款区间](条文补录001.lean#L2589) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L155) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L962) · [第 28 条 · 施行日](条文补录14201.lean#L659) |
| [福州长乐国际机场保护条例](原文/福州长乐国际机场保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed8d152d48) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 4 条 · 并列行为核对](条文补录2301.lean#L292) · [第 5 条 · 日数余量](条文补录001.lean#L2603) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 10 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L1098) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 13 条 · 书面方式](条文补录1201.lean#L494) · [第 14 条 · 书面方式](条文补录1201.lean#L507) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L282) · [第 19 条 · 条件义务](条文补录401.lean#L912) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L194) · [第 23 条 · 罚款区间](数值规则.lean#L671) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L26) · [第 27 条 · 罚款区间](条文补录001.lean#L2617) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 29 条 · 罚款区间](条文补录001.lean#L2630) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 32 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 35 条 · 公告发布主体](条文补录2201.lean#L467) · [第 36 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 37 条 · 施行日](条文补录14201.lean#L673) |
| [福清融侨经济技术开发区条例](原文/福清融侨经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128657a262458) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 4 条 · 列举事项的分项归属](条文补录12801.lean#L165) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L182) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 9 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L403) · [第 11 条 · 办理程度核对](条文补录2501.lean#L247) · [第 12 条 · 并列行为核对](条文补录2301.lean#L306) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 18 条 · 义务](行为规范001.lean#L123) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 22 条 · 义务](行为规范001.lean#L127) · [第 23 条 · 义务](行为规范001.lean#L131) · [第 24 条 · 可选办理方式](条文补录3101.lean#L348) · [第 28 条 · 可选行为记录](条文补录9901.lean#L183) · [第 29 条 · 义务分支的明文例外](条文补录11501.lean#L48) · [第 32 条 · 数量上限](条文补录101.lean#L516) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 35 条 · 决定审批主体](条文补录2201.lean#L480) · [第 36 条 · 可选办理依据核对](条文补录6301.lean#L90) · [第 38 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 40 条 · 施行日](条文补录14401.lean#L42) |
| [关于在中国(福建)自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定](原文/关于在中国%28福建%29自由贸易试验区福州片区暂时调整实施本市有关地方性法规规定的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807af714989) | 待核 | — |
| [福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/福州市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f601840df77a447486) | 待核 | — |
| [福州市关于集会游行示威的若干规定](原文/福州市关于集会游行示威的若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128109c7d50fe) | 待核 | — |
| [福州市城市道路建设与管理办法](原文/福州市城市道路建设与管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff28964063) | 待核 | — |
| [福州市气象探测环境和设施保护规定](原文/福州市气象探测环境和设施保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128675a942619) | 待核 | — |
| [福州市河道采砂管理办法](原文/福州市河道采砂管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128640ca62303) | 待核 | — |
| [福州市法律援助条例](原文/福州市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe385b3f58) | 待核 | — |
| [福州市茉莉花茶保护规定](原文/福州市茉莉花茶保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803125144b7) | 待核 | — |
| [福州市荣誉市民称号授予条例](原文/福州市荣誉市民称号授予条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280272b2440c) | 待核 | — |
| [福州市行政服务条例](原文/福州市行政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f30aa4f90) | 待核 | — |
| [福州市闽江河口湿地自然保护区管理办法](原文/福州市闽江河口湿地自然保护区管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018529f59d0801a7) | 待核 | — |

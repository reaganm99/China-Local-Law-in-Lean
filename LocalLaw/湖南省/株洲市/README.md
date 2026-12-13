# 株洲市地方性法规

[返回湖南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 379 / 379 个可计条号，其中 367 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [株洲市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b)

索引公布日 2024-12-16，施行日 2025-01-01。

> 第十四条　法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 14 条 · 统一审议后的报告印发 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议后的报告印发。报告与修改稿经主席团会议审议通过后印发，报告须说明重要的不同意见。 -/
def materialsReadyForDistribution
    (reportSubmitted revisionSubmitted importantDissent dissentExplained presidiumApproved : Bool) : Bool :=
  reportSubmitted && revisionSubmitted && (!importantDissent || dissentExplained) && presidiumApproved

theorem importantDissentRequiresExplanation :
    materialsReadyForDistribution true true true false true = false := rfl

example : materialsReadyForDistribution true true true true true = true := rfl
example : materialsReadyForDistribution true true false false false = false := rfl
```

</details>

> 第三十五条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团或者主任会议同意，并向大会或者常务委员会会议报告，对该地方性法规案的审议即行终止。

[第 35 条 · 交付表决前撤回法规案 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回法规案。列入会议议程的法规案须由提案人在交付表决前请求撤回，经说明理由、有关机关同意及向相应会议报告后终止审议。 -/
def terminatesDeliberationOnWithdrawal
    (onAgenda beforeSubmissionForVote proposerRequests reasonsGiven properApproval meetingInformed : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && proposerRequests && reasonsGiven && properApproval && meetingInformed

theorem withdrawalRequiresMeetingReport :
    terminatesDeliberationOnWithdrawal true true true true true false = false := rfl

example : terminatesDeliberationOnWithdrawal true true true true true true = true := rfl
example : terminatesDeliberationOnWithdrawal true false true true true true = false := rfl
```

</details>

> 第三十六条　交付市人民代表大会或者常务委员会会议表决未获通过的地方性法规案，提案人修改完善后可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。

[第 36 条 · 表决未通过后重新提出 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过后重新提出。未获表决通过的法规案，可由提案人修改完善后按规定程序重新提出，由相应机关决定是否列入议程。 -/
def mayResubmitBill
    (failedVote revisedByProposer followsProcedure : Bool) : Bool :=
  failedVote && revisedByProposer && followsProcedure

def mayPlaceResubmittedBillOnAgenda
    (failedVote revisedByProposer followsProcedure properDecision : Bool) : Bool :=
  mayResubmitBill failedVote revisedByProposer followsProcedure && properDecision

theorem resubmissionDoesNotSetAgenda (failedVote revisedByProposer followsProcedure : Bool) :
    mayPlaceResubmittedBillOnAgenda failedVote revisedByProposer followsProcedure false = false := by
  simp [mayPlaceResubmittedBillOnAgenda]

example : mayPlaceResubmittedBillOnAgenda true true true true = true := rfl
example : mayPlaceResubmittedBillOnAgenda true false true true = false := rfl
```

</details>

> 第四十六条　法制委员会或者有关专门委员会审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市地方性法规相抵触而市人民政府不予修改或者废止的，应当向常务委员会提出予以撤销的议案，由主任会议决定提请常务委员会会议审议决定。

[第 46 条 · 政府规章撤销议案 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规章撤销议案。有权委员会审查认为市政府规章与所列上位规范相抵触，且市政府不予修改或者废止时，应向常委会提出撤销议案。 -/
def mustProposeRevocation
    (competentCommitteeFoundConflict cityAmends cityRepeals : Bool) : Bool :=
  competentCommitteeFoundConflict && !(cityAmends || cityRepeals)

theorem correctionPrecludesRevocationProposalDuty :
    mustProposeRevocation true true false = false ∧ mustProposeRevocation true false true = false :=
  ⟨rfl, rfl⟩

example : mustProposeRevocation true false false = true := rfl
example : mustProposeRevocation false false false = false := rfl
```

</details>

### [株洲市公共安全视频图像信息系统管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1)

索引公布日 2023-12-14，施行日 2024-03-01。

> 第七条　公共安全视频图像信息系统的建设范围，根据相关法律、法规和《公共安全重点区域视频图像信息采集规范》等国家强制性标准确定。
> 公共安全视频图像信息系统建成后，公安机关应当登记造册，告知其所有权人或者管理人相关权利和义务。

[第 7 条 · 建设完成后登记告知 · 查看 Lean 形式化](株洲市公共安全视频图像信息系统管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设完成后登记告知。公安机关应在系统建成后登记造册并告知所有权人或管理人相关权利义务。 -/
def article7 (systemCompleted registeredAndNotified : Bool) : Bool :=
  !systemCompleted || registeredAndNotified

theorem completedSystemRequiresRegistrationAndNotice : article7 true false = false := by
  simp [article7]

example : article7 true true = true := by decide
example : article7 false false = true := by decide
```

</details>

> 第八条　禁止在公共区域内的下列私密空间安装视频图像采集设备，但是法律另有规定的除外：
> （一）旅馆业客房；
> （二）集体宿舍；
> （三）公共浴室、母婴室、试衣间、更衣室、化妆间和卫生间；
> （四）其他可能侵犯个人隐私的私密空间。
> 对前款规定的私密空间负有经营管理义务的单位或者个人，应当采取必要的安全保障措施，防止在该私密空间内非法安装视频图像采集设备。

[第 8 条 · 私密空间的隐私保护 · 查看 Lean 形式化](株洲市公共安全视频图像信息系统管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 私密空间的隐私保护。公共区域内受保护私密空间禁止安装采集设备，但法律另有规定时适用例外。 -/
def article8 (protectedPrivateSpace statutoryException : Bool) : Bool :=
  protectedPrivateSpace && !statutoryException

theorem protectedSpaceWithoutExceptionProhibitsInstallation : article8 true false = true := by
  simp [article8]

example : article8 true true = false := by decide
example : article8 false false = false := by decide
```

</details>

> 第十条　公共安全视频图像采集设备，应当设置显著的提示标识。
> 提示标识的设置规范由市公安机关制定。

[第 10 条 · 提示标识 · 查看 Lean 形式化](株洲市公共安全视频图像信息系统管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提示标识。公共安全视频图像采集设备应设显著提示标识。 -/
def article10 (coveredCollectionDevice visibleNoticePresent : Bool) : Bool :=
  !coveredCollectionDevice || visibleNoticePresent

theorem collectionDeviceRequiresVisibleNotice : article10 true false = false := by
  simp [article10]

example : article10 true true = true := by decide
example : article10 false false = true := by decide
```

</details>

> 第十四条　因老人、儿童、智力障碍者等特殊群体人员走失，其监护人、近亲属可以申请公安机关查阅公共安全视频图像信息。
> 公安机关应当制定并公开申请查阅公共安全视频图像信息的条件和程序，符合条件的，公安机关应当查阅并将结果告知申请人。

[第 14 条 · 申请处理程序 · 查看 Lean 形式化](株洲市公共安全视频图像信息系统管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请处理程序。符合条件的走失查阅申请，公安机关应查阅并告知结果。 -/
def article14 (eligibleMissingPersonRequest reviewedAndNotifiedApplicant : Bool) : Bool :=
  !eligibleMissingPersonRequest || reviewedAndNotifiedApplicant

theorem eligibleRequestRequiresReviewAndNotice : article14 true false = false := by
  simp [article14]

example : article14 true true = true := by decide
example : article14 false false = true := by decide
```

</details>

### [株洲市城市养犬管理条例](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D)

2020-12-08公布，自2021-05-01施行。

> 第七条 养犬人或者犬只管理人携犬出户后应当遵守下列规范：
> （一）用两米以下的犬绳牵领犬只。不得以犬只不咬人等为由放任犬只近距离接触他人。在楼道、电梯以及其他拥挤场合收紧犬绳贴身携犬或者怀抱犬只。

[第 7 条 · 第一项（含条首） · 查看 Lean 形式化](株洲市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 按毫米计量。仅形式化第一项的犬绳长度要求，“以下”含本数。
def meetsLeashLength (lengthMm : Nat) : Prop := lengthMm ≤ 2000

theorem leashOverLimit (lengthMm : Nat) (h : 2000 < lengthMm) :
    ¬ meetsLeashLength lengthMm := by
  exact Nat.not_le_of_gt h

example : meetsLeashLength 1999 := by
  unfold meetsLeashLength
  decide
example : meetsLeashLength 2000 := by
  unfold meetsLeashLength
  decide
example : ¬ meetsLeashLength 2001 := by
  exact leashOverLimit 2001 (by decide)
```

</details>

### [株洲市城市综合管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第三条　城市综合管理的范围包括：市容环境卫生管理，园林绿化建设维护管理，市政公用设施运行管理，市、县（市）人民政府依法确定的其他事项管理，以及综合执法。

[第 3 条 · 城市综合管理事项范围 · 查看 Lean 形式化](株洲市城市综合管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市综合管理事项范围。市容环境卫生、园林绿化建设维护、市政公用设施运行及综合执法属于该范围。其他事项须由市或县（市）人民政府依法确定。 -/
inductive DesignatingAuthority where
  | municipalGovernment
  | countyOrCountyLevelCityGovernment
  | other
  deriving DecidableEq

inductive ManagementMatter where
  | cityAppearanceAndEnvironmentalSanitation
  | landscapingConstructionAndMaintenance
  | municipalPublicFacilityOperation
  | integratedLawEnforcement
  | other (authority : DesignatingAuthority) (lawfullyDesignated : Bool)

def withinManagementScope : ManagementMatter → Bool
  | .cityAppearanceAndEnvironmentalSanitation
  | .landscapingConstructionAndMaintenance
  | .municipalPublicFacilityOperation
  | .integratedLawEnforcement => true
  | .other .municipalGovernment lawful
  | .other .countyOrCountyLevelCityGovernment lawful => lawful
  | .other .other _ => false

theorem otherMatterIncludedExactlyWhenLawfullyDesignated
    (authority : DesignatingAuthority) (lawful : Bool) :
    withinManagementScope (.other authority lawful) = true ↔
      (authority = .municipalGovernment ∨ authority = .countyOrCountyLevelCityGovernment) ∧
        lawful = true := by
  cases authority <;> cases lawful <;> decide

example : withinManagementScope (.other .countyOrCountyLevelCityGovernment true) = true := rfl
example : withinManagementScope (.other .municipalGovernment false) = false := rfl
example : withinManagementScope (.other .other true) = false := rfl
```

</details>

> 第三十一条　市、县（市）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
> 燃放烟花爆竹后应当及时清理燃放废弃物。

[第 31 条 · 第二款燃放废弃物清理义务 · 查看 Lean 形式化](株洲市城市综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款燃放废弃物清理义务。有燃放行为时应及时清理燃放废弃物。 -/
def dischargeWasteRule (discharged timelyCleanup : Bool) : Bool :=
  !discharged || timelyCleanup

theorem dischargeWithoutTimelyCleanup :
    dischargeWasteRule true false = false := rfl

example : dischargeWasteRule true true = true := rfl
example : dischargeWasteRule false false = true := rfl
```

</details>

### [株洲市工业遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第七条　市文物行政主管部门成立株洲市工业遗产保护专家委员会。专家委员会由文化、文物、工业、环保、历史、科技、规划、建筑、旅游和法律等方面的专业人士组成，为工业遗产调查、认定、调整、撤销、规划、保护和利用等工作提供咨询，对工业遗产进行评审。

[第 7 条 · 工业遗产保护专家委员会的成立主体与职责 · 查看 Lean 形式化](株洲市工业遗产保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护专家委员会的成立主体与职责。由市文物行政主管部门成立专家委员会。委员会提供工业遗产调查、认定、调整、撤销、规划、保护与利用等方面的咨询，并评审工业遗产。节选建模列举的咨询领域和评审职责。 -/
inductive ArticleActor where
  | municipalCulturalRelicsAuthority
  | expertCommittee
  | other

inductive ConsultationArea where
  | survey
  | designation
  | adjustment
  | revocation
  | planning
  | protection
  | use

inductive CommitteeFunction where
  | establishCommittee
  | consult (area : ConsultationArea)
  | reviewIndustrialHeritage

def assignedFunction : ArticleActor → CommitteeFunction → Bool
  | .municipalCulturalRelicsAuthority, .establishCommittee => true
  | .expertCommittee, .consult _ => true
  | .expertCommittee, .reviewIndustrialHeritage => true
  | _, _ => false

theorem formationAndReviewAreAssigned :
    assignedFunction .municipalCulturalRelicsAuthority .establishCommittee = true ∧
      assignedFunction .expertCommittee .reviewIndustrialHeritage = true :=
  ⟨rfl, rfl⟩

example : assignedFunction .expertCommittee (.consult .protection) = true := rfl
example : assignedFunction .other .establishCommittee = false := rfl
example : assignedFunction .municipalCulturalRelicsAuthority .reviewIndustrialHeritage = false := rfl
```

</details>

> 第十一条　单位或者个人有下列事迹之一的，由市、县（市、区）人民政府给予表彰或者奖励：
> （一）在工业遗产保护科学研究方面有重要发明创造或者其他重要贡献的；
> （二）在工业遗产面临破坏危险时，抢救保护工业遗产有重要贡献的；
> （三）将重要工业遗产捐献给国家或者为工业遗产保护事业作出捐赠的；
> （四）长期从事工业遗产保护工作，成绩显著的；
> （五）应当给予表彰或者奖励的其他事迹。

[第 11 条 · 工业遗产保护表彰奖励 · 查看 Lean 形式化](株洲市工业遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护表彰奖励。单位或者个人具备任一列举事迹或其他应奖励事迹，由市、县（市、区）人民政府表彰或者奖励。 -/
def qualifiesForHeritageRecognition
    (importantResearch importantRescue qualifyingDonation distinguishedLongService otherQualifyingDeed : Bool) : Bool :=
  importantResearch || importantRescue || qualifyingDonation || distinguishedLongService || otherQualifyingDeed

theorem donationSufficesForRecognition :
    qualifiesForHeritageRecognition false false true false false = true := rfl

example : qualifiesForHeritageRecognition false true false false false = true := rfl
example : qualifiesForHeritageRecognition false false false false false = false := rfl
```

</details>

> 第二十条　工业遗产保护责任人负责工业遗产的修缮整治、安全防卫、建立台账等维护管理工作。
> 工业遗产保护责任人应当根据工业遗产保护专项规划，制定工业遗产保护方案，明确工业遗产的保护形式、修缮维护、保护管理等具体要求，报市、县（市、区）人民政府文物行政主管部门备案。
> 工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告文物行政主管部门。

[第 20 条 · 保护方案与权属变更报告 · 查看 Lean 形式化](株洲市工业遗产保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护方案与权属变更报告。保护责任人须根据专项规划制定保护方案，明确保护形式、修缮维护、保护管理要求并向主管部门备案。权属变更时，所有权人另须书面报告变更。 -/
def meetsHeritagePlanAndReportRequirements
    (planBasedOnSpecialPlan protectionForm maintenance management filed ownershipChanged writtenReport : Bool) : Bool :=
  planBasedOnSpecialPlan && protectionForm && maintenance && management && filed &&
    (!ownershipChanged || writtenReport)

theorem ownershipChangeRequiresWrittenReport :
    meetsHeritagePlanAndReportRequirements true true true true true true false = false := rfl

example : meetsHeritagePlanAndReportRequirements true true true true true false false = true := rfl
example : meetsHeritagePlanAndReportRequirements true true true true false true true = false := rfl
```

</details>

### [株洲市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f)

索引公布日 2024-10-25，施行日 2025-01-01。

> 第二条　文明行为促进工作坚持党委领导、政府推动、社会协同、公众参与，遵循法治与德治相结合、倡导与治理相结合、激励与惩戒相结合的原则。

[第 2 条 · 文明行为促进工作的参与原则 · 查看 Lean 形式化](株洲市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的参与原则。用两组条件核对党委领导、政府推动、社会协同和公众参与。 -/
def article2 (partyLeadershipAndGovernmentSupport socialCoordinationAndPublicParticipation : Bool) : Bool :=
  partyLeadershipAndGovernmentSupport && socialCoordinationAndPublicParticipation

theorem participationPrinciplesRequireSocietyAndPublic : article2 true false = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 false true = false := by decide
```

</details>

### [株洲市烟花爆竹安全生产与产业引导条例](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b)

索引公布日 2021-08-18，施行日 2021-11-01。

> 第一条　为了加强烟花爆竹安全生产，引导烟花爆竹产业持续健康发展，根据《中华人民共和国安全生产法》《烟花爆竹安全管理条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。核对安全生产和产业持续健康发展两项目的。 -/
def article1 (statesSafetyPurpose statesIndustryPurpose : Bool) : Bool :=
  statesSafetyPurpose && statesIndustryPurpose

theorem bothLegislativePurposes : article1 true false = false := by
  simp [article1]

example : article1 true true = true := by decide
example : article1 false true = false := by decide
```

</details>

> 第二条　本市烟花爆竹生产企业的安全生产、监督管理以及产业引导工作，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。主体限于本市生产企业，事项限于生产、监督管理或产业引导相关工作。 -/
def article2 (localProducer coveredSubject : Bool) : Bool :=
  localProducer && coveredSubject

theorem unrelatedWorkOutsideScope : article2 true false = false := by
  simp [article2]

example : article2 true true = true := by decide
example : article2 false true = false := by decide
```

</details>

> 第十条　烟花爆竹生产企业应当依法建立安全风险分级管控和事故隐患排查治理双重预防机制，采取技术、管理等措施排查风险、整改隐患，并每月向应急管理部门报告下列排查整改情况：
> （一）工（库）房使用是否符合设计用途要求；
> （二）生产产品是否超药量、超范围或者超级别；
> （三）原料是否使用违禁药种；
> （四）待修机械设备内是否残存药物；
> （五）机械设备是否符合相关安全要求；
> （六）防雷、防火、防爆、防静电等安全设施、生产设备、电气设备和消防器材是否符合国家标准和规范；
> （七）安全通道是否畅通；
> （八）其他重大安全隐患。
> 烟花爆竹生产企业发现重大安全隐患应当立即停产整改，及时向应急管理部门报告，整改合格后，方可恢复生产。

[第 10 条 · 按月报送 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按月报送。企业负有按月向应急管理部门报告排查整改情况的义务。 -/
def article10 (subjectToReporting filedMonthlyReport : Bool) : Bool :=
  !subjectToReporting || filedMonthlyReport

theorem monthlyReportRequired : article10 true false = false := by
  simp [article10]

example : article10 true true = true := by decide
example : article10 false false = true := by decide
```

</details>

> 第十一条　烟花爆竹生产企业转产、停产或者解散的，应当采取科学有效的措施及时、安全处置库存的烟花爆竹、黑火药、烟火药、引火线以及易制爆原料，清理生产场所和机械设备。
> 烟花爆竹生产企业恢复生产前，应当制定复产方案，全面组织员工教育培训，完成工（库）房清理和危险性废物的处理，做好机械设备调试以及防静电、防雷、防爆、防火等安全设施性能检测查验等准备工作。

[第 11 条 · 复产方案 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 复产方案。恢复生产前应制定复产方案。 -/
def article11 (resumesProduction preparedPlanBeforeRestart : Bool) : Bool :=
  !resumesProduction || preparedPlanBeforeRestart

theorem restartRequiresPriorPlan : article11 true false = false := by
  simp [article11]

example : article11 true true = true := by decide
example : article11 false false = true := by decide
```

</details>

> 第十二条　遇有高温、低温、雷电、暴雨、大风等灾害性天气，烟花爆竹生产企业应当按照国家有关规定停止生产。
> 除法定情形并由市、烟花爆竹产区的县级人民政府决定外，任何单位和个人不得采取要求区域内烟花爆竹生产企业普遍停产的措施。

[第 12 条 · 区域普遍停产决定 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域普遍停产决定。采取区域普遍停产措施的例外须同时具有法定情形和有权政府决定。 -/
def article12 (statutoryCircumstance competentGovernmentDecision : Bool) : Bool :=
  statutoryCircumstance && competentGovernmentDecision

theorem regionalSuspensionRequiresDecision : article12 true false = false := by
  simp [article12]

example : article12 true true = true := by decide
example : article12 false true = false := by decide
```

</details>

> 第十四条　市、烟花爆竹产区的县级人民政府应当加强烟花爆竹安全监管队伍建设，组织有关部门和乡镇人民政府、街道办事处、开发区管理机构、烟花爆竹产业管理服务机构，对本区域内烟花爆竹安全生产情况进行巡查和检查，发现存在违法生产情形或者有安全生产隐患的，应当及时处理。

[第 14 条 · 巡查发现违法生产的处理 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 巡查发现违法生产的处理。巡查发现违法生产情形应及时处理。 -/
def article14 (foundUnlawfulProduction handledPromptly : Bool) : Bool :=
  !foundUnlawfulProduction || handledPromptly

theorem discoveredViolationRequiresTimelyHandling : article14 true false = false := by
  simp [article14]

example : article14 true true = true := by decide
example : article14 false false = true := by decide
```

</details>

> 第十五条　市、烟花爆竹产区的县级人民政府应当将烟花爆竹安全生产与产业发展纳入国民经济和社会发展规划，组织工业和信息化、应急管理、发展改革等部门编制烟花爆竹产业发展规划，向社会公布后实施。
> 市、烟花爆竹产区的县级人民政府应当按照烟花爆竹产业发展规划，调整结构，优化布局，引导烟花爆竹产业实现安全环保、传承创新和融合发展。

[第 15 条 · 规划公告程序 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划公告程序。产业发展规划应向社会公布后实施。 -/
def article15 (implemented publishedFirst : Bool) : Bool :=
  !implemented || publishedFirst

theorem implementationRequiresPriorPublication : article15 true false = false := by
  simp [article15]

example : article15 true true = true := by decide
example : article15 false false = true := by decide
```

</details>

> 第十六条　市、烟花爆竹产区的县级人民政府应当组织有关部门和机构为烟花爆竹产业和生产经营企业提供下列支持和服务：
> （一）采取多种方式了解、解决烟花爆竹企业在生产经营中遇到的困难、矛盾和问题；
> （二）优化烟花爆竹企业办证、换证审批流程，推行并联审批、多图联审和联合竣工验收等方式，简化审批手续，提高审批效能；
> （三）确保烟花爆竹企业平等享受财政资金安排、金融贷款、土地供应、标准制定、项目申报、业务承接、职称评定和人力资源等方面的政策；
> （四）建立与海关的出口协调机制，为出口烟花爆竹海关监管提供查验和检验平台，加强出口烟花爆竹物流通道建设；
> （五）帮助烟花爆竹运输企业、仓储企业、外贸企业和检验检测机构发展，促进公平竞争；
> （六）安排专项资金用于鼓励烟花爆竹产业的技术创新，改进产品生产工艺，研发新产品；
> （七）对在烟花爆竹安全生产与产业发展方面成绩突出的企业予以奖励或者补贴。

[第 16 条 · 审批流程服务 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审批流程服务。市及产区县级政府应组织有关部门和机构提供办证及换证审批流程优化服务。 -/
def article16 (responsibleGovernment organizedPermitProcessSupport : Bool) : Bool :=
  !responsibleGovernment || organizedPermitProcessSupport

theorem approvalProcessSupportRequired : article16 true false = false := by
  simp [article16]

example : article16 true true = true := by decide
example : article16 false false = true := by decide
```

</details>

> 第十七条　鼓励企业通过市场调节组建烟花爆竹产业集团，改善安全生产基础条件，促进产业整合发展。
> 市、烟花爆竹产区的县级人民政府按照规定对烟花爆竹生产企业自愿有序退出、整合兼并给予政策支持。

[第 17 条 · 退出政策支持 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出政策支持。对适用政策规定的企业自愿有序退出，应给予政策支持。 -/
def article17 (eligibleOrderlyExit providedPolicySupport : Bool) : Bool :=
  !eligibleOrderlyExit || providedPolicySupport

theorem eligibleVoluntaryExitRequiresSupport : article17 true false = false := by
  simp [article17]

example : article17 true true = true := by decide
example : article17 false false = true := by decide
```

</details>

> 第十八条　鼓励烟花爆竹生产企业生产安全环保系数高、适合城市、景区燃放的产品。

[第 18 条 · 鼓励条款列举的使用场所 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励条款列举的使用场所。以城市和景区作为条文列举的场所，判断地点是否属于该列举。 -/
def article18 (city scenicArea : Bool) : Bool :=
  city || scenicArea

theorem neitherVenueOutsideListedScope : article18 false false = false := by
  simp [article18]

example : article18 true false = true := by decide
example : article18 false true = true := by decide
example : article18 false false = false := by decide
```

</details>

> 第二十条　鼓励烟花爆竹生产企业传承与发扬传统文化，培养烟花爆竹工艺美术大师。加强"醴陵烟花爆竹制作技艺""花炮祖师李畋祭奠"等非物质文化遗产项目的保护传承力度，不断提升保护级别，培育各级代表性传承人。推动烟花爆竹制作技艺和烟花爆竹燃放习俗列入联合国非物质文化遗产。
> 鼓励烟花爆竹产业与文化、旅游等其他产业融合发展。

[第 20 条 · 文旅融合鼓励 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文旅融合鼓励。识别文化或旅游行业参与的产业融合事项。 -/
def article20 (cultureOrTourismInvolved industryIntegration : Bool) : Bool :=
  cultureOrTourismInvolved && industryIntegration

theorem culturalParticipationAloneInsufficient : article20 true false = false := by
  simp [article20]

example : article20 true true = true := by decide
example : article20 false true = false := by decide
```

</details>

> 第二十一条　市、烟花爆竹产区的县级人民政府应当注重对烟花爆竹地理标志产品的创建、保护和宣传，组织建设烟花爆竹文化博物馆，推动举办文化节和焰火燃放展示活动，提升地理标志产品在国内和国际的认知度。

[第 21 条 · 文化博物馆 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文化博物馆。市及产区县级政府应组织建设产业文化博物馆。 -/
def article21 (responsibleGovernment organizedMuseumDevelopment : Bool) : Bool :=
  !responsibleGovernment || organizedMuseumDevelopment

theorem museumOrganizationRequired : article21 true false = false := by
  simp [article21]

example : article21 true true = true := by decide
example : article21 false false = true := by decide
```

</details>

> 第二十二条　市、烟花爆竹产区的县级人民政府采取有效措施，引进、培养烟花爆竹人才：
> （一）支持高等院校和职业院校设置烟花爆竹相关专业，与烟花爆竹行业协会、生产企业合作，培养烟花爆竹科研、生产专业人才和工艺美术系列、注册安全工程师等高级技术职称人才；
> （二）建立科技专家服务生产经营单位协作平台，实现烟花爆竹科研成果转化精准服务；
> （三）制定人才引进优惠政策，吸引优秀人才来本市烟花爆竹行业就业、创业。

[第 22 条 · 人才引进政策 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L201)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才引进政策。市及产区县级政府应制定人才引进优惠政策。 -/
def article22 (responsibleGovernment adoptedTalentIncentives : Bool) : Bool :=
  !responsibleGovernment || adoptedTalentIncentives

theorem talentPolicyRequired : article22 true false = false := by
  simp [article22]

example : article22 true true = true := by decide
example : article22 false false = true := by decide
```

</details>

> 第二十三条　支持烟花爆竹生产企业、行业协会、科研机构发挥烟花爆竹主产区优势，开展烟花爆竹安全、质量、生产、经营、运输相关标准研究，积极参与国际、国家标准的制定。
> 探索制定涉药机械产品安全质量、主要原料、模压工艺烟花环保控制标准、安全环保烟花等地方标准或者团体标准，促进行业标准化水平的提高。
> 推动烟花爆竹国际标准化合作与交流，推进国内标准与国外标准的转化运用。

[第 23 条 · 标准制定参与支持 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L218)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准制定参与支持。识别符合本条列举主体且参与国际或国家标准制定的活动。 -/
def article23 (listedParticipant participatesInInternationalOrNationalStandard : Bool) : Bool :=
  listedParticipant && participatesInInternationalOrNationalStandard

theorem standardParticipationRequiresCoveredActivity : article23 true false = false := by
  simp [article23]

example : article23 true true = true := by decide
example : article23 false true = false := by decide
```

</details>

> 第二十四条　负有烟花爆竹安全生产与产业引导职责部门的工作人员，在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。

[第 24 条 · 工作人员违法履职处理 · 查看 Lean 形式化](株洲市烟花爆竹安全生产与产业引导条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员违法履职处理。负有相应职责的部门工作人员实施本条所列行为时，应依法处理。 -/
def article24 (coveredStaffMisconduct handledAccordingToLaw : Bool) : Bool :=
  !coveredStaffMisconduct || handledAccordingToLaw

theorem staffMisconductRequiresLawfulHandling : article24 true false = false := by
  simp [article24]

example : article24 true true = true := by decide
example : article24 false false = true := by decide
```

</details>

### [株洲市电力设施保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e)

索引公布日 2026-02-03，施行日 2026-03-01。

> 第五条　电力用户应当对其电力设施开展经常性的检查和维护，及时排除安全隐患，不得危及公用电力设施安全。
> 专用变压器用户应当建立健全安全用电管理制度和操作规程，规范设置受电装置标识和安全警示标识，落实安全用电责任制。
> 鼓励专用变压器用户安装具备自动化功能的断路器等智能装备，实现自动隔离故障，防止故障影响电网安全运行。

[第 5 条 · 电力用户检查维护 · 查看 Lean 形式化](株洲市电力设施保护若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电力用户检查维护。电力用户应经常检查和维护自有电力设施。 -/
def article5 (electricityUser regularInspectionAndMaintenance : Bool) : Bool :=
  !electricityUser || regularInspectionAndMaintenance

theorem electricityUsersMustInspectAndMaintain : article5 true false = false := by
  simp [article5]

example : article5 true true = true := by decide
example : article5 false false = true := by decide
```

</details>

> 第七条　鼓励供电企业联合乡（镇）人民政府、街道办事处、园区管理机构建立健全乡村、社区、园区的电力设施网格化协同保护模式，深化供电服务网格与乡村、社区、园区基层治理网格融合，促进电力服务融入基层治理，实现电网与“村网”、“社网”、“园网”共建共治共享。

[第 7 条 · 协同保护鼓励 · 查看 Lean 形式化](株洲市电力设施保护若干规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协同保护鼓励。供电企业与所列基层机关或者园区机构共同推进网格化协同保护，属于该项鼓励事项。 -/
def article7 (eligibleJointParticipants developsGridCoordination : Bool) : Bool :=
  eligibleJointParticipants && developsGridCoordination

theorem eligiblePartnershipRequiresGridCoordination : article7 true false = false := by
  simp [article7]

example : article7 true true = true := by decide
example : article7 false true = false := by decide
```

</details>

> 第十九条　本规定自2026年3月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [株洲市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第二十条　市、县（市、区）农业农村、生态环境等主管部门应当指导畜禽养殖场、养殖小区、养殖户采用下列方式降低畜禽养殖废弃物总量和污染程度，对畜禽养殖废弃物进行综合利用和无害化处理：
> （一）通过科学选址，采取场所密闭、生物吸附、过滤、喷洒除臭剂等措施，降低畜禽养殖噪声、恶臭气体对周边居民生活的影响；
> （二）用微生物制剂喂养畜禽，降低畜禽养殖废弃物有害程度；
> （三）制作有机肥、农家肥、动物蛋白饲料，对畜禽养殖废弃物进行肥料化、基质化、垫料化、饲料化利用以及其他资源化利用；
> （四）制取沼气、生物天然气，对畜禽养殖废弃物进行能源化利用；
> （五）采取生物降解工艺，将畜禽养殖废弃物分解挥发；
> （六）采取工业化处理工艺处理畜禽养殖废水，结合种植高吸附性的植物，实行生态净化法，达标排放；
> （七）符合畜禽养殖污染防治技术规范要求的其他方式。

[第 20 条 · 主管部门指导及其他方式的规范条件 · 查看 Lean 形式化](株洲市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门指导及其他方式的规范条件。市、县（市、区）层级主管部门指导养殖场、养殖小区和养殖户。第七项的其他方式须符合畜禽养殖污染防治技术规范。 -/
inductive GuidanceLevel where
  | city | countyLevel | township

inductive GuidanceRecipient where
  | farm | community | household | unrelated

def article20GuidanceDuty (level : GuidanceLevel) (recipient : GuidanceRecipient) : Bool :=
  match level, recipient with
  | .township, _ => false
  | _, .unrelated => false
  | _, _ => true

def article20OtherMethodWithinGuidance (level : GuidanceLevel)
    (recipient : GuidanceRecipient) (meetsStandards : Bool) : Bool :=
  article20GuidanceDuty level recipient && meetsStandards

theorem countyGuidanceRequiresTechnicalCompliance (complies : Bool) :
    article20OtherMethodWithinGuidance .countyLevel .household complies = complies := by
  cases complies <;> decide

example : article20OtherMethodWithinGuidance .city .community true = true := by decide
example : article20OtherMethodWithinGuidance .countyLevel .farm false = false := by decide
example : article20OtherMethodWithinGuidance .township .household true = false := by decide
```

</details>

> 第二十八条　其他种类的畜禽养殖规模，按照湖南省人民政府的规定折算为猪的养殖量确定。

[第 28 条 · 其他种类畜禽养殖规模的认定 · 查看 Lean 形式化](株洲市畜禽养殖污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他种类畜禽养殖规模的认定。规模应取按湖南省人民政府规定折算的猪养殖量。 -/
inductive ConversionBasis where
  | hunanProvincialGovernment | other

def article28PigEquivalent (basis : ConversionBasis) (pigEquivalent : Nat) : Option Nat :=
  match basis with
  | .hunanProvincialGovernment => some pigEquivalent
  | .other => none

theorem otherConversionCannotDetermineScale (amount : Nat) :
    article28PigEquivalent .other amount = none := rfl

example : article28PigEquivalent .hunanProvincialGovernment 48 = some 48 := by decide
example : article28PigEquivalent .other 48 = none := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [株洲市人民代表大会及其常务委员会立法条例](原文/株洲市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 派员职责核对](条文补录2801.lean#L13) · [第 13 条 · 会议议程入口核对](条文补录5101.lean#L12) · [14](株洲市人民代表大会及其常务委员会立法条例.lean#L11) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 21 条 · 条件许可行为](条文补录901.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 主体许可行为](条文补录901.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 30 条 · 过半数](条文补录101.lean#L39) · [第 31 条 · 主体许可行为](条文补录901.lean#L38) · [第 32 条 · 决定审批主体](条文补录2201.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L16) · [35](株洲市人民代表大会及其常务委员会立法条例.lean#L26) · [36](株洲市人民代表大会及其常务委员会立法条例.lean#L41) · [第 37 条 · 日数余量](条文补录001.lean#L14) · [第 38 条 · 日数余量](条文补录001.lean#L28) · [第 39 条 · 日数余量](条文补录001.lean#L43) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L20) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 44 条 · 主体许可行为](条文补录901.lean#L51) · [第 45 条 · 条件许可行为](条文补录901.lean#L64) · [46](株洲市人民代表大会及其常务委员会立法条例.lean#L61) · [第 47 条 · 公告发布主体](条文补录2201.lean#L25) · [第 48 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) |
| [株洲市公共安全视频图像信息系统管理条例](原文/株洲市公共安全视频图像信息系统管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 办理程度核对](条文补录2501.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L27) · [7](株洲市公共安全视频图像信息系统管理条例.lean#L11) · [8](株洲市公共安全视频图像信息系统管理条例.lean#L26) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [10](株洲市公共安全视频图像信息系统管理条例.lean#L45) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 12 条 · 数量下限](条文补录101.lean#L55) · [第 13 条 · 义务](行为规范001.lean#L31) · [14](株洲市公共安全视频图像信息系统管理条例.lean#L60) · [第 15 条 · 禁止行为](条文补录001.lean#L58) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 17 条 · 罚款区间](数值规则.lean#L24) · [第 18 条 · 法律法规转致](条文补录1001.lean#L13) · [第 19 条 · 何时开始施行](条文补录001.lean#L79) |
| [株洲市城市养犬管理条例](原文/株洲市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 另有规定分支的适用入口](条文补录30501.lean#L8) · [第 3 条 · 并列两项任务](条文补录1101.lean#L26) · [第 4 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 条件许可行为](条文补录901.lean#L77) · [7](株洲市城市养犬管理条例.lean#L11) · [第 8 条 · 立即办理](条文补录1201.lean#L13) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 10 条 · 明示费用与负担人](条文补录36501.lean#L8) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 主体许可行为](条文补录901.lean#L90) · [第 18 条 · 列举情形之一](条文补录301.lean#L30) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 21 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 27 条 · 何时开始施行](条文补录14201.lean#L28) |
| [株洲市城市综合管理条例](原文/株洲市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 公示公开要求](条文补录2401.lean#L24) · [3](株洲市城市综合管理条例.lean#L36) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L93) · [第 8 条 · 义务](行为规范001.lean#L53) · [第 9 条 · 分项义务](条文补录301.lean#L49) · [第 10 条 · 分项义务](条文补录301.lean#L69) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 任一情形](条文补录001.lean#L147) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 17 条 · 比例下限](条文补录101.lean#L73) · [第 18 条 · 禁止行为](条文补录001.lean#L165) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 禁止](行为规范001.lean#L57) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 主体许可行为](条文补录901.lean#L103) · [第 24 条 · 分项禁止](条文补录301.lean#L87) · [第 25 条 · 两项禁止](条文补录601.lean#L27) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 27 条 · 分句条件禁止](条文补录601.lean#L40) · [第 28 条 · 分项义务](条文补录301.lean#L106) · [第 29 条 · 义务](行为规范001.lean#L61) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [31](株洲市城市综合管理条例.lean#L11) · [第 32 条 · 条件禁止](条文补录401.lean#L119) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 36 条 · 清单义务适用](条文补录2001.lean#L41) · [第 37 条 · 普遍禁止](条文补录701.lean#L14) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 40 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 41 条 · 制定文件](条文补录1601.lean#L12) · [第 42 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 43 条 · 主体许可行为](条文补录901.lean#L116) · [第 44 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 45 条 · 义务](行为规范001.lean#L65) · [第 46 条 · 清单许可适用](条文补录2001.lean#L55) · [第 47 条 · 义务](行为规范001.lean#L69) · [第 48 条 · 适用语境与履行义务](条文补录14404.lean#L11) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 50 条 · 任一情形](条文补录001.lean#L182) · [第 51 条 · 罚款区间](条文补录001.lean#L199) · [第 52 条 · 罚款区间](条文补录001.lean#L212) · [第 53 条 · 罚款区间](条文补录001.lean#L225) · [第 54 条 · 罚款区间](条文补录001.lean#L238) · [第 55 条 · 罚款区间](条文补录001.lean#L251) · [第 56 条 · 罚款区间](条文补录001.lean#L266) · [第 57 条 · 罚款区间](条文补录001.lean#L280) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 59 条 · 罚款区间](条文补录001.lean#L294) · [第 60 条 · 罚款区间](条文补录001.lean#L307) · [第 61 条 · 罚款区间](条文补录001.lean#L320) · [第 62 条 · 罚款区间](条文补录001.lean#L333) · [第 63 条 · 罚款区间](条文补录001.lean#L347) · [第 64 条 · 罚款区间](条文补录001.lean#L360) · [第 65 条 · 罚款区间](条文补录001.lean#L373) · [第 66 条 · 罚款区间](条文补录001.lean#L388) · [第 67 条 · 罚款区间](条文补录001.lean#L401) · [第 68 条 · 罚款区间](条文补录001.lean#L414) · [第 69 条 · 罚款区间](条文补录001.lean#L427) · [第 70 条 · 罚款区间](条文补录001.lean#L440) · [第 71 条 · 罚款区间](条文补录001.lean#L454) · [第 72 条 · 罚款区间](数值规则.lean#L51) · [第 73 条 · 罚款上限](条文补录101.lean#L92) · [第 74 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 75 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 76 条 · 何时开始施行](条文补录14402.lean#L14) |
| [株洲市工业遗产保护条例](原文/株洲市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 主体许可行为](条文补录901.lean#L129) · [7](株洲市工业遗产保护条例.lean#L59) · [第 8 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [11](株洲市工业遗产保护条例.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L52) · [第 13 条 · 日数余量](条文补录001.lean#L480) · [第 14 条 · 按项核对择一事由](条文补录9301.lean#L12) · [第 15 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 会同办理](条文补录1201.lean#L65) · [第 18 条 · 日数余量](条文补录001.lean#L494) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [20](株洲市工业遗产保护条例.lean#L31) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L54) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 禁止行为](条文补录001.lean#L508) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 指导职责核对](条文补录2801.lean#L91) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 规划方案核对](条文补录1401.lean#L65) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 35 条 · 罚款区间](条文补录001.lean#L528) · [第 36 条 · 罚款区间](条文补录001.lean#L541) · [第 37 条 · 罚款区间](数值规则.lean#L64) · [第 38 条 · 何时开始施行](条文补录14402.lean#L28) |
| [株洲市文明行为促进条例](原文/株洲市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f) | 15 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [2](株洲市文明行为促进条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L111) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 会同办理](条文补录1201.lean#L78) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 并列公开核对](条文补录2301.lean#L12) · [第 14 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 15 条 · 何时开始施行](条文补录001.lean#L556) |
| [株洲市烟花爆竹安全生产与产业引导条例](原文/株洲市烟花爆竹安全生产与产业引导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b) | 27 | [1](株洲市烟花爆竹安全生产与产业引导条例.lean#L11) · [2](株洲市烟花爆竹安全生产与产业引导条例.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L118) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 义务](行为规范001.lean#L122) · [第 6 条 · 义务](行为规范001.lean#L126) · [第 7 条 · 禁止行为](条文补录001.lean#L582) · [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L134) · [10](株洲市烟花爆竹安全生产与产业引导条例.lean#L39) · [11](株洲市烟花爆竹安全生产与产业引导条例.lean#L62) · [12](株洲市烟花爆竹安全生产与产业引导条例.lean#L77) · [第 13 条 · 义务](行为规范001.lean#L138) · [14](株洲市烟花爆竹安全生产与产业引导条例.lean#L92) · [15](株洲市烟花爆竹安全生产与产业引导条例.lean#L106) · [16](株洲市烟花爆竹安全生产与产业引导条例.lean#L121) · [17](株洲市烟花爆竹安全生产与产业引导条例.lean#L142) · [18](株洲市烟花爆竹安全生产与产业引导条例.lean#L157) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [20](株洲市烟花爆竹安全生产与产业引导条例.lean#L172) · [21](株洲市烟花爆竹安全生产与产业引导条例.lean#L187) · [22](株洲市烟花爆竹安全生产与产业引导条例.lean#L201) · [23](株洲市烟花爆竹安全生产与产业引导条例.lean#L218) · [24](株洲市烟花爆竹安全生产与产业引导条例.lean#L234) · [第 25 条 · 罚款区间](数值规则.lean#L77) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L601) |
| [株洲市电力设施保护若干规定](原文/株洲市电力设施保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 清单义务适用](条文补录2001.lean#L83) · [5](株洲市电力设施保护若干规定.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L145) · [7](株洲市电力设施保护若干规定.lean#L27) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 工作日数余量](条文补录001.lean#L614) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 工作日数余量](条文补录001.lean#L630) · [第 17 条 · 并列三项任务](条文补录1101.lean#L52) · [第 18 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [19](施行日期.lean#L1) |
| [株洲市畜禽养殖污染防治条例](原文/株洲市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 并列四项任务](条文补录1101.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L152) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 条件许可行为](条文补录901.lean#L142) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 条件禁止](条文补录401.lean#L197) · [第 14 条 · 数量下限](条文补录101.lean#L103) · [第 15 条 · 并列义务](条文补录401.lean#L210) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 及时办理](条文补录1201.lean#L104) · [第 19 条 · 规定要求核对](条文补录1401.lean#L78) · [20](株洲市畜禽养殖污染防治条例.lean#L11) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 罚款区间](数值规则.lean#L90) · [第 25 条 · 罚款上限](条文补录101.lean#L115) · [第 26 条 · 罚款上限](条文补录101.lean#L126) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L26) · [28](株洲市畜禽养殖污染防治条例.lean#L47) · [第 29 条 · 何时开始施行](条文补录14201.lean#L42) |
| [株洲市农村村庄规划建设管理条例](原文/株洲市农村村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 清单职责适用](条文补录2001.lean#L13) · [第 5 条 · 协助职责核对](条文补录2801.lean#L39) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 日数余量](条文补录001.lean#L92) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 任一情形](条文补录001.lean#L107) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 鼓励事项](条文补录1501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L42) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 禁止行为](条文补录001.lean#L126) · [第 22 条 · 罚款区间](数值规则.lean#L37) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [株洲市大气污染协同防治条例](原文/株洲市大气污染协同防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 征求职责核对](条文补录2801.lean#L52) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L80) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 义务](行为规范001.lean#L104) · [第 18 条 · 限期指令核对](条文补录2601.lean#L40) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 20 条 · 何时开始施行](条文补录001.lean#L467) |
| [株洲市海绵城市建设管理条例](原文/株洲市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 阶段义务](条文补录501.lean#L67) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 组织活动](条文补录1701.lean#L25) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 分句条件禁止](条文补录601.lean#L53) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 责任转致核对](条文补录3301.lean#L12) · [第 18 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 19 条 · 何时开始施行](条文补录001.lean#L569) |
| [株洲市萍水河—渌水流域协同保护条例](原文/株洲市萍水河—渌水流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 书面方式](条文补录1201.lean#L117) · [第 6 条 · 征求职责核对](条文补录2801.lean#L117) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L142) · [第 10 条 · 及时办理](条文补录1201.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L159) · [第 12 条 · 义务](行为规范001.lean#L163) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 义务](行为规范001.lean#L167) · [第 15 条 · 数量下限](条文补录101.lean#L153) · [第 16 条 · 何时开始施行](条文补录001.lean#L650) |

# 忻州市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 30 件**　共归档 30 件，其中 6 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 847 / 847 个可计条号，其中 823 条涉及具体规则，另有 24 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [忻州市乡村人居环境治理促进条例](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9)

索引公布日 2021-08-09，施行日 2021-10-01。

> 第十二条　村民委员会应当召集村民会议，将下列事项纳入村规民约：
> （一）村民自觉清理并保持自家庭院、门前屋后及周边街巷环境卫生的行为规范；
> （二）生活垃圾、农业废弃物的处理和综合利用的行为规范；
> （三）维护公共环境卫生、保护古树名木的行为规范；
> （四）爱护乡村人居环境治理基础设施的行为规范；
> （五）其他与农村人居环境治理有关需要纳入的事项。

[第 12 条 · 村民会议及村规民约 · 查看 Lean 形式化](忻州市乡村人居环境治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民会议及村规民约。村民委员会应召集村民会议并将条文列举事项纳入村规民约，其他相关事项在确有纳入需要时也须纳入 -/
def villageCovenantCompliant
    (meeting householdSanitation wasteTreatment publicSanitationAndTrees
     infrastructure otherSubjectsRequired otherSubjectsIncluded : Bool) : Bool :=
  meeting && householdSanitation && wasteTreatment && publicSanitationAndTrees &&
    infrastructure && (!otherSubjectsRequired || otherSubjectsIncluded)

theorem requiredAdditionalSubjectOmitted :
    villageCovenantCompliant true true true true true true false = false := by decide

example : villageCovenantCompliant true true true true true false false = true := by decide
example : villageCovenantCompliant false true true true true true true = false := by decide
```

</details>

> 第十七条　户外广告、牌匾、标牌外观应当图案清晰、完整美观、安全牢固，其设置及语言文字的使用，应当符合有关法律法规的规定。

[第 17 条 · 户外广告牌匾标牌 · 查看 Lean 形式化](忻州市乡村人居环境治理促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告牌匾标牌。外观须满足图案清晰、完整美观和安全牢固，设置和语言文字使用分别须符合法律法规 -/
def signCompliant
    (clearDesign intactAndPresentable secure lawfulPlacement lawfulLanguage : Bool) : Bool :=
  clearDesign && intactAndPresentable && secure && lawfulPlacement && lawfulLanguage

theorem noncompliantLanguageFails :
    signCompliant true true true true false = false := by decide

example : signCompliant true true true true true = true := by decide
example : signCompliant true true true false true = false := by decide
```

</details>

### [忻州市五台山风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061)

索引公布日 2022-10-09，施行日 2022-10-09。

> 第七条　五台山风景名胜区规划分为总体规划、详细规划和专项保护规划。
> 编制五台山风景名胜区规划应当坚持突出五台山文化景观和自然生态环境特色，坚持保护优先的原则，并广泛征求有关部门、社会公众和专家的意见。

[第 7 条 · 风景名胜区规划的意见征求 · 查看 Lean 形式化](忻州市五台山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景名胜区规划的意见征求。编制规划需广泛征求有关部门、社会公众和专家三方的意见。 -/
def planningConsultation (departments publicConsulted experts : Bool) : Bool :=
  departments && publicConsulted && experts

theorem planningConsultation_withPublic (departments experts : Bool) :
    planningConsultation departments true experts = true ↔
      departments = true ∧ experts = true := by
  cases departments <;> cases experts <;> decide

example : planningConsultation true true true = true := by decide
example : planningConsultation true true false = false := by decide
example : planningConsultation true false true = false := by decide
```

</details>

> 第二十七条　风景名胜区的门票收入和风景名胜资源有偿使用费，实行收支两条线管理。
> 风景名胜区的门票收入和风景名胜资源有偿使用费应当专门用于风景名胜资源的保护和管理以及风景名胜区内所有权人、使用权人损失的补偿。

[第 27 条 · 门票收入和资源有偿使用费的收支管理及用途 · 查看 Lean 形式化](忻州市五台山风景名胜区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票收入和资源有偿使用费的收支管理及用途。两项收入均实行收支两条线，专用于资源保护、管理或景区内所有权人及使用权人的损失补偿。 -/
inductive ScenicRevenueUse where
  | protection
  | management
  | ownerLoss (withinScenicArea : Bool)
  | userLoss (withinScenicArea : Bool)
  | other

def scenicRevenueCheck (separateAccounts : Bool) (use : ScenicRevenueUse) : Bool :=
  separateAccounts && (match use with
  | .protection | .management => true
  | .ownerLoss inside | .userLoss inside => inside
  | .other => false)

theorem outsideCompensation_rejected (separateAccounts : Bool) :
    scenicRevenueCheck separateAccounts (.ownerLoss false) = false ∧
      scenicRevenueCheck separateAccounts (.userLoss false) = false := by
  cases separateAccounts <;> decide

example : scenicRevenueCheck true (.userLoss true) = true := by decide
example : scenicRevenueCheck true (.ownerLoss false) = false := by decide
example : scenicRevenueCheck false .protection = false := by decide
```

</details>

> 第三十五条　违反本条例规定，不遵守风景名胜区游览秩序和安全制度，或者擅自进入未开发开放区域进行游览活动，擅自进行探险、攀岩等影响景区资源安全和人身安全的活动，依法承担相应责任。

[第 35 条 · 游览违法行为的责任适用 · 查看 Lean 形式化](忻州市五台山风景名胜区条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 游览违法行为的责任适用。景区违反游览秩序安全制度，或擅入未开发开放区域游览，或擅自实施危及景区资源及人身安全的活动，应依法承担责任 -/
def scenicAreaVisitorLiability (withinScenicArea breachesVisitorRules unauthorizedTourOfUnopenedArea unauthorizedHazardousActivity : Bool) : Bool :=
  withinScenicArea && (breachesVisitorRules || unauthorizedTourOfUnopenedArea || unauthorizedHazardousActivity)

theorem scenicAreaVisitorLiabilityBoundary :
    scenicAreaVisitorLiability true true true true = true ∧ scenicAreaVisitorLiability false true true true = false := by decide

example : scenicAreaVisitorLiability true true true true = true := by decide
example : scenicAreaVisitorLiability false true true true = false := by decide
```

</details>

### [忻州市亚高山草甸保护条例](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4)

索引公布日 2024-01-29，施行日 2024-10-01。

> 第二十二条　草原行政主管部门工作人员及其他国家机关有关工作人员玩忽职守、滥用职权，不依法履行监督管理职责，或者发现违法行为不予查处，造成严重后果，构成犯罪的，依法追究刑事责任；尚不够刑事处罚的，依法给予处分。

[第 22 条 · 法律责任分流 · 查看 Lean 形式化](忻州市亚高山草甸保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法律责任分流。对本条所列工作人员及所列失职行为，在已造成严重后果的情形下，依是否构成犯罪区分依法追究刑事责任和依法给予处分 -/
inductive ResponsibilityRoute where
  | criminal
  | disciplinary
  deriving DecidableEq

def responsibilityRoute (coveredStaff listedMisconduct seriousEffect constitutesCrime : Bool) :
    Option ResponsibilityRoute :=
  if coveredStaff && listedMisconduct && seriousEffect then
    some (if constitutesCrime then .criminal else .disciplinary)
  else none

theorem routeDependsOnCriminalQualification :
    responsibilityRoute true true true true = some .criminal ∧
    responsibilityRoute true true true false = some .disciplinary := by decide

example : responsibilityRoute true false true true = none := by decide
example : responsibilityRoute true true false true = none := by decide
```

</details>

> 第二十四条　未经批准，擅自改变亚高山草甸保护、利用规划的，由市、县（市、区）人民政府责令限期改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。

[第 24 条 · 限期改正和处分 · 查看 Lean 形式化](忻州市亚高山草甸保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正和处分。未经批准擅自改变保护、利用规划的触发限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分 -/
def planChangeConsequences (changedPlan approved directlyResponsible : Bool) : Bool × Bool :=
  let correction := changedPlan && !approved
  (correction, correction && directlyResponsible)

theorem directResponsibilityControlsDiscipline :
    planChangeConsequences true false true = (true, true) ∧
    planChangeConsequences true false false = (true, false) := by decide

example : planChangeConsequences true true true = (false, false) := by decide
example : planChangeConsequences false false true = (false, false) := by decide
```

</details>

### [忻州市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8)

索引公布日 2024-01-29，施行日 2024-01-29。

> 第二十二条　提请常务委员会会议审议的议案，应当在会议召开十日前提交常务委员会。本市地方性法规对相关议案提交时间另有规定的，从其规定。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本和说明。

[第 22 条 · 议案提交的一般期限及材料 · 查看 Lean 形式化](忻州市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提交的一般期限及材料。临时召集不适用一般期限，当地法规规定其他期限时依其规定，另保留议案文本和说明同时提交的要求 -/
def submissionMeetsArticle22 (temporaryMeeting : Bool) (specialDeadlineMet : Option Bool)
    (daysBefore : Nat) (textWithExplanation : Bool) : Bool :=
  textWithExplanation &&
    (temporaryMeeting || specialDeadlineMet.getD (decide (10 ≤ daysBefore)))

theorem nineDaysFailsOrdinarySubmission :
    submissionMeetsArticle22 false none 9 true = false := by decide

example : submissionMeetsArticle22 false none 10 true = true := by decide
example : submissionMeetsArticle22 false (some true) 9 true = true := by decide
example : submissionMeetsArticle22 true none 0 true = true := by decide
example : submissionMeetsArticle22 true none 0 false = false := by decide
```

</details>

> 第三十一条　拟提请常务委员会全体会议表决的议案，在审议中有重大问题需要进一步研究的，经主任或者主任会议提出，联组会议或者全体会议同意，可以暂不付表决，交有关专门委员会进一步审议，提出报告。

[第 31 条 · 暂不付表决的条件 · 查看 Lean 形式化](忻州市人民代表大会常务委员会议事规则.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂不付表决的条件。限拟交全体会议表决且有重大问题待研究的议案，还须由主任或主任会议提出并获联组会议或全体会议同意 -/
def mayDeferVote (plannedPlenaryVote majorIssueNeedsStudy directorProposes
    directorsMeetingProposes jointMeetingAgrees plenaryAgrees : Bool) : Bool :=
  plannedPlenaryVote && majorIssueNeedsStudy &&
    (directorProposes || directorsMeetingProposes) &&
    (jointMeetingAgrees || plenaryAgrees)

theorem deferralNeedsMeetingConsent (planned issue director directorsMeeting : Bool) :
    mayDeferVote planned issue director directorsMeeting false false = false := by
  simp [mayDeferVote]

example : mayDeferVote true true false true true false = true := by decide
example : mayDeferVote true true true false false false = false := by decide
example : mayDeferVote true true false false true false = false := by decide
```

</details>

### [忻州市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b)

索引公布日 2025-06-12，施行日 2025-06-12。

> 第十四条　代表大会会议主席团成员在代表中产生。
> 除每届代表大会第一次会议外，市人民政府组成人员，市监察委员会、市中级人民法院和市人民检察院的负责人不担任主席团成员职务。

[第 14 条 · 主席团成员的代表身份与任职限制 · 查看 Lean 形式化](忻州市人民代表大会议事规则.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主席团成员的代表身份与任职限制。以代表身份、是否为本届首次会议及是否担任条文列举职务核查资格。 -/
def meetsPresidiumEligibility (deputy firstMeeting listedOffice : Bool) : Bool :=
  deputy && (firstMeeting || !listedOffice)

theorem firstMeetingStillRequiresDeputy (listedOffice : Bool) :
    meetsPresidiumEligibility false true listedOffice = false := rfl

example : meetsPresidiumEligibility true true true = true := rfl
example : meetsPresidiumEligibility true false true = false := rfl
example : meetsPresidiumEligibility true false false = true := rfl
```

</details>

> 第二十九条　代表十人以上联名可以对列入会议议程的议案或者准备交付大会表决的决议草案提出书面修正案，由主席团决定是否提交代表团审议和提请全体会议表决。

[第 29 条 · 第二十九条书面修正案的提出条件 · 查看 Lean 形式化](忻州市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条书面修正案的提出条件。至少十名代表联名，书面修正案须针对议程内议案或准备交付大会表决的决议草案 -/
def canSubmitAmendment (signers : Nat) (written agendaBill draftReadyForVote : Bool) : Bool :=
  decide (10 ≤ signers) && written && (agendaBill || draftReadyForVote)

theorem tenJointSignersMeetAmendmentThreshold (agendaBill draftReadyForVote : Bool)
    (eligible : (agendaBill || draftReadyForVote) = true) :
    canSubmitAmendment 10 true agendaBill draftReadyForVote = true := by
  unfold canSubmitAmendment
  rw [eligible]
  decide

example : canSubmitAmendment 10 true false true = true := rfl
example : canSubmitAmendment 9 true true false = false := rfl
```

</details>

> 第四十五条　代表大会补选省人民代表大会代表，常务委员会组成人员，市长、副市长，市监察委员会主任，市中级人民法院院长和市人民检察院检察长时，候选人人数可以多于应选人数，也可以与应选人数相等。

[第 45 条 · 第四十五条所列补选的候选人数 · 查看 Lean 形式化](忻州市人民代表大会议事规则.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十五条所列补选的候选人数。候选人数可等于应选人数，也可多于应选人数 -/
def byElectionCountAllowed (seats candidates : Nat) : Bool :=
  decide (seats ≤ candidates)

theorem equalByElectionCountsAllowed (seats : Nat) :
    byElectionCountAllowed seats seats = true := by
  simp [byElectionCountAllowed]

example : byElectionCountAllowed 2 3 = true := rfl
example : byElectionCountAllowed 3 2 = false := rfl
```

</details>

### [忻州市佛光寺文化景观保护条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第五条　佛光寺文化景观是不可再生的文化景观资源，一切机关、组织和个人都有依法保护的义务。

[第 5 条 · 保护义务 · 查看 Lean 形式化](忻州市佛光寺文化景观保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护义务。机关、组织和个人均负有依法保护佛光寺文化景观的义务 -/
inductive ActorKind where
  | agency
  | organization
  | individual

def ProtectionObligationMet (actor : ActorKind) (protectsAccordingToLaw : Bool) : Prop :=
  match actor with
  | .agency | .organization | .individual => protectsAccordingToLaw = true

theorem all_actor_kinds_must_protect (actor : ActorKind) :
    ProtectionObligationMet actor true ∧ ¬ ProtectionObligationMet actor false := by
  cases actor <;> unfold ProtectionObligationMet <;> decide

example : ProtectionObligationMet .organization true := by
  unfold ProtectionObligationMet
  decide
example : ¬ ProtectionObligationMet .individual false := by
  unfold ProtectionObligationMet
  decide
```

</details>

> 第九条　参照全国重点文物保护规划，确定佛光寺文化景观保护范围是四周山脊线围合区域，东界至佛光梁山脊线，南界至大梁山脊线，西界至峨盂山山脊线，北界至小土木梁山脊线。

[第 9 条 · 保护范围的四至 · 查看 Lean 形式化](忻州市佛光寺文化景观保护条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围的四至。按东南西北方向对应条文指定的山脊线，四条山脊线围合保护区域 -/
inductive Ridge where
  | foguangliang
  | daliang
  | eyushan
  | xiaotumuliang
  deriving DecidableEq

def HasSpecifiedBoundaries (east south west north : Ridge) : Prop :=
  east = .foguangliang ∧ south = .daliang ∧ west = .eyushan ∧ north = .xiaotumuliang

theorem specified_boundaries_require_foguangliang_to_east (east south west north : Ridge)
    (boundaries : HasSpecifiedBoundaries east south west north) : east = .foguangliang :=
  boundaries.1

example : HasSpecifiedBoundaries .foguangliang .daliang .eyushan .xiaotumuliang := by
  unfold HasSpecifiedBoundaries
  decide

example : ¬ HasSpecifiedBoundaries .daliang .foguangliang .eyushan .xiaotumuliang := by
  unfold HasSpecifiedBoundaries
  decide
```

</details>

### [忻州市农村自建房屋管理条例](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34)

索引公布日 2022-04-06，施行日 2022-07-01。

> 第八条　村民宅基地以户为单位计算，一户只能拥有一处宅基地。新申请的宅基地面积每户不得超过200平方米。

[第 8 条 · 全条数量与面积限制 · 查看 Lean 形式化](忻州市农村自建房屋管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条数量与面积限制。以户计算，持有宅基地最多一处，新申请面积每户最多二百平方米 -/
def meetsNewHomesteadLimits (sitesAfterApproval areaSquareMetres : Nat) : Bool :=
  decide (sitesAfterApproval ≤ 1) && decide (areaSquareMetres ≤ 200)

theorem secondSiteFailsEvenWithinAreaLimit (areaSquareMetres : Nat) :
    meetsNewHomesteadLimits 2 areaSquareMetres = false := rfl

example : meetsNewHomesteadLimits 1 200 = true := by decide
example : meetsNewHomesteadLimits 1 201 = false := by decide
example : meetsNewHomesteadLimits 2 100 = false := by decide
```

</details>

> 第十条　对生存条件恶劣、生态环境脆弱、自然灾害频发、重大项目建设以及人口流失特别严重，拟实施搬迁撤并的村庄，严格限制建房活动。

[第 10 条 · 拟搬迁撤并村庄的建房限制 · 查看 Lean 形式化](忻州市农村自建房屋管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拟搬迁撤并村庄的建房限制。以条文所列情形和拟实施搬迁撤并为输入。 -/
def strictBuildingRestriction (listedCondition plannedRelocation : Bool) : Bool :=
  listedCondition && plannedRelocation

theorem plannedRelocationRestrictsConstruction :
    strictBuildingRestriction true true = true := rfl

example : strictBuildingRestriction true false = false := rfl
example : strictBuildingRestriction false true = false := rfl
```

</details>

> 第十二条　农村自建房屋建筑活动应当执行房屋建设相关标准、规范和操作规程等，确保工程质量和安全。

[第 12 条 · 建设标准、规范和规程的遵守义务 · 查看 Lean 形式化](忻州市农村自建房屋管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设标准、规范和规程的遵守义务。按三类要求核查其中列举义务的符合情况。 -/
def followsListedConstructionRequirements (standards norms procedures : Bool) : Bool :=
  standards && norms && procedures

theorem missingStandardPrecludesCompliance (norms procedures : Bool) :
    followsListedConstructionRequirements false norms procedures = false := rfl

example : followsListedConstructionRequirements true true true = true := rfl
example : followsListedConstructionRequirements true false true = false := rfl
```

</details>

> 第十八条　施工单位或者个人应当按照设计图、国家规定的施工技术标准和操作规程施工。施工单位或者个人完成设计要求、施工合同约定的各项内容后，建房人应当组织设计、施工、监理等参建单位或者个人进行竣工验收，报乡（镇）人民政府、街道办事处备案。施工单位或者个人对承揽的农村自建房屋施工质量负责。
> 农村自建房屋通过验收后，建房人可以向不动产登记部门申请办理不动产登记。

[第 18 条 · 第一款组织验收的触发条件 · 查看 Lean 形式化](忻州市农村自建房屋管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款组织验收的触发条件。施工方完成设计要求和施工合同约定的各项内容后，建房人应组织竣工验收 -/
def dutyToOrganizeAcceptance (designComplete contractComplete : Bool) : Bool :=
  designComplete && contractComplete

theorem acceptanceRequiresBothCompletionConditions (designComplete contractComplete : Bool) :
    dutyToOrganizeAcceptance designComplete contractComplete = true ↔
      designComplete = true ∧ contractComplete = true := by
  cases designComplete <;> cases contractComplete <;> decide

example : dutyToOrganizeAcceptance true true = true := by decide
example : dutyToOrganizeAcceptance true false = false := by decide
example : dutyToOrganizeAcceptance false true = false := by decide
```

</details>

> 第二十条　农村自建房屋确需改变使用用途用于经营活动的，房屋所有权人应当对房屋质量安全是否符合用途改变后的要求进行技术鉴定，鉴定合格后方可办理相关经营手续。

[第 20 条 · 改作经营用途的鉴定门槛 · 查看 Lean 形式化](忻州市农村自建房屋管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改作经营用途的鉴定门槛。将房屋所有权人的鉴定义务与办理经营手续的鉴定条件分别表示。 -/
structure UseChange where
  neededForBusiness : Bool
  assessmentPassed : Bool

def ownerMustArrangeAssessment (change : UseChange) : Bool := change.neededForBusiness

def meetsBusinessAssessmentGate (change : UseChange) : Bool :=
  !change.neededForBusiness || change.assessmentPassed

theorem failedAssessmentBlocksBusinessProcedures :
    meetsBusinessAssessmentGate ⟨true, false⟩ = false := rfl

example : ownerMustArrangeAssessment ⟨true, false⟩ = true := rfl
example : meetsBusinessAssessmentGate ⟨true, true⟩ = true := rfl
example : ownerMustArrangeAssessment ⟨false, false⟩ = false := rfl
```

</details>

### [忻州市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9)

索引公布日 2024-08-06，施行日 2024-08-06。

> 第三十二条　经市人民代表大会全体会议表决未获通过的法规，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。

[第 32 条 · 大会全体会议未通过后的重新提出义务 · 查看 Lean 形式化](忻州市地方立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大会全体会议未通过后的重新提出义务。全体会议未通过且提案人仍认为必须制定时，应按本章程序重新提出。 -/
def mustResubmitUnderCongressChapter (passed proposerDeemsNecessary : Bool) : Bool :=
  !passed && proposerDeemsNecessary

theorem rejectedCongressDraftMustBeResubmitted :
    mustResubmitUnderCongressChapter false true = true := rfl

example : mustResubmitUnderCongressChapter true true = false := rfl
example : mustResubmitUnderCongressChapter false false = false := rfl
```

</details>

> 第四十二条　法规案经两次常务委员会会议审议，仍有重大问题需要进一步研究的，由主任会议提出，经全体会议同意，可以暂不交付表决，交法制委员会进一步审议，并交有关专门委员会审议或者常务委员会有关工作机构研究。

[第 42 条 · 暂不交付表决的条件 · 查看 Lean 形式化](忻州市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂不交付表决的条件。经两次常委会会议审议仍有重大问题需要研究的，经主任会议提出及全体会议同意后可以暂不交付表决 -/
def art42MayDeferVote (twoReviews majorIssuesRemain directorsProposed plenaryAgreed : Bool) : Bool :=
  twoReviews && majorIssuesRemain && directorsProposed && plenaryAgreed

theorem deferralRequiresPlenaryApproval (twoReviews majorIssuesRemain directorsProposed : Bool) :
    art42MayDeferVote twoReviews majorIssuesRemain directorsProposed false = false := by
  simp [art42MayDeferVote]

example : art42MayDeferVote true true true true = true := by decide
example : art42MayDeferVote true true true false = false := by decide
example : art42MayDeferVote false true true true = false := by decide
```

</details>

> 第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在忻州人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。

[第 50 条 · 法规草案公开征求意见义务 · 查看 Lean 形式化](忻州市地方立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规草案公开征求意见义务。列入常委会会议议程的法规草案在首次审议并修改后应当通过媒体公布征求意见，主任会议决定不公布的除外 -/
def art50MustPublishForComment (onAgenda firstReviewComplete revisedAfterReview
    directorsDecidedAgainstPublication : Bool) : Bool :=
  onAgenda && firstReviewComplete && revisedAfterReview && !directorsDecidedAgainstPublication

theorem agendaDraftRequiresPublicCommentAfterRevision :
    art50MustPublishForComment true true true false = true := by decide

example : art50MustPublishForComment true true true false = true := by decide
example : art50MustPublishForComment true true true true = false := by decide
example : art50MustPublishForComment true true false false = false := by decide
```

</details>

> 第五十八条　经常务委员会全体会议表决未获通过的法规，如果提案人认为必须制定该法规，可以按照本章规定的程序重新提出。

[第 58 条 · 常委会全体会议未通过后的重新提出权限 · 查看 Lean 形式化](忻州市地方立法条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会全体会议未通过后的重新提出权限。全体会议未通过且提案人仍认为必须制定时，可以按本章程序重新提出。 -/
def mayResubmitUnderCommitteeChapter (passed proposerDeemsNecessary : Bool) : Bool :=
  !passed && proposerDeemsNecessary

theorem rejectedCommitteeDraftMayBeResubmitted :
    mayResubmitUnderCommitteeChapter false true = true := rfl

example : mayResubmitUnderCommitteeChapter false false = false := rfl
example : mayResubmitUnderCommitteeChapter true true = false := rfl
```

</details>

### [忻州市地热水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第四条　地热水资源属于国家所有，不因其所依附的土地所有权和使用权的不同而改变。

[第 4 条 · 地热水资源所有权 · 查看 Lean 形式化](忻州市地热水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地热水资源所有权。以土地所有权人和使用权人为独立参数，地热水所有权统一归国家 -/
inductive RightHolder where
  | state
  | other (holderId : Nat)
  deriving DecidableEq

def geothermalOwner (_landOwner _landUser : RightHolder) : RightHolder := .state

theorem ownership_invariant_under_land_rights_changes
    (owner user newOwner newUser : RightHolder) :
    geothermalOwner owner user = geothermalOwner newOwner newUser ∧
      geothermalOwner newOwner newUser = .state := by
  exact ⟨rfl, rfl⟩

example : geothermalOwner (.other 1) (.other 2) = .state := by decide
example : geothermalOwner (.other 1) (.other 2) ≠ .other 1 := by decide
```

</details>

### [忻州市家政服务条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c)

索引公布日 2023-12-06，施行日 2024-05-01。

> 第三条　本条例所称家政服务，是指以家庭为服务对象，由家政服务机构指派、介绍或者家政服务消费者自行雇用的家政服务人员进入消费者住所或者在消费者指定场所提供照护、保洁、烹饪等满足家庭日常生活需求的有偿服务活动。

[第 3 条 · 家政服务的定义 · 查看 Lean 形式化](忻州市家政服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 家政服务的定义。以家庭为对象，在消费者住所或其指定场所提供满足家庭日常需求的有偿服务，人员由机构指派、介绍或者由消费者自行雇用 -/
def isDomesticService
    (family dailyNeeds paid assigned introduced directlyHired residence designated : Bool) :
    Bool :=
  family && dailyNeeds && paid && (assigned || introduced || directlyHired) &&
    (residence || designated)

theorem directHireAtDesignatedPlaceQualifies :
    isDomesticService true true true false false true false true = true := by decide

theorem unpaidDomesticServiceExcluded
    (family dailyNeeds assigned introduced directlyHired residence designated : Bool) :
    isDomesticService family dailyNeeds false assigned introduced directlyHired residence designated =
      false := by
  cases family <;> cases dailyNeeds <;> rfl

example : isDomesticService true true true false true false true false = true := by decide
example : isDomesticService true true true false true false false false = false := by decide
example : isDomesticService true true false true false false true false = false := by decide
```

</details>

### [忻州市户外广告设施和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783)

索引公布日 2023-08-02，施行日 2024-01-01。

> 第十二条　在禁设区范围内，禁止设置户外广告设施，但下列情况除外：
> （一）在城市道路及公园景区等公共区域所属范围内，利用交通护栏、路灯杆等公共设施，结合城市风貌适度设置的公益广告；
> （二）商业、商务办公、居住建筑的附属商业（底商）设置的橱窗广告；
> （三）城市道路规划红线内设置的公交候车亭广告；
> （四）市人民政府根据公共利益需要特别批准设置的广告。

[第 12 条 · 禁设区例外 · 查看 Lean 形式化](忻州市户外广告设施和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁设区例外。分别检查四类例外的构成条件 -/
def zoneException (publicArea publicFixture fittedPublicService shopWindow roadRedLine
    busShelter publicInterest specialApproval : Bool) : Bool :=
  (publicArea && publicFixture && fittedPublicService) || shopWindow ||
    (roadRedLine && busShelter) || (publicInterest && specialApproval)

def zoneProhibited (inZone exceptionApplies : Bool) : Bool :=
  inZone && !exceptionApplies

theorem exception_prevents_zone_prohibition (inZone : Bool) :
    zoneProhibited inZone true = false := by
  cases inZone <;> rfl

example : zoneProhibited true (zoneException true true true false false false false false) = false := rfl
example : zoneProhibited true (zoneException true true false false true false true false) = true := rfl
```

</details>

> 第二十二条　户外广告设施版面空置期间，设置人应当通过发布公益广告对空置位置进行覆盖。各类户外广告设施上公益广告刊播比例应当达到30%以上。

[第 22 条 · 空置覆盖与最低刊播比例 · 查看 Lean 形式化](忻州市户外广告设施和招牌设置管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 空置覆盖与最低刊播比例。空置位置须以公益广告覆盖并满足最低刊播比例 -/
def adDutyMet (vacant covered : Bool) (publicServicePercent : Nat) : Prop :=
  (vacant = true → covered = true) ∧ 30 ≤ publicServicePercent

theorem threshold_requires_vacancy_cover (covered : Bool) :
    adDutyMet true covered 30 ↔ covered = true := by
  simp [adDutyMet]

example : adDutyMet true true 30 := by simp [adDutyMet]
example : ¬ adDutyMet false false 29 := by simp [adDutyMet]
```

</details>

### [忻州市有机旱作农业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第十三条　市、县(市、区)人民政府及其相关部门应当推进绿色循环发展，构建农作物上下游互逆的循环链;推进化肥、农药减量增效，推广病虫草害绿色防控，推广水肥一体化技术。

[第 13 条 · 绿色循环发展职责 · 查看 Lean 形式化](忻州市有机旱作农业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿色循环发展职责。将所列工作分别建模。 -/
def greenWork (cycle reduction prevention waterFertilizer : Bool) : Bool :=
  cycle && reduction && prevention && waterFertilizer

theorem greenWorkRequiresWaterFertilizer (cycle reduction prevention waterFertilizer : Bool)
    (h : greenWork cycle reduction prevention waterFertilizer = true) :
    waterFertilizer = true := by
  cases waterFertilizer <;> simp_all [greenWork]

example : greenWork true true true true = true := by decide
example : greenWork true true false true = false := by decide
```

</details>

> 第二十一条　市、县(市、区)人民政府应当引进专业人才，培育实用技能型人才，培训新型职业农民，为有机旱作农业高质量发展提供人才支撑。

[第 21 条 · 人才支撑工作 · 查看 Lean 形式化](忻州市有机旱作农业发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才支撑工作。分别记录引进、培育和培训三项工作。 -/
def talentWork (recruit cultivate train : Bool) : Bool :=
  recruit && cultivate && train

theorem trainingAndCultivationAloneIncomplete (cultivate train : Bool) :
    talentWork false cultivate train = false := by
  simp [talentWork]

example : talentWork true true true = true := by decide
example : talentWork true false true = false := by decide
```

</details>

### [忻州市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e)

索引公布日 2022-01-18，施行日 2022-05-01。

> 第十八条　具备安全管理条件的单位内部停车场，非工作时间可以错时向社会开放。

[第 18 条 · 单位内部停车场错时开放 · 查看 Lean 形式化](忻州市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部停车场错时开放。安全管理条件和非工作时间同时具备时，允许错时向社会开放。 -/
def staggeredOpeningAllowed (safeManagement outsideWorkHours : Bool) : Bool :=
  safeManagement && outsideWorkHours

theorem workHoursExcludeStaggeredOpening (safeManagement : Bool) :
    staggeredOpeningAllowed safeManagement false = false := by
  cases safeManagement <;> decide

example : staggeredOpeningAllowed true true = true := by decide
example : staggeredOpeningAllowed false true = false := by decide
```

</details>

> 第二十二条　各类停车场应当对消防车、救护车、应急抢险车、军警车辆、执行公务的制式执法车辆、城市管理作业车免收停车费。

[第 22 条 · 停车费减免 · 查看 Lean 形式化](忻州市机动车停车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车费减免。消防、救护、应急抢险、军警和城市管理作业车辆免收停车费，制式执法车辆须执行公务。 -/
inductive VehicleKind where
  | fireEngine | ambulance | emergencyRescue | militaryOrPolice
  | markedEnforcement | cityManagementOperations | other

def feeExempt (vehicle : VehicleKind) (onOfficialDuty : Bool) : Bool :=
  match vehicle with
  | .markedEnforcement => onOfficialDuty
  | .other => false
  | _ => true

theorem officialDutyControlsMarkedEnforcementExemption :
    feeExempt .markedEnforcement true = true ∧
    feeExempt .markedEnforcement false = false := by decide

example : feeExempt .fireEngine false = true := by decide
example : feeExempt .other true = false := by decide
```

</details>

### [忻州市杂粮产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0)

索引公布日 2021-04-09，施行日 2021-05-01。

> 第七条　市人民政府根据国土空间规划和山西省人民政府相关政策措施，编制杂粮产业发展专项规划，并组织实施。
> 县（市、区）人民政府按照市人民政府的发展专项规划，制定本行政区域杂粮产业发展实施方案，确定重大工程和产业发展项目，明确区域内杂粮产业目标任务。

[第 7 条 · 第二款县级实施方案 · 查看 Lean 形式化](忻州市杂粮产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款县级实施方案。县级方案应当符合市专项规划，确定重大工程和产业发展项目并明确区域产业目标任务 -/
def countyPlanMeetsRequirements
    (aligned majorWorks industryProjects regionalObjectives : Bool) : Bool :=
  aligned && majorWorks && industryProjects && regionalObjectives

theorem missingIndustryProjectsFails :
    countyPlanMeetsRequirements true true false true = false := by decide

example : countyPlanMeetsRequirements true true true true = true := by decide
example : countyPlanMeetsRequirements false true true true = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府有关部门应当在杂粮种植中推广使用有机肥料，开展测土配方施肥，推广病虫害生物、物理和其他综合防控技术，禁止使用剧毒、高毒、高残留农药以及国家明令禁止使用的农业投入品。

[第 10 条 · 杂粮种植的农业投入品禁用范围 · 查看 Lean 形式化](忻州市杂粮产业发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 杂粮种植的农业投入品禁用范围。按档案列明的四种禁用情形判断，任一情形成立即属本条禁用范围 -/
def grainInputProhibited
    (extremelyToxicPesticide highlyToxicPesticide highResiduePesticide nationallyBanned : Bool) :
    Bool :=
  extremelyToxicPesticide || highlyToxicPesticide || highResiduePesticide || nationallyBanned

theorem nationalBanAloneSuffices :
    grainInputProhibited false false false true = true := by decide

example : grainInputProhibited false true false false = true := by decide
example : grainInputProhibited false false false false = false := by decide
```

</details>

### [忻州市法兰产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e)

索引公布日 2025-04-01，施行日 2025-05-01。

> 第七条　法兰产业发展规划应当坚持项目导向，突出龙头企业带动，加强产业链上下游配套，推动培育具有核心竞争力的企业集团。

[第 7 条 · 规划要求 · 查看 Lean 形式化](忻州市法兰产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划要求。规划应兼顾项目导向、龙头企业带动、上下游配套和企业集团培育 -/
def meetsPlanningDirections (projectLed leadEnterprise supplyChain competitiveGroups : Bool) : Bool :=
  projectLed && leadEnterprise && supplyChain && competitiveGroups

theorem planning_fails_without_supply_chain (groups : Bool) :
    meetsPlanningDirections true true false groups = false := by
  cases groups <;> decide

example : meetsPlanningDirections true true true true = true := by decide
example : meetsPlanningDirections false true true true = false := by decide
```

</details>

> 第十九条　市、相关县（市、区）人民政府及有关部门支持科技重大专项项目的实施，对以企业为主体实施的法兰产业研发项目，按照规定给予支持。

[第 19 条 · 企业主体研发项目 · 查看 Lean 形式化](忻州市法兰产业发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业主体研发项目。符合规定的、以企业为实施主体的法兰产业研发项目属于该款支持范围 -/
def withinEnterpriseResearchSupport (flangeResearch enterpriseLed meetsApplicableRules : Bool) :
    Bool :=
  flangeResearch && enterpriseLed && meetsApplicableRules

theorem research_route_requires_enterprise (research meetsRules : Bool) :
    withinEnterpriseResearchSupport research false meetsRules = false := by
  cases research <;> cases meetsRules <;> decide

example : withinEnterpriseResearchSupport true true true = true := by decide
example : withinEnterpriseResearchSupport true true false = false := by decide
```

</details>

### [忻州市温泉康养产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490)

索引公布日 2026-04-20，施行日 2026-05-01。

> 第三条　本条例所称温泉康养产业，是指依托和利用温泉资源，结合医疗、养生、文化、旅游、体育、农业等相关产业，提供温泉疗养、康复保健、休闲度假等综合性康养服务的产业，以及从事温泉康养产品的生产、销售、流通和提供温泉康养服务的经营性行业。

[第 3 条 · 综合性服务路径 · 查看 Lean 形式化](忻州市温泉康养产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 综合性服务路径。依托利用温泉资源、结合相关产业并提供综合性康养服务 -/
def IntegratedServiceRoute (usesSpringResource combinesRelatedIndustry providesIntegratedService : Bool) : Prop :=
  usesSpringResource = true ∧ combinesRelatedIndustry = true ∧ providesIntegratedService = true

theorem integratedRouteNeedsRelatedIndustry (uses provides : Bool) :
    ¬ IntegratedServiceRoute uses false provides := by
  intro h
  cases h.2.1

example : IntegratedServiceRoute true true true := by
  unfold IntegratedServiceRoute
  decide
example : ¬ (IntegratedServiceRoute false true true) := by
  unfold IntegratedServiceRoute
  decide
```

</details>

> 第二十五条　鼓励金融机构创新金融产品，优化金融服务，拓宽融资渠道，为温泉康养产业发展提供金融支持。

[第 25 条 · 拓宽融资渠道的鼓励范围 · 查看 Lean 形式化](忻州市温泉康养产业发展促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拓宽融资渠道的鼓励范围。金融机构为温泉康养产业发展拓宽融资渠道，属于条文鼓励范围 -/
def EncouragedFinancingChannel (financialInstitution widensChannels supportsSpringIndustry : Bool) : Prop :=
  financialInstitution = true ∧ widensChannels = true ∧ supportsSpringIndustry = true

theorem widerFinancingNeedsIndustryPurpose (financialInstitution widensChannels : Bool) :
    ¬ EncouragedFinancingChannel financialInstitution widensChannels false := by
  intro h
  cases h.2.2

example : EncouragedFinancingChannel true true true := by
  unfold EncouragedFinancingChannel
  decide
example : ¬ (EncouragedFinancingChannel false true true) := by
  unfold EncouragedFinancingChannel
  decide
```

</details>

### [忻州市电动车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9)

索引公布日 2024-08-06，施行日 2024-10-01。

> 第二十四条　电动车应当取得公安机关交通管理部门核发的有效号牌、行驶证后，方可上路行驶。

[第 24 条 · 电动车上路行驶的证牌条件 · 查看 Lean 形式化](忻州市电动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车上路行驶的证牌条件。同时检查有效号牌、有效行驶证及各自的核发机关。 -/
def roadCredentials (plateValid permitValid plateAuthorized permitAuthorized : Bool) : Bool :=
  plateValid && permitValid && plateAuthorized && permitAuthorized

theorem roadCredentialsRequireAuthorizedPermit (a b c d : Bool)
    (h : roadCredentials a b c d = true) : d = true := by
  cases d <;> simp_all [roadCredentials]

example : roadCredentials true true true true = true := rfl
example : roadCredentials true true true false = false := rfl
```

</details>

> 第二十七条　电动车驾驶人应当在规定的地点按照标志、标线的指示方向停放电动车，不得占用盲道、妨碍车辆和行人通行、影响市容环境，不得在公共建筑内停放。

[第 27 条 · 电动车停放地点、方向和禁止情形 · 查看 Lean 形式化](忻州市电动车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动车停放地点、方向和禁止情形。合取规定地点、标志标线指示方向和各项禁止情形。 -/
def parkingCompliant (designated directed tactileBlocked vehiclesBlocked pedestriansBlocked cityAffected publicBuilding : Bool) : Bool :=
  designated && directed && !tactileBlocked && !vehiclesBlocked &&
    !pedestriansBlocked && !cityAffected && !publicBuilding

theorem publicBuildingParkingFails (a b c d e f : Bool) :
    parkingCompliant a b c d e f true = false := by
  simp [parkingCompliant]

example : parkingCompliant true true false false false false false = true := rfl
example : parkingCompliant true true true false false false false = false := rfl
```

</details>

### [忻州市社区医疗服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2)

索引公布日 2023-12-06，施行日 2024-05-01。

> 第三条　社区医疗服务应当以人民为中心，坚持公益性原则，中西医并重，扩大优质医疗资源供给，保障居民享有公平可及、系统连续的高质量基本医疗服务。

[第 3 条 · 社区医疗服务原则 · 查看 Lean 形式化](忻州市社区医疗服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区医疗服务原则。形式化公益性、中西医并重及服务公平可及、系统连续的并列要求。 -/
def meetsServicePrinciples (publicInterest balancedMedicine equitableAccess continuity : Bool) : Bool :=
  publicInterest && balancedMedicine && equitableAccess && continuity

theorem fails_without_continuity (interest balance access : Bool) :
    meetsServicePrinciples interest balance access false = false := by
  cases interest <;> cases balance <;> cases access <;> decide

example : meetsServicePrinciples true true true true = true := by decide
example : meetsServicePrinciples true false true true = false := by decide
```

</details>

> 第九条　社区医疗机构主要提供预防、保健、健康教育、疾病管理，为居民建立健康档案，常见病、多发病的诊疗以及部分疾病的康复、护理，接收医院转诊患者，向医院转诊超出自身服务能力的患者等基本医疗服务。

[第 9 条 · 健康档案与转诊职责 · 查看 Lean 形式化](忻州市社区医疗服务促进条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 健康档案与转诊职责。列出机构主要服务中的健康档案与双向转诊职责。 -/
inductive CommunityService where
  | healthRecords | receiveHospitalReferral | referToHospital
  deriving DecidableEq

def listedAdministrativeService (service : CommunityService) (beyondCapacity : Bool) : Bool :=
  match service with
  | .healthRecords | .receiveHospitalReferral => true
  | .referToHospital => beyondCapacity

theorem referralBeyondCapacity :
    listedAdministrativeService .referToHospital true = true := rfl

example : listedAdministrativeService .healthRecords false = true := rfl
example : listedAdministrativeService .referToHospital false = false := rfl
```

</details>

### [忻州市节约用水条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第六条　市、县（市、区）人民政府应当组织开展节约用水宣传教育和科学普及**，**增强全民节水意识。
> 新闻媒体应当开展节约用水公益宣传，对浪费水资源的行为进行舆论监督。

[第 6 条 · 新闻媒体的节水宣传和舆论监督 · 查看 Lean 形式化](忻州市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新闻媒体的节水宣传和舆论监督。新闻媒体应开展节水公益宣传，并对浪费水资源的行为进行舆论监督。 -/
def mediaDutiesMet (publicity oversight : Bool) : Bool :=
  publicity && oversight

theorem publicityWithoutOversightIsInsufficient :
    mediaDutiesMet true false = false := rfl

example : mediaDutiesMet true true = true := rfl
example : mediaDutiesMet false true = false := rfl
```

</details>

> 第十一条　市、县（市、区）人民政府水行政主管部门应当将下列取用水单位和个人纳入计划用水管理：
> （一）纳入取水许可管理的；
> （二）从供水单位或公共供水管网取水、不需办理取水许可证并且用水量达到规定用水规模的；
> （三）法律、法规规定的其他应当纳入计划用水管理的。

[第 11 条 · 取用水单位和个人纳入计划用水管理 · 查看 Lean 形式化](忻州市节约用水条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取用水单位和个人纳入计划用水管理。取水许可管理、符合条件的供水取水以及法律法规规定的其他情形，均触发纳入。 -/
def plannedWaterRequired (permitManaged fromSupplier fromPublicNetwork permitExempt
    reachesThreshold otherwiseRequired : Bool) : Bool :=
  permitManaged || ((fromSupplier || fromPublicNetwork) && permitExempt && reachesThreshold) ||
    otherwiseRequired

theorem supplyBelowThresholdDoesNotQualify (fromSupplier fromPublicNetwork : Bool) :
    plannedWaterRequired false fromSupplier fromPublicNetwork true false false = false := by
  cases fromSupplier <;> cases fromPublicNetwork <;> rfl

example : plannedWaterRequired false false true true true false = true := rfl
example : plannedWaterRequired false true false false true false = false := rfl
```

</details>

### [忻州市长城保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848)

索引公布日 2021-01-20，施行日 2021-01-20。

> 第十七条　在长城保护范围和建设控制地带范围公布前，因采矿、采砂等原因破坏或者影响长城风貌的区域，长城所在地县（市、区）人民政府应当统筹规划和建设，采取有效措施，恢复区域原有风貌。

[第 17 条 · 恢复原有风貌 · 查看 Lean 形式化](忻州市长城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复原有风貌。范围公布前因采矿、采砂等破坏或影响长城风貌的区域触发所在地县级政府的恢复职责。 -/
def restorationRequired (beforePublication damaged affected : Bool) : Bool :=
  beforePublication && (damaged || affected)

theorem restoration_when_prepublication_damage_or_impact (damaged affected : Bool)
    (h : damaged = true ∨ affected = true) :
    restorationRequired true damaged affected = true := by
  rcases h with h | h
  · simp [restorationRequired, h]
  · simp [restorationRequired, h]

example : restorationRequired true false true = true := by decide
example : restorationRequired false true false = false := by decide
```

</details>

> 第二十六条　在长城保护范围和建设控制地带内，对已有的影响长城安全或者污染长城及其环境的设施，应当限期治理。

[第 26 条 · 已有设施限期治理 · 查看 Lean 形式化](忻州市长城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有设施限期治理。保护范围或建设控制地带内，已有设施影响长城安全或污染长城及其环境的，应限期治理。 -/
def treatmentRequired (inProtectedRange inControlZone existing safetyImpact pollutes : Bool) : Bool :=
  (inProtectedRange || inControlZone) && existing && (safetyImpact || pollutes)

theorem existing_polluter_in_control_zone_requires_treatment
    (inProtectedRange safetyImpact : Bool) :
    treatmentRequired inProtectedRange true true safetyImpact true = true := by
  simp [treatmentRequired]

example : treatmentRequired true false true true false = true := by decide
example : treatmentRequired true false false true true = false := by decide
```

</details>

### [忻州市静乐汾河川国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d)

索引公布日 2021-08-09，施行日 2021-10-01。

> 第十七条　湿地修复应当实行“自然恢复为主、自然恢复与人工修复相结合”的原则，恢复湿地面积和湿地生态功能，提高湿地生态系统质量。

[第 17 条 · 湿地修复原则 · 查看 Lean 形式化](忻州市静乐汾河川国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地修复原则。自然恢复为主，并结合人工修复 -/
def restorationPrinciple (naturalPrimary combinesArtificial : Bool) : Bool :=
  naturalPrimary && combinesArtificial

theorem noCombinationFails (naturalPrimary : Bool) :
    restorationPrinciple naturalPrimary false = false := by
  cases naturalPrimary <;> rfl

example : restorationPrinciple true true = true := rfl
example : restorationPrinciple true false = false := rfl
```

</details>

> 第二十一条　开发利用湿地公园内生态资源，不得改变湿地生态系统的基本功能，不得超出资源的再生能力，不得给野生动植物物种造成损害，不得破坏野生动物的栖息环境。

[第 21 条 · 生态资源开发利用的四项限制 · 查看 Lean 形式化](忻州市静乐汾河川国家湿地公园保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态资源开发利用的四项限制。维持生态系统基本功能，不超出再生能力，不损害野生动植物物种，不破坏野生动物栖息环境 -/
def resourceUseMeetsRestrictions (preservesFunctions : Bool) (use capacity : Nat)
    (avoidsSpeciesDamage preservesHabitat : Bool) : Bool :=
  preservesFunctions && decide (use ≤ capacity) && avoidsSpeciesDamage && preservesHabitat

theorem exceedingCapacityFails (use capacity : Nat) (h : capacity < use)
    (preservesFunctions avoidsSpeciesDamage preservesHabitat : Bool) :
    resourceUseMeetsRestrictions preservesFunctions use capacity avoidsSpeciesDamage preservesHabitat =
      false := by
  simp [resourceUseMeetsRestrictions, Nat.not_le_of_gt h]

example : resourceUseMeetsRestrictions true 10 10 true true = true := by decide
example : resourceUseMeetsRestrictions true 11 10 true true = false := by decide
```

</details>

### [忻州市食品小作坊小经营店和小摊点服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72)

索引公布日 2026-04-20，施行日 2026-05-01。

> 第九条　食品小摊点应当在城市人民政府规定的地点和时段内从事经营活动，不得影响道路通畅、交通安全和居民日常生活，遵守市容环境管理、环保等相关规定，及时清理场地，保持环境整洁、卫生。

[第 9 条 · 食品小摊点经营的地点与时段 · 查看 Lean 形式化](忻州市食品小作坊小经营店和小摊点服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 食品小摊点经营的地点与时段。以经营地点与经营时段均在城市人民政府规定范围内为真。 -/
def stallPlaceAndHoursMet (prescribedPlace prescribedHours : Bool) : Bool :=
  prescribedPlace && prescribedHours

theorem outsidePrescribedHoursFails (prescribedPlace : Bool) :
    stallPlaceAndHoursMet prescribedPlace false = false := by
  cases prescribedPlace <;> decide

example : stallPlaceAndHoursMet true true = true := by decide
example : stallPlaceAndHoursMet true false = false := by decide
```

</details>

> 第十九条　对于符合法律规定情形，可以依法不予行政处罚的行为，可以采取指导、建议、提醒、规劝、约谈等非强制方式及时纠正，引导行政相对人自觉守法、规范经营。

[第 19 条 · 以非强制方式纠正可以依法不予行政处罚的行为 · 查看 Lean 形式化](忻州市食品小作坊小经营店和小摊点服务促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以非强制方式纠正可以依法不予行政处罚的行为。以符合法律规定情形且可以依法不予行政处罚为适用前提。 -/
def nonCoerciveCorrectionConditions (statutoryCircumstances lawfulNonPenalty : Bool) : Bool :=
  statutoryCircumstances && lawfulNonPenalty

theorem nonCoerciveCorrectionNeedsLawfulNonPenalty (statutoryCircumstances : Bool) :
    nonCoerciveCorrectionConditions statutoryCircumstances false = false := by
  cases statutoryCircumstances <;> decide

example : nonCoerciveCorrectionConditions true true = true := by decide
example : nonCoerciveCorrectionConditions true false = false := by decide
```

</details>

> 第二十二条　本条例自2026年5月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260501 day

theorem boundary : ¬ started 20260430 ∧ started 20260501 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [忻州市黄酒产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5)

索引公布日 2024-11-28，施行日 2025-03-01。

> 第九条　支持黄酒生产企业建设黄酒产业高品质原料种植基地，对具有特殊地理条件要求的特色种植区域，经县级人民政府批准，可以划定为生产示范基地。

[第 9 条 · 特色种植区域的示范基地划定 · 查看 Lean 形式化](忻州市黄酒产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色种植区域的示范基地划定。以特殊地理条件要求和县级政府批准为划定条件 -/
def demonstrationDesignationEligible (specialGeography countyApproval : Bool) : Bool :=
  specialGeography && countyApproval

theorem noDesignationWithoutCountyApproval (specialGeography : Bool) :
    demonstrationDesignationEligible specialGeography false = false := by
  cases specialGeography <;> decide

example : demonstrationDesignationEligible true true = true := by decide
example : demonstrationDesignationEligible true false = false := by decide
```

</details>

> 第十一条　市和相关县（市、区）人民政府有关部门应当在黍米种植中推广使用有机肥料，开展测土配方施肥，推广病虫害生物、物理和其他综合防控技术，禁止使用剧毒、高毒、高残留农药以及国家明令禁止使用的农业投入品。

[第 11 条 · 黍米种植中的投入品禁用类别 · 查看 Lean 形式化](忻州市黄酒产业发展促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黍米种植中的投入品禁用类别。判断投入品是否触及本条列出的任何禁用类别 -/
def inputProhibited (highlyToxic veryToxic highResidue nationallyBanned : Bool) : Bool :=
  highlyToxic || veryToxic || highResidue || nationallyBanned

theorem nationalBanSuffices (highlyToxic veryToxic highResidue : Bool) :
    inputProhibited highlyToxic veryToxic highResidue true = true := by
  cases highlyToxic <;> cases veryToxic <;> cases highResidue <;> decide

example : inputProhibited false false true false = true := by decide
example : inputProhibited false false false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [忻州市乡村人居环境治理促进条例](原文/忻州市乡村人居环境治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73b9961c7bc9) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L30) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列义务](条文补录401.lean#L15) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 编制文件](条文补录1601.lean#L12) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 标准规范核对](条文补录1401.lean#L13) · [12](忻州市乡村人居环境治理促进条例.lean#L11) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [17](忻州市乡村人居环境治理促进条例.lean#L33) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 21 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 23 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 两项禁止](条文补录601.lean#L14) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 26 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 层级履行核对](条文补录4701.lean#L43) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 31 条 · 鼓励事项](条文补录1501.lean#L12) · [第 32 条 · 并列两项任务](条文补录1101.lean#L26) · [第 33 条 · 鼓励事项](条文补录1501.lean#L26) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 35 条 · 两项禁止](条文补录601.lean#L27) · [第 36 条 · 何时开始施行](条文补录001.lean#L14) |
| [忻州市五台山风景名胜区条例](原文/忻州市五台山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d4c84b63061) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L37) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L41) · [7](忻州市五台山风景名胜区条例.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L40) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 15 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 16 条 · 并列四项任务](条文补录1101.lean#L39) · [第 17 条 · 分项禁止](条文补录301.lean#L30) · [第 18 条 · 禁止行为](条文补录001.lean#L27) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [27](忻州市五台山风景名胜区条例.lean#L29) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 31 条 · 规定要求核对](条文补录1401.lean#L26) · [第 32 条 · 条件义务](条文补录401.lean#L41) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [35](忻州市五台山风景名胜区条例.lean#L67) · [第 36 条 · 罚款上限](条文补录101.lean#L13) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L14) |
| [忻州市亚高山草甸保护条例](原文/忻州市亚高山草甸保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc5bc40c90dc4) | 25 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L59) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 会同职责核对](条文补录2801.lean#L26) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 会同职责核对](条文补录2801.lean#L39) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 并列两项任务](条文补录1101.lean#L65) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 规划方案核对](条文补录1401.lean#L52) · [第 18 条 · 并列四项任务](条文补录1101.lean#L78) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 21 条 · 责任转致核对](条文补录3301.lean#L12) · [22](忻州市亚高山草甸保护条例.lean#L11) · [第 23 条 · 条件许可行为](条文补录901.lean#L12) · [24](忻州市亚高山草甸保护条例.lean#L34) · [第 25 条 · 何时开始施行](条文补录001.lean#L48) |
| [忻州市人民代表大会常务委员会议事规则](原文/忻州市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [第 7 条 · 条件许可行为](条文补录901.lean#L25) · [第 8 条 · 过半数](条文补录101.lean#L24) · [第 9 条 · 制定编制主体](条文补录2201.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 12 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 13 条 · 及时办理](条文补录1201.lean#L13) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 16 条 · 可选决策程序](条文补录3101.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L12) · [22](忻州市人民代表大会常务委员会议事规则.lean#L11) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 26 条 · 可选办理方式](条文补录3101.lean#L54) · [第 27 条 · 可选行为记录](条文补录9901.lean#L12) · [第 28 条 · 可选行为记录](条文补录9901.lean#L31) · [第 29 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [31](忻州市人民代表大会常务委员会议事规则.lean#L31) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 33 条 · 按项核对审议与决定事项](条文补录9301.lean#L46) · [第 34 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 35 条 · 可选行为记录](条文补录9901.lean#L50) · [第 36 条 · 可选委托记录](条文补录9901.lean#L69) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 39 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 40 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 42 条 · 可选行为记录](条文补录9901.lean#L88) · [第 43 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 45 条 · 分句条件义务](条文补录601.lean#L66) · [第 46 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 47 条 · 办理程度核对](条文补录2501.lean#L39) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 49 条 · 组织实施主体](条文补录2201.lean#L38) · [第 50 条 · 决定审批主体](条文补录2201.lean#L51) · [第 51 条 · 修正案优先表决](条文补录18601.lean#L9) · [第 52 条 · 可选行为记录](条文补录9901.lean#L107) · [第 53 条 · 义务](行为规范001.lean#L16) · [第 54 条 · 过半数](条文补录101.lean#L37) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 56 条 · 登记备案要求](条文补录2401.lean#L11) · [第 57 条 · 何时开始施行](条文补录14201.lean#L31) |
| [忻州市人民代表大会议事规则](原文/忻州市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 3 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 6 条 · 可选决策程序](条文补录3101.lean#L96) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 8 条 · 比例下限](条文补录101.lean#L51) · [第 9 条 · 清单义务适用](条文补录2001.lean#L27) · [第 10 条 · 办理程度核对](条文补录2501.lean#L65) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [14](忻州市人民代表大会议事规则.lean#L54) · [第 15 条 · 过半数](条文补录101.lean#L66) · [第 16 条 · 比例下限](条文补录101.lean#L89) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 20 条 · 决定审批主体](条文补录2201.lean#L64) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 文件送达要求](条文补录2401.lean#L24) · [第 25 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L51) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [29](忻州市人民代表大会议事规则.lean#L11) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 34 条 · 阶段义务](条文补录501.lean#L41) · [第 35 条 · 局部规范选项与范围](条文补录21701.lean#L9) · [第 36 条 · 报告报送要求](条文补录2401.lean#L37) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 39 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 41 条 · 并列行为核对](条文补录2301.lean#L12) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 43 条 · 数量下限](条文补录101.lean#L107) · [第 44 条 · 两条可选路径核对](条文补录5301.lean#L11) · [45](忻州市人民代表大会议事规则.lean#L29) · [第 46 条 · 组织职责核对](条文补录2801.lean#L65) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 48 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 50 条 · 条件义务](条文补录401.lean#L54) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 52 条 · 登记备案要求](条文补录2401.lean#L50) · [第 53 条 · 条件许可行为](条文补录901.lean#L64) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 55 条 · 条件义务](条文补录401.lean#L67) · [第 56 条 · 条件义务](条文补录401.lean#L80) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 58 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 59 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 60 条 · 主体许可行为](条文补录901.lean#L77) · [第 61 条 · 条件义务](条文补录401.lean#L93) · [第 62 条 · 义务](行为规范001.lean#L23) · [第 63 条 · 分句条件义务](条文补录601.lean#L79) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 65 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 66 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 68 条 · 投票表决方式与适用事项](条文补录23101.lean#L8) · [第 69 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 70 条 · 分句条件义务](条文补录601.lean#L92) · [第 71 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 72 条 · 何时开始施行](条文补录14201.lean#L48) |
| [忻州市佛光寺文化景观保护条例](原文/忻州市佛光寺文化景观保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196af1c1171156d) | 32 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L71) · [5](忻州市佛光寺文化景观保护条例.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [9](忻州市佛光寺文化景观保护条例.lean#L36) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [第 12 条 · 义务](行为规范001.lean#L75) · [第 13 条 · 禁止行为](条文补录001.lean#L108) · [第 14 条 · 义务](行为规范001.lean#L79) · [第 15 条 · 义务](行为规范001.lean#L83) · [第 16 条 · 并列两项任务](条文补录1101.lean#L91) · [第 17 条 · 义务](行为规范001.lean#L87) · [第 18 条 · 义务](行为规范001.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L95) · [第 20 条 · 义务](行为规范001.lean#L99) · [第 21 条 · 义务](行为规范001.lean#L103) · [第 22 条 · 义务](行为规范001.lean#L107) · [第 23 条 · 义务](行为规范001.lean#L111) · [第 24 条 · 义务](行为规范001.lean#L115) · [第 25 条 · 义务](行为规范001.lean#L119) · [第 26 条 · 义务](行为规范001.lean#L123) · [第 27 条 · 义务](行为规范001.lean#L127) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [第 29 条 · 条件权利行使](条文补录901.lean#L90) · [第 30 条 · 责任转致核对](条文补录3301.lean#L40) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 32 条 · 何时开始施行](条文补录001.lean#L133) |
| [忻州市农村自建房屋管理条例](原文/忻州市农村自建房屋管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cacea01814765c09d2a34) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 6 条 · 规划方案核对](条文补录1401.lean#L117) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L91) · [8](忻州市农村自建房屋管理条例.lean#L11) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L54) · [10](忻州市农村自建房屋管理条例.lean#L54) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [12](忻州市农村自建房屋管理条例.lean#L68) · [第 13 条 · 层级履行核对](条文补录4701.lean#L88) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 事前履责分支核对](条文补录3701.lean#L68) · [18](忻州市农村自建房屋管理条例.lean#L26) · [第 19 条 · 加强工作](条文补录1701.lean#L25) · [20](忻州市农村自建房屋管理条例.lean#L82) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 责任转致核对](条文补录3301.lean#L54) · [第 24 条 · 何时开始施行](条文补录001.lean#L146) |
| [忻州市地方立法条例](原文/忻州市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 义务](行为规范001.lean#L134) · [第 12 条 · 义务](行为规范001.lean#L138) · [第 13 条 · 义务](行为规范001.lean#L142) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 15 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 16 条 · 可选委托记录](条文补录9901.lean#L126) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L104) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 22 条 · 文件送达要求](条文补录2401.lean#L63) · [第 23 条 · 主体许可行为](条文补录901.lean#L103) · [第 24 条 · 派员职责核对](条文补录2801.lean#L78) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 28 条 · 并列行为核对](条文补录2301.lean#L54) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 30 条 · 过半数](条文补录101.lean#L118) · [第 31 条 · 公告发布主体](条文补录2201.lean#L77) · [32](忻州市地方立法条例.lean#L53) · [第 33 条 · 条件许可行为](条文补录901.lean#L116) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 35 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 39 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 40 条 · 条件义务](条文补录401.lean#L119) · [第 41 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [42](忻州市地方立法条例.lean#L11) · [第 43 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 44 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 45 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 46 条 · 派员职责核对](条文补录2801.lean#L91) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 48 条 · 条件义务](条文补录401.lean#L132) · [第 49 条 · 会议议程入口核对](条文补录5101.lean#L96) · [50](忻州市地方立法条例.lean#L27) · [第 51 条 · 议程及表决前阶段核对](条文补录5101.lean#L110) · [第 52 条 · 会议议程入口核对](条文补录5101.lean#L124) · [第 53 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 54 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 55 条 · 过半数](条文补录101.lean#L131) · [第 56 条 · 主体许可行为](条文补录901.lean#L129) · [第 57 条 · 公告发布主体](条文补录2201.lean#L90) · [58](忻州市地方立法条例.lean#L67) · [第 59 条 · 并列行为核对](条文补录2301.lean#L68) · [第 60 条 · 期限余量](数值规则.lean#L40) · [第 61 条 · 及时办理](条文补录1201.lean#L26) · [第 62 条 · 条件义务](条文补录401.lean#L145) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 64 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 65 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 66 条 · 义务](行为规范001.lean#L146) · [第 67 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 68 条 · 任一情形](条文补录001.lean#L159) · [第 69 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 70 条 · 过半数](条文补录101.lean#L146) · [第 71 条 · 何时开始施行](条文补录14201.lean#L65) |
| [忻州市地热水资源保护条例](原文/忻州市地热水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882cee6d6c1011) | 31 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](忻州市地热水资源保护条例.lean#L11) · [第 5 条 · 并列原则核对](条文补录1401.lean#L130) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 7 条 · 职责分工事项](条文补录801.lean#L86) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 9 条 · 义务](行为规范001.lean#L153) · [第 10 条 · 禁止](行为规范001.lean#L157) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 层级履行核对](条文补录4701.lean#L103) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 义务](行为规范001.lean#L165) · [第 18 条 · 层级履行核对](条文补录4701.lean#L118) · [第 19 条 · 层级履行核对](条文补录4701.lean#L133) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 21 条 · 义务](行为规范001.lean#L169) · [第 22 条 · 条件义务](条文补录401.lean#L171) · [第 23 条 · 层级履行核对](条文补录4701.lean#L148) · [第 24 条 · 会同办理](条文补录1201.lean#L39) · [第 25 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 28 条 · 鼓励事项](条文补录1501.lean#L82) · [第 29 条 · 责任转致核对](条文补录3301.lean#L68) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 31 条 · 何时开始施行](条文补录001.lean#L174) |
| [忻州市家政服务条例](原文/忻州市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [3](忻州市家政服务条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 主体许可行为](条文补录901.lean#L142) · [第 7 条 · 义务](行为规范001.lean#L176) · [第 8 条 · 分项义务](条文补录301.lean#L107) · [第 9 条 · 禁止行为](条文补录001.lean#L187) · [第 10 条 · 全部条件](条文补录001.lean#L209) · [第 11 条 · 可选办理方式](条文补录3101.lean#L166) · [第 12 条 · 分项义务](条文补录301.lean#L128) · [第 13 条 · 禁止行为](条文补录001.lean#L226) · [第 14 条 · 任一情形](条文补录001.lean#L246) · [第 15 条 · 义务](行为规范001.lean#L180) · [第 16 条 · 行使条件与完整事项](条文补录2101.lean#L90) · [第 17 条 · 分项义务](条文补录301.lean#L151) · [第 18 条 · 禁止行为](条文补录001.lean#L265) · [第 19 条 · 任一情形](条文补录001.lean#L282) · [第 20 条 · 任一情形](条文补录001.lean#L298) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 23 条 · 义务](行为规范001.lean#L184) · [第 24 条 · 鼓励事项](条文补录1501.lean#L96) · [第 25 条 · 并列义务](条文补录401.lean#L184) · [第 26 条 · 责任转致核对](条文补录3301.lean#L82) · [第 27 条 · 罚款区间](数值规则.lean#L53) · [第 28 条 · 罚款上限](条文补录101.lean#L160) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 何时开始施行](条文补录001.lean#L315) |
| [忻州市户外广告设施和招牌设置管理条例](原文/忻州市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a839716b12783) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L156) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L191) · [第 7 条 · 义务](行为规范001.lean#L195) · [第 8 条 · 数量下限](条文补录101.lean#L171) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 11 条 · 任一情形](条文补录001.lean#L328) · [12](忻州市户外广告设施和招牌设置管理条例.lean#L11) · [第 13 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L197) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 义务接收对象核对](条文补录2901.lean#L82) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L66) · [第 19 条 · 工作日数余量](条文补录001.lean#L344) · [第 20 条 · 分句条件义务](条文补录601.lean#L131) · [第 21 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [22](忻州市户外广告设施和招牌设置管理条例.lean#L35) · [第 23 条 · 数量上限](条文补录101.lean#L182) · [第 24 条 · 数量上限](条文补录101.lean#L196) · [第 25 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 办理管理主体](条文补录2201.lean#L103) · [第 28 条 · 条件许可行为](条文补录901.lean#L155) · [第 29 条 · 数量上限](条文补录101.lean#L207) · [第 30 条 · 分句条件禁止](条文补录601.lean#L157) · [第 31 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 32 条 · 清单义务适用](条文补录2001.lean#L41) · [第 33 条 · 分项义务](条文补录301.lean#L170) · [第 34 条 · 及时办理](条文补录1201.lean#L52) · [第 35 条 · 工作日数余量](条文补录001.lean#L357) · [第 36 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 37 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 38 条 · 罚款上限](条文补录101.lean#L220) · [第 39 条 · 罚款区间](条文补录001.lean#L374) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L387) · [第 42 条 · 罚款区间](条文补录001.lean#L400) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 何时开始施行](条文补录001.lean#L413) |
| [忻州市有机旱作农业发展促进条例](原文/忻州市有机旱作农业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 义务](行为规范001.lean#L202) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L206) · [第 8 条 · 办理程度核对](条文补录2501.lean#L143) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 10 条 · 并列两项任务](条文补录1101.lean#L130) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L10) · [13](忻州市有机旱作农业发展促进条例.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 17 条 · 并列三项任务](条文补录1101.lean#L156) · [第 18 条 · 并列两项任务](条文补录1101.lean#L169) · [第 19 条 · 标准规范核对](条文补录1401.lean#L169) · [第 20 条 · 鼓励事项](条文补录1501.lean#L124) · [21](忻州市有机旱作农业发展促进条例.lean#L27) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 24 条 · 何时开始施行](条文补录001.lean#L426) |
| [忻州市机动车停车管理条例](原文/忻州市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L163) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 办理程度核对](条文补录2501.lean#L156) · [第 9 条 · 并列两项任务](条文补录1101.lean#L182) · [第 10 条 · 鼓励事项](条文补录1501.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L213) · [第 12 条 · 直接负责事项](条文补录801.lean#L146) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 16 条 · 层级履行核对](条文补录4701.lean#L178) · [第 17 条 · 义务](行为规范001.lean#L217) · [18](忻州市机动车停车管理条例.lean#L11) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L169) · [第 21 条 · 制定文件](条文补录1601.lean#L181) · [22](忻州市机动车停车管理条例.lean#L26) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 办理场合与履行记录](条文补录14802.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 29 条 · 何时开始施行](条文补录001.lean#L439) |
| [忻州市杂粮产业发展促进条例](原文/忻州市杂粮产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179caa8e71210b0) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L188) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 义务](行为规范001.lean#L224) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L77) · [7](忻州市杂粮产业发展促进条例.lean#L11) · [第 8 条 · 并列三项任务](条文补录1101.lean#L195) · [第 9 条 · 并列两项任务](条文补录1101.lean#L208) · [10](忻州市杂粮产业发展促进条例.lean#L27) · [第 11 条 · 义务](行为规范001.lean#L228) · [第 12 条 · 并列两项任务](条文补录1101.lean#L221) · [第 13 条 · 并列四项任务](条文补录1101.lean#L234) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L247) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 明示途径核对](条文补录2701.lean#L64) · [第 18 条 · 并列五项任务](条文补录1101.lean#L260) · [第 19 条 · 并列两项任务](条文补录1101.lean#L273) · [第 20 条 · 并列两项任务](条文补录1101.lean#L286) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 22 条 · 标准规范核对](条文补录1401.lean#L182) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 并列四项任务](条文补录1101.lean#L299) · [第 25 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 26 条 · 何时开始施行](条文补录001.lean#L452) |
| [忻州市法兰产业发展促进条例](原文/忻州市法兰产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196aee4f9d2410e) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L204) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L235) · [7](忻州市法兰产业发展促进条例.lean#L11) · [第 8 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 11 条 · 支持职责核对](条文补录2801.lean#L117) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 16 条 · 支持事项](条文补录1501.lean#L166) · [第 17 条 · 并列三项任务](条文补录1101.lean#L312) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L139) · [19](忻州市法兰产业发展促进条例.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 并列两项任务](条文补录1101.lean#L325) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 31 条 · 加强工作](条文补录1701.lean#L51) · [第 32 条 · 义务](行为规范001.lean#L239) · [第 33 条 · 何时开始施行](条文补录001.lean#L465) |
| [忻州市温泉康养产业发展促进条例](原文/忻州市温泉康养产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e82667c883490) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L221) · [3](忻州市温泉康养产业发展促进条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 并列四项任务](条文补录1101.lean#L338) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 义务](行为规范001.lean#L246) · [第 8 条 · 明确事项核对](条文补录3001.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L250) · [第 10 条 · 推进职责核对](条文补录2801.lean#L130) · [第 11 条 · 并列四项任务](条文补录1101.lean#L351) · [第 12 条 · 并列三项任务](条文补录1101.lean#L364) · [第 13 条 · 义务](行为规范001.lean#L254) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 15 条 · 义务](行为规范001.lean#L258) · [第 16 条 · 清单义务适用](条文补录2001.lean#L55) · [第 17 条 · 义务](行为规范001.lean#L262) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 19 条 · 义务与禁止](条文补录601.lean#L170) · [第 20 条 · 结合情形核对](条文补录2701.lean#L77) · [第 21 条 · 支持职责核对](条文补录2801.lean#L143) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L194) · [第 24 条 · 并列两项任务](条文补录1101.lean#L377) · [25](忻州市温泉康养产业发展促进条例.lean#L31) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 33 条 · 并列三项任务](条文补录1101.lean#L390) · [第 34 条 · 何时开始施行](条文补录001.lean#L478) |
| [忻州市电动车管理条例](原文/忻州市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196c397871105e9) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L237) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 社会公开](条文补录1201.lean#L65) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 10 条 · 鼓励事项](条文补录1501.lean#L208) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 鼓励事项](条文补录1501.lean#L222) · [第 13 条 · 日数余量](条文补录001.lean#L491) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 15 条 · 期限余量](数值规则.lean#L79) · [第 16 条 · 任一情形](条文补录001.lean#L505) · [第 17 条 · 日数余量](条文补录001.lean#L522) · [第 18 条 · 日数余量](条文补录001.lean#L538) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 21 条 · 义务](行为规范001.lean#L269) · [第 22 条 · 义务](行为规范001.lean#L273) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [24](忻州市电动车管理条例.lean#L11) · [第 25 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 26 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L11) · [27](忻州市电动车管理条例.lean#L26) · [第 28 条 · 年满周岁](条文补录101.lean#L234) · [第 29 条 · 禁止行为](条文补录001.lean#L551) · [第 30 条 · 禁止行为](条文补录001.lean#L574) · [第 31 条 · 年满周岁](条文补录101.lean#L252) · [第 32 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 33 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 35 条 · 义务与禁止](条文补录601.lean#L183) · [第 36 条 · 分项禁止](条文补录301.lean#L253) · [第 37 条 · 分句条件义务](条文补录601.lean#L196) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 39 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 协同原则与两端核对](条文补录14804.lean#L11) · [第 41 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 46 条 · 责令事项核对](条文补录2601.lean#L26) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 48 条 · 何时开始施行](条文补录001.lean#L593) |
| [忻州市社区医疗服务促进条例](原文/忻州市社区医疗服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce5eeee864d2) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](忻州市社区医疗服务促进条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 7 条 · 鼓励事项](条文补录1501.lean#L236) · [第 8 条 · 明确事项核对](条文补录3001.lean#L64) · [9](忻州市社区医疗服务促进条例.lean#L36) · [第 10 条 · 义务](行为规范001.lean#L280) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 12 条 · 义务](行为规范001.lean#L284) · [第 13 条 · 义务](行为规范001.lean#L288) · [第 14 条 · 义务](行为规范001.lean#L292) · [第 15 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 16 条 · 义务](行为规范001.lean#L296) · [第 17 条 · 义务](行为规范001.lean#L300) · [第 18 条 · 并列三项任务](条文补录1101.lean#L403) · [第 19 条 · 并列三项任务](条文补录1101.lean#L416) · [第 20 条 · 并列两项任务](条文补录1101.lean#L429) · [第 21 条 · 并列两项任务](条文补录1101.lean#L442) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 23 条 · 组织及个人监督权核对](条文补录4001.lean#L41) · [第 24 条 · 责任转致核对](条文补录3301.lean#L110) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 26 条 · 何时开始施行](条文补录001.lean#L606) |
| [忻州市节约用水条例](原文/忻州市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882cf0ef2d3f20) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [6](忻州市节约用水条例.lean#L11) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 10 条 · 办理程度核对](条文补录2501.lean#L182) · [11](忻州市节约用水条例.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L307) · [第 13 条 · 义务](行为规范001.lean#L311) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 17 条 · 义务](行为规范001.lean#L315) · [第 18 条 · 加强工作](条文补录1701.lean#L77) · [第 19 条 · 义务](行为规范001.lean#L319) · [第 20 条 · 办理程度核对](条文补录2501.lean#L195) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 23 条 · 行动优先性核对](条文补录2501.lean#L208) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L221) · [第 25 条 · 责任转致核对](条文补录3301.lean#L124) · [第 26 条 · 罚款区间](条文补录001.lean#L619) · [第 27 条 · 罚款区间](数值规则.lean#L92) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 29 条 · 何时开始施行](条文补录001.lean#L632) |
| [忻州市长城保护条例](原文/忻州市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801781f371d463848) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L326) · [第 6 条 · 决定审批主体](条文补录2201.lean#L116) · [第 7 条 · 机构身份与职责记录](条文补录14803.lean#L10) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 9 条 · 鼓励事项](条文补录1501.lean#L250) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 11 条 · 鼓励事项](条文补录1501.lean#L264) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 13 条 · 普遍禁止](条文补录701.lean#L66) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 15 条 · 原列首项的适用要件与按项核对列明范围](条文补录21901.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [17](忻州市长城保护条例.lean#L11) · [第 18 条 · 普遍禁止](条文补录701.lean#L79) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 立即办理](条文补录1201.lean#L104) · [第 22 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 23 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L83) · [第 25 条 · 并列主体禁令核对](条文补录5401.lean#L25) · [26](忻州市长城保护条例.lean#L29) · [第 27 条 · 并列原则核对](条文补录1401.lean#L221) · [第 28 条 · 层级履行核对](条文补录4701.lean#L193) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 30 条 · 加强工作](条文补录1701.lean#L103) · [第 31 条 · 罚款区间](数值规则.lean#L105) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 33 条 · 责任转致核对](条文补录3301.lean#L138) · [第 34 条 · 何时开始施行](条文补录14201.lean#L82) |
| [忻州市静乐汾河川国家湿地公园保护条例](原文/忻州市静乐汾河川国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c772e984e3f9d) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 并列行为核对](条文补录2301.lean#L82) · [第 3 条 · 并列原则核对](条文补录1401.lean#L234) · [第 4 条 · 义务](行为规范001.lean#L333) · [第 5 条 · 义务](行为规范001.lean#L337) · [第 6 条 · 义务](行为规范001.lean#L341) · [第 7 条 · 组织及个人监督权核对](条文补录4001.lean#L71) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 9 条 · 义务](行为规范001.lean#L345) · [第 10 条 · 明确事项核对](条文补录3001.lean#L77) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 规划方案核对](条文补录1401.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L349) · [第 14 条 · 义务](行为规范001.lean#L353) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 16 条 · 义务](行为规范001.lean#L357) · [17](忻州市静乐汾河川国家湿地公园保护条例.lean#L11) · [第 18 条 · 编制文件](条文补录1601.lean#L350) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 20 条 · 规划方案核对](条文补录1401.lean#L260) · [21](忻州市静乐汾河川国家湿地公园保护条例.lean#L26) · [第 22 条 · 并列行为核对](条文补录2301.lean#L96) · [第 23 条 · 并列行为核对](条文补录2301.lean#L110) · [第 24 条 · 责任转致核对](条文补录3301.lean#L152) · [第 25 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L645) |
| [忻州市食品小作坊小经营店和小摊点服务促进条例](原文/忻州市食品小作坊小经营店和小摊点服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8244a6691f72) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L276) · [第 3 条 · 并列原则核对](条文补录1401.lean#L273) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L80) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 明示途径核对](条文补录2701.lean#L90) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 8 条 · 并列公开核对](条文补录2301.lean#L124) · [9](忻州市食品小作坊小经营店和小摊点服务促进条例.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 12 条 · 鼓励事项](条文补录1501.lean#L278) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 15 条 · 鼓励事项](条文补录1501.lean#L292) · [第 16 条 · 主体许可行为](条文补录901.lean#L168) · [第 17 条 · 分项义务](条文补录301.lean#L295) · [第 18 条 · 并列义务](条文补录401.lean#L249) · [19](忻州市食品小作坊小经营店和小摊点服务促进条例.lean#L26) · [第 20 条 · 行使条件与完整事项](条文补录2101.lean#L129) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L195) · [22](施行日期.lean#L1) |
| [忻州市黄酒产业发展促进条例](原文/忻州市黄酒产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b6e310267c5) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L286) · [第 5 条 · 义务](行为规范001.lean#L364) · [第 6 条 · 义务](行为规范001.lean#L368) · [第 7 条 · 并列两项任务](条文补录1101.lean#L455) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [9](忻州市黄酒产业发展促进条例.lean#L11) · [第 10 条 · 并列两项任务](条文补录1101.lean#L468) · [11](忻州市黄酒产业发展促进条例.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 14 条 · 支持职责核对](条文补录2801.lean#L169) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 并列四项任务](条文补录1101.lean#L481) · [第 19 条 · 支持职责核对](条文补录2801.lean#L182) · [第 20 条 · 义务](行为规范001.lean#L372) · [第 21 条 · 标准规范核对](条文补录1401.lean#L299) · [第 22 条 · 义务](行为规范001.lean#L376) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 25 条 · 并列四项任务](条文补录1101.lean#L494) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 27 条 · 何时开始施行](条文补录001.lean#L658) |
| [忻州市代县历史文化名城保护条例](原文/忻州市代县历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L57) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L48) · [第 6 条 · 义务](行为规范001.lean#L52) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L56) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L60) · [第 15 条 · 规划方案核对](条文补录1401.lean#L78) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 规定要求核对](条文补录1401.lean#L91) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 禁止行为](条文补录001.lean#L61) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 25 条 · 罚款区间](数值规则.lean#L27) · [第 26 条 · 罚款区间](条文补录001.lean#L82) · [第 27 条 · 义务](行为规范001.lean#L64) · [第 28 条 · 何时开始施行](条文补录001.lean#L95) |
| [忻州市住宅物业管理条例](原文/忻州市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f27aa960b1097) | 待核 | [原文第 45 行](原文/忻州市住宅物业管理条例.md?plain=1#L45) · [节选 · 行为要求](条文节选.lean#L8) |
| [忻州市养犬管理条例](原文/忻州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016998db85de68db) | 待核 | [原文第 151 行](原文/忻州市养犬管理条例.md?plain=1#L151) · [节选 · 原文所列起始日期](条文节选.lean#L33) |
| [忻州市大气污染防治条例](原文/忻州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747aef1f3112e6) | 待核 | [原文第 46 行](原文/忻州市大气污染防治条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L52) |
| [忻州市文明行为促进条例](原文/忻州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe53a696475d) | 待核 | [原文第 27 行](原文/忻州市文明行为促进条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L72) |
| [忻州市滹沱河流域生态修复与保护条例](原文/忻州市滹沱河流域生态修复与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e008b0fb9059a) | 待核 | [原文第 98 行](原文/忻州市滹沱河流域生态修复与保护条例.md?plain=1#L98) · [节选 · 禁止](条文节选.lean#L92) |
| [忻州市电梯安全管理条例](原文/忻州市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dfcbc07d10512) | 待核 | [原文第 129 行](原文/忻州市电梯安全管理条例.md?plain=1#L129) · [节选 · 禁止](条文节选.lean#L117) |

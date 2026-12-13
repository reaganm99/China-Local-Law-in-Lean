# 哈密市地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 430 / 430 个可计条号，其中 418 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [哈密市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f)

索引公布日 2019-10-11，施行日 2020-01-01。

> 第十三条　机关、团体、企事业单位的办公场所、医院诊疗区、学校教学区、学生宿舍、单位集体宿舍、幼儿园、住宅楼地下室公共区域以及住宅小区共用区域禁止养犬。

[第 13 条 · 禁养场所列举 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养场所列举。机关等单位办公场所、医院诊疗区及条文列举的教育、住宿和共有区域禁止养犬。 -/
inductive DogKeepingSite where
  | office | clinicalArea | teachingArea | studentDormitory | collectiveDormitory
  | kindergarten | sharedResidentialBasement | sharedResidentialArea | other

def dogKeepingProhibitedHere : DogKeepingSite → Bool
  | .other => false
  | _ => true

theorem sharedResidentialAreaListed :
    dogKeepingProhibitedHere .sharedResidentialArea = true := by decide

example : dogKeepingProhibitedHere .studentDormitory = true := by decide
example : dogKeepingProhibitedHere .other = false := by decide
```

</details>

> 第十四条　饲养犬只实行狂犬病强制免疫制度。
> 养犬人应当定期携带犬只到农业农村部门所属的动物疫病预防控制机构或者其依法确定的动物诊疗机构进行狂犬病免疫接种和药物驱虫，取得犬只免疫证明。
> 初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每年免疫一次；其他疫病的免疫按照有关规定处理。
> 犬类免疫证明应当有犬只的照片，并载明犬只品种、体高、体长、体重、毛色和免疫情况。

[第 14 条 · 证明文件记载项目 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明文件记载项目。犬只免疫证明须含犬只照片，并载明品种、体高、体长、体重、毛色及免疫情况。 -/
def certificateComplete
    (photo breed height length weight coat immunizationRecord : Bool) : Bool :=
  photo && breed && height && length && weight && coat && immunizationRecord

theorem certificateRequiresPhoto (breed height length weight coat record : Bool) :
    certificateComplete false breed height length weight coat record = false := by
  rfl

example : certificateComplete true true true true true true true = true := by decide
example : certificateComplete true true true true false true true = false := by decide
```

</details>

> 第二十六条　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守公共秩序，不得损害他人的合法权益，不得破坏环境卫生和公共设施。

[第 26 条 · 养犬人的公共卫生及设施义务 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人的公共卫生及设施义务。养犬人不得破坏环境卫生或公共设施。 -/
def preservesEnvironmentAndFacilities (harmsSanitation damagesFacilities : Bool) : Bool :=
  !harmsSanitation && !damagesFacilities

theorem facilityDamageViolatesDuty (harmsSanitation : Bool) :
    preservesEnvironmentAndFacilities harmsSanitation true = false := by
  cases harmsSanitation <;> decide

example : preservesEnvironmentAndFacilities false false = true := by decide
example : preservesEnvironmentAndFacilities true false = false := by decide
```

</details>

> 第三十七条　发生狂犬病疫情的，区（县）人民政府应当根据疫情划定疫点、疫区，并依法采取紧急防治措施，养犬人应当予以配合。

[第 37 条 · 区县人民政府疫情划定职责 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县人民政府疫情划定职责。发生条文所定疫情时，区县人民政府根据疫情划定疫点、疫区。 -/
def designationDutyMet (specifiedOutbreak siteDesignated areaDesignated : Bool) : Bool :=
  !specifiedOutbreak || (siteDesignated && areaDesignated)

theorem bothDesignationsRequired : designationDutyMet true true false = false := by decide

example : designationDutyMet true true true = true := by decide
example : designationDutyMet true false true = false := by decide
```

</details>

> 第四十六条　违反本条例第二十八条规定的，由公安机关责令改正，拒不改正，被投诉三次以上的，对个人处五百元罚款，对单位处二千元罚款；情节严重，构成治安管理处罚行为的，依法给予治安管理处罚。

[第 46 条 · 违反第二十八条的普通罚款档 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十八条的普通罚款档。违反第二十八条、拒不改正且投诉达三次时，对个人罚五百元，对单位罚二千元。 -/
def ordinaryFine (violatesArt28 refusesCorrection organization : Bool) (complaints : Nat) : Nat :=
  if violatesArt28 && refusesCorrection && decide (3 ≤ complaints) then
    if organization then 2000 else 500
  else 0

theorem threeComplaintsReachOrganizationThreshold :
    ordinaryFine true true true 3 = 2000 := by decide

example : ordinaryFine true true false 3 = 500 := by decide
example : ordinaryFine true true false 2 = 0 := by decide
example : ordinaryFine true false true 3 = 0 := by decide
```

</details>

> 第五十条　对流浪猫的捕捉、收容、防疫、处置等参照本条例执行。

[第 50 条 · 流浪猫的参照执行 · 查看 Lean 形式化](哈密市养犬管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流浪猫的参照执行。流浪猫的捕捉、收容和处置等事项参照本条例。 -/
inductive CatProcedure where
  | capture | shelter | disposition | other

def listedProcedureUsesOrdinance (strayCat : Bool) : CatProcedure → Bool
  | .capture | .shelter | .disposition => strayCat
  | .other => false

theorem strayCatShelteringCovered : listedProcedureUsesOrdinance true .shelter = true := by decide

example : listedProcedureUsesOrdinance true .capture = true := by decide
example : listedProcedureUsesOrdinance false .disposition = false := by decide
```

</details>

### [哈密市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c)

索引公布日 2025-06-23，施行日 2025-06-23。

> 第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动，适用本条例。

[第 2 条 · 适用主体和活动 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用主体和活动。条例适用于市人大或其常委会开展地方性法规制定、修改、废止、解释及相关活动。 -/
def localLegislationScope (isCongressOrCommittee concernsLocalLegislation : Bool) : Bool :=
  isCongressOrCommittee && concernsLocalLegislation

theorem localLegislationScope_requires_both (isCongressOrCommittee concernsLocalLegislation : Bool) :
    localLegislationScope isCongressOrCommittee concernsLocalLegislation = true ↔ isCongressOrCommittee = true ∧ concernsLocalLegislation = true := by
  cases isCongressOrCommittee <;> cases concernsLocalLegislation <;> decide

example : localLegislationScope true true = true := by decide
example : localLegislationScope true false = false := by decide
example : localLegislationScope false true = false := by decide
```

</details>

> 第十二条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。

[第 12 条 · 闭会期间部分补充和修改 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间部分补充和修改。常委会可在市人大闭会期间部分补充或者修改市人大制定的地方性法规，且不得同其基本原则相抵触。 -/
def amendmentPermitted (inRecess isPartial conflictsWithPrinciples : Bool) : Bool :=
  inRecess && isPartial && !conflictsWithPrinciples

theorem amendment_conflict_precludes_permission (inRecess isPartial : Bool) : amendmentPermitted inRecess isPartial true = false := by
  cases inRecess <;> cases isPartial <;> decide

example : amendmentPermitted true true false = true := by decide
example : amendmentPermitted true true true = false := by decide
example : amendmentPermitted false true false = false := by decide
```

</details>

> 第十三条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与其他设区的市、自治州协同制定地方性法规，在本行政区域或者有关区域内实施。

[第 13 条 · 跨区域协同制定条件 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨区域协同制定条件。区域协调发展有需要时可与其他设区的市或自治州协同制定地方性法规。 -/
def coordinatedLegislationAvailable (neededForRegionalCoordination partnerIsQualified : Bool) : Bool :=
  neededForRegionalCoordination && partnerIsQualified

theorem coordinatedLegislationAvailable_requires_both (neededForRegionalCoordination partnerIsQualified : Bool) :
    coordinatedLegislationAvailable neededForRegionalCoordination partnerIsQualified = true ↔ neededForRegionalCoordination = true ∧ partnerIsQualified = true := by
  cases neededForRegionalCoordination <;> cases partnerIsQualified <;> decide

example : coordinatedLegislationAvailable true true = true := by decide
example : coordinatedLegislationAvailable true false = false := by decide
example : coordinatedLegislationAvailable false true = false := by decide
```

</details>

> 第十四条　常务委员会通过立法规划和年度立法计划等方式，加强对本市立法工作的统筹安排，提高立法的及时性、针对性、系统性。

[第 14 条 · 两类明示的统筹方式 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类明示的统筹方式。立法规划和年度立法计划均属于常委会统筹立法工作的明示方式。 -/
inductive PlanningMethod where
  | legislativeProgram
  | annualPlan
  | other

def listedPlanningMethod : PlanningMethod → Bool
  | .legislativeProgram | .annualPlan => true
  | .other => false

theorem annual_plan_is_listed : listedPlanningMethod .annualPlan = true := rfl

example : listedPlanningMethod .legislativeProgram = true := by decide
example : listedPlanningMethod .other = false := by decide
```

</details>

> 第十五条　常务委员会每届任期的第一年编制本届立法规划；每年的九月编制下一年度立法计划。

[第 15 条 · 编制时点 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制时点。届任期首年编制本届立法规划，每年九月编制下一年度立法计划。 -/
def legislativeProgramDue (termYear : Nat) : Bool := termYear == 1

def nextAnnualPlanDue (month : Nat) : Bool := month == 9

theorem september_requires_annual_plan : nextAnnualPlanDue 9 = true := rfl

example : legislativeProgramDue 1 = true := by decide
example : legislativeProgramDue 2 = false := by decide
example : nextAnnualPlanDue 8 = false := by decide
```

</details>

> 第五十一条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 51 条 · 解释效力 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解释效力。市人大常委会的地方性法规解释与该类法规具有同等效力。 -/
inductive LocalInstrument where
  | regulation
  | committeeInterpretation
  | draft

def hasRegulationEffect : LocalInstrument → Bool
  | .regulation | .committeeInterpretation => true
  | .draft => false

theorem committee_interpretation_has_same_effect : hasRegulationEffect .committeeInterpretation = hasRegulationEffect .regulation := rfl

example : hasRegulationEffect .committeeInterpretation = true := by decide
example : hasRegulationEffect .draft = false := by decide
```

</details>

> 第五十九条　交付市人民代表大会或者常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团决定是否列入会议议程，或者由主任会议决定是否提请常务委员会会议审议；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 59 条 · 未通过法规案的重新提出及审议机关 · 查看 Lean 形式化](哈密市制定地方性法规条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过法规案的重新提出及审议机关。法规案经全体会议表决未通过且提案人认为必须制定时，可按规定程序重新提出。市人大未通过的法规案须提请市人大审议决定。 -/
def mayReintroduceBill (failedPlenaryVote proponentDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proponentDeemsNecessary

def mustSubmitAgainToCongress (congressRejected proponentDeemsNecessary : Bool) : Bool :=
  mayReintroduceBill congressRejected proponentDeemsNecessary

theorem reintroduced_congress_bill_returns_to_congress (proponentDeemsNecessary : Bool) :
    mustSubmitAgainToCongress true proponentDeemsNecessary = true ↔
      proponentDeemsNecessary = true := by
  cases proponentDeemsNecessary <;> decide

example : mayReintroduceBill true true = true := by decide
example : mayReintroduceBill true false = false := by decide
example : mustSubmitAgainToCongress false true = false := by decide
```

</details>

### [哈密市历史文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82)

索引公布日 2025-08-13，施行日 2025-08-13。

> 第三条　历史文化遗产保护工作坚持中国共产党的领导，坚持以社会主义核心价值观为引领，贯彻保护为主、抢救第一、合理利用、传承发展、加强管理的方针，实行政府主导、统筹规划、社会参与，正确处理经济建设、社会发展和历史文化遗产保护的关系。

[第 3 条 · 保护工作实施原则 · 查看 Lean 形式化](哈密市历史文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护工作实施原则。政府主导、统筹规划、社会参与并列。 -/
def implementsProtectionPrinciples (governmentLed planned publicParticipation : Bool) : Bool :=
  governmentLed && planned && publicParticipation

theorem missingPublicParticipation (governmentLed planned : Bool) :
    implementsProtectionPrinciples governmentLed planned false = false := by
  cases governmentLed <;> cases planned <;> decide

example : implementsProtectionPrinciples true true true = true := by decide
example : implementsProtectionPrinciples true true false = false := by decide
```

</details>

### [哈密市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6)

索引公布日 2025-12-12，施行日 2026-01-01。

> 第六条　房屋等建筑物（构筑物）所有权人、土地使用权人以及承担城市公共空间和设施建设管理责任的单位等作为物业权利人，依法开展城市更新活动。

[第 6 条 · 列举的物业权利人 · 查看 Lean 形式化](哈密市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的物业权利人。建筑物或构筑物所有权、土地使用权、公共空间和设施建设管理责任均可构成本条列举的主体资格。 -/
def expresslyListedHolder (buildingOwner landUser publicFacilityDuty : Bool) : Bool :=
  buildingOwner || landUser || publicFacilityDuty

theorem landUseHolderListed (buildingOwner publicFacilityDuty : Bool) :
    expresslyListedHolder buildingOwner true publicFacilityDuty = true := by
  cases buildingOwner <;> cases publicFacilityDuty <;> decide

example : expresslyListedHolder false false true = true := by decide
example : expresslyListedHolder false false false = false := by decide
```

</details>

> 第三十七条　本条例自2026年1月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [哈密市戈壁生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd)

索引公布日 2024-12-11，施行日 2025-03-01。

> 第一条　为了加强戈壁生态环境保护，维护生态平衡，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国防沙治沙法》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的生态保护 · 查看 Lean 形式化](哈密市戈壁生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的生态保护。加强戈壁生态环境保护并维护生态平衡。 -/
def gobiEcologyObjectives (protectsGobi maintainsEcologicalBalance : Bool) : Bool :=
  protectsGobi && maintainsEcologicalBalance

theorem gobiEcologyObjectives_requires_both (protectsGobi maintainsEcologicalBalance : Bool) :
    gobiEcologyObjectives protectsGobi maintainsEcologicalBalance = true ↔ protectsGobi = true ∧ maintainsEcologicalBalance = true := by
  cases protectsGobi <;> cases maintainsEcologicalBalance <;> decide

example : gobiEcologyObjectives true true = true := by decide
example : gobiEcologyObjectives true false = false := by decide
example : gobiEcologyObjectives false true = false := by decide
```

</details>

> 第十七条　市、区（县）人民政府应当组织有关部门采取措施加强戈壁生物多样性保护，对珍稀濒危物种及其生境进行重点保护，并开展对外来入侵物种的调查、监测、预警、控制、评估及清除等工作。

[第 17 条 · 政府组织职责 · 查看 Lean 形式化](哈密市戈壁生态环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府组织职责。市或区县政府应组织有关部门推进戈壁生物多样性保护。 -/
def gobiProtectionCoordination (isCityOrCountyGovernment organizesDepartments : Bool) : Bool :=
  isCityOrCountyGovernment && organizesDepartments

theorem gobiProtectionCoordination_requires_both (isCityOrCountyGovernment organizesDepartments : Bool) :
    gobiProtectionCoordination isCityOrCountyGovernment organizesDepartments = true ↔ isCityOrCountyGovernment = true ∧ organizesDepartments = true := by
  cases isCityOrCountyGovernment <;> cases organizesDepartments <;> decide

example : gobiProtectionCoordination true true = true := by decide
example : gobiProtectionCoordination true false = false := by decide
example : gobiProtectionCoordination false true = false := by decide
```

</details>

### [哈密市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027)

索引公布日 2020-10-21，施行日 2020-11-01。

> 第二条　本市行政区域内文明行为的规范、管理与促进工作，适用于本条例。

[第 2 条 · 条例适用范围 · 查看 Lean 形式化](哈密市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用范围。本市行政区域内有关文明行为的规范、管理和促进工作适用本条例。 -/
def civilityRegulationApplies (withinCity concernsCivilityWork : Bool) : Bool :=
  withinCity && concernsCivilityWork

theorem civilityRegulationApplies_requires_both (withinCity concernsCivilityWork : Bool) :
    civilityRegulationApplies withinCity concernsCivilityWork = true ↔ withinCity = true ∧ concernsCivilityWork = true := by
  cases withinCity <;> cases concernsCivilityWork <;> decide

example : civilityRegulationApplies true true = true := by decide
example : civilityRegulationApplies true false = false := by decide
example : civilityRegulationApplies false true = false := by decide
```

</details>

> 第五条　市、区（县）精神文明建设指导委员会统筹推进本区域内的文明行为促进工作。
> 市、区（县）精神文明建设工作机构具体负责本区域内文明行为促进工作的指导协调和监督检查。

[第 5 条 · 指导委员会和工作机构分工 · 查看 Lean 形式化](哈密市文明行为促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指导委员会和工作机构分工。指导委员会统筹推进。工作机构具体负责指导协调和监督检查。 -/
inductive CivilityTask where
  | overallPromotion
  | guidanceAndCoordination
  | supervisionAndInspection

def assignedToOffice : CivilityTask → Bool
  | .guidanceAndCoordination | .supervisionAndInspection => true
  | .overallPromotion => false

theorem office_handles_supervision : assignedToOffice .supervisionAndInspection = true := rfl

example : assignedToOffice .guidanceAndCoordination = true := by decide
example : assignedToOffice .overallPromotion = false := by decide
```

</details>

> 第十五条　公民应当文明健康生活，自觉遵守下列规定：
> （一）文明用餐，厉行节约、反对浪费，推行分餐制、使用公筷公勺；
> （二）革除滥食野生动物陋习，不得买卖、食用法律法规禁止交易、食用的野生动物及其制品；
> （三）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （四）坚持简约适度、绿色低碳的生活方式，合理消费，节约资源，分类投放垃圾；
> （五）移风易俗，节俭办理节庆、婚丧嫁娶、祭扫等事宜；
> （六）饲养宠物，不得污染环境，不得干扰他人生活。

[第 15 条 · 第四项中的节约资源和分类投放 · 查看 Lean 形式化](哈密市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项中的节约资源和分类投放。文明健康生活规范包括节约资源并分类投放垃圾。 -/
def resourceAndWastePractices (conservesResources sortsWaste : Bool) : Bool :=
  conservesResources && sortsWaste

theorem resourceAndWastePractices_requires_both (conservesResources sortsWaste : Bool) :
    resourceAndWastePractices conservesResources sortsWaste = true ↔ conservesResources = true ∧ sortsWaste = true := by
  cases conservesResources <;> cases sortsWaste <;> decide

example : resourceAndWastePractices true true = true := by decide
example : resourceAndWastePractices true false = false := by decide
example : resourceAndWastePractices false true = false := by decide
```

</details>

> 第二十一条　鼓励无偿献血和自愿捐献造血干细胞、遗体、人体器官（组织）的行为。

[第 21 条 · 倡导事项的明示范围 · 查看 Lean 形式化](哈密市文明行为促进条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 倡导事项的明示范围。献血核对无偿条件，其他三类捐献核对自愿条件。仅判断是否落入本条鼓励范围。 -/
inductive DonationKind where
  | blood | stemCells | body | organsOrTissues | unlisted

def encouragedDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .stemCells | .body | .organsOrTissues => voluntary
  | .unlisted => false

theorem voluntaryDonationEncouraged (u : Bool) :
    encouragedDonation .organsOrTissues u true = true := rfl
example : encouragedDonation .blood true true = true := rfl
example : encouragedDonation .blood false true = false := rfl
example : encouragedDonation .body true false = false := rfl
```

</details>

### [哈密市水资源保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6)

索引公布日 2019-12-20，施行日 2020-01-01。

> 第二十五条　市、区（县）水行政部门对取用水总量达到或者超过总量控制指标的区域，暂停审批新增取水项目；对取用水总量接近控制指标的区域，限制审批新增取水项目。

[第 25 条 · 市、区（县）水行政部门审批新增取水项目 · 查看 Lean 形式化](哈密市水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区（县）水行政部门审批新增取水项目。区域取用水总量达到或者超过总量控制指标时暂停审批。低于指标但已认定接近指标时限制审批。接近指标的认定作为输入。 -/
inductive NewWithdrawalApprovalRule where
  | suspendApproval
  | restrictApproval
  | noMeasureUnderArticle25
  deriving DecidableEq

def newWithdrawalApprovalRule (total limit : Nat) (nearLimit : Bool) :
    NewWithdrawalApprovalRule :=
  if limit ≤ total then .suspendApproval
  else if nearLimit then .restrictApproval
  else .noMeasureUnderArticle25

theorem approvalSuspendedAtOrAboveLimit (total limit : Nat) (nearLimit : Bool)
    (atOrAbove : limit ≤ total) :
    newWithdrawalApprovalRule total limit nearLimit = .suspendApproval := by
  simp [newWithdrawalApprovalRule, atOrAbove]

example : newWithdrawalApprovalRule 100 100 false = .suspendApproval := by decide
example : newWithdrawalApprovalRule 101 100 true = .suspendApproval := by decide
example : newWithdrawalApprovalRule 99 100 true = .restrictApproval := by decide
example : newWithdrawalApprovalRule 60 100 false ≠ .suspendApproval := by decide
```

</details>

### [哈密市百里风区公路极端天气防范应对规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6)

索引公布日 2025-10-29，施行日 2025-12-01。

> 第七条　哈密市人民政府与吐鲁番市人民政府签订百里风区公路极端天气协同应对合作协议，明确在监测预警、应急处置、资源调配等方面的职责分工与合作流程，定期召开联席会议，共同研究解决跨区域应对中的重大问题。

[第 7 条 · 跨市协调程序 · 查看 Lean 形式化](哈密市百里风区公路极端天气防范应对规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市协调程序。两市政府签订合作协议并定期召开联席会议。 -/
def jointCoordinationComplete (agreementSigned regularMeetings : Bool) : Bool :=
  agreementSigned && regularMeetings

theorem agreementAloneInsufficient :
    jointCoordinationComplete true false = false := by decide

example : jointCoordinationComplete true true = true := by decide
example : jointCoordinationComplete false true = false := by decide
```

</details>

> 第八条　设立哈密—吐鲁番百里风区公路极端天气防范应对联合指挥机构，由哈密市人民政府与吐鲁番市人民政府分管副市长共同担任指挥长；指挥机构办公室设在市公安机关，负责日常联络和应急处置协调。

[第 8 条 · 联合指挥机构领导任职 · 查看 Lean 形式化](哈密市百里风区公路极端天气防范应对规定.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合指挥机构领导任职。哈密、吐鲁番两市政府分管副市长共同担任指挥长。 -/
def jointCommandStaffed (hamiDeputy turpanDeputy : Bool) : Bool :=
  hamiDeputy && turpanDeputy

theorem requiresTurpanCoCommander (hamiDeputy : Bool) :
    jointCommandStaffed hamiDeputy false = false := by
  cases hamiDeputy <;> decide

example : jointCommandStaffed true true = true := by decide
example : jointCommandStaffed false true = false := by decide
```

</details>

### [哈密河国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92)

索引公布日 2024-12-11，施行日 2025-01-01。

> 第一条　为了加强哈密河国家湿地公园的保护，维护湿地生态功能和生物多样性，促进湿地资源可持续利用，统筹生产、生活、生态空间布局，建设人与自然和谐相处、共生共荣的宜居城市，根据《中华人民共和国湿地保护法》等法律法规，结合实际，制定本条例。

[第 1 条 · 立法目的中的湿地保护 · 查看 Lean 形式化](哈密河国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的湿地保护。加强湿地公园保护并维护湿地生态功能。 -/
def wetlandEcologyObjectives (protectsPark maintainsWetlandFunction : Bool) : Bool :=
  protectsPark && maintainsWetlandFunction

theorem wetlandEcologyObjectives_requires_both (protectsPark maintainsWetlandFunction : Bool) :
    wetlandEcologyObjectives protectsPark maintainsWetlandFunction = true ↔ protectsPark = true ∧ maintainsWetlandFunction = true := by
  cases protectsPark <;> cases maintainsWetlandFunction <;> decide

example : wetlandEcologyObjectives true true = true := by decide
example : wetlandEcologyObjectives true false = false := by decide
example : wetlandEcologyObjectives false true = false := by decide
```

</details>

> 第三条　哈密河国家湿地公园（以下简称湿地公园）保护应当坚持保护优先、科学规划、社会参与、合理利用、可持续发展的原则。

[第 3 条 · 保护优先和科学规划 · 查看 Lean 形式化](哈密河国家湿地公园保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护优先和科学规划。保护措施应坚持保护优先和科学规划。 -/
def wetlandPlanningPrinciples (prioritizesProtection usesScientificPlanning : Bool) : Bool :=
  prioritizesProtection && usesScientificPlanning

theorem wetlandPlanningPrinciples_requires_both (prioritizesProtection usesScientificPlanning : Bool) :
    wetlandPlanningPrinciples prioritizesProtection usesScientificPlanning = true ↔ prioritizesProtection = true ∧ usesScientificPlanning = true := by
  cases prioritizesProtection <;> cases usesScientificPlanning <;> decide

example : wetlandPlanningPrinciples true true = true := by decide
example : wetlandPlanningPrinciples true false = false := by decide
example : wetlandPlanningPrinciples false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [哈密市养犬管理条例](原文/哈密市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 主体许可行为](条文补录901.lean#L12) · [第 7 条 · 明示途径核对](条文补录2701.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 工作日数余量](条文补录001.lean#L14) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [13](哈密市养犬管理条例.lean#L11) · [14](哈密市养犬管理条例.lean#L30) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 期限余量](数值规则.lean#L11) · [第 17 条 · 全部条件](条文补录001.lean#L28) · [第 18 条 · 全部条件](条文补录001.lean#L44) · [第 19 条 · 分项义务](条文补录301.lean#L14) · [第 20 条 · 分项义务](条文补录301.lean#L32) · [第 21 条 · 工作日数余量](条文补录001.lean#L62) · [第 22 条 · 义务](行为规范001.lean#L16) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 24 条 · 任一情形](条文补录001.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L20) · [26](哈密市养犬管理条例.lean#L49) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 29 条 · 未满周岁](条文补录101.lean#L13) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 31 条 · 立即办理](条文补录1201.lean#L13) · [第 32 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [37](哈密市养犬管理条例.lean#L64) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 39 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 40 条 · 分句条件义务](条文补录601.lean#L40) · [第 41 条 · 义务](行为规范001.lean#L24) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L92) · [第 45 条 · 罚款区间](条文补录001.lean#L105) · [46](哈密市养犬管理条例.lean#L77) · [第 47 条 · 罚款区间](条文补录001.lean#L118) · [第 48 条 · 罚款区间](条文补录001.lean#L132) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [50](哈密市养犬管理条例.lean#L94) · [第 51 条 · 何时开始施行](条文补录001.lean#L145) |
| [哈密市制定地方性法规条例](原文/哈密市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197cef50f9f411c) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](哈密市制定地方性法规条例.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 义务](行为规范001.lean#L31) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 行使条件与完整事项](条文补录2101.lean#L25) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [12](哈密市制定地方性法规条例.lean#L27) · [13](哈密市制定地方性法规条例.lean#L42) · [14](哈密市制定地方性法规条例.lean#L58) · [15](哈密市制定地方性法规条例.lean#L77) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L35) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 29 条 · 过半数](条文补录101.lean#L34) · [第 30 条 · 日数余量](条文补录001.lean#L158) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 决定审批主体](条文补录2201.lean#L12) · [第 36 条 · 决定审批主体](条文补录2201.lean#L25) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 39 条 · 听取职责核对](条文补录2801.lean#L13) · [第 40 条 · 数量下限](条文补录101.lean#L48) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 可选决策程序](条文补录3101.lean#L68) · [第 43 条 · 并列行为核对](条文补录2301.lean#L26) · [第 44 条 · 过半数](条文补录101.lean#L59) · [第 45 条 · 期限余量](数值规则.lean#L25) · [第 46 条 · 任一情形](条文补录001.lean#L171) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 48 条 · 决定审批主体](条文补录2201.lean#L51) · [第 49 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 50 条 · 日数余量](条文补录001.lean#L186) · [51](哈密市制定地方性法规条例.lean#L92) · [第 52 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 53 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 54 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 55 条 · 条件义务](条文补录401.lean#L15) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 57 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 58 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [59](哈密市制定地方性法规条例.lean#L111) · [第 60 条 · 及时办理](条文补录1201.lean#L26) · [第 61 条 · 日数余量](条文补录001.lean#L200) · [第 62 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 63 条 · 条件义务](条文补录401.lean#L28) · [第 64 条 · 条件义务](条文补录401.lean#L41) · [第 65 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 66 条 · 何时开始施行](条文补录14201.lean#L14) |
| [哈密市历史文化遗产保护条例](原文/哈密市历史文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994bb4eb451b82) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [3](哈密市历史文化遗产保护条例.lean#L11) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 组织活动](条文补录1701.lean#L25) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 期限余量](数值规则.lean#L38) · [第 9 条 · 周期办理](条文补录1201.lean#L39) · [第 10 条 · 办理管理主体](条文补录2201.lean#L64) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 14 条 · 及时办理](条文补录1201.lean#L52) · [第 15 条 · 规划方案核对](条文补录1401.lean#L13) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 18 条 · 立即办理](条文补录1201.lean#L65) · [第 19 条 · 征求职责核对](条文补录2801.lean#L26) · [第 20 条 · 适应关系核对](条文补录2701.lean#L38) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L11) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 29 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 30 条 · 何时开始施行](条文补录14201.lean#L28) |
| [哈密市城市更新条例](原文/哈密市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b538aa92d6dd6) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L103) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [6](哈密市城市更新条例.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 制定编制主体](条文补录2201.lean#L90) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 相邻行为分别核对权利与义务](条文补录18003.lean#L12) · [第 11 条 · 并列三项任务](条文补录1101.lean#L39) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 15 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 16 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 17 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 18 条 · 会同办理](条文补录1201.lean#L91) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录18004.lean#L12) · [第 21 条 · 并列原则核对](条文补录1401.lean#L65) · [第 22 条 · 促进职责核对](条文补录2801.lean#L52) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 27 条 · 层级履行核对](条文补录4701.lean#L43) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 34 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [37](施行日期.lean#L1) |
| [哈密市戈壁生态环境保护条例](原文/哈密市戈壁生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd) | 22 | [1](哈密市戈壁生态环境保护条例.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 并列义务](条文补录401.lean#L145) · [第 11 条 · 并列两项任务](条文补录1101.lean#L91) · [第 12 条 · 规划方案核对](条文补录1401.lean#L78) · [第 13 条 · 层级履行核对](条文补录4701.lean#L73) · [第 14 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 制定编制主体](条文补录2201.lean#L103) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L39) · [17](哈密市戈壁生态环境保护条例.lean#L27) · [第 18 条 · 罚款区间](数值规则.lean#L65) · [第 19 条 · 罚款区间](条文补录001.lean#L278) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 21 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 22 条 · 何时开始施行](条文补录001.lean#L291) |
| [哈密市文明行为促进条例](原文/哈密市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [2](哈密市文明行为促进条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [5](哈密市文明行为促进条例.lean#L27) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 职责分工事项](条文补录801.lean#L41) · [第 8 条 · 办理程度核对](条文补录2501.lean#L52) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 办理程度核对](条文补录2501.lean#L65) · [第 11 条 · 主体许可行为](条文补录901.lean#L51) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 分项禁止](条文补录301.lean#L171) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [15](哈密市文明行为促进条例.lean#L47) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 17 条 · 义务](行为规范001.lean#L57) · [第 18 条 · 义务与禁止](条文补录601.lean#L105) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 20 条 · 鼓励事项](条文补录1501.lean#L68) · [21](哈密市文明行为促进条例.lean#L69) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 政策表述与资格](条文补录1901.lean#L97) · [第 24 条 · 罚款区间](数值规则.lean#L78) · [第 25 条 · 任一情形](条文补录001.lean#L304) · [第 26 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 29 条 · 何时开始施行](条文补录001.lean#L319) |
| [哈密市水资源保护条例](原文/哈密市水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc63b68d20c6) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 8 条 · 会同办理](条文补录1201.lean#L143) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 并列三项任务](条文补录1101.lean#L104) · [第 14 条 · 禁止行为](条文补录001.lean#L332) · [第 15 条 · 普遍禁止](条文补录701.lean#L40) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 并列三项任务](条文补录1101.lean#L117) · [第 18 条 · 禁止行为](条文补录001.lean#L349) · [第 19 条 · 分项义务](条文补录301.lean#L211) · [第 20 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 22 条 · 层级履行核对](条文补录4701.lean#L88) · [第 23 条 · 任一情形](条文补录001.lean#L367) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L103) · [25](哈密市水资源保护条例.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L384) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 29 条 · 义务](行为规范001.lean#L64) · [第 30 条 · 提前量](条文补录101.lean#L72) · [第 31 条 · 义务](行为规范001.lean#L68) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 办理程度核对](条文补录2501.lean#L78) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 35 条 · 义务](行为规范001.lean#L72) · [第 36 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 37 条 · 鼓励事项](条文补录1501.lean#L96) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 39 条 · 义务](行为规范001.lean#L76) · [第 40 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 罚款区间](数值规则.lean#L91) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 43 条 · 何时开始施行](条文补录001.lean#L403) |
| [哈密市百里风区公路极端天气防范应对规定](原文/哈密市百里风区公路极端天气防范应对规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8eca74c60d6) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录18004.lean#L50) · [第 4 条 · 义务](行为规范001.lean#L83) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 明确事项核对](条文补录3001.lean#L12) · [7](哈密市百里风区公路极端天气防范应对规定.lean#L11) · [8](哈密市百里风区公路极端天气防范应对规定.lean#L25) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 10 条 · 任一情形](条文补录001.lean#L416) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 15 条 · 单独分句中的履行义务](条文补录18005.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L130) · [第 17 条 · 义务](行为规范001.lean#L91) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 19 条 · 何时开始施行](条文补录001.lean#L432) |
| [哈密河国家湿地公园保护条例](原文/哈密河国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194022f18f60e92) | 23 | [1](哈密河国家湿地公园保护条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](哈密河国家湿地公园保护条例.lean#L27) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 规划方案核对](条文补录1401.lean#L117) · [第 9 条 · 普遍禁止](条文补录701.lean#L66) · [第 10 条 · 明示途径核对](条文补录2701.lean#L64) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 12 条 · 并列两项任务](条文补录1101.lean#L169) · [第 13 条 · 普遍禁止](条文补录701.lean#L79) · [第 14 条 · 义务](行为规范001.lean#L137) · [第 15 条 · 义务](行为规范001.lean#L141) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 义务](行为规范001.lean#L145) · [第 19 条 · 规定要求核对](条文补录1401.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L149) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 22 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 23 条 · 何时开始施行](条文补录001.lean#L458) |
| [哈密市城市供热用热管理条例](原文/哈密市城市供热用热管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 规划方案核对](条文补录1401.lean#L39) · [第 11 条 · 条件禁止](条文补录401.lean#L67) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L93) · [第 15 条 · 单类引用要求核对](条文补录14801.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 可选决策程序](条文补录3101.lean#L82) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 23 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 分句条件义务](条文补录601.lean#L79) · [第 26 条 · 条件许可行为](条文补录901.lean#L25) · [第 27 条 · 义务与禁止](条文补录601.lean#L92) · [第 28 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 29 条 · 可选办理方式](条文补录3101.lean#L96) · [第 30 条 · 义务](行为规范001.lean#L46) · [第 31 条 · 办理管理主体](条文补录2201.lean#L77) · [第 32 条 · 义务](行为规范001.lean#L50) · [第 33 条 · 分项禁止](条文补录301.lean#L83) · [第 34 条 · 并列两项任务](条文补录1101.lean#L26) · [第 35 条 · 立即办理](条文补录1201.lean#L78) · [第 36 条 · 罚款区间](条文补录001.lean#L213) · [第 37 条 · 罚款区间](数值规则.lean#L52) · [第 38 条 · 罚款区间](条文补录001.lean#L226) · [第 39 条 · 罚款区间](条文补录001.lean#L239) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 41 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 42 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 43 条 · 何时开始施行](条文补录001.lean#L252) |
| [哈密市居家养老服务条例](原文/哈密市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L134) · [第 3 条 · 首项核对列明范围](条文补录18002.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录18004.lean#L31) · [第 5 条 · 首项核对列明范围](条文补录18002.lean#L33) · [第 6 条 · 分项义务](条文补录301.lean#L150) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 鼓励事项](条文补录1501.lean#L26) · [第 12 条 · 会同办理](条文补录1201.lean#L117) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [第 15 条 · 免费办理](条文补录1201.lean#L130) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 17 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L108) · [第 18 条 · 阶段义务](条文补录501.lean#L41) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 并列四项任务](条文补录1101.lean#L52) · [第 22 条 · 明确要求的主语或事项与履行记录](条文补录18001.lean#L12) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 鼓励事项](条文补录1501.lean#L40) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 并列两项任务](条文补录1101.lean#L65) · [第 30 条 · 并列义务](条文补录401.lean#L132) · [第 31 条 · 并列行为核对](条文补录2301.lean#L54) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 34 条 · 何时开始施行](条文补录001.lean#L265) |
| [哈密市经营主体政务服务条例](原文/哈密市经营主体政务服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L228) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 7 条 · 规定要求核对](条文补录1401.lean#L104) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 义务](行为规范001.lean#L102) · [第 11 条 · 会同办理](条文补录1201.lean#L156) · [第 12 条 · 义务](行为规范001.lean#L106) · [第 13 条 · 义务](行为规范001.lean#L110) · [第 14 条 · 两项禁止](条文补录601.lean#L144) · [第 15 条 · 义务](行为规范001.lean#L114) · [第 16 条 · 义务](行为规范001.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L122) · [第 18 条 · 义务](行为规范001.lean#L126) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 21 条 · 义务](行为规范001.lean#L130) · [第 22 条 · 并列义务](条文补录401.lean#L171) · [第 23 条 · 并列两项任务](条文补录1101.lean#L143) · [第 24 条 · 层级履行核对](条文补录4701.lean#L103) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 27 条 · 并列五项任务](条文补录1101.lean#L156) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 33 条 · 何时开始施行](条文补录001.lean#L445) |

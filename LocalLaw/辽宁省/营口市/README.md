# 营口市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 770 / 770 个可计条号，其中 753 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [营口市人才发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8)

索引公布日 2025-12-22，施行日 2026-01-01。

> 第三十三条　经相关主管部门认定的高层次人才，可以按照有关规定为其提供医疗保障、家属安置、入住人才公寓等服务。

[第 33 条 · 人才公寓服务 · 查看 Lean 形式化](营口市人才发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才公寓服务。依本条提供入住人才公寓服务涉及主管部门认定和有关规定。 -/
def talentApartmentService (recognized meetsRules : Bool) : Bool :=
  recognized && meetsRules

theorem talentApartmentRequiresRecognition (recognized meetsRules : Bool)
    (h : talentApartmentService recognized meetsRules = true) :
    recognized = true ∧ meetsRules = true := by
  simpa [talentApartmentService] using h

example : talentApartmentService true true = true := by decide
example : talentApartmentService true false = false := by decide
example : talentApartmentService false true = false := by decide
```

</details>

### [营口市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db)

索引公布日 2024-08-15，施行日 2024-08-15。

> 第十二条　除依法应当由市人民代表大会制定地方性法规以外的事项，常务委员会可以制定地方性法规。市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。

[第 12 条 · 常务委员会部分补充或修改市人民代表大会制定的地方性法规 · 查看 Lean 形式化](营口市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会部分补充或修改市人民代表大会制定的地方性法规。市人民代表大会闭会、变动的部分性及其与基本原则的关系均由外部认定 -/
def partialAmendmentBranch (inRecess cityAssemblyEnacted isPartial conflictsWithPrinciples : Prop) :
    Prop :=
  inRecess ∧ cityAssemblyEnacted ∧ isPartial ∧ ¬ conflictsWithPrinciples

theorem recessDoesNotPermitPrincipleConflict {r a p c : Prop} (conflict : c) :
    ¬ partialAmendmentBranch r a p c :=
  fun allowed => allowed.2.2.2 conflict

example : partialAmendmentBranch True True True False := ⟨trivial, trivial, trivial, id⟩
example : ¬ partialAmendmentBranch True True True True :=
  recessDoesNotPermitPrincipleConflict trivial
```

</details>

> 第六十五条　列入常务委员会会议议程的地方性法规解释草案，由法制委员会在全体会议上作地方性法规解释的说明，由分组会议对地方性法规解释草案进行审议。

[第 65 条 · 全文 · 查看 Lean 形式化](营口市人民代表大会及其常务委员会立法条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。草案列入常委会议程后须由法制委员会在全体会议作说明并在分组会议审议。 -/
def interpretationDraftProcedure65 (localInterpretationDraft onAgenda legalCommitteeExplains plenary groupDeliberation : Bool) : Bool := localInterpretationDraft && onAgenda && legalCommitteeExplains && plenary && groupDeliberation
theorem interpretationDraftProcedure65Positive : interpretationDraftProcedure65 true true true true true = true := rfl
example : interpretationDraftProcedure65 true true true true true = true := rfl
example : interpretationDraftProcedure65 true true true false true = false := rfl
```

</details>

> 第七十二条　交付市人民代表大会及常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。

[第 72 条 · 市人民代表大会全体会议表决未获通过的法规案再次提出 · 查看 Lean 形式化](营口市人民代表大会及其常务委员会立法条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会全体会议表决未获通过的法规案再次提出。全体会议表决结果、提案人的判断及重新提出程序是否符合规定由外部认定，路由仅记录提交审议的机关 -/
inductive ReviewBody where
  | assembly
  | standingCommittee

def returnedAssemblyBill (failedInAssembly sponsorConsidersNecessary procedureFollowed : Prop)
    (destination : ReviewBody) : Prop :=
  failedInAssembly ∧ sponsorConsidersNecessary ∧ procedureFollowed ∧ destination = .assembly

theorem returnedAssemblyBillGoesToAssembly {f n p : Prop} {destination : ReviewBody}
    (route : returnedAssemblyBill f n p destination) : destination = .assembly :=
  route.2.2.2

example : returnedAssemblyBill True True True .assembly := ⟨trivial, trivial, trivial, rfl⟩
example : ¬ returnedAssemblyBill True True True .standingCommittee := by
  intro route
  cases returnedAssemblyBillGoesToAssembly route
```

</details>

### [营口市促进民营经济发展条例](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1)

索引公布日 2025-12-23，施行日 2025-12-23。

> 第十条　各级人民政府及其有关部门依照法定权限，在制定、实施政府资金安排、土地供应、排污指标、公共数据开放、资质许可、标准制定、项目申报、职称评定、评优评先、人力资源等方面的政策措施时，平等对待民营经济组织，不得因所有制形式不同设置不平等标准或者条件。

[第 10 条 · 政策措施中的所有制平等待遇 · 查看 Lean 形式化](营口市促进民营经济发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政策措施中的所有制平等待遇。政府及有关部门在法定权限内制定、实施条文所列政策措施时，不得因所有制形式不同设置不平等标准或条件。 -/
def unequalPolicyBan (covered formulates implements ownershipDistinction : Bool) : Bool :=
  covered && (formulates || implements) && ownershipDistinction

theorem ownershipBanCoversBothPolicyStages (formulates implements : Bool)
    (h : formulates = true ∨ implements = true) :
    unequalPolicyBan true formulates implements true = true := by
  simpa [unequalPolicyBan] using h

example : unequalPolicyBan true false true true = true := by decide
example : unequalPolicyBan true true false false = false := by decide
```

</details>

> 第三十一条　申请不动产登记的民营经济组织不符合登记条件，但相关材料可以补正的，有关部门应当按照各自职责指导、协助民营经济组织补正相关材料。
> 不动产登记机构根据不动产权属来源证明材料、不动产权属证书、登记原因证明文件等材料为民营经济组织依法办理不动产登记。

[第 31 条 · 民营经济组织不动产登记材料补正 · 查看 Lean 形式化](营口市促进民营经济发展条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民营经济组织不动产登记材料补正。民营经济组织申请不动产登记，未符合登记条件但材料可以补正时，有关部门按各自职责指导、协助。 -/
def correctionHelpRequired (privateApplicant applied eligible correctable : Bool) : Bool :=
  privateApplicant && applied && !eligible && correctable

theorem correctablePrivateApplicationRequiresHelp (privateApplicant applied correctable : Bool)
    (h : privateApplicant = true ∧ applied = true ∧ correctable = true) :
    correctionHelpRequired privateApplicant applied false correctable = true := by
  rcases h with ⟨hp, ha, hc⟩
  simp [correctionHelpRequired, hp, ha, hc]

example : correctionHelpRequired true true false true = true := by decide
example : correctionHelpRequired true true false false = false := by decide
example : correctionHelpRequired true true true true = false := by decide
```

</details>

### [营口市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7)

索引公布日 2026-02-11，施行日 2026-03-01。

> 第六条　工会、共青团、妇联、残联、红十字会等群团组织，以及养老服务行业协会、老年人社团、慈善组织、志愿服务组织等社会组织，依据各自职责或者章程，发挥资源与专业优势，积极参与养老服务工作。

[第 6 条 · 养老服务参与主体 · 查看 Lean 形式化](营口市养老服务促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务参与主体。群团组织及有关社会组织依各自职责或章程，发挥资源与专业优势，积极参与养老服务。 -/
def participationConforms
    (groupOrganization socialOrganization : Bool)
    (underDuties underCharter usesResources usesExpertise activeParticipation : Bool) : Bool :=
  (groupOrganization || socialOrganization) && (underDuties || underCharter) &&
    usesResources && usesExpertise && activeParticipation

theorem socialOrganizationParticipation :
    participationConforms false true false true true true true = true := by decide

example : participationConforms true false true false true true true = true := by decide
example : participationConforms true false false false true true true = false := by decide
example : participationConforms false true false true true false true = false := by decide
```

</details>

> 第三十条　养老机构应当依法办理登记和备案手续，并与收住老年人或者其代理人依法签订养老服务协议，明确各方的权利和义务，按照约定内容为老年人提供相应服务，保障老年人的合法权益，养老服务协议应当包括服务内容、服务方式、服务标准、服务期限、收费标准、违约责任等。

[第 30 条 · 养老机构收住老年人时的手续及签约环节 · 查看 Lean 形式化](营口市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构收住老年人时的手续及签约环节。登记、备案和与本人或代理人依法签约均须落实，手续与签约的合法性由外部认定 -/
def admissionFormalities (registered filed signedWithResident signedWithAgent : Prop) : Prop :=
  registered ∧ filed ∧ (signedWithResident ∨ signedWithAgent)

theorem noAdmissionFormalitiesWithoutFiling {r f p a : Prop} (missing : ¬ f) :
    ¬ admissionFormalities r f p a :=
  fun complete => missing complete.2.1

example : admissionFormalities True True False True := ⟨trivial, trivial, Or.inr trivial⟩
example : ¬ admissionFormalities True False True False := noAdmissionFormalitiesWithoutFiling id
```

</details>

> 第三十八条　养老机构内设医疗机构的执业医师、护士等专业技术人员，在执业资格、注册考核、职称评定、继续教育等方面，享受与医疗机构同类专业技术人员同等政策待遇。

[第 38 条 · 养老机构内设医疗机构专业技术人员的政策待遇 · 查看 Lean 形式化](营口市养老服务促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老机构内设医疗机构专业技术人员的政策待遇。以医疗机构同类专业技术人员为待遇比较对象，覆盖执业资格、注册考核、职称评定、继续教育。 -/
inductive TreatmentMatter where
  | practiceQualification | registrationAssessment | professionalTitle | continuingEducation

def equalTreatmentRequired (inInternalMedicalInstitution isProfessional comparablePersonnel : Bool)
    (matter : TreatmentMatter) : Bool :=
  match matter with
  | .practiceQualification | .registrationAssessment | .professionalTitle | .continuingEducation =>
      inInternalMedicalInstitution && isProfessional && comparablePersonnel

theorem samePolicyForContinuingEducation (matter : TreatmentMatter) :
    equalTreatmentRequired true true true matter = true := by
  cases matter <;> decide

example : equalTreatmentRequired true true true .professionalTitle = true := by decide
example : equalTreatmentRequired true false true .registrationAssessment = false := by decide
example : equalTreatmentRequired true true false .practiceQualification = false := by decide
```

</details>

> 第七十二条　单位和个人违反规定骗取医保基金及政府养老补助、补贴资金的，依照国务院《医疗保障基金使用监督管理条例》《财政违法行为处罚处分条例》等规定处理。

[第 72 条 · 单位或个人违规骗取政府养老补贴的处理触发 · 查看 Lean 形式化](营口市养老服务促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位或个人违规骗取政府养老补贴的处理触发。违规性、骗取事实和资金类别由外部认定，具体适用规则与处理结果依转引规范确定 -/
def subsidyReferral (organization individual unlawful fraudulent pensionSubsidy : Prop) : Prop :=
  (organization ∨ individual) ∧ unlawful ∧ fraudulent ∧ pensionSubsidy

theorem noSubsidyReferralWithoutFraud {o i u f s : Prop} (missing : ¬ f) :
    ¬ subsidyReferral o i u f s :=
  fun referral => missing referral.2.2.1

example : subsidyReferral False True True True True :=
  ⟨Or.inr trivial, trivial, trivial, trivial⟩
example : ¬ subsidyReferral True False True False True := noSubsidyReferralWithoutFraud id
```

</details>

> 第七十六条　本条例自2026年3月1日起施行。

[第 76 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [营口市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d)

索引公布日 2023-08-10，施行日 2023-08-10。

> 第十九条　新建、改建、扩建的城市供水管道或者供水设施，在投入使用或者与城市公共供水管网连接前，城市公共供水单位、建设单位应当进行清洗消毒，经具有水质检测资质的机构检测合格后，方可投入使用。

[第 19 条 · 新建、改建、扩建城市供水管道或设施的投用前置条件 · 查看 Lean 形式化](营口市城市供水用水管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建、改建、扩建城市供水管道或设施的投用前置条件。供水单位和建设单位应当在投用或者接入城市公共供水管网前完成清洗消毒，投用须经具有水质检测资质的机构检测合格。 -/
inductive ConstructionKind where
  | newBuild | alteration | expansion | other

def coveredWork (kind : ConstructionKind) (urbanSupplyPipelineOrFacility : Bool) : Bool :=
  match kind with
  | .newBuild | .alteration | .expansion => urbanSupplyPipelineOrFacility
  | .other => false

def cleaningRequiredBefore (kind : ConstructionKind) (urbanSupplyPipelineOrFacility use connection : Bool) : Bool :=
  coveredWork kind urbanSupplyPipelineOrFacility && (use || connection)

def clearsArticleUseConditions (kind : ConstructionKind)
    (urbanSupplyPipelineOrFacility cleaned disinfected qualifiedTester passed : Bool) : Bool :=
  !(coveredWork kind urbanSupplyPipelineOrFacility) ||
    (cleaned && disinfected && qualifiedTester && passed)

theorem unqualifiedTesterCannotClearUse (kind : ConstructionKind)
    (covered : coveredWork kind true = true) (cleaned disinfected passed : Bool) :
    clearsArticleUseConditions kind true cleaned disinfected false passed = false := by
  simp [clearsArticleUseConditions, covered]

example : cleaningRequiredBefore .alteration true false true = true := by decide
example : clearsArticleUseConditions .expansion true true true true true = true := by decide
example : clearsArticleUseConditions .newBuild true true true true false = false := by decide
```

</details>

> 第四十一条　产生或者使用有毒有害物质的用户，应当以间接方式取用城市供水，禁止将生产用水管网与城市供水管网直接连接。

[第 41 条 · 特定用户的城市供水取用方式 · 查看 Lean 形式化](营口市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定用户的城市供水取用方式。产生或使用有毒有害物质的用户须间接取水，生产用水管网不得直接连接城市供水管网。 -/
def waterIntakeComplies (produces uses indirect directConnection : Bool) : Bool :=
  !(produces || uses) || (indirect && !directConnection)

theorem indirectIntakeCannotCureDirectConnection (produces uses : Bool)
    (h : produces = true ∨ uses = true) :
    waterIntakeComplies produces uses true true = false := by
  have covered : (produces || uses) = true := by simpa using h
  simp [waterIntakeComplies, covered]

example : waterIntakeComplies true false true false = true := by decide
example : waterIntakeComplies false true true true = false := by decide
example : waterIntakeComplies true false false false = false := by decide
```

</details>

### [营口市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f)

索引公布日 2023-08-10，施行日 2023-08-10。

> 第二十六条　市人民政府根据实际情况，可以决定对暂停供热的热用户收取供热设施运行基础费，但不得超过按照供热面积交纳热费总额的百分之十五。

[第 26 条 · 暂停供热热用户的供热设施运行基础费 · 查看 Lean 形式化](营口市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂停供热热用户的供热设施运行基础费。市人民政府可根据实际情况决定收取该费用，上限为按供热面积交纳热费总额的百分之十五。以相同最小货币单位计价，通过乘法比较实现精确比例。 -/
def permittedBasicHeatingFee (cityDecided suspended : Bool)
    (charge areaBasedTotal : Nat) : Prop :=
  cityDecided = true ∧ suspended = true ∧ 100 * charge ≤ 15 * areaBasedTotal

theorem lowerChargeRemainsWithinLimit (cityDecided suspended : Bool)
    (lower charge areaBasedTotal : Nat) (hle : lower ≤ charge)
    (h : permittedBasicHeatingFee cityDecided suspended charge areaBasedTotal) :
    permittedBasicHeatingFee cityDecided suspended lower areaBasedTotal :=
  ⟨h.1, h.2.1, Nat.le_trans (Nat.mul_le_mul_left 100 hle) h.2.2⟩

example : permittedBasicHeatingFee true true 15 100 := by
  unfold permittedBasicHeatingFee
  decide

example : ¬ permittedBasicHeatingFee true true 16 100 := by
  unfold permittedBasicHeatingFee
  decide

example : ¬ permittedBasicHeatingFee false true 15 100 := by
  unfold permittedBasicHeatingFee
  decide
```

</details>

### [营口市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a)

索引公布日 2024-04-15，施行日 2024-05-01。

> 第十条　城市市容和环境卫生责任人按照以下规定确定：
> （一）机关、团体、部队、企业、事业单位由本单位负责；
> （二）铁路、公路及其沿线附属区域由管理单位负责；
> （三）实行物业管理的住宅区域由物业服务人负责；未实行物业管理的住宅区域由实际管理人负责；
> （四）河道的沿岸水域，由岸线使用或者管理单位负责；水闸以及栈桥、亲水平台等设施占用的水域，由相关设施的使用或者管理单位负责；码头及其附属设施、停靠船舶占用的水域，由码头的经营管理单位负责；
> （五）旅游景区、商业网点、产业园区、文化体育场（馆）、机场、车站、港口、加油（气）站、汽车充电站（桩）、公园和林地等场所，由经营管理单位负责；
> （六）市场由开办单位或者经营管理单位负责；
> （七）个体经营场所由经营者负责；
> （八）建设项目施工现场由施工单位负责，尚未开工的建设项目用地由建设单位负责；
> （九）已出让未开始建设的用地由土地使用权人负责；
> （十）城市公共绿地由管理单位负责；
> （十一）市政设施由权属单位、所有人或者管理人负责；
> （十二）公共厕所、垃圾转运站及其他环境卫生设施由管理单位负责。
> 前款规定以外的建筑物、构筑物或者其他设施、场所，其所有权人为城市市容和环境卫生责任人；所有权人、管理人、使用人对城市市容和环境卫生责任人另有约定的，从其约定。

[第 10 条 · 第一款第三项 · 查看 Lean 形式化](营口市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项。已实行物业管理的住宅区域由物业服务人负责，未实行物业管理的住宅区域由实际管理人负责 -/
def residentialResponsibility {Person : Type} (managed : Bool)
    (serviceProvider actualManager : Person) : Person :=
  if managed then serviceProvider else actualManager

theorem actualManagerWithoutPropertyService {Person : Type} (managed : Bool)
    (serviceProvider actualManager : Person) (h : managed = false) :
    residentialResponsibility managed serviceProvider actualManager = actualManager := by
  simp [residentialResponsibility, h]

example : residentialResponsibility true (1 : Nat) 2 = 1 := rfl
example : residentialResponsibility false (1 : Nat) 2 ≠ 1 := by
  decide
```

</details>

### [营口市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4)

索引公布日 2020-04-10，施行日 2020-05-01。

> 第二十七条　市和县（市）区人民政府应当推广使用洁净型煤、优质煤炭，逐步实现农村地区洁净型煤配送网点建设全覆盖，严禁销售、使用不符合环保标准的煤炭，制定散煤清洁替代专项补贴方案，确保补贴资金到位，并监督补贴资金的使用。

[第 27 条 · 不符合环保标准煤炭的销售与使用 · 查看 Lean 形式化](营口市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合环保标准煤炭的销售与使用。对不符合环保标准的煤炭，销售、使用均被禁止。 -/
def coalBanApplies (compliant sells uses : Bool) : Bool :=
  !compliant && (sells || uses)

theorem eitherActionTriggersCoalBan (sells uses : Bool)
    (h : sells = true ∨ uses = true) :
    coalBanApplies false sells uses = true := by
  simpa [coalBanApplies] using h

example : coalBanApplies false false true = true := by decide
example : coalBanApplies false true false = true := by decide
example : coalBanApplies true true true = false := by decide
```

</details>

> 第四十六条　县（市）区人民政府应当按照省人民政府划定的禁止露天焚烧的区域和时段，制定秸秆、落叶综合利用和禁止露天焚烧方案，组织建立秸秆、落叶收集、贮存、运输和综合利用服务体系，采取财政补贴等措施，支持农村集体经济组织、农民专业合作社经济组织、企业等进行秸秆、落叶收集、贮存、运输，推进秸秆、落叶肥料化、能源化、饲料化、食用菌基料化和工业原料化等综合利用。

[第 46 条 · 县级政府方案和服务体系 · 查看 Lean 形式化](营口市大气污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级政府方案和服务体系。县（市）区政府应依据省政府划定的区域和时段制定方案，并组织建立相关服务体系。 -/
def countyPlanningSteps (matchesArea matchesPeriod organizesServices : Bool) : Bool :=
  matchesArea && matchesPeriod && organizesServices

theorem countyPlanRequiresProvincialBoundaries (area period services : Bool)
    (h : countyPlanningSteps area period services = true) :
    (area = true ∧ period = true) ∧ services = true := by
  simpa [countyPlanningSteps] using h

example : countyPlanningSteps true true true = true := by decide
example : countyPlanningSteps true false true = false := by decide
example : countyPlanningSteps true true false = false := by decide
```

</details>

### [营口市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885)

索引公布日 2023-08-10，施行日 2023-08-10。

> 第四十条　违反本条例规定实施不文明行为应当受到行政罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关行政主管部门可以安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，经有关行政主管部门认定的，应当依法从轻或者减轻处罚。

[第 40 条 · 行政罚款案件中的社会服务与处罚裁量 · 查看 Lean 形式化](营口市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政罚款案件中的社会服务与处罚裁量。本条例所罚不文明行为的行为人自愿参加相关服务时，主管部门可以安排。行为人完成相应服务并经主管部门认定时，应当依法从轻或者减轻处罚。 -/
def mayArrangeSocialService (fineApplies volunteersForRelevantService : Bool) : Prop :=
  fineApplies = true ∧ volunteersForRelevantService = true

def mustMitigateAfterService (fineApplies completed recognized : Bool) : Prop :=
  fineApplies = true ∧ completed = true ∧ recognized = true

theorem recognitionNeededForMitigationDuty (fineApplies completed recognized : Bool)
    (h : recognized = false) : ¬ mustMitigateAfterService fineApplies completed recognized := by
  intro duty
  have hr := duty.2.2
  simp [h] at hr

example : mustMitigateAfterService true true true := by
  unfold mustMitigateAfterService
  decide

example : ¬ mustMitigateAfterService true true false := by
  unfold mustMitigateAfterService
  decide
```

</details>

### [营口市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963)

索引公布日 2024-10-17，施行日 2024-11-01。

> 第十二条　各类建（构）筑物、场所和设施安装雷电防护装置应当符合国家有关防雷标准的规定。新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。投入使用后的雷电防护装置实行定期检测制度。对爆炸和火灾危险环境场所的雷电防护装置应当每半年检测一次，其他场所的雷电防护装置应当每年检测一次。
> 市、县（市）区气象主管机构应当会同有关部门加强对雷电防护装置检测工作的管理和监督检查。

[第 12 条 · 在用雷电防护装置的检测频率 · 查看 Lean 形式化](营口市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 在用雷电防护装置的检测频率。以月份表示法定的最长检测间隔，爆炸和火灾危险环境场所适用半年期，其他场所适用一年期。 -/
def inspectionIntervalMonths (hazardousSite : Bool) : Nat :=
  if hazardousSite then 6 else 12

def meetsInspectionInterval (hazardousSite : Bool) (elapsedMonths : Nat) : Prop :=
  elapsedMonths ≤ inspectionIntervalMonths hazardousSite

theorem hazardousInspectionIntervalIsShorter (elapsedMonths : Nat)
    (h : meetsInspectionInterval true elapsedMonths) :
    meetsInspectionInterval false (elapsedMonths + 6) := by
  change elapsedMonths ≤ 6 at h
  change elapsedMonths + 6 ≤ 12
  omega

example : meetsInspectionInterval true 6 := by
  unfold meetsInspectionInterval inspectionIntervalMonths
  decide

example : ¬ meetsInspectionInterval true 7 := by
  unfold meetsInspectionInterval inspectionIntervalMonths
  decide
```

</details>

### [营口市河流水污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43)

索引公布日 2025-06-23，施行日 2025-06-23。

> 第二十五条　产生秸秆、废弃农用薄膜、农药包装废弃物等农业固体废物的单位和其他生产经营者，应当采取回收利用和其他防止污染环境的措施。

[第 25 条 · 单位及其他生产经营者自产农业固体废物的防治义务 · 查看 Lean 形式化](营口市河流水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位及其他生产经营者自产农业固体废物的防治义务。适格主体及自产废物的归类由外部认定，义务内容同时含回收利用和其他防污措施 -/
def wasteDuty (unit otherOperator generatesAgriculturalWaste : Prop) : Prop :=
  (unit ∨ otherOperator) ∧ generatesAgriculturalWaste

def wasteCompliance (unit otherOperator generatesAgriculturalWaste recycles preventsPollution : Prop) :
    Prop :=
  wasteDuty unit otherOperator generatesAgriculturalWaste ∧ recycles ∧ preventsPollution

theorem wasteComplianceRequiresBothMeasures {u o g r p : Prop}
    (complete : wasteCompliance u o g r p) : r ∧ p :=
  complete.2

example : wasteCompliance False True True True True :=
  ⟨⟨Or.inr trivial, trivial⟩, trivial, trivial⟩
example : ¬ wasteCompliance True False True True False :=
  fun complete => (wasteComplianceRequiresBothMeasures complete).2
```

</details>

> 第四十八条　生态环境主管部门或者其他依法行使监督管理权的部门，不依法作出行政许可或者办理批准文件的，发现违法行为或者接到对违法行为的举报后不予查处的，或者有其他未依法履行职责的行为的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 48 条 · 监管部门发现违法行为或接到举报后不予查处的处分分支 · 查看 Lean 形式化](营口市河流水污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管部门发现违法行为或接到举报后不予查处的处分分支。主管权限、违法事实、是否查处、个人的直接责任由外部认定，处分依外部规范确定 -/
def nonInvestigationBranch (competent discovered reported investigated directlyResponsible : Prop) :
    Prop :=
  competent ∧ (discovered ∨ reported) ∧ ¬ investigated ∧ directlyResponsible

theorem reportAloneCanTriggerDisciplineBranch {c d r i p : Prop}
    (competent : c) (report : r) (omission : ¬ i) (responsibility : p) :
    nonInvestigationBranch c d r i p :=
  ⟨competent, Or.inr report, omission, responsibility⟩

example : nonInvestigationBranch True False True False True :=
  reportAloneCanTriggerDisciplineBranch trivial trivial id trivial
example : ¬ nonInvestigationBranch True False True True True :=
  fun branch => branch.2.2.1 trivial
```

</details>

### [营口市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc)

索引公布日 2021-08-04，施行日 2021-08-04。

> 第二十条　鼓励住宅小区智能化系统建设，推进物业管理、安全防范、信息通讯和设备监控智能化，提高物业管理品质和服务质量。

[第 20 条 · 住宅小区智能化建设的鼓励性规定 · 查看 Lean 形式化](营口市物业管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区智能化建设的鼓励性规定。建模住宅小区智能化系统建设及物业管理、信息通讯的智能化方向，以提高管理品质和服务质量为目的。 -/
inductive SmartProject where
  | systemConstruction | propertyManagement | communications | equipmentMonitoring | unrelated

def encouragedProject (residentialCommunity : Bool) (project : SmartProject) : Bool :=
  residentialCommunity && match project with
  | .systemConstruction | .propertyManagement | .communications | .equipmentMonitoring => true
  | .unrelated => false

theorem residentialCommunicationsAreEncouraged :
    encouragedProject true .communications = true := by decide

example : encouragedProject true .systemConstruction = true := by decide
example : encouragedProject false .propertyManagement = false := by decide
example : encouragedProject true .unrelated = false := by decide
```

</details>

> 第二十二条　建设单位、业主委员会、物业管理委员会可以与物业服务人约定，由物业服务人向其交纳物业服务保证金，并约定保证金的收取、保管、使用与退还等。

[第 22 条 · 物业服务保证金的约定主体及列举事项 · 查看 Lean 形式化](营口市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务保证金的约定主体及列举事项。主体资格和约定内容据外部事实认定，模型核对条文列举的收取、保管、使用、退还四项 -/
inductive DepositCounterparty where
  | developer
  | ownersCommittee
  | propertyManagementCommittee
  | other
  deriving DecidableEq

def listedDepositTerms (party : DepositCounterparty)
    (collection custody useOfFunds returnOfFunds : Prop) : Prop :=
  party ≠ .other ∧ collection ∧ custody ∧ useOfFunds ∧ returnOfFunds

theorem listedDepositTermsIncludeReturn {party : DepositCounterparty} {c k u r : Prop}
    (terms : listedDepositTerms party c k u r) : r :=
  terms.2.2.2.2

example : listedDepositTerms .ownersCommittee True True True True :=
  ⟨by decide, trivial, trivial, trivial, trivial⟩
example : ¬ listedDepositTerms .developer True True True False := listedDepositTermsIncludeReturn
```

</details>

> 第四十条　物业保修期满后，发生危及安全情形，需要立即使用住宅专项维修资金的，由业主委员会或者物业管理委员会、居（村）民委员会、相关业主提出应急处置方案，或者由物业服务人提出建议，经业主委员会或者物业管理委员会、居（村）民委员会、相关业主同意，报送辖区物业行政主管部门或者街道办事处，辖区物业行政主管部门或者街道办事处收到应急维修资金使用申请后，应当依法审核，经现场勘察确认无误后，组织抢修或者通知申请人组织抢修，并按规定划转住宅专项维修资金。

[第 40 条 · 有管辖权的部门或街道办收到应急维修资金使用申请后的抢修安排环节 · 查看 Lean 形式化](营口市物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有管辖权的部门或街道办收到应急维修资金使用申请后的抢修安排环节。假定已届保修期满且出现危及安全并须立即使用资金的情形，申请、依法审核、现场勘察结果均由外部认定，资金划转及前置申请流程另依规定 -/
def repairArrangement (received reviewed siteConfirmed : Prop) : Prop :=
  received ∧ reviewed ∧ siteConfirmed

theorem repairArrangementRequiresSiteConfirmation {r a s : Prop}
    (pending : ¬ s) : ¬ repairArrangement r a s :=
  fun arrangement => pending arrangement.2.2

example : repairArrangement True True True := ⟨trivial, trivial, trivial⟩
example : ¬ repairArrangement True True False := repairArrangementRequiresSiteConfirmation id
```

</details>

### [营口市辽河老街历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa)

索引公布日 2020-12-16，施行日 2021-01-01。

> 第三十条　辽河老街历史文化街区核心保护范围内的消防设施、消防通道，应当按照有关的消防技术标准和规范设置，并保持消防通道畅通。确因保护历史文化街区的需要，无法按照标准和规范设置的，由市应急管理部门会同市住房和城乡建设部门制订相应的防火安全保障方案，由应急管理部门监督方案的实施。

[第 30 条 · 核心保护范围内消防设施和消防通道设置的例外程序 · 查看 Lean 形式化](营口市辽河老街历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 核心保护范围内消防设施和消防通道设置的例外程序。确因保护街区需要而无法依规范设置时，由市应急管理部门会同市住房和城乡建设部门制订方案，应急管理部门监督实施。 -/
def exceptionalFireProcedure (inCore unableDueToProtection jointPlan oversight : Bool) : Prop :=
  inCore = true → unableDueToProtection = true → jointPlan = true ∧ oversight = true

theorem exceptionRequiresJointPlanAndOversight
    (inCore unableDueToProtection jointPlan oversight : Bool)
    (h : exceptionalFireProcedure inCore unableDueToProtection jointPlan oversight)
    (hc : inCore = true) (hp : unableDueToProtection = true) :
    jointPlan = true ∧ oversight = true :=
  h hc hp

example : exceptionalFireProcedure true true true true := by
  unfold exceptionalFireProcedure
  decide

example : ¬ exceptionalFireProcedure true true true false := by
  unfold exceptionalFireProcedure
  decide
```

</details>

### [营口市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10)

索引公布日 2024-12-12，施行日 2025-01-01。

> 第八条　市、县（市）区人民政府应当根据非物质文化遗产保护工作的需要，组织非物质文化遗产调查。非物质文化遗产调查由文化和旅游主管部门负责进行，全面掌握非物质文化遗产存续状况，建立非物质文化遗产项目档案及数据库，运用现代信息管理手段对非物质文化遗产代表性项目的内容、表现形式、演变过程、核心技艺和传承实践情况进行全面、真实、系统的记录，实施信息化、数字化保护。除依法应当保密外，档案及相关数据信息应当向社会公开，便于公众查阅。

[第 8 条 · 档案及相关数据信息向社会公开 · 查看 Lean 形式化](营口市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案及相关数据信息向社会公开。非物质文化遗产调查档案及相关数据信息应当向社会公开，依法应当保密的除外 -/
def publicDisclosureRequired (coveredRecordOrData legallyConfidential : Bool) : Bool :=
  coveredRecordOrData && !legallyConfidential

theorem confidentialRecordsExempt (coveredRecordOrData legallyConfidential : Bool)
    (hConfidential : legallyConfidential = true) :
    publicDisclosureRequired coveredRecordOrData legallyConfidential = false := by
  simp [publicDisclosureRequired, hConfidential]

example : publicDisclosureRequired true false = true := rfl
example : publicDisclosureRequired true true = false := rfl
```

</details>

### [营口市饮用水水源保护区污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d)

索引公布日 2025-06-23，施行日 2025-06-23。

> 第十五条　公安机关交通管理部门应当在饮用水水源保护区内划定禁止运输危险化学品车辆通行的区域，设置禁行标志。
> 运输危险化学品的机动车，确需驶入饮用水水源保护区的，应当经公安机关批准，按指定的时间、路线、速度行驶，悬挂警示标志并采取必要的安全措施。

[第 15 条 · 行政管理义务 · 查看 Lean 形式化](营口市饮用水水源保护区污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理义务。危险化学品运输机动车确需进入保护区，须警方批准并符合指定条件、警示及安全义务。 -/
def hazardVehicleAccess15 (protectedWaterZone dangerousChemicalVehicle necessary policeApproved timeCompliant routeCompliant speedCompliant warningDisplayed requiredSafeguards : Bool) : Bool := protectedWaterZone && dangerousChemicalVehicle && necessary && policeApproved && timeCompliant && routeCompliant && speedCompliant && warningDisplayed && requiredSafeguards
theorem hazardVehicleAccess15Positive : hazardVehicleAccess15 true true true true true true true true true = true := rfl
example : hazardVehicleAccess15 true true true true true true true true true = true := rfl
example : hazardVehicleAccess15 true true true false true true true true true = false := rfl
def mustDesignateAndPost15 (trafficPolice protectedWaterZone : Bool) : Bool :=
  trafficPolice && protectedWaterZone
example : mustDesignateAndPost15 true true = true := rfl
example : mustDesignateAndPost15 false true = false := rfl
```

</details>

> 第二十五条　违反本条例规定的行为，《中华人民共和国水污染防治法》等有关法律、法规已有处罚规定的，从其规定；构成违反治安管理行为的，依法给予治安管理处罚；涉嫌犯罪的，依法移送司法机关处理。

[第 25 条 · 适用已有处罚规定、治安管理处罚和涉嫌犯罪移送 · 查看 Lean 形式化](营口市饮用水水源保护区污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用已有处罚规定、治安管理处罚和涉嫌犯罪移送。对违反本条例规定的行为，已有相关法律法规处罚规定的从其规定，构成违反治安管理行为的依法给予相应处罚，涉嫌犯罪的依法移送司法机关 -/
def violationHandling (violates existingPenalty publicOrderViolation suspectedCrime : Bool) :
    Bool × Bool × Bool :=
  (violates && existingPenalty, violates && publicOrderViolation, violates && suspectedCrime)

theorem existingPenaltyAlone (violates existingPenalty publicOrderViolation suspectedCrime : Bool)
    (hViolation : violates = true) (hExisting : existingPenalty = true)
    (hOrder : publicOrderViolation = false) (hCrime : suspectedCrime = false) :
    violationHandling violates existingPenalty publicOrderViolation suspectedCrime =
      (true, false, false) := by
  simp [violationHandling, hViolation, hExisting, hOrder, hCrime]

example : violationHandling true true false true = (true, false, true) := rfl
example : violationHandling true false true false ≠ (true, false, false) := by
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [营口市人才发展促进条例](原文/营口市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 周期办理](条文补录1201.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 15 条 · 支持职责核对](条文补录2801.lean#L13) · [第 16 条 · 并列两项任务](条文补录1101.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 并列三项任务](条文补录1101.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L20) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 27 条 · 主体许可行为](条文补录901.lean#L12) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 29 条 · 并列三项任务](条文补录1101.lean#L39) · [第 30 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 31 条 · 义务](行为规范001.lean#L32) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [33](营口市人才发展促进条例.lean#L11) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 36 条 · 并列两项任务](条文补录1101.lean#L52) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 39 条 · 义务](行为规范001.lean#L36) · [第 40 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 41 条 · 并列两项任务](条文补录1101.lean#L65) · [第 42 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 43 条 · 法律法规转致](条文补录1001.lean#L13) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 46 条 · 何时开始施行](条文补录001.lean#L14) |
| [营口市人民代表大会及其常务委员会立法条例](原文/营口市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [12](营口市人民代表大会及其常务委员会立法条例.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 14 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 15 条 · 公示公开要求](条文补录2401.lean#L11) · [第 16 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 17 条 · 主体许可行为](条文补录901.lean#L25) · [第 18 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 19 条 · 周期办理](条文补录1201.lean#L26) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 义务](行为规范001.lean#L43) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 37 条 · 过半数](条文补录101.lean#L13) · [第 38 条 · 条件许可行为](条文补录901.lean#L38) · [第 39 条 · 条件义务](条文补录401.lean#L28) · [第 40 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 42 条 · 阶段义务](条文补录501.lean#L15) · [第 43 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 45 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 46 条 · 派员职责核对](条文补录2801.lean#L39) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 48 条 · 条件义务](条文补录401.lean#L41) · [第 49 条 · 阶段义务](条文补录501.lean#L28) · [第 50 条 · 听取职责核对](条文补录2801.lean#L52) · [第 51 条 · 报告报送要求](条文补录2401.lean#L24) · [第 52 条 · 报告报送要求](条文补录2401.lean#L37) · [第 53 条 · 义务](行为规范001.lean#L47) · [第 54 条 · 数量下限](条文补录101.lean#L27) · [第 55 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 56 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 57 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 58 条 · 过半数](条文补录101.lean#L38) · [第 59 条 · 可选决策程序](条文补录3101.lean#L68) · [第 60 条 · 可选决策程序](条文补录3101.lean#L82) · [第 61 条 · 可选办理方式](条文补录3101.lean#L96) · [第 62 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 64 条 · 决定审批主体](条文补录2201.lean#L12) · [65](营口市人民代表大会及其常务委员会立法条例.lean#L60) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 过半数](条文补录101.lean#L51) · [第 68 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 69 条 · 任一情形](条文补录001.lean#L27) · [第 70 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 71 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [72](营口市人民代表大会及其常务委员会立法条例.lean#L28) · [第 73 条 · 直接负责事项](条文补录801.lean#L11) · [第 74 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 75 条 · 及时办理](条文补录1201.lean#L39) · [第 76 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 77 条 · 主体许可行为](条文补录901.lean#L51) · [第 78 条 · 义务](行为规范001.lean#L51) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 81 条 · 条件义务](条文补录401.lean#L54) · [第 82 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 83 条 · 何时开始施行](条文补录14202.lean#L14) |
| [营口市促进民营经济发展条例](原文/营口市促进民营经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 并列四项任务](条文补录1101.lean#L78) · [第 8 条 · 鼓励事项](条文补录1501.lean#L40) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L11) · [10](营口市促进民营经济发展条例.lean#L11) · [第 11 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L58) · [第 15 条 · 支持职责核对](条文补录2801.lean#L65) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 主体许可行为](条文补录901.lean#L64) · [第 18 条 · 支持事项](条文补录1501.lean#L54) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 20 条 · 并列两项任务](条文补录1101.lean#L91) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 鼓励事项](条文补录1501.lean#L82) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 27 条 · 并列两项任务](条文补录1101.lean#L104) · [第 28 条 · 办理程度核对](条文补录2501.lean#L13) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L77) · [31](营口市促进民营经济发展条例.lean#L27) · [第 32 条 · 禁止行为](条文补录001.lean#L46) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 34 条 · 加强工作](条文补录1701.lean#L38) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 36 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 37 条 · 损害赔偿的分支记录](条文补录19101.lean#L10) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 39 条 · 何时开始施行](条文补录14202.lean#L31) |
| [营口市养老服务促进条例](原文/营口市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [6](营口市养老服务促进条例.lean#L52) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 9 条 · 开展活动](条文补录1701.lean#L64) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L69) · [第 13 条 · 可选办理方式](条文补录3101.lean#L110) · [第 14 条 · 义务](行为规范001.lean#L73) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 17 条 · 期间履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 并列两项任务](条文补录1101.lean#L117) · [第 19 条 · 并列两项任务](条文补录1101.lean#L130) · [第 20 条 · 明示途径核对](条文补录2701.lean#L38) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 24 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 25 条 · 鼓励职责核对](条文补录2801.lean#L91) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 27 条 · 层级履行核对](条文补录4701.lean#L103) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 义务](行为规范001.lean#L77) · [30](营口市养老服务促进条例.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L81) · [第 32 条 · 义务](行为规范001.lean#L85) · [第 33 条 · 义务](行为规范001.lean#L89) · [第 34 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 35 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 36 条 · 并列三项任务](条文补录1101.lean#L143) · [第 37 条 · 支持事项](条文补录1501.lean#L96) · [38](营口市养老服务促进条例.lean#L70) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 40 条 · 办理程度核对](条文补录2501.lean#L52) · [第 41 条 · 并列两项任务](条文补录1101.lean#L156) · [第 42 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 43 条 · 层级履行核对](条文补录4701.lean#L118) · [第 44 条 · 义务](行为规范001.lean#L93) · [第 45 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 46 条 · 周期办理](条文补录1201.lean#L65) · [第 47 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 48 条 · 支持事项](条文补录1501.lean#L110) · [第 49 条 · 鼓励职责核对](条文补录2801.lean#L104) · [第 50 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 51 条 · 鼓励职责核对](条文补录2801.lean#L117) · [第 52 条 · 鼓励支持职责核对](条文补录2801.lean#L130) · [第 53 条 · 并列三项任务](条文补录1101.lean#L169) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 55 条 · 层级履行核对](条文补录4701.lean#L133) · [第 56 条 · 义务](行为规范001.lean#L97) · [第 57 条 · 并列两项任务](条文补录1101.lean#L182) · [第 58 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 59 条 · 并列两项任务](条文补录1101.lean#L195) · [第 60 条 · 义务](行为规范001.lean#L101) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 62 条 · 层级履行核对](条文补录4701.lean#L148) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 64 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 65 条 · 层级履行核对](条文补录4701.lean#L163) · [第 66 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 67 条 · 义务](行为规范001.lean#L105) · [第 68 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 69 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 70 条 · 义务](行为规范001.lean#L109) · [第 71 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [72](营口市养老服务促进条例.lean#L26) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 74 条 · 法律法规转致](条文补录1001.lean#L78) · [第 75 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [76](施行日期.lean#L1) |
| [营口市城市供水用水管理条例](原文/营口市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3c45ac077a7d) | 61 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L63) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L131) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L135) · [第 9 条 · 义务](行为规范001.lean#L139) · [第 10 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L143) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 16 条 · 规定要求核对](条文补录1401.lean#L26) · [第 17 条 · 分句条件义务](条文补录601.lean#L27) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L40) · [19](营口市城市供水用水管理条例.lean#L39) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 21 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 22 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 24 条 · 禁止行为](条文补录001.lean#L82) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 27 条 · 办理管理主体](条文补录2201.lean#L25) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 30 条 · 义务](行为规范001.lean#L147) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L151) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 34 条 · 条件禁令分支核对](条文补录3701.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L155) · [第 36 条 · 义务](行为规范001.lean#L159) · [第 37 条 · 分项义务](条文补录301.lean#L79) · [第 38 条 · 义务](行为规范001.lean#L163) · [第 39 条 · 立即办理](条文补录1201.lean#L91) · [第 40 条 · 义务](行为规范001.lean#L167) · [41](营口市城市供水用水管理条例.lean#L11) · [第 42 条 · 并列原则核对](条文补录1401.lean#L39) · [第 43 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 44 条 · 义务](行为规范001.lean#L171) · [第 45 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 46 条 · 提前量](条文补录101.lean#L64) · [第 47 条 · 禁止行为](条文补录001.lean#L101) · [第 48 条 · 及时办理](条文补录1201.lean#L104) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 50 条 · 条件许可行为](条文补录901.lean#L77) · [第 51 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 52 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 53 条 · 鼓励事项](条文补录1501.lean#L152) · [第 54 条 · 义务](行为规范001.lean#L175) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 56 条 · 罚款区间](数值规则.lean#L24) · [第 57 条 · 罚款区间](条文补录001.lean#L120) · [第 58 条 · 罚款区间](条文补录001.lean#L138) · [第 59 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 60 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 61 条 · 何时开始施行](条文补录14202.lean#L45) |
| [营口市城市供热条例](原文/营口市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 并列原则核对](条文补录1401.lean#L52) · [第 6 条 · 层级履行核对](条文补录4701.lean#L178) · [第 7 条 · 鼓励事项](条文补录1501.lean#L166) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 义务](行为规范001.lean#L182) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 层级履行核对](条文补录4701.lean#L193) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 规划方案核对](条文补录1401.lean#L65) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 15 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 17 条 · 层级履行核对](条文补录4701.lean#L208) · [第 18 条 · 条件禁止](条文补录401.lean#L93) · [第 19 条 · 条件义务](条文补录401.lean#L106) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 21 条 · 分句条件义务](条文补录601.lean#L92) · [第 22 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 23 条 · 期限余量](数值规则.lean#L39) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [26](营口市城市供热条例.lean#L11) · [第 27 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 可选事项正反记录核对](条文补录9701.lean#L112) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 32 条 · 禁止行为](条文补录001.lean#L156) · [第 33 条 · 分项禁止](条文补录301.lean#L117) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 35 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 36 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 37 条 · 阶段义务](条文补录501.lean#L54) · [第 38 条 · 条件义务](条文补录401.lean#L119) · [第 39 条 · 普遍禁止](条文补录701.lean#L40) · [第 40 条 · 禁止行为](条文补录001.lean#L174) · [第 41 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 42 条 · 条件许可行为](条文补录901.lean#L90) · [第 43 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 44 条 · 何时开始施行](条文补录14202.lean#L59) |
| [营口市城市市容和环境卫生管理条例](原文/营口市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa59a0a47357a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 加强工作](条文补录1701.lean#L90) · [第 4 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L189) · [第 6 条 · 层级履行核对](条文补录4701.lean#L223) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 分句条件义务](条文补录601.lean#L105) · [10](营口市城市市容和环境卫生管理条例.lean#L11) · [第 11 条 · 标准规范核对](条文补录1401.lean#L78) · [第 12 条 · 罚款区间](条文补录001.lean#L194) · [第 13 条 · 数量下限](条文补录101.lean#L77) · [第 14 条 · 罚款区间](条文补录001.lean#L209) · [第 15 条 · 罚款区间](条文补录001.lean#L223) · [第 16 条 · 禁止](行为规范001.lean#L193) · [第 17 条 · 罚款区间](条文补录001.lean#L237) · [第 18 条 · 罚款区间](条文补录001.lean#L252) · [第 19 条 · 罚款区间](条文补录001.lean#L267) · [第 20 条 · 罚款区间](条文补录001.lean#L282) · [第 21 条 · 罚款区间](条文补录001.lean#L300) · [第 22 条 · 罚款区间](条文补录001.lean#L315) · [第 23 条 · 罚款区间](条文补录001.lean#L331) · [第 24 条 · 罚款区间](条文补录001.lean#L346) · [第 25 条 · 鼓励事项](条文补录1501.lean#L180) · [第 26 条 · 阶段禁止](条文补录501.lean#L67) · [第 27 条 · 罚款区间](条文补录001.lean#L361) · [第 28 条 · 罚款区间](条文补录001.lean#L376) · [第 29 条 · 罚款区间](条文补录001.lean#L391) · [第 30 条 · 罚款区间](数值规则.lean#L52) · [第 31 条 · 罚款区间](条文补录001.lean#L413) · [第 32 条 · 义务](行为规范001.lean#L197) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 36 条 · 何时开始施行](条文补录001.lean#L428) |
| [营口市大气污染防治条例](原文/营口市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L155) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L204) · [第 7 条 · 规定要求核对](条文补录1401.lean#L91) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 9 条 · 可选办理方式](条文补录3101.lean#L138) · [第 10 条 · 主体许可行为](条文补录901.lean#L103) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 义务](行为规范001.lean#L208) · [第 14 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L212) · [第 16 条 · 义务](行为规范001.lean#L216) · [第 17 条 · 禁止](行为规范001.lean#L220) · [第 18 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 19 条 · 规定要求核对](条文补录1401.lean#L104) · [第 20 条 · 义务](行为规范001.lean#L224) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 23 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 24 条 · 义务](行为规范001.lean#L228) · [第 25 条 · 义务](行为规范001.lean#L232) · [第 26 条 · 义务](行为规范001.lean#L236) · [27](营口市大气污染防治条例.lean#L11) · [第 28 条 · 并列三项任务](条文补录1101.lean#L221) · [第 29 条 · 办理程度核对](条文补录2501.lean#L91) · [第 30 条 · 规划方案核对](条文补录1401.lean#L117) · [第 31 条 · 义务](行为规范001.lean#L240) · [第 32 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L244) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 36 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 37 条 · 办理程度核对](条文补录2501.lean#L104) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 41 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 42 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 44 条 · 分项义务](条文补录301.lean#L171) · [第 45 条 · 按项核对办理要求](条文补录9301.lean#L29) · [46](营口市大气污染防治条例.lean#L28) · [第 47 条 · 周期办理](条文补录1201.lean#L117) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 49 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 51 条 · 及时办理](条文补录1201.lean#L130) · [第 52 条 · 义务](行为规范001.lean#L248) · [第 53 条 · 义务](行为规范001.lean#L252) · [第 54 条 · 分句条件义务](条文补录601.lean#L118) · [第 55 条 · 法律法规转致](条文补录1001.lean#L143) · [第 56 条 · 罚款区间](数值规则.lean#L66) · [第 57 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 58 条 · 罚款区间](条文补录001.lean#L441) · [第 59 条 · 责令事项核对](条文补录2601.lean#L12) · [第 60 条 · 罚款区间](条文补录001.lean#L454) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 62 条 · 任一情形](条文补录001.lean#L468) · [第 63 条 · 何时开始施行](条文补录001.lean#L486) |
| [营口市文明行为促进条例](原文/营口市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3c46ab951885) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L207) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L223) · [第 7 条 · 职责分工事项](条文补录801.lean#L71) · [第 8 条 · 办理程度核对](条文补录2501.lean#L117) · [第 9 条 · 办理程度核对](条文补录2501.lean#L130) · [第 10 条 · 禁止行为](条文补录001.lean#L562) · [第 11 条 · 分项禁止](条文补录301.lean#L246) · [第 12 条 · 禁止行为](条文补录001.lean#L581) · [第 13 条 · 禁止行为](条文补录001.lean#L600) · [第 14 条 · 禁止行为](条文补录001.lean#L617) · [第 15 条 · 禁止行为](条文补录001.lean#L634) · [第 16 条 · 禁止行为](条文补录001.lean#L652) · [第 17 条 · 禁止行为](条文补录001.lean#L669) · [第 18 条 · 禁止行为](条文补录001.lean#L687) · [第 19 条 · 禁止行为](条文补录001.lean#L704) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 21 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 22 条 · 明示途径核对](条文补录2701.lean#L64) · [第 23 条 · 鼓励事项](条文补录1501.lean#L194) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 25 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 26 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 27 条 · 并列义务](条文补录401.lean#L145) · [第 28 条 · 制定编制主体](条文补录2201.lean#L51) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 30 条 · 义务](行为规范001.lean#L290) · [第 31 条 · 义务](行为规范001.lean#L294) · [第 32 条 · 义务](行为规范001.lean#L298) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 并列四项任务](条文补录1101.lean#L234) · [第 35 条 · 义务](行为规范001.lean#L302) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 37 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L41) · [40](营口市文明行为促进条例.lean#L11) · [第 41 条 · 责令事项核对](条文补录2601.lean#L26) · [第 42 条 · 何时开始施行](条文补录14202.lean#L73) |
| [营口市气象灾害防御条例](原文/营口市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601933e1d8b560963) | 25 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列四项任务](条文补录1101.lean#L247) · [第 6 条 · 办理程度核对](条文补录2501.lean#L143) · [第 7 条 · 组织活动](条文补录1701.lean#L103) · [第 8 条 · 组织活动](条文补录1701.lean#L116) · [第 9 条 · 会同办理](条文补录1201.lean#L156) · [第 10 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 11 条 · 并列四项任务](条文补录1101.lean#L260) · [12](营口市气象灾害防御条例.lean#L11) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 14 条 · 并列四项任务](条文补录1101.lean#L273) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 并列两项任务](条文补录1101.lean#L286) · [第 18 条 · 层级履行核对](条文补录4701.lean#L238) · [第 19 条 · 分句条件义务](条文补录601.lean#L131) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 罚款区间](数值规则.lean#L92) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 24 条 · 法律法规转致](条文补录1001.lean#L195) · [第 25 条 · 何时开始施行](条文补录001.lean#L724) |
| [营口市河流水污染防治条例](原文/营口市河流水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L267) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 协助职责核对](条文补录2801.lean#L156) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L309) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 11 条 · 义务](行为规范001.lean#L313) · [第 12 条 · 期限余量](数值规则.lean#L106) · [第 13 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L317) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 16 条 · 条件义务](条文补录401.lean#L158) · [第 17 条 · 阶段义务](条文补录501.lean#L106) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 19 条 · 鼓励事项](条文补录1501.lean#L208) · [第 20 条 · 义务](行为规范001.lean#L321) · [第 21 条 · 制定文件](条文补录1601.lean#L311) · [第 22 条 · 及时办理](条文补录1201.lean#L169) · [第 23 条 · 义务](行为规范001.lean#L325) · [第 24 条 · 义务](行为规范001.lean#L329) · [25](营口市河流水污染防治条例.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L333) · [第 27 条 · 义务](行为规范001.lean#L337) · [第 28 条 · 义务](行为规范001.lean#L341) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 30 条 · 并列行为核对](条文补录2301.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L345) · [第 32 条 · 义务](行为规范001.lean#L349) · [第 33 条 · 条件义务](条文补录401.lean#L171) · [第 34 条 · 义务](行为规范001.lean#L353) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 义务](行为规范001.lean#L357) · [第 38 条 · 并列行为核对](条文补录2301.lean#L54) · [第 39 条 · 义务](行为规范001.lean#L361) · [第 40 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 43 条 · 义务](行为规范001.lean#L365) · [第 44 条 · 义务](行为规范001.lean#L369) · [第 45 条 · 分句条件义务](条文补录601.lean#L144) · [第 46 条 · 分句条件义务](条文补录601.lean#L157) · [第 47 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [48](营口市河流水污染防治条例.lean#L32) · [第 49 条 · 何时开始施行](条文补录14202.lean#L90) |
| [营口市物业管理条例](原文/营口市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5906adf841bc) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L376) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 条件义务](条文补录401.lean#L184) · [第 9 条 · 规定要求核对](条文补录1401.lean#L130) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 13 条 · 禁止行为](条文补录001.lean#L737) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 15 条 · 免费办理](条文补录1201.lean#L182) · [第 16 条 · 任一情形](条文补录001.lean#L753) · [第 17 条 · 数量上限](条文补录101.lean#L99) · [第 18 条 · 期限余量](数值规则.lean#L121) · [第 19 条 · 条件义务](条文补录401.lean#L197) · [20](营口市物业管理条例.lean#L60) · [第 21 条 · 日数余量](条文补录001.lean#L770) · [22](营口市物业管理条例.lean#L11) · [第 23 条 · 条件禁止](条文补录401.lean#L210) · [第 24 条 · 选项和义务分句分别核对](条文补录10301.lean#L76) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 26 条 · 数量上限](条文补录101.lean#L111) · [第 27 条 · 条件义务](条文补录401.lean#L223) · [第 28 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L92) · [第 29 条 · 禁止行为](条文补录001.lean#L796) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 32 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 33 条 · 分项禁止](条文补录301.lean#L283) · [第 34 条 · 日数余量](条文补录001.lean#L815) · [第 35 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 37 条 · 条件义务](条文补录401.lean#L236) · [第 38 条 · 义务](行为规范001.lean#L380) · [第 39 条 · 办理管理主体](条文补录2201.lean#L64) · [40](营口市物业管理条例.lean#L35) · [第 41 条 · 义务](行为规范001.lean#L384) · [第 42 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 43 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 44 条 · 公示公开要求](条文补录2401.lean#L50) · [第 45 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 46 条 · 决定审批主体](条文补录2201.lean#L77) · [第 47 条 · 并列三项任务](条文补录1101.lean#L299) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 49 条 · 可选组织及规划](条文补录3101.lean#L208) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 51 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 52 条 · 层级履行核对](条文补录4701.lean#L253) · [第 53 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 54 条 · 分项义务](条文补录301.lean#L307) · [第 55 条 · 首项核对列明工作](条文补录17501.lean#L12) · [第 56 条 · 条件义务](条文补录401.lean#L249) · [第 57 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 58 条 · 法律法规转致](条文补录1001.lean#L208) · [第 59 条 · 限期指令核对](条文补录2601.lean#L40) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 61 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L25) · [第 62 条 · 何时开始施行](条文补录14202.lean#L104) |
| [营口市辽河老街历史文化街区保护条例](原文/营口市辽河老街历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfca60250baa) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 4 条 · 义务](行为规范001.lean#L391) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 7 条 · 义务](行为规范001.lean#L395) · [第 8 条 · 义务](行为规范001.lean#L399) · [第 9 条 · 义务](行为规范001.lean#L403) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 12 条 · 义务](行为规范001.lean#L407) · [第 13 条 · 数量下限](条文补录101.lean#L124) · [第 14 条 · 义务](行为规范001.lean#L411) · [第 15 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 数量下限](条文补录101.lean#L136) · [第 18 条 · 规划方案核对](条文补录1401.lean#L143) · [第 19 条 · 社会公开](条文补录1201.lean#L195) · [第 20 条 · 义务](行为规范001.lean#L415) · [第 21 条 · 义务](行为规范001.lean#L419) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 禁止](行为规范001.lean#L423) · [第 25 条 · 并列依据核对](条文补录2301.lean#L68) · [第 26 条 · 直接负责事项](条文补录801.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L427) · [第 28 条 · 条件下的义务与禁止](条文补录601.lean#L196) · [第 29 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [30](营口市辽河老街历史文化街区保护条例.lean#L11) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 32 条 · 条件义务](条文补录401.lean#L262) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 34 条 · 义务](行为规范001.lean#L431) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 36 条 · 法律法规转致](条文补录1001.lean#L234) · [第 37 条 · 罚款区间](条文补录001.lean#L828) · [第 38 条 · 罚款区间](数值规则.lean#L135) · [第 39 条 · 完整前件与指定办理分支](条文补录14201.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L846) |
| [营口市非物质文化遗产保护条例](原文/营口市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469f0e5876e10) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 主体许可行为](条文补录901.lean#L142) · [第 7 条 · 并列行为核对](条文补录2301.lean#L82) · [8](营口市非物质文化遗产保护条例.lean#L11) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 12 条 · 周期办理](条文补录1201.lean#L208) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 14 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L438) · [第 16 条 · 义务](行为规范001.lean#L442) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 19 条 · 法律法规转致](条文补录1001.lean#L247) · [第 20 条 · 何时开始施行](条文补录001.lean#L859) |
| [营口市饮用水水源保护区污染防治条例](原文/营口市饮用水水源保护区污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181983199e801983f8dd105539d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L449) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 义务](行为规范001.lean#L453) · [第 7 条 · 并列三项任务](条文补录1101.lean#L312) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 普遍禁止](条文补录701.lean#L92) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 14 条 · 标准规范核对](条文补录1401.lean#L156) · [15](营口市饮用水水源保护区污染防治条例.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L457) · [第 17 条 · 义务](行为规范001.lean#L461) · [第 18 条 · 义务](行为规范001.lean#L465) · [第 19 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L469) · [第 21 条 · 义务](行为规范001.lean#L473) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 23 条 · 立即办理](条文补录1201.lean#L221) · [第 24 条 · 分句条件义务](条文补录601.lean#L209) · [25](营口市饮用水水源保护区污染防治条例.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L872) · [第 27 条 · 任一情形](条文补录001.lean#L887) · [第 28 条 · 何时开始施行](条文补录14202.lean#L118) |
| [营口市地热水资源管理条例](原文/营口市地热水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd391fb92d33) | 22 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 并列两项任务](条文补录1101.lean#L208) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 8 条 · 义务](行为规范001.lean#L116) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 并列依据核对](条文补录2301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 期限余量](数值规则.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L124) · [第 16 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 22 条 · 何时开始施行](条文补录001.lean#L69) |
| [营口市家政服务条例](原文/营口市家政服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef6518b799e) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 义务](行为规范001.lean#L259) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 义务](行为规范001.lean#L263) · [第 8 条 · 义务](行为规范001.lean#L267) · [第 9 条 · 义务](行为规范001.lean#L271) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 11 条 · 禁止行为](条文补录001.lean#L499) · [第 12 条 · 义务](行为规范001.lean#L275) · [第 13 条 · 义务](行为规范001.lean#L279) · [第 14 条 · 可选办理方式](条文补录3101.lean#L152) · [第 15 条 · 禁止行为](条文补录001.lean#L516) · [第 16 条 · 如实提供](条文补录1201.lean#L143) · [第 17 条 · 权利和权利分句分别核对](条文补录10301.lean#L60) · [第 18 条 · 禁止行为](条文补录001.lean#L533) · [第 19 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L132) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L166) · [第 22 条 · 主体许可行为](条文补录901.lean#L116) · [第 23 条 · 按项核对列明工作](条文补录9301.lean#L46) · [第 24 条 · 组织实施主体](条文补录2201.lean#L38) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 义务](行为规范001.lean#L283) · [第 27 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 28 条 · 主体许可行为](条文补录901.lean#L129) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 31 条 · 罚款区间](数值规则.lean#L79) · [第 32 条 · 罚款上限](条文补录101.lean#L88) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 34 条 · 何时开始施行](条文补录001.lean#L549) |
| [营口市机动车停车管理条例](原文/营口市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ddcab0cb77f19) | 待核 | [原文第 43 行](原文/营口市机动车停车管理条例.md?plain=1#L43) · [节选 · 适用范围](条文节选.lean#L8) |
| [营口市生活垃圾分类管理条例](原文/营口市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd3f03790d9a) | 待核 | [原文第 46 行](原文/营口市生活垃圾分类管理条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L28) |

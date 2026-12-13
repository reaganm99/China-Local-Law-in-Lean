# 辽宁省地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **199 件**。其中 192 件合计 **7,515 条**，7 件条数待核。已开始 192 件，含 5787 条规则和 46 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中国（辽宁）自由贸易试验区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a)

索引公布日 2018-07-25，施行日 2018-10-01。

> 第九条　片区所在市人民政府在片区设立管理机构，由其负责具体实施片区发展规划，决定片区发展的重大问题，统筹推进片区改革试点工作和承担片区的规划、建设、运行与管理等具体事务，并可以结合实际，开展自贸试验区改革创新工作。

[第 9 条 · 片区发展规划与改革试点 · 查看 Lean 形式化](中国（辽宁）自由贸易试验区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 片区发展规划与改革试点。片区管理机构具体实施发展规划，统筹改革试点。 -/
inductive AreaDuty where
  | developmentPlan | reformPilot | provincialApproval
  deriving DecidableEq

def areaOfficeDuty (duty : AreaDuty) : Bool :=
  match duty with
  | .developmentPlan | .reformPilot => true
  | .provincialApproval => false

theorem zoneOfficeHasPlanningAndPilotDuties :
    areaOfficeDuty .developmentPlan = true ∧ areaOfficeDuty .reformPilot = true :=
  ⟨rfl, rfl⟩

example : areaOfficeDuty .reformPilot = true := rfl
example : areaOfficeDuty .provincialApproval = false := rfl
```

</details>

> 第五十二条　自贸试验区应当建立与省、市的企业信用信息平台相对接的自贸试验区企业信用信息数据库及信用公示平台，完善守信激励和失信惩戒机制，建立市场主体信用信息记录、公开、共享制度，实现司法信息、政务信息和商务信息的互通、高效。

[第 52 条 · 企业信用信息平台对接 · 查看 Lean 形式化](中国（辽宁）自由贸易试验区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业信用信息平台对接。自贸试验区建立企业信用信息数据库和信用公示平台，并与省、市平台对接。 -/
def creditPlatformLinks (provinceLink cityLink : Bool) : Bool :=
  provinceLink && cityLink

theorem platformRequiresBothLinks (provinceLink cityLink : Bool)
    (linked : creditPlatformLinks provinceLink cityLink = true) :
    provinceLink = true ∧ cityLink = true := by
  cases provinceLink <;> cases cityLink <;>
    simp_all [creditPlatformLinks]

example : creditPlatformLinks true true = true := rfl
example : creditPlatformLinks true false = false := rfl
```

</details>

### [辽宁沿海经济带发展促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956)

索引公布日 2010-05-28。

> 第二条　沿海经济带范围包括大连、丹东、锦州、营口、盘锦、葫芦岛六个沿海城市所辖的行政区域。

[第 2 条 · 六市行政区域 · 查看 Lean 形式化](辽宁沿海经济带发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 六市行政区域。依所属市判断沿海经济带地域范围 -/
inductive City
  | dalian | dandong | jinzhou | yingkou | panjin | huludao | other

def coastalArea : City → Bool
  | .dalian | .dandong | .jinzhou | .yingkou | .panjin | .huludao => true
  | .other => false

theorem coastalArea_byCity (city : City) :
    coastalArea city = true ↔
      city = .dalian ∨ city = .dandong ∨ city = .jinzhou ∨
      city = .yingkou ∨ city = .panjin ∨ city = .huludao := by
  cases city <;> simp [coastalArea]

example : coastalArea .panjin = true := rfl
example : coastalArea .other = false := rfl
```

</details>

> 第五条　沿海经济带实行统一规划、分级负责、统筹协调、运转灵活的管理体制。

[第 5 条 · 管理体制 · 查看 Lean 形式化](辽宁沿海经济带发展促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理体制。核对统一规划、分级负责、统筹协调、运转灵活四项 -/
def managementFeatures (unifiedPlanning tieredResponsibility
    coordinatedAdministration flexibleOperation : Bool) : Bool :=
  unifiedPlanning && tieredResponsibility && coordinatedAdministration && flexibleOperation

theorem managementFeatures_iff (planning responsibility coordination operation : Bool) :
    managementFeatures planning responsibility coordination operation = true ↔
      planning = true ∧ responsibility = true ∧ coordination = true ∧ operation = true := by
  simp [managementFeatures, Bool.and_eq_true, and_assoc]

example : managementFeatures true true true true = true := rfl
example : managementFeatures true false true true = false := rfl
```

</details>

### [辽宁省专利条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18)

索引公布日 2022-04-21，施行日 2022-04-21。

> 第二十二条　专利管理部门处理专利案件（含调解专利纠纷、处理专利侵权纠纷、查处假冒专利行为，下同）按照下列分工执行：
> （一）省专利管理部门负责全省范围内有重大影响的案件；依申请处理行为发生地涉及两个以上市的案件；
> （二）市专利管理部门负责本市行政区域内发生的专利案件；
> （三）县专利管理部门负责由上级专利管理部门委托的查处假冒专利行为、调解专利纠纷的案件。

[第 22 条 · 第一项 · 查看 Lean 形式化](辽宁省专利条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项。省专利管理部门负责全省有重大影响的案件，以及依申请处理且行为发生地涉及至少两个市的案件 -/
def provincialPatentCase (majorImpact requested : Bool) (cities : Nat) : Prop :=
  majorImpact = true ∨ (requested = true ∧ 2 ≤ cities)

theorem provincialPatentCaseWithoutMajorImpact (requested : Bool) (cities : Nat) :
    provincialPatentCase false requested cities ↔ requested = true ∧ 2 ≤ cities := by
  simp [provincialPatentCase]

example : provincialPatentCase false true 2 := by unfold provincialPatentCase; decide
example : ¬ provincialPatentCase false true 1 := by unfold provincialPatentCase; decide
example : ¬ provincialPatentCase false false 3 := by unfold provincialPatentCase; decide
example : provincialPatentCase true false 1 := by unfold provincialPatentCase; decide
```

</details>

> 第二十九条　发展改革、经济和信息化、科学技术等行政部门应当将拥有专利的质量和数量，作为财政资金支持的研究开发、技术改造、高新技术产业化等项目立项和审批的重要条件，作为工程研究中心、工程技术中心、企业技术中心、重点实验室、工程实验室等认定和考核的指标。

[第 29 条 · 财政资金支持项目的立项和审批 · 查看 Lean 形式化](辽宁省专利条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政资金支持项目的立项和审批。有关行政部门应当把专利质量与数量同时作为重要条件 -/
def patentProjectCriteriaMet (coveredProject qualityIncluded quantityIncluded : Bool) : Prop :=
  coveredProject = true → qualityIncluded = true ∧ quantityIncluded = true

theorem patentQuantityRequiredWithQuality (quantityIncluded : Bool) :
    patentProjectCriteriaMet true true quantityIncluded ↔ quantityIncluded = true := by
  simp [patentProjectCriteriaMet]

example : patentProjectCriteriaMet true true true := by unfold patentProjectCriteriaMet; decide
example : ¬ patentProjectCriteriaMet true true false := by unfold patentProjectCriteriaMet; decide
example : ¬ patentProjectCriteriaMet true false true := by unfold patentProjectCriteriaMet; decide
```

</details>

### [辽宁省东水济辽工程管理条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282)

索引公布日 2020-04-01，施行日 2020-04-01。

> 第八条　任何单位和个人对危害工程安全等违法行为均有权举报。有关部门应当公布举报电话、电子邮箱等，接到举报后及时调查处理，并向举报人反馈，为其保密。
> 对工程管理做出突出贡献的单位和个人，由有关部门给予表彰或者奖励。
> 工程保护

[第 8 条 · 工程管理贡献表彰 · 查看 Lean 形式化](辽宁省东水济辽工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程管理贡献表彰。有关部门对作出突出贡献的单位和个人给予表彰或者奖励 -/
def recognitionDutyMet (outstandingContribution commended awarded : Prop) : Prop :=
  outstandingContribution → commended ∨ awarded

theorem awardMeetsRecognitionDuty (outstandingContribution commended awarded : Prop)
    (h : awarded) : recognitionDutyMet outstandingContribution commended awarded :=
  fun _ => Or.inr h

example : recognitionDutyMet True False True := by
  unfold recognitionDutyMet
  decide

example : ¬ recognitionDutyMet True False False := by
  unfold recognitionDutyMet
  decide
```

</details>

> 第二十条　出现严重危害供水工程及其附属设施安全等紧急情况抢修、抢险，需要使用相邻土地或者设施的，工程管理单位可以先行使用，但应当及时告知该土地或者设施的所有权人、使用权人，并于事后恢复原状或者依法办理相关手续。需要采伐林木的，可以先行采伐，但应当自紧急情况结束之日起十五日内报告林业草原主管部门，并依法补办相关手续；造成损失的，应当依法予以补偿。
> 水量调配

[第 20 条 · 相邻土地或设施先行使用的告知和事后处理 · 查看 Lean 形式化](辽宁省东水济辽工程管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相邻土地或设施先行使用的告知和事后处理。紧急先行使用相邻土地或设施后，须及时告知所有权人、使用权人，并恢复原状或者依法办理相关手续 -/
def adjacentUseDutiesMet
    (used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted : Prop) : Prop :=
  used → ownerNotifiedInTime ∧ userNotifiedInTime ∧ (restored ∨ proceduresCompleted)

theorem missingUserNoticeDefeatsCompliance
    (used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted : Prop)
    (hUsed : used) (hNotice : ¬ userNotifiedInTime) :
    ¬ adjacentUseDutiesMet used ownerNotifiedInTime userNotifiedInTime restored proceduresCompleted :=
  fun h => hNotice (h hUsed).2.1

example : adjacentUseDutiesMet True True True False True := by
  unfold adjacentUseDutiesMet
  decide

example : ¬ adjacentUseDutiesMet True True False True False := by
  unfold adjacentUseDutiesMet
  decide
```

</details>

### [辽宁省中医药条例](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea)

索引公布日 2023-11-17，施行日 2024-01-01。

> 第三十四条　市、县人民政府结合本地区实际，发挥道地中药材资源优势，推动中医药产业集聚区建设，培育中医药全产业链发展的产业集群。
> 省、市、县人民政府应当发展中药材现代商贸服务，加强中药材流通集散体系建设，支持有条件的地方建设集标准化加工、包装、仓储、质量检验、电子商务、物流配送于一体的中药材仓储中心及现代中药材物流基地。

[第 34 条 · 两款中的地方政府产业和商贸职责 · 查看 Lean 形式化](辽宁省中医药条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款中的地方政府产业和商贸职责。市县适用产业集聚建设职责；省市县承担商贸和流通体系职责，对有条件地方承担仓储及物流基地建设支持职责 -/
inductive IndustryGovernment where
  | province | city | county | other

structure IndustryDuties where
  industryCluster : Bool
  commerceAndDistribution : Bool
  storageAndLogisticsSupport : Bool
  deriving DecidableEq

def industryDuties (level : IndustryGovernment) (eligibleLocality : Bool) : IndustryDuties :=
  match level with
  | .province => ⟨false, true, eligibleLocality⟩
  | .city | .county => ⟨true, true, eligibleLocality⟩
  | .other => ⟨false, false, false⟩

theorem countyIndustryAndTradeDuties (eligibleLocality : Bool) :
    industryDuties .county eligibleLocality = ⟨true, true, eligibleLocality⟩ := rfl

example : industryDuties .city true = ⟨true, true, true⟩ := by decide
example : industryDuties .province false = ⟨false, true, false⟩ := by decide
```

</details>

> 第三十九条　省、市科技部门应当将中医药科学研究和技术研发纳入科技创新规划，支持建设中医药技术创新中心、重点实验室等科技创新平台。
> 省科技部门应当会同中医药主管部门完善中医药科技管理机制和科研评价体系，对中医药科研项目立项、评审、奖励给予扶持。
> 中医药主管部门应当会同科技等部门健全中医药科技成果的评价和转化机制，促进中医药科技成果转化和推广。

[第 39 条 · 前三款中的科技部门和中医药主管部门职责 · 查看 Lean 形式化](辽宁省中医药条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前三款中的科技部门和中医药主管部门职责。省市科技部门承担创新规划与平台支持职责；省科技部门承担会同完善科研管理等职责；中医药主管部门承担会同健全成果评价转化机制的职责 -/
inductive ScienceOffice where
  | provincialScience | cityScience | medicineAuthority | other

inductive ScienceDuty where
  | innovationPlanningAndPlatforms | jointResearchManagement | jointResultsEvaluationAndTransfer
  deriving DecidableEq

def scienceDuties : ScienceOffice → List ScienceDuty
  | .provincialScience => [.innovationPlanningAndPlatforms, .jointResearchManagement]
  | .cityScience => [.innovationPlanningAndPlatforms]
  | .medicineAuthority => [.jointResultsEvaluationAndTransfer]
  | .other => []

theorem cityScienceDepartmentPlanningDuties :
    ScienceDuty.innovationPlanningAndPlatforms ∈ scienceDuties .cityScience ∧
    ScienceDuty.jointResearchManagement ∉ scienceDuties .cityScience := by
  simp [scienceDuties]

example : scienceDuties .provincialScience =
    [.innovationPlanningAndPlatforms, .jointResearchManagement] := by decide
example : ScienceDuty.innovationPlanningAndPlatforms ∉ scienceDuties .medicineAuthority := by decide
```

</details>

### [辽宁省义务教育条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b)

国家库快照版本 4028abcc6127779301612800402f418b。

> 第二十九条　任何组织和个人不得违反国家教育行政部门规定的审批程序，擅自要求学校开设地方课程和专题教育课，不得组织学生购买未列入地方课程和专题教育课的有关书籍和资料。

[第 29 条 · 学校课程审批及学生资料采购 · 查看 Lean 形式化](辽宁省义务教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校课程审批及学生资料采购。要求开设地方课程或专题教育课须遵守审批程序，组织学生购买相关书籍资料须以列入课程为前提。 -/
def curriculumProhibition (requestsCourse followsProcedure organizesPurchase listedMaterial : Bool) : Bool :=
  (requestsCourse && !followsProcedure) || (organizesPurchase && !listedMaterial)

theorem unapprovedRequestAndUnlistedPurchaseProhibited (listed : Bool) :
    curriculumProhibition true false true listed = true := by
  rfl

example : curriculumProhibition false false true false = true := by decide
example : curriculumProhibition true true true true = false := by decide
```

</details>

> 第三十六条　省、市、县人民政府设立义务教育均衡发展专项资金，主要用于支持农村学校改善办学条件和城市薄弱学校改造。
> 依法征收的城市教育费附加和地方教育费，应当主要用于改善义务教育阶段办学条件。

[第 36 条 · 政府专项资金及教育费安排 · 查看 Lean 形式化](辽宁省义务教育条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府专项资金及教育费安排。省市县政府设立专项资金，主要支持农村学校改善和城市薄弱学校改造。依法征收的两类教育费主要用于改善义务教育阶段办学条件。 -/
def fundingArrangement (fundEstablished targetsDesignatedSchools feesLawfullyCollected feesImproveCompulsorySchools : Bool) : Prop :=
  fundEstablished = true ∧ targetsDesignatedSchools = true ∧
    (feesLawfullyCollected = true → feesImproveCompulsorySchools = true)

theorem lawfulEducationFeesImproveCompulsorySchoolConditions
    {fund targets collected improves : Bool}
    (arrangement : fundingArrangement fund targets collected improves)
    (lawful : collected = true) : improves = true :=
  arrangement.2.2 lawful

example : fundingArrangement true true true true := by
  unfold fundingArrangement
  decide
example : ¬ fundingArrangement true true true false := by
  unfold fundingArrangement
  decide
```

</details>

### [辽宁省乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97)

索引公布日 2025-09-26，施行日 2025-12-01。

> 第二十二条　省、市、县人民政府应当持续深化供销合作社综合改革，强化为农服务功能，支持基层供销社建设，鼓励供销合作社与农村集体经济组织、农民专业合作社融合发展，加强与农民利益联结，加快建成服务农民生产生活的综合平台。

[第 22 条 · 供销合作社综合改革 · 查看 Lean 形式化](辽宁省乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供销合作社综合改革。省、市、县人民政府推进改革时同时承担支持基层供销社建设与鼓励组织融合发展的职责。 -/
def supplyCooperativeActions (supportsLocalBranches encouragesIntegration : Bool) : Bool :=
  supportsLocalBranches && encouragesIntegration

theorem supplyCooperativeNeedsBoth (support integration : Bool) :
    supplyCooperativeActions support integration = true ↔
      support = true ∧ integration = true := by
  cases support <;> cases integration <;> simp [supplyCooperativeActions]

example : supplyCooperativeActions true true = true := rfl
example : supplyCooperativeActions true false = false := rfl
```

</details>

> 第四十二条　省、市、县人民政府应当落实城乡统筹的社会保障制度，健全城乡居民基本养老保险待遇确定和基础养老金标准正常调整机制，支持农民按照规定参加城乡居民基本养老保险、基本医疗保险，鼓励具备条件的灵活就业人员和农业产业化从业人员参加职工基本养老保险、职工基本医疗保险等社会保险，做好农村特困人员供养工作，加强对农村妇女和老年人以及残疾人、困境儿童等群体的关爱服务，支持发展农村普惠型养老服务和互助性养老。

[第 42 条 · 农业与灵活就业从业人员社会保险 · 查看 Lean 形式化](辽宁省乡村振兴促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业与灵活就业从业人员社会保险。从业人员属于灵活就业或农业产业化从业类别且具备条件的，纳入政府鼓励参保对象。 -/
def encourageEmployeeInsurance (flexible agriculturalIndustrial eligible : Bool) : Bool :=
  (flexible || agriculturalIndustrial) && eligible

theorem employeeInsuranceNeedsEligibility (flexible agriculturalIndustrial eligible : Bool) :
    encourageEmployeeInsurance flexible agriculturalIndustrial eligible = true ↔
      (flexible = true ∨ agriculturalIndustrial = true) ∧ eligible = true := by
  cases flexible <;> cases agriculturalIndustrial <;> cases eligible <;>
    simp [encourageEmployeeInsurance]

example : encourageEmployeeInsurance false true true = true := rfl
example : encourageEmployeeInsurance true true false = false := rfl
example : encourageEmployeeInsurance false false true = false := rfl
```

</details>

### [辽宁省乡镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第二十一条　乡、镇人民代表大会主席团对本级人民代表大会负责并报告工作。

[第 21 条 · 乡镇人大主席团责任 · 查看 Lean 形式化](辽宁省乡镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人大主席团责任。主席团须同时对本级人大负责并向其报告工作 -/
def fulfillsPresidiumDuties (accountableToAssembly reportsToAssembly : Bool) : Bool :=
  accountableToAssembly && reportsToAssembly

theorem reportingAloneInsufficient (reports : Bool) :
    fulfillsPresidiumDuties false reports = false := by
  cases reports <;> decide

example : fulfillsPresidiumDuties true true = true := by decide
example : fulfillsPresidiumDuties true false = false := by decide
```

</details>

> 第三十二条　乡、镇人民代表大会的会议经费及本级人民代表大会代表在履行代表职责时的各项活动经费，由本级财政开支。

[第 32 条 · 乡镇人大经费 · 查看 Lean 形式化](辽宁省乡镇人民代表大会工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇人大经费。人大会议经费和本级代表履职活动经费由本级财政开支 -/
inductive Expense where
  | assemblyMeeting
  | representativeActivity (sameLevel officialDuty : Bool)
  | other

def paidBySameLevelTreasury : Expense → Bool
  | .assemblyMeeting => true
  | .representativeActivity sameLevel officialDuty => sameLevel && officialDuty
  | .other => false

theorem officialActivityLocallyFunded (sameLevel : Bool) :
    paidBySameLevelTreasury (.representativeActivity sameLevel true) = sameLevel := by
  cases sameLevel <;> decide

example : paidBySameLevelTreasury .assemblyMeeting = true := by decide
example : paidBySameLevelTreasury (.representativeActivity true false) = false := by decide
```

</details>

### [辽宁省人力资源市场条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779)

索引公布日 2024-11-29，施行日 2025-02-01。

> 第十一条　省、市、县人民政府及其有关部门充分发挥人力资源市场引才荐才的作用，吸引集聚各类人才，围绕国家重大战略、本省重大工程和项目，根据重点产业、新兴产业、未来产业等方面的人才需求，积极引育高层次、高技能和急需紧缺人才。

[第 11 条 · 人才引育的行政范围 · 查看 Lean 形式化](辽宁省人力资源市场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人才引育的行政范围。按省、市、县人民政府及其有关部门和三类人才建模 -/
inductive TalentAuthority
  | province | city | county | other

def article11PriorityTalent (authority : TalentAuthority) (highLevel highSkill urgentShortage : Bool) : Bool :=
  match authority with
  | .province | .city | .county => highLevel || highSkill || urgentShortage
  | .other => false

theorem article11_priority_talent (authority : TalentAuthority) (highLevel highSkill : Bool)
    (localAuthority : authority ≠ .other) :
    article11PriorityTalent authority highLevel highSkill true = true := by
  cases authority <;> simp_all [article11PriorityTalent]

example : article11PriorityTalent .county false true false = true := by decide
example : article11PriorityTalent .other true true true = false := by decide
example : article11PriorityTalent .city false false false = false := by decide
```

</details>

> 第十五条　市、县人民政府根据本行政区域实际，组织有关部门建设区域性行业性零工市场、功能化便捷化零工驿站，搭建灵活就业人员用工服务平台，创新开展线上线下相结合的零工服务方式，强化零工岗位收集、供需对接，开展技能培训、就业创业指导、困难帮扶服务，推动零工市场便利化、规范化发展。

[第 15 条 · 零工服务中岗位收集和供需对接 · 查看 Lean 形式化](辽宁省人力资源市场条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零工服务中岗位收集和供需对接。市、县人民政府组织有关部门强化这两项工作 -/
def article15EmploymentMatching (cityGovernment countyGovernment gathersPostings matchesSupplyDemand : Bool) : Bool :=
  (cityGovernment || countyGovernment) && gathersPostings && matchesSupplyDemand

theorem article15_matching_pair (city county collects aligns : Bool)
    (h : article15EmploymentMatching city county collects aligns = true) :
    collects = true ∧ aligns = true := by
  simp [article15EmploymentMatching, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : article15EmploymentMatching false true true true = true := by decide
example : article15EmploymentMatching true false true false = false := by decide
example : article15EmploymentMatching false false true true = false := by decide
```

</details>

### [辽宁省人口与计划生育条例](https://wjw.shenyang.gov.cn/zwgk/fdzdgknr/rkjcyjtfz/202208/t20220803_3794939.html)

2021年11月26日第六次修正。

> 第十九条　依法办理婚姻登记的夫妻，除享受国家规定的婚假外，增加婚假七日；符合本条例规定生育子女的，女方除享受国家规定的产假外，增加产假六十日，男方享有护理假二十日。子女不满三周岁的夫妻，每年分别享受累计十日的育儿假。休假期间工资照发，福利待遇不变。
> 获得《独生子女父母光荣证》的夫妻年满六十周岁后住院治疗的，其子女所在单位应当支持其子女照料陪护，给予其子女每年累计不超过十五日的照料假。照料假期间，可以享受与在岗人员同等的待遇。

[第 19 条 · 第二款 · 查看 Lean 形式化](辽宁省人口与计划生育条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def fits (used requested : Nat) : Prop :=
  0 < requested ∧ used + requested ≤ 15

theorem fits_iff (used requested : Nat) :
    fits used requested ↔ 1 ≤ requested ∧ requested ≤ 15 - used := by
  unfold fits
  omega

example : fits 13 2 := by unfold fits; decide
example : ¬ fits 13 3 ∧ ¬ fits 16 1 := by unfold fits; decide
```

</details>

### [辽宁省人民代表大会代表建议、批评和意见工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5)

索引公布日 2016-08-03。

> 第十二条　对同一问题代表意见有分歧，分别提出建议、批评和意见的，应当由省人大常委会代表工作机构协调后，交有关机关、组织研究处理。

[第 12 条 · 分歧意见的协调和交办 · 查看 Lean 形式化](辽宁省人民代表大会代表建议、批评和意见工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分歧意见的协调和交办。对同一问题意见有分歧且分别提出时，由省人大常委会代表工作机构先协调，再交有关机关、组织研究处理 -/
def referralSteps (sameIssue differingViews submittedSeparately : Bool) : List String :=
  if sameIssue && differingViews && submittedSeparately then ["协调", "交办"] else []

theorem coordination_precedes_referral :
    referralSteps true true true = ["协调", "交办"] := rfl

example : referralSteps true true true = ["协调", "交办"] := rfl
example : referralSteps true true false = [] := rfl
```

</details>

> 第二十条　对省人大常委会督办的代表建议、批评和意见，以及综合性强、涉及面广、处理难度大或者问题反映比较集中的代表建议、批评和意见，承办单位应当作为重点，由主要负责人负责研究处理，并应当邀请相关代表参与研究。

[第 20 条 · 建议、批评和意见的重点办理 · 查看 Lean 形式化](辽宁省人民代表大会代表建议、批评和意见工作条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建议、批评和意见的重点办理。省人大常委会督办或符合四种重点情形之一时，承办单位须由主要负责人负责研究处理，并邀请相关代表参与研究 -/
def priorityDuties (supervised comprehensive broad difficult concentrated : Bool) : List String :=
  if supervised || comprehensive || broad || difficult || concentrated then
    ["主要负责人负责研究处理", "邀请相关代表参与研究"]
  else []

theorem broad_scope_triggers_priority_duties (difficult concentrated : Bool) :
    priorityDuties false false true difficult concentrated =
      ["主要负责人负责研究处理", "邀请相关代表参与研究"] := rfl

example : priorityDuties true false false false false =
    ["主要负责人负责研究处理", "邀请相关代表参与研究"] := rfl
example : priorityDuties false false false false false = [] := rfl
```

</details>

### [辽宁省人民代表大会代表议案工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b)

国家库快照版本 4028abcc612777930161280d971c4e0b。

> 第三条　本条例所称代表议案，是指省人民代表大会会议期间，代表十人以上联名，在规定的时间，向省人民代表大会提出的属于省人民代表大会职权范围内的议事原案。

[第 3 条 · 代表议案定义 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表议案定义。以会议期间、提交时限、提交对象、职权范围和十人联名为条件，预设提交的是议事原案 -/
def article3Motion (numberOfDeputies : Nat)
    (duringSession onTime submittedToCongress withinJurisdiction : Bool) : Bool :=
  decide (10 ≤ numberOfDeputies) && duringSession && onTime &&
    submittedToCongress && withinJurisdiction

theorem article3_signatureBoundary :
    article3Motion 9 true true true true = false ∧
    article3Motion 10 true true true true = true := by decide

example : article3Motion 12 true true true true = true := by decide
example : article3Motion 12 true true true false = false := by decide
```

</details>

> 第六条　代表联名提出议案，应当有领衔人，一事一案，使用统一印制的代表议案专用纸。

[第 6 条 · 联名议案的提交形式 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联名议案的提交形式。将领衔人、一事一案和统一印制专用纸作为并列条件 -/
def article6Form (hasLead usesOfficialPaper : Bool) (matterCount : Nat) : Bool :=
  hasLead && decide (matterCount = 1) && usesOfficialPaper

theorem article6_multipleMattersFail (matterCount : Nat) (multiple : 1 < matterCount) :
    article6Form true true matterCount = false := by
  have distinct : matterCount ≠ 1 := by omega
  simp [article6Form, distinct]

example : article6Form true true 1 = true := by decide
example : article6Form true false 1 = false := by decide
```

</details>

> 第七条　代表议案应当有案由、案据和方案。
> 制定地方性法规的议案，应附法规草案和法律依据。不附法规草案的，应当说明需
> 要规范的主要内容和法律根据。修订地方性法规的议案，应当有修订草案及其说明。

[第 7 条 · 制定及修订地方性法规议案的材料 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定及修订地方性法规议案的材料。两类议案均须具备案由、案据和方案。制定类须有法律依据，并提供草案或在无草案时说明主要规范内容。修订类须提供修订草案及说明 -/
def article7General (reasons grounds plan : Bool) : Bool :=
  reasons && grounds && plan

def article7Enactment (reasons grounds plan legalBasis draft mainContents : Bool) : Bool :=
  article7General reasons grounds plan && legalBasis && (draft || mainContents)

def article7Revision (reasons grounds plan revisionDraft explanation : Bool) : Bool :=
  article7General reasons grounds plan && revisionDraft && explanation

theorem article7_noDraftStillNeedsLegalBasis (reasons grounds plan : Bool) :
    article7Enactment reasons grounds plan false false true = false := by
  simp [article7Enactment]

example : article7Enactment true true true true false true = true := by decide
example : article7Enactment true true true true false false = false := by decide
example : article7Revision true true true true true = true := by decide
example : article7Revision true true true true false = false := by decide
```

</details>

> 第十三条　列入会议议程的代表议案，在交付大会表决前，提案人要求撤回的，经主席团同意，会议对该项议案的审议即行终止。
> 代表要求撤回所提议案，应当采用书面形式。

[第 13 条 · 议案撤回要求与终止审议 · 查看 Lean 形式化](辽宁省人民代表大会代表议案工作条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案撤回要求与终止审议。列入议程的议案，表决前提案人书面要求撤回，经主席团同意，终止审议 -/
def article13EndsReview (onAgenda beforeVote writtenRequestByProposer
    presidiumConsent : Bool) : Bool :=
  onAgenda && beforeVote && writtenRequestByProposer && presidiumConsent

theorem article13_requiresPresidiumConsent
    (onAgenda beforeVote writtenRequestByProposer : Bool) :
    article13EndsReview onAgenda beforeVote writtenRequestByProposer false = false := by
  simp [article13EndsReview]

example : article13EndsReview true true true true = true := by decide
example : article13EndsReview true false true true = false := by decide
```

</details>

### [辽宁省人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7)

索引公布日 2023-11-17，施行日 2023-12-01。

> 第五十一条　报请省人民代表大会常务委员会批准的地方性法规、自治条例、单行条例，应当在常务委员会会议举行十五日前，向常务委员会提交报请批准的书面报告，并附地方性法规、自治条例和单行条例文本及其说明以及法律依据等有关材料。

[第 51 条 · 批准报请的材料和提交期限 · 查看 Lean 形式化](辽宁省人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准报请的材料和提交期限。向省人大常委会书面报请批准时，检查距会议的天数及法定材料。 -/
def approvalFiling (daysBefore : Nat) (writtenReport text explanation basisMaterials : Bool) : Prop :=
  15 ≤ daysBefore ∧ writtenReport = true ∧ text = true ∧ explanation = true ∧ basisMaterials = true

theorem completeApprovalFiling {daysBefore : Nat} {report text explanation basis : Bool}
    (h : approvalFiling daysBefore report text explanation basis) :
    15 ≤ daysBefore ∧ explanation = true ∧ basis = true :=
  ⟨h.1, h.2.2.2.1, h.2.2.2.2⟩

example : approvalFiling 15 true true true true := by
  unfold approvalFiling
  decide
example : ¬ approvalFiling 14 true true true true := by
  unfold approvalFiling
  decide
example : ¬ approvalFiling 15 true true false true := by
  unfold approvalFiling
  decide
```

</details>

> 第八十四条　交付省人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得省人民代表大会通过的法规案，应当提请省人民代表大会审议决定。

[第 84 条 · 表决未通过后的重新提出与审议机关 · 查看 Lean 形式化](辽宁省人民代表大会及其常务委员会立法条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过后的重新提出与审议机关。对全体会议表决未获通过的法规案，模型提案人认为有必要且依照法定程序重新提出的情形，并区分未通过的机关。 -/
inductive PriorVoteBody where
  | assembly
  | standingCommittee
  deriving DecidableEq

def canResubmit (failed necessary lawfulProcedure : Bool) : Prop :=
  failed = true ∧ necessary = true ∧ lawfulProcedure = true

def mustReturnToAssembly (body : PriorVoteBody) (failed necessary lawfulProcedure : Bool) : Prop :=
  canResubmit failed necessary lawfulProcedure ∧ body = .assembly

theorem assemblyReconsiderationRequired {failed necessary lawfulProcedure : Bool}
    (h : canResubmit failed necessary lawfulProcedure) :
    mustReturnToAssembly .assembly failed necessary lawfulProcedure :=
  ⟨h, rfl⟩

example : mustReturnToAssembly .assembly true true true := by
  unfold mustReturnToAssembly canResubmit
  decide
example : ¬ mustReturnToAssembly .standingCommittee true true true := by
  unfold mustReturnToAssembly canResubmit
  decide
example : ¬ canResubmit true true false := by
  unfold canResubmit
  decide
```

</details>

### [辽宁省人民代表大会常务委员会人事任免办法](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13)

索引公布日 2024-07-30，施行日 2024-09-01。

> 第五条　在省人民代表大会闭会期间，根据省长的提名，常务委员会决定副省长的个别任免。
> 根据省长的提名，常务委员会决定省人民政府秘书长、厅长、委员会（办公室）主任等政府组成人员的任免，由省人民政府报国务院备案。

[第 5 条 · 个别副省长任免 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会人事任免办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个别副省长任免。省人大闭会期间，省长提名后由常委会决定 -/
def individualViceGovernorDecision (inRecess governorNominated : Bool) : Bool :=
  inRecess && governorNominated

theorem inSessionBarsIndividualDecision (nominated : Bool) :
    individualViceGovernorDecision false nominated = false := rfl

example : individualViceGovernorDecision true true = true := rfl
example : individualViceGovernorDecision true false = false := rfl
```

</details>

> 第二十三条　常务委员会会议表决后，推选的常务委员会代理主任，决定的代理省长、省监察委员会代理主任、省高级人民法院代理院长、省人民检察院代理检察长，决定任命的副省长，应当到会并作发言。

[第 23 条 · 会议表决后的副省长 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会人事任免办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议表决后的副省长。常委会决定任命的副省长应到会并发言 -/
def viceGovernorPostVoteCompliance (appointed attended spoke : Bool) : Bool :=
  !appointed || (attended && spoke)

theorem attendanceAloneInsufficient :
    viceGovernorPostVoteCompliance true true false = false := rfl

example : viceGovernorPostVoteCompliance true true true = true := rfl
example : viceGovernorPostVoteCompliance true false true = false := rfl
```

</details>

### [辽宁省人民代表大会常务委员会组成人员守则](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6)

索引公布日 2013-05-30。

> 第二条　常委会组成人员应当坚持以邓小平理论、"三个代表"重要思想、科学发展观为指导，坚持中国共产党的领导，坚持人民代表大会制度，致力于社会主义民主和法制建设，模范遵守宪法、法律和法规，全心全意为人民服务，保持清正廉洁，保守国家秘密，遵守外事纪律，自觉接受人大代表和人民群众的监督。

[第 2 条 · 遵守法规与接受监督 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遵守法规与接受监督。组成人员须模范遵守宪法、法律和法规，并自觉接受人大代表和人民群众的监督 -/
def meetsSelectedMemberDuties
    (observesConstitution observesLaws observesRegulations
      acceptsRepresentativeOversight acceptsPublicOversight : Bool) : Bool :=
  observesConstitution && observesLaws && observesRegulations &&
    acceptsRepresentativeOversight && acceptsPublicOversight

theorem missingPublicOversightFails (representativeOversight : Bool) :
    meetsSelectedMemberDuties true true true representativeOversight false = false := by
  cases representativeOversight <;> rfl

example : meetsSelectedMemberDuties true true true true true = true := rfl
example : meetsSelectedMemberDuties true true false true true = false := rfl
```

</details>

### [辽宁省人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682)

索引公布日 2018-05-31，施行日 2018-05-31。

> 第七条　除省人民代表大会交付审议的外，下列国家机关、机构和人员可以依法向省人民代表大会常务委员会提出有关重大事项的议案、报告:
> （一）省人民代表大会常务委员会主任会议；
> （二）省人民政府，省监察委员会，省高级人民法院，省人民检察院；
> （三）省人民代表大会专门委员会；
> （四）省人民代表大会常务委员会组成人员五人以上联名。

[第 7 条 · 省人大未交付审议的重大事项 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省人大未交付审议的重大事项。各列举机关、机构可依法提出议案或报告，常委会组成人员联名须至少五人。 -/
def jointProposalEligible (outsideReferral lawful : Bool) (members : Nat) : Bool :=
  outsideReferral && lawful && decide (5 ≤ members)

theorem jointProposalThreshold (members : Nat) :
    jointProposalEligible true true members = decide (5 ≤ members) := rfl

example : jointProposalEligible true true 5 = true := by decide
example : jointProposalEligible true true 4 = false := by decide
example : jointProposalEligible false true 6 = false := by decide
```

</details>

> 第八条　常务委员会会议闭会期间，对于省人民政府提出重大事项报告需要及时处理的，可以由省人民代表大会有关专门委员会审查、提出意见，必要时由省人民代表大会常务委员会主任会议讨论、提出意见，及时反馈省人民政府，并向下次省人民代表大会常务委员会会议报告。

[第 8 条 · 闭会期间省政府提出的重大事项报告 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间省政府提出的重大事项报告。闭会、报告由省政府提出且需及时处理时，可由有关专门委员会审查并提出意见。 -/
def specialCommitteeReviewAvailable
    (inRecess provincialGovernmentReport urgent : Bool) : Bool :=
  inRecess && provincialGovernmentReport && urgent

theorem urgentReviewCondition (urgent : Bool) :
    specialCommitteeReviewAvailable true true urgent = urgent := rfl

example : specialCommitteeReviewAvailable true true true = true := by decide
example : specialCommitteeReviewAvailable false true true = false := by decide
example : specialCommitteeReviewAvailable true true false = false := by decide
```

</details>

> 第九条　拟提请省人民代表大会常务委员会讨论、决定的重大事项的建议议题一般应当于每年年初提出，经省人民代表大会常务委员会主任会议讨论通过，列入省人民代表大会常务委员会年度工作计划。特殊情况可以临时提请并经省人民代表大会常务委员会主任会议讨论通过。
> 省人民代表大会常务委员会主任会议讨论确定讨论、决定重大事项的议题前，可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构提前介入，对相关工作进行专题调研。

[第 9 条 · 重大事项建议议题的常规和临时提请条件 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大事项建议议题的常规和临时提请条件。常规路径一般于年初提出，经主任会议讨论通过后列入年度工作计划。特殊情况可临时提请，仍需主任会议讨论通过。 -/
def agendaSubmissionMeetsConditions
    (atStartOfYear temporarySubmission specialCase approved : Bool) : Bool :=
  approved && ((atStartOfYear && !temporarySubmission) ||
    (temporarySubmission && specialCase))

theorem agendaApprovalRequired (atStartOfYear temporarySubmission specialCase : Bool) :
    agendaSubmissionMeetsConditions atStartOfYear temporarySubmission specialCase false =
      false := rfl

example : agendaSubmissionMeetsConditions true false false true = true := by decide
example : agendaSubmissionMeetsConditions false true true true = true := by decide
example : agendaSubmissionMeetsConditions false true false true = false := by decide
example : agendaSubmissionMeetsConditions false true true false = false := by decide
```

</details>

> 第十三条　省人民代表大会常务委员会关于重大事项的决定、决议，有关国家机关应当认真执行，并在决定、决议规定的时间内或者决定、决议生效后六个月内向省人民代表大会常务委员会报告执行情况。\
> 省人民代表大会常务委员会可以运用执法检查、听取审议工作报告、专题询问以及代表视察、专题调研等形式，监督决定、决议的实施情况，也可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构对决定、决议的执行情况进行跟踪检查并报告检查结果。

[第 13 条 · 有关国家机关就常委会重大事项决定、决议的执行情况向常委会报告 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有关国家机关就常委会重大事项决定、决议的执行情况向常委会报告。有规定时间时核对报告是否在所规定时间内。未规定时核对是否在生效后六个月内，实际日期核算作为输入。 -/
def executionReportTimely
    (specifiedDeadline withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) : Bool :=
  if specifiedDeadline then withinSpecifiedDeadline else withinSixMonthsOfEffect

theorem specifiedDeadlineControls (withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) :
    executionReportTimely true withinSpecifiedDeadline withinSixMonthsOfEffect =
      withinSpecifiedDeadline := rfl

example : executionReportTimely true true false = true := by decide
example : executionReportTimely true false true = false := by decide
example : executionReportTimely false false true = true := by decide
example : executionReportTimely false false false = false := by decide
```

</details>

### [辽宁省人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2)

索引公布日 2024-05-30，施行日 2024-05-30。

> 第十条　常务委员会举行会议，应当在会议举行七日以前，由常务委员会办公厅将开会日期、建议会议讨论的主要事项，通知常务委员会组成人员和列席会议人员；临时召集的会议，可以临时通知。

[第 10 条 · 会议通知期限 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议通知期限。常规会议须至少提前七日通知，临时召集的会议可以临时通知。 -/
def noticeTiming (calledAtShortNotice : Bool) (daysBefore : Nat) : Bool :=
  calledAtShortNotice || decide (7 ≤ daysBefore)

theorem regularNoticeSixDays : noticeTiming false 6 = false := by decide

example : noticeTiming false 7 = true := by decide
example : noticeTiming true 0 = true := by decide
```

</details>

> 第二十条　提请常务委员会会议审议的议案，应当在会议举行十五个工作日前，提交常务委员会。
> 临时召集的常务委员会会议不适用前款规定。
> 向常务委员会提出议案，应当同时提出议案文本、说明及其电子文档。

[第 20 条 · 议案提交期限及材料 · 查看 Lean 形式化](辽宁省人民代表大会常务委员会议事规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 议案提交期限及材料。常规会议的议案须至少提前十五个工作日提交，临时召集的会议可免期限要求，议案文本、说明及电子文档仍须同时提出。 -/
def proposalSubmission (calledAtShortNotice : Bool) (workingDaysBefore : Nat)
    (hasProposal hasExplanation hasElectronicDocuments : Bool) : Bool :=
  (calledAtShortNotice || decide (15 ≤ workingDaysBefore)) &&
    hasProposal && hasExplanation && hasElectronicDocuments

theorem shortNoticeStillRequiresElectronicCopy (days : Nat) :
    proposalSubmission true days true true false = false := by
  simp [proposalSubmission]

example : proposalSubmission false 15 true true true = true := by decide
example : proposalSubmission false 14 true true true = false := by decide
example : proposalSubmission true 0 true true true = true := by decide
```

</details>

### [辽宁省人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1)

索引公布日 2023-01-16，施行日 2023-01-16。

> 第三十三条　代表十人以上联名提出的议案，经主席团决定不列入本次会议议程的，交有关专门委员会在省人民代表大会闭会后审议。有关专门委员会进行审议后，向省人民代表大会常务委员会提出审议结果报告，经省人民代表大会常务委员会审议通过后，印发省人民代表大会下次会议。

[第 33 条 · 联名议案闭会后审议及报告印发 · 查看 Lean 形式化](辽宁省人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联名议案闭会后审议及报告印发。十人以上联名且主席团决定不列入本次议程的议案交专委会闭会后审议，审议结果经常委会通过后印发下次会议。 -/
def postSessionReview (sponsors : Nat) (excludedFromAgenda : Bool) : Bool :=
  decide (10 ≤ sponsors) && excludedFromAgenda

def circulateNextMeeting (sponsors : Nat)
    (excludedFromAgenda committeeReviewed standingApproved : Bool) : Bool :=
  postSessionReview sponsors excludedFromAgenda && committeeReviewed && standingApproved

theorem noCirculationWithoutStandingApproval (sponsors : Nat)
    (excludedFromAgenda committeeReviewed : Bool) :
    circulateNextMeeting sponsors excludedFromAgenda committeeReviewed false = false := by
  simp [circulateNextMeeting]

example : circulateNextMeeting 10 true true true = true := by decide
example : circulateNextMeeting 9 true true true = false := by decide
example : circulateNextMeeting 10 false true true = false := by decide
```

</details>

> 第六十五条　会议表决议案可以采用无记名按表决器、举手等方式，由主席团决定。
> 预备会议、主席团会议表决，采用举手方式。

[第 65 条 · 预备会议和主席团会议的表决方式 · 查看 Lean 形式化](辽宁省人民代表大会议事规则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预备会议和主席团会议的表决方式。预备会议、主席团会议采用举手方式表决。 -/
inductive SpecifiedMeeting where
  | preparatory
  | presidium

def specifiedVotingMethod : SpecifiedMeeting → Bool → Bool
  | .preparatory, byHands => byHands
  | .presidium, byHands => byHands

theorem specifiedMeetingsRequireHands (meeting : SpecifiedMeeting) :
    specifiedVotingMethod meeting false = false := by
  cases meeting <;> rfl

example : specifiedVotingMethod .preparatory true = true := by decide
example : specifiedVotingMethod .presidium false = false := by decide
```

</details>

### [辽宁省价格监督检查条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab)

国家库快照版本 4028abcc6127779301612869056a27ab。

> 第九条　财政、税务、工商、质监、审计、公安、监察等行政管理部门和银行，应当按照各自职责配合价格主管部门查处价格违法行为。

[第 9 条 · 普通协作职责 · 查看 Lean 形式化](辽宁省价格监督检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通协作职责。财政、税务、工商、质监、审计、监察部门及银行在各自职责范围内配合价格主管部门查处价格违法行为。 -/
inductive PriceCooperator where
  | finance | taxation | commerce | quality | audit | supervision | bank | other
  deriving DecidableEq

def priceCooperationDue (actor : PriceCooperator) (withinRemit priceCase : Bool) : Bool :=
  (actor != .other) && withinRemit && priceCase

theorem cooperation_requires_remit (actor : PriceCooperator) (priceCase : Bool) :
    priceCooperationDue actor false priceCase = false := by
  simp [priceCooperationDue]

example : priceCooperationDue .bank true true = true := by decide
example : priceCooperationDue .audit false true = false := by decide
```

</details>

> 第二十一条　罚没款全部上缴同级财政。

[第 21 条 · 罚没款财政归集 · 查看 Lean 形式化](辽宁省价格监督检查条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚没款财政归集。罚没款应足额上缴同级财政。 -/
def priceProceedsRemitted (due paid : Nat) (sameLevel : Bool) : Prop :=
  paid = due ∧ sameLevel = true

theorem full_payment_wrong_level (due : Nat) :
    ¬ priceProceedsRemitted due due false := by simp [priceProceedsRemitted]

example : priceProceedsRemitted 80 80 true := by unfold priceProceedsRemitted; decide
example : ¬ priceProceedsRemitted 80 79 true := by unfold priceProceedsRemitted; decide
```

</details>

### [辽宁省企业国有资产监督管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae)

索引公布日 2019-07-31，施行日 2019-10-01。

> 第四条　省、市、县人民政府应当坚持政企分开、社会公共管理职能与企业国有资产出资人职能分开、所有权与经营权分离和不干预企业依法自主经营的原则，依法履行出资人职责。

[第 4 条 · 省、市、县人民政府依法行使出资人职责 · 查看 Lean 形式化](辽宁省企业国有资产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府依法行使出资人职责。依法履行出资人职责须遵守政企分开、公共管理与出资职能分开、所有权与经营权分离及不干预依法自主经营四项原则。 -/
def investorRoleCompliant (governmentEnterpriseSeparate publicInvestorSeparate
    ownershipManagementSeparate independentOperationRespected lawfulDuties : Prop) : Prop :=
  lawfulDuties ∧ governmentEnterpriseSeparate ∧ publicInvestorSeparate ∧
    ownershipManagementSeparate ∧ independentOperationRespected

theorem investorRolePrinciplesRequired {a b c d duties : Prop}
    (h : investorRoleCompliant a b c d duties) : a ∧ b ∧ c ∧ d := h.2

example : investorRoleCompliant True True True True True := by
  unfold investorRoleCompliant
  decide

example : ¬ investorRoleCompliant True False True True True := by
  unfold investorRoleCompliant
  decide
```

</details>

> 第十六条　国有独资企业、国有独资公司、国有资本控股公司管理者实行任期制，每届任期三年，连选可以连任。
> 国有独资公司的董事长、总经理在同一职位任职一般不得超过三个任期。

[第 16 条 · 国有独资企业、国有独资公司及国有资本控股公司管理者任期 · 查看 Lean 形式化](辽宁省企业国有资产监督管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国有独资企业、国有独资公司及国有资本控股公司管理者任期。管理者每届任期三年，连选可以连任。国有独资公司的董事长、总经理同一职位一般不超过三届。 -/
def assetManagementTermYears : Nat := 3

def assetManagementMayContinue (coveredManager reelected : Prop) : Prop :=
  coveredManager ∧ reelected

def whollyOwnedLeadershipOrdinaryLimit (termsInSameRole : Nat) : Prop :=
  termsInSameRole ≤ 3

theorem fourthTermExceedsOrdinaryLimit : ¬ whollyOwnedLeadershipOrdinaryLimit 4 := by
  unfold whollyOwnedLeadershipOrdinaryLimit
  decide

example : assetManagementTermYears = 3 := rfl

example : whollyOwnedLeadershipOrdinaryLimit 3 := by
  unfold whollyOwnedLeadershipOrdinaryLimit
  decide

example : ¬ assetManagementMayContinue True False := by
  unfold assetManagementMayContinue
  decide
```

</details>

### [辽宁省企业工资集体协商条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2)

国家库快照版本 4028abcc6127779301612806044747b2。

> 第三十六条　行业工资专项集体合同由企业代表组织按照本条例第二十九条之规定，报送人力资源和社会保障主管部门。没有建立企业代表组织的，由首席协商代表企业或者行业工会负责报送。

[第 36 条 · 行业工资专项集体合同报送 · 查看 Lean 形式化](辽宁省企业工资集体协商条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业工资专项集体合同报送。有人力资源和社会保障主管部门作为报送对象，企业代表组织未建立时改由两类备用主体之一报送 -/
inductive IndustryFiler
  | employerOrganization | leadNegotiatorEnterprise | industryUnion
  deriving DecidableEq

def industryFilingRoute (hasOrganization : Bool) (filer : IndustryFiler)
    (toLaborDepartment : Bool) : Prop :=
  toLaborDepartment = true ∧
    (if hasOrganization then filer = .employerOrganization
     else filer = .leadNegotiatorEnterprise ∨ filer = .industryUnion)

theorem article36_fallbackFiler (filer : IndustryFiler) (toLaborDepartment : Bool) :
    industryFilingRoute false filer toLaborDepartment ↔
      toLaborDepartment = true ∧
        (filer = .leadNegotiatorEnterprise ∨ filer = .industryUnion) := by
  rfl

example : industryFilingRoute false .industryUnion true := by
  unfold industryFilingRoute
  decide
example : ¬ industryFilingRoute true .industryUnion true := by
  unfold industryFilingRoute
  decide
```

</details>

> 第四十八条　企业违反本条例规定，有下列情形之一的，由人力资源和社会保障主管部门以书面形式责令限期改正；逾期拒不改正的，依照下列规定处罚：
> （一）拒绝或者无正当理由拖延工资集体协商的，对一百人以下的企业处五千元罚款，超过一百人不足二千人的企业处二万元罚款，二千人以上的企业处四万元罚款；
> （二）提供虚假工资集体协商有关情况和资料的，对企业处一万元罚款；
> （三）拒不履行生效的工资专项集体合同的，对一百人以下的企业处五千元罚款，超过一百人不足二千人的企业处二万元罚款，二千人以上的企业处四万元罚款；
> （四）违反本条例第十八条第二款规定的，责令企业补发工资集体协商代表应得的工资等待遇。

[第 48 条 · 第四十八条第一项罚款 · 查看 Lean 形式化](辽宁省企业工资集体协商条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十八条第一项罚款。对拒绝或者无正当理由拖延协商的企业，按书面限期改正及逾期拒不改正的事实判断是否进入罚款阶段，再以人数分档 -/
def bargainingFine (refusalOrUnjustifiedDelay writtenOrder overdueRefusal : Bool)
    (workers : Nat) : Option Nat :=
  if refusalOrUnjustifiedDelay && writtenOrder && overdueRefusal then
    if workers ≤ 100 then some 5000
    else if workers < 2000 then some 20000
    else some 40000
  else none

theorem article48_requiresUncorrectedOrder (workers : Nat) (b : Bool) :
    bargainingFine b true false workers = none := by
  cases b <;> rfl

example : bargainingFine true true true 100 = some 5000 := by decide
example : bargainingFine true true true 101 = some 20000 := by decide
example : bargainingFine true true true 2000 = some 40000 := by decide
example : bargainingFine true false true 2000 = none := by decide
```

</details>

### [辽宁省企业权益保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3)

索引公布日 2019-11-28，施行日 2020-02-01。

> 第三十二条　行政、司法机关办理涉及企业的各类案件，应当充分调查，依法、依规、审慎立案；规范使用调查性侦查措施；依法慎用羁押性强制措施。严格区分经济纠纷与经济犯罪的界限，防止采用刑事手段不当干预经济纠纷，防止将民事责任变为刑事责任。严格区分企业财产与个人财产、涉案人员个人财产与家庭成员财产，保护企业、企业经营者及利益关系人的合法权益。
> 完善办理涉企案件的监督制约机制，防止和纠正对企业违法立案、越权办案、违反程序、滥用刑事追诉权插手经济纠纷等行为。加强对企业债务纠纷、股权纠纷、劳动争议、工伤赔偿等案件的监督。

[第 32 条 · 第一款首句，行政机关办理涉企案件的调查与立案 · 查看 Lean 形式化](辽宁省企业权益保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款首句，行政机关办理涉企案件的调查与立案。行政机关办理涉企案件，应当充分调查，并依法、依规、审慎立案 -/
def administrativeCaseReview (administrativeEnterpriseCase investigated
    lawfulFiling compliantFiling prudentFiling : Bool) : Bool :=
  !administrativeEnterpriseCase ||
    (investigated && lawfulFiling && compliantFiling && prudentFiling)

theorem administrativeCaseReviewRejectsMissingRequirement
    (investigated lawfulFiling compliantFiling prudentFiling : Bool)
    (missing : investigated = false ∨ lawfulFiling = false ∨
      compliantFiling = false ∨ prudentFiling = false) :
    administrativeCaseReview true investigated lawfulFiling compliantFiling prudentFiling =
      false := by
  rcases missing with h | h | h | h <;>
    simp [administrativeCaseReview, h]

example : administrativeCaseReview true true true true true = true := by decide
example : administrativeCaseReview true true true false true = false := by decide
```

</details>

> 第三十三条　行政、司法机关查封、扣押、冻结以及处置涉案财物，应当依照法定条件和程序进行，不得超权限、超范围、超数额、超时限查封、扣押、冻结。确需对企业采取查封、扣押、冻结等强制措施的，除依法需责令关闭企业的情形外，在条件允许的情况下，应当为企业预留必要的流动资金和往来账户；对企业正在投入生产经营和正在用于科技创新、产品研发的设备、技术资料和资金等，一般不予查封、扣押、冻结；确需提取违法证据的，可以采取拍照、复制等方式提取。

[第 33 条 · 行政机关对企业采取查封、扣押、冻结时的资金与账户预留 · 查看 Lean 形式化](辽宁省企业权益保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政机关对企业采取查封、扣押、冻结时的资金与账户预留。确需采取所列措施且条件允许时，除依法需责令关闭企业的情形，应当预留必要流动资金和往来账户 -/
def enterpriseReserveReview (necessaryAdministrativeMeasure conditionsPermit
    closureRequiredByLaw fundsReserved accountsReserved : Bool) : Bool :=
  !(necessaryAdministrativeMeasure && conditionsPermit && !closureRequiredByLaw) ||
    (fundsReserved && accountsReserved)

theorem requiredEnterpriseReservesNeedFundsAndAccounts
    (fundsReserved accountsReserved : Bool)
    (complies : enterpriseReserveReview true true false fundsReserved accountsReserved = true) :
    fundsReserved = true ∧ accountsReserved = true := by
  simpa [enterpriseReserveReview] using complies

example : enterpriseReserveReview true true false true true = true := by decide
example : enterpriseReserveReview true true false true false = false := by decide
example : enterpriseReserveReview true true false false true = false := by decide
example : enterpriseReserveReview true true true false false = true := by decide
```

</details>

### [辽宁省企业民主管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e)

索引公布日 2020-08-05，施行日 2020-12-01。

> 第十六条　企（厂）务公开主要采用职工代表大会的方式进行，也可以通过在醒目地点和位置设立固定的企（厂）务公开栏，以及企（厂）内电视、广播、网络、报刊、墙报公布等形式予以公开。

[第 16 条 · 企（厂）务公开方式 · 查看 Lean 形式化](辽宁省企业民主管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企（厂）务公开方式。职工代表大会为主要方式，公开栏须固定且位于醒目位置，另可用所列企（厂）内媒介。 -/
inductive DisclosureChannel where
  | workersCongress
  | board (fixed prominent : Bool)
  | inHouseTelevision | inHouseRadio | internalNetwork
  | inHousePeriodical | inHouseWallNewspaper

def listedDisclosureChannel : DisclosureChannel → Bool
  | .board fixed prominent => fixed && prominent
  | _ => true

theorem obscureBoardNotListed (fixed : Bool) :
    listedDisclosureChannel (.board fixed false) = false := by
  cases fixed <;> rfl

example : listedDisclosureChannel (.board true true) = true := rfl
example : listedDisclosureChannel (.board false true) = false := rfl
```

</details>

> 第二十二条　企业违反职工代表大会制度和其他民主管理制度，企业工会和上级工会有权要求纠正，保障职工依法行使民主管理的权利。

[第 22 条 · 企业工会与上级工会请求纠正权 · 查看 Lean 形式化](辽宁省企业民主管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业工会与上级工会请求纠正权。在企业违反职工代表大会制度或其他民主管理制度时，企业工会和上级工会有权要求纠正。 -/
inductive CorrectionRequester where
  | enterpriseUnion | superiorUnion | other

def mayRequestCorrection (requester : CorrectionRequester)
    (congressViolation otherDemocraticManagementViolation : Bool) : Bool :=
  match requester with
  | .enterpriseUnion | .superiorUnion =>
      congressViolation || otherDemocraticManagementViolation
  | .other => false

theorem superiorUnionMayRequestCorrection (congressViolation : Bool) :
    mayRequestCorrection .superiorUnion congressViolation true = true := by
  cases congressViolation <;> rfl

example : mayRequestCorrection .enterpriseUnion true false = true := rfl
example : mayRequestCorrection .superiorUnion false false = false := rfl
```

</details>

### [辽宁省优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第十六条　积极推进全省公共资源交易平台整合共享。拓展公共资源交易平台覆盖范围，建立交易目录清单，整合公共交易平台，优化见证、场所、信息、档案、专家抽取等服务。精简管理事项和环节，取消没有法律法规依据的投标报名、招标文件审查、原件核对等事项以及能够采用告知承诺制和事中事后监管解决的前置审批或者审核环节。

[第 16 条 · 公共资源交易前置环节 · 查看 Lean 形式化](辽宁省优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共资源交易前置环节。可用告知承诺制及事中事后监管解决的前置审批或者审核环节应取消 -/
def cancelPriorReview (isPriorReview pledge oversight sufficient : Bool) : Bool :=
  isPriorReview && pledge && oversight && sufficient

theorem cancelSubstitutablePriorReview (p o s : Bool) :
    cancelPriorReview true p o s = (p && o && s) := rfl

example : cancelPriorReview true true true true = true := by decide
example : cancelPriorReview true true false true = false := by decide
```

</details>

> 第三十三条　省、市、县人民政府及其有关部门制定经济决策，起草或者提请制定涉及市场主体重大权益的地方性法规、政府规章以及行政规范性文件，应当充分征求、合理采纳有关市场主体及行业协会商会的意见和建议。

[第 33 条 · 制定经济决策和起草或提请制定文件 · 查看 Lean 形式化](辽宁省优化营商环境条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定经济决策和起草或提请制定文件。相关政府及部门在制定经济决策，或起草、提请制定涉及市场主体重大权益的列举文件时，应当征求并合理采纳意见 -/
def consultationRequired
    (coveredAuthority economicDecision drafting proposing listedInstrument substantialRights : Bool) : Bool :=
  coveredAuthority &&
    (economicDecision || ((drafting || proposing) && listedInstrument && substantialRights))

theorem draftingTriggersConsultation (proposing : Bool) :
    consultationRequired true false true proposing true true = true := by
  cases proposing <;> decide

example : consultationRequired true false false true true true = true := by decide
example : consultationRequired true false true false true false = false := by decide
```

</details>

### [辽宁省会计管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6)

索引公布日 2010-07-30。

> 第三十三条　违反本条例规定，未经批准擅自从事代理记账业务的，由财政部门责令停止代理记账业务，并予以公告。

[第 33 条 · 未经批准从事代理记账的财政处理 · 查看 Lean 形式化](辽宁省会计管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经批准从事代理记账的财政处理。未经批准实际从事代理记账业务时，财政部门责令停止并公告 -/
def accountingEnforcement (providesAgencyBookkeeping hasApproval : Bool) : Bool × Bool :=
  let trigger := providesAgencyBookkeeping && !hasApproval
  (trigger, trigger)

theorem approved_excludes_accounting_enforcement (providesAgencyBookkeeping : Bool) :
    accountingEnforcement providesAgencyBookkeeping true = (false, false) := by
  cases providesAgencyBookkeeping <;> decide

example : accountingEnforcement true false = (true, true) := by decide
example : accountingEnforcement false false = (false, false) := by decide
```

</details>

### [辽宁省促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第八条　县以上人民政府有关部门在国家投资补助、企业技术改造贴息、科学技术支出、农业产业化建设项目贷款贴息、组织经贸活动等方面，应当对中小企业按照与其他企业同等条件、同等安排的原则办理。

[第 8 条 · 列名事项同等办理 · 查看 Lean 形式化](辽宁省促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列名事项同等办理。县以上有关部门经办列名支持事项时，应同等适用条件和安排 -/
inductive ListedSupport
  | investmentGrant | retrofitInterest | scienceSpending | agriculturalLoanInterest | tradeActivity
  deriving DecidableEq

def equalTreatment (countyOrAbove relevantDepartment : Bool) (_ : ListedSupport)
    (sameConditions sameArrangements : Bool) : Prop :=
  (countyOrAbove = true ∧ relevantDepartment = true) →
    sameConditions = true ∧ sameArrangements = true

theorem equalTreatment_requires_both (s : ListedSupport) (c a : Bool)
    (h : equalTreatment true true s c a) : c = true ∧ a = true :=
  h ⟨rfl, rfl⟩

example : equalTreatment true true .investmentGrant true true := by
  unfold equalTreatment
  decide

example : ¬ equalTreatment true true .tradeActivity true false := by
  unfold equalTreatment
  decide
```

</details>

> 第三十三条　县以上人民政府及其有关部门应当推进中小企业服务体系建设，政府主办或者资助建立的中小企业服务机构应当向中小企业提供免费或者低收费的服务。

[第 33 条 · 中小企业服务机构收费 · 查看 Lean 形式化](辽宁省促进中小企业发展条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小企业服务机构收费。政府主办或资助建立的中小企业服务机构须提供免费或低收费服务 -/
inductive ServiceFee
  | free | low | other
  deriving DecidableEq

def permittedServiceFee (governmentRun governmentFundedEstablishment : Bool) (fee : ServiceFee) : Prop :=
  (governmentRun = true ∨ governmentFundedEstablishment = true) →
    fee = .free ∨ fee = .low

theorem funding_triggers_fee_requirement (run : Bool) (fee : ServiceFee)
    (h : permittedServiceFee run true fee) : fee = .free ∨ fee = .low :=
  h (Or.inr rfl)

example : permittedServiceFee false true .low := by
  unfold permittedServiceFee
  decide

example : ¬ permittedServiceFee true false .other := by
  unfold permittedServiceFee
  decide
```

</details>

### [辽宁省促进市场公平竞争条例](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec)

索引公布日 2023-11-17，施行日 2024-02-01。

> 第四条　省、市、县（含县级市、区，下同）人民政府应当研究制定实施公平竞争政策的重要措施，完善监管体系，建立健全公平竞争协调机制，协调处理维护市场竞争秩序的重大问题。

[第 4 条 · 省、市、县人民政府的公平竞争工作 · 查看 Lean 形式化](辽宁省促进市场公平竞争条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府的公平竞争工作。重要措施、监管体系、协调机制和重大问题处理四项职责并列 -/
def governmentCompetitionWork (measures oversight coordination majorIssues : Bool) : Bool :=
  measures && oversight && coordination && majorIssues

theorem governmentWorkRequiresAllFour (m o c i : Bool) :
    governmentCompetitionWork m o c i = true ↔
      m = true ∧ o = true ∧ c = true ∧ i = true := by
  cases m <;> cases o <;> cases c <;> cases i <;> decide

example : governmentCompetitionWork true true true true = true := by decide
example : governmentCompetitionWork true true true false = false := by decide
```

</details>

> 第七条　本省推动与其他省、自治区、直辖市开展市场公平竞争工作协作，加强政策协同、信息共享和执法联动。

[第 7 条 · 跨省市场公平竞争工作协作 · 查看 Lean 形式化](辽宁省促进市场公平竞争条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨省市场公平竞争工作协作。分别核对政策协同、信息共享与执法联动 -/
def crossRegionCooperation (policy information enforcement : Bool) : Bool :=
  policy && information && enforcement

theorem jointEnforcementCompletesCooperation (enforcement : Bool) :
    crossRegionCooperation true true enforcement = enforcement := by
  rfl

example : crossRegionCooperation true true true = true := by decide
example : crossRegionCooperation true false true = false := by decide
```

</details>

### [辽宁省全民健身条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec)

索引公布日 2017-07-27，施行日 2017-07-27。

> 第十七条　公民参加全民健身活动，应当遵守公共秩序和健身场所的规章制度，爱护健身设施，维护健身环境，不得影响其他公民正常的工作和生活。
> 全民健身设施

[第 17 条 · 公民参加全民健身活动 · 查看 Lean 形式化](辽宁省全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民参加全民健身活动。并列记录遵守秩序与场所制度、爱护设施、维护环境及避免影响他人工作生活的要求。 -/
def followsFitnessRules (publicOrder venueRules protectsFacilities maintainsEnvironment
    respectsWork respectsLife : Bool) : Bool :=
  publicOrder && venueRules && protectsFacilities && maintainsEnvironment &&
    respectsWork && respectsLife

theorem participationRequiresUninterruptedWork (order rules facilities environment life : Bool) :
    followsFitnessRules order rules facilities environment false life = false := by
  simp [followsFitnessRules]

example : followsFitnessRules true true true true true true = true := by decide
example : followsFitnessRules true false true true true true = false := by decide
```

</details>

> 第二十六条　全民健身设施开放时间应当便于公众使用。
> 全民健身设施具体开放时间、收费标准和优惠条件等应当向公众公示。
> 全民健身服务保障

[第 26 条 · 全民健身设施开放与公示 · 查看 Lean 形式化](辽宁省全民健身条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全民健身设施开放与公示。以公众使用便利及列明的三类信息公示作为判断维度。 -/
def followsOpeningAndDisclosureRules (convenient hoursPosted feesPosted discountsPosted : Bool) :
    Bool :=
  convenient && hoursPosted && feesPosted && discountsPosted

theorem disclosureRequiresDiscountTerms (convenient hours fees : Bool) :
    followsOpeningAndDisclosureRules convenient hours fees false = false := by
  simp [followsOpeningAndDisclosureRules]

example : followsOpeningAndDisclosureRules true true true true = true := by decide
example : followsOpeningAndDisclosureRules false true true true = false := by decide
```

</details>

### [辽宁省公路条例](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47)

索引公布日 2021-05-27，施行日 2021-05-27。

> 第十条　公路用地由县以上人民政府按照下列标准确定：公路两侧边沟（截水沟、坡脚护坡道）外缘起不少于1米范围内的土地，具体用地范围按公路工程技术标准执行。

[第 10 条 · 公路用地最小外扩范围 · 查看 Lean 形式化](辽宁省公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公路用地最小外扩范围。从公路两侧规定边沟等设施外缘起，范围均不少于一米，具体范围按公路工程技术标准执行。 -/
def roadLandBoundaryMeetsConditions
    (leftCentimeters rightCentimeters : Nat) (compliesWithEngineeringStandards : Bool) : Prop :=
  100 ≤ leftCentimeters ∧ 100 ≤ rightCentimeters ∧ compliesWithEngineeringStandards = true

theorem second_side_requires_one_meter (rightCentimeters : Nat) :
    roadLandBoundaryMeetsConditions 100 rightCentimeters true ↔ 100 ≤ rightCentimeters := by
  simp [roadLandBoundaryMeetsConditions]

example : roadLandBoundaryMeetsConditions 100 100 true := by
  unfold roadLandBoundaryMeetsConditions
  decide

example : ¬ roadLandBoundaryMeetsConditions 110 99 true := by
  unfold roadLandBoundaryMeetsConditions
  decide

example : ¬ roadLandBoundaryMeetsConditions 100 100 false := by
  unfold roadLandBoundaryMeetsConditions
  decide
```

</details>

> 第二十八条　经省人民政府批准，省交通运输主管部门可以在公路上设置超限运输检测装置，对运输车辆进行超限检测。
> 公路管理机构对超高、超宽、超长以及未经批准超载的车辆应当按照有关规定消除超限行为后方可准许继续行驶。公路管理机构应当为超限车辆提供消除超限行为的场地。
> 公安机关交通管理部门应当支持、配合公路管理机构做好消除超限行为的工作。
> 公路路政监督检查人员检测超限运输车辆不得影响其他车辆正常通行。

[第 28 条 · 超限车辆继续行驶前的消除要求 · 查看 Lean 形式化](辽宁省公路条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超限车辆继续行驶前的消除要求。车辆超高、超宽、超长或未经批准超载时，须按照有关规定消除超限行为后方可准许继续行驶。 -/
def satisfiesRectificationCondition
    (tooHigh tooWide tooLong overloaded loadApproved rectifiedAsRequired : Bool) : Prop :=
  (tooHigh = true ∨ tooWide = true ∨ tooLong = true ∨
    (overloaded = true ∧ loadApproved = false)) → rectifiedAsRequired = true

theorem approved_load_does_not_remove_width_condition (rectifiedAsRequired : Bool) :
    satisfiesRectificationCondition false true false true true rectifiedAsRequired ↔
      rectifiedAsRequired = true := by
  simp [satisfiesRectificationCondition]

example : satisfiesRectificationCondition false true false true true true := by
  unfold satisfiesRectificationCondition
  decide

example : ¬ satisfiesRectificationCondition false true false true true false := by
  unfold satisfiesRectificationCondition
  decide

example : ¬ satisfiesRectificationCondition false false false true false false := by
  unfold satisfiesRectificationCondition
  decide

example : satisfiesRectificationCondition false false false true true false := by
  unfold satisfiesRectificationCondition
  decide
```

</details>

### [辽宁省养犬管理规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d)

索引公布日 2014-05-30，施行日 2015-01-01。

> 第十一条　公安派出所应当对符合条件的犬只，准予登记，并发放《养犬登记证》和犬牌；对不符合条件的，不予登记并书面说明理由。《养犬登记证》和犬牌的样式，由省公安机关统一制定。
> 各市可以根据实际情况对符合办证条件的犬只植入电子标识。

[第 11 条 · 养犬登记的处理 · 查看 Lean 形式化](辽宁省养犬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记的处理。符合条件时准予登记并发证及犬牌，不符合时不予登记并书面说明理由。 -/
def registrationHandled (eligible approved certificate tag writtenReasons : Bool) : Bool :=
  if eligible then approved && certificate && tag
  else !approved && !certificate && !tag && writtenReasons

theorem ineligibleCannotReceiveCertificate (approved tag writtenReasons : Bool) :
    registrationHandled false approved true tag writtenReasons = false := by
  simp [registrationHandled]

example : registrationHandled true true true true false = true := by decide
example : registrationHandled false false false false false = false := by decide
```

</details>

> 第二十四条　在市、县人民政府确定的禁止遛犬的公共场所内遛犬的，或者在禁止遛犬的时间内遛犬的，由公安机关责令改正，拒不改正的，处200元罚款；处罚满三次的，强制收容犬只并吊销《养犬登记证》。

[第 24 条 · 禁止遛犬场所或时段的处罚升级 · 查看 Lean 形式化](辽宁省养犬管理规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止遛犬场所或时段的处罚升级。对在禁止场所或时段遛犬且拒不改正的行为处二百元罚款；处罚满三次的，强制收容并吊销登记证。 -/
def walkingFine (prohibitedPlace prohibitedTime refusedCorrection : Bool) : Nat :=
  if (prohibitedPlace || prohibitedTime) && refusedCorrection then 200 else 0

def impoundAndRevoke (penalties : Nat) : Bool := decide (3 ≤ penalties)

theorem thirdPenaltyTriggersEscalation (penalties : Nat) (enough : 3 ≤ penalties) :
    impoundAndRevoke penalties = true := by
  simp [impoundAndRevoke, enough]

example : walkingFine false true true = 200 ∧ impoundAndRevoke 3 = true := by decide
example : walkingFine true false false = 0 ∧ impoundAndRevoke 2 = false := by decide
```

</details>

### [辽宁省养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917)

索引公布日 2026-07-29，施行日 2026-10-01。

> 第五十七条　省、市、县人民政府及其有关部门应当根据本行政区域人文、地理、气候和生态环境特征以及资源承载能力，依托森林、湿地、滨海、温泉、中医药、民族、文化等地方特色资源，合理开发旅居康养、森林康养、滨海康养、中医药康养、温泉康养、运动康养等康养项目，逐步建立覆盖全生命周期、内涵丰富、形式多样、结构合理的康养服务体系。

[第 57 条 · 省、市、县人民政府及其有关部门利用地方特色资源开发康养项目 · 查看 Lean 形式化](辽宁省养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府及其有关部门利用地方特色资源开发康养项目。将五类地方特征和资源承载能力作为开发依据，并依托地方特色资源。 -/
def developmentBasisComplete
    (humanities geography climate ecology capacity localResources : Bool) : Bool :=
  humanities && geography && climate && ecology && capacity && localResources

theorem developmentBasisRequiresCapacity (h g c e r : Bool) :
    developmentBasisComplete h g c e false r = false := by
  simp [developmentBasisComplete]

example : developmentBasisComplete true true true true true true = true := rfl
example : developmentBasisComplete true true true false true true = false := rfl
```

</details>

> 第六十二条　省、市、县人民政府应当在政府购买养老服务时，重点安排与老年人生活照料、康复护理、安宁疗护等密切相关的政府购买服务项目。

[第 62 条 · 省、市、县人民政府购买养老服务时的重点安排 · 查看 Lean 形式化](辽宁省养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县人民政府购买养老服务时的重点安排。以生活照料、康复护理、安宁疗护等事项的密切相关性作为重点安排条件。 -/
def purchasePriority (governmentElderCarePurchase dailyCare rehabCare hospiceCare otherRelated : Bool) :
    Bool :=
  governmentElderCarePurchase && (dailyCare || rehabCare || hospiceCare || otherRelated)

theorem priorityRequiresGovernmentPurchase (p d r h o : Bool)
    (priority : purchasePriority p d r h o = true) : p = true := by
  cases p
  · contradiction
  · rfl

example : purchasePriority true true false false false = true := rfl
example : purchasePriority true false false false true = true := rfl
example : purchasePriority false true false false false = false := rfl
example : purchasePriority true false false false false = false := rfl
```

</details>

### [辽宁省兽医管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1)

国家库快照版本 4028abcc612777930161285ca30f1be1。

> 第五条　兽医应当熟知并遵守有关动物防疫、兽药管理法律、法规、规章，依法执业。
> 兽医依法履行职责受法律保护。公安、财政、税务、物价等有关部门应当按照各自的职责予以配合。

[第 5 条 · 第五条第二款 · 查看 Lean 形式化](辽宁省兽医管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第二款。兽医依法履职受保护，有关部门在各自职责范围内予以配合。 -/
def cooperationRequired (lawfulDuty withinDepartmentRemit : Bool) : Bool :=
  lawfulDuty && withinDepartmentRemit

theorem cooperationRequiresBoth (lawfulDuty withinDepartmentRemit : Bool) :
    cooperationRequired lawfulDuty withinDepartmentRemit = true ↔
      lawfulDuty = true ∧ withinDepartmentRemit = true := by
  cases lawfulDuty <;> cases withinDepartmentRemit <;> decide

example : cooperationRequired true true = true := by decide
example : cooperationRequired true false = false := by decide
example : cooperationRequired false true = false := by decide
```

</details>

> 第十七条　乡级动物防疫组织是国家设在基层的事业单位，受县畜牧兽医行政主管部门和乡人民政府的双重领导。
> 乡级动物防疫组织编制内人员经费和业务经费，应当纳入县或乡财政预算，保证足额到位。
> 任何单位不得以任何借口向乡级动物防疫组织摊派支出或提留。禁止非法拍卖、转租、侵占、平调财产。不得调入非专业技术人员。

[第 17 条 · 第十七条第二款 · 查看 Lean 形式化](辽宁省兽医管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条第二款。乡级组织编制内人员经费和业务经费应纳入县或乡财政预算，并足额到位。 -/
def fundingCovered (inCountyBudget inTownshipBudget : Bool)
    (requiredAmount amountAvailable : Nat) : Prop :=
  (inCountyBudget = true ∨ inTownshipBudget = true) ∧
    requiredAmount ≤ amountAvailable

def fundingComplies (personnelCounty personnelTownship operationsCounty operationsTownship : Bool)
    (personnelRequired personnelAvailable operationsRequired operationsAvailable : Nat) : Prop :=
  fundingCovered personnelCounty personnelTownship personnelRequired personnelAvailable ∧
    fundingCovered operationsCounty operationsTownship operationsRequired operationsAvailable

theorem budgetComplianceRequiresBoth
    (pc pt oc ot : Bool) (pr pa opr opa : Nat)
    (h : fundingComplies pc pt oc ot pr pa opr opa) :
    pr ≤ pa ∧ opr ≤ opa :=
  ⟨h.1.2, h.2.2⟩

example : fundingComplies true false false true 100 100 50 50 := by
  unfold fundingComplies fundingCovered
  decide

example : ¬ fundingComplies true false true false 100 100 50 49 := by
  unfold fundingComplies fundingCovered
  decide

example : ¬ fundingComplies true false false false 100 100 50 50 := by
  unfold fundingComplies fundingCovered
  decide
```

</details>

### [辽宁省农业机械化促进条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b)

国家库快照版本 4028abcc6127779301612853ff42138b。

> 第三十一条　农业机械使用者应当遵守农业机械安全操作规程，并告知随机作业人员安全操作知识。
> 实行登记制度的农业机械驾驶、操作人员应当按照国家规定考试合格取得驾驶、操作证后，方可驾驶操作。驾驶、操作证应当依法定期进行审验。

[第 31 条 · 实行登记制度的农业机械的驾驶、操作资格 · 查看 Lean 形式化](辽宁省农业机械化促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实行登记制度的农业机械的驾驶、操作资格。驾驶、操作人员须按国家规定考试合格并取得驾驶、操作证后方可驾驶操作。 -/
def registeredOperationEligible (examPassed credentialObtained : Bool) : Prop :=
  examPassed = true ∧ credentialObtained = true

theorem registeredOperationRequiresCredential (examPassed : Bool) :
    ¬ registeredOperationEligible examPassed false := by
  intro h
  cases h.2

example : registeredOperationEligible true true := by
  unfold registeredOperationEligible
  decide

example : ¬ registeredOperationEligible true false := by
  unfold registeredOperationEligible
  decide
```

</details>

### [辽宁省农业资源综合管理与保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530)

国家库快照版本 4028abcc612777930161286665432530。

> 第二条　本条例所称农业资源是指种植业、林业、畜牧业、渔业生产等可以利用的土地、水、生物及气候等农业自然资源。

[第 2 条 · 农业自然资源定义 · 查看 Lean 形式化](辽宁省农业资源综合管理与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业自然资源定义。土地、水、生物及气候等自然资源可用于农业生产时属于定义范围 -/
inductive ListedResource where
  | land | water | organism | climate

def usableInListedProduction (crop forest livestock fishery : Bool) : Bool :=
  crop || forest || livestock || fishery

def listedResourceQualifies (_resource : ListedResource)
    (crop forest livestock fishery : Bool) : Bool :=
  usableInListedProduction crop forest livestock fishery

theorem landUsableForFisheryQualifies (crop forest livestock : Bool) :
    listedResourceQualifies .land crop forest livestock true = true := by
  cases crop <;> cases forest <;> cases livestock <;> decide

example : listedResourceQualifies .water true false false false = true := by decide
example : listedResourceQualifies .climate false false false false = false := by decide
```

</details>

> 第三十四条　违反本条例规定，依法应当给予行政处罚的，依照有关法律、法规的规定执行。

[第 34 条 · 违法行为的行政处罚依据 · 查看 Lean 形式化](辽宁省农业资源综合管理与保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法行为的行政处罚依据。违反本条例且依法应当处罚时依有关法律法规执行 -/
def referToApplicablePenaltyLaw (violates penaltyRequiredByLaw : Bool) : Bool :=
  violates && penaltyRequiredByLaw

theorem violationAloneDoesNotRefer (penaltyRequiredByLaw : Bool) :
    referToApplicablePenaltyLaw true penaltyRequiredByLaw = penaltyRequiredByLaw := by
  cases penaltyRequiredByLaw <;> decide

example : referToApplicablePenaltyLaw true true = true := by decide
example : referToApplicablePenaltyLaw true false = false := by decide
example : referToApplicablePenaltyLaw false true = false := by decide
```

</details>

### [辽宁省农业集体经济承包合同条例](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7)

索引公布日 2020-11-25，施行日 2021-01-01。

> 第九条　发包的项目、方式及承包形式、指标、期限、分配方法等，应当经资源、资产权属单位的成员（村民）大会或者代表会议充分协商、讨论决定。

[第 9 条 · 发包事项的会议决定 · 查看 Lean 形式化](辽宁省农业集体经济承包合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发包事项的会议决定。会议须为权属单位的成员（村民）大会或代表会议，并经充分协商、讨论后作出决定。 -/
def passesContractDecisionChecks (membersMeeting representativesMeeting consultation discussion decision : Bool) : Bool :=
  (membersMeeting || representativesMeeting) && consultation && discussion && decision

theorem discussion_is_required (membersMeeting representativesMeeting consultation decision : Bool) :
    passesContractDecisionChecks membersMeeting representativesMeeting consultation false decision = false := by
  simp [passesContractDecisionChecks]

example : passesContractDecisionChecks false true true true true = true := by decide
example : passesContractDecisionChecks false false true true true = false := by decide
```

</details>

> 第十一条　承包期限，应当本着有利于发展生产，调动承包者的积极性，正确处理国家、集体、个人三者关系，保护自然资源和生态平衡，提高经济效益和社会效益的原则确定。
> 耕地的承包期为30年；草地的承包期为30年至50年。林地的承包期为30年至70年；特殊林木的林地承包期，经国务院林业行政主管部门批准可以延长。
> 承包方在承包期间，信守合同、履行义务、依法经营的，合同期满后，享有接续承包的优先权。

[第 11 条 · 不同用地的承包期限 · 查看 Lean 形式化](辽宁省农业集体经济承包合同条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不同用地的承包期限。耕地是30年，草地30至50年，林地30至70年。记录特殊林木林地超过70年时须获国务院林业行政主管部门批准。 -/
inductive LandKind where
  | cropland
  | grassland
  | forest
  | specialForest

def passesTermCheck (kind : LandKind) (years : Nat) (extensionApproved : Bool) : Bool :=
  match kind with
  | .cropland => decide (years = 30)
  | .grassland => decide (30 ≤ years ∧ years ≤ 50)
  | .forest => decide (30 ≤ years ∧ years ≤ 70)
  | .specialForest => decide (30 ≤ years) && (decide (years ≤ 70) || extensionApproved)

theorem special_forest_over_seventy_requires_approval (years : Nat) (h : 70 < years) :
    passesTermCheck .specialForest years false = false := by
  have outside : ¬ years ≤ 70 := Nat.not_le_of_gt h
  simp [passesTermCheck, outside]

example : passesTermCheck .specialForest 71 true = true := by decide
example : passesTermCheck .specialForest 71 false = false := by decide
example : passesTermCheck .grassland 50 false = true := by decide
example : passesTermCheck .grassland 51 true = false := by decide
```

</details>

### [辽宁省农作物种子管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53)

索引公布日 2023-09-27，施行日 2023-12-01。

> 第十七条　其他省、自治区、直辖市通过审定的主要农作物品种引种到本省同一适宜生态区的，引种者应当将引种的品种和区域报省农业农村主管部门备案，由省农业农村主管部门发布公告。
> 引种者对引种品种的真实性、适应性和安全性负责。
> 引种品种被原审定省份撤销审定的，应当停止在本省推广、销售，由省农业农村主管部门撤销引进品种备案，并发布公告。

[第 17 条 · 引种品种备案的后续行政处理 · 查看 Lean 形式化](辽宁省农作物种子管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引种品种备案的后续行政处理。原审定省份撤销引种品种审定时，省农业农村主管部门撤销备案并发布公告。 -/
def postWithdrawalActions (originalApprovalWithdrawn : Bool) : Bool × Bool :=
  if originalApprovalWithdrawn then (true, true) else (false, false)

theorem withdrawalRequiresBothActions (withdrawn : Bool) :
    postWithdrawalActions withdrawn = (true, true) ↔ withdrawn = true := by
  cases withdrawn <;> simp [postWithdrawalActions]

example : postWithdrawalActions true = (true, true) := rfl
example : postWithdrawalActions false = (false, false) := rfl
```

</details>

> 第二十四条　种子广告的内容应当符合有关法律、法规的规定，主要性状描述等应当与审定、引种备案、登记、认定的信息一致，不得作虚假或者误导性宣传。

[第 24 条 · 种子广告内容审查 · 查看 Lean 形式化](辽宁省农作物种子管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 种子广告内容审查。广告须符合法律法规，相关描述须和适用的官方信息一致，且不得虚假或误导。 -/
def advertisingContentComplies (lawful consistent falseClaim misleading : Bool) : Bool :=
  lawful && consistent && !falseClaim && !misleading

theorem misleadingAdvertisementFails (lawful consistent falseClaim : Bool) :
    advertisingContentComplies lawful consistent falseClaim true = false := by
  simp [advertisingContentComplies]

example : advertisingContentComplies true true false false = true := rfl
example : advertisingContentComplies true false false false = false := rfl
```

</details>

### [辽宁省农村集体资产条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0)

国家库快照版本 4028abcc6127779301612860cc5b1ff0。

> 第八条　集体资产所有权发生争议，当事人应当协商解决；协商不成的，除法律、法规另有规定外，可申请主管机关处理，也可以直接向人民法院起诉。

[第 8 条 · 协商未果后的默认途径 · 查看 Lean 形式化](辽宁省农村集体资产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 协商未果后的默认途径。在集体资产所有权争议协商未果且法律法规没有另行规定时，可以申请主管机关处理，也可以直接起诉 -/
inductive DisputeRoute where
  | competentAuthority | directSuit
  deriving DecidableEq

def defaultRouteAvailable (negotiationFailed specialProvision : Bool)
    (_route : DisputeRoute) : Bool :=
  negotiationFailed && !specialProvision

theorem unsuccessful_negotiation_allows_either_route (route : DisputeRoute) :
    defaultRouteAvailable true false route = true := by rfl

example : defaultRouteAvailable true false .directSuit = true := by decide
example : defaultRouteAvailable true true .competentAuthority = false := by decide
```

</details>

> 第二十三条　农村集体经济组织及其经营单位的主要负责人离任和年终收益分配，应当事先经农村集体经济审计机构审计。

[第 23 条 · 审计发生在离任或年终分配之前 · 查看 Lean 形式化](辽宁省农村集体资产条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 审计发生在离任或年终分配之前。农村集体经济组织及其经营单位主要负责人离任或年终收益分配触发事前审计 -/
def priorAuditSatisfied (principalLeaves yearEndDistribution auditedBefore : Bool) : Bool :=
  !(principalLeaves || yearEndDistribution) || auditedBefore

theorem either_event_requires_prior_audit
    (principalLeaves yearEndDistribution auditedBefore : Bool)
    (trigger : (principalLeaves || yearEndDistribution) = true) :
    priorAuditSatisfied principalLeaves yearEndDistribution auditedBefore = auditedBefore := by
  unfold priorAuditSatisfied
  rw [trigger]
  rfl

example : priorAuditSatisfied false true true = true := by decide
example : priorAuditSatisfied true false false = false := by decide
```

</details>

### [辽宁省动物防疫条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072)

索引公布日 2015-11-27，施行日 2016-02-01。

> 第四条　县以上兽医主管部门负责动物防疫工作。
> 发展改革、财政、公安、卫生计生、林业、食品药品监管、人社、交通、环保、出入境检验检疫等部门按照各自的职责做好动物防疫相关工作。

[第 4 条 · 主管部门和有关部门的职责 · 查看 Lean 形式化](辽宁省动物防疫条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门和有关部门的职责。县以上兽医主管部门负责本项行政工作。其他有关部门按各自职责办理相关工作。 -/
inductive DepartmentRole where
  | veterinaryAuthority
  | relatedDepartment

def assignedDuty (role : DepartmentRole) (countyOrAbove withinOwnRemit : Bool) : Bool :=
  match role with
  | .veterinaryAuthority => countyOrAbove
  | .relatedDepartment => withinOwnRemit

theorem allocated_duties (level remit : Bool) :
    assignedDuty .veterinaryAuthority level remit = level ∧
    assignedDuty .relatedDepartment level remit = remit := by
  exact ⟨rfl, rfl⟩

example : assignedDuty .veterinaryAuthority true false = true := by decide
example : assignedDuty .relatedDepartment true false = false := by decide
```

</details>

> 第三十六条　乡镇人民政府、涉农街道办事处应当经县兽医主管部门审核同意聘用村级动物防疫员，并为村级动物防疫员提供必要的防疫经费和器材。
> 县以上人民政府应当保障村级动物防疫员所需工作补贴经费，逐步提高村级动物防疫员工作补贴标准。

[第 36 条 · 人员聘用审核与补贴预算 · 查看 Lean 形式化](辽宁省动物防疫条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人员聘用审核与补贴预算。乡镇政府和涉农街道聘用村级人员须获县级主管部门审核同意。县以上政府保障工作补贴资金。 -/
def hiringRoute (townshipOrAgriculturalStreet countyApproval : Bool) : Bool :=
  townshipOrAgriculturalStreet && countyApproval

def allowanceBudgetDuty (government countyOrAbove : Bool) : Bool :=
  government && countyOrAbove

theorem approval_and_budget_responsibilities (localBody approval government countyOrAbove : Bool) :
    (hiringRoute localBody approval = true ↔ localBody = true ∧ approval = true) ∧
    (allowanceBudgetDuty government countyOrAbove = true ↔ government = true ∧ countyOrAbove = true) := by
  simp [hiringRoute, allowanceBudgetDuty]

example : hiringRoute true true = true ∧ allowanceBudgetDuty true true = true := by decide
example : hiringRoute true false = false ∧ allowanceBudgetDuty true false = false := by decide
example : allowanceBudgetDuty false true = false := by rfl
```

</details>

### [辽宁省劳动监察条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d)

国家库快照版本 4028abcc6127779301612866c70f258d。

> 第十八条　劳动监察人员实施监察必须两人以上，出示《劳动保障监察证》，并对被检查单位的商业、技术秘密予以保密。

[第 18 条 · 劳动监察人数、证件及保密 · 查看 Lean 形式化](辽宁省劳动监察条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 劳动监察人数、证件及保密。至少两人、出示证件、保护商业秘密和技术秘密 -/
def inspectionMeetsRequirements (inspectors : Nat)
    (credentialsShown commercialSecretsProtected technicalSecretsProtected : Bool) : Bool :=
  decide (2 ≤ inspectors) && credentialsShown && commercialSecretsProtected &&
    technicalSecretsProtected

theorem singleInspectorInsufficient (credentials commercial technical : Bool) :
    inspectionMeetsRequirements 1 credentials commercial technical = false := rfl

example : inspectionMeetsRequirements 2 true true true = true := by decide
example : inspectionMeetsRequirements 2 true true false = false := by decide
```

</details>

> 第二十一条　违反本条例其他规定，在《中华人民共和国劳动合同法》、《劳动合同法实施条例》和《劳动保障监察条例》中有处罚规定的，按照法律、行政法规的规定执行。

[第 21 条 · 违反本条例其他规定时的处罚依据 · 查看 Lean 形式化](辽宁省劳动监察条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反本条例其他规定时的处罚依据。有该类违反行为且任一列明规范规定处罚时，依法律、行政法规执行 -/
def appliesReferencedPenalty (violatedOtherProvision contractLaw implementationRegulation
    inspectionRegulation : Bool) : Bool :=
  violatedOtherProvision && (contractLaw || implementationRegulation || inspectionRegulation)

theorem inspectionRegulationAloneSufficesWithViolation (violatedOtherProvision : Bool) :
    appliesReferencedPenalty violatedOtherProvision false false true = violatedOtherProvision := by
  cases violatedOtherProvision <;> rfl

example : appliesReferencedPenalty true false true false = true := by decide
example : appliesReferencedPenalty true false false false = false := by decide
example : appliesReferencedPenalty false false true false = false := by decide
```

</details>

### [辽宁省医疗废物管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3)

索引公布日 2021-07-28，施行日 2021-10-01。

> 第三条　省、市、县（含县级市、区，下同）人民政府应当将医疗废物管理工作纳入国民经济和社会发展规划、生态环境保护规划，建立健全医疗废物收集转运处置体系，并按照国家有关规定组织建设医疗废物集中处置设施。在重大传染病疫情等突发事件发生时，统筹协调医疗废物的收集、运送、贮存、处置等工作。

[第 3 条 · 首句规划义务 · 查看 Lean 形式化](辽宁省医疗废物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句规划义务。省、市、县人民政府须将管理工作纳入国民经济和社会发展规划及生态环境保护规划 -/
inductive GovernmentLevel where
  | province | city | county | township
  deriving DecidableEq

def planningDutyMet (level : GovernmentLevel) (developmentPlan environmentPlan : Bool) : Bool :=
  match level with
  | .province | .city | .county => developmentPlan && environmentPlan
  | .township => true

theorem bothPlansRequired (level : GovernmentLevel) (covered : level ≠ .township)
    (developmentPlan environmentPlan : Bool)
    (met : planningDutyMet level developmentPlan environmentPlan = true) :
    developmentPlan = true ∧ environmentPlan = true := by
  cases level <;> simp_all [planningDutyMet]

example : planningDutyMet .province true true = true := by decide
example : planningDutyMet .county true false = false := by decide
```

</details>

> 第四条　省、市、县卫生健康主管部门（以下简称卫生健康主管部门）负责对本行政区域内医疗废物收集、运送、贮存、处置活动中的疾病防治工作实施统一监督管理。
> 省、市、县生态环境主管部门（以下简称生态环境主管部门）负责对本行政区域内医疗废物收集、运送、贮存、处置活动中的环境污染防治工作实施统一监督管理。
> 发展改革、住房城乡建设、交通运输等有关部门，按照各自职责，依法做好医疗废物管理的相关工作。

[第 4 条 · 前两款统一监督管理分工 · 查看 Lean 形式化](辽宁省医疗废物管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款统一监督管理分工。省、市、县按行政区域及事项分配统一监督管理职能 -/
inductive OversightSubject where
  | diseasePrevention | pollutionPrevention

inductive OversightOffice where
  | health | environment
  deriving DecidableEq

def unifiedOversight (level : GovernmentLevel) (inJurisdiction : Bool)
    (subject : OversightSubject) : Option OversightOffice :=
  if level = .township || !inJurisdiction then none
  else
    match subject with
    | .diseasePrevention => some .health
    | .pollutionPrevention => some .environment

theorem environmentOversightAssignment (level : GovernmentLevel) (covered : level ≠ .township) :
    unifiedOversight level true .pollutionPrevention = some .environment := by
  cases level <;> simp_all [unifiedOversight]

example : unifiedOversight .city true .diseasePrevention = some .health := by decide
example : unifiedOversight .county false .pollutionPrevention = none := by decide
```

</details>

### [辽宁省县乡两级人民代表大会选举实施细则](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e)

索引公布日 2026-03-25，施行日 2026-03-25。

> 第二十六条　县、区和乡、镇人民代表大会代表实行差额选举，正式代表候选人的人数应当多于应选代表名额三分之一至一倍。

[第 26 条 · 正式代表候选人数量 · 查看 Lean 形式化](辽宁省县乡两级人民代表大会选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正式代表候选人数量。按应选名额的三分之一至一倍计算候选人增加幅度，以整数不等式表达端点。 -/
def candidateCountAllowed (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem threeSeatsCandidateBounds (candidates : Nat) :
    candidateCountAllowed 3 candidates ↔ 4 ≤ candidates ∧ candidates ≤ 6 := by
  unfold candidateCountAllowed
  omega

example : candidateCountAllowed 3 4 := by
  unfold candidateCountAllowed
  decide

example : ¬ candidateCountAllowed 3 7 := by
  unfold candidateCountAllowed
  decide
```

</details>

> 第三十一条　流动票箱在使用时至少有两名监票人和一名工作人员负责。

[第 31 条 · 流动票箱人员配置 · 查看 Lean 形式化](辽宁省县乡两级人民代表大会选举实施细则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流动票箱人员配置。使用流动票箱时，至少安排两名监票人和一名工作人员。 -/
def mobileBoxStaffed (supervisors workers : Nat) : Prop :=
  2 ≤ supervisors ∧ 1 ≤ workers

theorem oneSupervisorInsufficient (workers : Nat) :
    ¬ mobileBoxStaffed 1 workers := by
  unfold mobileBoxStaffed
  omega

example : mobileBoxStaffed 2 1 := by
  unfold mobileBoxStaffed
  decide

example : ¬ mobileBoxStaffed 3 0 := by
  unfold mobileBoxStaffed
  decide
```

</details>

### [辽宁省县级人民代表大会常务委员会街道工作委员会工作条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec)

索引公布日 2025-09-26，施行日 2025-11-01。

> 第七条　街道人大工委主任负责召集并主持街道人大工委会议，落实街道人大工委会议通过的事项，处理街道人大工委的日常工作。街道人大工委副主任协助主任工作。

[第 7 条 · 主任与副主任工作分工 · 查看 Lean 形式化](辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主任与副主任工作分工。主任负责召集并主持会议、落实会议通过事项、处理日常工作，副主任协助主任 -/
def dutiesPerformed (convened chaired implementedDecisions handledDailyWork deputyAssisted : Bool) : Bool :=
  convened && chaired && implementedDecisions && handledDailyWork && deputyAssisted

theorem conveningWithoutChairingFails (implementedDecisions handledDailyWork deputyAssisted : Bool) :
    dutiesPerformed true false implementedDecisions handledDailyWork deputyAssisted = false := by
  simp [dutiesPerformed]

example : dutiesPerformed true true true true true = true := by decide
example : dutiesPerformed true true true true false = false := by decide
```

</details>

> 第十六条　街道人大工委的工作经费，列入县级财政预算，专款专用。

[第 16 条 · 街道人大工委工作经费 · 查看 Lean 形式化](辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道人大工委工作经费。工作经费同时须列入县级财政预算和专款专用 -/
def fundingCompliant (inCountyBudget usedOnlyForDesignatedPurpose : Bool) : Bool :=
  inCountyBudget && usedOnlyForDesignatedPurpose

theorem budgetedFundsStillEarmarked (usedOnlyForDesignatedPurpose : Bool) :
    fundingCompliant true usedOnlyForDesignatedPurpose = usedOnlyForDesignatedPurpose := by
  rfl

example : fundingCompliant true true = true := by decide
example : fundingCompliant false true = false := by decide
```

</details>

### [辽宁省反家庭暴力条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74)

索引公布日 2025-11-28，施行日 2026-02-01。

> 第三条　反家庭暴力工作遵循预防为主，教育、矫治与惩处相结合的原则。
> 反家庭暴力工作应当尊重受害人真实意愿，保护当事人隐私。处置涉及家庭暴力案事件的有关部门、组织和人员，对获悉的当事人及证人、举报人等有关人员信息、隐私负有保密义务。

[第 3 条 · 处置工作中的个人信息保密义务 · 查看 Lean 形式化](辽宁省反家庭暴力条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处置工作中的个人信息保密义务。承办部门、组织及个人须对获悉的当事人、证人及举报人等的个人信息和隐私保密。 -/
inductive InformationSubject where
  | party | witness | reporter | otherRelated | unrelated
  deriving DecidableEq

def caseConfidentiality (handlingCase learnedInformation : Bool)
    (subject : InformationSubject) : Bool :=
  match subject with
  | .party | .witness | .reporter | .otherRelated => handlingCase && learnedInformation
  | .unrelated => false

theorem confidentialityCoversAcquiredWitnessInformation (handlingCase learnedInformation : Bool) :
    caseConfidentiality handlingCase learnedInformation .witness = true ↔
      handlingCase = true ∧ learnedInformation = true := by
  simp [caseConfidentiality]

example : caseConfidentiality true true .reporter = true := by decide
example : caseConfidentiality true false .party = false := by decide
example : caseConfidentiality false true .witness = false := by decide
example : caseConfidentiality true true .unrelated = false := by decide
```

</details>

> 第二十三条　临时庇护场所应当及时接收家庭暴力受害人，并做好下列工作：
> （一）提供临时食宿救助，做好安全防护和隐私保护工作；
> （二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人应当给予适合其年龄、智力、心理的照顾；
> （三）协调医疗、法律援助、心理辅导、社会工作服务等机构提供相应服务；
> （四）提供法律、法规规定的其他临时救助服务。

[第 23 条 · 临时救助中的照顾安排 · 查看 Lean 形式化](辽宁省反家庭暴力条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时救助中的照顾安排。无民事行为能力和限制民事行为能力的受助者，应获得适合其年龄、智力和心理的照顾。 -/
inductive CareCapacity where
  | none | limited | full

def meetsTailoredCareRequirement (capacity : CareCapacity)
    (ageAppropriate intellectualFit psychologicalFit : Bool) : Bool :=
  match capacity with
  | .none | .limited => ageAppropriate && intellectualFit && psychologicalFit
  | .full => true

theorem tailoredCareRequiresAllThree (capacity : CareCapacity)
    (covered : capacity = .none ∨ capacity = .limited)
    (ageAppropriate intellectualFit psychologicalFit : Bool) :
    meetsTailoredCareRequirement capacity ageAppropriate intellectualFit psychologicalFit = true ↔
      ageAppropriate = true ∧ intellectualFit = true ∧ psychologicalFit = true := by
  rcases covered with rfl | rfl <;> simp [meetsTailoredCareRequirement, and_assoc]

example : meetsTailoredCareRequirement .limited true true true = true := by decide
example : meetsTailoredCareRequirement .none true true false = false := by decide
```

</details>

### [辽宁省反走私综合治理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019)

索引公布日 2015-07-30。

> 第四条　省、市、县（含县级市、区，下同）人民政府反走私综合治理工作机构，负责本行政区域内反走私综合治理的组织、指导、协调、监督、检查等工作。
> 海关、海警、公安、工商、食品药品监督、烟草专卖、经济信息化、环保、交通、农业、林业、海洋渔业、外经贸、文化、税务、知识产权、检验检疫、海事、外汇等行政管理部门，按照各自职责，做好反走私综合治理工作。
> 乡（镇）人民政府、街道办事处应当支持和配合有关行政管理部门开展反走私综合治理工作，并指导村民委员会、居民委员会做好反走私综合治理的相关工作。

[第 4 条 · 第三款的基层行政协作分工 · 查看 Lean 形式化](辽宁省反走私综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的基层行政协作分工。乡镇人民政府和街道办事处配合有关行政管理部门，并指导村民委员会、居民委员会完成相关工作 -/
inductive LocalBody where
  | townshipGovernment
  | subdistrictOffice
  | residentsCommittee

inductive CooperationTask where
  | supportAdministrativeDepartments
  | guideVillageAndResidentsCommittees

def hasThirdParagraphDuty (body : LocalBody) (task : CooperationTask) : Bool :=
  match body, task with
  | .townshipGovernment, .supportAdministrativeDepartments
  | .townshipGovernment, .guideVillageAndResidentsCommittees
  | .subdistrictOffice, .supportAdministrativeDepartments
  | .subdistrictOffice, .guideVillageAndResidentsCommittees => true
  | .residentsCommittee, _ => false

theorem townshipAndSubdistrictShareDuties (task : CooperationTask) :
    hasThirdParagraphDuty .townshipGovernment task = true ∧
    hasThirdParagraphDuty .subdistrictOffice task = true := by
  cases task <;> decide

example : hasThirdParagraphDuty .subdistrictOffice .guideVillageAndResidentsCommittees = true := by decide
example : hasThirdParagraphDuty .residentsCommittee .guideVillageAndResidentsCommittees = false := by decide
```

</details>

> 第七条　省、市、县人民政府应当组织海关、工商、食品药品监督、外经贸、税务、检验检疫、外汇等行政管理部门，建立进出口企业诚信守法分类管理制度，将进出口企业诚信守法信息纳入企业信用档案信息系统，按照信用等级进行动态管理，防范走私行为的发生。
> 反走私综合治理工作机构应当指导进出口行业协会，建立健全行业自律机制，引导进出口企业依法建立和完善进出口经营管理制度，提高企业自律管理能力。

[第 7 条 · 第一款的进出口企业信用分类管理 · 查看 Lean 形式化](辽宁省反走私综合治理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的进出口企业信用分类管理。省市县人民政府组织有关部门建立分类制度、将诚信守法信息纳入企业信用档案，并按信用等级动态管理 -/
def coversCreditManagement (classification records dynamicByGrade : Bool) : Bool :=
  classification && records && dynamicByGrade

theorem creditManagementRequiresAllSteps (classification records dynamicByGrade : Bool) :
    coversCreditManagement classification records dynamicByGrade = true ↔
      classification = true ∧ records = true ∧ dynamicByGrade = true := by
  cases classification <;> cases records <;> cases dynamicByGrade <;> decide

example : coversCreditManagement true true true = true := by decide
example : coversCreditManagement true false true = false := by decide
```

</details>

### [辽宁省古生物化石保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd)

索引公布日 2018-03-27，施行日 2018-03-27。

> 第八条　具有重要科学研究价值或者数量稀少的下列化石，应当列为重点保护化石：
> （一）已经命名的化石种属的模式标本；
> （二）保存完整或者较完整的古脊椎动物实体化石；
> （三）大型的或者集中分布的高等植物化石、无脊椎动物化石和古脊椎动物的足迹等遗迹化石；
> （四）国务院国土资源主管部门确定的其他需要重点保护的化石。

[第 8 条 · 重点保护化石认定 · 查看 Lean 形式化](辽宁省古生物化石保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护化石认定。具有重要科学研究价值或数量稀少，且属于列举类别的化石，应当列为重点保护化石。 -/
def keyProtectionRequired (importantResearchValue scarce listedCategory : Bool) : Bool :=
  (importantResearchValue || scarce) && listedCategory

theorem scarceListedFossilQualifies (importantResearchValue : Bool) :
    keyProtectionRequired importantResearchValue true true = true := by
  simp [keyProtectionRequired]

example : keyProtectionRequired true false true = true := rfl
example : keyProtectionRequired true true false = false := rfl
```

</details>

> 第二十四条　公安、工商、海关等部门依法没收的化石，应当登记造册，妥善保管，结案后应当无偿移交国土资源行政管理部门，由国土资源行政管理部门指定的国有化石收藏单位收藏。

[第 24 条 · 没收化石的登记保管与移交 · 查看 Lean 形式化](辽宁省古生物化石保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 没收化石的登记保管与移交。依法没收的化石须登记造册、妥善保管，结案后无偿移交国土资源行政管理部门，由该部门指定国有化石收藏单位收藏。 -/
def custodyComplete (registered properlyStored : Bool) : Bool :=
  registered && properlyStored

def gratuitousFossilTransferRequired (lawfullyConfiscated caseClosed : Bool) : Bool :=
  lawfullyConfiscated && caseClosed

def handlingComplete (caseClosed registered stored gratis toLandOffice designatedStateCollection : Bool) : Bool :=
  custodyComplete registered stored &&
    (!caseClosed || (gratis && toLandOffice && designatedStateCollection))

theorem caseClosureControlsTransfer (registered stored : Bool) :
    handlingComplete false registered stored false false false = custodyComplete registered stored ∧
    handlingComplete true registered stored false true true = false ∧
    gratuitousFossilTransferRequired true true = true := by
  simp [handlingComplete, gratuitousFossilTransferRequired]

example : handlingComplete true true true true true true = true := rfl
example : handlingComplete true true true true true false = false := rfl
example : handlingComplete false true false false false false = false := rfl
example : gratuitousFossilTransferRequired true false = false := rfl
```

</details>

### [辽宁省司法鉴定条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755)

索引公布日 2018-10-11，施行日 2019-01-01。

> 第二十一条　人民法院、人民检察院、公安机关等办案机关（以下简称委托人）应当完善鉴定机构选择和委托程序。对本条例规定的司法鉴定事项有争议，委托人需要委托司法鉴定的，应当在纳入司法行政部门编制的鉴定机构、鉴定人名册中进行选择。

[第 21 条 · 第二句名册选择义务 · 查看 Lean 形式化](辽宁省司法鉴定条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句名册选择义务。条例规定的鉴定事项有争议且需要委托鉴定时，应从名册中选择。 -/
def meetsRosterRequirement (disputedCoveredItem needsCommission listed : Bool) : Bool :=
  !(disputedCoveredItem && needsCommission) || listed

theorem activeRosterRequirement (listed : Bool) :
    meetsRosterRequirement true true listed = listed := rfl

example : meetsRosterRequirement true true true = true := by decide
example : meetsRosterRequirement true true false = false := by decide
example : meetsRosterRequirement true false false = true := by decide
```

</details>

> 第二十九条　有下列情形之一的，鉴定机构可以根据委托人的要求进行补充鉴定:\
> （一）原委托鉴定事项有遗漏；\
> （二）委托人就原委托鉴定事项提供新的鉴定材料；\
> （三）需要补充鉴定的其他情形。\
> 补充鉴定是原委托鉴定的组成部分，一般应当由原鉴定人进行。

[第 29 条 · 第一款补充鉴定条件 · 查看 Lean 形式化](辽宁省司法鉴定条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款补充鉴定条件。有委托人要求且存在遗漏、新材料或其他需要补充鉴定的情形时，可以补充鉴定。 -/
def maySupplement (requested omitted newMaterial otherGround : Bool) : Bool :=
  requested && (omitted || newMaterial || otherGround)

theorem omissionAllowsSupplement (newMaterial otherGround : Bool) :
    maySupplement true true newMaterial otherGround = true := rfl

example : maySupplement true false true false = true := by decide
example : maySupplement false true false false = false := by decide
example : maySupplement true false false false = false := by decide
```

</details>

### [辽宁省各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97)

索引公布日 2024-09-26，施行日 2024-09-26。

> 第十二条　审查要求由接收登记机构接收、登记，转送有关专门委员会、常务委员会工作机构进行审查。
> 审查建议由法制工作机构接收、登记并研究。必要时，送有关专门委员会、常务委员会工作机构进行审查，提出意见。
> 对审查建议中提出审查的规范性文件有关规定进行过审查，已有审查结论或者处理意见的，可以不再进行审查。

[第 12 条 · 规范性文件备案审查 · 查看 Lean 形式化](辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范性文件备案审查。对审查建议所指有关规定，已经审查并已有审查结论或者处理意见的，可不再审查。 -/
def mayOmitRepeatReview (reviewed hasConclusion hasDisposition : Bool) : Bool :=
  reviewed && (hasConclusion || hasDisposition)
theorem mayOmitRepeatReview_iff (reviewed hasConclusion hasDisposition : Bool) :
    mayOmitRepeatReview reviewed hasConclusion hasDisposition = true ↔
      reviewed = true ∧ (hasConclusion = true ∨ hasDisposition = true) := by
  cases reviewed <;> cases hasConclusion <;> cases hasDisposition <;> decide
example : mayOmitRepeatReview true false true = true := by decide
example : mayOmitRepeatReview false true true = false := by decide
example : mayOmitRepeatReview true false false = false := by decide
```

</details>

> 第二十九条　违反本条例规定，制定机关迟报、漏报规范性文件，或者未按时补充报送、重新报送备案的，由人民代表大会常务委员会予以通报，并责令限期改正；逾期未改正的，应当提出处理意见，经常务委员会主任会议决定后，建议制定机关对相关责任人员依法给予处分。

[第 29 条 · 备案违规处理 · 查看 Lean 形式化](辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案违规处理。对法定报送违规，经责令限期改正仍逾期未改正的，提出处理意见，经主任会议决定后，建议制定机关依法处分相关责任人员。 -/
inductive FilingViolation where
  | none
  | late
  | omitted
  | lateSupplement
  | lateResubmission
  deriving DecidableEq

def suggestDiscipline (violation : FilingViolation)
    (uncorrectedAfterDeadline directorsMeetingDecided : Bool) : Bool :=
  decide (violation ≠ FilingViolation.none) &&
    uncorrectedAfterDeadline && directorsMeetingDecided
theorem suggestDiscipline_iff (violation : FilingViolation)
    (uncorrectedAfterDeadline directorsMeetingDecided : Bool) :
    suggestDiscipline violation uncorrectedAfterDeadline directorsMeetingDecided = true ↔
      violation ≠ FilingViolation.none ∧ uncorrectedAfterDeadline = true ∧
        directorsMeetingDecided = true := by
  cases violation <;> cases uncorrectedAfterDeadline <;> cases directorsMeetingDecided <;> decide
example : suggestDiscipline .lateSupplement true true = true := by decide
example : suggestDiscipline .omitted true false = false := by decide
example : suggestDiscipline .late false true = false := by decide
```

</details>

### [辽宁省固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c)

索引公布日 2024-09-26，施行日 2024-12-01。

> 第十三条　建设产生、贮存、利用、处置固体废物的项目，应当依法进行环境影响评价。建设项目进行环境影响评价时，应当按照法律、法规和技术规范等有关规定识别建设项目产生的副产品、固体废物，对固体废物种类、数量、利用或者处置方式、环境风险等进行评价，加强危险废物的危险特性分析，制定环境污染防治措施，并遵守国家有关建设项目环境保护管理的规定。

[第 13 条 · 首句的建设项目环境影响评价义务 · 查看 Lean 形式化](辽宁省固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首句的建设项目环境影响评价义务。项目建设涉及产生、贮存、利用、处置固体废物任一项即触发评价义务 -/
def assessmentRequired (construction generation storage use disposal : Bool) : Bool :=
  construction && (generation || storage || use || disposal)

theorem constructionStorageRequiresAssessment :
    assessmentRequired true false true false false = true := by decide

example : assessmentRequired true false false false true = true := by decide
example : assessmentRequired true false false false false = false := by decide
```

</details>

> 第五十一条　生态环境、教育、科技、农业农村、卫生健康、市场监管、疾病预防控制等部门在各自职责范围内负责各级各类实验室产生的固体废物污染环境防治的监督管理工作。
> 设有实验室的企业、教育机构、科研机构等单位应当建立实验室固体废物管理制度，对产生的废药剂、废试剂等废弃物，依法分类收集、贮存、运输、利用、处置。实验室固体废物属于危险废物的，应当按照危险废物管理。

[第 51 条 · 首款的监督管理职责 · 查看 Lean 形式化](辽宁省固体废物污染环境防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款的监督管理职责。列明部门对属于自身职责范围的实验室固体废物污染环境防治事项负责 -/
def laboratoryWasteSupervision
    (listedDepartment withinAssignedDuties laboratoryWasteMatter : Bool) : Bool :=
  listedDepartment && withinAssignedDuties && laboratoryWasteMatter

theorem outOfScopeOutsideSupervisionDuty
    (listedDepartment laboratoryWasteMatter : Bool) :
    laboratoryWasteSupervision listedDepartment false laboratoryWasteMatter = false := by
  cases listedDepartment <;> rfl

example : laboratoryWasteSupervision true true true = true := by decide
example : laboratoryWasteSupervision true false true = false := by decide
```

</details>

### [辽宁省国家工作人员宪法宣誓组织办法](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1)

索引公布日 2025-09-26，施行日 2025-09-26。

> 第二条　地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者决定任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。

[第 2 条 · 就职时公开宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 就职时公开宣誓。地方人大选举或决定任命等方式产生的国家工作人员就职时，应公开宣誓。 -/
inductive AppointmentRoute where
  | localCongressElection | localCongressDecision
  | standingCommitteeElection | standingCommitteeDecision
  | localGovernment | supervisoryCommission | court | procuratorate | other

def publicOathDue (stateEmployee takingOffice countyOrAbove : Bool)
    (route : AppointmentRoute) : Bool :=
  stateEmployee && takingOffice &&
    (match route with
     | .standingCommitteeElection | .standingCommitteeDecision => countyOrAbove
     | .localCongressElection | .localCongressDecision | .localGovernment
     | .supervisoryCommission | .court | .procuratorate => true
     | .other => false)

theorem standingCommitteeAppointeeSwearsPublicly :
    publicOathDue true true true .standingCommitteeDecision = true := rfl

example : publicOathDue true true false .court = true := rfl
example : publicOathDue true true false .standingCommitteeDecision = false := rfl
example : publicOathDue true false true .localCongressElection = false := rfl
```

</details>

> 第四条　县级以上地方各级人民代表大会选举和通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由本级人民代表大会会议主席团组织：
> （一）人民代表大会常务委员会主任、副主任、秘书长、委员；
> （二）省长、副省长，市长、副市长，县长、副县长，区长、副区长；
> （三）监察委员会主任；
> （四）人民法院院长；
> （五）人民代表大会专门委员会主任委员、副主任委员、委员。

[第 4 条 · 本级人大会议主席团组织宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级人大会议主席团组织宣誓。县级以上地方人大选举和通过的列举人员，依法定程序产生后由本级人大会议主席团组织宣誓。 -/
inductive PresidiumOathOffice where
  | standingCommitteeMember | localExecutive | supervisoryCommissionDirector
  | courtPresident | specialCommitteeMember | other

def presidiumOrganizesOath (countyOrAbove selectedByLocalCongress lawfulSelection : Bool)
    (office : PresidiumOathOffice) : Bool :=
  countyOrAbove && selectedByLocalCongress && lawfulSelection &&
    (match office with
     | .other => false
     | _ => true)

theorem listedOfficialSwearsBeforePresidium :
    presidiumOrganizesOath true true true .courtPresident = true := rfl

example : presidiumOrganizesOath true true true .specialCommitteeMember = true := rfl
example : presidiumOrganizesOath true true false .localExecutive = false := rfl
example : presidiumOrganizesOath true true true .other = false := rfl
```

</details>

> 第六条　县级以上地方各级人民代表大会选举的本级人民检察院检察长，经上一级人民代表大会常务委员会批准后，进行宪法宣誓，宣誓仪式由本级人民代表大会常务委员会主任会议组织。

[第 6 条 · 本级检察长宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级检察长宣誓。县级以上地方人大选举本级检察长，经上一级人大常委会批准后，由本级人大常委会主任会议组织宣誓。 -/
def directorsMeetingOrganizesOath
    (countyOrAbove electedByLocalCongress sameLevelChiefProcurator approvedByUpperStandingCommittee : Bool) :
    Bool :=
  countyOrAbove && electedByLocalCongress && sameLevelChiefProcurator &&
    approvedByUpperStandingCommittee

theorem chiefProcuratorOathAwaitsApproval (countyOrAbove elected sameLevelChief : Bool) :
    directorsMeetingOrganizesOath countyOrAbove elected sameLevelChief false = false := by
  simp [directorsMeetingOrganizesOath]

example : directorsMeetingOrganizesOath true true true true = true := rfl
example : directorsMeetingOrganizesOath true false true true = false := rfl
```

</details>

> 第九条　县级以上地方各级人民代表大会常务委员会任命的下列检察人员，在依照法定程序产生后，进行宪法宣誓，宣誓仪式由提请任命的人民检察院组织：
> （一）人民检察院检察委员会委员、检察员；
> （二）人民检察院派出机构的检察长、副检察长、检察委员会委员、检察员；
> （三）专门检察院的检察长、副检察长、检察委员会委员、检察员。

[第 9 条 · 提请任命的人民检察院组织宣誓 · 查看 Lean 形式化](辽宁省国家工作人员宪法宣誓组织办法.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提请任命的人民检察院组织宣誓。县级以上地方人大常委会任命的列举检察人员，依法定程序产生后，由提请任命的人民检察院组织宣誓。 -/
inductive ProcuratorateOffice where
  | ordinary | dispatched | special | other

inductive ProcuratorialRole where
  | chief | deputyChief | committeeMember | procurator | other

def requestingProcuratorateOrganizesOath
    (countyOrAbove appointedByStandingCommittee lawfulAppointment : Bool)
    (office : ProcuratorateOffice) (role : ProcuratorialRole) : Bool :=
  countyOrAbove && appointedByStandingCommittee && lawfulAppointment &&
    (match office, role with
     | .ordinary, .committeeMember | .ordinary, .procurator => true
     | .dispatched, .chief | .dispatched, .deputyChief
     | .dispatched, .committeeMember | .dispatched, .procurator
     | .special, .chief | .special, .deputyChief
     | .special, .committeeMember | .special, .procurator => true
     | _, _ => false)

theorem requestingProcuratorateOrganizesForProcurator :
    requestingProcuratorateOrganizesOath true true true .ordinary .procurator = true := rfl

example : requestingProcuratorateOrganizesOath true true true .dispatched .chief = true := rfl
example : requestingProcuratorateOrganizesOath true true true .ordinary .chief = false := rfl
example : requestingProcuratorateOrganizesOath true true false .special .deputyChief = false := rfl
```

</details>

### [辽宁省地下水资源保护条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c)

索引公布日 2020-04-01，施行日 2020-04-01。

> 第二十六条　取用地下水的单位和个人未按照规定的期限封闭地下水取水工程的，由水行政主管部门依法封闭，封闭费用由取水人承担。

[第 26 条 · 地下水取水工程逾期未封闭 · 查看 Lean 形式化](辽宁省地下水资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取水工程逾期未封闭。负有按期封闭义务的取水人未按期封闭时，由水行政主管部门依法封闭，费用由取水人承担 -/
def authorityClosureAndUserCosts (closureRequired closedOnTime : Bool) : Bool × Bool :=
  let missedDeadline := closureRequired && !closedOnTime
  (missedDeadline, missedDeadline)

theorem missedClosureDeadlineTriggersAuthorityClosureAndUserCosts :
    authorityClosureAndUserCosts true false = (true, true) := by decide

example : (authorityClosureAndUserCosts true false).2 = true := by decide
example : authorityClosureAndUserCosts true true = (false, false) := by decide
```

</details>

> 第二十九条　未安装取水计量设施或者取水计量设施不能正常运行的，由水行政主管部门责令限期安装或者修复；情节严重的，吊销取水许可证。

[第 29 条 · 地下水取水计量设施的行政处理 · 查看 Lean 形式化](辽宁省地下水资源保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水取水计量设施的行政处理。未安装计量设施则责令限期安装，已安装但不能正常运行则责令限期修复。上述违法情节严重的吊销许可证 -/
def meterRemedies (installed functioning serious : Bool) : Bool × Bool × Bool :=
  (!installed, installed && !functioning, (!installed || !functioning) && serious)

theorem seriousMeterMalfunctionTriggersRepairOrderAndRevocation :
    meterRemedies true false true = (false, true, true) := by decide

example : meterRemedies false false false = (true, false, false) := by decide
example : meterRemedies true true false = (false, false, false) := by decide
```

</details>

### [辽宁省地名管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b)

国家库快照版本 4028abcc612777930161286ed8e12d0b。

> 第十七条　由于行政区划变更、城市改造、修建水库等原因消失的地名应予废止。废止的地名，有关部门应到县以上民政部门办理注销手续。

[第 17 条 · 地名废止和注销 · 查看 Lean 形式化](辽宁省地名管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地名废止和注销。因条文所列原因或同类原因消失的地名应废止，废止后由有关部门向县以上民政部门办注销 -/
def mustAbolishName (disappeared qualifyingCause : Bool) : Bool :=
  disappeared && qualifyingCause

def isRequiredCancellationOffice (abolished civilAffairs countyOrAbove : Bool) : Bool :=
  abolished && civilAffairs && countyOrAbove

theorem cancellation_office_for_abolished_names (civilAffairs countyOrAbove : Bool) :
    isRequiredCancellationOffice true civilAffairs countyOrAbove = true ↔
      civilAffairs = true ∧ countyOrAbove = true := by
  cases civilAffairs <;> cases countyOrAbove <;> decide

example : isRequiredCancellationOffice (mustAbolishName true true) true true = true := by decide
example : isRequiredCancellationOffice (mustAbolishName true true) true false = false := by decide
```

</details>

> 第二十四条　专业主管部门批准的地名由各专业部门设置和管理其地名标志，并接受同级民政部门监督和指导。
> 前款以外的地名标志，由县以上民政部门设置和管理。

[第 24 条 · 地名标志的设置和管理 · 查看 Lean 形式化](辽宁省地名管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地名标志的设置和管理。专业主管部门批准的地名由专业部门设置和管理标志，接受同级民政部门监督指导。其余由县以上民政部门设置和管理 -/
inductive SignAdministrator where
  | professionalDepartment | civilAffairsCountyOrAbove
  deriving DecidableEq

def signAdministrator (professionalApproval : Bool) : SignAdministrator :=
  if professionalApproval then .professionalDepartment else .civilAffairsCountyOrAbove

def signManagementMatches (professionalApproval : Bool) (actual : SignAdministrator)
    (sameLevelOversight guidance : Bool) : Bool :=
  decide (actual = signAdministrator professionalApproval) &&
    (!professionalApproval || (sameLevelOversight && guidance))

theorem professional_sign_management_has_oversight (actual : SignAdministrator) (x y : Bool) :
    signManagementMatches true actual x y = true ↔ actual = .professionalDepartment ∧ x = true ∧ y = true := by
  simp [signManagementMatches, signAdministrator]

example : signManagementMatches true .professionalDepartment true true = true := by decide
example : signManagementMatches true .professionalDepartment true false = false := by decide
example : signManagementMatches false .civilAffairsCountyOrAbove false false = true := by decide
```

</details>

### [辽宁省地方储备粮管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44)

索引公布日 2021-05-27，施行日 2021-08-01。

> 第六条　地方储备粮运营管理企业（以下简称运营管理企业）根据本级人民政府委托，对本级地方储备粮的收购、储存、轮换、销售实施日常管理并执行地方储备粮的动用计划，对地方储备粮的数量、质量和储存安全负责。
> 依法承担地方储备粮储备任务的企业（以下简称承储企业）应当确保负责储存的地方储备粮数量真实、质量良好、储存安全。

[第 6 条 · 运营管理企业的委托及层级 · 查看 Lean 形式化](辽宁省地方储备粮管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运营管理企业的委托及层级。运营管理企业根据本级人民政府委托，实施本级地方储备粮日常管理。 -/
def operatesLocalReserve (delegatedBySameLevel managesSameLevelReserve : Bool) : Bool :=
  delegatedBySameLevel && managesSameLevelReserve

theorem dailyManagementNeedsLocalMandate
    (delegatedBySameLevel managesSameLevelReserve : Bool)
    (covered : operatesLocalReserve delegatedBySameLevel managesSameLevelReserve = true) :
    delegatedBySameLevel = true ∧ managesSameLevelReserve = true := by
  cases delegatedBySameLevel <;> cases managesSameLevelReserve <;>
    simp_all [operatesLocalReserve]

example : operatesLocalReserve true true = true := rfl
example : operatesLocalReserve true false = false := rfl
example : operatesLocalReserve false true = false := rfl
```

</details>

> 第十三条　粮食和储备行政管理部门、财政部门对本行政区域内的运营管理企业、承储企业可以行使下列监督检查职权：
> （一）进入承储企业检查地方储备粮的数量、质量、品种和储存安全情况，检查粮食仓储设施、仓储条件是否符合国家标准和技术规范以及安全生产法律、法规的要求。
> （二）向有关单位和人员了解地方储备粮收储、轮换计划以及动用命令和有关财务的执行情况；
> （三）调阅、复制地方储备粮管理的有关资料、凭证；
> （四）对承储企业报送的购销数量、轮换进度、库存规模、质量安全等信息统计执行情况进行监督检查；
> （五）法律、法规规定的其他职权。

[第 13 条 · 调阅储备粮管理资料的部门和企业 · 查看 Lean 形式化](辽宁省地方储备粮管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调阅储备粮管理资料的部门和企业。粮食和储备行政管理部门、财政部门可对本行政区域内运营管理企业和承储企业调阅相关资料。 -/
inductive ReviewingDepartment where
  | grainAndReserve | finance | other

def mayReviewReserveRecords (department : ReviewingDepartment)
    (insideJurisdiction coveredEnterprise : Bool) : Bool :=
  match department with
  | .grainAndReserve | .finance => insideJurisdiction && coveredEnterprise
  | .other => false

theorem reviewRequiresLocalEnterprise (department : ReviewingDepartment)
    (coveredEnterprise : Bool) :
    mayReviewReserveRecords department false coveredEnterprise = false := by
  cases department <;> rfl

example : mayReviewReserveRecords .finance true true = true := rfl
example : mayReviewReserveRecords .grainAndReserve true false = false := rfl
example : mayReviewReserveRecords .other true true = false := rfl
```

</details>

### [辽宁省地质环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480)

索引公布日 2023-11-17，施行日 2023-11-17。

> 第八条　县以上人民政府自然资源主管部门在本行政区域内负责组织地质环境动态监测，完善地质环境监测网络。

[第 8 条 · 主管部门和本行政区域内的两项职责 · 查看 Lean 形式化](辽宁省地质环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门和本行政区域内的两项职责。县级以上人民政府自然资源主管部门在本行政区域内组织动态监测并完善监测网络 -/
inductive MonitoringReview
  | outsideScope | complete | incomplete
  deriving DecidableEq

def monitoringReview (countyLevelOrHigher naturalResourcesDepartment
    withinJurisdiction organizesMonitoring improvesNetwork : Bool) : MonitoringReview :=
  if countyLevelOrHigher && naturalResourcesDepartment && withinJurisdiction then
    if organizesMonitoring && improvesNetwork then .complete else .incomplete
  else .outsideScope

theorem monitoringReview_iff (level department jurisdiction monitoring network : Bool) :
    monitoringReview level department jurisdiction monitoring network = .complete ↔
      (level = true ∧ department = true ∧ jurisdiction = true) ∧
      (monitoring = true ∧ network = true) := by
  cases level <;> cases department <;> cases jurisdiction <;> cases monitoring <;>
    cases network <;> decide

example : monitoringReview true true true true true = .complete := rfl
example : monitoringReview true true true true false = .incomplete := rfl
example : monitoringReview true true false true true = .outsideScope := rfl
```

</details>

> 第二十一条　下列地质遗迹应当予以保护：
> （一）对追溯地质历史具有重大科学研究价值的典型层型剖面（含副层型剖面）、生物化石组合带地层剖面、岩性岩相建造剖面及其典型地质构造剖面和构造形迹；
> （二）对地球演化和生物进化具有重要科学文化价值的古生物化石及其产地和重要古人类、古生物活动遗迹；
> （三）具有重大科学研究和观赏价值的奇特地质景观；
> （四）具有特殊学科研究和观赏价值的岩石、矿物、宝玉石及其典型产地；
> （五）具有独特医疗、保健作用或者科学研究价值的温泉、矿泉、矿泥、地下水活动痕迹以及具有特殊地质意义的瀑布、湖泊、奇泉；
> （六）具有科学研究意义的典型地质灾害遗迹；
> （七）需要保护的其他地质遗迹。

[第 21 条 · 第三项奇特地质景观 · 查看 Lean 形式化](辽宁省地质环境保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项奇特地质景观。奇特地质景观同时具有重大科学研究价值和观赏价值时符合本项保护条件 -/
def landscapeProtection (unusualGeologicalLandscape majorResearchValue viewingValue : Bool) :
    Bool :=
  unusualGeologicalLandscape && majorResearchValue && viewingValue

theorem landscapeProtection_iff (landscape researchValue viewingValue : Bool) :
    landscapeProtection landscape researchValue viewingValue = true ↔
      landscape = true ∧ researchValue = true ∧ viewingValue = true := by
  simp [landscapeProtection, Bool.and_eq_true, and_assoc]

example : landscapeProtection true true true = true := rfl
example : landscapeProtection true true false = false := rfl
```

</details>

### [辽宁省城市供热条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第四十二条　建设单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚：
> （一）未按照确定的供热方案进行建设的，责令限期改正；逾期不改正的，处二十万元罚款；
> （二）未经验收或者验收不合格的供热工程投入使用的，责令改正，处供热工程合同价款的百分之二以上百分之四以下罚款；
> （三）新建建筑未按照规定安装符合国家相关标准的供热计量和室温调控装置的，责令限期改正；逾期不改正的，住宅建筑按照建筑面积处每平方米二十五元罚款，非住宅建筑处安装供热计量和室温调控装置所需价款两倍的罚款。

[第 42 条 · 第二项 · 查看 Lean 形式化](辽宁省城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。未经验收或者验收不合格的供热工程投入使用时，由供热行政主管部门责令改正并处合同价款百分之二至百分之四的罚款 -/
inductive HeatingAcceptance where
  | uninspected
  | failed
  | passed
  deriving DecidableEq

def heatingConstructionCorrectionRequired (status : HeatingAcceptance) (inUse : Bool) : Prop :=
  inUse = true ∧ (status = .uninspected ∨ status = .failed)

def heatingConstructionFine (status : HeatingAcceptance) (inUse : Bool)
    (contractPrice fine : Nat) : Prop :=
  heatingConstructionCorrectionRequired status inUse ∧
    2 * contractPrice ≤ 100 * fine ∧ 100 * fine ≤ 4 * contractPrice

theorem heatingConstructionFineIncludesEndpoints (unit : Nat) :
    heatingConstructionFine .uninspected true (100 * unit) (2 * unit) ∧
      heatingConstructionFine .uninspected true (100 * unit) (4 * unit) := by
  simp [heatingConstructionFine, heatingConstructionCorrectionRequired]
  omega

example : heatingConstructionFine .failed true 10000 400 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .failed true 10000 401 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .uninspected false 10000 200 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
example : ¬ heatingConstructionFine .passed true 10000 200 := by unfold heatingConstructionFine heatingConstructionCorrectionRequired; decide
```

</details>

> 第四十三条　供热单位或者热源单位违反本条例规定，由供热行政主管部门按照下列规定予以处罚，造成损失的，依法承担赔偿责任：
> （一）未按照供热专项规划确定的管网布局，擅自为建设单位接入供热管网的，没收其违法所得，并处十万元罚款；
> （二）未取得供热经营许可证擅自从事供热经营活动的，责令停止违法活动，没收违法所得，并处十万元罚款；
> （三）擅自转让供热经营许可证的，责令限期改正；逾期不改正的，处五万元罚款；情节严重的，吊销供热经营许可证；
> （四）未经批准擅自停业、歇业的，责令限期改正，处十万元罚款；严重影响社会公共利益和安全的，吊销供热经营许可证；
> （五）擅自推迟供热或者提前停止供热的，责令按照推迟供热或者提前停止供热日数向用户退还日标准热费两倍的热费，并处以等额罚款；
> （六）对具备热计量收费条件而未实行基本热价和计量热价相结合的两部制热价的，责令限期改正；逾期不改正的，处十万元罚款；
> （七）违反第二十一条第二款规定收取热费的，责令限期改正；逾期不改正的，处十万元罚款；
> （八）在供热期内擅自停止供热的，责令限期改正，处十万元罚款；
> （九）分散锅炉间歇式供热每天运行时间少于十六小时的，责令限期改正，处一万元罚款；
> （十）在供热期内供热设施发生故障，需要停热八小时以上但未及时通知用户的，处五千元罚款；未立即组织抢修恢复供热的，责令限期改正，处二万元罚款；逾期不改正的，处十万元罚款；
> （十一）未按照规定对用户予以退赔的，责令限期退赔；逾期不退赔的，处十万元罚款；
> （十二）供热单位弃管的，吊销供热经营许可证；
> （十三）连续两个供热期供热质量综合评价不合格的，责令限期改正；逾期不改正的，吊销供热经营许可证。

[第 43 条 · 第五项 · 查看 Lean 形式化](辽宁省城市供热条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。擅自推迟供热或者提前停止供热的，供热行政主管部门责令按受影响日数退还两倍日标准热费，并处等额罚款 -/
def heatingPeriodRefundAndFine (unauthorized : Bool) (days dailyRate : Nat) :
    Option (Nat × Nat) :=
  if unauthorized then
    let refund := days * (2 * dailyRate)
    some (refund, refund)
  else none

theorem unauthorizedHeatingPeriodRefundAndFine (days dailyRate : Nat) :
    heatingPeriodRefundAndFine true days dailyRate =
      some (days * (2 * dailyRate), days * (2 * dailyRate)) := rfl

example : heatingPeriodRefundAndFine true 3 20 = some (120, 120) := by decide
example : heatingPeriodRefundAndFine true 3 20 ≠ some (60, 60) := by decide
example : heatingPeriodRefundAndFine false 3 20 = none := by decide
```

</details>

### [辽宁省城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e)

索引公布日 2021-11-26，施行日 2022-02-01。

> 第十七条　市、县城市更新主管部门应当会同有关部门结合城镇老旧小区改造等工作，通过补建、购置、置换、租赁、改造等方式，利用居住社区内空地、荒地以及拆除违法建设腾空土地等配建设施，增加公共活动空间；利用公有房屋建筑、社区居民委员会办公用房和社区综合服务设施、闲置锅炉房等存量房屋资源，增设社区卫生服务设施、幼儿园、警务室、养老设施、文化设施等基本公共服务设施和便民商业服务设施，加强居住社区无障碍环境建设和改造，为居民生活提供便利。

[第 17 条 · 居住社区公共活动空间 · 查看 Lean 形式化](辽宁省城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住社区公共活动空间。市、县城市更新主管部门会同有关部门利用居住社区内土地配建设施，增加公共活动空间 -/
def publicSpaceWorkMet
    (coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace : Prop) : Prop :=
  coordinated ∧ usedCommunityLand ∧ builtSupportingFacilities ∧ increasedPublicSpace

theorem facilitiesAloneInsufficient
    (coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace : Prop)
    (h : ¬ increasedPublicSpace) :
    ¬ publicSpaceWorkMet coordinated usedCommunityLand builtSupportingFacilities increasedPublicSpace :=
  fun hMet => h hMet.2.2.2

example : publicSpaceWorkMet True True True True := by
  unfold publicSpaceWorkMet
  decide

example : ¬ publicSpaceWorkMet True True True False := by
  unfold publicSpaceWorkMet
  decide
```

</details>

> 第二十六条　违反本条例规定，有下列情形之一的，对政府部门工作人员依法给予处分。对企业、其他组织和个人，由相关行业主管部门依照相关法律、法规处以罚款，责令其进行整改；有违法所得的，予以没收；造成损失的，依法承担赔偿责任；情节严重的，依法吊销资质证书；构成犯罪的，依法追究刑事责任：
> （一）未执行城市更新专项规划，对应当采取保留或者改造更新的既有建筑进行拆除重建的；
> （二）破坏城市历史文化资源，造成历史文化信息受到严重破坏的；
> （三）损坏城市公园、绿廊绿道、生态隔离带等生态基础设施，严重影响城市生态保护功能的；
> （四）破坏既有建筑主体结构和消防设施，严重影响建筑物整体安全，造成严重后果的；
> （五）其他破坏城市安全、环境、文化的行为。

[第 26 条 · 第二项历史文化损害的政府工作人员处分 · 查看 Lean 形式化](辽宁省城市更新条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项历史文化损害的政府工作人员处分。破坏城市历史文化资源并造成历史文化信息严重破坏时，对政府部门工作人员依法给予处分 -/
def heritageDisciplineRequired
    (governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation : Prop) : Prop :=
  governmentStaff ∧ damagedHeritage ∧ seriouslyDamagedHistoricalInformation

theorem seriousHarmRequired
    (governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation : Prop)
    (h : ¬ seriouslyDamagedHistoricalInformation) :
    ¬ heritageDisciplineRequired governmentStaff damagedHeritage seriouslyDamagedHistoricalInformation :=
  fun hRequired => h hRequired.2.2

example : heritageDisciplineRequired True True True := by
  unfold heritageDisciplineRequired
  decide

example : ¬ heritageDisciplineRequired True True False := by
  unfold heritageDisciplineRequired
  decide
```

</details>

### [辽宁省城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f)

索引公布日 2026-01-25，施行日 2026-03-01。

> 第四条　省、市、县人民政府住房城乡建设主管部门或者政府确定的燃气主管部门（以下统称燃气管理部门）负责本行政区域内燃气管理工作。
> 发展改革、教育、科技、公安、自然资源、交通运输、水利、商务、应急管理、市场监管等有关部门和消防救援机构，按照各自职责，依法做好燃气相关工作。

[第 4 条 · 第一款中的属地主管部门职责 · 查看 Lean 形式化](辽宁省城镇燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中的属地主管部门职责。省市县住房城乡建设主管部门或者政府确定的燃气主管部门负责本行政区域燃气管理 -/
inductive GasAdministrativeLevel where
  | province | city | county | other
  deriving DecidableEq

inductive GasOfficeCategory where
  | housingAndUrbanDevelopment | governmentDesignatedGasAuthority | other
  deriving DecidableEq

def hasTerritorialGasManagementDuty
    (level : GasAdministrativeLevel) (office : GasOfficeCategory) (withinJurisdiction : Bool) : Bool :=
  withinJurisdiction &&
    (decide (level ≠ .other) && decide (office ≠ .other))

theorem gasAuthorityRequiresLocalJurisdiction (level : GasAdministrativeLevel)
    (office : GasOfficeCategory) :
    hasTerritorialGasManagementDuty level office false = false := rfl

example : hasTerritorialGasManagementDuty .county .governmentDesignatedGasAuthority true = true := by decide
example : hasTerritorialGasManagementDuty .other .housingAndUrbanDevelopment true = false := by decide
```

</details>

> 第二十九条　市、县人民政府应当依法规范瓶装燃气市场经营秩序，促进瓶装燃气市场规模化、专业化发展；组织燃气管理部门以及交通运输、公安等有关部门建立瓶装燃气配送服务相关制度，加强瓶装燃气送气服务人员、车辆的管理，送气车辆应当设有明显标识。

[第 29 条 · 市县政府的市场和配送制度职责 · 查看 Lean 形式化](辽宁省城镇燃气管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府的市场和配送制度职责。市县政府应依法规范瓶装燃气市场经营秩序，推动规模化专业化发展并组织有关部门建立配送服务制度 -/
inductive BottledGasGovernment where
  | province | city | county | other

inductive BottledGasAdministrativeDuty where
  | regulateMarket | fosterScaleAndProfessionalization | organizeDeliveryServiceRules
  deriving DecidableEq

def bottledGasAdministrativeDuties : BottledGasGovernment → List BottledGasAdministrativeDuty
  | .city | .county => [.regulateMarket, .fosterScaleAndProfessionalization, .organizeDeliveryServiceRules]
  | .province | .other => []

theorem countyBottledGasMarketAndDeliveryDuties :
    BottledGasAdministrativeDuty.regulateMarket ∈ bottledGasAdministrativeDuties .county ∧
    BottledGasAdministrativeDuty.organizeDeliveryServiceRules ∈ bottledGasAdministrativeDuties .county := by
  decide

example : BottledGasAdministrativeDuty.fosterScaleAndProfessionalization ∈
    bottledGasAdministrativeDuties .city := by decide
example : BottledGasAdministrativeDuty.organizeDeliveryServiceRules ∉
    bottledGasAdministrativeDuties .province := by decide
```

</details>

### [辽宁省城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1)

索引公布日 2017-09-28，施行日 2017-09-28。

> 第三十二条　确因抢险需要砍伐、迁移、修剪树木的，抢险单位可以先行处理，但应当在抢险后四十八小时内向城镇绿化行政主管部门通报，并补办有关手续。

[第 32 条 · 城镇绿化行政主管部门的事后通报及手续 · 查看 Lean 形式化](辽宁省城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿化行政主管部门的事后通报及手续。确因抢险需要先行处理树木时，事后须在四十八小时内向城镇绿化行政主管部门通报，并补办手续。 -/
def postResponseProcedure (hoursAfterResponse : Nat) (notifiedAuthority completedFormalities : Bool) : Prop :=
  hoursAfterResponse ≤ 48 ∧ notifiedAuthority = true ∧ completedFormalities = true

theorem postResponseNoticeWithin48Hours {hours : Nat} {notified completed : Bool}
    (procedure : postResponseProcedure hours notified completed) : hours ≤ 48 :=
  procedure.1

example : postResponseProcedure 48 true true := by
  unfold postResponseProcedure
  decide
example : ¬ postResponseProcedure 49 true true := by
  unfold postResponseProcedure
  decide
example : ¬ postResponseProcedure 48 true false := by
  unfold postResponseProcedure
  decide
```

</details>

### [辽宁省基层群众性自治组织工作清单管理规定](https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e)

索引公布日 2022-09-21，施行日 2022-10-01。

> 第二条　加强基层群众性自治组织工作清单管理，应当坚持党的全面领导，完善基层减负专项工作机制，建立上下贯通、精准施策、一抓到底的工作体系，落实县（含县级市、区，下同）人民政府及相关部门、乡镇人民政府和街道办事处减负工作的主体责任，将基层群众性自治组织工作清单管理纳入绩效考核内容。

[第 2 条 · 基层减负责任配置与绩效考核 · 查看 Lean 形式化](辽宁省基层群众性自治组织工作清单管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层减负责任配置与绩效考核。县人民政府及相关部门、乡镇人民政府和街道办事处承担主体责任，工作清单管理纳入绩效考核。 -/
def listManagementActions (countyGovernment countyDepartments townshipGovernment
    subdistrictOffice includesAssessment : Bool) : Bool :=
  countyGovernment && countyDepartments && townshipGovernment &&
    subdistrictOffice && includesAssessment

theorem listManagementNeedsAssessment (county departments township subdistrict assessment : Bool)
    (passed : listManagementActions county departments township subdistrict assessment = true) :
    assessment = true := by
  cases assessment <;> simp_all [listManagementActions]

example : listManagementActions true true true true true = true := rfl
example : listManagementActions true true true false true = false := rfl
example : listManagementActions true true true true false = false := rfl
```

</details>

### [辽宁省大伙房水库输水工程保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3)

国家库快照版本 4028abcc61277793016127fafed03be3。

> 第十六条　在大伙房水库输水工程保护范围内，沿线群众可以从事农业生产等活动，但不得影响输水工程安全。

[第 16 条 · 沿线群众的农业生产 · 查看 Lean 形式化](辽宁省大伙房水库输水工程保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线群众的农业生产。在保护范围内从事农业生产须符合不影响输水工程安全的限制 -/
def agricultureAuthorized (localResident inProtectedArea impactsSafety : Bool) : Bool :=
  localResident && inProtectedArea && !impactsSafety

theorem unsafeAgricultureNotAuthorized (resident protectedArea : Bool) :
    agricultureAuthorized resident protectedArea true = false := by
  cases resident <;> cases protectedArea <;> decide

example : agricultureAuthorized true true false = true := by decide
example : agricultureAuthorized true true true = false := by decide
```

</details>

> 第十八条　在大伙房水库输水工程管理范围以及输水隧洞、地下输水管道保护范围内埋设供水、供电、供气和光缆等地下管线以及新建、扩建、改建道路、桥梁等工程设施，应当经省水行政主管部门审查同意。
> 对前款规定的地下管线以及工程设施进行维修的，应当事先通知省水行政主管部门，并采取安全防护措施，确保输水工程安全。

[第 18 条 · 省水行政主管部门审查同意 · 查看 Lean 形式化](辽宁省大伙房水库输水工程保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省水行政主管部门审查同意。在管理范围或指定保护范围埋设地下管线或新扩改建设施须经省水行政主管部门审查同意 -/
inductive Work where
  | layUtility
  | build
  | expand
  | modify
  | repair

def approvalRequired (managementArea specifiedProtectionArea : Bool) : Work → Bool
  | .layUtility | .build | .expand | .modify => managementArea || specifiedProtectionArea
  | .repair => false

theorem eitherAreaTriggersApproval (management protection : Bool)
    (work : Work) (newWork : work ≠ .repair) :
    approvalRequired management protection work = (management || protection) := by
  cases work with
  | repair => exact False.elim (newWork rfl)
  | layUtility | build | expand | modify => rfl

example : approvalRequired false true .expand = true := by decide
example : approvalRequired true true .repair = false := by decide
example : approvalRequired false false .layUtility = false := by decide
```

</details>

### [辽宁省大伙房饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba)

索引公布日 2020-04-01，施行日 2020-04-01。

> 第十一条　准保护区所在地的市、县人民政府应当建立节水减污机制，推进循环经济和清洁生产，严格限制高污染、高耗水、高排放行业发展，限期淘汰严重污染水环境的生产技术、工艺、设备和产品。
> 对准保护区内的超过国家或者省规定的污染物排放标准和总量控制指标的企业，以及使用有毒、有害原料进行生产或者在生产中排放有毒、有害物质的企业，按照国家有关规定实施强制性清洁生产审核。审核结果应当报告所在地生态环境主管部门，作为核定企业水污染物排放总量控制指标的依据。
> 除污染防治项目外，在准保护区内重点水污染物排放总量超过区域总量控制指标的，生态环境主管部门暂停审批该区域新建项目的环境影响评价文件。

[第 11 条 · 重点水污染物区域排放超限时的环评暂停审批 · 查看 Lean 形式化](辽宁省大伙房饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点水污染物区域排放超限时的环评暂停审批。以准保护区、区域排放总量超限和项目性质限定暂停审批的情形 -/
def article11SuspendNewProjectEIA (inQuasiProtectionArea aboveRegionalCap newProject pollutionControlProject : Bool) : Bool :=
  inQuasiProtectionArea && aboveRegionalCap && newProject && !pollutionControlProject

theorem article11_pollution_control_exception (inArea aboveCap newProject : Bool) :
    article11SuspendNewProjectEIA inArea aboveCap newProject true = false := by
  simp [article11SuspendNewProjectEIA]

example : article11SuspendNewProjectEIA true true true false = true := by decide
example : article11SuspendNewProjectEIA true true true true = false := by decide
example : article11SuspendNewProjectEIA false true true false = false := by decide
example : article11SuspendNewProjectEIA true false true false = false := by decide
```

</details>

> 第十二条　二级保护区及准保护区所在地的市、县人民政府应当建立经济社会与生态文明相协调的发展模式，鼓励和引导群众转变生产生活方式，建立生态型产业体系，发展绿色、有机农业，制定绿色、有机农业区域发展规划，推广生物防治病虫害等先进的农业生产技术，实施农药、化肥减施工程，减少种植业水污染物排放。
> 二级保护区及准保护区所在地的市、县人民政府应当推广循环水养殖、不投饵料养殖等生态养殖技术，在准保护区建立生态养殖区，减少水产养殖业污染。

[第 12 条 · 市、县人民政府制定绿色有机农业区域发展规划的地域范围 · 查看 Lean 形式化](辽宁省大伙房饮用水水源保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县人民政府制定绿色有机农业区域发展规划的地域范围。范围涵盖二级保护区与准保护区所在地的市、县人民政府 -/
def article12RegionalPlanningDuty (cityGovernment countyGovernment secondTierLocation quasiProtectionLocation : Bool) : Bool :=
  (cityGovernment || countyGovernment) && (secondTierLocation || quasiProtectionLocation)

theorem article12_planning_jurisdiction (city county secondTier quasi : Bool)
    (h : article12RegionalPlanningDuty city county secondTier quasi = true) :
    (city = true ∨ county = true) ∧ (secondTier = true ∨ quasi = true) := by
  simpa [article12RegionalPlanningDuty, Bool.and_eq_true, Bool.or_eq_true] using h

example : article12RegionalPlanningDuty true false true false = true := by decide
example : article12RegionalPlanningDuty false true false true = true := by decide
example : article12RegionalPlanningDuty true false false false = false := by decide
```

</details>

### [辽宁省大数据发展条例](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95)

索引公布日 2022-05-31，施行日 2022-08-01。

> 第十八条　公共数据以共享为原则，不共享为例外。有条件共享和不予共享的，应当依据法律、法规或者符合国家有关规定。
> 通过共享获得的公共数据，应当用于履行公共管理职责或者提供公共服务，不得用于其他目的。

[第 18 条 · 公共数据共享方式与用途 · 查看 Lean 形式化](辽宁省大数据发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共数据共享方式与用途。有条件共享或不予共享须有法律、法规依据或符合国家有关规定，通过共享获得的公共数据仅用于履行公共管理职责或提供公共服务 -/
inductive SharingMode where
  | ordinary | conditional | withheld

inductive SharedUse where
  | publicAdministration | publicService | other

def sharingBasisSatisfied (mode : SharingMode) (law regulation nationalRule : Bool) : Bool :=
  match mode with
  | .ordinary => true
  | .conditional | .withheld => law || regulation || nationalRule

def sharedUseAllowed (purpose : SharedUse) : Bool :=
  match purpose with
  | .publicAdministration | .publicService => true
  | .other => false

theorem service_purpose_does_not_supply_restriction_basis :
    sharedUseAllowed .publicService = true ∧
    sharingBasisSatisfied .conditional false false false = false := ⟨rfl, rfl⟩

example : sharingBasisSatisfied .withheld false false true = true := rfl
example : sharedUseAllowed .other = false := rfl
```

</details>

> 第五十三条　本条例中下列用语的含义：
> （一）本条例所称数据，是指任何以电子或者其他方式对信息的记录，包括公共数据和非公共数据；
> （二）本条例所称大数据，是指以容量大、类型多、存取速度快、应用价值高为主要特征的数据集合，以及对数据进行收集、存储和关联分析，发现新知识、创造新价值、提升新能力的新一代信息技术和服务业态；
> （三）本条例所称公共数据，是指公共管理和服务机构在依法履行职责和提供公共服务过程中获取的数据资源，以及法律、法规规定纳入公共数据管理的其他数据资源。

[第 53 条 · 第三项的公共数据定义 · 查看 Lean 形式化](辽宁省大数据发展条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的公共数据定义。公共管理和服务机构在依法履行职责或提供公共服务过程中取得的数据资源，以及法律、法规规定纳入公共数据管理的其他数据资源属于公共数据 -/
def publicData (institution lawfulDuties publicService includedByLaw : Bool) : Bool :=
  (institution && (lawfulDuties || publicService)) || includedByLaw

theorem statutory_inclusion_is_independent (lawfulDuties publicService : Bool) :
    publicData false lawfulDuties publicService true = true := rfl

example : publicData true false true false = true := rfl
example : publicData false true true false = false := rfl
```

</details>

### [辽宁省大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65)

索引公布日 2022-04-21，施行日 2022-04-21。

> 第三十一条　市、县人民政府应当采取下列措施加强民用散煤污染治理：
> （一）推广使用洁净型煤、优质煤炭，限制销售、使用高灰分、高硫分散煤；
> （二）推广使用民用清洁燃烧炉具，淘汰低效直燃式高污染炉具；
> （三）推广使用太阳能、风能、电能、燃气、沼气、地热能等清洁能源；
> （四）加强农作物秸秆、沼气等生物质能综合利用，推进农村清洁能源的替代和开发利用；
> （五）推广使用新型外墙保温节能材料，推进既有建筑节能改造和老旧供热管网改造。

[第 31 条 · 市县政府的民用散煤治理，第（一）、（二）、（五）项 · 查看 Lean 形式化](辽宁省大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府的民用散煤治理，第（一）、（二）、（五）项。检查优质燃料推广与高灰分高硫分散煤的销售和使用限制、炉具更新、围护与供热设施改造。 -/
def selectedCoalMeasures
    (promoteCleanCoal restrictSales restrictUse promoteCleanStoves retirePollutingStoves
      promoteInsulation retrofitBuildings retrofitHeatingNetwork : Bool) : Prop :=
  promoteCleanCoal = true ∧ restrictSales = true ∧ restrictUse = true ∧
    promoteCleanStoves = true ∧ retirePollutingStoves = true ∧
    promoteInsulation = true ∧ retrofitBuildings = true ∧ retrofitHeatingNetwork = true

theorem selectedCoalMeasuresIncludeFurnaceAndNetwork
    {coal sales use promote retire insulation buildings network : Bool}
    (h : selectedCoalMeasures coal sales use promote retire insulation buildings network) :
    promote = true ∧ retire = true ∧ network = true :=
  ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2.2⟩

example : selectedCoalMeasures true true true true true true true true := by
  unfold selectedCoalMeasures
  decide
example : ¬ selectedCoalMeasures true true true true false true true true := by
  unfold selectedCoalMeasures
  decide
```

</details>

> 第四十九条　省人民政府应当根据实际情况，划定禁烧区域和时段，禁止露天焚烧秸秆、落叶等产生烟尘污染的物质，并向社会公布。
> 市、县人民政府可以根据实际情况，确定禁止或者限制燃放烟花爆竹的时段、区域和种类，减少烟花爆竹燃放产生的大气污染物。

[第 49 条 · 第一款，省政府露天焚烧禁令和公开义务 · 查看 Lean 形式化](辽宁省大气污染防治条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款，省政府露天焚烧禁令和公开义务。按实际情况划定禁烧区域和时段，对产生烟尘污染物质规定禁烧，并向社会公布。 -/
def provincialBurningBan (basedOnConditions area time ban publication : Bool) : Prop :=
  basedOnConditions = true ∧ area = true ∧ time = true ∧ ban = true ∧ publication = true

theorem unpublishedBurningBanFails {conditions area time ban : Bool} :
    ¬ provincialBurningBan conditions area time ban false :=
  fun h => Bool.noConfusion h.2.2.2.2

example : provincialBurningBan true true true true true := by
  unfold provincialBurningBan
  decide
example : ¬ provincialBurningBan true true true true false := by
  unfold provincialBurningBan
  decide
example : ¬ provincialBurningBan true true false true true := by
  unfold provincialBurningBan
  decide
```

</details>

### [辽宁省失业保险条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311)

索引公布日 2001-07-27。

> 第二十四条　职工个人或用人单位成建制跨市转移，失业保险关系随之转迁。
> 失业人员跨市转移的，迁出地失业保险经办机构将其享受的保险金转入迁入地，由迁入地的失业保险经办机构继续发放。

[第 24 条 · 跨市转移的保险金经办 · 查看 Lean 形式化](辽宁省失业保险条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨市转移的保险金经办。迁出地经办机构转入保险金，迁入地经办机构继续发放 -/
def crossCityTransferCompliance (crossCity receivingBenefits transferred continuedPayment : Bool) :
    Bool :=
  !(crossCity && receivingBenefits) || (transferred && continuedPayment)

theorem continuedPaymentRequired (transferred : Bool) :
    crossCityTransferCompliance true true transferred false = false := by
  cases transferred <;> rfl

example : crossCityTransferCompliance true true true true = true := rfl
example : crossCityTransferCompliance true true false true = false := rfl
```

</details>

> 第二十五条　失业人员在领取失业保险金期间和领取失业保险金期满仍未就业、符合城市居民最低生活保障条件的，由当地劳动和社会保障行政部门提出名单，经民政部门审核后，按规定享受城市居民最低生活保障待遇。

[第 25 条 · 城市居民最低生活保障经办 · 查看 Lean 形式化](辽宁省失业保险条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市居民最低生活保障经办。在领或期满仍未就业且符合低保条件时，由当地劳动保障部门提出名单并经民政审核 -/
def minimumAssistanceProcessingComplete
    (receiving exhausted stillUnemployed eligible listed reviewed : Bool) : Bool :=
  (receiving || (exhausted && stillUnemployed)) && eligible && listed && reviewed

theorem civilAffairsReviewRequired
    (receiving exhausted stillUnemployed eligible listed : Bool) :
    minimumAssistanceProcessingComplete receiving exhausted stillUnemployed eligible listed false =
      false := by
  simp [minimumAssistanceProcessingComplete]

example : minimumAssistanceProcessingComplete false true true true true true = true := rfl
example : minimumAssistanceProcessingComplete false true false true true true = false := rfl
```

</details>

### [辽宁省奖励和保护见义勇为人员条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f)

索引公布日 2025-11-28，施行日 2025-11-28。

> 第二十八条　因见义勇为造成他人财产损失，依法应当承担赔偿责任的，由见义勇为奖励和保护基金给予适当经济补助。

[第 28 条 · 第三人财产损失补助 · 查看 Lean 形式化](辽宁省奖励和保护见义勇为人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三人财产损失补助。因见义勇为造成他人财产损失且依法应当承担赔偿责任时，由奖励和保护基金给予适当经济补助 -/
def fundSubsidyTriggered (causedThirdPartyPropertyLoss legallyLiable : Bool) : Bool :=
  causedThirdPartyPropertyLoss && legallyLiable

theorem lossAloneDoesNotTriggerSubsidy :
    fundSubsidyTriggered true false = false := rfl

example : fundSubsidyTriggered true true = true := rfl
example : fundSubsidyTriggered false true = false := rfl
```

</details>

> 第三十二条　见义勇为基金主要用于：
> （一）奖励见义勇为人员的奖励抚慰金；
> （二）补助见义勇为死亡和伤残人员的抚慰费用；
> （三）其他为奖励和保护见义勇为人员需要支付的费用。

[第 32 条 · 基金列举的主要用途 · 查看 Lean 形式化](辽宁省奖励和保护见义勇为人员条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基金列举的主要用途。奖励抚慰金和补助死亡、伤残人员的抚慰费用列入主要用途；其他费用须为奖励和保护见义勇为人员所需 -/
inductive FundExpense where
  | monetaryAward
  | compensatorySupport
  | other (neededForRewardAndProtection : Bool)

def isListedMainUse : FundExpense → Bool
  | .monetaryAward => true
  | .compensatorySupport => true
  | .other needed => needed

theorem otherExpenseRequiresStatutoryPurpose (needed : Bool) :
    isListedMainUse (.other needed) = true ↔ needed = true := Iff.rfl

example : isListedMainUse .monetaryAward = true := rfl
example : isListedMainUse (.other false) = false := rfl
```

</details>

### [辽宁省娱乐饮食服务场所治安管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3)

索引公布日 2023-07-31，施行日 2023-07-31。

> 第五条　营业场所应当就下列内容向公安机关备案：
> （一）单位名称、住所、组织机构和章程；
> （二）经营范围和娱乐项目；
> （三）营业场地及器材设备情况；
> （四）卫生和消防安全措施情况。

[第 5 条 · 营业场所备案的主体和经营信息 · 查看 Lean 形式化](辽宁省娱乐饮食服务场所治安管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营业场所备案的主体和经营信息。仅刻画第一项、第二项所列的主体信息与经营信息。各项信息须同时具备。 -/
def businessFilingInformation
    (hasName hasAddress hasOrganization hasCharter hasScope hasActivities : Bool) : Bool :=
  hasName && hasAddress && hasOrganization && hasCharter && hasScope && hasActivities

theorem missingBusinessScope (hasName hasAddress hasOrganization hasCharter hasActivities : Bool) :
    businessFilingInformation hasName hasAddress hasOrganization hasCharter false hasActivities =
      false := by
  simp [businessFilingInformation]

example : businessFilingInformation true true true true true true = true := by decide
example : businessFilingInformation true false true true true true = false := by decide
```

</details>

### [辽宁省学前教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57)

索引公布日 2017-01-10，施行日 2017-09-01。

> 第十二条　设立幼儿园，应当具备下列基本条件：
> 1.  有符合规定的组织机构和章程；
> 2.  有符合规定的园长、教师、保育、卫生保健、保安等人员；
> 3.  有符合规定标准的保育教育场所以及设施、设备等；
> 4.  有必备的办学资金和稳定的经费来源；
> 5.  国家和省规定的其他办学条件。

[第 12 条 · 幼儿园设立的基本办学条件 · 查看 Lean 形式化](辽宁省学前教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 幼儿园设立的基本办学条件。机构及章程、合规人员、合规场所设施设备、资金及稳定经费来源、国家和省规定的其他条件须同时具备。 -/
def basicKindergartenConditions
    (organizationAndCharter staff premisesAndEquipment funds stableFunding otherConditions : Bool) : Bool :=
  organizationAndCharter && staff && premisesAndEquipment && funds && stableFunding && otherConditions

theorem missingStableFundingFails
    (organizationAndCharter staff premisesAndEquipment funds otherConditions : Bool) :
    basicKindergartenConditions organizationAndCharter staff premisesAndEquipment funds
      false otherConditions = false := by
  simp [basicKindergartenConditions]

example : basicKindergartenConditions true true true true true true = true := by decide
example : basicKindergartenConditions true true true true false true = false := by decide
```

</details>

> 第四十九条　对三周岁以下幼儿实施保育教育，参照本条例执行。

[第 49 条 · 三周岁以下幼儿参照执行的适用范围 · 查看 Lean 形式化](辽宁省学前教育条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三周岁以下幼儿参照执行的适用范围。对三周岁以下幼儿实施保育教育参照本条例执行，以整月年龄表示三周岁界限。 -/
def referenceRuleApplies (ageMonths : Nat) (providesCareEducation : Bool) : Bool :=
  decide (ageMonths < 36) && providesCareEducation

theorem thirdBirthdayOutsideReferenceRule (providesCareEducation : Bool) :
    referenceRuleApplies 36 providesCareEducation = false := by
  cases providesCareEducation <;> decide

example : referenceRuleApplies 35 true = true := by decide
example : referenceRuleApplies 35 false = false := by decide
example : referenceRuleApplies 36 true = false := by decide
```

</details>

### [辽宁省学校安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee)

索引公布日 2006-05-26。

> 第二十九条　学校主管部门应当会同公安、交通、文化、卫生、工商、城市管理行
> 政执法等部门，定期对下列学校安全事项进行检查：
> （一）安全管理工作责任制的落实情况；
> （二）安全教育的开展情况；
> （三）学校教学和生活设施、设备的安全情况；
> （四）学生食品卫生状况；
> （五）消防安全情况；
> （六）车辆安全使用情况；
> （七）学校周边环境的安全状况；
> （八）娱乐场所和互联网上网服务营业场所违法容留未成年人情况；
> （九）法律、法规规定需要检查的其他事项。

[第 29 条 · 定期检查第一项和第二项 · 查看 Lean 形式化](辽宁省学校安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期检查第一项和第二项。对责任制落实和安全教育开展情况，学校主管部门应当会同有关部门定期检查。 -/
def periodicSchoolReview (joint periodic reviewsResponsibility reviewsEducation : Bool) : Bool :=
  joint && periodic && reviewsResponsibility && reviewsEducation

theorem periodic_review_covers_both_topics (joint periodic : Bool) :
    periodicSchoolReview joint periodic true false = false ∧
    periodicSchoolReview joint periodic false true = false := by
  simp [periodicSchoolReview]

example : periodicSchoolReview true true true true = true := by decide
example : periodicSchoolReview false true true true = false := by decide
```

</details>

> 第三十一条　鼓励学校参加学校责任保险，所需经费纳入年度经费预算，由政府或民办学校举办者予以保障，并以学校为单位支付。
> 提倡学生父母或者其他监护人自愿为学生办理意外伤害保险。学校可以为办理保险提供方便条件，但不得从中收取任何费用。

[第 31 条 · 学校责任险经费与代办意外险 · 查看 Lean 形式化](辽宁省学校安全条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校责任险经费与代办意外险。责任险经费纳入年度预算，由政府或民办学校举办者保障，并由学校统一支付。学校提供代办便利不得收费。 -/
inductive LiabilityInsuranceFunder where
  | government | privateSchoolSponsor | other
  deriving DecidableEq

def insuranceFundingCompliant (annualBudget schoolPays : Bool)
    (funder : LiabilityInsuranceFunder) : Bool :=
  annualBudget && schoolPays && (funder != .other)

def insuranceHandlingCompliant (annualBudget schoolPays : Bool)
    (funder : LiabilityInsuranceFunder) (handlingFee : Nat) : Prop :=
  insuranceFundingCompliant annualBudget schoolPays funder = true ∧ handlingFee = 0

theorem compliant_funding_does_not_permit_handling_fee
    (annualBudget schoolPays : Bool) (funder : LiabilityInsuranceFunder) (fee : Nat) :
    ¬ insuranceHandlingCompliant annualBudget schoolPays funder (fee + 1) := by
  simp [insuranceHandlingCompliant]

example : insuranceHandlingCompliant true true .privateSchoolSponsor 0 := by unfold insuranceHandlingCompliant; decide
example : ¬ insuranceHandlingCompliant true true .government 1 := by unfold insuranceHandlingCompliant; decide
```

</details>

### [辽宁省安全生产条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938)

索引公布日 2025-05-29，施行日 2025-05-29。

> 第三十八条　省、市、县人民政府应当根据本行政区域内的安全生产状况和部门职责，坚持管安全生产必须管职业健康的原则，明确各部门监管范围，并建立安全生产工作协调机制，形成综合监管和行业监管合力；制定有关部门安全生产权力和责任清单，尽职照单免责、失职照单问责。

[第 38 条 · 省、市、县政府部门分工及协调 · 查看 Lean 形式化](辽宁省安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 省、市、县政府部门分工及协调。政府依据本地状况和部门职责，兼顾职业健康，明确部门监管范围、建立协调机制并制定权责清单。 -/
def governmentOversightArranged (localConditionsConsidered departmentFunctionsConsidered
    occupationalHealthIncluded departmentScopeClear coordinationEstablished
    responsibilityListMade : Prop) : Prop :=
  localConditionsConsidered ∧ departmentFunctionsConsidered ∧ occupationalHealthIncluded ∧
    departmentScopeClear ∧ coordinationEstablished ∧ responsibilityListMade

theorem coordinationAndResponsibilityListRequired {a b c d e f : Prop}
    (h : governmentOversightArranged a b c d e f) : e ∧ f := h.2.2.2.2

example : governmentOversightArranged True True True True True True := by
  unfold governmentOversightArranged
  decide

example : ¬ governmentOversightArranged True True True True True False := by
  unfold governmentOversightArranged
  decide
```

</details>

> 第四十五条　县以上应急管理部门应当组建安全生产专家组，下级应急管理部门可以聘用上级应急管理部门安全生产专家组成员，为安全生产监督管理工作提供咨询、技术、管理等服务。

[第 45 条 · 县以上应急管理部门专家组与下级聘请 · 查看 Lean 形式化](辽宁省安全生产条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县以上应急管理部门专家组与下级聘请。县以上应急管理部门应组建专家组，下级应急管理部门可以聘用上级部门专家组成员提供监督管理服务。 -/
def expertGroupRequired (emergencyDepartment countyLevelOrAbove : Prop) : Prop :=
  emergencyDepartment ∧ countyLevelOrAbove

def upperExpertHiringAuthorized
    (lowerDepartment upperGroupMember oversightService : Prop) : Prop :=
  lowerDepartment ∧ upperGroupMember ∧ oversightService

theorem expertHiringRequiresUpperGroupMembership {lower member service : Prop}
    (h : upperExpertHiringAuthorized lower member service) : member := h.2.1

example : expertGroupRequired True True := by
  unfold expertGroupRequired
  decide

example : upperExpertHiringAuthorized True True True := by
  unfold upperExpertHiringAuthorized
  decide

example : ¬ upperExpertHiringAuthorized True False True := by
  unfold upperExpertHiringAuthorized
  decide
```

</details>

### [辽宁省宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be)

索引公布日 2023-11-17，施行日 2024-01-01。

> 第二十一条　宗教活动场所应当加强内部管理，依照有关法律、法规、规章的规定，建立健全人员、财务、资产、会计、档案、治安、消防、文物保护、食品安全、卫生防疫等管理制度，接受当地人民政府有关部门的指导、监督、检查。

[第 21 条 · 当地有关部门的一般行政管理 · 查看 Lean 形式化](辽宁省宗教事务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 当地有关部门的一般行政管理。区分当地政府有关部门的指导、监督、检查，并仅建模场所对这些活动的接受义务 -/
def acceptsLocalOversight (guidance supervision inspection : Bool) : Bool :=
  guidance && supervision && inspection

theorem article21_inspectionRequired :
    acceptsLocalOversight true true false = false := by
  decide

example : acceptsLocalOversight true true true = true := by decide
example : acceptsLocalOversight false true true = false := by decide
```

</details>

> 第三十六条　违反本条例规定的行为，由宗教事务部门及有关部门依照有关法律、法规予以处罚。

[第 36 条 · 行政处罚的依据和部门 · 查看 Lean 形式化](辽宁省宗教事务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚的依据和部门。以违反条例、具有相关法律法规依据和经确认属法定部门职权作为处罚路径的共同条件 -/
def scopeForAdministrativePenalty (violation legalBasis competentDepartment : Bool) : Bool :=
  violation && legalBasis && competentDepartment

theorem article36_requiresLegalBasis (competentDepartment : Bool) :
    scopeForAdministrativePenalty true false competentDepartment = false := by
  rfl

example : scopeForAdministrativePenalty true true true = true := by decide
example : scopeForAdministrativePenalty true true false = false := by decide
example : scopeForAdministrativePenalty false true true = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国体育法》若干规定](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512)

索引公布日 2023-11-17，施行日 2023-11-17。

> 第三条　省、市、县（含县级市、区，下同）人民政府体育行政部门或者本级人民政府授权的机构（以下简称体育行政部门）主管本行政区域内的体育工作。其他有关部门和组织在各自的职权范围内管理体育工作。

[第 3 条 · 体育工作的主管机关与属地 · 查看 Lean 形式化](辽宁省实施《中华人民共和国体育法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 体育工作的主管机关与属地。体育行政部门或本级政府授权机构主管其本行政区域内体育工作。 -/
inductive SportsOffice where
  | sportsAdministration
  | otherBody (authorizedBySameLevelGovernment : Bool)

def leadsSportsWork (office : SportsOffice) (inOwnRegion : Bool) : Bool :=
  inOwnRegion && match office with
    | .sportsAdministration => true
    | .otherBody authorized => authorized

theorem authorizedBodyLeadsLocally :
    leadsSportsWork (.otherBody true) true = true := rfl

example : leadsSportsWork .sportsAdministration true = true := rfl
example : leadsSportsWork (.otherBody true) false = false := rfl
example : leadsSportsWork (.otherBody false) true = false := rfl
```

</details>

> 第十条　发挥各级体育总会联系、团结各单项体育协会、运动员和体育工作者的作用。各单项体育协会管理该项运动的普及与提高工作，管理该项体育竞赛、训练；受各级体育行政部门委托，组队参加国内外体育比赛。

[第 10 条 · 单项体育协会管理与受委托组队 · 查看 Lean 形式化](辽宁省实施《中华人民共和国体育法》若干规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单项体育协会管理与受委托组队。单项体育协会负责该项运动普及提高、竞赛和训练管理，受体育行政部门委托组队参加国内外体育比赛。 -/
inductive AssociationTask where
  | promoteAndImprove | manageCompetition | manageTraining
  | organizeDomesticTeam | organizeInternationalTeam

def assignedAssociationTask (task : AssociationTask)
    (ownSport sportsAdministrationEntrustment : Bool) : Bool :=
  match task with
  | .promoteAndImprove | .manageCompetition | .manageTraining => ownSport
  | .organizeDomesticTeam | .organizeInternationalTeam => sportsAdministrationEntrustment

theorem noTeamMandateWithoutEntrustment (ownSport : Bool) :
    assignedAssociationTask .organizeDomesticTeam ownSport false = false ∧
    assignedAssociationTask .organizeInternationalTeam ownSport false = false :=
  ⟨rfl, rfl⟩

example : assignedAssociationTask .organizeInternationalTeam true true = true := rfl
example : assignedAssociationTask .manageCompetition false true = false := rfl
```

</details>

### [辽宁省实施《中华人民共和国促进科技成果转化法》规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f)

索引公布日 2016-12-07。

> 第十九条　由财政资金形成的，不涉及国防、国家安全、国家利益、重大社会公共利益的科技成果的使用权、处置权和收益权，全部下放给符合条件的项目承担单位。由财政资金设立的科研院所、高等院校，其持有的科技成果，可以自主决定转让、许可或者作价投资，转化科技成果获得的收入全部留归本单位，纳入本单位预算，不再上缴国库，在对完成、转化职务科技成果做出重要贡献人员给予奖励和报酬后，用于本单位的科研以及成果转化工作，并对技术转移机构的运行和发展给予保障。
> 允许高等院校、科研机构与发明人团队组成的公司之间，通过约定以股份或者出资比例方式进行知识产权奖励，对既有职务科技成果进行分割确权，以共同申请知识产权的方式分割新的职务科技成果权属。

[第 19 条 · 财政设立科研院所、高校的持有成果及转化收入 · 查看 Lean 形式化](辽宁省实施《中华人民共和国促进科技成果转化法》规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 财政设立科研院所、高校的持有成果及转化收入。由财政资金设立且持有成果的科研院所或高校，转化收入留单位并纳入预算 -/
inductive ResearchInstitution where
  | institute | university | other
  deriving DecidableEq

def revenueRetainedInBudget
    (institution : ResearchInstitution) (fiscallyEstablished holdsResult gainedRevenue : Bool) : Bool :=
  (decide (institution = .institute) || decide (institution = .university)) &&
    fiscallyEstablished && holdsResult && gainedRevenue

theorem retainedRevenueNeedsHeldResult (institution : ResearchInstitution) (gained : Bool) :
    revenueRetainedInBudget institution true false gained = false := by
  cases institution <;> cases gained <;> decide

example : revenueRetainedInBudget .university true true true = true := by decide
example : revenueRetainedInBudget .institute false true true = false := by decide
```

</details>

> 第二十四条　在科技成果转化过程中，通过技术交易市场挂牌交易、拍卖等方式确定价格的，或者通过协议定价并在本单位及技术交易市场公示拟交易价格的，单位领导在履行勤勉尽责义务、没有牟取非法利益的前提下，免除其在科技成果定价中因科技成果在本省转化后续价值变化产生的决策责任。

[第 24 条 · 定价决策责任的免除 · 查看 Lean 形式化](辽宁省实施《中华人民共和国促进科技成果转化法》规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定价决策责任的免除。本省转化后续价值变化产生的定价决策责任，在符合定价路径且领导勤勉尽责、未牟取非法利益时免除 -/
def pricingLiabilityExempt
    (laterLocalValueChange diligent tookIllegalBenefit marketPricing negotiated
      unitNotice marketNotice : Bool) : Bool :=
  laterLocalValueChange && diligent && !tookIllegalBenefit &&
    (marketPricing || (negotiated && unitNotice && marketNotice))

theorem negotiatedPriceRequiresBothNotices (u m : Bool) :
    pricingLiabilityExempt true true false false true u m = (u && m) := rfl

example : pricingLiabilityExempt true true false false true true true = true := by decide
example : pricingLiabilityExempt true true false false true true false = false := by decide
example : pricingLiabilityExempt true true true true false false false = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f)

索引公布日 2026-07-29，施行日 2026-07-29。

> 第二十九条　地方各级人民代表大会闭会期间代表的活动经费，每年由县级以上的地方各级人民代表大会常务委员会的办事机构或者乡、民族乡、镇的人民代表大会主席团根据代表活动的实际需要制定计划，由本级人民政府列入年度财政预算，由财政部门专项拨付。
> 地方各级人民代表大会代表活动经费专款专用，由本级人民代表大会常务委员会的工作机构或者乡、民族乡、镇的人民代表大会主席团管理。

[第 29 条 · 闭会期间代表活动经费的预算和拨付 · 查看 Lean 形式化](辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间代表活动经费的预算和拨付。闭会期间代表活动经费列入本级政府年度预算且由财政部门专项拨付 -/
def sessionRecessFundingSatisfied
    (fundsForDeputyActivitiesDuringRecess inSameLevelAnnualBudget specialFinanceAllocation : Bool) :
    Bool :=
  fundsForDeputyActivitiesDuringRecess && inSameLevelAnnualBudget && specialFinanceAllocation

theorem budget_alone_does_not_satisfy_funding :
    sessionRecessFundingSatisfied true true false = false := by decide

example : sessionRecessFundingSatisfied true true true = true := by decide
example : sessionRecessFundingSatisfied true false true = false := by decide
```

</details>

> 第三十三条　代表被依法暂时停止执行代表职务，或者在代表任期内恢复其执行代表职务，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表本人、代表原选举单位或者原选区。

[第 33 条 · 代表职务暂时停止或恢复的通知 · 查看 Lean 形式化](辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 代表职务暂时停止或恢复的通知。依法暂时停止执行代表职务或在任期内恢复执行时，通知代表本人以及原选举单位或原选区 -/
def representativeNoticeRequired
    (lawfullySuspended restored duringTerm : Bool) : Bool :=
  lawfullySuspended || (restored && duringTerm)

theorem late_restoration_requires_separate_suspension (lawfullySuspended : Bool) :
    representativeNoticeRequired lawfullySuspended true false = lawfullySuspended := by
  cases lawfullySuspended <;> decide

example : representativeNoticeRequired false true true = true := by decide
example : representativeNoticeRequired false true false = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600)

国家库快照版本 4028abcc61277793016128673f792600。

> 第二十三条　县以上农业技术推广行政主管部门和农业技术推广机构，应当有计划地组织农业技术推广的科技人员，每年应当保证至少有15天的脱产时间，按专业进行技术培训，更新知识，提高业务水平。

[第 23 条 · 推广人员年度专业培训 · 查看 Lean 形式化](辽宁省实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 推广人员年度专业培训。县以上推广主管部门和推广机构须组织计划培训并保证年度脱产时间不少于十五天 -/
def annualTrainingCompliant (planned bySpecialty : Bool) (releaseDays : Nat) : Prop :=
  planned = true ∧ bySpecialty = true ∧ 15 ≤ releaseDays

theorem training_requires_fifteen_days (planned bySpecialty : Bool) (releaseDays : Nat)
    (h : annualTrainingCompliant planned bySpecialty releaseDays) : 15 ≤ releaseDays :=
  h.2.2

example : annualTrainingCompliant true true 15 := by
  unfold annualTrainingCompliant
  decide

example : ¬ annualTrainingCompliant true true 14 := by
  unfold annualTrainingCompliant
  decide
```

</details>

> 第三十条　完成县以上农业技术推广计划项目，在验收鉴定后，经主管部门批准可按项目结余经费的20％---30％的比例提取奖酬金，用于奖励直接承担项目的科技人员。
> 在乡、村从事关于农业技术推广的技术开发、技术转让、技术咨询、技术服务的科技人员，对其奖酬金的提取比例实行优惠。

[第 30 条 · 县以上计划项目一般奖酬金提取 · 查看 Lean 形式化](辽宁省实施《中华人民共和国农业技术推广法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县以上计划项目一般奖酬金提取。县以上计划项目完成、验收鉴定并获主管部门批准后，可按结余的百分之二十至三十提取奖酬金，奖励直接承担项目的科技人员 -/
def ordinaryRewardAllowed (countyOrAbove completed reviewed approved directContributor : Bool)
    (percentage : Nat) : Prop :=
  countyOrAbove = true ∧ completed = true ∧ reviewed = true ∧ approved = true ∧
    directContributor = true ∧ 20 ≤ percentage ∧ percentage ≤ 30

theorem ordinary_reward_rate_at_most_thirty (level completed reviewed approved direct : Bool)
    (percentage : Nat) (h : ordinaryRewardAllowed level completed reviewed approved direct percentage) :
    percentage ≤ 30 :=
  h.2.2.2.2.2.2

example : ordinaryRewardAllowed true true true true true 30 := by
  unfold ordinaryRewardAllowed
  decide

example : ¬ ordinaryRewardAllowed true true true true true 31 := by
  unfold ordinaryRewardAllowed
  decide

example : ¬ ordinaryRewardAllowed true true true false true 25 := by
  unfold ordinaryRewardAllowed
  decide
```

</details>

### [辽宁省实施《中华人民共和国农村土地承包法》办法](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3)

索引公布日 2020-11-25，施行日 2021-01-01。

> 第五条　本办法第四条所列土地用于承包给新增人口或者个别调整承包的承包方案，应当经本集体经济组织成员的村民会议2/3以上成员或者2/3以上村民代表同意。

[第 5 条 · 第四条所列土地用于新增人口承包或个别调整的方案 · 查看 Lean 形式化](辽宁省实施《中华人民共和国农村土地承包法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四条所列土地用于新增人口承包或个别调整的方案。村民会议成员或村民代表中任一群体达到三分之二同意即可满足表决条件 -/
def meetsApprovalThreshold (agree total : Nat) : Prop :=
  0 < total ∧ agree ≤ total ∧ 2 * total ≤ 3 * agree

def planVoteApproved (memberYes memberTotal representativeYes representativeTotal : Nat) : Prop :=
  meetsApprovalThreshold memberYes memberTotal ∨
    meetsApprovalThreshold representativeYes representativeTotal

theorem exactTwoThirdsSuffice (memberYes memberTotal representativeYes representativeTotal : Nat)
    (h : (0 < memberTotal ∧ memberYes ≤ memberTotal ∧ 3 * memberYes = 2 * memberTotal) ∨
         (0 < representativeTotal ∧ representativeYes ≤ representativeTotal ∧
           3 * representativeYes = 2 * representativeTotal)) :
    planVoteApproved memberYes memberTotal representativeYes representativeTotal := by
  rcases h with ⟨positive, bounded, exactVotes⟩ | ⟨positive, bounded, exactVotes⟩
  · exact Or.inl ⟨positive, bounded, Nat.le_of_eq exactVotes.symm⟩
  · exact Or.inr ⟨positive, bounded, Nat.le_of_eq exactVotes.symm⟩

example : planVoteApproved 2 3 1 3 := by
  unfold planVoteApproved meetsApprovalThreshold
  decide

example : ¬ planVoteApproved 1 3 2 4 := by
  unfold planVoteApproved meetsApprovalThreshold
  decide
```

</details>

> 第十五条　承包方或者第三方可以委托土地流转中介服务机构办理土地承包经营权流转事项。
> 承包方或者第三方要求发包方在农村土地承包经营权流转过程中提供协助的，发包方应当提供协助。

[第 15 条 · 发包方在土地承包经营权流转中的协助 · 查看 Lean 形式化](辽宁省实施《中华人民共和国农村土地承包法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发包方在土地承包经营权流转中的协助。流转过程中承包方或第三方请求协助时，发包方应提供协助 -/
def assistanceRequired (transferUnderway contractorRequest thirdPartyRequest : Bool) : Bool :=
  transferUnderway && (contractorRequest || thirdPartyRequest)

theorem eitherRequestTriggersAssistance (contractorRequest thirdPartyRequest : Bool) :
    assistanceRequired true contractorRequest thirdPartyRequest = true ↔
      contractorRequest = true ∨ thirdPartyRequest = true := by
  cases contractorRequest <;> cases thirdPartyRequest <;> decide

example : assistanceRequired true false true = true := by decide
example : assistanceRequired false true true = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c)

索引公布日 2019-05-30，施行日 2019-05-30。

> 第八条　居民会议由十八周岁以上的居民组成。
> 居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
> 居民会议必须有全体十八周岁以上的居民、户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。

[第 8 条 · 户代表方式的居民会议出席与表决 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户代表方式的居民会议出席与表决。以依法确定的全体户代表人数为出席基数，以实际出席人数为表决基数；分别要求过半数。 -/
def validHouseholdDecision (representatives present votes : Nat) : Prop :=
  votes ≤ present ∧ present ≤ representatives ∧ representatives < 2 * present ∧
    present < 2 * votes

theorem approval_requires_attendee_majority {representatives present votes : Nat}
    (h : validHouseholdDecision representatives present votes) :
    present < 2 * votes := h.2.2.2

example : validHouseholdDecision 10 6 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 5 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 3 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 7 := by unfold validHouseholdDecision; decide
```

</details>

> 第九条　居民会议由居民委员会召集和主持，每年至少举行一次。有五分之一以上的十八周岁以上的居民，五分之一以上的户或者三分之一以上的居民小组提议，应当随时召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。

[第 9 条 · 居民小组提议召集居民会议 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民小组提议召集居民会议。以全体居民小组为基数，提议组数达到三分之一即触发该途径；成年居民或户提议属于其他途径。 -/
def groupProposalRequiresMeeting (groups proposing : Nat) : Prop :=
  0 < groups ∧ proposing ≤ groups ∧ groups ≤ 3 * proposing

theorem one_third_of_groups_suffices {groups proposing : Nat}
    (hPositive : 0 < groups) (hCount : proposing ≤ groups)
    (hExact : groups = 3 * proposing) :
    groupProposalRequiresMeeting groups proposing :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : groupProposalRequiresMeeting 12 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 13 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 0 0 := by unfold groupProposalRequiresMeeting; decide
```

</details>

> 第十八条　享受生活补贴的居民委员会成员，连续工作满二十年以上，离开居民委员会工作岗位后无收入的，应当发给一定的生活补助费。其生活补助费的具体办法和经费来源，由不设区的市、市辖区人民政府规定。

[第 18 条 · 离岗居民委员会成员生活补助 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 离岗居民委员会成员生活补助。享受生活补贴、连续工作满二十年且离岗后无收入的成员应当获得一定生活补助，金额与经费另依有关政府规定。 -/
def departureAllowance (receivesSubsidy noIncomeAfterLeaving : Bool) (years : Nat) : Prop :=
  receivesSubsidy = true ∧ noIncomeAfterLeaving = true ∧ 20 ≤ years

theorem twenty_years_suffice : departureAllowance true true 20 :=
  ⟨rfl, rfl, Nat.le_refl 20⟩

example : departureAllowance true true 23 := by unfold departureAllowance; decide
example : ¬ departureAllowance true true 19 := by unfold departureAllowance; decide
example : ¬ departureAllowance true false 20 := by unfold departureAllowance; decide
```

</details>

> 第二十一条　机关、团体、部队、企事业单位的职工及家属、军人及随军家属参加居住地区的居民委员会，对上述单位的职工及家属、军人及随军家属户数占本居民区住户百分之七十以上的，应成立家属委员会，在所在地人民政府或者它的派出机关和本单位的指导、帮助和支持下，承担居民委员会的工作。
> 家属委员会的工作经费和家属委员会成员的生活补贴费、办公用房，由所属单位解决。

[第 21 条 · 符合条件住户达到七成时成立家属委员会 · 查看 Lean 形式化](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 符合条件住户达到七成时成立家属委员会。以居民区住户总数为分母，法条列举人员的户数为分子；达到百分之七十触发成立义务。 -/
def familyCommitteeRequired (households covered : Nat) : Prop :=
  0 < households ∧ covered ≤ households ∧ 7 * households ≤ 10 * covered

theorem exactly_seventy_percent_suffices {households covered : Nat}
    (hPositive : 0 < households) (hCount : covered ≤ households)
    (hExact : 7 * households = 10 * covered) :
    familyCommitteeRequired households covered :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : familyCommitteeRequired 100 70 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 69 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 101 := by unfold familyCommitteeRequired; decide
```

</details>

### [辽宁省实施《中华人民共和国教师法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7)

国家库快照版本 4028abcc612777930161285ec4cc1df7。

> 第五条　高等学校、中等职业学校以及成建制的成人学校按照有关法规的规定，自主进行教师管理；中小学校经县以上教育行政部门批准，可对教师的聘任、考核、奖惩、培训等进行自主管理。

[第 5 条 · 中小学教师自主管理 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学教师自主管理。以县级以上教育行政部门批准为条件。 -/
def schoolAutonomy (primaryOrSecondary countyOrHigher approved : Bool) : Bool :=
  primaryOrSecondary && countyOrHigher && approved

theorem schoolAutonomyRequirements (s c a : Bool) :
    schoolAutonomy s c a = true ↔ s = true ∧ c = true ∧ a = true := by
  cases s <;> cases c <;> cases a <;> decide

example : schoolAutonomy true true true = true := by decide
example : schoolAutonomy true false true = false := by decide
```

</details>

> 第七条　在学期间免交学费、享受专业奖学金的师范院校和非师范学校中师范专业的毕业生以及由国家补助、集体支付工资的教师转为国家支付工资的教师，应在教育教学单位至少服务5年。
> 由国家补助、集体支付工资的教师转为国家支付工资的教师在教育教学单位的服务期自转正之日起算。

[第 7 条 · 指定师范毕业生和转为国家支付工资教师的服务年限 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定师范毕业生和转为国家支付工资教师的服务年限。师范毕业生须同时具备免交学费和享受专业奖学金，转为国家支付工资的相应教师自转正起算。 -/
def teacherService (normalGraduate tuitionWaived scholarship converted : Bool)
    (educationYears yearsSinceRegularization : Nat) : Prop :=
  ((normalGraduate = true ∧ tuitionWaived = true ∧ scholarship = true) →
    5 ≤ educationYears) ∧ (converted = true → 5 ≤ yearsSinceRegularization)

theorem teacherServiceRequirements (n w s c : Bool) (y r : Nat)
    (h : teacherService n w s c y r) :
    (n = true ∧ w = true ∧ s = true → 5 ≤ y) ∧ (c = true → 5 ≤ r) := by
  exact h

example : teacherService true true true false 5 0 := by unfold teacherService; decide
example : ¬ teacherService false false false true 8 4 := by unfold teacherService; decide
example : teacherService true true false false 2 0 := by unfold teacherService; decide
```

</details>

> 第九条　高等学校及中等职业学校由校长按有关规定在上级有关部门核定的编制、职务限额、结构比例、职务工资总额内，自主聘用符合任职条件的人员担任相应的教师职务。中小学教师由学校或县以上教育行政部门聘任。

[第 9 条 · 高校和中等职业学校校长自主聘用教师 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校和中等职业学校校长自主聘用教师。有关规定及核定限额作为外部输入，核验编制、职务限额、结构比例、职务工资总额和任职条件。 -/
def principalAppointment (higherOrVocational byPrincipal otherRules qualified
    establishment postLimit structureRatio wageTotal : Bool) : Bool :=
  higherOrVocational && byPrincipal && otherRules && qualified &&
    establishment && postLimit && structureRatio && wageTotal

theorem appointmentRespectsAllLimits (s p r q e l a w : Bool)
    (h : principalAppointment s p r q e l a w = true) :
    e = true ∧ l = true ∧ a = true ∧ w = true ∧ q = true := by
  simp only [principalAppointment, Bool.and_eq_true] at h
  exact ⟨h.1.1.1.2, h.1.1.2, h.1.2, h.2, h.1.1.1.1.2⟩

example : principalAppointment true true true true true true true true = true := by decide
example : principalAppointment true true true true true true false true = false := by decide
```

</details>

> 第二十一条　各级人民政府的教育经费支出，应在财政预算中单独列项。各级人民政府教育财政拨款的增长，应当高于财政经常性收入的增长，并保证教师工资逐步增长，按月足额发放。拖欠教师工资的地区，应实行县统筹的办法。

[第 21 条 · 本级人民政府教育预算与工资发放 · 查看 Lean 形式化](辽宁省实施《中华人民共和国教师法》若干规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本级人民政府教育预算与工资发放。预算单列、拨款增长率严格高于财政经常性收入增长率，工资逐步增长且按月足额发放，有拖欠地区须实行县统筹。 -/
def educationBudget (separate wageGrowing paidMonthlyInFull arrears countyPooling : Bool)
    (fundingGrowth recurringRevenueGrowth : Int) : Bool :=
  separate && decide (recurringRevenueGrowth < fundingGrowth) && wageGrowing &&
    paidMonthlyInFull && (!arrears || countyPooling)

theorem educationBudgetGrowthAndPooling (s g p a c : Bool) (f r : Int)
    (h : educationBudget s g p a c f r = true) :
    r < f ∧ (a = true → c = true) := by
  simp only [educationBudget, Bool.and_eq_true] at h
  exact ⟨of_decide_eq_true h.1.1.1.2, fun ha => by simpa [ha] using h.2⟩

example : educationBudget true true true true true 3 2 = true := by decide
example : educationBudget true true true false false 2 2 = false := by decide
example : educationBudget true true true true false 3 2 = false := by decide
```

</details>

### [辽宁省实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60)

索引公布日 2011-11-24。

> 第十二条　省、市、县人民政府应当将残疾人教育纳入全民教育事业发展总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。
> 对进城务工人员随迁的残疾儿童、少年，应当按照就近入学原则，安排在当地特殊教育学校或者公办普通学校随班就读，并享有其他接受义务教育学生和城市残疾学生同等的权利和待遇。
> 逐步实施残疾学生高中阶段免费教育。
> 普通高校全日制本专科在读的残疾学生和残疾人家庭子女，优先享受国家助学金。

[第 12 条 · 普通高校国家助学金优先 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通高校国家助学金优先。普通高校全日制本专科在读且本人残疾或为残疾人家庭子女的学生适用优先规则 -/
def grantPriority (fullTimeOrdinaryCollege disabledStudent childOfDisabledFamily : Bool) : Bool :=
  fullTimeOrdinaryCollege && (disabledStudent || childOfDisabledFamily)

theorem article12_grantPriority (fullTimeOrdinaryCollege disabledStudent : Bool) :
    grantPriority fullTimeOrdinaryCollege disabledStudent true = fullTimeOrdinaryCollege := by
  cases fullTimeOrdinaryCollege <;> cases disabledStudent <;> rfl

example : grantPriority true false true = true := by decide
example : grantPriority false true true = false := by decide
```

</details>

> 第十三条　省、市、县人民政府应当完善特殊教育体系，逐步实现每县至少有一所
> 特殊教育学校。根据残疾人的数量、分布状况和残疾人类别等，在普通学校设置特殊教育班。鼓励和支持社会力量举办各类残疾人教育机构、捐资助学。
> 特殊教育学校（班）学生生均公用经费标准应当高于普通学校学生生均公用经费标准。

[第 13 条 · 生均公用经费标准 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生均公用经费标准。特殊教育学校或班级学生的标准须严格高于普通学校学生的标准 -/
def fundingStandardCompliant (special ordinary : Nat) : Prop :=
  ordinary < special

theorem article13_equalStandardsInsufficient (amount : Nat) :
    ¬ fundingStandardCompliant amount amount := Nat.lt_irrefl amount

example : fundingStandardCompliant 101 100 := by unfold fundingStandardCompliant; decide
example : ¬ fundingStandardCompliant 100 100 := by unfold fundingStandardCompliant; decide
```

</details>

> 第十七条　国家机关、社会团体、企业事业单位和民办非企业单位应当按不低于本单位上年度在职职工总数百分之一点七的比例安置残疾人就业，并为残疾人提供适当的工种、岗位。未达到规定比例的，应当按其差额人数和该地区上一年度职工平均工资缴纳残疾人就业保障金。
> 残疾人就业保障金由县以上财政部门代扣、税务部门代征。其使用和管理按照国家和省有关规定执行。

[第 17 条 · 按比例安置和保障金触发条件 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按比例安置和保障金触发条件。以适用单位上年度在职人数为基数，低于千分之十七触发保障金义务 -/
def securityFundDue (coveredEmployer : Bool) (priorEmployees employedDisabled : Nat) : Prop :=
  coveredEmployer = true ∧ 1000 * employedDisabled < 17 * priorEmployees

theorem article17_thousandEmployeeThreshold (employedDisabled : Nat) :
    securityFundDue true 1000 employedDisabled ↔ employedDisabled < 17 := by
  simp only [securityFundDue, true_and]
  omega

example : securityFundDue true 1000 16 := by unfold securityFundDue; decide
example : ¬ securityFundDue true 1000 17 := by unfold securityFundDue; decide
example : ¬ securityFundDue false 1000 16 := by unfold securityFundDue; decide
```

</details>

> 第二十六条　鼓励个体就业残疾人参加社会保险。残疾人就业保障金有结余的地区，可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴。
> 鼓励商业保险机构增设残疾人险种，鼓励有条件的地区与商业保险机构合作，为残疾人办理养老、医疗等补充保险。

[第 26 条 · 个体工商户养老保险补贴 · 查看 Lean 形式化](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个体工商户养老保险补贴。保障金有结余地区可以对贫困残疾人个体工商户缴纳基本养老保险给予适当补贴 -/
def pensionSubsidyPermitted (surplus poorDisabledProprietor paysBasicPension : Bool) : Bool :=
  surplus && poorDisabledProprietor && paysBasicPension

theorem article26_noSurplus (poorDisabledProprietor paysBasicPension : Bool) :
    pensionSubsidyPermitted false poorDisabledProprietor paysBasicPension = false := rfl

example : pensionSubsidyPermitted true true true = true := by decide
example : pensionSubsidyPermitted true true false = false := by decide
```

</details>

### [辽宁省实施资源税法授权事项的方案](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50)

索引公布日 2020-08-05，施行日 2020-09-01。

> 第二条　有下列特定情形之一的，给予免征或者减征资源税：
> （一）开采或者生产应税产品过程中，因自然灾害或者意外事故等原因遭受重大损失的，自企业恢复生产次月起12个月内，按其应纳税额的50%减征资源税，且减税金额最高不超过3000万元。
> （二）开采共生矿，共生矿与主矿产品销售额分开核算的，对共生矿按其应纳税额的20%减征资源税。
> （三）开采伴生矿，伴生矿与主矿产品销售额分开核算的，对伴生矿按其应纳税额的20%减征资源税。
> （四）开采低品位矿，不予减征或免征资源税。
> （五）开采尾矿，从尾矿提取的矿产品与主矿产品销售额分开核算的，对具有矿山地质环境恢复治理能力并纳入国家级或省级绿色矿山名录的单个矿山开采尾矿提取的矿产品免征资源税。

[第 2 条 · 第二条第五项 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第五项。尾矿提取矿产品销售额分开核算，且单个矿山有治理能力并列入国家级或省级绿色矿山名录 -/
def meetsTailingsConditions (separateAccounts restoration nationalListed provincialListed : Bool) : Bool :=
  separateAccounts && restoration && (nationalListed || provincialListed)

theorem tailingsRuleWhenReady (nationalListed provincialListed : Bool) :
    meetsTailingsConditions true true nationalListed provincialListed =
      (nationalListed || provincialListed) := rfl

example : meetsTailingsConditions true true false true = true := rfl
example : meetsTailingsConditions true false true false = false := rfl
```

</details>

> 第五条　纳税人申报本办法第二条第（一）项规定减征项目的，应当同时符合以下两项条件：
> （一）矿产开采或者生产企业由于地震，以及水旱灾害，台风、冰雹、雪、沙尘暴等气象灾害，山体崩塌、滑坡、泥石流等地质灾害，森林草原火灾和重大生物灾害等自然灾害遭受重大损失；或者生产经营单位自身原因以外，不能预见、不能避免、不能克服的其他意外原因遭受重大损失。对生产经营单位防范措施不落实或未按规定采取停产停工等安全生产措施，导致发生造成人员伤亡或者直接经济损失的生产安全事故除外。
> （二）自然灾害或者意外事故给矿产企业带来的直接经济损失不低于3000万元。

[第 5 条 · 第五条 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条。符合重大损失原因、未落入指定生产安全事故例外，并达到三千万元直接经济损失 -/
def meetsLossConditions (qualifyingCause excludedSafetyAccident : Bool) (lossYuan : Nat) : Bool :=
  qualifyingCause && !excludedSafetyAccident && decide (30000000 ≤ lossYuan)

theorem lossAtThreshold : meetsLossConditions true false 30000000 = true := by decide

example : meetsLossConditions true false 30000001 = true := by decide
example : meetsLossConditions true false 29999999 = false := by decide
example : meetsLossConditions true true 30000000 = false := by decide
```

</details>

> 第六条　纳税人申报本办法第二条第（一）项规定减征项目的，应当留存以下资料：
> （一）事故调查组或授权（委托）相关部门公布的自然灾害或者意外事故调查报告，以及有关部门出具的企业事故性质认定材料。
> （二）经统计部门审批或备案的或依法设立第三方认定机构出具的，直接经济损失统计结果。

[第 6 条 · 第六条 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条。第二条第一项减征材料同时包含事故调查报告、事故性质认定材料和合格的直接经济损失统计结果 -/
def retainsDisasterRecords
    (report classification approvedStats filedStats independentStats : Bool) : Bool :=
  report && classification && (approvedStats || filedStats || independentStats)

theorem approvedStatisticsCompleteRecord (filedStats independentStats : Bool) :
    retainsDisasterRecords true true true filedStats independentStats = true := by
  cases filedStats <;> cases independentStats <;> rfl

example : retainsDisasterRecords true true false true false = true := rfl
example : retainsDisasterRecords true false true true true = false := rfl
```

</details>

> 第七条　纳税人申报本办法第二条第（二）项、第（三）项、第（五）项规定减免项目的，应当留存以下资料：
> （一）采矿许可证；
> （二）经自然资源主管部门备案的《矿产资源储量核实报告》评审意见书及相关备案文件;
> （三）《矿产资源开发利用方案》及审查意见书；
> （四）销售有关凭证；
> （五）有开采配额限制的矿产品，开采配额审批资料；
> （六）主管税务机关要求的其他资料。

[第 7 条 · 第七条第五项 · 查看 Lean 形式化](辽宁省实施资源税法授权事项的方案.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第五项。有开采配额限制的矿产品须留存开采配额审批资料 -/
def meetsQuotaRecordCondition (quotaRestricted approvalRetained : Bool) : Bool :=
  !quotaRestricted || approvalRetained

theorem quotaApprovalForRestrictedProduct (approvalRetained : Bool) :
    meetsQuotaRecordCondition true approvalRetained = approvalRetained := rfl

example : meetsQuotaRecordCondition false false = true := rfl
example : meetsQuotaRecordCondition true false = false := rfl
```

</details>

### [辽宁省散居少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc)

索引公布日 2004-07-29。

> 第二条　本条例所称散居少数民族，是指居住在本省自治县以外的少数民族和自治县内不是实行民族区域自治的少数民族。

[第 2 条 · 散居少数民族的定义 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散居少数民族的定义。以在本省居住、属于少数民族为前提，再区分自治县内外及是否实行民族区域自治 -/
def isDispersedMinority (residentOfLiaoning minority inAutonomousCounty regionallyAutonomous : Bool) : Bool :=
  residentOfLiaoning && minority && (!inAutonomousCounty || !regionallyAutonomous)

theorem autonomousMinorityExcluded (resident minority : Bool) :
    isDispersedMinority resident minority true true = false := by
  cases resident <;> cases minority <;> decide

example : isDispersedMinority true true true false = true := by decide
example : isDispersedMinority true true true true = false := by decide
example : isDispersedMinority false true false false = false := by decide
```

</details>

> 第十二条　在城市散居少数民族聚居的地区进行拆迁的，有关部门和拆迁人在作出拆迁决定前应当听取当地民族、宗教部门和当地散居少数民族居民代表的意见；拆迁应当尊重散居少数民族的习俗、宗教信仰和社会生活特点。

[第 12 条 · 拆迁决定前的听取意见 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆迁决定前的听取意见。城市散居少数民族聚居地区的拆迁须在作出决定前听取当地民族部门、宗教部门和居民代表的意见 -/
def consultationStepSatisfied
    (urbanConcentratedArea demolition heardEthnicOfficeBefore heardReligiousOfficeBefore
      heardResidentRepresentativesBefore : Bool) : Bool :=
  !(urbanConcentratedArea && demolition) ||
    (heardEthnicOfficeBefore && heardReligiousOfficeBefore && heardResidentRepresentativesBefore)

theorem consultationNeedsResidents (ethnicOffice religiousOffice : Bool) :
    consultationStepSatisfied true true ethnicOffice religiousOffice false = false := by
  cases ethnicOffice <;> cases religiousOffice <;> decide

example : consultationStepSatisfied true true true true true = true := by decide
example : consultationStepSatisfied true true true false true = false := by decide
```

</details>

> 第十八条　省、市属高等院校和中等专业学校招生时，对居住在自治县的散居少数民族考生，应当与实行民族区域自治的少数民族考生同等对待；对居住在自治县以外的散居少数民族考生，同等条件优先录取。
> 实行双语教学的民族学校考生报考普通高等学校，考试答卷可以按照国家规定使用本民族文字，录取时可以加分投档。

[第 18 条 · 自治县外考生的同等条件优先录取 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治县外考生的同等条件优先录取。限省、市属高等院校或中等专业学校招生，在散居少数民族考生居住于自治县外且同等条件时适用 -/
def admissionPriority
    (coveredInstitution recruiting dispersedMinority outsideAutonomousCounty equalQualifications : Bool) : Bool :=
  coveredInstitution && recruiting && dispersedMinority && outsideAutonomousCounty && equalQualifications

theorem differentQualificationsExcludePriority
    (institution recruiting minority outsideCounty : Bool) :
    admissionPriority institution recruiting minority outsideCounty false = false := by
  simp [admissionPriority]

example : admissionPriority true true true true true = true := by decide
example : admissionPriority true true true false true = false := by decide
```

</details>

> 第二十一条　清真饮食习惯的少数民族人员较多的并需要集体就餐的单位，应当设立清真食堂或者清真灶，并配备有清真饮食习惯的少数民族炊管人员。

[第 21 条 · 单位清真就餐的设置与配员 · 查看 Lean 形式化](辽宁省散居少数民族权益保障条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位清真就餐的设置与配员。单位中有清真饮食习惯的少数民族人员较多且需要集体就餐时，应设清真食堂或清真灶并配备符合条文条件的炊管人员 -/
def halalCateringSatisfied
    (manyCoveredStaff collectiveMeal halalCanteen halalCookingStation qualifyingStaff : Bool) : Bool :=
  !(manyCoveredStaff && collectiveMeal) ||
    ((halalCanteen || halalCookingStation) && qualifyingStaff)

theorem halalCateringRequiresStaff (canteen cookingStation : Bool) :
    halalCateringSatisfied true true canteen cookingStation false = false := by
  simp [halalCateringSatisfied]

example : halalCateringSatisfied true true false true true = true := by decide
example : halalCateringSatisfied true true true false false = false := by decide
```

</details>

### [辽宁省规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510)

索引公布日 2023-05-24，施行日 2023-05-24。

> 第二条　省和设区的市人民政府制定的规章（以下简称规章），对违反行政管理秩序的行为设定罚款数额，适用本规定。

[第 2 条 · 规章罚款限额的适用范围 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规章罚款限额的适用范围。制定主体限省人民政府或设区的市人民政府，且规章为违反行政管理秩序的行为设定罚款。 -/
inductive RuleMaker where
  | provincialGovernment | prefecturalCityGovernment | other

def fineLimitRuleApplies (maker : RuleMaker) (administrativeOrderViolation setsFine : Bool) : Bool :=
  match maker with
  | .provincialGovernment | .prefecturalCityGovernment =>
      administrativeOrderViolation && setsFine
  | .other => false

theorem prefecturalCityFineProvisionApplies :
    fineLimitRuleApplies .prefecturalCityGovernment true true = true := rfl

example : fineLimitRuleApplies .provincialGovernment true true = true := rfl
example : fineLimitRuleApplies .other true true = false := rfl
example : fineLimitRuleApplies .prefecturalCityGovernment true false = false := rfl
```

</details>

> 第三条　规章可以在法律、法规规定的给予行政处罚的行为、种类和幅度的范围内作出具体规定。
> 尚未制定法律、法规，因行政管理迫切需要依法先以规章设定罚款的，设定的罚款数额不得超过十万元，且不得超过法律、法规对相似违法行为的罚款数额;涉及公民生命健康安全、金融安全的，设定的罚款数额最高不得超过二十万元。

[第 3 条 · 尚无法律法规且不涉及特别安全事项时的罚款限额 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 尚无法律法规且不涉及特别安全事项时的罚款限额。未制定法律法规且确有行政管理迫切需要依法先以规章设罚时，普通情形同时受十万元及相似违法行为法定罚款数额约束。相似行为及法定数额由外部确认。 -/
def ordinaryUrgentFineConditions
    (noExistingLawOrRegulation urgentLawfulNeed specialSafetyMatter : Bool)
    (amount comparableStatutoryFine : Nat) : Prop :=
  noExistingLawOrRegulation = true ∧ urgentLawfulNeed = true ∧
    specialSafetyMatter = false ∧ amount ≤ 100000 ∧ amount ≤ comparableStatutoryFine

theorem ordinaryFineRequiresBothCaps {noLaw urgent safety : Bool} {amount comparable : Nat}
    (h : ordinaryUrgentFineConditions noLaw urgent safety amount comparable) :
    amount ≤ 100000 ∧ amount ≤ comparable := h.2.2.2

example : ordinaryUrgentFineConditions true true false 95000 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 95001 95000 := by
  unfold ordinaryUrgentFineConditions
  decide

example : ¬ ordinaryUrgentFineConditions true true false 100001 120000 := by
  unfold ordinaryUrgentFineConditions
  decide
```

</details>

> 第四条　规章设定罚款数额，应当遵循公正、公开原则，注重保护公民、法人或者其他组织的合法权益，保障行政机关依法有效实施行政管理，坚持以事实为依据、过罚相当，根据违反行政管理秩序行为的事实、性质、情节以及社会危害程度，在罚款限额规定的范围内，科学、合理地设定不同数额的罚款。

[第 4 条 · 罚款数额设定时的考量因素与限额 · 查看 Lean 形式化](辽宁省规章设定罚款限额规定.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款数额设定时的考量因素与限额。仅刻画在罚款限额范围内并基于事实、性质、情节及社会危害程度的要求。各考量是否落实及适用限额由外部确认。 -/
def fineAssessmentFactors
    (facts nature circumstances socialHarm : Bool) (amount applicableCap : Nat) : Bool :=
  facts && nature && circumstances && socialHarm && decide (amount ≤ applicableCap)

theorem fineAssessmentRequiresSocialHarm (amount applicableCap : Nat) :
    fineAssessmentFactors true true true false amount applicableCap = false := rfl

example : fineAssessmentFactors true true true true 100 100 = true := rfl
example : fineAssessmentFactors true true false true 100 100 = false := rfl
example : fineAssessmentFactors true true true true 101 100 = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中国（辽宁）自由贸易试验区条例](原文/中国（辽宁）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L14) · [9](中国（辽宁）自由贸易试验区条例.lean#L11) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 办理程度核对](条文补录2501.lean#L13) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 19 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 支持事项](条文补录1501.lean#L12) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 32 条 · 支持职责核对](条文补录2801.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L578) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 40 条 · 办理程度核对](条文补录2501.lean#L26) · [第 42 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 43 条 · 义务](行为规范001.lean#L582) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 49 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 50 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 51 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [52](中国（辽宁）自由贸易试验区条例.lean#L32) · [第 53 条 · 配合职责核对](条文补录2801.lean#L26) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 55 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 56 条 · 可选行为记录](条文补录9901.lean#L12) · [第 57 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 58 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 60 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 62 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 63 条 · 施行日](条文补录001.lean#L14) |
| [辽宁沿海经济带发展促进条例](原文/辽宁沿海经济带发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956) | 37 | [2](辽宁沿海经济带发展促进条例.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [5](辽宁沿海经济带发展促进条例.lean#L32) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 义务](行为规范001.lean#L24) · [第 11 条 · 义务](行为规范001.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L32) · [第 13 条 · 加强工作](条文补录1701.lean#L12) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 并列原则核对](条文补录1401.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L36) · [第 19 条 · 支持事项](条文补录1501.lean#L40) · [第 20 条 · 义务](行为规范001.lean#L40) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 义务](行为规范001.lean#L44) · [第 27 条 · 两项措施逐项核对](条文补录10401.lean#L145) · [第 28 条 · 义务](行为规范001.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L52) · [第 31 条 · 义务](行为规范001.lean#L56) · [第 32 条 · 义务](行为规范001.lean#L60) · [第 33 条 · 义务](行为规范001.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L68) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [辽宁省专利条例](原文/辽宁省专利条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L589) · [第 10 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 15 条 · 条件许可行为](条文补录901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L593) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L597) · [第 20 条 · 两项禁止](条文补录601.lean#L14) · [22](辽宁省专利条例.lean#L11) · [第 23 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L601) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L605) · [第 28 条 · 义务](行为规范001.lean#L609) · [29](辽宁省专利条例.lean#L31) · [第 30 条 · 任一情形](条文补录001.lean#L27) · [第 31 条 · 列举情形之一](条文补录301.lean#L51) · [第 32 条 · 任一情形](条文补录001.lean#L45) · [第 33 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 34 条 · 义务](行为规范001.lean#L613) · [第 36 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L11) |
| [辽宁省东水济辽工程管理条例](原文/辽宁省东水济辽工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 3 条 · 地域和事项](条文补录301.lean#L75) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L620) · [8](辽宁省东水济辽工程管理条例.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L27) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 分句条件义务](条文补录601.lean#L40) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L624) · [20](辽宁省东水济辽工程管理条例.lean#L33) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 23 条 · 义务](行为规范001.lean#L628) · [第 24 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L632) · [第 26 条 · 义务](行为规范001.lean#L636) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 义务](行为规范001.lean#L640) · [第 30 条 · 义务](行为规范001.lean#L644) · [第 31 条 · 义务](行为规范001.lean#L648) · [第 33 条 · 罚款区间](条文补录001.lean#L64) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) |
| [辽宁省中医药条例](原文/辽宁省中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea) | 61 | [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 义务](行为规范001.lean#L655) · [第 6 条 · 条件义务](条文补录401.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L659) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 数量下限](条文补录101.lean#L13) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 15 条 · 任一情形](条文补录001.lean#L83) · [第 17 条 · 义务](行为规范001.lean#L663) · [第 18 条 · 义务](行为规范001.lean#L667) · [第 20 条 · 义务](行为规范001.lean#L671) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 24 条 · 义务](行为规范001.lean#L675) · [第 25 条 · 义务](行为规范001.lean#L679) · [第 26 条 · 义务](行为规范001.lean#L683) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L687) · [第 32 条 · 条件禁止](条文补录401.lean#L67) · [第 33 条 · 鼓励事项](条文补录1501.lean#L54) · [34](辽宁省中医药条例.lean#L11) · [第 36 条 · 并列两项任务](条文补录1101.lean#L39) · [第 37 条 · 会同办理](条文补录1201.lean#L13) · [第 38 条 · 义务](行为规范001.lean#L691) · [39](辽宁省中医药条例.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L695) · [第 42 条 · 义务](行为规范001.lean#L699) · [第 43 条 · 两项禁止](条文补录601.lean#L53) · [第 46 条 · 义务](行为规范001.lean#L703) · [第 47 条 · 义务](行为规范001.lean#L707) · [第 48 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 49 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 50 条 · 义务](行为规范001.lean#L711) · [第 53 条 · 条件许可行为](条文补录901.lean#L25) · [第 55 条 · 义务](行为规范001.lean#L715) · [第 56 条 · 义务](行为规范001.lean#L719) · [第 59 条 · 罚款区间](数值规则.lean#L27) · [第 60 条 · 法律法规转致](条文补录1001.lean#L39) · [第 61 条 · 施行日](条文补录001.lean#L101) |
| [辽宁省义务教育条例](原文/辽宁省义务教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 可选办理方式](条文补录3101.lean#L68) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 6 条 · 并列义务](条文补录401.lean#L80) · [第 7 条 · 并列公开核对](条文补录2301.lean#L12) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L726) · [第 10 条 · 义务](行为规范001.lean#L730) · [第 11 条 · 义务](行为规范001.lean#L734) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 13 条 · 标准规范核对](条文补录1401.lean#L39) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L738) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 17 条 · 办理管理主体](条文补录2201.lean#L12) · [第 19 条 · 禁止](行为规范001.lean#L742) · [第 20 条 · 义务](行为规范001.lean#L746) · [第 21 条 · 义务](行为规范001.lean#L750) · [第 22 条 · 义务](行为规范001.lean#L754) · [第 23 条 · 组织活动](条文补录1701.lean#L25) · [第 24 条 · 并列四项任务](条文补录1101.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L758) · [第 26 条 · 禁止行为](条文补录001.lean#L114) · [第 27 条 · 义务](行为规范001.lean#L762) · [第 28 条 · 义务](行为规范001.lean#L766) · [29](辽宁省义务教育条例.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L770) · [第 31 条 · 禁止行为](条文补录001.lean#L134) · [第 32 条 · 义务](行为规范001.lean#L774) · [第 33 条 · 办理管理主体](条文补录2201.lean#L25) · [第 34 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [36](辽宁省义务教育条例.lean#L26) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 39 条 · 责令事项核对](条文补录2601.lean#L26) · [第 40 条 · 责令改正事项核对](条文补录8901.lean#L11) |
| [辽宁省乡村振兴促进条例](原文/辽宁省乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 4 条 · 义务](行为规范001.lean#L781) · [第 5 条 · 各级职责](条文补录701.lean#L14) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 义务](行为规范001.lean#L785) · [第 11 条 · 推进职责核对](条文补录2801.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L789) · [第 13 条 · 义务](行为规范001.lean#L793) · [第 14 条 · 义务](行为规范001.lean#L797) · [第 15 条 · 义务](行为规范001.lean#L801) · [第 16 条 · 义务](行为规范001.lean#L805) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 20 条 · 义务](行为规范001.lean#L809) · [第 21 条 · 义务](行为规范001.lean#L813) · [22](辽宁省乡村振兴促进条例.lean#L11) · [第 23 条 · 并列两项任务](条文补录1101.lean#L65) · [第 24 条 · 各级职责](条文补录701.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L817) · [第 26 条 · 义务](行为规范001.lean#L821) · [第 27 条 · 义务](行为规范001.lean#L825) · [第 28 条 · 义务](行为规范001.lean#L829) · [第 29 条 · 加强工作](条文补录1701.lean#L38) · [第 30 条 · 义务](行为规范001.lean#L833) · [第 31 条 · 义务](行为规范001.lean#L837) · [第 32 条 · 义务](行为规范001.lean#L841) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L142) · [第 37 条 · 义务](行为规范001.lean#L845) · [第 39 条 · 义务](行为规范001.lean#L849) · [第 40 条 · 并列两项任务](条文补录1101.lean#L78) · [第 41 条 · 义务](行为规范001.lean#L853) · [42](辽宁省乡村振兴促进条例.lean#L27) · [第 43 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 44 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 45 条 · 义务](行为规范001.lean#L857) · [第 46 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 47 条 · 各级职责](条文补录701.lean#L40) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 49 条 · 义务](行为规范001.lean#L861) · [第 50 条 · 报告报送要求](条文补录2401.lean#L11) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 52 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 53 条 · 施行日](条文补录001.lean#L154) |
| [辽宁省乡镇人民代表大会工作条例](原文/辽宁省乡镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd1c93fd54abb) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 4 条 · 每届会议任期起止核对](条文补录4601.lean#L10) · [第 5 条 · 清单职权适用](条文补录2001.lean#L41) · [第 6 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 数量下限](条文补录101.lean#L26) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 9 条 · 数量上限](条文补录101.lean#L39) · [第 10 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L82) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 通知告知要求](条文补录2401.lean#L24) · [第 14 条 · 过半数](条文补录101.lean#L51) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 18 条 · 条件许可行为](条文补录901.lean#L51) · [第 19 条 · 通知告知要求](条文补录2401.lean#L37) · [第 20 条 · 可选程序对象核对](条文补录2901.lean#L26) · [21](辽宁省乡镇人民代表大会工作条例.lean#L11) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 28 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 29 条 · 主体许可行为](条文补录901.lean#L64) · [第 30 条 · 过半数](条文补录101.lean#L64) · [32](辽宁省乡镇人民代表大会工作条例.lean#L26) |
| [辽宁省人力资源市场条例](原文/辽宁省人力资源市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L868) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 9 条 · 鼓励事项](条文补录1501.lean#L82) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L65) · [11](辽宁省人力资源市场条例.lean#L11) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 13 条 · 明示途径核对](条文补录2701.lean#L25) · [第 14 条 · 并列两项任务](条文补录1101.lean#L91) · [15](辽宁省人力资源市场条例.lean#L33) · [第 16 条 · 义务](行为规范001.lean#L872) · [第 17 条 · 义务](行为规范001.lean#L876) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L202) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L880) · [第 24 条 · 日数余量](条文补录001.lean#L167) · [第 25 条 · 期限余量](数值规则.lean#L40) · [第 26 条 · 日数余量](条文补录001.lean#L182) · [第 27 条 · 义务](行为规范001.lean#L884) · [第 28 条 · 义务](行为规范001.lean#L888) · [第 29 条 · 条件义务](条文补录401.lean#L93) · [第 30 条 · 未满周岁](条文补录101.lean#L78) · [第 31 条 · 规定要求核对](条文补录1401.lean#L52) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 33 条 · 条件禁止](条文补录401.lean#L106) · [第 34 条 · 条件权利行使](条文补录901.lean#L77) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L892) · [第 38 条 · 义务](行为规范001.lean#L896) · [第 39 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L900) · [第 41 条 · 义务](行为规范001.lean#L904) · [第 42 条 · 主体许可行为](条文补录901.lean#L90) · [第 43 条 · 任一情形](条文补录001.lean#L195) · [第 44 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 45 条 · 罚款区间](条文补录001.lean#L213) · [第 46 条 · 法律法规转致](条文补录1001.lean#L52) · [第 47 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) |
| [辽宁省人口与计划生育条例](原文/辽宁省人口与计划生育条例.md) | [法源](https://wjw.shenyang.gov.cn/zwgk/fdzdgknr/rkjcyjtfz/202208/t20220803_3794939.html) | 36 | [19](辽宁省人口与计划生育条例.lean#L16) |
| [辽宁省人民代表大会代表建议、批评和意见工作条例](原文/辽宁省人民代表大会代表建议、批评和意见工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5) | 28 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L12) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 6 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L132) · [12](辽宁省人民代表大会代表建议、批评和意见工作条例.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L53) · [第 15 条 · 如实提供](条文补录1201.lean#L26) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 17 条 · 阶段义务](条文补录501.lean#L15) · [第 19 条 · 数量上限](条文补录101.lean#L102) · [20](辽宁省人民代表大会代表建议、批评和意见工作条例.lean#L25) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 可选办理方式](条文补录3101.lean#L96) · [第 23 条 · 义务限定核对·所涉对象](条文补录10001.lean#L33) · [第 24 条 · 义务](行为规范001.lean#L911) · [第 25 条 · 表彰适用对象核对](条文补录4801.lean#L12) · [第 26 条 · 报告报送要求](条文补录2401.lean#L50) |
| [辽宁省人民代表大会代表议案工作条例](原文/辽宁省人民代表大会代表议案工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [3](辽宁省人民代表大会代表议案工作条例.lean#L11) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 5 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [6](辽宁省人民代表大会代表议案工作条例.lean#L28) · [7](辽宁省人民代表大会代表议案工作条例.lean#L44) · [第 10 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [13](辽宁省人民代表大会代表议案工作条例.lean#L69) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 直接负责事项](条文补录801.lean#L71) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L10) |
| [辽宁省人民代表大会及其常务委员会立法条例](原文/辽宁省人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7) | 95 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 16 条 · 派员职责核对](条文补录2801.lean#L91) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 18 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 19 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 22 条 · 过半数](条文补录101.lean#L120) · [第 23 条 · 公告发布主体](条文补录2201.lean#L64) · [第 24 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 25 条 · 条件许可行为](条文补录901.lean#L103) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 28 条 · 并列行为核对](条文补录2301.lean#L26) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 条件许可行为](条文补录901.lean#L116) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 35 条 · 派员职责核对](条文补录2801.lean#L104) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 37 条 · 分句条件义务](条文补录601.lean#L66) · [第 38 条 · 阶段义务](条文补录501.lean#L54) · [第 39 条 · 报告报送要求](条文补录2401.lean#L63) · [第 40 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 41 条 · 数量下限](条文补录101.lean#L133) · [第 42 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L144) · [第 46 条 · 可选决策程序](条文补录3101.lean#L166) · [第 47 条 · 可选办理方式](条文补录3101.lean#L180) · [第 49 条 · 阶段义务](条文补录501.lean#L67) · [第 50 条 · 条件许可行为](条文补录901.lean#L129) · [51](辽宁省人民代表大会及其常务委员会立法条例.lean#L11) · [第 52 条 · 决定审批主体](条文补录2201.lean#L77) · [第 54 条 · 条件义务](条文补录401.lean#L171) · [第 55 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 56 条 · 过半数](条文补录101.lean#L159) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 58 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 60 条 · 决定审批主体](条文补录2201.lean#L90) · [第 63 条 · 过半数](条文补录101.lean#L172) · [第 67 条 · 决定审批主体](条文补录2201.lean#L103) · [第 68 条 · 主体权利行使](条文补录901.lean#L142) · [第 69 条 · 期限余量](数值规则.lean#L66) · [第 70 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 71 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 72 条 · 公示公开要求](条文补录2401.lean#L76) · [第 73 条 · 文书及材料核对](条文补录3001.lean#L38) · [第 74 条 · 可选组织及规划](条文补录3101.lean#L194) · [第 75 条 · 任一情形](条文补录001.lean#L226) · [第 78 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 79 条 · 报告报送要求](条文补录2401.lean#L89) · [第 80 条 · 义务](行为规范001.lean#L918) · [第 81 条 · 条件许可行为](条文补录901.lean#L155) · [第 82 条 · 征求职责核对](条文补录2801.lean#L117) · [第 83 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [84](辽宁省人民代表大会及其常务委员会立法条例.lean#L34) · [第 85 条 · 条件义务](条文补录401.lean#L184) · [第 86 条 · 条件许可行为](条文补录901.lean#L168) · [第 87 条 · 列举情形之一](条文补录301.lean#L139) · [第 88 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 90 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 91 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 92 条 · 及时办理](条文补录1201.lean#L39) · [第 93 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 94 条 · 许可条件与完整事项](条文补录2101.lean#L103) |
| [辽宁省人民代表大会常务委员会人事任免办法](原文/辽宁省人民代表大会常务委员会人事任免办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [5](辽宁省人民代表大会常务委员会人事任免办法.lean#L11) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 11 条 · 义务](行为规范001.lean#L925) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 15 条 · 文书及材料核对](条文补录3001.lean#L51) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [23](辽宁省人民代表大会常务委员会人事任免办法.lean#L26) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 26 条 · 条件许可行为](条文补录901.lean#L181) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L68) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 报告报送要求](条文补录2401.lean#L102) · [第 31 条 · 可选行为记录](条文补录9901.lean#L50) · [第 32 条 · 过半数](条文补录101.lean#L185) · [第 33 条 · 可选办理方式](条文补录3101.lean#L208) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L82) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 36 条 · 施行日](条文补录001.lean#L244) |
| [辽宁省人民代表大会常务委员会组成人员守则](原文/辽宁省人民代表大会常务委员会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6) | 12 | [2](辽宁省人民代表大会常务委员会组成人员守则.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L75) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 义务](行为规范001.lean#L83) · [第 6 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 7 条 · 阶段义务](条文补录501.lean#L80) · [第 8 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 9 条 · 义务](行为规范001.lean#L87) · [第 10 条 · 义务](行为规范001.lean#L91) · [第 11 条 · 分句条件义务](条文补录601.lean#L92) |
| [辽宁省人民代表大会常务委员会讨论、决定重大事项的规定](原文/辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682) | 16 | [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [7](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [8](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L30) · [9](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L46) · [第 12 条 · 社会公开](条文补录1201.lean#L52) · [13](辽宁省人民代表大会常务委员会讨论、决定重大事项的规定.lean#L66) · [第 14 条 · 可选申请及提议](条文补录3101.lean#L222) · [第 15 条 · 可选参照与事项核对](条文补录8501.lean#L25) |
| [辽宁省人民代表大会常务委员会议事规则](原文/辽宁省人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 6 条 · 办理程度核对](条文补录2501.lean#L65) · [第 7 条 · 决定审批主体](条文补录2201.lean#L116) · [第 8 条 · 过半数](条文补录101.lean#L201) · [第 9 条 · 制定编制主体](条文补录2201.lean#L129) · [10](辽宁省人民代表大会常务委员会议事规则.lean#L11) · [第 12 条 · 可选决策程序](条文补录3101.lean#L236) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 15 条 · 及时办理](条文补录1201.lean#L65) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L264) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L278) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L82) · [20](辽宁省人民代表大会常务委员会议事规则.lean#L24) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 22 条 · 可选办理方式](条文补录3101.lean#L292) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 26 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 30 条 · 明示记载内容核对](条文补录3001.lean#L64) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 32 条 · 可选行为记录](条文补录9901.lean#L69) · [第 33 条 · 按项核对审议与决定事项](条文补录9301.lean#L80) · [第 34 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 35 条 · 报告报送要求](条文补录2401.lean#L115) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L96) · [第 37 条 · 及时办理](条文补录1201.lean#L78) · [第 38 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 40 条 · 分句条件义务](条文补录601.lean#L118) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 43 条 · 过半数](条文补录101.lean#L215) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 46 条 · 可选行为记录](条文补录9901.lean#L88) · [第 47 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 48 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 50 条 · 公告发布主体](条文补录2201.lean#L142) · [第 51 条 · 履行时间限定核对](条文补录6201.lean#L58) · [第 52 条 · 按明文援引核对办理](条文补录9401.lean#L69) |
| [辽宁省人民代表大会议事规则](原文/辽宁省人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1) | 70 | [第 4 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 6 条 · 决定审批主体](条文补录2201.lean#L155) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [第 8 条 · 比例下限](条文补录101.lean#L229) · [第 9 条 · 按项核对列明工作](条文补录9301.lean#L97) · [第 10 条 · 可选行为记录](条文补录9901.lean#L107) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 13 条 · 过半数](条文补录101.lean#L242) · [第 14 条 · 按项核对审议与决定事项](条文补录9301.lean#L114) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 16 条 · 过半数](条文补录101.lean#L256) · [第 17 条 · 报告报送要求](条文补录2401.lean#L128) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 20 条 · 义务](行为规范001.lean#L98) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L306) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 24 条 · 决定审批主体](条文补录2201.lean#L168) · [第 25 条 · 办理程度核对](条文补录2501.lean#L78) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L320) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L96) · [第 30 条 · 主体许可行为](条文补录901.lean#L194) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L82) · [33](辽宁省人民代表大会议事规则.lean#L11) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 36 条 · 可选决策程序](条文补录3101.lean#L334) · [第 38 条 · 阶段义务](条文补录501.lean#L93) · [第 39 条 · 及时办理](条文补录1201.lean#L91) · [第 41 条 · 批准或同意等前提](条文补录501.lean#L106) · [第 45 条 · 数量下限](条文补录101.lean#L270) · [第 46 条 · 可选议事与提交程序](条文补录3101.lean#L348) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 49 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 50 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L103) · [第 56 条 · 条件义务](条文补录401.lean#L223) · [第 57 条 · 可选行为记录](条文补录9901.lean#L126) · [第 58 条 · 主体许可行为](条文补录901.lean#L207) · [第 59 条 · 条件义务](条文补录401.lean#L236) · [第 60 条 · 义务](行为规范001.lean#L102) · [第 62 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 63 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 64 条 · 过半数](条文补录101.lean#L282) · [65](辽宁省人民代表大会议事规则.lean#L32) · [第 68 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 69 条 · 办理管理主体](条文补录2201.lean#L181) |
| [辽宁省价格监督检查条例](原文/辽宁省价格监督检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab) | 24 | [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L160) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 逐项职权核对](条文补录4301.lean#L28) · [9](辽宁省价格监督检查条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L932) · [第 11 条 · 义务](行为规范001.lean#L936) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 14 条 · 禁止行为](条文补录001.lean#L257) · [第 15 条 · 禁止行为](条文补录001.lean#L275) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L84) · [第 17 条 · 法律法规转致](条文补录1001.lean#L65) · [第 18 条 · 法律法规转致](条文补录1001.lean#L78) · [第 19 条 · 司法机关追究分支](条文补录1001.lean#L91) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [21](辽宁省价格监督检查条例.lean#L30) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L104) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) |
| [辽宁省企业国有资产监督管理条例](原文/辽宁省企业国有资产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [4](辽宁省企业国有资产监督管理条例.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 义务](行为规范001.lean#L113) · [第 9 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 10 条 · 义务](行为规范001.lean#L117) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L125) · [16](辽宁省企业国有资产监督管理条例.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L129) · [第 19 条 · 阶段义务](条文补录501.lean#L119) · [第 20 条 · 义务](行为规范001.lean#L133) · [第 21 条 · 周期办理](条文补录1201.lean#L104) · [第 22 条 · 义务](行为规范001.lean#L137) · [第 23 条 · 并列义务](条文补录401.lean#L249) · [第 24 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 29 条 · 义务](行为规范001.lean#L141) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 31 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 义务](行为规范001.lean#L145) · [第 34 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 37 条 · 法律法规转致](条文补录1001.lean#L117) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 39 条 · 另有规定转致核对](条文补录3301.lean#L12) |
| [辽宁省企业工资集体协商条例](原文/辽宁省企业工资集体协商条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2) | 54 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L943) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 8 条 · 并列四项任务](条文补录1101.lean#L104) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L947) · [第 12 条 · 可选行为记录](条文补录9901.lean#L145) · [第 13 条 · 可选行为记录](条文补录9901.lean#L164) · [第 14 条 · 阶段义务](条文补录501.lean#L132) · [第 15 条 · 主体许可行为](条文补录901.lean#L220) · [第 16 条 · 清单职责适用](条文补录2001.lean#L55) · [第 17 条 · 义务](行为规范001.lean#L951) · [第 18 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 阶段禁止](条文补录501.lean#L145) · [第 22 条 · 可选申请及提议](条文补录3101.lean#L362) · [第 24 条 · 日数余量](条文补录001.lean#L298) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 26 条 · 主体许可行为](条文补录901.lean#L233) · [第 27 条 · 及时办理](条文补录1201.lean#L130) · [第 28 条 · 日数余量](条文补录001.lean#L311) · [第 29 条 · 日数余量](条文补录001.lean#L325) · [第 30 条 · 日数余量](条文补录001.lean#L344) · [第 32 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 33 条 · 比例下限](条文补录101.lean#L297) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [36](辽宁省企业工资集体协商条例.lean#L11) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 40 条 · 期限余量](数值规则.lean#L80) · [第 43 条 · 禁止事项正反记录核对](条文补录9701.lean#L192) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 46 条 · 条件许可行为](条文补录901.lean#L246) · [第 47 条 · 条件许可行为](条文补录901.lean#L259) · [48](辽宁省企业工资集体协商条例.lean#L39) · [第 49 条 · 责令改正主体](条文补录2201.lean#L194) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 53 条 · 参照执行与事项核对](条文补录8501.lean#L67) |
| [辽宁省企业权益保护条例](原文/辽宁省企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 9 条 · 分句条件义务](条文补录601.lean#L157) · [第 10 条 · 通过字限定与同案行为核对](条文补录8101.lean#L41) · [第 11 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 16 条 · 政策表述与方式](条文补录1901.lean#L251) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 18 条 · 并列两项任务](条文补录1101.lean#L117) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 23 条 · 义务](行为规范001.lean#L152) · [第 24 条 · 义务](行为规范001.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L160) · [第 26 条 · 分句条件义务](条文补录601.lean#L183) · [第 27 条 · 主体权利行使](条文补录901.lean#L272) · [第 28 条 · 义务](行为规范001.lean#L164) · [第 29 条 · 阶段义务](条文补录501.lean#L158) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 31 条 · 义务](行为规范001.lean#L168) · [32](辽宁省企业权益保护条例.lean#L11) · [33](辽宁省企业权益保护条例.lean#L34) · [第 34 条 · 可选办理方式](条文补录3101.lean#L376) · [第 35 条 · 义务](行为规范001.lean#L172) · [第 36 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 38 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) |
| [辽宁省企业民主管理条例](原文/辽宁省企业民主管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L176) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L958) · [第 6 条 · 指导帮助职责核对](条文补录2801.lean#L143) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L962) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 11 条 · 主体许可行为](条文补录901.lean#L285) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 14 条 · 可选组织及规划](条文补录3101.lean#L390) · [第 15 条 · 清单职权适用](条文补录2001.lean#L69) · [16](辽宁省企业民主管理条例.lean#L11) · [第 17 条 · 规定要求核对](条文补录1401.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L966) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 主体许可行为](条文补录901.lean#L298) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L404) · [22](辽宁省企业民主管理条例.lean#L33) · [第 24 条 · 施行日](条文补录001.lean#L357) |
| [辽宁省优化营商环境条例](原文/辽宁省优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 8 条 · 并列禁止记录核对](条文补录10101.lean#L72) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 10 条 · 数量上限](条文补录101.lean#L311) · [第 11 条 · 义务](行为规范001.lean#L973) · [第 12 条 · 义务](行为规范001.lean#L977) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 15 条 · 并列两项任务](条文补录1101.lean#L130) · [16](辽宁省优化营商环境条例.lean#L11) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [第 21 条 · 义务](行为规范001.lean#L981) · [第 23 条 · 义务](行为规范001.lean#L985) · [第 26 条 · 期限余量](数值规则.lean#L94) · [第 27 条 · 工作日数余量](条文补录001.lean#L370) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 30 条 · 明示途径核对](条文补录2701.lean#L64) · [第 31 条 · 及时办理](条文补录1201.lean#L156) · [第 32 条 · 义务](行为规范001.lean#L989) · [33](辽宁省优化营商环境条例.lean#L25) · [第 34 条 · 日数余量](条文补录001.lean#L384) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 36 条 · 另有规定例外核对](条文补录8001.lean#L56) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 38 条 · 分句条件义务](条文补录601.lean#L196) · [第 40 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 42 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 43 条 · 阶段义务](条文补录501.lean#L171) · [第 44 条 · 分项禁止](条文补录301.lean#L192) · [第 45 条 · 义务](行为规范001.lean#L993) · [第 47 条 · 义务](行为规范001.lean#L997) · [第 48 条 · 加强工作](条文补录1701.lean#L77) · [第 49 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 50 条 · 阶段禁止](条文补录501.lean#L184) · [第 51 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 52 条 · 办理程度核对](条文补录2501.lean#L104) · [第 53 条 · 加强工作](条文补录1701.lean#L90) · [第 55 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 56 条 · 并列五项任务](条文补录1101.lean#L156) · [第 57 条 · 鼓励事项](条文补录1501.lean#L110) · [第 58 条 · 加强工作](条文补录1701.lean#L103) |
| [辽宁省会计管理条例](原文/辽宁省会计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6) | 37 | [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 3 条 · 分项义务](条文补录301.lean#L223) · [第 4 条 · 义务](行为规范001.lean#L1004) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 7 条 · 阶段义务](条文补录501.lean#L197) · [第 8 条 · 登记备案要求](条文补录2401.lean#L141) · [第 9 条 · 分项义务](条文补录301.lean#L247) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L418) · [第 12 条 · 分句条件禁止](条文补录601.lean#L222) · [第 13 条 · 义务](行为规范001.lean#L1008) · [第 14 条 · 义务](行为规范001.lean#L1012) · [第 15 条 · 禁止行为](条文补录001.lean#L399) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 义务](行为规范001.lean#L1016) · [第 20 条 · 分项义务](条文补录301.lean#L269) · [第 21 条 · 分项义务](条文补录301.lean#L288) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 23 条 · 义务](行为规范001.lean#L1020) · [第 24 条 · 义务](行为规范001.lean#L1024) · [第 25 条 · 阶段义务](条文补录501.lean#L210) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 27 条 · 阶段义务](条文补录501.lean#L223) · [第 28 条 · 及时办理](条文补录1201.lean#L182) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 义务与禁止](条文补录601.lean#L248) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L418) · [33](辽宁省会计管理条例.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L107) · [第 35 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) |
| [辽宁省促进中小企业发展条例](原文/辽宁省促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 义务](行为规范001.lean#L179) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 办理程度核对](条文补录2501.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [8](辽宁省促进中小企业发展条例.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L207) · [第 10 条 · 鼓励事项](条文补录1501.lean#L124) · [第 11 条 · 鼓励事项](条文补录1501.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L187) · [第 13 条 · 义务](行为规范001.lean#L191) · [第 14 条 · 公示材料内容核对](条文补录3001.lean#L116) · [第 15 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 17 条 · 义务](行为规范001.lean#L195) · [第 18 条 · 义务](行为规范001.lean#L199) · [第 19 条 · 义务](行为规范001.lean#L203) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 22 条 · 支持事项](条文补录1501.lean#L152) · [第 23 条 · 义务](行为规范001.lean#L207) · [第 24 条 · 政策表述与资格](条文补录1901.lean#L279) · [第 25 条 · 义务](行为规范001.lean#L211) · [第 26 条 · 义务](行为规范001.lean#L215) · [第 27 条 · 义务](行为规范001.lean#L219) · [第 28 条 · 鼓励事项](条文补录1501.lean#L166) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 30 条 · 支持事项](条文补录1501.lean#L180) · [第 31 条 · 并列两项任务](条文补录1101.lean#L169) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L307) · [33](辽宁省促进中小企业发展条例.lean#L37) · [第 34 条 · 鼓励事项](条文补录1501.lean#L194) · [第 35 条 · 义务](行为规范001.lean#L223) · [第 36 条 · 义务](行为规范001.lean#L227) · [第 37 条 · 分句条件义务](条文补录601.lean#L261) · [第 38 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 39 条 · 义务](行为规范001.lean#L231) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L39) |
| [辽宁省促进市场公平竞争条例](原文/辽宁省促进市场公平竞争条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L307) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L116) · [4](辽宁省促进市场公平竞争条例.lean#L11) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [7](辽宁省促进市场公平竞争条例.lean#L27) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 9 条 · 并列三项任务](条文补录1101.lean#L182) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 12 条 · 义务与禁止](条文补录601.lean#L274) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L131) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [第 17 条 · 禁止](行为规范001.lean#L1031) · [第 18 条 · 禁止行为与对象同案核对](条文补录7601.lean#L252) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L148) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 22 条 · 义务](行为规范001.lean#L1035) · [第 23 条 · 义务](行为规范001.lean#L1039) · [第 24 条 · 义务](行为规范001.lean#L1043) · [第 25 条 · 分句条件义务](条文补录601.lean#L287) · [第 26 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 27 条 · 义务](行为规范001.lean#L1047) · [第 29 条 · 义务](行为规范001.lean#L1051) · [第 30 条 · 并列三项任务](条文补录1101.lean#L195) · [第 31 条 · 法律行政法规转致](条文补录1001.lean#L156) · [第 32 条 · 罚款区间](数值规则.lean#L120) · [第 33 条 · 罚款区间](条文补录001.lean#L432) · [第 34 条 · 罚款区间](条文补录001.lean#L445) · [第 36 条 · 施行日](条文补录001.lean#L458) |
| [辽宁省全民健身条例](原文/辽宁省全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L323) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 加强工作](条文补录1701.lean#L116) · [第 6 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 11 条 · 周期办理](条文补录1201.lean#L195) · [第 12 条 · 义务](行为规范001.lean#L1058) · [第 13 条 · 组织活动](条文补录1701.lean#L129) · [第 14 条 · 义务](行为规范001.lean#L1062) · [第 15 条 · 义务](行为规范001.lean#L1066) · [第 16 条 · 义务](行为规范001.lean#L1070) · [17](辽宁省全民健身条例.lean#L11) · [第 18 条 · 办理程度核对](条文补录2501.lean#L130) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L292) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 22 条 · 普遍禁止](条文补录701.lean#L79) · [第 23 条 · 禁止](行为规范001.lean#L1074) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [26](辽宁省全民健身条例.lean#L29) · [第 27 条 · 义务](行为规范001.lean#L1078) · [第 29 条 · 结合情形核对](条文补录2701.lean#L77) · [第 30 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 31 条 · 条件许可行为](条文补录901.lean#L311) · [第 32 条 · 实际情况和需要核对](条文补录7401.lean#L101) · [第 33 条 · 义务](行为规范001.lean#L1082) · [第 34 条 · 鼓励事项](条文补录1501.lean#L208) · [第 35 条 · 条件义务](条文补录401.lean#L275) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L75) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 39 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 40 条 · 责令事项核对](条文补录2601.lean#L54) · [第 42 条 · 罚款区间](数值规则.lean#L133) |
| [辽宁省公路条例](原文/辽宁省公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 5 条 · 条件义务](条文补录401.lean#L301) · [第 6 条 · 规划方案核对](条文补录1401.lean#L78) · [第 7 条 · 数量下限](条文补录101.lean#L351) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L300) · [10](辽宁省公路条例.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L362) · [第 12 条 · 规定要求核对](条文补录1401.lean#L91) · [第 13 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 14 条 · 全部条件](条文补录001.lean#L559) · [第 15 条 · 分句条件义务](条文补录601.lean#L313) · [第 16 条 · 条件义务](条文补录401.lean#L314) · [第 17 条 · 提前量](条文补录101.lean#L376) · [第 19 条 · 直接负责事项](条文补录801.lean#L146) · [第 20 条 · 办理管理主体](条文补录2201.lean#L220) · [第 21 条 · 义务](行为规范001.lean#L1123) · [第 22 条 · 配合职责核对](条文补录2801.lean#L182) · [第 23 条 · 立即办理](条文补录1201.lean#L208) · [第 24 条 · 分项义务](条文补录301.lean#L409) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L312) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L182) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L326) · [28](辽宁省公路条例.lean#L36) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 31 条 · 禁止行为](条文补录001.lean#L578) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L47) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 36 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [第 38 条 · 罚款区间](数值规则.lean#L146) · [第 39 条 · 任一情形](条文补录001.lean#L598) · [第 40 条 · 罚款区间](条文补录001.lean#L613) · [第 41 条 · 罚款区间](条文补录001.lean#L628) · [第 42 条 · 罚款区间](条文补录001.lean#L641) · [第 43 条 · 罚款区间](条文补录001.lean#L659) · [第 44 条 · 任一情形](条文补录001.lean#L672) · [第 45 条 · 条件义务](条文补录401.lean#L327) · [第 46 条 · 阶段义务](条文补录501.lean#L262) · [第 48 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 49 条 · 列举行为行政处分核对](条文补录3401.lean#L40) |
| [辽宁省养犬管理规定](原文/辽宁省养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805edfc479d) | 36 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L427) · [第 3 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 可选办理方式](条文补录3101.lean#L432) · [11](辽宁省养犬管理规定.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L159) · [第 15 条 · 日数余量](条文补录001.lean#L687) · [第 16 条 · 日数余量](条文补录001.lean#L701) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 18 条 · 并列义务](条文补录401.lean#L340) · [24](辽宁省养犬管理规定.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L352) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L247) |
| [辽宁省养老服务条例](原文/辽宁省养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917) | 84 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L443) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L337) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L195) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 10 条 · 条件许可行为](条文补录901.lean#L324) · [第 11 条 · 分句条件义务](条文补录601.lean#L365) · [第 12 条 · 分句条件义务](条文补录601.lean#L378) · [第 13 条 · 职责分工事项](条文补录801.lean#L191) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 16 条 · 条件下的两项禁止](条文补录601.lean#L391) · [第 17 条 · 推进职责核对](条文补录2801.lean#L208) · [第 18 条 · 并列三项任务](条文补录1101.lean#L208) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 21 条 · 许可条件与方式](条文补录2101.lean#L233) · [第 22 条 · 义务](行为规范001.lean#L1130) · [第 23 条 · 鼓励事项](条文补录1501.lean#L222) · [第 25 条 · 鼓励事项](条文补录1501.lean#L236) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 27 条 · 义务](行为规范001.lean#L1134) · [第 28 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L332) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 32 条 · 义务](行为规范001.lean#L1138) · [第 33 条 · 义务](行为规范001.lean#L1142) · [第 34 条 · 义务](行为规范001.lean#L1146) · [第 35 条 · 义务](行为规范001.lean#L1150) · [第 36 条 · 提前量](条文补录101.lean#L400) · [第 37 条 · 并列三项任务](条文补录1101.lean#L221) · [第 38 条 · 条件许可行为](条文补录901.lean#L337) · [第 39 条 · 并列两项任务](条文补录1101.lean#L234) · [第 41 条 · 支持职责核对](条文补录2801.lean#L221) · [第 42 条 · 推动职责核对](条文补录2801.lean#L234) · [第 44 条 · 健全或完善事项](条文补录1601.lean#L376) · [第 45 条 · 并列四项任务](条文补录1101.lean#L247) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 48 条 · 主体许可行为](条文补录901.lean#L350) · [第 49 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 50 条 · 义务](行为规范001.lean#L1154) · [第 51 条 · 义务](行为规范001.lean#L1158) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 55 条 · 支持事项](条文补录1501.lean#L250) · [第 56 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [57](辽宁省养老服务条例.lean#L11) · [第 58 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 59 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 60 条 · 义务](行为规范001.lean#L1162) · [第 61 条 · 政策表述与资格](条文补录1901.lean#L433) · [62](辽宁省养老服务条例.lean#L27) · [第 63 条 · 鼓励事项](条文补录1501.lean#L278) · [第 64 条 · 义务](行为规范001.lean#L1166) · [第 65 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 67 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 68 条 · 统筹职责核对](条文补录2801.lean#L247) · [第 69 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 70 条 · 并列三项任务](条文补录1101.lean#L260) · [第 71 条 · 义务](行为规范001.lean#L1170) · [第 72 条 · 义务](行为规范001.lean#L1174) · [第 73 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 74 条 · 义务](行为规范001.lean#L1178) · [第 75 条 · 义务](行为规范001.lean#L1182) · [第 76 条 · 并列行为核对](条文补录2301.lean#L68) · [第 77 条 · 阶段义务](条文补录501.lean#L288) · [第 78 条 · 禁止行为](条文补录001.lean#L726) · [第 79 条 · 罚款区间](数值规则.lean#L172) · [第 80 条 · 倍数罚款](条文补录101.lean#L412) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 82 条 · 法律法规转致](条文补录1001.lean#L273) · [第 84 条 · 施行日](条文补录001.lean#L744) |
| [辽宁省兽医管理条例](原文/辽宁省兽医管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1) | 39 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L296) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L40) · [5](辽宁省兽医管理条例.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L12) · [第 8 条 · 法律行政法规转致](条文补录1001.lean#L286) · [第 9 条 · 任一情形](条文补录001.lean#L757) · [第 10 条 · 任一情形](条文补录001.lean#L774) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 14 条 · 清单义务适用](条文补录2001.lean#L97) · [第 16 条 · 条件义务](条文补录401.lean#L366) · [17](辽宁省兽医管理条例.lean#L29) · [第 20 条 · 阶段禁止](条文补录501.lean#L301) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 25 条 · 义务](行为规范002.lean#L16) · [第 26 条 · 义务](行为规范002.lean#L20) · [第 27 条 · 办理管理主体](条文补录2201.lean#L233) · [第 28 条 · 阶段义务](条文补录501.lean#L314) · [第 29 条 · 罚款区间](条文补录001.lean#L793) · [第 30 条 · 罚款区间](条文补录001.lean#L810) · [第 31 条 · 罚款区间](数值规则.lean#L186) · [第 32 条 · 罚款区间](条文补录001.lean#L829) · [第 33 条 · 罚款区间](条文补录001.lean#L846) · [第 35 条 · 法律行政法规转致](条文补录1001.lean#L299) · [第 36 条 · 日数余量](条文补录001.lean#L863) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L325) |
| [辽宁省农业机械化促进条例](原文/辽宁省农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 职责分工事项](条文补录801.lean#L206) · [第 3 条 · 义务](行为规范002.lean#L27) · [第 4 条 · 义务](行为规范002.lean#L31) · [第 5 条 · 义务](行为规范002.lean#L35) · [第 6 条 · 鼓励事项](条文补录1501.lean#L306) · [第 7 条 · 义务](行为规范002.lean#L39) · [第 8 条 · 义务](行为规范002.lean#L43) · [第 9 条 · 义务](行为规范002.lean#L47) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 11 条 · 义务](行为规范002.lean#L51) · [第 12 条 · 县级以上职责](条文补录701.lean#L118) · [第 13 条 · 义务](行为规范002.lean#L55) · [第 14 条 · 义务](行为规范002.lean#L59) · [第 15 条 · 义务](行为规范002.lean#L63) · [第 16 条 · 并列行为核对](条文补录2301.lean#L82) · [第 17 条 · 期限余量](数值规则.lean#L199) · [第 18 条 · 义务](行为规范002.lean#L67) · [第 19 条 · 义务](行为规范002.lean#L71) · [第 20 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 21 条 · 遵守执行核对](条文补录3801.lean#L110) · [第 22 条 · 日数余量](条文补录001.lean#L878) · [第 23 条 · 分项禁止](条文补录301.lean#L459) · [第 24 条 · 分项禁止](条文补录301.lean#L478) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L130) · [第 26 条 · 条件义务](条文补录401.lean#L379) · [第 27 条 · 义务](行为规范002.lean#L75) · [第 28 条 · 义务](行为规范002.lean#L79) · [第 29 条 · 义务](行为规范002.lean#L83) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L247) · [31](辽宁省农业机械化促进条例.lean#L11) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L53) |
| [辽宁省农业资源综合管理与保护条例](原文/辽宁省农业资源综合管理与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](辽宁省农业资源综合管理与保护条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L124) · [第 4 条 · 并重原则与两端核对](条文补录7701.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L238) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 9 条 · 表彰或奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 办理管理主体](条文补录2201.lean#L246) · [第 12 条 · 直接负责事项](条文补录801.lean#L236) · [第 14 条 · 组织实施主体](条文补录2201.lean#L259) · [第 15 条 · 决定审批主体](条文补录2201.lean#L272) · [第 16 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 18 条 · 组织实施主体](条文补录2201.lean#L285) · [第 19 条 · 制定编制主体](条文补录2201.lean#L298) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 22 条 · 办理程度核对](条文补录2501.lean#L156) · [第 25 条 · 分句条件禁止](条文补录601.lean#L417) · [第 26 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 30 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L67) · [34](辽宁省农业资源综合管理与保护条例.lean#L33) · [第 36 条 · 履职行为行政处分核对](条文补录3401.lean#L54) |
| [辽宁省农业集体经济承包合同条例](原文/辽宁省农业集体经济承包合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7) | 41 | [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 7 条 · 协助职责核对](条文补录2801.lean#L260) · [9](辽宁省农业集体经济承包合同条例.lean#L11) · [第 10 条 · 条件义务](条文补录401.lean#L392) · [11](辽宁省农业集体经济承包合同条例.lean#L26) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 14 条 · 可选办理方式](条文补录3101.lean#L446) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L199) · [第 18 条 · 条件义务](条文补录401.lean#L405) · [第 21 条 · 任一情形](条文补录001.lean#L892) · [第 22 条 · 分句条件义务](条文补录601.lean#L430) · [第 23 条 · 按项核对择一事由](条文补录9301.lean#L216) · [第 24 条 · 期限余量](数值规则.lean#L213) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 26 条 · 任一情形](条文补录001.lean#L909) · [第 27 条 · 任一情形](条文补录001.lean#L927) · [第 30 条 · 条件义务](条文补录401.lean#L418) · [第 31 条 · 日数余量](条文补录001.lean#L944) · [第 32 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 33 条 · 直接负责事项](条文补录801.lean#L251) · [第 34 条 · 条件义务](条文补录401.lean#L431) · [第 35 条 · 条件许可行为](条文补录901.lean#L363) · [第 37 条 · 并列行为核对](条文补录2301.lean#L96) · [第 39 条 · 排除适用与事项核对](条文补录8501.lean#L137) |
| [辽宁省农作物种子管理条例](原文/辽宁省农作物种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53) | 44 | [第 2 条 · 地域和事项](条文补录301.lean#L497) · [第 3 条 · 职责分工事项](条文补录801.lean#L266) · [第 4 条 · 义务](行为规范002.lean#L90) · [第 5 条 · 周期办理](条文补录1201.lean#L273) · [第 6 条 · 并列三项任务](条文补录1101.lean#L273) · [第 7 条 · 禁止](行为规范002.lean#L94) · [第 8 条 · 义务](行为规范002.lean#L98) · [第 9 条 · 义务和禁令分句分别核对](条文补录10301.lean#L44) · [第 10 条 · 清单义务适用](条文补录2001.lean#L111) · [第 11 条 · 分句条件义务](条文补录601.lean#L443) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L164) · [第 14 条 · 阶段义务](条文补录501.lean#L327) · [第 15 条 · 义务](行为规范002.lean#L102) · [第 16 条 · 任一情形](条文补录001.lean#L957) · [17](辽宁省农作物种子管理条例.lean#L11) · [第 18 条 · 条件下的两项禁止](条文补录601.lean#L456) · [第 19 条 · 制定编制主体](条文补录2201.lean#L311) · [第 20 条 · 义务](行为规范002.lean#L106) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 22 条 · 义务](行为规范002.lean#L110) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [24](辽宁省农作物种子管理条例.lean#L28) · [第 25 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 26 条 · 义务](行为规范002.lean#L114) · [第 27 条 · 义务](行为规范002.lean#L118) · [第 28 条 · 义务与禁止](条文补录601.lean#L469) · [第 29 条 · 条件许可行为](条文补录901.lean#L376) · [第 30 条 · 义务](行为规范002.lean#L122) · [第 31 条 · 并列三项任务](条文补录1101.lean#L286) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 35 条 · 并列四项任务](条文补录1101.lean#L299) · [第 37 条 · 罚款区间](数值规则.lean#L226) · [第 38 条 · 罚款区间](条文补录001.lean#L975) · [第 40 条 · 法律法规转致](条文补录1001.lean#L351) · [第 44 条 · 施行日](条文补录001.lean#L988) |
| [辽宁省农村集体资产条例](原文/辽宁省农村集体资产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [8](辽宁省农村集体资产条例.lean#L11) · [第 9 条 · 主体权利行使](条文补录901.lean#L389) · [第 10 条 · 明确事项核对](条文补录3001.lean#L129) · [第 11 条 · 多项原则分项复核](条文补录5901.lean#L131) · [第 12 条 · 可选办理方式](条文补录3101.lean#L460) · [第 14 条 · 分句条件义务](条文补录601.lean#L482) · [第 15 条 · 直接负责事项](条文补录801.lean#L281) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 17 条 · 义务](行为规范001.lean#L245) · [第 18 条 · 义务](行为规范001.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L253) · [第 21 条 · 条件义务](条文补录401.lean#L444) · [第 22 条 · 义务](行为规范001.lean#L257) · [23](辽宁省农村集体资产条例.lean#L30) · [第 24 条 · 禁止](行为规范001.lean#L261) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 28 条 · 义务](行为规范001.lean#L265) |
| [辽宁省动物防疫条例](原文/辽宁省动物防疫条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072) | 51 | [4](辽宁省动物防疫条例.lean#L11) · [第 6 条 · 义务](行为规范002.lean#L129) · [第 7 条 · 义务](行为规范002.lean#L133) · [第 12 条 · 义务](行为规范002.lean#L137) · [第 13 条 · 义务](行为规范002.lean#L141) · [第 15 条 · 义务](行为规范002.lean#L145) · [第 17 条 · 任一情形](条文补录001.lean#L1001) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 21 条 · 提前量](条文补录101.lean#L426) · [第 23 条 · 义务](行为规范002.lean#L149) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 28 条 · 义务](行为规范002.lean#L153) · [第 30 条 · 义务](行为规范002.lean#L157) · [第 32 条 · 义务](行为规范002.lean#L161) · [第 33 条 · 义务](行为规范002.lean#L165) · [第 34 条 · 义务](行为规范002.lean#L169) · [36](辽宁省动物防疫条例.lean#L34) · [第 38 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 43 条 · 任一情形](条文补录001.lean#L1018) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 49 条 · 法律法规转致](条文补录1001.lean#L377) |
| [辽宁省劳动监察条例](原文/辽宁省劳动监察条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L87) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 4 条 · 义务](行为规范002.lean#L176) · [第 5 条 · 义务](行为规范002.lean#L180) · [第 6 条 · 并列三项任务](条文补录1101.lean#L312) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 8 条 · 办理管理主体](条文补录2201.lean#L324) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 10 条 · 主体许可行为](条文补录901.lean#L402) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 14 条 · 期限余量](数值规则.lean#L239) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L233) · [第 16 条 · 日数余量](条文补录001.lean#L1035) · [第 17 条 · 工作日数余量](条文补录001.lean#L1052) · [18](辽宁省劳动监察条例.lean#L11) · [第 19 条 · 列举情形之一](条文补录301.lean#L513) · [第 20 条 · 罚款区间](条文补录001.lean#L1065) · [21](辽宁省劳动监察条例.lean#L27) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L166) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L109) |
| [辽宁省医疗废物管理条例](原文/辽宁省医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3) | 21 | [3](辽宁省医疗废物管理条例.lean#L11) · [4](辽宁省医疗废物管理条例.lean#L34) · [第 5 条 · 义务](行为规范002.lean#L187) · [第 6 条 · 义务](行为规范002.lean#L191) · [第 7 条 · 义务](行为规范002.lean#L195) · [第 8 条 · 分项义务](条文补录301.lean#L532) · [第 9 条 · 义务](行为规范002.lean#L199) · [第 11 条 · 数量上限](条文补录101.lean#L440) · [第 12 条 · 数量上限](条文补录101.lean#L459) · [第 17 条 · 并列三项任务](条文补录1101.lean#L325) · [第 18 条 · 及时办理](条文补录1201.lean#L286) · [第 20 条 · 罚款区间](数值规则.lean#L252) · [第 21 条 · 施行日](条文补录001.lean#L1079) |
| [辽宁省县乡两级人民代表大会选举实施细则](原文/辽宁省县乡两级人民代表大会选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e) | 42 | [第 3 条 · 条件许可行为](条文补录901.lean#L415) · [第 6 条 · 条件义务](条文补录401.lean#L457) · [第 7 条 · 分项义务](条文补录301.lean#L552) · [第 9 条 · 决定审批主体](条文补录2201.lean#L337) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 12 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 14 条 · 数量上限](条文补录101.lean#L470) · [第 16 条 · 主体许可行为](条文补录901.lean#L428) · [第 17 条 · 年满周岁](条文补录101.lean#L481) · [第 20 条 · 主体许可行为](条文补录901.lean#L441) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 22 条 · 公示公开要求](条文补录2401.lean#L154) · [第 23 条 · 期限余量](数值规则.lean#L265) · [第 24 条 · 条件义务](条文补录401.lean#L470) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L102) · [26](辽宁省县乡两级人民代表大会选举实施细则.lean#L11) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [31](辽宁省县乡两级人民代表大会选举实施细则.lean#L32) · [第 32 条 · 决定审批主体](条文补录2201.lean#L350) · [第 33 条 · 年满周岁](条文补录101.lean#L493) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 35 条 · 条件许可行为](条文补录901.lean#L454) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L432) |
| [辽宁省县级人民代表大会常务委员会街道工作委员会工作条例](原文/辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec) | 17 | [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L75) · [第 4 条 · 分项义务](条文补录301.lean#L576) · [第 5 条 · 按项核对列明工作](条文补录9301.lean#L250) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [7](辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.lean#L11) · [第 8 条 · 条件许可行为](条文补录901.lean#L467) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L251) · [第 10 条 · 义务](行为规范002.lean#L206) · [第 11 条 · 分句条件义务](条文补录601.lean#L495) · [第 12 条 · 实际情况和需要核对](条文补录7401.lean#L176) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 14 条 · 逐年办理](条文补录1201.lean#L299) · [第 15 条 · 并列两项任务](条文补录1101.lean#L338) · [16](辽宁省县级人民代表大会常务委员会街道工作委员会工作条例.lean#L26) · [第 17 条 · 施行日](条文补录001.lean#L1092) |
| [辽宁省反家庭暴力条例](原文/辽宁省反家庭暴力条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74) | 35 | [第 2 条 · 地域和事项](条文补录301.lean#L597) · [3](辽宁省反家庭暴力条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 分项义务](条文补录301.lean#L620) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 8 条 · 义务](行为规范001.lean#L272) · [第 9 条 · 会同办理](条文补录1201.lean#L312) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 11 条 · 分句条件义务](条文补录601.lean#L508) · [第 16 条 · 组织活动](条文补录1701.lean#L142) · [第 18 条 · 列举情形之一](条文补录301.lean#L642) · [第 19 条 · 义务](行为规范001.lean#L276) · [第 21 条 · 条件义务](条文补录401.lean#L483) · [第 22 条 · 鼓励事项](条文补录1501.lean#L334) · [23](辽宁省反家庭暴力条例.lean#L37) · [第 24 条 · 及时办理](条文补录1201.lean#L325) · [第 25 条 · 鼓励事项](条文补录1501.lean#L348) · [第 28 条 · 数量上限](条文补录101.lean#L510) · [第 30 条 · 阶段义务](条文补录501.lean#L340) · [第 31 条 · 条件义务](条文补录401.lean#L496) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 33 条 · 法律法规转致](条文补录1001.lean#L403) |
| [辽宁省反走私综合治理条例](原文/辽宁省反走私综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L665) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L161) · [4](辽宁省反走私综合治理条例.lean#L11) · [第 5 条 · 及时办理](条文补录1201.lean#L338) · [第 6 条 · 加强工作](条文补录1701.lean#L155) · [7](辽宁省反走私综合治理条例.lean#L43) · [第 8 条 · 并列两项任务](条文补录1101.lean#L351) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 10 条 · 义务](行为规范002.lean#L213) · [第 11 条 · 义务](行为规范002.lean#L217) · [第 12 条 · 数量下限](条文补录101.lean#L522) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 14 条 · 义务](行为规范002.lean#L221) · [第 16 条 · 条件义务](条文补录401.lean#L509) · [第 17 条 · 法律法规转致](条文补录1001.lean#L416) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L117) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L521) · [第 22 条 · 期限余量](数值规则.lean#L278) · [第 23 条 · 法律法规转致](条文补录1001.lean#L429) · [第 24 条 · 任一情形](条文补录001.lean#L1105) |
| [辽宁省古生物化石保护条例](原文/辽宁省古生物化石保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd) | 26 | [第 4 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 5 条 · 义务](行为规范002.lean#L228) · [第 6 条 · 义务](行为规范002.lean#L232) · [8](辽宁省古生物化石保护条例.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L1122) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 11 条 · 同一记录可选事项核对](条文补录6701.lean#L267) · [第 12 条 · 阶段义务](条文补录501.lean#L353) · [第 13 条 · 期限余量](数值规则.lean#L292) · [第 14 条 · 义务](行为规范002.lean#L236) · [第 15 条 · 日数余量](条文补录001.lean#L1136) · [第 16 条 · 鼓励事项](条文补录1501.lean#L362) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 18 条 · 日数余量](条文补录001.lean#L1151) · [第 19 条 · 必经手续要求](条文补录3501.lean#L13) · [第 20 条 · 罚款区间](条文补录001.lean#L1164) · [第 21 条 · 倍数罚款](条文补录101.lean#L534) · [第 22 条 · 任一情形](条文补录001.lean#L1179) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [24](辽宁省古生物化石保护条例.lean#L30) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L330) |
| [辽宁省司法鉴定条例](原文/辽宁省司法鉴定条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882a0b3301755) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域和事项](条文补录301.lean#L681) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 并列原则核对](条文补录1401.lean#L104) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L286) · [第 9 条 · 义务](行为规范002.lean#L243) · [第 10 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 11 条 · 全部条件](条文补录001.lean#L1197) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 13 条 · 列举情形之一](条文补录301.lean#L697) · [第 14 条 · 日数余量](条文补录001.lean#L1217) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 16 条 · 任一情形](条文补录001.lean#L1232) · [第 17 条 · 分项义务](条文补录301.lean#L718) · [第 18 条 · 逐项权利核对](条文补录4301.lean#L76) · [第 19 条 · 分项义务](条文补录301.lean#L740) · [第 20 条 · 义务](行为规范002.lean#L247) · [21](辽宁省司法鉴定条例.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L452) · [第 24 条 · 义务](行为规范002.lean#L251) · [第 25 条 · 数量下限](条文补录101.lean#L550) · [第 26 条 · 列举情形之一](条文补录301.lean#L764) · [第 27 条 · 列举情形之一](条文补录301.lean#L786) · [第 28 条 · 列举情形之一](条文补录301.lean#L806) · [29](辽宁省司法鉴定条例.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L522) · [第 31 条 · 日数余量](条文补录001.lean#L1255) · [第 32 条 · 条件义务](条文补录401.lean#L535) · [第 33 条 · 数量下限](条文补录101.lean#L561) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L534) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L191) · [第 36 条 · 条件义务](条文补录401.lean#L548) · [第 37 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 38 条 · 义务](行为规范002.lean#L255) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L441) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L454) · [第 42 条 · 期限余量](数值规则.lean#L306) · [第 43 条 · 日数余量](条文补录001.lean#L1270) · [第 44 条 · 责令停止事项核对](条文补录8901.lean#L56) · [第 45 条 · 罚款区间](条文补录001.lean#L1286) · [第 46 条 · 罚款区间](条文补录001.lean#L1307) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 49 条 · 任一情形](条文补录001.lean#L1329) · [第 50 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 51 条 · 施行日](条文补录001.lean#L1348) |
| [辽宁省各级人民代表大会常务委员会规范性文件备案审查条例](原文/辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L26) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 7 条 · 按项核对办理要求](条文补录9301.lean#L284) · [第 8 条 · 日数余量](条文补录001.lean#L1361) · [第 9 条 · 期限余量](数值规则.lean#L319) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 11 条 · 书面可选程序核对](条文补录5801.lean#L10) · [12](辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [第 13 条 · 条件许可行为](条文补录901.lean#L480) · [第 14 条 · 按项核对可选方式](条文补录9301.lean#L301) · [第 15 条 · 条件授权分支核对](条文补录3701.lean#L194) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 17 条 · 选项和义务分句分别核对](条文补录10301.lean#L60) · [第 18 条 · 条件义务](条文补录401.lean#L561) · [第 20 条 · 条件授权分支核对](条文补录3701.lean#L208) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L222) · [第 22 条 · 条件义务](条文补录401.lean#L574) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 24 条 · 义务](行为规范002.lean#L262) · [第 25 条 · 并列四项任务](条文补录1101.lean#L364) · [第 26 条 · 办理程度核对](条文补录2501.lean#L169) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 28 条 · 阶段义务](条文补录501.lean#L366) · [29](辽宁省各级人民代表大会常务委员会规范性文件备案审查条例.lean#L28) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L474) |
| [辽宁省固体废物污染环境防治条例](原文/辽宁省固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 7 条 · 义务](行为规范002.lean#L269) · [第 8 条 · 并列三项任务](条文补录1101.lean#L377) · [第 9 条 · 开展活动](条文补录1701.lean#L168) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L376) · [第 12 条 · 义务](行为规范002.lean#L273) · [13](辽宁省固体废物污染环境防治条例.lean#L11) · [第 14 条 · 义务](行为规范002.lean#L277) · [第 15 条 · 分句条件义务](条文补录601.lean#L547) · [第 16 条 · 分句条件义务](条文补录601.lean#L560) · [第 17 条 · 如实提供](条文补录1201.lean#L364) · [第 18 条 · 义务](行为规范002.lean#L281) · [第 19 条 · 义务](行为规范002.lean#L285) · [第 20 条 · 义务](行为规范002.lean#L289) · [第 21 条 · 义务](行为规范002.lean#L293) · [第 22 条 · 条件许可行为](条文补录901.lean#L493) · [第 23 条 · 分句条件义务](条文补录601.lean#L573) · [第 24 条 · 制定文件](条文补录1601.lean#L480) · [第 25 条 · 义务](行为规范002.lean#L297) · [第 26 条 · 直接负责事项](条文补录801.lean#L311) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 28 条 · 规划方案核对](条文补录1401.lean#L117) · [第 29 条 · 加强工作](条文补录1701.lean#L181) · [第 30 条 · 推动职责核对](条文补录2801.lean#L299) · [第 31 条 · 并列行为核对](条文补录2301.lean#L110) · [第 32 条 · 并列四项任务](条文补录1101.lean#L390) · [第 33 条 · 并列三项任务](条文补录1101.lean#L403) · [第 34 条 · 义务与禁止](条文补录601.lean#L586) · [第 35 条 · 义务](行为规范002.lean#L301) · [第 36 条 · 义务](行为规范002.lean#L305) · [第 37 条 · 会同办理](条文补录1201.lean#L377) · [第 38 条 · 分句条件义务](条文补录601.lean#L599) · [第 39 条 · 行动优先性核对](条文补录2501.lean#L182) · [第 40 条 · 可选行为记录](条文补录9901.lean#L183) · [第 41 条 · 义务](行为规范002.lean#L309) · [第 43 条 · 鼓励事项](条文补录1501.lean#L390) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L493) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L390) · [第 48 条 · 组织活动](条文补录1701.lean#L194) · [第 49 条 · 职责分工事项](条文补录801.lean#L326) · [第 50 条 · 条件义务](条文补录401.lean#L587) · [51](辽宁省固体废物污染环境防治条例.lean#L25) · [第 52 条 · 行动与明示依据核对](条文补录2501.lean#L195) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 54 条 · 义务](行为规范002.lean#L313) · [第 55 条 · 义务](行为规范002.lean#L317) · [第 56 条 · 义务](行为规范002.lean#L321) · [第 57 条 · 依指定依据办理](条文补录1201.lean#L403) · [第 58 条 · 义务](行为规范002.lean#L325) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 60 条 · 标准规范核对](条文补录1401.lean#L130) · [第 61 条 · 条件义务](条文补录401.lean#L600) · [第 62 条 · 义务](行为规范002.lean#L329) · [第 63 条 · 处分对象与直接责任核对](条文补录8701.lean#L91) · [第 64 条 · 罚款区间](条文补录001.lean#L1381) · [第 65 条 · 罚款区间](数值规则.lean#L333) · [第 66 条 · 法律法规转致](条文补录1001.lean#L442) · [第 67 条 · 施行日](条文补录001.lean#L1394) |
| [辽宁省国家工作人员宪法宣誓组织办法](原文/辽宁省国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1) | 12 | [2](辽宁省国家工作人员宪法宣誓组织办法.lean#L11) · [4](辽宁省国家工作人员宪法宣誓组织办法.lean#L37) · [6](辽宁省国家工作人员宪法宣誓组织办法.lean#L65) · [第 8 条 · 组织实施主体](条文补录2201.lean#L363) · [9](辽宁省国家工作人员宪法宣誓组织办法.lean#L83) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L71) |
| [辽宁省地下水资源保护条例](原文/辽宁省地下水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 5 条 · 适应关系核对](条文补录2701.lean#L103) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 8 条 · 义务](行为规范002.lean#L336) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 10 条 · 义务](行为规范002.lean#L340) · [第 11 条 · 立即办理](条文补录1201.lean#L416) · [第 12 条 · 并列行为核对](条文补录2301.lean#L124) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 14 条 · 条件禁止](条文补录401.lean#L613) · [第 15 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 16 条 · 并列时效核对](条文补录2301.lean#L138) · [第 17 条 · 任一情形](条文补录001.lean#L1407) · [第 18 条 · 义务与禁止](条文补录601.lean#L612) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L429) · [第 20 条 · 禁止](行为规范002.lean#L344) · [第 21 条 · 义务](行为规范002.lean#L348) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 23 条 · 条件义务](条文补录401.lean#L626) · [第 25 条 · 罚款区间](条文补录001.lean#L1425) · [26](辽宁省地下水资源保护条例.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L1438) · [第 28 条 · 任一情形](条文补录001.lean#L1451) · [29](辽宁省地下水资源保护条例.lean#L26) · [第 30 条 · 罚款区间](数值规则.lean#L346) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L68) |
| [辽宁省地名管理条例](原文/辽宁省地名管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [第 3 条 · 职责分工事项](条文补录801.lean#L341) · [第 6 条 · 义务](行为规范002.lean#L355) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 10 条 · 制定编制主体](条文补录2201.lean#L376) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [17](辽宁省地名管理条例.lean#L11) · [第 18 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 19 条 · 直接负责事项](条文补录801.lean#L356) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [24](辽宁省地名管理条例.lean#L30) · [第 25 条 · 办理管理主体](条文补录2201.lean#L389) · [第 27 条 · 任一情形](条文补录001.lean#L1466) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) |
| [辽宁省地方储备粮管理条例](原文/辽宁省地方储备粮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 批准或同意等前提](条文补录501.lean#L379) · [第 4 条 · 并列义务](条文补录401.lean#L639) · [第 5 条 · 义务](行为规范002.lean#L362) · [6](辽宁省地方储备粮管理条例.lean#L11) · [第 7 条 · 义务](行为规范002.lean#L366) · [第 8 条 · 数量下限](条文补录101.lean#L574) · [第 9 条 · 义务](行为规范002.lean#L370) · [第 10 条 · 数量上限](条文补录101.lean#L588) · [第 11 条 · 并列两项任务](条文补录1101.lean#L416) · [第 12 条 · 义务](行为规范002.lean#L374) · [13](辽宁省地方储备粮管理条例.lean#L31) · [第 14 条 · 义务](行为规范002.lean#L378) · [第 15 条 · 义务](行为规范002.lean#L382) · [第 16 条 · 分句条件义务](条文补录601.lean#L625) · [第 18 条 · 罚款区间](数值规则.lean#L359) · [第 19 条 · 罚款区间](条文补录001.lean#L1482) · [第 20 条 · 倍数罚款](条文补录101.lean#L601) · [第 21 条 · 施行日](条文补录001.lean#L1504) |
| [辽宁省地质环境保护条例](原文/辽宁省地质环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ff8f0507480) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L481) · [第 3 条 · 职责分工事项](条文补录801.lean#L371) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L191) · [第 5 条 · 义务](行为规范002.lean#L389) · [第 6 条 · 义务](行为规范002.lean#L393) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [8](辽宁省地质环境保护条例.lean#L11) · [第 9 条 · 义务](行为规范002.lean#L397) · [第 10 条 · 规定要求核对](条文补录1401.lean#L143) · [第 11 条 · 禁止](行为规范002.lean#L401) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 13 条 · 办理管理主体](条文补录2201.lean#L402) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L208) · [第 15 条 · 标准规范核对](条文补录1401.lean#L156) · [第 16 条 · 义务](行为规范002.lean#L405) · [第 17 条 · 分项义务](条文补录301.lean#L828) · [第 18 条 · 义务](行为规范002.lean#L409) · [第 19 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 20 条 · 并列原则分项复核](条文补录5901.lean#L206) · [21](辽宁省地质环境保护条例.lean#L37) · [第 22 条 · 条件义务](条文补录401.lean#L652) · [第 23 条 · 禁止](行为规范002.lean#L413) · [第 24 条 · 任一情形](条文补录001.lean#L1517) · [第 25 条 · 罚款区间](条文补录001.lean#L1532) · [第 26 条 · 罚款区间](数值规则.lean#L377) · [第 27 条 · 罚款区间](条文补录001.lean#L1545) · [第 28 条 · 列举行为行政处分核对](条文补录3401.lean#L82) |
| [辽宁省城市供热条例](原文/辽宁省城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 地域和事项](条文补录301.lean#L850) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 5 条 · 鼓励事项](条文补录1501.lean#L432) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 7 条 · 义务](行为规范002.lean#L420) · [第 8 条 · 分句条件义务](条文补录601.lean#L638) · [第 9 条 · 义务](行为规范002.lean#L424) · [第 10 条 · 并列行为核对](条文补录2301.lean#L152) · [第 11 条 · 标准规范核对](条文补录1401.lean#L182) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 13 条 · 阶段义务](条文补录501.lean#L392) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L162) · [第 15 条 · 分项义务](条文补录301.lean#L866) · [第 16 条 · 期限余量](数值规则.lean#L390) · [第 17 条 · 义务](行为规范002.lean#L428) · [第 18 条 · 义务和禁令分句分别核对](条文补录10301.lean#L76) · [第 20 条 · 阶段义务](条文补录501.lean#L405) · [第 21 条 · 禁止行为](条文补录001.lean#L1558) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 23 条 · 条件义务](条文补录401.lean#L665) · [第 24 条 · 数量下限](条文补录101.lean#L615) · [第 25 条 · 条件义务](条文补录401.lean#L678) · [第 26 条 · 分项禁止](条文补录301.lean#L894) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L506) · [第 28 条 · 普遍禁止](条文补录701.lean#L170) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 30 条 · 义务](行为规范002.lean#L432) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L651) · [第 32 条 · 普遍禁止](条文补录701.lean#L183) · [第 35 条 · 层级履行核对](条文补录4701.lean#L43) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L664) · [第 37 条 · 分项义务](条文补录301.lean#L916) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 39 条 · 日数余量](条文补录001.lean#L1577) · [第 40 条 · 义务](行为规范002.lean#L436) · [第 41 条 · 列举情形之一](条文补录301.lean#L936) · [42](辽宁省城市供热条例.lean#L11) · [43](辽宁省城市供热条例.lean#L44) · [第 44 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 45 条 · 限期指令核对](条文补录2601.lean#L68) · [第 47 条 · 列举行为处分核对](条文补录3401.lean#L96) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) |
| [辽宁省城市更新条例](原文/辽宁省城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 并列五项任务](条文补录1101.lean#L429) · [第 6 条 · 义务](行为规范002.lean#L443) · [第 7 条 · 编制文件](条文补录1601.lean#L532) · [第 8 条 · 并列两项任务](条文补录1101.lean#L442) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L545) · [第 10 条 · 会同办理](条文补录1201.lean#L442) · [第 11 条 · 清单义务适用](条文补录2001.lean#L125) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 13 条 · 并列三项任务](条文补录1101.lean#L455) · [第 14 条 · 并列三项任务](条文补录1101.lean#L468) · [第 15 条 · 分句条件义务](条文补录601.lean#L677) · [第 16 条 · 层级履行核对](条文补录4701.lean#L58) · [17](辽宁省城市更新条例.lean#L11) · [第 18 条 · 会同办理](条文补录1201.lean#L455) · [第 19 条 · 推进职责核对](条文补录2801.lean#L312) · [第 20 条 · 义务](行为规范002.lean#L447) · [第 21 条 · 并列行为核对](条文补录2301.lean#L166) · [第 22 条 · 规划方案核对](条文补录1401.lean#L195) · [第 24 条 · 并列两项任务](条文补录1101.lean#L481) · [第 25 条 · 并列两项任务](条文补录1101.lean#L494) · [26](辽宁省城市更新条例.lean#L34) · [第 27 条 · 法律法规转致](条文补录1001.lean#L494) · [第 28 条 · 施行日](条文补录001.lean#L1590) |
| [辽宁省城镇燃气管理条例](原文/辽宁省城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L196) · [4](辽宁省城镇燃气管理条例.lean#L11) · [第 5 条 · 义务](行为规范002.lean#L454) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 7 条 · 并列原则核对](条文补录1401.lean#L208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L475) · [第 9 条 · 组织开展活动](条文补录1701.lean#L207) · [第 10 条 · 义务](行为规范002.lean#L458) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L390) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L207) · [第 13 条 · 义务](行为规范002.lean#L462) · [第 14 条 · 及时办理](条文补录1201.lean#L468) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 17 条 · 义务](行为规范002.lean#L466) · [第 18 条 · 义务](行为规范002.lean#L470) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [第 22 条 · 阶段义务](条文补录501.lean#L418) · [第 23 条 · 义务](行为规范002.lean#L474) · [第 24 条 · 提前量](条文补录101.lean#L628) · [第 25 条 · 义务](行为规范002.lean#L478) · [第 26 条 · 义务](行为规范002.lean#L482) · [第 27 条 · 义务](行为规范002.lean#L486) · [第 28 条 · 分项义务](条文补录301.lean#L959) · [29](辽宁省城镇燃气管理条例.lean#L37) · [第 30 条 · 义务](行为规范002.lean#L490) · [第 31 条 · 在字限定与同案行为核对](条文补录8101.lean#L86) · [第 32 条 · 义务](行为规范002.lean#L494) · [第 33 条 · 并列义务](条文补录401.lean#L691) · [第 35 条 · 义务](行为规范002.lean#L498) · [第 36 条 · 分项禁止](条文补录301.lean#L985) · [第 38 条 · 并列义务](条文补录401.lean#L704) · [第 39 条 · 普遍禁止](条文补录701.lean#L209) · [第 40 条 · 期限余量](数值规则.lean#L404) · [第 41 条 · 义务](行为规范002.lean#L502) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 43 条 · 义务](行为规范002.lean#L506) · [第 44 条 · 阶段义务](条文补录501.lean#L431) · [第 45 条 · 分句条件义务](条文补录601.lean#L690) · [第 46 条 · 条件义务](条文补录401.lean#L717) · [第 47 条 · 规划方案核对](条文补录1401.lean#L221) · [第 48 条 · 义务](行为规范002.lean#L510) · [第 49 条 · 立即办理](条文补录1201.lean#L481) · [第 50 条 · 条件义务](条文补录401.lean#L730) · [第 51 条 · 分句条件义务](条文补录601.lean#L703) · [第 52 条 · 义务](行为规范002.lean#L514) · [第 53 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 54 条 · 条件义务](条文补录401.lean#L743) · [第 55 条 · 罚款区间](条文补录001.lean#L1603) · [第 56 条 · 罚款上限](条文补录101.lean#L640) · [第 57 条 · 法律法规转致](条文补录1001.lean#L507) · [第 58 条 · 参照执行与事项核对](条文补录8501.lean#L151) |
| [辽宁省城镇绿化条例](原文/辽宁省城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L571) · [第 4 条 · 直接负责事项](条文补录801.lean#L401) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 6 条 · 主体许可行为](条文补录901.lean#L506) · [第 7 条 · 义务](行为规范002.lean#L521) · [第 8 条 · 义务](行为规范002.lean#L525) · [第 9 条 · 并列义务](条文补录401.lean#L756) · [第 10 条 · 会同办理](条文补录1201.lean#L494) · [第 11 条 · 分句条件义务](条文补录601.lean#L716) · [第 12 条 · 条件义务](条文补录401.lean#L769) · [第 13 条 · 比例下限](条文补录101.lean#L657) · [第 14 条 · 数量下限](条文补录101.lean#L670) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L507) · [第 17 条 · 阶段义务](条文补录501.lean#L444) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 19 条 · 期限余量](数值规则.lean#L418) · [第 20 条 · 规定要求核对](条文补录1401.lean#L234) · [第 21 条 · 义务](行为规范002.lean#L529) · [第 22 条 · 办理程度核对](条文补录2501.lean#L234) · [第 23 条 · 标准规范核对](条文补录1401.lean#L247) · [第 24 条 · 列举前两项分别核对](条文补录6101.lean#L113) · [第 25 条 · 义务](行为规范002.lean#L533) · [第 26 条 · 禁止](行为规范002.lean#L537) · [第 27 条 · 禁止](行为规范002.lean#L541) · [第 28 条 · 标准规范核对](条文补录1401.lean#L260) · [第 29 条 · 禁止](行为规范002.lean#L545) · [第 30 条 · 会同办理](条文补录1201.lean#L520) · [第 31 条 · 条件义务](条文补录401.lean#L782) · [32](辽宁省城镇绿化条例.lean#L11) · [第 33 条 · 并列行为核对](条文补录2301.lean#L180) · [第 34 条 · 义务](行为规范002.lean#L549) · [第 35 条 · 向字限定与同案行为核对](条文补录8101.lean#L101) · [第 36 条 · 禁止行为](条文补录001.lean#L1622) · [第 37 条 · 加强工作](条文补录1701.lean#L220) · [第 38 条 · 义务](行为规范002.lean#L553) · [第 39 条 · 限期指令核对](条文补录2601.lean#L82) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 42 条 · 倍数罚款](条文补录101.lean#L690) · [第 43 条 · 分句条件义务](条文补录601.lean#L729) · [第 44 条 · 任一情形](条文补录001.lean#L1643) · [第 45 条 · 任一情形](条文补录001.lean#L1661) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L40) |
| [辽宁省基层群众性自治组织工作清单管理规定](原文/辽宁省基层群众性自治组织工作清单管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01845a220a81049e) | 11 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [2](辽宁省基层群众性自治组织工作清单管理规定.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L416) · [第 4 条 · 义务](行为规范002.lean#L560) · [第 5 条 · 同案两步履行核对](条文补录6001.lean#L145) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 7 条 · 禁止行为](条文补录001.lean#L1678) · [第 8 条 · 禁止行为](条文补录001.lean#L1695) · [第 9 条 · 组织实施主体](条文补录2201.lean#L415) · [第 10 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 11 条 · 施行日](条文补录001.lean#L1713) |
| [辽宁省大伙房水库输水工程保护条例](原文/辽宁省大伙房水库输水工程保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L179) · [第 4 条 · 直接负责事项](条文补录801.lean#L431) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 义务](行为规范002.lean#L567) · [第 7 条 · 义务](行为规范002.lean#L571) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 9 条 · 义务](行为规范002.lean#L575) · [第 10 条 · 制定编制主体](条文补录2201.lean#L428) · [第 11 条 · 制定编制主体](条文补录2201.lean#L441) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [16](辽宁省大伙房水库输水工程保护条例.lean#L11) · [18](辽宁省大伙房水库输水工程保护条例.lean#L26) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L742) · [第 21 条 · 义务](行为规范002.lean#L579) · [第 22 条 · 义务](行为规范002.lean#L583) · [第 24 条 · 义务](行为规范002.lean#L587) · [第 25 条 · 办理管理主体](条文补录2201.lean#L454) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 28 条 · 义务](行为规范002.lean#L591) · [第 29 条 · 制定编制主体](条文补录2201.lean#L467) · [第 30 条 · 罚款区间](数值规则.lean#L432) · [第 32 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L546) |
| [辽宁省大伙房饮用水水源保护条例](原文/辽宁省大伙房饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L446) · [第 5 条 · 加强工作](条文补录1701.lean#L233) · [第 6 条 · 决定审批主体](条文补录2201.lean#L480) · [第 7 条 · 普遍禁止](条文补录701.lean#L222) · [11](辽宁省大伙房饮用水水源保护条例.lean#L11) · [12](辽宁省大伙房饮用水水源保护条例.lean#L30) · [第 13 条 · 加强工作](条文补录1701.lean#L246) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 16 条 · 制定编制主体](条文补录2201.lean#L493) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L755) · [第 18 条 · 义务](行为规范001.lean#L283) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L768) · [第 20 条 · 义务](行为规范001.lean#L287) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 23 条 · 编制文件](条文补录1601.lean#L584) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L781) · [第 25 条 · 分句条件义务](条文补录601.lean#L794) · [第 26 条 · 责令事项核对](条文补录2601.lean#L96) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L193) |
| [辽宁省大数据发展条例](原文/辽宁省大数据发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95) | 54 | [第 2 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 3 条 · 建立或设立事项](条文补录1601.lean#L597) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 5 条 · 规定要求核对](条文补录1401.lean#L273) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 11 条 · 义务](行为规范002.lean#L598) · [第 12 条 · 义务](行为规范002.lean#L602) · [第 13 条 · 会同办理](条文补录1201.lean#L533) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L101) · [第 15 条 · 分项义务](条文补录301.lean#L1014) · [第 16 条 · 义务](行为规范002.lean#L606) · [第 17 条 · 义务](行为规范002.lean#L610) · [18](辽宁省大数据发展条例.lean#L11) · [第 19 条 · 义务](行为规范002.lean#L614) · [第 20 条 · 义务](行为规范002.lean#L618) · [第 21 条 · 组织职责核对](条文补录2801.lean#L325) · [第 22 条 · 义务](行为规范002.lean#L622) · [第 23 条 · 义务](行为规范002.lean#L626) · [第 24 条 · 义务](行为规范002.lean#L630) · [第 25 条 · 义务](行为规范002.lean#L634) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L338) · [第 27 条 · 义务](行为规范002.lean#L638) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L272) · [第 32 条 · 条件义务](条文补录401.lean#L795) · [第 33 条 · 条件许可行为](条文补录901.lean#L519) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L139) · [第 36 条 · 并列三项任务](条文补录1101.lean#L507) · [第 37 条 · 义务](行为规范002.lean#L642) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L101) · [第 39 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 41 条 · 并列两项任务](条文补录1101.lean#L520) · [第 42 条 · 并列两项任务](条文补录1101.lean#L533) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L351) · [第 44 条 · 加强工作](条文补录1701.lean#L259) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L623) · [第 46 条 · 义务](行为规范002.lean#L646) · [第 47 条 · 办理依据核对](条文补录3801.lean#L152) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L207) · [第 50 条 · 罚款区间](条文补录001.lean#L1726) · [第 51 条 · 罚款区间](数值规则.lean#L453) · [53](辽宁省大数据发展条例.lean#L40) · [第 54 条 · 施行日](条文补录001.lean#L1739) |
| [辽宁省大气污染防治条例](原文/辽宁省大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和事项](条文补录301.lean#L1033) · [第 4 条 · 对字限定与同案行为核对](条文补录8101.lean#L116) · [第 6 条 · 制定编制主体](条文补录2201.lean#L506) · [第 7 条 · 并列三项任务](条文补录1101.lean#L546) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L298) · [第 9 条 · 义务](行为规范002.lean#L653) · [第 10 条 · 阶段义务](条文补录501.lean#L457) · [第 11 条 · 周期办理](条文补录1201.lean#L546) · [第 12 条 · 义务](行为规范002.lean#L657) · [第 13 条 · 条件禁止](条文补录401.lean#L808) · [第 14 条 · 标准规范核对](条文补录1401.lean#L286) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 18 条 · 可选办理方式](条文补录3101.lean#L488) · [第 19 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 20 条 · 义务](行为规范002.lean#L661) · [第 21 条 · 条件许可行为](条文补录901.lean#L532) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 义务](行为规范002.lean#L665) · [第 24 条 · 义务](行为规范002.lean#L669) · [第 25 条 · 义务](行为规范002.lean#L673) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L324) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 29 条 · 制定文件](条文补录1601.lean#L636) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L559) · [31](辽宁省大气污染防治条例.lean#L11) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L192) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L649) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 37 条 · 清单义务适用](条文补录2001.lean#L153) · [第 38 条 · 主体许可行为](条文补录901.lean#L545) · [第 39 条 · 标准规范核对](条文补录1401.lean#L299) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 41 条 · 并列行为核对](条文补录2301.lean#L194) · [第 43 条 · 清单义务适用](条文补录2001.lean#L167) · [第 44 条 · 分句条件义务](条文补录601.lean#L807) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 46 条 · 清单义务适用](条文补录2001.lean#L181) · [第 47 条 · 清单义务适用](条文补录2001.lean#L195) · [第 48 条 · 制定文件](条文补录1601.lean#L662) · [49](辽宁省大气污染防治条例.lean#L41) · [第 50 条 · 加强工作](条文补录1701.lean#L272) · [第 51 条 · 并列行为核对](条文补录2301.lean#L208) · [第 52 条 · 周期办理](条文补录1201.lean#L572) · [第 53 条 · 条件义务](条文补录401.lean#L821) · [第 54 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 55 条 · 并列义务](条文补录401.lean#L834) · [第 56 条 · 并列义务](条文补录401.lean#L847) · [第 58 条 · 限期指令核对](条文补录2601.lean#L110) · [第 59 条 · 限期指令核对](条文补录2601.lean#L124) · [第 60 条 · 限期指令核对](条文补录2601.lean#L138) · [第 61 条 · 限期指令核对](条文补录2601.lean#L152) · [第 62 条 · 限期指令核对](条文补录2601.lean#L166) · [第 64 条 · 任一情形](条文补录001.lean#L1752) · [第 65 条 · 法律法规转致](条文补录1001.lean#L572) · [第 66 条 · 义务](行为规范002.lean#L677) |
| [辽宁省失业保险条例](原文/辽宁省失业保险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 8 条 · 义务](行为规范002.lean#L684) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 12 条 · 单类引用要求核对](条文补录5201.lean#L207) · [第 13 条 · 制定编制主体](条文补录2201.lean#L519) · [第 15 条 · 任一情形](条文补录001.lean#L1774) · [第 16 条 · 期限余量](数值规则.lean#L466) · [第 17 条 · 数量上限](条文补录101.lean#L704) · [第 21 条 · 制定编制主体](条文补录2201.lean#L532) · [第 23 条 · 数量上限](条文补录101.lean#L716) · [24](辽宁省失业保险条例.lean#L11) · [25](辽宁省失业保险条例.lean#L28) · [第 26 条 · 办理管理主体](条文补录2201.lean#L545) |
| [辽宁省奖励和保护见义勇为人员条例](原文/辽宁省奖励和保护见义勇为人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 3 条 · 参照执行与事项核对](条文补录8501.lean#L193) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 5 条 · 及时办理](条文补录1201.lean#L585) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L502) · [第 7 条 · 任一情形](条文补录001.lean#L1794) · [第 8 条 · 数量上限](条文补录101.lean#L727) · [第 9 条 · 期限余量](数值规则.lean#L481) · [第 10 条 · 工作日数余量](条文补录001.lean#L1812) · [第 11 条 · 工作日数余量](条文补录001.lean#L1827) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L131) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 15 条 · 条件义务](条文补录401.lean#L860) · [第 17 条 · 及时办理](条文补录1201.lean#L598) · [第 19 条 · 分句条件义务](条文补录601.lean#L820) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 21 条 · 行动优先性核对](条文补录2501.lean#L247) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L106) · [第 24 条 · 行动优先性核对](条文补录2501.lean#L260) · [第 25 条 · 分句条件义务](条文补录601.lean#L833) · [第 26 条 · 条件义务](条文补录401.lean#L873) · [第 27 条 · 条件义务](条文补录401.lean#L886) · [28](辽宁省奖励和保护见义勇为人员条例.lean#L11) · [第 30 条 · 并列行为核对](条文补录2301.lean#L222) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [32](辽宁省奖励和保护见义勇为人员条例.lean#L25) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L585) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L624) |
| [辽宁省娱乐饮食服务场所治安管理条例](原文/辽宁省娱乐饮食服务场所治安管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3) | 19 | [第 4 条 · 日数余量](条文补录001.lean#L1841) · [5](辽宁省娱乐饮食服务场所治安管理条例.lean#L11) · [第 7 条 · 分句条件禁止](条文补录601.lean#L846) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 9 条 · 两项禁止](条文补录601.lean#L859) · [第 12 条 · 同版引条前件](条文补录10201.lean#L12) · [第 13 条 · 罚款区间](数值规则.lean#L496) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L637) |
| [辽宁省学前教育条例](原文/辽宁省学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [第 2 条 · 地域和事项](条文补录301.lean#L1049) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L688) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L251) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 7 条 · 分句条件义务](条文补录601.lean#L872) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L885) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 分句条件义务](条文补录601.lean#L898) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L364) · [12](辽宁省学前教育条例.lean#L11) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L470) · [第 14 条 · 条件义务](条文补录401.lean#L899) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L96) · [第 19 条 · 社会公开](条文补录1201.lean#L611) · [第 20 条 · 会同办理事项与权限核对](条文补录9801.lean#L156) · [第 21 条 · 并列义务](条文补录401.lean#L912) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 24 条 · 为字限定与同案行为核对](条文补录8101.lean#L146) · [第 25 条 · 禁止行为](条文补录001.lean#L1855) · [第 26 条 · 禁止行为](条文补录001.lean#L1874) · [第 27 条 · 数量下限](条文补录101.lean#L740) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 30 条 · 鼓励事项](条文补录1501.lean#L446) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L701) · [第 33 条 · 义务和义务分句分别核对](条文补录10301.lean#L92) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 35 条 · 主体许可行为](条文补录901.lean#L558) · [第 37 条 · 并列五项任务](条文补录1101.lean#L559) · [第 38 条 · 健全或完善事项](条文补录1601.lean#L714) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 40 条 · 义务](行为规范002.lean#L691) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L237) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 44 条 · 责令限期改正事项核对](条文补录8901.lean#L86) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L650) · [第 47 条 · 列举行为行政处分核对](条文补录3401.lean#L110) · [第 48 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [49](辽宁省学前教育条例.lean#L34) · [第 50 条 · 施行日](条文补录001.lean#L1893) |
| [辽宁省学校安全条例](原文/辽宁省学校安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 地域和事项](条文补录301.lean#L1066) · [第 4 条 · 并列行动分别核对](条文补录6001.lean#L160) · [第 5 条 · 直接负责事项](条文补录801.lean#L461) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L161) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 10 条 · 规定要求核对](条文补录1401.lean#L312) · [第 11 条 · 周期办理](条文补录1201.lean#L624) · [第 12 条 · 义务](行为规范002.lean#L698) · [第 13 条 · 义务](行为规范002.lean#L702) · [第 14 条 · 义务](行为规范002.lean#L706) · [第 15 条 · 及时办理](条文补录1201.lean#L637) · [第 16 条 · 义务](行为规范002.lean#L710) · [第 17 条 · 义务](行为规范002.lean#L714) · [第 18 条 · 标准规范核对](条文补录1401.lean#L325) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L108) · [第 21 条 · 禁止](行为规范002.lean#L718) · [第 22 条 · 义务](行为规范002.lean#L722) · [第 23 条 · 义务](行为规范002.lean#L726) · [第 25 条 · 义务](行为规范002.lean#L730) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 28 条 · 义务](行为规范002.lean#L734) · [29](辽宁省学校安全条例.lean#L11) · [第 30 条 · 数量下限](条文补录101.lean#L753) · [31](辽宁省学校安全条例.lean#L37) · [第 32 条 · 义务](行为规范002.lean#L738) · [第 33 条 · 立即办理](条文补录1201.lean#L650) · [第 34 条 · 分句条件义务](条文补录601.lean#L911) · [第 35 条 · 分句条件义务](条文补录601.lean#L924) · [第 36 条 · 期限余量](数值规则.lean#L512) · [第 38 条 · 责令事项核对](条文补录2601.lean#L180) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L663) · [第 42 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 43 条 · 履职行为行政处分核对](条文补录3401.lean#L124) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L207) |
| [辽宁省安全生产条例](原文/辽宁省安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域及另有规定](条文补录301.lean#L1082) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L389) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 9 条 · 义务](行为规范002.lean#L745) · [第 10 条 · 并列行为核对](条文补录2301.lean#L236) · [第 11 条 · 并列两项任务](条文补录1101.lean#L572) · [第 13 条 · 分句条件禁止](条文补录601.lean#L937) · [第 14 条 · 义务](行为规范002.lean#L749) · [第 15 条 · 义务与禁止](条文补录601.lean#L950) · [第 16 条 · 分句条件义务](条文补录601.lean#L963) · [第 18 条 · 分项义务](条文补录301.lean#L1100) · [第 19 条 · 义务](行为规范002.lean#L753) · [第 20 条 · 义务](行为规范002.lean#L757) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L663) · [第 25 条 · 并列三项任务](条文补录1101.lean#L585) · [第 26 条 · 及时办理](条文补录1201.lean#L676) · [第 30 条 · 义务](行为规范002.lean#L761) · [第 31 条 · 分句条件义务](条文补录601.lean#L976) · [第 32 条 · 清单义务适用](条文补录2001.lean#L209) · [第 34 条 · 义务](行为规范002.lean#L765) · [第 35 条 · 分项义务](条文补录301.lean#L1125) · [第 37 条 · 义务](行为规范002.lean#L769) · [38](辽宁省安全生产条例.lean#L11) · [第 39 条 · 分项义务](条文补录301.lean#L1148) · [第 40 条 · 分项义务](条文补录301.lean#L1170) · [第 41 条 · 义务](行为规范002.lean#L773) · [第 44 条 · 禁止](行为规范002.lean#L777) · [45](辽宁省安全生产条例.lean#L33) · [第 46 条 · 并列两项任务](条文补录1101.lean#L598) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L727) · [第 48 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 49 条 · 及时办理](条文补录1201.lean#L689) · [第 51 条 · 组织职责核对](条文补录2801.lean#L377) · [第 52 条 · 义务](行为规范002.lean#L781) · [第 53 条 · 义务](行为规范002.lean#L785) · [第 55 条 · 阶段义务](条文补录501.lean#L483) · [第 56 条 · 并列行动分别核对](条文补录6001.lean#L175) · [第 57 条 · 主体许可行为](条文补录901.lean#L571) · [第 58 条 · 分句条件义务](条文补录601.lean#L989) · [第 59 条 · 并列义务](条文补录401.lean#L925) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 61 条 · 罚款区间](数值规则.lean#L525) · [第 62 条 · 罚款区间](条文补录001.lean#L1906) · [第 63 条 · 另有规定转致核对](条文补录3301.lean#L54) |
| [辽宁省宗教事务条例](原文/辽宁省宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1fe96b7364be) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 地域和事项](条文补录301.lean#L1192) · [第 3 条 · 两项禁止](条文补录601.lean#L1015) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L412) · [第 8 条 · 义务](行为规范002.lean#L792) · [第 9 条 · 义务](行为规范002.lean#L796) · [第 10 条 · 义务](行为规范002.lean#L800) · [第 11 条 · 义务](行为规范002.lean#L804) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 13 条 · 数量上限](条文补录101.lean#L764) · [第 14 条 · 数量上限](条文补录101.lean#L775) · [第 15 条 · 期限余量](数值规则.lean#L540) · [第 16 条 · 条件义务](条文补录401.lean#L938) · [第 17 条 · 列举情形之一](条文补录301.lean#L1208) · [第 18 条 · 规定要求核对](条文补录1401.lean#L338) · [第 19 条 · 条件义务](条文补录401.lean#L951) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L190) · [21](辽宁省宗教事务条例.lean#L11) · [第 22 条 · 制定文件](条文补录1601.lean#L740) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L753) · [第 24 条 · 条件许可行为](条文补录901.lean#L584) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 26 条 · 登记备案要求](条文补录2401.lean#L167) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L205) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 30 条 · 加强工作](条文补录1701.lean#L285) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 32 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L124) · [第 33 条 · 主体许可行为](条文补录901.lean#L597) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 35 条 · 条件义务](条文补录401.lean#L964) · [36](辽宁省宗教事务条例.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 38 条 · 施行日](条文补录001.lean#L1921) |
| [辽宁省实施《中华人民共和国体育法》若干规定](原文/辽宁省实施《中华人民共和国体育法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L1229) · [3](辽宁省实施《中华人民共和国体育法》若干规定.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L294) · [第 5 条 · 并列义务](条文补录401.lean#L990) · [第 6 条 · 义务](行为规范001.lean#L298) · [第 7 条 · 原则适用核对](条文补录3801.lean#L166) · [第 8 条 · 政策表述与资格](条文补录1901.lean#L531) · [第 9 条 · 周期办理](条文补录1201.lean#L702) · [10](辽宁省实施《中华人民共和国体育法》若干规定.lean#L32) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L251) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 14 条 · 各级职责](条文补录701.lean#L248) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 16 条 · 职责分工事项](条文补录801.lean#L476) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 21 条 · 阶段义务](条文补录501.lean#L509) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 23 条 · 义务](行为规范001.lean#L302) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L766) |
| [辽宁省实施《中华人民共和国促进科技成果转化法》规定](原文/辽宁省实施《中华人民共和国促进科技成果转化法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286130c3204f) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L156) · [第 2 条 · 按项核对政策支持](条文补录9301.lean#L318) · [第 3 条 · 任一情形](条文补录001.lean#L1951) · [第 4 条 · 各级职责](条文补录701.lean#L261) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 6 条 · 义务](行为规范002.lean#L826) · [第 7 条 · 义务](行为规范002.lean#L830) · [第 8 条 · 可选行为记录](条文补录9901.lean#L202) · [第 9 条 · 义务和义务分句分别核对](条文补录10301.lean#L140) · [第 10 条 · 义务](行为规范002.lean#L834) · [第 11 条 · 支持事项](条文补录1501.lean#L460) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L402) · [第 13 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 14 条 · 制定编制主体](条文补录2201.lean#L558) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L297) · [第 16 条 · 条件许可行为](条文补录901.lean#L610) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L572) · [19](辽宁省实施《中华人民共和国促进科技成果转化法》规定.lean#L11) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L192) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 22 条 · 可选办理方式](条文补录3101.lean#L516) · [第 23 条 · 可选申请及提议](条文补录3101.lean#L530) · [24](辽宁省实施《中华人民共和国促进科技成果转化法》规定.lean#L33) · [第 25 条 · 制定编制主体](条文补录2201.lean#L571) |
| [辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f) | 35 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L174) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 4 条 · 义务](行为规范002.lean#L841) · [第 5 条 · 义务](行为规范002.lean#L845) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 7 条 · 义务](行为规范002.lean#L849) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L298) · [第 9 条 · 条件许可行为](条文补录901.lean#L623) · [第 10 条 · 议程及表决前阶段核对](条文补录5101.lean#L96) · [第 11 条 · 条件义务](条文补录401.lean#L1003) · [第 12 条 · 行使条件与完整事项](条文补录2101.lean#L311) · [第 13 条 · 主体权利行使](条文补录901.lean#L636) · [第 14 条 · 条件许可行为](条文补录901.lean#L649) · [第 15 条 · 条件义务](条文补录401.lean#L1016) · [第 16 条 · 数量下限](条文补录101.lean#L788) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L592) · [第 19 条 · 及时办理](条文补录1201.lean#L715) · [第 20 条 · 期限余量](数值规则.lean#L568) · [第 21 条 · 主体许可行为](条文补录901.lean#L662) · [第 22 条 · 数量下限](条文补录101.lean#L802) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L779) · [第 24 条 · 义务和禁令分句分别核对](条文补录10301.lean#L156) · [第 25 条 · 立即办理](条文补录1201.lean#L728) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L612) · [第 27 条 · 参加职责核对](条文补录2801.lean#L390) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [29](辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 31 条 · 行使条件与完整事项](条文补录2101.lean#L324) · [第 32 条 · 条件义务](条文补录401.lean#L1029) · [33](辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L28) |
| [辽宁省实施《中华人民共和国农业技术推广法》办法](原文/辽宁省实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600) | 33 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 3 条 · 义务](行为规范001.lean#L309) · [第 5 条 · 直接负责事项](条文补录801.lean#L491) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L48) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L474) · [第 14 条 · 清单义务适用](条文补录2001.lean#L223) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L278) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L632) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [23](辽宁省实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 25 条 · 清单权利适用](条文补录2001.lean#L237) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L312) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 29 条 · 列举事迹择一核对](条文补录4201.lean#L235) · [30](辽宁省实施《中华人民共和国农业技术推广法》办法.lean#L31) · [第 31 条 · 列举行为择一核对](条文补录4201.lean#L249) · [第 32 条 · 办理管理主体](条文补录2201.lean#L584) |
| [辽宁省实施《中华人民共和国农村土地承包法》办法](原文/辽宁省实施《中华人民共和国农村土地承包法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3) | 25 | [第 2 条 · 直接负责事项](条文补录801.lean#L506) · [第 3 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 4 条 · 数量上限](条文补录101.lean#L815) · [5](辽宁省实施《中华人民共和国农村土地承包法》办法.lean#L11) · [第 7 条 · 日数余量](条文补录001.lean#L1967) · [第 8 条 · 择一事由和适用性核对](条文补录7901.lean#L45) · [第 9 条 · 可选行为记录](条文补录9901.lean#L221) · [第 10 条 · 分项义务](条文补录301.lean#L1245) · [第 11 条 · 数量下限](条文补录101.lean#L831) · [第 12 条 · 期限余量](数值规则.lean#L581) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L292) · [15](辽宁省实施《中华人民共和国农村土地承包法》办法.lean#L40) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L415) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 18 条 · 条件权利行使](条文补录901.lean#L675) · [第 19 条 · 附件内容核对](条文补录3001.lean#L142) · [第 20 条 · 条件禁止](条文补录401.lean#L1042) · [第 21 条 · 日数余量](条文补录001.lean#L1985) · [第 22 条 · 义务和禁令分句分别核对](条文补录10301.lean#L172) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L124) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L263) |
| [辽宁省实施《中华人民共和国城市居民委员会组织法》办法](原文/辽宁省实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c) | 28 | [第 2 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 5 条 · 办理事项与权限核对](条文补录9801.lean#L192) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 7 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [8](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [9](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L31) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 14 条 · 禁止事项正反记录核对](条文补录9701.lean#L692) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [18](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L49) · [第 19 条 · 条件权利行使](条文补录901.lean#L740) · [第 20 条 · 组织实施主体](条文补录2201.lean#L675) · [21](辽宁省实施《中华人民共和国城市居民委员会组织法》办法.lean#L64) · [第 24 条 · 可选办理方式](条文补录3101.lean#L572) |
| [辽宁省实施《中华人民共和国教师法》若干规定](原文/辽宁省实施《中华人民共和国教师法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ec4cc1df7) | 29 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L656) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 4 条 · 依法办理主体核对](条文补录5501.lean#L68) · [5](辽宁省实施《中华人民共和国教师法》若干规定.lean#L11) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [7](辽宁省实施《中华人民共和国教师法》若干规定.lean#L26) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [9](辽宁省实施《中华人民共和国教师法》若干规定.lean#L46) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L372) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 15 条 · 决定审批主体](条文补录2201.lean#L701) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [21](辽宁省实施《中华人民共和国教师法》若干规定.lean#L65) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L792) · [第 27 条 · 制定编制主体](条文补录2201.lean#L714) |
| [辽宁省实施《中华人民共和国残疾人保障法》办法](原文/辽宁省实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60) | 36 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 职责分工事项](条文补录801.lean#L551) · [第 4 条 · 加强工作](条文补录1701.lean#L350) · [第 5 条 · 组织职责核对](条文补录2801.lean#L468) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 7 条 · 鼓励事项](条文补录1501.lean#L516) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L818) · [第 11 条 · 会同办理](条文补录1201.lean#L858) · [12](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L11) · [13](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L29) · [第 14 条 · 履行方式限定核对](条文补录6201.lean#L138) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 16 条 · 并列义务](条文补录401.lean#L1250) · [17](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L45) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 20 条 · 鼓励事项](条文补录1501.lean#L530) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L831) · [第 23 条 · 明示途径核对](条文补录2701.lean#L220) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L441) · [26](辽宁省实施《中华人民共和国残疾人保障法》办法.lean#L63) · [第 27 条 · 条件义务](条文补录401.lean#L1263) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L588) · [第 31 条 · 标准规范核对](条文补录1401.lean#L377) · [第 32 条 · 普遍禁止](条文补录701.lean#L300) · [第 33 条 · 办理程度核对](条文补录2501.lean#L351) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L523) |
| [辽宁省实施资源税法授权事项的方案](原文/辽宁省实施资源税法授权事项的方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50) | 10 | [2](辽宁省实施资源税法授权事项的方案.lean#L11) · [第 4 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [5](辽宁省实施资源税法授权事项的方案.lean#L31) · [6](辽宁省实施资源税法授权事项的方案.lean#L47) · [7](辽宁省实施资源税法授权事项的方案.lean#L65) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L948) |
| [辽宁省散居少数民族权益保障条例](原文/辽宁省散居少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [2](辽宁省散居少数民族权益保障条例.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L626) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 6 条 · 阶段禁止](条文补录501.lean#L782) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L474) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 10 条 · 阶段义务](条文补录501.lean#L795) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L300) · [12](辽宁省散居少数民族权益保障条例.lean#L27) · [第 13 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 14 条 · 实际情况和需要核对](条文补录7401.lean#L506) · [第 15 条 · 并列行为核对](条文补录2301.lean#L404) · [第 16 条 · 并列三项任务](条文补录1101.lean#L793) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [18](辽宁省散居少数民族权益保障条例.lean#L45) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [21](辽宁省散居少数民族权益保障条例.lean#L63) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 25 条 · 条件权利行使](条文补录901.lean#L1039) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L975) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L988) |
| [辽宁省规章设定罚款限额规定](原文/辽宁省规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188321c0a01888a3952864510) | 5 | [2](辽宁省规章设定罚款限额规定.lean#L11) · [3](辽宁省规章设定罚款限额规定.lean#L32) · [4](辽宁省规章设定罚款限额规定.lean#L60) |
| [辽宁省公共安全技术防范条例](原文/辽宁省公共安全技术防范条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5) | 37 | [第 2 条 · 地域和事项](条文补录301.lean#L339) · [第 4 条 · 普遍禁止](条文补录701.lean#L105) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 11 条 · 分项义务](条文补录301.lean#L355) · [第 13 条 · 符合要求核对](条文补录3801.lean#L82) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 18 条 · 阶段义务](条文补录501.lean#L236) · [第 19 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 20 条 · 分项义务](条文补录301.lean#L374) · [第 21 条 · 禁止行为](条文补录001.lean#L471) · [第 22 条 · 禁止行为](条文补录001.lean#L489) · [第 23 条 · 数量下限](条文补录101.lean#L323) · [第 24 条 · 数量下限](条文补录101.lean#L335) · [第 26 条 · 义务](行为规范001.lean#L1089) · [第 27 条 · 阶段义务](条文补录501.lean#L249) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L208) |
| [辽宁省公安机关警务辅助人员管理条例](原文/辽宁省公安机关警务辅助人员管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5) | 43 | [第 3 条 · 地域和事项](条文补录301.lean#L393) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L169) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 任一情形](条文补录001.lean#L506) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 22 条 · 义务](行为规范001.lean#L1096) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L1100) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 义务](行为规范001.lean#L1104) · [第 32 条 · 义务](行为规范001.lean#L1108) · [第 33 条 · 义务](行为规范001.lean#L1112) · [第 34 条 · 义务](行为规范001.lean#L1116) · [第 35 条 · 条件义务](条文补录401.lean#L288) · [第 37 条 · 任一情形](条文补录001.lean#L525) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 42 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 43 条 · 施行日](条文补录001.lean#L546) |
| [辽宁省兵役工作条例](原文/辽宁省兵役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c) | 31 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 8 条 · 年满周岁](条文补录101.lean#L389) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 12 条 · 阶段义务](条文补录501.lean#L275) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L335) |
| [辽宁省实施《中华人民共和国人民防空法》办法](原文/辽宁省实施《中华人民共和国人民防空法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141) | 26 | [第 2 条 · 义务](行为规范002.lean#L811) · [第 4 条 · 条件义务](条文补录401.lean#L977) · [第 7 条 · 义务](行为规范002.lean#L815) · [第 10 条 · 阶段义务](条文补录501.lean#L496) · [第 16 条 · 义务](行为规范002.lean#L819) · [第 21 条 · 罚款区间](数值规则.lean#L555) · [第 22 条 · 罚款区间](条文补录001.lean#L1934) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L702) |
| [辽宁省实施《中华人民共和国农民专业合作社法》办法](原文/辽宁省实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce) | 36 | [第 3 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L403) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 6 条 · 可选行为记录](条文补录9901.lean#L240) · [第 7 条 · 普遍禁止](条文补录701.lean#L274) · [第 9 条 · 比例下限](条文补录101.lean#L843) · [第 11 条 · 逐年办理](条文补录1201.lean#L741) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 13 条 · 鼓励事项](条文补录1501.lean#L488) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [第 17 条 · 鼓励事项](条文补录1501.lean#L502) · [第 19 条 · 主体许可行为](条文补录901.lean#L688) · [第 20 条 · 义务](行为规范002.lean#L856) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 22 条 · 分句条件义务](条文补录601.lean#L1028) · [第 23 条 · 义务](行为规范002.lean#L860) · [第 24 条 · 义务](行为规范002.lean#L864) · [第 25 条 · 义务](行为规范002.lean#L868) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L116) · [第 28 条 · 并列义务](条文补录401.lean#L1055) · [第 30 条 · 明示途径核对](条文补录2701.lean#L168) · [第 31 条 · 行动优先性核对](条文补录2501.lean#L273) · [第 34 条 · 任一情形](条文补录001.lean#L1998) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L235) |
| [辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法](原文/辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44) | 73 | [第 3 条 · 报告报送要求](条文补录2401.lean#L180) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L337) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 义务](行为规范002.lean#L875) · [第 8 条 · 义务](行为规范002.lean#L879) · [第 9 条 · 义务](行为规范002.lean#L883) · [第 10 条 · 条件义务](条文补录401.lean#L1068) · [第 11 条 · 公告发布主体](条文补录2201.lean#L597) · [第 12 条 · 分句条件义务](条文补录601.lean#L1041) · [第 13 条 · 阶段义务](条文补录501.lean#L522) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L306) · [第 15 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 16 条 · 条件义务](条文补录401.lean#L1081) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L544) · [第 18 条 · 期限余量](数值规则.lean#L594) · [第 19 条 · 分句条件义务](条文补录601.lean#L1054) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L558) · [第 23 条 · 义务](行为规范002.lean#L887) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 25 条 · 条件义务](条文补录401.lean#L1094) · [第 26 条 · 义务](行为规范002.lean#L891) · [第 27 条 · 义务](行为规范002.lean#L895) · [第 28 条 · 义务](行为规范002.lean#L899) · [第 29 条 · 义务](行为规范002.lean#L903) · [第 30 条 · 义务](行为规范002.lean#L907) · [第 31 条 · 义务](行为规范002.lean#L911) · [第 32 条 · 义务](行为规范002.lean#L915) · [第 33 条 · 阶段义务](条文补录501.lean#L535) · [第 34 条 · 义务](行为规范002.lean#L919) · [第 36 条 · 明确事项核对](条文补录3001.lean#L155) · [第 37 条 · 事前授权分支核对](条文补录3701.lean#L320) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L363) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [第 40 条 · 如实提供](条文补录1201.lean#L754) · [第 41 条 · 及时办理](条文补录1201.lean#L767) · [第 42 条 · 事项发生阶段核对](条文补录7001.lean#L131) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L458) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 48 条 · 义务](行为规范002.lean#L923) · [第 49 条 · 分句条件义务](条文补录601.lean#L1067) · [第 50 条 · 制定文件](条文补录1601.lean#L792) · [第 51 条 · 可选行为记录](条文补录9901.lean#L259) · [第 52 条 · 可选行为记录](条文补录9901.lean#L278) · [第 53 条 · 及时办理](条文补录1201.lean#L780) · [第 54 条 · 书面可选程序核对](条文补录5801.lean#L24) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L168) · [第 56 条 · 行使条件与完整事项](条文补录2101.lean#L389) · [第 57 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L402) · [第 61 条 · 义务](行为规范002.lean#L927) · [第 62 条 · 条件义务](条文补录401.lean#L1107) · [第 63 条 · 义务](行为规范002.lean#L931) · [第 64 条 · 条件许可行为](条文补录901.lean#L701) · [第 65 条 · 决定审批主体](条文补录2201.lean#L610) · [第 66 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 67 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 68 条 · 过半数](条文补录101.lean#L857) · [第 70 条 · 可选行为逐份记录核对](条文补录9101.lean#L246) · [第 71 条 · 按项核对办理要求](条文补录9301.lean#L335) · [第 72 条 · 主体许可行为](条文补录901.lean#L714) · [第 73 条 · 施行日](条文补录001.lean#L2017) |
| [辽宁省实施《中华人民共和国国家通用语言文字法》规定](原文/辽宁省实施《中华人民共和国国家通用语言文字法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136) | 15 | [第 2 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [第 4 条 · 义务](行为规范001.lean#L316) · [第 5 条 · 义务](行为规范001.lean#L320) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L220) · [第 7 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 8 条 · 阶段义务](条文补录501.lean#L548) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L235) · [第 11 条 · 办理管理主体](条文补录2201.lean#L623) · [第 12 条 · 并列行为核对](条文补录2301.lean#L250) · [第 14 条 · 依法履行事项核对](条文补录5501.lean#L54) |
| [辽宁省实施《中华人民共和国土地管理法》办法](原文/辽宁省实施《中华人民共和国土地管理法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058) | 29 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 职责分工事项](条文补录801.lean#L521) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 5 条 · 会同办理](条文补录1201.lean#L793) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 8 条 · 层级职责核对](条文补录4701.lean#L103) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L352) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L334) · [第 12 条 · 条件义务](条文补录401.lean#L1120) · [第 13 条 · 并列三项任务](条文补录1101.lean#L611) · [第 14 条 · 文书及材料核对](条文补录3001.lean#L181) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 16 条 · 期限余量](数值规则.lean#L608) · [第 18 条 · 并列两项任务](条文补录1101.lean#L624) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L386) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 24 条 · 分句条件义务](条文补录601.lean#L1080) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L181) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L116) · [第 27 条 · 加强工作](条文补录1701.lean#L298) · [第 28 条 · 义务](行为规范002.lean#L938) |
| [辽宁省实施《中华人民共和国城乡规划法》办法](原文/辽宁省实施《中华人民共和国城乡规划法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b) | 55 | [第 3 条 · 规划方案核对](条文补录1401.lean#L351) · [第 4 条 · 职责分工事项](条文补录801.lean#L536) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 6 条 · 组织实施主体](条文补录2201.lean#L636) · [第 7 条 · 阶段义务](条文补录501.lean#L561) · [第 9 条 · 日数余量](条文补录001.lean#L2030) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 14 条 · 并列义务](条文补录401.lean#L1133) · [第 15 条 · 主体许可行为](条文补录901.lean#L727) · [第 16 条 · 日数余量](条文补录001.lean#L2045) · [第 17 条 · 分项义务](条文补录301.lean#L1264) · [第 18 条 · 列举情形之一](条文补录301.lean#L1286) · [第 19 条 · 任一情形](条文补录001.lean#L2060) · [第 20 条 · 条件义务](条文补录401.lean#L1146) · [第 21 条 · 阶段义务](条文补录501.lean#L574) · [第 23 条 · 分句条件义务](条文补录601.lean#L1093) · [第 24 条 · 参照事件与行动次序核对](条文补录8201.lean#L41) · [第 25 条 · 条件义务](条文补录401.lean#L1159) · [第 27 条 · 日数余量](条文补录001.lean#L2076) · [第 28 条 · 办理管理主体](条文补录2201.lean#L649) · [第 29 条 · 期限余量](数值规则.lean#L623) · [第 31 条 · 日数余量](条文补录001.lean#L2089) · [第 32 条 · 日数余量](条文补录001.lean#L2104) · [第 33 条 · 日数余量](条文补录001.lean#L2119) · [第 34 条 · 任一情形](条文补录001.lean#L2135) · [第 35 条 · 日数余量](条文补录001.lean#L2156) · [第 36 条 · 任一情形](条文补录001.lean#L2170) · [第 37 条 · 日数余量](条文补录001.lean#L2188) · [第 38 条 · 数量上限](条文补录101.lean#L872) · [第 39 条 · 日数余量](条文补录001.lean#L2203) · [第 41 条 · 逐年办理](条文补录1201.lean#L806) · [第 42 条 · 义务和选项分句分别核对](条文补录10301.lean#L188) · [第 43 条 · 加强工作](条文补录1701.lean#L311) · [第 44 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 45 条 · 义务](行为规范002.lean#L945) · [第 46 条 · 制定编制主体](条文补录2201.lean#L662) · [第 47 条 · 条件义务](条文补录401.lean#L1172) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L107) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L123) · [第 51 条 · 日数余量](条文补录001.lean#L2219) · [第 52 条 · 同版引条前件](条文补录10201.lean#L30) · [第 54 条 · 参照执行与事项核对](条文补录8501.lean#L249) |
| [辽宁省实施《中华人民共和国妇女权益保障法》规定](原文/辽宁省实施《中华人民共和国妇女权益保障法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 义务](行为规范001.lean#L327) · [第 3 条 · 办理程度核对](条文补录2501.lean#L299) · [第 4 条 · 并列行为核对](条文补录2301.lean#L264) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 7 条 · 加强工作](条文补录1701.lean#L324) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 9 条 · 并列两项任务](条文补录1101.lean#L637) · [第 10 条 · 阶段禁止](条文补录501.lean#L587) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 义务](行为规范001.lean#L335) · [第 13 条 · 义务](行为规范001.lean#L339) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 15 条 · 义务](行为规范001.lean#L343) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L348) · [第 19 条 · 分句条件义务](条文补录601.lean#L1106) · [第 21 条 · 阶段义务](条文补录501.lean#L600) · [第 22 条 · 条件权利行使](条文补录901.lean#L753) |
| [辽宁省实施《中华人民共和国工会法》规定](原文/辽宁省实施《中华人民共和国工会法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f) | 42 | [第 3 条 · 办理程度核对](条文补录2501.lean#L312) · [第 4 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 6 条 · 选项和禁令分句分别核对](条文补录10301.lean#L204) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L586) · [第 8 条 · 支持职责核对](条文补录2801.lean#L416) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L327) · [第 11 条 · 义务和禁令分句分别核对](条文补录10301.lean#L220) · [第 12 条 · 条件许可行为](条文补录901.lean#L766) · [第 13 条 · 期限余量](数值规则.lean#L637) · [第 14 条 · 数量上限](条文补录101.lean#L885) · [第 15 条 · 义务](行为规范002.lean#L952) · [第 16 条 · 组织职责核对](条文补录2801.lean#L429) · [第 17 条 · 阶段义务](条文补录501.lean#L613) · [第 18 条 · 如实提供](条文补录1201.lean#L819) · [第 19 条 · 阶段义务](条文补录501.lean#L626) · [第 20 条 · 同一记录可选事项核对](条文补录6701.lean#L475) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 22 条 · 会同职责核对](条文补录2801.lean#L442) · [第 23 条 · 支持职责核对](条文补录2801.lean#L455) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L362) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 30 条 · 并列行为核对](条文补录2301.lean#L278) · [第 31 条 · 条件权利行使](条文补录901.lean#L779) · [第 32 条 · 可选行为逐份记录核对](条文补录9101.lean#L318) · [第 34 条 · 义务](行为规范002.lean#L956) · [第 36 条 · 日数余量](条文补录001.lean#L2232) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 38 条 · 义务](行为规范002.lean#L960) · [第 39 条 · 可选行为记录](条文补录9901.lean#L297) · [第 40 条 · 条件许可行为](条文补录901.lean#L792) |
| [辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法](原文/辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352) | 28 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L192) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L263) · [第 4 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 5 条 · 日数余量](条文补录001.lean#L2245) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 11 条 · 条件许可行为](条文补录901.lean#L805) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 13 条 · 义务](行为规范002.lean#L967) · [第 14 条 · 分句条件义务](条文补录601.lean#L1119) · [第 16 条 · 条件权利行使](条文补录901.lean#L818) · [第 17 条 · 条件义务](条文补录401.lean#L1185) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L772) · [第 22 条 · 条件禁止](条文补录401.lean#L1198) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 25 条 · 办理管理主体](条文补录2201.lean#L688) · [第 26 条 · 期限余量](数值规则.lean#L650) · [第 27 条 · 参照执行与事项核对](条文补录8501.lean#L277) |
| [辽宁省实施《中华人民共和国未成年人保护法》规定](原文/辽宁省实施《中华人民共和国未成年人保护法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58) | 35 | [第 2 条 · 村居委员会职责](条文补录701.lean#L287) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L805) · [第 4 条 · 分句条件义务](条文补录601.lean#L1132) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 9 条 · 义务](行为规范002.lean#L974) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L454) · [第 11 条 · 规定要求核对](条文补录1401.lean#L364) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 13 条 · 加强工作](条文补录1701.lean#L337) · [第 15 条 · 并列行为核对](条文补录2301.lean#L292) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 17 条 · 条件义务](条文补录401.lean#L1211) · [第 18 条 · 办理程度核对](条文补录2501.lean#L338) · [第 19 条 · 对字限定与同案行为核对](条文补录8101.lean#L176) · [第 20 条 · 明示途径核对](条文补录2701.lean#L194) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L572) · [第 22 条 · 义务](行为规范002.lean#L978) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 24 条 · 立即办理](条文补录1201.lean#L832) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 28 条 · 条件权利行使](条文补录901.lean#L831) · [第 29 条 · 分句条件义务](条文补录601.lean#L1145) · [第 30 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 32 条 · 期限余量](数值规则.lean#L663) |
| [辽宁省实施《中华人民共和国村民委员会组织法》办法](原文/辽宁省实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47) | 22 | [第 4 条 · 禁止行为逐份记录核对](条文补录9101.lean#L462) · [第 5 条 · 分项义务](条文补录301.lean#L1307) · [第 6 条 · 及时办理](条文补录1201.lean#L845) · [第 8 条 · 主体许可行为](条文补录901.lean#L844) · [第 9 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 10 条 · 比例下限](条文补录101.lean#L896) · [第 11 条 · 清单职权适用](条文补录2001.lean#L251) · [第 12 条 · 另有规定援引核对](条文补录8001.lean#L131) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L600) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L624) · [第 15 条 · 过半数](条文补录101.lean#L911) · [第 16 条 · 数量下限](条文补录101.lean#L925) · [第 17 条 · 义务](行为规范001.lean#L350) · [第 18 条 · 并列义务](条文补录401.lean#L1224) · [第 19 条 · 并列两项任务](条文补录1101.lean#L650) · [第 20 条 · 条件义务](条文补录401.lean#L1237) · [第 21 条 · 组织实施主体](条文补录2201.lean#L727) |
| [辽宁省实施《中华人民共和国民族区域自治法》办法](原文/辽宁省实施《中华人民共和国民族区域自治法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce) | 34 | [第 2 条 · 并列两项任务](条文补录1101.lean#L663) · [第 3 条 · 期限余量](数值规则.lean#L676) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L844) · [第 5 条 · 当时履责分支核对](条文补录3701.lean#L390) · [第 6 条 · 并列义务](条文补录401.lean#L1276) · [第 7 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 9 条 · 义务](行为规范002.lean#L985) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1158) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L498) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 15 条 · 并列两项任务](条文补录1101.lean#L676) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 17 条 · 层级履行核对](条文补录4701.lean#L118) · [第 18 条 · 并列四项任务](条文补录1101.lean#L689) · [第 19 条 · 并列依据核对](条文补录2301.lean#L306) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1171) · [第 21 条 · 制定文件](条文补录1601.lean#L857) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L364) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L620) · [第 24 条 · 并列两项任务](条文补录1101.lean#L702) · [第 25 条 · 阶段义务](条文补录501.lean#L639) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 27 条 · 并列三项任务](条文补录1101.lean#L715) · [第 29 条 · 加强工作](条文补录1701.lean#L363) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 31 条 · 并列三项任务](条文补录1101.lean#L728) · [第 32 条 · 明示途径核对](条文补录2701.lean#L233) · [第 33 条 · 并列行为核对](条文补录2301.lean#L320) |
| [辽宁省实施《中华人民共和国气象法》办法](原文/辽宁省实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa) | 23 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L208) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 4 条 · 可选组织及规划](条文补录3101.lean#L614) · [第 5 条 · 义务](行为规范002.lean#L992) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 7 条 · 县级以上职责](条文补录701.lean#L313) · [第 8 条 · 条件义务](条文补录401.lean#L1289) · [第 9 条 · 条件禁止](条文补录401.lean#L1302) · [第 10 条 · 禁止事项正反记录核对](条文补录9701.lean#L832) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L663) · [第 12 条 · 并列行为核对](条文补录2301.lean#L334) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 14 条 · 义务](行为规范002.lean#L996) · [第 15 条 · 组织实施主体](条文补录2201.lean#L740) · [第 16 条 · 义务](行为规范002.lean#L1000) · [第 20 条 · 罚款上限](条文补录101.lean#L938) · [第 21 条 · 任一情形](条文补录001.lean#L2263) · [第 22 条 · 列举行为择一核对](条文补录4201.lean#L277) |
| [辽宁省实施《中华人民共和国水法》办法](原文/辽宁省实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87) | 41 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L222) · [第 3 条 · 各级职责](条文补录701.lean#L326) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 5 条 · 义务](行为规范002.lean#L1007) · [第 6 条 · 义务](行为规范002.lean#L1011) · [第 7 条 · 会同办理事项与权限核对](条文补录9801.lean#L264) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 9 条 · 规划方案核对](条文补录1401.lean#L390) · [第 10 条 · 阶段义务](条文补录501.lean#L652) · [第 11 条 · 条件禁止](条文补录401.lean#L1315) · [第 13 条 · 义务](行为规范002.lean#L1015) · [第 14 条 · 明示途径核对](条文补录2701.lean#L246) · [第 15 条 · 主体权利行使](条文补录901.lean#L857) · [第 16 条 · 明示途径核对](条文补录2701.lean#L259) · [第 17 条 · 办理管理主体](条文补录2201.lean#L753) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 19 条 · 禁止行为](条文补录001.lean#L2278) · [第 20 条 · 会同分工核对](条文补录4401.lean#L28) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 23 条 · 条件义务](条文补录401.lean#L1328) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 25 条 · 编制文件](条文补录1601.lean#L870) · [第 26 条 · 义务](行为规范002.lean#L1019) · [第 27 条 · 及时办理](条文补录1201.lean#L871) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 29 条 · 制定编制主体](条文补录2201.lean#L766) · [第 31 条 · 列举事迹择一核对](条文补录4201.lean#L291) · [第 33 条 · 罚款区间](数值规则.lean#L689) · [第 34 条 · 条件许可行为](条文补录901.lean#L870) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 39 条 · 履职行为行政处分核对](条文补录3401.lean#L138) |
| [辽宁省实施《中华人民共和国献血法》办法](原文/辽宁省实施《中华人民共和国献血法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4) | 22 | [第 3 条 · 鼓励事项](条文补录1501.lean#L544) · [第 5 条 · 义务](行为规范002.lean#L1026) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 9 条 · 可选办理方式](条文补录3101.lean#L628) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 11 条 · 清单权利适用](条文补录2001.lean#L265) · [第 13 条 · 阶段义务](条文补录501.lean#L665) · [第 15 条 · 任一情形](条文补录001.lean#L2301) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L767) |
| [辽宁省实施《中华人民共和国矿山安全法》办法](原文/辽宁省实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3) | 59 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L236) · [第 3 条 · 加强工作](条文补录1701.lean#L376) · [第 6 条 · 义务](行为规范002.lean#L1033) · [第 8 条 · 为字限定与同案行为核对](条文补录8101.lean#L191) · [第 9 条 · 标准规范核对](条文补录1401.lean#L403) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 13 条 · 并列义务](条文补录401.lean#L1341) · [第 14 条 · 条件禁止](条文补录401.lean#L1354) · [第 16 条 · 编制文件](条文补录1601.lean#L883) · [第 17 条 · 禁止事项正反记录核对](条文补录9701.lean#L872) · [第 18 条 · 清单义务适用](条文补录2001.lean#L279) · [第 21 条 · 义务](行为规范002.lean#L1037) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 23 条 · 遵守执行核对](条文补录3801.lean#L250) · [第 24 条 · 择一事由和适用性核对](条文补录7901.lean#L61) · [第 25 条 · 义务](行为规范002.lean#L1041) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L305) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 29 条 · 列举前两项分别核对](条文补录6101.lean#L266) · [第 31 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L896) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 35 条 · 义务](行为规范002.lean#L1045) · [第 37 条 · 义务](行为规范002.lean#L1049) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 39 条 · 义务](行为规范002.lean#L1053) · [第 41 条 · 数量下限](条文补录101.lean#L954) · [第 42 条 · 义务](行为规范002.lean#L1057) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 44 条 · 义务](行为规范002.lean#L1061) · [第 45 条 · 义务](行为规范002.lean#L1065) · [第 46 条 · 义务](行为规范002.lean#L1069) · [第 47 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 48 条 · 义务](行为规范002.lean#L1073) · [第 49 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 50 条 · 条件权利行使](条文补录901.lean#L883) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L319) · [第 54 条 · 任一情形](条文补录001.lean#L2317) · [第 56 条 · 条件许可行为](条文补录901.lean#L896) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 58 条 · 办理管理主体](条文补录2201.lean#L779) |
| [辽宁省实施《中华人民共和国科学技术进步法》办法](原文/辽宁省实施《中华人民共和国科学技术进步法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d) | 56 | [第 2 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 3 条 · 实际情况和需要核对](条文补录7401.lean#L356) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L130) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 12 条 · 办理程度核对](条文补录2501.lean#L377) · [第 13 条 · 办理程度核对](条文补录2501.lean#L390) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L909) · [第 15 条 · 并列两项任务](条文补录1101.lean#L741) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 17 条 · 义务](行为规范001.lean#L357) · [第 18 条 · 义务](行为规范001.lean#L361) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L671) · [第 20 条 · 义务](行为规范001.lean#L365) · [第 21 条 · 实际情况和需要核对](条文补录7401.lean#L371) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 24 条 · 并列行动分别核对](条文补录6001.lean#L325) · [第 25 条 · 可选事项正反记录核对](条文补录9701.lean#L892) · [第 26 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 27 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 33 条 · 主体许可行为](条文补录901.lean#L909) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 37 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 39 条 · 各级职责](条文补录701.lean#L339) · [第 40 条 · 可选行为记录](条文补录9901.lean#L316) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 43 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 44 条 · 数量下限](条文补录101.lean#L970) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 48 条 · 义务](行为规范001.lean#L369) · [第 49 条 · 政策表述与资格](条文补录1901.lean#L741) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L642) · [第 51 条 · 义务](行为规范001.lean#L373) · [第 52 条 · 可选组织及规划](条文补录3101.lean#L656) · [第 53 条 · 事项发生阶段核对](条文补录7001.lean#L146) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L333) · [第 55 条 · 办理管理主体](条文补录2201.lean#L792) |
| [辽宁省实施《中华人民共和国红十字会法》办法](原文/辽宁省实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 6 条 · 明示途径核对](条文补录2701.lean#L285) · [第 7 条 · 鼓励事项](条文补录1501.lean#L558) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 11 条 · 可选办理方式](条文补录3101.lean#L684) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L1184) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 14 条 · 并列行为核对](条文补录2301.lean#L348) · [第 17 条 · 禁止](行为规范001.lean#L380) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 20 条 · 义务](行为规范001.lean#L384) |
| [辽宁省实施《中华人民共和国野生动物保护法》办法](原文/辽宁省实施《中华人民共和国野生动物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901) | 42 | [第 6 条 · 制定编制主体](条文补录2201.lean#L805) · [第 9 条 · 条件义务](条文补录401.lean#L1367) · [第 10 条 · 及时办理](条文补录1201.lean#L884) · [第 11 条 · 立即办理](条文补录1201.lean#L897) · [第 12 条 · 制定编制主体](条文补录2201.lean#L818) · [第 13 条 · 义务](行为规范002.lean#L1080) · [第 14 条 · 义务](行为规范002.lean#L1084) · [第 16 条 · 分句条件义务](条文补录601.lean#L1197) · [第 18 条 · 义务](行为规范002.lean#L1088) · [第 22 条 · 条件义务](条文补录401.lean#L1380) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 27 条 · 并列行为核对](条文补录2301.lean#L362) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L418) · [第 29 条 · 任一情形](条文补录001.lean#L2334) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 35 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L793) |
| [辽宁省实施《中华人民共和国防洪法》办法](原文/辽宁省实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954) | 46 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L264) · [第 4 条 · 义务](行为规范002.lean#L1095) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 6 条 · 义务和义务分句分别核对](条文补录10301.lean#L236) · [第 7 条 · 按项核对办理规定](条文补录9301.lean#L403) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L922) · [第 9 条 · 义务](行为规范002.lean#L1099) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 13 条 · 办理事项与权限核对](条文补录9801.lean#L282) · [第 14 条 · 组织职责核对](条文补录2801.lean#L494) · [第 15 条 · 义务](行为规范002.lean#L1103) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L372) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L293) · [第 19 条 · 依法办理主体核对](条文补录5501.lean#L82) · [第 20 条 · 标准规范核对](条文补录1401.lean#L416) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 23 条 · 义务](行为规范002.lean#L1107) · [第 24 条 · 义务](行为规范002.lean#L1111) · [第 25 条 · 义务](行为规范002.lean#L1115) · [第 26 条 · 义务](行为规范002.lean#L1119) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 28 条 · 制定编制主体](条文补录2201.lean#L831) · [第 29 条 · 义务](行为规范002.lean#L1123) · [第 32 条 · 组织实施主体](条文补录2201.lean#L844) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L935) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 35 条 · 义务](行为规范002.lean#L1127) · [第 36 条 · 义务](行为规范002.lean#L1131) · [第 37 条 · 义务](行为规范002.lean#L1135) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 39 条 · 办理程度核对](条文补录2501.lean#L403) · [第 40 条 · 罚款区间](数值规则.lean#L702) · [第 41 条 · 罚款上限](条文补录101.lean#L982) · [第 42 条 · 任一情形](条文补录001.lean#L2351) · [第 43 条 · 组织实施主体](条文补录2201.lean#L857) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L806) |
| [辽宁省客运出租汽车管理条例](原文/辽宁省客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a3c75839) | 64 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域和事项](条文补录301.lean#L1334) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 4 条 · 直接负责事项](条文补录801.lean#L566) · [第 5 条 · 行动优先性核对](条文补录2501.lean#L416) · [第 6 条 · 并列五项任务](条文补录1101.lean#L754) · [第 7 条 · 层级履行核对](条文补录4701.lean#L133) · [第 8 条 · 条件许可行为](条文补录901.lean#L922) · [第 9 条 · 决定审批主体](条文补录2201.lean#L870) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L432) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 12 条 · 清单义务适用](条文补录2001.lean#L307) · [第 13 条 · 清单义务适用](条文补录2001.lean#L321) · [第 14 条 · 分项义务](条文补录301.lean#L1350) · [第 15 条 · 日数余量](条文补录001.lean#L2366) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L429) · [第 17 条 · 期限余量](数值规则.lean#L715) · [第 18 条 · 全部条件](条文补录001.lean#L2381) · [第 19 条 · 日数余量](条文补录001.lean#L2399) · [第 20 条 · 提前量](条文补录101.lean#L998) · [第 21 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L101) · [第 22 条 · 分项义务](条文补录301.lean#L1371) · [第 23 条 · 分项义务](条文补录301.lean#L1396) · [第 24 条 · 禁止行为](条文补录001.lean#L2412) · [第 25 条 · 登记备案要求](条文补录2401.lean#L193) · [第 26 条 · 义务](行为规范002.lean#L1142) · [第 27 条 · 分项义务](条文补录301.lean#L1422) · [第 28 条 · 分项义务](条文补录301.lean#L1442) · [第 29 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L116) · [第 30 条 · 分项义务](条文补录301.lean#L1460) · [第 31 条 · 分项义务](条文补录301.lean#L1485) · [第 32 条 · 两项禁止](条文补录601.lean#L1210) · [第 33 条 · 备案报送路径与载明机关](条文补录7801.lean#L55) · [第 34 条 · 签署事项核对](条文补录3001.lean#L194) · [第 35 条 · 列举前两项分别核对](条文补录6101.lean#L300) · [第 37 条 · 分项义务](条文补录301.lean#L1508) · [第 38 条 · 分项义务](条文补录301.lean#L1529) · [第 39 条 · 条件义务](条文补录401.lean#L1393) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L961) · [第 41 条 · 义务](行为规范002.lean#L1146) · [第 42 条 · 义务](行为规范002.lean#L1150) · [第 43 条 · 义务](行为规范002.lean#L1154) · [第 44 条 · 义务](行为规范002.lean#L1158) · [第 45 条 · 条件禁止](条文补录401.lean#L1406) · [第 46 条 · 任一情形](条文补录001.lean#L2429) · [第 47 条 · 任一情形](条文补录001.lean#L2445) · [第 48 条 · 禁止](行为规范002.lean#L1162) · [第 49 条 · 义务](行为规范002.lean#L1166) · [第 50 条 · 工作日数余量](条文补录001.lean#L2463) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L347) · [第 53 条 · 任一情形](条文补录001.lean#L2477) · [第 54 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L361) · [第 56 条 · 条件许可行为](条文补录901.lean#L935) · [第 57 条 · 限期指令核对](条文补录2601.lean#L194) · [第 58 条 · 可选事项正反记录核对](条文补录9701.lean#L932) · [第 59 条 · 任一情形](条文补录001.lean#L2492) · [第 60 条 · 条件许可行为](条文补录901.lean#L948) · [第 61 条 · 任一情形](条文补录001.lean#L2508) · [第 62 条 · 法律法规转致](条文补录1001.lean#L819) · [第 63 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) |
| [辽宁省就业促进条例](原文/辽宁省就业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 地域和事项](条文补录301.lean#L1550) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L581) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 8 条 · 事后授权分支核对](条文补录3701.lean#L446) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 义务](行为规范003.lean#L16) · [第 11 条 · 并列行为核对](条文补录2301.lean#L376) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 13 条 · 义务](行为规范003.lean#L20) · [第 14 条 · 义务](行为规范003.lean#L24) · [第 15 条 · 义务](行为规范003.lean#L28) · [第 16 条 · 禁止行为](条文补录001.lean#L2526) · [第 17 条 · 按项核对权利行使](条文补录9301.lean#L420) · [第 18 条 · 义务](行为规范003.lean#L32) · [第 19 条 · 义务](行为规范003.lean#L36) · [第 20 条 · 义务](行为规范003.lean#L40) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L691) · [第 23 条 · 原则适用核对](条文补录3801.lean#L278) · [第 24 条 · 并列三项任务](条文补录1101.lean#L767) · [第 25 条 · 禁止行为](条文补录001.lean#L2544) · [第 26 条 · 义务](行为规范003.lean#L44) · [第 27 条 · 义务](行为规范003.lean#L48) · [第 28 条 · 鼓励事项](条文补录1501.lean#L572) · [第 29 条 · 义务](行为规范003.lean#L52) · [第 30 条 · 义务](行为规范003.lean#L56) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L534) · [第 32 条 · 义务](行为规范003.lean#L60) · [第 33 条 · 义务](行为规范003.lean#L64) · [第 34 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L506) · [第 36 条 · 列举前两项分别核对](条文补录6101.lean#L317) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L152) |
| [辽宁省市场中介组织管理条例](原文/辽宁省市场中介组织管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L228) · [第 2 条 · 地域和事项](条文补录301.lean#L1566) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L974) · [第 6 条 · 义务](行为规范003.lean#L71) · [第 7 条 · 义务](行为规范003.lean#L75) · [第 8 条 · 条件权利行使](条文补录901.lean#L961) · [第 9 条 · 法律法规转致](条文补录1001.lean#L832) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1223) · [第 11 条 · 义务](行为规范003.lean#L79) · [第 12 条 · 两项禁止](条文补录601.lean#L1236) · [第 13 条 · 禁止行为逐份记录核对](条文补录9101.lean#L552) · [第 14 条 · 条件义务](条文补录401.lean#L1419) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 17 条 · 义务](行为规范003.lean#L83) · [第 18 条 · 加强工作](条文补录1701.lean#L389) · [第 19 条 · 禁止行为](条文补录001.lean#L2568) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 21 条 · 义务](行为规范003.lean#L87) · [第 22 条 · 及时办理](条文补录1201.lean#L910) · [第 23 条 · 阶段义务](条文补录501.lean#L704) · [第 24 条 · 办理程度核对](条文补录2501.lean#L442) · [第 25 条 · 登记备案要求](条文补录2401.lean#L206) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 28 条 · 义务](行为规范003.lean#L91) · [第 29 条 · 义务](行为规范003.lean#L95) · [第 30 条 · 条件下的两项禁止](条文补录601.lean#L1249) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 33 条 · 罚款区间](数值规则.lean#L729) · [第 34 条 · 罚款区间](条文补录001.lean#L2591) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 36 条 · 直接适用与事项核对](条文补录8501.lean#L291) |
| [辽宁省市政公用设施保护条例](原文/辽宁省市政公用设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af) | 42 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L701) · [第 4 条 · 职责分工事项](条文补录801.lean#L596) · [第 5 条 · 制定编制主体](条文补录2201.lean#L883) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L157) · [第 7 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 禁止行为](条文补录001.lean#L2604) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1262) · [第 10 条 · 条件禁止](条文补录401.lean#L1432) · [第 11 条 · 禁止](行为规范003.lean#L102) · [第 12 条 · 禁止](行为规范003.lean#L106) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L923) · [第 14 条 · 义务](行为规范003.lean#L110) · [第 15 条 · 禁止行为](条文补录001.lean#L2621) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L936) · [第 17 条 · 条件义务](条文补录401.lean#L1445) · [第 18 条 · 禁止行为](条文补录001.lean#L2641) · [第 19 条 · 条件义务](条文补录401.lean#L1458) · [第 21 条 · 并列行为核对](条文补录2301.lean#L390) · [第 22 条 · 禁止行为](条文补录001.lean#L2660) · [第 23 条 · 必经手续要求](条文补录3501.lean#L41) · [第 24 条 · 禁止行为](条文补录001.lean#L2682) · [第 25 条 · 期限余量](数值规则.lean#L742) · [第 26 条 · 禁止](行为规范003.lean#L114) · [第 27 条 · 禁止行为](条文补录001.lean#L2701) · [第 28 条 · 禁止](行为规范003.lean#L118) · [第 29 条 · 必经手续要求](条文补录3501.lean#L55) · [第 30 条 · 履行时间限定核对](条文补录6201.lean#L154) · [第 31 条 · 禁止行为](条文补录001.lean#L2722) · [第 32 条 · 同案两步履行核对](条文补录6001.lean#L370) · [第 33 条 · 禁止](行为规范003.lean#L122) · [第 34 条 · 罚款上限](条文补录101.lean#L1010) · [第 35 条 · 罚款上限](条文补录101.lean#L1022) · [第 37 条 · 司法机关追究分支](条文补录1001.lean#L858) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L871) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L461) · [第 40 条 · 可选行为逐份记录核对](条文补录9101.lean#L588) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L570) |
| [辽宁省建设工程质量条例](原文/辽宁省建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L131) · [第 3 条 · 法律法规转致](条文补录1001.lean#L884) · [第 4 条 · 职责分工事项](条文补录801.lean#L611) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L131) · [第 6 条 · 主体权利行使](条文补录901.lean#L974) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L57) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 10 条 · 阶段义务](条文补录501.lean#L717) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L949) · [第 12 条 · 禁止](行为规范001.lean#L391) · [第 13 条 · 义务](行为规范001.lean#L395) · [第 14 条 · 禁止](行为规范001.lean#L399) · [第 15 条 · 分句条件义务](条文补录601.lean#L1275) · [第 16 条 · 义务](行为规范001.lean#L403) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 18 条 · 并列两项任务](条文补录1101.lean#L780) · [第 19 条 · 义务和禁令分句分别核对](条文补录10301.lean#L252) · [第 20 条 · 分项义务](条文补录301.lean#L1582) · [第 21 条 · 义务](行为规范001.lean#L407) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 24 条 · 分项义务](条文补录301.lean#L1600) · [第 25 条 · 阶段义务](条文补录501.lean#L730) · [第 26 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L437) · [第 28 条 · 条件许可行为](条文补录901.lean#L987) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L387) · [第 30 条 · 义务](行为规范001.lean#L411) · [第 31 条 · 义务](行为规范001.lean#L415) · [第 32 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 33 条 · 义务](行为规范001.lean#L419) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 38 条 · 司法机关追究分支](条文补录1001.lean#L897) · [第 39 条 · 司法机关追究分支](条文补录1001.lean#L910) · [第 40 条 · 司法机关追究分支](条文补录1001.lean#L923) · [第 41 条 · 法律法规转致](条文补录1001.lean#L936) · [第 42 条 · 条件许可行为](条文补录901.lean#L1000) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L586) |
| [辽宁省开发区条例](原文/辽宁省开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 6 条 · 批准或同意等前提](条文补录501.lean#L743) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L1288) · [第 8 条 · 义务](行为规范001.lean#L426) · [第 9 条 · 可选办理方式](条文补录3101.lean#L698) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 11 条 · 义务](行为规范001.lean#L430) · [第 12 条 · 义务](行为规范001.lean#L434) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 16 条 · 编制文件](条文补录1601.lean#L1000) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L1013) · [第 18 条 · 鼓励事项](条文补录1501.lean#L586) · [第 19 条 · 可选行为记录](条文补录9901.lean#L335) · [第 20 条 · 义务](行为规范001.lean#L438) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L952) · [第 23 条 · 逐项分工核对](条文补录4301.lean#L108) · [第 25 条 · 可选行为记录](条文补录9901.lean#L354) · [第 26 条 · 加强工作](条文补录1701.lean#L402) · [第 27 条 · 义务](行为规范001.lean#L442) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 35 条 · 义务](行为规范001.lean#L446) · [第 36 条 · 禁止](行为规范001.lean#L450) · [第 37 条 · 可选参照与事项核对](条文补录8501.lean#L305) |
| [辽宁省志愿服务条例](原文/辽宁省志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1039) · [第 4 条 · 并列义务](条文补录401.lean#L1471) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 7 条 · 定义的属类与限定语核对](条文补录7301.lean#L116) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L175) · [第 9 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 10 条 · 分项义务](条文补录301.lean#L1619) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L712) · [第 12 条 · 可选行为记录](条文补录9901.lean#L373) · [第 13 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 14 条 · 周期办理](条文补录1201.lean#L962) · [第 15 条 · 义务](行为规范003.lean#L129) · [第 16 条 · 义务](行为规范003.lean#L133) · [第 17 条 · 义务](行为规范003.lean#L137) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L726) · [第 19 条 · 明列依据与办理记录核对](条文补录7401.lean#L476) · [第 21 条 · 向字限定与同案行为核对](条文补录8101.lean#L236) · [第 22 条 · 适应关系核对](条文补录2701.lean#L311) · [第 23 条 · 任一情形](条文补录001.lean#L2743) · [第 24 条 · 清单义务适用](条文补录2001.lean#L335) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 26 条 · 阶段义务](条文补录501.lean#L756) · [第 27 条 · 阶段义务](条文补录501.lean#L769) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 29 条 · 公示公开要求](条文补录2401.lean#L219) · [第 30 条 · 两项禁止](条文补录601.lean#L1301) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L519) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 34 条 · 办理程度核对](条文补录2501.lean#L455) · [第 35 条 · 主体许可行为](条文补录901.lean#L1013) · [第 36 条 · 依法办理主体核对](条文补录5501.lean#L96) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L82) |
| [辽宁省惩戒严重失信行为规定](原文/辽宁省惩戒严重失信行为规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c) | 12 | [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 7 条 · 期限余量](数值规则.lean#L755) · [第 9 条 · 清单义务适用](条文补录2001.lean#L349) · [第 10 条 · 条件义务](条文补录401.lean#L1484) · [第 11 条 · 制定文件](条文补录1601.lean#L1052) · [第 12 条 · 施行日](条文补录001.lean#L2761) |
| [辽宁省技术市场管理条例](原文/辽宁省技术市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a9bb283f) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 4 条 · 另有规定例外核对](条文补录8001.lean#L176) · [第 5 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 6 条 · 义务](行为规范003.lean#L144) · [第 8 条 · 清单许可适用](条文补录2001.lean#L363) · [第 10 条 · 禁止行为](条文补录001.lean#L2774) · [第 11 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 12 条 · 全部条件](条文补录002.lean#L14) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L491) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L432) · [第 17 条 · 期限余量](数值规则.lean#L769) · [第 18 条 · 条件许可行为](条文补录901.lean#L1026) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L532) · [第 23 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L72) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L811) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L949) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L962) |
| [辽宁省文化市场管理条例](原文/辽宁省文化市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b8973019796951dec4d19) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L292) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 5 条 · 职责分工事项](条文补录801.lean#L641) · [第 7 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 9 条 · 期限余量](数值规则.lean#L782) · [第 10 条 · 分句条件义务](条文补录601.lean#L1314) · [第 11 条 · 分项义务](条文补录301.lean#L1643) · [第 12 条 · 义务](行为规范003.lean#L151) · [第 13 条 · 未满周岁](条文补录101.lean#L1033) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L462) · [第 15 条 · 主体权利行使](条文补录901.lean#L1052) · [第 17 条 · 义务](行为规范003.lean#L155) · [第 18 条 · 分项义务](条文补录301.lean#L1667) · [第 19 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1001) · [第 22 条 · 任一情形](条文补录002.lean#L32) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L477) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L324) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1014) |
| [辽宁省文明行为促进条例](原文/辽宁省文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L246) · [第 2 条 · 地域和事项](条文补录301.lean#L1686) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [第 5 条 · 义务](行为规范003.lean#L162) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L193) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L454) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L79) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L172) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L188) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L204) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L220) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L236) · [第 23 条 · 县级以上职责](条文补录701.lean#L352) · [第 24 条 · 并列四项任务](条文补录1101.lean#L806) · [第 25 条 · 并列三项任务](条文补录1101.lean#L819) · [第 26 条 · 将字限定与同案行为核对](条文补录8101.lean#L266) · [第 27 条 · 义务](行为规范003.lean#L166) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 30 条 · 鼓励事项](条文补录1501.lean#L600) · [第 31 条 · 义务](行为规范003.lean#L170) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 33 条 · 义务](行为规范003.lean#L174) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 37 条 · 责令改正事项核对](条文补录8901.lean#L101) · [第 38 条 · 责任转致核对](条文补录3301.lean#L96) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1027) · [第 41 条 · 施行日](条文补录002.lean#L50) |
| [辽宁省旅游条例](原文/辽宁省旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efea803ae5935) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 3 条 · 并列四项任务](条文补录1101.lean#L832) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 5 条 · 直接负责事项](条文补录801.lean#L656) · [第 6 条 · 义务](行为规范003.lean#L181) · [第 7 条 · 规划方案核对](条文补录1401.lean#L429) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 9 条 · 结合情形核对](条文补录2701.lean#L337) · [第 11 条 · 并列两项任务](条文补录1101.lean#L845) · [第 12 条 · 鼓励事项](条文补录1501.lean#L614) · [第 13 条 · 实际情况和需要核对](条文补录7401.lean#L521) · [第 14 条 · 支持职责核对](条文补录2801.lean#L520) · [第 15 条 · 会同分工核对](条文补录4401.lean#L44) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L740) · [第 18 条 · 规划方案核对](条文补录1401.lean#L442) · [第 19 条 · 条件义务](条文补录401.lean#L1497) · [第 20 条 · 义务](行为规范003.lean#L185) · [第 21 条 · 并列三项任务](条文补录1101.lean#L858) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 23 条 · 并列原则核对](条文补录1401.lean#L455) · [第 24 条 · 逐项权利行使核对](条文补录7901.lean#L97) · [第 25 条 · 分项义务](条文补录301.lean#L1702) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L252) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L268) · [第 29 条 · 义务](行为规范003.lean#L189) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L385) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 33 条 · 分项义务](条文补录301.lean#L1723) · [第 34 条 · 组织职责核对](条文补录2801.lean#L533) · [第 35 条 · 义务](行为规范003.lean#L193) · [第 36 条 · 标准规范核对](条文补录1401.lean#L468) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L1327) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L1340) · [第 39 条 · 义务](行为规范003.lean#L197) · [第 40 条 · 并列两项任务](条文补录1101.lean#L871) · [第 42 条 · 并列行为核对](条文补录2301.lean#L418) · [第 43 条 · 期限余量](数值规则.lean#L795) · [第 44 条 · 义务](行为规范003.lean#L201) · [第 45 条 · 义务](行为规范003.lean#L205) · [第 46 条 · 条件与规范方向核对](条文补录7001.lean#L161) · [第 47 条 · 分句条件义务](条文补录601.lean#L1353) · [第 49 条 · 责令事项核对](条文补录2601.lean#L208) · [第 50 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 51 条 · 责令事项核对](条文补录2601.lean#L222) · [第 52 条 · 责令事项核对](条文补录2601.lean#L236) · [第 53 条 · 事项发生阶段核对](条文补录7001.lean#L176) · [第 54 条 · 任一情形](条文补录002.lean#L63) |
| [辽宁省机关团体企业事业单位治安保卫工作条例](原文/辽宁省机关团体企业事业单位治安保卫工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b) | 21 | [第 12 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 14 条 · 司法机关追究分支](条文补录1001.lean#L1040) · [第 15 条 · 罚款区间](数值规则.lean#L811) · [第 17 条 · 条件许可行为](条文补录901.lean#L1065) · [第 18 条 · 义务](行为规范003.lean#L212) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L602) |
| [辽宁省机动车污染防治条例](原文/辽宁省机动车污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee0acc98082a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 3 条 · 地域和事项](条文补录301.lean#L1742) · [第 4 条 · 将字限定与同案行为核对](条文补录8101.lean#L281) · [第 5 条 · 职责分工事项](条文补录801.lean#L671) · [第 6 条 · 标准规范核对](条文补录1401.lean#L481) · [第 7 条 · 并列三项任务](条文补录1101.lean#L884) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 9 条 · 义务](行为规范003.lean#L219) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L806) · [第 11 条 · 标准规范核对](条文补录1401.lean#L494) · [第 12 条 · 层级权限核对](条文补录4701.lean#L148) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 14 条 · 义务与禁止](条文补录601.lean#L1366) · [第 15 条 · 义务](行为规范003.lean#L223) · [第 16 条 · 义务](行为规范003.lean#L227) · [第 17 条 · 分项义务](条文补录301.lean#L1758) · [第 18 条 · 条件禁止](条文补录401.lean#L1510) · [第 19 条 · 期限余量](数值规则.lean#L824) · [第 20 条 · 分句条件义务](条文补录601.lean#L1379) · [第 21 条 · 义务](行为规范003.lean#L231) · [第 22 条 · 义务](行为规范003.lean#L235) · [第 23 条 · 主体许可行为](条文补录901.lean#L1078) · [第 24 条 · 义务](行为规范003.lean#L239) · [第 27 条 · 限期指令核对](条文补录2601.lean#L250) · [第 28 条 · 限期指令核对](条文补录2601.lean#L264) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 30 条 · 罚款区间](条文补录002.lean#L83) |
| [辽宁省村民委员会选举办法](原文/辽宁省村民委员会选举办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 普遍禁止](条文补录701.lean#L365) · [第 3 条 · 会议承办候选逐项核对](条文补录6601.lean#L58) · [第 4 条 · 及时办理](条文补录1201.lean#L975) · [第 5 条 · 年满周岁](条文补录101.lean#L1044) · [第 7 条 · 直接负责事项](条文补录801.lean#L686) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L318) · [第 10 条 · 分项义务](条文补录301.lean#L1780) · [第 15 条 · 期限余量](数值规则.lean#L839) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L212) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L268) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 20 条 · 条件义务](条文补录401.lean#L1523) · [第 22 条 · 数量上限](条文补录101.lean#L1055) · [第 23 条 · 选项和选项分句分别核对](条文补录10301.lean#L284) · [第 24 条 · 义务](行为规范003.lean#L246) · [第 25 条 · 可选组织及规划](条文补录3101.lean#L754) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 28 条 · 数量上限](条文补录101.lean#L1067) · [第 29 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 33 条 · 备案报送路径与载明机关](条文补录7801.lean#L70) · [第 34 条 · 日数余量](条文补录002.lean#L97) · [第 35 条 · 日数余量](条文补录002.lean#L110) · [第 38 条 · 数量下限](条文补录101.lean#L1080) · [第 39 条 · 明示前提的承办核对](条文补录10601.lean#L97) · [第 40 条 · 列举情形之一](条文补录301.lean#L1805) · [第 41 条 · 日数余量](条文补录002.lean#L125) · [第 42 条 · 任一情形](条文补录002.lean#L138) |
| [辽宁省林业有害生物防治条例](原文/辽宁省林业有害生物防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56) | 52 | [第 2 条 · 地域和事项](条文补录301.lean#L1824) · [第 7 条 · 义务](行为规范003.lean#L253) · [第 9 条 · 义务](行为规范003.lean#L257) · [第 10 条 · 义务](行为规范003.lean#L261) · [第 11 条 · 阶段义务](条文补录501.lean#L808) · [第 12 条 · 义务](行为规范003.lean#L265) · [第 16 条 · 条件义务](条文补录401.lean#L1536) · [第 17 条 · 义务](行为规范003.lean#L269) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L845) · [第 31 条 · 并列义务](条文补录401.lean#L1549) · [第 34 条 · 擅自行为限制](条文补录1301.lean#L858) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L506) · [第 37 条 · 义务](行为规范003.lean#L273) · [第 41 条 · 义务](行为规范003.lean#L277) · [第 44 条 · 任一情形](条文补录002.lean#L153) · [第 45 条 · 罚款区间](条文补录002.lean#L171) · [第 46 条 · 罚款区间](条文补录002.lean#L184) · [第 47 条 · 罚款区间](数值规则.lean#L852) · [第 48 条 · 罚款区间](条文补录002.lean#L205) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1053) · [第 52 条 · 施行日](条文补录002.lean#L218) |
| [辽宁省林木种子管理条例](原文/辽宁省林木种子管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874) | 30 | [第 3 条 · 职责分工事项](条文补录801.lean#L701) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 5 条 · 义务](行为规范003.lean#L284) · [第 6 条 · 义务](行为规范003.lean#L288) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 8 条 · 义务](行为规范003.lean#L292) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 11 条 · 期限余量](数值规则.lean#L865) · [第 13 条 · 工作日数余量](条文补录002.lean#L231) · [第 14 条 · 事后授权分支核对](条文补录3701.lean#L488) · [第 16 条 · 工作日数余量](条文补录002.lean#L246) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L988) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 21 条 · 工作日数余量](条文补录002.lean#L262) · [第 23 条 · 制定编制主体](条文补录2201.lean#L896) · [第 24 条 · 条件义务](条文补录401.lean#L1562) · [第 25 条 · 可选行为及其限定核对](条文补录7601.lean#L828) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1078) · [第 27 条 · 条件义务](条文补录401.lean#L1575) · [第 29 条 · 列举行为行政处分核对](条文补录3401.lean#L166) |
| [辽宁省档案条例](原文/辽宁省档案条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录301.lean#L1840) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 4 条 · 并列三项任务](条文补录1101.lean#L897) · [第 5 条 · 支持事项](条文补录1501.lean#L628) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L642) · [第 7 条 · 并列两项任务](条文补录1101.lean#L910) · [第 8 条 · 分项义务](条文补录301.lean#L1857) · [第 9 条 · 分项义务](条文补录301.lean#L1879) · [第 10 条 · 分项义务](条文补录301.lean#L1897) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 12 条 · 明列依据与可选行为核对](条文补录7401.lean#L536) · [第 13 条 · 及时办理](条文补录1201.lean#L1001) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L296) · [第 15 条 · 会同职责核对](条文补录2801.lean#L559) · [第 16 条 · 依指定依据办理](条文补录1201.lean#L1014) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 18 条 · 阶段义务](条文补录501.lean#L821) · [第 19 条 · 并列义务](条文补录401.lean#L1588) · [第 21 条 · 并列五项任务](条文补录1101.lean#L923) · [第 22 条 · 及时办理](条文补录1201.lean#L1027) · [第 23 条 · 两项禁止](条文补录601.lean#L1392) · [第 24 条 · 分句条件义务](条文补录601.lean#L1405) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 26 条 · 规定要求核对](条文补录1401.lean#L507) · [第 27 条 · 规定要求核对](条文补录1401.lean#L520) · [第 28 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 29 条 · 并列三项任务](条文补录1101.lean#L936) · [第 31 条 · 规定要求核对](条文补录1401.lean#L533) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1091) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 34 条 · 列举前两项分别核对](条文补录6101.lean#L334) · [第 35 条 · 及时办理](条文补录1201.lean#L1040) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 37 条 · 法律法规转致](条文补录1001.lean#L1066) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1079) · [第 40 条 · 施行日](条文补录002.lean#L279) |
| [辽宁省母婴保健条例](原文/辽宁省母婴保健条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L306) · [第 4 条 · 义务](行为规范003.lean#L299) · [第 5 条 · 村居委员会职责](条文补录701.lean#L378) · [第 6 条 · 办理程度核对](条文补录2501.lean#L481) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 11 条 · 阶段义务](条文补录501.lean#L834) · [第 12 条 · 任一情形](条文补录002.lean#L292) · [第 14 条 · 义务](行为规范003.lean#L303) · [第 15 条 · 义务](行为规范003.lean#L307) · [第 16 条 · 条件义务](条文补录401.lean#L1601) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 21 条 · 义务](行为规范003.lean#L311) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L248) · [第 29 条 · 义务](行为规范003.lean#L315) · [第 32 条 · 阶段义务](条文补录501.lean#L847) · [第 33 条 · 阶段义务](条文补录501.lean#L860) · [第 34 条 · 阶段义务](条文补录501.lean#L873) · [第 35 条 · 制定文件](条文补录1601.lean#L1117) · [第 36 条 · 主体许可行为](条文补录901.lean#L1091) · [第 39 条 · 任一情形](条文补录002.lean#L308) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L389) · [第 45 条 · 文书及材料核对](条文补录3001.lean#L207) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L1092) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L634) |
| [辽宁省民办教育促进条例](原文/辽宁省民办教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 义务](行为规范003.lean#L322) · [第 5 条 · 义务](行为规范003.lean#L326) · [第 6 条 · 条件义务](条文补录401.lean#L1614) · [第 7 条 · 制定编制主体](条文补录2201.lean#L909) · [第 8 条 · 日数余量](条文补录002.lean#L324) · [第 9 条 · 规定要求核对](条文补录1401.lean#L546) · [第 10 条 · 日数余量](条文补录002.lean#L343) · [第 11 条 · 期限余量](数值规则.lean#L879) · [第 12 条 · 义务](行为规范003.lean#L330) · [第 13 条 · 义务](行为规范003.lean#L334) · [第 15 条 · 义务](行为规范003.lean#L338) · [第 16 条 · 主体许可行为](条文补录901.lean#L1104) · [第 17 条 · 义务](行为规范003.lean#L342) · [第 18 条 · 义务](行为规范003.lean#L346) · [第 19 条 · 同案两步履行核对](条文补录6001.lean#L400) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1130) · [第 21 条 · 义务](行为规范003.lean#L350) · [第 22 条 · 日数余量](条文补录002.lean#L356) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 24 条 · 制定编制主体](条文补录2201.lean#L922) · [第 25 条 · 两项措施逐项核对](条文补录10401.lean#L430) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L545) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 30 条 · 日数余量](条文补录002.lean#L369) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L492) |
| [辽宁省气象灾害防御条例](原文/辽宁省气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a) | 34 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L296) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L572) · [第 5 条 · 直接负责事项](条文补录801.lean#L716) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L532) · [第 7 条 · 会同办理](条文补录1201.lean#L1053) · [第 9 条 · 及时办理](条文补录1201.lean#L1066) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 11 条 · 并列四项任务](条文补录1101.lean#L949) · [第 12 条 · 并列两项任务](条文补录1101.lean#L962) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 15 条 · 加强工作](条文补录1701.lean#L415) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L545) · [第 17 条 · 在字限定与同案行为核对](条文补录8101.lean#L311) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L884) · [第 21 条 · 加强工作](条文补录1701.lean#L428) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L558) · [第 23 条 · 分句条件义务](条文补录601.lean#L1418) · [第 24 条 · 及时办理](条文补录1201.lean#L1079) · [第 25 条 · 义务](行为规范003.lean#L357) · [第 26 条 · 分句条件义务](条文补录601.lean#L1431) · [第 27 条 · 义务与禁止](条文补录601.lean#L1444) · [第 28 条 · 鼓励事项](条文补录1501.lean#L656) · [第 29 条 · 义务](行为规范003.lean#L361) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 32 条 · 罚款区间](数值规则.lean#L892) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L191) · [第 34 条 · 施行日](条文补录002.lean#L384) |
| [辽宁省水产苗种管理条例](原文/辽宁省水产苗种管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 5 条 · 义务](行为规范003.lean#L368) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [第 8 条 · 义务](行为规范003.lean#L372) · [第 9 条 · 义务](行为规范003.lean#L376) · [第 10 条 · 义务](行为规范003.lean#L380) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 14 条 · 全部条件](条文补录002.lean#L397) · [第 15 条 · 义务](行为规范003.lean#L384) · [第 18 条 · 义务](行为规范003.lean#L388) · [第 20 条 · 期限余量](数值规则.lean#L905) · [第 21 条 · 普遍禁止](条文补录701.lean#L404) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1143) · [第 23 条 · 任一情形](条文补录002.lean#L414) · [第 24 条 · 任一情形](条文补录002.lean#L430) · [第 25 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) |
| [辽宁省水利工程管理条例](原文/辽宁省水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 地域和事项](条文补录301.lean#L1918) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L585) · [第 4 条 · 职责分工事项](条文补录801.lean#L731) · [第 5 条 · 并列两项任务](条文补录1101.lean#L975) · [第 6 条 · 阶段义务](条文补录501.lean#L886) · [第 7 条 · 规划方案核对](条文补录1401.lean#L559) · [第 8 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L494) · [第 10 条 · 依规办理核对](条文补录3801.lean#L320) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 13 条 · 条件禁止](条文补录401.lean#L1627) · [第 14 条 · 数量下限](条文补录101.lean#L1095) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L1169) · [第 17 条 · 鼓励事项](条文补录1501.lean#L670) · [第 20 条 · 决定审批主体](条文补录2201.lean#L935) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L507) · [第 24 条 · 清单禁止适用](条文补录2001.lean#L377) · [第 26 条 · 分句条件义务](条文补录601.lean#L1457) · [第 27 条 · 登记备案要求](条文补录2401.lean#L232) · [第 28 条 · 依规办理核对](条文补录3801.lean#L334) · [第 29 条 · 鼓励事项](条文补录1501.lean#L684) · [第 30 条 · 明列事项的承办核对](条文补录10601.lean#L114) · [第 31 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 32 条 · 义务](行为规范003.lean#L395) · [第 33 条 · 义务](行为规范003.lean#L399) · [第 34 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 36 条 · 禁止](行为规范003.lean#L403) · [第 38 条 · 罚款区间](数值规则.lean#L919) · [第 40 条 · 罚款区间](条文补录002.lean#L446) · [第 41 条 · 罚款区间](条文补录002.lean#L459) · [第 42 条 · 任一情形](条文补录002.lean#L476) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L403) · [第 45 条 · 施行日](条文补录002.lean#L492) |
| [辽宁省水土保持条例](原文/辽宁省水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L911) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L348) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L311) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 5 条 · 直接负责事项](条文补录801.lean#L746) · [第 6 条 · 义务](行为规范003.lean#L410) · [第 7 条 · 义务](行为规范003.lean#L414) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L571) · [第 11 条 · 协调关系核对](条文补录2701.lean#L363) · [第 12 条 · 规划方案核对](条文补录1401.lean#L572) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 15 条 · 列举前两项归类核对](条文补录6101.lean#L351) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 20 条 · 数量上限](条文补录101.lean#L1108) · [第 21 条 · 分项义务](条文补录301.lean#L1936) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 25 条 · 并列行为核对](条文补录2301.lean#L432) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 28 条 · 在字限定与同案行为核对](条文补录8101.lean#L326) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 30 条 · 义务](行为规范003.lean#L418) · [第 31 条 · 办理管理主体](条文补录2201.lean#L948) · [第 33 条 · 办理管理主体](条文补录2201.lean#L961) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 36 条 · 开展活动](条文补录1701.lean#L441) · [第 37 条 · 义务](行为规范003.lean#L422) · [第 38 条 · 责令事项核对](条文补录2601.lean#L278) · [第 39 条 · 责令改正主体](条文补录2201.lean#L974) · [第 42 条 · 限期指令核对](条文补录2601.lean#L292) · [第 43 条 · 限期指令核对](条文补录2601.lean#L306) · [第 44 条 · 任一情形](条文补录002.lean#L505) · [第 45 条 · 处罚转致核对](条文补录3301.lean#L110) |
| [辽宁省水文条例](原文/辽宁省水文条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L1954) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1195) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L160) · [第 5 条 · 加强工作](条文补录1701.lean#L454) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 7 条 · 依法办理主体核对](条文补录5501.lean#L110) · [第 8 条 · 规划方案核对](条文补录1401.lean#L585) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 10 条 · 义务](行为规范003.lean#L429) · [第 11 条 · 义务](行为规范003.lean#L433) · [第 12 条 · 义务](行为规范003.lean#L437) · [第 13 条 · 决定审批主体](条文补录2201.lean#L987) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 16 条 · 组织职责核对](条文补录2801.lean#L611) · [第 17 条 · 组织实施主体](条文补录2201.lean#L1000) · [第 18 条 · 制度运行与推行核对](条文补录7201.lean#L161) · [第 19 条 · 并列三项任务](条文补录1101.lean#L988) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 21 条 · 禁止](行为规范003.lean#L441) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L899) · [第 23 条 · 并列义务](条文补录401.lean#L1640) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 27 条 · 罚款区间](数值规则.lean#L932) · [第 28 条 · 罚款区间](条文补录002.lean#L524) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L417) · [第 30 条 · 处罚转致核对](条文补录3301.lean#L124) |
| [辽宁省水污染防治条例](原文/辽宁省水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L266) · [第 4 条 · 及时办理](条文补录1201.lean#L1092) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L417) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 8 条 · 明示途径核对](条文补录2701.lean#L389) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L1208) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 13 条 · 及时办理](条文补录1201.lean#L1105) · [第 14 条 · 数量下限](条文补录101.lean#L1121) · [第 16 条 · 会同办理](条文补录1201.lean#L1118) · [第 17 条 · 分项禁止](条文补录301.lean#L1970) · [第 18 条 · 条件义务](条文补录401.lean#L1653) · [第 19 条 · 办理依据核对](条文补录3801.lean#L362) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 21 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 22 条 · 条件义务](条文补录401.lean#L1666) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 24 条 · 将字限定与同案行为核对](条文补录8101.lean#L341) · [第 25 条 · 条件义务](条文补录401.lean#L1679) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L597) · [第 28 条 · 义务](行为规范003.lean#L448) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 31 条 · 条件义务](条文补录401.lean#L1692) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L516) · [第 35 条 · 普遍禁止](条文补录701.lean#L430) · [第 36 条 · 分项禁止](条文补录301.lean#L1991) · [第 37 条 · 分项禁止](条文补录302.lean#L14) · [第 38 条 · 分项禁止](条文补录302.lean#L37) · [第 39 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 40 条 · 制定文件](条文补录1601.lean#L1234) · [第 41 条 · 义务](行为规范003.lean#L452) · [第 42 条 · 许可条件与依据](条文补录2101.lean#L558) · [第 43 条 · 任一情形](条文补录002.lean#L542) · [第 44 条 · 罚款区间](条文补录002.lean#L561) · [第 45 条 · 罚款区间](条文补录002.lean#L577) · [第 46 条 · 罚款区间](条文补录002.lean#L595) · [第 47 条 · 罚款区间](条文补录002.lean#L608) · [第 48 条 · 罚款区间](数值规则.lean#L945) · [第 49 条 · 罚款区间](条文补录002.lean#L621) · [第 50 条 · 罚款区间](条文补录002.lean#L634) · [第 51 条 · 处罚转致核对](条文补录3301.lean#L138) |
| [辽宁省河道管理条例](原文/辽宁省河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156) | 41 | [第 2 条 · 地域和事项](条文补录302.lean#L59) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L624) · [第 5 条 · 义务](行为规范003.lean#L459) · [第 6 条 · 按项核对办理规定](条文补录9301.lean#L488) · [第 7 条 · 加强工作](条文补录1701.lean#L467) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L537) · [第 9 条 · 办理管理主体](条文补录2201.lean#L1013) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L1470) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L284) · [第 18 条 · 普遍禁止](条文补录701.lean#L443) · [第 19 条 · 义务](行为规范003.lean#L463) · [第 20 条 · 衔接关系核对](条文补录2701.lean#L402) · [第 21 条 · 条件义务](条文补录401.lean#L1705) · [第 22 条 · 分句条件义务](条文补录601.lean#L1483) · [第 23 条 · 条件义务](条文补录401.lean#L1718) · [第 24 条 · 义务](行为规范003.lean#L467) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L415) · [第 26 条 · 数量上限](条文补录101.lean#L1133) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L571) · [第 28 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 29 条 · 义务](行为规范003.lean#L471) · [第 30 条 · 义务与禁止](条文补录601.lean#L1496) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 32 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 33 条 · 义务](行为规范003.lean#L475) · [第 34 条 · 义务](行为规范003.lean#L479) · [第 35 条 · 并列义务](条文补录401.lean#L1731) · [第 36 条 · 罚款区间](数值规则.lean#L958) · [第 37 条 · 罚款区间](条文补录002.lean#L651) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1105) · [第 40 条 · 法律法规转致](条文补录1001.lean#L1118) · [第 41 条 · 施行日](条文补录002.lean#L664) |
| [辽宁省河长湖长制条例](原文/辽宁省河长湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1247) · [第 6 条 · 分项义务](条文补录302.lean#L75) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L552) · [第 8 条 · 公告发布主体](条文补录2201.lean#L1026) · [第 9 条 · 分项义务](条文补录302.lean#L98) · [第 10 条 · 分项义务](条文补录302.lean#L118) · [第 11 条 · 分项义务](条文补录302.lean#L138) · [第 12 条 · 分项义务](条文补录302.lean#L157) · [第 13 条 · 分项义务](条文补录302.lean#L177) · [第 14 条 · 履行时间限定核对](条文补录6201.lean#L170) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L696) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L623) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1260) · [第 18 条 · 加强工作](条文补录1701.lean#L480) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1053) · [第 20 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 21 条 · 周期办理](条文补录1201.lean#L1131) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 23 条 · 及时办理](条文补录1201.lean#L1144) · [第 25 条 · 任一情形](条文补录002.lean#L677) |
| [辽宁省法律援助条例](原文/辽宁省法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817a9a35842) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L956) · [第 2 条 · 地域和事项](条文补录302.lean#L197) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L456) · [第 4 条 · 直接负责事项](条文补录801.lean#L761) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 8 条 · 列举情形择一核对](条文补录4201.lean#L431) · [第 9 条 · 可选申请及提议](条文补录3101.lean#L768) · [第 10 条 · 任一情形](条文补录002.lean#L693) · [第 11 条 · 日数余量](条文补录002.lean#L710) · [第 12 条 · 条件义务](条文补录401.lean#L1744) · [第 14 条 · 日数余量](条文补录002.lean#L729) · [第 15 条 · 清单义务适用](条文补录2001.lean#L391) · [第 16 条 · 任一情形](条文补录002.lean#L747) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L1509) · [第 18 条 · 工作日数余量](条文补录002.lean#L767) · [第 19 条 · 任一情形](条文补录002.lean#L785) · [第 21 条 · 期限余量](数值规则.lean#L971) · [第 22 条 · 列举情形之一](条文补录302.lean#L213) · [第 23 条 · 任一情形](条文补录002.lean#L802) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 25 条 · 日数余量](条文补录002.lean#L819) · [第 26 条 · 义务](行为规范003.lean#L486) · [第 27 条 · 制定编制主体](条文补录2201.lean#L1039) · [第 29 条 · 逐项权利核对](条文补录4301.lean#L284) · [第 30 条 · 分项义务](条文补录302.lean#L237) · [第 31 条 · 逐项权利核对](条文补录4301.lean#L300) · [第 32 条 · 分项义务](条文补录302.lean#L259) · [第 33 条 · 条件义务](条文补录401.lean#L1757) · [第 36 条 · 责令事项核对](条文补录2601.lean#L320) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L1131) · [第 40 条 · 分项释义同一对象核对](条文补录9201.lean#L146) |
| [辽宁省法治宣传教育条例](原文/辽宁省法治宣传教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L282) · [第 2 条 · 地域和事项](条文补录302.lean#L278) · [第 4 条 · 鼓励事项](条文补录1501.lean#L698) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L41) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 11 条 · 分句条件义务](条文补录601.lean#L1522) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L1299) · [第 13 条 · 义务](行为规范001.lean#L457) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [第 15 条 · 义务](行为规范001.lean#L461) · [第 16 条 · 周期办理](条文补录1201.lean#L1157) · [第 17 条 · 义务](行为规范001.lean#L465) · [第 18 条 · 义务](行为规范001.lean#L469) · [第 21 条 · 义务](行为规范001.lean#L473) · [第 22 条 · 加强工作](条文补录1701.lean#L493) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 24 条 · 义务](行为规范001.lean#L477) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L1312) · [第 27 条 · 结合情形核对](条文补录2701.lean#L441) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 29 条 · 义务限定核对·行为方式](条文补录10001.lean#L117) · [第 30 条 · 鼓励事项](条文补录1501.lean#L712) · [第 31 条 · 明示途径核对](条文补录2701.lean#L454) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L1325) · [第 33 条 · 主体许可行为](条文补录901.lean#L1117) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L459) |
| [辽宁省流动人口管理条例](原文/辽宁省流动人口管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L375) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 8 条 · 阶段义务](条文补录501.lean#L912) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 12 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 13 条 · 明示办理依据核对](条文补录6301.lean#L58) · [第 14 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 17 条 · 罚款上限](条文补录101.lean#L1145) · [第 18 条 · 罚款上限](条文补录101.lean#L1158) · [第 20 条 · 义务](行为规范001.lean#L484) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L666) |
| [辽宁省测绘地理信息条例](原文/辽宁省测绘地理信息条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1) | 40 | [第 2 条 · 遵守执行核对](条文补录3801.lean#L376) · [第 3 条 · 并列行为核对](条文补录2301.lean#L446) · [第 5 条 · 鼓励职责核对](条文补录2801.lean#L637) · [第 6 条 · 加强工作](条文补录1701.lean#L506) · [第 7 条 · 义务](行为规范003.lean#L493) · [第 8 条 · 分项义务](条文补录302.lean#L294) · [第 9 条 · 义务](行为规范003.lean#L497) · [第 10 条 · 禁止](行为规范003.lean#L501) · [第 11 条 · 义务](行为规范003.lean#L505) · [第 14 条 · 数量上限](条文补录101.lean#L1171) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 16 条 · 并列行为核对](条文补录2301.lean#L460) · [第 17 条 · 条件义务](条文补录401.lean#L1770) · [第 18 条 · 义务](行为规范003.lean#L509) · [第 19 条 · 义务](行为规范003.lean#L513) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1535) · [第 21 条 · 期限余量](数值规则.lean#L988) · [第 22 条 · 阶段义务](条文补录501.lean#L925) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L1170) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 25 条 · 义务](行为规范003.lean#L517) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 27 条 · 并列义务](条文补录401.lean#L1783) · [第 28 条 · 条件义务](条文补录401.lean#L1796) · [第 29 条 · 义务](行为规范003.lean#L521) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 31 条 · 义务](行为规范003.lean#L525) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L649) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L356) · [第 34 条 · 义务](行为规范003.lean#L529) · [第 35 条 · 义务](行为规范003.lean#L533) · [第 36 条 · 义务](行为规范003.lean#L537) · [第 37 条 · 义务](行为规范003.lean#L541) · [第 38 条 · 责令事项核对](条文补录2601.lean#L334) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L473) |
| [辽宁省海洋渔业船舶安全条例](原文/辽宁省海洋渔业船舶安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L389) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 5 条 · 并列四项任务](条文补录1101.lean#L1092) · [第 6 条 · 义务](行为规范003.lean#L548) · [第 7 条 · 义务](行为规范003.lean#L552) · [第 8 条 · 分项禁止](条文补录302.lean#L312) · [第 9 条 · 义务](行为规范003.lean#L556) · [第 10 条 · 并列行为核对](条文补录2301.lean#L474) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [第 12 条 · 清单义务适用](条文补录2001.lean#L405) · [第 13 条 · 分项义务](条文补录302.lean#L333) · [第 15 条 · 义务](行为规范003.lean#L560) · [第 16 条 · 两项禁止](条文补录601.lean#L1548) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [第 18 条 · 条件义务](条文补录401.lean#L1809) · [第 19 条 · 义务](行为规范003.lean#L564) · [第 21 条 · 会同办理](条文补录1201.lean#L1183) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 25 条 · 罚款区间](条文补录002.lean#L834) · [第 26 条 · 罚款区间](条文补录002.lean#L847) · [第 27 条 · 罚款区间](条文补录002.lean#L860) · [第 29 条 · 罚款区间](条文补录002.lean#L873) · [第 30 条 · 罚款区间](条文补录002.lean#L887) · [第 31 条 · 罚款区间](数值规则.lean#L1003) · [第 32 条 · 任一情形](条文补录002.lean#L900) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 34 条 · 参照执行与事项核对](条文补录8501.lean#L403) |
| [辽宁省消费者权益保护条例](原文/辽宁省消费者权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L390) · [第 3 条 · 原则适用核对](条文补录3801.lean#L404) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L415) · [第 6 条 · 主体权利行使](条文补录901.lean#L1130) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 8 条 · 分句条件义务](条文补录601.lean#L1561) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L430) · [第 12 条 · 立即办理](条文补录1201.lean#L1196) · [第 13 条 · 明示记载内容核对](条文补录3001.lean#L220) · [第 14 条 · 阶段义务](条文补录501.lean#L938) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L1338) · [第 16 条 · 禁止行为与对象同案核对](条文补录7601.lean#L956) · [第 18 条 · 日数余量](条文补录002.lean#L923) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L1351) · [第 20 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 21 条 · 禁止行为](条文补录002.lean#L938) · [第 22 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L117) · [第 23 条 · 任一情形](条文补录002.lean#L962) · [第 25 条 · 提前量](条文补录101.lean#L1188) · [第 27 条 · 义务](行为规范003.lean#L571) · [第 28 条 · 两项禁止](条文补录601.lean#L1574) · [第 29 条 · 任一情形](条文补录002.lean#L981) · [第 30 条 · 阶段禁止](条文补录501.lean#L951) · [第 31 条 · 条件义务](条文补录401.lean#L1822) · [第 32 条 · 另有规定转致核对](条文补录3301.lean#L152) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L321) · [第 35 条 · 义务](行为规范003.lean#L575) · [第 36 条 · 义务](行为规范003.lean#L579) · [第 37 条 · 义务](行为规范003.lean#L583) · [第 38 条 · 逐项可选行为核对](条文补录7901.lean#L139) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L533) · [第 42 条 · 条件许可行为](条文补录901.lean#L1143) · [第 43 条 · 许可条件与依据](条文补录2101.lean#L597) · [第 44 条 · 期限余量](数值规则.lean#L1016) · [第 45 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 46 条 · 工作日数余量](条文补录002.lean#L999) · [第 47 条 · 工作日数余量](条文补录002.lean#L1013) · [第 48 条 · 日数余量](条文补录002.lean#L1026) · [第 49 条 · 同案两步履行核对](条文补录6001.lean#L445) · [第 50 条 · 法律法规转致](条文补录1001.lean#L1144) · [第 51 条 · 可选行为及其限定核对](条文补录7601.lean#L972) · [第 52 条 · 法律法规转致](条文补录1001.lean#L1157) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1170) · [第 57 条 · 列举行为行政处分核对](条文补录3401.lean#L180) · [第 58 条 · 参照执行与事项核对](条文补录8501.lean#L417) |
| [辽宁省消防条例](原文/辽宁省消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 地域和事项](条文补录302.lean#L355) · [第 4 条 · 各级职责](条文补录701.lean#L469) · [第 6 条 · 义务](行为规范003.lean#L590) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L316) · [第 10 条 · 清单义务适用](条文补录2001.lean#L419) · [第 12 条 · 村居委员会职责](条文补录701.lean#L482) · [第 15 条 · 义务](行为规范003.lean#L594) · [第 17 条 · 分句条件义务](条文补录601.lean#L1587) · [第 20 条 · 义务](行为规范003.lean#L598) · [第 21 条 · 条件义务](条文补录402.lean#L15) · [第 22 条 · 分句条件义务](条文补录601.lean#L1600) · [第 23 条 · 条件义务](条文补录402.lean#L28) · [第 24 条 · 禁止行为](条文补录002.lean#L1040) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 28 条 · 鼓励事项](条文补录1501.lean#L726) · [第 30 条 · 条件义务](条文补录402.lean#L41) · [第 34 条 · 鼓励事项](条文补录1501.lean#L740) · [第 35 条 · 义务](行为规范003.lean#L602) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 37 条 · 义务](行为规范003.lean#L606) · [第 39 条 · 加强工作](条文补录1701.lean#L519) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L1209) · [第 42 条 · 办理管理主体](条文补录2201.lean#L1052) · [第 43 条 · 周期办理](条文补录1201.lean#L1222) · [第 45 条 · 立即办理](条文补录1201.lean#L1235) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 48 条 · 同案履行及禁止核对](条文补录6001.lean#L460) · [第 49 条 · 条件义务](条文补录402.lean#L54) · [第 50 条 · 另有规定转致核对](条文补录3301.lean#L166) · [第 52 条 · 期限余量](数值规则.lean#L1029) · [第 53 条 · 会同办理](条文补录1201.lean#L1248) · [第 54 条 · 工作日数余量](条文补录002.lean#L1057) · [第 55 条 · 义务](行为规范003.lean#L610) · [第 56 条 · 义务](行为规范003.lean#L614) · [第 58 条 · 依指定依据办理](条文补录1201.lean#L1261) · [第 59 条 · 加强工作](条文补录1701.lean#L532) · [第 60 条 · 鼓励事项](条文补录1501.lean#L754) · [第 61 条 · 任一情形](条文补录002.lean#L1073) · [第 62 条 · 任一情形](条文补录002.lean#L1088) · [第 63 条 · 任一情形](条文补录002.lean#L1103) · [第 64 条 · 罚款区间](条文补录002.lean#L1118) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L1183) · [第 66 条 · 列举行为处分核对](条文补录3401.lean#L194) · [第 67 条 · 施行日](条文补录002.lean#L1131) |
| [辽宁省涉案物品估价管理条例](原文/辽宁省涉案物品估价管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4) | 24 | [第 3 条 · 地域和事项](条文补录302.lean#L371) · [第 6 条 · 义务](行为规范003.lean#L621) · [第 7 条 · 条件与规范方向核对](条文补录7001.lean#L206) · [第 8 条 · 另有规定援引核对](条文补录8001.lean#L206) · [第 9 条 · 并列行为核对](条文补录2301.lean#L488) · [第 11 条 · 期限余量](数值规则.lean#L1042) · [第 12 条 · 日数余量](条文补录002.lean#L1144) · [第 18 条 · 司法机关追究分支](条文补录1001.lean#L1196) · [第 20 条 · 司法机关追究分支](条文补录1001.lean#L1209) |
| [辽宁省清真食品生产经营管理条例](原文/辽宁省清真食品生产经营管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ee7e49d2) | 28 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L300) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L161) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L418) · [第 4 条 · 职责分工事项](条文补录801.lean#L776) · [第 5 条 · 层级履行核对](条文补录4701.lean#L163) · [第 6 条 · 全部条件](条文补录002.lean#L1157) · [第 7 条 · 条件禁止](条文补录402.lean#L67) · [第 8 条 · 期限余量](数值规则.lean#L1057) · [第 9 条 · 条件义务](条文补录402.lean#L80) · [第 10 条 · 普遍禁止](条文补录701.lean#L495) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1053) · [第 13 条 · 并列行为核对](条文补录2301.lean#L502) · [第 14 条 · 组织实施主体](条文补录2201.lean#L1065) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L988) · [第 18 条 · 条件义务](条文补录402.lean#L93) · [第 20 条 · 罚款区间](条文补录002.lean#L1173) · [第 21 条 · 罚款区间](条文补录002.lean#L1194) · [第 22 条 · 任一情形](条文补录002.lean#L1207) · [第 23 条 · 罚款区间](条文补录002.lean#L1229) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L1222) · [第 26 条 · 责令事项核对](条文补录2601.lean#L348) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L530) |
| [辽宁省渔业船舶监督检验条例](原文/辽宁省渔业船舶监督检验条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898) | 23 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L1031) · [第 4 条 · 原则适用核对](条文补录3801.lean#L432) · [第 7 条 · 日数余量](条文补录002.lean#L1242) · [第 8 条 · 日数余量](条文补录002.lean#L1259) · [第 9 条 · 期限余量](数值规则.lean#L1070) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 11 条 · 并列行为核对](条文补录2301.lean#L516) · [第 16 条 · 义务](行为规范003.lean#L628) · [第 17 条 · 义务与禁止](条文补录601.lean#L1613) · [第 18 条 · 条件许可行为](条文补录901.lean#L1156) · [第 19 条 · 任一情形](条文补录002.lean#L1274) · [第 21 条 · 义务](行为规范003.lean#L632) |
| [辽宁省渔港管理条例](原文/辽宁省渔港管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L446) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 5 条 · 直接负责事项](条文补录801.lean#L791) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 8 条 · 条件义务](条文补录402.lean#L106) · [第 10 条 · 事项发生阶段核对](条文补录7001.lean#L221) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L546) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L544) · [第 18 条 · 阶段禁止](条文补录501.lean#L964) · [第 19 条 · 办理管理主体](条文补录2201.lean#L1078) · [第 20 条 · 任一情形](条文补录002.lean#L1290) · [第 21 条 · 任一情形](条文补录002.lean#L1308) · [第 22 条 · 司法机关追究分支](条文补录1001.lean#L1235) · [第 23 条 · 司法机关追究分支](条文补录1001.lean#L1248) · [第 26 条 · 可选参照与事项核对](条文补录8501.lean#L431) |
| [辽宁省渔船管理条例](原文/辽宁省渔船管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921) | 54 | [第 4 条 · 义务](行为规范001.lean#L491) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 38 条 · 禁止](行为规范001.lean#L495) · [第 43 条 · 履行方式限定核对](条文补录6201.lean#L186) · [第 51 条 · 司法机关追究分支](条文补录1001.lean#L1261) |
| [辽宁省湿地保护条例](原文/辽宁省湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e) | 42 | [第 2 条 · 数量上限](条文补录101.lean#L1200) · [第 3 条 · 并列原则核对](条文补录1401.lean#L598) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 5 条 · 直接负责事项](条文补录801.lean#L806) · [第 6 条 · 义务](行为规范003.lean#L639) · [第 7 条 · 并列依据核对](条文补录2301.lean#L530) · [第 8 条 · 周期办理](条文补录1201.lean#L1274) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L559) · [第 10 条 · 登记备案要求](条文补录2401.lean#L245) · [第 11 条 · 义务](行为规范003.lean#L643) · [第 12 条 · 义务](行为规范003.lean#L647) · [第 13 条 · 义务](行为规范003.lean#L651) · [第 14 条 · 分句条件义务](条文补录601.lean#L1626) · [第 15 条 · 数量上限](条文补录101.lean#L1213) · [第 16 条 · 义务](行为规范003.lean#L655) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 18 条 · 禁止行为](条文补录002.lean#L1329) · [第 20 条 · 普遍禁止](条文补录701.lean#L521) · [第 21 条 · 义务](行为规范003.lean#L659) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 23 条 · 义务](行为规范003.lean#L663) · [第 26 条 · 义务](行为规范003.lean#L667) · [第 27 条 · 主体许可行为](条文补录901.lean#L1169) · [第 28 条 · 标准规范核对](条文补录1401.lean#L611) · [第 29 条 · 办理程度核对](条文补录2501.lean#L572) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1105) · [第 32 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 33 条 · 阶段义务](条文补录501.lean#L977) · [第 34 条 · 义务](行为规范003.lean#L671) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1118) · [第 36 条 · 加强工作](条文补录1701.lean#L545) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 39 条 · 罚款区间](数值规则.lean#L1083) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1274) · [第 41 条 · 法律法规转致](条文补录1001.lean#L1287) · [第 42 条 · 施行日](条文补录002.lean#L1347) |
| [辽宁省煤矿安全生产监督管理条例](原文/辽宁省煤矿安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7) | 40 | [第 2 条 · 地域和事项](条文补录302.lean#L387) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 5 条 · 职责分工事项](条文补录801.lean#L821) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L191) · [第 7 条 · 义务](行为规范003.lean#L678) · [第 9 条 · 数量下限](条文补录101.lean#L1225) · [第 10 条 · 义务](行为规范003.lean#L682) · [第 11 条 · 分项义务](条文补录302.lean#L403) · [第 13 条 · 条件义务](条文补录402.lean#L119) · [第 14 条 · 义务](行为规范003.lean#L686) · [第 15 条 · 义务](行为规范003.lean#L690) · [第 16 条 · 义务](行为规范003.lean#L694) · [第 17 条 · 义务](行为规范003.lean#L698) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1131) · [第 19 条 · 阶段义务](条文补录501.lean#L990) · [第 20 条 · 义务](行为规范003.lean#L702) · [第 21 条 · 义务](行为规范003.lean#L706) · [第 23 条 · 义务](行为规范003.lean#L710) · [第 24 条 · 义务](行为规范003.lean#L714) · [第 27 条 · 义务](行为规范003.lean#L718) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L1287) · [第 29 条 · 义务](行为规范003.lean#L722) · [第 31 条 · 罚款区间](数值规则.lean#L1096) · [第 32 条 · 罚款区间](条文补录002.lean#L1360) · [第 33 条 · 罚款区间](条文补录002.lean#L1376) · [第 34 条 · 任一情形](条文补录002.lean#L1390) · [第 35 条 · 责令事项核对](条文补录2601.lean#L362) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1300) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L208) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L1118) |
| [辽宁省爱国卫生管理条例](原文/辽宁省爱国卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bce5c4269) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L102) · [第 6 条 · 义务](行为规范003.lean#L729) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L732) · [第 9 条 · 义务](行为规范003.lean#L733) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L676) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L206) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L534) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L192) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L221) · [第 20 条 · 义务与禁止](条文补录601.lean#L1639) · [第 22 条 · 罚款区间](数值规则.lean#L1109) · [第 23 条 · 罚款区间](条文补录002.lean#L1405) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1313) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L1326) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L467) |
| [辽宁省牛河梁遗址保护条例](原文/辽宁省牛河梁遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 直接负责事项](条文补录801.lean#L836) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 6 条 · 义务](行为规范003.lean#L740) · [第 7 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 9 条 · 阶段义务](条文补录501.lean#L1003) · [第 10 条 · 义务](行为规范003.lean#L744) · [第 11 条 · 义务](行为规范003.lean#L748) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L750) · [第 13 条 · 登记备案要求](条文补录2401.lean#L258) · [第 14 条 · 义务](行为规范003.lean#L752) · [第 15 条 · 支持职责核对](条文补录2801.lean#L689) · [第 16 条 · 鼓励事项](条文补录1501.lean#L768) · [第 17 条 · 义务](行为规范003.lean#L756) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L1339) · [第 19 条 · 罚款上限](条文补录101.lean#L1237) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1352) · [第 21 条 · 施行日](条文补录002.lean#L1422) |
| [辽宁省物业管理条例](原文/辽宁省物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65) | 88 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 地域和事项](条文补录302.lean#L428) · [第 3 条 · 原则适用核对](条文补录3801.lean#L460) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1390) · [第 5 条 · 职责分工事项](条文补录801.lean#L851) · [第 6 条 · 村居委员会职责](条文补录701.lean#L547) · [第 7 条 · 义务](行为规范003.lean#L763) · [第 8 条 · 条件义务](条文补录402.lean#L132) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L1652) · [第 10 条 · 数量下限](条文补录101.lean#L1248) · [第 11 条 · 义务](行为规范003.lean#L767) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 14 条 · 阶段义务](条文补录501.lean#L1016) · [第 15 条 · 条件义务](条文补录402.lean#L145) · [第 18 条 · 列举条件择一核对](条文补录4201.lean#L487) · [第 19 条 · 日数余量](条文补录002.lean#L1435) · [第 20 条 · 办理管理主体](条文补录2201.lean#L1091) · [第 21 条 · 日数余量](条文补录002.lean#L1449) · [第 22 条 · 清单义务适用](条文补录2001.lean#L433) · [第 23 条 · 日数余量](条文补录002.lean#L1464) · [第 24 条 · 按项核对审议与决定事项](条文补录9301.lean#L522) · [第 25 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 26 条 · 列举情形之一](条文补录302.lean#L444) · [第 27 条 · 分句条件义务](条文补录601.lean#L1665) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L768) · [第 29 条 · 可选组织及规划](条文补录3101.lean#L782) · [第 31 条 · 日数余量](条文补录002.lean#L1485) · [第 32 条 · 日数余量](条文补录002.lean#L1506) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 34 条 · 分项义务](条文补录302.lean#L464) · [第 35 条 · 期限余量](数值规则.lean#L1125) · [第 36 条 · 条件义务](条文补录402.lean#L158) · [第 37 条 · 分项禁止](条文补录302.lean#L488) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 40 条 · 日数余量](条文补录002.lean#L1526) · [第 41 条 · 义务](行为规范003.lean#L771) · [第 42 条 · 会同分工核对](条文补录4401.lean#L76) · [第 43 条 · 阶段义务](条文补录501.lean#L1029) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L1678) · [第 45 条 · 分句条件义务](条文补录601.lean#L1691) · [第 46 条 · 日数余量](条文补录002.lean#L1541) · [第 47 条 · 义务](行为规范003.lean#L775) · [第 48 条 · 列举前两项归类核对](条文补录6101.lean#L368) · [第 50 条 · 阶段义务](条文补录501.lean#L1042) · [第 51 条 · 数量下限](条文补录101.lean#L1259) · [第 52 条 · 数量下限](条文补录101.lean#L1272) · [第 53 条 · 按项核对办理要求](条文补录9301.lean#L539) · [第 54 条 · 阶段禁止](条文补录501.lean#L1055) · [第 56 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 57 条 · 数量上限](条文补录101.lean#L1284) · [第 58 条 · 义务](行为规范003.lean#L779) · [第 60 条 · 日数余量](条文补录002.lean#L1562) · [第 61 条 · 义务](行为规范003.lean#L783) · [第 62 条 · 数量下限](条文补录101.lean#L1297) · [第 63 条 · 义务](行为规范003.lean#L787) · [第 65 条 · 条件义务](条文补录402.lean#L171) · [第 66 条 · 禁止行为与对象同案核对](条文补录7601.lean#L1020) · [第 67 条 · 并列行为核对](条文补录2301.lean#L544) · [第 68 条 · 禁止](行为规范003.lean#L791) · [第 69 条 · 数量上限](条文补录101.lean#L1311) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L1704) · [第 71 条 · 分项禁止](条文补录302.lean#L510) · [第 72 条 · 条件与行为同案核对](条文补录8201.lean#L56) · [第 74 条 · 义务](行为规范003.lean#L795) · [第 75 条 · 条件义务](条文补录402.lean#L184) · [第 76 条 · 义务事项明示除外核对](条文补录8601.lean#L65) · [第 77 条 · 分句条件义务](条文补录601.lean#L1717) · [第 79 条 · 数量下限](条文补录101.lean#L1323) · [第 80 条 · 并列义务](条文补录402.lean#L197) · [第 81 条 · 义务履行逐份记录核对](条文补录9101.lean#L786) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L1365) · [第 84 条 · 罚款区间](条文补录002.lean#L1576) · [第 85 条 · 罚款区间](条文补录002.lean#L1593) · [第 86 条 · 任一情形](条文补录002.lean#L1610) |
| [辽宁省生活饮用水卫生监督管理条例](原文/辽宁省生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域和事项](条文补录302.lean#L540) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1403) · [第 4 条 · 职责分工事项](条文补录801.lean#L866) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L560) · [第 6 条 · 组织开展活动](条文补录1701.lean#L558) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L371) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 11 条 · 义务](行为规范003.lean#L802) · [第 12 条 · 数量下限](条文补录101.lean#L1342) · [第 14 条 · 并列义务](条文补录402.lean#L210) · [第 15 条 · 数量下限](条文补录101.lean#L1358) · [第 16 条 · 并列义务](条文补录402.lean#L223) · [第 18 条 · 两项禁止](条文补录601.lean#L1730) · [第 20 条 · 规定要求核对](条文补录1401.lean#L624) · [第 21 条 · 两项禁止](条文补录601.lean#L1743) · [第 22 条 · 义务](行为规范003.lean#L806) · [第 23 条 · 结合特定情况办理](条文补录1801.lean#L675) · [第 24 条 · 依规办理核对](条文补录3801.lean#L474) · [第 25 条 · 义务](行为规范003.lean#L810) · [第 27 条 · 义务](行为规范003.lean#L814) · [第 28 条 · 明列依据与办理记录核对](条文补录7401.lean#L551) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L558) · [第 30 条 · 义务](行为规范003.lean#L818) · [第 32 条 · 并列义务](条文补录402.lean#L236) · [第 33 条 · 罚款区间](条文补录002.lean#L1629) · [第 34 条 · 罚款区间](条文补录002.lean#L1654) · [第 35 条 · 罚款区间](数值规则.lean#L1142) · [第 36 条 · 报批后单项程序核对](条文补录4501.lean#L64) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L501) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 41 条 · 施行日](条文补录002.lean#L1678) |
| [辽宁省电信管理条例](原文/辽宁省电信管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L488) · [第 4 条 · 义务](行为规范003.lean#L825) · [第 5 条 · 条件禁止](条文补录402.lean#L249) · [第 6 条 · 全部条件](条文补录002.lean#L1691) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L1416) · [第 8 条 · 普遍禁止](条文补录701.lean#L573) · [第 9 条 · 禁止](行为规范003.lean#L829) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 11 条 · 禁止](行为规范003.lean#L833) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 13 条 · 日数余量](条文补录002.lean#L1711) · [第 14 条 · 主体许可行为](条文补录901.lean#L1182) · [第 15 条 · 并列行动分别核对](条文补录6001.lean#L475) · [第 16 条 · 提前量](条文补录101.lean#L1371) · [第 17 条 · 禁止行为](条文补录002.lean#L1727) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 20 条 · 义务](行为规范003.lean#L837) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L1429) · [第 22 条 · 义务](行为规范003.lean#L841) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L688) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L572) · [第 25 条 · 依规办理核对](条文补录3801.lean#L502) · [第 26 条 · 直接负责事项](条文补录801.lean#L881) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L1300) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 29 条 · 禁止](行为规范003.lean#L845) · [第 31 条 · 并列义务](条文补录402.lean#L262) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 33 条 · 义务](行为规范003.lean#L849) · [第 35 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 36 条 · 禁止行为](条文补录002.lean#L1746) · [第 38 条 · 向字限定与同案行为核对](条文补录8101.lean#L386) · [第 42 条 · 罚款区间](数值规则.lean#L1158) · [第 43 条 · 罚款区间](条文补录002.lean#L1770) · [第 45 条 · 同版引条前件](条文补录10201.lean#L48) · [第 46 条 · 限期指令核对](条文补录2601.lean#L376) · [第 47 条 · 同版引款前件](条文补录10201.lean#L66) · [第 48 条 · 限期指令核对](条文补录2601.lean#L390) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L1378) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L1391) |
| [辽宁省电力设施保护条例](原文/辽宁省电力设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 地域和事项](条文补录302.lean#L556) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 6 条 · 普遍禁止](条文补录701.lean#L586) · [第 7 条 · 阶段义务](条文补录501.lean#L1068) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L585) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L1756) · [第 19 条 · 条件权利行使](条文补录901.lean#L1195) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 24 条 · 分项禁止](条文补录302.lean#L573) · [第 25 条 · 日数余量](条文补录002.lean#L1784) · [第 26 条 · 分项义务](条文补录302.lean#L593) · [第 27 条 · 禁止](行为规范003.lean#L856) · [第 28 条 · 禁止](行为规范003.lean#L860) · [第 29 条 · 条件许可行为](条文补录901.lean#L1208) · [第 30 条 · 期限余量](数值规则.lean#L1171) · [第 31 条 · 任一情形](条文补录002.lean#L1802) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 33 条 · 限期指令核对](条文补录2601.lean#L404) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L515) · [第 37 条 · 列举行为择一核对](条文补录4201.lean#L529) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1404) · [第 39 条 · 列举行为行政处分核对](条文补录3401.lean#L222) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L566) |
| [辽宁省电梯安全管理条例](原文/辽宁省电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1151) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L445) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L599) · [第 6 条 · 并列行为核对](条文补录2301.lean#L558) · [第 7 条 · 义务](行为规范003.lean#L867) · [第 8 条 · 义务](行为规范003.lean#L871) · [第 9 条 · 义务](行为规范003.lean#L875) · [第 11 条 · 义务](行为规范003.lean#L879) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 13 条 · 分项义务](条文补录302.lean#L611) · [第 14 条 · 鼓励事项](条文补录1501.lean#L782) · [第 16 条 · 数量下限](条文补录101.lean#L1383) · [第 18 条 · 义务](行为规范003.lean#L883) · [第 20 条 · 清单义务适用](条文补录2001.lean#L447) · [第 21 条 · 禁止行为](条文补录002.lean#L1820) · [第 22 条 · 任一情形](条文补录002.lean#L1838) · [第 24 条 · 日数余量](条文补录002.lean#L1855) · [第 25 条 · 列举情形之一](条文补录302.lean#L633) · [第 26 条 · 并列三项任务](条文补录1101.lean#L1157) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 28 条 · 义务](行为规范003.lean#L887) · [第 29 条 · 义务](行为规范003.lean#L891) · [第 30 条 · 义务](行为规范003.lean#L895) · [第 31 条 · 并列方式核对](条文补录2301.lean#L572) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 34 条 · 及时办理](条文补录1201.lean#L1313) · [第 35 条 · 工作日数余量](条文补录002.lean#L1868) · [第 36 条 · 督促职责核对](条文补录2801.lean#L702) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1442) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L1455) · [第 39 条 · 义务](行为规范003.lean#L899) · [第 40 条 · 义务](行为规范003.lean#L903) · [第 41 条 · 期限余量](数值规则.lean#L1185) · [第 42 条 · 履职行为处分核对](条文补录3401.lean#L236) · [第 43 条 · 罚款区间](条文补录002.lean#L1882) · [第 44 条 · 罚款区间](条文补录002.lean#L1895) · [第 45 条 · 罚款区间](条文补录002.lean#L1910) · [第 46 条 · 罚款区间](条文补录002.lean#L1927) · [第 47 条 · 罚款区间](条文补录002.lean#L1940) · [第 48 条 · 施行日](条文补录002.lean#L1956) |
| [辽宁省畜禽产品质量安全管理条例](原文/辽宁省畜禽产品质量安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1166) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L459) · [第 5 条 · 职责分工事项](条文补录801.lean#L896) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 7 条 · 义务](行为规范003.lean#L910) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L727) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1326) · [第 11 条 · 数量下限](条文补录101.lean#L1395) · [第 12 条 · 分句条件义务](条文补录601.lean#L1769) · [第 14 条 · 禁止行为](条文补录002.lean#L1969) · [第 15 条 · 阶段义务](条文补录501.lean#L1081) · [第 16 条 · 义务](行为规范003.lean#L914) · [第 17 条 · 条件义务](条文补录402.lean#L275) · [第 19 条 · 条件禁止](条文补录402.lean#L288) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 21 条 · 数量下限](条文补录101.lean#L1407) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1468) · [第 23 条 · 义务](行为规范003.lean#L918) · [第 24 条 · 数量下限](条文补录101.lean#L1419) · [第 26 条 · 逐项权限核对](条文补录4301.lean#L332) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L740) · [第 30 条 · 分句条件义务](条文补录601.lean#L1782) · [第 31 条 · 义务](行为规范003.lean#L922) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L1481) · [第 35 条 · 责令事项核对](条文补录2601.lean#L418) · [第 39 条 · 依法办理主体核对](条文补录5501.lean#L138) · [第 40 条 · 依法办理主体核对](条文补录5501.lean#L152) · [第 41 条 · 责令事项核对](条文补录2601.lean#L432) · [第 43 条 · 任一情形](条文补录002.lean#L1987) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1417) |
| [辽宁省畜禽屠宰管理条例](原文/辽宁省畜禽屠宰管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01723aeed88112d6) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1181) · [第 2 条 · 地域和事项](条文补录302.lean#L655) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L487) · [第 7 条 · 义务](行为规范003.lean#L929) · [第 8 条 · 义务](行为规范003.lean#L933) · [第 9 条 · 义务](行为规范003.lean#L937) · [第 10 条 · 全部条件](条文补录002.lean#L2006) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 13 条 · 并列义务](条文补录402.lean#L301) · [第 14 条 · 普遍禁止](条文补录701.lean#L612) · [第 17 条 · 数量下限](条文补录101.lean#L1430) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 19 条 · 数量下限](条文补录101.lean#L1441) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L586) · [第 21 条 · 普遍禁止](条文补录701.lean#L625) · [第 22 条 · 数量下限](条文补录101.lean#L1456) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 25 条 · 分项义务](条文补录302.lean#L672) · [第 26 条 · 两项禁止](条文补录601.lean#L1795) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L1494) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L1507) · [第 30 条 · 清单许可适用](条文补录2001.lean#L461) · [第 33 条 · 罚款区间](条文补录002.lean#L2027) · [第 34 条 · 罚款区间](条文补录002.lean#L2041) · [第 35 条 · 罚款区间](条文补录002.lean#L2054) · [第 36 条 · 罚款区间](条文补录002.lean#L2067) · [第 37 条 · 罚款区间](条文补录002.lean#L2081) · [第 38 条 · 罚款区间](条文补录002.lean#L2097) · [第 39 条 · 罚款区间](数值规则.lean#L1198) · [第 40 条 · 罚款区间](条文补录002.lean#L2110) · [第 41 条 · 罚款区间](条文补录002.lean#L2123) · [第 42 条 · 列举行为行政处分核对](条文补录3401.lean#L250) |
| [辽宁省矛盾纠纷多元预防化解条例](原文/辽宁省矛盾纠纷多元预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1196) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L339) · [第 4 条 · 分项义务](条文补录302.lean#L693) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1520) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L598) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L753) · [第 11 条 · 及时办理](条文补录1201.lean#L1339) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L1533) · [第 14 条 · 义务](行为规范003.lean#L944) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 16 条 · 加强工作](条文补录1701.lean#L571) · [第 17 条 · 周期办理](条文补录1201.lean#L1352) · [第 18 条 · 义务](行为规范003.lean#L948) · [第 19 条 · 义务](行为规范003.lean#L952) · [第 20 条 · 义务](行为规范003.lean#L956) · [第 21 条 · 义务](行为规范003.lean#L960) · [第 22 条 · 结合情形核对](条文补录2701.lean#L506) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1546) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L614) · [第 29 条 · 分句条件义务](条文补录601.lean#L1808) · [第 30 条 · 并列行为核对](条文补录2301.lean#L586) · [第 31 条 · 通知告知要求](条文补录2401.lean#L271) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L221) · [第 33 条 · 义务](行为规范003.lean#L964) · [第 34 条 · 逐项权限核对](条文补录4301.lean#L348) · [第 35 条 · 义务](行为规范003.lean#L968) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 37 条 · 义务](行为规范003.lean#L972) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L1559) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L611) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 43 条 · 按项核对政策支持](条文补录9301.lean#L556) · [第 46 条 · 可选委托、授权及邀请](条文补录3101.lean#L796) · [第 47 条 · 可选程序对象核对](条文补录2901.lean#L152) · [第 49 条 · 义务](行为规范003.lean#L976) · [第 50 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 51 条 · 明示途径核对](条文补录2701.lean#L519) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L543) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 54 条 · 列举行为择一核对](条文补录4201.lean#L557) · [第 55 条 · 另有规定例外核对](条文补录8001.lean#L236) · [第 56 条 · 已有规定转致核对](条文补录3301.lean#L180) · [第 57 条 · 施行日](条文补录002.lean#L2140) |
| [辽宁省知识产权保护条例](原文/辽宁省知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1211) · [第 2 条 · 地域和事项](条文补录302.lean#L714) · [第 4 条 · 并列原则核对](条文补录1401.lean#L637) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 6 条 · 职责分工事项](条文补录801.lean#L911) · [第 7 条 · 义务](行为规范003.lean#L983) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L597) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 10 条 · 义务](行为规范003.lean#L987) · [第 11 条 · 义务](行为规范003.lean#L991) · [第 12 条 · 义务](行为规范003.lean#L995) · [第 13 条 · 义务](行为规范003.lean#L999) · [第 14 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 15 条 · 义务](行为规范003.lean#L1003) · [第 17 条 · 并列两项任务](条文补录1101.lean#L1196) · [第 18 条 · 并列义务](条文补录402.lean#L314) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L804) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1209) · [第 21 条 · 推进职责核对](条文补录2801.lean#L728) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L1821) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L624) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 26 条 · 提前量](条文补录101.lean#L1468) · [第 27 条 · 义务](行为规范003.lean#L1007) · [第 28 条 · 义务](行为规范003.lean#L1011) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 30 条 · 批准或同意等前提](条文补录501.lean#L1094) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L1585) · [第 33 条 · 条件下的义务与禁止](条文补录602.lean#L14) · [第 34 条 · 鼓励事项](条文补录1501.lean#L796) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 36 条 · 义务](行为规范003.lean#L1015) · [第 37 条 · 义务](行为规范003.lean#L1019) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 40 条 · 义务](行为规范003.lean#L1023) · [第 43 条 · 清单义务适用](条文补录2001.lean#L475) · [第 44 条 · 及时办理](条文补录1201.lean#L1365) · [第 45 条 · 法律法规转致](条文补录1001.lean#L1430) · [第 46 条 · 任一情形](条文补录002.lean#L2153) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1443) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1456) · [第 49 条 · 施行日](条文补录002.lean#L2168) |
| [辽宁省石油勘探开发环境保护条例](原文/辽宁省石油勘探开发环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1226) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L516) · [第 4 条 · 职责分工事项](条文补录801.lean#L926) · [第 5 条 · 义务](行为规范003.lean#L1030) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L358) · [第 9 条 · 阶段义务](条文补录501.lean#L1107) · [第 10 条 · 工作日数余量](条文补录002.lean#L2181) · [第 11 条 · 义务](行为规范003.lean#L1034) · [第 13 条 · 日数余量](条文补录002.lean#L2195) · [第 15 条 · 义务](行为规范003.lean#L1038) · [第 17 条 · 义务](行为规范003.lean#L1042) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 19 条 · 及时办理](条文补录1201.lean#L1378) · [第 20 条 · 义务](行为规范003.lean#L1046) · [第 21 条 · 义务](行为规范003.lean#L1050) · [第 22 条 · 在字限定与同案行为核对](条文补录8101.lean#L401) · [第 23 条 · 罚款区间](条文补录002.lean#L2208) · [第 24 条 · 罚款区间](数值规则.lean#L1211) · [第 25 条 · 罚款区间](条文补录002.lean#L2227) · [第 27 条 · 条件许可行为](条文补录901.lean#L1221) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1469) |
| [辽宁省矿产资源管理条例](原文/辽宁省矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1241) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L473) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L175) · [第 5 条 · 可选行为记录](条文补录9901.lean#L392) · [第 6 条 · 条件义务](条文补录402.lean#L327) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1391) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L767) · [第 9 条 · 办理管理主体](条文补录2201.lean#L1104) · [第 11 条 · 清单义务适用](条文补录2001.lean#L489) · [第 12 条 · 义务](行为规范003.lean#L1057) · [第 13 条 · 义务](行为规范003.lean#L1061) · [第 14 条 · 义务](行为规范003.lean#L1065) · [第 15 条 · 数量上限](条文补录101.lean#L1481) · [第 16 条 · 任一情形](条文补录002.lean#L2240) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 18 条 · 义务](行为规范003.lean#L1069) · [第 20 条 · 法律法规转致](条文补录1001.lean#L1482) · [第 21 条 · 义务](行为规范003.lean#L1073) · [第 22 条 · 义务](行为规范003.lean#L1077) · [第 23 条 · 清单义务适用](条文补录2001.lean#L503) · [第 24 条 · 义务](行为规范003.lean#L1081) · [第 25 条 · 义务](行为规范003.lean#L1085) · [第 26 条 · 禁止事项正反记录核对](条文补录9701.lean#L1192) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 29 条 · 向字限定与同案行为核对](条文补录8101.lean#L416) · [第 31 条 · 义务](行为规范003.lean#L1089) · [第 33 条 · 义务](行为规范003.lean#L1093) · [第 34 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L1404) · [第 36 条 · 义务](行为规范003.lean#L1097) · [第 37 条 · 加强工作](条文补录1701.lean#L584) · [第 39 条 · 限期指令核对](条文补录2601.lean#L446) · [第 40 条 · 罚款区间](条文补录002.lean#L2258) · [第 42 条 · 责令改正主体](条文补录2201.lean#L1117) · [第 45 条 · 罚款区间](数值规则.lean#L1224) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L90) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L1495) |
| [辽宁省矿山综合治理条例](原文/辽宁省矿山综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1256) · [第 2 条 · 地域和事项](条文补录302.lean#L730) · [第 3 条 · 原则适用核对](条文补录3801.lean#L530) · [第 4 条 · 根据实际情况办理](条文补录1801.lean#L766) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1598) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 8 条 · 另有规定例外核对](条文补录8001.lean#L251) · [第 9 条 · 规定要求核对](条文补录1401.lean#L650) · [第 10 条 · 任一情形](条文补录002.lean#L2271) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L1417) · [第 12 条 · 条件下的两项禁止](条文补录602.lean#L27) · [第 13 条 · 条件义务](条文补录402.lean#L340) · [第 14 条 · 义务](行为规范003.lean#L1104) · [第 15 条 · 义务](行为规范003.lean#L1108) · [第 16 条 · 分句条件禁止](条文补录602.lean#L40) · [第 18 条 · 义务](行为规范003.lean#L1112) · [第 19 条 · 义务](行为规范003.lean#L1116) · [第 20 条 · 条件下的两项义务](条文补录602.lean#L53) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1611) · [第 24 条 · 义务](行为规范003.lean#L1120) · [第 25 条 · 条件禁止](条文补录402.lean#L353) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1624) · [第 27 条 · 加强工作](条文补录1701.lean#L597) · [第 28 条 · 义务](行为规范003.lean#L1124) · [第 29 条 · 义务](行为规范003.lean#L1128) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 31 条 · 决定审批主体](条文补录2201.lean#L1130) · [第 32 条 · 义务和义务分句分别核对](条文补录10301.lean#L300) · [第 33 条 · 义务](行为规范003.lean#L1132) · [第 34 条 · 及时办理](条文补录1201.lean#L1430) · [第 35 条 · 罚款区间](条文补录002.lean#L2290) · [第 36 条 · 罚款区间](数值规则.lean#L1237) · [第 37 条 · 任一情形](条文补录002.lean#L2307) · [第 38 条 · 法律法规转致](条文补录1001.lean#L1508) |
| [辽宁省社会信用条例](原文/辽宁省社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1271) · [第 2 条 · 地域和事项](条文补录302.lean#L746) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L176) · [第 4 条 · 并列原则核对](条文补录1401.lean#L663) · [第 5 条 · 分项义务](条文补录302.lean#L762) · [第 6 条 · 分项义务](条文补录302.lean#L783) · [第 7 条 · 分项义务](条文补录302.lean#L807) · [第 8 条 · 并列原则核对](条文补录1401.lean#L676) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L385) · [第 12 条 · 义务](行为规范004.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 15 条 · 义务](行为规范004.lean#L16) · [第 16 条 · 义务](行为规范004.lean#L20) · [第 18 条 · 义务](行为规范004.lean#L24) · [第 19 条 · 义务](行为规范004.lean#L28) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L1637) · [第 22 条 · 清单许可适用](条文补录2001.lean#L517) · [第 23 条 · 义务](行为规范004.lean#L32) · [第 24 条 · 明确事项核对](条文补录3001.lean#L233) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 27 条 · 义务](行为规范004.lean#L36) · [第 29 条 · 条件义务](条文补录402.lean#L366) · [第 32 条 · 鼓励事项](条文补录1501.lean#L810) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 34 条 · 义务](行为规范004.lean#L40) · [第 35 条 · 并列义务](条文补录402.lean#L379) · [第 36 条 · 条件许可行为](条文补录901.lean#L1234) · [第 37 条 · 期限余量](数值规则.lean#L1250) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 39 条 · 分句条件义务](条文补录602.lean#L66) · [第 40 条 · 并列三项任务](条文补录1101.lean#L1222) · [第 41 条 · 鼓励事项](条文补录1501.lean#L824) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 43 条 · 义务](行为规范004.lean#L44) · [第 44 条 · 义务](行为规范004.lean#L48) · [第 45 条 · 义务](行为规范004.lean#L52) · [第 46 条 · 义务与禁止](条文补录602.lean#L79) · [第 47 条 · 义务](行为规范004.lean#L56) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1650) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 50 条 · 义务](行为规范004.lean#L60) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L571) · [第 53 条 · 罚款区间](条文补录002.lean#L2325) · [第 54 条 · 按明文援引核对办理](条文补录9401.lean#L335) |
| [辽宁省禁毒条例](原文/辽宁省禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81) | 46 | [第 2 条 · 地域和事项](条文补录302.lean#L830) · [第 4 条 · 并列义务](条文补录402.lean#L392) · [第 7 条 · 结合情形核对](条文补录2701.lean#L545) · [第 9 条 · 义务](行为规范004.lean#L67) · [第 10 条 · 支持事项](条文补录1501.lean#L838) · [第 15 条 · 条件义务](条文补录402.lean#L405) · [第 20 条 · 分句条件义务](条文补录602.lean#L92) · [第 21 条 · 禁止](行为规范004.lean#L71) · [第 24 条 · 义务](行为规范004.lean#L75) · [第 26 条 · 分项义务](条文补录302.lean#L846) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L638) · [第 28 条 · 日数余量](条文补录002.lean#L2342) · [第 29 条 · 数量上限](条文补录101.lean#L1492) · [第 31 条 · 义务](行为规范004.lean#L79) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L354) · [第 35 条 · 许可条件与方式](条文补录2101.lean#L675) · [第 36 条 · 义务](行为规范004.lean#L83) · [第 37 条 · 并列三项任务](条文补录1101.lean#L1235) · [第 38 条 · 义务](行为规范004.lean#L87) · [第 39 条 · 各级职责](条文补录701.lean#L651) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L1663) · [第 42 条 · 罚款区间](数值规则.lean#L1264) · [第 44 条 · 法律行政法规转致](条文补录1001.lean#L1521) · [第 46 条 · 施行日](条文补录002.lean#L2357) |
| [辽宁省科学技术协会条例](原文/辽宁省科学技术协会条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75d40b96787f) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L318) · [第 2 条 · 地域和事项](条文补录302.lean#L867) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L401) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 9 条 · 所列场合的承办核对](条文补录10601.lean#L131) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 11 条 · 明列依据与可选行为核对](条文补录7401.lean#L581) · [第 12 条 · 鼓励事项](条文补录1501.lean#L852) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 14 条 · 推进职责核对](条文补录2801.lean#L793) · [第 15 条 · 组织职责核对](条文补录2801.lean#L806) · [第 16 条 · 组织开展职责核对](条文补录2801.lean#L819) · [第 17 条 · 协助职责核对](条文补录2801.lean#L832) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L845) · [第 20 条 · 组织职责核对](条文补录2801.lean#L858) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 23 条 · 义务](行为规范004.lean#L94) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L866) · [第 27 条 · 义务限定核对·用途限定](条文补录10001.lean#L180) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1248) · [第 29 条 · 单类引用要求核对](条文补录5201.lean#L612) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L627) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L251) · [第 34 条 · 责任转致核对](条文补录3301.lean#L194) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L585) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L1534) · [第 37 条 · 施行日](条文补录002.lean#L2370) |
| [辽宁省科技创新条例](原文/辽宁省科技创新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1286) · [第 2 条 · 地域和事项](条文补录302.lean#L883) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L871) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 8 条 · 支持事项](条文补录1501.lean#L880) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 12 条 · 鼓励事项](条文补录1501.lean#L894) · [第 13 条 · 鼓励事项](条文补录1501.lean#L908) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L596) · [第 16 条 · 比例下限](条文补录101.lean#L1506) · [第 17 条 · 可选行为及其限定核对](条文补录7601.lean#L1100) · [第 18 条 · 鼓励事项](条文补录1501.lean#L922) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1261) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [第 21 条 · 数量下限](条文补录101.lean#L1519) · [第 22 条 · 比例下限](条文补录101.lean#L1532) · [第 23 条 · 比例下限](条文补录101.lean#L1546) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L266) · [第 25 条 · 比例上限](条文补录101.lean#L1560) · [第 26 条 · 明示途径核对](条文补录2701.lean#L571) · [第 28 条 · 办理程度核对](条文补录2501.lean#L650) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 32 条 · 主体许可行为](条文补录901.lean#L1247) · [第 33 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 35 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 36 条 · 并列四项任务](条文补录1101.lean#L1274) · [第 37 条 · 许可条件与依据](条文补录2101.lean#L701) · [第 40 条 · 事项发生阶段核对](条文补录7001.lean#L266) · [第 41 条 · 制定编制主体](条文补录2201.lean#L1143) · [第 42 条 · 并列行动分别核对](条文补录6001.lean#L490) · [第 43 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L158) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L1443) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L611) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1133) · [第 51 条 · 支持事项](条文补录1501.lean#L936) · [第 52 条 · 鼓励事项](条文补录1501.lean#L950) · [第 53 条 · 并列两项任务](条文补录1101.lean#L1287) · [第 54 条 · 鼓励事项](条文补录1501.lean#L964) |
| [辽宁省突发事件应对条例](原文/辽宁省突发事件应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1301) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L642) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L664) · [第 6 条 · 并列义务](条文补录402.lean#L418) · [第 7 条 · 鼓励事项](条文补录1501.lean#L978) · [第 8 条 · 并列两项任务](条文补录1101.lean#L1300) · [第 9 条 · 制定文件](条文补录1601.lean#L1689) · [第 11 条 · 可选议事与提交程序](条文补录3101.lean#L824) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L1702) · [第 14 条 · 并列义务](条文补录402.lean#L431) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L1067) · [第 17 条 · 分项义务](条文补录302.lean#L899) · [第 21 条 · 结合特定情况办理](条文补录1801.lean#L779) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L1715) · [第 23 条 · 并列三项任务](条文补录1101.lean#L1313) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L792) · [第 25 条 · 义务](行为规范001.lean#L502) · [第 27 条 · 立即办理](条文补录1201.lean#L1456) · [第 28 条 · 立即办理](条文补录1201.lean#L1469) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L520) · [第 30 条 · 及时办理](条文补录1201.lean#L1482) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 35 条 · 及时办理](条文补录1201.lean#L1495) · [第 36 条 · 清单职权适用](条文补录2001.lean#L531) · [第 37 条 · 立即办理](条文补录1201.lean#L1508) · [第 39 条 · 义务](行为规范001.lean#L506) · [第 41 条 · 条件义务](条文补录402.lean#L444) · [第 42 条 · 可选办理方式](条文补录3101.lean#L838) |
| [辽宁省精神卫生条例](原文/辽宁省精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d) | 20 | [第 3 条 · 纳入或列入事项](条文补录1601.lean#L1728) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1741) · [第 7 条 · 数量下限](条文补录101.lean#L1573) · [第 11 条 · 义务](行为规范004.lean#L101) · [第 13 条 · 组织职责核对](条文补录2801.lean#L884) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 17 条 · 罚款区间](数值规则.lean#L1277) · [第 20 条 · 施行日](条文补录002.lean#L2383) |
| [辽宁省绿色建筑条例](原文/辽宁省绿色建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1316) · [第 2 条 · 地域和事项](条文补录302.lean#L920) · [第 3 条 · 推动职责核对](条文补录2801.lean#L897) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1754) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1326) · [第 7 条 · 义务](行为规范004.lean#L108) · [第 8 条 · 义务](行为规范004.lean#L112) · [第 10 条 · 登记备案要求](条文补录2401.lean#L284) · [第 11 条 · 义务](行为规范004.lean#L116) · [第 12 条 · 义务](行为规范004.lean#L120) · [第 13 条 · 义务](行为规范004.lean#L124) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 15 条 · 编制文件](条文补录1601.lean#L1767) · [第 16 条 · 义务](行为规范004.lean#L128) · [第 17 条 · 义务](行为规范004.lean#L132) · [第 19 条 · 标准规范核对](条文补录1401.lean#L689) · [第 20 条 · 分项义务](条文补录302.lean#L936) · [第 21 条 · 义务](行为规范004.lean#L136) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 23 条 · 制定编制主体](条文补录2201.lean#L1156) · [第 24 条 · 鼓励事项](条文补录1501.lean#L992) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 29 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 31 条 · 加强工作](条文补录1701.lean#L610) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L1048) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L573) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 36 条 · 结合情形核对](条文补录2701.lean#L597) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 39 条 · 任一情形](条文补录002.lean#L2396) · [第 40 条 · 罚款区间](条文补录002.lean#L2413) · [第 41 条 · 罚款区间](条文补录002.lean#L2429) · [第 42 条 · 责令事项核对](条文补录2601.lean#L460) · [第 43 条 · 责令事项核对](条文补录2601.lean#L474) · [第 44 条 · 罚款区间](数值规则.lean#L1292) · [第 45 条 · 责令事项核对](条文补录2601.lean#L488) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L281) · [第 47 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 49 条 · 施行日](条文补录002.lean#L2443) |
| [辽宁省罢免和补选各级人民代表大会代表程序的规定](原文/辽宁省罢免和补选各级人民代表大会代表程序的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d) | 25 | [第 2 条 · 主体权利行使](条文补录901.lean#L1260) · [第 3 条 · 明列事项的承办核对](条文补录10601.lean#L148) · [第 4 条 · 可选承办与办理环节](条文补录6501.lean#L762) · [第 5 条 · 书面可选程序核对](条文补录5801.lean#L38) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L402) · [第 7 条 · 期限余量](数值规则.lean#L1305) · [第 12 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 14 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L281) · [第 20 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 21 条 · 决定审批主体](条文补录2201.lean#L1169) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L336) |
| [辽宁省老年人权益保障条例](原文/辽宁省老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7) | 55 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L336) · [第 2 条 · 地域和事项](条文补录302.lean#L957) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1780) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L1793) · [第 7 条 · 职责分工事项](条文补录801.lean#L956) · [第 8 条 · 组织开展活动](条文补录1701.lean#L623) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L1521) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L663) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L1083) · [第 12 条 · 分句条件义务](条文补录602.lean#L105) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 15 条 · 及时办理](条文补录1201.lean#L1534) · [第 16 条 · 村居委员会职责](条文补录701.lean#L677) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L822) · [第 18 条 · 办理程度核对](条文补录2501.lean#L676) · [第 20 条 · 并列两项任务](条文补录1101.lean#L1352) · [第 21 条 · 办理程度核对](条文补录2501.lean#L689) · [第 22 条 · 分句条件义务](条文补录602.lean#L118) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L1806) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L364) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1365) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1378) · [第 27 条 · 加强工作](条文补录1701.lean#L636) · [第 28 条 · 义务](行为规范001.lean#L513) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 30 条 · 主体许可行为](条文补录901.lean#L1273) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L1819) · [第 34 条 · 支持事项](条文补录1501.lean#L1090) · [第 35 条 · 并列三项任务](条文补录1101.lean#L1404) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L610) · [第 37 条 · 加强工作](条文补录1701.lean#L649) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L805) · [第 40 条 · 未满周岁](条文补录101.lean#L1591) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 42 条 · 遵照依据核对](条文补录2701.lean#L623) · [第 43 条 · 条件义务](条文补录402.lean#L457) · [第 44 条 · 支持事项](条文补录1501.lean#L1104) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L818) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L1099) · [第 48 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 49 条 · 加强工作力度核对](条文补录2801.lean#L910) · [第 50 条 · 组织开展活动](条文补录1701.lean#L662) · [第 51 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L1547) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L31) |
| [辽宁省职业教育条例](原文/辽宁省职业教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1331) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L117) · [第 4 条 · 并列五项任务](条文补录1101.lean#L1430) · [第 5 条 · 职责分工事项](条文补录801.lean#L971) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L1560) · [第 7 条 · 政策表述与资格](条文补录1901.lean#L1217) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 9 条 · 会同办理](条文补录1201.lean#L1573) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 11 条 · 并列四项任务](条文补录1101.lean#L1443) · [第 12 条 · 可选办理方式](条文补录3101.lean#L852) · [第 13 条 · 义务](行为规范004.lean#L143) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1231) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 16 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 17 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [第 18 条 · 规定要求核对](条文补录1401.lean#L702) · [第 19 条 · 建立与健全事项](条文补录1602.lean#L12) · [第 20 条 · 义务](行为规范004.lean#L147) · [第 21 条 · 义务](行为规范004.lean#L151) · [第 22 条 · 义务](行为规范004.lean#L155) · [第 23 条 · 义务](行为规范004.lean#L159) · [第 24 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 25 条 · 禁止行为](条文补录002.lean#L2456) · [第 26 条 · 建立与健全事项](条文补录1602.lean#L25) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1146) · [第 28 条 · 义务](行为规范004.lean#L163) · [第 29 条 · 义务](行为规范004.lean#L167) · [第 30 条 · 规定要求核对](条文补录1401.lean#L715) · [第 31 条 · 义务与禁止](条文补录602.lean#L131) · [第 32 条 · 禁止行为](条文补录002.lean#L2474) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1456) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1469) · [第 36 条 · 支持事项](条文补录1501.lean#L1160) · [第 37 条 · 义务](行为规范004.lean#L171) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L844) · [第 39 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 40 条 · 义务](行为规范004.lean#L175) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 42 条 · 建立与健全事项](条文补录1602.lean#L38) · [第 43 条 · 会同办理](条文补录1201.lean#L1586) · [第 44 条 · 加强工作](条文补录1701.lean#L675) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L626) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 50 条 · 比例下限](条文补录101.lean#L1607) · [第 51 条 · 义务](行为规范004.lean#L179) · [第 52 条 · 条件许可行为](条文补录901.lean#L1286) · [第 53 条 · 制度建立和完善分项核对](条文补录7201.lean#L251) · [第 54 条 · 处分对象与直接责任核对](条文补录8701.lean#L139) · [第 55 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L1560) · [第 57 条 · 法律行政法规转致](条文补录1001.lean#L1573) |
| [辽宁省职工劳动权益保障条例](原文/辽宁省职工劳动权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1346) · [第 2 条 · 地域和事项](条文补录302.lean#L973) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L1115) · [第 5 条 · 义务](行为规范004.lean#L186) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 8 条 · 义务](行为规范004.lean#L190) · [第 9 条 · 签署事项核对](条文补录3001.lean#L246) · [第 10 条 · 日数余量](条文补录002.lean#L2492) · [第 11 条 · 日数余量](条文补录002.lean#L2505) · [第 12 条 · 并列禁止记录核对](条文补录10101.lean#L212) · [第 13 条 · 禁止](行为规范004.lean#L194) · [第 14 条 · 义务](行为规范004.lean#L198) · [第 15 条 · 义务](行为规范004.lean#L202) · [第 16 条 · 义务](行为规范004.lean#L206) · [第 17 条 · 条件义务](条文补录402.lean#L470) · [第 18 条 · 日数余量](条文补录002.lean#L2518) · [第 19 条 · 日数余量](条文补录002.lean#L2532) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 21 条 · 清单义务适用](条文补录2001.lean#L545) · [第 23 条 · 日数余量](条文补录002.lean#L2546) · [第 25 条 · 分句条件义务](条文补录602.lean#L144) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 28 条 · 义务](行为规范004.lean#L210) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L649) · [第 30 条 · 数量上限](条文补录101.lean#L1620) · [第 31 条 · 条件义务](条文补录402.lean#L483) · [第 32 条 · 层级履行核对](条文补录4701.lean#L178) · [第 33 条 · 制定编制主体](条文补录2201.lean#L1182) · [第 34 条 · 义务](行为规范004.lean#L214) · [第 35 条 · 及时办理](条文补录1201.lean#L1599) · [第 36 条 · 选项和选项分句分别核对](条文补录10301.lean#L316) · [第 37 条 · 日数余量](条文补录002.lean#L2559) · [第 39 条 · 期限余量](数值规则.lean#L1320) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L656) · [第 41 条 · 条件许可行为](条文补录901.lean#L1299) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 43 条 · 并列行为核对](条文补录2301.lean#L600) · [第 44 条 · 分句条件义务](条文补录602.lean#L157) · [第 45 条 · 责令事项核对](条文补录2601.lean#L502) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L1586) · [第 48 条 · 履行时间限定核对](条文补录6201.lean#L202) |
| [辽宁省节约用水条例](原文/辽宁省节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1361) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L132) · [第 3 条 · 并列原则核对](条文补录1401.lean#L728) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L51) · [第 5 条 · 配合职责核对](条文补录2801.lean#L923) · [第 6 条 · 并列行为核对](条文补录2301.lean#L614) · [第 7 条 · 加强工作](条文补录1701.lean#L688) · [第 8 条 · 义务](行为规范004.lean#L221) · [第 9 条 · 义务](行为规范004.lean#L225) · [第 10 条 · 条件义务](条文补录402.lean#L496) · [第 11 条 · 义务](行为规范004.lean#L229) · [第 12 条 · 义务](行为规范004.lean#L233) · [第 13 条 · 条件义务](条文补录402.lean#L509) · [第 14 条 · 制定编制主体](条文补录2201.lean#L1195) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L857) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L525) · [第 17 条 · 加强工作](条文补录1701.lean#L701) · [第 18 条 · 义务](行为规范004.lean#L237) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L702) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 21 条 · 义务](行为规范004.lean#L241) · [第 22 条 · 并列两项任务](条文补录1101.lean#L1482) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 24 条 · 分句条件义务](条文补录602.lean#L170) · [第 25 条 · 制定文件](条文补录1602.lean#L64) · [第 26 条 · 条件义务](条文补录402.lean#L522) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 29 条 · 组织活动](条文补录1701.lean#L714) · [第 30 条 · 并列三项任务](条文补录1101.lean#L1495) · [第 31 条 · 并列两项任务](条文补录1101.lean#L1508) · [第 32 条 · 义务](行为规范004.lean#L245) · [第 33 条 · 并列两项任务](条文补录1101.lean#L1521) · [第 34 条 · 义务](行为规范004.lean#L249) · [第 35 条 · 罚款区间](条文补录002.lean#L2574) · [第 36 条 · 罚款区间](条文补录002.lean#L2587) · [第 37 条 · 罚款区间](数值规则.lean#L1333) · [第 38 条 · 罚款区间](条文补录002.lean#L2600) · [第 39 条 · 罚款区间](条文补录002.lean#L2613) · [第 40 条 · 履职行为行政处分核对](条文补录3401.lean#L264) · [第 41 条 · 法律法规转致](条文补录1001.lean#L1599) · [第 42 条 · 施行日](条文补录002.lean#L2630) |
| [辽宁省节约能源条例](原文/辽宁省节约能源条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1376) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L487) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L416) · [第 6 条 · 职责分工事项](条文补录801.lean#L986) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L936) · [第 11 条 · 办理程度核对](条文补录2501.lean#L715) · [第 12 条 · 条件禁止](条文补录402.lean#L535) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L870) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 15 条 · 义务](行为规范004.lean#L256) · [第 16 条 · 义务](行为规范004.lean#L260) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L380) · [第 19 条 · 义务](行为规范004.lean#L264) · [第 20 条 · 义务](行为规范004.lean#L268) · [第 21 条 · 义务与禁止](条文补录602.lean#L183) · [第 22 条 · 标准规范核对](条文补录1401.lean#L741) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 24 条 · 条件义务](条文补录402.lean#L548) · [第 25 条 · 义务](行为规范004.lean#L272) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 27 条 · 义务](行为规范004.lean#L276) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 30 条 · 义务](行为规范004.lean#L280) · [第 31 条 · 义务](行为规范004.lean#L284) · [第 32 条 · 义务](行为规范004.lean#L288) · [第 33 条 · 义务](行为规范004.lean#L292) · [第 34 条 · 罚款区间](数值规则.lean#L1346) · [第 35 条 · 依法办理主体核对](条文补录5501.lean#L166) · [第 36 条 · 罚款区间](条文补录002.lean#L2643) · [第 38 条 · 倍数罚款](条文补录101.lean#L1637) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L1612) |
| [辽宁省行政审批中介服务管理条例](原文/辽宁省行政审批中介服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L354) · [第 3 条 · 地域和事项](条文补录302.lean#L990) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L949) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 6 条 · 义务](行为规范004.lean#L299) · [第 8 条 · 组织活动](条文补录1701.lean#L727) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 10 条 · 义务](行为规范004.lean#L303) · [第 11 条 · 义务](行为规范004.lean#L307) · [第 12 条 · 义务](行为规范004.lean#L311) · [第 13 条 · 义务](行为规范004.lean#L315) · [第 14 条 · 禁止行为](条文补录002.lean#L2657) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L840) · [第 16 条 · 义务](行为规范004.lean#L319) · [第 17 条 · 并列四项任务](条文补录1101.lean#L1534) · [第 18 条 · 义务](行为规范004.lean#L323) · [第 19 条 · 办理程度核对](条文补录2501.lean#L728) · [第 21 条 · 义务](行为规范004.lean#L327) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 23 条 · 义务与禁止](条文补录602.lean#L196) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L741) · [第 25 条 · 义务与禁止](条文补录602.lean#L209) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L296) · [第 27 条 · 数量下限](条文补录101.lean#L1651) · [第 28 条 · 义务](行为规范004.lean#L331) · [第 29 条 · 义务](行为规范004.lean#L335) · [第 30 条 · 义务与禁止](条文补录602.lean#L222) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L754) · [第 32 条 · 义务](行为规范004.lean#L339) · [第 33 条 · 义务](行为规范004.lean#L343) · [第 34 条 · 任一情形](条文补录002.lean#L2674) · [第 35 条 · 义务](行为规范004.lean#L347) · [第 36 条 · 罚款区间](数值规则.lean#L1359) · [第 37 条 · 任一情形](条文补录002.lean#L2693) · [第 38 条 · 清单许可适用](条文补录2001.lean#L559) · [第 39 条 · 另有规定援引核对](条文补录8001.lean#L311) |
| [辽宁省行政执法条例](原文/辽宁省行政执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d) | 44 | [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L544) · [第 4 条 · 两类引用要求核对](条文补录5201.lean#L702) · [第 5 条 · 直接负责事项](条文补录801.lean#L1001) · [第 6 条 · 两项禁止](条文补录602.lean#L235) · [第 9 条 · 决定审批主体](条文补录2201.lean#L1208) · [第 10 条 · 另有规定例外核对](条文补录8001.lean#L326) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L1332) · [第 12 条 · 义务](行为规范004.lean#L354) · [第 14 条 · 禁止事项正反记录核对](条文补录9701.lean#L1352) · [第 15 条 · 适应关系核对](条文补录2701.lean#L662) · [第 16 条 · 分句条件义务](条文补录602.lean#L248) · [第 17 条 · 条件义务](条文补录402.lean#L561) · [第 18 条 · 义务](行为规范004.lean#L358) · [第 19 条 · 列举情形择一核对](条文补录4201.lean#L599) · [第 20 条 · 参照事件与行动次序核对](条文补录8201.lean#L71) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L396) · [第 22 条 · 分句条件义务](条文补录602.lean#L261) · [第 23 条 · 办理程度核对](条文补录2501.lean#L767) · [第 24 条 · 期限余量](数值规则.lean#L1379) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 26 条 · 义务](行为规范004.lean#L362) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L376) · [第 29 条 · 条件许可行为](条文补录901.lean#L1312) · [第 30 条 · 义务](行为规范004.lean#L366) · [第 31 条 · 义务](行为规范004.lean#L370) · [第 32 条 · 周期办理](条文补录1201.lean#L1612) · [第 33 条 · 义务](行为规范004.lean#L374) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L1131) · [第 35 条 · 分句条件义务](条文补录602.lean#L274) · [第 36 条 · 报告报送要求](条文补录2401.lean#L297) · [第 37 条 · 听取职责核对](条文补录2801.lean#L962) · [第 38 条 · 同案两步履行核对](条文补录6001.lean#L535) · [第 39 条 · 义务](行为规范004.lean#L378) · [第 40 条 · 并列义务](条文补录402.lean#L574) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L613) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L627) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L675) |
| [辽宁省计算机信息系统安全管理条例](原文/辽宁省计算机信息系统安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1391) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 5 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L332) · [第 6 条 · 义务](行为规范004.lean#L385) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L896) · [第 10 条 · 条件义务](条文补录402.lean#L587) · [第 11 条 · 期限余量](数值规则.lean#L1393) · [第 12 条 · 条件义务](条文补录402.lean#L600) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 15 条 · 逐年办理](条文补录1201.lean#L1625) · [第 18 条 · 条件义务](条文补录402.lean#L613) · [第 20 条 · 阶段义务](条文补录501.lean#L1120) · [第 23 条 · 条件许可行为](条文补录901.lean#L1325) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L1625) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L1638) |
| [辽宁省计量监督条例](原文/辽宁省计量监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1406) · [第 4 条 · 并列主体权利核对](条文补录5401.lean#L25) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L717) · [第 8 条 · 分项义务](条文补录302.lean#L1006) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L858) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L1147) · [第 11 条 · 并列行为核对](条文补录2301.lean#L628) · [第 13 条 · 普遍禁止](条文补录701.lean#L690) · [第 14 条 · 普遍禁止](条文补录701.lean#L703) · [第 15 条 · 必经手续要求](条文补录3501.lean#L69) · [第 17 条 · 分句条件禁止](条文补录602.lean#L287) · [第 18 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L201) · [第 19 条 · 普遍禁止](条文补录701.lean#L716) · [第 20 条 · 按项核对明列禁止](条文补录9301.lean#L590) · [第 21 条 · 禁止行为](条文补录003.lean#L14) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L876) · [第 23 条 · 分句条件禁止](条文补录602.lean#L300) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 28 条 · 阶段义务](条文补录501.lean#L1133) · [第 29 条 · 两项禁止](条文补录602.lean#L313) · [第 30 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 32 条 · 义务](行为规范004.lean#L392) · [第 33 条 · 阶段义务](条文补录501.lean#L1146) · [第 34 条 · 列举事迹择一核对](条文补录4201.lean#L641) · [第 35 条 · 罚款上限](条文补录101.lean#L1662) · [第 37 条 · 罚款上限](条文补录101.lean#L1673) · [第 38 条 · 罚款上限](条文补录101.lean#L1685) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L1651) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L1664) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L794) |
| [辽宁省财政监督条例](原文/辽宁省财政监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1421) · [第 3 条 · 对字限定与同案行为核对](条文补录8101.lean#L431) · [第 4 条 · 义务](行为规范004.lean#L399) · [第 6 条 · 义务](行为规范004.lean#L403) · [第 7 条 · 并列义务](条文补录402.lean#L626) · [第 8 条 · 阶段义务](条文补录501.lean#L1159) · [第 9 条 · 义务与禁止](条文补录602.lean#L326) · [第 10 条 · 列举情形择一核对](条文补录4201.lean#L655) · [第 11 条 · 日数余量](条文补录003.lean#L34) · [第 13 条 · 期限余量](数值规则.lean#L1410) · [第 14 条 · 日数余量](条文补录003.lean#L51) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L866) · [第 18 条 · 条件许可行为](条文补录901.lean#L1338) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L1638) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L1677) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L1690) |
| [辽宁省货物运输车辆超限超载治理条例](原文/辽宁省货物运输车辆超限超载治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L372) · [第 2 条 · 地域和事项](条文补录302.lean#L1025) · [第 3 条 · 原则适用核对](条文补录3801.lean#L558) · [第 5 条 · 建立与健全事项](条文补录1602.lean#L77) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 7 条 · 条件义务](条文补录402.lean#L639) · [第 8 条 · 规定要求核对](条文补录1401.lean#L754) · [第 9 条 · 条件义务](条文补录402.lean#L652) · [第 10 条 · 分项义务](条文补录302.lean#L1042) · [第 11 条 · 禁止行为](条文补录003.lean#L69) · [第 12 条 · 及时办理](条文补录1201.lean#L1651) · [第 13 条 · 清单义务适用](条文补录2001.lean#L573) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 15 条 · 义务](行为规范004.lean#L410) · [第 16 条 · 义务](行为规范004.lean#L414) · [第 19 条 · 分句条件义务](条文补录602.lean#L339) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L780) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L793) · [第 22 条 · 条件义务](条文补录402.lean#L665) · [第 24 条 · 禁止事项正反记录核对](条文补录9701.lean#L1412) · [第 25 条 · 义务](行为规范004.lean#L418) · [第 27 条 · 义务](行为规范004.lean#L422) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L1163) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L669) · [第 31 条 · 任一情形](条文补录003.lean#L86) · [第 32 条 · 任一情形](条文补录003.lean#L103) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1703) |
| [辽宁省边境沿海地区边防管理条例](原文/辽宁省边境沿海地区边防管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1436) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L572) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L446) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L975) · [第 6 条 · 直接负责事项](条文补录801.lean#L1016) · [第 7 条 · 加强工作](条文补录1701.lean#L740) · [第 8 条 · 条件义务](条文补录402.lean#L678) · [第 11 条 · 须事先取得批准](条文补录1301.lean#L1339) · [第 12 条 · 义务](行为规范004.lean#L429) · [第 13 条 · 日数余量](条文补录003.lean#L118) · [第 16 条 · 阶段义务](条文补录501.lean#L1172) · [第 17 条 · 并列行为核对](条文补录2301.lean#L642) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1664) · [第 20 条 · 规定要求核对](条文补录1401.lean#L767) · [第 23 条 · 罚款区间](条文补录003.lean#L133) · [第 24 条 · 罚款区间](条文补录003.lean#L150) · [第 25 条 · 罚款区间](条文补录003.lean#L163) · [第 26 条 · 罚款区间](条文补录003.lean#L176) · [第 27 条 · 罚款区间](数值规则.lean#L1424) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L1716) · [第 30 条 · 法律法规转致](条文补录1001.lean#L1729) · [第 31 条 · 分项释义同一对象核对](条文补录9201.lean#L191) · [第 33 条 · 施行日](条文补录003.lean#L193) |
| [辽宁省道路交通安全违法行为罚款执行标准规定](原文/辽宁省道路交通安全违法行为罚款执行标准规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f83691be03055) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1451) · [第 2 条 · 地域和事项](条文补录302.lean#L1063) · [第 4 条 · 履行时间限定核对](条文补录6201.lean#L218) · [第 5 条 · 条件许可行为](条文补录901.lean#L1351) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 7 条 · 期限余量](数值规则.lean#L1437) · [第 8 条 · 任一情形](条文补录003.lean#L206) · [第 9 条 · 任一情形](条文补录003.lean#L222) · [第 10 条 · 任一情形](条文补录003.lean#L237) · [第 12 条 · 任一情形](条文补录003.lean#L255) · [第 13 条 · 任一情形](条文补录003.lean#L271) · [第 14 条 · 任一情形](条文补录003.lean#L287) · [第 15 条 · 任一情形](条文补录003.lean#L303) · [第 16 条 · 任一情形](条文补录003.lean#L321) · [第 17 条 · 任一情形](条文补录003.lean#L339) · [第 18 条 · 任一情形](条文补录003.lean#L357) · [第 19 条 · 任一情形](条文补录003.lean#L375) · [第 20 条 · 任一情形](条文补录003.lean#L394) · [第 23 条 · 任一情形](条文补录003.lean#L411) · [第 24 条 · 任一情形](条文补录003.lean#L429) · [第 25 条 · 列举情形之一](条文补录302.lean#L1079) · [第 26 条 · 任一情形](条文补录003.lean#L451) · [第 27 条 · 任一情形](条文补录003.lean#L473) · [第 28 条 · 任一情形](条文补录003.lean#L498) · [第 29 条 · 任一情形](条文补录003.lean#L517) |
| [辽宁省道路运输管理条例](原文/辽宁省道路运输管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514) | 51 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L1466) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L206) · [第 5 条 · 义务](行为规范004.lean#L436) · [第 6 条 · 义务](行为规范004.lean#L440) · [第 7 条 · 条件下的两项义务](条文补录602.lean#L352) · [第 8 条 · 并列五项任务](条文补录1101.lean#L1560) · [第 9 条 · 义务](行为规范004.lean#L444) · [第 10 条 · 分句条件义务](条文补录602.lean#L365) · [第 11 条 · 义务](行为规范004.lean#L448) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 13 条 · 义务与禁止](条文补录602.lean#L378) · [第 14 条 · 义务](行为规范004.lean#L452) · [第 15 条 · 义务限定核对·依据或标准](条文补录10001.lean#L222) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L894) · [第 17 条 · 条件禁止](条文补录402.lean#L691) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L391) · [第 19 条 · 条件义务](条文补录402.lean#L704) · [第 20 条 · 条件下的义务与禁止](条文补录602.lean#L404) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L727) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L394) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 24 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 26 条 · 义务](行为规范004.lean#L456) · [第 27 条 · 分项禁止](条文补录302.lean#L1107) · [第 28 条 · 义务和禁令分句分别核对](条文补录10301.lean#L348) · [第 30 条 · 义务](行为规范004.lean#L460) · [第 31 条 · 条件义务](条文补录402.lean#L717) · [第 32 条 · 分句条件义务](条文补录602.lean#L417) · [第 33 条 · 普遍禁止](条文补录701.lean#L729) · [第 34 条 · 分项禁止](条文补录302.lean#L1131) · [第 35 条 · 义务](行为规范004.lean#L464) · [第 37 条 · 义务](行为规范004.lean#L468) · [第 38 条 · 规划方案核对](条文补录1401.lean#L780) · [第 39 条 · 条件义务](条文补录402.lean#L730) · [第 40 条 · 义务](行为规范004.lean#L472) · [第 41 条 · 义务](行为规范004.lean#L476) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L684) · [第 43 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 45 条 · 义务](行为规范004.lean#L480) · [第 46 条 · 罚款区间](条文补录003.lean#L536) · [第 47 条 · 罚款区间](数值规则.lean#L1455) · [第 48 条 · 任一情形](条文补录003.lean#L553) · [第 49 条 · 日数余量](条文补录003.lean#L572) · [第 50 条 · 列举行为择一核对](条文补录4201.lean#L683) |
| [辽宁省邮政条例](原文/辽宁省邮政条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1481) · [第 2 条 · 地域和事项](条文补录302.lean#L1150) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 4 条 · 单类引用要求核对](条文补录5201.lean#L747) · [第 5 条 · 职责分工事项](条文补录801.lean#L1031) · [第 6 条 · 义务](行为规范004.lean#L487) · [第 8 条 · 各级职责](条文补录701.lean#L742) · [第 9 条 · 义务](行为规范004.lean#L491) · [第 10 条 · 并列义务](条文补录402.lean#L743) · [第 11 条 · 禁止](行为规范004.lean#L495) · [第 12 条 · 义务](行为规范004.lean#L499) · [第 14 条 · 义务](行为规范004.lean#L503) · [第 15 条 · 日数余量](条文补录003.lean#L588) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L762) · [第 17 条 · 禁止行为](条文补录003.lean#L607) · [第 18 条 · 期限余量](数值规则.lean#L1470) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L1185) · [第 20 条 · 并列三项任务](条文补录1101.lean#L1573) · [第 21 条 · 两项禁止](条文补录602.lean#L430) · [第 23 条 · 义务](行为规范004.lean#L507) · [第 24 条 · 日数余量](条文补录003.lean#L625) · [第 25 条 · 禁止行为](条文补录003.lean#L638) · [第 26 条 · 签署事项核对](条文补录3001.lean#L259) · [第 27 条 · 数量下限](条文补录101.lean#L1697) · [第 28 条 · 符合要求核对](条文补录3801.lean#L586) · [第 29 条 · 数量下限](条文补录101.lean#L1709) · [第 30 条 · 先义务后禁止分句核对](条文补录4901.lean#L97) · [第 31 条 · 并列义务](条文补录402.lean#L756) · [第 32 条 · 阶段义务](条文补录501.lean#L1198) · [第 33 条 · 条件许可行为](条文补录901.lean#L1364) · [第 34 条 · 数量下限](条文补录101.lean#L1720) · [第 35 条 · 罚款区间](条文补录003.lean#L655) · [第 36 条 · 罚款区间](条文补录003.lean#L668) · [第 37 条 · 罚款区间](条文补录003.lean#L683) · [第 38 条 · 罚款区间](条文补录003.lean#L696) · [第 39 条 · 责令事项核对](条文补录2601.lean#L516) · [第 40 条 · 罚款区间](条文补录003.lean#L709) · [第 41 条 · 罚款上限](条文补录101.lean#L1732) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L1742) |
| [辽宁省铁路安全管理条例](原文/辽宁省铁路安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1496) · [第 2 条 · 地域和事项](条文补录302.lean#L1166) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L461) · [第 4 条 · 行动合法性核对](条文补录2501.lean#L806) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 职责分工事项](条文补录801.lean#L1061) · [第 7 条 · 义务](行为规范004.lean#L514) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 9 条 · 加强工作](条文补录1701.lean#L753) · [第 10 条 · 周期办理](条文补录1201.lean#L1677) · [第 11 条 · 建立与健全事项](条文补录1602.lean#L90) · [第 12 条 · 并列三项任务](条文补录1101.lean#L1586) · [第 13 条 · 义务](行为规范004.lean#L518) · [第 15 条 · 义务](行为规范004.lean#L522) · [第 17 条 · 规定要求核对](条文补录1401.lean#L793) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1432) · [第 20 条 · 及时办理](条文补录1201.lean#L1690) · [第 21 条 · 及时办理](条文补录1201.lean#L1703) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L1179) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 26 条 · 条件义务](条文补录402.lean#L769) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L641) · [第 28 条 · 期限余量](数值规则.lean#L1484) · [第 29 条 · 条件义务](条文补录402.lean#L782) · [第 31 条 · 条件义务](条文补录402.lean#L795) · [第 32 条 · 义务](行为规范004.lean#L526) · [第 33 条 · 条件权利行使](条文补录901.lean#L1377) · [第 34 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L697) · [第 36 条 · 责令改正事项核对](条文补录8901.lean#L131) · [第 37 条 · 罚款区间](条文补录003.lean#L722) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L501) · [第 39 条 · 施行日](条文补录003.lean#L735) |
| [辽宁省防沙治沙条例](原文/辽宁省防沙治沙条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e) | 37 | [第 2 条 · 地域和事项](条文补录302.lean#L1182) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L656) · [第 4 条 · 纳入或列入事项](条文补录1602.lean#L103) · [第 5 条 · 义务](行为规范001.lean#L520) · [第 6 条 · 义务](行为规范001.lean#L524) · [第 7 条 · 义务](行为规范001.lean#L528) · [第 8 条 · 条件下的两项义务](条文补录602.lean#L443) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L688) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L671) · [第 11 条 · 公告发布主体](条文补录2201.lean#L1221) · [第 13 条 · 条件义务](条文补录402.lean#L808) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 16 条 · 义务](行为规范001.lean#L532) · [第 17 条 · 义务](行为规范001.lean#L536) · [第 18 条 · 义务](行为规范001.lean#L540) · [第 19 条 · 义务](行为规范001.lean#L544) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 21 条 · 义务](行为规范001.lean#L548) · [第 22 条 · 明示途径核对](条文补录2701.lean#L701) · [第 23 条 · 条件禁止](条文补录402.lean#L821) · [第 24 条 · 组织实施事项](条文补录1701.lean#L766) · [第 25 条 · 义务](行为规范001.lean#L552) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L166) · [第 27 条 · 并列义务](条文补录402.lean#L834) · [第 29 条 · 义务](行为规范001.lean#L556) · [第 30 条 · 义务](行为规范001.lean#L560) · [第 31 条 · 义务](行为规范001.lean#L564) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L698) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L711) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L278) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L182) |
| [辽宁省防范和处置金融风险条例](原文/辽宁省防范和处置金融风险条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4) | 30 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L390) · [第 2 条 · 地域和事项](条文补录302.lean#L1200) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L208) · [第 4 条 · 并列原则核对](条文补录1401.lean#L806) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 7 条 · 职责分工事项](条文补录801.lean#L1076) · [第 8 条 · 加强工作](条文补录1701.lean#L779) · [第 9 条 · 义务](行为规范004.lean#L533) · [第 10 条 · 义务](行为规范004.lean#L537) · [第 11 条 · 并列义务](条文补录402.lean#L847) · [第 12 条 · 义务](行为规范004.lean#L541) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L412) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 15 条 · 义务](行为规范004.lean#L545) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 17 条 · 义务](行为规范004.lean#L549) · [第 19 条 · 并列行为核对](条文补录2301.lean#L656) · [第 20 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1716) · [第 22 条 · 单类引用要求核对](条文补录5201.lean#L792) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L1195) · [第 24 条 · 建立或设立事项](条文补录1602.lean#L116) · [第 25 条 · 条件许可行为](条文补录901.lean#L1390) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L725) · [第 29 条 · 已有规定转致核对](条文补录3301.lean#L222) · [第 30 条 · 施行日](条文补录003.lean#L748) |
| [辽宁省防震减灾条例](原文/辽宁省防震减灾条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4) | 40 | [第 2 条 · 地域和事项](条文补录302.lean#L1216) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L755) · [第 4 条 · 直接负责事项](条文补录801.lean#L1091) · [第 5 条 · 组织开展活动](条文补录1701.lean#L792) · [第 6 条 · 鼓励支持职责核对](条文补录2801.lean#L988) · [第 7 条 · 义务](行为规范004.lean#L556) · [第 8 条 · 并列行为核对](条文补录2301.lean#L670) · [第 9 条 · 组织职责核对](条文补录2801.lean#L1001) · [第 10 条 · 义务](行为规范004.lean#L560) · [第 11 条 · 义务](行为规范004.lean#L564) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L131) · [第 13 条 · 义务](行为规范004.lean#L568) · [第 14 条 · 备案报送路径与载明机关](条文补录7801.lean#L85) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L180) · [第 16 条 · 加强工作](条文补录1701.lean#L805) · [第 17 条 · 普遍禁止](条文补录701.lean#L768) · [第 18 条 · 期限余量](数值规则.lean#L1498) · [第 19 条 · 义务](行为规范004.lean#L572) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L1211) · [第 21 条 · 加强工作](条文补录1701.lean#L818) · [第 22 条 · 义务](行为规范004.lean#L576) · [第 23 条 · 义务](行为规范004.lean#L580) · [第 24 条 · 组织活动](条文补录1701.lean#L831) · [第 25 条 · 周期办理](条文补录1201.lean#L1729) · [第 26 条 · 并列两项任务](条文补录1101.lean#L1599) · [第 27 条 · 并列四项任务](条文补录1101.lean#L1612) · [第 28 条 · 义务](行为规范004.lean#L584) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1625) · [第 31 条 · 并列三项任务](条文补录1101.lean#L1638) · [第 32 条 · 依规办理核对](条文补录3801.lean#L600) · [第 33 条 · 事后履责分支核对](条文补录3701.lean#L712) · [第 34 条 · 立即办理](条文补录1201.lean#L1742) · [第 35 条 · 及时办理](条文补录1201.lean#L1755) · [第 36 条 · 义务](行为规范004.lean#L588) · [第 37 条 · 阶段义务](条文补录501.lean#L1211) · [第 38 条 · 事后履责分支核对](条文补录3701.lean#L726) |
| [辽宁省非物质文化遗产条例](原文/辽宁省非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1511) · [第 2 条 · 地域和事项](条文补录302.lean#L1232) · [第 5 条 · 并列义务](条文补录402.lean#L860) · [第 6 条 · 直接负责事项](条文补录801.lean#L1106) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L544) · [第 9 条 · 分项义务](条文补录302.lean#L1248) · [第 10 条 · 条件许可行为](条文补录901.lean#L1403) · [第 11 条 · 条件义务](条文补录402.lean#L873) · [第 12 条 · 数量下限](条文补录101.lean#L1745) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L922) · [第 14 条 · 并列行为核对](条文补录2301.lean#L684) · [第 15 条 · 全部条件](条文补录003.lean#L761) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L412) · [第 17 条 · 分项义务](条文补录302.lean#L1268) · [第 18 条 · 向字限定与同案行为核对](条文补录8101.lean#L446) · [第 19 条 · 清单义务适用](条文补录2001.lean#L587) · [第 20 条 · 逐项权利核对](条文补录4301.lean#L428) · [第 21 条 · 数量下限](条文补录101.lean#L1758) · [第 22 条 · 条件许可行为](条文补录901.lean#L1416) · [第 23 条 · 会同办理](条文补录1201.lean#L1768) · [第 26 条 · 可选组织及规划](条文补录3101.lean#L880) · [第 28 条 · 条件义务](条文补录402.lean#L886) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 30 条 · 明示途径核对](条文补录2701.lean#L714) · [第 31 条 · 明示途径核对](条文补录2701.lean#L727) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L1755) · [第 34 条 · 列举行为行政处分核对](条文补录3401.lean#L292) · [第 35 条 · 施行日](条文补录003.lean#L780) |
| [辽宁省预算审查监督条例](原文/辽宁省预算审查监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L408) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L515) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L476) · [第 4 条 · 健全或完善事项](条文补录1602.lean#L129) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 6 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1664) · [第 8 条 · 如实提供](条文补录1201.lean#L1781) · [第 9 条 · 主体许可行为](条文补录901.lean#L1429) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L411) · [第 12 条 · 阶段义务](条文补录501.lean#L1224) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1690) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L912) · [第 15 条 · 日数余量](条文补录003.lean#L793) · [第 16 条 · 按项核对审议与决定事项](条文补录9301.lean#L607) · [第 17 条 · 阶段义务](条文补录501.lean#L1237) · [第 18 条 · 清单义务适用](条文补录2001.lean#L601) · [第 19 条 · 分项义务](条文补录302.lean#L1291) · [第 20 条 · 可选组织及规划](条文补录3101.lean#L894) · [第 21 条 · 日数余量](条文补录003.lean#L808) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L444) · [第 23 条 · 逐年办理](条文补录1201.lean#L1794) · [第 24 条 · 及时办理](条文补录1201.lean#L1807) · [第 25 条 · 说明与告知内容核对](条文补录3001.lean#L272) · [第 27 条 · 日数余量](条文补录003.lean#L822) · [第 28 条 · 清单义务适用](条文补录2001.lean#L615) · [第 29 条 · 分项义务](条文补录302.lean#L1315) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L740) · [第 31 条 · 清单义务适用](条文补录2001.lean#L629) · [第 32 条 · 日数余量](条文补录003.lean#L836) · [第 33 条 · 阶段义务](条文补录501.lean#L1250) · [第 34 条 · 分项义务](条文补录302.lean#L1337) · [第 35 条 · 期限余量](数值规则.lean#L1513) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L930) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L1260) · [第 38 条 · 按项核对审议与决定事项](条文补录9301.lean#L624) · [第 39 条 · 及时办理](条文补录1201.lean#L1820) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L740) · [第 41 条 · 并列行为核对](条文补录2301.lean#L698) · [第 42 条 · 按项核对办理要求](条文补录9301.lean#L641) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L908) · [第 44 条 · 日数提前量核对](条文补录3201.lean#L54) · [第 45 条 · 报告报送要求](条文补录2401.lean#L310) · [第 46 条 · 阶段义务](条文补录501.lean#L1263) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L739) · [第 48 条 · 法律法规转致](条文补录1001.lean#L1768) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L832) · [第 50 条 · 及时办理](条文补录1202.lean#L13) · [第 51 条 · 主语或事项与履行记录](条文补录10701.lean#L430) · [第 52 条 · 施行日](条文补录003.lean#L850) |
| [辽宁省风景名胜保护管理暂行条例](原文/辽宁省风景名胜保护管理暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9) | 23 | [第 3 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L199) · [第 5 条 · 按明文援引核对办理](条文补录9401.lean#L430) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 9 条 · 禁止](行为规范001.lean#L571) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L419) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L448) · [第 14 条 · 办理管理主体](条文补录2201.lean#L1234) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L658) · [第 22 条 · 备案报送路径与载明机关](条文补录7801.lean#L100) |
| [辽宁省食品安全条例](原文/辽宁省食品安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1526) · [第 2 条 · 地域和事项](条文补录302.lean#L1358) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L686) · [第 5 条 · 建立或设立事项](条文补录1602.lean#L142) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L781) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1703) · [第 8 条 · 义务](行为规范004.lean#L595) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L550) · [第 10 条 · 并列三项任务](条文补录1101.lean#L1716) · [第 11 条 · 主体权利行使](条文补录901.lean#L1442) · [第 12 条 · 义务](行为规范004.lean#L599) · [第 13 条 · 数量下限](条文补录101.lean#L1774) · [第 14 条 · 义务](行为规范004.lean#L603) · [第 15 条 · 义务](行为规范004.lean#L607) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 18 条 · 义务](行为规范004.lean#L611) · [第 19 条 · 登记备案要求](条文补录2401.lean#L323) · [第 20 条 · 并列四项任务](条文补录1101.lean#L1729) · [第 21 条 · 工作日数余量](条文补录003.lean#L863) · [第 22 条 · 条件义务](条文补录402.lean#L899) · [第 23 条 · 条件义务](条文补录402.lean#L912) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L948) · [第 26 条 · 会同办理](条文补录1202.lean#L26) · [第 27 条 · 条件下的两项义务](条文补录602.lean#L456) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 30 条 · 期限余量](数值规则.lean#L1527) · [第 31 条 · 分项义务](条文补录302.lean#L1374) · [第 32 条 · 分项义务](条文补录302.lean#L1399) · [第 33 条 · 分句条件义务](条文补录602.lean#L469) · [第 34 条 · 条件义务](条文补录402.lean#L925) · [第 35 条 · 义务](行为规范004.lean#L615) · [第 36 条 · 禁止事项正反记录核对](条文补录9701.lean#L1452) · [第 37 条 · 义务](行为规范004.lean#L619) · [第 38 条 · 条件义务](条文补录402.lean#L938) · [第 40 条 · 数量下限](条文补录101.lean#L1787) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L1276) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L1456) · [第 45 条 · 分句条件义务](条文补录602.lean#L482) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L1292) · [第 49 条 · 正向行为及其限定核对](条文补录7601.lean#L1308) · [第 50 条 · 义务](行为规范004.lean#L623) · [第 51 条 · 义务](行为规范004.lean#L627) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L826) · [第 54 条 · 立即办理](条文补录1202.lean#L39) · [第 55 条 · 条件义务](条文补录402.lean#L951) · [第 56 条 · 条件义务](条文补录402.lean#L964) · [第 57 条 · 制定文件](条文补录1602.lean#L155) · [第 58 条 · 义务](行为规范004.lean#L631) · [第 59 条 · 并列三项任务](条文补录1101.lean#L1742) · [第 60 条 · 加强工作](条文补录1701.lean#L844) · [第 61 条 · 并列两项任务](条文补录1101.lean#L1755) · [第 62 条 · 义务](行为规范004.lean#L635) · [第 64 条 · 加强工作力度核对](条文补录2801.lean#L1014) · [第 65 条 · 义务](行为规范004.lean#L639) · [第 66 条 · 立即办理](条文补录1202.lean#L52) · [第 67 条 · 条件义务](条文补录402.lean#L977) · [第 68 条 · 并列四项任务](条文补录1101.lean#L1768) · [第 69 条 · 义务](行为规范004.lean#L643) · [第 70 条 · 并列三项任务](条文补录1101.lean#L1781) · [第 71 条 · 罚款区间](条文补录003.lean#L877) · [第 72 条 · 罚款区间](条文补录003.lean#L890) · [第 73 条 · 责令事项核对](条文补录2601.lean#L530) · [第 74 条 · 罚款区间](条文补录003.lean#L903) · [第 75 条 · 罚款区间](条文补录003.lean#L919) · [第 76 条 · 罚款区间](条文补录003.lean#L933) · [第 78 条 · 罚款区间](条文补录003.lean#L948) · [第 80 条 · 明示承办与办理环节](条文补录6501.lean#L842) · [第 82 条 · 罚款区间](条文补录003.lean#L966) · [第 83 条 · 列举行为择一核对](条文补录4201.lean#L753) · [第 84 条 · 处分对象与直接责任核对](条文补录8701.lean#L155) · [第 86 条 · 施行日](条文补录003.lean#L979) |
| [辽宁省高速公路管理条例](原文/辽宁省高速公路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf) | 39 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L1541) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L529) · [第 3 条 · 并列原则核对](条文补录1401.lean#L819) · [第 4 条 · 直接负责事项](条文补录801.lean#L1121) · [第 5 条 · 义务](行为规范004.lean#L650) · [第 6 条 · 义务](行为规范004.lean#L654) · [第 7 条 · 阶段义务](条文补录501.lean#L1276) · [第 8 条 · 及时办理](条文补录1202.lean#L65) · [第 9 条 · 加强工作](条文补录1701.lean#L857) · [第 10 条 · 禁止行为](条文补录003.lean#L992) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L1289) · [第 14 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 16 条 · 标准规范核对](条文补录1401.lean#L832) · [第 17 条 · 禁止事项明示除外核对](条文补录8601.lean#L83) · [第 18 条 · 分句条件义务](条文补录602.lean#L495) · [第 19 条 · 阶段义务](条文补录501.lean#L1302) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L466) · [第 22 条 · 阶段禁止](条文补录501.lean#L1315) · [第 23 条 · 条件义务](条文补录402.lean#L990) · [第 24 条 · 阶段义务](条文补录501.lean#L1328) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L845) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L460) · [第 31 条 · 任一情形](条文补录003.lean#L1013) · [第 36 条 · 条件许可行为](条文补录901.lean#L1455) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L1781) |
| [辽宁省黑土地保护条例](原文/辽宁省黑土地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L426) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L147) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L491) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L794) · [第 5 条 · 直接负责事项](条文补录801.lean#L1136) · [第 6 条 · 及时办理](条文补录1202.lean#L78) · [第 7 条 · 普遍禁止](条文补录701.lean#L807) · [第 8 条 · 并列四项任务](条文补录1101.lean#L1794) · [第 9 条 · 义务](行为规范004.lean#L661) · [第 10 条 · 义务](行为规范004.lean#L665) · [第 11 条 · 层级履行核对](条文补录4701.lean#L193) · [第 12 条 · 纳入或列入事项](条文补录1602.lean#L168) · [第 13 条 · 义务](行为规范004.lean#L669) · [第 14 条 · 义务](行为规范004.lean#L673) · [第 15 条 · 义务](行为规范004.lean#L677) · [第 16 条 · 组织职责核对](条文补录2801.lean#L1027) · [第 19 条 · 加强工作](条文补录1701.lean#L870) · [第 20 条 · 条件义务](条文补录402.lean#L1003) · [第 21 条 · 对字限定与同案行为核对](条文补录8101.lean#L461) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1174) · [第 23 条 · 办理程度核对](条文补录2501.lean#L858) · [第 25 条 · 条件义务](条文补录402.lean#L1016) · [第 26 条 · 义务限定核对·用途限定](条文补录10001.lean#L243) · [第 27 条 · 阶段义务](条文补录501.lean#L1341) · [第 28 条 · 可选申请及提议](条文补录3101.lean#L922) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L767) · [第 30 条 · 倍数罚款](条文补录101.lean#L1799) · [第 31 条 · 罚款区间](条文补录003.lean#L1029) · [第 32 条 · 罚款区间](数值规则.lean#L1543) · [第 33 条 · 另有规定援引核对](条文补录8001.lean#L341) · [第 34 条 · 施行日](条文补录003.lean#L1043) |
| [辽宁省公共卫生应急管理条例](原文/辽宁省公共卫生应急管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0996b40120ba) | 待核 | — |
| [辽宁省契税具体适用税率的调整方案](原文/辽宁省契税具体适用税率的调整方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0184eb97169551af) | 待核 | — |
| [辽宁省实施《中华人民共和国森林法》办法](原文/辽宁省实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08f795e025a) | 待核 | — |
| [辽宁省实施契税法授权事项的方案](原文/辽宁省实施契税法授权事项的方案.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c306822df2c2b) | 待核 | — |
| [辽宁省渔业管理条例](原文/辽宁省渔业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ae94b61631364) | 待核 | — |
| [辽宁省港口管理规定](原文/辽宁省港口管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818225814401825da693da2d73) | 待核 | — |
| [辽宁省统计管理条例](原文/辽宁省统计管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae7e62059f5) | 待核 | — |

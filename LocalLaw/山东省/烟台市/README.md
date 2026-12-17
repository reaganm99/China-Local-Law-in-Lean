# 烟台市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 27 件**　共归档 27 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,023 / 1,023 个可计条号，其中 997 条涉及具体规则，另有 26 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [烟台市停车管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38)

2025年8月25日通过，2025年9月26日山东省人大常委会批准。

> 第三十八条　除交通场站停车场、停车楼、机械式立体停车场等场所外，实行政府定价、政府指导价的公共停车场应当给予机动车不少于三十分钟的免费停放时长。鼓励实行市场调节价的公共停车场参照执行。
> 军车以及执行公务的警车、消防车、救护车、工程抢险车、市政服务车等实行免费停放。

[第 38 条 · 第一款第一句 · 查看 Lean 形式化](烟台市停车管理条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsFreeParkingMinimum (freeSeconds : Nat) (regulatedPricing exemptSite : Bool) : Prop :=
  regulatedPricing = false ∨ exemptSite = true ∨ 1800 ≤ freeSeconds

theorem short_duration_iff_scope_exception (freeSeconds : Nat) (regulatedPricing exemptSite : Bool)
    (belowMinimum : freeSeconds < 1800) :
    meetsFreeParkingMinimum freeSeconds regulatedPricing exemptSite ↔
      regulatedPricing = false ∨ exemptSite = true := by
  simp [meetsFreeParkingMinimum, Nat.not_le_of_gt belowMinimum]

example : meetsFreeParkingMinimum 1800 true false := by unfold meetsFreeParkingMinimum; decide
example : ¬ meetsFreeParkingMinimum 1799 true false := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 true true := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 false false := by unfold meetsFreeParkingMinimum; decide
```

</details>

### [烟台市全民阅读促进条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e)

索引公布日 2019-02-13，施行日 2019-04-01。

> 第四十九条　本条例所称市、县（市、区）公共图书馆是指市、县（市、区）人民政府设立的公共图书馆。

[第 49 条 · 仅表示本条例中市、县（市、区）公共图书馆的定义。 · 查看 Lean 形式化](烟台市全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示本条例中市、县（市、区）公共图书馆的定义。。同时具备公共图书馆属性和由市或县（市、区）人民政府设立的条件时，属于本条例所称的公共图书馆。 -/
inductive LibraryFounder where
  | municipalGovernment
  | countyLevelGovernment
  | other
def IsLocalPublicLibrary (publicLibrary : Bool) (founder : LibraryFounder) : Bool :=
  publicLibrary &&
    (match founder with
    | .municipalGovernment | .countyLevelGovernment => true
    | .other => false)
theorem countyFounderAloneInsufficient :
    IsLocalPublicLibrary false .countyLevelGovernment = false := by decide
example : IsLocalPublicLibrary true .municipalGovernment = true := by decide
example : IsLocalPublicLibrary true .other = false := by decide
```

</details>

### [烟台市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08)

索引公布日 2021-09-30，施行日 2022-01-01。

> 第七条　任何单位和个人有权劝阻、监督或者通过12345、110电话和政务服务平台举报违反本条例的行为。
> 受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。

[第 7 条 · 举报渠道 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报渠道。单位和个人可通过12345、110电话和政务服务平台举报。 -/
def listedReportingChannel (channel : Nat) : Bool := channel == 12345 || channel == 110 || channel == 0
theorem governmentPlatformSupportsReporting : listedReportingChannel 0 = true := by decide
example : listedReportingChannel 12345 = true := by decide
example : listedReportingChannel 119 = false := by decide
```

</details>

> 第十条　在重点管理区内养犬的，每户限养一只。
> 重点管理区内，除本条例第二条第二款所列情形外，其他单位不得养犬。

[第 10 条 · 重点管理区住户数量 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区住户数量。重点管理区每户限养一只。 -/
def exceedsHouseholdLimit (keyArea : Bool) (dogs : Nat) : Bool := keyArea && 1 < dogs
theorem twoDogsExceedHouseholdLimit : exceedsHouseholdLimit true 2 = true := by decide
example : exceedsHouseholdLimit true 3 = true := by decide
example : exceedsHouseholdLimit true 1 = false := by decide
```

</details>

> 第十四条　养犬登记证的有效期为一年。期满需要继续养犬的，在有效期届满前三十日内，养犬人应当凭犬只狂犬病免疫证明和养犬登记证，办理犬只续养手续。

[第 14 条 · 换证申请时段 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 换证申请时段。期满继续养犬的，办理犬只续养手续的期间为有效期届满前三十日内。 -/
def renewalWindow (daysBeforeExpiry : Nat) : Bool := 0 < daysBeforeExpiry && daysBeforeExpiry ≤ 30
theorem thirtyDaysBeforeExpiryInWindow : renewalWindow 30 = true := by decide
example : renewalWindow 1 = true := by decide
example : renewalWindow 31 = false := by decide
```

</details>

> 第十五条　在重点管理区内，养犬登记和办理犬只续养手续应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。

[第 15 条 · 服务费收取程序 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务费收取程序。养犬管理服务费的收取须经省有关部门批准后执行。 -/
def feeCollectionProcedureSatisfied (applicationFiled provincialApproval : Bool) : Bool := applicationFiled && provincialApproval
theorem approvalRequiredBeforeFeeCollection (filed : Bool) : feeCollectionProcedureSatisfied filed false = false := by cases filed <;> rfl
example : feeCollectionProcedureSatisfied true true = true := by decide
example : feeCollectionProcedureSatisfied true false = false := by decide
```

</details>

> 第十七条　下列场所，除专门为犬只提供服务的区域外，禁止饲养犬只和携犬进入：
> （一）机关办公、医疗保健、教育培训、金融机构、烈士陵园等；
> （二）图书馆、博物馆、体育场馆、纪念馆、科技馆、美术馆、少年宫、文化宫、影剧院、会展中心、海水浴场等；
> （三）饭店、宾馆、商场、超市等；
> （四）除出租车以外的公共交通工具，候车（机、船）室；
> （五）法律、法规规定的其他场所。
> 前款规定场所的经营管理者，应当设置禁止携犬进入的明显标识。其他场所的经营管理者，可以禁止携犬进入。
> 盲人携带导盲犬不受第一款、第二款的限制。

[第 17 条 · 场所管理者设置标识 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所管理者设置标识。所列场所的经营管理者设置禁止携犬进入的明显标识，专为犬只提供服务的区域除外。 -/
def mustDisplayDogEntrySign (listedPremises dogServiceArea : Bool) : Bool := listedPremises && !dogServiceArea
theorem dogServiceAreaExemptFromSignRule (listed : Bool) : mustDisplayDogEntrySign listed true = false := by cases listed <;> rfl
example : mustDisplayDogEntrySign true false = true := by decide
example : mustDisplayDogEntrySign false false = false := by decide
```

</details>

> 第二十九条　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。

[第 29 条 · 处罚权相对集中 · 查看 Lean 形式化](烟台市养犬管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚权相对集中。有关规定将行政处罚权相对集中至综合行政执法部门的，依照相应规定。 -/
def applyConcentratedEnforcement (ordinancePenalty centralizedAssignment : Bool) : Bool := ordinancePenalty && centralizedAssignment
theorem centralizedAssignmentApplies : applyConcentratedEnforcement true true = true := by decide
example : applyConcentratedEnforcement true true = true := by decide
example : applyConcentratedEnforcement true false = false := by decide
```

</details>

### [烟台市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第三十九条　养老服务组织聘用的医护人员与医疗机构同类专业技术人员在职称评定、职业技能培训等方面享受同等待遇。
> 养老机构内设医疗机构和服务场所的医护人员纳入卫生健康部门管理。

[第 39 条 · 仅表示医护人员在两类明确列举事项的待遇及内设场所人员的部门管理归属。 · 查看 Lean 形式化](烟台市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示医护人员在两类明确列举事项的待遇及内设场所人员的部门管理归属。。养老服务组织聘用的医护人员在职称评定和职业技能培训方面与医疗机构同类人员享受同等待遇，养老机构内设医疗机构和服务场所的医护人员纳入卫生健康部门管理。 -/
inductive TreatmentContext where
  | professionalTitle
  | skillsTraining
  | unclassified
def EqualTreatmentCovered (hiredCareStaff comparableProfessional : Bool)
    (context : TreatmentContext) : Bool :=
  hiredCareStaff && comparableProfessional &&
    (match context with
    | .professionalTitle | .skillsTraining => true
    | .unclassified => false)
inductive CareWorkplace where
  | internalMedicalInstitution
  | internalServiceSite
  | other
def HealthDepartmentManages (healthcareStaff : Bool) (workplace : CareWorkplace) : Bool :=
  healthcareStaff &&
    (match workplace with
    | .internalMedicalInstitution | .internalServiceSite => true
    | .other => false)
theorem equivalentTreatmentForSkillsTraining :
    EqualTreatmentCovered true true .skillsTraining = true := by decide
example : EqualTreatmentCovered true false .professionalTitle = false := by decide
example : HealthDepartmentManages true .internalServiceSite = true := by decide
example : HealthDepartmentManages false .internalMedicalInstitution = false := by decide
```

</details>

### [烟台市养马岛生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十三条　养马岛的建设应当对土地资源、水资源以及能源状况进行调查评估，依法进行生态环境影响评价。

[第 13 条 · 养马岛建设的调查评估和环境影响评价 · 查看 Lean 形式化](烟台市养马岛生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养马岛建设的调查评估和环境影响评价。建设应调查评估土地资源、水资源和能源状况，并依法进行生态环境影响评价。 -/
def constructionAssessments (land water energy environmentalImpact : Bool) : Bool :=
  land && water && energy && environmentalImpact

theorem construction_requires_all_assessments (land water energy environmentalImpact : Bool) :
    constructionAssessments land water energy environmentalImpact = true →
    land = true ∧ water = true ∧ energy = true ∧ environmentalImpact = true := by
  cases land <;> cases water <;> cases energy <;> cases environmentalImpact <;> decide

example : constructionAssessments true true true true = true := rfl
example : constructionAssessments true true false true = false := rfl
```

</details>

> 第十四条　严格控制养马岛产业发展方向，有序搬迁岛内与海洋和旅游无关的工业项目。

[第 14 条 · 养马岛产业发展与工业项目搬迁 · 查看 Lean 形式化](烟台市养马岛生态环境保护条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养马岛产业发展与工业项目搬迁。严格控制养马岛产业发展方向，岛内与海洋和旅游均无关的工业项目须有序搬迁 -/
structure IslandIndustry where
  onIsland : Bool
  industrialProject : Bool
  marineRelated : Bool
  tourismRelated : Bool

def industrialDevelopmentConforms
    (project : IslandIndustry) (directionStrictlyControlled relocatedOrderly : Bool) : Bool :=
  let requiresRelocation :=
    project.onIsland && project.industrialProject && !project.marineRelated && !project.tourismRelated
  directionStrictlyControlled && (!requiresRelocation || relocatedOrderly)

theorem unrelatedIslandIndustryRequiresOrderlyRelocation (control relocation : Bool) :
    industrialDevelopmentConforms ⟨true, true, false, false⟩ control relocation =
      (control && relocation) := rfl

example : industrialDevelopmentConforms ⟨true, true, false, false⟩ true true = true := by decide
example : industrialDevelopmentConforms ⟨true, true, false, false⟩ true false = false := by decide
example : industrialDevelopmentConforms ⟨true, true, false, true⟩ true false = true := by decide
example : industrialDevelopmentConforms ⟨true, true, true, false⟩ false false = false := by decide
```

</details>

> 第十九条　建设岛内市政管网，污水集中收集，处理达标后排放；禁止在自然保护地、重要渔业水域、海水浴场、生态保护红线区域及其他需要特别保护的区域，新设工业排污口和城镇污水集中处理设施排污口，禁止污水直接排海；法律、行政法规另有规定的除外。

[第 19 条 · 新设工业和城镇污水集中处理设施排污口及污水直接排海禁令 · 查看 Lean 形式化](烟台市养马岛生态环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新设工业和城镇污水集中处理设施排污口及污水直接排海禁令。在特别保护区域新设所列排污口，或将污水直接排海，均受禁止，法律、行政法规另有规定的除外。 -/
inductive SewageOutlet where
  | industrial
  | municipalCentralTreatment
  | other

def listedOutlet : SewageOutlet → Bool
  | .industrial => true
  | .municipalCentralTreatment => true
  | .other => false

def isDischargeProhibited (speciallyProtected newlyEstablished : Bool)
    (outlet : SewageOutlet) (directToSea statutoryException : Bool) : Bool :=
  !statutoryException &&
    (directToSea || (speciallyProtected && newlyEstablished && listedOutlet outlet))

theorem direct_sewage_discharge_prohibited (protectedArea newOutlet : Bool)
    (kind : SewageOutlet) :
    isDischargeProhibited protectedArea newOutlet kind true false = true := rfl

example : isDischargeProhibited true true .industrial false false = true := rfl
example : isDischargeProhibited true true .municipalCentralTreatment true true = false := rfl
example : isDischargeProhibited true false .industrial false false = false := rfl
```

</details>

### [烟台市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3)

索引公布日 2016-03-30。

> 第四十四条　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。修改地方性法规的，还应当提交修改前后的对照文本。地方性法规草案的说明应当包括制定或修改地方性法规的必要性、可行性和主要内容，以及起草过程中对重大分歧意见的协调处理情况。

[第 44 条 · 提案材料 · 查看 Lean 形式化](烟台市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提案材料。提交草案、说明和必要参阅资料，修改法规时另需对照文本 -/
def filingComplete (draft explanation references amendment comparison : Bool) : Bool :=
  draft && explanation && references && (!amendment || comparison)

theorem amendmentMissingComparison : filingComplete true true true true false = false := rfl

example : filingComplete true true true true true = true := rfl
example : filingComplete true false true false false = false := rfl
```

</details>

> 第四十六条　向市人民代表大会常务委员会提出地方性法规案，应当于常务委员会会议举行的一个月前提出。如不能按期提出，需写出报告，向主任会议说明情况。

[第 46 条 · 向市人大常委会提出法规案 · 查看 Lean 形式化](烟台市制定地方性法规条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向市人大常委会提出法规案。以会议一个月前为期限，不能按期提出时须以书面报告向主任会议说明情况 -/
def meetsFilingProcedure (onTime writtenReport explainedToDirectors : Bool) : Bool :=
  onTime || (writtenReport && explainedToDirectors)

theorem lateFilingNeedsExplanation (writtenReport : Bool) :
    meetsFilingProcedure false writtenReport false = false := by
  cases writtenReport <;> rfl

example : meetsFilingProcedure false true true = true := rfl
example : meetsFilingProcedure false false true = false := rfl
```

</details>

> 第五十五条　地方性法规的修改和废止程序，适用本条例第三章、第四章的有关规定。

[第 55 条 · 地方性法规修改和废止的程序依据 · 查看 Lean 形式化](烟台市制定地方性法规条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规修改和废止的程序依据。地方性法规修改、废止均适用本条例第三章、第四章的有关规定 -/
inductive LegislativeProcedure where
  | amendment
  | repeal
  | other

def art55RefersToChapter (procedure : LegislativeProcedure) (chapter : Nat) : Bool :=
  match procedure with
  | .amendment | .repeal => chapter == 3 || chapter == 4
  | .other => false

theorem amendmentAndRepealReferToBothChapters (chapter : Nat) :
    (art55RefersToChapter .amendment chapter = true ∧
      art55RefersToChapter .repeal chapter = true) ↔ chapter = 3 ∨ chapter = 4 := by
  simp [art55RefersToChapter]

example : art55RefersToChapter .amendment 3 = true := by decide
example : art55RefersToChapter .repeal 4 = true := by decide
example : art55RefersToChapter .repeal 2 = false := by decide
example : art55RefersToChapter .other 3 = false := by decide
```

</details>

### [烟台市安全生产监督管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223)

索引公布日 2022-09-22，施行日 2022-12-01。

> 第十四条　生产经营单位应当明确本单位从业人员配备劳动防护用品的种类和型号，按照规定为从业人员无偿提供符合国家标准或者行业标准的劳动防护用品，督促、检查、教育从业人员按照使用规则佩戴和使用，不得以货币形式或者其他物品替代。购买和发放劳动防护用品的情况应当如实记录。
> 从业人员在作业过程中，应当严格落实岗位安全责任，遵守本单位的安全生产规章制度和操作规程，正确佩戴和使用劳动防护用品。

[第 14 条 · 生产经营单位提供劳动防护用品 · 查看 Lean 形式化](烟台市安全生产监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营单位提供劳动防护用品。用品须无偿提供，符合国家或行业标准，不得以货币或其他物品替代 -/
def meetsEquipmentProvision (free nationalStandard industryStandard substituted : Bool) : Bool :=
  free && (nationalStandard || industryStandard) && !substituted

theorem replacementFailsProvision :
    meetsEquipmentProvision true true true true = false := rfl

example : meetsEquipmentProvision true false true false = true := rfl
example : meetsEquipmentProvision true false false false = false := rfl
```

</details>

> 第十九条　建筑、安装、拆除施工以及外墙清洗等高空作业，应当严格遵守国家和省相关安全管理规定，采取由专业人员搭建脚手架和吊装设施设备、铺设安全网等防护措施，相关作业人员应当依法取得相关作业资格。
> 恶劣气象条件可能危及生产、施工、经营场所安全的，应当停止作业或者运行，并采取应急处置措施；因特殊情况确需作业或者运行的，应当采取专门措施保障安全。

[第 19 条 · 恶劣气象可能危及场所安全时的作业管理 · 查看 Lean 形式化](烟台市安全生产监督管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恶劣气象可能危及场所安全时的作业管理。一般要求停止作业或运行并采取应急处置措施，特殊情况确需继续时须有专门措施 -/
def meetsWeatherProcedure (stopped emergencyResponse speciallyNecessary specialMeasures : Bool) :
    Bool :=
  if stopped then emergencyResponse else speciallyNecessary && specialMeasures

theorem continuationNeedsSpecialMeasures :
    meetsWeatherProcedure false true true false = false := rfl

example : meetsWeatherProcedure true true false false = true := rfl
example : meetsWeatherProcedure false true false true = false := rfl
```

</details>

### [烟台市客运出租汽车管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e)

索引公布日 2024-07-25，施行日 2024-07-25。

> 第五条　从事客运出租汽车经营的车辆应当安装符合国家和行业标准的具有行驶记录功能的卫星定位装置、应急报警装置，并根据交通运输主管部门的相关要求安装车内监控等信息化设备。
> 前款信息化装置和设备使用过程中涉及的个人信息数据的处理，应当遵守数据安全和个人信息保护等有关法律、法规。

[第 5 条 · 第二款数据处理 · 查看 Lean 形式化](烟台市客运出租汽车管理若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款数据处理。设备使用中涉及的个人信息数据处理应遵守数据安全和个人信息保护等规定。 -/
def taxiDataCompliance (dataSecurity personalInformationProtection : Bool) : Bool := dataSecurity && personalInformationProtection
theorem personalInformationComplianceRequired (dataSecurity : Bool) : taxiDataCompliance dataSecurity false = false := by cases dataSecurity <;> rfl
example : taxiDataCompliance true true = true := by decide
example : taxiDataCompliance true false = false := by decide
```

</details>

> 第十一条　客运出租汽车驾驶员利用客运出租汽车从事违法活动或者在经营活动中以侮辱、殴打等方式侵害他人合法权益，受到行政拘留处罚或者刑事处罚的，由交通运输主管部门吊销客运出租汽车驾驶员从业资格证件。

[第 11 条 · 从业资格吊销 · 查看 Lean 形式化](烟台市客运出租汽车管理若干规定.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从业资格吊销。驾驶员实施条列行为并受到行政拘留或刑事处罚，由交通运输主管部门吊销从业资格。 -/
def transportAuthorityRevokes (listedConduct administrativeDetention criminalPunishment : Bool) : Bool := listedConduct && (administrativeDetention || criminalPunishment)
theorem qualifyingMisconductRequired (detention punishment : Bool) : transportAuthorityRevokes false detention punishment = false := rfl
example : transportAuthorityRevokes true false true = true := by decide
example : transportAuthorityRevokes true false false = false := by decide
```

</details>

### [烟台市房屋使用安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5)

索引公布日 2022-12-21，施行日 2023-01-01。

> 第十五条　使用建筑幕墙的房屋，房屋使用安全责任人应当加强对建筑幕墙的安全检查和维修、养护，发现建筑幕墙存在破损、脱落等安全隐患的，应当及时设置明显的警示标志，并采取相应防护措施。

[第 15 条 · 建筑幕墙发现安全隐患后的责任 · 查看 Lean 形式化](烟台市房屋使用安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑幕墙发现安全隐患后的责任。发现隐患后须及时设置明显警示标志并采取相应防护措施 -/
def meetsCurtainWallResponse (hazard timelyVisibleWarning protectiveMeasures : Bool) : Bool :=
  !hazard || (timelyVisibleWarning && protectiveMeasures)

theorem warningAloneInsufficient : meetsCurtainWallResponse true true false = false := rfl

example : meetsCurtainWallResponse true true true = true := rfl
example : meetsCurtainWallResponse true false true = false := rfl
```

</details>

> 第三十条　经鉴定属于停止使用、整体拆除的危险房屋不得用于居住或者作为生产经营场所。

[第 30 条 · 危险房屋的使用限制 · 查看 Lean 形式化](烟台市房屋使用安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 危险房屋的使用限制。鉴定为停止使用或整体拆除的危险房屋禁止用于居住或生产经营 -/
def triggersDangerousBuildingBan (stopUse demolish residence business : Bool) : Bool :=
  (stopUse || demolish) && (residence || business)

theorem demolitionBusinessProhibited :
    triggersDangerousBuildingBan false true false true = true := rfl

example : triggersDangerousBuildingBan true false true false = true := rfl
example : triggersDangerousBuildingBan false false true true = false := rfl
```

</details>

### [烟台市数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf)

索引公布日 2024-11-21，施行日 2025-01-01。

> 第五十五条　任何组织、个人不得侵占或者擅自迁移、拆除数字基础设施，不得实施违法侵入、干扰、破坏数字基础设施的活动，不得危害数字基础设施安全。

[第 55 条 · 数字基础设施保护 · 查看 Lean 形式化](烟台市数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字基础设施保护。禁止组织和个人实施条文所列侵害行为，迁移或拆除以擅自实施为本项禁止条件 -/
inductive Article55Actor where
  | organization
  | individual

inductive Article55Conduct where
  | occupation
  | relocation (authorized : Bool)
  | removal (authorized : Bool)
  | intrusion (unlawful : Bool)
  | interference (unlawful : Bool)
  | damage (unlawful : Bool)
  | endangerSafety
  | other

def article55Prohibited (_actor : Article55Actor) (conduct : Article55Conduct) : Bool :=
  match conduct with
  | .occupation | .endangerSafety => true
  | .relocation authorized | .removal authorized => !authorized
  | .intrusion unlawful | .interference unlawful | .damage unlawful => unlawful
  | .other => false

theorem unauthorizedRelocationProhibited (actor : Article55Actor) :
    article55Prohibited actor (.relocation false) = true := by rfl

example : article55Prohibited .individual (.relocation true) = false := by decide
example : article55Prohibited .organization .endangerSafety = true := by decide
```

</details>

### [烟台市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十九条　文明旅游，并遵守以下规范：
> （一）尊重当地风俗习惯、文化传统和宗教信仰；
> （二）爱护旅游资源，爱护文物、古迹，不随意刻划、涂抹，不攀爬、触摸文物，拍照摄像遵守规定；
> （三）在英雄烈士纪念设施保护范围内，不得从事有损纪念英雄烈士环境和氛围的活动；
> （四）服从景区景点管理，爱护景区景点公共设施；
> （五）海滨旅游不拾捡、带离球石，不使用非专用食物投喂海鸟、海豹等野生动物。

[第 19 条 · 海滨旅游行为 · 查看 Lean 形式化](烟台市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海滨旅游行为。不得拾捡或带离球石，不得使用非专用食物投喂野生动物 -/
def meetsCoastalTourismRules (pickedPebbles removedPebbles fedNonSpecialFood : Bool) : Bool :=
  !pickedPebbles && !removedPebbles && !fedNonSpecialFood

theorem pickingPebblesFails : meetsCoastalTourismRules true false false = false := rfl

example : meetsCoastalTourismRules false false false = true := rfl
example : meetsCoastalTourismRules false false true = false := rfl
```

</details>

> 第二十二条　保护野生动物。抵制违法食用野生动物，养成文明健康的生活方式。

[第 22 条 · 野生动物保护和文明健康生活 · 查看 Lean 形式化](烟台市文明行为促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动物保护和文明健康生活。核对保护野生动物、抵制违法食用野生动物和养成文明健康的生活方式三个要求 -/
def wildlifeConductConforms (protectsWildlife resistsUnlawfulConsumption
    adoptsCivilizedHealthyLifestyle : Bool) : Bool :=
  protectsWildlife && resistsUnlawfulConsumption && adoptsCivilizedHealthyLifestyle

theorem wildlifeConductRequiresAllThree (protects resists adopts : Bool) :
    wildlifeConductConforms protects resists adopts = true ↔
      protects = true ∧ resists = true ∧ adopts = true := by
  cases protects <;> cases resists <;> cases adopts <;> decide

example : wildlifeConductConforms true true true = true := by decide
example : wildlifeConductConforms true false true = false := by decide
```

</details>

> 第三十九条　鼓励和支持参加“双拥”和军民共建活动。自觉履行保护军事设施的义务，维护军人、军属和退役军人的合法权益。

[第 39 条 · 节选：“双拥”、军民共建活动与合法权益 · 查看 Lean 形式化](烟台市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选：“双拥”、军民共建活动与合法权益。鼓励和支持参加两类活动，维护军人、军属和退役军人的合法权益 -/
inductive JointActivity where
  | mutualSupport
  | civilMilitaryCooperation
  | other

def participationEncouragedAndSupported : JointActivity → Bool
  | .mutualSupport | .civilMilitaryCooperation => true
  | .other => false

def protectsListedRights (serviceMembers militaryFamilies veterans : Bool) : Bool :=
  serviceMembers && militaryFamilies && veterans

theorem rightsProtectionIncludesVeterans (veterans : Bool) :
    protectsListedRights true true veterans = veterans := rfl

example : participationEncouragedAndSupported .civilMilitaryCooperation = true := by decide
example : participationEncouragedAndSupported .other = false := by decide
example : protectsListedRights true true true = true := by decide
example : protectsListedRights true true false = false := by decide
```

</details>

> 第四十一条　违反本条例第十四条第四项规定的，依据《烟台市燃放烟花爆竹管理条例》的规定予以处罚。

[第 41 条 · 违反第十四条第四项的处罚转引 · 查看 Lean 形式化](烟台市文明行为促进条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十四条第四项的处罚转引。以违反第十四条第四项为前提，依据《烟台市燃放烟花爆竹管理条例》的规定予以处罚 -/
inductive PenaltyBasis where
  | yantaiFireworksManagementRegulation
  deriving DecidableEq

def art41PenaltyBasis (violatesItemFour violatesOtherItem : Bool) : Option PenaltyBasis :=
  match violatesItemFour, violatesOtherItem with
  | true, _ => some .yantaiFireworksManagementRegulation
  | false, _ => none

theorem fireworksPenaltyReferralForItemFour (violatesOtherItem : Bool) :
    art41PenaltyBasis true violatesOtherItem = some .yantaiFireworksManagementRegulation := rfl

example : art41PenaltyBasis true false = some .yantaiFireworksManagementRegulation := by decide
example : art41PenaltyBasis false true = none := by decide
```

</details>

> 第四十二条　违反本条例第十七条第四项规定，在城市规划区范围内，携犬出户不束犬链（绳）的，由公安机关责令改正，处五十元以上二百元以下的罚款；不及时清除排泄物的，由城市管理部门责令改正，处五十元以上二百元以下的罚款。

[第 42 条 · 城市规划区内携犬出户不束犬绳的罚款幅度 · 查看 Lean 形式化](烟台市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市规划区内携犬出户不束犬绳的罚款幅度。城市规划区内携犬出户未束犬绳时，罚款幅度为五十至二百元，含端点 -/
def leashFineInRange (inPlanningZone tookDogOut leashed : Bool) (yuan : Nat) : Bool :=
  inPlanningZone && tookDogOut && !leashed && decide (50 ≤ yuan ∧ yuan ≤ 200)

theorem unleashedDogFineIncludesUpperBound :
    leashFineInRange true true false 200 = true := by decide

example : leashFineInRange true true false 50 = true := by decide
example : leashFineInRange true true false 201 = false := by decide
example : leashFineInRange false true false 50 = false := by decide
```

</details>

### [烟台市海上交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955)

索引公布日 2025-11-21，施行日 2026-01-01。

> 第二十九条　客运船舶经营人应当安排安全管理人员及时纠正乘客不符合安全要求的行为，维护乘客上下船舶秩序，防止发生安全事故，发现异常情况应当及时采取应急措施。

[第 29 条 · 仅表示客运船舶上下船乘客秩序的人员安排，不展开纠正行为和应急措施。 · 查看 Lean 形式化](烟台市海上交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示客运船舶上下船乘客秩序的人员安排，不展开纠正行为和应急措施。。在客运船舶上下船的场景，经营人应安排安全管理人员维护乘客秩序。 -/
def BoardingOrderStaffRequired (passengerVessel boardingOrLeaving : Bool) : Bool :=
  passengerVessel && boardingOrLeaving
theorem boardingOrderNeedsPassengerVessel (boardingOrLeaving : Bool) :
    BoardingOrderStaffRequired false boardingOrLeaving = false := by
  cases boardingOrLeaving <;> decide
example : BoardingOrderStaffRequired true true = true := by decide
example : BoardingOrderStaffRequired true false = false := by decide
```

</details>

> 第四十四条　接到海上险情报告后，海上搜救成员单位根据海上险情信息和职责分工启动相应的应急预案，并采取应急处置措施。

[第 44 条 · 仅表示接报后启动相应预案的触发条件和职责对应关系，不展开应急处置。 · 查看 Lean 形式化](烟台市海上交通安全条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示接报后启动相应预案的触发条件和职责对应关系，不展开应急处置。。接到海上险情报告后，海上搜救成员单位按险情信息及职责分工启动相应预案。 -/
def ResponsePlanActivationRequired
    (reportReceived memberUnit planMatchesIncident planMatchesAssignment : Bool) : Bool :=
  reportReceived && memberUnit && planMatchesIncident && planMatchesAssignment
theorem planActivationRequiresReport (memberUnit incident assignment : Bool) :
    ResponsePlanActivationRequired false memberUnit incident assignment = false := by
  simp [ResponsePlanActivationRequired]
example : ResponsePlanActivationRequired true true true true = true := by decide
example : ResponsePlanActivationRequired true true true false = false := by decide
```

</details>

> 第五十四条　海上军事管辖区和军用船舶、海上设施的海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。

[第 54 条 · 仅表示本条例所列军事相关管理事项的适用排除，不表示其实际识别或管理方式。 · 查看 Lean 形式化](烟台市海上交通安全条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示本条例所列军事相关管理事项的适用排除，不表示其实际识别或管理方式。。条文所列海上军事管辖区、军用船舶或海上设施的海上交通安全管理，以及军用航标设立管理和军事目的活动管理，排除本条例适用。 -/
inductive MaritimeMatter where
  | militaryAreaTraffic
  | militaryVesselOrFacilityTraffic
  | militaryNavigationMark
  | militaryActivityManagement
  | other
def ExcludedMaritimeMatter : MaritimeMatter → Bool
  | .other => false
  | _ => true
theorem militaryActivityManagementExcluded :
    ExcludedMaritimeMatter .militaryActivityManagement = true := by decide
example : ExcludedMaritimeMatter .militaryNavigationMark = true := by decide
example : ExcludedMaritimeMatter .other = false := by decide
```

</details>

> 第五十五条　本条例自2026年1月1日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [烟台市海岸带保护条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339)

索引公布日 2019-12-16，施行日 2020-03-01。

> 第二十四条　市、沿海县(市、区)人民政府应当采取措施，控制外来物种入侵，防治有害生物，保护海岸带特有生物种质资源和重要经济生物物种。

[第 24 条 · 海岸带保护的政府职责 · 查看 Lean 形式化](烟台市海岸带保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海岸带保护的政府职责。市和沿海县（市、区）人民政府均应采取措施履行四项保护职责 -/
inductive Article24Government where
  | city
  | coastalCounty
  | other

structure Article24Measures where
  controlsInvasiveSpecies : Bool
  preventsAndControlsPests : Bool
  protectsEndemicGermplasm : Bool
  protectsImportantEconomicSpecies : Bool

def article24DutyMet (government : Article24Government)
    (measures : Article24Measures) : Bool :=
  match government with
  | .city | .coastalCounty =>
    measures.controlsInvasiveSpecies && measures.preventsAndControlsPests &&
      measures.protectsEndemicGermplasm && measures.protectsImportantEconomicSpecies
  | .other => true

theorem coastalCountyOmissionViolatesDuty (measures : Article24Measures)
    (omission : measures.protectsEndemicGermplasm = false) :
    article24DutyMet .coastalCounty measures = false := by
  simp [article24DutyMet, omission]

example : article24DutyMet .city ⟨true, true, true, true⟩ = true := by decide
example : article24DutyMet .coastalCounty ⟨true, true, true, false⟩ = false := by decide
```

</details>

### [烟台市海洋牧场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8)

索引公布日 2022-01-21，施行日 2022-05-01。

> 第七条　本市会同胶东经济圈其他设区的市加强海洋牧场以及相关产业基础研究、技术创新，引进、培养高层次科研团队和人才，合力打造高能级海洋牧场科创平台，联合推动海洋牧场科技成果转化，全面提升海洋牧场以及相关产业创新能力。

[第 7 条 · 胶东经济圈城市协作 · 查看 Lean 形式化](烟台市海洋牧场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 胶东经济圈城市协作。协作任务包括打造科创平台和联合推动科技成果转化。 -/
def ranchInnovationComplete (platformCollaboration jointResultTransfer : Bool) : Bool :=
  platformCollaboration && jointResultTransfer

theorem ranchInnovationRequiresJointResultTransfer (platformCollaboration jointResultTransfer : Bool)
    (h : ranchInnovationComplete platformCollaboration jointResultTransfer = true) : jointResultTransfer = true := by
  cases jointResultTransfer <;> simp [ranchInnovationComplete] at *

example : ranchInnovationComplete true true = true := by decide
example : ranchInnovationComplete true false = false := by decide
```

</details>

> 第十八条　在海洋牧场海域实施增殖放流活动，应当对放流苗种进行检验检疫，严格按照水生生物增殖放流相关规定执行，严防外来物种入侵，防范外来物种对海域生态造成危害。

[第 18 条 · 海洋牧场海域增殖放流的行政合规 · 查看 Lean 形式化](烟台市海洋牧场管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海洋牧场海域增殖放流的行政合规。在适用范围内，活动须依相关规定执行，并对放流苗种进行检验检疫。 -/
def releaseComplianceComplete (otherRequirementsMet inspectionAndQuarantineCompleted : Bool) : Bool :=
  otherRequirementsMet && inspectionAndQuarantineCompleted

theorem releaseComplianceRequiresInspectionAndQuarantineCompleted (otherRequirementsMet inspectionAndQuarantineCompleted : Bool)
    (h : releaseComplianceComplete otherRequirementsMet inspectionAndQuarantineCompleted = true) : inspectionAndQuarantineCompleted = true := by
  cases inspectionAndQuarantineCompleted <;> simp [releaseComplianceComplete] at *

example : releaseComplianceComplete true true = true := by decide
example : releaseComplianceComplete true false = false := by decide
```

</details>

### [烟台市海洋生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第四条　生态环境部门负责本行政区域内海洋生态环境监督管理工作，负责组织海洋生态环境调查、监测、监视、评价和科学研究，并负责本行政区域内防治陆源污染物以及海岸工程、海洋工程建设项目、海洋倾倒废弃物对海洋污染损害的生态环境保护工作。
> 自然资源和规划部门负责组织划定生态保护红线，负责本市行政区域内各类自然保护地、湿地的保护、修复和监督管理工作。
> 海洋发展和渔业部门对本行政区域内的海岸带保护工作实施指导、协调和监督，组织实施海域、海岛、海岸线的保护、修复与管理工作，负责渔港水域内非军事船舶和渔港水域外渔业船舶污染海洋环境的监督管理，负责保护海洋渔业水域生态环境工作和海水养殖造成海洋环境污染防治工作，并按照职责调查处理渔业污染事故。
> 发展改革、财政、城市管理、交通运输、水利、农业农村、应急、海事、海警等部门和单位应当依法按照各自职责，相互配合，共同做好海洋生态环境保护相关工作。

[第 4 条 · 前两款职责分工 · 查看 Lean 形式化](烟台市海洋生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前两款职责分工。生态环境部门负责海洋生态环境监督管理，自然资源和规划部门负责组织划定生态保护红线。 -/
def firstTwoDepartments (task : Nat) : Option Nat := if task == 0 then some 0 else if task == 1 then some 1 else none
theorem planningHandlesEcologicalRedLine : firstTwoDepartments 1 = some 1 := by decide
example : firstTwoDepartments 0 = some 0 := by decide
example : firstTwoDepartments 1 ≠ some 0 := by decide
```

</details>

> 第三十条　海水养殖应当按照养殖水域滩涂规划划定的养殖区域，科学确定养殖密度和养殖规模，合理投饵、投饲、投药，及时规范收集处理固体废物，防止造成海洋生态环境的损害。

[第 30 条 · 规划区域要求 · 查看 Lean 形式化](烟台市海洋生态环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划区域要求。海水养殖应当位于养殖水域滩涂规划划定的养殖区域。 -/
def meetsAquacultureAreaRequirement (zone designatedZone : Nat) : Bool := zone == designatedZone
theorem cultureOutsidePlannedZonesFails : meetsAquacultureAreaRequirement 1 2 = false := by decide
example : meetsAquacultureAreaRequirement 2 2 = true := by decide
example : meetsAquacultureAreaRequirement 3 2 = false := by decide
```

</details>

> 第四十二条　船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的，由海事管理机构依法采取强制清除、打捞或者拖航等应急处置措施，避免或者减少污染损害。属于渔港水域内非军事船舶和渔港水域外渔业船舶的，由海洋发展和渔业部门依法进行处理。
> 因处理海难事故产生的费用，依法应当由肇事船舶所有者或者经营者承担的，船舶所有者或者经营者应当及时缴清；未缴清或者未提供相应担保的，不得开航。

[第 42 条 · 第一款处理机关 · 查看 Lean 形式化](烟台市海洋生态环境保护条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款处理机关。渔港内非军事船舶和渔港外渔业船舶在符合重大污染损害条件时由海洋发展和渔业部门处理。 -/
def incidentAuthority (majorPollution inFishingPort nonMilitary fishingVessel : Bool) : Option Nat := if majorPollution then if (inFishingPort && nonMilitary) || (!inFishingPort && fishingVessel) then some 1 else some 0 else none
theorem fisheryAgencyHandlesFishingVesselOutsidePort : incidentAuthority true false true true = some 1 := by decide
example : incidentAuthority true true true false = some 1 := by decide
example : incidentAuthority false true true false = none := by decide
```

</details>

### [烟台市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662)

索引公布日 2021-12-08，施行日 2021-12-08。

> 第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产的安全，减少环境污染，维护社会秩序，根据《烟花爆竹安全管理条例》和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法目的为加强管理、保障公共安全及人身财产安全、减少环境污染和维护社会秩序。 -/
inductive FireworksObjective where
  | strengthenManagement
  | protectPublicSafety
  | protectPersonsAndProperty
  | reduceEnvironmentalPollution
  | maintainSocialOrder
  | raiseRevenue

def recognizedObjective : FireworksObjective → Bool
  | .raiseRevenue => false
  | _ => true

theorem pollutionIsAnObjective : recognizedObjective .reduceEnvironmentalPollution = true := rfl
example : recognizedObjective .maintainSocialOrder = true := by decide
example : recognizedObjective .raiseRevenue = false := by decide
```

</details>

> 第三条　本市燃放烟花爆竹管理分为禁止燃放区和一般管理区。

[第 3 条 · 分区 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区。管理区域分为禁止燃放区和一般管理区。 -/
def recognizedZone (zone : Nat) : Bool := zone == 0 || zone == 1
theorem prohibitionIsManagementZone : recognizedZone 0 = true := by decide
example : recognizedZone 1 = true := by decide
example : recognizedZone 2 = false := by decide
```

</details>

> 第四条　禁止燃放区范围内，禁止销售、储存、燃放烟花爆竹。
> 禁止燃放区为：
> （一）芝罘区、福山区、莱山区、牟平区、蓬莱区、烟台经济技术开发区、烟台高新技术产业开发区、长岛海洋生态文明综合试验区、昆嵛山国家级自然保护区；
> （二）海阳市、莱阳市、栖霞市、龙口市、招远市、莱州市的建成区。建成区的具体范围由各市人民政府划定，并向社会公布。

[第 4 条 · 第二款第二项 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款第二项。六市建成区的具体范围由各市人民政府划定并公布。 -/
def builtUpAreaProcedure (delineatedByCity published : Bool) : Bool := delineatedByCity && published
theorem publicationRequiredForDelineation (delineatedByCity : Bool) : builtUpAreaProcedure delineatedByCity false = false := by cases delineatedByCity <;> rfl
example : builtUpAreaProcedure true true = true := by decide
example : builtUpAreaProcedure true false = false := by decide
```

</details>

> 第五条　禁止燃放区以外的区域为一般管理区。
> 一般管理区内，禁止在下列区域或者场所燃放烟花爆竹：
> （一）文物保护单位、党政机关、医疗机构、民政服务机构、幼儿园、中小学校;
> （二）高架路、过街天桥、立交桥、隧道、地下管道、窨井、建筑施工工地;
> （三）民用建筑的公共走廊、楼梯、屋顶、阳台、窗口；
> （四）车站、码头、飞机场、宾馆、酒店、商场、集贸市场、公共文化设施、宗教活动场所;
> （五）输变电、燃气、燃油等能源设施安全保护区内;
> （六）大型仓库、停车场；
> （七）景区、林地、绿地；
> （八）法律、法规规定的其他区域或者场所。
> 有关单位可以在前款规定的禁止燃放烟花爆竹区域或者场所，设置警示标志，并做好防护工作。

[第 5 条 · 第一款 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。一般管理区为禁止燃放区外的区域。 -/
def generalManagementArea (inProhibitedZone : Bool) : Bool := !inProhibitedZone
theorem prohibitedZoneExcludedFromGeneral : generalManagementArea true = false := by decide
example : generalManagementArea false = true := by decide
example : generalManagementArea true = false := by decide
```

</details>

> 第八条　市、区（市）人民政府应当加强依法燃放烟花爆竹的宣传教育。
> 广播、电视、报刊、网络等新闻媒体，应当做好依法燃放烟花爆竹的公益宣传。

[第 8 条 · 宣传义务 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传义务。市政府及区市政府负责宣传教育，新闻媒体负责公益宣传。 -/
def publicityDuty (actor : Nat) : Bool := actor == 0 || actor == 1 || actor == 2
theorem mediaHasPublicityDuty : publicityDuty 2 = true := by decide
example : publicityDuty 1 = true := by decide
example : publicityDuty 3 = false := by decide
```

</details>

> 第九条　重污染天气禁止燃放烟花爆竹。

[第 9 条 · 重污染天气 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气。重污染天气适用本条禁止规定。 -/
def heavyPollutionRestriction (weatherClass : Nat) : Bool := weatherClass == 2
theorem heavyPollutionRuleNotTriggered : heavyPollutionRestriction 1 = false := by decide
example : heavyPollutionRestriction 2 = true := by decide
example : heavyPollutionRestriction 0 = false := by decide
```

</details>

> 第十条　重大节庆活动需举办焰火晚会的，主办单位应当向区（市）公安机关提出申请，经区（市）公安机关审核批准后，在指定的时间、地点燃放。

[第 10 条 · 申请和审批 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请和审批。主办单位向区市公安机关申请，由该机关审核批准。 -/
def festivalApprovalProcedure (filedWithLocalPolice approvedByLocalPolice : Bool) : Bool := filedWithLocalPolice && approvedByLocalPolice
theorem localApplicationRequired (approved : Bool) : festivalApprovalProcedure false approved = false := rfl
example : festivalApprovalProcedure true true = true := by decide
example : festivalApprovalProcedure false true = false := by decide
```

</details>

> 第十一条　燃放烟花爆竹不得有下列行为：
> （一）向人群、车辆、建筑物抛掷;
> （二）在建筑物内、屋顶、阳台向外抛掷;
> （三）妨碍行人、车辆安全通行;
> （四）其他危害公共安全和他人人身、财产安全的行为。
> 限制民事行为能力人和无民事行为能力人燃放烟花爆竹，应当在监护人监护下进行。

[第 11 条 · 第二款监护义务 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款监护义务。限制民事行为能力人和无民事行为能力人在监护人监护下进行。 -/
def guardianRequired (capacity : Nat) : Bool := capacity == 0 || capacity == 1
theorem limitedCapacityRequiresGuardian : guardianRequired 1 = true := by decide
example : guardianRequired 0 = true := by decide
example : guardianRequired 2 = false := by decide
```

</details>

> 第十二条　从事烟花爆竹批发经营，应当按照国家有关规定，取得《烟花爆竹经营（批发）许可证》。
> 从事烟花爆竹零售经营，应当按照国家有关规定，取得《烟花爆竹经营（零售）许可证》。

[第 12 条 · 经营许可证 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营许可证。批发经营和零售经营分别取得对应许可证。 -/
def matchingLicense (business license : Nat) : Bool := business ≤ 1 && business == license
theorem wholesaleLicenseDoesNotCoverRetail : matchingLicense 1 0 = false := by decide
example : matchingLicense 1 1 = true := by decide
example : matchingLicense 0 1 = false := by decide
```

</details>

> 第十三条　一般管理区内，村民委员会、居民委员会、业主委员会和物业服务企业，可以在属地管理或者责任范围内划定安全燃放烟花爆竹的地点，并制定公约，组织监督实施。

[第 13 条 · 公约制定主体 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公约制定主体。村民委员会、居民委员会、业主委员会和物业服务企业在一般管理区及各自范围内可制定公约。 -/
def conventionAuthorized (actor : Nat) (generalArea withinJurisdiction : Bool) : Bool := actor ≤ 3 && generalArea && withinJurisdiction
theorem conventionRequiresJurisdiction (actor : Nat) (generalArea : Bool) : conventionAuthorized actor generalArea false = false := by simp [conventionAuthorized]
example : conventionAuthorized 3 true true = true := by decide
example : conventionAuthorized 3 true false = false := by decide
```

</details>

> 第十五条　对违反本条例第四条第一款、第五条第二款、第十一条第一款规定，违法燃放烟花爆竹的，由公安机关责令停止燃放，处五百元的罚款；构成违反治安管理行为的，依法给予治安管理处罚。

[第 15 条 · 责令停止和罚款 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止和罚款。第四条第一款、第五条第二款、第十一条第一款所指违法燃放，由公安机关责令停止并罚款五百元。 -/
def specifiedDischargeFine (article paragraph : Nat) : Option Nat := if (article == 4 && paragraph == 1) || (article == 5 && paragraph == 2) || (article == 11 && paragraph == 1) then some 500 else none
theorem listedViolationFine : specifiedDischargeFine 5 2 = some 500 := by decide
example : specifiedDischargeFine 11 1 = some 500 := by decide
example : specifiedDischargeFine 11 2 = none := by decide
```

</details>

> 第十八条　教育、公安、民政、生态环境、城管、应急、市场监管等部门的工作人员，在燃放烟花爆竹管理工作中滥用职权、玩忽职守、徇私舞弊的，依法追究相关责任。

[第 18 条 · 履职责任 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职责任。相关部门工作人员在管理工作中滥用职权、玩忽职守或徇私舞弊，依法追责。 -/
def accountabilityTriggered (duringManagement : Bool) (conduct : Nat) : Bool := duringManagement && conduct ≤ 2
theorem neglectTriggersAccountability : accountabilityTriggered true 1 = true := by decide
example : accountabilityTriggered true 2 = true := by decide
example : accountabilityTriggered false 1 = false := by decide
```

</details>

> 第十九条　本条例自公布之日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](烟台市燃放烟花爆竹管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文题注载明原条例于2017年1月18日公告公布施行，第十九条规定自公布之日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def atOrAfterPublication (date : Nat) : Bool := 20170118 ≤ date
theorem startsOnPublicationDate : atOrAfterPublication 20170118 = true := by decide
example : atOrAfterPublication 20170119 = true := by decide
example : atOrAfterPublication 20170117 = false := by decide
```

</details>

### [烟台市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869)

索引公布日 2025-08-01，施行日 2025-09-01。

> 第二十一条　支持利用财政性资金设立的科学技术研究开发机构、高等学校等对本单位的职务科技成果实行单列管理，符合规定条件的可以不纳入国有资产保值增值考核范围。

[第 21 条 · 职务科技成果可不纳入国有资产保值增值考核的条件 · 查看 Lean 形式化](烟台市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职务科技成果可不纳入国有资产保值增值考核的条件。财政性资金设立的适用单位的本单位职务科技成果须符合规定条件，才可适用不纳入考核的规定。 -/
def assessmentExclusionComplete (eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet : Bool) : Bool :=
  eligiblePubliclyFundedEntity && ownOfficialResearchResult && prescribedConditionsMet

theorem assessmentExclusionRequiresPrescribedConditionsMet (eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet : Bool)
    (h : assessmentExclusionComplete eligiblePubliclyFundedEntity ownOfficialResearchResult prescribedConditionsMet = true) : prescribedConditionsMet = true := by
  cases prescribedConditionsMet <;> simp [assessmentExclusionComplete] at *

example : assessmentExclusionComplete true true true = true := by decide
example : assessmentExclusionComplete true true false = false := by decide
```

</details>

> 第三十二条　市、区（市）人民政府应当统筹加强实验室体系建设，支持和推动全国重点实验室、省实验室、省重点实验室建设，高水平建设市重点实验室。
> 市人民政府及其有关部门应当积极争取、支持国家实验室（基地）在本市布局建设。
> 全国重点实验室、省实验室、省重点实验室、市重点实验室应当强化任务导向，创新管理与运营机制，开展高水平基础研究和关键核心技术攻关，产出重大科技创新成果。

[第 32 条 · 市、区（市）人民政府实验室建设职责 · 查看 Lean 形式化](烟台市科技创新促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区（市）人民政府实验室建设职责。政府应统筹加强实验室体系建设，并高水平建设市重点实验室。 -/
def labPlanningComplete (systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard : Bool) : Bool :=
  systemPlanningStrengthened && municipalKeyLabsBuiltToHighStandard

theorem labPlanningRequiresMunicipalKeyLabsBuiltToHighStandard (systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard : Bool)
    (h : labPlanningComplete systemPlanningStrengthened municipalKeyLabsBuiltToHighStandard = true) : municipalKeyLabsBuiltToHighStandard = true := by
  cases municipalKeyLabsBuiltToHighStandard <;> simp [labPlanningComplete] at *

example : labPlanningComplete true true = true := by decide
example : labPlanningComplete true false = false := by decide
```

</details>

> 第六十九条　对探索性强、研究风险高的科技项目，原始科研记录等证明科技人员已经履行勤勉尽责义务仍不能完成的，予以免责，不影响其继续申请利用财政性资金设立的科技项目。
> 利用财政性资金设立的科学技术研究开发机构、高等学校和企业，在推进科技管理改革、开展科学技术研究开发、实施科技成果转化活动过程中，相关负责人锐意创新探索，出现决策失误、偏差，但尽到合理注意义务和监督管理职责，未牟取非法利益的，免除其决策责任。

[第 69 条 · 探索性强且研究风险高的科技项目未完成时的免责 · 查看 Lean 形式化](烟台市科技创新促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 探索性强且研究风险高的科技项目未完成时的免责。项目未完成时，原始科研记录等须证明科技人员已经勤勉尽责，方适用本款免责。 -/
def researchExemptionComplete (highlyExploratory highResearchRisk incomplete documentedDueDiligence : Bool) : Bool :=
  highlyExploratory && highResearchRisk && incomplete && documentedDueDiligence

theorem researchExemptionRequiresDocumentedDueDiligence (highlyExploratory highResearchRisk incomplete documentedDueDiligence : Bool)
    (h : researchExemptionComplete highlyExploratory highResearchRisk incomplete documentedDueDiligence = true) : documentedDueDiligence = true := by
  cases documentedDueDiligence <;> simp [researchExemptionComplete] at *

example : researchExemptionComplete true true true true = true := by decide
example : researchExemptionComplete true true true false = false := by decide
```

</details>

### [烟台市芝罘岛生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e)

索引公布日 2026-07-24，施行日 2026-08-15。

> 第十二条　严格控制芝罘岛建设用地规模、建设项目类型、建筑高度和建筑体量，合理布局城市空间和天际线，保持山、城、海、岛之间的景观通达性。
> 对海岸线周边生态空间实施严格的用途管制措施，实施海岸建筑退缩线制度。

[第 12 条 · 芝罘岛海岸线周边生态空间管控 · 查看 Lean 形式化](烟台市芝罘岛生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 芝罘岛海岸线周边生态空间管控。严格实施用途管制，并实施海岸建筑退缩线制度。 -/
def coastalControlsComplete (strictUseControls setbackSystemImplemented : Bool) : Bool :=
  strictUseControls && setbackSystemImplemented

theorem coastalControlsRequiresSetbackSystemImplemented (strictUseControls setbackSystemImplemented : Bool)
    (h : coastalControlsComplete strictUseControls setbackSystemImplemented = true) : setbackSystemImplemented = true := by
  cases setbackSystemImplemented <;> simp [coastalControlsComplete] at *

example : coastalControlsComplete true true = true := by decide
example : coastalControlsComplete true false = false := by decide
```

</details>

> 第十五条　严格保护野生动植物，防止外来物种入侵，保持芝罘岛动植物的原生性和多样性。

[第 15 条 · 芝罘岛野生动植物行政保护 · 查看 Lean 形式化](烟台市芝罘岛生态环境保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 芝罘岛野生动植物行政保护。保护工作应严格保护野生动植物并防止外来物种入侵。 -/
def islandProtectionComplete (wildlifeStrictlyProtected invasionPreventionInPlace : Bool) : Bool :=
  wildlifeStrictlyProtected && invasionPreventionInPlace

theorem islandProtectionRequiresInvasionPreventionInPlace (wildlifeStrictlyProtected invasionPreventionInPlace : Bool)
    (h : islandProtectionComplete wildlifeStrictlyProtected invasionPreventionInPlace = true) : invasionPreventionInPlace = true := by
  cases invasionPreventionInPlace <;> simp [islandProtectionComplete] at *

example : islandProtectionComplete true true = true := by decide
example : islandProtectionComplete true false = false := by decide
```

</details>

> 第二十条　严格落实管控要求，对林木植被、山体、自然岸线等进行重点监管，组织开展对破损裸露山体、受损海岸线的生态治理，恢复地形地貌。

[第 20 条 · 重点监管与生态治理 · 查看 Lean 形式化](烟台市芝罘岛生态环境保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点监管与生态治理。对相关自然要素开展重点监管，并组织破损裸露山体、受损海岸线的生态治理。 -/
def landscapeRestorationComplete (priorityOversight mountainRestorationOrganized coastalRestorationOrganized : Bool) : Bool :=
  priorityOversight && mountainRestorationOrganized && coastalRestorationOrganized

theorem landscapeRestorationRequiresCoastalRestorationOrganized (priorityOversight mountainRestorationOrganized coastalRestorationOrganized : Bool)
    (h : landscapeRestorationComplete priorityOversight mountainRestorationOrganized coastalRestorationOrganized = true) : coastalRestorationOrganized = true := by
  cases coastalRestorationOrganized <;> simp [landscapeRestorationComplete] at *

example : landscapeRestorationComplete true true true = true := by decide
example : landscapeRestorationComplete true true false = false := by decide
```

</details>

### [烟台葡萄酒产区保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b)

索引公布日 2020-11-27，施行日 2021-01-01。

> 第十条　市、区（市）人民政府及其有关部门应当加强气象灾害和病虫害监测工作，依法及时发布预报、预警。
> 鼓励和支持产区内酿酒葡萄种植者建设气象观测等设施，完善酿酒葡萄种植基地信息化系统，做好极端天气应对、病虫害监测预警等工作。

[第 10 条 · 市、区（市）政府及有关部门的气象灾害职责 · 查看 Lean 形式化](烟台葡萄酒产区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区（市）政府及有关部门的气象灾害职责。政府及有关部门应加强气象灾害监测并依法及时发布预报和预警。 -/
def weatherDutyComplete (monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning : Bool) : Bool :=
  monitoringStrengthened && lawfulTimelyForecast && lawfulTimelyWarning

theorem weatherDutyRequiresLawfulTimelyWarning (monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning : Bool)
    (h : weatherDutyComplete monitoringStrengthened lawfulTimelyForecast lawfulTimelyWarning = true) : lawfulTimelyWarning = true := by
  cases lawfulTimelyWarning <;> simp [weatherDutyComplete] at *

example : weatherDutyComplete true true true = true := by decide
example : weatherDutyComplete true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [烟台市停车管理条例](原文/烟台市停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L56) · [第 11 条 · 义务](行为规范001.lean#L60) · [第 12 条 · 义务](行为规范001.lean#L64) · [第 13 条 · 任一情形](条文补录001.lean#L27) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 19 条 · 制定文件](条文补录1601.lean#L38) · [第 20 条 · 条件许可行为](条文补录901.lean#L12) · [第 21 条 · 全部条件](条文补录001.lean#L48) · [第 22 条 · 义务](行为规范001.lean#L68) · [第 23 条 · 义务](行为规范001.lean#L72) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 并列五项任务](条文补录1101.lean#L52) · [第 26 条 · 会同职责核对](条文补录2801.lean#L65) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 28 条 · 工作日数余量](条文补录001.lean#L69) · [第 29 条 · 分项义务](条文补录301.lean#L14) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 32 条 · 并列原则核对](条文补录1401.lean#L26) · [第 33 条 · 鼓励事项](条文补录1501.lean#L40) · [第 34 条 · 义务](行为规范001.lean#L76) · [第 35 条 · 分项义务](条文补录301.lean#L36) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [38](烟台市停车管理条例.lean#L16) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 40 条 · 禁止](行为规范001.lean#L80) · [第 41 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L84) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 46 条 · 限期指令核对](条文补录2601.lean#L12) · [第 47 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 49 条 · 何时开始施行](条文补录001.lean#L89) |
| [烟台市全民阅读促进条例](原文/烟台市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L59) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 8 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 标准规范核对](条文补录1401.lean#L39) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 16 条 · 明确事项核对](条文补录3001.lean#L12) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 21 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [第 22 条 · 周期办理](条文补录1201.lean#L26) · [第 23 条 · 周期办理](条文补录1201.lean#L39) · [第 24 条 · 并列时效核对](条文补录2301.lean#L40) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 26 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 29 条 · 指导职责核对](条文补录2801.lean#L104) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 33 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 37 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 41 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 42 条 · 规定要求核对](条文补录1401.lean#L52) · [第 43 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 45 条 · 明示途径核对](条文补录2701.lean#L25) · [第 46 条 · 两项禁止](条文补录601.lean#L14) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L25) · [49](烟台市全民阅读促进条例.lean#L11) · [第 50 条 · 何时开始施行](条文补录001.lean#L102) |
| [烟台市养犬管理条例](原文/烟台市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L91) · [7](烟台市养犬管理条例.lean#L11) · [第 8 条 · 日数余量](条文补录001.lean#L115) · [第 9 条 · 日数余量](条文补录001.lean#L133) · [10](烟台市养犬管理条例.lean#L22) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 12 条 · 日数余量](条文补录001.lean#L155) · [第 13 条 · 日数余量](条文补录001.lean#L169) · [14](烟台市养犬管理条例.lean#L33) · [15](烟台市养犬管理条例.lean#L43) · [第 16 条 · 分项义务](条文补录301.lean#L75) · [17](烟台市养犬管理条例.lean#L53) · [第 18 条 · 分项义务](条文补录301.lean#L97) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 20 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L12) · [第 21 条 · 立即办理](条文补录1201.lean#L52) · [第 22 条 · 分项义务](条文补录301.lean#L117) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 义务限定核对·处置对象](条文补录10001.lean#L12) · [第 25 条 · 期限余量](数值规则.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L182) · [第 27 条 · 罚款区间](条文补录001.lean#L202) · [第 28 条 · 罚款区间](条文补录001.lean#L215) · [29](烟台市养犬管理条例.lean#L70) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 31 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L228) |
| [烟台市养老服务条例](原文/烟台市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L137) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 并列四项任务](条文补录1101.lean#L78) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 村居委员会职责](条文补录701.lean#L27) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L98) · [第 10 条 · 分句条件义务](条文补录601.lean#L27) · [第 11 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L102) · [第 15 条 · 标准规范核对](条文补录1401.lean#L65) · [第 16 条 · 并列两项任务](条文补录1101.lean#L91) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 义务](行为规范001.lean#L106) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 25 条 · 义务](行为规范001.lean#L110) · [第 26 条 · 依规办理核对](条文补录3801.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L114) · [第 28 条 · 义务](行为规范001.lean#L118) · [第 29 条 · 义务](行为规范001.lean#L122) · [第 30 条 · 周期办理](条文补录1201.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 33 条 · 并列两项任务](条文补录1101.lean#L104) · [第 34 条 · 义务](行为规范001.lean#L126) · [第 35 条 · 义务](行为规范001.lean#L130) · [第 36 条 · 义务](行为规范001.lean#L134) · [第 37 条 · 义务](行为规范001.lean#L138) · [第 38 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [39](烟台市养老服务条例.lean#L11) · [第 40 条 · 加强工作](条文补录1701.lean#L38) · [第 41 条 · 并列义务](条文补录401.lean#L41) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 43 条 · 义务](行为规范001.lean#L142) · [第 44 条 · 开展活动](条文补录1701.lean#L51) · [第 45 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 47 条 · 义务](行为规范001.lean#L146) · [第 48 条 · 并列义务](条文补录401.lean#L54) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 51 条 · 并列三项任务](条文补录1101.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L150) · [第 53 条 · 义务](行为规范001.lean#L154) · [第 54 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 55 条 · 义务](行为规范001.lean#L158) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 57 条 · 期限余量](数值规则.lean#L25) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 59 条 · 罚款上限](条文补录101.lean#L13) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 62 条 · 何时开始施行](条文补录001.lean#L241) |
| [烟台市养马岛生态环境保护条例](原文/烟台市养马岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 11 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 12 条 · 鼓励事项](条文补录1501.lean#L152) · [13](烟台市养马岛生态环境保护条例.lean#L11) · [14](烟台市养马岛生态环境保护条例.lean#L65) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 鼓励和支持措施的记录](条文补录21101.lean#L50) · [第 17 条 · 办理程度核对](条文补录2501.lean#L39) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [19](烟台市养马岛生态环境保护条例.lean#L27) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 21 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 23 条 · 编制文件](条文补录1601.lean#L103) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 何时开始施行](条文补录14202.lean#L14) |
| [烟台市制定地方性法规条例](原文/烟台市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录14205.lean#L11) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 明确事项核对](条文补录3001.lean#L38) · [第 14 条 · 决定审批主体](条文补录2201.lean#L25) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 18 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 指定主体实际经办的核对](条文补录14804.lean#L10) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录14802.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 提请决定与决定记录](条文补录14805.lean#L13) · [第 25 条 · 过半数](条文补录101.lean#L24) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 30 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 31 条 · 适用语境与履行义务](条文补录14807.lean#L11) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 33 条 · 适用语境与履行义务](条文补录14807.lean#L28) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 报告报送要求](条文补录2401.lean#L11) · [第 37 条 · 数量下限](条文补录101.lean#L37) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 39 条 · 事前授权分支核对](条文补录3701.lean#L68) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 过半数](条文补录101.lean#L48) · [第 42 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 43 条 · 可选办理方式](条文补录3101.lean#L82) · [44](烟台市制定地方性法规条例.lean#L11) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [46](烟台市制定地方性法规条例.lean#L24) · [第 47 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 48 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 49 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 50 条 · 适用语境与行使权利](条文补录14206.lean#L11) · [第 51 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [55](烟台市制定地方性法规条例.lean#L49) · [第 56 条 · 决定审批主体](条文补录2201.lean#L38) · [第 57 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 58 条 · 指定事件之后的办理记录](条文补录14203.lean#L10) · [第 59 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 60 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 61 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 63 条 · 指定主体作出决定的核对](条文补录14804.lean#L27) · [第 64 条 · 指定主体实际经办的核对](条文补录14804.lean#L44) · [第 65 条 · 过半数](条文补录101.lean#L63) · [第 66 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 67 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 68 条 · 何时开始施行](条文补录14202.lean#L28) |
| [烟台市安全生产监督管理条例](原文/烟台市安全生产监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 适用语境与履行义务](条文补录14206.lean#L28) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录14204.lean#L10) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [第 8 条 · 指定主体实际经办的核对](条文补录14204.lean#L27) · [第 9 条 · 并列行为核对](条文补录2301.lean#L68) · [第 10 条 · 分句条件禁止](条文补录601.lean#L92) · [第 11 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L129) · [14](烟台市安全生产监督管理条例.lean#L11) · [第 15 条 · 数量下限](条文补录101.lean#L102) · [第 16 条 · 义务](行为规范001.lean#L188) · [第 17 条 · 并列两项任务](条文补录1101.lean#L169) · [第 18 条 · 义务](行为规范001.lean#L192) · [19](烟台市安全生产监督管理条例.lean#L26) · [第 20 条 · 禁止](行为规范001.lean#L196) · [第 21 条 · 义务](行为规范001.lean#L200) · [第 22 条 · 组织职责核对](条文补录2801.lean#L130) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L204) · [第 26 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 27 条 · 义务](行为规范001.lean#L208) · [第 28 条 · 制定文件](条文补录1601.lean#L142) · [第 29 条 · 分项义务](条文补录301.lean#L170) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 35 条 · 罚款区间](条文补录001.lean#L305) · [第 36 条 · 罚款区间](条文补录001.lean#L318) · [第 37 条 · 罚款区间](数值规则.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L331) · [第 39 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L45) · [第 42 条 · 何时开始施行](条文补录001.lean#L345) |
| [烟台市客运出租汽车管理若干规定](原文/烟台市客运出租汽车管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019153d5e661040e) | 13 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 3 条 · 义务](行为规范001.lean#L215) · [第 4 条 · 分项义务](条文补录301.lean#L191) · [5](烟台市客运出租汽车管理若干规定.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L219) · [第 7 条 · 义务](行为规范001.lean#L223) · [第 8 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 9 条 · 禁止行为](条文补录001.lean#L358) · [第 10 条 · 禁止](行为规范001.lean#L227) · [11](烟台市客运出租汽车管理若干规定.lean#L22) · [第 12 条 · 任一情形](条文补录001.lean#L377) · [第 13 条 · 何时开始施行](条文补录14202.lean#L59) |
| [烟台市房屋使用安全管理条例](原文/烟台市房屋使用安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L234) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 9 条 · 清单义务适用](条文补录2001.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L238) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L106) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [15](烟台市房屋使用安全管理条例.lean#L11) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 17 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L242) · [第 19 条 · 列举情形之一](条文补录301.lean#L255) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 22 条 · 规定要求核对](条文补录1401.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L246) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 25 条 · 明示记载内容核对](条文补录3001.lean#L77) · [第 26 条 · 组织活动](条文补录1701.lean#L64) · [第 27 条 · 义务](行为规范001.lean#L250) · [第 28 条 · 条件义务](条文补录401.lean#L119) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L110) · [30](烟台市房屋使用安全管理条例.lean#L24) · [第 31 条 · 期限余量](数值规则.lean#L79) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 33 条 · 条件许可行为](条文补录901.lean#L51) · [第 34 条 · 条件许可行为](条文补录901.lean#L64) · [第 35 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 36 条 · 立即办理](条文补录1201.lean#L130) · [第 37 条 · 立即办理](条文补录1201.lean#L143) · [第 38 条 · 并列两项任务](条文补录1101.lean#L195) · [第 39 条 · 义务](行为规范001.lean#L254) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 41 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 43 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 44 条 · 罚款区间](条文补录001.lean#L406) · [第 45 条 · 罚款区间](条文补录001.lean#L419) · [第 46 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L47) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 48 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L45) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 50 条 · 何时开始施行](条文补录001.lean#L432) |
| [烟台市数字经济促进条例](原文/烟台市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L261) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 7 条 · 层级履行核对](条文补录4701.lean#L58) · [第 8 条 · 义务](行为规范001.lean#L265) · [第 9 条 · 并列两项任务](条文补录1101.lean#L208) · [第 10 条 · 并列三项任务](条文补录1101.lean#L221) · [第 11 条 · 并列四项任务](条文补录1101.lean#L234) · [第 12 条 · 并列两项任务](条文补录1101.lean#L247) · [第 13 条 · 义务](行为规范001.lean#L269) · [第 14 条 · 义务](行为规范001.lean#L273) · [第 15 条 · 鼓励支持职责核对](条文补录2801.lean#L143) · [第 16 条 · 义务](行为规范001.lean#L277) · [第 17 条 · 义务](行为规范001.lean#L281) · [第 18 条 · 义务](行为规范001.lean#L285) · [第 19 条 · 并列六项任务](条文补录1101.lean#L260) · [第 20 条 · 义务](行为规范001.lean#L289) · [第 21 条 · 义务](行为规范001.lean#L293) · [第 22 条 · 并列四项任务](条文补录1101.lean#L273) · [第 23 条 · 并列五项任务](条文补录1101.lean#L286) · [第 24 条 · 支持职责核对](条文补录2801.lean#L156) · [第 25 条 · 层级履行核对](条文补录4701.lean#L73) · [第 26 条 · 义务](行为规范001.lean#L297) · [第 27 条 · 并列两项任务](条文补录1101.lean#L299) · [第 28 条 · 制定文件](条文补录1601.lean#L181) · [第 29 条 · 鼓励职责核对](条文补录2801.lean#L169) · [第 30 条 · 推动职责核对](条文补录2801.lean#L182) · [第 31 条 · 并列三项任务](条文补录1101.lean#L312) · [第 32 条 · 层级履行核对](条文补录4701.lean#L88) · [第 33 条 · 并列三项任务](条文补录1101.lean#L325) · [第 34 条 · 义务](行为规范001.lean#L301) · [第 35 条 · 并列四项任务](条文补录1101.lean#L338) · [第 36 条 · 并列两项任务](条文补录1101.lean#L351) · [第 37 条 · 推动职责核对](条文补录2801.lean#L195) · [第 38 条 · 办理程度核对](条文补录2501.lean#L130) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 40 条 · 支持职责核对](条文补录2801.lean#L208) · [第 41 条 · 鼓励职责核对](条文补录2801.lean#L221) · [第 42 条 · 鼓励职责核对](条文补录2801.lean#L234) · [第 43 条 · 支持职责核对](条文补录2801.lean#L247) · [第 44 条 · 并列四项任务](条文补录1101.lean#L364) · [第 45 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 46 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 47 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L44) · [第 48 条 · 并列三项任务](条文补录1101.lean#L377) · [第 49 条 · 行动与明示依据核对](条文补录2501.lean#L156) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 51 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 52 条 · 并列三项任务](条文补录1101.lean#L390) · [第 53 条 · 并列四项任务](条文补录1101.lean#L403) · [第 54 条 · 并列三项任务](条文补录1101.lean#L416) · [55](烟台市数字经济促进条例.lean#L11) · [第 56 条 · 支持职责核对](条文补录2801.lean#L260) · [第 57 条 · 支持职责核对](条文补录2801.lean#L273) · [第 58 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 59 条 · 义务](行为规范001.lean#L305) · [第 60 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 62 条 · 何时开始施行](条文补录001.lean#L445) |
| [烟台市文明行为促进条例](原文/烟台市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 统筹推进职责核对](条文补录2801.lean#L286) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L169) · [第 10 条 · 权利和选项分句分别核对](条文补录10301.lean#L60) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L19) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L157) · [第 16 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 直接禁止行为](条文补录14806.lean#L13) · [19](烟台市文明行为促进条例.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [22](烟台市文明行为促进条例.lean#L54) · [第 23 条 · 前件和对应事项之同时办理](条文补录19501.lean#L26) · [第 24 条 · 开展活动](条文补录1701.lean#L90) · [第 25 条 · 并列两项任务](条文补录1101.lean#L429) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L299) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 32 条 · 鼓励事项](条文补录1501.lean#L180) · [第 33 条 · 鼓励事项](条文补录1501.lean#L194) · [第 34 条 · 鼓励事项](条文补录1501.lean#L208) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 37 条 · 加强工作](条文补录1701.lean#L103) · [第 38 条 · 鼓励事项](条文补录1501.lean#L222) · [39](烟台市文明行为促进条例.lean#L71) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [41](烟台市文明行为促进条例.lean#L96) · [42](烟台市文明行为促进条例.lean#L29) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 44 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L62) · [第 45 条 · 何时开始施行](条文补录14202.lean#L76) |
| [烟台市海上交通安全条例](原文/烟台市海上交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L323) · [第 7 条 · 并列两项任务](条文补录1101.lean#L468) · [第 8 条 · 义务](行为规范001.lean#L327) · [第 9 条 · 并列行为核对](条文补录2301.lean#L110) · [第 10 条 · 及时办理](条文补录1201.lean#L182) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 禁止](行为规范001.lean#L335) · [第 17 条 · 禁止行为](条文补录001.lean#L471) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 19 条 · 明示途径核对](条文补录2701.lean#L77) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 21 条 · 并列行为核对](条文补录2301.lean#L124) · [第 22 条 · 阶段义务](条文补录501.lean#L119) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 24 条 · 事前履责分支核对](条文补录3701.lean#L138) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 26 条 · 义务](行为规范001.lean#L339) · [第 27 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [29](烟台市海上交通安全条例.lean#L11) · [第 30 条 · 分项义务](条文补录301.lean#L310) · [第 31 条 · 分项义务](条文补录301.lean#L330) · [第 32 条 · 如实提供](条文补录1201.lean#L195) · [第 33 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 35 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 36 条 · 清单义务适用](条文补录2001.lean#L55) · [第 37 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 38 条 · 加强工作](条文补录1701.lean#L155) · [第 39 条 · 义务](行为规范001.lean#L343) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 42 条 · 义务](行为规范001.lean#L347) · [第 43 条 · 并列两项任务](条文补录1101.lean#L481) · [44](烟台市海上交通安全条例.lean#L24) · [第 45 条 · 任一情形](条文补录001.lean#L488) · [第 46 条 · 普遍禁止](条文补录701.lean#L157) · [第 47 条 · 鼓励事项](条文补录1501.lean#L278) · [第 48 条 · 责任转致核对](条文补录3301.lean#L54) · [第 49 条 · 罚款区间](条文补录001.lean#L506) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [54](烟台市海上交通安全条例.lean#L38) · [55](施行日期.lean#L1) |
| [烟台市海岸带保护条例](原文/烟台市海岸带保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L349) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 加强工作](条文补录1701.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L325) · [第 7 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L354) · [第 11 条 · 办理程度核对](条文补录2501.lean#L195) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 14 条 · 并列行为核对](条文补录2301.lean#L138) · [第 15 条 · 义务](行为规范001.lean#L358) · [第 16 条 · 适用语境与履行义务](条文补录15001.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L362) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 禁止](行为规范001.lean#L366) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [24](烟台市海岸带保护条例.lean#L11) · [第 25 条 · 并列四项任务](条文补录1101.lean#L494) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 27 条 · 罚款区间](数值规则.lean#L93) · [第 28 条 · 罚款区间](条文补录001.lean#L519) · [第 29 条 · 倍数罚款](条文补录101.lean#L114) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 31 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L79) · [第 32 条 · 责任转致核对](条文补录3301.lean#L68) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 34 条 · 何时开始施行](条文补录001.lean#L534) |
| [烟台市海洋牧场管理条例](原文/烟台市海洋牧场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L367) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [7](烟台市海洋牧场管理条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L373) · [第 9 条 · 条件义务](条文补录401.lean#L158) · [第 10 条 · 鼓励事项](条文补录1501.lean#L292) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 13 条 · 分项义务](条文补录301.lean#L385) · [第 14 条 · 分项义务](条文补录301.lean#L406) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 16 条 · 义务](行为规范001.lean#L377) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [18](烟台市海洋牧场管理条例.lean#L26) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 21 条 · 义务](行为规范001.lean#L381) · [第 22 条 · 责任转致核对](条文补录3301.lean#L82) · [第 23 条 · 罚款区间](条文补录001.lean#L547) · [第 24 条 · 罚款区间](数值规则.lean#L108) · [第 25 条 · 何时开始施行](条文补录001.lean#L561) |
| [烟台市海洋生态环境保护条例](原文/烟台市海洋生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L68) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L272) · [4](烟台市海洋生态环境保护条例.lean#L11) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L306) · [第 7 条 · 义务](行为规范001.lean#L388) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L392) · [第 10 条 · 组织实施主体](条文补录2201.lean#L64) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 12 条 · 并列三项任务](条文补录1101.lean#L507) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 14 条 · 普遍禁止](条文补录701.lean#L170) · [第 15 条 · 义务](行为规范001.lean#L396) · [第 16 条 · 普遍禁止](条文补录701.lean#L183) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L222) · [第 18 条 · 鼓励事项](条文补录1501.lean#L320) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L103) · [第 20 条 · 办理程度核对](条文补录2501.lean#L208) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 22 条 · 组织职责核对](条文补录2801.lean#L338) · [第 23 条 · 期限余量](数值规则.lean#L121) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 25 条 · 并列义务](条文补录401.lean#L171) · [第 26 条 · 义务](行为规范001.lean#L400) · [第 27 条 · 义务](行为规范001.lean#L404) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L408) · [30](烟台市海洋生态环境保护条例.lean#L24) · [第 31 条 · 标准规范核对](条文补录1401.lean#L156) · [第 32 条 · 行动与明示依据核对](条文补录2501.lean#L221) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 34 条 · 义务](行为规范001.lean#L412) · [第 35 条 · 并列两项任务](条文补录1101.lean#L520) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 38 条 · 并列义务](条文补录401.lean#L184) · [第 39 条 · 条件义务](条文补录401.lean#L197) · [第 40 条 · 并列两项任务](条文补录1101.lean#L533) · [第 41 条 · 义务](行为规范001.lean#L416) · [42](烟台市海洋生态环境保护条例.lean#L34) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 44 条 · 法律法规转致](条文补录1001.lean#L195) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 46 条 · 何时开始施行](条文补录14202.lean#L90) |
| [烟台市燃放烟花爆竹管理条例](原文/烟台市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a71d8ac2662) | 19 | [1](烟台市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L443) · [3](烟台市燃放烟花爆竹管理条例.lean#L32) · [4](烟台市燃放烟花爆竹管理条例.lean#L42) · [5](烟台市燃放烟花爆竹管理条例.lean#L55) · [第 6 条 · 职责分工事项](条文补录801.lean#L206) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L196) · [8](烟台市燃放烟花爆竹管理条例.lean#L75) · [9](烟台市燃放烟花爆竹管理条例.lean#L86) · [10](烟台市燃放烟花爆竹管理条例.lean#L96) · [11](烟台市燃放烟花爆竹管理条例.lean#L106) · [12](烟台市燃放烟花爆竹管理条例.lean#L121) · [13](烟台市燃放烟花爆竹管理条例.lean#L132) · [第 14 条 · 分句条件义务](条文补录601.lean#L261) · [15](烟台市燃放烟花爆竹管理条例.lean#L142) · [第 16 条 · 罚款区间](数值规则.lean#L152) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L234) · [18](烟台市燃放烟花爆竹管理条例.lean#L152) · [19](烟台市燃放烟花爆竹管理条例.lean#L162) |
| [烟台市科技创新促进条例](原文/烟台市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域和事项](条文补录301.lean#L459) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 加强工作](条文补录1701.lean#L194) · [第 5 条 · 层级职责核对](条文补录4701.lean#L118) · [第 6 条 · 义务](行为规范001.lean#L438) · [第 7 条 · 并列两项任务](条文补录1101.lean#L559) · [第 8 条 · 并列五项任务](条文补录1101.lean#L572) · [第 9 条 · 层级履行核对](条文补录4701.lean#L133) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 义务](行为规范001.lean#L442) · [第 13 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 14 条 · 可选办理方式](条文补录3101.lean#L138) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 17 条 · 并列三项任务](条文补录1101.lean#L585) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 19 条 · 两项措施逐项核对](条文补录10401.lean#L126) · [第 20 条 · 并列义务](条文补录401.lean#L223) · [21](烟台市科技创新促进条例.lean#L11) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 23 条 · 条件许可行为](条文补录901.lean#L77) · [第 24 条 · 引导职责核对](条文补录2801.lean#L351) · [第 25 条 · 并列四项任务](条文补录1101.lean#L598) · [第 26 条 · 鼓励事项](条文补录1501.lean#L348) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 28 条 · 主体许可行为](条文补录901.lean#L90) · [第 29 条 · 义务](行为规范001.lean#L446) · [第 30 条 · 义务](行为规范001.lean#L450) · [第 31 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [32](烟台市科技创新促进条例.lean#L26) · [第 33 条 · 层级履行核对](条文补录4701.lean#L148) · [第 34 条 · 并列两项任务](条文补录1101.lean#L611) · [第 35 条 · 义务](行为规范001.lean#L454) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 38 条 · 义务](行为规范001.lean#L458) · [第 39 条 · 统筹职责核对](条文补录2801.lean#L364) · [第 40 条 · 鼓励事项](条文补录1501.lean#L362) · [第 41 条 · 鼓励事项](条文补录1501.lean#L376) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 43 条 · 层级履行核对](条文补录4701.lean#L163) · [第 44 条 · 条件许可行为](条文补录901.lean#L103) · [第 45 条 · 健全或完善事项](条文补录1601.lean#L337) · [第 46 条 · 义务](行为规范001.lean#L462) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L377) · [第 48 条 · 并列四项任务](条文补录1101.lean#L624) · [第 49 条 · 义务](行为规范001.lean#L466) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 51 条 · 并列四项任务](条文补录1101.lean#L637) · [第 52 条 · 层级履行核对](条文补录4701.lean#L178) · [第 53 条 · 并列三项任务](条文补录1101.lean#L650) · [第 54 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 56 条 · 会同办理](条文补录1201.lean#L208) · [第 57 条 · 并列两项任务](条文补录1101.lean#L663) · [第 58 条 · 层级履行核对](条文补录4701.lean#L193) · [第 59 条 · 义务](行为规范001.lean#L470) · [第 60 条 · 加强工作](条文补录1701.lean#L207) · [第 61 条 · 加强工作](条文补录1701.lean#L220) · [第 62 条 · 会同办理](条文补录1201.lean#L221) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 64 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 65 条 · 义务](行为规范001.lean#L474) · [第 66 条 · 并列三项任务](条文补录1101.lean#L676) · [第 67 条 · 并列两项任务](条文补录1101.lean#L689) · [第 68 条 · 义务](行为规范001.lean#L478) · [69](烟台市科技创新促进条例.lean#L43) · [第 70 条 · 何时开始施行](条文补录001.lean#L587) |
| [烟台市芝罘岛生态环境保护条例](原文/烟台市芝罘岛生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 组织实施主体](条文补录2201.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L221) · [第 6 条 · 并列两项任务](条文补录1101.lean#L741) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L754) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 10 条 · 办理程度核对](条文补录2501.lean#L234) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [12](烟台市芝罘岛生态环境保护条例.lean#L11) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 14 条 · 擅自行为限制](条文补录1301.lean#L169) · [15](烟台市芝罘岛生态环境保护条例.lean#L27) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L26) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 19 条 · 并列两项任务](条文补录1101.lean#L767) · [20](烟台市芝罘岛生态环境保护条例.lean#L42) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 22 条 · 编制文件](条文补录1601.lean#L376) · [第 23 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 25 条 · 何时开始施行](条文补录14202.lean#L104) |
| [烟台葡萄酒产区保护条例](原文/烟台葡萄酒产区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L539) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 义务](行为规范001.lean#L523) · [第 5 条 · 义务](行为规范001.lean#L527) · [第 6 条 · 并列两项任务](条文补录1101.lean#L780) · [第 7 条 · 可选办理方式](条文补录3101.lean#L152) · [第 8 条 · 会同办理](条文补录1201.lean#L273) · [第 9 条 · 禁止行为](条文补录001.lean#L668) · [10](烟台葡萄酒产区保护条例.lean#L11) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 12 条 · 禁止行为](条文补录001.lean#L685) · [第 13 条 · 数量下限](条文补录101.lean#L130) · [第 14 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 15 条 · 义务与禁止](条文补录601.lean#L313) · [第 16 条 · 义务](行为规范001.lean#L531) · [第 17 条 · 义务](行为规范001.lean#L535) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 19 条 · 义务](行为规范001.lean#L539) · [第 20 条 · 可选申请及提议](条文补录3101.lean#L166) · [第 21 条 · 分项义务](条文补录301.lean#L558) · [第 22 条 · 分项禁止](条文补录301.lean#L578) · [第 23 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 24 条 · 责任转致核对](条文补录3301.lean#L96) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 28 条 · 何时开始施行](条文补录001.lean#L702) |
| [烟台市优化营商环境条例](原文/烟台市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L13) · [第 5 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L33) · [第 7 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L37) · [第 9 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L41) · [第 13 条 · 支持事项](条文补录1501.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L45) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L49) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 21 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 23 条 · 何时开始施行](条文补录001.lean#L14) |
| [烟台市城市供水条例](原文/烟台市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 7 条 · 并列依据核对](条文补录2301.lean#L54) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L165) · [第 14 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 20 条 · 提前量](条文补录101.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L169) · [第 22 条 · 期限余量](数值规则.lean#L39) · [第 23 条 · 条件义务](条文补录401.lean#L80) · [第 24 条 · 义务](行为规范001.lean#L173) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 27 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 28 条 · 符合要求核对](条文补录3801.lean#L40) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 立即办理](条文补录1201.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L177) · [第 32 条 · 并列义务](条文补录401.lean#L93) · [第 33 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 34 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录14803.lean#L12) · [第 36 条 · 阶段义务](条文补录501.lean#L41) · [第 37 条 · 提前量](条文补录101.lean#L90) · [第 38 条 · 义务](行为规范001.lean#L181) · [第 39 条 · 罚款区间](条文补录001.lean#L254) · [第 40 条 · 罚款区间](条文补录001.lean#L272) · [第 41 条 · 罚款区间](条文补录001.lean#L292) · [第 42 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 何时开始施行](条文补录14202.lean#L45) |
| [烟台市山体保护条例](原文/烟台市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L212) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 制定编制主体](条文补录2201.lean#L51) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 7 条 · 报告报送要求](条文补录2401.lean#L24) · [第 8 条 · 直接负责事项](条文补录801.lean#L116) · [第 9 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 10 条 · 并列公开核对](条文补录2301.lean#L82) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 12 条 · 会同办理](条文补录1201.lean#L91) · [第 13 条 · 明确事项核对](条文补录3001.lean#L64) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 16 条 · 普遍禁止](条文补录701.lean#L66) · [第 17 条 · 分项禁止](条文补录301.lean#L229) · [第 18 条 · 制定文件](条文补录1601.lean#L168) · [第 19 条 · 禁令和禁令分句分别核对](条文补录10301.lean#L28) · [第 20 条 · 协调关系核对](条文补录2701.lean#L51) · [第 21 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 22 条 · 并列三项任务](条文补录1101.lean#L182) · [第 23 条 · 及时办理](条文补录1201.lean#L104) · [第 24 条 · 阶段禁止](条文补录501.lean#L80) · [第 25 条 · 并列行为核对](条文补录2301.lean#L96) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 27 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 28 条 · 条件许可行为](条文补录901.lean#L38) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 罚款区间](数值规则.lean#L66) · [第 31 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录001.lean#L393) |
| [烟台市民营经济促进条例](原文/烟台市民营经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 层级履行核对](条文补录4701.lean#L103) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 8 条 · 义务与禁止](条文补录601.lean#L170) · [第 9 条 · 阶段禁止](条文补录501.lean#L106) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 13 条 · 义务](行为规范001.lean#L312) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 并列两项任务](条文补录1101.lean#L442) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 20 条 · 支持职责核对](条文补录2801.lean#L312) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 22 条 · 可选办理方式](条文补录3101.lean#L124) · [第 23 条 · 开展活动](条文补录1701.lean#L142) · [第 24 条 · 并列两项任务](条文补录1101.lean#L455) · [第 25 条 · 普遍禁止](条文补录701.lean#L131) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L316) · [第 28 条 · 分句条件义务](条文补录601.lean#L183) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 何时开始施行](条文补录001.lean#L458) |
| [烟台市海绵城市建设管理条例](原文/烟台市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 原则适用核对](条文补录3801.lean#L82) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 6 条 · 并列两项任务](条文补录1101.lean#L546) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L423) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 11 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 12 条 · 明确事项核对](条文补录3001.lean#L90) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 14 条 · 分句条件义务](条文补录601.lean#L248) · [第 15 条 · 事后授权分支核对](条文补录3701.lean#L166) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 17 条 · 并列义务](条文补录401.lean#L210) · [第 18 条 · 期限余量](数值规则.lean#L137) · [第 19 条 · 办理管理主体](条文补录2201.lean#L77) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 22 条 · 禁止](行为规范001.lean#L427) · [第 23 条 · 义务](行为规范001.lean#L431) · [第 24 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L574) |
| [烟台市节约用水条例](原文/烟台市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L475) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L390) · [第 7 条 · 明确事项核对](条文补录3001.lean#L103) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 制定编制主体](条文补录2201.lean#L90) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 12 条 · 条件许可行为](条文补录901.lean#L116) · [第 13 条 · 义务与禁止](条文补录601.lean#L274) · [第 14 条 · 义务](行为规范001.lean#L485) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L363) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L287) · [第 18 条 · 推进职责核对](条文补录2801.lean#L403) · [第 19 条 · 并列义务](条文补录401.lean#L236) · [第 20 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L489) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L116) · [第 23 条 · 并列两项任务](条文补录1101.lean#L702) · [第 24 条 · 义务](行为规范001.lean#L493) · [第 25 条 · 分句条件义务](条文补录601.lean#L300) · [第 26 条 · 周期办理](条文补录1201.lean#L247) · [第 27 条 · 义务](行为规范001.lean#L497) · [第 28 条 · 义务](行为规范001.lean#L501) · [第 29 条 · 并列三项任务](条文补录1101.lean#L715) · [第 30 条 · 并列三项任务](条文补录1101.lean#L728) · [第 31 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 33 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 35 条 · 罚款区间](数值规则.lean#L165) · [第 36 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L96) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 38 条 · 何时开始施行](条文补录001.lean#L600) |
| [烟台市饮用水水源保护条例](原文/烟台市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 原则适用核对](条文补录3801.lean#L96) · [第 4 条 · 可选行为记录](条文补录9901.lean#L12) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L389) · [第 6 条 · 义务](行为规范001.lean#L508) · [第 7 条 · 义务](行为规范001.lean#L512) · [第 8 条 · 直接负责事项](条文补录801.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L516) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 11 条 · 普遍禁止](条文补录701.lean#L235) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 13 条 · 分项禁止](条文补录301.lean#L491) · [第 14 条 · 分项禁止](条文补录301.lean#L519) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L260) · [第 18 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 19 条 · 罚款区间](条文补录001.lean#L613) · [第 20 条 · 罚款区间](条文补录001.lean#L629) · [第 21 条 · 罚款区间](数值规则.lean#L178) · [第 22 条 · 罚款区间](条文补录001.lean#L642) · [第 23 条 · 罚款区间](条文补录001.lean#L655) · [第 24 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L113) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 26 条 · 何时开始施行](条文补录14202.lean#L118) |
| [烟台市森林防火条例](原文/烟台市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb3dca0b91) | 待核 | [原文第 39 行](原文/烟台市森林防火条例.md?plain=1#L39) · [节选 · 适用范围](条文节选.lean#L8) |

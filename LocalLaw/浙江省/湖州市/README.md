# 湖州市地方性法规

[返回浙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 26 件**　共归档 26 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 959 / 959 个可计条号，其中 933 条涉及具体规则，另有 26 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [湖州市乡村旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f)

索引公布日 2024-10-17，施行日 2024-12-01。

> 第三十一条　乡村旅游经营者应当具备法律、法规、规章和国家标准或者行业标准规定的安全生产条件，落实安全生产主体责任，建立健全安全管理制度和操作规程，对提供的产品和服务进行安全检验、监测和评估，从源头上防范安全风险、消除安全隐患，保障旅游者人身和财产安全，并加强对旅游从业人员的经常性安全教育和应急救助技能培训。
> 乡村旅游经营者应当按照国家和省有关规定在其经营场所和设施、设备上设置明显的安全警示标志，采取相应的安全防护和应急救援措施，并以明示的方式事先向旅游者作出说明或者警示。
> 鼓励乡村旅游经营者投保安全生产责任保险。

[第 31 条 · 第三款投保鼓励 · 查看 Lean 形式化](湖州市乡村旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款投保鼓励。本款鼓励乡村旅游经营者投保安全生产责任保险 -/
inductive InsuranceKind where
  | productionSafetyLiability
  | other
  deriving DecidableEq

def Article31InsuranceEncouragement (ruralTourismOperator : Bool)
    (kind : InsuranceKind) : Prop :=
  ruralTourismOperator = true ∧ kind = .productionSafetyLiability

theorem ruralOperatorLiabilityInsuranceEncouraged (kind : InsuranceKind)
    (h : Article31InsuranceEncouragement true kind) :
    kind = .productionSafetyLiability :=
  h.2

example : Article31InsuranceEncouragement true .productionSafetyLiability := by
  unfold Article31InsuranceEncouragement
  decide

example : ¬ Article31InsuranceEncouragement true .other := by
  unfold Article31InsuranceEncouragement
  decide

example : ¬ Article31InsuranceEncouragement false .productionSafetyLiability := by
  unfold Article31InsuranceEncouragement
  decide
```

</details>

### [湖州市乡镇街道行政规范性文件备案审查规定](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b)

索引公布日 2025-06-11，施行日 2025-07-01。

> 第七条　对乡镇街道行政规范性文件进行审查，还应当注意发现是否存在以下不规范情形：
> （一）引用的法律、法规、规章或者其他规范性文件已经修改或者废止的；
> （二）文件名称使用不适当、体例格式不正确的；
> （三）条文序号、个别文字错误的；
> （四）规定的事项不周全、不明确的；
> （五）可能造成理解歧义、执行不当等问题的；
> （六）可能影响行政规范性文件适用的其他情形的。

[第 7 条 · 列举的不规范情形 · 查看 Lean 形式化](湖州市乡镇街道行政规范性文件备案审查规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的不规范情形。使用六个布尔量表示六类问题是否出现 -/
def article7NeedsAttention (outdatedCitation badFormat numberingOrTextError
    unclearProvision ambiguousExecution otherApplicabilityIssue : Bool) : Bool :=
  outdatedCitation || badFormat || numberingOrTextError || unclearProvision ||
    ambiguousExecution || otherApplicabilityIssue

theorem outdatedCitationAloneFlagged :
    article7NeedsAttention true false false false false false = true := by decide

example : article7NeedsAttention false false false false true false = true := by decide
example : article7NeedsAttention false false false false false false = false := by decide
```

</details>

> 第十四条　乡镇人民代表大会主席团、人大街道工委应当依托浙江省人大备案审查系统，按照规定做好线上接收、登记、审查、处理等工作，提升备案审查数字化、智能化水平。

[第 14 条 · 线上备案审查流程 · 查看 Lean 形式化](湖州市乡镇街道行政规范性文件备案审查规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 线上备案审查流程。分别记录接收、登记、审查、处理是否在线完成 -/
def article14OnlineWorkflow (received registered reviewed handled : Bool) : Bool :=
  received && registered && reviewed && handled

theorem onlineRegistrationRequired :
    article14OnlineWorkflow true false true true = false := by decide

example : article14OnlineWorkflow true true true true = true := by decide
example : article14OnlineWorkflow true true true false = false := by decide
```

</details>

### [湖州市养犬管理规定](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61)

索引公布日 2021-12-02，施行日 2022-01-01。

> 第二条　本市行政区域内的养犬行为以及相关管理活动，适用本规定。
> 养犬实行重点管理区和一般管理区管理。重点管理区为城市、镇建成区和开发区（园区）等实行城市化管理的区域以及区县人民政府划定并公布的其他区域。一般管理区为重点管理区以外的区域。
> 军用、警用等特种犬只以及动物园、专业表演团体、科研机构等单位饲养的特定用途犬只的管理，按照国家有关规定执行。

[第 2 条 · 第二条第二款、第三款，限本市行政区域 · 查看 Lean 形式化](湖州市养犬管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条第二款、第三款，限本市行政区域。城市化管理区域或区县人民政府划定并公布的其他区域属于重点管理区。特种犬及单位特定用途犬按国家有关规定管理 -/
def keyDogManagementArea (urbanized designated published : Bool) : Bool :=
  urbanized || (designated && published)

def ordinaryLocalDogManagement (specialDog institutionalSpecialPurposeDog : Bool) : Bool :=
  !(specialDog || institutionalSpecialPurposeDog)

theorem nonUrbanKeyAreaAndSpecialDog (designated published specialPurpose : Bool) :
    keyDogManagementArea false designated published = (designated && published) ∧
      ordinaryLocalDogManagement true specialPurpose = false := by
  exact ⟨rfl, rfl⟩

example : keyDogManagementArea false true true = true ∧
    ordinaryLocalDogManagement false false = true := by decide
example : keyDogManagementArea false true false = false ∧
    ordinaryLocalDogManagement false true = false := by decide
```

</details>

> 第五条　综合行政执法部门是养犬管理工作的主管部门，应当建立养犬管理信息平台，负责犬只准养登记、重点管理区的流浪犬捕捉收容等工作，依法查处不文明养犬等行为。
> 公安机关负责烈性犬和大型犬认定、狂犬捕杀，配合流浪犬收容等工作，依法查处犬只扰民、伤人等行为。
> 农业农村部门负责犬只防疫、犬只诊疗活动的监督管理，指导死亡犬只无害化处理工作。
> 教育、财政、自然资源和规划、建设、商务、卫生健康、市场监督管理等部门，应当按照各自职责做好养犬管理相关工作。

[第 5 条 · 第五条第一款，综合行政执法部门所列工作 · 查看 Lean 形式化](湖州市养犬管理规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一款，综合行政执法部门所列工作。建立信息平台、准养登记和依法查处不文明养犬行为未附加重点管理区限制，流浪犬捕捉收容任务明确限于重点管理区 -/
inductive DogAdministrationWork where
  | informationPlatform
  | keepingRegistration
  | uncivilizedKeepingEnforcement
  | strayDogCaptureAndShelter
  deriving DecidableEq

def listedDogAdministrationWork (keyArea : Bool) : List DogAdministrationWork :=
  [.informationPlatform, .keepingRegistration, .uncivilizedKeepingEnforcement] ++
    (if keyArea then [.strayDogCaptureAndShelter] else [])

theorem keyAreaAddsStrayDogWork :
    listedDogAdministrationWork true =
      listedDogAdministrationWork false ++ [.strayDogCaptureAndShelter] := by
  rfl

example : DogAdministrationWork.keepingRegistration ∈ listedDogAdministrationWork false := by
  decide
example : DogAdministrationWork.strayDogCaptureAndShelter ∉ listedDogAdministrationWork false := by
  decide
```

</details>

### [湖州市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90)

索引公布日 2025-04-08，施行日 2025-05-01。

> 第十八条　生鲜门店、社区团购等食用农产品经营者，应当具备法律、法规规定的经营条件，落实安全生产、食用农产品质量安全、市容和环境卫生等管理要求，严格执行垃圾分类和禁塑、限塑规定，规范经营行为，诚信经营。
> 社区团购的平台自营经营者、自建网站经营者、平台内经营者应当遵守电子商务的有关法律、法规，依法提供真实、准确的食用农产品信息，不得进行虚假宣传，严格执行食用农产品质量安全、进货查验和销货等规定。

[第 18 条 · 社区团购经营主体 · 查看 Lean 形式化](湖州市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区团购经营主体。识别平台自营、自建网站及平台内经营三类主体，判定是否触发第二款的信息真实性要求。 -/
def accurateInformationRequired (groupBuying selfOperated ownWebsite platformMerchant : Bool) : Bool :=
  groupBuying && (selfOperated || ownWebsite || platformMerchant)

theorem platformMerchantMustProvideAccurateInformation (selfOperated ownWebsite : Bool) :
    accurateInformationRequired true selfOperated ownWebsite true = true := by
  cases selfOperated <;> cases ownWebsite <;> decide

example : accurateInformationRequired true false true false = true := by decide
example : accurateInformationRequired false true true true = false := by decide
```

</details>

> 第二十三条　市、区县人民政府应当制定综合扶持引导政策，对品质优良、群众满意度高的农贸市场给予适当激励，对疫情、灾害性天气等特殊时期保障市场供应、稳定市场价格的农贸市场给予适当奖励。
> 市、区县人民政府及其有关部门应当完善食用农产品消费促进政策，加强品牌培育，丰富服务场景，优化消费环境，激发消费活力。
> 市、区县人民政府应当推进农贸市场经营管理人才和创业创新团队培育，加强农贸市场从业人员培训，提升农贸市场专业化、数字化经营管理水平。

[第 23 条 · 农贸市场品质激励 · 查看 Lean 形式化](湖州市农贸市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场品质激励。适当激励的品质、满意度条件按合取建模。 -/
def qualifiesForQualityIncentive (highQuality highSatisfaction : Bool) : Bool :=
  highQuality && highSatisfaction

theorem qualityIncentiveNeedsSatisfaction (highQuality : Bool) :
    qualifiesForQualityIncentive highQuality false = false := by
  cases highQuality <;> decide

example : qualifiesForQualityIncentive true true = true := by decide
example : qualifiesForQualityIncentive false true = false := by decide
```

</details>

### [湖州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833)

索引公布日 2020-08-28，施行日 2020-08-28。

> 第二十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发给常务委员会组成人员。

[第 28 条 · 常务委员会审议 · 查看 Lean 形式化](湖州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会审议。列入议程且无特殊情况时，办公室应于会议举行五日前将草案及材料发送常委会组成人员。 -/
def circulationTimely (onAgenda exceptional : Bool) (daysBeforeMeeting : Nat) : Bool :=
  !(onAgenda && !exceptional) || decide (5 ≤ daysBeforeMeeting)

theorem ordinaryCirculationRejectsLateDispatch (days : Nat) (late : days < 5) :
    circulationTimely true false days = false := by
  simp [circulationTimely, Nat.not_le_of_lt late]

example : circulationTimely true false 5 = true := by decide
example : circulationTimely true false 4 = false := by decide
example : circulationTimely true true 4 = true := by decide
```

</details>

> 第三十条　地方性法规案的调整事项比较单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后交付表决。
> 实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。

[第 30 条 · 常务委员会审议 · 查看 Lean 形式化](湖州市制定地方性法规条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会审议。调整事项较单一或仅作部分修改、各方意见较一致且经主任会议决定时，可经一次审议交付表决。 -/
def singleReviewAvailable (singleSubject partialAmendment agreement directorsDecision : Bool) : Bool :=
  (singleSubject || partialAmendment) && agreement && directorsDecision

def singleReviewPlenaryReportRequired (singleReview legalCommitteeProposer : Bool) : Bool :=
  singleReview && !legalCommitteeProposer

theorem singleReviewRequiresAgreement (singleSubject partialAmendment directorsDecision : Bool) :
    singleReviewAvailable singleSubject partialAmendment false directorsDecision = false := by
  simp [singleReviewAvailable]

example : singleReviewAvailable false true true true = true := by decide
example : singleReviewAvailable true false true false = false := by decide
example : singleReviewPlenaryReportRequired true false = true := by decide
example : singleReviewPlenaryReportRequired true true = false := by decide
```

</details>

### [湖州市大气污染防治规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十五条　市、区县人民政府应当采取划定限制或者禁止通行区域、经济补偿等措施，加快淘汰高排放机动车船、非道路移动机械。
> 市、区县人民政府应当推广应用节能环保型和新能源机动车船、非道路移动机械。

[第 15 条 · 市、区县政府对机动车船及非道路移动机械的措施 · 查看 Lean 形式化](湖州市大气污染防治规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区县政府对机动车船及非道路移动机械的措施。分别核对高排放设备淘汰措施和节能环保型、新能源设备推广。 -/
def MobileMeasures (phaseout efficientPromotion newEnergyPromotion : Bool) : Bool :=
  phaseout && efficientPromotion && newEnergyPromotion

theorem phaseout_and_promotion (efficientPromotion : Bool) :
    MobileMeasures true efficientPromotion true = efficientPromotion := by
  cases efficientPromotion <;> rfl

example : MobileMeasures true true true = true := by decide
example : MobileMeasures false true true = false := by decide
example : MobileMeasures true true false = false := by decide
```

</details>

> 第二十三条　市、区县人民政府应当完善大气环境质量自动监测、遥感监测网络建设，实时监控空气质量变化情况，加强监测数据应用，为科学精准治污提供支撑。
> 鼓励和支持大气污染防治科学技术研究，开展对大气污染来源及其变化趋势的分析，推广和应用先进的防治技术。

[第 23 条 · 市、区县政府大气环境质量监测 · 查看 Lean 形式化](湖州市大气污染防治规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区县政府大气环境质量监测。核对自动监测、遥感监测、实时监控和监测数据应用四项。 -/
def AirMonitoring (automatic remote realtime dataUse : Bool) : Bool :=
  automatic && remote && realtime && dataUse

theorem remote_monitoring_required (automatic realtime dataUse : Bool) :
    AirMonitoring automatic false realtime dataUse = false := by
  cases automatic <;> rfl

example : AirMonitoring true true true true = true := by decide
example : AirMonitoring true false true true = false := by decide
example : AirMonitoring true true true false = false := by decide
```

</details>

### [湖州市太湖溇港世界灌溉工程遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1)

索引公布日 2022-06-06，施行日 2022-06-20。

> 第十四条　市、区县人民政府应当根据太湖溇港遗产保护利用专项规划组织修复受损的太湖溇港遗产，维护太湖溇港遗产的灌、排、引、降、蓄、泄、调、分、运等功能。

[第 14 条 · 规划与修复职责 · 查看 Lean 形式化](湖州市太湖溇港世界灌溉工程遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与修复职责。市、区县政府应根据专项规划组织修复受损遗产。 -/
def repairDuty (damage covered : Bool) : Bool := damage && covered

theorem repairDutyRequiresDamage (covered : Bool) : repairDuty false covered = false := by
  rfl

example : repairDuty true true = true := rfl
example : repairDuty true false = false := rfl
```

</details>

> 第二十条　市、区县人民政府应当对保护太湖溇港遗产做出突出贡献的单位和个人给予褒扬激励。

[第 20 条 · 政府褒扬激励 · 查看 Lean 形式化](湖州市太湖溇港世界灌溉工程遗产保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府褒扬激励。单位或个人保护遗产并作出突出贡献时，适用政府褒扬激励。 -/
inductive RecognitionRecipient where
  | organization | individual

def recognitionDue (_ : RecognitionRecipient) (contributionToProtection outstanding : Bool) : Bool :=
  contributionToProtection && outstanding

theorem recognitionForBothRecipients (recipient : RecognitionRecipient) :
    recognitionDue recipient true true = true := rfl

example : recognitionDue .organization true true = true := rfl
example : recognitionDue .individual true false = false := rfl
```

</details>

### [湖州市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f)

2023年6月29日市人大常委会通过，2023年7月28日省人大常委会批准。

> 第七条　对在抢险救灾等维护社会公共利益活动中表现突出的，或者有救死扶伤、见义勇为等先进事迹的客运出租汽车经营者和驾驶员，按照有关规定给予褒扬激励。

[第 7 条 · 客运出租汽车褒扬激励 · 查看 Lean 形式化](湖州市客运出租汽车管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 客运出租汽车褒扬激励。按有关规定向在维护社会公共利益活动中表现突出或有先进事迹的客运出租汽车经营者和驾驶员给予褒扬激励。 -/
inductive TaxiRole where
  | operator | driver | other
  deriving DecidableEq

def commendationApplies (role : TaxiRole) (outstandingPublicInterest advancedDeed : Bool) : Bool :=
  decide (role ≠ .other) && (outstandingPublicInterest || advancedDeed)

theorem commendationConditions (role : TaxiRole) (outstandingPublicInterest advancedDeed : Bool) :
    commendationApplies role outstandingPublicInterest advancedDeed = true ↔
      role ≠ .other ∧ (outstandingPublicInterest = true ∨ advancedDeed = true) := by
  cases role <;> cases outstandingPublicInterest <;> cases advancedDeed <;> decide

example : commendationApplies .operator true false = true := rfl
example : commendationApplies .driver false true = true := rfl
example : commendationApplies .other true true = false := rfl
```

</details>

> 第三十四条　交通运输等部门应当完善举报投诉受理制度，公开受理方式，及时核实情况，并在三个工作日内答复；情况复杂的，应当在十五个工作日内答复。
> 举报投诉当事人应当配合调查；无正当理由不配合调查的，交通运输等部门可以按照相关证据依法处理。

[第 34 条 · 第一款中的答复期限 · 查看 Lean 形式化](湖州市客运出租汽车管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def timely (complex : Bool) (workDays : Nat) : Prop :=
  workDays ≤ if complex then 15 else 3

theorem complexityMatters (d : Nat) :
    (timely true d ∧ ¬ timely false d) ↔ 4 ≤ d ∧ d ≤ 15 := by
  simp only [timely, Bool.false_eq_true, ↓reduceIte]
  omega

example : timely false 3 := by unfold timely; simp
example : timely true 15 := by unfold timely; simp
example : ¬ timely true 16 := by unfold timely; simp
```

</details>

### [湖州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650)

索引公布日 2022-10-09，施行日 2023-01-01。

> 第七条　村（居）民委员会做好下列工作：
> （一）调查、登记居家老年人基本信息和服务需求，收集、处理居家养老服务的意见建议，向村（居）民提供居家养老服务信息；
> （二）配置、管理居家养老服务设施，配合开展对居家养老服务机构的监督检查;
> （三）定期探访高龄、失能、无人照顾和经济困难等居家老年人，帮助解决相关问题；
> （四）组织适合居家老年人的文体娱乐、志愿服务等活动；
> （五）教育、引导村（居）民履行赡养、扶养义务，依法将其纳入村规民约、居民公约，参与调处养老纠纷；
> （六）开展其他居家养老服务工作。

[第 7 条 · 第七条第一项所列村（居）民委员会工作 · 查看 Lean 形式化](湖州市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七条第一项所列村（居）民委员会工作。分别记录基本信息和需求的调查与登记、意见建议的收集与处理以及面向村（居）民提供信息 -/
def homeCareInformationDuties (survey register collect process inform : Bool) : Bool :=
  survey && register && collect && process && inform

theorem informationDutiesIncludeProcessingAndNotice
    (survey register collect process inform : Bool)
    (h : homeCareInformationDuties survey register collect process inform = true) :
    process = true ∧ inform = true := by
  simp [homeCareInformationDuties, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : homeCareInformationDuties true true true true true = true := by decide
example : homeCareInformationDuties true true true false true = false := by decide
```

</details>

> 第二十八条　卫生健康、医疗保障等部门应当保障基层医疗卫生机构有关老年人常见病、慢性病治疗和康复护理等方面的药物供应，为老年人续方配药、费用结算等提供便利。
> 上门诊疗、康复、护理和家庭病床等费用按照省相关规定纳入医保报销范围，并逐步提高保障水平。

[第 28 条 · 居家医疗护理费用的报销条件 · 查看 Lean 形式化](湖州市居家养老服务条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居家医疗护理费用的报销条件。上门诊疗康复护理及家庭病床费用按省规定纳入医保报销 -/
def homeCareInsuranceReimbursement (coveredByProvincialRule homeDiagnosis rehabilitation nursing homeHospitalBed : Bool) : Bool :=
  coveredByProvincialRule && (homeDiagnosis || rehabilitation || nursing || homeHospitalBed)

theorem homeCareInsuranceReimbursementBoundary :
    homeCareInsuranceReimbursement true true true true true = true ∧ homeCareInsuranceReimbursement false true true true true = false := by decide

example : homeCareInsuranceReimbursement true true true true true = true := by decide
example : homeCareInsuranceReimbursement false true true true true = false := by decide
```

</details>

> 第三十二条　市、区县人民政府应当对下列机构和组织给予专项补贴：
> （一）为老年人提供短期托养服务的居家养老服务机构；
> （二）设置家庭养老床位的居家养老服务机构和医养结合机构；
> （三）为老年人提供助餐服务的机构和组织；
> （四）为居家老年人提供家庭医生签约等服务的医疗卫生机构；
> （五）其他符合专项补贴条件的机构和组织。
> 具体办法由市、区县人民政府或者其授权的职能部门制定并公布。

[第 32 条 · 第三十二条第一项及第三项列举的补贴情形 · 查看 Lean 形式化](湖州市居家养老服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第一项及第三项列举的补贴情形。短期托养分支同时要求服务机构属于居家养老服务机构并为老年人提供短期托养；助餐分支适用于为老年人提供助餐的机构和组织 -/
def listedRespiteOrMealSubsidy (homeCareProvider respiteForOlderPeople mealsForOlderPeople : Bool) :
    Bool :=
  (homeCareProvider && respiteForOlderPeople) || mealsForOlderPeople

theorem subsidyWithoutMealServiceRequiresRespiteProvider
    (homeCareProvider respiteForOlderPeople : Bool)
    (h : listedRespiteOrMealSubsidy homeCareProvider respiteForOlderPeople false = true) :
    homeCareProvider = true ∧ respiteForOlderPeople = true := by
  simpa [listedRespiteOrMealSubsidy, Bool.and_eq_true] using h

example : listedRespiteOrMealSubsidy false false true = true := by decide
example : listedRespiteOrMealSubsidy false true false = false := by decide
```

</details>

### [湖州市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第八条　各级人民政府对在市容和环境卫生管理工作中取得突出成绩的单位和个人，应当给予表扬、奖励。
> 对违反市容和环境卫生管理法律、法规行为的举报，经查证属实的，市、区县人民政府相关主管部门应当给予举报人表扬或者奖励，并对其个人信息予以保密。

[第 8 条 · 第二款举报人权益 · 查看 Lean 形式化](湖州市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款举报人权益。查证属实触发表扬或奖励及个人信息保密义务。 -/
def verifiedReportHandled (verified commended rewarded confidential : Bool) : Bool :=
  !verified || ((commended || rewarded) && confidential)

theorem verifiedReportNeedsConfidentiality (commended rewarded : Bool) :
    verifiedReportHandled true commended rewarded false = false := by
  cases commended <;> cases rewarded <;> decide

example : verifiedReportHandled true false true true = true := by decide
example : verifiedReportHandled true false false true = false := by decide
```

</details>

> 第十三条　住宅小区内规划用于停放汽车的车库（位）应当首先满足业主的停车需要。车库（位）的归属，由当事人通过出售、附赠或者出租等方式约定。
> 新建住宅小区竣工交付满两年尚有未出售、附赠的车库（位）的，建设单位应当向本小区业主公布车库（位）的空置情况，本小区业主要求承租的，建设单位不得以只售（赠）不租为由拒绝出租。

[第 13 条 · 第二款车库（位）承租权益 · 查看 Lean 形式化](湖州市市容和环境卫生管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款车库（位）承租权益。新建住宅小区竣工交付满两年且有未售赠车库（位），业主提出承租时，不得以只售赠不租为由拒租。 -/
def refusalBarApplies (yearsAfterDelivery : Nat)
    (newEstate unsoldOrUngiftedGarage ownerRequestedLease : Bool) : Bool :=
  decide (2 ≤ yearsAfterDelivery) && newEstate &&
    unsoldOrUngiftedGarage && ownerRequestedLease

theorem twoYearsTriggersRentalProtection :
    refusalBarApplies 2 true true true = true := by decide

example : refusalBarApplies 3 true true true = true := by decide
example : refusalBarApplies 1 true true true = false := by decide
example : refusalBarApplies 2 true true false = false := by decide
```

</details>

### [湖州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十五条　不得在城市、镇建成区的禁止水域内进行洗澡、游泳、洗涤、捕捞等活动。
> 城市、镇建成区禁止水域的范围和禁止的活动，由市、县（区）人民政府公告确定。

[第 15 条 · 城市、镇建成区禁止水域的活动 · 查看 Lean 形式化](湖州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市、镇建成区禁止水域的活动。建成区内经公告确定的禁止水域中，公告所禁止的活动不得进行。 -/
def waterActivityProhibited (builtUp designatedWater designatedActivity : Bool) : Bool :=
  builtUp && designatedWater && designatedActivity

theorem noWaterProhibitionOutsideAnnouncement (builtUp designatedWater designatedActivity : Bool)
    (missing : builtUp = false ∨ designatedWater = false ∨ designatedActivity = false) :
    waterActivityProhibited builtUp designatedWater designatedActivity = false := by
  rcases missing with h | h | h <;> simp [waterActivityProhibited, h]

example : waterActivityProhibited true true true = true := by decide
example : waterActivityProhibited true true false = false := by decide
```

</details>

> 第三十七条　违反本条例规定，应当受到罚款行政处罚的行为人，可以申请参加社会服务。行为人完成相应社会服务的，经相关主管部门认定，可以依法从轻、减轻或者不予处罚。
> 社会服务的具体办法，由市人民政府制定。

[第 37 条 · 社会服务与罚款行政处罚 · 查看 Lean 形式化](湖州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务与罚款行政处罚。违反本条例且应受罚款行政处罚者可申请参加社会服务。完成相应服务并获主管部门认定后，可以依法从轻、减轻或者不予处罚。 -/
def mayApplyForService (violated fineApplicable : Bool) : Bool :=
  violated && fineApplicable

def serviceDispositionAvailable (violated fineApplicable completed recognized : Bool) : Bool :=
  mayApplyForService violated fineApplicable && completed && recognized

theorem serviceApplicationAloneInsufficient (violated fineApplicable recognized : Bool) :
    serviceDispositionAvailable violated fineApplicable false recognized = false := by
  simp [serviceDispositionAvailable]

example : serviceDispositionAvailable true true true true = true := by decide
example : serviceDispositionAvailable true true true false = false := by decide
```

</details>

### [湖州市智能网联车辆产业创新发展条例](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc)

索引公布日 2026-06-03，施行日 2026-07-01。

> 第十四条　科技、经济和信息化等部门应当推进重点实验室、概念验证中心、中试平台等创新平台建设，鼓励设立技术转移机构，促进智能网联车辆领域科技成果转化。
> 支持智能网联车辆领域国家、省重点研发计划项目科技成果在本市的产业化应用。

[第 14 条 · 第二款的本市产业化应用 · 查看 Lean 形式化](湖州市智能网联车辆产业创新发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的本市产业化应用。支持智能网联车辆领域国家或省重点研发计划项目科技成果在本市产业化应用 -/
def supportedIndustrialApplication
    (connectedVehicleField researchResult localUse nationalPlan provincialPlan : Bool) : Bool :=
  connectedVehicleField && researchResult && localUse && (nationalPlan || provincialPlan)

theorem localIndustrialApplication
    (connectedVehicleField researchResult localUse nationalPlan provincialPlan : Bool) :
    supportedIndustrialApplication connectedVehicleField researchResult localUse nationalPlan provincialPlan = true ↔
      connectedVehicleField = true ∧ researchResult = true ∧ localUse = true ∧
        (nationalPlan = true ∨ provincialPlan = true) := by
  simp [supportedIndustrialApplication, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : supportedIndustrialApplication true true true false true = true := by decide
example : supportedIndustrialApplication true true false true false = false := by decide
```

</details>

> 第三十一条　市、区县人民政府及其有关部门应当对智能网联车辆产业的新技术、新产品、新业态、新模式实行包容审慎监管。
> 有关国家机关及其工作人员在智能网联车辆产业创新发展工作中出现失误或者偏差，但按照国家和省有关规定决策、组织实施，且勤勉尽责、未牟取私利的，不作负面评价，按照国家和省有关规定不予、免予追究责任或者从轻、减轻追究责任。

[第 31 条 · 第二款的不作负面评价 · 查看 Lean 形式化](湖州市智能网联车辆产业创新发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的不作负面评价。有关机关及其工作人员在相关创新工作中出现失误或偏差，按国家和省有关规定决策并组织实施、勤勉尽责且未牟取私利的，不作负面评价 -/
def triggersNoAdverseEvaluation
    (coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain : Bool) : Bool :=
  coveredWork && errorOrDeviation && compliantDecision && compliantImplementation && diligent && !privateGain

theorem noAdverseEvaluation
    (coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain : Bool) :
    triggersNoAdverseEvaluation coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain = true ↔
      coveredWork = true ∧ errorOrDeviation = true ∧ compliantDecision = true ∧
      compliantImplementation = true ∧ diligent = true ∧ privateGain = false := by
  simp [triggersNoAdverseEvaluation, Bool.and_eq_true, and_assoc]

example : triggersNoAdverseEvaluation true true true true true false = true := by decide
example : triggersNoAdverseEvaluation true true true true true true = false := by decide
```

</details>

> 第三十三条　本条例自2026年7月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [湖州市桑基鱼塘系统保护规定](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610)

索引公布日 2023-12-14，施行日 2024-02-01。

> 第十八条　市、相关区县人民政府应当组织开展桑基鱼塘系统资源的整理、研究工作，采取下列方式挖掘其深层价值：
> （一）以桑蚕业、淡水渔业以及多功能农业为重点，挖掘经济价值；
> （二）以村规民约、道德规范、互助合作为重点，挖掘社会价值；
> （三）以民间文学、传统技艺、民俗活动为重点，挖掘文化价值；
> （四）以人与自然和谐、生物多样性保护为重点，挖掘生态价值；
> （五）以基塘合理布局、物种互利共生、物质循环利用为重点，挖掘科技价值。

[第 18 条 · 第十八条主句及第二、三项 · 查看 Lean 形式化](湖州市桑基鱼塘系统保护规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十八条主句及第二、三项。市、相关区县人民政府组织开展资源整理、研究时，社会价值挖掘以村规民约、道德规范、互助合作为重点，文化价值挖掘以民间文学、传统技艺、民俗活动为重点。 -/
structure ResearchPriorities where
  villageRules : Bool
  moralNorms : Bool
  mutualCooperation : Bool
  folkLiterature : Bool
  traditionalSkills : Bool
  folkActivities : Bool

def socialPriorities (priorities : ResearchPriorities) : Bool :=
  priorities.villageRules && priorities.moralNorms && priorities.mutualCooperation

def culturalPriorities (priorities : ResearchPriorities) : Bool :=
  priorities.folkLiterature && priorities.traditionalSkills && priorities.folkActivities

def listedResearchPriorities (priorities : ResearchPriorities) : Bool :=
  socialPriorities priorities && culturalPriorities priorities

theorem researchPriorities_split (priorities : ResearchPriorities) :
    listedResearchPriorities priorities = true ↔
      socialPriorities priorities = true ∧ culturalPriorities priorities = true := by
  simp [listedResearchPriorities]

example : listedResearchPriorities ⟨true, true, true, true, true, true⟩ = true := by
  decide

example : listedResearchPriorities ⟨true, true, false, true, true, true⟩ = false := by
  decide

example : listedResearchPriorities ⟨true, true, true, true, false, true⟩ = false := by
  decide
```

</details>

> 第二十一条　市、相关区县人民政府应当加强宣传，增强全社会的保护和传承意识，依托民俗节庆等活动，组织开展国际国内交流。
> 鼓励各类组织和个人依法开展下列鱼桑文化传承活动：
> （一）塘鱼养殖、桑树栽培、养蚕缫丝等生产方式的传习活动；
> （二）资料收集、文艺创作、展览展示、教育培训等宣传、普及活动；
> （三）特色工艺品、特色美食、文创产品等研发活动；
> （四）其他有利于鱼桑文化传承的活动。

[第 21 条 · 第二十一条第一款 · 查看 Lean 形式化](湖州市桑基鱼塘系统保护规定.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条第一款。市、相关区县人民政府应当加强宣传以增强保护和传承意识，并依托民俗节庆等活动组织开展国际国内交流。 -/
inductive PublicityAuthority where
  | city
  | relevantDistrictOrCounty
  | other

def firstParagraphApplies (authority : PublicityAuthority) : Bool :=
  match authority with
  | .city | .relevantDistrictOrCounty => true
  | .other => false

def hasMissingPublicityTask (authority : PublicityAuthority)
    (publicityForAwareness activityBasedExchange : Bool) : Bool :=
  firstParagraphApplies authority && !(publicityForAwareness && activityBasedExchange)

theorem missingOutreachOrExchange (authority : PublicityAuthority)
    (publicityForAwareness activityBasedExchange : Bool)
    (applies : firstParagraphApplies authority = true) :
    hasMissingPublicityTask authority publicityForAwareness activityBasedExchange = true ↔
      publicityForAwareness = false ∨ activityBasedExchange = false := by
  cases publicityForAwareness <;> cases activityBasedExchange <;>
    simp [hasMissingPublicityTask, applies]

example : hasMissingPublicityTask .city true false = true := by decide

example : hasMissingPublicityTask .relevantDistrictOrCounty true true = false := by decide

example : hasMissingPublicityTask .other false false = false := by decide
```

</details>

### [湖州市法治乡村建设条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f)

索引公布日 2020-10-09，施行日 2020-11-01。

> 第一条　为了推进新时代法治乡村建设，打造基层治理现代化的示范样本，服务和保障乡村振兴战略实施，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](湖州市法治乡村建设条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。推进法治乡村建设、打造基层治理现代化示范样本、服务和保障乡村振兴。 -/
def ruralPurposes (ruleOfLaw governance revitalization : Bool) : Bool :=
  ruleOfLaw && governance && revitalization

theorem ruralPurposesComplete (ruleOfLaw governance revitalization : Bool) :
    ruralPurposes ruleOfLaw governance revitalization = true ↔
      ruleOfLaw = true ∧ governance = true ∧ revitalization = true := by
  cases ruleOfLaw <;> cases governance <;> cases revitalization <;> decide

example : ruralPurposes true true true = true := rfl
example : ruralPurposes true true false = false := rfl
```

</details>

> 第八条　市、区县人民政府应当推广新时代乡村治理"余村经验"，深化法治乡村示范建设，完善乡村民主法治建设规范，健全先进表扬激励制度。

[第 8 条 · 市、区县人民政府推进法治乡村建设 · 查看 Lean 形式化](湖州市法治乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区县人民政府推进法治乡村建设。分别落实经验推广、示范建设、规范完善和表扬激励四项工作 -/
def ruralInitiatives (experience demonstration norms incentives : Bool) : Bool :=
  experience && demonstration && norms && incentives

theorem ruralInitiativesRequireIncentives (e d n i : Bool)
    (h : ruralInitiatives e d n i = true) : i = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : ruralInitiatives true true true true = true := by decide
example : ruralInitiatives true true true false = false := by decide
```

</details>

> 第十五条　村民委员会、村集体经济组织应当通过村务公开栏、广播电视、手机应用程序等载体依法落实村务、财务公开事项。
> 村级财务收支应当每月公开一次明细账目，涉及村民利益的重大事项应当随时公布。

[第 15 条 · 村级财务与重大事项公开 · 查看 Lean 形式化](湖州市法治乡村建设条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村级财务与重大事项公开。财务收支明细每月至少公开一次，涉及村民利益的重大事项应当随时公布 -/
def villageDisclosure (monthlyDetailReleases : Nat)
    (majorAffectsVillagers publishedPromptly : Bool) : Bool :=
  decide (1 ≤ monthlyDetailReleases) &&
    (!majorAffectsVillagers || publishedPromptly)

theorem monthlyDetailCannotReplaceMajorDisclosure (releases : Nat) :
    villageDisclosure releases true false = false := by
  simp [villageDisclosure]

example : villageDisclosure 1 true true = true := by decide
example : villageDisclosure 0 false false = false := by decide
```

</details>

### [湖州市湖笔保护和发展条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea)

索引公布日 2023-04-13，施行日 2023-05-01。

> 第十三条　各级人民政府应当支持湖笔制作技艺传承人开展下列传承、传播活动：
> （一）建立湖笔工作室（站）、非遗工坊等；
> （二）参加政府组织的国内外湖笔文化交流活动；
> （三）参与学校组织的与湖笔文化相关的教学、研学活动；
> （四）参加与湖笔相关的基层公共文化服务、公益活动；
> （五）其他有利于湖笔制作技艺传承、传播的活动。

[第 13 条 · 湖笔制作技艺传承与传播 · 查看 Lean 形式化](湖州市湖笔保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湖笔制作技艺传承与传播。政府支持传承人开展所列类型的活动，含其他有利于传承或传播的活动 -/
inductive Activity where
  | heritageWorkspace
  | governmentCulturalExchange
  | schoolCulturalEducation
  | relatedPublicService
  | other (benefitsTransmissionOrOutreach : Bool)

def qualifyingActivity : Activity → Bool
  | .other benefits => benefits
  | _ => true

def governmentSupportRequired (isInheritor : Bool) (activity : Activity) : Bool :=
  isInheritor && qualifyingActivity activity

theorem qualifyingInheritorActivityReceivesSupport (activity : Activity)
    (h : qualifyingActivity activity = true) : governmentSupportRequired true activity = true := by
  simp [governmentSupportRequired, h]

example : governmentSupportRequired true .schoolCulturalEducation = true := by decide
example : governmentSupportRequired true (.other false) = false := by decide
example : governmentSupportRequired false .heritageWorkspace = false := by decide
```

</details>

> 第二十七条　“善琏湖笔”地理标志证明商标注册人应当依法制定、完善和公开使用管理规则。
> 经申请获准使用“善琏湖笔”地理标志证明商标的湖笔生产经营者，存在不符合使用管理规则情形的，证明商标注册人应当按照规则处理。
> 市场监督管理部门应当加强对“善琏湖笔”地理标志证明商标规范使用的指导、监督。

[第 27 条 · 善琏湖笔地理标志证明商标 · 查看 Lean 形式化](湖州市湖笔保护和发展条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 善琏湖笔地理标志证明商标。建模注册人按管理规则处理已获准却不合规的生产经营者的义务 -/
def registrantHandlingRequired
    (isProducerOrOperator approvedAfterApplication complies : Bool) : Bool :=
  isProducerOrOperator && approvedAfterApplication && !complies

theorem compliantUseDoesNotTriggerHandling (isProducerOrOperator approvedAfterApplication : Bool) :
    registrantHandlingRequired isProducerOrOperator approvedAfterApplication true = false := by
  simp [registrantHandlingRequired]

example : registrantHandlingRequired true true false = true := by decide
example : registrantHandlingRequired true false false = false := by decide
```

</details>

### [湖州市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a)

索引公布日 2026-04-01，施行日 2026-04-01。

> 第二十一条　业主委员会候补委员应当符合担任业主委员会成员的条件，由业主大会选举产生，人数不超过业主委员会成员人数的二分之一。候补委员可以列席业主委员会会议，但不享有表决权。
> 业主委员会成员出现空缺时，从候补委员中按照得票顺序依次递补为业主委员会成员并由业主委员会予以公告。
> 业主委员会候补委员职务终止，参照本条例第二十条执行。

[第 21 条 · 候补委员人数上限 · 查看 Lean 形式化](湖州市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 候补委员人数上限。候补委员的人数不得超过业主委员会成员人数的二分之一。 -/
def reserveCountWithinLimit (reserveCount memberCount : Nat) : Prop :=
  2 * reserveCount ≤ memberCount

theorem reserveCountWithinLimit_iff (reserveCount memberCount : Nat) :
    reserveCountWithinLimit reserveCount memberCount ↔ reserveCount ≤ memberCount / 2 := by
  unfold reserveCountWithinLimit
  omega

example : reserveCountWithinLimit 2 5 := by
  unfold reserveCountWithinLimit
  decide

example : ¬ reserveCountWithinLimit 3 5 := by
  unfold reserveCountWithinLimit
  decide
```

</details>

> 第四十四条　利用物业管理区域内业主的共有部分产生的收入，扣除合理的成本之后为公共收益，归业主共有。
> 业主大会成立前，前款规定的租赁经营情况等应当报送居（村）民委员会，其租赁或者经营期限不得超过前期物业服务期限，租金不得明显低于周边同类物业市场租赁价格。
> 业主大会成立后，物业共有部分的经营管理，应当经业主大会同意。
> 公共收益应当专户储存、单独列账、独立核算、定期公布。

[第 44 条 · 业主大会成立前的共有部分租赁经营 · 查看 Lean 形式化](湖州市物业管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主大会成立前的共有部分租赁经营。以相同单位计量租赁或经营期限与前期物业服务期限，由事实输入表示是否报送、租金是否明显偏低。 -/
def priorSharedOperationCompliant (reported rentMateriallyBelowMarket : Bool)
    (operationTerm preliminaryServiceTerm : Nat) : Prop :=
  reported = true ∧ operationTerm ≤ preliminaryServiceTerm ∧
    rentMateriallyBelowMarket = false

theorem priorSharedOperationCompliant_iff
    (reported rentMateriallyBelowMarket : Bool) (operationTerm preliminaryServiceTerm : Nat) :
    priorSharedOperationCompliant reported rentMateriallyBelowMarket
      operationTerm preliminaryServiceTerm ↔
    ¬ (reported = false ∨ preliminaryServiceTerm < operationTerm ∨
      rentMateriallyBelowMarket = true) := by
  cases reported <;> cases rentMateriallyBelowMarket <;>
    simp [priorSharedOperationCompliant, Nat.not_lt]

example : priorSharedOperationCompliant true false 12 12 := by
  unfold priorSharedOperationCompliant
  decide

example : ¬ priorSharedOperationCompliant true false 13 12 := by
  unfold priorSharedOperationCompliant
  decide
```

</details>

### [湖州市生态文明典范城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第九条　本市以生态文明典范城市建设纲要为统领，发挥规划体系的引领、指导和约束作用，以高品质生态环境支撑高质量发展，绘就“在湖州看见美丽中国”的幸福图景。

[第 9 条 · 建设纲要和规划体系 · 查看 Lean 形式化](湖州市生态文明典范城市建设促进条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设纲要和规划体系。以建设纲要统领，并发挥规划体系的引领、指导和约束作用。 -/
def planningFramework (outlineLeadership leads guides constrains : Bool) : Bool :=
  outlineLeadership && leads && guides && constrains

theorem planningRequiresOutline (outlineLeadership : Bool) :
    planningFramework outlineLeadership true true true = true ↔ outlineLeadership = true := by
  cases outlineLeadership <;> decide

example : planningFramework true true true true = true := rfl
example : planningFramework true true true false = false := rfl

def ecologicalDevelopmentObjective (qualityEnvironmentSupportsDevelopment realizesVision : Bool) : Bool :=
  qualityEnvironmentSupportsDevelopment && realizesVision

theorem ecologicalObjectiveIncludesSupport (realizesVision : Bool) :
    ecologicalDevelopmentObjective false realizesVision = false := by
  rfl

example : ecologicalDevelopmentObjective true true = true := rfl
example : ecologicalDevelopmentObjective false true = false := rfl
```

</details>

> 第十二条　市、区县人民政府应当根据生态保护红线、环境质量底线、资源利用上线，确定生态环境管控单元，编制生态环境准入清单，落实生态环境分区管控要求。
> 市、区县人民政府应当对生态保护红线内现有项目进行调查评估，对不符合准入要求的项目提出处置方案并依法稳妥实施。

[第 12 条 · 第十二条第二款 · 查看 Lean 形式化](湖州市生态文明典范城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第二款。生态保护红线内的现有项目应进行调查评估；不符合准入要求的，应提出处置方案并依法稳妥实施。 -/
def investigateRedlineProject (existing insideRedline : Bool) : Bool :=
  existing && insideRedline

def needsRedlineDisposition (existing insideRedline meetsAccess : Bool) : Bool :=
  investigateRedlineProject existing insideRedline && !meetsAccess

theorem redline_requires_disposition (meetsAccess : Bool) :
    needsRedlineDisposition true true meetsAccess = !meetsAccess := by
  cases meetsAccess <;> rfl

example : needsRedlineDisposition true true false = true := rfl
example : needsRedlineDisposition true true true = false := rfl
example : needsRedlineDisposition true false false = false := rfl
```

</details>

> 第六十五条　市、区县人民代表大会及其常务委员会加强对生态文明典范城市建设工作的监督，定期对本条例以及与生态文明相关法律、法规实施情况进行检查。
> 市、区县人民政府应当向同级人民代表大会或者其常务委员会报告生态文明典范城市建设有关情况。

[第 65 条 · 第六十五条第二款 · 查看 Lean 形式化](湖州市生态文明典范城市建设促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六十五条第二款。市、区县政府应向同级人大或者其常务委员会报告。 -/
inductive ConstructionReportRecipient where
  | peoplesCongress
  | standingCommittee
  | other

def properConstructionReportRecipient (sameLevel : Bool)
    (recipient : ConstructionReportRecipient) : Bool :=
  match recipient with
  | .peoplesCongress | .standingCommittee => sameLevel
  | .other => false

theorem standing_committee_requires_same_level (sameLevel : Bool) :
    properConstructionReportRecipient sameLevel .standingCommittee = true ↔
      sameLevel = true := by
  rfl

example : properConstructionReportRecipient true .peoplesCongress = true := rfl
example : properConstructionReportRecipient false .standingCommittee = false := rfl
example : properConstructionReportRecipient true .other = false := rfl
```

</details>

### [湖州市电梯使用安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e)

索引公布日 2018-04-01，施行日 2018-04-01。

> 第十条　本市行政区域内的乘客电梯轿厢内应当实现公共移动通信网络信号覆盖。
> 新安装的乘客电梯，建设单位应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置。公众聚集场所、住宅小区新安装的乘客电梯还应当配置视频监控设施。
> 本条例施行前，已投入使用的乘客电梯，没有安装运行管理智能化装置或者视频监控设施的，在重大修理或者改造时，电梯管理责任人应当按照第二款规定予以加装。

[第 10 条 · 本市行政区域内新安装乘客电梯的前两项要求 · 查看 Lean 形式化](湖州市电梯使用安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市行政区域内新安装乘客电梯的前两项要求。将第一款轿厢公共移动通信网络覆盖要求和第二款新装电梯智能化装置配置要求分别表示。 -/
def cabinCoverageRequired (inCity passenger : Bool) : Bool :=
  inCity && passenger

def smartDeviceRequired (inCity passenger newlyInstalled : Bool) : Bool :=
  inCity && passenger && newlyInstalled

theorem newPassengerElevatorTriggersCoverageAndDevice :
    (cabinCoverageRequired true true && smartDeviceRequired true true true) = true := by
  decide

example : cabinCoverageRequired true true = true := by decide
example : smartDeviceRequired true true false = false := by decide
example : cabinCoverageRequired false true = false := by decide
```

</details>

> 第二十二条　特种设备安全监督管理部门应当建立电梯分类监管制度，对下列电梯重点实施安全监督检查：
> （一）公众聚集场所的电梯；
> （二）超高层建筑的电梯；
> （三）故障频率高的电梯；
> （四）使用年限超过十五年的电梯；
> （五）法律、法规规定需要重点实施安全监督检查的其他电梯。

[第 22 条 · 电梯重点监督检查对象 · 查看 Lean 形式化](湖州市电梯使用安全条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯重点监督检查对象。五项法定情形任一成立，即属于重点监督检查对象；使用年限是否超过十五年作为独立输入。 -/
def priorityInspection (publicVenue superHighRise frequentFaults
    overFifteenYears otherwiseRequiredByLaw : Bool) : Bool :=
  publicVenue || superHighRise || frequentFaults || overFifteenYears ||
    otherwiseRequiredByLaw

theorem ageAloneTriggersPriorityInspection :
    priorityInspection false false false true false = true := by decide

example : priorityInspection false false false false true = true := by decide
example : priorityInspection false false false false false = false := by decide
```

</details>

### [湖州市禁止销售燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第四条　禁止在本规定第三条规定区域外的下列地点及其周边五十米距离范围内燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）影（剧）院、旅游景区等人员密集的场所；
> （三）建筑工地、高层建筑、地下建筑；
> （四）饮用水水源一级保护区；
> （五）宗教活动场所；
> （六）军事禁区、军事管理区；
> （七）法律、法规和规章禁止的其他地点。

[第 4 条 · 民用场所的禁放规定 · 查看 Lean 形式化](湖州市禁止销售燃放烟花爆竹规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民用场所的禁放规定。第三条区域外，列举的民用地点及其法定周边范围内禁止燃放。地点参数限于民用场所。 -/
inductive CivilSite where
  | governmentOffice | crowdedVenue | constructionSite | highRise | underground
  | primaryDrinkingWaterZone | religiousVenue | otherwiseProhibited | other
  deriving DecidableEq

def listedCivilSite : CivilSite → Bool
  | .other => false
  | _ => true

def civilSiteProhibition (site : CivilSite) (outsideArticleThree insideSiteOrBuffer : Bool) : Bool :=
  listedCivilSite site && outsideArticleThree && insideSiteOrBuffer

theorem civilSiteProhibitionConditions (site : CivilSite) (outsideArticleThree insideSiteOrBuffer : Bool) :
    civilSiteProhibition site outsideArticleThree insideSiteOrBuffer = true ↔
      site ≠ .other ∧ outsideArticleThree = true ∧ insideSiteOrBuffer = true := by
  cases site <;> cases outsideArticleThree <;> cases insideSiteOrBuffer <;> decide

example : civilSiteProhibition .religiousVenue true true = true := rfl
example : civilSiteProhibition .other true true = false := rfl

def withinCivilSiteRange (insideSite : Bool) (distanceInMetres : Nat) : Bool :=
  insideSite || decide (distanceInMetres ≤ 50)

theorem civilSiteRangeBoundary :
    withinCivilSiteRange false 50 = true ∧ withinCivilSiteRange false 51 = false := by
  decide

example : civilSiteProhibition .religiousVenue true (withinCivilSiteRange false 50) = true := rfl
example : civilSiteProhibition .religiousVenue true (withinCivilSiteRange false 51) = false := rfl
```

</details>

> 第五条　市、县（区）人民政府应当在禁止销售、燃放烟花爆竹的区域和禁止燃放的地点，设置明显的标志或者予以公告。
> 任何单位和个人不得污损、破坏禁止销售、燃放烟花爆竹的标志。

[第 5 条 · 第五条第一款 · 查看 Lean 形式化](湖州市禁止销售燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一款。对禁售禁放区域或禁放地点，明显标志与公告均可满足政府公示要求。 -/
def noticeRequirementMet (banArea banSite clearSign announcement : Bool) : Bool :=
  !(banArea || banSite) || clearSign || announcement

theorem notice_missing_at_covered_place (banArea banSite : Bool)
    (covered : (banArea || banSite) = true) :
    noticeRequirementMet banArea banSite false false = false := by
  simp [noticeRequirementMet, covered]

example : noticeRequirementMet false true false true = true := by decide
example : noticeRequirementMet true false false false = false := by decide
```

</details>

> 第八条　本市国家机关、社会团体、企事业单位以及其他组织，应当开展禁止销售、燃放烟花爆竹的宣传教育活动。
> 电视、广播、报刊、网络等新闻媒体，应当开展禁止销售、燃放烟花爆竹和移风易俗的公益性宣传。
> 鼓励村、社区和住宅小区的自治公约规定禁止燃放烟花爆竹的内容。

[第 8 条 · 第八条前两款 · 查看 Lean 形式化](湖州市禁止销售燃放烟花爆竹规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条前两款。本市组织承担宣传教育义务，新闻媒体承担公益宣传义务，两项要求分别判断。 -/
def publicityRequirementsMet (localOrganization newsMedia education publicInterest : Bool) : Bool :=
  (!localOrganization || education) && (!newsMedia || publicInterest)

theorem publicity_alone_insufficient_for_dual_role :
    publicityRequirementsMet true true false true = false := by decide

example : publicityRequirementsMet true true true true = true := by decide
example : publicityRequirementsMet false true false false = false := by decide
```

</details>

> 第十二条　购买者应当向烟花爆竹的合法批发经营企业、零售经营点购买烟花爆竹，不得购买非法销售的烟花爆竹，并按照燃放说明，安全、文明燃放烟花爆竹。
> 倡导使用安全、环保的烟花爆竹替代性产品。

[第 12 条 · 购买渠道与替代品倡导 · 查看 Lean 形式化](湖州市禁止销售燃放烟花爆竹规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 购买渠道与替代品倡导。购买须来自合法批发经营企业或合法零售经营点，不得购买非法销售的烟花爆竹。另倡导安全且环保的替代性产品。 -/
inductive PurchaseChannel where
  | lawfulWholesale | lawfulRetail | other
  deriving DecidableEq

def purchaseComplies (channel : PurchaseChannel) (illegallySold : Bool) : Bool :=
  (decide (channel = .lawfulWholesale) || decide (channel = .lawfulRetail)) && !illegallySold

def encouragedAlternative (safe environmentallyFriendly : Bool) : Bool :=
  safe && environmentallyFriendly

theorem illegalSaleDisqualifiesPurchase (channel : PurchaseChannel) :
    purchaseComplies channel true = false := by
  cases channel <;> decide

theorem alternativeConditions (safe environmentallyFriendly : Bool) :
    encouragedAlternative safe environmentallyFriendly = true ↔
      safe = true ∧ environmentallyFriendly = true := by
  cases safe <;> cases environmentallyFriendly <;> decide

example : purchaseComplies .lawfulRetail false = true := rfl
example : purchaseComplies .other false = false := rfl
example : encouragedAlternative true true = true := rfl
example : encouragedAlternative true false = false := rfl
```

</details>

> 第十四条　本规定第三条、第四条规定区域、地点范围内，从事餐饮、住宿、婚庆典礼、殡葬服务的单位和个人，应当告知服务对象禁止燃放烟花爆竹的规定，不得提供燃放烟花爆竹的有关服务。

[第 14 条 · 禁放范围内服务提供者义务 · 查看 Lean 形式化](湖州市禁止销售燃放烟花爆竹规定.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放范围内服务提供者义务。在第三条或第四条范围内从事餐饮、住宿、婚庆典礼或殡葬服务的单位和个人须告知服务对象禁放规定，且不得提供相关燃放服务。 -/
inductive ServiceKind where
  | food | lodging | wedding | funeral | other
  deriving DecidableEq

def serviceComplies (kind : ServiceKind) (inArticleThree inArticleFour notified providedDischarge : Bool) : Bool :=
  !(decide (kind ≠ .other) && (inArticleThree || inArticleFour)) ||
    (notified && !providedDischarge)

theorem coveredServiceDuties (kind : ServiceKind) (inArticleThree inArticleFour notified providedDischarge : Bool)
    (coveredKind : kind ≠ .other) (coveredPlace : (inArticleThree || inArticleFour) = true) :
    serviceComplies kind inArticleThree inArticleFour notified providedDischarge = true ↔
      notified = true ∧ providedDischarge = false := by
  simp [serviceComplies, coveredKind, coveredPlace]

example : serviceComplies .wedding false true true false = true := rfl
example : serviceComplies .food true false true true = false := rfl
```

</details>

### [湖州市绿色航运条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十九条　鼓励金融机构提供设备抵押贷款、股权质押贷款、融资租赁、融资担保等金融产品和服务，拓宽融资渠道，合理降低融资成本，支持绿色航运基础设施建设、产业发展。
> 鼓励保险业金融机构创新绿色智能船舶和船用充换电、加注设施等相关保险产品，合理设置保费和保额，支持绿色智能船舶推广应用。

[第 19 条 · 第二款列明的保险产品 · 查看 Lean 形式化](湖州市绿色航运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款列明的保险产品。以绿色智能船舶、船用充换电设施或船用加注设施及保险机构身份为条件 -/
def encouragesInsuranceInnovation (insurer greenShip chargingOrSwap bunkering : Bool) : Bool :=
  insurer && (greenShip || chargingOrSwap || bunkering)

theorem insuranceEncouragementConditions (insurer ship charging bunkering : Bool) :
    encouragesInsuranceInnovation insurer ship charging bunkering = true ↔
      insurer = true ∧ (ship = true ∨ charging = true ∨ bunkering = true) := by
  simp [encouragesInsuranceInnovation, or_assoc]

example : encouragesInsuranceInnovation true false true false = true := by decide
example : encouragesInsuranceInnovation false true true true = false := by decide
example : encouragesInsuranceInnovation true false false false = false := by decide
```

</details>

> 第二十五条　交通运输、生态环境、住房和城乡建设等部门应当对船舶水污染物交付、接收、转运和处置实施联合监管，定期开展联合检查。
> 交通运输主管部门依法负责船舶水污染物交付、接收的监督管理。
> 生态环境主管部门依法负责属于危险废物的船舶水污染物及其预处理产物在岸上转运、处置的监督管理。
> 住房和城乡建设主管部门依法负责船舶生活污水、生活垃圾在岸上转运、处置的监督管理。
> 公安机关会同有关部门实施绿色航运领域生态警务机制，在职责范围内依法查处船舶水污染物污染环境违法行为。

[第 25 条 · 第二款和第四款 · 查看 Lean 形式化](湖州市绿色航运条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款和第四款。区分船舶水污染物交付接收与船舶生活污水、生活垃圾在岸转运处置 -/
inductive PollutionStage where
  | delivery | receipt | transfer | disposal
inductive ShipWaste where
  | domesticSewage | domesticGarbage | other
inductive SupervisingDepartment where
  | transport | housing
  deriving DecidableEq

def supervisorForSelectedDuties (stage : PollutionStage) (waste : ShipWaste)
    (onshore : Bool) : Option SupervisingDepartment :=
  match stage with
  | .delivery | .receipt => some .transport
  | .transfer | .disposal =>
    match waste with
    | .domesticSewage | .domesticGarbage => if onshore then some .housing else none
    | .other => none

theorem domesticDisposalDependsOnShore (stage : PollutionStage) (waste : ShipWaste)
    (onshore : Bool) :
    supervisorForSelectedDuties stage waste onshore = some .housing ↔
      (stage = .transfer ∨ stage = .disposal) ∧
      (waste = .domesticSewage ∨ waste = .domesticGarbage) ∧ onshore = true := by
  cases stage <;> cases waste <;> cases onshore <;> simp [supervisorForSelectedDuties]

example : supervisorForSelectedDuties .transfer .domesticSewage true = some .housing := by decide
example : supervisorForSelectedDuties .disposal .domesticGarbage false = none := by decide
example : supervisorForSelectedDuties .receipt .domesticGarbage true = some .transport := by decide
```

</details>

> 第四十二条　军事船舶、体育运动船舶、渔业船舶的污染防治工作，按照国家有关规定执行。

[第 42 条 · 船舶污染防治国家规范的适用范围 · 查看 Lean 形式化](湖州市绿色航运条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 船舶污染防治国家规范的适用范围。军事、体育运动和渔业船舶的污染防治工作按照国家有关规定执行 -/
def nationalVesselPollutionRules (pollutionPreventionOrControl militaryVessel sportsVessel fishingVessel : Bool) : Bool :=
  pollutionPreventionOrControl && (militaryVessel || sportsVessel || fishingVessel)

theorem nationalVesselPollutionRulesBoundary :
    nationalVesselPollutionRules true true true true = true ∧ nationalVesselPollutionRules false true true true = false := by decide

example : nationalVesselPollutionRules true true true true = true := by decide
example : nationalVesselPollutionRules false true true true = false := by decide
```

</details>

### [湖州市绿色金融促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29)

索引公布日 2021-10-14，施行日 2022-01-01。

> 第十一条　市、区县人民政府应当支持绿色企业在资本市场上市融资,对企业上市募集资金投资建设的绿色项目,在土地、能源等要素供给方面给予重点支持。

[第 11 条 · 上市募资绿色项目的要素供给 · 查看 Lean 形式化](湖州市绿色金融促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上市募资绿色项目的要素供给。市、区县人民政府对使用上市所募资金投资建设的绿色项目给予土地、能源等要素供给重点支持。 -/
def prioritySupply (greenProject fundedByListingProceeds : Bool) : Bool :=
  greenProject && fundedByListingProceeds

theorem listedFundingSupportsGreenProject :
    prioritySupply true true = true := rfl

example : prioritySupply true false = false := rfl
example : prioritySupply false true = false := rfl
```

</details>

> 第二十条　经济和信息化部门应当加强工业碳排放评价管理,及时通过企业码综合服务平台公布"碳效码"等评价结果,并实现与绿色金融服务平台等信息共享。

[第 20 条 · 工业碳排放评价结果发布和共享 · 查看 Lean 形式化](湖州市绿色金融促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业碳排放评价结果发布和共享。经济和信息化部门及时通过企业码综合服务平台发布评价结果，并与绿色金融服务平台等共享。 -/
def evaluationDisclosure
    (publishedThroughEnterpriseCode publishedPromptly sharedWithGreenFinance : Bool) : Bool :=
  publishedThroughEnterpriseCode && publishedPromptly && sharedWithGreenFinance

theorem evaluationDisclosureIncludesSharing
    (publication timely shared : Bool)
    (h : evaluationDisclosure publication timely shared = true) : shared = true := by
  cases shared <;> simp_all [evaluationDisclosure]

example : evaluationDisclosure true true true = true := rfl
example : evaluationDisclosure true false true = false := rfl
example : evaluationDisclosure true true false = false := rfl
```

</details>

> 第四十一条　违反本条例规定的行为,法律、行政法规和省的地方性法规已有法律责任规定的,从其规定。

[第 41 条 · 已有上位法责任规定的适用 · 查看 Lean 形式化](湖州市绿色金融促进条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有上位法责任规定的适用。违反本条例，法律、行政法规或省地方性法规已有法律责任规定的，从其规定 -/
def liabilityDeference (violationOfThisRegulation nationalLawLiability administrativeRegulationLiability provincialRegulationLiability : Bool) : Bool :=
  violationOfThisRegulation && (nationalLawLiability || administrativeRegulationLiability || provincialRegulationLiability)

theorem liabilityDeferenceBoundary :
    liabilityDeference true true true true = true ∧ liabilityDeference false true true true = false := by decide

example : liabilityDeference true true true true = true := by decide
example : liabilityDeference false true true true = false := by decide
```

</details>

### [湖州市美丽乡村建设条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第六条　村民委员会协助、配合乡（镇）人民政府、街道办事处开展美丽乡村建设工作，依法办理本村的公共事务和公益事业，保障村民的知情权、参与权、表达权、监督权。
> 村民应当依法和按照村规民约履行义务，共享本村的美丽乡村建设成果。

[第 6 条 · 村民委员会保障村民权利 · 查看 Lean 形式化](湖州市美丽乡村建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会保障村民权利。知情、参与、表达、监督四项均纳入保障 -/
def protectsVillageRights (informed participation expression oversight : Bool) : Bool :=
  informed && participation && expression && oversight

theorem missingOversightFails (informed participation expression : Bool) :
    protectsVillageRights informed participation expression false = false := by
  simp [protectsVillageRights]

example : protectsVillageRights true true true true = true := by decide
example : protectsVillageRights true false true true = false := by decide
```

</details>

> 第四十一条　支持村民委员会建立道德激励约束制度，倡导文明行为，引导村民移风易俗。
> 村民委员会应当利用文化礼堂、村史馆等载体，开展身边好人、新时代新农民等文明评比活动，发挥新乡贤作用，弘扬优良家训、家规和家风，教育和引导村民践行社会主义核心价值观。

[第 41 条 · 村民委员会文明评比活动 · 查看 Lean 形式化](湖州市美丽乡村建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民委员会文明评比活动。利用文化礼堂、村史馆等载体开展文明评比 -/
inductive AssessmentVenue where
  | culturalHall | villageHistoryHall | otherSuitable | unavailable

def holdsCivicAssessment (venue : AssessmentVenue) (holdsAssessment : Bool) : Bool :=
  match venue with
  | .unavailable => false
  | _ => holdsAssessment

theorem villageHistoryHallSupportsAssessment :
    holdsCivicAssessment .villageHistoryHall true = true := rfl

example : holdsCivicAssessment .otherSuitable true = true := by decide
example : holdsCivicAssessment .culturalHall false = false := by decide
```

</details>

### [湖州市车辆停放管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f)

索引公布日 2023-10-26，施行日 2024-01-01。

> 第十六条　公安机关交通管理部门、综合行政执法部门会同建设部门，在确保道路畅通和安全的情况下，可以结合城市道路交通运行状况和停车需求，按照各自职责设置和撤除道路停车泊位。
> 停车供求矛盾突出的片区，其周边城市道路具备时段性停车条件的，可以设置限时停车泊位或者限时停车区域。
> 限时停车泊位、限时停车区域应当设置交通标志、标线或者标识，明确停车时段、范围等内容。

[第 16 条 · 道路限时停车泊位和限时停车区域设置 · 查看 Lean 形式化](湖州市车辆停放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路限时停车泊位和限时停车区域设置。停车供求矛盾突出的片区，周边城市道路具备时段性停车条件时，可以设置限时停车泊位或区域；设置后应以交通标志、标线或者标识明确停车时段、范围等 -/
def compliantTimedParking (substantialShortage supportsTimedParking hasSign hasLine hasMarker
    hoursClear areaClear : Bool) : Bool :=
  substantialShortage && supportsTimedParking &&
    (hasSign || hasLine || hasMarker) && hoursClear && areaClear

theorem markingCannotReplaceHours (sign line marker areaClear : Bool) :
    compliantTimedParking true true sign line marker false areaClear = false := by
  simp [compliantTimedParking]

example : compliantTimedParking true true false true false true true = true := by decide
example : compliantTimedParking true true false false false true true = false := by decide
example : compliantTimedParking true false true false false true true = false := by decide
```

</details>

> 第二十五条　住宅小区业主大会可以在管理规约中对车辆停放管理进行约定，明确对车辆违约停放的劝导、处理等措施。
> 未成立业主大会的住宅小区，可以由村（居）民委员会组织业主依法共同决定车辆停放管理有关事项。
> 住宅小区内停放机动车，应当遵守管理规约，不得妨碍共有道路通行，不得堵塞他人车库门，不得占用、损坏绿地，不得占用、堵塞消防车通道。

[第 25 条 · 住宅小区停车管理事项的决定途径 · 查看 Lean 形式化](湖州市车辆停放管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区停车管理事项的决定途径。业主大会可以在管理规约中约定，未成立业主大会时，村（居）民委员会可以组织业主依法共同决定 -/
inductive ParkingDecisionRoute where
  | managementCovenant
  | jointOwnersDecision
  deriving DecidableEq

def availableParkingRoute (assemblyEstablished : Bool) : ParkingDecisionRoute :=
  if assemblyEstablished then .managementCovenant else .jointOwnersDecision

theorem ownersAssemblyChangesAvailableRoute (assemblyEstablished : Bool) :
    availableParkingRoute assemblyEstablished = .jointOwnersDecision ↔
      assemblyEstablished = false := by
  cases assemblyEstablished <;> simp [availableParkingRoute]

example : availableParkingRoute true = .managementCovenant := by decide
example : availableParkingRoute true ≠ .jointOwnersDecision := by decide
example : availableParkingRoute false = .jointOwnersDecision := by decide
```

</details>

### [湖州市青年入乡发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe)

索引公布日 2026-04-01，施行日 2026-05-20。

> 第十一条　市、区县人民政府应当动态更新科技创新供给、需求等清单。
> 支持青年科技人才领衔或者参与重大科技任务、关键核心技术攻关，推动创新链、产业链、供应链的重要技术、设备和产品实现突破。支持青年利用智算中心、行业云平台、新型实验室体系等科技基础设施，开展科技研究、开发和应用。
> 支持青年创办科技服务主体，开发科技服务产品，为企业和社会提供研究开发、技术转移、检验检测认证、创业孵化等专业科技服务和综合科技服务。

[第 11 条 · 第一款所列科技创新清单动态更新 · 查看 Lean 形式化](湖州市青年入乡发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款所列科技创新清单动态更新。检查所列供给和需求清单是否均安排动态更新 -/
def listedUpdatesCovered (supply demand : Bool) : Bool := supply && demand

theorem updatesCoverSupplyAndDemand (supply demand : Bool) :
    listedUpdatesCovered supply demand = true ↔ supply = true ∧ demand = true := by
  cases supply <;> cases demand <;> decide

example : listedUpdatesCovered true true = true := by decide
example : listedUpdatesCovered true false = false := by decide
```

</details>

> 第十六条　本市推进教育科技人才一体改革和人才评价体系改革。
> 市、区县人民政府应当深化高等院校、科研院所、职业学校和企业之间的青年人才“双进双融双聘”机制，实施卓越工程师培育工程，组建现代化产学研联盟，共建创新创业基地、联合实验室、科创平台，支持青年开展基础研究、原始创新、应用开发、成果转化等全链条创新创业。
> 市、区县人民政府应当探索单独报送、单独标准、单独评审机制，赋予创新型企业更大人才认定自主权。

[第 16 条 · 第三款所列人才认定机制探索 · 查看 Lean 形式化](湖州市青年入乡发展促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款所列人才认定机制探索。分别检查探索是否涵盖单独报送、单独标准和单独评审 -/
def explorationCovered (reporting standards review : Bool) : Bool :=
  reporting && standards && review

theorem explorationCoversThreeMechanisms (reporting standards review : Bool) :
    explorationCovered reporting standards review = true ↔
    reporting = true ∧ standards = true ∧ review = true := by
  cases reporting <;> cases standards <;> cases review <;> decide

example : explorationCovered true true true = true := by decide
example : explorationCovered true false true = false := by decide
```

</details>

### [湖州市预防和化解矛盾纠纷条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523)

索引公布日 2021-06-08，施行日 2021-07-01。

> 第二十六条　对与行政管理活动密切相关的民事纠纷，行政机关可以根据当事人的申请依法作出行政裁决。
> 行政裁决机关在行政裁决过程中可以依法先行调解，调解不成的，应当作出行政裁决，并且告知当事人救济途径。

[第 26 条 · 第一款 · 查看 Lean 形式化](湖州市预防和化解矛盾纠纷条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。行政机关根据当事人申请对与行政管理活动密切相关的民事纠纷依法作出行政裁决 -/
def adjudicationAvailable (civil closelyRelated application legalConditions : Bool) : Bool :=
  civil && closelyRelated && application && legalConditions

theorem unrelatedDisputeExcluded (civil application legalConditions : Bool) :
    adjudicationAvailable civil false application legalConditions = false := by
  simp [adjudicationAvailable]

example : adjudicationAvailable true true true true = true := by decide
example : adjudicationAvailable true false true true = false := by decide
```

</details>

> 第四十一条　各级人民政府及有关部门违反本条例第十五条规定造成决策严重失误，或者依法应当及时作出决策而久拖不决，造成重大损失、恶劣影响的，应当倒查责任，实行终身责任追究，对其主要负责人、负有责任的其他领导人员和直接责任人员依法追究责任。

[第 41 条 · 久拖不决分支 · 查看 Lean 形式化](湖州市预防和化解矛盾纠纷条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 久拖不决分支。在负有依法及时决策义务时久拖不决，并且造成重大损失和恶劣影响，触发该分支的责任倒查 -/
def reviewForDelayedDecision (owedTimelyDecision prolongedDelay causedMajorLoss
    causedAdverseImpact : Bool) : Bool :=
  owedTimelyDecision && prolongedDelay && causedMajorLoss && causedAdverseImpact

theorem delayWithoutMajorLossInsufficient
    (owedTimelyDecision prolongedDelay causedAdverseImpact : Bool) :
    reviewForDelayedDecision owedTimelyDecision prolongedDelay false causedAdverseImpact =
      false := by
  simp [reviewForDelayedDecision]

example : reviewForDelayedDecision true true true true = true := by decide
example : reviewForDelayedDecision true true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [湖州市乡村旅游促进条例](原文/湖州市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 各级职责](条文补录701.lean#L27) · [第 8 条 · 各级职责](条文补录701.lean#L40) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 10 条 · 各级职责](条文补录701.lean#L53) · [第 11 条 · 义务](行为规范001.lean#L51) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L55) · [第 14 条 · 并列四项任务](条文补录1101.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L59) · [第 16 条 · 会同办理](条文补录1201.lean#L13) · [第 17 条 · 并列三项任务](条文补录1101.lean#L26) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 义务](行为规范001.lean#L63) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 21 条 · 各级职责](条文补录701.lean#L66) · [第 22 条 · 义务](行为规范001.lean#L67) · [第 23 条 · 各级职责](条文补录701.lean#L79) · [第 24 条 · 各级职责](条文补录701.lean#L92) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 26 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 28 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 29 条 · 条件义务](条文补录401.lean#L15) · [第 30 条 · 各级职责](条文补录701.lean#L118) · [31](湖州市乡村旅游促进条例.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L71) · [第 33 条 · 任一情形](条文补录001.lean#L14) · [第 34 条 · 何时开始施行](条文补录001.lean#L31) |
| [湖州市乡镇街道行政规范性文件备案审查规定](原文/湖州市乡镇街道行政规范性文件备案审查规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b) | 15 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 日数余量](条文补录001.lean#L44) · [第 5 条 · 期限余量](数值规则.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L28) · [7](湖州市乡镇街道行政规范性文件备案审查规定.lean#L11) · [第 8 条 · 支持事项](条文补录1501.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L62) · [第 10 条 · 日数余量](条文补录001.lean#L78) · [第 11 条 · 及时办理](条文补录1201.lean#L26) · [第 12 条 · 逐年办理](条文补录1201.lean#L39) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [14](湖州市乡镇街道行政规范性文件备案审查规定.lean#L33) · [第 15 条 · 何时开始施行](条文补录001.lean#L93) |
| [湖州市养犬管理规定](原文/湖州市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61) | 18 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](湖州市养犬管理规定.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [5](湖州市养犬管理规定.lean#L34) · [第 6 条 · 分句条件义务](条文补录601.lean#L14) · [第 7 条 · 日数余量](条文补录001.lean#L106) · [第 8 条 · 罚款区间](条文补录001.lean#L120) · [第 9 条 · 罚款区间](条文补录001.lean#L143) · [第 10 条 · 罚款区间](条文补录001.lean#L159) · [第 11 条 · 罚款区间](条文补录001.lean#L177) · [第 12 条 · 罚款区间](条文补录001.lean#L196) · [第 13 条 · 罚款区间](条文补录001.lean#L219) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 17 条 · 期限余量](数值规则.lean#L27) · [第 18 条 · 何时开始施行](条文补录001.lean#L236) |
| [湖州市农贸市场管理条例](原文/湖州市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L78) · [第 7 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 8 条 · 规定要求核对](条文补录1401.lean#L13) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 14 条 · 阶段禁止](条文补录501.lean#L15) · [第 15 条 · 数量下限](条文补录101.lean#L13) · [第 16 条 · 鼓励事项](条文补录1501.lean#L26) · [第 17 条 · 提前量](条文补录101.lean#L31) · [18](湖州市农贸市场管理条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 并列四项任务](条文补录1101.lean#L65) · [23](湖州市农贸市场管理条例.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L82) · [第 25 条 · 义务](行为规范001.lean#L86) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 28 条 · 责任转致核对](条文补录3301.lean#L12) · [第 29 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 30 条 · 罚款区间](数值规则.lean#L41) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 32 条 · 何时开始施行](条文补录001.lean#L249) |
| [湖州市制定地方性法规条例](原文/湖州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L93) · [第 6 条 · 条件义务](条文补录401.lean#L54) · [第 7 条 · 条件义务](条文补录401.lean#L67) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L80) · [第 12 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 13 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L26) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L44) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L93) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [28](湖州市制定地方性法规条例.lean#L11) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L40) · [30](湖州市制定地方性法规条例.lean#L27) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 32 条 · 派员职责核对](条文补录2801.lean#L39) · [第 33 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 34 条 · 数量下限](条文补录101.lean#L57) · [第 35 条 · 报告报送要求](条文补录2401.lean#L11) · [第 36 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 39 条 · 过半数](条文补录101.lean#L70) · [第 40 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 42 条 · 可选办理方式](条文补录3101.lean#L54) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 阶段义务](条文补录501.lean#L28) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 46 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 48 条 · 期限余量](数值规则.lean#L54) · [第 49 条 · 清单义务适用](条文补录2001.lean#L13) · [第 50 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 51 条 · 条件义务](条文补录401.lean#L119) · [第 52 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 53 条 · 主体许可行为](条文补录901.lean#L25) · [第 54 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L97) · [第 56 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 57 条 · 过半数](条文补录101.lean#L85) · [第 58 条 · 何时开始施行](条文补录14202.lean#L14) |
| [湖州市大气污染防治规定](原文/湖州市大气污染防治规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L64) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L123) · [第 7 条 · 普遍义务](条文补录701.lean#L196) · [第 8 条 · 义务](行为规范001.lean#L127) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 10 条 · 并列两项任务](条文补录1101.lean#L78) · [第 11 条 · 并列四项任务](条文补录1101.lean#L91) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 罚款区间](条文补录001.lean#L323) · [第 14 条 · 罚款区间](数值规则.lean#L82) · [15](湖州市大气污染防治规定.lean#L11) · [第 16 条 · 分句条件禁止](条文补录601.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L131) · [第 18 条 · 罚款区间](条文补录001.lean#L338) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 21 条 · 罚款区间](条文补录001.lean#L355) · [第 22 条 · 义务](行为规范001.lean#L135) · [23](湖州市大气污染防治规定.lean#L28) · [第 24 条 · 办理程度核对](条文补录2501.lean#L52) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 26 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L139) · [第 28 条 · 何时开始施行](条文补录14202.lean#L31) |
| [湖州市太湖溇港世界灌溉工程遗产保护条例](原文/湖州市太湖溇港世界灌溉工程遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8a5400249a1) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L80) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L150) · [第 7 条 · 义务](行为规范001.lean#L154) · [第 8 条 · 义务](行为规范001.lean#L158) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L162) · [第 13 条 · 禁止行为](条文补录001.lean#L371) · [14](湖州市太湖溇港世界灌溉工程遗产保护条例.lean#L11) · [第 15 条 · 会同职责核对](条文补录2801.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L166) · [第 17 条 · 义务](行为规范001.lean#L170) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [20](湖州市太湖溇港世界灌溉工程遗产保护条例.lean#L24) · [第 21 条 · 罚款区间](数值规则.lean#L96) · [第 22 条 · 任一情形](条文补录001.lean#L388) · [第 23 条 · 责任转致核对](条文补录3301.lean#L26) · [第 24 条 · 何时开始施行](条文补录001.lean#L404) |
| [湖州市客运出租汽车管理条例](原文/湖州市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L177) · [7](湖州市客运出租汽车管理条例.lean#L41) · [第 8 条 · 条件义务](条文补录401.lean#L145) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 数量上限](条文补录101.lean#L102) · [第 11 条 · 任一情形](条文补录001.lean#L417) · [第 12 条 · 全部条件](条文补录001.lean#L435) · [第 13 条 · 全部条件](条文补录001.lean#L454) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 列举情形之一](条文补录301.lean#L119) · [第 16 条 · 全部条件](条文补录001.lean#L473) · [第 17 条 · 完整前件与指定办理分支](条文补录13201.lean#L28) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 分项义务](条文补录301.lean#L141) · [第 20 条 · 分项义务](条文补录301.lean#L164) · [第 21 条 · 分项义务](条文补录301.lean#L186) · [第 22 条 · 分项义务](条文补录301.lean#L208) · [第 23 条 · 分项义务](条文补录301.lean#L236) · [第 24 条 · 并列义务](条文补录401.lean#L171) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 29 条 · 阶段义务](条文补录501.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L181) · [第 31 条 · 机构身份与职责记录](条文补录14801.lean#L10) · [第 32 条 · 义务](行为规范001.lean#L185) · [第 33 条 · 义务](行为规范001.lean#L189) · [34](湖州市客运出租汽车管理条例.lean#L15) · [第 35 条 · 责任转致核对](条文补录3301.lean#L40) · [第 36 条 · 罚款区间](条文补录001.lean#L491) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L504) · [第 39 条 · 罚款区间](条文补录001.lean#L520) · [第 40 条 · 罚款区间](条文补录001.lean#L533) · [第 41 条 · 何时开始施行](条文补录001.lean#L550) |
| [湖州市居家养老服务条例](原文/湖州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L259) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L284) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 6 条 · 分项义务](条文补录301.lean#L308) · [7](湖州市居家养老服务条例.lean#L11) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 9 条 · 义务](行为规范001.lean#L196) · [第 10 条 · 鼓励事项](条文补录1501.lean#L82) · [第 11 条 · 会同办理](条文补录1201.lean#L65) · [第 12 条 · 支持事项](条文补录1501.lean#L96) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 鼓励事项](条文补录1501.lean#L110) · [第 15 条 · 工作日数余量](条文补录001.lean#L563) · [第 16 条 · 标准规范核对](条文补录1401.lean#L78) · [第 17 条 · 条件义务](条文补录401.lean#L184) · [第 18 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 19 条 · 义务](行为规范001.lean#L200) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L204) · [第 22 条 · 条件义务](条文补录401.lean#L197) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 24 条 · 会同办理](条文补录1201.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L208) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 27 条 · 并列两项任务](条文补录1101.lean#L104) · [28](湖州市居家养老服务条例.lean#L69) · [第 29 条 · 会同办理](条文补录1201.lean#L91) · [第 30 条 · 义务](行为规范001.lean#L212) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L77) · [32](湖州市居家养老服务条例.lean#L35) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 34 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 35 条 · 并列两项任务](条文补录1101.lean#L117) · [第 36 条 · 义务](行为规范001.lean#L216) · [第 37 条 · 义务](行为规范001.lean#L220) · [第 38 条 · 并列两项任务](条文补录1101.lean#L130) · [第 39 条 · 并列义务](条文补录401.lean#L210) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 42 条 · 罚款区间](条文补录001.lean#L577) · [第 43 条 · 罚款区间](数值规则.lean#L111) · [第 44 条 · 何时开始施行](条文补录001.lean#L591) |
| [湖州市市容和环境卫生管理条例](原文/湖州市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 并列两项任务](条文补录1101.lean#L143) · [第 5 条 · 并列四项任务](条文补录1101.lean#L156) · [第 6 条 · 义务与禁止](条文补录601.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L227) · [8](湖州市市容和环境卫生管理条例.lean#L11) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 罚款区间](条文补录001.lean#L604) · [第 11 条 · 义务](行为规范001.lean#L231) · [第 12 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [13](湖州市市容和环境卫生管理条例.lean#L27) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 15 条 · 罚款区间](条文补录001.lean#L624) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 17 条 · 罚款区间](条文补录001.lean#L638) · [第 18 条 · 并列公开核对](条文补录2301.lean#L26) · [第 19 条 · 罚款区间](条文补录001.lean#L653) · [第 20 条 · 义务](行为规范001.lean#L235) · [第 21 条 · 罚款区间](条文补录001.lean#L669) · [第 22 条 · 罚款区间](条文补录001.lean#L684) · [第 23 条 · 罚款区间](条文补录001.lean#L702) · [第 24 条 · 文件送达要求](条文补录2401.lean#L24) · [第 25 条 · 罚款区间](条文补录001.lean#L716) · [第 26 条 · 罚款区间](数值规则.lean#L124) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 29 条 · 罚款上限](条文补录101.lean#L116) · [第 30 条 · 罚款区间](条文补录001.lean#L730) · [第 31 条 · 罚款区间](条文补录001.lean#L745) · [第 32 条 · 罚款区间](条文补录001.lean#L761) · [第 33 条 · 义务](行为规范001.lean#L239) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 35 条 · 义务与禁止](条文补录601.lean#L79) · [第 36 条 · 义务](行为规范001.lean#L243) · [第 37 条 · 义务](行为规范001.lean#L247) · [第 38 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 40 条 · 何时开始施行](条文补录14202.lean#L45) |
| [湖州市文明行为促进条例](原文/湖州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L344) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L222) · [第 7 条 · 办理程度核对](条文补录2501.lean#L65) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 13 条 · 及时办理](条文补录1201.lean#L104) · [第 14 条 · 提前量](条文补录101.lean#L136) · [15](湖州市文明行为促进条例.lean#L11) · [第 16 条 · 阶段禁止](条文补录501.lean#L67) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L124) · [第 23 条 · 制定文件](条文补录1601.lean#L129) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 26 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 28 条 · 责任转致核对](条文补录3301.lean#L68) · [第 29 条 · 罚款区间](条文补录001.lean#L779) · [第 30 条 · 责令事项核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L793) · [第 32 条 · 罚款区间](数值规则.lean#L138) · [第 33 条 · 罚款区间](条文补录001.lean#L807) · [第 34 条 · 罚款区间](条文补录001.lean#L822) · [第 35 条 · 罚款区间](条文补录001.lean#L836) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L13) · [37](湖州市文明行为促进条例.lean#L28) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 39 条 · 何时开始施行](条文补录14202.lean#L62) |
| [湖州市智能网联车辆产业创新发展条例](原文/湖州市智能网联车辆产业创新发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L360) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L254) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L258) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 义务](行为规范001.lean#L262) · [第 10 条 · 并列四项任务](条文补录1101.lean#L182) · [第 11 条 · 义务](行为规范001.lean#L266) · [第 12 条 · 指导职责核对](条文补录2801.lean#L91) · [第 13 条 · 义务](行为规范001.lean#L270) · [14](湖州市智能网联车辆产业创新发展条例.lean#L11) · [第 15 条 · 会同办理](条文补录1201.lean#L117) · [第 16 条 · 义务](行为规范001.lean#L274) · [第 17 条 · 工作措施与目标分列核对](条文补录14803.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L278) · [第 19 条 · 义务](行为规范001.lean#L282) · [第 20 条 · 加强工作](条文补录1701.lean#L12) · [第 21 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 22 条 · 分句条件义务](条文补录601.lean#L92) · [第 23 条 · 并列四项任务](条文补录1101.lean#L195) · [第 24 条 · 及时办理](条文补录1201.lean#L130) · [第 25 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L223) · [第 27 条 · 义务](行为规范001.lean#L286) · [第 28 条 · 并列三项任务](条文补录1101.lean#L208) · [第 29 条 · 支持事项](条文补录1501.lean#L138) · [第 30 条 · 条件义务](条文补录401.lean#L236) · [31](湖州市智能网联车辆产业创新发展条例.lean#L31) · [第 32 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [33](施行日期.lean#L1) |
| [湖州市桑基鱼塘系统保护规定](原文/湖州市桑基鱼塘系统保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L293) · [第 8 条 · 义务](行为规范001.lean#L297) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 11 条 · 义务](行为规范001.lean#L301) · [第 12 条 · 义务](行为规范001.lean#L305) · [第 13 条 · 义务](行为规范001.lean#L309) · [第 14 条 · 规划方案核对](条文补录1401.lean#L91) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 禁止行为](条文补录001.lean#L850) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L181) · [18](湖州市桑基鱼塘系统保护规定.lean#L11) · [第 19 条 · 并列两项任务](条文补录1101.lean#L221) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [21](湖州市桑基鱼塘系统保护规定.lean#L52) · [第 22 条 · 罚款区间](数值规则.lean#L151) · [第 23 条 · 何时开始施行](条文补录001.lean#L868) |
| [湖州市法治乡村建设条例](原文/湖州市法治乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f) | 41 | [1](湖州市法治乡村建设条例.lean#L54) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [8](湖州市法治乡村建设条例.lean#L11) · [第 9 条 · 指导职责核对](条文补录2801.lean#L104) · [第 10 条 · 办理程度核对](条文补录2501.lean#L78) · [第 11 条 · 组织职责核对](条文补录2801.lean#L117) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L881) · [15](湖州市法治乡村建设条例.lean#L26) · [第 16 条 · 支持事项](条文补录1501.lean#L166) · [第 17 条 · 乡镇和街道职责](条文补录701.lean#L235) · [第 18 条 · 义务与禁止](条文补录601.lean#L118) · [第 19 条 · 义务](行为规范001.lean#L316) · [第 20 条 · 各级职责](条文补录701.lean#L248) · [第 21 条 · 并列三项任务](条文补录1101.lean#L234) · [第 22 条 · 并列三项任务](条文补录1101.lean#L247) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L261) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L287) · [第 26 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 27 条 · 义务](行为规范001.lean#L320) · [第 28 条 · 条件义务](条文补录401.lean#L249) · [第 29 条 · 各级职责](条文补录701.lean#L300) · [第 30 条 · 义务](行为规范001.lean#L324) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L313) · [第 32 条 · 乡镇和街道职责](条文补录701.lean#L326) · [第 33 条 · 乡镇和街道职责](条文补录701.lean#L339) · [第 34 条 · 乡镇和街道职责](条文补录701.lean#L352) · [第 35 条 · 两项禁止](条文补录601.lean#L131) · [第 36 条 · 禁止](行为规范001.lean#L328) · [第 37 条 · 责任转致核对](条文补录3301.lean#L82) · [第 38 条 · 罚款区间](条文补录001.lean#L897) · [第 39 条 · 罚款上限](条文补录101.lean#L147) · [第 40 条 · 罚款区间](数值规则.lean#L167) · [第 41 条 · 何时开始施行](条文补录001.lean#L910) |
| [湖州市湖笔保护和发展条例](原文/湖州市湖笔保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L365) · [第 5 条 · 职责分工事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L335) · [第 7 条 · 义务](行为规范001.lean#L339) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 10 条 · 会同办理](条文补录1201.lean#L169) · [第 11 条 · 并列义务](条文补录401.lean#L262) · [第 12 条 · 制定编制主体](条文补录2201.lean#L25) · [13](湖州市湖笔保护和发展条例.lean#L11) · [第 14 条 · 清单义务适用](条文补录2001.lean#L55) · [第 15 条 · 义务](行为规范001.lean#L343) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 17 条 · 义务](行为规范001.lean#L347) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 19 条 · 义务](行为规范001.lean#L351) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 21 条 · 支持事项](条文补录1501.lean#L180) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 23 条 · 义务](行为规范001.lean#L355) · [第 24 条 · 义务](行为规范001.lean#L359) · [第 25 条 · 鼓励事项](条文补录1501.lean#L194) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [27](湖州市湖笔保护和发展条例.lean#L43) · [第 28 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 29 条 · 责任转致核对](条文补录3301.lean#L96) · [第 30 条 · 罚款区间](数值规则.lean#L180) · [第 31 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 32 条 · 何时开始施行](条文补录14202.lean#L76) |
| [湖州市物业管理条例](原文/湖州市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a) | 54 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 村居委员会职责](条文补录701.lean#L378) · [第 7 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L366) · [第 9 条 · 条件义务](条文补录401.lean#L275) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 同一记录办理事项核对](条文补录14201.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L923) · [第 13 条 · 清单职责适用](条文补录2001.lean#L69) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L395) · [第 17 条 · 义务](行为规范001.lean#L370) · [第 18 条 · 禁止行为](条文补录001.lean#L939) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 20 条 · 期限余量](数值规则.lean#L193) · [21](湖州市物业管理条例.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L959) · [第 23 条 · 条件义务](条文补录401.lean#L288) · [第 24 条 · 条件许可行为](条文补录901.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L374) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 27 条 · 条件义务](条文补录401.lean#L301) · [第 28 条 · 及时办理](条文补录1201.lean#L182) · [第 29 条 · 日数余量](条文补录001.lean#L975) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 数量下限](条文补录101.lean#L158) · [第 32 条 · 义务](行为规范001.lean#L378) · [第 33 条 · 义务](行为规范001.lean#L382) · [第 34 条 · 组织活动](条文补录1701.lean#L25) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 36 条 · 制定文件](条文补录1601.lean#L181) · [第 37 条 · 指导职责核对](条文补录2801.lean#L143) · [第 38 条 · 分句条件义务](条文补录601.lean#L144) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 40 条 · 加强工作](条文补录1701.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L386) · [第 42 条 · 分句条件义务](条文补录601.lean#L157) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [44](湖州市物业管理条例.lean#L34) · [第 45 条 · 条件义务](条文补录401.lean#L314) · [第 46 条 · 条件义务](条文补录401.lean#L327) · [第 47 条 · 责任转致核对](条文补录3301.lean#L110) · [第 48 条 · 罚款区间](条文补录001.lean#L990) · [第 49 条 · 罚款区间](条文补录001.lean#L1003) · [第 50 条 · 罚款区间](条文补录001.lean#L1016) · [第 51 条 · 罚款区间](条文补录001.lean#L1029) · [第 52 条 · 罚款区间](条文补录001.lean#L1042) · [第 53 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 54 条 · 何时开始施行](条文补录14202.lean#L90) |
| [湖州市生态文明典范城市建设促进条例](原文/湖州市生态文明典范城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177) | 78 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L421) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L391) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 8 条 · 鼓励事项](条文补录1501.lean#L222) · [9](湖州市生态文明典范城市建设促进条例.lean#L67) · [第 10 条 · 制定文件](条文补录1601.lean#L207) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L156) · [12](湖州市生态文明典范城市建设促进条例.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 16 条 · 并列四项任务](条文补录1101.lean#L273) · [第 17 条 · 并列两项任务](条文补录1101.lean#L286) · [第 18 条 · 并列两项任务](条文补录1101.lean#L299) · [第 19 条 · 义务](行为规范001.lean#L393) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 22 条 · 义务](行为规范001.lean#L397) · [第 23 条 · 并列两项任务](条文补录1101.lean#L312) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 义务](行为规范001.lean#L401) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 并列三项任务](条文补录1101.lean#L325) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 31 条 · 各级职责](条文补录701.lean#L404) · [第 32 条 · 周期办理](条文补录1201.lean#L195) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 35 条 · 并列两项任务](条文补录1101.lean#L338) · [第 36 条 · 并列两项任务](条文补录1101.lean#L351) · [第 37 条 · 各级职责](条文补录701.lean#L417) · [第 38 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 39 条 · 各级职责](条文补录701.lean#L430) · [第 40 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 41 条 · 健全或完善事项](条文补录1601.lean#L220) · [第 42 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 43 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 44 条 · 会同办理](条文补录1201.lean#L208) · [第 45 条 · 并列措施记录核对](条文补录11101.lean#L29) · [第 46 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 47 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 48 条 · 推动职责核对](条文补录2801.lean#L169) · [第 49 条 · 义务](行为规范001.lean#L405) · [第 50 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 51 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 52 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 55 条 · 义务](行为规范001.lean#L409) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 57 条 · 义务](行为规范001.lean#L413) · [第 58 条 · 组织开展活动](条文补录1701.lean#L64) · [第 59 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 60 条 · 并列四项任务](条文补录1101.lean#L364) · [第 61 条 · 义务](行为规范001.lean#L417) · [第 62 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 63 条 · 推进职责核对](条文补录2801.lean#L182) · [第 64 条 · 义务](行为规范001.lean#L421) · [65](湖州市生态文明典范城市建设促进条例.lean#L31) · [第 66 条 · 鼓励事项](条文补录1501.lean#L236) · [第 67 条 · 义务](行为规范001.lean#L425) · [第 68 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 69 条 · 义务](行为规范001.lean#L429) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 71 条 · 各级职责](条文补录701.lean#L443) · [第 72 条 · 义务](行为规范001.lean#L433) · [第 73 条 · 推进职责核对](条文补录2801.lean#L195) · [第 74 条 · 并列两项任务](条文补录1101.lean#L377) · [第 75 条 · 责任转致核对](条文补录3301.lean#L124) · [第 76 条 · 罚款区间](数值规则.lean#L213) · [第 77 条 · 任一情形](条文补录001.lean#L1055) · [第 78 条 · 何时开始施行](条文补录14202.lean#L104) |
| [湖州市电梯使用安全条例](原文/湖州市电梯使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L438) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 并列两项任务](条文补录1101.lean#L390) · [第 6 条 · 义务](行为规范001.lean#L440) · [第 7 条 · 鼓励事项](条文补录1501.lean#L250) · [第 8 条 · 标准规范核对](条文补录1401.lean#L104) · [第 9 条 · 分句条件禁止](条文补录601.lean#L183) · [10](湖州市电梯使用安全条例.lean#L11) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 12 条 · 数量下限](条文补录101.lean#L178) · [第 13 条 · 条件义务](条文补录401.lean#L340) · [第 14 条 · 分项禁止](条文补录301.lean#L456) · [第 15 条 · 条件禁止](条文补录401.lean#L353) · [第 16 条 · 列举情形之一](条文补录301.lean#L480) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 18 条 · 数量下限](条文补录101.lean#L199) · [第 19 条 · 日数余量](条文补录001.lean#L1073) · [第 20 条 · 禁止](行为规范001.lean#L444) · [第 21 条 · 义务](行为规范001.lean#L448) · [22](湖州市电梯使用安全条例.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L452) · [第 24 条 · 义务](行为规范001.lean#L456) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 26 条 · 罚款区间](数值规则.lean#L226) · [第 27 条 · 罚款区间](条文补录001.lean#L1087) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 任一情形](条文补录001.lean#L1103) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 31 条 · 法律法规转致](条文补录1001.lean#L26) · [第 32 条 · 何时开始施行](条文补录14202.lean#L118) |
| [湖州市禁止销售燃放烟花爆竹规定](原文/湖州市禁止销售燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28cf124160) | 24 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L501) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [4](湖州市禁止销售燃放烟花爆竹规定.lean#L54) · [5](湖州市禁止销售燃放烟花爆竹规定.lean#L11) · [第 6 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [8](湖州市禁止销售燃放烟花爆竹规定.lean#L28) · [第 9 条 · 条件义务](条文补录401.lean#L366) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L217) · [12](湖州市禁止销售燃放烟花爆竹规定.lean#L96) · [第 13 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [14](湖州市禁止销售燃放烟花爆竹规定.lean#L126) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 罚款区间](条文补录001.lean#L1119) · [第 17 条 · 罚款区间](条文补录001.lean#L1132) · [第 18 条 · 罚款区间](条文补录001.lean#L1145) · [第 19 条 · 罚款区间](条文补录001.lean#L1158) · [第 20 条 · 罚款区间](数值规则.lean#L239) · [第 21 条 · 罚款区间](条文补录001.lean#L1171) · [第 22 条 · 任一情形](条文补录001.lean#L1184) · [第 23 条 · 法律法规转致](条文补录1001.lean#L39) · [第 24 条 · 何时开始施行](条文补录14401.lean#L14) |
| [湖州市绿色航运条例](原文/湖州市绿色航运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L517) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L456) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 6 条 · 义务](行为规范001.lean#L463) · [第 7 条 · 义务](行为规范001.lean#L467) · [第 8 条 · 并列两项任务](条文补录1101.lean#L403) · [第 9 条 · 义务](行为规范001.lean#L471) · [第 10 条 · 会同办理](条文补录1201.lean#L221) · [第 11 条 · 义务](行为规范001.lean#L475) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 13 条 · 并列三项任务](条文补录1101.lean#L416) · [第 14 条 · 义务](行为规范001.lean#L479) · [第 15 条 · 义务](行为规范001.lean#L483) · [第 16 条 · 并列三项任务](条文补录1101.lean#L429) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 18 条 · 并列行为核对](条文补录2301.lean#L40) · [19](湖州市绿色航运条例.lean#L11) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 并列两项任务](条文补录1101.lean#L442) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L234) · [第 23 条 · 并列行为核对](条文补录2301.lean#L54) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L142) · [25](湖州市绿色航运条例.lean#L29) · [第 26 条 · 禁止](行为规范001.lean#L487) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 28 条 · 并列义务](条文补录401.lean#L379) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L491) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 34 条 · 推进职责核对](条文补录2801.lean#L208) · [第 35 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 37 条 · 责任转致核对](条文补录3301.lean#L138) · [第 38 条 · 责令事项核对](条文补录2601.lean#L40) · [第 39 条 · 罚款区间](数值规则.lean#L252) · [第 40 条 · 罚款区间](条文补录001.lean#L1201) · [第 41 条 · 罚款区间](条文补录001.lean#L1214) · [42](湖州市绿色航运条例.lean#L76) · [第 43 条 · 何时开始施行](条文补录14202.lean#L135) |
| [湖州市绿色金融促进条例](原文/湖州市绿色金融促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0b4bf271d29) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 9 条 · 主体许可行为](条文补录901.lean#L51) · [第 10 条 · 支持事项](条文补录1501.lean#L264) · [11](湖州市绿色金融促进条例.lean#L11) · [第 12 条 · 主体许可行为](条文补录901.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L498) · [第 14 条 · 支持事项](条文补录1501.lean#L278) · [第 15 条 · 主体许可行为](条文补录901.lean#L77) · [第 16 条 · 鼓励事项](条文补录1501.lean#L292) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L502) · [第 19 条 · 义务](行为规范001.lean#L506) · [20](湖州市绿色金融促进条例.lean#L25) · [第 21 条 · 鼓励事项](条文补录1501.lean#L306) · [第 22 条 · 鼓励事项](条文补录1501.lean#L320) · [第 23 条 · 各级职责](条文补录701.lean#L469) · [第 24 条 · 鼓励事项](条文补录1501.lean#L334) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 27 条 · 义务](行为规范001.lean#L510) · [第 28 条 · 义务](行为规范001.lean#L514) · [第 29 条 · 支持事项](条文补录1501.lean#L348) · [第 30 条 · 义务](行为规范001.lean#L518) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 32 条 · 义务](行为规范001.lean#L522) · [第 33 条 · 义务](行为规范001.lean#L526) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 36 条 · 加强工作](条文补录1701.lean#L103) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 38 条 · 鼓励事项](条文补录1501.lean#L362) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [41](湖州市绿色金融促进条例.lean#L53) · [第 42 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 43 条 · 罚款区间](数值规则.lean#L265) · [第 44 条 · 及时办理](条文补录1201.lean#L247) · [第 45 条 · 何时开始施行](条文补录001.lean#L1227) |
| [湖州市美丽乡村建设条例](原文/湖州市美丽乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L138) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 并列三项任务](条文补录1101.lean#L455) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L155) · [6](湖州市美丽乡村建设条例.lean#L11) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L533) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 并列两项任务](条文补录1101.lean#L468) · [第 11 条 · 加强工作](条文补录1701.lean#L116) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L482) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L495) · [第 14 条 · 条件义务](条文补录401.lean#L392) · [第 15 条 · 义务](行为规范001.lean#L537) · [第 16 条 · 禁止](行为规范001.lean#L541) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 18 条 · 义务](行为规范001.lean#L545) · [第 19 条 · 并列三项任务](条文补录1101.lean#L481) · [第 20 条 · 及时办理](条文补录1201.lean#L260) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 乡镇和街道职责](条文补录701.lean#L508) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 24 条 · 周期办理](条文补录1201.lean#L273) · [第 25 条 · 义务](行为规范001.lean#L549) · [第 26 条 · 义务](行为规范001.lean#L553) · [第 27 条 · 普遍禁止](条文补录701.lean#L521) · [第 28 条 · 鼓励事项](条文补录1501.lean#L376) · [第 29 条 · 并列三项任务](条文补录1101.lean#L494) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 31 条 · 鼓励事项](条文补录1501.lean#L390) · [第 32 条 · 义务](行为规范001.lean#L557) · [第 33 条 · 各级职责](条文补录701.lean#L534) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L404) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 36 条 · 义务](行为规范001.lean#L561) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L418) · [第 38 条 · 义务](行为规范001.lean#L565) · [第 39 条 · 乡镇和街道职责](条文补录701.lean#L547) · [第 40 条 · 鼓励事项](条文补录1501.lean#L432) · [41](湖州市美丽乡村建设条例.lean#L27) · [第 42 条 · 义务](行为规范001.lean#L569) · [第 43 条 · 并列两项任务](条文补录1101.lean#L507) · [第 44 条 · 责任转致核对](条文补录3301.lean#L152) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 46 条 · 罚款区间](数值规则.lean#L278) · [第 47 条 · 何时开始施行](条文补录14202.lean#L149) |
| [湖州市车辆停放管理条例](原文/湖州市车辆停放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域边界与适用事项比对](条文补录14804.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L560) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 组织及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 8 条 · 并列四项任务](条文补录1101.lean#L520) · [第 9 条 · 义务](行为规范001.lean#L576) · [第 10 条 · 义务](行为规范001.lean#L580) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 13 条 · 支持事项](条文补录1501.lean#L446) · [第 14 条 · 同句分段核对义务与禁止](条文补录14802.lean#L12) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [16](湖州市车辆停放管理条例.lean#L11) · [第 17 条 · 任一情形](条文补录001.lean#L1240) · [第 18 条 · 禁止](行为规范001.lean#L584) · [第 19 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 20 条 · 及时办理](条文补录1201.lean#L286) · [第 21 条 · 数量下限](条文补录101.lean#L228) · [第 22 条 · 分句条件义务](条文补录601.lean#L209) · [第 23 条 · 列举情形之一](条文补录301.lean#L534) · [第 24 条 · 数量上限](条文补录101.lean#L247) · [25](湖州市车辆停放管理条例.lean#L31) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 29 条 · 鼓励事项](条文补录1501.lean#L460) · [第 30 条 · 义务](行为规范001.lean#L588) · [第 31 条 · 鼓励事项](条文补录1501.lean#L474) · [第 32 条 · 支持事项](条文补录1501.lean#L488) · [第 33 条 · 责任转致核对](条文补录3301.lean#L166) · [第 34 条 · 罚款区间](条文补录001.lean#L1260) · [第 35 条 · 罚款区间](数值规则.lean#L291) · [第 36 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 37 条 · 何时开始施行](条文补录001.lean#L1274) |
| [湖州市青年入乡发展促进条例](原文/湖州市青年入乡发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe) | 33 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 法律法规转致](条文补录1001.lean#L52) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 5 条 · 并列义务](条文补录401.lean#L405) · [第 6 条 · 职责分工事项](条文补录801.lean#L221) · [第 7 条 · 并列两项任务](条文补录1101.lean#L533) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 9 条 · 各级职责](条文补录701.lean#L573) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [11](湖州市青年入乡发展促进条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L595) · [第 13 条 · 义务](行为规范001.lean#L599) · [第 14 条 · 各级职责](条文补录701.lean#L586) · [第 15 条 · 各级职责](条文补录701.lean#L599) · [16](湖州市青年入乡发展促进条例.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L603) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L612) · [第 19 条 · 会同办理](条文补录1201.lean#L312) · [第 20 条 · 并列五项任务](条文补录1101.lean#L546) · [第 21 条 · 分项义务](条文补录301.lean#L555) · [第 22 条 · 会同办理](条文补录1201.lean#L325) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 24 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 25 条 · 及时办理](条文补录1201.lean#L338) · [第 26 条 · 各级职责](条文补录701.lean#L625) · [第 27 条 · 义务](行为规范001.lean#L607) · [第 28 条 · 并列四项任务](条文补录1101.lean#L559) · [第 29 条 · 并列三项任务](条文补录1101.lean#L572) · [第 30 条 · 义务](行为规范001.lean#L611) · [第 31 条 · 各级职责](条文补录701.lean#L638) · [第 32 条 · 并列四项任务](条文补录1101.lean#L585) · [第 33 条 · 何时开始施行](条文补录001.lean#L1287) |
| [湖州市预防和化解矛盾纠纷条例](原文/湖州市预防和化解矛盾纠纷条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L579) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 5 条 · 村居委员会职责](条文补录701.lean#L651) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 10 条 · 办理程度核对](条文补录2501.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 各级职责](条文补录701.lean#L664) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 阶段义务](条文补录501.lean#L106) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 义务](行为规范001.lean#L28) · [第 19 条 · 条件义务](条文补录401.lean#L418) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 21 条 · 义务](行为规范001.lean#L32) · [第 22 条 · 各级职责](条文补录701.lean#L677) · [第 23 条 · 引导职责核对](条文补录2801.lean#L247) · [第 24 条 · 义务](行为规范001.lean#L36) · [第 25 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [26](湖州市预防和化解矛盾纠纷条例.lean#L11) · [第 27 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [第 29 条 · 及时办理](条文补录1201.lean#L351) · [第 30 条 · 分项义务](条文补录301.lean#L595) · [第 31 条 · 条件许可行为](条文补录901.lean#L90) · [第 32 条 · 义务](行为规范001.lean#L40) · [第 33 条 · 义务](行为规范001.lean#L44) · [第 34 条 · 条件义务](条文补录401.lean#L444) · [第 35 条 · 直接负责事项](条文补录801.lean#L236) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 39 条 · 责任转致核对](条文补录3301.lean#L180) · [第 40 条 · 列举行为择一核对](条文补录4201.lean#L39) · [41](湖州市预防和化解矛盾纠纷条例.lean#L27) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 44 条 · 何时开始施行](条文补录14202.lean#L163) |
| [湖州市城乡社区体育健身设施管理规定](原文/湖州市城乡社区体育健身设施管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 周期办理](条文补录1201.lean#L52) · [第 7 条 · 规划方案核对](条文补录1401.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L132) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 11 条 · 日数余量](条文补录001.lean#L262) · [第 12 条 · 义务](行为规范001.lean#L104) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 工作日数余量](条文补录001.lean#L281) · [第 15 条 · 义务](行为规范001.lean#L108) · [第 16 条 · 义务](行为规范001.lean#L112) · [第 17 条 · 义务](行为规范001.lean#L116) · [第 18 条 · 罚款区间](数值规则.lean#L67) · [第 19 条 · 任一情形](条文补录001.lean#L295) · [第 20 条 · 何时开始施行](条文补录001.lean#L310) |

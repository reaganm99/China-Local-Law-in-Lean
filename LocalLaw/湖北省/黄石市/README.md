# 黄石市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 623 / 623 个可计条号，其中 608 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [黄石市停车场建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b)

索引公布日 2026-08-18，施行日 2026-11-01。

> 第十六条　城市道路规划红线外与建筑物外缘之间的开放式区域，需要设置停车位，属于业主共有的，经业主依法共同决定后，由业主委员会或者其委托的物业服务企业向城市管理主管部门提出申请，符合要求的，由城市管理主管部门会同公安机关交通管理、房地产行政等部门设置；非业主所有的，由城市管理主管部门会同公安机关交通管理、自然资源等部门，在充分听取相邻各方的意见后设置，必要时城市管理主管部门应当组织召开听证会。

[第 16 条 · 业主共有开放式区域的申请 · 查看 Lean 形式化](黄石市停车场建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主共有开放式区域的申请。道路规划红线外与建筑外缘之间的共有开放式区域确需设置停车位时，由业主依法共同决定后，业委会或其委托的物业服务企业申请。 -/
def sharedAreaApplicationEligible
    (sharedOpenAreaNeedsParking ownersDecided committee authorizedPropertyService : Bool) : Bool :=
  sharedOpenAreaNeedsParking && ownersDecided && (committee || authorizedPropertyService)

theorem sharedAreaApplicationNeedsOwnersDecision (committee authorized : Bool) :
    sharedAreaApplicationEligible true false committee authorized = false := rfl

example : sharedAreaApplicationEligible true true false true = true := rfl
example : sharedAreaApplicationEligible true true false false = false := rfl
```

</details>

> 第三十三条　违反本条例第二十七条第六项规定，持续占用免费道路停车泊位超过四十八小时，机动车驾驶人不在现场或者虽在现场但拒绝驶离，妨碍其他车辆或者行人通行的，由公安机关交通管理部门责令改正；拒不改正的，处以100元罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。

[第 33 条 · 责令改正及固定罚款 · 查看 Lean 形式化](黄石市停车场建设管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令改正及固定罚款。持续占用免费道路停车泊位超过四十八小时，驾驶人不在现场或拒绝驶离，且妨碍通行的，责令改正。拒不改正的，罚款一百元。 -/
def freeRoadParkingCorrection
    (hours : Nat) (freeRoadSpace driverPresent refusesToLeave obstructsPassage : Bool) : Bool :=
  freeRoadSpace && decide (hours > 48) && (!driverPresent || refusesToLeave) && obstructsPassage

def freeRoadParkingFine (correctionRequired refusesToCorrect : Bool) : Nat :=
  if correctionRequired && refusesToCorrect then 100 else 0

theorem exactly48HoursDoesNotTriggerFine :
    freeRoadParkingFine (freeRoadParkingCorrection 48 true false false true) true = 0 := rfl

example : freeRoadParkingFine (freeRoadParkingCorrection 49 true false false true) true = 100 := rfl
example : freeRoadParkingFine (freeRoadParkingCorrection 49 true true false true) true = 0 := rfl
example : freeRoadParkingFine (freeRoadParkingCorrection 49 true true true true) false = 0 := rfl
```

</details>

> 第三十四条　违反本条例第二十八条规定，妨碍机动车停放或者通行的，由公安机关交通管理部门或者城市管理主管部门、房地产行政主管部门依照各自管理权限，责令限期改正；逾期不改正的，处以200元以上1千元以下罚款，并予以清除或者拆除。

[第 34 条 · 逾期不改的罚款幅度 · 查看 Lean 形式化](黄石市停车场建设管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 逾期不改的罚款幅度。违反第二十八条并妨碍机动车停放或者通行，逾期不改正的，处二百元至一千元罚款。 -/
def obstructionFinePermitted
    (article28Violation obstructsParking obstructsPassage missedCorrectionDeadline : Bool)
    (amount : Nat) : Bool :=
  article28Violation && (obstructsParking || obstructsPassage) && missedCorrectionDeadline &&
    decide (200 ≤ amount ∧ amount ≤ 1000)

theorem obstructionFineIncludesEndpoints :
    obstructionFinePermitted true false true true 200 = true ∧
    obstructionFinePermitted true false true true 1000 = true := ⟨rfl, rfl⟩

example : obstructionFinePermitted true true false true 500 = true := rfl
example : obstructionFinePermitted true true false true 199 = false := rfl
example : obstructionFinePermitted true true false false 500 = false := rfl
```

</details>

> 第三十六条　本条例自2026年11月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [黄石市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9)

2022年10月26日黄石市人大常委会通过，2022年11月25日湖北省人大常委会批准，2022年12月28日公布，2023年3月1日施行。

> 第二十一条　携犬出户，应当遵守下列规定：
> （一）由完全民事行为能力人牵领，为犬只佩戴犬只识别牌，束长度不超过1.5米的犬链（绳）；遇到行人、车辆，提前收紧犬链（绳），主动避让；

[第 21 条 · 第一款第（一）项（节选） · 查看 Lean 形式化](黄石市养犬管理条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«黄石市».«养犬管理»

/- 假定属于条例适用范围的一般携犬出户。以毫米表示犬链（绳）长度，
   输入为实际使用的犬链（绳）。本模型只检验第二十一条第一款第（一）项。 -/
def meetsFirstItem (lengthMillimeters : Nat)
    (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) : Bool :=
  handlerHasFullCivilCapacity && wearingTag && decide (lengthMillimeters ≤ 1500) &&
    meetsEncounterDuties

/- meetsEncounterDuties 表示未遇行人、车辆，或已提前收紧犬链（绳）并主动避让。 -/
theorem leashAtLimit (handlerHasFullCivilCapacity wearingTag meetsEncounterDuties : Bool) :
    meetsFirstItem 1500 handlerHasFullCivilCapacity wearingTag meetsEncounterDuties =
      (handlerHasFullCivilCapacity && wearingTag && meetsEncounterDuties) := by
  simp [meetsFirstItem]

example : meetsFirstItem 1501 true true true = false := by decide
example : meetsFirstItem 1500 true true true = true := by decide
example : meetsFirstItem 1500 true true false = false := by decide
```

</details>

### [黄石市工业遗产保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe)

索引公布日 2016-09-20。

> 第九条　市人民政府设立工业遗产保护专家委员会（以下简称专家委员会）。专家委员会由文物、工业、历史、文化、科技、规划、建筑、旅游和法律等方面的专业人士组成，为市、县（市、区）人民政府普查和认定工业遗产等有关事项提供咨询意见。

[第 9 条 · 专家委员会咨询事项 · 查看 Lean 形式化](黄石市工业遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会咨询事项。模型把政府工业遗产普查、认定列为明确载明的咨询事项。 -/
inductive AdvisingGovernment where
  | municipal | countyOrDistrict | township

def listedConsultation (government : AdvisingGovernment) (survey recognition : Bool) : Bool :=
  match government with
  | .municipal | .countyOrDistrict => survey || recognition
  | .township => false

theorem county_recognition_is_advised :
    listedConsultation .countyOrDistrict false true = true := rfl

example : listedConsultation .municipal true false = true := rfl
example : listedConsultation .township true true = false := rfl
```

</details>

> 第十条　市文物行政主管部门负责制订工业遗产普查和认定的具体办法，并组织实施。

[第 10 条 · 普查及认定办法的制定和实施 · 查看 Lean 形式化](黄石市工业遗产保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普查及认定办法的制定和实施。市文物行政主管部门的职责同时包括制定具体办法和组织实施。 -/
inductive MeasureTask where
  | formulate | organizeImplementation
  deriving DecidableEq

def measureTasks (isMunicipalRelicsAuthority : Bool) : List MeasureTask :=
  if isMunicipalRelicsAuthority then [.formulate, .organizeImplementation] else []

theorem city_authority_organizes_implementation :
    MeasureTask.organizeImplementation ∈ measureTasks true := by decide

example : MeasureTask.formulate ∈ measureTasks true := by decide
example : MeasureTask.formulate ∉ measureTasks false := by decide
```

</details>

> 第十三条　工业遗存所有权人、使用人以及其他单位和个人，可以向文物行政主管部门申报或者推荐工业遗产。

[第 13 条 · 申报或推荐的接收机关 · 查看 Lean 形式化](黄石市工业遗产保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报或推荐的接收机关。所有权人、使用人以及其他单位和个人可向文物行政主管部门申报或推荐。 -/
inductive HeritageApplicant where
  | owner | user | otherOrganization | otherPerson
  deriving DecidableEq

def submissionEligible (applicant : Option HeritageApplicant) (toRelicsAuthority : Bool) :
    Bool :=
  applicant.isSome && toRelicsAuthority

theorem other_person_may_recommend :
    submissionEligible (some .otherPerson) true = true := rfl

example : submissionEligible (some .owner) true = true := rfl
example : submissionEligible (some .user) false = false := rfl
```

</details>

> 第二十一条　工业遗产保护单位保护范围内不得实施与保护工作无关的建设工程或者爆破、钻探、挖掘等作业，不得葬坟、修墓或者立碑。
> 因特殊情况需要进行建设工程或者爆破、钻探、挖掘等作业的，应当保证工业遗产保护单位的安全，并经核定公布该工业遗产保护单位的人民政府批准。其中，县（市、区）人民政府公布的工业遗产保护单位，在批准前应当征得市文物行政主管部门同意。

[第 21 条 · 保护范围内特殊建设工程的批准程序 · 查看 Lean 形式化](黄石市工业遗产保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内特殊建设工程的批准程序。模型仅覆盖特殊情况建设工程，检查安全保障、核定公布机关批准，以及县级公布时事先取得市文物主管部门同意。 -/
def specialConstructionRequirements
    (special safety publisherApproved countyPublished priorMunicipalConsent : Bool) : Bool :=
  special && safety && publisherApproved && (!countyPublished || priorMunicipalConsent)

theorem county_project_requires_prior_consent (special safety publisherApproved : Bool) :
    specialConstructionRequirements special safety publisherApproved true false = false := by
  simp [specialConstructionRequirements]

example : specialConstructionRequirements true true true true true = true := rfl
example : specialConstructionRequirements true true true true false = false := rfl
```

</details>

### [黄石市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　市容和环境卫生工作遵循统一领导、属地管理、分区负责、社会参与的原则。

[第 3 条 · 市容和环境卫生工作原则 · 查看 Lean 形式化](黄石市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生工作原则。模型检查统一领导、属地管理、分区负责和社会参与是否均得到体现。 -/
def principlesMet (unified territorial zoned participation : Bool) : Bool :=
  unified && territorial && zoned && participation

theorem principles_need_participation (unified territorial zoned : Bool) :
    principlesMet unified territorial zoned false = false := by
  simp [principlesMet]

example : principlesMet true true true true = true := rfl
example : principlesMet true true true false = false := rfl
```

</details>

> 第七条　市、县（市、区）发展改革、教育、经济和信息化、公安、财政、自然资源、生态环境、城乡建设、交通运输、水行政、文化和旅游、卫生健康、市场监督管理、政务服务和大数据管理等部门按照各自职责，共同做好市容和环境卫生管理工作。

[第 7 条 · 列明部门协作 · 查看 Lean 形式化](黄石市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明部门协作。模型以市级或县（市、区）级的列明部门为对象，按本部门职责判定是否应协同管理。 -/
inductive ManagementLevel where
  | city | countyOrDistrict | township

def mustCooperate (level : ManagementLevel) (listed withinDuties : Bool) : Bool :=
  match level with
  | .city | .countyOrDistrict => listed && withinDuties
  | .township => false

theorem city_department_works_within_duties :
    mustCooperate .city true true = true := rfl

example : mustCooperate .countyOrDistrict true true = true := rfl
example : mustCooperate .city true false = false := rfl
```

</details>

> 第十三条　市容和环境卫生责任人对责任区内违反市容和环境卫生管理的行为，应当予以劝告、制止，并依据物业服务管理规约或者市容和环境卫生方面的公约等予以处理；对不听劝告、制止或者拒不接受处理的，及时向所在地街道办事处、乡镇人民政府或者城市管理部门报告。

[第 13 条 · 责任区违规行为报告程序 · 查看 Lean 形式化](黄石市市容和环境卫生管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区违规行为报告程序。在责任区内发生违规后，不听劝告、不服从制止或拒不接受处理任一情形触发及时报告。 -/
def reportRequired (violationInZone ignoresAdvice disregardsStop rejectsHandling : Bool) : Bool :=
  violationInZone && (ignoresAdvice || disregardsStop || rejectsHandling)

theorem rejected_handling_requires_report :
    reportRequired true false false true = true := rfl

example : reportRequired true true false false = true := rfl
example : reportRequired false true true true = false := rfl
```

</details>

> 第二十五条　城市管理、经济和信息化、公安、城乡建设、文化和旅游、市场监督管理等部门，应当依法履职、协调联动，对在公共场所、公共设施张贴、涂写、喷涂、刻画小广告以及在道路、公共场所散发小广告的行为进行整治，并依法查处违法行为。

[第 25 条 · 小广告整治范围 · 查看 Lean 形式化](黄石市市容和环境卫生管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小广告整治范围。模型区分张贴、涂写、喷涂、刻画和散发两类，并区分公共场所、公共设施和道路等地点。 -/
inductive AdLocation where
  | publicPlace | publicFacility | roadOnly | other

def smallAdWithinScope (distribution : Bool) (location : AdLocation) : Bool :=
  match location with
  | .publicPlace => true
  | .publicFacility => !distribution
  | .roadOnly => distribution
  | .other => false

theorem public_place_advertising_is_addressed (distribution : Bool) :
    smallAdWithinScope distribution .publicPlace = true := rfl

example : smallAdWithinScope true .roadOnly = true := rfl
example : smallAdWithinScope true .publicFacility = false := rfl
```

</details>

### [黄石市房屋安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十八条　房屋装修工程施工前，房屋所有权人或者实际使用人、管理人应当向物业服务企业或者其他物业管理人备案；没有实行物业管理的向业主委员会或者居（村）民委员会备案。
> 物业服务企业或者其他物业管理人、业主委员会或者居（村）民委员会应当将房屋装修的禁止行为等注意事项书面告知房屋所有权人或者实际使用人、管理人及其委托的装饰装修企业或者其他施工人员。

[第 18 条 · 第一款 · 查看 Lean 形式化](黄石市房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。房屋装修工程施工前备案。实行物业管理的向物业服务企业或者其他物业管理人备案。其余向业主委员会或者居（村）民委员会备案。 -/
inductive RenovationFilingRecipient where
  | propertyService | otherPropertyManager | ownersCommittee | residentsCommittee
  deriving DecidableEq

def renovationFilingComplies
    (beforeConstruction propertyManaged : Bool) (recipient : RenovationFilingRecipient) : Bool :=
  beforeConstruction && (if propertyManaged then
    decide (recipient = .propertyService ∨ recipient = .otherPropertyManager)
  else
    decide (recipient = .ownersCommittee ∨ recipient = .residentsCommittee))

theorem unmanagedOwnersCommitteeFiling :
    renovationFilingComplies true false .ownersCommittee = true := rfl

example : renovationFilingComplies true true .propertyService = true := rfl
example : renovationFilingComplies true true .residentsCommittee = false := rfl
example : renovationFilingComplies false false .ownersCommittee = false := rfl
```

</details>

> 第二十七条　房屋安全责任人是治理危险房屋的责任主体。相邻危险房屋的各房屋安全责任人，应当依法共同履行危险房屋的治理责任。

[第 27 条 · 第二句 · 查看 Lean 形式化](黄石市房屋安全管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。相邻危险房屋的各房屋安全责任人应依法共同治理。 -/
def jointRemediationRequired (adjacent firstDangerous secondDangerous : Bool) : Bool :=
  adjacent && firstDangerous && secondDangerous

theorem adjacentDangerousHousesTriggerJointDuty :
    jointRemediationRequired true true true = true := rfl

example : jointRemediationRequired true true true = true := rfl
example : jointRemediationRequired true true false = false := rfl
example : jointRemediationRequired false true true = false := rfl
```

</details>

### [黄石市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第九条　公民应当注重文明礼仪，自觉遵守下列规定：
> （一）衣着得体，不在公共场所袒胸赤膊；
> （二）不说脏话粗话，不在公共场所喧哗；
> （三）等候服务依次排队；
> （四）礼让和帮助老、弱、病、残、孕、幼；
> （五）在公共场所进行娱乐、健身等活动，应当遵守噪声污染防治有关规定，不得干扰他人正常生活；
> （六）不酗酒、闹酒；
> （七）不参与色情、赌博、涉毒、封建迷信等活动；
> （八）法律法规的其他规定。

[第 9 条 · 第五项 · 查看 Lean 形式化](黄石市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。在公共场所娱乐、健身等活动须遵守噪声污染防治规定且不得干扰他人正常生活。 -/
def activityNoiseComplies (publicActivity compliesWithNoiseRules disturbsNormalLife : Bool) : Bool :=
  !publicActivity || (compliesWithNoiseRules && !disturbsNormalLife)

theorem disruptionViolatesActivityRule (complies : Bool) :
    activityNoiseComplies true complies true = false := by
  cases complies <;> rfl

example : activityNoiseComplies true true false = true := rfl
example : activityNoiseComplies true false false = false := rfl
```

</details>

> 第十条　公民应当讲究公共卫生，自觉遵守下列规定：
> （一）不随地吐痰、便溺；
> （二）不乱扔生活垃圾，按规定分类投放；
> （三）不在禁止吸烟的公共场所吸烟，在非禁止吸烟场所吸烟时合理避开他人；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病外出时佩戴口罩；
> （五）不非法买卖、食用野生动物及其制品；
> （六）法律法规的其他规定。

[第 10 条 · 第三项 · 查看 Lean 形式化](黄石市文明行为促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。禁烟公共场所不得吸烟。在非禁烟场所吸烟须合理避开他人。 -/
def smokingRuleComplies (smokes prohibitedPublicLocation reasonablyAvoidsOthers : Bool) : Bool :=
  !smokes || (!prohibitedPublicLocation && reasonablyAvoidsOthers)

theorem avoidanceDoesNotPermitProhibitedSmoking (avoids : Bool) :
    smokingRuleComplies true true avoids = false := rfl

example : smokingRuleComplies true false true = true := rfl
example : smokingRuleComplies true false false = false := rfl
```

</details>

### [黄石市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0)

索引公布日 2023-12-29，施行日 2024-03-01。

> 第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。

[第 7 条 · 住宅单元意愿征询启动 · 查看 Lean 形式化](黄石市既有住宅加装电梯条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅单元意愿征询启动。以各住宅单元为单位，至少一户申请即可启动该单元征询。 -/
def canStartConsultation (applicationsFromUnit : Nat) : Bool :=
  1 ≤ applicationsFromUnit

theorem one_household_starts_consultation : canStartConsultation 1 = true := rfl

example : canStartConsultation 2 = true := rfl
example : canStartConsultation 0 = false := rfl
```

</details>

> 第二十二条　既有住宅加装电梯后，电梯产权由加装人共有。加装人作为建筑物区分所有权人对电梯享有共有和共同管理的权利，依法承担相应义务。

[第 22 条 · 加装人对电梯的产权及共同管理 · 查看 Lean 形式化](黄石市既有住宅加装电梯条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加装人对电梯的产权及共同管理。以既有住宅已完成加装为前提，模型列出加装人的共有、共同管理及依法承担相应义务三项效果。 -/
inductive ElevatorRelation where
  | coOwnership | jointManagement | correspondingDuties
  deriving DecidableEq

def installerRelations (completed : Bool) : List ElevatorRelation :=
  if completed then [.coOwnership, .jointManagement, .correspondingDuties] else []

theorem installer_has_joint_management :
    ElevatorRelation.jointManagement ∈ installerRelations true := by decide

example : ElevatorRelation.coOwnership ∈ installerRelations true := by decide
example : ElevatorRelation.coOwnership ∉ installerRelations false := by decide
```

</details>

> 第三十二条　阻挠、破坏既有住宅加装电梯施工等违反《中华人民共和国治安管理处罚法》的行为，由公安机关依法处理。

[第 32 条 · 违法阻挠或破坏施工的处理机关 · 查看 Lean 形式化](黄石市既有住宅加装电梯条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法阻挠或破坏施工的处理机关。模型对施工相关行为已符合条文列明的治安违法前提时，确定由公安机关依法处理。 -/
inductive HandlingAuthority where
  | police
  deriving DecidableEq

def handlingUnderArticle (relatedToElevatorWork violatesPublicOrderLaw : Bool) :
    Option HandlingAuthority :=
  if relatedToElevatorWork && violatesPublicOrderLaw then some .police else none

theorem qualifying_violation_goes_to_police :
    handlingUnderArticle true true = some .police := rfl

example : handlingUnderArticle true true ≠ none := by decide
example : handlingUnderArticle true false = none := rfl
```

</details>

### [黄石市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f)

索引公布日 2024-06-26，施行日 2024-09-01。

> 第三十三条　建设、设计、施工、监理、施工图审查机构等单位违反本条例的行为，按照相关规定记入本市建筑市场信用监管系统。

[第 33 条 · 条文所列及纳入相关规定的单位 · 查看 Lean 形式化](黄石市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条文所列及纳入相关规定的单位。单位违反本条例的行为，按照相关规定记入本市建筑市场信用监管系统。 -/
def triggersConstructionCreditRecording
    (coveredEntity violatesOrdinance applicableRules : Bool) : Bool :=
  coveredEntity && violatesOrdinance && applicableRules

theorem noOrdinanceViolationDoesNotTriggerRecording
    (coveredEntity applicableRules : Bool) :
    triggersConstructionCreditRecording coveredEntity false applicableRules = false := by
  simp [triggersConstructionCreditRecording]

example : triggersConstructionCreditRecording true true true = true := by decide
example : triggersConstructionCreditRecording true false true = false := by decide
```

</details>

### [黄石市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1)

索引公布日 2021-12-16，施行日 2022-03-01。

> 第十六条　公安机关交通管理部门免费办理电动自行车登记、号牌、行驶证，所需经费由市、县（市）财政予以保障。
> 公安机关交通管理部门在办理电动自行车登记上牌时，应当采取发放安全驾驶宣传资料、播放视频录像等方式，对申请人进行交通安全法律法规教育和安全知识教育。
> 公安机关交通管理部门应当采取增设登记办理点、简化办理程序、推行带牌销售等方式，为办理电动自行车登记提供便利。

[第 16 条 · 第一款 · 查看 Lean 形式化](黄石市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。办理登记、号牌和行驶证均免费。 -/
def freeRegistration (registration plate permit : Nat) : Bool :=
  registration == 0 && plate == 0 && permit == 0

theorem freeRegistrationCharges : freeRegistration 0 0 0 = true := rfl

example : freeRegistration 0 0 0 = true := rfl
example : freeRegistration 0 1 0 = false := rfl
```

</details>

> 第十九条　电动自行车上道路行驶，应当按照规定安装号牌，并保持清晰、完整，不得故意遮挡、污损，不得转借、涂改。
> 公安机关交通管理部门统一监制电动自行车号牌、行驶证，并可以运用智能信息化技术制作号牌、行驶证。

[第 19 条 · 第一款 · 查看 Lean 形式化](黄石市电动自行车管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。上道路行驶时，号牌须按规定安装、清晰、完整。 -/
def roadPlateCompliant (onRoad installed legible intact : Bool) : Bool :=
  !onRoad || (installed && legible && intact)

theorem roadPlateConditionsMet (onRoad : Bool) :
    roadPlateCompliant onRoad true true true = true := by
  cases onRoad <;> rfl

example : roadPlateCompliant true true true true = true := rfl
example : roadPlateCompliant true true false true = false := rfl
example : roadPlateCompliant false false false false = true := rfl
```

</details>

> 第三十七条　违反本条例规定，电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法减轻或者免除罚款处罚。

[第 37 条 · 罚款减免条件 · 查看 Lean 形式化](黄石市电动自行车管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款减免条件。违反条例的驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务，可依法减免罚款。 -/
def fineReliefEligible
    (driverViolation voluntary education trafficAssistance otherService : Bool) : Bool :=
  driverViolation && voluntary && (education || trafficAssistance || otherService)

theorem voluntaryTrafficAssistanceEligible (education otherService : Bool) :
    fineReliefEligible true true education true otherService = true := by
  cases education <;> rfl

example : fineReliefEligible true true false false true = true := rfl
example : fineReliefEligible true false true true true = false := rfl
```

</details>

### [黄石市矿山生态修复条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十八条　历史遗留废弃矿山的生态修复按项目实施管理，执行项目法人责任制、招投标制、工程监理制、质量验收和责任追究制等。

[第 18 条 · 历史遗留废弃矿山的生态修复 · 查看 Lean 形式化](黄石市矿山生态修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史遗留废弃矿山的生态修复。按项目管理，并执行条文列举的五项制度。 -/
def meetsListedRestorationRequirements
    (projectBased legalPerson tender supervision acceptance accountability : Bool) : Bool :=
  projectBased && legalPerson && tender && supervision && acceptance && accountability

theorem listedRestorationRequirementsIncludeAllSystems
    (projectBased legalPerson tender supervision acceptance accountability : Bool)
    (h : meetsListedRestorationRequirements
      projectBased legalPerson tender supervision acceptance accountability = true) :
    projectBased = true ∧ legalPerson = true ∧ tender = true ∧
      supervision = true ∧ acceptance = true ∧ accountability = true := by
  simpa [meetsListedRestorationRequirements, Bool.and_eq_true, and_assoc] using h

example : meetsListedRestorationRequirements true true true true true true = true := by decide
example : meetsListedRestorationRequirements true true true false true true = false := by decide
```

</details>

### [黄石市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第三条　本条例所称饮用水水源地（包括现有、备用和规划的饮用水水源地）是指本市行政区域内，通过输配水管网集中提供城乡生活用水的取水水域和相关的陆域。

[第 3 条 · 饮用水水源地定义 · 查看 Lean 形式化](黄石市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源地定义。模型检验市域、经管网集中提供城乡生活用水及取水水域或相关陆域三项条件。 -/
inductive SourceArea where
  | intakeWater | relatedLand | other

def isWaterSource (withinCity pipedCentralDailySupply : Bool) (area : SourceArea) : Bool :=
  withinCity && pipedCentralDailySupply && (match area with
    | .intakeWater | .relatedLand => true
    | .other => false)

theorem related_land_can_be_water_source :
    isWaterSource true true .relatedLand = true := rfl

example : isWaterSource true true .intakeWater = true := rfl
example : isWaterSource true false .relatedLand = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黄石市停车场建设管理条例](原文/黄石市停车场建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 层级履行核对](条文补录4701.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 义务](行为规范001.lean#L27) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 统筹推进职责核对](条文补录2801.lean#L78) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [16](黄石市停车场建设管理条例.lean#L11) · [第 17 条 · 标准规范核对](条文补录1401.lean#L26) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 义务](行为规范001.lean#L35) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 日数余量](条文补录001.lean#L53) · [第 23 条 · 适用语境与履行义务](条文补录14402.lean#L28) · [第 24 条 · 任一情形](条文补录001.lean#L68) · [第 25 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 26 条 · 分项义务](条文补录301.lean#L14) · [第 27 条 · 分项义务](条文补录301.lean#L36) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 32 条 · 限期指令核对](条文补录2601.lean#L12) · [33](黄石市停车场建设管理条例.lean#L26) · [34](黄石市停车场建设管理条例.lean#L45) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [36](施行日期.lean#L1) |
| [黄石市养犬管理条例](原文/黄石市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 7 条 · 开展活动](条文补录1701.lean#L12) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [第 9 条 · 单位及个人监督权核对](条文补录14803.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L169) · [第 11 条 · 日数余量](条文补录001.lean#L187) · [第 12 条 · 全部条件](条文补录001.lean#L202) · [第 13 条 · 全部条件](条文补录001.lean#L220) · [第 14 条 · 工作日数余量](条文补录001.lean#L239) · [第 15 条 · 日数余量](条文补录001.lean#L253) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 鼓励事项](条文补录1501.lean#L68) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 分项义务](条文补录301.lean#L97) · [21](黄石市养犬管理条例.lean#L9) · [第 22 条 · 条件义务](条文补录401.lean#L80) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 24 条 · 分项义务](条文补录301.lean#L118) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 工作日数余量](条文补录001.lean#L268) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 29 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [第 30 条 · 法律法规转致](条文补录1001.lean#L52) · [第 31 条 · 罚款区间](条文补录001.lean#L281) · [第 32 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 34 条 · 罚款区间](条文补录001.lean#L295) · [第 35 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 38 条 · 何时开始施行](条文补录001.lean#L309) |
| [黄石市工业遗产保护条例](原文/黄石市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 会同办理](条文补录1201.lean#L39) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 义务](行为规范001.lean#L131) · [9](黄石市工业遗产保护条例.lean#L11) · [10](黄石市工业遗产保护条例.lean#L30) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [13](黄石市工业遗产保护条例.lean#L48) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 16 条 · 可选行为记录](条文补录9901.lean#L31) · [第 17 条 · 并列义务](条文补录401.lean#L158) · [第 18 条 · 条件许可行为](条文补录901.lean#L64) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 20 条 · 禁止行为](条文补录001.lean#L408) · [21](黄石市工业遗产保护条例.lean#L67) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 鼓励事项](条文补录1501.lean#L96) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L430) · [第 31 条 · 罚款区间](条文补录001.lean#L444) · [第 32 条 · 罚款区间](数值规则.lean#L65) · [第 33 条 · 限期指令核对](条文补录2601.lean#L40) · [第 34 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 35 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 36 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 38 条 · 分句条件义务](条文补录601.lean#L118) · [第 39 条 · 何时开始施行](条文补录14201.lean#L45) |
| [黄石市市容和环境卫生管理条例](原文/黄石市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](黄石市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 5 条 · 分项义务](条文补录301.lean#L176) · [第 6 条 · 分项义务](条文补录301.lean#L198) · [7](黄石市市容和环境卫生管理条例.lean#L26) · [第 8 条 · 并列两项任务](条文补录1101.lean#L65) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 11 条 · 并列义务](条文补录401.lean#L171) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [13](黄石市市容和环境卫生管理条例.lean#L45) · [第 14 条 · 日数余量](条文补录001.lean#L459) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 规定要求核对](条文补录1401.lean#L104) · [第 20 条 · 分句条件义务](条文补录601.lean#L144) · [第 21 条 · 禁止](行为规范001.lean#L138) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [25](黄石市市容和环境卫生管理条例.lean#L59) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 27 条 · 并列义务](条文补录401.lean#L197) · [第 28 条 · 普遍义务](条文补录701.lean#L53) · [第 29 条 · 及时办理](条文补录1201.lean#L52) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 31 条 · 普遍禁止](条文补录701.lean#L66) · [第 32 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 33 条 · 禁止](行为规范001.lean#L142) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 35 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 36 条 · 分句条件义务](条文补录601.lean#L157) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 39 条 · 条件许可行为](条文补录901.lean#L77) · [第 40 条 · 两项禁止](条文补录601.lean#L170) · [第 41 条 · 法律法规转致](条文补录1001.lean#L143) · [第 42 条 · 罚款区间](数值规则.lean#L78) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L59) |
| [黄石市房屋安全管理条例](原文/黄石市房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L149) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列行为核对](条文补录2301.lean#L82) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 10 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L153) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 办理程度核对](条文补录2501.lean#L52) · [第 16 条 · 分项禁止](条文补录301.lean#L221) · [第 17 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [18](黄石市房屋安全管理条例.lean#L11) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 20 条 · 条件义务](条文补录401.lean#L210) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 22 条 · 层级履行核对](条文补录4701.lean#L58) · [第 23 条 · 列举情形之一](条文补录301.lean#L241) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 25 条 · 条件许可行为](条文补录901.lean#L90) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [27](黄石市房屋安全管理条例.lean#L35) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 29 条 · 数量上限](条文补录101.lean#L93) · [第 30 条 · 并列义务](条文补录401.lean#L223) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 32 条 · 可选办理方式](条文补录3101.lean#L96) · [第 33 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 34 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 36 条 · 及时办理](条文补录1201.lean#L65) · [第 37 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 38 条 · 并列三项任务](条文补录1101.lean#L117) · [第 39 条 · 立即办理](条文补录1201.lean#L78) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 41 条 · 法律法规转致](条文补录1001.lean#L182) · [第 42 条 · 罚款区间](条文补录001.lean#L473) · [第 43 条 · 罚款区间](条文补录001.lean#L486) · [第 44 条 · 罚款区间](条文补录001.lean#L499) · [第 45 条 · 罚款区间](条文补录001.lean#L513) · [第 46 条 · 罚款区间](条文补录001.lean#L526) · [第 47 条 · 罚款区间](数值规则.lean#L100) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 49 条 · 罚款区间](条文补录001.lean#L539) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 51 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L39) · [第 52 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 53 条 · 何时开始施行](条文补录14401.lean#L14) |
| [黄石市文明行为促进条例](原文/黄石市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L262) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L160) · [9](黄石市文明行为促进条例.lean#L11) · [10](黄石市文明行为促进条例.lean#L34) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L164) · [第 13 条 · 义务](行为规范001.lean#L168) · [第 14 条 · 义务](行为规范001.lean#L172) · [第 15 条 · 义务](行为规范001.lean#L176) · [第 16 条 · 义务](行为规范001.lean#L180) · [第 17 条 · 义务](行为规范001.lean#L184) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 19 条 · 鼓励事项](条文补录1501.lean#L110) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 21 条 · 按明文援引核对办理](条文补录14802.lean#L12) · [第 22 条 · 阶段义务](条文补录501.lean#L67) · [第 23 条 · 可选办理方式](条文补录3101.lean#L110) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 25 条 · 并列两项任务](条文补录1101.lean#L130) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 义务](行为规范001.lean#L188) · [第 28 条 · 义务](行为规范001.lean#L192) · [第 29 条 · 义务](行为规范001.lean#L196) · [第 30 条 · 义务](行为规范001.lean#L200) · [第 31 条 · 义务](行为规范001.lean#L204) · [第 32 条 · 义务](行为规范001.lean#L208) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 34 条 · 义务](行为规范001.lean#L212) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 36 条 · 条件许可行为](条文补录901.lean#L103) · [第 37 条 · 及时办理](条文补录1201.lean#L91) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 39 条 · 罚款区间](数值规则.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L552) · [第 41 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 43 条 · 何时开始施行](条文补录14401.lean#L28) |
| [黄石市既有住宅加装电梯条例](原文/黄石市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L279) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L88) · [7](黄石市既有住宅加装电梯条例.lean#L11) · [第 8 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 9 条 · 可选行为记录](条文补录9901.lean#L50) · [第 10 条 · 期限余量](数值规则.lean#L126) · [第 11 条 · 可选办理方式](条文补录3101.lean#L124) · [第 12 条 · 并列义务](条文补录401.lean#L236) · [第 13 条 · 数量下限](条文补录101.lean#L104) · [第 14 条 · 并列两项任务](条文补录1101.lean#L143) · [第 15 条 · 工作日数余量](条文补录001.lean#L566) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 18 条 · 规定要求核对](条文补录1401.lean#L117) · [第 19 条 · 并列两项任务](条文补录1101.lean#L156) · [第 20 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 21 条 · 条件禁止](条文补录401.lean#L249) · [22](黄石市既有住宅加装电梯条例.lean#L24) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 29 条 · 并列两项任务](条文补录1101.lean#L169) · [第 30 条 · 并列三项任务](条文补录1101.lean#L182) · [第 31 条 · 并列三项任务](条文补录1101.lean#L195) · [32](黄石市既有住宅加装电梯条例.lean#L42) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 34 条 · 法律法规转致](条文补录1001.lean#L234) · [第 35 条 · 何时开始施行](条文补录001.lean#L580) |
| [黄石市海绵城市建设管理条例](原文/黄石市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L296) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 8 条 · 可选办理方式](条文补录3101.lean#L138) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 10 条 · 会同办理](条文补录1201.lean#L104) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 13 条 · 义务](行为规范001.lean#L219) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L223) · [第 18 条 · 义务](行为规范001.lean#L227) · [第 19 条 · 义务](行为规范001.lean#L231) · [第 20 条 · 义务](行为规范001.lean#L235) · [第 21 条 · 义务](行为规范001.lean#L239) · [第 22 条 · 义务](行为规范001.lean#L243) · [第 23 条 · 条件禁止](条文补录401.lean#L262) · [第 24 条 · 义务](行为规范001.lean#L247) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 28 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 29 条 · 并列两项任务](条文补录1101.lean#L208) · [第 30 条 · 义务](行为规范001.lean#L251) · [第 31 条 · 并列两项任务](条文补录1101.lean#L221) · [第 32 条 · 义务](行为规范001.lean#L255) · [33](黄石市海绵城市建设管理条例.lean#L11) · [第 34 条 · 法律法规转致](条文补录1001.lean#L247) · [第 35 条 · 罚款区间](数值规则.lean#L140) · [第 36 条 · 罚款区间](条文补录001.lean#L593) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 38 条 · 何时开始施行](条文补录001.lean#L606) |
| [黄石市电动自行车管理条例](原文/黄石市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L313) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 7 条 · 标准规范核对](条文补录1401.lean#L130) · [第 8 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L262) · [第 10 条 · 鼓励事项](条文补录1501.lean#L166) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 13 条 · 期限余量](数值规则.lean#L153) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 15 条 · 分句条件禁止](条文补录601.lean#L248) · [16](黄石市电动自行车管理条例.lean#L11) · [第 17 条 · 条件义务](条文补录401.lean#L275) · [第 18 条 · 条件义务](条文补录401.lean#L288) · [19](黄石市电动自行车管理条例.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 21 条 · 分句条件义务](条文补录601.lean#L261) · [第 22 条 · 提前量](条文补录101.lean#L116) · [第 23 条 · 年满周岁](条文补录101.lean#L127) · [第 24 条 · 分项义务](条文补录301.lean#L330) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 27 条 · 分句条件义务](条文补录601.lean#L274) · [第 28 条 · 义务](行为规范001.lean#L266) · [第 29 条 · 分句条件义务](条文补录601.lean#L287) · [第 30 条 · 义务](行为规范001.lean#L270) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 34 条 · 罚款区间](条文补录001.lean#L619) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 36 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [37](黄石市电动自行车管理条例.lean#L43) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 39 条 · 何时开始施行](条文补录001.lean#L632) |
| [黄石市矿山生态修复条例](原文/黄石市矿山生态修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L353) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 鼓励事项](条文补录1501.lean#L180) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 12 条 · 分句条件义务](条文补录601.lean#L300) · [第 13 条 · 义务](行为规范001.lean#L277) · [第 14 条 · 义务](行为规范001.lean#L281) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L285) · [第 17 条 · 及时办理](条文补录1201.lean#L117) · [18](黄石市矿山生态修复条例.lean#L11) · [第 19 条 · 阶段义务](条文补录501.lean#L80) · [第 20 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 并列三项任务](条文补录1101.lean#L234) · [第 23 条 · 逐年办理](条文补录1201.lean#L130) · [第 24 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 27 条 · 会同办理](条文补录1201.lean#L143) · [第 28 条 · 法律法规转致](条文补录1001.lean#L286) · [第 29 条 · 罚款区间](条文补录001.lean#L645) · [第 30 条 · 罚款区间](数值规则.lean#L167) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 32 条 · 何时开始施行](条文补录14201.lean#L73) |
| [黄石市饮用水水源地保护条例](原文/黄石市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](黄石市饮用水水源地保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L143) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 组织开展活动](条文补录1701.lean#L38) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [第 9 条 · 办理管理主体](条文补录2201.lean#L38) · [第 10 条 · 会同办理](条文补录1201.lean#L156) · [第 11 条 · 层级履行核对](条文补录4701.lean#L118) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 13 条 · 依规办理核对](条文补录3801.lean#L26) · [第 14 条 · 公告发布主体](条文补录2201.lean#L51) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 16 条 · 普遍禁止](条文补录701.lean#L131) · [第 17 条 · 分项禁止](条文补录301.lean#L370) · [第 18 条 · 分项禁止](条文补录301.lean#L396) · [第 19 条 · 分项禁止](条文补录301.lean#L423) · [第 20 条 · 并列三项任务](条文补录1101.lean#L260) · [第 21 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L292) · [第 23 条 · 职责分工事项](条文补录801.lean#L116) · [第 24 条 · 分句条件义务](条文补录601.lean#L326) · [第 25 条 · 阶段义务](条文补录501.lean#L93) · [第 26 条 · 阶段义务](条文补录501.lean#L106) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 28 条 · 并列两项任务](条文补录1101.lean#L273) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 30 条 · 制定文件](条文补录1601.lean#L168) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 32 条 · 罚款区间](数值规则.lean#L180) · [第 33 条 · 罚款区间](条文补录001.lean#L658) · [第 34 条 · 罚款区间](条文补录001.lean#L674) · [第 35 条 · 罚款区间](条文补录001.lean#L692) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 37 条 · 何时开始施行](条文补录14201.lean#L87) |
| [黄石市人民代表大会及其常务委员会立法条例](原文/黄石市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 法律转致](条文补录1001.lean#L13) · [第 4 条 · 报告报送要求](条文补录2401.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 征求职责核对](条文补录2801.lean#L13) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 17 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L26) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 日数余量](条文补录001.lean#L14) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 31 条 · 派员职责核对](条文补录2801.lean#L39) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 报告报送要求](条文补录2401.lean#L24) · [第 37 条 · 数量下限](条文补录101.lean#L26) · [第 38 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 39 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 40 条 · 可选决策程序](条文补录3101.lean#L40) · [第 41 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 42 条 · 组织职责核对](条文补录2801.lean#L65) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 44 条 · 过半数](条文补录101.lean#L39) · [第 45 条 · 可选决策程序](条文补录3101.lean#L54) · [第 46 条 · 可选办理方式](条文补录3101.lean#L68) · [第 47 条 · 日数余量](条文补录001.lean#L27) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 50 条 · 决定审批主体](条文补录2201.lean#L12) · [第 51 条 · 日数余量](条文补录001.lean#L40) · [第 52 条 · 并列行为核对](条文补录2301.lean#L12) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 55 条 · 数量下限](条文补录101.lean#L53) · [第 56 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 57 条 · 并列行为核对](条文补录2301.lean#L26) · [第 58 条 · 条件义务](条文补录401.lean#L28) · [第 59 条 · 报告报送要求](条文补录2401.lean#L37) · [第 60 条 · 条件义务](条文补录401.lean#L41) · [第 61 条 · 期限余量](数值规则.lean#L11) · [第 62 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 63 条 · 义务](行为规范001.lean#L16) · [第 64 条 · 及时办理](条文补录1201.lean#L13) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黄石市公共交通条例](原文/黄石市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L58) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 可选办理方式](条文补录3101.lean#L82) · [第 13 条 · 义务](行为规范001.lean#L46) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 15 条 · 禁止](行为规范001.lean#L50) · [第 16 条 · 标准规范核对](条文补录1401.lean#L39) · [第 17 条 · 阶段义务](条文补录501.lean#L28) · [第 18 条 · 两项禁止](条文补录601.lean#L53) · [第 19 条 · 全部条件](条文补录001.lean#L85) · [第 20 条 · 条件权利行使](条文补录901.lean#L51) · [第 21 条 · 义务](行为规范001.lean#L54) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L29) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 24 条 · 分项义务](条文补录301.lean#L76) · [第 25 条 · 清单义务适用](条文补录2001.lean#L27) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 会同办理](条文补录1201.lean#L26) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 32 条 · 义务](行为规范001.lean#L58) · [第 33 条 · 义务](行为规范001.lean#L62) · [第 34 条 · 义务](行为规范001.lean#L66) · [第 35 条 · 期限余量](数值规则.lean#L24) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 37 条 · 同版引款前件](条文补录10201.lean#L12) · [第 38 条 · 罚款区间](条文补录001.lean#L104) · [第 39 条 · 罚款区间](条文补录001.lean#L117) · [第 40 条 · 罚款区间](条文补录001.lean#L130) · [第 41 条 · 罚款区间](条文补录001.lean#L143) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 何时开始施行](条文补录001.lean#L156) |
| [黄石市商业网点规划建设管理条例](原文/黄石市商业网点规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 并列义务](条文补录401.lean#L93) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 并列行为核对](条文补录2301.lean#L54) · [第 8 条 · 分项义务](条文补录301.lean#L156) · [第 9 条 · 数量下限](条文补录101.lean#L68) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 禁止事项正反记录核对](条文补录9701.lean#L52) · [第 12 条 · 义务](行为规范001.lean#L73) · [第 13 条 · 义务](行为规范001.lean#L77) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 16 条 · 条件义务](条文补录401.lean#L106) · [第 17 条 · 办理程度核对](条文补录2501.lean#L39) · [第 18 条 · 规定要求核对](条文补录1401.lean#L65) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L81) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L85) · [第 23 条 · 义务与禁止](条文补录601.lean#L79) · [第 24 条 · 禁止](行为规范001.lean#L89) · [第 25 条 · 义务](行为规范001.lean#L93) · [第 26 条 · 法律法规转致](条文补录1001.lean#L78) · [第 27 条 · 责令事项核对](条文补录2601.lean#L26) · [第 28 条 · 罚款区间](数值规则.lean#L38) · [第 29 条 · 罚款区间](条文补录001.lean#L322) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 31 条 · 何时开始施行](条文补录001.lean#L336) |
| [黄石市城镇排水与污水处理条例](原文/黄石市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 7 条 · 并列行为核对](条文补录2301.lean#L68) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 规划方案核对](条文补录1401.lean#L78) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 13 条 · 分句条件禁止](条文补录601.lean#L92) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 19 条 · 期限余量](数值规则.lean#L51) · [第 20 条 · 并列义务](条文补录401.lean#L132) · [第 21 条 · 并列三项任务](条文补录1101.lean#L52) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 义务](行为规范001.lean#L100) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L108) · [第 29 条 · 禁止](行为规范001.lean#L112) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 义务](行为规范001.lean#L116) · [第 34 条 · 义务](行为规范001.lean#L120) · [第 35 条 · 组织职责核对](条文补录2801.lean#L104) · [第 36 条 · 办理管理主体](条文补录2201.lean#L25) · [第 37 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L124) · [第 39 条 · 禁止行为](条文补录001.lean#L349) · [第 40 条 · 法律法规转致](条文补录1001.lean#L104) · [第 41 条 · 罚款区间](条文补录001.lean#L369) · [第 42 条 · 罚款区间](条文补录001.lean#L382) · [第 43 条 · 倍数罚款](条文补录101.lean#L79) · [第 44 条 · 罚款区间](条文补录001.lean#L395) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 46 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 47 条 · 何时开始施行](条文补录14201.lean#L31) |

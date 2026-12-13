# 廊坊市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 580 / 580 个可计条号，其中 566 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [廊坊市公共卫生服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5)

索引公布日 2023-10-12，施行日 2023-12-01。

> 第八条　国家、省规定的基本公共卫生服务项目由市、县（市、区）人民政府及其卫生健康主管部门组织实施，通过举办专业公共卫生机构、基层医疗卫生机构和医院，或者从其他医疗机构购买服务的方式提供基本公共卫生服务。
> 提供基本公共卫生服务的单位应当按照国家基本公共卫生服务规范要求面向城乡居民免费提供。
> 市、县（市、区）人民政府可以根据本地经济发展水平和重大疾病发生情况、突发公共卫生事件预防处置需要等突出的公共卫生问题，在国家、省规定服务项目的基础上增加公共卫生服务内容并组织实施。
> 公共卫生服务内容应当向社会公布。

[第 8 条 · 第二款的免费提供义务 · 查看 Lean 形式化](廊坊市公共卫生服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的免费提供义务。基本公共卫生服务提供单位应面向城乡居民按国家基本公共卫生服务规范免费提供 -/
def article8FreeServiceSatisfied (basicService resident chargesFee : Bool) : Bool :=
  !(basicService && resident) || !chargesFee

theorem article8_charged_service_fails :
    article8FreeServiceSatisfied true true true = false := rfl

example : article8FreeServiceSatisfied true true false = true := rfl
example : article8FreeServiceSatisfied true true true = false := rfl
```

</details>

> 第四十八条　根据重大突发公共卫生事件应急处置需要，市、县（市、区）人民政府可以在不与宪法、法律、法规相抵触的前提下，在医疗卫生、防疫管理、隔离观察、道路管理、交通运输、社区管理、市场管理、场所管理、生产经营、劳动保障、市容环境和野生动物管理等方面，实行临时性应急处置措施，通过新闻发布会、政府网站等途径向社会公布。

[第 48 条 · 临时应急措施的权限及公布 · 查看 Lean 形式化](廊坊市公共卫生服务促进条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时应急措施的权限及公布。依重大突发公共卫生事件应急处置需要，市、县（市、区）政府可在法定事项范围内采取临时措施，前提是不抵触宪法、法律和法规，并应向社会公布。以已判定属于法定范围作为输入。 -/
inductive EmergencyGovernment where
  | city | countyLevel | township
def article48Authorization (government : EmergencyGovernment)
    (majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary : Bool) : Bool :=
  match government with
  | .city | .countyLevel =>
    majorEmergencyNeed && withinListedScope && compatibleWithHigherLaw && temporary
  | .township => false
def article48MustPublish (measureAdoptedUnderArticle : Bool) (government : EmergencyGovernment)
    (majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary : Bool) : Bool :=
  measureAdoptedUnderArticle &&
    article48Authorization government majorEmergencyNeed withinListedScope compatibleWithHigherLaw temporary
theorem conflictingMeasureNotAuthorized :
    article48Authorization .city true true false true = false := rfl
example : article48MustPublish true .countyLevel true true true true = true := rfl
example : article48MustPublish false .countyLevel true true true true = false := rfl
example : article48Authorization .township true true true true = false := rfl
```

</details>

> 第五十一条　市、县（市、区）人民政府及其有关部门、专业公共卫生机构、医疗机构应当加强对参加从事传染病防治、精神卫生工作、突发事件应急处理卫生医疗等人员的职业保护，给予补助和津贴；对因工作致病、致残或者死亡的，应当保障救治、康复、抚恤等费用和待遇；对在公共卫生服务工作中做出突出贡献的人员给予表彰、奖励。

[第 51 条 · 因工致病、致残或者死亡的费用和待遇保障 · 查看 Lean 形式化](廊坊市公共卫生服务促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因工致病、致残或者死亡的费用和待遇保障。本条所涉人员因工作致病、致残或者死亡的，应保障相应费用和待遇 -/
def article51BenefitsRequired
    (coveredWorker workIllness workDisability workDeath : Bool) : Bool :=
  coveredWorker && (workIllness || workDisability || workDeath)

theorem article51_work_disability_triggers_benefits (workIllness workDeath : Bool) :
    article51BenefitsRequired true workIllness true workDeath = true := by
  cases workIllness <;> rfl

example : article51BenefitsRequired true false false true = true := rfl
example : article51BenefitsRequired true false false false = false := rfl
```

</details>

### [廊坊市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a)

索引公布日 2021-04-03，施行日 2021-08-01。

> 第七条　养犬人应当依法文明养犬，不得损害社会公共利益和他人的合法权益。
> 任何单位和个人对于违法养犬行为，有权进行劝阻、举报和投诉。相关部门应当公布举报、投诉电话，及时登记和处理举报、投诉信息，并为举报人、投诉人保密。

[第 7 条 · 违法养犬的举报和投诉 · 查看 Lean 形式化](廊坊市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬的举报和投诉。单位和个人均可举报、投诉违法养犬行为，相关部门对举报及投诉人均负有保密义务 -/
inductive Reporter where
  | individual | organization

inductive Submission where
  | report | complaint

def confidentialityRequired (unlawfulDogKeeping : Bool)
    (_ : Reporter) (_ : Submission) : Bool :=
  unlawfulDogKeeping

theorem reportAndComplaintProtected (reporter : Reporter) :
    confidentialityRequired true reporter .report = true ∧
    confidentialityRequired true reporter .complaint = true := by
  exact ⟨rfl, rfl⟩

example : confidentialityRequired true .organization .complaint = true := rfl
example : confidentialityRequired false .individual .report = false := rfl
```

</details>

> 第二十一条　下列场所，除专门为犬只提供服务的区域外，禁止携犬进入：
> （一）党政机关、企事业单位等办公场所；
> （二）医疗机构、教育机构及青少年儿童活动场所；
> （三）博物馆、美术馆、图书馆、展览馆、影剧院、体育场馆、公园、广场等公共场所；
> （四）市场、商场、超市、商业街区、餐饮、网吧等公共营业场所；
> （五）公交车、客运汽车等公共交通工具和售票厅、候车室；
> （六）法律、法规规定的其他区域。
> 前款规定以外的区域，其管理者可以决定禁止携犬进入，但应当设置明显的禁入标识。

[第 21 条 · 列举场所的携犬进入限制 · 查看 Lean 形式化](廊坊市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举场所的携犬进入限制。列举场所的禁入规则排除专为犬只提供服务的区域，其他区域的管理者决定禁入时负有设置明显标识的义务 -/
def listedVenueBan (listedVenue dogServiceArea : Bool) : Bool :=
  listedVenue && !dogServiceArea

def signRequired (listedVenue managerDecidesBan : Bool) : Bool :=
  !listedVenue && managerDecidesBan

theorem serviceAreaAndNotice :
    listedVenueBan true true = false ∧ signRequired false true = true := by
  exact ⟨rfl, rfl⟩

example : listedVenueBan true false = true := rfl
example : signRequired false false = false := rfl
```

</details>

### [廊坊市养老机构管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993)

索引公布日 2026-03-30，施行日 2026-05-01。

> 第五条　政府投资兴办的养老机构在满足特困人员集中供养需求的前提下，优先保障经济困难的孤寡、失能、高龄、独居、留守、计划生育特殊家庭等老年人的服务需求。
> 政府投资兴办的养老机构，可以采取委托管理、租赁经营等方式，交由社会力量运营管理。

[第 5 条 · 第五条第一款服务优先保障 · 查看 Lean 形式化](廊坊市养老机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五条第一款服务优先保障。政府投资兴办的养老机构满足特困人员集中供养需求后，优先保障属于条文所列等情形的经济困难老年人 -/
def article5Priority (governmentInvested concentratedNeedsMet
    economicallyDisadvantaged olderPerson coveredCircumstance : Bool) : Prop :=
  governmentInvested = true ∧ concentratedNeedsMet = true ∧
    economicallyDisadvantaged = true ∧ olderPerson = true ∧ coveredCircumstance = true

theorem article5PriorityIff (invested needsMet hardship older covered : Bool) :
    article5Priority invested needsMet hardship older covered ↔
      invested = true ∧ needsMet = true ∧ hardship = true ∧ older = true ∧ covered = true :=
  Iff.rfl

example : article5Priority true true true true true := by
  unfold article5Priority
  decide

example : ¬ article5Priority true false true true true := by
  unfold article5Priority
  decide
```

</details>

> 第四十五条　国家对农村五保供养服务机构的管理有特别规定的，依照其规定办理。

[第 45 条 · 第四十五条特别规定的适用 · 查看 Lean 形式化](廊坊市养老机构管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十五条特别规定的适用。农村五保供养服务机构的管理存在适用的国家特别规定时，依照该规定办理 -/
def article45ApplySpecialRule (ruralFiveGuaranteesInstitution managementMatter
    applicableNationalSpecialRule : Bool) : Prop :=
  ruralFiveGuaranteesInstitution = true ∧ managementMatter = true ∧
    applicableNationalSpecialRule = true

theorem article45SpecialRuleIff (institution management specialRule : Bool) :
    article45ApplySpecialRule institution management specialRule ↔
      institution = true ∧ management = true ∧ specialRule = true :=
  Iff.rfl

example : article45ApplySpecialRule true true true := by
  unfold article45ApplySpecialRule
  decide

example : ¬ article45ApplySpecialRule true true false := by
  unfold article45ApplySpecialRule
  decide
```

</details>

> 第四十六条　本条例自2026年5月1日起施行。

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [廊坊市农村人居环境治理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463)

索引公布日 2024-06-11，施行日 2024-07-01。

> 第十条　乡（镇）人民政府、街道办事处、村民委员会开展农村生活垃圾源头减量、分类投放和可再生资源回收利用等宣传教育和落实工作，合理确定垃圾收集点的数量、位置及收集时间、路线等内容。
> 村民应当将农村生活垃圾分类投放至指定地点或者指定收集容器、设施。

[第 10 条 · 村民农村生活垃圾投放义务 · 查看 Lean 形式化](廊坊市农村人居环境治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村民农村生活垃圾投放义务。垃圾须分类，并投放至指定地点或者指定收集容器、设施 -/
def householdWasteCompliant (sorted designatedLocation designatedReceptacle : Bool) : Bool :=
  sorted && (designatedLocation || designatedReceptacle)

theorem unsortedWasteFails (designatedLocation designatedReceptacle : Bool) :
    householdWasteCompliant false designatedLocation designatedReceptacle = false := by
  rfl

example : householdWasteCompliant true false true = true := by decide
example : householdWasteCompliant true false false = false := by decide
```

</details>

> 第二十条　县（市、区）人民政府有关主管部门、乡（镇）人民政府、街道办事处应当合理规划建设公共卫生厕所，并满足卫生、安全、私密性的基本要求，配置必要的照明采光、通风除臭、防蝇防蚊、清洁消毒等设施设备。

[第 20 条 · 农村公共卫生厕所的基础条件和列举设施 · 查看 Lean 形式化](廊坊市农村人居环境治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公共卫生厕所的基础条件和列举设施。同时检查卫生、安全、私密性，以及条文列举的必要配套设施 -/
def publicToiletFeaturesCompliant
    (hygiene safety privacy lighting ventilation insectControl cleaning : Bool) : Bool :=
  hygiene && safety && privacy && lighting && ventilation && insectControl && cleaning

theorem missingPrivacyFails (hygiene safety lighting ventilation insectControl cleaning : Bool) :
    publicToiletFeaturesCompliant hygiene safety false lighting ventilation insectControl
      cleaning = false := by
  cases hygiene <;> cases safety <;> rfl

example : publicToiletFeaturesCompliant true true true true true true true = true := by decide
example : publicToiletFeaturesCompliant true true true true false true true = false := by decide
```

</details>

### [廊坊市农村公路条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00)

索引公布日 2022-12-01，施行日 2023-03-01。

> 第七条　农村公路发展规划应当符合国民经济和社会发展规划等相关规划，与国土空间规划及其他专项规划相协调，与其他交通运输方式发展规划相衔接，与农村客货运输需求相适应。
> 农村公路发展规划编制应当按照有关法律、法规和规章规定的程序要求，报经批准后组织实施。列入农村公路发展规划的建设项目不再审批项目建议书，直接审批可行性研究报告。

[第 7 条 · 第二款 · 查看 Lean 形式化](廊坊市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。列入农村公路发展规划的建设项目跳过项目建议书审批，进入可行性研究报告审批 -/
def listedProjectApproval (listed : Bool) : Option (Bool × Bool) :=
  if listed then some (false, true) else none

theorem listedProjectApprovalSteps (listed : Bool) (h : listed = true) :
    listedProjectApproval listed = some (false, true) := by
  simp [listedProjectApproval, h]

example : listedProjectApproval true = some (false, true) := by decide
example : listedProjectApproval false ≠ some (false, true) := by decide
```

</details>

> 第二十一条　因国土空间规划调整或者城市建设造成农村城市化、公路街道化的，县（市、区）人民政府交通运输主管部门、乡镇人民政府与城市道路管理部门协商后，将相应路段整体或者行车道以外部分移交城市道路管理部门管理。

[第 21 条 · 移交条件及范围 · 查看 Lean 形式化](廊坊市农村公路条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移交条件及范围。因国土空间规划调整或城市建设造成农村城市化、公路街道化，经有关部门协商后移交整体或行车道以外部分 -/
inductive HandoverScope where
  | wholeSegment
  | outsideCarriageway
  deriving DecidableEq

def urbanRoadHandover (planAdjustmentCause urbanConstructionCause
    ruralUrbanized roadBecameStreet consulted : Bool) :
    List HandoverScope :=
  if (planAdjustmentCause || urbanConstructionCause) &&
      ruralUrbanized && roadBecameStreet && consulted
  then [.wholeSegment, .outsideCarriageway]
  else []

theorem bothHandoverScopesAvailable (planning construction urbanized street consulted : Bool)
    (hCause : (planning || construction) = true) (hUrbanized : urbanized = true)
    (hStreet : street = true) (hConsulted : consulted = true) :
    urbanRoadHandover planning construction urbanized street consulted =
      [.wholeSegment, .outsideCarriageway] := by
  simp [urbanRoadHandover, hCause, hUrbanized, hStreet, hConsulted]

example : urbanRoadHandover false true true true true =
    [.wholeSegment, .outsideCarriageway] := by decide
example : urbanRoadHandover true false true true false = [] := by decide
```

</details>

### [廊坊市加强大气污染防治若干规定](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2)

索引公布日 2020-04-10，施行日 2020-06-01。

> 第四条　市、县（市、区）人民政府对本行政区域内的大气环境质量负责，将大气污染防治工作纳入国民经济和社会发展规划，加大对大气污染防治的财政投入，建立大气污染防治工作协调机制，统筹研究解决大气污染防治重大问题。
> 乡（镇）人民政府、街道办事处在县（市、区）人民政府的指导下，根据本辖区的实际，组织开展大气污染防治工作。
> 村（居）民委员会积极配合人民政府及有关部门做好大气污染防治工作。

[第 4 条 · 第二款 · 查看 Lean 形式化](廊坊市加强大气污染防治若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。乡镇人民政府和街道办事处在县级人民政府指导下，根据辖区实际组织防治 -/
inductive LocalBody where
  | township | subdistrict | residentsCommittee

def organizesAirControl (body : LocalBody) (countyGuidance localCircumstances : Bool) : Bool :=
  match body with
  | .township | .subdistrict => countyGuidance && localCircumstances
  | .residentsCommittee => false

theorem guidedSubdistrictOrganizes :
    organizesAirControl .subdistrict true true = true := rfl

example : organizesAirControl .township true true = true := rfl
example : organizesAirControl .subdistrict false true = false := rfl
example : organizesAirControl .township true false = false := rfl
```

</details>

> 第十九条　违反本规定第十一条规定，在用机动车所有人或者使用人擅自拆除、闲置、改装污染控制装置的，由生态环境主管部门责令改正，处五千元罚款。
> 违反本规定第十一条规定，在用重型柴油车未按照规定加装、更换污染控制装置的，由生态环境主管部门责令改正，处五千元罚款。
> 违反本规定第十一条规定，使用排放不合格的非道路移动机械，或者非道路移动机械未按照规定加装、更换污染控制装置的，或者擅自拆除、闲置、改装非道路移动机械污染控制装置的，由生态环境等主管部门按照职责责令改正，处五千元罚款。
> 违反本规定第十一条规定，机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。

[第 19 条 · 第一款 · 查看 Lean 形式化](廊坊市加强大气污染防治若干规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。违反第十一条的在用机动车所有人或使用人，擅自拆除、闲置或改装污染控制装置时，由生态环境主管部门责令改正并处五千元罚款 -/
inductive DeviceAction where
  | removal | idling | modification | other

inductive VehicleRole where
  | owner | user | other

def firstParagraphDisposition (role : VehicleRole) (action : DeviceAction)
    (inUse violatesArticle11 unauthorized : Bool) : Option (Bool × Nat) :=
  match role, action with
  | .other, _ | _, .other => none
  | _, _ =>
    if inUse && violatesArticle11 && unauthorized then some (true, 5000) else none

theorem unauthorizedIdlingTriggersCorrectionAndFine :
    firstParagraphDisposition .user .idling true true true = some (true, 5000) := rfl

example : firstParagraphDisposition .owner .removal true true true = some (true, 5000) := rfl
example : firstParagraphDisposition .user .modification true true false = none := rfl
example : firstParagraphDisposition .other .removal true true true = none := rfl
```

</details>

### [廊坊市国土绿化条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb)

索引公布日 2021-05-31，施行日 2021-09-01。

> 第十四条　苗圃、花圃、种子园、采穗园等生产绿地的建设，应当适应国土绿化建设的需要，选择节水型苗木，逐步实现国土绿化苗木自给。绿化相关主管部门对苗圃、花圃、种子园、采穗园等实行行业指导。

[第 14 条 · 生产绿地建设的前两项要求 · 查看 Lean 形式化](廊坊市国土绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产绿地建设的前两项要求。考察是否适应国土绿化建设需要与是否选用节水型苗木。 -/
def productionGreenSpaceRequirements (fitsGreeningNeeds usesWaterSavingStock : Bool) : Bool :=
  fitsGreeningNeeds && usesWaterSavingStock

theorem productionGreenSpaceRequirements_iff (fitsGreeningNeeds usesWaterSavingStock : Bool) :
    productionGreenSpaceRequirements fitsGreeningNeeds usesWaterSavingStock = true ↔
      fitsGreeningNeeds = true ∧ usesWaterSavingStock = true := by
  cases fitsGreeningNeeds <;> cases usesWaterSavingStock <;> decide

example : productionGreenSpaceRequirements true true = true := by decide
example : productionGreenSpaceRequirements true false = false := by decide
```

</details>

> 第二十二条　鼓励和支持金融机构通过林权抵押贷款等方式支持造林绿化事业发展。
> 市、县（市、区）人民政府依法对森林保险提供保险费补贴，支持发展森林保险。

[第 22 条 · 第二款森林保险保费补贴的对象和机关 · 查看 Lean 形式化](廊坊市国土绿化条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款森林保险保费补贴的对象和机关。考察市级或县级人民政府是否依法对森林保险提供保费补贴，县级包括县、市、区。 -/
def forestPremiumSubsidyScope (municipalGov countyLevelGov forestInsurance lawfulSubsidy : Bool) : Bool :=
  forestInsurance && lawfulSubsidy && (municipalGov || countyLevelGov)

theorem forestPremiumSubsidyScope_iff
    (municipalGov countyLevelGov forestInsurance lawfulSubsidy : Bool) :
    forestPremiumSubsidyScope municipalGov countyLevelGov forestInsurance lawfulSubsidy = true ↔
      forestInsurance = true ∧ lawfulSubsidy = true ∧
        (municipalGov = true ∨ countyLevelGov = true) := by
  cases municipalGov <;> cases countyLevelGov <;> cases forestInsurance <;>
    cases lawfulSubsidy <;> decide

example : forestPremiumSubsidyScope false true true true = true := by decide
example : forestPremiumSubsidyScope true false true false = false := by decide
```

</details>

### [廊坊市市容和环境卫生条例](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6)

索引公布日 2018-09-20，施行日 2018-12-01。

> 第十二条　市容和环境卫生责任人按照下列规定确定：
> （一）道路、桥梁、地下通道、广场、绿地等城市公共区域，由市容和环境卫生行政主管部门负责，已明确由相关单位或者部门负责的除外；
> （二）街巷、住宅小区、城中村，由镇（乡）人民政府、街道办事处负责，清扫保洁实行环卫一体化作业的，由市容和环境卫生行政主管部门负责，实行物业管理的，由物业服务单位负责；
> （三）铁路、机场、轨道交通、车站、公交站点及其管理范围，由管理单位负责；
> （四）机关、团体、部队、学校、医院等单位以及厂矿企业的管理区域，由本单位负责；
> （五）商店、超市、集贸市场、展览展销场馆、宾馆、饭店、停车场等场所以及各类摊点，由经营或者管理单位负责；
> （六）报刊（信息）亭、电话亭、岗亭、候车亭、邮政信箱、箱式变电间、通信交接箱、井（箱）盖等设施和户外广告、管、杆、线，由经营或者管理单位负责；
> （七）文化、体育、娱乐、游览等公共场地，由经营或者管理单位负责；
> （八）建设工程施工现场由施工单位负责，尚未开工的建设工程用地由建设单位负责；
> （九）城市范围内的河道、湖泊等水域及岸线，由管理单位负责；
> （十）公共厕所、垃圾转运站以及其他环境卫生设施由管理单位负责。
> 前款规定以外的其他公共区域，由市容和环境卫生行政主管部门或者镇（乡）人民政府、街道办事处负责。

[第 12 条 · 第一款第一项 · 查看 Lean 形式化](廊坊市市容和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项。已明确由相关单位或者部门负责时，适用城市公共区域的例外 -/
def usesPublicAreaDefault (publicArea assignedElsewhere : Bool) : Bool :=
  publicArea && !assignedElsewhere

theorem publicAreaDefaultIff (publicArea assignedElsewhere : Bool) :
    usesPublicAreaDefault publicArea assignedElsewhere = true ↔
      publicArea = true ∧ assignedElsewhere = false := by
  cases publicArea <;> cases assignedElsewhere <;> decide

example : usesPublicAreaDefault true false = true := by decide
example : usesPublicAreaDefault true true = false := by decide
```

</details>

> 第三十四条　违反本条例第十八条规定，擅自在城市道路两侧和公共场地堆放物料、搭建非永久性建（构）筑物或者其他设施的，责令改正；拒不改正的，按占地面积每平方米处五十元罚款。

[第 34 条 · 拒不改正后的按面积罚款 · 查看 Lean 形式化](廊坊市市容和环境卫生条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正后的按面积罚款。模型以整数平方米表示已核定的占地面积 -/
def encroachmentFine (violation refusedCorrection : Bool) (area : Nat) : Option Nat :=
  if violation && refusedCorrection then some (area * 50) else none

theorem encroachmentFineOnRefusal (area : Nat) :
    encroachmentFine true true area = some (area * 50) ∧
      encroachmentFine true false area = none ∧
      encroachmentFine false true area = none := by
  simp [encroachmentFine]

example : encroachmentFine true true 7 = some 350 := by decide
example : encroachmentFine true false 7 = none := by decide
```

</details>

### [廊坊市志愿服务促进条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2)

索引公布日 2023-04-14，施行日 2023-06-01。

> 第二十条　志愿服务组织开展志愿服务活动前应当对志愿者进行相关培训，告知在志愿服务过程中可能出现的风险。

[第 20 条 · 志愿服务活动开始前的准备义务 · 查看 Lean 形式化](廊坊市志愿服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务活动开始前的准备义务。志愿服务组织开展活动前应完成相关培训与风险告知。 -/
def activityPreparationComplete (trained riskDisclosed : Bool) : Bool :=
  trained && riskDisclosed

theorem PreparationRequiresTrainingAndDisclosure (trained riskDisclosed : Bool) :
    activityPreparationComplete trained riskDisclosed = true ↔
      trained = true ∧ riskDisclosed = true := by
  cases trained <;> cases riskDisclosed <;> decide

example : activityPreparationComplete true true = true := by decide
example : activityPreparationComplete true false = false := by decide
example : activityPreparationComplete false true = false := by decide
```

</details>

> 第三十条　市、县（市、区）人民政府相关部门开发建设志愿服务信息系统平台，逐步实现登记注册、活动发布、供需对接、服务记录的信息化管理。

[第 30 条 · 志愿服务信息系统建设 · 查看 Lean 形式化](廊坊市志愿服务促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务信息系统建设。市、县（市、区）政府相关部门开发建设信息系统平台，逐步实现登记注册、活动发布、供需对接和服务记录的信息化。 -/
inductive PlatformLevel where
  | city | countyLevel | township
inductive PlatformFunction where
  | registration | eventPublication | matching | serviceRecords | other
def article30PlatformDuty (level : PlatformLevel) (relevantDepartment : Bool) : Bool :=
  match level with
  | .city | .countyLevel => relevantDepartment
  | .township => false
def article30InformationGoal (level : PlatformLevel) (relevantDepartment : Bool) : PlatformFunction → Bool
  | .registration | .eventPublication | .matching | .serviceRecords =>
    article30PlatformDuty level relevantDepartment
  | .other => false
theorem countyPlatformCoversMatching : article30InformationGoal .countyLevel true .matching = true := rfl
example : article30InformationGoal .city true .serviceRecords = true := rfl
example : article30InformationGoal .township true .serviceRecords = false := rfl
```

</details>

> 第三十一条　志愿服务组织应当为志愿者参与志愿服务活动提供必要的安全、卫生等防护条件，可以提供交通、食宿、通讯等保障。

[第 31 条 · 志愿者参加志愿服务活动的防护条件 · 查看 Lean 形式化](廊坊市志愿服务促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿者参加志愿服务活动的防护条件。志愿服务组织应提供必要的安全、卫生等防护条件，交通、食宿、通讯等保障属可选项。 -/
def requiredProtectionProvided (safety hygiene : Bool)
    (_transport _roomAndBoard _communications : Bool) : Bool :=
  safety && hygiene

theorem RequiredProtectionIndependentOfOptionalSupport
    (safety hygiene transport roomAndBoard communications : Bool) :
    requiredProtectionProvided safety hygiene transport roomAndBoard communications =
      requiredProtectionProvided safety hygiene false false false := rfl

example : requiredProtectionProvided true true false false false = true := by decide
example : requiredProtectionProvided false true true true true = false := by decide
example : requiredProtectionProvided true false true true true = false := by decide
```

</details>

### [廊坊市快递市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f)

索引公布日 2025-07-30，施行日 2025-09-01。

> 第二条　本市行政区域内从事快递业务经营、使用快递服务以及对快递市场实施监督管理，适用本条例。
> 本条例所称快递经营活动是指依法取得快递业务经营许可的企业，在承诺的时限内快速完成物品收寄、分拣、运输、投递等环节的寄递活动。外卖配送等点到点直接送达物品的即时配送活动不适用本条例。

[第 2 条 · 第一款及第二款末句 · 查看 Lean 形式化](廊坊市快递市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第二款末句。本市行政区域内的快递经营、服务使用及市场监管适用本条例，点到点即时配送除外 -/
inductive CourierActivity where
  | operation | serviceUse | marketSupervision | other

def courierOrdinanceApplies (withinCity directInstantDelivery : Bool)
    (activity : CourierActivity) : Bool :=
  withinCity && !directInstantDelivery &&
    match activity with
    | .operation | .serviceUse | .marketSupervision => true
    | .other => false

theorem instantDeliveryExcluded (withinCity : Bool) (activity : CourierActivity) :
    courierOrdinanceApplies withinCity true activity = false := by
  cases withinCity <;> rfl

example : courierOrdinanceApplies true false .serviceUse = true := rfl
example : courierOrdinanceApplies false false .marketSupervision = false := rfl
```

</details>

> 第二十一条　经收件人要求或者同意，经营快递业务的企业可以将快件投递到智能快件箱、快递服务站等快递末端服务设施，并及时告知或者委托相关运营企业、快递服务站告知收件人地址、快件保管期限等信息。
> 智能快件箱运营企业应当保证智能快件箱正常使用，对其已投入运营的智能快件箱进行维护，及时处理异常情况。

[第 21 条 · 第一款 · 查看 Lean 形式化](廊坊市快递市场管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。末端服务设施投递以收件人要求或同意为条件，企业可自行及时告知或委托相关主体及时告知地址及保管期限等信息 -/
def terminalDeliveryMeetsConditions (recipientRequested recipientConsented
    directTimelyNotice delegatedTimelyNotice : Bool) : Bool :=
  (recipientRequested || recipientConsented) &&
    (directTimelyNotice || delegatedTimelyNotice)

theorem noticeDoesNotReplaceRecipientAuthorization
    (directTimelyNotice delegatedTimelyNotice : Bool) :
    terminalDeliveryMeetsConditions false false directTimelyNotice delegatedTimelyNotice =
      false := rfl

example : terminalDeliveryMeetsConditions true false false true = true := rfl
example : terminalDeliveryMeetsConditions false true false false = false := rfl
```

</details>

### [廊坊市教育设施规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16)

索引公布日 2025-04-16，施行日 2025-05-01。

> 第九条　城市新建中小学、幼儿园设置规模和占地面积，应当符合下列规定：
> （一）每十万人设置不少于一所普通高级中学，生均占地面积不低于三十一平方米，总用地面积不少于一百亩。
> （二）每千人按照三十名初中生计算建设相应规模初级中学。每二万四千人至六万四千人设置不少于一所十八班至四十八班初级中学，生均占地面积不低于三十一平方米。
> （三）每千人按照六十名小学生计算建设相应规模小学。每一万二千人至二万四千人设置不少于一所十八班至三十六班小学，生均占地面积不低于二十六平方米。
> （四）每千人按照三十名学龄前儿童计算建设相应规模幼儿园。每六千人至一万二千人设置不少于一所六班至十二班幼儿园，生均占地面积不低于二十三平方米。
> 寄宿制学校应当根据需要适当增加占地面积。九年一贯制学校规划占地面积不小于相应小学和初级中学分别占地面积之和。因用地形状不规则而无法满足总平面布局要求的学校，应当适当增加占地面积。

[第 9 条 · 第一项普通高中设置标准 · 查看 Lean 形式化](廊坊市教育设施规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项普通高中设置标准。在每十万人核算单元内，普通高中至少一所，生均至少三十一平方米且总用地至少一百亩 -/
def seniorHighBaseline (schools squareMetersPerStudent totalMu : Nat) : Prop :=
  1 ≤ schools ∧ 31 ≤ squareMetersPerStudent ∧ 100 ≤ totalMu

theorem seniorHigh_areaPerStudent {schools area total : Nat}
    (h : seniorHighBaseline schools area total) : 31 ≤ area :=
  h.2.1

example : seniorHighBaseline 1 31 100 := by
  unfold seniorHighBaseline
  decide

example : ¬ seniorHighBaseline 1 31 99 := by
  unfold seniorHighBaseline
  decide
```

</details>

> 第十六条　配套建设教育设施应当与建设项目同时办理规划、土地、建设等审批手续，与建设项目首期项目同步审批、同步规划建设、同步验收、同步交付。

[第 16 条 · 配套教育设施审批及首期同步要求 · 查看 Lean 形式化](廊坊市教育设施规划建设管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套教育设施审批及首期同步要求。规划、土地、建设审批手续与建设项目同时办理，配套设施与首期项目同步审批、规划建设、验收和交付 -/
def synchronizedFacilities
    (planningProcedure landProcedure constructionProcedure firstPhaseApproval
      planningAndConstruction acceptance delivery : Bool) : Prop :=
  planningProcedure = true ∧ landProcedure = true ∧ constructionProcedure = true ∧
    firstPhaseApproval = true ∧ planningAndConstruction = true ∧
    acceptance = true ∧ delivery = true

theorem synchronizedFacilities_acceptanceAndDelivery
    {planning land construction approval development acceptance delivery : Bool}
    (h : synchronizedFacilities planning land construction approval development acceptance delivery) :
    acceptance = true ∧ delivery = true :=
  h.2.2.2.2.2

example : synchronizedFacilities true true true true true true true := by
  unfold synchronizedFacilities
  decide

example : ¬ synchronizedFacilities true true true true true true false := by
  unfold synchronizedFacilities
  decide
```

</details>

### [廊坊市文明行为促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073)

索引公布日 2019-07-25，施行日 2019-10-01。

> 第十条　公民应当自觉践行下列文明行为：
> （一）在公共场所着装整洁得体，言行举止文明；
> （二）等候服务依次排队，乘坐电梯先出后进，上下楼梯靠右行走；
> （三）文明开展文体娱乐活动，合理使用场地及设施设备；
> （四）参加集会、观看演出和赛事，服从现场管理，保持现场整洁；
> （五）履行环境保护义务，参与生态文明建设，保护大气、水、土壤等环境；
> （六）维护公共环境卫生，爱护公共设施，保护绿地和花草树木；
> （七）践行低碳、环保、绿色生活方式，合理消费，优先选择公共交通工具、自行车、步行等低碳方式出行，分类投放生活垃圾，节约水、电、油、气等资源；
> （八）树立新风，破除陋习，文明节俭办理婚丧喜庆事宜；
> （九）遵守交通规则，机动车、非机动车、行人应当按照交通信号或者交通警察的指挥通行；
> （十）乘坐公共交通工具文明等候，主动为老、幼、病、残、孕及携带婴儿的乘客让座；
> （十一）遵守旅游管理规范，尊重当地民俗习惯，爱护文物古迹和旅游设施；
> （十二）培育良好家风，尊老爱幼，家庭和睦，邻里团结，重礼谦让；
> （十三）遵守网络文明公约，文明上网，培育积极健康、向上向善的网络文化，营造健康的网络空间；
> （十四）其他有益于社会文明和进步的行为。

[第 10 条 · 第（二）项等候服务和电梯通行 · 查看 Lean 形式化](廊坊市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（二）项等候服务和电梯通行。等候服务须依次排队，乘坐电梯须先出后进。 -/
def QueueAndElevatorCompliance (waiting queued riding exitFirst : Bool) : Prop :=
  (waiting = true → queued = true) ∧ (riding = true → exitFirst = true)

theorem queueAndElevatorTogether (queued exitFirst : Bool) :
    QueueAndElevatorCompliance true queued true exitFirst ↔
      queued = true ∧ exitFirst = true := by
  simp [QueueAndElevatorCompliance]

example : QueueAndElevatorCompliance true true true true :=
  ⟨fun _ => rfl, fun _ => rfl⟩

example : ¬ QueueAndElevatorCompliance true true true false := by
  intro h
  cases h.2 rfl
```

</details>

> 第二十一条　市、县（市、区）人民政府应当科学规划、合理布局，建设完善下列设施：
> （一）公共交通工具、交通标志标线、电子监控等交通设施；
> （二）人行横道、过街天桥、地下通道、绿化照明、停车泊位等市政设施；
> （三）盲道、坡道、电梯等无障碍设施；
> （四）商场、超市、集贸市场等生活设施；
> （五）公共厕所，垃圾、污水处理等环卫设施；
> （六）图书馆、博物馆、文化馆（站）、美术馆、科技馆、纪念馆、体育场馆、妇女儿童活动中心等公共文化设施；
> （七）公园、广场等休闲娱乐设施；
> （八）行政区划、自然地理、居住小区、应急避难场所、街道、楼宇、门牌等地名标志设施；
> （九）广告栏、宣传栏等广告宣传设施；
> （十）志愿服务站等志愿服务设施；
> （十一）其他与文明行为促进有关的设施。
> 前款规定的设施，管理单位应当加强日常检查，保证设施完好、运行正常、整洁有序。

[第 21 条 · 第二款适用于第（三）项无障碍设施的管理职责 · 查看 Lean 形式化](廊坊市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款适用于第（三）项无障碍设施的管理职责。无障碍设施的管理单位须加强日常检查并保证设施完好、运行正常和整洁有序。 -/
def AccessibilityUpkeep (checked intact working tidy : Bool) : Prop :=
  checked = true ∧ intact = true ∧ working = true ∧ tidy = true

theorem accessibilityUpkeepRequiresOrder (tidy : Bool) :
    AccessibilityUpkeep true true true tidy ↔ tidy = true := by
  simp [AccessibilityUpkeep]

example : AccessibilityUpkeep true true true true := by
  simp [AccessibilityUpkeep]

example : ¬ AccessibilityUpkeep true true true false := by
  simp [AccessibilityUpkeep]
```

</details>

> 第三十三条　在禁止燃放烟花爆竹的时间、地点燃放烟花爆竹的，由公安机关按照相关法律法规的规定处罚。

[第 33 条 · 禁放情形的行政处罚归属 · 查看 Lean 形式化](廊坊市文明行为促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放情形的行政处罚归属。在禁放时间、地点燃放烟花爆竹，由公安机关依相关法律法规处理。使用已判定属于禁放时间地点的输入。 -/
inductive FireworksDisposition where
  | noArticle33Penalty | publicSecurityUnderApplicableLaw
def article33Disposition (litFireworks atProhibitedTimeAndPlace : Bool) : FireworksDisposition :=
  if litFireworks && atProhibitedTimeAndPlace then .publicSecurityUnderApplicableLaw
  else .noArticle33Penalty
theorem publicSecurityHandlesProhibitedFireworks :
    article33Disposition true true = .publicSecurityUnderApplicableLaw := rfl
example : article33Disposition true false = .noArticle33Penalty := rfl
example : article33Disposition false true = .noArticle33Penalty := rfl
```

</details>

### [廊坊市院前医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9)

索引公布日 2020-10-12，施行日 2021-01-01。

> 第六条　卫生健康行政主管部门是院前医疗急救服务工作的主管部门，负责组织、协调、监督、管理本行政区域内院前医疗急救服务活动。
> 发展和改革、财政、自然资源和规划、人力资源和社会保障、医保、民政、公安、应急管理、文化广电和旅游、住房和城乡建设、交通运输、教育、红十字会、供电、通信管理等部门和单位按照各自职责，共同做好院前医疗急救服务相关工作。

[第 6 条 · 主管部门及协作单位 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门及协作单位。卫生健康行政主管部门负责本区域急救服务的组织、协调、监督、管理。其他列举部门和单位按各自职责协作。 -/
inductive EmergencyRole where
  | healthAuthority | partner
inductive AdministrativeDuty where
  | organize | coordinate | supervise | manage | cooperate
def article6Duty : EmergencyRole → AdministrativeDuty → Bool → Bool
  | .healthAuthority, .cooperate, _ => false
  | .healthAuthority, _, _ => true
  | .partner, .cooperate, withinRemit => withinRemit
  | .partner, _, _ => false
theorem leadAuthoritySupervises : article6Duty .healthAuthority .supervise false = true := rfl
example : article6Duty .partner .cooperate true = true := rfl
example : article6Duty .partner .cooperate false = false := rfl
```

</details>

> 第九条　本市以建设小于十五分钟急救服务圈为目标，建立市、县、乡三级急救网络体系。以市、县（市）两级急救中心、乡（镇）急救站（点）为主体，构建信息畅通、反应快捷、服务良好、功能完善、运转协调并与各级医疗机构紧密结合，覆盖城乡的现代化院前医疗急救服务体系。

[第 9 条 · 三级急救网络及目标 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三级急救网络及目标。市、县、乡三级的主体分别为市急救中心、县（市）急救中心、乡（镇）急救站（点）。服务圈目标为严格小于十五分钟。 -/
inductive NetworkTier where
  | city | county | township
inductive NetworkFacility where
  | cityCenter | countyCenter | townshipStation
def article9MainFacility : NetworkTier → NetworkFacility
  | .city => .cityCenter
  | .county => .countyCenter
  | .township => .townshipStation
def article9TimeGoal (minutes : Nat) : Bool := decide (minutes < 15)
theorem fifteenMinutesOutsideGoal : article9TimeGoal 15 = false := rfl
example : article9TimeGoal 14 = true := rfl
example : article9TimeGoal 16 = false := rfl
```

</details>

> 第十一条　院前医疗急救服务的呼叫号码为"120"，急救中心设置"120"院前医疗急救指挥调度机构和指挥信息系统。
> 其他任何单位和个人不得设置"120"呼叫号码或者其他任何形式的院前医疗急救呼叫电话及其院前医疗急救指挥调度机构和指挥信息系统；不得冒用急救中心、急救网络医院以及"120"名称和标识从事医疗急救相关活动。
> 任何单位和个人不得对"120"呼叫电话进行骚扰、谎报呼救信息、恶意呼叫占用急救呼叫线路等。

[第 11 条 · 呼叫服务管理和标识保护 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 呼叫服务管理和标识保护。法定呼叫号码为120，由急救中心设置调度机构和信息系统。模型覆盖擅设急救呼叫电话及相关机构或系统、冒用名称标识及扰乱急救呼叫的禁止规定。 -/
inductive CallServiceConduct where
  | createLine | createDispatchEntity | createInformationSystem
  | impersonate | harass | reportFalseEmergency | maliciouslyOccupyLine | ordinaryCall
def article11Number : Nat := 120
def article11Prohibited (isCenter : Bool) : CallServiceConduct → Bool
  | .createLine | .createDispatchEntity | .createInformationSystem => !isCenter
  | .impersonate | .harass | .reportFalseEmergency | .maliciouslyOccupyLine => true
  | .ordinaryCall => false
theorem outsideProviderMayNotCreateLine : article11Prohibited false .createLine = true := rfl
example : article11Prohibited true .createInformationSystem = false := rfl
example : article11Prohibited false .ordinaryCall = false := rfl
example : article11Prohibited true .reportFalseEmergency = true := rfl
```

</details>

> 第十八条　以建设智慧医疗急救体系为目标，鼓励院前医疗急救服务采用先进的科学技术和医学抢救技术，使指挥调度、通信、车辆设备及其管理达到智能化。

[第 18 条 · 急救服务智能化目标 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 急救服务智能化目标。鼓励院前急救服务利用先进科学技术，促进指挥调度、通信、车辆设备及其管理智能化。 -/
inductive ModernizationArea where
  | dispatch | communications | vehiclesAndEquipment | equipmentManagement | unrelated
def article18Encouraged (advancedTechnology : Bool) : ModernizationArea → Bool
  | .dispatch | .communications | .vehiclesAndEquipment | .equipmentManagement => advancedTechnology
  | .unrelated => false
theorem advancedCommunicationEncouraged : article18Encouraged true .communications = true := rfl
example : article18Encouraged true .equipmentManagement = true := rfl
example : article18Encouraged true .unrelated = false := rfl
```

</details>

> 第三十九条　急救救护车执行急救任务时，其他车辆和行人应当让行，不得阻碍急救救护车通行。其他车辆和行人有条件让行而拒不让行的，急救中心可以将阻碍急救救护车通行的情形通过视频记录固定证据，由公安机关依法处理；因让行而导致违反交通规则的，不予行政处罚。
> 其他车辆和行人因主动参与救护患者而导致违反交通规则的，经公安机关交通管理部门核实，不予行政处罚。

[第 39 条 · 其他车辆和行人因相关事由违反交通规则时的行政处罚 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他车辆和行人因相关事由违反交通规则时的行政处罚。因让行而违反交通规则，或者因主动参与救护而违反交通规则且经交管部门核实，均免予行政处罚 -/
def trafficPenaltyExempt (violated becauseYielding becauseVolunteering verified : Bool) : Bool :=
  violated && (becauseYielding || (becauseVolunteering && verified))

theorem unverifiedParticipationRequiresYielding (becauseYielding : Bool) :
    trafficPenaltyExempt true becauseYielding true false = becauseYielding := by
  cases becauseYielding <;> rfl

example : trafficPenaltyExempt true false true true = true := by decide
example : trafficPenaltyExempt true false true false = false := by decide
example : trafficPenaltyExempt true true false false = true := by decide
```

</details>

> 第四十五条　依法成立的志愿者组织可以招募、组织志愿者开展院前医疗急救公益性宣传、普及院前医疗急救知识等院前医疗急救志愿服务活动。
> 单位和个人可以通过志愿者组织参与院前医疗急救志愿服务活动，志愿者组织应当为志愿者提供院前医疗急救志愿服务所需的安全、卫生、医疗等条件和保障，开展相关的知识和技能培训。

[第 45 条 · 单位和个人参与志愿服务以及组织的义务 · 查看 Lean 形式化](廊坊市院前医疗急救服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人参与志愿服务以及组织的义务。单位和个人通过志愿者组织参与时，组织应提供安全、卫生及医疗条件和保障，并开展相关知识和技能培训 -/
def volunteerSupportCompliant (throughOrganization safety hygiene medical knowledgeTraining skillsTraining : Bool) : Bool :=
  !throughOrganization || (safety && hygiene && medical && knowledgeTraining && skillsTraining)

theorem trainingDoesNotReplaceSafetyAssurance (hygiene medical : Bool) :
    volunteerSupportCompliant true false hygiene medical true true = false := by
  rfl

example : volunteerSupportCompliant true true true true true true = true := by decide
example : volunteerSupportCompliant true true true false true true = false := by decide
```

</details>

### [廊坊市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67)

索引公布日 2024-04-09，施行日 2024-05-01。

> 第三条　本条例所称餐厨废弃物，是指除居民日常生活以外的食品加工、餐饮服务、集体供餐等活动中产生的食物残余、过期食品和废弃食用油脂等废弃物。
> 废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物。

[第 3 条 · 来源排除与废弃油脂 · 查看 Lean 形式化](廊坊市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 来源排除与废弃油脂。居民日常生活来源排除，油水混合物列入废弃食用油脂 -/
def discardedCookingOil (inedibleAnimalOrPlantOil oilWaterMixture : Bool) : Bool :=
  inedibleAnimalOrPlantOil || oilWaterMixture

def kitchenWaste (residentDailyLife coveredActivity foodResidue expiredFood discardedOil : Bool) : Bool :=
  !residentDailyLife && coveredActivity && (foodResidue || expiredFood || discardedOil)

theorem residentOilWaterExcluded (activity oil : Bool) :
    kitchenWaste true activity false false (discardedCookingOil oil true) = false := by
  rfl

example : kitchenWaste false true false false (discardedCookingOil false true) = true := by decide
example : kitchenWaste true true false false (discardedCookingOil false true) = false := by decide
```

</details>

> 第二十条　市、县（市、区）人民政府相关管理部门及其工作人员违反本条例规定，在餐厨废弃物管理工作中滥用职权、玩忽职守、徇私舞弊的，由本级人民政府或者上级机关责令改正，对负有责任的领导人员和直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 20 条 · 行政纠正与责任处分 · 查看 Lean 形式化](廊坊市餐厨废弃物管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政纠正与责任处分。部门及工作人员的三类违规行为触发责令改正，对负有责任人员另有处分 -/
def managementCorrection (withinManagement abuse neglect favoritism : Bool) : Bool :=
  withinManagement && (abuse || neglect || favoritism)

def managementDiscipline (withinManagement abuse neglect favoritism responsible : Bool) : Bool :=
  managementCorrection withinManagement abuse neglect favoritism && responsible

theorem correctionWithoutIndividualResponsibility (abuse neglect favoritism : Bool)
    (h : (abuse || neglect || favoritism) = true) :
    managementCorrection true abuse neglect favoritism = true ∧
    managementDiscipline true abuse neglect favoritism false = false := by
  simp [managementCorrection, managementDiscipline, h]

example : managementDiscipline true false true false true = true := by decide
example : managementDiscipline true false true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [廊坊市公共卫生服务促进条例](原文/廊坊市公共卫生服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5) | 70 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [8](廊坊市公共卫生服务促进条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 义务](行为规范001.lean#L20) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 12 条 · 并列五项任务](条文补录1101.lean#L13) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 并列两项任务](条文补录1101.lean#L26) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L32) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 20 条 · 结合情形核对](条文补录2701.lean#L12) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L36) · [第 23 条 · 义务](行为规范001.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L48) · [第 26 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L52) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L56) · [第 31 条 · 并列两项任务](条文补录1101.lean#L52) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 33 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 34 条 · 义务](行为规范001.lean#L60) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 38 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 39 条 · 并列两项任务](条文补录1101.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L64) · [第 41 条 · 并列三项任务](条文补录1101.lean#L78) · [第 42 条 · 义务](行为规范001.lean#L68) · [第 43 条 · 加强工作](条文补录1701.lean#L12) · [第 44 条 · 义务](行为规范001.lean#L72) · [第 45 条 · 义务](行为规范001.lean#L76) · [第 46 条 · 义务](行为规范001.lean#L80) · [第 47 条 · 并列三项任务](条文补录1101.lean#L91) · [48](廊坊市公共卫生服务促进条例.lean#L54) · [第 49 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [51](廊坊市公共卫生服务促进条例.lean#L28) · [第 52 条 · 义务](行为规范001.lean#L84) · [第 53 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 54 条 · 义务](行为规范001.lean#L88) · [第 55 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 56 条 · 义务](行为规范001.lean#L92) · [第 57 条 · 义务](行为规范001.lean#L96) · [第 58 条 · 义务](行为规范001.lean#L100) · [第 59 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 60 条 · 及时办理](条文补录1201.lean#L13) · [第 61 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 62 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 63 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 68 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 69 条 · 法律法规转致](条文补录1001.lean#L65) · [第 70 条 · 何时开始施行](条文补录001.lean#L14) |
| [廊坊市养犬管理条例](原文/廊坊市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880179076241695f6a) | 34 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L107) · [7](廊坊市养犬管理条例.lean#L11) · [第 8 条 · 日数余量](条文补录001.lean#L27) · [第 9 条 · 日数余量](条文补录001.lean#L42) · [第 10 条 · 义务](行为规范001.lean#L111) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 全部条件](条文补录001.lean#L57) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 14 条 · 期限余量](数值规则.lean#L11) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 日数余量](条文补录001.lean#L75) · [第 17 条 · 并列公开核对](条文补录2301.lean#L12) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 19 条 · 分项义务](条文补录301.lean#L31) · [第 20 条 · 分项义务](条文补录301.lean#L52) · [21](廊坊市养犬管理条例.lean#L35) · [第 22 条 · 层级权限核对](条文补录4701.lean#L28) · [第 23 条 · 立即办理](条文补录1201.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L15) · [第 25 条 · 并列义务](条文补录401.lean#L28) · [第 26 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 27 条 · 日数余量](条文补录001.lean#L91) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 29 条 · 责任转致核对](条文补录3301.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L105) · [第 31 条 · 罚款区间](条文补录001.lean#L125) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L141) |
| [廊坊市养老机构管理条例](原文/廊坊市养老机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d526eb5674993) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L118) · [5](廊坊市养老机构管理条例.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 工作日数余量](条文补录001.lean#L154) · [第 9 条 · 义务](行为规范001.lean#L122) · [第 10 条 · 分项义务](条文补录301.lean#L92) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L126) · [第 15 条 · 义务](行为规范001.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L134) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 18 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 义务](行为规范001.lean#L142) · [第 20 条 · 义务](行为规范001.lean#L146) · [第 21 条 · 义务](行为规范001.lean#L150) · [第 22 条 · 义务](行为规范001.lean#L154) · [第 23 条 · 义务](行为规范001.lean#L158) · [第 24 条 · 义务](行为规范001.lean#L162) · [第 25 条 · 义务](行为规范001.lean#L166) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 27 条 · 义务](行为规范001.lean#L170) · [第 28 条 · 义务](行为规范001.lean#L174) · [第 29 条 · 义务](行为规范001.lean#L178) · [第 30 条 · 义务](行为规范001.lean#L182) · [第 31 条 · 主体许可行为](条文补录901.lean#L12) · [第 32 条 · 加强工作](条文补录1701.lean#L25) · [第 33 条 · 数量下限](条文补录101.lean#L13) · [第 34 条 · 数量下限](条文补录101.lean#L29) · [第 35 条 · 义务](行为规范001.lean#L186) · [第 36 条 · 义务](行为规范001.lean#L190) · [第 37 条 · 义务](行为规范001.lean#L194) · [第 38 条 · 周期办理](条文补录1201.lean#L39) · [第 39 条 · 义务](行为规范001.lean#L198) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 42 条 · 罚款区间](条文补录001.lean#L168) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 44 条 · 法律法规转致](条文补录1001.lean#L104) · [45](廊坊市养老机构管理条例.lean#L35) · [46](施行日期.lean#L1) |
| [廊坊市农村人居环境治理条例](原文/廊坊市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034aed7e81463) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 3 条 · 并重原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L205) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L209) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 9 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [10](廊坊市农村人居环境治理条例.lean#L11) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 12 条 · 政策表述与方式](条文补录1901.lean#L13) · [第 13 条 · 并列三项任务](条文补录1101.lean#L104) · [第 14 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 15 条 · 义务](行为规范001.lean#L217) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 各级职责](条文补录701.lean#L40) · [第 18 条 · 分项禁止](条文补录301.lean#L131) · [第 19 条 · 义务](行为规范001.lean#L221) · [20](廊坊市农村人居环境治理条例.lean#L27) · [第 21 条 · 标准规范核对](条文补录1401.lean#L13) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 并列行为核对](条文补录2301.lean#L26) · [第 24 条 · 分项禁止](条文补录301.lean#L149) · [第 25 条 · 政策表述与资格](条文补录1901.lean#L41) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 27 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 28 条 · 统筹推进职责核对](条文补录2801.lean#L39) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 30 条 · 层级履行核对](条文补录4701.lean#L58) · [第 31 条 · 规定要求核对](条文补录1401.lean#L26) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L225) · [第 34 条 · 并列两项任务](条文补录1101.lean#L117) · [第 35 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 可选行为记录](条文补录9901.lean#L12) · [第 37 条 · 并列义务](条文补录401.lean#L67) · [第 38 条 · 义务](行为规范001.lean#L229) · [第 39 条 · 义务](行为规范001.lean#L233) · [第 40 条 · 法律法规转致](条文补录1001.lean#L117) · [第 41 条 · 罚款区间](数值规则.lean#L24) · [第 42 条 · 罚款上限](条文补录101.lean#L40) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 44 条 · 何时开始施行](条文补录001.lean#L191) |
| [廊坊市农村公路条例](原文/廊坊市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L169) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L240) · [第 5 条 · 义务](行为规范001.lean#L244) · [第 6 条 · 并列三项任务](条文补录1101.lean#L130) · [7](廊坊市农村公路条例.lean#L11) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 公示公开要求](条文补录2401.lean#L11) · [第 13 条 · 条件禁止](条文补录401.lean#L80) · [第 14 条 · 鼓励事项](条文补录1501.lean#L40) · [第 15 条 · 鼓励事项](条文补录1501.lean#L54) · [第 16 条 · 日数余量](条文补录001.lean#L204) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 禁止行为](条文补录001.lean#L218) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [21](廊坊市农村公路条例.lean#L27) · [第 22 条 · 并列三项任务](条文补录1101.lean#L143) · [第 23 条 · 义务](行为规范001.lean#L248) · [第 24 条 · 并列三项任务](条文补录1101.lean#L156) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 26 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 27 条 · 办理管理主体](条文补录2201.lean#L12) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 33 条 · 层级履行核对](条文补录4701.lean#L73) · [第 34 条 · 鼓励事项](条文补录1501.lean#L68) · [第 35 条 · 鼓励事项](条文补录1501.lean#L82) · [第 36 条 · 会同办理](条文补录1201.lean#L52) · [第 37 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 38 条 · 义务](行为规范001.lean#L252) · [第 39 条 · 并列两项任务](条文补录1101.lean#L169) · [第 40 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L256) · [第 42 条 · 并列两项任务](条文补录1101.lean#L182) · [第 43 条 · 鼓励事项](条文补录1501.lean#L96) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 45 条 · 罚款区间](数值规则.lean#L38) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 48 条 · 责任转致核对](条文补录3301.lean#L26) · [第 49 条 · 何时开始施行](条文补录001.lean#L235) |
| [廊坊市加强大气污染防治若干规定](原文/廊坊市加强大气污染防治若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L186) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [4](廊坊市加强大气污染防治若干规定.lean#L11) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 义务](行为规范001.lean#L263) · [第 8 条 · 并列两项任务](条文补录1101.lean#L195) · [第 9 条 · 并列行为核对](条文补录2301.lean#L54) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 分句条件义务](条文补录601.lean#L66) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 阶段义务](条文补录501.lean#L15) · [第 17 条 · 责任转致核对](条文补录3301.lean#L40) · [第 18 条 · 罚款区间](条文补录001.lean#L248) · [19](廊坊市加强大气污染防治若干规定.lean#L33) · [第 20 条 · 罚款区间](条文补录001.lean#L261) · [第 21 条 · 罚款区间](条文补录001.lean#L274) · [第 22 条 · 罚款区间](数值规则.lean#L53) · [第 23 条 · 何时开始施行](条文补录001.lean#L287) |
| [廊坊市国土绿化条例](原文/廊坊市国土绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600912d026cb) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 各级职责](条文补录701.lean#L79) · [第 7 条 · 办理程度核对](条文补录2501.lean#L39) · [第 8 条 · 规划方案核对](条文补录1401.lean#L39) · [第 9 条 · 数量下限](条文补录101.lean#L51) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 义务](行为规范001.lean#L270) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 义务](行为规范001.lean#L274) · [14](廊坊市国土绿化条例.lean#L11) · [第 15 条 · 层级履行核对](条文补录4701.lean#L88) · [第 16 条 · 符合要求核对](条文补录3801.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L110) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 办理管理主体](条文补录2201.lean#L25) · [第 21 条 · 层级履行核对](条文补录4701.lean#L103) · [22](廊坊市国土绿化条例.lean#L27) · [第 23 条 · 禁止](行为规范001.lean#L278) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 列举情形之一](条文补录301.lean#L220) · [第 26 条 · 禁止行为](条文补录001.lean#L300) · [第 27 条 · 义务](行为规范001.lean#L282) · [第 28 条 · 责任转致核对](条文补录3301.lean#L54) · [第 29 条 · 倍数罚款](条文补录101.lean#L69) · [第 30 条 · 倍数罚款](条文补录101.lean#L83) · [第 31 条 · 罚款区间](数值规则.lean#L66) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 33 条 · 何时开始施行](条文补录001.lean#L319) |
| [廊坊市市容和环境卫生条例](原文/廊坊市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 8 条 · 引导职责核对](条文补录2801.lean#L52) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [12](廊坊市市容和环境卫生条例.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L256) · [第 14 条 · 决定审批主体](条文补录2201.lean#L38) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 分项义务](条文补录301.lean#L275) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 20 条 · 禁止行为](条文补录001.lean#L332) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 正向行为及其限定核对](条文补录14202.lean#L12) · [第 23 条 · 普遍禁止](条文补录701.lean#L92) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 25 条 · 并列原则核对](条文补录1401.lean#L52) · [第 26 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 27 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L12) · [第 28 条 · 及时办理](条文补录1201.lean#L78) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 两项禁止](条文补录601.lean#L92) · [第 32 条 · 罚款区间](条文补录001.lean#L349) · [第 33 条 · 罚款区间](条文补录001.lean#L362) · [34](廊坊市市容和环境卫生条例.lean#L38) · [第 35 条 · 罚款区间](条文补录001.lean#L375) · [第 36 条 · 罚款区间](数值规则.lean#L79) · [第 37 条 · 罚款区间](条文补录001.lean#L388) · [第 38 条 · 罚款区间](条文补录001.lean#L403) · [第 39 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 40 条 · 罚款区间](条文补录001.lean#L419) · [第 41 条 · 罚款区间](条文补录001.lean#L432) · [第 42 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 43 条 · 罚款区间](条文补录001.lean#L446) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 46 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 47 条 · 何时开始施行](条文补录001.lean#L459) |
| [廊坊市志愿服务促进条例](原文/廊坊市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L295) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 鼓励事项](条文补录1501.lean#L124) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 分句条件义务](条文补录601.lean#L105) · [第 18 条 · 阶段义务](条文补录501.lean#L54) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [20](廊坊市志愿服务促进条例.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L289) · [第 22 条 · 阶段义务](条文补录501.lean#L67) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 24 条 · 任一情形](条文补录001.lean#L472) · [第 25 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 26 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 27 条 · 条件义务](条文补录401.lean#L171) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L125) · [30](廊坊市志愿服务促进条例.lean#L56) · [31](廊坊市志愿服务促进条例.lean#L28) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 33 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 34 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 35 条 · 义务](行为规范001.lean#L293) · [第 36 条 · 规定要求核对](条文补录1401.lean#L65) · [第 37 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 38 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 40 条 · 法律法规转致](条文补录1001.lean#L208) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L493) |
| [廊坊市快递市场管理条例](原文/廊坊市快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198411ad9019863372bd82c0f) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](廊坊市快递市场管理条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 层级履行核对](条文补录4701.lean#L118) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 并列三项任务](条文补录1101.lean#L208) · [第 11 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 12 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 14 条 · 鼓励事项](条文补录1501.lean#L152) · [第 15 条 · 义务](行为规范001.lean#L300) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 分句条件禁止](条文补录601.lean#L118) · [第 18 条 · 提前量](条文补录101.lean#L97) · [第 19 条 · 数量下限](条文补录101.lean#L110) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [21](廊坊市快递市场管理条例.lean#L34) · [第 22 条 · 期限余量](数值规则.lean#L92) · [第 23 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 24 条 · 义务](行为规范001.lean#L304) · [第 25 条 · 并列三项任务](条文补录1101.lean#L221) · [第 26 条 · 普遍禁止](条文补录701.lean#L105) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 禁止行为与对象同案核对](条文补录14202.lean#L28) · [第 30 条 · 并列三项任务](条文补录1101.lean#L234) · [第 31 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 32 条 · 义务](行为规范001.lean#L308) · [第 33 条 · 标准规范核对](条文补录1401.lean#L91) · [第 34 条 · 条件义务](条文补录401.lean#L197) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 38 条 · 义务](行为规范001.lean#L312) · [第 39 条 · 数量下限](条文补录101.lean#L122) · [第 40 条 · 义务](行为规范001.lean#L316) · [第 41 条 · 义务](行为规范001.lean#L320) · [第 42 条 · 及时办理](条文补录1201.lean#L117) · [第 43 条 · 罚款区间](条文补录001.lean#L506) · [第 44 条 · 罚款区间](条文补录001.lean#L522) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 46 条 · 责任转致核对](条文补录3301.lean#L68) · [第 47 条 · 何时开始施行](条文补录001.lean#L539) |
| [廊坊市教育设施规划建设管理条例](原文/廊坊市教育设施规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019642c6191b6b16) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 6 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 8 条 · 周期办理](条文补录1201.lean#L130) · [9](廊坊市教育设施规划建设管理条例.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L117) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 并列行动分别核对](条文补录6001.lean#L85) · [第 13 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 14 条 · 征求职责核对](条文补录2801.lean#L78) · [第 15 条 · 职责分工事项](条文补录801.lean#L101) · [16](廊坊市教育设施规划建设管理条例.lean#L36) · [第 17 条 · 期限余量](数值规则.lean#L106) · [第 18 条 · 禁止](行为规范001.lean#L327) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 20 条 · 普遍禁止](条文补录701.lean#L118) · [第 21 条 · 组织活动](条文补录1701.lean#L77) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 23 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 24 条 · 法律法规转致](条文补录1001.lean#L234) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 26 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L552) |
| [廊坊市文明行为促进条例](原文/廊坊市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L312) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 村居委员会职责](条文补录701.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 9 条 · 义务](行为规范001.lean#L334) · [10](廊坊市文明行为促进条例.lean#L11) · [第 11 条 · 分项禁止](条文补录301.lean#L328) · [第 12 条 · 分项禁止](条文补录301.lean#L351) · [第 13 条 · 分项禁止](条文补录301.lean#L372) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 15 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 17 条 · 并列义务](条文补录401.lean#L210) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 19 条 · 组织开展活动](条文补录1701.lean#L90) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L155) · [21](廊坊市文明行为促进条例.lean#L45) · [第 22 条 · 并列三项任务](条文补录1101.lean#L247) · [第 23 条 · 义务](行为规范001.lean#L338) · [第 24 条 · 并列两项任务](条文补录1101.lean#L260) · [第 25 条 · 并列两项任务](条文补录1101.lean#L273) · [第 26 条 · 义务](行为规范001.lean#L342) · [第 27 条 · 并列五项任务](条文补录1101.lean#L286) · [第 28 条 · 并列五项任务](条文补录1101.lean#L299) · [第 29 条 · 并列两项任务](条文补录1101.lean#L312) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 31 条 · 罚款区间](条文补录001.lean#L565) · [第 32 条 · 罚款区间](数值规则.lean#L119) · [33](廊坊市文明行为促进条例.lean#L85) · [第 34 条 · 任一情形](条文补录001.lean#L579) · [第 35 条 · 任一情形](条文补录001.lean#L597) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 39 条 · 法律法规转致](条文补录1001.lean#L273) · [第 40 条 · 何时开始施行](条文补录14201.lean#L14) |
| [廊坊市院前医疗急救服务条例](原文/廊坊市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9) | 56 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [6](廊坊市院前医疗急救服务条例.lean#L54) · [第 7 条 · 义务](行为规范001.lean#L349) · [第 8 条 · 组织活动](条文补录1701.lean#L116) · [9](廊坊市院前医疗急救服务条例.lean#L73) · [第 10 条 · 同一办理主体的机构身份与可选事项记录](条文补录17601.lean#L10) · [11](廊坊市院前医疗急救服务条例.lean#L91) · [第 12 条 · 分项义务](条文补录301.lean#L395) · [第 13 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 14 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 15 条 · 规定要求核对](条文补录1401.lean#L130) · [第 16 条 · 义务](行为规范001.lean#L353) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L48) · [18](廊坊市院前医疗急救服务条例.lean#L111) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 20 条 · 义务](行为规范001.lean#L357) · [第 21 条 · 规划方案核对](条文补录1401.lean#L143) · [第 22 条 · 分句条件义务](条文补录601.lean#L170) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L66) · [第 24 条 · 义务](行为规范001.lean#L361) · [第 25 条 · 周期办理](条文补录1201.lean#L143) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L84) · [第 27 条 · 并列义务](条文补录401.lean#L223) · [第 28 条 · 义务](行为规范001.lean#L365) · [第 29 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L102) · [第 30 条 · 义务](行为规范001.lean#L369) · [第 31 条 · 义务与禁止](条文补录601.lean#L183) · [第 32 条 · 义务](行为规范001.lean#L373) · [第 33 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L120) · [第 34 条 · 首项核对可选方式](条文补录17501.lean#L33) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 36 条 · 条件义务](条文补录401.lean#L236) · [第 37 条 · 可选办理方式](条文补录3101.lean#L12) · [第 38 条 · 首项核对权利行使](条文补录17501.lean#L54) · [39](廊坊市院前医疗急救服务条例.lean#L11) · [第 40 条 · 禁止行为](条文补录001.lean#L614) · [第 41 条 · 并列两项任务](条文补录1101.lean#L325) · [第 42 条 · 标准规范核对](条文补录1401.lean#L156) · [第 43 条 · 鼓励事项](条文补录1501.lean#L166) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [45](廊坊市院前医疗急救服务条例.lean#L28) · [第 46 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 47 条 · 周期办理](条文补录1201.lean#L169) · [第 48 条 · 义务](行为规范001.lean#L377) · [第 49 条 · 法律法规转致](条文补录1001.lean#L286) · [第 50 条 · 并列义务](条文补录401.lean#L249) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 52 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 53 条 · 罚款区间](数值规则.lean#L132) · [第 54 条 · 罚款区间](条文补录001.lean#L634) · [第 55 条 · 罚款区间](条文补录001.lean#L649) · [第 56 条 · 何时开始施行](条文补录001.lean#L666) |
| [廊坊市餐厨废弃物管理条例](原文/廊坊市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee63d81a23c67) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L416) · [3](廊坊市餐厨废弃物管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L384) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 9 条 · 数量下限](条文补录101.lean#L134) · [第 10 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 11 条 · 分项义务](条文补录301.lean#L432) · [第 12 条 · 分项义务](条文补录301.lean#L455) · [第 13 条 · 分项义务](条文补录301.lean#L477) · [第 14 条 · 义务](行为规范001.lean#L388) · [第 15 条 · 义务](行为规范001.lean#L392) · [第 16 条 · 义务与禁止](条文补录601.lean#L196) · [第 17 条 · 主体权利行使](条文补录901.lean#L25) · [第 18 条 · 罚款区间](数值规则.lean#L145) · [第 19 条 · 罚款区间](条文补录001.lean#L679) · [20](廊坊市餐厨废弃物管理条例.lean#L30) · [第 21 条 · 法律法规转致](条文补录1001.lean#L312) · [第 22 条 · 何时开始施行](条文补录001.lean#L693) |

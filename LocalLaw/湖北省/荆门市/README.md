# 荆门市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 545 / 545 个可计条号，其中 533 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [荆门市农业面源污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二十一条　农药销售者应当向农药购买者开具农药销售处方单，指导农药购买者科学选购与正确使用农药，并将农药销售处方单纳入农药销售台账管理。

[第 21 条 · 农药销售者的单据和台账义务 · 查看 Lean 形式化](荆门市农业面源污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农药销售者的单据和台账义务。销售者须开具农药销售处方单，指导购买者科学选购和正确使用，并将单据纳入销售台账。 -/
def salesDutiesMet (issued selectionGuidance useGuidance inLedger : Bool) : Prop :=
  issued = true ∧ selectionGuidance = true ∧ useGuidance = true ∧ inLedger = true

theorem salesDutiesRequireLedger (i s u l : Bool)
    (h : salesDutiesMet i s u l) : l = true := h.2.2.2

example : salesDutiesMet true true true true := by unfold salesDutiesMet; decide
example : ¬ salesDutiesMet true true true false := by unfold salesDutiesMet; decide
```

</details>

### [荆门市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二十二条　禁止下列影响街面秩序的行为：
> （一）在城市道路和步行街、商业集中区等重点街区组织商业游行、散发宣传品、兜售物品；
> （二）在城市道路两侧临街门店前搭建不符合城市容貌标准的移动式遮阳篷、遮雨篷等设施；
> （三）在城市主要街道和重点区域设置废旧物品回收站点。
> 对影响街面秩序的城市乞讨人员，城市管理、公安、民政等有关部门应当按照各自职责做好管理、救助工作。

[第 22 条 · 第一款第二项临街门店前设施 · 查看 Lean 形式化](荆门市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第二项临街门店前设施。禁止在城市道路两侧临街门店前搭建不符合城市容貌标准的移动式遮阳篷、遮雨篷等设施。 -/
def canopyProhibited (atStreetShop coveredFacility meetsStandard : Bool) : Prop :=
  atStreetShop = true ∧ coveredFacility = true ∧ meetsStandard = false

theorem compliantCanopyNotProhibited (s f : Bool) : ¬ canopyProhibited s f true := by
  intro h
  cases h.2.2

example : canopyProhibited true true false := by unfold canopyProhibited; decide
example : ¬ canopyProhibited false true false := by unfold canopyProhibited; decide
```

</details>

> 第三十一条　在噪声敏感建筑物集中区域，禁止夜间进行产生噪声的建筑施工作业，但是抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。
> 因特殊需要必须连续施工作业的，应当依法取得住房和城乡建设主管部门出具的连续施工作业证明，并在施工现场显著位置公示或者以其他方式公告附近居民。

[第 31 条 · 第一款夜间建筑施工禁止及例外 · 查看 Lean 形式化](荆门市城市管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款夜间建筑施工禁止及例外。噪声敏感建筑物集中区域内禁止夜间进行产生噪声的建筑施工，抢修、抢险或因工艺要求或其他特殊需要必须连续施工的除外。 -/
def nightConstructionProhibited
    (sensitiveArea night noisy emergencyRepair emergencyResponse continuousRequired : Bool) : Prop :=
  sensitiveArea = true ∧ night = true ∧ noisy = true ∧
    emergencyRepair = false ∧ emergencyResponse = false ∧ continuousRequired = false

theorem nightConstructionProhibited_iff (r e c : Bool) :
    nightConstructionProhibited true true true r e c ↔
      r = false ∧ e = false ∧ c = false := by
  simp [nightConstructionProhibited]

example : nightConstructionProhibited true true true false false false := by
  unfold nightConstructionProhibited
  decide
example : ¬ nightConstructionProhibited true true true false true false := by
  unfold nightConstructionProhibited
  decide
```

</details>

> 第四十五条　自然资源主管部门应当对未取得建设工程规划许可证、乡村建设规划许可证或者未按照建设工程规划许可证、乡村建设规划许可证规定建设的行为进行核实认定。对认定为违法建设行为的，应当区分是否可以采取改正措施消除对规划实施影响的情形。

[第 45 条 · 规划许可证相关违法建设的核实认定 · 查看 Lean 形式化](荆门市城市管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划许可证相关违法建设的核实认定。主管部门对缺少应具备的规划许可证或未按许可证规定建设的行为进行核实认定。 -/
def mustVerifyConstruction (requiredPermitHeld compliesWithPermit : Bool) : Prop :=
  requiredPermitHeld = false ∨ compliesWithPermit = false

theorem permitDeviationRequiresVerification (held : Bool) :
    mustVerifyConstruction held false := Or.inr rfl

example : mustVerifyConstruction false true := by unfold mustVerifyConstruction; decide
example : ¬ mustVerifyConstruction true true := by unfold mustVerifyConstruction; decide
```

</details>

### [荆门市实施《湖北省非物质文化遗产条例》办法](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759)

索引公布日 2022-01-13，施行日 2022-05-01。

> 第一条　为了有效实施《湖北省非物质文化遗产条例》，在本行政区域内做好非物质文化遗产保护、保存工作，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。在本行政区域内落实省条例所涉非遗保护和保存两项目的。 -/
def fulfillsLocalHeritageAims (protectsHeritage preservesHeritage : Bool) : Bool :=
  protectsHeritage && preservesHeritage

theorem fulfillsLocalHeritageAimsRequiresPreservesHeritage (protectsHeritage : Bool) :
    fulfillsLocalHeritageAims protectsHeritage false = false := by
  cases protectsHeritage <;> rfl

example : fulfillsLocalHeritageAims true true = true := by decide
example : fulfillsLocalHeritageAims true false = false := by decide
```

</details>

> 第二条　本办法所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
> （一）传统口头文学以及作为其载体的语言；
> （二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
> （三）传统技艺、医药和历法；
> （四）传统礼仪、节庆等民俗；
> （五）传统体育和游艺；
> （六）其他非物质文化遗产。

[第 2 条 · 传统文化表现形式的定义部分 · 查看 Lean 形式化](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统文化表现形式的定义部分。传统表现形式须世代相传，并为相关族群视为其文化遗产的组成部分。 -/
def qualifiesTraditionalExpression (passedDown recognizedAsHeritage : Bool) : Bool :=
  passedDown && recognizedAsHeritage

theorem qualifiesTraditionalExpressionRequiresRecognizedAsHeritage (passedDown : Bool) :
    qualifiesTraditionalExpression passedDown false = false := by
  cases passedDown <;> rfl

example : qualifiesTraditionalExpression true true = true := by decide
example : qualifiesTraditionalExpression true false = false := by decide
```

</details>

> 第三条　非物质文化遗产保护、保存工作应当坚持以社会主义核心价值观为引领，坚持党委领导、政府负责、部门协同、社会参与，贯彻保护为主、抢救第一、合理利用、传承发展的方针。

[第 3 条 · 工作责任体制 · 查看 Lean 形式化](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作责任体制。责任体制包括政府负责和部门协同。 -/
def meetsCoordinationRequirements (governmentResponsible departmentsCoordinate : Bool) : Bool :=
  governmentResponsible && departmentsCoordinate

theorem meetsCoordinationRequirementsRequiresDepartmentsCoordinate (governmentResponsible : Bool) :
    meetsCoordinationRequirements governmentResponsible false = false := by
  cases governmentResponsible <;> rfl

example : meetsCoordinationRequirements true true = true := by decide
example : meetsCoordinationRequirements true false = false := by decide
```

</details>

> 第二十条　对存续状态较好、具有市场需求和开发潜力的传统技艺、传统美术和传统医药药物炮制类的非物质文化遗产代表性项目，县级以上人民政府及其文化主管部门应当采取下列措施实行生产性保护：
> （一）制定非物质文化遗产代表性项目生产性保护示范基地管理办法；
> （二）指导实施生产性保护的单位和个人挖掘、整理、研究传统工艺和核心技艺；
> （三）支持实施生产性保护的单位和个人创新设计，开发适应时代需求的产品和服务；
> （四）协助实施生产性保护的单位和个人宣传、展示、推介相关文化产品和文化服务。

[第 20 条 · 生产性保护的行政措施 · 查看 Lean 形式化](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产性保护的行政措施。行政措施包括制定示范基地管理办法及协助宣传展示推介。 -/
def meetsProductiveProtectionMeasures (issuesBaseRules assistsPromotion : Bool) : Bool :=
  issuesBaseRules && assistsPromotion

theorem meetsProductiveProtectionMeasuresRequiresAssistsPromotion (issuesBaseRules : Bool) :
    meetsProductiveProtectionMeasures issuesBaseRules false = false := by
  cases issuesBaseRules <;> rfl

example : meetsProductiveProtectionMeasures true true = true := by decide
example : meetsProductiveProtectionMeasures true false = false := by decide
```

</details>

> 第二十一条　中医药、药品监督主管部门应当配合文化主管部门做好非物质文化遗产传统医药类代表性项目的认定、保护工作，支持依法使用应用非物质文化遗产传统医药类代表性项目中的传统工艺配制的中药制剂。

[第 21 条 · 主管部门协作 · 查看 Lean 形式化](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门协作。中医药、药品监督主管部门应配合文化主管部门开展认定和保护。 -/
def cooperatesOnHeritageProjects (assistsRecognition assistsProtection : Bool) : Bool :=
  assistsRecognition && assistsProtection

theorem cooperatesOnHeritageProjectsRequiresAssistsProtection (assistsRecognition : Bool) :
    cooperatesOnHeritageProjects assistsRecognition false = false := by
  cases assistsRecognition <;> rfl

example : cooperatesOnHeritageProjects true true = true := by decide
example : cooperatesOnHeritageProjects true false = false := by decide
```

</details>

### [荆门市屈家岭遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd)

索引公布日 2022-10-27，施行日 2023-01-01。

> 第五条　市文物主管部门应当指导、监督屈家岭遗址保护工作，京山市文物主管部门应当协助做好屈家岭遗址保护工作。
> 市、京山市发展和改革、教育、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水利和湖泊、农业农村、应急管理、市场监督管理、乡村振兴等主管部门和屈家岭管理区管理委员会所属相关管理机构，应当在各自职责范围内，做好与屈家岭遗址保护相关的工作。

[第 5 条 · 市文物主管部门职责 · 查看 Lean 形式化](荆门市屈家岭遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市文物主管部门职责。市文物主管部门承担指导和监督两项职责。 -/
def fulfillsMunicipalHeritageDuties (providesGuidance providesOversight : Bool) : Bool :=
  providesGuidance && providesOversight

theorem fulfillsMunicipalHeritageDutiesRequiresProvidesOversight (providesGuidance : Bool) :
    fulfillsMunicipalHeritageDuties providesGuidance false = false := by
  cases providesGuidance <;> rfl

example : fulfillsMunicipalHeritageDuties true true = true := by decide
example : fulfillsMunicipalHeritageDuties true false = false := by decide
```

</details>

> 第十四条　在屈家岭遗址保护范围内，禁止从事下列活动：
> （一）擅自进行与屈家岭遗址保护无关的建设工程或者爆破、钻探、挖掘等作业；
> （二）进行打井、挖塘、挖渠、取土、垦荒、深翻土地、平整土丘、建坟、立碑、焚烧等危害屈家岭遗址安全的活动；
> （三）种植危害屈家岭遗址地下文物安全的植物；
> （四）刻划、涂污或者以其他方式损坏文物；
> （五）法律、法规禁止的其他活动。

[第 14 条 · 损坏文物的禁令 · 查看 Lean 形式化](荆门市屈家岭遗址保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损坏文物的禁令。在屈家岭遗址保护范围内实施损坏文物的行为，落入第四项禁令。 -/
def coveredByDamageProhibition (withinProtectedArea damagesRelic : Bool) : Bool :=
  withinProtectedArea && damagesRelic

theorem coveredByDamageProhibitionRequiresDamagesRelic (withinProtectedArea : Bool) :
    coveredByDamageProhibition withinProtectedArea false = false := by
  cases withinProtectedArea <;> rfl

example : coveredByDamageProhibition true true = true := by decide
example : coveredByDamageProhibition true false = false := by decide
```

</details>

### [荆门市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce)

索引公布日 2021-10-20，施行日 2022-03-01。

> 第十六条　维护乡村文明，遵守下列行为规范：
> （一）保持房前屋后、村庄道路干净、整洁，及时清理畜禽粪便，不随意堆放土石、柴草等杂物。
> （二）不违法建造住宅及其附属设施。
> （三）不使用国家明令禁止使用的农业投入品，不违法处理秸秆、废弃农用薄膜、农药包装废弃物等农业固体废物。
> （四）不组织、参加封建迷信、非法宗教活动，不组织、利用宗族势力破坏农村社会秩序。
> （五）其他维护乡村文明的行为规范。

[第 16 条 · 第一项乡村环境行为规范 · 查看 Lean 形式化](荆门市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项乡村环境行为规范。房前屋后、村庄道路保持整洁，及时清理畜禽粪便，且不得随意堆放杂物。 -/
def ruralCleanliness (homeArea roads timelyCleanup noRandomPiles : Bool) : Prop :=
  homeArea = true ∧ roads = true ∧ timelyCleanup = true ∧ noRandomPiles = true

theorem ruralCleanliness_iff (h r t p : Bool) :
    ruralCleanliness h r t p ↔ h = true ∧ r = true ∧ t = true ∧ p = true := Iff.rfl

example : ruralCleanliness true true true true := by unfold ruralCleanliness; decide
example : ¬ ruralCleanliness true false true true := by unfold ruralCleanliness; decide
```

</details>

> 第二十条　维护校园文明，遵守下列行为规范：
> （1） 遵守教师职业道德规范，不对学生实施体罚、变相体罚或者其他侮辱人格尊严的行为，不违规有偿补课。
> （二）遵守学生守则，不实施欺凌、暴力行为。
> （三）不将非教学、科研所需的易燃易爆物品、有毒有害物品、管制器具等物品带入校园内。
> （四）不在教学区域和教学时间内使用非教学用途的电子设备。
> （五）依法处理学生纠纷或者校园安全事故，不侮辱、殴打学生或者教师及其他教育工作者。
> （六）其他维护校园文明的行为规范。

[第 20 条 · 第一、二、四项校园行为规范 · 查看 Lean 形式化](荆门市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二、四项校园行为规范。教师遵守职业道德且不实施所列行为，学生遵守守则且不实施欺凌或暴力，教学区域和教学时间内不使用非教学用途的电子设备。 -/
def teacherConductComplies (ethics corporal disguised humiliating paidTutoringViolation : Bool) : Bool :=
  ethics && !(corporal || disguised || humiliating || paidTutoringViolation)

def studentConductComplies (code bullying violence : Bool) : Bool :=
  code && !(bullying || violence)

def deviceUseComplies (teachingArea teachingTime nonTeachingUse : Bool) : Bool :=
  !(teachingArea && teachingTime && nonTeachingUse)

theorem nonTeachingDeviceDuringClassViolatesRule :
    deviceUseComplies true true true = false := by rfl

example : deviceUseComplies true true false = true := by rfl
example : deviceUseComplies true false true = true := by rfl
example : teacherConductComplies true false true false false = false := by rfl
example : studentConductComplies true false false = true := by rfl
```

</details>

> 第二十四条　政务服务单位、医疗机构、金融机构、公共服务企业等应当合理设置服务网点、服务窗口，张贴服务标识，优化办事流程，健全投诉处理机制，规范服务行为，提供便利、高效的服务。

[第 24 条 · 服务单位的网点、流程和投诉机制 · 查看 Lean 形式化](荆门市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务单位的网点、流程和投诉机制。服务单位应合理设置网点和窗口，张贴服务标识，优化办事流程，健全投诉处理机制。 -/
def serviceArrangements (sites windows signs processes complaints : Bool) : Prop :=
  sites = true ∧ windows = true ∧ signs = true ∧ processes = true ∧ complaints = true

theorem missingServiceSigns (s w p c : Bool) : ¬ serviceArrangements s w false p c := by
  intro h
  cases h.2.2.1

example : serviceArrangements true true true true true := by unfold serviceArrangements; decide
example : ¬ serviceArrangements true true true true false := by unfold serviceArrangements; decide
```

</details>

> 第三十条　对无偿献血表现突出者、无偿捐献造血干细胞者、无偿捐献人体器官者，应当依法给予表彰奖励。
> 无偿献血和无偿捐献造血干细胞、人体器官的，本人及其亲属可以在临床用血、造血干细胞移植、人体器官移植等方面，依法获得优先、优惠待遇。

[第 30 条 · 第一款依法表彰奖励 · 查看 Lean 形式化](荆门市文明行为促进条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款依法表彰奖励。适用对象为无偿献血表现突出者、无偿捐献造血干细胞者和无偿捐献人体器官者。 -/
def recognitionRequired
    (outstandingVoluntaryBloodDonation voluntaryStemCellDonation voluntaryOrganDonation : Bool) :
    Bool :=
  outstandingVoluntaryBloodDonation || voluntaryStemCellDonation || voluntaryOrganDonation

theorem outstandingVoluntaryBloodDonationRequiresRecognition (stemCell organ : Bool) :
    recognitionRequired true stemCell organ = true := by rfl

example : recognitionRequired false false true = true := by rfl
example : recognitionRequired false false false = false := by rfl
```

</details>

### [荆门市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6)

索引公布日 2025-08-05，施行日 2025-11-01。

> 第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯意愿征询工作。
> 村民委员会、居民委员会、业主委员会等，协助业主征求所在住宅单元其他业主意见。

[第 7 条 · 意愿征询的启动 · 查看 Lean 形式化](荆门市既有住宅加装电梯条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 意愿征询的启动。一户申请即可启动所属住宅单元的意愿征询。 -/
def triggersUnitConsultation (householdApplied sameResidentialUnit : Bool) : Bool :=
  householdApplied && sameResidentialUnit

theorem triggersUnitConsultationRequiresSameResidentialUnit (householdApplied : Bool) :
    triggersUnitConsultation householdApplied false = false := by
  cases householdApplied <;> rfl

example : triggersUnitConsultation true true = true := by decide
example : triggersUnitConsultation true false = false := by decide
```

</details>

> 第二十九条　阻挠、破坏既有住宅加装电梯活动，构成违反治安管理行为的，由公安机关依法处理。

[第 29 条 · 移由公安机关依法处理 · 查看 Lean 形式化](荆门市既有住宅加装电梯条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移由公安机关依法处理。阻挠或破坏活动且构成违反治安管理行为的，由公安机关依法处理。 -/
def triggersPoliceHandling (obstructsOrDamagesActivity constitutesPublicOrderViolation : Bool) : Bool :=
  obstructsOrDamagesActivity && constitutesPublicOrderViolation

theorem triggersPoliceHandlingRequiresConstitutesPublicOrderViolation (obstructsOrDamagesActivity : Bool) :
    triggersPoliceHandling obstructsOrDamagesActivity false = false := by
  cases obstructsOrDamagesActivity <;> rfl

example : triggersPoliceHandling true true = true := by decide
example : triggersPoliceHandling true false = false := by decide
```

</details>

### [荆门市民用建筑装饰装修管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326)

索引公布日 2023-10-27，施行日 2023-10-27。

> 第二条　在本市实行城市化管理区域内从事民用建筑装饰装修活动，实施对民用建筑装饰装修活动的监督管理，应当遵守本条例。
> 抢险救灾及其他临时性房屋建筑和村庄规划范围内自建二层以下住宅的装饰装修活动，不适用本条例。

[第 2 条 · 城市化管理区域内民用建筑装饰装修活动的适用范围 · 查看 Lean 形式化](荆门市民用建筑装饰装修管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市化管理区域内民用建筑装饰装修活动的适用范围。城市化管理区域内的民用建筑装饰装修活动原则上适用本条例，抢险救灾及其他临时性房屋建筑与村庄规划范围内自建二层以下住宅的装修活动除外。 -/
def renovationCovered
    (urbanManaged emergencyBuilding temporaryBuilding villagePlan selfBuilt residence atMostTwoFloors : Bool) : Prop :=
  urbanManaged = true ∧ emergencyBuilding = false ∧ temporaryBuilding = false ∧
    ¬ (villagePlan = true ∧ selfBuilt = true ∧ residence = true ∧ atMostTwoFloors = true)

theorem villageSelfBuiltHousingExcluded (u e t : Bool) :
    ¬ renovationCovered u e t true true true true := by
  intro h
  exact h.2.2.2 ⟨rfl, rfl, rfl, rfl⟩

example : renovationCovered true false false true true true false := by unfold renovationCovered; decide
example : ¬ renovationCovered true false false true true true true := by unfold renovationCovered; decide
```

</details>

> 第十一条　未经原设计单位或者具有相应资质等级的设计单位提出设计方案，不得有下列变动建筑主体和承重结构的行为：
> （一）拆除承重梁、柱、板、墙；
> （二）在承重墙上开凿壁柜、开凿门窗；
> （三）在楼板开凿或者扩大洞口；
> （四）在承重梁、柱上开槽或者打孔；
> （五）其他变动建筑主体和承重结构的行为。

[第 11 条 · 变动建筑主体和承重结构的设计方案条件 · 查看 Lean 形式化](荆门市民用建筑装饰装修管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变动建筑主体和承重结构的设计方案条件。列明的主体和承重结构变动须由原设计单位或具有相应资质等级的设计单位提出设计方案。 -/
def structuralAlterationBarred (coveredAlteration originalDesign qualifiedDesign : Bool) : Prop :=
  coveredAlteration = true ∧ originalDesign = false ∧ qualifiedDesign = false

theorem qualifiedDesignSatisfiesCondition (c o : Bool) :
    ¬ structuralAlterationBarred c o true := by
  intro h
  cases h.2.2

example : structuralAlterationBarred true false false := by unfold structuralAlterationBarred; decide
example : ¬ structuralAlterationBarred true true false := by unfold structuralAlterationBarred; decide
```

</details>

> 第十七条　办理住宅装饰装修登记的单位应当书面告知装饰装修人有关住宅装饰装修的禁止事项、施工时间、垃圾处置等规定。

[第 17 条 · 住宅装饰装修登记单位书面告知 · 查看 Lean 形式化](荆门市民用建筑装饰装修管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅装饰装修登记单位书面告知。登记单位应当书面告知禁止事项、施工时间和垃圾处置等规定。 -/
def renovationNoticeComplete (written prohibitions hours waste : Bool) : Prop :=
  written = true ∧ prohibitions = true ∧ hours = true ∧ waste = true

theorem oralNoticeInsufficient (p h w : Bool) :
    ¬ renovationNoticeComplete false p h w := by
  intro notice
  cases notice.1

example : renovationNoticeComplete true true true true := by unfold renovationNoticeComplete; decide
example : ¬ renovationNoticeComplete true true false true := by unfold renovationNoticeComplete; decide
```

</details>

> 第二十五条　依法可以不办理施工许可的公共建筑装饰装修工程，除适用本条例第二十三条的规定之外，同时适用本条例有关住宅装饰装修的管理规定。

[第 25 条 · 不需施工许可的公共建筑装饰装修工程 · 查看 Lean 形式化](荆门市民用建筑装饰装修管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不需施工许可的公共建筑装饰装修工程。公共建筑装饰装修工程依法可以不办理施工许可的，适用第二十三条以及本条例有关住宅装饰装修的管理规定。 -/
def additionalRulesUnderArticle25 (publicBuildingRenovation permitExempt : Bool) :
    List String :=
  if publicBuildingRenovation && permitExempt then ["第二十三条", "有关住宅装饰装修的管理规定"]
  else []

theorem permitExemptPublicRenovationFollowsBothRules :
    additionalRulesUnderArticle25 true true = ["第二十三条", "有关住宅装饰装修的管理规定"] := by rfl

example : additionalRulesUnderArticle25 true true =
    ["第二十三条", "有关住宅装饰装修的管理规定"] := by rfl
example : additionalRulesUnderArticle25 true false = [] := by rfl
example : additionalRulesUnderArticle25 false true = [] := by rfl
```

</details>

### [荆门市沮漳河流域保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第二十六条　县级以上人民政府农业农村、生态环境、自然资源和城乡建设等部门应当推行农药、化肥等农业投入品减量化使用和农业废弃物资源化利用，开展测土配方施肥，推广有机肥、高效低毒低残留农药的使用，推广生物防治、物理防治等绿色防控技术；开展废旧农用薄膜、农药包装废弃物等的回收和无害化处理，防治农业面源污染。

[第 26 条 · 县级以上人民政府有关部门的废旧农膜和农药包装废弃物回收处理职责 · 查看 Lean 形式化](荆门市沮漳河流域保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级以上人民政府有关部门的废旧农膜和农药包装废弃物回收处理职责。对适用部门，回收及无害化处理废旧农用薄膜、农药包装废弃物均是该款要求。 -/
def wasteManagementDutyMet
    (coveredDepartment filmCollected filmSafelyTreated
      packagingCollected packagingSafelyTreated : Bool) : Bool :=
  !coveredDepartment ||
    (filmCollected && filmSafelyTreated && packagingCollected && packagingSafelyTreated)

theorem collectionAloneDoesNotFulfillDuty :
    wasteManagementDutyMet true true false true false = false := by decide

example : wasteManagementDutyMet true true true true true = true := by decide
example : wasteManagementDutyMet true true true false true = false := by decide
```

</details>

> 第三十七条　漳河水库的水体水质，按照国家《地表水环境质量标准》Ⅰ类标准的目标采取保护和污染防治措施。

[第 37 条 · 漳河水库水体水质保护和污染防治措施的目标 · 查看 Lean 形式化](荆门市沮漳河流域保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 漳河水库水体水质保护和污染防治措施的目标。漳河水库的水质保护措施和污染防治措施均按国家地表水环境质量标准Ⅰ类目标采取。 -/
def reservoirMeasureTargetsMet
    (isZhangheReservoir protectionTargetsClassOne pollutionControlTargetsClassOne : Bool) : Bool :=
  !isZhangheReservoir || (protectionTargetsClassOne && pollutionControlTargetsClassOne)

theorem bothMeasuresRequireClassOneTarget :
    reservoirMeasureTargetsMet true true false = false ∧
    reservoirMeasureTargetsMet true false true = false := by decide

example : reservoirMeasureTargetsMet true true true = true := by decide
example : reservoirMeasureTargetsMet true false false = false := by decide
```

</details>

### [荆门市苏家垄遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83)

索引公布日 2026-04-09，施行日 2026-06-13。

> 第十条　在苏家垄遗址保护范围内，禁止从事下列活动：
> （一）未经批准进行与苏家垄遗址保护无关的建设工程或者爆破、钻探、挖掘等作业；
> （二）进行采砂、采石、打井、建坟、挖建沟渠池塘、深翻土地等影响苏家垄遗址安全的活动；
> （三）种植危害苏家垄遗址地下文物安全的深根植物；
> （四）刻划、涂污或者以其他方式故意损坏文物；
> （五）法律、法规禁止的其他活动。

[第 10 条 · 遗址保护范围内与保护无关的建设工程 · 查看 Lean 形式化](荆门市苏家垄遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗址保护范围内与保护无关的建设工程。工程位于保护范围内、与遗址保护无关且未经批准时，触发第一项建设工程禁令。 -/
def unrelatedConstructionProhibited
    (withinProtectionArea relatedToProtection approved : Bool) : Bool :=
  withinProtectionArea && !relatedToProtection && !approved

theorem unapprovedUnrelatedConstructionProhibited :
    unrelatedConstructionProhibited true false false = true := by decide

example : unrelatedConstructionProhibited false false false = false := by decide
example : unrelatedConstructionProhibited true false true = false := by decide
example : unrelatedConstructionProhibited true true false = false := by decide
```

</details>

> 第二十九条　本条例自2026年6月13日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260613 day

theorem boundary : ¬ started 20260612 ∧ started 20260613 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [荆门市长湖保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d)

索引公布日 2026-08-12，施行日 2026-08-15。

> 第六条　长湖流域保护实行河湖长制。长湖流域各级河湖长负责长湖流域保护和发展相关工作，对长湖流域保护目标任务完成情况进行督导和考核。

[第 6 条 · 各级河湖长履职 · 查看 Lean 形式化](荆门市长湖保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各级河湖长履职。河湖长对保护目标任务的完成情况进行督导和考核。 -/
def reviewsLakeProtectionTargets (supervisesProgress assessesCompletion : Bool) : Bool :=
  supervisesProgress && assessesCompletion

theorem reviewsLakeProtectionTargetsRequiresAssessesCompletion (supervisesProgress : Bool) :
    reviewsLakeProtectionTargets supervisesProgress false = false := by
  cases supervisesProgress <;> rfl

example : reviewsLakeProtectionTargets true true = true := by decide
example : reviewsLakeProtectionTargets true false = false := by decide
```

</details>

> 第十二条　长湖流域保护和管理范围分为长湖保护范围和长湖主要入湖河道管理范围：
> （一）长湖保护范围包括长湖保护区和长湖控制区。长湖保护区按照长湖设计洪水位划定，包括湖堤、湖泊水体、湖盆、湖洲、湖滩、湖心岛屿等。长湖控制区原则上按不少于保护区外围500米的范围划定。
> （二）长湖主要入湖河道管理范围。有堤防的河道，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区，两岸堤防及护堤地；无堤防的河道，其管理范围按照历史最高洪水位或者设计洪水位划定。
> 市人民政府依法划定长湖保护范围和长湖主要入湖河道管理范围，勘界立桩，向社会公布。

[第 12 条 · 市政府划界公开程序 · 查看 Lean 形式化](荆门市长湖保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府划界公开程序。市政府划定范围后还应勘界立桩并向社会公布。 -/
def fulfillsDemarcationPublication (surveysAndMarksBoundary publishesBoundary : Bool) : Bool :=
  surveysAndMarksBoundary && publishesBoundary

theorem fulfillsDemarcationPublicationRequiresPublishesBoundary (surveysAndMarksBoundary : Bool) :
    fulfillsDemarcationPublication surveysAndMarksBoundary false = false := by
  cases surveysAndMarksBoundary <;> rfl

example : fulfillsDemarcationPublication true true = true := by decide
example : fulfillsDemarcationPublication true false = false := by decide
```

</details>

> 第十九条　长湖及其主要入湖河道的水体水质根据水功能区划要求，按照不低于国家《地表水环境质量标准》Ⅱ类标准的目标采取保护和污染防治措施。

[第 19 条 · 水质保护目标下限 · 查看 Lean 形式化](荆门市长湖保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水质保护目标下限。以地表水类别的序号表示标准，目标须达到Ⅱ类或更严格类别。 -/
def meetsWaterQualityTarget (qualityClass : Nat) : Bool :=
  decide (1 ≤ qualityClass ∧ qualityClass ≤ 2)

theorem classThreeOrHigherFails (qualityClass : Nat) (h : 3 ≤ qualityClass) :
    meetsWaterQualityTarget qualityClass = false := by
  unfold meetsWaterQualityTarget
  apply decide_eq_false
  omega

example : meetsWaterQualityTarget 2 = true := by decide
example : meetsWaterQualityTarget 3 = false := by decide
```

</details>

> 第三十三条　市农业农村主管部门应当定期开展长湖流域渔业资源调查、监测，坚持自然增殖和人工放流相结合的原则，保护鲌类鱼等水产种质资源。
> 长湖设立禁渔区，确定禁渔期。在长湖禁渔区内和禁渔期间，任何单位和个人不得进行捕捞和爆破等水下作业，不得销售非法捕捞的渔获物。国家、省对以特定资源利用、科研调查、苗种繁育和增殖渔业等为目的的捕捞有规定的除外。

[第 33 条 · 农业农村部门定期职责 · 查看 Lean 形式化](荆门市长湖保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村部门定期职责。市农业农村主管部门应定期开展渔业资源调查与监测。 -/
def fulfillsPeriodicFisheryReview (conductsRegularSurveys conductsRegularMonitoring : Bool) : Bool :=
  conductsRegularSurveys && conductsRegularMonitoring

theorem fulfillsPeriodicFisheryReviewRequiresConductsRegularMonitoring (conductsRegularSurveys : Bool) :
    fulfillsPeriodicFisheryReview conductsRegularSurveys false = false := by
  cases conductsRegularSurveys <;> rfl

example : fulfillsPeriodicFisheryReview true true = true := by decide
example : fulfillsPeriodicFisheryReview true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [荆门市农业面源污染防治条例](原文/荆门市农业面源污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04767f18f352a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 4 条 · 义务](行为规范001.lean#L43) · [第 5 条 · 义务](行为规范001.lean#L47) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L51) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 11 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L55) · [第 13 条 · 义务](行为规范001.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L63) · [第 15 条 · 义务](行为规范001.lean#L67) · [第 16 条 · 适用语境与行使权利](条文补录14404.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L71) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 19 条 · 义务](行为规范001.lean#L75) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [21](荆门市农业面源污染防治条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L79) · [第 23 条 · 义务](行为规范001.lean#L83) · [第 24 条 · 义务](行为规范001.lean#L87) · [第 25 条 · 义务](行为规范001.lean#L91) · [第 26 条 · 义务](行为规范001.lean#L95) · [第 27 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 29 条 · 及时办理](条文补录1201.lean#L13) · [第 30 条 · 并列行为核对](条文补录2301.lean#L40) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 32 条 · 义务](行为规范001.lean#L99) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 35 条 · 指导职责核对](条文补录2801.lean#L78) · [第 36 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L103) · [第 38 条 · 义务](行为规范001.lean#L107) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 罚款区间](数值规则.lean#L24) · [第 41 条 · 罚款区间](条文补录001.lean#L70) · [第 42 条 · 限期指令核对](条文补录2601.lean#L12) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 46 条 · 何时开始施行](条文补录14402.lean#L14) |
| [荆门市城市管理条例](原文/荆门市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d) | 75 | [第 1 条 · 并列立法目的及地方背景](条文补录7101.lean#L56) · [第 2 条 · 公示公开要求](条文补录2401.lean#L37) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 及时办理](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L141) · [第 11 条 · 义务](行为规范001.lean#L145) · [第 12 条 · 义务](行为规范001.lean#L149) · [第 13 条 · 义务](行为规范001.lean#L153) · [第 14 条 · 义务](行为规范001.lean#L157) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L165) · [第 19 条 · 直接负责事项](条文补录801.lean#L26) · [第 20 条 · 比例下限](条文补录101.lean#L66) · [第 21 条 · 须事先取得批准](条文补录1301.lean#L13) · [22](荆门市城市管理条例.lean#L11) · [第 23 条 · 规划方案核对](条文补录1401.lean#L26) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 25 条 · 禁止行为](条文补录001.lean#L163) · [第 26 条 · 义务](行为规范001.lean#L169) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [31](荆门市城市管理条例.lean#L30) · [第 32 条 · 条件许可行为](条文补录901.lean#L51) · [第 33 条 · 鼓励事项](条文补录1501.lean#L12) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 35 条 · 及时办理](条文补录1201.lean#L52) · [第 36 条 · 条件下的义务与禁止](条文补录601.lean#L66) · [第 37 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 38 条 · 期限余量](数值规则.lean#L50) · [第 39 条 · 义务](行为规范001.lean#L173) · [第 40 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 41 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 42 条 · 义务](行为规范001.lean#L177) · [第 43 条 · 工作日数余量](条文补录001.lean#L181) · [第 44 条 · 义务](行为规范001.lean#L181) · [45](荆门市城市管理条例.lean#L53) · [第 46 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 47 条 · 义务](行为规范001.lean#L185) · [第 48 条 · 义务](行为规范001.lean#L189) · [第 49 条 · 县级以上职责](条文补录701.lean#L40) · [第 50 条 · 义务](行为规范001.lean#L193) · [第 51 条 · 主体许可行为](条文补录901.lean#L64) · [第 52 条 · 义务](行为规范001.lean#L197) · [第 53 条 · 义务](行为规范001.lean#L201) · [第 54 条 · 义务](行为规范001.lean#L205) · [第 55 条 · 义务](行为规范001.lean#L209) · [第 56 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 57 条 · 罚款区间](条文补录001.lean#L195) · [第 58 条 · 罚款区间](条文补录001.lean#L208) · [第 59 条 · 罚款区间](条文补录001.lean#L225) · [第 60 条 · 罚款区间](条文补录001.lean#L241) · [第 61 条 · 罚款上限](条文补录101.lean#L81) · [第 62 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 63 条 · 罚款区间](条文补录001.lean#L257) · [第 64 条 · 罚款区间](条文补录001.lean#L271) · [第 65 条 · 罚款区间](条文补录001.lean#L288) · [第 66 条 · 罚款区间](条文补录001.lean#L301) · [第 67 条 · 罚款区间](条文补录001.lean#L316) · [第 68 条 · 罚款区间](条文补录001.lean#L329) · [第 69 条 · 罚款区间](条文补录001.lean#L344) · [第 70 条 · 条件义务](条文补录401.lean#L106) · [第 71 条 · 罚款区间](条文补录001.lean#L359) · [第 72 条 · 责任转致核对](条文补录3301.lean#L54) · [第 73 条 · 可选行为记录](条文补录9901.lean#L12) · [第 74 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 75 条 · 何时开始施行](条文补录14402.lean#L28) |
| [荆门市实施《湖北省非物质文化遗产条例》办法](原文/荆门市实施《湖北省非物质文化遗产条例》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759) | 33 | [1](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L11) · [2](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L26) · [3](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L47) · [第 4 条 · 义务](行为规范001.lean#L216) · [第 5 条 · 分项义务](条文补录301.lean#L58) · [第 6 条 · 义务](行为规范001.lean#L220) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L224) · [第 9 条 · 鼓励事项](条文补录1501.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L228) · [第 11 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 13 条 · 义务](行为规范001.lean#L232) · [第 14 条 · 义务](行为规范001.lean#L236) · [第 15 条 · 义务](行为规范001.lean#L240) · [第 16 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [20](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L62) · [21](荆门市实施《湖北省非物质文化遗产条例》办法.lean#L81) · [第 22 条 · 义务](行为规范001.lean#L244) · [第 23 条 · 义务](行为规范001.lean#L248) · [第 24 条 · 义务](行为规范001.lean#L252) · [第 25 条 · 义务](行为规范001.lean#L256) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 27 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 31 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 33 条 · 何时开始施行](条文补录001.lean#L372) |
| [荆门市屈家岭遗址保护条例](原文/荆门市屈家岭遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L263) · [5](荆门市屈家岭遗址保护条例.lean#L11) · [第 6 条 · 清单职责适用](条文补录2001.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L267) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L79) · [第 12 条 · 普遍禁止](条文补录701.lean#L53) · [第 13 条 · 登记备案要求](条文补录2401.lean#L50) · [14](荆门市屈家岭遗址保护条例.lean#L27) · [第 15 条 · 规划方案核对](条文补录1401.lean#L39) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 规划方案核对](条文补录1401.lean#L52) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 19 条 · 义务](行为规范001.lean#L271) · [第 20 条 · 义务](行为规范001.lean#L275) · [第 21 条 · 并列原则核对](条文补录1401.lean#L65) · [第 22 条 · 义务](行为规范001.lean#L279) · [第 23 条 · 义务](行为规范001.lean#L283) · [第 24 条 · 义务](行为规范001.lean#L287) · [第 25 条 · 义务](行为规范001.lean#L291) · [第 26 条 · 责任转致核对](条文补录3301.lean#L82) · [第 27 条 · 罚款区间](数值规则.lean#L66) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 何时开始施行](条文补录001.lean#L385) |
| [荆门市文明行为促进条例](原文/荆门市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d036c49e65bce) | 54 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L79) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L298) · [第 6 条 · 村居委员会职责](条文补录701.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L302) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 13 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [16](荆门市文明行为促进条例.lean#L11) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 首项核对办理规定](条文补录17501.lean#L33) · [20](荆门市文明行为促进条例.lean#L55) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 23 条 · 多项原则分项复核](条文补录5901.lean#L41) · [24](荆门市文明行为促进条例.lean#L30) · [第 25 条 · 首项核对政策支持](条文补录17501.lean#L54) · [第 26 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 28 条 · 鼓励事项](条文补录1501.lean#L40) · [第 29 条 · 及时办理](条文补录1201.lean#L65) · [30](荆门市文明行为促进条例.lean#L83) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 义务](行为规范001.lean#L306) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 35 条 · 适用语境与履行义务](条文补录14404.lean#L28) · [第 36 条 · 义务](行为规范001.lean#L310) · [第 37 条 · 适用语境与履行义务](条文补录14404.lean#L45) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 39 条 · 会同办理](条文补录1201.lean#L78) · [第 40 条 · 义务](行为规范001.lean#L314) · [第 41 条 · 义务](行为规范001.lean#L318) · [第 42 条 · 周期办理](条文补录1201.lean#L91) · [第 43 条 · 义务](行为规范001.lean#L322) · [第 44 条 · 主体权利行使](条文补录901.lean#L77) · [第 45 条 · 可选行为记录](条文补录9901.lean#L31) · [第 46 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 47 条 · 责任转致核对](条文补录3301.lean#L96) · [第 48 条 · 罚款区间](条文补录001.lean#L398) · [第 49 条 · 罚款区间](数值规则.lean#L81) · [第 50 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 51 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 52 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 53 条 · 明列依据与可选行为核对](条文补录7401.lean#L26) · [第 54 条 · 何时开始施行](条文补录001.lean#L411) |
| [荆门市既有住宅加装电梯条例](原文/荆门市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198ca788c3d4ff6) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 县级以上职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [7](荆门市既有住宅加装电梯条例.lean#L11) · [第 8 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 9 条 · 可选行为记录](条文补录9901.lean#L50) · [第 10 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 11 条 · 工作日数余量](条文补录001.lean#L424) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 14 条 · 规定要求核对](条文补录1401.lean#L78) · [第 15 条 · 数量下限](条文补录101.lean#L92) · [第 16 条 · 引导职责核对](条文补录2801.lean#L104) · [第 17 条 · 工作日数余量](条文补录001.lean#L437) · [第 18 条 · 分句条件禁止](条文补录601.lean#L92) · [第 19 条 · 县级以上职责](条文补录701.lean#L92) · [第 20 条 · 职责分工事项](条文补录801.lean#L56) · [第 21 条 · 期限余量](数值规则.lean#L94) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 25 条 · 并列两项任务](条文补录1101.lean#L13) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 27 条 · 制定编制主体](条文补录2201.lean#L25) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [29](荆门市既有住宅加装电梯条例.lean#L27) · [第 30 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 31 条 · 责任转致核对](条文补录3301.lean#L110) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 33 条 · 何时开始施行](条文补录001.lean#L451) |
| [荆门市民用建筑装饰装修管理条例](原文/荆门市民用建筑装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [2](荆门市民用建筑装饰装修管理条例.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L329) · [第 6 条 · 日数余量](条文补录001.lean#L464) · [第 7 条 · 义务](行为规范001.lean#L333) · [第 8 条 · 义务](行为规范001.lean#L337) · [第 9 条 · 条件禁令分支核对](条文补录3701.lean#L12) · [第 10 条 · 标准规范核对](条文补录1401.lean#L91) · [11](荆门市民用建筑装饰装修管理条例.lean#L30) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 13 条 · 条件义务](条文补录401.lean#L119) · [第 14 条 · 会同办理](条文补录1201.lean#L104) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [17](荆门市民用建筑装饰装修管理条例.lean#L51) · [第 18 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L341) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 报告报送要求](条文补录2401.lean#L63) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 23 条 · 条件禁止](条文补录401.lean#L132) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [25](荆门市民用建筑装饰装修管理条例.lean#L77) · [第 26 条 · 责任转致核对](条文补录3301.lean#L124) · [第 27 条 · 罚款区间](条文补录001.lean#L478) · [第 28 条 · 罚款区间](数值规则.lean#L108) · [第 29 条 · 罚款区间](条文补录001.lean#L491) · [第 30 条 · 罚款区间](条文补录001.lean#L504) · [第 31 条 · 罚款区间](条文补录001.lean#L517) · [第 32 条 · 罚款区间](条文补录001.lean#L530) · [第 33 条 · 罚款区间](条文补录001.lean#L543) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 何时开始施行](条文补录14402.lean#L42) |
| [荆门市沮漳河流域保护条例](原文/荆门市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L348) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 县级以上职责](条文补录701.lean#L118) · [第 7 条 · 义务](行为规范001.lean#L352) · [第 8 条 · 义务](行为规范001.lean#L356) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 10 条 · 条件禁止](条文补录401.lean#L145) · [第 11 条 · 义务](行为规范001.lean#L360) · [第 12 条 · 义务](行为规范001.lean#L364) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L368) · [第 17 条 · 义务](行为规范001.lean#L372) · [第 18 条 · 义务](行为规范001.lean#L376) · [第 19 条 · 义务](行为规范001.lean#L380) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 21 条 · 义务](行为规范001.lean#L384) · [第 22 条 · 会同办理](条文补录1201.lean#L130) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L388) · [第 25 条 · 义务](行为规范001.lean#L392) · [26](荆门市沮漳河流域保护条例.lean#L11) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L396) · [第 29 条 · 义务](行为规范001.lean#L400) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L404) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 33 条 · 义务](行为规范001.lean#L408) · [第 34 条 · 加强工作](条文补录1701.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L412) · [第 36 条 · 义务](行为规范001.lean#L416) · [37](荆门市沮漳河流域保护条例.lean#L28) · [第 38 条 · 义务](行为规范001.lean#L420) · [第 39 条 · 禁止行为](条文补录001.lean#L556) · [第 40 条 · 县级以上职责](条文补录701.lean#L131) · [第 41 条 · 分项禁止](条文补录301.lean#L96) · [第 42 条 · 分项禁止](条文补录301.lean#L116) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 44 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 45 条 · 分项义务](条文补录301.lean#L137) · [第 46 条 · 县级以上职责](条文补录701.lean#L144) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 48 条 · 并列两项任务](条文补录1101.lean#L26) · [第 49 条 · 并列两项任务](条文补录1101.lean#L39) · [第 50 条 · 义务](行为规范001.lean#L424) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L68) · [第 52 条 · 周期办理](条文补录1201.lean#L143) · [第 53 条 · 义务](行为规范001.lean#L428) · [第 54 条 · 义务](行为规范001.lean#L432) · [第 55 条 · 分句条件义务](条文补录601.lean#L118) · [第 56 条 · 义务](行为规范001.lean#L436) · [第 57 条 · 可选行为及其限定核对](条文补录7601.lean#L92) · [第 58 条 · 义务](行为规范001.lean#L440) · [第 59 条 · 法律法规转致](条文补录1001.lean#L78) · [第 60 条 · 罚款区间](条文补录001.lean#L573) · [第 61 条 · 罚款区间](数值规则.lean#L121) · [第 62 条 · 罚款区间](条文补录001.lean#L586) · [第 63 条 · 罚款区间](条文补录001.lean#L599) · [第 64 条 · 罚款区间](条文补录001.lean#L614) · [第 65 条 · 责令事项核对](条文补录2601.lean#L26) · [第 66 条 · 罚款区间](条文补录001.lean#L628) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 68 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 69 条 · 何时开始施行](条文补录14201.lean#L45) |
| [荆门市苏家垄遗址保护条例](原文/荆门市苏家垄遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83) | 29 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 4 条 · 义务](行为规范001.lean#L447) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 清单职责适用](条文补录2001.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L451) · [第 8 条 · 登记备案要求](条文补录2401.lean#L76) · [第 9 条 · 普遍禁止](条文补录701.lean#L157) · [10](荆门市苏家垄遗址保护条例.lean#L11) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 13 条 · 规划方案核对](条文补录1401.lean#L104) · [第 14 条 · 义务](行为规范001.lean#L455) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L459) · [第 17 条 · 义务](行为规范001.lean#L463) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 义务](行为规范001.lean#L467) · [第 20 条 · 义务](行为规范001.lean#L471) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 22 条 · 义务](行为规范001.lean#L475) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 25 条 · 同句分段核对义务与禁止](条文补录14802.lean#L12) · [第 26 条 · 罚款区间](条文补录001.lean#L642) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 28 条 · 责任转致核对](条文补录3301.lean#L138) · [29](施行日期.lean#L1) |
| [荆门市长湖保护条例](原文/荆门市长湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047689963045d) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L482) · [第 5 条 · 分项义务](条文补录301.lean#L157) · [6](荆门市长湖保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L486) · [第 8 条 · 义务](行为规范001.lean#L490) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L182) · [第 10 条 · 可选申请及提议](条文补录3101.lean#L82) · [第 11 条 · 义务](行为规范001.lean#L494) · [12](荆门市长湖保护条例.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L498) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 18 条 · 规划方案核对](条文补录1401.lean#L117) · [19](荆门市长湖保护条例.lean#L44) · [第 20 条 · 实施事项](条文补录1701.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L502) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 义务](行为规范001.lean#L506) · [第 24 条 · 义务](行为规范001.lean#L510) · [第 25 条 · 义务](行为规范001.lean#L514) · [第 26 条 · 义务](行为规范001.lean#L518) · [第 27 条 · 义务](行为规范001.lean#L522) · [第 28 条 · 义务](行为规范001.lean#L526) · [第 29 条 · 禁止行为](条文补录001.lean#L657) · [第 30 条 · 义务](行为规范001.lean#L530) · [第 31 条 · 义务](行为规范001.lean#L534) · [第 32 条 · 义务](行为规范001.lean#L538) · [33](荆门市长湖保护条例.lean#L61) · [第 34 条 · 义务](行为规范001.lean#L542) · [第 35 条 · 义务](行为规范001.lean#L546) · [第 36 条 · 义务](行为规范001.lean#L550) · [第 37 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L554) · [第 39 条 · 义务](行为规范001.lean#L558) · [第 40 条 · 义务](行为规范001.lean#L562) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 42 条 · 罚款区间](数值规则.lean#L134) · [第 43 条 · 罚款区间](条文补录001.lean#L676) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 45 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 46 条 · 何时开始施行](条文补录14201.lean#L59) |
| [荆门市人民代表大会及其常务委员会立法条例](原文/荆门市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 报告报送要求](条文补录2401.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L15) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L13) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 31 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 主体许可行为](条文补录901.lean#L25) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 37 条 · 阶段义务](条文补录501.lean#L28) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [第 39 条 · 数量下限](条文补录101.lean#L26) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 43 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 44 条 · 组织职责核对](条文补录2801.lean#L52) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 46 条 · 过半数](条文补录101.lean#L39) · [第 47 条 · 可选决策程序](条文补录3101.lean#L40) · [第 48 条 · 可选办理方式](条文补录3101.lean#L54) · [第 49 条 · 日数余量](条文补录001.lean#L14) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 52 条 · 决定审批主体](条文补录2201.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L27) · [第 54 条 · 并列行为核对](条文补录2301.lean#L12) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 56 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 57 条 · 日数余量](条文补录001.lean#L40) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 59 条 · 并列行为核对](条文补录2301.lean#L26) · [第 60 条 · 条件义务](条文补录401.lean#L28) · [第 61 条 · 主体许可行为](条文补录901.lean#L38) · [第 62 条 · 条件义务](条文补录401.lean#L41) · [第 63 条 · 日数余量](条文补录001.lean#L57) · [第 64 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 65 条 · 义务](行为规范001.lean#L32) · [第 66 条 · 义务](行为规范001.lean#L36) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 68 条 · 何时开始施行](条文补录14201.lean#L14) |
| [荆门市城市建筑垃圾管理条例](原文/荆门市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04767a83f0452) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L114) · [第 5 条 · 条件义务](条文补录401.lean#L54) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 日数余量](条文补录001.lean#L84) · [第 9 条 · 日数余量](条文补录001.lean#L102) · [第 10 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 12 条 · 各级职责](条文补录701.lean#L14) · [第 13 条 · 分项义务](条文补录301.lean#L36) · [第 14 条 · 提前量](条文补录101.lean#L53) · [第 15 条 · 条件义务](条文补录401.lean#L67) · [第 16 条 · 义务](行为规范001.lean#L122) · [第 17 条 · 义务](行为规范001.lean#L126) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L134) · [第 21 条 · 义务与禁止](条文补录601.lean#L53) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 23 条 · 任一情形](条文补录001.lean#L117) · [第 24 条 · 罚款区间](条文补录001.lean#L133) · [第 25 条 · 罚款区间](数值规则.lean#L37) · [第 26 条 · 罚款区间](条文补录001.lean#L148) · [第 27 条 · 责任转致核对](条文补录3301.lean#L40) · [第 28 条 · 何时开始施行](条文补录14201.lean#L31) |

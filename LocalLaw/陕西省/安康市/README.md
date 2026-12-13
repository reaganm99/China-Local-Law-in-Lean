# 安康市地方性法规

[返回陕西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 25 件**　共归档 25 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,031 / 1,031 个可计条号，其中 1,006 条涉及具体规则，另有 25 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [安康市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a)

索引公布日 2025-12-02，施行日 2026-01-01。

> 第十一条　12345热线受理经济调节、市场监管、社会管理、公共服务、民生事务、生态环境保护等领域的咨询、求助、投诉、举报和意见建议等各类非紧急事项。

[第 11 条 · 热线受理 · 查看 Lean 形式化](安康市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线受理。以非紧急性、事项领域和诉求类型认定本条所列受理范围。 -/
def listedIntake (emergency listedDomain listedRequest : Bool) : Bool :=
  !emergency && listedDomain && listedRequest

theorem listedConsultationAccepted : listedIntake false true true = true := by decide

example : listedIntake true true true = false := by decide
example : listedIntake false false true = false := by decide
```

</details>

> 第十九条　除110、119、120、122等服务热线处理事项外，涉及人身安全、财产安全、公共安全等紧急事项的诉求，接线人员应当先行向相关单位电话预警，再派发诉求工单，承办单位应当快速妥善处置。

[第 19 条 · 紧急诉求转办的衔接 · 查看 Lean 形式化](安康市12345政务服务便民热线条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急诉求转办的衔接。专门服务热线处理的事项除外。其余符合本条条件的紧急诉求，承办单位须快速妥善处置，接线环节须满足电话预警先于派单。 -/
def article19Applies (specialHotline emergencySafetyRequest : Bool) : Bool :=
  !specialHotline && emergencySafetyRequest

def emergencyReferralCompliant (warning dispatch : Nat) (promptProperHandling : Bool) : Bool :=
  decide (warning < dispatch) && promptProperHandling

theorem simultaneousWarningFails (t : Nat) :
    emergencyReferralCompliant t t true = false := by
  simp [emergencyReferralCompliant]

example : article19Applies true true = false := by decide
example : article19Applies false true = true ∧ emergencyReferralCompliant 1 2 true = true := by decide
example : emergencyReferralCompliant 1 2 false = false := by decide
```

</details>

> 第二十二条　服务对象对其提出并且被受理的诉求事项办理进度和办理结果享有知情权，但依照法律法规及有关规定涉及国家秘密、工作秘密、商业秘密和个人隐私的除外。

[第 22 条 · 进度及结果知情权 · 查看 Lean 形式化](安康市12345政务服务便民热线条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 进度及结果知情权。本人提出且被受理的诉求，办理进度和结果均适用知情权，依规定涉及四类保密或隐私事项的除外。 -/
def intakeDisclosure (own accepted stateSecret workSecret tradeSecret privacy : Bool) : Bool :=
  own && accepted && !(stateSecret || workSecret || tradeSecret || privacy)

theorem privacyException :
    intakeDisclosure true true false false false true = false := by decide

example : intakeDisclosure true true false false false false = true := by decide
example : intakeDisclosure true false false false false false = false := by decide
```

</details>

### [安康市中小学劳动教育促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9)

索引公布日 2025-06-10，施行日 2025-09-01。

> 第二十条　中小学校应当按照国家和省有关学校建设标准，加强劳动教育场所建设，充分利用劳动教室、实验室、实训室等校内场地设施，依托相关公共服务场所和劳动教育实践基地等社会资源，拓展劳动教育教学场所。

[第 20 条 · 中小学校劳动教育场所 · 查看 Lean 形式化](安康市中小学劳动教育促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中小学校劳动教育场所。按国家与省有关建设标准加强场所建设，充分利用校内设施并依托社会资源拓展教学场所。 -/
def schoolLabourVenues (nationalStandards provincialStandards construction
    campusUse communityExpansion : Bool) : Bool :=
  nationalStandards && provincialStandards && construction && campusUse && communityExpansion

theorem communityExpansionRequired :
    schoolLabourVenues true true true true false = false := by decide

example : schoolLabourVenues true true true true true = true := by decide
example : schoolLabourVenues true false true true true = false := by decide
```

</details>

> 第二十七条　鼓励高等院校利用创新实验室、劳动教育实践基地等资源，建设劳动教育实践平台，为中小学校提供劳动教育支持。

[第 27 条 · 高校劳动教育支持 · 查看 Lean 形式化](安康市中小学劳动教育促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高校劳动教育支持。将高校利用相关资源建设实践平台并支持中小学校列为鼓励事项。 -/
def encouragedUniversitySupport (university usesRelevantResources buildsPlatform
    supportsSchools : Bool) : Bool :=
  university && usesRelevantResources && buildsPlatform && supportsSchools

theorem platformAloneInsufficient :
    encouragedUniversitySupport true true true false = false := by decide

example : encouragedUniversitySupport true true true true = true := by decide
example : encouragedUniversitySupport false true true true = false := by decide
```

</details>

### [安康市化龙山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第二条　化龙山国家级自然保护区（以下简称化龙山保护区），属森林生态系统类型自然保护区。位于安康市镇坪县和平利县境内，地理坐标为东经109°16′41″～109°30′29″，北纬31°54′39″～32°08′13″，面积28103公顷。化龙山保护区按功能划分为核心保护区和一般控制区，具体范围、界线和功能分区以国家批准的文件为准。

[第 2 条 · 功能区划和依据 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 功能区划和依据。核心保护区与一般控制区的范围、界线和分区以国家批准文件为准 -/
inductive ReserveZone where
  | core
  | general
  deriving DecidableEq

def officiallyMapped (approvedZone : Option ReserveZone) (zone : ReserveZone) : Bool :=
  decide (approvedZone = some zone)

theorem reserveOfficialZones :
    officiallyMapped (some .core) .core = true ∧
    officiallyMapped (some .general) .general = true := by decide

example : officiallyMapped (some .general) .general = true := by decide
example : officiallyMapped none .core = false := by decide
```

</details>

> 第八条　化龙山保护区管理机构依法负责具体保护和管理工作，其主要职责是：
> （一）宣传和贯彻执行有关法律法规和方针、政策；
> （二）制定化龙山保护区的各项管理制度，编制化龙山保护区总体规划及其专项规划，按程序报批后，组织实施；
> （三）依法保护和管理森林、野生动植物等自然环境和自然资源，建立化龙山保护区自然资源档案，负责化龙山保护区森林防火、封山育林、外来物种入侵防控工作；
> （四）依法查处或协助查处破坏化龙山保护区内自然环境、自然资源、保护设施的违法行为；
> （五）组织或协助开展与化龙山保护区相关的自然资源调查、环境监测、科学研究、科学知识普及和宣传教育活动；
> （六）组织开展化龙山保护区规范化建设及社区共管工作；
> （七）在不影响保护化龙山保护区的自然环境和自然资源的前提下，依法在一般控制区组织开展参观、旅游等活动；
> （八）法律法规规定的其他职责。

[第 8 条 · 第二项的管理与规划职责 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的管理与规划职责。管理机构制定管理制度，编制总体和专项规划，按程序报批后组织实施 -/
def reservePlanningCheck (managementRules generalPlan specializedPlans properApproval implemented : Bool) : Bool :=
  managementRules && generalPlan && specializedPlans && properApproval && implemented

theorem reservePlanning : reservePlanningCheck true true true true true = true ∧
    reservePlanningCheck true true true false true = false := by decide

example : reservePlanningCheck true true true true true = true := by decide
example : reservePlanningCheck true true true false true = false := by decide
```

</details>

> 第十一条　市级公安机关可以根据需要在化龙山保护区设置公安派出机构，依法保护化龙山保护区自然资源和财产安全，维护化龙山保护区内的治安秩序，依法查处化龙山保护区内的违法犯罪行为。

[第 11 条 · 公安派出机构的设置主体 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安派出机构的设置主体。市级公安机关按需要决定是否设置派出机构 -/
def reserveDelegationCheck (stationEstablished municipalPolice needed : Bool) : Bool :=
  !(stationEstablished) || (municipalPolice && needed)

theorem reserveDelegation : reserveDelegationCheck true false true = false := by decide

example : reserveDelegationCheck true true true = true := by decide
example : reserveDelegationCheck true false true = false := by decide
```

</details>

> 第十四条　除下列活动外，化龙山保护区核心保护区内禁止人为活动：
> （一）为保护化龙山保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；
> （二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
> （三）必须且无法避让、以生态环境无害化方式穿越地下、水下或者空中的线性基础设施建设；
> （四）为维护国家安全、实施国家重大战略确需开展的活动，以及无法避让的国家重大项目建设；
> （五）法律、行政法规规定或者国务院批准的其他活动。

[第 14 条 · 第一项的文化遗产保护及第五项的法定授权 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项的文化遗产保护及第五项的法定授权。文化遗产保护属于所列人类活动例外，其余活动仅在本范围内检验法律、行政法规或国务院是否授权 -/
def coreExempt (heritage statutory regulatory stateCouncil : Bool) : Bool :=
  heritage || statutory || regulatory || stateCouncil

theorem reserveCoreExemptions :
    coreExempt true false false false = true ∧
    coreExempt false false false false = false := by decide

example : coreExempt false false true false = true := by decide
example : coreExempt false false false false = false := by decide
```

</details>

> 第十五条　化龙山保护区一般控制区内仅允许开展下列人为活动：
> （一）核心保护区允许开展的活动；
> （二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
> （三）古生物化石调查发掘，基础地质调查，战略性矿产资源远景调查和规定范围内的战略性矿产资源勘查；
> （四）珍稀濒危野生动植物的野化、繁殖，非破坏性的标本采集活动；
> （五）与化龙山保护区保护目标一致的人工商品林抚育、树种更新等森林经营活动；
> （六）科普宣传、生态旅游、教育文化体育等公共服务活动；
> （七）法律、行政法规规定或者国务院批准的其他活动。

[第 15 条 · 第一、二、六、七项的行政准入 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二、六、七项的行政准入。核心区允许的活动、符合规划且无法避让的重要基础设施、公共服务活动和依法批准的其他活动均纳入所建模的准入范围 -/
def generalExempt (coreAllowed infrastructure conforms unavoidable publicService otherwiseAuthorized : Bool) : Bool :=
  coreAllowed || (infrastructure && conforms && unavoidable) || publicService || otherwiseAuthorized

theorem reserveGeneralExemptions :
    generalExempt false true true false false false = false := by decide

example : generalExempt false true true true false false = true := by decide
example : generalExempt false true true false false false = false := by decide
```

</details>

> 第二十七条　镇坪县、平利县人民政府应当加强化龙山保护区森林防火工作，将化龙山保护区管理机构列为本级森林防火指挥机构成员单位，把化龙山保护区纳入本级森林防火规划，列为重点防火区。
> 森林防火期内，经省人民政府批准，化龙山保护区管理机构可以在进出化龙山保护区主要路口设立临时性森林防火检查站，负责对过往行人和车辆进行防火检查。

[第 27 条 · 第一款的政府规划职责 · 查看 Lean 形式化](安康市化龙山国家级自然保护区条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的政府规划职责。镇坪县和平利县政府应将管理机构列为指挥机构成员，将保护区纳入本级规划并列为重点防火区 -/
def reserveFirePlanningCheck (countyStrengthensWork agencyMember includedInPlan priorityArea : Bool) : Bool :=
  countyStrengthensWork && agencyMember && includedInPlan && priorityArea

theorem reserveFirePlanning : reserveFirePlanningCheck true true true true = true ∧
    reserveFirePlanningCheck true true false true = false := by decide

example : reserveFirePlanningCheck true true true true = true := by decide
example : reserveFirePlanningCheck true true false true = false := by decide
```

</details>

### [安康市历史文化街区保护条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf)

索引公布日 2024-07-26，施行日 2025-01-01。

> 第三条　历史文化街区保护，遵循政府主导、公众参与、科学规划、严格保护、发展传承、合理利用的原则，保护历史文化遗产的真实性、完整性和可持续性，保持居民生活的延续性。

[第 3 条 · 保护原则和保护目标 · 查看 Lean 形式化](安康市历史文化街区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则和保护目标。核查六项保护原则、遗产真实性完整性可持续性及居民生活延续性 -/
def heritageProtectionPrinciplesCheck (governmentLed publicParticipation scientificPlanning strictProtection developmentAndTransmission reasonableUse authentic intact sustainable residentContinuity : Bool) : Bool :=
  governmentLed && publicParticipation && scientificPlanning && strictProtection && developmentAndTransmission && reasonableUse && authentic && intact && sustainable && residentContinuity

theorem heritageProtectionPrinciples : heritageProtectionPrinciplesCheck true true true true true true true true true true = true ∧
    heritageProtectionPrinciplesCheck true true true true true true true true true false = false := by decide

example : heritageProtectionPrinciplesCheck true true true true true true true true true true = true := by decide
example : heritageProtectionPrinciplesCheck true true true true true true true true true false = false := by decide
```

</details>

> 第十八条　在历史文化街区核心保护范围内进行建设活动，应当符合保护规划以及下列规定：
> （一）除必要的基础设施、公共服务设施和人居改善项目外，不得进行新建、扩建活动；
> （二）对现有建筑进行整修的，应当保持或者恢复其历史文化风貌；
> （三）对现有道路进行改建的，应当保持传统格局和空间环境；
> （四）不得修建生产、储存含有易爆、易燃、放射、有毒害、腐蚀性物品的工厂、仓库；
> （五）法律、法规规定的其他要求。

[第 18 条 · 第一至三项的核心保护范围内建设约束 · 查看 Lean 形式化](安康市历史文化街区保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项的核心保护范围内建设约束。符合保护规划，新建扩建须属必要的列举项目，整修建筑须保持或恢复风貌，道路改建须保持格局和空间环境 -/
def heritageConstruction
    (planConforms newOrExpanded necessaryException repairsBuilding retainsAppearance restoresAppearance
      modifiesRoad retainsLayout retainsSpace : Bool) : Bool :=
  planConforms &&
    (!newOrExpanded || necessaryException) &&
    (!repairsBuilding || retainsAppearance || restoresAppearance) &&
    (!modifiesRoad || (retainsLayout && retainsSpace))

theorem heritageCoreConstruction :
    heritageConstruction true false false false false false true true false = false := by decide

example : heritageConstruction true false false true false true true true true = true := by decide
example : heritageConstruction true true false false false false false true true = false := by decide
```

</details>

### [安康市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b)

按索引 2024-03-26 公布版本，2024-03-26 施行。

> 第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。

[第 33 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](安康市地方立法条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide
```

</details>

### [安康市城市文明养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281)

索引公布日 2025-09-26，施行日 2026-05-01。

> 第二条　本条例适用于本市城市建成区、县城建成区和市、县（市、区）人民政府确定实行城镇化管理的其他区域，具体范围由市、县（市、区）人民政府划定并向社会公布。
> 军用、警用、应急救援、科研、残疾人辅助、演出单位表演等特定用途犬只的管理，按照国家和省有关规定执行。

[第 2 条 · 第一款的地域适用 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的地域适用。建成区或政府确定实行城镇化管理的其他区域属于范围，范围由政府划定公布 -/
def dogArea (cityBuilt countyBuilt otherDesignated : Bool) : Bool :=
  cityBuilt || countyBuilt || otherDesignated

def dogScopePublication (governmentDelineated publicized : Bool) : Bool :=
  governmentDelineated && publicized

theorem dogTerritorialScope : dogArea false false false = false := by decide

example : dogArea false false true = true := by decide
example : dogScopePublication true false = false := by decide
```

</details>

> 第五条　市、县（市、区）人民政府有关行政主管部门按照职责分工做好养犬管理工作：
> 公安机关负责统筹协调养犬管理工作，依法开展养犬管理登记、年检，捕杀狂犬，查处违法养犬行为，配合有关部门开展相关养犬执法、应急处置等工作。
> 市容环境卫生行政主管部门负责查处养犬影响城市市容和环境卫生的违法行为。
> 农业农村行政主管部门负责犬只免疫登记、检疫管理、疫病监测和诊疗管理，以及犬只收容留检场所疫病防控和犬只尸体无害化处理的指导。
> 卫生健康行政主管部门负责人类狂犬病疫情监测、健康教育和犬伤规范化处置，做好人用狂犬病疫苗接种及狂犬病病人救治工作。
> 市场监管行政主管部门负责对犬只交易活动进行监督管理，对违法经营行为进行查处。
> 住房和城乡建设行政主管部门负责监督指导物业服务企业做好小区养犬管理工作。
> 财政部门负责将养犬管理工作经费纳入本级财政预算予以保障。
> 其他有关行政主管部门应当按照各自职责做好养犬管理相关工作。

[第 5 条 · 部门分工中的市场监管、住建和财政职责 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门分工中的市场监管、住建和财政职责。市场监管部门监督犬只交易和查处违法经营，住建部门指导监督物业企业，财政部门纳入预算 -/
def dogCivilDepartmentsCheck (marketSupervision unlawfulTradeEnforcement propertySupervision budgetSupport : Bool) : Bool :=
  marketSupervision && unlawfulTradeEnforcement && propertySupervision && budgetSupport

theorem dogCivilDepartments : dogCivilDepartmentsCheck true true true true = true ∧
    dogCivilDepartmentsCheck true true true false = false := by decide

example : dogCivilDepartmentsCheck true true true true = true := by decide
example : dogCivilDepartmentsCheck true true true false = false := by decide
```

</details>

> 第七条　养犬人应当按照犬只狂犬病免疫规定，定期到动物诊疗机构或者免疫接种点对饲养的犬只进行狂犬病免疫接种，取得犬只免疫证明。

[第 7 条 · 养犬人凭证取得义务 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L141)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人凭证取得义务。养犬人依规到动物诊疗机构或免疫接种点取得犬只免疫证明 -/
def dogImmunizationProofDuty (dogKeeper veterinaryInstitution immunizationSite receivedDogImmunizationCertificate : Bool) : Bool :=
  dogKeeper && (veterinaryInstitution || immunizationSite) && receivedDogImmunizationCertificate

theorem dogImmunizationProofDutyBoundary :
    dogImmunizationProofDuty true true true true = true ∧ dogImmunizationProofDuty true true true false = false := by decide

example : dogImmunizationProofDuty true true true true = true := by decide
example : dogImmunizationProofDuty true true true false = false := by decide
```

</details>

> 第十四条　养犬人应当自养犬登记证有效期满前三十日内，按照规定进行犬只狂犬病免疫接种，并办理年检。

[第 14 条 · 年检时间 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年检时间。按登记证有效期届满前三十日检验年检时间，采用距届满剩余天数 -/
def annualReviewWindow (daysUntilExpiration : Int) : Bool :=
  decide (0 < daysUntilExpiration ∧ daysUntilExpiration ≤ 30)

theorem dogAnnualCheck : annualReviewWindow 30 = true ∧ annualReviewWindow 31 = false := by decide

example : annualReviewWindow 1 = true := by decide
example : annualReviewWindow (-1) = false := by decide
```

</details>

> 第十五条　养犬人姓名、地址、联系方式等登记信息有变更的，养犬人应当在三十日内到公安机关或者通过养犬管理信息系统办理变更。
> 自愿将犬只送交收容留检场所或者犬只死亡的，养犬人应当在三十日内到公安机关办理注销手续。

[第 15 条 · 变更及注销的期限和渠道 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更及注销的期限和渠道。登记信息变更后三十日内向公安机关或信息系统办理，送交收容场所或犬只死亡后三十日内向公安机关注销 -/
inductive DogFilingChannel where
  | police
  | online
  deriving DecidableEq

def dogChange (elapsed : Nat) (_channel : DogFilingChannel) : Bool :=
  decide (elapsed ≤ 30)

def dogCancellation (elapsed : Nat) (channel : DogFilingChannel) : Bool :=
  decide (elapsed ≤ 30 ∧ channel = .police)

theorem dogRegistrationChannels :
    dogChange 30 .online = true ∧ dogCancellation 30 .online = false := by decide

example : dogCancellation 30 .police = true := by decide
example : dogChange 31 .police = false := by decide
```

</details>

> 第十七条　养犬人应当依法养犬、文明养犬，尊重社会公德，遵守公共秩序，不得损害公共利益，不得妨碍他人生活。

[第 17 条 · 文明养犬义务 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明养犬义务。核查依法文明养犬、尊重公德、遵守公共秩序，以及保护公共利益和避免妨碍他人生活 -/
def civilDogKeepingCheck (lawful civil morals order preservesPublicInterest respectsNeighbors : Bool) : Bool :=
  lawful && civil && morals && order && preservesPublicInterest && respectsNeighbors

theorem civilDogKeeping : civilDogKeepingCheck true true true true true true = true ∧
    civilDogKeepingCheck true true true true true false = false := by decide

example : civilDogKeepingCheck true true true true true true = true := by decide
example : civilDogKeepingCheck true true true true true false = false := by decide
```

</details>

> 第二十八条　市、县（市、区）人民政府根据本地实际，在城市建成区、县城建成区和实行城镇化管理区以外的区域设置犬只收容留检场所。
> 犬只收容留检场所负责流浪犬、无证犬、暂扣和没收犬等犬只的收容、认领和处置等管理工作，应当对收容犬只登记造册，采取免疫、诊疗措施，制定犬只防疫、领养等制度。收容犬只不得用于繁殖、交易等活动。禁止宰杀收容救助的犬只。
> 鼓励有条件的动物保护组织、单位或者个人在城市建成区、县城建成区和实行城镇化管理区以外的区域设立犬只收容留检场所。设立的收容留检场所应当符合动物防疫条件，接受相关部门监督。

[第 28 条 · 场所选址及登记造册 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所选址及登记造册。所列三类城镇区域之外可设收容场所，场所应登记收容犬只 -/
def shelterOutsideUrbanArea (cityBuilt countyBuilt urbanManagement : Bool) : Bool :=
  !(cityBuilt || countyBuilt || urbanManagement)

def shelterRegistration (admitted registered : Bool) : Bool :=
  !admitted || registered

theorem dogShelterSiting : shelterOutsideUrbanArea false false true = false := by decide

example : shelterOutsideUrbanArea false false false = true := by decide
example : shelterRegistration true false = false := by decide
```

</details>

> 第三十二条　违反本条例第八条第一款规定，饲养烈性犬、大型犬的，由公安机关按照《中华人民共和国治安管理处罚法》等法律法规进行处理。

[第 32 条 · 处罚分工 · 查看 Lean 形式化](安康市城市文明养犬管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚分工。违反第八条第一款饲养烈性犬或大型犬的由公安机关依法处理 -/
def dogEnforcementCheck (violatedArticle8 aggressiveOrLarge policeHandling legalBasis : Bool) : Bool :=
  !(violatedArticle8 && aggressiveOrLarge) || (policeHandling && legalBasis)

theorem dogEnforcement : dogEnforcementCheck true true false true = false := by decide

example : dogEnforcementCheck true true true true = true := by decide
example : dogEnforcementCheck true true false true = false := by decide
```

</details>

### [安康市暴雨灾害预警与响应规定](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426)

索引公布日 2024-01-03，施行日 2024-03-01。

> 第十七条　学校、幼儿园、托育机构、培训机构应当根据暴雨预警信息提示，采取暂停室外活动、调整教学时间、停课、组织转移等措施，做好安全防护工作。
> 城乡公共交通主管部门应当根据暴雨预警信息提示，采取班线暂停运行、车辆就近到安全场所暂避、组织乘客转移到安全地带等措施，做好安全防护工作。
> 旅游景区（点）、露天矿山、地下矿山、尾矿库、建筑施工工地、危险化学品企业等应当严格执行暴雨预警信号相关行业响应措施。

[第 17 条 · 分行业暴雨预警响应 · 查看 Lean 形式化](安康市暴雨灾害预警与响应规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分行业暴雨预警响应。教育托育培训机构和城乡公共交通主管部门依预警提示采取适当防护措施，列举的行业经营单位须严格履行行业响应措施。 -/
inductive RainResponder where
  | educationOrCare | publicTransitAuthority | listedIndustry

def rainResponse (actor : RainResponder) (warningGuidedProtection strictIndustryResponse : Bool) : Bool :=
  match actor with
  | .educationOrCare | .publicTransitAuthority => warningGuidedProtection
  | .listedIndustry => strictIndustryResponse

theorem industryResponseSuffices (protection : Bool) :
    rainResponse .listedIndustry protection true = true := rfl

example : rainResponse .educationOrCare true false = true := by decide
example : rainResponse .publicTransitAuthority false true = false := by decide
example : rainResponse .listedIndustry true false = false := by decide
```

</details>

> 第十九条　市、县（市、区）人民政府以及承担行政管理职能的开发区管理机构建立健全自然灾害抢险救援资金保障机制和应急物资储备机制，设立应急救援专项资金，保障应急救援所需经费。

[第 19 条 · 抢险救援资金与物资保障 · 查看 Lean 形式化](安康市暴雨灾害预警与响应规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抢险救援资金与物资保障。市县级政府和具有行政管理职能的开发区机构，须落实资金保障机制、物资储备机制、应急救援专项资金和所需经费。 -/
def rescueResources (fundingMechanism suppliesReserve dedicatedFund sufficientFunding : Bool) : Bool :=
  fundingMechanism && suppliesReserve && dedicatedFund && sufficientFunding

theorem reserveRequired :
    rescueResources true false true true = false := by decide

example : rescueResources true true true true = true := by decide
example : rescueResources true true true false = false := by decide
```

</details>

### [安康市汉江水质保护条例](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第三条　汉江流域水质保护坚持生态优先、绿色发展、预防为主、系统治理、区域协作、公众参与、损害担责的原则。

[第 3 条 · 汉江流域水质保护原则 · 查看 Lean 形式化](安康市汉江水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汉江流域水质保护原则。将条文列举的七项原则分别记录，原则要求同时纳入。 -/
def protectionPrinciplesIncluded (ecology green prevention systemic regional publicParticipation accountability : Bool) : Bool :=
  ecology && green && prevention && systemic && regional && publicParticipation && accountability

theorem allProtectionPrinciplesIncluded :
    protectionPrinciplesIncluded true true true true true true true = true := by decide

example : protectionPrinciplesIncluded true true true true true false true = false := by decide
example : protectionPrinciplesIncluded true true true true true true false = false := by decide
```

</details>

> 第七条　汉江流域实行河湖长制，分级分段组织领导水资源保护、水污染防治、水域岸线管理、水环境治理等工作。

[第 7 条 · 河湖长制组织层级 · 查看 Lean 形式化](安康市汉江水质保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河湖长制组织层级。河湖长制对相关工作实行分级和分段组织领导。 -/
def riverChiefOrganization (riverChiefSystem byLevel byReach : Bool) : Bool :=
  riverChiefSystem && byLevel && byReach

theorem levelsAloneInsufficient (system : Bool) :
    riverChiefOrganization system true false = false := by
  cases system <;> decide

example : riverChiefOrganization true true true = true := by decide
example : riverChiefOrganization false true true = false := by decide
```

</details>

> 第四十条　本市人民政府与汉中市人民政府协商确定跨界区域河道汛期漂浮物联动打捞方案，明确清理责任、清理时间、范围、费用承担等事项。

[第 40 条 · 跨界河道汛期漂浮物联动打捞 · 查看 Lean 形式化](安康市汉江水质保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨界河道汛期漂浮物联动打捞。安康市政府与汉中市政府协商确定方案，须明确清理责任、时间、范围和费用承担。 -/
def jointSalvagePlanComplete (agreedWithHanzhong responsibility time scope costs : Bool) : Bool :=
  agreedWithHanzhong && responsibility && time && scope && costs

theorem missingCostAllocation (agreed responsibility time scope : Bool) :
    jointSalvagePlanComplete agreed responsibility time scope false = false := by
  simp [jointSalvagePlanComplete]

example : jointSalvagePlanComplete true true true true true = true := by decide
example : jointSalvagePlanComplete false true true true true = false := by decide
```

</details>

### [安康市汉阴凤堰梯田保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e)

索引公布日 2025-12-02，施行日 2026-03-01。

> 第十八条　汉阴县人民政府农业农村、生态环境、住房和城乡建设、文化和旅游广电、凤堰梯田管理机构和所在地的镇人民政府应当按照各自职责，加强凤堰梯田保护区域内的农业面源污染防治、病虫害防控、灌溉水质监测，防止有毒有害物质、农作物病虫害对凤堰梯田的生态环境造成破坏，对垃圾和污水应当实施无害化处理或者资源化利用。

[第 18 条 · 梯田保护区域职责及污染治理 · 查看 Lean 形式化](安康市汉阴凤堰梯田保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 梯田保护区域职责及污染治理。按各主体职责落实面源污染防治、病虫害防控、灌溉水质监测和生态损害防止义务。垃圾和污水分别实行无害化处理或资源化利用。 -/
def terraceProtection (runoffControl pestControl waterMonitoring damagePrevention
    wasteSafe wasteReused sewageSafe sewageReused : Bool) : Bool :=
  runoffControl && pestControl && waterMonitoring && damagePrevention &&
    (wasteSafe || wasteReused) && (sewageSafe || sewageReused)

theorem differentTreatmentMethodsAllowed :
    terraceProtection true true true true true false false true = true := by decide

example : terraceProtection true true true true false true true false = true := by decide
example : terraceProtection true true true true true false false false = false := by decide
```

</details>

> 第二十五条　禁止在凤堰梯田保护区域内实施下列行为：
> （一）擅自在保护范围内进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；
> （二）工程设计方案未经文物行政部门同意，擅自在建设控制地带内进行建设工程；
> （三）擅自迁移、拆除不可移动文物；
> （四）擅自修缮不可移动文物，明显改变文物原状；
> （五）未制定原址保护措施，或者原址保护措施未经文物行政部门批准，擅自开工建设；
> （六）进行大型基本建设工程，或者在保护范围、建设控制地带内进行建设工程，未依法进行考古调查、勘探；
> （七）擅自在原址重建已经全部毁坏的不可移动文物；
> （八）擅自从事文物修缮、迁移、重建；
> （九）侵占、毁坏水工程及堤防、护岸等有关设施，毁坏防汛、水文监测、水文地质监测设施的；
> （十）在水工程保护范围内，从事影响水工程运行和危害水工程安全的爆破、打井、采石、取土等活动的；
> （十一）占用耕地建窑、建坟或者擅自在耕地上建房、挖砂、采石、采矿、取土等，破坏种植条件的，或者因开发土地造成土地荒漠化、盐渍化的；
> （十二）随意倾倒、抛撒、堆放或者焚烧生活垃圾的；
> （十三）法律法规规定的其他禁止行为。

[第 25 条 · 保护区域内的禁止行为 · 查看 Lean 形式化](安康市汉阴凤堰梯田保护与利用条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域内的禁止行为。依十三项分别归类已经满足各项法定构成条件的行为，任一项成立即禁止。 -/
def prohibitedTerraceConduct (inside : Bool)
    (unauthorizedProtectionZoneWork unauthorizedControlZoneConstruction
      unauthorizedRemoval evidentChangeByUnauthorizedRepair unauthorizedGroundbreaking
      constructionWithoutArchaeology unauthorizedOnSiteReconstruction
      unauthorizedHeritageWork waterFacilityInterference hazardousWaterZoneWork
      cultivationLandDamage improperDomesticWaste otherProhibitedByLaw : Bool) : Bool :=
  inside && (unauthorizedProtectionZoneWork || unauthorizedControlZoneConstruction ||
    unauthorizedRemoval || evidentChangeByUnauthorizedRepair || unauthorizedGroundbreaking ||
    constructionWithoutArchaeology || unauthorizedOnSiteReconstruction ||
    unauthorizedHeritageWork || waterFacilityInterference || hazardousWaterZoneWork ||
    cultivationLandDamage || improperDomesticWaste || otherProhibitedByLaw)

theorem otherStatutoryProhibition :
    prohibitedTerraceConduct true false false false false false false false false false false false false true = true := by decide

example : prohibitedTerraceConduct true false false false false false false false false false false false true false = true := by decide
example : prohibitedTerraceConduct false false false false false false false false false false false false true false = false := by decide
```

</details>

### [安康市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1)

索引公布日 2026-08-01，施行日 2026-08-15。

> 第一条　为了加强烟花爆竹燃放管理，减少污染，保护环境，保障公共安全、人身安全、财产安全和公众健康，根据《中华人民共和国生态环境法典》、国务院《烟花爆竹安全管理条例》和有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。按管理、环境保护、三类安全和公众健康核查目的表述 -/
def fireworkPurposesCheck (manage reducePollution protectEnvironment publicSafety personalSafety propertySafety publicHealth : Bool) : Bool :=
  manage && reducePollution && protectEnvironment && publicSafety && personalSafety && propertySafety && publicHealth

theorem fireworkPurposes : fireworkPurposesCheck true true true true true true true = true ∧
    fireworkPurposesCheck true true true true true true false = false := by decide

example : fireworkPurposesCheck true true true true true true true = true := by decide
example : fireworkPurposesCheck true true true true true true false = false := by decide
```

</details>

> 第三条　烟花爆竹燃放应当坚持安全环保、文明节俭的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。按安全、环保、文明、节俭四项核查原则 -/
def fireworkPrinciplesCheck (safe environmental civil frugal : Bool) : Bool :=
  safe && environmental && civil && frugal

theorem fireworkPrinciples : fireworkPrinciplesCheck true true true true = true ∧
    fireworkPrinciplesCheck true true true false = false := by decide

example : fireworkPrinciplesCheck true true true true = true := by decide
example : fireworkPrinciplesCheck true true true false = false := by decide
```

</details>

> 第五条　安康高新技术产业开发区管理委员会、安康市恒口示范区管理委员会，镇人民政府、街道办事处应当履行其管理区域的烟花爆竹燃放管理职责。
> 居民委员会、村民委员会和机关、社会团体、企业事业单位以及其他组织应当协助做好其管理服务区域的烟花爆竹燃放管理工作。

[第 5 条 · 属地管理和协助 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地管理和协助。两个园区管委会及镇政府和街道办履行管理职责，相关组织履行协助职责 -/
def localFireworkRolesCheck (developmentZone demonstrationZone township subdistrict localOrganizationAssistance : Bool) : Bool :=
  developmentZone && demonstrationZone && township && subdistrict && localOrganizationAssistance

theorem localFireworkRoles : localFireworkRolesCheck true true true true true = true ∧
    localFireworkRolesCheck true true true true false = false := by decide

example : localFireworkRolesCheck true true true true true = true := by decide
example : localFireworkRolesCheck true true true true false = false := by decide
```

</details>

> 第九条　在限制燃放烟花爆竹区域，允许燃放烟花爆竹的时间为农历除夕至次年正月十五，其他时间不得燃放烟花爆竹。

[第 9 条 · 限制燃放区的农历许可时间 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制燃放区的农历许可时间。限制区允许燃放的日期是除夕至次年正月十五，其他日期禁止 -/
def restrictedZoneFireworksWindow
    (restrictedZone lunarNewYearEve firstLunarMonth : Bool) (lunarDay : Nat) : Bool :=
  restrictedZone && (lunarNewYearEve || (firstLunarMonth && decide (1 ≤ lunarDay ∧ lunarDay ≤ 15)))

theorem ankangLunarFireworksWindow :
    restrictedZoneFireworksWindow true false true 15 = true ∧
    restrictedZoneFireworksWindow true false true 16 = false := by decide

example : restrictedZoneFireworksWindow true true false 29 = true := by decide
example : restrictedZoneFireworksWindow true false false 15 = false := by decide
```

</details>

> 第十条　重污染天气期间，本市行政区域内一律禁止燃放烟花爆竹。
> 市人民政府应当及时发布重污染天气预报信息，并提示市民在此期间禁止燃放烟花爆竹。

[第 10 条 · 第二款的公共信息发布 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的公共信息发布。重污染天气触发市政府及时发布预报并向市民作禁放提示 -/
def pollutionNoticeCheck (heavyPollution timelyForecast residentNotice : Bool) : Bool :=
  !(heavyPollution) || (timelyForecast && residentNotice)

theorem pollutionNotice : pollutionNoticeCheck true true false = false := by decide

example : pollutionNoticeCheck true true true = true := by decide
example : pollutionNoticeCheck true true false = false := by decide
```

</details>

> 第十一条　本市范围内允许燃放的烟花爆竹产品品种、规格，由市人民政府公安机关会同同级应急管理、生态环境、市场监督管理等部门确定并公告。

[第 11 条 · 行政确定与公告程序 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政确定与公告程序。由市政府公安机关会同同级所列部门确定事项并公告 -/
def fireworkPublicationCheck (municipalPolice emergencyConsulted environmentConsulted marketConsulted published : Bool) : Bool :=
  municipalPolice && emergencyConsulted && environmentConsulted && marketConsulted && published

theorem fireworkPublication : fireworkPublicationCheck true true true true true = true ∧
    fireworkPublicationCheck true true true true false = false := by decide

example : fireworkPublicationCheck true true true true true = true := by decide
example : fireworkPublicationCheck true true true true false = false := by decide
```

</details>

> 第十三条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安机关提出申请，依法取得《焰火燃放许可证》后，按照许可要求燃放。
> 公安机关应当严格审查燃放作业单位资质、作业人员资格，监督指导并协助主办单位做好安全保卫、消防救援和警戒工作。

[第 13 条 · 第一款的许可申请程序 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的许可申请程序。主办单位按分级规定向公安机关申请并依法取得许可证 -/
def fireworkApplicationCheck (organizerApplied properPoliceLevel permitObtained : Bool) : Bool :=
  organizerApplied && properPoliceLevel && permitObtained

theorem fireworkApplication : fireworkApplicationCheck true true true = true ∧
    fireworkApplicationCheck true true false = false := by decide

example : fireworkApplicationCheck true true true = true := by decide
example : fireworkApplicationCheck true true false = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹区域和地点、限制燃放烟花爆竹区域提供宴席服务的饭店、酒店、宾馆、农家乐等经营者，应当在提供服务前告知宴席举办者不得违法燃放烟花爆竹的规定，对违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的应当及时向公安机关报告。

[第 14 条 · 宴席经营者的告知、劝阻和报告义务 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宴席经营者的告知、劝阻和报告义务。指定区域经营者在服务前告知；遇违法行为应劝阻，劝阻无效及时报告公安机关 -/
def banquetDutiesCheck (coveredArea priorNotice violation dissuaded dissuasionFailed promptReport : Bool) : Bool :=
  !(coveredArea) || (priorNotice && (!violation || (dissuaded && (!dissuasionFailed || promptReport))))

theorem banquetDuties : banquetDutiesCheck true true true true true false = false := by decide

example : banquetDutiesCheck true true true true true true = true := by decide
example : banquetDutiesCheck true true true true true false = false := by decide
```

</details>

> 第十五条　物业服务企业应当督促业主遵守本条例的相关规定，对在物业服务区域内违法燃放烟花爆竹的行为应当予以劝阻，劝阻无效的应当及时向公安机关报告。

[第 15 条 · 物业服务企业的督促、劝阻和报告义务 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务企业的督促、劝阻和报告义务。督促业主守规；服务区域内遇违法行为应劝阻，劝阻无效及时报告公安机关 -/
def propertyDutiesCheck (remindedOwners localViolation dissuaded dissuasionFailed promptReport : Bool) : Bool :=
  !(true) || (remindedOwners && (!localViolation || (dissuaded && (!dissuasionFailed || promptReport))))

theorem propertyDuties : propertyDutiesCheck true true true true false = false := by decide

example : propertyDutiesCheck true true true true true = true := by decide
example : propertyDutiesCheck true true true true false = false := by decide
```

</details>

> 第十七条　任何单位和个人在燃放烟花爆竹后应当及时清理现场残留物。

[第 17 条 · 场地清理义务 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地清理义务。实施燃放的单位或个人应及时清理现场残留物 -/
def siteCleanupCheck (fired timelyCleanup : Bool) : Bool :=
  !(fired) || (timelyCleanup)

theorem siteCleanup : siteCleanupCheck true false = false := by decide

example : siteCleanupCheck true true = true := by decide
example : siteCleanupCheck true false = false := by decide
```

</details>

> 第二十三条　公安、应急管理、生态环境、住房和城乡建设、城市管理、市场监督管理等有关部门直接负责的主管人员和其他直接责任人员，在烟花爆竹燃放管理工作中有下列行为之一的，由其所在单位或者上级主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：
> （一）违法实施行政许可的；
> （二）不受理、不及时核查处理举报的；
> （三）不依法查处违法销售、燃放烟花爆竹的行为的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 23 条 · 行政处分及刑事责任的触发 · 查看 Lean 形式化](安康市烟花爆竹燃放管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分及刑事责任的触发。直接责任人员存在列举失职行为依法处分，由所在单位或上级主管部门实施；构成犯罪依法追究刑事责任 -/
def departmentLiabilityCheck (directResponsibility illegalPermit ignoredReport ignoredViolation otherMisconduct unitDiscipline superiorDiscipline crime criminalProceedings : Bool) : Bool :=
  !(directResponsibility && (illegalPermit || ignoredReport || ignoredViolation || otherMisconduct)) || ((unitDiscipline || superiorDiscipline) && (!crime || criminalProceedings))

theorem departmentLiability : departmentLiabilityCheck true false true false false true false true false = false := by decide

example : departmentLiabilityCheck true false true false false true false true true = true := by decide
example : departmentLiabilityCheck true false true false false true false true false = false := by decide
```

</details>

### [安康市物业服务与管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825)

索引公布日 2023-01-19，施行日 2023-06-01。

> 第二十一条　房屋的所有权人为业主。
> 基于买卖、赠与、继承、拆迁补偿或者其他符合法律、法规规定的形式，已经合法占有建筑物专有部分，但尚未依法办理所有权登记的个人或者单位，视为业主。
> 业主转让建筑物内的专有部分，其对共有部分、共用设施设备享有的共有和共同管理的权利一并转让。

[第 21 条 · 业主资格与随专有部分转让的权利 · 查看 Lean 形式化](安康市物业服务与管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主资格与随专有部分转让的权利。房屋所有权人系业主，个人或者单位依合规形式合法占有专有部分且未依法登记时视为业主，业主转让专有部分时共有与共同管理权利随同转让 -/
def qualifiesAsOwner (ownsDwelling lawfulBasis lawfulPossession registered : Bool) : Bool :=
  ownsDwelling || (lawfulBasis && lawfulPossession && !registered)

def accompanyingRights (owner transfersExclusivePart : Bool) : Bool × Bool :=
  (owner && transfersExclusivePart, owner && transfersExclusivePart)

theorem deemedOwnerAndTransfer :
    qualifiesAsOwner false true true false = true ∧
      accompanyingRights true true = (true, true) := by decide

example : qualifiesAsOwner true false false true = true := by decide
example : qualifiesAsOwner false true false false = false := by decide
example : accompanyingRights true false = (false, false) := by decide
```

</details>

> 第七十四条　业主缴存的维修资金属于全体业主所有；从公有住房售房款中提取的维修资金属于公有住房售房单位所有。

[第 74 条 · 两种来源的维修资金归属 · 查看 Lean 形式化](安康市物业服务与管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两种来源的维修资金归属。业主缴存资金由全体业主所有，从公房售房款提取的资金由公房售房单位所有 -/
inductive MaintenanceFundSource where
  | ownerDeposit
  | publicHousingSaleProceeds
  deriving DecidableEq

inductive MaintenanceFundHolder where
  | allOwners
  | publicHousingSeller
  deriving DecidableEq

def maintenanceFundHolder : MaintenanceFundSource → MaintenanceFundHolder
  | .ownerDeposit => .allOwners
  | .publicHousingSaleProceeds => .publicHousingSeller

theorem maintenanceFundTitleBySource (source : MaintenanceFundSource) :
    maintenanceFundHolder source = .allOwners ↔ source = .ownerDeposit := by
  cases source <;> decide

example : maintenanceFundHolder .publicHousingSaleProceeds = .publicHousingSeller := by decide
example : maintenanceFundHolder .publicHousingSaleProceeds ≠ .allOwners := by decide
```

</details>

### [安康市生态文明建设促进条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c)

索引公布日 2025-03-29，施行日 2025-03-29。

> 第二十四条　市、县（市、区）人民政府健全林长制，开展植树造林，实施森林抚育，优化树种、林分结构，发挥群防作用，加强森林（草原）防灭火和林业有害生物防治工作，增加森林蓄积，增强森林生态功能。

[第 24 条 · 市级和县级人民政府的林业建设职责 · 查看 Lean 形式化](安康市生态文明建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级和县级人民政府的林业建设职责。市、县（市、区）人民政府负责健全林长制、植树造林、森林抚育，优化树种和林分结构、增加森林蓄积及增强森林生态功能 -/
inductive GovernmentTier where
  | prefectureCity
  | county
  | countyLevelCity
  | district
  | township
  deriving DecidableEq

structure ForestryMeasures where
  forestChiefSystem : Bool
  afforestation : Bool
  forestTending : Bool
  optimizeSpecies : Bool
  optimizeStandStructure : Bool
  increaseGrowingStock : Bool
  strengthenEcologicalFunctions : Bool

def completesForestryMeasures (measures : ForestryMeasures) : Bool :=
  measures.forestChiefSystem && measures.afforestation && measures.forestTending &&
    measures.optimizeSpecies && measures.optimizeStandStructure &&
    measures.increaseGrowingStock && measures.strengthenEcologicalFunctions

def coveredForestryGovernment : GovernmentTier → Bool
  | .prefectureCity | .county | .countyLevelCity | .district => true
  | .township => false

theorem forestryStewardshipDuties (tier : GovernmentTier) :
    coveredForestryGovernment tier = true ↔
      tier = .prefectureCity ∨ tier = .county ∨ tier = .countyLevelCity ∨ tier = .district := by
  cases tier <;> decide

example : coveredForestryGovernment .countyLevelCity = true := by decide
example : coveredForestryGovernment .township = false := by decide
example : completesForestryMeasures ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : completesForestryMeasures ⟨true, true, true, true, false, true, true⟩ = false := by decide
```

</details>

### [安康市生态旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a)

索引公布日 2024-09-30，施行日 2025-05-01。

> 第三条　本条例所称生态旅游是以可持续发展为理念，以实现人与自然和谐为原则，以保护生态环境为前提，依托良好的自然生态环境和与之共生的人文生态，开展生态体验、生态认知、生态教育并获得身心愉悦的旅游方式。

[第 3 条 · 生态旅游定义 · 查看 Lean 形式化](安康市生态旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态旅游定义。记录可持续发展、人与自然和谐、生态保护前提、自然与人文生态及活动特征。 -/
def ecotourismDefinition (sustainable harmony protection naturalEcology culturalEcology experience learning education enjoyment : Bool) : Bool :=
  sustainable && harmony && protection && naturalEcology && culturalEcology &&
    experience && learning && education && enjoyment

theorem protectionIsPrerequisite (sustainable harmony naturalEcology culturalEcology experience learning education enjoyment : Bool) :
    ecotourismDefinition sustainable harmony false naturalEcology culturalEcology experience learning education enjoyment = false := by
  simp [ecotourismDefinition]

example : ecotourismDefinition true true true true true true true true true = true := by decide
example : ecotourismDefinition true true false true true true true true true = false := by decide
```

</details>

### [安康市红色文化遗存保护利用条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c)

索引公布日 2025-08-04，施行日 2025-09-30。

> 第二十条　在红色文化遗存的保护范围内，禁止下列行为：
> （一）进行其他建设工程或者爆破、钻探、挖掘等作业，但是依法经过批准的除外；
> （二）在本体和保护设施、标志、界碑上刻划、涂污、涂画、张贴；
> （三）排放污水、堆放垃圾及其他废弃物、挖砂取土取石；
> （四）生产、存储易燃易爆、放射性、腐蚀性等危险物品；
> （五）设置和红色文化遗存环境风貌明显不符的户外广告设施和标志标识；
> （六）侵占红色文化遗存的土地和设施；
> （七）实施其他有损红色文化遗存安全、环境风貌和纪念氛围的行为。

[第 20 条 · 保护范围内禁止行为第（二）（三）（五）（六）项 · 查看 Lean 形式化](安康市红色文化遗存保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内禁止行为第（二）（三）（五）（六）项。保护范围内禁止涂刻张贴、排污弃废和取砂土石、设置明显不符的户外广告设施和标识及侵占土地设施 -/
def prohibitedInHeritageArea (inArea defacing dischargeOrExtraction mismatchedSign encroachment : Bool) : Bool :=
  inArea && (defacing || dischargeOrExtraction || mismatchedSign || encroachment)

theorem protectionAreaBan (inArea defacing dischargeOrExtraction mismatchedSign encroachment : Bool) :
    prohibitedInHeritageArea inArea defacing dischargeOrExtraction mismatchedSign encroachment = true ↔
      inArea = true ∧ (defacing = true ∨ dischargeOrExtraction = true ∨
        mismatchedSign = true ∨ encroachment = true) := by
  simp [prohibitedInHeritageArea, Bool.and_eq_true, Bool.or_eq_true, or_assoc]

example : prohibitedInHeritageArea true false false true false = true := by decide
example : prohibitedInHeritageArea false true true true true = false := by decide
```

</details>

### [安康市街道居民议事工作规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36)

索引公布日 2026-03-30，施行日 2026-06-01。

> 第三条　本规定所称街道居民议事，是指县（市、区）人大常委会街道工作委员会（以下简称人大街道工委）组织成立街道居民议事会，通过召开居民议事会会议等方式，围绕本街道经济社会发展、民生服务保障、生态环境保护、基层社会治理等事项开展的居民议事活动。

[第 3 条 · 街道居民议事定义 · 查看 Lean 形式化](安康市街道居民议事工作规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道居民议事定义。人大街道工委组织成立街道居民议事会，通过议事会议等方式讨论本街道相关事项。 -/
def residentDeliberation (formedByWorkCommittee throughDeliberation localAffairs : Bool) : Bool :=
  formedByWorkCommittee && throughDeliberation && localAffairs

theorem committeeFormationRequired (throughDeliberation localAffairs : Bool) :
    residentDeliberation false throughDeliberation localAffairs = false := by
  simp [residentDeliberation]

example : residentDeliberation true true true = true := by decide
example : residentDeliberation true true false = false := by decide
```

</details>

> 第十一条　街道居民议事会成员的议事期限一般为五年。

[第 11 条 · 成员一般议事期限 · 查看 Lean 形式化](安康市街道居民议事工作规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 成员一般议事期限。以年为单位记录通常期限五年。 -/
def ordinaryDeliberationTerm (years : Nat) : Bool :=
  years == 5

theorem ordinaryTermIffFive (years : Nat) :
    ordinaryDeliberationTerm years = true ↔ years = 5 := by
  simp [ordinaryDeliberationTerm]

example : ordinaryDeliberationTerm 5 = true := by decide
example : ordinaryDeliberationTerm 4 = false := by decide
```

</details>

> 第十三条　人大街道工委应当围绕涉及街道居民切身利益的公共事务及需要解决的实际问题等，广泛征集街道居民议事会议题，研究确定是否列入街道居民议事会或者专项议事活动议题并以适当形式公开。

[第 13 条 · 街道居民议事议题征集与公开 · 查看 Lean 形式化](安康市街道居民议事工作规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道居民议事议题征集与公开。围绕切身利益公共事务、实际问题等广泛征集，经研究确定是否列入议题，并以适当形式公开。 -/
def agendaProcedureComplete (relevant broadlySolicited decided disclosed : Bool) : Bool :=
  relevant && broadlySolicited && decided && disclosed

theorem agendaDecisionRequiresDisclosure (relevant : Bool) :
    agendaProcedureComplete relevant true true false = false := by
  simp [agendaProcedureComplete]

example : agendaProcedureComplete true true true true = true := by decide
example : agendaProcedureComplete true true false true = false := by decide
```

</details>

### [安康市陕南民歌保护传承发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30)

索引公布日 2024-12-03，施行日 2025-03-01。

> 第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。

[第 4 条 · 陕南民歌保护传承发展原则 · 查看 Lean 形式化](安康市陕南民歌保护传承发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 陕南民歌保护传承发展原则。分别记录党的领导、政府主导、社会参与、区域协作及依法保障。 -/
def folkSongPrinciplesIncluded (partyLeadership governmentLeadership socialParticipation regionalCooperation legalSafeguards : Bool) : Bool :=
  partyLeadership && governmentLeadership && socialParticipation && regionalCooperation && legalSafeguards

theorem regionalCooperationRequired (party government social safeguards : Bool) :
    folkSongPrinciplesIncluded party government social false safeguards = false := by
  simp [folkSongPrinciplesIncluded]

example : folkSongPrinciplesIncluded true true true true true = true := by decide
example : folkSongPrinciplesIncluded true true false true true = false := by decide
```

</details>

> 第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。

[第 18 条 · 参与陕南民歌保护传承发展的税收优惠 · 查看 Lean 形式化](安康市陕南民歌保护传承发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参与陕南民歌保护传承发展的税收优惠。公民、法人或其他组织采取条文所述方式参与，并按适用法律享受优惠。 -/
def folkSongTaxBenefitApplies (eligibleEntity participating legallyEligible : Bool) : Bool :=
  eligibleEntity && participating && legallyEligible

theorem taxTreatmentRequiresLegalEligibility (eligibleEntity : Bool) :
    folkSongTaxBenefitApplies eligibleEntity true false = false := by
  simp [folkSongTaxBenefitApplies]

example : folkSongTaxBenefitApplies true true true = true := by decide
example : folkSongTaxBenefitApplies true false true = false := by decide
```

</details>

### [安康市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa)

索引公布日 2026-08-01。

> 第五十二条　本条例自2026年10月1日起施行。

[第 52 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [安康市12345政务服务便民热线条例](原文/安康市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [11](安康市12345政务服务便民热线条例.lean#L11) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 13 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 办理程度核对](条文补录2501.lean#L13) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 分句条件义务](条文补录601.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [19](安康市12345政务服务便民热线条例.lean#L24) · [第 20 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 21 条 · 如实提供](条文补录1201.lean#L39) · [22](安康市12345政务服务便民热线条例.lean#L43) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 24 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 26 条 · 任一情形](条文补录001.lean#L14) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 28 条 · 周期办理](条文补录1201.lean#L52) · [第 29 条 · 加强工作](条文补录1701.lean#L12) · [第 30 条 · 及时办理](条文补录1201.lean#L65) · [第 31 条 · 并列两项任务](条文补录1101.lean#L13) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 33 条 · 层级履行核对](条文补录4701.lean#L13) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 38 条 · 责任转致核对](条文补录3301.lean#L12) · [第 39 条 · 何时开始施行](条文补录001.lean#L33) |
| [安康市中小学劳动教育促进条例](原文/安康市中小学劳动教育促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 明示途径核对](条文补录2701.lean#L12) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 12 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 13 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L23) · [第 15 条 · 义务](行为规范001.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L31) · [第 17 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 义务](行为规范001.lean#L39) · [20](安康市中小学劳动教育促进条例.lean#L11) · [第 21 条 · 主体许可行为](条文补录901.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L43) · [第 23 条 · 义务](行为规范001.lean#L47) · [第 24 条 · 义务](行为规范001.lean#L51) · [第 25 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [27](安康市中小学劳动教育促进条例.lean#L26) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 31 条 · 并列三项任务](条文补录1101.lean#L26) · [第 32 条 · 条件义务](条文补录401.lean#L28) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 34 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 36 条 · 并列四项任务](条文补录1101.lean#L39) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 39 条 · 责任转致核对](条文补录3301.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L46) |
| [安康市化龙山国家级自然保护区条例](原文/安康市化龙山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](安康市化龙山国家级自然保护区条例.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 6 条 · 条件许可行为](条文补录901.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L58) · [8](安康市化龙山国家级自然保护区条例.lean#L31) · [第 9 条 · 层级职责核对](条文补录4701.lean#L28) · [第 10 条 · 及时办理](条文补录1201.lean#L78) · [11](安康市化龙山国家级自然保护区条例.lean#L53) · [第 12 条 · 分句条件义务](条文补录601.lean#L27) · [第 13 条 · 义务](行为规范001.lean#L62) · [14](安康市化龙山国家级自然保护区条例.lean#L66) · [15](安康市化龙山国家级自然保护区条例.lean#L86) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L66) · [第 19 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 21 条 · 主体许可行为](条文补录901.lean#L38) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 23 条 · 禁止行为](条文补录001.lean#L59) · [第 24 条 · 义务](行为规范001.lean#L70) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 26 条 · 规定要求核对](条文补录1401.lean#L26) · [27](安康市化龙山国家级自然保护区条例.lean#L107) · [第 28 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 31 条 · 罚款上限](条文补录101.lean#L13) · [第 32 条 · 罚款区间](条文补录001.lean#L83) · [第 33 条 · 罚款上限](条文补录101.lean#L25) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 条件权利行使](条文补录901.lean#L51) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 39 条 · 何时开始施行](条文补录14401.lean#L14) |
| [安康市历史文化街区保护条例](原文/安康市历史文化街区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191971b88841abf) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [3](安康市历史文化街区保护条例.lean#L11) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 层级职责核对](条文补录4701.lean#L43) · [第 7 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 加强工作](条文补录1701.lean#L38) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 14 条 · 表彰适用对象核对](条文补录4801.lean#L12) · [第 15 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 16 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 17 条 · 规划方案核对](条文补录1401.lean#L39) · [18](安康市历史文化街区保护条例.lean#L25) · [第 19 条 · 规定要求核对](条文补录1401.lean#L52) · [第 20 条 · 组织开展活动](条文补录1701.lean#L51) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 23 条 · 规定要求核对](条文补录1401.lean#L65) · [第 24 条 · 普遍禁止](条文补录701.lean#L14) · [第 25 条 · 规划方案核对](条文补录1401.lean#L78) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 28 条 · 并列两项任务](条文补录1101.lean#L52) · [第 29 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 31 条 · 罚款区间](条文补录001.lean#L97) · [第 32 条 · 罚款区间](数值规则.lean#L24) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 法律法规转致](条文补录1001.lean#L104) · [第 35 条 · 何时开始施行](条文补录001.lean#L110) |
| [安康市地方立法条例](原文/安康市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 9 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 13 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 14 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L39) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 过半数](条文补录101.lean#L36) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L41) · [第 24 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 派员职责核对](条文补录2801.lean#L52) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 31 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L12) · [33](安康市地方立法条例.lean#L13) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L92) · [第 36 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 37 条 · 过半数](条文补录101.lean#L49) · [第 38 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 条件义务](条文补录401.lean#L67) · [第 41 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 42 条 · 及时办理](条文补录1201.lean#L104) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 46 条 · 决定审批主体](条文补录2201.lean#L12) · [第 47 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 48 条 · 过半数](条文补录101.lean#L64) · [第 49 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 51 条 · 办理程度核对](条文补录2501.lean#L39) · [第 52 条 · 义务](行为规范001.lean#L88) · [第 53 条 · 阶段义务](条文补录501.lean#L28) · [第 54 条 · 清单义务适用](条文补录2001.lean#L27) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 56 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 57 条 · 数量下限](条文补录101.lean#L77) · [第 58 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 60 条 · 条件义务](条文补录401.lean#L80) · [第 61 条 · 义务](行为规范001.lean#L92) · [第 62 条 · 阶段义务](条文补录501.lean#L41) · [第 63 条 · 义务](行为规范001.lean#L96) · [第 64 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 65 条 · 义务](行为规范001.lean#L100) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 68 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 69 条 · 本市两类规范的地域范围](条文补录29301.lean#L8) · [第 70 条 · 本市法规与规章的效力位阶](条文补录29301.lean#L23) · [第 71 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 72 条 · 当时授权分支核对](条文补录3701.lean#L26) · [第 73 条 · 过半数](条文补录101.lean#L89) · [第 74 条 · 任一情形](条文补录001.lean#L153) · [第 75 条 · 日数余量](条文补录001.lean#L171) · [第 76 条 · 日数余量](条文补录001.lean#L184) · [第 77 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 78 条 · 日数余量](条文补录001.lean#L197) · [第 79 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 80 条 · 日数余量](条文补录001.lean#L212) · [第 81 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 82 条 · 何时开始施行](条文补录14201.lean#L14) |
| [安康市城市文明养犬管理条例](原文/安康市城市文明养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](安康市城市文明养犬管理条例.lean#L11) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [5](安康市城市文明养犬管理条例.lean#L28) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [7](安康市城市文明养犬管理条例.lean#L141) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 义务](行为规范001.lean#L142) · [第 10 条 · 期限余量](数值规则.lean#L66) · [第 11 条 · 全部条件](条文补录001.lean#L284) · [第 12 条 · 全部条件](条文补录001.lean#L302) · [第 13 条 · 工作日数余量](条文补录001.lean#L320) · [14](安康市城市文明养犬管理条例.lean#L50) · [15](安康市城市文明养犬管理条例.lean#L63) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L12) · [17](安康市城市文明养犬管理条例.lean#L86) · [第 18 条 · 分项义务](条文补录301.lean#L85) · [第 19 条 · 层级权限核对](条文补录14804.lean#L13) · [第 20 条 · 分项义务](条文补录301.lean#L109) · [第 21 条 · 鼓励事项](条文补录1501.lean#L54) · [第 22 条 · 条件义务](条文补录401.lean#L119) · [第 23 条 · 分项义务](条文补录301.lean#L128) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L97) · [28](安康市城市文明养犬管理条例.lean#L100) · [第 29 条 · 日数余量](条文补录001.lean#L334) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 罚款区间](条文补录001.lean#L347) · [32](安康市城市文明养犬管理条例.lean#L118) · [第 33 条 · 罚款区间](条文补录001.lean#L360) · [第 34 条 · 罚款区间](条文补录001.lean#L373) · [第 35 条 · 罚款区间](条文补录001.lean#L386) · [第 36 条 · 罚款区间](条文补录001.lean#L404) · [第 37 条 · 罚款区间](条文补录001.lean#L417) · [第 38 条 · 罚款区间](条文补录001.lean#L430) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L82) · [第 41 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L443) |
| [安康市暴雨灾害预警与响应规定](原文/安康市暴雨灾害预警与响应规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426) | 23 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L202) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 10 条 · 村居委员会职责](条文补录701.lean#L66) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 14 条 · 阶段义务](条文补录501.lean#L119) · [第 15 条 · 分句条件义务](条文补录601.lean#L118) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L46) · [17](安康市暴雨灾害预警与响应规定.lean#L11) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [19](安康市暴雨灾害预警与响应规定.lean#L33) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 22 条 · 法律法规转致](条文补录1001.lean#L260) · [第 23 条 · 何时开始施行](条文补录001.lean#L583) |
| [安康市汉江水质保护条例](原文/安康市汉江水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae63d750041) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L124) · [3](安康市汉江水质保护条例.lean#L11) · [第 4 条 · 标准规范核对](条文补录1401.lean#L156) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L207) · [7](安康市汉江水质保护条例.lean#L25) · [第 8 条 · 鼓励事项](条文补录1501.lean#L194) · [第 9 条 · 主体权利行使](条文补录901.lean#L103) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 11 条 · 加强工作](条文补录1701.lean#L142) · [第 12 条 · 并列义务](条文补录401.lean#L171) · [第 13 条 · 加强工作](条文补录1701.lean#L155) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 并列义务](条文补录401.lean#L184) · [第 17 条 · 层级履行核对](条文补录4701.lean#L133) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 义务](行为规范001.lean#L237) · [第 20 条 · 条件义务](条文补录401.lean#L197) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 24 条 · 条件禁止](条文补录401.lean#L210) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L241) · [第 27 条 · 编制文件](条文补录1601.lean#L246) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 及时办理](条文补录1201.lean#L143) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 35 条 · 并列三项任务](条文补录1101.lean#L260) · [第 36 条 · 并列五项任务](条文补录1101.lean#L273) · [第 37 条 · 禁止行为](条文补录001.lean#L703) · [第 38 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 39 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [40](安康市汉江水质保护条例.lean#L40) · [第 41 条 · 鼓励事项](条文补录1501.lean#L208) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 43 条 · 罚款区间](条文补录001.lean#L726) · [第 44 条 · 罚款区间](条文补录001.lean#L739) · [第 45 条 · 罚款区间](条文补录001.lean#L752) · [第 46 条 · 罚款区间](数值规则.lean#L115) · [第 47 条 · 罚款区间](条文补录001.lean#L766) · [第 48 条 · 罚款区间](条文补录001.lean#L779) · [第 49 条 · 罚款区间](条文补录001.lean#L793) · [第 50 条 · 罚款区间](条文补录001.lean#L808) · [第 51 条 · 罚款区间](条文补录001.lean#L822) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 53 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 54 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 55 条 · 何时开始施行](条文补录14201.lean#L45) |
| [安康市汉阴凤堰梯田保护与利用条例](原文/安康市汉阴凤堰梯田保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L248) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 11 条 · 开展活动](条文补录1701.lean#L207) · [第 12 条 · 义务](行为规范001.lean#L252) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 14 条 · 办理程度核对](条文补录2501.lean#L78) · [第 15 条 · 结合情形核对](条文补录2701.lean#L103) · [第 16 条 · 加强工作](条文补录1701.lean#L220) · [第 17 条 · 义务](行为规范001.lean#L256) · [18](安康市汉阴凤堰梯田保护与利用条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 21 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 24 条 · 立即办理](条文补录1201.lean#L156) · [25](安康市汉阴凤堰梯田保护与利用条例.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L260) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 29 条 · 鼓励支持职责核对](条文补录2801.lean#L104) · [第 30 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 31 条 · 鼓励事项](条文补录1501.lean#L236) · [第 32 条 · 罚款区间](条文补录001.lean#L853) · [第 33 条 · 罚款区间](数值规则.lean#L128) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 35 条 · 罚款区间](条文补录001.lean#L867) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 37 条 · 责任转致核对](条文补录3301.lean#L152) · [第 38 条 · 何时开始施行](条文补录001.lean#L880) |
| [安康市烟花爆竹燃放管理条例](原文/安康市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5a39a1af1) | 25 | [1](安康市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L429) · [3](安康市烟花爆竹燃放管理条例.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [5](安康市烟花爆竹燃放管理条例.lean#L39) · [第 6 条 · 并列两项任务](条文补录1101.lean#L325) · [第 7 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L8) · [第 8 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [9](安康市烟花爆竹燃放管理条例.lean#L163) · [10](安康市烟花爆竹燃放管理条例.lean#L54) · [11](安康市烟花爆竹燃放管理条例.lean#L68) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [13](安康市烟花爆竹燃放管理条例.lean#L82) · [14](安康市烟花爆竹燃放管理条例.lean#L97) · [15](安康市烟花爆竹燃放管理条例.lean#L110) · [第 16 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [17](安康市烟花爆竹燃放管理条例.lean#L123) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 19 条 · 阶段义务](条文补录501.lean#L171) · [第 20 条 · 罚款区间](数值规则.lean#L141) · [第 21 条 · 罚款区间](条文补录001.lean#L906) · [第 22 条 · 罚款区间](条文补录001.lean#L919) · [23](安康市烟花爆竹燃放管理条例.lean#L136) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L166) · [第 25 条 · 何时开始施行](条文补录14401.lean#L28) |
| [安康市物业服务与管理条例](原文/安康市物业服务与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825) | 97 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L445) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 5 条 · 义务](行为规范001.lean#L274) · [第 6 条 · 鼓励事项](条文补录1501.lean#L264) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 并列行为核对](条文补录2301.lean#L82) · [第 9 条 · 日数余量](条文补录001.lean#L934) · [第 10 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 11 条 · 另有规定转致核对](条文补录3301.lean#L180) · [第 12 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 13 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 14 条 · 听取职责核对](条文补录2801.lean#L130) · [第 15 条 · 并列义务](条文补录401.lean#L249) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 17 条 · 办理管理主体](条文补录2201.lean#L77) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 19 条 · 日数余量](条文补录001.lean#L949) · [第 20 条 · 日数余量](条文补录001.lean#L964) · [21](安康市物业服务与管理条例.lean#L11) · [第 22 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 23 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 24 条 · 主体许可行为](条文补录901.lean#L129) · [第 25 条 · 列举条件择一核对](条文补录4201.lean#L39) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 28 条 · 协助职责核对](条文补录2801.lean#L143) · [第 29 条 · 日数余量](条文补录001.lean#L985) · [第 30 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 33 条 · 分项义务](条文补录301.lean#L464) · [第 34 条 · 日数余量](条文补录001.lean#L1008) · [第 35 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 36 条 · 日数余量](条文补录001.lean#L1023) · [第 37 条 · 分项禁止](条文补录301.lean#L484) · [第 38 条 · 列举情形之一](条文补录301.lean#L507) · [第 39 条 · 期限余量](数值规则.lean#L154) · [第 40 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L1040) · [第 42 条 · 日数余量](条文补录001.lean#L1054) · [第 43 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 44 条 · 直接负责事项](条文补录801.lean#L146) · [第 45 条 · 任一情形](条文补录001.lean#L1070) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 47 条 · 日数余量](条文补录001.lean#L1087) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 49 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 50 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 51 条 · 可选决策程序](条文补录3101.lean#L124) · [第 52 条 · 日数余量](条文补录001.lean#L1103) · [第 53 条 · 及时办理](条文补录1201.lean#L169) · [第 54 条 · 分项禁止](条文补录301.lean#L530) · [第 55 条 · 及时办理](条文补录1201.lean#L182) · [第 56 条 · 条件义务](条文补录401.lean#L262) · [第 57 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 59 条 · 义务](行为规范001.lean#L278) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 61 条 · 阶段义务](条文补录501.lean#L184) · [第 62 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 63 条 · 日数余量](条文补录001.lean#L1131) · [第 64 条 · 日数余量](条文补录001.lean#L1147) · [第 65 条 · 数量上限](条文补录101.lean#L165) · [第 66 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 67 条 · 禁止](行为规范001.lean#L282) · [第 68 条 · 及时办理](条文补录1201.lean#L195) · [第 69 条 · 条件义务](条文补录401.lean#L275) · [第 70 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 71 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 72 条 · 条件禁止](条文补录401.lean#L288) · [第 73 条 · 义务](行为规范001.lean#L286) · [74](安康市物业服务与管理条例.lean#L32) · [第 75 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 76 条 · 制定编制主体](条文补录2201.lean#L90) · [第 77 条 · 条件与规范方向核对](条文补录14802.lean#L11) · [第 78 条 · 单项禁止记录核对](条文补录14801.lean#L12) · [第 79 条 · 转引依据与办理记录](条文补录14805.lean#L10) · [第 80 条 · 建立与健全事项](条文补录1601.lean#L285) · [第 81 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 82 条 · 按引导语核对前两项义务](条文补录16301.lean#L164) · [第 83 条 · 逐项分工核对](条文补录4301.lean#L92) · [第 84 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 85 条 · 明列依据与可选行为核对](条文补录7401.lean#L71) · [第 86 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 87 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 88 条 · 罚款区间](条文补录001.lean#L1167) · [第 89 条 · 罚款区间](条文补录001.lean#L1185) · [第 90 条 · 罚款区间](条文补录001.lean#L1205) · [第 91 条 · 罚款区间](条文补录001.lean#L1218) · [第 92 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 93 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 94 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 95 条 · 法律法规转致](条文补录1001.lean#L403) · [第 96 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 97 条 · 何时开始施行](条文补录14401.lean#L42) |
| [安康市生态文明建设促进条例](原文/安康市生态文明建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196aa218e01794c) | 56 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L559) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 并列两项任务](条文补录1101.lean#L338) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 8 条 · 同句分段核对权利与可选行为](条文补录14807.lean#L12) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L57) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L116) · [第 12 条 · 层级履行核对](条文补录4701.lean#L148) · [第 13 条 · 普遍义务](条文补录701.lean#L105) · [第 14 条 · 加强工作](条文补录1701.lean#L246) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 17 条 · 并列两项任务](条文补录1101.lean#L351) · [第 18 条 · 加强工作](条文补录1701.lean#L259) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 21 条 · 层级履行核对](条文补录4701.lean#L163) · [第 22 条 · 主体许可行为](条文补录901.lean#L142) · [第 23 条 · 并列四项任务](条文补录1101.lean#L364) · [24](安康市生态文明建设促进条例.lean#L11) · [第 25 条 · 并列四项任务](条文补录1101.lean#L377) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L311) · [第 27 条 · 推进职责核对](条文补录2801.lean#L156) · [第 28 条 · 并列两项任务](条文补录1101.lean#L390) · [第 29 条 · 加强工作](条文补录1701.lean#L272) · [第 30 条 · 并列四项任务](条文补录1101.lean#L403) · [第 31 条 · 办理程度核对](条文补录2501.lean#L104) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 33 条 · 并列四项任务](条文补录1101.lean#L416) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 36 条 · 层级履行核对](条文补录4701.lean#L178) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 38 条 · 办理程度核对](条文补录2501.lean#L117) · [第 39 条 · 并列五项任务](条文补录1101.lean#L429) · [第 40 条 · 并列四项任务](条文补录1101.lean#L442) · [第 41 条 · 层级履行核对](条文补录4701.lean#L193) · [第 42 条 · 并列两项任务](条文补录1101.lean#L455) · [第 43 条 · 并列三项任务](条文补录1101.lean#L468) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 45 条 · 并列三项任务](条文补录1101.lean#L481) · [第 46 条 · 推动职责核对](条文补录2801.lean#L169) · [第 47 条 · 义务](行为规范001.lean#L12) · [第 48 条 · 并列三项任务](条文补录1101.lean#L494) · [第 49 条 · 鼓励与支持事项](条文补录1501.lean#L292) · [第 50 条 · 并列两项任务](条文补录1101.lean#L507) · [第 51 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 52 条 · 义务](行为规范001.lean#L16) · [第 53 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 54 条 · 责任转致核对](条文补录3301.lean#L194) · [第 55 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 56 条 · 何时开始施行](条文补录14201.lean#L59) |
| [安康市生态旅游促进条例](原文/安康市生态旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348f4d2f75a8a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](安康市生态旅游促进条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 村居委员会职责](条文补录701.lean#L118) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 7 条 · 层级履行核对](条文补录4701.lean#L208) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L72) · [第 11 条 · 会同办理](条文补录1201.lean#L208) · [第 12 条 · 组织实施事项](条文补录1701.lean#L285) · [第 13 条 · 办理程度核对](条文补录2501.lean#L130) · [第 14 条 · 组织开展活动](条文补录1701.lean#L298) · [第 15 条 · 支持职责核对](条文补录2801.lean#L182) · [第 16 条 · 并列四项任务](条文补录1101.lean#L520) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L88) · [第 18 条 · 鼓励职责核对](条文补录2801.lean#L195) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L337) · [第 20 条 · 支持事项](条文补录1501.lean#L306) · [第 21 条 · 并列三项任务](条文补录1101.lean#L533) · [第 22 条 · 会同办理](条文补录1201.lean#L221) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 26 条 · 支持职责核对](条文补录2801.lean#L208) · [第 27 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 28 条 · 层级履行核对](条文补录4701.lean#L223) · [第 29 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 30 条 · 并列三项任务](条文补录1101.lean#L546) · [第 31 条 · 会同办理](条文补录1201.lean#L234) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 33 条 · 及时办理](条文补录1201.lean#L247) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 37 条 · 法律法规转致](条文补录1001.lean#L416) · [第 38 条 · 何时开始施行](条文补录001.lean#L1231) |
| [安康市红色文化遗存保护利用条例](原文/安康市红色文化遗存保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e09eea7e2d0c) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L363) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 直接负责事项](条文补录801.lean#L191) · [第 8 条 · 村居委员会职责](条文补录701.lean#L144) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L147) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L102) · [第 11 条 · 及时办理](条文补录1201.lean#L260) · [第 12 条 · 直接负责事项](条文补录801.lean#L206) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 14 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L304) · [第 16 条 · 会同职责核对](条文补录2801.lean#L234) · [第 17 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 办理程度核对](条文补录2501.lean#L143) · [第 19 条 · 标准规范核对](条文补录1401.lean#L195) · [20](安康市红色文化遗存保护利用条例.lean#L11) · [第 21 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 22 条 · 并列两项任务](条文补录1101.lean#L585) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 24 条 · 分项义务](条文补录301.lean#L613) · [第 25 条 · 义务](行为规范001.lean#L308) · [第 26 条 · 直接负责事项](条文补录801.lean#L221) · [第 27 条 · 加强工作](条文补录1701.lean#L324) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L320) · [第 29 条 · 加强工作](条文补录1701.lean#L337) · [第 30 条 · 办理程度核对](条文补录2501.lean#L156) · [第 31 条 · 推动职责核对](条文补录2801.lean#L247) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 33 条 · 同版引条前件](条文补录10201.lean#L12) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L222) · [第 37 条 · 何时开始施行](条文补录001.lean#L1260) |
| [安康市街道居民议事工作规定](原文/安康市街道居民议事工作规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L635) · [3](安康市街道居民议事工作规定.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 5 条 · 数量下限](条文补录101.lean#L178) · [第 6 条 · 义务](行为规范001.lean#L315) · [第 7 条 · 年满周岁](条文补录101.lean#L189) · [第 8 条 · 数量下限](条文补录101.lean#L206) · [第 9 条 · 任一情形](条文补录001.lean#L1273) · [第 10 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [11](安康市街道居民议事工作规定.lean#L26) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L138) · [13](安康市街道居民议事工作规定.lean#L41) · [第 14 条 · 并列行为核对](条文补录2301.lean#L110) · [第 15 条 · 比例下限](条文补录101.lean#L220) · [第 16 条 · 过半数](条文补录101.lean#L236) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 18 条 · 可选组织及规划](条文补录3101.lean#L166) · [第 19 条 · 数量上限](条文补录101.lean#L249) · [第 20 条 · 加强工作](条文补录1701.lean#L350) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L260) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 23 条 · 可选行为记录](条文补录9901.lean#L50) · [第 24 条 · 何时开始施行](条文补录001.lean#L1290) |
| [安康市陕南民歌保护传承发展条例](原文/安康市陕南民歌保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943ab983853b30) | 28 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L182) · [4](安康市陕南民歌保护传承发展条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L363) · [第 6 条 · 直接负责事项](条文补录801.lean#L236) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 9 条 · 义务](行为规范001.lean#L322) · [第 10 条 · 鼓励事项](条文补录1501.lean#L334) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 12 条 · 并列两项任务](条文补录1101.lean#L598) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L220) · [第 15 条 · 分项义务](条文补录301.lean#L651) · [第 16 条 · 加强工作](条文补录1701.lean#L376) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L273) · [18](安康市陕南民歌保护传承发展条例.lean#L26) · [第 19 条 · 组织活动](条文补录1701.lean#L389) · [第 20 条 · 层级履行核对](条文补录4701.lean#L238) · [第 21 条 · 层级履行核对](条文补录4701.lean#L253) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 26 条 · 责任转致核对](条文补录3301.lean#L236) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 28 条 · 何时开始施行](条文补录001.lean#L1303) |
| [安康市反餐饮浪费办法](原文/安康市反餐饮浪费办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914ef87b94278b) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列五项任务](条文补录1101.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L77) · [第 6 条 · 配合职责核对](条文补录2801.lean#L13) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 12 条 · 禁止行为](条文补录001.lean#L123) · [第 13 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L81) · [第 15 条 · 组织开展活动](条文补录1701.lean#L64) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 22 条 · 及时办理](条文补录1201.lean#L91) · [第 23 条 · 罚款区间](数值规则.lean#L37) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 法律法规转致](条文补录1001.lean#L130) · [第 26 条 · 何时开始施行](条文补录001.lean#L140) |
| [安康市城市排水与污水处理管理条例](原文/安康市城市排水与污水处理管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae649c51b06) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 义务](行为规范001.lean#L107) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L111) · [第 9 条 · 义务](行为规范001.lean#L115) · [第 10 条 · 层级履行核对](条文补录4701.lean#L88) · [第 11 条 · 分句条件义务](条文补录601.lean#L53) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 13 条 · 分句条件禁止](条文补录601.lean#L66) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 期限余量](数值规则.lean#L53) · [第 16 条 · 办理管理主体](条文补录2201.lean#L25) · [第 17 条 · 条件义务](条文补录401.lean#L93) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 日数余量](条文补录001.lean#L227) · [第 21 条 · 列举情形之一](条文补录301.lean#L62) · [第 22 条 · 义务](行为规范001.lean#L119) · [第 23 条 · 加强工作](条文补录1701.lean#L90) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 25 条 · 数量下限](条文补录101.lean#L102) · [第 26 条 · 提前量](条文补录101.lean#L114) · [第 27 条 · 义务](行为规范001.lean#L123) · [第 28 条 · 义务](行为规范001.lean#L127) · [第 29 条 · 普遍禁止](条文补录701.lean#L27) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 义务](行为规范001.lean#L131) · [第 32 条 · 两项禁止](条文补录601.lean#L79) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 34 条 · 办理管理主体](条文补录2201.lean#L38) · [第 35 条 · 清单义务适用](条文补录2001.lean#L41) · [第 36 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 37 条 · 义务](行为规范001.lean#L135) · [第 38 条 · 条件义务](条文补录401.lean#L106) · [第 39 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 40 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 41 条 · 罚款区间](条文补录001.lean#L242) · [第 42 条 · 罚款区间](条文补录001.lean#L255) · [第 43 条 · 罚款区间](条文补录001.lean#L271) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 45 条 · 责任转致核对](条文补录3301.lean#L68) · [第 46 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 47 条 · 何时开始施行](条文补录14201.lean#L31) |
| [安康市居家养老服务条例](原文/安康市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L149) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 义务](行为规范001.lean#L149) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L153) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 12 条 · 并列原则核对](条文补录1401.lean#L104) · [第 13 条 · 并列两项任务](条文补录1101.lean#L104) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 16 条 · 层级履行核对](条文补录4701.lean#L103) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 22 条 · 推进职责核对](条文补录2801.lean#L65) · [第 23 条 · 并列三项任务](条文补录1101.lean#L117) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 25 条 · 义务](行为规范001.lean#L157) · [第 26 条 · 支持事项](条文补录1501.lean#L96) · [第 27 条 · 并列两项任务](条文补录1101.lean#L130) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 30 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 31 条 · 条件许可行为](条文补录901.lean#L64) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 33 条 · 鼓励事项](条文补录1501.lean#L110) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 35 条 · 并列三项任务](条文补录1101.lean#L143) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 37 条 · 鼓励事项](条文补录1501.lean#L124) · [第 38 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 39 条 · 并列两项任务](条文补录1101.lean#L156) · [第 40 条 · 并列两项任务](条文补录1101.lean#L169) · [第 41 条 · 义务](行为规范001.lean#L161) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 44 条 · 罚款区间](数值规则.lean#L80) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 47 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 48 条 · 何时开始施行](条文补录001.lean#L456) |
| [安康市户外广告设施和牌匾标识管理条例](原文/安康市户外广告设施和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d01914efb115c715a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 阶段义务](条文补录501.lean#L93) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 7 条 · 规定要求核对](条文补录1401.lean#L130) · [第 8 条 · 日数余量](条文补录001.lean#L469) · [第 9 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 10 条 · 必经手续要求](条文补录3501.lean#L13) · [第 11 条 · 清单义务适用](条文补录2001.lean#L55) · [第 12 条 · 工作日数余量](条文补录001.lean#L488) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 日数余量](条文补录001.lean#L503) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 条件义务](条文补录401.lean#L145) · [第 17 条 · 并列公开核对](条文补录2301.lean#L26) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 20 条 · 期限余量](数值规则.lean#L102) · [第 21 条 · 数量下限](条文补录101.lean#L125) · [第 22 条 · 义务](行为规范001.lean#L168) · [第 23 条 · 日数余量](条文补录001.lean#L517) · [第 24 条 · 鼓励事项](条文补录1501.lean#L138) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 26 条 · 罚款区间](条文补录001.lean#L531) · [第 27 条 · 罚款区间](条文补录001.lean#L544) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 29 条 · 法律法规转致](条文补录1001.lean#L208) · [第 30 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 31 条 · 何时开始施行](条文补录001.lean#L557) |
| [安康市文明行为促进条例](原文/安康市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b4aa8d8129f) | 40 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L166) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 并列两项任务](条文补录1101.lean#L182) · [第 6 条 · 义务](行为规范001.lean#L175) · [第 7 条 · 义务](行为规范001.lean#L179) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 11 条 · 阶段义务](条文补录501.lean#L106) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 15 条 · 分项义务](条文补录301.lean#L183) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 17 条 · 层级履行核对](条文补录4701.lean#L118) · [第 18 条 · 并列五项任务](条文补录1101.lean#L195) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 22 条 · 义务](行为规范001.lean#L183) · [第 23 条 · 义务](行为规范001.lean#L187) · [第 24 条 · 义务](行为规范001.lean#L191) · [第 25 条 · 并列四项任务](条文补录1101.lean#L208) · [第 26 条 · 义务](行为规范001.lean#L195) · [第 27 条 · 义务](行为规范001.lean#L199) · [第 28 条 · 义务](行为规范001.lean#L203) · [第 29 条 · 义务](行为规范001.lean#L207) · [第 30 条 · 加强工作](条文补录1701.lean#L129) · [第 31 条 · 义务](行为规范001.lean#L211) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 34 条 · 鼓励事项](条文补录1501.lean#L152) · [第 35 条 · 并列两项任务](条文补录1101.lean#L221) · [第 36 条 · 社会公开](条文补录1201.lean#L117) · [第 37 条 · 法律法规转致](条文补录1001.lean#L221) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 40 条 · 何时开始施行](条文补录001.lean#L570) |
| [安康市机动车停车管理条例](原文/安康市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa) | 52 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 4 条 · 并列五项任务](条文补录1101.lean#L234) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L218) · [第 7 条 · 鼓励事项](条文补录1501.lean#L180) · [第 8 条 · 并列两项任务](条文补录1101.lean#L247) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L30) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 13 条 · 分项义务](条文补录301.lean#L218) · [第 14 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 15 条 · 阶段义务](条文补录501.lean#L132) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 并列行为核对](条文补录2301.lean#L54) · [第 18 条 · 条件许可行为](条文补录901.lean#L77) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 20 条 · 条件义务](条文补录401.lean#L158) · [第 21 条 · 日数余量](条文补录001.lean#L596) · [第 22 条 · 日数余量](条文补录001.lean#L616) · [第 23 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L60) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 25 条 · 并列原则核对](条文补录1401.lean#L143) · [第 26 条 · 可选行为记录](条文补录9901.lean#L31) · [第 27 条 · 政策表述与资格](条文补录1901.lean#L153) · [第 28 条 · 分项义务](条文补录301.lean#L242) · [第 29 条 · 义务](行为规范001.lean#L222) · [第 30 条 · 另有规定转致核对](条文补录3301.lean#L110) · [第 31 条 · 分项义务](条文补录301.lean#L264) · [第 32 条 · 义务](行为规范001.lean#L226) · [第 33 条 · 分项禁止](条文补录301.lean#L282) · [第 34 条 · 分项义务](条文补录301.lean#L302) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 36 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 37 条 · 办理场合下的禁令记录](条文补录14803.lean#L13) · [第 38 条 · 条件许可行为](条文补录901.lean#L90) · [第 39 条 · 禁止](行为规范001.lean#L230) · [第 40 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 41 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 42 条 · 罚款区间](条文补录001.lean#L629) · [第 43 条 · 罚款区间](条文补录001.lean#L643) · [第 44 条 · 罚款区间](条文补录001.lean#L656) · [第 45 条 · 罚款上限](条文补录101.lean#L141) · [第 46 条 · 罚款区间](条文补录001.lean#L669) · [第 47 条 · 罚款区间](条文补录001.lean#L686) · [第 48 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 51 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [52](施行日期.lean#L1) |
| [安康市汉调二黄艺术保护传承发展条例](原文/安康市汉调二黄艺术保护传承发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L327) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L80) · [第 4 条 · 加强工作](条文补录1701.lean#L181) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 7 条 · 机构身份与应办事项记录](条文补录14806.lean#L10) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L168) · [第 9 条 · 并列两项任务](条文补录1101.lean#L286) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 12 条 · 加强工作](条文补录1701.lean#L194) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 14 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L97) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 19 条 · 法律法规转致](条文补录1001.lean#L325) · [第 20 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 21 条 · 何时开始施行](条文补录001.lean#L840) |
| [安康市河道管理条例](原文/安康市河道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 办理管理主体](条文补录2201.lean#L51) · [第 4 条 · 加强工作](条文补录1701.lean#L233) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 并列三项任务](条文补录1101.lean#L299) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 表彰奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 鼓励事项](条文补录1501.lean#L250) · [第 10 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 11 条 · 分项义务](条文补录301.lean#L343) · [第 12 条 · 分项义务](条文补录301.lean#L364) · [第 13 条 · 分项义务](条文补录301.lean#L384) · [第 14 条 · 主体许可行为](条文补录901.lean#L116) · [第 15 条 · 并列两项任务](条文补录1101.lean#L312) · [第 16 条 · 制定编制主体](条文补录2201.lean#L64) · [第 17 条 · 阶段义务](条文补录501.lean#L145) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 数量下限](条文补录101.lean#L152) · [第 20 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 分句条件义务](条文补录601.lean#L144) · [第 22 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 普遍禁止](条文补录701.lean#L79) · [第 25 条 · 分项禁止](条文补录301.lean#L405) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 29 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 30 条 · 条件义务](条文补录401.lean#L236) · [第 31 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 33 条 · 编制文件](条文补录1601.lean#L272) · [第 34 条 · 组织职责核对](条文补录2801.lean#L117) · [第 35 条 · 义务](行为规范001.lean#L267) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 38 条 · 何时开始施行](条文补录001.lean#L893) |
| [安康市硒资源保护与利用条例](原文/安康市硒资源保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae5c7101af3) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L576) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 村居委员会职责](条文补录701.lean#L131) · [第 5 条 · 义务](行为规范001.lean#L293) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 并列两项任务](条文补录1101.lean#L559) · [第 8 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 10 条 · 组织活动](条文补录1701.lean#L311) · [第 11 条 · 主体许可行为](条文补录901.lean#L155) · [第 12 条 · 分项禁止](条文补录301.lean#L593) · [第 13 条 · 职责分工事项](条文补录801.lean#L176) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 16 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L297) · [第 20 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L572) · [第 22 条 · 主体许可行为](条文补录901.lean#L168) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 24 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 25 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 26 条 · 罚款区间](数值规则.lean#L168) · [第 27 条 · 任一情形](条文补录001.lean#L1244) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 29 条 · 处罚转致核对](条文补录3301.lean#L208) · [第 30 条 · 何时开始施行](条文补录14201.lean#L76) |

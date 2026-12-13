# 陇南市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 440 / 440 个可计条号，其中 430 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [陇南市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f)

按索引 2025-04-18 公布版本，2025-04-19 施行。

> 第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或者电子邮件等方式向常务委员会工作机构提出，由常务委员会法制工作机构负责收集、整理。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](陇南市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [陇南市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d)

索引公布日 2022-10-08，施行日 2023-01-01。

> 第十一条　农业农村部门负责犬只的免疫和检疫、疫病监测、电子标识植入、养殖和诊疗等工作；建立犬只免疫档案，核发犬只免疫证和动物检疫合格证；合理设置犬只免疫点，开展疫苗接种；对涉疫犬只进行无害化处理。

[第 11 条 · 发证机关 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发证机关。农业农村部门负责核发犬只免疫证和动物检疫合格证。 -/
def dogCertificateDuty (agricultureDepartment : Bool) (immunityCertificate : Bool) (quarantineCertificate : Bool) : Bool :=
  agricultureDepartment && (immunityCertificate || quarantineCertificate)

theorem dogCertificateDuty_conditions (agricultureDepartment : Bool) (immunityCertificate : Bool) (quarantineCertificate : Bool) :
    dogCertificateDuty agricultureDepartment immunityCertificate quarantineCertificate = true ↔ agricultureDepartment = true ∧ (immunityCertificate = true ∨ quarantineCertificate = true) := by
  simp [dogCertificateDuty]

example : dogCertificateDuty true false true = true := by decide

example : dogCertificateDuty false true true = false := by decide
```

</details>

> 第十三条　卫生健康部门负责狂犬病的健康宣传教育，预防人患狂犬病等疫病的监测，储备、调配狂犬病疫苗，科学设立犬伤门诊，监督及时诊治。

[第 13 条 · 职责分工 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责分工。狂犬病健康宣传教育由卫生健康部门负责。 -/
def rabiesEducationDuty (healthDepartment : Bool) (publicEducation : Bool) : Bool :=
  healthDepartment && publicEducation

theorem rabiesEducationDuty_conditions (healthDepartment : Bool) (publicEducation : Bool) :
    rabiesEducationDuty healthDepartment publicEducation = true ↔ healthDepartment = true ∧ publicEducation = true := by
  simp [rabiesEducationDuty]

example : rabiesEducationDuty true true = true := by decide

example : rabiesEducationDuty false true = false := by decide
```

</details>

> 第十五条　严格管理区实行犬只免疫、登记和年审制度，一般管理区实行免疫制度。

[第 15 条 · 登记和年审 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记和年审。严格管理区实行犬只登记和年审制度。 -/
def requiresRegistrationAndReview (strictArea : Bool) (registration : Bool) (annualReview : Bool) : Bool :=
  strictArea && (registration || annualReview)

theorem requiresRegistrationAndReview_conditions (strictArea : Bool) (registration : Bool) (annualReview : Bool) :
    requiresRegistrationAndReview strictArea registration annualReview = true ↔ strictArea = true ∧ (registration = true ∨ annualReview = true) := by
  simp [requiresRegistrationAndReview]

example : requiresRegistrationAndReview true false true = true := by decide

example : requiresRegistrationAndReview false true true = false := by decide
```

</details>

> 第十七条　养犬人应当在犬只出生满三个月后十五日内或者免疫间隔期满前十五日内，携带犬只到农业农村部门指定地点接受狂犬病等免疫接种，取得犬只免疫证，植入电子标识。

[第 17 条 · 行政凭证 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政凭证。按条文办理指定地点免疫后，养犬人应取得犬只免疫证。 -/
def mustObtainDogCertificate (keeper : Bool) (designatedProcedure : Bool) : Bool :=
  keeper && designatedProcedure

theorem mustObtainDogCertificate_conditions (keeper : Bool) (designatedProcedure : Bool) :
    mustObtainDogCertificate keeper designatedProcedure = true ↔ keeper = true ∧ designatedProcedure = true := by
  simp [mustObtainDogCertificate]

example : mustObtainDogCertificate true true = true := by decide

example : mustObtainDogCertificate true false = false := by decide
```

</details>

> 第二十四条　一个年审期内，养犬人受到三次以上行政处罚或者犬只出现两次以上伤人事件的，注销养犬登记证，自注销之日起三年内不予办理养犬登记。

[第 24 条 · 注销阈值 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 注销阈值。一个年审期内处罚至少三次或伤人事件至少两次，注销登记证。 -/
def cancelsDogRegistration (penalties : Nat) (injuries : Nat) : Bool :=
  decide (3 ≤ penalties) || decide (2 ≤ injuries)

theorem cancelsDogRegistration_conditions (penalties : Nat) (injuries : Nat) :
    cancelsDogRegistration penalties injuries = true ↔ 3 ≤ penalties ∨ 2 ≤ injuries := by
  simp [cancelsDogRegistration]

example : cancelsDogRegistration 3 0 = true := by decide

example : cancelsDogRegistration 0 2 = true := by decide

example : cancelsDogRegistration 2 1 = false := by decide
```

</details>

> 第二十五条　有下列情形的，养犬人应当在十五日内到原犬只登记部门办理变更或者注销登记：
> （一）养犬人、养犬地变更的；
> （二）犬只死亡、失踪的；
> （三）放弃饲养并将犬只送至犬只收容留检场所的；
> （四）其他相关信息发生变更的。
> 4.  养犬行为规范

[第 25 条 · 变更及注销办理期限 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 变更及注销办理期限。发生条文所列事由时，十五日内向原犬只登记部门办理。 -/
def timelyDogRegistrationUpdate (trigger : Bool) (originalOffice : Bool) (elapsedDays : Nat) : Bool :=
  trigger && (originalOffice && decide (elapsedDays ≤ 15))

theorem timelyDogRegistrationUpdate_conditions (trigger : Bool) (originalOffice : Bool) (elapsedDays : Nat) :
    timelyDogRegistrationUpdate trigger originalOffice elapsedDays = true ↔ trigger = true ∧ originalOffice = true ∧ elapsedDays ≤ 15 := by
  simp [timelyDogRegistrationUpdate]

example : timelyDogRegistrationUpdate true true 15 = true := by decide

example : timelyDogRegistrationUpdate true true 16 = false := by decide

example : timelyDogRegistrationUpdate true false 15 = false := by decide
```

</details>

> 第二十九条　禁止携带犬只进入下列区域:
> （一）机关、团体、企事业单位办公区;
> （二）学校、幼儿园及其他青少年儿童活动场所;
> （三）博物馆、图书馆、美术馆、文化馆、档案馆、影剧院、体育场馆、会展中心等公共文化娱乐场所;
> （四）医院、商场、候车（机）厅、餐厅等人员密集场所；
> （五）文物保护单位；
> （六）其他设有禁止携带犬只进入标志的区域。
> 盲人携带导盲犬或者重度肢体残疾人携带扶助犬的，不适用前款规定。

[第 29 条 · 入内禁令及例外 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 入内禁令及例外。犬只禁止进入所列区域，适用导盲犬或扶助犬例外的除外。 -/
def dogEntryProhibited (listedArea : Bool) (assistanceException : Bool) : Bool :=
  listedArea && !assistanceException

theorem dogEntryProhibited_conditions (listedArea : Bool) (assistanceException : Bool) :
    dogEntryProhibited listedArea assistanceException = true ↔ listedArea = true ∧ assistanceException = false := by
  simp [dogEntryProhibited]

example : dogEntryProhibited true false = true := by decide

example : dogEntryProhibited true true = false := by decide
```

</details>

> 第三十条　一般管理区内饲养犬只应当拴养、圈养，禁养犬只等因免疫、诊疗等原因需要进入严格管理区的，应当将其装入犬袋、犬笼。

[第 30 条 · 一般管理区饲养方式 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区饲养方式。一般管理区饲养犬只应拴养或圈养。 -/
def ordinaryAreaKeepingMethod (ordinaryArea : Bool) (tethered : Bool) (enclosed : Bool) : Bool :=
  ordinaryArea && (tethered || enclosed)

theorem ordinaryAreaKeepingMethod_conditions (ordinaryArea : Bool) (tethered : Bool) (enclosed : Bool) :
    ordinaryAreaKeepingMethod ordinaryArea tethered enclosed = true ↔ ordinaryArea = true ∧ (tethered = true ∨ enclosed = true) := by
  simp [ordinaryAreaKeepingMethod]

example : ordinaryAreaKeepingMethod true false true = true := by decide

example : ordinaryAreaKeepingMethod true false false = false := by decide
```

</details>

> 第三十九条　从事犬只养殖、销售、诊疗、培训、展览、表演等经营活动的，应当符合国家规定的经营和防疫条件，依法办理相关的许可、登记、证明。
> 从事犬只诊疗活动的，还应当依法取得农业农村部门发放的动物诊疗许可证，诊疗人员应当具有相应的执业资格。

[第 39 条 · 经营手续 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营手续。从事犬只经营活动应依法办理适用的许可、登记、证明。 -/
def dogBusinessFilingDuty (runsDogBusiness : Bool) (applicableFiling : Bool) : Bool :=
  runsDogBusiness && applicableFiling

theorem dogBusinessFilingDuty_conditions (runsDogBusiness : Bool) (applicableFiling : Bool) :
    dogBusinessFilingDuty runsDogBusiness applicableFiling = true ↔ runsDogBusiness = true ∧ applicableFiling = true := by
  simp [dogBusinessFilingDuty]

example : dogBusinessFilingDuty true true = true := by decide

example : dogBusinessFilingDuty true false = false := by decide
```

</details>

> 第四十一条　从事犬只经营活动的单位和个人应当遵守养犬行为规范，同时遵守下列规定：
> （一）及时开展犬只经营场所防疫和环境卫生清洁；
> （二）销售的犬只应当具有动物检疫合格证明；
> （三）健全完善犬只经营台账；
> （四）除免疫、诊疗、训练、配种和销售外，不得将所养犬只带出饲养场所。

[第 41 条 · 经营台账和销售证明 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营台账和销售证明。犬只经营者应健全经营台账，销售犬只应具有动物检疫合格证明。 -/
def dogBusinessRecordsDuty (operator : Bool) (ledgerMatter : Bool) (saleCertificateMatter : Bool) (sellsDogs : Bool) : Bool :=
  operator && (ledgerMatter || (saleCertificateMatter && sellsDogs))

theorem dogBusinessRecordsDuty_conditions (operator : Bool) (ledgerMatter : Bool) (saleCertificateMatter : Bool) (sellsDogs : Bool) :
    dogBusinessRecordsDuty operator ledgerMatter saleCertificateMatter sellsDogs = true ↔ operator = true ∧ (ledgerMatter = true ∨ (saleCertificateMatter = true ∧ sellsDogs = true)) := by
  simp [dogBusinessRecordsDuty]

example : dogBusinessRecordsDuty true true false false = true := by decide

example : dogBusinessRecordsDuty true false true false = false := by decide
```

</details>

> 第四十二条　禁止在居民小区、商住楼内从事犬只诊疗、繁殖、销售、培训、展览、表演等活动。
> 7.  法律责任

[第 42 条 · 禁止经营地点 · 查看 Lean 形式化](陇南市养犬管理条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止经营地点。居民小区及商住楼内禁止开展所列犬只活动。 -/
def dogBusinessLocationProhibited (residentialCompound : Bool) (mixedUseBuilding : Bool) (listedActivity : Bool) : Bool :=
  (residentialCompound || mixedUseBuilding) && listedActivity

theorem dogBusinessLocationProhibited_conditions (residentialCompound : Bool) (mixedUseBuilding : Bool) (listedActivity : Bool) :
    dogBusinessLocationProhibited residentialCompound mixedUseBuilding listedActivity = true ↔ (residentialCompound = true ∨ mixedUseBuilding = true) ∧ listedActivity = true := by
  simp [dogBusinessLocationProhibited]

example : dogBusinessLocationProhibited false true true = true := by decide

example : dogBusinessLocationProhibited true false false = false := by decide
```

</details>

### [陇南市农村留守儿童关爱保护条例](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663)

索引公布日 2021-05-31，施行日 2021-06-01。

> 第十条　留守儿童的父母或者其他监护人依法履行监护职责，对留守儿童负有抚养、教育和保护的义务。

[第 10 条 · 监护义务 · 查看 Lean 形式化](陇南市农村留守儿童关爱保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监护义务。父母或其他监护人对留守儿童负有法定监护义务。 -/
def owesGuardianship (leftBehind : Bool) (parent : Bool) (otherGuardian : Bool) : Bool :=
  leftBehind && (parent || otherGuardian)

theorem owesGuardianship_conditions (leftBehind : Bool) (parent : Bool) (otherGuardian : Bool) :
    owesGuardianship leftBehind parent otherGuardian = true ↔ leftBehind = true ∧ (parent = true ∨ otherGuardian = true) := by
  simp [owesGuardianship]

example : owesGuardianship true false true = true := by decide

example : owesGuardianship true false false = false := by decide
```

</details>

> 第二十条　市、县（区）人民政府卫生健康部门应当做好留守儿童医疗救治和卫生防疫工作，落实儿童发展规划；指导医疗机构对患病、遭受侵害或者意外伤害的留守儿童及时救治，做好身心健康状况评估等工作；指导和监督相关教育机构、照护服务机构开展卫生保健工作。

[第 20 条 · 发展规划 · 查看 Lean 形式化](陇南市农村留守儿童关爱保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发展规划。市、县（区）人民政府卫生健康部门负责落实儿童发展规划。 -/
def implementsChildPlan (city : Bool) (countyOrDistrict : Bool) (healthDepartment : Bool) : Bool :=
  (city || countyOrDistrict) && healthDepartment

theorem implementsChildPlan_conditions (city : Bool) (countyOrDistrict : Bool) (healthDepartment : Bool) :
    implementsChildPlan city countyOrDistrict healthDepartment = true ↔ (city = true ∨ countyOrDistrict = true) ∧ healthDepartment = true := by
  simp [implementsChildPlan]

example : implementsChildPlan false true true = true := by decide

example : implementsChildPlan true false false = false := by decide
```

</details>

> 第三十条　留守儿童患有心脏病、哮喘、癫痫等特定疾病或者具有过敏等特异体质的，学校应当予以登记，在开展体育锻炼和户外活动时，给予相应照护。

[第 30 条 · 学校登记 · 查看 Lean 形式化](陇南市农村留守儿童关爱保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校登记。学校对患条文所指特定疾病或具有特异体质的留守儿童予以登记。 -/
def schoolRecordsCondition (leftBehind : Bool) (specifiedCondition : Bool) (specialConstitution : Bool) : Bool :=
  leftBehind && (specifiedCondition || specialConstitution)

theorem schoolRecordsCondition_conditions (leftBehind : Bool) (specifiedCondition : Bool) (specialConstitution : Bool) :
    schoolRecordsCondition leftBehind specifiedCondition specialConstitution = true ↔ leftBehind = true ∧ (specifiedCondition = true ∨ specialConstitution = true) := by
  simp [schoolRecordsCondition]

example : schoolRecordsCondition true false true = true := by decide

example : schoolRecordsCondition true false false = false := by decide
```

</details>

> 第三十四条　留守儿童遭受家庭暴力或者面临家庭暴力现实危险的，留守儿童及其近亲属、公安机关等有权申请人身安全保护令的个人和组织，可以依据《中华人民共和国反家庭暴力法》向人民法院申请。

[第 34 条 · 保护令申请资格 · 查看 Lean 形式化](陇南市农村留守儿童关爱保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护令申请资格。符合主体资格，且留守儿童遭受家庭暴力或面临其现实危险的，可向人民法院申请。 -/
def mayApplyForProtection (eligibleApplicant : Bool) (violenceOccurred : Bool) (immediateRisk : Bool) : Bool :=
  eligibleApplicant && (violenceOccurred || immediateRisk)

theorem mayApplyForProtection_conditions (eligibleApplicant : Bool) (violenceOccurred : Bool) (immediateRisk : Bool) :
    mayApplyForProtection eligibleApplicant violenceOccurred immediateRisk = true ↔ eligibleApplicant = true ∧ (violenceOccurred = true ∨ immediateRisk = true) := by
  simp [mayApplyForProtection]

example : mayApplyForProtection true false true = true := by decide

example : mayApplyForProtection false true true = false := by decide
```

</details>

### [陇南市哈达铺红军长征旧址保护条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a)

索引公布日 2023-04-07，施行日 2023-07-01。

> 第三条　哈达铺红军长征旧址保护的对象：
> （一）哈达铺会议旧址毛泽东住室（义和昌药铺）、邮政代办所、红军干部会议旧址（关帝庙）、红二方面军总指挥部、红一方面军司令部等全国重点文物保护单位；
> （二）红四方面军三十军军部旧址、哈达铺游击队司令部旧址、哈达铺苏维埃政府旧址等县级文物保护单位；
> （三）哈达铺红军长征旧址所在的红军街；
> （四）哈达铺红军长征纪念场馆及其藏品等；
> （五）其他依法应当保护的对象。

[第 3 条 · 适用的保护对象 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用的保护对象。纪念场馆及其藏品均是明列的保护对象。 -/
def isMemorialProtected (memorialVenue memorialCollection : Bool) : Bool :=
  memorialVenue || memorialCollection

theorem isMemorialProtectedRule (memorialVenue memorialCollection : Bool) :
    isMemorialProtected memorialVenue memorialCollection = (memorialVenue || memorialCollection) := by
  rfl

example : isMemorialProtected false true = true := by decide
example : isMemorialProtected false false = false := by decide
```

</details>

> 第五条　建立党委领导下的陇南市和宕昌县两级组织、宣传、党史研究、档案、发改、教育、公安、民政、财政、自然资源、住建、交通、退役军人事务管理、应急救援、市场监管等部门和机构为主要成员单位的联席会议机制，由联席会议负责统筹、协调和推动哈达铺红军长征旧址保护、传承利用工作，研究决定哈达铺红军长征旧址保护、传承利用的重大事项。
> 联席会议办事机构设在同级文物主管部门，具体负责联席会议的组织工作，推进落实哈达铺红军长征旧址保护、传承利用相关工作的综合协调、督促检查。

[第 5 条 · 联席会议办事机构 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议办事机构。联席会议办事机构设在同级文物主管部门。 -/
def isJointMeetingOfficeHost (heritageDepartment sameLevel : Bool) : Bool :=
  heritageDepartment && sameLevel

theorem isJointMeetingOfficeHostRule (heritageDepartment sameLevel : Bool) :
    isJointMeetingOfficeHost heritageDepartment sameLevel = (heritageDepartment && sameLevel) := by
  rfl

example : isJointMeetingOfficeHost true true = true := by decide
example : isJointMeetingOfficeHost false false = false := by decide
```

</details>

> 第九条　哈达铺红军长征纪念馆为哈达铺红军长征旧址保护管理机构，其主要职责是：
> （一）建立健全管理制度，开展日常巡查排查，配合文物主管部门进行检查，及时发现和上报安防、消防隐患险情；
> （二）制定地震、暴雨、山洪、泥石流等自然灾害的应急预案并组织演练，落实防火、防盗、防灾等安全措施；
> （三）及时开展修缮、环境整治、卫生防疫、物品陈列展示工作，做好相关设施和物件的日常保养、维护等；
> （四）开展有关的知识产权保护和传承利用工作；
> （五）法律、法规规定的其他职责。

[第 9 条 · 纪念馆职责 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纪念馆职责。保护管理机构负责知识产权保护和传承利用工作。 -/
def hasMemorialDuty (isMemorialMuseum intellectualProperty heritageUse : Bool) : Bool :=
  isMemorialMuseum && (intellectualProperty || heritageUse)

theorem hasMemorialDutyRule (isMemorialMuseum intellectualProperty heritageUse : Bool) :
    hasMemorialDuty isMemorialMuseum intellectualProperty heritageUse = (isMemorialMuseum && (intellectualProperty || heritageUse)) := by
  rfl

example : hasMemorialDuty true false true = true := by decide
example : hasMemorialDuty false false false = false := by decide
```

</details>

> 第十六条　哈达铺红军长征旧址保护范围内不得进行与保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证文物保护单位本体安全，并按照相应审批权限和程序申报批准后实施。
> 在哈达铺红军长征旧址保护范围文物保护单位建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌；工程设计方案应当经相应的文物主管部门同意后申报城乡建设规划部门批准。

[第 16 条 · 建设控制地带设计方案审批 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带设计方案审批。在建设控制地带内，工程设计方案应先取得相应文物主管部门同意，再申报城乡建设规划部门批准，且工程不得破坏历史风貌。 -/
def meetsDesignApprovalRequirements (heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter : Bool) : Bool :=
  heritageConsentBeforeFiling && planningApproval && preservesHistoricalCharacter

theorem meetsDesignApprovalRequirementsRule (heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter : Bool) :
    meetsDesignApprovalRequirements heritageConsentBeforeFiling planningApproval preservesHistoricalCharacter = (heritageConsentBeforeFiling && planningApproval && preservesHistoricalCharacter) := by
  rfl

example : meetsDesignApprovalRequirements true true true = true := by decide
example : meetsDesignApprovalRequirements false false false = false := by decide
```

</details>

> 第三十二条　哈达铺红军长征旧址的传承利用应当防止过度商业化、娱乐化，禁止低俗化。

[第 32 条 · 传承利用的低俗化禁令 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传承利用的低俗化禁令。传承利用不得低俗化。 -/
def violatesVulgarizationBan (isHeritageUse isVulgarized : Bool) : Bool :=
  isHeritageUse && isVulgarized

theorem violatesVulgarizationBanRule (isHeritageUse isVulgarized : Bool) :
    violatesVulgarizationBan isHeritageUse isVulgarized = (isHeritageUse && isVulgarized) := by
  rfl

example : violatesVulgarizationBan true true = true := by decide
example : violatesVulgarizationBan false false = false := by decide
```

</details>

> 第三十三条　损毁、私自出售或者私自赠送、倒卖哈达铺红军长征旧址文物，抢夺、窃取哈达铺红军长征旧址国家所有的档案，构成犯罪的，依照法律规定追究刑事责任。

[第 33 条 · 刑事责任的程序触发 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 刑事责任的程序触发。对本条列举的行为，经判断构成犯罪的，依照法律追究刑事责任。 -/
def triggersCriminalLiability (listedConduct constitutesCrime : Bool) : Bool :=
  listedConduct && constitutesCrime

theorem triggersCriminalLiabilityRule (listedConduct constitutesCrime : Bool) :
    triggersCriminalLiability listedConduct constitutesCrime = (listedConduct && constitutesCrime) := by
  rfl

example : triggersCriminalLiability true true = true := by decide
example : triggersCriminalLiability false false = false := by decide
```

</details>

> 第三十六条　违反本条例第十六条、第二十三条规定，造成损失的，依法承担民事责任。

[第 36 条 · 民事责任 · 查看 Lean 形式化](陇南市哈达铺红军长征旧址保护条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事责任。违反第十六条或第二十三条且造成损失的，依法承担民事责任。 -/
def triggersCivilLiability (violatesArticle16 violatesArticle23 causedLoss : Bool) : Bool :=
  (violatesArticle16 || violatesArticle23) && causedLoss

theorem triggersCivilLiabilityRule (violatesArticle16 violatesArticle23 causedLoss : Bool) :
    triggersCivilLiability violatesArticle16 violatesArticle23 causedLoss = ((violatesArticle16 || violatesArticle23) && causedLoss) := by
  rfl

example : triggersCivilLiability false true true = true := by decide
example : triggersCivilLiability false false false = false := by decide
```

</details>

### [陇南市城乡环境卫生综合治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十六条　道路两侧以及公共场所设置的交通信号灯、交通标志、交通标线、监控设施、供电（通信）线杆、宣传栏、邮政箱（筒）、通讯箱、变压器（箱）、垃圾箱（台）、候车亭（牌）、交通站牌、路名牌、安全护栏和健身器械等设施应当设置规范，保持安全、整洁、完好，出现破损、缺失、污迹的，相关部门或者单位应当及时清洗、修复、更换。

[第 16 条 · 公共设施维护触发条件 · 查看 Lean 形式化](陇南市城乡环境卫生综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施维护触发条件。道路两侧和公共场所所列设施出现破损、缺失或污迹时，相关部门或单位应及时处理。 -/
def publicFacilityMaintenance (coveredFacility : Bool) (damaged : Bool) (missing : Bool) (dirty : Bool) : Bool :=
  coveredFacility && (damaged || (missing || dirty))

theorem publicFacilityMaintenance_conditions (coveredFacility : Bool) (damaged : Bool) (missing : Bool) (dirty : Bool) :
    publicFacilityMaintenance coveredFacility damaged missing dirty = true ↔ coveredFacility = true ∧ (damaged = true ∨ missing = true ∨ dirty = true) := by
  simp [publicFacilityMaintenance]

example : publicFacilityMaintenance true false true false = true := by decide

example : publicFacilityMaintenance true false false false = false := by decide
```

</details>

> 第三十九条　市、县（区）人民政府、城乡环境卫生综合治理主管部门或者其他负有城乡环境卫生综合治理职责的部门未依法履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分，构成犯罪的，依法追究刑事责任。

[第 39 条 · 失职处分条件 · 查看 Lean 形式化](陇南市城乡环境卫生综合治理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失职处分条件。负有职责的机关未依法履责时，对直接负责的主管人员或其他直接责任人员依法给予处分。 -/
def sanitationDiscipline (coveredAgency : Bool) (failedDuty : Bool) (directlyResponsible : Bool) : Bool :=
  coveredAgency && (failedDuty && directlyResponsible)

theorem sanitationDiscipline_conditions (coveredAgency : Bool) (failedDuty : Bool) (directlyResponsible : Bool) :
    sanitationDiscipline coveredAgency failedDuty directlyResponsible = true ↔ coveredAgency = true ∧ failedDuty = true ∧ directlyResponsible = true := by
  simp [sanitationDiscipline]

example : sanitationDiscipline true true true = true := by decide

example : sanitationDiscipline true true false = false := by decide
```

</details>

### [陇南市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698)

索引公布日 2023-10-31，施行日 2023-12-01。

> 第三条　本条例所称机动车停车场，是指供各种机动车停放的场所，包括公共停车场、专用停车场、临时停车场、道路临时停车泊位。
> 公共停车场，指在城市道路范围外为社会公众提供机动车停放服务的场所。
> 专用停车场，指在城市道路范围外供特定对象停放机动车以及危险化学品运输等特种车辆停放的场所。
> 临时停车场，指临时设置停放机动车的场所。
> 道路临时停车泊位，指在城市道路范围内依法施划的供机动车临时停放的场所。

[第 3 条 · 公共停车场分类 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场分类。城市道路范围外面向社会公众提供机动车停放服务的场所属于公共停车场。 -/
def isPublicParkingLot (outsideUrbanRoad openToPublic offersMotorVehicleParking : Bool) : Bool :=
  outsideUrbanRoad && openToPublic && offersMotorVehicleParking

theorem isPublicParkingLotRule (outsideUrbanRoad openToPublic offersMotorVehicleParking : Bool) :
    isPublicParkingLot outsideUrbanRoad openToPublic offersMotorVehicleParking = (outsideUrbanRoad && openToPublic && offersMotorVehicleParking) := by
  rfl

example : isPublicParkingLot true true true = true := by decide
example : isPublicParkingLot false false false = false := by decide
```

</details>

> 第六条　鼓励单位、个人利用地上地下空间建设停车场。
> 鼓励投资建设机械式立体停车库等集约化的停车设施。
> 鼓励专用停车场向社会开放，危险化学品专用停车场除外。
> 鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人开展维护停车秩序等志愿活动。
> 市、县（区）人民政府对企业事业单位、社会力量投资建设公共停车场按规定给予优惠，具体优惠政策依据有关规定实施。

[第 6 条 · 投资建设公共停车场优惠 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 投资建设公共停车场优惠。市、县（区）人民政府对企业事业单位、社会力量投资建设公共停车场按规定给予优惠。 -/
def qualifiesForParkingPreference (institutionalInvestor socialInvestor buildsPublicParking : Bool) : Bool :=
  (institutionalInvestor || socialInvestor) && buildsPublicParking

theorem qualifiesForParkingPreferenceRule (institutionalInvestor socialInvestor buildsPublicParking : Bool) :
    qualifiesForParkingPreference institutionalInvestor socialInvestor buildsPublicParking = ((institutionalInvestor || socialInvestor) && buildsPublicParking) := by
  rfl

example : qualifiesForParkingPreference false true true = true := by decide
example : qualifiesForParkingPreference false false false = false := by decide
```

</details>

> 第八条　任何单位或者个人有权对违反本条例的行为进行举报或者投诉，接到举报或者投诉的有关部门应当及时调查处理并反馈处理意见。

[第 8 条 · 受理举报投诉 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受理举报投诉。有关部门接到举报或者投诉应及时调查处理并反馈处理意见。 -/
def satisfiesComplaintProcedure (receivedReport receivedComplaint investigatedPromptly gaveFeedback : Bool) : Bool :=
  !(receivedReport || receivedComplaint) || (investigatedPromptly && gaveFeedback)

theorem satisfiesComplaintProcedureRule (receivedReport receivedComplaint investigatedPromptly gaveFeedback : Bool) :
    satisfiesComplaintProcedure receivedReport receivedComplaint investigatedPromptly gaveFeedback = (!(receivedReport || receivedComplaint) || (investigatedPromptly && gaveFeedback)) := by
  rfl

example : satisfiesComplaintProcedure false false false false = true := by decide
example : satisfiesComplaintProcedure false true false false = false := by decide
```

</details>

> 第十八条　公安交通管理部门根据道路交通状况和有关单位、市民的意见，在道路畅通的前提下，可以在非主要道路依法设置或者撤除道路临时停车泊位。

[第 18 条 · 道路泊位管理 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路泊位管理。公安交通管理部门须在道路畅通前提下，依据交通状况和意见在非主要道路依法设置或撤除临时泊位。 -/
def mayAdjustRoadParking (nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure : Bool) : Bool :=
  nonMajorRoad && trafficUnobstructed && consideredTrafficAndOpinions && lawfulProcedure

theorem mayAdjustRoadParkingRule (nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure : Bool) :
    mayAdjustRoadParking nonMajorRoad trafficUnobstructed consideredTrafficAndOpinions lawfulProcedure = (nonMajorRoad && trafficUnobstructed && consideredTrafficAndOpinions && lawfulProcedure) := by
  rfl

example : mayAdjustRoadParking true true true true = true := by decide
example : mayAdjustRoadParking false false false false = false := by decide
```

</details>

> 第二十七条　举办重大活动或者发生紧急情况，公共停车场不能满足停车需求的，公安交通管理部门应当制定机动车疏导方案，可以设置临时停车区域，也可以协调停车场经营者或者公共建筑场地的管理单位提供停车位。
> 举办重大活动时，承办者应当提前协调活动举办场所以及周边停车场经营者提供停车服务，并向公安交通管理部门备案。

[第 27 条 · 重大活动承办者义务 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大活动承办者义务。重大活动承办者须提前协调停车服务并向公安交通管理部门备案。 -/
def satisfiesEventParkingProcedure (majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority : Bool) : Bool :=
  !majorEvent || (coordinatedParkingInAdvance && filedWithTrafficAuthority)

theorem satisfiesEventParkingProcedureRule (majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority : Bool) :
    satisfiesEventParkingProcedure majorEvent coordinatedParkingInAdvance filedWithTrafficAuthority = (!majorEvent || (coordinatedParkingInAdvance && filedWithTrafficAuthority)) := by
  rfl

example : satisfiesEventParkingProcedure false false false = true := by decide
example : satisfiesEventParkingProcedure true false false = false := by decide
```

</details>

> 第三十二条　车辆停放人停放车辆应当遵守下列规定：
> （一）服从管理人员引导，按照相关规定依位置、次序、方向停放；
> （二）不得占用消防通道、盲道等设施；
> （三）不得损坏停车场设施、设备；
> （四）装载易燃易爆、有毒有害等危险化学品的车辆，应当停放在危化品专用停车场；
> （五）按照机动车停放服务收费的相关规定交纳停车费；
> （六）法律、法规规定的其他事项。

[第 32 条 · 车辆停放行为 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆停放行为。停车人须服从管理人员引导、按规定停放，并按收费规定交纳应付停车费。 -/
def compliesWithParkingConduct (followedDirections parkedAsPrescribed paidRequiredFee : Bool) : Bool :=
  followedDirections && parkedAsPrescribed && paidRequiredFee

theorem compliesWithParkingConductRule (followedDirections parkedAsPrescribed paidRequiredFee : Bool) :
    compliesWithParkingConduct followedDirections parkedAsPrescribed paidRequiredFee = (followedDirections && parkedAsPrescribed && paidRequiredFee) := by
  rfl

example : compliesWithParkingConduct true true true = true := by decide
example : compliesWithParkingConduct false false false = false := by decide
```

</details>

> 第四十一条　违反本条例第三十一条第一款、第三款规定，利用免费的道路临时停车泊位收取费用，设置、毁损、撤除道路临时停车泊位，将道路临时停车泊位据为己用，设置地桩、地锁或者其他障碍物，由县（区）公安交通管理部门责令限期改正；逾期未改正，违反治安管理处罚法的，由公安机关依法查处。

[第 41 条 · 道路临时泊位违法收费的改正 · 查看 Lean 形式化](陇南市机动车停车场管理条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时泊位违法收费的改正。利用免费的道路临时停车泊位收取费用的，由县（区）公安交通管理部门责令限期改正。 -/
def requiresParkingFeeCorrection (freeTemporaryRoadSpace collectedFee : Bool) : Bool :=
  freeTemporaryRoadSpace && collectedFee

theorem requiresParkingFeeCorrectionRule (freeTemporaryRoadSpace collectedFee : Bool) :
    requiresParkingFeeCorrection freeTemporaryRoadSpace collectedFee = (freeTemporaryRoadSpace && collectedFee) := by
  rfl

example : requiresParkingFeeCorrection true true = true := by decide
example : requiresParkingFeeCorrection false false = false := by decide
```

</details>

### [陇南市武都城区南北两山绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89)

索引公布日 2026-04-01，施行日 2026-05-01。

> 第四条　市、武都区人民政府应当加强对南北两山绿化工作的领导，将南北两山绿化作为生态文明建设的重要组成部分，纳入国民经济和社会发展规划，所需经费纳入本级财政预算。
> 市人民政府负责南北两山绿化的统筹协调、政策保障和监督管理等工作，研究解决绿化工作中的重大事项。
> 武都区人民政府是南北两山绿化工作的责任主体，负责南北两山绿化的规划、建设、保护、利用和管理工作。
> 相关乡（镇）人民政府、街道办事处组织实施南北两山范围内本辖区的植树造林、抚育管护、日常巡查、火情病虫害监测报告、绿化设施维护等工作，指导村（居）民委员会参与绿化工作。

[第 4 条 · 规划与经费 · 查看 Lean 形式化](陇南市武都城区南北两山绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划与经费。市、武都区人民政府应把两山绿化纳入国民经济和社会发展规划，经费纳入本级财政预算。 -/
def satisfiesPlanningAndBudget (includedInDevelopmentPlan fundedInOwnBudget : Bool) : Bool :=
  includedInDevelopmentPlan && fundedInOwnBudget

theorem satisfiesPlanningAndBudgetRule (includedInDevelopmentPlan fundedInOwnBudget : Bool) :
    satisfiesPlanningAndBudget includedInDevelopmentPlan fundedInOwnBudget = (includedInDevelopmentPlan && fundedInOwnBudget) := by
  rfl

example : satisfiesPlanningAndBudget true true = true := by decide
example : satisfiesPlanningAndBudget false false = false := by decide
```

</details>

> 第十条　南北两山裸坡裸坎裸岩裸沟应当纳入重点生态修复工程，编制专项治理规划，采取工程措施和生物措施相结合的方式综合治理，提升水土保持能力。
> （一）裸坡治理应当采取修筑集水小平台、改良栽植土壤、选用抗旱耐贫瘠的深根系乡土乔灌木本或者藤本植物进行生态修复；
> （二）裸坎治理应当优先采用藤本植物进行垂直绿化，可参照裸坡的土壤改良与植被恢复方法实施；
> （三）裸岩治理应当采用喷播，铺设蜂巢式纤维网种草及栽植藤本植物，或者浆砌片石骨架、水泥骨架、挡土墙、边坡等加固边坡后回填营养基质种草栽苗进行覆绿；
> （四）裸沟治理应当依据沟道形态与规模，采取打堰筑坎修筑水泥坝等方式稳固沟体、集水分流，选用乡土深根、速生、抗旱、耐阴湿树种栽植。

[第 10 条 · 重点生态修复工程范围 · 查看 Lean 形式化](陇南市武都城区南北两山绿化条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点生态修复工程范围。裸坡、裸坎、裸岩、裸沟应纳入重点生态修复工程并编制专项治理规划。 -/
def requiresRestorationPlanning (withinTwoHills bareSlope bareScarp bareRock bareGully : Bool) : Bool :=
  withinTwoHills && (bareSlope || bareScarp || bareRock || bareGully)

theorem requiresRestorationPlanningRule (withinTwoHills bareSlope bareScarp bareRock bareGully : Bool) :
    requiresRestorationPlanning withinTwoHills bareSlope bareScarp bareRock bareGully = (withinTwoHills && (bareSlope || bareScarp || bareRock || bareGully)) := by
  rfl

example : requiresRestorationPlanning true false false false true = true := by decide
example : requiresRestorationPlanning false false false false false = false := by decide
```

</details>

> 第十五条　南北两山绿化范围内应当建立林业有害生物常态化监测预警机制，加强检疫审查，防止外来有害生物入侵。推行联防联治，林地经营管护单位或者承包人应当根据预警信息和相关部门要求，采取有效措施对经营管护范围内的林地进行防治；跨区域、危害严重的林业有害生物，由市、武都区人民政府组织统一防治。

[第 15 条 · 市、区统一组织防治的条件 · 查看 Lean 形式化](陇南市武都城区南北两山绿化条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、区统一组织防治的条件。跨区域且危害严重的林业有害生物，由市、武都区人民政府组织统一防治。 -/
def requiresJointGovernmentResponse (forestryPest crossRegional severeHarm : Bool) : Bool :=
  forestryPest && crossRegional && severeHarm

theorem requiresJointGovernmentResponseRule (forestryPest crossRegional severeHarm : Bool) :
    requiresJointGovernmentResponse forestryPest crossRegional severeHarm = (forestryPest && crossRegional && severeHarm) := by
  rfl

example : requiresJointGovernmentResponse true true true = true := by decide
example : requiresJointGovernmentResponse false false false = false := by decide
```

</details>

### [陇南市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0)

索引公布日 2026-10-15，施行日 2026-12-01。

> 第一条　为了规范本市物业管理活动，维护业主、物业服务人等各方合法权益，保障物业的依法、规范、合理、安全使用，营造文明、和谐、舒适的居住和工作环境，根据《中华人民共和国民法典》、国务院《物业管理条例》等法律法规，结合实际制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](陇南市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以各方权益、物业使用和居住工作环境三方面标明立法目的。 -/
def listedPropertyPurpose (protectsRights properUse improvesEnvironment : Bool) : Bool :=
  protectsRights || properUse || improvesEnvironment

theorem listedPropertyPurposeRule (protectsRights properUse improvesEnvironment : Bool) :
    listedPropertyPurpose protectsRights properUse improvesEnvironment = (protectsRights || properUse || improvesEnvironment) := by
  rfl

example : listedPropertyPurpose false false true = true := by decide
example : listedPropertyPurpose false false false = false := by decide
```

</details>

> 第三条　本市物业管理纳入基层社会治理体系，坚持党建引领、政府指导、业主自治、多方参与、协商共建、数智支撑的工作格局。遵循公开公平、便民高效、诚实守信、权责对等、质价相符的原则。

[第 3 条 · 物业管理工作格局 · 查看 Lean 形式化](陇南市物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理工作格局。将物业管理纳入基层社会治理体系，以政府指导与业主自治为工作格局的两个组成部分。 -/
def hasGuidanceAndAutonomy (governmentGuidance ownerAutonomy : Bool) : Bool :=
  governmentGuidance && ownerAutonomy

theorem hasGuidanceAndAutonomyRule (governmentGuidance ownerAutonomy : Bool) :
    hasGuidanceAndAutonomy governmentGuidance ownerAutonomy = (governmentGuidance && ownerAutonomy) := by
  rfl

example : hasGuidanceAndAutonomy true true = true := by decide
example : hasGuidanceAndAutonomy false false = false := by decide
```

</details>

> 第二十五条　建设单位与物业服务人依法订立的前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。

[第 25 条 · 前期物业服务合同终止 · 查看 Lean 形式化](陇南市物业管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前期物业服务合同终止。在约定服务期限届满前，业委会或者业主与新物业服务人订立的合同已生效的，前期合同终止。 -/
def terminatesInterimContract (beforeExpiry committeeSigned ownersSigned newContractEffective : Bool) : Bool :=
  beforeExpiry && (committeeSigned || ownersSigned) && newContractEffective

theorem terminatesInterimContractRule (beforeExpiry committeeSigned ownersSigned newContractEffective : Bool) :
    terminatesInterimContract beforeExpiry committeeSigned ownersSigned newContractEffective = (beforeExpiry && (committeeSigned || ownersSigned) && newContractEffective) := by
  rfl

example : terminatesInterimContract true false true true = true := by decide
example : terminatesInterimContract false false false false = false := by decide
```

</details>

> 第四十二条　物业专有部分、共有部分进行维护、更新和改造时，相关业主负有协助的义务。

[第 42 条 · 相关业主协助 · 查看 Lean 形式化](陇南市物业管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关业主协助。对物业专有或共有部分实施维护、更新或改造时，相关业主负协助义务。 -/
def ownerMustAssist (affectedOwner maintenance renewal alteration : Bool) : Bool :=
  affectedOwner && (maintenance || renewal || alteration)

theorem ownerMustAssistRule (affectedOwner maintenance renewal alteration : Bool) :
    ownerMustAssist affectedOwner maintenance renewal alteration = (affectedOwner && (maintenance || renewal || alteration)) := by
  rfl

example : ownerMustAssist true false false true = true := by decide
example : ownerMustAssist false false false false = false := by decide
```

</details>

> 第五十一条　本条例自2026年12月1日起施行。

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [陇南市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十一条　集中式饮用水水源地是指进入输水管网送到用户，并且供水人口一般在一千人以上的在用、备用和规划饮用水水源地。

[第 11 条 · 集中式水源通常认定条件 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式水源通常认定条件。对在用、备用或规划水源，集中式通常要求通过输水管网服务用户且供水人口不少于一千。 -/
def typicalCentralWaterSource (listedStatus : Bool) (networkDelivery : Bool) (population : Nat) : Bool :=
  listedStatus && (networkDelivery && decide (1000 ≤ population))

theorem typicalCentralWaterSource_conditions (listedStatus : Bool) (networkDelivery : Bool) (population : Nat) :
    typicalCentralWaterSource listedStatus networkDelivery population = true ↔ listedStatus = true ∧ networkDelivery = true ∧ 1000 ≤ population := by
  simp [typicalCentralWaterSource]

example : typicalCentralWaterSource true true 1000 = true := by decide

example : typicalCentralWaterSource true true 999 = false := by decide
```

</details>

> 第十七条　在饮用水水源一级保护区、二级保护区以及准保护区内不得实施《中华人民共和国生态环境法典》等法律、法规规定的禁止性行为。

[第 17 条 · 保护区禁止规则适用 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区禁止规则适用。三个级别的保护区都适用法定禁止性行为规定。 -/
def waterProtectionBan (primary : Bool) (secondary : Bool) (quasi : Bool) (statutoryBan : Bool) : Bool :=
  (primary || (secondary || quasi)) && statutoryBan

theorem waterProtectionBan_conditions (primary : Bool) (secondary : Bool) (quasi : Bool) (statutoryBan : Bool) :
    waterProtectionBan primary secondary quasi statutoryBan = true ↔ (primary = true ∨ secondary = true ∨ quasi = true) ∧ statutoryBan = true := by
  simp [waterProtectionBan]

example : waterProtectionBan false false true true = true := by decide

example : waterProtectionBan false true false false = false := by decide
```

</details>

> 第二十条　分散式饮用水水源地是指供水人口一般在一千人以下的在用、备用和规划饮用水水源地。
> 分散式饮用水水源地包含地表水水源、地下水水源和其他等类型，地表水水源主要包括河流、湖库（坑、塘）、山涧水、集水池等类型，地下水水源主要包括井水、泉水等类型。

[第 20 条 · 分散式水源通常认定条件 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分散式水源通常认定条件。在用、备用和规划水源的供水人口通常在一千人以下。 -/
def typicalDispersedWaterSource (listedStatus : Bool) (population : Nat) : Bool :=
  listedStatus && decide (population ≤ 1000)

theorem typicalDispersedWaterSource_conditions (listedStatus : Bool) (population : Nat) :
    typicalDispersedWaterSource listedStatus population = true ↔ listedStatus = true ∧ population ≤ 1000 := by
  simp [typicalDispersedWaterSource]

example : typicalDispersedWaterSource true 1000 = true := by decide

example : typicalDispersedWaterSource true 1001 = false := by decide
```

</details>

> 第二十三条　分散式饮用水水源地按照水源类型划定保护范围。
> 河流型水源地取水口上游不小于一千米，下游不小于一百米，两岸纵深不小于五十米，但是不超过集雨范围。
> 湖库型水源地取水口半径二百米范围的区域，但是不超过集雨范围。
> 水窖水源保护集水场地区域。
> 井水、泉水等水源地取水口周边三十米至五十米范围。

[第 23 条 · 河流型保护范围划定 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河流型保护范围划定。河流型保护范围须达到三个距离下界且不得超过集雨范围。 -/
def riverProtectionExtent (upstream : Nat) (downstream : Nat) (bankDepth : Nat) (withinCatchment : Bool) : Bool :=
  decide (1000 ≤ upstream) && (decide (100 ≤ downstream) && (decide (50 ≤ bankDepth) && withinCatchment))

theorem riverProtectionExtent_conditions (upstream : Nat) (downstream : Nat) (bankDepth : Nat) (withinCatchment : Bool) :
    riverProtectionExtent upstream downstream bankDepth withinCatchment = true ↔ 1000 ≤ upstream ∧ 100 ≤ downstream ∧ 50 ≤ bankDepth ∧ withinCatchment = true := by
  simp [riverProtectionExtent]

example : riverProtectionExtent 1000 100 50 true = true := by decide

example : riverProtectionExtent 1000 100 50 false = false := by decide

example : riverProtectionExtent 1000 99 50 true = false := by decide
```

</details>

> 第二十五条　分散式饮用水水源地保护范围参照集中式饮用水水源保护区设立隔离设施、警示标志等。
> 河流取水口周围一百米及上游五百米处，湖库周围五百米处应当设立隔离防护设施或者标志。
> 联村、联片或者单村取水井水周围一百米处应当设立隔离防护设施或者标志；泉水周围一百米及上游五百米处应当修建栅栏等隔离防护设施，泉水旁设简易导流沟。

[第 25 条 · 设置隔离防护设施或标志 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置隔离防护设施或标志。对本条允许采用隔离防护设施或标志的指定地点，设置两者之一即可满足形式要求。 -/
def waterProtectionMarking (eligibleSite : Bool) (barrier : Bool) (sign : Bool) : Bool :=
  eligibleSite && (barrier || sign)

theorem waterProtectionMarking_conditions (eligibleSite : Bool) (barrier : Bool) (sign : Bool) :
    waterProtectionMarking eligibleSite barrier sign = true ↔ eligibleSite = true ∧ (barrier = true ∨ sign = true) := by
  simp [waterProtectionMarking]

example : waterProtectionMarking true false true = true := by decide

example : waterProtectionMarking true false false = false := by decide
```

</details>

> 第三十五条　对饮用水水源地内不能确定责任人的污染源，先由所在地县（区）人民政府组织有关部门和单位予以治理，由此产生的费用由确定后的污染责任人承担。

[第 35 条 · 污染源先行治理 · 查看 Lean 形式化](陇南市饮用水水源地保护条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染源先行治理。水源地内污染源的责任人不能确定时，由所在地县（区）人民政府组织治理。 -/
def countyOrganizesWaterCleanup (sourceInsideProtectedWaterSite : Bool) (responsiblePartyKnown : Bool) : Bool :=
  sourceInsideProtectedWaterSite && !responsiblePartyKnown

theorem countyOrganizesWaterCleanup_conditions (sourceInsideProtectedWaterSite : Bool) (responsiblePartyKnown : Bool) :
    countyOrganizesWaterCleanup sourceInsideProtectedWaterSite responsiblePartyKnown = true ↔ sourceInsideProtectedWaterSite = true ∧ responsiblePartyKnown = false := by
  simp [countyOrganizesWaterCleanup]

example : countyOrganizesWaterCleanup true false = true := by decide

example : countyOrganizesWaterCleanup true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [陇南市人民代表大会及其常务委员会立法程序规则](原文/陇南市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 义务](行为规范001.lean#L35) · [第 5 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 6 条 · 办理管理主体](条文补录2201.lean#L12) · [第 7 条 · 决定审批主体](条文补录2201.lean#L25) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 16 条 · 条件许可行为](条文补录901.lean#L12) · [第 17 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 27 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 28 条 · 条件许可行为](条文补录901.lean#L25) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 32 条 · 分句条件义务](条文补录601.lean#L14) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 34 条 · 派员职责核对](条文补录2801.lean#L13) · [第 35 条 · 条件义务](条文补录401.lean#L41) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [39](陇南市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 43 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 45 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 46 条 · 过半数](条文补录101.lean#L26) · [第 47 条 · 可选办理方式](条文补录3101.lean#L54) · [第 48 条 · 条件义务](条文补录401.lean#L54) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 51 条 · 决定审批主体](条文补录2201.lean#L38) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 53 条 · 过半数](条文补录101.lean#L39) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 57 条 · 条件许可行为](条文补录901.lean#L38) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 60 条 · 登记备案要求](条文补录2401.lean#L37) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 日数余量](条文补录001.lean#L14) · [第 63 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 64 条 · 条件许可行为](条文补录901.lean#L51) · [第 65 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 66 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 67 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 68 条 · 直接负责事项](条文补录801.lean#L11) · [第 69 条 · 条件义务](条文补录401.lean#L80) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [陇南市养犬管理条例](原文/陇南市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 8 条 · 并列主体的权利行使](条文补录14804.lean#L11) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [11](陇南市养犬管理条例.lean#L11) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [13](陇南市养犬管理条例.lean#L27) · [第 14 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [15](陇南市养犬管理条例.lean#L43) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L13) · [17](陇南市养犬管理条例.lean#L59) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 会同分工核对](条文补录4401.lean#L12) · [第 20 条 · 分项义务](条文补录301.lean#L36) · [第 21 条 · 分项义务](条文补录301.lean#L54) · [第 22 条 · 日数余量](条文补录001.lean#L27) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [24](陇南市养犬管理条例.lean#L75) · [25](陇南市养犬管理条例.lean#L93) · [第 26 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 27 条 · 分项义务](条文补录301.lean#L74) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [29](陇南市养犬管理条例.lean#L116) · [30](陇南市养犬管理条例.lean#L139) · [第 31 条 · 日数余量](条文补录001.lean#L41) · [第 32 条 · 并列义务](条文补录401.lean#L93) · [第 33 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 34 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 35 条 · 通知告知要求](条文补录2401.lean#L50) · [第 36 条 · 条件义务](条文补录401.lean#L106) · [第 37 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 38 条 · 义务](行为规范001.lean#L42) · [39](陇南市养犬管理条例.lean#L155) · [第 40 条 · 条件义务](条文补录401.lean#L119) · [41](陇南市养犬管理条例.lean#L172) · [42](陇南市养犬管理条例.lean#L192) · [第 43 条 · 罚款区间](条文补录001.lean#L54) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L74) · [第 46 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 47 条 · 会同分工核对](条文补录4401.lean#L28) · [第 48 条 · 何时开始施行](条文补录001.lean#L87) |
| [陇南市农村留守儿童关爱保护条例](原文/陇南市农村留守儿童关爱保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 未满周岁](条文补录101.lean#L53) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L12) · [10](陇南市农村留守儿童关爱保护条例.lean#L11) · [第 11 条 · 未满周岁](条文补录101.lean#L64) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 并列两项任务](条文补录1101.lean#L13) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 15 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 18 条 · 及时办理](条文补录1201.lean#L13) · [第 19 条 · 层级履行核对](条文补录4701.lean#L28) · [20](陇南市农村留守儿童关爱保护条例.lean#L27) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L16) · [第 24 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 禁止](行为规范001.lean#L20) · [第 27 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 义务](行为规范001.lean#L28) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L40) · [30](陇南市农村留守儿童关爱保护条例.lean#L43) · [第 31 条 · 分句条件义务](条文补录601.lean#L53) · [第 32 条 · 条件权利行使](条文补录901.lean#L64) · [第 33 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [34](陇南市农村留守儿童关爱保护条例.lean#L59) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 分句条件义务](条文补录601.lean#L66) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 38 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 39 条 · 何时开始施行](条文补录14201.lean#L31) |
| [陇南市哈达铺红军长征旧址保护条例](原文/陇南市哈达铺红军长征旧址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b140187ee96cb2f7a1a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [3](陇南市哈达铺红军长征旧址保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [5](陇南市哈达铺红军长征旧址保护条例.lean#L31) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L116) · [9](陇南市哈达铺红军长征旧址保护条例.lean#L47) · [第 10 条 · 鼓励事项](条文补录1501.lean#L26) · [第 11 条 · 并列三项任务](条文补录1101.lean#L91) · [第 12 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L120) · [第 14 条 · 义务](行为规范001.lean#L124) · [第 15 条 · 协调关系核对](条文补录2701.lean#L12) · [16](陇南市哈达铺红军长征旧址保护条例.lean#L67) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 义务](行为规范001.lean#L128) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 23 条 · 禁止行为](条文补录001.lean#L113) · [第 24 条 · 加强工作](条文补录1701.lean#L25) · [第 25 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 27 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 30 条 · 义务](行为规范001.lean#L132) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [32](陇南市哈达铺红军长征旧址保护条例.lean#L83) · [33](陇南市哈达铺红军长征旧址保护条例.lean#L98) · [第 34 条 · 罚款区间](数值规则.lean#L25) · [第 35 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [36](陇南市哈达铺红军长征旧址保护条例.lean#L113) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 38 条 · 何时开始施行](条文补录001.lean#L131) |
| [陇南市城乡环境卫生综合治理条例](原文/陇南市城乡环境卫生综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 加强工作](条文补录1701.lean#L51) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 层级权限核对](条文补录4701.lean#L58) · [第 9 条 · 义务](行为规范001.lean#L139) · [第 10 条 · 层级履行核对](条文补录4701.lean#L73) · [第 11 条 · 层级履行核对](条文补录4701.lean#L88) · [第 12 条 · 符合要求核对](条文补录3801.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [16](陇南市城乡环境卫生综合治理条例.lean#L11) · [第 17 条 · 及时办理](条文补录1201.lean#L65) · [第 18 条 · 规定要求核对](条文补录1401.lean#L26) · [第 19 条 · 分句条件义务](条文补录601.lean#L79) · [第 20 条 · 并列义务](条文补录401.lean#L145) · [第 21 条 · 禁止](行为规范001.lean#L143) · [第 22 条 · 标准规范核对](条文补录1401.lean#L39) · [第 23 条 · 禁止行为](条文补录001.lean#L144) · [第 24 条 · 条件禁止](条文补录401.lean#L158) · [第 25 条 · 分项义务](条文补录301.lean#L113) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 28 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 30 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 31 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 32 条 · 清单义务适用](条文补录2001.lean#L27) · [第 33 条 · 主体许可行为](条文补录901.lean#L90) · [第 34 条 · 明示途径核对](条文补录2701.lean#L25) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 37 条 · 罚款区间](条文补录001.lean#L160) · [第 38 条 · 罚款区间](数值规则.lean#L38) · [39](陇南市城乡环境卫生综合治理条例.lean#L27) · [第 40 条 · 何时开始施行](条文补录001.lean#L173) |
| [陇南市机动车停车场管理条例](原文/陇南市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd622d7971698) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [3](陇南市机动车停车场管理条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [6](陇南市机动车停车场管理条例.lean#L30) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [8](陇南市机动车停车场管理条例.lean#L49) · [第 9 条 · 义务](行为规范001.lean#L150) · [第 10 条 · 并列两项任务](条文补录1101.lean#L117) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 15 条 · 条件禁止](条文补录401.lean#L184) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 普遍禁止](条文补录701.lean#L66) · [18](陇南市机动车停车场管理条例.lean#L64) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 明示途径核对](条文补录2701.lean#L38) · [第 21 条 · 及时办理](条文补录1201.lean#L78) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 23 条 · 期限余量](数值规则.lean#L51) · [第 24 条 · 数量上限](条文补录101.lean#L76) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 26 条 · 条件禁止](条文补录401.lean#L197) · [27](陇南市机动车停车场管理条例.lean#L79) · [第 28 条 · 分项义务](条文补录301.lean#L134) · [第 29 条 · 提前量](条文补录101.lean#L88) · [第 30 条 · 提前量](条文补录101.lean#L99) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [32](陇南市机动车停车场管理条例.lean#L95) · [第 33 条 · 鼓励事项](条文补录1501.lean#L68) · [第 34 条 · 义务](行为规范001.lean#L154) · [第 35 条 · 责令事项核对](条文补录2601.lean#L12) · [第 36 条 · 责令事项核对](条文补录2601.lean#L26) · [第 37 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L186) · [第 39 条 · 罚款区间](条文补录001.lean#L199) · [第 40 条 · 罚款区间](条文补录001.lean#L212) · [41](陇南市机动车停车场管理条例.lean#L116) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 43 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 44 条 · 何时开始施行](条文补录001.lean#L225) |
| [陇南市武都城区南北两山绿化条例](原文/陇南市武都城区南北两山绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [4](陇南市武都城区南北两山绿化条例.lean#L11) · [第 5 条 · 分项义务](条文补录301.lean#L157) · [第 6 条 · 义务](行为规范001.lean#L161) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L25) · [10](陇南市武都城区南北两山绿化条例.lean#L29) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 组织实施主体](条文补录2201.lean#L51) · [第 13 条 · 鼓励事项](条文补录1501.lean#L82) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L116) · [15](陇南市武都城区南北两山绿化条例.lean#L48) · [第 16 条 · 义务](行为规范001.lean#L165) · [第 17 条 · 禁止行为](条文补录001.lean#L238) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 制定文件](条文补录1601.lean#L129) · [第 20 条 · 义务](行为规范001.lean#L169) · [第 21 条 · 报告报送要求](条文补录2401.lean#L63) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 24 条 · 何时开始施行](条文补录001.lean#L254) |
| [陇南市物业管理条例](原文/陇南市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0) | 51 | [1](陇南市物业管理条例.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [3](陇南市物业管理条例.lean#L26) · [第 4 条 · 层级履行核对](条文补录4701.lean#L103) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L176) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L180) · [第 9 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 10 条 · 并列义务](条文补录401.lean#L210) · [第 11 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 12 条 · 日数余量](条文补录001.lean#L267) · [第 13 条 · 日数余量](条文补录001.lean#L281) · [第 14 条 · 禁止行为](条文补录001.lean#L299) · [第 15 条 · 逐年办理](条文补录1201.lean#L91) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 17 条 · 任一情形](条文补录001.lean#L317) · [第 18 条 · 数量下限](条文补录101.lean#L111) · [第 19 条 · 数量上限](条文补录101.lean#L124) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 并列义务](条文补录401.lean#L223) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 分句条件义务](条文补录601.lean#L105) · [25](陇南市物业管理条例.lean#L41) · [第 26 条 · 分项义务](条文补录301.lean#L178) · [第 27 条 · 数量下限](条文补录101.lean#L138) · [第 28 条 · 分项禁止](条文补录301.lean#L204) · [第 29 条 · 条件义务](条文补录401.lean#L236) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 31 条 · 并列原则核对](条文补录1401.lean#L52) · [第 32 条 · 事前履责分支核对](条文补录3701.lean#L82) · [第 33 条 · 分句条件义务](条文补录601.lean#L118) · [第 34 条 · 数量上限](条文补录101.lean#L159) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 36 条 · 同句分段核对义务与禁止](条文补录14803.lean#L12) · [第 37 条 · 分项禁止](条文补录301.lean#L228) · [第 38 条 · 条件义务](条文补录401.lean#L249) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 40 条 · 办理管理主体](条文补录2201.lean#L64) · [第 41 条 · 业主参与及过半同意](条文补录201.lean#L13) · [42](陇南市物业管理条例.lean#L56) · [第 43 条 · 并列两项任务](条文补录1101.lean#L130) · [第 44 条 · 数量上限](条文补录101.lean#L172) · [第 45 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 罚款区间](条文补录001.lean#L336) · [第 48 条 · 罚款区间](条文补录001.lean#L353) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 50 条 · 制定编制主体](条文补录2201.lean#L77) · [51](施行日期.lean#L1) |
| [陇南市饮用水水源地保护条例](原文/陇南市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065a085216769) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L258) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 分项义务](条文补录301.lean#L274) · [第 6 条 · 职责分工事项](条文补录801.lean#L116) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 8 条 · 层级履行核对](条文补录4701.lean#L118) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [11](陇南市饮用水水源地保护条例.lean#L11) · [第 12 条 · 制定编制主体](条文补录2201.lean#L90) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 并列义务](条文补录401.lean#L262) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L131) · [17](陇南市饮用水水源地保护条例.lean#L27) · [第 18 条 · 并列义务](条文补录401.lean#L275) · [第 19 条 · 并列行为核对](条文补录2301.lean#L26) · [20](陇南市饮用水水源地保护条例.lean#L43) · [第 21 条 · 制定编制主体](条文补录2201.lean#L103) · [第 22 条 · 办理程度核对](条文补录2501.lean#L91) · [23](陇南市饮用水水源地保护条例.lean#L60) · [第 24 条 · 禁止行为](条文补录001.lean#L366) · [25](陇南市饮用水水源地保护条例.lean#L82) · [第 26 条 · 村居委员会职责](条文补录701.lean#L79) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 28 条 · 并列三项任务](条文补录1101.lean#L143) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 义务](行为规范001.lean#L187) · [第 31 条 · 义务](行为规范001.lean#L191) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 34 条 · 义务](行为规范001.lean#L195) · [35](陇南市饮用水水源地保护条例.lean#L100) · [第 36 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 39 条 · 何时开始施行](条文补录001.lean#L387) |
| [陇南市和美乡村建设条例](原文/陇南市和美乡村建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L49) · [第 7 条 · 并列两项任务](条文补录1101.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L53) · [第 9 条 · 义务](行为规范001.lean#L57) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 义务](行为规范001.lean#L65) · [第 12 条 · 阶段义务](条文补录501.lean#L41) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 并列原则核对](条文补录1401.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L69) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 及时办理](条文补录1201.lean#L26) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 21 条 · 义务](行为规范001.lean#L73) · [第 22 条 · 义务](行为规范001.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L81) · [第 24 条 · 义务](行为规范001.lean#L85) · [第 25 条 · 普遍义务](条文补录701.lean#L27) · [第 26 条 · 层级履行核对](条文补录4701.lean#L43) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L89) · [第 29 条 · 义务](行为规范001.lean#L93) · [第 30 条 · 义务](行为规范001.lean#L97) · [第 31 条 · 并列四项任务](条文补录1101.lean#L52) · [第 32 条 · 推进职责核对](条文补录2801.lean#L39) · [第 33 条 · 义务](行为规范001.lean#L101) · [第 34 条 · 并列六项任务](条文补录1101.lean#L65) · [第 35 条 · 主体许可行为](条文补录901.lean#L77) · [第 36 条 · 并列四项任务](条文补录1101.lean#L78) · [第 37 条 · 义务](行为规范001.lean#L105) · [第 38 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 39 条 · 支持事项](条文补录1501.lean#L12) · [第 40 条 · 义务](行为规范001.lean#L109) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 42 条 · 各级职责](条文补录701.lean#L40) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 44 条 · 办理要求中的列举方式核对](条文补录9001.lean#L11) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 46 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 47 条 · 何时开始施行](条文补录001.lean#L100) |

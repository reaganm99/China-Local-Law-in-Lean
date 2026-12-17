# 三明市地方性法规

[返回福建省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 455 / 455 个可计条号，其中 442 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [三明市万寿岩遗址保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263)

索引公布日 2017-09-29，施行日 2017-10-01。

> 第十条　在万寿岩遗址保护范围内，除符合万寿岩遗址保护规划并经依法批准外，不得进行工程建设或者爆破、钻探、挖掘等作业。
> 在遗址建设控制地带内进行工程建设，工程设计方案应当符合万寿岩遗址保护规划并经依法批准，建设工程的体量、风格、高度、色彩等应当与遗址景观相协调，不得破坏遗址历史风貌。

[第 10 条 · 第一款工程建设的规划和批准程序 · 查看 Lean 形式化](三明市万寿岩遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款工程建设的规划和批准程序。遗址保护范围内工程建设须符合保护规划并依法获批 -/
def constructionMeetsProcedure (planCompliant authorized : Bool) : Bool :=
  planCompliant && authorized

theorem constructionRequiresApproval (planCompliant : Bool) :
    constructionMeetsProcedure planCompliant false = false := by
  cases planCompliant <;> rfl

example : constructionMeetsProcedure true true = true := by decide
example : constructionMeetsProcedure false true = false := by decide
```

</details>

### [三明市三元区环城山体保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十五条　在重点保护区内，经依法批准，可以进行交通、供水、排水、水利、电力、通信、气象、地震监测等公共基础设施以及国防、军事等特殊用途设施建设；可以根据山体保护规划依山就势、因地制宜进行山体公园、体育运动等市政、景观游赏配套设施建设，发挥山体生态、旅游、休闲功能。

[第 15 条 · 重点保护区民用公共基础设施建设的批准条件 · 查看 Lean 形式化](三明市三元区环城山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点保护区民用公共基础设施建设的批准条件。重点保护区内进行条文所列民用公共基础设施建设须依法获批 -/
def publicInfrastructurePermission (listedCivilProject legallyApproved : Bool) : Bool :=
  listedCivilProject && legallyApproved

theorem publicInfrastructureRequiresApproval (listedCivilProject : Bool) :
    publicInfrastructurePermission listedCivilProject false = false := by
  cases listedCivilProject <;> rfl

example : publicInfrastructurePermission true true = true := by decide
example : publicInfrastructurePermission true false = false := by decide
```

</details>

> 第三十三条　本条例自2022年7月1日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](三明市三元区环城山体保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以有效公历日期的年月日数字编码核对原文施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def reachesCommencement (encodedCalendarDate : Nat) : Bool :=
  decide (20220701 ≤ encodedCalendarDate)

theorem commencementBoundary :
    reachesCommencement 20220701 = true ∧ reachesCommencement 20220630 = false := by decide

example : reachesCommencement 20220701 = true := by decide
example : reachesCommencement 20220630 = false := by decide
```

</details>

### [三明市东牙溪和薯沙溪水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第五条　水库水源保护工作实行政府主导、分级负责、属地管理、权责统一的管理体制。

[第 5 条 · 水库水源保护工作的管理体制 · 查看 Lean 形式化](三明市东牙溪和薯沙溪水库饮用水水源保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库水源保护工作的管理体制。管理体制须同时体现政府主导、分级负责、属地管理、权责统一。 -/
def protectionManagement (governmentLeads tieredResponsibility territorialManagement unifiedAuthorityResponsibility : Bool) : Bool :=
  governmentLeads && tieredResponsibility && territorialManagement && unifiedAuthorityResponsibility

theorem managementRequiresGovernmentLeadership (g t m u : Bool)
    (h : protectionManagement g t m u = true) : g = true := by
  cases g <;> simp_all [protectionManagement]

example : protectionManagement true true true true = true := by decide
example : protectionManagement true true false true = false := by decide
```

</details>

> 第十一条　建立水库水源保护区制度。
> 水库水源保护区域包括保护区和准保护区。保护区包括经省人民政府批准的东牙溪水库水源一级保护区、二级保护区和薯沙溪水库水源一级保护区、二级保护区，准保护区指经省人民政府批准的薯沙溪水库水源准保护区。具体范围按照省人民政府批准划定，并向社会公布。

[第 11 条 · 第十一条第二款保护区域分类 · 查看 Lean 形式化](三明市东牙溪和薯沙溪水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条第二款保护区域分类。一级和二级保护区可设于东牙溪或薯沙溪水库，准保护区仅指经省政府批准的薯沙溪水库水源准保护区 -/
inductive Reservoir where
  | dongyaxi | shushaxi
  deriving DecidableEq

inductive WaterZone where
  | primary | secondary | quasi

def isSourceProtectionArea (reservoir : Reservoir) (zone : WaterZone)
    (approvedByProvince : Bool) : Bool :=
  approvedByProvince && (match zone with
    | .primary | .secondary => true
    | .quasi => decide (reservoir = .shushaxi))

theorem quasiZoneOnlyAtShushaxi (reservoir : Reservoir) (approvedByProvince : Bool)
    (h : isSourceProtectionArea reservoir .quasi approvedByProvince = true) :
    reservoir = .shushaxi ∧ approvedByProvince = true := by
  cases reservoir <;> cases approvedByProvince <;> simp_all [isSourceProtectionArea]

example : isSourceProtectionArea .dongyaxi .secondary true = true := by decide
example : isSourceProtectionArea .shushaxi .quasi true = true := by decide
example : isSourceProtectionArea .dongyaxi .quasi true = false := by decide
example : isSourceProtectionArea .shushaxi .quasi false = false := by decide
```

</details>

### [三明市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd)

按索引 2024-10-02 公布版本，2024-10-02 施行。

> 第七条　常务委员会通过编制立法规划、年度立法计划等形式，对立法工作进行统筹安排。

[第 7 条 · 市人大常委会统筹立法工作的明列形式 · 查看 Lean 形式化](三明市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会统筹立法工作的明列形式。编制立法规划或年度立法计划均属于条文列举的统筹形式，其他形式由输入另行标明。 -/
def legislativeCoordinationForm (legislativeProgram annualPlan otherCoordinationForm : Bool) : Bool :=
  legislativeProgram || annualPlan || otherCoordinationForm

theorem annualPlanIsCoordinationForm (program other : Bool) :
    legislativeCoordinationForm program true other = true := by
  cases program <;> rfl

example : legislativeCoordinationForm true false false = true := by decide
example : legislativeCoordinationForm false false false = false := by decide
```

</details>

> 第三十一条　交付市人民代表大会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程，并提请市人民代表大会审议决定。

[第 31 条 · 市人民代表大会全体会议表决未获通过的法规案 · 查看 Lean 形式化](三明市人民代表大会及其常务委员会立法条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会全体会议表决未获通过的法规案。未获通过且提案人认为必须制定时，可依本条例程序向市人大重提；主席团决定是否列入议程，列入后提请市人大审议决定。 -/
def mayResubmitDraft (failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsResubmissionProcedure

def submitDraftForAssemblyReview (failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure
    presidiumIncludesOnAgenda : Bool) : Bool :=
  mayResubmitDraft failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure &&
    presidiumIncludesOnAgenda

theorem noReviewWithoutPresidiumAgendaDecision (failed necessary procedure : Bool) :
    submitDraftForAssemblyReview failed necessary procedure false = false := by
  simp [submitDraftForAssemblyReview]

example : submitDraftForAssemblyReview true true true true = true := by decide
example : mayResubmitDraft true false true = false := by decide
example : submitDraftForAssemblyReview true true true false = false := by decide
```

</details>

> 第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在三明人大网站或者《三明日报》等媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](三明市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [三明市公共文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第七条　每月最后一个星期日为本市新时代公共文明实践促进日。

[第 7 条 · 本市新时代公共文明实践促进日 · 查看 Lean 形式化](三明市公共文明行为促进条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市新时代公共文明实践促进日。有效的月内日期为星期日且距离月末不足七天时，为该月最后一个星期日。 -/
def civicPracticePromotionDay (monthLength day : Nat) (isSunday : Bool) : Bool :=
  decide (1 ≤ day ∧ day ≤ monthLength ∧ monthLength - day < 7) && isSunday

theorem earlierSundayIsNotPromotionDay (monthLength day : Nat)
    (h : 7 ≤ monthLength - day) : civicPracticePromotionDay monthLength day true = false := by
  have noLastSunday : ¬ monthLength - day < 7 := Nat.not_lt.mpr h
  simp [civicPracticePromotionDay, noLastSunday]

example : civicPracticePromotionDay 31 25 true = true := by decide
example : civicPracticePromotionDay 31 24 true = false := by decide
example : civicPracticePromotionDay 31 31 false = false := by decide
```

</details>

> 第二十一条　未实行业主自主管理又未聘请物业服务企业的住宅小区，由乡（镇）人民政府或者街道办事处履行公共文明管理职责，组织实施环境卫生、电梯的日常维护保养、秩序维护等基本物业服务，所需费用由物业使用人承担。

[第 21 条 · 第二十一条住宅小区基本物业服务 · 查看 Lean 形式化](三明市公共文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条住宅小区基本物业服务。未实行业主自主管理且未聘请物业服务企业时，乡镇政府或街道办履行公共文明管理职责并组织基本物业服务，物业使用人承担所需费用 -/
def compliesWithCommunityManagement
    (ownerManaged hiredServiceCompany localOfficeManagesCivilConduct
      localOfficeOrganizesServices usersBearCosts : Prop) : Prop :=
  (¬ ownerManaged ∧ ¬ hiredServiceCompany) →
    localOfficeManagesCivilConduct ∧ localOfficeOrganizesServices ∧ usersBearCosts

theorem communityDutiesWithoutManagement
    {ownerManaged hiredServiceCompany localOfficeManagesCivilConduct
      localOfficeOrganizesServices usersBearCosts : Prop}
    (h : compliesWithCommunityManagement ownerManaged hiredServiceCompany
      localOfficeManagesCivilConduct localOfficeOrganizesServices usersBearCosts)
    (ho : ¬ ownerManaged) (hs : ¬ hiredServiceCompany) :
    localOfficeManagesCivilConduct ∧ localOfficeOrganizesServices ∧ usersBearCosts :=
  h ⟨ho, hs⟩

example : compliesWithCommunityManagement False False True True True :=
  fun _ => ⟨trivial, trivial, trivial⟩

example : ¬ compliesWithCommunityManagement False False True True False :=
  fun h => (h ⟨id, id⟩).2.2

example : compliesWithCommunityManagement False True False False False :=
  fun h => (h.2 trivial).elim
```

</details>

### [三明市农村消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86)

索引公布日 2026-04-02，施行日 2026-07-01。

> 第十条　利用自建住宅从事生产经营活动的单位和个人，应当履行下列消防安全责任：
> （一）完善消防设施，配置消防器材，并保持完好有效；
> （二）遵守消防安全操作规程，规范用火、用电、用油、用气和仓储物品的消防安全管理；
> （三）开展经常性消防安全检查，及时消除火灾隐患；
> （四）生产经营区域与居住区域实施防火分隔；
> （五）保持疏散通道、安全出口畅通；
> （六）法律、法规规定的其他责任。

[第 10 条 · 自建住宅生产经营的消防检查与整改责任 · 查看 Lean 形式化](三明市农村消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建住宅生产经营的消防检查与整改责任。利用自建住宅从事生产经营的单位和个人须经常检查并及时消除火灾隐患 -/
def businessInspectionDutyMet (regularChecks timelyCorrection : Bool) : Bool :=
  regularChecks && timelyCorrection

theorem inspectionDoesNotReplaceCorrection (regularChecks : Bool) :
    businessInspectionDutyMet regularChecks false = false := by
  cases regularChecks <;> rfl

example : businessInspectionDutyMet true true = true := by decide
example : businessInspectionDutyMet false true = false := by decide
```

</details>

> 第十一条　民间信仰活动场所管理者是消防安全责任人。民间信仰活动场所应当履行下列消防安全责任：
> （一）完善消防设施，配置消防器材，并保持完好有效；
> （二）规范燃香、燃烛、焚纸和燃放烟花爆竹等火源管理，划定专门的燃放、焚烧区域；
> （三）实行登记编号管理的，定期开展消防安全检查，组织灭火和应急疏散演练，及时消除消防安全隐患；
> （四）保持疏散通道、安全出口畅通；
> （五）法律、法规规定的其他责任。

[第 11 条 · 第三项登记场所的检查、演练和整改 · 查看 Lean 形式化](三明市农村消防安全管理规定.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项登记场所的检查、演练和整改。实行登记编号管理的场所须定期检查、组织演练并及时消除隐患 -/
def venueInspectionDutyAppliesAndUnmet
    (registered regularChecks drills timelyCorrection : Bool) : Bool :=
  registered && !(regularChecks && drills && timelyCorrection)

theorem registeredVenueRequiresInspection (drills timelyCorrection : Bool) :
    venueInspectionDutyAppliesAndUnmet true false drills timelyCorrection = true := by rfl

example : venueInspectionDutyAppliesAndUnmet true true true false = true := by decide
example : venueInspectionDutyAppliesAndUnmet true true true true = false := by decide
```

</details>

> 第十二条　农村灯会、庙会、文艺演出、体育比赛等群众性活动的承办者或者组织者应当制定灭火和应急疏散预案，确定消防安全管理人员，落实消防安全措施。
> 农村集市的管理者应当保障疏散通道和消防通道畅通，定期对集市内的公共消防设施、器材进行维护，保持完好有效。
> 前款规定的群众性活动达到大型群众性活动标准的，应当按照相关规定执行。

[第 12 条 · 第一款农村群众性活动的组织责任 · 查看 Lean 形式化](三明市农村消防安全管理规定.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款农村群众性活动的组织责任。承办者或者组织者须制定预案、确定管理人员并落实措施 -/
def eventOrganizerDutiesMet (plan personnel measures : Bool) : Bool :=
  plan && personnel && measures

theorem eventRequiresDesignatedPersonnel (plan measures : Bool) :
    eventOrganizerDutiesMet plan false measures = false := by
  cases plan <;> rfl

example : eventOrganizerDutiesMet true true true = true := by decide
example : eventOrganizerDutiesMet true false true = false := by decide
```

</details>

> 第十九条　本规定自2026年7月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [三明市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5)

索引公布日 2023-04-07，施行日 2023-09-01。

> 第二条　本市行政区域内城市建成区的养犬行为及其相关管理活动，适用本条例。
> 军用、警用、导盲等工作犬以及动物园、专业表演团体、教学科研机构等单位饲养的特定用途犬只管理，不适用本条例。

[第 2 条 · 第二条适用范围及例外 · 查看 Lean 形式化](三明市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条适用范围及例外。本市行政区域内城市建成区养犬及相关管理活动适用条例，工作犬和规定单位饲养的特定用途犬只管理除外 -/
def dogActivityCovered
    (inCity inBuiltUpArea dogActivity managesWorkingDog managesInstitutionalSpecialDog : Bool) : Bool :=
  inCity && inBuiltUpArea && dogActivity && !managesWorkingDog && !managesInstitutionalSpecialDog

theorem coveredDogActivityExcludesSpecialManagement
    {inCity inBuiltUpArea dogActivity managesWorkingDog managesInstitutionalSpecialDog : Bool}
    (h : dogActivityCovered inCity inBuiltUpArea dogActivity
      managesWorkingDog managesInstitutionalSpecialDog = true) :
    inCity = true ∧ inBuiltUpArea = true ∧ dogActivity = true ∧
      managesWorkingDog = false ∧ managesInstitutionalSpecialDog = false := by
  simpa [dogActivityCovered, Bool.and_eq_true, and_assoc] using h

example : dogActivityCovered true true true false false = true := by decide
example : dogActivityCovered true true true true false = false := by decide
example : dogActivityCovered true true true false true = false := by decide
example : dogActivityCovered true false true false false = false := by decide
```

</details>

> 第十七条　下列场所或者区域，禁止携带犬只进入：
> （一）党政机关、事业单位办公场所；
> （二）医疗机构、教育机构、金融机构；
> （三）图书馆、博物馆、美术馆、科技馆、展览馆、体育场馆、影剧院、歌舞厅、游乐场等公共文化体育娱乐场所；
> （四）社区、住宅小区内的公共健身场所、游乐场所；
> （五）宾馆、商场、室内餐饮场所和农贸市场；
> （六）除出租（网约）车以外的其他公共交通工具以及候车（机、船）室；
> （七）烈士陵园、文物保护单位；
> （八）法律法规规定或者城市管理部门根据需要临时划定的其他场所或者区域。
> 为犬只开设的专门服务场所或者区域不受前款规定限制。
> 禁止上学、放学期间在中小学和幼儿园校门口周边五十米内道路携犬逗留。

[第 17 条 · 第十七条前两款场所限制 · 查看 Lean 形式化](三明市城市养犬管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条前两款场所限制。禁止携带犬只进入首款所列场所，犬只专门服务场所不受该款限制；出租车和网约车不在第六项交通工具范围内 -/
def barsEntryWithDog (otherwiseListed publicTransport taxiOrRideHailing
    dedicatedDogService : Bool) : Bool :=
  (otherwiseListed || (publicTransport && !taxiOrRideHailing)) && !dedicatedDogService

theorem ordinaryPublicTransportBarsDogs (otherwiseListed : Bool) :
    barsEntryWithDog otherwiseListed true false false = true := by
  simp [barsEntryWithDog]

example : barsEntryWithDog false true false false = true := by decide
example : barsEntryWithDog false true true false = false := by decide
example : barsEntryWithDog true false false true = false := by decide
```

</details>

### [三明市城市园林绿化管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第八条　编制和修改城市绿地系统规划应当按照国家有关规定，划定各类城市绿地范围控制线（以下简称“绿线”），绿线管理的具体办法由市人民政府制定。

[第 8 条 · 城市绿地系统规划编制和修改 · 查看 Lean 形式化](三明市城市园林绿化管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地系统规划编制和修改。编制或修改时，应按国家规定划定各类城市绿地的绿线。 -/
def greenLineRequirement (drafting revising allCategoriesDelimitedAccordingToNationalRules : Bool) : Prop :=
  (drafting = true ∨ revising = true) → allCategoriesDelimitedAccordingToNationalRules = true

theorem modification_requires_green_lines (drafting revising delimited : Bool)
    (hRevision : revising = true) (hCompliant : greenLineRequirement drafting revising delimited) :
    delimited = true :=
  hCompliant (Or.inr hRevision)

example : greenLineRequirement false true true := by
  unfold greenLineRequirement
  decide

example : ¬ greenLineRequirement false true false := by
  unfold greenLineRequirement
  decide
```

</details>

### [三明市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十八条　城市雕塑和各种街景小品应当内容健康，造型、风格、色彩与周边环境协调，出现污损、破旧的，管理者应当及时更新、修复或者拆除。

[第 18 条 · 城市雕塑和街景小品污损、破旧时的处理 · 查看 Lean 形式化](三明市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市雕塑和街景小品污损、破旧时的处理。污损或破旧任一情形出现，管理者须及时更新、修复或拆除。 -/
def streetFeatureRemedy
    (damaged deteriorated promptlyUpdated promptlyRestored promptlyRemoved : Bool) : Prop :=
  (damaged = true ∨ deteriorated = true) →
    (promptlyUpdated = true ∨ promptlyRestored = true ∨ promptlyRemoved = true)

theorem deterioration_requires_update_without_other_remedy
    (damaged deteriorated updated restored removed : Bool)
    (hDeteriorated : deteriorated = true) (hNoRestoration : restored ≠ true)
    (hNoRemoval : removed ≠ true)
    (hCompliant : streetFeatureRemedy damaged deteriorated updated restored removed) :
    updated = true := by
  rcases hCompliant (Or.inr hDeteriorated) with hUpdated | hRestored | hRemoved
  · exact hUpdated
  · exact (hNoRestoration hRestored).elim
  · exact (hNoRemoval hRemoved).elim

example : streetFeatureRemedy true false false true false := by
  unfold streetFeatureRemedy
  decide

example : ¬ streetFeatureRemedy false true false false false := by
  unfold streetFeatureRemedy
  decide
```

</details>

> 第二十五条　市、县（市）市容和环境卫生行政主管部门应当会同规划、工商、公安等部门，根据户外广告专项规划和城市容貌标准等，制定户外广告、牌匾、标识设置的管理规定，并向社会公布。

[第 25 条 · 户外广告、牌匾和标识设置管理规定的制定与公布 · 查看 Lean 形式化](三明市城市市容和环境卫生管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告、牌匾和标识设置管理规定的制定与公布。主管部门应会同有关部门，依据户外广告专项规划和城市容貌标准等制定管理规定，并向社会公布。 -/
def advertisingRuleProcedure (jointPreparation basedOnApplicablePlansAndStandards published : Bool) : Prop :=
  jointPreparation = true ∧ basedOnApplicablePlansAndStandards = true ∧ published = true

theorem advertising_rules_require_publication (jointPreparation basedOnPlansAndStandards : Bool)
    (h : advertisingRuleProcedure jointPreparation basedOnPlansAndStandards false) : False :=
  Bool.noConfusion h.2.2

example : advertisingRuleProcedure true true true := by
  unfold advertisingRuleProcedure
  decide

example : ¬ advertisingRuleProcedure true true false := by
  unfold advertisingRuleProcedure
  decide
```

</details>

### [三明市城市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24)

索引公布日 2026-09-29，施行日 2026-09-29。

> 第十四条　建（构）筑物拆除施工，除按照第十一条规定外，还应当遵守下列扬尘污染防治规定：
> （一）城市主干道、景观地区、繁华区域的拆除工程设置防护排架并外挂双层密目式安全网；
> （二）采取择时、湿法作业，拆除过程中持续加压洒水或喷淋；
> （三）需要采取爆破拆除作业的，在作业区外围采取洒水、喷湿等抑尘措施，并在作业的三日前以公告等形式告知周围单位和居民。
> 气象预报风速达到五级以上时，应当停止建（构）筑物爆破或者拆除作业。

[第 14 条 · 节选第十四条首款第二项及第二款中普通拆除作业部分 · 查看 Lean 形式化](三明市城市扬尘污染防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选第十四条首款第二项及第二款中普通拆除作业部分。普通拆除须择时并采取湿法，拆除过程中须持续加压洒水或持续喷淋；气象预报风速达到五级以上须停止普通拆除。 -/
def ordinaryDemolitionDustWork (selectedTime wetWork continuousPressurizedWater
    continuousSpraying : Bool) : Bool :=
  selectedTime && wetWork && (continuousPressurizedWater || continuousSpraying)

def mustStopOrdinaryDemolition (forecastWindLevel : Nat) : Bool :=
  decide (5 ≤ forecastWindLevel)

theorem fiveIsFirstForecastStopLevel (wind : Nat) :
    mustStopOrdinaryDemolition wind = true ↔ 5 ≤ wind := by
  simp [mustStopOrdinaryDemolition]

example : ordinaryDemolitionDustWork true true false true = true := by decide
example : ordinaryDemolitionDustWork true true false false = false := by decide
example : mustStopOrdinaryDemolition 5 = true := by decide
example : mustStopOrdinaryDemolition 4 = false := by decide
```

</details>

> 第二十四条　市、县（市、区）人民政府应当将扬尘污染应急措施纳入污染天气应急方案。根据应急需要，责令有关施工单位停止土石方作业、建（构）筑物爆破或者拆除作业以及其他可能加重大气污染的施工活动。采取应急措施应当事先告知相关单位和个人。

[第 24 条 · 扬尘应急措施的纳入与事前告知 · 查看 Lean 形式化](三明市城市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘应急措施的纳入与事前告知。市、县（市、区）人民政府应将扬尘应急措施纳入污染天气应急方案。采取应急措施前应告知相关单位和个人。 -/
def dustEmergencyAdministration
    (includedInPlan measureTaken unitsNotifiedInAdvance individualsNotifiedInAdvance : Bool) : Prop :=
  includedInPlan = true ∧
    (measureTaken = true → unitsNotifiedInAdvance = true ∧ individualsNotifiedInAdvance = true)

theorem applied_dust_emergency_measure_requires_prior_notice
    (includedInPlan measureTaken unitsNotified individualsNotified : Bool)
    (hTaken : measureTaken = true)
    (hCompliant : dustEmergencyAdministration includedInPlan measureTaken unitsNotified individualsNotified) :
    unitsNotified = true ∧ individualsNotified = true :=
  hCompliant.2 hTaken

example : dustEmergencyAdministration true false false false := by
  unfold dustEmergencyAdministration
  decide

example : ¬ dustEmergencyAdministration true true true false := by
  unfold dustEmergencyAdministration
  decide
```

</details>

### [三明市杂交水稻种子生产管理规定](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e)

索引公布日 2023-11-27，施行日 2024-01-01。

> 第四条　市、县（市、区）人民政府应当科学规划、布局种子生产基地，按照规模化、机械化、集约化、标准化和信息化的要求推进种子生产基地集中连片建设和管理。
> 鼓励发挥基层组织作用，促进种子生产经营者、农业产业化龙头企业与村集体经济组织开展合作，推广整村推进、一村一企等合作模式，推动集中连片土地有序流转，建立长期稳定的种子生产基地。
> 种子生产基地应当具有与种子生产相适应的生产条件、设施，具备符合技术规范要求的隔离与培育条件，无检疫性有害生物。

[第 4 条 · 第一款政府规划管理 · 查看 Lean 形式化](三明市杂交水稻种子生产管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款政府规划管理。市、县级政府推进基地集中连片建设和管理须遵循五项要求 -/
def basePlanningAligned (scale mechanization integration standardization information : Bool) : Bool :=
  scale && mechanization && integration && standardization && information

theorem basePlanningRequiresStandardization (scale mechanization integration information : Bool) :
    basePlanningAligned scale mechanization integration false information = false := by
  cases scale <;> cases mechanization <;> cases integration <;> rfl

example : basePlanningAligned true true true true true = true := by decide
example : basePlanningAligned true true true true false = false := by decide
```

</details>

### [三明市泰宁历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e)

索引公布日 2025-05-30，施行日 2025-10-01。

> 第十三条　在历史城区内开展的建设活动，应当符合名城保护规划的要求，不符合名城保护规划要求或者与传统格局和整体风貌不协调的建（构）筑物，应当依法逐步整治、改造。
> 对历史城区内建（构）筑物的高度、风格、空间尺度和色彩进行控制，建筑风格应当体现“杉阳明韵”特色，广场、人行道、传统街巷的地面铺装应当采用体现历史风貌的建筑材料和形式。

[第 13 条 · 第十三条第一款后段 · 查看 Lean 形式化](三明市泰宁历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条第一款后段。历史城区内不符合保护规划或与传统格局和整体风貌不协调的建（构）筑物，应依法逐步整治、改造 -/
def requiresRectification (inHistoricDistrict conformsToPlan fitsHistoricCharacter : Bool) : Bool :=
  inHistoricDistrict && (!conformsToPlan || !fitsHistoricCharacter)

theorem rectificationForIncompatibleStructure (conformsToPlan fitsHistoricCharacter : Bool)
    (h : conformsToPlan = false ∨ fitsHistoricCharacter = false) :
    requiresRectification true conformsToPlan fitsHistoricCharacter = true := by
  rcases h with h | h
  · simp [requiresRectification, h]
  · simp [requiresRectification, h]

example : requiresRectification true true false = true := by decide
example : requiresRectification true true true = false := by decide
example : requiresRectification false false false = false := by decide
```

</details>

> 第二十九条　历史建筑和传统风貌建筑实行原址保护的原则。因公共利益需要进行建设活动，对历史建筑和传统风貌建筑无法实施原址保护，必须迁移异地保护的，应当进行评估论证，广泛听取相关部门和公众意见，并依法报请批准。

[第 29 条 · 第二十九条异地保护程序 · 查看 Lean 形式化](三明市泰宁历史文化名城保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条异地保护程序。公共利益建设中，历史建筑或传统风貌建筑确实无法原址保护且必须迁移异地保护时，应评估论证、广泛征求相关部门和公众意见并依法报请批准 -/
def compliesWithRelocationProcedure
    (protectedBuilding publicInterestConstruction cannotPreserveOnSite mustRelocate
      assessed consultedDepartments consultedPublic appliedForApproval : Prop) : Prop :=
  (protectedBuilding ∧ publicInterestConstruction ∧ cannotPreserveOnSite ∧ mustRelocate) →
    assessed ∧ consultedDepartments ∧ consultedPublic ∧ appliedForApproval

theorem relocationRequiresAllProcedures
    {protectedBuilding publicInterestConstruction cannotPreserveOnSite mustRelocate
      assessed consultedDepartments consultedPublic appliedForApproval : Prop}
    (h : compliesWithRelocationProcedure protectedBuilding publicInterestConstruction
      cannotPreserveOnSite mustRelocate assessed consultedDepartments consultedPublic appliedForApproval)
    (hb : protectedBuilding) (hi : publicInterestConstruction)
    (hc : cannotPreserveOnSite) (hm : mustRelocate) :
    assessed ∧ consultedDepartments ∧ consultedPublic ∧ appliedForApproval :=
  h ⟨hb, hi, hc, hm⟩

example : compliesWithRelocationProcedure True True True True True True True True :=
  fun _ => ⟨trivial, trivial, trivial, trivial⟩

example : ¬ compliesWithRelocationProcedure True True True True True True False True :=
  fun h => (h ⟨trivial, trivial, trivial, trivial⟩).2.2.1

example : compliesWithRelocationProcedure True True False True False False False False :=
  fun h => h.2.2.1.elim
```

</details>

### [三明市海绵城市规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09)

索引公布日 2024-05-31，施行日 2024-10-01。

> 第二十五条　建设、勘察、设计、施工、监理、施工图文件设计审查等单位违反本条例规定的行为，依照有关规定记入建筑市场信用监管系统。

[第 25 条 · 建筑市场信用监管 · 查看 Lean 形式化](三明市海绵城市规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑市场信用监管。建设、勘察、设计、施工、监理、施工图文件设计审查等单位违反本条例的，依有关规定记入建筑市场信用监管系统。 -/
inductive MarketEntity where
  | developer | surveyor | designer | contractor | supervisor | drawingReviewer
  | otherCovered | outsideScope
  deriving DecidableEq

def creditRecordRequired (entity : MarketEntity)
    (violatesOrdinance meetsRecordingRules : Bool) : Bool :=
  decide (entity ≠ .outsideScope) && violatesOrdinance && meetsRecordingRules

theorem violationMeetingCreditRulesRecorded (entity : MarketEntity)
    (covered : entity ≠ .outsideScope) :
    creditRecordRequired entity true true = true := by
  simp [creditRecordRequired, covered]

example : creditRecordRequired .drawingReviewer true true = true := by decide
example : creditRecordRequired .supervisor false true = false := by decide
example : creditRecordRequired .surveyor true false = false := by decide
example : creditRecordRequired .outsideScope true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [三明市万寿岩遗址保护条例](原文/三明市万寿岩遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 规划方案核对](条文补录1401.lean#L13) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 9 条 · 禁止行为](条文补录001.lean#L14) · [10](三明市万寿岩遗址保护条例.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L16) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 规划方案核对](条文补录1401.lean#L26) · [第 17 条 · 规划方案核对](条文补录1401.lean#L39) · [第 18 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 21 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 22 条 · 罚款区间](条文补录001.lean#L35) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 法律法规转致](条文补录1001.lean#L13) · [第 26 条 · 何时开始施行](条文补录001.lean#L52) |
| [三明市三元区环城山体保护条例](原文/三明市三元区环城山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 并列义务](条文补录401.lean#L28) · [第 8 条 · 组织开展活动](条文补录1701.lean#L25) · [第 9 条 · 公示公开要求](条文补录2401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L31) · [第 11 条 · 任一情形](条文补录001.lean#L65) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 13 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 14 条 · 分项禁止](条文补录301.lean#L36) · [15](三明市三元区环城山体保护条例.lean#L11) · [第 16 条 · 规划方案核对](条文补录1401.lean#L52) · [第 17 条 · 条件禁止](条文补录401.lean#L41) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 24 条 · 清单义务适用](条文补录2001.lean#L13) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 26 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 28 条 · 罚款区间](数值规则.lean#L24) · [第 29 条 · 同版引条前件](条文补录10201.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L82) · [第 31 条 · 罚款区间](条文补录001.lean#L97) · [第 32 条 · 任一情形](条文补录001.lean#L110) · [33](三明市三元区环城山体保护条例.lean#L26) |
| [三明市东牙溪和薯沙溪水库饮用水水源保护条例](原文/三明市东牙溪和薯沙溪水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [5](三明市东牙溪和薯沙溪水库饮用水水源保护条例.lean#L50) · [第 6 条 · 义务](行为规范001.lean#L42) · [第 7 条 · 职责分工事项](条文补录801.lean#L26) · [第 8 条 · 组织开展活动](条文补录1701.lean#L38) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L46) · [11](三明市东牙溪和薯沙溪水库饮用水水源保护条例.lean#L11) · [第 12 条 · 并列公开核对](条文补录2301.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L50) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 禁止行为](条文补录001.lean#L128) · [第 16 条 · 分项禁止](条文补录301.lean#L59) · [第 17 条 · 分项禁止](条文补录301.lean#L82) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 明示途径核对](条文补录2701.lean#L12) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 义务](行为规范001.lean#L58) · [第 27 条 · 义务](行为规范001.lean#L62) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 29 条 · 分项义务](条文补录301.lean#L104) · [第 30 条 · 主体许可行为](条文补录901.lean#L12) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L66) · [第 33 条 · 周期办理](条文补录1201.lean#L13) · [第 34 条 · 并列义务](条文补录401.lean#L67) · [第 35 条 · 法律法规转致](条文补录1001.lean#L39) · [第 36 条 · 倍数罚款](条文补录101.lean#L13) · [第 37 条 · 罚款区间](数值规则.lean#L37) · [第 38 条 · 罚款区间](条文补录001.lean#L149) · [第 39 条 · 任一情形](条文补录001.lean#L162) · [第 40 条 · 何时开始施行](条文补录14203.lean#L14) |
| [三明市人民代表大会及其常务委员会立法条例](原文/三明市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L73) · [7](三明市人民代表大会及其常务委员会立法条例.lean#L43) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 报告报送要求](条文补录2401.lean#L24) · [第 11 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 12 条 · 义务](行为规范001.lean#L77) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 条件义务](条文补录401.lean#L80) · [第 21 条 · 并列行为核对](条文补录2301.lean#L68) · [第 22 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 25 条 · 派员职责核对](条文补录2801.lean#L39) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 27 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 30 条 · 过半数](条文补录101.lean#L27) · [31](三明市人民代表大会及其常务委员会立法条例.lean#L58) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 34 条 · 可选行为记录](条文补录9901.lean#L12) · [第 35 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 36 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L53) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L52) · [第 40 条 · 报告报送要求](条文补录2401.lean#L37) · [41](三明市人民代表大会及其常务委员会立法条例.lean#L13) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 43 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 44 条 · 可选行为记录](条文补录9901.lean#L31) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 过半数](条文补录101.lean#L40) · [第 47 条 · 可选决策程序](条文补录3101.lean#L82) · [第 48 条 · 可选办理方式](条文补录3101.lean#L96) · [第 49 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 50 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 52 条 · 过半数](条文补录101.lean#L53) · [第 53 条 · 地方解释的效力层级](条文补录18601.lean#L26) · [第 54 条 · 日数余量](条文补录001.lean#L180) · [第 55 条 · 义务](行为规范001.lean#L81) · [第 56 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 57 条 · 及时办理](条文补录1201.lean#L26) · [第 58 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 59 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 61 条 · 公告发布主体](条文补录2201.lean#L25) · [第 62 条 · 日数余量](条文补录001.lean#L194) · [第 63 条 · 及时办理](条文补录1201.lean#L39) · [第 64 条 · 制定编制主体](条文补录2201.lean#L38) · [第 65 条 · 条件义务](条文补录401.lean#L93) · [第 66 条 · 义务](行为规范001.lean#L85) · [第 67 条 · 分句条件义务](条文补录601.lean#L66) · [第 68 条 · 条件义务](条文补录401.lean#L106) · [第 69 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 70 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 72 条 · 何时开始施行](条文补录14203.lean#L28) |
| [三明市公共文明行为促进条例](原文/三明市公共文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857b89423352) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 义务](行为规范001.lean#L92) · [7](三明市公共文明行为促进条例.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L96) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 18 条 · 周期办理](条文补录1201.lean#L52) · [第 19 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L65) · [21](三明市公共文明行为促进条例.lean#L11) · [第 22 条 · 办理程度核对](条文补录2501.lean#L26) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 并列三项任务](条文补录1101.lean#L26) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 28 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L52) · [第 30 条 · 责令事项核对](条文补录2601.lean#L12) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 32 条 · 何时开始施行](条文补录14203.lean#L45) |
| [三明市农村消防安全管理规定](原文/三明市农村消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd7ab7f70a86) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L107) · [第 7 条 · 条件许可行为](条文补录901.lean#L51) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 乡镇和街道职责](条文补录701.lean#L27) · [10](三明市农村消防安全管理规定.lean#L11) · [11](三明市农村消防安全管理规定.lean#L32) · [12](三明市农村消防安全管理规定.lean#L52) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L111) · [第 15 条 · 禁止行为](条文补录001.lean#L207) · [第 16 条 · 法律法规转致](条文补录1001.lean#L52) · [第 17 条 · 罚款区间](条文补录001.lean#L224) · [第 18 条 · 罚款区间](条文补录001.lean#L237) · [19](施行日期.lean#L1) |
| [三明市城市养犬管理条例](原文/三明市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](三明市城市养犬管理条例.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L119) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L118) · [第 7 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 社会公开](条文补录1201.lean#L78) · [第 10 条 · 日数余量](条文补录001.lean#L250) · [第 11 条 · 日数余量](条文补录001.lean#L265) · [第 12 条 · 日数余量](条文补录001.lean#L284) · [第 13 条 · 日数余量](条文补录001.lean#L302) · [第 14 条 · 期限余量](数值规则.lean#L66) · [第 15 条 · 禁止行为](条文补录001.lean#L315) · [第 16 条 · 分项义务](条文补录301.lean#L141) · [17](三明市城市养犬管理条例.lean#L34) · [第 18 条 · 数量上限](条文补录101.lean#L68) · [第 19 条 · 并列行为核对](条文补录2301.lean#L82) · [第 20 条 · 立即办理](条文补录1201.lean#L91) · [第 21 条 · 条件义务](条文补录401.lean#L132) · [第 22 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L122) · [第 24 条 · 条件义务](条文补录401.lean#L145) · [第 25 条 · 条件义务](条文补录401.lean#L158) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 27 条 · 主体许可行为](条文补录901.lean#L64) · [第 28 条 · 责任转致核对](条文补录3301.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L334) · [第 30 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L358) |
| [三明市城市园林绿化管理条例](原文/三明市城市园林绿化管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857980996c0f) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 结合关系核对](条文补录2701.lean#L25) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 7 条 · 组织活动](条文补录1701.lean#L64) · [8](三明市城市园林绿化管理条例.lean#L11) · [第 9 条 · 比例下限](条文补录101.lean#L80) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 13 条 · 义务](行为规范001.lean#L129) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 数量下限](条文补录101.lean#L97) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 18 条 · 层级履行核对](条文补录4701.lean#L13) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 21 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 22 条 · 周期办理](条文补录1201.lean#L117) · [第 23 条 · 禁止行为](条文补录001.lean#L371) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 25 条 · 禁止](行为规范001.lean#L133) · [第 26 条 · 日数余量](条文补录001.lean#L393) · [第 27 条 · 条件义务](条文补录401.lean#L184) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 29 条 · 义务](行为规范001.lean#L137) · [第 30 条 · 日数余量](条文补录001.lean#L406) · [第 31 条 · 义务](行为规范001.lean#L141) · [第 32 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 限期指令核对](条文补录2601.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L420) · [第 35 条 · 罚款区间](数值规则.lean#L80) · [第 36 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 37 条 · 何时开始施行](条文补录14203.lean#L59) |
| [三明市城市市容和环境卫生管理条例](原文/三明市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L165) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 9 条 · 并列三项任务](条文补录1101.lean#L65) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 11 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 12 条 · 义务与禁止](条文补录601.lean#L105) · [第 13 条 · 办理管理主体](条文补录2201.lean#L51) · [第 14 条 · 分项义务](条文补录301.lean#L181) · [第 15 条 · 分项义务](条文补录301.lean#L201) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 分句条件义务](条文补录601.lean#L118) · [18](三明市城市市容和环境卫生管理条例.lean#L11) · [第 19 条 · 分项义务](条文补录301.lean#L222) · [第 20 条 · 标准规范核对](条文补录1401.lean#L65) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 22 条 · 禁止](行为规范001.lean#L148) · [第 23 条 · 分项义务](条文补录301.lean#L241) · [第 24 条 · 义务](行为规范001.lean#L152) · [25](三明市城市市容和环境卫生管理条例.lean#L40) · [第 26 条 · 分句条件义务](条文补录601.lean#L144) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 28 条 · 及时办理](条文补录1201.lean#L130) · [第 29 条 · 禁止行为](条文补录001.lean#L433) · [第 30 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 32 条 · 立即办理](条文补录1201.lean#L143) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 35 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 37 条 · 周期办理](条文补录1201.lean#L156) · [第 38 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L156) · [第 40 条 · 并列两项任务](条文补录1101.lean#L78) · [第 41 条 · 并列行为核对](条文补录2301.lean#L96) · [第 42 条 · 罚款区间](条文补录001.lean#L450) · [第 43 条 · 罚款区间](数值规则.lean#L93) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 46 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 47 条 · 何时开始施行](条文补录27401.lean#L14) |
| [三明市城市扬尘污染防治条例](原文/三明市城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 公示公开要求](条文补录2401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L163) · [第 8 条 · 清单义务适用](条文补录2001.lean#L41) · [第 9 条 · 清单义务适用](条文补录2001.lean#L55) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 清单义务适用](条文补录2001.lean#L83) · [第 12 条 · 清单义务适用](条文补录2001.lean#L97) · [第 13 条 · 清单义务适用](条文补录2001.lean#L111) · [14](三明市城市扬尘污染防治条例.lean#L46) · [第 15 条 · 规定要求核对](条文补录1401.lean#L78) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 清单义务适用](条文补录2001.lean#L125) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 层级履行核对](条文补录4701.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L167) · [24](三明市城市扬尘污染防治条例.lean#L11) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 26 条 · 罚款区间](条文补录001.lean#L469) · [第 27 条 · 罚款区间](条文补录001.lean#L483) · [第 28 条 · 罚款区间](条文补录001.lean#L496) · [第 29 条 · 罚款区间](条文补录001.lean#L510) · [第 30 条 · 罚款区间](数值规则.lean#L110) · [第 31 条 · 任一情形](条文补录001.lean#L523) · [第 32 条 · 法律法规转致](条文补录1001.lean#L104) · [第 33 条 · 何时开始施行](条文补录14203.lean#L73) |
| [三明市杂交水稻种子生产管理规定](原文/三明市杂交水稻种子生产管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c67d89260467e) | 14 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L91) · [4](三明市杂交水稻种子生产管理规定.lean#L11) · [第 5 条 · 条件义务](条文补录401.lean#L197) · [第 6 条 · 义务](行为规范001.lean#L174) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L178) · [第 9 条 · 义务](行为规范001.lean#L182) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 并列两项任务](条文补录1101.lean#L117) · [第 13 条 · 罚款区间](数值规则.lean#L123) · [第 14 条 · 何时开始施行](条文补录001.lean#L540) |
| [三明市泰宁历史文化名城保护条例](原文/三明市泰宁历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 分项义务](条文补录301.lean#L263) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 加强工作](条文补录1701.lean#L90) · [第 8 条 · 社会公开](条文补录1201.lean#L169) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 11 条 · 义务](行为规范001.lean#L189) · [第 12 条 · 征求职责核对](条文补录2801.lean#L104) · [13](三明市泰宁历史文化名城保护条例.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L193) · [第 15 条 · 义务](行为规范001.lean#L197) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L553) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 并列三项任务](条文补录1101.lean#L130) · [第 20 条 · 义务](行为规范001.lean#L201) · [第 21 条 · 并列行为核对](条文补录2301.lean#L110) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L205) · [第 24 条 · 义务](行为规范001.lean#L209) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 26 条 · 义务](行为规范001.lean#L213) · [第 27 条 · 义务](行为规范001.lean#L217) · [第 28 条 · 工作日数余量](条文补录001.lean#L572) · [29](三明市泰宁历史文化名城保护条例.lean#L31) · [第 30 条 · 义务](行为规范001.lean#L221) · [第 31 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 33 条 · 会同办理](条文补录1201.lean#L182) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L225) · [第 37 条 · 法律法规转致](条文补录1001.lean#L117) · [第 38 条 · 罚款区间](条文补录001.lean#L586) · [第 39 条 · 罚款区间](条文补录001.lean#L599) · [第 40 条 · 罚款区间](数值规则.lean#L138) · [第 41 条 · 完整前件与指定办理分支](条文补录14202.lean#L11) · [第 42 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 43 条 · 何时开始施行](条文补录001.lean#L612) |
| [三明市海绵城市规划建设管理条例](原文/三明市海绵城市规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L232) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 11 条 · 会同办理](条文补录1201.lean#L195) · [第 12 条 · 并列公开核对](条文补录2301.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L236) · [第 14 条 · 条件禁止](条文补录401.lean#L210) · [第 15 条 · 义务](行为规范001.lean#L240) · [第 16 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 17 条 · 条件禁止](条文补录401.lean#L223) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 19 条 · 标准规范核对](条文补录1401.lean#L104) · [第 20 条 · 普遍禁止](条文补录701.lean#L53) · [第 21 条 · 义务](行为规范001.lean#L244) · [第 22 条 · 禁止](行为规范001.lean#L248) · [第 23 条 · 义务](行为规范001.lean#L252) · [第 24 条 · 责任转致核对](条文补录3301.lean#L68) · [25](三明市海绵城市规划建设管理条例.lean#L11) · [第 26 条 · 罚款区间](数值规则.lean#L151) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 28 条 · 何时开始施行](条文补录001.lean#L625) |
| [三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定](原文/三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8766a13530) | 待核 | [原文第 31 行](原文/三明市人民代表大会常务委员会关于加强闽江流域水生态环境协同保护的决定.md?plain=1#L31) · [节选 · 闽江流域协同保护的四项措施](条文节选.lean#L8) |
| [三明市防汛避险人员转移规定](原文/三明市防汛避险人员转移规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b454d63099f) | 待核 | [原文第 21 行](原文/三明市防汛避险人员转移规定.md?plain=1#L21) · [节选 · 适用范围](条文节选.lean#L32) |

# 河池市地方性法规

[返回广西壮族自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 390 / 390 个可计条号，其中 380 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [河池市城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af)

索引公布日 2022-08-12，施行日 2022-09-01。

> 第一条　为了规范城市养犬行为，保障公民人身安全和健康，维护城市市容环境卫生和社会公共秩序，促进城市文明建设，根据《中华人民共和国动物防疫法》《中华人民共和国治安管理处罚法》等有关法律法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](河池市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。分别列举养犬规范、人身安全健康、市容卫生、公共秩序和城市文明五项目标 -/
inductive DogPolicyObjective where
  | ownership | safetyAndHealth | sanitation | publicOrder | civility | registrationRevenue
  deriving DecidableEq
def dogPolicyObjectives : List DogPolicyObjective :=
  [.ownership, .safetyAndHealth, .sanitation, .publicOrder, .civility]
theorem order_and_civility_are_objectives : DogPolicyObjective.publicOrder ∈ dogPolicyObjectives ∧ DogPolicyObjective.civility ∈ dogPolicyObjectives := by decide
example : DogPolicyObjective.sanitation ∈ dogPolicyObjectives := by decide
example : DogPolicyObjective.registrationRevenue ∉ dogPolicyObjectives := by decide
```

</details>

> 第三条　公安机关是养犬管理工作的主管部门，负责养犬登记、发放犬牌、捕杀狂犬等工作，查处无证养犬、犬只伤人、犬吠扰民、禁养区养犬等行为。
> 城市管理主管部门负责查处违法携犬出户、因养犬破坏市容环境卫生等行为。
> 农业农村主管部门负责狂犬病疫苗接种、疫情监测、发放免疫证明等工作。

[第 3 条 · 部门分工 · 查看 Lean 形式化](河池市城市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门分工。区分普通养犬登记、犬牌、扰民和市容事项 -/
inductive DogAdministrationMatter where
  | registration | tag | unregisteredOwnership | bite | noise | prohibitedArea | unlawfulOuting | sanitation
inductive DogDepartment where
  | police | cityManagement
  deriving DecidableEq
def dogDepartment : DogAdministrationMatter → DogDepartment
  | .unlawfulOuting | .sanitation => .cityManagement
  | _ => .police
theorem noise_and_outing_have_distinct_departments : dogDepartment .noise ≠ dogDepartment .unlawfulOuting := by decide
example : dogDepartment .tag = .police := by decide
example : dogDepartment .sanitation ≠ .police := by decide
```

</details>

> 第四条　犬只出生三个月内或者免疫间隔期满的，养犬人应当携犬只到当地农业农村主管部门确定的狂犬病定点免疫机构接种狂犬病疫苗并领取免疫证明，相关费用由养犬人承担。
> 农业农村主管部门应当将确定的狂犬病免疫点向社会公布。

[第 4 条 · 免疫点信息公开 · 查看 Lean 形式化](河池市城市养犬管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫点信息公开。农业农村主管部门须将已确定的免疫点向社会公开 -/
inductive SiteNoticeAuthority where
  | agricultureAndRuralAffairs
  deriving DecidableEq
def sitePublicationAuthority (designated : Bool) : Option SiteNoticeAuthority :=
  if designated then some .agricultureAndRuralAffairs else none
theorem designated_site_requires_publication : sitePublicationAuthority true = some .agricultureAndRuralAffairs := by decide
example : sitePublicationAuthority true ≠ none := by decide
example : sitePublicationAuthority false = none := by decide
```

</details>

### [河池市城市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db)

索引公布日 2025-06-13，施行日 2025-06-13。

> 第二条　本条例适用于本市城市规划区内建筑垃圾的排放、运输、消纳、综合利用等处置活动及其监督管理。
> 本条例所称城市规划区，是指城市建成区以及因城市建设和发展需要必须实行规划控制的区域。
> 本条例所称建筑垃圾，是指单位和个人新建、改建、扩建、拆除建筑物、构筑物、管网等各类工程以及装饰装修、维修房屋所产生的弃土、弃料及其它废弃物。
> 前款规定行为过程中产生的危险废物，按照相关法律、法规、规章的规定处理。

[第 2 条 · 地域与事项范围 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项范围。普通建筑垃圾处置及监督以建成区或必须实行规划控制的区域为地域范围，危险废物另循有关规定 -/
inductive DebrisActivity where
  | disposal | supervision | unrelated
def localDebrisScope (builtUp planningControl hazardous : Bool) (activity : DebrisActivity) : Bool :=
  (builtUp || planningControl) && !hazardous &&
    (match activity with | .disposal | .supervision => true | .unrelated => false)
theorem planning_control_suffices_for_local_scope : localDebrisScope false true false .disposal = true ∧ localDebrisScope false true false .supervision = true := by decide
example : localDebrisScope true false false .supervision = true := by decide
example : localDebrisScope true false true .disposal = false := by decide
```

</details>

> 第五条　城区街道办事处接受市容环境卫生主管部门的指导，对本辖区内建筑垃圾处置活动进行监督管理。

[第 5 条 · 街道监督职责 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 街道监督职责。城区街道办在市容环境卫生主管部门指导下监督本辖区的建筑垃圾处置 -/
def streetDebrisOversight (urbanStreet withinJurisdiction debrisDisposal : Bool) : Bool :=
  urbanStreet && withinJurisdiction && debrisDisposal
theorem outside_street_scope (urbanStreet debrisDisposal : Bool) : streetDebrisOversight urbanStreet false debrisDisposal = false := by simp [streetDebrisOversight]
example : streetDebrisOversight true true true = true := by decide
example : streetDebrisOversight true true false = false := by decide
```

</details>

> 第十一条　属于下列情形的，不需要办理《建筑垃圾处置（排放）许可证》：
> （一）因抢险、救灾等特殊情况需要紧急施工的；
> （二）市政零星施工、维修的；
> （三）单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工的。

[第 11 条 · 排放许可豁免 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排放许可豁免。紧急抢险救灾等施工、市政零星施工维修及条文所列零星工程免办排放许可 -/
def dischargePermitExempt (emergency municipalMinor unitMinor homeRepairs smallOrHeritageWithoutPermit : Bool) : Bool :=
  emergency || municipalMinor || unitMinor || homeRepairs || smallOrHeritageWithoutPermit
theorem home_repairs_are_exempt (emergency municipalMinor unitMinor smallOrHeritageWithoutPermit : Bool) : dischargePermitExempt emergency municipalMinor unitMinor true smallOrHeritageWithoutPermit = true := by simp [dischargePermitExempt]
example : dischargePermitExempt false true false false false = true := by decide
example : dischargePermitExempt false false false false false = false := by decide
```

</details>

> 第十五条　单位零星施工或者个人居住房屋装饰装修、维修以及依法不需要办理施工许可证的限额小型工程、文物保护建筑工程等施工排放建筑垃圾的，业主或者施工单位应当实行袋装化收集或者采取其他防撒漏措施，并自行清运至市容环境卫生主管部门指定的建筑垃圾堆放点；未能自行清运的，按照下列规定处置：
> （一）实行物业管理的，委托物业服务企业或者其他管理人通过取得建筑垃圾运输经营资格的运输企业或者个人处置；
> （二）未实行物业管理的，委托环境卫生专业服务单位或取得建筑垃圾运输经营资格的运输企业或者个人处置。
> 按前款规定处置建筑垃圾所产生的费用由排放建筑垃圾的单位或者个人承担。

[第 15 条 · 清运与费用 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 清运与费用。指定类别施工的弃料需袋装或防撒漏，能自行清运时送指定点，否则依物业管理状态委托，排放者负担费用 -/
inductive DebrisRoute where
  | designatedSite | propertyManagerViaQualifiedCarrier | sanitationServiceOrQualifiedCarrier
  deriving DecidableEq
def minorDebrisPlan (bagged spillProtected selfHaul managed : Bool) : Option DebrisRoute :=
  if bagged || spillProtected then
    some (if selfHaul then .designatedSite else
      if managed then .propertyManagerViaQualifiedCarrier else .sanitationServiceOrQualifiedCarrier)
  else none
def dischargePartyPays (plan : Option DebrisRoute) : Bool :=
  plan.isSome
theorem management_changes_delegated_route : minorDebrisPlan true false false true ≠ minorDebrisPlan true false false false := by decide
example : minorDebrisPlan false true true false = some .designatedSite := by decide
example : dischargePartyPays (minorDebrisPlan true false false true) = true := by decide
example : minorDebrisPlan false false false true = none := by decide
```

</details>

> 第十七条　承运建筑垃圾的运输车辆，需要在限制、禁止通行的区域或者路段通行、停靠的，应当在实施运输前，持建筑垃圾运输合同和运输申报表向建筑垃圾运出地的公安机关交通管理部门申请办理通行证件。

[第 17 条 · 建筑垃圾运输通行证件 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾运输通行证件。拟通行或停靠于限行、禁行区域或路段时须在运输前向运出地交管部门凭合同和申报表提出申请 -/
def transitApplicationRequired (carryingDebris restrictedArea passes stops : Bool) : Bool :=
  carryingDebris && restrictedArea && (passes || stops)
def transitApplicationComplete (beforeTransport originTrafficPolice contract declaration : Bool) : Bool :=
  beforeTransport && originTrafficPolice && contract && declaration
theorem permit_documents_required (beforeTransport originTrafficPolice declaration : Bool) : transitApplicationComplete beforeTransport originTrafficPolice false declaration = false := by simp [transitApplicationComplete]
example : transitApplicationRequired true true false true = true := by decide
example : transitApplicationComplete true true true false = false := by decide
```

</details>

> 第三十二条　市、城区人民政府有关部门按照下列分工，对建筑垃圾处置行为实施监督管理：
> （一）市容环境卫生、城市管理执法、规划、建设、环境保护、自然资源、水利、林业等主管部门应当对被许可人从事建筑垃圾处置许可事项的活动进行监督检查；
> （二）道路运输管理部门应当对建筑垃圾运输企业或者个人的道路运输经营行为进行监督检查；
> （三）公安机关交通管理部门应当对建筑垃圾运输中的道路交通安全行为进行监督检查。

[第 32 条 · 运输监督分工 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输监督分工。区分许可事项经营监督、道路运输经营监督和道路交通安全监督 -/
inductive DebrisInspection where
  | licensedActivity | roadBusiness | roadSafety
inductive DebrisInspectionAuthorities where
  | listedSectorDepartments | roadTransportAdministration | policeTrafficAdministration
  deriving DecidableEq
def debrisInspectionAuthorities : DebrisInspection → DebrisInspectionAuthorities
  | .licensedActivity => .listedSectorDepartments
  | .roadBusiness => .roadTransportAdministration
  | .roadSafety => .policeTrafficAdministration
theorem distinct_transport_supervision : debrisInspectionAuthorities .roadBusiness ≠ debrisInspectionAuthorities .roadSafety := by decide
example : debrisInspectionAuthorities .licensedActivity = .listedSectorDepartments := by decide
example : debrisInspectionAuthorities .roadBusiness ≠ .policeTrafficAdministration := by decide
```

</details>

> 第四十条　违反本条例第十八条第一款第二项规定的，由公安机关交通管理部门给予警告，处每车次二百元罚款。

[第 40 条 · 警告与按车次罚款 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 警告与按车次罚款。对构成所援引违规的车次由公安机关交通管理部门给予警告并按车次罚款二百元 -/
def debrisTrafficSanction (violationTrips : Nat) : Bool × Nat :=
  (0 < violationTrips, violationTrips * 200)
theorem fine_increases_per_trip (trips : Nat) : (debrisTrafficSanction (trips + 1)).2 = (debrisTrafficSanction trips).2 + 200 := by simp [debrisTrafficSanction, Nat.add_mul]
example : debrisTrafficSanction 3 = (true, 600) := by decide
example : debrisTrafficSanction 0 = (false, 0) := by decide
```

</details>

> 第四十六条　本条例自2019年1月1日起施行。

[第 46 条 · 正文所载施行起日 · 查看 Lean 形式化](河池市城市建筑垃圾管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正文所载施行起日。以第四六条所载日期表示起日，题录另有施行日字段 -/
def debrisCommencedByText (date : Nat) : Bool := 20190101 ≤ date
theorem debris_original_commencement_boundary : debrisCommencedByText 20181231 = false ∧ debrisCommencedByText 20190101 = true := by decide
example : debrisCommencedByText 20190102 = true := by decide
example : debrisCommencedByText 20181230 = false := by decide
```

</details>

### [河池市民间传世铜鼓保护条例](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b)

索引公布日 2019-12-05，施行日 2020-01-01。

> 第十三条　民间传世铜鼓所有权人享有占有、使用、收益、处分等权利，但不得在使用时扰民、损害公民的合法权益和身心健康。

[第 13 条 · 列举的铜鼓所有权权能及使用限制 · 查看 Lean 形式化](河池市民间传世铜鼓保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举的铜鼓所有权权能及使用限制。所有权人享有占有、使用、收益、处分等权利，使用时不得扰民或损害公民的合法权益和身心健康。 -/
inductive ListedDrumRight where
  | possess | use | benefit | dispose

def meetsOwnershipRule (isOwner : Bool) (right : ListedDrumRight)
    (disturbsResidents harmsLawfulInterests harmsHealth : Bool) : Bool :=
  isOwner && (match right with
    | .use => !(disturbsResidents || harmsLawfulInterests || harmsHealth)
    | _ => true)

theorem disturbing_use_fails_ownership_rule :
    meetsOwnershipRule true .use true false false = false := by decide

example : meetsOwnershipRule true .use false false false = true := by decide
example : meetsOwnershipRule true .use false true false = false := by decide
example : meetsOwnershipRule true .dispose false false false = true := by decide
```

</details>

### [河池市秸秆露天焚烧管理和综合利用规定](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd)

索引公布日 2025-04-14，施行日 2025-06-01。

> 第十条　在禁烧区或者限烧区禁烧时段因病虫害秸秆需要焚烧的，由县（区）人民政府农业农村主管部门及时对病虫害秸秆进行检疫，确需露天焚烧的，由乡（镇）人民政府、街道办事处组织就地焚烧并报告生态环境主管部门。

[第 10 条 · 因病虫害秸秆确需露天焚烧时的报告条件 · 查看 Lean 形式化](河池市秸秆露天焚烧管理和综合利用规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 因病虫害秸秆确需露天焚烧时的报告条件。限于禁烧区或限烧区禁烧时段，确需焚烧并由乡镇政府或街道办组织就地焚烧时，应报告生态环境主管部门。 -/
def environmentalReportRequired
    (inProhibitedArea inRestrictedArea inProhibitedHours necessary locallyOrganized : Bool) : Bool :=
  (inProhibitedArea || (inRestrictedArea && inProhibitedHours)) && necessary && locallyOrganized

theorem report_required_during_restricted_hours :
    environmentalReportRequired false true true true true = true := by decide

example : environmentalReportRequired true false false true true = true := by decide
example : environmentalReportRequired false true false true true = false := by decide
example : environmentalReportRequired true false false false true = false := by decide
```

</details>

> 第十二条　市、县（区）人民政府农业农村、糖业等主管部门负责秸秆肥料化利用相关工作，根据不同类型秸秆的生物特性和当地实际情况，引导农业生产经营者将秸秆科学还田，推进秸秆还田方式的转变和农机农艺融合，提升秸秆还田效果。

[第 12 条 · 肥料化利用相关工作的列举主管部门 · 查看 Lean 形式化](河池市秸秆露天焚烧管理和综合利用规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 肥料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和糖业主管部门均承担相关工作。 -/
inductive FertilizerDepartment where
  | agriculture | sugarIndustry | other

def listedFertilizerResponsibility (municipalOrCountyDistrict : Bool)
    (department : FertilizerDepartment) : Bool :=
  municipalOrCountyDistrict && (match department with
    | .agriculture | .sugarIndustry => true
    | .other => false)

theorem fertilizer_responsibility_at_both_levels :
    listedFertilizerResponsibility true .agriculture = true ∧
    listedFertilizerResponsibility true .sugarIndustry = true := by decide

example : listedFertilizerResponsibility true .sugarIndustry = true := by decide
example : listedFertilizerResponsibility false .agriculture = false := by decide
```

</details>

> 第十三条　市、县（区）人民政府农业农村、糖业等主管部门负责秸秆饲料化利用相关工作，推广适宜的秸秆饲料化利用方式和技术，鼓励、支持秸秆饲料规模化生产，引导、鼓励畜禽养殖生产经营者采用秸秆饲料。

[第 13 条 · 饲料化利用相关工作的列举主管部门 · 查看 Lean 形式化](河池市秸秆露天焚烧管理和综合利用规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饲料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和糖业主管部门承担饲料化利用相关工作。 -/
inductive FeedAuthorityLevel where
  | city | countyDistrict | township

inductive FeedDepartment where
  | agriculture | sugarIndustry | other

def listedFeedResponsibility (level : FeedAuthorityLevel) (department : FeedDepartment) : Bool :=
  (match level with
  | .city | .countyDistrict => true
  | .township => false) &&
  (match department with
  | .agriculture | .sugarIndustry => true
  | .other => false)

theorem feed_responsibility_at_both_levels :
    listedFeedResponsibility .countyDistrict .sugarIndustry = true ∧
    listedFeedResponsibility .city .agriculture = true := by decide

example : listedFeedResponsibility .city .sugarIndustry = true := by decide
example : listedFeedResponsibility .township .sugarIndustry = false := by decide
```

</details>

> 第十六条　市、县（区）人民政府农业农村、林业等主管部门负责秸秆基料化利用相关工作，推动以秸秆为原料生产食用菌基质、栽培基质等基料化产业发展。

[第 16 条 · 基料化利用相关工作的列举主管部门 · 查看 Lean 形式化](河池市秸秆露天焚烧管理和综合利用规定.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基料化利用相关工作的列举主管部门。市、县（区）人民政府的农业农村和林业主管部门均负责基料化利用相关工作。 -/
inductive SubstrateDepartment where
  | agriculture | forestry | other

def listedSubstrateResponsibility (municipalOrCountyDistrict : Bool)
    (department : SubstrateDepartment) : Bool :=
  municipalOrCountyDistrict && (match department with
    | .agriculture | .forestry => true
    | .other => false)

theorem forestry_has_substrate_responsibility :
    listedSubstrateResponsibility true .forestry = true := by decide

example : listedSubstrateResponsibility true .agriculture = true := by decide
example : listedSubstrateResponsibility false .forestry = false := by decide
```

</details>

### [河池市立法条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2)

按索引 2026-04-02 公布版本，2026-04-02 施行。

> 第四十五条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 各部门、组织和公民提出的意见，由常务委员会法制工作机构研究处理。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](河池市立法条例.lean#L13)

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

> 第六十三条　常务委员会公报刊载的地方性法规文本为标准文本。

[第 63 条 · 地方性法规文本的标准文本识别 · 查看 Lean 形式化](河池市立法条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规文本的标准文本识别。常务委员会公报刊载的地方性法规文本为标准文本。 -/
def isStandardTextUnderArticle63
    (isLocalRegulationText publishedInStandingCommitteeGazette : Bool) : Bool :=
  isLocalRegulationText && publishedInStandingCommitteeGazette

theorem standingCommitteeGazetteConfersStandardStatus
    (isLocalRegulationText publishedInStandingCommitteeGazette : Bool) :
    isStandardTextUnderArticle63 isLocalRegulationText publishedInStandingCommitteeGazette = true ↔
      isLocalRegulationText = true ∧ publishedInStandingCommitteeGazette = true := by
  cases isLocalRegulationText <;> cases publishedInStandingCommitteeGazette <;>
    simp [isStandardTextUnderArticle63]

example : isStandardTextUnderArticle63 true true = true := by decide
example : isStandardTextUnderArticle63 true false = false := by decide
example : isStandardTextUnderArticle63 false true = false := by decide
```

</details>

### [河池市红色文化遗址保护条例](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec)

索引公布日 2022-12-12，施行日 2023-01-01。

> 第十二条　红色文化遗址实行原址保护原则。
> 项目建设单位在前期规划时应当避开红色文化遗址进行规划建设，确因公共利益需要进行项目建设，对红色文化遗址无法实施原址保护的，可以实施迁移异地保护，建设单位应当征求当地文化和旅游、退役军人事务、自然资源、住房城乡建设等部门意见，按遗址级别报同级人民政府批准。

[第 12 条 · 迁移异地保护的条件及程序 · 查看 Lean 形式化](河池市红色文化遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 迁移异地保护的条件及程序。确因公共利益需要建设且无法原址保护时，建设单位征求相关部门意见，并按遗址级别报同级政府批准。 -/
def relocationRequirementsMet
    (publicInterest impossibleInPlace departmentsConsulted sameLevelApproval : Bool) : Bool :=
  publicInterest && impossibleInPlace && departmentsConsulted && sameLevelApproval

theorem relocation_requires_same_level_approval (interest impossible consulted : Bool) :
    relocationRequirementsMet interest impossible consulted false = false := by
  simp [relocationRequirementsMet]

example : relocationRequirementsMet true true true true = true := by decide
example : relocationRequirementsMet true false true true = false := by decide
example : relocationRequirementsMet true true false true = false := by decide
```

</details>

### [河池市违法建设防控和查处条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14)

索引公布日 2025-06-13，施行日 2025-06-13。

> 第三条　本条例所称违法建设，是指违反国土空间规划或者城乡规划管理有关法律法规规定的下列情形：
> （一）未取得建设工程规划许可证或者乡村建设规划许可证进行建设的；
> （二）未按照建设工程规划许可证或者乡村建设规划许可证的内容进行建设的；
> （三）未经批准或者未按照批准内容进行临时建设的；
> （四）临时建筑物、构筑物超过批准期限不拆除的；
> （五）其他违反国土空间规划或者城乡规划管理规定的。
> 违法建筑物、构筑物持续存在的，属于违法建设。
> 依照建设规划管理规定无需取得相关许可证的建筑物、构筑物不属于违法建设。

[第 3 条 · 违法建设认定 · 查看 Lean 形式化](河池市违法建设防控和查处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设认定。合并规划许可、临时建设及其他违法情形；原文规定无需许可建筑物构筑物的排除项 -/
def unlawfulConstruction (exempt noPermit breachesPermit unauthorizedTemporary deviatesTemporary expiredNotRemoved otherViolation remainsUnlawful : Bool) : Bool :=
  !exempt && (noPermit || breachesPermit || unauthorizedTemporary || deviatesTemporary ||
    expiredNotRemoved || otherViolation || remainsUnlawful)
theorem statutory_permit_exception_excludes_illegality (a b c d e f g : Bool) : unlawfulConstruction true a b c d e f g = false := by rfl
example : unlawfulConstruction false false false false false true false false = true := by decide
example : unlawfulConstruction true true false false false false false false = false := by decide
```

</details>

> 第四条　依法拆除违法建设的建筑物、构筑物，不予补偿。

[第 4 条 · 补偿排除 · 查看 Lean 形式化](河池市违法建设防控和查处条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补偿排除。依法拆除违法建筑物构筑物时适用本条不予补偿规定 -/
def demolitionCompensationBar (lawfullyDemolished unlawfulStructure : Bool) : Bool :=
  lawfullyDemolished && unlawfulStructure
theorem compensation_bar_needs_both_conditions (x y : Bool) : demolitionCompensationBar x y = true ↔ x = true ∧ y = true := by simp [demolitionCompensationBar]
example : demolitionCompensationBar true true = true := by decide
example : demolitionCompensationBar false true = false := by decide
```

</details>

> 第十五条　相关政府部门应当履行下列违法建设防控和查处职责：
> （一）城乡规划、建设行政主管部门对建筑物、构筑物是否在城乡规划区范围内、是否取得建设工程规划许可证或者是否按照建设工程规划许可证实施建设进行核实；
> （二）建设行政主管部门对未取得建设工程规划许可证的建设项目不得核发施工许可证，对违法建设不得进行建设工程竣工验收备案；
> （三）城市管理主管部门依据职权，对市、县（区）城镇规划区内的违法建设进行防控和查处；
> （四）水行政主管部门依据职权，查处在河道管理范围内建设妨碍行洪的建筑物、构筑物；
> （五）市场监督管理、工信、公安、自然资源、生态环境、应急、人防、气象、文化广电体育和旅游等行政主管部门，发现申请人注册的住所和经营场所属于违法建设的，不得核发有关证照；
> （六）发展改革、教育、水利、农业农村、卫生健康、林业、交通运输等行政主管部门在审批建设项目专项扶持资金时，发现项目建设所在地地块未取得城乡规划许可的，不得批准核发扶持资金；
> （七）不动产登记行政主管部门不得为违法建设办理不动产所有权初始登记、变更登记、转移登记及抵押登记等各类不动产登记；
> （八）公安机关依照法定职责协助查处违法建设，及时制止以暴力、威胁或者其他方法阻碍执行公务的违法犯罪行为，必要时依法实行交通管制、现场管制。对破坏治安秩序、阻碍执行公务的违法行为人，依照《中华人民共和国治安管理处罚法》的规定实施处罚；构成犯罪的依法追究刑事责任。
> 相关政府部门在履行职责过程中，发现违法建设的，应当立即通报城市管理主管部门。城市管理主管部门需要查阅或调取与违法建设查处工作有关材料、档案的，相关部门应当配合并及时提供相关材料。

[第 15 条 · 建设许可、登记与通报 · 查看 Lean 形式化](河池市违法建设防控和查处条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设许可、登记与通报。建主管部门对未取得规划许可证的项目不得核发施工许可证，对违法建设不得竣工验收备案；有关部门发现违法建设立即通报城市管理主管部门，不动产登记部门不得为违法建设办理登记 -/
structure ConstructionAdministrativeDuties where
  constructionPermitBar : Bool
  completionFilingBar : Bool
  propertyRegistrationBar : Bool
  notifyCityManagementImmediately : Bool
  deriving DecidableEq
def constructionAdministrativeDuties (hasPlanningPermit unlawful discovered : Bool) :
    ConstructionAdministrativeDuties :=
  ⟨!hasPlanningPermit, unlawful, unlawful, unlawful && discovered⟩
theorem discovery_requires_notice_and_registration_bar (permit : Bool) :
    (constructionAdministrativeDuties permit true true).notifyCityManagementImmediately = true ∧
    (constructionAdministrativeDuties permit true true).propertyRegistrationBar = true := by
  exact ⟨rfl, rfl⟩
example : constructionAdministrativeDuties false false false = ⟨true, false, false, false⟩ := by decide
example : constructionAdministrativeDuties true true false = ⟨false, true, true, false⟩ := by decide
```

</details>

> 第二十条　对正在进行的违法建设，违法建设处置部门或者乡（镇）人民政府应当责令违法建设当事人立即停止建设、限期自行拆除，当事人拒不停止建设或逾期不拆除的，违法建设处置部门或者乡（镇）人民政府可以采取查封违法建设施工现场、强制拆除等强制措施。

[第 20 条 · 责令停止及行政措施的条件 · 查看 Lean 形式化](河池市违法建设防控和查处条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止及行政措施的条件。正在进行的违法建设触发责令停止并限期自拆，拒不停建或逾期不拆时主管机关可以采取法定措施 -/
def ongoingConstructionResponse (ongoingUnlawful refusesToStop overdueNotRemoved : Bool) : Bool × Bool :=
  (ongoingUnlawful, ongoingUnlawful && (refusesToStop || overdueNotRemoved))
theorem either_disobedience_triggers_follow_up : ongoingConstructionResponse true true false = (true, true) ∧ ongoingConstructionResponse true false true = (true, true) := by decide
example : ongoingConstructionResponse true false false = (true, false) := by decide
example : ongoingConstructionResponse false true true ≠ (false, true) := by decide
```

</details>

> 第三十六条　本条例自2021年1月1日起施行。

[第 36 条 · 正文所载施行起日 · 查看 Lean 形式化](河池市违法建设防控和查处条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 正文所载施行起日。以第三十六条所载日期表示起日，题录另有施行日字段 -/
def constructionCommencedByText (date : Nat) : Bool := 20210101 ≤ date
theorem construction_original_commencement_boundary : constructionCommencedByText 20201231 = false ∧ constructionCommencedByText 20210101 = true := by decide
example : constructionCommencedByText 20210102 = true := by decide
example : constructionCommencedByText 20201230 = false := by decide
```

</details>

### [河池市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10)

索引公布日 2025-06-13，施行日 2025-06-13。

> 第三条　本条例所称的非物质文化遗产，是指河池各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
> （一）刘三姐歌谣、密洛陀、仫佬族古歌、莫一大王、谈崖等传统口头文学以及作为其载体的语言；
> （二）山歌、天峨壮族八仙、宜州渔鼓、宜州彩调等传统音乐、戏剧、曲艺；
> （三）铜鼓舞、壮族舂榔舞、壮族打扁担、瑶族猴鼓舞、壮族板鞋舞等传统舞蹈；
> （四）毛南族花竹帽编织工艺、瑶族服饰等民族服饰制作技艺、贡川纱纸制作工艺、壮族铜鼓铸造技艺、特色饮食烹饪等传统技艺；
> （五）民间传统医药、医技；
> （六）壮族蚂节、壮族铜鼓习俗、仫佬族依饭节、毛南族肥套、瑶族祝著节、毛南族分龙节和民族婚庆等民俗；
> （七）仫佬族舞草龙、瑶族射弩、白裤瑶打陀螺等传统体育、游艺与杂技；
> （八）其他非物质文化遗产。

[第 3 条 · 传统表现及相关实物场所 · 查看 Lean 形式化](河池市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统表现及相关实物场所。河池各族人民世代相传并视为文化遗产组成部分的传统文化表现及相关实物和场所 -/
inductive HeritageRelation where
  | expression | relatedObject | relatedSite | unrelated
def heritageScope (locallyTransmitted recognized : Bool) (kind : HeritageRelation) : Bool :=
  locallyTransmitted && recognized &&
    (match kind with | .unrelated => false | _ => true)
theorem related_objects_and_places_are_included : heritageScope true true .relatedObject = true ∧ heritageScope true true .relatedSite = true := by decide
example : heritageScope true true .expression = true := by decide
example : heritageScope false true .relatedSite = false := by decide
```

</details>

> 第四条　非物质文化遗产保护工作贯彻保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与、属地管理和分级管理相结合的原则。

[第 4 条 · 保护方针及管理原则 · 查看 Lean 形式化](河池市非物质文化遗产保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护方针及管理原则。分别列出保护为主、抢救第一、合理利用、传承发展和政府主导、社会参与、属地管理结合分级管理 -/
inductive HeritagePolicy where
  | protectionPriority | rescueFirst | reasonableUse | transmissionAndDevelopment
  deriving DecidableEq
def heritagePolicies : List HeritagePolicy :=
  [.protectionPriority, .rescueFirst, .reasonableUse, .transmissionAndDevelopment]
def heritageAdministration (governmentLed publicParticipation territorial tiered : Bool) : Bool :=
  governmentLed && publicParticipation && territorial && tiered
theorem rescue_policy_and_management_combination : HeritagePolicy.rescueFirst ∈ heritagePolicies ∧ heritageAdministration true true true false = false := by decide
example : heritageAdministration true true true true = true := by decide
example : heritageAdministration true true false true = false := by decide
```

</details>

> 第二十六条　违反本条例第十九条第三款、第二十二条规定，损害他人民事权益的，依法承担民事责任；违反治安管理行为的，由公安机关依法给予处罚。

[第 26 条 · 民事责任和治安处罚 · 查看 Lean 形式化](河池市非物质文化遗产保护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事责任和治安处罚。违反所援引条款且损害他人民事权益时依法承担民事责任；违反治安管理时由公安机关处罚 -/
def heritageConsequences (citedViolation civilHarm publicOrderViolation : Bool) : Bool × Bool :=
  (citedViolation && civilHarm, publicOrderViolation)
theorem civil_and_public_order_consequences_are_independent : heritageConsequences true true false = (true, false) ∧ heritageConsequences false true true = (false, true) := by decide
example : heritageConsequences true true true = (true, true) := by decide
example : heritageConsequences true false false = (false, false) := by decide
```

</details>

### [河池市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08)

索引公布日 2026-06-06。

> 第二十二条　本条例自2026年7月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [河池市城市养犬管理条例](原文/河池市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c75f25b00af) | 18 | [1](河池市城市养犬管理条例.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L12) · [3](河池市城市养犬管理条例.lean#L25) · [4](河池市城市养犬管理条例.lean#L44) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 日数余量](条文补录001.lean#L14) · [第 7 条 · 期限余量](数值规则.lean#L11) · [第 8 条 · 日数余量](条文补录001.lean#L32) · [第 9 条 · 登记备案要求](条文补录2401.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L14) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 12 条 · 立即办理](条文补录1201.lean#L13) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 责任转致核对](条文补录3301.lean#L26) · [第 16 条 · 任一情形](条文补录001.lean#L48) · [第 17 条 · 任一情形](条文补录001.lean#L65) · [第 18 条 · 何时开始施行](条文补录001.lean#L81) |
| [河池市城市建筑垃圾管理条例](原文/河池市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](河池市城市建筑垃圾管理条例.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L42) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [5](河池市城市建筑垃圾管理条例.lean#L28) · [第 6 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 8 条 · 工作日数余量](条文补录001.lean#L270) · [第 9 条 · 分句条件义务](条文补录601.lean#L92) · [第 10 条 · 条件禁止](条文补录401.lean#L28) · [11](河池市城市建筑垃圾管理条例.lean#L39) · [第 12 条 · 分项义务](条文补录301.lean#L54) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [第 14 条 · 分句条件义务](条文补录601.lean#L105) · [15](河池市城市建筑垃圾管理条例.lean#L53) · [第 16 条 · 期限余量](数值规则.lean#L39) · [17](河池市城市建筑垃圾管理条例.lean#L76) · [第 18 条 · 分项义务](条文补录301.lean#L74) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 义务](行为规范001.lean#L46) · [第 21 条 · 义务限定核对·用途限定](条文补录10001.lean#L12) · [第 22 条 · 社会公开](条文补录1201.lean#L39) · [第 23 条 · 工作日数余量](条文补录001.lean#L284) · [第 24 条 · 工作日数余量](条文补录001.lean#L298) · [第 25 条 · 分项义务](条文补录301.lean#L93) · [第 26 条 · 提前量](条文补录101.lean#L35) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 禁止](行为规范001.lean#L50) · [32](河池市城市建筑垃圾管理条例.lean#L89) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 34 条 · 义务](行为规范001.lean#L54) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [第 36 条 · 罚款区间](条文补录001.lean#L312) · [第 37 条 · 罚款区间](条文补录001.lean#L325) · [第 38 条 · 罚款区间](条文补录001.lean#L338) · [第 39 条 · 罚款区间](条文补录001.lean#L352) · [40](河池市城市建筑垃圾管理条例.lean#L110) · [第 41 条 · 罚款区间](条文补录001.lean#L369) · [第 42 条 · 罚款区间](条文补录001.lean#L382) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 45 条 · 可选参照与事项核对](条文补录8501.lean#L11) · [46](河池市城市建筑垃圾管理条例.lean#L121) |
| [河池市民间传世铜鼓保护条例](原文/河池市民间传世铜鼓保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 职责分工事项](条文补录801.lean#L56) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L43) · [第 10 条 · 制定编制主体](条文补录2201.lean#L25) · [第 11 条 · 明示途径核对](条文补录2701.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L68) · [13](河池市民间传世铜鼓保护条例.lean#L11) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L72) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 18 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 清单义务适用](条文补录2001.lean#L13) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 层级履行核对](条文补录4701.lean#L58) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 29 条 · 鼓励事项](条文补录1501.lean#L68) · [第 30 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 31 条 · 层级履行核对](条文补录4701.lean#L88) · [第 32 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 34 条 · 层级履行核对](条文补录4701.lean#L103) · [第 35 条 · 法律法规转致](条文补录1001.lean#L52) · [第 36 条 · 追责前提及认定核对](条文补录14401.lean#L11) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 罚款区间](数值规则.lean#L70) · [第 39 条 · 同版引条前件](条文补录10201.lean#L12) · [第 40 条 · 责令事项核对](条文补录2601.lean#L12) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 42 条 · 何时开始施行](条文补录001.lean#L487) |
| [河池市秸秆露天焚烧管理和综合利用规定](原文/河池市秸秆露天焚烧管理和综合利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L174) · [第 3 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 鼓励事项](条文补录1501.lean#L96) · [第 6 条 · 办理程度核对](条文补录2501.lean#L39) · [第 7 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 8 条 · 普遍禁止](条文补录701.lean#L79) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [10](河池市秸秆露天焚烧管理和综合利用规定.lean#L11) · [第 11 条 · 并列三项任务](条文补录1101.lean#L39) · [12](河池市秸秆露天焚烧管理和综合利用规定.lean#L27) · [13](河池市秸秆露天焚烧管理和综合利用规定.lean#L48) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 层级职责核对](条文补录4701.lean#L118) · [16](河池市秸秆露天焚烧管理和综合利用规定.lean#L74) · [第 17 条 · 并列四项任务](条文补录1101.lean#L52) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 19 条 · 何时开始施行](条文补录001.lean#L500) |
| [河池市立法条例](原文/河池市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 义务](行为规范001.lean#L79) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 6 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 条件义务](条文补录401.lean#L67) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 义务](行为规范001.lean#L83) · [第 12 条 · 义务](行为规范001.lean#L87) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 15 条 · 组织职责核对](条文补录2801.lean#L26) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 17 条 · 条件许可行为](条文补录901.lean#L38) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 19 条 · 行动时效性核对](条文补录2501.lean#L65) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 24 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 25 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 26 条 · 派员职责核对](条文补录2801.lean#L39) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 30 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 32 条 · 过半数](条文补录101.lean#L64) · [第 33 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L80) · [第 36 条 · 日数余量](条文补录001.lean#L513) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 40 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 42 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 43 条 · 条件义务](条文补录401.lean#L93) · [第 44 条 · 报告报送要求](条文补录2401.lean#L24) · [45](河池市立法条例.lean#L13) · [第 46 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 47 条 · 并列行为核对](条文补录2301.lean#L26) · [第 48 条 · 决定审批主体](条文补录2201.lean#L38) · [第 49 条 · 报告报送要求](条文补录2401.lean#L37) · [第 50 条 · 过半数](条文补录101.lean#L77) · [第 51 条 · 可选办理方式](条文补录3101.lean#L82) · [第 52 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 53 条 · 可选决策程序](条文补录3101.lean#L96) · [第 54 条 · 日数余量](条文补录001.lean#L527) · [第 55 条 · 条件义务](条文补录401.lean#L106) · [第 56 条 · 日数余量](条文补录001.lean#L541) · [第 57 条 · 择一事由和适用性核对](条文补录7901.lean#L29) · [第 58 条 · 限定方式与选择办理](条文补录13801.lean#L28) · [第 59 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 60 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 61 条 · 日数余量](条文补录001.lean#L555) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [63](河池市立法条例.lean#L44) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 65 条 · 直接负责事项](条文补录801.lean#L86) · [第 66 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 67 条 · 日数余量](条文补录001.lean#L569) · [第 68 条 · 可选组织及规划](条文补录3101.lean#L110) · [第 69 条 · 义务](行为规范001.lean#L95) · [第 70 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 71 条 · 所据情况和办理记录](条文补录10901.lean#L63) · [第 72 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 73 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 74 条 · 加强工作](条文补录1701.lean#L38) · [第 75 条 · 何时开始施行](条文补录14201.lean#L42) |
| [河池市红色文化遗址保护条例](原文/河池市红色文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L192) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L102) · [第 8 条 · 义务](行为规范001.lean#L106) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 10 条 · 分项义务](条文补录301.lean#L215) · [第 11 条 · 并列行为核对](条文补录2301.lean#L40) · [12](河池市红色文化遗址保护条例.lean#L11) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L582) · [第 18 条 · 法律法规转致](条文补录1001.lean#L78) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 20 条 · 罚款区间](数值规则.lean#L83) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 22 条 · 何时开始施行](条文补录001.lean#L604) |
| [河池市违法建设防控和查处条例](原文/河池市违法建设防控和查处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01dfc5d2f14) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](河池市违法建设防控和查处条例.lean#L11) · [4](河池市违法建设防控和查处条例.lean#L30) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 8 条 · 并列义务](条文补录401.lean#L119) · [第 9 条 · 办理程度核对](条文补录2501.lean#L78) · [第 10 条 · 加强工作](条文补录1701.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L113) · [第 12 条 · 推进职责核对](条文补录2801.lean#L65) · [第 13 条 · 义务](行为规范001.lean#L117) · [第 14 条 · 工作日数余量](条文补录001.lean#L617) · [15](河池市违法建设防控和查处条例.lean#L41) · [第 16 条 · 条件禁止](条文补录401.lean#L132) · [第 17 条 · 禁止](行为规范001.lean#L121) · [第 18 条 · 工作日数余量](条文补录001.lean#L630) · [第 19 条 · 工作日数余量](条文补录001.lean#L643) · [20](河池市违法建设防控和查处条例.lean#L71) · [第 21 条 · 任一情形](条文补录001.lean#L658) · [第 22 条 · 任一情形](条文补录001.lean#L674) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 24 条 · 分句条件义务](条文补录601.lean#L157) · [第 25 条 · 阶段义务](条文补录501.lean#L15) · [第 26 条 · 登记备案要求](条文补录2401.lean#L50) · [第 27 条 · 备选经办方的同案记录](条文补录12401.lean#L12) · [第 28 条 · 触发事实下的可选路径记录](条文补录12301.lean#L47) · [第 29 条 · 分句条件义务](条文补录601.lean#L170) · [第 30 条 · 制定编制主体](条文补录2201.lean#L51) · [第 31 条 · 法律法规转致](条文补录1001.lean#L117) · [第 32 条 · 分句条件义务](条文补录601.lean#L183) · [第 33 条 · 罚款区间](数值规则.lean#L99) · [第 34 条 · 罚款区间](条文补录001.lean#L692) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [36](河池市违法建设防控和查处条例.lean#L82) |
| [河池市非物质文化遗产保护条例](原文/河池市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](河池市非物质文化遗产保护条例.lean#L11) · [4](河池市非物质文化遗产保护条例.lean#L33) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 分项义务](条文补录301.lean#L234) · [第 7 条 · 直接负责事项](条文补录801.lean#L116) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 11 条 · 全部条件](条文补录001.lean#L705) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 组织实施主体](条文补录2201.lean#L64) · [第 15 条 · 并列义务](条文补录401.lean#L145) · [第 16 条 · 鼓励事项](条文补录1501.lean#L110) · [第 17 条 · 分句条件义务](条文补录601.lean#L196) · [第 18 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 20 条 · 结合情形核对](条文补录2701.lean#L25) · [第 21 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 22 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 23 条 · 权利行使对象核对](条文补录2901.lean#L40) · [第 24 条 · 法律法规转致](条文补录1001.lean#L143) · [第 25 条 · 任一情形](条文补录001.lean#L724) · [26](河池市非物质文化遗产保护条例.lean#L49) · [第 27 条 · 何时开始施行](条文补录14201.lean#L59) |
| [河池市城市市容和环境卫生管理条例](原文/河池市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L19) · [第 7 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 8 条 · 义务与禁止](条文补录601.lean#L27) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L40) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 15 条 · 禁止](行为规范001.lean#L23) · [第 16 条 · 标准规范核对](条文补录1401.lean#L13) · [第 17 条 · 两项禁止](条文补录601.lean#L53) · [第 18 条 · 普遍禁止](条文补录701.lean#L14) · [第 19 条 · 标准规范核对](条文补录1401.lean#L26) · [第 20 条 · 两项禁止](条文补录601.lean#L66) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 22 条 · 义务](行为规范001.lean#L27) · [第 23 条 · 义务](行为规范001.lean#L31) · [第 24 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L35) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L15) · [第 28 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 29 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 并列三项任务](条文补录1101.lean#L13) · [第 32 条 · 分项义务](条文补录301.lean#L33) · [第 33 条 · 禁止行为](条文补录001.lean#L94) · [第 34 条 · 责任转致核对](条文补录3301.lean#L40) · [第 35 条 · 罚款区间](条文补录001.lean#L112) · [第 36 条 · 罚款区间](条文补录001.lean#L127) · [第 37 条 · 罚款区间](条文补录001.lean#L140) · [第 38 条 · 罚款区间](条文补录001.lean#L153) · [第 39 条 · 罚款上限](条文补录101.lean#L13) · [第 40 条 · 罚款区间](条文补录001.lean#L166) · [第 41 条 · 罚款上限](条文补录101.lean#L24) · [第 42 条 · 罚款区间](条文补录001.lean#L179) · [第 43 条 · 罚款区间](条文补录001.lean#L192) · [第 44 条 · 罚款区间](数值规则.lean#L26) · [第 45 条 · 罚款区间](条文补录001.lean#L205) · [第 46 条 · 罚款区间](条文补录001.lean#L218) · [第 47 条 · 罚款区间](条文补录001.lean#L231) · [第 48 条 · 罚款区间](条文补录001.lean#L244) · [第 49 条 · 罚款区间](条文补录001.lean#L257) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 51 条 · 何时开始施行](条文补录14201.lean#L14) |
| [河池市天然优质饮用水资源保护条例](原文/河池市天然优质饮用水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 条件义务](条文补录401.lean#L54) · [第 9 条 · 可选办理方式](条文补录3101.lean#L12) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 12 条 · 禁止行为](条文补录001.lean#L395) · [第 13 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 14 条 · 并列原则核对](条文补录1401.lean#L39) · [第 15 条 · 加强工作](条文补录1701.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L61) · [第 17 条 · 责任转致核对](条文补录3301.lean#L54) · [第 18 条 · 罚款区间](条文补录001.lean#L413) · [第 19 条 · 罚款区间](条文补录001.lean#L426) · [第 20 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 21 条 · 罚款区间](数值规则.lean#L57) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 何时开始施行](条文补录14201.lean#L28) |
| [河池市文明行为促进规定](原文/河池市文明行为促进规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L116) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 办理程度核对](条文补录2501.lean#L26) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 分句条件义务](条文补录601.lean#L118) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 9 条 · 何时开始施行](条文补录001.lean#L440) |
| [河池市机动车停车条例](原文/河池市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 8 条 · 分项义务](条文补录301.lean#L132) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 10 条 · 普遍禁止](条文补录701.lean#L66) · [第 11 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 12 条 · 任一情形](条文补录001.lean#L453) · [第 13 条 · 制定文件](条文补录1601.lean#L64) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 16 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 17 条 · 分项义务](条文补录301.lean#L152) · [第 18 条 · 数量上限](条文补录101.lean#L46) · [第 19 条 · 主体权利行使](条文补录901.lean#L25) · [第 20 条 · 责任转致核对](条文补录3301.lean#L82) · [第 21 条 · 罚款区间](条文补录001.lean#L470) · [22](施行日期.lean#L1) |

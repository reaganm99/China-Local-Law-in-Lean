# 安顺市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 512 / 512 个可计条号，其中 501 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [安顺市一流旅游城市建设促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469)

索引公布日 2025-08-14，施行日 2025-09-01。

> 第十条　市人民政府应当推动重点旅游资源整合，优化旅游空间布局，打造特色旅游带：
> （一）以黄果树旅游景区为重点，龙宫、格凸河、花江大峡谷风景名胜区等为依托的喀斯特风光旅游带；
> （二）以屯堡文化为代表，以民族文化、非物质文化遗产、古人类文化遗址等为依托的地方特色文化体验旅游带；
> （三）以王若飞故居、弄染结盟遗址、杨武红军桥、红三军团渡江作战旧址、三线建设工业遗产等为依托的红色文化旅游带；
> （四）以21℃城市气候、安顺美食为依托的避暑康养旅居带；
> （五）以特色小镇、传统村落、民族村寨、特色民俗、现代农业、古茶树等资源为依托的乡村旅游带；
> （六）其他具有安顺特色的文旅体新型旅游带。

[第 10 条 · 重点旅游资源整合 · 查看 Lean 形式化](安顺市一流旅游城市建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点旅游资源整合。市政府推动重点资源整合、优化空间布局，打造喀斯特风光、地方文化体验、红色文化、避暑康养、乡村等各类旅游带。 -/
def article10 (cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt : Bool) : Bool :=
  cityGovernment && resourceIntegration && spatialOptimization && karstBelt && culturalBelt && redCultureBelt && summerWellnessBelt && ruralBelt

theorem cityTourismPlanIncludesRuralBelt (cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt : Bool)
    (h : article10 cityGovernment resourceIntegration spatialOptimization karstBelt culturalBelt redCultureBelt summerWellnessBelt ruralBelt = true) : ruralBelt = true := by
  simp [article10, Bool.and_eq_true] at h
  exact h.2

example : article10 true true true true true true true true = true := by decide
example : article10 true true true true true true true false = false := by decide
```

</details>

### [安顺市亚鲁王非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第四条　亚鲁王非物质文化遗产保护和传承工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、社会参与的原则，体现铸牢中华民族共同体意识和促进民族团结进步的要求，注重真实性和整体性。

[第 4 条 · 保护传承方针 · 查看 Lean 形式化](安顺市亚鲁王非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护传承方针。保护优先与抢救优先、合理利用、传承发展并行，政府主导并吸纳社会参与，体现共同体和民族团结要求，注重真实性与整体性。 -/
def article4 (protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity : Bool) : Bool :=
  protection && rescue && properUse && transmission && governmentLead && participation && communityConsciousness && ethnicUnity && authenticity && integrity

theorem heritagePolicyRequiresIntegrity (protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity : Bool)
    (h : article4 protection rescue properUse transmission governmentLead participation communityConsciousness ethnicUnity authenticity integrity = true) : integrity = true := by
  simp [article4, Bool.and_eq_true] at h
  exact h.2

example : article4 true true true true true true true true true true = true := by decide
example : article4 true true true true true true true true true false = false := by decide
```

</details>

> 第二十六条　县级以上人民政府有关部门对属于亚鲁王非物质文化遗产的古旧建（构）筑物、遗迹、遗址、山体等实物和场所，在不改变其原有风貌、文化内涵的前提下，可以创造条件向公众开放。

[第 26 条 · 遗产实物和场所开放 · 查看 Lean 形式化](安顺市亚鲁王非物质文化遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 遗产实物和场所开放。县级以上政府有关部门在维持所属遗产实物和场所的原有风貌及文化内涵时，可以创造条件开放。 -/
def article26 (competentDepartment heritageProperty originalAppearance culturalMeaning : Bool) : Bool :=
  competentDepartment && heritageProperty && originalAppearance && culturalMeaning

theorem publicOpeningPreservesCulturalMeaning (competentDepartment heritageProperty originalAppearance culturalMeaning : Bool)
    (h : article26 competentDepartment heritageProperty originalAppearance culturalMeaning = true) : culturalMeaning = true := by
  simp [article26, Bool.and_eq_true] at h
  exact h.2

example : article26 true true true true = true := by decide
example : article26 true true true false = false := by decide
```

</details>

> 第二十八条　鼓励、支持与亚鲁王非物质文化遗产有关的故事、史诗、音乐、舞蹈、工艺美术、体育、游艺、绘画等进入中小学校园。

[第 28 条 · 校园传承 · 查看 Lean 形式化](安顺市亚鲁王非物质文化遗产保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园传承。在中小学校园内引入与亚鲁王非遗有关的故事、史诗、音乐等，属于鼓励支持的事项。 -/
def article28 (relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus : Bool) : Bool :=
  relatedHeritage && activityOfCoveredKind && primaryOrSecondarySchoolCampus

theorem schoolTransmissionRequiresCampus (relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus : Bool)
    (h : article28 relatedHeritage activityOfCoveredKind primaryOrSecondarySchoolCampus = true) : primaryOrSecondarySchoolCampus = true := by
  simp [article28, Bool.and_eq_true] at h
  exact h.2

example : article28 true true true = true := by decide
example : article28 true true false = false := by decide
```

</details>

> 第三十四条　县级以上人民政府非物质文化遗产主管部门和有关部门及其工作人员在亚鲁王非物质文化遗产保护传承工作中，违反本条例规定，滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，依法给予处分。

[第 34 条 · 行政处分 · 查看 Lean 形式化](安顺市亚鲁王非物质文化遗产保护条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处分。有关主管等部门及其工作人员违法履行保护传承职责并有法定失职行为，尚不构成犯罪的，依法处分。 -/
def article34 (coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal : Bool) : Bool :=
  coveredDepartmentOrStaff && protectionOrTransmissionWork && violatesRegulation && coveredAbuseOrNeglect && noncriminal

theorem heritageDisciplineRequiresNoncriminalConduct (coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal : Bool)
    (h : article34 coveredDepartmentOrStaff protectionOrTransmissionWork violatesRegulation coveredAbuseOrNeglect noncriminal = true) : noncriminal = true := by
  simp [article34, Bool.and_eq_true] at h
  exact h.2

example : article34 true true true true true = true := by decide
example : article34 true true true true false = false := by decide
```

</details>

> 第四十一条　本条例自2019年1月1日起施行。

[第 41 条 · 原条文施行日期 · 查看 Lean 形式化](安顺市亚鲁王非物质文化遗产保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原条文施行日期。用年月日整数编码核对原文起点。 -/
def article41 (date : Nat) : Bool := 20190101 ≤ date

theorem effectiveOnOriginalStart : article41 20190101 = true := by decide

example : article41 20190101 = true := by decide
example : article41 20181231 = false := by decide
```

</details>

### [安顺市农村公路条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154)

索引公布日 2023-10-16，施行日 2024-01-01。

> 第五条　市人民政府交通运输主管部门主管全市农村公路工作，其所属农村公路管理机构具体负责农村公路建设、养护的行业管理和业务指导。
> 县级人民政府交通运输主管部门主管本辖区农村公路工作，其所属农村公路管理机构具体负责县道建设、管理、养护工作，指导乡镇人民政府、街道办事处做好乡道、村道、组道的建设、管理、养护工作。
> 县级以上人民政府发展和改革、财政、公安、农业农村等部门，按照职责分工，做好农村公路相关工作。

[第 5 条 · 县级农村公路管理机构职责 · 查看 Lean 形式化](安顺市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级农村公路管理机构职责。县级农村公路管理机构具体负责县道建设、管理、养护，并指导乡镇、街道完成乡道、村道、组道的建设、管理、养护。 -/
def article5 (countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict : Bool) : Bool :=
  countyRoadConstruction && countyRoadManagement && countyRoadMaintenance && guidanceForTownshipAndSubdistrict

theorem countyRoadAgencyProvidesGuidance (countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict : Bool)
    (h : article5 countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict = true) : guidanceForTownshipAndSubdistrict = true := by
  simp [article5, Bool.and_eq_true] at h
  exact h.2

example : article5 true true true true = true := by decide
example : article5 true true true false = false := by decide
```

</details>

> 第二十五条　农村公路管理机构按照农村公路养护责任清单组织编制养护计划，报本级交通运输主管部门批准实施。

[第 25 条 · 农村公路养护计划 · 查看 Lean 形式化](安顺市农村公路条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路养护计划。管理机构依据养护责任清单编制计划，并报本级交通运输主管部门批准实施。 -/
def article25 (preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority : Bool) : Bool :=
  preparedByManagementAgency && basedOnResponsibilityList && approvedBySameLevelTransportAuthority

theorem maintenancePlanRequiresApproval (preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority : Bool)
    (h : article25 preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority = true) : approvedBySameLevelTransportAuthority = true := by
  simp [article25, Bool.and_eq_true] at h
  exact h.2

example : article25 true true true = true := by decide
example : article25 true true false = false := by decide
```

</details>

> 第二十七条　农村公路应当按照国家和省的有关技术规范、操作规程进行养护，保持路基、边坡稳定，边沟、涵洞畅通，路面构造物及附属设施完好。

[第 27 条 · 农村公路养护结果 · 查看 Lean 形式化](安顺市农村公路条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路养护结果。按有关规范养护后应保持路基和边坡稳定、排水设施通畅，以及路面构造物和附属设施完好。 -/
def article27 (stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities : Bool) : Bool :=
  stableRoadbed && stableSlopes && clearSideDitches && clearCulverts && intactRoadwayStructures && intactAncillaryFacilities

theorem maintenancePreservesAncillaryFacilities (stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities : Bool)
    (h : article27 stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities = true) : intactAncillaryFacilities = true := by
  simp [article27, Bool.and_eq_true] at h
  exact h.2

example : article27 true true true true true true = true := by decide
example : article27 true true true true true false = false := by decide
```

</details>

> 第三十二条　客运、货运经营者应当落实安全主体责任，加强车辆动态监管，确保车辆技术状况良好，组织司乘人员开展教育培训，保障运营安全。
> 交通运输、公安、应急管理等相关部门应当按照职责分工对农村公路运营进行安全监管。

[第 32 条 · 农村公路运营管理义务 · 查看 Lean 形式化](安顺市农村公路条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路运营管理义务。客货运经营者落实主体责任，履行车辆动态监管、车况保障和司乘培训义务，有关部门依法按职责分工监管。 -/
def article32 (operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining : Bool) : Bool :=
  operatorAccountability && fleetMonitoring && goodVehicleCondition && driverAndCrewTraining

theorem carrierDutiesRequireStaffTraining (operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining : Bool)
    (h : article32 operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining = true) : driverAndCrewTraining = true := by
  simp [article32, Bool.and_eq_true] at h
  exact h.2

example : article32 true true true true = true := by decide
example : article32 true true true false = false := by decide
```

</details>

> 第四十一条　国家机关及其工作人员在农村公路管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。

[第 41 条 · 农村公路管理处分 · 查看 Lean 形式化](安顺市农村公路条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路管理处分。管理中的国家机关及其工作人员有失职、滥权或徇私等行为且尚不构成犯罪时，对直接负责主管人员和其他直接责任人依法处分。 -/
def article41 (publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible : Bool) : Bool :=
  publicAgencyMisconduct && roadManagement && coveredMisconduct && noncriminal && directlyResponsible

theorem roadDisciplineRequiresDirectResponsibility (publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible : Bool)
    (h : article41 publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible = true) : directlyResponsible = true := by
  simp [article41, Bool.and_eq_true] at h
  exact h.2

example : article41 true true true true true = true := by decide
example : article41 true true true true false = false := by decide
```

</details>

### [安顺市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036)

按索引 2024-03-28 公布版本，2024-04-01 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](安顺市地方立法条例.lean#L13)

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

### [安顺市城市节约用水条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff)

索引公布日 2022-10-27，施行日 2023-01-01。

> 第三十三条　县级以上人民政府水行政主管部门或者其他有关主管部门及其工作人员在节约用水工作中玩忽职守、滥用职权、徇私舞弊,尚不构成犯罪的,对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 33 条 · 城市节约用水工作中的行政处分 · 查看 Lean 形式化](安顺市城市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市节约用水工作中的行政处分。县级以上政府水行政主管部门或其他有关主管部门及其工作人员在节约用水工作中有玩忽职守、滥用职权或徇私舞弊行为，且尚不构成犯罪的，依法处分直接负责的主管人员和其他直接责任人员。 -/
inductive ResponsibilityRole where
  | supervising
  | otherDirect
  | indirect

def directlyResponsible : ResponsibilityRole → Bool
  | .supervising | .otherDirect => true
  | .indirect => false

def waterConservationDiscipline
    (coveredDepartment conservationWork neglect abuse favoritism criminal : Bool)
    (role : ResponsibilityRole) : Bool :=
  coveredDepartment && conservationWork && (neglect || abuse || favoritism) &&
    !criminal && directlyResponsible role

theorem discipline_of_directly_responsible_persons
    (neglect abuse favoritism criminal : Bool) :
    waterConservationDiscipline true true neglect abuse favoritism criminal .supervising =
      ((neglect || abuse || favoritism) && !criminal) ∧
    waterConservationDiscipline true true neglect abuse favoritism criminal .otherDirect =
      ((neglect || abuse || favoritism) && !criminal) := by
  cases neglect <;> cases abuse <;> cases favoritism <;> cases criminal <;> decide

example : waterConservationDiscipline true true true false false false .supervising = true := rfl
example : waterConservationDiscipline true true false true false false .otherDirect = true := rfl
example : waterConservationDiscipline true true true false false true .supervising = false := rfl
example : waterConservationDiscipline true true false false true false .indirect = false := rfl
```

</details>

### [安顺市城镇绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第十九条　城镇建成区内，已出让的国有建设用地因闲置超过二年经依法收回的，或者已完成征地拆迁但尚未出让的国有建设用地闲置超过一年的，由征地拆迁地人民政府进行临时绿化。

[第 19 条 · 城镇建成区内国有建设用地的临时绿化 · 查看 Lean 形式化](安顺市城镇绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇建成区内国有建设用地的临时绿化。已出让地须因闲置超过二年依法收回，已完成征地拆迁且尚未出让地须闲置超过一年，符合任一情形由征拆地人民政府临时绿化。 -/
def temporaryGreeningByLocalGovernment
    (inBuiltUpArea granted lawfullyRecoveredForIdleness acquisitionCompleted : Bool)
    (idleMonths : Nat) : Bool :=
  inBuiltUpArea &&
    ((granted && lawfullyRecoveredForIdleness && decide (24 < idleMonths)) ||
     (!granted && acquisitionCompleted && decide (12 < idleMonths)))

theorem twoYearsInsufficientForGrantedLand
    (inBuiltUpArea lawfullyRecoveredForIdleness acquisitionCompleted : Bool) :
    temporaryGreeningByLocalGovernment inBuiltUpArea true
      lawfullyRecoveredForIdleness acquisitionCompleted 24 = false := by
  cases inBuiltUpArea <;> cases lawfullyRecoveredForIdleness <;> rfl

example : temporaryGreeningByLocalGovernment true true true false 25 = true := rfl
example : temporaryGreeningByLocalGovernment true false false true 13 = true := rfl
example : temporaryGreeningByLocalGovernment true false false true 12 = false := rfl
```

</details>

### [安顺市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十二条　在交通出行方面，重点治理下列不文明行为：
> （一）行人闯红灯、不走人行横道、乱穿马路，翻越、攀爬交通护栏等道路隔离设施；
> （二）非机动车闯红灯、占线、越线、加塞、超速、超载行驶或者逆向行驶；
> （三）机动车、非机动车占用消防、应急、医疗急救通道或者城市公交专用车道、出租车专用停车点、人行通道、盲道等；
> （四）机动车、非机动车行经人行横道、学校路段、铁路道口、交叉路口不减速或者不停车礼让行人；
> （五）在机动车辆行驶过程中，驾驶人或者乘车人实施影响安全驾驶行为；
> （六）公交车、出租车、网约车不靠站停放、超速行驶、欺客、拒载；
> （七）机动车、非机动车和行人不主动避让执行任务的救护车、消防车、工程抢险车、警车等；
> （八）出租车、网约车故意绕行、不使用计价器，未经乘客同意拼客；
> （九）违法设置地锁、石墩、停车器等，影响交通安全和他人停车；
> （十）从车内向外吐痰或者抛物；
> （十一）其他应当重点治理的不文明交通出行行为。

[第 22 条 · 第八项出租车和网约车重点治理行为 · 查看 Lean 形式化](安顺市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项出租车和网约车重点治理行为。出租车、网约车故意绕行、不使用计价器或未经乘客同意拼客的行为纳入重点治理。 -/
def rideServicePriority (taxiOrRideHail deliberateDetour meterUsed pooled consent : Bool) :
    Bool :=
  taxiOrRideHail && (deliberateDetour || !meterUsed || (pooled && !consent))

theorem consentedPoolingAloneNotPriority (taxiOrRideHail : Bool) :
    rideServicePriority taxiOrRideHail false true true true = false := by
  cases taxiOrRideHail <;> rfl

example : rideServicePriority true false true true false = true := rfl
example : rideServicePriority true false true false false = false := rfl
```

</details>

> 第三十二条　指导和支持居民委员会、村民委员会、企业事业单位、行业协会、小区物业管理服务机构等，根据各自特点，在依法制定的居民公约、村规民约、自律章程、服务规范中纳入文明行为准则内容。

[第 32 条 · 依法制定的居民公约、村规民约、自律章程和服务规范 · 查看 Lean 形式化](安顺市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法制定的居民公约、村规民约、自律章程和服务规范。指导和支持有关组织根据各自特点在依法制定的约定和规范中纳入文明行为准则。 -/
def inclusionFallsUnderGuidance
    (coveredOrganization coveredInstrument lawfullyFormulated tailored includesStandards : Bool) :
    Bool :=
  coveredOrganization && coveredInstrument && lawfullyFormulated && tailored && includesStandards

theorem tailoredLawfulInclusionQualifies :
    inclusionFallsUnderGuidance true true true true true = true := rfl

example : inclusionFallsUnderGuidance true true true true true = true := rfl
example : inclusionFallsUnderGuidance true true false true true = false := rfl
```

</details>

### [安顺市旅游市场秩序管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919)

索引公布日 2026-06-08，施行日 2026-07-01。

> 第十一条　旅游经营者应当落实安全生产主体责任，履行下列义务：
> （一）严格执行有关法律、法规和国家标准、行业标准，建立健全安全管理制度和安全工作责任制，制定旅游者安全保护制度和应急预案，加强安全教育培训，定期开展安全检查和应急演练；
> （二）保证安全投入的有效实施，配备安全管理人员和必要的安全设施设备，设置安全须知标牌和警示标志，及时消除事故隐患；
> （三）对正确使用相关设施设备的方法、必要的安全防范和应急措施、未向旅游者开放的经营服务场所和设施设备、不适宜参加相关活动的群体、可能危及旅游者人身和财产安全的其他情形等，以明示的方式事先向旅游者作出说明或者警示；
> （四）组织、接待老年人、未成年人、残疾人等旅游者，应当采取相应的安全保障措施；
> （五）依法处置旅游安全事件，保障旅游者人身、财产安全；
> （六）法律、法规规定的其他义务。

[第 11 条 · 第三项中未向旅游者开放的经营服务场所和设施设备 · 查看 Lean 形式化](安顺市旅游市场秩序管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项中未向旅游者开放的经营服务场所和设施设备。旅游经营者应事先就未开放的场所和设施设备以明示方式说明或者警示。 -/
def priorClosureNotice (inAdvance express explanation warning : Bool) : Bool :=
  inAdvance && express && (explanation || warning)

theorem explicitNoticeRequired (inAdvance explanation warning : Bool) :
    priorClosureNotice inAdvance false explanation warning = false := by
  cases inAdvance <;> rfl

example : priorClosureNotice true true false true = true := rfl
example : priorClosureNotice false true true false = false := rfl
```

</details>

> 第二十九条　本条例自2026年7月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [安顺市虹山湖公园管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第二十条　虹山湖公园管理机构协助有关行政主管部门，加强虹山湖公园内的造林绿化和病虫害防治工作，保护好植被和野生动植物物种的生长、栖息和繁衍环境。
> 在虹山湖公园内采集植物物种、标本、植物繁殖材料的，应当经有关行政主管部门审批，在指定的范围、地点限量采集。

[第 20 条 · 第二款的园内采集行政审批和范围限制 · 查看 Lean 形式化](安顺市虹山湖公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的园内采集行政审批和范围限制。园内采集须经有关行政主管部门审批且在指定范围、地点限量开展。 -/
def collectionMeetsAdministrativeConditions
    (approved withinDesignatedScope atDesignatedSite withinQuota : Bool) : Bool :=
  approved && withinDesignatedScope && atDesignatedSite && withinQuota

theorem collectionNeedsApproval (withinDesignatedScope atDesignatedSite withinQuota : Bool) :
    collectionMeetsAdministrativeConditions false withinDesignatedScope
      atDesignatedSite withinQuota = false := rfl

example : collectionMeetsAdministrativeConditions true true true true = true := rfl
example : collectionMeetsAdministrativeConditions true true false true = false := rfl
```

</details>

### [安顺市黄果树旅游景区建设促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5)

索引公布日 2025-12-10，施行日 2026-01-01。

> 第九条　黄果树旅游景区建设按照规划进行空间布局，打造以大瀑布、陡坡塘、天星桥、滴水滩等瀑布群为中心的黄果树核心旅游景区，建设滑石哨山水秘境亲水区、峡谷高桥国际极限运动体验区、郎宫半岛温泉度假区、布依八寨民族风情旅游区、龙宫喀斯特溶洞康养旅游区，贯通黄果树旅游交通大环线，提升景区之间的通达性，为游客提供便捷、高效的游览路线。

[第 9 条 · 旅游景区空间布局 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游景区空间布局。依规划布置瀑布群核心景区和各特色旅游区，并贯通旅游交通大环线。 -/
def article9 (followsPlan waterfallCore huashishao gaoqiao langgong buyiVillages longgong connectedRingRoute : Bool) : Bool :=
  followsPlan && waterfallCore && huashishao && gaoqiao && langgong && buyiVillages && longgong && connectedRingRoute

theorem scenicLayoutIncludesRingRoute (followsPlan waterfallCore huashishao gaoqiao langgong buyiVillages longgong connectedRingRoute : Bool)
    (h : article9 followsPlan waterfallCore huashishao gaoqiao langgong buyiVillages longgong connectedRingRoute = true) : connectedRingRoute = true := by
  simp [article9, Bool.and_eq_true] at h
  exact h.2

example : article9 true true true true true true true true = true := by decide
example : article9 true true true true true true true false = false := by decide
```

</details>

> 第十九条　依托景区高浓度负氧离子等生态优势，培育以康养旅居为核心的特色旅游业态。

[第 19 条 · 特色旅游业态 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特色旅游业态。依托景区生态条件培育特色旅游业态，以康养旅居为核心。 -/
def article19 (usesScenicEcology distinctiveTourism wellnessStaysCore : Bool) : Bool :=
  usesScenicEcology && distinctiveTourism && wellnessStaysCore

theorem tourismDevelopmentCentersOnWellnessStays (usesScenicEcology distinctiveTourism wellnessStaysCore : Bool)
    (h : article19 usesScenicEcology distinctiveTourism wellnessStaysCore = true) : wellnessStaysCore = true := by
  simp [article19, Bool.and_eq_true] at h
  exact h.2

example : article19 true true true = true := by decide
example : article19 true true false = false := by decide
```

</details>

> 第二十条　依托自然景观、传统村落、民族文化、非物质文化遗产等资源开发实景演艺、影视、动漫等文化业态，培育户外运动产业，支持举办体育赛事，推动文旅体融合发展。

[第 20 条 · 文旅体融合 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文旅体融合。依托景区自然和文化资源开发文化业态、培育户外运动产业并支持举办体育赛事。 -/
def article20 (usesNaturalAndCulturalResources culturalFormats outdoorSportsIndustry eventSupport : Bool) : Bool :=
  usesNaturalAndCulturalResources && culturalFormats && outdoorSportsIndustry && eventSupport

theorem integratedDevelopmentSupportsEvents (usesNaturalAndCulturalResources culturalFormats outdoorSportsIndustry eventSupport : Bool)
    (h : article20 usesNaturalAndCulturalResources culturalFormats outdoorSportsIndustry eventSupport = true) : eventSupport = true := by
  simp [article20, Bool.and_eq_true] at h
  exact h.2

example : article20 true true true true = true := by decide
example : article20 true true true false = false := by decide
```

</details>

> 第二十一条　依托瀑布奇观与民族风情，打造光影夜游、特色夜宴、非遗夜演、文创夜娱和地质夜展，大力发展夜间经济。

[第 21 条 · 夜间经济项目 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 夜间经济项目。依托瀑布和民族风情发展夜游、夜宴、夜演、夜娱及地质夜展。 -/
def article21 (waterfallsAndEthnicCulture lightTours nightDining heritagePerformances creativeEntertainment geologyExhibits : Bool) : Bool :=
  waterfallsAndEthnicCulture && lightTours && nightDining && heritagePerformances && creativeEntertainment && geologyExhibits

theorem nightEconomyIncludesGeologyExhibits (waterfallsAndEthnicCulture lightTours nightDining heritagePerformances creativeEntertainment geologyExhibits : Bool)
    (h : article21 waterfallsAndEthnicCulture lightTours nightDining heritagePerformances creativeEntertainment geologyExhibits = true) : geologyExhibits = true := by
  simp [article21, Bool.and_eq_true] at h
  exact h.2

example : article21 true true true true true true = true := by decide
example : article21 true true true true true false = false := by decide
```

</details>

> 第二十二条　依托黄果树旅游景区旅游资源依法拓展培育山地徒步、骑行越野、露营探险、攀岩溯溪、冲浪漂流、桥梁极限等户外运动，依法利用直升机、无人机、热气球、滑翔伞等开发低空旅游业态，提升景区品牌力、吸引力和国际影响力。

[第 22 条 · 旅游业态的依法发展 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游业态的依法发展。依托景区旅游资源发展户外运动及低空旅游，对两类开发分别保留依法开展的前提。 -/
def article22 (usesScenicResources lawfulOutdoorTourism lawfulLowAltitudeTourism : Bool) : Bool :=
  usesScenicResources && lawfulOutdoorTourism && lawfulLowAltitudeTourism

theorem outdoorAndLowAltitudeTourismRequireLawfulDevelopment (usesScenicResources lawfulOutdoorTourism lawfulLowAltitudeTourism : Bool)
    (h : article22 usesScenicResources lawfulOutdoorTourism lawfulLowAltitudeTourism = true) : lawfulLowAltitudeTourism = true := by
  simp [article22, Bool.and_eq_true] at h
  exact h.2

example : article22 true true true = true := by decide
example : article22 true true false = false := by decide
```

</details>

> 第二十三条　依托黄果树旅游景区建设特色商业街区，引导开发旅游文创产品，建立与现代传媒相适应的旅游产品营销机制，扩大产品市场。

[第 23 条 · 旅游商业和产品营销 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游商业和产品营销。建设特色商业街区，引导开发文创产品，建立适应现代传媒的营销机制，扩大产品市场。 -/
def article23 (distinctiveDistrict creativeProducts mediaCompatibleMarketing widerMarket : Bool) : Bool :=
  distinctiveDistrict && creativeProducts && mediaCompatibleMarketing && widerMarket

theorem tourismCommerceExpandsProductMarket (distinctiveDistrict creativeProducts mediaCompatibleMarketing widerMarket : Bool)
    (h : article23 distinctiveDistrict creativeProducts mediaCompatibleMarketing widerMarket = true) : widerMarket = true := by
  simp [article23, Bool.and_eq_true] at h
  exact h.2

example : article23 true true true true = true := by decide
example : article23 true true true false = false := by decide
```

</details>

> 第四十四条　充分依托高校，加快培育应用型、复合型、跨国型的高级人才和适用人才队伍，支持旅游经营者引进急需紧缺人才，为黄果树旅游景区建设和运营管理提供人才保障。

[第 44 条 · 旅游人才保障 · 查看 Lean 形式化](安顺市黄果树旅游景区建设促进条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游人才保障。依托高校培育应用型、复合型和跨国型高级及适用人才，支持经营者引进紧缺人才。 -/
def article44 (usesUniversities appliedTalent multidisciplinaryTalent internationalTalent urgentRecruitmentSupport : Bool) : Bool :=
  usesUniversities && appliedTalent && multidisciplinaryTalent && internationalTalent && urgentRecruitmentSupport

theorem talentPolicySupportsRecruitment (usesUniversities appliedTalent multidisciplinaryTalent internationalTalent urgentRecruitmentSupport : Bool)
    (h : article44 usesUniversities appliedTalent multidisciplinaryTalent internationalTalent urgentRecruitmentSupport = true) : urgentRecruitmentSupport = true := by
  simp [article44, Bool.and_eq_true] at h
  exact h.2

example : article44 true true true true true = true := by decide
example : article44 true true true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [安顺市一流旅游城市建设促进条例](原文/安顺市一流旅游城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401990977674e5469) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L26) · [10](安顺市一流旅游城市建设促进条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L32) · [第 17 条 · 义务](行为规范001.lean#L36) · [第 18 条 · 义务](行为规范001.lean#L40) · [第 19 条 · 义务](行为规范001.lean#L44) · [第 20 条 · 义务](行为规范001.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L52) · [第 22 条 · 义务](行为规范001.lean#L56) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 义务](行为规范001.lean#L60) · [第 25 条 · 义务](行为规范001.lean#L64) · [第 26 条 · 义务](行为规范001.lean#L68) · [第 27 条 · 义务](行为规范001.lean#L72) · [第 28 条 · 义务](行为规范001.lean#L76) · [第 29 条 · 鼓励事项](条文补录1501.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L80) · [第 31 条 · 义务](行为规范001.lean#L84) · [第 32 条 · 义务](行为规范001.lean#L88) · [第 33 条 · 义务](行为规范001.lean#L92) · [第 34 条 · 义务](行为规范001.lean#L96) · [第 35 条 · 义务](行为规范001.lean#L100) · [第 36 条 · 义务](行为规范001.lean#L104) · [第 37 条 · 鼓励事项](条文补录1501.lean#L26) · [第 38 条 · 义务](行为规范001.lean#L108) · [第 39 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 40 条 · 义务](行为规范001.lean#L112) · [第 41 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L116) · [第 43 条 · 义务](行为规范001.lean#L120) · [第 44 条 · 义务](行为规范001.lean#L124) · [第 45 条 · 义务](行为规范001.lean#L128) · [第 46 条 · 义务](行为规范001.lean#L132) · [第 47 条 · 义务](行为规范001.lean#L136) · [第 48 条 · 并列两项任务](条文补录1101.lean#L13) · [第 49 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 50 条 · 何时开始施行](条文补录001.lean#L14) |
| [安顺市亚鲁王非物质文化遗产保护条例](原文/安顺市亚鲁王非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [4](安顺市亚鲁王非物质文化遗产保护条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L143) · [第 6 条 · 义务](行为规范001.lean#L147) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 清单权利适用](条文补录2001.lean#L27) · [第 11 条 · 分项义务](条文补录301.lean#L46) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L151) · [第 14 条 · 义务](行为规范001.lean#L155) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 20 条 · 县级以上职责](条文补录701.lean#L14) · [第 21 条 · 县级以上职责](条文补录701.lean#L27) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L159) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [26](安顺市亚鲁王非物质文化遗产保护条例.lean#L27) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [28](安顺市亚鲁王非物质文化遗产保护条例.lean#L43) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 鼓励事项](条文补录1501.lean#L68) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L27) · [第 33 条 · 义务](行为规范001.lean#L163) · [34](安顺市亚鲁王非物质文化遗产保护条例.lean#L59) · [第 35 条 · 罚款区间](条文补录001.lean#L27) · [第 36 条 · 罚款区间](条文补录001.lean#L40) · [第 37 条 · 罚款区间](条文补录001.lean#L53) · [第 38 条 · 罚款区间](条文补录001.lean#L66) · [第 39 条 · 罚款区间](数值规则.lean#L11) · [第 40 条 · 处罚转致核对](条文补录3301.lean#L12) · [41](安顺市亚鲁王非物质文化遗产保护条例.lean#L75) |
| [安顺市农村公路条例](原文/安顺市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L170) · [5](安顺市农村公路条例.lean#L11) · [第 6 条 · 主体权利行使](条文补录901.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L174) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L40) · [第 12 条 · 鼓励事项](条文补录1501.lean#L82) · [第 13 条 · 分句条件义务](条文补录601.lean#L53) · [第 14 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 16 条 · 禁止](行为规范001.lean#L178) · [第 17 条 · 禁止行为](条文补录001.lean#L79) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 19 条 · 提前量](条文补录101.lean#L13) · [第 20 条 · 制定文件](条文补录1601.lean#L38) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L182) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L12) · [25](安顺市农村公路条例.lean#L29) · [第 26 条 · 鼓励事项](条文补录1501.lean#L96) · [27](安顺市农村公路条例.lean#L45) · [第 28 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 29 条 · 阶段义务](条文补录501.lean#L15) · [第 30 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L186) · [32](安顺市农村公路条例.lean#L61) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L190) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 37 条 · 并列公开核对](条文补录2301.lean#L26) · [第 38 条 · 罚款区间](数值规则.lean#L24) · [第 39 条 · 罚款区间](条文补录001.lean#L101) · [第 40 条 · 罚款区间](条文补录001.lean#L114) · [41](安顺市农村公路条例.lean#L78) · [第 42 条 · 法律法规转致](条文补录1001.lean#L13) · [第 43 条 · 何时开始施行](条文补录001.lean#L130) |
| [安顺市地方立法条例](原文/安顺市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L41) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 6 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 7 条 · 义务](行为规范001.lean#L197) · [第 8 条 · 公告发布主体](条文补录2201.lean#L12) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 直接负责事项](条文补录801.lean#L11) · [第 11 条 · 制定文件](条文补录1601.lean#L51) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 15 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 18 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 19 条 · 派员职责核对](条文补录2801.lean#L78) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 22 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 23 条 · 过半数](条文补录101.lean#L26) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 25 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 26 条 · 并列行为核对](条文补录2301.lean#L40) · [第 27 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 28 条 · 条件义务](条文补录401.lean#L54) · [第 29 条 · 并列行为核对](条文补录2301.lean#L54) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 邀请职责核对](条文补录2801.lean#L104) · [第 32 条 · 条件义务](条文补录401.lean#L67) · [第 33 条 · 条件许可行为](条文补录901.lean#L38) · [34](安顺市地方立法条例.lean#L13) · [第 35 条 · 过半数](条文补录101.lean#L39) · [第 36 条 · 可选行为记录](条文补录9901.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L105) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [第 39 条 · 可选办理方式](条文补录3101.lean#L82) · [第 40 条 · 过半数](条文补录101.lean#L54) · [第 41 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 42 条 · 可选决策程序](条文补录3101.lean#L96) · [第 43 条 · 直接负责事项](条文补录801.lean#L26) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 45 条 · 决定审批主体](条文补录2201.lean#L25) · [第 46 条 · 过半数](条文补录101.lean#L69) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 49 条 · 条件义务](条文补录401.lean#L80) · [第 50 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 51 条 · 可选行为记录](条文补录9901.lean#L31) · [第 52 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 53 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 55 条 · 日数余量](条文补录001.lean#L143) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 57 条 · 主体许可行为](条文补录901.lean#L51) · [第 58 条 · 日数余量](条文补录001.lean#L159) · [第 59 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 60 条 · 选项和选项分句分别核对](条文补录10301.lean#L28) · [第 61 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 62 条 · 公告发布主体](条文补录2201.lean#L38) · [第 63 条 · 日数余量](条文补录001.lean#L172) · [第 64 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 65 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 何时开始施行](条文补录14201.lean#L14) |
| [安顺市城市节约用水条例](原文/安顺市城市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 义务](行为规范001.lean#L204) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 县级以上职责](条文补录701.lean#L40) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L208) · [第 10 条 · 义务](行为规范001.lean#L212) · [第 11 条 · 县级以上职责](条文补录701.lean#L53) · [第 12 条 · 义务](行为规范001.lean#L216) · [第 13 条 · 任一情形](条文补录001.lean#L186) · [第 14 条 · 并列行为核对](条文补录2301.lean#L68) · [第 15 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L220) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L224) · [第 20 条 · 义务](行为规范001.lean#L228) · [第 21 条 · 义务](行为规范001.lean#L232) · [第 22 条 · 鼓励事项](条文补录1501.lean#L110) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L236) · [第 26 条 · 义务](行为规范001.lean#L240) · [第 27 条 · 义务](行为规范001.lean#L244) · [第 28 条 · 义务](行为规范001.lean#L248) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 30 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 32 条 · 罚款区间](数值规则.lean#L37) · [33](安顺市城市节约用水条例.lean#L11) · [第 34 条 · 法律法规转致](条文补录1001.lean#L26) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L203) |
| [安顺市城镇绿化条例](原文/安顺市城镇绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee) | 50 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L85) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L255) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L259) · [第 7 条 · 义务](行为规范001.lean#L263) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 9 条 · 数量下限](条文补录101.lean#L84) · [第 10 条 · 义务](行为规范001.lean#L267) · [第 11 条 · 义务](行为规范001.lean#L271) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L275) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L279) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L124) · [19](安顺市城镇绿化条例.lean#L11) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 阶段禁止](条文补录501.lean#L41) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 23 条 · 制定文件](条文补录1601.lean#L77) · [第 24 条 · 提前量](条文补录101.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L283) · [第 26 条 · 义务](行为规范001.lean#L287) · [第 27 条 · 条件义务](条文补录401.lean#L93) · [第 28 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 29 条 · 禁止](行为规范001.lean#L291) · [第 30 条 · 禁止](行为规范001.lean#L295) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 32 条 · 禁止行为](条文补录001.lean#L216) · [第 33 条 · 义务](行为规范001.lean#L299) · [第 34 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L303) · [第 36 条 · 条件义务](条文补录401.lean#L106) · [第 37 条 · 义务](行为规范001.lean#L307) · [第 38 条 · 义务](行为规范001.lean#L311) · [第 39 条 · 县级以上职责](条文补录701.lean#L66) · [第 40 条 · 禁止行为](条文补录001.lean#L239) · [第 41 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L258) · [第 43 条 · 罚款区间](数值规则.lean#L52) · [第 44 条 · 罚款区间](条文补录001.lean#L271) · [第 45 条 · 罚款区间](条文补录001.lean#L285) · [第 46 条 · 罚款区间](条文补录001.lean#L300) · [第 47 条 · 罚款区间](条文补录001.lean#L316) · [第 48 条 · 法律法规转致](条文补录1001.lean#L39) · [第 49 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 50 条 · 何时开始施行](条文补录14201.lean#L31) |
| [安顺市文明行为促进条例](原文/安顺市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 义务](行为规范001.lean#L318) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 9 条 · 清单义务适用](条文补录2001.lean#L69) · [第 10 条 · 清单义务适用](条文补录2001.lean#L83) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 13 条 · 清单义务适用](条文补录2001.lean#L111) · [第 14 条 · 清单义务适用](条文补录2001.lean#L125) · [第 15 条 · 清单义务适用](条文补录2001.lean#L139) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 17 条 · 清单义务适用](条文补录2001.lean#L153) · [第 18 条 · 清单义务适用](条文补录2001.lean#L167) · [第 19 条 · 阶段禁止](条文补录501.lean#L54) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 21 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [22](安顺市文明行为促进条例.lean#L11) · [第 23 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 25 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 28 条 · 主体许可行为](条文补录901.lean#L64) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 31 条 · 主体许可行为](条文补录901.lean#L77) · [32](安顺市文明行为促进条例.lean#L38) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L322) · [第 35 条 · 罚款区间](条文补录001.lean#L333) · [第 36 条 · 罚款区间](条文补录001.lean#L346) · [第 37 条 · 罚款区间](数值规则.lean#L65) · [第 38 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 39 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 40 条 · 法律法规转致](条文补录1001.lean#L52) · [第 41 条 · 何时开始施行](条文补录14402.lean#L14) |
| [安顺市旅游市场秩序管理条例](原文/安顺市旅游市场秩序管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcccc0043919) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L118) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L329) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L333) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 义务](行为规范001.lean#L337) · [第 9 条 · 义务](行为规范001.lean#L341) · [第 10 条 · 义务](行为规范001.lean#L345) · [11](安顺市旅游市场秩序管理条例.lean#L11) · [第 12 条 · 提前量](条文补录101.lean#L110) · [第 13 条 · 分项义务](条文补录301.lean#L135) · [第 14 条 · 数量下限](条文补录101.lean#L127) · [第 15 条 · 说明与告知内容核对](条文补录3001.lean#L25) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 17 条 · 禁止行为](条文补录001.lean#L359) · [第 18 条 · 分项义务](条文补录301.lean#L159) · [第 19 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 适用语境与禁止行为](条文补录14403.lean#L11) · [第 22 条 · 禁止行为](条文补录001.lean#L378) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 24 条 · 义务](行为规范001.lean#L349) · [第 25 条 · 罚款区间](条文补录001.lean#L395) · [第 26 条 · 罚款区间](条文补录001.lean#L408) · [第 27 条 · 处分对象及认定核对](条文补录14401.lean#L29) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [29](施行日期.lean#L1) |
| [安顺市虹山湖公园管理条例](原文/安顺市虹山湖公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e176b273dc) | 31 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 鼓励事项](条文补录1501.lean#L166) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 分项义务](条文补录301.lean#L200) · [第 7 条 · 可选办理方式](条文补录3101.lean#L110) · [第 8 条 · 周期办理](条文补录1201.lean#L65) · [第 9 条 · 规划方案核对](条文补录1401.lean#L91) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 规划方案核对](条文补录1401.lean#L104) · [第 12 条 · 数量上限](条文补录101.lean#L190) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 鼓励事项](条文补录1501.lean#L180) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 18 条 · 分项禁止](条文补录301.lean#L222) · [第 19 条 · 禁止行为](条文补录001.lean#L553) · [20](安顺市虹山湖公园管理条例.lean#L11) · [第 21 条 · 禁令和义务分句分别核对](条文补录10301.lean#L44) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 23 条 · 分句条件义务](条文补录601.lean#L183) · [第 24 条 · 分句条件义务](条文补录601.lean#L196) · [第 25 条 · 罚款区间](条文补录001.lean#L572) · [第 26 条 · 罚款区间](条文补录001.lean#L591) · [第 27 条 · 罚款区间](数值规则.lean#L105) · [第 28 条 · 罚款区间](条文补录001.lean#L607) · [第 29 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 30 条 · 法律法规转致](条文补录1001.lean#L104) · [第 31 条 · 何时开始施行](条文补录14201.lean#L45) |
| [安顺市黄果树旅游景区建设促进条例](原文/安顺市黄果树旅游景区建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L446) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 6 条 · 义务](行为规范001.lean#L450) · [第 7 条 · 义务](行为规范001.lean#L454) · [第 8 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [9](安顺市黄果树旅游景区建设促进条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L458) · [第 11 条 · 义务](行为规范001.lean#L462) · [第 12 条 · 义务](行为规范001.lean#L466) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L470) · [第 16 条 · 义务](行为规范001.lean#L474) · [第 17 条 · 义务](行为规范001.lean#L478) · [第 18 条 · 义务](行为规范001.lean#L482) · [19](安顺市黄果树旅游景区建设促进条例.lean#L27) · [20](安顺市黄果树旅游景区建设促进条例.lean#L43) · [21](安顺市黄果树旅游景区建设促进条例.lean#L59) · [22](安顺市黄果树旅游景区建设促进条例.lean#L75) · [23](安顺市黄果树旅游景区建设促进条例.lean#L91) · [第 24 条 · 办理程度核对](条文补录2501.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L486) · [第 26 条 · 并列义务](条文补录401.lean#L158) · [第 27 条 · 义务](行为规范001.lean#L490) · [第 28 条 · 义务](行为规范001.lean#L494) · [第 29 条 · 鼓励事项](条文补录1501.lean#L194) · [第 30 条 · 义务](行为规范001.lean#L498) · [第 31 条 · 义务](行为规范001.lean#L502) · [第 32 条 · 义务](行为规范001.lean#L506) · [第 33 条 · 义务](行为规范001.lean#L510) · [第 34 条 · 义务](行为规范001.lean#L514) · [第 35 条 · 义务](行为规范001.lean#L518) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 39 条 · 鼓励事项](条文补录1501.lean#L208) · [第 40 条 · 义务](行为规范001.lean#L522) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 42 条 · 义务](行为规范001.lean#L526) · [第 43 条 · 履行时间限定核对](条文补录6201.lean#L10) · [44](安顺市黄果树旅游景区建设促进条例.lean#L107) · [第 45 条 · 何时开始施行](条文补录001.lean#L620) |
| [安顺市村寨规划建设管理条例](原文/安顺市村寨规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L33) · [第 4 条 · 义务](行为规范001.lean#L356) · [第 5 条 · 义务](行为规范001.lean#L360) · [第 6 条 · 义务](行为规范001.lean#L364) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 8 条 · 分项义务](条文补录301.lean#L180) · [第 9 条 · 数量下限](条文补录101.lean#L140) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 公示公开要求](条文补录2401.lean#L37) · [第 12 条 · 义务](行为规范001.lean#L368) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L32) · [第 16 条 · 日数余量](条文补录001.lean#L422) · [第 17 条 · 任一情形](条文补录001.lean#L437) · [第 18 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 19 条 · 数量上限](条文补录101.lean#L151) · [第 20 条 · 组织职责核对](条文补录2801.lean#L130) · [第 21 条 · 分句条件禁止](条文补录601.lean#L118) · [第 22 条 · 数量上限](条文补录101.lean#L167) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 24 条 · 规定要求核对](条文补录1401.lean#L65) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L111) · [第 27 条 · 鼓励事项](条文补录1501.lean#L138) · [第 28 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 31 条 · 义务](行为规范001.lean#L372) · [第 32 条 · 日数余量](条文补录001.lean#L458) · [第 33 条 · 义务](行为规范001.lean#L376) · [第 34 条 · 义务](行为规范001.lean#L380) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 36 条 · 罚款区间](条文补录001.lean#L473) · [第 37 条 · 罚款区间](条文补录001.lean#L487) · [第 38 条 · 罚款上限](条文补录101.lean#L179) · [第 39 条 · 罚款区间](数值规则.lean#L78) · [第 40 条 · 罚款区间](条文补录001.lean#L500) · [第 41 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 42 条 · 法律法规转致](条文补录1001.lean#L78) · [第 43 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L514) |
| [安顺市海绵城市建设管理条例](原文/安顺市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019196a5c98d20a9) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 4 条 · 义务](行为规范001.lean#L387) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [第 7 条 · 义务](行为规范001.lean#L391) · [第 8 条 · 规划方案核对](条文补录1401.lean#L78) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 12 条 · 义务](行为规范001.lean#L395) · [第 13 条 · 义务](行为规范001.lean#L399) · [第 14 条 · 分句条件义务](条文补录601.lean#L131) · [第 15 条 · 分句条件义务](条文补录601.lean#L144) · [第 16 条 · 义务](行为规范001.lean#L403) · [第 17 条 · 条件禁止](条文补录401.lean#L145) · [第 18 条 · 义务](行为规范001.lean#L407) · [第 19 条 · 义务](行为规范001.lean#L411) · [第 20 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 21 条 · 义务](行为规范001.lean#L415) · [第 22 条 · 义务](行为规范001.lean#L419) · [第 23 条 · 禁止](行为规范001.lean#L423) · [第 24 条 · 义务](行为规范001.lean#L427) · [第 25 条 · 义务](行为规范001.lean#L431) · [第 26 条 · 义务](行为规范001.lean#L435) · [第 27 条 · 义务](行为规范001.lean#L439) · [第 28 条 · 县级以上职责](条文补录701.lean#L79) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 30 条 · 县级以上职责](条文补录701.lean#L92) · [第 31 条 · 罚款区间](数值规则.lean#L91) · [第 32 条 · 罚款区间](条文补录001.lean#L527) · [第 33 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 何时开始施行](条文补录001.lean#L540) |

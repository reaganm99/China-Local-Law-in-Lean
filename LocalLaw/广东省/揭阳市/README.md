# 揭阳市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 607 / 607 个可计条号，其中 592 条涉及具体规则，另有 15 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [揭阳古城保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae)

索引公布日 2019-05-27，施行日 2019-08-01。

> 第十七条　历史文化街区的划定标准按照国家和省的有关规定执行。
> 尚未达到历史文化街区划定标准或者尚未公布为历史文化街区的地段，具备下列条件的，市人民政府可以认定为历史风貌区：\
> （一）历史建筑集中连片分布，并具有一定规模；\
> （二）空间格局、景观形态、建筑样式等较完整地体现地方某一历史时期地域文化特点。\

[第 17 条 · 第二款 · 查看 Lean 形式化](揭阳古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。地段尚未达标或者尚未公布，且历史建筑集中成片且具有规模，风貌完整体现地域文化时，市政府可以认定。 -/
def landscapeDistrictEligible (standardMet published clustered scaled localCharacter : Bool) : Bool :=
  (!standardMet || !published) && clustered && scaled && localCharacter

theorem unpublishedDistrictQualifies (standardMet : Bool) :
    landscapeDistrictEligible standardMet false true true true = true := by
  cases standardMet <;> decide

example : landscapeDistrictEligible false false true true true = true := by decide
example : landscapeDistrictEligible false false true false true = false := by decide
```

</details>

> 第二十二条　历史文化街区、历史风貌区的核心保护范围应当包括该区域内传统格局、历史风貌较为完整和保存文物特别丰富、历史建筑集中成片的地区，并在核心保护范围之外合理范围内划定建设控制地带。
> 历史建筑的核心保护范围应当包括历史建筑本体及其具有保护价值的附属建筑物、构筑物，在核心保护范围之外可以根据保护需要划定建设控制地带。
> 历史文化街区、历史建筑、历史风貌区的核心保护范围和建设控制地带应当边界清楚，四至范围明确，便于保护和管理。
> 3.  保护职责和保护措施

[第 22 条 · 第二、三款 · 查看 Lean 形式化](揭阳古城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三款。历史建筑核心保护范围包括本体及有保护价值的附属物；边界应清楚、四至应明确。 -/
def buildingCoreCompliant (mainIncluded valuableAnnex annexIncluded clearBoundary clearExtents : Bool) : Bool :=
  mainIncluded && (!valuableAnnex || annexIncluded) && clearBoundary && clearExtents

theorem valuableAnnexCannotBeOmitted (main boundary extents : Bool) :
    buildingCoreCompliant main true false boundary extents = false := by
  cases main <;> cases boundary <;> cases extents <;> decide

example : buildingCoreCompliant true true true true true = true := by decide
example : buildingCoreCompliant true false false true false = false := by decide
```

</details>

> 第二十三条　市人民政府为揭阳古城的保护责任人，榕城区人民政府为历史文化街区、历史风貌区的保护责任人。\
> 历史建筑的保护责任人按照下列规定确定：
> （一）国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人；没有代管人、使用权人或者代管人、使用权人均不明确的，榕城区人民政府为保护责任人；
> （二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明，无法与所有权人取得联系，或者房屋权属不清晰的，其代管人为保护责任人；没有代管人的，房屋使用权人为保护责任人；所有权人、代管人或者使用权人另有约定的，从其约定；所有权人、代管人或者使用权人均不明确的，榕城区人民政府为保护责任人。
> 历史建筑纳入保护名录后，榕城区人民政府应当根据前款规定明确历史建筑的保护责任人，并予以书面告知；书面告知无法送达的，应当公告送达，自发出公告之日起六十日后，视为送达。有利害关系的单位或者个人有权对保护责任人的确定提出异议，榕城区人民政府应当根据举证情况决定是否予以调整。

[第 23 条 · 第三款公告送达 · 查看 Lean 形式化](揭阳古城保护条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款公告送达。书面告知无法送达时应公告送达，自发出公告之日起满六十日视为送达。 -/
def deemedNoticeByAnnouncement (writtenUndeliverable announcementIssued : Bool)
    (elapsedDays : Nat) : Prop :=
  writtenUndeliverable = true ∧ announcementIssued = true ∧ 60 ≤ elapsedDays

theorem fiftyNineDaysInsufficient (undeliverable issued : Bool) :
    ¬ deemedNoticeByAnnouncement undeliverable issued 59 := by
  intro h
  exact (by decide : ¬ 60 ≤ 59) h.2.2

example : deemedNoticeByAnnouncement true true 60 := by unfold deemedNoticeByAnnouncement; decide
example : ¬ deemedNoticeByAnnouncement true false 70 := by unfold deemedNoticeByAnnouncement; decide
```

</details>

> 第二十九条　在历史文化街区、历史建筑、历史风貌区保护范围内，禁止进行下列活动:
> 1.  占用揭阳古城保护规划确定保留的园林绿地、河湖水系、道路等；
> （二）修建生产和储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的工厂、仓库等；
> （三）在历史建筑上刻划、涂污；
> （四）其他可能对揭阳古城传统格局和历史风貌造成破坏性影响的行为。

[第 29 条 · 第二十九条第一、三、四项 · 查看 Lean 形式化](揭阳古城保护条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条第一、三、四项。历史文化街区、历史建筑、历史风貌区保护范围内，禁止占用保护规划确定保留的园林绿地、河湖水系、道路等，禁止在历史建筑上刻划、涂污，也禁止其他可能对古城传统格局和历史风貌造成破坏性影响的行为。 -/
inductive ProtectionArea where
  | historicDistrict | historicBuilding | historicTownscape | outside
  deriving DecidableEq

inductive ProtectedAreaConduct where
  | occupiesResourceReservedByPlan | marksOrDefacesHistoricBuilding
  | otherPotentiallyDamagingToTraditionalLayoutAndAppearance | other
  deriving DecidableEq

def article29Prohibition (area : ProtectionArea) (conduct : ProtectedAreaConduct) : Bool :=
  !(decide (area = .outside)) && !(decide (conduct = .other))

theorem defacementInProtectedArea (area : ProtectionArea) (covered : area ≠ .outside) :
    article29Prohibition area .marksOrDefacesHistoricBuilding = true := by
  simp [article29Prohibition, covered]

example : article29Prohibition .historicDistrict .occupiesResourceReservedByPlan = true := by decide
example : article29Prohibition .outside .marksOrDefacesHistoricBuilding = false := by decide
```

</details>

### [揭阳市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd)

索引公布日 2023-08-02，施行日 2023-11-01。

> 第七条　市场监督管理、城乡规划、发展改革、公安、应急管理、消防救援、城市管理和综合执法、交通运输、水利、生态环境、人民防空、卫生健康等相关部门，应当按照各自职责做好住宅小区物业管理活动的相关监督管理工作。

[第 7 条 · 按职责监督管理 · 查看 Lean 形式化](揭阳市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按职责监督管理。相关部门对属于本部门职责的住宅小区物业管理活动履行监督管理。 -/
def departmentOversightRule (propertyActivity withinDuties : Bool) : Bool :=
  propertyActivity && withinDuties
theorem departmentOversight (x : Bool) : departmentOversightRule x false = false := by
  simp [departmentOversightRule]
example : departmentOversightRule true true = true := by decide
example : departmentOversightRule true false = false := by decide
```

</details>

> 第三十二条　物业管理委员会由业主代表以及县（市、区）人民政府住房城乡建设主管部门、乡镇人民政府（街道办事处）、村（居）民委员会等派出代表组成，人数为九至十三人的单数。
> 前款规定的业主代表不少于物业管理委员会成员人数的二分之一，具体人数由乡镇人民政府（街道办事处）根据物业管理区域规模、业主户数等因素确定。业主代表人选由乡镇人民政府（街道办事处）征求业主意见，在自愿参加的业主中推荐产生。
> 物业管理委员会主任由乡镇人民政府（街道办事处）代表担任，副主任由村（居）民委员会代表和一名业主代表担任。

[第 32 条 · 委员会人数及业主代表比例 · 查看 Lean 形式化](揭阳市住宅小区物业管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会人数及业主代表比例。总人数为九至十三人的单数，业主代表不少于成员人数的一半。 -/
def committeeSizeRule (total owners : Nat) : Bool :=
  decide (9 ≤ total ∧ total ≤ 13 ∧ total % 2 = 1 ∧ total ≤ 2 * owners ∧ owners ≤ total)
theorem committeeSize  : committeeSizeRule 10 6 = false := by
  simp [committeeSizeRule]
example : committeeSizeRule 13 7 = true := by decide
example : committeeSizeRule 13 6 = false := by decide
```

</details>

> 第五十九条　物业服务人应当对物业服务区域内的电梯、消防设施等易于发生安全风险的物业共用部位和共用设施设备进行日常巡查和定期养护，并采取必要的安全保障措施，防止建筑物、构筑物或者其他设施及其搁置物、悬挂物发生脱落、坠落。

[第 59 条 · 物业服务人对相关共用部位和设施设备的管理频次 · 查看 Lean 形式化](揭阳市住宅小区物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人对相关共用部位和设施设备的管理频次。对物业服务区域内易于发生安全风险的共用部位和设施设备，应进行日常巡查和定期养护。 -/
def routineMaintenanceRule (dailyInspection periodicMaintenance : Bool) : Bool :=
  dailyInspection && periodicMaintenance
theorem routineMaintenance (x : Bool) : routineMaintenanceRule x false = false := by
  simp [routineMaintenanceRule]
example : routineMaintenanceRule true true = true := by decide
example : routineMaintenanceRule true false = false := by decide
```

</details>

### [揭阳市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4)

索引公布日 2026-04-01，施行日 2026-04-01。

> 第七条　市、县（市、区）人民政府自然资源主管部门应当会同城市管理和综合执法、住房城乡建设、公安机关等部门，依据国土空间规划、城市综合交通体系规划以及交通需求状况，组织编制停车场专项规划，报同级人民政府批准后公布实施。
> 停车场专项规划应当坚持建筑物配建停车场为主，路外公共停车场为辅，道路临时停车泊位为补充的原则，以需求为导向，统筹兼顾、节约资源、科学布局，并与其他专项规划相衔接。
> 经批准的停车场专项规划，不得擅自变更；确需变更的，应当充分听取社会公众的意见，报原批准机关审批，并向社会公布。

[第 7 条 · 第三款 · 查看 Lean 形式化](揭阳市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。批准的专项规划确需变更时，须听取公众意见、报原批准机关审批并向社会公布。 -/
def approvedPlanChangeCompliant
    (necessary publicConsulted originalAuthorityApproved announced : Bool) : Bool :=
  necessary && publicConsulted && originalAuthorityApproved && announced

theorem originalAuthorityReviewRequired (announced : Bool) :
    approvedPlanChangeCompliant true true false announced = false := by
  cases announced <;> decide

example : approvedPlanChangeCompliant true true true true = true := by decide
example : approvedPlanChangeCompliant true false true true = false := by decide
```

</details>

> 第八条　市、县（市、区）人民政府城市管理和综合执法部门应当会同同级住房城乡建设、公安机关、交通运输等部门根据停车场专项规划，制定政府投资的公共停车场的年度建设计划，报同级人民政府批准后公布实施。

[第 8 条 · 年度建设计划 · 查看 Lean 形式化](揭阳市停车场管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度建设计划。政府投资公共停车场年度计划应由有关部门依专项规划共同制定，经同级政府批准后公布实施。 -/
def annualPlanCanBePublishedAndImplemented
    (jointlyPrepared basedOnSpecialPlan peerGovernmentApproved : Bool) : Bool :=
  jointlyPrepared && basedOnSpecialPlan && peerGovernmentApproved

theorem annualPlanRequiresApproval :
    annualPlanCanBePublishedAndImplemented true true false = false := by decide

example : annualPlanCanBePublishedAndImplemented true true true = true := by decide
example : annualPlanCanBePublishedAndImplemented true false true = false := by decide
```

</details>

> 第二十二条　居住区停车场应当首先满足本居住区的业主、物业使用人的停车需要，停车场不能满足需求时，经业主依法共同决定，可以在业主共有的道路以及其他空置场地施划停车泊位。
> 新增停车泊位不得占用绿化用地、消防通道、登高消防操作场地和按照规划配建的专用设施用地，不得阻碍交通、妨碍居民正常生活。

[第 22 条 · 第一款增设停车泊位 · 查看 Lean 形式化](揭阳市停车场管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款增设停车泊位。居住区停车场需求未满足且业主依法共同决定时，可以在业主共有道路或其他空置场地施划泊位。 -/
def residentialSpacesEligible (shortage collectiveDecision sharedRoad otherVacantArea : Bool) : Bool :=
  shortage && collectiveDecision && (sharedRoad || otherVacantArea)

theorem satisfiedDemandBlocksAdditionalSpaces (decision road vacant : Bool) :
    residentialSpacesEligible false decision road vacant = false := by
  cases decision <;> cases road <;> cases vacant <;> decide

example : residentialSpacesEligible true true false true = true := by decide
example : residentialSpacesEligible true false true true = false := by decide
```

</details>

> 第二十五条　因紧急情况、举办重大活动或者重大节假日等原因，公共停车场不能满足停车需求时，鼓励公共建筑物配建的专用停车场在满足自身合理需求的情况下，向社会开放。

[第 25 条 · 公共建筑专用停车场共享 · 查看 Lean 形式化](揭阳市停车场管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共建筑专用停车场共享。在条文所列情形造成公共停车场供给不足，且公共建筑能满足自身合理需求时，鼓励其配建专用停车场向社会开放。 -/
def dedicatedParkingSharingEncouraged
    (listedCause publicParkingInsufficient ownReasonableNeedsMet : Bool) : Bool :=
  listedCause && publicParkingInsufficient && ownReasonableNeedsMet

theorem eventShortageSupportsSharing :
    dedicatedParkingSharingEncouraged true true true = true := by decide

example : dedicatedParkingSharingEncouraged true false true = false := by decide
example : dedicatedParkingSharingEncouraged true true false = false := by decide
```

</details>

> 第三十四条　下列车辆使用道路临时停车泊位的，应当免收停放服务费：
> （一）停放时间不足三十分钟的车辆；
> （二）消防车、救护车、市政工程抢修车辆、军警车辆；
> （三）残疾人本人驾驶的专用车辆；
> （四）根据有关法律、法规规定，应当免收停放服务费的其他车辆。

[第 34 条 · 道路临时停车费用免收 · 查看 Lean 形式化](揭阳市停车场管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路临时停车费用免收。不足三十分钟、所列特定车辆、残疾人本人驾驶专用车辆或其他法定免收情形均应免收。 -/
def streetParkingFeeWaived (minutes : Nat)
    (listedServiceVehicle disabledDrivingOwnSpecialVehicle otherExemption : Bool) : Bool :=
  decide (minutes < 30) || listedServiceVehicle || disabledDrivingOwnSpecialVehicle || otherExemption

theorem thirtyMinutesRequiresOtherExemption :
    streetParkingFeeWaived 30 false false false = false := by decide

example : streetParkingFeeWaived 29 false false false = true := by decide
example : streetParkingFeeWaived 45 false true false = true := by decide
```

</details>

### [揭阳市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d)

按索引 2026-04-01 公布版本，2026-04-01 施行。

> 第五十八条　市人民代表大会常务委员会有关工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
> 列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发作为市人民代表大会常务委员会会议审议参阅资料。

[第 58 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](揭阳市制定地方性法规条例.lean#L13)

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

> 第七十一条　列入市人民代表大会常务委员会会议议程的地方性法规解释案，由市人民代表大会常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。

[第 71 条 · 第七十一条 · 查看 Lean 形式化](揭阳市制定地方性法规条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七十一条。地方性法规解释案列入市人大常委会会议议程后，由常委会法制工作机构在会议上说明，解释草案由分组会议审议。 -/
inductive Explainer where
  | standingCommitteeLegalAffairsBody | other
  deriving DecidableEq

inductive DeliberationMeeting where
  | groupMeeting | other
  deriving DecidableEq

def article71ExplanationOnAgenda (onAgenda atMeeting : Bool) (explainer : Explainer) : Bool :=
  onAgenda && atMeeting && decide (explainer = .standingCommitteeLegalAffairsBody)

def article71DraftDeliberation (onAgenda : Bool) (meeting : DeliberationMeeting) : Bool :=
  onAgenda && decide (meeting = .groupMeeting)

theorem agendaAssignments :
    article71ExplanationOnAgenda true true .standingCommitteeLegalAffairsBody = true ∧
    article71DraftDeliberation true .groupMeeting = true := by decide

example : article71ExplanationOnAgenda true true .other = false := by decide
example : article71DraftDeliberation false .groupMeeting = false := by decide
```

</details>

### [揭阳市市容管理条例](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9)

索引公布日 2026-04-01，施行日 2026-04-01。

> 第三条　本市市容管理工作，实行统一领导、分区负责、专业管理、公众参与的原则。

[第 3 条 · 市容管理原则 · 查看 Lean 形式化](揭阳市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容管理原则。四项原则均适用。 -/
def cityPrinciplesRule (unified district professional publicParticipation : Bool) : Bool :=
  unified && district && professional && publicParticipation
theorem cityPrinciples (a b c : Bool) : cityPrinciplesRule a b c false = false := by
  simp [cityPrinciplesRule]
example : cityPrinciplesRule true true true true = true := by decide
example : cityPrinciplesRule true true true false = false := by decide
```

</details>

> 第十条　本市市容管理实行责任区责任人制度。
> 市容管理责任区的责任人，按照以下规定确定：
> （一）城市道路、街巷、桥梁、人行天桥、人行地下通道等城市公共区域，由所在地乡镇人民政府或者街道办事处负责，县级以上人民政府另有规定的从其规定；
> （二）公路、铁路、机场、隧道、车站、码头、停车场、公交站点及其管理范围，由经营管理者负责；
> （三）报刊亭、信息亭、户外广告、邮政信箱、箱式变电间、通信交接箱、检查井（箱）盖等设施和空中架设的管线，由所有权人或者经营管理者负责；
> （四）文化娱乐场所、体育场馆、旅游景区、公园、绿地、广场等公共场所，由经营管理者负责；
> （五）集贸市场、临街商铺、商场、宾馆、餐馆等经营场所，由所有权人或者经营管理者负责；
> （六）居住区实行物业管理的，由物业服务单位负责；单位自行管理的，由自管单位负责；没有物业管理或者单位自行管理的，由村民委员会或者居民委员会负责；
> （七）机关、团体、部队、企事业单位的管理区域，由本单位负责；
> （八）建设工程的施工现场，由建设单位负责；待建用地由土地使用权人负责；拆迁工地由拆迁人负责；政府储备土地由自然资源主管部门负责；
> （九）江、河、湖泊、内河涌等水域及岸线，由管理单位负责。
> 按照前款规定仍不能明确责任人的，由县级人民政府市容主管部门会同所在地乡镇人民政府或者街道办事处，根据实际情况合理确定；责任区跨县级行政区域的，由市人民政府市容主管部门确定。

[第 10 条 · 兜底确定责任人的权限 · 查看 Lean 形式化](揭阳市市容管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 兜底确定责任人的权限。跨县级行政区域由市级市容主管部门确定；单县兜底由县级市容主管部门会同所在地乡镇或街道确定。 -/
def fallbackAuthorityRule (crossCounty city county localJoint : Bool) : Bool :=
  if crossCounty then city else county && localJoint
theorem fallbackAuthority (city county joint : Bool) : fallbackAuthorityRule true city county joint = city := by
  simp [fallbackAuthorityRule]
example : fallbackAuthorityRule true true false false = true := by decide
example : fallbackAuthorityRule false false true false = false := by decide
```

</details>

> 第十六条　中心城区的城市道路两侧和重点区域建（构）筑物临街一侧需要设置隔离设施的，应当采用透景栅栏、绿篱、花坛、草坪等形式，美化市容环境。已设置不透景围墙的，应当逐步予以改造，但国家安全、军事等具有保密要求的特殊单位，或者隔离设施本身具有文物价值的除外。
> 建设工地应当按照规范要求设置围挡，围挡的外观应当保持整洁美观，与周围环境相协调。

[第 16 条 · 建设工地围挡的外观 · 查看 Lean 形式化](揭阳市市容管理条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工地围挡的外观。围挡须按规范设置，外观整洁美观且与环境协调。 -/
def siteEnclosureRule (standard tidy coordinated : Bool) : Bool :=
  standard && tidy && coordinated
theorem siteEnclosure (a b : Bool) : siteEnclosureRule a b false = false := by
  simp [siteEnclosureRule]
example : siteEnclosureRule true true true = true := by decide
example : siteEnclosureRule true true false = false := by decide
```

</details>

> 第二十六条　在城市道路范围内停放机动车、非机动车，应当按照指定泊车时间、区域和车辆类型等标示规范停放，排列整齐，不得逆向停放、骑跨停车区域或者未按照停放车辆类型区分泊位停放车辆。

[第 26 条 · 道路停车 · 查看 Lean 形式化](揭阳市市容管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车。遵守指定时间、区域及车型标示，排列整齐，禁止逆向及跨区停车。 -/
def roadParkingRule (time area vehicle orderly reverse straddle : Bool) : Bool :=
  time && area && vehicle && orderly && !reverse && !straddle
theorem roadParking (a b c d e : Bool) : roadParkingRule a b c d true e = false := by
  simp [roadParkingRule]
example : roadParkingRule true true true true false false = true := by decide
example : roadParkingRule true true true true true false = false := by decide
```

</details>

> 第三十六条　违反本条例第十九条规定，按照下列规定予以处罚：
> （一）违反第一款规定，擅自在城市街道和公共场所上空新建架空管线设施的，由市容主管部门责令限期改正；逾期不改正的，处一千元以上五千元以下的罚款；
> （二）违反第四款规定，未及时清除废弃杆、管、箱等设施的，由市容主管部门责令限期清除；逾期未清除的，处一千元以上五千元以下的罚款。

[第 36 条 · 限期改正或清除的逾期罚款 · 查看 Lean 形式化](揭阳市市容管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期改正或清除的逾期罚款。两类违法均先责令限期履行，逾期未履行的罚款范围为一千至五千元。 -/
def overdueFineRule (overdue : Bool) (yuan : Nat) : Bool :=
  overdue && decide (1000 ≤ yuan ∧ yuan ≤ 5000)
theorem overdueFine (yuan : Nat) : overdueFineRule false yuan = false := by
  simp [overdueFineRule]
example : overdueFineRule true 5000 = true := by decide
example : overdueFineRule true 5001 = false := by decide
```

</details>

### [揭阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07)

索引公布日 2026-08-15，施行日 2026-10-01。

> 第五条　市、县（市、区）精神文明建设工作机构负责本行政区域内文明行为促进的具体工作，履行以下职责：
> （一）组织、协调有关单位开展文明行为促进工作；
> （二）督促、检查文明行为促进工作落实情况；
> （三）督导相关单位受理并按照规定办理与不文明行为相关的建议、投诉；
> （四）组织开展文明行为先进典型宣传等活动；
> （五）制定并适时调整不文明行为重点治理方案；
> （六）开展其他与文明行为促进相关的工作。
> 社会工作、网信、发展改革、教育、公安机关、民政、财政、生态环境、住房城乡建设、交通运输、文广旅游体育、卫生健康、市场监管、政务和数据、城市管理和综合执法等部门，应当按照各自职责做好文明行为促进工作。

[第 5 条 · 精神文明建设工作机构职责 · 查看 Lean 形式化](揭阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 精神文明建设工作机构职责。在本行政区域承担组织协调、督促检查、督导受理办理、宣传和制定适时调整重点治理方案的职责。 -/
def civilizationOfficeRule (localArea coordination review complaintSupervision promotion plan : Bool) : Bool :=
  localArea && coordination && review && complaintSupervision && promotion && plan
theorem civilizationOffice (a b c d e : Bool) : civilizationOfficeRule a b c false d e = false := by
  simp [civilizationOfficeRule]
example : civilizationOfficeRule true true true true true true = true := by decide
example : civilizationOfficeRule true true true false true true = false := by decide
```

</details>

> 第十条　本市鼓励和支持下列文明行为：
> （一）实施抢险救灾救人、依法制止违法犯罪等见义勇为行为；
> （二）实施无偿献血，依法捐献人体细胞、人体组织、人体器官等助人为乐行为；
> （三）参加文明实践、交通劝导、卫生整治、普法、保护环境、阅读推广等社会共治活动；
> （四）参加为残障人士、空巢老人、留守儿童等特殊群体和行动不便或者有其他特殊困难人员提供帮助的公益活动；
> （五）参加扶贫、济困、赈灾、医疗救助、助学等慈善活动；
> （六）提供公益性心理咨询和疏导服务；
> （七）其他文明行为规范。

[第 10 条 · 社会共治活动 · 查看 Lean 形式化](揭阳市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会共治活动。在本条第三项列举的活动中，参加环境保护或阅读推广均属鼓励支持的文明行为。 -/
def publicParticipationRule (environmentalProtection readingPromotion : Bool) : Bool :=
  environmentalProtection || readingPromotion
theorem publicParticipation (reading : Bool) : publicParticipationRule true reading = true := by
  simp [publicParticipationRule]
example : publicParticipationRule false true = true := by decide
example : publicParticipationRule false false = false := by decide
```

</details>

> 第二十一条　本条例自2026年10月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [揭阳市烟花爆竹燃放安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312)

索引公布日 2021-03-25，施行日 2021-06-01。

> 第八条　在本条例第七条规定的区域以外，禁止任何单位和个人在下列场所燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位、历史文化街区、历史风貌区、历史建筑保护范围；
> （三）车站、港口、码头、机场等交通枢纽，高速公路、铁路线路安全保护区，以及桥梁、隧道、停车场（库）；
> （四）加油（气）站、油库等易燃易爆物品生产、经营和储存单位（场所）以及输油（气）管道安全保护区；
> （五）变电站、高压线等输变电设施安全保护区；
> （六）医疗机构、养老机构、幼儿园、学校；
> （七）山林、苗圃等重点防火区，饮用水水源一级保护区；
> （八）商场、集贸市场和公共文化设施、宗教活动等人员密集场所；
> （九）县级以上人民政府规定禁止燃放的其他场所。
> 禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理单位应当设置禁止燃放烟花爆竹的警示标识，并做好防护工作。

[第 8 条 · 第八条两款 · 查看 Lean 形式化](揭阳市烟花爆竹燃放安全管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条两款。第七条区域以外的列举场所对单位和个人适用燃放禁令，禁放场所的权利人或者管理单位承担警示标识和防护义务。 -/
inductive ListedSite where
  | governmentOffice | heritageProtection | transport | flammableSite
  | transmissionProtection | careOrEducation | fireOrWaterProtection
  | crowdedVenue | designatedByCountyOrAbove
  deriving DecidableEq

inductive SiteRole where
  | owner | useRightsHolder | managementUnit | other
  deriving DecidableEq

def article8Prohibition (outsideArticle7 : Bool) (site : Option ListedSite) : Bool :=
  outsideArticle7 && site.isSome

def article8SignAndProtectionDuties (prohibitedSite : Bool) (role : SiteRole) : Bool :=
  prohibitedSite && !(decide (role = .other))

theorem listedSiteAndOwnerDuties (site : ListedSite) :
    article8Prohibition true (some site) = true ∧
    article8SignAndProtectionDuties (article8Prohibition true (some site)) .owner = true :=
  ⟨rfl, rfl⟩

example : article8Prohibition true (some .governmentOffice) = true := rfl
example : article8Prohibition true none = false := rfl
example : article8SignAndProtectionDuties true .useRightsHolder = true := rfl
example : article8SignAndProtectionDuties true .other = false := rfl
```

</details>

> 第九条　下列时间内，本市行政区域内禁止任何单位和个人燃放烟花爆竹：
> （一）市人民政府发布重污染天气黄色以上预警期间；
> （二）中考、高考期间；
> （三）县级以上人民政府规定禁止燃放的其他时间。
> 市人民政府、有关部门、新闻媒体在重污染天气黄色以上预警和中考、高考期间发布相关信息时，应当提示社会公众在此期间禁止燃放烟花爆竹。

[第 9 条 · 第九条两款 · 查看 Lean 形式化](揭阳市烟花爆竹燃放安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条两款。全市在市政府重污染天气黄色以上预警、中高考或县级以上政府规定的其他禁放时段适用燃放禁令，前两类时段发布相关信息的法定主体须提示公众。 -/
inductive BanPeriod where
  | cityYellowOrHigherWarning | highSchoolEntranceExam | collegeEntranceExam
  | designatedByCountyOrAbove | other
  deriving DecidableEq

inductive Publisher where
  | cityGovernment | relevantDepartment | newsMedia | other
  deriving DecidableEq

def article9Prohibition (withinCity : Bool) (period : BanPeriod) : Bool :=
  withinCity && !(decide (period = .other))

def article9NoticeDuty (publishesRelevantInformation : Bool)
    (publisher : Publisher) (period : BanPeriod) : Bool :=
  publishesRelevantInformation && !(decide (publisher = .other)) &&
    match period with
    | .cityYellowOrHigherWarning | .highSchoolEntranceExam | .collegeEntranceExam => true
    | _ => false

theorem entranceExamNotice :
    article9Prohibition true .collegeEntranceExam = true ∧
    article9NoticeDuty true .cityGovernment .collegeEntranceExam = true := by decide

example : article9NoticeDuty true .newsMedia .cityYellowOrHigherWarning = true := by decide
example : article9NoticeDuty false .relevantDepartment .collegeEntranceExam = false := by decide
example : article9NoticeDuty true .newsMedia .designatedByCountyOrAbove = false := by decide
```

</details>

> 第十条　县级以上人民政府按照本条例第七条、第八条、第九条的规定，划定或者规定其他需要禁止燃放烟花爆竹的区域、场所和时间的，应当科学论证，广泛征求社会公众意见，依照法定程序确定，并向社会公布。

[第 10 条 · 划定或者规定其他禁放范围的程序 · 查看 Lean 形式化](揭阳市烟花爆竹燃放安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定或者规定其他禁放范围的程序。县级以上政府增加禁放区域、场所或时段时，应科学论证、广泛征求社会公众意见、依法定程序确定并向社会公布。 -/
def additionalDesignationCompliant (evaluated publicOpinions legalProcedure published : Bool) : Bool :=
  evaluated && publicOpinions && legalProcedure && published

theorem designationRequiresPublication :
    additionalDesignationCompliant true true true false = false := by decide

example : additionalDesignationCompliant true true true true = true := by decide
example : additionalDesignationCompliant true false true true = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的区域、场所、时间之外燃放烟花爆竹的，燃放单位和个人应当在燃放后进行现场检查，及时灭除燃放遗留的火种，并妥善处理燃放的残留物。

[第 14 条 · 第十四条燃放后管理职责 · 查看 Lean 形式化](揭阳市烟花爆竹燃放安全管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条燃放后管理职责。在禁放区域、场所和时间之外实施燃放的单位或个人承担燃放后的现场检查、及时灭除遗留火种、妥善处理残留物义务。 -/
def article14PostEventDuty (prohibitedArea prohibitedSite prohibitedTime
    responsibleForDischarge : Bool) : Bool :=
  responsibleForDischarge && !prohibitedArea && !prohibitedSite && !prohibitedTime

theorem prohibitedTimeOutsideArticle14 (area site actor : Bool) :
    article14PostEventDuty area site true actor = false := by
  cases area <;> cases site <;> cases actor <;> decide

example : article14PostEventDuty false false false true = true := by decide
example : article14PostEventDuty false true false true = false := by decide
```

</details>

> 第十九条　负有烟花爆竹燃放安全管理工作职责的部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：
> （一）违法实施行政许可的；
> （二）不受理、不及时核查处理举报的；
> （三）不依法查处违法燃放烟花爆竹行为的；
> （四）其他滥用职权、玩忽职守、徇私舞弊的行为。

[第 19 条 · 履职责任及刑事责任 · 查看 Lean 形式化](揭阳市烟花爆竹燃放安全管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职责任及刑事责任。负有管理职责的部门及其工作人员有列举失职情形时，对直接责任人员依法处分；构成犯罪的依法追究刑事责任。 -/
def administrativeAccountability (officialDuty listedMisconduct criminalOffense : Bool) : Bool × Bool :=
  (officialDuty && listedMisconduct, officialDuty && listedMisconduct && criminalOffense)

theorem criminalMisconductTriggersBoth :
    administrativeAccountability true true true = (true, true) := by decide

example : administrativeAccountability true true false = (true, false) := by decide
example : administrativeAccountability true false false = (false, false) := by decide
```

</details>

### [揭阳市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第八条　生活垃圾清扫、收集、运输、处理单位应当按照相关工程技术规范、操作规程、污染控制标准以及有关环卫作业标准等要求，提供有效并符合环境保护要求的服务。

[第 8 条 · 生活垃圾清扫、收集、运输和处理单位的服务要求 · 查看 Lean 形式化](揭阳市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾清扫、收集、运输和处理单位的服务要求。作业单位须遵守适用的工程技术规范、操作规程、污染控制标准及有关环卫作业标准等要求，并提供有效且符合环境保护要求的服务。 -/
def serviceMeetsRequirements
    (technical operating pollution sanitation otherApplicable effective environmental : Bool) : Bool :=
  technical && operating && pollution && sanitation && otherApplicable && effective && environmental

theorem invalid_without_environmental_compliance
    (technical operating pollution sanitation otherApplicable effective : Bool) :
    serviceMeetsRequirements technical operating pollution sanitation otherApplicable effective false = false := by
  simp [serviceMeetsRequirements]

example : serviceMeetsRequirements true true true true true true true = true := by decide
example : serviceMeetsRequirements true true false true true true true = false := by decide
example : serviceMeetsRequirements true true true true true false true = false := by decide
```

</details>

### [揭阳市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8)

索引公布日 2021-08-02，施行日 2021-10-01。

> 第三条　本条例所称的红色资源，是指新民主主义革命时期以来，中国共产党团结带领人民在揭阳地区进行革命斗争和社会主义建设实践中所形成的，具有重要历史价值、教育意义、纪念意义的物质资源和精神资源。包括：
> （一）重要机构、重要会议旧址；
> （二）重要人物故居、旧居、活动地、墓地以及遗物；
> （三）重要事件、重要战斗的遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地或者烈士墓地；
> （五）反映革命历史、革命精神的纪念碑（塔、堂）等纪念建（构）筑物，以及重要档案、文献、手稿、声像资料和其他代表性可移动实物；
> （六）见证社会主义建设和改革开放发展历程的重要历史事件标志地、展览馆、纪念设施等；
> （七）法律、法规规定需要保护的其他红色资源。

[第 3 条 · 形成背景与资源价值 · 查看 Lean 形式化](揭阳市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 形成背景与资源价值。在揭阳形成，并符合条例所列历史阶段、实践背景、价值意义及资源类型。 -/
def heritageDefinitionRule (inJieyang era practice historic educational commemorative resourceKind : Bool) : Bool :=
  inJieyang && era && practice && historic && educational && commemorative && resourceKind
theorem heritageDefinition (era practice historic educational commemorative kind : Bool) : heritageDefinitionRule false era practice historic educational commemorative kind = false := by
  simp [heritageDefinitionRule]
example : heritageDefinitionRule true true true true true true true = true := by decide
example : heritageDefinitionRule false true true true true true true = false := by decide
```

</details>

> 第二十八条　违反本条例第十九条第一项规定，刻划、涂污、损坏除文物、烈士纪念设施、历史建筑以外的红色资源的，由县级以上人民政府文化和旅游主管部门给予警告，责令恢复原状或者采取其他补救措施，可以并处二百元以下的罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；造成损失的，依法承担赔偿责任。
> 违反本条例第十九条第二项规定，刻划、涂污、损毁或者擅自移动、拆除红色资源保护标志的，由县级以上人民政府文化和旅游、退役军人事务、城市管理和综合执法等部门按照职责给予警告，责令恢复原状或者采取其他补救措施，可以并处二百元以下的罚款。

[第 28 条 · 两款共同的行政处理 · 查看 Lean 形式化](揭阳市红色资源保护传承条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款共同的行政处理。符合相应款构成要件时，给予警告并责令恢复或采取其他补救措施，可并处最高二百元罚款。 -/
def heritageRemedyRule (warning restoration otherRemedy : Bool) (fine : Option Nat) : Bool :=
  warning && (restoration || otherRemedy) && (match fine with | none => true | some yuan => decide (yuan ≤ 200))
theorem heritageRemedy (a b : Bool) (fine : Option Nat) : heritageRemedyRule false a b fine = false := by
  simp [heritageRemedyRule]
example : heritageRemedyRule true false true (some 200) = true := by decide
example : heritageRemedyRule true false true (some 201) = false := by decide
```

</details>

### [揭阳市重点流域水环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91)

索引公布日 2019-01-24，施行日 2019-03-01。

> 第三十三条　从事河道采砂的单位和个人应当严格按照河道采砂许可证的规定以及河砂开采权出让合同的约定进行采砂，不得实施改变河势、损坏水工程、破坏水生态环境等法律、法规禁止的行为。

[第 33 条 · 河道采砂合规要求 · 查看 Lean 形式化](揭阳市重点流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道采砂合规要求。河道采砂应同时遵守许可证和开采权出让合同，并避免法律法规明令禁止的行为。 -/
def riverSandExtractionCompliant (permitFollowed contractFollowed prohibitedConduct : Bool) : Bool :=
  permitFollowed && contractFollowed && !prohibitedConduct

theorem prohibitedConductDefeatsCompliance :
    riverSandExtractionCompliant true true true = false := by decide

example : riverSandExtractionCompliant true true false = true := by decide
example : riverSandExtractionCompliant true false false = false := by decide
```

</details>

> 第四十六条　违反本条例第十六条第一款规定，建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目的，由有管辖权的县级以上人民政府依法责令关闭。

[第 46 条 · 违法建设项目关闭条件 · 查看 Lean 形式化](揭阳市重点流域水环境保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法建设项目关闭条件。违反引用条款建设落入本条范围的严重污染水环境项目时，由有管辖权的县级以上政府依法责令关闭。 -/
def closureOrderRequired (violatesArticle16 coveredProject countyLevelOrAbove jurisdiction : Bool) : Bool :=
  violatesArticle16 && coveredProject && countyLevelOrAbove && jurisdiction

theorem closureRequiresJurisdiction :
    closureOrderRequired true true true false = false := by decide

example : closureOrderRequired true true true true = true := by decide
example : closureOrderRequired false true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [揭阳古城保护条例](原文/揭阳古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [第 7 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 单项政策用词核对](条文补录14802.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 并列义务](条文补录401.lean#L15) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [17](揭阳古城保护条例.lean#L11) · [第 18 条 · 按项核对择一事由](条文补录9301.lean#L12) · [第 19 条 · 并列义务](条文补录401.lean#L28) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 及时办理](条文补录1201.lean#L13) · [22](揭阳古城保护条例.lean#L29) · [23](揭阳古城保护条例.lean#L47) · [第 24 条 · 清单义务适用](条文补录2001.lean#L27) · [第 25 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 26 条 · 清单义务适用](条文补录2001.lean#L41) · [第 27 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L14) · [29](揭阳古城保护条例.lean#L78) · [第 30 条 · 分句条件义务](条文补录601.lean#L27) · [第 31 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 32 条 · 法律法规转致](条文补录1001.lean#L13) · [第 33 条 · 义务](行为规范001.lean#L20) · [第 34 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 35 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 36 条 · 制定文件](条文补录1601.lean#L25) · [第 37 条 · 会同办理](条文补录1201.lean#L26) · [第 38 条 · 适用语境与履行义务](条文补录14404.lean#L11) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 40 条 · 条件义务](条文补录401.lean#L41) · [第 41 条 · 规划方案核对](条文补录1401.lean#L13) · [第 42 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 44 条 · 鼓励职责核对](条文补录2801.lean#L13) · [第 45 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 46 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L14) · [第 48 条 · 罚款区间](条文补录001.lean#L28) · [第 49 条 · 罚款区间](条文补录001.lean#L41) · [第 50 条 · 罚款区间](条文补录001.lean#L54) · [第 51 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 52 条 · 何时开始施行](条文补录001.lean#L67) |
| [揭阳市住宅小区物业管理条例](原文/揭阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L37) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L54) · [第 6 条 · 分项义务](条文补录301.lean#L78) · [7](揭阳市住宅小区物业管理条例.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L102) · [第 9 条 · 义务](行为规范001.lean#L27) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 11 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 13 条 · 日数余量](条文补录001.lean#L80) · [第 14 条 · 日数余量](条文补录001.lean#L93) · [第 15 条 · 日数余量](条文补录001.lean#L106) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 可选决策程序](条文补录3101.lean#L12) · [第 18 条 · 可选决策程序](条文补录3101.lean#L26) · [第 19 条 · 数量下限](条文补录101.lean#L13) · [第 20 条 · 日数余量](条文补录001.lean#L123) · [第 21 条 · 符合要求核对](条文补录3801.lean#L12) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L138) · [第 25 条 · 日数余量](条文补录001.lean#L154) · [第 26 条 · 条件禁止](条文补录401.lean#L54) · [第 27 条 · 分项禁止](条文补录301.lean#L125) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 29 条 · 日数余量](条文补录001.lean#L169) · [第 30 条 · 任一情形](条文补录001.lean#L192) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [32](揭阳市住宅小区物业管理条例.lean#L23) · [第 33 条 · 数量下限](条文补录101.lean#L26) · [第 34 条 · 期限余量](数值规则.lean#L27) · [第 35 条 · 日数余量](条文补录001.lean#L208) · [第 36 条 · 日数余量](条文补录001.lean#L224) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 38 条 · 日数余量](条文补录001.lean#L237) · [第 39 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 40 条 · 并列行为核对](条文补录2301.lean#L26) · [第 41 条 · 阶段义务](条文补录501.lean#L15) · [第 42 条 · 会同分工核对](条文补录4401.lean#L12) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 日数余量](条文补录001.lean#L252) · [第 45 条 · 清单义务适用](条文补录2001.lean#L55) · [第 46 条 · 并列四项任务](条文补录1101.lean#L13) · [第 47 条 · 数量下限](条文补录101.lean#L38) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 49 条 · 义务](行为规范001.lean#L35) · [第 50 条 · 鼓励事项](条文补录1501.lean#L12) · [第 51 条 · 阶段禁止](条文补录501.lean#L28) · [第 52 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 53 条 · 义务](行为规范001.lean#L39) · [第 54 条 · 条件义务](条文补录401.lean#L67) · [第 55 条 · 禁止](行为规范001.lean#L43) · [第 56 条 · 分句条件义务](条文补录601.lean#L40) · [第 57 条 · 标准规范核对](条文补录1401.lean#L26) · [第 58 条 · 条件义务](条文补录401.lean#L80) · [59](揭阳市住宅小区物业管理条例.lean#L37) · [第 60 条 · 条件义务](条文补录401.lean#L93) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 62 条 · 分项禁止](条文补录301.lean#L151) · [第 63 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 65 条 · 任一情形](条文补录001.lean#L269) · [第 66 条 · 任一情形](条文补录001.lean#L285) · [第 67 条 · 罚款区间](条文补录001.lean#L301) · [第 68 条 · 责任转致核对](条文补录3301.lean#L26) · [第 69 条 · 何时开始施行](条文补录001.lean#L319) |
| [揭阳市停车场管理条例](原文/揭阳市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 指定主体实际经办的核对](条文补录14403.lean#L27) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [7](揭阳市停车场管理条例.lean#L11) · [8](揭阳市停车场管理条例.lean#L29) · [第 9 条 · 条件义务](条文补录401.lean#L106) · [第 10 条 · 条件义务](条文补录401.lean#L119) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 13 条 · 清单义务适用](条文补录2001.lean#L69) · [第 14 条 · 义务](行为规范001.lean#L50) · [第 15 条 · 规定要求核对](条文补录1401.lean#L39) · [第 16 条 · 禁止](行为规范001.lean#L54) · [第 17 条 · 义务](行为规范001.lean#L58) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 分项义务](条文补录301.lean#L183) · [第 20 条 · 义务](行为规范001.lean#L62) · [第 21 条 · 日数余量](条文补录001.lean#L332) · [22](揭阳市停车场管理条例.lean#L44) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [25](揭阳市停车场管理条例.lean#L60) · [第 26 条 · 并列原则核对](条文补录1401.lean#L52) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 数量下限](条文补录101.lean#L59) · [第 29 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 30 条 · 列举情形之一](条文补录301.lean#L207) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [34](揭阳市停车场管理条例.lean#L75) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 36 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 37 条 · 分项义务](条文补录301.lean#L230) · [第 38 条 · 分项义务](条文补录301.lean#L253) · [第 39 条 · 禁止行为](条文补录001.lean#L347) · [第 40 条 · 禁止](行为规范001.lean#L66) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 限期指令核对](条文补录2601.lean#L12) · [第 43 条 · 限期指令核对](条文补录2601.lean#L26) · [第 44 条 · 罚款区间](条文补录001.lean#L364) · [第 45 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 46 条 · 罚款区间](数值规则.lean#L41) · [第 47 条 · 罚款区间](条文补录001.lean#L378) · [第 48 条 · 罚款区间](条文补录001.lean#L393) · [第 49 条 · 责任转致核对](条文补录3301.lean#L40) · [第 50 条 · 何时开始施行](条文补录14402.lean#L14) |
| [揭阳市制定地方性法规条例](原文/揭阳市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 10 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 义务](行为规范001.lean#L91) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 16 条 · 义务](行为规范001.lean#L95) · [第 17 条 · 日数余量](条文补录001.lean#L451) · [第 18 条 · 职责分工事项](条文补录801.lean#L26) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 21 条 · 义务](行为规范001.lean#L99) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 23 条 · 按项核对地方立法事项](条文补录9301.lean#L97) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L110) · [第 27 条 · 并列行为核对](条文补录2301.lean#L40) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L52) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 34 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 36 条 · 过半数](条文补录101.lean#L76) · [第 37 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 38 条 · 按项核对地方立法事项](条文补录9301.lean#L114) · [第 39 条 · 条件许可行为](条文补录901.lean#L12) · [第 40 条 · 条件义务](条文补录401.lean#L158) · [第 41 条 · 并列行为核对](条文补录2301.lean#L54) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 43 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 45 条 · 条件许可行为](条文补录901.lean#L25) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 47 条 · 制定编制主体](条文补录2201.lean#L38) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 49 条 · 条件义务](条文补录401.lean#L171) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 51 条 · 可选议事与提交程序](条文补录3101.lean#L152) · [第 52 条 · 派员职责核对](条文补录2801.lean#L78) · [第 53 条 · 阶段义务](条文补录501.lean#L41) · [第 54 条 · 阶段义务](条文补录501.lean#L54) · [第 55 条 · 听取职责核对](条文补录2801.lean#L91) · [第 56 条 · 报告报送要求](条文补录2401.lean#L11) · [第 57 条 · 报告报送要求](条文补录2401.lean#L24) · [58](揭阳市制定地方性法规条例.lean#L13) · [第 59 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 60 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 61 条 · 过半数](条文补录101.lean#L89) · [第 62 条 · 可选决策程序](条文补录3101.lean#L166) · [第 63 条 · 及时办理](条文补录1201.lean#L78) · [第 64 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 65 条 · 日数余量](条文补录001.lean#L465) · [第 66 条 · 条件义务](条文补录401.lean#L184) · [第 67 条 · 日数余量](条文补录001.lean#L480) · [第 68 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 69 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 70 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [71](揭阳市制定地方性法规条例.lean#L45) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 日数余量](条文补录001.lean#L493) · [第 74 条 · 条件义务](条文补录401.lean#L197) · [第 75 条 · 报告报送要求](条文补录2401.lean#L37) · [第 76 条 · 可选委托、授权及邀请](条文补录3101.lean#L180) · [第 77 条 · 义务](行为规范001.lean#L103) · [第 78 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 79 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 80 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 81 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 82 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 83 条 · 义务](行为规范001.lean#L107) · [第 84 条 · 何时开始施行](条文补录14201.lean#L14) |
| [揭阳市市容管理条例](原文/揭阳市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd78d015c41a9) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](揭阳市市容管理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L114) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L118) · [第 8 条 · 社会公开](条文补录1201.lean#L91) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [10](揭阳市市容管理条例.lean#L23) · [第 11 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 12 条 · 分句条件义务](条文补录601.lean#L105) · [第 13 条 · 义务](行为规范001.lean#L122) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 15 条 · 清单义务适用](条文补录2001.lean#L97) · [16](揭阳市市容管理条例.lean#L46) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 19 条 · 分句条件义务](条文补录601.lean#L118) · [第 20 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 分句条件义务](条文补录601.lean#L144) · [第 23 条 · 分句条件义务](条文补录601.lean#L157) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 25 条 · 义务](行为规范001.lean#L126) · [26](揭阳市市容管理条例.lean#L59) · [第 27 条 · 禁止](行为规范001.lean#L130) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 义务](行为规范001.lean#L134) · [第 31 条 · 并列义务](条文补录401.lean#L210) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 罚款区间](条文补录001.lean#L506) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [36](揭阳市市容管理条例.lean#L71) · [第 37 条 · 罚款区间](数值规则.lean#L67) · [第 38 条 · 罚款区间](条文补录001.lean#L519) · [第 39 条 · 罚款区间](条文补录001.lean#L532) · [第 40 条 · 罚款区间](条文补录001.lean#L545) · [第 41 条 · 责任转致核对](条文补录3301.lean#L68) · [第 42 条 · 何时开始施行](条文补录14201.lean#L28) |
| [揭阳市文明行为促进条例](原文/揭阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2108b91ae0a07) | 21 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L322) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [5](揭阳市文明行为促进条例.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L66) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 分项义务](条文补录301.lean#L339) · [第 9 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [10](揭阳市文明行为促进条例.lean#L30) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 并列三项任务](条文补录1101.lean#L52) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 14 条 · 主体许可行为](条文补录901.lean#L51) · [第 15 条 · 加强工作](条文补录1701.lean#L77) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 18 条 · 义务](行为规范001.lean#L176) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 20 条 · 列举行为择一核对](条文补录4201.lean#L81) · [21](施行日期.lean#L1) |
| [揭阳市烟花爆竹燃放安全管理条例](原文/揭阳市烟花爆竹燃放安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312) | 21 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L386) · [第 3 条 · 义务](行为规范001.lean#L238) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L242) · [第 6 条 · 村居委员会职责](条文补录701.lean#L105) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [8](揭阳市烟花爆竹燃放安全管理条例.lean#L53) · [9](揭阳市烟花爆竹燃放安全管理条例.lean#L94) · [10](揭阳市烟花爆竹燃放安全管理条例.lean#L11) · [第 11 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [14](揭阳市烟花爆竹燃放安全管理条例.lean#L130) · [第 15 条 · 分句条件义务](条文补录601.lean#L209) · [第 16 条 · 及时办理](条文补录1201.lean#L104) · [第 17 条 · 罚款区间](条文补录001.lean#L675) · [第 18 条 · 罚款区间](数值规则.lean#L93) · [19](揭阳市烟花爆竹燃放安全管理条例.lean#L25) · [第 20 条 · 责任转致核对](条文补录3301.lean#L82) · [第 21 条 · 何时开始施行](条文补录001.lean#L691) |
| [揭阳市生活垃圾管理条例](原文/揭阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L402) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 并列义务](条文补录401.lean#L275) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列两项任务](条文补录1101.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L249) · [8](揭阳市生活垃圾管理条例.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L253) · [第 10 条 · 并列三项任务](条文补录1101.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L257) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 13 条 · 并列行为核对](条文补录2301.lean#L96) · [第 14 条 · 并列义务](条文补录401.lean#L288) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 适用语境与选择办理](条文补录13801.lean#L11) · [第 17 条 · 分项义务](条文补录301.lean#L420) · [第 18 条 · 义务和禁令分句分别核对](条文补录15001.lean#L12) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 21 条 · 并列义务](条文补录401.lean#L301) · [第 22 条 · 并列两项任务](条文补录1101.lean#L91) · [第 23 条 · 分句条件义务](条文补录601.lean#L222) · [第 24 条 · 会同办理](条文补录1201.lean#L117) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 26 条 · 分项义务](条文补录301.lean#L445) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 28 条 · 分项义务](条文补录301.lean#L472) · [第 29 条 · 鼓励事项](条文补录1501.lean#L68) · [第 30 条 · 社会公开](条文补录1201.lean#L130) · [第 31 条 · 并列两项任务](条文补录1101.lean#L104) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 33 条 · 并列依据核对](条文补录2301.lean#L110) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 36 条 · 禁止](行为规范001.lean#L261) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 39 条 · 义务](行为规范001.lean#L265) · [第 40 条 · 制定编制主体](条文补录2201.lean#L51) · [第 41 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 42 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 43 条 · 条件许可行为](条文补录901.lean#L64) · [第 44 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 45 条 · 结合特定情况办理](条文补录1801.lean#L116) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 47 条 · 罚款区间](数值规则.lean#L106) · [第 48 条 · 罚款区间](条文补录001.lean#L704) · [第 49 条 · 罚款区间](条文补录001.lean#L717) · [第 50 条 · 罚款区间](条文补录001.lean#L731) · [第 51 条 · 罚款区间](条文补录001.lean#L745) · [第 52 条 · 罚款区间](条文补录001.lean#L759) · [第 53 条 · 罚款区间](条文补录001.lean#L772) · [第 54 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 55 条 · 何时开始施行](条文补录14201.lean#L42) |
| [揭阳市红色资源保护传承条例](原文/揭阳市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b82a1a36d00c8) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L96) · [3](揭阳市红色资源保护传承条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L272) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L276) · [第 8 条 · 义务](行为规范001.lean#L280) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L284) · [第 11 条 · 数量下限](条文补录101.lean#L102) · [第 12 条 · 义务](行为规范001.lean#L288) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 14 条 · 县级以上职责](条文补录701.lean#L118) · [第 15 条 · 分项义务](条文补录301.lean#L493) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L192) · [第 18 条 · 周期办理](条文补录1201.lean#L143) · [第 19 条 · 禁止行为](条文补录001.lean#L785) · [第 20 条 · 并列两项任务](条文补录1101.lean#L117) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 22 条 · 义务](行为规范001.lean#L292) · [第 23 条 · 义务](行为规范001.lean#L296) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 25 条 · 义务](行为规范001.lean#L300) · [第 26 条 · 义务](行为规范001.lean#L304) · [第 27 条 · 义务](行为规范001.lean#L308) · [28](揭阳市红色资源保护传承条例.lean#L30) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 责任转致核对](条文补录3301.lean#L110) · [第 31 条 · 何时开始施行](条文补录001.lean#L804) |
| [揭阳市重点流域水环境保护条例](原文/揭阳市重点流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L530) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 分项义务](条文补录301.lean#L547) · [第 5 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 义务](行为规范001.lean#L338) · [第 9 条 · 制定文件](条文补录1601.lean#L155) · [第 10 条 · 义务](行为规范001.lean#L342) · [第 11 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L346) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 14 条 · 义务](行为规范001.lean#L350) · [第 15 条 · 义务](行为规范001.lean#L354) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L358) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 19 条 · 义务](行为规范001.lean#L362) · [第 20 条 · 义务](行为规范001.lean#L366) · [第 21 条 · 制定编制主体](条文补录2201.lean#L77) · [第 22 条 · 分句条件义务](条文补录601.lean#L274) · [第 23 条 · 义务](行为规范001.lean#L370) · [第 24 条 · 义务](行为规范001.lean#L374) · [第 25 条 · 义务](行为规范001.lean#L378) · [第 26 条 · 县级以上职责](条文补录701.lean#L131) · [第 27 条 · 义务](行为规范001.lean#L382) · [第 28 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L386) · [第 30 条 · 义务](行为规范001.lean#L390) · [第 31 条 · 义务](行为规范001.lean#L394) · [第 32 条 · 义务](行为规范001.lean#L398) · [33](揭阳市重点流域水环境保护条例.lean#L11) · [第 34 条 · 及时办理](条文补录1201.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L402) · [第 36 条 · 义务](行为规范001.lean#L406) · [第 37 条 · 义务](行为规范001.lean#L410) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 39 条 · 义务](行为规范001.lean#L414) · [第 40 条 · 对字限定与同案行为核对](条文补录8101.lean#L41) · [第 41 条 · 义务](行为规范001.lean#L418) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 43 条 · 义务](行为规范001.lean#L422) · [第 44 条 · 工作日数余量](条文补录001.lean#L830) · [第 45 条 · 列举行为处分核对](条文补录3401.lean#L40) · [46](揭阳市重点流域水环境保护条例.lean#L25) · [第 47 条 · 罚款区间](条文补录001.lean#L844) · [第 48 条 · 罚款区间](条文补录001.lean#L859) · [第 49 条 · 罚款区间](数值规则.lean#L119) · [第 50 条 · 追责前提及认定核对](条文补录14401.lean#L29) · [第 51 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 52 条 · 何时开始施行](条文补录001.lean#L872) |
| [揭阳市全民义务植树条例](原文/揭阳市全民义务植树条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L272) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 4 条 · 可选办理方式](条文补录3101.lean#L40) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L73) · [第 8 条 · 并列义务](条文补录401.lean#L132) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 办理管理主体](条文补录2201.lean#L12) · [第 12 条 · 村居委员会职责](条文补录701.lean#L14) · [第 13 条 · 期限余量](数值规则.lean#L54) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 15 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 16 条 · 加强工作](条文补录1701.lean#L51) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 及时办理](条文补录1201.lean#L52) · [第 19 条 · 可选办理方式](条文补录3101.lean#L54) · [第 20 条 · 任一情形](条文补录001.lean#L408) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 何时开始施行](条文补录001.lean#L425) |
| [揭阳市全民阅读促进条例](原文/揭阳市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b) | 35 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L289) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L80) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 14 条 · 加强工作](条文补录1701.lean#L64) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 义务](行为规范001.lean#L84) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 18 条 · 周期办理](条文补录1201.lean#L65) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 24 条 · 层级权限核对](条文补录4701.lean#L13) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 26 条 · 层级履行核对](条文补录4701.lean#L28) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 29 条 · 清单义务适用](条文补录2001.lean#L83) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 33 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 34 条 · 责任转致核对](条文补录3301.lean#L54) · [第 35 条 · 何时开始施行](条文补录001.lean#L438) |
| [揭阳市扬尘污染防治条例](原文/揭阳市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1e2dc31b1) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L305) · [第 3 条 · 村居委员会职责](条文补录701.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L141) · [第 6 条 · 义务](行为规范001.lean#L145) · [第 7 条 · 义务](行为规范001.lean#L149) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 9 条 · 并列义务](条文补录401.lean#L223) · [第 10 条 · 并列行为核对](条文补录2301.lean#L68) · [第 11 条 · 条件义务](条文补录401.lean#L236) · [第 12 条 · 分句条件义务](条文补录601.lean#L183) · [第 13 条 · 并列行为核对](条文补录2301.lean#L82) · [第 14 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L153) · [第 21 条 · 义务](行为规范001.lean#L157) · [第 22 条 · 义务](行为规范001.lean#L161) · [第 23 条 · 义务](行为规范001.lean#L165) · [第 24 条 · 义务](行为规范001.lean#L169) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 26 条 · 罚款区间](条文补录001.lean#L558) · [第 27 条 · 罚款区间](条文补录001.lean#L571) · [第 28 条 · 罚款区间](条文补录001.lean#L584) · [第 29 条 · 罚款区间](条文补录001.lean#L597) · [第 30 条 · 罚款区间](条文补录001.lean#L610) · [第 31 条 · 罚款区间](条文补录001.lean#L623) · [第 32 条 · 罚款区间](数值规则.lean#L80) · [第 33 条 · 罚款区间](条文补录001.lean#L636) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 35 条 · 何时开始施行](条文补录001.lean#L649) |
| [揭阳市潮剧保护传承条例](原文/揭阳市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9522c59c2e9c) | 25 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L370) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L131) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 8 条 · 义务](行为规范001.lean#L191) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 10 条 · 义务](行为规范001.lean#L195) · [第 11 条 · 义务](行为规范001.lean#L199) · [第 12 条 · 义务](行为规范001.lean#L203) · [第 13 条 · 义务](行为规范001.lean#L207) · [第 14 条 · 义务](行为规范001.lean#L211) · [第 15 条 · 义务](行为规范001.lean#L215) · [第 16 条 · 县级以上职责](条文补录701.lean#L79) · [第 17 条 · 义务](行为规范001.lean#L219) · [第 18 条 · 县级以上职责](条文补录701.lean#L92) · [第 19 条 · 义务](行为规范001.lean#L223) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L227) · [第 22 条 · 义务](行为规范001.lean#L231) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 25 条 · 何时开始施行](条文补录001.lean#L662) |
| [揭阳市练江流域协同保护规定](原文/揭阳市练江流域协同保护规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ab63d43c343b) | 13 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L514) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 办理管理主体](条文补录2201.lean#L64) · [第 5 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 6 条 · 书面方式](条文补录1201.lean#L156) · [第 7 条 · 义务](行为规范001.lean#L315) · [第 8 条 · 义务](行为规范001.lean#L319) · [第 9 条 · 义务](行为规范001.lean#L323) · [第 10 条 · 义务](行为规范001.lean#L327) · [第 11 条 · 义务](行为规范001.lean#L331) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 13 条 · 何时开始施行](条文补录001.lean#L817) |

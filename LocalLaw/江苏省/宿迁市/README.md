# 宿迁市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 29 件**　共归档 29 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,272 / 1,272 个可计条号，其中 1,243 条涉及具体规则，另有 29 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [宿迁市产业工人服务条例](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d)

索引公布日 2024-01-22，施行日 2024-03-01。

> 第十二条　符合条件的企业可以和普通高等学校、公办职业学校合作举办股份制、混合所有制职业学校或者产教融合学院，共建专业。
> 企业与普通高等学校、公办职业学校采取前款方式联合办学的，应当签订书面协议，明确毕业证书、结业证书的颁发，企业的招工承诺以及学生的就业意向等内容。
> 普通高等学校、职业学校应当将联合办学协议报送教育部门或者人力资源和社会保障部门。

[第 12 条 · 校企联合办学的书面协议 · 查看 Lean 形式化](宿迁市产业工人服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校企联合办学的书面协议。符合条件的企业与普通高等学校或者公办职业学校按本条方式联合办学时须签订书面协议。 -/
inductive SchoolPartner where
  | ordinaryUniversity | publicVocationalSchool | other
  deriving DecidableEq

def mustSignWrittenAgreement (eligibleEnterprise statutoryJointSchooling : Bool)
    (partner : SchoolPartner) : Bool :=
  eligibleEnterprise && statutoryJointSchooling &&
    (decide (partner = .ordinaryUniversity) || decide (partner = .publicVocationalSchool))

theorem publicVocationalPartnerRequiresAgreement :
    mustSignWrittenAgreement true true .publicVocationalSchool = true := by decide

example : mustSignWrittenAgreement true true .ordinaryUniversity = true := by decide
example : mustSignWrittenAgreement true true .other = false := by decide
example : mustSignWrittenAgreement true false .publicVocationalSchool = false := by decide
```

</details>

> 第三十七条　产业工人与企业发生劳动争议时，可以协商解决，或者依法申请调解、仲裁和诉讼。经济困难的产业工人和符合其他法定条件的产业工人，可以向政府法律援助机构申请法律援助。
> 市、县（区）总工会依法为劳动权益受到侵害的经济困难产业工人提供法律援助；为追讨欠薪的产业工人提供法律援助的，不受经济困难条件的限制。

[第 37 条 · 总工会提供劳动法律援助的经济困难条件 · 查看 Lean 形式化](宿迁市产业工人服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 总工会提供劳动法律援助的经济困难条件。劳动权益受到侵害的经济困难产业工人可获得市或县（区）总工会依法提供的援助；为追讨欠薪提供援助时适用经济困难例外。 -/
def qualifiesForUnionAidOnTheseGrounds
    (laborRightsViolated financialHardship pursuingUnpaidWages : Bool) : Bool :=
  (laborRightsViolated && financialHardship) || pursuingUnpaidWages

theorem unpaidWagesWaiveFinancialHardship (laborRightsViolated : Bool) :
    qualifiesForUnionAidOnTheseGrounds laborRightsViolated false true = true := by
  cases laborRightsViolated <;> decide

example : qualifiesForUnionAidOnTheseGrounds true true false = true := by decide
example : qualifiesForUnionAidOnTheseGrounds true false false = false := by decide
example : qualifiesForUnionAidOnTheseGrounds false true false = false := by decide
```

</details>

### [宿迁市优化涉企行政检查条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4)

索引公布日 2025-12-08，施行日 2026-02-01。

> 第九条　行政检查主体实施行政检查时，采取下列手段可以达到检查目的的，应当优先采用非现场方式：
> （一）通过政务数据、执法信息共享获取相关信息；
> （二）依托在线监管系统实现远程监控；
> （三）运用物联网、大数据等技术实施在线监测；
> （四）国家和省规定的其他非现场检查方式。

[第 9 条 · 涉企行政检查非现场方式的优先采用 · 查看 Lean 形式化](宿迁市优化涉企行政检查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉企行政检查非现场方式的优先采用。列举的非现场手段中存在能够达到检查目的的方式时，应优先采用非现场方式。 -/
def prioritizeRemoteInspection (dataSharing remoteMonitoring onlineMonitoring otherPrescribed : Bool) : Bool :=
  dataSharing || remoteMonitoring || onlineMonitoring || otherPrescribed

theorem onlineMonitoringSufficesForRemotePriority (dataSharing remoteMonitoring otherPrescribed : Bool) :
    prioritizeRemoteInspection dataSharing remoteMonitoring true otherPrescribed = true := by
  cases dataSharing <;> cases remoteMonitoring <;> rfl

example : prioritizeRemoteInspection false false true false = true := rfl
example : prioritizeRemoteInspection false false false false = false := rfl
```

</details>

> 第十九条　行政执法监督机关对违反国家、省和本条例规定实施的涉企行政检查行为，应当及时责令改正；对行政检查主体负责人或者相关责任人，进行公开约谈；对企业反映强烈、社会影响恶劣的，直接督办并予以通报曝光；对涉嫌违纪或者职务违法犯罪的，依法移送纪检监察机关。

[第 19 条 · 违规涉企行政检查的直接督办及通报曝光 · 查看 Lean 形式化](宿迁市优化涉企行政检查条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规涉企行政检查的直接督办及通报曝光。违规涉企行政检查同时引起企业强烈反映并产生恶劣社会影响时，直接督办并予以通报曝光。 -/
def requireDirectSupervisionAndDisclosure
    (violatingInspection strongEnterpriseFeedback severeSocialImpact : Bool) : Bool :=
  violatingInspection && strongEnterpriseFeedback && severeSocialImpact

theorem severeImpactCompletesEscalationTrigger (severeSocialImpact : Bool) :
    requireDirectSupervisionAndDisclosure true true severeSocialImpact = severeSocialImpact := rfl

example : requireDirectSupervisionAndDisclosure true true true = true := rfl
example : requireDirectSupervisionAndDisclosure true true false = false := rfl
example : requireDirectSupervisionAndDisclosure true false true = false := rfl
```

</details>

### [宿迁市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266)

索引公布日 2025-10-13，施行日 2025-10-13。

> 第十八条　业主委员会由五至十一人的单数成员组成，每届任期三至五年，委员可以连选连任。业主委员会主任、副主任在业主委员会委员中推选产生。

[第 18 条 · 委员会人数和任期 · 查看 Lean 形式化](宿迁市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会人数和任期。人数须为五至十一之间的单数，任期三至五年 -/
def committeeTermValid (members years : Nat) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 ∧ 3 ≤ years ∧ years ≤ 5

theorem committeeHasOddSize {members years : Nat} (h : committeeTermValid members years) :
    5 ≤ members ∧ members ≤ 11 ∧ members % 2 = 1 :=
  ⟨h.1, h.2.1, h.2.2.1⟩

example : committeeTermValid 11 5 := by unfold committeeTermValid; decide
example : ¬ committeeTermValid 10 5 := by unfold committeeTermValid; decide
example : ¬ committeeTermValid 7 2 := by unfold committeeTermValid; decide
```

</details>

> 第三十二条　前期物业服务合同期限未满，但业主大会召开会议并选聘物业服务企业的，自业主委员会与物业服务企业签订的物业服务合同生效之日起，前期物业服务合同终止。

[第 32 条 · 前期物业服务合同提前终止条件 · 查看 Lean 形式化](宿迁市住宅物业管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 前期物业服务合同提前终止条件。期限未满但业主大会选聘企业，业委会同企业所签新物业合同生效日起原合同终止 -/
def preliminaryPropertyContractTermination (preliminaryContractUnexpired selectedAtOwnersMeeting newContractSignedByCommitteeAndEnterprise newContractEffective : Bool) : Bool :=
  preliminaryContractUnexpired && selectedAtOwnersMeeting && newContractSignedByCommitteeAndEnterprise && newContractEffective

theorem preliminaryPropertyContractTerminationBoundary :
    preliminaryPropertyContractTermination true true true true = true ∧ preliminaryPropertyContractTermination true true true false = false := by decide

example : preliminaryPropertyContractTermination true true true true = true := by decide
example : preliminaryPropertyContractTermination true true true false = false := by decide
```

</details>

> 第四十条　新建物业应当由建设单位在物业管理区域内，按照不低于地上地下总建筑面积千分之四的比例（不低于一百平方米）配置物业服务用房，其中业主活动用房不低于三十平方米。

[第 40 条 · 新建物业的物业服务用房面积（整数平方米模型） · 查看 Lean 形式化](宿迁市住宅物业管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建物业的物业服务用房面积（整数平方米模型）。物业服务用房须同时达到地上地下总建筑面积的千分之四和一百平方米，业主活动用房至少三十平方米 -/
def newPropertySpaceValid (gross service activity : Nat) : Prop :=
  gross * 4 ≤ service * 1000 ∧ 100 ≤ service ∧ 30 ≤ activity ∧ activity ≤ service

theorem newPropertySpaceMeetsThresholds {gross service activity : Nat}
    (h : newPropertySpaceValid gross service activity) :
    gross * 4 ≤ service * 1000 ∧ 100 ≤ service ∧ 30 ≤ activity :=
  ⟨h.1, h.2.1, h.2.2.1⟩

example : newPropertySpaceValid 25000 100 30 := by unfold newPropertySpaceValid; decide
example : ¬ newPropertySpaceValid 25001 100 30 := by unfold newPropertySpaceValid; decide
example : ¬ newPropertySpaceValid 10000 99 30 := by unfold newPropertySpaceValid; decide
```

</details>

### [宿迁市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea)

索引公布日 2025-02-05，施行日 2025-07-01。

> 第二十六条　违反本条例第十二条第一款规定，养犬人未按照规定办理养犬登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并督促其在规定的期限内办理登记；逾期仍不办理的，没收犬只。
> 违反本条例第十六条第一款、第二款规定，养犬人未按照规定办理延续、变更登记的，由公安机关责令限期改正；逾期不改正的，处二百元以上一千元以下罚款，并督促其在规定的期限内办理延续、变更登记；逾期仍不办理的，吊销养犬登记证，没收犬只。

[第 26 条 · 公安机关对未按规定办理养犬登记、延续登记或变更登记的执法 · 查看 Lean 形式化](宿迁市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关对未按规定办理养犬登记、延续登记或变更登记的执法。责令限期改正后首次逾期的罚款为二百元至一千元。督促办理后再次逾期的，没收犬只，延续或变更登记案件同时吊销养犬登记证。 -/
inductive RegistrationKind where
  | initial | renewal | change

def registrationFineAllowed (firstOverdue : Bool) (fine : Nat) : Prop :=
  firstOverdue = true ∧ 200 ≤ fine ∧ fine ≤ 1000

def registrationConfiscation (firstOverdue stillOverdue : Bool) : Prop :=
  firstOverdue = true ∧ stillOverdue = true

def registrationRevocation (kind : RegistrationKind) (firstOverdue stillOverdue : Bool) : Prop :=
  registrationConfiscation firstOverdue stillOverdue ∧
    (kind = .renewal ∨ kind = .change)

theorem registrationConfiscationAndRevocation (kind : RegistrationKind)
    (firstOverdue stillOverdue : Bool) :
    registrationRevocation kind firstOverdue stillOverdue ↔
      firstOverdue = true ∧ stillOverdue = true ∧ (kind = .renewal ∨ kind = .change) := by
  exact and_assoc

example : registrationFineAllowed true 1000 := by
  unfold registrationFineAllowed
  decide

example : ¬ registrationFineAllowed true 1001 := by
  unfold registrationFineAllowed
  decide

example : registrationRevocation .change true true :=
  ⟨⟨rfl, rfl⟩, Or.inr rfl⟩

example : ¬ registrationRevocation .renewal true false := by
  intro h
  cases h.1.2
```

</details>

> 第三十二条　违反本条例规定，养犬人受到三次以上行政处罚或者具有违法饲养大型犬、烈性犬并伤害他人情形的，公安机关对养犬人三年内不予办理养犬登记。

[第 32 条 · 公安机关对违反本条例的养犬人的登记处理 · 查看 Lean 形式化](宿迁市养犬管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关对违反本条例的养犬人的登记处理。受行政处罚三次以上，或者违法饲养大型犬、烈性犬并伤害他人的，三年内不予办理养犬登记。 -/
def refusalDuringThreeYears (inPeriod unlawfulLargeOrFierceDog injuredOther : Bool)
    (penaltyCount : Nat) : Prop :=
  inPeriod = true ∧
    (3 ≤ penaltyCount ∨ (unlawfulLargeOrFierceDog = true ∧ injuredOther = true))

theorem threePenaltiesTriggerRefusal (unlawfulLargeOrFierceDog injuredOther : Bool)
    (penaltyCount : Nat) (h : 3 ≤ penaltyCount) :
    refusalDuringThreeYears true unlawfulLargeOrFierceDog injuredOther penaltyCount :=
  ⟨rfl, Or.inl h⟩

example : refusalDuringThreeYears true true true 0 := by
  unfold refusalDuringThreeYears
  decide

example : ¬ refusalDuringThreeYears true false true 2 := by
  unfold refusalDuringThreeYears
  decide
```

</details>

### [宿迁市农村公路条例](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c)

索引公布日 2022-12-05，施行日 2022-12-31。

> 第二十四条　农村公路养护按照养护作业性质分为日常养护和养护工程，其中日常养护包括日常巡查、日常保养和小修，养护工程包括预防养护、修复养护和应急养护工程。

[第 24 条 · 农村公路养护性质分类 · 查看 Lean 形式化](宿迁市农村公路条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村公路养护性质分类。日常养护包括巡查保养和小修，养护工程包括预防修复及应急工程 -/
def ruralRoadMaintenanceClassification (ruralRoad routineClass inspection servicing minorRepair projectClass preventiveProject restorationProject emergencyProject : Bool) : Bool :=
  ruralRoad && ((routineClass && (inspection || servicing || minorRepair)) || (projectClass && (preventiveProject || restorationProject || emergencyProject)))

theorem ruralRoadMaintenanceClassificationBoundary :
    ruralRoadMaintenanceClassification true true true true true true true true true = true ∧ ruralRoadMaintenanceClassification false true true true true true true true true = false := by decide

example : ruralRoadMaintenanceClassification true true true true true true true true true = true := by decide
example : ruralRoadMaintenanceClassification false true true true true true true true true = false := by decide
```

</details>

> 第二十六条　县道的日常养护应当采用专业化养护方式。
> 乡道、村道的日常养护应当采用专业化与群众性相结合方式养护。路面灌缝、浅坑填补、路肩覆土、设施修补等轻微损坏的恢复，可以采取群众性养护方式进行。

[第 26 条 · 日常养护方式 · 查看 Lean 形式化](宿迁市农村公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常养护方式。县道须采用专业化日常养护。乡村道一般须结合专业和群众养护，轻微损坏恢复可由群众养护。 -/
inductive Art26Road where
  | county | township | village

inductive Art26Mode where
  | professional | combined | publicOnly

def art26DailyMode (road : Art26Road) (minorRepair : Bool) (mode : Art26Mode) : Bool :=
  match road, mode with
  | .county, .professional => true
  | .county, _ => false
  | _, .combined => true
  | _, .publicOnly => minorRepair
  | _, .professional => false

theorem art26_publicOnly_iff (road : Art26Road) (minorRepair : Bool) :
    art26DailyMode road minorRepair .publicOnly = true ↔
      (road = .township ∨ road = .village) ∧ minorRepair = true := by
  cases road <;> cases minorRepair <;> simp [art26DailyMode]

example : art26DailyMode .township true .publicOnly = true := rfl
example : art26DailyMode .village false .publicOnly = false := rfl
example : art26DailyMode .county true .publicOnly = false := rfl
```

</details>

> 第三十条　为满足群众生产、生活需要，确需在县道、乡道上增设或者改造平面交叉道口的，应当依法办理审批手续；在村道上增设或者改造平面交叉道口的，应当符合国土空间规划和公路工程技术标准，保障公路安全，建设单位应当征求村民委员会意见，并与乡镇人民政府签订协议。

[第 30 条 · 村道平面交叉道口 · 查看 Lean 形式化](宿迁市农村公路条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村道平面交叉道口。村道道口增设或改造须符合国土空间规划和公路工程技术标准、保障公路安全、征求村民委员会意见，并与乡镇人民政府签订协议。 -/
def art30VillageCrossing (plan standard roadSafety villageConsultation townAgreement : Bool) : Bool :=
  plan && standard && roadSafety && villageConsultation && townAgreement

theorem art30_villageCrossing_iff (p s r v t : Bool) :
    art30VillageCrossing p s r v t = true ↔
      p = true ∧ s = true ∧ r = true ∧ v = true ∧ t = true := by
  simp [art30VillageCrossing, Bool.and_eq_true, and_assoc]

example : art30VillageCrossing true true true true true = true := rfl
example : art30VillageCrossing true true true true false = false := rfl
```

</details>

### [宿迁市农村水体管护条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d)

索引公布日 2026-01-28，施行日 2026-06-01。

> 第三条　本条例所称农村水体，是指中心城区以外的行政村、自然村以及乡镇人民政府、街道办事处所在地居民委员会范围内，自然形成或者人工修建的水体，包括小水沟、小水塘、小渠、小河流等，已经纳入县级以上水行政主管部门河道管理名录的河道除外。
> 本条例所称农村水体管护，是指对农村水体进行的日常巡查、保洁清淤、设施维护、污染防治、生态修复以及水质监测等维护管理活动。

[第 3 条 · 第一款农村水体定义 · 查看 Lean 形式化](宿迁市农村水体管护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款农村水体定义。中心城区以外规定居民点范围内自然形成或人工修建的水体计入范围，已纳入县级以上水行政主管部门河道管理名录的河道除外 -/
inductive WaterOrigin where
  | natural | artificial
  deriving DecidableEq

def ruralWaterBody (outsideCentralArea inListedSettlement listedChannel : Bool)
    (origin : WaterOrigin) : Bool :=
  outsideCentralArea && inListedSettlement && !listedChannel &&
    match origin with
    | .natural => true
    | .artificial => true

theorem listedChannelsExcluded (outsideCentralArea inListedSettlement : Bool)
    (origin : WaterOrigin) :
    ruralWaterBody outsideCentralArea inListedSettlement true origin = false := by
  cases outsideCentralArea <;> cases inListedSettlement <;> rfl

example : ruralWaterBody true true false .artificial = true := rfl
example : ruralWaterBody true true true .natural = false := rfl
example : ruralWaterBody false true false .natural = false := rfl
```

</details>

> 第四条　下列农村水体应当纳入管护范围：
> （一）饮用水源及其关联水体；
> （二）生产型水体，包括具有农田灌溉、排涝功能的沟渠，用于农业蓄水、抗旱的塘坝，以及人工开挖的种植、养殖塘口等；
> （三）生态型水体，包括本土水生生物栖息的自然小河流等；
> （四）景观型水体，包括美化村容村貌、兼具调蓄功能的村庄景观塘等；
> （五）其他依法应当管护的农村水体。

[第 4 条 · 管护范围 · 查看 Lean 形式化](宿迁市农村水体管护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管护范围。属于农村水体且至少符合一项列明类别或其他法定管护条件的水体应纳入管护 -/
def mustIncludeInManagement (rural drinking related production ecology landscape
    otherwiseRequired : Bool) : Bool :=
  rural && (drinking || related || production || ecology || landscape || otherwiseRequired)

theorem landscapeAloneSuffices (drinking related production ecology otherwiseRequired : Bool) :
    mustIncludeInManagement true drinking related production ecology true otherwiseRequired =
      true := by
  simp [mustIncludeInManagement]

example : mustIncludeInManagement true false false false false true false = true := rfl
example : mustIncludeInManagement false false false false false true false = false := rfl
example : mustIncludeInManagement true false false false false false false = false := rfl
```

</details>

### [宿迁市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc)

索引公布日 2024-12-10，施行日 2025-01-01。

> 第十八条　农贸市场开办者应当履行下列安全生产责任：
> （一）配置符合标准的消防设施、视频安防监控设备和防冲撞装置，并定期组织检验、维修，保持设施、设备正常运行；
> （二）制定并落实农贸市场建（构）筑物，客货梯、燃气管道等特种设备的安全管理制度；
> （三）定期对生产安全事故隐患进行排查治理，如实记录事故隐患排查治理情况，向从业人员通报并在农贸市场内公布；
> （四）制定生产安全事故应急救援预案，定期组织开展应急培训和应急演练，保持消防通道畅通；
> （五）法律、法规规定的其他安全生产责任。

[第 18 条 · 开办者的排查记录及公示义务 · 查看 Lean 形式化](宿迁市农贸市场管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开办者的排查记录及公示义务。农贸市场开办者定期排查治理隐患、如实记录并向从业人员通报及在市场内公布 -/
def marketHazardDisclosure (marketOperator regularHazardReviews accurateRecords workersNotified marketDisclosure : Bool) : Bool :=
  marketOperator && regularHazardReviews && accurateRecords && workersNotified && marketDisclosure

theorem marketHazardDisclosureBoundary :
    marketHazardDisclosure true true true true true = true ∧ marketHazardDisclosure true true true true false = false := by decide

example : marketHazardDisclosure true true true true true = true := by decide
example : marketHazardDisclosure true true true true false = false := by decide
```

</details>

> 第二十四条　农贸市场内不得销售、贮存、屠宰国家和省规定禁止交易的野生动物。

[第 24 条 · 农贸市场野生动物禁售禁储禁宰 · 查看 Lean 形式化](宿迁市农贸市场管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场野生动物禁售禁储禁宰。农贸市场内不得销售贮存屠宰国家和省规定禁止交易的野生动物 -/
def wildlifeTradeProhibition (inMarket nationallyOrProvinciallyBanned sale storage slaughter : Bool) : Bool :=
  inMarket && nationallyOrProvinciallyBanned && (sale || storage || slaughter)

theorem wildlifeTradeProhibitionBoundary :
    wildlifeTradeProhibition true true true true true = true ∧ wildlifeTradeProhibition true false true true true = false := by decide

example : wildlifeTradeProhibition true true true true true = true := by decide
example : wildlifeTradeProhibition true false true true true = false := by decide
```

</details>

> 第二十五条　场内经营者、消费者进入农贸市场，应当遵守农贸市场管理规定，服从管理，在指定的区域内停放车辆。
> 进入农贸市场装卸货物的车辆，应当按照农贸市场有关规定在指定的时间和区域进行装卸。除装卸货物外的其他车辆不得驶入农贸市场经营区域。

[第 25 条 · 机动车驶入经营区域和装卸 · 查看 Lean 形式化](宿迁市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车驶入经营区域和装卸。区分装卸车辆与其他车辆，装卸还须符合指定时间和区域 -/
def marketVehicleComplies (entersBusinessArea handlesCargo atSpecifiedTime inSpecifiedZone : Bool) : Bool :=
  (!entersBusinessArea || handlesCargo) &&
    (!handlesCargo || (atSpecifiedTime && inSpecifiedZone))

theorem marketLoadingConditions :
    marketVehicleComplies true true true true = true ∧
    (∀ time zone, marketVehicleComplies true false time zone = false) := by
  constructor
  · rfl
  · intro time zone
    rfl

example : marketVehicleComplies false true true true = true := rfl
example : marketVehicleComplies true true false true = false := rfl
example : marketVehicleComplies true true true false = false := rfl
```

</details>

> 第二十六条　农贸市场应当设置适当区域，用于农民销售自产食用农产品。以零售为主的农贸市场设置的专用区域不少于总营业面积的百分之六，并为农民经营提供便利条件和服务。
> 入场销售的农民可以凭居民身份证或者其他有效证件直接入场经营，并服从农贸市场管理，遵守市场经营秩序，保证销售产品的质量安全。

[第 26 条 · 自产食用农产品销售区域 · 查看 Lean 形式化](宿迁市农贸市场管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自产食用农产品销售区域。农贸市场设置适当区域，以零售为主的市场另须达到总营业面积的百分之六并提供便利条件和服务 -/
def farmerSalesAreaComplies (primarilyRetail suitableArea providesSupport : Bool)
    (dedicatedArea totalBusinessArea : Nat) : Bool :=
  suitableArea &&
    (!primarilyRetail || (decide (6 * totalBusinessArea ≤ 100 * dedicatedArea) && providesSupport))

theorem retailMarketAreaThreshold :
    farmerSalesAreaComplies true true true 13 230 = false ∧
    farmerSalesAreaComplies true true true 14 230 = true := by decide

example : farmerSalesAreaComplies true true true 6 100 = true := rfl
example : farmerSalesAreaComplies true true false 6 100 = false := rfl
example : farmerSalesAreaComplies false false true 6 100 = false := rfl
```

</details>

### [宿迁市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9)

索引公布日 2024-04-03，施行日 2024-04-15。

> 第三十八条　列入常务委员会会议议程的地方性法规案，除特殊情况外，应当在会议举行的十日前将法规草案及其说明、必要的参阅资料发给常务委员会组成人员。
> 常务委员会组成人员应当认真研究法规草案，听取人民群众的意见和建议，参加统一组织的调研等活动，做好审议发言准备。
> 常务委员会会议审议地方性法规案时，应当安排必要的时间，保证常务委员会组成人员充分发表意见。

[第 38 条 · 第一款常务委员会会议材料提前送交 · 查看 Lean 形式化](宿迁市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款常务委员会会议材料提前送交。列入议程的地方性法规案，除特殊情况外，应在会议举行的十日前向常务委员会组成人员送交草案、说明及必要参阅资料。模型采用以日计的提前量。 -/
def ordinaryAgendaMaterialsCompliant
    (daysBefore : Nat) (draft explanation references sentToMembers : Bool) : Bool :=
  decide (10 ≤ daysBefore) && draft && explanation && references && sentToMembers

def agendaMaterialsRequirement
    (onAgenda special : Bool) (daysBefore : Nat)
    (draft explanation references sentToMembers : Bool) : Bool :=
  !onAgenda || special ||
    ordinaryAgendaMaterialsCompliant daysBefore draft explanation references sentToMembers

theorem ordinaryAgendaMaterialsAtTenDays :
    agendaMaterialsRequirement true false 10 true true true true = true := by decide

example : agendaMaterialsRequirement true false 9 true true true true = false := by decide
example : agendaMaterialsRequirement true false 10 true false true true = false := by decide
example : agendaMaterialsRequirement true true 9 true true true true = true := by decide
```

</details>

> 第五十一条　列入常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当书面说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。

[第 51 条 · 交付表决前撤回导致审议终止 · 查看 Lean 形式化](宿迁市制定地方性法规条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回导致审议终止。已列入常务委员会会议议程的法规案，提案人在交付表决前要求撤回，书面说明理由，经主任会议同意并向常务委员会报告后，审议即行终止。 -/
def withdrawalEndsDeliberation
    (onAgenda beforeVote requested writtenReasons directorsApproved committeeNotified : Bool) : Bool :=
  onAgenda && beforeVote && requested && writtenReasons && directorsApproved && committeeNotified

theorem withdrawalWithoutReportDoesNotEndDeliberation :
    withdrawalEndsDeliberation true true true true true false = false := by decide

example : withdrawalEndsDeliberation true true true true true true = true := by decide
example : withdrawalEndsDeliberation true false true true true true = false := by decide
```

</details>

### [宿迁市古黄河马陵河西民便河水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十四条　城镇污水管网覆盖区域内的生活污水应当排入城镇污水管网；城镇污水管网尚未覆盖区域的生活污水应当采取分散式处理措施处理达标后排放。

[第 14 条 · 生活污水排放 · 查看 Lean 形式化](宿迁市古黄河马陵河西民便河水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活污水排放。按城镇污水管网是否覆盖区分排入管网和分散达标处理。 -/
def domesticDischargeCompliant (covered entersNetwork dispersed meetsStandard : Bool) : Bool :=
  if covered then entersNetwork else dispersed && meetsStandard

theorem uncoveredNeedsStandard (entersNetwork dispersed : Bool) :
    domesticDischargeCompliant false entersNetwork dispersed false = false := by
  cases dispersed <;> rfl

example : domesticDischargeCompliant false false true true = true := rfl
example : domesticDischargeCompliant true false true true = false := rfl
```

</details>

> 第二十六条　古黄河、马陵河、西民便河沿线实行排污许可重点管理的企业事业单位和其他生产经营者，应当依法安装、使用和维护水污染物排放自动监测设备，并与生态环境主管部门的监控设备联网，保证自动监测设备正常运行，保存原始监测记录；使用有动力水污染治理设施的，还应当安装用电情况在线监控系统。

[第 26 条 · 排污许可重点管理者的监测义务 · 查看 Lean 形式化](宿迁市古黄河马陵河西民便河水环境保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排污许可重点管理者的监测义务。在已安装、使用、维护自动监测设备且保证运行、保存原始记录的前提下检查联网及用电在线监控。 -/
def monitoringCompliant (connected powered electricityMonitoring : Bool) : Bool :=
  connected && (!powered || electricityMonitoring)

theorem poweredFacilityNeedsElectricityMonitoring :
    monitoringCompliant true true false = false := rfl

example : monitoringCompliant true false false = true := rfl
example : monitoringCompliant false true true = false := rfl
```

</details>

### [宿迁市城市快速路管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad)

索引公布日 2025-06-09，施行日 2025-12-01。

> 第九条　城市快速路的养护、维修单位，应当严格按照国家和省相关技术规范和操作规程，定期对城市快速路进行养护、维修，及时消除安全隐患，确保养护、维修工程质量。

[第 9 条 · 城市快速路养护维修单位的履责要求 · 查看 Lean 形式化](宿迁市城市快速路管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市快速路养护维修单位的履责要求。养护维修单位须遵守国家和省有关规范规程，定期养护维修，及时消除安全隐患并确保工程质量。 -/
def expresswayMaintenanceCompliant
    (followsNationalRules followsProvincialRules hasPeriodicMaintenance
      timelyRemovesHazards assuresWorkQuality : Bool) : Bool :=
  followsNationalRules && followsProvincialRules && hasPeriodicMaintenance &&
    timelyRemovesHazards && assuresWorkQuality

theorem periodicMaintenanceRequired :
    expresswayMaintenanceCompliant true true false true true = false := by decide

example : expresswayMaintenanceCompliant true true true true true = true := by decide
example : expresswayMaintenanceCompliant true true true true false = false := by decide
```

</details>

> 第十四条　进入城市快速路的车辆，遇雨、雾、路面结冰或者其他有碍正常行驶的情况时，应当减速行驶并加大行车间距。
> 进入城市快速路的车辆，能见度低于二百米时，应当开启雾灯和防眩目近光灯、示廓灯、前后位灯，时速不得超过五十公里，与同一车道内前车保持安全行车间距；能见度低于五十米时，还应当开启危险报警闪光灯，以不超过二十公里的时速就近驶离城市快速路。

[第 14 条 · 第二款能见度限速与驶离要求 · 查看 Lean 形式化](宿迁市城市快速路管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款能见度限速与驶离要求。进入快速路的车辆在能见度低于二百米时限速五十公里；低于五十米时限速二十公里，并须就近驶离 -/
def visibilitySpeedExitOK (visibilityMetres speedKph : Nat) (leavesAtNearestExit : Bool) : Bool :=
  if visibilityMetres < 50 then
    decide (speedKph ≤ 20) && leavesAtNearestExit
  else if visibilityMetres < 200 then
    decide (speedKph ≤ 50)
  else
    true

theorem veryLowVisibilityRejectsSpeed21 (visibilityMetres : Nat) (h : visibilityMetres < 50)
    (leaves : Bool) : visibilitySpeedExitOK visibilityMetres 21 leaves = false := by
  simp [visibilitySpeedExitOK, h]

example : visibilitySpeedExitOK 50 50 false = true := by decide
example : visibilitySpeedExitOK 49 20 false = false := by decide
example : visibilitySpeedExitOK 49 20 true = true := by decide
```

</details>

> 第十八条　违反本条例第十二条第一款规定，行人进入城市快速路的，由公安机关交通管理部门处警告或者二十元罚款；驾驶非机动车进入城市快速路行驶的，由公安机关交通管理部门对驾驶人处五十元罚款；驾驶其他禁止在城市快速路通行的车辆进入城市快速路行驶的，由公安机关交通管理部门对驾驶人处一百元罚款。

[第 18 条 · 三类违规进入行为的处罚 · 查看 Lean 形式化](宿迁市城市快速路管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三类违规进入行为的处罚。行人违规进入可处警告或罚款二十元，非机动车驾驶人罚款五十元，其他禁行车辆驾驶人罚款一百元 -/
inductive ProhibitedEntry where
  | pedestrian
  | nonMotorDriver
  | otherProhibitedDriver

inductive EntryPenalty where
  | warning
  | fine (yuan : Nat)
  deriving DecidableEq

def entryPenaltyAllowed (entry : ProhibitedEntry) (penalty : EntryPenalty) : Prop :=
  match entry with
  | .pedestrian => penalty = .warning ∨ penalty = .fine 20
  | .nonMotorDriver => penalty = .fine 50
  | .otherProhibitedDriver => penalty = .fine 100

theorem nonMotorFineExactlyFifty (penalty : EntryPenalty) :
    entryPenaltyAllowed .nonMotorDriver penalty ↔ penalty = .fine 50 := by
  rfl

example : entryPenaltyAllowed .pedestrian .warning := by
  unfold entryPenaltyAllowed
  decide
example : ¬ entryPenaltyAllowed .otherProhibitedDriver (.fine 50) := by
  unfold entryPenaltyAllowed
  decide
```

</details>

### [宿迁市城市管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb)

索引公布日 2021-12-13，施行日 2022-05-01。

> 第十五条　已建设综合管廊的区域，规划入廊的各类管线应当按照相关技术标准全部入廊，综合管廊以外区域不得建设已规划入廊的管线。

[第 15 条 · 已建综合管廊区域内规划入廊的管线 · 查看 Lean 形式化](宿迁市城市管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已建综合管廊区域内规划入廊的管线。已建综合管廊区域的规划入廊管线须按标准全部入廊，禁止在廊外建设。 -/
def corridorPlacementAllowed (corridorBuilt plannedForCorridor fullyInside
    meetsStandards constructionOutside : Bool) : Bool :=
  !(corridorBuilt && plannedForCorridor) ||
    (fullyInside && meetsStandards && !constructionOutside)

theorem plannedPipelineMustEnterCorridor (inside standards outside : Bool) :
    corridorPlacementAllowed true true inside standards outside =
      (inside && standards && !outside) := by
  rfl

example : corridorPlacementAllowed true true true true false = true := by decide
example : corridorPlacementAllowed true true true true true = false := by decide
```

</details>

> 第二十一条　依附城市道路、轨道交通等建设的管线，应当与主体工程同步规划、同步设计、同步建设、同步验收。
> 不能同步敷设的，经住房和城乡建设、交通运输等主管部门同意后，可以暂缓敷设，但应当按照规划要求预留管位，路口应当预留管线过路通道。

[第 21 条 · 依附城市道路、轨道交通等建设的管线暂缓敷设 · 查看 Lean 形式化](宿迁市城市管线管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依附城市道路、轨道交通等建设的管线暂缓敷设。不能同步敷设且获主管部门同意的，可以暂缓，但应按规划预留管位，并在路口预留过路通道。 -/
def deferredLayingAllowed (cannotLayTogether authorityConsent reservedPosition
    intersection reservedCrossing : Bool) : Bool :=
  cannotLayTogether && authorityConsent && reservedPosition &&
    (!intersection || reservedCrossing)

theorem deferredLayingAtIntersectionRequiresReservations
    (position crossing : Bool) :
    deferredLayingAllowed true true position true crossing =
      (position && crossing) := by
  cases position <;> cases crossing <;> decide

example : deferredLayingAllowed true true true true true = true := by decide
example : deferredLayingAllowed true true true true false = false := by decide
example : deferredLayingAllowed true true true false false = true := by decide
```

</details>

### [宿迁市城市绿地保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593)

索引公布日 2016-10-10。

> 第十四条　永久保护绿地的性质和用途不得改变，因国家重大工程建设项目确需改变其性质或者用途的，由市、县人民政府提出议案，提请本级人民代表大会常务委员会批准。
> 除因城市总体规划调整外，重点保护绿地的性质和用途不得改变。
> 因重要市政基础设施、公共设施建设项目需要改变一般保护绿地的性质或者用途的，由市、县规划行政主管部门会同同级绿化行政主管部门提出方案，报本级人民政府批准。

[第 14 条 · 第一款永久保护绿地 · 查看 Lean 形式化](宿迁市城市绿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款永久保护绿地。因国家重大工程确需变更的，须由相应的市、县人民政府提出议案并经本级人大常委会批准 -/
def permanentChangeException (necessaryMajorNationalProject governmentProposal standingCommitteeApproval : Bool) : Bool :=
  necessaryMajorNationalProject && governmentProposal && standingCommitteeApproval

theorem permanentChangeFailsWithoutApproval (necessaryMajorNationalProject governmentProposal : Bool) :
    permanentChangeException necessaryMajorNationalProject governmentProposal false = false := by
  cases necessaryMajorNationalProject <;> cases governmentProposal <;> decide

example : permanentChangeException true true true = true := by decide
example : permanentChangeException true false true = false := by decide
```

</details>

> 第二十四条　居住区内的树木生长严重影响居民采光、通风或者安全，居民提出修剪申请的，养护主体应当按照相关技术规范组织修剪。

[第 24 条 · 居住区树木修剪申请 · 查看 Lean 形式化](宿迁市城市绿地保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居住区树木修剪申请。居住区树木严重影响采光、通风或安全且居民提出申请时，养护主体应当按相关技术规范组织修剪 -/
def pruningDuty (residentialTree severeLighting severeVentilation severeSafety residentApplication : Bool) : Bool :=
  residentialTree && (severeLighting || severeVentilation || severeSafety) && residentApplication

theorem pruningDutyRequiresResidentApplication (residentialTree lighting ventilation safety : Bool) :
    pruningDuty residentialTree lighting ventilation safety false = false := by
  simp [pruningDuty]

example : pruningDuty true false true false true = true := by decide
example : pruningDuty true false false false true = false := by decide
```

</details>

### [宿迁市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f)

索引公布日 2023-12-12，施行日 2024-01-01。

> 第十条　大运河文化遗产保护名录应当包括文化遗产名称、类别、保护范围、保护措施、传承和利用方式、保护责任人以及相关禁止性行为等。
> 市文化广电和旅游（文物）部门应当会同自然资源和规划、水利、工业和信息化、住房和城乡建设等部门以及大运河文化遗产所在地县（区）人民政府，定期组织普查、编制和修订保护名录，经市人民政府批准后向社会公布。

[第 10 条 · 保护名录公布的批准程序 · 查看 Lean 形式化](宿迁市大运河文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录公布的批准程序。大运河文化遗产保护名录应经市人民政府批准后向社会公布。 -/
def catalogReleaseOrder (municipalApprovalAt : Option Nat) (releaseAt : Nat) : Bool :=
  match municipalApprovalAt with
  | some approvalAt => decide (approvalAt < releaseAt)
  | none => false

theorem catalogReleaseAfterMunicipalApproval (approvalAt releaseAt : Nat) :
    catalogReleaseOrder (some approvalAt) releaseAt = true ↔ approvalAt < releaseAt := by
  simp [catalogReleaseOrder]

example : catalogReleaseOrder (some 1) 2 = true := by decide
example : catalogReleaseOrder (some 2) 2 = false := by decide
example : catalogReleaseOrder none 2 = false := by decide
```

</details>

> 第十二条　本市实行大运河文化遗产保护专家咨询论证制度。大运河文化遗产宿迁段沿线县（区）人民政府及其有关部门在制定保护规划、审批文物保护方案、进行工程建设，或者决定其他涉及大运河文化遗产的重大事项前，应当征求专家意见。

[第 12 条 · 征求专家意见的适用情形 · 查看 Lean 形式化](宿迁市大运河文化遗产保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征求专家意见的适用情形。沿线县（区）政府及有关部门办理保护规划制定、文物保护方案审批、工程建设或其他涉及大运河文化遗产的重大事项前须征求专家意见。 -/
inductive HeritageMatter where
  | protectionPlan
  | monumentProtectionApproval
  | construction
  | other (major relatesToHeritage : Bool)

def expertConsultationRequired (coveredAuthority : Bool) (matter : HeritageMatter) : Bool :=
  coveredAuthority && (match matter with
    | .protectionPlan | .monumentProtectionApproval | .construction => true
    | .other major relatesToHeritage => major && relatesToHeritage)

theorem otherMatterTriggersExpertConsultation (coveredAuthority major relates : Bool) :
    expertConsultationRequired coveredAuthority (.other major relates) = true ↔
      coveredAuthority = true ∧ major = true ∧ relates = true := by
  simp [expertConsultationRequired]

example : expertConsultationRequired true .construction = true := by decide
example : expertConsultationRequired true (.other true true) = true := by decide
example : expertConsultationRequired true (.other true false) = false := by decide
example : expertConsultationRequired false .protectionPlan = false := by decide
```

</details>

### [宿迁市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318)

索引公布日 2023-06-13，施行日 2023-10-01。

> 第二十三条　生产经营单位应当按照国家规定提取和使用安全生产费用，确保本单位应当具备的安全生产条件所必需的资金投入，专项用于保障和改善安全生产条件，并将安全生产费用纳入年度生产经营计划和财务预算，不得挪作他用，并对由于安全生产所必需的资金投入不足导致的后果承担责任。

[第 23 条 · 年度计划与预算 · 查看 Lean 形式化](宿迁市安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度计划与预算。安全生产费用应同时纳入年度生产经营计划和财务预算，不得挪作他用。 -/
def safetyBudgetCompliant (inAnnualPlan inBudget diverted : Bool) : Bool :=
  inAnnualPlan && inBudget && !diverted

theorem diversionDefeatsBudgetCompliance (inAnnualPlan inBudget : Bool) :
    safetyBudgetCompliant inAnnualPlan inBudget true = false := by
  cases inAnnualPlan <;> cases inBudget <;> decide

example : safetyBudgetCompliant true true false = true := by decide
example : safetyBudgetCompliant true false false = false := by decide
example : safetyBudgetCompliant true true true = false := by decide
```

</details>

> 第二十九条　未经依法取得土地、规划建设等许可，或者擅自改扩建、变动承重结构的自建房，不得用于生产经营活动。
> 经营性自建房改建、扩建应当依法办理规划、建设等审批手续，并按照有关法律法规和工程建设标准进行设计和施工，经竣工验收合格后方可使用。

[第 29 条 · 经营性自建房改扩建后的使用条件 · 查看 Lean 形式化](宿迁市安全生产条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营性自建房改扩建后的使用条件。经营性自建房改建、扩建后使用须依法审批、依规设计施工并通过竣工验收。 -/
def alteredPremisesUseConditions (approved compliantWork accepted : Bool) : Bool :=
  approved && compliantWork && accepted

theorem useAfterAlterationRequiresAcceptance (approved compliantWork : Bool) :
    alteredPremisesUseConditions approved compliantWork false = false := by
  cases approved <;> cases compliantWork <;> decide

example : alteredPremisesUseConditions true true true = true := by decide
example : alteredPremisesUseConditions true true false = false := by decide
example : alteredPremisesUseConditions false true true = false := by decide
```

</details>

> 第三十二条　涉及贮罐、粮仓、地下管道等有限空间的生产经营单位，应当建立健全与本单位有限空间作业实际相适应的风险辨识管控、现场作业管理、教育培训、应急处置等安全管理制度和操作规程，并作为本单位安全管理重点事项。

[第 32 条 · 涉及有限空间企业安全管理职责 · 查看 Lean 形式化](宿迁市安全生产条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及有限空间企业安全管理职责。相关单位按实际制定安全管理制度及规程，并将有限空间作业列为重点管理事项 -/
def confinedWorkManagementResponsibility (productionOrBusinessUnit confinedSpaceWork tailoredSafetySystem priorityManagement : Bool) : Bool :=
  productionOrBusinessUnit && confinedSpaceWork && tailoredSafetySystem && priorityManagement

theorem confinedWorkManagementResponsibilityBoundary :
    confinedWorkManagementResponsibility true true true true = true ∧ confinedWorkManagementResponsibility true true true false = false := by decide

example : confinedWorkManagementResponsibility true true true true = true := by decide
example : confinedWorkManagementResponsibility true true true false = false := by decide
```

</details>

### [宿迁市工业固体废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十一条　在生态保护红线区域、永久基本农田集中区域、大运河宿迁段核心监控区和其他需要特别保护的区域，禁止建设工业固体废物集中贮存、利用、处置的设施、场所。

[第 11 条 · 工业固体废物集中设施和场所的选址限制 · 查看 Lean 形式化](宿迁市工业固体废物污染环境防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业固体废物集中设施和场所的选址限制。四类特别保护区域内禁止建设工业固体废物集中贮存、利用或处置设施、场所。 -/
def constructionProhibited
    (centralIndustrialWasteSite inEcologicalRedline inConcentratedPermanentFarmland
      inCanalCoreZone inOtherSpecialProtectionZone : Bool) : Bool :=
  centralIndustrialWasteSite &&
    (inEcologicalRedline || inConcentratedPermanentFarmland ||
      inCanalCoreZone || inOtherSpecialProtectionZone)

theorem canalCoreZoneConstructionProhibited :
    constructionProhibited true false false true false = true := by decide

example : constructionProhibited true false true false false = true := by decide
example : constructionProhibited true false false false false = false := by decide
example : constructionProhibited false true true true true = false := by decide
```

</details>

> 第十六条　利用、处置工业固体废物的单位，应当对拟接收的工业固体废物设置接收条件，接收前根据接收条件和委托合同对工业固体废物的种类、特性、数量等相关信息进行核验，不符合接收条件、合同约定的不得接收。
> 利用、处置工业危险废物的单位，核验时还应当对工业危险废物进行危险特性分析。

[第 16 条 · 接收前核验 · 查看 Lean 形式化](宿迁市工业固体废物污染环境防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接收前核验。核验拟接收废物是否同时满足接收条件和合同约定，工业危险废物还须进行危险特性分析 -/
def receptionBlocked (meetsReceptionConditions meetsContract : Bool) : Bool :=
  !meetsReceptionConditions || !meetsContract

def preAcceptanceVerificationComplete
    (informationVerified industrialHazardous hazardCharacteristicsAnalyzed : Bool) : Bool :=
  informationVerified && (!industrialHazardous || hazardCharacteristicsAnalyzed)

theorem receptionBlockedOnMismatch (conditions contract : Bool) :
    receptionBlocked conditions contract = true ↔
      conditions = false ∨ contract = false := by
  cases conditions <;> cases contract <;> decide

example : receptionBlocked true false = true ∧
    preAcceptanceVerificationComplete true true true = true := by decide

example : receptionBlocked true true = false ∧
    preAcceptanceVerificationComplete true true false = false := by decide
```

</details>

> 第二十六条　具备下列情形之一的单位，市生态环境主管部门应当将其列为环境风险重点管控单位：
> （一）年产生工业危险废物一百吨以上；
> （二）具有工业危险废物自行利用处置设施；
> （三）持有危险废物经营许可证；
> （四）三年内发生较大及以上工业危险废物突发环境事件；
> （五）其他依法需要列为环境风险重点管控单位。
> 对前款规定的环境风险重点管控单位，生态环境主管部门可以通过增加检查频次、开展现场检查等方式，加强监督检查。

[第 26 条 · 重点管控单位列入标准 · 查看 Lean 形式化](宿迁市工业固体废物污染环境防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管控单位列入标准。市生态环境主管部门遇五类情形之一即应列入，年产量标准为一百吨及以上 -/
def mustListForEnvironmentalRisk (annualHazardousWasteTonnes : Rat)
    (hasOwnTreatmentFacilities hasHazardousWastePermit
      hadQualifyingIncidentWithinThreeYears otherwiseRequiredByLaw : Bool) : Bool :=
  decide (100 ≤ annualHazardousWasteTonnes) || hasOwnTreatmentFacilities ||
    hasHazardousWastePermit || hadQualifyingIncidentWithinThreeYears ||
    otherwiseRequiredByLaw

theorem riskListingAtOneHundredTonnes
    (ownFacilities permit recentIncident otherGround : Bool) :
    mustListForEnvironmentalRisk 100 ownFacilities permit recentIncident otherGround =
      true := by
  rfl

example : mustListForEnvironmentalRisk 100 false false false false = true := by decide
example : mustListForEnvironmentalRisk 99 false false false false = false := by decide
example : mustListForEnvironmentalRisk 0 false true false false = true := by decide
```

</details>

### [宿迁市户外广告设施和店招标牌管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30)

索引公布日 2024-12-10，施行日 2025-01-01。

> 第十五条　申请设置户外广告设施，由载体所有权人或者使用权人提出。

[第 15 条 · 设置申请人资格 · 查看 Lean 形式化](宿迁市户外广告设施和店招标牌管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设置申请人资格。户外广告载体所有权人或使用权人提出设置申请 -/
def outdoorAdvertisingApplicationStanding (outdoorAdvertisingApplication carrierOwner holderOfUseRight : Bool) : Bool :=
  outdoorAdvertisingApplication && (carrierOwner || holderOfUseRight)

theorem outdoorAdvertisingApplicationStandingBoundary :
    outdoorAdvertisingApplicationStanding true true true = true ∧ outdoorAdvertisingApplicationStanding false true true = false := by decide

example : outdoorAdvertisingApplicationStanding true true true = true := by decide
example : outdoorAdvertisingApplicationStanding false true true = false := by decide
```

</details>

> 第二十二条　因举办文化、旅游、体育、公益活动或者商品交易、产品展销、节日庆典、房地产开发等需要申请设置临时户外广告设施的，申请人应当在拟设置临时户外广告设施前五日向有关管理部门提出，并提供下列材料：
> （一）申请表；
> （二）申请人身份证、营业执照或者其他能证明主体资格合法有效的证件；
> （三）申请人的信用承诺；
> （四）临时户外广告设施设置形式、范围和期限的书面说明。

[第 22 条 · 活动所需临时户外广告设施的申请时间与材料 · 查看 Lean 形式化](宿迁市户外广告设施和店招标牌管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动所需临时户外广告设施的申请时间与材料。申请在拟设置日前至少五日向有关管理部门提出，并具备申请表、有效主体资格证件、信用承诺及书面设置说明。 -/
structure TemporaryAdMaterials where
  applicationForm : Bool
  validApplicantCredential : Bool
  creditCommitment : Bool
  writtenForm : Bool
  writtenScope : Bool
  writtenTerm : Bool

def TemporaryAdFilingMeetsRequirements
    (daysBeforeSetting : Nat) (filedWithRelevantDepartment : Bool)
    (materials : TemporaryAdMaterials) : Prop :=
  5 ≤ daysBeforeSetting ∧ filedWithRelevantDepartment = true ∧
  materials.applicationForm = true ∧ materials.validApplicantCredential = true ∧
  materials.creditCommitment = true ∧ materials.writtenForm = true ∧
  materials.writtenScope = true ∧ materials.writtenTerm = true

theorem timelyTemporaryApplicationStillNeedsMaterials
    (days : Nat) (filedWithRelevantDepartment : Bool) (materials : TemporaryAdMaterials)
    (timely : 5 ≤ days) (filed : filedWithRelevantDepartment = true) :
    TemporaryAdFilingMeetsRequirements days filedWithRelevantDepartment materials ↔
      materials.applicationForm = true ∧ materials.validApplicantCredential = true ∧
      materials.creditCommitment = true ∧ materials.writtenForm = true ∧
      materials.writtenScope = true ∧ materials.writtenTerm = true := by
  simp [TemporaryAdFilingMeetsRequirements, timely, filed]

example : TemporaryAdFilingMeetsRequirements 5 true
    ⟨true, true, true, true, true, true⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide

example : ¬ TemporaryAdFilingMeetsRequirements 4 true
    ⟨true, true, true, true, true, true⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide

example : ¬ TemporaryAdFilingMeetsRequirements 5 true
    ⟨true, true, true, true, true, false⟩ := by
  unfold TemporaryAdFilingMeetsRequirements
  decide
```

</details>

> 第三十二条　除临街底层经营性用房外，多个单位共用同一建筑物且需设置店招标牌的，应当由该建筑物的所有人或者管理人在建筑物以及其附属设施或者建筑用地范围内的场地上，统一规划、规范设置。

[第 32 条 · 同一建筑内多单位店招统一设置的适用范围 · 查看 Lean 形式化](宿迁市户外广告设施和店招标牌管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一建筑内多单位店招统一设置的适用范围。多个单位共用同一建筑且需设置店招标牌时，由该建筑所有人或者管理人统一规划和规范设置，临街底层经营性用房除外。 -/
def UnifiedSignSettingRequired
    (sharedByMultipleUnits needsSigns streetLevelBusinessPremises : Bool) : Prop :=
  sharedByMultipleUnits = true ∧ needsSigns = true ∧ streetLevelBusinessPremises = false

theorem groundFloorPremisesExcludeUnifiedSignDuty
    (sharedByMultipleUnits needsSigns : Bool) :
    ¬ UnifiedSignSettingRequired sharedByMultipleUnits needsSigns true := by
  simp [UnifiedSignSettingRequired]

example : UnifiedSignSettingRequired true true false := by
  unfold UnifiedSignSettingRequired
  decide

example : ¬ UnifiedSignSettingRequired true true true := by
  unfold UnifiedSignSettingRequired
  decide
```

</details>

### [宿迁市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第七条　工程建设单位在建设过程中应当遵守下列扬尘污染防治规定：
> （一）依法进行生态环境影响评价；
> （二）将防治扬尘污染的费用按照规定的标准列入工程造价，足额拨付施工单位；
> （三）在施工合同中明确施工单位的扬尘污染防治责任；
> （四）暂时不能开工的建设用地，对裸露地面进行覆盖；超过三个月的，进行绿化、铺装或者遮盖。

[第 7 条 · 第四项，暂时不能开工的建设用地 · 查看 Lean 形式化](宿迁市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项，暂时不能开工的建设用地。对裸露地面进行覆盖。暂时不能开工超过三个月的，进行绿化、铺装或者遮盖。 -/
def siteSurfaceCompliant
    (months : Nat) (covered greened paved shielded : Bool) : Bool :=
  if months > 3 then greened || paved || shielded else covered

theorem threeMonthsRequiresCover (greened paved shielded : Bool) :
    siteSurfaceCompliant 3 false greened paved shielded = false := rfl

example : siteSurfaceCompliant 4 false false true false = true := by decide
example : siteSurfaceCompliant 4 false false false false = false := by decide
example : siteSurfaceCompliant 3 true false false false = true := by decide
```

</details>

> 第十三条　建（构）筑物拆除工程施工除符合本条例第七条第四项、第十条的规定外，还应当全程采取喷水、洒水等湿法作业，并硬化渣土清运道路、出入口道路、物料堆放和车辆清洗等场地。

[第 13 条 · 拆除工程的附加防尘义务 · 查看 Lean 形式化](宿迁市扬尘污染防治条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除工程的附加防尘义务。拆除工程除符合其他所引条款外，须全程湿法作业并满足条列场地硬化要求 -/
def demolitionDustCompliance (demolitionWork referencedRulesMet continuousWetWork listedAreasHardened : Bool) : Bool :=
  demolitionWork && referencedRulesMet && continuousWetWork && listedAreasHardened

theorem demolitionDustComplianceBoundary :
    demolitionDustCompliance true true true true = true ∧ demolitionDustCompliance true true true false = false := by decide

example : demolitionDustCompliance true true true true = true := by decide
example : demolitionDustCompliance true true true false = false := by decide
```

</details>

> 第十四条　气象预报风力达到五级以上时，应当停止下列施工或者作业：
> （一）房屋或者其他建（构）筑物爆破、拆除；
> （二）道路施工中的灰土混合搅拌；
> （三）建设工程施工中的粉状土方回填。

[第 14 条 · 指定施工或作业的停工触发条件 · 查看 Lean 形式化](宿迁市扬尘污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 指定施工或作业的停工触发条件。气象预报风力达到五级以上时，停止爆破或拆除、道路灰土混合搅拌和建设工程粉状土方回填。 -/
inductive DustWork where
  | blastingOrDemolition
  | roadLimeSoilMixing
  | powderedSoilBackfill
  | other

def dustWorkMustStop (grade : Nat) : DustWork → Bool
  | .blastingOrDemolition | .roadLimeSoilMixing | .powderedSoilBackfill =>
    decide (5 ≤ grade)
  | .other => false

theorem listedWorkStopsAtGradeFive :
    dustWorkMustStop 5 .blastingOrDemolition = true ∧
    dustWorkMustStop 5 .roadLimeSoilMixing = true ∧
    dustWorkMustStop 5 .powderedSoilBackfill = true := by decide

example : dustWorkMustStop 6 .roadLimeSoilMixing = true := by decide
example : dustWorkMustStop 4 .blastingOrDemolition = false := by decide
example : dustWorkMustStop 6 .other = false := by decide
```

</details>

### [宿迁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31)

索引公布日 2024-12-10，施行日 2025-01-01。

> 第十二条　倡导和鼓励个人无偿献血、捐献造血干细胞、志愿捐献遗体（组织）、器官。
> 无偿献血、成功捐献造血干细胞、遗体（组织）、器官的，本人以及其亲属按照法律、法规规定享受优待或者礼遇。

[第 12 条 · 志愿捐献的倡导及优待礼遇 · 查看 Lean 形式化](宿迁市文明行为促进条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿捐献的倡导及优待礼遇。倡导个人无偿献血及志愿捐献造血干细胞、遗体或组织、器官。本人及亲属在完成条文所列捐献后依法享受适用的优待或礼遇。 -/
inductive DonationKind where
  | unpaidBlood
  | stemCells
  | bodyOrTissue
  | organs
  deriving DecidableEq

def donationEncouraged (kind : DonationKind) (voluntary : Bool) : Bool :=
  match kind with
  | .unpaidBlood | .stemCells | .bodyOrTissue | .organs => voluntary

inductive RelationshipToDonor where
  | donor
  | relative
  | other
  deriving DecidableEq

def donationBenefitApplies
    (kind : DonationKind) (relationship : RelationshipToDonor)
    (completed applicableLawProvidesBenefit : Bool) : Bool :=
  match kind with
  | .unpaidBlood | .stemCells | .bodyOrTissue | .organs =>
      completed && applicableLawProvidesBenefit && decide (relationship ≠ .other)

theorem stemCellIntentAloneDoesNotQualify :
    donationEncouraged .stemCells true = true ∧
    donationBenefitApplies .stemCells .donor false true = false := by decide

example : donationBenefitApplies .organs .relative true true = true := by decide
example : donationBenefitApplies .unpaidBlood .other true true = false := by decide
example : donationBenefitApplies .bodyOrTissue .donor true false = false := by decide
```

</details>

> 第三十五条　任何单位和个人有权通过电话、信函、电子邮件等方式对文明行为促进工作提出意见和建议，对违反本条例的不文明行为和有关部门、单位不履行文明行为促进工作职责予以投诉、举报。
> 有关部门应当依托政务咨询投诉举报平台，建立不文明行为投诉、举报工作机制，受理不文明行为的投诉、举报。

[第 35 条 · 第二款投诉举报受理 · 查看 Lean 形式化](宿迁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款投诉举报受理。对违反条例的不文明行为提出投诉或举报，由有关部门依托政务咨询投诉举报平台建立机制并受理 -/
def platformIntakeRequired (coveredConduct complaint report : Bool) : Bool :=
  coveredConduct && (complaint || report)

theorem platformIntakeRequiresCoveredConduct (complaint report : Bool) :
    platformIntakeRequired false complaint report = false := by
  rfl

example : platformIntakeRequired true true false = true := by decide
example : platformIntakeRequired true false true = true := by decide
example : platformIntakeRequired false true false = false := by decide
example : platformIntakeRequired true false false = false := by decide
```

</details>

> 第四十二条　因违反本条例规定应当受到行政处罚的违法行为人，申请参加并按照要求完成行政执法部门安排的社会服务的，行政执法部门可以依法从轻、减轻处罚或者不予处罚。

[第 42 条 · 社会服务后的裁量门槛 · 查看 Lean 形式化](宿迁市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务后的裁量门槛。因违反本条例应受行政处罚且本人申请参加，并按要求完成行政执法部门安排的社会服务的，可以依法从轻、减轻或者不予处罚 -/
def socialServiceDiscretionEligible
    (punishableUnderOrdinance applied arrangedByEnforcement completedAsRequired : Bool) : Bool :=
  punishableUnderOrdinance && applied && arrangedByEnforcement && completedAsRequired

theorem socialServiceDiscretionConditions
    (punishableUnderOrdinance applied arrangedByEnforcement completedAsRequired : Bool) :
    socialServiceDiscretionEligible punishableUnderOrdinance applied
      arrangedByEnforcement completedAsRequired = true ↔
    punishableUnderOrdinance = true ∧ applied = true ∧
      arrangedByEnforcement = true ∧ completedAsRequired = true := by
  simp [socialServiceDiscretionEligible, Bool.and_eq_true, and_assoc]

example : socialServiceDiscretionEligible true true true true = true := by decide
example : socialServiceDiscretionEligible true true false true = false := by decide
example : socialServiceDiscretionEligible true true true false = false := by decide
```

</details>

### [宿迁市旅游促进条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771)

索引公布日 2019-04-02，施行日 2019-06-30。

> 第二十九条　国家机关、事业单位、国有企业的公务活动和工会组织的职工疗养休养活动，可以通过政府购买服务等方式委托符合条件的旅行社、乡村旅游经营者按照有关规定提供交通、食宿、会务等服务。

[第 29 条 · 活动服务委托 · 查看 Lean 形式化](宿迁市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动服务委托。规定范围内的活动，可以依法委托符合条件的旅行社或者乡村旅游经营者提供服务。 -/
inductive CommissionActivity where
  | publicDutiesOfSpecifiedEntity | unionRecuperation | other

inductive CommissionProvider where
  | travelAgency | ruralTourismOperator | other

def canCommission (activity : CommissionActivity) (provider : CommissionProvider)
    (qualified followsRules : Bool) : Bool :=
  let coveredActivity := match activity with
    | .publicDutiesOfSpecifiedEntity | .unionRecuperation => true
    | .other => false
  let coveredProvider := match provider with
    | .travelAgency | .ruralTourismOperator => true
    | .other => false
  coveredActivity && coveredProvider && qualified && followsRules

theorem commissionRequiresEligibility (activity : CommissionActivity)
    (provider : CommissionProvider) (followsRules : Bool) :
    canCommission activity provider false followsRules = false := by
  cases activity <;> cases provider <;> simp [canCommission]

example : canCommission .unionRecuperation .ruralTourismOperator true true = true := rfl
example : canCommission .other .travelAgency true true = false := rfl
```

</details>

> 第四十一条　旅行社应当使用具有车辆（船舶）营运许可证的车辆（船舶）为旅游者提供旅游客运服务。
> 承担旅游运输的车辆、船舶，应当配备具有相应资质的驾驶员、船员和相应的安全设施设备。

[第 41 条 · 旅游客运 · 查看 Lean 形式化](宿迁市旅游促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游客运。旅行社旅游客运用车船须有营运许可证，承担旅游运输的车船须配备有相应资质的人员和相应安全设施设备。 -/
def agencyTransportMeetsArticle41 (operatingPermit qualifiedCrew safetyEquipment : Bool) :
    Bool :=
  operatingPermit && qualifiedCrew && safetyEquipment

theorem agencyTransportRequiresPermitAndCrew
    (operatingPermit qualifiedCrew safetyEquipment : Bool)
    (h : agencyTransportMeetsArticle41 operatingPermit qualifiedCrew safetyEquipment = true) :
    operatingPermit = true ∧ qualifiedCrew = true := by
  cases operatingPermit <;> cases qualifiedCrew <;> simp_all [agencyTransportMeetsArticle41]

example : agencyTransportMeetsArticle41 true true true = true := rfl
example : agencyTransportMeetsArticle41 true true false = false := rfl
```

</details>

### [宿迁市机动车停车场管理条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml)

2020年8月28日通过，2020年9月25日江苏省人大常委会批准。

> 第三十四条　市、县公安机关交通管理部门根据道路临时停车泊位施划方案，依照路内停车设置标准，经公示后统一设置或者撤除道路临时停车泊位。公示期不少于七日，情况紧急需要即时撤除的除外。
> 市、县公安机关交通管理部门应当自设置或者撤除道路临时停车泊位之日起七日内，将设置或者撤除情况书面告知同级城市管理主管部门、住房和城乡建设主管部门。
> 设置道路临时停车泊位，应当设置残疾人专用停车泊位，其数量不得少于停车泊位总数的百分之二。
> 其他任何单位和个人不得擅自设置、毁损、停用、撤除道路临时停车泊位和标志标线，或者在道路临时停车泊位内设置影响机动车停放的障碍物。

[第 34 条 · 第三款 · 查看 Lean 形式化](宿迁市机动车停车场管理条例.lean#L15)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meets (total reserved : Nat) : Prop :=
  reserved ≤ total ∧ 2 * total ≤ 100 * reserved

theorem upper_bound (total k : Nat) (h : meets total k) : total ≤ 50 * k := by
  unfold meets at h
  omega

theorem next_space (k : Nat) :
    meets (50 * k) k ∧ ¬ meets (50 * k + 1) k ∧ meets (50 * k + 1) (k + 1) ∧
    (∀ n, meets (50 * k) n → k ≤ n) ∧ (∀ n, meets (50 * k + 1) n → k + 1 ≤ n) := by
  unfold meets
  refine ⟨by omega, by omega, by omega, ?_, ?_⟩ <;> intro n h <;> omega

example : meets 50 1 ∧ ¬ meets 51 1 ∧ meets 51 2 := by unfold meets; decide
```

</details>

### [宿迁市洋河双沟酒产区地下水保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十三条　市、有关县（区）人民政府应当对酒产区地下水保护规划的实施情况定期组织监督检查和评估。

[第 13 条 · 酒产区地下水保护规划实施情况的定期监督检查和评估 · 查看 Lean 形式化](宿迁市洋河双沟酒产区地下水保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 酒产区地下水保护规划实施情况的定期监督检查和评估。在市政府或有关县（区）政府的适用范围内，必须同时定期组织监督检查和评估 -/
def periodicReviewSatisfied (isResponsibleGovernment inspections assessments : Prop) : Prop :=
  isResponsibleGovernment → inspections ∧ assessments

theorem periodicReview_satisfies_requirement {isResponsibleGovernment inspections assessments : Prop}
    (hInspections : inspections) (hAssessments : assessments) :
    periodicReviewSatisfied isResponsibleGovernment inspections assessments :=
  fun _ => ⟨hInspections, hAssessments⟩

example : periodicReviewSatisfied True True True :=
  periodicReview_satisfies_requirement trivial trivial

example : ¬ periodicReviewSatisfied True True False := by
  intro h
  exact (h trivial).2
```

</details>

> 第十六条　酒产区地下水保护区相关区域被划为地下水禁止开采区的，除法律、行政法规另有规定外，禁止取用地下水；被划为地下水限制开采区的，禁止新增取用地下水，并逐步削减地下水取水量。

[第 16 条 · 酒产区地下水保护区内禁止开采区和限制开采区的取水约束 · 查看 Lean 形式化](宿迁市洋河双沟酒产区地下水保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 酒产区地下水保护区内禁止开采区和限制开采区的取水约束。禁止开采区无适用法律或行政法规另有规定时禁止取水；限制开采区禁止新增取水并逐步削减取水量 -/
def groundwaterZoneCompliant
    (prohibitedArea restrictedArea legalException taking newTaking gradualReduction : Prop) : Prop :=
  (prohibitedArea → ¬ legalException → ¬ taking) ∧
  (restrictedArea → ¬ newTaking ∧ gradualReduction)

theorem groundwaterZone_constraints_follow
    {prohibitedArea restrictedArea legalException taking newTaking gradualReduction : Prop}
    (h : groundwaterZoneCompliant prohibitedArea restrictedArea legalException taking
      newTaking gradualReduction) :
    (prohibitedArea ∧ ¬ legalException → ¬ taking) ∧
    (restrictedArea → ¬ newTaking) ∧ (restrictedArea → gradualReduction) :=
  ⟨fun hArea => h.1 hArea.1 hArea.2, fun hArea => (h.2 hArea).1, fun hArea => (h.2 hArea).2⟩

example : ¬ groundwaterZoneCompliant True False False True False False := by
  intro h
  exact h.1 trivial (fun hException => hException) trivial

example : ¬ groundwaterZoneCompliant False True False True False False := by
  intro h
  exact (h.2 trivial).2

example : groundwaterZoneCompliant True False True True False False :=
  ⟨fun _ hNoException => False.elim (hNoException trivial), fun hArea => False.elim hArea⟩
```

</details>

### [宿迁市海绵城市条例](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979)

索引公布日 2022-10-13，施行日 2022-10-30。

> 第十三条　政府投资建设项目的项目建议书、可行性研究报告、初步设计应当包括海绵城市建设要求。
> 社会投资建设项目的项目申请报告应当包括海绵城市建设要求。
> 本条例所称建设项目，是指按照海绵城市专项规划要求应当进行海绵城市设施建设的建设工程项目，包括新建、改建、扩建项目。

[第 13 条 · 建设项目文件 · 查看 Lean 形式化](宿迁市海绵城市条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目文件。按专项规划适用性、投资类别和文件种类识别须载明海绵城市建设要求的文件 -/
inductive Investment where
  | government | privateSector
  deriving DecidableEq

inductive ProjectDocument where
  | proposal | feasibilityReport | preliminaryDesign | applicationReport
  deriving DecidableEq

def requiresSpongeCriteria (facilitiesRequired : Bool)
    (investment : Investment) (document : ProjectDocument) : Bool :=
  facilitiesRequired && (match investment, document with
    | .government, .proposal | .government, .feasibilityReport
    | .government, .preliminaryDesign | .privateSector, .applicationReport => true
    | _, _ => false)

theorem governmentPreliminaryDesignRequiresSpongeCriteria :
    requiresSpongeCriteria true .government .preliminaryDesign = true := rfl

example : requiresSpongeCriteria true .privateSector .applicationReport = true := rfl
example : requiresSpongeCriteria true .privateSector .preliminaryDesign = false := rfl
example : requiresSpongeCriteria false .government .proposal = false := rfl
```

</details>

> 第三十二条　违反本条例第十七条第二款规定，施工单位不按照工程设计文件或者施工技术标准进行施工的，由住房和城乡建设部门处工程合同价款百分之二以上百分之四以下的罚款；造成建设工程质量不符合规定的质量标准的，负责返工、修理，并赔偿因此造成的损失；情节严重的，责令停业整顿，降低资质等级或者吊销资质证书。

[第 32 条 · 施工单位违反设计文件或者施工技术标准 · 查看 Lean 形式化](宿迁市海绵城市条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工单位违反设计文件或者施工技术标准。按工程合同价款核验条文规定的百分之二至百分之四闭区间 -/
def constructionFineWithinRange (noncompliantConstruction : Bool)
    (contractPrice fine : Nat) : Prop :=
  noncompliantConstruction = true ∧ 2 * contractPrice ≤ 100 * fine ∧
    100 * fine ≤ 4 * contractPrice

theorem upperFineBoundaryIncluded (contractPrice fine : Nat)
    (upperBoundary : 100 * fine = 4 * contractPrice) :
    constructionFineWithinRange true contractPrice fine := by
  refine ⟨rfl, ?_, Nat.le_of_eq upperBoundary⟩
  rw [upperBoundary]
  omega

example : constructionFineWithinRange true 10000 200 := by
  unfold constructionFineWithinRange
  decide
example : ¬ constructionFineWithinRange true 10000 401 := by
  unfold constructionFineWithinRange
  decide
example : ¬ constructionFineWithinRange false 10000 200 := by
  unfold constructionFineWithinRange
  decide
```

</details>

### [宿迁市消防条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456)

索引公布日 2025-12-08，施行日 2026-05-01。

> 第七条　市、县（区）人民政府相关部门应当按照管行业必须管安全、管业务必须管安全、管生产经营必须管安全的要求，督促本行业、本领域相关单位落实消防安全主体责任。
> 新兴行业、领域的消防安全行业管理职责不明确的，由市、县（区）人民政府按照业务相近的原则依法确定消防安全行业管理部门。

[第 7 条 · 新兴行业、领域消防安全行业管理部门的确定 · 查看 Lean 形式化](宿迁市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新兴行业、领域消防安全行业管理部门的确定。新兴行业或领域的消防安全行业管理职责不明确时，由市、县（区）人民政府按照业务相近原则依法确定管理部门 -/
def emergingSectorDesignation
    (emerging unclear lawfulDesignation similarBusinessBasis : Prop) : Prop :=
  emerging ∧ unclear → lawfulDesignation ∧ similarBusinessBasis

theorem emergingSector_designation_required
    {emerging unclear lawfulDesignation similarBusinessBasis : Prop}
    (rule : emergingSectorDesignation emerging unclear lawfulDesignation similarBusinessBasis)
    (hEmerging : emerging) (hUnclear : unclear) :
    lawfulDesignation ∧ similarBusinessBasis :=
  rule ⟨hEmerging, hUnclear⟩

example : emergingSectorDesignation True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ emergingSectorDesignation True True True False := by
  intro rule
  exact (emergingSector_designation_required rule trivial trivial).2

example : emergingSectorDesignation True False False False :=
  fun h => False.elim h.2
```

</details>

> 第二十一条　物业服务企业应当采取下列保障本物业服务区域消防安全的措施：
> （一）承接物业项目时，对共用消防设施、器材和疏散通道、安全出口、消防车通道、消防车登高操作场地等进行查验并做好记录，对发现的问题及时报告住房和城乡建设、消防监管等部门；
> （二）确定消防安全管理人，建立健全消防安全制度、消防安全操作规程和消防档案，落实消防安全措施；
> （三）制定灭火和应急疏散预案，定期开展防火巡查和消防演练，及时消除火灾隐患；
> （四）法律、法规规定和物业服务合同约定的其他措施。

[第 21 条 · 承接物业项目的查验记录与报告 · 查看 Lean 形式化](宿迁市消防条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承接物业项目的查验记录与报告。物业企业承接项目时应查验并记录，发现问题及时向有关部门报告 -/
def propertyAcceptanceReporting (propertyServiceEnterprise acceptingProject checkedAndRecorded issuesFound promptlyReported : Bool) : Bool :=
  propertyServiceEnterprise && acceptingProject && checkedAndRecorded && (!issuesFound || promptlyReported)

theorem propertyAcceptanceReportingBoundary :
    propertyAcceptanceReporting true true true true true = true ∧ propertyAcceptanceReporting true true true true false = false := by decide

example : propertyAcceptanceReporting true true true true true = true := by decide
example : propertyAcceptanceReporting true true true true false = false := by decide
```

</details>

> 第二十八条　从事木材加工、家具生产的经营场所应当按照规定配备必要的消防设施器材和粉尘防爆型电气设备，落实锯切、打磨、喷漆等工序消防安全操作规程，制定消防应急预案并定期开展演练。

[第 28 条 · 经营场所的应急预案及演练职责 · 查看 Lean 形式化](宿迁市消防条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所的应急预案及演练职责。木材加工或家具生产场所制定应急预案并定期演练 -/
def woodworkingBusinessEmergencyPlan (woodProcessing furnitureProduction emergencyPlan periodicDrills : Bool) : Bool :=
  (woodProcessing || furnitureProduction) && emergencyPlan && periodicDrills

theorem woodworkingBusinessEmergencyPlanBoundary :
    woodworkingBusinessEmergencyPlan true true true true = true ∧ woodworkingBusinessEmergencyPlan true true true false = false := by decide

example : woodworkingBusinessEmergencyPlan true true true true = true := by decide
example : woodworkingBusinessEmergencyPlan true true true false = false := by decide
```

</details>

> 第三十条　福利院、养老机构（含老年人照料设施）、婴幼儿照护服务机构、母婴照料服务机构、未成年人校外培训或者托管机构等经营服务场所，现行消防技术标准未强制要求设置火灾自动报警系统、自动灭火系统的，鼓励产权人、管理人或者使用人在服务对象居住和主要活动的区域安装具有联网功能的火灾探测报警器、声光报警装置、简易喷淋装置，并确保设施处于正常工作状态。
> 具备条件的村（居）民委员会可以为无人照料的儿童及残疾人、独居老人、精神障碍患者的住宅安装具有联网功能的火灾探测报警器和简易喷淋装置等消防设施。

[第 30 条 · 鼓励采取附加防火措施的适用条件 · 查看 Lean 形式化](宿迁市消防条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励采取附加防火措施的适用条件。所列经营服务场所未受现行消防技术标准强制要求时，鼓励产权人、管理人或使用人采取本条措施 -/
def careSiteProtectionEncouraged (listedCareOrTrainingSite mandatoryUnderCurrentStandard owner manager user : Bool) : Bool :=
  listedCareOrTrainingSite && !mandatoryUnderCurrentStandard && (owner || manager || user)

theorem careSiteProtectionEncouragedBoundary :
    careSiteProtectionEncouraged true false true true true = true ∧ careSiteProtectionEncouraged true true true true true = false := by decide

example : careSiteProtectionEncouraged true false true true true = true := by decide
example : careSiteProtectionEncouraged true true true true true = false := by decide
```

</details>

> 第三十二条　除单位消防安全责任人、消防安全管理人外，下列负有消防安全管理职责或者从事具有火灾危险作业的人员，应当接受消防安全培训：
> （一）消防控制室、消防物联网远程监控系统值班人员；
> （二）消防工程施工管理人员，消防设施的安装、维护、操作人员；
> （三）消防技术服务机构从业人员；
> （四）从事电气焊接、切割等具有火灾危险作业的人员；
> （五）法律、法规规定的其他应当接受消防安全培训的人员。

[第 32 条 · 列举从业人员必须接受培训 · 查看 Lean 形式化](宿迁市消防条例.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举从业人员必须接受培训。消防管理岗位和具有火灾危险作业人员按本条应接受培训 -/
def specialistFireTrainingDuty (listedOccupationalRole safetyManagementDuty fireHazardWork : Bool) : Bool :=
  listedOccupationalRole && (safetyManagementDuty || fireHazardWork)

theorem specialistFireTrainingDutyBoundary :
    specialistFireTrainingDuty true true true = true ∧ specialistFireTrainingDuty false true true = false := by decide

example : specialistFireTrainingDuty true true true = true := by decide
example : specialistFireTrainingDuty false true true = false := by decide
```

</details>

> 第四十一条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的相关人员兼职承担专业处置工作；发生事故时，应当立即启动应急救援预案，调派专业处置人员及时采取措施，防止引发爆炸、中毒、环境污染等其他事故，并为消防救援提供技术支持，协助做好堵漏、关阀、输转等应急处置工作。

[第 41 条 · 消防重点单位事故应急响应义务 · 查看 Lean 形式化](宿迁市消防条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防重点单位事故应急响应义务。生产经营储存易燃易爆危险品的消防安全重点单位发生事故应立即启动预案 -/
def emergencyPlanActivationDuty (keyFireSafetyUnit handlesListedHazardousGoods accidentOccurred : Bool) : Bool :=
  keyFireSafetyUnit && handlesListedHazardousGoods && accidentOccurred

theorem emergencyPlanActivationDutyBoundary :
    emergencyPlanActivationDuty true true true = true ∧ emergencyPlanActivationDuty true true false = false := by decide

example : emergencyPlanActivationDuty true true true = true := by decide
example : emergencyPlanActivationDuty true true false = false := by decide
```

</details>

> 第四十四条　住房和城乡建设、消防监管部门应当优化消防设计审查、消防验收、备案和投入使用、营业前消防安全检查协同、审批管理标准统一和审批结果衔接的工作机制。
> 消防监管部门在开展消防监督检查时，发现建设工程未按照规定进行消防设计审查、消防验收、备案和抽查的，属于住房和城乡建设部门职责的，应当告知住房和城乡建设部门，由住房和城乡建设部门依法查处。

[第 44 条 · 消防监督检查中发现建设工程消防审验等程序违规后的部门衔接 · 查看 Lean 形式化](宿迁市消防条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防监督检查中发现建设工程消防审验等程序违规后的部门衔接。消防监管部门在监督检查中发现建设工程存在条文规定的程序违规且事项属于住房和城乡建设部门职责时，应告知该部门，由该部门依法查处 -/
def inspectionReferral
    (foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop) : Prop :=
  foundDuringInspection ∧ proceduralViolation ∧ withinConstructionJurisdiction →
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully

theorem inspection_findings_require_referral_and_handling
    {foundDuringInspection proceduralViolation withinConstructionJurisdiction
      fireAuthorityNotified constructionAuthorityHandledLawfully : Prop}
    (rule : inspectionReferral foundDuringInspection proceduralViolation
      withinConstructionJurisdiction fireAuthorityNotified constructionAuthorityHandledLawfully)
    (found : foundDuringInspection) (violation : proceduralViolation)
    (jurisdiction : withinConstructionJurisdiction) :
    fireAuthorityNotified ∧ constructionAuthorityHandledLawfully :=
  rule ⟨found, violation, jurisdiction⟩

example : inspectionReferral True True True True True :=
  fun _ => ⟨trivial, trivial⟩

example : ¬ inspectionReferral True True True False True := by
  intro rule
  exact (inspection_findings_require_referral_and_handling rule trivial trivial trivial).1
```

</details>

### [宿迁市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3)

索引公布日 2026-06-03，施行日 2026-07-01。

> 第二条　在本市行政区域内从事湿地保护、利用、修复及相关管理活动，适用本条例。
> 本条例所称湿地，是指具有显著生态功能的自然或者人工的、常年或者季节性积水地带、水域，但是水田以及用于养殖的人工的水域和滩涂除外。
> 湖泊、河流、水库等的湿地保护、利用、修复及相关管理活动还应当适用水资源管理、河道管理、水库管理、湖泊保护、防洪、水污染防治、水路交通运输和渔业等有关法律、法规的规定。

[第 2 条 · 湿地定义及水田、人工养殖水域和滩涂的排除 · 查看 Lean 形式化](宿迁市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地定义及水田、人工养殖水域和滩涂的排除。具有显著生态功能的自然或人工积水地带、水域在符合法定积水周期且不属排除情形时，纳入条例所称湿地 -/
def statutoryWetland
    (significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal : Prop) : Prop :=
  significantEcology ∧ waterloggedLandOrWater ∧ (perennial ∨ seasonal) ∧
    ¬ paddy ∧ ¬ artificialAquacultureWatersOrShoal

theorem wetlandDefinition_excludes_specified_areas
    {significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal : Prop}
    (excluded : paddy ∨ artificialAquacultureWatersOrShoal) :
    ¬ statutoryWetland significantEcology waterloggedLandOrWater perennial seasonal
      paddy artificialAquacultureWatersOrShoal := by
  intro wetland
  exact excluded.elim wetland.2.2.2.1 wetland.2.2.2.2

example : statutoryWetland True True False True False False :=
  ⟨trivial, trivial, Or.inr trivial, id, id⟩

example : ¬ statutoryWetland True True True False True False :=
  wetlandDefinition_excludes_specified_areas (Or.inl trivial)

example : ¬ statutoryWetland True True False True False True :=
  wetlandDefinition_excludes_specified_areas (Or.inr trivial)
```

</details>

> 第十三条　湿地依法实行分级管理和名录管理。
> 湿地分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，其认定和名录管理按照国家、省有关规定执行。重要湿地以外的湿地为一般湿地。
> 一般湿地根据生态区位、面积和生态功能的重要程度分为市级一般湿地、县级一般湿地和其他一般湿地。
> 一般湿地名录、范围及其调整，由市、县（区）人民政府或者其授权的部门发布，发布时应当明确湿地管护责任单位。

[第 13 条 · 一般湿地名录、范围及其调整的发布机关和管护责任单位 · 查看 Lean 形式化](宿迁市湿地保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般湿地名录、范围及其调整的发布机关和管护责任单位。发布主体须为市、县（区）人民政府或其授权部门；发布时还须明确湿地管护责任单位 -/
def generalWetlandPublicationComplies
    (cityOrCountyGovernment authorizedDepartment caretakerIdentified : Prop) : Prop :=
  (cityOrCountyGovernment ∨ authorizedDepartment) ∧ caretakerIdentified

theorem government_publication_requires_caretaker
    {cityOrCountyGovernment authorizedDepartment caretakerIdentified : Prop}
    (government : cityOrCountyGovernment) :
    generalWetlandPublicationComplies cityOrCountyGovernment authorizedDepartment
      caretakerIdentified ↔ caretakerIdentified :=
  ⟨And.right, fun caretaker => ⟨Or.inl government, caretaker⟩⟩

example : generalWetlandPublicationComplies False True True :=
  ⟨Or.inr trivial, trivial⟩

example : ¬ generalWetlandPublicationComplies True False False :=
  (government_publication_requires_caretaker trivial).mp

example : ¬ generalWetlandPublicationComplies False False True :=
  fun publication => publication.1.elim id id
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

### [宿迁市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第十九条　商场、超市、集贸市场等商品交易场所经营者不提供不可降解塑料袋等一次性塑料制品。
> 宾馆酒店、民宿等经营者按照国家有关规定不主动提供一次性用品。
> 餐饮服务经营者应当设置提示牌，提示消费者适量点餐，避免浪费。
> 公民应当增强绿色消费意识，养成绿色消费习惯，积极购买和使用绿色低碳产品，主动减少使用一次性用品、一次性塑料制品，自觉抵制过度包装。

[第 19 条 · 经营者减量义务 · 查看 Lean 形式化](宿迁市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者减量义务。分别描述交易场所、住宿和餐饮经营者的行为要求 -/
inductive OperatorKind where
  | marketplace | lodging | catering

def followsOperatorWasteRule (kind : OperatorKind) (offersDisposableNondegradablePlastic
    proactivelyOffersSingleUse hasAppropriateOrderingSign : Bool) : Bool :=
  match kind with
  | .marketplace => !offersDisposableNondegradablePlastic
  | .lodging => !proactivelyOffersSingleUse
  | .catering => hasAppropriateOrderingSign

theorem lodgingMaySupplyOnRequest (offered orderingSign : Bool) :
    followsOperatorWasteRule .lodging offered false orderingSign = true := rfl

example : followsOperatorWasteRule .marketplace false true false = true := rfl
example : followsOperatorWasteRule .catering false false false = false := rfl
example : followsOperatorWasteRule .lodging false true true = false := rfl
```

</details>

> 第二十八条　生活垃圾应当按照下列规定分类处置：
> （一）可回收物采用资源化利用方式处置；
> （二）有害垃圾由依法取得危险废物经营许可证的单位处置；
> （三）厨余垃圾交由具备相应资质条件的单位，采用产沼、堆肥等资源化利用或者其他无害化方式处置；
> （四）其他垃圾由符合规定的生活垃圾处置单位处置。

[第 28 条 · 各类生活垃圾处置条件 · 查看 Lean 形式化](宿迁市生活垃圾分类管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 各类生活垃圾处置条件。分别按垃圾类别匹配资源化方式、处置单位许可或者资质条件 -/
inductive WasteKind where
  | recyclable | hazardous | food | other

def compliantDisposal (kind : WasteKind) (resourceRecovery
    hasHazardousWasteLicense qualifiedFoodWasteProcessor otherHarmlessMethod
    compliantHouseholdWasteProcessor : Bool) : Bool :=
  match kind with
  | .recyclable => resourceRecovery
  | .hazardous => hasHazardousWasteLicense
  | .food => qualifiedFoodWasteProcessor && (resourceRecovery || otherHarmlessMethod)
  | .other => compliantHouseholdWasteProcessor

theorem foodWasteRequiresQualificationAndMethod (licensed harmless household : Bool) :
    compliantDisposal .food true licensed false harmless household = false ∧
    compliantDisposal .food false licensed true false household = false ∧
    compliantDisposal .food false licensed true true household = true :=
  ⟨rfl, rfl, rfl⟩

example : compliantDisposal .hazardous false true false false false = true := rfl
example : compliantDisposal .recyclable false true true true true = false := rfl
```

</details>

### [宿迁市电子商务产业发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71)

索引公布日 2024-10-08，施行日 2025-01-01。

> 第二十二条　市、县（区）人民政府及其有关部门应当根据产业特色和资源禀赋，引导各类电子商务业态集聚发展，明确电子商务产业核心区和电子商务特色辐射区，推动电子商务产业跨区域合作，实现资源共享、优势互补、共同发展。

[第 22 条 · 政府及有关部门推动电子商务集聚发展 · 查看 Lean 形式化](宿迁市电子商务产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府及有关部门推动电子商务集聚发展。依据产业特色和资源禀赋，分别开展业态集聚引导、核心区和特色辐射区明确、跨区域合作推动 -/
def clusteringMeasuresMet
    (guidedClustering definedCoreArea definedRadiationArea promotedCrossRegionalCooperation : Bool) :
    Bool :=
  guidedClustering && definedCoreArea && definedRadiationArea && promotedCrossRegionalCooperation

theorem crossRegionalCooperationRequired
    (guidedClustering definedCoreArea definedRadiationArea : Bool)
    (met : clusteringMeasuresMet guidedClustering definedCoreArea definedRadiationArea false = true) :
    False := by
  simp [clusteringMeasuresMet] at met

example : clusteringMeasuresMet true true true true = true := by decide
example : clusteringMeasuresMet true true true false = false := by decide
example : clusteringMeasuresMet true true false true = false := by decide
```

</details>

> 第三十七条　电子商务经营者、快递物流企业应当落实生态环境保护责任，优化物品包装，减少包装物的使用，优先采用可重复使用、易回收利用的包装物，积极回收利用包装物。

[第 37 条 · 电子商务经营者和快递物流企业的包装措施 · 查看 Lean 形式化](宿迁市电子商务产业发展条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电子商务经营者和快递物流企业的包装措施。本条列出优化包装、减少包装物使用、优先采用可重复使用且易回收利用的包装物、积极回收利用等措施 -/
def packagingMeasuresMet
    (optimizedPackaging reducedPackaging prioritizedReusableRecyclable activelyRecycled : Bool) :
    Bool :=
  optimizedPackaging && reducedPackaging && prioritizedReusableRecyclable && activelyRecycled

theorem packagingReductionRequired
    (optimizedPackaging prioritizedReusableRecyclable activelyRecycled : Bool)
    (met : packagingMeasuresMet optimizedPackaging false prioritizedReusableRecyclable activelyRecycled = true) :
    False := by
  simp [packagingMeasuresMet] at met

example : packagingMeasuresMet true true true true = true := by decide
example : packagingMeasuresMet true false true true = false := by decide
example : packagingMeasuresMet true true true false = false := by decide
```

</details>

### [宿迁市社会信用条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad)

索引公布日 2021-12-13，施行日 2022-01-01。

> 第二十三条　依法公开的公共信用信息，由公共信用信息工作机构通过公共信用信息共享平台、政府门户网站等向社会公开。
> 公共信用信息提供单位可以通过自身的信息系统向社会公示应当依法公开的本行业、本领域公共信用信息。
> 依法公开自然人的个人信息，应当进行脱敏处理，并采取安全保护措施。法律、行政法规和司法解释另有规定的除外。

[第 23 条 · 公开自然人个人信息的保护措施 · 查看 Lean 形式化](宿迁市社会信用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公开自然人个人信息的保护措施。本条通常要求脱敏和安全保护，法律、行政法规或司法解释另有规定时转由其规定处理。 -/
def meetsDefaultPublicDisclosureSafeguards (lawfullyPublic naturalPersonInfo
    contraryProvision desensitized hasSafetyMeasures : Bool) : Bool :=
  !(lawfullyPublic && naturalPersonInfo && !contraryProvision) || (desensitized && hasSafetyMeasures)

theorem ordinaryDisclosureRequiresBothSafeguards (desensitized hasSafetyMeasures : Bool)
    (meets : meetsDefaultPublicDisclosureSafeguards true true false desensitized hasSafetyMeasures = true) :
    desensitized = true ∧ hasSafetyMeasures = true := by
  simpa [meetsDefaultPublicDisclosureSafeguards] using meets

example : meetsDefaultPublicDisclosureSafeguards true true false true true = true := by decide
example : meetsDefaultPublicDisclosureSafeguards true true false true false = false := by decide
```

</details>

> 第五十三条　经社会信用主体和公共信用信息提供单位授权，公共信用信息工作机构可以向符合规定条件的社会信用服务机构提供公共信用信息。

[第 53 条 · 向信用服务机构提供公共信用信息 · 查看 Lean 形式化](宿迁市社会信用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向信用服务机构提供公共信用信息。工作机构提供信息须有信用主体与信息提供单位的授权，接收机构须符合规定条件。 -/
def mayProvidePublicCreditInformation (subjectAuthorization providerAuthorization
    recipientEligible : Bool) : Bool :=
  subjectAuthorization && providerAuthorization && recipientEligible

theorem provisionRequiresBothAuthorizationsAndEligibility
    (subject provider recipient : Bool)
    (allowed : mayProvidePublicCreditInformation subject provider recipient = true) :
    subject = true ∧ provider = true ∧ recipient = true := by
  simp [mayProvidePublicCreditInformation] at allowed
  exact ⟨allowed.1.1, allowed.1.2, allowed.2⟩

example : mayProvidePublicCreditInformation true true true = true := by decide
example : mayProvidePublicCreditInformation true false true = false := by decide
```

</details>

### [宿迁市窨井盖安全管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287)

索引公布日 2025-10-13，施行日 2026-01-01。

> 第十条　窨井盖设置应当符合科学设计、合理布设的原则。新建、改建、扩建管线工程的窨井盖设施应当与管线工程同步设计、同步施工、同步验收。

[第 10 条 · 管线工程的窨井盖设施同步要求 · 查看 Lean 形式化](宿迁市窨井盖安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线工程的窨井盖设施同步要求。新建、改建、扩建管线工程须在设计、施工、验收三个环节同步 -/
inductive PipelineProject where
  | newConstruction | reconstruction | expansion | other

def manholeCoverTimingSatisfied (project : PipelineProject)
    (designTogether constructionTogether acceptanceTogether : Bool) : Bool :=
  match project with
  | .newConstruction | .reconstruction | .expansion =>
    designTogether && constructionTogether && acceptanceTogether
  | .other => true

theorem acceptanceRequiredForPipelineProject (project : PipelineProject)
    (h : project ≠ .other) (designTogether constructionTogether : Bool) :
    manholeCoverTimingSatisfied project designTogether constructionTogether false = false := by
  cases project <;> simp_all [manholeCoverTimingSatisfied]

example : manholeCoverTimingSatisfied .expansion true true true = true := by decide
example : manholeCoverTimingSatisfied .reconstruction true false true = false := by decide
```

</details>

> 第十九条　当出现直接危及人身安全的紧急情况时，窨井盖维护管理责任主体未能按照本条例第十八条的规定进行处置的，窨井盖所在地镇人民政府、街道办事处应当先行应急处置，所需费用由窨井盖维护管理责任主体承担。
> 应急抢修涉及占用或者挖掘城市道路的，窨井盖维护管理责任主体向住房和城乡建设部门、公安交通管理部门报告后可以先行施工，再依法补办批准手续。

[第 19 条 · 第一款先行应急处置及费用承担 · 查看 Lean 形式化](宿迁市窨井盖安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款先行应急处置及费用承担。直接危及人身安全的紧急情况中，维护管理责任主体未按第十八条处置时，属地镇政府或街道办先行处置，维护管理责任主体承担费用 -/
def localEmergencyResponseRequired (directThreatEmergency article18ResponseMissing : Prop) :
    Prop :=
  directThreatEmergency ∧ article18ResponseMissing

def responsiblePartyBearsEmergencyCosts
    (directThreatEmergency article18ResponseMissing : Prop) : Prop :=
  localEmergencyResponseRequired directThreatEmergency article18ResponseMissing

theorem emergencyResponseAndCosts (directThreatEmergency article18ResponseMissing : Prop)
    (hEmergency : directThreatEmergency) (hMissing : article18ResponseMissing) :
    localEmergencyResponseRequired directThreatEmergency article18ResponseMissing ∧
      responsiblePartyBearsEmergencyCosts directThreatEmergency article18ResponseMissing :=
  ⟨⟨hEmergency, hMissing⟩, ⟨hEmergency, hMissing⟩⟩

example : localEmergencyResponseRequired True True := by
  unfold localEmergencyResponseRequired
  decide

example : ¬ responsiblePartyBearsEmergencyCosts True False := by
  unfold responsiblePartyBearsEmergencyCosts localEmergencyResponseRequired
  decide
```

</details>

### [宿迁市骆马湖水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二条　本条例适用于本市骆马湖水环境保护区域内的水污染防治、水生态修复以及水环境监督管理等活动。
> 前款所称骆马湖水环境保护区域（以下简称骆马湖区域），包括骆马湖水体、湖中岛、湖滩地、堤防及护堤地、中运河宿迁船闸至皂河船闸段南堤与骆马湖南岸的围合区（以下简称骆马湖湖区）及其东岸汇水区。骆马湖保护区域的界桩和标识牌由市人民政府设置，并向社会公布。
> 法律、法规对骆马湖水环境保护另有规定的，适用其规定。

[第 2 条 · 保护区域内的条例适用 · 查看 Lean 形式化](宿迁市骆马湖水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域内的条例适用。对保护区域内的水污染防治、水生态修复和水环境监督管理，法律、法规另有规定的适用其规定 -/
inductive LakeLocation where
  | waterBody | island | lakeBeach | embankmentAndProtectionLand | enclosedArea | easternCatchment
  | outside
  deriving DecidableEq

inductive LakeActivity where
  | pollutionControl | ecologicalRestoration | environmentalSupervision | other
  deriving DecidableEq

inductive LakeRuleScope where
  | ordinance | specialProvision | unclassified
  deriving DecidableEq

def lakeRuleScope (location : LakeLocation) (activity : LakeActivity)
    (hasSpecialProvision : Bool) : LakeRuleScope :=
  if location = .outside ∨ activity = .other then .unclassified
  else if hasSpecialProvision then .specialProvision
  else .ordinance

theorem restorationSpecialRule {location : LakeLocation}
    (inside : location ≠ .outside) :
    lakeRuleScope location .ecologicalRestoration true = .specialProvision := by
  simp [lakeRuleScope, inside]

example : lakeRuleScope .easternCatchment .pollutionControl false = .ordinance := by decide
example : lakeRuleScope .island .environmentalSupervision true = .specialProvision := by decide
example : lakeRuleScope .outside .pollutionControl false = .unclassified := by decide
```

</details>

> 第六条　本市根据依法批准的流域水生态环境保护规划和实际需要，会商徐州市编制本行政区域的骆马湖水生态环境保护规划，明确水环境质量改善目标和各部门在水生态环境保护中的职责。

[第 6 条 · 骆马湖水生态环境保护规划 · 查看 Lean 形式化](宿迁市骆马湖水环境保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骆马湖水生态环境保护规划。本市依依法批准的流域规划和实际需要，会商徐州市编制本行政区域规划，并明确改善目标和部门职责。 -/
def waterProtectionPlanningCompliant
    (basedOnApprovedBasinPlan addressesActualNeeds consultedXuzhou
      preparedForLocalArea specifiesImprovementTargets specifiesDepartmentDuties : Bool) : Bool :=
  basedOnApprovedBasinPlan && addressesActualNeeds && consultedXuzhou &&
    preparedForLocalArea && specifiesImprovementTargets && specifiesDepartmentDuties

theorem planningRequiresConsultation :
    waterProtectionPlanningCompliant true true false true true true = false := by decide

example : waterProtectionPlanningCompliant true true true true true true = true := by decide
example : waterProtectionPlanningCompliant true true true true true false = false := by decide
```

</details>

> 第十条　骆马湖区域内的产业布局应当符合水环境质量改善目标，不得超过生态系统和资源环境的承载能力。
> 市人民政府组织生态环境等部门根据省下达的重点水污染物排放总量控制指标，结合骆马湖区域水环境质量改善目标，制定并组织实施重点水污染物排放总量控制指标的分解方案和削减计划，督促相关企业事业单位遵守分解落实到本单位的重点污染物排放总量控制指标。

[第 10 条 · 骆马湖区域产业布局 · 查看 Lean 形式化](宿迁市骆马湖水环境保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 骆马湖区域产业布局。布局须符合水环境质量改善目标并且不超过生态系统和资源环境各自的承载能力 -/
def lakeIndustrialLayoutComplies
    (meetsWaterQualityGoal withinEcosystemCapacity withinResourceEnvironmentCapacity : Bool) :
    Bool :=
  meetsWaterQualityGoal && withinEcosystemCapacity && withinResourceEnvironmentCapacity

theorem industrialLayoutRequirements (goal ecosystem resources : Bool) :
    lakeIndustrialLayoutComplies goal ecosystem resources = true ↔
      goal = true ∧ ecosystem = true ∧ resources = true := by
  simp [lakeIndustrialLayoutComplies, Bool.and_eq_true, and_assoc]

example : lakeIndustrialLayoutComplies true true true = true := by decide
example : lakeIndustrialLayoutComplies true false true = false := by decide
example : lakeIndustrialLayoutComplies true true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [宿迁市产业工人服务条例](原文/宿迁市产业工人服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L90) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 加强工作](条文补录1701.lean#L12) · [第 10 条 · 比例下限](条文补录101.lean#L13) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [12](宿迁市产业工人服务条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L94) · [第 14 条 · 可选行为记录](条文补录9901.lean#L12) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 16 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 义务](行为规范001.lean#L98) · [第 20 条 · 义务](行为规范001.lean#L102) · [第 21 条 · 义务](行为规范001.lean#L106) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [第 24 条 · 并列义务](条文补录401.lean#L41) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 条件义务](条文补录401.lean#L54) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 28 条 · 听取职责核对](条文补录2801.lean#L13) · [第 29 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 31 条 · 义务与禁止](条文补录601.lean#L14) · [第 32 条 · 义务](行为规范001.lean#L110) · [第 33 条 · 义务](行为规范001.lean#L114) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 35 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [37](宿迁市产业工人服务条例.lean#L34) · [第 38 条 · 义务](行为规范001.lean#L118) · [第 39 条 · 义务](行为规范001.lean#L122) · [第 40 条 · 何时开始施行](条文补录001.lean#L14) |
| [宿迁市优化涉企行政检查条例](原文/宿迁市优化涉企行政检查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4) | 20 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 7 条 · 制定文件](条文补录1601.lean#L12) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [9](宿迁市优化涉企行政检查条例.lean#L11) · [第 10 条 · 分项义务](条文补录301.lean#L31) · [第 11 条 · 可选行为记录](条文补录9901.lean#L31) · [第 12 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 15 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [19](宿迁市优化涉企行政检查条例.lean#L30) · [第 20 条 · 何时开始施行](条文补录001.lean#L27) |
| [宿迁市住宅物业管理条例](原文/宿迁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L129) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 条件许可行为](条文补录901.lean#L25) · [第 9 条 · 数量下限](条文补录101.lean#L27) · [第 10 条 · 分句条件义务](条文补录601.lean#L66) · [第 11 条 · 公示公开要求](条文补录2401.lean#L11) · [第 12 条 · 完整前件与指定办理分支](条文补录14803.lean#L11) · [第 13 条 · 分项义务](条文补录301.lean#L68) · [第 14 条 · 列举情形之一](条文补录301.lean#L89) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 17 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [18](宿迁市住宅物业管理条例.lean#L11) · [第 19 条 · 日数余量](条文补录001.lean#L40) · [第 20 条 · 加强工作](条文补录1701.lean#L38) · [第 21 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L54) · [第 23 条 · 义务](行为规范001.lean#L133) · [第 24 条 · 任一情形](条文补录001.lean#L69) · [第 25 条 · 比例下限](条文补录101.lean#L38) · [第 26 条 · 日数余量](条文补录001.lean#L85) · [第 27 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 28 条 · 义务](行为规范001.lean#L137) · [第 29 条 · 任一情形](条文补录001.lean#L99) · [第 30 条 · 日数余量](条文补录001.lean#L116) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [32](宿迁市住宅物业管理条例.lean#L54) · [第 33 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 34 条 · 清单职责适用](条文补录2001.lean#L13) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 37 条 · 日数余量](条文补录001.lean#L134) · [第 38 条 · 办理程度核对](条文补录2501.lean#L13) · [第 39 条 · 日数余量](条文补录001.lean#L148) · [40](宿迁市住宅物业管理条例.lean#L27) · [第 41 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 42 条 · 条件义务](条文补录401.lean#L80) · [第 43 条 · 并列两项任务](条文补录1101.lean#L26) · [第 44 条 · 义务](行为规范001.lean#L141) · [第 45 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 47 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 49 条 · 禁止行为](条文补录001.lean#L161) · [第 50 条 · 禁止行为与对象同案核对](条文补录7601.lean#L28) · [第 51 条 · 义务](行为规范001.lean#L145) · [第 52 条 · 期限余量](数值规则.lean#L11) · [第 53 条 · 主体许可行为](条文补录901.lean#L38) · [第 54 条 · 及时办理](条文补录1201.lean#L13) · [第 55 条 · 提前量](条文补录101.lean#L53) · [第 56 条 · 会同分工核对](条文补录4401.lean#L12) · [第 57 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 58 条 · 义务](行为规范001.lean#L149) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 60 条 · 义务](行为规范001.lean#L153) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 62 条 · 制定编制主体](条文补录2201.lean#L12) · [第 63 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 64 条 · 分项禁止](条文补录301.lean#L110) · [第 65 条 · 数量上限](条文补录101.lean#L66) · [第 66 条 · 并列两项任务](条文补录1101.lean#L39) · [第 67 条 · 义务](行为规范001.lean#L157) · [第 68 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 69 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 70 条 · 工作日数余量](条文补录001.lean#L183) · [第 71 条 · 阶段义务](条文补录501.lean#L28) · [第 72 条 · 罚款区间](条文补录001.lean#L204) · [第 73 条 · 罚款区间](条文补录001.lean#L217) · [第 74 条 · 罚款区间](条文补录001.lean#L230) · [第 75 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 76 条 · 罚款区间](条文补录001.lean#L243) · [第 77 条 · 罚款区间](条文补录001.lean#L256) · [第 78 条 · 罚款区间](条文补录001.lean#L271) · [第 79 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 80 条 · 限期指令核对](条文补录2601.lean#L12) · [第 81 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 82 条 · 列举情形之一](条文补录301.lean#L142) · [第 83 条 · 列举情形之一](条文补录301.lean#L161) · [第 84 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 85 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 86 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 87 条 · 何时开始施行](条文补录14201.lean#L14) |
| [宿迁市养犬管理条例](原文/宿迁市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea) | 36 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 并列义务](条文补录401.lean#L93) · [第 7 条 · 开展活动](条文补录1701.lean#L51) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 9 条 · 日数余量](条文补录001.lean#L284) · [第 10 条 · 完整引文语境下的选择办理](条文补录17801.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L298) · [第 12 条 · 日数余量](条文补录001.lean#L315) · [第 13 条 · 分项义务](条文补录301.lean#L180) · [第 14 条 · 分项义务](条文补录301.lean#L201) · [第 15 条 · 期限余量](数值规则.lean#L25) · [第 16 条 · 日数余量](条文补录001.lean#L329) · [第 17 条 · 数量上限](条文补录101.lean#L80) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 19 条 · 数量上限](条文补录101.lean#L92) · [第 20 条 · 完整前件与应办分支](条文补录14803.lean#L28) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 24 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L344) · [26](宿迁市养犬管理条例.lean#L11) · [第 27 条 · 罚款区间](条文补录001.lean#L357) · [第 28 条 · 罚款区间](条文补录001.lean#L373) · [第 29 条 · 罚款区间](条文补录001.lean#L386) · [第 30 条 · 罚款区间](条文补录001.lean#L402) · [第 31 条 · 罚款区间](条文补录001.lean#L415) · [32](宿迁市养犬管理条例.lean#L51) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [第 35 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 36 条 · 何时开始施行](条文补录001.lean#L429) |
| [宿迁市农村公路条例](原文/宿迁市农村公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L223) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 规划方案核对](条文补录1401.lean#L26) · [第 10 条 · 征求职责核对](条文补录2801.lean#L26) · [第 11 条 · 并列行为核对](条文补录2301.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L16) · [第 13 条 · 主体许可行为](条文补录901.lean#L51) · [第 14 条 · 组织实施主体](条文补录2201.lean#L25) · [第 15 条 · 鼓励事项](条文补录1501.lean#L54) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 17 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 21 条 · 直接负责事项](条文补录801.lean#L41) · [第 22 条 · 明确适用的标准或规范](条文补录25501.lean#L9) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [24](宿迁市农村公路条例.lean#L66) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [26](宿迁市农村公路条例.lean#L11) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 及时办理](条文补录1201.lean#L26) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L41) · [30](宿迁市农村公路条例.lean#L40) · [第 31 条 · 分句条件义务](条文补录601.lean#L105) · [第 32 条 · 义务](行为规范001.lean#L20) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 34 条 · 条件义务](条文补录401.lean#L106) · [第 35 条 · 义务](行为规范001.lean#L24) · [第 36 条 · 及时办理](条文补录1201.lean#L39) · [第 37 条 · 并列两项任务](条文补录1101.lean#L52) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 39 条 · 义务](行为规范001.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L32) · [第 41 条 · 义务](行为规范001.lean#L36) · [第 42 条 · 义务](行为规范001.lean#L40) · [第 43 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 44 条 · 明示鼓励分句的参与记录](条文补录30201.lean#L9) · [第 45 条 · 并列义务](条文补录401.lean#L119) · [第 46 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 47 条 · 何时开始施行](条文补录14201.lean#L28) |
| [宿迁市农村水体管护条例](原文/宿迁市农村水体管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [3](宿迁市农村水体管护条例.lean#L11) · [4](宿迁市农村水体管护条例.lean#L37) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 职责分工事项](条文补录801.lean#L56) · [第 7 条 · 并列两项任务](条文补录1101.lean#L78) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 组织活动](条文补录1701.lean#L77) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [第 12 条 · 听取职责核对](条文补录2801.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L164) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 15 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 16 条 · 分句条件义务](条文补录601.lean#L118) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 义务](行为规范001.lean#L172) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 20 条 · 并列两项任务](条文补录1101.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L176) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 法律法规转致](条文补录1001.lean#L52) · [第 25 条 · 罚款区间](数值规则.lean#L39) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 何时开始施行](条文补录001.lean#L442) |
| [宿迁市农贸市场管理条例](原文/宿迁市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L256) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 5 条 · 并列两项任务](条文补录1101.lean#L104) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L183) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 会同职责核对](条文补录2801.lean#L52) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 条件义务](条文补录401.lean#L132) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L60) · [第 16 条 · 并列原则核对](条文补录1401.lean#L39) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L28) · [18](宿迁市农贸市场管理条例.lean#L62) · [第 19 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 20 条 · 清单义务适用](条文补录2001.lean#L27) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 数量下限](条文补录101.lean#L109) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [24](宿迁市农贸市场管理条例.lean#L81) · [25](宿迁市农贸市场管理条例.lean#L11) · [26](宿迁市农贸市场管理条例.lean#L33) · [第 27 条 · 主体许可行为](条文补录901.lean#L64) · [第 28 条 · 义务](行为规范001.lean#L191) · [第 29 条 · 罚款区间](条文补录001.lean#L455) · [第 30 条 · 罚款区间](数值规则.lean#L52) · [第 31 条 · 罚款区间](条文补录001.lean#L469) · [第 32 条 · 罚款区间](条文补录001.lean#L485) · [第 33 条 · 罚款区间](条文补录001.lean#L501) · [第 34 条 · 罚款区间](条文补录001.lean#L517) · [第 35 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 39 条 · 何时开始施行](条文补录14201.lean#L42) |
| [宿迁市制定地方性法规条例](原文/宿迁市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 11 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 日数余量](条文补录001.lean#L530) · [第 16 条 · 分句条件义务](条文补录601.lean#L131) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 18 条 · 行动时效性核对](条文补录2501.lean#L39) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 20 条 · 同一记录办理事项核对](条文补录14801.lean#L11) · [第 21 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 22 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 数量下限](条文补录101.lean#L129) · [第 26 条 · 办理程度核对](条文补录2501.lean#L52) · [第 27 条 · 派员职责核对](条文补录2801.lean#L65) · [第 28 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 书面方式](条文补录1201.lean#L52) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 过半数](条文补录101.lean#L142) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 35 条 · 条件许可行为](条文补录901.lean#L77) · [第 36 条 · 条件义务](条文补录401.lean#L145) · [第 37 条 · 决定审批主体](条文补录2201.lean#L38) · [38](宿迁市制定地方性法规条例.lean#L11) · [第 39 条 · 阶段义务](条文补录501.lean#L41) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 41 条 · 制定编制主体](条文补录2201.lean#L51) · [第 42 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 43 条 · 派员职责核对](条文补录2801.lean#L78) · [第 44 条 · 当时授权分支核对](条文补录3701.lean#L12) · [第 45 条 · 条件义务](条文补录401.lean#L158) · [第 46 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 47 条 · 报告报送要求](条文补录2401.lean#L24) · [第 48 条 · 报告报送要求](条文补录2401.lean#L37) · [第 49 条 · 数量下限](条文补录101.lean#L155) · [第 50 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [51](宿迁市制定地方性法规条例.lean#L35) · [第 52 条 · 暂缓表决记录](条文补录9901.lean#L50) · [第 53 条 · 过半数](条文补录101.lean#L168) · [第 54 条 · 可选行为记录](条文补录9901.lean#L69) · [第 55 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 56 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 57 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 58 条 · 期限余量](数值规则.lean#L65) · [第 59 条 · 首项明确行为的选择办理](条文补录18401.lean#L62) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 61 条 · 工作日数余量](条文补录001.lean#L544) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 64 条 · 过半数](条文补录101.lean#L181) · [第 65 条 · 日数余量](条文补录001.lean#L559) · [第 66 条 · 数量下限](条文补录101.lean#L196) · [第 67 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 68 条 · 加强工作](条文补录1701.lean#L90) · [第 69 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 70 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 71 条 · 加强工作](条文补录1701.lean#L103) · [第 72 条 · 条件义务](条文补录401.lean#L171) · [第 73 条 · 报告报送要求](条文补录2401.lean#L50) · [第 74 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 75 条 · 主体许可行为](条文补录901.lean#L90) · [第 76 条 · 及时办理](条文补录1201.lean#L65) · [第 77 条 · 何时开始施行](条文补录14201.lean#L56) |
| [宿迁市古黄河马陵河西民便河水环境保护条例](原文/宿迁市古黄河马陵河西民便河水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 主语或事项与履行记录](条文补录14804.lean#L12) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [14](宿迁市古黄河马陵河西民便河水环境保护条例.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L198) · [第 18 条 · 组织开展活动](条文补录1701.lean#L116) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 20 条 · 分项义务](条文补录301.lean#L272) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 22 条 · 分项义务](条文补录301.lean#L292) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [26](宿迁市古黄河马陵河西民便河水环境保护条例.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L202) · [第 28 条 · 法律法规转致](条文补录1001.lean#L91) · [第 29 条 · 罚款区间](条文补录001.lean#L572) · [第 30 条 · 罚款区间](数值规则.lean#L79) · [第 31 条 · 罚款区间](条文补录001.lean#L585) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 33 条 · 何时开始施行](条文补录14201.lean#L70) |
| [宿迁市城市快速路管理条例](原文/宿迁市城市快速路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c5949b12ad) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L316) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L209) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 协调关系核对](条文补录2701.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L213) · [9](宿迁市城市快速路管理条例.lean#L75) · [第 10 条 · 禁止行为](条文补录001.lean#L603) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 12 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L97) · [第 13 条 · 分项禁止](条文补录301.lean#L332) · [14](宿迁市城市快速路管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L221) · [第 16 条 · 法律法规转致](条文补录1001.lean#L117) · [第 17 条 · 罚款区间](条文补录001.lean#L622) · [18](宿迁市城市快速路管理条例.lean#L33) · [第 19 条 · 罚款区间](数值规则.lean#L92) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 21 条 · 何时开始施行](条文补录001.lean#L639) |
| [宿迁市城市管线管理条例](原文/宿迁市城市管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列三项任务](条文补录1101.lean#L130) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 普遍禁止](条文补录701.lean#L53) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L77) · [15](宿迁市城市管线管理条例.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L355) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 20 条 · 阶段义务](条文补录501.lean#L80) · [21](宿迁市城市管线管理条例.lean#L29) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 义务](行为规范001.lean#L228) · [第 26 条 · 分项义务](条文补录301.lean#L377) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 28 条 · 分项义务](条文补录301.lean#L399) · [第 29 条 · 分项义务](条文补录301.lean#L420) · [第 30 条 · 期限余量](数值规则.lean#L106) · [第 31 条 · 禁止](行为规范001.lean#L232) · [第 32 条 · 并列两项任务](条文补录1101.lean#L156) · [第 33 条 · 层级履行核对](条文补录4701.lean#L28) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 35 条 · 分项义务](条文补录301.lean#L440) · [第 36 条 · 制定编制主体](条文补录2201.lean#L64) · [第 37 条 · 并列两项任务](条文补录1101.lean#L169) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 39 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 40 条 · 禁止行为](条文补录001.lean#L652) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 42 条 · 并列两项任务](条文补录1101.lean#L182) · [第 43 条 · 义务](行为规范001.lean#L236) · [第 44 条 · 工作日数余量](条文补录001.lean#L671) · [第 45 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 46 条 · 规定要求核对](条文补录1401.lean#L78) · [第 47 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 48 条 · 罚款区间](条文补录001.lean#L684) · [第 49 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L697) · [第 51 条 · 罚款区间](条文补录001.lean#L710) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 53 条 · 独立分句的排除适用与事项核对](条文补录16801.lean#L25) · [第 54 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 55 条 · 何时开始施行](条文补录14201.lean#L84) |
| [宿迁市城市绿地保护条例](原文/宿迁市城市绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 8 条 · 义务](行为规范001.lean#L243) · [第 9 条 · 登记备案要求](条文补录2401.lean#L63) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 11 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 12 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 13 条 · 并列义务](条文补录401.lean#L223) · [14](宿迁市城市绿地保护条例.lean#L11) · [第 15 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 17 条 · 条件义务](条文补录401.lean#L236) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 条件义务](条文补录401.lean#L249) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 23 条 · 日数余量](条文补录001.lean#L723) · [24](宿迁市城市绿地保护条例.lean#L28) · [第 25 条 · 禁止行为](条文补录001.lean#L737) · [第 26 条 · 周期办理](条文补录1201.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L247) · [第 28 条 · 日数余量](条文补录001.lean#L762) · [第 29 条 · 期限余量](数值规则.lean#L120) · [第 30 条 · 数量上限](条文补录101.lean#L209) · [第 31 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 32 条 · 分句条件义务](条文补录601.lean#L144) · [第 33 条 · 工作日数余量](条文补录001.lean#L777) · [第 34 条 · 制定编制主体](条文补录2201.lean#L77) · [第 35 条 · 条件义务](条文补录401.lean#L262) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 37 条 · 数量下限](条文补录101.lean#L222) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 39 条 · 加强工作](条文补录1701.lean#L129) · [第 40 条 · 义务](行为规范001.lean#L251) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 42 条 · 义务](行为规范001.lean#L255) · [第 43 条 · 工作日数余量](条文补录001.lean#L796) · [第 44 条 · 义务](行为规范001.lean#L259) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 46 条 · 罚款区间](条文补录001.lean#L809) · [第 47 条 · 罚款区间](条文补录001.lean#L822) · [第 48 条 · 罚款区间](条文补录001.lean#L835) · [第 49 条 · 罚款区间](条文补录001.lean#L852) · [第 50 条 · 罚款区间](条文补录001.lean#L868) · [第 51 条 · 罚款区间](条文补录001.lean#L883) · [第 52 条 · 倍数罚款](条文补录101.lean#L234) · [第 53 条 · 罚款区间](条文补录001.lean#L896) · [第 54 条 · 罚款区间](条文补录001.lean#L909) · [第 55 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L28) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 57 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 58 条 · 何时开始施行](条文补录14201.lean#L98) |
| [宿迁市大运河文化遗产保护条例](原文/宿迁市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4d2928a4f3f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L464) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 鼓励事项](条文补录1501.lean#L96) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L266) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [10](宿迁市大运河文化遗产保护条例.lean#L11) · [第 11 条 · 指导职责核对](条文补录2801.lean#L91) · [12](宿迁市大运河文化遗产保护条例.lean#L30) · [第 13 条 · 期限余量](数值规则.lean#L138) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 15 条 · 规划方案核对](条文补录1401.lean#L91) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 17 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 18 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 19 条 · 并列三项任务](条文补录1101.lean#L195) · [第 20 条 · 禁止行为](条文补录001.lean#L922) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 义务](行为规范001.lean#L270) · [第 26 条 · 义务](行为规范001.lean#L274) · [第 27 条 · 义务](行为规范001.lean#L278) · [第 28 条 · 义务](行为规范001.lean#L282) · [第 29 条 · 加强工作](条文补录1701.lean#L142) · [第 30 条 · 并列四项任务](条文补录1101.lean#L208) · [第 31 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 32 条 · 法律法规转致](条文补录1001.lean#L156) · [第 33 条 · 罚款区间](条文补录001.lean#L942) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 35 条 · 何时开始施行](条文补录001.lean#L955) |
| [宿迁市安全生产条例](原文/宿迁市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 加强工作](条文补录1701.lean#L155) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 9 条 · 义务](行为规范001.lean#L289) · [第 10 条 · 义务](行为规范001.lean#L293) · [第 11 条 · 鼓励事项](条文补录1501.lean#L110) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 13 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 14 条 · 义务](行为规范001.lean#L297) · [第 15 条 · 分项义务](条文补录301.lean#L481) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L62) · [第 19 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 22 条 · 义务](行为规范001.lean#L301) · [23](宿迁市安全生产条例.lean#L11) · [第 24 条 · 并列三项任务](条文补录1101.lean#L221) · [第 25 条 · 并列义务](条文补录401.lean#L301) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 28 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [29](宿迁市安全生产条例.lean#L27) · [第 30 条 · 义务](行为规范001.lean#L305) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [32](宿迁市安全生产条例.lean#L54) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 35 条 · 制定文件](条文补录1601.lean#L77) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 37 条 · 清单义务适用](条文补录2001.lean#L55) · [第 38 条 · 清单义务适用](条文补录2001.lean#L69) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 40 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 41 条 · 义务](行为规范001.lean#L309) · [第 42 条 · 周期办理](条文补录1201.lean#L104) · [第 43 条 · 并列三项任务](条文补录1101.lean#L234) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 45 条 · 许可条件与方式](条文补录2101.lean#L64) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 47 条 · 并列四项任务](条文补录1101.lean#L247) · [第 48 条 · 义务](行为规范001.lean#L313) · [第 49 条 · 义务](行为规范001.lean#L317) · [第 50 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 51 条 · 阶段义务](条文补录501.lean#L106) · [第 52 条 · 条件禁止](条文补录401.lean#L314) · [第 53 条 · 条件许可行为](条文补录901.lean#L103) · [第 54 条 · 法律法规转致](条文补录1001.lean#L182) · [第 55 条 · 罚款区间](数值规则.lean#L153) · [第 56 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 58 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 59 条 · 何时开始施行](条文补录001.lean#L968) |
| [宿迁市工业固体废物污染环境防治条例](原文/宿迁市工业固体废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L324) · [第 9 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [11](宿迁市工业固体废物污染环境防治条例.lean#L73) · [第 12 条 · 分项义务](条文补录301.lean#L500) · [第 13 条 · 并列依据核对](条文补录2301.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L328) · [第 15 条 · 条件义务](条文补录401.lean#L327) · [16](宿迁市工业固体废物污染环境防治条例.lean#L11) · [第 17 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 20 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 21 条 · 义务](行为规范001.lean#L332) · [第 22 条 · 清单义务适用](条文补录2001.lean#L83) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 24 条 · 义务](行为规范001.lean#L336) · [第 25 条 · 义务](行为规范001.lean#L340) · [26](宿迁市工业固体废物污染环境防治条例.lean#L35) · [第 27 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 28 条 · 义务](行为规范001.lean#L344) · [第 29 条 · 义务](行为规范001.lean#L348) · [第 30 条 · 并列两项任务](条文补录1101.lean#L260) · [第 31 条 · 阶段义务](条文补录501.lean#L119) · [第 32 条 · 法律法规转致](条文补录1001.lean#L208) · [第 33 条 · 罚款区间](数值规则.lean#L166) · [第 34 条 · 罚款区间](条文补录001.lean#L981) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 36 条 · 何时开始施行](条文补录14201.lean#L112) |
| [宿迁市户外广告设施和店招标牌管理条例](原文/宿迁市户外广告设施和店招标牌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 职责分工事项](条文补录801.lean#L146) · [第 4 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 5 条 · 规划方案核对](条文补录1401.lean#L104) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 7 条 · 分句条件义务](条文补录601.lean#L157) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 9 条 · 公示公开要求](条文补录2401.lean#L76) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 数量下限](条文补录101.lean#L248) · [第 12 条 · 任一情形](条文补录001.lean#L994) · [第 13 条 · 分项义务](条文补录301.lean#L520) · [第 14 条 · 分句条件禁止](条文补录601.lean#L170) · [15](宿迁市户外广告设施和店招标牌管理条例.lean#L92) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [第 17 条 · 工作日数余量](条文补录001.lean#L1018) · [第 18 条 · 工作日数余量](条文补录001.lean#L1034) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 日数余量](条文补录001.lean#L1049) · [第 21 条 · 分句条件义务](条文补录601.lean#L183) · [22](宿迁市户外广告设施和店招标牌管理条例.lean#L11) · [第 23 条 · 工作日数余量](条文补录001.lean#L1063) · [第 24 条 · 明示途径核对](条文补录2701.lean#L90) · [第 25 条 · 期限余量](数值规则.lean#L179) · [第 26 条 · 禁止事项正反记录核对](条文补录9701.lean#L132) · [第 27 条 · 周期办理](条文补录1201.lean#L130) · [第 28 条 · 阶段义务](条文补录501.lean#L132) · [第 29 条 · 日数余量](条文补录001.lean#L1078) · [第 30 条 · 数量下限](条文补录101.lean#L260) · [第 31 条 · 日数余量](条文补录001.lean#L1092) · [32](宿迁市户外广告设施和店招标牌管理条例.lean#L60) · [第 33 条 · 分句条件义务](条文补录601.lean#L196) · [第 34 条 · 及时办理](条文补录1201.lean#L143) · [第 35 条 · 罚款区间](条文补录001.lean#L1106) · [第 36 条 · 罚款区间](条文补录001.lean#L1119) · [第 37 条 · 罚款区间](条文补录001.lean#L1132) · [第 38 条 · 罚款区间](条文补录001.lean#L1145) · [第 39 条 · 罚款区间](条文补录001.lean#L1158) · [第 40 条 · 罚款区间](条文补录001.lean#L1171) · [第 41 条 · 罚款区间](条文补录001.lean#L1184) · [第 42 条 · 罚款区间](条文补录001.lean#L1197) · [第 43 条 · 罚款区间](条文补录001.lean#L1210) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 45 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 46 条 · 何时开始施行](条文补录14201.lean#L126) |
| [宿迁市扬尘污染防治条例](原文/宿迁市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L541) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 两项政策用词核对](条文补录6401.lean#L29) · [7](宿迁市扬尘污染防治条例.lean#L11) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 11 条 · 分项义务](条文补录301.lean#L557) · [第 12 条 · 分项义务](条文补录301.lean#L575) · [13](宿迁市扬尘污染防治条例.lean#L69) · [14](宿迁市扬尘污染防治条例.lean#L31) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 16 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 17 条 · 分项义务](条文补录301.lean#L594) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 19 条 · 分项义务](条文补录301.lean#L614) · [第 20 条 · 层级履行核对](条文补录4701.lean#L43) · [第 21 条 · 直接负责事项](条文补录801.lean#L161) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 23 条 · 并列两项任务](条文补录1101.lean#L273) · [第 24 条 · 义务](行为规范001.lean#L355) · [第 25 条 · 阶段义务](条文补录501.lean#L145) · [第 26 条 · 义务](行为规范001.lean#L359) · [第 27 条 · 义务](行为规范001.lean#L363) · [第 28 条 · 法律法规转致](条文补录1001.lean#L234) · [第 29 条 · 罚款区间](条文补录001.lean#L1223) · [第 30 条 · 罚款区间](数值规则.lean#L193) · [第 31 条 · 罚款区间](条文补录001.lean#L1236) · [第 32 条 · 罚款区间](条文补录001.lean#L1255) · [第 33 条 · 罚款区间](条文补录001.lean#L1268) · [第 34 条 · 罚款区间](条文补录001.lean#L1281) · [第 35 条 · 罚款区间](条文补录001.lean#L1294) · [第 36 条 · 罚款区间](条文补录001.lean#L1307) · [第 37 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 39 条 · 何时开始施行](条文补录14201.lean#L140) |
| [宿迁市文明行为促进条例](原文/宿迁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L632) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L370) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [12](宿迁市文明行为促进条例.lean#L60) · [第 13 条 · 禁止行为](条文补录001.lean#L1320) · [第 14 条 · 禁止行为](条文补录001.lean#L1341) · [第 15 条 · 禁止行为](条文补录001.lean#L1364) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L96) · [第 17 条 · 禁止行为](条文补录001.lean#L1384) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 19 条 · 义务](行为规范001.lean#L374) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [第 22 条 · 义务履行逐份记录核对](条文补录14806.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L378) · [第 24 条 · 义务](行为规范001.lean#L382) · [第 25 条 · 办理程度核对](条文补录2501.lean#L104) · [第 26 条 · 义务](行为规范001.lean#L386) · [第 27 条 · 义务](行为规范001.lean#L390) · [第 28 条 · 义务](行为规范001.lean#L394) · [第 29 条 · 义务](行为规范001.lean#L398) · [第 30 条 · 义务](行为规范001.lean#L402) · [第 31 条 · 义务](行为规范001.lean#L406) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L103) · [35](宿迁市文明行为促进条例.lean#L11) · [第 36 条 · 及时办理](条文补录1201.lean#L156) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 38 条 · 罚款区间](条文补录001.lean#L1402) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 40 条 · 罚款区间](条文补录001.lean#L1416) · [第 41 条 · 罚款区间](数值规则.lean#L206) · [42](宿迁市文明行为促进条例.lean#L29) · [第 43 条 · 法律法规转致](条文补录1001.lean#L273) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 46 条 · 何时开始施行](条文补录14201.lean#L154) |
| [宿迁市旅游促进条例](原文/宿迁市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L648) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 并列两项任务](条文补录1101.lean#L286) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L168) · [第 7 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 8 条 · 会同办理](条文补录1201.lean#L169) · [第 9 条 · 义务](行为规范001.lean#L413) · [第 10 条 · 义务](行为规范001.lean#L417) · [第 11 条 · 义务](行为规范001.lean#L421) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L103) · [第 13 条 · 办理程度核对](条文补录2501.lean#L117) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 层级履行核对](条文补录4701.lean#L58) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 并列四项任务](条文补录1101.lean#L299) · [第 18 条 · 鼓励事项](条文补录1501.lean#L166) · [第 19 条 · 鼓励事项](条文补录1501.lean#L180) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [第 21 条 · 分句条件义务](条文补录601.lean#L209) · [第 22 条 · 并列三项任务](条文补录1101.lean#L312) · [第 23 条 · 鼓励事项](条文补录1501.lean#L208) · [第 24 条 · 并列两项任务](条文补录1101.lean#L325) · [第 25 条 · 并列义务](条文补录401.lean#L353) · [第 26 条 · 会同办理](条文补录1201.lean#L182) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [29](宿迁市旅游促进条例.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L425) · [第 31 条 · 并列三项任务](条文补录1101.lean#L338) · [第 32 条 · 分句条件义务](条文补录601.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L429) · [第 34 条 · 并列三项任务](条文补录1101.lean#L351) · [第 35 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 36 条 · 义务](行为规范001.lean#L433) · [第 37 条 · 会同办理](条文补录1201.lean#L195) · [第 38 条 · 义务](行为规范001.lean#L437) · [第 39 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 40 条 · 义务](行为规范001.lean#L441) · [41](宿迁市旅游促进条例.lean#L40) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 43 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 44 条 · 并列三项任务](条文补录1101.lean#L364) · [第 45 条 · 法律法规转致](条文补录1001.lean#L312) · [第 46 条 · 罚款区间](条文补录001.lean#L1432) · [第 47 条 · 罚款区间](条文补录001.lean#L1447) · [第 48 条 · 罚款区间](数值规则.lean#L220) · [第 49 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 50 条 · 何时开始施行](条文补录14201.lean#L168) |
| [宿迁市机动车停车场管理条例](原文/宿迁市机动车停车场管理条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202009/t20200930_1191554.shtml) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L39) · [第 2 条 · 排除适用与事项核对](条文补录48101.lean#L64) · [第 3 条 · 同版术语与属类核对](条文补录48101.lean#L89) · [第 4 条 · 并列原则核对](条文补录48101.lean#L118) · [第 5 条 · 制定文件](条文补录48101.lean#L142) · [第 6 条 · 乡镇和街道职责](条文补录48101.lean#L168) · [第 7 条 · 许可条件与完整事项](条文补录48101.lean#L192) · [第 8 条 · 条件义务](条文补录48101.lean#L219) · [第 9 条 · 适用语境与履行义务](条文补录48101.lean#L294) · [第 10 条 · 条件义务](条文补录48101.lean#L232) · [第 11 条 · 分句条件义务](条文补录48101.lean#L358) · [第 12 条 · 适用语境与履行义务](条文补录48101.lean#L311) · [第 13 条 · 条件义务](条文补录48101.lean#L245) · [第 14 条 · 明确要求的主语或事项与履行记录](条文补录48101.lean#L382) · [第 15 条 · 加强工作](条文补录48101.lean#L411) · [第 16 条 · 条件义务](条文补录48101.lean#L258) · [第 17 条 · 鼓励事项](条文补录48101.lean#L435) · [第 18 条 · 条件下的两项义务](条文补录48101.lean#L462) · [第 19 条 · 配套多阶段核对](条文补录48101.lean#L485) · [第 20 条 · 条件义务](条文补录48101.lean#L271) · [第 21 条 · 本地事项的依据条件与匹配结果](条文补录48101.lean#L506) · [第 22 条 · 阶段义务](条文补录48101.lean#L537) · [第 23 条 · 禁止行为明示修饰语核对](条文补录48101.lean#L587) · [第 24 条 · 指定主体实际经办的核对](条文补录48101.lean#L612) · [第 25 条 · 日数余量](条文补录48101.lean#L641) · [第 26 条 · 适用语境与履行义务](条文补录48101.lean#L328) · [第 27 条 · 工作措施与目标分列核对](条文补录48101.lean#L688) · [第 28 条 · 分项义务](条文补录48101.lean#L720) · [第 29 条 · 条件与规范方向核对](条文补录48101.lean#L776) · [第 30 条 · 分项义务](条文补录48101.lean#L743) · [第 31 条 · 明示主体的整句履行义务](条文补录48101.lean#L801) · [第 32 条 · 完整引文语境下的禁止行为](条文补录48101.lean#L828) · [第 33 条 · 日数余量](条文补录48101.lean#L662) · [34](宿迁市机动车停车场管理条例.lean#L15) · [第 35 条 · 连续编号分项核对·列举禁令的行为命中](条文补录48101.lean#L857) · [第 36 条 · 阶段义务](条文补录48101.lean#L550) · [第 37 条 · 任一情形](条文补录48101.lean#L886) · [第 38 条 · 单独分句中的履行义务](条文补录48101.lean#L913) · [第 39 条 · 明示并列义务同案核对](条文补录48101.lean#L941) · [第 40 条 · 阶段义务](条文补录48101.lean#L563) · [第 41 条 · 直接禁止行为](条文补录48101.lean#L969) · [第 42 条 · 组织活动](条文补录48101.lean#L993) · [第 43 条 · 义务与禁止](条文补录48101.lean#L1019) · [第 44 条 · 及时办理](条文补录48101.lean#L1044) · [第 45 条 · 限期指令核对](条文补录48101.lean#L1068) · [第 46 条 · 罚款区间](条文补录48101.lean#L1094) · [第 47 条 · 罚款区间](条文补录48101.lean#L1107) · [第 48 条 · 责令事项核对](条文补录48101.lean#L1131) · [第 49 条 · 另有规定援引核对](条文补录48101.lean#L1155) · [第 50 条 · 刑事责任分支](条文补录48101.lean#L1182) · [第 51 条 · 何时开始施行](条文补录48101.lean#L1207) |
| [宿迁市洋河双沟酒产区地下水保护条例](原文/宿迁市洋河双沟酒产区地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L448) · [第 5 条 · 职责分工事项](条文补录801.lean#L191) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 加强工作](条文补录1701.lean#L181) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 9 条 · 条件义务](条文补录401.lean#L366) · [第 10 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 11 条 · 阶段义务](条文补录501.lean#L171) · [第 12 条 · 条件义务](条文补录401.lean#L379) · [13](宿迁市洋河双沟酒产区地下水保护条例.lean#L11) · [第 14 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 15 条 · 条件禁止](条文补录401.lean#L392) · [16](宿迁市洋河双沟酒产区地下水保护条例.lean#L31) · [第 17 条 · 义务](行为规范001.lean#L452) · [第 18 条 · 鼓励事项](条文补录1501.lean#L236) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 20 条 · 义务](行为规范001.lean#L456) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 22 条 · 明示途径核对](条文补录2701.lean#L116) · [第 23 条 · 义务](行为规范001.lean#L460) · [第 24 条 · 义务](行为规范001.lean#L464) · [第 25 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L182) · [第 26 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 29 条 · 罚款区间](条文补录001.lean#L1460) · [第 30 条 · 罚款区间](条文补录001.lean#L1473) · [第 31 条 · 罚款区间](数值规则.lean#L233) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 法律法规转致](条文补录1001.lean#L338) · [第 34 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 35 条 · 何时开始施行](条文补录14201.lean#L182) |
| [宿迁市海绵城市条例](原文/宿迁市海绵城市条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979) | 37 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L129) · [第 10 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L235) · [13](宿迁市海绵城市条例.lean#L11) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 15 条 · 并列义务](条文补录401.lean#L405) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 17 条 · 义务](行为规范001.lean#L47) · [第 18 条 · 义务](行为规范001.lean#L51) · [第 19 条 · 条件禁止](条文补录401.lean#L418) · [第 20 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L55) · [第 22 条 · 办理管理主体](条文补录2201.lean#L90) · [第 23 条 · 分项义务](条文补录301.lean#L664) · [第 24 条 · 义务](行为规范001.lean#L59) · [第 25 条 · 禁止](行为规范001.lean#L63) · [第 26 条 · 清单职责适用](条文补录2001.lean#L111) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 28 条 · 义务](行为规范001.lean#L67) · [第 29 条 · 义务](行为规范001.lean#L71) · [第 30 条 · 义务](行为规范001.lean#L75) · [第 31 条 · 义务](行为规范001.lean#L79) · [32](宿迁市海绵城市条例.lean#L40) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L351) · [第 35 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 37 条 · 何时开始施行](条文补录14201.lean#L196) |
| [宿迁市消防条例](原文/宿迁市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 4 条 · 分项义务](条文补录301.lean#L685) · [第 5 条 · 逐项分工核对](条文补录4301.lean#L44) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L199) · [7](宿迁市消防条例.lean#L11) · [第 8 条 · 义务](行为规范001.lean#L471) · [第 9 条 · 普遍义务](条文补录701.lean#L105) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 11 条 · 明示主体的整句履行义务](条文补录15001.lean#L11) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 13 条 · 并列义务](条文补录401.lean#L431) · [第 14 条 · 阶段义务](条文补录501.lean#L184) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 19 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L96) · [21](宿迁市消防条例.lean#L77) · [第 22 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 23 条 · 清单义务适用](条文补录2001.lean#L125) · [第 24 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L138) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L281) · [28](宿迁市消防条例.lean#L95) · [第 29 条 · 清单义务适用](条文补录2001.lean#L139) · [30](宿迁市消防条例.lean#L109) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L237) · [32](宿迁市消防条例.lean#L124) · [第 33 条 · 数量下限](条文补录101.lean#L271) · [第 34 条 · 并列两项任务](条文补录1101.lean#L377) · [第 35 条 · 义务](行为规范001.lean#L475) · [第 36 条 · 鼓励事项](条文补录1501.lean#L250) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 38 条 · 分项禁止](条文补录301.lean#L706) · [第 39 条 · 义务](行为规范001.lean#L479) · [第 40 条 · 条件义务](条文补录401.lean#L444) · [41](宿迁市消防条例.lean#L143) · [第 42 条 · 当时授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 条件义务](条文补录401.lean#L457) · [44](宿迁市消防条例.lean#L38) · [第 45 条 · 分句条件义务](条文补录601.lean#L261) · [第 46 条 · 义务](行为规范001.lean#L483) · [第 47 条 · 层级履行核对](条文补录4701.lean#L73) · [第 48 条 · 法律法规转致](条文补录1001.lean#L364) · [第 49 条 · 罚款区间](数值规则.lean#L246) · [第 50 条 · 罚款区间](条文补录001.lean#L1486) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 52 条 · 何时开始施行](条文补录001.lean#L1499) |
| [宿迁市湿地保护条例](原文/宿迁市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3) | 33 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](宿迁市湿地保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 义务限定核对·用途限定](条文补录10001.lean#L33) · [第 7 条 · 义务](行为规范001.lean#L490) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L264) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L494) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [13](宿迁市湿地保护条例.lean#L42) · [第 14 条 · 普遍禁止](条文补录701.lean#L118) · [第 15 条 · 工作日数余量](条文补录001.lean#L1512) · [第 16 条 · 数量上限](条文补录101.lean#L283) · [第 17 条 · 主体许可行为](条文补录901.lean#L116) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 19 条 · 义务](行为规范001.lean#L498) · [第 20 条 · 义务](行为规范001.lean#L502) · [第 21 条 · 义务](行为规范001.lean#L506) · [第 22 条 · 阶段义务](条文补录501.lean#L197) · [第 23 条 · 制定编制主体](条文补录2201.lean#L103) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 26 条 · 义务](行为规范001.lean#L510) · [第 27 条 · 义务](行为规范001.lean#L514) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 30 条 · 法律法规转致](条文补录1001.lean#L390) · [第 31 条 · 罚款区间](条文补录001.lean#L1528) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L403) · [33](施行日期.lean#L1) |
| [宿迁市生活垃圾分类管理条例](原文/宿迁市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L730) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 主体许可行为](条文补录901.lean#L129) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 6 条 · 鼓励事项](条文补录1501.lean#L278) · [第 7 条 · 直接负责事项](条文补录801.lean#L236) · [第 8 条 · 义务](行为规范001.lean#L521) · [第 9 条 · 支持事项](条文补录1501.lean#L292) · [第 10 条 · 义务](行为规范001.lean#L525) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L529) · [第 13 条 · 并列义务](条文补录401.lean#L470) · [第 14 条 · 分句条件义务](条文补录601.lean#L287) · [第 15 条 · 禁止](行为规范001.lean#L533) · [第 16 条 · 并列两项任务](条文补录1101.lean#L390) · [第 17 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 18 条 · 适应关系核对](条文补录2701.lean#L142) · [19](宿迁市生活垃圾分类管理条例.lean#L11) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 21 条 · 义务](行为规范001.lean#L537) · [第 22 条 · 义务](行为规范001.lean#L541) · [第 23 条 · 禁令中的两个并列分支](条文补录14805.lean#L12) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 25 条 · 分项义务](条文补录301.lean#L746) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 27 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [28](宿迁市生活垃圾分类管理条例.lean#L36) · [第 29 条 · 分项义务](条文补录301.lean#L769) · [第 30 条 · 条件义务](条文补录401.lean#L483) · [第 31 条 · 义务](行为规范001.lean#L545) · [第 32 条 · 鼓励事项](条文补录1501.lean#L306) · [第 33 条 · 加强工作](条文补录1701.lean#L194) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 35 条 · 义务](行为规范001.lean#L549) · [第 36 条 · 义务](行为规范001.lean#L553) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 38 条 · 主体权利行使](条文补录901.lean#L142) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 40 条 · 罚款区间](条文补录001.lean#L1541) · [第 41 条 · 罚款区间](条文补录001.lean#L1554) · [第 42 条 · 罚款区间](条文补录001.lean#L1567) · [第 43 条 · 罚款区间](数值规则.lean#L259) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 45 条 · 何时开始施行](条文补录14201.lean#L210) |
| [宿迁市电子商务产业发展条例](原文/宿迁市电子商务产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L790) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L130) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 7 条 · 义务](行为规范001.lean#L560) · [第 8 条 · 义务](行为规范001.lean#L564) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 10 条 · 并列三项任务](条文补录1101.lean#L403) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 12 条 · 并列两项任务](条文补录1101.lean#L416) · [第 13 条 · 义务](行为规范001.lean#L568) · [第 14 条 · 并列两项任务](条文补录1101.lean#L429) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 16 条 · 并列两项任务](条文补录1101.lean#L442) · [第 17 条 · 鼓励事项](条文补录1501.lean#L320) · [第 18 条 · 并列两项任务](条文补录1101.lean#L455) · [第 19 条 · 支持事项](条文补录1501.lean#L334) · [第 20 条 · 并列三项任务](条文补录1101.lean#L468) · [第 21 条 · 义务](行为规范001.lean#L572) · [22](宿迁市电子商务产业发展条例.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L576) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 27 条 · 各级职责](条文补录701.lean#L131) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 29 条 · 并列四项任务](条文补录1101.lean#L481) · [第 30 条 · 并列三项任务](条文补录1101.lean#L494) · [第 31 条 · 义务](行为规范001.lean#L580) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 33 条 · 义务](行为规范001.lean#L584) · [第 34 条 · 义务](行为规范001.lean#L588) · [第 35 条 · 分句条件义务](条文补录601.lean#L300) · [第 36 条 · 义务](行为规范001.lean#L592) · [37](宿迁市电子商务产业发展条例.lean#L31) · [第 38 条 · 并列两项任务](条文补录1101.lean#L507) · [第 39 条 · 义务](行为规范001.lean#L596) · [第 40 条 · 义务](行为规范001.lean#L600) · [第 41 条 · 推动职责核对](条文补录2801.lean#L156) · [第 42 条 · 并列三项任务](条文补录1101.lean#L520) · [第 43 条 · 何时开始施行](条文补录001.lean#L1580) |
| [宿迁市社会信用条例](原文/宿迁市社会信用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 义务](行为规范001.lean#L607) · [第 6 条 · 加强工作](条文补录1701.lean#L207) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 9 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 11 条 · 义务限定核对·用途限定](条文补录10001.lean#L54) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 14 条 · 条件义务](条文补录401.lean#L496) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 16 条 · 义务](行为规范001.lean#L611) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 18 条 · 义务](行为规范001.lean#L615) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 20 条 · 但书及除外情形与一般规则](条文补录23301.lean#L8) · [第 21 条 · 鼓励事项](条文补录1501.lean#L348) · [第 22 条 · 可选行为记录](条文补录9901.lean#L88) · [23](宿迁市社会信用条例.lean#L11) · [第 24 条 · 单独分句中的选择办理](条文补录16401.lean#L101) · [第 25 条 · 义务](行为规范001.lean#L619) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L168) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 28 条 · 主体许可行为](条文补录901.lean#L155) · [第 29 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 30 条 · 分句条件义务](条文补录601.lean#L313) · [第 31 条 · 条件义务](条文补录401.lean#L509) · [第 32 条 · 义务](行为规范001.lean#L623) · [第 33 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 34 条 · 征求职责核对](条文补录2801.lean#L169) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 37 条 · 鼓励事项](条文补录1501.lean#L362) · [第 38 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 39 条 · 禁止行为](条文补录001.lean#L1593) · [第 40 条 · 同句分段核对权利与权利](条文补录13001.lean#L12) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 42 条 · 条件义务](条文补录401.lean#L522) · [第 43 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 44 条 · 条件义务](条文补录401.lean#L535) · [第 45 条 · 期限余量](数值规则.lean#L272) · [第 46 条 · 条件义务](条文补录401.lean#L548) · [第 47 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 48 条 · 条件义务](条文补录401.lean#L561) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 52 条 · 义务](行为规范001.lean#L627) · [53](宿迁市社会信用条例.lean#L30) · [第 54 条 · 义务](行为规范001.lean#L631) · [第 55 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 56 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 57 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 58 条 · 何时开始施行](条文补录14201.lean#L224) |
| [宿迁市窨井盖安全管理条例](原文/宿迁市窨井盖安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 直接适用与事项核对](条文补录14802.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 4 条 · 并列三项任务](条文补录1101.lean#L533) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 7 条 · 义务](行为规范001.lean#L638) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 9 条 · 按项核对办理规定](条文补录9301.lean#L165) · [10](宿迁市窨井盖安全管理条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L574) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [第 13 条 · 阶段义务](条文补录501.lean#L223) · [第 14 条 · 义务](行为规范001.lean#L642) · [第 15 条 · 分项义务](条文补录301.lean#L807) · [第 16 条 · 禁止行为](条文补录001.lean#L1611) · [第 17 条 · 选项和义务分句分别核对](条文补录10301.lean#L44) · [第 18 条 · 日数余量](条文补录001.lean#L1630) · [19](宿迁市窨井盖安全管理条例.lean#L34) · [第 20 条 · 期限余量](数值规则.lean#L285) · [第 21 条 · 罚款上限](条文补录101.lean#L295) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L442) · [第 24 条 · 参照执行与事项核对](条文补录8501.lean#L123) · [第 25 条 · 何时开始施行](条文补录001.lean#L1646) |
| [宿迁市骆马湖水环境保护条例](原文/宿迁市骆马湖水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [2](宿迁市骆马湖水环境保护条例.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 鼓励事项](条文补录1501.lean#L376) · [第 5 条 · 直接负责事项](条文补录801.lean#L281) · [6](宿迁市骆马湖水环境保护条例.lean#L76) · [第 7 条 · 义务](行为规范001.lean#L649) · [第 8 条 · 并列两项任务](条文补录1101.lean#L546) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [10](宿迁市骆马湖水环境保护条例.lean#L46) · [第 11 条 · 规划方案核对](条文补录1401.lean#L130) · [第 12 条 · 及时办理](条文补录1201.lean#L208) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L653) · [第 15 条 · 义务](行为规范001.lean#L657) · [第 16 条 · 分项禁止](条文补录301.lean#L829) · [第 17 条 · 义务](行为规范001.lean#L661) · [第 18 条 · 义务](行为规范001.lean#L665) · [第 19 条 · 义务](行为规范001.lean#L669) · [第 20 条 · 义务](行为规范001.lean#L673) · [第 21 条 · 义务](行为规范001.lean#L677) · [第 22 条 · 义务](行为规范001.lean#L681) · [第 23 条 · 义务](行为规范001.lean#L685) · [第 24 条 · 义务](行为规范001.lean#L689) · [第 25 条 · 义务](行为规范001.lean#L693) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 27 条 · 规定要求核对](条文补录1401.lean#L143) · [第 28 条 · 会同办理](条文补录1201.lean#L221) · [第 29 条 · 适用语境与选择办理](条文补录13801.lean#L96) · [第 30 条 · 义务](行为规范001.lean#L697) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 32 条 · 义务](行为规范001.lean#L701) · [第 33 条 · 义务](行为规范001.lean#L705) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 35 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 37 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 38 条 · 罚款区间](条文补录001.lean#L1659) · [第 39 条 · 罚款区间](数值规则.lean#L298) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 42 条 · 何时开始施行](条文补录14201.lean#L238) |

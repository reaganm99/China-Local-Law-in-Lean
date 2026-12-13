# 驻马店市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 606 / 606 个可计条号，其中 590 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [驻马店市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0)

索引公布日 2021-06-28，施行日 2021-08-01。

> 第十一条　各乡（镇）人民政府所在地至少规划建设一所公办幼儿园、一所公办小学和一所公办初中。
> 县（区）人民政府应当根据学龄人口变动情况，在边远农村合理规划设置小学教学点、寄宿制学校。

[第 11 条 · 第一款 · 查看 Lean 形式化](驻马店市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。乡镇政府所在地分别达到三类公办学校的最低规划建设数量 -/
def meetsTownMinimum (kindergarten primary junior : Nat) : Bool :=
  (kindergarten >= 1) && (primary >= 1) && (junior >= 1)

theorem zeroPrimaryFails (kindergarten junior : Nat) :
    meetsTownMinimum kindergarten 0 junior = false := by
  simp [meetsTownMinimum]

example : meetsTownMinimum 1 1 1 = true := by decide
example : meetsTownMinimum 2 1 0 = false := by decide
```

</details>

> 第十三条　经批准的中小学校、幼儿园专项规划，任何单位和个人不得擅自变更。
> 因国家和省重大建设工程或者经评估确需变更的，应当按照
> 法定程序报批、备案，并向社会公布。

[第 13 条 · 第二款 · 查看 Lean 形式化](驻马店市中小学校幼儿园规划建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。重大工程引起或经评估确需的规划变更履行法定报批、备案与公开程序 -/
def meetsChangeProcedure (majorProject assessedNecessary approved filed published : Bool) : Bool :=
  (majorProject || assessedNecessary) && approved && filed && published

theorem unpublishedChangeFails (project assessment approval filing : Bool) :
    meetsChangeProcedure project assessment approval filing false = false := by
  simp [meetsChangeProcedure]

example : meetsChangeProcedure false true true true true = true := by decide
example : meetsChangeProcedure true false true false true = false := by decide
```

</details>

### [驻马店市农村生活垃圾治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　农村生活垃圾治理坚持政府主导、公众参与、源头治理、因地制宜、综合利用的原则，促进农村生活垃圾的减量化、资源化、无害化。

[第 3 条 · 五项治理原则 · 查看 Lean 形式化](驻马店市农村生活垃圾治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五项治理原则。分别核对政府主导、公众参与、源头治理、因地制宜和综合利用。 -/
def reflectsPrinciples (governmentLead publicInput sourceControl localAdaptation reuse : Bool) :
    Bool :=
  publicInput && governmentLead && sourceControl && localAdaptation && reuse

theorem principles_require_public_participation (lead source localFit reuse : Bool) :
    reflectsPrinciples lead false source localFit reuse = false := rfl

example : reflectsPrinciples true true true true true = true := rfl
example : reflectsPrinciples true true false true true = false := rfl
```

</details>

> 第十九条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依据本条例做好本辖区农村生活垃圾治理工作。

[第 19 条 · 开发区管理机构承办本辖区治理 · 查看 Lean 形式化](驻马店市农村生活垃圾治理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区管理机构承办本辖区治理。市政府设立的管理机构依授权承办其辖区内事项。 -/
def zoneHandles (cityEstablished cityAuthorized withinArea : Bool) : Bool :=
  cityEstablished && cityAuthorized && withinArea

theorem authorized_zone_handles_own_area : zoneHandles true true true = true := rfl

example : zoneHandles true false true = false := rfl
example : zoneHandles true true false = false := rfl
```

</details>

### [驻马店市城市供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十七条　城市公共供水企业和自建设施供水单位应当对其管理的供水设施定期检测，发现供水设施因老化、损坏等原因致使漏损或者供水水质、水压不符合标准的，应当及时维修、更新或者改造，确保供水设施安全运行。

[第 17 条 · 供水设施管理单位的定期检测和维护 · 查看 Lean 形式化](驻马店市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供水设施管理单位的定期检测和维护。管理单位应定期检测。设施状况导致漏损、水质不达标或水压不达标时，应及时维修、更新或改造。 -/
def periodicInspectionRequired (coveredManager : Bool) : Bool :=
  coveredManager

def timelyResponseRequired (coveredManager causedByFacility leakage qualityFailure pressureFailure : Bool) : Bool :=
  coveredManager && causedByFacility && (leakage || qualityFailure || pressureFailure)

theorem pressure_failure_triggers_response (leakage qualityFailure : Bool) :
    timelyResponseRequired true true leakage qualityFailure true = true := by
  cases leakage <;> cases qualityFailure <;> decide

example : timelyResponseRequired true true true false false = true := by decide
example : timelyResponseRequired true false true false false = false := by decide
```

</details>

### [驻马店市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76)

索引公布日 2022-11-18，施行日 2022-12-01。

> 第二十二条　城市公共汽车客运经营者应当文明经营、安全运营，制定和实施作业计划，合理调度运营车辆和从业人员，保障社会公众的正常出行，并遵守以下规定：
> （一）按照规定的线路、时间、站点、班次和车型运营；
> （二）执行政府规定的票价标准和对特殊人群的减免规定，并提供发票；
> （三）在规定位置设置老、幼、病、残、孕乘客专用座位；
> （四）在无人售票车辆上配置符合规定的投币箱、电子读卡器、移动支付设备、电子报站等设备；
> （五）建立实时查询、车辆运营调度、安全监控、应急处置等智能化信息管理系统；
> （六）在车辆内张贴乘车规则、运行线路图、禁烟标识和投诉举报电话等；
> （七）车辆整洁卫生，服务设施齐全，安全性能和环保指标符合国家规定的技术规范；
> （八）依法应当遵守的其他规定。

[第 22 条 · 第二项 · 查看 Lean 形式化](驻马店市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。公交经营者须执行政府票价和特殊人群减免规定并提供发票 -/
def meetsFareDuties (usesOfficialFare appliesDiscounts providesInvoice : Bool) : Bool :=
  usesOfficialFare && appliesDiscounts && providesInvoice

theorem invoiceRequiredForFareCompliance (fare discounts : Bool) :
    meetsFareDuties fare discounts false = false := by
  simp [meetsFareDuties]

example : meetsFareDuties true true true = true := by decide
example : meetsFareDuties true false true = false := by decide
```

</details>

> 第二十五条　乘客应当遵守以下规定：
> （一）遵守乘车秩序，在规定的停靠站点依次上下车；
> （二）主动交费或者出示免费乘车凭证；
> （三）不得食用有刺激性的异味物品；
> （四）不得携带畜禽、猫、狗等动物乘车，导盲犬除外；
> （五）不得在车厢内吸烟或者向车内外随意吐痰、乱扔垃圾；
> （六）不得躺卧、占座、踩踏座椅；
> （七）醉酒者、无人监护的精神病患者以及无成年人带领的学龄前儿童不得乘车；
> （八）遵守应急管理和突发公共卫生事件应急规定；
> （九）其他有关乘车规定。
> 违反上述规定的，驾驶员、乘务员应当及时制止；不听劝告的，可以拒绝其乘车。

[第 25 条 · 第二项和第四项 · 查看 Lean 形式化](驻马店市城市公共汽车客运条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项和第四项。乘客主动交费或出示免费凭证，携带动物时仅导盲犬属于本项例外 -/
inductive PassengerAnimal where
  | none | guideDog | restricted

def meetsPassengerFareAndAnimalRules
    (paid freeProof : Bool) (animal : PassengerAnimal) : Bool :=
  (paid || freeProof) && (match animal with
    | .none | .guideDog => true
    | .restricted => false)

theorem paymentDoesNotWaiveAnimalRestriction (freeProof : Bool) :
    meetsPassengerFareAndAnimalRules true freeProof .restricted = false := by
  simp [meetsPassengerFareAndAnimalRules]

example : meetsPassengerFareAndAnimalRules false true .guideDog = true := by decide
example : meetsPassengerFareAndAnimalRules false false .none = false := by decide
```

</details>

### [驻马店市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　市容环境卫生管理工作坚持统一领导、分级负责，属地管理、责任区划，公众参与、社会监督的原则。

[第 3 条 · 市容环境卫生管理原则 · 查看 Lean 形式化](驻马店市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生管理原则。核对统一领导、分级负责、属地管理、责任区划、公众参与和社会监督。 -/
def reflectsPrinciples (lead responsibility territorial districts participation oversight : Bool) :
    Bool :=
  oversight && lead && responsibility && territorial && districts && participation

theorem principles_require_social_oversight (lead responsibility territorial districts publicInput :
    Bool) : reflectsPrinciples lead responsibility territorial districts publicInput false = false :=
  rfl

example : reflectsPrinciples true true true true true true = true := rfl
example : reflectsPrinciples true true true false true true = false := rfl
```

</details>

### [驻马店市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第四十二条　违反本条例第二十八条第二款规定，使用有病虫害的苗木、花草和种子进行绿化的，责令停止违法行为，限期改正，并处三万元罚款。

[第 42 条 · 违反第二十八条第二款的城市绿化行为 · 查看 Lean 形式化](驻马店市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十八条第二款的城市绿化行为。责令停止、限期改正并处三万元罚款。 -/
structure GreeningSanction where
  stop : Bool
  timedCorrection : Bool
  fineYuan : Nat
  deriving DecidableEq

def greeningSanction (violation : Bool) : GreeningSanction :=
  if violation then ⟨true, true, 30000⟩ else ⟨false, false, 0⟩

theorem violation_requires_correction_and_fine :
    (greeningSanction true).timedCorrection = true ∧
    (greeningSanction true).fineYuan = 30000 := by decide

example : greeningSanction true = ⟨true, true, 30000⟩ := by decide
example : greeningSanction false = ⟨false, false, 0⟩ := by decide
```

</details>

### [驻马店市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十一条　易产生扬尘的煤炭、煤矸石、煤渣、煤灰、水泥、石灰、石膏、砂土等物料堆放场所应当采取密闭措施，不能进行密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治扬尘污染。

[第 21 条 · 易产生扬尘物料堆放场所 · 查看 Lean 形式化](驻马店市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易产生扬尘物料堆放场所。应采取密闭措施，不能密闭时要求围挡不低于堆放物并有效覆盖。 -/
def dustStorageComplies (canEnclose enclosed tightBarrier effectiveCover : Bool)
    (pileHeight barrierHeight : Nat) : Bool :=
  if canEnclose then enclosed
  else tightBarrier && decide (pileHeight ≤ barrierHeight) && effectiveCover

theorem low_barrier_fails (pileHeight barrierHeight : Nat) (h : barrierHeight < pileHeight) :
    dustStorageComplies false false true true pileHeight barrierHeight = false := by
  simp [dustStorageComplies, Nat.not_le_of_gt h]

example : dustStorageComplies false false true true 3 3 = true := by decide
example : dustStorageComplies false false true false 3 4 = false := by decide
```

</details>

> 第四十二条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依照本条例做好辖区内的大气污染防治工作。

[第 42 条 · 市政府设立的开发区管理机构承担大气污染防治工作 · 查看 Lean 形式化](驻马店市大气污染防治条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府设立的开发区管理机构承担大气污染防治工作。以市政府授权和本辖区为条件，依条例开展工作。 -/
def delegatedDistrictDuty (establishedByCity authorized byTerritory : Bool) : Bool :=
  establishedByCity && authorized && byTerritory

theorem no_district_duty_without_authorization (establishedByCity byTerritory : Bool) :
    delegatedDistrictDuty establishedByCity false byTerritory = false := by
  cases establishedByCity <;> cases byTerritory <;> decide

example : delegatedDistrictDuty true true true = true := by decide
example : delegatedDistrictDuty true true false = false := by decide
```

</details>

### [驻马店市市政设施管理条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489)

索引公布日 2020-12-31，施行日 2021-03-01。

> 第十二条　市政设施工程竣工，经验收合格后，方可交付使用；未经验收或者验收不合格的，不得交付使用。符合产权移交条件的，建设单位应当在三十个工作日内向市政设施主管部门移交。
> 3.  养护和维修

[第 12 条 · 竣工交付与产权移交 · 查看 Lean 形式化](驻马店市市政设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工交付与产权移交。竣工设施经验收合格方可交付，符合产权移交条件的三十个工作日内移交主管部门 -/
def canDeliverFacility (completed accepted : Bool) : Bool := completed && accepted

def meetsTransferDuty (transferRequired toAuthority : Bool) (workdays : Nat) : Bool :=
  !transferRequired || (toAuthority && (workdays <= 30))

theorem failedAcceptanceBarsDelivery (completed : Bool) :
    canDeliverFacility completed false = false := by
  simp [canDeliverFacility]

example : canDeliverFacility true true = true ∧ meetsTransferDuty true true 30 = true := by decide
example : meetsTransferDuty true true 31 = false := by decide
```

</details>

> 第三十三条　从事爆破、钻探、打桩、顶进、挖掘等可能影响城市排水设施安全活动的，应当与设施产权人或者维护运营单位共同制定设施保护方案，并采取相应的安全保护措施。

[第 33 条 · 可能影响城市排水设施安全的活动及其保护义务 · 查看 Lean 形式化](驻马店市市政设施管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可能影响城市排水设施安全的活动及其保护义务。以活动可能影响城市排水设施安全为触发条件。触发时，活动方须与产权人或者维护运营单位共同制定设施保护方案，并采取相应的安全保护措施。 -/
def meetsDrainageProtectionRule (mayAffectDrainageSafety jointPlanWithOwner
    jointPlanWithOperator correspondingMeasures : Bool) : Bool :=
  !mayAffectDrainageSafety ||
    ((jointPlanWithOwner || jointPlanWithOperator) && correspondingMeasures)

theorem drainageProtectionRequiresMeasures (owner operator : Bool) :
    meetsDrainageProtectionRule true owner operator false = false := by
  cases owner <;> cases operator <;> decide

example : meetsDrainageProtectionRule true true false true = true := by decide
example : meetsDrainageProtectionRule true false true true = true := by decide
example : meetsDrainageProtectionRule true false false true = false := by decide
example : meetsDrainageProtectionRule true true false false = false := by decide
example : meetsDrainageProtectionRule false false false false = true := by decide
```

</details>

> 第三十七条　因城市建设确需迁移、占用、拆除城市照明设施的，建设单位应当报经市政设施主管部门同意，并按照规定予以补建或者补偿。

[第 37 条 · 城市照明设施迁移、占用和拆除 · 查看 Lean 形式化](驻马店市市政设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市照明设施迁移、占用和拆除。因城市建设确需实施相关行为时须取得主管部门同意，并按规定补建或补偿 -/
def meetsLightingChangeDuty (required approved rebuilt compensated : Bool) : Bool :=
  !required || (approved && (rebuilt || compensated))

theorem unapprovedLightingChangeFails (rebuilt compensated : Bool) :
    meetsLightingChangeDuty true false rebuilt compensated = false := by
  simp [meetsLightingChangeDuty]

example : meetsLightingChangeDuty true true false true = true := by decide
example : meetsLightingChangeDuty true true false false = false := by decide
```

</details>

### [驻马店市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e)

索引公布日 2022-06-21，施行日 2022-08-01。

> 第九条　在执行公务活动中，应当遵守下列行为规范：
> （一）语言文明规范、着装整洁得体；
> （二）平等对待服务对象；
> （三）按照规定主动出示工作证件或者其他执行公务证件，亮明身份；
> （四）不拒绝、不推诿、不拖延、不敷衍属于职责范围内的事项；
> （五）法律、法规的其他规定。

[第 9 条 · 第一至第四项 · 查看 Lean 形式化](驻马店市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至第四项。执行公务须文明规范、平等对待，按规定主动亮证，不拒绝、推诿、拖延或敷衍职责内事项 -/
def meetsPublicServiceRules (civil equal credentialRequired credentialShown dutiesHandled : Bool) : Bool :=
  civil && equal && (!credentialRequired || credentialShown) && dutiesHandled

theorem missingRequiredCredentialFails (civil equal handled : Bool) :
    meetsPublicServiceRules civil equal true false handled = false := by
  simp [meetsPublicServiceRules]

example : meetsPublicServiceRules true true true true true = true := by decide
example : meetsPublicServiceRules true true false false false = false := by decide
```

</details>

> 第二十一条　市、县（区）精神文明建设指导委员会办事机构应当根据本辖区实际情况制定不文明行为重点治理清单，并根据本辖区文明行为促进工作的开展情况，适时调整不文明行为重点治理清单内容。清单制定时应当征求公众意见，报本级精神文明建设指导委员会批准后，向社会公布。
> 市、县（区）精神文明建设指导委员会办事机构应当根据重点治理清单，制定工作方案，并组织实施。

[第 21 条 · 第一款清单制定程序 · 查看 Lean 形式化](驻马店市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款清单制定程序。制定重点治理清单时须征求公众意见，并在本级委员会批准后向社会公布 -/
def meetsListProcedure (consulted approvedBeforePublication published : Bool) : Bool :=
  consulted && approvedBeforePublication && published

theorem consultationRequiredForList (approved published : Bool) :
    meetsListProcedure false approved published = false := by
  simp [meetsListProcedure]

example : meetsListProcedure true true true = true := by decide
example : meetsListProcedure true false true = false := by decide
```

</details>

### [驻马店市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a)

索引公布日 2024-07-02，施行日 2024-07-02。

> 第一条　为了加强燃气管理，保障燃气供应，规范燃气经营和使用行为，防止和减少燃气安全事故，维护燃气经营者和燃气用户的合法权益，促进燃气事业高质量发展，根据《城镇燃气管理条例》和有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的燃气供应与经营使用规范 · 查看 Lean 形式化](驻马店市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的燃气供应与经营使用规范。将保障燃气供应和规范经营、使用作为所列目标。 -/
inductive Purpose where
  | supply | regulateOperations | regulateUse | setRetailPrice
  deriving DecidableEq

def statedPurpose : Purpose → Bool
  | .supply | .regulateOperations | .regulateUse => true
  | .setRetailPrice => false

theorem supply_is_stated_purpose : statedPurpose .supply = true := rfl

example : statedPurpose .regulateUse = true := rfl
example : statedPurpose .setRetailPrice = false := rfl
```

</details>

> 第二十五条　燃气计量装置出现故障不能准确计量时，按照燃气用户上年度同季节用气量收取燃气费；无法确定燃气用户上年度同季节用气量的，按照本地区同类型燃气用户平均用气量计算收费。
> IC卡等智能燃气计量装置不能准确计量时，以基表计量为基础计算收费。
> 积极推广先进的燃气计量装置，发展智慧燃气。

[第 25 条 · 普通故障与智能计量不准确的计费依据 · 查看 Lean 形式化](驻马店市燃气管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普通故障与智能计量不准确的计费依据。智能装置不准确时取基表，其余故障优先取上年度同季节用量，其后取地区同类均值。 -/
def billedUse (smartInaccurate : Bool) (sameSeason : Option Nat)
    (localAverage baseMeter : Nat) : Nat :=
  if smartInaccurate then baseMeter else sameSeason.getD localAverage

theorem missing_history_uses_local_average (average base : Nat) :
    billedUse false none average base = average := rfl

example : billedUse false (some 30) 20 10 = 30 := rfl
example : billedUse true (some 30) 20 10 ≠ 30 := by decide
```

</details>

### [驻马店市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df)

索引公布日 2024-08-21，施行日 2024-10-01。

> 第二十三条　住宅小区电梯的改造、修理、更新以及加装视频监控设施、配置备用电源或者电梯自动救援操作装置，需要使用专项维修资金的，依照有关规定核准并拨付。

[第 23 条 · 住宅小区符合本条范围的电梯项目使用专项维修资金 · 查看 Lean 形式化](驻马店市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区符合本条范围的电梯项目使用专项维修资金。属于列举事项且需要使用专项维修资金时，依有关规定核准并拨付。 -/
def fundProcedureRequired (residential listedWork needsSpecialFunds : Bool) : Bool :=
  residential && listedWork && needsSpecialFunds

theorem no_fund_procedure_without_need (residential listedWork : Bool) :
    fundProcedureRequired residential listedWork false = false := by
  cases residential <;> cases listedWork <;> decide

example : fundProcedureRequired true true true = true := by decide
example : fundProcedureRequired true false true = false := by decide
```

</details>

> 第三十三条　市人民政府设立的各类开发区管理机构根据市人民政府的授权，依据本条例做好本辖区电梯安全管理工作。

[第 33 条 · 市政府设立的开发区管理机构承担电梯管理工作 · 查看 Lean 形式化](驻马店市电梯安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府设立的开发区管理机构承担电梯管理工作。以市政府授权和本辖区为条件，依条例开展管理工作。 -/
def delegatedDistrictDuty (establishedByCity authorized byTerritory : Bool) : Bool :=
  establishedByCity && authorized && byTerritory

theorem no_district_duty_without_authorization (establishedByCity byTerritory : Bool) :
    delegatedDistrictDuty establishedByCity false byTerritory = false := by
  cases establishedByCity <;> cases byTerritory <;> decide

example : delegatedDistrictDuty true true true = true := by decide
example : delegatedDistrictDuty true true false = false := by decide
```

</details>

### [驻马店市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　饮用水水源保护坚持保护优先、预防为主、综合治理、公众参与、损害担责原则。

[第 3 条 · 水源保护工作原则 · 查看 Lean 形式化](驻马店市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护工作原则。核对保护优先、预防为主、综合治理、公众参与及损害担责。 -/
def reflectsPrinciples (priority prevention integrated publicInput liability : Bool) : Bool :=
  liability && priority && prevention && integrated && publicInput

theorem principles_require_damage_responsibility (priority prevention integrated publicInput :
    Bool) : reflectsPrinciples priority prevention integrated publicInput false = false := rfl

example : reflectsPrinciples true true true true true = true := rfl
example : reflectsPrinciples true false true true true = false := rfl
```

</details>

> 第四条　饮用水水源保护工作实行统一领导、分级负责、属地管理和部门依法履职相结合的管理体制。

[第 4 条 · 水源保护管理体制 · 查看 Lean 形式化](驻马店市饮用水水源保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护管理体制。各级履责和属地管理与统一领导、部门依法履职结合。 -/
def reflectsManagementSystem (unifiedLead gradedResponsibility territorial lawfulAgencyDuties :
    Bool) : Bool :=
  territorial && unifiedLead && gradedResponsibility && lawfulAgencyDuties

theorem system_requires_territorial_management (lead graded lawful : Bool) :
    reflectsManagementSystem lead graded false lawful = false := rfl

example : reflectsManagementSystem true true true true = true := rfl
example : reflectsManagementSystem true true true false = false := rfl
```

</details>

> 第二十二条　市人民政府和饮用水水源所在地县级人民政府其他有关部门应当履行下列职责：
> （一）农业农村主管部门加强对饮用水水源保护区内种植业的监督管理，指导农民发展绿色农业和科学施用农药、肥料，实行秸秆还田或者综合利用，减少农业面源污染；
> （二）畜牧主管部门根据饮用水水源保护专项规划，科学合理的划定禁养区、限养区，指导、服务畜禽养殖废弃物的综合利用；
> （三）公安机关负责饮用水水源保护区内的治安管理、危险品车辆通行管理以及环境污染犯罪案件的查处；
> （四）自然资源和规划主管部门负责饮用水水源保护区内土地、矿产资源的使用审批和监督管理，审批事项应当符合饮用水水源保护相关规定；
> （五）住房城乡建设主管部门负责指导饮用水水源保护区内的村镇建设管理、人居生态环境改善，监督污水、垃圾收集处理设施的建设与运行；
> （六）林业主管部门负责组织实施林业生态保护和修复，环水库周边的贫瘠土地等实行退耕还林还草，规划建设湿地保护区、水源涵养林、生态隔离带等；
> （七）卫生健康主管部门负责饮用水水质的卫生监督监测和评价工作，并做好饮用水水源保护区内介水传染病的监测预防，防止介水传染病病原体危害水源事故的发生；
> （八）海事管理机构负责饮用水水源保护区内的船舶、码头的管理。
> 政府其他有关职能部门，应当按照各自职责依法做好饮用水水源保护工作。

[第 22 条 · 第四项所列土地和矿产资源使用审批 · 查看 Lean 形式化](驻马店市饮用水水源保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项所列土地和矿产资源使用审批。保护区内土地和矿产资源使用由自然资源和规划主管部门审批，审批事项须符合保护规定。 -/
inductive ResourceUse where
  | land | mineral | other

def meetsResourceApprovalRule (resource : ResourceUse)
    (inProtectedArea protectionCompliant : Bool) : Bool :=
  match resource with
  | .land | .mineral => inProtectedArea && protectionCompliant
  | .other => false

theorem mineral_approval_requires_protection_compliance :
    meetsResourceApprovalRule .mineral true false = false := rfl

example : meetsResourceApprovalRule .land true true = true := rfl
example : meetsResourceApprovalRule .land false true = false := rfl
```

</details>

> 第三十七条　本条例中下列用语的含义：
> （一）汇水面积是指雨水流向同一山谷的受雨面积。
> （二）兴利水位线是指水库在正常运用情况下，为满足兴利要求在开始供水时应当蓄到的水位，亦称正常蓄水位。
> （三）介水传染病是指由存在于人类粪便、污水和垃圾中的病原体污染水源，人们接触或者饮用后所导致的传染病，又称水性传染病。介水传染病病原体主要有三类：细菌、病毒和原虫。

[第 37 条 · 第一项汇水面积定义 · 查看 Lean 形式化](驻马店市饮用水水源保护条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项汇水面积定义。将受雨且雨水流入所指同一山谷的地块计入汇水面积。 -/
def countsTowardCatchment (receivedRain : Bool) (drainageValley targetValley : Nat) : Bool :=
  receivedRain && (drainageValley == targetValley)

theorem other_valley_excluded (drainage target : Nat) (h : drainage ≠ target) :
    countsTowardCatchment true drainage target = false := by
  simp [countsTowardCatchment, h]

example : countsTowardCatchment true 2 2 = true := rfl
example : countsTowardCatchment false 2 2 = false := rfl
```

</details>

### [驻马店市中小学校幼儿园餐饮管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052)

索引公布日 2025-10-23。

> 第三十五条　本条例自2026年1月1日起施行。

[第 35 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260101 day

theorem boundary : ¬ started 20251231 ∧ started 20260101 := by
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
| [驻马店市中小学校幼儿园规划建设条例](原文/驻马店市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域边界与适用事项比对](条文补录14815.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 适用语境与履行义务](条文补录15002.lean#L11) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 数量下限](条文补录101.lean#L13) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 适用语境与履行义务](条文补录14816.lean#L11) · [11](驻马店市中小学校幼儿园规划建设条例.lean#L11) · [第 12 条 · 适用语境与履行义务](条文补录14816.lean#L28) · [13](驻马店市中小学校幼儿园规划建设条例.lean#L27) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 条件下的两项禁止](条文补录601.lean#L14) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 17 条 · 适用语境与履行义务](条文补录14816.lean#L45) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L13) · [第 19 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 20 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 21 条 · 机构身份与应办事项记录](条文补录14809.lean#L10) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L15) · [第 24 条 · 适用语境与履行义务](条文补录14816.lean#L62) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 26 条 · 标准规范核对](条文补录1401.lean#L13) · [第 27 条 · 义务](行为规范001.lean#L12) · [第 28 条 · 转引依据与办理记录](条文补录14806.lean#L10) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 30 条 · 并列主体的禁止行为](条文补录14811.lean#L11) · [第 31 条 · 完整前件与应办分支](条文补录14803.lean#L11) · [第 32 条 · 义务](行为规范001.lean#L16) · [第 33 条 · 法律法规转致](条文补录1001.lean#L13) · [第 34 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 35 条 · 限期指令核对](条文补录2601.lean#L12) · [第 36 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L12) · [第 37 条 · 指定主体实际经办的核对](条文补录14401.lean#L10) · [第 38 条 · 何时开始施行](条文补录001.lean#L14) |
| [驻马店市农村生活垃圾治理条例](原文/驻马店市农村生活垃圾治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074c8210f9c) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](驻马店市农村生活垃圾治理条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L89) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 主体许可行为](条文补录901.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L93) · [第 8 条 · 及时办理](条文补录1201.lean#L26) · [第 9 条 · 主体许可行为](条文补录901.lean#L38) · [第 10 条 · 周期办理](条文补录1201.lean#L39) · [第 11 条 · 层级履行核对](条文补录4701.lean#L73) · [第 12 条 · 分项义务](条文补录301.lean#L30) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 分项禁止](条文补录301.lean#L50) · [第 15 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 16 条 · 罚款区间](数值规则.lean#L24) · [第 17 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 18 条 · 法律法规转致](条文补录1001.lean#L78) · [19](驻马店市农村生活垃圾治理条例.lean#L26) · [第 20 条 · 何时开始施行](条文补录14201.lean#L14) |
| [驻马店市城市供水条例](原文/驻马店市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 条件禁止](条文补录401.lean#L80) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 条件义务](条文补录401.lean#L106) · [第 14 条 · 办理管理主体](条文补录2201.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 标准规范核对](条文补录1401.lean#L78) · [17](驻马店市城市供水条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 阶段义务](条文补录501.lean#L41) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 21 条 · 义务](行为规范001.lean#L100) · [第 22 条 · 禁止行为](条文补录001.lean#L77) · [第 23 条 · 期限余量](数值规则.lean#L38) · [第 24 条 · 标准规范核对](条文补录1401.lean#L91) · [第 25 条 · 周期办理](条文补录1201.lean#L52) · [第 26 条 · 义务](行为规范001.lean#L104) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 规定要求核对](条文补录1401.lean#L104) · [第 29 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L108) · [第 31 条 · 义务](行为规范001.lean#L112) · [第 32 条 · 并列公开核对](条文补录2301.lean#L54) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 立即办理](条文补录1201.lean#L65) · [第 36 条 · 周期办理](条文补录1201.lean#L78) · [第 37 条 · 办理管理主体](条文补录2201.lean#L25) · [第 38 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 39 条 · 条件义务](条文补录401.lean#L119) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 43 条 · 立即办理](条文补录1201.lean#L91) · [第 44 条 · 制定编制主体](条文补录2201.lean#L38) · [第 45 条 · 法律法规转致](条文补录1001.lean#L91) · [第 46 条 · 倍数罚款](条文补录101.lean#L36) · [第 47 条 · 任一情形](条文补录001.lean#L95) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [驻马店市城市公共汽车客运条例](原文/驻马店市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L119) · [第 7 条 · 阶段义务](条文补录501.lean#L67) · [第 8 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L30) · [第 9 条 · 配套单阶段核对](条文补录5601.lean#L11) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 禁止](行为规范001.lean#L123) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 13 条 · 组织活动](条文补录1701.lean#L25) · [第 14 条 · 结合情形核对](条文补录2701.lean#L25) · [第 15 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 提前量](条文补录101.lean#L50) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 20 条 · 条件义务](条文补录401.lean#L132) · [第 21 条 · 周期办理](条文补录1201.lean#L104) · [22](驻马店市城市公共汽车客运条例.lean#L11) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 24 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [25](驻马店市城市公共汽车客运条例.lean#L34) · [第 26 条 · 义务与禁止](条文补录601.lean#L79) · [第 27 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 28 条 · 工作日数余量](条文补录001.lean#L111) · [第 29 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 30 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 31 条 · 禁止行为](条文补录001.lean#L125) · [第 32 条 · 并列两项任务](条文补录1101.lean#L78) · [第 33 条 · 法律法规转致](条文补录1001.lean#L117) · [第 34 条 · 罚款区间](数值规则.lean#L52) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 何时开始施行](条文补录001.lean#L147) |
| [驻马店市城市市容和环境卫生管理条例](原文/驻马店市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [3](驻马店市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L130) · [第 8 条 · 主体权利行使](条文补录901.lean#L51) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 10 条 · 办理管理主体](条文补录2201.lean#L51) · [第 11 条 · 分项义务](条文补录301.lean#L89) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L134) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 条件义务](条文补录401.lean#L145) · [第 16 条 · 分项义务](条文补录301.lean#L110) · [第 17 条 · 条件下的义务与禁止](条文补录601.lean#L92) · [第 18 条 · 禁止](行为规范001.lean#L138) · [第 19 条 · 义务](行为规范001.lean#L142) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 21 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 23 条 · 义务](行为规范001.lean#L146) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 分句条件义务](条文补录601.lean#L105) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 27 条 · 禁止](行为规范001.lean#L150) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 29 条 · 组织实施主体](条文补录2201.lean#L64) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 34 条 · 及时办理](条文补录1201.lean#L117) · [第 35 条 · 义务与禁止](条文补录601.lean#L118) · [第 36 条 · 分句条件义务](条文补录601.lean#L131) · [第 37 条 · 分项义务](条文补录301.lean#L129) · [第 38 条 · 禁止行为](条文补录001.lean#L160) · [第 39 条 · 并列两项任务](条文补录1101.lean#L91) · [第 40 条 · 加强工作](条文补录1701.lean#L38) · [第 41 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 44 条 · 法律法规转致](条文补录1001.lean#L143) · [第 45 条 · 罚款区间](条文补录001.lean#L182) · [第 46 条 · 罚款区间](条文补录001.lean#L195) · [第 47 条 · 罚款区间](条文补录001.lean#L211) · [第 48 条 · 罚款区间](条文补录001.lean#L226) · [第 49 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 50 条 · 罚款区间](数值规则.lean#L65) · [第 51 条 · 罚款区间](条文补录001.lean#L239) · [第 52 条 · 罚款区间](条文补录001.lean#L255) · [第 53 条 · 罚款区间](条文补录001.lean#L268) · [第 54 条 · 罚款区间](条文补录001.lean#L282) · [第 55 条 · 罚款区间](条文补录001.lean#L295) · [第 56 条 · 罚款区间](条文补录001.lean#L308) · [第 57 条 · 罚款区间](条文补录001.lean#L321) · [第 58 条 · 罚款区间](条文补录001.lean#L334) · [第 59 条 · 罚款区间](条文补录001.lean#L347) · [第 60 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 61 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 62 条 · 何时开始施行](条文补录14201.lean#L42) |
| [驻马店市城市绿化条例](原文/驻马店市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 8 条 · 禁止](行为规范001.lean#L157) · [第 9 条 · 阶段禁止](条文补录501.lean#L80) · [第 10 条 · 比例下限](条文补录101.lean#L62) · [第 11 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L161) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 15 条 · 比例下限](条文补录101.lean#L75) · [第 16 条 · 普遍禁止](条文补录701.lean#L53) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 23 条 · 禁止](行为规范001.lean#L165) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 禁止](行为规范001.lean#L169) · [第 26 条 · 日数余量](条文补录001.lean#L361) · [第 27 条 · 禁止行为](条文补录001.lean#L374) · [第 28 条 · 义务](行为规范001.lean#L173) · [第 29 条 · 义务与禁止](条文补录601.lean#L144) · [第 30 条 · 义务](行为规范001.lean#L177) · [第 31 条 · 义务](行为规范001.lean#L181) · [第 32 条 · 义务](行为规范001.lean#L185) · [第 33 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 34 条 · 同版引款前件](条文补录10201.lean#L12) · [第 35 条 · 倍数罚款](条文补录101.lean#L91) · [第 36 条 · 同版引款前件](条文补录10201.lean#L30) · [第 37 条 · 罚款区间](条文补录001.lean#L399) · [第 38 条 · 同版引款前件](条文补录10201.lean#L48) · [第 39 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 40 条 · 罚款区间](数值规则.lean#L78) · [第 41 条 · 罚款区间](条文补录001.lean#L412) · [42](驻马店市城市绿化条例.lean#L11) · [第 43 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 44 条 · 本法规术语与完整定义的双向比对](条文补录15001.lean#L12) · [第 45 条 · 何时开始施行](条文补录14201.lean#L56) |
| [驻马店市大气污染防治条例](原文/驻马店市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 义务](行为规范001.lean#L192) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L196) · [第 6 条 · 义务](行为规范001.lean#L200) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L204) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 并列行为核对](条文补录2301.lean#L68) · [第 12 条 · 层级履行核对](条文补录4701.lean#L88) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L26) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 15 条 · 并列公开核对](条文补录2301.lean#L82) · [第 16 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 18 条 · 分项义务](条文补录301.lean#L150) · [第 19 条 · 分项禁止](条文补录301.lean#L174) · [第 20 条 · 层级履行核对](条文补录4701.lean#L103) · [21](驻马店市大气污染防治条例.lean#L11) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 23 条 · 组织职责核对](条文补录2801.lean#L39) · [第 24 条 · 并列三项任务](条文补录1101.lean#L104) · [第 25 条 · 并列义务](条文补录401.lean#L197) · [第 26 条 · 加强工作](条文补录1701.lean#L64) · [第 27 条 · 义务](行为规范001.lean#L208) · [第 28 条 · 分句条件义务](条文补录601.lean#L157) · [第 29 条 · 条件禁止](条文补录401.lean#L210) · [第 30 条 · 条件义务](条文补录401.lean#L223) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 32 条 · 制定文件](条文补录1601.lean#L129) · [第 33 条 · 制定文件](条文补录1601.lean#L142) · [第 34 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 35 条 · 责任转致核对](条文补录3301.lean#L12) · [第 36 条 · 责令事项核对](条文补录2601.lean#L26) · [第 37 条 · 罚款区间](条文补录001.lean#L431) · [第 38 条 · 罚款区间](数值规则.lean#L91) · [第 39 条 · 倍数罚款](条文补录101.lean#L105) · [第 40 条 · 限期指令核对](条文补录2601.lean#L40) · [第 41 条 · 任一情形](条文补录001.lean#L444) · [42](驻马店市大气污染防治条例.lean#L28) · [第 43 条 · 何时开始施行](条文补录14201.lean#L70) |
| [驻马店市市政设施管理条例](原文/驻马店市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370177189de9c73489) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14805.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录14816.lean#L79) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 机构身份与应办事项记录](条文补录14809.lean#L28) · [第 7 条 · 机构身份与应办事项记录](条文补录14809.lean#L46) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [第 10 条 · 报请批准或通过与结果记录](条文补录14814.lean#L13) · [第 11 条 · 适用语境与履行义务](条文补录14816.lean#L96) · [12](驻马店市市政设施管理条例.lean#L11) · [第 13 条 · 前一环节结束后的事项时序](条文补录14813.lean#L12) · [第 14 条 · 明示预算列入核对](条文补录14802.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L261) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 17 条 · 适用语境与履行义务](条文补录14816.lean#L113) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 19 条 · 指定主体实际经办的核对](条文补录14807.lean#L10) · [第 20 条 · 阶段禁止](条文补录501.lean#L106) · [第 21 条 · 前件合读与选择办理](条文补录15301.lean#L65) · [第 22 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L33) · [第 23 条 · 条件义务](条文补录401.lean#L275) · [第 24 条 · 适用语境与履行义务](条文补录14816.lean#L130) · [第 25 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L54) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 27 条 · 适用语境与履行义务](条文补录14816.lean#L147) · [第 28 条 · 指定主体共同办理的核对](条文补录14807.lean#L27) · [第 29 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L75) · [第 30 条 · 层级履行核对](条文补录4701.lean#L118) · [第 31 条 · 及时办理](条文补录1201.lean#L130) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L129) · [33](驻马店市市政设施管理条例.lean#L54) · [第 34 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 35 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L96) · [第 36 条 · 规定要求核对](条文补录1401.lean#L130) · [37](驻马店市市政设施管理条例.lean#L29) · [第 38 条 · 义务限定核对·行为方式](条文补录14812.lean#L12) · [第 39 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 40 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L117) · [第 41 条 · 处理依据转引核对](条文补录14804.lean#L11) · [第 42 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L138) · [第 43 条 · 责令事项及前提核对](条文补录14804.lean#L29) · [第 44 条 · 责令事项及前提核对](条文补录14804.lean#L47) · [第 45 条 · 处罚条件及认定核对](条文补录14804.lean#L65) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 47 条 · 指定主体实际经办的核对](条文补录14807.lean#L44) · [第 48 条 · 何时开始施行](条文补录001.lean#L524) |
| [驻马店市文明行为促进条例](原文/驻马店市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181d823c5018213ee13cd279e) | 24 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 4 条 · 属地管辖及办理职责核对](条文补录14808.lean#L11) · [第 5 条 · 机构身份与应办事项记录](条文补录14809.lean#L64) · [第 6 条 · 机构身份与应办事项记录](条文补录14809.lean#L82) · [第 7 条 · 适用语境与履行义务](条文补录14816.lean#L164) · [第 8 条 · 适用语境与履行义务](条文补录14816.lean#L181) · [9](驻马店市文明行为促进条例.lean#L11) · [第 10 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L159) · [第 11 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L180) · [第 12 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L201) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 14 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L268) · [第 17 条 · 机构身份与应办事项记录](条文补录14809.lean#L100) · [第 18 条 · 工作措施与目标分列核对](条文补录14810.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L272) · [第 20 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L222) · [21](驻马店市文明行为促进条例.lean#L31) · [第 22 条 · 处分对象及认定核对](条文补录14804.lean#L83) · [第 23 条 · 处理依据转引核对](条文补录14804.lean#L101) · [第 24 条 · 何时开始施行](条文补录001.lean#L537) |
| [驻马店市燃气管理条例](原文/驻马店市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a) | 44 | [1](驻马店市燃气管理条例.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 组织活动](条文补录1701.lean#L77) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 8 条 · 条件义务](条文补录401.lean#L288) · [第 9 条 · 分句条件义务](条文补录601.lean#L196) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 普遍禁止](条文补录701.lean#L92) · [第 12 条 · 阶段禁止](条文补录501.lean#L119) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 14 条 · 义务](行为规范001.lean#L279) · [第 15 条 · 并列两项任务](条文补录1101.lean#L130) · [第 16 条 · 及时办理](条文补录1201.lean#L143) · [第 17 条 · 阶段义务](条文补录501.lean#L132) · [第 18 条 · 提前量](条文补录101.lean#L119) · [第 19 条 · 提前量](条文补录101.lean#L135) · [第 20 条 · 分项义务](条文补录301.lean#L236) · [第 21 条 · 分项义务](条文补录301.lean#L261) · [第 22 条 · 分项义务](条文补录301.lean#L283) · [第 23 条 · 分项义务](条文补录301.lean#L303) · [第 24 条 · 禁止行为](条文补录001.lean#L550) · [25](驻马店市燃气管理条例.lean#L29) · [第 26 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 28 条 · 清单义务适用](条文补录2001.lean#L69) · [第 29 条 · 数量下限](条文补录101.lean#L154) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 31 条 · 义务](行为规范001.lean#L283) · [第 32 条 · 清单禁止适用](条文补录2001.lean#L83) · [第 33 条 · 会同职责核对](条文补录2801.lean#L52) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 35 条 · 立即办理](条文补录1201.lean#L156) · [第 36 条 · 日数余量](条文补录001.lean#L572) · [第 37 条 · 责任转致核对](条文补录3301.lean#L40) · [第 38 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 39 条 · 罚款区间](数值规则.lean#L136) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 41 条 · 罚款区间](条文补录001.lean#L585) · [第 42 条 · 责令限期改正事项核对](条文补录8901.lean#L26) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 44 条 · 何时开始施行](条文补录14201.lean#L98) |
| [驻马店市电梯安全管理条例](原文/驻马店市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e019197f9039453df) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 数量下限](条文补录101.lean#L167) · [第 9 条 · 条件义务](条文补录401.lean#L314) · [第 10 条 · 并列行为核对](条文补录2301.lean#L96) · [第 11 条 · 阶段义务](条文补录501.lean#L145) · [第 12 条 · 数量下限](条文补录101.lean#L179) · [第 13 条 · 规定要求核对](条文补录1401.lean#L156) · [第 14 条 · 期限余量](数值规则.lean#L149) · [第 15 条 · 分项禁止](条文补录301.lean#L323) · [第 16 条 · 数量下限](条文补录101.lean#L191) · [第 17 条 · 禁止](行为规范001.lean#L290) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 19 条 · 任一情形](条文补录001.lean#L598) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 21 条 · 并列义务](条文补录401.lean#L327) · [第 22 条 · 列举情形之一](条文补录301.lean#L347) · [23](驻马店市电梯安全管理条例.lean#L11) · [第 24 条 · 工作日数余量](条文补录001.lean#L616) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 26 条 · 罚款区间](条文补录001.lean#L631) · [第 27 条 · 罚款区间](条文补录001.lean#L644) · [第 28 条 · 罚款区间](条文补录001.lean#L658) · [第 29 条 · 罚款区间](条文补录001.lean#L671) · [第 30 条 · 罚款区间](条文补录001.lean#L684) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 32 条 · 法律法规转致](条文补录1001.lean#L260) · [33](驻马店市电梯安全管理条例.lean#L26) · [第 34 条 · 何时开始施行](条文补录001.lean#L697) |
| [驻马店市饮用水水源保护条例](原文/驻马店市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L368) · [3](驻马店市饮用水水源保护条例.lean#L11) · [4](驻马店市饮用水水源保护条例.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L297) · [第 6 条 · 义务](行为规范001.lean#L301) · [第 7 条 · 主体权利行使](条文补录901.lean#L77) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L305) · [第 10 条 · 义务](行为规范001.lean#L309) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 13 条 · 义务](行为规范001.lean#L313) · [第 14 条 · 禁止行为](条文补录001.lean#L710) · [第 15 条 · 分项禁止](条文补录301.lean#L387) · [第 16 条 · 禁止行为](条文补录001.lean#L731) · [第 17 条 · 禁止行为](条文补录001.lean#L748) · [第 18 条 · 分句条件义务](条文补录601.lean#L222) · [第 19 条 · 分项义务](条文补录301.lean#L411) · [第 20 条 · 分项义务](条文补录301.lean#L432) · [第 21 条 · 分项义务](条文补录301.lean#L452) · [22](驻马店市饮用水水源保护条例.lean#L40) · [第 23 条 · 分项义务](条文补录301.lean#L472) · [第 24 条 · 义务](行为规范001.lean#L317) · [第 25 条 · 义务](行为规范001.lean#L321) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 27 条 · 义务](行为规范001.lean#L325) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 29 条 · 同版引款前件](条文补录10201.lean#L66) · [第 30 条 · 罚款区间](数值规则.lean#L175) · [第 31 条 · 罚款区间](条文补录001.lean#L766) · [第 32 条 · 罚款区间](条文补录001.lean#L779) · [第 33 条 · 罚款区间](条文补录001.lean#L797) · [第 34 条 · 罚款区间](条文补录001.lean#L810) · [第 35 条 · 任一情形](条文补录001.lean#L823) · [第 36 条 · 依法许可事项核对](条文补录5501.lean#L12) · [37](驻马店市饮用水水源保护条例.lean#L69) · [第 38 条 · 何时开始施行](条文补录14201.lean#L112) |
| [驻马店市中小学校幼儿园餐饮管理条例](原文/驻马店市中小学校幼儿园餐饮管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 8 条 · 条件许可行为](条文补录901.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L23) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 两项禁止](条文补录601.lean#L27) · [第 13 条 · 普遍禁止](条文补录701.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 并列原则核对](条文补录1401.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L39) · [第 20 条 · 义务](行为规范001.lean#L43) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 标准规范核对](条文补录1401.lean#L39) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 义务](行为规范001.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L55) · [第 26 条 · 数量下限](条文补录101.lean#L24) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L59) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L27) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 34 条 · 法律法规转致](条文补录1001.lean#L39) · [35](施行日期.lean#L1) |
| [驻马店市优化营商环境条例](原文/驻马店市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L66) · [第 5 条 · 义务](行为规范001.lean#L70) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 推进职责核对](条文补录2801.lean#L13) · [第 8 条 · 义务](行为规范001.lean#L74) · [第 9 条 · 开展活动](条文补录1701.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [第 12 条 · 并列四项任务](条文补录1101.lean#L26) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L54) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 及时办理](条文补录1201.lean#L13) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L78) · [第 19 条 · 义务事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 21 条 · 层级履行核对](条文补录4701.lean#L28) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 层级履行核对](条文补录4701.lean#L58) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 义务](行为规范001.lean#L82) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 28 条 · 条件义务](条文补录401.lean#L67) · [第 29 条 · 阶段义务](条文补录501.lean#L15) · [第 30 条 · 并列三项任务](条文补录1101.lean#L52) · [第 31 条 · 两项禁止](条文补录601.lean#L40) · [第 32 条 · 禁止行为](条文补录001.lean#L41) · [第 33 条 · 法律法规转致](条文补录1001.lean#L52) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 36 条 · 罚款区间](数值规则.lean#L11) · [第 37 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 38 条 · 何时开始施行](条文补录001.lean#L64) |
| [驻马店市居民住宅区消防安全管理规定](原文/驻马店市居民住宅区消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L193) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 4 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 5 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 6 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 义务](行为规范001.lean#L215) · [第 9 条 · 分句条件义务](条文补录601.lean#L183) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 禁止行为](条文补录001.lean#L466) · [第 12 条 · 条件义务](条文补录401.lean#L249) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 14 条 · 罚款区间](数值规则.lean#L104) · [第 15 条 · 责令事项核对](条文补录2601.lean#L54) · [第 16 条 · 主体许可行为](条文补录901.lean#L64) · [第 17 条 · 责任转致核对](条文补录3301.lean#L26) · [第 18 条 · 何时开始施行](条文补录001.lean#L489) |
| [驻马店市山体保护条例](原文/驻马店市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080744f230f8e) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列四项任务](条文补录1101.lean#L117) · [第 7 条 · 义务](行为规范001.lean#L222) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L226) · [第 10 条 · 办理管理主体](条文补录2201.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L230) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 13 条 · 禁止](行为规范001.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L238) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L242) · [第 17 条 · 禁止行为](条文补录001.lean#L502) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 19 条 · 可选办理方式](条文补录3101.lean#L12) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 21 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 22 条 · 义务](行为规范001.lean#L246) · [第 23 条 · 义务](行为规范001.lean#L250) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 25 条 · 清单义务适用](条文补录2001.lean#L55) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 27 条 · 办理管理主体](条文补录2201.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L254) · [第 29 条 · 法律法规转致](条文补录1001.lean#L182) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 31 条 · 罚款区间](数值规则.lean#L117) · [第 32 条 · 列举情形之一](条文补录301.lean#L211) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 34 条 · 何时开始施行](条文补录14201.lean#L84) |

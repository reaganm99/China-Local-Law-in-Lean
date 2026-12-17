# 承德市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 793 / 793 个可计条号，其中 771 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [承德市乡村旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e)

索引公布日 2025-03-28，施行日 2025-05-01。

> 第五条　市、县级人民政府旅游和文化主管部门负责乡村旅游促进工作的统筹协调、政策落实和监督管理，加强对乡村旅游行业组织的支持和指导。发展改革、自然资源和规划、农业农村、公安、消防救援、交通运输、住房城乡建设、卫生健康、市场监督管理、生态环境、林草、水务、文物等部门按照各自职责，共同做好乡村旅游相关工作。

[第 5 条 · 主管部门职责 · 查看 Lean 形式化](承德市乡村旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门职责。市、县级旅游和文化主管部门负责统筹协调、政策落实和监督管理，并加强行业组织支持指导 -/
def article5Fulfilled (cityOrCounty tourismCulture coordination policyImplementation
    supervision industrySupportGuidance : Bool) : Bool :=
  !(cityOrCounty && tourismCulture) ||
    (coordination && policyImplementation && supervision && industrySupportGuidance)

theorem article5_missing_policy_implementation
    (coordination supervision industrySupportGuidance : Bool) :
    article5Fulfilled true true coordination false supervision industrySupportGuidance =
      false := by
  cases coordination <;> rfl

example : article5Fulfilled true true true true true true = true := by decide
example : article5Fulfilled true true true false true true = false := by decide
```

</details>

> 第三十七条　违反本条例规定的乡村旅游经营者及其从业人员，旅游和文化主管部门和有关部门应当记入信用档案，向社会公布。

[第 37 条 · 信用记录与公布 · 查看 Lean 形式化](承德市乡村旅游促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用记录与公布。乡村旅游经营者或从业人员违反本条例时，主管及有关部门应记入信用档案并向社会公布 -/
def article37Fulfilled (operator worker violation recorded published : Bool) : Bool :=
  !((operator || worker) && violation) || (recorded && published)

theorem article37_record_alone_insufficient (operator worker : Bool)
    (covered : (operator || worker) = true) :
    article37Fulfilled operator worker true true false = false := by
  simp [article37Fulfilled, covered]

example : article37Fulfilled false true true true true = true := by decide
example : article37Fulfilled true false true true false = false := by decide
```

</details>

### [承德市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5)

按索引 2026-06-05 公布版本，2026-07-01 施行。

> 第三十六条　列入常务委员会会议议程的法规案，经常务委员会审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 36 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](承德市制定地方性法规条例.lean#L13)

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

> 第四十九条　地方性法规的名称一般采用条例、实施办法、规定、决定、规则等形式。

[第 49 条 · 法规名称的一般形式 · 查看 Lean 形式化](承德市制定地方性法规条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规名称的一般形式。地方性法规名称通常用条例、实施办法、规定、决定、规则等形式。 -/
inductive RegulationTitleForm where
  | ordinance | implementingMeasures | provisions | decision | rules | other
  deriving DecidableEq

def explicitlyListedTitleForm : RegulationTitleForm → Bool
  | .ordinance | .implementingMeasures | .provisions | .decision | .rules => true
  | .other => false

theorem listedRegulationNamingForms (form : RegulationTitleForm) :
    explicitlyListedTitleForm form = true ↔ form ≠ .other := by
  cases form <;> decide

example : explicitlyListedTitleForm .implementingMeasures = true := by decide
example : explicitlyListedTitleForm .other = false := by decide
```

</details>

### [承德市土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481)

索引公布日 2026-06-05，施行日 2026-08-15。

> 第八条　市人民政府生态环境主管部门应当会同农业农村、自然资源和规划、住房城乡建设、水务、卫生健康、林业和草原等主管部门，依法对建设用地、农用地等按规定开展监测，同时，各部门应当加强对滦河潮河流域、饮用水水源地等重点水源区域的土壤环境的监测，健全土壤环境监测网络。
> 监测结果应当作为环境执法、风险预警等环境管理的依据，生态环境主管部门发现异常情况应当及时进行调查处理。

[第 8 条 · 监测结果的行政使用 · 查看 Lean 形式化](承德市土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测结果的行政使用。选取环境执法、风险预警作为监测结果用途，并建模生态环境主管部门发现异常时的调查处理要求 -/
def monitoringFollowup (usedForEnforcement usedForWarning abnormal investigated handled : Bool) : Bool :=
  usedForEnforcement && usedForWarning && (!abnormal || (investigated && handled))

theorem investigation_without_handling_insufficient (enforcement warning : Bool) :
    monitoringFollowup enforcement warning true true false = false := by
  cases enforcement <;> cases warning <;> decide

example : monitoringFollowup true true true true true = true := by decide
example : monitoringFollowup true true true false true = false := by decide
```

</details>

> 第十六条　从事畜禽规模化养殖的单位和个人，应当按照有关规定收集、贮存、利用或者处置养殖过程中产生的畜禽粪便、污水、沼渣、沼液等，将畜禽粪便、污水、沼渣、沼液等用做肥料的，应当与土地的消纳能力相适应，消除可能引起传染病的微生物，达到国家和省级有关技术规范和标准要求，防止土壤污染。
> 畜禽散养密集区所在地县、乡级人民政府负责组织对畜禽粪便污水进行分户收集、集中处理利用。
> 农业农村等主管部门应当加强对畜禽养殖废弃物综合利用的指导和服务，支持建设畜禽粪便污水处理、利用设施。

[第 16 条 · 散养密集区组织责任 · 查看 Lean 形式化](承德市土壤污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散养密集区组织责任。仅建模第二款，所在地县、乡级政府须组织分户收集和集中处理利用 -/
def localOrganizationCompliant (denseArea householdCollection centralizedHandlingAndUse : Bool) : Bool :=
  !denseArea || (householdCollection && centralizedHandlingAndUse)

theorem collection_alone_insufficient :
    localOrganizationCompliant true true false = false := by decide

example : localOrganizationCompliant true true true = true := by decide
example : localOrganizationCompliant true false true = false := by decide
```

</details>

> 第三十三条　本条例自2026年8月15日起施行。

[第 33 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260815 day

theorem boundary : ¬ started 20260814 ∧ started 20260815 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [承德市城市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5)

索引公布日 2023-04-10，施行日 2023-04-10。

> 第十一条　城市集中供热设施按照以下规定实施维护、维修、改造和管理。
> 分户控制的热用户室内的供热设施由热用户负责，室外的供热设施由供热单位负责；未分户控制的热用户室内非共用设施由热用户负责,共用设施由供热单位负责。
> 供热单位与热用户双方另有约定的，从其约定。

[第 11 条 · 集中供热设施责任划分 · 查看 Lean 形式化](承德市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中供热设施责任划分。双方有另行约定时按约定划分。无约定时，按分户控制、室内外和共用情况划分 -/
inductive HeatingFacility where
  | individuallyControlledIndoor
  | individuallyControlledOutdoor
  | uncontrolledIndoor (shared : Bool)
  | uncontrolledShared
  deriving DecidableEq

inductive HeatingResponsible where
  | heatUser
  | heatingProvider
  deriving DecidableEq

def heatingResponsible (facility : HeatingFacility)
    (agreed : Option HeatingResponsible) : HeatingResponsible :=
  match agreed with
  | some party => party
  | none =>
    match facility with
    | .individuallyControlledIndoor | .uncontrolledIndoor false => .heatUser
    | .individuallyControlledOutdoor | .uncontrolledIndoor true | .uncontrolledShared =>
      .heatingProvider

theorem uncontrolledIndoor_user_iff_notShared (shared : Bool) :
    heatingResponsible (.uncontrolledIndoor shared) none = .heatUser ↔ shared = false := by
  cases shared <;> decide

example : heatingResponsible (.uncontrolledIndoor false) none = .heatUser := by decide
example : heatingResponsible (.uncontrolledIndoor true) none ≠ .heatUser := by decide
example : heatingResponsible .individuallyControlledOutdoor (some .heatUser) =
    .heatUser := by decide
```

</details>

> 第二十七条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户可以在供热期开始三十日前向供热企业申请整个供热期暂停供热或者恢复用热，供热企业应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。

[第 27 条 · 全供热期暂停或恢复用热的申请 · 查看 Lean 形式化](承德市城市供热条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全供热期暂停或恢复用热的申请。分户可关闭且不妨碍其他热用户正常用热和共用设施安全运行时，以距供热期开始至少三十日为期限向供热企业申请 -/
def fullSeasonRequest (independentShutoff otherUsersUnaffected sharedFacilitiesSafe : Bool)
    (daysBeforeSeason : Nat) : Prop :=
  independentShutoff = true ∧ otherUsersUnaffected = true ∧ sharedFacilitiesSafe = true ∧
    30 ≤ daysBeforeSeason

theorem fullSeasonRequest_iff_thirtyDays (daysBeforeSeason : Nat) :
    fullSeasonRequest true true true daysBeforeSeason ↔ 30 ≤ daysBeforeSeason := by
  simp [fullSeasonRequest]

example : fullSeasonRequest true true true 30 := by
  unfold fullSeasonRequest
  decide
example : ¬ fullSeasonRequest true true true 29 := by
  unfold fullSeasonRequest
  decide
example : ¬ fullSeasonRequest true false true 31 := by
  unfold fullSeasonRequest
  decide
```

</details>

### [承德市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797)

索引公布日 2019-03-27，施行日 2019-07-01。

> 第三十五条　违反本条例第二十条第一款规定，未按规定投放生活垃圾的，予以警告并处二百元的罚款；作业服务单位未按规定作业的，责令改正，并处一千元以上三千元以下的罚款；违反第三款规定，责令改正，对个人处二百元的罚款，对单位处一千元以上三千元以下的罚款。

[第 35 条 · 第二十条第一款的作业服务单位责任 · 查看 Lean 形式化](承德市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十条第一款的作业服务单位责任。未按规定作业时责令改正，并处闭区间内的罚款。 -/
def serviceSanction (noncompliance correctionOrdered : Bool) (fine : Nat) : Bool :=
  noncompliance && correctionOrdered && decide (1000 ≤ fine ∧ fine ≤ 3000)

theorem serviceFineEndpoints :
    serviceSanction true true 1000 = true ∧ serviceSanction true true 3000 = true := by
  decide

example : serviceSanction true true 2000 = true := by decide
example : serviceSanction true true 3001 = false := by decide
example : serviceSanction true false 2000 = false := by decide
```

</details>

> 第三十六条　违反本条例第二十一条第一款规定，责令改正，给予警告，对单位处一万元以上三万元以下的罚款；违反第二款规定，处三百元以上五百元以下的罚款；违反第三款规定，责令限期清除，逾期未清除的，处三千元以上五千元以下的罚款；

[第 36 条 · 违反第二十一条第三款的罚款 · 查看 Lean 形式化](承德市城市市容和环境卫生管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第二十一条第三款的罚款。责令限期清除后逾期未清除的罚款为三千元至五千元。 -/
def roadWasteFine (cleanupOrdered overdueUncleared : Bool) (fine : Nat) : Bool :=
  cleanupOrdered && overdueUncleared && decide (3000 ≤ fine ∧ fine ≤ 5000)

theorem noFineWithoutOverdueCleanup (ordered : Bool) (fine : Nat) :
    roadWasteFine ordered false fine = false := by
  cases ordered <;> simp [roadWasteFine]

example : roadWasteFine true true 5000 = true := by decide
example : roadWasteFine true true 5001 = false := by decide
```

</details>

### [承德市城镇住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85)

索引公布日 2022-08-04，施行日 2022-09-01。

> 第八条　业主大会筹备组、业主大会、业主委员会、物业服务人或者建设单位应当向全体业主公示的事项,要在物业管理区域内显著位置公示,可以利用物业管理电子信息平台和业主互联网群组等方式同步发布。法律法规或者管理规约规定需要公示时间的,从其规定。

[第 8 条 · 向全体业主公示的位置、期限与渠道 · 查看 Lean 形式化](承德市城镇住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向全体业主公示的位置、期限与渠道。应在管理区域内显著位置公示，规定的公示期限应遵守，电子渠道可同步使用 -/
def validNotice (prominentOnsite : Bool) (requiredDays : Option Nat) (shownDays : Nat) : Bool :=
  prominentOnsite && (requiredDays.map (fun days => decide (days ≤ shownDays))).getD true

theorem onlineCannotReplaceOnsite (days : Option Nat) (shownDays : Nat) :
    validNotice false days shownDays = false := by
  rfl

example : validNotice true (some 7) 7 = true := by decide
example : validNotice true (some 7) 6 = false := by decide
```

</details>

> 第十七条　业主或者业主委员会与物业服务人订立书面合同,就服务事项、服务质量、服务费用的标准和收取办法、双方的权利义务、专项维修资金的使用、服务用房的管理和使用、服务期限、服务交接和违约责任等内容进行约定。

[第 17 条 · 物业服务合同的签约主体与形式 · 查看 Lean 形式化](承德市城镇住宅物业管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务合同的签约主体与形式。检查签约主体、书面形式和列明的内容是否齐备。 -/
inductive PropertyContractParty where
  | owner | ownersCommittee | other

def propertyContractChecklist (party : PropertyContractParty)
    (written propertyProvider services quality fees rights repairFunds premises term handover breach : Bool) :
    Bool :=
  (match party with
   | .owner | .ownersCommittee => true
   | .other => false) &&
  written && propertyProvider && services && quality && fees && rights &&
    repairFunds && premises && term && handover && breach

theorem unwrittenContractFailsChecklist
    (party : PropertyContractParty)
    (provider services quality fees rights funds premises term handover breach : Bool) :
    propertyContractChecklist party false provider services quality fees rights funds premises term handover breach =
      false := by
  cases party <;> rfl

example : propertyContractChecklist .ownersCommittee true true true true true true true true true true true = true := rfl
example : propertyContractChecklist .other true true true true true true true true true true true = false := rfl
```

</details>

> 第二十八条　鼓励物业服务人以"物业服务+便民服务"的模式，在物业管理区域内增加养老、托幼、家政、文化、健康、房屋经纪、快递收发等服务项目。

[第 28 条 · 便民服务的鼓励范围 · 查看 Lean 形式化](承德市城镇住宅物业管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 便民服务的鼓励范围。检查物业服务人在管理区域内按指定模式增加明列服务的情形。 -/
inductive ConvenienceService where
  | elderCare | childCare | housekeeping | culture | health | brokerage | parcel | other

def listedConvenienceService (provider inArea combined : Bool) (service : ConvenienceService) : Bool :=
  provider && inArea && combined &&
    (match service with
     | .other => false
     | _ => true)

theorem housekeepingEncouraged : listedConvenienceService true true true .housekeeping = true := rfl

example : listedConvenienceService true true true .parcel = true := rfl
example : listedConvenienceService true false true .parcel = false := rfl
```

</details>

> 第三十一条　业主共有部分建设单位、物业服务人不得擅自处分。物业管理区域内不得有下列行为:
> (一)擅自改变规划建设的公共建筑和共用设施用途;
> (二)擅自占用、挖掘物业管理区域内的道路、场地等共有部位；
> (三)擅自利用物业共用部位、共用设施设备进行经营。

[第 31 条 · 共有部位、设施及设备的使用 · 查看 Lean 形式化](承德市城镇住宅物业管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有部位、设施及设备的使用。擅自改变公共建筑或共用设施用途、占挖共有部位或利用共用部位及设施设备经营均被禁止 -/
def prohibitedSharedUse (repurposed occupiedOrExcavated usedForBusiness : Bool) : Bool :=
  repurposed || occupiedOrExcavated || usedForBusiness

theorem unauthorizedSharedBusinessForbidden (repurposed occupiedOrExcavated : Bool) :
    prohibitedSharedUse repurposed occupiedOrExcavated true = true := by
  cases repurposed <;> cases occupiedOrExcavated <;> rfl

example : prohibitedSharedUse false true false = true := by decide
example : prohibitedSharedUse false false false = false := by decide
```

</details>

### [承德市基层矛盾纠纷排查化解条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1)

索引公布日 2024-12-05，施行日 2025-01-01。

> 第十九条　矛盾纠纷可以通过和解、调解、行政裁决、行政复议、仲裁、诉讼以及法律法规规定的其他途径化解。

[第 19 条 · 纠纷化解途径 · 查看 Lean 形式化](承德市基层矛盾纠纷排查化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纠纷化解途径。和解、调解、行政裁决、行政复议、仲裁及诉讼系明列途径，其他途径须有法律法规依据 -/
inductive ResolutionRoute where
  | settlement | mediation | administrativeAdjudication | administrativeReconsideration
  | arbitration | litigation | other (hasLegalBasis : Bool)

def isResolutionRoute : ResolutionRoute → Bool
  | .other hasLegalBasis => hasLegalBasis
  | _ => true

theorem otherRoute_iff_legalBasis (hasLegalBasis : Bool) :
    isResolutionRoute (.other hasLegalBasis) = true ↔ hasLegalBasis = true := by
  rfl

example : isResolutionRoute .administrativeReconsideration = true := by decide
example : isResolutionRoute (.other false) = false := by decide
```

</details>

> 第三十七条　人民法院、人民检察院、公安机关和司法行政部门等应当加强防范和惩处虚假调解、虚假公证、虚假仲裁、虚假诉讼等行为。
> 调解组织或者调解员在调解过程中，发现当事人存在恶意串通，损害国家利益、公共利益或者第三人合法权益的，应当终止调解，并如实记载调解终止理由。
> 依法惩处缠访、闹访以及其他扰乱矛盾纠纷排查化解工作秩序的违法行为。

[第 37 条 · 第二款调解终止及记录 · 查看 Lean 形式化](承德市基层矛盾纠纷排查化解条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款调解终止及记录。调解中发现当事人恶意串通，损害国家利益、公共利益或第三人合法权益之一的，应终止调解并如实记载理由 -/
def triggersMediationDuties (inMediation foundMaliciousCollusion
    harmsState harmsPublic harmsThirdParty : Bool) : Bool :=
  inMediation && foundMaliciousCollusion && (harmsState || harmsPublic || harmsThirdParty)

theorem thirdPartyHarm_requiresTerminationAndRecord (harmsState harmsPublic : Bool) :
    triggersMediationDuties true true harmsState harmsPublic true = true := by
  simp [triggersMediationDuties]

example : triggersMediationDuties true true false true false = true := by decide
example : triggersMediationDuties true true false false false = false := by decide
example : triggersMediationDuties true false false false true = false := by decide
```

</details>

### [承德市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48)

索引公布日 2024-06-05，施行日 2024-07-01。

> 第四条　市、县（市、区）人民政府对本行政区域内的大气环境质量负责。
> 市、县（市、区）人民政府生态环境主管部门对本行政区域内的大气污染防治实施统一监督管理。市、县（市、区）人民政府其他有关部门在各自职责范围内对大气污染防治实施监督管理：
> （一）发展和改革部门负责组织协调清洁生产促进和循环经济发展工作，并对循环经济发展工作进行监督管理；
> （二）工业和信息化部门负责组织推动工业企业技术改造和升级、淘汰落后产能，对工业企业料堆治理情况实施监督管理；
> （三）公安部门负责机动车报废、机动车禁行、绕行以及非法燃放烟花爆竹等监督管理，负责物料运输车辆在建成区内道路通行的日常管理工作，对违法车辆依法进行处罚；
> （四）自然资源和规划部门负责监督管理由属地政府负责修复治理的关闭矿山和历史遗留矿山施工中扬尘防治，督促储备土地扬尘污染整治，督促县级政府对辖区内矿山企业矿区范围内不再使用的露天采场、排土场、弃渣场进行修复绿化；
> （五）住房和城乡建设部门负责建筑工程施工扬尘监督管理；
> （六）城市管理综合行政执法部门负责建成区内餐饮油烟、露天烧烤等监督管理，负责管辖范围内道路扬尘监督管理，负责渣土运输车辆封闭式苫盖装置和定位系统安装以及遗撒扬尘监督管理；
> （七）交通运输部门负责公路及附属设施施工、运输、养护等过程中产生的扬尘监督管理；
> （八）水务部门负责水利工程施工扬尘监督管理；
> （九）农业农村部门负责农业生产、畜禽养殖造成的大气污染、秸秆综合利用等监督管理；
> （十）林业与草原部门负责防火区和防火期内的野外用火监督管理；
> （十一）市场监督管理部门负责无照经营煤炭的经营场所、禁燃区内销售高污染燃料的经营主体监督管理，负责本区域煤炭经营场所煤炭质量、油品质量监督管理；
> （十二）气象部门负责落实大气污染防治气象保障工作，探索利用人工技术干预重污染天气，联合生态环境部门实施大气污染气象条件监测、预报、调控和效果评估，提出预警建议。
> 其他大气污染防治的监督管理，由相关部门依照有关法律、法规和本条例以及市人民政府依法确定的职责分工负责实施。
> 乡（镇）人民政府、街道办事处在上级人民政府和有关部门的指导下，组织开展大气污染防治工作。
> 村（居）民委员会积极配合人民政府和有关部门做好大气污染防治工作。

[第 4 条 · 建设工程等三类施工扬尘的主管部门 · 查看 Lean 形式化](承德市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程等三类施工扬尘的主管部门。按工程类别区分建筑工程、公路及附属设施工程和水利工程的施工扬尘监督分工 -/
inductive Construction
  | building | highwayOrAccessory | waterProject
  deriving DecidableEq

inductive DustAuthority
  | housingAndConstruction | transport | waterAffairs
  deriving DecidableEq

def constructionDustAuthority : Construction → DustAuthority
  | .building => .housingAndConstruction
  | .highwayOrAccessory => .transport
  | .waterProject => .waterAffairs

theorem waterProjectDustUnderWaterAuthority :
    constructionDustAuthority .waterProject = .waterAffairs := rfl

example : constructionDustAuthority .highwayOrAccessory = .transport := rfl
example : constructionDustAuthority .building ≠ .waterAffairs := by decide
```

</details>

> 第十四条　城市建成区裸露土地要采取苫盖、硬化、绿化等措施，防治扬尘污染。

[第 14 条 · 城市建成区裸露土地 · 查看 Lean 形式化](承德市大气污染防治条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区裸露土地。城市建成区且土地裸露时适用本条扬尘防治措施要求 -/
def requiresBareLandDustControl (urbanBuiltUp bare : Bool) : Bool :=
  urbanBuiltUp && bare

theorem bareBuiltUpLandRequiresDustControl :
    requiresBareLandDustControl true true = true := rfl

example : requiresBareLandDustControl true true = true := by decide
example : requiresBareLandDustControl true false = false := by decide
example : requiresBareLandDustControl false true = false := by decide
```

</details>

### [承德市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb)

索引公布日 2024-06-05，施行日 2024-07-01。

> 第十条　市、县（市、区）人民政府民政部门应当会同自然资源和规划等部门科学编制养老服务设施专项规划，专项规划经本级人民政府批准，纳入国土空间总体规划。
> 居家养老服务设施应当符合相关公共设施配套标准和设计规范，满足无障碍设施建设、环境保护、消防安全、卫生防疫、食品安全等要求。

[第 10 条 · 养老服务设施专项规划 · 查看 Lean 形式化](承德市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施专项规划。专项规划由民政部门会同有关部门编制，经本级政府批准后纳入国土空间总体规划。 -/
def planningProcess (jointlyPrepared approved included : Bool) : Bool :=
  jointlyPrepared && approved && included

theorem approvedPlanStillNeedsInclusion (jointlyPrepared : Bool) :
    planningProcess jointlyPrepared true false = false := by
  cases jointlyPrepared <;> decide

example : planningProcess true true true = true := by decide
example : planningProcess true false true = false := by decide
```

</details>

> 第十八条　卫生健康、医疗保障主管部门应当完善社区（村）用药、医保报销政策，保障基层医疗卫生服务机构药物供应，为老年人在社区（村）治疗常见病、慢性病用药、家庭医生配药及医疗费用结算提供方便。
> 医疗保障主管部门应当建立完善长期护理保险制度。鼓励保险机构开发商业性护理保险产品，为参保老年人长期照护提供服务保障。

[第 18 条 · 长期护理保障的行政与商业安排 · 查看 Lean 形式化](承德市居家养老服务条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 长期护理保障的行政与商业安排。医保主管部门应当建立完善长期护理保险制度，并鼓励保险机构开发商业护理保险。 -/
def careInsuranceDutyMet (systemEstablished systemImproved _commercialProduct : Bool) : Bool :=
  systemEstablished && systemImproved

theorem commercialProductDoesNotReplaceSystem (commercialProduct : Bool) :
    careInsuranceDutyMet false true commercialProduct = false := by rfl

example : careInsuranceDutyMet true true false = true := by decide
example : careInsuranceDutyMet true false true = false := by decide
```

</details>

### [承德市工业遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26)

索引公布日 2020-08-03，施行日 2020-12-01。

> 第十二条　工业遗存所有权人、管理人或者使用人可以向文物主管部门申报工业遗产项目，其他单位或个人可以推荐工业遗产项目。

[第 12 条 · 申报与推荐主体 · 查看 Lean 形式化](承德市工业遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报与推荐主体。按与工业遗存的关系区分向文物主管部门申报和推荐两个渠道 -/
def mayApplyForHeritage (owner manager user : Bool) : Bool :=
  owner || manager || user

def mayRecommendHeritage (owner manager user : Bool) : Bool :=
  !(mayApplyForHeritage owner manager user)

theorem otherPartyMayRecommend :
    mayRecommendHeritage false false false = true ∧
    mayApplyForHeritage false false false = false := by decide

example : mayApplyForHeritage false true false = true := by decide
example : mayRecommendHeritage false false true = false := by decide
```

</details>

> 第十五条　依法认定的工业遗产不得擅自调整或者撤销。确因不可抗力或者其他重大变化，需要调整或者撤销的，参照原认定程序办理。

[第 15 条 · 依法认定的工业遗产调整或撤销 · 查看 Lean 形式化](承德市工业遗产保护与利用条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法认定的工业遗产调整或撤销。确有调整或撤销需要且原因是不可抗力或其他重大变化时参照原认定程序 -/
def requiresOriginalProcedure
    (recognized adjustmentOrRevocationNeeded forceMajeure majorChange : Bool) : Bool :=
  recognized && adjustmentOrRevocationNeeded && (forceMajeure || majorChange)

theorem majorChangeWithNeedRequiresOriginalProcedure :
    requiresOriginalProcedure true true false true = true := by decide

example : requiresOriginalProcedure true true true false = true := by decide
example : requiresOriginalProcedure true false true false = false := by decide
```

</details>

### [承德市快递市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3)

索引公布日 2025-08-05，施行日 2025-09-01。

> 第八条　公安、交通运输等有关部门和邮政管理机构依法保障快递服务车辆通行和临时停靠的权利，并加强快递服务车辆统一编号和标识管理。
> 机关、学校和企事业单位的办公场所，以及商业楼宇、住宅区、工业区等封闭管理场所的管理单位，应当为快递从业人员提供临时停车、派送等便利。

[第 8 条 · 封闭管理场所的快递临时停车和派送便利 · 查看 Lean 形式化](承德市快递市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 封闭管理场所的快递临时停车和派送便利。封闭管理场所的管理单位应当为快递从业人员提供临时停车和派送便利。 -/
def courierFacilitiesRequired (closedSite siteManager courier : Bool) : Bool :=
  closedSite && siteManager && courier

def listedCourierFacilitiesProvided (temporaryParking delivery : Bool) : Bool :=
  temporaryParking && delivery

theorem closed_site_both_facilities (temporaryParking delivery : Bool)
    (provided : listedCourierFacilitiesProvided temporaryParking delivery = true) :
    temporaryParking = true ∧ delivery = true := by
  cases temporaryParking <;> cases delivery <;> simp_all [listedCourierFacilitiesProvided]

example : courierFacilitiesRequired true true true = true := by decide
example : courierFacilitiesRequired true false true = false := by decide
example : listedCourierFacilitiesProvided true false = false := by decide
```

</details>

> 第十二条　任何单位或者个人不得利用信件、包裹、印刷品以及其他寄递物品（以下统称快件）从事危害国家安全、社会公共利益或者他人合法权益的活动。
> 除有关部门依照法律对快件进行检查外，任何单位或者个人不得非法检查他人快件。任何单位或者个人不得私自开拆、隐匿、毁弃、倒卖他人快件。

[第 12 条 · 他人快件检查的隐私保护 · 查看 Lean 形式化](承德市快递市场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 他人快件检查的隐私保护。就本条的他人快件检查而言，例外限于有关部门依照法律检查。 -/
def parcelInspectionProhibited (othersParcel competentDepartment lawfulInspection : Bool) : Bool :=
  othersParcel && !(competentDepartment && lawfulInspection)

theorem department_status_alone_insufficient (competentDepartment : Bool) :
    parcelInspectionProhibited true competentDepartment false = true := by
  cases competentDepartment <;> decide

example : parcelInspectionProhibited true true true = false := by decide
example : parcelInspectionProhibited true false true = true := by decide
```

</details>

### [承德市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1)

索引公布日 2021-12-01，施行日 2022-01-01。

> 第十四条　鼓励和支持公民参加志愿服务活动和依法设立各类志愿服务组织，所在单位应当为志愿者和志愿服务组织开展志愿服务提供便利和保障。

[第 14 条 · 第十四条所在单位的志愿服务支持义务 · 查看 Lean 形式化](承德市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十四条所在单位的志愿服务支持义务。志愿者或志愿服务组织开展志愿服务时，所在单位应同时提供便利和保障 -/
inductive VolunteerBeneficiary where
  | volunteer
  | volunteerOrganization
  | other

def volunteerSupportSatisfied (beneficiary : VolunteerBeneficiary)
    (conductsService convenience safeguards : Bool) : Bool :=
  match beneficiary with
  | .other => true
  | .volunteer | .volunteerOrganization =>
    !conductsService || (convenience && safeguards)

theorem volunteerSupportRequiresSafeguards
    (beneficiary : VolunteerBeneficiary)
    (covered : beneficiary = .volunteer ∨ beneficiary = .volunteerOrganization)
    (safeguards : Bool) :
    volunteerSupportSatisfied beneficiary true true safeguards = safeguards := by
  rcases covered with h | h <;> rw [h] <;> rfl

example : volunteerSupportSatisfied .volunteer true true true = true := by decide
example : volunteerSupportSatisfied .volunteerOrganization true true false = false := by decide
```

</details>

> 第十六条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官，无偿献血者及其配偶、父母、子女在使用血液时，依法保障合法权益。

[第 16 条 · 无偿献血者及其家属的权益主体 · 查看 Lean 形式化](承德市文明行为促进条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无偿献血者及其家属的权益主体。按无偿献血者与用血人的关系识别依法保障的主体范围。 -/
inductive RelationToDonor where
  | donor | spouse | parent | child | other

def bloodUseRightsClause (unpaidDonation usesBlood : Bool) (relation : RelationToDonor) : Bool :=
  unpaidDonation && usesBlood &&
    (match relation with
     | .donor | .spouse | .parent | .child => true
     | .other => false)

theorem donorsChildCovered : bloodUseRightsClause true true .child = true := rfl

example : bloodUseRightsClause true true .spouse = true := rfl
example : bloodUseRightsClause true true .other = false := rfl
```

</details>

> 第三十五条　违反本条例第九条第（五）项规定，携犬出户不束犬链，携带导盲犬以外的犬只进入公共场所或乘坐公共交通工具的，由公安机关或者县级以上人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款；携犬出户未及时清理犬只粪便的，责令改正，拒不改正的，处五十元以上二百元以下罚款；
> 违反本条例第九条第（六）项规定，在居民区楼道内堆放物料及其他物品，影响他人生活的，由县级以上人民政府确定的行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款；
> 违反本条例第九条第（七）项规定，从建筑物、构筑物内向城市公共管理空间抛掷物品的，由城市管理或者县级以上人民政府确定的其他行政主管部门责令改正，并处五十元以上二百元以下罚款。

[第 35 条 · 第三十五条第二款居民区楼道堆放物品的罚款 · 查看 Lean 形式化](承德市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十五条第二款居民区楼道堆放物品的罚款。楼道堆放影响他人生活且拒不改正时，罚款为五十元以上二百元以下 -/
def corridorFineAuthorized
    (cluttersResidentialCorridor affectsOthers refusesCorrection : Bool)
    (yuan : Nat) : Prop :=
  cluttersResidentialCorridor = true ∧ affectsOthers = true ∧
    refusesCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200

theorem corridorFineRequiresRefusalAndRange (refusesCorrection : Bool) (yuan : Nat) :
    corridorFineAuthorized true true refusesCorrection yuan ↔
      refusesCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200 := by
  simp [corridorFineAuthorized]

example : corridorFineAuthorized true true true 200 := by
  unfold corridorFineAuthorized
  decide
example : ¬ corridorFineAuthorized true true false 100 := by
  unfold corridorFineAuthorized
  decide
example : ¬ corridorFineAuthorized true true true 201 := by
  unfold corridorFineAuthorized
  decide
```

</details>

### [承德市旅游市场管理条例](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209)

索引公布日 2022-08-04，施行日 2022-09-01。

> 第十五条　任何单位和个人未取得旅行社业务经营许可，不得以购物（会员）送旅游、旅游赠礼品和康养活动等名义，或者以宾馆酒店、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅行社业务。

[第 15 条 · 无证旅行社业务 · 查看 Lean 形式化](承德市旅游市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无证旅行社业务。以所列名义或形式经营旅行社业务而未取得许可的，触发本条禁止 -/
def article15Prohibited (licensed operates listedName listedForm : Bool) : Bool :=
  !licensed && operates && (listedName || listedForm)

theorem unlicensedBusinessUnderListedCover (listedName listedForm : Bool) :
    article15Prohibited false true listedName listedForm = (listedName || listedForm) := by
  rfl

example : article15Prohibited false true false true = true := by decide
example : article15Prohibited true true false true = false := by decide
example : article15Prohibited false false true true = false := by decide
```

</details>

### [承德市机动车停车场条例](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d)

索引公布日 2022-09-29，施行日 2022-11-01。

> 第十三条　停车场建设项目应当按照批准的设计、相关技术标准和规范进行施工。
> 停车场建设竣工后，未经验收或者验收不合格的，不得投入使用，杜绝停车设施缓建、少配。

[第 13 条 · 竣工后的使用限制 · 查看 Lean 形式化](承德市机动车停车场条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工后的使用限制。未经竣工验收或者验收不合格均触发本条的投用禁令 -/
def useBarredAfterCompletion (completed inspected passed : Bool) : Bool :=
  completed && !(inspected && passed)

theorem failedAcceptanceBarsUse :
    useBarredAfterCompletion true true false = true := by decide

example : useBarredAfterCompletion true false false = true := by decide
example : useBarredAfterCompletion true true true = false := by decide
```

</details>

> 第三十条　本市停车场服务收费根据不同性质、不同类型，分别实行政府定价、市场调节价。
> 政府投资建设的公共停车场应当采用招标、拍卖的方式依法确定经营者，停车收费实行政府定价，招标、拍卖等收入全额上缴本级财政。政府投资建设的停车场，应当确定一定比例的免费停车场为公众提供停车服务。
> 社会投资建设的公共停车场遵循"谁投资，谁受益"基本原则，实行市场化经营，停车收费实行政府指导下的市场调节价。
> 道路停车泊位包括计时收费停车和免费限时停车。

[第 30 条 · 公共停车场的投资与收费 · 查看 Lean 形式化](承德市机动车停车场条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场的投资与收费。政府投资建设的公共停车场实行政府定价，社会投资建设的公共停车场实行政府指导下的市场调节价 -/
inductive ParkingInvestment where
  | government
  | social

inductive PublicParkingPrice where
  | governmentSet
  | marketAdjustedUnderGovernmentGuidance
  deriving DecidableEq

def publicParkingPrice : ParkingInvestment → PublicParkingPrice
  | .government => .governmentSet
  | .social => .marketAdjustedUnderGovernmentGuidance

theorem publicParkingPriceDependsOnInvestment :
    publicParkingPrice .government ≠ publicParkingPrice .social := by decide

example : publicParkingPrice .social = .marketAdjustedUnderGovernmentGuidance := by decide
example : publicParkingPrice .social ≠ .governmentSet := by decide
```

</details>

### [承德市村容村貌管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c)

索引公布日 2020-12-03，施行日 2021-03-01。

> 第九条　编制村庄规划要充分考虑村域生态、生产和生活空间,统筹安排村庄生活、生产、公益事业、基础设施和公共服务设施等用地及建设管理。

[第 9 条 · 村庄规划 · 查看 Lean 形式化](承德市村容村貌管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划。审查三类空间是否纳入考虑，并检查用地与建设管理是否统筹。 -/
def villagePlanChecklist (ecology production living land construction : Bool) : Bool :=
  ecology && production && living && land && construction

theorem missingConstructionCoordination (ecology production living land : Bool) :
    villagePlanChecklist ecology production living land false = false := by
  simp [villagePlanChecklist]

example : villagePlanChecklist true true true true true = true := rfl
example : villagePlanChecklist true true false true true = false := rfl
```

</details>

> 第二十九条　根据需要农村规划建设的停车场所等公共设施,建设单位或者个人应当向乡、镇人民政府提出申请,由乡、镇人民政府报市、县人民政府自然资源和规划主管部门核发建设规划许可证。
> 村庄内停放车辆要在规定的停车位置有序停放,不得妨碍交通、影响村容村貌。

[第 29 条 · 村庄停车 · 查看 Lean 形式化](承德市村容村貌管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄停车。村庄车辆停放须在规定位置且有序，不得妨碍交通或影响村容村貌。 -/
def compliantVillageParking (designated orderly obstructsTraffic harmsAppearance : Bool) : Bool :=
  designated && orderly && !obstructsTraffic && !harmsAppearance

theorem trafficObstructionPrecludesCompliantParking (designated orderly harmsAppearance : Bool) :
    compliantVillageParking designated orderly true harmsAppearance = false := by
  simp [compliantVillageParking]

example : compliantVillageParking true true false false = true := by decide
example : compliantVillageParking true true false true = false := by decide
```

</details>

> 第三十四条　违反本条例第十二条第一款规定,农村新建、改建、扩建项目不按照村庄规划许可规定进行建设的,由乡、镇人民政府责令停止建设,限期改正;逾期不改正的,可以拆除。

[第 34 条 · 村庄规划许可违法建设的拆除条件 · 查看 Lean 形式化](承德市村容村貌管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄规划许可违法建设的拆除条件。第十二条第一款所指的不按许可建设项目，在责令限期改正后逾期未改正的，可以拆除。 -/
def removalPermitted (violatesPermit correctionOrdered overdue corrected : Bool) : Bool :=
  violatesPermit && correctionOrdered && overdue && !corrected

theorem unexpiredPeriodPrecludesRemoval (violatesPermit correctionOrdered corrected : Bool) :
    removalPermitted violatesPermit correctionOrdered false corrected = false := by
  simp [removalPermitted]

example : removalPermitted true true true false = true := by decide
example : removalPermitted true true true true = false := by decide
```

</details>

> 第三十五条　违反本条例第十三条第（一）项、第（二）项规定,擅自在临街的庭院围墙外搭建厕所、畜禽圈舍等或临街搭建堆放杂物的其他设施的,由乡级人民政府责令限期拆除,可处以罚款。

[第 35 条 · 临街违规搭建的处理 · 查看 Lean 形式化](承德市村容村貌管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临街违规搭建的处理。按第十三条指定各项成立、未经许可及设施类型判断限期拆除和可罚性。 -/
inductive StreetFixture where
  | toilet | animalPen | storage | other
  deriving DecidableEq

def article35Applies (referencedViolation unauthorized streetFacing outsideWall : Bool)
    (fixture : StreetFixture) : Bool :=
  referencedViolation && unauthorized && streetFacing &&
    (match fixture with
     | .toilet | .animalPen => outsideWall
     | .storage => true
     | .other => false)

def townshipResponses (applies : Bool) : Bool × Bool :=
  if applies then (true, true) else (false, false)

theorem streetCourtyardToilet :
    townshipResponses (article35Applies true true true true .toilet) = (true, true) := rfl

example : townshipResponses (article35Applies true true true false .storage) = (true, true) := rfl
example : townshipResponses (article35Applies true false true true .animalPen) = (false, false) := rfl
```

</details>

> 第四十二条　违反本条例规定的其他行为,法律、法规和本省地方性法规已有规定的,从其规定。

[第 42 条 · 其他违法行为的适用规范 · 查看 Lean 形式化](承德市村容村貌管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为的适用规范。检查其他违反本条例的行为是否已有列举类型规范。 -/
def referToExistingRule (otherViolation statute regulation provincial : Bool) : Bool :=
  otherViolation && (statute || regulation || provincial)

theorem existingProvincialRuleApplies (statute regulation : Bool) :
    referToExistingRule true statute regulation true = true := by
  simp [referToExistingRule]

example : referToExistingRule true false false true = true := rfl
example : referToExistingRule true false false false = false := rfl
```

</details>

### [承德市林长制河湖长制条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641)

索引公布日 2025-03-31，施行日 2025-05-01。

> 第十五条　推行河湖长制工作述职制度，总河湖长应当适时听取或者审阅本级河湖长有关责任单位主要负责人和下一级总河湖长履职情况报告；乡级以上河湖长每年听取或者审阅相应责任单位和下一级河湖长履职情况报告。

[第 15 条 · 乡级以上河湖长年度述职审阅 · 查看 Lean 形式化](承德市林长制河湖长制条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡级以上河湖长年度述职审阅。分别检验相应责任单位及下一级河湖长的履职报告在本年是否以听取或审阅的方式处理 -/
def annualReportsCovered (unitHeard unitRead lowerHeard lowerRead : Bool) : Bool :=
  (unitHeard || unitRead) && (lowerHeard || lowerRead)

theorem unit_report_alone_insufficient (unitHeard unitRead : Bool) :
    annualReportsCovered unitHeard unitRead false false = false := by
  cases unitHeard <;> cases unitRead <;> rfl

example : annualReportsCovered true false false true = true := rfl
example : annualReportsCovered true true false false = false := rfl
```

</details>

> 第二十五条　林长制、河湖长制工作机构应当适时对林长制、河湖长制工作组织开展督导检查，对林长制、河湖长制工作落实情况进行通报，并根据需要向本级总林长、总河湖长及相关林长、河湖长报告。

[第 25 条 · 工作机构督导检查与报告 · 查看 Lean 形式化](承德市林长制河湖长制条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机构督导检查与报告。在检验检查和通报均已完成的情况下，按需要追加向本级总林长、总河湖长及相关林长、河湖长报告这一条件 -/
def oversightComplete (inspected circulated reportNeeded reported : Bool) : Bool :=
  inspected && circulated && (!reportNeeded || reported)

theorem needed_report_required (reported : Bool) :
    oversightComplete true true true reported = reported := by
  cases reported <;> rfl

example : oversightComplete true true false false = true := rfl
example : oversightComplete true true true false = false := rfl
```

</details>

### [承德市水源涵养功能区保护条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160)

索引公布日 2018-07-27，施行日 2018-10-01。

> 第二十九条　市、县级人民政府应当坚持"谁开发谁保护、谁受益谁补偿"的原则，建立生态保护补偿机制。
> 通过财政转移支付和资金补助、技术支持、实物补偿、产业转移、人才培训等方式，落实生态补偿制度。
> 推动建立本市与北京、天津等生态受益区域公平、有效的地区间横向生态补偿制度，实现生态共建共享、共同发展。

[第 29 条 · 生态保护补偿原则 · 查看 Lean 形式化](承德市水源涵养功能区保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护补偿原则。生态保护补偿机制同时遵循开发者保护与受益者补偿两项原则 -/
def followsCompensationPrinciples (developerProtects beneficiaryCompensates : Bool) : Bool :=
  developerProtects && beneficiaryCompensates

theorem beneficiaryPrincipleAlsoRequired (beneficiaryCompensates : Bool) :
    followsCompensationPrinciples true beneficiaryCompensates = beneficiaryCompensates := by
  cases beneficiaryCompensates <;> decide

example : followsCompensationPrinciples true true = true := by decide
example : followsCompensationPrinciples true false = false := by decide
```

</details>

> 第三十七条　违反本条例第十六条规定，建设单位实施工程降排水未采取措施随意排放的，有关行政主管部门责令其停产停业，限期整改。

[第 37 条 · 工程降排水违规的行政处理 · 查看 Lean 形式化](承德市水源涵养功能区保护条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工程降排水违规的行政处理。对违反第十六条且实施工程降排水未采取措施随意排放的建设单位，有关行政主管部门责令停产停业及限期整改 -/
def drainageOrders (violatesArticle16 engineeringDrainage arbitraryDischargeWithoutMeasures : Bool) :
    Bool × Bool :=
  let triggered := violatesArticle16 && engineeringDrainage && arbitraryDischargeWithoutMeasures
  (triggered, triggered)

theorem bothOrdersTriggered (violation drainage discharge : Bool) :
    drainageOrders violation drainage discharge = (true, true) ↔
      violation = true ∧ drainage = true ∧ discharge = true := by
  cases violation <;> cases drainage <;> cases discharge <;> decide

example : drainageOrders true true true = (true, true) := by decide
example : drainageOrders true true false = (false, false) := by decide
```

</details>

### [承德市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1)

索引公布日 2023-12-13，施行日 2024-01-01。

> 第七条　公民有享受良好公共环境卫生、免于健康危害的权利，有接受爱国卫生教育、参加爱国卫生活动、自觉维护公共环境卫生的义务。
> 任何单位和个人对违反爱国卫生工作的行为，有权予以制止或者举报。有关行政主管部门应当公开投诉举报电话及投诉受理方式，及时受理和处理投诉举报。

[第 7 条 · 第二款制止、举报与受理 · 查看 Lean 形式化](承德市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款制止、举报与受理。任何单位和个人可制止或者举报违反爱国卫生工作的行为；有关行政主管部门应当公开投诉举报电话和受理方式，及时受理并处理投诉举报。 -/
def Article7PublicationMet (hotlinePublished channelsPublished : Bool) : Bool :=
  hotlinePublished && channelsPublished

def Article7AuthorityDuties
    (hotlinePublished channelsPublished complaintOrReport receivedPromptly
      handledPromptly : Prop) : Prop :=
  hotlinePublished ∧ channelsPublished ∧
    (complaintOrReport → receivedPromptly ∧ handledPromptly)

theorem hotlineAloneDoesNotSatisfyPublication :
    Article7PublicationMet true false = false := by decide

example : Article7PublicationMet true true = true := by decide
example : Article7PublicationMet false true = false := by decide
```

</details>

> 第二十四条　爱卫会对不履行爱国卫生义务或者在检查评比中弄虚作假的单位和个人，给予通报批评；情节严重的，建议有关部门或者报告同级人民政府对其直接负责的主管人员和其他直接责任人员依法给予处分。

[第 24 条 · 通报批评及严重情节的处理建议 · 查看 Lean 形式化](承德市爱国卫生条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 通报批评及严重情节的处理建议。不履行爱国卫生义务或者在检查评比中弄虚作假的，爱卫会给予通报批评；情节严重的，爱卫会建议有关部门或者报告同级人民政府依法给予相应责任人员处分。 -/
def Article24PublicCriticism (dutyUnfulfilled assessmentFraud : Bool) : Bool :=
  dutyUnfulfilled || assessmentFraud

def Article24RecommendOrReport
    (dutyUnfulfilled assessmentFraud serious : Bool) : Bool :=
  Article24PublicCriticism dutyUnfulfilled assessmentFraud && serious

theorem seriousAssessmentFraudTriggersReferral :
    Article24RecommendOrReport false true true = true := by decide

example : Article24RecommendOrReport true false true = true := by decide
example : Article24RecommendOrReport false true false = false := by decide
```

</details>

### [承德市社会信用促进条例](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972)

索引公布日 2024-04-12，施行日 2024-05-01。

> 第二十三条　对信用状况良好的社会信用主体，有关部门在法定权限范围内采取下列激励措施：
> （一）在政府采购、招标投标、财政性资金项目安排、公共资源配置、荣誉评选等活动中，同等条件下列为优先选择对象；
> （二）在日常监管中，合理降低抽查比例和频次；
> （三）对于从事非营利性的民生工程项目，根据有关规定给予政策支持；
> （四）在信用门户网站等媒体宣传推介；
> （五）国家、省和市规定的其他激励措施。

[第 23 条 · 良好信用主体的激励 · 查看 Lean 形式化](承德市社会信用促进条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 良好信用主体的激励。在法定权限和良好信用前提下，按措施检查原文所列条件。 -/
inductive CreditIncentive where
  | priority | reducedChecks | publicProjectSupport | publicity | otherEstablished

def creditIncentiveApplies (goodCredit withinAuthority : Bool) (measure : CreditIncentive)
    (listedActivity equalTerms reasonable routine nonprofit livelihood rules authorizedMedia established : Bool) :
    Bool :=
  goodCredit && withinAuthority &&
    (match measure with
     | .priority => listedActivity && equalTerms
     | .reducedChecks => reasonable && routine
     | .publicProjectSupport => nonprofit && livelihood && rules
     | .publicity => authorizedMedia
     | .otherEstablished => established)

theorem priorityNeedsAuthority :
    creditIncentiveApplies true false .priority true true false false false false false false false = false := rfl

example : creditIncentiveApplies true true .priority true true false false false false false false false = true := rfl
example : creditIncentiveApplies true true .priority true false false false false false false false false = false := rfl
```

</details>

> 第二十九条　社会信用主体有权知晓自身信用信息的归集、使用等情况，以及本人信用报告载明的信息来源和变动理由。提供单位应当告知社会信用主体，法律、法规另有规定的除外。
> 社会信用信息平台应当根据社会信用主体的变化情况，及时更新或者注销社会信用主体的信用信息。

[第 29 条 · 第一款提供单位的告知义务 · 查看 Lean 形式化](承德市社会信用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款提供单位的告知义务。信用主体知晓自身信用信息归集和使用等情况，以及本人信用报告信息的来源和变动理由。提供单位须告知，法律、法规另有规定的除外 -/
inductive NoticeSubject where
  | collectionOrUse
  | reportSourceOrReason
  | other

def mustNotifyCreditSubject (subject : NoticeSubject) (otherwiseProvided : Bool) : Bool :=
  match subject with
  | .collectionOrUse | .reportSourceOrReason => !otherwiseProvided
  | .other => false

theorem coveredCreditInformationRequiresNotice :
    mustNotifyCreditSubject .collectionOrUse false = true ∧
      mustNotifyCreditSubject .reportSourceOrReason false = true := by decide

example : mustNotifyCreditSubject .reportSourceOrReason true = false := by decide
example : mustNotifyCreditSubject .other false = false := by decide
```

</details>

> 第三十一条　在失信信息披露期限内，社会信用主体依法纠正失信行为、消除不利影响的，可以向市社会信用主管部门、失信信息提供单位等提出社会信用修复申请，受理单位应当依法依规及时处理。法律、法规和国家规定的不可修复的失信信息，不适用社会信用修复的有关规定。
> 在规定期限内纠正失信行为、消除不良影响的，不再作为联合惩戒对象。

[第 31 条 · 第一款信用修复申请 · 查看 Lean 形式化](承德市社会信用促进条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款信用修复申请。在失信信息披露期限内，依法纠正失信行为并消除不利影响，可以申请修复。法律、法规和国家规定不可修复的失信信息除外 -/
def canApplyForCreditRepair
    (withinDisclosurePeriod lawfullyCorrected adverseEffectsRemoved nonRepairable : Bool) : Bool :=
  withinDisclosurePeriod && lawfullyCorrected && adverseEffectsRemoved && !nonRepairable

theorem nonRepairableInformationExcluded (within corrected removed : Bool) :
    canApplyForCreditRepair within corrected removed true = false := by
  simp [canApplyForCreditRepair]

example : canApplyForCreditRepair true true true false = true := by decide
example : canApplyForCreditRepair true true false false = false := by decide
```

</details>

### [承德市节约用水条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac)

索引公布日 2024-07-31，施行日 2024-08-10。

> 第九条　市、县级人民政府水行政主管部门会同有关部门依据用水总量和用水效率控制指标，制定本行政区域年度用水计划，实施用水定额管理，推进水资源集约节约利用。

[第 9 条 · 年度用水计划依据 · 查看 Lean 形式化](承德市节约用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度用水计划依据。市、县级人民政府水行政主管部门会同有关部门依据用水总量和用水效率控制指标制定年度用水计划 -/
def article9PlanningBasis (totalUseIndicator efficiencyIndicator : Bool) : Bool :=
  totalUseIndicator && efficiencyIndicator

theorem article9_requires_efficiency_indicator (totalUseIndicator : Bool) :
    article9PlanningBasis totalUseIndicator false = false := by
  cases totalUseIndicator <;> rfl

example : article9PlanningBasis true true = true := rfl
example : article9PlanningBasis false true = false := rfl
```

</details>

> 第二十九条　建设项目的节水设施没有建成或者没有达到国家规定的要求，擅自投入使用的，以及生产、销售或者在生产经营中使用国家明令淘汰的落后的、耗水量高的技术、工艺、设备和产品的，由有关部门依照《中华人民共和国水法》有关规定给予处罚。

[第 29 条 · 建设项目节水设施处罚情形 · 查看 Lean 形式化](承德市节约用水条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设项目节水设施处罚情形。节水设施未建成或者未达国家规定要求且擅自投入使用的，由有关部门按水法有关规定给予处罚 -/
def article29FacilityPenaltyApplies
    (unauthorizedUse completed meetsNationalRequirements : Bool) : Bool :=
  unauthorizedUse && (!completed || !meetsNationalRequirements)

theorem article29_unauthorized_use_with_noncompliant_facilities (completed : Bool) :
    article29FacilityPenaltyApplies true completed false = true := by
  cases completed <;> rfl

example : article29FacilityPenaltyApplies true false true = true := rfl
example : article29FacilityPenaltyApplies false false false = false := rfl
example : article29FacilityPenaltyApplies true true true = false := rfl
```

</details>

### [承德市野外用火管理规定](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad)

索引公布日 2023-09-26，施行日 2023-09-30。

> 第六条　各级人民政府和林业草原、应急管理、民政、市场监管、农业农村、教育、文化旅游、新闻单位等有关部门以及公安机关应当组织经常性的防火宣传，宣传习近平生态文明思想，普及防火安全知识，加强对文明祭祀的宣传引导，增强公民对野外用火管理的知晓度，加强对森林、草原周边村民、中小学生、旅游人员和特殊人群监护人的宣传教育。

[第 6 条 · 宣传教育的明确对象 · 查看 Lean 形式化](承德市野外用火管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宣传教育的明确对象。条文明示加强对森林和草原周边村民、中小学生、旅游人员以及特殊人群监护人的宣传教育 -/
inductive OutreachAudience where
  | villager (nearForestOrGrassland : Bool)
  | schoolStudent | tourist | specialPopulationGuardian | other

def expresslyTargeted : OutreachAudience → Bool
  | .villager nearby => nearby
  | .schoolStudent | .tourist | .specialPopulationGuardian => true
  | .other => false

theorem outreachGroups :
    expresslyTargeted (.villager true) = true ∧
    expresslyTargeted .tourist = true ∧
    expresslyTargeted .specialPopulationGuardian = true := by
  exact ⟨rfl, rfl, rfl⟩

example : expresslyTargeted .schoolStudent = true := rfl
example : expresslyTargeted (.villager false) = false := rfl
```

</details>

> 第十九条　各级人民政府及有关部门应当加强对本区域内野外用火管理责任制落实情况的监督检查，严格目标责任考核；对责任落实不到位的有关部门和责任人员，依法依规给予处分，构成犯罪的，依法追究刑事责任。

[第 19 条 · 行政监督和责任考核 · 查看 Lean 形式化](承德市野外用火管理规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政监督和责任考核。各级人民政府及有关部门加强本区域责任制落实监督检查并严格考核目标责任 -/
inductive OversightActor where
  | government | relevantDepartment | other

def oversightDuty (actor : OversightActor) (withinJurisdiction : Bool) : Bool :=
  match actor with
  | .government | .relevantDepartment => withinJurisdiction
  | .other => false

def assessmentDuty (actor : OversightActor) : Bool :=
  match actor with
  | .government | .relevantDepartment => true
  | .other => false

theorem localOversightAndAssessment :
    (oversightDuty .government true = true ∧ assessmentDuty .government = true) ∧
    (oversightDuty .relevantDepartment true = true ∧
      assessmentDuty .relevantDepartment = true) := by
  exact ⟨⟨rfl, rfl⟩, ⟨rfl, rfl⟩⟩

example : oversightDuty .government false = false := rfl
example : assessmentDuty .relevantDepartment = true := rfl
```

</details>

### [承德市非物质文化遗产保护与利用条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6)

索引公布日 2025-12-10，施行日 2026-01-01。

> 第二条　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所。包括：
> （一）传统口头文学以及作为其载体的语言；
> （二）传统美术、书法、音乐、舞蹈、戏剧、曲艺和杂技；
> （三）传统技艺、医药和历法；
> （四）传统礼仪、节庆等民俗；
> （五）传统体育和游艺；
> （六）其他非物质文化遗产。
> 属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的相关规定。

[第 2 条 · 第二条相关实物与场所的文物保护规则 · 查看 Lean 形式化](承德市非物质文化遗产保护与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二条相关实物与场所的文物保护规则。属于非物质文化遗产组成部分的相关实物或场所，凡属文物，适用文物保护法律法规的相关规定 -/
def article2ApplyRelicLaw (physicalObject place heritageComponent culturalRelic : Bool) : Prop :=
  (physicalObject = true ∨ place = true) ∧ heritageComponent = true ∧ culturalRelic = true

theorem article2RelicLawIff (object place component relic : Bool) :
    article2ApplyRelicLaw object place component relic ↔
      (object = true ∨ place = true) ∧ component = true ∧ relic = true :=
  Iff.rfl

example : article2ApplyRelicLaw false true true true := by
  unfold article2ApplyRelicLaw
  decide

example : ¬ article2ApplyRelicLaw true false true false := by
  unfold article2ApplyRelicLaw
  decide
```

</details>

> 第十一条　市、县级人民政府旅游和文化主管部门依法认定非物质文化遗产代表性项目的代表性传承人，支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动，保护代表性传承人的权利，督促履行代表性传承人义务。

[第 11 条 · 第十一条代表性传承人的传承和传播活动支持 · 查看 Lean 形式化](承德市非物质文化遗产保护与利用条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一条代表性传承人的传承和传播活动支持。市级或县级人民政府旅游和文化主管部门支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动 -/
def article11MustSupport (municipalAuthority countyAuthority representativeProject
    representativeBearer transmission dissemination : Bool) : Prop :=
  (municipalAuthority = true ∨ countyAuthority = true) ∧
    representativeProject = true ∧ representativeBearer = true ∧
    (transmission = true ∨ dissemination = true)

theorem article11SupportIff (municipal county project bearer transmission dissemination : Bool) :
    article11MustSupport municipal county project bearer transmission dissemination ↔
      (municipal = true ∨ county = true) ∧ project = true ∧ bearer = true ∧
      (transmission = true ∨ dissemination = true) :=
  Iff.rfl

example : article11MustSupport false true true true false true := by
  unfold article11MustSupport
  decide

example : ¬ article11MustSupport true false true false true false := by
  unfold article11MustSupport
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [承德市乡村旅游促进条例](原文/承德市乡村旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [5](承德市乡村旅游促进条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [第 17 条 · 并列四项任务](条文补录1101.lean#L39) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 支持职责核对](条文补录2801.lean#L26) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L16) · [第 24 条 · 支持事项](条文补录1501.lean#L26) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 26 条 · 村居委员会职责](条文补录701.lean#L14) · [第 27 条 · 鼓励事项](条文补录1501.lean#L40) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 30 条 · 并列两项任务](条文补录1101.lean#L52) · [第 31 条 · 并列三项任务](条文补录1101.lean#L65) · [第 32 条 · 并列两项任务](条文补录1101.lean#L78) · [第 33 条 · 并列两项任务](条文补录1101.lean#L91) · [第 34 条 · 普遍禁止](条文补录701.lean#L27) · [第 35 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L13) · [37](承德市乡村旅游促进条例.lean#L30) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 法律法规转致](条文补录1001.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L14) |
| [承德市制定地方性法规条例](原文/承德市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 义务](行为规范001.lean#L23) · [第 5 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 6 条 · 本级或同级预算列入核对](条文补录12101.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 职责分工事项](条文补录801.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L15) · [第 10 条 · 条件义务](条文补录401.lean#L28) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L41) · [第 13 条 · 义务](行为规范001.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 16 条 · 并列行为核对](条文补录2301.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L54) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 21 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L39) · [第 23 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 31 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 32 条 · 报告报送要求](条文补录2401.lean#L11) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [第 34 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [36](承德市制定地方性法规条例.lean#L13) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L26) · [第 39 条 · 可选决策程序](条文补录3101.lean#L54) · [第 40 条 · 可选办理方式](条文补录3101.lean#L68) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 过半数](条文补录101.lean#L41) · [第 43 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 45 条 · 条件义务](条文补录401.lean#L67) · [第 46 条 · 日数余量](条文补录001.lean#L27) · [第 47 条 · 义务](行为规范001.lean#L35) · [第 48 条 · 会同办理](条文补录1201.lean#L13) · [49](承德市制定地方性法规条例.lean#L43) · [第 50 条 · 何时开始施行](条文补录001.lean#L42) |
| [承德市土壤污染防治条例](原文/承德市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L42) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L46) · [8](承德市土壤污染防治条例.lean#L11) · [第 9 条 · 加强工作](条文补录1701.lean#L25) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L50) · [第 12 条 · 分项义务](条文补录301.lean#L48) · [第 13 条 · 加强工作](条文补录1701.lean#L38) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [16](承德市土壤污染防治条例.lean#L27) · [第 17 条 · 并列五项任务](条文补录1101.lean#L104) · [第 18 条 · 及时办理](条文补录1201.lean#L26) · [第 19 条 · 加强工作](条文补录1701.lean#L51) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 23 条 · 办理管理主体](条文补录2201.lean#L12) · [第 24 条 · 分项义务](条文补录301.lean#L69) · [第 25 条 · 立即办理](条文补录1201.lean#L39) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 27 条 · 会同办理](条文补录1201.lean#L52) · [第 28 条 · 并列两项任务](条文补录1101.lean#L117) · [第 29 条 · 配合职责核对](条文补录2801.lean#L91) · [第 30 条 · 会同职责核对](条文补录2801.lean#L104) · [第 31 条 · 社会公开](条文补录1201.lean#L65) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L39) · [33](施行日期.lean#L1) |
| [承德市城市供热条例](原文/承德市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [第 6 条 · 并列两项任务](条文补录1101.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L57) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 10 条 · 禁止行为与对象同案核对](条文补录14202.lean#L12) · [11](承德市城市供热条例.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 周期办理](条文补录1201.lean#L78) · [第 14 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 15 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 16 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 17 条 · 期限余量](数值规则.lean#L25) · [第 18 条 · 签署事项核对](条文补录3001.lean#L12) · [第 19 条 · 义务](行为规范001.lean#L61) · [第 20 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 21 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L65) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L39) · [27](承德市城市供热条例.lean#L49) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 30 条 · 限期指令核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L55) · [第 32 条 · 罚款区间](条文补录001.lean#L73) · [第 33 条 · 责令事项核对](条文补录2601.lean#L26) · [第 34 条 · 罚款区间](条文补录001.lean#L86) · [第 35 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L103) · [第 37 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 38 条 · 何时开始施行](条文补录14201.lean#L14) |
| [承德市城市市容和环境卫生管理条例](原文/承德市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 各级职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L76) · [第 7 条 · 义务](行为规范001.lean#L80) · [第 8 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 11 条 · 及时办理](条文补录1201.lean#L104) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 14 条 · 规定要求核对](条文补录1401.lean#L39) · [第 15 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 16 条 · 及时办理](条文补录1201.lean#L117) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 19 条 · 义务](行为规范001.lean#L84) · [第 20 条 · 普遍义务](条文补录701.lean#L66) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 22 条 · 及时办理](条文补录1201.lean#L130) · [第 23 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 24 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 25 条 · 清单禁止适用](条文补录2001.lean#L41) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 27 条 · 罚款区间](条文补录001.lean#L121) · [第 28 条 · 罚款区间](条文补录001.lean#L134) · [第 29 条 · 罚款区间](条文补录001.lean#L147) · [第 30 条 · 罚款区间](条文补录001.lean#L160) · [第 31 条 · 条件义务](条文补录401.lean#L106) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 33 条 · 期限余量](数值规则.lean#L40) · [第 34 条 · 罚款区间](条文补录001.lean#L173) · [35](承德市城市市容和环境卫生管理条例.lean#L11) · [36](承德市城市市容和环境卫生管理条例.lean#L27) · [第 37 条 · 罚款区间](条文补录001.lean#L186) · [第 38 条 · 罚款区间](条文补录001.lean#L199) · [第 39 条 · 罚款区间](条文补录001.lean#L212) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L225) |
| [承德市城镇住宅物业管理条例](原文/承德市城镇住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85) | 53 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L91) · [8](承德市城镇住宅物业管理条例.lean#L11) · [第 9 条 · 主体许可行为](条文补录901.lean#L12) · [第 10 条 · 及时办理](条文补录1201.lean#L143) · [第 11 条 · 日数余量](条文补录001.lean#L238) · [第 12 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 13 条 · 鼓励事项](条文补录1501.lean#L82) · [第 14 条 · 按项核对明列职责](条文补录9301.lean#L46) · [第 15 条 · 限定方式与履行义务](条文补录13801.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [17](承德市城镇住宅物业管理条例.lean#L54) · [第 18 条 · 规定要求核对](条文补录1401.lean#L52) · [第 19 条 · 期限余量](数值规则.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L95) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 22 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 24 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 26 条 · 阶段义务](条文补录501.lean#L28) · [第 27 条 · 组织活动](条文补录1701.lean#L64) · [28](承德市城镇住宅物业管理条例.lean#L81) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 30 条 · 及时办理](条文补录1201.lean#L156) · [31](承德市城镇住宅物业管理条例.lean#L26) · [第 32 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L27) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 36 条 · 普遍禁止](条文补录701.lean#L79) · [第 37 条 · 主体许可行为](条文补录901.lean#L25) · [第 38 条 · 加强工作](条文补录1701.lean#L77) · [第 39 条 · 按引导语核对前两项义务](条文补录16301.lean#L28) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 协助职责核对](条文补录2801.lean#L117) · [第 42 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 44 条 · 罚款区间](条文补录001.lean#L254) · [第 45 条 · 罚款上限](条文补录101.lean#L56) · [第 46 条 · 罚款区间](条文补录001.lean#L267) · [第 47 条 · 罚款区间](条文补录001.lean#L280) · [第 48 条 · 任一情形](条文补录001.lean#L293) · [第 49 条 · 罚款区间](条文补录001.lean#L309) · [第 50 条 · 罚款区间](条文补录001.lean#L325) · [第 51 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 52 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 53 条 · 何时开始施行](条文补录001.lean#L338) |
| [承德市基层矛盾纠纷排查化解条例](原文/承德市基层矛盾纠纷排查化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L88) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 6 条 · 义务](行为规范001.lean#L102) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L106) · [第 12 条 · 义务](行为规范001.lean#L110) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 14 条 · 村居委员会职责](条文补录701.lean#L118) · [第 15 条 · 村居委员会职责](条文补录701.lean#L131) · [第 16 条 · 义务](行为规范001.lean#L114) · [第 17 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [19](承德市基层矛盾纠纷排查化解条例.lean#L11) · [第 20 条 · 鼓励事项](条文补录1501.lean#L110) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 25 条 · 并列两项任务](条文补录1101.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L118) · [第 27 条 · 指导职责核对](条文补录2801.lean#L130) · [第 28 条 · 义务](行为规范001.lean#L122) · [第 29 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 30 条 · 分项义务](条文补录301.lean#L105) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 32 条 · 及时办理](条文补录1201.lean#L169) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 34 条 · 并列三项任务](条文补录1101.lean#L156) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 36 条 · 分句条件义务](条文补录601.lean#L40) · [37](承德市基层矛盾纠纷排查化解条例.lean#L31) · [第 38 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 39 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L351) |
| [承德市大气污染防治条例](原文/承德市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [4](承德市大气污染防治条例.lean#L11) · [第 5 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 6 条 · 会同办理](条文补录1201.lean#L182) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 义务](行为规范001.lean#L129) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 10 条 · 分句条件义务](条文补录601.lean#L53) · [第 11 条 · 办理程度核对](条文补录2501.lean#L91) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [14](承德市大气污染防治条例.lean#L51) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 义务](行为规范001.lean#L133) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 18 条 · 并列两项任务](条文补录1101.lean#L169) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L156) · [第 20 条 · 正向行为及其限定核对](条文补录14202.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L137) · [第 22 条 · 普遍禁止](条文补录701.lean#L170) · [第 23 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 罚款区间](条文补录001.lean#L364) · [第 26 条 · 罚款区间](条文补录001.lean#L377) · [第 27 条 · 罚款区间](数值规则.lean#L67) · [第 28 条 · 罚款区间](条文补录001.lean#L390) · [第 29 条 · 罚款区间](条文补录001.lean#L403) · [第 30 条 · 罚款区间](条文补录001.lean#L416) · [第 31 条 · 罚款区间](条文补录001.lean#L430) · [第 32 条 · 罚款区间](条文补录001.lean#L445) · [第 33 条 · 法律法规转致](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录001.lean#L458) |
| [承德市居家养老服务条例](原文/承德市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 村居委员会职责](条文补录701.lean#L183) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L144) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L169) · [10](承德市居家养老服务条例.lean#L11) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L148) · [第 13 条 · 鼓励事项](条文补录1501.lean#L138) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 17 条 · 义务](行为规范001.lean#L152) · [18](承德市居家养老服务条例.lean#L27) · [第 19 条 · 县级以上职责](条文补录701.lean#L196) · [第 20 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 21 条 · 协助职责核对](条文补录2801.lean#L182) · [第 22 条 · 义务](行为规范001.lean#L156) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L471) · [第 25 条 · 罚款区间](数值规则.lean#L80) · [第 26 条 · 何时开始施行](条文补录001.lean#L485) |
| [承德市工业遗产保护与利用条例](原文/承德市工业遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L157) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 原则适用核对](条文补录3801.lean#L54) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 会同办理](条文补录1201.lean#L208) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L163) · [第 11 条 · 并列义务](条文补录401.lean#L119) · [12](承德市工业遗产保护与利用条例.lean#L11) · [第 13 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 14 条 · 列举条件择一核对](条文补录4201.lean#L53) · [15](承德市工业遗产保护与利用条例.lean#L29) · [第 16 条 · 及时办理](条文补录1201.lean#L221) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [第 18 条 · 义务](行为规范001.lean#L167) · [第 19 条 · 并列义务](条文补录401.lean#L145) · [第 20 条 · 明示途径核对](条文补录2701.lean#L51) · [第 21 条 · 禁止行为](条文补录001.lean#L498) · [第 22 条 · 规划方案核对](条文补录1401.lean#L65) · [第 23 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 24 条 · 条件义务](条文补录401.lean#L158) · [第 25 条 · 规定要求核对](条文补录1401.lean#L78) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 27 条 · 鼓励事项](条文补录1501.lean#L152) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 29 条 · 同版引条前件](条文补录10201.lean#L12) · [第 30 条 · 罚款区间](条文补录001.lean#L516) · [第 31 条 · 罚款区间](条文补录001.lean#L533) · [第 32 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 33 条 · 罚款区间](数值规则.lean#L93) · [第 34 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 35 条 · 何时开始施行](条文补录001.lean#L546) |
| [承德市快递市场管理条例](原文/承德市快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7c669250ca3) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L174) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 并列两项任务](条文补录1101.lean#L182) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L178) · [8](承德市快递市场管理条例.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L58) · [第 10 条 · 并列两项任务](条文补录1101.lean#L195) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L38) · [12](承德市快递市场管理条例.lean#L32) · [第 13 条 · 分句条件禁止](条文补录601.lean#L66) · [第 14 条 · 数量下限](条文补录101.lean#L67) · [第 15 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 16 条 · 规定要求核对](条文补录1401.lean#L91) · [第 17 条 · 分项禁止](条文补录301.lean#L173) · [第 18 条 · 罚款区间](条文补录001.lean#L559) · [第 19 条 · 罚款区间](数值规则.lean#L106) · [第 20 条 · 罚款区间](条文补录001.lean#L573) · [第 21 条 · 罚款区间](条文补录001.lean#L586) · [第 22 条 · 罚款区间](条文补录001.lean#L603) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 法律法规转致](条文补录1001.lean#L117) · [第 25 条 · 何时开始施行](条文补录001.lean#L619) |
| [承德市文明行为促进条例](原文/承德市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L194) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 并列两项任务](条文补录1101.lean#L208) · [第 5 条 · 义务](行为规范001.lean#L185) · [第 6 条 · 义务](行为规范001.lean#L189) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 12 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 13 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [14](承德市文明行为促进条例.lean#L11) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [16](承德市文明行为促进条例.lean#L76) · [第 17 条 · 鼓励事项](条文补录1501.lean#L166) · [第 18 条 · 条件与规范方向核对](条文补录14801.lean#L11) · [第 19 条 · 周期办理](条文补录1201.lean#L234) · [第 20 条 · 鼓励事项](条文补录1501.lean#L180) · [第 21 条 · 加强工作](条文补录1701.lean#L103) · [第 22 条 · 并列两项任务](条文补录1101.lean#L221) · [第 23 条 · 义务](行为规范001.lean#L193) · [第 24 条 · 义务](行为规范001.lean#L197) · [第 25 条 · 义务](行为规范001.lean#L201) · [第 26 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 27 条 · 义务](行为规范001.lean#L205) · [第 28 条 · 加强工作](条文补录1701.lean#L116) · [第 29 条 · 条件许可行为](条文补录901.lean#L38) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L67) · [第 33 条 · 罚款区间](条文补录001.lean#L632) · [第 34 条 · 罚款区间](条文补录001.lean#L646) · [35](承德市文明行为促进条例.lean#L38) · [第 36 条 · 罚款区间](数值规则.lean#L120) · [第 37 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 39 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L661) |
| [承德市旅游市场管理条例](原文/承德市旅游市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 分项义务](条文补录301.lean#L227) · [第 6 条 · 义务](行为规范001.lean#L212) · [第 7 条 · 并列两项任务](条文补录1101.lean#L234) · [第 8 条 · 并列原则核对](条文补录1401.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L216) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 禁止行为](条文补录001.lean#L674) · [第 12 条 · 义务](行为规范001.lean#L220) · [第 13 条 · 日数余量](条文补录001.lean#L690) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L26) · [15](承德市旅游市场管理条例.lean#L11) · [第 16 条 · 分项义务](条文补录301.lean#L252) · [第 17 条 · 社会公开](条文补录1201.lean#L247) · [第 18 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 20 条 · 标准规范核对](条文补录1401.lean#L143) · [第 21 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 22 条 · 禁止行为](条文补录001.lean#L705) · [第 23 条 · 规定要求核对](条文补录1401.lean#L156) · [第 24 条 · 规定要求核对](条文补录1401.lean#L169) · [第 25 条 · 禁止](行为规范001.lean#L224) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 29 条 · 工作日数余量](条文补录001.lean#L724) · [第 30 条 · 并列两项任务](条文补录1101.lean#L247) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 32 条 · 罚款区间](条文补录001.lean#L739) · [第 33 条 · 罚款区间](条文补录001.lean#L752) · [第 34 条 · 罚款区间](数值规则.lean#L133) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 37 条 · 何时开始施行](条文补录14201.lean#L28) |
| [承德市机动车停车场条例](原文/承德市机动车停车场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域边界与适用事项比对](条文补录14803.lean#L11) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L68) · [第 5 条 · 义务](行为规范001.lean#L231) · [第 6 条 · 协助职责核对](条文补录2801.lean#L208) · [第 7 条 · 义务](行为规范001.lean#L235) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 11 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L239) · [13](承德市机动车停车场条例.lean#L11) · [第 14 条 · 并列两项任务](条文补录1101.lean#L260) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 17 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 18 条 · 提前量](条文补录101.lean#L82) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [第 21 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 22 条 · 书面方式](条文补录1201.lean#L260) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L54) · [第 24 条 · 及时办理](条文补录1201.lean#L273) · [第 25 条 · 禁止行为](条文补录001.lean#L765) · [第 26 条 · 鼓励事项](条文补录1501.lean#L208) · [第 27 条 · 日数余量](条文补录001.lean#L785) · [第 28 条 · 分项义务](条文补录301.lean#L273) · [第 29 条 · 分项义务](条文补录301.lean#L295) · [30](承德市机动车停车场条例.lean#L26) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 32 条 · 列举情形之一](条文补录301.lean#L315) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 34 条 · 责令事项核对](条文补录2601.lean#L40) · [第 35 条 · 罚款区间](条文补录001.lean#L806) · [第 36 条 · 罚款区间](条文补录001.lean#L819) · [第 37 条 · 限期指令核对](条文补录2601.lean#L54) · [第 38 条 · 罚款区间](数值规则.lean#L146) · [第 39 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 40 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 41 条 · 何时开始施行](条文补录001.lean#L834) |
| [承德市村容村貌管理条例](原文/承德市村容村貌管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L246) · [第 5 条 · 协助办理义务核对](条文补录4401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L250) · [第 7 条 · 义务](行为规范001.lean#L254) · [第 8 条 · 县级以上职责](条文补录701.lean#L222) · [9](承德市村容村貌管理条例.lean#L52) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 11 条 · 义务](行为规范001.lean#L258) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 14 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L50) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 义务](行为规范001.lean#L262) · [第 17 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 19 条 · 县级以上职责](条文补录701.lean#L235) · [第 20 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 21 条 · 义务](行为规范001.lean#L266) · [第 22 条 · 义务](行为规范001.lean#L270) · [第 23 条 · 鼓励事项](条文补录1501.lean#L222) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 25 条 · 义务](行为规范001.lean#L274) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 28 条 · 禁止](行为规范001.lean#L278) · [29](承德市村容村貌管理条例.lean#L11) · [第 30 条 · 层级履行核对](条文补录4701.lean#L103) · [第 31 条 · 禁止](行为规范001.lean#L282) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [34](承德市村容村貌管理条例.lean#L27) · [35](承德市村容村貌管理条例.lean#L67) · [第 36 条 · 罚款区间](条文补录001.lean#L847) · [第 37 条 · 罚款区间](数值规则.lean#L160) · [第 38 条 · 罚款区间](条文补录001.lean#L863) · [第 39 条 · 罚款区间](条文补录001.lean#L876) · [第 40 条 · 罚款区间](条文补录001.lean#L889) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [42](承德市村容村貌管理条例.lean#L93) · [第 43 条 · 何时开始施行](条文补录001.lean#L902) |
| [承德市林长制河湖长制条例](原文/承德市林长制河湖长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L336) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L289) · [第 7 条 · 并列三项任务](条文补录1101.lean#L273) · [第 8 条 · 鼓励事项](条文补录1501.lean#L236) · [第 9 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 11 条 · 组织职责核对](条文补录2801.lean#L221) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 13 条 · 义务](行为规范001.lean#L293) · [第 14 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [15](承德市林长制河湖长制条例.lean#L11) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L352) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 23 条 · 层级履行核对](条文补录4701.lean#L118) · [第 24 条 · 主体权利行使](条文补录901.lean#L51) · [25](承德市林长制河湖长制条例.lean#L26) · [第 26 条 · 列举行为择一核对](条文补录4201.lean#L81) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 28 条 · 任一情形](条文补录001.lean#L915) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 31 条 · 法律法规转致](条文补录1001.lean#L195) · [第 32 条 · 何时开始施行](条文补录001.lean#L931) |
| [承德市水源涵养功能区保护条例](原文/承德市水源涵养功能区保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L182) · [第 4 条 · 登记备案要求](条文补录2401.lean#L24) · [第 5 条 · 层级职责核对](条文补录4701.lean#L133) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 7 条 · 义务](行为规范001.lean#L300) · [第 8 条 · 奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L304) · [第 11 条 · 层级履行核对](条文补录4701.lean#L148) · [第 12 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 13 条 · 直接负责事项](条文补录801.lean#L86) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 16 条 · 明示途径核对](条文补录2701.lean#L77) · [第 17 条 · 并列四项任务](条文补录1101.lean#L286) · [第 18 条 · 明示途径核对](条文补录2701.lean#L90) · [第 19 条 · 并列原则分项复核](条文补录5901.lean#L41) · [第 20 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 22 条 · 层级履行核对](条文补录4701.lean#L163) · [第 23 条 · 层级履行核对](条文补录4701.lean#L178) · [第 24 条 · 义务](行为规范001.lean#L308) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 26 条 · 义务](行为规范001.lean#L312) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L220) · [29](承德市水源涵养功能区保护条例.lean#L11) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 31 条 · 分句条件义务](条文补录601.lean#L105) · [第 32 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [第 33 条 · 罚款区间](条文补录001.lean#L944) · [第 34 条 · 罚款区间](数值规则.lean#L173) · [第 35 条 · 罚款区间](条文补录001.lean#L959) · [第 36 条 · 罚款上限](条文补录101.lean#L94) · [37](承德市水源涵养功能区保护条例.lean#L28) · [第 38 条 · 罚款区间](条文补录001.lean#L972) · [第 39 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 40 条 · 可选行为逐份记录核对](条文补录9101.lean#L48) · [第 41 条 · 何时开始施行](条文补录001.lean#L985) |
| [承德市爱国卫生条例](原文/承德市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [7](承德市爱国卫生条例.lean#L11) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L57) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 11 条 · 分项义务](条文补录301.lean#L374) · [第 12 条 · 分项义务](条文补录301.lean#L397) · [第 13 条 · 并列四项任务](条文补录1101.lean#L299) · [第 14 条 · 推进职责核对](条文补录2801.lean#L247) · [第 15 条 · 加强工作](条文补录1701.lean#L142) · [第 16 条 · 层级履行核对](条文补录4701.lean#L193) · [第 17 条 · 并列义务](条文补录401.lean#L184) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 20 条 · 会同办理](条文补录1201.lean#L286) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L208) · [24](承德市爱国卫生条例.lean#L32) · [第 25 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 26 条 · 罚款区间](数值规则.lean#L186) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 28 条 · 法律法规转致](条文补录1001.lean#L234) · [第 29 条 · 何时开始施行](条文补录001.lean#L998) |
| [承德市社会信用促进条例](原文/承德市社会信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L420) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L56) · [第 4 条 · 并列原则核对](条文补录1401.lean#L195) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L319) · [第 8 条 · 义务](行为规范001.lean#L323) · [第 9 条 · 义务](行为规范001.lean#L327) · [第 10 条 · 义务与禁止](条文补录601.lean#L118) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 13 条 · 义务](行为规范001.lean#L331) · [第 14 条 · 义务](行为规范001.lean#L335) · [第 15 条 · 规定要求核对](条文补录1401.lean#L208) · [第 16 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L69) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 及时办理](条文补录1201.lean#L312) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 21 条 · 并列两项任务](条文补录1101.lean#L312) · [第 22 条 · 义务](行为规范001.lean#L339) · [23](承德市社会信用促进条例.lean#L61) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 清单许可适用](条文补录2001.lean#L69) · [第 26 条 · 鼓励事项](条文补录1501.lean#L250) · [第 27 条 · 义务](行为规范001.lean#L343) · [第 28 条 · 会同办理](条文补录1201.lean#L325) · [29](承德市社会信用促进条例.lean#L11) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L131) · [31](承德市社会信用促进条例.lean#L34) · [第 32 条 · 分项禁止](条文补录301.lean#L436) · [第 33 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 34 条 · 罚款区间](数值规则.lean#L199) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 37 条 · 何时开始施行](条文补录001.lean#L1011) |
| [承德市节约用水条例](原文/承德市节约用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L455) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 组织开展职责核对](条文补录2801.lean#L260) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L153) · [9](承德市节约用水条例.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L208) · [第 11 条 · 层级履行核对](条文补录4701.lean#L223) · [第 12 条 · 期限余量](数值规则.lean#L215) · [第 13 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 16 条 · 加强工作](条文补录1701.lean#L155) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 18 条 · 义务](行为规范001.lean#L350) · [第 19 条 · 两项禁止](条文补录601.lean#L144) · [第 20 条 · 义务](行为规范001.lean#L354) · [第 21 条 · 层级履行核对](条文补录4701.lean#L238) · [第 22 条 · 并列两项任务](条文补录1101.lean#L325) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 25 条 · 会同办理](条文补录1201.lean#L338) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 27 条 · 罚款区间](条文补录001.lean#L1024) · [第 28 条 · 罚款区间](条文补录001.lean#L1037) · [29](承德市节约用水条例.lean#L26) · [第 30 条 · 责任转致核对](条文补录3301.lean#L68) · [第 31 条 · 何时开始施行](条文补录001.lean#L1053) |
| [承德市野外用火管理规定](原文/承德市野外用火管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad) | 22 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L71) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 4 条 · 各级职责](条文补录701.lean#L261) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [6](承德市野外用火管理规定.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L361) · [第 8 条 · 义务](行为规范001.lean#L365) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 义务](行为规范001.lean#L369) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 义务](行为规范001.lean#L373) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L285) · [19](承德市野外用火管理规定.lean#L34) · [第 20 条 · 罚款区间](数值规则.lean#L232) · [第 21 条 · 法律法规转致](条文补录1001.lean#L273) · [第 22 条 · 何时开始施行](条文补录001.lean#L1066) |
| [承德市非物质文化遗产保护与利用条例](原文/承德市非物质文化遗产保护与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [2](承德市非物质文化遗产保护与利用条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 支持事项](条文补录1501.lean#L264) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 7 条 · 并列两项任务](条文补录1101.lean#L338) · [第 8 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 分项义务](条文补录301.lean#L472) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [11](承德市非物质文化遗产保护与利用条例.lean#L39) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L101) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 并列两项任务](条文补录1101.lean#L351) · [第 15 条 · 会同办理](条文补录1201.lean#L351) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 17 条 · 义务](行为规范001.lean#L380) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 19 条 · 分项义务](条文补录301.lean#L492) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 21 条 · 县级以上职责](条文补录701.lean#L287) · [第 22 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 23 条 · 何时开始施行](条文补录001.lean#L1079) |
| [承德市滦河潮河保护条例](原文/承德市滦河潮河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0522fa110c04) | 待核 | [原文第 28 行](原文/承德市滦河潮河保护条例.md?plain=1#L28) · [节选 · 适用范围](条文节选.lean#L8) |

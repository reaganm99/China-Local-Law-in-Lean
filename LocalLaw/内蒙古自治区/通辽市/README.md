# 通辽市地方性法规

[返回内蒙古自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 20 件**　共归档 20 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 522 / 522 个可计条号，其中 502 条涉及具体规则，另有 20 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [通辽市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612)

按索引 2024-06-06 公布版本，2024-06-06 施行。

> 第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](通辽市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [通辽市住宅小区公共休闲场地用电安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52)

索引公布日 2026-08-06，施行日 2026-09-01。

> 第六条　供电企业履行提供住宅小区供配电方案和技术指导，以供用电合同为依托明确住宅小区公共休闲场地用电设施的产权分界点及运行安全责任，配合建设单位完成用电设施的报装、接电工作，参与用电设施的竣工验收，对产权范围内供用电衔接、计量装置安装、线路敷设等环节进行核验，参与用电安全事故的调查处理，提供技术鉴定意见和相关资料等职责。

[第 6 条 · 供用电合同所依托明确的事项 · 查看 Lean 形式化](通辽市住宅小区公共休闲场地用电安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供用电合同所依托明确的事项。产权分界点和运行安全责任均需明确 -/
def contractClarifiesBoth (boundarySpecified responsibilitySpecified : Bool) : Bool :=
  boundarySpecified && responsibilitySpecified

theorem boundaryAloneIsInsufficient :
    contractClarifiesBoth true false = false := by
  rfl

example : contractClarifiesBoth true true = true := by decide
example : contractClarifiesBoth false true = false := by decide
```

</details>

### [通辽市农用地膜污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第七条　禁止生产、销售、使用厚度小于0.01毫米且耐候期小于180天，或者其他指标、参数不符合国家标准的农用地膜。

[第 7 条 · 厚度、耐候期与其他国家标准指标 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 厚度、耐候期与其他国家标准指标。厚度按微米计，0.01毫米等于10微米；厚度和耐候期均低于界限，或其他指标不合国家标准时，禁止生产、销售和使用。其他指标的合规情况由外部给定。 -/
def filmBanned (thicknessMicrons weatherDays : Nat) (otherStandardsMet : Bool) : Bool :=
  (decide (thicknessMicrons < 10) && decide (weatherDays < 180)) || !otherStandardsMet

theorem bothThresholdsTriggerBan (t d : Nat) (ht : t < 10) (hd : d < 180) :
    filmBanned t d true = true := by
  simp [filmBanned, ht, hd]

example : filmBanned 9 179 true = true := by decide
example : filmBanned 10 179 true = false := by decide
example : filmBanned 10 180 false = true := by decide
```

</details>

> 第八条　农用地膜生产者、销售者应当依法回收废旧农用地膜。
> 农用地膜使用者应当保护和保养耕地，在当年秋季或者第二年春播前回收废旧农用地膜，并及时交售至回收网点或者回收企业，不得随意弃置、掩埋、焚烧或者利用机械设备翻埋于土壤中。
> 回收企业应当将回收的废旧农用地膜全部资源化利用。

[第 8 条 · 使用者回收时点与交售要求 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 使用者回收时点与交售要求。使用者在当年秋季或者次年春播前回收，并及时交售至回收网点或回收企业。按个案给定时点和交售事实。 -/
def userCollectionCompliant (thatAutumn beforeNextSowing timely toOutlet toRecycler : Bool) : Bool :=
  (thatAutumn || beforeNextSowing) && timely && (toOutlet || toRecycler)

theorem lateCollectionFails (toRecycler : Bool) :
    userCollectionCompliant false false true true toRecycler = false := by
  rfl

example : userCollectionCompliant false true true false true = true := by decide
example : userCollectionCompliant true false true false false = false := by decide
```

</details>

> 第九条　农用地膜生产者、销售者，农业生产企业、农民专业合作社等使用者，回收网点和回收企业应当建立相应台账，台账至少保存三年。
> 回收网点和回收企业不得伪造台账、虚报数量或者套取财政补贴资金。

[第 9 条 · 台账建立和保存期限 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 台账建立和保存期限。生产者、销售者、条文列举的使用者、回收网点和回收企业应建立相应台账并保存至少三年。以已保存满的年数输入期限。 -/
def ledgerBreach (coveredActor createdLedger : Bool) (fullYearsRetained : Nat) : Bool :=
  coveredActor && !(createdLedger && decide (3 ≤ fullYearsRetained))

theorem threeYearsSatisfiesRecordDuty :
    ledgerBreach true true 3 = false := by decide

example : ledgerBreach true true 2 = true := by decide
example : ledgerBreach true false 3 = true := by decide
example : ledgerBreach true true 3 = false := by decide
```

</details>

> 第十三条　违反本条例第七条规定，在农业生产过程中使用不符合标准农用地膜的，由市、旗县级人民政府农牧主管部门责令限期改正；逾期未改正的，不得享受农用地膜相关优惠政策。

[第 13 条 · 不符合标准的地膜与相关优惠政策 · 查看 Lean 形式化](通辽市农用地膜污染防治条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 不符合标准的地膜与相关优惠政策。农业生产过程使用违反第七条的地膜并经责令限期改正，逾期未改正的，不得享受相关优惠政策。以个案事实给定限期及改正状态。 -/
def excludedFromFilmPreferences (usedInAgriculture violatesArt7 ordered overdueUncorrected : Bool) : Bool :=
  usedInAgriculture && violatesArt7 && ordered && overdueUncorrected

theorem timelyCorrectionAvoidsPolicyExclusion (used violates : Bool) :
    excludedFromFilmPreferences used violates true false = false := by
  simp [excludedFromFilmPreferences]

example : excludedFromFilmPreferences true true true true = true := by decide
example : excludedFromFilmPreferences false true true true = false := by decide
```

</details>

### [通辽市城市供水条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第十一条　老旧住宅小区二次供水设施、供水管网以及户表工程的改造，由市、旗县级人民政府组织住房和城乡建设主管部门和其他相关部门划定改造范围、编制改造计划、明确资金筹措方式和来源并逐步组织实施。改造完成并经验收合格的，由物业服务人、业主委员会或者其他代表业主的组织与城市供水单位签订移交管理协议，城市供水单位负责运行、维护和管理。

[第 11 条 · 老旧住宅小区改造项目的管理移交 · 查看 Lean 形式化](通辽市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 老旧住宅小区改造项目的管理移交。相关改造项目完成并经验收合格后，由物业服务人、业主委员会或者其他代表业主的组织与城市供水单位签订移交管理协议。 -/
inductive OwnersRepresentative where
  | propertyServiceProvider | ownersCommittee | otherRepresentativeOrganization

def handoverAgreementDue (complete passedAcceptance : Bool) :
    Option OwnersRepresentative → Bool
  | some _ => complete && passedAcceptance
  | none => false

theorem completionAloneDoesNotTriggerHandover (representative : OwnersRepresentative) :
    handoverAgreementDue true false (some representative) = false := rfl

example : handoverAgreementDue true true (some .ownersCommittee) = true := rfl
example : handoverAgreementDue false true (some .propertyServiceProvider) = false := rfl
example : handoverAgreementDue true true none = false := rfl
```

</details>

> 第二十一条　除对水质水量有特殊要求的用户使用自备井，应当经有管理权限的水行政主管部门批准外，禁止新建自备井。未经批准的和公共供水管网覆盖范围内的自备井，应当由旗县级人民政府有计划地关闭。

[第 21 条 · 自备井新建禁令的例外 · 查看 Lean 形式化](通辽市城市供水条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自备井新建禁令的例外。对水质水量有特殊要求的用户须取得有管理权限的水行政主管部门批准，方可适用新建自备井禁令的例外。 -/
def withinNewWellException (specialWaterRequirements competentApproval : Bool) : Bool :=
  specialWaterRequirements && competentApproval

theorem newWellExceptionNeedsApproval (specialWaterRequirements competentApproval : Bool) :
    withinNewWellException specialWaterRequirements competentApproval = true ↔
      specialWaterRequirements = true ∧ competentApproval = true := by
  simp [withinNewWellException]

example : withinNewWellException true true = true := rfl
example : withinNewWellException true false = false := rfl
example : withinNewWellException false true = false := rfl
```

</details>

### [通辽市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3)

索引公布日 2025-08-07，施行日 2025-08-07。

> 第四十三条　运输建筑垃圾的车辆应当安装和使用行驶记录仪、装卸记录仪，有密闭运输机械装置或者密闭苫盖装置，在指定的地点装载和消纳建筑垃圾，并按照规定的路线、时间行驶。
> 建筑施工企业运输建筑垃圾应当使用符合本条第一款规定条件的专用运输车辆。

[第 43 条 · 车辆运输建筑垃圾 · 查看 Lean 形式化](通辽市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆运输建筑垃圾。车辆应安装并使用两种记录仪，配备任一种密闭装置，在指定地点装载和消纳，并遵守路线和时间；建筑施工企业还应使用专用运输车辆 -/
structure WasteTransport where
  usesInstalledTravelRecorder : Bool
  usesInstalledLoadingRecorder : Bool
  hasSealedMechanism : Bool
  hasSealedCover : Bool
  loadsAtDesignatedSite : Bool
  disposesAtDesignatedSite : Bool
  followsRoute : Bool
  followsTime : Bool

def wasteVehicleMeetsRequirements (trip : WasteTransport) : Bool :=
  trip.usesInstalledTravelRecorder && trip.usesInstalledLoadingRecorder &&
    (trip.hasSealedMechanism || trip.hasSealedCover) &&
    trip.loadsAtDesignatedSite && trip.disposesAtDesignatedSite &&
    trip.followsRoute && trip.followsTime

def constructionEnterpriseMeetsTransportRule (trip : WasteTransport) (dedicated : Bool) : Bool :=
  dedicated && wasteVehicleMeetsRequirements trip

theorem constructionEnterpriseNeedsDedicatedVehicle (trip : WasteTransport) :
    constructionEnterpriseMeetsTransportRule trip false = false := by rfl

example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, false, true, true, true, true, true⟩ true = true := by decide
example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, false, false, true, true, true, true⟩ true = false := by decide
example : constructionEnterpriseMeetsTransportRule
    ⟨true, true, true, false, true, true, true, true⟩ false = false := by decide
```

</details>

### [通辽市城市排水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三十二条　市、旗县级人民政府排水主管部门应当在汛期前对公共排水设施进行全面检查，发现问题的，责成有关单位限期处理；加强对涵洞、隧道、老旧小区、地下空间等易涝区域的巡查，配备必要的强制排水设施和装备。

[第 32 条 · 汛期前检查发现问题 · 查看 Lean 形式化](通辽市城市排水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汛期前检查发现问题。主管部门在汛期前全面检查公共排水设施，发现问题时责成有关单位限期处理 -/
def mustDirectTimelyRemedy (preFloodPublicInspection problemFound : Bool) : Bool :=
  preFloodPublicInspection && problemFound

theorem inspection_finding_requires_deadline (problemFound : Bool) :
    mustDirectTimelyRemedy true problemFound = problemFound := by
  cases problemFound <;> rfl

example : mustDirectTimelyRemedy true true = true := by decide
example : mustDirectTimelyRemedy true false = false := by decide
```

</details>

> 第四十一条　本条例下列用语的含义：
> （一）排水设施，是指雨污水管网、泵站、污水处理及其附属设施等。分为公共排水设施和自用排水设施，公共排水设施是指提供公共服务的排水设施，自用排水设施是指供本区域特定单位或者个体经营者专用的排水设施。
> （二）排水户，是指工业、建筑、餐饮、医疗等排放产业废水、生活污水活动的单位、个体工商户。
> （三）初期雨水，是指单场降雨初期产生的一定厚度的降雨径流，通常存在初期冲刷效应、污染物浓度较高等特点。

[第 41 条 · 第二项排水户 · 查看 Lean 形式化](通辽市城市排水条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项排水户。排放产业废水或者生活污水的单位或个体工商户属于排水户 -/
def isDrainageUser (unit individualBusiness industrialWastewater domesticSewage : Bool) :
    Bool :=
  (unit || individualBusiness) && (industrialWastewater || domesticSewage)

theorem either_discharge_qualifies (individualBusiness industrialWastewater domesticSewage : Bool) :
    isDrainageUser true individualBusiness industrialWastewater domesticSewage =
      (industrialWastewater || domesticSewage) := by
  rfl

example : isDrainageUser false true false true = true := by decide
example : isDrainageUser true false false false = false := by decide
example : isDrainageUser false false true false = false := by decide
```

</details>

### [通辽市城市行道树管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7)

索引公布日 2026-04-03，施行日 2026-05-01。

> 第七条　选择行道树树种，应当符合下列规定：
> （一）适应本地区自然条件、气候特征，抗风性、抗病性、抗旱性、抗污染性强且遮荫效果良好；
> （二）优先选用经济合理、耐寒耐盐碱耐修剪、生命周期长的乡土树种；
> （三）适当选用经过长期驯化、观赏价值高且表现良好的外来树种；
> （四）避免选用易致人体过敏的树种。

[第 7 条 · 树种选择第一项性状要求 · 查看 Lean 形式化](通辽市城市行道树管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 树种选择第一项性状要求。须适应本地自然条件、气候，并有抗风、抗病、抗旱、抗污染及良好遮荫性状 -/
def baseTreeTraits (localNature localClimate wind disease drought pollution shade : Bool) : Bool :=
  localNature && localClimate && wind && disease && drought && pollution && shade

theorem poorShadeFails (localNature localClimate wind disease drought pollution : Bool) :
    baseTreeTraits localNature localClimate wind disease drought pollution false = false := by
  simp [baseTreeTraits]

example : baseTreeTraits true true true true true true true = true := by decide
example : baseTreeTraits true true true true false true true = false := by decide
```

</details>

> 第十八条　违反本条例规定的行为，国务院《城市绿化条例》、《内蒙古自治区城镇绿化条例》等有关法律、法规已经作出具体处罚规定的，从其规定。
> 违反本条例规定的行为，由市、旗县级人民政府负责城市绿化监督管理工作的部门实施处罚。

[第 18 条 · 处罚规范选择及实施机关 · 查看 Lean 形式化](通辽市城市行道树管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规范选择及实施机关。有其他法律法规已设具体处罚的从其规定，同时记录市级或旗县级城市绿化监管部门的实施资格 -/
inductive AdministrativeLevel where
  | city | bannerCounty | other
  deriving DecidableEq

inductive PenaltyReferral where
  | followExistingProvision | noExternalReferral
  deriving DecidableEq

def penaltyHandling (level : AdministrativeLevel)
    (urbanGreeningSupervisor existingSpecificPenalty : Bool) : Option PenaltyReferral :=
  if urbanGreeningSupervisor && decide (level = .city ∨ level = .bannerCounty) then
    some (if existingSpecificPenalty then .followExistingProvision else .noExternalReferral)
  else none

theorem cityDepartmentFollowsExternalPenalty :
    penaltyHandling .city true true = some .followExistingProvision := by decide

example : penaltyHandling .bannerCounty true false = some .noExternalReferral := by decide
example : penaltyHandling .city false true = none := by decide
```

</details>

### [通辽市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第十条　露天煤矿煤层灭火、防火，在采矿权有效期内的，由开采企业负责，不在采矿权有效期或者无开采企业的，由旗县级人民政府负责。

[第 10 条 · 露天煤矿煤层灭火与防火 · 查看 Lean 形式化](通辽市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 露天煤矿煤层灭火与防火。采矿权有效且有开采企业的由企业负责，其余情形由旗县级人民政府负责 -/
inductive FireDuty where
  | enterprise
  | countyGovernment
  deriving DecidableEq

def fireDuty (miningRightValid hasOperator : Bool) : FireDuty :=
  if miningRightValid && hasOperator then .enterprise else .countyGovernment

theorem countyResponsibility (valid operator : Bool) :
    fireDuty valid operator = .countyGovernment ↔ valid = false ∨ operator = false := by
  cases valid <;> cases operator <;> decide

example : fireDuty true false = .countyGovernment := by decide
example : fireDuty true true = .enterprise := by decide
```

</details>

> 第十一条　禁止单位和个人从事下列影响大气环境质量的活动：
> （一）侵占、损毁或者擅自移动、改变污染监测设施设备，指使干扰、破坏生态环境监测设施、设备或者篡改、人为操纵影响监测数据；
> （二）在人口集中地区从事露天喷漆、喷涂、喷砂、制作玻璃钢以及其他散发有毒有害气体的作业；
> （三）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
> （四）餐饮服务经营者和单位食堂等采取排入住宅小区、绿化带、雨污管道或者暗管、地沟等方式排放餐饮油烟；
> （五）在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质，在人口集中地区、机场周围、交通干线附近以及国家和自治区划定的其他区域和规定的时段露天焚烧秸秆、杂草、落叶、树枝等产生烟尘污染的物质；
> （六）法律、法规规定的其他禁止从事的活动。

[第 11 条 · 第三项 · 查看 Lean 形式化](通辽市大气污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项。在列举场所，新建、改建或扩建产生油烟、异味或废气的餐饮服务项目属于禁止活动 -/
inductive FoodProjectLocation where
  | residential
  | mixedWithoutDedicatedFlue
  | mixedCommercialAdjacentToResidence
  | other

def listedFoodProjectLocation : FoodProjectLocation → Bool
  | .other => false
  | _ => true

def prohibitedFoodProject (location : FoodProjectLocation)
    (newAlteredOrExpanded fumes odors exhaust : Bool) : Bool :=
  listedFoodProjectLocation location && newAlteredOrExpanded && (fumes || odors || exhaust)

theorem foodProjectEmissions (location : FoodProjectLocation)
    (fumes odors exhaust : Bool) (listed : listedFoodProjectLocation location = true) :
    prohibitedFoodProject location true fumes odors exhaust = true ↔
      fumes = true ∨ odors = true ∨ exhaust = true := by
  unfold prohibitedFoodProject
  rw [listed]
  cases fumes <;> cases odors <;> cases exhaust <;> decide

example : prohibitedFoodProject .mixedWithoutDedicatedFlue true false true false = true := by decide
example : prohibitedFoodProject .other true true true true = false := by decide
example : prohibitedFoodProject .residential false true false false = false := by decide
```

</details>

> 第二十一条　在实行城市化管理的区域和城乡接合部推行以集中供热为主，因地制宜实施煤改气、煤改电或者其他分散式取暖为辅的清洁取暖工程。
> 在农村牧区有序推进煤改电、煤改气、集中供热等清洁取暖工程。

[第 21 条 · 城乡清洁取暖推进范围 · 查看 Lean 形式化](通辽市大气污染防治条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡清洁取暖推进范围。城市化区域及城乡接合部以集中供热为主，农村牧区有序推进条列清洁取暖工程 -/
def cleanHeatingRegionalPolicy (urbanizedArea urbanRuralFringe prioritizesCentralHeating ruralOrPastoral eligibleCleanHeatingProject : Bool) : Bool :=
  ((urbanizedArea || urbanRuralFringe) && prioritizesCentralHeating) || (ruralOrPastoral && eligibleCleanHeatingProject)

theorem cleanHeatingRegionalPolicyBoundary :
    cleanHeatingRegionalPolicy true true true true true = true ∧ cleanHeatingRegionalPolicy true true false true false = false := by decide

example : cleanHeatingRegionalPolicy true true true true true = true := by decide
example : cleanHeatingRegionalPolicy true true false true false = false := by decide
```

</details>

### [通辽市政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3)

索引公布日 2024-08-01，施行日 2024-09-01。

> 第八条　诉求人可以通过语音、文字、图片、视频等形式向热线提出诉求并有权了解诉求办理情况。
> 诉求人提出诉求不受非法干预、压制和打击报复，涉及的个人信息、个人隐私、商业秘密等依法受到保护。
> 诉求人对热线工作人员的服务态度、工作效率和工作作风等，有权如实进行评价、投诉和举报。

[第 8 条 · 热线工作人员服务评价 · 查看 Lean 形式化](通辽市政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作人员服务评价。诉求人有权就热线工作人员的服务态度、工作效率和工作作风如实进行评价、投诉和举报。 -/
inductive FeedbackTopic
  | serviceAttitude | efficiency | workingStyle | other
  deriving DecidableEq

def ListedFeedbackTopic : FeedbackTopic → Bool
  | .serviceAttitude | .efficiency | .workingStyle => true
  | .other => false

def ListedStaffFeedbackProtected
    (isRequester truthful : Bool) (topic : FeedbackTopic) : Prop :=
  isRequester = true ∧ truthful = true ∧ ListedFeedbackTopic topic = true

theorem truthfulFeedbackOnListedTopic {requester truthful : Bool} {topic : FeedbackTopic}
    (hr : requester = true) (ht : truthful = true)
    (listed : ListedFeedbackTopic topic = true) :
    ListedStaffFeedbackProtected requester truthful topic :=
  ⟨hr, ht, listed⟩

example : ListedStaffFeedbackProtected true true .efficiency := by
  unfold ListedStaffFeedbackProtected
  decide
example : ¬ ListedStaffFeedbackProtected true false .workingStyle := by
  unfold ListedStaffFeedbackProtected
  decide
```

</details>

> 第十条　热线受理本市行政管辖范围内的政务服务、经济调节、市场监管、社会管理、公共服务、生态环境保护等领域的各类非紧急诉求。

[第 10 条 · 热线受理范围 · 查看 Lean 形式化](通辽市政务服务便民热线条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线受理范围。属于本市行政管辖且属于相关政务领域的非紧急诉求纳入受理范围。条文领域列举为开放式。 -/
inductive HotlineField where
  | governmentServices | economicRegulation | marketOversight | socialAdministration
  | publicServices | environmentalProtection | other (withinScope : Bool)

def hotlineFieldCovered : HotlineField → Bool
  | .other withinScope => withinScope
  | _ => true

def hotlineAccepts (localJurisdiction urgent : Bool) (field : HotlineField) : Bool :=
  localJurisdiction && !urgent && hotlineFieldCovered field

theorem localNonEmergencyEnvironmentalRequestQualifies :
    hotlineAccepts true false .environmentalProtection = true := rfl

example : hotlineAccepts true true .publicServices = false := by decide
example : hotlineAccepts false false .marketOversight = false := by decide
example : hotlineAccepts true false (.other true) = true := by decide
```

</details>

> 第十一条　下列事项热线不予受理，热线工作机构应当向诉求人做好合理引导和解释：
> （一）不属于本市行政管辖范围的；
> （二）已经或者依法应当通过诉讼、仲裁、纪检监察、行政复议、政府信息公开等程序解决的；
> （三）已经进入信访渠道的；
> （四）涉及国家秘密、商业秘密、个人隐私的；
> （五）违背公序良俗的；
> （六）正在办理过程中或者已经办理完毕的诉求，同一诉求人无新情况、新理由重复提出相同诉求的；
> （七）其他违反法律、法规和规章规定的事项。

[第 11 条 · 同一诉求人重复诉求的不受理及引导解释 · 查看 Lean 形式化](通辽市政务服务便民热线条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同一诉求人重复诉求的不受理及引导解释。正在办理或已经办理完毕的相同诉求，同一诉求人无新情况和新理由重复提出时，热线不予受理，热线工作机构应当合理引导和解释。 -/
def RepeatRequestGuidanceRequired
    (pending resolved sameRequester sameRequest newCircumstances newReason : Bool) : Prop :=
  (pending = true ∨ resolved = true) ∧ sameRequester = true ∧
    sameRequest = true ∧ newCircumstances = false ∧ newReason = false

theorem repeatWithNewReasonOutsideThisGround
    {pending resolved sameRequester sameRequest newCircumstances : Bool} :
    ¬ RepeatRequestGuidanceRequired pending resolved sameRequester sameRequest
      newCircumstances true := by
  intro excluded
  exact Bool.noConfusion excluded.2.2.2.2

example : RepeatRequestGuidanceRequired false true true true false false := by
  unfold RepeatRequestGuidanceRequired
  decide
example : ¬ RepeatRequestGuidanceRequired true false true true false true := by
  unfold RepeatRequestGuidanceRequired
  decide
```

</details>

### [通辽市早夜市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5)

索引公布日 2025-12-05，施行日 2025-12-31。

> 第六条　市、旗县级人民政府城市管理综合行政执法部门牵头开展早夜市行政执法，负责对早夜市及周边的环境卫生、经营秩序等进行监督管理。
> 公安机关负责对早夜市及其周边治安秩序、道路交通秩序进行监督管理，在早夜市周边合理施划限时停车泊位，在早夜市起止点设置限时停放车辆交通标志。
> 市场监督管理部门负责对早夜市食品安全、交易秩序、经营范围等进行监督管理。
> 消防救援机构负责对早夜市消防安全进行综合监督管理，指导镇人民政府、街道办事处对辖区内早夜市开展消防安全检查和宣传教育。
> 农牧部门负责对早夜市动物产品经营、加工等活动中的动物防疫实施监督管理。
> 卫生健康部门负责做好早夜市突发公共卫生事件处置等工作。
> 发展改革、财政、住房和城乡建设、生态环境、应急管理、文化和旅游、民政、人力资源和社会保障、司法行政、网信等部门根据各自职责，依法做好相关工作。

[第 6 条 · 早夜市综合执法牵头 · 查看 Lean 形式化](通辽市早夜市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 早夜市综合执法牵头。市、旗县级政府的城市管理综合行政执法部门牵头开展早夜市行政执法 -/
inductive MarketGovernmentLevel where
  | city | bannerCounty | town

def leadsMarketEnforcement (level : MarketGovernmentLevel)
    (urbanManagementEnforcement : Bool) : Bool :=
  match level with
  | .city | .bannerCounty => urbanManagementEnforcement
  | .town => false

theorem marketEnforcementLeadLevels (level : MarketGovernmentLevel) (urban : Bool) :
    leadsMarketEnforcement level urban = true ↔
      (level = .city ∨ level = .bannerCounty) ∧ urban = true := by
  cases level <;> simp [leadsMarketEnforcement]

example : leadsMarketEnforcement .bannerCounty true = true := rfl
example : leadsMarketEnforcement .town true = false := rfl
```

</details>

> 第十条　违反本条例规定的行为，依照有关法律、法规的规定予以处罚。

[第 10 条 · 违规行为的处罚依据 · 查看 Lean 形式化](通辽市早夜市管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规行为的处罚依据。违规行为按照有关法律、法规的规定予以处罚 -/
def marketPenaltyConditions (ordinanceViolation applicablePenaltyProvision : Bool) : Bool :=
  ordinanceViolation && applicablePenaltyProvision

theorem marketPenaltyNeedsExternalProvision (violation : Bool) :
    marketPenaltyConditions violation false = false := by
  simp [marketPenaltyConditions]

example : marketPenaltyConditions true true = true := rfl
example : marketPenaltyConditions true false = false := rfl
```

</details>

### [通辽市极端天气应对条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0)

索引公布日 2022-09-30，施行日 2022-11-01。

> 第四条　市、旗县级人民政府统一领导本行政区域内极端天气应对工作，将极端天气应对纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算。

[第 4 条 · 市和旗县级政府的规划及预算职责 · 查看 Lean 形式化](通辽市极端天气应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和旗县级政府的规划及预算职责。市、旗县级政府统一领导本行政区域内极端天气应对，将应对纳入本级发展规划，并将所需经费纳入本级财政预算。 -/
def fulfillsLeadershipPlanningBudget
    (localLeadership ownLevelPlanning ownLevelBudget : Bool) : Bool :=
  localLeadership && ownLevelPlanning && ownLevelBudget

theorem leadershipPlanningAndBudget (localLeadership ownLevelPlanning ownLevelBudget : Bool)
    (fulfilled : fulfillsLeadershipPlanningBudget localLeadership ownLevelPlanning ownLevelBudget = true) :
    localLeadership = true ∧ ownLevelPlanning = true ∧ ownLevelBudget = true := by
  simpa [fulfillsLeadershipPlanningBudget, and_assoc] using fulfilled

example : fulfillsLeadershipPlanningBudget true true true = true := rfl
example : fulfillsLeadershipPlanningBudget true true false = false := rfl
example : fulfillsLeadershipPlanningBudget true false true = false := rfl
```

</details>

> 第六条　苏木乡镇人民政府、街道办事处负责极端天气先期处置、基层动员、抗灾自救、灾情调查等应对工作，健全极端天气应对网格机制，明确极端天气应对机构和人员，协助专业应急救援队伍开展救援。

[第 6 条 · 基层网格机制和机构人员职责 · 查看 Lean 形式化](通辽市极端天气应对条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层网格机制和机构人员职责。苏木乡镇人民政府、街道办事处应健全极端天气应对网格机制，并明确极端天气应对机构和人员。 -/
def fulfillsGridOrganization (gridMechanism assignedOffice assignedPersonnel : Bool) : Bool :=
  gridMechanism && assignedOffice && assignedPersonnel

theorem gridAndOfficeStillRequirePersonnel (assignedPersonnel : Bool) :
    fulfillsGridOrganization true true assignedPersonnel = assignedPersonnel := rfl

example : fulfillsGridOrganization true true true = true := rfl
example : fulfillsGridOrganization true true false = false := rfl
example : fulfillsGridOrganization true false true = false := rfl
```

</details>

> 第十八条　极端天气灾害发生后，市、旗县级人民政府可以采取下列应急处置措施：
> （一）组织营救受灾人员，启用应急避难场所，转移安置受灾群众，打通抢险救灾通道，实施医疗救护、卫生防疫、生态环境保护以及其他保障措施；
> （二）保障食品、饮用水、衣物、帐篷、燃料等基本生活必需品的供应；
> （三）标明危险区域，封锁危险场所，划定警戒区，实行交通运输管制以及其他控制措施；
> （四）组织修建抢险救灾临时工程，清除影响抢险救灾的障碍物；
> （五）组织抢修道路、通信、供电、供水、排水、供气、供热等基础设施；
> （六）强排低洼地段、地下设施、雨水管网的积水；
> （七）组织社会力量参与清除冰雪等抢险救灾活动；
> （八）依法征用组织、个人的车辆、器材或者其他物资；
> （九）依法从严惩处囤积居奇、哄抬物价、制假售假等扰乱市场秩序的行为，稳定市场价格，维护市场秩序；
> （十）依法从严惩处哄抢财物、干扰破坏应急处置工作等扰乱社会秩序的行为，维护社会治安；
> （十一）其他应急处置措施。

[第 18 条 · 灾害后法定征用主体及权限 · 查看 Lean 形式化](通辽市极端天气应对条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾害后法定征用主体及权限。极端天气灾害发生后，市或旗县政府可以依法征用组织个人的车辆器材或其他物资 -/
def extremeWeatherEmergencyRequisition (extremeWeatherDisasterOccurred municipalOrBannerCountyGovernment listedRequisitionProperty statutoryAuthority : Bool) : Bool :=
  extremeWeatherDisasterOccurred && municipalOrBannerCountyGovernment && listedRequisitionProperty && statutoryAuthority

theorem extremeWeatherEmergencyRequisitionBoundary :
    extremeWeatherEmergencyRequisition true true true true = true ∧ extremeWeatherEmergencyRequisition true true true false = false := by decide

example : extremeWeatherEmergencyRequisition true true true true = true := by decide
example : extremeWeatherEmergencyRequisition true true true false = false := by decide
```

</details>

### [通辽市校外托管机构管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138)

索引公布日 2025-10-11，施行日 2025-10-31。

> 第五条　负有校外托管机构监督管理职责的部门和机构，依照下列规定履行职责：
> （一）市场监督管理部门负责营利性校外托管机构的市场主体登记，对食品安全以及职责范围内的事项进行监督管理；
> （二）民政部门负责非营利性校外托管机构的民办非企业单位登记以及职责范围内的监督管理；
> （三）行政审批部门负责相对集中行政许可权地区营利性校外托管机构的市场主体登记和非营利性校外托管机构的民办非企业单位登记；
> （四）教育行政部门负责督促学校及时掌握学生参加校外托管机构的情况，定期收集汇总后通报本级人民政府负有校外托管机构监督管理职责的其他部门和机构；
> （五）公安机关负责校外托管机构及其周边区域的治安、道路交通秩序，监督、指导校外托管机构开展安全技术防范和内部治安保卫工作，为校外托管机构从业人员查询违法犯罪记录信息提供服务；公安派出所按照国家有关规定，开展日常消防监督检查和消防宣传教育；
> （六）住房和城乡建设部门负责校外托管机构建筑工程施工质量安全、消防设计审查验收及验收备案的监督管理，督促指导燃气经营企业对校外托管机构燃气设施进行安全检查；
> （七）消防救援机构负责校外托管机构的消防安全综合监督管理，指导苏木乡镇人民政府、街道办事处对辖区内校外托管机构开展消防安全检查和消防宣传教育；
> （八）卫生健康部门负责校外托管机构的饮用水卫生、传染病防控等的监督管理，为从业人员提供健康检查服务；
> （九）其他相关部门按照各自职责做好校外托管机构的监督管理工作。

[第 5 条 · 第一至三项登记职责 · 查看 Lean 形式化](通辽市校外托管机构管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至三项登记职责。相对集中行政许可权地区由行政审批部门办理登记，其他地区依营利性质区分市场监督管理与民政部门 -/
inductive RegistrationAuthority where
  | marketRegulation | civilAffairs | administrativeApproval
  deriving DecidableEq

def registrationAuthority (centralized forProfit : Bool) : RegistrationAuthority :=
  if centralized then .administrativeApproval
  else if forProfit then .marketRegulation
  else .civilAffairs

theorem registrationAuthority_isApproval_iff (centralized forProfit : Bool) :
    registrationAuthority centralized forProfit = .administrativeApproval ↔
      centralized = true := by
  cases centralized <;> cases forProfit <;> decide

example : registrationAuthority true false = .administrativeApproval := by decide
example : registrationAuthority false true ≠ .administrativeApproval := by decide
example : registrationAuthority false false = .civilAffairs := by decide
```

</details>

> 第二十一条　未经登记从事校外托管服务或者在登记时提供虚假材料的，由市场监督管理或者民政部门依法予以查处。
> 校外托管机构在托管活动中违反食品安全、建筑、消防等法律、法规和规章规定的，由市场监督管理、住房和城乡建设等部门和消防救援机构依法查处，涉及多部门和机构职责的，依法联合查处。

[第 21 条 · 第一款登记违法查处 · 查看 Lean 形式化](通辽市校外托管机构管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款登记违法查处。未经登记提供托管服务或者在登记时提供虚假材料，触发市场监督管理或民政部门查处 -/
def registrationEnforcement (providesService registered falseFiling : Bool) : Bool :=
  (providesService && !registered) || falseFiling

theorem registrationEnforcement_iff (providesService registered falseFiling : Bool) :
    registrationEnforcement providesService registered falseFiling = true ↔
      (providesService = true ∧ registered = false) ∨ falseFiling = true := by
  cases providesService <;> cases registered <;> cases falseFiling <;> decide

example : registrationEnforcement true false false = true := by decide
example : registrationEnforcement false true true = true := by decide
example : registrationEnforcement true true false = false := by decide
```

</details>

### [通辽市沙化土地治理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第九条　使用土地的单位和个人，有防止该土地沙化的义务。
> 使用已经沙化的土地的单位和个人，有治理该沙化土地的义务。

[第 9 条 · 土地使用单位和个人的防沙治沙义务 · 查看 Lean 形式化](通辽市沙化土地治理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用单位和个人的防沙治沙义务。使用土地即负有防止该土地沙化的义务。土地已经沙化的，使用者另有治理义务。 -/
structure LandDuties where
  preventDesertification : Bool
  restoreDesertifiedLand : Bool
  deriving DecidableEq

def landUseDuties (usesLand alreadyDesertified : Bool) : LandDuties :=
  ⟨usesLand, usesLand && alreadyDesertified⟩

theorem userOfDesertifiedLandHasBothDuties :
    landUseDuties true true = ⟨true, true⟩ := rfl

example : landUseDuties true false = ⟨true, false⟩ := by decide
example : landUseDuties false true = ⟨false, false⟩ := by decide
```

</details>

> 第十一条　市、旗县级、苏木乡镇人民政府在沙化土地治理中应当按照适地适树适草原则，选择抗逆性强的优良树种、草种，科学造林种草，对已经栽植的大面积人工纯林逐步进行混交林改造。

[第 11 条 · 沙化土地治理中的林分改造 · 查看 Lean 形式化](通辽市沙化土地治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙化土地治理中的林分改造。适用人民政府在沙化土地治理中对已栽植的大面积人工纯林逐步进行混交林改造。 -/
def article11ConversionRequired
    (coveredGovernment desertificationTreatment planted large artificialPureStand : Bool) : Bool :=
  coveredGovernment && desertificationTreatment && planted && large && artificialPureStand

theorem existingLargePlantationNeedsConversion :
    article11ConversionRequired true true true true true = true := by decide

example : article11ConversionRequired true true true false true = false := by decide
example : article11ConversionRequired true false true true true = false := by decide
```

</details>

> 第十四条　市、旗县级人民政府林业草原主管部门在沙化土地治理中应当对松材线虫、美国白蛾等林木病虫害，草原鼠害，少花蒺藜草和刺萼龙葵等毒害草以及其他有害生物进行监测预警、调查、检验检疫和防治。

[第 14 条 · 沙化土地治理职责的机构及适用场景 · 查看 Lean 形式化](通辽市沙化土地治理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沙化土地治理职责的机构及适用场景。记录市和旗县级人民政府林业草原主管部门在沙化土地治理中承担有害生物治理职责这一行政分工。 -/
inductive GovernmentLevel where
  | city | bannerOrCounty | other
  deriving DecidableEq

def hasDesertificationGovernanceDuty
    (level : GovernmentLevel) (forestryGrasslandAuthority landGovernance : Bool) : Bool :=
  (decide (level = .city) || decide (level = .bannerOrCounty)) &&
    forestryGrasslandAuthority && landGovernance

theorem bannerCountyForestryAuthorityHasDuty :
    hasDesertificationGovernanceDuty .bannerOrCounty true true = true := rfl

example : hasDesertificationGovernanceDuty .city true true = true := by decide
example : hasDesertificationGovernanceDuty .city true false = false := by decide
example : hasDesertificationGovernanceDuty .other true true = false := by decide
```

</details>

### [通辽市移风易俗条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d)

索引公布日 2023-08-03，施行日 2023-10-01。

> 第二十五条　对拒不执行本条例有关规定的，或者以暴力抗拒监督、检查的，或者打击报复投诉人、举报人的，依照相关法律法规规定处理。

[第 25 条 · 第二十五条 · 查看 Lean 形式化](通辽市移风易俗条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条。分别记录拒不执行、以暴力抗拒监督或检查、打击报复投诉人或举报人三类转按相关法律法规处理的情形 -/
def article25Referral (refusal violence opposesSupervision opposesInspection
    retaliationAgainstComplainant retaliationAgainstInformant : Bool) : Bool :=
  refusal || (violence && (opposesSupervision || opposesInspection)) ||
    retaliationAgainstComplainant || retaliationAgainstInformant

theorem retaliationAgainstInformantTriggersReferral :
    article25Referral false false false false false true = true := by decide

example : article25Referral false true false true false false = true := by decide
example : article25Referral false false true true false false = false := by decide
```

</details>

### [通辽市罕山国家级自然保护区条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第二条　保护区位于扎鲁特旗境内，属于森林生态系统类型，是以山地森林草原、水源地和珍稀物种为主的综合性保护区。
> 保护区及其核心区、缓冲区和实验区范围、界线以国务院批准的为准。
> 保护区的性质、范围和界线的调整按有关法律法规规定的程序报批。

[第 2 条 · 保护区及分区边界的认定和调整 · 查看 Lean 形式化](通辽市罕山国家级自然保护区条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区及分区边界的认定和调整。范围、界线以国务院批准的为准。调整性质、范围或者界线时，须按法定程序报批。 -/
inductive ReserveZone where
  | whole | core | buffer | experimental

def boundaryAuthoritative (stateCouncilApproved : ReserveZone → Bool)
    (zone : ReserveZone) : Bool :=
  stateCouncilApproved zone

def revisionProcedurallyComplete
    (natureChanged scopeChanged boundaryChanged submittedByLegalProcedure : Bool) : Bool :=
  !(natureChanged || scopeChanged || boundaryChanged) || submittedByLegalProcedure

def boundaryAndRevisionConform (stateCouncilApproved : ReserveZone → Bool)
    (zone : ReserveZone)
    (natureChanged scopeChanged boundaryChanged submittedByLegalProcedure : Bool) : Bool :=
  boundaryAuthoritative stateCouncilApproved zone &&
    revisionProcedurallyComplete natureChanged scopeChanged boundaryChanged submittedByLegalProcedure

theorem unsubmittedBoundaryChangeFails (approved : ReserveZone → Bool)
    (zone : ReserveZone) :
    boundaryAndRevisionConform approved zone false false true false = false := by
  cases h : approved zone <;> simp [boundaryAndRevisionConform,
    boundaryAuthoritative, revisionProcedurallyComplete, h]

example : boundaryAndRevisionConform (fun _ => true) .core false true false true = true := by
  decide

example : boundaryAndRevisionConform (fun _ => false) .buffer false false false false = false := by
  decide
```

</details>

> 第十一条　实验区可以从事科学研究、教学实习、参观考察、旅游以及驯化、繁殖珍稀、濒危野生动植物等活动。
> 合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以在实验区割草。

[第 11 条 · 实验区割草 · 查看 Lean 形式化](通辽市罕山国家级自然保护区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实验区割草。在实验区内，合法持有草原承包经营权证或者依法取得草原经营权的单位和个人，按照保护区管理机构的规定，可以割草。 -/
def mayMowInExperimentalZone
    (inExperimentalZone compliesWithAuthorityRules holdsLawfulCertificate hasLawfulOperatingRight : Bool) : Bool :=
  inExperimentalZone && compliesWithAuthorityRules && (holdsLawfulCertificate || hasLawfulOperatingRight)

theorem mow_with_either_lawful_basis (certificate operatingRight : Bool)
    (basis : certificate = true ∨ operatingRight = true) :
    mayMowInExperimentalZone true true certificate operatingRight = true := by
  rcases basis with h | h
  · simp [mayMowInExperimentalZone, h]
  · simp [mayMowInExperimentalZone, h]

example : mayMowInExperimentalZone true true true false = true := rfl
example : mayMowInExperimentalZone true true false true = true := rfl
example : mayMowInExperimentalZone true true false false = false := rfl
example : mayMowInExperimentalZone true false true false = false := rfl
example : mayMowInExperimentalZone false true false true = false := rfl
```

</details>

> 第十六条　除本条例规定外，法律法规另有规定的，从其规定。

[第 16 条 · 其他法律法规另有规定时的适用 · 查看 Lean 形式化](通辽市罕山国家级自然保护区条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他法律法规另有规定时的适用。其他法律法规另有规定时，依该规定处理。模型仅记录这项适用指令。 -/
inductive RuleSource where
  | otherLawOrRegulation | thisRegulation
  deriving DecidableEq

def ruleSource (otherRule localRule : Bool) : Option RuleSource :=
  if otherRule then some .otherLawOrRegulation
  else if localRule then some .thisRegulation
  else none

theorem otherLegalProvisionControls (localRule : Bool) :
    ruleSource true localRule = some .otherLawOrRegulation := rfl

example : ruleSource false true = some .thisRegulation := by decide
example : ruleSource false false = none := by decide
```

</details>

### [通辽市肉牛种源管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b)

索引公布日 2026-09-20，施行日 2026-11-01。

> 第十二条　从事肉牛人工授精、胚胎移植等改良服务的人员，应当具备相应的专业知识、操作能力，具有储存设备，执行技术操作规程，使用的冻精符合国家强制性标准，配种记录完整且至少保存两年。

[第 12 条 · 配种记录保存年限 · 查看 Lean 形式化](通辽市肉牛种源管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配种记录保存年限。提供条列肉牛改良服务者须保有完整配种记录至少两年 -/
def breedingRecordsCompliant (coveredService completeRecords : Bool) (retainedYears : Nat) : Bool :=
  coveredService && completeRecords && decide (2 ≤ retainedYears)

theorem breedingRecordsTwoYears :
    breedingRecordsCompliant true true 2 = true ∧ breedingRecordsCompliant true true 1 = false := by decide

example : breedingRecordsCompliant true true 3 = true := by decide
example : breedingRecordsCompliant true false 3 = false := by decide
```

</details>

> 第十八条　违反本条例规定的行为，《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》、《中华人民共和国广告法》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 18 条 · 处罚规定的适用 · 查看 Lean 形式化](通辽市肉牛种源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规定的适用。行为违反本条例且有关法律、法规已有具体处罚规定时，从其规定。 -/
def appliesExistingPenaltyRule (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem existingPenaltyRuleAppliesWhenBothConditionsHold
    (violatesOrdinance hasSpecificPenalty : Bool) :
    appliesExistingPenaltyRule violatesOrdinance hasSpecificPenalty = true ↔
      violatesOrdinance = true ∧ hasSpecificPenalty = true := by
  cases violatesOrdinance <;> cases hasSpecificPenalty <;>
    decide

example : appliesExistingPenaltyRule true true = true := by decide
example : appliesExistingPenaltyRule true false = false := by decide
example : appliesExistingPenaltyRule false true = false := by decide
```

</details>

> 第二十条　本条例自2026年11月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261101 day

theorem boundary : ¬ started 20261031 ∧ started 20261101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [通辽市蒙医正骨保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第十三条　蒙医正骨医疗机构、科研机构应当依法开展活动，申请和合法使用知识产权，登记和使用技术秘密，不得侵犯其他权利人的知识产权、技术秘密。
> 蒙医正骨知识产权可以依法转让，也可以作为智力要素作价出资，参与开发和利益分配。

[第 13 条 · 知识产权保护 · 查看 Lean 形式化](通辽市蒙医正骨保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 知识产权保护。相关机构应依法申请和合法使用知识产权、登记和使用技术秘密，并尊重其他权利人的知识产权和技术秘密。 -/
def rightsProtectionMet (coveredInstitution lawfulHandling violatesIP violatesTradeSecret : Bool) : Bool :=
  !coveredInstitution || (lawfulHandling && !violatesIP && !violatesTradeSecret)

theorem third_party_rights_both_protected
    (lawfulHandling violatesIP violatesTradeSecret : Bool)
    (h : rightsProtectionMet true lawfulHandling violatesIP violatesTradeSecret = true) :
    violatesIP = false ∧ violatesTradeSecret = false := by
  cases lawfulHandling <;> cases violatesIP <;> cases violatesTradeSecret <;>
    simp_all [rightsProtectionMet]

example : rightsProtectionMet true true false false = true := by decide
example : rightsProtectionMet true true false true = false := by decide
```

</details>

### [通辽市蒙古族音乐类非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1)

索引公布日 2024-06-06，施行日 2024-06-06。

> 第三条　蒙古族音乐类非物质文化遗产是中华优秀传统文化的重要组成部分。
> 蒙古族音乐类非物质文化遗产的保护，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，充分挖掘文化遗产所承载蕴含的中华优秀传统文化精华，积极传播更多承载中华文化、中国精神的价值符号和文化产品。

[第 3 条 · 蒙古族音乐类非物质文化遗产保护 · 查看 Lean 形式化](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙古族音乐类非物质文化遗产保护。将第二款四项要求作为合取。 -/
def protectionPrinciples (partyLeadership communityFocus culturalStudy dissemination : Bool) : Bool :=
  partyLeadership && communityFocus && culturalStudy && dissemination

theorem protectionRequiresCommunityFocus (leadership study spread : Bool) :
    protectionPrinciples leadership false study spread = false := by
  simp [protectionPrinciples]

example : protectionPrinciples true true true true = true := by decide
example : protectionPrinciples true true false true = false := by decide
```

</details>

> 第九条　蒙古族音乐类非物质文化遗产项目保护单位、传承人可以免费使用文化馆、文化站和文化室等公立文化场所，开展传承、传播等活动。

[第 9 条 · 蒙古族音乐类非物质文化遗产项目 · 查看 Lean 形式化](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙古族音乐类非物质文化遗产项目。把免费使用资格建模为主体、场所与用途三项条件。 -/
def eligibleForFreeUse (protectionUnit inheritor publicVenue coveredActivity : Bool) : Bool :=
  (protectionUnit || inheritor) && publicVenue && coveredActivity

theorem freeUseRequiresPublicVenue (unit inheritor activity : Bool) :
    eligibleForFreeUse unit inheritor false activity = false := by
  simp [eligibleForFreeUse]

example : eligibleForFreeUse false true true true = true := by decide
example : eligibleForFreeUse true false true false = false := by decide
```

</details>

> 第十条　对尚未列入名录的蒙古族音乐类非物质文化遗产项目，鼓励和扶持有条件的公民、法人和其他组织开展抢救、记录、传承等保护工作。

[第 10 条 · 未列入名录的蒙古族音乐类非物质文化遗产项目 · 查看 Lean 形式化](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未列入名录的蒙古族音乐类非物质文化遗产项目。具备条件的公民、法人或者其他组织，对未列入名录的此类项目开展抢救、记录、传承等保护工作，属于本条鼓励和扶持的范围。 -/
inductive HeritageActor where
  | citizen | legalPerson | otherOrganization | outsideClasses

inductive ProtectionWork where
  | salvage | recording | transmission | other (protective : Bool)

def recognizedHeritageActor : HeritageActor → Bool
  | .outsideClasses => false
  | _ => true

def protectionWorkCovered : ProtectionWork → Bool
  | .other protective => protective
  | _ => true

def eligibleForHeritageSupport (mongolianMusicHeritage listed qualified : Bool)
    (actor : HeritageActor) (work : ProtectionWork) : Bool :=
  mongolianMusicHeritage && !listed && qualified &&
    recognizedHeritageActor actor && protectionWorkCovered work

theorem qualifiedCitizenRecordingQualifies :
    eligibleForHeritageSupport true false true .citizen .recording = true := rfl

example : eligibleForHeritageSupport true false true .legalPerson .transmission = true := by decide
example : eligibleForHeritageSupport true true true .legalPerson .transmission = false := by decide
example : eligibleForHeritageSupport true false false .otherOrganization .salvage = false := by decide
```

</details>

### [通辽市蒙药保护发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34)

索引公布日 2025-04-10，施行日 2025-04-10。

> 第四条　蒙医药是中医药的重要组成部分。
> 蒙药保护发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持标准化、市场化，传承精华、守正创新，发挥蒙药的特色优势，为全民健康服务。

[第 4 条 · 蒙药保护发展方针 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙药保护发展方针。仅建模坚持标准化、市场化这两项并列方针。 -/
def policyPairSatisfied (standardization marketization : Bool) : Bool :=
  standardization && marketization

theorem standardization_without_marketization_insufficient :
    policyPairSatisfied true false = false := rfl

example : policyPairSatisfied true true = true := rfl
example : policyPairSatisfied false true = false := rfl
```

</details>

> 第五条　市、旗县级人民政府应当将蒙药事业纳入国民经济和社会发展规划，制定和落实扶持政策，改革蒙药体制机制，设立蒙药专项经费并列入财政预算，建立部门联席会议制度，打造市域蒙药全产业链，推进蒙药标准化、体系化和信息化建设。

[第 5 条 · 市、旗县级人民政府的蒙药专项经费 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、旗县级人民政府的蒙药专项经费。专项经费须设立并列入财政预算；仅核查经费事项。 -/
def specialFundingSatisfied (established budgeted : Bool) : Bool :=
  established && budgeted

theorem earmark_without_budget_insufficient :
    specialFundingSatisfied true false = false := rfl

example : specialFundingSatisfied true true = true := rfl
example : specialFundingSatisfied false true = false := rfl
```

</details>

> 第十一条　市、旗县级人民政府发展改革、财政、工业和信息化、医疗保障、教育、民族事务、人力资源和社会保障、林业和草原、商务等有关部门，按照各自职责，协同做好蒙药保护发展相关工作。

[第 11 条 · 市及旗县有关部门协同职责 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市及旗县有关部门协同职责。相关部门依据各自职责协同做好蒙药保护发展 -/
def mongolianMedicineAgencyCooperation (municipalOrBannerCountyDepartment listedDepartment withinOwnDuties cooperativeWork : Bool) : Bool :=
  municipalOrBannerCountyDepartment && listedDepartment && withinOwnDuties && cooperativeWork

theorem mongolianMedicineAgencyCooperationBoundary :
    mongolianMedicineAgencyCooperation true true true true = true ∧ mongolianMedicineAgencyCooperation true true true false = false := by decide

example : mongolianMedicineAgencyCooperation true true true true = true := by decide
example : mongolianMedicineAgencyCooperation true true true false = false := by decide
```

</details>

> 第十二条　蒙药的包装和说明应当以国家通用语言文字为基本的用语用字。

[第 12 条 · 蒙药的包装和说明 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 蒙药的包装和说明。包装与说明均以国家通用语言文字为基本用语用字；基本用语由事实输入。 -/
def basicLanguageSatisfied (packageUsesNational instructionsUseNational : Bool) : Bool :=
  packageUsesNational && instructionsUseNational

theorem package_alone_insufficient :
    basicLanguageSatisfied true false = false := rfl

example : basicLanguageSatisfied true true = true := rfl
example : basicLanguageSatisfied false true = false := rfl
```

</details>

> 第十三条　鼓励蒙药生产企业和医疗机构研制蒙药新药和临床新制剂，改进蒙药及制剂剂型，明确蒙药及制剂成分、药理药效、毒性、不良反应，申请蒙药纳入国家基本药物目录和国家医疗保险目录，申报蒙药非物质文化遗产代表性项目、代表性传承人。

[第 13 条 · 列明行政申请的鼓励 · 查看 Lean 形式化](通辽市蒙药保护发展条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明行政申请的鼓励。鼓励蒙药生产企业与医疗机构申请列目和申报非遗项目传承人 -/
def mongolianMedicineHeritageApplication (producer medicalInstitution essentialMedicineListing insuranceListing heritageProjectOrInheritorApplication : Bool) : Bool :=
  (producer || medicalInstitution) && (essentialMedicineListing || insuranceListing || heritageProjectOrInheritorApplication)

theorem mongolianMedicineHeritageApplicationBoundary :
    mongolianMedicineHeritageApplication true true true true true = true ∧ mongolianMedicineHeritageApplication false false true true true = false := by decide

example : mongolianMedicineHeritageApplication true true true true true = true := by decide
example : mongolianMedicineHeritageApplication false false true true true = false := by decide
```

</details>

### [通辽市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b)

索引公布日 2026-08-06，施行日 2026-08-15。

> 第三条　本条例所称饮用水水源是指通过公共供水系统，向城乡居民提供生活饮用水的地下水源和地表水源，包括现用、备用和规划的饮用水水源。

[第 3 条 · 饮用水水源的定义 · 查看 Lean 形式化](通辽市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源的定义。经公共供水系统向城乡居民提供生活饮用水的地下水源或地表水源，包括现用、备用和规划水源。 -/
inductive WaterOrigin where
  | groundwater
  | surfaceWater
  | other
  deriving DecidableEq

inductive SourceStatus where
  | active
  | reserve
  | planned
  | other
  deriving DecidableEq

def drinkingWaterSource (origin : WaterOrigin) (status : SourceStatus)
    (viaPublicSystem forResidentsDomesticDrinking : Bool) : Prop :=
  (origin = .groundwater ∨ origin = .surfaceWater) ∧
  (status = .active ∨ status = .reserve ∨ status = .planned) ∧
  viaPublicSystem = true ∧ forResidentsDomesticDrinking = true

theorem planned_surface_source_in_scope (viaPublicSystem forResidentsDomesticDrinking : Bool)
    (publicSupply : viaPublicSystem = true) (domesticUse : forResidentsDomesticDrinking = true) :
    drinkingWaterSource .surfaceWater .planned viaPublicSystem forResidentsDomesticDrinking :=
  ⟨Or.inr rfl, Or.inr (Or.inr rfl), publicSupply, domesticUse⟩

example : drinkingWaterSource .groundwater .reserve true true := by
  unfold drinkingWaterSource
  decide

example : ¬ drinkingWaterSource .surfaceWater .active false true := by
  unfold drinkingWaterSource
  decide
```

</details>

> 第十五条　违反本条例规定的行为，《中华人民共和国生态环境法典》、《中华人民共和国水法》、《内蒙古自治区饮用水水源保护条例》等有关法律、法规已经作出具体处罚规定的，从其规定。

[第 15 条 · 已有具体处罚规定的适用 · 查看 Lean 形式化](通辽市饮用水水源保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已有具体处罚规定的适用。违反本条例且有关法律、法规已对该行为作出具体处罚规定的，从其规定。 -/
def applyExistingPenaltyRule (violatesOrdinance externalRuleSpecifiesPenalty : Bool) : Prop :=
  violatesOrdinance = true ∧ externalRuleSpecifiesPenalty = true

theorem no_article_fifteen_referral_without_violation (externalRuleSpecifiesPenalty : Bool) :
    ¬ applyExistingPenaltyRule false externalRuleSpecifiesPenalty :=
  fun applies => Bool.noConfusion applies.1

example : applyExistingPenaltyRule true true := by
  unfold applyExistingPenaltyRule
  decide

example : ¬ applyExistingPenaltyRule true false := by
  unfold applyExistingPenaltyRule
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [通辽市人民代表大会及其常务委员会立法条例](原文/通辽市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 可选行为记录](条文补录9901.lean#L12) · [第 4 条 · 清单义务适用](条文补录2001.lean#L13) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 义务](行为规范001.lean#L23) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 12 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L13) · [第 21 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 23 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L27) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 29 条 · 阶段义务](条文补录501.lean#L28) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 33 条 · 派员职责核对](条文补录2801.lean#L26) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](通辽市人民代表大会及其常务委员会立法条例.lean#L13) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 43 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 44 条 · 过半数](条文补录101.lean#L26) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 可选办理方式](条文补录3101.lean#L82) · [第 47 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 48 条 · 日数余量](条文补录001.lean#L14) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 50 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 51 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 52 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 54 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 55 条 · 过半数](条文补录101.lean#L42) · [第 56 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 57 条 · 并列行为核对](条文补录2301.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 59 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 60 条 · 义务](行为规范001.lean#L27) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 63 条 · 条件义务](条文补录401.lean#L28) · [第 64 条 · 报告报送要求](条文补录2401.lean#L24) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 67 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 68 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 69 条 · 机关与会议行为对应](条文补录29201.lean#L8) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [通辽市住宅小区公共休闲场地用电安全管理条例](原文/通辽市住宅小区公共休闲场地用电安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056f7c19a7a52) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [6](通辽市住宅小区公共休闲场地用电安全管理条例.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L34) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 分句条件义务](条文补录601.lean#L40) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 14 条 · 禁止行为](条文补录001.lean#L28) · [第 15 条 · 分句条件义务](条文补录601.lean#L66) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 17 条 · 何时开始施行](条文补录001.lean#L49) |
| [通辽市农用地膜污染防治条例](原文/通辽市农用地膜污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 6 条 · 明示办理依据核对](条文补录6301.lean#L10) · [7](通辽市农用地膜污染防治条例.lean#L11) · [8](通辽市农用地膜污染防治条例.lean#L27) · [9](通辽市农用地膜污染防治条例.lean#L44) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L41) · [第 12 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [13](通辽市农用地膜污染防治条例.lean#L60) · [第 14 条 · 限期指令核对](条文补录2601.lean#L12) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 16 条 · 何时开始施行](条文补录14201.lean#L28) |
| [通辽市城市供水条例](原文/通辽市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 普遍义务](条文补录701.lean#L14) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 明确事项核对](条文补录3001.lean#L25) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 8 条 · 日数余量](条文补录001.lean#L62) · [第 9 条 · 期限余量](数值规则.lean#L27) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [11](通辽市城市供水条例.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L25) · [第 13 条 · 并列义务](条文补录401.lean#L54) · [第 14 条 · 义务](行为规范001.lean#L41) · [第 15 条 · 立即办理](条文补录1201.lean#L13) · [第 16 条 · 提前量](条文补录101.lean#L55) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 工作日数余量](条文补录001.lean#L76) · [第 19 条 · 办理管理主体](条文补录2201.lean#L38) · [第 20 条 · 行动优先性核对](条文补录2501.lean#L26) · [21](通辽市城市供水条例.lean#L31) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 24 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 25 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 26 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 何时开始施行](条文补录001.lean#L90) |
| [通辽市城市市容和环境卫生管理条例](原文/通辽市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L48) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 义务](行为规范001.lean#L52) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 分项义务](条文补录301.lean#L30) · [第 11 条 · 义务](行为规范001.lean#L56) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 13 条 · 明示同意或批准门槛核对](条文补录6901.lean#L10) · [第 14 条 · 条件义务](条文补录401.lean#L67) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L67) · [第 16 条 · 禁止](行为规范001.lean#L60) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 条件义务](条文补录401.lean#L80) · [第 19 条 · 分句条件义务](条文补录601.lean#L92) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 27 条 · 分句条件义务](条文补录601.lean#L118) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 免费办理](条文补录1201.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L64) · [第 31 条 · 普遍义务](条文补录701.lean#L27) · [第 32 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 33 条 · 分句条件义务](条文补录601.lean#L131) · [第 34 条 · 禁止](行为规范001.lean#L68) · [第 35 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 36 条 · 禁止行为](条文补录001.lean#L103) · [第 37 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 38 条 · 办理管理主体](条文补录2201.lean#L51) · [第 39 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 40 条 · 条件义务](条文补录401.lean#L119) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 42 条 · 普遍禁止](条文补录701.lean#L40) · [43](通辽市城市市容和环境卫生管理条例.lean#L11) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 45 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 46 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 47 条 · 罚款区间](条文补录001.lean#L124) · [第 48 条 · 罚款区间](数值规则.lean#L40) · [第 49 条 · 罚款区间](条文补录001.lean#L139) · [第 50 条 · 罚款区间](条文补录001.lean#L156) · [第 51 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 52 条 · 何时开始施行](条文补录14201.lean#L42) |
| [通辽市城市排水条例](原文/通辽市城市排水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570342383830) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L49) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 义务限定核对·共同参与](条文补录10001.lean#L33) · [第 8 条 · 规划方案核对](条文补录1401.lean#L26) · [第 9 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 并列三项任务](条文补录1101.lean#L13) · [第 14 条 · 并列义务](条文补录401.lean#L132) · [第 15 条 · 普遍禁止](条文补录701.lean#L53) · [第 16 条 · 期限余量](数值规则.lean#L59) · [第 17 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 18 条 · 分项义务](条文补录301.lean#L65) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 制定编制主体](条文补录2201.lean#L64) · [第 23 条 · 义务](行为规范001.lean#L75) · [第 24 条 · 可选行为及其限定核对](条文补录7601.lean#L76) · [第 25 条 · 义务](行为规范001.lean#L79) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 27 条 · 办理管理主体](条文补录2201.lean#L77) · [第 28 条 · 分项义务](条文补录301.lean#L85) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 义务](行为规范001.lean#L83) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L39) · [32](通辽市城市排水条例.lean#L11) · [第 33 条 · 义务](行为规范001.lean#L87) · [第 34 条 · 阶段义务](条文补录501.lean#L93) · [第 35 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 37 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 39 条 · 罚款区间](条文补录001.lean#L174) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [41](通辽市城市排水条例.lean#L26) · [第 42 条 · 何时开始施行](条文补录14201.lean#L56) |
| [通辽市城市行道树管理条例](原文/通辽市城市行道树管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019dadad18bc01f7) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L105) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [7](通辽市城市行道树管理条例.lean#L11) · [第 8 条 · 会同办理](条文补录1201.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L94) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 禁止](行为规范001.lean#L98) · [第 12 条 · 禁止](行为规范001.lean#L102) · [第 13 条 · 禁止](行为规范001.lean#L106) · [第 14 条 · 期限余量](数值规则.lean#L73) · [第 15 条 · 工作日数余量](条文补录001.lean#L187) · [第 16 条 · 禁止行为](条文补录001.lean#L201) · [第 17 条 · 并列义务](条文补录401.lean#L145) · [18](通辽市城市行道树管理条例.lean#L30) · [第 19 条 · 倍数罚款](条文补录101.lean#L66) · [第 20 条 · 罚款区间](条文补录001.lean#L222) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 22 条 · 何时开始施行](条文补录001.lean#L235) |
| [通辽市大气污染防治条例](原文/通辽市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570166b03815) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L123) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 6 条 · 分项义务](条文补录301.lean#L139) · [第 7 条 · 分项义务](条文补录301.lean#L166) · [第 8 条 · 分项义务](条文补录301.lean#L189) · [第 9 条 · 及时办理](条文补录1201.lean#L52) · [10](通辽市大气污染防治条例.lean#L11) · [11](通辽市大气污染防治条例.lean#L31) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 13 条 · 数量下限](条文补录101.lean#L80) · [第 14 条 · 分项义务](条文补录301.lean#L216) · [第 15 条 · 义务](行为规范001.lean#L113) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 分句条件义务](条文补录601.lean#L170) · [第 20 条 · 义务](行为规范001.lean#L117) · [21](通辽市大气污染防治条例.lean#L78) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 24 条 · 罚款区间](条文补录001.lean#L248) · [第 25 条 · 罚款区间](数值规则.lean#L91) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 27 条 · 何时开始施行](条文补录14201.lean#L70) |
| [通辽市政务服务便民热线条例](原文/通辽市政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L235) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [8](通辽市政务服务便民热线条例.lean#L11) · [第 9 条 · 履行方式限定核对](条文补录6201.lean#L26) · [10](通辽市政务服务便民热线条例.lean#L84) · [11](通辽市政务服务便民热线条例.lean#L43) · [第 12 条 · 义务](行为规范001.lean#L124) · [第 13 条 · 义务](行为规范001.lean#L128) · [第 14 条 · 义务](行为规范001.lean#L132) · [第 15 条 · 分句条件义务](条文补录601.lean#L183) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 17 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L251) · [第 19 条 · 任一情形](条文补录001.lean#L267) · [第 20 条 · 义务](行为规范001.lean#L136) · [第 21 条 · 义务](行为规范001.lean#L140) · [第 22 条 · 义务](行为规范001.lean#L144) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 24 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 25 条 · 任一情形](条文补录001.lean#L285) · [第 26 条 · 何时开始施行](条文补录001.lean#L303) |
| [通辽市早夜市管理条例](原文/通辽市早夜市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b494cc3bd17b5) | 12 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 并列四项任务](条文补录1101.lean#L52) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L39) · [6](通辽市早夜市管理条例.lean#L11) · [第 7 条 · 分项义务](条文补录301.lean#L272) · [第 8 条 · 分项义务](条文补录301.lean#L293) · [第 9 条 · 禁止行为](条文补录001.lean#L316) · [10](通辽市早夜市管理条例.lean#L39) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 12 条 · 何时开始施行](条文补录001.lean#L340) |
| [通辽市极端天气应对条例](原文/通辽市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f284bfa2ea0) | 24 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L315) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L96) · [4](通辽市极端天气应对条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [6](通辽市极端天气应对条例.lean#L29) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 并列两项任务](条文补录1101.lean#L78) · [第 9 条 · 制定文件](条文补录1601.lean#L90) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L151) · [第 12 条 · 并列四项任务](条文补录1101.lean#L91) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 立即办理](条文补录1201.lean#L65) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 17 条 · 清单许可适用](条文补录2001.lean#L27) · [18](通辽市极端天气应对条例.lean#L54) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 20 条 · 任一情形](条文补录001.lean#L353) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 23 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 24 条 · 何时开始施行](条文补录14201.lean#L84) |
| [通辽市校外托管机构管理条例](原文/通辽市校外托管机构管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29a343731138) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [5](通辽市校外托管机构管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L158) · [第 7 条 · 义务](行为规范001.lean#L162) · [第 8 条 · 分项义务](条文补录301.lean#L332) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L166) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 12 条 · 义务](行为规范001.lean#L170) · [第 13 条 · 义务](行为规范001.lean#L174) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 16 条 · 分项禁止](条文补录301.lean#L352) · [第 17 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [第 18 条 · 主体权利行使](条文补录901.lean#L12) · [第 19 条 · 可选行为及其限定核对](条文补录7601.lean#L156) · [第 20 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L11) · [21](通辽市校外托管机构管理条例.lean#L43) · [第 22 条 · 罚款区间](数值规则.lean#L104) · [第 23 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 25 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 26 条 · 何时开始施行](条文补录001.lean#L369) |
| [通辽市沙化土地治理条例](原文/通辽市沙化土地治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d) | 22 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 7 条 · 实施事项](条文补录1701.lean#L25) · [第 8 条 · 组织职责核对](条文补录2801.lean#L52) · [9](通辽市沙化土地治理条例.lean#L36) · [第 10 条 · 分句条件义务](条文补录601.lean#L196) · [11](通辽市沙化土地治理条例.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L181) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [14](通辽市沙化土地治理条例.lean#L56) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 禁止行为](条文补录001.lean#L382) · [第 19 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 22 条 · 何时开始施行](条文补录14201.lean#L98) |
| [通辽市移风易俗条例](原文/通辽市移风易俗条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a641243e42e3d) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L373) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 7 条 · 并列两项任务](条文补录1101.lean#L104) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 9 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L117) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 13 条 · 义务](行为规范001.lean#L188) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 19 条 · 可选行为记录](条文补录9901.lean#L50) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 21 条 · 并列两项任务](条文补录1101.lean#L117) · [第 22 条 · 义务](行为规范001.lean#L192) · [第 23 条 · 鼓励事项](条文补录1501.lean#L68) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L26) · [25](通辽市移风易俗条例.lean#L11) · [第 26 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L407) |
| [通辽市罕山国家级自然保护区条例](原文/通辽市罕山国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [2](通辽市罕山国家级自然保护区条例.lean#L44) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [第 8 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 9 条 · 行为限制对象与共同例外](条文补录27201.lean#L9) · [第 10 条 · 批准或同意等前提](条文补录501.lean#L106) · [11](通辽市罕山国家级自然保护区条例.lean#L11) · [第 12 条 · 罚款区间](数值规则.lean#L117) · [第 13 条 · 任一情形](条文补录001.lean#L420) · [第 14 条 · 罚款区间](条文补录001.lean#L437) · [第 15 条 · 列举行为行政处分核对](条文补录3401.lean#L26) · [16](通辽市罕山国家级自然保护区条例.lean#L80) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 18 条 · 何时开始施行](条文补录14201.lean#L112) |
| [通辽市肉牛种源管理条例](原文/通辽市肉牛种源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a118ede9977f3b) | 20 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L390) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 9 条 · 并列行为核对](条文补录2301.lean#L26) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 11 条 · 阶段义务](条文补录501.lean#L119) · [12](通辽市肉牛种源管理条例.lean#L40) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 15 条 · 禁止行为](条文补录001.lean#L454) · [第 16 条 · 并列义务](条文补录401.lean#L158) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L168) · [18](通辽市肉牛种源管理条例.lean#L11) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L169) · [20](施行日期.lean#L1) |
| [通辽市蒙医正骨保护条例](原文/通辽市蒙医正骨保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975) | 16 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 5 条 · 分项义务](条文补录301.lean#L407) · [第 6 条 · 分项义务](条文补录301.lean#L433) · [第 7 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 8 条 · 职责分工事项](条文补录801.lean#L146) · [第 9 条 · 全部条件](条文补录001.lean#L477) · [第 10 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [13](通辽市蒙医正骨保护条例.lean#L11) · [第 14 条 · 倍数罚款](条文补录101.lean#L101) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 16 条 · 何时开始施行](条文补录14201.lean#L126) |
| [通辽市蒙古族音乐类非物质文化遗产保护条例](原文/通辽市蒙古族音乐类非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190952c593616d1) | 23 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L460) · [3](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L11) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 5 条 · 分项义务](条文补录301.lean#L476) · [第 6 条 · 分项义务](条文补录301.lean#L497) · [第 7 条 · 义务](行为规范001.lean#L199) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [9](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L27) · [10](通辽市蒙古族音乐类非物质文化遗产保护条例.lean#L52) · [第 11 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 13 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 14 条 · 条件禁止](条文补录401.lean#L171) · [第 15 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 16 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L10) · [第 17 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L28) · [第 18 条 · 罚款区间](数值规则.lean#L130) · [第 19 条 · 罚款区间](条文补录001.lean#L494) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 22 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 23 条 · 何时开始施行](条文补录14201.lean#L140) |
| [通辽市蒙药保护发展条例](原文/通辽市蒙药保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34) | 17 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 首项核对列明范围](条文补录17501.lean#L12) · [4](通辽市蒙药保护发展条例.lean#L11) · [5](通辽市蒙药保护发展条例.lean#L26) · [第 6 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L10) · [第 7 条 · 明示办理主体与职责范围](条文补录27201.lean#L30) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [11](通辽市蒙药保护发展条例.lean#L64) · [12](通辽市蒙药保护发展条例.lean#L40) · [13](通辽市蒙药保护发展条例.lean#L78) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 17 条 · 何时开始施行](条文补录14401.lean#L14) |
| [通辽市饮用水水源保护条例](原文/通辽市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05701f21d381b) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L523) · [3](通辽市饮用水水源保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 分项义务](条文补录301.lean#L539) · [第 6 条 · 鼓励事项](条文补录1501.lean#L138) · [第 7 条 · 分项义务](条文补录301.lean#L565) · [第 8 条 · 分项义务](条文补录301.lean#L587) · [第 9 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 10 条 · 职责分工事项](条文补录801.lean#L161) · [第 11 条 · 会同分工核对](条文补录4401.lean#L12) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 禁止](行为规范001.lean#L12) · [第 14 条 · 及时办理](条文补录1201.lean#L78) · [15](通辽市饮用水水源保护条例.lean#L48) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 17 条 · 何时开始施行](条文补录14201.lean#L154) |

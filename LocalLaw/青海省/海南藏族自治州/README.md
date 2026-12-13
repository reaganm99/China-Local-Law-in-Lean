# 海南藏族自治州地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 6 件**　共归档 6 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 221 / 221 个可计条号，其中 215 条涉及具体规则，另有 6 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海南藏族自治州不可降解塑料制品管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c)

索引公布日 2023-10-13，施行日 2024-01-01。

> 第九条　商场、超市、药店、书店、集贸市场等经营场所和旅游、住宿、餐饮、快递等行业的经营单位，应当使用可降解塑料袋、纸袋、布袋和符合食品安全要求的可降解塑料餐具等替代品，鼓励消费者自带环保购物袋。
> 前款规定的经营场所、经营单位，应当在醒目位置设置不予提供禁止、限制目录内不可降解塑料制品的提示标识，不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解塑料袋、塑料餐具等一次性塑料制品。
> 零售摊贩不得违反禁止、限制目录的规定销售、使用或者提供使用不可降解塑料袋、塑料餐具等一次性塑料制品。

[第 9 条 · 提示标识义务 · 查看 Lean 形式化](海南藏族自治州不可降解塑料制品管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 提示标识义务。第一款所列经营场所和经营单位应在醒目位置设置不予提供目录内制品的提示标识。 -/
def plasticNoticeSatisfied (covered displayed conspicuous : Bool) : Bool :=
  !covered || (displayed && conspicuous)

theorem coveredOperatorNeedsConspicuousNotice (displayed : Bool) :
    plasticNoticeSatisfied true displayed false = false := by
  cases displayed <;> rfl

example : plasticNoticeSatisfied true true true = true := rfl
example : plasticNoticeSatisfied true false true = false := rfl
```

</details>

> 第十条　医院、卫生院（室）、诊所等医疗单位应当做好医用塑料废弃物回收和处置，防止医疗塑料废弃物污染环境。

[第 10 条 · 医用塑料废弃物管理职责 · 查看 Lean 形式化](海南藏族自治州不可降解塑料制品管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医用塑料废弃物管理职责。医疗单位承担医用塑料废弃物的回收与处置职责。 -/
def medicalPlasticManagementSatisfied (medicalUnit recovered disposed : Bool) : Bool :=
  !medicalUnit || (recovered && disposed)

theorem medicalWasteManagementNeedsDisposal (recovered : Bool) :
    medicalPlasticManagementSatisfied true recovered false = false := by
  cases recovered <;> rfl

example : medicalPlasticManagementSatisfied true true true = true := rfl
example : medicalPlasticManagementSatisfied true true false = false := rfl
```

</details>

> 第十四条　自治州内举办各类公共活动或者大型民间活动，应当停止使用禁止、限制目录内的塑料袋、塑料餐具等不可降解一次性塑料制品，并做好塑料制品废弃物的清理回收工作。

[第 14 条 · 活动塑料废弃物清理回收职责 · 查看 Lean 形式化](海南藏族自治州不可降解塑料制品管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动塑料废弃物清理回收职责。自治州内举办公共活动或大型民间活动时应清理回收塑料制品废弃物。 -/
def eventPlasticCleanupRequired (withinPrefecture publicEvent largePrivateEvent : Bool) : Bool :=
  withinPrefecture && (publicEvent || largePrivateEvent)

theorem largePrivateEventRequiresPlasticCleanup (publicEvent : Bool) :
    eventPlasticCleanupRequired true publicEvent true = true := by
  cases publicEvent <;> rfl

example : eventPlasticCleanupRequired true true false = true := rfl
example : eventPlasticCleanupRequired false true true = false := rfl
```

</details>

> 第二十四条　自治州、县人民政府生态环境、工业商务和信息化、农牧、市场监督管理和邮政管理等部门应当将生产、销售、使用禁止、限制目录内的不可降解塑料制品的行政处罚信息在国家企业信用信息公示系统予以公示，并纳入省信用信息共享平台，依法实施联合惩戒。

[第 24 条 · 处罚信息公示与共享 · 查看 Lean 形式化](海南藏族自治州不可降解塑料制品管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚信息公示与共享。相关部门应在国家企业信用信息公示系统公示适用的处罚信息，并纳入省信用信息共享平台。 -/
def plasticPenaltyDisclosureSatisfied (covered published shared : Bool) : Bool :=
  !covered || (published && shared)

theorem publicationAloneLeavesCreditSharingIncomplete :
    plasticPenaltyDisclosureSatisfied true true false = false := rfl

example : plasticPenaltyDisclosureSatisfied true true true = true := rfl
example : plasticPenaltyDisclosureSatisfied true false true = false := rfl
```

</details>

### [海南藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9)

索引公布日 2024-06-26，施行日 2024-07-01。

> 第十二条　州人民代表大会及其常务委员会根据本行政区域的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对自治州制定地方性法规的事项另有规定的，从其规定。

[第 12 条 · 地方性法规制定事项 · 查看 Lean 形式化](海南藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规制定事项。依本地具体情况和实际需要，在不抵触上位规范时，按列举事项或法律另定事项判断 -/
def localLegislationAllowed (localNeed conflict listedMatter : Bool)
    (specialLegalRule : Option Bool) : Bool :=
  localNeed && !conflict && specialLegalRule.getD listedMatter

theorem localLegislationScope (need listed : Bool) (rule : Option Bool) :
    localLegislationAllowed need true listed rule = false := by
  cases need <;> rfl

example : localLegislationAllowed true false false (some true) = true := by decide
example : localLegislationAllowed true false true (some false) = false := by decide
```

</details>

> 第二十六条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由法制委员会根据各代表团和有关专门委员会的审议意见进行统一审议，向主席团提出审议结果的报告和自治条例、单行条例、地方性法规草案修改稿，对重要的不同意见，应当在审议结果的报告中予以说明，经主席团会议审议通过后，印发会议。

[第 26 条 · 列入议程后的统一审议与印发 · 查看 Lean 形式化](海南藏族自治州人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入议程后的统一审议与印发。法制委员会依据审议意见统一审议并向主席团提交报告和修改稿，报告需说明重要不同意见，经主席团会议通过后印发 -/
def billCirculationReady
    (onAgenda reviewedUsingOpinions reportSubmitted revisedDraftSubmitted
      importantDissent explained presidiumApproved : Bool) : Bool :=
  onAgenda && reviewedUsingOpinions && reportSubmitted && revisedDraftSubmitted &&
    (!importantDissent || explained) && presidiumApproved

theorem importantDissentMustBeExplained (approved : Bool) :
    billCirculationReady true true true true true false approved = false := by
  rfl

example : billCirculationReady true true true true true true true = true := by decide
example : billCirculationReady true true true true false false false = false := by decide
```

</details>

### [海南藏族自治州促进清洁能源产业发展条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323)

索引公布日 2026-06-16，施行日 2026-09-01。

> 第二条　自治州行政区域内清洁能源产业发展的相关活动，适用本条例。
> 本条例所称清洁能源产业，包括太阳能、风能、水能、地热能、生物质能、绿氢等能源产业和智能电网产业。

[第 2 条 · 条例适用条件 · 查看 Lean 形式化](海南藏族自治州促进清洁能源产业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用条件。自治州行政区域内的清洁能源产业发展相关活动适用条例。 -/
def energyRegulationApplies (withinPrefecture relatedDevelopment : Bool) : Bool :=
  withinPrefecture && relatedDevelopment

theorem outsideCountyRegionExcludesEnergyActivity (related : Bool) :
    energyRegulationApplies false related = false := rfl

example : energyRegulationApplies true true = true := rfl
example : energyRegulationApplies true false = false := rfl
```

</details>

> 第十一条　自治州、县人民政府及其有关部门鼓励和支持清洁能源产业与制造业、种植业、养殖业、旅游业等融合发展，促进产业协同增效，生态良性循环。
> 自治州、县人民政府及其有关部门鼓励和支持牧光互补生态牧场建设，建立健全光伏发电企业与村集体经济组织、专业合作社的利益联结机制，开展板上发电、板下种草、板间放羊，推动光伏产业、绿色养殖、生态保护融合发展，实现生态效益、经济效益、社会效益有机统一。

[第 11 条 · 产业融合发展支持 · 查看 Lean 形式化](海南藏族自治州促进清洁能源产业发展条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业融合发展支持。自治州、县政府及其有关部门鼓励并支持清洁能源与制造业等产业的融合发展。 -/
def manufacturingIntegrationSupport
    (prefecture county relevantDepartment integrationProject : Bool) : Bool :=
  (prefecture || county || relevantDepartment) && integrationProject

theorem countySupportsManufacturingIntegration (prefecture department : Bool) :
    manufacturingIntegrationSupport prefecture true department true = true := by
  cases prefecture <;> rfl

example : manufacturingIntegrationSupport false false true true = true := rfl
example : manufacturingIntegrationSupport false true false false = false := rfl
```

</details>

> 第十四条　自治州、县人民政府鼓励和支持各类市场主体参与抽水蓄能、太阳能热发电、电化学储能、压缩空气储能、熔盐储热、重力储能、氢储能等项目开发建设，推动构建新型电力系统多元化储能体系。

[第 14 条 · 抽水蓄能项目参与 · 查看 Lean 形式化](海南藏族自治州促进清洁能源产业发展条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 抽水蓄能项目参与。自治州、县政府鼓励和支持市场主体参与抽水蓄能项目开发建设。 -/
def pumpedStorageParticipationSupport
    (prefecture county marketParticipant projectDevelopment : Bool) : Bool :=
  (prefecture || county) && marketParticipant && projectDevelopment

theorem countySupportsPumpedStorageParticipation (prefecture : Bool) :
    pumpedStorageParticipationSupport prefecture true true true = true := by
  cases prefecture <;> rfl

example : pumpedStorageParticipationSupport true false true true = true := rfl
example : pumpedStorageParticipationSupport false true false true = false := rfl
```

</details>

### [海南藏族自治州城镇集中供热条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c)

索引公布日 2026-08-21，施行日 2026-09-01。

> 第十七条　供热期内，在供热系统正常运行条件下，除不可抗力和热用户原因外，供热单位应当保障居民热用户卧室、起居室（客厅）的室温不低于二十摄氏度，其他区域温度应当符合设计规范标准要求。供用热合同另有约定的，从其约定。
> 非居民热用户的室内温度执行国家标准规范或者由供用热双方在合同中约定。

[第 17 条 · 供热温度标准选择及居民卧室和起居室门槛 · 查看 Lean 形式化](海南藏族自治州城镇集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热温度标准选择及居民卧室和起居室门槛。在居民默认保障条件下，卧室和起居室室温均不得低于二十摄氏度，其他区域符合设计规范。合同有另约定时按合同，非居民无合同约定时按国家标准规范 -/
inductive HeatingTemperatureStandard where
  | contract | national | residentialDefault | noDefaultDuty
  deriving DecidableEq

def heatingTemperatureStandard
    (residential contractOverride inSeason normalOperation forceMajeure userCause : Bool) :
    HeatingTemperatureStandard :=
  if contractOverride then .contract
  else if !residential then .national
  else if inSeason && normalOperation && !forceMajeure && !userCause then .residentialDefault
  else .noDefaultDuty

def residentialTemperatureMeetsDefault
    (bedroomTenths livingRoomTenths : Int) (otherAreasMeetDesign : Bool) : Bool :=
  decide (200 ≤ bedroomTenths) && decide (200 ≤ livingRoomTenths) && otherAreasMeetDesign

theorem residentialThresholdIncludesTwenty :
    residentialTemperatureMeetsDefault 200 200 true = true := by decide

example : heatingTemperatureStandard false false true true false false = .national := by decide
example : heatingTemperatureStandard true true true true false false = .contract := by decide
example : residentialTemperatureMeetsDefault 200 199 true = false := by decide
```

</details>

> 第二十条　因下列情形造成热用户室内温度不达标的，供热单位不承担责任：
> （一）室内供热设施不能正常使用的；
> （二）热用户擅自更改房屋结构或者室内供热设施、增加房屋面积的；
> （三）室内装修不符合相关标准或者其他设施严重遮挡散热器，影响供热效果的；
> （四）热用户拒绝、阻挠供热单位正常检修、抢修的；
> （五）热用户未采取正常保温措施的；
> （六）因政府实施统一停水、停电管控或者相关市政公用企业突发不可预见故障，供热单位已采取应急处置措施仍无法正常供热的；
> （七）其他不属于供热单位责任的情形。

[第 20 条 · 室内温度不达标时的供热单位免责 · 查看 Lean 形式化](海南藏族自治州城镇集中供热条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 室内温度不达标时的供热单位免责。免责事由须造成温度不达标。政府统一停水停电管控或公用企业突发不可预见故障，还须满足已应急处置仍无法正常供热 -/
def heatProviderExempt
    (belowStandard unusableIndoorFacilities unauthorizedChanges
      noncompliantDecorationAffectingHeat obstructedMaintenance inadequateInsulation
      publicInterruption emergencyResponse stillUnableToHeat otherNonProviderCause : Bool) : Bool :=
  belowStandard &&
    (unusableIndoorFacilities || unauthorizedChanges || noncompliantDecorationAffectingHeat ||
     obstructedMaintenance || inadequateInsulation ||
     (publicInterruption && emergencyResponse && stillUnableToHeat) || otherNonProviderCause)

theorem interruptionRequiresEmergencyResponse (unable : Bool) :
    heatProviderExempt true false false false false false true false unable false = false := by
  rfl

example : heatProviderExempt true false false false false false true true true false = true := by decide
example : heatProviderExempt true false false false false false true true false false = false := by decide
```

</details>

### [海南藏族自治州快递市场管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea)

索引公布日 2026-10-12，施行日 2026-12-01。

> 第九条　自治州、县人民政府及其有关部门应当加快培育数字寄递新业态新模式，推动快递业数字化发展，提升寄递科技水平。
> 鼓励经营快递业务的企业合规使用无人快递车、无人机等运载工具，推广应用智能快件箱、智能安检、自动化分拣等设备。

[第 9 条 · 数字寄递发展职责 · 查看 Lean 形式化](海南藏族自治州快递市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 数字寄递发展职责。自治州、县政府及其有关部门应推进数字寄递业态培育和快递业数字化发展。 -/
def digitalDeliveryDevelopmentDuty (prefecture county relevantDepartment : Bool) : Bool :=
  prefecture || county || relevantDepartment

theorem relevantDepartmentDevelopsDigitalDelivery (prefecture county : Bool) :
    digitalDeliveryDevelopmentDuty prefecture county true = true := by
  cases prefecture <;> cases county <;> rfl

example : digitalDeliveryDevelopmentDuty false true false = true := rfl
example : digitalDeliveryDevelopmentDuty false false false = false := rfl
```

</details>

> 第十七条　经营快递业务的企业应当落实安全生产责任制，建立健全寄递安全制度，及时消除寄递安全事故隐患。经营快递业务的企业收寄快件和快递用户交寄快件，应当遵守国家有关禁止寄递或者限制寄递物品的规定。
> 经营快递业务的企业发现快递用户交寄禁止寄递物品的，应当拒绝收寄；发现已经收寄的快件中有疑似禁止寄递物品的，立即停止分拣、运输、投递。对快件中依法应当没收、销毁或者可能涉及违法犯罪的物品，经营快递业务的企业应当立即向有关部门报告并配合调查处理；对其他禁止寄递物品以及限制寄递物品，应当按照国家有关规定处理。

[第 17 条 · 报告和配合调查义务 · 查看 Lean 形式化](海南藏族自治州快递市场管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报告和配合调查义务。快件中物品依法应当没收、销毁或可能涉及违法犯罪时，经营快递业务的企业应立即报告并配合调查。 -/
def postalReportingAndCooperationRequired
    (courierOperator confiscationRequired destructionRequired possibleOffence : Bool) : Bool :=
  courierOperator && (confiscationRequired || destructionRequired || possibleOffence)

theorem suspectedOffenceTriggersPostalReporting (confiscation destruction : Bool) :
    postalReportingAndCooperationRequired true confiscation destruction true = true := by
  cases confiscation <;> cases destruction <;> rfl

example : postalReportingAndCooperationRequired true true false false = true := rfl
example : postalReportingAndCooperationRequired true false false false = false := rfl
```

</details>

> 第二十四条　本条例自2026年12月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [海南藏族自治州水库库区管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f)

索引公布日 2026-08-20，施行日 2026-11-01。

> 第一条　为了加强水库库区管理和保护，保障人民生命财产安全，维护水库库区生态环境，合理开发利用水库库区资源，推动经济社会高质量、可持续发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国黄河保护法》等法律、法规，结合自治州实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](海南藏族自治州水库库区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。条例同时涵盖安全保障与库区生态维护目的。 -/
def reservoirPurposes (protectSafety protectEcology : Bool) : Bool :=
  protectSafety && protectEcology

theorem reservoirPurposesNeedEcologicalProtection (safety : Bool) :
    reservoirPurposes safety false = false := by
  cases safety <;> rfl

example : reservoirPurposes true true = true := rfl
example : reservoirPurposes true false = false := rfl
```

</details>

> 第十六条　水库集水区域所在地的县、乡（镇）人民政府应当推广使用绿色、高效农业生产技术，科学合理施用化肥、农药，提高农业废弃物综合利用率，防治农业面源污染。

[第 16 条 · 库区集水区域农业治理 · 查看 Lean 形式化](海南藏族自治州水库库区管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 库区集水区域农业治理。集水区域所在地的县政府和乡镇政府均承担推广绿色高效农业技术的职责。 -/
def greenAgriculturePromotionDuty (inCatchment county township : Bool) : Bool :=
  inCatchment && (county || township)

theorem localCountyPromotesGreenAgriculture (township : Bool) :
    greenAgriculturePromotionDuty true true township = true := rfl

example : greenAgriculturePromotionDuty true false true = true := rfl
example : greenAgriculturePromotionDuty false true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [海南藏族自治州不可降解塑料制品管理条例](原文/海南藏族自治州不可降解塑料制品管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae57d75f3c0c) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 报批后单项程序核对](条文补录14801.lean#L12) · [9](海南藏族自治州不可降解塑料制品管理条例.lean#L11) · [10](海南藏族自治州不可降解塑料制品管理条例.lean#L28) · [第 11 条 · 及时办理](条文补录1201.lean#L13) · [第 12 条 · 逐年办理](条文补录1201.lean#L26) · [第 13 条 · 条件义务](条文补录401.lean#L15) · [14](海南藏族自治州不可降解塑料制品管理条例.lean#L43) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 会同办理](条文补录1201.lean#L39) · [第 17 条 · 加强工作](条文补录1701.lean#L25) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 并列四项任务](条文补录1101.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L16) · [第 22 条 · 并列两项任务](条文补录1101.lean#L26) · [第 23 条 · 并列两项任务](条文补录1101.lean#L39) · [24](海南藏族自治州不可降解塑料制品管理条例.lean#L58) · [第 25 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 26 条 · 社会公开](条文补录1201.lean#L52) · [第 27 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 28 条 · 罚款区间](数值规则.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L14) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L28) |
| [海南藏族自治州人民代表大会及其常务委员会立法条例](原文/海南藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 10 条 · 并列行为核对](条文补录2301.lean#L12) · [第 11 条 · 行使条件与依据](条文补录2101.lean#L12) · [12](海南藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 办理程度核对](条文补录2501.lean#L13) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 并列行为核对](条文补录2301.lean#L26) · [第 19 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 25 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [26](海南藏族自治州人民代表大会及其常务委员会立法条例.lean#L27) · [第 27 条 · 报告报送要求](条文补录2401.lean#L11) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L28) · [第 34 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 35 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 38 条 · 条件义务](条文补录401.lean#L41) · [第 39 条 · 阶段义务](条文补录501.lean#L15) · [第 40 条 · 阶段义务](条文补录501.lean#L28) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [第 42 条 · 数量下限](条文补录101.lean#L26) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 45 条 · 过半数](条文补录101.lean#L37) · [第 46 条 · 可选办理方式](条文补录3101.lean#L40) · [第 47 条 · 可选决策程序](条文补录3101.lean#L54) · [第 48 条 · 经准许或通过后的事项时序](条文补录11201.lean#L48) · [第 49 条 · 分句条件义务](条文补录601.lean#L14) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 51 条 · 过半数](条文补录101.lean#L52) · [第 52 条 · 义务](行为规范001.lean#L23) · [第 53 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [第 55 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 56 条 · 期限余量](数值规则.lean#L25) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 60 条 · 义务](行为规范001.lean#L27) · [第 61 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 62 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 63 条 · 义务](行为规范001.lean#L31) · [第 64 条 · 及时办理](条文补录1201.lean#L65) · [第 65 条 · 何时开始施行](条文补录14201.lean#L14) |
| [海南藏族自治州促进清洁能源产业发展条例](原文/海南藏族自治州促进清洁能源产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f0759d85d0323) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [2](海南藏族自治州促进清洁能源产业发展条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 规定要求核对](条文补录1401.lean#L26) · [第 8 条 · 加强工作](条文补录1701.lean#L38) · [第 9 条 · 办理程度核对](条文补录2501.lean#L39) · [第 10 条 · 支持职责核对](条文补录2801.lean#L39) · [11](海南藏族自治州促进清洁能源产业发展条例.lean#L26) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L13) · [14](海南藏族自治州促进清洁能源产业发展条例.lean#L43) · [第 15 条 · 并列四项任务](条文补录1101.lean#L52) · [第 16 条 · 并列五项任务](条文补录1101.lean#L65) · [第 17 条 · 制定文件](条文补录1601.lean#L38) · [第 18 条 · 会同办理](条文补录1201.lean#L78) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 20 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 21 条 · 并列四项任务](条文补录1101.lean#L78) · [第 22 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 23 条 · 并列两项任务](条文补录1101.lean#L91) · [第 24 条 · 并列三项任务](条文补录1101.lean#L104) · [第 25 条 · 推进职责核对](条文补录2801.lean#L52) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 30 条 · 支持事项](条文补录1501.lean#L12) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 33 条 · 加强工作](条文补录1701.lean#L51) · [第 34 条 · 何时开始施行](条文补录001.lean#L41) |
| [海南藏族自治州城镇集中供热条例](原文/海南藏族自治州城镇集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047834ce4379c) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L38) · [第 7 条 · 并列三项任务](条文补录1101.lean#L117) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 期限余量](数值规则.lean#L38) · [第 11 条 · 并列两项任务](条文补录1101.lean#L130) · [第 12 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 13 条 · 数量下限](条文补录101.lean#L66) · [第 14 条 · 签署事项核对](条文补录3001.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L42) · [第 16 条 · 禁止行为](条文补录001.lean#L54) · [17](海南藏族自治州城镇集中供热条例.lean#L11) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 分句条件义务](条文补录601.lean#L40) · [20](海南藏族自治州城镇集中供热条例.lean#L40) · [第 21 条 · 社会公开](条文补录1201.lean#L91) · [第 22 条 · 义务](行为规范001.lean#L46) · [第 23 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 24 条 · 会同职责核对](条文补录2801.lean#L78) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 26 条 · 工作日数余量](条文补录001.lean#L74) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 加强工作](条文补录1701.lean#L64) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L50) · [第 31 条 · 普遍禁止](条文补录701.lean#L14) · [第 32 条 · 禁止行为](条文补录001.lean#L88) · [第 33 条 · 禁止行为](条文补录001.lean#L106) · [第 34 条 · 罚款区间](条文补录001.lean#L125) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 36 条 · 责任转致核对](条文补录3301.lean#L26) · [第 37 条 · 义务](行为规范001.lean#L54) · [第 38 条 · 何时开始施行](条文补录001.lean#L146) |
| [海南藏族自治州快递市场管理条例](原文/海南藏族自治州快递市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 普遍禁止](条文补录701.lean#L27) · [第 4 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 并列三项任务](条文补录1101.lean#L143) · [第 7 条 · 统筹推进职责核对](条文补录2801.lean#L91) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [9](海南藏族自治州快递市场管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 加强工作](条文补录1701.lean#L77) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 15 条 · 可选行为记录](条文补录9901.lean#L12) · [第 16 条 · 规定要求核对](条文补录1401.lean#L52) · [17](海南藏族自治州快递市场管理条例.lean#L27) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 19 条 · 日数余量](条文补录001.lean#L159) · [第 20 条 · 义务](行为规范001.lean#L65) · [第 21 条 · 义务](行为规范001.lean#L69) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 责任转致核对](条文补录3301.lean#L40) · [24](施行日期.lean#L1) |
| [海南藏族自治州水库库区管理条例](原文/海南藏族自治州水库库区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0476db642357f) | 28 | [1](海南藏族自治州水库库区管理条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 组织实施主体](条文补录2201.lean#L12) · [第 6 条 · 并列义务](条文补录401.lean#L80) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L76) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L80) · [第 11 条 · 会同办理](条文补录1201.lean#L117) · [第 12 条 · 义务](行为规范001.lean#L84) · [第 13 条 · 禁止行为](条文补录001.lean#L175) · [第 14 条 · 条件禁止](条文补录401.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L88) · [16](海南藏族自治州水库库区管理条例.lean#L26) · [第 17 条 · 加强工作](条文补录1701.lean#L90) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 19 条 · 分句条件义务](条文补录601.lean#L66) · [第 20 条 · 规定要求核对](条文补录1401.lean#L65) · [第 21 条 · 分句条件义务](条文补录601.lean#L79) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 23 条 · 阶段义务](条文补录501.lean#L41) · [第 24 条 · 会同办理](条文补录1201.lean#L130) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 26 条 · 责任转致核对](条文补录3301.lean#L54) · [第 27 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 28 条 · 何时开始施行](条文补录001.lean#L192) |

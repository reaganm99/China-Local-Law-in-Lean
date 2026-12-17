# 上饶市地方性法规

[返回江西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 501 / 501 个可计条号，其中 490 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [上饶市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa)

索引公布日 2024-06-19，施行日 2024-06-19。

> 第四十二条　物业服务企业应当提供下列基本服务项目，并作为物业服务合同约定的内容：
> （一）电梯、消防设施、人防工程、防雷装置、安全防范设施等特殊设施设备的安全运行、校验检修、维护保养；
> （二）公共绿地、道路、场所等共用部位的养护、管理；
> （三）公共照明、健身设施等共用设施设备的使用管理和维修养护；
> （四）疏散通道、安全出口和消防车通道管理，车辆行驶和停放管理；
> （五）二次供水水箱（水池）定期清洗、消毒和水质检测；
> （六）环境卫生清扫保洁，病媒生物防制；
> （七）物业管理区域外来人员和车辆登记管理，二十四小时安保值班和定期巡逻，监控视频实时监视并留存图像信息三十日以上；
> （八）物业装饰装修活动管理；
> （九）对违反法律法规、管理规约规定的行为进行劝阻、报告，对物业使用纠纷进行调解；
> （十）物业共用部位、共用设施设备维修、改造费用的账务管理；
> （十一）治安和消防等安全防范、公共秩序维护等事项的协助管理服务。

[第 42 条 · 物业服务企业的基本服务及合同约定，节选第（二）（三）（八）（九）（十）项及第（四）项车辆管理部分 · 查看 Lean 形式化](上饶市住宅物业管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务企业的基本服务及合同约定，节选第（二）（三）（八）（九）（十）项及第（四）项车辆管理部分。共同部位养护管理、共用设备使用管理与维修养护、车辆行驶停放管理、装修管理、违规劝阻报告、物业使用纠纷调解和相关维修改造费用账务管理，应当提供且作为物业服务合同内容 -/
inductive BasicPropertyService where
  | commonAreaMaintenanceAndManagement
  | sharedEquipmentUseManagementAndMaintenance
  | vehicleTravelAndParkingManagement
  | decorationAndRenovationManagement
  | discourageAndReportViolations
  | mediatePropertyUseDisputes
  | accountsForSharedRepairAndRenovation
  deriving DecidableEq

def modeledPropertyServices : List BasicPropertyService :=
  [.commonAreaMaintenanceAndManagement, .sharedEquipmentUseManagementAndMaintenance,
   .vehicleTravelAndParkingManagement, .decorationAndRenovationManagement,
   .discourageAndReportViolations, .mediatePropertyUseDisputes, .accountsForSharedRepairAndRenovation]

def modeledPropertyServiceCompliance
    (provided contracted : BasicPropertyService → Bool) : Bool :=
  modeledPropertyServices.all (fun service => provided service && contracted service)

theorem commonAreaMaintenanceMustBeContracted :
    modeledPropertyServiceCompliance (fun _ => true)
      (fun service => decide (service ≠ .commonAreaMaintenanceAndManagement)) = false := by decide

example : modeledPropertyServiceCompliance (fun _ => true) (fun _ => true) = true := by decide
example : modeledPropertyServiceCompliance
    (fun service => decide (service ≠ .mediatePropertyUseDisputes)) (fun _ => true) = false := by decide
```

</details>

> 第七十二条　市、县（市、区）人民政府应当建立物业管理联席会议制度，召集住房和城乡建设、城市管理、公安等部门，街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会、业主代表和物业服务企业等方面的代表召开物业管理联席会议，研究解决物业管理工作中的下列重大问题：
> （一）业主委员会未依法履行职责的问题；
> （二）业主委员会换届过程中出现的问题；
> （三）履行物业服务合同中出现的重大问题；
> （四）物业服务企业在退出和交接过程中出现的问题；
> （五）物业管理与相关专业经营单位协调和配合的问题；
> （六）需要协调解决的其他物业管理问题。

[第 72 条 · 物业管理联席会议所处理的重大问题 · 查看 Lean 形式化](上饶市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理联席会议所处理的重大问题。市、县（市、区）政府建立联席会议制度。本模型列明会议研究解决的重大问题，包括需要协调解决的其他物业管理问题 -/
def propertyMeetingScope
    (isMajor committeeDuty committeeElection contract handover serviceProvider otherCoordination : Bool) : Bool :=
  isMajor && (committeeDuty || committeeElection || contract || handover || serviceProvider || otherCoordination)

theorem contractOrHandoverIssueInMeetingScope
    (duty election contract handover provider other : Bool)
    (issue : contract = true ∨ handover = true) :
    propertyMeetingScope true duty election contract handover provider other = true := by
  rcases issue with h | h <;> simp [propertyMeetingScope, h]

example : propertyMeetingScope true false false false false false true = true := by decide
example : propertyMeetingScope false false false true false false false = false := by decide
```

</details>

> 第八十六条　上饶经济技术开发区、三清山风景名胜区和上饶高铁经济试验区的管理机构在辖区范围内履行对物业管理活动的监督管理职责。

[第 86 条 · 三个指定区域内物业管理监督 · 查看 Lean 形式化](上饶市住宅物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三个指定区域内物业管理监督。三个指定区域的管理机构在各自辖区内承担物业管理活动的监督管理职责 -/
inductive PropertyOversightArea where
  | economicDevelopment
  | sanqingMountain
  | highSpeedRailEconomicPilot
  deriving DecidableEq

def areaAgencyHasOversight
    (agencyArea activityArea : PropertyOversightArea) (propertyManagementActivity : Bool) : Bool :=
  decide (agencyArea = activityArea) && propertyManagementActivity

theorem jurisdictionAloneDoesNotTriggerArticle86 (area : PropertyOversightArea) :
    areaAgencyHasOversight area area false = false := by simp [areaAgencyHasOversight]

example : areaAgencyHasOversight .sanqingMountain .sanqingMountain true = true := by decide
example : areaAgencyHasOversight .economicDevelopment .sanqingMountain true = false := by decide
```

</details>

### [上饶市历史建筑保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a)

索引公布日 2019-04-26，施行日 2019-05-01。

> 第三十三条　在历史建筑保护范围内，不得进行与历史建筑保护无关的工程建设或者爆破、钻探、挖掘等作业。
> 因特殊情况需要在保护范围内进行与历史建筑保护无关的工程建设或者爆破、钻探、挖掘等作业的，建设单位或者施工单位应当制定具体保护方案，保证历史建筑的安全，并依法办理审批手续。有关部门在批准前应当征得同级住房和城乡建设主管部门的同意。

[第 33 条 · 保护范围内无关工程建设的审批程序 · 查看 Lean 形式化](上饶市历史建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内无关工程建设的审批程序。特殊情况确需在保护范围内实施与历史建筑保护无关的工程建设时，有关部门应在批准前征得同级住房和城乡建设主管部门同意 -/
def unrelatedConstructionApprovalConditionsMet
    (inProtectionArea unrelatedToProtection requiredBySpecialCircumstances
     protectionPlan buildingSafety priorHousingConsent : Bool) : Bool :=
  !(inProtectionArea && unrelatedToProtection) ||
    (requiredBySpecialCircumstances && protectionPlan && buildingSafety && priorHousingConsent)

theorem unrelatedConstructionFailsApprovalConditionsWithoutPriorConsent
    (protectionPlan buildingSafety : Bool) :
    unrelatedConstructionApprovalConditionsMet true true true protectionPlan buildingSafety false = false := by
  cases protectionPlan <;> cases buildingSafety <;> decide

example : unrelatedConstructionApprovalConditionsMet true true true true true true = true := by decide
example : unrelatedConstructionApprovalConditionsMet true true false true true true = false := by decide
```

</details>

### [上饶市噪声污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7)

索引公布日 2024-04-16，施行日 2024-05-01。

> 第十条　生态环境主管部门会同公安机关根据声环境保护的需要，可以在医院、学校等噪声敏感建筑物周边划定禁止机动车行驶和使用喇叭等声响装置的路段和时间，向社会公告，并由公安机关交通管理部门依法设置相关标志、标线。

[第 10 条 · 噪声敏感建筑物周边的禁行禁鸣路段及时间 · 查看 Lean 形式化](上饶市噪声污染防治条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声敏感建筑物周边的禁行禁鸣路段及时间。生态环境主管部门会同公安机关根据保护需要可以划定周边禁行禁鸣路段及时间，划定后向社会公告并由公安机关交通管理部门依法设置标志、标线 -/
def noiseRestrictionAvailable (nearSensitiveBuilding protectionNeeded jointDesignation : Bool) : Bool :=
  nearSensitiveBuilding && protectionNeeded && jointDesignation

def noiseRestrictionImplementation (designated publiclyAnnounced lawfullySignedAndMarked : Bool) : Bool :=
  !designated || (publiclyAnnounced && lawfullySignedAndMarked)

theorem mayDesignateNoiseRestriction : noiseRestrictionAvailable true true true = true := by decide

theorem designationRequiresAnnouncement :
    noiseRestrictionImplementation true false true = false := by decide

example : noiseRestrictionAvailable true false true = false := by decide
example : noiseRestrictionAvailable true true false = false := by decide
example : noiseRestrictionImplementation true true true = true := by decide
example : noiseRestrictionImplementation true true false = false := by decide
```

</details>

> 第十二条　机动车、非机动车防盗报警装置应当规范安装、合理使用，避免防盗报警装置长时间鸣响干扰他人正常生活、工作和学习。

[第 12 条 · 机动车和非机动车防盗报警装置的噪声干扰 · 查看 Lean 形式化](上饶市噪声污染防治条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机动车和非机动车防盗报警装置的噪声干扰。规范安装、合理使用，并避免装置长时间鸣响干扰正常生活、工作和学习。安装及使用是否合规范由外部给定 -/
inductive AlarmVehicle where
  | motor | nonMotor

def alarmRule (_vehicle : AlarmVehicle)
    (properInstallation reasonableUse prolongedSound disruptsLife disruptsWork disruptsStudy : Bool) : Bool :=
  properInstallation && reasonableUse &&
    !(prolongedSound && (disruptsLife || disruptsWork || disruptsStudy))

theorem extendedAlarmInterferenceFails (vehicle : AlarmVehicle) :
    alarmRule vehicle true true true false false true = false := by cases vehicle <;> decide

example : alarmRule .nonMotor true true false false false false = true := by decide
example : alarmRule .motor false true false false false false = false := by decide
```

</details>

> 第二十八条　违反本条例规定，商场超市、餐饮服务等商业经营场所使用设备、设施产生噪声超过噪声排放标准的，由市场监督管理部门依法处罚。
> 违反本条例规定，游艺、歌舞等营业性文化娱乐场所使用设备、设施产生噪声超过噪声排放标准的，由文化主管部门依法处罚。

[第 28 条 · 经营场所设备设施噪声超标的处罚机关 · 查看 Lean 形式化](上饶市噪声污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营场所设备设施噪声超标的处罚机关。基于条例违法、设备设施产生噪声且超过排放标准的事实，商业经营场所由市场监督管理部门依法处罚，营业性文化娱乐场所由文化主管部门依法处罚 -/
inductive NoiseVenue where
  | commercial
  | culturalEntertainment

inductive NoisePenaltyAuthority where
  | marketRegulation
  | culture
  deriving DecidableEq

def noisePenaltyAuthority
    (venue : NoiseVenue) (violatesOrdinance equipmentNoise exceedsStandard : Bool) :
    Option NoisePenaltyAuthority :=
  if violatesOrdinance && equipmentNoise && exceedsStandard then
    some (match venue with
      | .commercial => .marketRegulation
      | .culturalEntertainment => .culture)
  else none

theorem excessEquipmentNoiseRoutesByVenue (venue : NoiseVenue) (unlawful : Bool)
    (established : unlawful = true) :
    noisePenaltyAuthority venue unlawful true true =
      some (match venue with
        | .commercial => .marketRegulation
        | .culturalEntertainment => .culture) := by
  simp [noisePenaltyAuthority, established]

example : noisePenaltyAuthority .culturalEntertainment true true true = some .culture := by decide
example : noisePenaltyAuthority .commercial true true false = none := by decide
```

</details>

> 第三十二条　本条例所称噪声污染，是指超过噪声排放标准或者未依法采取防控措施产生噪声，并干扰他人正常生活、工作和学习的现象。
> 本条例所称噪声敏感建筑物，是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。

[第 32 条 · 噪声污染定义第一款 · 查看 Lean 形式化](上饶市噪声污染防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 噪声污染定义第一款。超过噪声排放标准，或者未依法采取防控措施而产生噪声，还须干扰他人正常生活、工作和学习 -/
def constitutesNoisePollution
    (exceedsStandard noiseFromMissingRequiredControls interferesWithOthers : Bool) : Bool :=
  (exceedsStandard || noiseFromMissingRequiredControls) && interferesWithOthers

theorem noiseWithoutInterferenceIsNotPollution (exceeds missingControls : Bool) :
    constitutesNoisePollution exceeds missingControls false = false := by
  simp [constitutesNoisePollution]

example : constitutesNoisePollution false true true = true := by decide
example : constitutesNoisePollution true false false = false := by decide
```

</details>

### [上饶市城市管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3)

索引公布日 2017-12-15，施行日 2018-01-01。

> 第二十一条　任何单位和个人未经批准，不得实施下列行为：
> 1.  改变建筑物使用性质、主体结构、层数和面积；
> （二）改变建筑物外观、原有门窗位置大小或者在外墙面开门、开窗；
> （三）下挖建筑物内底层地面、封堵建筑物公共区域。

[第 21 条 · 建筑变更审批 · 查看 Lean 形式化](上饶市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑变更审批。列举行为在未经批准时受本条禁止 -/
def prohibitedBuildingChange (changesUseOrStructure changesExterior excavatesOrBlocks approved : Bool) : Bool :=
  (changesUseOrStructure || changesExterior || excavatesOrBlocks) && !approved

theorem approvedChangeNotProhibitedByArticle21 (interior exterior ground : Bool) :
    prohibitedBuildingChange interior exterior ground true = false := by
  simp [prohibitedBuildingChange]

example : prohibitedBuildingChange false true false false = true := by decide
example : prohibitedBuildingChange false true false true = false := by decide
```

</details>

> 第二十七条　禁止下列破坏公共排水设施的行为：
> 1.  堵塞、占压、拆卸、移动、挖掘公共排水设施；
> 2.  向公共排水设施倾倒垃圾、渣水、施工泥浆等废弃物；
> （三）在雨水、污水分流地区将污水排入雨水管网；
> （四）其他破坏公共排水设施的行为。

[第 27 条 · 公共排水设施及雨污分流地区的雨水管网 · 查看 Lean 形式化](上饶市城市管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共排水设施及雨污分流地区的雨水管网。列举破坏排水设施的行为，另包含向公共排水设施倾倒废弃物、雨污分流地区将污水排入雨水管网及其他破坏行为 -/
inductive PublicDrainageConduct where
  | block | occupyOrPress | dismantle | move | excavate | dumpWaste
  | sewageIntoStormSewer (separatedArea : Bool)
  | otherDamage | other

def drainageConductProhibited : PublicDrainageConduct → Bool
  | .sewageIntoStormSewer separatedArea => separatedArea
  | .other => false
  | _ => true

theorem separatedStormSewerDischargeProhibited :
    drainageConductProhibited (.sewageIntoStormSewer true) = true := by decide

example : drainageConductProhibited (.sewageIntoStormSewer false) = false := by decide
example : drainageConductProhibited .dumpWaste = true := by decide
```

</details>

> 第四十九条　禁止下列造成环境污染的行为：
> 1.  对树木、花草喷洒剧毒、高毒农药；
> （二）露天焚烧秸秆、落叶等产生烟尘污染的物质；
> （三）焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质；
> （四）在县级以上人民政府禁止的时段和区域内燃放烟花爆竹。

[第 49 条 · 污染行为，第一项农药毒性按既定类别输入 · 查看 Lean 形式化](上饶市城市管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污染行为，第一项农药毒性按既定类别输入。禁止对树木花草喷洒剧毒、高毒农药，露天焚烧产生烟尘污染的物质，焚烧列举物质或其他产生有毒有害烟尘和恶臭气体的物质，以及在县级以上政府禁止的时段和区域内燃放烟花爆竹 -/
inductive PollutingConduct where
  | sprayPlants (extremeOrHighToxicity : Bool)
  | openBurning (causesSmokePollution : Bool)
  | burning (listedMaterial toxicHarmfulSmokeAndOdor : Bool)
  | fireworks (countyLevelOrAbove prohibitedTime prohibitedArea : Bool)

def pollutionProhibited : PollutingConduct → Bool
  | .sprayPlants toxic => toxic
  | .openBurning smoke => smoke
  | .burning listed smokeAndOdor => listed || smokeAndOdor
  | .fireworks government time area => government && time && area

theorem fireworksInRestrictedTimeAndAreaProhibited :
    pollutionProhibited (.fireworks true true true) = true := by decide

example : pollutionProhibited (.fireworks true true false) = false := by decide
example : pollutionProhibited (.openBurning true) = true := by decide
example : pollutionProhibited (.sprayPlants false) = false := by decide
```

</details>

> 第五十九条　县级以上人民政府城市管理主管部门在执法过程中发现违法行为无权处理的，应当在五个工作日内移送有权处理的部门。县级以上人民政府有关部门在执法过程中发现应当由城市管理主管部门处理的违法行为，应当在五个工作日内移送。涉及违法行为的材料和查封、扣押的财物等应当一并移送。

[第 59 条 · 执法移送 · 查看 Lean 形式化](上饶市城市管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法移送。城管发现无权处理的违法行为，或有关部门发现应由城管处理的违法行为时，五个工作日内移送，并一并移送相关材料和已采取措施涉及的财物等 -/
def transferComplies
    (cityAgencyLacksAuthority otherAgencyFindsCityCase attachmentsComplete : Bool)
    (workdays : Nat) : Prop :=
  (cityAgencyLacksAuthority = true ∨ otherAgencyFindsCityCase = true) →
    workdays ≤ 5 ∧ attachmentsComplete = true

theorem lateRequiredTransferFails (cityCase otherCase attachments : Bool) (workdays : Nat)
    (required : cityCase = true ∨ otherCase = true) (late : 5 < workdays) :
    ¬ transferComplies cityCase otherCase attachments workdays :=
  fun compliant => Nat.not_le_of_gt late (compliant required).1

example : transferComplies false true true 5 := fun _ => ⟨by decide, rfl⟩
example : ¬ transferComplies true false true 6 :=
  lateRequiredTransferFails true false true 6 (Or.inl rfl) (by decide)
```

</details>

### [上饶市婺源传统风貌保护传承条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93)

索引公布日 2025-08-15，施行日 2025-10-01。

> 第二十五条　国家机关及其工作人员在婺源传统风貌保护、传承及其监督管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 25 条 · 传统风貌保护传承工作的处分 · 查看 Lean 形式化](上饶市婺源传统风貌保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统风貌保护传承工作的处分。国家机关及其工作人员在婺源传统风貌保护、传承及其监督管理工作中有列举行为之一且尚不构成犯罪时，对直接负责的主管人员和其他直接责任人员依法给予处分 -/
inductive ResponsibleRole where
  | directlyResponsibleSupervisor
  | otherDirectlyResponsiblePerson
  | otherPerson

def subjectToDiscipline
    (inCoveredWorkByStateOrganOrStaff abuseOfPower neglectOfDuty malpracticeForPersonalGain
     constitutesCrime : Bool) (role : ResponsibleRole) : Bool :=
  inCoveredWorkByStateOrganOrStaff &&
    (abuseOfPower || neglectOfDuty || malpracticeForPersonalGain) &&
    !constitutesCrime &&
    (match role with
     | .directlyResponsibleSupervisor | .otherDirectlyResponsiblePerson => true
     | .otherPerson => false)

theorem listedNoncriminalMisconductTriggersDisciplineForBothResponsibleRoles
    (abuseOfPower neglectOfDuty malpracticeForPersonalGain : Bool)
    (h : (abuseOfPower || neglectOfDuty || malpracticeForPersonalGain) = true) :
    subjectToDiscipline true abuseOfPower neglectOfDuty malpracticeForPersonalGain false
        .directlyResponsibleSupervisor = true ∧
    subjectToDiscipline true abuseOfPower neglectOfDuty malpracticeForPersonalGain false
        .otherDirectlyResponsiblePerson = true := by
  simp [subjectToDiscipline, h]

example : subjectToDiscipline true false true false false .otherDirectlyResponsiblePerson = true := by decide
example : subjectToDiscipline true false true false true .otherDirectlyResponsiblePerson = false := by decide
example : subjectToDiscipline true false true false false .otherPerson = false := by decide
```

</details>

### [上饶市弋阳腔保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a)

索引公布日 2024-10-11，施行日 2025-01-01。

> 第十六条　市、弋阳县人民政府文化主管部门应当组织开展弋阳腔资源普查，做好相关史料、实物的搜集、整理、研究，发掘、抢救濒临失传的剧目、剧本、声腔、曲牌、音乐以及相关技艺。
> 弋阳县人民政府文化主管部门应当建立弋阳腔数据库和信息共享交流平台，采用文字、录音、录像等形式，对弋阳腔进行真实记录、展示和传播。除依法应当保密的外，弋阳腔档案以及相关数据信息应当公开。

[第 16 条 · 第二款档案和相关数据信息的公开 · 查看 Lean 形式化](上饶市弋阳腔保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款档案和相关数据信息的公开。弋阳腔档案和相关数据应公开，依法应当保密者除外 -/
inductive YiyangRecordKind where
  | archive
  | relatedData
  | other

def yiyangDisclosureRequired (kind : YiyangRecordKind) (legallyConfidential : Bool) : Bool :=
  match kind with
  | .archive | .relatedData => !legallyConfidential
  | .other => false

theorem requiredConfidentialityExceptsArchive :
    yiyangDisclosureRequired .archive true = false := by
  decide

example : yiyangDisclosureRequired .relatedData false = true := by decide
example : yiyangDisclosureRequired .relatedData true = false := by decide
```

</details>

### [上饶市燃气安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9)

索引公布日 2023-04-19，施行日 2023-05-01。

> 第五条　市、县（市、区）人民政府城市管理部门负责本行政区域内的燃气管理工作，组织编制和实施燃气发展规划，建立完善相关管理制度，开展燃气经营企业安全运行的综合评价。
> 市、县（市、区）人民政府有关部门在各自职责范围内，负责下列燃气安全管理工作：
> （一）应急管理部门负责履行安全生产综合监管职能，依法指导、协调和监督负有燃气管理职责的部门安全生产监督管理工作；根据授权或者委托，组织开展燃气事故调查。
> （二）市场监督管理部门负责对压力容器、压力管道的安全监管，依法实施气瓶充装许可；依法查处销售不合格燃气器具的行为；推动充装单位建设气瓶质量安全追溯系统，确保充装人员以及气瓶检验情况等信息清晰可追溯。
> （三）交通运输主管部门负责对从事燃气运输的危险货物运输企业、车辆、船舶的监管，按照职责对燃气经道路、水路等运输环节进行管控，依法打击车辆、船舶非法运输燃气的行为。
> （四）公安机关配合有关部门指导、督促燃气经营者落实单位内部安全防范措施和开展燃气安全整治；负责危险货物运输车辆的通行秩序管理。
> （五）发展改革主管部门负责城市供气设施项目核准工作，牵头协调天然气产供储销体系建设。
> （六）工业和信息化主管部门负责民爆、军工、民机、民船等行业的用气监管，督促加强用气管理，落实安全防范措施。
> （七）自然资源主管部门负责统筹保障燃气用地工作，统筹燃气建设场（站）的规划、选址工作。
> （八）住房和城乡建设主管部门负责对燃气建设工程项目的质量安全监管、消防设计审查和消防验收（备案）、施工许可管理和竣工验收（备案）。
> （九）商务主管部门配合督促使用瓶装液化石油气的餐饮经营者加强安全管理，落实安全防范措施。
> （十）消防救援机构会同有关部门对燃气企业遵守消防法律、法规的情况依法进行监督检查；组织和指挥燃气火灾事故扑救工作，参加其它燃气灾害事故的应急救援处置。
> （十一）其他有关部门在各自职责范围内负责有关燃气安全管理工作。

[第 5 条 · 第一款城市管理部门规划职责 · 查看 Lean 形式化](上饶市燃气安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款城市管理部门规划职责。城市管理部门须组织编制并实施燃气发展规划 -/
def gasPlanDutyMet (organizedPreparation implemented : Bool) : Bool :=
  organizedPreparation && implemented

theorem gasPlanPreparationWithoutImplementation : gasPlanDutyMet true false = false := by
  decide

example : gasPlanDutyMet true true = true := by decide
example : gasPlanDutyMet false true = false := by decide
```

</details>

> 第八条　燃气经营者应当向燃气用户持续、稳定、安全供应符合国家标准的燃气，并履行下列安全管理责任：
> （一）建立安全生产责任制度，健全安全评估和风险管理体系；
> （二）制定本单位燃气安全事故应急预案，配备应急人员和必要的应急装备、器材，并定期组织演练；
> （三）配备专职安全管理人员，对从业人员进行安全生产教育和培训；
> （四）按照规定设置燃气设施的保护装置和安全警示标志；
> （五）对燃气设施进行巡查、检测、维修和维护，确保燃气设施的安全运行；
> （六）在存放和供应燃气的场所安装使用视频监控系统；
> （七）向社会公布抢险抢修电话，实行二十四小时值班制度；
> （八）法律、法规以及国家有关规定对燃气经营者的其他安全管理要求。

[第 8 条 · 第七项公开电话与值班制度 · 查看 Lean 形式化](上饶市燃气安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项公开电话与值班制度。公开抢险抢修电话并实行二十四小时值班 -/
def gasContactDutyMet (numberPublished roundTheClockDuty : Bool) : Bool :=
  numberPublished && roundTheClockDuty

theorem publishedNumberStillRequiresDuty : gasContactDutyMet true false = false := by
  decide

example : gasContactDutyMet true true = true := by decide
example : gasContactDutyMet false true = false := by decide
```

</details>

> 第九条　管道燃气经营者在经营活动中应当遵守下列规定：
> （一）建立并及时更新燃气管网地理信息系统。每年将燃气管网设施现状图报市、县（市、区）人民政府城市管理部门备案。
> （二）受理燃气用户开户申请的，对其用气场所、燃气设施、用气设备进行安全检查。
> （三）为燃气用户提供燃气安全使用手册，指导燃气用户安全使用燃气。
> （四）定期进行燃气安全检查。
> （五）法律、法规的其他规定。

[第 9 条 · 第一项现状图年度备案 · 查看 Lean 形式化](上饶市燃气安全管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项现状图年度备案。管道燃气经营者每年须向城市管理部门报送设施现状图备案 -/
def annualMapFilingMet (year : Nat) (filingYears : List Nat) : Bool :=
  filingYears.contains year

theorem priorFilingDoesNotMeetCurrentDuty (year : Nat) :
    annualMapFilingMet (year + 1) [year] = false := by
  simp [annualMapFilingMet]

example : annualMapFilingMet 2025 [2024, 2025] = true := by decide
example : annualMapFilingMet 2025 [2024] = false := by decide
```

</details>

> 第十六条　市、县（市、区）人民政府城市管理部门应当会同自然资源等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。燃气经营者应当为划定的燃气设施保护范围设置统一的安全警示标志。
> 在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
> （一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
> （二）进行爆破、取土等作业或者动用明火；
> （三）倾倒、排放腐蚀性物质；
> （四）放置易燃易爆危险物品或者种植深根植物；
> （五）其他危及燃气设施安全的活动。

[第 16 条 · 第一款划定及公开程序 · 查看 Lean 形式化](上饶市燃气安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款划定及公开程序。城市管理部门会同有关部门按照国家有关标准和规定划定范围并公布 -/
def protectionDesignationProcedureMet
    (jointlyDesignated conformsToNationalRules published : Bool) : Bool :=
  jointlyDesignated && conformsToNationalRules && published

theorem jointDesignationStillRequiresPublication (conformsToNationalRules : Bool) :
    protectionDesignationProcedureMet true conformsToNationalRules false = false := by
  cases conformsToNationalRules <;> decide

example : protectionDesignationProcedureMet true true true = true := by decide
example : protectionDesignationProcedureMet true false true = false := by decide
```

</details>

### [上饶市矿区生态修复与利用条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582)

索引公布日 2025-08-15，施行日 2025-10-01。

> 第十二条　在符合国土空间规划前提下，鼓励对生态修复后的矿区进行综合利用，因地制宜建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目，推动矿区生态修复与文化、旅游、体育、康养等产业融合发展。

[第 12 条 · 修复后的矿区综合利用 · 查看 Lean 形式化](上饶市矿区生态修复与利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 修复后的矿区综合利用。在符合国土空间规划的前提下，鼓励对生态修复后的矿区进行综合利用 -/
def encouragedComprehensiveUse (ecologicallyRestored conformsToSpatialPlan : Bool) : Bool :=
  ecologicallyRestored && conformsToSpatialPlan

theorem encouragedUseRequiresRestorationAndPlanConformity
    (ecologicallyRestored conformsToSpatialPlan : Bool)
    (h : encouragedComprehensiveUse ecologicallyRestored conformsToSpatialPlan = true) :
    ecologicallyRestored = true ∧ conformsToSpatialPlan = true := by
  simpa [encouragedComprehensiveUse] using h

example : encouragedComprehensiveUse true true = true := by decide
example : encouragedComprehensiveUse true false = false := by decide
```

</details>

### [上饶市立法条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4)

按索引 2017-05-31 公布版本，2017-05-31 施行。

> 第四十一条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会有关工作机构应当在市人民代表大会常务委员会会议后将法规草案及其说明等在上饶人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 41 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](上饶市立法条例.lean#L13)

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

> 第六十条　法规一般称为条例、规定、办法、实施办法、规则。

[第 60 条 · 法规通常名称 · 查看 Lean 形式化](上饶市立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规通常名称。条例、规定、办法、实施办法及规则均为本条通常称谓 -/
def ordinaryLegislativeTitle (ordinance provision measure implementationMeasure rule : Bool) : Bool :=
  ordinance || provision || measure || implementationMeasure || rule

theorem ordinaryLegislativeTitleBoundary :
    ordinaryLegislativeTitle true true true true true = true ∧ ordinaryLegislativeTitle false false false false false = false := by decide

example : ordinaryLegislativeTitle true true true true true = true := by decide
example : ordinaryLegislativeTitle false false false false false = false := by decide
```

</details>

### [上饶市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c)

索引公布日 2021-10-18，施行日 2022-01-01。

> 第九条　电动自行车、残疾人机动轮椅车经公安机关交通管理部门登记后，方可上道路行驶。不符合国家、省规定的电动自行车、残疾人机动轮椅车不予登记且不得上道路行驶。

[第 9 条 · 电动自行车和残疾人机动轮椅车 · 查看 Lean 形式化](上饶市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电动自行车和残疾人机动轮椅车。在所列两类车辆范围内，不符合国家或省规定的，不予登记且不得上道路行驶；符合规定的车辆也须先登记 -/
def registrationStandardsMet (meetsNational meetsProvincial : Bool) : Bool :=
  meetsNational && meetsProvincial

def roadUseRequirementsMet (meetsNational meetsProvincial registered : Bool) : Bool :=
  registrationStandardsMet meetsNational meetsProvincial && registered

theorem noncomplianceBlocksRegistrationAndRoadUse (national provincial registered : Bool)
    (fails : national = false ∨ provincial = false) :
    registrationStandardsMet national provincial = false ∧
      roadUseRequirementsMet national provincial registered = false := by
  rcases fails with h | h <;> simp [roadUseRequirementsMet, registrationStandardsMet, h]

example : roadUseRequirementsMet true true true = true := by decide
example : roadUseRequirementsMet true true false = false := by decide
```

</details>

> 第五十一条　公安机关交通管理部门依法拖移、扣留的车辆，不得收取拖移、停放保管费用，拖移、保管单位也不得向当事人收取费用。未在规定期限内接受处理，或者处理后不及时提取车辆的，逾期产生的车辆停放保管费用由当事人承担。

[第 51 条 · 依法拖移或扣留后的逾期停放保管 · 查看 Lean 形式化](上饶市道路交通安全条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法拖移或扣留后的逾期停放保管。未在期限内接受处理或处理后未及时提取的，当事人承担逾期产生的停放保管费用 -/
def storageChargeUnderOverdueException
    (lateAcceptance latePickup : Bool) (overdueStorageCost : Nat) : Nat :=
  if lateAcceptance || latePickup then overdueStorageCost else 0

theorem timelyCaseHasNoOverdueStorageCharge (cost : Nat) :
    storageChargeUnderOverdueException false false cost = 0 := rfl

example : storageChargeUnderOverdueException true false 180 = 180 := by decide
example : storageChargeUnderOverdueException false false 180 = 0 := by decide
```

</details>

> 第五十二条　公安机关交通管理勤务警务辅助人员可以在交通警察的带领或者监督下承担下列辅助工作：
> （一）协助维护道路交通秩序，劝阻纠正交通违法行为、采集交通违法信息；
> （二）协助维护交通事故现场秩序、安全，协助勘验现场，保护、清理事故现场，抢救受伤人员；
> （三）指导事故当事人快速处理财产损失交通事故；
> （四）协助监控、看管酒驾、毒驾等违法犯罪嫌疑人和交通肇事人员；
> （五）报告道路交通、治安情况和其他重要情况；
> （六）协助实施交通管制和路检路查；
> （七）协助开展交通安全宣传教育；
> （八）接受群众求助；
> （九）其他可以由勤务警务辅助人员协助开展的工作。

[第 52 条 · 公安机关交通管理勤务警务辅助人员，节选第（三）（七）（八）项 · 查看 Lean 形式化](上饶市道路交通安全条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安机关交通管理勤务警务辅助人员，节选第（三）（七）（八）项。由交通警察带领或监督时，可以指导财产损失交通事故当事人快处、协助开展交通安全宣传教育、接受群众求助 -/
inductive TrafficAuxiliaryTask where
  | guideRapidPropertyDamageAccidentHandling
  | assistTrafficSafetyEducation
  | receivePublicRequestsForHelp

def trafficAuxiliaryMayPerform (_task : TrafficAuxiliaryTask)
    (ledByTrafficPolice supervisedByTrafficPolice : Bool) : Bool :=
  ledByTrafficPolice || supervisedByTrafficPolice

theorem trafficAuxiliaryNeedsPoliceDirectionOrSupervision (task : TrafficAuxiliaryTask) :
    trafficAuxiliaryMayPerform task false false = false := by cases task <;> decide

example : trafficAuxiliaryMayPerform .guideRapidPropertyDamageAccidentHandling true false = true := by decide
example : trafficAuxiliaryMayPerform .assistTrafficSafetyEducation false true = true := by decide
example : trafficAuxiliaryMayPerform .receivePublicRequestsForHelp false false = false := by decide
```

</details>

### [上饶市公共体育设施管理办法](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1)

索引公布日 2025-12-15。

> 第十七条　本办法自2026年3月1日起施行。

[第 17 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [上饶市住宅物业管理条例](原文/上饶市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa) | 87 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 分句条件义务](条文补录601.lean#L14) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 日数余量](条文补录001.lean#L14) · [第 12 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 13 条 · 日数余量](条文补录001.lean#L28) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L48) · [第 18 条 · 日数余量](条文补录001.lean#L62) · [第 19 条 · 办理管理主体](条文补录2201.lean#L12) · [第 20 条 · 任一情形](条文补录001.lean#L77) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L31) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 24 条 · 数量下限](条文补录101.lean#L13) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 阶段义务](条文补录501.lean#L15) · [第 27 条 · 分项义务](条文补录301.lean#L56) · [第 28 条 · 日数余量](条文补录001.lean#L97) · [第 29 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 31 条 · 比例下限](条文补录101.lean#L26) · [第 32 条 · 任一情形](条文补录001.lean#L111) · [第 33 条 · 列举情形之一](条文补录301.lean#L80) · [第 34 条 · 日数余量](条文补录001.lean#L129) · [第 35 条 · 日数余量](条文补录001.lean#L149) · [第 36 条 · 列举情形之一](条文补录301.lean#L103) · [第 37 条 · 日数余量](条文补录001.lean#L164) · [第 38 条 · 条件义务](条文补录401.lean#L28) · [第 39 条 · 条件禁止](条文补录401.lean#L41) · [第 40 条 · 并列义务](条文补录401.lean#L54) · [第 41 条 · 日数余量](条文补录001.lean#L178) · [42](上饶市住宅物业管理条例.lean#L66) · [第 43 条 · 条件义务](条文补录401.lean#L67) · [第 44 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 45 条 · 义务](行为规范001.lean#L20) · [第 46 条 · 分项禁止](条文补录301.lean#L122) · [第 47 条 · 义务](行为规范001.lean#L24) · [第 48 条 · 义务与禁止](条文补录601.lean#L53) · [第 49 条 · 登记备案要求](条文补录2401.lean#L11) · [第 50 条 · 条件义务](条文补录401.lean#L80) · [第 51 条 · 条件义务](条文补录401.lean#L93) · [第 52 条 · 阶段禁止](条文补录501.lean#L28) · [第 53 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 54 条 · 并列两项任务](条文补录1101.lean#L13) · [第 55 条 · 阶段义务](条文补录501.lean#L41) · [第 56 条 · 条件禁止](条文补录401.lean#L106) · [第 57 条 · 阶段禁止](条文补录501.lean#L54) · [第 58 条 · 义务](行为规范001.lean#L28) · [第 59 条 · 数量上限](条文补录101.lean#L39) · [第 60 条 · 义务](行为规范001.lean#L32) · [第 61 条 · 条件义务](条文补录401.lean#L119) · [第 62 条 · 数量下限](条文补录101.lean#L53) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 数量上限](条文补录101.lean#L65) · [第 65 条 · 禁止行为](条文补录001.lean#L193) · [第 66 条 · 阶段义务](条文补录501.lean#L67) · [第 67 条 · 条件义务](条文补录401.lean#L132) · [第 68 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 69 条 · 分项义务](条文补录301.lean#L148) · [第 70 条 · 分项义务](条文补录301.lean#L173) · [第 71 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [72](上饶市住宅物业管理条例.lean#L11) · [第 73 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 74 条 · 并列两项任务](条文补录1101.lean#L26) · [第 75 条 · 罚款区间](条文补录001.lean#L216) · [第 76 条 · 罚款区间](条文补录001.lean#L233) · [第 77 条 · 罚款区间](条文补录001.lean#L251) · [第 78 条 · 罚款区间](条文补录001.lean#L271) · [第 79 条 · 罚款区间](条文补录001.lean#L284) · [第 80 条 · 同版引条前件](条文补录10201.lean#L12) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 82 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 83 条 · 法律法规转致](条文补录1001.lean#L26) · [第 84 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 85 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [86](上饶市住宅物业管理条例.lean#L35) · [第 87 条 · 何时开始施行](条文补录14202.lean#L14) |
| [上饶市历史建筑保护条例](原文/上饶市历史建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L215) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L62) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 12 条 · 义务](行为规范001.lean#L66) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L70) · [第 15 条 · 条件义务](条文补录401.lean#L145) · [第 16 条 · 义务](行为规范001.lean#L74) · [第 17 条 · 义务](行为规范001.lean#L78) · [第 18 条 · 义务](行为规范001.lean#L82) · [第 19 条 · 决定审批主体](条文补录2201.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L86) · [第 21 条 · 条件义务](条文补录401.lean#L158) · [第 22 条 · 条件义务](条文补录401.lean#L171) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 25 条 · 制定文件](条文补录1601.lean#L12) · [第 26 条 · 决定审批主体](条文补录2201.lean#L38) · [第 27 条 · 当时履责分支核对](条文补录3701.lean#L12) · [第 28 条 · 条件禁止](条文补录401.lean#L184) · [第 29 条 · 会同办理](条文补录1201.lean#L13) · [第 30 条 · 规定要求核对](条文补录1401.lean#L39) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 32 条 · 义务](行为规范001.lean#L90) · [33](上饶市历史建筑保护条例.lean#L11) · [第 34 条 · 禁止行为](条文补录001.lean#L298) · [第 35 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 36 条 · 罚款区间](数值规则.lean#L25) · [第 37 条 · 罚款区间](条文补录001.lean#L323) · [第 38 条 · 罚款区间](条文补录001.lean#L336) · [第 39 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 41 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 42 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 43 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L354) |
| [上饶市噪声污染防治条例](原文/上饶市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L97) · [第 6 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 8 条 · 标准规范核对](条文补录1401.lean#L52) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [10](上饶市噪声污染防治条例.lean#L73) · [第 11 条 · 符合要求核对](条文补录3801.lean#L26) · [12](上饶市噪声污染防治条例.lean#L94) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 条件禁止](条文补录401.lean#L197) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 17 条 · 明示途径核对](条文补录2701.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L210) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 义务](行为规范001.lean#L101) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 及时办理](条文补录1201.lean#L26) · [第 24 条 · 并列义务](条文补录401.lean#L236) · [第 25 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 26 条 · 任一情形](条文补录001.lean#L367) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [28](上饶市噪声污染防治条例.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L38) · [第 30 条 · 罚款区间](条文补录001.lean#L384) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L26) · [32](上饶市噪声污染防治条例.lean#L46) · [第 33 条 · 何时开始施行](条文补录001.lean#L402) |
| [上饶市城市管理条例](原文/上饶市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 5 条 · 层级职责核对](条文补录4701.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L108) · [第 7 条 · 义务](行为规范001.lean#L112) · [第 8 条 · 政策表述与方式](条文补录1901.lean#L27) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 10 条 · 义务](行为规范001.lean#L116) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 12 条 · 村居委员会职责](条文补录701.lean#L27) · [第 13 条 · 直接负责事项](条文补录801.lean#L56) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L120) · [第 17 条 · 规划方案核对](条文补录1401.lean#L65) · [第 18 条 · 条件义务](条文补录401.lean#L249) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L232) · [21](上饶市城市管理条例.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L250) · [第 23 条 · 及时办理](条文补录1201.lean#L39) · [第 24 条 · 分项义务](条文补录301.lean#L270) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 26 条 · 分项义务](条文补录301.lean#L291) · [27](上饶市城市管理条例.lean#L59) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 30 条 · 分项义务](条文补录301.lean#L309) · [第 31 条 · 禁止行为](条文补录001.lean#L415) · [第 32 条 · 义务](行为规范001.lean#L124) · [第 33 条 · 规划方案核对](条文补录1401.lean#L78) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 35 条 · 期限余量](数值规则.lean#L51) · [第 36 条 · 标准规范核对](条文补录1401.lean#L91) · [第 37 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 38 条 · 条件义务](条文补录401.lean#L262) · [第 39 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 40 条 · 分项义务](条文补录301.lean#L328) · [第 41 条 · 分项义务](条文补录301.lean#L350) · [第 42 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 43 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 44 条 · 分项义务](条文补录301.lean#L368) · [第 45 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 46 条 · 规定要求核对](条文补录1401.lean#L104) · [第 47 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 48 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [49](上饶市城市管理条例.lean#L84) · [第 50 条 · 义务](行为规范001.lean#L128) · [第 51 条 · 义务](行为规范001.lean#L132) · [第 52 条 · 义务](行为规范001.lean#L136) · [第 53 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 54 条 · 制定文件](条文补录1601.lean#L38) · [第 55 条 · 义务](行为规范001.lean#L140) · [第 56 条 · 公示公开要求](条文补录2401.lean#L24) · [第 57 条 · 主体许可行为](条文补录901.lean#L25) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [59](上饶市城市管理条例.lean#L29) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 61 条 · 清单许可适用](条文补录2001.lean#L13) · [第 62 条 · 工作日数余量](条文补录001.lean#L434) · [第 63 条 · 义务](行为规范001.lean#L144) · [第 64 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 65 条 · 罚款区间](条文补录001.lean#L448) · [第 66 条 · 罚款区间](条文补录001.lean#L461) · [第 67 条 · 罚款区间](条文补录001.lean#L478) · [第 68 条 · 罚款区间](条文补录001.lean#L492) · [第 69 条 · 罚款区间](条文补录001.lean#L505) · [第 70 条 · 罚款区间](条文补录001.lean#L521) · [第 71 条 · 罚款区间](条文补录001.lean#L536) · [第 72 条 · 罚款区间](条文补录001.lean#L549) · [第 73 条 · 罚款区间](条文补录001.lean#L563) · [第 74 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 75 条 · 罚款区间](条文补录001.lean#L585) · [第 76 条 · 罚款区间](条文补录001.lean#L599) · [第 77 条 · 罚款区间](条文补录001.lean#L612) · [第 78 条 · 罚款区间](条文补录001.lean#L628) · [第 79 条 · 罚款区间](条文补录001.lean#L641) · [第 80 条 · 罚款区间](条文补录001.lean#L657) · [第 81 条 · 罚款区间](条文补录001.lean#L670) · [第 82 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 83 条 · 责任转致核对](条文补录3301.lean#L12) · [第 84 条 · 可选行为记录](条文补录9901.lean#L12) · [第 85 条 · 何时开始施行](条文补录001.lean#L684) |
| [上饶市婺源传统风貌保护传承条例](原文/上饶市婺源传统风貌保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93) | 26 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 义务](行为规范001.lean#L151) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 义务](行为规范001.lean#L155) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L159) · [第 12 条 · 义务](行为规范001.lean#L163) · [第 13 条 · 义务](行为规范001.lean#L167) · [第 14 条 · 义务](行为规范001.lean#L171) · [第 15 条 · 义务](行为规范001.lean#L175) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 17 条 · 义务](行为规范001.lean#L179) · [第 18 条 · 义务](行为规范001.lean#L183) · [第 19 条 · 义务](行为规范001.lean#L187) · [第 20 条 · 义务](行为规范001.lean#L191) · [第 21 条 · 义务](行为规范001.lean#L195) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 办理程度核对](条文补录2501.lean#L13) · [第 24 条 · 义务](行为规范001.lean#L199) · [25](上饶市婺源传统风貌保护传承条例.lean#L11) · [第 26 条 · 何时开始施行](条文补录001.lean#L697) |
| [上饶市弋阳腔保护传承条例](原文/上饶市弋阳腔保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L388) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L206) · [第 10 条 · 义务](行为规范001.lean#L210) · [第 11 条 · 义务](行为规范001.lean#L214) · [第 12 条 · 周期办理](条文补录1201.lean#L52) · [第 13 条 · 义务](行为规范001.lean#L218) · [第 14 条 · 加强工作](条文补录1701.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L222) · [16](上饶市弋阳腔保护传承条例.lean#L11) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 18 条 · 义务](行为规范001.lean#L226) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 鼓励事项](条文补录1501.lean#L68) · [第 22 条 · 并列两项任务](条文补录1101.lean#L52) · [第 23 条 · 何时开始施行](条文补录001.lean#L710) |
| [上饶市燃气安全管理条例](原文/上饶市燃气安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L404) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [5](上饶市燃气安全管理条例.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L233) · [第 7 条 · 周期办理](条文补录1201.lean#L65) · [8](上饶市燃气安全管理条例.lean#L37) · [9](上饶市燃气安全管理条例.lean#L59) · [第 10 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 11 条 · 适用语境与禁止行为](条文补录14204.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L420) · [第 13 条 · 分项义务](条文补录301.lean#L441) · [第 14 条 · 并列行为核对](条文补录2301.lean#L26) · [第 15 条 · 期限余量](数值规则.lean#L66) · [16](上饶市燃气安全管理条例.lean#L79) · [第 17 条 · 及时办理](条文补录1201.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L237) · [第 21 条 · 组织活动](条文补录1701.lean#L51) · [第 22 条 · 阶段义务](条文补录501.lean#L93) · [第 23 条 · 会同办理](条文补录1201.lean#L91) · [第 24 条 · 立即办理](条文补录1201.lean#L104) · [第 25 条 · 罚款区间](条文补录001.lean#L723) · [第 26 条 · 罚款区间](条文补录001.lean#L737) · [第 27 条 · 罚款区间](条文补录001.lean#L750) · [第 28 条 · 罚款区间](条文补录001.lean#L763) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 31 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L776) |
| [上饶市矿区生态修复与利用条例](原文/上饶市矿区生态修复与利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0b454dfa1582) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L463) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 7 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L244) · [第 10 条 · 义务](行为规范001.lean#L248) · [第 11 条 · 条件义务](条文补录401.lean#L288) · [12](上饶市矿区生态修复与利用条例.lean#L11) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 16 条 · 条件义务](条文补录401.lean#L301) · [第 17 条 · 义务](行为规范001.lean#L252) · [第 18 条 · 罚款区间](数值规则.lean#L80) · [第 19 条 · 处分对象及认定核对](条文补录14201.lean#L11) · [第 20 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 21 条 · 何时开始施行](条文补录001.lean#L789) |
| [上饶市立法条例](原文/上饶市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 4 条 · 义务](行为规范001.lean#L259) · [第 5 条 · 阶段义务](条文补录501.lean#L106) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L314) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 9 条 · 阶段义务](条文补录501.lean#L119) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [第 12 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 14 条 · 事项及完整规范内容核对·选择办理](条文补录15201.lean#L11) · [第 15 条 · 报告报送要求](条文补录2401.lean#L37) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L26) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 24 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 26 条 · 过半数](条文补录101.lean#L89) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 28 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L327) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 条件许可行为](条文补录901.lean#L51) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 34 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 35 条 · 条件义务](条文补录401.lean#L340) · [第 36 条 · 阶段义务](条文补录501.lean#L132) · [第 37 条 · 条件许可行为](条文补录901.lean#L64) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 39 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 40 条 · 报告报送要求](条文补录2401.lean#L50) · [41](上饶市立法条例.lean#L13) · [第 42 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 44 条 · 义务](行为规范001.lean#L263) · [第 45 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 46 条 · 可选决策程序](条文补录3101.lean#L68) · [第 47 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 49 条 · 可选办理方式](条文补录3101.lean#L82) · [第 50 条 · 过半数](条文补录101.lean#L102) · [第 51 条 · 日数余量](条文补录001.lean#L802) · [第 52 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 53 条 · 公告发布主体](条文补录2201.lean#L51) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 55 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 56 条 · 决定审批主体](条文补录2201.lean#L64) · [第 57 条 · 过半数](条文补录101.lean#L115) · [第 58 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 59 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [60](上饶市立法条例.lean#L43) · [第 61 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 62 条 · 及时办理](条文补录1201.lean#L117) · [第 63 条 · 条件义务](条文补录401.lean#L353) · [第 64 条 · 条件义务](条文补录401.lean#L366) · [第 65 条 · 报告报送要求](条文补录2401.lean#L63) · [第 66 条 · 阶段义务](条文补录501.lean#L145) · [第 67 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 68 条 · 义务](行为规范001.lean#L267) · [第 69 条 · 何时开始施行](条文补录14202.lean#L28) |
| [上饶市道路交通安全条例](原文/上饶市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 制定文件](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L274) · [第 8 条 · 前件和对应事项之事后办理](条文补录19501.lean#L26) · [9](上饶市道路交通安全条例.lean#L11) · [第 10 条 · 书面方式](条文补录1201.lean#L130) · [第 11 条 · 条件义务](条文补录401.lean#L379) · [第 12 条 · 任一情形](条文补录001.lean#L815) · [第 13 条 · 禁止行为](条文补录001.lean#L831) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 15 条 · 并列两项任务](条文补录1101.lean#L65) · [第 16 条 · 分句条件义务](条文补录601.lean#L105) · [第 17 条 · 组织活动](条文补录1701.lean#L77) · [第 18 条 · 并列三项任务](条文补录1101.lean#L78) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 层级履行核对](条文补录4701.lean#L58) · [第 21 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 22 条 · 条件义务](条文补录401.lean#L392) · [第 23 条 · 阶段义务](条文补录501.lean#L158) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 25 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 26 条 · 禁止](行为规范001.lean#L278) · [第 27 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L12) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 32 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 33 条 · 分项义务](条文补录301.lean#L480) · [第 34 条 · 数量下限](条文补录101.lean#L129) · [第 35 条 · 数量上限](条文补录101.lean#L146) · [第 36 条 · 期限余量](数值规则.lean#L93) · [第 37 条 · 及时办理](条文补录1201.lean#L143) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 39 条 · 周期办理](条文补录1201.lean#L156) · [第 40 条 · 及时办理](条文补录1201.lean#L169) · [第 41 条 · 鼓励事项](条文补录1501.lean#L110) · [第 42 条 · 义务](行为规范001.lean#L282) · [第 43 条 · 义务与禁止](条文补录601.lean#L118) · [第 44 条 · 并列两项任务](条文补录1101.lean#L91) · [第 45 条 · 义务](行为规范001.lean#L286) · [第 46 条 · 任一情形](条文补录001.lean#L847) · [第 47 条 · 直接禁止行为](条文补录14801.lean#L13) · [第 48 条 · 任一情形](条文补录001.lean#L864) · [第 49 条 · 周期办理](条文补录1201.lean#L182) · [第 50 条 · 义务](行为规范001.lean#L290) · [51](上饶市道路交通安全条例.lean#L31) · [52](上饶市道路交通安全条例.lean#L56) · [第 53 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L11) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 55 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 56 条 · 罚款上限](条文补录101.lean#L163) · [第 57 条 · 罚款区间](条文补录001.lean#L885) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 59 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 60 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 61 条 · 罚款区间](条文补录001.lean#L898) · [第 62 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 63 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 64 条 · 何时开始施行](条文补录001.lean#L911) |
| [上饶市公共体育设施管理办法](原文/上饶市公共体育设施管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L198) · [第 3 条 · 义务](行为规范001.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L43) · [第 7 条 · 义务](行为规范001.lean#L47) · [第 8 条 · 标准规范核对](条文补录1401.lean#L26) · [第 9 条 · 并列公开核对](条文补录2301.lean#L12) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 11 条 · 义务](行为规范001.lean#L51) · [第 12 条 · 提前量](条文补录101.lean#L78) · [第 13 条 · 两项禁止](条文补录601.lean#L79) · [第 14 条 · 并列两项任务](条文补录1101.lean#L39) · [第 15 条 · 鼓励事项](条文补录1501.lean#L26) · [第 16 条 · 层级履行核对](条文补录4701.lean#L13) · [17](施行日期.lean#L1) |
| [上饶市农村居民住房建设管理条例](原文/上饶市农村居民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a10984c0983) | 待核 | [原文第 42 行](原文/上饶市农村居民住房建设管理条例.md?plain=1#L42) · [节选 · 适用范围](条文节选.lean#L8) |
| [上饶市大坳水库饮用水水源保护条例](原文/上饶市大坳水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016879f5761a1668) | 待核 | [原文第 93 行](原文/上饶市大坳水库饮用水水源保护条例.md?plain=1#L93) · [节选 · 禁止](条文节选.lean#L28) |

# 淮安市地方性法规

[返回江苏省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 23 件**　共归档 23 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 916 / 916 个可计条号，其中 893 条涉及具体规则，另有 23 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淮安国家历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第七条　经市人民政府批准，淮安区人民政府会同市住房和城乡建设等部门建立专家咨询工作机制，遴选有关城市规划、建设、文化、文物、水利、交通、园林、消防以及法律等方面的专家组成国家历史文化名城保护专家咨询委员会，参与保护规划、保护名录、建设管理等重大议题和重要项目的评估论证，并提供相关工作建议。

[第 7 条 · 专家咨询机制的设立主体及参与事项 · 查看 Lean 形式化](淮安国家历史文化名城保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家咨询机制的设立主体及参与事项。以市政府批准为设立前提，由淮安区政府会同市住建等部门设立；委员会参与重大议题和重要项目的评估论证并提出建议。 -/
def consultationMechanismComplies
    (cityApproved districtLed municipalDepartmentsParticipate : Bool) : Bool :=
  cityApproved && districtLed && municipalDepartmentsParticipate
inductive ConsultationMatter where
  | majorIssue | importantProject | otherMatter
def assignedExpertReview : ConsultationMatter → Bool
  | .majorIssue | .importantProject => true
  | .otherMatter => false
theorem approvalRequiredForConsultationMechanism (lead joint : Bool) :
    consultationMechanismComplies false lead joint = false := rfl
example : consultationMechanismComplies true true true = true := rfl
example : consultationMechanismComplies true true false = false := rfl
```

</details>

> 第九条　淮安国家历史文化名城保护名录应当按照保护对象分类载明名称、位置、形成时间、保护责任人等内容。国务院、省、市人民政府批准公布的保护对象，直接列入保护名录。

[第 9 条 · 名录直接列入义务 · 查看 Lean 形式化](淮安国家历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录直接列入义务。国务院、省人民政府或市人民政府批准公布的保护对象直接列入保护名录 -/
def directListingRequired (stateCouncil provincial municipal : Bool) : Bool :=
  stateCouncil || (provincial || municipal)

theorem directListingRequired_iff (stateCouncil provincial municipal : Bool) :
    directListingRequired stateCouncil provincial municipal = true ↔
      stateCouncil = true ∨ provincial = true ∨ municipal = true := by
  simp [directListingRequired, Bool.or_eq_true]

example : directListingRequired false true false = true := by decide
example : directListingRequired false false false = false := by decide
```

</details>

> 第十七条　历史建筑所有权人应当按照保护规划的要求负责历史建筑的维护和修缮，淮安区人民政府可以按照规定给予补助。
> 历史建筑所有权人有权从自然资源和规划、住房和城乡建设、文化广电和旅游（文物）等部门获得保护、修缮、利用等方面的信息和技术指导。
> 历史建筑有损毁危险，所有权人不具备维护和修缮能力的，淮安区人民政府应当采取措施进行保护和抢修。

[第 17 条 · 第三款区政府保护和抢修 · 查看 Lean 形式化](淮安国家历史文化名城保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款区政府保护和抢修。历史建筑有损毁危险且所有权人不具备维护和修缮能力时，淮安区人民政府须采取措施保护和抢修 -/
def emergencyProtectionRequired (atRisk ownerHasMaintenanceAndRepairCapacity : Bool) : Bool :=
  atRisk && !ownerHasMaintenanceAndRepairCapacity

theorem emergencyProtectionRequired_iff (atRisk ownerHasMaintenanceAndRepairCapacity : Bool) :
    emergencyProtectionRequired atRisk ownerHasMaintenanceAndRepairCapacity = true ↔
      atRisk = true ∧ ownerHasMaintenanceAndRepairCapacity = false := by
  cases atRisk <;> cases ownerHasMaintenanceAndRepairCapacity <;> decide

example : emergencyProtectionRequired true false = true := by decide
example : emergencyProtectionRequired true true = false := by decide
example : emergencyProtectionRequired false false = false := by decide
```

</details>

> 第二十六条　本市其他县（区）人民政府，参照本条例规定的淮安区人民政府具体保护职责，做好本行政区域内的历史文化保护工作。

[第 26 条 · 其他县区政府参照履职的地域范围 · 查看 Lean 形式化](淮安国家历史文化名城保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他县区政府参照履职的地域范围。其他县区政府在本行政区域内参照淮安区政府的具体保护职责开展历史文化保护。 -/
def refersToHuaianDuties (isOtherCountyOrDistrict inOwnArea : Bool) : Bool :=
  isOtherCountyOrDistrict && inOwnArea
theorem otherGovernmentRefersWithinOwnArea :
    refersToHuaianDuties true true = true := rfl
example : refersToHuaianDuties true true = true := rfl
example : refersToHuaianDuties true false = false := rfl
```

</details>

### [淮安市乡村人居环境改善促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十五条　村（居）民委员会可以推动下列内容纳入村规民约：
> （一）自家庭院、房前屋后清洁卫生的行为规范；
> （二）生产垃圾、生活垃圾、生活污水和废弃物的处理以及秸秆禁烧和利用的行为规范；
> （三）公共环境卫生的行为规范；
> （四）法律、法规规定以外的公序良俗方面的行为规范；
> （五）维护村容村貌的表扬激励措施；
> （六）损害村容村貌的惩戒措施。

[第 15 条 · 村规民约纳入范围 · 查看 Lean 形式化](淮安市乡村人居环境改善促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村规民约纳入范围。村（居）民委员会可推动纳入六类内容，公序良俗行为规范限于法律、法规规定以外的事项。 -/
inductive VillageRuleTopic where
  | householdCleanliness
  | wasteAndStraw
  | publicHygiene
  | publicMorals
  | incentives
  | disciplinaryMeasures

def listedForVillageRules (topic : VillageRuleTopic) (coveredByLaw : Bool) : Bool :=
  match topic with
  | .publicMorals => !coveredByLaw
  | _ => true

theorem publicMoralsOutsideStatutes (coveredByLaw : Bool) :
    listedForVillageRules .publicMorals coveredByLaw = true ↔ coveredByLaw = false := by
  cases coveredByLaw <;> decide

example : listedForVillageRules .publicMorals false = true := by decide
example : listedForVillageRules .publicMorals true = false := by decide
example : listedForVillageRules .publicHygiene true = true := by decide
```

</details>

> 第十七条　户用卫生厕所改造和建设应当科学选择技术模式，严格执行标准，引导村（居）民将户用卫生厕所进院入室。
> 新建农房应当配套设计建设户用卫生厕所以及集中粪污处理设施。

[第 17 条 · 新建农房配套设施 · 查看 Lean 形式化](淮安市乡村人居环境改善促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新建农房配套设施。新建农房应配套设计建设户用卫生厕所和集中粪污处理设施。 -/
def farmhouseMeetsNewBuildClause (newBuild toilet centralizedTreatment : Bool) : Bool :=
  !newBuild || (toilet && centralizedTreatment)

theorem newFarmhouseRequiresBoth (toilet centralizedTreatment : Bool) :
    farmhouseMeetsNewBuildClause true toilet centralizedTreatment = true ↔
      toilet = true ∧ centralizedTreatment = true := by
  cases toilet <;> cases centralizedTreatment <;> decide

example : farmhouseMeetsNewBuildClause true true true = true := by decide
example : farmhouseMeetsNewBuildClause true true false = false := by decide
example : farmhouseMeetsNewBuildClause false false false = true := by decide
```

</details>

### [淮安市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49)

索引公布日 2025-04-15，施行日 2025-04-15。

> 第六条　依法保障市场主体在经济活动中的权利平等、机会平等、规则平等。
> 市、县（区）人民政府以及有关部门对市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等涉及市场主体经济活动的规章、规范性文件和其他政策措施，应当进行公平竞争审查。
> 规范市政公用事业特许经营活动，未经公平竞争不得授予经营者特许经营权。

[第 6 条 · 市政公用事业特许经营权 · 查看 Lean 形式化](淮安市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政公用事业特许经营权。市政公用事业特许经营活动，未经公平竞争不得授予经营者特许经营权。 -/
def concessionGrantBarred (municipalPublicUtility competitiveProcess : Bool) : Bool :=
  municipalPublicUtility && !competitiveProcess

theorem uncompetedMunicipalConcessionIsBarred
    (municipalPublicUtility competitiveProcess : Bool)
    (hUtility : municipalPublicUtility = true) (hProcess : competitiveProcess = false) :
    concessionGrantBarred municipalPublicUtility competitiveProcess = true := by
  simp [concessionGrantBarred, hUtility, hProcess]

example : concessionGrantBarred true false = true := by decide
example : concessionGrantBarred true true = false := by decide
example : concessionGrantBarred false false = false := by decide
```

</details>

> 第二十六条　建立覆盖市、县（区）、镇（街）、村（社区）四级的政务服务体系，科学规划设置政务服务场所，形成办事服务网络。
> 市、县（区）政务服务场所应当设置综合服务窗口，提供咨询、引导、绿色通道等服务，解决市场主体和社会公众办事过程中遇到的疑难复杂问题；设置办不成事反映窗口，建立办不成事项会商审查机制，按照统一受理、分类处置、办结回访、分析总结的工作流程闭环管理，对办不成事项，由相关政务服务单位签字确认。

[第 26 条 · 市、县（区）政务服务场所的窗口设置 · 查看 Lean 形式化](淮安市优化营商环境条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政务服务场所的窗口设置。市、县（区）政务服务场所须同时设置综合服务窗口和办不成事反映窗口。 -/
inductive ServiceLevel where
  | city
  | countyOrDistrict
  | townOrSubdistrict
  | villageOrCommunity

def windowSetupMeetsArticle (level : ServiceLevel) (generalWindow issueWindow : Bool) : Bool :=
  match level with
  | .city | .countyOrDistrict => generalWindow && issueWindow
  | .townOrSubdistrict | .villageOrCommunity => true

theorem generalWindowAloneInsufficient :
    windowSetupMeetsArticle .city true false = false ∧
    windowSetupMeetsArticle .countyOrDistrict true false = false := by decide

example : windowSetupMeetsArticle .countyOrDistrict true true = true := by decide
example : windowSetupMeetsArticle .city false true = false := by decide
```

</details>

### [淮安市住宅小区电动自行车充电安全管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4)

索引公布日 2024-10-01，施行日 2024-11-01。

> 第四条　住宅小区电动自行车集中充电费用包括电费和服务费。电费执行居民用电价格；服务费按照国家和省有关规定合理确定，实行明码标价。

[第 4 条 · 集中充电费用 · 查看 Lean 形式化](淮安市住宅小区电动自行车充电安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中充电费用。电费采用居民用电价格，服务费按国家和省有关规定合理确定并明码标价 -/
def chargingPriceCompliant
    (residentialElectricityRate serviceFeeProperlySet serviceFeeDisplayed : Bool) : Bool :=
  residentialElectricityRate && serviceFeeProperlySet && serviceFeeDisplayed

theorem chargingPriceRequiresServicePriceDisclosure
    (residentialElectricityRate serviceFeeProperlySet : Bool) :
    chargingPriceCompliant residentialElectricityRate serviceFeeProperlySet false = false := by
  cases residentialElectricityRate <;> cases serviceFeeProperlySet <;> decide

example : chargingPriceCompliant true true true = true := by decide
example : chargingPriceCompliant true false true = false := by decide
```

</details>

> 第九条　商住楼、公寓、集体宿舍等场所的电动自行车充电行为及其监督管理，参照本条例执行。
> 电动摩托车、电动三轮车充电行为及其监督管理，参照本条例执行。

[第 9 条 · 两款参照适用规定 · 查看 Lean 形式化](淮安市住宅小区电动自行车充电安全管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款参照适用规定。第一款按场所类型规定电动自行车充电行为及其监督管理参照执行，第二款规定电动摩托车和电动三轮车的相同行为及管理参照执行 -/
inductive ChargingVehicle where
  | electricBicycle
  | electricMotorcycle
  | electricTricycle
  | other

def chargingRulesApplyByReference (vehicle : ChargingVehicle) (comparableSite : Bool) : Bool :=
  match vehicle with
  | .electricBicycle => comparableSite
  | .electricMotorcycle | .electricTricycle => true
  | .other => false

theorem otherElectricVehicleReference (comparableSite : Bool) :
    chargingRulesApplyByReference .electricMotorcycle comparableSite = true ∧
    chargingRulesApplyByReference .electricTricycle comparableSite = true := by
  exact ⟨rfl, rfl⟩

example : chargingRulesApplyByReference .electricBicycle true = true := by decide
example : chargingRulesApplyByReference .electricBicycle false = false := by decide
```

</details>

### [淮安市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df)

索引公布日 2021-12-09，施行日 2021-12-09。

> 第十三条　建设单位在办理房屋所有权首次登记时应当将住宅物业管理区域内依法属于业主共有的道路、绿地、其他公共场所、公用设施、物业服务用房及其占用范围内的建设用地使用权，一并申请登记为业主共有，不动产登记机构应当在不动产登记簿上予以记载。

[第 13 条 · 首次登记时一并申请共有登记 · 查看 Lean 形式化](淮安市住宅物业管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首次登记时一并申请共有登记。建设单位首次登记时须对依法属于业主的共有项目及占地使用权一并申请登记 -/
def commonPropertyRegistration (constructionEntity firstTitleRegistration statutorilySharedProperty : Bool) : Bool :=
  constructionEntity && firstTitleRegistration && statutorilySharedProperty

theorem commonPropertyRegistrationBoundary :
    commonPropertyRegistration true true true = true ∧ commonPropertyRegistration true true false = false := by decide

example : commonPropertyRegistration true true true = true := by decide
example : commonPropertyRegistration true true false = false := by decide
```

</details>

> 第十九条　符合下列条件之一的，应当召开首次业主大会或者业主代表大会会议：
> （一）住宅物业管理区域内房屋出售并交付使用的建筑面积达到百分之五十以上的；
> （二）住宅物业管理区域内业主已入住户数的比例达到百分之五十以上的。

[第 19 条 · 住宅物业管理区域首次业主大会或业主代表大会 · 查看 Lean 形式化](淮安市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅物业管理区域首次业主大会或业主代表大会。房屋出售并交付使用面积比例、业主入住户数比例任一达到百分之五十即触发首次会议义务。 -/
def meetsHalf (part total : Nat) : Bool :=
  decide (0 < total ∧ total ≤ 2 * part)

def requiresFirstMeeting (deliveredArea totalArea occupiedHomes totalHomes : Nat) : Bool :=
  meetsHalf deliveredArea totalArea || meetsHalf occupiedHomes totalHomes

theorem bothBelowHalfDoNotTriggerFirstMeeting (a totalA n totalN : Nat)
    (ha : 2 * a < totalA) (hn : 2 * n < totalN) :
    requiresFirstMeeting a totalA n totalN = false := by
  simp [requiresFirstMeeting, meetsHalf, Nat.not_le_of_lt ha, Nat.not_le_of_lt hn]

example : requiresFirstMeeting 50 100 4 10 = true := by decide
example : requiresFirstMeeting 49 100 5 10 = true := by decide
example : requiresFirstMeeting 49 100 4 10 = false := by decide
```

</details>

> 第七十条　住宅物业配置电梯的，建设单位应当在交付使用前按照建筑安装总费用百分之一的比例交存资金，专项用于电梯、消防等设施设备的更新和改造。该资金归业主所有，纳入住宅物业管理区域住宅专项维修资金管理。

[第 70 条 · 配置电梯的住宅物业建设单位 · 查看 Lean 形式化](淮安市住宅物业管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配置电梯的住宅物业建设单位。建设单位须在交付使用前按建筑安装总费用的百分之一交存专项资金，交存额以建筑安装总费用计量单位的百分之一为单位。 -/
def elevatorDepositSatisfied (hasElevator depositedBeforeDelivery : Bool)
    (installationCost depositedHundredths : Nat) : Prop :=
  hasElevator = true → depositedBeforeDelivery = true ∧ depositedHundredths = installationCost

theorem exactPreDeliveryDepositSatisfiesElevatorRule (cost amount : Nat)
    (h : amount = cost) : elevatorDepositSatisfied true true cost amount := by
  intro _
  exact ⟨rfl, h⟩

example : elevatorDepositSatisfied true true 125 125 := by
  unfold elevatorDepositSatisfied
  decide
example : ¬ elevatorDepositSatisfied true false 125 125 := by
  unfold elevatorDepositSatisfied
  decide
example : ¬ elevatorDepositSatisfied true true 125 124 := by
  unfold elevatorDepositSatisfied
  decide
```

</details>

### [淮安市住宅电梯安全条例](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de)

索引公布日 2020-12-12，施行日 2021-03-01。

> 第十一条　住宅电梯安装、改造、重大修理竣工并且经监督检验合格，电梯施工单位应当将钥匙、相关技术资料和文件移交给电梯使用单位。
> 新建住宅安装电梯的，在物业服务企业承接物业前，建设单位与物业服务企业应当共同对电梯进行承接查验。

[第 11 条 · 住宅电梯施工后的移交，以及新建住宅电梯的承接查验 · 查看 Lean 形式化](淮安市住宅电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅电梯施工后的移交，以及新建住宅电梯的承接查验。竣工且监督检验合格时须向使用单位移交钥匙、技术资料及文件；新建住宅电梯还须在物业承接前由建设单位与物业服务企业共同查验。 -/
def handoverAndAcceptanceRequirementsMet
    (relevantWorkCompleted supervisoryInspectionPassed keysHandedToUser
      technicalMaterialsHandedToUser filesHandedToUser newResidentialInstallation
      jointlyCheckedBeforeAcceptance : Bool) : Bool :=
  (!(relevantWorkCompleted && supervisoryInspectionPassed) ||
    (keysHandedToUser && technicalMaterialsHandedToUser && filesHandedToUser)) &&
  (!newResidentialInstallation || jointlyCheckedBeforeAcceptance)
theorem jointInspectionStillRequiredAfterHandover :
    handoverAndAcceptanceRequirementsMet true true true true true true false = false := by decide
example : handoverAndAcceptanceRequirementsMet true true true true true true true = true := by decide
example : handoverAndAcceptanceRequirementsMet true true true true false false false = false := by decide
example : handoverAndAcceptanceRequirementsMet true false false false false false false = true := by decide
```

</details>

> 第二十六条　住宅电梯实行定期检验制度。未经定期检验或者检验不合格的住宅电梯，不得继续使用。
> 住宅电梯检验应当由依法核准的电梯检验检测机构进行。

[第 26 条 · 住宅电梯继续使用所涉定期检验要求 · 查看 Lean 形式化](淮安市住宅电梯安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅电梯继续使用所涉定期检验要求。住宅电梯须已由依法核准的电梯检验检测机构进行定期检验并合格，才符合该条的检验要求。 -/
def periodicInspectionRequirementsMet
    (periodicallyInspected inspectionPassed inspectingBodyApproved : Bool) : Bool :=
  periodicallyInspected && inspectionPassed && inspectingBodyApproved
theorem unapprovedInspectionBodyFails (inspected passed : Bool) :
    periodicInspectionRequirementsMet inspected passed false = false := by
  simp [periodicInspectionRequirementsMet]
example : periodicInspectionRequirementsMet true true true = true := by decide
example : periodicInspectionRequirementsMet true false true = false := by decide
example : periodicInspectionRequirementsMet false false true = false := by decide
```

</details>

### [淮安市停车场管理条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4)

索引公布日 2021-10-08，施行日 2022-01-01。

> 第二十六条　道路停车泊位分为免费道路停车泊位和收费道路停车泊位。
> 道路停车泊位免费和收费的路段、时段，由公安机关交通管理部门根据停车需求和交通状况确定，并向社会公布。
> 在停车供需矛盾突出的区域，公安机关交通管理部门对具备夜间停车条件的道路，应当设置机动车免费临时停车路段。
> 收费道路停车泊位，执行政府定价或者政府指导价。

[第 26 条 · 夜间免费临时停车路段的设置职责 · 查看 Lean 形式化](淮安市停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 夜间免费临时停车路段的设置职责。停车供需矛盾突出且道路具备夜间停车条件的，由公安机关交通管理部门设置机动车免费临时停车路段 -/
def nightParkingDesignationRequired (acuteParkingShortage nightParkingSuitable : Bool) :
    Bool :=
  acuteParkingShortage && nightParkingSuitable

theorem nightParkingDutyRequiresBothConditions (shortage suitable : Bool) :
    nightParkingDesignationRequired shortage suitable = true ↔
      shortage = true ∧ suitable = true := by
  simp [nightParkingDesignationRequired]

example : nightParkingDesignationRequired true true = true := by decide
example : nightParkingDesignationRequired true false = false := by decide
example : nightParkingDesignationRequired false true = false := by decide
```

</details>

> 第二十八条　公安机关交通管理部门对道路停车泊位的使用情况每年至少评估一次，有下列情形之一的，应当调整或者撤除：
> （一）道路交通状况发生变化，影响车辆、行人正常通行；
> （二）道路周边的公共停车场能够满足停车需要；
> （三）道路改造、维修、挖掘期间；
> （四）因城市基础设施建设或者其他公共设施建设需要；
> （五）其他需要调整或者撤除的情形。
> 道路停车泊位调整或者撤除后，公安机关交通管理部门应当及时恢复道路设施原状。

[第 28 条 · 道路停车泊位评估与调整职责 · 查看 Lean 形式化](淮安市停车场管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车泊位评估与调整职责。公安机关交通管理部门每年至少评估一次，任一列举或兜底情形成立时应调整或撤除，实施后应及时恢复道路设施原状 -/
def parkingAdjustmentRequired
    (normalPassageAffected nearbyParkingSufficient roadWorks publicWorks otherNeed : Bool) :
    Bool :=
  normalPassageAffected || nearbyParkingSufficient || roadWorks || publicWorks || otherNeed

def parkingAuthorityComplies (annualReviews : Nat)
    (adjustmentRequired adjustedOrRemoved promptlyRestored : Bool) : Prop :=
  1 ≤ annualReviews ∧
    (adjustmentRequired = true → adjustedOrRemoved = true) ∧
    (adjustedOrRemoved = true → promptlyRestored = true)

theorem annualReviewDoesNotDischargeAdjustmentDuty (reviews : Nat)
    (normalPassageAffected nearbyParkingSufficient roadWorks publicWorks otherNeed : Bool)
    (complies : parkingAuthorityComplies reviews
      (parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
        roadWorks publicWorks otherNeed) false false) :
    parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
      roadWorks publicWorks otherNeed = false := by
  cases required : parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
      roadWorks publicWorks otherNeed with
  | false => rfl
  | true => exact (complies.2.1 required).symm

example : parkingAuthorityComplies 1
    (parkingAdjustmentRequired false false true false false) true true := by
  unfold parkingAuthorityComplies parkingAdjustmentRequired
  decide

example : ¬ parkingAuthorityComplies 1
    (parkingAdjustmentRequired false false false true false) false false := by
  unfold parkingAuthorityComplies parkingAdjustmentRequired
  decide

example : ¬ parkingAuthorityComplies 1 false true false := by
  unfold parkingAuthorityComplies
  decide
```

</details>

> 第三十一条　在公共停车场、道路停车泊位，禁止下列行为：
> 擅自设置、拆除、损坏停车泊位和停车标志标线等停车设施与设备；
> 擅自在停车泊位内设置地桩、地锁、锥桶等障碍物；
> 不按停车泊位标示的方向停放，跨越或者超出停车泊位停放；
> 在免费道路停车泊位内持续停放机动车超过四十八小时。

[第 31 条 · 免费道路停车泊位的持续停车上限 · 查看 Lean 形式化](淮安市停车场管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免费道路停车泊位的持续停车上限。机动车在免费道路停车泊位连续停放超过四十八小时即属禁止行为 -/
def freeRoadOverstay (freeRoadSpace motorVehicle : Bool) (continuousHours : Nat) : Bool :=
  freeRoadSpace && motorVehicle && decide (48 < continuousHours)

theorem freeRoadParkingAtLimit :
    freeRoadOverstay true true 48 = false ∧ freeRoadOverstay true true 49 = true := by decide

example : freeRoadOverstay true true 50 = true := by decide
example : freeRoadOverstay false true 50 = false := by decide
```

</details>

### [淮安市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6)

索引公布日 2026-10-01，施行日 2026-11-01。

> 第六条　居民委员会、村民委员会协助做好养犬管理工作，调解养犬纠纷，可以依法组织制定养犬公约并监督实施。
> 物业服务人应当对本物业管理区域内的违法养犬行为进行劝阻、制止，对犬只扰民、伤人等情况予以记录，并及时向公安机关报告。未委托物业服务人实施物业管理的，由所在的居民委员会、村民委员会进行劝阻、制止、记录、报告。

[第 6 条 · 物业管理区域内养犬事件的处置主体 · 查看 Lean 形式化](淮安市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理区域内养犬事件的处置主体。对违法养犬进行劝阻、制止，对犬只扰民、伤人等情况记录并及时报告。委托物业服务人时由其办理，未委托时由所在居民委员会或村民委员会办理。 -/
inductive ResponsibleParty where
  | propertyManager
  | localCommittee
  deriving DecidableEq

def incidentDuties (managerEngaged unlawfulKeeping disturbanceOrInjury : Bool) :
    Option ResponsibleParty × Option ResponsibleParty :=
  let party : ResponsibleParty := if managerEngaged then .propertyManager else .localCommittee
  (if unlawfulKeeping then some party else none,
   if disturbanceOrInjury then some party else none)

theorem local_committee_handles_both_without_manager :
    incidentDuties false true true = (some .localCommittee, some .localCommittee) := by decide

example : incidentDuties true false true = (none, some .propertyManager) := by decide
example : incidentDuties false true false = (some .localCommittee, none) := by decide
example : incidentDuties true false false = (none, none) := by decide
```

</details>

> 第二十条　携带外地犬只进入本市的，应当遵守本条例规定，并持有有效的犬只免疫、检疫证明。停留时间超过九十日的，依照本条例规定办理登记手续。

[第 20 条 · 外地犬只入市证明与超过九十日的登记要求 · 查看 Lean 形式化](淮安市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外地犬只入市证明与超过九十日的登记要求。持有有效的犬只免疫和检疫证明。停留超过九十日时，还须按条例办理登记。模型只判断本条列明的证明和登记。 -/
def visitDocumentsComplete (stayDays : Nat)
    (immunizationCertificate quarantineCertificate registered : Bool) : Bool :=
  immunizationCertificate && quarantineCertificate && (decide (stayDays ≤ 90) || registered)

theorem long_stay_requires_registration_with_certificates (days : Nat)
    (longStay : 90 < days) : visitDocumentsComplete days true true false = false := by
  have beyondLimit : ¬ days ≤ 90 := Nat.not_le.mpr longStay
  simp [visitDocumentsComplete, beyondLimit]

example : visitDocumentsComplete 90 true true false = true := by decide
example : visitDocumentsComplete 91 true true true = true := by decide
example : visitDocumentsComplete 90 true false true = false := by decide
```

</details>

> 第三十九条　本条例自2026年11月1日起施行。

[第 39 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [淮安市农贸市场管理条例](https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2)

索引公布日 2022-06-07，施行日 2022-09-01。

> 第七条　农贸市场发生重大传染病疫情等突发事件时，所在地县（区）人民政府应当统筹协调应急处置工作，市场监督管理、卫生健康、生态环境、应急管理等部门应当协同配合，依法履行应急处置职责。

[第 7 条 · 农贸市场突发事件的行政协调与协同职责 · 查看 Lean 形式化](淮安市农贸市场管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场突发事件的行政协调与协同职责。以已认定发生市场突发事件为输入，所在地县区政府负责统筹协调，相关部门负责依法协同处置。 -/
inductive EmergencyActor where
  | localCountyOrDistrict | marketRegulation | health | environment | emergencyManagement
inductive EmergencyRole where
  | coordinate | cooperate
  deriving DecidableEq
def marketEmergencyRole (occurred : Bool) (actor : EmergencyActor) : Option EmergencyRole :=
  if occurred then
    match actor with
    | .localCountyOrDistrict => some .coordinate
    | _ => some .cooperate
  else none
theorem marketRegulatorCooperatesInEmergency :
    marketEmergencyRole true .marketRegulation = some .cooperate := rfl
example : marketEmergencyRole true .localCountyOrDistrict = some .coordinate := rfl
example : marketEmergencyRole false .environment ≠ some .cooperate := by decide
```

</details>

> 第九条　市、县人民政府编制国土空间规划时，应当为农贸市场及其配套设施建设预留空间，在实施新城区建设和旧城区改造时，应当将农贸市场及其配套设施作为公共服务设施统筹规划建设。

[第 9 条 · 市、县人民政府的农贸市场规划职责 · 查看 Lean 形式化](淮安市农贸市场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县人民政府的农贸市场规划职责。编制国土空间规划时预留农贸市场及配套设施建设空间，实施新城区建设和旧城区改造时统筹规划建设。 -/
def mustReserveMarketSpace (cityOrCountyGovernment preparesSpatialPlan : Bool) : Bool :=
  cityOrCountyGovernment && preparesSpatialPlan

def marketSpaceReservationComplete (marketSpace supportingFacilitySpace : Bool) : Bool :=
  marketSpace && supportingFacilitySpace

def mustPlanMarketAsPublicFacility (buildsNewUrbanArea renewsOldUrbanArea : Bool) : Bool :=
  buildsNewUrbanArea || renewsOldUrbanArea

theorem planningAndRenewalTriggerBothDuties (buildsNewArea : Bool) :
    mustReserveMarketSpace true true = true ∧
      mustPlanMarketAsPublicFacility buildsNewArea true = true := by
  cases buildsNewArea <;> decide

example : marketSpaceReservationComplete true true = true := by decide
example : mustReserveMarketSpace true false = false := by decide
example : marketSpaceReservationComplete true false = false := by decide
example : marketSpaceReservationComplete false true = false := by decide
example : mustPlanMarketAsPublicFacility true false = true := by decide
example : mustPlanMarketAsPublicFacility false false = false := by decide
```

</details>

> 第十条　编制农贸市场专项规划应当统筹考虑人口密度、服务半径、消费需求、疫情防控等因素，按照统一规划、合理布局、方便群众、利于交易的原则，合理规划不同规模的农贸市场。

[第 10 条 · 专项规划的行政编制职责中三项布局因素 · 查看 Lean 形式化](淮安市农贸市场管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划的行政编制职责中三项布局因素。编制农贸市场专项规划应统筹考虑人口密度、服务半径及消费需求等因素。 -/
def satisfiesMarketLayoutFactors (populationDensity serviceRadius consumerDemand : Bool) :
    Bool :=
  populationDensity && serviceRadius && consumerDemand

theorem omittingServiceRadiusFailsLayoutFactors (density demand : Bool) :
    satisfiesMarketLayoutFactors density false demand = false := by
  cases density <;> cases demand <;> rfl

example : satisfiesMarketLayoutFactors true true true = true := by decide
example : satisfiesMarketLayoutFactors true true false = false := by decide
```

</details>

> 第十一条　商务部门制定农贸市场建设规范时，应当对下列事项作出规定：
> （一）明确食品检测、消防安全、垃圾收集、污水油烟处理、水电气通信、安防监控、无障碍设施、停车场、公共厕所等设备设施的建设标准。
> （二）划定场内鲜、活、生、熟、干、湿等功能交易区的布局。
> （三）按照规定从事活禽交易的，设立与其他经营区域分离的独立经营区域，设置达到动物防疫条件的设施；活禽存栏、宰杀、销售区相对分离，设置消毒、通风、排水、废弃物处理等设施。
> （四）设立经营鲜活水产、冰鲜水产、腌制食品的相对独立区域，设置防止污水、蓄水外溢与积水沉积的设施。
> （五）设立相对独立的熟食制品经营区域，设置防尘、防蝇、防鼠、防虫等设施。
> （六）法律、法规规定的其他事项。

[第 11 条 · 农贸市场建设规范中的公共设施、交易区布局和分区事项 · 查看 Lean 形式化](淮安市农贸市场管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场建设规范中的公共设施、交易区布局和分区事项。检查无障碍设施、停车场、公厕建设标准及功能交易区布局，鲜活水产等区域与熟食制品区域相对独立。 -/
def marketStandardSelectedCoverage
    (accessible parking toilets functionalLayout aquaticAndPickledArea preparedFoodArea : Bool) : Bool :=
  accessible && parking && toilets && functionalLayout && aquaticAndPickledArea && preparedFoodArea
theorem preparedFoodSeparationRequired (a p t f q : Bool) :
    marketStandardSelectedCoverage a p t f q false = false := by
  simp [marketStandardSelectedCoverage]
example : marketStandardSelectedCoverage true true true true true true = true := rfl
example : marketStandardSelectedCoverage true true true false true true = false := rfl
```

</details>

### [淮安市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28)

索引公布日 2024-04-07，施行日 2024-04-15。

> 第二十三条　列入人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。

[第 23 条 · 市人民代表大会会议审议的撤回程序 · 查看 Lean 形式化](淮安市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会会议审议的撤回程序。法规案已列入议程，提案人在表决前要求撤回，说明理由，经主席团同意并向大会报告后终止审议 -/
def reviewTerminatesOnWithdrawal (onAgenda beforeVote proposedWithdrawal reasonsGiven
    presidiumConsents reportedToAssembly : Bool) : Bool :=
  onAgenda && beforeVote && proposedWithdrawal && reasonsGiven && presidiumConsents &&
    reportedToAssembly

theorem terminationRequiresReportingToAssembly
    (agenda beforeVote request reasons consent report : Bool)
    (h : reviewTerminatesOnWithdrawal agenda beforeVote request reasons consent report = true) :
    report = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : reviewTerminatesOnWithdrawal true true true true true true = true := by decide
example : reviewTerminatesOnWithdrawal true true true true true false = false := by decide
```

</details>

> 第五十条　经省人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告予以公布。
> 地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
> 市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、淮安人大网和《淮安日报》上刊载，在常务委员会公报上刊登的文本为标准文本。

[第 50 条 · 批准、修改及废止的单项公布要求 · 查看 Lean 形式化](淮安市制定地方性法规条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准、修改及废止的单项公布要求。省人大常委会批准后由市人大常委会发布公告，修改后公布新文本，废止时除由其他地方性法规规定废止外发布公告 -/
inductive PublicationEvent where
  | provincialApproval
  | amendment
  | repeal (byAnotherLocalRegulation : Bool)

inductive PublicationRequirement where
  | municipalStandingCommitteeAnnouncement
  | publishNewText
  deriving DecidableEq

def publicationRequiredForEvent : PublicationEvent → Option PublicationRequirement
  | .provincialApproval => some .municipalStandingCommitteeAnnouncement
  | .amendment => some .publishNewText
  | .repeal byAnotherLocalRegulation =>
      if byAnotherLocalRegulation then none else some .municipalStandingCommitteeAnnouncement

theorem repealByAnotherRegulationExceptsRepealAnnouncement :
    publicationRequiredForEvent (.repeal true) = none ∧
      publicationRequiredForEvent (.repeal false) =
        some .municipalStandingCommitteeAnnouncement := by
  exact ⟨rfl, rfl⟩

example : publicationRequiredForEvent .amendment = some .publishNewText := by decide
example : publicationRequiredForEvent (.repeal true) ≠
    some .municipalStandingCommitteeAnnouncement := by decide
```

</details>

### [淮安市古树名木保护条例](https://www.jsrd.gov.cn/qwfb/d_sjfg/202512/t20251205_1191919.shtml)

2025年8月26日通过，2025年9月30日江苏省人大常委会批准。

> 第八条　对古树按照下列标准实行分级保护：
> （一）树龄五百年以上的古树，实行一级保护；
> （二）树龄三百年以上不满五百年的古树，实行二级保护；
> （三）树龄一百年以上不满三百年的古树，实行三级保护。
> 对省人民政府决定提级保护的古树，按照提级后的等级保护。

[第 8 条 · 第一款 · 查看 Lean 形式化](淮安市古树名木保护条例.lean#L16)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Level where
  | first | second | third

def assigned (age : Nat) : Level → Prop
  | .first => 500 ≤ age
  | .second => 300 ≤ age ∧ age < 500
  | .third => 100 ≤ age ∧ age < 300

theorem unique_level (age : Nat) (h : 100 ≤ age) :
    ∃ level : Level, assigned age level ∧ ∀ other, assigned age other → other = level := by
  by_cases high : 500 ≤ age
  · refine ⟨.first, high, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  by_cases mid : 300 ≤ age
  · refine ⟨.second, ⟨mid, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega
  · refine ⟨.third, ⟨h, by omega⟩, ?_⟩
    intro other
    cases other <;> simp [assigned] <;> omega

example : assigned 299 .third ∧ assigned 300 .second := by simp [assigned]
example : assigned 499 .second ∧ assigned 500 .first := by simp [assigned]
```

</details>

### [淮安市古淮河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三条　古淮河设立保护区，保护区范围为古淮河水域及其两岸迎水坡坡顶外延一百米陆域。
> 市人民政府应当在古淮河保护区陆域边界设立公告牌、警示标识和地理界标。

[第 3 条 · 市人民政府在保护区陆域边界设置标识 · 查看 Lean 形式化](淮安市古淮河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府在保护区陆域边界设置标识。保护区陆域边界应同时设立公告牌、警示标识和地理界标。 -/
def protectionBoundarySignsComplete (noticeBoard warningSign geographicMarker : Bool) : Bool :=
  noticeBoard && warningSign && geographicMarker

theorem boundarySignsRequireGeographicMarker (noticeBoard warningSign : Bool) :
    protectionBoundarySignsComplete noticeBoard warningSign false = false := by
  cases noticeBoard <;> cases warningSign <;> rfl

example : protectionBoundarySignsComplete true true true = true := rfl
example : protectionBoundarySignsComplete true false true = false := rfl
```

</details>

> 第十八条　古淮河饮用水水源地划分为饮用水水源保护区和饮用水水源准保护区，饮用水水源保护区包括一级保护区、二级保护区。
> 古淮河饮用水取水口上游一千米至下游五百米水域，及其两岸迎水坡坡顶外延一百米范围内的陆域为一级保护区；一级保护区以外上溯二千米、下延五百米范围内的水域和陆域为二级保护区；二级保护区以外上溯二千米、下延一千米范围内的水域和陆域为准保护区。
> 古淮河饮用水水源地所在的县（区）人民政府应当设立饮用水水源保护区标志牌。

[第 18 条 · 饮用水水源地所在县（区）人民政府设立保护区标志牌 · 查看 Lean 形式化](淮安市古淮河保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源地所在县（区）人民政府设立保护区标志牌。县（区）政府的设牌职责以水源地所在辖区为条件，标志牌对象为饮用水水源保护区，保护区包含一级和二级。 -/
inductive DrinkingWaterZone where
  | primary | secondary | quasiProtected

def drinkingWaterZoneSignDuty (sourceInCounty : Bool) (zone : DrinkingWaterZone) : Bool :=
  sourceInCounty && (match zone with
    | .primary | .secondary => true
    | .quasiProtected => false)

theorem sourceCountySignsCoverBothProtectedLevels :
    drinkingWaterZoneSignDuty true .primary = true ∧
    drinkingWaterZoneSignDuty true .secondary = true := ⟨rfl, rfl⟩

example : drinkingWaterZoneSignDuty false .primary = false := rfl
example : drinkingWaterZoneSignDuty true .quasiProtected = false := rfl
```

</details>

### [淮安市周恩来纪念地保护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca)

索引公布日 2025-10-13，施行日 2025-10-13。

> 第七条　纪念地的保护区域分为保护范围、建设控制地带和风貌协调区。
> 市人民政府应当将纪念地保护范围、建设控制地带、风貌协调区作为城市总体规划的强制性内容。

[第 7 条 · 城市总体规划的强制性内容 · 查看 Lean 形式化](淮安市周恩来纪念地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市总体规划的强制性内容。市人民政府应将纪念地保护范围、建设控制地带和风貌协调区作为城市总体规划的强制性内容。 -/
def includesMandatoryAreas (protectionArea constructionControlBelt landscapeCoordinationArea : Bool) : Bool :=
  protectionArea && constructionControlBelt && landscapeCoordinationArea

theorem mandatoryPlanRequiresCoordinationArea (protectionArea constructionControlBelt : Bool) :
    includesMandatoryAreas protectionArea constructionControlBelt false = false := by
  simp [includesMandatoryAreas]

example : includesMandatoryAreas true true true = true := by decide
example : includesMandatoryAreas true true false = false := by decide
```

</details>

> 第八条　周恩来故居保护范围依法确定为：东至文渠河西岸，西至楚州博物馆东墙，南至镇淮楼西路，北至勺湖幼儿园南墙。
> 建设控制地带依法确定为：东至龙窝巷，西至西长街，南至镇淮楼西路，北至小人堂巷。
> 风貌协调区确定为：东至韩信南路，西至西长街，南至文渠河，北至西门大街。

[第 8 条 · 故居三区的四向法定边界 · 查看 Lean 形式化](淮安市周恩来纪念地保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 故居三区的四向法定边界。按保护范围、建设控制地带及风貌协调区分别核对东、西、南、北边界。 -/
inductive ResidenceZone where
  | protectedArea | constructionControl | landscapeCoordination
structure ResidenceLimits where
  east : String
  west : String
  south : String
  north : String
def residenceLimits : ResidenceZone → ResidenceLimits
  | .protectedArea => ⟨"文渠河西岸", "楚州博物馆东墙", "镇淮楼西路", "勺湖幼儿园南墙"⟩
  | .constructionControl => ⟨"龙窝巷", "西长街", "镇淮楼西路", "小人堂巷"⟩
  | .landscapeCoordination => ⟨"韩信南路", "西长街", "文渠河", "西门大街"⟩
theorem residenceSharesSouthernBoundary :
    (residenceLimits .protectedArea).south = (residenceLimits .constructionControl).south := rfl
example : (residenceLimits .landscapeCoordination).west = "西长街" := rfl
example : (residenceLimits .protectedArea).east ≠ "龙窝巷" := by decide
```

</details>

> 第九条　周恩来童年读书旧址保护范围依法确定为：西至院落围墙，北、东至围墙外六米，南至漕运路。
> 建设控制地带依法确定为：西距保护范围线六十米，北距保护范围线六十米，东至勤政路，南至里运河。
> 风貌协调区确定为：东至利苑路，西至清河路，南至里运河，北至公园路。

[第 9 条 · 童年读书旧址三区法定边界 · 查看 Lean 形式化](淮安市周恩来纪念地保护条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 童年读书旧址三区法定边界。区分围墙或道路等具名边界、围墙外六米的保护范围边界及距保护范围线六十米的建设控制边界。 -/
inductive SchoolZone where
  | protectedArea | constructionControl | landscapeCoordination
inductive SchoolEdge where
  | landmark (name : String)
  | outsideWall (meters : Nat)
  | fromProtectionLine (meters : Nat)
  deriving DecidableEq
structure SchoolLimits where
  east : SchoolEdge
  west : SchoolEdge
  south : SchoolEdge
  north : SchoolEdge
def schoolLimits : SchoolZone → SchoolLimits
  | .protectedArea => ⟨.outsideWall 6, .landmark "院落围墙", .landmark "漕运路", .outsideWall 6⟩
  | .constructionControl =>
    ⟨.landmark "勤政路", .fromProtectionLine 60, .landmark "里运河", .fromProtectionLine 60⟩
  | .landscapeCoordination => ⟨.landmark "利苑路", .landmark "清河路", .landmark "里运河", .landmark "公园路"⟩
theorem schoolSiteEastNorthWallOffsets :
    (schoolLimits .protectedArea).east = .outsideWall 6 ∧
    (schoolLimits .protectedArea).north = .outsideWall 6 := ⟨rfl, rfl⟩
example : (schoolLimits .constructionControl).west = .fromProtectionLine 60 := rfl
example : (schoolLimits .constructionControl).north ≠ .outsideWall 60 := by decide
```

</details>

> 第十条　周恩来纪念馆保护范围确定为：纪念馆本体围墙内（含水域）。
> 建设控制地带确定为：东至楚州大道，西至北门大街，南至永怀西路，北至长安路。
> 风貌协调区确定为：东至楚州大道，西、南至文渠河，北至莲花东路。

[第 10 条 · 纪念馆保护范围及两类外围地带的边界 · 查看 Lean 形式化](淮安市周恩来纪念地保护条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 纪念馆保护范围及两类外围地带的边界。保护范围按纪念馆本体围墙以内认定且包括其中水域，两类外围地带分别以法定地标限定。 -/
inductive MemorialSurface where
  | land | water
def memorialProtected (insideMainWall : Bool) (_ : MemorialSurface) : Bool :=
  insideMainWall
inductive MemorialOuterZone where
  | constructionControl | landscapeCoordination
structure MemorialLimits where
  east : String
  west : String
  south : String
  north : String
def memorialOuterLimits : MemorialOuterZone → MemorialLimits
  | .constructionControl => ⟨"楚州大道", "北门大街", "永怀西路", "长安路"⟩
  | .landscapeCoordination => ⟨"楚州大道", "文渠河", "文渠河", "莲花东路"⟩
theorem waterInsideMemorialWallProtected :
    memorialProtected true .water = true := rfl
example : (memorialOuterLimits .landscapeCoordination).west = "文渠河" := rfl
example : memorialProtected false .water = false := rfl
```

</details>

> 第二十六条　佩戴、张贴、悬挂周恩来肖像或者开展纪念周恩来的活动应当庄重，利用周恩来形象开发文化创意产品应当合法、得体。

[第 26 条 · 以周恩来形象开发文化创意产品 · 查看 Lean 形式化](淮安市周恩来纪念地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以周恩来形象开发文化创意产品。开发文化创意产品时，使用周恩来形象应当同时合法、得体。 -/
def culturalProductUseComplies (lawful appropriate : Bool) : Bool :=
  lawful && appropriate

theorem lawfulnessDoesNotSatisfyProductRuleWithoutDecorum (lawful : Bool) :
    culturalProductUseComplies lawful false = false := by
  simp [culturalProductUseComplies]

example : culturalProductUseComplies true true = true := by decide
example : culturalProductUseComplies true false = false := by decide
```

</details>

### [淮安市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687)

索引公布日 2022-08-05，施行日 2022-08-05。

> 第七条　城市新建区、旧城改造区、新建道路以及管线密集区等重点地段，应当同步规划并根据实际有计划地建设地下综合管廊。

[第 7 条 · 所列举重点地段同步规划 · 查看 Lean 形式化](淮安市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 所列举重点地段同步规划。城市新建区、旧城改造区、新建道路或者管线密集区应当同步规划地下综合管廊，建设应结合实际有计划地进行 -/
def listedAreaRequiresConcurrentPlanning
    (newUrbanArea oldCityRenewal newRoad pipelineDenseArea : Bool) : Bool :=
  newUrbanArea || oldCityRenewal || newRoad || pipelineDenseArea

theorem newRoadTriggersConcurrentPlanning (newUrbanArea oldCityRenewal pipelineDenseArea : Bool) :
    listedAreaRequiresConcurrentPlanning newUrbanArea oldCityRenewal true pipelineDenseArea =
      true := by
  simp [listedAreaRequiresConcurrentPlanning]

example : listedAreaRequiresConcurrentPlanning false false false true = true := by decide
example : listedAreaRequiresConcurrentPlanning false false false false = false := by decide
```

</details>

> 第十九条　建有综合管廊的区域，除因技术条件无法纳入综合管廊外，地下管线应当进入综合管廊。

[第 19 条 · 管线入廊义务与技术例外 · 查看 Lean 形式化](淮安市地下管线管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管线入廊义务与技术例外。建有综合管廊且技术条件允许纳入时，地下管线应当进入综合管廊 -/
def undergroundPipelineMustEnter (corridorBuilt technicallyUnableToEnter : Bool) : Bool :=
  corridorBuilt && !technicallyUnableToEnter

theorem technicalImpossibilityExceptsEntry (corridorBuilt : Bool) :
    undergroundPipelineMustEnter corridorBuilt true = false := by
  cases corridorBuilt <;> decide

example : undergroundPipelineMustEnter true false = true := by decide
example : undergroundPipelineMustEnter false false = false := by decide
```

</details>

### [淮安市地理标志促进和保护条例](https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3)

索引公布日 2024-06-05，施行日 2024-08-01。

> 第十四条　地理标志申请经批准或者登记、注册后，申请人为该地理标志管理人。
> 地理标志管理人、使用人应当按照相应的标准、管理规范或者规则要求，保证产品质量，维护品牌形象和信誉，提升品牌价值。
> 地理标志管理人不得通过制定、发布含有排除、限制竞争内容的章程、规则、决定、通知、标准等方式实施垄断。

[第 14 条 · 申请人取得管理人身份 · 查看 Lean 形式化](淮安市地理标志促进和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请人取得管理人身份。申请获批准、登记或注册之一后，申请人取得管理人身份 -/
def applicantBecomesManager (applicant approved registered recorded : Bool) : Bool :=
  applicant && (approved || registered || recorded)

theorem applicantBecomesManagerAfterRecognition (approved registered recorded : Bool)
    (recognized : (approved || registered || recorded) = true) :
    applicantBecomesManager true approved registered recorded = true := by
  simp [applicantBecomesManager, recognized]

example : applicantBecomesManager true false false true = true := by decide
example : applicantBecomesManager true false false false = false := by decide
example : applicantBecomesManager false true false false = false := by decide
```

</details>

> 第十七条　擅自使用地理标志专用标志，或者使用与地理标志专用标志相近、易产生误解的名称或者标识，致使公众将该产品误认为地理标志产品的，依照相关法律、法规处理。

[第 17 条 · 相近名称或标识误导 · 查看 Lean 形式化](淮安市地理标志促进和保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相近名称或标识误导。就相近名称或标识的路径刻画使用、易产生误解及公众实际误认的条件 -/
def similarMarkHandling
    (usedSimilarNameOrMark likelyMisleading publicMistookProduct : Bool) : Bool :=
  usedSimilarNameOrMark && likelyMisleading && publicMistookProduct

theorem similarMarkRequiresPublicMistake (usedSimilarNameOrMark likelyMisleading : Bool) :
    similarMarkHandling usedSimilarNameOrMark likelyMisleading false = false := by
  simp [similarMarkHandling]

example : similarMarkHandling true true true = true := by decide
example : similarMarkHandling true true false = false := by decide
example : similarMarkHandling true false true = false := by decide
```

</details>

### [淮安市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第三条　本市大运河世界文化遗产的保护范围和要求以申报世界遗产文本《中国大运河》为准。列入各级文物保护单位的大运河文化遗产的保护范围和建设控制地带以各级人民政府划定并公布的为准。其他列入淮安市大运河文化遗产保护名录的大运河文化遗产保护范围以淮安市大运河文化遗产保护规划为准。

[第 3 条 · 世界遗产、文保单位及名录其他遗产的保护范围依据 · 查看 Lean 形式化](淮安市大运河文化遗产保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 世界遗产、文保单位及名录其他遗产的保护范围依据。按经认定的类别选择对应的文件；另列世界遗产保护要求和文保单位建设控制地带依据。 -/
inductive CanalHeritage where
  | world | protectedUnit | otherListed
inductive BoundarySource where
  | nomination | publishedGovernmentBoundary | cityProtectionPlan
  deriving DecidableEq
def protectionRangeSource : CanalHeritage → BoundarySource
  | .world => .nomination
  | .protectedUnit => .publishedGovernmentBoundary
  | .otherListed => .cityProtectionPlan
def protectionRequirementSource : CanalHeritage → Option BoundarySource
  | .world => some .nomination
  | _ => none
def constructionControlSource : CanalHeritage → Option BoundarySource
  | .protectedUnit => some .publishedGovernmentBoundary
  | _ => none
theorem listedOtherUsesProtectionPlan :
    protectionRangeSource .otherListed = .cityProtectionPlan := rfl
example : protectionRequirementSource .world = some .nomination := rfl
example : constructionControlSource .protectedUnit ≠ some .cityProtectionPlan := by decide
```

</details>

> 第十四条　在大运河世界文化遗产区和缓冲区以及市级以上文物保护单位保护范围和建设控制地带内进行工程建设的，实行建设项目遗产影响评估制度、土地出让或者划拨前工程建设考古前置制度，考古调查、勘探手续由市文物主管部门依法办理。

[第 14 条 · 大运河遗产相关区域的工程建设 · 查看 Lean 形式化](淮安市大运河文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大运河遗产相关区域的工程建设。四类法定区域内的工程建设须实行遗产影响评估和土地出让或划拨前考古前置，考古调查、勘探手续由市文物主管部门依法办理。 -/
structure ConstructionLocation where
  inWorldHeritageArea : Bool
  inBufferArea : Bool
  inProtectedAreaOfMunicipalOrHigherSite : Bool
  inConstructionControlZoneOfMunicipalOrHigherSite : Bool

def heritageConstructionMeasuresApply
    (buildingProject : Bool) (location : ConstructionLocation) : Bool :=
  buildingProject && (location.inWorldHeritageArea || location.inBufferArea ||
    location.inProtectedAreaOfMunicipalOrHigherSite ||
    location.inConstructionControlZoneOfMunicipalOrHigherSite)

def heritageConstructionMeasuresMet (buildingProject : Bool) (location : ConstructionLocation)
    (heritageImpactAssessment priorArchaeology : Bool) : Bool :=
  !heritageConstructionMeasuresApply buildingProject location ||
    (heritageImpactAssessment && priorArchaeology)

theorem constructionInBufferAreaTriggersBothRequirements :
    heritageConstructionMeasuresMet true ⟨false, true, false, false⟩ true false = false ∧
    heritageConstructionMeasuresMet true ⟨false, true, false, false⟩ false true = false := by
  decide

example : heritageConstructionMeasuresMet true ⟨false, false, false, true⟩ true true = true := by
  decide

example : heritageConstructionMeasuresApply false ⟨true, false, false, false⟩ = false := by
  decide
```

</details>

> 第三十二条　市、县（区）文化主管部门对列入国家和省级非物质文化遗产代表性项目名录的大运河沿线非物质文化遗产，推荐申报国家和省级代表性传承人；对本级人民政府批准公布的大运河沿线非物质文化遗产代表性项目，应当认定代表性传承人；对各级代表性传承人进行培训，指导相关代表性传承人开展传习活动，定期对代表性传承人的传习活动进行考核评估，并给予相应资助。

[第 32 条 · 沿线非物质文化遗产代表性传承人的申报与认定 · 查看 Lean 形式化](淮安市大运河文化遗产保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 沿线非物质文化遗产代表性传承人的申报与认定。国家级和省级名录触发推荐申报相应层级传承人，本级人民政府批准公布代表性项目触发传承人认定义务。 -/
def inheritorRecommendationRequired
    (alongCanal listedNationally listedProvincially : Bool) : Bool :=
  alongCanal && (listedNationally || listedProvincially)

def inheritorRecognitionRequired (alongCanal locallyApprovedAndPublished : Bool) : Bool :=
  alongCanal && locallyApprovedAndPublished

theorem localProjectApprovalTriggersRecognition :
    inheritorRecognitionRequired true true = true ∧
    inheritorRecommendationRequired true false false = false := by decide

example : inheritorRecommendationRequired true false true = true := by decide
example : inheritorRecognitionRequired false true = false := by decide
```

</details>

### [淮安市市容管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第二十九条　市、县（区）人民政府应当合理规划布局农贸市场，按照标准化市场设置与管理规范要求，配套建设相关设施，引导经营者进入市场从事经营活动。
> 农贸市场开办者应当合理划分区域，保持设施完好、车辆停放有序、环境卫生整洁。

[第 29 条 · 农贸市场开办者的管理要求 · 查看 Lean 形式化](淮安市市容管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农贸市场开办者的管理要求。应合理划分区域，保持设施完好、车辆停放有序和环境卫生整洁 -/
def marketOperatorConditionsMet (reasonableZoning intactFacilities orderlyParking
    cleanEnvironment : Bool) : Bool :=
  reasonableZoning && intactFacilities && orderlyParking && cleanEnvironment

theorem marketConditionsRequireIntactFacilities (zoning parking clean : Bool) :
    marketOperatorConditionsMet zoning false parking clean = false := by
  simp [marketOperatorConditionsMet]

example : marketOperatorConditionsMet true true true true = true := by decide
example : marketOperatorConditionsMet true true false true = false := by decide
```

</details>

> 第三十六条　清运垃圾应当采用密闭方式，按照规定的时间和线路将生活垃圾运送至转运站，做到日产日清。

[第 36 条 · 生活垃圾清运 · 查看 Lean 形式化](淮安市市容管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾清运。应采用密闭方式，按规定时间和线路运至转运站，并做到日产日清 -/
def wasteCollectionConditionsMet (sealed onSchedule prescribedRoute
    reachedTransferStation clearedDaily : Bool) : Bool :=
  sealed && onSchedule && prescribedRoute && reachedTransferStation && clearedDaily

theorem collectionRequiresPrescribedRoute (sealed schedule station daily : Bool) :
    wasteCollectionConditionsMet sealed schedule false station daily = false := by
  simp [wasteCollectionConditionsMet]

example : wasteCollectionConditionsMet true true true true true = true := by decide
example : wasteCollectionConditionsMet true true true true false = false := by decide
```

</details>

### [淮安市建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十一条　建筑垃圾产生单位或者个人承担建筑垃圾处置费用。

[第 11 条 · 建筑垃圾处置费用的承担条件 · 查看 Lean 形式化](淮安市建筑垃圾管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾处置费用的承担条件。产生建筑垃圾的单位或个人承担该处置费用 -/
def debrisDisposalCostsBorne (unitOrIndividual generatedConstructionWaste costForDisposal : Bool) : Bool :=
  unitOrIndividual && generatedConstructionWaste && costForDisposal

theorem debrisDisposalCostsBorneBoundary :
    debrisDisposalCostsBorne true true true = true ∧ debrisDisposalCostsBorne true true false = false := by decide

example : debrisDisposalCostsBorne true true true = true := by decide
example : debrisDisposalCostsBorne true true false = false := by decide
```

</details>

> 第十九条　装饰装修垃圾产生的单位或者个人应当在装饰装修前将装饰装修的时间、地点、规模等信息告知管理责任人，将装饰装修垃圾分类袋装后堆放至管理责任人指定的暂存场所，并承担相应的处置费用。

[第 19 条 · 装修垃圾产生者的告知、堆放和费用义务 · 查看 Lean 形式化](淮安市建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 装修垃圾产生者的告知、堆放和费用义务。产生者应当事先告知管理责任人装修相关信息，分类袋装后堆放至指定场所，并承担相应处置费用。 -/
def renovationWasteDuties
    (priorNotice sortedAndBagged designatedStorage bearsDisposalCosts : Bool) : Bool :=
  priorNotice && sortedAndBagged && designatedStorage && bearsDisposalCosts

theorem renovationDutiesRequireDisposalCosts (notice bagged storage : Bool) :
    renovationWasteDuties notice bagged storage false = false := by
  simp [renovationWasteDuties]

example : renovationWasteDuties true true true true = true := by decide
example : renovationWasteDuties true true false true = false := by decide
```

</details>

> 第二十一条　市、县（区）人民政府应当对建筑垃圾资源化利用给予政策扶持。
> 鼓励和引导社会资本加大对建筑垃圾资源化利用项目的投入，支持建筑垃圾资源化利用新技术、新工艺的研发和应用。

[第 21 条 · 建筑垃圾资源化利用中的支持方向 · 查看 Lean 形式化](淮安市建筑垃圾管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾资源化利用中的支持方向。市、县（区）人民政府应当提供政策扶持。条文另列鼓励和引导社会资本加大项目投入以及支持新技术、新工艺研发和应用。 -/
def resourceUseMeasures
    (governmentPolicy investmentEncouragement technologySupport : Bool) : Bool :=
  governmentPolicy && investmentEncouragement && technologySupport

theorem jointMeasuresIncludePolicySupport (investmentEncouragement technologySupport : Bool) :
    resourceUseMeasures false investmentEncouragement technologySupport = false := by
  simp [resourceUseMeasures]

example : resourceUseMeasures true true true = true := by decide
example : resourceUseMeasures false true true = false := by decide
```

</details>

### [淮安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第四十八条　因违反本条例规定应当受到行政处罚的违法行为人，申请参加并按要求完成行政执法部门安排的社会服务的，行政执法部门可以依法从轻、减轻处罚或者不予处罚。

[第 48 条 · 社会服务与行政处罚裁量 · 查看 Lean 形式化](淮安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务与行政处罚裁量。因违反本条例应受行政处罚的行为人申请参加并按要求完成执法部门安排的社会服务，执法部门可以依法从轻、减轻或者不予处罚。 -/
def serviceBasedDiscretionAvailable
    (subjectToPenalty applied completedAsRequired : Bool) : Bool :=
  subjectToPenalty && applied && completedAsRequired

theorem serviceBasedDiscretionRequiresApplication
    (subjectToPenalty completedAsRequired : Bool) :
    serviceBasedDiscretionAvailable subjectToPenalty false completedAsRequired = false := by
  cases subjectToPenalty <;> rfl

example : serviceBasedDiscretionAvailable true true true = true := rfl
example : serviceBasedDiscretionAvailable true true false = false := rfl
```

</details>

> 第四十九条　违反本条例规定拒不履行处罚决定的，作出处罚决定的行政执法部门除依法进行处理外，应当将处罚决定作为当事人个人信用信息予以记录。

[第 49 条 · 拒不履行处罚决定的处理和信用记录 · 查看 Lean 形式化](淮安市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不履行处罚决定的处理和信用记录。行为人违反本条例规定拒不履行处罚决定时，作出处罚决定的部门除依法处理外，还应将处罚决定记入当事人个人信用信息。 -/
def refusalDutiesMet (refused handled creditRecorded : Bool) : Bool :=
  !refused || (handled && creditRecorded)

theorem refusalHandlingRequiresCreditRecord (handled : Bool) :
    refusalDutiesMet true handled false = false := by
  cases handled <;> rfl

example : refusalDutiesMet true true true = true := rfl
example : refusalDutiesMet true false true = false := rfl
```

</details>

### [淮安市文物保护条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc)

索引公布日 2017-12-15，施行日 2018-03-01。

> 第十九条　不可移动文物按照下列规定确定保护管理责任人：
> （一）国有不可移动文物的使用人为保护管理责任人；
> （二）非国有不可移动文物的所有人为保护管理责任人，但所有人和使用人有合法约定的，从其约定；
> （三）不可移动文物所有权不明确、国有不可移动文物无使用人或者使用人不明确的，由所在地县（区）人民政府指定保护管理责任人。
> 市、县（区）人民政府应当与不可移动文物保护管理责任人签订文物保护责任书。

[第 19 条 · 第一款保护管理责任人的确定 · 查看 Lean 形式化](淮安市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款保护管理责任人的确定。所有权不明或国有文物没有明确使用人，由所在地县（区）政府指定。非国有文物依合法约定确定，无约定时由所有人承担。 -/
inductive HeritageOwnership where
  | unclear | stateOwned | nonStateOwned

inductive CustodianBasis where
  | countyDesignation | user | agreement | owner
  deriving DecidableEq

def custodianBasis (ownership : HeritageOwnership)
    (identifiedUser lawfulAgreement : Bool) : CustodianBasis :=
  match ownership with
  | .unclear => .countyDesignation
  | .stateOwned => if identifiedUser then .user else .countyDesignation
  | .nonStateOwned => if lawfulAgreement then .agreement else .owner

theorem countyDesignation (ownership : HeritageOwnership)
    (identifiedUser lawfulAgreement : Bool) :
    custodianBasis ownership identifiedUser lawfulAgreement = .countyDesignation ↔
      ownership = .unclear ∨ (ownership = .stateOwned ∧ identifiedUser = false) := by
  cases ownership <;> cases identifiedUser <;> cases lawfulAgreement <;> simp [custodianBasis]

example : custodianBasis .stateOwned false false = .countyDesignation := by decide

example : custodianBasis .nonStateOwned true true ≠ .owner := by decide
```

</details>

> 第二十一条　在文物保护单位的建设控制地带内，禁止建设、经营危险化学品项目，禁止存储危险化学品以及进行其他可能影响文物保护单位安全、历史风貌及其环境的活动。

[第 21 条 · 建设控制地带禁止活动 · 查看 Lean 形式化](淮安市文物保护条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带禁止活动。禁止所列危险化学品项目的建设经营和储存，及其他可能影响文物单位安全风貌环境的活动 -/
def heritageControlAreaProhibition (inConstructionControlZone hazardousChemicalProject hazardousChemicalStorage threatensHeritage : Bool) : Bool :=
  inConstructionControlZone && (hazardousChemicalProject || hazardousChemicalStorage || threatensHeritage)

theorem heritageControlAreaProhibitionBoundary :
    heritageControlAreaProhibition true true true true = true ∧ heritageControlAreaProhibition false true true true = false := by decide

example : heritageControlAreaProhibition true true true true = true := by decide
example : heritageControlAreaProhibition false true true true = false := by decide
```

</details>

> 第二十四条　因工程建设需要，经依法批准同意迁移或者拆除不可移动文物的，建设单位应当在所在地文物行政部门指导监督下做好测绘、摄像和文字记录等资料收集工作。
> 经依法批准同意迁移不可移动文物的，建设单位应当事先制定科学的迁移保护方案，落实移建地址和经费，移建工程与不可移动文物迁移同步进行，并由文物行政部门组织专家进行验收。

[第 24 条 · 依法批准的工程迁移或拆除 · 查看 Lean 形式化](淮安市文物保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法批准的工程迁移或拆除。经依法批准因工程建设迁移或拆除不可移动文物时，应在当地文物行政部门指导监督下收集测绘、摄像及文字记录。迁移另须事先制定保护方案、落实移建地址和经费、同步移建并经文物行政部门组织专家验收。 -/
inductive HeritageWork where
  | relocation | demolition

def surveyedRecordsComply (supervised surveyed filmed written : Bool) : Prop :=
  supervised = true ∧ surveyed = true ∧ filmed = true ∧ written = true

def relocationMeasuresComply (advancePlan site funding simultaneous expertAcceptance : Bool) : Prop :=
  advancePlan = true ∧ site = true ∧ funding = true ∧ simultaneous = true ∧
    expertAcceptance = true

def approvedWorkComplies (work : HeritageWork) (records measures : Prop) : Prop :=
  match work with
  | .relocation => records ∧ measures
  | .demolition => records

theorem approvedRelocationNeedsBoth (records measures : Prop) :
    approvedWorkComplies .relocation records measures ↔ records ∧ measures := Iff.rfl

example : approvedWorkComplies .relocation
    (surveyedRecordsComply true true true true)
    (relocationMeasuresComply true true true true true) := by
  unfold approvedWorkComplies surveyedRecordsComply relocationMeasuresComply
  decide

example : ¬ approvedWorkComplies .relocation
    (surveyedRecordsComply true true true true)
    (relocationMeasuresComply true true false true true) := by
  unfold approvedWorkComplies surveyedRecordsComply relocationMeasuresComply
  decide
```

</details>

### [淮安市永久性绿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第八条　永久性绿地一经确定公布，市、县人民政府应当在绿地区域设置显著标识，注明永久性绿地名称、界址、决定单位、决定时间、管理责任单位等内容。

[第 8 条 · 永久性绿地标识 · 查看 Lean 形式化](淮安市永久性绿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 永久性绿地标识。确定公布后，市、县政府应当在绿地区域设置显著标识，注明名称、界址、决定单位及时间、管理责任单位等 -/
def article8SignDutyMet (published onSiteConspicuous greenSpaceName boundaries
    decidingAuthority decisionDate responsibleManager : Bool) : Bool :=
  !published || (onSiteConspicuous && greenSpaceName && boundaries &&
    decidingAuthority && decisionDate && responsibleManager)

theorem designatedGreenSpaceSignRequiresManager (responsibleManager : Bool) :
    article8SignDutyMet true true true true true true responsibleManager = true ↔
      responsibleManager = true := by
  simp [article8SignDutyMet]

example : article8SignDutyMet true true true true true true true = true := by decide

example : article8SignDutyMet true true true true true true false = false := by decide
```

</details>

> 第十六条　对经市、县人民代表大会常务委员会审议批准调整范围和用途的永久性绿地，实行占补平衡的补偿制度。
> 市、县人民政府应当在调整范围和用途的永久性绿地半径一公里范围内，按“面积不减、品质不降”的原则新建绿地予以补偿，并在一年内完成建设。

[第 16 条 · 经常委会批准调整范围和用途后的新建绿地补偿 · 查看 Lean 形式化](淮安市永久性绿地保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经常委会批准调整范围和用途后的新建绿地补偿。市、县人民政府应在原绿地半径一公里范围内新建补偿绿地，达到面积不减、品质不降，并在一年内完成 -/
def article16CompensationDutyMet (approvedAdjustment newlyBuilt qualityMaintained
    completedWithinYear : Bool) (distanceMeters oldArea newArea : Nat) : Bool :=
  !approvedAdjustment || (newlyBuilt && decide (distanceMeters ≤ 1000) &&
    decide (oldArea ≤ newArea) && qualityMaintained && completedWithinYear)

theorem compensationRequiresRadiusAndArea (distanceMeters oldArea newArea : Nat) :
    article16CompensationDutyMet true true true true distanceMeters oldArea newArea = true ↔
      distanceMeters ≤ 1000 ∧ oldArea ≤ newArea := by
  simp [article16CompensationDutyMet, Bool.and_eq_true]

example : article16CompensationDutyMet true true true true 1000 200 200 = true := by decide

example : article16CompensationDutyMet true true true true 1001 200 200 = false := by decide

example : article16CompensationDutyMet true true true true 1000 200 199 = false := by decide
```

</details>

### [淮安市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b)

索引公布日 2025-08-08，施行日 2025-08-08。

> 第十九条　对生态区位重要、生态功能明显，尚不适宜设立自然保护区和自然公园的湿地，县（区）人民政府可以因地制宜，建立湿地保护小区。
> 湿地保护小区保护方案，由县（区）自然资源主管部门会同有关部门以及镇人民政府（街道办事处）确定。

[第 19 条 · 湿地保护小区的设立条件 · 查看 Lean 形式化](淮安市湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地保护小区的设立条件。生态区位重要、生态功能明显且尚不适宜设立自然保护区和自然公园时，县（区）人民政府可以因地制宜建立湿地保护小区。 -/
def protectionZoneEligible
    (importantLocation evidentFunction suitableReserve suitablePark : Bool) : Bool :=
  importantLocation && evidentFunction && !suitableReserve && !suitablePark

theorem protectionZoneConditions (importantLocation evidentFunction suitableReserve suitablePark : Bool) :
    protectionZoneEligible importantLocation evidentFunction suitableReserve suitablePark = true ↔
    importantLocation = true ∧ evidentFunction = true ∧ suitableReserve = false ∧ suitablePark = false := by
  cases importantLocation <;> cases evidentFunction <;>
    cases suitableReserve <;> cases suitablePark <;> decide

example : protectionZoneEligible true true false false = true := by decide
example : protectionZoneEligible true true true false = false := by decide
```

</details>

> 第二十四条　市、县（区）人民政府应当建立湿地生态保护补偿制度，对因湿地保护致使合法权益受到损害的湿地所有者或者使用者依法给予补偿。

[第 24 条 · 湿地生态保护补偿对象 · 查看 Lean 形式化](淮安市湿地保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 湿地生态保护补偿对象。湿地所有者或者使用者因湿地保护致使合法权益受到损害的，依法给予补偿。 -/
def compensationEligible (owner user lawfulInterestHarmed causedByProtection : Bool) : Bool :=
  (owner || user) && lawfulInterestHarmed && causedByProtection

theorem compensationConditions (owner user lawfulInterestHarmed causedByProtection : Bool) :
    compensationEligible owner user lawfulInterestHarmed causedByProtection = true ↔
    (owner = true ∨ user = true) ∧ lawfulInterestHarmed = true ∧ causedByProtection = true := by
  cases owner <;> cases user <;>
    cases lawfulInterestHarmed <;> cases causedByProtection <;> decide

example : compensationEligible false true true true = true := by decide
example : compensationEligible true false true false = false := by decide
```

</details>

### [淮安市餐厨垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b)

索引公布日 2023-04-10，施行日 2023-06-01。

> 第九条　市、县城市管理部门应当通过招标等公平竞争方式，选择具备条件的餐厨垃圾收集、运输、处置服务企业，依法颁发服务许可证，并向社会公布。
> 未取得服务许可证的单位和个人不得从事餐厨垃圾经营性收集、运输、处置活动。

[第 9 条 · 第九条第二款 · 查看 Lean 形式化](淮安市餐厨垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第二款。单位和个人无服务许可证时，不得开展经营性餐厨垃圾收集、运输或处置 -/
inductive WasteService where
  | collection | transport | disposal

def wasteServiceProhibited (licensed commercial : Bool) (_service : WasteService) : Bool :=
  !licensed && commercial

theorem allCommercialWasteServicesProhibitedWithoutLicense (service : WasteService) :
    wasteServiceProhibited false true service = true := rfl

example : wasteServiceProhibited false true .transport = true := rfl
example : wasteServiceProhibited true true .collection = false := rfl
example : wasteServiceProhibited false false .disposal = false := rfl
```

</details>

> 第十九条　单位和个人有权对违反本条例的行为向城市管理等相关部门投诉和举报。
> 城市管理等相关部门应当公布投诉举报渠道和方式，对投诉举报及时调查处理。

[第 19 条 · 第十九条第二款 · 查看 Lean 形式化](淮安市餐厨垃圾管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十九条第二款。城市管理等相关部门应公布投诉举报渠道和方式，收到投诉举报后还应及时调查处理 -/
def complaintDutiesMet (channelsPublished methodsPublished received timelyInvestigated
    timelyHandled : Bool) : Bool :=
  channelsPublished && methodsPublished &&
    (!received || (timelyInvestigated && timelyHandled))

theorem publishedChannelsAloneDoNotSatisfyComplaintDuties :
    complaintDutiesMet true true true true false = false := rfl

example : complaintDutiesMet true true true true true = true := rfl
example : complaintDutiesMet true true false false false = true := rfl
example : complaintDutiesMet true false true true true = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [淮安国家历史文化名城保护条例](原文/淮安国家历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L14) · [7](淮安国家历史文化名城保护条例.lean#L56) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [9](淮安国家历史文化名城保护条例.lean#L11) · [第 10 条 · 规定要求核对](条文补录1401.lean#L26) · [第 11 条 · 规划方案核对](条文补录1401.lean#L39) · [第 12 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 条件禁止](条文补录401.lean#L15) · [17](淮安国家历史文化名城保护条例.lean#L27) · [第 18 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 19 条 · 并列义务](条文补录401.lean#L28) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L51) · [第 23 条 · 法律法规转致](条文补录1001.lean#L13) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L12) · [26](淮安国家历史文化名城保护条例.lean#L74) · [第 27 条 · 何时开始施行](条文补录001.lean#L14) |
| [淮安市乡村人居环境改善促进条例](原文/淮安市乡村人居环境改善促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843bd84b2fbf) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 会同办理](条文补录1201.lean#L13) · [第 6 条 · 村居委员会职责](条文补录701.lean#L14) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 9 条 · 并列两项任务](条文补录1101.lean#L26) · [第 10 条 · 并列义务](条文补录401.lean#L41) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 义务](行为规范001.lean#L62) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [15](淮安市乡村人居环境改善促进条例.lean#L11) · [第 16 条 · 职责分工事项](条文补录801.lean#L26) · [17](淮安市乡村人居环境改善促进条例.lean#L43) · [第 18 条 · 义务](行为规范001.lean#L66) · [第 19 条 · 义务](行为规范001.lean#L70) · [第 20 条 · 义务](行为规范001.lean#L74) · [第 21 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 22 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L78) · [第 24 条 · 直接负责事项](条文补录801.lean#L41) · [第 25 条 · 职责分工事项](条文补录801.lean#L56) · [第 26 条 · 及时办理](条文补录1201.lean#L26) · [第 27 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 28 条 · 及时办理](条文补录1201.lean#L39) · [第 29 条 · 义务](行为规范001.lean#L82) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 31 条 · 法律法规转致](条文补录1001.lean#L39) · [第 32 条 · 罚款区间](数值规则.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 34 条 · 何时开始施行](条文补录14201.lean#L14) |
| [淮安市优化营商环境条例](原文/淮安市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967be213501d49) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [6](淮安市优化营商环境条例.lean#L11) · [第 7 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 10 条 · 分项禁止](条文补录301.lean#L52) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 14 条 · 社会公开](条文补录1201.lean#L52) · [第 15 条 · 义务与禁止](条文补录601.lean#L14) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 17 条 · 义务](行为规范001.lean#L16) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 数量上限](条文补录101.lean#L13) · [第 21 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L54) · [第 23 条 · 数量下限](条文补录101.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务](行为规范001.lean#L24) · [26](淮安市优化营商环境条例.lean#L31) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 28 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 29 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 30 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 31 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 35 条 · 明示途径核对](条文补录2701.lean#L25) · [第 36 条 · 义务](行为规范001.lean#L28) · [第 37 条 · 组织实施主体](条文补录2201.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L32) · [第 39 条 · 义务](行为规范001.lean#L36) · [第 40 条 · 义务](行为规范001.lean#L40) · [第 41 条 · 义务](行为规范001.lean#L44) · [第 42 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 43 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 46 条 · 何时开始施行](条文补录14201.lean#L28) |
| [淮安市住宅小区电动自行车充电安全管理条例](原文/淮安市住宅小区电动自行车充电安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192b328f11319e4) | 10 | [第 1 条 · 地域和事项](条文补录301.lean#L76) · [第 2 条 · 并列三项任务](条文补录1101.lean#L52) · [第 3 条 · 及时办理](条文补录1201.lean#L65) · [4](淮安市住宅小区电动自行车充电安全管理条例.lean#L11) · [第 5 条 · 禁止行为](条文补录001.lean#L27) · [第 6 条 · 及时办理](条文补录1201.lean#L78) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 8 条 · 罚款区间](数值规则.lean#L24) · [9](淮安市住宅小区电动自行车充电安全管理条例.lean#L28) · [第 10 条 · 何时开始施行](条文补录001.lean#L46) |
| [淮安市住宅物业管理条例](原文/淮安市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df) | 93 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 并列两项任务](条文补录1101.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 鼓励事项](条文补录1501.lean#L12) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 7 条 · 阶段义务](条文补录501.lean#L15) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L28) · [第 12 条 · 日数余量](条文补录001.lean#L59) · [13](淮安市住宅物业管理条例.lean#L67) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 16 条 · 逐项权利核对](条文补录4301.lean#L28) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [19](淮安市住宅物业管理条例.lean#L11) · [第 20 条 · 工作日数余量](条文补录001.lean#L75) · [第 21 条 · 日数余量](条文补录001.lean#L97) · [第 22 条 · 义务](行为规范001.lean#L89) · [第 23 条 · 办理管理主体](条文补录2201.lean#L25) · [第 24 条 · 日数余量](条文补录001.lean#L112) · [第 25 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 26 条 · 分句条件义务](条文补录601.lean#L40) · [第 27 条 · 列举情形之一](条文补录301.lean#L109) · [第 28 条 · 数量下限](条文补录101.lean#L37) · [第 29 条 · 鼓励事项](条文补录1501.lean#L26) · [第 30 条 · 日数余量](条文补录001.lean#L133) · [第 31 条 · 分项义务](条文补录301.lean#L131) · [第 32 条 · 日数余量](条文补录001.lean#L155) · [第 33 条 · 分项禁止](条文补录301.lean#L158) · [第 34 条 · 限期指令核对](条文补录2601.lean#L12) · [第 35 条 · 按项核对明列禁止](条文补录9301.lean#L46) · [第 36 条 · 日数余量](条文补录001.lean#L174) · [第 37 条 · 列举情形之一](条文补录301.lean#L184) · [第 38 条 · 日数余量](条文补录001.lean#L188) · [第 39 条 · 分句条件义务](条文补录601.lean#L53) · [第 40 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 41 条 · 义务](行为规范001.lean#L93) · [第 42 条 · 义务](行为规范001.lean#L97) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 44 条 · 义务](行为规范001.lean#L101) · [第 45 条 · 数量上限](条文补录101.lean#L56) · [第 46 条 · 签署事项核对](条文补录3001.lean#L12) · [第 47 条 · 义务](行为规范001.lean#L105) · [第 48 条 · 日数余量](条文补录001.lean#L204) · [第 49 条 · 会同办理](条文补录1201.lean#L91) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 51 条 · 期限余量](数值规则.lean#L40) · [第 52 条 · 禁止行为](条文补录001.lean#L218) · [第 53 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 54 条 · 提前量](条文补录101.lean#L75) · [第 55 条 · 义务](行为规范001.lean#L109) · [第 56 条 · 分句条件义务](条文补录601.lean#L66) · [第 57 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 58 条 · 数量上限](条文补录101.lean#L88) · [第 59 条 · 条件义务](条文补录401.lean#L80) · [第 60 条 · 条件义务](条文补录401.lean#L93) · [第 61 条 · 数量下限](条文补录101.lean#L101) · [第 62 条 · 条件义务](条文补录401.lean#L106) · [第 63 条 · 数量上限](条文补录101.lean#L114) · [第 64 条 · 数量上限](条文补录101.lean#L127) · [第 65 条 · 条件禁止](条文补录401.lean#L119) · [第 66 条 · 可选办理方式](条文补录3101.lean#L26) · [第 67 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 68 条 · 义务](行为规范001.lean#L113) · [第 69 条 · 分句条件义务](条文补录601.lean#L92) · [70](淮安市住宅物业管理条例.lean#L33) · [第 71 条 · 数量下限](条文补录101.lean#L140) · [第 72 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 73 条 · 制定文件](条文补录1601.lean#L38) · [第 74 条 · 并列三项任务](条文补录1101.lean#L78) · [第 75 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 76 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 77 条 · 组织开展职责核对](条文补录2801.lean#L13) · [第 78 条 · 分项义务](条文补录301.lean#L204) · [第 79 条 · 首项核对列明工作](条文补录17501.lean#L12) · [第 80 条 · 条件义务](条文补录401.lean#L132) · [第 81 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 82 条 · 义务](行为规范001.lean#L117) · [第 83 条 · 加强工作](条文补录1701.lean#L25) · [第 84 条 · 罚款区间](条文补录001.lean#L241) · [第 85 条 · 罚款区间](条文补录001.lean#L260) · [第 86 条 · 罚款区间](条文补录001.lean#L280) · [第 87 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 88 条 · 罚款区间](条文补录001.lean#L293) · [第 89 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 90 条 · 法律法规转致](条文补录1001.lean#L78) · [第 91 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 92 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L11) · [第 93 条 · 何时开始施行](条文补录14201.lean#L42) |
| [淮安市住宅电梯安全条例](原文/淮安市住宅电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d69b7f8302de) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L124) · [第 6 条 · 义务](行为规范001.lean#L128) · [第 7 条 · 条件义务](条文补录401.lean#L145) · [第 8 条 · 分项义务](条文补录301.lean#L227) · [第 9 条 · 禁止事项正反记录核对](条文补录9701.lean#L72) · [第 10 条 · 分项义务](条文补录301.lean#L246) · [11](淮安市住宅电梯安全条例.lean#L11) · [第 12 条 · 并列原则核对](条文补录1401.lean#L52) · [第 13 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 14 条 · 日数余量](条文补录001.lean#L306) · [第 15 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L11) · [第 16 条 · 期限余量](数值规则.lean#L54) · [第 17 条 · 义务](行为规范001.lean#L132) · [第 18 条 · 分项义务](条文补录301.lean#L265) · [第 19 条 · 义务](行为规范001.lean#L136) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 禁止行为](条文补录001.lean#L322) · [第 23 条 · 禁止行为](条文补录001.lean#L338) · [第 24 条 · 禁止行为](条文补录001.lean#L355) · [第 25 条 · 工作日数余量](条文补录001.lean#L374) · [26](淮安市住宅电梯安全条例.lean#L30) · [第 27 条 · 分项义务](条文补录301.lean#L283) · [第 28 条 · 义务](行为规范001.lean#L140) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 30 条 · 及时办理](条文补录1201.lean#L104) · [第 31 条 · 数量下限](条文补录101.lean#L161) · [第 32 条 · 分项义务](条文补录301.lean#L303) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 罚款区间](条文补录001.lean#L389) · [第 36 条 · 罚款区间](条文补录001.lean#L402) · [第 37 条 · 罚款区间](条文补录001.lean#L415) · [第 38 条 · 罚款区间](条文补录001.lean#L429) · [第 39 条 · 罚款区间](条文补录001.lean#L442) · [第 40 条 · 罚款区间](条文补录001.lean#L455) · [第 41 条 · 罚款区间](条文补录001.lean#L468) · [第 42 条 · 罚款区间](条文补录001.lean#L483) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 44 条 · 何时开始施行](条文补录14201.lean#L56) |
| [淮安市停车场管理条例](原文/淮安市停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 7 条 · 义务](行为规范001.lean#L147) · [第 8 条 · 义务](行为规范001.lean#L151) · [第 9 条 · 义务](行为规范001.lean#L155) · [第 10 条 · 鼓励事项](条文补录1501.lean#L54) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L159) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 14 条 · 分项义务](条文补录301.lean#L325) · [第 15 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 16 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 17 条 · 鼓励事项](条文补录1501.lean#L68) · [第 18 条 · 分句条件义务](条文补录601.lean#L105) · [第 19 条 · 并列行为核对](条文补录2301.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L158) · [第 21 条 · 分项义务](条文补录301.lean#L346) · [第 22 条 · 期限余量](数值规则.lean#L71) · [第 23 条 · 分句条件禁止](条文补录601.lean#L118) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [26](淮安市停车场管理条例.lean#L11) · [第 27 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [28](淮安市停车场管理条例.lean#L32) · [第 29 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 30 条 · 擅自行为限制](条文补录1301.lean#L39) · [31](淮安市停车场管理条例.lean#L90) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 33 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 34 条 · 义务](行为规范001.lean#L163) · [第 35 条 · 罚款区间](条文补录001.lean#L496) · [第 36 条 · 罚款区间](条文补录001.lean#L509) · [第 37 条 · 罚款区间](条文补录001.lean#L522) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 39 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 40 条 · 何时开始施行](条文补录14201.lean#L70) |
| [淮安市养犬管理条例](原文/淮安市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19a3fd5d03ef6) | 39 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [6](淮安市养犬管理条例.lean#L11) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 8 条 · 义务](行为规范001.lean#L170) · [第 9 条 · 主体权利行使](条文补录901.lean#L12) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 日数余量](条文补录001.lean#L536) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 日数余量](条文补录001.lean#L550) · [第 14 条 · 并列义务](条文补录401.lean#L184) · [第 15 条 · 日数余量](条文补录001.lean#L568) · [第 16 条 · 分项义务](条文补录301.lean#L371) · [第 17 条 · 分项义务](条文补录301.lean#L392) · [第 18 条 · 工作日数余量](条文补录001.lean#L582) · [第 19 条 · 日数余量](条文补录001.lean#L595) · [20](淮安市养犬管理条例.lean#L35) · [第 21 条 · 禁止行为](条文补录001.lean#L611) · [第 22 条 · 适用语境与履行义务](条文补录14805.lean#L11) · [第 23 条 · 适用语境与履行义务](条文补录14805.lean#L28) · [第 24 条 · 条件许可行为](条文补录901.lean#L25) · [第 25 条 · 条件义务](条文补录401.lean#L197) · [第 26 条 · 政策表述与资格](条文补录1901.lean#L83) · [第 27 条 · 普遍禁止](条文补录701.lean#L27) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 29 条 · 日数余量](条文补录001.lean#L632) · [第 30 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 罚款区间](条文补录001.lean#L645) · [第 33 条 · 罚款区间](条文补录001.lean#L659) · [第 34 条 · 罚款区间](条文补录001.lean#L672) · [第 35 条 · 罚款区间](条文补录001.lean#L686) · [第 36 条 · 罚款区间](条文补录001.lean#L700) · [第 37 条 · 罚款区间](条文补录001.lean#L713) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [39](施行日期.lean#L1) |
| [淮安市农贸市场管理条例](原文/淮安市农贸市场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a12d0181939ecc0e1fe2) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L416) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [7](淮安市农贸市场管理条例.lean#L63) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L77) · [9](淮安市农贸市场管理条例.lean#L11) · [10](淮安市农贸市场管理条例.lean#L37) · [11](淮安市农贸市场管理条例.lean#L84) · [第 12 条 · 义务](行为规范001.lean#L177) · [第 13 条 · 并列三项任务](条文补录1101.lean#L91) · [第 14 条 · 分句条件义务](条文补录601.lean#L131) · [第 15 条 · 并列原则核对](条文补录1401.lean#L65) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 17 条 · 数量下限](条文补录101.lean#L178) · [第 18 条 · 条件义务](条文补录401.lean#L210) · [第 19 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 20 条 · 罚款区间](条文补录001.lean#L726) · [第 21 条 · 罚款区间](条文补录001.lean#L743) · [第 22 条 · 罚款区间](数值规则.lean#L88) · [第 23 条 · 罚款区间](条文补录001.lean#L756) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 25 条 · 法律法规转致](条文补录1001.lean#L169) · [第 26 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 27 条 · 何时开始施行](条文补录14201.lean#L84) |
| [淮安市制定地方性法规条例](原文/淮安市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L432) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 法律转致](条文补录1001.lean#L182) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 9 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 10 条 · 义务](行为规范001.lean#L184) · [第 11 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 12 条 · 直接负责事项](条文补录801.lean#L131) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 14 条 · 分句条件义务](条文补录601.lean#L144) · [第 15 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L157) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L39) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [23](淮安市制定地方性法规条例.lean#L11) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L195) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L38) · [第 28 条 · 条件义务](条文补录401.lean#L223) · [第 29 条 · 决定审批主体](条文补录2201.lean#L38) · [第 30 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 32 条 · 条件义务](条文补录401.lean#L236) · [第 33 条 · 阶段义务](条文补录501.lean#L54) · [第 34 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 35 条 · 制定编制主体](条文补录2201.lean#L51) · [第 36 条 · 派员职责核对](条文补录2801.lean#L52) · [第 37 条 · 报告报送要求](条文补录2401.lean#L11) · [第 38 条 · 报告报送要求](条文补录2401.lean#L24) · [第 39 条 · 分句条件义务](条文补录601.lean#L170) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L31) · [第 43 条 · 过半数](条文补录101.lean#L208) · [第 44 条 · 可选决策程序](条文补录3101.lean#L82) · [第 45 条 · 可选办理方式](条文补录3101.lean#L96) · [第 46 条 · 可选决策程序](条文补录3101.lean#L110) · [第 47 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 49 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [50](淮安市制定地方性法规条例.lean#L30) · [第 51 条 · 阶段义务](条文补录501.lean#L67) · [第 52 条 · 过半数](条文补录101.lean#L221) · [第 53 条 · 期限余量](数值规则.lean#L101) · [第 54 条 · 数量下限](条文补录101.lean#L237) · [第 55 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 56 条 · 条件义务](条文补录401.lean#L249) · [第 57 条 · 条件义务](条文补录401.lean#L262) · [第 58 条 · 周期办理](条文补录1201.lean#L117) · [第 59 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 60 条 · 加强工作](条文补录1701.lean#L51) · [第 61 条 · 何时开始施行](条文补录14201.lean#L98) |
| [淮安市古树名木保护条例](原文/淮安市古树名木保护条例.md) | [法源](https://www.jsrd.gov.cn/qwfb/d_sjfg/202512/t20251205_1191919.shtml) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录48101.lean#L33) · [第 2 条 · 地域与主事项核对](条文补录48101.lean#L59) · [第 3 条 · 多项原则分项复核](条文补录48101.lean#L84) · [第 4 条 · 加强工作](条文补录48101.lean#L110) · [第 5 条 · 职责分工事项](条文补录48101.lean#L133) · [第 6 条 · 并列四项任务](条文补录48101.lean#L160) · [第 7 条 · 单位及个人监督权核对](条文补录48101.lean#L183) · [8](淮安市古树名木保护条例.lean#L16) · [第 9 条 · 择一事由和适用性核对](条文补录48101.lean#L209) · [第 10 条 · 条件许可行为](条文补录48101.lean#L239) · [第 11 条 · 条件义务](条文补录48101.lean#L266) · [第 12 条 · 建立或设立事项](条文补录48101.lean#L316) · [第 13 条 · 遵照依据核对](条文补录48101.lean#L340) · [第 14 条 · 明示主体的整句履行义务](条文补录48101.lean#L363) · [第 15 条 · 办理管理主体](条文补录48101.lean#L391) · [第 16 条 · 条件义务](条文补录48101.lean#L279) · [第 17 条 · 层级履行核对](条文补录48101.lean#L416) · [第 18 条 · 主体许可行为](条文补录48101.lean#L442) · [第 19 条 · 并列行为核对](条文补录48101.lean#L466) · [第 20 条 · 分句条件义务](条文补录48101.lean#L507) · [第 21 条 · 按引导语核对前两项禁止事项](条文补录48101.lean#L530) · [第 22 条 · 办理行为及其法定或书面要求](条文补录48101.lean#L556) · [第 23 条 · 条件义务](条文补录48101.lean#L292) · [第 24 条 · 并列行为核对](条文补录48101.lean#L480) · [第 25 条 · 正向行为及其限定核对](条文补录48101.lean#L586) · [第 26 条 · 法律法规转致](条文补录48101.lean#L614) · [第 27 条 · 刑事责任分支](条文补录48101.lean#L639) · [第 28 条 · 何时开始施行](条文补录48101.lean#L664) |
| [淮安市古淮河保护条例](原文/淮安市古淮河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [3](淮安市古淮河保护条例.lean#L11) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L191) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 9 条 · 协助职责核对](条文补录2801.lean#L65) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 条件义务](条文补录401.lean#L275) · [第 13 条 · 直接负责事项](条文补录801.lean#L146) · [第 14 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 15 条 · 直接负责事项](条文补录801.lean#L161) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 17 条 · 并列两项任务](条文补录1101.lean#L104) · [18](淮安市古淮河保护条例.lean#L27) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 20 条 · 禁止行为](条文补录001.lean#L769) · [第 21 条 · 禁止行为](条文补录001.lean#L786) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L117) · [第 26 条 · 禁止行为](条文补录001.lean#L804) · [第 27 条 · 周期办理](条文补录1201.lean#L130) · [第 28 条 · 层级履行核对](条文补录4701.lean#L28) · [第 29 条 · 职责主体与前置条件](条文补录19601.lean#L29) · [第 30 条 · 规定要求核对](条文补录1401.lean#L78) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 32 条 · 加强工作](条文补录1701.lean#L64) · [第 33 条 · 加强工作](条文补录1701.lean#L77) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 36 条 · 法律法规转致](条文补录1001.lean#L195) · [第 37 条 · 罚款区间](数值规则.lean#L114) · [第 38 条 · 罚款区间](条文补录001.lean#L825) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 42 条 · 何时开始施行](条文补录14201.lean#L112) |
| [淮安市周恩来纪念地保护条例](原文/淮安市周恩来纪念地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14802.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L198) · [第 5 条 · 义务](行为规范001.lean#L202) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [7](淮安市周恩来纪念地保护条例.lean#L11) · [8](淮安市周恩来纪念地保护条例.lean#L52) · [9](淮安市周恩来纪念地保护条例.lean#L75) · [10](淮安市周恩来纪念地保护条例.lean#L105) · [第 11 条 · 分项义务](条文补录301.lean#L451) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 13 条 · 协调关系核对](条文补录2701.lean#L38) · [第 14 条 · 规定要求核对](条文补录1401.lean#L91) · [第 15 条 · 义务](行为规范001.lean#L206) · [第 16 条 · 义务](行为规范001.lean#L210) · [第 17 条 · 义务](行为规范001.lean#L214) · [第 18 条 · 阶段义务](条文补录501.lean#L93) · [第 19 条 · 义务](行为规范001.lean#L218) · [第 20 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 禁止行为](条文补录001.lean#L843) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 23 条 · 义务](行为规范001.lean#L222) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 25 条 · 禁止行为](条文补录001.lean#L866) · [26](淮安市周恩来纪念地保护条例.lean#L27) · [第 27 条 · 加强工作](条文补录1701.lean#L90) · [第 28 条 · 义务](行为规范001.lean#L226) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 31 条 · 义务](行为规范001.lean#L230) · [第 32 条 · 周期办理](条文补录1201.lean#L143) · [第 33 条 · 并列两项任务](条文补录1101.lean#L130) · [第 34 条 · 并列三项任务](条文补录1101.lean#L143) · [第 35 条 · 罚款区间](条文补录001.lean#L883) · [第 36 条 · 罚款区间](数值规则.lean#L127) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 38 条 · 法律法规转致](条文补录1001.lean#L234) · [第 39 条 · 何时开始施行](条文补录14201.lean#L126) |
| [淮安市地下管线管理条例](原文/淮安市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 5 条 · 并列两项任务](条文补录1101.lean#L156) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [7](淮安市地下管线管理条例.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 明确事项核对](条文补录3001.lean#L38) · [第 10 条 · 阶段义务](条文补录501.lean#L106) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 12 条 · 阶段义务](条文补录501.lean#L119) · [第 13 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 14 条 · 阶段义务](条文补录501.lean#L132) · [第 15 条 · 条件义务](条文补录401.lean#L301) · [第 16 条 · 阶段义务](条文补录501.lean#L145) · [第 17 条 · 阶段义务](条文补录501.lean#L158) · [第 18 条 · 通知告知要求](条文补录2401.lean#L37) · [19](淮安市地下管线管理条例.lean#L28) · [第 20 条 · 义务](行为规范001.lean#L237) · [第 21 条 · 义务](行为规范001.lean#L241) · [第 22 条 · 义务](行为规范001.lean#L245) · [第 23 条 · 立即办理](条文补录1201.lean#L156) · [第 24 条 · 条件义务](条文补录401.lean#L314) · [第 25 条 · 义务](行为规范001.lean#L249) · [第 26 条 · 分项义务](条文补录301.lean#L469) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 28 条 · 义务](行为规范001.lean#L253) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 30 条 · 条件义务](条文补录401.lean#L327) · [第 31 条 · 禁止行为](条文补录001.lean#L901) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L257) · [第 34 条 · 义务](行为规范001.lean#L261) · [第 35 条 · 条件义务](条文补录401.lean#L340) · [第 36 条 · 规定要求核对](条文补录1401.lean#L117) · [第 37 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 38 条 · 任一情形](条文补录001.lean#L920) · [第 39 条 · 任一情形](条文补录001.lean#L935) · [第 40 条 · 罚款区间](条文补录001.lean#L952) · [第 41 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 42 条 · 罚款区间](数值规则.lean#L140) · [第 43 条 · 罚款区间](条文补录001.lean#L967) · [第 44 条 · 罚款区间](条文补录001.lean#L980) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 46 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 47 条 · 可选参照与事项核对](条文补录8501.lean#L109) · [第 48 条 · 地方分句所引依据的类别与衔接方式](条文补录30501.lean#L8) · [第 49 条 · 何时开始施行](条文补录14201.lean#L140) |
| [淮安市地理标志促进和保护条例](原文/淮安市地理标志促进和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019072b53e9b2ff3) | 18 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 职责分工事项](条文补录801.lean#L176) · [第 4 条 · 组织开展活动](条文补录1701.lean#L103) · [第 5 条 · 制定文件](条文补录1601.lean#L168) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 11 条 · 义务](行为规范001.lean#L268) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 13 条 · 并列两项任务](条文补录1101.lean#L182) · [14](淮安市地理标志促进和保护条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L272) · [第 16 条 · 期限余量](数值规则.lean#L153) · [17](淮安市地理标志促进和保护条例.lean#L30) · [第 18 条 · 何时开始施行](条文补录001.lean#L993) |
| [淮安市大运河文化遗产保护条例](原文/淮安市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](淮安市大运河文化遗产保护条例.lean#L73) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L279) · [第 6 条 · 并列两项任务](条文补录1101.lean#L195) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L283) · [第 9 条 · 及时办理](条文补录1201.lean#L169) · [第 10 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 加强工作](条文补录1701.lean#L116) · [第 12 条 · 层级履行核对](条文补录4701.lean#L43) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [14](淮安市大运河文化遗产保护条例.lean#L11) · [第 15 条 · 工作措施与目标分列核对](条文补录15001.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 17 条 · 制定文件](条文补录1601.lean#L181) · [第 18 条 · 义务](行为规范001.lean#L287) · [第 19 条 · 会同办理](条文补录1201.lean#L182) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 23 条 · 禁止行为](条文补录001.lean#L1006) · [第 24 条 · 层级履行核对](条文补录4701.lean#L58) · [第 25 条 · 义务](行为规范001.lean#L291) · [第 26 条 · 层级履行核对](条文补录4701.lean#L73) · [第 27 条 · 层级履行核对](条文补录4701.lean#L88) · [第 28 条 · 加强工作](条文补录1701.lean#L129) · [第 29 条 · 加强工作](条文补录1701.lean#L142) · [第 30 条 · 会同职责核对](条文补录2801.lean#L91) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [32](淮安市大运河文化遗产保护条例.lean#L44) · [第 33 条 · 并列义务](条文补录401.lean#L353) · [第 34 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 35 条 · 罚款区间](数值规则.lean#L167) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 37 条 · 法律法规转致](条文补录1001.lean#L273) · [第 38 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 39 条 · 何时开始施行](条文补录14201.lean#L154) |
| [淮安市市容管理条例](原文/淮安市市容管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0843a14bb2faa) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 义务](行为规范001.lean#L298) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 7 条 · 义务](行为规范001.lean#L302) · [第 8 条 · 义务](行为规范001.lean#L306) · [第 9 条 · 列举情形之一](条文补录301.lean#L489) · [第 10 条 · 条件义务](条文补录401.lean#L366) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 12 条 · 罚款区间](条文补录001.lean#L1026) · [第 13 条 · 直接负责事项](条文补录801.lean#L206) · [第 14 条 · 罚款区间](条文补录001.lean#L1047) · [第 15 条 · 罚款区间](条文补录001.lean#L1073) · [第 16 条 · 罚款区间](条文补录001.lean#L1088) · [第 17 条 · 罚款区间](条文补录001.lean#L1102) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 19 条 · 分句条件义务](条文补录601.lean#L248) · [第 20 条 · 罚款区间](条文补录001.lean#L1116) · [第 21 条 · 罚款区间](条文补录001.lean#L1137) · [第 22 条 · 罚款区间](数值规则.lean#L183) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 24 条 · 罚款区间](条文补录001.lean#L1155) · [第 25 条 · 罚款区间](条文补录001.lean#L1171) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 27 条 · 义务](行为规范001.lean#L310) · [第 28 条 · 罚款区间](条文补录001.lean#L1185) · [29](淮安市市容管理条例.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L1205) · [第 31 条 · 罚款区间](条文补录001.lean#L1222) · [第 32 条 · 罚款区间](条文补录001.lean#L1236) · [第 33 条 · 罚款区间](条文补录001.lean#L1250) · [第 34 条 · 义务](行为规范001.lean#L314) · [第 35 条 · 普遍义务](条文补录701.lean#L40) · [36](淮安市市容管理条例.lean#L28) · [第 37 条 · 及时办理](条文补录1201.lean#L195) · [第 38 条 · 全部条件](条文补录001.lean#L1264) · [第 39 条 · 罚款区间](条文补录001.lean#L1284) · [第 40 条 · 分句条件义务](条文补录601.lean#L261) · [第 41 条 · 罚款区间](条文补录001.lean#L1303) · [第 42 条 · 罚款区间](条文补录001.lean#L1319) · [第 43 条 · 罚款区间](条文补录001.lean#L1335) · [第 44 条 · 分项义务](条文补录301.lean#L510) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 46 条 · 分句条件义务](条文补录601.lean#L274) · [第 47 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 48 条 · 罚款区间](条文补录001.lean#L1351) · [第 49 条 · 并列两项任务](条文补录1101.lean#L208) · [第 50 条 · 义务](行为规范001.lean#L318) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 53 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 54 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 55 条 · 何时开始施行](条文补录14201.lean#L168) |
| [淮安市建筑垃圾管理条例](原文/淮安市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L530) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 会同办理](条文补录1201.lean#L208) · [第 7 条 · 义务](行为规范001.lean#L325) · [第 8 条 · 规定要求核对](条文补录1401.lean#L130) · [第 9 条 · 批准或同意等前提](条文补录501.lean#L171) · [第 10 条 · 禁止](行为规范001.lean#L329) · [11](淮安市建筑垃圾管理条例.lean#L54) · [第 12 条 · 义务](行为规范001.lean#L333) · [第 13 条 · 分项义务](条文补录301.lean#L547) · [第 14 条 · 分项义务](条文补录301.lean#L567) · [第 15 条 · 分项义务](条文补录301.lean#L586) · [第 16 条 · 分项义务](条文补录301.lean#L604) · [第 17 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 18 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [19](淮安市建筑垃圾管理条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L337) · [21](淮安市建筑垃圾管理条例.lean#L27) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 制定编制主体](条文补录2201.lean#L64) · [第 24 条 · 义务](行为规范001.lean#L341) · [第 25 条 · 条件义务](条文补录401.lean#L379) · [第 26 条 · 分句条件义务](条文补录601.lean#L287) · [第 27 条 · 任一情形](条文补录001.lean#L1370) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 29 条 · 法律法规转致](条文补录1001.lean#L312) · [第 30 条 · 罚款区间](数值规则.lean#L197) · [第 31 条 · 罚款区间](条文补录001.lean#L1386) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 33 条 · 何时开始施行](条文补录14201.lean#L182) |
| [淮安市文明行为促进条例](原文/淮安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a) | 51 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L624) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 并列义务](条文补录401.lean#L392) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 单项政策用词核对](条文补录14804.lean#L10) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 10 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L67) · [第 12 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L105) · [第 14 条 · 单项政策用词核对](条文补录6401.lean#L124) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 16 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 17 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L348) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 20 条 · 义务](行为规范001.lean#L352) · [第 21 条 · 义务](行为规范001.lean#L356) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 23 条 · 并列义务](条文补录401.lean#L405) · [第 24 条 · 并列两项任务](条文补录1101.lean#L221) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 并列两项任务](条文补录1101.lean#L234) · [第 30 条 · 义务](行为规范001.lean#L360) · [第 31 条 · 义务](行为规范001.lean#L364) · [第 32 条 · 义务](行为规范001.lean#L368) · [第 33 条 · 义务](行为规范001.lean#L372) · [第 34 条 · 并列义务](条文补录401.lean#L418) · [第 35 条 · 并列两项任务](条文补录1101.lean#L247) · [第 36 条 · 鼓励事项](条文补录1501.lean#L110) · [第 37 条 · 主体许可行为](条文补录901.lean#L51) · [第 38 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 39 条 · 主体许可行为](条文补录901.lean#L64) · [第 40 条 · 并列三项任务](条文补录1101.lean#L260) · [第 41 条 · 首项明确行为的行使权利](条文补录18401.lean#L28) · [第 42 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 44 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 45 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L79) · [第 46 条 · 罚款区间](数值规则.lean#L210) · [第 47 条 · 罚款区间](条文补录001.lean#L1399) · [48](淮安市文明行为促进条例.lean#L11) · [49](淮安市文明行为促进条例.lean#L28) · [第 50 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 51 条 · 何时开始施行](条文补录14201.lean#L196) |
| [淮安市文物保护条例](原文/淮安市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L641) · [第 3 条 · 明示工作方针与并列要求](条文补录25101.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L431) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 6 条 · 并列两项任务](条文补录1101.lean#L273) · [第 7 条 · 义务](行为规范001.lean#L379) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 层级履行核对](条文补录4701.lean#L103) · [第 11 条 · 周期办理](条文补录1201.lean#L221) · [第 12 条 · 义务](行为规范001.lean#L383) · [第 13 条 · 层级履行核对](条文补录4701.lean#L118) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L387) · [第 17 条 · 会同分工核对](条文补录4401.lean#L12) · [第 18 条 · 普遍禁止](条文补录701.lean#L66) · [19](淮安市文物保护条例.lean#L11) · [第 20 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [21](淮安市文物保护条例.lean#L90) · [第 22 条 · 阶段义务](条文补录501.lean#L184) · [第 23 条 · 条件义务](条文补录401.lean#L444) · [24](淮安市文物保护条例.lean#L44) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 27 条 · 加强工作](条文补录1701.lean#L155) · [第 28 条 · 日数余量](条文补录001.lean#L1412) · [第 29 条 · 阶段义务](条文补录501.lean#L197) · [第 30 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 32 条 · 可选申请及提议](条文补录3101.lean#L138) · [第 33 条 · 义务](行为规范001.lean#L391) · [第 34 条 · 义务](行为规范001.lean#L395) · [第 35 条 · 实际情况和需要核对](条文补录7401.lean#L11) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 37 条 · 单项政策用词核对](条文补录6401.lean#L143) · [第 38 条 · 并列原则核对](条文补录1401.lean#L143) · [第 39 条 · 义务](行为规范001.lean#L399) · [第 40 条 · 及时办理](条文补录1201.lean#L234) · [第 41 条 · 按项核对明列职责](条文补录9301.lean#L63) · [第 42 条 · 义务](行为规范001.lean#L403) · [第 43 条 · 周期办理](条文补录1201.lean#L247) · [第 44 条 · 罚款区间](数值规则.lean#L223) · [第 45 条 · 罚款区间](条文补录001.lean#L1429) · [第 46 条 · 罚款区间](条文补录001.lean#L1445) · [第 47 条 · 罚款区间](条文补录001.lean#L1458) · [第 48 条 · 罚款区间](条文补录001.lean#L1471) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 50 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 52 条 · 何时开始施行](条文补录14201.lean#L210) |
| [淮安市永久性绿地保护条例](原文/淮安市永久性绿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084394fc4230d) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 并列义务](条文补录401.lean#L457) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 7 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [8](淮安市永久性绿地保护条例.lean#L11) · [第 9 条 · 直接负责事项](条文补录801.lean#L236) · [第 10 条 · 分句条件义务](条文补录601.lean#L300) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 12 条 · 分句条件义务](条文补录601.lean#L313) · [第 13 条 · 并列两项任务](条文补录1101.lean#L286) · [第 14 条 · 禁止行为](条文补录001.lean#L1484) · [第 15 条 · 禁止](行为规范001.lean#L410) · [16](淮安市永久性绿地保护条例.lean#L30) · [第 17 条 · 数量上限](条文补录101.lean#L250) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 19 条 · 工作日数余量](条文补录001.lean#L1505) · [第 20 条 · 条件义务](条文补录401.lean#L470) · [第 21 条 · 罚款区间](数值规则.lean#L236) · [第 22 条 · 分句条件义务](条文补录601.lean#L326) · [第 23 条 · 倍数罚款](条文补录101.lean#L263) · [第 24 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 25 条 · 罚款区间](条文补录001.lean#L1518) · [第 26 条 · 倍数罚款](条文补录101.lean#L277) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 28 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 29 条 · 何时开始施行](条文补录14201.lean#L224) |
| [淮安市湿地保护条例](原文/淮安市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 5 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 6 条 · 并列三项任务](条文补录1101.lean#L299) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L417) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 会同办理](条文补录1201.lean#L260) · [第 11 条 · 分句条件义务](条文补录601.lean#L339) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 13 条 · 工作日数余量](条文补录001.lean#L1534) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 16 条 · 并列义务](条文补录401.lean#L483) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L152) · [19](淮安市湿地保护条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L421) · [第 21 条 · 规划方案核对](条文补录1401.lean#L156) · [第 22 条 · 层级履行核对](条文补录4701.lean#L133) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L352) · [24](淮安市湿地保护条例.lean#L30) · [第 25 条 · 层级履行核对](条文补录4701.lean#L148) · [第 26 条 · 层级权限核对](条文补录4701.lean#L163) · [第 27 条 · 分工和明示地域核对](条文补录6801.lean#L70) · [第 28 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 29 条 · 分项义务](条文补录301.lean#L657) · [第 30 条 · 并列两项任务](条文补录1101.lean#L312) · [第 31 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 33 条 · 法律法规转致](条文补录1001.lean#L364) · [第 34 条 · 罚款区间](数值规则.lean#L249) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 36 条 · 何时开始施行](条文补录14201.lean#L238) |
| [淮安市餐厨垃圾管理条例](原文/淮安市餐厨垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb35fd7e431b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L680) · [第 3 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 6 条 · 义务](行为规范001.lean#L428) · [第 7 条 · 义务](行为规范001.lean#L432) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [9](淮安市餐厨垃圾管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L436) · [第 11 条 · 分项义务](条文补录301.lean#L696) · [第 12 条 · 数量下限](条文补录101.lean#L291) · [第 13 条 · 分项义务](条文补录301.lean#L716) · [第 14 条 · 禁止行为](条文补录001.lean#L1550) · [第 15 条 · 义务](行为规范001.lean#L440) · [第 16 条 · 并列两项任务](条文补录1101.lean#L325) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 18 条 · 义务](行为规范001.lean#L444) · [19](淮安市餐厨垃圾管理条例.lean#L30) · [第 20 条 · 法律法规转致](条文补录1001.lean#L390) · [第 21 条 · 罚款区间](条文补录001.lean#L1568) · [第 22 条 · 罚款区间](条文补录001.lean#L1581) · [第 23 条 · 罚款区间](数值规则.lean#L262) · [第 24 条 · 何时开始施行](条文补录14201.lean#L252) |

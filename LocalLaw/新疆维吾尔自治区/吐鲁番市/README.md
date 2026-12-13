# 吐鲁番市地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 368 / 368 个可计条号，其中 356 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [吐鲁番市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a)

按索引 2024-10-10 公布版本，2024-10-10 施行。

> 第十二条　立法规划项目分为届内完成制定或修改的地方性法规，条件成熟时制定或修改的地方性法规，以及根据情况和需要适时制定或修改、废止或解释的地方性法规。

[第 12 条 · 全文 · 查看 Lean 形式化](吐鲁番市制定地方性法规条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。届内安排或条件成熟项目限制定修改，按需项目可安排制定修改废止或解释。 -/
def legislativePlanningProject12 (completeThisTerm matureConditions asNeeded enact amend repeal interpret : Bool) : Bool := ((completeThisTerm || matureConditions) && (enact || amend)) || (asNeeded && (enact || amend || repeal || interpret))
theorem legislativePlanningProject12Positive : legislativePlanningProject12 false false true false false true false = true := rfl
example : legislativePlanningProject12 false false true false false true false = true := rfl
example : legislativePlanningProject12 true false false false false true false = false := rfl
```

</details>

> 第十三条　年度立法计划分为审议、调研论证项目，以及根据需要安排的立法后评估项目和地方性法规清理工作。

[第 13 条 · 全文 · 查看 Lean 形式化](吐鲁番市制定地方性法规条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。年度计划含审议、调研论证及按需安排的立法后评估和法规清理。 -/
def annualPlanCategories13 (deliberation researchAndDemonstration required postLegislationEvaluation cleanup : Bool) : Bool := deliberation || researchAndDemonstration || (required && (postLegislationEvaluation || cleanup))
theorem annualPlanCategories13Positive : annualPlanCategories13 false false true false true = true := rfl
example : annualPlanCategories13 false false true false true = true := rfl
example : annualPlanCategories13 false false false true true = false := rfl
```

</details>

> 第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等，在报纸或者其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](吐鲁番市制定地方性法规条例.lean#L13)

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

### [吐鲁番市城乡环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062)

索引公布日 2021-12-20，施行日 2022-03-01。

> 第十六条　工业垃圾、医疗卫生垃圾及其他易燃、易爆、放射性等有毒、有害废弃物，应当按照国家规定处置。

[第 16 条 · 工业垃圾处置依据 · 查看 Lean 形式化](吐鲁番市城乡环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业垃圾处置依据。工业垃圾应按国家规定处置。 -/
def industrialWasteDisposalCompliant (industrialWaste followsNationalRules : Bool) : Bool :=
  !industrialWaste || followsNationalRules

theorem industrialWasteRequiresNationalCompliance :
    industrialWasteDisposalCompliant true false = false := by decide

example : industrialWasteDisposalCompliant true true = true := by decide
example : industrialWasteDisposalCompliant true false = false := by decide
```

</details>

### [吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031)

索引公布日 2025-10-23，施行日 2025-12-01。

> 第二条　本规定所称电动车，主要包括电动自行车、电动摩托车、电动三轮车、低速电动四轮车。

[第 2 条 · 主要列举的电动车种类 · 查看 Lean 形式化](吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要列举的电动车种类。电动自行车、电动摩托车、电动三轮车及低速电动四轮车为主要列举种类 -/
inductive VehicleKind where
  | electricBicycle | electricMotorcycle | electricTricycle | lowSpeedElectricFourWheeler | other
def explicitlyListedVehicle : VehicleKind → Bool
  | .electricBicycle | .electricMotorcycle | .electricTricycle | .lowSpeedElectricFourWheeler => true
  | .other => false

theorem listedThreeAndFourWheelVehicles : explicitlyListedVehicle .electricTricycle = true ∧ explicitlyListedVehicle .lowSpeedElectricFourWheeler = true := by decide

example : explicitlyListedVehicle .electricBicycle = true := by decide
example : explicitlyListedVehicle .other = false := by decide
```

</details>

### [吐鲁番市大风灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第三条　大风灾害防御工作实行党委领导、政府主导、部门联动、社会参与的原则，坚持以防为主，防抗救相结合，及时预警，及时响应，及时处置。

[第 3 条 · 组织原则中的部门与社会参与 · 查看 Lean 形式化](吐鲁番市大风灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织原则中的部门与社会参与。大风灾害防御实行部门联动和社会参与 -/
def windParticipation (departmentCoordination socialParticipation : Bool) : Bool :=
  departmentCoordination && socialParticipation

theorem windParticipationSatisfied : windParticipation true true = true := rfl

example : windParticipation true true = true := by decide
example : windParticipation true false = false := by decide
```

</details>

> 第十条　市、区（县）人民政府、有关部门应当根据大风天气预报和预警信号，做出启动相应级别应急响应的决定，依法采取应急处置措施。

[第 10 条 · 响应启动决定的依据 · 查看 Lean 形式化](吐鲁番市大风灾害防御条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 响应启动决定的依据。相关政府和部门依据大风天气预报和预警信号作出相应级别响应启动决定 -/
def windDecisionInputs (usesForecast usesWarningSignal : Bool) : Bool :=
  usesForecast && usesWarningSignal

theorem windDecisionInputsSatisfied : windDecisionInputs true true = true := rfl

example : windDecisionInputs true true = true := by decide
example : windDecisionInputs true false = false := by decide
```

</details>

> 第十一条　大风灾害应急响应启动后，重点区域应当采取下列措施，防止发生火灾事故：
> （一）禁止室外使用明火、室内使用柴火灶；
> （二）村庄、农舍、设施农业大棚储备消防用水；
> （三）住宅小区和楼栋、设施农业大棚的消防通道保持畅通；
> （四）乡（镇）、村（社区）消防队做好灭火救援准备；
> （五）全方位、全天候开展巡查，禁止焚烧秸秆、杂草、垃圾、枯枝落叶等；
> （六）法律、法规、规章规定的其他应急处置措施。

[第 11 条 · 消防通道保持畅通的适用条件 · 查看 Lean 形式化](吐鲁番市大风灾害防御条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防通道保持畅通的适用条件。大风灾害应急响应启动且属于重点区域时，住宅小区和楼栋、设施农业大棚的消防通道须保持畅通 -/
def emergencyAccessDuty (responseStarted keyArea : Bool) : Bool :=
  responseStarted && keyArea

theorem noResponseNoEmergencyAccessDuty (keyArea : Bool) : emergencyAccessDuty false keyArea = false := rfl

example : emergencyAccessDuty true true = true := by decide
example : emergencyAccessDuty false true = false := by decide
```

</details>

### [吐鲁番市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d)

索引公布日 2020-04-22，施行日 2020-06-01。

> 第七条　市、区（县）网信、住房和城乡建设、城市管理、生态环境、市场监督管理、公安、交通运输、文化体育和旅游、卫健、广播电视等部门，工会、共青团、妇联等群团组织，按照各自职责做好文明行为促进相关工作。

[第 7 条 · 部门及群团组织职责 · 查看 Lean 形式化](吐鲁番市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门及群团组织职责。市、区（县）有关部门和列举的群团组织按各自职责开展促进工作。 -/
def civilPromotionDuty (coveredActor withinRemit : Bool) : Bool :=
  coveredActor && withinRemit

theorem noDutyOutsideRemit (coveredActor : Bool) :
    civilPromotionDuty coveredActor false = false := by
  cases coveredActor <;> decide

example : civilPromotionDuty true true = true := by decide
example : civilPromotionDuty false true = false := by decide
```

</details>

> 第二十五条　鼓励无偿献血和自愿捐献造血干细胞、人体器官、遗体等行为。尊重和保护捐献人的捐献意愿、捐献行为和个人尊严。

[第 25 条 · 行政倡导和权益 · 查看 Lean 形式化](吐鲁番市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政倡导和权益。倡导无偿献血和自愿捐献，尊重和保护捐献意愿、行为及人格尊严。 -/
def donorProtection25 (coveredDonation voluntary respectedIntent protectedConduct protectsDignity : Bool) : Bool := coveredDonation && voluntary && respectedIntent && protectedConduct && protectsDignity
theorem donorProtection25Positive : donorProtection25 true true true true true = true := rfl
example : donorProtection25 true true true true true = true := rfl
example : donorProtection25 true true true true false = false := rfl
```

</details>

> 第三十九条　违反本条例规定应当受到罚款处罚的行为人，可以向行政执法部门申请参加与文明行为促进工作相关的社会服务；行政执法部门可以根据其违法行为和社会服务岗位设置情况，安排违法行为人参加一定时长的社会服务，违法行为人参加并完成相应社会服务的，可以依法从轻、减轻或者免予处罚。

[第 39 条 · 社会服务及处罚裁量 · 查看 Lean 形式化](吐鲁番市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务及处罚裁量。应受罚款者可申请相关社会服务，完成安排的服务后有依法从轻、减轻或免予处罚的可能。 -/
def mayApplyForService (liableToFine relatedService : Bool) : Bool :=
  liableToFine && relatedService

def mayConsiderPenaltyRelief (liableToFine completedAssignedService : Bool) : Bool :=
  liableToFine && completedAssignedService

theorem completionRequired (liableToFine : Bool) :
    mayConsiderPenaltyRelief liableToFine false = false := by
  cases liableToFine <;> decide

example : mayApplyForService true true = true := by decide
example : mayApplyForService true false = false := by decide
example : mayConsiderPenaltyRelief true true = true := by decide
example : mayConsiderPenaltyRelief true false = false := by decide
```

</details>

### [吐鲁番市林木保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa)

索引公布日 2017-06-12，施行日 2017-09-01。

> 第三条　本条例所称的林木资源是指铁路、公路、渠道两旁营造的林木，单位、城镇街区、村庄、学校、园区、部队营区、庭院、居民小区绿化林木，农田防护林以及农田外围荒漠灌木林和针阔叶林，古树名木等林木。

[第 3 条 · 明确列举的林木资源 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明确列举的林木资源。铁路、公路、渠道两旁营造的林木和农田防护林均属列举范围 -/
inductive ForestExample where
  | railwayPlanting | roadPlanting | canalPlanting | farmlandShelterbelt | unclassified
def isListedForestExample : ForestExample → Bool
  | .railwayPlanting | .roadPlanting | .canalPlanting | .farmlandShelterbelt => true
  | .unclassified => false

theorem listedCanalAndShelterbelt : isListedForestExample .canalPlanting = true ∧ isListedForestExample .farmlandShelterbelt = true := by decide

example : isListedForestExample .railwayPlanting = true := by decide
example : isListedForestExample .unclassified = false := by decide
```

</details>

> 第七条　区（县）人民政府组织有关部门组建护林队伍，负责所管辖区域内林木资源的日常管理、林业政策[法律法规](http://www.110.com/fagui/)的宣传等工作。

[第 7 条 · 护林队伍的组建及职责 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 护林队伍的组建及职责。区县人民政府组织有关部门组建护林队伍，承担辖区内林木资源日常管理 -/
def forestPatrolArrangement (districtOrCountyOrganizes teamHandlesLocalDailyManagement : Bool) : Bool :=
  districtOrCountyOrganizes && teamHandlesLocalDailyManagement

theorem forestPatrolArrangementSatisfied : forestPatrolArrangement true true = true := rfl

example : forestPatrolArrangement true true = true := by decide
example : forestPatrolArrangement true false = false := by decide
```

</details>

> 第十二条　市、区（县）、乡（镇）人民政府应做好林木火灾的预防工作，建立护林防火组织，配齐防火设施，落实防火责任制。

[第 12 条 · 组织和责任制 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织和责任制。市、区县、乡镇人民政府应建立护林防火组织并落实防火责任制 -/
def forestFireAdministration (organizationEstablished responsibilitySystemImplemented : Bool) : Bool :=
  organizationEstablished && responsibilitySystemImplemented

theorem forestFireAdministrationSatisfied : forestFireAdministration true true = true := rfl

example : forestFireAdministration true true = true := by decide
example : forestFireAdministration true false = false := by decide
```

</details>

> 第十六条　林木病虫害防治实行谁管理谁防治，发生林木病虫害时，管护人员应当及时向当地林业主管部门报告，林业主管部门接到报告后应当及时组织除治，控制和防止林木病虫害扩散和蔓延。

[第 16 条 · 病虫害情况报告程序 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病虫害情况报告程序。发生林木病虫害时，管护人员应及时向当地林业主管部门报告 -/
def forestPestReportingMet (pestsObserved timelyLocalForestryReport : Bool) : Bool :=
  !pestsObserved || timelyLocalForestryReport

theorem timelyReportMeetsDuty (outbreak : Bool) : forestPestReportingMet outbreak true = true := by cases outbreak <;> rfl

example : forestPestReportingMet true true = true := by decide
example : forestPestReportingMet true false = false := by decide
```

</details>

> 第十七条　苗木调运严格按照《中华人民共和国植物检疫条例》等有关法律法规执行，落实检疫要求书和检疫登记备案等制度，实行产地检疫、调运检疫、复检和检疫动态监管，防止林木病虫害的传播。

[第 17 条 · 苗木调运检疫文书制度 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 苗木调运检疫文书制度。苗木调运应落实检疫要求书及检疫登记备案制度 -/
def seedlingDocumentation (requirementsDocumentImplemented quarantineRegistrationImplemented : Bool) : Bool :=
  requirementsDocumentImplemented && quarantineRegistrationImplemented

theorem seedlingDocumentationSatisfied : seedlingDocumentation true true = true := rfl

example : seedlingDocumentation true true = true := by decide
example : seedlingDocumentation true false = false := by decide
```

</details>

> 第二十二条　违反本条例第十六条规定，隐瞒或者虚报林木病虫害情况、发生林木病虫害不除治或者除治不力，造成林木病虫害蔓延成灾的，责令限期除治、赔偿损失，可以并处一百元至二千元的罚款。构成犯罪的，依法追究刑事责任。

[第 22 条 · 可并处的罚款幅度 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可并处的罚款幅度。所列违法行为造成病虫害蔓延成灾时可并处一百元至二千元罚款 -/
def forestPestFineInRange (yuan : Nat) : Bool :=
  decide (100 ≤ yuan ∧ yuan ≤ 2000)

theorem forestPestFineEndpoints : forestPestFineInRange 100 = true ∧ forestPestFineInRange 2000 = true := by decide

example : forestPestFineInRange 1000 = true := by decide
example : forestPestFineInRange 2001 = false := by decide
```

</details>

> 第二十八条　当事人对行政处罚决定不服的，可依法申请复议或者向人民法院提起行政诉讼。

[第 28 条 · 行政处罚争议救济 · 查看 Lean 形式化](吐鲁番市林木保护管理条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚争议救济。当事人不服行政处罚决定时，可依法申请复议或向人民法院提起行政诉讼 -/
inductive PenaltyChallenge where
  | reconsideration | administrativeSuit | other
def authorizedPenaltyChallenge (disputesDecision meetsLegalConditions : Bool) : PenaltyChallenge → Bool
  | .reconsideration | .administrativeSuit => disputesDecision && meetsLegalConditions
  | .other => false

theorem bothPenaltyChallengeRoutes : authorizedPenaltyChallenge true true .reconsideration = true ∧ authorizedPenaltyChallenge true true .administrativeSuit = true := by decide

example : authorizedPenaltyChallenge true true .administrativeSuit = true := by decide
example : authorizedPenaltyChallenge true false .reconsideration = false := by decide
```

</details>

### [吐鲁番市百里风区公路极端天气防范应对规定](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64)

索引公布日 2025-10-23，施行日 2025-12-01。

> 第七条　吐鲁番市人民政府与哈密市人民政府签订百里风区公路极端天气协同应对合作协议，明确在监测预警、应急处置、资源调配等方面的职责分工与合作流程，定期召开联席会议，共同研究解决跨区域应对中的重大问题。

[第 7 条 · 两地政府合作程序 · 查看 Lean 形式化](吐鲁番市百里风区公路极端天气防范应对规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两地政府合作程序。两市人民政府签订合作协议并定期召开联席会议。 -/
def coordinationProcedureMet (agreementSigned specifiesCooperation regularJointMeetings : Bool) : Bool :=
  agreementSigned && specifiesCooperation && regularJointMeetings

theorem agreementAloneInsufficient (specifiesCooperation : Bool) :
    coordinationProcedureMet true specifiesCooperation false = false := by
  cases specifiesCooperation <;> decide

example : coordinationProcedureMet true true true = true := by decide
example : coordinationProcedureMet true true false = false := by decide
```

</details>

> 第八条　设立吐鲁番-哈密百里风区公路极端天气防范应对联合指挥机构，由吐鲁番市人民政府与哈密市人民政府分管副市长共同担任指挥长；指挥机构办公室设在市公安机关，负责日常联络和应急处置协调。

[第 8 条 · 联合机构负责人 · 查看 Lean 形式化](吐鲁番市百里风区公路极端天气防范应对规定.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合机构负责人。两市人民政府分管副市长共同担任指挥长。 -/
def jointCommandLeadership (turpanDeputyMayor hamiDeputyMayor : Bool) : Bool :=
  turpanDeputyMayor && hamiDeputyMayor

theorem bothDeputyMayorsRequired (turpan hami : Bool)
    (appointed : jointCommandLeadership turpan hami = true) :
    turpan = true ∧ hami = true := by
  cases turpan <;> cases hami <;> simp_all [jointCommandLeadership]

example : jointCommandLeadership true true = true := by decide
example : jointCommandLeadership true false = false := by decide
```

</details>

> 第十九条　本规定自2025年12月1日起施行。

[第 19 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251201 day

theorem boundary : ¬ started 20251130 ∧ started 20251201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [吐鲁番市艾丁湖湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8)

索引公布日 2024-07-31，施行日 2024-10-01。

> 第一条　为了加强艾丁湖湿地的保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国湿地保护法》《新疆维吾尔自治区湿地保护条例》等法律、法规，结合实际，制定本条例。

[第 1 条 · 立法依据 · 查看 Lean 形式化](吐鲁番市艾丁湖湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据。制定条例的依据列举国家湿地保护法和自治区湿地保护条例 -/
inductive WetlandBasis where
  | nationalWetlandLaw | regionalWetlandRegulation | other
  deriving DecidableEq
def isNamedWetlandBasis (basis : WetlandBasis) : Bool :=
  decide (basis = .nationalWetlandLaw ∨ basis = .regionalWetlandRegulation)

theorem namedWetlandBases : isNamedWetlandBasis .nationalWetlandLaw = true ∧ isNamedWetlandBasis .regionalWetlandRegulation = true := by decide

example : isNamedWetlandBasis .regionalWetlandRegulation = true := by decide
example : isNamedWetlandBasis .other = false := by decide
```

</details>

> 第十五条　高昌区人民政府林业和草原主管部门应当会同农业农村等有关部门，在艾丁湖湿地周边采取季节牧业和分区轮牧、更新种草、封育改良、停止新垦、防治鼠害等措施，防止草场退化；建立沙生植被保护区、有计划地更新沙生植物，防止沙生植被破坏，恢复湿地生态功能；加强对外来物种的监测管理，采取措施预防和遏制外来有害物种的危害。

[第 15 条 · 草场保护的部门分工 · 查看 Lean 形式化](吐鲁番市艾丁湖湿地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草场保护的部门分工。高昌区人民政府林业和草原主管部门会同农业农村等有关部门开展湿地周边草场保护 -/
def grazingCoordination (gaoChangForestryLeads agriculturalDepartmentParticipates : Bool) : Bool :=
  gaoChangForestryLeads && agriculturalDepartmentParticipates

theorem grazingCoordinationSatisfied : grazingCoordination true true = true := rfl

example : grazingCoordination true true = true := by decide
example : grazingCoordination true false = false := by decide
```

</details>

> 第十六条　高昌区人民政府林业和草原主管部门应当加强艾丁湖湿地野生植物病虫害的监测、防治，维护、改善野生植物种群和分布区系；建立健全野生动物救护机制，对受伤、患病或者被困的野生动物采取紧急救护措施。

[第 16 条 · 野生动物救护机制的建立 · 查看 Lean 形式化](吐鲁番市艾丁湖湿地保护条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 野生动物救护机制的建立。高昌区人民政府林业和草原主管部门负责建立健全野生动物救护机制 -/
def rescueMechanismArrangement (gaoChangForestryResponsible mechanismEstablished : Bool) : Bool :=
  gaoChangForestryResponsible && mechanismEstablished

theorem rescueMechanismArrangementSatisfied : rescueMechanismArrangement true true = true := rfl

example : rescueMechanismArrangement true true = true := by decide
example : rescueMechanismArrangement true false = false := by decide
```

</details>

### [吐鲁番市葡萄干质量管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774)

索引公布日 2025-06-03，施行日 2025-06-03。

> 第十条　任何单位和个人不得违反有关法律、法规的规定向葡萄种植地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质

[第 10 条 · 葡萄种植地污染禁令 · 查看 Lean 形式化](吐鲁番市葡萄干质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 葡萄种植地污染禁令。单位或个人违反法律法规向葡萄种植地排放或倾倒所列废弃物、污染物的，触发本条禁令。 -/
def vineyardDischargeProhibited (vineyardDestination coveredDischarge contraryToLaw : Bool) : Bool :=
  vineyardDestination && coveredDischarge && contraryToLaw

theorem vineyardDestinationRequired (coveredDischarge contraryToLaw : Bool) :
    vineyardDischargeProhibited false coveredDischarge contraryToLaw = false := rfl

example : vineyardDischargeProhibited true true true = true := by decide
example : vineyardDischargeProhibited true true false = false := by decide
```

</details>

> 第三十条　违反本条例规定应当给予处罚的其他行为，依照有关法律、法规执行。

[第 30 条 · 其他应罚行为的依据 · 查看 Lean 形式化](吐鲁番市葡萄干质量管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他应罚行为的依据。其他违反本条例且应当处罚的行为依照有关法律法规执行。 -/
def applyRelevantPenaltyLaw (otherOrdinanceViolation punishable : Bool) : Bool :=
  otherOrdinanceViolation && punishable

theorem requiresPunishableViolation (violation : Bool) :
    applyRelevantPenaltyLaw violation false = false := by
  cases violation <;> decide

example : applyRelevantPenaltyLaw true true = true := by decide
example : applyRelevantPenaltyLaw true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [吐鲁番市制定地方性法规条例](原文/吐鲁番市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 义务](行为规范001.lean#L26) · [第 11 条 · 协调关系核对](条文补录2701.lean#L12) · [12](吐鲁番市制定地方性法规条例.lean#L43) · [13](吐鲁番市制定地方性法规条例.lean#L53) · [第 14 条 · 直接负责事项](条文补录801.lean#L11) · [第 15 条 · 行使条件与依据](条文补录2101.lean#L51) · [第 16 条 · 可选行为记录](条文补录9901.lean#L69) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 20 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 21 条 · 义务和选项分句分别核对](条文补录10301.lean#L28) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L92) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 30 条 · 分句条件义务](条文补录601.lean#L14) · [第 31 条 · 制定编制主体](条文补录2201.lean#L90) · [第 32 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 34 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 35 条 · 条件义务](条文补录401.lean#L80) · [第 36 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 37 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 39 条 · 决定审批主体](条文补录2201.lean#L103) · [第 40 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 42 条 · 听取职责核对](条文补录2801.lean#L39) · [43](吐鲁番市制定地方性法规条例.lean#L13) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 45 条 · 可选决策程序](条文补录3101.lean#L82) · [第 46 条 · 交付表决与表决记录](条文补录11601.lean#L30) · [第 47 条 · 并列行为核对](条文补录2301.lean#L26) · [第 48 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 50 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 51 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 52 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 53 条 · 地方解释的效力层级](条文补录18601.lean#L43) · [第 54 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 55 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 56 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 57 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L57) · [第 59 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 61 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 62 条 · 日数余量](条文补录001.lean#L14) · [第 63 条 · 条件许可行为](条文补录901.lean#L51) · [第 64 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 66 条 · 条件义务](条文补录401.lean#L93) · [第 67 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 68 条 · 何时开始施行](条文补录14201.lean#L31) |
| [吐鲁番市城乡环境卫生管理条例](原文/吐鲁番市城乡环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e009d41420062) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 组织开展活动](条文补录1701.lean#L51) · [第 7 条 · 普遍义务](条文补录701.lean#L14) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 10 条 · 决定审批主体](条文补录2201.lean#L116) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 义务与禁止](条文补录601.lean#L40) · [第 13 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 14 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [16](吐鲁番市城乡环境卫生管理条例.lean#L11) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 禁止](行为规范001.lean#L44) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L48) · [第 21 条 · 义务](行为规范001.lean#L52) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 义务](行为规范001.lean#L56) · [第 24 条 · 明示途径核对](条文补录2701.lean#L38) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 分项禁止](条文补录301.lean#L14) · [第 27 条 · 义务](行为规范001.lean#L60) · [第 28 条 · 罚款区间](条文补录001.lean#L42) · [第 29 条 · 罚款区间](数值规则.lean#L11) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 31 条 · 何时开始施行](条文补录001.lean#L55) |
| [吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定](原文/吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8e1df196031) | 11 | [第 1 条 · 地域和事项](条文补录301.lean#L38) · [2](吐鲁番市城镇居民住宅小区电动车停放充电消防安全管理规定.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 5 条 · 义务](行为规范001.lean#L67) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 分项义务](条文补录301.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L71) · [第 9 条 · 罚款区间](数值规则.lean#L24) · [第 10 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 11 条 · 何时开始施行](条文补录001.lean#L68) |
| [吐鲁番市大风灾害防御条例](原文/吐鲁番市大风灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed) | 17 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [3](吐鲁番市大风灾害防御条例.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 并列行为核对](条文补录2301.lean#L54) · [第 7 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 分句条件义务](条文补录601.lean#L53) · [10](吐鲁番市大风灾害防御条例.lean#L24) · [11](吐鲁番市大风灾害防御条例.lean#L37) · [第 12 条 · 组织协调职责核对](条文补录2801.lean#L65) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 事后履责分支核对](条文补录3701.lean#L26) · [第 16 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 17 条 · 何时开始施行](条文补录001.lean#L81) |
| [吐鲁番市文明行为促进条例](原文/吐鲁番市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171b59069f7152d) | 43 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L91) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [7](吐鲁番市文明行为促进条例.lean#L11) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L89) · [第 10 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 规定要求核对](条文补录1401.lean#L26) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L93) · [第 18 条 · 义务](行为规范001.lean#L97) · [第 19 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 20 条 · 层级履行核对](条文补录4701.lean#L13) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 23 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [25](吐鲁番市文明行为促进条例.lean#L56) · [第 26 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 27 条 · 义务](行为规范001.lean#L101) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 32 条 · 并列主体的权利行使](条文补录14803.lean#L11) · [第 33 条 · 罚款区间](条文补录001.lean#L107) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 35 条 · 罚款区间](条文补录001.lean#L120) · [第 36 条 · 罚款区间](数值规则.lean#L37) · [第 37 条 · 罚款区间](条文补录001.lean#L133) · [第 38 条 · 任一情形](条文补录001.lean#L146) · [39](吐鲁番市文明行为促进条例.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 41 条 · 处罚条件及认定核对](条文补录14802.lean#L11) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 何时开始施行](条文补录001.lean#L162) |
| [吐鲁番市林木保护管理条例](原文/吐鲁番市林木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [3](吐鲁番市林木保护管理条例.lean#L11) · [第 4 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [7](吐鲁番市林木保护管理条例.lean#L27) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [12](吐鲁番市林木保护管理条例.lean#L40) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L80) · [16](吐鲁番市林木保护管理条例.lean#L53) · [17](吐鲁番市林木保护管理条例.lean#L66) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L52) · [22](吐鲁番市林木保护管理条例.lean#L79) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 24 条 · 倍数罚款](条文补录101.lean#L105) · [第 25 条 · 责令事项及前提核对](条文补录14802.lean#L29) · [第 26 条 · 明示承办与办理环节](条文补录14801.lean#L10) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L78) · [28](吐鲁番市林木保护管理条例.lean#L92) · [第 29 条 · 何时开始施行](条文补录001.lean#L175) |
| [吐鲁番市百里风区公路极端天气防范应对规定](原文/吐鲁番市百里风区公路极端天气防范应对规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录18001.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L108) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 6 条 · 明确事项核对](条文补录3001.lean#L51) · [7](吐鲁番市百里风区公路极端天气防范应对规定.lean#L11) · [8](吐鲁番市百里风区公路极端天气防范应对规定.lean#L26) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 10 条 · 任一情形](条文补录001.lean#L188) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L112) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 14 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 15 条 · 单独分句中的履行义务](条文补录18002.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L65) · [第 17 条 · 义务](行为规范001.lean#L116) · [第 18 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [19](施行日期.lean#L1) |
| [吐鲁番市艾丁湖湿地保护条例](原文/吐鲁番市艾丁湖湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc3187084ab8) | 21 | [1](吐鲁番市艾丁湖湿地保护条例.lean#L11) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 加强工作](条文补录1701.lean#L77) · [第 7 条 · 公示公开要求](条文补录2401.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L123) · [第 9 条 · 义务](行为规范001.lean#L127) · [第 10 条 · 义务](行为规范001.lean#L131) · [第 11 条 · 禁止行为](条文补录001.lean#L204) · [第 12 条 · 义务](行为规范001.lean#L135) · [第 13 条 · 推进职责核对](条文补录2801.lean#L91) · [第 14 条 · 层级履行核对](条文补录4701.lean#L28) · [15](吐鲁番市艾丁湖湿地保护条例.lean#L27) · [16](吐鲁番市艾丁湖湿地保护条例.lean#L40) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 18 条 · 义务](行为规范001.lean#L139) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 20 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 21 条 · 何时开始施行](条文补录001.lean#L224) |
| [吐鲁番市葡萄干质量管理条例](原文/吐鲁番市葡萄干质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ceefa3264774) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 地域和事项](条文补录301.lean#L123) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 7 条 · 并列三项任务](条文补录1101.lean#L78) · [第 8 条 · 并列两项任务](条文补录1101.lean#L91) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L26) · [10](吐鲁番市葡萄干质量管理条例.lean#L11) · [第 11 条 · 数量下限](条文补录101.lean#L120) · [第 12 条 · 并列两项任务](条文补录1101.lean#L104) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 15 条 · 数量下限](条文补录101.lean#L136) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 17 条 · 鼓励事项](条文补录1501.lean#L68) · [第 18 条 · 数量下限](条文补录101.lean#L153) · [第 19 条 · 分句条件义务](条文补录601.lean#L79) · [第 20 条 · 分项义务](条文补录301.lean#L139) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 23 条 · 加强工作](条文补录1701.lean#L90) · [第 24 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 25 条 · 并列四项任务](条文补录1101.lean#L117) · [第 26 条 · 并列义务](条文补录401.lean#L119) · [第 27 条 · 条件义务](条文补录401.lean#L132) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 29 条 · 同版引条前件](条文补录10201.lean#L12) · [30](吐鲁番市葡萄干质量管理条例.lean#L25) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 32 条 · 何时开始施行](条文补录14201.lean#L48) |
| [吐鲁番市人民代表大会议事规则](原文/吐鲁番市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 4 条 · 决定审批主体](条文补录2201.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 6 条 · 比例下限](条文补录101.lean#L13) · [第 7 条 · 按项核对列明工作](条文补录9301.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L12) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 组织职责核对](条文补录2801.lean#L13) · [第 12 条 · 过半数](条文补录101.lean#L26) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 14 条 · 过半数](条文补录101.lean#L39) · [第 15 条 · 报告报送要求](条文补录2401.lean#L11) · [第 16 条 · 决定审批主体](条文补录2201.lean#L25) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 条件许可行为](条文补录901.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 22 条 · 决定审批主体](条文补录2201.lean#L38) · [第 23 条 · 办理程度核对](条文补录2501.lean#L13) · [第 24 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L25) · [第 26 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 27 条 · 决定审批主体](条文补录2201.lean#L51) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 并列行为核对](条文补录2301.lean#L12) · [第 33 条 · 数量上限](条文补录101.lean#L54) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 35 条 · 邀请职责核对](条文补录2801.lean#L26) · [第 36 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 37 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 38 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 40 条 · 数量下限](条文补录101.lean#L65) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 43 条 · 组织实施主体](条文补录2201.lean#L64) · [第 44 条 · 决定审批主体](条文补录2201.lean#L77) · [第 45 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 46 条 · 登记备案要求](条文补录2401.lean#L24) · [第 47 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 49 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 50 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 51 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 52 条 · 条件义务](条文补录401.lean#L54) · [第 53 条 · 可选行为记录](条文补录9901.lean#L31) · [第 54 条 · 主体许可行为](条文补录901.lean#L38) · [第 55 条 · 条件义务](条文补录401.lean#L67) · [第 56 条 · 义务](行为规范001.lean#L12) · [第 57 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 58 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 59 条 · 可选行为记录](条文补录9901.lean#L50) · [第 60 条 · 过半数](条文补录101.lean#L77) · [第 61 条 · 行使条件与完整事项](条文补录2101.lean#L38) · [第 62 条 · 何时开始施行](条文补录14201.lean#L14) |
| [吐鲁番市地下水资源保护条例](原文/吐鲁番市地下水资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 行使条件与完整事项](条文补录2101.lean#L103) · [第 9 条 · 组织活动](条文补录1701.lean#L12) · [第 10 条 · 开展活动](条文补录1701.lean#L25) · [第 11 条 · 义务](行为规范001.lean#L33) · [第 12 条 · 义务](行为规范001.lean#L37) · [第 13 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [第 14 条 · 报告报送要求](条文补录2401.lean#L37) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 鼓励职责核对](条文补录2801.lean#L52) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 23 条 · 何时开始施行](条文补录001.lean#L29) |
| [吐鲁番市婚丧事宜移风易俗规定](原文/吐鲁番市婚丧事宜移风易俗规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940234d57b0edf) | 12 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L75) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 明示途径核对](条文补录2701.lean#L51) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L78) · [第 9 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 10 条 · 并列两项任务](条文补录1101.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L82) · [第 12 条 · 何时开始施行](条文补录001.lean#L94) |

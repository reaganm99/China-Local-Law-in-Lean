# 鹤壁市地方性法规

[返回河南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 637 / 637 个可计条号，其中 619 条涉及具体规则，另有 18 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [鹤壁市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62)

索引公布日 2021-12-27，施行日 2022-03-01。

> 第六条　市、县（区）人民政府建设主管部门对传统村落保护工作实施统一的指导、监督和管理。
> 市、县（区）人民政府发展改革、财政、自然资源和规划、农业农村、文化和旅游、乡村振兴等部门，按照各自职责，做好传统村落保护相关工作。

[第 6 条 · 建设主管部门职责 · 查看 Lean 形式化](鹤壁市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设主管部门职责。对村落保护工作进行统一指导、监督和管理。 -/
def article6 (guides supervises manages : Bool) : Bool :=
  guides && supervises && manages

theorem article6Rule : article6 true true true = true := by decide

example : article6 true true true = true := by decide
example : article6 true true false = false := by decide
```

</details>

> 第七条　传统村落所在地乡（镇）人民政府、街道办事处履行下列职责：
> （一）依照规定组织编制和实施传统村落保护发展规划；
> （二）完善传统村落基础设施、公共服务设施，改善人居环境；
> （三）依照规定管理传统村落保护发展资金；
> （四）指导、督促村民委员会做好传统村落保护工作。

[第 7 条 · 基层政府规划职责 · 查看 Lean 形式化](鹤壁市传统村落保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层政府规划职责。所在地乡镇政府或街道办依规组织编制并实施传统村落保护发展规划。 -/
def article7 (organizesPreparation organizesImplementation followsRules : Bool) : Bool :=
  organizesPreparation && organizesImplementation && followsRules

theorem article7Rule : article7 true true true = true := by decide

example : article7 true true true = true := by decide
example : article7 true true false = false := by decide
```

</details>

> 第十六条　为了传统村落保护发展的需要，除文物保护单位外，传统村落内的房屋所有权可以依法转让。

[第 16 条 · 房屋所有权转让 · 查看 Lean 形式化](鹤壁市传统村落保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 房屋所有权转让。因保护发展需要，村内非文物保护单位的房屋可依法转让所有权。 -/
def article16 (inVillage servesProtection protectedRelic lawful : Bool) : Bool :=
  inVillage && servesProtection && !protectedRelic && lawful

theorem article16Rule : article16 true true false true = true := by decide

example : article16 true true false true = true := by decide
example : article16 true true true true = false := by decide
```

</details>

> 第二十条　因保护不力失去保护价值的或者因重大基础设施建设、自然因素等不可抗力需要整村搬迁的传统村落，依照规定退出名录。

[第 20 条 · 退出名录事由 · 查看 Lean 形式化](鹤壁市传统村落保护条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出名录事由。保护不力而丧失保护价值，或因符合条文的事由需要整村搬迁的，依规退出名录。 -/
def article20 (valueLostFromPoorProtection qualifyingRelocationCause wholeVillageMove : Bool) : Bool :=
  valueLostFromPoorProtection || (qualifyingRelocationCause && wholeVillageMove)

theorem article20Rule : article20 false true true = true := by decide

example : article20 false true true = true := by decide
example : article20 false true false = false := by decide
```

</details>

### [鹤壁市公园管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c)

索引公布日 2023-10-26，施行日 2023-12-01。

> 第十四条　公园内危险地带应当设置警示标牌、救生设施，非游泳区、防火区、禁烟区应当设置明显的禁止标志。
> 公园内应当按照规定配备消防设施，保证疏散通道、安全出口、消防车通道畅通。
> 公园内应当配备专职或者兼职的安全管理人员，组织安全检查，排查安全隐患。

[第 14 条 · 公园禁烟区标识 · 查看 Lean 形式化](鹤壁市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园禁烟区标识。在公园禁烟区设置明显的禁止标志。 -/
def noSmokingSignRequirementMet (smokeFreeZone obviousProhibitionSign : Bool) : Bool :=
  !smokeFreeZone || obviousProhibitionSign

theorem no_obvious_sign_in_smoke_free_zone :
    noSmokingSignRequirementMet true false = false := by rfl

example : noSmokingSignRequirementMet true true = true := by decide
example : noSmokingSignRequirementMet true false = false := by decide
example : noSmokingSignRequirementMet false false = true := by decide
```

</details>

> 第十五条　公园设置橱窗、标牌等公益性宣传设施应当符合下列要求，并征得县、区城市管理主管部门同意。
> （一）与公园景观协调；
> （二）占地面积不得超过规定标准；
> （三）宣传内容积极健康，用字用语规范准确；
> （四）设计、制作、安装符合行业技术规范和质量标准；
> （五）法律、法规规定的其他要求。

[第 15 条 · 公益性宣传设施设置条件 · 查看 Lean 形式化](鹤壁市公园管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益性宣传设施设置条件。设置公益性宣传设施须符合列明的实体要求，并取得县、区城市管理主管部门同意。 -/
def publicDisplayRequirementsMet
    (landscapeFit footprintWithinLimit appropriateContent technicalCompliance
      otherLegalRequirements departmentConsent : Bool) : Bool :=
  departmentConsent && landscapeFit && footprintWithinLimit && appropriateContent &&
    technicalCompliance && otherLegalRequirements

theorem department_consent_required_for_display
    (landscapeFit footprintWithinLimit appropriateContent technicalCompliance
      otherLegalRequirements : Bool) :
    publicDisplayRequirementsMet landscapeFit footprintWithinLimit appropriateContent
      technicalCompliance otherLegalRequirements false = false := by rfl

example : publicDisplayRequirementsMet true true true true true true = true := by decide
example : publicDisplayRequirementsMet true false true true true true = false := by decide
example : publicDisplayRequirementsMet true true true true true false = false := by decide
```

</details>

### [鹤壁市卫河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第二十六条　市、卫河流域县级人民政府应当制定本行政区域的突发生态环境事件应急预案并按照规定备案。
> 存在水污染事故风险隐患的单位，应当制定水污染事故应急方案，并定期组织演练。
> 生产、经营、储存、运输危险化学品的单位，应当采取必要措施，防止在处理安全生产事故过程中产生的废水、废液直接排入卫河干流及其淇河、共产主义渠等支流。

[第 26 条 · 突发生态环境事件应急预案及水污染事故应急方案 · 查看 Lean 形式化](鹤壁市卫河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 突发生态环境事件应急预案及水污染事故应急方案。市及流域县级政府须制定并按规定备案本行政区域预案，存在水污染事故风险隐患的单位须制定方案并定期演练。 -/
def governmentPlanCompliant (cityOrBasinCounty localPlan dulyFiled : Bool) : Bool :=
  !cityOrBasinCounty || (localPlan && dulyFiled)

def unitPlanCompliant (waterAccidentRisk plan regularDrills : Bool) : Bool :=
  !waterAccidentRisk || (plan && regularDrills)

theorem riskRequiresDrills (plan : Bool) :
    unitPlanCompliant true plan false = false := by
  cases plan <;> decide

example : unitPlanCompliant true true true = true := by decide
example : governmentPlanCompliant true true false = false := by decide
```

</details>

> 第三十二条　在河道管理范围内，不得新规划城镇建设用地、设立新的村庄或者居住点，已经规划或者设立的，不得扩大范围，并逐步搬迁退出；不得新划定永久基本农田、林地，已经划定为永久基本农田或者林地、影响防洪安全的，应当逐步退出；不得新建生产堤和漫水桥，已建生产堤和漫水桥影响防洪安全的应当及时拆除，其他生产堤和漫水桥应当逐步拆除。

[第 32 条 · 河道管理范围内的规划及退出 · 查看 Lean 形式化](鹤壁市卫河保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道管理范围内的规划及退出。禁止新增城镇建设用地规划及村庄居住点，原有者不得扩大并须逐步搬迁退出。已划定永久基本农田或林地影响防洪安全时须逐步退出。 -/
def settlementCompliant (inRiverArea newPlanningOrSettlement existing expands gradualExit : Bool) : Bool :=
  !inRiverArea || (!newPlanningOrSettlement && (!existing || (!expands && gradualExit)))

def farmlandOrForestExitRequired (inRiverArea existingDesignation impairsFloodSafety : Bool) : Bool :=
  inRiverArea && existingDesignation && impairsFloodSafety

theorem existingSettlementCannotExpand (gradualExit : Bool) :
    settlementCompliant true false true true gradualExit = false := by
  cases gradualExit <;> decide

example : settlementCompliant true false true false true = true := by decide
example : settlementCompliant true true false false false = false := by decide
example : farmlandOrForestExitRequired true true true = true := by decide
example : farmlandOrForestExitRequired true true false = false := by decide
```

</details>

> 第三十九条　市人民政府与安阳市、新乡市、焦作市、濮阳市人民政府在省人民政府领导下，会同海河水利委员会及其所属管理机构共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息。

[第 39 条 · 卫河流域跨区域汛情险情通报机制 · 查看 Lean 形式化](鹤壁市卫河保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫河流域跨区域汛情险情通报机制。在省人民政府领导下，鹤壁市和列举的四市人民政府会同海河水利委员会及其所属管理机构共同建立机制，加强汛期监测预报预警和跨区域共享，实现规定各方间及时互相通报。 -/
structure WeiRiverParticipants where
  provincialLeadership : Bool
  hebi : Bool
  anyang : Bool
  xinxiang : Bool
  jiaozuo : Bool
  puyang : Bool
  haiRiverCommission : Bool
  affiliatedAuthorities : Bool

structure WeiRiverReporting where
  jointMechanism : Bool
  floodSeasonMonitoring : Bool
  floodSeasonForecasting : Bool
  floodSeasonEarlyWarning : Bool
  regionalForecastSharing : Bool
  regionalEarlyWarningSharing : Bool
  timelyReciprocalUpstreamDownstreamReporting : Bool
  timelyReciprocalCommissionAndAgenciesLocalReporting : Bool

def weiRiverReporting (p : WeiRiverParticipants) (r : WeiRiverReporting) : Bool :=
  p.provincialLeadership && p.hebi && p.anyang && p.xinxiang && p.jiaozuo && p.puyang &&
    p.haiRiverCommission && p.affiliatedAuthorities && r.jointMechanism &&
    r.floodSeasonMonitoring && r.floodSeasonForecasting && r.floodSeasonEarlyWarning &&
    r.regionalForecastSharing && r.regionalEarlyWarningSharing &&
    r.timelyReciprocalUpstreamDownstreamReporting &&
    r.timelyReciprocalCommissionAndAgenciesLocalReporting

theorem reporting_requires_anyang_participation (p : WeiRiverParticipants)
    (r : WeiRiverReporting) :
    weiRiverReporting { p with anyang := false } r = false := by
  simp [weiRiverReporting]

example : weiRiverReporting ⟨true, true, true, true, true, true, true, true⟩
    ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : weiRiverReporting ⟨true, true, false, true, true, true, true, true⟩
    ⟨true, true, true, true, true, true, true, true⟩ = false := rfl
```

</details>

### [鹤壁市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4)

索引公布日 2026-06-23，施行日 2026-06-23。

> 第五十六条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 56 条 · 地方性法规解释的效力 · 查看 Lean 形式化](鹤壁市地方立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释的效力。市人大常委会作出的地方性法规解释与地方性法规具有同等效力。 -/
inductive LocalInstrument
  | localRegulation
  | standingCommitteeInterpretation
  | otherInterpretation

def hasLocalRegulationEffect : LocalInstrument → Bool
  | .localRegulation => true
  | .standingCommitteeInterpretation => true
  | .otherInterpretation => false

theorem standing_committee_interpretation_equal_effect :
    hasLocalRegulationEffect .standingCommitteeInterpretation =
      hasLocalRegulationEffect .localRegulation := by rfl

example : hasLocalRegulationEffect .standingCommitteeInterpretation = true := by decide
example : hasLocalRegulationEffect .otherInterpretation = false := by decide
```

</details>

### [鹤壁市城市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第三条　城市生活垃圾分类坚持政府推动、全民参与、因地制宜、系统推进的原则。

[第 3 条 · 分类原则 · 查看 Lean 形式化](鹤壁市城市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类原则。建模分类工作中的政府推动与全民参与。 -/
def article3 (governmentPromotion publicParticipation : Bool) : Bool :=
  governmentPromotion && publicParticipation

theorem article3Rule : article3 true true = true := by decide

example : article3 true true = true := by decide
example : article3 true false = false := by decide
```

</details>

> 第十条　城市生活垃圾按照以下标准进行分类：
> （一）可回收物，主要包括纸类、塑料、金属、玻璃、织物等适宜回收的生活垃圾；
> （二）有害垃圾，主要包括灯管、家用化学品、电池等对人体健康或者自然环境造成直接或者潜在危害的生活垃圾；
> （三）厨余垃圾，主要包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等易腐烂的、含有机质的生活垃圾；
> （四）其他垃圾，是指可回收物、有害垃圾、厨余垃圾之外的其他生活垃圾。

[第 10 条 · 其他垃圾 · 查看 Lean 形式化](鹤壁市城市生活垃圾分类管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他垃圾。城市生活垃圾在三种具名类别之外时归为其他垃圾。 -/
def article10 (recyclable hazardous kitchenWaste : Bool) : Bool :=
  !(recyclable || hazardous || kitchenWaste)

theorem article10Rule : article10 false false false = true := by decide

example : article10 false false false = true := by decide
example : article10 false true false = false := by decide
```

</details>

> 第十二条　城市生活垃圾分类投放实行管理责任人制度，管理责任人按照下列规定确定：
> （一）实行物业管理的居住区，物业服务人为管理责任人；未实行物业管理的，所在地的村（居）民委员会为管理责任人；
> （二）机关、社会团体、部队、企业事业单位及其他组织的办公管理区域，本单位为管理责任人；
> （三）集贸市场、商场、展览展销、餐饮服务、沿街商铺等经营场所，经营管理单位为管理责任人；
> （四）火车站、长途客运站、公交场站，管理单位为管理责任人；
> （五）建设工程的施工现场，建设单位为管理责任人；
> （六）河湖、公园、风景名胜区、旅游景点，管理单位为管理责任人；
> （七）城市道路、公路及其人行过街桥、人行地下过街通道等附属设施，清扫保洁单位为管理责任人。
> 按照前款规定不能确定管理责任人的，由所在地乡镇人民政府或者街道办事处确定。

[第 12 条 · 管理责任人 · 查看 Lean 形式化](鹤壁市城市生活垃圾分类管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理责任人。依场所和物业管理情况确定管理责任人。不能确定时由所在地乡镇政府或街道办确定。 -/
inductive DepositLocation where
  | residence (managed : Bool)
  | office | business | transport | construction | publicLandscape | road | undetermined

inductive DepositManager where
  | propertyService | localCommittee | occupyingOrganization | operator
  | managingUnit | developer | cleaningUnit | townshipOrSubdistrictDesignation
  deriving DecidableEq

def depositManager : DepositLocation → DepositManager
  | .residence true => .propertyService
  | .residence false => .localCommittee
  | .office => .occupyingOrganization
  | .business => .operator
  | .transport => .managingUnit
  | .construction => .developer
  | .publicLandscape => .managingUnit
  | .road => .cleaningUnit
  | .undetermined => .townshipOrSubdistrictDesignation

theorem unmanagedResidenceCommittee : depositManager (.residence false) = .localCommittee := rfl

example : depositManager .undetermined = .townshipOrSubdistrictDesignation := by decide
example : depositManager (.residence true) ≠ .localCommittee := by decide
```

</details>

### [鹤壁市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第十六条　实行大气污染违法行为有奖举报制度。相关部门应当对举报人信息保密，对举报查证属实的按照有关规定给予奖励。
> 市生态环境主管部门和其他负有监督管理职责的部门应当公布举报电话、信箱、网址等，方便群众举报。

[第 16 条 · 大气污染违法行为举报保密和奖励 · 查看 Lean 形式化](鹤壁市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大气污染违法行为举报保密和奖励。相关部门应对举报人信息保密，举报经查证属实的按规定给予奖励。 -/
def reportCompliant (verified confidentiality rewardUnderRules : Bool) : Bool :=
  confidentiality && (!verified || rewardUnderRules)

theorem confidentialBeforeVerification (reward : Bool) :
    reportCompliant false false reward = false := by
  cases reward <;> decide

example : reportCompliant false true false = true := by decide
example : reportCompliant true true false = false := by decide
```

</details>

> 第二十四条　有机化工、制药、电子设备制造、包装印刷、门窗家具制造等产生含挥发性有机物废气的生产和服务活动，应当按照国家规定在密闭空间、设备中进行并安装、使用污染防治设施，或者采取有效措施减少废气排放。

[第 24 条 · 涉挥发性有机物废气生产和服务活动的防治 · 查看 Lean 形式化](鹤壁市大气污染防治条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉挥发性有机物废气生产和服务活动的防治。按照国家规定在密闭空间、设备中开展活动并安装、使用污染防治设施，或者采取有效措施减少废气排放。 -/
def vocControlCompliant (emitsVoc enclosedUnderRules installed used effectiveReduction : Bool) : Bool :=
  !emitsVoc || ((enclosedUnderRules && installed && used) || effectiveReduction)

theorem enclosureAloneInsufficient (installed : Bool) :
    vocControlCompliant true true installed false false = false := by
  cases installed <;> decide

example : vocControlCompliant true true true true false = true := by decide
example : vocControlCompliant true false false false true = true := by decide
example : vocControlCompliant true false false false false = false := by decide
```

</details>

### [鹤壁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c)

索引公布日 2026-08-14，施行日 2026-08-15。

> 第四条　文明行为促进工作在党委的统一领导下，政府组织推进，部门各负其责，社会共同参与，形成共建、共治、共享的长效机制。

[第 4 条 · 文明行为促进工作的领导、组织、分工、参与及机制 · 查看 Lean 形式化](鹤壁市文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的领导、组织、分工、参与及机制。党委统一领导，政府组织推进，部门各负其责，社会共同参与，形成共建共治共享的长效机制。 -/
def promotionFramework
    (partyLeadership governmentPromotion departmentalResponsibility socialParticipation
      jointBuilding jointGovernance jointBenefits lastingMechanism : Bool) : Bool :=
  partyLeadership && governmentPromotion && departmentalResponsibility && socialParticipation &&
    jointBuilding && jointGovernance && jointBenefits && lastingMechanism

theorem promotion_requires_department_responsibility
    (lead organize participate build govern benefit lasting : Bool) :
    promotionFramework lead organize false participate build govern benefit lasting = false := by
  simp [promotionFramework]

example : promotionFramework true true true true true true true true = true := rfl
example : promotionFramework true true false true true true true true = false := rfl
```

</details>

> 第十四条　公民应当文明饲养宠物，遵守以下规定：
> （一）做好宠物日常管理，不干扰他人正常生活；
> （二）携带宠物出户采取必要的安全和卫生措施；
> （三）不携带宠物进入禁止宠物入内的公共场所；
> （四）不饲养藏獒等烈性犬种和其他具有危险性的宠物。

[第 14 条 · 携带宠物出户 · 查看 Lean 形式化](鹤壁市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携带宠物出户。出户须采取必要安全和卫生措施，且不得进入禁止宠物入内的公共场所。 -/
def outingCompliant (outside safety hygiene prohibitedVenue : Bool) : Bool :=
  !outside || (safety && hygiene && !prohibitedVenue)

theorem prohibitedVenueFails (safety hygiene : Bool) :
    outingCompliant true safety hygiene true = false := by
  cases safety <;> cases hygiene <;> decide

example : outingCompliant true true true false = true := by decide
example : outingCompliant true true false false = false := by decide
```

</details>

> 第十七条　学习和尊重中华文明史和中国革命史，崇尚和捍卫杰出历史人物、英雄烈士和模范人物。

[第 17 条 · 两类历史与三类人物的行为规范 · 查看 Lean 形式化](鹤壁市文明行为促进条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类历史与三类人物的行为规范。学习和尊重中华文明史及中国革命史，并对杰出历史人物、英雄烈士和模范人物均予以崇尚和捍卫。 -/
structure HistoryConduct where
  studies : Bool
  respects : Bool

structure FigureConduct where
  honors : Bool
  defends : Bool

def historicalCivicConduct (civilization revolution : HistoryConduct)
    (historicalFigures martyrs roleModels : FigureConduct) : Bool :=
  civilization.studies && civilization.respects && revolution.studies && revolution.respects &&
    historicalFigures.honors && historicalFigures.defends && martyrs.honors && martyrs.defends &&
    roleModels.honors && roleModels.defends

theorem honoring_without_defending_martyrs_is_insufficient
    (civilization revolution : HistoryConduct) (historicalFigures roleModels : FigureConduct) :
    historicalCivicConduct civilization revolution historicalFigures ⟨true, false⟩ roleModels =
      false := by
  simp [historicalCivicConduct]

example : historicalCivicConduct ⟨true, true⟩ ⟨true, true⟩
    ⟨true, true⟩ ⟨true, true⟩ ⟨true, true⟩ = true := rfl
example : historicalCivicConduct ⟨true, true⟩ ⟨true, true⟩
    ⟨true, true⟩ ⟨true, false⟩ ⟨true, true⟩ = false := rfl
```

</details>

> 第二十一条　倡导和鼓励公民无偿献血，捐献造血干细胞和人体器官。

[第 21 条 · 公民捐献的倡导与鼓励 · 查看 Lean 形式化](鹤壁市文明行为促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民捐献的倡导与鼓励。倡导和鼓励公民无偿献血、捐献造血干细胞及人体器官。 -/
inductive DonationCategory where
  | blood | hematopoieticStemCells | humanOrgan | other

def donationEncouraged (citizen unpaidBloodDonation : Bool) (donation : DonationCategory) : Bool :=
  citizen && match donation with
  | .blood => unpaidBloodDonation
  | .hematopoieticStemCells | .humanOrgan => true
  | .other => false

theorem unpaidBloodDonationAdvocacyIff (citizen unpaidBloodDonation : Bool) :
    donationEncouraged citizen unpaidBloodDonation .blood = true ↔
      citizen = true ∧ unpaidBloodDonation = true := by
  simp [donationEncouraged, Bool.and_eq_true]

example : donationEncouraged true true .blood = true := by decide
example : donationEncouraged true false .blood = false := by decide
example : donationEncouraged true true .hematopoieticStemCells = true := by decide
example : donationEncouraged true true .humanOrgan = true := by decide
example : donationEncouraged true true .other = false := by decide
```

</details>

> 第三十九条　违反本条例规定应当受到行政处罚，违法行为人自愿参加并完成与文明行为促进工作相关社会服务的，行政执法部门可以依法从轻、减轻或者不予处罚。

[第 39 条 · 完成文明行为促进社会服务后的行政处罚裁量 · 查看 Lean 形式化](鹤壁市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 完成文明行为促进社会服务后的行政处罚裁量。本应受行政处罚且自愿参加并完成相关社会服务的，可以依法从轻、减轻或不予处罚。 -/
def discretionaryRelief (punishable voluntary relevant finished : Bool) : Bool :=
  punishable && voluntary && relevant && finished

theorem unfinishedServiceInsufficient (punishable voluntary relevant : Bool) :
    discretionaryRelief punishable voluntary relevant false = false := by
  cases punishable <;> cases voluntary <;> cases relevant <;> decide

example : discretionaryRelief true true true true = true := by decide
example : discretionaryRelief true false true true = false := by decide
```

</details>

### [鹤壁市浚县古城保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463)

索引公布日 2020-10-28，施行日 2021-01-01。

> 第四条　浚县古城保护范围为：东至天宁路、西至卫河路、南至白云路、北至黎阳路的区域。

[第 4 条 · 古城保护范围 · 查看 Lean 形式化](鹤壁市浚县古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城保护范围。用天宁路、卫河路、白云路及黎阳路相应一侧的条件确定保护范围。 -/
def article4 (withinEast withinWest withinSouth withinNorth : Bool) : Bool :=
  withinEast && withinWest && withinSouth && withinNorth

theorem article4Rule : article4 true true true true = true := by decide

example : article4 true true true true = true := by decide
example : article4 true true true false = false := by decide
```

</details>

> 第十四条　浚县古城应当整体保护山水城一体的特色格局、历史风貌和空间尺度；控制建（构）筑物的高度、形态、体量、色彩和材质，保持重点标志性保护对象的视觉通廊。

[第 14 条 · 古城整体保护 · 查看 Lean 形式化](鹤壁市浚县古城保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古城整体保护。整体保护特色格局、历史风貌和空间尺度。 -/
def article14 (layout appearance scale : Bool) : Bool :=
  layout && appearance && scale

theorem article14Rule : article14 true true true = true := by decide

example : article14 true true true = true := by decide
example : article14 true true false = false := by decide
```

</details>

> 第十八条　浚县古城保护范围内现有不符合保护规划要求，影响浚县古城整体格局、历史风貌的建（构）筑物以及其他设施，应当依法有计划地予以改造或者拆除。

[第 18 条 · 现有设施处置 · 查看 Lean 形式化](鹤壁市浚县古城保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现有设施处置。保护范围内现有设施不符保护规划且影响格局风貌时依法有计划地改造或拆除。 -/
def article18 (insideArea existing nonconforming affectsCityscape : Bool) : Bool :=
  insideArea && existing && nonconforming && affectsCityscape

theorem article18Rule : article18 true true true true = true := by decide

example : article18 true true true true = true := by decide
example : article18 true true false true = false := by decide
```

</details>

> 第二十五条　浚县古城保护范围内，应当按照有关消防技术标准和规范设置消防设施和消防通道。确因保护需要，无法按照标准和规范设置的，由浚县人民政府应急主管部门会同住房城乡建设主管部门、文物主管部门、消防救援机构以及古城保护管理机构制定消防安全保障方案。

[第 25 条 · 保障方案的会同制定 · 查看 Lean 形式化](鹤壁市浚县古城保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保障方案的会同制定。以确因古城保护需要而无法按标准设置为前提，仅核对应急主管部门牵头及住建、文物、消防救援、古城保护管理四方共同制定的记录。技术条件和方案内容另核。 -/
def jointPlan (exceptionApplies lead housing heritage rescue oldTown : Bool) : Bool :=
  exceptionApplies && lead && housing && heritage && rescue && oldTown

theorem jointPlan_iff (a b c d e f : Bool) :
    jointPlan a b c d e f = true ↔
      a = true ∧ b = true ∧ c = true ∧ d = true ∧ e = true ∧ f = true := by
  simp [jointPlan, and_assoc]

example : jointPlan true true true true true true = true := by rfl
example : jointPlan false true true true true true = false := by rfl
example : jointPlan true true true false true true = false := by rfl
```

</details>

> 第三十四条　鼓励和支持历史建筑、传统民居的所有权人或者使用权人，在符合保护规划的前提下，将历史建筑、传统民居对公众开放，展示古城传统生活形态和民俗文化。

[第 34 条 · 公众开放资格 · 查看 Lean 形式化](鹤壁市浚县古城保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众开放资格。在符合保护规划前提下，鼓励所有权人或使用权人开放历史建筑或传统民居。 -/
def article34 (historicOrTraditional owner user compliesWithPlan : Bool) : Bool :=
  historicOrTraditional && (owner || user) && compliesWithPlan

theorem article34Rule : article34 true false true true = true := by decide

example : article34 true false true true = true := by decide
example : article34 true true false false = false := by decide
```

</details>

### [鹤壁市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a)

索引公布日 2022-08-25，施行日 2022-12-01。

> 第十三条　鼓励和支持电动自行车销售者和所有权人采取以旧换新、折价回购等方式提前报废不符合国家安全技术标准的电动自行车。
> 鼓励和支持电动自行车所有权人投保第三者责任险、人身意外伤害险等非机动车保险。鼓励和支持商业保险企业为电动自行车所有权人投保提供优惠和便利。

[第 13 条 · 鼓励措施 · 查看 Lean 形式化](鹤壁市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 鼓励措施。以旧换新或折价回购提前报废时，将不符合国家安全技术标准作为该条支持措施的对象条件。本条还鼓励车主投保非机动车保险，并鼓励商业保险企业为车主投保提供优惠和便利。 -/
def earlyRetirementSupported (meetsStandard tradeIn discountBuyback : Bool) : Bool :=
  !meetsStandard && (tradeIn || discountBuyback)

theorem compliant_vehicle_outside_trade_in_support (discountBuyback : Bool) :
    earlyRetirementSupported true true discountBuyback = false := by
  rfl

example : earlyRetirementSupported false false true = true := by decide
example : earlyRetirementSupported true false true = false := by decide

def ownerInsuranceEncouraged
    (isOwner thirdPartyLiability personalAccident otherNonMotorInsurance : Bool) : Bool :=
  isOwner && (thirdPartyLiability || personalAccident || otherNonMotorInsurance)

def insurerAssistanceEncouraged
    (commercialInsurer aidsOwnerEnrollment offersDiscount facilitatesEnrollment : Bool) : Bool :=
  commercialInsurer && aidsOwnerEnrollment && (offersDiscount || facilitatesEnrollment)

theorem no_owner_insurance_encouragement_for_non_owner
    (thirdPartyLiability personalAccident otherNonMotorInsurance : Bool) :
    ownerInsuranceEncouraged false thirdPartyLiability personalAccident otherNonMotorInsurance =
      false := by rfl

example : ownerInsuranceEncouraged true false true false = true := by decide
example : ownerInsuranceEncouraged true false false false = false := by decide
example : insurerAssistanceEncouraged true true false true = true := by decide
example : insurerAssistanceEncouraged true false true true = false := by decide
```

</details>

> 第十九条　违反本条例第十二条规定，电动自行车驾驶员或者乘坐人未佩戴安全头盔的，由公安机关交通管理部门处警告，拒不改正的，处二十元罚款。

[第 19 条 · 头盔义务违反后的处理 · 查看 Lean 形式化](鹤壁市电动自行车管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 头盔义务违反后的处理。以第十二条所涉未佩戴头盔的违反事实及拒不改正为罚款条件，未拒绝改正时保留警告。 -/
def helmetFine (helmetViolation refusesCorrection : Bool) : Nat :=
  if helmetViolation && refusesCorrection then 20 else 0

def helmetWarning (helmetViolation refusesCorrection : Bool) : Bool :=
  helmetViolation && !refusesCorrection

theorem no_refusal_no_helmet_fine (helmetViolation : Bool) :
    helmetFine helmetViolation false = 0 := by
  cases helmetViolation <;> rfl

example : helmetFine true true = 20 := by decide
example : helmetWarning true false = true ∧ helmetFine true false = 0 := by decide
example : helmetWarning false true = false ∧ helmetFine false true = 0 := by decide
```

</details>

### [鹤壁市社会治安综合治理条例](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f)

索引公布日 2021-10-26，施行日 2022-01-01。

> 第一条　为了维护社会秩序，保障社会稳定，构建共建共治共享的社会治安综合治理格局，促进社会治理体系和治理能力现代化，根据有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。建模维护社会秩序和保障社会稳定两项目的。 -/
def article1 (order stability : Bool) : Bool :=
  order && stability

theorem article1Rule : article1 true true = true := by decide

example : article1 true true = true := by decide
example : article1 true false = false := by decide
```

</details>

> 第三条　社会治安综合治理工作坚持党委领导、政府负责、社会协同、法治保障、科技支撑的原则，坚持系统治理、依法治理、综合治理、源头治理。

[第 3 条 · 治理原则 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。建模政府负责与社会协同两项原则。 -/
def article3 (governmentResponsible socialCoordination : Bool) : Bool :=
  governmentResponsible && socialCoordination

theorem article3Rule : article3 true true = true := by decide

example : article3 true true = true := by decide
example : article3 true false = false := by decide
```

</details>

> 第四条　市、县（区）人民政府应当将社会治安综合治理工作纳入国民经济和社会发展规划，建设社会治安防控体系，将所需经费纳入本级财政预算。

[第 4 条 · 规划和预算 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划和预算。市、县（区）人民政府应将工作纳入发展规划并将经费纳入本级预算。 -/
def article4 (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem article4Rule : article4 true true = true := by decide

example : article4 true true = true := by decide
example : article4 true false = false := by decide
```

</details>

> 第五条　各级社会治安综合治理机构，负责组织协调、推动和督促本地区及有关部门开展社会治安综合治理工作，汇总掌握社会治安综合治理动态，协调处置重大突发事件，研究社会治安综合治理有关重大问题，提出社会治安综合治理工作对策建议，统筹整合社会治理资源等。

[第 5 条 · 治理机构职责 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理机构职责。建模治理机构汇总掌握动态和提出对策建议两项职责。 -/
def article5 (summarizesDevelopments proposesMeasures : Bool) : Bool :=
  summarizesDevelopments && proposesMeasures

theorem article5Rule : article5 true true = true := by decide

example : article5 true true = true := by decide
example : article5 true false = false := by decide
```

</details>

> 第六条　社会治安综合治理实行领导责任制和目标管理责任制。国家机关、人民团体、社会组织、企业事业单位的法定代表人或者主要负责人，为本地区、本系统、本单位社会治安综合治理第一责任人。

[第 6 条 · 第一责任人 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一责任人。所列单位的法定代表人或者主要负责人为第一责任人。 -/
def article6 (legalRepresentative principalOfficer : Bool) : Bool :=
  legalRepresentative || principalOfficer

theorem article6Rule : article6 false true = true := by decide

example : article6 false true = true := by decide
example : article6 false false = false := by decide
```

</details>

> 第十八条　完善110报警服务平台功能，畅通群众报警渠道。建立健全110报警服务平台与政务服务便民平台协调联动机制，实现警务类、非警务类事项分流。健全警情快速响应机制，提高警务事项的办理质量和效率。

[第 18 条 · 便民事项分类 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 便民事项分类。建模联动机制下非警务事项的便民服务分流条件。 -/
def article18 (linkedPlatforms nonPoliceMatter : Bool) : Bool :=
  linkedPlatforms && nonPoliceMatter

theorem article18Rule : article18 true true = true := by decide

example : article18 true true = true := by decide
example : article18 true false = false := by decide
```

</details>

> 第十九条　公安机关、检察机关、审判机关、司法行政部门应当各司其职，相互配合，准确有效地执行法律，依法惩罚违法犯罪行为。

[第 19 条 · 行政与司法协作 · 查看 Lean 形式化](鹤壁市社会治安综合治理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政与司法协作。建模所列机关各司其职并相互配合的要求。 -/
def article19 (performsOwnRole cooperates : Bool) : Bool :=
  performsOwnRole && cooperates

theorem article19Rule : article19 true true = true := by decide

example : article19 true true = true := by decide
example : article19 true false = false := by decide
```

</details>

### [鹤壁市居家社区养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995)

索引公布日 2024-12-23。

> 第二十七条　本条例自2025年3月1日起施行。

[第 27 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250301 day

theorem boundary : ¬ started 20250228 ∧ started 20250301 := by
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
| [鹤壁市传统村落保护条例](原文/鹤壁市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed89d353e7b62) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L13) · [6](鹤壁市传统村落保护条例.lean#L11) · [7](鹤壁市传统村落保护条例.lean#L25) · [第 8 条 · 分项义务](条文补录301.lean#L30) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 11 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 12 条 · 禁止行为](条文补录001.lean#L14) · [第 13 条 · 义务](行为规范001.lean#L12) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 15 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [16](鹤壁市传统村落保护条例.lean#L42) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [20](鹤壁市传统村落保护条例.lean#L55) · [第 21 条 · 罚款区间](条文补录001.lean#L32) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 23 条 · 责任转致核对](条文补录3301.lean#L12) · [第 24 条 · 何时开始施行](条文补录001.lean#L46) |
| [鹤壁市公园管理条例](原文/鹤壁市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L48) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 分项义务](条文补录301.lean#L69) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 13 条 · 规定要求核对](条文补录1401.lean#L26) · [14](鹤壁市公园管理条例.lean#L11) · [15](鹤壁市公园管理条例.lean#L28) · [第 16 条 · 及时办理](条文补录1201.lean#L26) · [第 17 条 · 会同办理](条文补录1201.lean#L39) · [第 18 条 · 禁止](行为规范001.lean#L19) · [第 19 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 22 条 · 禁止行为](条文补录001.lean#L59) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 罚款区间](数值规则.lean#L26) · [第 25 条 · 罚款区间](条文补录001.lean#L77) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 27 条 · 责任转致核对](条文补录3301.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L90) |
| [鹤壁市卫河保护条例](原文/鹤壁市卫河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405) | 44 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L90) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 8 条 · 义务](行为规范001.lean#L57) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 层级履行核对](条文补录4701.lean#L28) · [第 12 条 · 义务](行为规范001.lean#L61) · [第 13 条 · 办理程度核对](条文补录2501.lean#L26) · [第 14 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 17 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 20 条 · 并列行为核对](条文补录2301.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L69) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 25 条 · 及时办理](条文补录1201.lean#L65) · [26](鹤壁市卫河保护条例.lean#L11) · [第 27 条 · 组织活动](条文补录1701.lean#L12) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L73) · [第 30 条 · 义务](行为规范001.lean#L77) · [第 31 条 · 分句条件义务](条文补录601.lean#L27) · [32](鹤壁市卫河保护条例.lean#L31) · [第 33 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L81) · [第 35 条 · 加强工作](条文补录1701.lean#L25) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 37 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 38 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [39](鹤壁市卫河保护条例.lean#L61) · [第 40 条 · 义务](行为规范001.lean#L85) · [第 41 条 · 法律法规转致](条文补录1001.lean#L65) · [第 42 条 · 罚款区间](数值规则.lean#L53) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 44 条 · 何时开始施行](条文补录14401.lean#L14) |
| [鹤壁市地方立法条例](原文/鹤壁市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L92) · [第 9 条 · 并列两项任务](条文补录1101.lean#L52) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 加强工作](条文补录1701.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L96) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 15 条 · 并列公开核对](条文补录2301.lean#L40) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L100) · [第 18 条 · 明示途径核对](条文补录2701.lean#L51) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 向字限定与同案行为核对](条文补录8101.lean#L71) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 26 条 · 办理程度核对](条文补录2501.lean#L39) · [第 27 条 · 并列行为核对](条文补录2301.lean#L54) · [第 28 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 35 条 · 过半数](条文补录101.lean#L13) · [第 36 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 37 条 · 阶段义务](条文补录501.lean#L28) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 39 条 · 派员职责核对](条文补录2801.lean#L39) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 41 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 42 条 · 阶段义务](条文补录501.lean#L41) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 数量下限](条文补录101.lean#L26) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 46 条 · 过半数](条文补录101.lean#L37) · [第 47 条 · 可选决策程序](条文补录3101.lean#L26) · [第 48 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 49 条 · 期限余量](数值规则.lean#L82) · [第 50 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 51 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 52 条 · 主体许可行为](条文补录901.lean#L25) · [第 53 条 · 决定审批主体](条文补录2201.lean#L12) · [第 54 条 · 过半数](条文补录101.lean#L50) · [第 55 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [56](鹤壁市地方立法条例.lean#L11) · [第 57 条 · 对字限定与同案行为核对](条文补录8101.lean#L86) · [第 58 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 59 条 · 适用语境与行使权利](条文补录13801.lean#L11) · [第 60 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 61 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 62 条 · 何时开始施行](条文补录14201.lean#L42) |
| [鹤壁市城市生活垃圾分类管理条例](原文/鹤壁市城市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f20ebd14589) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 决定审批主体](条文补录2201.lean#L38) · [3](鹤壁市城市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列三项任务](条文补录1101.lean#L65) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L77) · [10](鹤壁市城市生活垃圾分类管理条例.lean#L24) · [第 11 条 · 会同办理](条文补录1201.lean#L143) · [12](鹤壁市城市生活垃圾分类管理条例.lean#L41) · [第 13 条 · 分项义务](条文补录301.lean#L108) · [第 14 条 · 分项义务](条文补录301.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L122) · [第 16 条 · 及时办理](条文补录1201.lean#L156) · [第 17 条 · 分项义务](条文补录301.lean#L149) · [第 18 条 · 分项义务](条文补录301.lean#L170) · [第 19 条 · 清单义务适用](条文补录2001.lean#L27) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 罚款区间](数值规则.lean#L109) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 23 条 · 法律法规转致](条文补录1001.lean#L117) · [第 24 条 · 何时开始施行](条文补录14201.lean#L70) |
| [鹤壁市大气污染防治条例](原文/鹤壁市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 5 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 6 条 · 公示公开要求](条文补录2401.lean#L24) · [第 7 条 · 义务](行为规范001.lean#L129) · [第 8 条 · 义务](行为规范001.lean#L133) · [第 9 条 · 层级职责核对](条文补录4701.lean#L43) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 11 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L92) · [第 14 条 · 提前量](条文补录101.lean#L63) · [第 15 条 · 义务](行为规范001.lean#L137) · [16](鹤壁市大气污染防治条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L141) · [第 18 条 · 义务](行为规范001.lean#L145) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 标准规范核对](条文补录1401.lean#L78) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [24](鹤壁市大气污染防治条例.lean#L27) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 26 条 · 鼓励事项](条文补录1501.lean#L82) · [第 27 条 · 条件义务](条文补录401.lean#L41) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L149) · [第 30 条 · 义务](行为规范001.lean#L153) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 37 条 · 条件义务](条文补录401.lean#L54) · [第 38 条 · 两项措施逐项核对](条文补录14802.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L157) · [第 40 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 41 条 · 义务](行为规范001.lean#L161) · [第 42 条 · 责任转致核对](条文补录3301.lean#L54) · [第 43 条 · 罚款区间](数值规则.lean#L122) · [第 44 条 · 罚款区间](条文补录001.lean#L367) · [第 45 条 · 罚款区间](条文补录001.lean#L381) · [第 46 条 · 倍数罚款](条文补录101.lean#L74) · [第 47 条 · 罚款区间](条文补录001.lean#L398) · [第 48 条 · 罚款区间](条文补录001.lean#L411) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 罚款区间](条文补录001.lean#L424) · [第 51 条 · 罚款区间](条文补录001.lean#L439) · [第 52 条 · 罚款区间](条文补录001.lean#L452) · [第 53 条 · 罚款区间](条文补录001.lean#L465) · [第 54 条 · 罚款区间](条文补录001.lean#L478) · [第 55 条 · 罚款区间](条文补录001.lean#L493) · [第 56 条 · 罚款区间](条文补录001.lean#L506) · [第 57 条 · 罚款区间](条文补录001.lean#L519) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 59 条 · 何时开始施行](条文补录14401.lean#L28) |
| [鹤壁市文明行为促进条例](原文/鹤壁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f273f63546c) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [4](鹤壁市文明行为促进条例.lean#L55) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 11 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [14](鹤壁市文明行为促进条例.lean#L11) · [第 15 条 · 原列首项的适用要件与按项核对办理要求](条文补录21901.lean#L12) · [第 16 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [17](鹤壁市文明行为促进条例.lean#L74) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 20 条 · 鼓励事项](条文补录1501.lean#L194) · [21](鹤壁市文明行为促进条例.lean#L114) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 并列两项任务](条文补录1101.lean#L182) · [第 28 条 · 鼓励事项](条文补录1501.lean#L208) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L183) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 主体权利行使](条文补录901.lean#L51) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 35 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 36 条 · 责任转致核对](条文补录3301.lean#L82) · [第 37 条 · 罚款区间](数值规则.lean#L148) · [第 38 条 · 罚款区间](条文补录001.lean#L572) · [39](鹤壁市文明行为促进条例.lean#L30) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 41 条 · 何时开始施行](条文补录14401.lean#L42) |
| [鹤壁市浚县古城保护条例](原文/鹤壁市浚县古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L91) · [4](鹤壁市浚县古城保护条例.lean#L11) · [第 5 条 · 条件义务](条文补录401.lean#L80) · [第 6 条 · 义务](行为规范001.lean#L205) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 开展活动](条文补录1701.lean#L90) · [第 12 条 · 普遍禁止](条文补录701.lean#L105) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [14](鹤壁市浚县古城保护条例.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L209) · [第 16 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 17 条 · 阶段义务](条文补录501.lean#L106) · [18](鹤壁市浚县古城保护条例.lean#L37) · [第 19 条 · 分句条件义务](条文补录601.lean#L170) · [第 20 条 · 两项禁止](条文补录601.lean#L183) · [第 21 条 · 义务](行为规范001.lean#L213) · [第 22 条 · 义务](行为规范001.lean#L217) · [第 23 条 · 义务](行为规范001.lean#L221) · [第 24 条 · 义务](行为规范001.lean#L225) · [25](鹤壁市浚县古城保护条例.lean#L50) · [第 26 条 · 并列两项任务](条文补录1101.lean#L234) · [第 27 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 28 条 · 协调关系核对](条文补录2701.lean#L90) · [第 29 条 · 义务](行为规范001.lean#L229) · [第 30 条 · 义务](行为规范001.lean#L233) · [第 31 条 · 义务](行为规范001.lean#L237) · [第 32 条 · 义务](行为规范001.lean#L241) · [第 33 条 · 义务](行为规范001.lean#L245) · [34](鹤壁市浚县古城保护条例.lean#L67) · [第 35 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 36 条 · 责任转致核对](条文补录3301.lean#L96) · [第 37 条 · 罚款区间](条文补录001.lean#L598) · [第 38 条 · 罚款区间](数值规则.lean#L161) · [第 39 条 · 限期指令核对](条文补录2601.lean#L26) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 41 条 · 何时开始施行](条文补录001.lean#L611) |
| [鹤壁市电动自行车管理条例](原文/鹤壁市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 9 条 · 期限余量](数值规则.lean#L187) · [第 10 条 · 任一情形](条文补录001.lean#L735) · [第 11 条 · 禁止行为](条文补录001.lean#L752) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [13](鹤壁市电动自行车管理条例.lean#L11) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 15 条 · 并列行为核对](条文补录2301.lean#L82) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 18 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [19](鹤壁市电动自行车管理条例.lean#L45) · [第 20 条 · 法律法规转致](条文补录1001.lean#L273) · [第 21 条 · 何时开始施行](条文补录001.lean#L772) |
| [鹤壁市社会治安综合治理条例](原文/鹤壁市社会治安综合治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d508af1500b2f) | 23 | [1](鹤壁市社会治安综合治理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L254) · [3](鹤壁市社会治安综合治理条例.lean#L24) · [4](鹤壁市社会治安综合治理条例.lean#L37) · [5](鹤壁市社会治安综合治理条例.lean#L50) · [6](鹤壁市社会治安综合治理条例.lean#L63) · [第 7 条 · 健全或完善事项](条文补录1601.lean#L194) · [第 8 条 · 义务](行为规范001.lean#L267) · [第 9 条 · 义务](行为规范001.lean#L271) · [第 10 条 · 并列两项任务](条文补录1101.lean#L260) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 12 条 · 登记备案要求](条文补录2401.lean#L37) · [第 13 条 · 义务](行为规范001.lean#L275) · [第 14 条 · 义务](行为规范001.lean#L279) · [第 15 条 · 义务](行为规范001.lean#L283) · [第 16 条 · 义务](行为规范001.lean#L287) · [第 17 条 · 加强工作](条文补录1701.lean#L142) · [18](鹤壁市社会治安综合治理条例.lean#L76) · [19](鹤壁市社会治安综合治理条例.lean#L89) · [第 20 条 · 义务](行为规范001.lean#L291) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 22 条 · 责任转致核对](条文补录3301.lean#L110) · [第 23 条 · 何时开始施行](条文补录001.lean#L785) |
| [鹤壁市农村人居环境治理条例](原文/鹤壁市农村人居环境治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f2309e15444) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L30) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L34) · [第 7 条 · 义务](行为规范001.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L42) · [第 9 条 · 结合关系核对](条文补录2701.lean#L25) · [第 10 条 · 清单义务适用](条文补录2001.lean#L13) · [第 11 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 15 条 · 村居委员会职责](条文补录701.lean#L27) · [第 16 条 · 禁止行为](条文补录001.lean#L103) · [第 17 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 会同办理](条文补录1201.lean#L52) · [第 19 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 禁止行为](条文补录001.lean#L120) · [第 22 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L46) · [第 24 条 · 办理程度核对](条文补录2501.lean#L13) · [第 25 条 · 分句条件义务](条文补录601.lean#L14) · [第 26 条 · 罚款区间](数值规则.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 28 条 · 法律法规转致](条文补录1001.lean#L52) · [第 29 条 · 何时开始施行](条文补录14201.lean#L14) |
| [鹤壁市地下水保护条例](原文/鹤壁市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 及时办理](条文补录1201.lean#L78) · [第 6 条 · 并列义务](条文补录401.lean#L28) · [第 7 条 · 会同办理](条文补录1201.lean#L91) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 9 条 · 报告报送要求](条文补录2401.lean#L11) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 13 条 · 加强工作](条文补录1701.lean#L38) · [第 14 条 · 并列六项任务](条文补录1101.lean#L26) · [第 15 条 · 鼓励职责核对](条文补录2801.lean#L13) · [第 16 条 · 并列两项任务](条文补录1101.lean#L39) · [第 17 条 · 加强工作](条文补录1701.lean#L51) · [第 18 条 · 制定文件](条文补录1601.lean#L25) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 标准规范核对](条文补录1401.lean#L52) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 会同办理](条文补录1201.lean#L117) · [第 23 条 · 责任转致核对](条文补录3301.lean#L40) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 25 条 · 罚款区间](数值规则.lean#L69) · [第 26 条 · 罚款区间](条文补录001.lean#L138) · [第 27 条 · 罚款区间](条文补录001.lean#L151) · [第 28 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 29 条 · 何时开始施行](条文补录14201.lean#L28) |
| [鹤壁市城市市容和环境卫生管理条例](原文/鹤壁市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 两项政策用词核对](条文补录6401.lean#L29) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 8 条 · 决定审批主体](条文补录2201.lean#L25) · [第 9 条 · 分句条件义务](条文补录601.lean#L66) · [第 10 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 11 条 · 符合要求核对](条文补录3801.lean#L26) · [第 12 条 · 并列行为核对](条文补录2301.lean#L68) · [第 13 条 · 禁止](行为规范001.lean#L107) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 普遍禁止](条文补录701.lean#L40) · [第 17 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L111) · [第 19 条 · 及时办理](条文补录1201.lean#L130) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L115) · [第 23 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 24 条 · 禁止行为](条文补录001.lean#L164) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 标准规范核对](条文补录1401.lean#L65) · [第 27 条 · 依规办理核对](条文补录3801.lean#L40) · [第 28 条 · 分句条件义务](条文补录601.lean#L79) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 30 条 · 必经手续要求](条文补录3501.lean#L27) · [第 31 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 禁止行为](条文补录001.lean#L185) · [第 34 条 · 法律法规转致](条文补录1001.lean#L91) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L206) · [第 37 条 · 罚款区间](条文补录001.lean#L220) · [第 38 条 · 罚款区间](条文补录001.lean#L234) · [第 39 条 · 罚款区间](条文补录001.lean#L247) · [第 40 条 · 罚款区间](条文补录001.lean#L261) · [第 41 条 · 罚款区间](条文补录001.lean#L274) · [第 42 条 · 罚款区间](条文补录001.lean#L287) · [第 43 条 · 罚款区间](条文补录001.lean#L300) · [第 44 条 · 罚款区间](条文补录001.lean#L313) · [第 45 条 · 罚款区间](数值规则.lean#L96) · [第 46 条 · 罚款区间](条文补录001.lean#L327) · [第 47 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 48 条 · 罚款区间](条文补录001.lean#L340) · [第 49 条 · 罚款区间](条文补录001.lean#L353) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 51 条 · 何时开始施行](条文补录14201.lean#L56) |
| [鹤壁市居家社区养老服务促进条例](原文/鹤壁市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0931019454aa18d64995) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 8 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 9 条 · 支持事项](条文补录1501.lean#L96) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 11 条 · 推进职责核对](条文补录2801.lean#L52) · [第 12 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 13 条 · 义务](行为规范001.lean#L168) · [第 14 条 · 支持事项](条文补录1501.lean#L110) · [第 15 条 · 支持事项](条文补录1501.lean#L124) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 17 条 · 义务](行为规范001.lean#L172) · [第 18 条 · 并列两项任务](条文补录1101.lean#L91) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 21 条 · 会同办理](条文补录1201.lean#L169) · [第 22 条 · 并列义务](条文补录401.lean#L67) · [第 23 条 · 会同办理](条文补录1201.lean#L182) · [第 24 条 · 义务](行为规范001.lean#L176) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 26 条 · 法律法规转致](条文补录1001.lean#L156) · [27](施行日期.lean#L1) |
| [鹤壁市循环经济生态城市建设条例](原文/鹤壁市循环经济生态城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L215) · [第 3 条 · 层级职责核对](条文补录4701.lean#L58) · [第 4 条 · 并列三项任务](条文补录1101.lean#L104) · [第 5 条 · 并列两项任务](条文补录1101.lean#L117) · [第 6 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 7 条 · 会同办理](条文补录1201.lean#L195) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 9 条 · 依规办理核对](条文补录3801.lean#L54) · [第 10 条 · 层级履行核对](条文补录4701.lean#L73) · [第 11 条 · 层级履行核对](条文补录4701.lean#L88) · [第 12 条 · 并列两项任务](条文补录1101.lean#L130) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 并列三项任务](条文补录1101.lean#L143) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L55) · [第 20 条 · 加强工作](条文补录1701.lean#L77) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 22 条 · 鼓励事项](条文补录1501.lean#L152) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 24 条 · 阶段义务](条文补录501.lean#L67) · [第 25 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 26 条 · 会同办理](条文补录1201.lean#L208) · [第 27 条 · 鼓励事项](条文补录1501.lean#L166) · [第 28 条 · 并列两项任务](条文补录1101.lean#L156) · [第 29 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 31 条 · 分句条件义务](条文补录601.lean#L131) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 鼓励事项](条文补录1501.lean#L180) · [第 34 条 · 符合要求核对](条文补录3801.lean#L68) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 36 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 41 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 42 条 · 并列三项任务](条文补录1101.lean#L169) · [第 43 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 44 条 · 责任转致核对](条文补录3301.lean#L68) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 46 条 · 罚款区间](条文补录001.lean#L533) · [第 47 条 · 罚款区间](数值规则.lean#L135) · [第 48 条 · 罚款区间](条文补录001.lean#L546) · [第 49 条 · 罚款区间](条文补录001.lean#L559) · [第 50 条 · 同版引条前件](条文补录10201.lean#L12) · [第 51 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 53 条 · 何时开始施行](条文补录14201.lean#L84) |
| [鹤壁市民营企业权益保护条例](原文/鹤壁市民营企业权益保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 层级履行核对](条文补录4701.lean#L103) · [第 4 条 · 职责分工事项](条文补录801.lean#L116) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L190) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 9 条 · 阶段禁止](条文补录501.lean#L93) · [第 10 条 · 首项核对明列禁止](条文补录17501.lean#L12) · [第 11 条 · 并列两项任务](条文补录1101.lean#L195) · [第 12 条 · 制定文件](条文补录1601.lean#L142) · [第 13 条 · 并列三项任务](条文补录1101.lean#L208) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L155) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 19 条 · 两项禁止](条文补录601.lean#L157) · [第 20 条 · 义务](行为规范001.lean#L194) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 22 条 · 并列两项任务](条文补录1101.lean#L221) · [第 23 条 · 县级以上职责](条文补录701.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L198) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 26 条 · 法律法规转致](条文补录1001.lean#L221) · [第 27 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 28 条 · 何时开始施行](条文补录001.lean#L585) |
| [鹤壁市淇河保护条例](原文/鹤壁市淇河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L104) · [第 4 条 · 义务](行为规范001.lean#L252) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 8 条 · 开展活动](条文补录1701.lean#L103) · [第 9 条 · 主体权利行使](条文补录901.lean#L64) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 协调关系核对](条文补录2701.lean#L103) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 13 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L131) · [第 16 条 · 禁止行为](条文补录001.lean#L624) · [第 17 条 · 禁止行为](条文补录001.lean#L643) · [第 18 条 · 分项禁止](条文补录301.lean#L233) · [第 19 条 · 禁止行为](条文补录001.lean#L664) · [第 20 条 · 并列三项任务](条文补录1101.lean#L247) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 义务](行为规范001.lean#L256) · [第 23 条 · 义务](行为规范001.lean#L260) · [第 24 条 · 法律法规转致](条文补录1001.lean#L247) · [第 25 条 · 罚款区间](条文补录001.lean#L683) · [第 26 条 · 罚款区间](条文补录001.lean#L696) · [第 27 条 · 罚款区间](条文补录001.lean#L709) · [第 28 条 · 罚款区间](数值规则.lean#L174) · [第 29 条 · 罚款区间](条文补录001.lean#L722) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 31 条 · 何时开始施行](条文补录14201.lean#L98) |
| [鹤壁市辛村遗址保护条例](原文/鹤壁市辛村遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 原则适用核对](条文补录3801.lean#L82) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L298) · [第 8 条 · 义务](行为规范001.lean#L302) · [第 9 条 · 义务](行为规范001.lean#L306) · [第 10 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 12 条 · 分项禁止](条文补录301.lean#L270) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L310) · [第 16 条 · 义务](行为规范001.lean#L314) · [第 17 条 · 义务](行为规范001.lean#L318) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 19 条 · 罚款区间](数值规则.lean#L201) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 21 条 · 法律法规转致](条文补录1001.lean#L312) · [第 22 条 · 何时开始施行](条文补录001.lean#L798) |

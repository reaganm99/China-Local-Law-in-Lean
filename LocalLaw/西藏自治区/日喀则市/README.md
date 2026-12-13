# 日喀则市地方性法规

[返回西藏自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 656 / 656 个可计条号，其中 640 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [日喀则市“门前三包”责任制管理条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5)

索引公布日 2019-12-01，施行日 2020-01-01。

> 第二条　本条例所称“门前三包”责任制管理是指，责任人对责任区域内的环境卫生、绿化美化和市容秩序履行相应维护管理的责任要求。

[第 2 条 · 责任制定义 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任制定义。责任区域管理包含环境卫生、绿化美化和市容秩序。 -/
def threeDuties (sanitation landscaping order : Bool) : Bool :=
  sanitation && landscaping && order

theorem threeDutiesRule (a b : Bool) : threeDuties a b false = false := by
  simp [threeDuties]

example : threeDuties true true true = true := by decide
example : threeDuties true false true = false := by decide
```

</details>

> 第四条　“门前三包”责任制管理，应当签订目标责任书，明确责任人、责任区域、标准以及相应的责任。

[第 4 条 · 责任书 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任书。签订责任书并明确责任人、责任区域、标准和责任。 -/
def responsibilityAgreement (signed actor area standard duties : Bool) : Bool :=
  signed && actor && area && standard && duties

theorem responsibilityAgreementRule (a b c d : Bool) : responsibilityAgreement false a b c d = false := by
  simp [responsibilityAgreement]

example : responsibilityAgreement true true true true true = true := by decide
example : responsibilityAgreement true true true false true = false := by decide
```

</details>

> 第六条　城市管理部门是本行政区域内“门前三包”责任制管理的主管部门，负责组织实施本条例。
> 市城市管理部门负责全市“门前三包”责任制管理的组织实施和监督检查工作，查处职责范围内的“门前三包”责任制管理违法行为。
> 县（区）城市管理部门负责本辖区内“门前三包”责任制管理的组织实施和监督检查以及违法行为的查处。
> 乡（镇）人民政府、街道办事处应当按照属地管理原则划定责任区域，与责任人签订“门前三包”责任书并监督执行。
> 生态环境、住房和城乡建设、林业和草原、公安、新闻宣传、市场监督管理、卫生健康等部门，按照各自职责做好“门前三包”责任制管理的相关工作。

[第 6 条 · 属地实施 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地实施。乡镇政府与街道办事处划定属地责任区，签订责任书并监督执行。 -/
def localThreeDutiesAdministration (areasAssigned agreementsSigned supervised : Bool) : Bool :=
  areasAssigned && agreementsSigned && supervised

theorem localThreeDutiesAdministrationRule (a b : Bool) : localThreeDutiesAdministration a b false = false := by
  simp [localThreeDutiesAdministration]

example : localThreeDutiesAdministration true true true = true := by decide
example : localThreeDutiesAdministration true true false = false := by decide
```

</details>

> 第七条　“门前三包”责任制管理的主要内容：
> （一）包环境卫生：责任区域内无污物、油渍、废弃物和积水；建（构）筑物临街的墙体、门窗、橱窗、门面招牌和灯饰保持整洁；建（构）筑物临街的屋檐、窗檐、顶棚无灰垢和积存垃圾；遇冰雪天气，及时清除门前冰雪；建筑（装修）工地围挡施工，砂石、土方、水泥等遮盖管理。
> （二）包绿化美化：责任区域内无乱张贴、乱涂写、乱刻画、乱吊挂，无乱设广告；树木和公共设施上无晾晒；无损坏花草、树木行为；无破坏绿化设施和占用绿地行为；门面招牌画面、字体无残缺，灯光显示完整；设置空调外机、防盗网（窗）等附属设施应当符合相关规定。
> （三）包市容秩序：责任区域内无乱设摊点、乱搭建、乱堆放，无环境噪声污染，无出店经营；无乱停乱放；无侵占、损坏或者擅自拆除、迁移、封闭市政、环境卫生设施；无擅自挖掘、占用人行道；不得擅自设置路障等妨碍通行的设施；无放置占道灯箱、指示牌；不得在责任区域内从事洗车、生产、加工等经营活动。

[第 7 条 · 责任内容 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任内容。选取门前冰雪清除、保护绿地和人行道通行义务。 -/
def threeDutiesExamples (snowOrIce clearedPromptly occupiesGreenSpace obstructsWalkway : Bool) : Bool :=
  (!snowOrIce || clearedPromptly) && !occupiesGreenSpace && !obstructsWalkway

theorem threeDutiesExamplesRule (a b c : Bool) : threeDutiesExamples a b c true = false := by
  simp [threeDutiesExamples]

example : threeDutiesExamples true true false false = true := by decide
example : threeDutiesExamples true false false false = false := by decide
```

</details>

> 第十条　“门前三包”责任制管理的责任人包括：本市行政区域内城市建成区以及确定实行城市化管理区域内临街的机关、团体、部队、企事业单位、个体工商户、集贸市场开办单位、建筑工地建设单位、拆迁工地施工单位、居民住户等。
> “门前三包”责任制管理按照下列原则确定责任人：
> （一）道路两侧由建（构）筑物产权人负责，产权人、管理人、使用人之间有约定的，由约定的责任人负责。
> （二）火车站、汽车站、停车场、集贸市场、旅游景区、公园、体育场、展览展销场所、报刊亭、警务亭、广场、公共绿地、公共厕所，由经营或者管理单位负责。
> （三）建筑工地由建设单位负责。
> （四）住宅小区由物业管理单位负责，没有物业管理单位的由产权人负责。

[第 10 条 · 住宅小区责任人 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区责任人。有物业管理单位的由该单位负责，否则由产权人负责。 -/
def communityDutyHolder (hasPropertyManager candidateIsManager candidateIsOwner : Bool) : Bool :=
  (hasPropertyManager && candidateIsManager) || (!hasPropertyManager && candidateIsOwner)

theorem communityDutyHolderRule (manager owner : Bool) : communityDutyHolder false manager owner = owner := by
  simp [communityDutyHolder]

example : communityDutyHolder false false true = true := by decide
example : communityDutyHolder true false true = false := by decide
```

</details>

> 第十五条　市、县（区）人民政府应当建立 “门前三包”责任制管理奖励机制，对责任落实成绩突出的，予以表彰、奖励。

[第 15 条 · 表彰奖励 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励。对责任落实成绩突出的责任人予以表彰、奖励。 -/
def threeDutiesReward (isResponsible outstanding : Bool) : Bool :=
  isResponsible && outstanding

theorem threeDutiesRewardRule (a : Bool) : threeDutiesReward a false = false := by
  simp [threeDutiesReward]

example : threeDutiesReward true true = true := by decide
example : threeDutiesReward true false = false := by decide
```

</details>

> 第二十二条　责任人年度内因违反本条例受到两次以上处
> 罚的，由城市管理部门挂牌警示。

[第 22 条 · 挂牌警示 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 挂牌警示。责任人年度内因违反条例受罚至少两次，由城市管理部门挂牌警示。 -/
def postedWarning (annualPenalties : Nat) : Bool :=
  decide (2 ≤ annualPenalties)

theorem postedWarningRule  : postedWarning 2 = true := by
  simp [postedWarning]

example : postedWarning 2 = true := by decide
example : postedWarning 1 = false := by decide
```

</details>

> 第二十三条　在“门前三包”责任制管理工作中，国家工作人员玩忽职守、滥用职权、徇私舞弊的，给予处分；构成犯罪的，依法追究刑事责任。

[第 23 条 · 工作人员责任 · 查看 Lean 形式化](日喀则市“门前三包”责任制管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作人员责任。工作中玩忽职守、滥用职权或徇私舞弊的国家工作人员受到处分。 -/
def staffDiscipline (stateWorker neglect abuse favoritism : Bool) : Bool :=
  stateWorker && (neglect || abuse || favoritism)

theorem staffDisciplineRule (a b c : Bool) : staffDiscipline false a b c = false := by
  simp [staffDiscipline]

example : staffDiscipline true true false false = true := by decide
example : staffDiscipline true false false false = false := by decide
```

</details>

### [日喀则市人民代表大会常务委员会执法检查办法](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb)

索引公布日 2025-05-30，施行日 2025-05-30。

> 第三条　执法检查对象主要是本行政区域内的法律、法规实施机关。
> 本行政区域内法律、法规实施机关，是指市人民政府、市监察委员会、市中级人民法院、市人民检察院以及承担政府职责范围内社会管理职能的部门或者机构。

[第 3 条 · 执法检查的主要对象 · 查看 Lean 形式化](日喀则市人民代表大会常务委员会执法检查办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法检查的主要对象。以机关所在行政区域及其法定类型识别主要检查对象。 -/
inductive ImplementingBody where
  | cityGovernment
  | citySupervisoryCommission
  | cityIntermediateCourt
  | cityProcuratorate
  | governmentSocialManagementBody
  | other

def primaryInspectionTarget (withinArea : Bool) (body : ImplementingBody) : Bool :=
  withinArea && (match body with
    | .other => false
    | _ => true)

theorem local_procuratorate_is_primary_inspection_target :
    primaryInspectionTarget true .cityProcuratorate = true := rfl

example : primaryInspectionTarget true .cityIntermediateCourt = true := rfl
example : primaryInspectionTarget false .cityGovernment = false := rfl
example : primaryInspectionTarget true .other = false := rfl
```

</details>

### [日喀则市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f)

索引公布日 2023-06-01，施行日 2023-06-01。

> 第二十条　常务委员会全体会议听取议案说明后，召开分组会议进行审议；必要时，召开联组会议进行审议。

[第 20 条 · 听取议案说明后的审议 · 查看 Lean 形式化](日喀则市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 听取议案说明后的审议。全体会议听取说明后应召开分组会议审议。需要联组审议时，还应召开联组会议。 -/
def article20Deliberation (heard group jointNeeded joint : Bool) : Bool :=
  !heard || (group && (!jointNeeded || joint))

theorem article20_joint_does_not_replace_group (jointNeeded : Bool) :
    article20Deliberation true false jointNeeded true = false := rfl

example : article20Deliberation true true true true = true := rfl
example : article20Deliberation true true true false = false := rfl
```

</details>

> 第四十条　常务委员会会议表决议案，采用举手表决或者其他方式。

[第 40 条 · 常委会会议的议案表决方式 · 查看 Lean 形式化](日喀则市人民代表大会常务委员会议事规则.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议的议案表决方式。可以采用举手表决，也可以采用其他表决方式。 -/
def article40VotingMethod (showOfHands otherVote : Bool) : Bool :=
  showOfHands || otherVote

theorem article40_other_method_suffices (showOfHands : Bool) :
    article40VotingMethod showOfHands true = true := by
  cases showOfHands <;> rfl

example : article40VotingMethod true false = true := rfl
example : article40VotingMethod false false = false := rfl
```

</details>

### [日喀则市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053)

索引公布日 2024-03-30，施行日 2024-03-30。

> 第二十四条　市人民代表大会会议运用现代信息技术，为代表履职提供便利和服务。

[第 24 条 · 市人民代表大会会议的代表履职支持 · 查看 Lean 形式化](日喀则市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民代表大会会议的代表履职支持。会议应运用现代信息技术，为代表履职提供便利和服务。 -/
def article24MeetingSupport (modernIT convenience services : Bool) : Bool :=
  modernIT && convenience && services

theorem article24_technology_requires_services (convenience : Bool) :
    article24MeetingSupport true convenience false = false := by
  cases convenience <;> rfl

example : article24MeetingSupport true true true = true := rfl
example : article24MeetingSupport false true true = false := rfl
```

</details>

### [日喀则市城乡规划条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e)

索引公布日 2018-12-25，施行日 2018-12-27。

> 第十六条　专项规划由城乡规划主管部门组织编制的，报同级人民政府审批；由相关主管部门组织编制的，应当征求城乡规划主管部门同意后，报同级人民政府审批。

[第 16 条 · 专项规划报送审批程序 · 查看 Lean 形式化](日喀则市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专项规划报送审批程序。城乡规划主管部门组织编制的专项规划报同级人民政府审批，相关主管部门组织编制的增加事先征得城乡规划主管部门同意的要求。 -/
inductive PlanningOrganizer where
  | planningAuthority
  | relatedAuthority

def satisfiesSpecialPlanSubmissionProcedure
    (organizer : PlanningOrganizer)
    (priorPlanningConsent submittedToSameLevelGovernmentForApproval : Bool) : Bool :=
  submittedToSameLevelGovernmentForApproval && (match organizer with
    | .planningAuthority => true
    | .relatedAuthority => priorPlanningConsent)

theorem related_department_submission_requires_prior_planning_consent (submitted : Bool) :
    satisfiesSpecialPlanSubmissionProcedure .relatedAuthority false submitted = false := by
  cases submitted <;> rfl

example : satisfiesSpecialPlanSubmissionProcedure .planningAuthority false true = true := rfl
example : satisfiesSpecialPlanSubmissionProcedure .relatedAuthority false true = false := rfl
example : satisfiesSpecialPlanSubmissionProcedure .relatedAuthority true false = false := rfl
```

</details>

> 第六十四条　本条例下列用语含义。
> （一）城市设计：是指落实城市规划、指导建筑设计、塑造城市特色风貌的有效手段，贯穿于城市规划建设管理全过程。
> （二）建筑退界：是指建筑控制线与规划地块边界之间的距离，避免城市建设过于拥挤与混乱，保证必要的安全距离和救灾、疏散通道，保证良好的城市空间和景观环境，预留必要的人行活动空间、交通空间、工程管理布置空间和建设缓冲空间。

[第 64 条 · 城市设计的贯穿范围 · 查看 Lean 形式化](日喀则市城乡规划条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市设计的贯穿范围。城市设计贯穿城市规划、建设和管理全过程。 -/
def coversUrbanDesignProcess (planning construction management : Prop) : Prop :=
  planning ∧ construction ∧ management

theorem urban_design_process_requires_management
    (planning construction management : Prop)
    (missingManagement : ¬ management) :
    ¬ coversUrbanDesignProcess planning construction management :=
  fun coverage => missingManagement coverage.2.2

example : coversUrbanDesignProcess True True True := by
  unfold coversUrbanDesignProcess
  decide

example : ¬ coversUrbanDesignProcess True True False := by
  unfold coversUrbanDesignProcess
  decide
```

</details>

### [日喀则市城市管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8)

索引公布日 2025-05-29，施行日 2025-06-01。

> 第四十一条　医疗废物及其他易燃、易爆、剧毒、放射性等有毒、有害废物，应当按照有关法律法规的规定处理，不得混入生活垃圾收集站和垃圾消纳场所。

[第 41 条 · 本条禁止混入的场所范围 · 查看 Lean 形式化](日喀则市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条禁止混入的场所范围。以拟混入物品已被认定属于本条所列范围为外部条件。若该条件成立且目的地是生活垃圾收集站或垃圾消纳场所，则命中本条场所禁令。 -/
inductive Article41Destination where
  | householdWasteCollectionStation
  | wasteDisposalSite
  | otherSite
  deriving DecidableEq

def article41SiteProhibition (coveredItem : Bool)
    (destination : Article41Destination) : Bool :=
  match destination with
  | .householdWasteCollectionStation => coveredItem
  | .wasteDisposalSite => coveredItem
  | .otherSite => false

theorem article41_site_prohibition_iff (coveredItem : Bool)
    (destination : Article41Destination) :
    article41SiteProhibition coveredItem destination = true ↔
      coveredItem = true ∧ (destination = .householdWasteCollectionStation ∨
        destination = .wasteDisposalSite) := by
  cases coveredItem <;> cases destination <;> decide

example : article41SiteProhibition true .householdWasteCollectionStation = true := rfl
example : article41SiteProhibition true .wasteDisposalSite = true := rfl
example : article41SiteProhibition true .otherSite = false := rfl
example : article41SiteProhibition false .householdWasteCollectionStation = false := rfl
```

</details>

### [日喀则市城镇供水用水条例](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be)

索引公布日 2025-07-27，施行日 2025-07-27。

> 第三条　本条例所称城镇供水，包括城镇公共供水、自建设施供水和二次供水。
> 城镇公共供水，是指城镇供水企业以城镇公共供水设施向用户提供用水。
> 自建设施供水，是指城镇用户通过自建水源、供水管道及其附属设施向用户提供用水。
> 二次供水，是指将城镇公共供水或者自建设施供水通过储存、加压后再向用户提供用水。

[第 3 条 · 二次供水定义 · 查看 Lean 形式化](日喀则市城镇供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水定义。二次供水以城镇公共供水或自建设施供水为来源，经储存和加压后再向用户供水。 -/
inductive WaterSource where
  | publicSupply
  | selfBuiltSupply
  | other

def isSecondarySupply (source : WaterSource) (stored pressurized thenSupplied : Bool) :
    Bool :=
  (match source with
    | .publicSupply | .selfBuiltSupply => true
    | .other => false) && stored && pressurized && thenSupplied

theorem secondary_supply_requires_pressurization
    (source : WaterSource) (stored thenSupplied : Bool) :
    isSecondarySupply source stored false thenSupplied = false := by
  cases source <;> cases stored <;> rfl

example : isSecondarySupply .selfBuiltSupply true true true = true := rfl
example : isSecondarySupply .publicSupply false true true = false := rfl
```

</details>

> 第十九条　用水单位自行建设的与城市公共供水管道连接的户外管道及其附属设施，应当经城市自来水供水企业验收合格并交其统一管理后，方可使用。

[第 19 条 · 自建并接入公共供水管道的户外管道及附属设施使用条件 · 查看 Lean 形式化](日喀则市城镇供水用水条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自建并接入公共供水管道的户外管道及附属设施使用条件。适用设施须经城市自来水供水企业验收合格，并交由该企业统一管理后方可使用。 -/
def satisfiesOutdoorFacilityUseConditions
    (acceptedBySupplier transferredToSupplierForUnifiedManagement : Bool) : Bool :=
  acceptedBySupplier && transferredToSupplierForUnifiedManagement

theorem outdoor_facility_use_requires_acceptance_and_handover (accepted handedOver : Bool)
    (eligible : satisfiesOutdoorFacilityUseConditions accepted handedOver = true) :
    accepted = true ∧ handedOver = true := by
  cases accepted <;> cases handedOver <;> simp_all [satisfiesOutdoorFacilityUseConditions]

example : satisfiesOutdoorFacilityUseConditions true true = true := rfl
example : satisfiesOutdoorFacilityUseConditions true false = false := rfl
example : satisfiesOutdoorFacilityUseConditions false true = false := rfl
```

</details>

### [日喀则市城镇排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a)

索引公布日 2020-03-31，施行日 2020-05-01。

> 第三十条　公共排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
> （一）排水管网外缘两侧各三米；
> （二）排水泵站泵房边缘以外三十米；
> （三）出水口、泄水口和具有调蓄功能的人工或者天然水塘边缘以外十米；
> （四）检查井边缘以外三米。

[第 30 条 · 公共排水设施的防护区设置义务 · 查看 Lean 形式化](日喀则市城镇排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共排水设施的防护区设置义务。本条要求为公共排水设施设置防护区。此模型仅核对设置义务。 -/
def article30DesignationDuty (publicFacility designatedZone : Bool) : Bool :=
  !publicFacility || designatedZone

theorem article30_public_facilities_require_zone (designatedZone : Bool) :
    article30DesignationDuty true designatedZone = true ↔ designatedZone = true := by
  simp [article30DesignationDuty]

example : article30DesignationDuty true true = true := rfl
example : article30DesignationDuty true false = false := rfl
```

</details>

### [日喀则市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc)

索引公布日 2023-12-01，施行日 2024-01-01。

> 第二十三条　市、县（区）人民政府及有关部门应当科学规划、合理布局、规范设置、建设完善下列公共设施：
> （一）人行横道、桥梁、非机动车道、公共交通场站、交通标志标线、交通隔离设施、交通信号灯、交通监控系统等交通设施；
> （二）市政道路、过街天桥、地下通道、城市照明、停车泊位等市政设施；
> （三）盲道、缘石坡道、轮椅通道、电梯等无障碍设施；
> （四）图书馆、文化馆、博物馆、美术馆、科技馆、纪念馆、青少年宫、影剧院、体育场（馆）等公共文化体育设施；
> （五）行政区划、自然地理、住宅小区、应急避难场所、公共厕所、街道、楼宇、门牌等地名标识标示设施；
> （六）公共厕所和垃圾分类、投放、收集、中转、处理及污水处理等环境卫生设施；
> （七）宣传栏、公益广告栏及文明行为标识标志等宣传设施；（八）志愿服务站点等志愿服务设施；
> （九）其他与文明行为促进有关的公共设施。

[第 23 条 · 公共设施规划建设的行政职责 · 查看 Lean 形式化](日喀则市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施规划建设的行政职责。市、县（区）人民政府及有关部门对本条所列公共设施承担科学规划、合理布局、规范设置和建设完善职责。设施按法条类别表示。 -/
inductive Article23Facility where
  | transport | municipal | accessibility | cultureAndSports | placeSigns
  | sanitation | publicity | volunteerService | otherRelated | unrelated
  deriving DecidableEq

def article23FacilityDuty (facility : Article23Facility)
    (scientificPlanning reasonableLayout standardInstallation constructionAndImprovement : Bool) : Bool :=
  decide (facility = .unrelated) ||
    (scientificPlanning && reasonableLayout && standardInstallation && constructionAndImprovement)

theorem article23_standard_installation_required (facility : Article23Facility)
    (covered : facility ≠ .unrelated) :
    article23FacilityDuty facility true true false true = false := by
  simp [article23FacilityDuty, covered]

example : article23FacilityDuty .accessibility true true true true = true := by decide
example : article23FacilityDuty .volunteerService false true true true = false := by decide
```

</details>

> 第二十四条　机场、车站、政务大厅、医疗机构、文化体育场馆、旅游景区景点和大型商场、超市、农贸市场等公共场所，在显著位置设置文明行为提示标识和必要的辅助设施。

[第 24 条 · 公共场所的文明行为提示 · 查看 Lean 形式化](日喀则市文明行为促进条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所的文明行为提示。本条所列公共场所应在显著位置设置文明行为提示标识，且在需要时设置辅助设施。 -/
def article24PublicVenue (covered prominentSign aidsNeeded prominentAids : Bool) : Bool :=
  !covered || (prominentSign && (!aidsNeeded || prominentAids))

theorem article24_needed_aids_required (prominentSign : Bool) :
    article24PublicVenue true prominentSign true false = false := by
  cases prominentSign <;> rfl

example : article24PublicVenue true true false false = true := rfl
example : article24PublicVenue true false true true = false := rfl
```

</details>

### [日喀则市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第一条　为了加强河道采砂管理，规范采砂行为，维护河势稳定，保障涉水工程安全，保护河道生态环境，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国河道管理条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以原文所列目的识别立法目的事项。 -/
def sandPurpose (item : String) : Bool :=
  (["加强河道采砂管理", "规范采砂行为", "维护河势稳定", "保障涉水工程安全", "保护河道生态环境"] : List String).contains item

theorem sandPurposeRule  : sandPurpose "加强河道采砂管理" = true := by
  simp [sandPurpose]

example : sandPurpose "保护河道生态环境" = true := by decide
example : sandPurpose "与本条无关的事项" = false := by decide
```

</details>

> 第三条　河道砂石资源属于国家所有，禁止任何单位和个人非法侵占或者破坏河道砂石资源。

[第 3 条 · 资源权属和禁止行为 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 资源权属和禁止行为。对单位和个人，非法侵占或破坏国家所有的河道砂石资源均触发禁止。 -/
def resourceViolation (illegalOccupancy : Bool) (damage : Bool) : Bool :=
  illegalOccupancy || damage

theorem resourceViolationRule (damage : Bool) : resourceViolation true damage = true := by
  simp [resourceViolation]

example : resourceViolation false true = true := by decide
example : resourceViolation false false = false := by decide
```

</details>

> 第十三条　下列区域为禁采区：
> （一）饮用水水源保护区、水产种质资源保护区；
> （二）自然保护区、湿地保护区（公园）、风景名胜区、国家公园、地质公园以及天然林保护范围；
> （三）河道防洪工程、河道整治工程、水库枢纽、水文监测设施、水环境监测设施、涵闸以及取水、排水、水电站等工程及其附属设施的安全保护范围；
> （四）桥梁、过河电缆、管道、隧道等工程及其附属设施的安全保护范围；
> （五）河道顶冲段、险工、险段、护堤地；
> （六）依法禁止采砂的其他区域。

[第 13 条 · 禁采区 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采区。任一法定区域类别成立即为禁采区。 -/
def prohibitedArea (sourceOrGermplasm : Bool) (protectedLandscape : Bool) (waterWorksBuffer : Bool) (crossingWorksBuffer : Bool) (riskyReachOrDike : Bool) (otherByLaw : Bool) : Bool :=
  sourceOrGermplasm || protectedLandscape || waterWorksBuffer || crossingWorksBuffer || riskyReachOrDike || otherByLaw

theorem prohibitedAreaRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) (e : Bool) : prohibitedArea true a b c d e = true := by
  simp [prohibitedArea]

example : prohibitedArea false false false false true false = true := by decide
example : prohibitedArea false false false false false false = false := by decide
```

</details>

> 第十四条　下列时段为禁采期：
> （一）主汛期；
> （二）河道达到或者超过警戒水位时，水库达到或者超过汛期限制水位时；
> （三）采砂存在明显安全隐患时；
> （四）依法禁止采砂的其他时段。

[第 14 条 · 禁采期 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采期。主汛期、水位达相应阈值、明显安全隐患或者其他法定事由任一成立即禁采。 -/
def prohibitedPeriod (mainFlood : Bool) (riverAtWarning : Bool) (reservoirAtLimit : Bool) (evidentHazard : Bool) (otherByLaw : Bool) : Bool :=
  mainFlood || riverAtWarning || reservoirAtLimit || evidentHazard || otherByLaw

theorem prohibitedPeriodRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) : prohibitedPeriod true a b c d = true := by
  simp [prohibitedPeriod]

example : prohibitedPeriod false false true false false = true := by decide
example : prohibitedPeriod false false false false false = false := by decide
```

</details>

> 第三十八条　违反本条例规定，应当给予治安管理处罚的，依照《中华人民共和国治安管理处罚法》的有关规定处罚。

[第 38 条 · 处罚衔接 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚衔接。违反本条例且应受治安管理处罚时适用治安管理处罚法有关规定。 -/
def publicOrderPenalty (violates : Bool) (warrantsPublicOrderPenalty : Bool) : Bool :=
  violates && warrantsPublicOrderPenalty

theorem publicOrderPenaltyRule (warrants : Bool) : publicOrderPenalty false warrants = false := by
  simp [publicOrderPenalty]

example : publicOrderPenalty true true = true := by decide
example : publicOrderPenalty true false = false := by decide
```

</details>

> 第三十九条　违反本条例规定应当给予处罚的其他行为，按照有关法律法规的规定执行。

[第 39 条 · 其他处罚衔接 · 查看 Lean 形式化](日喀则市河道采砂管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他处罚衔接。其他违反本条例的行为依法应当处罚时，依相关法律法规处理。 -/
def otherPenalty (violates : Bool) (otherConduct : Bool) (warrantsPenalty : Bool) : Bool :=
  violates && otherConduct && warrantsPenalty

theorem otherPenaltyRule (violates : Bool) (otherConduct : Bool) : otherPenalty violates otherConduct false = false := by
  simp [otherPenalty]

example : otherPenalty true true true = true := by decide
example : otherPenalty true false true = false := by decide
```

</details>

### [日喀则市犬只管理条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31)

索引公布日 2020-03-31，施行日 2020-05-01。

> 第一条　为了加强犬只管理，规范养犬行为，维护市容环境和社会公共秩序，保障公民健康和人身安全，根据《中华人民共和国动物防疫法》等有关法律法规，结合实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以原文所列目的识别立法目的事项。 -/
def dogPurpose (item : String) : Bool :=
  (["加强犬只管理", "规范养犬行为", "维护市容环境和社会公共秩序", "保障公民健康和人身安全"] : List String).contains item

theorem dogPurposeRule  : dogPurpose "加强犬只管理" = true := by
  simp [dogPurpose]

example : dogPurpose "保障公民健康和人身安全" = true := by decide
example : dogPurpose "与本条无关的事项" = false := by decide
```

</details>

> 第二条　本市行政区域内犬只的免疫、检疫、登记、饲养、经营、收容以及相关管理活动，适用本条例。
> 军用犬、警用犬、导盲犬以及动物园、科研机构等因特定工作需要饲养的犬只，按照国家相关规定执行。

[第 2 条 · 一般适用范围 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般适用范围。市域内法列犬只及相关管理活动适用；特定工作犬按国家规定。 -/
def ordinaryDogScope (inCity : Bool) (coveredActivity : Bool) (specialWorkDog : Bool) : Bool :=
  inCity && coveredActivity && !specialWorkDog

theorem ordinaryDogScopeRule (inCity : Bool) (activity : Bool) : ordinaryDogScope inCity activity true = false := by
  simp [ordinaryDogScope]

example : ordinaryDogScope true true false = true := by decide
example : ordinaryDogScope true true true = false := by decide
```

</details>

> 第六条　市、县（区）人民政府农业农村（畜牧兽医）部门负责犬类免疫检疫、疫病防治和疫情监测，发放犬类免疫证，监督管理集中饲养场所、无害化处理场所以及犬只诊疗机构。
> 市、县(区)人民政府市场监管、农业农村（畜牧兽医）部门负责涉及犬只经营单位的依法登记和监督管理，查处违法经营行为。
> 市、县(区)人民政府卫生健康部门负责，人用狂犬病疫苗注射、犬伤处置、狂犬病人抢救、包虫病人治疗、人类狂犬病和包虫病疫情监测以及卫生宣传教育工作。
> 市、县(区)人民政府城市管理部门负责查处犬只破坏公共场所市容环境卫生的行为，对流浪犬收容场所进行日常管理，协助公安机关抓捕流浪犬。

[第 6 条 · 经营行政管理 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营行政管理。市场监管与农业农村部门对经营单位办理依法登记、监督管理并查处违法经营。 -/
def dogBusinessOversight (isMarketOrAgriculture : Bool) (dogBusiness : Bool) : Bool :=
  isMarketOrAgriculture && dogBusiness

theorem dogBusinessOversightRule (business : Bool) : dogBusinessOversight false business = false := by
  simp [dogBusinessOversight]

example : dogBusinessOversight true true = true := by decide
example : dogBusinessOversight false true = false := by decide
```

</details>

> 第七条　村(居)民委员会应当协助相关部门做好养犬登记、犬只防疫，向有关部门举报、投诉违法养犬行为，将养犬管理纳入村（居）规民约，教育引导村（居）民依法文明养犬，及时调解养犬纠纷。
> 业主委员会、物业服务企业应当将养犬管理纳入物业管理制度，劝阻、举报业主、住户中出现的违法养犬行为，协助居民委员会做好养犬管理。

[第 7 条 · 村居和物业协作 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居和物业协作。业委会、物业服务企业将养犬管理纳入物业制度，劝阻和举报违法养犬并协助居委会。 -/
def propertyDogDuties (included : Bool) (discourages : Bool) (reports : Bool) (assists : Bool) : Bool :=
  included && discourages && reports && assists

theorem propertyDogDutiesRule (a : Bool) (b : Bool) (c : Bool) : propertyDogDuties a b c false = false := by
  simp [propertyDogDuties]

example : propertyDogDuties true true true true = true := by decide
example : propertyDogDuties true true false true = false := by decide
```

</details>

> 第十六条　单位养犬应当符合下列条件:
> （一）护卫工作需要；
> （二）有犬笼、犬舍或者围墙等圈养设施以及养犬标志；
> （三）有管护人员；
> （四）有养犬管理制度；
> （五）在禁止养犬区域之外；
> （六）其他法定条件。
> 除免疫、检疫、诊疗等需要，犬只不得离开护卫场所。

[第 16 条 · 单位养犬条件 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位养犬条件。护卫需要、圈养设施和标志、管理人员、制度、非禁养区和其他法定条件均须满足。 -/
def organizationMayKeepDog (guardNeed : Bool) (enclosure : Bool) (sign : Bool) (caretaker : Bool) (policy : Bool) (outsideBan : Bool) (otherConditions : Bool) : Bool :=
  guardNeed && enclosure && sign && caretaker && policy && outsideBan && otherConditions

theorem organizationMayKeepDogRule (a : Bool) (b : Bool) (c : Bool) (d : Bool) (e : Bool) (f : Bool) : organizationMayKeepDog a b c d e false f = false := by
  simp [organizationMayKeepDog]

example : organizationMayKeepDog true true true true true true true = true := by decide
example : organizationMayKeepDog true true true true true false true = false := by decide
```

</details>

> 第十七条　对犬类狂犬病实施强制免疫，对包虫病实施强制驱虫及其检疫。
> 市、县（区）人民政府农业农村（畜牧兽医）部门应当按照合理布局、方便免疫检疫的原则，设置犬只免疫检疫服务站点，也可以委托具有资质的第三方开展免疫检疫工作，并向社会公布。
> 免疫检疫服务站点或者认定的第三方应当在其场所的显著位置悬挂农业农村（畜牧兽医）部门认定的标识。
> 犬龄满三个月或者免疫间隔期满的犬只，养犬人应当及时将犬只送至免疫检疫服务站点或者认定的第三方进行免疫，并取得农业农村（畜牧兽医）部门统一印制的免疫、驱虫证明。
> 对检疫出的携带狂犬病、包虫病犬只，免疫检疫服务站点或者认定的第三方应当立即向所在地人民政府农业农村（畜牧兽医）部门报告，由农业农村（畜牧兽医）部门处理。

[第 17 条 · 服务点公开标识 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务点公开标识。服务站点或认定的第三方应将主管部门认定的标识悬挂在场所显著位置。 -/
def serviceSignCompliance (recognizedSign prominentlyDisplayed : Bool) : Bool :=
  recognizedSign && prominentlyDisplayed

theorem recognizedServiceSignRequired (displayed : Bool) :
    serviceSignCompliance false displayed = false := by
  simp [serviceSignCompliance]

example : serviceSignCompliance true true = true := by decide
example : serviceSignCompliance true false = false := by decide
```

</details>

> 第十八条　养犬实行登记和年检制度。
> 养犬人应当向居住地公安机关申请养犬登记。
> 未经登记，任何单位和个人不得养犬。

[第 18 条 · 登记和年检 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记和年检。养犬登记向居住地公安机关申请，并实行登记和年检。 -/
def dogRegistrationCompliance (registered : Bool) (passesAnnualCheck : Bool) (registeredAtResidencePolice : Bool) : Bool :=
  registered && passesAnnualCheck && registeredAtResidencePolice

theorem dogRegistrationComplianceRule (a : Bool) (b : Bool) : dogRegistrationCompliance false a b = false := by
  simp [dogRegistrationCompliance]

example : dogRegistrationCompliance true true true = true := by decide
example : dogRegistrationCompliance false true true = false := by decide
```

</details>

> 第十九条　申请养犬登记的,应当提供下列材料:
> (一)养犬人身份证件;
> (二)犬只免疫、驱虫证明;
> (三)犬只的基本信息。

[第 19 条 · 登记材料 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记材料。申请时须提交身份证件、法定证明和犬只基本信息。 -/
def dogRegistrationComplete (identity : Bool) (certificates : Bool) (dogInfo : Bool) : Bool :=
  identity && certificates && dogInfo

theorem dogRegistrationCompleteRule (id : Bool) (certificates : Bool) : dogRegistrationComplete id certificates false = false := by
  simp [dogRegistrationComplete]

example : dogRegistrationComplete true true true = true := by decide
example : dogRegistrationComplete true false true = false := by decide
```

</details>

> 第二十三条　养犬应当遵守有关法律法规，尊重社会公德，不得损坏公共设施，不得扰乱公共秩序和破坏环境卫生，不得妨害他人正常生活，不得驱使或者放任犬只恐吓、伤害他人，做到依法、文明、科学养犬，并遵守下列规定：
> （一）犬只佩戴标识牌，损毁、丢失犬只标识牌的，及时补办；
> （二）因犬吠等影响他人正常生活的，应当采取有效措施予以处理；
> （三）不得虐待、遗弃犬只；
> （四）犬只死亡的,将犬尸及时送至无害化处理场所，不得自行掩埋或者丢弃。

[第 23 条 · 文明养犬 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明养犬。选取标牌、扰民处理与不得虐待遗弃三项义务。 -/
def civilDogKeeping (tagOrPromptReplacement : Bool) (noUnresolvedDisturbance : Bool) (abuse : Bool) (abandonment : Bool) : Bool :=
  tagOrPromptReplacement && noUnresolvedDisturbance && !abuse && !abandonment

theorem civilDogKeepingRule (a : Bool) (b : Bool) (c : Bool) : civilDogKeeping a b c true = false := by
  simp [civilDogKeeping]

example : civilDogKeeping true true false false = true := by decide
example : civilDogKeeping true true false true = false := by decide
```

</details>

> 第二十八条　养殖、销售犬只的单位或者个人,应当具备下列条件:
> （一）依法登记注册并取得营业执照;
> （二）具备冲洗、消毒和污水、污物无害化处理等设施；
> （三）销售的犬只经检疫、免疫;
> （四）法律法规规定的其他条件。

[第 28 条 · 经营主体登记 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营主体登记。养殖、销售犬只的单位和个人均须依法登记注册并取得营业执照。 -/
def registeredDogVendor (registered : Bool) (license : Bool) : Bool :=
  registered && license

theorem registeredDogVendorRule (registered : Bool) : registeredDogVendor registered false = false := by
  simp [registeredDogVendor]

example : registeredDogVendor true true = true := by decide
example : registeredDogVendor true false = false := by decide
```

</details>

> 第二十九条　开办犬只医疗机构的，应当具备下列条件:
> （一）依法登记注册并取得营业执照和动物诊疗许可证;
> （二）从业人员具有兽医执业资格证书;
> （三）相应的场所和设施;
> （四）健全的兽医卫生管理、疫情报告制度；
> （五）法律法规规定的其他条件。

[第 29 条 · 机构设立资质 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构设立资质。开办犬只医疗机构应具备登记、营业执照、动物诊疗许可证及执业人员资格。 -/
def dogClinicCredentials (registered : Bool) (businessLicense : Bool) (clinicLicense : Bool) (staffQualified : Bool) : Bool :=
  registered && businessLicense && clinicLicense && staffQualified

theorem dogClinicCredentialsRule (a : Bool) (b : Bool) (c : Bool) : dogClinicCredentials a b false c = false := by
  simp [dogClinicCredentials]

example : dogClinicCredentials true true true true = true := by decide
example : dogClinicCredentials true true false true = false := by decide
```

</details>

> 第三十条　从事经营性犬只寄养、美容、护理等活动的，应当具备下列条件:
> （一）有兽医专业技术人员；
> （二）有相应的消毒废物处理或者暂存设施设备；
> （三）有与其服务规模相适应的隔离饲养器具和犬只活动空间；
> （四）有完善的犬只防疫管理制度。
> 经营者应当采取有效措施，防止犬只扰民，影响环境卫生。

[第 30 条 · 经营服务防扰民义务 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L200)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营服务防扰民义务。经营者应有效防止犬只扰民和影响环境卫生。 -/
def dogServicePublicDuties (preventsNuisance : Bool) (protectsSanitation : Bool) : Bool :=
  preventsNuisance && protectsSanitation

theorem dogServicePublicDutiesRule (preventsNuisance : Bool) : dogServicePublicDuties preventsNuisance false = false := by
  simp [dogServicePublicDuties]

example : dogServicePublicDuties true true = true := by decide
example : dogServicePublicDuties true false = false := by decide
```

</details>

> 第三十一条　参加展览、演出的犬只, 应当取得农业农村(畜牧兽医)部门出具的检疫证明。
> 举办犬只展览、演出活动的，组织者应当在活动开始前的七个工作日内向活动所在地的农业农村(畜牧兽医)部门备案，并由农业农村(畜牧兽医)部门向同级城市管理部门通报。

[第 31 条 · 展演备案 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 展演备案。活动开始前七个工作日内向所在地农业农村部门备案。 -/
def dogShowFiling (workdaysBefore : Nat) (localAgricultureOffice : Bool) : Bool :=
  decide (1 ≤ workdaysBefore ∧ workdaysBefore ≤ 7) && localAgricultureOffice

theorem dogShowFilingRule (office : Bool) : dogShowFiling 0 office = false := by
  simp [dogShowFiling]

example : dogShowFiling 7 true = true := by decide
example : dogShowFiling 8 true = false := by decide
```

</details>

> 第三十四条　犬只收容中心的职责:
> （一）对犬只进行登记建档；
> （二）实施犬只节育、公母分栏；
> （三）定时定量喂养；
> （四）定期清扫、消毒场地；
> （五）定期检疫免疫，对携带包虫病、狂犬病等疫病的,进行隔离治疗;
> （六）对治疗无效或者自然死亡的，建立死亡档案，进行无害化处理；
> （七）其他职责。

[第 34 条 · 收容中心建档 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L234)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容中心建档。犬只收容中心须对收容犬只登记建档。 -/
def dogShelterRecordDuty (isShelterCenter : Bool) (hasAdmittedDog : Bool) : Bool :=
  isShelterCenter && hasAdmittedDog

theorem dogShelterRecordDutyRule (admission : Bool) : dogShelterRecordDuty false admission = false := by
  simp [dogShelterRecordDuty]

example : dogShelterRecordDuty true true = true := by decide
example : dogShelterRecordDuty true false = false := by decide
```

</details>

> 第三十六条　专业捕犬队捕捉流浪犬时，公安机关应当到场监督，对捕捉数量、收容等信息进行登记。

[第 36 条 · 现场监督登记 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场监督登记。专业队捕捉流浪犬时，公安机关到场监督并登记捕捉数量、收容等信息。 -/
def strayCaptureOversight (policePresent : Bool) (recordsCount : Bool) (recordsAdmission : Bool) : Bool :=
  policePresent && recordsCount && recordsAdmission

theorem strayCaptureOversightRule (a : Bool) (b : Bool) : strayCaptureOversight false a b = false := by
  simp [strayCaptureOversight]

example : strayCaptureOversight true true true = true := by decide
example : strayCaptureOversight true false true = false := by decide
```

</details>

> 第三十七条　任何单位和个人发现流浪犬，应当向公安机关或者城市管理部门报告。

[第 37 条 · 发现流浪犬报告 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L269)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现流浪犬报告。单位和个人发现流浪犬，应向公安机关或城市管理部门报告。 -/
def strayDogReport (foundStray : Bool) (reportedPolice : Bool) (reportedCityManagement : Bool) : Bool :=
  !foundStray || reportedPolice || reportedCityManagement

theorem strayDogReportRule (found : Bool) : strayDogReport found true false = true := by
  simp [strayDogReport]

example : strayDogReport true false true = true := by decide
example : strayDogReport true false false = false := by decide
```

</details>

> 第四十九条　本条例下列用语含义：
> 大型犬是指体高（身高）达到60厘米（站立时从地面到肩部最高点的距离）且体长达到100厘米（自两耳连线中点沿背线到尾根处的距离）的犬只。
> 烈性犬包括藏獒、纽波利顿犬、法国波尔多犬、阿根廷杜高犬、马士提夫犬、拳狮犬、杜宾犬、卡斯罗犬、高加索犬、纽芬兰犬、可蒙多犬、罗威纳犬、灵缇犬、德国牧羊犬、阿富汗猎犬、苏俄牧羊犬、沙皮犬、猎鹿犬、威玛猎犬、波音达猎犬、弗兰德牧羊犬、俄罗斯黑梗、比利时牧羊犬、比利时猎犬、牛头梗、美国斯塔福郡梗、比特犬、英国斗牛犬、土佐犬、秋田犬、日本狼青犬、加纳利犬、马犬、巴西非勒犬、中亚犬、大丹犬、阿拉斯加犬、雪达犬、蒙古细犬、法国狼犬、大白熊犬、川东猎犬、中国细狗、昆明犬、中华田园犬（土狗）及上述血统的杂交犬。

[第 49 条 · 大型犬定义 · 查看 Lean 形式化](日喀则市犬只管理条例.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型犬定义。体高达到60厘米且体长达到100厘米。 -/
def largeDog (heightCm : Nat) (lengthCm : Nat) : Bool :=
  decide (60 ≤ heightCm ∧ 100 ≤ lengthCm)

theorem largeDogRule (width : Nat) : largeDog 59 width = false := by
  simp [largeDog]

example : largeDog 60 100 = true := by decide
example : largeDog 60 99 = false := by decide
```

</details>

### [日喀则市租赁住房管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3)

索引公布日 2025-09-27，施行日 2025-11-01。

> 第一条　为了加强租赁住房管理，保护公众人身和财产安全，维护公共安全和社会秩序，根据《中华人民共和国治安管理处罚法》《中华人民共和国消防法》《住房租赁条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列举原文的立法目的。 -/
def rentalPurpose (item : String) : Bool :=
  (["加强租赁住房管理", "保护公众人身和财产安全", "维护公共安全和社会秩序"] : List String).contains item

theorem rentalPurposeRule  : rentalPurpose "加强租赁住房管理" = true := by
  simp [rentalPurpose]

example : rentalPurpose "保护公众人身和财产安全" = true := by decide
example : rentalPurpose "扩大酒店规模" = false := by decide
```

</details>

> 第二条　本市行政区域内用作居住或者兼用作居住的出租房屋的租赁、治安、消防的监督管理适用于本条例；旅馆业客房、廉租房、公共租赁房屋、周转房适用其他规定。

[第 2 条 · 适用范围 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。本市出租房用作或兼作住宅且不属于另有规定的类别时，纳入租赁、治安和消防监督管理范围。 -/
def rentalScope (inCity rented housing lodging subsidized turnover : Bool) : Bool :=
  inCity && rented && housing && !lodging && !subsidized && !turnover

theorem rentalScopeRule (a b c d e : Bool) : rentalScope a b c d e true = false := by
  simp [rentalScope]

example : rentalScope true true true false false false = true := by decide
example : rentalScope true true true false true false = false := by decide
```

</details>

> 第七条　业主大会、业主委员会和物业服务人应当配合住房城乡建设部门、公安机关、消防救援机构以及街道办事处、乡（镇）人民政府，与居（村）民委员会相互协作，共同做好住宅小区内租赁住房的管理工作。

[第 7 条 · 小区协同管理 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小区协同管理。业主大会、业委会和物业服务人配合所列机构并与居村委会协作开展小区租赁住房管理。 -/
def housingCooperationDuty (coveredActor residentialCommunity rentalHousing : Bool) : Bool :=
  coveredActor && residentialCommunity && rentalHousing

theorem housingCooperationDutyRule (a b : Bool) : housingCooperationDuty a b false = false := by
  simp [housingCooperationDuty]

example : housingCooperationDuty true true true = true := by decide
example : housingCooperationDuty true false true = false := by decide
```

</details>

> 第十一条　出租人应当遵守下列租赁和治安管理规定：
> （一）向承租人出示身份证明材料、拟出租住房的不动产权属证书或者其他证明其具有合法出租权利的材料，并配合承租人依法查询、核实拟出租住房有关信息；
> （二）核验承租人身份证明材料，不得将住房出租给拒绝出示身份证明材料的单位或者个人；
> （三）与公安机关签订治安责任保证书；
> （四）督促承租人按规定及时申报流动人口居住登记；
> （五）告知承租人遵守居民公约或者村规民约、物业管理规约，安全、合理使用房屋及其设施设备等安全事项；
> （六）按规定如实登记并报送承租人及实际居住人信息，发现违法犯罪活动及时向公安机关报告；
> （七）法律、法规规定的其他规定。

[第 11 条 · 出租人核验义务 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出租人核验义务。拟承租人拒绝出示身份证明材料时禁止出租。 -/
def banRentingToRefusingApplicant (residentialRental refusesIdentity : Bool) : Bool :=
  residentialRental && refusesIdentity

theorem banRentingToRefusingApplicantRule  : banRentingToRefusingApplicant true true = true := by
  simp [banRentingToRefusingApplicant]

example : banRentingToRefusingApplicant true true = true := by decide
example : banRentingToRefusingApplicant true false = false := by decide
```

</details>

> 第十三条　承租人应当遵守下列租赁和治安管理规定：
> （一）向出租人如实告知租房用途，出示承租人、实际居住人身份证明材料；
> （二）按照规定向公安机关申报流动人口居住登记；
> （三）不得留宿无合法有效身份证明的人员；
> （四）安全、合理使用租赁住房，不得损坏、擅自拆除、停用消防设施或者改动租赁住房承重结构，不得私拉乱接水、电、燃气管线；
> （五）未经出租人同意，不得擅自改变租赁住房用途、拆改室内设施或者改动租赁住房其他结构；
> （六）遵守居民公约或者村规民约、物业管理规约，不得任意弃置垃圾、超标准排放污染物或者产生噪声、违反规定饲养动物、违章搭建、侵占公共通道、高空抛物或者实施其他损害他人合法权益的行为；
> （七）不得利用租赁住房实施违法犯罪活动；
> （八）法律、法规规定的其他规定。

[第 13 条 · 承租人义务 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承租人义务。擅自改变租赁用途、拆改室内设施或者改动其他结构，均须受出租人同意这一前提约束。 -/
def unauthorizedRentalChange (landlordConsent purposeChange fixtureChange structureChange : Bool) : Bool :=
  !landlordConsent && (purposeChange || fixtureChange || structureChange)

theorem unauthorizedRentalChangeRule (a b c : Bool) : unauthorizedRentalChange true a b c = false := by
  simp [unauthorizedRentalChange]

example : unauthorizedRentalChange false false true false = true := by decide
example : unauthorizedRentalChange true true false false = false := by decide
```

</details>

> 第十四条　出租人、承租人应当以书面形式约定双方消防安全责任。
> 未以书面形式约定或者约定不明确的，出租人对共用的疏散通道、安全出口、建筑消防设施等负责统一管理，承租人对租赁住房的消防安全负责。

[第 14 条 · 消防责任分配 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防责任分配。缺少明确书面约定时，按法定规则由出租人统一管理共用设施并由承租人负责租赁住房消防安全。 -/
def statutoryFireResponsibility (written clear : Bool) : Bool :=
  !(written && clear)

theorem statutoryFireResponsibilityRule (clear : Bool) : statutoryFireResponsibility false clear = true := by
  simp [statutoryFireResponsibility]

example : statutoryFireResponsibility true false = true := by decide
example : statutoryFireResponsibility true true = false := by decide
```

</details>

> 第十八条　违反本条例规定，住房城乡建设、公安、消防救援等部门在租赁住房监督管理工作中滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和直接责任人员依法给予处分。

[第 18 条 · 监管责任处分 · 查看 Lean 形式化](日喀则市租赁住房管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管责任处分。租赁住房监管中的滥用职权、玩忽职守或徇私舞弊触发依法处分责任人员。 -/
def rentalOversightDiscipline (responsiblePerson abuse neglect favoritism : Bool) : Bool :=
  responsiblePerson && (abuse || neglect || favoritism)

theorem rentalOversightDisciplineRule (a b c : Bool) : rentalOversightDiscipline false a b c = false := by
  simp [rentalOversightDiscipline]

example : rentalOversightDiscipline true false true false = true := by decide
example : rentalOversightDiscipline false true true true = false := by decide
```

</details>

### [日喀则市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e)

索引公布日 2020-11-30，施行日 2021-01-01。

> 第四条　本市非物质文化遗产保护、保存和管理工作实行保护为主、抢救第一、合理利用、传承发展的方针，坚持政府主导、分级负责、规范认定、社会参与的原则。

[第 4 条 · 非物质文化遗产保护、保存和管理的工作原则 · 查看 Lean 形式化](日喀则市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产保护、保存和管理的工作原则。按本条判断工作安排是否兼顾政府主导、分级负责、规范认定和社会参与。 -/
def satisfiesHeritageWorkPrinciples
    (governmentLed tieredResponsibility standardizedRecognition publicParticipation : Prop) :
    Prop :=
  governmentLed ∧ tieredResponsibility ∧ standardizedRecognition ∧ publicParticipation

theorem work_principles_require_public_participation (g t r p : Prop)
    (compliant : satisfiesHeritageWorkPrinciples g t r p) : p :=
  compliant.2.2.2

example : satisfiesHeritageWorkPrinciples True True True True := by
  unfold satisfiesHeritageWorkPrinciples
  decide

example : ¬ satisfiesHeritageWorkPrinciples True True True False := by
  unfold satisfiesHeritageWorkPrinciples
  decide
```

</details>

> 第三十七条　本条例用语含义：
> 本条例所称非物质文化遗产的传统工艺，是指具有历史传承和民族或地域特色、与日常生活联系紧密、主要使用手工劳动的制作工艺及相关产品，是创造性的手工劳动和因材施艺的个性化制作，具有工业化生产不能替代的特性，包括传统技艺、传统美术、医药炮制及民俗类中包含的传统服饰制作技艺等项目。

[第 37 条 · 非物质文化遗产传统工艺的共同特征 · 查看 Lean 形式化](日喀则市非物质文化遗产条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非物质文化遗产传统工艺的共同特征。归纳传统工艺认定中的历史传承、民族或地域特色、日常生活联系、手工劳动和工业生产不可替代性。 -/
def hasTraditionalCraftCharacteristics
    (historicallyTransmitted ethnic regional dailyLife mainlyHandmade
      creativeAndMaterialSpecific irreplaceableByIndustry : Prop) : Prop :=
  historicallyTransmitted ∧ (ethnic ∨ regional) ∧ dailyLife ∧ mainlyHandmade ∧
    creativeAndMaterialSpecific ∧ irreplaceableByIndustry

theorem regional_character_satisfies_character_requirement (h e r d m c i : Prop)
    (history : h) (region : r) (daily : d) (manual : m) (creative : c)
    (irreplaceable : i) : hasTraditionalCraftCharacteristics h e r d m c i :=
  ⟨history, Or.inr region, daily, manual, creative, irreplaceable⟩

example : hasTraditionalCraftCharacteristics True False True True True True True := by
  unfold hasTraditionalCraftCharacteristics
  decide

example : ¬ hasTraditionalCraftCharacteristics True False False True True True True := by
  unfold hasTraditionalCraftCharacteristics
  decide
```

</details>

### [日喀则市城市公园管理若干规定](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987)

索引公布日 2025-11-30。

> 第十六条　本规定自2026年1月1日起施行。

[第 16 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [日喀则市“门前三包”责任制管理条例](原文/日喀则市“门前三包”责任制管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e3dff392da5) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](日喀则市“门前三包”责任制管理条例.lean#L11) · [第 3 条 · 决定审批主体](条文补录2201.lean#L12) · [4](日喀则市“门前三包”责任制管理条例.lean#L25) · [第 5 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [6](日喀则市“门前三包”责任制管理条例.lean#L39) · [7](日喀则市“门前三包”责任制管理条例.lean#L57) · [第 8 条 · 义务](行为规范001.lean#L37) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [10](日喀则市“门前三包”责任制管理条例.lean#L74) · [第 11 条 · 数量上限](条文补录101.lean#L13) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 办理场合与履行记录](条文补录10701.lean#L30) · [15](日喀则市“门前三包”责任制管理条例.lean#L93) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 17 条 · 罚款区间](条文补录001.lean#L14) · [第 18 条 · 罚款区间](条文补录001.lean#L27) · [第 19 条 · 罚款区间](条文补录001.lean#L40) · [第 20 条 · 罚款区间](条文补录001.lean#L53) · [第 21 条 · 罚款区间](数值规则.lean#L11) · [22](日喀则市“门前三包”责任制管理条例.lean#L107) · [23](日喀则市“门前三包”责任制管理条例.lean#L122) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 25 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 26 条 · 何时开始施行](条文补录001.lean#L66) |
| [日喀则市人民代表大会常务委员会执法检查办法](原文/日喀则市人民代表大会常务委员会执法检查办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb) | 32 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [3](日喀则市人民代表大会常务委员会执法检查办法.lean#L11) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 6 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 11 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 可选申请及提议](条文补录3101.lean#L12) · [第 16 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 17 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L14) · [第 21 条 · 指定事件之后的办理记录](条文补录13601.lean#L10) · [第 22 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 23 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 25 条 · 报告报送要求](条文补录2401.lean#L11) · [第 26 条 · 条件许可行为](条文补录901.lean#L25) · [第 27 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 28 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 29 条 · 义务](行为规范001.lean#L12) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 31 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 32 条 · 何时开始施行](条文补录14201.lean#L14) |
| [日喀则市人民代表大会常务委员会议事规则](原文/日喀则市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 6 条 · 决定审批主体](条文补录2201.lean#L38) · [第 7 条 · 过半数](条文补录101.lean#L27) · [第 8 条 · 会议公开和议程暂缓条件](条文补录11401.lean#L11) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 可选决策程序](条文补录3101.lean#L40) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 15 条 · 制定编制主体](条文补录2201.lean#L64) · [第 16 条 · 办理程度核对](条文补录2501.lean#L13) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 18 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [20](日喀则市人民代表大会常务委员会议事规则.lean#L11) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 条件义务](条文补录401.lean#L15) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 24 条 · 可选委托记录](条文补录9901.lean#L12) · [第 25 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 26 条 · 及时办理](条文补录1201.lean#L26) · [第 27 条 · 条件许可行为](条文补录901.lean#L38) · [第 28 条 · 事项发生阶段核对](条文补录7001.lean#L71) · [第 29 条 · 条件许可行为](条文补录901.lean#L51) · [第 30 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 31 条 · 条件义务](条文补录401.lean#L28) · [第 32 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 33 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 34 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L19) · [第 36 条 · 可选决策程序](条文补录3101.lean#L82) · [第 37 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 38 条 · 过半数](条文补录101.lean#L44) · [第 39 条 · 可选行为记录](条文补录9901.lean#L31) · [40](日喀则市人民代表大会常务委员会议事规则.lean#L25) · [第 41 条 · 决定审批主体](条文补录2201.lean#L77) · [第 42 条 · 办理管理主体](条文补录2201.lean#L90) · [第 43 条 · 办理管理主体](条文补录2201.lean#L103) · [第 44 条 · 并列行为核对](条文补录2301.lean#L26) · [第 45 条 · 决定审批主体](条文补录2201.lean#L116) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [日喀则市人民代表大会议事规则](原文/日喀则市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 4 条 · 比例下限](条文补录101.lean#L58) · [第 5 条 · 义务](行为规范001.lean#L26) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 7 条 · 清单义务适用](条文补录2001.lean#L13) · [第 8 条 · 可选行为记录](条文补录9901.lean#L50) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 10 条 · 可选行为记录](条文补录9901.lean#L69) · [第 11 条 · 过半数](条文补录101.lean#L74) · [第 12 条 · 过半数](条文补录101.lean#L92) · [第 13 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 14 条 · 职责清单中适用项目的记录](条文补录12801.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 可选行为记录](条文补录9901.lean#L88) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 19 条 · 决定审批主体](条文补录2201.lean#L129) · [第 20 条 · 办理程度核对](条文补录2501.lean#L26) · [第 21 条 · 过半数](条文补录101.lean#L115) · [第 22 条 · 条件义务](条文补录401.lean#L41) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [24](日喀则市人民代表大会议事规则.lean#L11) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 26 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 28 条 · 及时办理](条文补录1201.lean#L39) · [第 29 条 · 决定审批主体](条文补录2201.lean#L142) · [第 30 条 · 数量下限](条文补录101.lean#L129) · [第 31 条 · 主体许可行为](条文补录901.lean#L64) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 34 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 35 条 · 数量上限](条文补录101.lean#L141) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 37 条 · 阶段义务](条文补录501.lean#L28) · [第 38 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 39 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 如实提供](条文补录1201.lean#L52) · [第 42 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 44 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 45 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 46 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 47 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 49 条 · 明示记载内容核对](条文补录3001.lean#L51) · [第 50 条 · 分句条件义务](条文补录601.lean#L14) · [第 51 条 · 主体许可行为](条文补录901.lean#L77) · [第 52 条 · 主体许可行为](条文补录901.lean#L90) · [第 53 条 · 条件义务](条文补录401.lean#L54) · [第 54 条 · 义务](行为规范001.lean#L30) · [第 55 条 · 代表发言表决范围](条文补录18601.lean#L9) · [第 56 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 57 条 · 必经手续要求](条文补录3501.lean#L13) · [第 58 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 59 条 · 过半数](条文补录101.lean#L155) · [第 60 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 61 条 · 及时办理](条文补录1201.lean#L65) · [第 62 条 · 何时开始施行](条文补录14201.lean#L31) |
| [日喀则市城乡规划条例](原文/日喀则市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168400f23f30a3e) | 65 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 各级职责](条文补录701.lean#L14) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 10 条 · 并列义务](条文补录401.lean#L67) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 15 条 · 规划方案核对](条文补录1401.lean#L39) · [16](日喀则市城乡规划条例.lean#L11) · [第 17 条 · 主体许可行为](条文补录901.lean#L103) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 19 条 · 数量下限](条文补录101.lean#L169) · [第 20 条 · 规划方案核对](条文补录1401.lean#L52) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 23 条 · 任一情形](条文补录001.lean#L79) · [第 24 条 · 工作日数余量](条文补录001.lean#L95) · [第 25 条 · 工作日数余量](条文补录001.lean#L112) · [第 26 条 · 工作日数余量](条文补录001.lean#L128) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 28 条 · 工作日数余量](条文补录001.lean#L146) · [第 29 条 · 阶段禁止](条文补录501.lean#L67) · [第 30 条 · 条件义务](条文补录401.lean#L80) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 32 条 · 工作日数余量](条文补录001.lean#L162) · [第 33 条 · 数量上限](条文补录101.lean#L182) · [第 34 条 · 工作日数余量](条文补录001.lean#L179) · [第 35 条 · 工作日数余量](条文补录001.lean#L192) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 37 条 · 工作日数余量](条文补录001.lean#L206) · [第 38 条 · 数量上限](条文补录101.lean#L193) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L44) · [第 41 条 · 阶段义务](条文补录501.lean#L80) · [第 42 条 · 工作日数余量](条文补录001.lean#L220) · [第 43 条 · 条件义务](条文补录401.lean#L93) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 45 条 · 分句条件义务](条文补录601.lean#L27) · [第 46 条 · 义务](行为规范001.lean#L48) · [第 47 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 48 条 · 开展活动](条文补录1701.lean#L12) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 50 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 52 条 · 责令事项核对](条文补录2601.lean#L12) · [第 53 条 · 任一情形](条文补录001.lean#L236) · [第 54 条 · 任一情形](条文补录001.lean#L255) · [第 55 条 · 条件许可行为](条文补录901.lean#L116) · [第 56 条 · 罚款区间](条文补录001.lean#L272) · [第 57 条 · 罚款区间](条文补录001.lean#L286) · [第 58 条 · 责令事项核对](条文补录2601.lean#L26) · [第 59 条 · 任一情形](条文补录001.lean#L299) · [第 60 条 · 罚款区间](条文补录001.lean#L315) · [第 61 条 · 期限余量](数值规则.lean#L24) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 63 条 · 另有规定转致核对](条文补录3301.lean#L26) · [64](日喀则市城乡规划条例.lean#L35) · [第 65 条 · 何时开始施行](条文补录001.lean#L328) |
| [日喀则市城市管理条例](原文/日喀则市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8) | 63 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L119) · [第 5 条 · 机构身份与职责记录](条文补录14802.lean#L10) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 普遍义务](条文补录701.lean#L27) · [第 8 条 · 及时办理](条文补录1201.lean#L78) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 10 条 · 分项义务](条文补录301.lean#L77) · [第 11 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 12 条 · 条件禁止](条文补录401.lean#L132) · [第 13 条 · 标准规范核对](条文补录1401.lean#L65) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 15 条 · 条件义务](条文补录401.lean#L145) · [第 16 条 · 分项义务](条文补录301.lean#L95) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 18 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 20 条 · 禁止行为](条文补录001.lean#L362) · [第 21 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L113) · [第 23 条 · 协调关系核对](条文补录2701.lean#L38) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 25 条 · 禁止](行为规范001.lean#L62) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 分项义务](条文补录301.lean#L132) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 29 条 · 分句条件义务](条文补录601.lean#L79) · [第 30 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 31 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 32 条 · 明示途径核对](条文补录2701.lean#L51) · [第 33 条 · 加强工作](条文补录1701.lean#L38) · [第 34 条 · 分项义务](条文补录301.lean#L153) · [第 35 条 · 禁止行为](条文补录001.lean#L382) · [第 36 条 · 义务](行为规范001.lean#L66) · [第 37 条 · 普遍义务](条文补录701.lean#L40) · [第 38 条 · 义务](行为规范001.lean#L70) · [第 39 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 40 条 · 义务](行为规范001.lean#L74) · [41](日喀则市城市管理条例.lean#L11) · [第 42 条 · 分项禁止](条文补录301.lean#L173) · [第 43 条 · 标准规范核对](条文补录1401.lean#L78) · [第 44 条 · 义务](行为规范001.lean#L78) · [第 45 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 46 条 · 禁止行为](条文补录001.lean#L400) · [第 47 条 · 分句条件义务](条文补录601.lean#L92) · [第 48 条 · 义务](行为规范001.lean#L82) · [第 49 条 · 期限余量](数值规则.lean#L37) · [第 50 条 · 义务](行为规范001.lean#L86) · [第 51 条 · 条件许可行为](条文补录901.lean#L129) · [第 52 条 · 罚款区间](条文补录001.lean#L418) · [第 53 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 54 条 · 罚款区间](条文补录001.lean#L431) · [第 55 条 · 罚款区间](条文补录001.lean#L447) · [第 56 条 · 罚款上限](条文补录101.lean#L208) · [第 57 条 · 罚款区间](条文补录001.lean#L460) · [第 58 条 · 罚款区间](条文补录001.lean#L473) · [第 59 条 · 罚款区间](条文补录001.lean#L487) · [第 60 条 · 罚款区间](条文补录001.lean#L500) · [第 61 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 62 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 63 条 · 何时开始施行](条文补录14201.lean#L48) |
| [日喀则市城镇供水用水条例](原文/日喀则市城镇供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](日喀则市城镇供水用水条例.lean#L11) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 开展活动](条文补录1701.lean#L51) · [第 8 条 · 明确事项核对](条文补录3001.lean#L77) · [第 9 条 · 标准规范核对](条文补录1401.lean#L91) · [第 10 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 11 条 · 阶段义务](条文补录501.lean#L93) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 14 条 · 阶段义务](条文补录501.lean#L106) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L93) · [第 17 条 · 禁止行为](条文补录001.lean#L515) · [第 18 条 · 并列义务](条文补录401.lean#L171) · [19](日喀则市城镇供水用水条例.lean#L38) · [第 20 条 · 阶段义务](条文补录501.lean#L119) · [第 21 条 · 义务](行为规范001.lean#L97) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 全部条件](条文补录001.lean#L533) · [第 24 条 · 提前量](条文补录101.lean#L219) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 26 条 · 制定文件](条文补录1601.lean#L25) · [第 27 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 28 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 29 条 · 签署事项核对](条文补录3001.lean#L90) · [第 30 条 · 分句条件义务](条文补录601.lean#L118) · [第 31 条 · 义务](行为规范001.lean#L101) · [第 32 条 · 条件许可行为](条文补录901.lean#L142) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 34 条 · 禁止行为](条文补录001.lean#L552) · [第 35 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 37 条 · 何时开始施行](条文补录14201.lean#L62) |
| [日喀则市城镇排水与污水处理条例](原文/日喀则市城镇排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L191) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 会同职责核对](条文补录2801.lean#L26) · [第 10 条 · 条件义务](条文补录401.lean#L184) · [第 11 条 · 并列义务](条文补录401.lean#L197) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 13 条 · 阶段义务](条文补录501.lean#L132) · [第 14 条 · 事项发生阶段核对](条文补录7001.lean#L101) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 日数余量](条文补录001.lean#L572) · [第 17 条 · 期限余量](数值规则.lean#L53) · [第 18 条 · 条件义务](条文补录401.lean#L210) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 20 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 21 条 · 并列三项任务](条文补录1101.lean#L13) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 23 条 · 鼓励职责核对](条文补录2801.lean#L39) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 25 条 · 义务](行为规范001.lean#L108) · [第 26 条 · 义务](行为规范001.lean#L112) · [第 27 条 · 并列义务](条文补录401.lean#L223) · [第 28 条 · 及时办理](条文补录1201.lean#L104) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [30](日喀则市城镇排水与污水处理条例.lean#L11) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 34 条 · 罚款区间](条文补录001.lean#L592) · [第 35 条 · 另有规定转致核对](条文补录3301.lean#L82) · [第 36 条 · 何时开始施行](条文补录001.lean#L611) |
| [日喀则市文明行为促进条例](原文/日喀则市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84fd930d31fc) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L209) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 分项义务](条文补录301.lean#L225) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 办理程度核对](条文补录2501.lean#L52) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 10 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L119) · [第 12 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 18 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 20 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L123) · [第 22 条 · 义务](行为规范001.lean#L127) · [23](日喀则市文明行为促进条例.lean#L11) · [24](日喀则市文明行为促进条例.lean#L42) · [第 25 条 · 义务](行为规范001.lean#L131) · [第 26 条 · 普遍禁止](条文补录701.lean#L79) · [第 27 条 · 处罚转致核对](条文补录3301.lean#L96) · [第 28 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 29 条 · 何时开始施行](条文补录001.lean#L624) |
| [日喀则市河道采砂管理条例](原文/日喀则市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78) | 40 | [1](日喀则市河道采砂管理条例.lean#L11) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [3](日喀则市河道采砂管理条例.lean#L25) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 9 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L236) · [第 11 条 · 数量上限](条文补录101.lean#L238) · [第 12 条 · 分项义务](条文补录301.lean#L247) · [13](日喀则市河道采砂管理条例.lean#L39) · [14](日喀则市河道采砂管理条例.lean#L59) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 17 条 · 分项义务](条文补录301.lean#L271) · [第 18 条 · 条件禁止](条文补录401.lean#L249) · [第 19 条 · 报告报送要求](条文补录2401.lean#L24) · [第 20 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 21 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 数量上限](条文补录101.lean#L250) · [第 24 条 · 禁止](行为规范001.lean#L138) · [第 25 条 · 立即办理](条文补录1201.lean#L117) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 组织实施主体](条文补录2201.lean#L155) · [第 28 条 · 清单义务适用](条文补录2001.lean#L27) · [第 29 条 · 普遍禁止](条文补录701.lean#L105) · [第 30 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 31 条 · 会同办理](条文补录1201.lean#L130) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 33 条 · 任一情形](条文补录001.lean#L637) · [第 34 条 · 倍数罚款](条文补录101.lean#L261) · [第 35 条 · 条件义务](条文补录401.lean#L262) · [第 36 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 37 条 · 罚款区间](数值规则.lean#L66) · [38](日喀则市河道采砂管理条例.lean#L77) · [39](日喀则市河道采砂管理条例.lean#L91) · [第 40 条 · 何时开始施行](条文补录001.lean#L655) |
| [日喀则市犬只管理条例](原文/日喀则市犬只管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31) | 50 | [1](日喀则市犬只管理条例.lean#L11) · [2](日喀则市犬只管理条例.lean#L25) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](日喀则市犬只管理条例.lean#L40) · [7](日喀则市犬只管理条例.lean#L57) · [第 8 条 · 义务](行为规范001.lean#L160) · [第 9 条 · 义务](行为规范001.lean#L164) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 11 条 · 义务](行为规范001.lean#L168) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 可选办理方式](条文补录3101.lean#L110) · [第 14 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L165) · [16](日喀则市犬只管理条例.lean#L72) · [17](日喀则市犬只管理条例.lean#L93) · [18](日喀则市犬只管理条例.lean#L112) · [19](日喀则市犬只管理条例.lean#L128) · [第 20 条 · 分项义务](条文补录301.lean#L385) · [第 21 条 · 期限余量](数值规则.lean#L79) · [第 22 条 · 条件义务](条文补录401.lean#L301) · [23](日喀则市犬只管理条例.lean#L145) · [第 24 条 · 数量上限](条文补录101.lean#L290) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 27 条 · 条件义务](条文补录401.lean#L314) · [28](日喀则市犬只管理条例.lean#L163) · [29](日喀则市犬只管理条例.lean#L181) · [30](日喀则市犬只管理条例.lean#L200) · [31](日喀则市犬只管理条例.lean#L219) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 33 条 · 层级履行核对](条文补录4701.lean#L73) · [34](日喀则市犬只管理条例.lean#L234) · [第 35 条 · 分项义务](条文补录301.lean#L406) · [36](日喀则市犬只管理条例.lean#L255) · [37](日喀则市犬只管理条例.lean#L269) · [第 38 条 · 条件义务](条文补录401.lean#L327) · [第 39 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 40 条 · 可选行为记录](条文补录9901.lean#L107) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 42 条 · 罚款区间](条文补录001.lean#L681) · [第 43 条 · 罚款区间](条文补录001.lean#L694) · [第 44 条 · 罚款区间](条文补录001.lean#L709) · [第 45 条 · 罚款区间](条文补录001.lean#L724) · [第 46 条 · 罚款区间](条文补录001.lean#L737) · [第 47 条 · 罚款区间](条文补录001.lean#L750) · [第 48 条 · 另有规定转致核对](条文补录3301.lean#L124) · [49](日喀则市犬只管理条例.lean#L283) · [第 50 条 · 何时开始施行](条文补录001.lean#L764) |
| [日喀则市租赁住房管理条例](原文/日喀则市租赁住房管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0ffa6cb523f3) | 20 | [1](日喀则市租赁住房管理条例.lean#L11) · [2](日喀则市租赁住房管理条例.lean#L25) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 并列两项任务](条文补录1101.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [7](日喀则市租赁住房管理条例.lean#L39) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 9 条 · 任一情形](条文补录001.lean#L777) · [第 10 条 · 条件许可行为](条文补录901.lean#L168) · [11](日喀则市租赁住房管理条例.lean#L53) · [第 12 条 · 数量下限](条文补录101.lean#L308) · [13](日喀则市租赁住房管理条例.lean#L74) · [14](日喀则市租赁住房管理条例.lean#L96) · [第 15 条 · 禁止行为](条文补录001.lean#L794) · [第 16 条 · 分句条件义务](条文补录601.lean#L144) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L157) · [18](日喀则市租赁住房管理条例.lean#L111) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L138) · [第 20 条 · 何时开始施行](条文补录001.lean#L813) |
| [日喀则市非物质文化遗产条例](原文/日喀则市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [4](日喀则市非物质文化遗产条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 并列义务](条文补录401.lean#L340) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 10 条 · 期限余量](数值规则.lean#L93) · [第 11 条 · 条件义务](条文补录401.lean#L353) · [第 12 条 · 日数余量](条文补录001.lean#L839) · [第 13 条 · 分项义务](条文补录301.lean#L428) · [第 14 条 · 条件义务](条文补录401.lean#L366) · [第 15 条 · 并列义务](条文补录401.lean#L379) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 17 条 · 可选办理方式](条文补录3101.lean#L124) · [第 18 条 · 并列义务](条文补录401.lean#L392) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 20 条 · 可选手段及所属事项核对](条文补录9001.lean#L26) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 22 条 · 层级履行核对](条文补录4701.lean#L88) · [第 23 条 · 分项义务](条文补录301.lean#L448) · [第 24 条 · 全部条件](条文补录001.lean#L859) · [第 25 条 · 分项义务](条文补录301.lean#L468) · [第 26 条 · 并列两项任务](条文补录1101.lean#L117) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 30 条 · 分句条件义务](条文补录601.lean#L170) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 32 条 · 责令事项核对](条文补录2601.lean#L54) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 另有规定转致核对](条文补录3301.lean#L152) · [37](日喀则市非物质文化遗产条例.lean#L33) · [第 38 条 · 何时开始施行](条文补录001.lean#L876) |
| [日喀则市城市公园管理若干规定](原文/日喀则市城市公园管理若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 层级权限核对](条文补录4701.lean#L13) · [第 7 条 · 明确事项核对](条文补录3001.lean#L64) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 10 条 · 分项义务](条文补录301.lean#L36) · [第 11 条 · 分项义务](条文补录301.lean#L56) · [第 12 条 · 禁止行为](条文补录001.lean#L341) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L55) · [第 15 条 · 处罚转致核对](条文补录3301.lean#L40) · [16](施行日期.lean#L1) |
| [日喀则市物业管理条例](原文/日喀则市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 并列原则核对](条文补录1401.lean#L117) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 7 条 · 分项义务](条文补录301.lean#L296) · [第 8 条 · 分项义务](条文补录301.lean#L319) · [第 9 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 10 条 · 分项义务](条文补录301.lean#L340) · [第 11 条 · 按项核对择一事由](条文补录9301.lean#L114) · [第 12 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 15 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 16 条 · 按项核对可选方式](条文补录9301.lean#L148) · [第 17 条 · 规定要求核对](条文补录1401.lean#L130) · [第 18 条 · 办理场合下的义务记录](条文补录12301.lean#L13) · [第 19 条 · 标准规范核对](条文补录1401.lean#L143) · [第 20 条 · 主体许可行为](条文补录901.lean#L155) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L145) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 25 条 · 条件义务](条文补录401.lean#L275) · [第 26 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 28 条 · 义务](行为规范001.lean#L149) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 30 条 · 提前量](条文补录101.lean#L275) · [第 31 条 · 条件义务](条文补录401.lean#L288) · [第 32 条 · 分项禁止](条文补录301.lean#L360) · [第 33 条 · 加强工作](条文补录1701.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L153) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 38 条 · 及时办理](条文补录1201.lean#L143) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 40 条 · 责令事项核对](条文补录2601.lean#L40) · [第 41 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 42 条 · 处罚转致核对](条文补录3301.lean#L110) · [第 43 条 · 何时开始施行](条文补录001.lean#L668) |
| [日喀则市雅鲁藏布江保护条例](原文/日喀则市雅鲁藏布江保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 鼓励事项](条文补录1501.lean#L54) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 并列依据核对](条文补录2301.lean#L40) · [第 9 条 · 阶段义务](条文补录501.lean#L145) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 明示途径核对](条文补录2701.lean#L64) · [第 12 条 · 规划方案核对](条文补录1401.lean#L156) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L175) · [第 15 条 · 加强工作](条文补录1701.lean#L90) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 17 条 · 组织活动](条文补录1701.lean#L103) · [第 18 条 · 办理程度核对](条文补录2501.lean#L78) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 办理程度核对](条文补录2501.lean#L91) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 加强工作](条文补录1701.lean#L116) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 明示途径核对](条文补录2701.lean#L77) · [第 26 条 · 加强工作](条文补录1701.lean#L129) · [第 27 条 · 明示途径核对](条文补录2701.lean#L90) · [第 28 条 · 制定文件](条文补录1601.lean#L103) · [第 29 条 · 开展活动](条文补录1701.lean#L142) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 31 条 · 并列三项任务](条文补录1101.lean#L65) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 33 条 · 并列三项任务](条文补录1101.lean#L78) · [第 34 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 35 条 · 同句分段核对义务与禁止](条文补录14803.lean#L12) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 37 条 · 办理程度核对](条文补录2501.lean#L104) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 39 条 · 并列行为核对](条文补录2301.lean#L54) · [第 40 条 · 并列三项任务](条文补录1101.lean#L91) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 42 条 · 并列三项任务](条文补录1101.lean#L104) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 45 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 46 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 47 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 48 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 49 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 50 条 · 法律法规转致](条文补录1001.lean#L65) · [第 51 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 52 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 53 条 · 何时开始施行](条文补录001.lean#L826) |

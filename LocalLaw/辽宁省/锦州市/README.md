# 锦州市地方性法规

[返回辽宁省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 324 / 324 个可计条号，其中 312 条涉及具体规则，另有 12 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [锦州市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7)

索引公布日 2024-04-17，施行日 2024-06-01。

> 第二十六条　常务委员会决定提请市人民代表大会会议审议的地方性法规案，一般在会议举行的一个月前将法规草案及有关资料发给代表，并可以适时组织代表研读讨论，征求代表的意见。

[第 26 条 · 一般程序下向代表分发资料的期限 · 查看 Lean 形式化](锦州市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般程序下向代表分发资料的期限。常委会决定提请市人大会议审议的地方性法规案，一般提前一个月向代表分发草案及有关资料。 -/
def meetsOrdinaryDistributionRule
    (submittedToCongress draftSent materialsSent oneMonthInAdvance : Bool) : Bool :=
  submittedToCongress && draftSent && materialsSent && oneMonthInAdvance

theorem ordinaryDistributionRequiresDraftAndMaterials
    (submitted draft materials timely : Bool)
    (compliant : meetsOrdinaryDistributionRule submitted draft materials timely = true) :
    (draft && materials) = true := by
  cases submitted <;> cases draft <;> cases materials <;> cases timely <;>
    simp_all [meetsOrdinaryDistributionRule]

example : meetsOrdinaryDistributionRule true true true true = true := by decide
example : meetsOrdinaryDistributionRule true true false true = false := by decide
```

</details>

> 第六十七条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该法规，可以按照法定的程序重新提出，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 67 条 · 未获通过的法规案依法重新提出 · 查看 Lean 形式化](锦州市人民代表大会及其常务委员会立法条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过的法规案依法重新提出。法规案交付全体会议表决未获通过，且提案人认为必须制定的，可以依照法定程序重新提出。 -/
def mayReintroduce (failedPlenaryVote necessary statutoryProcedure : Bool) : Bool :=
  failedPlenaryVote && necessary && statutoryProcedure

theorem failedProposalMayBeReintroduced :
    mayReintroduce true true true = true := by decide

example : mayReintroduce true true true = true := by decide
example : mayReintroduce true true false = false := by decide
```

</details>

### [锦州市城市公园管理条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9)

索引公布日 2020-12-09，施行日 2021-02-01。

> 第十六条　公园管理单位应当在公园内划定休憩、健身、娱乐等区域，在公园开展广场舞、乐器演奏、播放歌曲、唱歌、体育健身等文体活动，应当在规定的区域和时段进行，所产生的噪声不得干扰他人正常生活。

[第 16 条 · 园内文体活动的区域、时段和噪声条件 · 查看 Lean 形式化](锦州市城市公园管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 园内文体活动的区域、时段和噪声条件。园内文体活动应在规定区域和时段进行，产生的噪声不得干扰他人正常生活。 -/
def meetsParkActivityRules (designatedArea designatedTime disturbsNormalLife : Bool) : Bool :=
  designatedArea && designatedTime && !disturbsNormalLife

theorem parkActivityMeetsLocationTimeAndNoiseRules :
    meetsParkActivityRules true true false = true := by decide

example : meetsParkActivityRules true true false = true := by decide
example : meetsParkActivityRules true true true = false := by decide
```

</details>

> 第十七条　利用公园场地或者设施临时举办展览、宣传、演出等活动的，应当征得公园管理单位同意，依法办理相关审批手续，在约定的区域和时间内从事活动，按照有关规定采取安全防范措施。活动结束后，活动举办方应当负责清理现场，恢复公园景观和设施原状。

[第 17 条 · 临时活动结束后的现场清理与恢复 · 查看 Lean 形式化](锦州市城市公园管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时活动结束后的现场清理与恢复。使用公园场地或设施临时举办活动结束后，举办方须清理现场并恢复公园景观与设施。 -/
def meetsPostEventDuties (cleaned landscapeRestored facilitiesRestored : Bool) : Bool :=
  cleaned && landscapeRestored && facilitiesRestored

theorem parkEventOrganizerMustCompleteCleanupAndRestoration
    (cleaned landscape facilities : Bool)
    (compliant : meetsPostEventDuties cleaned landscape facilities = true) :
    (landscape && facilities) = true := by
  cases cleaned <;> cases landscape <;> cases facilities <;>
    simp_all [meetsPostEventDuties]

example : meetsPostEventDuties true true true = true := by decide
example : meetsPostEventDuties true true false = false := by decide
```

</details>

### [锦州市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第七条　任何单位和个人有权对污染大气环境的行为、不依法履行监督管理职责的行为进行举报。
> 市人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱等，保证举报渠道畅通，方便公众举报。
> 接受举报的机关应当及时处理并对举报人的相关信息予以保密；对实名举报的，应当反馈处理结果等情况。
> 举报人举报所在单位的，该单位不得以解除、变更劳动合同、聘用合同，或者以其他方式对举报人进行打击报复。

[第 7 条 · 接受大气环境举报的机关 · 查看 Lean 形式化](锦州市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 接受大气环境举报的机关。接受举报后须及时处理并保密；实名举报还须反馈处理结果等情况。 -/
def reportHandlingSatisfied (named timely confidential feedback : Bool) : Bool :=
  timely && confidential && (!named || feedback)

theorem named_report_requires_feedback :
    reportHandlingSatisfied true true true false = false := rfl

example : reportHandlingSatisfied false true true false = true := rfl
example : reportHandlingSatisfied true true true true = true := rfl
example : reportHandlingSatisfied false true false true = false := rfl
```

</details>

> 第九条　向大气排放污染物的企业事业单位和其他生产经营者，应当保持大气污染物防治设施的正常使用，不得擅自拆除、闲置。

[第 9 条 · 向大气排放污染物的企业事业单位和其他生产经营者 · 查看 Lean 形式化](锦州市大气污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 向大气排放污染物的企业事业单位和其他生产经营者。保持防治设施正常使用，且无擅自拆除、闲置；擅自与否由事实输入。 -/
def facilityUseSatisfied (normalUse unauthorizedRemoval unauthorizedIdling : Bool) : Bool :=
  normalUse && !unauthorizedRemoval && !unauthorizedIdling

theorem unauthorized_idling_precludes_compliance (removal : Bool) :
    facilityUseSatisfied true removal true = false := by
  cases removal <;> rfl

example : facilityUseSatisfied true false false = true := rfl
example : facilityUseSatisfied true true false = false := rfl
```

</details>

> 第十条　市、县（市、区）人民政府应当组织、协调、督促有关部门依法履行大气环境保护监督管理职责。
> 对重大的大气环境违法案件或者突出的大气污染问题，查处不力或者社会反映强烈的，市人民政府生态环境主管部门应当按照有关规定重点督办，并向社会公开督办情况。

[第 10 条 · 市政府生态环境主管部门的重点督办 · 查看 Lean 形式化](锦州市大气污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府生态环境主管部门的重点督办。重大环境违法案件或突出污染问题，且查处不力或社会反映强烈时，触发依法重点督办及公开督办情况的义务；具体规定由外部确定。 -/
def oversightRequired (majorCase prominentProblem weakEnforcement strongPublicReaction : Bool) :
    Bool :=
  (majorCase || prominentProblem) && (weakEnforcement || strongPublicReaction)

theorem prominent_problem_and_public_concern_trigger_oversight :
    oversightRequired false true false true = true := rfl

example : oversightRequired true false true false = true := rfl
example : oversightRequired true false false false = false := rfl
example : oversightRequired false false true true = false := rfl
```

</details>

> 第十一条　市人民政府可以划定高污染燃料禁燃区，并根据大气环境质量改善要求逐步扩大范围。划定的高污染燃料禁燃区应当向社会公布并按照规定备案。

[第 11 条 · 市人民政府已划定的高污染燃料禁燃区 · 查看 Lean 形式化](锦州市大气污染防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府已划定的高污染燃料禁燃区。划定后应向社会公布并按规定备案；按规定备案由外部规则确定。 -/
def designationProcedureSatisfied (designated published filedAsRequired : Bool) : Bool :=
  !designated || (published && filedAsRequired)

theorem publication_alone_insufficient_after_designation :
    designationProcedureSatisfied true true false = false := rfl

example : designationProcedureSatisfied true true true = true := rfl
example : designationProcedureSatisfied true false true = false := rfl
example : designationProcedureSatisfied false false false = true := rfl
```

</details>

> 第十九条　本条例所称县（市、区）人民政府包括具有社会管理职能的国家级经济技术开发区管理委员会、高新技术产业开发区管理委员会。但法律、法规规定应当由县级人民政府履行的职责，依照相关规定执行。

[第 19 条 · 两类开发区管理委员会的职责适用 · 查看 Lean 形式化](锦州市大气污染防治条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类开发区管理委员会的职责适用。两类管理委员会须具有社会管理职能；法律法规规定县级政府履行的职责，从其规定。 -/
def committeeCoveredForDuty (listedCommittee socialManagement statutoryCountyDuty : Bool) :
    Bool :=
  listedCommittee && socialManagement && !statutoryCountyDuty

theorem statutory_county_duties_follow_other_provisions :
    committeeCoveredForDuty true true true = false := rfl

example : committeeCoveredForDuty true true false = true := rfl
example : committeeCoveredForDuty true false false = false := rfl
example : committeeCoveredForDuty false true false = false := rfl
```

</details>

### [锦州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第七条　公民应当爱护公共环境，自觉遵守下列规定：
> （一）不随地吐痰、便溺，不乱扔废弃物或者乱倒污水、污物；
> （二）不乱涂、乱画、乱刻，不随意张贴、散发广告、传单；
> （三）不在县级以上地方人民政府禁止的时段和区域燃放烟花爆竹，不违法焚烧产生烟尘、有毒有害气体、恶臭气体的物质，不在当地人民政府禁止的时段和区域露天烧烤食品或者为露天烧烤食品提供场地；
> （四）文明饲养宠物，携犬出户采取必要的安全和卫生措施；
> （五）爱护市政公用设施；
> （六）不擅自在道路及道路两侧施划停车泊位，不阻碍或者设置障碍影响停车泊位的使用；
> （七）法律、法规规定的其他公共环境文明行为规范。

[第 7 条 · 第六项道路停车泊位 · 查看 Lean 形式化](锦州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项道路停车泊位。公民不得擅自在道路及道路两侧施划停车泊位，也不得阻碍或者设置障碍影响停车泊位的使用。 -/
def roadParkingConductProhibited (onRoadOrByRoad marksSpace authorised obstructsUse
    setsObstacleAffectingUse : Bool) : Bool :=
  (onRoadOrByRoad && marksSpace && !authorised) || obstructsUse || setsObstacleAffectingUse

theorem roadParkingMarkingWithoutInterference (onRoadOrByRoad marksSpace authorised : Bool) :
    roadParkingConductProhibited onRoadOrByRoad marksSpace authorised false false =
      (onRoadOrByRoad && marksSpace && !authorised) := by
  simp [roadParkingConductProhibited]

example : roadParkingConductProhibited true true false false false = true := by decide
example : roadParkingConductProhibited true true true false false = false := by decide
example : roadParkingConductProhibited true true true false true = true := by decide
```

</details>

### [锦州市森林防火条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda)

索引公布日 2024-12-19，施行日 2025-02-01。

> 第三条　森林防火工作实行市、县（市、区）、乡镇人民政府行政首长负责制，逐级签订森林防火责任书并进行年度考核。
> 推行林长制，将森林防火工作纳入林长职责范围。

[第 3 条 · 森林防火责任制 · 查看 Lean 形式化](锦州市森林防火条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 森林防火责任制。市、县（市、区）、乡镇人民政府行政首长负责，逐级签订责任书并进行年度考核，森林防火纳入林长职责。 -/
inductive GovernmentLevel where
  | city | countyLevel | township | other

def coveredLevel : GovernmentLevel → Bool
  | .city | .countyLevel | .township => true
  | .other => false

def responsibilitySystemMet (level : GovernmentLevel)
    (administrativeHeadResponsible responsibilityLettersSignedLevelByLevel
      annualReview forestPreventionInForestChiefDuties : Bool) : Bool :=
  coveredLevel level && administrativeHeadResponsible &&
    responsibilityLettersSignedLevelByLevel && annualReview &&
    forestPreventionInForestChiefDuties

theorem missingAnnualReviewFails (level : GovernmentLevel) :
    responsibilitySystemMet level true true false true = false := by
  cases level <;> decide

example : responsibilitySystemMet .countyLevel true true true true = true := by decide
example : responsibilitySystemMet .township true false true true = false := by decide
example : responsibilitySystemMet .city true true true false = false := by decide
example : responsibilitySystemMet .other true true true true = false := by decide
```

</details>

> 第十条　森林防火区范围因特殊原因需要调整的，相关产权人或者经营者可以向所在乡镇人民政府、街道办事处或者国有林场、自然保护区、风景名胜区、森林公园、工业园区等的管理机构提出申请，由市、县（市、区）人民政府决定并向社会公布。
> 市、县（市、区）人民政府根据本行政区域森林防火需要，可以提前进入或者延长森林防火期和高火险期，并向社会公布。

[第 10 条 · 第一款防火区范围调整的行政程序 · 查看 Lean 形式化](锦州市森林防火条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款防火区范围调整的行政程序。因特殊原因需要调整范围时，相关产权人或经营者可向所列属地机关或管理机构提出申请。 -/
def mayRequestBoundaryChange (specialReason owner operator listedRecipient : Bool) : Bool :=
  specialReason && (owner || operator) && listedRecipient

theorem boundaryChangeApplicationAllowed (owner operator : Bool)
    (eligible : (owner || operator) = true) :
    mayRequestBoundaryChange true owner operator true = true := by
  simp [mayRequestBoundaryChange, eligible]

example : mayRequestBoundaryChange true false true true = true := by decide
example : mayRequestBoundaryChange true true false false = false := by decide
```

</details>

> 第二十二条　违反本条例规定，造成森林火灾，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，除依法追究法律责任外，市、县（市、区）人民政府林业主管部门依法可以责令责任人补种树木。

[第 22 条 · 未构成犯罪时依法责令补种的权限 · 查看 Lean 形式化](锦州市森林防火条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未构成犯罪时依法责令补种的权限。违法造成森林火灾且未构成犯罪时，市、县（市、区）林业主管部门依法可责令责任人补种。 -/
def mayOrderReplanting (violation causedFire isCrime forestryAuthority : Bool) : Bool :=
  violation && causedFire && !isCrime && forestryAuthority

theorem forestryAuthorityMayOrderReplanting :
    mayOrderReplanting true true false true = true := by decide

example : mayOrderReplanting true true false true = true := by decide
example : mayOrderReplanting true true true true = false := by decide
```

</details>

> 第二十四条　本条例自2025年2月1日起施行。

[第 24 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250201 day

theorem boundary : ¬ started 20250131 ∧ started 20250201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [锦州市海岸带保护与利用管理条例](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db)

索引公布日 2025-10-17，施行日 2025-12-01。

> 第十条　除港口管理区、海洋特别保护区等经依法批准封闭的区域外，任何单位和个人不得非法圈占、封闭海域、沙滩等区域，不得限制他人正常通行。

[第 10 条 · 海域、沙滩等区域的通行 · 查看 Lean 形式化](锦州市海岸带保护与利用管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 海域、沙滩等区域的通行。经依法批准封闭的区域适用本条所列例外 -/
def violatesPassageRule (coveredArea approvedClosure restrictsNormalPassage : Bool) : Bool :=
  coveredArea && !approvedClosure && restrictsNormalPassage

theorem unapprovedAreaWithRestrictedPassage (coveredArea restrictsNormalPassage : Bool) :
    violatesPassageRule coveredArea false restrictsNormalPassage = true ↔
      coveredArea = true ∧ restrictsNormalPassage = true := by
  cases coveredArea <;> cases restrictsNormalPassage <;> decide

example : violatesPassageRule true false true = true := by decide
example : violatesPassageRule true true true = false := by decide
```

</details>

### [锦州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第八条　生活垃圾分类投放实行管理责任人制度。管理责任人按照下列规定确定：
> （一）机关、团体、企业事业单位以及其他组织的办公和生产经营等场所，单位为管理责任人；
> （二）实行物业管理的住宅小区物业服务企业为管理责任人，未实行物业管理的住宅小区和行政村所辖区域由其所在地乡镇人民政府、街道办事处组织协调，确定管理责任人；管理责任人无法落实管理责任的，由乡镇人民政府、街道办事处履行管理责任人责任；
> （三）道路、广场、公园、公共绿地等公共场所，管理部门或者管理部门委托的服务单位为管理责任人；机场、码头、车站以及旅游、文化、体育、娱乐、商业等公共场所，经营管理单位为管理责任人；
> （四）建设工程已开工的，施工单位为管理责任人；尚未开工的，建设单位为管理责任人。

[第 8 条 · 第四项建设工程场所 · 查看 Lean 形式化](锦州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项建设工程场所。工程已开工时由施工单位负责，尚未开工时由建设单位负责 -/
inductive ProjectResponsibleParty
  | contractor
  | developer
  deriving DecidableEq

def projectResponsibleParty (started : Bool) : ProjectResponsibleParty :=
  if started then .contractor else .developer

theorem contractorResponsibleExactlyWhenStarted (started : Bool) :
    projectResponsibleParty started = .contractor ↔ started = true := by
  cases started <;> decide

example : projectResponsibleParty true = .contractor := by decide
example : projectResponsibleParty false = .developer := by decide
```

</details>

### [锦州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306)

2024年第二次修正，2024年10月29日公布，2025年2月1日施行。

> 第十八条　违反本条例第十二条第二项规定，在道路上行驶的电动自行车的驾驶人、乘车人不规范佩戴安全头盔的，由公安机关交通管理部门责令改正，给予教育；拒不改正的，处二十元罚款。
> 违反第十二条第九项规定，在道路上驾驶电动自行车以手持方式使用电话的，由公安机关交通管理部门处三十元罚款。

[第 18 条 · 第一款 · 查看 Lean 形式化](锦州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对象为电动自行车驾驶人或乘车人。这里只判断第一款的处理分支。 -/
inductive HelmetOutcome where
  | noHelmetMeasure
  | correctionAndEducation
  | fine (yuan : Nat)
  deriving DecidableEq

def helmetOutcome (onRoad properlyWorn refusedCorrection : Bool) : HelmetOutcome :=
  if onRoad && !properlyWorn then
    if refusedCorrection then .fine 20 else .correctionAndEducation
  else
    .noHelmetMeasure

theorem fine_twenty_iff (onRoad properlyWorn refusedCorrection : Bool) :
    helmetOutcome onRoad properlyWorn refusedCorrection = .fine 20 ↔
      onRoad = true ∧ properlyWorn = false ∧ refusedCorrection = true := by
  cases onRoad <;> cases properlyWorn <;> cases refusedCorrection <;> decide

example : helmetOutcome true false false = .correctionAndEducation := by decide
example : helmetOutcome true false true = .fine 20 := by decide
example : helmetOutcome true true false = .noHelmetMeasure := by decide
example : helmetOutcome false false true = .noHelmetMeasure := by decide
```

</details>

### [锦州市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc)

索引公布日 2026-08-04，施行日 2026-08-15。

> 第九条　畜禽养殖专业户、散养户可以自行或者委托第三方对畜禽养殖废弃物进行无害化处理和资源化利用。
> 受委托对畜禽养殖废弃物代为无害化处理和资源化利用的第三方应当具有相应的处理设施和能力，污染物排放应当符合标准和要求。

[第 9 条 · 养殖专业户、散养户及受托第三方 · 查看 Lean 形式化](锦州市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖专业户、散养户及受托第三方。养殖户可以自行处理利用废弃物，也可委托第三方；受托方须具备相应设施和能力，排放须符合标准和要求。 -/
def wasteHandlingMeetsArticle9
    (delegated appropriateFacility capable dischargeCompliant : Bool) : Bool :=
  !delegated || (appropriateFacility && capable && dischargeCompliant)

theorem delegatedWasteHandlingRejectsNoncompliantDischarge (facility capable : Bool) :
    wasteHandlingMeetsArticle9 true facility capable false = false := by
  cases facility <;> cases capable <;> decide

example : wasteHandlingMeetsArticle9 true true true true = true := by decide
example : wasteHandlingMeetsArticle9 true true false true = false := by decide
example : wasteHandlingMeetsArticle9 false false false false = true := by decide
```

</details>

> 第十三条　鼓励和逐步推行养殖专业户、散养户建立粪污处理和利用台账，及时准确记录有关信息。

[第 13 条 · 养殖专业户、散养户的粪污处理和利用台账 · 查看 Lean 形式化](锦州市畜禽养殖污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖专业户、散养户的粪污处理和利用台账。鼓励并逐步推行建立台账，及时、准确记录有关信息。 -/
def reachesEncouragedLedgerTarget (hasLedger timely accurate : Bool) : Bool :=
  hasLedger && timely && accurate

theorem inaccurateRecordsFailLedgerTarget (timely : Bool) :
    reachesEncouragedLedgerTarget true timely false = false := by
  cases timely <;> decide

example : reachesEncouragedLedgerTarget true true true = true := by decide
example : reachesEncouragedLedgerTarget true false true = false := by decide
```

</details>

> 第十六条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当依法进行处理，不得随意处置。

[第 16 条 · 病害畜禽养殖废弃物处置义务 · 查看 Lean 形式化](锦州市畜禽养殖污染防治条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病害畜禽养殖废弃物处置义务。所列病害畜禽养殖废弃物以及属于同类的其他废弃物，应当依法处理，不得随意处置。 -/
inductive LivestockWaste where
  | infectedAnimal | infectedAnimalExcreta | infectedAnimalProduct
  | carcassDeadFromDisease | carcassUnknownCause | otherDiseasedWaste | other

def coveredWaste : LivestockWaste → Bool
  | .other => false
  | _ => true

def article16Satisfied (waste : LivestockWaste)
    (handledAccordingToLaw arbitrarilyDisposed : Bool) : Bool :=
  !coveredWaste waste || (handledAccordingToLaw && !arbitrarilyDisposed)

theorem arbitraryDisposalFails (waste : LivestockWaste)
    (covered : coveredWaste waste = true) :
    article16Satisfied waste true true = false := by
  simp [article16Satisfied, covered]

example : article16Satisfied .carcassUnknownCause true false = true := by decide
example : article16Satisfied .infectedAnimalProduct true true = false := by decide
example : article16Satisfied .otherDiseasedWaste false false = false := by decide
example : article16Satisfied .other false false = true := by decide
```

</details>

> 第二十条　本条例所称的养殖专业户是指达到辽宁省人民政府确定的畜禽养殖规模的养殖户；散养户是指畜禽养殖规模在养殖专业户以下的养殖户。

[第 20 条 · 养殖专业户和散养户的规模界定 · 查看 Lean 形式化](锦州市畜禽养殖污染防治条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养殖专业户和散养户的规模界定。以辽宁省人民政府确定的畜禽养殖规模为阈值，达到阈值为养殖专业户，低于阈值为散养户。 -/
inductive FarmHouseholdKind where
  | professional
  | smallholder
  deriving DecidableEq

def farmHouseholdKind (farmSize provincialThreshold : Nat) : FarmHouseholdKind :=
  if provincialThreshold ≤ farmSize then .professional else .smallholder

theorem thresholdSizeClassifiesAsProfessional (provincialThreshold : Nat) :
    farmHouseholdKind provincialThreshold provincialThreshold = .professional := by
  simp [farmHouseholdKind]

example : farmHouseholdKind 51 50 = .professional := by
  unfold farmHouseholdKind
  decide
example : farmHouseholdKind 49 50 = .smallholder := by
  unfold farmHouseholdKind
  decide
```

</details>

### [锦州市红色资源保护与传承条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f)

索引公布日 2023-12-08，施行日 2024-01-01。

> 第十七条　市、县（市、区）人民政府文化旅游主管部门和自然资源、住房和城乡建设、退役军人事务等部门按照各自职责，对红色旧址、纪念设施或者场所、红色遗址按照下列规定实施分类保护：
> （一）属于不可移动文物、历史建筑、烈士纪念设施的，按照相关法律、法规规定，通过划定保护范围、建设控制范围等方式予以保护，并依法采取相应保护措施；
> （二）不属于不可移动文物、历史建筑、烈士纪念设施的红色旧址，按照国家以及省、市的有关规定予以保护；
> （三）不属于不可移动文物的红色遗址，通过设置纪念标识予以保护；
> （四）不属于烈士纪念设施的其他纪念设施或者场所，按照公共文化设施等管理规定，实施保护管理。
> 红色资源名录中属于档案、可移动文物的，按照有关法律、法规的规定，实施保护管理；不属于档案、可移动文物的文献、手稿、声像资料和实物等，按照国家以及省、市的相关保护要求，实施保护管理。

[第 17 条 · 第一款第三项纪念标识保护 · 查看 Lean 形式化](锦州市红色资源保护与传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第三项纪念标识保护。不属于不可移动文物的红色遗址，通过设置纪念标识予以保护 -/
def markerProtectionRequired (redSite immovableRelic : Bool) : Bool :=
  redSite && !immovableRelic

theorem markerProtectionForRedSites (redSite immovableRelic : Bool) :
    markerProtectionRequired redSite immovableRelic = true ↔
      redSite = true ∧ immovableRelic = false := by
  cases redSite <;> cases immovableRelic <;> decide

example : markerProtectionRequired true false = true := by decide
example : markerProtectionRequired true true = false := by decide
```

</details>

> 第十八条　红色资源的所有权人或者使用人、实际管理人为红色资源保护责任人。保护责任人不明确的，由县（市、区）人民政府文化旅游主管部门组织确定。
> 红色资源保护责任人应当对红色资源进行日常保养和维护，采取防火、防盗、防自然损坏等措施，及时消除安全隐患。
> 文化旅游主管部门和公安、住房和城乡建设、消防救援等部门和单位应当对红色资源保护责任人开展日常保养和维护活动进行指导，并加强监督检查；公安、消防救援等部门和单位应当按照规定将符合条件的单位确定为治安保卫重点单位、消防安全重点单位。

[第 18 条 · 第一款保护责任人不明确时的确定程序 · 查看 Lean 形式化](锦州市红色资源保护与传承条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款保护责任人不明确时的确定程序。红色资源保护责任人不明确的，由县级人民政府文化旅游主管部门组织确定 -/
def countyCultureTourismOrganizesDesignation
    (redResource responsiblePartyClear : Bool) : Bool :=
  redResource && !responsiblePartyClear

theorem organizeDesignationForUnclearResponsibility (redResource responsiblePartyClear : Bool) :
    countyCultureTourismOrganizesDesignation redResource responsiblePartyClear = true ↔
      redResource = true ∧ responsiblePartyClear = false := by
  cases redResource <;> cases responsiblePartyClear <;> decide

example : countyCultureTourismOrganizesDesignation true false = true := by decide
example : countyCultureTourismOrganizesDesignation true true = false := by decide
```

</details>

### [锦州市违法建设治理规定](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7)

索引公布日 2021-10-14，施行日 2021-12-01。

> 第六条　对城镇规划区内未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设，无法采取改正措施消除对规划实施的影响，能够拆除的，查处机关应当责令限期拆除。

[第 6 条 · 城镇规划区内违法建设的限期拆除决定 · 查看 Lean 形式化](锦州市违法建设治理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇规划区内违法建设的限期拆除决定。在城镇规划区内，无建设工程规划许可证或未按该许可证规定建设，且无法采取改正措施消除对规划实施的影响、能够拆除的，查处机关应责令限期拆除。 -/
def mustOrderTimedDemolition (inUrbanPlanningArea hasPermit compliesWithPermit
    correctionCanRemovePlanningImpact canDemolish : Bool) : Bool :=
  inUrbanPlanningArea && (!hasPermit || !compliesWithPermit) &&
    !correctionCanRemovePlanningImpact && canDemolish

theorem noncompliantPermittedConstructionDemolitionOrder
    (inUrbanPlanningArea correctionCanRemovePlanningImpact canDemolish : Bool) :
    mustOrderTimedDemolition inUrbanPlanningArea true false
      correctionCanRemovePlanningImpact canDemolish =
      (inUrbanPlanningArea && !correctionCanRemovePlanningImpact && canDemolish) := by
  simp [mustOrderTimedDemolition]

example : mustOrderTimedDemolition true false true false true = true := by decide
example : mustOrderTimedDemolition true true false false true = true := by decide
example : mustOrderTimedDemolition true true false true true = false := by decide
example : mustOrderTimedDemolition true true false false false = false := by decide
```

</details>

### [锦州市锦凌水库饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e)

索引公布日 2020-12-09，施行日 2020-12-09。

> 第二条　本条例适用于锦凌水库饮用水水源（以下简称水源）的保护及其相关管理活动。

[第 2 条 · 锦凌水库饮用水水源保护和相关管理 · 查看 Lean 形式化](锦州市锦凌水库饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 锦凌水库饮用水水源保护和相关管理。保护或相关管理活动适用本条例，且须涉及锦凌水库饮用水水源。 -/
def inScope (atJinling protection relatedManagement : Bool) : Prop :=
  atJinling = true ∧ (protection = true ∨ relatedManagement = true)

theorem scope_iff (atJinling protection relatedManagement : Bool) :
    inScope atJinling protection relatedManagement ↔
      (atJinling = true ∧ protection = true) ∨
      (atJinling = true ∧ relatedManagement = true) := by
  unfold inScope
  constructor
  · rintro ⟨h, hp | hm⟩
    · exact Or.inl ⟨h, hp⟩
    · exact Or.inr ⟨h, hm⟩
  · rintro (⟨h, hp⟩ | ⟨h, hm⟩)
    · exact ⟨h, Or.inl hp⟩
    · exact ⟨h, Or.inr hm⟩

example : inScope true false true := by unfold inScope; decide
example : ¬ inScope false true true := by unfold inScope; decide
```

</details>

> 第九条　在水源保护区和准保护区内从事活动，除应当遵守法律、法规的相关禁止性规定外，还应当遵守下列规定：
> （一）在二级保护区内，禁止下列行为：
> 1.处置生活垃圾；
> 2.堆放、贮存化工原料、危险化学品、矿物油类及有毒有害物质，倾倒、堆放工业固体废物和其他有毒有害废弃物；
> 3.设立装卸垃圾、油类及其他有毒有害物品的码头；
> 4.建设畜禽粪便晾晒场；
> 5.开发房地产；
> 6.施用高毒、高残留农药。
> （二）在一级保护区内，禁止下列行为：
> 1.新建、改建、扩建油库；
> 2.放养畜禽；
> 3.非因供水或者水源保护需要，新建、改建、扩建码头以及通行船只、排筏或者其他自制工具；
> 4.农业种植；
> 5.使用化肥、农药;
> 6.排放垃圾、粪便和其他可能污染水源的废弃物;
> 7.建立墓地和掩埋动物尸体;
> 8.在水体中洗刷衣物或者其他生活物品；
> 9.网箱养殖，组织进行水上训练、露营、餐饮。
> 在二级保护区内禁止的行为，在一级保护区内同时禁止。

[第 9 条 · 一级、二级及准保护区的部分活动管制 · 查看 Lean 形式化](锦州市锦凌水库饮用水水源保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级、二级及准保护区的部分活动管制。建房地产、处置生活垃圾在一、二级均列为禁止。非因供水或水源保护需要建设码头或通行船只，以及在水体内洗刷生活物品，列入一级禁项。沿用其他法律法规中的禁止性规定。 -/
inductive Zone where
  | primary | secondary | buffer

inductive SelectedActivity where
  | developRealEstate | disposeDomesticWaste | buildDock
  | navigate | washHouseholdGoods

def secondaryBan : SelectedActivity → Bool
  | .developRealEstate | .disposeDomesticWaste => true
  | _ => false

def additionalPrimaryBan (necessary : Bool) : SelectedActivity → Bool
  | .buildDock | .navigate => !necessary
  | .washHouseholdGoods => true
  | _ => false

def selectedBan (otherwiseProhibited necessary : Bool)
    (activity : SelectedActivity) : Zone → Bool
  | .primary => otherwiseProhibited || secondaryBan activity ||
      additionalPrimaryBan necessary activity
  | .secondary => otherwiseProhibited || secondaryBan activity
  | .buffer => otherwiseProhibited

theorem primary_inherits_secondary (other need : Bool) (activity : SelectedActivity)
    (h : selectedBan other need activity .secondary = true) :
    selectedBan other need activity .primary = true := by
  unfold selectedBan at *
  simp [h]

example : selectedBan false false .developRealEstate .primary = true := by decide
example : selectedBan false true .buildDock .primary = false := by decide
example : selectedBan false false .navigate .secondary = false := by decide
```

</details>

> 第十六条　违反本条例规定，有下列行为之一的，由生态环境主管部门责令停止违法行为，予以相应处罚：
> （一）在一级保护区内新建、改建、扩建油库的;
> （二）在一级保护区内非因供水或者水源保护需要，新建、改建、扩建码头以及通行船只、排筏或者其他自制工具的；
> （三）在一级保护区内使用化肥、农药的;
> （四）在二级保护区内施用高毒、高残留农药的。
> 有前款第一项行为、第二项在一级保护区内非因供水或者水源保护需要新建、改建、扩建码头行为之一的，处十万元罚款，并依法报经有批准权的人民政府批准，责令拆除或者关闭。有前款第二项在一级保护区内非因供水或者水源保护需要通行船只、排筏或者其他自制工具的行为、第三项行为、第四项行为之一的，对个人处五百元罚款，对单位处十万元罚款。

[第 16 条 · 一级保护区内码头建设及通行行为的处置 · 查看 Lean 形式化](锦州市锦凌水库饮用水水源保护条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一级保护区内码头建设及通行行为的处置。一级保护区内无供水或水源保护需要的码头新建、改建、扩建，责令停止、罚款十万元并经有批准权的人民政府批准后责令拆除或者关闭。相同条件下通行的，责令停止，个人罚款五百元、单位十万元。 -/
inductive DockConduct where
  | construction | passage

inductive DockActor where
  | individual | entity

structure DockPenalty where
  stop : Bool
  fineYuan : Nat
  removalOrClosureAfterApproval : Bool
  deriving DecidableEq

def dockPenalty (primary necessary : Bool) (conduct : DockConduct)
    (actor : DockActor) : Option DockPenalty :=
  if primary && !necessary then
    match conduct, actor with
    | .construction, _ => some ⟨true, 100000, true⟩
    | .passage, .individual => some ⟨true, 500, false⟩
    | .passage, .entity => some ⟨true, 100000, false⟩
  else none

theorem dock_construction_same_fine (actor : DockActor) :
    dockPenalty true false .construction actor = some ⟨true, 100000, true⟩ := by
  cases actor <;> rfl

example : dockPenalty true false .passage .individual = some ⟨true, 500, false⟩ :=
  by decide
example : dockPenalty true false .passage .entity = some ⟨true, 100000, false⟩ :=
  by decide
example : dockPenalty true true .construction .entity = none := by decide
```

</details>

> 第二十条　违反本条例规定，造成损失的，依法承担赔偿责任；构成违反治安管理行为的，依照《中华人民共和国治安管理处罚法》的规定处理；涉嫌犯罪的，依法追究刑事责任。

[第 20 条 · 违反条例后的赔偿、治安处理与刑事责任 · 查看 Lean 形式化](锦州市锦凌水库饮用水水源保护条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反条例后的赔偿、治安处理与刑事责任。给付赔偿以违反条例并造成损失为条件，构成违反治安管理行为或涉嫌犯罪分别进入相应法定处理。 -/
structure LiabilityRoutes where
  compensation : Bool
  publicSecurityHandling : Bool
  criminalHandling : Bool
  deriving DecidableEq

def liabilityRoutes (breach loss publicSecurityViolation suspectedCrime : Bool) :
    LiabilityRoutes :=
  ⟨breach && loss, breach && publicSecurityViolation, breach && suspectedCrime⟩

theorem loss_triggers_compensation (loss publicSecurityViolation suspectedCrime : Bool) :
    (liabilityRoutes true loss publicSecurityViolation suspectedCrime).compensation =
      loss := rfl

example : liabilityRoutes true true true false = ⟨true, true, false⟩ := by decide
example : liabilityRoutes true false false true = ⟨false, false, true⟩ := by decide
example : liabilityRoutes false true false false = ⟨false, false, false⟩ := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [锦州市人民代表大会及其常务委员会立法条例](原文/锦州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7) | 74 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 12 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 13 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 任一情形](条文补录001.lean#L14) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 21 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 22 条 · 征求职责核对](条文补录2801.lean#L13) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [26](锦州市人民代表大会及其常务委员会立法条例.lean#L11) · [第 27 条 · 派员职责核对](条文补录2801.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 33 条 · 过半数](条文补录101.lean#L13) · [第 34 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 36 条 · 并列行为核对](条文补录2301.lean#L12) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 38 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 42 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 43 条 · 派员职责核对](条文补录2801.lean#L52) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 46 条 · 阶段义务](条文补录501.lean#L15) · [第 47 条 · 报告报送要求](条文补录2401.lean#L11) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 49 条 · 数量下限](条文补录101.lean#L26) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 51 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 52 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 53 条 · 过半数](条文补录101.lean#L37) · [第 54 条 · 可选决策程序](条文补录3101.lean#L82) · [第 55 条 · 可选办理方式](条文补录3101.lean#L96) · [第 56 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 57 条 · 及时办理](条文补录1201.lean#L13) · [第 58 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 59 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 60 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 61 条 · 过半数](条文补录101.lean#L52) · [第 62 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 63 条 · 列举情形之一](条文补录301.lean#L14) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 66 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [67](锦州市人民代表大会及其常务委员会立法条例.lean#L30) · [第 68 条 · 条件义务](条文补录401.lean#L28) · [第 69 条 · 主体许可行为](条文补录901.lean#L12) · [第 70 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 71 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 74 条 · 何时开始施行](条文补录14201.lean#L14) |
| [锦州市城市公园管理条例](原文/锦州市城市公园管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfb65b890af9) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 3 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 4 条 · 并列义务](条文补录401.lean#L41) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 8 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 规定要求核对](条文补录1401.lean#L13) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 条件义务](条文补录401.lean#L54) · [16](锦州市城市公园管理条例.lean#L11) · [17](锦州市城市公园管理条例.lean#L25) · [第 18 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 20 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L11) · [第 23 条 · 何时开始施行](条文补录14201.lean#L28) |
| [锦州市大气污染防治条例](原文/锦州市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9e01a779cb) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 支持职责核对](条文补录2801.lean#L78) · [第 6 条 · 办理程度核对](条文补录2501.lean#L13) · [7](锦州市大气污染防治条例.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L26) · [9](锦州市大气污染防治条例.lean#L29) · [10](锦州市大气污染防治条例.lean#L44) · [11](锦州市大气污染防治条例.lean#L61) · [第 12 条 · 并列三项任务](条文补录1101.lean#L26) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 加强工作](条文补录1701.lean#L25) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 17 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 18 条 · 处理依据转引核对](条文补录13701.lean#L29) · [19](锦州市大气污染防治条例.lean#L76) · [第 20 条 · 何时开始施行](条文补录14201.lean#L56) |
| [锦州市文明行为促进条例](原文/锦州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9eed8779db) | 20 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L51) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 办理程度核对](条文补录2501.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L19) · [第 6 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [7](锦州市文明行为促进条例.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L48) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 义务](行为规范001.lean#L27) · [第 12 条 · 义务](行为规范001.lean#L31) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 15 条 · 并列义务](条文补录401.lean#L80) · [第 16 条 · 办理程度核对](条文补录2501.lean#L39) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 18 条 · 处理依据转引核对](条文补录13701.lean#L47) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 20 条 · 何时开始施行](条文补录14201.lean#L70) |
| [锦州市森林防火条例](原文/锦州市森林防火条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [3](锦州市森林防火条例.lean#L52) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 8 条 · 并列公开核对](条文补录2301.lean#L54) · [第 9 条 · 并列公开核对](条文补录2301.lean#L68) · [10](锦州市森林防火条例.lean#L11) · [第 11 条 · 义务与禁止](条文补录601.lean#L40) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 办理要求中的列举方式核对](条文补录9001.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L93) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 18 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 20 条 · 罚款区间](条文补录001.lean#L31) · [第 21 条 · 罚款区间](条文补录001.lean#L44) · [22](锦州市森林防火条例.lean#L28) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [24](施行日期.lean#L1) |
| [锦州市海岸带保护与利用管理条例](原文/锦州市海岸带保护与利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abe188ae960db) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 9 条 · 并列三项任务](条文补录1101.lean#L65) · [10](锦州市海岸带保护与利用管理条例.lean#L11) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 14 条 · 普遍禁止](条文补录701.lean#L79) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L28) · [第 17 条 · 罚款区间](数值规则.lean#L30) · [第 18 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 19 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 21 条 · 何时开始施行](条文补录14201.lean#L84) |
| [锦州市生活垃圾分类管理条例](原文/锦州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0bd9efd157d2b) | 15 | [第 1 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L12) · [第 5 条 · 并列三项任务](条文补录1101.lean#L78) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 7 条 · 普遍义务](条文补录701.lean#L105) · [8](锦州市生活垃圾分类管理条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L67) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 11 条 · 分项义务](条文补录301.lean#L88) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 罚款区间](数值规则.lean#L44) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 15 条 · 何时开始施行](条文补录14201.lean#L98) |
| [锦州市电动自行车管理条例](原文/锦州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193523d104d7306) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 并列两项任务](条文补录1101.lean#L91) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 禁止行为](条文补录001.lean#L57) · [第 9 条 · 鼓励支持职责核对](条文补录2801.lean#L91) · [第 10 条 · 工作措施与目标分列核对](条文补录14801.lean#L12) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 分项义务](条文补录301.lean#L124) · [第 13 条 · 鼓励事项](条文补录1501.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L106) · [第 15 条 · 罚款区间](条文补录001.lean#L75) · [第 16 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 17 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [18](锦州市电动自行车管理条例.lean#L11) · [第 19 条 · 条件义务](条文补录401.lean#L119) · [第 20 条 · 责任转致核对](条文补录3301.lean#L12) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L107) · [第 22 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 23 条 · 何时开始施行](条文补录14201.lean#L112) |
| [锦州市畜禽养殖污染防治条例](原文/锦州市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 并列六项任务](条文补录1101.lean#L104) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列行为核对](条文补录2301.lean#L82) · [第 6 条 · 分句条件义务](条文补录601.lean#L53) · [第 7 条 · 并列行为核对](条文补录2301.lean#L96) · [第 8 条 · 及时办理](条文补录1201.lean#L65) · [9](锦州市畜禽养殖污染防治条例.lean#L11) · [第 10 条 · 符合要求核对](条文补录3801.lean#L26) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [13](锦州市畜禽养殖污染防治条例.lean#L29) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 及时办理](条文补录1201.lean#L78) · [16](锦州市畜禽养殖污染防治条例.lean#L78) · [第 17 条 · 协助职责核对](条文补录2801.lean#L104) · [第 18 条 · 罚款区间](数值规则.lean#L57) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [20](锦州市畜禽养殖污染防治条例.lean#L44) · [第 21 条 · 何时开始施行](条文补录14201.lean#L126) |
| [锦州市红色资源保护与传承条例](原文/锦州市红色资源保护与传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L154) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 主体权利行使](条文补录901.lean#L25) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 10 条 · 数量下限](条文补录101.lean#L67) · [第 11 条 · 登记备案要求](条文补录2401.lean#L24) · [第 12 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 15 条 · 期限余量](数值规则.lean#L71) · [第 16 条 · 义务](行为规范001.lean#L56) · [17](锦州市红色资源保护与传承条例.lean#L11) · [18](锦州市红色资源保护与传承条例.lean#L32) · [第 19 条 · 条件义务](条文补录401.lean#L132) · [第 20 条 · 及时办理](条文补录1201.lean#L91) · [第 21 条 · 指导职责核对](条文补录2801.lean#L117) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 26 条 · 加强工作](条文补录1701.lean#L64) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 28 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 29 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 30 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 31 条 · 何时开始施行](条文补录001.lean#L88) |
| [锦州市违法建设治理规定](原文/锦州市违法建设治理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d36578a3635a7) | 9 | [第 1 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 2 条 · 并列两项任务](条文补录1101.lean#L117) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 条件许可行为](条文补录901.lean#L38) · [第 5 条 · 期限余量](数值规则.lean#L86) · [6](锦州市违法建设治理规定.lean#L11) · [第 7 条 · 列举情形之一](条文补录301.lean#L170) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 机构身份与可选事项记录](条文补录14203.lean#L10) |
| [锦州市锦凌水库饮用水水源保护条例](原文/锦州市锦凌水库饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfbc1beb0b2e) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [2](锦州市锦凌水库饮用水水源保护条例.lean#L11) · [第 3 条 · 处理依据转引核对](条文补录13701.lean#L83) · [第 4 条 · 义务](行为规范001.lean#L63) · [第 5 条 · 职责分工事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L67) · [第 7 条 · 义务](行为规范001.lean#L71) · [第 8 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [9](锦州市锦凌水库饮用水水源保护条例.lean#L35) · [第 10 条 · 分句条件义务](条文补录601.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L75) · [第 12 条 · 义务](行为规范001.lean#L79) · [第 13 条 · 周期办理](条文补录1201.lean#L104) · [第 14 条 · 清单义务适用](条文补录2001.lean#L13) · [第 15 条 · 及时办理](条文补录1201.lean#L117) · [16](锦州市锦凌水库饮用水水源保护条例.lean#L91) · [第 17 条 · 罚款区间](数值规则.lean#L104) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L26) · [20](锦州市锦凌水库饮用水水源保护条例.lean#L132) · [第 21 条 · 何时开始施行](条文补录14201.lean#L140) |
| [锦州市城市市容和环境卫生管理条例](原文/锦州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb76018591bad9452697) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L35) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 义务](行为规范001.lean#L38) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 6 条 · 法律法规转致](条文补录1001.lean#L13) · [第 7 条 · 普遍禁止](条文补录701.lean#L14) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 普遍禁止](条文补录701.lean#L27) · [第 10 条 · 普遍禁止](条文补录701.lean#L40) · [第 11 条 · 条件义务](条文补录401.lean#L67) · [第 12 条 · 普遍禁止](条文补录701.lean#L53) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 14 条 · 标准规范核对](条文补录1401.lean#L26) · [第 15 条 · 普遍禁止](条文补录701.lean#L66) · [第 16 条 · 罚款区间](数值规则.lean#L11) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 18 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 19 条 · 及时办理](条文补录1201.lean#L52) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 21 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 22 条 · 何时开始施行](条文补录14201.lean#L42) |

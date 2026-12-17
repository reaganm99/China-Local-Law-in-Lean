# 云浮市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 15 件**　共归档 15 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 538 / 538 个可计条号，其中 525 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [云浮市全民阅读促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241)

索引公布日 2026-01-30，施行日 2026-02-01。

> 第三条　全民阅读促进工作坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，贯彻落实习近平文化思想，坚持以人民为中心，坚定文化自信，以社会主义核心价值观为引领，遵循党委领导、政府主导、社会参与、公益普惠、均等便利的原则。

[第 3 条 · 公益普惠和均等便利原则 · 查看 Lean 形式化](云浮市全民阅读促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益普惠和均等便利原则。同时检查公共利益、普惠、均等及便利。 -/
def readingAccess (publicBenefit broadAccess equalAccess convenient : Bool) : Bool :=
  publicBenefit && broadAccess && equalAccess && convenient

theorem readingConvenience (p b e c : Bool)
    (h : readingAccess p b e c = true) : c = true := by
  cases p <;> cases b <;> cases e <;> cases c <;> simp_all [readingAccess]

example : readingAccess true true true true = true := by decide
example : readingAccess true true false true = false := by decide
```

</details>

### [云浮市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6)

按索引 2024-11-01 公布版本，2024-11-01 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用书面征求意见、座谈会、论证会、听证会等多种形式。
> 常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](云浮市制定地方性法规条例.lean#L13)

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

### [云浮市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第四十条　在城镇公共排水与污水处理设施保护范围内，从事爆破、钻探、打桩、隧道掘进、顶进、挖掘、取土、注浆等可能影响设施安全的活动的，建设单位应当查明城镇公共排水与污水处理设施信息，与施工单位、城镇公共排水与污水处理设施维护运营单位共同制定设施保护方案，并采取相应的安全防护措施。

[第 40 条 · 公共设施保护范围内的资料核查与会同编制程序 · 查看 Lean 形式化](云浮市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共设施保护范围内的资料核查与会同编制程序。在保护范围内从事可能影响设施的活动，触发建设单位查明设施信息及会同施工单位、维护运营单位制定保护方案的程序。 -/
def protectionProcedureApplies (withinProtectionArea mayAffectFacility : Bool) : Bool :=
  withinProtectionArea && mayAffectFacility

def protectionProcedureSatisfied (withinProtectionArea mayAffectFacility informationChecked
    constructionUnitInPlan contractorInPlan operatorInPlan : Bool) : Bool :=
  !(protectionProcedureApplies withinProtectionArea mayAffectFacility) ||
    (informationChecked && constructionUnitInPlan && contractorInPlan && operatorInPlan)

theorem coveredActivityRequiresInformationAndJointPlan
    (informationChecked constructionUnitInPlan contractorInPlan operatorInPlan : Bool) :
    protectionProcedureSatisfied true true informationChecked constructionUnitInPlan contractorInPlan operatorInPlan =
      (informationChecked && constructionUnitInPlan && contractorInPlan && operatorInPlan) := rfl

example : protectionProcedureSatisfied true true true true true true = true := rfl
example : protectionProcedureSatisfied true true true true true false = false := rfl
example : protectionProcedureSatisfied true true false true true true = false := rfl
```

</details>

> 第四十一条　任何单位和个人不得从事下列危害城镇公共排水与污水处理设施安全的活动：
> （一）损毁、盗窃城镇公共排水与污水处理设施；
> （二）穿凿、堵塞城镇公共排水与污水处理设施；
> （三）向城镇公共排水与污水处理设施排放或者倾倒剧毒、易燃易爆、腐蚀性废液和废渣；
> （四）向城镇公共排水与污水处理设施倾倒垃圾、渣土、施工泥浆、沙浆、混凝土浆等废弃物；
> （五）建设占压城镇公共排水与污水处理设施的建筑物、构筑物或者其他设施；
> （六）其他危及城镇公共排水与污水处理设施安全的活动。

[第 41 条 · 第四、五项所列行为 · 查看 Lean 形式化](云浮市排水与污水处理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四、五项所列行为。禁止向城镇公共排水与污水处理设施倾倒第四项所列废弃物，以及建设占压该设施的建筑物、构筑物或其他设施。 -/
def prohibitedDumpingOrBuilding (publicUrbanFacility listedWasteDumping encroachingConstruction : Bool) : Bool :=
  publicUrbanFacility && (listedWasteDumping || encroachingConstruction)

theorem listedWasteDumpingIsProhibited (encroachingConstruction : Bool) :
    prohibitedDumpingOrBuilding true true encroachingConstruction = true := rfl

example : prohibitedDumpingOrBuilding true false true = true := rfl
example : prohibitedDumpingOrBuilding true false false = false := rfl
```

</details>

> 第四十九条　农户自建的生活污水处理设施由产权所有人或者使用人自行管理，负责做好户用化粪池、接户管道、清淘井等设施设备的日常管理维护和安全防护。

[第 49 条 · 农户自建设施日常管理维护责任 · 查看 Lean 形式化](云浮市排水与污水处理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农户自建设施日常管理维护责任。农户自建生活污水处理设施的日常管理维护由产权所有人或者使用人负责。 -/
def householdMaintenanceResponsible (householdBuilt owner user : Bool) : Bool :=
  householdBuilt && (owner || user)

theorem ownersAndUsersQualifyForHouseholdMaintenance :
    householdMaintenanceResponsible true true false = true ∧
    householdMaintenanceResponsible true false true = true := ⟨rfl, rfl⟩

example : householdMaintenanceResponsible true true true = true := rfl
example : householdMaintenanceResponsible true false false = false := rfl
example : householdMaintenanceResponsible false true false = false := rfl
```

</details>

### [云浮市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25)

索引公布日 2022-05-09，施行日 2022-07-01。

> 第十一条　在维护市容与环境方面，自觉遵守下列规定：
> （一）不得违反规定在城市建成区私搭乱建；
> （二）维护市容整洁，不得随意涂写、刻画、粘贴、喷涂，不得污损公共场所标示物;
> （三）不得擅自占用城市道路、人行过街桥、人行地下过街通道及其他公共场所堆物堆料、摆摊设点；经批准临时占用城市道路、广场等公共场所举办文化、商业等活动的，应当保持公共场所整洁，举办单位应当按照要求设置环境卫生设施，及时清除产生的垃圾等废弃物，活动结束时清除设置的设施；
> （四）牌匾、橱窗、条幅、电子屏标语及商业广告等应该用语规范、内容文明；
> （五）规范有序停放机动车与非机动车，不得妨碍其他车辆和行人通行；不得使用地锁、地桩、其他物品占用公共停车泊位；
> （六）爱护花草树木，未经允许不得采摘花果、攀折树枝；
> （七）其他维护市容与环境的文明行为规范。

[第 11 条 · 第三项，经批准临时占用公共场所举办活动 · 查看 Lean 形式化](云浮市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项，经批准临时占用公共场所举办活动。举办单位应按要求设置环卫设施、及时清除废弃物，并在活动结束时撤除设置的设施 -/
def eventCleanupCompliant (facilitiesProvided wasteRemovedOnTime eventEnded facilitiesRemoved : Bool) : Bool :=
  facilitiesProvided && wasteRemovedOnTime && (!eventEnded || facilitiesRemoved)

theorem eventEndRequiresRemoval (provided timely : Bool) :
    eventCleanupCompliant provided timely true false = false := by
  cases provided <;> cases timely <;> decide

example : eventCleanupCompliant true true false false = true := by decide
example : eventCleanupCompliant true true true false = false := by decide
```

</details>

> 第十二条　在维护住宅小区公共文明方面，自觉遵守下列规定：
> （一）合理使用公共区域，不得占用公用设施，不得在楼道等公共区域堆放杂物，不得占用公共绿地种植私人作物，不得占用、堵塞、封闭消防通道和疏散通道；
> （二）从事娱乐、健身、装修等活动时，遵守作业、作
> 息时间和环境噪声管理有关规定；
> （三）不得在公共区域内擅自设置地桩、地锁或者其他障碍物；
> （四）禁止从建筑物中抛掷物品；
> （五）其他住宅小区文明行为规范。

[第 12 条 · 第三项，住宅小区公共区域 · 查看 Lean 形式化](云浮市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项，住宅小区公共区域。禁止在公共区域擅自设置地桩、地锁或其他障碍物 -/
def unauthorizedObstacle (inCommonArea obstacleInstalled authorized : Bool) : Bool :=
  inCommonArea && obstacleInstalled && !authorized

theorem authorizationPreventsObstacleViolation (commonArea installed : Bool) :
    unauthorizedObstacle commonArea installed true = false := by
  cases commonArea <;> cases installed <;> decide

example : unauthorizedObstacle true true false = true := by decide
example : unauthorizedObstacle false true false = false := by decide
```

</details>

### [云浮市暴雨灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第二十四条　应急响应启动后，市、县（市、区）人民政府应当根据应急响应级别和可能造成的危害，采取下列一项或者多项应急处置措施：
> （一）标明暴雨灾害危险区域，划定警戒区，实施相应封闭措施，关闭或者限制使用易受暴雨灾害危害的场所；
> （二）启用应急避难场所，组织人员撤离、疏散，有序开展自救互救；
> （三）宣布采取停课、停工、停产、停运、停业的一项或者多项；
> （四）责令有关部门、单位和各类应急救援队伍等进入应急待命状态；
> （五）调集应急救援所需物资、设备，保障基本生活必需品和药品的供应；
> （六）法律、法规规定以及应急预案要求的其他防护性、保护性措施。

[第 24 条 · 第二十四条，应急响应启动后的市、县（市、区）人民政府 · 查看 Lean 形式化](云浮市暴雨灾害防御条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条，应急响应启动后的市、县（市、区）人民政府。应急响应启动后，政府须根据响应级别与可能危害，采取所列应急处置措施至少一项。列举措施按类别建模，第六项依法律、法规或应急预案判断。 -/
inductive Article24Measure where
  | designateDangerOrRestrictSites
  | activateSheltersOrOrganizeEvacuation
  | announceOneOrMoreSuspensions
  | orderEmergencyStandby
  | mobilizeResourcesAndSecureSupplies
  | otherRequiredProtectiveMeasure

def article24Complies (responseStarted matchesLevel matchesPotentialHarm : Bool)
    (measures : List Article24Measure) : Prop :=
  responseStarted = true →
    matchesLevel = true ∧ matchesPotentialHarm = true ∧ measures ≠ []

theorem article24_empty_response_fails (matchesLevel matchesPotentialHarm : Bool) :
    ¬ article24Complies true matchesLevel matchesPotentialHarm [] := by
  intro h
  exact (h rfl).2.2 rfl

example : article24Complies true true true [.orderEmergencyStandby] := by
  intro _
  exact ⟨rfl, rfl, by simp⟩

example : ¬ article24Complies true true false [.orderEmergencyStandby] := by
  intro h
  cases (h rfl).2.1

example : ¬ article24Complies true true true [] :=
  article24_empty_response_fails true true
```

</details>

> 第三十九条　各级人民政府、有关部门及其工作人员在暴雨灾害防御工作中已经依法履行法定职责，但因不可抗力等原因造成损失的，依法免予或者不予追责问责；查明负有责任的工作人员有主动采取措施，有效挽回损失、避免损失扩大的，依法从轻、减轻处分。

[第 39 条 · 第一分句，免予或者不予追责问责 · 查看 Lean 形式化](云浮市暴雨灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一分句，免予或者不予追责问责。本模型取明列的不可抗力情形，核对已依法履行法定职责及损失由不可抗力所致 -/
def qualifiesForForceMajeureExemption (lawfulPerformance lossFromForceMajeure : Bool) : Bool :=
  lawfulPerformance && lossFromForceMajeure

theorem forceMajeureAloneInsufficient :
    qualifiesForForceMajeureExemption false true = false := by decide

example : qualifiesForForceMajeureExemption true true = true := by decide
example : qualifiesForForceMajeureExemption true false = false := by decide
```

</details>

> 第四十条　本条例自2026年4月15日起施行。

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260415 day

theorem boundary : ¬ started 20260414 ∧ started 20260415 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [云浮市村庄规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094)

索引公布日 2021-08-26，施行日 2021-11-01。

> 第十一条　编制村庄规划，应当坚持“多规合一”，因地制宜，统筹村庄发展目标、生态保护修复、耕地和永久基本农田保护、历史文化传承与保护、基础设施和基本公共服务设施布局、产业发展空间、住房布局、村庄安全和防灾减灾，明确规划近期实施项目。

[第 11 条 · 规划编制要求 · 查看 Lean 形式化](云浮市村庄规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制要求。结合本地条件推进多规合一并明确近期实施项目。 -/
def planningRequirements (integrated locallyAdapted projectsIdentified : Bool) : Bool :=
  integrated && locallyAdapted && projectsIdentified

theorem nearTermProjectsRequired : planningRequirements true true false = false := by decide

example : planningRequirements true true true = true := by decide
example : planningRequirements false true true = false := by decide
```

</details>

> 第二十条　经批准的村庄规划，未经法定程序不得修改。确需修改村庄规划的，应当按照村庄规划编制和审批的程序执行。
> 村庄建设

[第 20 条 · 已批准村庄规划确需修改时的程序 · 查看 Lean 形式化](云浮市村庄规划建设管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已批准村庄规划确需修改时的程序。修改应遵行村庄规划的编制和审批程序。 -/
def modificationProcedure (draftingFollowed approvalFollowed : Bool) : Bool :=
  draftingFollowed && approvalFollowed

theorem approvalProcedureRequired : modificationProcedure true false = false := by decide

example : modificationProcedure true true = true := by decide
example : modificationProcedure false true = false := by decide
```

</details>

> 第三十一条　取得乡村建设规划许可证的农村村民自建住宅，宅基地使用权人在开工建设前应当向依法接受委托的镇人民政府申请验线。镇人民政府应当自受理申请之日起十个工作日内进行验线。
> 农村村民在自建住宅建设完工后应当向依法接受委托的镇人民政府申请乡村建设规划许可核实。镇人民政府应当自收到申请之日起十个工作日内进行现场核实。符合乡村建设规划许可证的，镇人民政府应当自现场核实之日起五个工作日内出具规划核实文件。
> 依据本条例第二十六条第一款规定核发乡村建设规划许可证的建设项目，开工验线和规划核实按照国家和省的有关规定执行。
> 宅基地管理

[第 31 条 · 依法受委托的镇政府办理农村村民持证自建住宅的主要期限 · 查看 Lean 形式化](云浮市村庄规划建设管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法受委托的镇政府办理农村村民持证自建住宅的主要期限。受理后十个工作日内验线，收到核实申请后十个工作日内现场核实，符合许可证的现场核实后五个工作日内出具文件。 -/
def verificationTimely (lineDays siteDays issuanceDays : Nat) (conforming : Bool) : Bool :=
  decide (lineDays ≤ 10) && decide (siteDays ≤ 10) &&
    (!conforming || decide (issuanceDays ≤ 5))

theorem issuanceLimit (days : Nat) :
    verificationTimely 10 10 days true = decide (days ≤ 5) := by
  simp [verificationTimely]

example : verificationTimely 10 10 5 true = true := by decide
example : verificationTimely 10 10 6 true = false := by decide
```

</details>

> 第三十八条　农村集体经济组织及其成员可以采取自营、出租、入股、合作等方式盘活利用农村闲置宅基地和闲置住宅，但不得侵害他人合法的宅基地权益。
> 村庄公共建设保障和促进

[第 38 条 · 闲置宅基地和闲置住宅盘活中的权利保护 · 查看 Lean 形式化](云浮市村庄规划建设管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置宅基地和闲置住宅盘活中的权利保护。农村集体经济组织及其成员采取列举方式利用时不得侵害他人合法宅基地权益。 -/
def listedActivationPermitted (eligible listedMethod infringes : Bool) : Bool :=
  eligible && listedMethod && !infringes

theorem rightsStillProtected : listedActivationPermitted true true true = false := by decide

example : listedActivationPermitted true true false = true := by decide
example : listedActivationPermitted false true false = false := by decide
```

</details>

### [云浮市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十一条　农村生活垃圾收集点的建设，由村民委员会根据村民聚居区的分布情况和农村生活垃圾分类收集的实际需要等情况，按照生活垃圾分类标准和就近便利原则提出有害垃圾专门收集点、体积较大废弃物品专门收集点和厨余垃圾、其他垃圾收集点等的设置方案，由县（市、区）人民政府环境卫生主管部门和生活垃圾分类投放管理责任人按照相关规划、国家和省的有关技术标准和要求科学合理设置。

[第 21 条 · 农村生活垃圾收集点的设点程序 · 查看 Lean 形式化](云浮市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村生活垃圾收集点的设点程序。区分村民委员会提出方案与县级环境卫生主管部门、投放管理责任人设置收集点。 -/
def villageSiteProposal (villageCommittee hazardous bulky foodWaste otherWaste : Bool) : Bool :=
  villageCommittee && hazardous && bulky && foodWaste && otherWaste

def compliantRuralSiteSetup (proposal sanitationDepartment responsibleManager planning standards : Bool) : Bool :=
  proposal && sanitationDepartment && responsibleManager && planning && standards

theorem villageProposalWithRequiredPointTypes (sanitationDepartment responsibleManager planning standards : Bool) :
    compliantRuralSiteSetup (villageSiteProposal true true true true true)
      sanitationDepartment responsibleManager planning standards =
        (sanitationDepartment && responsibleManager && planning && standards) := rfl

example : compliantRuralSiteSetup (villageSiteProposal true true true true true) true true true true = true := rfl
example : compliantRuralSiteSetup (villageSiteProposal true true false true true) true true true true = false := rfl
example : compliantRuralSiteSetup (villageSiteProposal true true true true true) true false true true = false := rfl
```

</details>

### [云浮市畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十三条　染疫畜禽以及染疫畜禽排泄物、染疫畜禽产品、病死或者死因不明的畜禽尸体等病害畜禽养殖废弃物，应当按照国家和省有关动物防疫的规定进行无害化处理，不得随意处置。

[第 23 条 · 第二十三条，病害畜禽养殖废弃物的处置义务 · 查看 Lean 形式化](云浮市畜禽养殖污染防治条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条，病害畜禽养殖废弃物的处置义务。对属于本条的废弃物，处置须符合国家及省有关动物防疫规定的无害化要求，并且不得随意处置。具体法定要求由外部规范确定。 -/
def article23Complies (covered treatedAsRequired arbitrarilyDisposed : Bool) : Prop :=
  covered = true → treatedAsRequired = true ∧ arbitrarilyDisposed = false

theorem article23_review_iff (treatedAsRequired arbitrarilyDisposed : Bool) :
    article23Complies true treatedAsRequired arbitrarilyDisposed ↔
      treatedAsRequired = true ∧ arbitrarilyDisposed = false := by
  simp [article23Complies]

example : article23Complies true true false := by
  exact (article23_review_iff true false).mpr ⟨rfl, rfl⟩

example : ¬ article23Complies true false false := by
  intro h
  cases (article23_review_iff false false).mp h |>.1

example : ¬ article23Complies true true true := by
  intro h
  cases (article23_review_iff true true).mp h |>.2
```

</details>

> 第三十三条　本条例所称的以上、以下包含本数。

[第 33 条 · 条例所用数值界限 · 查看 Lean 形式化](云浮市畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例所用数值界限。“以上”和“以下”分别表示含本数的下界和上界。 -/
def atOrAbove (value boundary : Nat) : Prop := boundary ≤ value

def atOrBelow (value boundary : Nat) : Prop := value ≤ boundary

theorem bothBoundsIncludeTheStatedNumber (boundary : Nat) :
    atOrAbove boundary boundary ∧ atOrBelow boundary boundary :=
  ⟨Nat.le_refl boundary, Nat.le_refl boundary⟩

example : atOrAbove 8 8 ∧ atOrBelow 8 8 := bothBoundsIncludeTheStatedNumber 8
example : ¬ atOrAbove 7 8 := by unfold atOrAbove; decide
example : ¬ atOrBelow 9 8 := by unfold atOrBelow; decide
```

</details>

### [云浮市石材生产加工污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十六条　石材生产加工经营者排放水污染物，不得超过国家或者地方规定的水污染物排放标准和重点水污染物排放总量控制指标。

[第 26 条 · 水污染物排放上限 · 查看 Lean 形式化](云浮市石材生产加工污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水污染物排放上限。对适用的排放标准和重点污染物排放总量控制指标分别核对，均不得超限 -/
def withinWaterDischargeLimits
    (measured concentrationLimit keyPollutantTotal totalLimit : Nat) : Prop :=
  measured ≤ concentrationLimit ∧ keyPollutantTotal ≤ totalLimit

theorem bothLimitsMayBeMetExactly (standard quota : Nat) :
    withinWaterDischargeLimits standard standard quota quota :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : withinWaterDischargeLimits 5 5 12 12 := by
  unfold withinWaterDischargeLimits
  decide
example : ¬withinWaterDischargeLimits 4 5 13 12 := by
  unfold withinWaterDischargeLimits
  decide
```

</details>

### [云浮市磨刀山遗址保护条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d)

索引公布日 2025-01-15，施行日 2025-01-15。

> 第六条　磨刀山遗址保护管理机构负责磨刀山遗址保护管理的具体工作，应当履行以下职责：
> （一）协助编制并组织实施保护规划；
> （二）建立健全保护管理的规章制度；
> （三）对遗址进行日常保养、维护，监测遗址本体以及周边环境；
> （四）建立健全遗址记录档案；
> （五）配合开展考古发掘工作；
> （六）对保护范围和建设控制地带内的规划建设项目提出意见；
> （七）加强日常安全防范，编制应急预案并组织实施；
> （八）组织出土文物的征集、收藏工作；
> （九）组织开展展示利用、学术研究、宣传教育和交流合作；
> （十）建立健全志愿服务制度，并为志愿服务活动提供便利和保障；
> （十一）协助查处破坏磨刀山遗址以及保护设施的违法行为；
> （十二）其他保护管理相关工作。

[第 6 条 · 保护管理机构的制度与记录职责 · 查看 Lean 形式化](云浮市磨刀山遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护管理机构的制度与记录职责。建立健全管理规章和遗址记录档案。 -/
def institutionsComplete (rules records : Bool) : Bool :=
  rules && records

theorem recordsRequired : institutionsComplete true false = false := by decide

example : institutionsComplete true true = true := by decide
example : institutionsComplete false true = false := by decide
```

</details>

### [云浮市郁南无核黄皮产业促进条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a)

索引公布日 2025-12-18，施行日 2026-01-01。

> 第十一条　市、郁南县人民政府应当促进郁南无核黄皮产业科技创新，推动产学研用协同发展。鼓励和支持郁南无核黄皮生产经营者与高等院校、科研机构共同建设重点实验室、工程技术研究中心、专家工作站等科研平台，开展郁南无核黄皮苗木繁育、种植、保鲜、加工、贮藏、运输、中药应用研究开发等领域的关键技术以及设备、产品的研发和推广。

[第 11 条 · 市和郁南县政府的产业工作职责 · 查看 Lean 形式化](云浮市郁南无核黄皮产业促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和郁南县政府的产业工作职责。促进产业科技创新并推动产学研用协同发展。 -/
def innovationDuties (innovation cooperation : Bool) : Bool :=
  innovation && cooperation

theorem collaborationAlsoRequired : innovationDuties true false = false := by decide

example : innovationDuties true true = true := by decide
example : innovationDuties false true = false := by decide
```

</details>

> 第十三条　市、郁南县人民政府可以按照国家有关规定设立郁南无核黄皮产业发展基金，引导和鼓励社会资本投入，扶持生产经营者发展，加强对重大病虫疫情、气象灾害和价格异常剧烈波动等风险的应对，促进产业升级发展。
> 鼓励银行等金融机构针对郁南无核黄皮产业特点，创新推出普惠金融产品，优化金融服务方式，简化贷款审批流程，增加信贷投放，降低综合融资成本。
> 鼓励保险机构根据郁南无核黄皮产业发展的需要，开发郁南无核黄皮气象指数保险等保险品种，帮助郁南无核黄皮生产经营者提升抵御风险能力。支持郁南无核黄皮生产经营者参加政策性保险或者商业保险。

[第 13 条 · 产业发展基金的设立条件 · 查看 Lean 形式化](云浮市郁南无核黄皮产业促进条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业发展基金的设立条件。市、郁南县人民政府可按照国家有关规定设立产业发展基金。 -/
def fundEstablishmentAllowed (designatedGovernment nationalRulesSatisfied : Bool) : Bool :=
  designatedGovernment && nationalRulesSatisfied

theorem nationalRulesApply : fundEstablishmentAllowed true false = false := by decide

example : fundEstablishmentAllowed true true = true := by decide
example : fundEstablishmentAllowed false true = false := by decide
```

</details>

> 第十五条　从事郁南无核黄皮苗木生产、经营的单位和个人，应当依法取得林草种子生产经营许可证。
> 销售的郁南无核黄皮苗木应当符合国家或者行业标准，附有符合法定标注内容的标签和使用说明，标签和使用说明内容应当与销售的苗木相符。调运郁南无核黄皮苗木，应当依法取得植物检疫证书。

[第 15 条 · 苗木生产经营许可及销售标注要求 · 查看 Lean 形式化](云浮市郁南无核黄皮产业促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 苗木生产经营许可及销售标注要求。依法持有生产经营许可证，销售时符合国家或者行业标准，附有法定内容标签和使用说明且与苗木相符。 -/
def seedlingSaleRequirements (licensed meetsStandard legalDocuments matchGoods : Bool) : Bool :=
  licensed && meetsStandard && legalDocuments && matchGoods

theorem saleDocumentsMustMatch : seedlingSaleRequirements true true true false = false := by decide

example : seedlingSaleRequirements true true true true = true := by decide
example : seedlingSaleRequirements false true true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [云浮市全民阅读促进条例](原文/云浮市全民阅读促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](云浮市全民阅读促进条例.lean#L11) · [第 4 条 · 并列义务](条文补录401.lean#L15) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 9 条 · 健全或完善事项](条文补录1601.lean#L38) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 并列四项任务](条文补录1101.lean#L13) · [第 17 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 并列三项任务](条文补录1101.lean#L26) · [第 20 条 · 并列三项任务](条文补录1101.lean#L39) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务](行为规范001.lean#L35) · [第 25 条 · 义务](行为规范001.lean#L39) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 28 条 · 何时开始施行](条文补录001.lean#L14) |
| [云浮市制定地方性法规条例](原文/云浮市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6) | 75 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L46) · [第 10 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 11 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 12 条 · 办理管理主体](条文补录2201.lean#L12) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 报告报送要求](条文补录2401.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L15) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 职责分工事项](条文补录801.lean#L26) · [第 20 条 · 义务](行为规范001.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L58) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 23 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 27 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 28 条 · 派员职责核对](条文补录2801.lean#L13) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 32 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 可选申请及提议](条文补录3101.lean#L54) · [第 38 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 39 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 41 条 · 派员职责核对](条文补录2801.lean#L26) · [第 42 条 · 条件义务](条文补录401.lean#L41) · [第 43 条 · 过半数](条文补录101.lean#L26) · [44](云浮市制定地方性法规条例.lean#L13) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 报告报送要求](条文补录2401.lean#L37) · [第 47 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 48 条 · 表决前撤回程序核对](条文补录3901.lean#L57) · [第 49 条 · 过半数](条文补录101.lean#L39) · [第 50 条 · 可选决策程序](条文补录3101.lean#L82) · [第 51 条 · 可选办理方式](条文补录3101.lean#L96) · [第 52 条 · 可选决策程序](条文补录3101.lean#L110) · [第 53 条 · 报告报送要求](条文补录2401.lean#L50) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [第 55 条 · 日数余量](条文补录001.lean#L27) · [第 56 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 57 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 58 条 · 会同职责核对](条文补录2801.lean#L39) · [第 59 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 60 条 · 日数余量](条文补录001.lean#L40) · [第 61 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 62 条 · 并列行为核对](条文补录2301.lean#L12) · [第 63 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 64 条 · 条件义务](条文补录401.lean#L67) · [第 65 条 · 报告报送要求](条文补录2401.lean#L63) · [第 66 条 · 义务](行为规范001.lean#L62) · [第 67 条 · 报告报送要求](条文补录2401.lean#L76) · [第 68 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 69 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 70 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 71 条 · 可选决策程序](条文补录3101.lean#L138) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 73 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 74 条 · 加强工作](条文补录1701.lean#L12) · [第 75 条 · 何时开始施行](条文补录14201.lean#L14) |
| [云浮市排水与污水处理条例](原文/云浮市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 村居委员会职责](条文补录701.lean#L27) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 7 条 · 并列三项任务](条文补录1101.lean#L117) · [第 8 条 · 义务](行为规范001.lean#L107) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L111) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 12 条 · 并列行为核对](条文补录2301.lean#L54) · [第 13 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L115) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 16 条 · 并列义务](条文补录401.lean#L106) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 21 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 22 条 · 并列三项任务](条文补录1101.lean#L130) · [第 23 条 · 日数余量](条文补录001.lean#L265) · [第 24 条 · 义务](行为规范001.lean#L119) · [第 25 条 · 条件禁止](条文补录401.lean#L119) · [第 26 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 任一情形](条文补录001.lean#L279) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 30 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 31 条 · 义务](行为规范001.lean#L123) · [第 32 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 33 条 · 义务](行为规范001.lean#L127) · [第 34 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 35 条 · 办理管理主体](条文补录2201.lean#L25) · [第 36 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 37 条 · 并列两项任务](条文补录1101.lean#L143) · [第 38 条 · 立即办理](条文补录1201.lean#L91) · [第 39 条 · 会同分工核对](条文补录4401.lean#L12) · [40](云浮市排水与污水处理条例.lean#L11) · [41](云浮市排水与污水处理条例.lean#L33) · [第 42 条 · 并列义务](条文补录401.lean#L132) · [第 43 条 · 可选办理方式](条文补录3101.lean#L180) · [第 44 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 45 条 · 条件许可行为](条文补录901.lean#L25) · [第 46 条 · 办理依据核对](条文补录3801.lean#L26) · [第 47 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L54) · [49](云浮市排水与污水处理条例.lean#L53) · [第 50 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 51 条 · 罚款区间](条文补录001.lean#L296) · [第 52 条 · 罚款区间](条文补录001.lean#L309) · [第 53 条 · 罚款区间](数值规则.lean#L28) · [第 54 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 55 条 · 法律法规转致](条文补录1001.lean#L39) · [第 56 条 · 何时开始施行](条文补录14201.lean#L28) |
| [云浮市文明行为促进条例](原文/云浮市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L63) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 村居委员会职责](条文补录701.lean#L40) · [第 8 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [11](云浮市文明行为促进条例.lean#L11) · [12](云浮市文明行为促进条例.lean#L33) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 首项核对政策支持](条文补录17501.lean#L12) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 18 条 · 并列四项任务](条文补录1101.lean#L156) · [第 19 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 20 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 23 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 24 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 报告报送要求](条文补录2401.lean#L89) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L82) · [第 28 条 · 条件义务](条文补录401.lean#L158) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 30 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 31 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 32 条 · 罚款区间](数值规则.lean#L41) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L322) |
| [云浮市暴雨灾害防御条例](原文/云浮市暴雨灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132) | 40 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L80) · [第 3 条 · 层级职责核对](条文补录4701.lean#L28) · [第 4 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 5 条 · 主体许可行为](条文补录901.lean#L38) · [第 6 条 · 并列义务](条文补录401.lean#L171) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 8 条 · 并列两项任务](条文补录1101.lean#L169) · [第 9 条 · 组织活动](条文补录1701.lean#L64) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 周期办理](条文补录1201.lean#L130) · [第 12 条 · 并列义务](条文补录401.lean#L184) · [第 13 条 · 义务](行为规范001.lean#L138) · [第 14 条 · 并列两项任务](条文补录1101.lean#L182) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 村居委员会职责](条文补录701.lean#L53) · [第 17 条 · 并列两项任务](条文补录1101.lean#L195) · [第 18 条 · 义务](行为规范001.lean#L142) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 及时办理](条文补录1201.lean#L143) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 23 条 · 层级履行核对](条文补录4701.lean#L58) · [24](云浮市暴雨灾害防御条例.lean#L35) · [第 25 条 · 适用语境与履行义务](条文补录14403.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L66) · [第 27 条 · 层级履行核对](条文补录4701.lean#L73) · [第 28 条 · 及时办理](条文补录1201.lean#L156) · [第 29 条 · 并列行为核对](条文补录2301.lean#L68) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 31 条 · 并列两项任务](条文补录1101.lean#L208) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 33 条 · 村居委员会职责](条文补录701.lean#L66) · [第 34 条 · 并列两项任务](条文补录1101.lean#L221) · [第 35 条 · 加强工作](条文补录1701.lean#L77) · [第 36 条 · 法律法规转致](条文补录1001.lean#L52) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 38 条 · 罚款上限](条文补录101.lean#L66) · [39](云浮市暴雨灾害防御条例.lean#L11) · [40](施行日期.lean#L1) |
| [云浮市村庄规划建设管理条例](原文/云浮市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 并列两项任务](条文补录1101.lean#L234) · [第 8 条 · 并列四项任务](条文补录1101.lean#L247) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L149) · [11](云浮市村庄规划建设管理条例.lean#L11) · [第 12 条 · 规划方案核对](条文补录1401.lean#L52) · [第 13 条 · 组织实施主体](条文补录2201.lean#L38) · [第 14 条 · 明确事项核对](条文补录3001.lean#L12) · [第 15 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 16 条 · 数量下限](条文补录101.lean#L80) · [第 17 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L54) · [第 19 条 · 义务接收对象核对](条文补录2901.lean#L26) · [20](云浮市村庄规划建设管理条例.lean#L24) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 22 条 · 禁止行为](条文补录001.lean#L335) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 24 条 · 办理程度核对](条文补录2501.lean#L26) · [第 25 条 · 义务](行为规范001.lean#L153) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 数量下限](条文补录101.lean#L92) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 30 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [31](云浮市村庄规划建设管理条例.lean#L38) · [第 32 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 35 条 · 任一情形](条文补录001.lean#L353) · [第 36 条 · 数量下限](条文补录101.lean#L104) · [第 37 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [38](云浮市村庄规划建设管理条例.lean#L57) · [第 39 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 40 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 41 条 · 并列三项任务](条文补录1101.lean#L260) · [第 42 条 · 并列三项任务](条文补录1101.lean#L273) · [第 43 条 · 层级履行核对](条文补录4701.lean#L103) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 45 条 · 组织活动](条文补录1701.lean#L103) · [第 46 条 · 组织职责核对](条文补录2801.lean#L91) · [第 47 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 48 条 · 义务与禁止](条文补录601.lean#L92) · [第 49 条 · 层级履行核对](条文补录4701.lean#L118) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 51 条 · 并列义务](条文补录401.lean#L197) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 53 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 54 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 56 条 · 法律行政法规转致](条文补录1001.lean#L91) · [第 57 条 · 何时开始施行](条文补录001.lean#L373) |
| [云浮市生活垃圾分类管理条例](原文/云浮市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L96) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 层级履行核对](条文补录4701.lean#L133) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 组织开展活动](条文补录1701.lean#L129) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 社会公开](条文补录1201.lean#L182) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 加强工作](条文补录1701.lean#L142) · [第 15 条 · 规定要求核对](条文补录1401.lean#L65) · [第 16 条 · 周期办理](条文补录1201.lean#L195) · [第 17 条 · 并列时效核对](条文补录2301.lean#L82) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 19 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 20 条 · 义务](行为规范001.lean#L16) · [21](云浮市生活垃圾分类管理条例.lean#L11) · [第 22 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 23 条 · 组织职责核对](条文补录2801.lean#L104) · [第 24 条 · 可选行为记录](条文补录9901.lean#L12) · [第 25 条 · 直接负责事项](条文补录801.lean#L131) · [第 26 条 · 数量下限](条文补录101.lean#L121) · [第 27 条 · 并列依据核对](条文补录2301.lean#L96) · [第 28 条 · 条件义务](条文补录401.lean#L210) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 30 条 · 义务](行为规范001.lean#L20) · [第 31 条 · 并列四项任务](条文补录1101.lean#L286) · [第 32 条 · 办理程度核对](条文补录2501.lean#L39) · [第 33 条 · 并列两项任务](条文补录1101.lean#L299) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 35 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 36 条 · 何时开始施行](条文补录14201.lean#L42) |
| [云浮市畜禽养殖污染防治条例](原文/云浮市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L112) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 4 条 · 并列四项任务](条文补录1101.lean#L312) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 条件义务](条文补录401.lean#L223) · [第 7 条 · 条件义务](条文补录401.lean#L236) · [第 8 条 · 并列两项任务](条文补录1101.lean#L325) · [第 9 条 · 主体权利行使](条文补录901.lean#L51) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L130) · [第 12 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 并列行为核对](条文补录2301.lean#L110) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 规定要求核对](条文补录1401.lean#L78) · [第 18 条 · 条件义务](条文补录401.lean#L249) · [第 19 条 · 并列两项任务](条文补录1101.lean#L338) · [第 20 条 · 鼓励支持职责核对](条文补录2801.lean#L143) · [第 21 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L12) · [第 22 条 · 分句条件禁止](条文补录601.lean#L105) · [23](云浮市畜禽养殖污染防治条例.lean#L38) · [第 24 条 · 明示途径核对](条文补录2701.lean#L64) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L28) · [第 26 条 · 村居委员会职责](条文补录701.lean#L92) · [第 27 条 · 如实提供](条文补录1201.lean#L221) · [第 28 条 · 处分对象及认定核对](条文补录14401.lean#L29) · [第 29 条 · 罚款区间](数值规则.lean#L68) · [第 30 条 · 罚款上限](条文补录101.lean#L135) · [第 31 条 · 任一情形](条文补录001.lean#L386) · [第 32 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [33](云浮市畜禽养殖污染防治条例.lean#L11) · [第 34 条 · 何时开始施行](条文补录14402.lean#L14) |
| [云浮市石材生产加工污染防治条例](原文/云浮市石材生产加工污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L160) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L164) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L77) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 11 条 · 规定要求核对](条文补录1401.lean#L91) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 13 条 · 层级履行核对](条文补录4701.lean#L148) · [第 14 条 · 并列四项任务](条文补录1101.lean#L351) · [第 15 条 · 层级履行核对](条文补录4701.lean#L163) · [第 16 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 17 条 · 如实提供](条文补录1201.lean#L234) · [第 18 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 19 条 · 标准规范核对](条文补录1401.lean#L104) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 21 条 · 并列义务](条文补录401.lean#L262) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L143) · [第 24 条 · 义务](行为规范001.lean#L168) · [第 25 条 · 义务](行为规范001.lean#L172) · [26](云浮市石材生产加工污染防治条例.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L176) · [第 28 条 · 义务](行为规范001.lean#L180) · [第 29 条 · 处分对象及认定核对](条文补录14401.lean#L47) · [第 30 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L46) · [第 31 条 · 罚款区间](条文补录001.lean#L405) · [第 32 条 · 罚款区间](条文补录001.lean#L418) · [第 33 条 · 罚款区间](条文补录001.lean#L431) · [第 34 条 · 罚款区间](条文补录001.lean#L444) · [第 35 条 · 责令事项及前提核对](条文补录14401.lean#L65) · [第 36 条 · 罚款区间](条文补录001.lean#L457) · [第 37 条 · 罚款区间](数值规则.lean#L81) · [第 38 条 · 罚款区间](条文补录001.lean#L471) · [第 39 条 · 罚款区间](条文补录001.lean#L484) · [第 40 条 · 分句条件义务](条文补录601.lean#L118) · [第 41 条 · 何时开始施行](条文补录14402.lean#L28) |
| [云浮市磨刀山遗址保护条例](原文/云浮市磨刀山遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 加强工作](条文补录1701.lean#L155) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [6](云浮市磨刀山遗址保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 8 条 · 征求职责核对](条文补录2801.lean#L156) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 14 条 · 分项禁止](条文补录301.lean#L128) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 16 条 · 并列行为核对](条文补录2301.lean#L138) · [第 17 条 · 加强工作](条文补录1701.lean#L168) · [第 18 条 · 义务](行为规范001.lean#L191) · [第 19 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 20 条 · 并列义务](条文补录401.lean#L275) · [第 21 条 · 义务](行为规范001.lean#L195) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 23 条 · 阶段义务](条文补录501.lean#L54) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 26 条 · 并列两项任务](条文补录1101.lean#L364) · [第 27 条 · 并列三项任务](条文补录1101.lean#L377) · [第 28 条 · 罚款区间](数值规则.lean#L94) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 何时开始施行](条文补录14201.lean#L56) |
| [云浮市郁南无核黄皮产业促进条例](原文/云浮市郁南无核黄皮产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 义务](行为规范001.lean#L202) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 5 条 · 义务](行为规范001.lean#L206) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L210) · [第 8 条 · 数量下限](条文补录101.lean#L146) · [第 9 条 · 结合情形核对](条文补录2701.lean#L103) · [第 10 条 · 并列三项任务](条文补录1101.lean#L390) · [11](云浮市郁南无核黄皮产业促进条例.lean#L11) · [第 12 条 · 并列两项任务](条文补录1101.lean#L403) · [13](云浮市郁南无核黄皮产业促进条例.lean#L24) · [第 14 条 · 并列两项任务](条文补录1101.lean#L416) · [15](云浮市郁南无核黄皮产业促进条例.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L214) · [第 17 条 · 义务](行为规范001.lean#L218) · [第 18 条 · 义务](行为规范001.lean#L222) · [第 19 条 · 会同办理](条文补录1201.lean#L247) · [第 20 条 · 义务](行为规范001.lean#L226) · [第 21 条 · 并列两项任务](条文补录1101.lean#L429) · [第 22 条 · 并列两项任务](条文补录1101.lean#L442) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 25 条 · 并列三项任务](条文补录1101.lean#L455) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 27 条 · 条件义务](条文补录401.lean#L288) · [第 28 条 · 分项禁止](条文补录301.lean#L153) · [第 29 条 · 义务](行为规范001.lean#L230) · [第 30 条 · 并列两项任务](条文补录1101.lean#L468) · [第 31 条 · 职责分工事项](条文补录801.lean#L176) · [第 32 条 · 并列义务](条文补录401.lean#L301) · [第 33 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 34 条 · 何时开始施行](条文补录001.lean#L497) |
| [云浮市城市市容和环境卫生管理条例](原文/云浮市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce7194a1f5d8d) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 并列四项任务](条文补录1101.lean#L52) · [第 7 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L69) · [第 9 条 · 依规办理核对](条文补录3801.lean#L12) · [第 10 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 11 条 · 并列行为核对](条文补录2301.lean#L26) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 标准规范核对](条文补录1401.lean#L13) · [第 14 条 · 罚款区间](条文补录001.lean#L53) · [第 15 条 · 罚款区间](条文补录001.lean#L68) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 罚款区间](条文补录001.lean#L83) · [第 18 条 · 罚款区间](条文补录001.lean#L97) · [第 19 条 · 罚款区间](条文补录001.lean#L112) · [第 20 条 · 立即办理](条文补录1201.lean#L13) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 罚款区间](条文补录001.lean#L130) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 24 条 · 及时办理](条文补录1201.lean#L26) · [第 25 条 · 罚款区间](条文补录001.lean#L144) · [第 26 条 · 义务](行为规范001.lean#L73) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 29 条 · 罚款区间](条文补录001.lean#L160) · [第 30 条 · 义务](行为规范001.lean#L77) · [第 31 条 · 免费办理](条文补录1201.lean#L39) · [第 32 条 · 罚款区间](条文补录001.lean#L174) · [第 33 条 · 及时办理](条文补录1201.lean#L52) · [第 34 条 · 罚款区间](条文补录001.lean#L190) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 36 条 · 罚款区间](条文补录001.lean#L205) · [第 37 条 · 罚款区间](条文补录001.lean#L219) · [第 38 条 · 法律法规转致](条文补录1001.lean#L26) · [第 39 条 · 何时开始施行](条文补录001.lean#L239) |
| [云浮市工业园区高质量发展促进条例](原文/云浮市工业园区高质量发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 并列义务](条文补录401.lean#L93) · [第 4 条 · 职责分工事项](条文补录801.lean#L56) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L84) · [第 7 条 · 数量下限](条文补录101.lean#L52) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 义务](行为规范001.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L92) · [第 11 条 · 并列两项任务](条文补录1101.lean#L65) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L96) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L100) · [第 16 条 · 并列两项任务](条文补录1101.lean#L78) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 18 条 · 可选办理依据核对](条文补录14803.lean#L10) · [第 19 条 · 可选办理方式](条文补录3101.lean#L166) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 并列两项任务](条文补录1101.lean#L104) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 统筹职责核对](条文补录2801.lean#L65) · [第 25 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 27 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 30 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 31 条 · 加强工作](条文补录1701.lean#L38) · [第 32 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 33 条 · 推进职责核对](条文补录2801.lean#L78) · [第 34 条 · 何时开始施行](条文补录001.lean#L252) |
| [云浮市优化营商环境条例](原文/云浮市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186df5eea8d6f71) | 待核 | [原文第 67 行](原文/云浮市优化营商环境条例.md?plain=1#L67) · [节选 · 禁止](条文节选.lean#L8) |
| [云浮市革命遗址保护条例](原文/云浮市革命遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818895672101889896a21504cf) | 待核 | [原文第 26 行](原文/云浮市革命遗址保护条例.md?plain=1#L26) · [节选 · 适用范围](条文节选.lean#L33) |

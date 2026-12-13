# 葫芦岛市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **512 条**，0 件条数待核。已开始 12 件，含 437 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [葫芦岛市城市供热条例](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870)

索引公布日 2021-04-12，施行日 2021-06-01。

> 第二十三条　在供热期内，除不可抗力和用户的原因外，供热单位应当保证住宅用户的卧室、起居室（厅）温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。
> 非住宅供用热双方对供热运行期限、温度标准另有约定的，从其约定，但约定应当符合国家标准和规范。

[第 23 条 · 第一款住宅卧室和起居室 · 查看 Lean 形式化](葫芦岛市城市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款住宅卧室和起居室。供热期内，除不可抗力或用户原因外，住宅卧室和起居室全天温度不得低于十八摄氏度 -/
def residentialHeatingMinimumApplies (heatingPeriod forceMajeure userCause : Bool) : Bool :=
  heatingPeriod && !forceMajeure && !userCause

def meetsResidentialHeatingMinimum (heatingPeriod forceMajeure userCause : Bool)
    (dailyMinimumCelsius : Rat) : Bool :=
  !residentialHeatingMinimumApplies heatingPeriod forceMajeure userCause ||
    decide (18 ≤ dailyMinimumCelsius)

theorem residentialTemperatureBoundary :
    meetsResidentialHeatingMinimum true false false 18 = true := by decide

example : meetsResidentialHeatingMinimum true false false 17 = false := by decide
example : meetsResidentialHeatingMinimum true true false 17 = true := by decide
example : meetsResidentialHeatingMinimum true false true 17 = true := by decide
```

</details>

> 第三十八条　供热单位有下列情形之一，供热行政主管部门应当实施应急接管：
> 供热设施存在重大安全隐患，经有关部门催告，拒不消除的；
> （二）供热设施发生重大故障或者事故，无法在规定期限内恢复供热的；
> （三）擅自停业或者歇业的；
> （四）无故中断供热持续四十八小时，或者缩短供热运行期的；
> （五）用户投诉量大，反映问题集中且属实，不能保证安全、稳定、连续供热的；
> （六）供热单位申请被接管的；
> （七）其他严重影响供热公共利益的。

[第 38 条 · 第三、四和六项 · 查看 Lean 形式化](葫芦岛市城市供热条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三、四和六项。擅自停业或歇业、无故中断供热持续四十八小时、缩短运行期或单位申请被接管，均触发应急接管义务 -/
def takeoverRequiredBySelectedGrounds (unauthorizedClosure interruptionWithoutCause
    shortenedPeriod supplierApplication : Bool) (interruptionHours : Nat) : Bool :=
  unauthorizedClosure || (interruptionWithoutCause && decide (48 ≤ interruptionHours)) ||
    shortenedPeriod || supplierApplication

theorem interruptionAt48Hours :
    takeoverRequiredBySelectedGrounds false true false false 48 = true := by decide

example : takeoverRequiredBySelectedGrounds false false false true 0 = true := by decide
example : takeoverRequiredBySelectedGrounds false true false false 47 = false := by decide
example : takeoverRequiredBySelectedGrounds false false false false 48 = false := by decide
```

</details>

### [葫芦岛市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b)

索引公布日 2026-08-19，施行日 2026-08-19。

> 第二十一条　在公共秩序方面，重点治理下列行为：
> （一）在公共场所大声喧哗，不按顺序排队；
> （二）在街道、广场、公园等公共场所开展娱乐、体育活动时，妨碍他人正常生活、学习和工作；
> （三）擅自在居住、办公、营业等场所外设置障碍物，占用公共停车泊位。

[第 21 条 · 第二项 · 查看 Lean 形式化](葫芦岛市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。在公共场所开展娱乐或体育活动，妨碍他人正常生活、学习或工作的，属于重点治理行为 -/
def prioritizedRecreation (publicPlace recreation sports disruptLife disruptStudy disruptWork : Bool) : Bool :=
  publicPlace && (recreation || sports) && (disruptLife || disruptStudy || disruptWork)

theorem publicEntertainmentDisruptingStudy (life work : Bool) :
    prioritizedRecreation true true false life true work = true := by
  cases life <;> cases work <;> decide

example : prioritizedRecreation true false true false false true = true := by decide
example : prioritizedRecreation true true false false false false = false := by decide
example : prioritizedRecreation false true false true true true = false := by decide
```

</details>

> 第二十七条　在文明使用互联网租赁自行车方面，重点治理下列行为：
> （一）使用互联网租赁自行车不按照规定停放；
> （二）互联网租赁自行车运营企业不及时回收故障、破损、废弃的车辆，不及时清理乱停放和重点区域内大面积堆压的车辆。

[第 27 条 · 第二项的车辆回收部分 · 查看 Lean 形式化](葫芦岛市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项的车辆回收部分。互联网租赁自行车运营企业未及时回收故障、破损或废弃车辆的，属于重点治理行为 -/
def prioritizedRecovery (operator faulty damaged discarded timelyRecovery : Bool) : Bool :=
  operator && (faulty || damaged || discarded) && !timelyRecovery

theorem discardedRentalBicycle (faulty damaged : Bool) :
    prioritizedRecovery true faulty damaged true false = true := by
  cases faulty <;> cases damaged <;> decide

example : prioritizedRecovery true false true false false = true := by decide
example : prioritizedRecovery true false true false true = false := by decide
```

</details>

### [葫芦岛市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0)

索引公布日 2024-06-12，施行日 2024-07-01。

> 第十二条　市、县（市）区人民政府住房和城乡建设管理部门应当会同同级公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门和单位，依据停车设施专项规划，组织编制本行政区域的公共停车场年度建设计划，经本级人民政府批准后组织实施。
> 公共停车场年度建设计划应当包括商业街区、居住区、中小学校、大型医院等停车设施供需矛盾突出区域的停车综合改善方案。

[第 12 条 · 批准和实施程序 · 查看 Lean 形式化](葫芦岛市机动车停车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 批准和实施程序。年度建设计划按专项规划会同相关部门编制，经本级政府批准后实施 -/
def annualPlanReady (basedOnSpecialPlan jointlyPrepared approvedByGovernment : Bool) : Bool :=
  basedOnSpecialPlan && jointlyPrepared && approvedByGovernment

theorem annualPlanRequiresApproval (basedOnPlan jointlyPrepared : Bool) :
    annualPlanReady basedOnPlan jointlyPrepared false = false := by
  cases basedOnPlan <;> cases jointlyPrepared <;> decide

example : annualPlanReady true true true = true := by decide
example : annualPlanReady true false true = false := by decide
```

</details>

> 第十三条　待建土地、空闲厂区、边角空地、未移交道路或者其他闲置场所，经土地使用权人同意，可以设置临时公共停车场。
> 设置临时公共停车场，由市、县（市）人民政府组织住房和城乡建设管理、公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门和单位，通过联席会议（或者相关综合协调制度）进行审定，不用办理相关审批手续。

[第 13 条 · 场地及审定程序 · 查看 Lean 形式化](葫芦岛市机动车停车管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场地及审定程序。闲置场地经土地使用权人同意和联席会议或相关综合协调制度审定后，可设置临时公共停车场，该程序无需办理相关审批手续 -/
def temporaryParkingReady (idleSite consent jointReview coordinationReview : Bool) : Bool :=
  idleSite && consent && (jointReview || coordinationReview)

theorem temporaryParkingRequiresConsent (idleSite jointReview coordinationReview : Bool) :
    temporaryParkingReady idleSite false jointReview coordinationReview = false := by
  cases idleSite <;> cases jointReview <;> cases coordinationReview <;> decide

example : temporaryParkingReady true true false true = true := by decide
example : temporaryParkingReady true true false false = false := by decide
```

</details>

> 第二十八条　因法定节假日、举办大型群众性活动等原因，停车设施不能满足社会停车需求时，公安机关交通管理部门可以设置临时公共停车区域，也可以协调国家机关、企事业单位临时向社会公众开放停车设施。

[第 28 条 · 法定节假日和大型群众性活动 · 查看 Lean 形式化](葫芦岛市机动车停车管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定节假日和大型群众性活动。因法定节假日或举办大型群众性活动导致停车设施无法满足社会停车需求时，交管部门可临时设置公共停车区域或协调临时开放停车设施 -/
def temporaryParkingMeasures (holiday largeEvent insufficientDueToOccasion : Bool) : Bool :=
  (holiday || largeEvent) && insufficientDueToOccasion

theorem holidayAloneDoesNotTrigger :
    temporaryParkingMeasures true false false = false := by decide

example : temporaryParkingMeasures false true true = true := by decide
example : temporaryParkingMeasures false false true = false := by decide
```

</details>

> 第三十条　下列区域禁止停车：
> （一）在设有禁停标志、标线的路段，在机动车道与非机动车道、人行道之间设有隔离设施的路段以及人行横道、施工地段；
> （二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
> （三）公共汽车站、急救站、加油站、加气站、消防栓或者消防队（站）门前以及距离上述地点三十米以内的路段，除使用上述设施的以外；
> （四）法律、法规规定的其他禁止停车的区域。

[第 30 条 · 第三项的距离门槛和设施使用例外 · 查看 Lean 形式化](葫芦岛市机动车停车管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项的距离门槛和设施使用例外。第三项所列设施门前及三十米以内的路段禁止停车，使用相关设施的除外 -/
def parkingForbiddenNearFacility (meters : Nat) (usingFacility : Bool) : Bool :=
  decide (meters ≤ 30) && !usingFacility

theorem thirtyMeterBoundary :
    parkingForbiddenNearFacility 30 false = true := by decide

example : parkingForbiddenNearFacility 0 false = true := by decide
example : parkingForbiddenNearFacility 31 false = false := by decide
example : parkingForbiddenNearFacility 30 true = false := by decide
```

</details>

### [葫芦岛市渔港和海洋渔业船舶管理条例](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370)

索引公布日 2023-06-14，施行日 2023-08-01。

> 第六条　市、县（市）区人民政府应当建立"三无"船舶的联合认定机制，成立联合认定小组。需要联合认定涉渔"三无"船舶的，联合认定小组应当对船舶进行资料审核、实物勘验和数据比对，经过集体讨论后形成勘验报告，出具联合认定意见。

[第 6 条 · 联合认定程序 · 查看 Lean 形式化](葫芦岛市渔港和海洋渔业船舶管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合认定程序。需联合认定的涉渔三无船舶，经资料审核、实物勘验和数据比对后，由联合认定小组集体讨论、形成勘验报告并出具意见 -/
def jointDeterminationProcedure
    (documentReview physicalInspection comparison deliberation report opinion : Bool) : Bool :=
  documentReview && physicalInspection && comparison && deliberation && report && opinion

theorem jointDeterminationNeedsDeliberation (report opinion : Bool) :
    jointDeterminationProcedure true true true false report opinion = false := by
  cases report <;> cases opinion <;> decide

example : jointDeterminationProcedure true true true true true true = true := by decide
example : jointDeterminationProcedure true true false true true true = false := by decide
```

</details>

> 第三十二条　涉渔"三无"船舶在海上航行、停泊的，由有关主管部门没收船舶，并可以对船舶所有者处船价二倍以下罚款。
> 本条第一款规定以外的"三无"船舶在海上航行、停泊的，由有关主管部门依照法律、法规和国家规定处理。

[第 32 条 · 第一款 · 查看 Lean 形式化](葫芦岛市渔港和海洋渔业船舶管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。涉渔三无船舶在海上航行或停泊的，由有关主管部门没收船舶，并可对所有者处船价二倍以下罚款 -/
def vesselConfiscation (fisheryThreeNo sailingAtSea mooredAtSea : Bool) : Bool :=
  fisheryThreeNo && (sailingAtSea || mooredAtSea)

def ownerFineWithinLimit (fisheryThreeNo sailingAtSea mooredAtSea : Bool)
    (vesselValue proposedFine : Nat) : Bool :=
  vesselConfiscation fisheryThreeNo sailingAtSea mooredAtSea &&
    decide (proposedFine ≤ 2 * vesselValue)

theorem twiceVesselValueWithinLimit (value : Nat) :
    ownerFineWithinLimit true false true value (2 * value) = true := by
  simp [ownerFineWithinLimit, vesselConfiscation]

example : ownerFineWithinLimit true true false 100 200 = true := by decide
example : ownerFineWithinLimit true true false 100 201 = false := by decide
example : ownerFineWithinLimit false true false 100 200 = false := by decide
```

</details>

### [葫芦岛市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c)

索引公布日 2024-12-10。

> 第三十二条　本条例自2025年1月1日起施行。

[第 32 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20250101 day

theorem boundary : ¬ started 20241231 ∧ started 20250101 := by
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
| [葫芦岛市城市供热条例](原文/葫芦岛市城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c54c47340870) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 5 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L70) · [第 7 条 · 义务](行为规范001.lean#L74) · [第 8 条 · 分句条件义务](条文补录601.lean#L27) · [第 9 条 · 并列行为核对](条文补录2301.lean#L40) · [第 10 条 · 条件禁止](条文补录401.lean#L67) · [第 11 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 提前量](条文补录101.lean#L64) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 普遍禁止](条文补录701.lean#L14) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 21 条 · 条件义务](条文补录401.lean#L106) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L54) · [23](葫芦岛市城市供热条例.lean#L11) · [第 24 条 · 数量下限](条文补录101.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L78) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 28 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L82) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 31 条 · 日数余量](条文补录001.lean#L31) · [第 32 条 · 禁止行为](条文补录001.lean#L48) · [第 33 条 · 分项禁止](条文补录301.lean#L30) · [第 34 条 · 义务与禁止](条文补录601.lean#L53) · [第 35 条 · 期限余量](数值规则.lean#L11) · [第 36 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L66) · [38](葫芦岛市城市供热条例.lean#L32) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 40 条 · 层级履行核对](条文补录4701.lean#L13) · [第 41 条 · 日数余量](条文补录001.lean#L66) · [第 46 条 · 条件许可行为](条文补录901.lean#L77) · [第 47 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) |
| [葫芦岛市文明行为促进条例](原文/葫芦岛市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 办理程度核对](条文补录2501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L112) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 17 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 19 条 · 义务](行为规范001.lean#L116) · [第 20 条 · 义务](行为规范001.lean#L120) · [21](葫芦岛市文明行为促进条例.lean#L11) · [27](葫芦岛市文明行为促进条例.lean#L30) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 29 条 · 并列两项任务](条文补录1101.lean#L13) · [第 30 条 · 并列两项任务](条文补录1101.lean#L26) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 义务](行为规范001.lean#L124) · [第 34 条 · 义务](行为规范001.lean#L128) · [第 35 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 36 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 37 条 · 主体权利行使](条文补录901.lean#L90) · [第 38 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 39 条 · 责任转致核对](条文补录3301.lean#L12) · [第 40 条 · 罚款区间](数值规则.lean#L25) · [第 41 条 · 罚款区间](条文补录001.lean#L138) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 43 条 · 任一情形](条文补录001.lean#L152) |
| [葫芦岛市机动车停车管理条例](原文/葫芦岛市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7b7c9ba0cc0) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [12](葫芦岛市机动车停车管理条例.lean#L11) · [13](葫芦岛市机动车停车管理条例.lean#L27) · [第 16 条 · 义务](行为规范001.lean#L135) · [第 17 条 · 条件义务](条文补录401.lean#L158) · [第 18 条 · 组织活动](条文补录1701.lean#L12) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L171) · [第 21 条 · 期限余量](数值规则.lean#L38) · [第 22 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L70) · [第 24 条 · 分句条件禁止](条文补录601.lean#L170) · [第 25 条 · 分句条件义务](条文补录601.lean#L183) · [第 26 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 27 条 · 义务](行为规范001.lean#L139) · [28](葫芦岛市机动车停车管理条例.lean#L43) · [30](葫芦岛市机动车停车管理条例.lean#L57) · [第 32 条 · 分项义务](条文补录301.lean#L93) · [第 33 条 · 分项义务](条文补录301.lean#L114) · [第 34 条 · 责任转致核对](条文补录3301.lean#L26) · [第 35 条 · 责令事项核对](条文补录2601.lean#L12) · [第 37 条 · 施行日](条文补录001.lean#L170) |
| [葫芦岛市渔港和海洋渔业船舶管理条例](原文/葫芦岛市渔港和海洋渔业船舶管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018944be21ce1370) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L189) · [第 3 条 · 并列五项任务](条文补录1101.lean#L65) · [6](葫芦岛市渔港和海洋渔业船舶管理条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L176) · [第 8 条 · 规划方案核对](条文补录1401.lean#L91) · [第 9 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 10 条 · 义务](行为规范001.lean#L180) · [第 11 条 · 义务](行为规范001.lean#L184) · [第 12 条 · 义务](行为规范001.lean#L188) · [第 13 条 · 义务](行为规范001.lean#L192) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 15 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 16 条 · 日数余量](条文补录001.lean#L196) · [第 17 条 · 阶段义务](条文补录501.lean#L80) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 19 条 · 未办手续禁止分支](条文补录3501.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L196) · [第 22 条 · 义务](行为规范001.lean#L200) · [第 23 条 · 两项禁止](条文补录601.lean#L196) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 27 条 · 义务](行为规范001.lean#L204) · [第 28 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 31 条 · 责任转致核对](条文补录3301.lean#L40) · [32](葫芦岛市渔港和海洋渔业船舶管理条例.lean#L27) · [第 33 条 · 罚款区间](数值规则.lean#L75) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 施行日](条文补录001.lean#L211) |
| [葫芦岛市人民代表大会及其常务委员会立法条例](原文/葫芦岛市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b) | 86 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 主体许可行为](条文补录901.lean#L12) · [第 9 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 10 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 义务](行为规范001.lean#L51) · [第 13 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 14 条 · 报告报送要求](条文补录2401.lean#L11) · [第 15 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 17 条 · 任一情形](条文补录001.lean#L14) · [第 19 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 20 条 · 书面方式](条文补录1201.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L55) · [第 22 条 · 条件许可行为](条文补录901.lean#L25) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 24 条 · 征求职责核对](条文补录2801.lean#L26) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L39) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 36 条 · 过半数](条文补录101.lean#L13) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 条件义务](条文补录401.lean#L41) · [第 39 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 40 条 · 并列行为核对](条文补录2301.lean#L12) · [第 41 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 43 条 · 阶段义务](条文补录501.lean#L15) · [第 44 条 · 条件许可行为](条文补录901.lean#L51) · [第 45 条 · 派员职责核对](条文补录2801.lean#L52) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 47 条 · 分句条件义务](条文补录601.lean#L14) · [第 48 条 · 阶段义务](条文补录501.lean#L28) · [第 49 条 · 报告报送要求](条文补录2401.lean#L24) · [第 50 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 51 条 · 数量下限](条文补录101.lean#L26) · [第 52 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 53 条 · 并列行为核对](条文补录2301.lean#L26) · [第 54 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 55 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 56 条 · 过半数](条文补录101.lean#L37) · [第 57 条 · 可选决策程序](条文补录3101.lean#L68) · [第 58 条 · 可选决策程序](条文补录3101.lean#L82) · [第 59 条 · 可选办理方式](条文补录3101.lean#L96) · [第 60 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 61 条 · 及时办理](条文补录1201.lean#L26) · [第 62 条 · 登记备案要求](条文补录2401.lean#L37) · [第 63 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 65 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 66 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 68 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 69 条 · 过半数](条文补录101.lean#L50) · [第 71 条 · 义务](行为规范001.lean#L59) · [第 72 条 · 可选行为记录](条文补录9901.lean#L12) · [第 73 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 74 条 · 义务](行为规范001.lean#L63) · [第 77 条 · 报告报送要求](条文补录2401.lean#L50) · [第 78 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 79 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 80 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 81 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 83 条 · 条件义务](条文补录401.lean#L54) · [第 84 条 · 条件许可行为](条文补录901.lean#L64) · [第 85 条 · 许可条件与完整事项](条文补录2101.lean#L38) |
| [葫芦岛市城市市容和环境卫生管理条例](原文/葫芦岛市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 权利行使对象核对](条文补录2901.lean#L54) · [第 8 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 规划方案核对](条文补录1401.lean#L39) · [第 12 条 · 禁止行为](条文补录001.lean#L81) · [第 13 条 · 义务](行为规范001.lean#L89) · [第 14 条 · 禁止](行为规范001.lean#L93) · [第 15 条 · 分句条件义务](条文补录601.lean#L92) · [第 16 条 · 并列公开核对](条文补录2301.lean#L54) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 条件义务](条文补录401.lean#L132) · [第 19 条 · 普遍禁止](条文补录701.lean#L27) · [第 20 条 · 并列义务](条文补录401.lean#L145) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 按明文援引核对办理](条文补录9401.lean#L69) · [第 23 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 24 条 · 禁止行为](条文补录001.lean#L100) · [第 25 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 普遍禁止](条文补录701.lean#L40) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 30 条 · 制定编制主体](条文补录2201.lean#L25) · [第 31 条 · 普遍义务](条文补录701.lean#L53) · [第 32 条 · 义务](行为规范001.lean#L97) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 34 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 36 条 · 禁止行为](条文补录001.lean#L117) · [第 37 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 38 条 · 义务](行为规范001.lean#L101) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 40 条 · 分句条件义务](条文补录601.lean#L144) · [第 41 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 44 条 · 法律法规转致](条文补录1001.lean#L26) · [第 45 条 · 义务](行为规范001.lean#L105) |
| [葫芦岛市殡葬管理条例](原文/葫芦岛市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b8f406e8a) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L137) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 加强工作](条文补录1701.lean#L38) · [第 7 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 8 条 · 明示途径核对](条文补录2701.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L146) · [第 10 条 · 并列依据核对](条文补录2301.lean#L68) · [第 12 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 13 条 · 数量上限](条文补录101.lean#L91) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 16 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 数量上限](条文补录101.lean#L102) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L150) · [第 27 条 · 倍数罚款](条文补录101.lean#L117) · [第 28 条 · 倍数罚款](条文补录101.lean#L131) · [第 29 条 · 罚款区间](数值规则.lean#L61) · [第 30 条 · 限期指令核对](条文补录2601.lean#L26) · [第 31 条 · 倍数罚款](条文补录101.lean#L145) · [第 33 条 · 同版引条前件](条文补录10201.lean#L12) · [第 34 条 · 限期指令核对](条文补录2601.lean#L40) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 法律法规转致](条文补录1001.lean#L78) · [第 38 条 · 施行日](条文补录001.lean#L183) |
| [葫芦岛市海绵城市建设管理条例](原文/葫芦岛市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L153) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 9 条 · 规划方案核对](条文补录1401.lean#L65) · [第 10 条 · 明确事项核对](条文补录3001.lean#L12) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 13 条 · 义务](行为规范001.lean#L157) · [第 14 条 · 规定要求核对](条文补录1401.lean#L78) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L161) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 18 条 · 义务](行为规范001.lean#L165) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 20 条 · 阶段义务](条文补录501.lean#L67) · [第 22 条 · 分项义务](条文补录301.lean#L169) · [第 23 条 · 禁止](行为规范001.lean#L169) · [第 24 条 · 办理程度核对](条文补录2501.lean#L52) · [第 25 条 · 并列两项任务](条文补录1101.lean#L39) · [第 26 条 · 并列四项任务](条文补录1101.lean#L52) · [第 27 条 · 法律法规转致](条文补录1001.lean#L91) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L117) · [32](施行日期.lean#L1) |
| [葫芦岛市生活垃圾分类管理条例](原文/葫芦岛市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d860d3600534) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 7 条 · 属地管辖及办理职责核对](条文补录8401.lean#L26) · [第 8 条 · 村居委员会职责](条文补录701.lean#L131) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 条件义务](条文补录401.lean#L184) · [第 14 条 · 普遍义务](条文补录701.lean#L144) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [第 16 条 · 适应关系核对](条文补录2701.lean#L38) · [第 17 条 · 县级以上职责](条文补录701.lean#L157) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 19 条 · 条件禁止](条文补录401.lean#L197) · [第 20 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L24) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 24 条 · 分项义务](条文补录301.lean#L205) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 29 条 · 条件义务](条文补录401.lean#L210) · [第 30 条 · 提前量](条文补录101.lean#L159) · [第 31 条 · 普遍禁止](条文补录701.lean#L170) · [第 32 条 · 分项义务](条文补录301.lean#L227) · [第 34 条 · 分句条件义务](条文补录601.lean#L235) · [第 35 条 · 义务](行为规范001.lean#L28) · [第 36 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 37 条 · 义务](行为规范001.lean#L32) · [第 38 条 · 鼓励事项](条文补录1501.lean#L40) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 41 条 · 义务](行为规范001.lean#L36) · [第 42 条 · 义务](行为规范001.lean#L40) · [第 43 条 · 义务](行为规范001.lean#L44) · [第 44 条 · 分句条件义务](条文补录601.lean#L248) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 46 条 · 法律法规转致](条文补录1001.lean#L156) |
| [葫芦岛市电动自行车管理条例](原文/葫芦岛市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L117) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 标准规范核对](条文补录1401.lean#L130) · [第 8 条 · 分项义务](条文补录301.lean#L251) · [第 9 条 · 分项义务](条文补录301.lean#L271) · [第 10 条 · 分项禁止](条文补录301.lean#L289) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 12 条 · 鼓励事项](条文补录1501.lean#L54) · [第 14 条 · 日数余量](条文补录001.lean#L224) · [第 15 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L211) · [第 17 条 · 期限余量](数值规则.lean#L88) · [第 18 条 · 条件义务](条文补录401.lean#L223) · [第 19 条 · 日数余量](条文补录001.lean#L239) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 年满周岁](条文补录101.lean#L178) · [第 22 条 · 分项义务](条文补录301.lean#L312) · [第 23 条 · 分项义务](条文补录301.lean#L337) · [第 24 条 · 禁止行为](条文补录001.lean#L258) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 鼓励事项](条文补录1501.lean#L68) · [第 27 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 29 条 · 规定要求核对](条文补录1401.lean#L143) · [第 30 条 · 条件义务](条文补录401.lean#L249) · [第 31 条 · 义务](行为规范001.lean#L215) · [第 32 条 · 并列三项任务](条文补录1101.lean#L78) · [第 33 条 · 并列两项任务](条文补录1101.lean#L91) · [第 34 条 · 义务](行为规范001.lean#L219) · [第 35 条 · 义务](行为规范001.lean#L223) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 37 条 · 组织活动](条文补录1701.lean#L64) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 40 条 · 责任转致核对](条文补录3301.lean#L54) · [第 42 条 · 罚款区间](条文补录001.lean#L283) · [第 43 条 · 罚款区间](条文补录001.lean#L296) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 45 条 · 日数余量](条文补录001.lean#L309) · [第 46 条 · 施行日](条文补录001.lean#L323) |
| [葫芦岛市畜禽养殖污染防治条例](原文/葫芦岛市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3cd7ff7) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L68) · [第 3 条 · 统筹职责核对](条文补录2801.lean#L78) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 条件义务](条文补录401.lean#L262) · [第 7 条 · 规定要求核对](条文补录1401.lean#L156) · [第 8 条 · 并列三项任务](条文补录1101.lean#L104) · [第 9 条 · 主体权利行使](条文补录901.lean#L103) · [第 10 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 11 条 · 衔接关系核对](条文补录2701.lean#L64) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 14 条 · 规定要求核对](条文补录1401.lean#L169) · [第 16 条 · 条件义务](条文补录401.lean#L275) · [第 17 条 · 分句条件禁止](条文补录601.lean#L261) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 19 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 20 条 · 并列两项任务](条文补录1101.lean#L117) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 23 条 · 条件许可行为](条文补录901.lean#L116) · [第 24 条 · 加强工作](条文补录1701.lean#L77) · [第 25 条 · 会同办理](条文补录1201.lean#L52) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 31 条 · 罚款区间](条文补录001.lean#L336) · [第 32 条 · 任一情形](条文补录001.lean#L351) · [第 33 条 · 限期指令核对](条文补录2601.lean#L54) · [第 34 条 · 罚款区间](数值规则.lean#L104) · [第 35 条 · 责任转致核对](条文补录3301.lean#L82) |
| [葫芦岛市饮用水水源保护条例](原文/葫芦岛市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d860d3e37ffb) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L357) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L222) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 分句条件义务](条文补录601.lean#L274) · [第 6 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 分项禁止](条文补录301.lean#L374) · [第 9 条 · 分项禁止](条文补录301.lean#L401) · [第 10 条 · 分项禁止](条文补录301.lean#L422) · [第 11 条 · 罚款区间](数值规则.lean#L117) · [第 12 条 · 法律法规转致](条文补录1001.lean#L195) |

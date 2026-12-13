# 广安市地方性法规

[返回四川省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 12 件**　共归档 12 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 491 / 491 个可计条号，其中 480 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [广安市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307)

按索引 2025-04-09 公布版本，2025-05-01 施行。

> 第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表和市人民政府、市监察委员会、市中级人民法院、市人民检察院、各县（市、区）人民代表大会常务委员会、有关部门、组织、基层立法联系点、专家等征求意见。

[第 44 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](广安市人民代表大会及其常务委员会立法条例.lean#L13)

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

### [广安市公共餐具饮具消毒管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385)

索引公布日 2020-10-13，施行日 2021-01-01。

> 第一条　为了规范公共餐具、饮具清洗消毒管理，保障食品安全和公众身体健康、安全，根据《中华人民共和国食品安全法》《中华人民共和国传染病防治法》《四川省食品小作坊、小经营店及摊贩管理条例》等法律法规，结合广安市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规范管理、保障食品安全及公众健康安全作为并列目标。 -/
def art1 (standardizesManagement protectsFoodSafety protectsPublicHealthAndSafety : Bool) : Bool :=
  standardizesManagement && protectsFoodSafety && protectsPublicHealthAndSafety
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide
```

</details>

> 第四条　市、县级人民政府统一领导、组织、协调本行政区域的公共餐具饮具清洗消毒监督管理工作及其突发公共卫生事件应对工作，建立健全监督管理协调机制和信息共享机制。
> 市、县级人民政府应当将餐具饮具集中消毒服务行业发展纳入国民经济和社会发展规划、健康产业专项规划，在选址、用地、入驻产业园区等方面给予支持，指导、协调、扶持其优先发展。

[第 4 条 · 监管协调 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管协调。市县统一协调工作应建立协调及信息共享机制。 -/
def art4 (municipalOrCountyCoordination mechanismsEstablished : Bool) : Bool :=
  !municipalOrCountyCoordination || mechanismsEstablished
theorem art4TriggeredDuty : art4 true false = false := by decide
example : art4 true true = true := by decide
example : art4 true false = false := by decide
```

</details>

> 第六条　本条例规定的本市行政区域内公共餐具、饮具清洗消毒管理工作及其突发公共卫生事件应对工作所需经费，由同级人民政府予以保障，依法列入同级预算。

[第 6 条 · 同级预算 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级预算。管理和应对经费由同级政府保障并依法列入同级预算。 -/
def art6 (coveredExpense sameLevelBudget : Bool) : Bool :=
  !coveredExpense || sameLevelBudget
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第八条　本条例所称集中消毒，是指取得营业执照的餐具、饮具集中消毒服务单位对公共餐具饮具进行集中清洗消毒经营服务的活动。

[第 8 条 · 全文 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。集中消毒是持照单位对公共餐饮具集中清洗消毒的经营服务。 -/
def centralizedServiceDefinition8 (licensedProvider publicTableware centralizedCleaning centralizedDisinfection commercialService : Bool) : Bool := licensedProvider && publicTableware && centralizedCleaning && centralizedDisinfection && commercialService
theorem centralizedServiceDefinition8Positive : centralizedServiceDefinition8 true true true true true = true := rfl
example : centralizedServiceDefinition8 true true true true true = true := rfl
example : centralizedServiceDefinition8 false true true true true = false := rfl
```

</details>

> 第十三条　餐具、饮具集中消毒服务单位应当设立卫生质量检验室，配备相应的仪器、设备及检验人员，按照国家有关标准和规定，对消毒后的公共餐具、饮具逐批进行检验，检验合格后方可出厂，并应当随附消毒合格证明。
> 集中消毒服务单位消毒后公共餐具饮具的批次检验记录、检验报告和消毒合格证明应当真实、完整、有效。

[第 13 条 · 全文 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。逐批合格后方可出厂，须附证明，检验记录、报告及证明真实完整有效。 -/
def batchReleaseAllowed13 (qualityLab appropriateResources testedBatch passedTest certificateAttached trueCompleteValidRecords : Bool) : Bool := qualityLab && appropriateResources && testedBatch && passedTest && certificateAttached && trueCompleteValidRecords
theorem batchReleaseAllowed13Positive : batchReleaseAllowed13 true true true true true true = true := rfl
example : batchReleaseAllowed13 true true true true true true = true := rfl
example : batchReleaseAllowed13 true true true true false true = false := rfl
```

</details>

> 第十九条　群体性聚餐的专业加工服务者和从事餐饮服务的食品小作坊、小经营店、摊贩等，自行对公共餐具、饮具清洗消毒的，应当做到无毒、无害、清洁、卫生。

[第 19 条 · 全文 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。所列持餐服务者自行清洗消毒公共餐饮具，应满足无毒无害和清洁卫生。 -/
def selfCleaningCompliance19 (coveredFoodProvider selfCleans publicTableware nontoxic harmless clean sanitary : Bool) : Bool := coveredFoodProvider && selfCleans && publicTableware && nontoxic && harmless && clean && sanitary
theorem selfCleaningCompliance19Positive : selfCleaningCompliance19 true true true true true true true = true := rfl
example : selfCleaningCompliance19 true true true true true true true = true := rfl
example : selfCleaningCompliance19 true true true true false true true = false := rfl
```

</details>

> 第二十三条　市、县级卫生行政、食品安全监督管理部门应当按照年度监督管理计划，制定实施方案，组织开展公共餐具、饮具清洗消毒监督检查工作，加强日常监督检查，对清洗、消毒卫生安全风险较高的餐具饮具集中消毒服务单位和餐饮服务提供者进行重点监督，依法查处违法行为。

[第 23 条 · 年度监督管理 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度监督管理。市县相关部门依年度计划制定实施方案并组织监督检查。 -/
def art23 (annualOversight planImplementedAndChecksOrganized : Bool) : Bool :=
  !annualOversight || planImplementedAndChecksOrganized
theorem art23TriggeredDuty : art23 true false = false := by decide
example : art23 true true = true := by decide
example : art23 true false = false := by decide
```

</details>

> 第二十八条　市、县级卫生行政、食品安全监督管理部门应当建立公共餐具饮具清洗消毒卫生安全信用档案，记录日常监督检查结果、违法行为查处等情况，依法向社会公布并实时更新；对有不良信用记录的餐具饮具集中消毒服务单位、餐饮服务提供者增加监督检查频次。

[第 28 条 · 信用档案 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信用档案。不良信用记录触发增加监督检查频次。 -/
def art28 (adverseCreditRecord increasedChecks : Bool) : Bool :=
  !adverseCreditRecord || increasedChecks
theorem art28TriggeredDuty : art28 true false = false := by decide
example : art28 true true = true := by decide
example : art28 true false = false := by decide
```

</details>

> 第三十条　国家机关及其工作人员违反本条例规定，有下列情形之一的，由有权机关责令改正，对负有责任的领导人员和其他直接责任人员依法给予处理；构成犯罪的，依法追究刑事责任：
> （一）依法应当受理的指导、登记、投诉、举报不受理，或者不依法处理的；
> （二）未将公共餐具、饮具清洗消毒的监督管理纳入食品安全年度监督管理计划，或者未将公共餐具、饮具清洗消毒突发公共卫生事件应对纳入食品安全事故应急预案的；
> （三）未制定食品安全实施方案，或者未组织开展监督检查工作的；
> （四）未建立抽查考核制度，或者未开展随机抽查考核的；
> （五）未对监督检查有关技术资料进行保密，造成失密、泄密的；
> （六）未履行卫生安全教育和管理职责，或者对餐具、饮具集中消毒服务单位和餐饮服务提供者免检的；
> （七）未建立抽样检验制度，或者未组织开展抽样检验的；
> （八）未建立安全信用档案的；
> （九）未建立协调配合机制，或者未实现信息互通、共享的；
> （十）在开展指导工作、抽查考核、抽样检验中违规收取费用的；
> （十一）未按规定进行信息公开的；
> （十二）故意损坏、擅自处理或者侵占当事人财物的；
> （十三）其他滥用职权、玩忽职守或者徇私舞弊的。

[第 30 条 · 机关履职 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机关履职。不依法受理依法应当受理的事项时由有权机关责令改正。 -/
def art30 (requiredIntakeUnlawfullyRefused orderedCorrection : Bool) : Bool :=
  !requiredIntakeUnlawfullyRefused || orderedCorrection
theorem art30TriggeredDuty : art30 true false = false := by decide
example : art30 true true = true := by decide
example : art30 true false = false := by decide
```

</details>

> 第三十四条　违反本条例规定，集中消毒后的公共餐具、饮具不符合食品安全国家标准的，由卫生行政部门责令改正，给予警告，并处二万元罚款；情节严重的，责令停产停业，并处五万元罚款。
> 违反本条例规定，餐具、饮具集中消毒服务单位安排未取得健康证明的人员从事清洗消毒作业的，由卫生行政部门责令改正，处五千元罚款；情节严重的，责令停产停业，并处五万元罚款。

[第 34 条 · 全文 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。集中消毒餐饮具不达国标，罚2万元并责令改正、警告；安排无健康证明人员作业罚5000元并责令改正；严重者均罚5万元并责令停产停业。 -/
inductive DisinfectionViolation34 where
  | productBelowStandard | uncertifiedWorker
def fineYuan34 (violation : DisinfectionViolation34) (serious : Bool) : Nat :=
  if serious then 50000
  else match violation with
    | .productBelowStandard => 20000
    | .uncertifiedWorker => 5000

def orderCorrection34 (serious : Bool) : Bool := !serious
def orderSuspension34 (serious : Bool) : Bool := !orderCorrection34 serious

theorem foodStandardFine34 : fineYuan34 .productBelowStandard false = 20000 := rfl
example : fineYuan34 .uncertifiedWorker false = 5000 := rfl
example : fineYuan34 .uncertifiedWorker true ≠ 5000 := by decide
example : orderSuspension34 true = true := rfl
example : orderSuspension34 false = false := rfl
```

</details>

> 第三十五条　违反本条例规定，公共餐具饮具清洗消毒活动中餐厨垃圾处理、污水处理不符合规定的，对违法行为人依照《广安市市容环境卫生条例》《广安市城乡污水处理条例》有关规定处罚。

[第 35 条 · 处罚转介 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚转介。垃圾或污水处理违规适用所列市容环境卫生及城乡污水处理条例的有关规定。 -/
def art35 (wasteOrWastewaterViolation referredToRelevantOrdinances : Bool) : Bool :=
  !wasteOrWastewaterViolation || referredToRelevantOrdinances
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide
```

</details>

> 第三十七条　本条例所称群体性聚餐的专业加工服务者，是指应举办者要求上门提供宴席加工服务活动以及承办者采取远程制作加工与现场加工相结合从事群体性聚餐加工服务活动的团队或者个人，如"坝坝宴一条龙"、"家宴服务队"、流动厨师等。

[第 37 条 · 服务者认定 · 查看 Lean 形式化](广安市公共餐具饮具消毒管理条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务者认定。上门加工与远程制作结合现场加工分别为条文列明的服务方式。 -/
def art37 (onSiteAtRequest remoteAndOnSite : Bool) : Bool :=
  onSiteAtRequest || remoteAndOnSite
theorem groupMealServiceModes : art37 false true = true := by decide
example : art37 true false = true := by decide
example : art37 false false = false := by decide
```

</details>

### [广安市城乡污水处理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c)

索引公布日 2025-10-10，施行日 2026-01-01。

> 第五条　市、县（市、区）人民政府住房城乡建设部门是城镇污水处理主管部门，负责辖区内城镇污水处理工作的指导和监督管理；市人民政府生态环境部门及其派出机构是农村生活污水处理主管部门，负责辖区内农村生活污水处理工作的指导和监督管理。
> 市、县（市、区）人民政府发展改革、财政、自然资源规划、水务、农业农村、经济信息化、卫生健康、城市管理、应急管理、审计、公安等有关部门依照本条例和其他有关法律法规的规定，在各自职责范围内负责城乡污水处理监督管理相关工作。

[第 5 条 · 第一款城镇污水处理主管部门 · 查看 Lean 形式化](广安市城乡污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款城镇污水处理主管部门。市、县级住房城乡建设部门负责辖区内城镇污水处理工作的指导和监督管理。 -/
def urbanWastewaterOversightApplies (housingAuthority withinArea urbanTreatment : Bool) : Bool :=
  housingAuthority && withinArea && urbanTreatment

theorem urbanWastewaterOversight (housingAuthority withinArea urbanTreatment : Bool) (h : urbanTreatment = false) :
    urbanWastewaterOversightApplies housingAuthority withinArea urbanTreatment = false := by
  simp [urbanWastewaterOversightApplies, *]

example : urbanWastewaterOversightApplies true true true = true := by decide
example : urbanWastewaterOversightApplies true true false = false := by decide
```

</details>

> 第二十三条　污水集中处理设施运营维护单位应当依照法律法规规定，履行下列义务：
> （一）建立健全运营维护管理、安全生产和水质检验等制度，规范配备运行操作和维护人员，组织开展日常巡查、维修和养护，保障污水处理设施安全稳定运行；
> （二）不得擅自停运全部或者部分污水处理设施，因检修等原因确需停运的，应当在九十个工作日前向污水处理主管部门报告，说明停运原因、时限及应急措施；
> （三）保证监测设备正常运行，依法开展自行监测，并保存好完整的原始记录、检测报告，不得擅自关停在线监测设备，禁止篡改、伪造监测数据；
> （四）严格执行国家和地方污染物排放标准，确保出水水质达标，并按规定向污水处理主管部门报送水质和水量、主要污染物削减量等信息；
> （五）确保恶臭污染治理设备、噪声振动污染控制设备等完备和正常运行，防止产生新的污染；
> （六）安装视频监控设备，配备消防设施、安全防护栏、防滑梯、警示牌及救生装备等，保障作业安全；
> （七）建立健全污水处理设施建设、运行、主要污染物减排档案，不得虚报、瞒报、拒报、迟报、漏报本条例规定的各项资料；
> （八）其他法律法规规定的义务。

[第 23 条 · 第二项停运报告期限 · 查看 Lean 形式化](广安市城乡污水处理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项停运报告期限。因检修等原因确需停运的，应提前至少九十个工作日向主管部门报告。 -/
def shutdownReportTimely (workingDaysBefore : Nat) : Bool :=
  decide (90 ≤ workingDaysBefore)

theorem shutdownReportOnBoundary : shutdownReportTimely 90 = true := by decide

example : shutdownReportTimely 91 = true := by decide
example : shutdownReportTimely 89 = false := by decide
```

</details>

> 第二十四条　公共污水管网运营维护单位应当依照法律法规规定，履行下列义务：
> （一）加强污水管网日常维护，定期巡视、清淤、检修，防止雨污混接、外水入侵等问题，确保管网正常运行；
> （二）在管网主要节点和敏感区域安装流量、化学需氧量、氨氮、pH值等在线监测设备，发现问题及时处置；
> （三）其他法律法规规定的义务。

[第 24 条 · 第二项发现问题后的义务 · 查看 Lean 形式化](广安市城乡污水处理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项发现问题后的义务。公共污水管网运营维护单位发现问题应及时处置。 -/
def networkIssueResponseApplies (networkOperator issueFound : Bool) : Bool :=
  networkOperator && issueFound

theorem networkIssueResponse (networkOperator issueFound : Bool) (h : issueFound = false) :
    networkIssueResponseApplies networkOperator issueFound = false := by
  simp [networkIssueResponseApplies, *]

example : networkIssueResponseApplies true true = true := by decide
example : networkIssueResponseApplies true false = false := by decide
```

</details>

> 第四十二条　违反本条例第二十九条第一款规定，排水单位或者个人不缴纳污水处理费的，由市、县（市、区）人民政府依法确定的行政执法部门责令限期缴纳，逾期拒不缴纳的，按照欠缴污水处理费数额确定处罚倍数进行相应的罚款：
> （一）欠缴数额不足五万元的，处应缴数额一倍的罚款；
> （二）欠缴数额在五万元以上不足十万元的，处应缴数额一点五倍的罚款；
> （三）欠缴数额在十万元以上不足二十万元的，处应缴数额二倍的罚款；
> （四）欠缴数额在二十万元以上不足五十万元的，处应缴数额二点五倍的罚款；
> （五）欠缴数额在五十万元以上的，处应缴数额三倍的罚款。

[第 42 条 · 罚款适用条件和倍数 · 查看 Lean 形式化](广安市城乡污水处理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 罚款适用条件和倍数。限期缴纳后逾期拒缴才按欠费档次罚款。将倍数以两倍整数表示。 -/
def wastewaterFineTwiceMultiplier (arrearsYuan : Nat)
    (orderedToPay overdueRefusal : Bool) : Option Nat :=
  if orderedToPay && overdueRefusal then
    if arrearsYuan < 50000 then some 2
    else if arrearsYuan < 100000 then some 3
    else if arrearsYuan < 200000 then some 4
    else if arrearsYuan < 500000 then some 5
    else some 6
  else none

theorem overdueFineAtFiftyThousand :
    wastewaterFineTwiceMultiplier 50000 true true = some 3 := by decide

example : wastewaterFineTwiceMultiplier 49999 true true = some 2 := by decide
example : wastewaterFineTwiceMultiplier 100000 true true = some 4 := by decide
example : wastewaterFineTwiceMultiplier 200000 true true = some 5 := by decide
example : wastewaterFineTwiceMultiplier 500000 true true = some 6 := by decide
example : wastewaterFineTwiceMultiplier 500000 true false = none := by decide
```

</details>

> 第四十六条　本条例自2026年1月1日起施行。

[第 46 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [广安市城市公共汽车客运安全规定](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422)

索引公布日 2019-05-28，施行日 2019-07-01。

> 第四条　城市公共汽车驾驶人应当保护乘车人的人身财产安全，遵守下列规定:
> （一）遵守道路交通安全法律、法规，按照操作规范安全驾驶、文明驾驶；
> （二）不得在饮酒后驾驶城市公共汽车；
> （三）不得在服用国家管制的精神药品或者麻醉药品后驾驶城市公共汽车；
> （四）不得在患有妨碍安全驾驶机动车的疾病或者过度疲劳时驾驶城市公共汽车；
> （五）不得在驾驶过程中使用手持电话或者收听音乐、看电视；
> （六）遇乘车人辱骂、拉拽、殴打或者其他妨碍安全驾驶的行为时，不得与乘车人发生冲突，当乘车人的行为直接危害安全驾驶时，应当立即安全停车并报警；
> （七）发生突发事件时应当妥善处置并及时报警，保护乘车人安全，不得先于乘车人弃车逃离；
> （八）按照规定的时段、线路和站点运营，不得追抢客源、滞站揽客；
> （九）维护城市公共汽车车厢内的正常乘车秩序。
> 违反前款规定的，由公安机关或者城市公共交通主管部门依法处理；构成犯罪的，依法追究刑事责任。

[第 4 条 · 第一款第八项 · 查看 Lean 形式化](广安市城市公共汽车客运安全规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第八项。驾驶人按规定时段、线路和站点运营。 -/
def busOperatingPlanApplies (scheduledTime scheduledRoute scheduledStops : Bool) : Bool :=
  scheduledTime && scheduledRoute && scheduledStops

theorem busOperatingPlan (scheduledTime scheduledRoute scheduledStops : Bool) (h : scheduledRoute = false) :
    busOperatingPlanApplies scheduledTime scheduledRoute scheduledStops = false := by
  simp [busOperatingPlanApplies, *]

example : busOperatingPlanApplies true true true = true := by decide
example : busOperatingPlanApplies true false true = false := by decide
```

</details>

> 第五条　乘车人应当文明乘车，不得有下列行为:
> （一）辱骂、拉拽、殴打或者以其他方式故意伤害驾驶人；
> （二）抢夺方向盘、变速杆等操纵装置；
> （三）携带易燃、易爆、有毒（害）等危险物品；
> （四）非法携带枪支、弹药或者国家规定的管制器具；
> （五）携带未经安全包装的易碎、尖锐物品；
> （六）携带有严重异味的物品；
> （七）殴打、追逐、辱骂其他乘车人，或者起哄闹事；
> （八）不按规定强行上下车；
> （九）向车外抛洒物品；
> （十）其他妨碍城市公共汽车客运安全、扰乱乘车秩序的行为。
> 违反前款规定的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。

[第 5 条 · 第一款第九项 · 查看 Lean 形式化](广安市城市公共汽车客运安全规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第九项。乘车人不得向车外抛洒物品。 -/
def passengerOutsideDisposalApplies (passenger throwsOutside : Bool) : Bool :=
  passenger && throwsOutside

theorem passengerOutsideDisposal (passenger throwsOutside : Bool) (h : throwsOutside = false) :
    passengerOutsideDisposalApplies passenger throwsOutside = false := by
  simp [passengerOutsideDisposalApplies, *]

example : passengerOutsideDisposalApplies true true = true := by decide
example : passengerOutsideDisposalApplies true false = false := by decide
```

</details>

### [广安市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a)

索引公布日 2019-12-03，施行日 2020-01-01。

> 第三条　城市绿化坚持以人为本、生态优先、科学规划、适生适绿、严格保护、节约资源的原则，注重植物景观营造、生物多样性保护和乡土植物应用。

[第 3 条 · 原则 · 查看 Lean 形式化](广安市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原则。列明以人为本、生态优先、科学规划、适生适绿、严格保护及节约资源。 -/
def art3 (peopleCentered ecologyFirst scientificPlanning suitableGreening strictProtection resourceConservation : Bool) : Bool :=
  peopleCentered && ecologyFirst && scientificPlanning && suitableGreening && strictProtection && resourceConservation
theorem art3AllConditions : art3 true true true true true true = true := by decide
example : art3 true true true true true true = true := by decide
example : art3 false true true true true true = false := by decide
```

</details>

> 第六条　本市市树为香樟，市花为桂花。
> 支持、鼓励推广种植市树、市花，合理配置经济实用、四季美化的乔木、灌木、地被植物和花卉，增加观赏性，体现生态景观要求和地方特色。
> 限制种植易产生飞絮的林木、花草。引进外来植物时，城市绿化主管部门负责组织可行性论证，防止有害物种入侵。

[第 6 条 · 引进论证职责 · 查看 Lean 形式化](广安市城市绿化条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进论证职责。引进外来植物时由绿化主管部门组织可行性论证。 -/
def art6 (introducesNonNativePlant feasibilityReviewOrganized : Bool) : Bool :=
  !introducesNonNativePlant || feasibilityReviewOrganized
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第九条　市、县级城市绿化主管部门负责组织开展城市绿地绿化科学知识普及，增强全社会参与绿化活动、爱护绿化成果、维护绿化设施的意识。
> 鼓励单位和个人以捐资助绿、认建、认养、植树、建林等方式参与城市绿化活动。捐资助绿、认建、认养、种植纪念树、建设纪念林的单位或者个人，可以享有绿地、林木、设施冠名权，实施办法由市、县级人民政府制定。
> 鼓励本市机关、团体、企业、事业单位因地制宜，做好内部绿化，创建园林式单位。
> 市、县级人民政府对于城市绿化工作中做出显著成绩的单位和个人按照国家有关规定给予表彰、奖励。
> 第2章 绿地绿化指标

[第 9 条 · 奖励表彰 · 查看 Lean 形式化](广安市城市绿化条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 奖励表彰。市县政府依国家规定对显著成绩给予表彰奖励。 -/
def art9 (outstandingAchievement recognitionUnderNationalRules : Bool) : Bool :=
  !outstandingAchievement || recognitionUnderNationalRules
theorem art9TriggeredDuty : art9 true false = false := by decide
example : art9 true true = true := by decide
example : art9 true false = false := by decide
```

</details>

> 第十八条　城市新建、改建、扩建工程配套绿地绿化执行下列指标：
> （一）工业、物流仓储单位，绿地率不低于百分之十，绿化覆盖率不低于百分之十五；
> （二）大中型商业、服务业设施，绿地率不低于百分之二十，绿化覆盖率不低于百分之二十五；
> （三）公共建筑、公共设施，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五，法律法规有特殊规定的，从其规定；
> （四）居住区，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
> （五）医院、疗养院，绿地率不低于百分之三十五，绿化覆盖率不低于百分之四十；
> （六）污染严重的企业、事业单位，绿地率不低于百分之四十，绿化覆盖率不低于百分之四十五。
> 前款各项规定之外的其它建设工程，地处城市建成区内的，绿地率不低于百分之二十五，绿化覆盖率不低于百分之三十；地处城市建成区外的，绿地率不低于百分之三十，绿化覆盖率不低于百分之三十五。
> 第3章 城市公园绿地绿化

[第 18 条 · 工业与物流仓储配套 · 查看 Lean 形式化](广安市城市绿化条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业与物流仓储配套。绿地率不得低于百分之十，绿化覆盖率不得低于百分之十五。 -/
def art18 (greenSpace coverage : Nat) : Bool :=
  decide (10 ≤ greenSpace ∧ 15 ≤ coverage)
theorem industryRequiresBothThresholds : art18 10 15 = true := by decide
example : art18 11 18 = true := by decide
example : art18 10 14 = false := by decide
```

</details>

> 第二十六条　任何单位和个人非经法定程序，不得改变公园用地性质，不得占用公园用地，不得开挖公园地下空间。
> 国家重点工程建设、城市重要基础设施建设、城市重大防灾减灾项目建设确需占用公园用地、改变公园用地性质的，由建设单位按行政程序报请同级人民政府审查批准。
> 第4章 其他绿地绿化

[第 26 条 · 公园用地 · 查看 Lean 形式化](广安市城市绿化条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公园用地。改变用地性质、占用或开挖地下空间须经过法定程序。 -/
def art26 (parkLandInterference statutoryProcedure : Bool) : Bool :=
  !parkLandInterference || statutoryProcedure
theorem art26TriggeredDuty : art26 true false = false := by decide
example : art26 true true = true := by decide
example : art26 true false = false := by decide
```

</details>

> 第三十四条　禁止下列危害城市绿化及其设施的行为：
> （一）损坏、践踏、随意攀爬树木花草，采摘花、果，折损枝、叶；
> （二）剥损树皮、树根，在树皮上刻划、钉钉、捆绑铁丝或绳索等；
> （三）在树池或者绿地内停放车辆、倾倒垃圾、堆放杂物、挖坑取土、散养家犬、种植农作物、饲养家禽家畜等；
> （四）擅自拆除或损毁绿化带、绿篱、草坪、花坛、栏杆、树木支架、园林小品、冠名标识等；
> （五）擅自在树木上架设、缠绕电线、电缆、照明设施等；
> （六）擅自在绿地内搭建、修建建（构）筑物；
> （七）其他损坏城市绿化及其设施的行为。
> 第5章 名木古树大树特别保护

[第 34 条 · 禁止毁损 · 查看 Lean 形式化](广安市城市绿化条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止毁损。擅自拆除或损毁列明的绿化设施属于禁止行为。 -/
def art34 (unauthorizedRemovalOrDamage prohibited : Bool) : Bool :=
  !unauthorizedRemovalOrDamage || prohibited
theorem art34TriggeredDuty : art34 true false = false := by decide
example : art34 true true = true := by decide
example : art34 true false = false := by decide
```

</details>

> 第三十六条　古树实行分级保护：
> （一）树龄五百年以上的树木为一级古树，实行一级保护；
> （二）树龄三百年以上不满五百年的树木为二级古树，实行二级保护；
> （三）树龄一百年以上不满三百年的树木为三级古树，实行三级保护。
> 树龄在五十年以上一百年以下或者胸径大于五十厘米的树木为大树，参照三级古树实施保护。

[第 36 条 · 古树等级 · 查看 Lean 形式化](广安市城市绿化条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树等级。树龄满五百年为一级，满三百年未满五百年为二级，满一百年未满三百年为三级。 -/
def art36 (age : Nat) : Option Nat :=
  if age ≥ 500 then some 1 else if age ≥ 300 then some 2 else if age ≥ 100 then some 3 else none
theorem oldTreeGradeBoundaries : art36 500 = some 1 ∧ art36 300 = some 2 ∧ art36 100 = some 3 := by decide
example : art36 499 = some 2 := by decide
example : art36 99 = none := by decide
```

</details>

> 第四十九条　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
> 第7章 附  则

[第 49 条 · 既有法律责任 · 查看 Lean 形式化](广安市城市绿化条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有法律责任。法律法规已有法律责任规定的，从其规定。 -/
def art49 (existingLegalLiability appliesExistingLiability : Bool) : Bool :=
  !existingLegalLiability || appliesExistingLiability
theorem art49TriggeredDuty : art49 true false = false := by decide
example : art49 true true = true := by decide
example : art49 true false = false := by decide
```

</details>

### [广安市市容环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5)

索引公布日 2019-12-03，施行日 2020-01-01。

> 第四条　市、县级人民政府城市管理行政执法、住房和城乡建设主管部门（以下统称市容环境卫生主管部门）按照职责分工，主管本行政区域内市容环境卫生工作。
> 市、县级人民政府发展改革、教体、公安、民政、财政、城乡规划、生态环境、交通运输、水务、商务、旅游、卫生健康、市场监督管理、邮政等部门，按照各自职责，依法管理市容环境卫生工作。

[第 4 条 · 第一款 · 查看 Lean 形式化](广安市市容环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。市、县级市容环境卫生主管部门按职责分工主管本行政区域的工作。 -/
def sanitationJurisdictionApplies (competentDepartment withinArea assignedDuty : Bool) : Bool :=
  competentDepartment && withinArea && assignedDuty

theorem sanitationJurisdiction (competentDepartment withinArea assignedDuty : Bool) (h : withinArea = false) :
    sanitationJurisdictionApplies competentDepartment withinArea assignedDuty = false := by
  simp [sanitationJurisdictionApplies, *]

example : sanitationJurisdictionApplies true true true = true := by decide
example : sanitationJurisdictionApplies true false true = false := by decide
```

</details>

> 第十三条　城市主、次干道临街建（构）筑物及设施所有权人或者管理人，应当按照城市容貌标准定期清洗或者粉刷、修饰建（构）筑物及设施外立面，出现破损、污渍的，及时整修、清洁。

[第 13 条 · 外立面及时整修、清洁 · 查看 Lean 形式化](广安市市容环境卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外立面及时整修、清洁。主次干道临街建构筑物及设施的所有权人或管理人，遇外立面破损或污渍须及时整修、清洁。 -/
def facadePromptMaintenanceApplies (frontage owner manager damaged stained : Bool) : Bool :=
  frontage && (owner || manager) && (damaged || stained)

theorem facadePromptMaintenance (frontage owner manager damaged stained : Bool) (h : frontage = true) (hm : manager = true) (hs : stained = true) :
    facadePromptMaintenanceApplies frontage owner manager damaged stained = true := by
  simp [facadePromptMaintenanceApplies, *]

example : facadePromptMaintenanceApplies true false true false true = true := by decide
example : facadePromptMaintenanceApplies false true false true false = false := by decide
```

</details>

> 第四十一条　本条例所称的主、次干道的范围，由市、县级人民政府按照城市道路标准划定并公告。

[第 41 条 · 主次干道划定并公告 · 查看 Lean 形式化](广安市市容环境卫生条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主次干道划定并公告。市、县级人民政府按城市道路标准划定主次干道范围并公告。 -/
def roadScopePublishedApplies (localGovernment byRoadStandard announced : Bool) : Bool :=
  localGovernment && byRoadStandard && announced

theorem roadScopePublished (localGovernment byRoadStandard announced : Bool) (h : announced = false) :
    roadScopePublishedApplies localGovernment byRoadStandard announced = false := by
  simp [roadScopePublishedApplies, *]

example : roadScopePublishedApplies true true true = true := by decide
example : roadScopePublishedApplies true true false = false := by decide
```

</details>

### [广安市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919)

索引公布日 2022-10-09，施行日 2022-12-01。

> 第十条　对在文明行为促进工作中作出突出贡献的单位和个人给予表扬和奖励。

[第 10 条 · 表扬和奖励条件 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表扬和奖励条件。在文明行为促进工作中作出突出贡献的单位和个人获得表扬和奖励。 -/
def civilityRecognitionApplies (unit individual outstandingContribution : Bool) : Bool :=
  (unit || individual) && outstandingContribution

theorem civilityRecognition (unit individual outstandingContribution : Bool) (h : individual = true) (hc : outstandingContribution = true) :
    civilityRecognitionApplies unit individual outstandingContribution = true := by
  simp [civilityRecognitionApplies, *]

example : civilityRecognitionApplies true false true = true := by decide
example : civilityRecognitionApplies false true false = false := by decide
```

</details>

> 第十二条　倡导践行传统美德：
> （一）以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德；
> （二）以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德；
> （三）以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德；
> （四）以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。

[第 12 条 · 第三项家庭美德 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项家庭美德。将邻里互助列入倡导践行的家庭美德。 -/
def neighborHelpEncouragedApplies (neighborAssistance familyVirtueCategory : Bool) : Bool :=
  neighborAssistance && familyVirtueCategory

theorem neighborHelpEncouraged (neighborAssistance familyVirtueCategory : Bool) (h : neighborAssistance = true) :
    neighborHelpEncouragedApplies neighborAssistance familyVirtueCategory = familyVirtueCategory := by
  simp [neighborHelpEncouragedApplies, *]

example : neighborHelpEncouragedApplies true true = true := by decide
example : neighborHelpEncouragedApplies true false = false := by decide
```

</details>

> 第十三条　弘扬社会正气，鼓励下列行为：
> （一）见义勇为、抢险救灾、救死扶伤、尊崇英烈、拥军优属，依法制止违法犯罪行为；
> （二）参与文化教育、生态环保、社会治理、文明劝导、爱国卫生等志愿服务活动；
> （三）为需要帮助人员拨打救助电话，并提供必要帮助；
> （四）无偿献血，捐献造血干细胞、遗体和人体器官（组织）；
> （五）其他弘扬社会正气的文明行为。

[第 13 条 · 第二项志愿服务 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项志愿服务。鼓励参与文化教育或生态环保等志愿服务活动。 -/
def specifiedVolunteeringApplies (volunteering culturalEducation environmentalProtection : Bool) : Bool :=
  volunteering && (culturalEducation || environmentalProtection)

theorem specifiedVolunteering (volunteering culturalEducation environmentalProtection : Bool) (h : volunteering = true) (he : environmentalProtection = true) :
    specifiedVolunteeringApplies volunteering culturalEducation environmentalProtection = true := by
  simp [specifiedVolunteeringApplies, *]

example : specifiedVolunteeringApplies true false true = true := by decide
example : specifiedVolunteeringApplies false true true = false := by decide
```

</details>

> 第十四条　在公共秩序方面，遵守下列规范：
> （一）着装整洁得体，遵从公序良俗；
> （二）言行举止得体，提倡说普通话，倡导文明用语，不说粗话脏话；
> （三）自觉文明排队，保持适当距离，不扎堆、不插队、不推挤，礼让老、弱、病、残、孕和携带婴幼儿等需要帮助的人员；
> （四）上下楼梯靠右通行，文明乘坐电梯；
> （五）不占用、阻断、损坏盲道；
> （六）合理使用公共资源，不霸占、躺卧公共座椅；
> （七）开展商业经营、健身娱乐等活动时，自觉遵守噪声防治相关规定，不得造成噪声污染，避免噪音扰民；
> （八）文明养犬，自觉遵守养犬相关规定；
> （九）遇到突发事件，听从现场指挥，配合应急处置；
> （十）其他维护公共秩序的文明行为规范。

[第 14 条 · 第三项文明排队 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项文明排队。文明排队时保持适当距离，不扎堆、不插队、不推挤。 -/
def orderlyQueueApplies (adequateDistance crowding cutting pushing : Bool) : Bool :=
  adequateDistance && !crowding && !cutting && !pushing

theorem orderlyQueue (adequateDistance crowding cutting pushing : Bool) (h : cutting = true) :
    orderlyQueueApplies adequateDistance crowding cutting pushing = false := by
  simp [orderlyQueueApplies, *]

example : orderlyQueueApplies true false false false = true := by decide
example : orderlyQueueApplies true false true false = false := by decide
```

</details>

> 第十五条　在公共卫生方面，遵守下列规范：
> （一）维护公共场所干净、整洁，不乱吐口痰，不乱扔垃圾；
> （二）爱护和合理使用环境卫生设施；
> （三）参与垃圾减量，减少垃圾生成，垃圾分类投放；
> （四）不在禁烟区域吸烟（含电子烟），在非禁烟区域吸烟时应当合理避开他人，有未成年人、孕妇在场时不吸烟；
> （五）不在禁止区域、禁止时段露天烧烤、燃放烟花爆竹及孔明灯；
> （六）不随地便溺，文明如厕，保持公共厕所卫生；
> （七）在医院、影剧院、商场等公共场所按照规定佩戴口罩、扫健康码、测量体温，咳嗽、打喷嚏时遮掩口鼻并主动避开他人；
> （八）履行传染病防治相关义务，主动配合执行预防、控制以及应急处理；
> （九）其他维护公共卫生的文明行为规范。

[第 15 条 · 第三项垃圾分类投放 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项垃圾分类投放。投放垃圾时应分类投放。 -/
def sortedWasteDisposalApplies (discardingWaste sortingWaste : Bool) : Bool :=
  !discardingWaste || sortingWaste

theorem sortedWasteDisposal (discardingWaste sortingWaste : Bool) (h : discardingWaste = true) :
    sortedWasteDisposalApplies discardingWaste sortingWaste = sortingWaste := by
  simp [sortedWasteDisposalApplies, *]

example : sortedWasteDisposalApplies true true = true := by decide
example : sortedWasteDisposalApplies true false = false := by decide
```

</details>

> 第十六条　在文明交通方面，遵守下列规范：
> 机动车、非机动车、行人各行其道，主动避让执行紧急任务的警车、消防车、救护车、工程抢险车等车辆；
> 机动车、非机动车行经人行横道时应当减速慢行，遇行人正在通过人行横道时应当停车礼让行人；
> （三）车辆通过积水、泥泞、碎石或者易产生扬尘路段时减速慢行，避免妨碍他人；
> （四）公交车、出租车、网约车文明载客、规范服务，不甩客、欺客和拒载；
> （五）行人通过道路时不闯红灯，不翻越护栏；
> （六）乘客主动遵守公共交通乘车秩序，维护驾驶人员安全驾驶，主动文明让座，不得携带违禁物品和有刺激性气味的物品；
> （七）机动车、非机动车驾乘人员不得向车外抛物；
> （八）驾驶和乘坐摩托车、电动自行车时，佩戴安全头盔，不超员；
> （九）摩托车、电动自行车不得加装遮阳伞、雨棚等妨碍安全行车的装置；
> （十）文明使用共享交通工具，爱护共享交通工具及安全设施，不得乱停乱放，不得故意破坏、损毁或采用隐藏、私自加锁等方式占用；
> （十一）车辆应当停放在停车场或者规定的停车泊位；
> （十二）不违规占用公共停车泊位；
> （十三）其他维护交通文明的行为规范。

[第 16 条 · 第十一项车辆停放地点 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十一项车辆停放地点。车辆应停放在停车场或者规定的停车泊位。 -/
def permittedParkingLocationApplies (parkingLot designatedSpace : Bool) : Bool :=
  parkingLot || designatedSpace

theorem permittedParkingLocation (parkingLot designatedSpace : Bool) (h : designatedSpace = true) :
    permittedParkingLocationApplies parkingLot designatedSpace = true := by
  simp [permittedParkingLocationApplies, *]

example : permittedParkingLocationApplies false true = true := by decide
example : permittedParkingLocationApplies false false = false := by decide
```

</details>

> 第十九条　在社区文明方面，遵守下列规范：
> （一）不占用楼梯间、楼道、巷道、绿地等公共空间；
> （二）不占用、堵塞、封闭消防通道、疏散通道和避难场所；
> （三）规范有序停放车辆，自觉做到电动车不上楼、不入户、在指定位置充电；
> （四）不在公共区域内擅自设置地桩、地锁或者其他障碍物阻碍机动车停放和通行；
> （五）不在规定区域外焚烧、抛撒丧葬祭奠物品等，不在规定的殡葬、吊唁场所之外搭设灵棚；
> （六）进行装饰装修应当遵守相关规定，避免干扰他人正常生活和工作；
> （七）不从高层建（构）筑物或者其他高空处向外抛掷物品；
> （八）其他维护社区文明的行为规范。

[第 19 条 · 第一项公共空间 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项公共空间。社区公共楼道不得占用。 -/
def communityCorridorObstructionApplies (sharedCommunityCorridor occupied : Bool) : Bool :=
  sharedCommunityCorridor && occupied

theorem communityCorridorObstruction (sharedCommunityCorridor occupied : Bool) (h : occupied = false) :
    communityCorridorObstructionApplies sharedCommunityCorridor occupied = false := by
  simp [communityCorridorObstructionApplies, *]

example : communityCorridorObstructionApplies true true = true := by decide
example : communityCorridorObstructionApplies true false = false := by decide
```

</details>

> 第二十一条　在网络文明方面，遵守下列规范：
> （一）文明上网，理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
> （二）传播先进文化，不编造、发布和传播虚假、恐怖、暴力、色情、低俗或者损害国家、集体以及他人合法权益等不良信息；
> （三）尊重他人隐私，维护网络安全，不窥探、传播他人私密信息；
> （四）网络运营者应当传播健康文明信息，营造良好网络生态；
> （五）引导未成年人安全、合理使用网络；
> （六）其他维护网络文明的行为规范。

[第 21 条 · 第三项私密信息 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项私密信息。不得窥探、传播他人私密信息。 -/
def privateInformationIntrusionApplies (anotherPersonsPrivateInformation snooping spreading : Bool) : Bool :=
  anotherPersonsPrivateInformation && (snooping || spreading)

theorem privateInformationIntrusion (anotherPersonsPrivateInformation snooping spreading : Bool) (h : anotherPersonsPrivateInformation = true) (hs : spreading = true) :
    privateInformationIntrusionApplies anotherPersonsPrivateInformation snooping spreading = true := by
  simp [privateInformationIntrusionApplies, *]

example : privateInformationIntrusionApplies true true false = true := by decide
example : privateInformationIntrusionApplies true false false = false := by decide
```

</details>

> 第二十三条　在医疗秩序方面，遵守下列规范：
> （一）在医疗服务场所保持安静，遵守医疗秩序，尊重医护人员和其他就医者，配合医务人员开展诊疗活动；
> （二）遵守医疗服务行为规范及各种诊疗制度，尊重患者，用语文明，对患者的隐私和个人信息保密，不侵害患者合法权益；
> （三）文明、理性表达诉求，依法依规通过协商、调解、诉讼等途径解决医患纠纷，不妨碍医务人员正常工作，反对“医闹”等破坏医疗秩序的行为；
> （四）其他维护医疗秩序的行为规范。

[第 23 条 · 第三项纠纷解决途径 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L186)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项纠纷解决途径。医患纠纷应依法依规通过协商、调解、诉讼等途径解决。 -/
def medicalDisputeChannelsApplies (lawful negotiation mediation litigation : Bool) : Bool :=
  lawful && (negotiation || mediation || litigation)

theorem medicalDisputeChannels (lawful negotiation mediation litigation : Bool) (h : lawful = true) (hm : mediation = true) :
    medicalDisputeChannelsApplies lawful negotiation mediation litigation = true := by
  simp [medicalDisputeChannelsApplies, *]

example : medicalDisputeChannelsApplies true false true false = true := by decide
example : medicalDisputeChannelsApplies false true false false = false := by decide
```

</details>

> 第二十四条　在生态文明方面，遵守下列规范：
> （一）积极参加义务植树活动，爱护花草树木，保护森林资源；
> （二）在林区遵守防火安全规定，防火期不在森林防火区野外用火；
> （三）不违规占用堤岸、滩涂或者采挖砂石；
> （四）不向河流、湖泊、湿地等水体倾倒垃圾或者违规排放污水；
> （五）不在露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和气体的物质；
> （六）不在城市非指定区域熏制腊肉、香肠等腌腊制品；
> （七）不非法伤害、捕捉、猎杀、买卖和食用野生动物，不非法买卖、使用野生动物制品；
> （八）不在禁渔区、禁渔期进行垂钓、捕捞，不使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
> （九）其他维护生态文明的行为规范。

[第 24 条 · 第四项水体垃圾倾倒 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L205)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项水体垃圾倾倒。不得向河流、湖泊、湿地等水体倾倒垃圾。 -/
def waterBodyWasteDumpingApplies (waterBody dumpingWaste : Bool) : Bool :=
  waterBody && dumpingWaste

theorem waterBodyWasteDumping (waterBody dumpingWaste : Bool) (h : dumpingWaste = false) :
    waterBodyWasteDumpingApplies waterBody dumpingWaste = false := by
  simp [waterBodyWasteDumpingApplies, *]

example : waterBodyWasteDumpingApplies true true = true := by decide
example : waterBodyWasteDumpingApplies true false = false := by decide
```

</details>

> 第二十七条　在保护传承广安特色优秀文化资源方面，倡导和鼓励下列行为：
> （一）缅怀邓小平丰功伟绩，坚定“一定要把广安建设好”的信心；
> （二）讲好革命故事，弘扬红岩精神，传承红色基因；
> （三）挖掘和传承巴文化、賨人文化、宋元文化、三线建设文化等地方特色文化，赓续广安文脉；
> （四）保护和传承渠江船工号子、华蓥山滑竿抬幺妹、宕渠双竹连响等非物质文化遗产；
> （五）保护和利用“邓小平故居”“广安白塔”等文物。

[第 27 条 · 第四项非物质文化遗产 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L229)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项非物质文化遗产。倡导和鼓励保护、传承渠江船工号子、华蓥山滑竿抬幺妹及宕渠双竹连响。 -/
def localIntangibleHeritageApplies (protecting transmitting listedHeritage : Bool) : Bool :=
  listedHeritage && (protecting || transmitting)

theorem localIntangibleHeritage (protecting transmitting listedHeritage : Bool) (h : transmitting = true) (hl : listedHeritage = true) :
    localIntangibleHeritageApplies protecting transmitting listedHeritage = true := by
  simp [localIntangibleHeritageApplies, *]

example : localIntangibleHeritageApplies false true true = true := by decide
example : localIntangibleHeritageApplies true false false = false := by decide
```

</details>

> 第三十六条　市、县级精神文明建设指导机构的办事机构指导有关部门建立文明行为记录制度，对见义勇为、志愿服务、慈善公益等文明行为信息和受到行政处罚的不文明行为信息进行记录，依照有关法律法规加强文明行为信息的使用。

[第 36 条 · 文明行为记录制度的记录范围 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L249)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为记录制度的记录范围。记录志愿服务等文明行为信息及受到行政处罚的不文明行为信息。 -/
def civilityRecordScopeApplies (volunteerService uncivilBehavior administrativePenalty : Bool) : Bool :=
  volunteerService || (uncivilBehavior && administrativePenalty)

theorem civilityRecordScope (volunteerService uncivilBehavior administrativePenalty : Bool) (h : volunteerService = false) (hp : administrativePenalty = false) :
    civilityRecordScopeApplies volunteerService uncivilBehavior administrativePenalty = false := by
  simp [civilityRecordScopeApplies, *]

example : civilityRecordScopeApplies false true true = true := by decide
example : civilityRecordScopeApplies false true false = false := by decide
```

</details>

> 第三十八条　新闻媒体加强文明行为和文明行为促进工作的公益性宣传和舆论监督，对文明行为、先进事迹进行褒扬，对不文明行为进行批评，依法曝光。

[第 38 条 · 媒体褒扬职责 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L264)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体褒扬职责。新闻媒体对文明行为及先进事迹进行褒扬。 -/
def mediaCommendationScopeApplies (newsMedium civilConduct exemplaryDeeds : Bool) : Bool :=
  newsMedium && (civilConduct || exemplaryDeeds)

theorem mediaCommendationScope (newsMedium civilConduct exemplaryDeeds : Bool) (h : newsMedium = true) (he : exemplaryDeeds = true) :
    mediaCommendationScopeApplies newsMedium civilConduct exemplaryDeeds = true := by
  simp [mediaCommendationScopeApplies, *]

example : mediaCommendationScopeApplies true false true = true := by decide
example : mediaCommendationScopeApplies false true false = false := by decide
```

</details>

> 第四十条　行为人因实施不文明行为，多次受到行政处理仍不改正的，负责处理的行政机关可以依法在一定范围内公开其不文明行为，但是应当依法保护行为人的个人隐私和其他合法权益。

[第 40 条 · 依法公开及权益保护 · 查看 Lean 形式化](广安市文明行为促进条例.lean#L279)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法公开及权益保护。对多次受到行政处理仍不改正的不文明行为，负责处理的行政机关依法在一定范围内公开时应保护个人隐私和其他合法权益。 -/
def uncivilConductDisclosureApplies (repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected : Bool) : Bool :=
  repeatedTreatment && stillUncorrected && responsibleAgency && lawfulLimitedPublication && rightsProtected

theorem uncivilConductDisclosure (repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected : Bool) (h : rightsProtected = false) :
    uncivilConductDisclosureApplies repeatedTreatment stillUncorrected responsibleAgency lawfulLimitedPublication rightsProtected = false := by
  simp [uncivilConductDisclosureApplies, *]

example : uncivilConductDisclosureApplies true true true true true = true := by decide
example : uncivilConductDisclosureApplies true true true true false = false := by decide
```

</details>

### [广安市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79)

索引公布日 2024-12-06，施行日 2025-01-01。

> 第十九条　可移动红色资源保护责任人应当根据红色资源的不同属性，按照法律、法规和相关技术规范要求，采取下列保护措施：
> （一）开展日常巡查和维护保养；
> （二）配备必要的防火、防盗、防尘、防潮、防光、防高温、防有害生物、防有害气体等保护设施，根据有关规定建立安全防护管理制度；
> （三）对出现霉烂、虫蛀、破损、字迹褪变等情况的文献资料，以及出现粘连、发黄、褪色、磁化等情况的声像资料，及时采取有效措施进行抢救和保护；
> （四）其他有利于保护的措施。

[第 19 条 · 可移动红色资源的日常维护和受损资料抢救 · 查看 Lean 形式化](广安市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 可移动红色资源的日常维护和受损资料抢救。按资源属性和适用规范开展日常巡查及维护保养。发现受损文献或声像资料时，及时采取有效措施抢救和保护。 -/
def routineCareAndRescueFulfilled (inspection maintenance damagedRecords timelyEffectiveRescue : Bool) : Bool :=
  inspection && maintenance && (!damagedRecords || timelyEffectiveRescue)

theorem inspectionDoesNotReplaceTimelyRescue :
    routineCareAndRescueFulfilled true true true false = false := by
  decide

example : routineCareAndRescueFulfilled true true true true = true := by decide
example : routineCareAndRescueFulfilled true false false true = false := by decide
```

</details>

### [广安市西溪河岸线保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088)

索引公布日 2021-12-02，施行日 2022-01-01。

> 第二十条　发挥岸线旅游资源禀赋，鼓励和促进打造特色文化、生态康养、观光度假、休闲娱乐、运动健身等文化旅游产业集聚区。

[第 20 条 · 西溪河岸线文化旅游产业集聚区的鼓励和促进 · 查看 Lean 形式化](广安市西溪河岸线保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 西溪河岸线文化旅游产业集聚区的鼓励和促进。结合岸线旅游资源禀赋，鼓励和促进打造文化旅游产业集聚区。原文列举特色文化、生态康养、观光度假、休闲娱乐和运动健身等方向。 -/
inductive ShorelineTourismTheme where
  | distinctiveCulture
  | ecologicalWellness
  | sightseeingVacation
  | leisureEntertainment
  | sportsFitness
  | otherCultureTourism
  | unrelated

def isEncouragedShorelineCluster (usesShorelineTourismResources isIndustryCluster : Bool)
    (theme : ShorelineTourismTheme) : Bool :=
  usesShorelineTourismResources && isIndustryCluster &&
    (match theme with
    | .unrelated => false
    | _ => true)

theorem shorelineSightseeingClusterMatchesPolicy :
    isEncouragedShorelineCluster true true .sightseeingVacation = true := by decide

example : isEncouragedShorelineCluster true true .otherCultureTourism = true := by decide
example : isEncouragedShorelineCluster true false .sportsFitness = false := by decide
```

</details>

> 第三十二条　市人民政府派出机关参照执行本条例对县级人民政府的职责规定。

[第 32 条 · 市人民政府派出机关参照执行县级人民政府职责 · 查看 Lean 形式化](广安市西溪河岸线保护条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府派出机关参照执行县级人民政府职责。对本条例规定的县级人民政府职责，市人民政府派出机关参照执行。 -/
inductive ShorelineDutyActor where
  | countyGovernment
  | municipalDispatchedAgency
  | other

inductive ShorelineDutyStatus where
  | direct
  | byReference
  | outsideRule
  deriving DecidableEq

def shorelineCountyDutyStatus (actor : ShorelineDutyActor)
    (isCountyDutyUnderThisRegulation : Bool) : ShorelineDutyStatus :=
  if isCountyDutyUnderThisRegulation then
    match actor with
    | .countyGovernment => .direct
    | .municipalDispatchedAgency => .byReference
    | .other => .outsideRule
  else
    .outsideRule

theorem municipalAgencyFollowsCountyDutiesByReference :
    shorelineCountyDutyStatus .municipalDispatchedAgency true = .byReference := by decide

example : shorelineCountyDutyStatus .countyGovernment true = .direct := by decide
example : shorelineCountyDutyStatus .municipalDispatchedAgency false = .outsideRule := by decide
```

</details>

### [广安市集中式饮用水安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273)

索引公布日 2017-09-30，施行日 2018-01-01。

> 第二条　本条例所称集中式饮用水，是指从水源地集中取水，经供水企业统一净化和消毒后，进入输水管网送至用户且日供水规模达到一百立方米或者供水人口一千人以上的饮用水。
> 集中式饮用水安全包括水质安全和水量安全。水质安全是指集中式饮用水水源、出厂水和管网末梢水水质符合国家饮用水相关卫生标准；水量安全是指集中式饮用水水量能够持续、稳定满足居民生活用水需求。

[第 2 条 · 规模条件 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规模条件。集中式饮用水日供水量达一百立方米或者供水人口一千人以上。 -/
def art2 (dailyVolume population : Nat) : Bool :=
  decide (100 ≤ dailyVolume ∨ 1000 ≤ population)
theorem scaleMeetsEitherThreshold : art2 99 1000 = true := by decide
example : art2 100 999 = true := by decide
example : art2 99 999 = false := by decide
```

</details>

> 第十九条　市、县级环境保护和水行政主管部门应当会同供水企业，根据国家有关规定和监测规范的要求，对集中式饮用水水源地水质进行实时监测，发现水质不符合国家相关标准的，供水企业应当立即启动应急预案，并将实际情况及时上报当地人民政府及相关部门。

[第 19 条 · 异常报告 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 异常报告。不达相关标准时，供水企业应及时向当地政府及相关部门报告。 -/
def art19 (belowNationalStandard timelyReport : Bool) : Bool :=
  !belowNationalStandard || timelyReport
theorem art19TriggeredDuty : art19 true false = false := by decide
example : art19 true true = true := by decide
example : art19 true false = false := by decide
```

</details>

> 第二十条　集中式饮用水水源的保护除遵守本条例规定外，法律、法规已有相应规定的，从其规定。

[第 20 条 · 规范适用 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规范适用。法律法规已有相应规定时从其规定。 -/
def art20 (otherLegalRuleExists appliesOtherLegalRule : Bool) : Bool :=
  !otherLegalRuleExists || appliesOtherLegalRule
theorem art20TriggeredDuty : art20 true false = false := by decide
example : art20 true true = true := by decide
example : art20 true false = false := by decide
```

</details>

> 第二十一条　从事集中式饮用水生产供应的企业，依法取得公共供水特许经营、取水许可和卫生许可证后，方可开展生产经营活动。

[第 21 条 · 生产经营许可 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营许可。开展生产经营前需依法取得公共供水特许经营、取水许可及卫生许可证。 -/
def art21 (publicSupplyFranchise withdrawalPermit healthPermit : Bool) : Bool :=
  publicSupplyFranchise && withdrawalPermit && healthPermit
theorem art21AllConditions : art21 true true true = true := by decide
example : art21 true true true = true := by decide
example : art21 false true true = false := by decide
```

</details>

> 第三十五条　违反本条例第二十七条第一款规定，城市供水企业未建立完整档案的，由城市管理行政执法部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。
> 村镇供水企业未建立完整档案的，由水行政主管部门给予警告，责令限期改正，并处五百元以上五千元以下的罚款；逾期不改的，处五千元以上一万元以下的罚款。

[第 35 条 · 档案责任 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 档案责任。供水企业未建完整档案时触发警告和责令限期改正。 -/
def art35 (incompleteArchives warningAndCorrectionDeadline : Bool) : Bool :=
  !incompleteArchives || warningAndCorrectionDeadline
theorem art35TriggeredDuty : art35 true false = false := by decide
example : art35 true true = true := by decide
example : art35 true false = false := by decide
```

</details>

> 第三十八条　本市行政区域内有权机关、有关单位应当对于因集中式饮用水水源受到污染、众多消费者合法权益等社会公共利益受到损害而提起的诉讼，依法予以支持和配合。

[第 38 条 · 诉讼支持 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉讼支持。因水源污染及公共利益受损提起诉讼时有权机关及有关单位依法支持配合。 -/
def art38 (coveredPublicInterestLawsuit lawfulSupportAndCooperation : Bool) : Bool :=
  !coveredPublicInterestLawsuit || lawfulSupportAndCooperation
theorem art38TriggeredDuty : art38 true false = false := by decide
example : art38 true true = true := by decide
example : art38 true false = false := by decide
```

</details>

> 第三十九条　本条例自2018年1月1日起施行。
> PAGE
> — 2 —

[第 39 条 · 施行起点 · 查看 Lean 形式化](广安市集中式饮用水安全管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点。自2018年1月1日起施行。 -/
def art39 (date : Nat) : Bool := decide (20180101 ≤ date)
theorem commencementBoundary : art39 20180101 = true := by decide
example : art39 20180102 = true := by decide
example : art39 20171231 = false := by decide
```

</details>

### [邓小平故里历史文化遗存保护条例](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4)

索引公布日 2021-10-11，施行日 2022-01-01。

> 第一条　邓小平是中华人民共和国的开国元勋，中国社会主义改革开放和现代化建设的总设计师，中国特色社会主义道路的开创者，邓小平理论的主要创立者。邓小平的贡献，不仅改变了中国人民的历史命运，而且改变了世界的历史进程。为了加强邓小平故里历史文化遗存的保护，更好发挥爱国主义教育基地作用，传承弘扬社会主义核心价值观，根据
> 《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》等法律法规，结合广安市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。以保护文化遗存、发挥爱国主义教育基地作用和传承弘扬社会主义核心价值观为目的。 -/
def art1 (protectsHeritage supportsPatrioticEducation promotesCoreValues : Bool) : Bool :=
  protectsHeritage && supportsPatrioticEducation && promotesCoreValues
theorem art1AllConditions : art1 true true true = true := by decide
example : art1 true true true = true := by decide
example : art1 false true true = false := by decide
```

</details>

> 第六条　邓小平故里历史文化遗存保护管理，实行责任单位制度。保护管理责任单位按下列规定分类确定：
> （一）文物保护管理责任单位为文物所有人或者使用人；
> （二）遗址、纪念地有隶属单位或者单独设立单位的，该单位为保护管理责任单位；
> （三）遗址、纪念地跨行政区域的，由共同的上一级人民政府指定保护管理责任单位；
> （四）本款第二项、第三项以外的遗址、纪念地，保护管理责任单位为所在地的乡镇人民政府或者街道办事处；
> （五）其他不能确定保护管理责任单位的，由市人民政府指定责任单位。

[第 6 条 · 跨行政区域遗址和纪念地 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跨行政区域遗址和纪念地。由共同的上一级人民政府指定责任单位。 -/
def art6 (crossBoundarySite commonHigherGovernmentDesignated : Bool) : Bool :=
  !crossBoundarySite || commonHigherGovernmentDesignated
theorem art6TriggeredDuty : art6 true false = false := by decide
example : art6 true true = true := by decide
example : art6 true false = false := by decide
```

</details>

> 第七条　邓小平故里历史文化遗存保护、管理和传承、利用所需经费属于地方承担的，按照事权与财权相匹配的原则，纳入市、县级预算予以保障。

[第 7 条 · 地方承担经费 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方承担经费。地方承担的经费按事权财权匹配纳入市县级预算。 -/
def art7 (localExpense matchedMunicipalCountyBudget : Bool) : Bool :=
  !localExpense || matchedMunicipalCountyBudget
theorem art7TriggeredDuty : art7 true false = false := by decide
example : art7 true true = true := by decide
example : art7 true false = false := by decide
```

</details>

> 第十四条　邓小平故里历史文化遗存实行分类分级分区保护，分别制定保护标准、建立保护制度。

[第 14 条 · 保护制度 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护制度。分类分级分区保护分别制定标准及建立制度。 -/
def art14 (classification grading zoning standards systems : Bool) : Bool :=
  classification && grading && zoning && standards && systems
theorem art14AllConditions : art14 true true true true true = true := by decide
example : art14 true true true true true = true := by decide
example : art14 false true true true true = false := by decide
```

</details>

> 第二十二条　邓小平故里历史文化遗存，实行分区保护制度。按照保护规划分为核心保护区、建设控制区、风貌协调区。
> 列入保护名录、需要分区保护的保护对象，分区范围由市人民政府结合国土空间规划确定。

[第 22 条 · 划定范围 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定范围。列入名录且需分区保护的对象由市政府结合国土空间规划确定范围。 -/
def art22 (listed requiresZoning municipalDetermination integratesSpatialPlan : Bool) : Bool :=
  listed && requiresZoning && municipalDetermination && integratesSpatialPlan
theorem art22AllConditions : art22 true true true true = true := by decide
example : art22 true true true true = true := by decide
example : art22 false true true true = false := by decide
```

</details>

> 第三十一条　市人民政府统筹规划邓小平故里历史文化品牌建设，发挥其铸魂育人的社会功能，发展相关文化事业、文化产业、红色旅游业，建设具有影响力的驰名品牌和旅游目的地，弘扬社会主义核心价值观。

[第 31 条 · 品牌建设 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 品牌建设。市政府统筹品牌建设，发展文化事业、文化产业和红色旅游业。 -/
def art31 (municipalPlanning culturalServices culturalIndustry redTourism : Bool) : Bool :=
  municipalPlanning && culturalServices && culturalIndustry && redTourism
theorem art31AllConditions : art31 true true true true = true := by decide
example : art31 true true true true = true := by decide
example : art31 false true true true = false := by decide
```

</details>

> 第五十三条　市人民政府派出机关参照执行本条例对县级人民政府的职责规定。

[第 53 条 · 参照执行 · 查看 Lean 形式化](邓小平故里历史文化遗存保护条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行。市人民政府派出机关参照县级人民政府职责规定执行。 -/
def art53 (municipalDispatchedAgency followsCountyDutiesByReference : Bool) : Bool :=
  !municipalDispatchedAgency || followsCountyDutiesByReference
theorem art53TriggeredDuty : art53 true false = false := by decide
example : art53 true true = true := by decide
example : art53 true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [广安市人民代表大会及其常务委员会立法条例](原文/广安市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307) | 70 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 义务](行为规范001.lean#L19) · [第 10 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 11 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 14 条 · 主体许可行为](条文补录901.lean#L12) · [第 15 条 · 办理程度核对](条文补录2501.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L14) · [第 17 条 · 组织活动](条文补录1701.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L23) · [第 19 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 20 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 21 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 23 条 · 任一情形](条文补录001.lean#L14) · [第 24 条 · 并列行为核对](条文补录2301.lean#L12) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 条件义务](条文补录401.lean#L28) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 38 条 · 明确事项核对](条文补录3001.lean#L12) · [第 39 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 40 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 41 条 · 条件义务](条文补录401.lean#L54) · [第 42 条 · 阶段义务](条文补录501.lean#L15) · [第 43 条 · 报告报送要求](条文补录2401.lean#L11) · [44](广安市人民代表大会及其常务委员会立法条例.lean#L13) · [第 45 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 47 条 · 议程及表决前阶段核对](条文补录5101.lean#L68) · [第 48 条 · 可选决策程序](条文补录3101.lean#L54) · [第 49 条 · 全体过半数核对](条文补录3601.lean#L12) · [第 50 条 · 可选办理方式](条文补录3101.lean#L68) · [第 51 条 · 日数余量](条文补录001.lean#L31) · [第 52 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 53 条 · 选项和选项分句分别核对](条文补录10301.lean#L12) · [第 54 条 · 日数余量](条文补录001.lean#L45) · [第 55 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 56 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L12) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 59 条 · 办理管理主体](条文补录2201.lean#L12) · [第 60 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 61 条 · 加强工作](条文补录1701.lean#L25) · [第 62 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 64 条 · 条件许可行为](条文补录901.lean#L25) · [第 65 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 66 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 67 条 · 办理程度核对](条文补录2501.lean#L26) · [第 68 条 · 办理管理主体](条文补录2201.lean#L25) · [第 69 条 · 标准规范核对](条文补录1401.lean#L13) · [第 70 条 · 何时开始施行](条文补录14201.lean#L14) |
| [广安市公共餐具饮具消毒管理条例](原文/广安市公共餐具饮具消毒管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643bdbe93385) | 38 | [1](广安市公共餐具饮具消毒管理条例.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 规定要求核对](条文补录1401.lean#L26) · [4](广安市公共餐具饮具消毒管理条例.lean#L22) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [6](广安市公共餐具饮具消毒管理条例.lean#L34) · [第 7 条 · 并列两项任务](条文补录1101.lean#L13) · [8](广安市公共餐具饮具消毒管理条例.lean#L123) · [第 9 条 · 条件禁止](条文补录401.lean#L80) · [第 10 条 · 数量下限](条文补录101.lean#L26) · [第 11 条 · 分项义务](条文补录301.lean#L33) · [第 12 条 · 数量下限](条文补录101.lean#L43) · [13](广安市公共餐具饮具消毒管理条例.lean#L133) · [第 14 条 · 鼓励事项](条文补录1501.lean#L12) · [第 15 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 16 条 · 条件义务](条文补录401.lean#L93) · [第 17 条 · 分项义务](条文补录301.lean#L56) · [第 18 条 · 加强工作](条文补录1701.lean#L38) · [19](广安市公共餐具饮具消毒管理条例.lean#L144) · [第 20 条 · 数量下限](条文补录101.lean#L62) · [第 21 条 · 列举情形之一](条文补录301.lean#L77) · [第 22 条 · 并列义务](条文补录401.lean#L106) · [23](广安市公共餐具饮具消毒管理条例.lean#L45) · [第 24 条 · 期限余量](数值规则.lean#L11) · [第 25 条 · 条件禁止](条文补录401.lean#L119) · [第 26 条 · 普遍禁止](条文补录701.lean#L14) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L13) · [28](广安市公共餐具饮具消毒管理条例.lean#L56) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L12) · [30](广安市公共餐具饮具消毒管理条例.lean#L67) · [第 31 条 · 罚款区间](条文补录001.lean#L58) · [第 32 条 · 罚款区间](条文补录001.lean#L81) · [第 33 条 · 罚款区间](条文补录001.lean#L104) · [34](广安市公共餐具饮具消毒管理条例.lean#L154) · [35](广安市公共餐具饮具消毒管理条例.lean#L91) · [第 36 条 · 法律法规转致](条文补录1001.lean#L13) · [37](广安市公共餐具饮具消毒管理条例.lean#L102) · [第 38 条 · 何时开始施行](条文补录001.lean#L117) |
| [广安市城乡污水处理条例](原文/广安市城乡污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L25) · [5](广安市城乡污水处理条例.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 7 条 · 并列三项任务](条文补录1101.lean#L26) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L60) · [第 10 条 · 义务](行为规范001.lean#L30) · [第 11 条 · 标准规范核对](条文补录1401.lean#L52) · [第 12 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 15 条 · 并列义务](条文补录401.lean#L132) · [第 16 条 · 义务](行为规范001.lean#L34) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 20 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 21 条 · 日数余量](条文补录001.lean#L130) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [23](广安市城乡污水处理条例.lean#L27) · [24](广安市城乡污水处理条例.lean#L48) · [第 25 条 · 义务](行为规范001.lean#L38) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 27 条 · 立即办理](条文补录1201.lean#L26) · [第 28 条 · 义务](行为规范001.lean#L46) · [第 29 条 · 逐年办理](条文补录1201.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L50) · [第 31 条 · 义务](行为规范001.lean#L54) · [第 32 条 · 义务](行为规范001.lean#L58) · [第 33 条 · 义务](行为规范001.lean#L62) · [第 34 条 · 义务](行为规范001.lean#L66) · [第 35 条 · 义务接收对象核对](条文补录2901.lean#L12) · [第 36 条 · 周期办理](条文补录1201.lean#L52) · [第 37 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 38 条 · 任一情形](条文补录001.lean#L143) · [第 39 条 · 罚款区间](条文补录001.lean#L164) · [第 40 条 · 罚款区间](条文补录001.lean#L177) · [第 41 条 · 罚款区间](条文补录001.lean#L190) · [42](广安市城乡污水处理条例.lean#L66) · [第 43 条 · 罚款区间](条文补录001.lean#L203) · [第 44 条 · 罚款区间](条文补录001.lean#L216) · [第 45 条 · 层级履行核对](条文补录4701.lean#L13) · [46](施行日期.lean#L1) |
| [广安市城市公共汽车客运安全规定](原文/广安市城市公共汽车客运安全规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7988f1c82422) | 10 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 已有规定转致核对](条文补录3301.lean#L26) · [4](广安市城市公共汽车客运安全规定.lean#L11) · [5](广安市城市公共汽车客运安全规定.lean#L36) · [第 6 条 · 主体许可行为](条文补录901.lean#L38) · [第 7 条 · 罚款区间](数值规则.lean#L26) · [第 8 条 · 并列四项任务](条文补录1101.lean#L52) · [第 9 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 10 条 · 何时开始施行](条文补录14201.lean#L28) |
| [广安市城市绿化条例](原文/广安市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](广安市城市绿化条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L51) · [6](广安市城市绿化条例.lean#L22) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [9](广安市城市绿化条例.lean#L35) · [第 10 条 · 条件义务](条文补录401.lean#L145) · [第 11 条 · 条件义务](条文补录401.lean#L158) · [第 12 条 · 比例下限](条文补录101.lean#L74) · [第 13 条 · 比例下限](条文补录101.lean#L88) · [第 14 条 · 数量下限](条文补录101.lean#L106) · [第 15 条 · 数量下限](条文补录101.lean#L117) · [第 16 条 · 数量下限](条文补录101.lean#L132) · [第 17 条 · 比例下限](条文补录101.lean#L150) · [18](广安市城市绿化条例.lean#L50) · [第 19 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 22 条 · 明确事项核对](条文补录3001.lean#L25) · [第 23 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 24 条 · 两项禁止](条文补录601.lean#L14) · [第 25 条 · 条件义务](条文补录401.lean#L171) · [26](广安市城市绿化条例.lean#L69) · [第 27 条 · 规划方案核对](条文补录1401.lean#L65) · [第 28 条 · 比例下限](条文补录101.lean#L167) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 30 条 · 鼓励事项](条文补录1501.lean#L26) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 33 条 · 期限余量](数值规则.lean#L47) · [34](广安市城市绿化条例.lean#L82) · [第 35 条 · 两类引用要求核对](条文补录5201.lean#L27) · [36](广安市城市绿化条例.lean#L101) · [第 37 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 38 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 39 条 · 条件义务](条文补录401.lean#L184) · [第 40 条 · 禁止行为](条文补录001.lean#L229) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L73) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 44 条 · 分句条件义务](条文补录601.lean#L27) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [49](广安市城市绿化条例.lean#L116) · [第 50 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 51 条 · 何时开始施行](条文补录14201.lean#L42) |
| [广安市市容环境卫生条例](原文/广安市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [4](广安市市容环境卫生条例.lean#L11) · [第 5 条 · 会同办理事项与权限核对](条文补录9801.lean#L12) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L78) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 指定主体实际经办的核对](条文补录14804.lean#L10) · [第 10 条 · 规划方案核对](条文补录1401.lean#L78) · [第 11 条 · 分项义务](条文补录301.lean#L98) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L26) · [13](广安市市容环境卫生条例.lean#L27) · [第 14 条 · 分项义务](条文补录301.lean#L116) · [第 15 条 · 禁止行为](条文补录001.lean#L249) · [第 16 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L80) · [第 20 条 · 义务](行为规范001.lean#L84) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 可选行为记录](条文补录9901.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 主语或事项与履行记录](条文补录14803.lean#L12) · [第 25 条 · 适应关系核对](条文补录2701.lean#L51) · [第 26 条 · 禁止行为](条文补录001.lean#L268) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 31 条 · 标准规范核对](条文补录1401.lean#L91) · [第 32 条 · 制定编制主体](条文补录2201.lean#L38) · [第 33 条 · 同一义务下的连续要求记录](条文补录14801.lean#L11) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 35 条 · 罚款区间](条文补录001.lean#L292) · [第 36 条 · 罚款区间](数值规则.lean#L68) · [第 37 条 · 处罚条件及认定核对](条文补录14401.lean#L11) · [第 38 条 · 处罚条件及认定核对](条文补录14401.lean#L29) · [第 39 条 · 同版引条前件](条文补录10201.lean#L12) · [第 40 条 · 处理依据转引核对](条文补录14802.lean#L11) · [41](广安市市容环境卫生条例.lean#L42) · [第 42 条 · 何时开始施行](条文补录14402.lean#L14) |
| [广安市文明行为促进条例](原文/广安市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L136) · [第 3 条 · 符合关系核对](条文补录2701.lean#L64) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 周期办理](条文补录1201.lean#L65) · [第 8 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 9 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [10](广安市文明行为促进条例.lean#L11) · [第 11 条 · 义务](行为规范001.lean#L12) · [12](广安市文明行为促进条例.lean#L26) · [13](广安市文明行为促进条例.lean#L45) · [14](广安市文明行为促进条例.lean#L65) · [15](广安市文明行为促进条例.lean#L90) · [16](广安市文明行为促进条例.lean#L114) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L46) · [19](广安市文明行为促进条例.lean#L142) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L63) · [21](广安市文明行为促进条例.lean#L165) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L80) · [23](广安市文明行为促进条例.lean#L186) · [24](广安市文明行为促进条例.lean#L205) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 26 条 · 按项核对办理规定](条文补录9301.lean#L114) · [27](广安市文明行为促进条例.lean#L229) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 30 条 · 主体许可行为](条文补录901.lean#L51) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 32 条 · 办理程度核对](条文补录2501.lean#L91) · [第 33 条 · 鼓励事项](条文补录1501.lean#L40) · [第 34 条 · 分句条件义务](条文补录601.lean#L53) · [第 35 条 · 适用语境与行使权利](条文补录14403.lean#L11) · [36](广安市文明行为促进条例.lean#L249) · [第 37 条 · 鼓励事项](条文补录1501.lean#L54) · [38](广安市文明行为促进条例.lean#L264) · [第 39 条 · 处罚条件及认定核对](条文补录14401.lean#L47) · [40](广安市文明行为促进条例.lean#L279) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 42 条 · 何时开始施行](条文补录14402.lean#L28) |
| [广安市红色资源保护传承条例](原文/广安市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310194064b66241e79) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 层级职责核对](条文补录4701.lean#L58) · [第 6 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 登记备案要求](条文补录2401.lean#L37) · [第 9 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 条件义务](条文补录401.lean#L223) · [第 11 条 · 数量下限](条文补录101.lean#L180) · [第 12 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L77) · [第 14 条 · 阶段义务](条文补录501.lean#L41) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L79) · [19](广安市红色资源保护传承条例.lean#L11) · [第 20 条 · 并列原则核对](条文补录1401.lean#L117) · [第 21 条 · 加强工作](条文补录1701.lean#L64) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 加强工作](条文补录1701.lean#L77) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 26 条 · 层级履行核对](条文补录4701.lean#L88) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 28 条 · 结合情形核对](条文补录2701.lean#L90) · [第 29 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 30 条 · 加强工作](条文补录1701.lean#L90) · [第 31 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 32 条 · 加强工作](条文补录1701.lean#L103) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 何时开始施行](条文补录001.lean#L330) |
| [广安市西溪河岸线保护条例](原文/广安市西溪河岸线保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e8f28848d0088) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 数量下限](条文补录101.lean#L196) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 层级职责核对](条文补录4701.lean#L103) · [第 6 条 · 分项义务](条文补录301.lean#L174) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 明示途径核对](条文补录2701.lean#L103) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 10 条 · 义务](行为规范001.lean#L98) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 条件义务](条文补录401.lean#L236) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 14 条 · 禁止行为](条文补录001.lean#L343) · [第 15 条 · 规划方案核对](条文补录1401.lean#L130) · [第 16 条 · 两项措施逐项核对](条文补录10401.lean#L31) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [20](广安市西溪河岸线保护条例.lean#L11) · [第 21 条 · 日数余量](条文补录001.lean#L366) · [第 22 条 · 层级职责核对](条文补录4701.lean#L118) · [第 23 条 · 义务与禁止](条文补录601.lean#L92) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L102) · [第 26 条 · 义务](行为规范001.lean#L106) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 28 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 29 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 30 条 · 罚款区间](条文补录001.lean#L379) · [第 31 条 · 罚款区间](数值规则.lean#L102) · [32](广安市西溪河岸线保护条例.lean#L38) · [第 33 条 · 何时开始施行](条文补录14201.lean#L56) |
| [广安市集中式饮用水安全管理条例](原文/广安市集中式饮用水安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](广安市集中式饮用水安全管理条例.lean#L11) · [第 3 条 · 地域和事项](条文补录301.lean#L198) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 公示公开要求](条文补录2401.lean#L50) · [第 9 条 · 并列义务](条文补录401.lean#L249) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 11 条 · 可选申请及提议](条文补录3101.lean#L96) · [第 12 条 · 并列行为核对](条文补录2301.lean#L82) · [第 13 条 · 制度运行与推行核对](条文补录15001.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 15 条 · 期限余量](数值规则.lean#L115) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 18 条 · 层级履行核对](条文补录4701.lean#L133) · [19](广安市集中式饮用水安全管理条例.lean#L23) · [20](广安市集中式饮用水安全管理条例.lean#L34) · [21](广安市集中式饮用水安全管理条例.lean#L45) · [第 22 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 23 条 · 规定要求核对](条文补录1401.lean#L143) · [第 24 条 · 规定要求核对](条文补录1401.lean#L156) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 26 条 · 阶段义务](条文补录501.lean#L54) · [第 27 条 · 义务](行为规范001.lean#L113) · [第 28 条 · 并列义务](条文补录401.lean#L262) · [第 29 条 · 周期办理](条文补录1201.lean#L104) · [第 30 条 · 义务](行为规范001.lean#L117) · [第 31 条 · 阶段义务](条文补录501.lean#L67) · [第 32 条 · 法律法规转致](条文补录1001.lean#L104) · [第 33 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 34 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [35](广安市集中式饮用水安全管理条例.lean#L56) · [第 36 条 · 罚款上限](条文补录101.lean#L211) · [第 37 条 · 责令事项核对](条文补录2601.lean#L12) · [38](广安市集中式饮用水安全管理条例.lean#L68) · [39](广安市集中式饮用水安全管理条例.lean#L79) |
| [邓小平故里历史文化遗存保护条例](原文/邓小平故里历史文化遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4) | 54 | [1](邓小平故里历史文化遗存保护条例.lean#L11) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 并列原则核对](条文补录1401.lean#L169) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [6](邓小平故里历史文化遗存保护条例.lean#L23) · [7](邓小平故里历史文化遗存保护条例.lean#L39) · [第 8 条 · 层级履行核对](条文补录4701.lean#L148) · [第 9 条 · 组织及个人监督权核对](条文补录4001.lean#L56) · [第 10 条 · 分句条件义务](条文补录601.lean#L105) · [第 11 条 · 分项义务](条文补录301.lean#L214) · [第 12 条 · 分句条件禁止](条文补录601.lean#L118) · [第 13 条 · 义务](行为规范001.lean#L124) · [14](邓小平故里历史文化遗存保护条例.lean#L50) · [第 15 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 18 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 19 条 · 普遍禁止](条文补录701.lean#L40) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 21 条 · 备案报送与收件事实](条文补录11601.lean#L13) · [22](邓小平故里历史文化遗存保护条例.lean#L61) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L124) · [第 24 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 25 条 · 协调关系核对](条文补录2701.lean#L129) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [第 27 条 · 并列行为核对](条文补录2301.lean#L96) · [第 28 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 29 条 · 禁止行为](条文补录001.lean#L394) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [31](邓小平故里历史文化遗存保护条例.lean#L73) · [第 32 条 · 办理程度核对](条文补录2501.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L128) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 37 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 40 条 · 义务](行为规范001.lean#L132) · [第 41 条 · 义务](行为规范001.lean#L136) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 43 条 · 可选行为记录](条文补录9901.lean#L31) · [第 44 条 · 义务](行为规范001.lean#L140) · [第 45 条 · 两项禁止](条文补录601.lean#L131) · [第 46 条 · 分项禁止](条文补录301.lean#L238) · [第 47 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 48 条 · 罚款区间](条文补录001.lean#L419) · [第 49 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 50 条 · 罚款区间](数值规则.lean#L130) · [第 51 条 · 法律法规转致](条文补录1001.lean#L117) · [第 52 条 · 义务](行为规范001.lean#L144) · [53](邓小平故里历史文化遗存保护条例.lean#L84) · [第 54 条 · 何时开始施行](条文补录14201.lean#L70) |
| [广安市海绵城市建设管理条例](原文/广安市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 统筹推进职责核对](条文补录2801.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 及时办理](条文补录1201.lean#L78) · [第 8 条 · 并列义务](条文补录401.lean#L197) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 10 条 · 规定要求核对](条文补录1401.lean#L104) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 12 条 · 层级履行核对](条文补录4701.lean#L28) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L148) · [第 16 条 · 义务](行为规范001.lean#L91) · [第 17 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 18 条 · 决定审批主体](条文补录2201.lean#L51) · [第 19 条 · 分项义务](条文补录301.lean#L153) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 分句条件义务](条文补录601.lean#L66) · [第 22 条 · 登记备案要求](条文补录2401.lean#L24) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 24 条 · 层级履行核对](条文补录4701.lean#L43) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 并列两项任务](条文补录1101.lean#L78) · [第 27 条 · 会同办理](条文补录1201.lean#L91) · [第 28 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 29 条 · 罚款区间](数值规则.lean#L88) · [第 30 条 · 法律法规转致](条文补录1001.lean#L78) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 何时开始施行](条文补录001.lean#L317) |

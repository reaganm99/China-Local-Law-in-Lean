# 聊城市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 22 件**　共归档 22 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 946 / 946 个可计条号，其中 924 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [聊城市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e)

索引公布日 2020-06-15，施行日 2020-09-01。

> 第八条　任何单位和个人有权劝阻、监督、向有关部门举报违反本条例的行为，可以通过12345市民热线举报。
> 受理举报的部门应当及时核实处理，并将处理情况告知举报人。
> 受理举报的部门应当对举报人信息予以保密，保护举报人的合法权益。
> 2.  养犬区划管理、免疫与登记

[第 8 条 · 第二款 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。受理部门及时核实处理并告知举报人处理情况。 -/
def acceptedReportHandled (timelyVerifiedAndHandled resultNotified : Bool) : Bool :=
  timelyVerifiedAndHandled && resultNotified

theorem acceptedReportDuties (verified notified : Bool) :
    acceptedReportHandled verified notified = true ↔ verified = true ∧ notified = true := by
  cases verified <;> cases notified <;> decide

example : acceptedReportHandled true true = true := by decide
example : acceptedReportHandled true false = false := by decide
```

</details>

> 第十一条　重点管理区内禁止饲养烈性犬和大型犬。
> 禁养犬的品种和标准由市级农业农村部门会同公安机关、城市管理部门确定，报市人民政府批准后向社会公布。
> 导盲犬、搜救犬的饲养和科研机构、动物园、专业表演团队等单位特殊需要犬只的饲养，不受第一款规定限制。

[第 11 条 · 第一款及第三款 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款及第三款。重点管理区的烈性犬及大型犬原则上禁养，导盲犬、搜救犬及单位特殊需要犬只适用例外。 -/
def keepingProhibited (keyArea fierce large guide rescue specialUnitNeed : Bool) : Bool :=
  keyArea && (fierce || large) && !(guide || rescue || specialUnitNeed)

theorem largeDogProhibition (fierce guide rescue specialUnitNeed : Bool) :
    keepingProhibited true fierce true guide rescue specialUnitNeed =
      !(guide || rescue || specialUnitNeed) := by
  cases fierce <;> rfl

example : keepingProhibited true false true false false false = true := by decide
example : keepingProhibited true false true true false false = false := by decide
example : keepingProhibited false true true false false false = false := by decide
```

</details>

> 第三十条　犬只收容救助场所应当对收容救助的犬只采取免疫和必要的医疗措施，建立犬只信息查询平台供公众免费查询。

[第 30 条 · 犬只收容救助场所的免费公开查询义务 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只收容救助场所的免费公开查询义务。核查场所是否建立供公众免费查询的犬只信息平台。节选平台义务。 -/
def meetsPublicLookupRequirement (hasDogInformationPlatform publicAccess chargesFee : Bool) : Bool :=
  hasDogInformationPlatform && publicAccess && !chargesFee

theorem chargingFailsPublicLookupRequirement (platform access : Bool) :
    meetsPublicLookupRequirement platform access true = false := by
  cases platform <;> cases access <;> decide

example : meetsPublicLookupRequirement true true false = true := by decide
example : meetsPublicLookupRequirement true true true = false := by decide
example : meetsPublicLookupRequirement true false false = false := by decide
```

</details>

> 第三十六条　犬只交易应当具备有效的狂犬病免疫、检疫合格证明和电子芯片植入的证明。

[第 36 条 · 犬只交易须具备的电子芯片植入证明 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只交易须具备的电子芯片植入证明。按有无有效证明核验其中一项交易文书要求。节选电子芯片植入证明要求。 -/
inductive ChipProof where
  | absent
  | invalid
  | valid

def chipProofDeficiency (isDogTransaction : Bool) (proof : ChipProof) : Bool :=
  isDogTransaction && (match proof with
    | .absent | .invalid => true
    | .valid => false)

theorem absentOrInvalidChipProofFails :
    chipProofDeficiency true .absent = true ∧
      chipProofDeficiency true .invalid = true := by decide

example : chipProofDeficiency true .valid = false := by decide
example : chipProofDeficiency true .absent = true := by decide
example : chipProofDeficiency false .absent = false := by decide
```

</details>

> 第四十六条　本条例第十二条所称的户，是以住所为单位，每处住所为一户。

[第 46 条 · 本条例第十二条中的户 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例第十二条中的户。以住所标识归并，同一处住所算一户，不同处住所分开计户。 -/
def sameArticleTwelveHousehold (firstResidence secondResidence : Nat) : Bool :=
  firstResidence == secondResidence

theorem sameResidenceFormsOneHousehold (residence : Nat) :
    sameArticleTwelveHousehold residence residence = true := by
  simp [sameArticleTwelveHousehold]

example : sameArticleTwelveHousehold 12 12 = true := by decide
example : sameArticleTwelveHousehold 12 13 = false := by decide
```

</details>

> 第四十七条　本条例所称的三日、五日、十日为工作日，不包括节假日。

[第 47 条 · 本条例所称的三日、五日和十日 · 查看 Lean 形式化](聊城市养犬管理条例.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本条例所称的三日、五日和十日。按工作日计数，节假日排除；日历中是否为工作日和节假日作为输入。 -/
inductive CoveredPeriod where
  | three | five | ten

structure CalendarDay where
  workday : Bool
  holiday : Bool

def reachesWorkdayLimit (period : CoveredPeriod) (days : List CalendarDay) : Bool :=
  let required := match period with
    | .three => 3
    | .five => 5
    | .ten => 10
  required ≤ (days.filter fun day => day.workday && !day.holiday).length

theorem holidayDoesNotAdvanceCoveredDeadline (period : CoveredPeriod)
    (day : CalendarDay) (days : List CalendarDay) (holiday : day.holiday = true) :
    reachesWorkdayLimit period (day :: days) = reachesWorkdayLimit period days := by
  simp [reachesWorkdayLimit, holiday]

example : reachesWorkdayLimit .three (List.replicate 3 ⟨true, false⟩) = true := by decide
example : reachesWorkdayLimit .three (⟨true, true⟩ :: List.replicate 2 ⟨true, false⟩) = false := by decide
example : reachesWorkdayLimit .ten (List.replicate 9 ⟨true, false⟩) = false := by decide
```

</details>

### [聊城市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735)

按索引 2017-03-30 公布版本，2017-03-30 施行。

> 第九条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。

[第 9 条 · 制定地方性法规时，上位法已明确规定的内容 · 查看 Lean 形式化](聊城市制定地方性法规条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定地方性法规时，上位法已明确规定的内容。对已有明确上位法规定的拟订内容，一般不作重复性规定。以通常情形为前提。 -/
def ordinaryDuplicationIssue (superiorLawClear repeatsContent : Bool) : Bool :=
  superiorLawClear && repeatsContent

theorem ordinaryDraftAvoidsDuplication (repeatsContent : Bool) :
    ordinaryDuplicationIssue true repeatsContent = repeatsContent := rfl

example : ordinaryDuplicationIssue true true = true := by decide
example : ordinaryDuplicationIssue true false = false := by decide
example : ordinaryDuplicationIssue false true = false := by decide
```

</details>

> 第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](聊城市制定地方性法规条例.lean#L13)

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

### [聊城市单用途预付消费卡管理条例](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c)

索引公布日 2023-01-31，施行日 2023-05-01。

> 第一条　为了加强单用途预付消费卡管理，保护消费者的合法权益，维护市场秩序，防范社会风险，根据《[中华人民共和国消费者权益保护法](javascript:SLC(211792,0))》《山东省消费者权益保护条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](聊城市单用途预付消费卡管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。保护消费者合法权益和维护市场秩序均属立法目的 -/
def consumerMarketPurposes (protectRights preserveOrder : Bool) : Bool := protectRights && preserveOrder

theorem consumerMarketPurposesApplies : consumerMarketPurposes true true = true := by decide

example : consumerMarketPurposes true true = true := by decide
example : consumerMarketPurposes true false = false := by decide
```

</details>

> 第二条　本市行政区域内单用途预付消费卡的发行、兑付及其监督管理等活动适用本条例，法律、法规另有规定的除外。
> 本条例所称单用途预付消费卡（以下简称"预付卡"），是指经营者以预收资金方式发行的，供消费者按照约定，在经营者乃至其所属集团、同一品牌特许经营体系内，可以分次兑付商品或者服务的实体凭证和虚拟凭证。实体凭证包括磁条卡、芯片卡、纸券等载体；虚拟凭证包括密码、串码、图形、生物特征信息以及其他约定信息等载体。

[第 2 条 · 条例适用 · 查看 Lean 形式化](聊城市单用途预付消费卡管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用。本市发行、兑付及监督管理活动适用条例，法律法规另有规定的除外 -/
def cardRegulationApplies (localActivity coveredActivity otherProvision : Bool) : Bool := localActivity && coveredActivity && !otherProvision

theorem cardRegulationAppliesApplies : cardRegulationApplies true true false = true := by decide

example : cardRegulationApplies true true false = true := by decide
example : cardRegulationApplies true true true = false := by decide
```

</details>

> 第七条　经营者可以发行不记名预付卡和记名预付卡，不记名预付卡单张限额不得超过1000元，记名预付卡单张限额不得超过5000元。记名预付卡可以挂失。
> 经营者应当对购卡消费者的身份信息和交易信息保密，不得泄露或者向第三方提供，法律、法规另有规定的除外。

[第 7 条 · 单卡限额 · 查看 Lean 形式化](聊城市单用途预付消费卡管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单卡限额。不记名卡上限一千元，记名卡上限五千元 -/
def cardAmountAllowed (named : Bool) (yuan : Nat) : Bool :=
  decide (yuan ≤ if named then 5000 else 1000)

theorem namedCardLimit : cardAmountAllowed true 5000 = true := by decide

example : cardAmountAllowed false 1000 = true := by decide
example : cardAmountAllowed false 1001 = false := by decide
example : cardAmountAllowed true 5001 = false := by decide
```

</details>

> 第十一条　经营者有下列可能影响预付卡兑付情形之一的，应当于三十日前在经营场所显著位置、协同服务平台等发布公告，同时以电话、短信、微信、电子邮件等形式告知已购买记名预付卡的消费者：
> （一）终止预付卡业务；
> （二）停业、歇业或者经营场所变更；
> （三）提供的商品或者服务发生重大变更；
> （四）法律、法规规定的其他情形。
> 经营者因前款情形不能继续提供商品或者服务的，或者预付卡余额不足以兑付单次最低消费项目的，消费者有权根据法律、法规的规定或者合同约定，要求经营者退回预付卡余额。

[第 11 条 · 终止业务公告及通知 · 查看 Lean 形式化](聊城市单用途预付消费卡管理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终止业务公告及通知。终止预付卡业务时提前三十日公告，并告知已购买记名卡的消费者 -/
def terminationNoticeComplete (days : Nat) (publicNotice namedBuyersNotified : Bool) : Bool :=
  decide (30 ≤ days) && publicNotice && namedBuyersNotified

theorem terminationNoticeBoundary : terminationNoticeComplete 30 true true = true := by decide

example : terminationNoticeComplete 29 true true = false := by decide
example : terminationNoticeComplete 30 true false = false := by decide
```

</details>

> 第十七条　本条例第十五条、第十六条规定的行政处罚，分别由市场监督管理、商务、教育体育、文化和旅游、民政、人力资源和社会保障、交通运输、卫生健康、综合行政执法等部门，按照市、县（市、区）人民政府确定的职责分工实施。

[第 17 条 · 行政处罚职责 · 查看 Lean 形式化](聊城市单用途预付消费卡管理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚职责。第十五、十六条处罚由有关部门按市、县级政府明确的职责分工实施 -/
def assignedPenaltyDepartment (coveredPenalty assignedDuty : Bool) : Bool := coveredPenalty && assignedDuty

theorem assignedPenaltyDepartmentApplies : assignedPenaltyDepartment true true = true := by decide

example : assignedPenaltyDepartment true true = true := by decide
example : assignedPenaltyDepartment true false = false := by decide
```

</details>

### [聊城市危险废物污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第一条　为了加强危险废物管理，防治危险废物污染，保障公众健康，维护生态安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。加强危险废物管理和防治危险废物污染均属立法目的 -/
def wasteManagementPurposes (strengthenManagement preventPollution : Bool) : Bool := strengthenManagement && preventPollution

theorem wasteManagementPurposesApplies : wasteManagementPurposes true true = true := by decide

example : wasteManagementPurposes true true = true := by decide
example : wasteManagementPurposes true false = false := by decide
```

</details>

> 第二条　本市行政区域内危险废物污染的防治及其监督管理，适用本条例。法律、法规对危险废物管理另有规定的，从其规定。

[第 2 条 · 属地适用 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地适用。本市的危险废物污染防治及监督管理适用本条例，另有规定时从其规定 -/
def localWasteScope (withinCity pollutionControlOrOversight otherProvision : Bool) : Bool := withinCity && pollutionControlOrOversight && !otherProvision

theorem localWasteScopeApplies : localWasteScope true true false = true := by decide

example : localWasteScope true true false = true := by decide
example : localWasteScope true true true = false := by decide
```

</details>

> 第三条　危险废物污染防治坚持预防为主、防治结合、全程控制、分类管理、污染担责，遵循减量化、资源化、无害化原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。污染防治坚持全程控制、分类管理和污染担责 -/
def wasteControlPrinciples (fullProcess classified polluterResponsibility : Bool) : Bool := fullProcess && classified && polluterResponsibility

theorem wasteControlPrinciplesApplies : wasteControlPrinciples true true true = true := by decide

example : wasteControlPrinciples true true true = true := by decide
example : wasteControlPrinciples true false true = false := by decide
```

</details>

> 第四条　本市各级人民政府对本行政区域内危险废物污染防治工作负责。
> 市人民政府生态环境主管部门对危险废物污染防治工作实施统一监督管理。
> 市、县（市、区）人民政府其他有关部门按照下列规定做好本行政区域内的危险废物污染防治监督管理工作：
> （一）卫生健康部门对医疗废物收集、运送、贮存、处置活动中的疾病防治工作实施监督管理；
> （二）交通运输部门负责危险废物道路运输的监督管理；
> （三）农业农村部门负责农药生产者、经营者、使用者履行农药包装废弃物回收处理义务的监督管理；
> （四）发展改革、教育体育、科学技术、工业和信息化、公安、财政、自然资源和规划、住房城乡建设、商务、投资促进、应急管理、城市管理（综合行政执法）等部门，在各自职责范围内负责危险废物污染防治的监督管理工作。

[第 4 条 · 统一监督机关 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一监督机关。市生态环境主管部门实施统一监督管理 -/
def unifiedWasteOversight (municipal ecologyDepartment : Bool) : Bool := municipal && ecologyDepartment

theorem unifiedWasteOversightApplies : unifiedWasteOversight true true = true := by decide

example : unifiedWasteOversight true true = true := by decide
example : unifiedWasteOversight false true = false := by decide
```

</details>

> 第十条　生态环境主管部门和市、县（市、区）人民政府负有危险废物污染防治监督管理职责的其他部门，应当对下列危险废物加强监督管理，定期开展排查，全面掌握其产生、贮存、利用、处置以及环境管理现状：
> （一）易燃、易爆、剧毒和易产生化学反应的危险废物；
> （二）金属表面处理、有色金属冶炼所产生的危险废物；
> （三）精（蒸）馏残渣、焚烧处置残渣等危险废物。

[第 10 条 · 定期排查 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期排查。主管部门对金属表面处理产生的危险废物定期排查 -/
def metalWasteInspection (responsibleDepartment metalTreatmentWaste : Bool) : Bool := responsibleDepartment && metalTreatmentWaste

theorem metalWasteInspectionApplies : metalWasteInspection true true = true := by decide

example : metalWasteInspection true true = true := by decide
example : metalWasteInspection false true = false := by decide
```

</details>

> 第十三条　对危险废物产生、收集、贮存、运输、利用或者处置中违反本条例规定的行为，应予处罚的，依照有关法律、法规的规定处置；构成犯罪的，依法追究刑事责任。
> 生态环境主管部门或者市、县（市、区）人民政府其他有关部门，在履行危险废物污染防治监督管理职责时，违反本条例规定，滥用职权、玩忽职守、徇私舞弊的，对负有责任的领导人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任。

[第 13 条 · 监管失职处分 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监管失职处分。监管履职存在条文列举行为时对负有责任的领导及其他直接责任人员依法处分 -/
def wasteOversightDiscipline (oversightDuty specifiedMisconduct responsiblePerson : Bool) : Bool := oversightDuty && specifiedMisconduct && responsiblePerson

theorem wasteOversightDisciplineApplies : wasteOversightDiscipline true true true = true := by decide

example : wasteOversightDiscipline true true true = true := by decide
example : wasteOversightDiscipline true true false = false := by decide
```

</details>

> 第十四条　新建、改建、扩建产生、贮存、利用、处置危险废物的建设项目，应当依法进行生态环境影响评价。生态环境影响评价文件确定需要配套建设的危险废物污染防治设施，应当与主体工程同时设计、同时施工、同时投入使用。
> 建设单位应当依照有关法律、法规的规定，对配套建设的危险废物污染防治设施进行验收，编制验收报告，并向社会公开。

[第 14 条 · 验收及公开 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 验收及公开。配套污染防治设施由建设单位验收，编制验收报告并向社会公开 -/
def facilityAcceptanceRecord (accepted reportPrepared publicized : Bool) : Bool := accepted && reportPrepared && publicized

theorem facilityAcceptanceRecordApplies : facilityAcceptanceRecord true true true = true := by decide

example : facilityAcceptanceRecord true true true = true := by decide
example : facilityAcceptanceRecord true true false = false := by decide
```

</details>

> 第二十条　收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装。
> 危险废物包装物和盛装危险废物的容器应当设置危险废物识别标志，包装物和容器外表层应当标明危险废物的形态、性质和安全防护要求。

[第 20 条 · 包装容器标识 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 包装容器标识。危险废物包装物和容器设置识别标志并标明形态、性质和安全防护要求 -/
def wasteContainerMarking (identifier form properties protectionRequirements : Bool) : Bool := identifier && form && properties && protectionRequirements

theorem wasteContainerMarkingApplies : wasteContainerMarking true true true true = true := by decide

example : wasteContainerMarking true true true true = true := by decide
example : wasteContainerMarking true true true false = false := by decide
```

</details>

> 第二十二条　本条例自2024年1月1日起施行。

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](聊城市危险废物污染防治条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。条文所载施行起点为2024年1月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def wasteTextCommencement (yyyymmdd : Nat) : Bool :=
  decide (20240101 ≤ yyyymmdd)

theorem wasteCommencementBoundary : wasteTextCommencement 20240101 = true := by decide

example : wasteTextCommencement 20240101 = true := by decide
example : wasteTextCommencement 20231231 = false := by decide
```

</details>

### [聊城市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3)

索引公布日 2024-11-25，施行日 2025-01-01。

> 第三条　古树名木以及古树后备资源的保护，坚持政府主导、社会参与、分级保护、原地保护、科学管护的原则。

[第 3 条 · 古树名木及古树后备资源的保护原则 · 查看 Lean 形式化](聊城市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树名木及古树后备资源的保护原则。保护工作应体现条文列举的五项原则。 -/
def meetsTreeProtectionPrinciples
    (governmentLed publicParticipation graded inPlace scientific : Bool) : Bool :=
  governmentLed && publicParticipation && graded && inPlace && scientific

theorem missingInPlaceProtectionFails (g p l s : Bool) :
    meetsTreeProtectionPrinciples g p l false s = false := by
  cases g <;> cases p <;> cases l <;> rfl

example : meetsTreeProtectionPrinciples true true true true true = true := rfl
example : meetsTreeProtectionPrinciples true true true false true = false := rfl
```

</details>

> 第十一条　县（市、区）人民政府古树名木主管部门应当根据每株古树名木的立地条件和生长现状，制定可行性保护方案，根据差异性保护需要为古树名木设置固定支撑架、防护围栏、排水沟渠等保护设施以及必要的安全警示标识；发现古树名木遭受损伤、病虫害或者出现明显的生长衰弱、濒危症状的，应当及时救治。

[第 11 条 · 县级主管部门对单株古树名木拟定保护方案 · 查看 Lean 形式化](聊城市古树名木保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县级主管部门对单株古树名木拟定保护方案。方案依据涵盖立地条件及生长现状。 -/
def coversPlanFactors (siteConditions currentGrowth : Bool) : Bool :=
  siteConditions && currentGrowth

theorem siteConditionsAloneInsufficient :
    coversPlanFactors true false = false := rfl

example : coversPlanFactors true true = true := rfl
example : coversPlanFactors false true = false := rfl
```

</details>

### [聊城市城乡网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e)

索引公布日 2023-10-10，施行日 2023-11-01。

> 第三条　网格化服务管理坚持党委领导、政府负责、社会协同、公众参与、法治保障、科技支撑的原则。

[第 3 条 · 网格化服务管理的列举原则 · 查看 Lean 形式化](聊城市城乡网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 网格化服务管理的列举原则。管理安排同时体现党委领导、政府负责、社会协同、公众参与、法治保障与科技支撑。 -/
def meetsGridPrinciples
    (partyLeadership governmentResponsibility socialCooperation publicParticipation
      ruleOfLaw technologySupport : Bool) : Bool :=
  partyLeadership && governmentResponsibility && socialCooperation &&
    publicParticipation && ruleOfLaw && technologySupport

theorem publicParticipationRequired :
    meetsGridPrinciples true true true false true true = false := rfl

example : meetsGridPrinciples true true true true true true = true := rfl
example : meetsGridPrinciples true true true true false true = false := rfl
```

</details>

> 第七条　网格由县（市、区）网格化服务管理机构按照有关规定，会同人民政府相关部门、单位统一划分，并可以根据工作需要适时调整。
> 除前款规定的网格外，其他任何部门和单位不得另行设置网格，法律法规另有规定的除外。

[第 7 条 · 其他部门或单位另行设置网格 · 查看 Lean 形式化](聊城市城乡网格化服务管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他部门或单位另行设置网格。其他部门或单位另行设网格，无法律法规另有规定时受禁止。 -/
def separateGridProhibited
    (otherDepartmentOrUnit separatelyEstablishes statutoryException : Bool) : Bool :=
  otherDepartmentOrUnit && separatelyEstablishes && !statutoryException

theorem statutoryExceptionLiftsGeneralProhibition (other separate : Bool) :
    separateGridProhibited other separate true = false := by
  cases other <;> cases separate <;> rfl

example : separateGridProhibited true true false = true := rfl
example : separateGridProhibited true true true = false := rfl
```

</details>

### [聊城市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第二十二条　淘汰、拆除燃煤小锅炉、小型燃煤炉窑以及其他不能达到特别排放限值的燃用高污染燃料设施。
> 直接燃用煤、重油、渣油锅炉以及直接燃用生物质的锅炉，应当严格执行国家和省有关规定。

[第 22 条 · 第一款 · 查看 Lean 形式化](聊城市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。燃煤小锅炉、小型燃煤炉窑及未达到特别排放限值的其他高污染燃料设施纳入淘汰拆除。 -/
def removalRequired (smallCoalBoiler smallCoalFurnace highPollutionFuel meetsSpecialLimit : Bool) : Bool :=
  smallCoalBoiler || smallCoalFurnace || (highPollutionFuel && !meetsSpecialLimit)

theorem otherFacilityRemoval (highPollutionFuel meetsSpecialLimit : Bool) :
    removalRequired false false highPollutionFuel meetsSpecialLimit = true ↔
      highPollutionFuel = true ∧ meetsSpecialLimit = false := by
  cases highPollutionFuel <;> cases meetsSpecialLimit <;> decide

example : removalRequired true false true true = true := by decide
example : removalRequired false false true false = true := by decide
example : removalRequired false false true true = false := by decide
```

</details>

> 第二十三条　洗浴、理发、餐饮等服务行业、食品加工点和单位食堂应当使用清洁低碳能源作为燃料，不得使用煤炭、重油、渣油或者直接燃用生物质作为燃料。

[第 23 条 · 第二十三条 · 查看 Lean 形式化](聊城市大气污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十三条。服务行业、食品加工点和单位食堂使用清洁低碳能源，排除列明的禁用燃料。 -/
def fuelMeetsArticle (covered cleanLowCarbon coal heavyOil residualOil directBiomass : Bool) : Bool :=
  !covered || (cleanLowCarbon && !(coal || heavyOil || residualOil || directBiomass))

theorem coveredFuelRequirements (clean coal heavy residual biomass : Bool) :
    fuelMeetsArticle true clean coal heavy residual biomass = true ↔
      clean = true ∧ (coal || heavy || residual || biomass) = false := by
  cases clean <;> cases coal <;> cases heavy <;> cases residual <;> cases biomass <;> decide

example : fuelMeetsArticle true true false false false false = true := by decide
example : fuelMeetsArticle true false false false false true = false := by decide
```

</details>

> 第六十一条　市、县（市、区）人民政府和负有大气污染防治监督管理职责的部门、机构在大气污染防治工作中滥用职权、玩忽职守、徇私舞弊，对负有责任的领导人员和直接责任人员，依法给予处分。

[第 61 条 · 大气污染防治工作中的问责 · 查看 Lean 形式化](聊城市大气污染防治条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大气污染防治工作中的问责。市、县级人民政府及依法负有监督管理职责的部门、机构发生所列行为时，对负有责任的领导人员和直接责任人员依法处分。 -/
inductive AirPollutionBody where
  | cityGovernment | countyLevelGovernment | supervisoryDepartmentOrAgency | other

inductive OfficialConduct where
  | abuseOfPower | neglectOfDuty | favoritism | other

inductive PersonnelResponsibility where
  | responsibleLeader | directlyResponsible | other

def requiresDiscipline (body : AirPollutionBody) (inAirPollutionWork : Bool)
    (conduct : OfficialConduct) (person : PersonnelResponsibility) : Bool :=
  let coveredBody := match body with
    | .cityGovernment | .countyLevelGovernment | .supervisoryDepartmentOrAgency => true
    | .other => false
  let misconduct := match conduct with
    | .abuseOfPower | .neglectOfDuty | .favoritism => true
    | .other => false
  let responsible := match person with
    | .responsibleLeader | .directlyResponsible => true
    | .other => false
  inAirPollutionWork && coveredBody && misconduct && responsible

theorem coveredMisconductTriggersDiscipline (body : AirPollutionBody)
    (conduct : OfficialConduct) (person : PersonnelResponsibility)
    (covered : ∀ b, body = b → b ≠ .other)
    (misconduct : ∀ c, conduct = c → c ≠ .other)
    (responsible : ∀ p, person = p → p ≠ .other) :
    requiresDiscipline body true conduct person = true := by
  have hb := covered body rfl
  have hc := misconduct conduct rfl
  have hp := responsible person rfl
  cases body <;> cases conduct <;> cases person <;> first | rfl | contradiction

example : requiresDiscipline .countyLevelGovernment true .neglectOfDuty .directlyResponsible = true := by decide
example : requiresDiscipline .cityGovernment true .abuseOfPower .other = false := by decide
example : requiresDiscipline .supervisoryDepartmentOrAgency false .favoritism .responsibleLeader = false := by decide
```

</details>

### [聊城市失能老年人照护服务条例](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52)

索引公布日 2023-04-06，施行日 2023-05-01。

> 第三条　失能老年人照护服务坚持以人民为中心的发展思想，遵循政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，做到与本地经济社会发展相协调，实现高质量发展。

[第 3 条 · 失能老年人照护服务原则 · 查看 Lean 形式化](聊城市失能老年人照护服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 失能老年人照护服务原则。照护服务应体现条文列举的原则，并与本地经济社会发展相协调。 -/
def meetsCarePrinciples
    (peopleCentered governmentLed socialParticipation marketOperation coordinatedDevelopment
      basicProtection inclusiveDiversity localCoordination : Bool) : Bool :=
  peopleCentered && governmentLed && socialParticipation && marketOperation &&
    coordinatedDevelopment && basicProtection && inclusiveDiversity && localCoordination

theorem localCoordinationRequired :
    meetsCarePrinciples true true true true true true true false = false := rfl

example : meetsCarePrinciples true true true true true true true true = true := rfl
example : meetsCarePrinciples true true true true false true true true = false := rfl
```

</details>

> 第二十二条　在照护服务机构从事医疗卫生服务且符合相关执业要求的医师、护士、医技人员等医疗卫生专业技术人员，在职称评定、进修培训、继续教育等方面与医疗机构同类专业技术人员享受同等待遇。

[第 22 条 · 照护服务机构专业技术人员的同等待遇资格 · 查看 Lean 形式化](聊城市失能老年人照护服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 照护服务机构专业技术人员的同等待遇资格。在照护服务机构从事医疗卫生服务的专业技术人员符合相关执业要求时，享受本条规定的同等待遇。 -/
def qualifiesForEqualProfessionalTreatment
    (professional providesHealthServicesInCareInstitution meetsPracticeRequirements : Bool) : Bool :=
  professional && providesHealthServicesInCareInstitution && meetsPracticeRequirements

theorem practiceRequirementsNecessary :
    qualifiesForEqualProfessionalTreatment true true false = false := rfl

example : qualifiesForEqualProfessionalTreatment true true true = true := rfl
example : qualifiesForEqualProfessionalTreatment true false true = false := rfl
```

</details>

### [聊城市户外广告设施和招牌设置管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a)

索引公布日 2021-12-03，施行日 2022-01-01。

> 第十一条　户外广告设施和招牌的设置应当安全牢固，符合专项规划、设置方案、技术规范和城镇容貌标准等，使之与城乡区域规划功能相适应，与城乡风貌、周边建（构）筑物风格和整体景观相协调，并应当接受城市管理（综合行政执法）部门的指导监督。

[第 11 条 · 户外广告设施与招牌的设置条件 · 查看 Lean 形式化](聊城市户外广告设施和招牌设置管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告设施与招牌的设置条件。同时检查安全牢固、规划和方案、技术规范、容貌标准、区域规划功能、城乡风貌、周边建构筑物风格、整体景观及接受指导监督。 -/
def installationMeetsRequirements (safeAndStable specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision : Bool) : Bool :=
  safeAndStable && specialPlan && installationPlan && technicalStandards && appearanceStandards && regionalFunction && urbanRuralCharacter && nearbyStructures && overallLandscape && acceptsGuidanceAndSupervision

theorem installationMeetsRequirements_requires_stability (specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision : Bool) :
    installationMeetsRequirements false specialPlan installationPlan technicalStandards appearanceStandards regionalFunction urbanRuralCharacter nearbyStructures overallLandscape acceptsGuidanceAndSupervision = false := by
  rfl

example : installationMeetsRequirements true true true true true true true true true true = true := by decide
example : installationMeetsRequirements false true true true true true true true true true = false := by decide
```

</details>

### [聊城市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十三条　文明上网，不以发帖、评论的方式攻击、谩骂他人，不利用网络散布虚假信息、淫秽暴力信息和低俗恶俗信息，不通过网络煽动民族仇恨、宣扬迷信思想、传播违法违规内容，不损害他人合法权益，自觉维护网络安全和网络秩序。

[第 13 条 · 文明上网的行为要求 · 查看 Lean 形式化](聊城市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明上网的行为要求。检查有无通过发帖或评论攻击谩骂、有无散布列举的信息、有无通过网络实施列举传播行为、有无损害他人合法权益，以及是否维护网络安全和秩序。 -/
def civilInternetConduct (noPostAbuse noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder : Bool) : Bool :=
  noPostAbuse && noProhibitedInformationSharing && noListedOnlinePropagation && respectsLegalRights && maintainsOnlineSafetyAndOrder

theorem civilInternetConduct_requires_noPostAbuse (noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder : Bool) :
    civilInternetConduct false noProhibitedInformationSharing noListedOnlinePropagation respectsLegalRights maintainsOnlineSafetyAndOrder = false := by
  rfl

example : civilInternetConduct true true true true true = true := by decide
example : civilInternetConduct false true true true true = false := by decide
```

</details>

> 第十四条　爱岗敬业，恪尽职守，遵守职业道德，遵守工作制度和操作规范，尊重服务对象，提高服务水平。

[第 14 条 · 职业与服务行为要求 · 查看 Lean 形式化](聊城市文明行为促进条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职业与服务行为要求。同时检查爱岗敬业、恪尽职守、职业道德、工作制度、操作规范、尊重服务对象及提高服务水平。 -/
def professionalConduct (dedicated dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService : Bool) : Bool :=
  dedicated && dutiful && professionalEthics && workRules && operatingStandards && respectsRecipients && improvesService

theorem professionalConduct_requires_dedication (dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService : Bool) :
    professionalConduct false dutiful professionalEthics workRules operatingStandards respectsRecipients improvesService = false := by
  rfl

example : professionalConduct true true true true true true true = true := by decide
example : professionalConduct false true true true true true true = false := by decide
```

</details>

> 第十六条　移风易俗，喜事新办，不铺张浪费，不盲目攀比，不恶俗闹婚；丧事简办，厚养薄葬，实施节地生态安葬、绿色环保祭祀。

[第 16 条 · 婚丧习俗 · 查看 Lean 形式化](聊城市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚丧习俗。同时检查喜事新办、避免铺张浪费和盲目攀比、避免恶俗闹婚，以及丧事简办、厚养薄葬、节地生态安葬和绿色环保祭祀。 -/
def civilCeremonialConduct (updatedWeddings avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites : Bool) : Bool :=
  updatedWeddings && avoidsExtravagance && avoidsBlindComparison && avoidsVulgarWeddingDisruption && simpleFunerals && careInLifeSimpleBurial && landSavingEcologicalBurial && greenMemorialRites

theorem civilCeremonialConduct_requires_updatedWeddings (avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites : Bool) :
    civilCeremonialConduct false avoidsExtravagance avoidsBlindComparison avoidsVulgarWeddingDisruption simpleFunerals careInLifeSimpleBurial landSavingEcologicalBurial greenMemorialRites = false := by
  rfl

example : civilCeremonialConduct true true true true true true true true = true := by decide
example : civilCeremonialConduct false true true true true true true true = false := by decide
```

</details>

> 第二十条　军民应当积极参加“双拥”和军民共建活动，公民应当自觉履行保护军事设施的义务。关怀、尊重军人军属，自觉遵守、执行军人、军属优待规定。

[第 20 条 · 拥军优属与军民共建 · 查看 Lean 形式化](聊城市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拥军优属与军民共建。检查参加双拥活动、参加军民共建、关怀尊重军人军属及遵守执行优待规定。 -/
def militaryCivilianSupport (mutualSupport jointActivities careAndRespect observesPreferentialTreatment : Bool) : Bool :=
  mutualSupport && jointActivities && careAndRespect && observesPreferentialTreatment

theorem militaryCivilianSupport_requires_mutualSupport (jointActivities careAndRespect observesPreferentialTreatment : Bool) :
    militaryCivilianSupport false jointActivities careAndRespect observesPreferentialTreatment = false := by
  rfl

example : militaryCivilianSupport true true true true = true := by decide
example : militaryCivilianSupport false true true true = false := by decide
```

</details>

> 第二十四条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严。

[第 24 条 · 捐献者权益 · 查看 Lean 形式化](聊城市文明行为促进条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者权益。对捐献人的捐献意愿、捐献行为和人格尊严分别检查尊重和保护。 -/
def donorRightsRespected (respectForWishes protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity : Bool) : Bool :=
  respectForWishes && protectionForWishes && respectForConduct && protectionForConduct && respectForDignity && protectionForDignity

theorem donorRightsRespected_requires_respectForWishes (protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity : Bool) :
    donorRightsRespected false protectionForWishes respectForConduct protectionForConduct respectForDignity protectionForDignity = false := by
  rfl

example : donorRightsRespected true true true true true true = true := by decide
example : donorRightsRespected false true true true true true = false := by decide
```

</details>

### [聊城市文物保护管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e)

索引公布日 2021-07-30，施行日 2021-10-01。

> 第三十条　深入挖掘研究文物价值内涵，以物知史，以物见人，传播优秀传统文化，引领社会文明风尚，为培育和弘扬社会主义核心价值观服务。

[第 30 条 · 文物价值研究及传播 · 查看 Lean 形式化](聊城市文物保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文物价值研究及传播。从价值研究、以物知史、以物见人、传播优秀传统文化、引领社会文明风尚和服务核心价值观培育弘扬六个维度检查。 -/
def culturalRelicInterpretation (valueResearch explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues : Bool) : Bool :=
  valueResearch && explainsHistory && showsPeople && sharesTraditionalCulture && guidesCivility && supportsCoreValues

theorem culturalRelicInterpretation_requires_valueResearch (explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues : Bool) :
    culturalRelicInterpretation false explainsHistory showsPeople sharesTraditionalCulture guidesCivility supportsCoreValues = false := by
  rfl

example : culturalRelicInterpretation true true true true true true = true := by decide
example : culturalRelicInterpretation false true true true true true = false := by decide
```

</details>

### [聊城市水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三条　水生态环境保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，防治水污染，保护水资源，保障水安全，修复水生态，全面提升水生态环境质量。

[第 3 条 · 水生态环境保护原则 · 查看 Lean 形式化](聊城市水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水生态环境保护原则。水生态环境保护依照条文列举的六项原则开展。 -/
def meetsWaterProtectionPrinciples
    (prevention systemicGovernance ecologicalPriority greenDevelopment publicParticipation
      damageAccountability : Bool) : Bool :=
  prevention && systemicGovernance && ecologicalPriority && greenDevelopment &&
    publicParticipation && damageAccountability

theorem damageAccountabilityRequired :
    meetsWaterProtectionPrinciples true true true true true false = false := rfl

example : meetsWaterProtectionPrinciples true true true true true true = true := rfl
example : meetsWaterProtectionPrinciples false true true true true true = false := rfl
```

</details>

### [聊城市献血办法](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f)

索引公布日 2022-08-03，施行日 2022-10-01。

> 第一条　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，发扬人道主义精神，弘扬社会主义核心价值观，推动献血事业健康发展，根据《中华人民共和国献血法》《山东省实施〈中华人民共和国献血法〉办法》等法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的 · 查看 Lean 形式化](聊城市献血办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。发扬人道主义精神和推动献血事业发展均属立法目的 -/
def civicDonationPurposes (humanitarianSpirit developDonationServices : Bool) : Bool := humanitarianSpirit && developDonationServices

theorem civicDonationPurposesApplies : civicDonationPurposes true true = true := by decide

example : civicDonationPurposes true true = true := by decide
example : civicDonationPurposes false true = false := by decide
```

</details>

> 第二条　本市依法实行无偿献血制度。提倡十八周岁至五十五周岁的健康公民自愿献血；既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，献血年龄可以延长至六十周岁。
> 鼓励国家工作人员、现役军人、医务人员、高等学校在校学生积极献血，发挥示范引领作用。
> 鼓励适龄、健康的公民多次、定期献血以及捐献造血干细胞。

[第 2 条 · 制度原则 · 查看 Lean 形式化](聊城市献血办法.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制度原则。本市实行无偿献血制度并倡导自愿参与 -/
def voluntaryUnpaidPrinciples (voluntary unpaid : Bool) : Bool := voluntary && unpaid

theorem voluntaryUnpaidPrinciplesApplies : voluntaryUnpaidPrinciples true true = true := by decide

example : voluntaryUnpaidPrinciples true true = true := by decide
example : voluntaryUnpaidPrinciples true false = false := by decide
```

</details>

> 第四条　血站承担献血日常工作，应当遵守下列规定：
> （一）加强献血保障能力建设，为献血者提供安全、卫生、便利的献血条件；
> （二）在采血场所显著位置完整公示国家标准对单次献血量的规定，供献血者选择；
> （三）单位、社区等组织的献血人数较多时，提供预约采血、上门采血等服务；
> （四）定期向社会公开采血量、用血量和免交临床用血费用数额等信息，供公众查询；
> （五）为献血者发放由国务院卫生健康行政部门制作的《无偿献血证》；
> （六）对献血者的个人资料、献血信息、血液检测结果以及相应的血液使用信息等保密，防止未授权接触和对外泄露。

[第 4 条 · 证件发放 · 查看 Lean 形式化](聊城市献血办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件发放。血站应向献血者发放由国务院卫生健康行政部门制作的无偿献血证 -/
def donationCertificateDuty (bloodStation donor : Bool) : Bool := bloodStation && donor

theorem donationCertificateDutyApplies : donationCertificateDuty true true = true := by decide

example : donationCertificateDuty true true = true := by decide
example : donationCertificateDuty true false = false := by decide
```

</details>

> 第六条　市、县(市、区)人民政府应当按照城乡统筹、方便献血的原则，合理规划布局固定献血屋(点)。因城乡建设等原因需要拆除、迁移固定献血屋(点)或者改变其功能、用途的，应当按照先建后拆（迁）的原则变更固定献血屋（点），并及时向社会公布。
> 卫生健康行政部门负责协调固定献血屋(点)的设置，财政、自然资源和规划、住房和城乡建设、行政审批服务、城市管理（综合行政执法）等部门应当给予支持配合，其他有关组织和个人应当提供便利。
> 卫生健康行政部门应当会同公安机关交通管理、城市管理（综合行政执法）等部门确定流动献血车、可移动献血房车采血停放的地点，并及时向社会公布。车站、广场、商场、公园等停靠场所的经营管理单位，应当为流动献血车、可移动献血房车提供停靠、用电、用水等便利。

[第 6 条 · 站点调整程序 · 查看 Lean 形式化](聊城市献血办法.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 站点调整程序。固定献血点调整履行先建后拆迁和及时公告要求 -/
def stationRelocationProcedure (builtBeforeRemoval timelyPublication : Bool) : Bool := builtBeforeRemoval && timelyPublication

theorem stationRelocationProcedureApplies : stationRelocationProcedure true true = true := by decide

example : stationRelocationProcedure true true = true := by decide
example : stationRelocationProcedure false true = false := by decide
```

</details>

### [聊城市禁止燃放烟花爆竹条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306)

索引公布日 2018-12-04，施行日 2019-01-01。

> 第一条　为了保障公共安全和人身、财产安全，改善大气环境质量，控制噪声污染，推进现代城市文明建设，根据《中华人民共和国环境保护法》《烟花爆竹安全管理条例》等有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 环境立法目的 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境立法目的。改善大气环境质量与控制噪声污染均属立法目的 -/
def airNoisePurposes (airQuality noiseControl : Bool) : Bool := airQuality && noiseControl

theorem airNoisePurposesApplies : airNoisePurposes true true = true := by decide

example : airNoisePurposes true true = true := by decide
example : airNoisePurposes false true = false := by decide
```

</details>

> 第三条　市、县（市、区）人民政府负责对禁止燃放烟花爆竹工作的组织领导，建立禁止燃放烟花爆竹工作联席会议制度，综合协调相关重大事项。
> 乡镇人民政府、街道办事处应当将禁止燃放烟花爆竹工作纳入基层社会治安综合治理工作范围，负责宣传引导和督促本辖区单位和个人遵守本条例，做好禁止燃放烟花爆竹的有关工作。
> 社区居民委员会、村民委员会应当配合做好禁止燃放烟花爆竹的有关工作。

[第 3 条 · 联席会议机制 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联席会议机制。市县级政府建立工作联席会议机制并协调重大事项 -/
def jointMeetingResponsibilities (jointMeeting majorMatterCoordination : Bool) : Bool := jointMeeting && majorMatterCoordination

theorem jointMeetingResponsibilitiesApplies : jointMeetingResponsibilities true true = true := by decide

example : jointMeetingResponsibilities true true = true := by decide
example : jointMeetingResponsibilities true false = false := by decide
```

</details>

> 第五条　市、县（市、区）城市建成区禁止燃放烟花爆竹。城市建成区的范围由市、县（市）人民政府划定并公布。

[第 5 条 · 区域划定公布 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域划定公布。城市建成区范围由市、县或县级市政府划定并公布 -/
def builtAreaPublication (authorizedGovernment delimited published : Bool) : Bool := authorizedGovernment && delimited && published

theorem builtAreaPublicationApplies : builtAreaPublication true true true = true := by decide

example : builtAreaPublication true true true = true := by decide
example : builtAreaPublication true true false = false := by decide
```

</details>

> 第六条　本条例第五条规定区域之外的下列场所，禁止燃放烟花爆竹：
> （一）机关办公场所；
> （二）文物保护单位；
> （三）车站、机场、码头等交通枢纽，高速公路、高架路、立交桥以及铁路线路安全保护区；
> （四）易燃易爆危险物品生产、经营、储存场所；
> （五）输变电设施安全保护区；
> （六）医疗机构、幼儿园、学校、福利院、敬老院；
> （七）重点防火区，大中型水库管理区，重要农业生产设施；
> （八）商场、集贸市场、风景名胜区、公园、室内公共娱乐场所、公共文化设施、宗教活动场所；
> （九）高层建筑物、地下建筑物、在建高层建筑物施工现场。
> 前款所列场所，市、县（市、区）人民政府应当组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。

[第 6 条 · 统一警示标识 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一警示标识。市县级政府对第五条区域外的第六条所列场所组织设置统一警示标识 -/
def listedSiteSigns (outsideBuiltArea listedSite : Bool) : Bool := outsideBuiltArea && listedSite

theorem listedSiteSignsApplies : listedSiteSigns true true = true := by decide

example : listedSiteSigns true true = true := by decide
example : listedSiteSigns true false = false := by decide
```

</details>

> 第七条　市、县（市、区）人民政府根据需要可以划定其他禁止燃放烟花爆竹的区域和场所，并向社会公布。

[第 7 条 · 扩展区域划定程序 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扩展区域划定程序。市县级政府可按需要划定其他禁放区域或场所，并向社会公布 -/
def additionalAreaPublication (competentGovernment needed delimited published : Bool) : Bool := competentGovernment && needed && delimited && published

theorem additionalAreaPublicationApplies : additionalAreaPublication true true true true = true := by decide

example : additionalAreaPublication true true true true = true := by decide
example : additionalAreaPublication true true true false = false := by decide
```

</details>

> 第九条　本条例第五条、第六条、第七条所列的区域、场所，不得销售（储存）烟花爆竹。

[第 9 条 · 禁售禁储范围 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁售禁储范围。第五至第七条列明的区域和场所适用销售和储存禁止 -/
def salesStorageProhibition (articleFive articleSix articleSeven : Bool) : Bool := articleFive || articleSix || articleSeven

theorem salesStorageProhibitionApplies : salesStorageProhibition false true false = true := by decide

example : salesStorageProhibition false true false = true := by decide
example : salesStorageProhibition false false false = false := by decide
```

</details>

> 第十条　重大节日和重要庆祝、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向市公安机关提出申请，经市公安机关审核，报市人民政府发布通告后，在指定的时间、地点施放。

[第 10 条 · 活动申报程序 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 活动申报程序。主办方申请、市公安机关审核并报市政府发布通告 -/
def eventNotificationProcedure (submitted municipalReview governmentNotice : Bool) : Bool := submitted && municipalReview && governmentNotice

theorem eventNotificationProcedureApplies : eventNotificationProcedure true true true = true := by decide

example : eventNotificationProcedure true true true = true := by decide
example : eventNotificationProcedure true true false = false := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域，从事庆典、婚庆、殡仪服务的单位和承接婚庆事宜的酒店、宾馆不得提供燃放烟花爆竹的相关服务。

[第 11 条 · 服务限制 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务限制。在禁放区域，庆典婚庆殡仪服务单位及承接婚庆事宜的酒店宾馆不得提供燃放相关服务 -/
def eventServiceRestriction (restrictedArea coveredProvider relatedService : Bool) : Bool := restrictedArea && coveredProvider && relatedService

theorem eventServiceRestrictionApplies : eventServiceRestriction true true true = true := by decide

example : eventServiceRestriction true true true = true := by decide
example : eventServiceRestriction true false true = false := by decide
```

</details>

> 第十五条　违反本条例第九条规定，在禁止燃放烟花爆竹区域销售（储存）烟花爆竹的，由安全生产监督管理部门依据《烟花爆竹安全管理条例》等法律、法规予以处理。

[第 15 条 · 行政处理机关 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处理机关。禁放区域销售或储存烟花爆竹违反第九条的由安全生产监督管理部门处理 -/
def salesStorageEnforcement (restrictedArea salesOrStorage : Bool) : Bool := restrictedArea && salesOrStorage

theorem salesStorageEnforcementApplies : salesStorageEnforcement true true = true := by decide

example : salesStorageEnforcement true true = true := by decide
example : salesStorageEnforcement false true = false := by decide
```

</details>

> 第十八条　燃放烟花爆竹引起火灾的，由消防主管部门依照《中华人民共和国消防法》等法律、法规予以处理。

[第 18 条 · 火灾处理机关 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 火灾处理机关。燃放烟花爆竹引起火灾的由消防主管部门依法处理 -/
def fireAuthorityReferral (discharge causedFire : Bool) : Bool := discharge && causedFire

theorem fireAuthorityReferralApplies : fireAuthorityReferral true true = true := by decide

example : fireAuthorityReferral true true = true := by decide
example : fireAuthorityReferral true false = false := by decide
```

</details>

> 第二十一条　市属开发区管理委员会按照市人民政府授权的管理范围，履行本条例规定的禁止燃放烟花爆竹责任。

[第 21 条 · 开发区授权职责 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开发区授权职责。市属开发区管理委员会在市政府授权管理范围内履行条例规定职责 -/
def developmentZoneResponsibility (municipalDevelopmentZone withinDelegation : Bool) : Bool := municipalDevelopmentZone && withinDelegation

theorem developmentZoneResponsibilityApplies : developmentZoneResponsibility true true = true := by decide

example : developmentZoneResponsibility true true = true := by decide
example : developmentZoneResponsibility true false = false := by decide
```

</details>

> 第二十二条　本条例所涉及部门职责，国家机构改革后有变化的，按改革后确定的部门职责执行。

[第 22 条 · 改革后的职责依据 · 查看 Lean 形式化](聊城市禁止燃放烟花爆竹条例.lean#L155)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 改革后的职责依据。机构改革导致部门职责变化时按改革后确定的职责执行 -/
def reformedDutyAssignment (nationalReform dutyChanged : Bool) : Bool := nationalReform && dutyChanged

theorem reformedDutyAssignmentApplies : reformedDutyAssignment true true = true := by decide

example : reformedDutyAssignment true true = true := by decide
example : reformedDutyAssignment true false = false := by decide
```

</details>

### [聊城市道路交通安全条例](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611)

索引公布日 2021-12-03，施行日 2021-12-03。

> 第三条　道路交通安全工作贯彻以人为本、安全第一的理念，遵循科学规划、依法治理、社会参与、高效便民的原则，实现与城乡建设相协调，与经济社会发展相适应。

[第 3 条 · 道路交通安全工作原则 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路交通安全工作原则。同时检查以人为本、安全第一、科学规划、依法治理、社会参与、高效便民，以及城乡建设协调和经济社会发展适应。 -/
def trafficGovernance (peopleFirst safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment : Bool) : Bool :=
  peopleFirst && safetyFirst && scientificPlanning && lawfulGovernance && publicParticipation && efficientService && alignedWithUrbanRuralDevelopment && alignedWithEconomicSocialDevelopment

theorem trafficGovernance_requires_peopleFirst (safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment : Bool) :
    trafficGovernance false safetyFirst scientificPlanning lawfulGovernance publicParticipation efficientService alignedWithUrbanRuralDevelopment alignedWithEconomicSocialDevelopment = false := by
  rfl

example : trafficGovernance true true true true true true true true = true := by decide
example : trafficGovernance false true true true true true true true = false := by decide
```

</details>

> 第四条　优先发展城乡公共交通，规划建设立体交通和智能交通，建立城市慢行交通系统，完善绿色交通体系。

[第 4 条 · 交通体系发展方向 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通体系发展方向。同时检查公共交通优先、立体交通和智能交通规划建设、城市慢行系统及绿色交通体系。 -/
def transportDevelopment (publicTransitPriority layeredTransport smartTransport slowMobility greenTransport : Bool) : Bool :=
  publicTransitPriority && layeredTransport && smartTransport && slowMobility && greenTransport

theorem transportDevelopment_requires_publicTransit (layeredTransport smartTransport slowMobility greenTransport : Bool) :
    transportDevelopment false layeredTransport smartTransport slowMobility greenTransport = false := by
  rfl

example : transportDevelopment true true true true true = true := by decide
example : transportDevelopment false true true true true = false := by decide
```

</details>

> 第三十九条　遇有开启警报器、标志灯具等执行紧急任务的警车、消防车、救护车、工程救险车，其他车辆和行人应当按照下列规定让行：
> （一）其他车辆向右侧变更车道或者靠道路右侧通行；
> （二）靠右侧停在安全的地方等待执行紧急任务的车辆通过后再通行；
> （三）通过交叉路口时，等待执行紧急任务的车辆通过后再通行。

[第 39 条 · 紧急任务车辆让行 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急任务车辆让行。以列举车辆执行紧急任务并发出警示为触发条件。对其他车辆检查向右变更车道或靠右通行，并分别检查安全靠右停车等待及路口等待规定。 -/
def mustWaitAtIntersection (listedVehicle emergencyTask warningSignal hasPassed : Bool) : Bool :=
  listedVehicle && emergencyTask && warningSignal && !hasPassed

theorem mustWaitAtIntersection_before_passage :
    mustWaitAtIntersection true true true false = true := by decide

example : mustWaitAtIntersection true true true false = true := by decide
example : mustWaitAtIntersection true true true true = false := by decide
example : mustWaitAtIntersection true false true false = false := by decide


def otherVehicleKeepsRight (changesLaneToRight travelsOnRight : Bool) : Bool :=
  changesLaneToRight || travelsOnRight

def safeRightSideWait (stopsOnRight safePlace resumesBeforePassage : Bool) : Bool :=
  stopsOnRight && safePlace && !resumesBeforePassage

example : otherVehicleKeepsRight true false = true := by decide
example : otherVehicleKeepsRight false false = false := by decide
example : safeRightSideWait true true false = true := by decide
example : safeRightSideWait true true true = false := by decide
```

</details>

> 第四十五条　乘车人不得乘坐明知驾驶人未取得驾驶证或者饮酒、服用国家管制的精神药品或者麻醉药品后驾驶的机动车。

[第 45 条 · 乘车人的禁止情形 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乘车人的禁止情形。四类驾驶人状态中有任何一类为乘车人明知，即不得乘坐。 -/
def rideProhibited (knownUnlicensed knownAfterAlcohol knownAfterControlledPsychotropic knownAfterNarcotic : Bool) : Bool :=
  knownUnlicensed || knownAfterAlcohol || knownAfterControlledPsychotropic || knownAfterNarcotic

theorem rideProhibited_when_known_unlicensed (alcohol psychotropic narcotic : Bool) :
    rideProhibited true alcohol psychotropic narcotic = true := by rfl

example : rideProhibited false false true false = true := by decide
example : rideProhibited false false false false = false := by decide
```

</details>

> 第六十九条　违反本条例第十八条规定，强迫、指使他人饮酒、服用国家管制的精神药品或者麻醉药品后驾驶机动车的，处一千元罚款。
> 强迫、指使他人饮酒、服用国家管制的精神药品或者麻醉药品后驾驶营运机动车的，处二千元罚款。

[第 69 条 · 强迫或指使他人驾驶的罚款 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 强迫或指使他人驾驶的罚款。有强迫或指使行为且有条文列举的驾驶情形时，驾驶营运机动车按二千元计，其他机动车按一千元计。 -/
def drivingFine (coerced directed listedDriving commercial : Bool) : Option Nat :=
  if (coerced || directed) && listedDriving then
    some (if commercial then 2000 else 1000)
  else
    none

theorem drivingFine_for_directing_commercial_driving :
    drivingFine false true true true = some 2000 := by decide

example : drivingFine true false true false = some 1000 := by decide
example : drivingFine true true false true = none := by decide
```

</details>

> 第八十三条　本条例下列用语的含义为：
> （一）"电动自行车"，是指以车载蓄电池作为辅助能源，具备脚踏骑行功能和电助动或者电驱动功能的两轮自行车。
> （二）"三轮车""四轮车"，是指未列入《道路机动车辆生产企业及产品公告》目录，以动力装置驱动或者牵引，上道路行驶的供人员乘用或者用于客运经营、运送物品以及进行工程专项作业的轮式车辆。
> （三）"道路交通安全设施"，是指道路交通信号系统、交通标志、交通标线、交通隔离物、安全岛和服务于交通管理的辅助设施。辅助设施包括交通监控系统、交通信息诱导系统、交通通讯系统、非现场执法系统（固定式电子警察），以及地下附属管线设施、交通岗亭等。
> （四）"轻微道路交通事故"，是指机动车在道路上发生没有人员伤亡，仅造成轻微财产损失（单车车辆损失约在二千元以下），车辆可以移动的道路交通事故。

[第 83 条 · 车辆、交通安全设施及轻微事故定义 · 查看 Lean 形式化](聊城市道路交通安全条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆、交通安全设施及轻微事故定义。电动自行车须满足两轮、车载蓄电池作为辅助能源、脚踏骑行以及电助动或电驱动。轻微道路交通事故须系机动车在道路上发生且无人伤亡，仅有轻微财产损失，车辆可移动。以输入表示原文所称轻微财产损失，保留约数判断。 三轮车与四轮车按轮数、公告目录、动力、道路行驶和列举用途识别。交通安全设施以原文所列类别识别。 -/
def electricBicycle (wheels : Nat) (onboardAuxiliaryBattery supportsPedaling electricAssist electricDrive : Bool) : Bool :=
  wheels == 2 && onboardAuxiliaryBattery && supportsPedaling && (electricAssist || electricDrive)

def minorRoadAccident (motorVehicle onRoad hasCasualties onlyMinorPropertyLoss movable : Bool) : Bool :=
  motorVehicle && onRoad && !hasCasualties && onlyMinorPropertyLoss && movable

theorem minorRoadAccident_excludes_casualties (onlyMinorPropertyLoss movable : Bool) :
    minorRoadAccident true true true onlyMinorPropertyLoss movable = false := by rfl

example : electricBicycle 2 true true false true = true := by decide
example : electricBicycle 2 true false true true = false := by decide
example : minorRoadAccident true true false true true = true := by decide
example : minorRoadAccident true true false true false = false := by decide
def regulatedThreeOrFourWheeler (wheels : Nat)
    (inAnnouncement poweredOrTowed travelsOnRoad listedUse : Bool) : Bool :=
  (wheels == 3 || wheels == 4) && !inAnnouncement && poweredOrTowed && travelsOnRoad && listedUse

def isRoadTrafficSafetyFacility
    (signalSystem signs markings separation safetyIsland trafficManagementAuxiliary : Bool) : Bool :=
  signalSystem || signs || markings || separation || safetyIsland || trafficManagementAuxiliary

example : regulatedThreeOrFourWheeler 3 false true true true = true := by decide
example : regulatedThreeOrFourWheeler 4 true true true true = false := by decide
example : isRoadTrafficSafetyFacility false false false false true false = true := by decide
example : isRoadTrafficSafetyFacility false false false false false false = false := by decide
```

</details>

### [聊城市大运河文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03)

索引公布日 2026-07-27。

> 第二十九条　本条例自2026年10月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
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
| [聊城市养犬管理条例](原文/聊城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e) | 48 | [第 1 条 · 制定目的与明列依据核对](条文补录14202.lean#L11) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 并列义务](条文补录401.lean#L80) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [8](聊城市养犬管理条例.lean#L11) · [第 9 条 · 及时办理](条文补录1201.lean#L26) · [第 10 条 · 期限余量](数值规则.lean#L38) · [11](聊城市养犬管理条例.lean#L29) · [第 12 条 · 鼓励事项](条文补录1501.lean#L40) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 日数余量](条文补录001.lean#L113) · [第 15 条 · 日数余量](条文补录001.lean#L131) · [第 16 条 · 日数余量](条文补录001.lean#L150) · [第 17 条 · 分句条件义务](条文补录601.lean#L53) · [第 18 条 · 日数余量](条文补录001.lean#L165) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 20 条 · 周期办理](条文补录1201.lean#L39) · [第 21 条 · 机构身份与应办事项记录](条文补录14807.lean#L10) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 23 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 24 条 · 禁令和义务分句分别核对](条文补录10301.lean#L28) · [第 25 条 · 逐项履行和适用性核对](条文补录7901.lean#L51) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 28 条 · 完整前件与应办分支](条文补录14802.lean#L11) · [第 29 条 · 日数余量](条文补录001.lean#L182) · [30](聊城市养犬管理条例.lean#L58) · [第 31 条 · 日数余量](条文补录001.lean#L200) · [第 32 条 · 义务](行为规范001.lean#L112) · [第 33 条 · 鼓励事项](条文补录1501.lean#L68) · [第 34 条 · 条件义务](条文补录401.lean#L93) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [36](聊城市养犬管理条例.lean#L74) · [第 37 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 38 条 · 罚款区间](条文补录001.lean#L218) · [第 39 条 · 罚款区间](条文补录001.lean#L244) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 41 条 · 及时办理](条文补录1201.lean#L52) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 44 条 · 法律法规转致](条文补录1001.lean#L39) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L52) · [46](聊城市养犬管理条例.lean#L97) · [47](聊城市养犬管理条例.lean#L112) · [第 48 条 · 何时开始施行](条文补录001.lean#L264) |
| [聊城市制定地方性法规条例](原文/聊城市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 规定要求核对](条文补录1401.lean#L39) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 5 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [9](聊城市制定地方性法规条例.lean#L43) · [第 10 条 · 主语或事项与履行记录](条文补录14805.lean#L12) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 14 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 15 条 · 派员职责核对](条文补录2801.lean#L26) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 19 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 21 条 · 过半数](条文补录101.lean#L26) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L106) · [第 25 条 · 阶段义务](条文补录501.lean#L28) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 28 条 · 派员职责核对](条文补录2801.lean#L39) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 条件义务](条文补录401.lean#L119) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 报告报送要求](条文补录2401.lean#L11) · [34](聊城市制定地方性法规条例.lean#L13) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 事前授权分支核对](条文补录3701.lean#L54) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 38 条 · 过半数](条文补录101.lean#L39) · [第 39 条 · 议案搁置与暂缓表决期限核对](条文补录14804.lean#L12) · [第 40 条 · 可选办理方式](条文补录3101.lean#L82) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 42 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 44 条 · 决定审批主体](条文补录2201.lean#L25) · [第 45 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 46 条 · 过半数](条文补录101.lean#L54) · [第 47 条 · 指定事件之后的办理记录](条文补录14806.lean#L10) · [第 48 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 49 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 50 条 · 办理程度核对](条文补录2501.lean#L39) · [第 51 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 52 条 · 并列行为核对](条文补录2301.lean#L54) · [第 53 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 54 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 55 条 · 日数余量](条文补录001.lean#L277) · [第 56 条 · 条件义务](条文补录401.lean#L132) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 58 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 59 条 · 条件义务](条文补录401.lean#L145) · [第 60 条 · 主体许可行为](条文补录901.lean#L25) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 62 条 · 日数余量](条文补录001.lean#L292) · [第 63 条 · 主体许可行为](条文补录901.lean#L38) · [第 64 条 · 何时开始施行](条文补录14201.lean#L14) |
| [聊城市单用途预付消费卡管理条例](原文/聊城市单用途预付消费卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11df8045d0c) | 21 | [1](聊城市单用途预付消费卡管理条例.lean#L11) · [2](聊城市单用途预付消费卡管理条例.lean#L23) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 任一情形](条文补录001.lean#L305) · [第 6 条 · 逐项履行核对](条文补录4301.lean#L12) · [7](聊城市单用途预付消费卡管理条例.lean#L36) · [第 8 条 · 鼓励事项](条文补录1501.lean#L82) · [第 9 条 · 加强工作](条文补录1701.lean#L38) · [第 10 条 · 期限余量](数值规则.lean#L53) · [11](聊城市单用途预付消费卡管理条例.lean#L51) · [第 12 条 · 日数余量](条文补录001.lean#L325) · [第 13 条 · 工作日数余量](条文补录001.lean#L338) · [第 14 条 · 义务](行为规范001.lean#L119) · [第 15 条 · 罚款区间](条文补录001.lean#L361) · [第 16 条 · 罚款区间](条文补录001.lean#L374) · [17](聊城市单用途预付消费卡管理条例.lean#L69) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 20 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 21 条 · 何时开始施行](条文补录001.lean#L389) |
| [聊城市危险废物污染防治条例](原文/聊城市危险废物污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0242f69cb7fca) | 22 | [1](聊城市危险废物污染防治条例.lean#L11) · [2](聊城市危险废物污染防治条例.lean#L23) · [3](聊城市危险废物污染防治条例.lean#L35) · [4](聊城市危险废物污染防治条例.lean#L47) · [第 5 条 · 逐年办理](条文补录1201.lean#L65) · [第 6 条 · 条件权利行使](条文补录901.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [10](聊城市危险废物污染防治条例.lean#L65) · [第 11 条 · 义务](行为规范001.lean#L20) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L77) · [13](聊城市危险废物污染防治条例.lean#L80) · [14](聊城市危险废物污染防治条例.lean#L93) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 数量上限](条文补录101.lean#L67) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 18 条 · 及时办理](条文补录1201.lean#L78) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [20](聊城市危险废物污染防治条例.lean#L106) · [第 21 条 · 标准规范核对](条文补录1401.lean#L52) · [22](聊城市危险废物污染防治条例.lean#L119) |
| [聊城市古树名木保护条例](原文/聊城市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](聊城市古树名木保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 并列四项任务](条文补录1101.lean#L78) · [第 6 条 · 并列两项任务](条文补录1101.lean#L91) · [第 7 条 · 日数余量](条文补录001.lean#L589) · [第 8 条 · 组织实施主体](条文补录2201.lean#L64) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 10 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [11](聊城市古树名木保护条例.lean#L27) · [第 12 条 · 条件义务](条文补录401.lean#L184) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 结合情形核对](条文补录2701.lean#L38) · [第 17 条 · 并列义务](条文补录401.lean#L210) · [第 18 条 · 鼓励事项](条文补录1501.lean#L96) · [第 19 条 · 条件义务](条文补录401.lean#L223) · [第 20 条 · 期限余量](数值规则.lean#L85) · [第 21 条 · 禁止行为](条文补录001.lean#L608) · [第 22 条 · 并列依据核对](条文补录2301.lean#L68) · [第 23 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L629) |
| [聊城市城乡网格化服务管理条例](原文/聊城市城乡网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [3](聊城市城乡网格化服务管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 鼓励事项](条文补录1501.lean#L110) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [7](聊城市城乡网格化服务管理条例.lean#L28) · [第 8 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 9 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 10 条 · 数量下限](条文补录101.lean#L80) · [第 11 条 · 全部条件](条文补录001.lean#L642) · [第 12 条 · 指定主体共同办理的核对](条文补录13901.lean#L27) · [第 13 条 · 分项义务](条文补录301.lean#L116) · [第 14 条 · 分项义务](条文补录301.lean#L143) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 16 条 · 及时办理](条文补录1201.lean#L104) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 21 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 23 条 · 义务](行为规范001.lean#L145) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 25 条 · 何时开始施行](条文补录001.lean#L662) |
| [聊城市大气污染防治条例](原文/聊城市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L164) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 8 条 · 明示途径核对](条文补录2701.lean#L51) · [第 9 条 · 义务](行为规范001.lean#L152) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 12 条 · 义务](行为规范001.lean#L156) · [第 13 条 · 义务](行为规范001.lean#L160) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 15 条 · 义务](行为规范001.lean#L164) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 17 条 · 组织职责核对](条文补录2801.lean#L78) · [第 18 条 · 并列义务](条文补录401.lean#L249) · [第 19 条 · 职责分工事项](条文补录801.lean#L56) · [第 20 条 · 并列四项任务](条文补录1101.lean#L104) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [22](聊城市大气污染防治条例.lean#L11) · [23](聊城市大气污染防治条例.lean#L29) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 25 条 · 层级履行核对](条文补录4701.lean#L43) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 27 条 · 义务](行为规范001.lean#L168) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 29 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 30 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 33 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 34 条 · 阶段禁止](条文补录501.lean#L54) · [第 35 条 · 义务](行为规范001.lean#L172) · [第 36 条 · 并列两项任务](条文补录1101.lean#L117) · [第 37 条 · 分项义务](条文补录301.lean#L180) · [第 38 条 · 层级履行核对](条文补录4701.lean#L58) · [第 39 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 40 条 · 义务](行为规范001.lean#L176) · [第 41 条 · 条件义务](条文补录401.lean#L262) · [第 42 条 · 并列行为核对](条文补录2301.lean#L82) · [第 43 条 · 及时办理](条文补录1201.lean#L117) · [第 44 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 45 条 · 条件义务](条文补录401.lean#L275) · [第 46 条 · 条件义务](条文补录401.lean#L288) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 48 条 · 办理程度核对](条文补录2501.lean#L91) · [第 49 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 50 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 51 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 52 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 54 条 · 各级职责](条文补录701.lean#L66) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 56 条 · 清单义务适用](条文补录2001.lean#L27) · [第 57 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 58 条 · 罚款区间](数值规则.lean#L100) · [第 59 条 · 罚款区间](条文补录001.lean#L675) · [第 60 条 · 罚款区间](条文补录001.lean#L688) · [61](聊城市大气污染防治条例.lean#L55) · [第 62 条 · 何时开始施行](条文补录14201.lean#L31) |
| [聊城市失能老年人照护服务条例](原文/聊城市失能老年人照护服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](聊城市失能老年人照护服务条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L46) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 条件许可行为](条文补录901.lean#L90) · [第 10 条 · 数量下限](条文补录101.lean#L93) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 13 条 · 鼓励事项](条文补录1501.lean#L152) · [第 14 条 · 义务](行为规范001.lean#L194) · [第 15 条 · 义务](行为规范001.lean#L198) · [第 16 条 · 义务](行为规范001.lean#L202) · [第 17 条 · 义务](行为规范001.lean#L206) · [第 18 条 · 义务](行为规范001.lean#L210) · [第 19 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 21 条 · 可选办理依据核对](条文补录6301.lean#L10) · [22](聊城市失能老年人照护服务条例.lean#L28) · [第 23 条 · 义务](行为规范001.lean#L214) · [第 24 条 · 义务](行为规范001.lean#L218) · [第 25 条 · 禁止行为](条文补录001.lean#L718) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 27 条 · 层级履行核对](条文补录4701.lean#L88) · [第 28 条 · 义务](行为规范001.lean#L222) · [第 29 条 · 数量下限](条文补录101.lean#L105) · [第 30 条 · 并列义务](条文补录401.lean#L314) · [第 31 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 34 条 · 何时开始施行](条文补录001.lean#L737) |
| [聊城市户外广告设施和招牌设置管理条例](原文/聊城市户外广告设施和招牌设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a488bc3264a) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L201) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 6 条 · 义务](行为规范001.lean#L229) · [第 7 条 · 并列三项任务](条文补录1101.lean#L130) · [第 8 条 · 会同办理](条文补录1201.lean#L169) · [第 9 条 · 数量下限](条文补录101.lean#L116) · [第 10 条 · 免费办理](条文补录1201.lean#L182) · [11](聊城市户外广告设施和招牌设置管理条例.lean#L11) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 13 条 · 条件义务](条文补录401.lean#L327) · [第 14 条 · 日数余量](条文补录001.lean#L750) · [第 15 条 · 分项义务](条文补录301.lean#L222) · [第 16 条 · 条件下的两项禁止](条文补录601.lean#L92) · [第 17 条 · 条件义务](条文补录401.lean#L340) · [第 18 条 · 义务](行为规范001.lean#L233) · [第 19 条 · 普遍禁止](条文补录701.lean#L118) · [第 20 条 · 数量上限](条文补录101.lean#L127) · [第 21 条 · 日数余量](条文补录001.lean#L764) · [第 22 条 · 阶段义务](条文补录501.lean#L67) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 24 条 · 规定要求核对](条文补录1401.lean#L65) · [第 25 条 · 规定要求核对](条文补录1401.lean#L78) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 29 条 · 分句条件禁止](条文补录601.lean#L105) · [第 30 条 · 分项义务](条文补录301.lean#L249) · [第 31 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 32 条 · 完整前件与应办分支](条文补录13201.lean#L11) · [第 33 条 · 相邻行为分别核对权利与可选行为](条文补录17701.lean#L12) · [第 34 条 · 工作措施与目标分列核对](条文补录14808.lean#L12) · [第 35 条 · 清单义务适用](条文补录2001.lean#L41) · [第 36 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 37 条 · 罚款区间](条文补录001.lean#L779) · [第 38 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 39 条 · 罚款区间](条文补录001.lean#L792) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 41 条 · 罚款区间](条文补录001.lean#L805) · [第 42 条 · 罚款区间](条文补录001.lean#L819) · [第 43 条 · 罚款区间](数值规则.lean#L113) · [第 44 条 · 罚款区间](条文补录001.lean#L832) · [第 45 条 · 罚款区间](条文补录001.lean#L846) · [第 46 条 · 罚款区间](条文补录001.lean#L859) · [第 47 条 · 罚款区间](条文补录001.lean#L872) · [第 48 条 · 任一情形](条文补录001.lean#L888) · [第 49 条 · 何时开始施行](条文补录001.lean#L907) |
| [聊城市文明行为促进条例](原文/聊城市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc) | 46 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 12 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [13](聊城市文明行为促进条例.lean#L11) · [14](聊城市文明行为促进条例.lean#L26) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [16](聊城市文明行为促进条例.lean#L41) · [第 17 条 · 按引导语核对前两项义务](条文补录16301.lean#L113) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 19 条 · 办理程度核对](条文补录2501.lean#L117) · [20](聊城市文明行为促进条例.lean#L56) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [24](聊城市文明行为促进条例.lean#L71) · [第 25 条 · 如实提供](条文补录1201.lean#L195) · [第 26 条 · 鼓励事项](条文补录1501.lean#L166) · [第 27 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 29 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 31 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 33 条 · 清单职责适用](条文补录2001.lean#L55) · [第 34 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 35 条 · 并列四项任务](条文补录1101.lean#L143) · [第 36 条 · 村居委员会职责](条文补录701.lean#L144) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 38 条 · 义务](行为规范001.lean#L35) · [第 39 条 · 主体权利行使](条文补录901.lean#L103) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 41 条 · 主体权利行使](条文补录901.lean#L116) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 43 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 44 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 46 条 · 何时开始施行](条文补录14201.lean#L45) |
| [聊城市文物保护管理条例](原文/聊城市文物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L271) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L240) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 9 条 · 加强工作](条文补录1701.lean#L64) · [第 10 条 · 层级履行核对](条文补录4701.lean#L103) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 12 条 · 办理管理主体](条文补录2201.lean#L77) · [第 13 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 14 条 · 层级履行核对](条文补录4701.lean#L118) · [第 15 条 · 禁止行为](条文补录001.lean#L920) · [第 16 条 · 明示办理依据和办理记录](条文补录15001.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L941) · [第 18 条 · 清单职责适用](条文补录2001.lean#L69) · [第 19 条 · 条件义务](条文补录401.lean#L353) · [第 20 条 · 日数余量](条文补录001.lean#L959) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 22 条 · 并列义务](条文补录401.lean#L366) · [第 23 条 · 决定审批主体](条文补录2201.lean#L90) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 26 条 · 并列三项任务](条文补录1101.lean#L156) · [第 27 条 · 普遍禁止](条文补录701.lean#L157) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 及时办理](条文补录1201.lean#L208) · [30](聊城市文物保护管理条例.lean#L11) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 32 条 · 条件义务](条文补录401.lean#L379) · [第 33 条 · 结合特定情况办理](条文补录1801.lean#L51) · [第 34 条 · 义务](行为规范001.lean#L244) · [第 35 条 · 并列三项任务](条文补录1101.lean#L169) · [第 36 条 · 并列两项任务](条文补录1101.lean#L182) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 40 条 · 并列义务](条文补录401.lean#L392) · [第 41 条 · 转引和本地补充规定](条文补录10501.lean#L50) · [第 42 条 · 罚款区间](条文补录001.lean#L976) · [第 43 条 · 罚款区间](条文补录001.lean#L989) · [第 44 条 · 罚款区间](数值规则.lean#L126) · [第 45 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 46 条 · 何时开始施行](条文补录001.lean#L1004) |
| [聊城市水环境保护条例](原文/聊城市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L287) · [3](聊城市水环境保护条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 7 条 · 制定编制主体](条文补录2201.lean#L103) · [第 8 条 · 义务](行为规范001.lean#L251) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 11 条 · 义务](行为规范001.lean#L255) · [第 12 条 · 层级职责核对](条文补录4701.lean#L133) · [第 13 条 · 条件义务](条文补录401.lean#L405) · [第 14 条 · 义务](行为规范001.lean#L259) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 17 条 · 条件义务](条文补录401.lean#L418) · [第 18 条 · 机构身份与应办事项记录](条文补录13401.lean#L64) · [第 19 条 · 义务](行为规范001.lean#L263) · [第 20 条 · 条件义务](条文补录401.lean#L431) · [第 21 条 · 鼓励事项](条文补录1501.lean#L194) · [第 22 条 · 义务](行为规范001.lean#L267) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 24 条 · 并列行为核对](条文补录2301.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L271) · [第 26 条 · 制定文件](条文补录1601.lean#L246) · [第 27 条 · 结合关系核对](条文补录2701.lean#L129) · [第 28 条 · 并列三项任务](条文补录1101.lean#L195) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 31 条 · 并列行为核对](条文补录2301.lean#L110) · [第 32 条 · 制定文件](条文补录1601.lean#L259) · [第 33 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 34 条 · 组织活动](条文补录1701.lean#L90) · [第 35 条 · 层级履行核对](条文补录4701.lean#L148) · [第 36 条 · 并列行为核对](条文补录2301.lean#L124) · [第 37 条 · 层级履行核对](条文补录4701.lean#L163) · [第 38 条 · 义务](行为规范001.lean#L275) · [第 39 条 · 标准规范核对](条文补录1401.lean#L91) · [第 40 条 · 并列行为核对](条文补录2301.lean#L138) · [第 41 条 · 直接负责事项](条文补录801.lean#L86) · [第 42 条 · 层级履行核对](条文补录4701.lean#L178) · [第 43 条 · 加强工作](条文补录1701.lean#L103) · [第 44 条 · 列举前两项禁止核对](条文补录6101.lean#L11) · [第 45 条 · 依指定依据办理](条文补录1201.lean#L221) · [第 46 条 · 条件禁止](条文补录401.lean#L444) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 48 条 · 建立与健全事项](条文补录1601.lean#L272) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 50 条 · 并列行为核对](条文补录2301.lean#L152) · [第 51 条 · 并列两项任务](条文补录1101.lean#L208) · [第 52 条 · 义务](行为规范001.lean#L279) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 54 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 55 条 · 罚款区间](条文补录001.lean#L1017) · [第 56 条 · 罚款区间](数值规则.lean#L139) · [第 57 条 · 何时开始施行](条文补录14201.lean#L59) |
| [聊城市献血办法](原文/聊城市献血办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c44b09fb137f) | 10 | [1](聊城市献血办法.lean#L11) · [2](聊城市献血办法.lean#L23) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [4](聊城市献血办法.lean#L37) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L279) · [6](聊城市献血办法.lean#L55) · [第 7 条 · 条件许可行为](条文补录901.lean#L181) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 9 条 · 加强工作](条文补录1701.lean#L116) · [第 10 条 · 何时开始施行](条文补录001.lean#L1329) |
| [聊城市禁止燃放烟花爆竹条例](原文/聊城市禁止燃放烟花爆竹条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686006db921306) | 23 | [1](聊城市禁止燃放烟花爆竹条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L431) · [3](聊城市禁止燃放烟花爆竹条例.lean#L23) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [5](聊城市禁止燃放烟花爆竹条例.lean#L37) · [6](聊城市禁止燃放烟花爆竹条例.lean#L49) · [7](聊城市禁止燃放烟花爆竹条例.lean#L71) · [第 8 条 · 阶段禁止](条文补录501.lean#L80) · [9](聊城市禁止燃放烟花爆竹条例.lean#L83) · [10](聊城市禁止燃放烟花爆竹条例.lean#L95) · [11](聊城市禁止燃放烟花爆竹条例.lean#L107) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 14 条 · 罚款区间](条文补录001.lean#L1342) · [15](聊城市禁止燃放烟花爆竹条例.lean#L119) · [第 16 条 · 罚款区间](条文补录001.lean#L1356) · [第 17 条 · 罚款区间](数值规则.lean#L185) · [18](聊城市禁止燃放烟花爆竹条例.lean#L131) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L156) · [21](聊城市禁止燃放烟花爆竹条例.lean#L143) · [22](聊城市禁止燃放烟花爆竹条例.lean#L155) · [第 23 条 · 何时开始施行](条文补录001.lean#L1369) |
| [聊城市道路交通安全条例](原文/聊城市道路交通安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [3](聊城市道路交通安全条例.lean#L11) · [4](聊城市道路交通安全条例.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L183) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 8 条 · 期限余量](数值规则.lean#L198) · [第 9 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 10 条 · 及时办理](条文补录1201.lean#L234) · [第 11 条 · 禁止行为](条文补录001.lean#L1382) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 14 条 · 清单义务适用](条文补录2001.lean#L111) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 16 条 · 日数余量](条文补录001.lean#L1398) · [第 17 条 · 参加职责核对](条文补录2801.lean#L169) · [第 18 条 · 阶段禁止](条文补录501.lean#L93) · [第 19 条 · 条件义务](条文补录401.lean#L548) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 21 条 · 条件禁止](条文补录401.lean#L561) · [第 22 条 · 组织活动](条文补录1701.lean#L129) · [第 23 条 · 分句条件义务](条文补录601.lean#L196) · [第 24 条 · 义务](行为规范001.lean#L316) · [第 25 条 · 义务](行为规范001.lean#L320) · [第 26 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 27 条 · 工作日数余量](条文补录001.lean#L1411) · [第 28 条 · 条件义务](条文补录401.lean#L574) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L263) · [第 30 条 · 制定文件](条文补录1601.lean#L311) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 32 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L587) · [第 34 条 · 条件义务](条文补录401.lean#L600) · [第 35 条 · 分项义务](条文补录301.lean#L447) · [第 36 条 · 分项义务](条文补录301.lean#L473) · [第 37 条 · 数量上限](条文补录101.lean#L192) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L208) · [39](聊城市道路交通安全条例.lean#L41) · [第 40 条 · 条件许可行为](条文补录901.lean#L194) · [第 41 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 42 条 · 分项义务](条文补录301.lean#L493) · [第 43 条 · 分项义务](条文补录301.lean#L514) · [第 44 条 · 分项义务](条文补录301.lean#L537) · [45](聊城市道路交通安全条例.lean#L71) · [第 46 条 · 未满周岁](条文补录101.lean#L204) · [第 47 条 · 并列两项任务](条文补录1101.lean#L286) · [第 48 条 · 义务](行为规范001.lean#L324) · [第 49 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 50 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 51 条 · 乡镇和街道职责](条文补录701.lean#L196) · [第 52 条 · 鼓励事项](条文补录1501.lean#L236) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 54 条 · 社会公开](条文补录1201.lean#L247) · [第 55 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 56 条 · 主体许可行为](条文补录901.lean#L207) · [第 57 条 · 义务](行为规范001.lean#L328) · [第 58 条 · 分项义务](条文补录301.lean#L559) · [第 59 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 60 条 · 组织职责核对](条文补录2801.lean#L182) · [第 61 条 · 义务和义务分句分别核对](条文补录14809.lean#L12) · [第 62 条 · 适用语境与行使权利](条文补录13801.lean#L113) · [第 63 条 · 法律法规转致](条文补录1001.lean#L169) · [第 64 条 · 罚款区间](条文补录001.lean#L1425) · [第 65 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 66 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 67 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 68 条 · 明列经办方与办理记录](条文补录14801.lean#L27) · [69](聊城市道路交通安全条例.lean#L85) · [第 70 条 · 追责前提及认定核对](条文补录13701.lean#L83) · [第 71 条 · 罚款区间](条文补录001.lean#L1441) · [第 72 条 · 罚款上限](条文补录101.lean#L215) · [第 73 条 · 罚款区间](条文补录001.lean#L1455) · [第 74 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 75 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 76 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 77 条 · 完整前件与可选分支](条文补录13201.lean#L45) · [第 78 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 79 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 80 条 · 同版引条前件](条文补录10201.lean#L12) · [第 81 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 82 条 · 刑事责任分支](条文补录1001.lean#L182) · [83](聊城市道路交通安全条例.lean#L103) · [第 84 条 · 何时开始施行](条文补录14401.lean#L28) |
| [聊城市体育发展条例](原文/聊城市体育发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58c44cd7f08) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 加强工作](条文补录1701.lean#L12) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 并列两项任务](条文补录1101.lean#L13) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 6 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 7 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 组织开展活动](条文补录1701.lean#L25) · [第 10 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 11 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 13 条 · 办理程度核对](条文补录2501.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L42) · [第 15 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 义务](行为规范001.lean#L54) · [第 19 条 · 义务](行为规范001.lean#L58) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 21 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 22 条 · 义务](行为规范001.lean#L62) · [第 23 条 · 义务](行为规范001.lean#L66) · [第 24 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 25 条 · 并列两项任务](条文补录1101.lean#L26) · [第 26 条 · 并列两项任务](条文补录1101.lean#L39) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 29 条 · 许可条件与方式](条文补录2101.lean#L25) · [第 30 条 · 义务](行为规范001.lean#L70) · [第 31 条 · 办理程度核对](条文补录2501.lean#L26) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 并列两项任务](条文补录1101.lean#L52) · [第 34 条 · 条件义务](条文补录401.lean#L15) · [第 35 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 36 条 · 义务](行为规范001.lean#L74) · [第 37 条 · 鼓励事项](条文补录1501.lean#L12) · [第 38 条 · 义务](行为规范001.lean#L78) · [第 39 条 · 鼓励事项](条文补录1501.lean#L26) · [第 40 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 41 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 42 条 · 期限余量](数值规则.lean#L11) · [第 43 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 44 条 · 分句条件义务](条文补录601.lean#L14) · [第 45 条 · 并列行为核对](条文补录2301.lean#L26) · [第 46 条 · 并列两项任务](条文补录1101.lean#L65) · [第 47 条 · 何时开始施行](条文补录001.lean#L14) |
| [聊城市供热条例](原文/聊城市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21) | 49 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 分句条件义务](条文补录601.lean#L27) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 10 条 · 规定要求核对](条文补录1401.lean#L26) · [第 11 条 · 条件禁止](条文补录401.lean#L28) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [第 13 条 · 分句条件禁止](条文补录601.lean#L40) · [第 14 条 · 条件义务](条文补录401.lean#L41) · [第 15 条 · 义务](行为规范001.lean#L85) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L89) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 19 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 条件义务](条文补录401.lean#L54) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 义务](行为规范001.lean#L93) · [第 27 条 · 提前量](条文补录101.lean#L13) · [第 28 条 · 期限余量](数值规则.lean#L24) · [第 29 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 30 条 · 层级履行核对](条文补录4701.lean#L13) · [第 31 条 · 会同职责核对](条文补录2801.lean#L13) · [第 32 条 · 办理管理主体](条文补录2201.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L97) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 35 条 · 义务](行为规范001.lean#L101) · [第 36 条 · 立即办理](条文补录1201.lean#L13) · [第 37 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L105) · [第 39 条 · 日数余量](条文补录001.lean#L27) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 41 条 · 日数余量](条文补录001.lean#L42) · [第 42 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 44 条 · 罚款区间](条文补录001.lean#L61) · [第 45 条 · 罚款区间](条文补录001.lean#L74) · [第 46 条 · 罚款区间](条文补录001.lean#L87) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 48 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 49 条 · 何时开始施行](条文补录001.lean#L100) |
| [聊城市历史文化名城名镇名村保护条例](原文/聊城市历史文化名城名镇名村保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L44) · [第 8 条 · 加强工作](条文补录1701.lean#L51) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 主体权利行使](条文补录901.lean#L64) · [第 11 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 13 条 · 全部条件](条文补录001.lean#L402) · [第 14 条 · 分项义务](条文补录301.lean#L30) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L71) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 18 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 20 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 工作日数余量](条文补录001.lean#L419) · [第 23 条 · 日数余量](条文补录001.lean#L434) · [第 24 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 25 条 · 周期办理](条文补录1201.lean#L91) · [第 26 条 · 组织实施主体](条文补录2201.lean#L38) · [第 27 条 · 协调关系核对](条文补录2701.lean#L12) · [第 28 条 · 分项义务](条文补录301.lean#L50) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 30 条 · 分项义务](条文补录301.lean#L75) · [第 31 条 · 决定审批主体](条文补录2201.lean#L51) · [第 32 条 · 期限余量](数值规则.lean#L70) · [第 33 条 · 列举情形之一](条文补录301.lean#L94) · [第 34 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 35 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 36 条 · 层级履行核对](条文补录4701.lean#L28) · [第 37 条 · 明示途径核对](条文补录2701.lean#L25) · [第 38 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 40 条 · 逐项履行和适用性核对](条文补录7901.lean#L87) · [第 41 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L126) · [第 43 条 · 义务](行为规范001.lean#L130) · [第 44 条 · 义务](行为规范001.lean#L134) · [第 45 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 46 条 · 清单义务适用](条文补录2001.lean#L13) · [第 47 条 · 禁止行为](条文补录001.lean#L449) · [第 48 条 · 必经手续要求](条文补录3501.lean#L13) · [第 49 条 · 条件义务](条文补录401.lean#L158) · [第 50 条 · 主体许可行为](条文补录901.lean#L77) · [第 51 条 · 条件义务](条文补录401.lean#L171) · [第 52 条 · 义务](行为规范001.lean#L138) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 54 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 55 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 57 条 · 办理程度核对](条文补录2501.lean#L65) · [第 58 条 · 主语或事项与履行记录](条文补录14805.lean#L30) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 60 条 · 罚款区间](条文补录001.lean#L468) · [第 61 条 · 罚款区间](条文补录001.lean#L481) · [第 62 条 · 罚款区间](条文补录001.lean#L497) · [第 63 条 · 罚款区间](条文补录001.lean#L510) · [第 64 条 · 罚款区间](条文补录001.lean#L523) · [第 65 条 · 罚款区间](条文补录001.lean#L536) · [第 66 条 · 罚款区间](条文补录001.lean#L549) · [第 67 条 · 罚款区间](条文补录001.lean#L562) · [第 68 条 · 处理依据转引核对](条文补录14803.lean#L11) · [第 69 条 · 何时开始施行](条文补录001.lean#L576) |
| [聊城市大运河文化遗产保护条例](原文/聊城市大运河文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 7 条 · 鼓励事项](条文补录1501.lean#L124) · [第 8 条 · 义务](行为规范001.lean#L183) · [第 9 条 · 及时办理](条文补录1201.lean#L130) · [第 10 条 · 条件义务](条文补录401.lean#L301) · [第 11 条 · 工作日数余量](条文补录001.lean#L703) · [第 12 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 14 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 15 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 23 条 · 会同办理](条文补录1201.lean#L156) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L79) · [第 25 条 · 义务](行为规范001.lean#L187) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 27 条 · 可选申请及提议](条文补录3101.lean#L110) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L91) · [29](施行日期.lean#L1) |
| [聊城市消防条例](原文/聊城市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 4 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 6 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 义务](行为规范001.lean#L290) · [第 8 条 · 鼓励事项](条文补录1501.lean#L208) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L181) · [第 11 条 · 办理管理主体](条文补录2201.lean#L116) · [第 12 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L63) · [第 13 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 15 条 · 数量下限](条文补录101.lean#L139) · [第 16 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 18 条 · 条件义务](条文补录401.lean#L457) · [第 19 条 · 条件义务](条文补录401.lean#L470) · [第 20 条 · 并列三项任务](条文补录1101.lean#L221) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 27 条 · 并列义务](条文补录401.lean#L483) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 29 条 · 数量下限](条文补录101.lean#L157) · [第 30 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 31 条 · 层级履行核对](条文补录4701.lean#L193) · [第 32 条 · 鼓励事项](条文补录1501.lean#L222) · [第 33 条 · 义务](行为规范001.lean#L294) · [第 34 条 · 行使条件与完整事项](条文补录2101.lean#L103) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 37 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 38 条 · 义务](行为规范001.lean#L298) · [第 39 条 · 并列义务](条文补录401.lean#L496) · [第 40 条 · 事后授权分支核对](条文补录3701.lean#L96) · [第 41 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 42 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 43 条 · 义务](行为规范001.lean#L302) · [第 44 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 45 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 46 条 · 罚款区间](数值规则.lean#L152) · [第 47 条 · 罚款区间](条文补录001.lean#L1032) · [第 48 条 · 何时开始施行](条文补录001.lean#L1045) |
| [聊城市物业管理条例](原文/聊城市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L303) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列四项任务](条文补录1101.lean#L234) · [第 5 条 · 并列义务](条文补录401.lean#L509) · [第 6 条 · 义务](行为规范001.lean#L309) · [第 7 条 · 并列两项任务](条文补录1101.lean#L247) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 9 条 · 条件许可行为](条文补录901.lean#L129) · [第 10 条 · 日数余量](条文补录001.lean#L1058) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 14 条 · 前件与履行记录](条文补录10701.lean#L210) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L110) · [第 16 条 · 义务与禁止](条文补录601.lean#L183) · [第 17 条 · 日数余量](条文补录001.lean#L1082) · [第 18 条 · 期限余量](数值规则.lean#L165) · [第 19 条 · 日数余量](条文补录001.lean#L1103) · [第 20 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 21 条 · 条件许可行为](条文补录901.lean#L142) · [第 22 条 · 两项措施逐项核对](条文补录10401.lean#L50) · [第 23 条 · 日数余量](条文补录001.lean#L1125) · [第 24 条 · 数量上限](条文补录101.lean#L168) · [第 25 条 · 分项义务](条文补录301.lean#L321) · [第 26 条 · 日数余量](条文补录001.lean#L1148) · [第 27 条 · 任一情形](条文补录001.lean#L1167) · [第 28 条 · 工作日数余量](条文补录001.lean#L1183) · [第 29 条 · 日数余量](条文补录001.lean#L1198) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 31 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 32 条 · 分项义务](条文补录301.lean#L346) · [第 33 条 · 禁止行为](条文补录001.lean#L1212) · [第 34 条 · 日数余量](条文补录001.lean#L1236) · [第 35 条 · 并列两项任务](条文补录1101.lean#L260) · [第 36 条 · 日数余量](条文补录001.lean#L1260) · [第 37 条 · 日数余量](条文补录001.lean#L1275) · [第 38 条 · 并列两项任务](条文补录1101.lean#L273) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 40 条 · 条件权利行使](条文补录901.lean#L155) · [第 41 条 · 条件义务](条文补录401.lean#L522) · [第 42 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 44 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 45 条 · 条件义务](条文补录401.lean#L535) · [第 46 条 · 并列行为核对](条文补录2301.lean#L166) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 48 条 · 列举情形之一](条文补录301.lean#L367) · [第 49 条 · 条件许可行为](条文补录901.lean#L168) · [第 50 条 · 列举禁令的行为命中](条文补录12801.lean#L12) · [第 51 条 · 数量下限](条文补录101.lean#L180) · [第 52 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 53 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L124) · [第 55 条 · 可选办理方式](条文补录3101.lean#L124) · [第 56 条 · 直接负责事项](条文补录801.lean#L101) · [第 57 条 · 清单职责适用](条文补录2001.lean#L83) · [第 58 条 · 清单义务适用](条文补录2001.lean#L97) · [第 59 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 60 条 · 分项义务](条文补录301.lean#L391) · [第 61 条 · 分项义务](条文补录301.lean#L412) · [第 62 条 · 配合职责核对](条文补录2801.lean#L156) · [第 63 条 · 工作日数余量](条文补录001.lean#L1288) · [第 64 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 65 条 · 罚款区间](条文补录001.lean#L1303) · [第 66 条 · 罚款区间](条文补录001.lean#L1316) · [第 67 条 · 完整前件与指定办理分支](条文补录14802.lean#L28) · [第 68 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 69 条 · 何时开始施行](条文补录14401.lean#L14) |
| [聊城市黄河水资源节约集约利用办法](原文/聊城市黄河水资源节约集约利用办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L580) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 行动优先性核对](条文补录2501.lean#L130) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L324) · [第 7 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 9 条 · 层级履行核对](条文补录4701.lean#L208) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 12 条 · 义务](行为规范001.lean#L335) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L90) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 15 条 · 组织活动](条文补录1701.lean#L142) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 17 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 18 条 · 并列四项任务](条文补录1101.lean#L299) · [第 19 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 20 条 · 何时开始施行](条文补录001.lean#L1470) |

# 定西市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 8 件**　共归档 8 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 274 / 274 个可计条号，其中 266 条涉及具体规则，另有 8 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [定西市人民代表大会及其常务委员会立法程序规则](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a)

按索引 2024-12-06 公布版本，2024-12-06 施行。

> 第四十条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面意见。听取意见可以采取座谈会、论证会、听证会等多种形式。并将法规草案发送有关单位和市人民代表大会常务委员会立法顾问、有关专家、基层立法联系点征求意见。
> 列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后将法规草案向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。市人民代表大会常务委员会法制工作机构负责意见的收集、整理。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](定西市人民代表大会及其常务委员会立法程序规则.lean#L13)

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

### [定西市元明汪氏家族墓地保护条例](https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948)

索引公布日 2021-09-30，施行日 2021-11-01。

> 第二条　本条例所称汪氏家族墓地，位于本市漳县武阳镇新庄门村徐家坪社，属于元明代墓地，是国务院公布的全国重点文物保护单位。

[第 2 条 · 墓地所在地与年代 · 查看 Lean 形式化](定西市元明汪氏家族墓地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 墓地所在地与年代。分别记录指定墓地所在村社及其适用的元明两代。 -/
inductive Dynasty where
  | yuan | ming | qing
  deriving DecidableEq

def tombVillageAndGroup : String × String := ("新庄门村", "徐家坪社")

def tombPeriod (dynasty : Dynasty) : Bool :=
  decide (dynasty = .yuan ∨ dynasty = .ming)

theorem tombLocationAndPeriods :
    tombVillageAndGroup = ("新庄门村", "徐家坪社") ∧
    tombPeriod .yuan = true ∧ tombPeriod .ming = true := by decide

example : tombPeriod .ming = true := by decide
example : tombPeriod .qing = false := by decide
```

</details>

> 第四条　汪氏家族墓地的保护应当坚持保护为主、抢救第一、合理利用、加强管理的方针，正确处理保护管理与合理利用的关系，确保墓地及其文物的安全。

[第 4 条 · 墓地保护方针 · 查看 Lean 形式化](定西市元明汪氏家族墓地保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 墓地保护方针。以保护为主、抢救第一、合理利用、加强管理作为方针的四项组成。 -/
def rescuePriorityRule (protect rescue reasonableUse management : Bool) : Bool :=
  protect && rescue && reasonableUse && management

theorem rescuePriority : rescuePriorityRule true true true true = true := by decide

example : rescuePriorityRule true true true true = true := by decide
example : rescuePriorityRule true false true true = false := by decide
theorem omissionOfRescue (protect use management : Bool) : rescuePriorityRule protect false use management = false := by cases protect <;> rfl
```

</details>

> 第十七条　在汪氏家族墓地保护范围内不得进行其他建设工程或者爆破、钻探、挖掘等作业。但是，因特殊情况需要在保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须经省人民政府批准，在批准前应当征得国务院文物行政部门同意。施工作业中要保证墓地及其文物的安全。

[第 17 条 · 保护范围内特殊作业审批 · 查看 Lean 形式化](定西市元明汪氏家族墓地保护条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内特殊作业审批。特殊情形下，省政府批准前应先取得国务院文物行政部门同意。 -/
def exceptionalWorkApprovalRule (special priorConsent provincialApproval : Bool) : Bool :=
  special && priorConsent && provincialApproval

theorem exceptionalWorkApproval : exceptionalWorkApprovalRule true true true = true := by decide

example : exceptionalWorkApprovalRule true true true = true := by decide
example : exceptionalWorkApprovalRule true false true = false := by decide
theorem priorConsentNecessary (special approved : Bool) : exceptionalWorkApprovalRule special false approved = false := by cases special <;> rfl
```

</details>

### [定西市城镇供热用热条例](https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9)

索引公布日 2022-09-29，施行日 2022-10-01。

> 第六条　供热应积极推广先进技术、先进工艺、先进设备，提高供热效益。鼓励开发和利用地热、太阳能、生物质能等新能源供热。充分利用热电联产、工业余热、天然气等能源供热。

[第 6 条 · 供热效率改进的推广措施 · 查看 Lean 形式化](定西市城镇供热用热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热效率改进的推广措施。提高供热效益的推广方向包括先进技术、先进工艺和先进设备。 -/
def heatingImprovementPromotionRule (technology process equipment : Bool) : Bool :=
  technology && process && equipment

theorem heatingImprovementPromotion : heatingImprovementPromotionRule true true true = true := by decide

example : heatingImprovementPromotionRule true true true = true := by decide
example : heatingImprovementPromotionRule true false true = false := by decide
```

</details>

> 第十条　已经建成使用的二次换热及供热管网等共用供热设施设备，未交付供热经营企业的，在本条例实施后六个月内，由住房城乡建设主管部门牵头，建设单位与供热经营企业参与共同进行查验，查验合格后由建设单位向供热经营企业移交设施和相关资料，供热经营企业负责运行、管理、维护、维修。

[第 10 条 · 既有共用供热设施六个月内组织查验 · 查看 Lean 形式化](定西市城镇供热用热条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有共用供热设施六个月内组织查验。对于已建成使用而尚未交付的共用设施，由住建主管部门牵头、建设单位和供热企业参与，在施行后六个月内共同查验。 -/
def jointHeatingInspectionRule (withinSixMonths authorityLeads builderParticipates operatorParticipates : Bool) : Bool :=
  withinSixMonths && authorityLeads && builderParticipates && operatorParticipates

theorem jointHeatingInspection : jointHeatingInspectionRule true true true true = true := by decide

example : jointHeatingInspectionRule true true true true = true := by decide
example : jointHeatingInspectionRule true true true false = false := by decide
```

</details>

### [定西市岷县当归产业保护发展条例](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af)

索引公布日 2025-08-04，施行日 2025-09-01。

> 第六条　市人民政府对集中分布的岷县当归野生种质资源进行调查，报请省农业农村部门依法设立岷县当归种质资源保护区。

[第 6 条 · 集中分布的野生种质资源 · 查看 Lean 形式化](定西市岷县当归产业保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中分布的野生种质资源。市政府先调查，再向省农业农村部门报请设立保护区 -/
def protectionRequest (surveyed submitted : Bool) : Bool :=
  surveyed && submitted

theorem report_requires_survey (submitted : Bool) :
    protectionRequest false submitted = false := by rfl

example : protectionRequest true true = true := by decide
example : protectionRequest false true = false := by decide
```

</details>

> 第十三条　禁止销售使用国家禁用、淘汰的农业投入品，禁止销售使用高毒、剧毒及高残留农药，禁止滥用农药、抗生素、化肥、植物生长调节剂和除草剂。

[第 13 条 · 禁用和淘汰的农业投入品 · 查看 Lean 形式化](定西市岷县当归产业保护发展条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁用和淘汰的农业投入品。对国家禁用或者淘汰的农业投入品，销售和使用均属禁止 -/
def inputActionProhibited (banned retired sold used : Bool) : Bool :=
  (banned || retired) && (sold || used)

theorem retired_sale_prohibited (banned used : Bool) :
    inputActionProhibited banned true true used = true := by
  cases banned <;> rfl

example : inputActionProhibited true false false true = true := by decide
example : inputActionProhibited false false true true = false := by decide
```

</details>

### [定西市气象灾害防御若干规定](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0)

索引公布日 2026-10-08，施行日 2026-12-01。

> 第十五条　市、县（区）人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列应急处置措施：
> （一）标明危险区域，划定警戒区，实行交通管制；
> （二）组织人员撤离、疏散；
> （三）关闭或者限制使用易受气象灾害危害的场所；
> （四）决定停课、停业、停工、停产、停运，及时向社会公布，并根据灾害发展态势动态调整；
> （五）启用应急救援物资储备和避难场所，实施医疗救护和卫生防疫等；
> （六）开展气象因素引发的衍生、次生灾害监测；
> （七）法律、法规规定的其他措施。

[第 15 条 · 依法决定停课、停业、停工、停产、停运的程序 · 查看 Lean 形式化](定西市气象灾害防御若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法决定停课、停业、停工、停产、停运的程序。市、县（区）政府根据应急处置需要决定五类暂停时，应及时公告并根据灾害态势动态调整 -/
def suspensionProcedure (competentGovernment responseNeed timelyNotice adaptiveReview : Bool) : Bool :=
  competentGovernment && responseNeed && timelyNotice && adaptiveReview

theorem suspension_requires_timely_notice
    (competentGovernment responseNeed adaptiveReview : Bool) :
    suspensionProcedure competentGovernment responseNeed false adaptiveReview = false := by
  simp [suspensionProcedure]

example : suspensionProcedure true true true true = true := by decide
example : suspensionProcedure true true false true = false := by decide
```

</details>

> 第二十条　本规定自2026年12月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [定西市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff)

索引公布日 2024-08-06，施行日 2024-08-06。

> 第十二条　实施承接查验的物业，应当具备以下条件：
> （一）建设工程竣工验收合格，取得自然资源、应急管理、生态环境等主管部门出具的认可或者准许使用文件，并经房地产行政主管部门备案；
> （二）供水、排水、供电、供气、供热、通信、公共照明、有线电视等共用设施设备按规划设计要求建成，已安装符合国家质量标准的独立计量器具，并经法定检验机构检定合格；
> （三）共用服务设施已按照规划设计要求建成；
> （四）道路、绿地和物业服务用房等共用配套设施按照规划设计要求建成，并满足使用功能要求；
> （五）电梯、二次供水、高压供电、消防设施、压力容器、电子监控系统等共用设施设备取得使用合格证书；
> （六）物业使用、维护和管理的相关技术资料完整齐全；
> （七）法律、法规规定的其他条件。

[第 12 条 · 物业承接查验的准入条件 · 查看 Lean 形式化](定西市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业承接查验的准入条件。七类法定条件须同时具备 -/
def inspectionEligible (construction utilities facilities amenities certificates
    records otherConditions : Bool) : Bool :=
  construction && utilities && facilities && amenities && certificates &&
    records && otherConditions

theorem missing_records_precludes_inspection (construction utilities facilities amenities
    certificates otherConditions : Bool) :
    inspectionEligible construction utilities facilities amenities certificates false
      otherConditions = false := by
  simp [inspectionEligible]

example : inspectionEligible true true true true true true true = true := by decide
example : inspectionEligible true true true true true false true = false := by decide
```

</details>

> 第十三条　建设单位在物业服务合同签订十五日以前，应当与选聘的物业服务人完成共用部位、共用设施设备的承接查验工作，承接查验形成书面查验记录并加盖公章予以确认，物业承接查验记录应当作为前期物业服务合同的附件。
> 不符合承接查验条件的，物业服务人应当在五日内书面通知建设单位，建设单位应当在五日内解决并进行复验。

[第 13 条 · 承接查验及其书面记录 · 查看 Lean 形式化](定西市物业管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 承接查验及其书面记录。在签订合同至少十五日前完成查验，书面记录盖章并作为前期合同附件 -/
def handoverComplete (daysBeforeSigning : Nat) (record sealed attached : Bool) : Bool :=
  decide (15 ≤ daysBeforeSigning) && record && sealed && attached

theorem fourteen_days_insufficient (record sealed attached : Bool) :
    handoverComplete 14 record sealed attached = false := by rfl

example : handoverComplete 15 true true true = true := by decide
example : handoverComplete 15 true true false = false := by decide

def followUpComplete (noticeDays remediationDays : Nat) (written rechecked : Bool) : Bool :=
  decide (noticeDays ≤ 5) && written && decide (remediationDays ≤ 5) && rechecked

example : followUpComplete 5 5 true true = true := by decide
example : followUpComplete 5 6 true true = false := by decide
```

</details>

> 第二十四条　业主、物业使用人不得违反规定饲养大型犬、烈性犬或大量饲养动物等有危害或妨碍他人正常生活的行为。饲养动物应当符合动物防疫及有关法律、法规的规定。

[第 24 条 · 物业区域内饲养动物 · 查看 Lean 形式化](定西市物业管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业区域内饲养动物。饲养动物应符合有关法律法规，并受本条对违法饲养和妨碍他人生活行为的约束 -/
def keepingCompliant (applicableRequirements prohibitedKeeping : Bool) : Bool :=
  applicableRequirements && !prohibitedKeeping

theorem unlawful_keeping_fails (prohibitedKeeping : Bool) :
    keepingCompliant false prohibitedKeeping = false := by rfl

example : keepingCompliant true false = true := by decide
example : keepingCompliant true true = false := by decide
```

</details>

> 第三十条　物业服务应当包括下列具体事项：
> （一）物业共用部分、共用设施设备的使用、管理和维护；
> （二）物业服务人与业主委员会或物业管理委员会共同制定服务区域内突发事件的应急预案并定期举行培训、宣传、演练等活动；
> （三）公共绿化的维护；
> （四）公共区域内环境卫生的维护；
> （五）公共区域内秩序维护、安全防范、消防等事项的协助管理服务；
> （六）物业使用中对禁止行为的告知、劝阻、报告等义务；
> （七）物业维修、更新、改造费用的账务管理；
> （八）物业服务档案和物业档案的保管；
> （九）其他物业服务管理事项。

[第 30 条 · 物业服务中的维护、财务和档案事项 · 查看 Lean 形式化](定西市物业管理条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务中的维护、财务和档案事项。公共绿化维护、公共区域保洁、维修更新改造费用的账务管理及两类档案保管均应纳入物业服务 -/
def selectedServicesIncluded (greenery sanitation accounts serviceArchive propertyArchive : Bool) : Bool :=
  greenery && sanitation && accounts && serviceArchive && propertyArchive

theorem missing_property_archive_fails (greenery sanitation accounts serviceArchive : Bool) :
    selectedServicesIncluded greenery sanitation accounts serviceArchive false = false := by
  simp [selectedServicesIncluded]

example : selectedServicesIncluded true true true true true = true := by decide
example : selectedServicesIncluded true true true true false = false := by decide
```

</details>

> 第三十九条　物业服务人经业主大会同意，可以将部分服务事项转包给相关企业，但不得整体转包、转让，或者将全部物业服务支解后分别转委托给第三人。

[第 39 条 · 物业服务事项转包 · 查看 Lean 形式化](定西市物业管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务事项转包。经业主大会同意可将部分服务转包给相关企业，整体转包、转让及拆分全部服务后分别委托不获许可 -/
inductive DelegationScope where
  | someServices | entire | splitEntire

def delegationAllowed (scope : DelegationScope) (approval relatedCompany : Bool) : Bool :=
  match scope with
  | .someServices => approval && relatedCompany
  | .entire | .splitEntire => false

theorem split_all_services_disallowed (approval relatedCompany : Bool) :
    delegationAllowed .splitEntire approval relatedCompany = false := by rfl

example : delegationAllowed .someServices true true = true := by decide
example : delegationAllowed .entire true true = false := by decide
```

</details>

### [定西市红色资源保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75)

索引公布日 2021-09-30，施行日 2021-10-01。

> 第三条　本条例所称红色资源，是指中国共产党领导下，在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、中国特色社会主义新时代所形成的具有纪念意义、教育意义、历史价值的下列物质资源和精神资源：
> （一）遗址、旧址、纪念设施或者场所等；
> （二）档案、手稿、文献、声像资料和实物等；
> （三）具有代表性的其他资源。

[第 3 条 · 红色资源认定的共同条件 · 查看 Lean 形式化](定西市红色资源保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 红色资源认定的共同条件。形成背景、所处时期、纪念教育意义、历史价值及资源类型均作为认定条件。 -/
def redResourceCriteriaRule (underLeadership coveredPeriod commemorative educational historic coveredType : Bool) : Bool :=
  underLeadership && coveredPeriod && commemorative && educational && historic && coveredType

theorem redResourceCriteria : redResourceCriteriaRule true true true true true true = true := by decide

example : redResourceCriteriaRule true true true true true true = true := by decide
example : redResourceCriteriaRule true true true true false true = false := by decide
```

</details>

> 第九条　市、县（区）成立由相关领域专业人员组成的红色资源保护传承专家委员会，为红色资源的保护传承工作提供咨询、论证、评审等服务。

[第 9 条 · 专家委员会的组成和服务 · 查看 Lean 形式化](定西市红色资源保护传承条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家委员会的组成和服务。市和县区所设专家委员会由相关领域专业人员组成，并提供咨询、论证、评审服务。 -/
def expertCommitteeServicesRule (professionals consultation evaluation review : Bool) : Bool :=
  professionals && consultation && evaluation && review

theorem expertCommitteeServices : expertCommitteeServicesRule true true true true = true := by decide

example : expertCommitteeServicesRule true true true true = true := by decide
example : expertCommitteeServicesRule true true true false = false := by decide
```

</details>

> 第十三条　红色资源的认定由县（区）红色资源行政主管部门在充分征求宣传、文物、教育、民政、退役军人事务、党史方志等方面的意见，并组织红色资源保护传承专家委员会论证的基础上，报请县（区）人民政府批准公布。
> 涉及到两个以上县级行政区域或者县（区）人民政府认为可以认定为市级的，由县（区）人民政府报市红色资源行政主管部门审核后，报请市人民政府批准公布。

[第 13 条 · 市级认定程序的启动和审批 · 查看 Lean 形式化](定西市红色资源保护传承条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级认定程序的启动和审批。跨两个以上县级行政区域或县级政府认为可认定为市级时，由市主管部门审核后报市政府批准公布。 -/
def municipalRecognitionRouteRule (multipleCounties countyRecommends reviewed approvedAndPublished : Bool) : Bool :=
  (multipleCounties || countyRecommends) && reviewed && approvedAndPublished

theorem municipalRecognitionRoute : municipalRecognitionRouteRule true false true true = true := by decide

example : municipalRecognitionRouteRule true false true true = true := by decide
example : municipalRecognitionRouteRule true false false true = false := by decide
```

</details>

> 第十四条　对符合本条例第三条规定且县（区）人民政府没有申报认定为红色资源的，在确有必要时，市红色资源行政主管部门可以直接组织市级红色资源保护传承专家委员会进行论证，并征求宣传、文物、教育、民政、退役军人事务、党史方志等方面的意见，提出认定意见，报市人民政府批准公布。

[第 14 条 · 市级主管部门直接组织论证的门槛 · 查看 Lean 形式化](定西市红色资源保护传承条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级主管部门直接组织论证的门槛。资源符合定义、县区政府未申报且确有必要时，市主管部门可以直接组织专家论证。 -/
def directExpertEvaluationRule (qualifies countyFiled necessary : Bool) : Bool :=
  qualifies && !countyFiled && necessary

theorem directExpertEvaluation : directExpertEvaluationRule true false true = true := by decide

example : directExpertEvaluationRule true false true = true := by decide
example : directExpertEvaluationRule true true true = false := by decide
```

</details>

> 第二十三条　市、县（区）人民政府应当建立红色资源保护管理安全机制，制定应急预案，定期开展安全检查，及时发现和消除安全隐患。
> 4.  传承弘扬

[第 23 条 · 应急预案和定期检查职责 · 查看 Lean 形式化](定西市红色资源保护传承条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急预案和定期检查职责。市和县区政府应制定应急预案并定期进行安全检查。 -/
def resourceProtectionPlanningRule (plan regularInspection : Bool) : Bool :=
  plan && regularInspection

theorem resourceProtectionPlanning : resourceProtectionPlanningRule true true = true := by decide

example : resourceProtectionPlanningRule true true = true := by decide
example : resourceProtectionPlanningRule true false = false := by decide
```

</details>

### [定西市马家窑辛店寺洼遗址保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442)

索引公布日 2023-08-08，施行日 2023-09-01。

> 第三条　马家窑遗址、辛店遗址、寺洼遗址分别位于临洮县洮阳镇、辛店镇、衙下集镇。保护范围按照省人民政府划定并公布的保护范围执行；建设控制地带按照省人民政府批准，经依法划定并公布后执行。

[第 3 条 · 建设控制地带执行程序 · 查看 Lean 形式化](定西市马家窑辛店寺洼遗址保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设控制地带执行程序。建设控制地带须经省政府批准并依法划定和公布后执行。 -/
def constructionZoneEffectRule (provincialApproval designatedLawfully published : Bool) : Bool :=
  provincialApproval && designatedLawfully && published

theorem constructionZoneEffect : constructionZoneEffectRule true true true = true := by decide

example : constructionZoneEffectRule true true true = true := by decide
example : constructionZoneEffectRule true true false = false := by decide
```

</details>

> 第十条　在马家窑遗址、辛店遗址和寺洼遗址保护范围内，不得建设与遗址保护无关的项目或者工程；不得擅自进行爆破、钻探、挖掘等作业。因特殊情况需要在马家窑遗址、辛店遗址和寺洼遗址保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当进行环境影响评价和遗址文物安全风险评估，并依法办理批准手续。

[第 10 条 · 特殊工程的行政前置程序 · 查看 Lean 形式化](定西市马家窑辛店寺洼遗址保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特殊工程的行政前置程序。保护范围内因特殊情况确需进行的其他建设工程，应进行环境影响评价和遗址文物安全风险评估，并依法办理批准手续。 -/
def exceptionalConstructionReviewRule (environmentalAssessment heritageAssessment approval : Bool) : Bool :=
  environmentalAssessment && heritageAssessment && approval

theorem exceptionalConstructionReview : exceptionalConstructionReviewRule true true true = true := by decide

example : exceptionalConstructionReviewRule true true true = true := by decide
example : exceptionalConstructionReviewRule false true true = false := by decide
```

</details>

> 第十二条　在马家窑遗址、辛店遗址和寺洼遗址建设控制地带内禁止从事下列活动：
> （一）生产或者储存易燃、易爆、放射性、腐蚀性危险物品和其他危险物品；
> （二）排放污染物，或者倾倒、焚烧垃圾和其他物品；
> （三）法律、法规禁止的其他活动。
> 经依法批准在马家窑遗址、辛店遗址和寺洼遗址建设控制地带内进行建设工程或者开展其他活动，不得破坏遗址历史风貌。

[第 12 条 · 经批准活动的历史风貌约束 · 查看 Lean 形式化](定西市马家窑辛店寺洼遗址保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经批准活动的历史风貌约束。在建设控制地带内经批准的活动仍受保护遗址历史风貌的约束。 -/
def historicalCharacterConstraintRule (approved damagesCharacter : Bool) : Bool :=
  approved && !damagesCharacter

theorem historicalCharacterConstraint : historicalCharacterConstraintRule true false = true := by decide

example : historicalCharacterConstraintRule true false = true := by decide
example : historicalCharacterConstraintRule true true = false := by decide
```

</details>

> 第十六条　临洮县自然资源、气象、生态环境、水务、林草、应急等部门应当将马家窑遗址、辛店遗址和寺洼遗址作为气象、地质灾害防护重点，实施灾害险情动态监测，预防和治理暴雨、洪水、山体滑坡、泥石流、土地沉陷崩塌等可能危及遗址安全的气象、地质灾害。

[第 16 条 · 气象和地质灾害防护职责 · 查看 Lean 形式化](定西市马家窑辛店寺洼遗址保护条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象和地质灾害防护职责。临洮县有关部门应将三处遗址作为防护重点，实施动态监测并预防治理可能危及遗址的灾害。 -/
def siteDisasterPreventionRule (priority dynamicMonitoring preventionAndTreatment : Bool) : Bool :=
  priority && dynamicMonitoring && preventionAndTreatment

theorem siteDisasterPrevention : siteDisasterPreventionRule true true true = true := by decide

example : siteDisasterPreventionRule true true true = true := by decide
example : siteDisasterPreventionRule true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [定西市人民代表大会及其常务委员会立法程序规则](原文/定西市人民代表大会及其常务委员会立法程序规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 清单义务适用](条文补录2001.lean#L13) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 7 条 · 办理管理主体](条文补录2201.lean#L12) · [第 8 条 · 阶段义务](条文补录501.lean#L15) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L15) · [第 13 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 14 条 · 条件义务](条文补录401.lean#L28) · [第 15 条 · 分项义务](条文补录301.lean#L14) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 所列场合的承办核对](条文补录10601.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 30 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 31 条 · 条件许可行为](条文补录901.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L41) · [第 33 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 34 条 · 办理程度核对](条文补录2501.lean#L39) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 派员职责核对](条文补录2801.lean#L26) · [第 38 条 · 条件义务](条文补录401.lean#L54) · [第 39 条 · 报告报送要求](条文补录2401.lean#L11) · [40](定西市人民代表大会及其常务委员会立法程序规则.lean#L13) · [第 41 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 42 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 43 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 45 条 · 可选决策程序](条文补录3101.lean#L68) · [第 46 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 47 条 · 过半数](条文补录101.lean#L26) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 51 条 · 决定审批主体](条文补录2201.lean#L25) · [第 52 条 · 过半数](条文补录101.lean#L41) · [第 53 条 · 公告发布主体](条文补录2201.lean#L38) · [第 54 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 55 条 · 条件许可行为](条文补录901.lean#L25) · [第 56 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 58 条 · 及时办理](条文补录1201.lean#L13) · [第 59 条 · 日数余量](条文补录001.lean#L14) · [第 60 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 61 条 · 行动时效性核对](条文补录2501.lean#L52) · [第 62 条 · 条件义务](条文补录401.lean#L67) · [第 63 条 · 义务](行为规范001.lean#L12) · [第 64 条 · 何时开始施行](条文补录14201.lean#L14) |
| [定西市元明汪氏家族墓地保护条例](原文/定西市元明汪氏家族墓地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948) | 23 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](定西市元明汪氏家族墓地保护条例.lean#L11) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [4](定西市元明汪氏家族墓地保护条例.lean#L32) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L19) · [第 8 条 · 义务](行为规范001.lean#L23) · [第 9 条 · 分项义务](条文补录301.lean#L36) · [第 10 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 11 条 · 并列时效核对](条文补录2301.lean#L12) · [第 12 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 13 条 · 条件义务](条文补录401.lean#L80) · [第 14 条 · 义务](行为规范001.lean#L27) · [第 15 条 · 并列行为核对](条文补录2301.lean#L26) · [第 16 条 · 加强工作](条文补录1701.lean#L12) · [17](定西市元明汪氏家族墓地保护条例.lean#L46) · [第 18 条 · 规划方案核对](条文补录1401.lean#L13) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 20 条 · 分项禁止](条文补录301.lean#L58) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 22 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 23 条 · 何时开始施行](条文补录001.lean#L27) |
| [定西市城镇供热用热条例](原文/定西市城镇供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701846471fd465ba9) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L83) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [6](定西市城镇供热用热条例.lean#L11) · [第 7 条 · 会同办理](条文补录1201.lean#L26) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 条件禁止](条文补录401.lean#L93) · [10](定西市城镇供热用热条例.lean#L24) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 条件许可行为](条文补录901.lean#L38) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 义务](行为规范001.lean#L34) · [第 16 条 · 组织实施主体](条文补录2201.lean#L51) · [第 17 条 · 义务](行为规范001.lean#L38) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 办理程度核对](条文补录2501.lean#L65) · [第 21 条 · 制定编制主体](条文补录2201.lean#L64) · [第 22 条 · 提前量](条文补录101.lean#L54) · [第 23 条 · 立即办理](条文补录1201.lean#L39) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 25 条 · 罚款区间](数值规则.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L40) · [第 27 条 · 罚款区间](条文补录001.lean#L58) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 30 条 · 何时开始施行](条文补录001.lean#L77) |
| [定西市岷县当归产业保护发展条例](原文/定西市岷县当归产业保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908a0957028af) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 加强工作](条文补录1701.lean#L25) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L45) · [6](定西市岷县当归产业保护发展条例.lean#L11) · [第 7 条 · 加强工作](条文补录1701.lean#L38) · [第 8 条 · 条件义务](条文补录401.lean#L106) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L49) · [13](定西市岷县当归产业保护发展条例.lean#L25) · [第 14 条 · 并列两项任务](条文补录1101.lean#L13) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 加强工作](条文补录1701.lean#L51) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 23 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 24 条 · 何时开始施行](条文补录001.lean#L90) |
| [定西市气象灾害防御若干规定](原文/定西市气象灾害防御若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b1ddd1748a0) | 20 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 办理程度核对](条文补录2501.lean#L78) · [第 6 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 标准规范核对](条文补录1401.lean#L26) · [第 8 条 · 并列义务](条文补录401.lean#L119) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 10 条 · 并列义务](条文补录401.lean#L132) · [第 11 条 · 分项义务](条文补录301.lean#L102) · [第 12 条 · 阶段义务](条文补录501.lean#L54) · [第 13 条 · 阶段义务](条文补录501.lean#L67) · [第 14 条 · 会同办理](条文补录1201.lean#L52) · [15](定西市气象灾害防御若干规定.lean#L11) · [第 16 条 · 并列两项任务](条文补录1101.lean#L26) · [第 17 条 · 并列两项任务](条文补录1101.lean#L39) · [第 18 条 · 规定要求核对](条文补录1401.lean#L39) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [20](施行日期.lean#L1) |
| [定西市物业管理条例](原文/定西市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L122) · [第 3 条 · 义务](行为规范001.lean#L56) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L60) · [第 6 条 · 标准规范核对](条文补录1401.lean#L52) · [第 7 条 · 两项禁止](条文补录601.lean#L14) · [第 8 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 10 条 · 义务](行为规范001.lean#L64) · [第 11 条 · 办理管理主体](条文补录2201.lean#L77) · [12](定西市物业管理条例.lean#L11) · [13](定西市物业管理条例.lean#L37) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 15 条 · 分句条件义务](条文补录601.lean#L27) · [第 16 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 17 条 · 任一情形](条文补录001.lean#L103) · [第 18 条 · 禁止行为](条文补录001.lean#L120) · [第 19 条 · 义务](行为规范001.lean#L68) · [第 20 条 · 列举情形之一](条文补录301.lean#L139) · [第 21 条 · 工作日数余量](条文补录001.lean#L140) · [第 22 条 · 日数余量](条文补录001.lean#L155) · [第 23 条 · 分项禁止](条文补录301.lean#L156) · [24](定西市物业管理条例.lean#L58) · [第 25 条 · 分项禁止](条文补录301.lean#L184) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 期限余量](数值规则.lean#L31) · [第 29 条 · 义务](行为规范001.lean#L72) · [30](定西市物业管理条例.lean#L72) · [第 31 条 · 分项义务](条文补录301.lean#L204) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 34 条 · 阶段义务](条文补录501.lean#L80) · [第 35 条 · 义务](行为规范001.lean#L76) · [第 36 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 37 条 · 日数余量](条文补录001.lean#L169) · [第 38 条 · 条件义务](条文补录401.lean#L171) · [39](定西市物业管理条例.lean#L96) · [第 40 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 41 条 · 工作日数余量](条文补录001.lean#L182) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 43 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 44 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 45 条 · 罚款区间](条文补录001.lean#L200) · [第 46 条 · 罚款区间](条文补录001.lean#L213) · [第 47 条 · 罚款区间](条文补录001.lean#L226) · [第 48 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 50 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 51 条 · 何时开始施行](条文补录14201.lean#L31) |
| [定西市红色资源保护传承条例](原文/定西市红色资源保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cde38061a0a75) | 34 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](定西市红色资源保护传承条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 分项义务](条文补录301.lean#L231) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [9](定西市红色资源保护传承条例.lean#L27) · [第 10 条 · 鼓励事项](条文补录1501.lean#L40) · [第 11 条 · 并列主体义务核对](条文补录14803.lean#L11) · [第 12 条 · 并列三项任务](条文补录1101.lean#L65) · [13](定西市红色资源保护传承条例.lean#L40) · [14](定西市红色资源保护传承条例.lean#L54) · [第 15 条 · 机构身份与应办事项记录](条文补录14802.lean#L10) · [第 16 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 分项义务](条文补录301.lean#L257) · [第 19 条 · 义务](行为规范001.lean#L83) · [第 20 条 · 义务](行为规范001.lean#L87) · [第 21 条 · 并列原则核对](条文补录1401.lean#L78) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [23](定西市红色资源保护传承条例.lean#L67) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 30 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 31 条 · 机构身份与应办事项记录](条文补录14802.lean#L28) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 33 条 · 处分对象及认定核对](条文补录14801.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L240) |
| [定西市马家窑辛店寺洼遗址保护条例](原文/定西市马家窑辛店寺洼遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](定西市马家窑辛店寺洼遗址保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L94) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 8 条 · 分项义务](条文补录301.lean#L277) · [第 9 条 · 鼓励事项](条文补录1501.lean#L54) · [10](定西市马家窑辛店寺洼遗址保护条例.lean#L24) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L27) · [12](定西市马家窑辛店寺洼遗址保护条例.lean#L37) · [第 13 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 14 条 · 阶段义务](条文补录501.lean#L93) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [16](定西市马家窑辛店寺洼遗址保护条例.lean#L54) · [第 17 条 · 加强工作](条文补录1701.lean#L77) · [第 18 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L98) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 25 条 · 并列义务](条文补录401.lean#L197) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 27 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 28 条 · 何时开始施行](条文补录001.lean#L253) |

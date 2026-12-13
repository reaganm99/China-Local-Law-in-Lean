# 清远市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 572 / 572 个可计条号，其中 558 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [清远市传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570)

索引公布日 2025-06-10，施行日 2025-07-01。

> 第九条　根据传统村落不同地段的保护和利用现状，将传统村落保护范围划分为核心保护范围和建设控制地带，实行分区保护。

[第 9 条 · 传统村落保护范围分区 · 查看 Lean 形式化](清远市传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统村落保护范围分区。以核心保护范围和建设控制地带作为区段保护类别。 -/
inductive VillageZone where
  | core
  | constructionControl
  | outsideProtectionScope

def subjectToZoneProtection : VillageZone → Bool
  | .core | .constructionControl => true
  | .outsideProtectionScope => false

theorem bothDesignatedZonesProtected :
    subjectToZoneProtection .core = true ∧
    subjectToZoneProtection .constructionControl = true := by decide

example : subjectToZoneProtection .constructionControl = true := by decide
example : subjectToZoneProtection .outsideProtectionScope = false := by decide
```

</details>

### [清远市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86)

索引公布日 2022-12-07，施行日 2023-02-01。

> 第七条　市、县级人民政府有关行政管理部门按照各自职责，在住宅小区物业管理区域开展监督管理和行政执法工作：
> （一）市场监督管理部门负责对物业服务收费进行监督检查，对物业管理区域电梯等特种设备安全进行监督管理，依法查处物业管理区域违法违规收费、广告内容违法等行为。
> （二）城市管理综合执法部门负责依法查处物业管理区域损坏绿地、擅自损毁树木和园林、违法设置户外广告、违法饲养家畜家禽以及乱丢垃圾、乱涂乱画、乱张贴等行为。
> （三）公安机关负责监督和指导物业服务人建立健全和落实公共秩序维护制度、岗位责任制度、秩序维护人员管理制度和紧急情况应急预案；做好物业管理区域流动人口和出租房屋的管理工作；依法查处物业管理区域违反社会生活噪音污染防治法律法规的行为；依法查处职权范围内的消防违法行为；依法打击物业管理服务中的欺行霸市行为；依法查处在物业管理区域违反治安管理的行为。
> （四）消防救援机构依法对本行政区域内住宅小区物业服务人以及其他单位和个人履行消防安全职责的情况进行消防监督检查；依法查处职权范围内的消防违法行为；依法查处物业管理区域电动自行车、电动摩托车、电动三轮车违法停放、违法充电、违法进入电梯轿厢等行为。
> （五）价格、城乡规划、生态环境、卫生健康、民政、农业农村、水利、应急管理、文化广电旅游体育等其他行政管理部门，依照相关法律法规，按照各自职责做好物业管理活动监督管理和行政执法工作。

[第 7 条 · 第一项物业服务收费 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项物业服务收费。市场监督管理部门在住宅小区物业管理区域监督检查物业服务收费。 -/
def marketFeeOversight (insideResidentialPropertyArea propertyServiceFee : Bool) : Bool :=
  insideResidentialPropertyArea && propertyServiceFee

theorem marketFeeOversightRule (propertyServiceFee : Bool) : marketFeeOversight true propertyServiceFee = propertyServiceFee := by
  rfl

example : marketFeeOversight true true = true := by decide
example : marketFeeOversight true false = false := by decide
```

</details>

> 第十四条　物业管理区域按照下列规定划分：
> （一）同一个建筑区划内的地上、地下建筑物和设施设备、相关场地不可分割的，应当划分为一个物业管理区域；
> （二）同一个建筑区划内被同一围墙围蔽成一个封闭区域的，应当划分为一个物业管理区域；
> （三）同一个建筑区划内的地上、地下建筑物和设施设备、相关场地能够分割并独立使用，并且有市政道路、河道或者围墙等分割为两个以上自然街坊或者封闭小区的，可以分别划分为独立的物业管理区域；
> （四）分期开发建设或者两个以上建设单位开发建设的物业，其配套设施设备和相关场地是共用或者被同一围墙围蔽成一个封闭区域的,应当划定为一个物业管理区域；其配套设施设备和相关场地能够分割并独立使用，并且有市政道路、河道或者围墙等分割为两个以上自然街坊或者封闭小区的，可以分别划分为独立的物业管理区域；
> （五）不同物业管理区域地理上自然相连的，经各自的业主大会同意后，可以合并为一个物业管理区域。

[第 14 条 · 第五项 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。物业管理区域自然相连且各自业主大会同意，可以合并。 -/
def mayMergeTwoAreas (adjacent firstConsent secondConsent : Bool) : Bool :=
  adjacent && firstConsent && secondConsent

theorem mayMergeTwoAreasRule (secondConsent : Bool) : mayMergeTwoAreas true true secondConsent = secondConsent := by
  rfl

example : mayMergeTwoAreas true true true = true := by decide
example : mayMergeTwoAreas true true false = false := by decide
```

</details>

> 第三十条　物业管理委员会成立后，可以持街道办事处或者乡镇人民政府出具的成立证明向公安机关申请刻制印章，并交由物业管理委员会负责人或者负责人指定的专人保管。印章的使用由物业管理委员会会议决定。
> 物业管理委员会解散后，印章由保管人交回街道办事处或者乡镇人民政府销毁。

[第 30 条 · 第一款申请刻章 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款申请刻章。委员会成立后，可持街道办事处或乡镇人民政府出具的成立证明申请刻章。 -/
def mayRequestSeal (established officialFormationCertificate : Bool) : Bool :=
  established && officialFormationCertificate

theorem mayRequestSealRule (officialFormationCertificate : Bool) : mayRequestSeal true officialFormationCertificate = officialFormationCertificate := by
  rfl

example : mayRequestSeal true true = true := by decide
example : mayRequestSeal true false = false := by decide
```

</details>

> 第三十八条　住宅小区物业管理区域的电梯、消防设施等涉及人身、财产安全的设施设备，应当委托具有相应资质的专业性服务企业进行维修、养护、申报检验。物业服务人应当与电梯、消防等设施设备维修保养单位，在委托维修保养合同中明确安全责任条款。

[第 38 条 · 第一句维修、养护和申报检验委托 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句维修、养护和申报检验委托。涉及人身财产安全的设施设备，其维修、养护和申报检验应委托具相应资质的专业企业。 -/
def qualifiedContractor (professionalEnterprise relevantQualifications : Bool) : Bool :=
  professionalEnterprise && relevantQualifications

theorem qualifiedContractorRule (relevantQualifications : Bool) : qualifiedContractor true relevantQualifications = relevantQualifications := by
  rfl

example : qualifiedContractor true true = true := by decide
example : qualifiedContractor true false = false := by decide
```

</details>

> 第五十三条　发生下列危及房屋使用和人身财产安全的紧急情况，需要立即对住宅物业共用部位、共用设施设备进行维修、更新、改造的，业主委员会可以向有关部门申请使用物业专项维修资金；经业主委员会同意，物业服务人可以直接申请使用物业专项维修资金；没有业主委员会的，经居民委员会或者村民委员会同意，物业服务人可以直接申请使用物业专项维修资金；没有业主委员会、物业服务人的，可以由居民委员会或者村民委员会提出申请，街道办事处、乡镇人民政府组织代修，代修费用从物业专项维修资金账户中列支：
> （一）电梯故障；
> （二）消防设施故障；
> （三）屋面、外墙渗漏；
> （四）楼体外立面存在脱落危险；
> （五）未移交供水公司的二次供水水泵损坏或者水管爆裂导致供水中断；
> （六）排水设施坍塌、堵塞、爆裂导致无法正常排水；
> （七）其他危及房屋使用和人身财产安全的紧急情况。

[第 53 条 · 物业服务人直接申请 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人直接申请。发生符合条文的共有部位或设施紧急维修更新改造需求时，由业委会同意；无业委会则由居委会或村委会同意。 -/
def providerMayApply (urgentWork hasOwnerCommittee ownerConsent residentOrVillageConsent : Bool) : Bool :=
  urgentWork && (if hasOwnerCommittee then ownerConsent else residentOrVillageConsent)

theorem providerMayApplyRule (ownerConsent consent : Bool) : providerMayApply true false ownerConsent consent = consent := by
  rfl

example : providerMayApply true false false true = true := by decide
example : providerMayApply true true false true = false := by decide
```

</details>

> 第六十六条　违反本条例第五十七条第四款规定，单位、组织或者个人擅自挪用、侵占公共收益的，由县级以上地方人民政府房地产行政主管部门追回挪用、侵占的公共收益，给予警告，没收违法所得，可以并处挪用、侵占数额两倍以下罚款；构成犯罪的，依法追究直接负责的主管人员和其他直接责任人员的刑事责任。

[第 66 条 · 行政罚款倍数上限 · 查看 Lean 形式化](清远市住宅小区物业管理条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政罚款倍数上限。擅自挪用或侵占公共收益，可以并处涉案数额两倍以下罚款。 -/
def withinRevenueFineCap (taken fine : Nat) : Prop :=
  fine ≤ 2 * taken

theorem fineAtCap (taken : Nat) : withinRevenueFineCap taken (2 * taken) :=
  Nat.le_refl _

example : withinRevenueFineCap 300 600 := by unfold withinRevenueFineCap; decide
example : ¬ withinRevenueFineCap 300 601 := by unfold withinRevenueFineCap; decide
```

</details>

### [清远市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f)

按索引 2024-04-15 公布版本，2024-04-15 施行。

> 第五十七条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
> 常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
> 列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 57 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](清远市制定地方性法规条例.lean#L13)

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

### [清远市城乡基层网格化服务管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d)

索引公布日 2023-04-14，施行日 2023-06-01。

> 第三条　城乡基层网格化服务管理坚持系统治理、依法治理、综合治理、源头治理相结合，构建党委领导、党政统筹、职能部门协同、社会各方参与的工作机制。
> 发挥中国共产党基层组织在城乡基层网格化服务管理中的领导作用，推动社会治理和服务重心向基层下移，构建基层社会治理新格局。

[第 3 条 · 第一款治理原则 · 查看 Lean 形式化](清远市城乡基层网格化服务管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款治理原则。系统、依法、综合与源头治理相结合。 -/
def integratedGovernance (systematic lawful comprehensive atSource : Bool) : Bool :=
  systematic && lawful && comprehensive && atSource

theorem integratedGovernanceRule (atSource : Bool) :
    integratedGovernance true true true atSource = atSource := rfl

example : integratedGovernance true true true true = true := by decide
example : integratedGovernance true true true false = false := by decide
```

</details>

> 第五条　市、县（市、区）、乡镇人民政府（街道办事处）负责城乡基层网格化服务管理工作的部门（机构）承担城乡基层网格化服务管理的组织协调、指挥调度、联动处置、跟踪反馈、监督检查、绩效考评等工作。
> 公安、民政、司法行政、财政、人力资源和社会保障、生态环境、自然资源、住房和城乡建设、农业农村、卫生健康、应急管理、市场监督管理、政务服务数据管理、信访、网信、城管、民族宗教、水利、退役军人服务保障、消防救援等部门或者单位组成网格化联动部门，按照各自职责做好城乡基层网格化服务管理相关工作。

[第 5 条 · 第一款跟踪反馈 · 查看 Lean 形式化](清远市城乡基层网格化服务管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款跟踪反馈。各级负责该项工作的部门或机构承担跟踪反馈工作。 -/
def followupDuty (gridServiceManagement designatedDepartment : Bool) : Bool :=
  gridServiceManagement && designatedDepartment

theorem followupDutyRule (designatedDepartment : Bool) :
    followupDuty true designatedDepartment = designatedDepartment := rfl

example : followupDuty true true = true := by decide
example : followupDuty true false = false := by decide
```

</details>

> 第十三条　市、县（市、区）城乡基层网格化服务管理工作主管部门（机构）应当会同有关部门和单位编制网格员履职事项清单，并向社会公布。
> 网格员承担以下工作事项：
> （一）日常巡查。常态化走访网格内群众、企业，收集服务需求。重点开展网格内矛盾纠纷、社会治安、公共安全等问题隐患排查。
> （二）信息采集。协助有关部门采集或者核实网格化服务管理的基本信息、动态信息以及群众服务需求信息。
> （三）问题线索报告。报告网格内涉及网格服务管理事项的问题以及案（事）件线索。
> （四）应急调处。对发现的纠纷进行劝导、调解；为群众提供应急服务；及时报告突发群体事件、公共安全事件和涉嫌违法犯罪行为，并视情况协同处置。
> （五）法治宣传。参与平安建设、扫黑除恶、综治维稳、反电信网络诈骗等宣传。
> （六）法律法规授权的其他工作事项。

[第 13 条 · 第一款清单公开 · 查看 Lean 形式化](清远市城乡基层网格化服务管理条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款清单公开。市及县级主管部门会同有关部门和单位编制履职清单，并向社会公布。 -/
def dutyListPublished (jointCompilation publicRelease : Bool) : Bool :=
  jointCompilation && publicRelease

theorem dutyListPublishedRule (publicRelease : Bool) :
    dutyListPublished true publicRelease = publicRelease := rfl

example : dutyListPublished true true = true := by decide
example : dutyListPublished true false = false := by decide
```

</details>

> 第十八条　城乡基层网格化服务管理工作包括下列事项：
> （一）采集基础信息以及收集社情民意。全面采集网格内有关基本治安要素的信息，及时了解社情民意，排查、梳理、处理各种不安定因素；
> （二）排查整治安全隐患。配合相关职能部门对网格内社会治安、公共安全等问题隐患开展排查；
> （三）排查化解矛盾纠纷。全面排查网格内各类矛盾纠纷，及时予以化解和处置，积极协调有关调解组织和职能部门开展调处；
> （四）做好公共服务和志愿服务。在劳动就业、社会保险、社会救助、社会福利等方面,为网格内的村（居）民群众提供高效便捷的综合服务，协助相关职能部门对网格内流动人口和特殊人群开展服务管理和救助；
> （五）做好相关法律、法规、政策宣传和基层平安创建等工作；
> （六）市、县（市、区）人民政府决定通过网格开展的其他事项。

[第 18 条 · 第四项公共服务 · 查看 Lean 形式化](清远市城乡基层网格化服务管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项公共服务。向网格内村居民提供社会保险等方面的综合服务。 -/
def socialInsuranceService (gridResident socialInsuranceMatter : Bool) : Bool :=
  gridResident && socialInsuranceMatter

theorem socialInsuranceServiceRule (socialInsuranceMatter : Bool) :
    socialInsuranceService true socialInsuranceMatter = socialInsuranceMatter := rfl

example : socialInsuranceService true true = true := by decide
example : socialInsuranceService true false = false := by decide
```

</details>

> 第四十条　违反本条例规定，在城乡基层网格化服务管理工作中，网格员、信息员侵犯公民、法人和其他组织合法权益造成损害的，依法承担法律责任。

[第 40 条 · 侵犯合法权益造成损害的法律责任 · 查看 Lean 形式化](清远市城乡基层网格化服务管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 侵犯合法权益造成损害的法律责任。网格员、信息员在网格化服务管理中违反条例，侵害合法权益并造成损害，依法承担法律责任。 -/
def legalLiability (coveredWorkerConduct ordinanceViolation rightsInfringed damage : Bool) : Bool :=
  coveredWorkerConduct && ordinanceViolation && rightsInfringed && damage

theorem legalLiabilityRule (damage : Bool) :
    legalLiability true true true damage = damage := rfl

example : legalLiability true true true true = true := by decide
example : legalLiability true true true false = false := by decide
```

</details>

### [清远市城乡建筑垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668)

索引公布日 2024-12-17，施行日 2025-03-01。

> 第十条　拆除工程的施工单位应当配备施工现场建筑垃圾管理人员，采取污染防治措施，按照下列规定加强施工现场管理：
> （一）分类收集、堆放建筑垃圾；
> （二）对可以回收利用的建筑垃圾落实回收利用措施；
> （三）及时清运各类垃圾，不能及时清运的，采取防尘、防渗、防滑坡等措施；
> （四）拆除工程完成后及时将建筑垃圾清运完毕；
> （五）法律、法规规定的其他要求。
> 拆除化工、金属冶炼、农药、电镀和危险化学品生产、储存、使用等企业的建筑物、构筑物，应当严格按照法律、行政法规、本省省级地方性法规的有关规定执行。

[第 10 条 · 拆除工程现场人员配置和分类收集堆放 · 查看 Lean 形式化](清远市城乡建筑垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除工程现场人员配置和分类收集堆放。拆除工程施工单位须配备现场建筑垃圾管理人员并分类收集、堆放建筑垃圾。 -/
def siteStaffingAndSorting (staffAssigned sortedCollection sortedStorage : Bool) : Bool :=
  staffAssigned && sortedCollection && sortedStorage

theorem sortingDoesNotReplaceStaffing :
    siteStaffingAndSorting false true true = false := by decide

example : siteStaffingAndSorting true true true = true := by decide
example : siteStaffingAndSorting true true false = false := by decide
```

</details>

### [清远市城市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de)

索引公布日 2021-06-01，施行日 2021-09-01。

> 第十五条　生活垃圾分类收集点应当设置规范的标志、标线，设置供电、供水和排污等设施，做好除尘、防臭、消毒工作，防止污染环境，满足收集运输作业要求和清洁要求。

[第 15 条 · 生活垃圾分类收集点 · 查看 Lean 形式化](清远市城市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾分类收集点。收集点应具备规范标志标线和所列基础设施，落实除尘、防臭、消毒，并达到环境保护、收运及清洁要求。 -/
def collectionPointMeetsRequirements
    (standardSigns standardMarkings electricity water drainage
      dustControl odorControl disinfection pollutionPrevention
      collectionAndTransport cleanliness : Bool) : Bool :=
  standardSigns && standardMarkings && electricity && water && drainage &&
    dustControl && odorControl && disinfection && pollutionPrevention &&
    collectionAndTransport && cleanliness

theorem missingDrainageFails
    (signs markings electricity water dust odor disinfection prevention transport clean : Bool) :
    collectionPointMeetsRequirements signs markings electricity water false
      dust odor disinfection prevention transport clean = false := by
  simp [collectionPointMeetsRequirements]

example : collectionPointMeetsRequirements
    true true true true true true true true true true true = true := by decide

example : collectionPointMeetsRequirements
    true true true true true true true false true true true = false := by decide
```

</details>

### [清远市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa)

索引公布日 2020-10-19，施行日 2020-11-01。

> 第六条　公民应当自觉遵守下列文明行为规范：
> （一）衣着得体、举止端庄，在公共场所不大声喧哗、不采摘花果、不攀折树木、不损坏绿地，在非禁止吸烟场所吸烟合理避让他人；
> （二）保持个人卫生，文明如厕，维护公共环境整洁干净，不在公共区域内焚烧、抛撒丧葬祭奠物品，患有传染病时如实提供情况、配合检验和隔离治疗；
> （三）节约粮食、水、电、气等资源，养成珍惜食物反对浪费的用餐习惯，不剩菜、不剩饭或者剩食打包；
> （四）乘坐公共交通工具先下后上，主动为老、弱、病、残、孕妇及怀抱婴儿的乘客让座，乘坐电梯先出后进，上下楼梯靠右侧通行，等候服务依次排队；
> （五）车辆、行人各行其道，驾驶机动车礼让行人，规范使用灯光和喇叭，不占用无障碍设施，爱护互联网租赁车辆，规范有序使用和停放车辆；
> （六）遵守文明旅游公约，尊重当地历史文化传统、风俗习惯、宗教信仰和礼仪禁忌；爱护文物古迹以及其他重要历史文化遗产，不刻划、涂画、张贴、攀爬；
> （七）尊重医务人员和医学规律，遵守医疗秩序，保持诊疗场所的整洁和安静，不随意丢弃医疗废弃物，通过合法途径处理医疗纠纷；
> （八）拒绝网络暴力，自觉抵制网络谣言和不良信息，不造谣、不信谣、不传谣，自觉维护网络安全和网络秩序；
> （九）观看电影或者演出时，遵守观演礼仪，不影响他人观演；观看体育比赛时，不起哄、不喝倒彩、不向场内抛掷物品；
> （十）诚信经营，不误导或者强制消费者交易，不销售假冒伪劣商品，不泄露顾客个人信息，不使用高音喇叭或者其他发出高噪声的方法招揽顾客；
> （十一）进行道路、工地施工和房屋装修等活动，合理控制噪声、粉尘以及施工时间，合理设置作业面，避免影响他人正常生产生活；
> （十二）邻里和睦相处，团结互助，爱护公共环境，爱惜公共设施，自觉控制室内活动噪音，安全卫生饲养宠物，在阳台、露台种植、浇灌花木时不影响他人；
> （十三）移风易俗，不称恶称霸，不欺负老弱，不参与色情、赌博、吸毒、封建迷信和邪教、非法宗教等活动；
> （十四）勤俭持家，尊老爱幼，男女平等，家庭和睦，不遗弃、虐待家庭成员；
> （十五）教师热爱学生，尊重学生人格，遵守教师职业行为准则；学生尊敬师长，团结友爱，礼貌待人；
> （十六）法律法规规定的其他文明行为。

[第 6 条 · 第三项用餐习惯 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项用餐习惯。餐后不剩食物或将剩食打包均符合该项。 -/
def mealPractice (noLeftovers packed : Bool) : Bool :=
  noLeftovers || packed

theorem mealPracticeRule (packed : Bool) : mealPractice false packed = packed := by
  rfl

example : mealPractice false true = true := by decide
example : mealPractice false false = false := by decide
```

</details>

> 第七条　倡导下列弘扬社会正气的文明行为：
> （一）拾金不昧，主动归还他人失物；
> （二）参加志愿服务组织，参与文化教育、公共卫生、生态环保、赛会服务以及劝导不文明行为等志愿服务活动；
> （三）参与扶贫、济困、扶老、助残、救孤、助学、赈灾、医疗救助等公益活动；
> （四）采取适当、有效方式实施见义勇为行为；
> （五）无偿献血，自愿捐献造血干细胞、人体组织或者器官、遗体；
> （六）守望相助，互相关爱，为他人提供力所能及的帮助；
> （七）其他弘扬社会正气的文明行为。
> 倡导向雷锋、向秀丽等英雄模范学习，传承、弘扬英雄模范精神。

[第 7 条 · 第一项及第六项 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项及第六项。主动归还失物和力所能及地助人各自属于倡导行为。 -/
def encouragedHelp (returnLoss helpWithinMeans : Bool) : Bool :=
  returnLoss || helpWithinMeans

theorem encouragedHelpRule (helpWithinMeans : Bool) : encouragedHelp false helpWithinMeans = helpWithinMeans := by
  rfl

example : encouragedHelp false true = true := by decide
example : encouragedHelp false false = false := by decide
```

</details>

> 第八条　倡导下列卫生健康、绿色低碳的文明行为：
> （一）讲究饮食卫生，聚餐时使用公筷公勺、双筷双勺，或者实行分餐制；
> （二）不吸烟、不酗酒，不强行劝烟劝酒；
> （三）在日常消费中选购绿色、环保、可循环产品，减少使用塑料袋和一次性制品；
> （四）优先选择步行、骑自行车或者乘坐公共交通工具出行；
> （五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
> （六）文明节俭操办婚贺祭丧等红白喜事；
> （七）参与全民阅读，建设“书香清远”；
> （八）其他卫生健康、绿色低碳的文明行为。

[第 8 条 · 第四项 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项。倡导优先选择步行、骑自行车或者乘公共交通。 -/
def greenTravel (walking cycling transit : Bool) : Bool :=
  walking || cycling || transit

theorem greenTravelRule (transit : Bool) : greenTravel false false transit = transit := by
  rfl

example : greenTravel false true false = true := by decide
example : greenTravel false false false = false := by decide
```

</details>

> 第九条　重点治理下列不文明行为：
> （一）随地吐痰、便溺；
> （二）乱扔瓜果皮核、纸屑、烟蒂、口香糖、塑料等废弃物；
> （三）乱倒污水、垃圾、粪便；
> （四）不按规定分类、投放生活垃圾；
> （五）在禁止吸烟场所、区域和公共交通工具内吸烟；
> （六）从建筑物中、行驶中的机动车内向外抛掷物品；
> （七）在建筑物、楼道、电梯、电线杆、候车亭及其他户外设施上乱涂、乱画、乱贴、乱刻、乱挂；
> （八）在街道、广场、公园等公共场所组织娱乐、健身、集会活动，使用音响器材产生噪音干扰他人正常生产生活；
> （九）行人不按照交通信号指示通行，横过道路不走人行横道或者过街设施，跨越、倚坐道路隔离设施；
> （十）驾乘电动自行车不佩戴安全头盔；
> （十一）占用、堵塞、封闭消防通道；
> （十二）发送淫秽、侮辱、恐吓或者其他信息，干扰他人正常生活；
> （十三）非法食用、买卖野生动物及其制品；
> （十四）在禁止区域内露天焚烧秸秆、燃放烟花爆竹；
> （十五）在城市建成区内饲养烈性犬只，在城市道路、公共场所遛放犬只不束带牵引、不及时清理排泄物；
> （十六）其他需要重点治理的不文明行为。

[第 9 条 · 第八项 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项。公共场所组织活动使用音响产生噪音且干扰他人正常生产生活的，属于重点治理。 -/
def publicActivityNoise (publicActivitySoundNoise disruptive : Bool) : Bool :=
  publicActivitySoundNoise && disruptive

theorem publicActivityNoiseRule (disruptive : Bool) : publicActivityNoise true disruptive = disruptive := by
  rfl

example : publicActivityNoise true true = true := by decide
example : publicActivityNoise true false = false := by decide
```

</details>

> 第十二条　城市管理和综合执法主管部门、公安机关应当按照各自职责开展日常检查，及时发现、劝阻、制止、查处不文明行为，及时处理公民投诉。
> 发展和改革、财政、民政、司法、交通运输、生态环境、农业农村、卫生健康、商务、文化和旅游、市场监管、网信等部门，工会、共青团、妇联等群团组织，按照各自职责，加强协作配合，做好文明行为促进相关工作。

[第 12 条 · 第一款投诉处理 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款投诉处理。城市管理和综合执法主管部门与公安机关按各自职责及时处理公民投诉。 -/
def complaintHandling (withinNamedAgencyDuties citizenComplaint : Bool) : Bool :=
  withinNamedAgencyDuties && citizenComplaint

theorem complaintHandlingRule (citizenComplaint : Bool) : complaintHandling true citizenComplaint = citizenComplaint := by
  rfl

example : complaintHandling true true = true := by decide
example : complaintHandling true false = false := by decide
```

</details>

> 第十五条　司法工作人员、行政执法人员应当依法文明司法、文明执法，着装规范、仪容整洁、语言文明、以理服人，不粗暴司法、执法。
> 市、县（市、区）精神文明建设指导机构的办事机构可以会同相关部门设立文明行为发布平台，对获得文明家庭、道德模范、清远好人等荣誉称号的单位和个人予以公布，依法、适时对影响恶劣的不文明行为予以曝光。
> 一个年度内因同一种不文明行为受到三次以上行政处罚，或者违法行为情节严重、社会影响恶劣的，有关主管部门可以通报其所在单位或者村民委员会、居民委员会。
> 行政执法人员处罚不文明行为，可以根据执法需要，依法要求行为人提供姓名或者名称、地址。行为人拒不提供的，可以由公安机关协助核查。

[第 15 条 · 第三款 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款。年度内同种行为行政处罚达到三次，或违法情节严重且社会影响恶劣，可通报。 -/
def notificationPermitted (sameKindPenaltiesInYear : Nat)
    (serious badSocialImpact : Bool) : Bool :=
  decide (3 ≤ sameKindPenaltiesInYear) || (serious && badSocialImpact)

theorem noticeAtThree (serious impact : Bool) :
    notificationPermitted 3 serious impact = true := rfl

example : notificationPermitted 2 true true = true := by decide
example : notificationPermitted 2 true false = false := by decide
```

</details>

> 第二十一条　政务服务窗口单位、医疗机构、金融机构、景区管理机构、公共服务企业等应当发挥文明服务示范作用，合理设置服务网点和服务窗口，优化办事流程，推广网上预约、网上办理，提供便捷高效、文明礼貌的服务。

[第 21 条 · 窗口与线上服务 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 窗口与线上服务。列举单位须合理设置服务网点和窗口，并推广网上预约与办理。 -/
def civilServiceAccess (reasonableCounters promoteOnlineBookingAndHandling : Bool) : Bool :=
  reasonableCounters && promoteOnlineBookingAndHandling

theorem civilServiceAccessRule (promoteOnlineBookingAndHandling : Bool) : civilServiceAccess true promoteOnlineBookingAndHandling = promoteOnlineBookingAndHandling := by
  rfl

example : civilServiceAccess true true = true := by decide
example : civilServiceAccess true false = false := by decide
```

</details>

> 第二十八条　个人无偿献血，自愿捐献造血干细胞、人体组织或者器官、遗体的，本人及其亲属按照法律法规的规定享受优待或者礼遇。

[第 28 条 · 捐献者本人及其亲属依法享受优待或者礼遇 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献者本人及其亲属依法享受优待或者礼遇。个人无偿献血，或者自愿捐献造血干细胞、人体组织、器官或遗体的，其本人及亲属按法律法规的规定享受优待或者礼遇。具体待遇及适用条件由外部法律法规确定。 -/
inductive Donation
  | blood (unpaid : Bool)
  | hematopoieticStemCells (voluntary : Bool)
  | humanTissue (voluntary : Bool)
  | organ (voluntary : Bool)
  | body (voluntary : Bool)

inductive Applicant
  | donor
  | relative
  | other

inductive Benefit
  | preferentialTreatment
  | courtesy

def qualifyingDonation : Donation → Bool
  | .blood unpaid => unpaid
  | .hematopoieticStemCells voluntary => voluntary
  | .humanTissue voluntary => voluntary
  | .organ voluntary => voluntary
  | .body voluntary => voluntary

def eligibleUnderArticle28 (providedByLaw : Applicant → Benefit → Bool)
    (donation : Donation) (applicant : Applicant) (benefit : Benefit) : Bool :=
  qualifyingDonation donation &&
    (match applicant with
    | .donor | .relative => providedByLaw applicant benefit
    | .other => false)

theorem relativeCourtesyAfterUnpaidBloodDonation
    (providedByLaw : Applicant → Benefit → Bool)
    (h : providedByLaw .relative .courtesy = true) :
    eligibleUnderArticle28 providedByLaw (.blood true) .relative .courtesy = true := by
  simpa [eligibleUnderArticle28, qualifyingDonation] using h

example : eligibleUnderArticle28 (fun _ _ => true) (.body true)
    .donor .preferentialTreatment = true := by decide

example : eligibleUnderArticle28 (fun _ _ => true) (.blood false)
    .relative .courtesy = false := by decide

example : eligibleUnderArticle28 (fun _ _ => true) (.organ true)
    .other .courtesy = false := by decide

example : eligibleUnderArticle28 (fun _ _ => false) (.humanTissue true)
    .donor .preferentialTreatment = false := by decide
```

</details>

> 第三十五条　违反本条例第九条第十五项规定在城市建成区内饲养烈性犬只的，由公安机关责令改正，对单位处每只五千元罚款，对个人处每只二千元罚款。

[第 35 条 · 烈性犬罚款 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烈性犬罚款。违反第九条第十五项在城市建成区饲养烈性犬，单位每只五千，个人每只二千。 -/
def dogFine (isOrganization : Bool) (dogs : Nat) : Nat :=
  dogs * (if isOrganization then 5000 else 2000)

theorem individualDogFine (dogs : Nat) : dogFine false dogs = dogs * 2000 := rfl

example : dogFine true 2 = 10000 := by decide
example : dogFine false 2 ≠ 10000 := by decide
```

</details>

> 第三十六条　违反本条例规定实施不文明行为，违法行为轻微，当事人自愿参加社会服务的，可以依法从轻处罚。

[第 36 条 · 从轻处罚 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 从轻处罚。违反条例实施不文明行为且违法轻微、自愿参加社会服务的，可以依法从轻处罚。 -/
def mitigationPermitted (violation minor volunteer : Bool) : Bool :=
  violation && minor && volunteer

theorem mitigationPermittedRule (volunteer : Bool) : mitigationPermitted true true volunteer = volunteer := by
  rfl

example : mitigationPermitted true true true = true := by decide
example : mitigationPermitted true true false = false := by decide
```

</details>

> 第三十七条　法律、法规对本条例规定的其他不文明行为已有处罚规定的，从其规定。
> 附  则

[第 37 条 · 处罚规定衔接 · 查看 Lean 形式化](清远市文明行为促进条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚规定衔接。其他不文明行为已有法律或法规规定处罚的，适用该处罚规定。 -/
def applyExistingPenalty (otherCoveredMisconduct existingLegalPenalty : Bool) : Bool :=
  otherCoveredMisconduct && existingLegalPenalty

theorem applyExistingPenaltyRule (existingLegalPenalty : Bool) : applyExistingPenalty true existingLegalPenalty = existingLegalPenalty := by
  rfl

example : applyExistingPenalty true true = true := by decide
example : applyExistingPenalty true false = false := by decide
```

</details>

### [清远市暴雨灾害预警与响应条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304)

索引公布日 2026-06-05，施行日 2026-07-01。

> 第一条　为了规范暴雨灾害预警与响应工作，避免、减轻暴雨灾害造成的损失，保障人民生命和财产安全，根据《中华人民共和国气象法》、《中华人民共和国防洪法》、《中华人民共和国突发事件应对法》、《气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](清远市暴雨灾害预警与响应条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。规定规范预警响应、避免或减轻灾害损失及保障生命财产安全的立法目的。 -/
def rainOrdinancePurposes (regulateWarningAndResponse avoidOrReduceLoss protectLifeAndProperty : Bool) : Bool :=
  regulateWarningAndResponse && avoidOrReduceLoss && protectLifeAndProperty

theorem rainOrdinancePurposesRule (protectLifeAndProperty : Bool) :
    rainOrdinancePurposes true true protectLifeAndProperty = protectLifeAndProperty := rfl

example : rainOrdinancePurposes true true true = true := by decide
example : rainOrdinancePurposes true true false = false := by decide
```

</details>

> 第三条　暴雨灾害预警与响应工作遵循政府主导、部门联动、社会参与、预防为主、科学防御的原则，实行统一指挥、分级负责、属地管理、区域协作、流域协同的工作机制。

[第 3 条 · 响应工作机制 · 查看 Lean 形式化](清远市暴雨灾害预警与响应条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 响应工作机制。预警响应实行统一指挥、分级负责、属地管理、区域协作、流域协同。 -/
def rainResponseMechanism (unifiedCommand tieredResponsibility territorialManagement regionalCooperation riverBasinCoordination : Bool) : Bool :=
  unifiedCommand && tieredResponsibility && territorialManagement && regionalCooperation && riverBasinCoordination

theorem rainResponseMechanismRule (riverBasinCoordination : Bool) :
    rainResponseMechanism true true true true riverBasinCoordination = riverBasinCoordination := rfl

example : rainResponseMechanism true true true true true = true := by decide
example : rainResponseMechanism true true true true false = false := by decide
```

</details>

> 第二十条　暴雨灾害预警发布后，市、县（市、区）人民政府应当根据应急预案、预警信息、会商意见和实际情况，依法采取下列一项或者多项措施：
> （一）通过广播、电视、报刊、互联网、政务新媒体、应急广播系统、手机短信、电子显示屏等多种渠道，持续滚动发布或者更新预警信息、风险提示、防御指南和紧急通知，确保公众及时知悉；
> （二）组织力量对山洪灾害危险区、地质灾害隐患点、中小河流、水库、山塘、堤防、水闸、泵站、城市低洼易涝点、地下空间、下穿立交桥、在建工地、危旧房屋、临时构筑物、户外广告牌、旅游景区、农业设施、交通干线、电力设施、通信设施、供水供气设施等重点部位和关键设施，进行巡查、监测和隐患排查；对发现的隐患及时采取警示、加固、排险等临时处置措施；
> （三）检查、补充和维护防汛抢险物资、装备、器材，确保其处于良好状态；组织消防救援队伍、专业应急救援队伍、民兵应急力量、社会应急力量等进入备勤状态，做好出动准备；根据风险研判，在重点区域、高风险部位科学预置应急救援力量、抢险物资和大型排涝设备；
> （四）对水厂、电厂、气站、通信枢纽、交通枢纽、医院、学校、养老机构、应急指挥中心、重要物资仓库、危险化学品企业等重要民生保障场所和关键基础设施，采取必要的防水、防涝、加固、备用电源启用等防护措施，落实应急保障预案；
> （五）通知并指导位于危险区域的人员做好紧急避险转移准备，告知转移路线、安置点和注意事项；开放或者准备开放应急避难场所，检查场所安全和应急物资、生活必需品储备情况；组织人员核实特殊群体信息，做好针对性转移安置救助准备，及时组织落实临灾转移避险工作；
> （六）加强对易积水、易塌方、易漫水路桥等重点路段的巡查和动态监控；在积水、塌方等危险路段设置警示标志，必要时采取引导绕行、限速、限行等临时交通疏导措施，甚至采取管制或者封闭措施；保障应急抢险救援、医疗救护、指挥调度等特种车辆通行畅通；
> （七）动员企业事业单位、社会组织、志愿者队伍等社会力量，协助开展预警信息传播、风险提示、隐患排查、弱势群体帮扶、秩序维护等工作；持续发布面向公众的安全防护指引，指导公众做好居家防范、出行安全、自救互救等；
> （八）采取停课、停工、停产、停运、停业的一项或者多项措施；通知或者要求户外大型活动、集会、露天集体活动、高空作业、水上活动等组织者或者责任人采取暂停、延期或者加强防护等措施；
> （九）做好灾情信息收集、汇总、分析工作，及时、准确向上级人民政府、防汛防旱防风指挥机构和有关部门报告雨情、水情、险情、灾情、工作动态以及采取的应急措施等情况；
> （十）法律、法规规定的其他措施。

[第 20 条 · 预警发布后的应对措施数量 · 查看 Lean 形式化](清远市暴雨灾害预警与响应条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警发布后的应对措施数量。市、县级政府在预警发布后依法采取一项或多项措施。 -/
def sufficientResponseMeasureCount (warningIssued : Bool) (measures : Nat) : Bool :=
  !warningIssued || decide (1 ≤ measures)

theorem zeroMeasuresInsufficient : sufficientResponseMeasureCount true 0 = false := rfl

example : sufficientResponseMeasureCount true 2 = true := by decide
example : sufficientResponseMeasureCount true 0 = false := by decide
```

</details>

> 第二十五条　暴雨灾害发生地的单位，应当迅速组织本单位应急救援队伍和工作人员，立即疏散、撤离、安置受暴雨威胁人员，做好本单位应急救援工作；按照所在地人民政府的决定、命令，配合开展应急救援和处置工作。

[第 25 条 · 第二分句配合工作 · 查看 Lean 形式化](清远市暴雨灾害预警与响应条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二分句配合工作。灾害发生地单位应按所在地人民政府决定或命令配合应急救援和处置。 -/
def unitCooperationDuty (inDisasterArea localGovernmentDecisionOrOrder : Bool) : Bool :=
  inDisasterArea && localGovernmentDecisionOrOrder

theorem unitCooperationDutyRule (localGovernmentDecisionOrOrder : Bool) :
    unitCooperationDuty true localGovernmentDecisionOrOrder = localGovernmentDecisionOrOrder := rfl

example : unitCooperationDuty true true = true := by decide
example : unitCooperationDuty true false = false := by decide
```

</details>

> 第二十七条　暴雨灾害得到有效处置后，经评估短期内灾害影响不再扩大或者已减轻，各级防汛防旱防风指挥机构应当按照程序结束应急响应，并向社会发布。

[第 27 条 · 终止应急响应并向社会发布 · 查看 Lean 形式化](清远市暴雨灾害预警与响应条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终止应急响应并向社会发布。灾害得到有效处置，且经评估短期内影响不再扩大或已减轻时，按程序终止响应并向社会发布。 -/
def endAndPublishRequired (effectivelyHandled notExpanding reduced : Bool) : Bool :=
  effectivelyHandled && (notExpanding || reduced)

theorem responseContinuesWithoutAssessment (effectivelyHandled : Bool) :
    endAndPublishRequired effectivelyHandled false false = false := by
  cases effectivelyHandled <;> rfl

example : endAndPublishRequired true false true = true := by decide
example : endAndPublishRequired false true true = false := by decide
```

</details>

> 第三十条　本条例自2026年7月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [清远市村庄规划建设管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331)

索引公布日 2020-07-29，施行日 2020-09-01。

> 第三十一条　农村村民申请宅基地，有下列情形之一的，不予批准：
> （一）不符合"一户一宅"的；
> （二）不符合乡镇国土空间规划或者村庄规划的；
> （三）申请新建住房，但拒绝与本集体经济组织签订退回原有宅基地协议的;
> （四）所申请的宅基地存在权属争议未经依法确权的；
> （五）将原有宅基地使用权或者住房出卖、出租、赠与，以及将住房改为经营场所等非生活居住用途后，再次申请宅基地的；
> （六）原有住房被依法征收已得到住房安置的；
> （七）有违法用地或者有违法住房建设行为未经处理的；
> （八）法律法规规定的其他情形。

[第 31 条 · 农村村民宅基地申请 · 查看 Lean 形式化](清远市村庄规划建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农村村民宅基地申请。对一户一宅、适用规划、新建住房退回协议、权属争议、既有宅基地或住房处置后再申请、征收安置、未经处理的违法行为，以及其他法定情形进行不予批准核查。 -/
def mustRejectHomesteadApplication
    (oneHouseholdOneHomestead conflictsWithApplicablePlanning seeksNewHousing
      refusesReturnAgreement unresolvedTitleDispute reappliesAfterDispositionOrConversion
      housedAfterLawfulExpropriation unhandledIllegalLandUseOrConstruction
      otherStatutoryGround : Bool) : Bool :=
  !oneHouseholdOneHomestead || conflictsWithApplicablePlanning ||
    (seeksNewHousing && refusesReturnAgreement) || unresolvedTitleDispute ||
    reappliesAfterDispositionOrConversion || housedAfterLawfulExpropriation ||
    unhandledIllegalLandUseOrConstruction || otherStatutoryGround

theorem refusalOfReturnAgreementBarsApproval
    (oneHousehold planning dispute disposition resettlement illegal other : Bool) :
    mustRejectHomesteadApplication oneHousehold planning true true
      dispute disposition resettlement illegal other = true := by
  simp [mustRejectHomesteadApplication]

example : mustRejectHomesteadApplication
    true false false true false false false false false = false := by decide

example : mustRejectHomesteadApplication
    true false false false true false false false false = true := by decide
```

</details>

### [清远市耕地利用促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c)

索引公布日 2023-12-06，施行日 2024-03-01。

> 第三条　坚持绿色发展理念，贯彻十分珍惜、合理利用土地和切实保护耕地的基本国策，落实节约集约用地制度，保障耕地使用者合法利益。

[第 3 条 · 节约集约用地制度与耕地使用者合法利益 · 查看 Lean 形式化](清远市耕地利用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节约集约用地制度与耕地使用者合法利益。同时落实节约集约用地制度并保障合法利益。 -/
def landUseRequirements (conservationImplemented interestsProtected : Bool) : Bool :=
  conservationImplemented && interestsProtected

theorem interestsAloneInsufficient :
    landUseRequirements false true = false := by decide

example : landUseRequirements true true = true := by decide
example : landUseRequirements true false = false := by decide
```

</details>

### [清远市饮用水源水质保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210)

索引公布日 2019-04-11，施行日 2019-04-11。

> 第六条　村（居）民委员会在政府及有关主管部门指导下做好本地饮用水源水质保护工作，组织村（居）民制定保护饮用水源水质的村规民约或者居民公约，动员村（居）民积极参与饮用水源水质保护工作。

[第 6 条 · 村（居）民委员会组织制定水质保护公约及动员参与 · 查看 Lean 形式化](清远市饮用水源水质保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会组织制定水质保护公约及动员参与。以组织制定村规民约或居民公约之一，并动员参与，作为该条所列两项工作。 -/
def committeeWork (villageRules residentsAgreement mobilized : Bool) : Bool :=
  (villageRules || residentsAgreement) && mobilized

theorem residentsAgreementRequiresMobilization (mobilized : Bool) :
    committeeWork false true mobilized = mobilized := by rfl

example : committeeWork false true true = true := by decide
example : committeeWork true false false = false := by decide
```

</details>

> 第三十六条　违反本条例第十八条规定，第十九条规定在饮用水源一级、二级保护区内采用炼山、全垦方式更新造林，滥用抗生素、激素类化学药品或者使用冰鲜杂鱼虾饲料进行水产养殖的，按照国家有关法律法规处理。
> 违反本条例第十九条规定设置排污口，第二十一条第三项规定建设畜禽养殖场、养殖小区，第二十一条第四项、第五项、第十二项、第十三项规定，第二十二条规定的，按照国家、省相关法律法规处理。

[第 36 条 · 违反第十九条规定设置排污口的法律转介 · 查看 Lean 形式化](清远市饮用水源水质保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反第十九条规定设置排污口的法律转介。设置排污口违反第十九条时，适用国家、省相关法律法规的处理路径。 -/
inductive OutletDisposition where
  | nationalAndProvincialRules
  | outsideThisClause
  deriving DecidableEq

def outletDisposition (outletEstablished violatesArticle19 : Bool) : OutletDisposition :=
  if outletEstablished && violatesArticle19 then
    .nationalAndProvincialRules
  else
    .outsideThisClause

theorem prohibitedOutletUsesNationalAndProvincialRules :
    outletDisposition true true = .nationalAndProvincialRules := by decide

example : outletDisposition true true = .nationalAndProvincialRules := by decide
example : outletDisposition true false = .outsideThisClause := by decide
```

</details>

> 第三十七条　本条例下列用语的含义：
> （一）饮用水源保护范围，是指饮用水源保护区、准保护区、备用饮用水源保护区和分散式饮用水源地保护范围。
> （二）集中式饮用水源，是指供水人口1000人以上的饮用水源。
> （三）分散式饮用水源，是指供水人口50人以上1000人以下的饮用水源。

[第 37 条 · 集中式饮用水源的供水人口条件 · 查看 Lean 形式化](清远市饮用水源水质保护条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集中式饮用水源的供水人口条件。集中式饮用水源的供水人口达到一千人。 -/
def centralizedPopulation (population : Nat) : Bool :=
  decide (1000 ≤ population)

theorem centralizedThresholdIncludesOneThousand :
    centralizedPopulation 1000 = true := by decide

example : centralizedPopulation 1001 = true := by decide
example : centralizedPopulation 999 = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [清远市传统村落保护条例](原文/清远市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570) | 27 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 7 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 8 条 · 普遍禁止](条文补录701.lean#L14) · [9](清远市传统村落保护条例.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L13) · [第 11 条 · 制定编制主体](条文补录2201.lean#L12) · [第 12 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 13 条 · 并列行为核对](条文补录2301.lean#L12) · [第 14 条 · 普遍禁止](条文补录701.lean#L27) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 17 条 · 并列四项任务](条文补录1101.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 并列两项任务](条文补录1101.lean#L26) · [第 20 条 · 条件许可行为](条文补录901.lean#L12) · [第 21 条 · 任一情形](条文补录001.lean#L14) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 罚款区间](数值规则.lean#L11) · [第 24 条 · 罚款区间](条文补录001.lean#L35) · [第 25 条 · 罚款区间](条文补录001.lean#L48) · [第 26 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L61) |
| [清远市住宅小区物业管理条例](原文/清远市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86) | 68 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L32) · [第 3 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L50) · [第 6 条 · 分项义务](条文补录301.lean#L71) · [7](清远市住宅小区物业管理条例.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L94) · [第 9 条 · 分项义务](条文补录301.lean#L120) · [第 10 条 · 分项义务](条文补录301.lean#L141) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 13 条 · 条件履责分支核对](条文补录3701.lean#L12) · [14](清远市住宅小区物业管理条例.lean#L30) · [第 15 条 · 条件义务](条文补录401.lean#L15) · [第 16 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 17 条 · 日数余量](条文补录001.lean#L74) · [第 18 条 · 分项义务](条文补录301.lean#L165) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 20 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 期限余量](数值规则.lean#L24) · [第 22 条 · 分项禁止](条文补录301.lean#L189) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 公示公开要求](条文补录2401.lean#L11) · [第 25 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 26 条 · 列举情形之一](条文补录301.lean#L213) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 28 条 · 日数余量](条文补录001.lean#L90) · [第 29 条 · 任一情形](条文补录001.lean#L104) · [30](清远市住宅小区物业管理条例.lean#L49) · [第 31 条 · 日数余量](条文补录001.lean#L121) · [第 32 条 · 日数余量](条文补录001.lean#L136) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 可选办理方式](条文补录3101.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L27) · [第 36 条 · 分句条件义务](条文补录601.lean#L27) · [第 37 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [38](清远市住宅小区物业管理条例.lean#L64) · [第 39 条 · 条件义务](条文补录401.lean#L28) · [第 40 条 · 日数余量](条文补录001.lean#L151) · [第 41 条 · 条件禁止](条文补录401.lean#L41) · [第 42 条 · 提前量](条文补录101.lean#L13) · [第 43 条 · 并列义务](条文补录401.lean#L54) · [第 44 条 · 义务](行为规范001.lean#L31) · [第 45 条 · 报告报送要求](条文补录2401.lean#L24) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 47 条 · 分项义务](条文补录301.lean#L231) · [第 48 条 · 禁止行为](条文补录001.lean#L165) · [第 49 条 · 分项禁止](条文补录301.lean#L251) · [第 50 条 · 义务](行为规范001.lean#L35) · [第 51 条 · 分项禁止](条文补录301.lean#L274) · [第 52 条 · 按项核对办理要求](条文补录9301.lean#L29) · [53](清远市住宅小区物业管理条例.lean#L78) · [第 54 条 · 义务](行为规范001.lean#L39) · [第 55 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 56 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 57 条 · 阶段义务](条文补录501.lean#L28) · [第 58 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 60 条 · 罚款区间](条文补录001.lean#L187) · [第 61 条 · 罚款区间](条文补录001.lean#L200) · [第 62 条 · 罚款区间](条文补录001.lean#L213) · [第 63 条 · 罚款区间](条文补录001.lean#L228) · [第 64 条 · 罚款区间](条文补录001.lean#L246) · [第 65 条 · 罚款区间](条文补录001.lean#L261) · [66](清远市住宅小区物业管理条例.lean#L99) · [第 67 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 68 条 · 何时开始施行](条文补录001.lean#L274) |
| [清远市制定地方性法规条例](原文/清远市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f) | 81 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 义务](行为规范001.lean#L69) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 报告报送要求](条文补录2401.lean#L37) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 义务](行为规范001.lean#L73) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 职责分工事项](条文补录801.lean#L41) · [第 19 条 · 制定编制主体](条文补录2201.lean#L25) · [第 20 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L77) · [第 22 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 24 条 · 按项核对地方立法事项](条文补录9301.lean#L80) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 并列行为核对](条文补录2301.lean#L40) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 30 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 31 条 · 派员职责核对](条文补录2801.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 35 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 37 条 · 过半数](条文补录101.lean#L37) · [第 38 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 39 条 · 按项核对地方立法事项](条文补录9301.lean#L97) · [第 40 条 · 条件义务](条文补录401.lean#L80) · [第 41 条 · 阶段义务](条文补录501.lean#L67) · [第 42 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 43 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 44 条 · 阶段义务](条文补录501.lean#L80) · [第 45 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 46 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 47 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 50 条 · 过半数](条文补录101.lean#L50) · [第 51 条 · 过半数](条文补录101.lean#L63) · [第 52 条 · 可选决策程序](条文补录3101.lean#L96) · [第 53 条 · 可选办理方式](条文补录3101.lean#L110) · [第 54 条 · 条件许可行为](条文补录901.lean#L25) · [第 55 条 · 阶段义务](条文补录501.lean#L93) · [第 56 条 · 阶段义务](条文补录501.lean#L106) · [57](清远市制定地方性法规条例.lean#L13) · [第 58 条 · 报告报送要求](条文补录2401.lean#L50) · [第 59 条 · 报告报送要求](条文补录2401.lean#L63) · [第 60 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 61 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 62 条 · 可选决策程序](条文补录3101.lean#L124) · [第 63 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 64 条 · 报告报送要求](条文补录2401.lean#L76) · [第 65 条 · 条件义务](条文补录401.lean#L106) · [第 66 条 · 日数余量](条文补录001.lean#L300) · [第 67 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 69 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 70 条 · 过半数](条文补录101.lean#L76) · [第 71 条 · 地方解释的效力层级](条文补录18601.lean#L43) · [第 72 条 · 日数余量](条文补录001.lean#L313) · [第 73 条 · 报告报送要求](条文补录2401.lean#L89) · [第 74 条 · 报告报送要求](条文补录2401.lean#L102) · [第 75 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 76 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 77 条 · 条件义务](条文补录401.lean#L119) · [第 78 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 79 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 80 条 · 加强工作](条文补录1701.lean#L77) · [第 81 条 · 何时开始施行](条文补录14201.lean#L14) |
| [清远市城乡基层网格化服务管理条例](原文/清远市城乡基层网格化服务管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L310) · [3](清远市城乡基层网格化服务管理条例.lean#L11) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [5](清远市城乡基层网格化服务管理条例.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L84) · [第 7 条 · 并列两项任务](条文补录1101.lean#L117) · [第 8 条 · 并列三项任务](条文补录1101.lean#L130) · [第 9 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 参加职责核对](条文补录2801.lean#L39) · [第 12 条 · 任一情形](条文补录001.lean#L326) · [13](清远市城乡基层网格化服务管理条例.lean#L41) · [第 14 条 · 禁止行为](条文补录001.lean#L343) · [第 15 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L152) · [第 17 条 · 条件义务](条文补录401.lean#L132) · [18](清远市城乡基层网格化服务管理条例.lean#L62) · [第 19 条 · 义务](行为规范001.lean#L88) · [第 20 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 21 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 22 条 · 制定文件](条文补录1601.lean#L38) · [第 23 条 · 并列义务](条文补录401.lean#L145) · [第 24 条 · 及时办理](条文补录1201.lean#L13) · [第 25 条 · 义务](行为规范001.lean#L92) · [第 26 条 · 条件义务](条文补录401.lean#L158) · [第 27 条 · 推动职责核对](条文补录2801.lean#L52) · [第 28 条 · 实际情况和需要核对](条文补录7401.lean#L41) · [第 29 条 · 主体许可行为](条文补录901.lean#L38) · [第 30 条 · 周期办理](条文补录1201.lean#L26) · [第 31 条 · 义务](行为规范001.lean#L96) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L66) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 36 条 · 普遍禁止](条文补录701.lean#L40) · [第 37 条 · 社会公开](条文补录1201.lean#L39) · [第 38 条 · 制定文件](条文补录1601.lean#L77) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) · [40](清远市城乡基层网格化服务管理条例.lean#L82) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 42 条 · 何时开始施行](条文补录001.lean#L361) |
| [清远市城乡建筑垃圾管理条例](原文/清远市城乡建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L328) · [第 3 条 · 并列六项任务](条文补录1101.lean#L143) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 7 条 · 主体权利行使](条文补录901.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L103) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L114) · [10](清远市城乡建筑垃圾管理条例.lean#L11) · [第 11 条 · 并列行为核对](条文补录2301.lean#L54) · [第 12 条 · 分项义务](条文补录301.lean#L346) · [第 13 条 · 并列两项任务](条文补录1101.lean#L156) · [第 14 条 · 制定编制主体](条文补录2201.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L107) · [第 16 条 · 禁止](行为规范001.lean#L111) · [第 17 条 · 并列行为核对](条文补录2301.lean#L68) · [第 18 条 · 数量上限](条文补录101.lean#L91) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 21 条 · 条件义务](条文补录401.lean#L184) · [第 22 条 · 罚款区间](数值规则.lean#L55) · [第 23 条 · 罚款区间](条文补录001.lean#L374) · [第 24 条 · 罚款区间](条文补录001.lean#L387) · [第 25 条 · 罚款区间](条文补录001.lean#L405) · [第 26 条 · 罚款区间](条文补录001.lean#L418) · [第 27 条 · 何时开始施行](条文补录001.lean#L433) |
| [清远市城市生活垃圾管理条例](原文/清远市城市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a333243017a36c64b6703de) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 并列两项任务](条文补录1101.lean#L182) · [第 7 条 · 并列义务](条文补录401.lean#L236) · [第 8 条 · 制定文件](条文补录1601.lean#L103) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 10 条 · 并列两项任务](条文补录1101.lean#L195) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L249) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L25) · [15](清远市城市生活垃圾管理条例.lean#L11) · [第 16 条 · 禁止](行为规范001.lean#L153) · [第 17 条 · 分项义务](条文补录301.lean#L385) · [第 18 条 · 两项禁止](条文补录601.lean#L105) · [第 19 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L406) · [第 21 条 · 直接负责事项](条文补录801.lean#L101) · [第 22 条 · 普遍禁止](条文补录701.lean#L66) · [第 23 条 · 可选行为记录](条文补录9901.lean#L12) · [第 24 条 · 提前量](条文补录101.lean#L118) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 26 条 · 制定文件](条文补录1601.lean#L129) · [第 27 条 · 层级履行核对](条文补录4701.lean#L28) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 罚款区间](条文补录001.lean#L762) · [第 30 条 · 罚款区间](条文补录001.lean#L780) · [第 31 条 · 罚款区间](数值规则.lean#L82) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 33 条 · 何时开始施行](条文补录001.lean#L795) |
| [清远市文明行为促进条例](原文/清远市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L426) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L160) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [6](清远市文明行为促进条例.lean#L11) · [7](清远市文明行为促进条例.lean#L41) · [8](清远市文明行为促进条例.lean#L63) · [9](清远市文明行为促进条例.lean#L85) · [第 10 条 · 清单职责适用](条文补录2001.lean#L13) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L79) · [12](清远市文明行为促进条例.lean#L115) · [第 13 条 · 义务](行为规范001.lean#L164) · [第 14 条 · 并列义务](条文补录401.lean#L262) · [15](清远市文明行为促进条例.lean#L130) · [第 16 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 17 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L142) · [21](清远市文明行为促进条例.lean#L148) · [第 22 条 · 并列三项任务](条文补录1101.lean#L208) · [第 23 条 · 并列两项任务](条文补录1101.lean#L221) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 25 条 · 鼓励事项](条文补录1501.lean#L96) · [第 26 条 · 主体许可行为](条文补录901.lean#L64) · [第 27 条 · 条件义务](条文补录401.lean#L275) · [28](清远市文明行为促进条例.lean#L214) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 32 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 33 条 · 责令事项核对](条文补录2601.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L95) · [35](清远市文明行为促进条例.lean#L162) · [36](清远市文明行为促进条例.lean#L175) · [37](清远市文明行为促进条例.lean#L189) · [第 38 条 · 何时开始施行](条文补录001.lean#L808) |
| [清远市暴雨灾害预警与响应条例](原文/清远市暴雨灾害预警与响应条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304) | 30 | [1](清远市暴雨灾害预警与响应条例.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [3](清远市暴雨灾害预警与响应条例.lean#L25) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 义务](行为规范001.lean#L171) · [第 7 条 · 并列三项任务](条文补录1101.lean#L234) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 10 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 11 条 · 分句条件义务](条文补录601.lean#L118) · [第 12 条 · 义务](行为规范001.lean#L175) · [第 13 条 · 组织活动](条文补录1701.lean#L90) · [第 14 条 · 加强工作](条文补录1701.lean#L103) · [第 15 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 阶段义务](条文补录501.lean#L119) · [第 17 条 · 义务](行为规范001.lean#L179) · [第 18 条 · 阶段义务](条文补录501.lean#L132) · [第 19 条 · 并列两项任务](条文补录1101.lean#L247) · [20](清远市暴雨灾害预警与响应条例.lean#L39) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 阶段义务](条文补录501.lean#L145) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 并列义务](条文补录401.lean#L288) · [25](清远市暴雨灾害预警与响应条例.lean#L62) · [第 26 条 · 办理程度核对](条文补录2501.lean#L26) · [27](清远市暴雨灾害预警与响应条例.lean#L76) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 29 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [30](施行日期.lean#L1) |
| [清远市村庄规划建设管理条例](原文/清远市村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列三项任务](条文补录1101.lean#L260) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 比例上限](条文补录101.lean#L130) · [第 9 条 · 明确事项核对](条文补录3001.lean#L25) · [第 10 条 · 数量下限](条文补录101.lean#L144) · [第 11 条 · 期限余量](数值规则.lean#L108) · [第 12 条 · 一致关系核对](条文补录2701.lean#L38) · [第 13 条 · 义务](行为规范001.lean#L186) · [第 14 条 · 条件义务](条文补录401.lean#L301) · [第 15 条 · 鼓励事项](条文补录1501.lean#L138) · [第 16 条 · 协调关系核对](条文补录2701.lean#L51) · [第 17 条 · 义务](行为规范001.lean#L190) · [第 18 条 · 义务](行为规范001.lean#L194) · [第 19 条 · 工作日数余量](条文补录001.lean#L821) · [第 20 条 · 条件义务](条文补录401.lean#L314) · [第 21 条 · 阶段义务](条文补录501.lean#L158) · [第 22 条 · 同一记录可选事项核对](条文补录6701.lean#L59) · [第 23 条 · 义务与禁止](条文补录601.lean#L144) · [第 24 条 · 免费办理](条文补录1201.lean#L65) · [第 25 条 · 条件义务](条文补录401.lean#L327) · [第 26 条 · 并列两项任务](条文补录1101.lean#L273) · [第 27 条 · 禁止行为](条文补录001.lean#L835) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 30 条 · 列举情形择一核对](条文补录4201.lean#L25) · [31](清远市村庄规划建设管理条例.lean#L11) · [第 32 条 · 数量下限](条文补录101.lean#L157) · [第 33 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 35 条 · 鼓励事项](条文补录1501.lean#L152) · [第 36 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 37 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 38 条 · 日数余量](条文补录001.lean#L852) · [第 39 条 · 限期指令核对](条文补录2601.lean#L26) · [第 40 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 41 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 42 条 · 何时开始施行](条文补录001.lean#L865) |
| [清远市耕地利用促进条例](原文/清远市耕地利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L442) · [3](清远市耕地利用促进条例.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L131) · [第 5 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 9 条 · 并列两项任务](条文补录1101.lean#L286) · [第 10 条 · 并列五项任务](条文补录1101.lean#L299) · [第 11 条 · 加强工作](条文补录1701.lean#L116) · [第 12 条 · 并列两项任务](条文补录1101.lean#L312) · [第 13 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 14 条 · 组织开展活动](条文补录1701.lean#L129) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 16 条 · 条件义务](条文补录401.lean#L340) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 19 条 · 并列三项任务](条文补录1101.lean#L325) · [第 20 条 · 鼓励事项](条文补录1501.lean#L166) · [第 21 条 · 层级履行核对](条文补录4701.lean#L58) · [第 22 条 · 主体权利行使](条文补录901.lean#L77) · [第 23 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 25 条 · 何时开始施行](条文补录001.lean#L878) |
| [清远市饮用水源水质保护条例](原文/清远市饮用水源水质保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 县级以上职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [6](清远市饮用水源水质保护条例.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L223) · [第 8 条 · 义务](行为规范001.lean#L227) · [第 9 条 · 义务](行为规范001.lean#L231) · [第 10 条 · 县级以上职责](条文补录701.lean#L144) · [第 11 条 · 义务](行为规范001.lean#L235) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L239) · [第 14 条 · 义务](行为规范001.lean#L243) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 17 条 · 义务](行为规范001.lean#L247) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 20 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 21 条 · 分项禁止](条文补录301.lean#L519) · [第 22 条 · 分项义务](条文补录301.lean#L548) · [第 23 条 · 义务](行为规范001.lean#L251) · [第 24 条 · 义务](行为规范001.lean#L255) · [第 25 条 · 义务](行为规范001.lean#L259) · [第 26 条 · 并列义务](条文补录401.lean#L366) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 28 条 · 义务](行为规范001.lean#L263) · [第 29 条 · 义务](行为规范001.lean#L267) · [第 30 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 31 条 · 罚款区间](条文补录001.lean#L904) · [第 32 条 · 罚款区间](条文补录001.lean#L917) · [第 33 条 · 罚款区间](条文补录001.lean#L933) · [第 34 条 · 罚款区间](条文补录001.lean#L947) · [第 35 条 · 罚款区间](数值规则.lean#L122) · [36](清远市饮用水源水质保护条例.lean#L25) · [37](清远市饮用水源水质保护条例.lean#L48) · [第 38 条 · 何时开始施行](条文补录14201.lean#L42) |
| [清远市促进英德红茶产业发展条例](原文/清远市促进英德红茶产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda680f6945ce) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L294) · [第 3 条 · 义务](行为规范001.lean#L46) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 并列两项任务](条文补录1101.lean#L39) · [第 6 条 · 鼓励事项](条文补录1501.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L50) · [第 8 条 · 义务](行为规范001.lean#L54) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 加强工作](条文补录1701.lean#L38) · [第 11 条 · 并列义务](条文补录401.lean#L67) · [第 12 条 · 标准规范核对](条文补录1401.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L40) · [第 14 条 · 同句分段核对禁止与禁止](条文补录13001.lean#L12) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L41) · [第 16 条 · 并列三项任务](条文补录1101.lean#L52) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 鼓励事项](条文补录1501.lean#L40) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 23 条 · 支持事项](条文补录1501.lean#L54) · [第 24 条 · 加强工作](条文补录1701.lean#L51) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 支持职责核对](条文补录2801.lean#L13) · [第 27 条 · 加强工作](条文补录1701.lean#L64) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 义务](行为规范001.lean#L58) · [第 31 条 · 数量下限](条文补录101.lean#L24) · [第 32 条 · 并列两项任务](条文补录1101.lean#L78) · [第 33 条 · 并列三项任务](条文补录1101.lean#L91) · [第 34 条 · 禁止](行为规范001.lean#L62) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 36 条 · 并列四项任务](条文补录1101.lean#L104) · [第 37 条 · 罚款区间](数值规则.lean#L38) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 40 条 · 何时开始施行](条文补录001.lean#L287) |
| [清远市城市市容和环境卫生管理条例](原文/清远市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be020481b3222) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 3 条 · 义务](行为规范001.lean#L118) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 组织实施主体](条文补录2201.lean#L51) · [第 6 条 · 并列义务](条文补录401.lean#L197) · [第 7 条 · 义务](行为规范001.lean#L122) · [第 8 条 · 义务与禁止](条文补录601.lean#L79) · [第 9 条 · 办理管理主体](条文补录2201.lean#L64) · [第 10 条 · 同句分段核对可选行为与可选行为](条文补录15001.lean#L12) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 并列三项任务](条文补录1101.lean#L169) · [第 13 条 · 罚款区间](条文补录001.lean#L446) · [第 14 条 · 罚款区间](条文补录001.lean#L461) · [第 15 条 · 罚款区间](条文补录001.lean#L477) · [第 16 条 · 罚款区间](条文补录001.lean#L494) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 18 条 · 罚款区间](条文补录001.lean#L510) · [第 19 条 · 罚款区间](条文补录001.lean#L527) · [第 20 条 · 罚款区间](条文补录001.lean#L542) · [第 21 条 · 条件义务](条文补录401.lean#L223) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 标准规范核对](条文补录1401.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L126) · [第 25 条 · 义务](行为规范001.lean#L130) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 罚款区间](条文补录001.lean#L558) · [第 28 条 · 罚款区间](条文补录001.lean#L576) · [第 29 条 · 罚款区间](条文补录001.lean#L591) · [第 30 条 · 罚款区间](条文补录001.lean#L615) · [第 31 条 · 罚款区间](条文补录001.lean#L630) · [第 32 条 · 义务](行为规范001.lean#L138) · [第 33 条 · 罚款区间](条文补录001.lean#L646) · [第 34 条 · 罚款区间](条文补录001.lean#L660) · [第 35 条 · 罚款区间](数值规则.lean#L68) · [第 36 条 · 罚款上限](条文补录101.lean#L103) · [第 37 条 · 罚款区间](条文补录001.lean#L674) · [第 38 条 · 罚款区间](条文补录001.lean#L689) · [第 39 条 · 罚款区间](条文补录001.lean#L708) · [第 40 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 41 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 42 条 · 义务](行为规范001.lean#L142) · [第 43 条 · 分项义务](条文补录301.lean#L365) · [第 44 条 · 罚款区间](条文补录001.lean#L722) · [第 45 条 · 罚款区间](条文补录001.lean#L744) · [第 46 条 · 义务与禁止](条文补录601.lean#L92) · [第 47 条 · 义务](行为规范001.lean#L146) · [第 48 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 49 条 · 何时开始施行](条文补录14201.lean#L28) |
| [清远市非物质文化遗产保护条例](原文/清远市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa5ce823a3a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L458) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 义务](行为规范001.lean#L208) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 9 条 · 条件义务](条文补录401.lean#L353) · [第 10 条 · 逐项权利行使核对](条文补录7901.lean#L45) · [第 11 条 · 分项义务](条文补录301.lean#L474) · [第 12 条 · 义务](行为规范001.lean#L212) · [第 13 条 · 清单义务适用](条文补录2001.lean#L41) · [第 14 条 · 按项核对权利行使](条文补录9301.lean#L148) · [第 15 条 · 列举情形之一](条文补录301.lean#L497) · [第 16 条 · 制定编制主体](条文补录2201.lean#L77) · [第 17 条 · 制定编制主体](条文补录2201.lean#L90) · [第 18 条 · 义务](行为规范001.lean#L216) · [第 19 条 · 并列三项任务](条文补录1101.lean#L338) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 指导职责核对](条文补录2801.lean#L78) · [第 24 条 · 鼓励事项](条文补录1501.lean#L194) · [第 25 条 · 加强工作](条文补录1701.lean#L142) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L208) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 28 条 · 鼓励事项](条文补录1501.lean#L222) · [第 29 条 · 鼓励事项](条文补录1501.lean#L236) · [第 30 条 · 并列四项任务](条文补录1101.lean#L351) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 32 条 · 何时开始施行](条文补录001.lean#L891) |

# 安庆市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 17 件**　共归档 17 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 569 / 569 个可计条号，其中 553 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [安庆市乡村民宿促进条例](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36)

索引公布日 2024-01-09，施行日 2024-05-01。

> 第二十一条　乡村民宿经营者应当严格落实污水处理措施，未经处理或者处理不达标的污水不得直排水体环境。

[第 21 条 · 污水直排限制 · 查看 Lean 形式化](安庆市乡村民宿促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 污水直排限制。未经处理或处理不达标的污水不得直排水体环境 -/
def homestayDischargeRestrictionMet (directDischarge treated meetsStandards : Bool) : Bool :=
  !directDischarge || (treated && meetsStandards)

theorem directDischargeRequiresTreatmentAndCompliance
    (treated meetsStandards : Bool)
    (compliant : homestayDischargeRestrictionMet true treated meetsStandards = true) :
    treated = true ∧ meetsStandards = true := by
  simpa [homestayDischargeRestrictionMet] using compliant

example : homestayDischargeRestrictionMet true true true = true := by decide
example : homestayDischargeRestrictionMet true true false = false := by decide
```

</details>

### [安庆市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce)

索引公布日 2024-12-13，施行日 2024-12-13。

> 第二十条　推行工程建设项目联合审批、多图一审、联合验收。完善工程建设项目审批管理系统，实现信息一次填报、材料一次上传、相关评审意见和审批结果即时推送。
> 在依法设立的开发区、新区和其他有条件的区域，按照国家和省有关规定推行区域评估，组织对一定区域内压覆重要矿产资源、地质灾害危险性评估、地震安全性评价等事项进行统一评估。已实行区域统一评估的，不再对区域内的市场主体单独提出评估要求，区域评估费用不得由市场主体承担。

[第 20 条 · 第二款 · 查看 Lean 形式化](安庆市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。已实行区域统一评估的事项，不得要求区域内市场主体单独评估，也不得令其承担区域评估费用。 -/
def regionalAssessmentViolation (uniformAssessment inRegionMarketActor individualAssessment chargesRegionalCost : Bool) : Bool :=
  uniformAssessment && inRegionMarketActor && (individualAssessment || chargesRegionalCost)

theorem uniformAssessmentRulesOutIndividualBurden (individualAssessment chargesRegionalCost : Bool)
    (compliant : regionalAssessmentViolation true true individualAssessment chargesRegionalCost = false) :
    individualAssessment = false ∧ chargesRegionalCost = false := by
  cases individualAssessment <;> cases chargesRegionalCost <;>
    simp_all [regionalAssessmentViolation]

example : regionalAssessmentViolation true true false true = true := by decide
example : regionalAssessmentViolation false true true false = false := by decide
```

</details>

> 第二十七条　全面推行证明事项和涉企经营许可事项告知承诺制度。未纳入证明事项清单以及已经录入政务共享信息系统的证明事项，不得要求市场主体提供。
> 建立政务服务事项容缺受理制度，制定实行容缺受理的事项清单，明确政务服务事项的主要申报材料和次要申报材料，并向社会公布。

[第 27 条 · 第一款 · 查看 Lean 形式化](安庆市优化营商环境条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。未纳入证明事项清单或已录入政务共享信息系统的证明事项，不得要求市场主体提供。 -/
def proofRequestViolation (requested listed shared : Bool) : Bool :=
  requested && (!listed || shared)

theorem requestedProofMustBeListedAndUnshared (listed shared : Bool)
    (compliant : proofRequestViolation true listed shared = false) :
    listed = true ∧ shared = false := by
  cases listed <;> cases shared <;> simp_all [proofRequestViolation]

example : proofRequestViolation true true true = true := by decide
example : proofRequestViolation true true false = false := by decide
```

</details>

### [安庆市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7)

国家库镜像公布日 2024-01-09，施行日 2024-05-01。

> 第二十三条　物业服务企业应当在物业管理区域内显著位置公开并及时更新下列事项：
> （一）物业服务企业的营业执照、项目负责人的基本情况、联系方式以及物业服务投诉电话；
> （二）物业服务内容和标准、收费标准和方式等；
> （三）物业管理区域内车位、车库的出售和出租情况；
> （四）电梯、消防等设施设备技术服务机构名称、资质、联系方式、维护方案和应急处置方案等；
> （五）法律、法规规定应当公开的其他事项。
> 物业服务企业每年至少公示一次物业费收支、代收费用及公共收益收支等情况。业主对公示内容有异议的，物业服务企业应当及时答复，经核查确认有误的，应当及时纠正。

[第 23 条 · 物业收支公示 · 查看 Lean 形式化](安庆市住宅小区物业管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

### [安庆市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205)

索引公布日 2021-12-24，施行日 2022-06-01。

> 第九条　限养区内每户限养一只犬，盲人饲养导盲犬和肢体重残人饲养扶助犬的除外。
> 限养区内禁止个人饲养烈性犬。禁养犬的品种名录，由市公安机关会同农业农村部门确定，报市人民政府批准后向社会公布。

[第 9 条 · 第一款普通家庭限额 · 查看 Lean 形式化](安庆市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款普通家庭限额。限养区内非导盲犬或扶助犬例外情形的家庭限养一只犬 -/
def householdLimitMet
    (restrictedArea blindPersonKeepsGuideDog severelyDisabledPersonKeepsAssistanceDog : Bool)
    (dogCount : Nat) : Prop :=
  restrictedArea = true →
    blindPersonKeepsGuideDog = false →
    severelyDisabledPersonKeepsAssistanceDog = false →
    dogCount ≤ 1

theorem nonExemptHouseholdHasAtMostOneDog
    (dogCount : Nat) (compliant : householdLimitMet true false false dogCount) :
    dogCount ≤ 1 :=
  compliant rfl rfl rfl

example : householdLimitMet true false false 1 := by unfold householdLimitMet; decide
example : ¬ householdLimitMet true false false 2 := by unfold householdLimitMet; decide
```

</details>

### [安庆市危险化学品安全管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02)

索引公布日 2026-08-12，施行日 2026-10-01。

> 第一条　为了加强危险化学品安全管理，预防危险化学品事故，保障人民群众生命财产安全，保护环境，根据《中华人民共和国安全生产法》《中华人民共和国危险化学品安全法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 第一条立法目的 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一条立法目的。预防事故与保护环境均为明示目的。 -/
def article1Rule (prevention environment : Bool) : Bool := prevention && environment
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide
```

</details>

> 第二条　本条例适用于本市行政区域内危险化学品建设项目的规划、建设以及危险化学品生产、储存、使用、经营、运输等活动的安全管理。
> 法律、法规对燃气的安全管理、废弃危险化学品的处置另有规定的，依照其规定。
> 民用爆炸物品、烟花爆竹、放射性物品、核能物质以及用于国防科研生产的危险化学品的安全管理，不适用本条例。

[第 2 条 · 第一款和第三款 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款和第三款。市域内列举活动且未被第三款排除时适用。 -/
def article2Rule (localActivity excluded : Bool) : Bool := localActivity && !excluded
theorem article2Boundary : article2Rule true false = true := by decide
example : article2Rule true false = true := by decide
example : article2Rule true true = false := by decide
```

</details>

> 第三条　本条例所称的危险化学品，是指具有毒害、腐蚀、爆炸、燃烧、助燃等性质，对人体、设施、环境具有危害，且列入国家危险化学品目录的化学品。

[第 3 条 · 定义中的目录与危害条件 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的目录与危害条件。范围判定包括国家目录和危害条件，危害条件合并条文所述性质及危害。 -/
def article3Rule (listed hazardCriteria : Bool) : Bool := listed && hazardCriteria
theorem article3Boundary : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide
```

</details>

> 第四条　危险化学品安全管理工作坚持中国共产党的领导，贯彻总体国家安全观，统筹发展和安全。
> 危险化学品安全管理工作应当坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针。
> 危险化学品安全管理工作实行管行业必须管安全、管业务必须管安全、管生产经营必须管安全，强化和落实单位主体责任与政府监管责任，建立单位负责、职工参与、政府监管、行业自律、社会监督的机制。

[第 4 条 · 第三款责任机制 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款责任机制。单位主体责任和政府监管责任均须落实。 -/
def article4Rule (entityResponsibility governmentOversight : Bool) : Bool := entityResponsibility && governmentOversight
theorem article4Boundary : article4Rule true true = true := by decide
example : article4Rule true true = true := by decide
example : article4Rule true false = false := by decide
```

</details>

> 第六条　承担危险化学品的生产、储存、使用、经营、运输安全监督管理职责的部门（以下统称负有危险化学品安全监督管理职责的部门），依照下列规定履行职责：
> （一）应急管理部门负责危险化学品安全生产监督管理工作和危险化学品安全监督管理综合工作，对新建、改建、扩建生产、储存危险化学品（包括使用长输管道输送危险化学品，下同）的建设项目进行安全条件审查和安全设施设计审查，依法核发危险化学品安全生产许可证、危险化学品安全使用许可证和危险化学品经营许可证，组织危险化学品事故应急处置。
> （二）公安机关负责危险化学品的公共安全管理，核发剧毒化学品购买许可证、剧毒化学品道路运输通行证，并负责危险化学品运输车辆的道路交通安全管理。
> （三）市场监督管理部门负责依法签发危险化学品生产、储存、经营、运输企业营业执照；负责对纳入工业产品生产许可证管理目录的危险化学品及其包装物、容器（不包括储存危险化学品的固定式大型储罐，下同），实施工业产品生产许可证管理和产品质量监督。
> （四）海关依法负责对进出口危险化学品及其包装实施检验。
> （五）生态环境部门负责废弃危险化学品处置的监督管理，组织危险化学品的环境危害性鉴定和环境风险程度评估，负责对新化学物质环境管理登记情况进行环境监督管理，依照职责分工调查相关危险化学品环境污染事故和生态破坏事件，负责危险化学品事故现场的应急环境监测。
> （六）交通运输部门负责危险化学品道路、水路运输活动安全监督管理，负责危险化学品道路运输、水路运输的许可或者备案，以及运输工具的安全监督管理，负责危险化学品道路运输企业、水路运输企业驾驶人员、船员、装卸管理人员、押运人员、申报人员、集装箱装箱现场检查员的资格认定。铁路管理部门依法负责危险化学品铁路运输及其运输工具的安全管理。民用航空管理部门依法负责危险化学品航空运输以及航空运输企业及其运输工具的安全监督管理。
> （七）卫生健康部门负责组织、协调危险化学品事故受伤人员的医疗卫生救援工作，负责危险化学品毒性鉴定的管理，负责危险化学品单位职业健康的监督管理，负责医疗卫生机构危险化学品使用、储存的安全监督管理。
> （八）邮政管理部门负责依法查处寄递危险化学品的行为。
> （九）发展和改革部门牵头组织化工园区认定申报，负责运行的油气长输管线的安全监管。
> （十）工业和信息化部门依照职责负责危险化学品生产、储存的相关产业规划和布局，并推动落后工艺、产能退出。
> （十一）自然资源和规划部门负责在编制国土空间规划时，将危险化学品建设项目及化工园区、储存危险化学品的专门区域和周边安全控制距离等有关内容按程序纳入当地国土空间规划，并做好规划监督实施。
> （十二）其他部门依照各自职责履行危险化学品安全监督管理职责。
> 对因涉及新兴行业、领域，危险化学品安全监管职责不明确的，由县级以上人民政府按照业务相近的原则确定监督管理部门。

[第 6 条 · 第四项海关职责 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项海关职责。海关检验适用于进出口危险化学品及其包装。 -/
def article6Rule (crossBorder goodsOrPackaging : Bool) : Bool := crossBorder && goodsOrPackaging
theorem article6Boundary : article6Rule true true = true := by decide
example : article6Rule true true = true := by decide
example : article6Rule true false = false := by decide
```

</details>

> 第七条　市、县（市、区）人民政府的负有危险化学品安全监督管理职责的单位和部门按照管行业必须管安全的要求，履行下列监管职责：
> （一）排查本行业、领域内危险化学品安全风险，建立危险化学品安全风险分布档案，建立危险化学品重大危险源数据库；
> （二）依据法律法规和有关规定要求，制定本部门危险化学品监管的权力清单和责任清单；
> （三）负责本行业、领域事故风险和隐患排查治理的监督管理工作；组织开展本行业、领域内危险化学品隐患排查治理工作；督促本行业、领域内危险化学品单位建立并实行风险管控和隐患排查治理制度，消除安全生产事故隐患；
> （四）按照规定上报危险化学品安全生产事故，参与本行业、领域危险化学品安全生产事故应急救援；
> （五）及时移送本行业、领域内应当由其他有关部门依法处罚的危险化学品案件线索，并形成记录备查；
> （六）参加危险化学品联合执法检查。

[第 7 条 · 第二项清单职责 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项清单职责。监管部门须制定权力清单和责任清单。 -/
def article7Rule (powerList responsibilityList : Bool) : Bool := powerList && responsibilityList
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide
```

</details>

> 第九条　市人民政府可以根据危险化学品的危险特性，针对城镇不同区域对危险化学品生产、储存、使用、经营、运输活动依法实行禁止、限制和控制管理，按照国家规定制定公布本行政区域内危险化学品禁止、限制和控制目录，降低危险化学品安全风险。

[第 9 条 · 目录制定公布 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 目录制定公布。目录权限包含依国家规定制定及公布。 -/
def article9Rule (nationalRulesFollowed published : Bool) : Bool := nationalRulesFollowed && published
theorem article9Boundary : article9Rule true true = true := by decide
example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide
```

</details>

> 第十条　市、县（市、区）人民政府应当加强对危险化学品安全生产监督管理的保障，将下列经费纳入年度本级财政预算：
> （一）查封、扣押的危险化学品的运输、储存、处理费用；
> （二）市、县（市、区）人民政府及其有关部门为危险化学品事故应急救援队伍配备应急抢险装备器材和防护用品的费用；
> （三）奖励单位或者个人举报危险化学品违法行为的费用；
> （四）市、县（市、区）人民政府及其有关部门按照规定购买应急救援人员人身意外伤害保险的费用；
> （五）应当纳入年度本级财政预算的危险化学品安全监管的其他费用。

[第 10 条 · 第三项经费 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项经费。单位和个人举报奖励费用均列入本级年度预算。 -/
def article10Rule (entityRewardsBudgeted individualRewardsBudgeted : Bool) : Bool := entityRewardsBudgeted && individualRewardsBudgeted
theorem article10Boundary : article10Rule true true = true := by decide
example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide
```

</details>

> 第十一条　各类产业园区管理机构根据有关法律、法规规定和市人民政府授权履行危险化学品监管职责。化工园区应当实施安全生产一体化监管，分区实行园区封闭化管理，并建立健全安全生产管理机构，配足安全生产管理人员，加强危险化学品信息化建设，实现信息化安全监测、监控和预警。

[第 11 条 · 第二句人员和机构 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句人员和机构。化工园区须健全安全生产管理机构并配足管理人员。 -/
def article11Rule (safetyOffice enoughStaff : Bool) : Bool := safetyOffice && enoughStaff
theorem article11Boundary : article11Rule true true = true := by decide
example : article11Rule true true = true := by decide
example : article11Rule true false = false := by decide
```

</details>

> 第十二条　市、县（市、区）人民政府及其有关部门应当按照强化监督与便利服务相结合原则，科学设置危险化学品监管工作程序，优化工作流程，简化办事环节，实施网上公开办理，接受社会监督；加强危险化学品方面的法律、法规和相关知识的宣传，增强全社会安全生产意识。

[第 12 条 · 第一句办理程序 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句办理程序。实施网上公开办理并接受社会监督。 -/
def article12Rule (publicOnlineService publicOversight : Bool) : Bool := publicOnlineService && publicOversight
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide
```

</details>

> 第十四条　新建危险化学品生产建设项目应当进入化工园区，与其他行业生产装置配套建设的项目和符合国家规定的其他项目除外。
> 除为化工企业提供配套服务的企业外，非化工企业禁止进入化工园区。

[第 14 条 · 第一款选址 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L139)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款选址。新建生产项目应进入化工园区，配套项目及符合国规的其他项目除外。 -/
def article14Rule (inPark supporting nationalException : Bool) : Bool := inPark || supporting || nationalException
theorem article14Boundary : article14Rule false true false = true := by decide
example : article14Rule false true false = true := by decide
example : article14Rule false false false = false := by decide
```

</details>

> 第十五条　未进入化工园区的现有危险化学品生产企业，不得进行扩大规模、增加生产品种等扩能改造建设。
> 鼓励企业进行改善安全条件的技术改造。
> 危险化学品生产、储存单位周边有其他新建、改建、扩建项目时，批准建设的管理部门应当根据法律、法规、国家标准、技术规范规定的安全距离要求，以及安全生产、环境保护、城市管理、港口等行业管理部门划定、审定的安全保护范围和控制要求，在规划环节加强对有关建设项目的准入管理。

[第 15 条 · 第一款扩能改造 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L150)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款扩能改造。园区外现有生产企业不得扩能改造。 -/
def article15Rule (existing outside expansion : Bool) : Bool := !(existing && outside && expansion)
theorem article15Boundary : article15Rule true true false = true := by decide
example : article15Rule true true false = true := by decide
example : article15Rule true true true = false := by decide
```

</details>

> 第十七条　冶金、有色、建材、机械、轻工、纺织、烟草、商贸等行业企业以及其他生产经营单位配套建设的危险化学品生产装置和储存设施按照下列规定执行：
> （一）新建、改建、扩建项目，其安全设施应当与主体工程同时设计、同时施工、同时投入生产和使用（以下简称“三同时”）。
> （二）对未经规范设计的危险化学品生产装置和储存设施的建设项目，应当按照规定进行安全设计核查，消除安全隐患。
> （三）安全设施“三同时”以及安全设计核查应当报县级应急管理部门备案，并抄送行业管理部门。涉及重点监管的危险化工工艺、重点监管的危险化学品和重大危险源的建设项目报市应急管理部门备案，并抄送市行业管理部门。

[第 17 条 · 第三项普通项目备案 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L162)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项普通项目备案。非市级备案情形向县应急管理部门备案并抄送行业管理部门。 -/
def article17Rule (countyFiling industryCopy : Bool) : Bool := countyFiling && industryCopy
theorem article17Boundary : article17Rule true true = true := by decide
example : article17Rule true true = true := by decide
example : article17Rule true false = false := by decide
```

</details>

> 第二十一条　化工园区内的化工企业可以在内部建设中试项目，参照化工生产项目进行管理，但不得与生产装置在同一建构筑物内。禁止在生产装置上进行危险化学品新工艺的中试和工业化试验。
> 涉及危险化学品研制开发的企业应当建立过程安全管理体系，开展新工艺的安全风险评估，并加强研制过程的安全管理，确保研制开发过程安全。
> 化工园区管理机构应当建立涉及危险化学品研制开发企业的安全管理制度，负责对涉及危险化学品的研制开发企业及其危险化学品的安全监管。

[第 21 条 · 第三款园区管理职责 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款园区管理职责。园区机构应建立相关管理制度并履行监管职责。 -/
def article21Rule (rulesEstablished oversightPerformed : Bool) : Bool := rulesEstablished && oversightPerformed
theorem article21Boundary : article21Rule true true = true := by decide
example : article21Rule true true = true := by decide
example : article21Rule true false = false := by decide
```

</details>

> 第二十二条　危险化学品的生产、进口单位应当申请对其生产、进口的危险特性尚未确定的化学品进行物理危险性鉴定。经鉴定分类属于危险化学品的，按照危险化学品相关规定管理。

[第 22 条 · 第一句鉴定申请条件 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句鉴定申请条件。生产或进口单位对危险特性未确定的化学品申请物理危险性鉴定。 -/
def article22Rule (producer importer undetermined : Bool) : Bool := (producer || importer) && undetermined
theorem article22Boundary : article22Rule false true true = true := by decide
example : article22Rule false true true = true := by decide
example : article22Rule true false false = false := by decide
```

</details>

> 第二十三条　企业、学校、科研机构、医疗卫生机构、检测机构、检验机构等使用危险化学品的单位应当建立危险化学品使用过程记录制度，如实记录危险化学品的品种、用途、使用方式、使用情况和储存数量、装置、设施等信息。

[第 23 条 · 记录义务 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L197)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 记录义务。使用单位应建立记录制度并如实记录。 -/
def article23Rule (recordSystem accurateRecords : Bool) : Bool := recordSystem && accurateRecords
theorem article23Boundary : article23Rule true true = true := by decide
example : article23Rule true true = true := by decide
example : article23Rule true false = false := by decide
```

</details>

> 第二十八条　成品油零售经营企业为施工工地、农田作业、水利建设以及应急救援等大型机械设备提供现场成品油加油服务的，需经批准，并具备下列条件：
> （一）加油车应当符合国家标准要求的安全技术条件，并按照国家有关规定定期进行安全技术检验，应当悬挂或者喷涂符合国家标准要求的警示标志；
> （二）对从业人员进行安全生产教育培训，保证从业人员具备必要的安全生产知识，熟悉相关安全生产规章制度和安全操作规程，掌握本岗位的安全操作技能，了解事故应急处理措施；
> （三）应当配备押运安全员，并保证所运输的成品油处于押运安全员的监控之下；
> （四）法律法规规定的其他条件。
> 市应急管理部门应当会同交通运输、商务、市场监督管理、公安、生态环境等部门制定现场成品油加油服务的具体管理措施，报市人民政府批准后执行。

[第 28 条 · 末款具体管理措施 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款具体管理措施。市应急管理部门会同有关部门制定措施并报市政府批准后执行。 -/
def article28Rule (jointlyDrafted cityApproved : Bool) : Bool := jointlyDrafted && cityApproved
theorem article28Boundary : article28Rule true true = true := by decide
example : article28Rule true true = true := by decide
example : article28Rule true false = false := by decide
```

</details>

> 第三十一条　市、县（市）人民政府应当结合本地实际，建设或者确定危险化学品道路运输车辆公共专用停车场，应当配备消防、环保设施并设置明显警示标志。
> 交通运输、生态环境、住房和城乡建设、消防救援部门依照下列职责对危险化学品道路运输车辆专用停车场进行监管：
> （一）交通运输部门负责停放的危险化学品运输车辆的安全管理。
> （二）生态环境部门负责危险化学品残液处置及废水、废气处理的监督管理。
> （三）住房和城乡建设部门负责危险化学品运输车辆停车场消防设施的验收管理。
> （四）消防救援部门负责危险化学品运输车辆停车场消防设施配备的监督检查工作。
> 公安机关负责对危险化学品运输车辆违法停放的监督管理，严禁危险化学品车辆停放在学校、医院、居民区、道路平交路口等人员密集场所。

[第 31 条 · 第一款公共专用停车场 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公共专用停车场。建设或者确定公共专用停车场。 -/
def article31Rule (built designated : Bool) : Bool := built || designated
theorem article31Boundary : article31Rule false true = true := by decide
example : article31Rule false true = true := by decide
example : article31Rule false false = false := by decide
```

</details>

> 第三十四条　穿越厂区外公共区域的危险化学品输送管道所有权或者运行管理权的单位（以下简称管道单位）应当建立、健全并落实有关危险化学品管道安全生产的规章制度和操作规程。
> 管道单位应当将管道巡查和管理人员名单报管道穿越区域县级人民政府管道安全保护管理部门，按月报告隐患排查情况；情况紧急的应当立即报告。
> 非管道单位原因造成的管道隐患，由属地人民政府协调，督促隐患整改。

[第 34 条 · 第二款隐患报告 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L238)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款隐患报告。紧急情形应立即报告，普通情形按月报告。 -/
def article34Rule (urgent immediate monthly : Bool) : Bool := if urgent then immediate else monthly
theorem article34Boundary : article34Rule true true false = true := by decide
example : article34Rule true true false = true := by decide
example : article34Rule true false true = false := by decide
```

</details>

> 第三十六条　公众发现、捡拾的无主危险化学品，由公安机关接收。
> 公安机关接收或者有关部门依法没收的危险化学品，需要进行无害化处理的，交由生态环境部门组织其认定的专业单位进行处理，或者交由有关危险化学品生产企业进行处理。公安机关应当配合生态环境部门做好剧毒化学品废弃物的转移处置的监管工作。

[第 36 条 · 第一款公众发现无主物接收 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L250)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款公众发现无主物接收。公众发现或捡拾且无主的危险化学品由公安接收。 -/
def article36Rule (foundByPublic ownerless : Bool) : Bool := foundByPublic && ownerless
theorem article36Boundary : article36Rule true true = true := by decide
example : article36Rule true true = true := by decide
example : article36Rule true false = false := by decide
```

</details>

> 第三十八条　市、县（市、区）人民政府根据需要，可以依法制定危险化学品联合执法办法，保障公共安全。

[第 38 条 · 联合执法办法制定权限 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L261)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 联合执法办法制定权限。市县政府根据需要依法制定。 -/
def article38Rule (needed legalRequirementsMet : Bool) : Bool := needed && legalRequirementsMet
theorem article38Boundary : article38Rule true true = true := by decide
example : article38Rule true true = true := by decide
example : article38Rule true false = false := by decide
```

</details>

> 第三十九条　危险化学品生产、储存以及使用危险化学品从事生产的单位应当制定安全作业方案和生产安全事故应急预案，加强应急管理，配备安全生产管理人员，建立专职或者兼职应急救援队伍，制定落实全员应急管理制度，并根据本单位的事故风险特点，每年至少组织一次综合应急预案演练或者专项应急预案演练，每半年至少组织一次现场处置方案演练。

[第 39 条 · 演练频次 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L271)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 演练频次。综合或专项演练每年至少一次，现场处置演练每半年至少一次。 -/
def article39Rule (annual firstHalf secondHalf : Nat) : Bool := decide (1 ≤ annual ∧ 1 ≤ firstHalf ∧ 1 ≤ secondHalf)
theorem article39Boundary : article39Rule 1 1 1 = true := by decide
example : article39Rule 1 1 1 = true := by decide
example : article39Rule 1 2 0 = false := by decide
```

</details>

> 第四十一条　市、县（市、区）人民政府以及各类产业园区应当建立或者整合本区域危险化学品事故应急救援队伍，储备事故应急救援物资，实行事故应急救援的统一指挥。
> 事故应急救援的统一指挥体系依照有关法律法规的规定由市、县（市、区）人民政府确定。

[第 41 条 · 第一款救援队伍 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L281)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款救援队伍。区域救援队伍可以建立或整合。 -/
def article41Rule (established integrated : Bool) : Bool := established || integrated
theorem article41Boundary : article41Rule false true = true := by decide
example : article41Rule false true = true := by decide
example : article41Rule false false = false := by decide
```

</details>

> 第四十三条　违反本条例第十八条第二款规定，生产经营单位将场所出租给不具备安全生产条件或相应资质的单位或者个人从事危险化学品生产、储存等活动的，由应急管理部门责令停止违法行为，有违法所得的，没收违法所得，并处罚款。

[第 43 条 · 违法所得没收 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L292)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法所得没收。发生本条所列违法出租且有违法所得时予以没收。 -/
def article43Rule (unlawfulRental hasProceeds : Bool) : Bool := unlawfulRental && hasProceeds
theorem article43Boundary : article43Rule true true = true := by decide
example : article43Rule true true = true := by decide
example : article43Rule true false = false := by decide
```

</details>

> 第五十条　本条例中“违法所得”按照下列规定计算：
> （一）生产、加工产品的，以生产、加工产品的销售收入作为违法所得；
> （二）销售商品的，以销售收入作为违法所得；
> （三）提供安全生产中介、租赁等服务的，以服务收入或者报酬作为违法所得；
> （四）销售收入无法计算的，按当地同类同等规模的生产经营单位的平均销售收入计算；
> （五）服务收入、报酬无法计算的，按照当地同行业同种服务的平均收入或者报酬计算。

[第 50 条 · 第三项和第五项服务收入 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L302)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项和第五项服务收入。可计算时取服务收入或报酬，否则取当地同业同种服务平均额。 -/
def article50Rule (income : Option Nat) (localAverage expected : Nat) : Bool := decide (income.getD localAverage = expected)
theorem article50Boundary : article50Rule none 8 8 = true := by decide
example : article50Rule none 8 8 = true := by decide
example : article50Rule (some 3) 8 8 = false := by decide
```

</details>

> 第五十一条　本条例自2026年10月1日起实施。

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](安庆市危险化学品安全管理条例.lean#L317)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article51Rule (day : Nat) : Bool := decide (20261001 ≤ day)
theorem article51Boundary : article51Rule 20261001 = true := by decide
example : article51Rule 20261001 = true := by decide
example : article51Rule 20260930 = false := by decide
```

</details>

### [安庆市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第六条　市、县级人民政府城市管理主管部门依法履行城市管理综合执法职责，集中行使城市管理行政处罚权。
> 依法已由城市管理主管部门相对集中行使行政处罚权的，有关城市管理部门应当继续行使监督管理权，协助和配合城市管理主管部门行使相对集中行政处罚权。

[第 6 条 · 第二款 · 查看 Lean 形式化](安庆市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。行政处罚权依法相对集中后，有关城市管理部门应继续监管并协助配合执法 -/
def departmentDutiesMet (lawfullyConcentrated continuesSupervision aidsEnforcement : Bool) : Bool :=
  !lawfullyConcentrated || (continuesSupervision && aidsEnforcement)

theorem concentratedPenaltyPreservesDepartmentDuties
    (continuesSupervision aidsEnforcement : Bool)
    (compliant : departmentDutiesMet true continuesSupervision aidsEnforcement = true) :
    continuesSupervision = true ∧ aidsEnforcement = true := by
  simpa [departmentDutiesMet] using compliant

example : departmentDutiesMet true true true = true := by decide
example : departmentDutiesMet true false true = false := by decide
```

</details>

### [安庆市天柱山风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第八条　经依法批准，风景名胜区管理机构可以设立综合执法机构，相对集中行使行政处罚权。
> 设在风景名胜区内的单位，除业务受上级主管部门领导外，应当服从管理机构的统一管理。

[第 8 条 · 第二款 · 查看 Lean 形式化](安庆市天柱山风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。设在景区内的单位，除受上级主管部门领导的业务外，应服从管理机构统一管理 -/
def unifiedManagementSatisfied (locatedInScenicArea businessUnderSuperior followsManagement : Bool) :
    Bool :=
  !locatedInScenicArea || businessUnderSuperior || followsManagement

theorem unitMustFollowUnifiedManagement (followsManagement : Bool)
    (compliant : unifiedManagementSatisfied true false followsManagement = true) :
    followsManagement = true := by
  simpa [unifiedManagementSatisfied] using compliant

example : unifiedManagementSatisfied true true false = true := by decide
example : unifiedManagementSatisfied true false false = false := by decide
```

</details>

> 第三十条　在风景名胜区内从事经营活动的单位和个人，应当在指定地点、区域和规定的经营范围内依法经营、文明经营，接受管理机构和有关部门的管理、监督和检查，不得擅自摆摊设点、扩面经营、店外经营，不得帮助游客逃票，不得以强行拦车、驾车尾随、拉客等方式强制游客消费，不得以虚假宣传等方式误导游客消费。

[第 30 条 · 经营地点、区域和范围 · 查看 Lean 形式化](安庆市天柱山风景名胜区条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营地点、区域和范围。景区内经营应符合指定地点、区域与规定经营范围 -/
def scenicOperatingLimitsMet
    (operatesInScenicArea atDesignatedSite inDesignatedZone withinBusinessScope : Bool) : Bool :=
  !operatesInScenicArea || (atDesignatedSite && inDesignatedZone && withinBusinessScope)

theorem scenicOperatorMustRespectBusinessScope
    (atDesignatedSite inDesignatedZone withinBusinessScope : Bool)
    (compliant :
      scenicOperatingLimitsMet true atDesignatedSite inDesignatedZone withinBusinessScope = true) :
    withinBusinessScope = true := by
  cases atDesignatedSite <;> cases inDesignatedZone <;>
    simp [scenicOperatingLimitsMet] at compliant <;> assumption

example : scenicOperatingLimitsMet true true true true = true := by decide
example : scenicOperatingLimitsMet true true true false = false := by decide
```

</details>

### [安庆市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294)

索引公布日 2022-10-14，施行日 2023-01-01。

> 第二十三条　单位和个人实施慈善公益、志愿服务、见义勇为等文明行为的信息、因实施文明行为受到表彰的信息，按照国家有关规定录入公共信用信息系统，但单位和个人自愿放弃的除外。

[第 23 条 · 单位和个人的文明行为信息及因文明行为受到表彰的信息 · 查看 Lean 形式化](安庆市文明行为促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人的文明行为信息及因文明行为受到表彰的信息。有关信息应按国家有关规定录入公共信用信息系统，单位或个人自愿放弃的除外。 -/
inductive InformationKind where
  | charitableActivity
  | volunteerService
  | courageousConduct
  | otherCivilizedConduct
  | commendationForCivilizedConduct
  | unrelated

def recordingRequired (kind : InformationKind) (voluntaryWaiver : Bool) : Bool :=
  if voluntaryWaiver then false else
    match kind with
    | .charitableActivity | .volunteerService | .courageousConduct
    | .otherCivilizedConduct | .commendationForCivilizedConduct => true
    | .unrelated => false

def fulfillsRecordingDuty (kind : InformationKind) (voluntaryWaiver
    recordedInPublicCreditSystem compliesWithNationalRules : Bool) : Bool :=
  !recordingRequired kind voluntaryWaiver ||
    (recordedInPublicCreditSystem && compliesWithNationalRules)

theorem voluntaryWaiverRemovesRecordingDuty (kind : InformationKind) :
    recordingRequired kind true = false := rfl

example : recordingRequired .volunteerService false = true := rfl
example : recordingRequired .commendationForCivilizedConduct true = false := rfl
example : recordingRequired .unrelated false = false := rfl
example : fulfillsRecordingDuty .courageousConduct false true true = true := rfl
example : fulfillsRecordingDuty .charitableActivity false true false = false := rfl
```

</details>

> 第二十四条　市、县（市、区）人民政府有关部门应当公布不文明行为投诉、举报电话、信箱等，依法及时处理投诉、举报，并将处理结果及时反馈投诉人、举报人并为投诉人、举报人保密。

[第 24 条 · 收到投诉或举报后的义务 · 查看 Lean 形式化](安庆市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收到投诉或举报后的义务。有关部门应当依法及时处理不文明行为投诉、举报，及时反馈处理结果并为投诉人、举报人保密。 -/
def complaintHandlingCompliant (received timelyLawfulHandling timelyFeedback confidential : Bool) : Bool :=
  !received || (timelyLawfulHandling && timelyFeedback && confidential)

theorem handledReportRequiresFeedbackAndConfidentiality
    (timelyLawfulHandling timelyFeedback confidential : Bool)
    (compliant : complaintHandlingCompliant true timelyLawfulHandling timelyFeedback confidential = true) :
    timelyFeedback = true ∧ confidential = true := by
  cases timelyLawfulHandling <;> cases timelyFeedback <;> cases confidential <;>
    simp_all [complaintHandlingCompliant]

example : complaintHandlingCompliant true true false true = false := by decide
example : complaintHandlingCompliant true true true true = true := by decide
```

</details>

> 第三十九条　市、县（市、区）人民政府及有关部门制定文明行为促进工作相关的就业、就学、住房、医疗、社会保障等经济社会公共政策，应当符合社会文明进步要求。

[第 39 条 · 相关经济社会公共政策 · 查看 Lean 形式化](安庆市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关经济社会公共政策。适用主体制定与文明行为促进工作相关的经济社会公共政策时，政策应当符合社会文明进步要求。 -/
def policyViolation (coveredAuthority socioeconomicPolicy relatedToPromotion meetsProgressRequirements : Bool) : Bool :=
  coveredAuthority && socioeconomicPolicy && relatedToPromotion && !meetsProgressRequirements

theorem coveredInconsistentPolicyViolatesArticle (coveredAuthority socioeconomicPolicy relatedToPromotion : Bool) :
    policyViolation coveredAuthority socioeconomicPolicy relatedToPromotion false = true ↔
      coveredAuthority = true ∧ socioeconomicPolicy = true ∧ relatedToPromotion = true := by
  cases coveredAuthority <;> cases socioeconomicPolicy <;> cases relatedToPromotion <;>
    simp_all [policyViolation]

example : policyViolation true true true false = true := by decide
example : policyViolation true true false false = false := by decide
```

</details>

### [安庆市无废城市建设条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321)

索引公布日 2024-10-15，施行日 2025-03-30。

> 第二十九条　市、县（市、区）人民政府及其有关部门应当在工厂、园区、乡村、学校、医院、工地、场馆、小区、城市公园、商场、饭店、机关、矿山等社会组成单元，开展“无废细胞”建设活动，培育无废城市建设的典型，发挥示范引领作用。

[第 29 条 · 市、县级政府及有关部门推进无废细胞建设 · 查看 Lean 形式化](安庆市无废城市建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县级政府及有关部门推进无废细胞建设。在社会组成单元开展建设活动、培育典型并发挥示范引领作用 -/
def wasteFreeCellProgram (activities modelDevelopment demonstration : Bool) : Bool :=
  activities && modelDevelopment && demonstration
theorem model_development_required (activities demonstration : Bool) :
    wasteFreeCellProgram activities false demonstration = false := by
  simp [wasteFreeCellProgram]
example : wasteFreeCellProgram true true true = true := rfl
example : wasteFreeCellProgram true true false = false := rfl
```

</details>

> 第三十五条　本条例下列用语的含义：
> （一）无废城市，是指以创新、协调、绿色、开放、共享的新发展理念为引领，统筹城市发展与固体废物管理，通过推动形成绿色发展方式和生活方式，持续推进固体废物源头减量和资源化利用，最大限度减少填埋量，将固体废物环境影响降至最低的城市发展模式。
> （二）“无废细胞”，是指在固体废物源头减量、资源化利用和无害化处置等方面表现突出的社会生产生活各类社会组成单元，是践行无废城市建设理念，促进形成资源节约集约利用、环境友好生产方式和简约适度、绿色低碳生活方式的重要载体。
> （三）一般工业固体废物，是指企业在工业生产过程中产生且不属于危险废物的工业固体废物。

[第 35 条 · 无废城市、无废细胞和一般工业固体废物 · 查看 Lean 形式化](安庆市无废城市建设条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无废城市、无废细胞和一般工业固体废物。按条文列明的模式、组成单元和工业生产来源界定三术语 -/
def wasteFreeCityMode (developmentPrinciples integratedManagement greenProductionAndLife
    reductionAndRecovery minimizedLandfill minimizedImpact : Bool) : Bool :=
  developmentPrinciples && integratedManagement && greenProductionAndLife &&
    reductionAndRecovery && minimizedLandfill && minimizedImpact
def wasteFreeCell (socialUnit outstandingWastePerformance : Bool) : Bool :=
  socialUnit && outstandingWastePerformance
def generalIndustrialSolidWaste (enterpriseProduction industrialSolidWaste hazardous : Bool) : Bool :=
  enterpriseProduction && industrialSolidWaste && !hazardous
theorem hazardous_waste_excluded (enterprise industrial : Bool) :
    generalIndustrialSolidWaste enterprise industrial true = false := by
  simp [generalIndustrialSolidWaste]
example : generalIndustrialSolidWaste true true false = true := rfl
example : wasteFreeCityMode true true true true true true = true := rfl
example : wasteFreeCell true false = false := rfl
example : wasteFreeCityMode true true true true false true = false := rfl
```

</details>

### [安庆市机动车船和非道路移动机械排气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05)

索引公布日 2025-12-12，施行日 2026-06-05。

> 第二十九条　农业机械以及因国防、应急救援等公共利益需要使用的机动车船和非道路移动机械，适用国家有关规定。

[第 29 条 · 农业机械及因公共利益需要使用的有关车辆、船舶和机械 · 查看 Lean 形式化](安庆市机动车船和非道路移动机械排气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业机械及因公共利益需要使用的有关车辆、船舶和机械。农业机械，或者因公共利益需要使用的机动车船或非道路移动机械，适用国家有关规定 -/
inductive EmissionEquipment where
  | agriculturalMachinery | motorVehicle | vessel | nonRoadMobileMachinery | other
def nationalEmissionRulesApply (equipment : EmissionEquipment) (publicInterestUse : Bool) : Bool :=
  match equipment with
  | .agriculturalMachinery => true
  | .motorVehicle | .vessel | .nonRoadMobileMachinery => publicInterestUse
  | .other => false
theorem agricultural_machinery_national_rules (publicInterestUse : Bool) :
    nationalEmissionRulesApply .agriculturalMachinery publicInterestUse = true := rfl
example : nationalEmissionRulesApply .vessel true = true := rfl
example : nationalEmissionRulesApply .vessel false = false := rfl
```

</details>

> 第三十条　本条例自2026年6月5日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260605 day

theorem boundary : ¬ started 20260604 ∧ started 20260605 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [安庆市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df)

索引公布日 2020-10-29，施行日 2021-01-01。

> 第一条　为了保障公共安全和公民人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 公共和环境目的 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共和环境目的。保障公共安全和减少环境污染均属明示目的。 -/
def article1Rule (publicSafety pollutionReduction : Bool) : Bool := publicSafety && pollutionReduction
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide
```

</details>

> 第三条　燃放烟花爆竹和焚烧香纸冥币的管理工作应当坚持教育与处罚相结合的原则。

[第 3 条 · 教育与处罚原则 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育与处罚原则。管理工作结合教育与处罚。 -/
def article3Rule (education penalties : Bool) : Bool := education && penalties
theorem article3Boundary : article3Rule true true = true := by decide
example : article3Rule true true = true := by decide
example : article3Rule true false = false := by decide
```

</details>

> 第七条　下列地点、场所禁止燃放烟花爆竹和焚烧香纸冥币：
> （一）国家机关；
> （二）车站、码头、飞机场等交通枢纽以及城市主干道、铁路线路安全保护区；
> （三）军事设施保护区；
> （四）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃、易爆危险物品的场所安全保护区；
> （五）输变电设施安全保护区；
> （六）建成区内长江岸线（防洪堤及滩涂）；
> （七）图书馆、文物保护等公共文化场所，医疗机构、幼儿园、学校、养老机构；
> （八）山林、风景名胜区、公园、绿地；
> （九）商场、集贸市场等人员密集场所；
> （十）市、县（市）人民政府规定并公布的其他地点、场所。
> 市人民政府、管理单位应当在禁止燃放烟花爆竹和焚烧香纸冥币的地点、场所设置明显的警示标识。

[第 7 条 · 末款标识 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 末款标识。对禁止地点设置警示标识且标识明显。 -/
def article7Rule (signPresent clearlyVisible : Bool) : Bool := signPresent && clearlyVisible
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide
```

</details>

> 第八条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹和焚烧香纸冥币。
> 市人民政府应当通过新闻媒体及时发布重污染天气预警信息，提示公民在此期间遵守禁止燃放烟花爆竹和焚烧香纸冥币的相关规定。

[第 8 条 · 第二款发布义务 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款发布义务。市政府应及时通过新闻媒体发布重污染天气预警。 -/
def article8Rule (timely viaNewsMedia : Bool) : Bool := timely && viaNewsMedia
theorem article8Boundary : article8Rule true true = true := by decide
example : article8Rule true true = true := by decide
example : article8Rule true false = false := by decide
```

</details>

> 第九条　燃放烟花爆竹应当遵守下列安全燃放要求：
> （一）不得将点燃的烟花爆竹向行人、车辆、建筑物、构筑物、窨井投射、抛掷；
> （二）不得妨碍行人、车辆安全通行和影响交通秩序；
> （三）不得在房屋公共走廊、楼道、屋顶、阳台、窗户燃放烟花爆竹；
> （四）未经许可不得燃放专业燃放类烟花爆竹；
> （五）不得采用其他危害公共安全和人身、财产安全的燃放方式。

[第 9 条 · 第二项通行要求 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项通行要求。保障行人和车辆安全通行。 -/
def article9Rule (pedestrianPassageSafe vehiclePassageSafe : Bool) : Bool := pedestrianPassageSafe && vehiclePassageSafe
theorem article9Boundary : article9Rule true true = true := by decide
example : article9Rule true true = true := by decide
example : article9Rule true false = false := by decide
```

</details>

> 第十条　禁止燃放烟花爆竹区域内，不得非法生产、运输、储存、销售烟花爆竹。
> 禁止燃放烟花爆竹区域外的烟花爆竹销售点，由应急管理部门会同公安部门合理确定。

[第 10 条 · 第二款销售点确定 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款销售点确定。禁放区外销售点由应急管理部门会同公安部门确定。 -/
def article10Rule (emergencyDepartmentParticipates policeParticipate : Bool) : Bool := emergencyDepartmentParticipates && policeParticipate
theorem article10Boundary : article10Rule true true = true := by decide
example : article10Rule true true = true := by decide
example : article10Rule true false = false := by decide
```

</details>

> 第十一条　禁止在烟花爆竹经营许可证载明的储存（零售）场所以外储存烟花爆竹。
> 烟花爆竹零售经营者存放的烟花爆竹数量不得超过零售许可证载明的数量。

[第 11 条 · 许可证约束 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 许可证约束。储存地点须为证载场所且零售存量不得超证载上限。 -/
def article11Rule (licensedSite : Bool) (stored limit : Nat) : Bool := licensedSite && decide (stored ≤ limit)
theorem article11Boundary : article11Rule true 8 8 = true := by decide
example : article11Rule true 8 8 = true := by decide
example : article11Rule true 9 8 = false := by decide
```

</details>

> 第十二条　提供庆典、婚庆、殡仪等服务的经营者及物业服务企业，应当提前向服务对象告知禁止燃放烟花爆竹和焚烧香纸冥币的规定，并对违反规定的行为进行劝阻，劝阻无效的，应当及时向主管部门举报。
> 国家工作人员应当模范遵守法律法规和本市有关禁止燃放烟花爆竹和焚烧香纸冥币管理的规定。

[第 12 条 · 第一款举报义务 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款举报义务。违反规定且劝阻无效应及时举报。 -/
def article12Rule (violation dissuasionFailed : Bool) : Bool := violation && dissuasionFailed
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide
```

</details>

> 第十八条　行政管理部门及其工作人员违反本条例，有下列情形之一的，责令改正，依法对直接负责的主管人员和其他直接责任人员给予处分:
> （一）对不符合法定条件的烟花爆竹经营、燃放申请予以许可的；
> （二）对违法经营、储存、燃放烟花爆竹和焚烧香纸冥币的行为不依法查处的；
> （三）对举报人的举报不受理、不及时处理的；
> （四）泄露举报人身份信息的；
> （五）其他滥用职权、玩忽职守、徇私舞弊等情形。

[第 18 条 · 第三项举报处理 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项举报处理。未受理或未及时处理举报触发条文规定的责任情形。 -/
def article18Rule (refused delayed : Bool) : Bool := refused || delayed
theorem article18Boundary : article18Rule false true = true := by decide
example : article18Rule false true = true := by decide
example : article18Rule false false = false := by decide
```

</details>

> 第十九条　各县（市）禁止燃放烟花爆竹和焚烧香纸冥币的区域和时间，由各县（市）人民政府根据本行政区域内具体情况确定并公布。

[第 19 条 · 县市禁放区域和时间 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县市禁放区域和时间。县市政府确定并公布禁放区域和时间。 -/
def article19Rule (determined published : Bool) : Bool := determined && published
theorem article19Boundary : article19Rule true true = true := by decide
example : article19Rule true true = true := by decide
example : article19Rule true false = false := by decide
```

</details>

> 第二十条　本条例所称香纸冥币，是指香、黄表纸、冥币等祭祀用品。

[第 20 条 · 定义的明示列举 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义的明示列举。香、黄表纸和冥币均为明示列举的祭祀用品。 -/
def article20Rule (item : String) : Bool := decide (item = "香" ∨ item = "黄表纸" ∨ item = "冥币")
theorem article20Boundary : article20Rule "黄表纸" = true := by decide
example : article20Rule "黄表纸" = true := by decide
example : article20Rule "日历" = false := by decide
```

</details>

> 第二十二条　本条例自2018年1月1日起施行。
> PAGE
> — 1 —

[第 22 条 · 何时开始施行 · 查看 Lean 形式化](安庆市燃放烟花爆竹管理条例.lean#L146)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article22Rule (day : Nat) : Bool := decide (20180101 ≤ day)
theorem article22Boundary : article22Rule 20180101 = true := by decide
example : article22Rule 20180101 = true := by decide
example : article22Rule 20171231 = false := by decide
```

</details>

### [安庆市花亭湖风景名胜区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二十条　在风景区内禁止进行下列活动：
> （一）开山、采石、开矿、开荒、烧砖瓦、烧石灰、修坟立碑或者损毁园林建筑、雕塑等破坏景观、植被和地形地貌的活动；
> （二）修建储存爆炸性、易燃性、放射性、毒害性、腐蚀性物品的设施；
> （三）向水体排放、倾倒未经处理或者处理后未达标的污水；排放有毒有害气体或者倾倒其他污染物；
> （四）擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧垃圾以及其他固体废物；
> （五）在道路、水上运输易飘洒散装货物不采取密闭或者其他措施防止物料遗撒；
> （六）在景物、设施上刻划、涂污；
> （七）损毁标界、标牌、座椅、垃圾箱等公共设施；
> （八）攀折林木，损坏绿地，擅自采摘采挖野生花果、药材等；
> （九）在非指定区域吸烟、烧香燃烛；
> （十）捕猎野生动物，破坏水生植物；
> （十一）在风景区内的航道、码头附近水域游泳、垂钓；
> （十二）法律法规禁止的其他破坏风景名胜资源和公共设施的行为。

[第 20 条 · 风景区内的禁止行为，建模第一项及第三至十二项 · 查看 Lean 形式化](安庆市花亭湖风景名胜区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内的禁止行为，建模第一项及第三至十二项。根据区内地点和所列活动判断禁止，未形式化第二项 -/
inductive ScenicConduct where
  | landscapeDamage | unlawfulDischarge | unauthorizedSolidWasteDisposal
  | bulkTransport (spillPrevention : Bool)
  | defacement | publicFacilityDamage | vegetationDamageOrUnauthorizedPicking
  | smokingOrFlame (designated : Bool)
  | huntingOrAquaticPlantDamage
  | swimmingOrFishing (nearWaterwayOrWharf : Bool)
  | otherLegallyProhibitedDamage | other
def listedScenicConduct : ScenicConduct → Bool
  | .landscapeDamage | .unlawfulDischarge | .unauthorizedSolidWasteDisposal
  | .defacement | .publicFacilityDamage | .vegetationDamageOrUnauthorizedPicking
  | .huntingOrAquaticPlantDamage | .otherLegallyProhibitedDamage => true
  | .bulkTransport prevention => !prevention
  | .smokingOrFlame designated => !designated
  | .swimmingOrFishing near => near
  | .other => false
def scenicProhibition (inside : Bool) (conduct : ScenicConduct) : Bool :=
  inside && listedScenicConduct conduct
theorem unprotected_bulk_transport_prohibited :
    scenicProhibition true (.bulkTransport false) = true := rfl
example : scenicProhibition true .defacement = true := rfl
example : scenicProhibition true (.bulkTransport true) = false := rfl
example : scenicProhibition false .defacement = false := rfl
```

</details>

> 第二十二条　在风景区内从事本条例第十三条、第二十条禁止范围以外的建设活动，应当经风景区管理机构审核同意后，依照有关法律、法规的规定办理审批手续。

[第 22 条 · 风景区内未落入第十三条和第二十条禁止范围的建设 · 查看 Lean 形式化](安庆市花亭湖风景名胜区条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 风景区内未落入第十三条和第二十条禁止范围的建设。先经管理机构审核同意，再依法办理审批 -/
def constructionReviewApplies (inside construction barred13 barred20 : Bool) : Bool :=
  inside && construction && !barred13 && !barred20
def orderedConstructionApproval (consent approval : Option Nat) : Bool :=
  match consent, approval with
  | some consentOrder, some approvalOrder => decide (consentOrder < approvalOrder)
  | _, _ => false
theorem approval_must_follow_consent (consent approval : Nat) :
    orderedConstructionApproval (some consent) (some approval) = true ↔ consent < approval := by
  simp [orderedConstructionApproval]
example : orderedConstructionApproval (some 1) (some 2) = true := rfl
example : orderedConstructionApproval none (some 2) = false := rfl
example : constructionReviewApplies true true false true = false := rfl
```

</details>

### [安庆市菱湖风景区条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95)

索引公布日 2026-08-11，施行日 2026-08-15。

> 第二条　本条例适用于菱湖风景区的规划、建设、保护、利用和管理。
> 本条例所称菱湖风景区（以下简称风景区），包括菱湖景区、康熙河景观带和秦潭湖公园。
> 风景区的范围依据前款规定和风景区规划划定，并设立界标。

[第 2 条 · 第三款划界标识 · 查看 Lean 形式化](安庆市菱湖风景区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款划界标识。根据条例与规划划界，并设置界标。 -/
def article2Rule (boundariesDelineated markersInstalled : Bool) : Bool := boundariesDelineated && markersInstalled
theorem article2Boundary : article2Rule true true = true := by decide
example : article2Rule true true = true := by decide
example : article2Rule true false = false := by decide
```

</details>

> 第二十条　机动车辆不得进入风景区禁行区域，专用游览观光车辆、施工车辆以及执行紧急任务的车辆除外。
> 非机动车辆不得进入风景区设有禁行标志的景区道路，老年人、残疾人自用轮椅和婴幼儿车除外。

[第 20 条 · 第一款机动车规则 · 查看 Lean 形式化](安庆市菱湖风景区条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款机动车规则。机动车进入禁行区域时，仅列举的观光专用、施工、执行紧急任务车辆例外。 -/
def article20Rule (restricted sightseeing construction emergency : Bool) : Bool := !restricted || sightseeing || construction || emergency
theorem article20Boundary : article20Rule true false true false = true := by decide
example : article20Rule true false true false = true := by decide
example : article20Rule true false false false = false := by decide
```

</details>

> 第二十六条　对风景区超过污染物排放标准或者超过重点污染物排放总量控制指标排放污染物的，依照有关法律法规的规定追究法律责任。

[第 26 条 · 超标或超总量排放责任 · 查看 Lean 形式化](安庆市菱湖风景区条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 超标或超总量排放责任。超过排放标准或重点污染物总量控制指标即触发依法追责。 -/
def article26Rule (overStandard overTotalCap : Bool) : Bool := overStandard || overTotalCap
theorem article26Boundary : article26Rule false true = true := by decide
example : article26Rule false true = true := by decide
example : article26Rule false false = false := by decide
```

</details>

### [安庆市长江江豚保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394)

索引公布日 2020-12-11，施行日 2021-01-01。

> 第一条　为了保护濒危的长江江豚，维护长江生物多样性和生态平衡，根据《中华人民共和国野生动物保护法》《中华人民共和国水生野生动物保护实施条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 生态目的 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态目的。维护长江生物多样性与生态平衡均为明示目的。 -/
def article1Rule (biodiversity ecologicalBalance : Bool) : Bool := biodiversity && ecologicalBalance
theorem article1Boundary : article1Rule true true = true := by decide
example : article1Rule true true = true := by decide
example : article1Rule true false = false := by decide
```

</details>

> 第七条　任何组织和个人都有保护长江江豚及其栖息地的义务，有权制止和检举控告虐待、伤害、非法捕捉和利用长江江豚以及侵占、破坏长江江豚栖息地资源等违法行为。

[第 7 条 · 保护义务 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护义务。组织和个人均有保护义务，义务涵盖江豚和栖息地。 -/
def article7Rule (porpoiseProtected habitatProtected : Bool) : Bool := porpoiseProtected && habitatProtected
theorem article7Boundary : article7Rule true true = true := by decide
example : article7Rule true true = true := by decide
example : article7Rule true false = false := by decide
```

</details>

> 第十一条　除依照《中华人民共和国野生动物保护法》和有关法律法规许可的项目以及防洪、救灾、河道、航道治理等公共事务需要以外，禁止在长江安庆段下列长江江豚主要栖息地开发建设与生态修复无关的项目：
> （一）破罡闸、华阳河口和皖河口等长江江豚索饵水域；
> （二）安庆水道鹅眉洲头和北圩拐、官洲水道广成圩、湖口水道北岸等长江江豚索饵与抚育洲头和边滩水域；
> （三）长江安庆段没有通航的支汊水域。

[第 11 条 · 主要栖息地开发限制 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要栖息地开发限制。主要栖息地内无关生态修复的项目，无法定许可或公共事务需要时禁止。 -/
def article11Rule (majorHabitat unrelated permitted publicNeed : Bool) : Bool := majorHabitat && unrelated && !permitted && !publicNeed
theorem article11Boundary : article11Rule true true false false = true := by decide
example : article11Rule true true false false = true := by decide
example : article11Rule true true false true = false := by decide
```

</details>

> 第十二条　禁止任何组织和个人破坏长江江豚生息繁衍的水域、场所和生存条件。在长江安庆段内活动，应当遵守下列规定：
> （一）除执行紧急公务、军事运输、应急救助等任务外，上行船舶通过长江安庆段长江江豚主要栖息地时，不得进入航道以外水域。无法避让的船舶应当按照有关部门航行通告的规定航行，保障长江江豚有一定的自由活动空间；
> （二）设置排污口，应当依据《中华人民共和国水污染防治法》和有关法律的规定，经依法批准后方可实施；
> （三）进行水下爆破、勘探、施工作业等活动，作业单位应当事先同市渔业等行政主管部门协商，采取有效措施，防止对长江江豚资源的损害；
> （四）依法进行的建设活动应当合理安排施工时间，避开长江江豚繁育期。

[第 12 条 · 第二项排污口审批 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项排污口审批。在安庆段设置排污口须事先依法批准。 -/
def article12Rule (setsOutlet approved : Bool) : Bool := !setsOutlet || approved
theorem article12Boundary : article12Rule true true = true := by decide
example : article12Rule true true = true := by decide
example : article12Rule true false = false := by decide
```

</details>

> 第十八条　市人民政府或者市渔业行政主管部门对下列行为可以给予奖励：
> （一）对安庆长江江豚自然保护区的建设管理、科学研究、宣传教育以及拯救、保护、繁殖长江江豚取得显著成绩的；
> （二）执行保护长江江豚的相关法律、法规，成绩显著的；
> （三）发现破坏长江江豚资源的行为，能及时制止或者检举有功的；
> （四）在长江江豚保护管理工作中有其他特殊贡献的。

[第 18 条 · 第三项及时制止或有功检举 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项及时制止或有功检举。发现破坏江豚资源后及时制止或检举有功可获奖励。 -/
def article18Rule (stoppedPromptly meritoriousReport : Bool) : Bool := stoppedPromptly || meritoriousReport
theorem article18Boundary : article18Rule false true = true := by decide
example : article18Rule false true = true := by decide
example : article18Rule false false = false := by decide
```

</details>

> 第二十三条　本条例自2021年1月1日起施行。
> PAGE
> — 2 —

[第 23 条 · 何时开始施行 · 查看 Lean 形式化](安庆市长江江豚保护条例.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以年月日编码比较条文所载起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def article23Rule (day : Nat) : Bool := decide (20210101 ≤ day)
theorem article23Boundary : article23Rule 20210101 = true := by decide
example : article23Rule 20210101 = true := by decide
example : article23Rule 20201231 = false := by decide
```

</details>

### [安庆市黄梅戏保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda)

索引公布日 2021-12-24，施行日 2022-06-01。

> 第十七条　黄梅戏保护传承经费，主要用于：
> （一）黄梅戏资源的普查、挖掘、整理、研究；
> （二）黄梅戏相关资料、实物的征集和保存；
> （三）黄梅戏艺术创作生产；
> （四）黄梅戏宣传、普及和推广；
> （五）黄梅戏人才的保护和培养；
> （六）黄梅戏重大活动及对外交流；
> （七）黄梅戏演出、展示等场所、设施的建设和维护；
> （八）中小学黄梅戏教学研学活动；
> （九）黄梅戏保护传承的其他事项。

[第 17 条 · 黄梅戏保护传承经费的主要用途 · 查看 Lean 形式化](安庆市黄梅戏保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄梅戏保护传承经费的主要用途。九项用途包括场所设施和中小学教学研学，并保留其他保护传承事项 -/
inductive FundingUse where
  | resourceResearch | collectionAndPreservation | artisticProduction
  | publicityAndPromotion | talentDevelopment | majorEventsAndExchange
  | venueConstructionAndMaintenance | primarySecondaryStudy
  | otherPreservation | unrelated
def principalFundingUse : FundingUse → Bool
  | .unrelated => false
  | _ => true
theorem venue_and_school_are_principal_uses :
    principalFundingUse .venueConstructionAndMaintenance = true ∧
    principalFundingUse .primarySecondaryStudy = true := by decide
example : principalFundingUse .otherPreservation = true := rfl
example : principalFundingUse .unrelated = false := rfl
```

</details>

> 第十八条　将黄梅戏演出纳入基本公共文化服务目录，通过政府补贴等方式，繁荣戏曲演出市场，培育戏曲消费群体。

[第 18 条 · 黄梅戏演出的基本公共文化服务 · 查看 Lean 形式化](安庆市黄梅戏保护传承条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 黄梅戏演出的基本公共文化服务。纳入目录，并通过政府补贴等方式促进市场和培育消费群体 -/
def performanceService (listed subsidy otherSupport marketGoal audienceGoal : Bool) : Bool :=
  listed && (subsidy || otherSupport) && marketGoal && audienceGoal
theorem alternative_support_requires_listing :
    performanceService false false true true true = false := rfl
example : performanceService true false true true true = true := rfl
example : performanceService true true false true false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [安庆市乡村民宿促进条例](原文/安庆市乡村民宿促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f67e0ee1e36) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 分项义务](条文补录301.lean#L30) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 并列三项任务](条文补录1101.lean#L13) · [第 11 条 · 推动职责核对](条文补录2801.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [第 15 条 · 机构身份与应办事项记录](条文补录14202.lean#L10) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 17 条 · 支持职责核对](条文补录2801.lean#L26) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 20 条 · 义务](行为规范001.lean#L31) · [21](安庆市乡村民宿促进条例.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L35) · [第 23 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 法律法规转致](条文补录1001.lean#L13) · [第 27 条 · 任一情形](条文补录001.lean#L14) · [第 28 条 · 何时开始施行](条文补录001.lean#L31) |
| [安庆市优化营商环境条例](原文/安庆市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L50) · [第 3 条 · 义务](行为规范001.lean#L42) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 9 条 · 期限余量](数值规则.lean#L11) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 13 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 14 条 · 政策表述与资格](条文补录1901.lean#L55) · [第 15 条 · 办理程度核对](条文补录2501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L46) · [第 17 条 · 义务](行为规范001.lean#L50) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [20](安庆市优化营商环境条例.lean#L11) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 25 条 · 义务](行为规范001.lean#L54) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L11) · [27](安庆市优化营商环境条例.lean#L29) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 29 条 · 推进职责核对](条文补录2801.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L58) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 33 条 · 数量下限](条文补录101.lean#L13) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 35 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 37 条 · 分句条件义务](条文补录601.lean#L27) · [第 38 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 40 条 · 义务](行为规范001.lean#L62) · [第 41 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 42 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 43 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 44 条 · 法律法规转致](条文补录1001.lean#L26) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [安庆市住宅小区物业管理条例](原文/安庆市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L84) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 职责分工事项](条文补录801.lean#L26) · [第 5 条 · 清单义务适用](条文补录2001.lean#L27) · [第 6 条 · 清单义务适用](条文补录2001.lean#L41) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 8 条 · 村居委员会职责](条文补录701.lean#L40) · [第 9 条 · 清单权利适用](条文补录2001.lean#L55) · [第 10 条 · 清单义务适用](条文补录2001.lean#L69) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 13 条 · 分项禁止](条文补录301.lean#L100) · [第 14 条 · 可选行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 主体许可行为](条文补录901.lean#L12) · [第 16 条 · 分句条件义务](条文补录601.lean#L40) · [第 17 条 · 数量上限](条文补录101.lean#L24) · [第 18 条 · 日数余量](条文补录001.lean#L78) · [第 19 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L29) · [第 22 条 · 分项禁止](条文补录301.lean#L125) · [23](安庆市住宅小区物业管理条例.lean#L12) · [第 24 条 · 义务](行为规范001.lean#L69) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 26 条 · 分句条件义务](条文补录601.lean#L53) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 30 条 · 分句条件义务](条文补录601.lean#L66) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 33 条 · 法律法规转致](条文补录1001.lean#L52) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 35 条 · 罚款区间](条文补录001.lean#L93) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 何时开始施行](条文补录001.lean#L107) |
| [安庆市养犬管理条例](原文/安庆市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 清单义务适用](条文补录2001.lean#L83) · [第 7 条 · 明示途径核对](条文补录2701.lean#L25) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L12) · [9](安庆市养犬管理条例.lean#L11) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 11 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 12 条 · 义务](行为规范001.lean#L76) · [第 13 条 · 分句条件义务](条文补录601.lean#L79) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 16 条 · 立即办理](条文补录1201.lean#L26) · [第 17 条 · 立即办理](条文补录1201.lean#L39) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L62) · [第 19 条 · 组织活动](条文补录1701.lean#L25) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 21 条 · 罚款区间](数值规则.lean#L25) · [第 22 条 · 罚款区间](条文补录001.lean#L120) · [第 23 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 25 条 · 法律法规转致](条文补录1001.lean#L78) · [第 26 条 · 何时开始施行](条文补录14201.lean#L28) |
| [安庆市危险化学品安全管理条例](原文/安庆市危险化学品安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02) | 51 | [1](安庆市危险化学品安全管理条例.lean#L11) · [2](安庆市危险化学品安全管理条例.lean#L21) · [3](安庆市危险化学品安全管理条例.lean#L33) · [4](安庆市危险化学品安全管理条例.lean#L43) · [第 5 条 · 依指定依据办理](条文补录1201.lean#L52) · [6](安庆市危险化学品安全管理条例.lean#L55) · [7](安庆市危险化学品安全管理条例.lean#L78) · [第 8 条 · 职责分工事项](条文补录801.lean#L41) · [9](安庆市危险化学品安全管理条例.lean#L94) · [10](安庆市危险化学品安全管理条例.lean#L104) · [11](安庆市危险化学品安全管理条例.lean#L119) · [12](安庆市危险化学品安全管理条例.lean#L129) · [第 13 条 · 条件义务](条文补录401.lean#L41) · [14](安庆市危险化学品安全管理条例.lean#L139) · [15](安庆市危险化学品安全管理条例.lean#L150) · [第 16 条 · 分句条件义务](条文补录601.lean#L92) · [17](安庆市危险化学品安全管理条例.lean#L162) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 19 条 · 义务](行为规范001.lean#L83) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [21](安庆市危险化学品安全管理条例.lean#L175) · [22](安庆市危险化学品安全管理条例.lean#L187) · [23](安庆市危险化学品安全管理条例.lean#L197) · [第 24 条 · 义务](行为规范001.lean#L87) · [第 25 条 · 义务](行为规范001.lean#L91) · [第 26 条 · 职责分工事项](条文补录801.lean#L56) · [第 27 条 · 禁止](行为规范001.lean#L95) · [28](安庆市危险化学品安全管理条例.lean#L207) · [第 29 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 会同办理](条文补录1201.lean#L65) · [31](安庆市危险化学品安全管理条例.lean#L222) · [第 32 条 · 规定要求核对](条文补录1401.lean#L39) · [第 33 条 · 两项禁止](条文补录601.lean#L118) · [34](安庆市危险化学品安全管理条例.lean#L238) · [第 35 条 · 分句条件义务](条文补录601.lean#L131) · [36](安庆市危险化学品安全管理条例.lean#L250) · [第 37 条 · 义务](行为规范001.lean#L99) · [38](安庆市危险化学品安全管理条例.lean#L261) · [39](安庆市危险化学品安全管理条例.lean#L271) · [第 40 条 · 并列义务](条文补录401.lean#L67) · [41](安庆市危险化学品安全管理条例.lean#L281) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [43](安庆市危险化学品安全管理条例.lean#L292) · [第 44 条 · 罚款区间](数值规则.lean#L41) · [第 45 条 · 罚款区间](条文补录001.lean#L137) · [第 46 条 · 罚款区间](条文补录001.lean#L150) · [第 47 条 · 罚款区间](条文补录001.lean#L165) · [第 48 条 · 罚款区间](条文补录001.lean#L181) · [第 49 条 · 刑事责任分支](条文补录1001.lean#L104) · [50](安庆市危险化学品安全管理条例.lean#L302) · [51](安庆市危险化学品安全管理条例.lean#L317) |
| [安庆市城市管理条例](原文/安庆市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 5 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [6](安庆市城市管理条例.lean#L11) · [第 7 条 · 并列两项任务](条文补录1101.lean#L39) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 分句条件义务](条文补录601.lean#L144) · [第 11 条 · 办理程度核对](条文补录2501.lean#L39) · [第 12 条 · 分句条件禁止](条文补录601.lean#L157) · [第 13 条 · 分项义务](条文补录301.lean#L149) · [第 14 条 · 分项义务](条文补录301.lean#L168) · [第 15 条 · 并列原则核对](条文补录1401.lean#L52) · [第 16 条 · 分项义务](条文补录301.lean#L190) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 18 条 · 分项义务](条文补录301.lean#L210) · [第 19 条 · 分项义务](条文补录301.lean#L229) · [第 20 条 · 分句条件义务](条文补录601.lean#L170) · [第 21 条 · 禁止](行为规范001.lean#L106) · [第 22 条 · 分项义务](条文补录301.lean#L247) · [第 23 条 · 分项义务](条文补录301.lean#L267) · [第 24 条 · 分项义务](条文补录301.lean#L287) · [第 25 条 · 分项义务](条文补录301.lean#L311) · [第 26 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [第 27 条 · 分项义务](条文补录301.lean#L329) · [第 28 条 · 分项禁止](条文补录301.lean#L350) · [第 29 条 · 并列两项任务](条文补录1101.lean#L52) · [第 30 条 · 适用语境与履行义务](条文补录14203.lean#L11) · [第 31 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 32 条 · 主体许可行为](条文补录901.lean#L25) · [第 33 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 35 条 · 义务](行为规范001.lean#L110) · [第 36 条 · 工作日数余量](条文补录001.lean#L194) · [第 37 条 · 工作日数余量](条文补录001.lean#L207) · [第 38 条 · 及时办理](条文补录1201.lean#L78) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [第 40 条 · 条件许可行为](条文补录901.lean#L38) · [第 41 条 · 期限余量](数值规则.lean#L54) · [第 42 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 43 条 · 任一情形](条文补录001.lean#L224) · [第 44 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 45 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L241) · [第 47 条 · 罚款区间](条文补录001.lean#L254) · [第 48 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 51 条 · 罚款区间](条文补录001.lean#L268) · [第 52 条 · 罚款区间](条文补录001.lean#L281) · [第 53 条 · 罚款区间](条文补录001.lean#L295) · [第 54 条 · 罚款区间](条文补录001.lean#L308) · [第 55 条 · 罚款区间](条文补录001.lean#L321) · [第 56 条 · 罚款区间](条文补录001.lean#L335) · [第 57 条 · 罚款区间](条文补录001.lean#L348) · [第 58 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 59 条 · 何时开始施行](条文补录14201.lean#L42) |
| [安庆市天柱山风景名胜区条例](原文/安庆市天柱山风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 实际情况和需要核对](条文补录7401.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L117) · [8](安庆市天柱山风景名胜区条例.lean#L11) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 分类列举的正向归入](条文补录21201.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L183) · [第 13 条 · 义务](行为规范001.lean#L121) · [第 14 条 · 书面方式](条文补录1201.lean#L91) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 17 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 18 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 19 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 21 条 · 禁止行为](条文补录001.lean#L362) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 规划方案核对](条文补录1401.lean#L65) · [第 24 条 · 分句条件义务](条文补录601.lean#L196) · [第 25 条 · 及时办理](条文补录1201.lean#L104) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 29 条 · 义务](行为规范001.lean#L129) · [30](安庆市天柱山风景名胜区条例.lean#L29) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 32 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 33 条 · 条件义务](条文补录401.lean#L93) · [第 34 条 · 义务](行为规范001.lean#L133) · [第 35 条 · 义务](行为规范001.lean#L137) · [第 36 条 · 许可条件与依据](条文补录2101.lean#L51) · [第 37 条 · 规定要求核对](条文补录1401.lean#L78) · [第 38 条 · 罚款区间](条文补录001.lean#L386) · [第 39 条 · 罚款区间](数值规则.lean#L69) · [第 40 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 41 条 · 罚款区间](条文补录001.lean#L404) · [第 42 条 · 任一情形](条文补录001.lean#L417) · [第 43 条 · 法律法规转致](条文补录1001.lean#L117) · [第 44 条 · 何时开始施行](条文补录14201.lean#L56) |
| [安庆市文明行为促进条例](原文/安庆市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 7 条 · 结合情形核对](条文补录2701.lean#L38) · [第 8 条 · 办理程度核对](条文补录2501.lean#L65) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L144) · [第 11 条 · 清单义务适用](条文补录2001.lean#L97) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 14 条 · 两项禁止](条文补录601.lean#L222) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 20 条 · 并列义务](条文补录401.lean#L106) · [第 21 条 · 清单义务适用](条文补录2001.lean#L111) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [23](安庆市文明行为促进条例.lean#L56) · [24](安庆市文明行为促进条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L148) · [第 27 条 · 义务](行为规范001.lean#L152) · [第 28 条 · 义务](行为规范001.lean#L156) · [第 29 条 · 义务](行为规范001.lean#L160) · [第 30 条 · 义务](行为规范001.lean#L164) · [第 31 条 · 并列两项任务](条文补录1101.lean#L78) · [第 32 条 · 鼓励事项](条文补录1501.lean#L82) · [第 33 条 · 公示公开要求](条文补录2401.lean#L11) · [第 34 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 35 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 36 条 · 并列两项任务](条文补录1101.lean#L91) · [第 37 条 · 加强工作](条文补录1701.lean#L51) · [第 38 条 · 加强工作](条文补录1701.lean#L64) · [39](安庆市文明行为促进条例.lean#L29) · [第 40 条 · 任一情形](条文补录001.lean#L437) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 何时开始施行](条文补录001.lean#L454) |
| [安庆市无废城市建设条例](原文/安庆市无废城市建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d79550f0321) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 办理程度核对](条文补录2501.lean#L78) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 6 条 · 会同办理](条文补录1201.lean#L117) · [第 7 条 · 明示途径核对](条文补录2701.lean#L51) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 9 条 · 加强工作](条文补录1701.lean#L77) · [第 10 条 · 支持事项](条文补录1501.lean#L96) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 12 条 · 义务](行为规范001.lean#L171) · [第 13 条 · 义务](行为规范001.lean#L175) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 16 条 · 职责分工事项](条文补录801.lean#L86) · [第 17 条 · 普遍义务](条文补录701.lean#L105) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 19 条 · 义务](行为规范001.lean#L179) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 鼓励事项](条文补录1501.lean#L110) · [第 22 条 · 义务](行为规范001.lean#L183) · [第 23 条 · 鼓励事项](条文补录1501.lean#L124) · [第 24 条 · 普遍禁止](条文补录701.lean#L118) · [第 25 条 · 义务](行为规范001.lean#L187) · [第 26 条 · 统筹职责核对](条文补录2801.lean#L91) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 28 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [29](安庆市无废城市建设条例.lean#L11) · [第 30 条 · 会同办理](条文补录1201.lean#L130) · [第 31 条 · 层级履行核对](条文补录4701.lean#L43) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 34 条 · 法律法规转致](条文补录1001.lean#L143) · [35](安庆市无废城市建设条例.lean#L24) · [第 36 条 · 何时开始施行](条文补录001.lean#L467) |
| [安庆市机动车船和非道路移动机械排气污染防治条例](原文/安庆市机动车船和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L411) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 7 条 · 标准规范核对](条文补录1401.lean#L91) · [第 8 条 · 并列两项任务](条文补录1101.lean#L104) · [第 9 条 · 层级权限核对](条文补录4701.lean#L73) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 义务](行为规范001.lean#L198) · [第 12 条 · 义务与禁止](条文补录601.lean#L235) · [第 13 条 · 并列义务](条文补录401.lean#L132) · [第 14 条 · 分项义务](条文补录301.lean#L427) · [第 15 条 · 义务](行为规范001.lean#L202) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 17 条 · 义务](行为规范001.lean#L206) · [第 18 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 20 条 · 并列禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 并列行为核对](条文补录2301.lean#L26) · [第 22 条 · 并列两项任务](条文补录1101.lean#L117) · [第 23 条 · 责令事项核对](条文补录2601.lean#L26) · [第 24 条 · 罚款区间](条文补录001.lean#L480) · [第 25 条 · 罚款区间](条文补录001.lean#L496) · [第 26 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 27 条 · 罚款区间](条文补录001.lean#L509) · [第 28 条 · 法律行政法规转致](条文补录1001.lean#L156) · [29](安庆市机动车船和非道路移动机械排气污染防治条例.lean#L11) · [30](施行日期.lean#L1) |
| [安庆市燃放烟花爆竹管理条例](原文/安庆市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce1e0d147df) | 22 | [1](安庆市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L445) · [3](安庆市燃放烟花爆竹管理条例.lean#L21) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 指定主体作出决定的核对](条文补录13901.lean#L27) · [7](安庆市燃放烟花爆竹管理条例.lean#L31) · [8](安庆市燃放烟花爆竹管理条例.lean#L52) · [9](安庆市燃放烟花爆竹管理条例.lean#L63) · [10](安庆市燃放烟花爆竹管理条例.lean#L78) · [11](安庆市燃放烟花爆竹管理条例.lean#L89) · [12](安庆市燃放烟花爆竹管理条例.lean#L100) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 罚款区间](条文补录001.lean#L524) · [第 15 条 · 罚款区间](数值规则.lean#L82) · [第 16 条 · 罚款区间](条文补录001.lean#L537) · [第 17 条 · 罚款区间](条文补录001.lean#L551) · [18](安庆市燃放烟花爆竹管理条例.lean#L111) · [19](安庆市燃放烟花爆竹管理条例.lean#L126) · [20](安庆市燃放烟花爆竹管理条例.lean#L136) · [第 21 条 · 法律法规转致](条文补录1001.lean#L169) · [22](安庆市燃放烟花爆竹管理条例.lean#L146) |
| [安庆市花亭湖风景名胜区条例](原文/安庆市花亭湖风景名胜区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 义务](行为规范001.lean#L213) · [第 8 条 · 同一记录可选事项核对](条文补录6701.lean#L43) · [第 9 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 分句条件义务](条文补录601.lean#L248) · [第 12 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 13 条 · 分句条件义务](条文补录601.lean#L261) · [第 14 条 · 义务](行为规范001.lean#L217) · [第 15 条 · 协调关系核对](条文补录2701.lean#L64) · [第 16 条 · 规定要求核对](条文补录1401.lean#L104) · [第 17 条 · 义务](行为规范001.lean#L221) · [第 18 条 · 义务](行为规范001.lean#L225) · [第 19 条 · 及时办理](条文补录1201.lean#L156) · [20](安庆市花亭湖风景名胜区条例.lean#L11) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [22](安庆市花亭湖风景名胜区条例.lean#L52) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 24 条 · 义务](行为规范001.lean#L229) · [第 25 条 · 义务](行为规范001.lean#L233) · [第 26 条 · 义务](行为规范001.lean#L237) · [第 27 条 · 义务](行为规范001.lean#L241) · [第 28 条 · 制定编制主体](条文补录2201.lean#L25) · [第 29 条 · 义务](行为规范001.lean#L245) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 31 条 · 义务](行为规范001.lean#L249) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 33 条 · 禁止行为](条文补录001.lean#L564) · [第 34 条 · 办理管理主体](条文补录2201.lean#L38) · [第 35 条 · 规定要求核对](条文补录1401.lean#L117) · [第 36 条 · 罚款区间](条文补录001.lean#L580) · [第 37 条 · 罚款区间](数值规则.lean#L95) · [第 38 条 · 罚款区间](条文补录001.lean#L600) · [第 39 条 · 罚款区间](条文补录001.lean#L613) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 日数余量](条文补录001.lean#L626) · [第 42 条 · 法律法规转致](条文补录1001.lean#L182) · [第 43 条 · 何时开始施行](条文补录14401.lean#L14) |
| [安庆市菱湖风景区条例](原文/安庆市菱湖风景区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a56da7a5c95) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [2](安庆市菱湖风景区条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 7 条 · 条件义务](条文补录401.lean#L158) · [第 8 条 · 义务](行为规范001.lean#L256) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 11 条 · 义务](行为规范001.lean#L260) · [第 12 条 · 禁止行为](条文补录001.lean#L639) · [第 13 条 · 批准或同意等前提](条文补录501.lean#L28) · [第 14 条 · 协调关系核对](条文补录2701.lean#L77) · [第 15 条 · 规定要求核对](条文补录1401.lean#L130) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 17 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 18 条 · 义务](行为规范001.lean#L264) · [第 19 条 · 义务](行为规范001.lean#L268) · [20](安庆市菱湖风景区条例.lean#L23) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 22 条 · 并列时效核对](条文补录2301.lean#L40) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L104) · [第 24 条 · 义务](行为规范001.lean#L272) · [第 25 条 · 义务](行为规范001.lean#L276) · [26](安庆市菱湖风景区条例.lean#L34) · [第 27 条 · 罚款区间](数值规则.lean#L108) · [第 28 条 · 罚款区间](条文补录001.lean#L661) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 31 条 · 法律法规转致](条文补录1001.lean#L208) · [第 32 条 · 何时开始施行](条文补录14201.lean#L70) |
| [安庆市长江江豚保护条例](原文/安庆市长江江豚保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cc65f77e5394) | 23 | [1](安庆市长江江豚保护条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L461) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 4 条 · 义务](行为规范001.lean#L283) · [第 5 条 · 职责分工事项](条文补录801.lean#L161) · [第 6 条 · 鼓励事项](条文补录1501.lean#L152) · [7](安庆市长江江豚保护条例.lean#L21) · [第 8 条 · 义务](行为规范001.lean#L287) · [第 9 条 · 清单义务适用](条文补录2001.lean#L125) · [第 10 条 · 义务](行为规范001.lean#L291) · [11](安庆市长江江豚保护条例.lean#L31) · [12](安庆市长江江豚保护条例.lean#L44) · [第 13 条 · 条件义务](条文补录401.lean#L171) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 15 条 · 条件义务](条文补录401.lean#L184) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [18](安庆市长江江豚保护条例.lean#L58) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 20 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 21 条 · 任一情形](条文补录001.lean#L675) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [23](安庆市长江江豚保护条例.lean#L72) |
| [安庆市黄梅戏保护传承条例](原文/安庆市黄梅戏保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L477) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L16) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 12 条 · 支持事项](条文补录1501.lean#L166) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 义务](行为规范001.lean#L20) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [17](安庆市黄梅戏保护传承条例.lean#L11) · [18](安庆市黄梅戏保护传承条例.lean#L39) · [第 19 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 20 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L24) · [第 22 条 · 何时开始施行](条文补录14401.lean#L28) |
| [安庆市传统村落保护条例](原文/安庆市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L66) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 层级职责核对](条文补录4701.lean#L13) · [第 5 条 · 清单职责适用](条文补录2001.lean#L13) · [第 6 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L12) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 9 条 · 会同办理](条文补录1201.lean#L13) · [第 10 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 禁止行为](条文补录001.lean#L44) · [第 14 条 · 规划方案核对](条文补录1401.lean#L13) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 16 条 · 触发事实下的可选路径记录](条文补录12301.lean#L13) · [第 17 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 18 条 · 并列义务](条文补录401.lean#L28) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 27 条 · 法律法规转致](条文补录1001.lean#L39) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 29 条 · 何时开始施行](条文补录001.lean#L65) |
| [安庆市实施林长制条例](原文/安庆市实施林长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4113b51b15a5) | 待核 | [原文第 45 行](原文/安庆市实施林长制条例.md?plain=1#L45) · [节选 · 适用范围](条文节选.lean#L8) |

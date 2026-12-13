# 黄冈市地方性法规

[返回湖北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 532 / 532 个可计条号，其中 519 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [黄冈市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562)

索引公布日 2025-10-17，施行日 2025-10-17。

> 第四十三条　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，经主任会议同意，可以暂不付表决，交法制委员会和有关专门委员会进一步审议，并根据审议情况，由主任会议决定是否提请常务委员会会议继续审议。

[第 43 条 · 三审后经主任会议同意暂不付表决 · 查看 Lean 形式化](黄冈市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 三审后经主任会议同意暂不付表决。第三次审议后仍有重大问题需要进一步研究，且获主任会议同意，可以暂缓表决并交法制委员会和有关专门委员会进一步审议。 -/
def postThirdReviewDeferralAuthorized
    (thirdReviewCompleted significantIssueNeedsStudy directorsConsent : Bool) : Bool :=
  thirdReviewCompleted && significantIssueNeedsStudy && directorsConsent

theorem consentRequiredToDefer (thirdReviewCompleted significantIssueNeedsStudy : Bool) :
    postThirdReviewDeferralAuthorized thirdReviewCompleted significantIssueNeedsStudy false = false := by
  simp [postThirdReviewDeferralAuthorized]

example : postThirdReviewDeferralAuthorized true true true = true := by decide
example : postThirdReviewDeferralAuthorized true false true = false := by decide
```

</details>

> 第五十六条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序就同一事项重新提出议案，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 56 条 · 未获通过法规案就同一事项重新提出 · 查看 Lean 形式化](黄冈市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过法规案就同一事项重新提出。全体会议表决未获通过，提案人认为必须制定且依条例程序就同一事项提出时，可以重新提出。原案未获市人民代表大会通过的，须提请市人民代表大会审议决定。 -/
inductive VotingBody where
  | cityAssembly | standingCommittee
  deriving DecidableEq

def reintroductionAuthorized
    (failedPlenaryVote proposerDeemsNecessary followsProcedure sameMatter : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsProcedure && sameMatter

def assemblyReviewRequired (rejectionBody : VotingBody) (authorized : Bool) : Bool :=
  decide (rejectionBody = .cityAssembly) && authorized

theorem assemblyRejectionRequiresAssemblyReview :
    assemblyReviewRequired .cityAssembly (reintroductionAuthorized true true true true) = true := rfl

example : assemblyReviewRequired .cityAssembly true = true := by decide
example : assemblyReviewRequired .standingCommittee true = false := by decide
example : reintroductionAuthorized true true true false = false := by decide
```

</details>

### [黄冈市住宅小区物业服务和管理条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e)

索引公布日 2024-05-06，施行日 2024-07-01。

> 第三条　住宅小区物业服务和管理活动应当坚持党建引领，按照政府监管、属地管理、业主自治、协商共建相结合的工作原则，推动物业服务和管理专业化、社会化、市场化、法治化。

[第 3 条 · 物业管理的四项工作原则 · 查看 Lean 形式化](黄冈市住宅小区物业服务和管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业管理的四项工作原则。政府监管、属地管理、业主自治和协商共建应相结合。 -/
def combinesPropertyPrinciples (oversight territorial ownerAutonomy consultation : Bool) : Bool :=
  oversight && territorial && ownerAutonomy && consultation

theorem combinesPropertyPrinciplesRule : combinesPropertyPrinciples true true true true = true := by decide

example : combinesPropertyPrinciples true true true true = true := by decide
example : combinesPropertyPrinciples true true true false = false := by decide
```

</details>

> 第四十条　物业保修期满后，发生下列危及房屋安全和人身财产安全等紧急情况时，物业服务人、业主委员会或者相关业主应当先行采取应急措施，并向住房和城乡建设主管部门提出使用住宅专项维修资金的申请，住房和城乡建设主管部门应当即时核准并拨付住宅专项维修资金：
> （一）屋面、外墙渗漏的；
> （二）电梯故障的；
> （三）消防设施故障的；
> （四）公共护栏（围）破损严重的；
> （五）楼体外立面有脱落危险的；
> （六）共用排水设施因坍塌、堵塞、爆裂等造成功能障碍的；
> （七）危及房屋安全和人身财产安全的其他情形。
> 发生前款情况后，未采取应急措施的，街道办事处、乡镇人民政府应当会同县（市、区）住房和城乡建设主管部门立即组织代修，维修费用从相关业主住宅专项维修资金分户账中列支；涉及已售公有住房的，还应当从公有住房住宅专项维修资金中列支。

[第 40 条 · 屋面或外墙渗漏时的资金申请 · 查看 Lean 形式化](黄冈市住宅小区物业服务和管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 屋面或外墙渗漏时的资金申请。保修期满发生该款所列渗漏紧急情形时，物业服务人、业主委员会或相关业主应申请使用住宅专项维修资金。 -/
def mustApplyForLeakRepairFunds (expired qualifyingLeak responsibleApplicant : Bool) : Bool :=
  expired && qualifyingLeak && responsibleApplicant

theorem mustApplyForLeakRepairFundsRule : mustApplyForLeakRepairFunds true true true = true := by decide

example : mustApplyForLeakRepairFunds true true true = true := by decide
example : mustApplyForLeakRepairFunds false true true = false := by decide
```

</details>

### [黄冈市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557)

索引公布日 2023-12-14，施行日 2024-03-01。

> 第十四条　养犬登记证有效期限为一年。养犬人应当在养犬登记证有效期届满前三十日内，向公安机关申请办理延续登记，未办理的，注销养犬登记证。

[第 14 条 · 养犬登记延续申请 · 查看 Lean 形式化](黄冈市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬登记延续申请。以尚未届满且距届满一至三十日表示届满前的申请窗口。 -/
def Art14Window (daysBeforeExpiry : Nat) : Prop :=
  1 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 30

theorem renewal_outside_thirty_days (days : Nat) (early : 31 ≤ days) :
    ¬ Art14Window days := by
  unfold Art14Window
  omega

example : Art14Window 30 := by unfold Art14Window; decide
example : ¬ Art14Window 0 := by unfold Art14Window; decide
```

</details>

> 第二十条　一般管理区内提倡拴养犬只，因狂犬病免疫接种、诊疗等原因确需携犬外出的，为犬只束犬链（绳）、戴嘴套或者将其装入犬袋（笼）。

[第 20 条 · 一般管理区的拴养倡导和携犬外出防护义务的适用条件，节选建模 · 查看 Lean 形式化](黄冈市养犬管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一般管理区的拴养倡导和携犬外出防护义务的适用条件，节选建模。一般管理区内适用拴养倡导。防护义务以处在一般管理区并因相关原因确需携犬外出为条件。 -/
inductive DogManagementArea where
  | general
  | other

inductive DogOutingReason where
  | rabiesImmunization
  | veterinaryCare
  | comparableReason
  | unrelatedReason

def tetheringEncouraged : DogManagementArea → Bool
  | .general => true
  | .other => false

def qualifyingDogOutingReason : DogOutingReason → Bool
  | .rabiesImmunization | .veterinaryCare | .comparableReason => true
  | .unrelatedReason => false

def outingPrecautionsApply
    (area : DogManagementArea) (reason : DogOutingReason) (necessary : Bool) : Bool :=
  tetheringEncouraged area && qualifyingDogOutingReason reason && necessary

theorem necessary_diagnosis_outing_triggers_precautions :
    outingPrecautionsApply .general .veterinaryCare true = true := rfl

example : tetheringEncouraged .general = true := rfl
example : tetheringEncouraged .other = false := rfl
example : outingPrecautionsApply .general .rabiesImmunization true = true := rfl
example : outingPrecautionsApply .general .veterinaryCare false = false := rfl
example : outingPrecautionsApply .general .unrelatedReason true = false := rfl
example : outingPrecautionsApply .other .veterinaryCare true = false := rfl
```

</details>

> 第二十七条　重点管理区内，养犬人因违反本条例规定，在两年内累计受到行政处罚三次以上或者具有违法饲养禁养犬只并伤害他人情形的，三年内不予办理养犬登记。

[第 27 条 · 重点管理区的养犬登记限制 · 查看 Lean 形式化](黄冈市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区的养犬登记限制。三年内，重点管理区内两年累计因违反条例受罚至少三次，或违法饲养禁养犬只并伤害他人，触发登记限制。 -/
def Art27Bar (keyArea withinThreeYears : Bool) (penaltiesInTwoYears : Nat)
    (unlawfulProhibitedDog injuredOther : Bool) : Bool :=
  keyArea && withinThreeYears &&
    (decide (3 ≤ penaltiesInTwoYears) || (unlawfulProhibitedDog && injuredOther))

theorem two_penalties_without_injury (keyArea withinThreeYears unlawfulDog : Bool) :
    Art27Bar keyArea withinThreeYears 2 unlawfulDog false = false := by
  cases keyArea <;> cases withinThreeYears <;> cases unlawfulDog <;> decide

example : Art27Bar true true 3 false false = true := by decide
example : Art27Bar true true 0 true true = true := by decide
example : Art27Bar false true 3 true true = false := by decide
```

</details>

### [黄冈市养老服务促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711)

索引公布日 2025-06-18，施行日 2025-06-18。

> 第十二条　养老服务设施应当按照公共配套设施和老年人设施的建设标准、设计规范进行建设，符合环境保护、无障碍设施、消防安全、食品安全、卫生防疫、紧急救援等要求。

[第 12 条 · 养老服务设施的建设标准和设计规范 · 查看 Lean 形式化](黄冈市养老服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养老服务设施的建设标准和设计规范。建设养老服务设施须遵守公共配套设施及老年人设施两类建设标准和设计规范。 -/
def facilityConstructionStandardsMet
    (publicConstruction publicDesign elderConstruction elderDesign : Bool) : Bool :=
  publicConstruction && publicDesign && elderConstruction && elderDesign

theorem elderFacilityDesignRequired (publicConstruction publicDesign elderConstruction : Bool) :
    facilityConstructionStandardsMet publicConstruction publicDesign elderConstruction false = false := by
  simp [facilityConstructionStandardsMet]

example : facilityConstructionStandardsMet true true true true = true := by decide
example : facilityConstructionStandardsMet true true true false = false := by decide
```

</details>

### [黄冈市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29)

索引公布日 2025-12-12，施行日 2026-03-12。

> 第三条　本条例所称古树，是指树龄在一百年以上的树木，不包括人工培育、以生产木材为主要目的的商品林中的树木；所称名木，是指具有重要历史、文化、科学、景观价值或者具有重要纪念意义的树木；所称古树群，是指在一定区域范围内集中生长形成的古树群体。

[第 3 条 · 古树的定义 · 查看 Lean 形式化](黄冈市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古树的定义。树龄达到一百年，但排除人工培育、以生产木材为主要目的的商品林中的树木。 -/
def Art3AncientTree (age : Nat) (inCultivatedTimberCommercialForest : Bool) : Prop :=
  100 ≤ age ∧ inCultivatedTimberCommercialForest = false

theorem timber_plantation_excluded (age : Nat) : ¬ Art3AncientTree age true := by
  intro eligible
  cases eligible.2

example : Art3AncientTree 100 false := by unfold Art3AncientTree; decide
example : ¬ Art3AncientTree 99 false := by unfold Art3AncientTree; decide
```

</details>

> 第十六条　县（市、区）古树名木主管部门可以通过购买服务的方式，聘请有资质的古树名木养护单位或者专家提供专业化的指导和培训，提高养护责任人的科学养护能力。
> 古树名木主管部门应当根据古树名木的保护等级、分布地域、长势情况等确定巡查周期，定期开展巡查；对古树名木每年至少组织一次检查。发现有病虫害或者其他生长异常情况时，应当及时抢救、治理或者复壮。

[第 16 条 · 主管部门年度检查频次 · 查看 Lean 形式化](黄冈市古树名木保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门年度检查频次。每年应至少组织一次古树名木检查。 -/
def Art16AnnualMinimum (inspections : Nat) : Prop :=
  1 ≤ inspections

theorem additional_inspection_preserves_minimum (inspections : Nat)
    (minimum : Art16AnnualMinimum inspections) : Art16AnnualMinimum (inspections + 1) := by
  unfold Art16AnnualMinimum at *
  omega

example : Art16AnnualMinimum 1 := by unfold Art16AnnualMinimum; decide
example : ¬ Art16AnnualMinimum 0 := by unfold Art16AnnualMinimum; decide
```

</details>

> 第三十一条　本条例自2026年3月12日起施行。

[第 31 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260312 day

theorem boundary : ¬ started 20260311 ∧ started 20260312 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [黄冈市城市公共交通条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6)

索引公布日 2025-06-18，施行日 2025-06-18。

> 第十九条　城市公共交通企业应当配备具备下列条件的公共汽车：
> （一）符合国家规定的公共汽车技术标准和安全、环境保护要求；
> （二）经公安部门机动车登记并确认使用性质为城市公共交通客运；
> （三）性能良好、设施完好；
> （四）法律法规规定的其他条件。

[第 19 条 · 城市公共交通公共汽车的配备条件 · 查看 Lean 形式化](黄冈市城市公共交通条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共交通公共汽车的配备条件。抽象核对标准、安全环保要求、登记和使用性质、性能设施及其他法定条件。 -/
def Art19Eligible (standards safetyEnvironment registered classified
    performance facilities otherConditions : Bool) : Prop :=
  standards = true ∧ safetyEnvironment = true ∧ registered = true ∧
    classified = true ∧ performance = true ∧ facilities = true ∧ otherConditions = true

theorem registered_bus_requires_service_classification
    (standards safetyEnvironment performance facilities otherConditions : Bool) :
    ¬ Art19Eligible standards safetyEnvironment true false performance facilities otherConditions := by
  intro eligible
  cases eligible.2.2.2.1

example : Art19Eligible true true true true true true true := by unfold Art19Eligible; decide
example : ¬ Art19Eligible true true true true true false true := by unfold Art19Eligible; decide
```

</details>

> 第四十一条　城市公共交通依法实行政府定价或者政府指导价，并建立动态调整机制。
> 市、县（市）人民政府对城市公共交通企业执行的低于运营成本的低票价及承担老年人、残疾人、现役军人、消防救援人员、学生等减免票和完成政府指令的应急任务等形成的政策性亏损，应当给予全额补偿；因技术改造、节能减排、经营冷僻线路等原因增加的成本，应当给予合理补贴。

[第 41 条 · 城市公共交通政策性亏损的全额补偿 · 查看 Lean 形式化](黄冈市城市公共交通条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市公共交通政策性亏损的全额补偿。对形成政策性亏损的低于运营成本票价、规定的减免票或政府指令应急任务，适用全额补偿。 -/
def Art41FullCompensation (policyLoss belowCostFare statutoryConcessions
    orderedEmergency : Bool) : Bool :=
  policyLoss && (belowCostFare || statutoryConcessions || orderedEmergency)

theorem ordered_emergency_loss_qualifies :
    Art41FullCompensation true false false true = true := by decide

example : Art41FullCompensation true false true false = true := by decide
example : Art41FullCompensation false true true true = false := by decide
```

</details>

### [黄冈市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a)

索引公布日 2020-12-16，施行日 2021-03-01。

> 第三十一条　物流配送企业、互联网外卖企业应当建立企业交通安全管理制度，落实道路交通安全防范责任制度，与从业人员签订文明交通承诺书，促进本企业相关人员遵守交通秩序，文明出行。

[第 31 条 · 物流配送、互联网外卖企业 · 查看 Lean 形式化](黄冈市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物流配送、互联网外卖企业。以企业类别为前提，检查交通安全管理制度、防范责任制度和承诺书三项要求。 -/
def Art31Required (logistics takeout : Bool) : Bool :=
  logistics || takeout

def Art31Measures (management prevention commitments : Bool) : Bool :=
  management && prevention && commitments

theorem delivery_missing_commitments (management prevention : Bool) :
    Art31Required true false = true ∧ Art31Measures management prevention false = false := by
  cases management <;> cases prevention <;> decide

example : Art31Required false true && Art31Measures true true true = true := by decide
example : Art31Required true false && Art31Measures true false true = false := by decide
```

</details>

> 第三十五条　市和县（市、区）人民政府应当通过设立举报电话、电子邮箱、微信公众号和网站等方式建立不文明行为举报机制，对举报的有关事项应当及时依法处理，将处理结果告知举报人，并对举报人身份信息予以保密。

[第 35 条 · 市和县（市、区）人民政府的举报机制 · 查看 Lean 形式化](黄冈市文明行为促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市和县（市、区）人民政府的举报机制。以机制建立、及时依法处理、告知结果、身份保密为四项条件。 -/
def Art35Measures (mechanism timelyLawful notified confidential : Bool) : Bool :=
  mechanism && timelyLawful && notified && confidential

theorem reporting_requires_confidentiality (mechanism : Bool) :
    Art35Measures mechanism true true false = false := by
  cases mechanism <;> decide

example : Art35Measures true true true true = true := by decide
example : Art35Measures true true false true = false := by decide
```

</details>

### [黄冈市既有住宅加装电梯条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0)

索引公布日 2025-04-07，施行日 2025-07-01。

> 第七条　既有住宅加装电梯以住宅单元为单位，一户申请即可启动所在住宅单元加装电梯的意愿征询工作。

[第 7 条 · 一户申请启动本单元意愿征询 · 查看 Lean 形式化](黄冈市既有住宅加装电梯条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一户申请启动本单元意愿征询。同一住宅单元中有一户提出申请，即可启动该单元的意愿征询。 -/
def consultationAuthorized (applicantUnit targetUnit applications : Nat) : Bool :=
  (applicantUnit == targetUnit) && decide (1 ≤ applications)

theorem oneApplicationSuffices (unit : Nat) : consultationAuthorized unit unit 1 = true := by
  simp [consultationAuthorized]

example : consultationAuthorized 2 2 1 = true := by decide
example : consultationAuthorized 2 3 1 = false := by decide
example : consultationAuthorized 2 2 0 = false := by decide
```

</details>

> 第二十二条　既有住宅加装电梯后，电梯由加装人共有，加装人对电梯享有共同管理的权利，依法共同承担相应义务。

[第 22 条 · 加装人的电梯共有、共同管理和相应义务 · 查看 Lean 形式化](黄冈市既有住宅加装电梯条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 加装人的电梯共有、共同管理和相应义务。加装完成后，由加装人共有电梯并行使共同管理权，依法承担相应义务。 -/
inductive ElevatorEffect where
  | sharedOwnership | jointManagement | jointDuties

def elevatorEffectApplies (installationComplete isInstaller : Bool) (_effect : ElevatorEffect) : Bool :=
  installationComplete && isInstaller

theorem installersShareRightsAndDuties (effect : ElevatorEffect) :
    elevatorEffectApplies true true effect = true := rfl

example : elevatorEffectApplies true true .jointManagement = true := by decide
example : elevatorEffectApplies true false .jointDuties = false := by decide
```

</details>

### [黄冈市白莲河库区水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二条　本条例所称白莲河库区是指东经115°26'5"～115°39'52"，北纬30°33'44"～30°44'34"之间，涉库的县79个行政村所涵括的范围，面积约286.7平方公里。

[第 2 条 · 库区的经纬度与涉库村范围 · 查看 Lean 形式化](黄冈市白莲河库区水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 库区的经纬度与涉库村范围。使用角秒表示经纬度，并要求处在涉库行政村涵括的范围。 -/
def inReservoirArea (longitude latitude : Nat) (covered : Bool) : Bool :=
  decide (415565 ≤ longitude ∧ longitude ≤ 416392 ∧ 110024 ≤ latitude ∧ latitude ≤ 110674) && covered

theorem inReservoirAreaRule : inReservoirArea 416392 110674 true = true := by decide

example : inReservoirArea 416392 110674 true = true := by decide
example : inReservoirArea 416393 110674 true = false := by decide
```

</details>

> 第十七条　白莲河库区饮用水水源保护区的保护与管理遵循国家、省有关法律法规的有关规定。

[第 17 条 · 饮用水水源保护区的保护管理 · 查看 Lean 形式化](黄冈市白莲河库区水环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区的保护管理。保护区保护和管理同时遵循国家和省的有关法律法规。 -/
def followsProtectionRules (national provincial : Bool) : Bool :=
  national && provincial

theorem followsProtectionRulesRule : followsProtectionRules true true = true := by decide

example : followsProtectionRules true true = true := by decide
example : followsProtectionRules true false = false := by decide
```

</details>

> 第十九条　禁止在白莲河库区范围内从事下列活动：
> （一）违反生态环境准入清单的规定进行生产建设；
> （二）擅自开垦林地，破坏水源涵养林、水土保持林；
> （三）生产、销售和使用国家明令禁止或者淘汰的农药；
> （四）建设规模化畜禽养殖场和屠宰场（厂）；
> （五）在入库河道滩地和岸坡堆放、贮存、掩埋固体废物和其他污染物；
> （六）擅自采砂、采石、采矿；
> （七）运输剧毒化学品和国家规定禁止通过内河运输的其他危险化学品；
> （八）法律法规禁止的其他行为。

[第 19 条 · 违反准入清单进行生产建设 · 查看 Lean 形式化](黄冈市白莲河库区水环境保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反准入清单进行生产建设。在库区内违反准入清单进行生产建设属于禁止情形。 -/
def prohibitedListViolation (inArea productionOrConstruction violatesList : Bool) : Bool :=
  inArea && productionOrConstruction && violatesList

theorem prohibitedListViolationRule : prohibitedListViolation true true true = true := by decide

example : prohibitedListViolation true true true = true := by decide
example : prohibitedListViolation true true false = false := by decide
```

</details>

> 第二十条　禁止在水域及岸线范围内从事下列活动：
> （一）网箱养殖、围网（堰）养殖、投饵养殖、投肥（粪、药）养殖；
> （二）毒鱼、炸鱼、电鱼以及使用其他禁用的渔具进行捕鱼；
> （三）围填水库、排干湿地、截断湿地水源；
> （四）损毁水库保护标识；
> （五）不符合环境保护标准的船舶航行、停靠、作业，向水体排放船舶垃圾、残油、废油；
> （六）非法设置水上浮动设施；
> （七）建造坟墓；
> （八）在水库消落区使用农药、化肥；
> （九）清洗装贮过油类、有毒污染物的车辆和物品；
> （十）向水体排放污染物、倾倒固体废物、丢弃动物尸体；
> （十一）法律法规禁止的其他行为。

[第 20 条 · 水库保护标识 · 查看 Lean 形式化](黄冈市白莲河库区水环境保护条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水库保护标识。在水域及岸线范围内损毁水库保护标识属于禁止情形。 -/
def prohibitedMarkerDamage (inWatersOrShoreline damage : Bool) : Bool :=
  inWatersOrShoreline && damage

theorem prohibitedMarkerDamageRule : prohibitedMarkerDamage true true = true := by decide

example : prohibitedMarkerDamage true true = true := by decide
example : prohibitedMarkerDamage false true = false := by decide
```

</details>

### [黄冈市违法建设治理条例](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958)

索引公布日 2018-02-01，施行日 2018-04-01。

> 第三条　本条例所称违法建设，是指违反城乡规划有关法律法规规定的下列情形：
> （一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的;
> （二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的;
> （三）未经批准进行临时建设或者未按照批准内容进行临时建设的;
> （四）临时建(构)筑物超过批准期限不拆除的;
> （五）其他违反城乡规划管理规定的。
> 建(构)筑物违反城乡规划的事实持续存在的，属于违法建设的继续状态。

[第 3 条 · 建设工程规划许可证 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设工程规划许可证。建设违反城乡规划规定且缺少建设工程规划许可证或未遵守许可证规定的，属于第一项违法建设。 -/
def unlawfulProjectPermitCase (violatesPlanning hasPermit followsPermit : Bool) : Bool :=
  violatesPlanning && (!hasPermit || !followsPermit)

theorem unlawfulProjectPermitCaseRule : unlawfulProjectPermitCase true true false = true := by decide

example : unlawfulProjectPermitCase true true false = true := by decide
example : unlawfulProjectPermitCase true true true = false := by decide
```

</details>

> 第四条　治理违法建设实行属地管理、源头管控、分级负责、及时查处、部门联动的原则。

[第 4 条 · 治理违法建设原则 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理违法建设原则。治理遵循属地管理、源头管控、分级负责、及时查处及部门联动五项原则。 -/
def combinesGovernancePrinciples (territorial sourceControl graded timely coordinated : Bool) : Bool :=
  territorial && sourceControl && graded && timely && coordinated

theorem combinesGovernancePrinciplesRule : combinesGovernancePrinciples true true true true true = true := by decide

example : combinesGovernancePrinciples true true true true true = true := by decide
example : combinesGovernancePrinciples true true true true false = false := by decide
```

</details>

> 第十二条　市、县(市、区)人民政府有关部门按照下列分工，履行违法建设治理工作职责：
> （一）城乡规划部门对符合条件的建设工程规划许可申请，应当及时予以许可，并加强对城乡规划实施情况的监督检查，严格建设工程验线和规划核实，对违法建设工程，不得通过规划核实;
> （二）住房和城乡建设部门对未依法取得建设工程规划许可证的建设工程，不得核发建设工程施工许可证;对违法建设工程，不得通过综合竣工验收备案;
> （三）房地产管理部门对出租房屋严格登记备案审查，发现违法的建(构)筑物出租的，及时移交查处机关;
> （四）不动产登记机构对经查处机关依法认定属违法建设的不动产，不得办理登记、变更、转移、抵押手续;
> （五）公安机关负责查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为;
> （六）其他有关部门按照各自职责做好违法建设治理相关工作。

[第 12 条 · 施工许可证核发限制 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施工许可证核发限制。住建部门对未依法取得建设工程规划许可证的工程不得核发施工许可证。 -/
def mustWithholdConstructionPermit (projectUnderReview lawfulPlanningPermit : Bool) : Bool :=
  projectUnderReview && !lawfulPlanningPermit

theorem mustWithholdConstructionPermitRule : mustWithholdConstructionPermit true false = true := by decide

example : mustWithholdConstructionPermit true false = true := by decide
example : mustWithholdConstructionPermit true true = false := by decide
```

</details>

> 第十三条　下列组织和单位应当履行相应义务：
> （一）村(居)民委员会、业主委员会在本区域内发现违法建设的，应当予以劝阻并及时报告查处机关;
> （二）物业服务企业应当在其物业管理区域内巡查，发现违法建设的，及时制止并向查处机关报告，协助查处工作；
> （三）建设项目施工单位及个人不得承接违法建设项目施工。

[第 13 条 · 委员会发现违法建设的报告义务 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会发现违法建设的报告义务。村居委会或业主委员会在本区域发现违法建设应及时报告查处机关。 -/
def committeeMustReport (qualifyingCommittee ownArea discoversIllegalConstruction : Bool) : Bool :=
  qualifyingCommittee && ownArea && discoversIllegalConstruction

theorem committeeMustReportRule : committeeMustReport true true true = true := by decide

example : committeeMustReport true true true = true := by decide
example : committeeMustReport true false true = false := by decide
```

</details>

> 第十九条　查处机关查处正在建设的违法建设的，应当书面责令当事人停止建设或者限期改正，当事人拒不停止建设的或者逾期不改正的，由市、县（市、区）、乡（镇）人民政府组织有关部门依法采取查封施工现场、强制拆除等措施。

[第 19 条 · 责令停止建设或限期改正的形式 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责令停止建设或限期改正的形式。查处机关查处正在建设的违法建设时，应书面责令停止建设或限期改正。 -/
def mustIssueWrittenOrder (authorityHandling illegalConstruction ongoing : Bool) : Bool :=
  authorityHandling && illegalConstruction && ongoing

theorem mustIssueWrittenOrderRule : mustIssueWrittenOrder true true true = true := by decide

example : mustIssueWrittenOrder true true true = true := by decide
example : mustIssueWrittenOrder true true false = false := by decide
```

</details>

> 第二十九条　违反本条例规定，有下列情形之一的，由有权机关对单位责令改正，通报批评;情节严重的，依法对直接负责的主管人员和其他直接责任人员给予相应处分：
> （一）巡查责任单位不履行巡查职责，对违法建设不及时劝阻、制止和报告的;
> （二）查处机关发现违法建设或者接到违法建设投诉、举报，不依法及时处理的;
> （三）城乡规划部门对违法建设项目通过规划核实的；
> （四）住房和城乡建设部门对违法建设项目通过验收备案的;
> （五）不动产登记机构对依法认定附有违法建设的不动产办理登记、变更、转移、抵押手续的;
> （六）房地产管理部门未依法履行对出租房屋备案审查监管职责的;
> （七）公安机关对在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为查处不力的;
> （八）其他相关监管部门在违法建设治理中未履行协助义务的;
> （九）在违法建设治理中的其他违法行为。

[第 29 条 · 违规通过规划核实的处理 · 查看 Lean 形式化](黄冈市违法建设治理条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规通过规划核实的处理。城乡规划部门对违法建设项目通过规划核实的，有权机关对单位责令改正并通报批评。 -/
def mustCorrectAndCriticizePlanningUnit (illegalProject approvedVerification : Bool) : Bool :=
  illegalProject && approvedVerification

theorem mustCorrectAndCriticizePlanningUnitRule : mustCorrectAndCriticizePlanningUnit true true = true := by decide

example : mustCorrectAndCriticizePlanningUnit true true = true := by decide
example : mustCorrectAndCriticizePlanningUnit true false = false := by decide
```

</details>

### [黄冈市革命遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709)

索引公布日 2025-06-18，施行日 2025-06-18。

> 第三条　本条例所称革命遗址遗迹是指近代民主革命以来，在争取民族独立、实现民族复兴进程中产生的重要历史活动的遗址、遗迹和纪念设施，主要包括：
> （一）重要机构旧址；
> （二）重要人物故居、旧居、活动地；
> （三）重要事件和重大战斗遗址、遗迹；
> （四）具有重要影响的烈士事迹发生地或者烈士纪念设施；
> （五）中华人民共和国成立后兴建的有关纪念设施。

[第 3 条 · 重要机构旧址类别 · 查看 Lean 形式化](黄冈市革命遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重要机构旧址类别。处于条文所列历史范围的重要机构旧址属于所列遗址类型。 -/
def institutionalRevolutionarySite (withinHistoricalScope importantInstitution formerSite : Bool) : Bool :=
  withinHistoricalScope && importantInstitution && formerSite

theorem institutionalRevolutionarySiteRule : institutionalRevolutionarySite true true true = true := by decide

example : institutionalRevolutionarySite true true true = true := by decide
example : institutionalRevolutionarySite false true true = false := by decide
```

</details>

> 第六条　乡镇人民政府、街道办事处在县（市、区）文物主管部门和退役军人工作主管部门的指导下，协助开展本辖区革命遗址遗迹的保护管理工作。
> 村（居）民委员会协助做好本辖区内革命遗址遗迹保护的相关工作。

[第 6 条 · 村居委会属地协助 · 查看 Lean 形式化](黄冈市革命遗址遗迹保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村居委会属地协助。村居委会协助本辖区革命遗址遗迹保护相关工作。 -/
def committeeAssistsSiteProtection (villageOrResidentsCommittee ownArea siteProtection : Bool) : Bool :=
  villageOrResidentsCommittee && ownArea && siteProtection

theorem committeeAssistsSiteProtectionRule : committeeAssistsSiteProtection true true true = true := by decide

example : committeeAssistsSiteProtection true true true = true := by decide
example : committeeAssistsSiteProtection true false true = false := by decide
```

</details>

> 第十一条　对列入革命遗址遗迹保护名录的，由市、县（市、区）人民政府根据其历史价值内涵和现状，依法登记公布为未定级不可移动文物或者认定为市、县级文物保护单位或者申报更高级别的文物保护单位。

[第 11 条 · 名录内遗址的处理途径 · 查看 Lean 形式化](黄冈市革命遗址遗迹保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 名录内遗址的处理途径。对已列入保护名录的遗址，市县级政府依法采取登记公布、认定或申报三项途径之一。 -/
def usesListedSiteProtectionRoute (listed localGovernment registers designates nominates : Bool) : Bool :=
  listed && localGovernment && (registers || designates || nominates)

theorem usesListedSiteProtectionRouteRule : usesListedSiteProtectionRoute true true false false true = true := by decide

example : usesListedSiteProtectionRoute true true false false true = true := by decide
example : usesListedSiteProtectionRoute true true false false false = false := by decide
```

</details>

> 第十二条　实行革命遗址遗迹保护终身责任追究制，市、县（市、区）人民政府主要负责人对本行政区域内的革命遗址遗迹保护工作负总责，分管负责人负直接责任。

[第 12 条 · 政府主要负责人总责 · 查看 Lean 形式化](黄冈市革命遗址遗迹保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府主要负责人总责。市县级政府主要负责人对本行政区域内的革命遗址遗迹保护工作负总责。 -/
def hasOverallSiteProtectionResponsibility (principalLocalOfficial ownArea siteProtection : Bool) : Bool :=
  principalLocalOfficial && ownArea && siteProtection

theorem hasOverallSiteProtectionResponsibilityRule : hasOverallSiteProtectionResponsibility true true true = true := by decide

example : hasOverallSiteProtectionResponsibility true true true = true := by decide
example : hasOverallSiteProtectionResponsibility true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [黄冈市人民代表大会及其常务委员会立法条例](原文/黄冈市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71f1db270562) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 5 条 · 报告报送要求](条文补录2401.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 许可条件与依据](条文补录2101.lean#L12) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 可选办理方式](条文补录3101.lean#L12) · [第 11 条 · 主体许可行为](条文补录901.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L24) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 18 条 · 报告报送要求](条文补录2401.lean#L24) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 21 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 22 条 · 派员职责核对](条文补录2801.lean#L13) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 26 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 32 条 · 提前量](条文补录101.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 派员职责核对](条文补录2801.lean#L26) · [第 35 条 · 主体许可行为](条文补录901.lean#L25) · [第 36 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 37 条 · 条件义务](条文补录401.lean#L15) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 报告报送要求](条文补录2401.lean#L37) · [第 40 条 · 数量下限](条文补录101.lean#L38) · [第 41 条 · 邀请职责核对](条文补录2801.lean#L39) · [第 42 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [43](黄冈市人民代表大会及其常务委员会立法条例.lean#L11) · [第 44 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 45 条 · 组织职责核对](条文补录2801.lean#L52) · [第 46 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 47 条 · 过半数](条文补录101.lean#L51) · [第 48 条 · 可选决策程序](条文补录3101.lean#L68) · [第 49 条 · 日数余量](条文补录001.lean#L27) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 51 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 52 条 · 决定审批主体](条文补录2201.lean#L12) · [第 53 条 · 日数余量](条文补录001.lean#L40) · [第 54 条 · 并列行为核对](条文补录2301.lean#L26) · [第 55 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [56](黄冈市人民代表大会及其常务委员会立法条例.lean#L27) · [第 57 条 · 日数余量](条文补录001.lean#L53) · [第 58 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 59 条 · 并列行为核对](条文补录2301.lean#L40) · [第 60 条 · 条件义务](条文补录401.lean#L28) · [第 61 条 · 条件义务](条文补录401.lean#L41) · [第 62 条 · 期限余量](数值规则.lean#L11) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 64 条 · 义务](行为规范001.lean#L28) · [第 65 条 · 义务](行为规范001.lean#L32) · [第 66 条 · 何时开始施行](条文补录14201.lean#L14) |
| [黄冈市住宅小区物业服务和管理条例](原文/黄冈市住宅小区物业服务和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f93f5ce325c4e) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [3](黄冈市住宅小区物业服务和管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L53) · [第 6 条 · 分项义务](条文补录301.lean#L81) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 9 条 · 义务](行为规范001.lean#L39) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 列举条件择一核对](条文补录4201.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L69) · [第 13 条 · 条件义务](条文补录401.lean#L54) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 15 条 · 数量上限](条文补录101.lean#L65) · [第 16 条 · 公示公开要求](条文补录2401.lean#L50) · [第 17 条 · 期限余量](数值规则.lean#L24) · [第 18 条 · 分句条件义务](条文补录601.lean#L40) · [第 19 条 · 列举情形之一](条文补录301.lean#L100) · [第 20 条 · 分句条件义务](条文补录601.lean#L53) · [第 21 条 · 日数余量](条文补录001.lean#L85) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L43) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 禁止行为](条文补录001.lean#L100) · [第 26 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 27 条 · 并列两项任务](条文补录1101.lean#L26) · [第 28 条 · 数量上限](条文补录101.lean#L76) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 30 条 · 义务](行为规范001.lean#L47) · [第 31 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 32 条 · 分项禁止](条文补录301.lean#L119) · [第 33 条 · 条件义务](条文补录401.lean#L67) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 35 条 · 分句条件义务](条文补录601.lean#L79) · [第 36 条 · 数量上限](条文补录101.lean#L89) · [第 37 条 · 阶段义务](条文补录501.lean#L41) · [第 38 条 · 业主参与及四分之三同意](条文补录201.lean#L13) · [第 39 条 · 条件义务](条文补录401.lean#L80) · [40](黄冈市住宅小区物业服务和管理条例.lean#L24) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 42 条 · 任一情形](条文补录001.lean#L120) · [第 43 条 · 责令事项核对](条文补录2601.lean#L12) · [第 44 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 45 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 46 条 · 何时开始施行](条文补录001.lean#L136) |
| [黄冈市养犬管理条例](原文/黄冈市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf72d378a1557) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 指定主体实际经办的核对](条文补录14402.lean#L10) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录14403.lean#L11) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 日数余量](条文补录001.lean#L149) · [第 10 条 · 日数余量](条文补录001.lean#L165) · [第 11 条 · 清单义务适用](条文补录2001.lean#L13) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 工作日数余量](条文补录001.lean#L180) · [14](黄冈市养犬管理条例.lean#L11) · [第 15 条 · 期限余量](数值规则.lean#L39) · [第 16 条 · 义务](行为规范001.lean#L54) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 18 条 · 分项义务](条文补录301.lean#L148) · [第 19 条 · 分项义务](条文补录301.lean#L170) · [20](黄冈市养犬管理条例.lean#L55) · [第 21 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 22 条 · 法律法规转致](条文补录1001.lean#L13) · [第 23 条 · 罚款区间](条文补录001.lean#L194) · [第 24 条 · 罚款区间](条文补录001.lean#L208) · [第 25 条 · 罚款区间](条文补录001.lean#L222) · [第 26 条 · 罚款区间](条文补录001.lean#L236) · [27](黄冈市养犬管理条例.lean#L27) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 29 条 · 何时开始施行](条文补录001.lean#L251) |
| [黄冈市养老服务促进条例](原文/黄冈市养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L195) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 9 条 · 阶段义务](条文补录501.lean#L54) · [第 10 条 · 条件义务](条文补录401.lean#L93) · [第 11 条 · 条件许可行为](条文补录901.lean#L38) · [12](黄冈市养老服务促进条例.lean#L11) · [第 13 条 · 两项禁止](条文补录601.lean#L92) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 办理程度核对](条文补录2501.lean#L26) · [第 16 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 17 条 · 义务](行为规范001.lean#L61) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 20 条 · 为字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 适应关系核对](条文补录2701.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L65) · [第 23 条 · 义务](行为规范001.lean#L69) · [第 24 条 · 提前量](条文补录101.lean#L104) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 义务](行为规范001.lean#L73) · [第 32 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 33 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 35 条 · 义务](行为规范001.lean#L77) · [第 36 条 · 义务](行为规范001.lean#L81) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L85) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 41 条 · 义务](行为规范001.lean#L89) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 43 条 · 并列义务](条文补录401.lean#L106) · [第 44 条 · 可选办理方式](条文补录3101.lean#L82) · [第 45 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 46 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 48 条 · 并列三项任务](条文补录1101.lean#L39) · [第 49 条 · 义务](行为规范001.lean#L93) · [第 50 条 · 义务](行为规范001.lean#L97) · [第 51 条 · 义务](行为规范001.lean#L101) · [第 52 条 · 会同办理](条文补录1201.lean#L13) · [第 53 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 54 条 · 义务](行为规范001.lean#L105) · [第 55 条 · 义务](行为规范001.lean#L109) · [第 56 条 · 工作日数余量](条文补录001.lean#L264) · [第 57 条 · 义务](行为规范001.lean#L113) · [第 58 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 59 条 · 罚款区间](条文补录001.lean#L278) · [第 60 条 · 罚款区间](数值规则.lean#L56) · [第 61 条 · 倍数罚款](条文补录101.lean#L117) · [第 62 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 63 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 64 条 · 何时开始施行](条文补录14201.lean#L31) |
| [黄冈市古树名木保护条例](原文/黄冈市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L211) · [3](黄冈市古树名木保护条例.lean#L11) · [第 4 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 分句条件义务](条文补录601.lean#L105) · [第 10 条 · 主体许可行为](条文补录901.lean#L51) · [第 11 条 · 义务](行为规范001.lean#L120) · [第 12 条 · 条件许可行为](条文补录901.lean#L64) · [第 13 条 · 义务](行为规范001.lean#L124) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 制定编制主体](条文补录2201.lean#L25) · [16](黄冈市古树名木保护条例.lean#L26) · [第 17 条 · 工作日数余量](条文补录001.lean#L293) · [第 18 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 19 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 20 条 · 协调关系核对](条文补录2701.lean#L38) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 22 条 · 日数余量](条文补录001.lean#L307) · [第 23 条 · 适用语境与履行义务](条文补录14403.lean#L28) · [第 24 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 25 条 · 罚款区间](条文补录001.lean#L321) · [第 26 条 · 罚款区间](条文补录001.lean#L335) · [第 27 条 · 罚款区间](条文补录001.lean#L351) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 30 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [31](施行日期.lean#L1) |
| [黄冈市城市公共交通条例](原文/黄冈市城市公共交通条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L54) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 会同办理](条文补录1201.lean#L26) · [第 9 条 · 适用语境与履行义务](条文补录14403.lean#L45) · [第 10 条 · 分句条件义务](条文补录601.lean#L118) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 12 条 · 禁止](行为规范001.lean#L135) · [第 13 条 · 义务](行为规范001.lean#L139) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 16 条 · 加强工作](条文补录1701.lean#L38) · [第 17 条 · 义务](行为规范001.lean#L143) · [第 18 条 · 义务](行为规范001.lean#L147) · [19](黄冈市城市公共交通条例.lean#L11) · [第 20 条 · 分项义务](条文补录301.lean#L227) · [第 21 条 · 提前量](条文补录101.lean#L131) · [第 22 条 · 条件下的两项禁止](条文补录601.lean#L131) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 清单义务适用](条文补录2001.lean#L55) · [第 25 条 · 义务](行为规范001.lean#L151) · [第 26 条 · 义务](行为规范001.lean#L155) · [第 27 条 · 提前量](条文补录101.lean#L142) · [第 28 条 · 义务](行为规范001.lean#L159) · [第 29 条 · 日数余量](条文补录001.lean#L368) · [第 30 条 · 督促职责核对](条文补录2801.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L163) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 33 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 34 条 · 义务](行为规范001.lean#L167) · [第 35 条 · 条件许可行为](条文补录901.lean#L77) · [第 36 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 37 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 38 条 · 主体权利行使](条文补录901.lean#L90) · [第 39 条 · 条件许可行为](条文补录901.lean#L103) · [第 40 条 · 纳入或列入事项](条文补录1601.lean#L51) · [41](黄冈市城市公共交通条例.lean#L34) · [第 42 条 · 义务](行为规范001.lean#L171) · [第 43 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 44 条 · 罚款区间](条文补录001.lean#L381) · [第 45 条 · 罚款区间](条文补录001.lean#L394) · [第 46 条 · 罚款区间](数值规则.lean#L69) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 48 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 49 条 · 何时开始施行](条文补录14401.lean#L14) |
| [黄冈市文明行为促进条例](原文/黄冈市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9c6db9a060a) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L288) · [第 3 条 · 直接负责事项](条文补录801.lean#L41) · [第 4 条 · 并列义务](条文补录401.lean#L119) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 7 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 8 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 9 条 · 按引导语核对前两项义务](条文补录16301.lean#L79) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L96) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 14 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 15 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 17 条 · 首项核对政策支持](条文补录17501.lean#L75) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 22 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 23 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 25 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 28 条 · 义务](行为规范001.lean#L209) · [第 29 条 · 义务](行为规范001.lean#L213) · [第 30 条 · 制定文件](条文补录1601.lean#L90) · [31](黄冈市文明行为促进条例.lean#L11) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 34 条 · 分句条件义务](条文补录601.lean#L222) · [35](黄冈市文明行为促进条例.lean#L29) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L96) · [第 37 条 · 罚款区间](数值规则.lean#L95) · [第 38 条 · 罚款区间](条文补录001.lean#L467) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 40 条 · 罚款区间](条文补录001.lean#L480) · [第 41 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 44 条 · 参照依据与可比性记录](条文补录13501.lean#L10) · [第 45 条 · 何时开始施行](条文补录001.lean#L498) |
| [黄冈市既有住宅加装电梯条例](原文/黄冈市既有住宅加装电梯条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196767e8c536da0) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 层级履行核对](条文补录4701.lean#L58) · [7](黄冈市既有住宅加装电梯条例.lean#L11) · [第 8 条 · 业主参与及四分之三同意](条文补录201.lean#L30) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 工作日数余量](条文补录001.lean#L511) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 12 条 · 可选办理方式](条文补录3101.lean#L96) · [第 13 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 14 条 · 数量下限](条文补录101.lean#L154) · [第 15 条 · 层级履行核对](条文补录4701.lean#L73) · [第 16 条 · 工作日数余量](条文补录001.lean#L525) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 18 条 · 并列两项任务](条文补录1101.lean#L78) · [第 19 条 · 条件禁止](条文补录401.lean#L132) · [第 20 条 · 并列行为核对](条文补录2301.lean#L54) · [第 21 条 · 期限余量](数值规则.lean#L108) · [22](黄冈市既有住宅加装电梯条例.lean#L26) · [第 23 条 · 并列四项任务](条文补录1101.lean#L91) · [第 24 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 25 条 · 义务](行为规范001.lean#L220) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 27 条 · 并列三项任务](条文补录1101.lean#L104) · [第 28 条 · 并列三项任务](条文补录1101.lean#L117) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 31 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 32 条 · 何时开始施行](条文补录001.lean#L539) |
| [黄冈市白莲河库区水环境保护条例](原文/黄冈市白莲河库区水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04751cb3e32fb) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](黄冈市白莲河库区水环境保护条例.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 及时办理](条文补录1201.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L234) · [第 6 条 · 义务](行为规范001.lean#L238) · [第 7 条 · 并列两项任务](条文补录1101.lean#L143) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 义务](行为规范001.lean#L242) · [第 10 条 · 直接负责事项](条文补录801.lean#L86) · [第 11 条 · 逐项分工核对](条文补录4301.lean#L60) · [第 12 条 · 义务](行为规范001.lean#L246) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L250) · [第 16 条 · 义务](行为规范001.lean#L254) · [17](黄冈市白莲河库区水环境保护条例.lean#L24) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L78) · [19](黄冈市白莲河库区水环境保护条例.lean#L37) · [20](黄冈市白莲河库区水环境保护条例.lean#L58) · [第 21 条 · 加强工作](条文补录1701.lean#L51) · [第 22 条 · 分项义务](条文补录301.lean#L321) · [第 23 条 · 义务](行为规范001.lean#L258) · [第 24 条 · 并列三项任务](条文补录1101.lean#L156) · [第 25 条 · 义务](行为规范001.lean#L262) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 27 条 · 办理程度核对](条文补录2501.lean#L52) · [第 28 条 · 义务](行为规范001.lean#L266) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L138) · [第 31 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 32 条 · 罚款区间](数值规则.lean#L134) · [第 33 条 · 罚款区间](条文补录001.lean#L581) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L59) |
| [黄冈市违法建设治理条例](原文/黄冈市违法建设治理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L343) · [3](黄冈市违法建设治理条例.lean#L11) · [4](黄冈市违法建设治理条例.lean#L30) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L101) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 8 条 · 两项禁止](条文补录601.lean#L235) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 10 条 · 社会公开](条文补录1201.lean#L91) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L129) · [12](黄冈市违法建设治理条例.lean#L43) · [13](黄冈市违法建设治理条例.lean#L62) · [第 14 条 · 逐项禁令核对](条文补录4301.lean#L76) · [第 15 条 · 义务](行为规范001.lean#L273) · [第 16 条 · 工作日数余量](条文补录001.lean#L600) · [第 17 条 · 行使条件与完整事项](条文补录2101.lean#L64) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L248) · [19](黄冈市违法建设治理条例.lean#L78) · [第 20 条 · 工作日数余量](条文补录001.lean#L615) · [第 21 条 · 择一事由的触发](条文补录12801.lean#L12) · [第 22 条 · 前件与履行记录](条文补录10701.lean#L85) · [第 23 条 · 组织实施主体](条文补录2201.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L277) · [第 25 条 · 分句条件义务](条文补录601.lean#L261) · [第 26 条 · 已有规定转致核对](条文补录3301.lean#L152) · [第 27 条 · 罚款区间](数值规则.lean#L148) · [第 28 条 · 罚款区间](条文补录001.lean#L629) · [29](黄冈市违法建设治理条例.lean#L91) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 31 条 · 何时开始施行](条文补录001.lean#L642) |
| [黄冈市革命遗址遗迹保护条例](原文/黄冈市革命遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f836f32709) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L359) · [3](黄冈市革命遗址遗迹保护条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [6](黄冈市革命遗址遗迹保护条例.lean#L29) · [第 7 条 · 奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L284) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 并列公开核对](条文补录2301.lean#L82) · [11](黄冈市革命遗址遗迹保护条例.lean#L43) · [12](黄冈市革命遗址遗迹保护条例.lean#L56) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 及时办理](条文补录1201.lean#L104) · [第 15 条 · 牵头方与会同方的同案记录](条文补录12401.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L655) · [第 17 条 · 禁止行为](条文补录001.lean#L674) · [第 18 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 19 条 · 条件义务](条文补录401.lean#L171) · [第 20 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 21 条 · 分项义务](条文补录301.lean#L375) · [第 22 条 · 办理管理主体](条文补录2201.lean#L51) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 25 条 · 罚款区间](条文补录001.lean#L691) · [第 26 条 · 罚款区间](数值规则.lean#L161) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L166) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 29 条 · 何时开始施行](条文补录14201.lean#L73) |
| [黄冈市城市市容和环境卫生管理条例](原文/黄冈市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 3 条 · 并列五项任务](条文补录1101.lean#L65) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L178) · [第 6 条 · 义务](行为规范001.lean#L182) · [第 7 条 · 主体权利行使](条文补录901.lean#L116) · [第 8 条 · 标准规范核对](条文补录1401.lean#L13) · [第 9 条 · 禁止](行为规范001.lean#L186) · [第 10 条 · 两项禁止](条文补录601.lean#L144) · [第 11 条 · 禁止](行为规范001.lean#L190) · [第 12 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 13 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 14 条 · 禁止](行为规范001.lean#L194) · [第 15 条 · 规定要求核对](条文补录1401.lean#L26) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 两项禁止](条文补录601.lean#L157) · [第 19 条 · 鼓励事项](条文补录1501.lean#L68) · [第 20 条 · 禁止行为](条文补录001.lean#L407) · [第 21 条 · 分项义务](条文补录301.lean#L248) · [第 22 条 · 条件下的义务与禁止](条文补录601.lean#L170) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 24 条 · 分句条件义务](条文补录601.lean#L183) · [第 25 条 · 义务与禁止](条文补录601.lean#L196) · [第 26 条 · 向字限定与同案行为核对](条文补录8101.lean#L26) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 28 条 · 义务](行为规范001.lean#L198) · [第 29 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 30 条 · 分句条件义务](条文补录601.lean#L209) · [第 31 条 · 分项义务](条文补录301.lean#L267) · [第 32 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 33 条 · 罚款区间](数值规则.lean#L82) · [第 34 条 · 罚款区间](条文补录001.lean#L428) · [第 35 条 · 罚款区间](条文补录001.lean#L441) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 何时开始施行](条文补录001.lean#L454) |
| [黄冈市畜禽养殖污染防治条例](原文/黄冈市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L305) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 条件义务](条文补录401.lean#L145) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 10 条 · 衔接关系核对](条文补录2701.lean#L51) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 12 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 并列行为核对](条文补录2301.lean#L68) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 18 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L227) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L31) · [第 22 条 · 统筹职责核对](条文补录2801.lean#L117) · [第 23 条 · 鼓励事项](条文补录1501.lean#L110) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 26 条 · 周期办理](条文补录1201.lean#L52) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 28 条 · 支持事项](条文补录1501.lean#L124) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L124) · [第 31 条 · 罚款区间](条文补录001.lean#L552) · [第 32 条 · 罚款区间](数值规则.lean#L121) · [第 33 条 · 罚款区间](条文补录001.lean#L568) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L53) · [第 36 条 · 何时开始施行](条文补录14201.lean#L45) |

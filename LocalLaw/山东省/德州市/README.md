# 德州市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 20 件**　共归档 20 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 812 / 812 个可计条号，其中 793 条涉及具体规则，另有 19 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [德州市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044)

索引公布日 2021-10-08，施行日 2022-01-01。

> 第十九条　市、县（市、区）人民政府、人民法院应当建立企业破产"府院联动"机制，协调解决企业破产工作中的职工安置、资产处置、信用修复、涉税事项处理等重点难点问题。

[第 19 条 · 企业破产府院联动 · 查看 Lean 形式化](德州市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业破产府院联动。市、县级政府和人民法院应建立联动机制，协调企业破产重点难点事项 -/
def bankruptcyCoordinationRequired (coveredGovernment coveredCourt enterpriseBankruptcy keyIssue : Bool) : Bool :=
  (coveredGovernment || coveredCourt) && enterpriseBankruptcy && keyIssue

theorem coordinateBankruptcyIssues (government court bankruptcy issue : Bool)
    (actor : government = true ∨ court = true) (hb : bankruptcy = true) (hi : issue = true) :
    bankruptcyCoordinationRequired government court bankruptcy issue = true := by
  rcases actor with hg | hc <;> simp [bankruptcyCoordinationRequired, *, Bool.or_true]

example : bankruptcyCoordinationRequired false true true true = true := by decide
example : bankruptcyCoordinationRequired false true false true = false := by decide
```

</details>

> 第三十条　市人民政府依托12345政务服务便民热线，归并优化全市各类政务服务热线，对市场主体有关营商环境的咨询和投诉举报实现"一号响应"、"一线连通"。

[第 30 条 · 市人民政府归并优化全市政务服务热线及市场主体营商环境来电的响应 · 查看 Lean 形式化](德州市优化营商环境条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人民政府归并优化全市政务服务热线及市场主体营商环境来电的响应。市政府应依托12345归并优化全市各类政务服务热线；市场主体有关营商环境的咨询、投诉、举报应实现一号响应、一线连通。 -/
inductive HotlineRequest where
  | inquiry | complaint | report | other

def cityHotlineDutySatisfied (reliesOn12345 consolidatedAndImproved : Bool) : Bool :=
  reliesOn12345 && consolidatedAndImproved

def hotlineRequestInScope (marketEntity businessEnvironment : Bool)
    (kind : HotlineRequest) : Bool :=
  marketEntity && businessEnvironment &&
    match kind with
    | .inquiry | .complaint | .report => true
    | .other => false

def hotlineResponseSatisfied (marketEntity businessEnvironment : Bool)
    (kind : HotlineRequest) (singleNumber connectedLine : Bool) : Bool :=
  !hotlineRequestInScope marketEntity businessEnvironment kind ||
    (singleNumber && connectedLine)

theorem businessReportNeedsConnectedLine :
    hotlineResponseSatisfied true true .report true false = false := rfl

example : hotlineResponseSatisfied true true .complaint true true = true := rfl
example : hotlineResponseSatisfied true true .inquiry false true = false := rfl
example : hotlineRequestInScope false true .report = false := rfl
example : cityHotlineDutySatisfied true true = true := rfl
example : cityHotlineDutySatisfied false true = false := rfl
```

</details>

> 第三十五条　市、县（市、区）人民政府有关部门应当按照职责依法落实监管责任，严格执行监管规则和标准，实现对市场主体监管全覆盖。
> 市场监管领域应当实行"双随机、一公开"监管，对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，应当依法依规开展全覆盖重点监管。
> 除法律、法规、规章另有规定外，同一部门对市场主体实施的多项检查，应当合并进行；多个部门对同一市场主体进行检查的，由同级司法行政部门协调，明确由一个部门组织实施联合检查。
> 实施行政执法检查，不得妨碍市场主体正常的生产经营活动。

[第 35 条 · 第三款前段 · 查看 Lean 形式化](德州市优化营商环境条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款前段。同一部门对市场主体实施的多项检查应当合并，法律、法规、规章另有规定的除外 -/
def combinedInspectionRequired (sameDepartment sameMarketEntity otherProvision : Bool)
    (inspectionCount : Nat) : Bool :=
  sameDepartment && sameMarketEntity && decide (2 ≤ inspectionCount) && !otherProvision

theorem combineSameDepartmentInspections (count : Nat) (otherProvision : Bool)
    (multiple : 2 ≤ count) (ordinaryRule : otherProvision = false) :
    combinedInspectionRequired true true otherProvision count = true := by
  simp [combinedInspectionRequired, multiple, ordinaryRule]

example : combinedInspectionRequired true true false 2 = true := by decide
example : combinedInspectionRequired true true true 2 = false := by decide
example : combinedInspectionRequired true true false 1 = false := by decide
```

</details>

### [德州市供热条例](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c)

索引公布日 2023-09-28，施行日 2023-11-01。

> 第三十七条　任何单位和个人不得实施下列危害供热设施的行为：
> （一）破坏或者擅自改装、拆除供热管网、标志、井盖、阀门和仪表等供热设施；
> （二）破坏或者擅自安装、拆卸、改装、干扰用热计量设施；
> （三）擅自将用热设施与供热设施连接；
> （四）利用供热管道或者支架悬挂物体；
> （五）在规定的供热设施安全间距范围内，建设建筑物、构筑物、敷设管线或者种植深根植物；
> （六）在规定的供热设施安全间距范围内，爆破、挖坑、掘土或者打桩；
> （七）在规定的供热设施安全间距范围内，堆放垃圾、杂物和易燃易爆等危险物品，排放污水、腐蚀性液体或者气体；
> （八）其他危害供热设施安全的行为。

[第 37 条 · 第一至五项、第六项中的挖坑、掘土和打桩、第七至八项 · 查看 Lean 形式化](德州市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一至五项、第六项中的挖坑、掘土和打桩、第七至八项。区分无条件禁止的行为、须擅自实施才适用的行为和须在设施安全间距内实施才适用的行为。 -/
inductive HeatingFacilityConduct where
  | damageHeatSupplyFacility
  | alterOrRemoveHeatSupplyFacility
  | damageHeatMeter
  | installRemoveAlterOrInterfereWithHeatMeter
  | connectFacilities
  | hangObjectsOnPipesOrSupports
  | constructLayPipesOrPlantDeepRoots
  | excavateOrDrivePiles
  | storeSpecifiedMaterialsOrDischargeSpecifiedSubstances
  | otherwiseEndangerFacilitySafety

def prohibitedHeatingFacilityConduct
    (conduct : HeatingFacilityConduct) (unauthorized withinClearance : Bool) : Bool :=
  match conduct with
  | .damageHeatSupplyFacility | .damageHeatMeter | .hangObjectsOnPipesOrSupports
  | .otherwiseEndangerFacilitySafety => true
  | .alterOrRemoveHeatSupplyFacility | .installRemoveAlterOrInterfereWithHeatMeter
  | .connectFacilities => unauthorized
  | .constructLayPipesOrPlantDeepRoots | .excavateOrDrivePiles
  | .storeSpecifiedMaterialsOrDischargeSpecifiedSubstances => withinClearance

theorem constructionWithinClearanceProhibited (unauthorized : Bool) :
    prohibitedHeatingFacilityConduct .constructLayPipesOrPlantDeepRoots unauthorized true =
      true := rfl

example : prohibitedHeatingFacilityConduct .connectFacilities true false = true := rfl
example : prohibitedHeatingFacilityConduct .connectFacilities false true = false := rfl
example :
    prohibitedHeatingFacilityConduct .constructLayPipesOrPlantDeepRoots true false =
      false := rfl
```

</details>

### [德州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f)

索引公布日 2020-07-31，施行日 2021-01-01。

> 第十九条　在重点管理区内，养犬登记、续签应当向公安机关交纳养犬管理服务费。养犬管理服务费的收取按照有关规定报省有关部门批准后执行。
> 盲人饲养导盲犬、肢体重残人士饲养扶助犬，免收管理服务费。

[第 19 条 · 重点管理区登记续签收费 · 查看 Lean 形式化](德州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区登记续签收费。重点管理区登记或续签时，按省有关部门批准执行收费，导盲犬和扶助犬按条款所列饲养人条件免收费 -/
def dogManagementFeeDue (keyArea registration renewal provincialApproval
    blindOwner guideDog severelyMobilityDisabledOwner assistanceDog : Bool) : Bool :=
  keyArea && (registration || renewal) && provincialApproval &&
    !((blindOwner && guideDog) || (severelyMobilityDisabledOwner && assistanceDog))

theorem assistanceDogFeeExemptions (key register renew approved blind guide disabled assistance : Bool)
    (exempt : (blind = true ∧ guide = true) ∨ (disabled = true ∧ assistance = true)) :
    dogManagementFeeDue key register renew approved blind guide disabled assistance = false := by
  rcases exempt with ⟨hb, hg⟩ | ⟨hd, ha⟩ <;> simp [dogManagementFeeDue, *]

example : dogManagementFeeDue true true false true false false false false = true := by decide
example : dogManagementFeeDue true false true true true true false false = false := by decide
example : dogManagementFeeDue true true false true false false true true = false := by decide
example : dogManagementFeeDue true true false false false false false false = false := by decide
```

</details>

> 第三十七条　犬只死亡的，养犬人应当按照动物防疫相关规定，及时送至无害化处理机构处理，不得出售、掩埋、丢弃或者混入垃圾。

[第 37 条 · 养犬人对死亡犬只的处理义务及禁止行为 · 查看 Lean 形式化](德州市养犬管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬人对死亡犬只的处理义务及禁止行为。犬只死亡后，养犬人应按动物防疫相关规定及时交由无害化处理机构处理，并不得出售、掩埋、丢弃或者混入垃圾。合规事实作为输入。 -/
def dogDeathDutySatisfied (keeper dogDead timelyDeliveredToDesignatedProcessor
    followsAnimalPreventionRules sold buried discarded mixedWithWaste : Bool) : Bool :=
  !(keeper && dogDead) ||
    (timelyDeliveredToDesignatedProcessor && followsAnimalPreventionRules &&
      !(sold || buried || discarded || mixedWithWaste))

theorem mixingWithWasteViolatesDuty :
    dogDeathDutySatisfied true true true true false false false true = false := rfl

example : dogDeathDutySatisfied true true true true false false false false = true := rfl
example : dogDeathDutySatisfied true true false true false false false false = false := rfl
example : dogDeathDutySatisfied true true true false false false false false = false := rfl
example : dogDeathDutySatisfied true false false false false false false false = true := rfl
```

</details>

> 第四十一条　在重点管理区内，养犬人因违反本条例规定，在两年内累计受到行政处罚三次以上或者具有违法饲养禁养犬只并伤害他人情形的，三年内不得办理养犬登记。

[第 41 条 · 重点管理区登记限制 · 查看 Lean 形式化](德州市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区登记限制。两年内条例违法行政处罚累计至少三次，或者违法饲养禁养犬并伤害他人的，适用三年不得办理养犬登记的限制 -/
def dogRegistrationBarred (keyArea insideThreeYearPeriod unlawfulProhibitedDogKeeping injuredAnother : Bool)
    (ordinancePenaltiesWithinTwoYears : Nat) : Bool :=
  keyArea && insideThreeYearPeriod &&
    (decide (3 ≤ ordinancePenaltiesWithinTwoYears) || (unlawfulProhibitedDogKeeping && injuredAnother))

theorem threePenaltiesBarDogRegistration (penaltyCount : Nat) (unlawfulKeeping injury : Bool)
    (threshold : 3 ≤ penaltyCount) :
    dogRegistrationBarred true true unlawfulKeeping injury penaltyCount = true := by
  simp [dogRegistrationBarred, threshold]

example : dogRegistrationBarred true true false false 3 = true := by decide
example : dogRegistrationBarred true true false false 2 = false := by decide
example : dogRegistrationBarred true true true true 0 = true := by decide
example : dogRegistrationBarred true false true true 3 = false := by decide
```

</details>

### [德州市养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1)

索引公布日 2024-09-27，施行日 2024-09-27。

> 第十三条　配套建设的社区养老服务设施应当与基本公共服务设施统筹规划，相对集中设置，不得安排在建筑物的地下层、半地下层和夹层，安排在建筑物的二层以上的，应当设置无障碍电梯。
> 养老服务设施应当满足消防安全、紧急救援、应急救护、卫生防疫、通风采光等要求，按照国家标准配备无障碍设施，并在建筑物明显位置设置标识。

[第 13 条 · 配套建设的社区养老服务设施的选层与电梯条件 · 查看 Lean 形式化](德州市养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 配套建设的社区养老服务设施的选层与电梯条件。排除地下层、半地下层及夹层，二层及以上须设置无障碍电梯 -/
inductive ElderCareFloor where
  | basement | semiBasement | mezzanine | firstFloor | secondOrHigher

def permittedElderCareFloor (floor : ElderCareFloor) (accessibleLift : Bool) : Bool :=
  match floor with
  | .basement | .semiBasement | .mezzanine => false
  | .firstFloor => true
  | .secondOrHigher => accessibleLift

theorem upperFloorRequiresAccessibleLift (accessibleLift : Bool)
    (h : permittedElderCareFloor .secondOrHigher accessibleLift = true) :
    accessibleLift = true := h

example : permittedElderCareFloor .secondOrHigher true = true := by decide
example : permittedElderCareFloor .secondOrHigher false = false := by decide
example : permittedElderCareFloor .mezzanine true = false := by decide
```

</details>

> 第十七条　社区居家养老服务应当以家庭为基础，以社区为依托，以信息化为手段，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供互助和公益服务，以满足老年人社区居家养老服务需求。

[第 17 条 · 社区居家养老服务的提供主体与服务分工 · 查看 Lean 形式化](德州市养老服务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区居家养老服务的提供主体与服务分工。政府提供基本公共服务，企业与社会组织提供专业化服务，自治组织与志愿者提供互助和公益服务 -/
inductive HomeCareProvider where
  | government | enterprise | socialOrganization | grassrootsSelfGovernance | volunteer
  deriving DecidableEq

inductive HomeCareService where
  | basicPublic | professional | mutualAidAndPublicInterest
  deriving DecidableEq

def homeCareAssignment : HomeCareProvider → HomeCareService
  | .government => .basicPublic
  | .enterprise | .socialOrganization => .professional
  | .grassrootsSelfGovernance | .volunteer => .mutualAidAndPublicInterest

theorem professionalCareAssignedToEnterpriseOrSocialOrganization
    (provider : HomeCareProvider) (h : homeCareAssignment provider = .professional) :
    provider = .enterprise ∨ provider = .socialOrganization := by
  cases provider <;> simp_all [homeCareAssignment]

example : homeCareAssignment .socialOrganization = .professional := by decide
example : homeCareAssignment .volunteer ≠ .professional := by decide
```

</details>

> 第四十四条　卫生健康部门应当支持、鼓励、指导基层医疗卫生机构为居家老年人提供下列服务：
> （一）建立老年人健康档案，提供健康管理、慢性病管理等基本公共卫生服务；
> （二）提供常见病和多发病的诊治、用药指导和转诊预约等基本医疗服务；
> （三）根据需要提供上门出诊、健康体检、家庭病床、社区护理等延伸性医疗服务和康复保健服务；
> （四）落实家庭医生签约服务制度，为老年人提供医疗、护理、康复指导等服务；
> （五）根据与社区居家养老服务组织的合作协议，为老年人提供医疗卫生服务。

[第 44 条 · 卫生健康部门对基层医疗卫生机构提供居家养老服务的行政职责范围 · 查看 Lean 形式化](德州市养老服务条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康部门对基层医疗卫生机构提供居家养老服务的行政职责范围。按承接主体和服务对象限定本条中的支持、鼓励和指导职责 -/
def homeHealthSupportScope (primaryHealthInstitution olderHomeRecipient : Bool) : Bool :=
  primaryHealthInstitution && olderHomeRecipient

theorem homeHealthSupportRequiresOlderHomeRecipient (primaryHealthInstitution : Bool) :
    homeHealthSupportScope primaryHealthInstitution false = false := by
  simp [homeHealthSupportScope]

example : homeHealthSupportScope true true = true := by decide
example : homeHealthSupportScope true false = false := by decide
example : homeHealthSupportScope false true = false := by decide
```

</details>

> 第七十条　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。

[第 70 条 · 本章处罚适用相对集中行政处罚权规定 · 查看 Lean 形式化](德州市养老服务条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本章处罚适用相对集中行政处罚权规定。本章处罚事项依相关规定应由综合行政执法部门处罚时，依规定执行 -/
def applyConcentratedPenaltyRule (penaltyInChapter assignedByConcentrationRules : Bool) : Bool :=
  penaltyInChapter && assignedByConcentrationRules

theorem concentratedPenaltyRequiresAssignment (penaltyInChapter : Bool) :
    applyConcentratedPenaltyRule penaltyInChapter false = false := by
  simp [applyConcentratedPenaltyRule]

example : applyConcentratedPenaltyRule true true = true := by decide
example : applyConcentratedPenaltyRule true false = false := by decide
example : applyConcentratedPenaltyRule false true = false := by decide
```

</details>

### [德州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691)

按索引 2026-09-29 公布版本，2026-09-29 施行。

> 第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等通过德州人大官方网站等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 42 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](德州市制定地方性法规条例.lean#L13)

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

### [德州市反餐饮浪费条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b)

索引公布日 2022-12-22，施行日 2023-01-01。

> 第三条　反餐饮浪费坚持厉行节约、反对浪费的方针，遵循政府主导、部门监管、行业推进、单位自律、公众参与、社会监督的原则。

[第 3 条 · 治理原则 · 查看 Lean 形式化](德州市反餐饮浪费条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理原则。六项治理原则依原文顺序编号 -/
def foodWasteGovernancePrinciple (principle : Nat) : Bool := decide (1 ≤ principle ∧ principle ≤ 6)
theorem foodWasteGovernancePrincipleCase : foodWasteGovernancePrinciple 6 = true := by rfl
example : foodWasteGovernancePrinciple 5 = true := by decide
example : foodWasteGovernancePrinciple 7 = false := by decide
```

</details>

> 第九条　鼓励餐饮服务经营者采取下列反餐饮浪费措施：
> （一）在菜单上标注食品主辅配料、口味、分量、规格、建议消费人数等信息，为消费者提供点餐提示；
> （二）提供分餐服务；
> （三）引导餐饮消费"光盘行动"，提示消费者餐后打包带走剩余饭菜，提供打包服务，并可以通过打折、积分、免费停车、优惠券等多种形式给予节约用餐消费者鼓励；
> （四）鼓励自助餐服务单位建立备餐评估、供餐巡视等制度，及时调整餐饮品种和供应数量，可以采取事先约定的方式，对造成浪费的消费者收取相应费用。

[第 9 条 · 自助餐浪费费用 · 查看 Lean 形式化](德州市反餐饮浪费条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自助餐浪费费用。自助餐服务单位可依事先约定对造成浪费者收费 -/
def buffetWasteChargeAllowed (buffet priorAgreement causedWaste : Bool) : Bool := buffet && priorAgreement && causedWaste
theorem buffetWasteChargeAllowedCase : buffetWasteChargeAllowed true false true = false := by rfl
example : buffetWasteChargeAllowed true true true = true := by decide
example : buffetWasteChargeAllowed true false true = false := by decide
```

</details>

### [德州市引黄干渠保护条例](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a)

索引公布日 2023-01-11，施行日 2023-04-01。

> 第二条　本条例适用于德州市潘庄引黄总干渠、德州市李家岸引黄总干渠、齐河县豆腐窝引黄干渠、齐河县韩刘引黄干渠等四条干渠（以下简称引黄干渠）及其附属设施的建设、管理和保护。
> 附属设施包括渠堤、截碱沟、水工建筑物、管理站所、量测水设施、信息化设备及标志标识等。

[第 2 条 · 适用干渠 · 查看 Lean 形式化](德州市引黄干渠保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用干渠。以编号一至四依原文顺序表示列举干渠 -/
def listedCanal (canal : Nat) : Bool := canal == 1 || canal == 2 || canal == 3 || canal == 4
theorem listedCanalCase : listedCanal 4 = true := by rfl
example : listedCanal 1 = true := by decide
example : listedCanal 5 = false := by decide
```

</details>

> 第十一条　在不兼作公路的渠堤上，禁止大型货车、客车、施工机械和危险化学品运输车辆等机动车辆通行；执行防汛抢险、工程管理和维护、应急救援等任务的车辆除外。

[第 11 条 · 渠堤车辆通行例外 · 查看 Lean 形式化](德州市引黄干渠保护条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 渠堤车辆通行例外。非公路渠堤对列举车辆设禁令并豁免执行条列任务车辆 -/
def embankmentVehicleProhibition (notRoad coveredVehicle exemptTask : Bool) : Bool := notRoad && coveredVehicle && !exemptTask
theorem embankmentVehicleProhibitionCase : embankmentVehicleProhibition true true true = false := by rfl
example : embankmentVehicleProhibition true true false = true := by decide
example : embankmentVehicleProhibition true true true = false := by decide
```

</details>

> 第十三条　引黄干渠的保护范围为管理范围外一百米相连地域。

[第 13 条 · 保护范围 · 查看 Lean 形式化](德州市引黄干渠保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围。以米计管理范围外相连地域的边界距离 -/
def canalProtectionRange (outside adjacent : Bool) (meters : Nat) : Bool := outside && adjacent && decide (meters ≤ 100)
theorem canalProtectionRangeCase : canalProtectionRange true true 100 = true := by rfl
example : canalProtectionRange true true 100 = true := by decide
example : canalProtectionRange true true 101 = false := by decide
```

</details>

> 第十四条　在引黄干渠保护范围内，禁止打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。

[第 14 条 · 保护范围内挖筑鱼塘 · 查看 Lean 形式化](德州市引黄干渠保护条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护范围内挖筑鱼塘。保护范围内禁止挖筑鱼塘 -/
def fishPondExcavationProhibited (inProtectionRange excavatingFishPond : Bool) : Bool := inProtectionRange && excavatingFishPond
theorem fishPondExcavationProhibitedCase : fishPondExcavationProhibited true true = true := by rfl
example : fishPondExcavationProhibited true true = true := by decide
example : fishPondExcavationProhibited false true = false := by decide
```

</details>

> 第二十二条　违反本条例第九条规定的其他行为，由水行政主管部门、农业农村主管部门、生态环境主管部门、公安机关依照《中华人民共和国水法》《中华人民共和国水污染防治法》《中华人民共和国渔业法》等有关法律、法规的规定予以处罚。

[第 22 条 · 处罚机关及依据 · 查看 Lean 形式化](德州市引黄干渠保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚机关及依据。对第九条其他违法行为由列举机关依有关法律法规处罚，机关依原文顺序编号 -/
def listedEnforcementBody (body : Nat) : Bool := body == 1 || body == 2 || body == 3 || body == 4
theorem listedEnforcementBodyCase : listedEnforcementBody 3 = true := by rfl
example : listedEnforcementBody 4 = true := by decide
example : listedEnforcementBody 5 = false := by decide
```

</details>

### [德州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef)

索引公布日 2019-02-13，施行日 2019-03-01。

> 第三条　扬尘污染防治遵循政府主导、部门监管、公众参与、损害担责的原则，实行源头控制、防治结合、综合治理。

[第 3 条 · 防治方式 · 查看 Lean 形式化](德州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防治方式。源头控制、防治结合、综合治理依原文顺序编号 -/
def dustControlApproach (approach : Nat) : Bool := approach == 1 || approach == 2 || approach == 3
theorem dustControlApproachCase : dustControlApproach 3 = true := by rfl
example : dustControlApproach 2 = true := by decide
example : dustControlApproach 4 = false := by decide
```

</details>

> 第九条　市、县（市、区）人民政府其他有关部门按照下列职责分工，做好扬尘污染防治监督管理工作：
> （一）住房城乡建设主管部门负责房屋建筑、市政基础设施工程以及国有土地上建（构）筑物拆除等施工扬尘污染防治的监督管理；
> （二）城市管理主管部门负责城市建成区内建筑垃圾、砂石、渣土等易产生扬尘污染的物料运输和堆放，市政维修工程、国有土地上违法建（构）筑物拆除工程施工以及道路、广场等公共场所的清扫保洁、生活垃圾收集清运处理等过程中扬尘污染防治的监督管理；
> （三）交通运输主管部门负责对公路及其配套工程、公路养护保洁、公路运输场站以及高速公路工程施工扬尘污染防治的监督管理；
> （四）公安机关交通管理部门负责设定易产生扬尘物料运输车辆禁行、限行的区域和时间，依法查处道路交通违法行为；
> （五）水利主管部门负责水利工程施工扬尘污染防治的监督管理；
> （六）发展改革、自然资源、财政、商务、农业农村、人民防空等部门，按照各自职责做好扬尘污染防治的相关工作。

[第 9 条 · 水利主管部门监督职责 · 查看 Lean 形式化](德州市扬尘污染防治条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水利主管部门监督职责。水利主管部门负责水利工程施工的扬尘监管 -/
def waterWorksDustOversight (waterProject construction : Bool) : Bool := waterProject && construction
theorem waterWorksDustOversightCase : waterWorksDustOversight true true = true := by rfl
example : waterWorksDustOversight true true = true := by decide
example : waterWorksDustOversight true false = false := by decide
```

</details>

> 第十八条　拆除房屋或者其他建（构）筑物的施工，除采取本条例第十五条规定的相应措施外，还应当采取下列扬尘污染防治措施：
> （一）拆除作业实行持续洒水或者喷淋方式进行湿法作业；
> （二）人口密集区以及临街区域拆除作业应当设置防护排架并外挂密目防尘安全网；
> （三）建（构）筑物拆除后，建筑垃圾应当及时清运，不能及时清运的，应当采取覆盖、洒水等防尘措施；
> （四）采取爆破方式进行拆除的，爆破前应当采取内外洒水、喷淋等方式淋湿建（构）筑物，爆破后立即采取相应防尘措施。

[第 18 条 · 拆除后建筑垃圾防尘 · 查看 Lean 形式化](德州市扬尘污染防治条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拆除后建筑垃圾防尘。拆除后不能及时清运建筑垃圾时须采取防尘措施 -/
def demolitionWasteDustDuty (demolished timelyRemoval : Bool) : Bool := demolished && !timelyRemoval
theorem demolitionWasteDustDutyCase : demolitionWasteDustDuty true false = true := by rfl
example : demolitionWasteDustDuty true false = true := by decide
example : demolitionWasteDustDuty true true = false := by decide
```

</details>

> 第四十三条　负有扬尘污染防治监督管理职责的部门在扬尘污染防治工作中不依法履行监督管理职责的，由本级人民政府给予通报批评;对负有责任的主管人员和直接责任人员，依法给予处分。
> 负有扬尘污染防治监督管理职责的部门工作人员在扬尘污染防治工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分;构成犯罪的，依法追究刑事责任。

[第 43 条 · 部门通报批评 · 查看 Lean 形式化](德州市扬尘污染防治条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 部门通报批评。负有监督职责的部门不依法履职，由本级人民政府通报批评 -/
def departmentCriticismRequired (hasOversightDuty lawfullyPerformed : Bool) : Bool := hasOversightDuty && !lawfullyPerformed
theorem departmentCriticismRequiredCase : departmentCriticismRequired true false = true := by rfl
example : departmentCriticismRequired true false = true := by decide
example : departmentCriticismRequired true true = false := by decide
```

</details>

> 第四十四条　本条例自2019年3月1日施行。

[第 44 条 · 施行日期 · 查看 Lean 形式化](德州市扬尘污染防治条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日期。以年月日的八位顺序编码表示施行日期起点 -/
def dustRegulationCommenced (date : Nat) : Bool := decide (20190301 ≤ date)
theorem dustRegulationCommencedCase : dustRegulationCommenced 20190301 = true := by rfl
example : dustRegulationCommenced 20190301 = true := by decide
example : dustRegulationCommenced 20190228 = false := by decide
```

</details>

### [德州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f)

索引公布日 2021-01-29，施行日 2021-05-01。

> 第三十二条　市、县（市、区）精神文明建设工作机构应当根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，经本级精神文明建设委员会同意后组织实施。

[第 32 条 · 重点治理方案实施 · 查看 Lean 形式化](德州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点治理方案实施。市、县级精神文明建设工作机构依据当地现状和目标提出方案，经本级委员会同意后组织实施 -/
def governancePlanImplementationReady (coveredBody preparedFromLocalConditions
    preparedFromLocalGoals approvedBySameLevelCommittee : Bool) : Bool :=
  coveredBody && preparedFromLocalConditions && preparedFromLocalGoals && approvedBySameLevelCommittee

theorem implementationRequiresCommitteeConsent (body conditions goals approved : Bool)
    (ready : governancePlanImplementationReady body conditions goals approved = true) :
    approved = true := by
  cases approved <;> simp_all [governancePlanImplementationReady]

example : governancePlanImplementationReady true true true true = true := by decide
example : governancePlanImplementationReady true true true false = false := by decide
```

</details>

> 第三十五条　市、县（市、区）人民政府和乡镇人民政府、街道办事处，可以从热心公益的人员中聘请市民文明巡访员，协助做好文明行为宣传教育、公共秩序维护和不文明行为劝阻、制止、纠正等工作。

[第 35 条 · 市民文明巡访员聘请 · 查看 Lean 形式化](德州市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市民文明巡访员聘请。所列层级政府和街道办事处可以从热心公益人员中聘请市民文明巡访员 -/
def patrolAppointmentPermitted (cityOrCountyGovernment townshipGovernment streetOffice civicMinded : Bool) : Bool :=
  (cityOrCountyGovernment || townshipGovernment || streetOffice) && civicMinded

theorem eligibleCivilPatrolAppointment (cityCounty township street candidate : Bool)
    (actor : cityCounty = true ∨ township = true ∨ street = true)
    (publicSpirited : candidate = true) :
    patrolAppointmentPermitted cityCounty township street candidate = true := by
  rcases actor with hc | ht | hs <;> simp [patrolAppointmentPermitted, *]

example : patrolAppointmentPermitted false true false true = true := by decide
example : patrolAppointmentPermitted false true false false = false := by decide
example : patrolAppointmentPermitted false false false true = false := by decide
```

</details>

### [德州市文物保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff)

索引公布日 2018-12-03，施行日 2019-01-01。

> 第四十一条　本条例自2019年1月1日起施行

[第 41 条 · 何时开始施行 · 查看 Lean 形式化](德州市文物保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用公历年月日的顺序表示档案原文所载的施行日期。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def culturalRelicsStartReached (year month day : Nat) : Bool :=
  decide (year > 2019 ∨ (year = 2019 ∧ (month > 1 ∨ (month = 1 ∧ day ≥ 1))))

theorem culturalRelicsStartBoundary :
    culturalRelicsStartReached 2019 1 1 = true ∧
    culturalRelicsStartReached 2018 12 31 = false := by decide

example : culturalRelicsStartReached 2019 1 1 = true := by decide
example : culturalRelicsStartReached 2018 12 31 = false := by decide
```

</details>

### [德州市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d)

索引公布日 2020-10-26，施行日 2021-01-01。

> 第一条　为了加强烟花爆竹燃放管理，保障公共安全和公民人身、财产安全，减少环境污染，倡导文明的社会风尚，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列入公共及个人安全和减轻污染等目标 -/
def fireworksPurpose (goal : Nat) : Bool := goal == 1 || goal == 2 || goal == 3 || goal == 4
theorem fireworksPurposeCase : fireworksPurpose 3 = true := by rfl
example : fireworksPurpose 4 = true := by decide
example : fireworksPurpose 5 = false := by decide
```

</details>

> 第五条　本市行政区域内，下列区域禁止燃放烟花爆竹：
> （一）德城区所辖各街道办事处和二屯镇德滨高速路以南区域；
> （二）经济技术开发区所辖区域；
> （三）运河经济开发区除赵虎镇、抬头寺镇南外环以南之外所辖区域；
> （四）陵城区和各县（市）城区，城区范围由陵城区和各县（市）人民政府划定并公布。

[第 5 条 · 城区划定公布 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L21)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区划定公布。陵城区及各县市城区范围由各该政府划定公布 -/
def urbanDesignation (designated published : Bool) : Bool := designated && published
theorem urbanDesignationCase : urbanDesignation true false = false := by rfl
example : urbanDesignation true true = true := by decide
example : urbanDesignation true false = false := by decide
```

</details>

> 第六条　本市行政区域内，除本条例第五条规定区域之外的下列地点，禁止燃放烟花爆竹：
> （一）国家机关办公场所；
> （二）文物保护单位；
> （三）车站等交通枢纽以及铁路线路安全保护区内；
> （四）易燃易爆物品生产、储存、经营单位；
> （五）广播电视、通讯线路和输变电设施安全保护区内；
> （六）医疗机构、养老机构、教育机构、体育馆、博物馆、公园、广场、旅游景区、宗教活动场所、商场、集贸市场等人员密集场所；
> （七）林地、苗圃、城市绿地等重点防火区域内；
> （八）高层建筑物及其周围、地下建筑物、在建高层建筑物施工现场；
> （九）重要军事设施；
> （十）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
> 市、县（市、区）人民政府应当在前款规定的地点组织设置统一的禁止燃放警示标志。

[第 6 条 · 统一警示标志 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一警示标志。市县级政府组织在条文列举地点设置统一警示标志 -/
def warningSignDuty (listed outsideZone : Bool) : Bool := listed && outsideZone
theorem warningSignDutyCase : warningSignDuty true true = true := by rfl
example : warningSignDuty true true = true := by decide
example : warningSignDuty false true = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹的区域和地点外，市、县（市、区）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点、区域，并向社会公布。

[第 7 条 · 补充决定公布 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 补充决定公布。在既有禁止区点之外确定限制或禁止事项并公布 -/
def publishAdditionalRestriction (outsideZone decided : Bool) : Bool := outsideZone && decided
theorem publishAdditionalRestrictionCase : publishAdditionalRestriction true true = true := by rfl
example : publishAdditionalRestriction true true = true := by decide
example : publishAdditionalRestriction true false = false := by decide
```

</details>

> 第八条　重污染天气预警期间，本市行政区域内一律禁止燃放烟花爆竹。
> 重污染天气预警由市人民政府根据生态环境、气象部门的预测预报信息确定并向社会公布，提示社会公众禁止燃放烟花爆竹。

[第 8 条 · 预警公布 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预警公布。市政府依据有关部门预测预报确定预警并向社会公布 -/
def publishPollutionAlert (municipalAlert publication : Bool) : Bool := !municipalAlert || publication
theorem publishPollutionAlertCase : publishPollutionAlert true false = false := by rfl
example : publishPollutionAlert true true = true := by decide
example : publishPollutionAlert true false = false := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域和地点内，不得销售烟花爆竹。

[第 11 条 · 销售禁令 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售禁令。禁止在禁放区点销售烟花爆竹 -/
def saleViolatesLocationRule (prohibitedArea sale : Bool) : Bool := prohibitedArea && sale
theorem saleViolatesLocationRuleCase : saleViolatesLocationRule true true = true := by rfl
example : saleViolatesLocationRule true true = true := by decide
example : saleViolatesLocationRule false true = false := by decide
```

</details>

> 第十三条　居民委员会、村民委员会、业主委员会可以召集居民会议、村民会议、业主会议，就本居住地区有关依法燃放烟花爆竹的事项制定公约（规约），并组织监督实施。

[第 13 条 · 社区公约 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公约。居民、村民和业主委员会可召集相应会议制定公约 -/
def mayConveneMeeting (committee : Nat) : Bool := committee == 1 || committee == 2 || committee == 3
theorem mayConveneMeetingCase : mayConveneMeeting 3 = true := by rfl
example : mayConveneMeeting 1 = true := by decide
example : mayConveneMeeting 4 = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的区域和地点，酒店、宾馆以及从事庆典、婚庆、殡仪服务的单位和个人，不得向服务对象提供燃放烟花爆竹的相关服务。

[第 14 条 · 服务禁令 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务禁令。在禁放区点向服务对象提供相关服务受禁 -/
def prohibitedCustomerService (coveredProvider prohibitedArea relatedService : Bool) : Bool := coveredProvider && prohibitedArea && relatedService
theorem prohibitedCustomerServiceCase : prohibitedCustomerService true true true = true := by rfl
example : prohibitedCustomerService true true true = true := by decide
example : prohibitedCustomerService true false true = false := by decide
```

</details>

> 第十五条　在禁止燃放烟花爆竹的区域和地点，酒店、宾馆等服务单位应当告知服务对象禁止燃放烟花爆竹，对责任范围内违法燃放烟花爆竹的行为进行劝阻，劝阻无效的，及时向公安机关报告。
> 物业服务企业应当督促业主遵守本条例的有关规定，对物业管理区域内违法燃放烟花爆竹的行为进行劝阻，劝阻无效的，及时向公安机关报告。

[第 15 条 · 物业劝阻及报告 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业劝阻及报告。物业管理区域内违法燃放经劝阻无效须及时报告 -/
def propertyReportDuty (inManagedArea unlawful deterrenceFailed : Bool) : Bool := inManagedArea && unlawful && deterrenceFailed
theorem propertyReportDutyCase : propertyReportDuty true true false = false := by rfl
example : propertyReportDuty true true true = true := by decide
example : propertyReportDuty true true false = false := by decide
```

</details>

> 第十六条　在允许燃放烟花爆竹的区域和时间内，倡导单位和个人少放或者不放烟花爆竹。
> 国家工作人员应当模范遵守烟花爆竹燃放管理的法律法规和有关规定。
> 鼓励开展依法燃放烟花爆竹志愿服务活动。

[第 16 条 · 节制燃放倡导 · 查看 Lean 形式化](德州市烟花爆竹燃放管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节制燃放倡导。在允许的区域且属于允许时段倡导少放或不放 -/
def moderationEncouraged (allowedArea allowedTime : Bool) : Bool := allowedArea && allowedTime
theorem moderationEncouragedCase : moderationEncouraged false true = false := by rfl
example : moderationEncouraged true true = true := by decide
example : moderationEncouraged false true = false := by decide
```

</details>

### [德州市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f)

索引公布日 2026-05-21，施行日 2026-08-01。

> 第四条　市、县（市、区）人民政府确定的部门（以下称燃气管理部门）负责本行政区域内的燃气管理工作，对燃气的工程建设、供应保障、经营服务、使用安全、设施保护等进行监督检查，组织开展燃气行业安全隐患排查整治。
> 发展改革、教育、工业和信息化、公安、民政、财政、自然资源、交通运输、商务、文化和旅游、卫生健康、应急管理、审批服务、市场监管等部门以及消防救援机构按照职责，做好燃气管理相关工作。

[第 4 条 · 燃气管理职责的政府指定与行政区域 · 查看 Lean 形式化](德州市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气管理职责的政府指定与行政区域。以本行政区域人民政府指定该部门为本条的主管职责条件 -/
def gasManagementRemit (designatedByLocalGovernment inJurisdiction : Bool) : Bool :=
  designatedByLocalGovernment && inJurisdiction

theorem gasRemitRequiresLocalJurisdiction (designated : Bool) :
    gasManagementRemit designated false = false := by
  simp [gasManagementRemit]

example : gasManagementRemit true true = true := by decide
example : gasManagementRemit true false = false := by decide
```

</details>

> 第二十九条　本条例自2026年8月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260801 day

theorem boundary : ¬ started 20260731 ∧ started 20260801 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [德州市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4)

索引公布日 2026-07-23，施行日 2026-08-15。

> 第三条　生活垃圾分类管理工作遵循政府推动、全民参与、城乡统筹、属地管理、因地制宜、简便易行的原则，推动实现生活垃圾全程分类、资源化利用、无害化处理。

[第 3 条 · 分类管理的处理目标 · 查看 Lean 形式化](德州市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类管理的处理目标。同时涵盖全程分类、资源化利用和无害化处理 -/
def wasteObjectives (fullChain recovery harmless : Bool) : Bool :=
  fullChain && recovery && harmless

theorem wasteObjectivesRequireFullChain (fullChain recovery harmless : Bool)
    (h : wasteObjectives fullChain recovery harmless = true) : fullChain = true := by
  cases fullChain <;> simp_all [wasteObjectives]

example : wasteObjectives true true true = true := by decide
example : wasteObjectives true true false = false := by decide
```

</details>

### [德州市粮食生产促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba)

索引公布日 2024-11-21，施行日 2025-01-01。

> 第三条　粮食生产促进工作全面贯彻新发展理念，坚持党政同责，扎实推进藏粮于地、藏粮于技，推动良田良制并举、良种良法配套、农机农艺融合。

[第 3 条 · 粮食生产促进工作中的三项配套方向 · 查看 Lean 形式化](德州市粮食生产促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 粮食生产促进工作中的三项配套方向。检查良田良制并举、良种良法配套和农机农艺融合是否均列入工作安排 -/
def grainPractices (farmlandAndSystems seedsAndMethods machineryAndAgronomy : Bool) : Bool :=
  farmlandAndSystems && seedsAndMethods && machineryAndAgronomy

theorem grainPracticesNeedSeedMethods (farmlandAndSystems machineryAndAgronomy : Bool) :
    grainPractices farmlandAndSystems false machineryAndAgronomy = false := by
  simp [grainPractices]

example : grainPractices true true true = true := by decide
example : grainPractices true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [德州市优化营商环境条例](原文/德州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L92) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L47) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 9 条 · 禁令中的两个并列分支](条文补录11801.lean#L12) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 11 条 · 并列三项任务](条文补录1101.lean#L65) · [第 12 条 · 并列四项任务](条文补录1101.lean#L78) · [第 13 条 · 组织活动](条文补录1701.lean#L51) · [第 14 条 · 并列四项任务](条文补录1101.lean#L91) · [第 15 条 · 引导职责核对](条文补录2801.lean#L52) · [第 16 条 · 职责分工事项](条文补录801.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L51) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L12) · [19](德州市优化营商环境条例.lean#L11) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 21 条 · 并列两项任务](条文补录1101.lean#L104) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 25 条 · 分句条件义务](条文补录601.lean#L27) · [第 26 条 · 可选行为记录](条文补录9901.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L55) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 29 条 · 分句条件义务](条文补录601.lean#L40) · [30](德州市优化营商环境条例.lean#L58) · [第 31 条 · 各级职责](条文补录701.lean#L14) · [第 32 条 · 义务](行为规范001.lean#L59) · [第 33 条 · 层级履行核对](条文补录4701.lean#L28) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [35](德州市优化营商环境条例.lean#L27) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 37 条 · 分句条件义务](条文补录601.lean#L53) · [第 38 条 · 加强工作](条文补录1701.lean#L77) · [第 39 条 · 组织职责核对](条文补录2801.lean#L65) · [第 40 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 42 条 · 层级履行核对](条文补录4701.lean#L43) · [第 43 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 44 条 · 推进职责核对](条文补录2801.lean#L78) · [第 45 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 46 条 · 及时办理](条文补录1201.lean#L26) · [第 47 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 48 条 · 责令事项及前提核对](条文补录14801.lean#L11) · [第 49 条 · 何时开始施行](条文补录001.lean#L27) |
| [德州市供热条例](原文/德州市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c) | 62 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L108) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 8 条 · 分句条件义务](条文补录601.lean#L66) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 12 条 · 制定编制主体](条文补录2201.lean#L12) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 日数余量](条文补录001.lean#L40) · [第 16 条 · 义务](行为规范001.lean#L66) · [第 17 条 · 会同办理](条文补录1201.lean#L39) · [第 18 条 · 可选决策程序](条文补录3101.lean#L12) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L28) · [第 21 条 · 并列义务](条文补录401.lean#L41) · [第 22 条 · 义务与禁止](条文补录601.lean#L79) · [第 23 条 · 制定编制主体](条文补录2201.lean#L25) · [第 24 条 · 义务](行为规范001.lean#L70) · [第 25 条 · 义务](行为规范001.lean#L74) · [第 26 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 27 条 · 条件义务](条文补录401.lean#L54) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 29 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 30 条 · 层级履行核对](条文补录4701.lean#L58) · [第 31 条 · 制定编制主体](条文补录2201.lean#L38) · [第 32 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 33 条 · 义务](行为规范001.lean#L78) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L82) · [第 36 条 · 立即办理](条文补录1201.lean#L52) · [37](德州市供热条例.lean#L11) · [第 38 条 · 义务](行为规范001.lean#L86) · [第 39 条 · 提前量](条文补录101.lean#L26) · [第 40 条 · 义务](行为规范001.lean#L90) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 42 条 · 清单义务适用](条文补录2001.lean#L13) · [第 43 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 44 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 45 条 · 可选办理方式](条文补录3101.lean#L26) · [第 46 条 · 义务](行为规范001.lean#L94) · [第 47 条 · 义务](行为规范001.lean#L98) · [第 48 条 · 义务](行为规范001.lean#L102) · [第 49 条 · 义务](行为规范001.lean#L106) · [第 50 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 51 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 52 条 · 制定编制主体](条文补录2201.lean#L51) · [第 53 条 · 义务](行为规范001.lean#L110) · [第 54 条 · 义务](行为规范001.lean#L114) · [第 55 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 56 条 · 罚款区间](数值规则.lean#L26) · [第 57 条 · 罚款区间](条文补录001.lean#L54) · [第 58 条 · 罚款区间](条文补录001.lean#L67) · [第 59 条 · 罚款区间](条文补录001.lean#L80) · [第 60 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 61 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 62 条 · 何时开始施行](条文补录001.lean#L93) |
| [德州市养犬管理条例](原文/德州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742dc86ccd786f) | 44 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域边界与适用事项比对](条文补录14203.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 4 条 · 选项中的两项关联记录](条文补录11901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L92) · [第 8 条 · 并列三项任务](条文补录1101.lean#L143) · [第 9 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 10 条 · 主体权利行使](条文补录901.lean#L25) · [第 11 条 · 日数余量](条文补录001.lean#L119) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 13 条 · 期限余量](数值规则.lean#L53) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 工作日数余量](条文补录001.lean#L136) · [第 17 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 18 条 · 任一情形](条文补录001.lean#L150) · [19](德州市养犬管理条例.lean#L11) · [第 20 条 · 分句条件义务](条文补录601.lean#L92) · [第 21 条 · 义务](行为规范001.lean#L144) · [第 22 条 · 分项义务](条文补录301.lean#L182) · [第 23 条 · 分项义务](条文补录301.lean#L205) · [第 24 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L93) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 27 条 · 立即办理](条文补录1201.lean#L78) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 29 条 · 分项义务](条文补录301.lean#L226) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 并列行为核对](条文补录2301.lean#L40) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 35 条 · 条件义务](条文补录401.lean#L106) · [第 36 条 · 义务](行为规范001.lean#L148) · [37](德州市养犬管理条例.lean#L62) · [第 38 条 · 法律法规转致](条文补录1001.lean#L26) · [第 39 条 · 罚款区间](条文补录001.lean#L167) · [第 40 条 · 罚款区间](条文补录001.lean#L185) · [41](德州市养犬管理条例.lean#L32) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 43 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 44 条 · 何时开始施行](条文补录001.lean#L202) |
| [德州市养老服务条例](原文/德州市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L245) · [第 3 条 · 适应关系核对](条文补录2701.lean#L25) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 村居委员会职责](条文补录701.lean#L105) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 12 条 · 可选行为记录](条文补录9901.lean#L31) · [13](德州市养老服务条例.lean#L11) · [第 14 条 · 分句条件义务](条文补录601.lean#L118) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 条件义务](条文补录401.lean#L132) · [17](德州市养老服务条例.lean#L34) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 21 条 · 层级履行核对](条文补录4701.lean#L88) · [第 22 条 · 层级履行核对](条文补录4701.lean#L103) · [第 23 条 · 义务](行为规范001.lean#L155) · [第 24 条 · 支持事项](条文补录1501.lean#L110) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 28 条 · 义务](行为规范001.lean#L159) · [第 29 条 · 义务](行为规范001.lean#L163) · [第 30 条 · 义务](行为规范001.lean#L167) · [第 31 条 · 义务](行为规范001.lean#L171) · [第 32 条 · 规定要求核对](条文补录1401.lean#L26) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 34 条 · 层级履行核对](条文补录4701.lean#L118) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 40 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 41 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 42 条 · 并列三项任务](条文补录1101.lean#L156) · [第 43 条 · 并列三项任务](条文补录1101.lean#L169) · [44](德州市养老服务条例.lean#L60) · [第 45 条 · 支持事项](条文补录1501.lean#L138) · [第 46 条 · 组织活动](条文补录1701.lean#L103) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 48 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 49 条 · 并列两项任务](条文补录1101.lean#L182) · [第 50 条 · 条件许可行为](条文补录901.lean#L38) · [第 51 条 · 层级履行核对](条文补录4701.lean#L133) · [第 52 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 53 条 · 并列两项任务](条文补录1101.lean#L195) · [第 54 条 · 可选办理方式](条文补录3101.lean#L82) · [第 55 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 56 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 57 条 · 并列义务](条文补录401.lean#L171) · [第 58 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 59 条 · 并列三项任务](条文补录1101.lean#L208) · [第 60 条 · 并列三项任务](条文补录1101.lean#L221) · [第 61 条 · 并列两项任务](条文补录1101.lean#L234) · [第 62 条 · 会同办理](条文补录1201.lean#L91) · [第 63 条 · 义务](行为规范001.lean#L175) · [第 64 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 65 条 · 义务](行为规范001.lean#L179) · [第 66 条 · 责任转致核对](条文补录3301.lean#L12) · [第 67 条 · 倍数罚款](条文补录101.lean#L63) · [第 68 条 · 罚款区间](数值规则.lean#L67) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L39) · [70](德州市养老服务条例.lean#L81) · [第 71 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 72 条 · 何时开始施行](条文补录14401.lean#L14) |
| [德州市制定地方性法规条例](原文/德州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691) | 73 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 5 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 9 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 协调关系核对](条文补录2701.lean#L38) · [第 13 条 · 主体许可行为](条文补录901.lean#L51) · [第 14 条 · 制定编制主体](条文补录2201.lean#L64) · [第 15 条 · 阶段义务](条文补录501.lean#L28) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 17 条 · 义务](行为规范001.lean#L186) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L67) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L104) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L110) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L124) · [第 29 条 · 过半数](条文补录101.lean#L77) · [第 30 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 31 条 · 条件义务](条文补录401.lean#L184) · [第 32 条 · 月数提前量核对](条文补录3201.lean#L26) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 34 条 · 可选议事与提交程序](条文补录3101.lean#L138) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 36 条 · 派员职责核对](条文补录2801.lean#L117) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 38 条 · 条件义务](条文补录401.lean#L197) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 40 条 · 阶段义务](条文补录501.lean#L41) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [42](德州市制定地方性法规条例.lean#L13) · [第 43 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 44 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 45 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 46 条 · 过半数](条文补录101.lean#L90) · [第 47 条 · 可选决策程序](条文补录3101.lean#L152) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 49 条 · 可选办理方式](条文补录3101.lean#L166) · [第 50 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 52 条 · 与字限定与同案行为核对](条文补录8101.lean#L56) · [第 53 条 · 并列行为核对](条文补录2301.lean#L54) · [第 54 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 55 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 56 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 57 条 · 对字限定与同案行为核对](条文补录8101.lean#L71) · [第 58 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 59 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 60 条 · 日数余量](条文补录001.lean#L215) · [第 61 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 62 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 64 条 · 及时办理](条文补录1201.lean#L104) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 66 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 67 条 · 择一事由和适用性核对](条文补录7901.lean#L30) · [第 68 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 69 条 · 决定审批主体](条文补录2201.lean#L77) · [第 70 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 71 条 · 过半数](条文补录101.lean#L105) · [第 72 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 73 条 · 何时开始施行](条文补录14201.lean#L14) |
| [德州市反餐饮浪费条例](原文/德州市反餐饮浪费条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635169a9b204b) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L262) · [3](德州市反餐饮浪费条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L193) · [第 6 条 · 义务](行为规范001.lean#L197) · [第 7 条 · 清单义务适用](条文补录2001.lean#L55) · [第 8 条 · 逐项禁令核对](条文补录4301.lean#L12) · [9](德州市反餐饮浪费条例.lean#L21) · [第 10 条 · 办理程度核对](条文补录2501.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L201) · [第 12 条 · 分句条件义务](条文补录601.lean#L131) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L85) · [第 14 条 · 各级职责](条文补录701.lean#L118) · [第 15 条 · 选项和权利分句分别核对](条文补录10301.lean#L12) · [第 16 条 · 并列义务](条文补录401.lean#L210) · [第 17 条 · 罚款区间](数值规则.lean#L80) · [第 18 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 20 条 · 何时开始施行](条文补录001.lean#L228) |
| [德州市引黄干渠保护条例](原文/德州市引黄干渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a11789705a6a) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [2](德州市引黄干渠保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 并列四项任务](条文补录1101.lean#L273) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 6 条 · 义务](行为规范001.lean#L265) · [第 7 条 · 条件义务](条文补录401.lean#L301) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 分项禁止](条文补录301.lean#L348) · [第 10 条 · 分句条件义务](条文补录601.lean#L157) · [11](德州市引黄干渠保护条例.lean#L22) · [第 12 条 · 义务](行为规范001.lean#L269) · [13](德州市引黄干渠保护条例.lean#L32) · [14](德州市引黄干渠保护条例.lean#L42) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 16 条 · 义务](行为规范001.lean#L273) · [第 17 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 18 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 19 条 · 义务](行为规范001.lean#L277) · [第 20 条 · 罚款区间](条文补录001.lean#L293) · [第 21 条 · 罚款区间](数值规则.lean#L121) · [22](德州市引黄干渠保护条例.lean#L52) · [第 23 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 24 条 · 何时开始施行](条文补录001.lean#L309) |
| [德州市扬尘污染防治条例](原文/德州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L395) · [3](德州市扬尘污染防治条例.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L299) · [第 5 条 · 义务](行为规范001.lean#L291) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [9](德州市扬尘污染防治条例.lean#L21) · [第 10 条 · 并列公开核对](条文补录2301.lean#L68) · [第 11 条 · 义务](行为规范001.lean#L295) · [第 12 条 · 分项义务](条文补录301.lean#L412) · [第 13 条 · 义务](行为规范001.lean#L299) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 15 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 16 条 · 清单义务适用](条文补录2001.lean#L83) · [第 17 条 · 清单义务适用](条文补录2001.lean#L97) · [18](德州市扬尘污染防治条例.lean#L37) · [第 19 条 · 清单义务适用](条文补录2001.lean#L111) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 21 条 · 清单义务适用](条文补录2001.lean#L125) · [第 22 条 · 并列行为核对](条文补录2301.lean#L82) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 24 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 27 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 29 条 · 按项核对办理规定](条文补录9301.lean#L97) · [第 30 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 32 条 · 义务](行为规范001.lean#L303) · [第 33 条 · 义务](行为规范001.lean#L307) · [第 34 条 · 条件许可行为](条文补录901.lean#L77) · [第 35 条 · 及时办理](条文补录1201.lean#L208) · [第 36 条 · 责任转致核对](条文补录3301.lean#L68) · [第 37 条 · 罚款区间](条文补录001.lean#L357) · [第 38 条 · 罚款区间](条文补录001.lean#L370) · [第 39 条 · 罚款区间](条文补录001.lean#L384) · [第 40 条 · 罚款区间](条文补录001.lean#L397) · [第 41 条 · 罚款区间](数值规则.lean#L134) · [第 42 条 · 罚款区间](条文补录001.lean#L410) · [43](德州市扬尘污染防治条例.lean#L51) · [44](德州市扬尘污染防治条例.lean#L62) |
| [德州市文明行为促进条例](原文/德州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f) | 41 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L431) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L129) · [第 7 条 · 义务](行为规范001.lean#L314) · [第 8 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 12 条 · 清单义务适用](条文补录2001.lean#L139) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L108) · [第 15 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 17 条 · 清单义务适用](条文补录2001.lean#L153) · [第 18 条 · 义务](行为规范001.lean#L318) · [第 19 条 · 分项义务](条文补录301.lean#L448) · [第 20 条 · 义务](行为规范001.lean#L322) · [第 21 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 22 条 · 并列两项任务](条文补录1101.lean#L312) · [第 23 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 25 条 · 鼓励事项](条文补录1501.lean#L180) · [第 26 条 · 如实提供](条文补录1201.lean#L221) · [第 27 条 · 组织开展活动](条文补录1701.lean#L194) · [第 28 条 · 并列义务](条文补录401.lean#L327) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 30 条 · 鼓励事项](条文补录1501.lean#L194) · [第 31 条 · 加强工作](条文补录1701.lean#L207) · [32](德州市文明行为促进条例.lean#L11) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [35](德州市文明行为促进条例.lean#L28) · [第 36 条 · 鼓励事项](条文补录1501.lean#L208) · [第 37 条 · 行使条件与完整事项](条文补录2101.lean#L116) · [第 38 条 · 责任转致核对](条文补录3301.lean#L82) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 41 条 · 何时开始施行](条文补录001.lean#L423) |
| [德州市文物保护条例](原文/德州市文物保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L469) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L121) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 8 条 · 义务](行为规范001.lean#L329) · [第 9 条 · 制定编制主体](条文补录2201.lean#L90) · [第 10 条 · 并列三项任务](条文补录1101.lean#L325) · [第 11 条 · 义务](行为规范001.lean#L333) · [第 12 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 13 条 · 普遍禁止](条文补录701.lean#L170) · [第 14 条 · 层级履行核对](条文补录4701.lean#L163) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L139) · [第 16 条 · 分项义务](条文补录301.lean#L485) · [第 17 条 · 禁止行为](条文补录001.lean#L436) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 分句条件禁止](条文补录601.lean#L183) · [第 20 条 · 条件义务](条文补录401.lean#L340) · [第 21 条 · 日数余量](条文补录001.lean#L457) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 24 条 · 并列四项任务](条文补录1101.lean#L338) · [第 25 条 · 层级履行核对](条文补录4701.lean#L178) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 27 条 · 依法履行事项核对](条文补录5501.lean#L12) · [第 28 条 · 办理程度核对](条文补录2501.lean#L78) · [第 29 条 · 并列三项任务](条文补录1101.lean#L351) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 32 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L259) · [第 34 条 · 义务](行为规范001.lean#L337) · [第 35 条 · 日数余量](条文补录001.lean#L475) · [第 36 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 37 条 · 责任转致核对](条文补录3301.lean#L96) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 罚款区间](数值规则.lean#L147) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L130) · [41](德州市文物保护条例.lean#L11) |
| [德州市烟花爆竹燃放管理条例](原文/德州市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40175787aafa0460d) | 23 | [1](德州市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L506) · [第 3 条 · 并列三项任务](条文补录1101.lean#L364) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [5](德州市烟花爆竹燃放管理条例.lean#L21) · [6](德州市烟花爆竹燃放管理条例.lean#L35) · [7](德州市烟花爆竹燃放管理条例.lean#L56) · [8](德州市烟花爆竹燃放管理条例.lean#L66) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 10 条 · 条件义务](条文补录401.lean#L353) · [11](德州市烟花爆竹燃放管理条例.lean#L77) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [13](德州市烟花爆竹燃放管理条例.lean#L87) · [14](德州市烟花爆竹燃放管理条例.lean#L97) · [15](德州市烟花爆竹燃放管理条例.lean#L107) · [16](德州市烟花爆竹燃放管理条例.lean#L118) · [第 17 条 · 主体权利行使](条文补录901.lean#L90) · [第 18 条 · 责任转致核对](条文补录3301.lean#L110) · [第 19 条 · 罚款区间](条文补录001.lean#L489) · [第 20 条 · 罚款区间](条文补录001.lean#L503) · [第 21 条 · 罚款区间](数值规则.lean#L160) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 23 条 · 何时开始施行](条文补录001.lean#L516) |
| [德州市燃气管理条例](原文/德州市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L183) · [4](德州市燃气管理条例.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L344) · [第 6 条 · 并列两项任务](条文补录1101.lean#L377) · [第 7 条 · 义务](行为规范001.lean#L348) · [第 8 条 · 条件禁止](条文补录401.lean#L366) · [第 9 条 · 工作日数余量](条文补录001.lean#L529) · [第 10 条 · 禁止](行为规范001.lean#L352) · [第 11 条 · 并列义务](条文补录401.lean#L379) · [第 12 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 14 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 15 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 16 条 · 并列五项任务](条文补录1101.lean#L390) · [第 17 条 · 阶段义务](条文补录501.lean#L93) · [第 18 条 · 征求职责核对](条文补录2801.lean#L169) · [第 19 条 · 义务](行为规范001.lean#L356) · [第 20 条 · 分项义务](条文补录301.lean#L523) · [第 21 条 · 义务](行为规范001.lean#L360) · [第 22 条 · 分句条件义务](条文补录601.lean#L222) · [第 23 条 · 义务](行为规范001.lean#L364) · [第 24 条 · 义务](行为规范001.lean#L368) · [第 25 条 · 条件义务](条文补录401.lean#L392) · [第 26 条 · 分项禁止](条文补录301.lean#L545) · [第 27 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 28 条 · 罚款区间](条文补录001.lean#L545) · [29](施行日期.lean#L1) |
| [德州市生活垃圾分类管理条例](原文/德州市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](德州市生活垃圾分类管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L75) · [第 6 条 · 参照依据与可比性记录](条文补录14802.lean#L10) · [第 7 条 · 分句条件义务](条文补录601.lean#L235) · [第 8 条 · 两项禁止](条文补录601.lean#L248) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 10 条 · 分项义务](条文补录301.lean#L30) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 12 条 · 分项义务](条文补录301.lean#L50) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 14 条 · 分项义务](条文补录301.lean#L71) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L116) · [第 16 条 · 并列三项任务](条文补录1101.lean#L403) · [第 17 条 · 村居委员会职责](条文补录701.lean#L196) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 19 条 · 会同办理](条文补录1201.lean#L234) · [第 20 条 · 统筹职责核对](条文补录2801.lean#L182) · [第 21 条 · 并列两项任务](条文补录1101.lean#L416) · [第 22 条 · 主体权利行使](条文补录901.lean#L103) · [第 23 条 · 公示公开要求](条文补录2401.lean#L24) · [第 24 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 26 条 · 何时开始施行](条文补录14201.lean#L31) |
| [德州市粮食生产促进条例](原文/德州市粮食生产促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba) | 46 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L570) · [3](德州市粮食生产促进条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L209) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L195) · [第 7 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 9 条 · 义务](行为规范001.lean#L375) · [第 10 条 · 条件义务](条文补录401.lean#L405) · [第 11 条 · 清单禁止适用](条文补录2001.lean#L167) · [第 12 条 · 条件义务](条文补录401.lean#L418) · [第 13 条 · 义务](行为规范001.lean#L379) · [第 14 条 · 禁止](行为规范001.lean#L383) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 16 条 · 加强工作](条文补录1701.lean#L220) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 18 条 · 阶段义务](条文补录501.lean#L106) · [第 19 条 · 并列四项任务](条文补录1101.lean#L429) · [第 20 条 · 会同办理](条文补录1201.lean#L247) · [第 21 条 · 义务](行为规范001.lean#L387) · [第 22 条 · 并列三项任务](条文补录1101.lean#L442) · [第 23 条 · 义务](行为规范001.lean#L391) · [第 24 条 · 义务](行为规范001.lean#L395) · [第 25 条 · 并列三项任务](条文补录1101.lean#L455) · [第 26 条 · 并列四项任务](条文补录1101.lean#L468) · [第 27 条 · 义务](行为规范001.lean#L399) · [第 28 条 · 义务](行为规范001.lean#L403) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 30 条 · 各级职责](条文补录701.lean#L222) · [第 31 条 · 并列三项任务](条文补录1101.lean#L481) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 33 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 34 条 · 并列三项任务](条文补录1101.lean#L494) · [第 35 条 · 义务](行为规范001.lean#L407) · [第 36 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 37 条 · 许可条件与方式](条文补录2101.lean#L129) · [第 38 条 · 各级职责](条文补录701.lean#L235) · [第 39 条 · 会同办理](条文补录1201.lean#L260) · [第 40 条 · 义务](行为规范001.lean#L411) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 42 条 · 并列两项任务](条文补录1101.lean#L507) · [第 43 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 44 条 · 条件许可行为](条文补录901.lean#L116) · [第 45 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 46 条 · 何时开始施行](条文补录001.lean#L560) |
| [德州市乐陵金丝小枣保护与发展条例](原文/德州市乐陵金丝小枣保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 并列四项任务](条文补录1101.lean#L13) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 禁止行为与对象同案核对](条文补录14803.lean#L12) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 16 条 · 数量下限](条文补录101.lean#L13) · [第 17 条 · 义务](行为规范001.lean#L28) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L32) · [第 21 条 · 义务](行为规范001.lean#L36) · [第 22 条 · 分句条件义务](条文补录601.lean#L14) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 25 条 · 并列四项任务](条文补录1101.lean#L26) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 27 条 · 义务](行为规范001.lean#L40) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 29 条 · 并列行为核对](条文补录2301.lean#L12) · [第 30 条 · 并列两项任务](条文补录1101.lean#L39) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 加强工作](条文补录1701.lean#L25) · [第 33 条 · 并列三项任务](条文补录1101.lean#L52) · [第 34 条 · 会同办理](条文补录1201.lean#L13) · [第 35 条 · 加强工作](条文补录1701.lean#L38) · [第 36 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 37 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 41 条 · 何时开始施行](条文补录001.lean#L14) |
| [德州市全民健身条例](原文/德州市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 6 条 · 各级职责](条文补录701.lean#L40) · [第 7 条 · 各级职责](条文补录701.lean#L53) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 9 条 · 并列三项任务](条文补录1101.lean#L117) · [第 10 条 · 义务](行为规范001.lean#L121) · [第 11 条 · 分项义务](条文补录301.lean#L141) · [第 12 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L125) · [第 14 条 · 依规办理核对](条文补录3801.lean#L12) · [第 15 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 16 条 · 期限余量](数值规则.lean#L39) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 18 条 · 分项义务](条文补录301.lean#L159) · [第 19 条 · 依指定依据办理](条文补录1201.lean#L65) · [第 20 条 · 提前量](条文补录101.lean#L37) · [第 21 条 · 鼓励事项](条文补录1501.lean#L40) · [第 22 条 · 义务](行为规范001.lean#L129) · [第 23 条 · 条件义务](条文补录401.lean#L67) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 26 条 · 鼓励事项](条文补录1501.lean#L54) · [第 27 条 · 鼓励事项](条文补录1501.lean#L68) · [第 28 条 · 数量下限](条文补录101.lean#L49) · [第 29 条 · 为字限定与同案行为核对](条文补录8101.lean#L41) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L54) · [第 31 条 · 并列行为核对](条文补录2301.lean#L26) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 33 条 · 普遍禁止](条文补录701.lean#L79) · [第 34 条 · 可选办理方式](条文补录3101.lean#L68) · [第 35 条 · 鼓励事项](条文补录1501.lean#L82) · [第 36 条 · 义务](行为规范001.lean#L133) · [第 37 条 · 并列义务](条文补录401.lean#L80) · [第 38 条 · 义务](行为规范001.lean#L137) · [第 39 条 · 并列三项任务](条文补录1101.lean#L130) · [第 40 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 42 条 · 鼓励事项](条文补录1501.lean#L96) · [第 43 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 44 条 · 何时开始施行](条文补录001.lean#L106) |
| [德州市城乡供水条例](原文/德州市城乡供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L278) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L43) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 7 条 · 并列三项任务](条文补录1101.lean#L247) · [第 8 条 · 组织开展活动](条文补录1701.lean#L129) · [第 9 条 · 并列义务](条文补录401.lean#L223) · [第 10 条 · 义务](行为规范001.lean#L208) · [第 11 条 · 普遍禁止](条文补录701.lean#L144) · [第 12 条 · 条件义务](条文补录401.lean#L236) · [第 13 条 · 规定要求核对](条文补录1401.lean#L52) · [第 14 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 15 条 · 条件义务](条文补录401.lean#L249) · [第 16 条 · 阶段义务](条文补录501.lean#L54) · [第 17 条 · 层级履行核对](条文补录4701.lean#L148) · [第 18 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 19 条 · 并列义务](条文补录401.lean#L262) · [第 20 条 · 清单义务适用](条文补录2001.lean#L69) · [第 21 条 · 义务](行为规范001.lean#L212) · [第 22 条 · 义务](行为规范001.lean#L216) · [第 23 条 · 义务](行为规范001.lean#L220) · [第 24 条 · 许可条件与依据](条文补录2101.lean#L77) · [第 25 条 · 签署事项核对](条文补录3001.lean#L25) · [第 26 条 · 分项义务](条文补录301.lean#L294) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 28 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L224) · [第 30 条 · 提前量](条文补录101.lean#L119) · [第 31 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 32 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 33 条 · 周期办理](条文补录1201.lean#L117) · [第 34 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L228) · [第 36 条 · 义务](行为规范001.lean#L232) · [第 37 条 · 义务](行为规范001.lean#L236) · [第 38 条 · 阶段义务](条文补录501.lean#L67) · [第 39 条 · 立即办理](条文补录1201.lean#L130) · [第 40 条 · 责任转致核对](条文补录3301.lean#L40) · [第 41 条 · 罚款区间](数值规则.lean#L95) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 44 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 45 条 · 何时开始施行](条文补录001.lean#L241) |
| [德州市城市绿化条例](原文/德州市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L315) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 7 条 · 可选办理方式](条文补录3101.lean#L180) · [第 8 条 · 权利和选项分句分别核对](条文补录10301.lean#L28) · [第 9 条 · 条件义务](条文补录401.lean#L275) · [第 10 条 · 比例下限](条文补录101.lean#L131) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L90) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 禁止行为与对象同案核对](条文补录7601.lean#L92) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 禁止](行为规范001.lean#L243) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L247) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 责任转致核对](条文补录3301.lean#L54) · [第 24 条 · 罚款区间](条文补录001.lean#L254) · [第 25 条 · 罚款区间](数值规则.lean#L108) · [第 26 条 · 何时开始施行](条文补录001.lean#L267) |
| [德州市大运河文化遗产保护传承利用条例](原文/德州市大运河文化遗产保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L331) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 按分工核对职责与协同记录](条文补录12601.lean#L59) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L86) · [第 7 条 · 鼓励事项](条文补录1501.lean#L152) · [第 8 条 · 加强工作](条文补录1701.lean#L142) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L254) · [第 11 条 · 义务](行为规范001.lean#L258) · [第 12 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 14 条 · 规定要求核对](条文补录1401.lean#L65) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 16 条 · 指导职责核对](条文补录2801.lean#L156) · [第 17 条 · 禁止分支的明文例外](条文补录11501.lean#L12) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L103) · [第 19 条 · 并列三项任务](条文补录1101.lean#L260) · [第 20 条 · 主体许可行为](条文补录901.lean#L64) · [第 21 条 · 会同办理](条文补录1201.lean#L143) · [第 22 条 · 会同办理](条文补录1201.lean#L156) · [第 23 条 · 会同办理](条文补录1201.lean#L169) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 25 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 26 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 29 条 · 会同办理](条文补录1201.lean#L182) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 31 条 · 会同办理](条文补录1201.lean#L195) · [第 32 条 · 与字限定与同案行为核对](条文补录8101.lean#L101) · [第 33 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 35 条 · 可选申请及提议](条文补录3101.lean#L208) · [第 36 条 · 何时开始施行](条文补录001.lean#L280) |
| [德州市扒鸡保护与发展条例](原文/德州市扒鸡保护与发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L284) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 9 条 · 分项义务](条文补录301.lean#L373) · [第 10 条 · 禁止行为](条文补录001.lean#L322) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 14 条 · 并列三项任务](条文补录1101.lean#L286) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L116) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 18 条 · 鼓励事项](条文补录1501.lean#L166) · [第 19 条 · 组织活动](条文补录1701.lean#L168) · [第 20 条 · 加强工作](条文补录1701.lean#L181) · [第 21 条 · 并列义务](条文补录401.lean#L314) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 23 条 · 限期指令核对](条文补录2601.lean#L12) · [第 24 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 26 条 · 何时开始施行](条文补录001.lean#L344) |

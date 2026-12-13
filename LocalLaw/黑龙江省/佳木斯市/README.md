# 佳木斯市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 407 / 407 个可计条号，其中 397 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [佳木斯市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d)

索引公布日 2025-03-27，施行日 2025-03-27。

> 第五十二条　列入常务委员会审议的法规案，因各方面对制定该法规案的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议。

[第 52 条 · 法规案终止审议的两条路径 · 查看 Lean 形式化](佳木斯市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规案终止审议的两条路径。重大分歧致搁置满两年，或暂不交付表决满两年且未重新列入议程，触发报告和终止审议 -/
def terminationTriggered (majorDisagreementStall voteDeferred relisted : Bool)
    (elapsedYears : Nat) : Bool :=
  decide (2 ≤ elapsedYears) && (majorDisagreementStall || (voteDeferred && !relisted))

theorem returnToAgendaPrecludesDeferredTermination (elapsedYears : Nat) :
    terminationTriggered false true true elapsedYears = false := by
  simp [terminationTriggered]

example : terminationTriggered false true false 2 = true := by decide
example : terminationTriggered true false false 1 = false := by decide
```

</details>

> 第五十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、常务委员会主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。

[第 59 条 · 重新提出后审议的机关 · 查看 Lean 形式化](佳木斯市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重新提出后审议的机关。表决未获通过且提案人认为必须制定的，可以依程序重新提出。市人民代表大会未通过的案应提请该大会审议决定 -/
def mustReferToCongress
    (failedFloorVote proposerDeemsNecessary resubmittedByProcedure failedAtCongress : Bool) : Bool :=
  failedFloorVote && proposerDeemsNecessary && resubmittedByProcedure && failedAtCongress

theorem failedCongressBillReturnsToCongress (resubmittedByProcedure : Bool) :
    mustReferToCongress true true resubmittedByProcedure true = resubmittedByProcedure := by
  simp [mustReferToCongress]

example : mustReferToCongress true true true true = true := by decide
example : mustReferToCongress true true true false = false := by decide
```

</details>

### [佳木斯市嘟噜河湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284)

索引公布日 2023-11-03，施行日 2024-01-01。

> 第十条　开展符合湿地保护要求的生态旅游、生态教育、自然体验等活动，应当符合湿地保护规划，不得改变湿地生态系统基本功能，不得超出资源的再生能力或者给野生动植物物种造成永久性损害，不得破坏野生动物的栖息环境。
> 湿地主管部门应当采取措施保护和营造鸟类繁殖、栖息环境。

[第 10 条 · 第一款中生态旅游、生态教育、自然体验等活动的规划要求 · 查看 Lean 形式化](佳木斯市嘟噜河湿地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中生态旅游、生态教育、自然体验等活动的规划要求。属于本款所列范围且符合湿地保护要求的活动，应当符合湿地保护规划。 -/
def satisfiesArticle10PlanningRule
    (coveredActivity meetsProtectionRequirements conformsToPlan : Bool) : Bool :=
  !(coveredActivity && meetsProtectionRequirements) || conformsToPlan

theorem requiresPlanConformity
    (coveredActivity meetsProtectionRequirements conformsToPlan : Bool)
    (hCovered : coveredActivity = true)
    (hProtection : meetsProtectionRequirements = true) :
    satisfiesArticle10PlanningRule coveredActivity meetsProtectionRequirements conformsToPlan =
      conformsToPlan := by
  simp [satisfiesArticle10PlanningRule, hCovered, hProtection]

example : satisfiesArticle10PlanningRule true true true = true := by decide
example : satisfiesArticle10PlanningRule true true false = false := by decide
example : satisfiesArticle10PlanningRule false true false = true := by decide
```

</details>

### [佳木斯市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288)

索引公布日 2022-12-28，施行日 2023-05-01。

> 第十七条　城市道路及其附属设施应当符合以下规定：
> （一）车行道和人行道路面平整，道路无障碍设施及路边石完好；
> （二）立交桥、人行过街天桥和地下通道设施完好；
> （三）依附道路设置的交通、电信、邮政、电力、消防、供水、排水、燃气、热力、环境卫生、公安交通、人防、园林、道路指示牌等各类设施，应当符合有关设置规范并保持完好、整洁。
> 前款道路设施出现损毁、移位或者丢失的，有关责任人应当及时维修、更换、清洗或者油饰。

[第 17 条 · 第二款道路设施维护义务 · 查看 Lean 形式化](佳木斯市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款道路设施维护义务。前款城市道路设施损毁、移位或者丢失的，有关责任人负有及时采取该款所列措施的义务 -/
inductive FacilityCondition where
  | damaged | displaced | missing | intact

def timelyFacilityActionRequired (covered : Bool) (condition : FacilityCondition) : Bool :=
  match condition with
  | .damaged | .displaced | .missing => covered
  | .intact => false

theorem listedFacilityIncidentRequiresTimelyAction (covered : Bool)
    (condition : FacilityCondition) (hCovered : covered = true)
    (hIncident : condition ≠ .intact) :
    timelyFacilityActionRequired covered condition = true := by
  cases condition with
  | damaged | displaced | missing => exact hCovered
  | intact => exact False.elim (hIncident rfl)

example : timelyFacilityActionRequired true .missing = true := rfl
example : timelyFacilityActionRequired false .damaged = false := rfl
example : timelyFacilityActionRequired true .intact = false := rfl
```

</details>

> 第三十六条　有下列行为之一的，由市容环境卫生行政主管部门按照以下规定处理：
> （一）违反本条例第二十条第二款规定，设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位的，责令停止违法行为、限期改正；逾期未改正或者继续违法行为的，处以每车位200元罚款；
> （二）违反本条例第二十条第三款规定，在人行道公共停车泊位经营性展示车辆或者长期停放车辆，妨碍他人使用的，责令限期改正；逾期未改正的，处以每车位200元罚款;
> （三）违反本条例第二十一条规定，架空管线不符合城市容貌标准或者在政府确定的主要街道、重点区域公共场所上空新建架空管线设施的，责令限期改正，可以处2000元以上10000元以下罚款；

[第 36 条 · 第一、二项公共停车泊位罚款 · 查看 Lean 形式化](佳木斯市城市市容和环境卫生管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项公共停车泊位罚款。仅在本条例罚则适用时计算。障碍侵占逾期未改正或继续违法可触发应处罚款，展示或长期停放妨碍他人使用则以逾期未改正为罚款条件，均按每车位二百元计 -/
inductive PublicParkingViolation where
  | obstruction
  | interferingDisplayOrLongStay

def publicParkingFine (localPenaltyApplies : Bool) (violation : PublicParkingViolation)
    (overdueUncorrected continuedViolation : Bool) (spaces : Nat) : Option Nat :=
  let trigger :=
    match violation with
    | .obstruction => overdueUncorrected || continuedViolation
    | .interferingDisplayOrLongStay => overdueUncorrected
  if localPenaltyApplies && trigger then some (spaces * 200) else none

theorem overduePublicParkingFineUsesSpaceCount (localPenaltyApplies overdueUncorrected
    continuedViolation : Bool) (violation : PublicParkingViolation) (spaces : Nat)
    (hLocal : localPenaltyApplies = true) (hOverdue : overdueUncorrected = true) :
    publicParkingFine localPenaltyApplies violation overdueUncorrected continuedViolation
      spaces = some (spaces * 200) := by
  cases violation <;> simp [publicParkingFine, hLocal, hOverdue]

example : publicParkingFine true .obstruction false true 3 = some 600 := rfl
example : publicParkingFine true .interferingDisplayOrLongStay false true 3 = none := rfl
example : publicParkingFine false .obstruction true true 3 = none := rfl
```

</details>

### [佳木斯市城市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73)

国家库镜像公布日 2024-11-06，施行日 2025-01-01。

> 第十九条　道路停车泊位位置和数量的设置规划应当由公安机关交通管理部门和城市管理综合执法部门依照各自管理权限，根据城市道路状况、区域停车需求、车辆通行条件和道路承载能力进行编制，依法履行相关法定程序后公布实施。
> 公安机关交通管理部门和城市管理综合执法部门应当对道路停车泊位每年开展至少一次的评估工作，根据道路交通条件和道路停车需求变化等情况及时对道路停车泊位进行调整，并向社会公示。
> 有下列情形之一的，应当撤除或者调整道路停车泊位：
> （一）道路交通状况发生变化，已影响车辆、行人正常通行的；
> （二）道路周边的公共停车场已能满足机动车停车需要的；
> （三）道路状态发生变化不适合停放车辆的；
> （四）应当撤除或者调整道路停车泊位的其他情形。

[第 19 条 · 道路停车泊位评估 · 查看 Lean 形式化](佳木斯市城市机动车停车条例.lean#L12)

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

> 第三十六条　本条例自2025年1月1日起施行。

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [佳木斯市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33)

索引公布日 2022-05-16，施行日 2022-08-01。

> 第二十四条　城市绿地养护管理责任人按下列规定确定：
> (一) 公共绿地、风景林地由城市绿化行政主管部门负责；
> (二) 街道绿化由城市绿化行政主管部门负责，沿街单位、商户和居民配合；
> (三) 生产绿地由经营单位负责；
> (四) 单位附属绿地由该单位负责；
> (五) 居住区附属绿地由业主委托的物业服务企业负责，未实行物业管理的由街道办事处（社区）或者镇政府负责，居住区内依法属于业主个人的绿地由业主负责；
> (六) 铁路、公路、水利管理范围内的防护等绿地，分别由铁路、公路和水行政主管部门负责，市政府对河道防护等绿地管理职责另有规定的除外；
> (七)建设工程范围内保留的绿地，在建设期间由建设单位负责。
> 前款规定以外的城市绿地，由城市绿化行政主管部门指定或委托的单位养护和管理。

[第 24 条 · 第五项居住区附属绿地养护责任 · 查看 Lean 形式化](佳木斯市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项居住区附属绿地养护责任。业主依法个人所有的绿地由业主负责，其余居住区附属绿地根据是否实行物业管理确定责任主体 -/
inductive ResidentialGreenSpaceManager where
  | owner
  | entrustedPropertyService
  | subdistrictCommunityOrTown

def residentialGreenSpaceManager (individuallyOwned underPropertyManagement : Bool) :
    ResidentialGreenSpaceManager :=
  if individuallyOwned then .owner
  else if underPropertyManagement then .entrustedPropertyService
  else .subdistrictCommunityOrTown

theorem privateResidentialGreenSpaceRemainsOwnerResponsibility
    (individuallyOwned underPropertyManagement : Bool) (hOwned : individuallyOwned = true) :
    residentialGreenSpaceManager individuallyOwned underPropertyManagement = .owner := by
  simp [residentialGreenSpaceManager, hOwned]

example : residentialGreenSpaceManager true true = .owner := rfl
example : residentialGreenSpaceManager false true = .entrustedPropertyService := rfl
example : residentialGreenSpaceManager false false = .subdistrictCommunityOrTown := rfl
```

</details>

### [佳木斯市文明祭祀条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6)

索引公布日 2026-09-23，施行日 2026-09-23。

> 第十条　在禁止区域内不得焚烧、抛撒各类祭祀用品。
> 禁止焚烧、抛撒的区域由市人民政府根据实际情况依法合理划定，并向社会公布；根据社会发展情况作出调整。

[第 10 条 · 第一款禁止区域内的行为 · 查看 Lean 形式化](佳木斯市文明祭祀条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款禁止区域内的行为。在划定的禁止区域内，焚烧或者抛撒祭祀用品均触发本款禁止 -/
inductive RitualAction where
  | burn | scatter | other

def ritualActionProhibited (inProhibitedArea : Bool) (action : RitualAction) : Bool :=
  match action with
  | .burn | .scatter => inProhibitedArea
  | .other => false

theorem eitherRitualActionInProhibitedArea (area : Bool) (action : RitualAction)
    (hArea : area = true) (hAction : action = .burn ∨ action = .scatter) :
    ritualActionProhibited area action = true := by
  cases hAction with
  | inl h => cases h; exact hArea
  | inr h => cases h; exact hArea

example : ritualActionProhibited true .scatter = true := rfl
example : ritualActionProhibited false .burn = false := rfl
example : ritualActionProhibited true .other = false := rfl
```

</details>

> 第十二条　制造、销售违反法律法规或者违背公序良俗的祭祀用品的，由民政部门会同市场监管部门依据相关法律法规处理。
> 祭祀用品仿制或者使用人民币图样的，依照人民币管理有关法律、行政法规给予处罚。

[第 12 条 · 第一款联合处理的触发条件 · 查看 Lean 形式化](佳木斯市文明祭祀条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款联合处理的触发条件。制造或者销售祭祀用品时，用品违法或者违背公序良俗的，由民政部门会同市场监管部门处理 -/
def jointHandlingRequired (manufactures sells unlawful contraryToPublicOrder : Bool) :
    Bool :=
  (manufactures || sells) && (unlawful || contraryToPublicOrder)

theorem jointHandlingForUnlawfulRitualGoods
    (manufactures sells unlawful contraryToPublicOrder : Bool)
    (hActivity : (manufactures || sells) = true)
    (hGoods : (unlawful || contraryToPublicOrder) = true) :
    jointHandlingRequired manufactures sells unlawful contraryToPublicOrder = true := by
  unfold jointHandlingRequired
  rw [hActivity, hGoods]
  rfl

example : jointHandlingRequired false true false true = true := rfl
example : jointHandlingRequired false false true true = false := rfl
example : jointHandlingRequired true true false false = false := rfl
```

</details>

### [佳木斯市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01)

索引公布日 2021-08-23，施行日 2021-10-01。

> 第八条　公民应当弘扬拥军优属的优良传统：
> （一）关爱烈士遗属、因公牺牲军人遗属和残疾军人；
> （二）尊重、宣扬军人功臣模范；
> （三）尊重、关爱军人及其家属；
> （四）积极为军人依法优先提供支持。

[第 8 条 · 第八条四项公民行为规范 · 查看 Lean 形式化](佳木斯市文明行为促进条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条四项公民行为规范。分别核验对规定遗属和残疾军人的关爱、对军人功臣模范的尊重与宣扬、对军人及其家属的尊重与关爱，以及积极提供依法优先的支持。 -/
def upholdsServiceMemberTradition
    (caresForListedSurvivorsAndDisabledMembers respectsAndPromotesRoleModels
      respectsAndCaresForMembersAndFamilies legalPriorityApplies
      activelyProvidesPrioritySupport : Bool) : Bool :=
  caresForListedSurvivorsAndDisabledMembers && respectsAndPromotesRoleModels &&
    respectsAndCaresForMembersAndFamilies &&
    (!legalPriorityApplies || activelyProvidesPrioritySupport)

theorem prioritySupportRequiredWhenApplicable (support : Bool) :
    upholdsServiceMemberTradition true true true true support = support := by
  cases support <;> rfl

example : upholdsServiceMemberTradition true true true false false = true := by decide
example : upholdsServiceMemberTradition true true true true false = false := by decide
```

</details>

> 第十条　在健康文明行为方面，遵守下列行为规范：
> （一）使用公筷公勺，定期消毒餐具；
> （二）咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时科学佩戴口罩；
> （三）履行传染病防治相关义务，主动配合执行预防、控制以及应急措施，如实提供有关情况；
> （四）文明就医，遵守各项诊疗服务制度，尊重和配合医护人员工作，通过合法途径解决医疗纠纷；
> （五）不强迫性劝酒、不拼酒、不酗酒；
> （六）不非法食用、买卖野生动物及其制品;
> （七）其他健康文明行为规范。

[第 10 条 · 第十条第五至七项节选 · 查看 Lean 形式化](佳木斯市文明行为促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第五至七项节选。禁止强迫性劝酒、拼酒、酗酒，以及非法食用或买卖野生动物及其制品，并须遵守其他健康文明行为规范。 -/
def observesSelectedHealthCivilityNorms
    (pressuresOthersToDrink competitiveDrinking excessiveDrinking
      illegalWildlifeConsumption illegalWildlifeTrade observesOtherNorms : Bool) : Bool :=
  !pressuresOthersToDrink && !competitiveDrinking && !excessiveDrinking &&
    !illegalWildlifeConsumption && !illegalWildlifeTrade && observesOtherNorms

theorem illegalTradeViolatesSelectedNorms (other : Bool) :
    observesSelectedHealthCivilityNorms false false false false true other = false := rfl

example : observesSelectedHealthCivilityNorms false false false false false true = true := by decide
example : observesSelectedHealthCivilityNorms true false false false false true = false := by decide
example : observesSelectedHealthCivilityNorms false false false false false false = false := by decide
```

</details>

> 第十二条　在生活文明行为方面，遵守下列行为规范：
> （一）装修装饰作业，使用电器、乐器或者进行其他娱乐、体育锻炼等活动，应当遵守有关规定，避免干扰周边居民正常生活；
> （二）不违反规定燃放烟花爆竹；
> （三）不在住宅小区楼道等公共区域堆放物品，不占用公共绿地，不在公共区域或者禁养区域饲养家禽和家畜；
> （四）不私接管线，不乱搭乱建，不进行影响楼体安全的装修；
> （五）不堵塞他人车库，不占用他人停车位，不占用、堵塞、封闭消防车通道；
> （六）不在室外摆放、悬挂有碍观瞻或者危害公共安全的物品；
> （七）不在建筑内的公用通道、楼梯间、安全出口等区域为电动车充电；
> （八）减少生活垃圾产生量，按规定分类投放；
> （九）文明饲养宠物，做好安全防护及防噪措施，不干扰他人正常生活，不携带犬只(导盲犬、搜救犬等工作犬除外)等宠物乘坐公共汽车、进入人员密集公共场所，不虐待、遗弃宠物；
> （十）携犬出户时挂犬牌、束犬链，主动清理犬只排泄物；
> （十一）抵制黄赌毒、封建迷信、邪教等活动；
> （十二）其他生活文明行为规范。

[第 12 条 · 第九项携带宠物 · 查看 Lean 形式化](佳木斯市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九项携带宠物。工作犬适用例外 -/
def petCarriageProhibited (onBus inCrowdedPublicPlace carryingPet exemptWorkingDog : Bool) : Bool :=
  (onBus || inCrowdedPublicPlace) && carryingPet && !exemptWorkingDog

theorem workingDogExempt (inCrowdedPublicPlace : Bool) :
    petCarriageProhibited true inCrowdedPublicPlace true true = false := by
  rfl

example : petCarriageProhibited false true true false = true := by decide
example : petCarriageProhibited true false true true = false := by decide
```

</details>

> 第三十条　违反本条例规定有下列行为之一的，由公安机关交通管理部门按照下列规定予以处罚：
> 擅自设置停车障碍，私占公共停车位的，责令限期清除；逾期不清除的，处200元罚款。
> 行人有不遵守交通标志、标线、信号灯、翻越护栏、不走人行横道等违反法律、法规、规章关于道路通行规定的行为的，处以警告或者20元罚款。

[第 30 条 · 第一类停车处罚 · 查看 Lean 形式化](佳木斯市文明行为促进条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一类停车处罚。擅设停车障碍私占公共停车位，责令限期清除，逾期未清除处二百元罚款 -/
def parkingFine (unauthorizedObstruction occupyingPublicSpace missedRemovalDeadline : Bool) : Option Nat :=
  if unauthorizedObstruction && occupyingPublicSpace && missedRemovalDeadline then
    some 200
  else
    none

theorem fineRequiresMissedRemovalDeadline (obstruction occupation : Bool)
    (h : parkingFine obstruction occupation false = some 200) : False := by
  cases obstruction <;> cases occupation <;> simp [parkingFine] at h

example : parkingFine true true true = some 200 := by decide
example : parkingFine true true false = none := by decide
```

</details>

### [佳木斯市物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f)

索引公布日 2024-07-01，施行日 2024-07-01。

> 第三十五条　物业服务企业在物业管理活动中服务行为不规范，违反有关法律、法规规定或者强制性标准，被行政机关作出行政处罚或者其他行政处理决定，或者经司法机关认定违法的行为，应当认定为失信行为，由市物业管理行政主管部门记入企业信用档案。

[第 35 条 · 第三十五条物业服务企业信用档案 · 查看 Lean 形式化](佳木斯市物业管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十五条物业服务企业信用档案。物业服务企业在物业管理活动中的服务行为不规范且违反法律、法规规定或者强制性标准，并受到行政处罚或其他行政处理，或者经司法机关认定违法时，认定为失信并由市物业管理行政主管部门记入企业信用档案。 -/
def propertyServiceDishonesty
    (isPropertyServiceEnterprise duringPropertyManagement irregularService
      violatesLawOrRegulation violatesMandatoryStandard administrativePenalty
      otherAdministrativeDisposition judicialFindingOfIllegality : Bool) : Bool :=
  isPropertyServiceEnterprise && duringPropertyManagement && irregularService &&
    (violatesLawOrRegulation || violatesMandatoryStandard) &&
    (administrativePenalty || otherAdministrativeDisposition || judicialFindingOfIllegality)

def requiresMunicipalCreditEntry
    (isPropertyServiceEnterprise duringPropertyManagement irregularService
      violatesLawOrRegulation violatesMandatoryStandard administrativePenalty
      otherAdministrativeDisposition judicialFindingOfIllegality : Bool) : Bool :=
  propertyServiceDishonesty isPropertyServiceEnterprise duringPropertyManagement
    irregularService violatesLawOrRegulation violatesMandatoryStandard administrativePenalty
    otherAdministrativeDisposition judicialFindingOfIllegality

theorem judicialFindingTriggersCreditEntry :
    requiresMunicipalCreditEntry true true true true false false false true = true := rfl

example : requiresMunicipalCreditEntry true true true false true false true false = true := by decide
example : requiresMunicipalCreditEntry true true true true true false false false = false := by decide
```

</details>

> 第四十六条　物业管理区域内不得有下列车辆停放行为：
> （一）占用公共绿地、公共健身娱乐场地；
> （二）堵塞安全出口、疏散通道、消防车通道和其他机动车通道；
> （三）影响其他车辆和行人通行；
> （四）停放工程车辆和大中型客货车辆，但因公安、消防、抢险、救护等特殊车辆执行公务以及工程建设、设施设备维修等确需停放的临时停车除外。
> 物业服务企业应当履行车辆停放管理义务，并加强巡查，及时督促违反规定停放的车辆驶离；督促无效的，应当及时报告有关行政主管部门，相关部门应当及时依法处理。

[第 46 条 · 第一款第四项 · 查看 Lean 形式化](佳木斯市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第四项。确需临时停放的公务车辆、工程建设或维修车辆适用例外 -/
def largeVehicleParkingProhibited
    (inManagedArea coveredVehicle temporaryNecessary officialDuty constructionOrRepair : Bool) : Bool :=
  inManagedArea && coveredVehicle &&
    !(temporaryNecessary && (officialDuty || constructionOrRepair))

theorem temporaryOfficialParkingExempt (constructionOrRepair : Bool) :
    largeVehicleParkingProhibited true true true true constructionOrRepair = false := by
  rfl

example : largeVehicleParkingProhibited true true false true false = true := by decide
example : largeVehicleParkingProhibited true true true false true = false := by decide
```

</details>

> 第四十九条　物业管理区域内规划用于停放机动车辆的车库、车位所有权和使用权归属，由建设单位与物业买受人通过出售、附赠或者出租等方式约定，并优先满足业主的停车需求。

[第 49 条 · 第四十九条物业管理区域内规划机动车库、车位 · 查看 Lean 形式化](佳木斯市物业管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十九条物业管理区域内规划机动车库、车位。由建设单位与物业买受人通过出售、附赠、出租等方式约定车库、车位的所有权和使用权归属，并优先满足业主停车需求。 -/
def plannedParkingAllocationComplies
    (inManagedArea plannedForMotorVehicles rightsAgreedByDeveloperAndBuyer
      ownersParkingNeedsPrioritized : Bool) : Bool :=
  !(inManagedArea && plannedForMotorVehicles) ||
    (rightsAgreedByDeveloperAndBuyer && ownersParkingNeedsPrioritized)

theorem agreementDoesNotRemoveOwnerPriority (ownerPriority : Bool) :
    plannedParkingAllocationComplies true true true ownerPriority = ownerPriority := rfl

example : plannedParkingAllocationComplies true true true true = true := by decide
example : plannedParkingAllocationComplies true true true false = false := by decide
example : plannedParkingAllocationComplies true true false true = false := by decide
```

</details>

> 第六十六条　违反本条例规定，建设单位、物业服务企业、业主委员会未报送备案或者变更备案事项的，由备案实施机关责令限期报送备案，给予警告，可以并处2千元以上5千元以下罚款。
> 建设单位、物业服务企业、业主委员会违反本条例规定，隐瞒有关情况或者提供虚假资料报送备案的，由备案实施机关责令限期提供真实材料，给予警告，可以并处5千元以上1万元以下罚款。

[第 66 条 · 两款罚款幅度 · 查看 Lean 形式化](佳木斯市物业管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两款罚款幅度。对未备案及隐瞒或提交虚假资料分别设置可并处的罚款区间 -/
def filingFineAllowed (falseOrConcealedFiling : Bool) (amount : Nat) : Prop :=
  if falseOrConcealedFiling then 5000 ≤ amount ∧ amount ≤ 10000
  else 2000 ≤ amount ∧ amount ≤ 5000

theorem filingFineRangesIntersectAt5000 (amount : Nat)
    (missing : filingFineAllowed false amount) (falseFiling : filingFineAllowed true amount) :
    amount = 5000 :=
  Nat.le_antisymm missing.2 falseFiling.1

example : filingFineAllowed false 5000 ∧ filingFineAllowed true 5000 := by
  unfold filingFineAllowed
  decide

example : ¬ filingFineAllowed true 4999 := by
  unfold filingFineAllowed
  decide
```

</details>

### [佳木斯市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c)

索引公布日 2018-12-27，施行日 2019-01-01。

> 第十二条　电梯使用管理单位按照下列规定确定:
> （一）电梯安装后尚未移交的，项目建设单位为使用管理单位；
> （二）委托物业服务企业或者其他单位管理的，受委托人为使用管理单位；
> （三）自行管理电梯的，所有权人为使用管理单位；多个所有权人共有的，应当书面约定其中一个为使用管理单位，其他共有人承担连带安全管理责任；
> （四）出租、出借配有电梯场所的，合同中应约定使用管理单位;未约定或者约定不明的，出租、出借单位为使用管理单位。
> 无法确定使用管理单位的，由电梯所在地的县（市、区）人民政府组织有关部门协调相关单位和个人落实使用管理单位。
> 未明确使用管理单位的电梯不得投入使用。

[第 12 条 · 第四项出租、出借场所的管理单位 · 查看 Lean 形式化](佳木斯市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项出租、出借场所的管理单位。合同约定明确时从约定，未约定或约定不明时由出租、出借单位负责 -/
inductive ManagementAgreement (UnitId : Type) where
  | unstated
  | unclear
  | specified (manager : UnitId)

def leasedElevatorManager {UnitId : Type} (provider : UnitId)
    (agreement : ManagementAgreement UnitId) : UnitId :=
  match agreement with
  | .unstated | .unclear => provider
  | .specified manager => manager

theorem lessorManagesWithoutClearAgreement {UnitId : Type} (provider : UnitId)
    (agreement : ManagementAgreement UnitId)
    (h : agreement = .unstated ∨ agreement = .unclear) :
    leasedElevatorManager provider agreement = provider := by
  rcases h with h | h <;> subst agreement <;> rfl

example : leasedElevatorManager 4 .unclear = 4 := rfl
example : leasedElevatorManager 4 (.specified 7) ≠ 4 := by decide
```

</details>

> 第二十二条　检验检测机构发现下列情形之一的，应当立即报告特种设备安全监督管理部门：
> （一）电梯存在严重事故隐患的；
> （二）电梯经监督检验或者定期检验不合格，在规定期限内没有整改继续使用的；
> （三）超过电梯安全检验合格有效期，使用管理单位未申请定期检验继续使用的；
> （四）从事电梯安装、改造、修理、维护保养的施工作业人员未依法取得相应资格的。

[第 22 条 · 第二、三项检验检测机构的报告义务 · 查看 Lean 形式化](佳木斯市电梯安全条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二、三项检验检测机构的报告义务。检验检测机构发现检验不合格、限期未整改且继续使用，或者发现合格有效期已过、未申请定期检验且继续使用，应立即报告主管部门 -/
def immediateInspectionReport (continuedUse failedInspection notRectifiedInTime
    validityExpired noApplication : Prop) : Prop :=
  continuedUse ∧ ((failedInspection ∧ notRectifiedInTime) ∨
    (validityExpired ∧ noApplication))

theorem continuingUseUnderInspectionConditionsRequiresReport
    (continuedUse failedInspection notRectifiedInTime validityExpired noApplication : Prop)
    (hUse : continuedUse)
    (hFailure : failedInspection → notRectifiedInTime)
    (hExpired : validityExpired → noApplication)
    (hInspection : failedInspection ∨ validityExpired) :
    immediateInspectionReport continuedUse failedInspection notRectifiedInTime
      validityExpired noApplication := by
  refine ⟨hUse, ?_⟩
  rcases hInspection with hFailed | hPast
  · exact Or.inl ⟨hFailed, hFailure hFailed⟩
  · exact Or.inr ⟨hPast, hExpired hPast⟩

example : immediateInspectionReport True False False True True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩
example : ¬ immediateInspectionReport True True False True False := by
  unfold immediateInspectionReport
  decide
```

</details>

### [佳木斯市红色文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731)

索引公布日 2023-12-25，施行日 2024-03-01。

> 第三条　本条例所称的红色文化资源，是指新民主主义革命时期以来，中国共产党团结带领各族人民进行重要历史活动所遗留的，具有重要历史价值、文化价值、纪念意义、教育意义的下列物质资源和精神资源：
> （一）重要机构、会议、事件、战斗的旧址或者遗址；
> （二）重要人物和具有重要影响的英雄烈士的故居、旧居、活动地、墓地和殉难地；
> （三）烈士陵园、纪念堂馆、碑、塔、雕塑、公园、广场等纪念设施或者场所；
> （四）重要档案、文献、手稿、实物、口述历史记录、回忆记录、声像资料等可移动资源；
> （五）与红色文化相关的具有先进性和代表性的文艺作品、人物事迹、革命精神、光荣传统、东北抗联精神和北大荒精神等红色文化精神资源。

[第 3 条 · 第三条及各项所列类别 · 查看 Lean 形式化](佳木斯市红色文化资源保护利用条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条及各项所列类别。资源须源自新民主主义革命时期以来党团结带领各族人民开展的重要历史活动，并具原文列明的价值和意义，且属于所列物质或精神资源类别。 -/
inductive ResourceCategory where
  | historicSite | personOrMartyrSite | memorial | movableMaterial | redCultureSpirit | outside
  deriving DecidableEq

def isRedCultureResource
    (fromRelevantHistoricalActivity hasHistoricalValue hasCulturalValue
      hasCommemorativeSignificance hasEducationalSignificance : Bool)
    (category : ResourceCategory) : Bool :=
  fromRelevantHistoricalActivity && hasHistoricalValue && hasCulturalValue &&
    hasCommemorativeSignificance && hasEducationalSignificance &&
    decide (category ≠ .outside)

theorem memorialNeedsHistoricalOrigin (h c m e : Bool) :
    isRedCultureResource false h c m e .memorial = false := rfl

example : isRedCultureResource true true true true true .movableMaterial = true := by decide
example : isRedCultureResource true true true true true .outside = false := by decide
example : isRedCultureResource true true false true true .memorial = false := by decide
```

</details>

> 第十六条　不可移动红色文化资源自公布之日起一年内，由所在地县（市、区）人民政府合理划定建设控制地带并向社会公布。
> 建设控制地带内禁止以下行为：
> （一）建设污染不可移动红色文化资源及其环境的设施；
> （二）存放易燃、易爆、易腐蚀等危及不可移动红色文化资源安全的物品；
> （三）其他可能影响不可移动红色文化资源安全及其环境的活动。

[第 16 条 · 第一款 · 查看 Lean 形式化](佳木斯市红色文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。政府自不可移动资源公布之日起一年内划定建设控制地带并公布 -/
def controlZoneDutyMet (designatedByDeadline publishedByDeadline : Bool) : Bool :=
  designatedByDeadline && publishedByDeadline

theorem designationAloneInsufficient
    (designatedByDeadline : Bool) :
    controlZoneDutyMet designatedByDeadline false = false := by
  simp [controlZoneDutyMet]

example : controlZoneDutyMet true true = true := by decide
example : controlZoneDutyMet false true = false := by decide
```

</details>

> 第十七条　建设工程选址，应当尽可能避开不可移动红色文化资源，因特殊情况不能避开的，应当尽可能实施原址保护。
> 因重大公共利益需要无法实施原址保护，必须迁移异地保护或者拆除的，应当依法履行审批程序，所需费用由建设单位列入建设工程预算。

[第 17 条 · 第二款 · 查看 Lean 形式化](佳木斯市红色文化资源保护利用条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。重大公共利益需要且无法原址保护而必须迁移保护或拆除的，建设单位应列预算并依法报批 -/
def relocationProcedureMet
    (majorPublicInterest originalSiteProtectionImpossible relocationOrRemovalRequired
     approvalProcedureFollowed costsBudgeted : Bool) : Bool :=
  !(majorPublicInterest && originalSiteProtectionImpossible && relocationOrRemovalRequired) ||
    (approvalProcedureFollowed && costsBudgeted)

theorem approvalAloneInsufficient :
    relocationProcedureMet true true true true false = false := rfl

example : relocationProcedureMet true true true true true = true := by decide
example : relocationProcedureMet true true true false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [佳木斯市人民代表大会及其常务委员会立法条例](原文/佳木斯市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 16 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 19 条 · 义务](行为规范001.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L16) · [第 21 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 28 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 派员职责核对](条文补录2801.lean#L13) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 35 条 · 过半数](条文补录101.lean#L13) · [第 36 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 37 条 · 条件义务](条文补录401.lean#L41) · [第 38 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 39 条 · 制定编制主体](条文补录2201.lean#L12) · [第 40 条 · 制定编制主体](条文补录2201.lean#L25) · [第 41 条 · 派员职责核对](条文补录2801.lean#L26) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 43 条 · 阶段义务](条文补录501.lean#L15) · [第 44 条 · 条件义务](条文补录401.lean#L54) · [第 45 条 · 条件义务](条文补录401.lean#L67) · [第 46 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 47 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 48 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 49 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 50 条 · 过半数](条文补录101.lean#L26) · [第 51 条 · 可选办理方式](条文补录3101.lean#L54) · [52](佳木斯市人民代表大会及其常务委员会立法条例.lean#L11) · [第 53 条 · 报告报送要求](条文补录2401.lean#L11) · [第 54 条 · 及时办理](条文补录1201.lean#L13) · [第 55 条 · 期限余量](数值规则.lean#L11) · [第 56 条 · 直接负责事项](条文补录801.lean#L11) · [第 57 条 · 并列行为核对](条文补录2301.lean#L12) · [第 58 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [59](佳木斯市人民代表大会及其常务委员会立法条例.lean#L27) · [第 60 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 61 条 · 条件义务](条文补录401.lean#L80) · [第 62 条 · 义务](行为规范001.lean#L20) · [第 63 条 · 并列原则核对](条文补录1401.lean#L13) · [第 64 条 · 职责分工事项](条文补录801.lean#L26) · [第 65 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 66 条 · 办理管理主体](条文补录2201.lean#L38) · [第 67 条 · 条件义务](条文补录401.lean#L93) · [第 68 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 69 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 70 条 · 条件义务](条文补录401.lean#L106) · [第 71 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 72 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 73 条 · 决定审批主体](条文补录2201.lean#L51) · [第 74 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 75 条 · 过半数](条文补录101.lean#L41) · [第 76 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 77 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 78 条 · 何时开始施行](条文补录14201.lean#L14) |
| [佳木斯市嘟噜河湿地保护条例](原文/佳木斯市嘟噜河湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf098b6407284) | 18 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 7 条 · 义务](行为规范001.lean#L35) · [第 8 条 · 义务](行为规范001.lean#L39) · [第 9 条 · 义务](行为规范001.lean#L43) · [10](佳木斯市嘟噜河湿地保护条例.lean#L11) · [第 11 条 · 分项禁止](条文补录301.lean#L14) · [第 12 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L47) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 15 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 16 条 · 程度条件与前段情形分开核对](条文补录12501.lean#L12) · [第 17 条 · 法律法规转致](条文补录1001.lean#L13) · [第 18 条 · 何时开始施行](条文补录001.lean#L14) |
| [佳木斯市城市市容和环境卫生管理条例](原文/佳木斯市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 并列两项任务](条文补录1101.lean#L26) · [第 9 条 · 条件许可行为](条文补录901.lean#L12) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [第 11 条 · 加强工作](条文补录1701.lean#L12) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 14 条 · 条件义务](条文补录401.lean#L119) · [第 15 条 · 分句条件义务](条文补录601.lean#L14) · [第 16 条 · 并列行为核对](条文补录2301.lean#L26) · [17](佳木斯市城市市容和环境卫生管理条例.lean#L11) · [第 18 条 · 禁止](行为规范001.lean#L58) · [第 19 条 · 层级履行核对](条文补录4701.lean#L13) · [第 20 条 · 普遍禁止](条文补录701.lean#L14) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 禁止](行为规范001.lean#L62) · [第 23 条 · 禁止分支的明文例外](条文补录11501.lean#L30) · [第 24 条 · 条件许可行为](条文补录901.lean#L25) · [第 25 条 · 及时办理](条文补录1201.lean#L26) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 及时办理](条文补录1201.lean#L39) · [第 29 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 30 条 · 并列义务](条文补录401.lean#L132) · [第 31 条 · 义务](行为规范001.lean#L66) · [第 32 条 · 义务](行为规范001.lean#L70) · [第 33 条 · 标准规范核对](条文补录1401.lean#L39) · [第 34 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L74) · [36](佳木斯市城市市容和环境卫生管理条例.lean#L40) · [第 37 条 · 法律法规转致](条文补录1001.lean#L26) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 39 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 40 条 · 何时开始施行](条文补录001.lean#L27) |
| [佳木斯市城市机动车停车条例](原文/佳木斯市城市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193667583f11b73) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 直接负责事项](条文补录801.lean#L56) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L81) · [第 9 条 · 义务](行为规范001.lean#L85) · [第 10 条 · 义务](行为规范001.lean#L89) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L40) · [第 13 条 · 限定方式与选择办理](条文补录13801.lean#L28) · [第 14 条 · 鼓励事项](条文补录1501.lean#L12) · [第 15 条 · 周期办理](条文补录1201.lean#L52) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L27) · [第 17 条 · 选项中的两项关联记录](条文补录14802.lean#L12) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [19](佳木斯市城市机动车停车条例.lean#L12) · [第 20 条 · 阶段义务](条文补录501.lean#L41) · [第 21 条 · 制定文件](条文补录1601.lean#L25) · [第 22 条 · 完整前件与可选分支](条文补录14801.lean#L11) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 25 条 · 加强工作](条文补录1701.lean#L25) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 禁止行为](条文补录001.lean#L40) · [第 29 条 · 分项义务](条文补录301.lean#L37) · [第 30 条 · 数量上限](条文补录101.lean#L54) · [第 31 条 · 条件许可行为](条文补录901.lean#L38) · [第 32 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 33 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L12) · [36](施行日期.lean#L1) |
| [佳木斯市城市绿化条例](原文/佳木斯市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L96) · [第 7 条 · 主体许可行为](条文补录901.lean#L51) · [第 8 条 · 并列两项任务](条文补录1101.lean#L52) · [第 9 条 · 并列义务](条文补录401.lean#L158) · [第 10 条 · 条件义务](条文补录401.lean#L171) · [第 11 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L100) · [第 15 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 16 条 · 并列行为核对](条文补录2301.lean#L54) · [第 17 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 18 条 · 义务](行为规范001.lean#L104) · [第 19 条 · 义务](行为规范001.lean#L108) · [第 20 条 · 阶段义务](条文补录501.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L112) · [第 22 条 · 分项义务](条文补录301.lean#L58) · [第 23 条 · 层级履行核对](条文补录4701.lean#L28) · [24](佳木斯市城市绿化条例.lean#L11) · [第 25 条 · 并列两项任务](条文补录1101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L116) · [第 27 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 28 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 29 条 · 禁止](行为规范001.lean#L120) · [第 30 条 · 禁止](行为规范001.lean#L124) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 32 条 · 禁止行为](条文补录001.lean#L63) · [第 33 条 · 倍数罚款](条文补录101.lean#L65) · [第 34 条 · 罚款区间](条文补录001.lean#L83) · [第 35 条 · 罚款区间](数值规则.lean#L24) · [第 36 条 · 法律法规转致](条文补录1001.lean#L39) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L28) |
| [佳木斯市文明祭祀条例](原文/佳木斯市文明祭祀条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143985d3512e6) | 19 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 4 条 · 鼓励事项](条文补录1501.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L86) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 义务](行为规范001.lean#L131) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L39) · [10](佳木斯市文明祭祀条例.lean#L11) · [第 11 条 · 及时办理](条文补录1201.lean#L65) · [12](佳木斯市文明祭祀条例.lean#L36) · [第 13 条 · 罚款区间](数值规则.lean#L37) · [第 14 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L29) · [第 15 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 16 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 17 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 18 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 19 条 · 何时开始施行](条文补录14201.lean#L42) |
| [佳木斯市文明行为促进条例](原文/佳木斯市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L78) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L40) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 7 条 · 义务](行为规范001.lean#L138) · [8](佳木斯市文明行为促进条例.lean#L68) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [10](佳木斯市文明行为促进条例.lean#L92) · [第 11 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L12) · [12](佳木斯市文明行为促进条例.lean#L11) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L63) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 17 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 层级履行核对](条文补录4701.lean#L58) · [第 20 条 · 并列四项任务](条文补录1101.lean#L78) · [第 21 条 · 并列三项任务](条文补录1101.lean#L91) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 分句条件义务](条文补录601.lean#L53) · [第 26 条 · 社会公开](条文补录1201.lean#L78) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 罚款区间](数值规则.lean#L51) · [第 29 条 · 罚款区间](条文补录001.lean#L96) · [30](佳木斯市文明行为促进条例.lean#L38) · [第 31 条 · 罚款区间](条文补录001.lean#L109) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 33 条 · 法律法规转致](条文补录1001.lean#L52) · [第 34 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 35 条 · 何时开始施行](条文补录14201.lean#L56) |
| [佳木斯市物业管理条例](原文/佳木斯市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f) | 72 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 7 条 · 义务](行为规范001.lean#L145) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 9 条 · 条件禁止](条文补录401.lean#L184) · [第 10 条 · 义务](行为规范001.lean#L149) · [第 11 条 · 义务](行为规范001.lean#L153) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 14 条 · 及时办理](条文补录1201.lean#L91) · [第 15 条 · 日数余量](条文补录001.lean#L124) · [第 16 条 · 日数余量](条文补录001.lean#L137) · [第 17 条 · 可选组织及规划](条文补录3101.lean#L68) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 19 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 20 条 · 组织实施主体](条文补录2201.lean#L64) · [第 21 条 · 日数余量](条文补录001.lean#L151) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 23 条 · 书面方式](条文补录1201.lean#L104) · [第 24 条 · 日数余量](条文补录001.lean#L175) · [第 25 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 26 条 · 分句条件义务](条文补录601.lean#L79) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 28 条 · 并列行为核对](条文补录2301.lean#L68) · [第 29 条 · 期限余量](数值规则.lean#L64) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 31 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 32 条 · 日数余量](条文补录001.lean#L188) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 34 条 · 义务](行为规范001.lean#L157) · [35](佳木斯市物业管理条例.lean#L66) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 37 条 · 分句条件义务](条文补录601.lean#L105) · [第 38 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 39 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 40 条 · 日数余量](条文补录001.lean#L205) · [第 41 条 · 条件许可行为](条文补录901.lean#L64) · [第 42 条 · 会同办理](条文补录1201.lean#L117) · [第 43 条 · 制定编制主体](条文补录2201.lean#L77) · [第 44 条 · 义务](行为规范001.lean#L161) · [第 45 条 · 分项禁止](条文补录301.lean#L95) · [46](佳木斯市物业管理条例.lean#L11) · [第 47 条 · 阶段义务](条文补录501.lean#L67) · [第 48 条 · 阶段义务](条文补录501.lean#L80) · [49](佳木斯市物业管理条例.lean#L93) · [第 50 条 · 并列行为核对](条文补录2301.lean#L82) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 52 条 · 并列原则核对](条文补录1401.lean#L52) · [第 53 条 · 分项义务](条文补录301.lean#L120) · [第 54 条 · 分项义务](条文补录301.lean#L142) · [第 55 条 · 分项义务](条文补录301.lean#L164) · [第 56 条 · 分项义务](条文补录301.lean#L187) · [第 57 条 · 义务](行为规范001.lean#L165) · [第 58 条 · 决定审批主体](条文补录2201.lean#L90) · [第 59 条 · 制定文件](条文补录1601.lean#L64) · [第 60 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 61 条 · 在字限定与同案行为核对](条文补录8101.lean#L56) · [第 62 条 · 及时办理](条文补录1201.lean#L130) · [第 63 条 · 层级职责核对](条文补录4701.lean#L73) · [第 64 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [第 65 条 · 任一情形](条文补录001.lean#L225) · [66](佳木斯市物业管理条例.lean#L33) · [第 67 条 · 罚款区间](条文补录001.lean#L241) · [第 68 条 · 罚款区间](条文补录001.lean#L256) · [第 69 条 · 罚款区间](条文补录001.lean#L273) · [第 70 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 71 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 72 条 · 何时开始施行](条文补录14201.lean#L70) |
| [佳木斯市电梯安全条例](原文/佳木斯市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682742b283013c) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L210) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 6 条 · 义务](行为规范001.lean#L172) · [第 7 条 · 鼓励事项](条文补录1501.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L176) · [第 9 条 · 分项义务](条文补录301.lean#L227) · [第 10 条 · 条件义务](条文补录401.lean#L197) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [12](佳木斯市电梯安全条例.lean#L11) · [第 13 条 · 数量下限](条文补录101.lean#L79) · [第 14 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [第 16 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 18 条 · 日数余量](条文补录001.lean#L290) · [第 19 条 · 分项义务](条文补录301.lean#L245) · [第 20 条 · 分项禁止](条文补录301.lean#L264) · [第 21 条 · 期限余量](数值规则.lean#L77) · [22](佳木斯市电梯安全条例.lean#L42) · [第 23 条 · 数量下限](条文补录101.lean#L100) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 25 条 · 立即办理](条文补录1201.lean#L143) · [第 26 条 · 义务](行为规范001.lean#L180) · [第 27 条 · 明列前提下的责令事项及前提核对](条文补录17101.lean#L11) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 29 条 · 任一情形](条文补录001.lean#L304) · [第 30 条 · 任一情形](条文补录001.lean#L319) · [第 31 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 32 条 · 任一情形](条文补录001.lean#L338) · [第 33 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 34 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 35 条 · 何时开始施行](条文补录14201.lean#L84) |
| [佳木斯市红色文化资源保护利用条例](原文/佳木斯市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0ac846e42731) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [3](佳木斯市红色文化资源保护利用条例.lean#L59) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录4801.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L187) · [第 10 条 · 并列两项任务](条文补录1101.lean#L104) · [第 11 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 12 条 · 登记备案要求](条文补录2401.lean#L24) · [第 13 条 · 报请批准或通过与结果记录](条文补录11601.lean#L30) · [第 14 条 · 普遍禁止](条文补录701.lean#L79) · [第 15 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [16](佳木斯市红色文化资源保护利用条例.lean#L11) · [17](佳木斯市红色文化资源保护利用条例.lean#L31) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 20 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 21 条 · 并列原则核对](条文补录1401.lean#L65) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 23 条 · 义务](行为规范001.lean#L191) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 25 条 · 加强工作](条文补录1701.lean#L64) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 27 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 28 条 · 鼓励事项](条文补录1501.lean#L68) · [第 29 条 · 义务](行为规范001.lean#L195) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 31 条 · 罚款区间](数值规则.lean#L92) · [第 32 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 何时开始施行](条文补录001.lean#L354) |

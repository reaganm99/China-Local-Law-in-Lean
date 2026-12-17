# 乌鲁木齐市地方性法规

[返回新疆维吾尔自治区](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 42 件**　共归档 42 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 1,443 / 1,443 个可计条号，其中 1,403 条涉及具体规则，另有 40 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [乌鲁木齐市人大常委会讨论、决定重大事项](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f)

国家库快照版本 2c90e5b96c128b4c016d6b93c2a52c3f。

> 第九条　市人大常委会闭会期间急需处理的重大事项，可由常委会主任会议讨论，向有关部门提出处理意见，并由主任会议向下次常委会会议报告，由常委会确认。

[第 9 条 · 常委会闭会期间急需处理的重大事项 · 查看 Lean 形式化](乌鲁木齐市人大常委会讨论、决定重大事项.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会闭会期间急需处理的重大事项。主任会议可讨论并提出处理意见，向下次常委会会议报告，由常委会确认。 -/
def mayDiscuss (majorIssue inRecess urgent : Bool) : Bool :=
  majorIssue && inRecess && urgent

def followUpCompleted (reportedNextMeeting confirmedByStandingCommittee : Bool) : Bool :=
  reportedNextMeeting && confirmedByStandingCommittee

theorem recessAloneIsInsufficient (majorIssue : Bool) :
    mayDiscuss majorIssue true false = false := by
  cases majorIssue <;> rfl

example : mayDiscuss true true true = true := rfl
example : mayDiscuss false true true = false := rfl
example : followUpCompleted true false = false := rfl
```

</details>

### [乌鲁木齐市人民代表大会代表建议、批评、意见办理规则](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd)

索引公布日 2024-06-20，施行日 2024-06-20。

> 第二条　代表建议办理工作要以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，完整准确全面贯彻新时代党的治疆方略，牢牢扭住新疆工作总目标，充分发挥人民代表大会制度优势，发展全过程人民民主，着力推动解决人民群众最关心最直接最现实的利益问题。

[第 2 条 · 办理工作的三项统一原则 · 查看 Lean 形式化](乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 办理工作的三项统一原则。代表建议办理坚持党的领导、人民当家作主、依法治国有机统一。 -/
def unifiesHandlingPrinciples (partyLeadership : Bool) (publicParticipation : Bool) (ruleOfLaw : Bool) : Bool :=
  partyLeadership && publicParticipation && ruleOfLaw

theorem unifiesHandlingPrinciplesCase : unifiesHandlingPrinciples true true true = true := by decide

example : unifiesHandlingPrinciples true true true = true := by decide
example : unifiesHandlingPrinciples true false true = false := by decide
```

</details>

> 第十五条　承办单位应当区别不同情况，将办理代表建议结果答复代表：
> （一）所提问题已经解决或在本年度内能够基本解决的应当明确答复代表并尽快解决；所提意见和建议已经采纳或部分采纳的，应当将采纳的情况答复代表；所提问题已有规定的，应当明确说明有关情况；
> （二）所提问题已经列入工作计划，承办单位已制定措施逐步加以解决，自交办之日起三年内能够基本解决的，应当将方案和解决时限明确答复代表；
> （三）所提问题暂时难以解决，但是对加强和改进工作具有参考价值，拟在工作和研究中参考的，应当将有关情况和理由答复代表；所提问题因法律和政策的规定或者目前条件限制确实无法解决的，应当明确答复代表，并向代表说明情况，做好解释工作，取得代表的理解和支持。

[第 15 条 · 列入计划且三年内可基本解决时的答复 · 查看 Lean 形式化](乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入计划且三年内可基本解决时的答复。列入计划、已制定逐步解决措施且自交办日起三年内可基本解决的，应答复方案及解决时限。 -/
def mustReplyWithPlanAndDeadline (includedInPlan : Bool) (measuresPrepared : Bool) (withinThreeYears : Bool) : Bool :=
  includedInPlan && measuresPrepared && withinThreeYears

theorem mustReplyWithPlanAndDeadlineCase : mustReplyWithPlanAndDeadline true true true = true := by decide

example : mustReplyWithPlanAndDeadline true true true = true := by decide
example : mustReplyWithPlanAndDeadline true true false = false := by decide
```

</details>

### [乌鲁木齐市公共场所禁止吸烟规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622)

国家库快照版本 4028abcc6127779301612856d4091622。

> 第二条　本市公共场所禁止吸烟工作实行"限定场所，单位负责，加强引导，严格管理"的原则。

[第 2 条 · 禁烟工作原则 · 查看 Lean 形式化](乌鲁木齐市公共场所禁止吸烟规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁烟工作原则。按限定场所、单位负责、加强引导和严格管理实施。 -/
inductive StatedprincipleItem where
  | unitResponsibility
  | limitedPlaces
  | guidance
  | strictManagement
  | universalPlaces

def statedPrinciple : StatedprincipleItem → Bool
  | .unitResponsibility => true
  | .limitedPlaces => true
  | .guidance => true
  | .strictManagement => true
  | .universalPlaces => false

theorem unitResponsibilityListed  : statedPrinciple .unitResponsibility = true := by
  rfl

example : statedPrinciple .strictManagement = true := by decide
example : statedPrinciple .universalPlaces = false := by decide
```

</details>

> 第六条　在禁止吸烟的公共场所，公民有权要求吸烟者停止吸烟，有权举报违反本规定的行为。

[第 6 条 · 公民权利 · 查看 Lean 形式化](乌鲁木齐市公共场所禁止吸烟规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民权利。在禁烟公共场所可以要求吸烟者停止吸烟，也可举报违规行为。 -/
inductive CitizenAction where
  | requestStop | reportViolation | imposeFine

def citizenMayAct (smokeFreePublicPlace : Bool) : CitizenAction → Bool
  | .requestStop => smokeFreePublicPlace
  | .reportViolation => smokeFreePublicPlace
  | .imposeFine => false

theorem citizenMayRequestAndReport  : citizenMayAct true .requestStop = true ∧ citizenMayAct true .reportViolation = true := by
  exact ⟨rfl, rfl⟩

example : citizenMayAct true .reportViolation = true := by decide
example : citizenMayAct false .requestStop = false := by decide
```

</details>

> 第九条　卫生行政主管机关对禁止吸烟公共场所的经营、管理单位做出行政处罚时，应出具统一制作的行政处罚决定书。卫生监督员及受卫生行政主管机关委托的卫生检查员依据本规定对在禁止吸烟的公共场所的吸烟者处罚时，应出具执法证件，并使用统一印制的罚款单据。

[第 9 条 · 处罚凭证 · 查看 Lean 形式化](乌鲁木齐市公共场所禁止吸烟规定.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处罚凭证。处罚经营管理单位时须出具统一制作的处罚决定书；法定监督或受委托检查人员处罚吸烟者时须出具执法证件并使用统一罚款单据。 -/
-- 适用于本条所指行政机关对相应场所经营、管理单位作出处罚的案件。
def operatorPenaltyDocuments (decisionIssued uniformDecision : Bool) : Bool :=
  decisionIssued && uniformDecision

example : operatorPenaltyDocuments true true = true := rfl
example : operatorPenaltyDocuments false true = false := rfl

def smokerFineDocuments (credentials uniformReceipt : Bool) : Bool :=
  credentials && uniformReceipt

theorem smokerFineStillNeedsReceipt (receipt : Bool) : smokerFineDocuments true receipt = receipt := by
  rfl

example : smokerFineDocuments true true = true := by decide
example : smokerFineDocuments true false = false := by decide
```

</details>

### [乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095)

国家库快照版本 4028abcc612777930161281f2bd86095。

> 第七条　街道办事处（管委会）、乡镇人民政府应当以社区和村委会为单位，做好公共场所禁止穿戴蒙面罩袍的管理工作；社区居民委员会、村民委员会做好宣传和说服教育工作。

[第 7 条 · 基层主体职责分工 · 查看 Lean 形式化](乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层主体职责分工。街道办事处、管委会及乡镇人民政府以社区和村委会为单位做好管理，居民委员会和村民委员会负责宣传和说服教育。 -/
inductive Body where
  | subdistrict | managementCommittee | township | residentsCommittee | villageCommittee
inductive Duty where
  | localAdministration | publicityAndEducation
  deriving DecidableEq

def assignedDuty : Body → Duty
  | .subdistrict | .managementCommittee | .township => .localAdministration
  | .residentsCommittee | .villageCommittee => .publicityAndEducation

theorem townshipAndVillageRolesDiffer :
    assignedDuty .township ≠ assignedDuty .villageCommittee := by decide

example : assignedDuty .managementCommittee = .localAdministration := by decide
example : assignedDuty .residentsCommittee ≠ .localAdministration := by decide
```

</details>

### [乌鲁木齐市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564)

索引公布日 2019-10-11，施行日 2019-11-01。

> 第九条　饲养犬只依法实行狂犬病强制免疫。养犬人应当到农业农村主管部门许可的动物诊疗机构接受狂犬病免疫接种和药物驱虫，办理狂犬病等免疫证明，植入电子标识。
> 动物诊疗机构具有配合农业农村主管部门开展狂犬病、犬驱虫的免疫防疫工作的责任。

[第 9 条 · 免疫证明和机构资质 · 查看 Lean 形式化](乌鲁木齐市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免疫证明和机构资质。养犬人须办理规定免疫证明并选择农业农村主管部门许可的动物诊疗机构 -/
def dogImmunityAdministration (licensedClinic hasCertificate : Bool) : Bool :=
  licensedClinic && hasCertificate

theorem license_alone_insufficient :
    dogImmunityAdministration true false = false := rfl

example : dogImmunityAdministration true true = true := rfl
example : dogImmunityAdministration false true = false := rfl
```

</details>

> 第二十六条　在饲养过程中犬只死亡的，养犬人应当按照动物防疫相关规定，将犬只尸体送至指定的场所。
> 犬只在动物诊疗机构死亡的，动物诊疗机构应当按照动物防疫相关规定，将犬只尸体送至指定的场所。
> 禁止养犬人、动物诊疗机构自行处理犬只尸体。

[第 26 条 · 死亡地点和归责 · 查看 Lean 形式化](乌鲁木齐市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 死亡地点和归责。饲养期间由养犬人负责，在动物诊疗机构死亡则由该机构负责。两者均不得自行处理 -/
inductive DogDeathPlace where
  | duringKeeping | atClinic

inductive DogDeathResponsible where
  | keeper | clinic
  deriving DecidableEq

def dogDeathResponsibility : DogDeathPlace → DogDeathResponsible
  | .duringKeeping => .keeper
  | .atClinic => .clinic

def mayHandleIndependently (_responsible : DogDeathResponsible) : Bool := false

theorem clinic_death_assigns_clinic :
    dogDeathResponsibility .atClinic = .clinic := rfl

example : dogDeathResponsibility .duringKeeping = .keeper := rfl
example : dogDeathResponsibility .duringKeeping ≠ .clinic := by decide
example : mayHandleIndependently .clinic = false := rfl
```

</details>

> 第二十九条　犬只收容场所对收容的伤、病犬只进行诊疗，无人认领的犬只经农业农村主管部门检验无传染病和寄生虫病的，可以由符合规定的单位或个人领养。
> 被领养的犬只应当按照规定接受狂犬病免疫接种、植入电子标识，办理养犬登记。

[第 29 条 · 收容犬领养的资格和登记 · 查看 Lean 形式化](乌鲁木齐市养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收容犬领养的资格和登记。无人认领、主管部门检验合格且申请主体符合规定时可领养，领养后应登记 -/
def shelterAdoptionAllowed
    (unclaimed departmentClearance qualifiedAdopter : Bool) : Bool :=
  unclaimed && departmentClearance && qualifiedAdopter

def adoptionRegistrationRequired (adopted : Bool) : Prop :=
  adopted = true

theorem claimed_dog_ineligible (clearance qualified : Bool) :
    shelterAdoptionAllowed false clearance qualified = false := rfl

example : shelterAdoptionAllowed true true true = true := rfl
example : shelterAdoptionAllowed true true false = false := rfl
example : adoptionRegistrationRequired true := rfl
```

</details>

> 第四十条　违反本条例第三十一条第二款规定，销售未取得检疫证明犬只的，由动物卫生监督机构责令改正，每销售一只未取得检疫证明的犬只，处五百元罚款。

[第 40 条 · 销售无检疫证明犬只的行政处理 · 查看 Lean 形式化](乌鲁木齐市养犬管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售无检疫证明犬只的行政处理。动物卫生监督机构责令改正并按每只五百元计罚 -/
def uncertifiedDogSaleResponse (soldWithoutCertificate : Nat) : Bool × Nat :=
  (0 < soldWithoutCertificate, soldWithoutCertificate * 500)

theorem uncertified_sale_penalty_increment (sold : Nat) :
    (uncertifiedDogSaleResponse (sold + 1)).2 =
      (uncertifiedDogSaleResponse sold).2 + 500 := by
  simp [uncertifiedDogSaleResponse, Nat.add_mul]

example : uncertifiedDogSaleResponse 2 = (true, 1000) := by decide
example : uncertifiedDogSaleResponse 0 = (false, 0) := by decide
```

</details>

> 第四十四条　军用、警用犬只以及动物园、科研机构等特定用途犬只的管理，按照国家相关规定执行。

[第 44 条 · 特定用途犬只的规范转致 · 查看 Lean 形式化](乌鲁木齐市养犬管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 特定用途犬只的规范转致。确认属于特定用途犬只的，管理依国家相关规定执行 -/
def nationalSpecialPurposeDogRulesApply (designatedSpecialPurpose : Bool) : Prop :=
  designatedSpecialPurpose = true

theorem ordinary_dog_outside_referral :
    ¬ nationalSpecialPurposeDogRulesApply false := by
  unfold nationalSpecialPurposeDogRulesApply
  decide

example : nationalSpecialPurposeDogRulesApply true := rfl
example : ¬ nationalSpecialPurposeDogRulesApply false := by
  unfold nationalSpecialPurposeDogRulesApply
  decide
```

</details>

### [乌鲁木齐市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94)

按索引 2025-06-19 公布版本，2025-06-19 施行。

> 第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
> 常务委员会法制工作机构应当将法规草案发送有关机关、组织、市人民代表大会代表和自治区人民代表大会常务委员会有关工作机构征求意见。

[第 38 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](乌鲁木齐市制定地方性法规条例.lean#L13)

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

### [乌鲁木齐市国防教育条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e)

国家库快照版本 4028abcc61277793016128645dfe234e。

> 第一条　为了增强公民的国防观念，促进国防建设，保障社会主义经济建设和各项事业的顺利进行，根据《中华人民共和国宪法》及有关法律、法规的规定，结合本市实际，制定本条例。

[第 1 条 · 立法依据与地方实际 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法依据与地方实际。以有法律依据且结合本市实际为立法背景。 -/
def hasEnactmentBasis (legalBasis : Bool) (localContext : Bool) : Bool :=
  legalBasis && localContext

theorem hasEnactmentBasisAcceptsSpecifiedCase : hasEnactmentBasis true true = true := by decide

example : hasEnactmentBasis true true = true := by decide
example : hasEnactmentBasis true false = false := by decide
```

</details>

> 第二条　国防教育是对公民进行以爱国主义为核心内容的有关国防观念、国防法律法规、国防知识技能和增强公民履行保卫祖国及其它国防义务自觉性的教育。

[第 2 条 · 教育定义中的核心内容 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育定义中的核心内容。在面向公民的教育中以爱国主义为核心。 -/
def hasEducationCore (civicAudience : Bool) (patrioticCore : Bool) : Bool :=
  civicAudience && patrioticCore

theorem hasEducationCoreAcceptsSpecifiedCase : hasEducationCore true true = true := by decide

example : hasEducationCore true true = true := by decide
example : hasEducationCore true false = false := by decide
```

</details>

> 第三条　开展国防教育是全社会的共同责任，接受国防教育是公民依法享有的权利和应尽的义务。凡具有接受教育能力的公民，均应接受国防教育。

[第 3 条 · 公民受教育义务 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公民受教育义务。有受教育能力的公民应接受教育。 -/
def mustReceiveEducation (citizen : Bool) (ableToReceive : Bool) : Bool :=
  citizen && ableToReceive

theorem mustReceiveEducationAcceptsSpecifiedCase : mustReceiveEducation true true = true := by decide

example : mustReceiveEducation true true = true := by decide
example : mustReceiveEducation true false = false := by decide
```

</details>

> 第四条　国防教育应当贯彻着眼长期、讲求实效、稳步发展的方针，坚持经常教育与集中教育、重点教育与普及教育、理论教育与实际训练相结合的原则，充分发挥专门机构和社会各界的积极性，运用多种形式和方法因地制宜地进行。

[第 4 条 · 经常教育与集中教育相结合 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经常教育与集中教育相结合。经常教育和集中教育均纳入安排。 -/
def combinesEducationSchedules (regular : Bool) (concentrated : Bool) : Bool :=
  regular && concentrated

theorem combinesEducationSchedulesAcceptsSpecifiedCase : combinesEducationSchedules true true = true := by decide

example : combinesEducationSchedules true true = true := by decide
example : combinesEducationSchedules false true = false := by decide
```

</details>

> 第五条　市、区(县)的国防教育委员会，在同级人民政府的领导下，负责本行政区域内的国防教育工作。国防教育委员会设立的办事机构，负责日常工作。
> 乡(镇)人民政府和街道办事处应确定一个部门或指定专人负责国防教育工作。

[第 5 条 · 乡镇和街道职责 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道职责。须确定一个部门或指定专人负责。 -/
def designatesLocalAdministrator (designatedDepartment : Bool) (designatedPerson : Bool) : Bool :=
  designatedDepartment || designatedPerson

theorem designatesLocalAdministratorAcceptsSpecifiedCase : designatesLocalAdministrator false true = true := by decide

example : designatesLocalAdministrator false true = true := by decide
example : designatesLocalAdministrator false false = false := by decide
```

</details>

> 第六条　国防教育委员会的职责：
> （一）制定本行政区域国防教育规划；
> （二）贯彻执行有关国防教育的法律、法规和方针、政策；
> （三） 研究解决本行政区域国防教育工作的重大问题；
> （四）组织、指导和协调本行政区域内的国防教育工作；
> （五）表彰国防教育的先进单位和个人，处理违反本条例的有关事项。

[第 6 条 · 委员会规划职责 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 委员会规划职责。委员会负责本行政区域的教育规划。 -/
def hasPlanningResponsibility (committee : Bool) (ownArea : Bool) : Bool :=
  committee && ownArea

theorem hasPlanningResponsibilityAcceptsSpecifiedCase : hasPlanningResponsibility true true = true := by decide

example : hasPlanningResponsibility true true = true := by decide
example : hasPlanningResponsibility true false = false := by decide
```

</details>

> 第七条　各有关机关、部门和社会团体在国防教育工作中应当密切配合，各尽其责。
> （一）宣传、文化、新闻、司法部门负责国防教育的社会宣传教育和国防教育法律知识的普及；
> （二）教育部门负责在校学生的国防教育，并把国防教育列入教育（教学）计划；
> （三）人民武装部门负责民兵、预备役人员和兵员征集对象的国防教育，并协助其他部门开展全民国防教育；
> （四）民政、人事、劳动部门，应当结合拥军优属、安置转业复员退伍军人、干部工人培训等工作，开展国防教育；
> （五）科技、卫生、体育、人防部门分别负责普及国防科技知识、战地救护培训，开展军事体育、人防知识教育；
> （六）工会、共产主义青年团、妇女联合会等社会团体，应当开展群众性的国防教育。

[第 7 条 · 教育部门教学计划 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育部门教学计划。教育部门负责在校学生教育并将其列入教学计划。 -/
def mustIncludeInTeachingPlan (educationDepartment : Bool) (enrolledAudience : Bool) : Bool :=
  educationDepartment && enrolledAudience

theorem mustIncludeInTeachingPlanAcceptsSpecifiedCase : mustIncludeInTeachingPlan true true = true := by decide

example : mustIncludeInTeachingPlan true true = true := by decide
example : mustIncludeInTeachingPlan false true = false := by decide
```

</details>

> 第八条　驻乌鲁木齐市的人民解放军和人民武装警察部队应当支持和配合地方开展国防教育工作。

[第 8 条 · 驻市单位与地方配合 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 驻市单位与地方配合。驻市的规定单位应配合地方开展教育。 -/
def mustCooperateLocally (specifiedUnit : Bool) (stationedInCity : Bool) : Bool :=
  specifiedUnit && stationedInCity

theorem mustCooperateLocallyAcceptsSpecifiedCase : mustCooperateLocally true true = true := by decide

example : mustCooperateLocally true true = true := by decide
example : mustCooperateLocally true false = false := by decide
```

</details>

> 第九条　国防教育分为重点教育和普及教育。国家机关、社会团体和学校的工作人员，企业、事业单位的负责人，现役军人、民兵、预备役人员，高等院校、高级中学、中等专业学校、职业技术学校、技工学校的学生，接受重点教育；其他公民接受普及教育。

[第 9 条 · 学校学生中的重点教育对象 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校学生中的重点教育对象。所列类别学校的在校学生接受重点教育。 -/
def studentReceivesFocusedEducation (enrolled : Bool) (specifiedSchoolCategory : Bool) : Bool :=
  enrolled && specifiedSchoolCategory

theorem studentReceivesFocusedEducationAcceptsSpecifiedCase : studentReceivesFocusedEducation true true = true := by decide

example : studentReceivesFocusedEducation true true = true := by decide
example : studentReceivesFocusedEducation true false = false := by decide
```

</details>

> 第十条　普及教育的主要内容包括国防历史和现状、公民的国防权利和义务、军事常识、国防法制等。
> 重点教育除前款所列内容外，适当增加国防理论、国防科技、国防经济和军事技能等内容。

[第 10 条 · 普及和重点教育的共同内容 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 普及和重点教育的共同内容。两类教育均含公民国防权利义务内容。 -/
def coversCivicDuties (generalEducation : Bool) (focusedEducation : Bool) : Bool :=
  generalEducation || focusedEducation

theorem coversCivicDutiesAcceptsSpecifiedCase : coversCivicDuties false true = true := by decide

example : coversCivicDuties false true = true := by decide
example : coversCivicDuties false false = false := by decide
```

</details>

> 第十一条　国防教育应当根据不同教育对象的特点，分别采取下列方式进行：
> （一）对国家机关、社会团体、学校的工作人员和企业、事业单位的负责人，通过各类干部学校、培训班及其他方式进行；
> （二）对民兵、预备役人员，通过政治教育、军事训练、组织整顿等方式进行；
> （三）对高等院校、高级中学、中等专业学校、职业技术学校、技工学校的学生，通过课堂教育、军训或其他方式进行；
> （四）现役军人的国防教育，由所在部队根据军事机关的规定组织进行；
> （五）对初级中学和小学的学生，结合各学科教学和课外活动进行；
> （六）对其他公民，结合思想政治教育、法制教育、拥军优属、军民共建社会主义精神文明、征兵工作、人防建设、庆祝重大节日等活动进行。

[第 11 条 · 初级中学和小学教育方式 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 初级中学和小学教育方式。结合学科教学和课外活动开展。 -/
def combinesSchoolActivities (subjectTeaching : Bool) (extracurricularActivities : Bool) : Bool :=
  subjectTeaching && extracurricularActivities

theorem combinesSchoolActivitiesAcceptsSpecifiedCase : combinesSchoolActivities true true = true := by decide

example : combinesSchoolActivities true true = true := by decide
example : combinesSchoolActivities true false = false := by decide
```

</details>

> 第十二条　国防教育的教员应当从符合下列条件的人员中聘任：
> （一）热爱中华人民共和国，坚持四项基本原则；
> （二）具有较丰富的国防知识或者一定的军事技能；
> （三）具有较强的组织和表达能力；
> （四）身体健康，能胜任国防教育工作。
> 各级国防教育委员会应当采取多种形式培训国防教育的教员。

[第 12 条 · 教员聘任的组织表达条件 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L173)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教员聘任的组织表达条件。组织能力和表达能力均达到要求。 -/
def meetsCommunicationCondition (organizationalAbility : Bool) (expressionAbility : Bool) : Bool :=
  organizationalAbility && expressionAbility

theorem meetsCommunicationConditionAcceptsSpecifiedCase : meetsCommunicationCondition true true = true := by decide

example : meetsCommunicationCondition true true = true := by decide
example : meetsCommunicationCondition false true = false := by decide
```

</details>

> 第十三条　国防教育的教材由市国防教育委员会根据本市实际情况组织编写。

[第 13 条 · 教材编写组织责任 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教材编写组织责任。由市委员会按本市实际组织编写。 -/
def hasTextbookOrganization (cityCommittee : Bool) (usesLocalContext : Bool) : Bool :=
  cityCommittee && usesLocalContext

theorem hasTextbookOrganizationAcceptsSpecifiedCase : hasTextbookOrganization true true = true := by decide

example : hasTextbookOrganization true true = true := by decide
example : hasTextbookOrganization true false = false := by decide
```

</details>

> 第十六条　对在国防教育工作中做出显著成绩或突出贡献的单位和个人，由各级人民政府或国防教育委员会予以表彰、奖励。

[第 16 条 · 表彰奖励对象 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L204)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表彰奖励对象。有显著成绩或突出贡献即可符合所列成绩条件。 -/
def meetsRecognitionThreshold (notableAchievement : Bool) (outstandingContribution : Bool) : Bool :=
  notableAchievement || outstandingContribution

theorem meetsRecognitionThresholdAcceptsSpecifiedCase : meetsRecognitionThreshold false true = true := by decide

example : meetsRecognitionThreshold false true = true := by decide
example : meetsRecognitionThreshold false false = false := by decide
```

</details>

> 第十八条　依照本条例作出的行政处罚决定，当事人不服的，可依照《中华人民共和国行政诉讼法》、《中华人民共和国行政复议法》申请行政复议或提起行政诉讼。

[第 18 条 · 行政处罚救济 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L217)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚救济。当事人不服本条例行政处罚决定的，可选择复议或诉讼。 -/
def hasReviewRoute (disputedPenalty : Bool) (reconsideration : Bool) (litigation : Bool) : Bool :=
  disputedPenalty && (reconsideration || litigation)

theorem hasReviewRouteAcceptsSpecifiedCase : hasReviewRoute true false true = true := by decide

example : hasReviewRoute true false true = true := by decide
example : hasReviewRoute false true true = false := by decide
```

</details>

> 第十九条　本条例具体应用中的问题，由市国防教育委员会负责解释。

[第 19 条 · 具体应用问题的解释 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体应用问题的解释。由市级委员会解释本条例具体应用问题。 -/
def isAssignedInterpretation (cityCommittee : Bool) (concreteApplication : Bool) : Bool :=
  cityCommittee && concreteApplication

theorem isAssignedInterpretationAcceptsSpecifiedCase : isAssignedInterpretation true true = true := by decide

example : isAssignedInterpretation true true = true := by decide
example : isAssignedInterpretation true false = false := by decide
```

</details>

> 第二十条　本条例自公布之日起施行。

[第 20 条 · 施行起点与前一日边界 · 查看 Lean 形式化](乌鲁木齐市国防教育条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行起点与前一日边界。以公布日为施行起点。 -/
def effectiveFromPublication (publication day : Nat) : Prop :=
  publication ≤ day

theorem publicationBoundary (previous : Nat) :
    effectiveFromPublication (previous + 1) (previous + 1) ∧
      ¬ effectiveFromPublication (previous + 1) previous := by
  exact ⟨Nat.le_refl _, Nat.not_succ_le_self _⟩

example : effectiveFromPublication 1 1 := by unfold effectiveFromPublication; decide
example : ¬ effectiveFromPublication 1 0 := by unfold effectiveFromPublication; decide
```

</details>

### [乌鲁木齐市城乡规划管理条例](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea)

索引公布日 2023-06-16，施行日 2023-06-16。

> 第九条　在城市规划建成区内镇总体规划、乡规划、村规划不单独编制，纳入城市规划统一管理。

[第 9 条 · 建成区规划的统一管理 · 查看 Lean 形式化](乌鲁木齐市城乡规划管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成区规划的统一管理。城市规划建成区内的镇总体规划、乡规划和村规划纳入统一管理且不单编 -/
inductive LocalPlanKind where
  | townGeneral | township | village

inductive LocalPlanTreatment where
  | integratedWithoutSeparatePreparation | outsideArticleScope
  deriving DecidableEq

def localPlanTreatment
    (_kind : LocalPlanKind) (inBuiltUpArea : Bool) : LocalPlanTreatment :=
  if inBuiltUpArea then .integratedWithoutSeparatePreparation else .outsideArticleScope

theorem built_up_village_plan_integrated :
    localPlanTreatment .village true = .integratedWithoutSeparatePreparation := rfl

example : localPlanTreatment .townGeneral true = .integratedWithoutSeparatePreparation := rfl
example : localPlanTreatment .township false ≠ .integratedWithoutSeparatePreparation := by decide
```

</details>

> 第五十三条　违反本条例规定应当给予行政处罚的其他行为，由有关部门依照有关法律法规予以处罚。

[第 53 条 · 其他违规行为行政处罚的转致 · 查看 Lean 形式化](乌鲁木齐市城乡规划管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违规行为行政处罚的转致。本条例规定以外的具体处罚仍由有关部门依有关法律法规作出，前提是其他违规行为依法应受行政处罚 -/
def otherPlanningViolationSanctionTriggered
    (otherViolation legallyPunishable : Bool) : Bool :=
  otherViolation && legallyPunishable

theorem no_other_penalty_without_legal_basis (violation : Bool) :
    otherPlanningViolationSanctionTriggered violation false = false := by
  cases violation <;> rfl

example : otherPlanningViolationSanctionTriggered true true = true := rfl
example : otherPlanningViolationSanctionTriggered false true = false := rfl
```

</details>

### [乌鲁木齐市城市供水用水条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb)

国家库快照版本 2c90e5b96c128b4c016d675d45ec2bdb。

> 第三十一条　水表发生故障无法抄表计量的，水费可按上一个缴费周期实际用水量或前二个缴费周期平均用水量计收。

[第 31 条 · 故障水表用水计费备选估量 · 查看 Lean 形式化](乌鲁木齐市城市供水用水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 故障水表用水计费备选估量。故障无法计量时，可按上期实际量或前两期平均量计收；以用水量的二倍表示并保留半单位 -/
inductive MeterEstimateMethod where
  | lastPeriodOnly | meanOfTwoPeriods

def estimatedWaterUseDoubled (unmeasurableMeterFailure : Bool) (method : MeterEstimateMethod)
    (lastUse previousUse : Nat) : Option Nat :=
  if !unmeasurableMeterFailure then none else
    match method with
    | .lastPeriodOnly => some (2 * lastUse)
    | .meanOfTwoPeriods => some (lastUse + previousUse)

theorem faultyWaterMeterAlternatives :
    estimatedWaterUseDoubled true .lastPeriodOnly 11 8 = some 22 ∧
    estimatedWaterUseDoubled true .meanOfTwoPeriods 11 8 = some 19 := by decide

example : estimatedWaterUseDoubled true .meanOfTwoPeriods 5 5 = some 10 := by decide
example : estimatedWaterUseDoubled false .lastPeriodOnly 11 8 = none := by decide
```

</details>

> 第三十九条　新建、改建、扩建的城市供水管道，在投入使用或者与城市公共供水管网系统连接前，应当进行清洗消毒并经检测合格后，方可投入使用。

[第 39 条 · 新改扩建供水管道投用条件 · 查看 Lean 形式化](乌鲁木齐市城市供水用水条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新改扩建供水管道投用条件。投用或接通管网前须完成法定准备并经检测合格，方可投用 -/
def publicWaterPipeActivationAllowed (newOrAlteredOrExpanded prerequisitesDone testingPassed : Bool) : Bool :=
  newOrAlteredOrExpanded && prerequisitesDone && testingPassed

theorem publicWaterPipeActivationGate :
    publicWaterPipeActivationAllowed true true false = false := by decide

example : publicWaterPipeActivationAllowed true true true = true := by decide
example : publicWaterPipeActivationAllowed true false true = false := by decide
```

</details>

### [乌鲁木齐市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079)

国家库快照版本 2c90e5ba6a291d8f016d6783950a6079。

> 第七条　城市市容环境卫生监察人员执行公务时，应佩戴标志、持证上岗。

[第 7 条 · 市容环境卫生监察人员执行公务 · 查看 Lean 形式化](乌鲁木齐市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容环境卫生监察人员执行公务。执行公务须佩戴标志并持证上岗。 -/
def onDutyRequirementsMet (onDuty badge credential : Bool) : Bool :=
  !onDuty || (badge && credential)

theorem credentialAloneIsInsufficient :
    onDutyRequirementsMet true false true = false := rfl

example : onDutyRequirementsMet true true true = true := rfl
example : onDutyRequirementsMet true true false = false := rfl
```

</details>

> 第三十一条　街道办事处或者公共场所经营、管理单位设置的卫生监督员，受市市容环境卫生行政管理部门的委托，可对违反本条例第二十七条的行为予以处罚。
> 卫生监督员应佩戴标志，持证上岗。

[第 31 条 · 卫生监督员的受托处罚权限与上岗要求 · 查看 Lean 形式化](乌鲁木齐市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生监督员的受托处罚权限与上岗要求。规定主体设置的卫生监督员受市主管部门委托，可处罚违反第二十七条的行为，并须佩戴标志、持证上岗。 -/
def mayPenalize (properAppointment cityEntrustment article27Violation : Bool) : Bool :=
  properAppointment && cityEntrustment && article27Violation

def identificationMet (badge credential : Bool) : Bool :=
  badge && credential

theorem entrustmentIsRequired (properAppointment article27Violation : Bool) :
    mayPenalize properAppointment false article27Violation = false := by
  cases properAppointment <;> rfl

example : mayPenalize true true true = true := rfl
example : mayPenalize true true false = false := rfl
example : identificationMet true false = false := rfl
```

</details>

### [乌鲁木齐市城市热力管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136)

国家库快照版本 4028abcc6127779301612862217e2136。

> 第二十一条　城市供热经营许可证有效期为五年。

[第 21 条 · 供热经营许可证期限 · 查看 Lean 形式化](乌鲁木齐市城市热力管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热经营许可证期限。城市供热经营许可证有效期为五年 -/
def heatingLicenseDurationMatches (urbanHeatingBusinessLicense : Bool) (statedYears : Nat) : Bool :=
  urbanHeatingBusinessLicense && decide (statedYears = 5)

theorem heatingLicenseFiveYears :
    heatingLicenseDurationMatches true 5 = true ∧
    heatingLicenseDurationMatches true 6 = false := by decide

example : heatingLicenseDurationMatches true 5 = true := by decide
example : heatingLicenseDurationMatches false 5 = false := by decide
```

</details>

### [乌鲁木齐市城市节约用水管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b)

国家库快照版本 ff8080816f21a161016f2227791c026b。

> 第十三条　用水单位连续三个月用水量超过月计划百分之三十以上的，市节水办应责令其限期采取节约用水措施，降低用水量，逾期未降低的，市节约用水行政管理部门责令供水企业限制供水。
> 第3章  节约用水

[第 13 条 · 连续三个月超计划用水的限期措施 · 查看 Lean 形式化](乌鲁木齐市城市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 连续三个月超计划用水的限期措施。用水单位连续三个月用水量超过计划百分之三十以上，由市节水办责令限期采取措施；逾期未降低，再由节水行政部门责令限制供水 -/
def monthlyOveruse30 (actual plan : Nat) : Bool :=
  decide (130 * plan ≤ 100 * actual ∧ plan < actual)

def threeMonthWaterMeasures (actual₁ plan₁ actual₂ plan₂ actual₃ plan₃ : Nat) : Bool :=
  monthlyOveruse30 actual₁ plan₁ && monthlyOveruse30 actual₂ plan₂ && monthlyOveruse30 actual₃ plan₃

def restrictSupplyAfterOrder (ordered deadlineExpired reducedUsage : Bool) : Bool :=
  ordered && deadlineExpired && !reducedUsage

theorem threeWaterOveruseMonths :
    threeMonthWaterMeasures 130 100 130 100 130 100 = true ∧
    threeMonthWaterMeasures 130 100 129 100 130 100 = false := by decide

example : restrictSupplyAfterOrder true true false = true := by decide
example : restrictSupplyAfterOrder true false false = false := by decide
```

</details>

### [乌鲁木齐市城市道路照明设施管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f)

国家库快照版本 4028abcc612777930161288213443b2f。

> 第二十条　违反本条例应当给予行政处罚的其他行为，由有关行政管理部门依法予以处罚。

[第 20 条 · 其他违法的行政处罚归属 · 查看 Lean 形式化](乌鲁木齐市城市道路照明设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法的行政处罚归属。违反本条例且依法应受行政处罚的其他行为，由有权行政管理部门处罚 -/
def otherLightingViolationsPenalty (otherOrdinanceViolation legallyPunishable competentAdministration : Bool) : Bool :=
  otherOrdinanceViolation && legallyPunishable && competentAdministration

theorem otherLightingViolationsPenaltyBoundary :
    otherLightingViolationsPenalty true true true = true ∧ otherLightingViolationsPenalty true true false = false := by decide

example : otherLightingViolationsPenalty true true true = true := by decide
example : otherLightingViolationsPenalty true true false = false := by decide
```

</details>

### [乌鲁木齐市居家养老服务条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142)

国家库快照版本 4028abcc612777930161281fc2576142。

> 第二十六条　本条例自2017年[1](http://t.dianping.com/deal/6343621)月1日起施行。

[第 26 条 · 何时开始施行 · 查看 Lean 形式化](乌鲁木齐市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。档案首个月份数字带自动链接，按原文字面2017年1月1日起施行。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def homeElderCareOriginalEffectiveDate (date : Nat) : Bool :=
  decide (20170101 ≤ date)

theorem homeElderCareOriginalEffectiveDateBoundary :
    homeElderCareOriginalEffectiveDate 20170101 = true ∧ homeElderCareOriginalEffectiveDate 20161231 = false := by decide

example : homeElderCareOriginalEffectiveDate 20170101 = true := by decide
example : homeElderCareOriginalEffectiveDate 20161231 = false := by decide
```

</details>

### [乌鲁木齐市机动车停车场管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7)

索引公布日 2011-12-14，施行日 2012-02-01。

> 第二十二条　公共停车场禁止停放无号牌机动车以及装载易燃、易爆、有毒、有害等危险物品或其他违禁物品的车辆。

[第 22 条 · 公共停车场无牌及危险货物车辆禁停 · 查看 Lean 形式化](乌鲁木齐市机动车停车场管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共停车场无牌及危险货物车辆禁停。无号牌机动车和装载列举危险品或其他违禁品的车辆不得停在公共停车场 -/
def publicParkingRestriction (publicParking motorVehicle noPlate listedDangerousOrProhibitedCargo : Bool) : Bool :=
  publicParking && ((motorVehicle && noPlate) || listedDangerousOrProhibitedCargo)

theorem publicParkingRestrictionBoundary :
    publicParkingRestriction true true true true = true ∧ publicParkingRestriction false true true true = false := by decide

example : publicParkingRestriction true true true true = true := by decide
example : publicParkingRestriction false true true true = false := by decide
```

</details>

### [乌鲁木齐市水资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d)

国家库快照版本 4028abcc61277793016127f5cdb1360d。

> 第十二条　禁止利用渗井、坑塘、沟渠排放、倾倒、输送和贮存含有毒污染物质的废水、含病原体的污水和其他废弃物。

[第 12 条 · 对列明废水污水及废弃物的禁令 · 查看 Lean 形式化](乌鲁木齐市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对列明废水污水及废弃物的禁令。禁止利用渗井坑塘沟渠排放倾倒输送贮存受管制废水污水和废弃物 -/
def waterContaminationHandlingProhibited (listedWaste listedWaterworksOrLandFeature discharge dumping conveyance storage : Bool) : Bool :=
  listedWaste && listedWaterworksOrLandFeature && (discharge || dumping || conveyance || storage)

theorem waterContaminationHandlingProhibitedBoundary :
    waterContaminationHandlingProhibited true true true true true true = true ∧ waterContaminationHandlingProhibited true false true true true true = false := by decide

example : waterContaminationHandlingProhibited true true true true true true = true := by decide
example : waterContaminationHandlingProhibited true false true true true true = false := by decide
```

</details>

### [乌鲁木齐市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed)

索引公布日 2024-12-14，施行日 2025-01-01。

> 第三条　消防工作坚持人民至上、生命至上，贯彻预防为主、防消结合的方针，按照政府统一领导、部门依法监管、单位全面负责、公民积极参与的原则，建立健全社会化的消防工作网络。

[第 3 条 · 消防工作的组织原则 · 查看 Lean 形式化](乌鲁木齐市消防条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防工作的组织原则。政府统一领导，部门依法监管，单位全面负责，公民积极参与。 -/
inductive Participant where
  | government | department | organization | citizen
inductive Role where
  | leadership | lawfulOversight | fullResponsibility | participation
  deriving DecidableEq

def role : Participant → Role
  | .government => .leadership
  | .department => .lawfulOversight
  | .organization => .fullResponsibility
  | .citizen => .participation

theorem publicBodiesHaveDistinctRoles : role .government ≠ role .department := by decide

example : role .organization = .fullResponsibility := by decide
example : role .citizen ≠ .lawfulOversight := by decide
```

</details>

> 第九条　市政公共消防设施实行专用制度，除灭火救援、消防训练外，任何单位和个人不得擅自使用。
> 市政公共消防设施管理部门应当对市政公共消防设施进行统一编号并建立档案，负责公共消防设施维护管理的单位应当定期对市政公共消防设施进行检查，发现公共消防设施无法正常供水的，应当书面告知供水单位协同进行维护。

[第 9 条 · 市政公共消防设施档案管理 · 查看 Lean 形式化](乌鲁木齐市消防条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政公共消防设施档案管理。管理部门统一编号并建立档案，维护管理单位定期检查。 -/
def recordDutiesMet (uniformlyNumbered archiveEstablished : Bool) : Bool :=
  uniformlyNumbered && archiveEstablished

theorem numberingAloneIsInsufficient : recordDutiesMet true false = false := rfl

example : recordDutiesMet true true = true := rfl
example : recordDutiesMet false true = false := rfl
```

</details>

### [乌鲁木齐市突发公共卫生事件应急条例](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297)

索引公布日 2021-10-20，施行日 2021-11-01。

> 第一条　为提升公共卫生社会治理水平，有效预防、控制和应对突发公共卫生事件，保障公众生命安全和身体健康，维护公共安全和社会秩序，根据《中华人民共和国突发事件应对法》《中华人民共和国传染病防治法》《突发公共卫生事件应急条例》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目标 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目标。生命健康与社会秩序均为立法所保护的目标。 -/
def hasProtectedPurpose (protectsHealth : Bool) (protectsOrder : Bool) : Bool :=
  protectsHealth && protectsOrder

theorem hasProtectedPurposeCase : hasProtectedPurpose true true = true := by decide

example : hasProtectedPurpose true true = true := by decide
example : hasProtectedPurpose true false = false := by decide
```

</details>

> 第三条　本条例所称突发公共卫生事件，是指突然发生，造成或者可能造成社会公众健康严重损害的重大传染病疫情、群体性不明原因疾病、重大食物和职业中毒以及其他严重影响公众健康的事件。
> 突发公共卫生事件的等级按照国家有关规定执行。

[第 3 条 · 定义中的发生与损害条件 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定义中的发生与损害条件。突然发生且已经或可能严重损害公众健康，符合定义中的发生与损害条件。 -/
def meetsEventThreshold (sudden : Bool) (seriousHarm : Bool) (possibleSeriousHarm : Bool) : Bool :=
  sudden && (seriousHarm || possibleSeriousHarm)

theorem meetsEventThresholdCase : meetsEventThreshold true false true = true := by decide

example : meetsEventThreshold true false true = true := by decide
example : meetsEventThreshold false true true = false := by decide
```

</details>

> 第四条　突发公共卫生事件应急工作遵循预防为主、防治结合、常备不懈、生命至上的方针，实行党委统一领导、政府分级负责、兵地协调联动、社会共同参与，落实属地、部门、单位和个人责任，坚持联防联控、群防群控。

[第 4 条 · 应急工作的治理原则 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急工作的治理原则。政府分级负责并由社会共同参与。 -/
def hasGovernancePrinciples (tieredResponsibility : Bool) (publicParticipation : Bool) : Bool :=
  tieredResponsibility && publicParticipation

theorem hasGovernancePrinciplesCase : hasGovernancePrinciples true true = true := by decide

example : hasGovernancePrinciples true true = true := by decide
example : hasGovernancePrinciples false true = false := by decide
```

</details>

> 第十条　本市机关、企业事业单位、社会组织和个人应当按照有关规定落实责任，积极参与、配合做好突发公共卫生事件应急工作。
> 任何单位和个人不得歧视突发公共卫生事件中的病人、疑似病人和传染病病人密切接触者。

[第 10 条 · 反歧视义务 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 反歧视义务。不得歧视病人、疑似病人或传染病病人的密切接触者。 -/
def isProtectedFromDiscrimination (patient : Bool) (suspectedPatient : Bool) (closeContact : Bool) : Bool :=
  patient || suspectedPatient || closeContact

theorem isProtectedFromDiscriminationCase : isProtectedFromDiscrimination false false true = true := by decide

example : isProtectedFromDiscrimination false false true = true := by decide
example : isProtectedFromDiscrimination false false false = false := by decide
```

</details>

> 第十三条　市人民政府根据突发公共卫生事件应急预案，建立药品、检测试剂、疫苗、医疗器械、救护设备和防护用品等公共卫生应急物资储备制度，组织发展和改革、卫生健康、财政、商务、工业和信息化、应急管理、市场监督管理等部门编制本市突发公共卫生事件应急物资储备目录，按照目录进行实物储备。
> 市工业和信息化部门应当建设和完善应急物资生产体系，引导和鼓励有关工业企业根据市场实际需要，丰富和提升应急物资的生产品种、数量、能力等。
> 乡镇人民政府、街道办事处（片区管委会）应当结合实际，引导单位和家庭根据本地区发布的疾病预防和健康提示，储备适量应急物资。

[第 13 条 · 编制市级储备目录 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 编制市级储备目录。市政府组织有关部门编制本市应急物资储备目录。 -/
def hasCatalogOrganization (cityGovernment : Bool) (organizesRelevantDepartments : Bool) : Bool :=
  cityGovernment && organizesRelevantDepartments

theorem hasCatalogOrganizationCase : hasCatalogOrganization true true = true := by decide

example : hasCatalogOrganization true true = true := by decide
example : hasCatalogOrganization false true = false := by decide
```

</details>

> 第十八条　市疾病预防控制机构应当加强对区（县）疾病预防控制机构的工作指导、业务培训和考核，建立上下联动的分工协作机制。
> 市、区（县）疾病预防控制机构应当提升专业技术能力，加强流行病学调查队伍建设，开展新发突发传染病病原检测技术或者方法学储备，规范信息收集、监测预警、风险评估、调查溯源、趋势研判和防疫指引发布等标准和流程。

[第 18 条 · 市级机构对区县机构工作的指导与考核 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级机构对区县机构工作的指导与考核。市级机构承担对区县机构的工作指导、培训与考核职责。 -/
def hasInstitutionalOversight (cityInstitution : Bool) (districtInstitution : Bool) : Bool :=
  cityInstitution && districtInstitution

theorem hasInstitutionalOversightCase : hasInstitutionalOversight true true = true := by decide

example : hasInstitutionalOversight true true = true := by decide
example : hasInstitutionalOversight true false = false := by decide
```

</details>

> 第二十三条　市卫生健康部门应当会同有关部门将医疗卫生机构、病原微生物实验室等单位和口岸、机场、火车站、汽车客运站、药店、食品集中交易市场等公共场所的经营管理单位作为监测哨点单位，完善监测哨点网络和预警体系，提升公共卫生风险评估和早期预警能力。
> 监测哨点单位应当按照国家、自治区和本市有关规定上传监测信息，不得迟报、谎报、瞒报、漏报。

[第 23 条 · 监测信息报告合规 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监测信息报告合规。监测信息不得迟报、谎报、瞒报或漏报。 -/
def compliesWithReportingDuty (late : Bool) (falseReport : Bool) (concealed : Bool) (omitted : Bool) : Bool :=
  !(late || falseReport || concealed || omitted)

theorem compliesWithReportingDutyCase : compliesWithReportingDuty false false false false = true := by decide

example : compliesWithReportingDuty false false false false = true := by decide
example : compliesWithReportingDuty false false false true = false := by decide
```

</details>

> 第二十七条　市、区（县）卫生健康部门应当根据国家、自治区有关规定，组织专业机构、专家进行综合评估，判断突发公共卫生事件的类型与等级、传染病的类别等，向本级人民政府提出是否启动应急预案的建议。

[第 27 条 · 预案启动建议的报送 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预案启动建议的报送。组织专业机构和专家进行综合评估后向本级政府提出建议。 -/
def hasPlanRecommendationProcess (expertAssessment : Bool) (submittedToSameLevel : Bool) : Bool :=
  expertAssessment && submittedToSameLevel

theorem hasPlanRecommendationProcessCase : hasPlanRecommendationProcess true true = true := by decide

example : hasPlanRecommendationProcess true true = true := by decide
example : hasPlanRecommendationProcess true false = false := by decide
```

</details>

> 第二十九条　市、区（县）人民政府应当按照突发公共卫生事件应急响应等级，依法采取下列一项或者多项措施：
> （一）追踪、确定、管控、消除导致或者可能导致突发公共卫生事件的传染源、食品及其原料、有毒有害物品及其他严重影响公众健康的危险源；
> （二）确定定点医疗救治医疗卫生机构、后备医疗卫生机构、集中安置场所、集中隔离场所等；
> （三）实行交通管制以及其他控制措施；
> （四）限制或者禁止影剧院、体育场馆、博物馆、展览馆、娱乐场所等开放或者人群聚集的活动；
> （五）结合本辖区实际，实行停工、停业、停学；
> （六）发布人群、地域、行业防控指引；
> （七）对特定应急物资和基本生产生活必需品依法实施价格干预措施；
> （八）法律法规规定的其他措施。
> 法律法规规定采取前款应急措施，须报请上级人民政府决定的，依法执行。

[第 29 条 · 应急措施上报程序 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急措施上报程序。法律法规规定须报请上级政府决定的，应履行上报程序。 -/
def satisfiesSuperiorDecisionRequirement (decisionRequired : Bool) (submittedForDecision : Bool) : Bool :=
  !decisionRequired || submittedForDecision

theorem satisfiesSuperiorDecisionRequirementCase : satisfiesSuperiorDecisionRequirement true true = true := by decide

example : satisfiesSuperiorDecisionRequirement true true = true := by decide
example : satisfiesSuperiorDecisionRequirement true false = false := by decide
```

</details>

> 第三十条　市、区（县）人民政府根据突发公共卫生事件防控需要，可以依法向单位或者个人征用相关设施、设备和场所等，在使用完毕或者突发公共卫生事件应急处置工作结束后，应当及时予以返还、补偿。

[第 30 条 · 征用返还补偿的触发 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征用返还补偿的触发。使用结束或者应急处置结束后须及时返还并补偿。 -/
def returnAndCompensationDue (useEnded : Bool) (responseHandlingEnded : Bool) : Bool :=
  useEnded || responseHandlingEnded

theorem returnAndCompensationDueCase : returnAndCompensationDue false true = true := by decide

example : returnAndCompensationDue false true = true := by decide
example : returnAndCompensationDue false false = false := by decide
```

</details>

> 第三十二条　居民委员会（社区工作委员会）、村民委员会应当落实下列防控措施：
> （一）组织居（村）民和辖区单位开展群防群治；
> （二）按照要求做好居（村）民的信息告知、宣传教育和健康提示；
> （三）开展单位、居民小区出入人员、车辆登记排查；
> （四）实施环境卫生治理，对人员密集场所进行清洁、消毒;
> （五）协助实施人员分类管理、居家医学观察，为居（村）民提供日常生活服务保障，发现异常及时报告；
> （六）组织开展邻里互助和志愿服务；
> （七）组织对无人照料的儿童、孤寡和失能老人、精神障碍患者等特殊人群予以临时生活照料。

[第 32 条 · 基层委员会的志愿服务职责 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层委员会的志愿服务职责。居民委员会和村民委员会均承担组织邻里互助和志愿服务职责。 -/
def mustOrganizeVolunteerService (residentsCommittee : Bool) (villagersCommittee : Bool) : Bool :=
  residentsCommittee || villagersCommittee

theorem mustOrganizeVolunteerServiceCase : mustOrganizeVolunteerService false true = true := by decide

example : mustOrganizeVolunteerService false true = true := by decide
example : mustOrganizeVolunteerService false false = false := by decide
```

</details>

> 第三十三条　机关、企事业单位、社会组织应当建立健全公共卫生管理制度，完善环境卫生管理机制，配备必要的防护物资、设施，对公共区域进行清洁、消毒、通风，做好公共卫生健康宣传、教育、培训、应急演练等工作，落实突发公共卫生事件控制处置等措施。

[第 33 条 · 单位的公共卫生管理职责 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位的公共卫生管理职责。机关、企事业单位和社会组织应建立健全公共卫生管理制度。 -/
def requiresManagementSystem (publicAgency : Bool) (enterpriseOrInstitution : Bool) (socialOrganization : Bool) : Bool :=
  publicAgency || enterpriseOrInstitution || socialOrganization

theorem requiresManagementSystemCase : requiresManagementSystem false false true = true := by decide

example : requiresManagementSystem false false true = true := by decide
example : requiresManagementSystem false false false = false := by decide
```

</details>

> 第四十三条　突发公共卫生事件得到控制或者消除后，经本级相关专业机构和突发公共卫生事件应对专家组评估，提出终止应急响应的建议，由市、区（县）人民政府适时宣布终止应急响应，并组织受影响区域尽快恢复正常社会秩序。

[第 43 条 · 终止应急响应的程序 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L189)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 终止应急响应的程序。事件受控或消除后，经专业评估并提出终止建议，由本级政府适时宣布。 -/
def hasTerminationPrerequisites (controlled : Bool) (eliminated : Bool) (assessed : Bool) (recommended : Bool) : Bool :=
  (controlled || eliminated) && assessed && recommended

theorem hasTerminationPrerequisitesCase : hasTerminationPrerequisites false true true true = true := by decide

example : hasTerminationPrerequisites false true true true = true := by decide
example : hasTerminationPrerequisites true false true false = false := by decide
```

</details>

> 第四十六条　任何单位和个人有权向监察机关举报有关公职人员应急工作中的违法行为，有权劝阻、制止不配合突发公共卫生事件防控措施的行为。

[第 46 条 · 举报公职人员应急工作违法行为 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报公职人员应急工作违法行为。单位和个人有权向监察机关举报。 -/
def canReportEmergencyMisconduct (organization : Bool) (individual : Bool) (emergencyMisconduct : Bool) : Bool :=
  (organization || individual) && emergencyMisconduct

theorem canReportEmergencyMisconductCase : canReportEmergencyMisconduct false true true = true := by decide

example : canReportEmergencyMisconduct false true true = true := by decide
example : canReportEmergencyMisconduct true false false = false := by decide
```

</details>

> 第四十七条　违反本条例规定，有下列行为之一，由负有突发公共卫生事件监督管理职责的部门责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
> （一）编造、故意传播有关突发公共卫生事件事态发展或者应急处置工作虚假信息，造成严重影响的；
> （二）阻碍公职人员依法履行为应对突发公共卫生事件而采取的流行病学调查、监测、医学观察、隔离治疗措施或拒不执行公共场所佩戴口罩、保持社交距离等防控措施的；
> （三）对依法履行职务的医疗卫生人员、社区（村）工作人员等实施侮辱、恐吓、故意伤害或者破坏安全防护装备等行为的；
> （四）其他扰乱公共秩序，妨害应对突发公共卫生事件的行为。

[第 47 条 · 虚假信息导致严重影响的责令改正 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L215)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假信息导致严重影响的责令改正。编造或故意传播虚假信息并造成严重影响的，由有监督管理职责的部门责令改正。 -/
def mustOrderCorrectionForMisinformation (fabricated : Bool) (intentionallySpread : Bool) (seriousImpact : Bool) : Bool :=
  (fabricated || intentionallySpread) && seriousImpact

theorem mustOrderCorrectionForMisinformationCase : mustOrderCorrectionForMisinformation false true true = true := by decide

example : mustOrderCorrectionForMisinformation false true true = true := by decide
example : mustOrderCorrectionForMisinformation true false false = false := by decide
```

</details>

> 第四十八条　违反本条例规定，有下列行为之一，扰乱市场秩序的，由市场监督管理部门依法进行处罚；构成犯罪的，依法追究刑事责任：
> （一）违反有关市场经营、价格管理等规定，哄抬应急物资或者其他涉及民生的物品价格，囤积居奇的；
> （二）利用广告对所推销的防疫、防护用品作虚假宣传，欺骗消费者，造成严重后果的；
> （三）生产、销售不符合国家强制标准的应急物资的；
> （四）其他扰乱市场秩序，妨害应对突发公共卫生事件的行为。

[第 48 条 · 虚假广告的行政处罚事项 · 查看 Lean 形式化](乌鲁木齐市突发公共卫生事件应急条例.lean#L232)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 虚假广告的行政处罚事项。相关用品虚假宣传欺骗消费者，造成严重后果且扰乱市场秩序的，属于市场监管部门处罚事项。 -/
def isMarketPenaltyMatter (falseAdvertising : Bool) (consumerDeception : Bool) (seriousConsequences : Bool) (marketDisruption : Bool) : Bool :=
  falseAdvertising && consumerDeception && seriousConsequences && marketDisruption

theorem isMarketPenaltyMatterCase : isMarketPenaltyMatter true true true true = true := by decide

example : isMarketPenaltyMatter true true true true = true := by decide
example : isMarketPenaltyMatter true true false true = false := by decide
```

</details>

### [乌鲁木齐市节约用水管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06)

索引公布日 2019-08-26，施行日 2019-09-01。

> 第十条　非居民生活用水包括工业用水，商业、服务业用水，农业用水，绿化、环卫、消防用水，基建用水和特殊用水等。

[第 10 条 · 非居民生活用水分类 · 查看 Lean 形式化](乌鲁木齐市节约用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非居民生活用水分类。列举工商业、服务业、农业、绿化、环卫、消防、基建和特殊用水，并保留其他已确认用水 -/
inductive WaterUseCategory where
  | residentialDomestic | industrial | commercial | service | agricultural
  | landscaping | sanitation | firefighting | construction | special
  | otherConfirmedNonresidential | unclassified

def listedOrConfirmedNonresidentialUse : WaterUseCategory → Bool
  | .residentialDomestic | .unclassified => false
  | _ => true

theorem residential_use_excluded :
    listedOrConfirmedNonresidentialUse .residentialDomestic = false := rfl

example : listedOrConfirmedNonresidentialUse .industrial = true := rfl
example : listedOrConfirmedNonresidentialUse .unclassified = false := rfl
```

</details>

### [乌鲁木齐市道路交通安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6)

国家库快照版本 4028abcc61277793016127f9444e39f6。

> 第一条　为加强道路交通安全管理，维护道路交通秩序，预防和减少道路交通事故，保障道路交通安全，根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》、《新疆维吾尔自治区实施\<中华人民共和国道路交通安全法\>办法》以及有关法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目标 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目标。将维护道路交通秩序与预防和减少道路交通事故列为目标。 -/
def hasRoadTrafficPurposes (maintainsOrder : Bool) (preventsAccidents : Bool) : Bool :=
  maintainsOrder && preventsAccidents

theorem hasRoadTrafficPurposesCase : hasRoadTrafficPurposes true true = true := by decide

example : hasRoadTrafficPurposes true true = true := by decide
example : hasRoadTrafficPurposes false true = false := by decide
```

</details>

> 第八条　机关、部队、企业事业单位、社会团体以及其他组织，应当对本单位的人员开展道路交通安全宣传教育，提高本单位人员的道路交通安全意识，维护道路交通秩序。

[第 8 条 · 单位内部道路交通安全教育 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位内部道路交通安全教育。规定范围内的单位应当对本单位人员开展宣传教育。 -/
def hasInternalTrafficEducationDuty (coveredOrganization : Bool) (ownPersonnel : Bool) : Bool :=
  coveredOrganization && ownPersonnel

theorem hasInternalTrafficEducationDutyCase : hasInternalTrafficEducationDuty true true = true := by decide

example : hasInternalTrafficEducationDuty true true = true := by decide
example : hasInternalTrafficEducationDuty true false = false := by decide
```

</details>

> 第十条　交通部门应当组织、指导、监督交通运输企业开展道路交通安全教育，对交通运输企业的交通事故和道路交通安全违法行为应当定期进行通报。

[第 10 条 · 交通部门定期通报 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通部门定期通报。运输企业的道路交通事故或安全违法行为纳入定期通报。 -/
def includedInPeriodicNotice (transportEnterprise : Bool) (accident : Bool) (violation : Bool) : Bool :=
  transportEnterprise && (accident || violation)

theorem includedInPeriodicNoticeCase : includedInPeriodicNotice true false true = true := by decide

example : includedInPeriodicNotice true false true = true := by decide
example : includedInPeriodicNotice false true true = false := by decide
```

</details>

> 第十二条　市公安机关交通管理部门应制定道路交通安全管理措施，依法履行职责，严格、公正、文明执法。

[第 12 条 · 制定道路交通安全管理措施 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定道路交通安全管理措施。由市公安机关交通管理部门制定道路交通安全管理措施。 -/
def hasMeasureDraftingDuty (cityLevel : Bool) (publicSecurityTrafficDepartment : Bool) : Bool :=
  cityLevel && publicSecurityTrafficDepartment

theorem hasMeasureDraftingDutyCase : hasMeasureDraftingDuty true true = true := by decide

example : hasMeasureDraftingDuty true true = true := by decide
example : hasMeasureDraftingDuty false true = false := by decide
```

</details>

> 第十四条　车辆管理单位应当遵循"谁主管、谁负责"的原则，落实交通安全责任制。车辆管理单位的法定代表人或者主要负责人为交通安全责任制的第一责任人，全面负责交通安全责任制的组织实施。

[第 14 条 · 交通安全责任制的第一责任人 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交通安全责任制的第一责任人。车辆管理单位的法定代表人或主要负责人为第一责任人。 -/
def isPrimaryTrafficSafetyOfficer (vehicleManagementUnit : Bool) (legalRepresentative : Bool) (principalOfficer : Bool) : Bool :=
  vehicleManagementUnit && (legalRepresentative || principalOfficer)

theorem isPrimaryTrafficSafetyOfficerCase : isPrimaryTrafficSafetyOfficer true false true = true := by decide

example : isPrimaryTrafficSafetyOfficer true false true = true := by decide
example : isPrimaryTrafficSafetyOfficer true false false = false := by decide
```

</details>

> 第十六条　运输单位应当履行下列职责：
> （一）制定生产经营指标或者签订承包、租赁、转包、挂靠、资产抵押经营等合同时，必须同时签订相应的交通安全责任书；
> （二）建立安全行车管理台帐，主要包括：道路交通事故记录、道路交通违法记录、车辆安全行车里程记录、驾驶员出市境记录、车辆各级保养和检修记录、单位安全行车状况分析等；
> （三）做好车辆运输过程中的现场监督管理，维护营运场所的交通秩序；
> （四）承运危险品等特殊物品运输的，应当制订相应的防范措施，确保运输安全；
> （五）及时了解、掌握驾驶员工作强度及遵守规章情况，采取切实措施，防止疲劳驾车和超载、超员等违法行为的发生；
> （六）对当月违法记分累计满6分以上、记分周期内记分累计满12分以上或者发生重、特大交通事故的驾驶员实施离岗培训。

[第 16 条 · 签订交通安全责任书 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 签订交通安全责任书。制定生产经营指标或者签订所列经营合同时，同时签订相应责任书。 -/
def needsTrafficResponsibilityAgreement (setsOperatingTargets : Bool) (signsCoveredContract : Bool) : Bool :=
  setsOperatingTargets || signsCoveredContract

theorem needsTrafficResponsibilityAgreementCase : needsTrafficResponsibilityAgreement false true = true := by decide

example : needsTrafficResponsibilityAgreement false true = true := by decide
example : needsTrafficResponsibilityAgreement false false = false := by decide
```

</details>

> 第十八条　未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间驾驶机动车，或者将机动车交由未取得机动车驾驶证、机动车驾驶证被吊销或者被暂扣期间的人驾驶的，由公安机关交通管理部门按下列规定处罚：
> （一）驾驶营运客车的，处2000元罚款；
> （二）驾驶非营运客车的，处1500元罚款；
> （三）驾驶载货汽车的，处1000元罚款；
> （四）驾驶拖拉机、摩托车等其他机动车的，处以200元罚款。

[第 18 条 · 营运客车的处罚条件 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营运客车的处罚条件。营运客车在无证、证件被吊销或被暂扣期间情形下驾驶或被交由相关人员驾驶，适用二千元档。 -/
def operatingPassengerFine (commercialPassengerVehicle coveredLicenceStatus drove entrusted : Bool) : Option Nat :=
  if commercialPassengerVehicle && coveredLicenceStatus && (drove || entrusted)
  then some 2000 else none

theorem operatingPassengerFineAppliesCase : operatingPassengerFine true true false true = some 2000 := rfl

example : operatingPassengerFine true true true false = some 2000 := rfl
example : operatingPassengerFine true false true false = none := rfl
example : operatingPassengerFine false true true false = none := rfl
```

</details>

> 第二十二条　叉车、履带式工程作业车等专用机械或专用设备违反规定在道路上行驶的，由公安机关交通管理部门处以1000元罚款。

[第 22 条 · 专用机械或设备违规上道路 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L114)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专用机械或设备违规上道路。专用机械或专用设备违规在道路上行驶适用一千元罚款。 -/
def specialEquipmentFine (specialEquipment unlawfulRoadUse : Bool) : Option Nat :=
  if specialEquipment && unlawfulRoadUse then some 1000 else none

theorem specialEquipmentFineAppliesCase : specialEquipmentFine true true = some 1000 := rfl

example : specialEquipmentFine false true = none := rfl
example : specialEquipmentFine true false = none := rfl
```

</details>

> 第二十三条　违反本条例第十五条、第十六条规定，并且具有多次违法或者发生重、特大交通事故的，由公安机关交通管理部门责令限期整改；逾期不整改的，禁止其机动车上道路行驶。对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；后果严重构成犯罪的，依法追究刑事责任。

[第 23 条 · 限期整改的适用条件 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限期整改的适用条件。违反第十五或第十六条，并有多次违法或重大、特大事故的，应责令限期整改。 -/
def mustOrderRectification (breachOfArticleFifteenOrSixteen : Bool) (repeatedViolations : Bool) (majorCrash : Bool) : Bool :=
  breachOfArticleFifteenOrSixteen && (repeatedViolations || majorCrash)

theorem mustOrderRectificationCase : mustOrderRectification true false true = true := by decide

example : mustOrderRectification true false true = true := by decide
example : mustOrderRectification false true true = false := by decide
```

</details>

> 第二十四条　违反道路交通安全法律、法规的其他违法行为，由公安机关交通管理部门依法予以处罚。

[第 24 条 · 其他违法行为的处罚权限 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他违法行为的处罚权限。其他道路交通安全违法行为由公安机关交通管理部门依法处罚。 -/
def hasOtherRoadViolationAuthority (otherRoadSafetyViolation : Bool) (trafficPoliceDepartment : Bool) : Bool :=
  otherRoadSafetyViolation && trafficPoliceDepartment

theorem hasOtherRoadViolationAuthorityCase : hasOtherRoadViolationAuthority true true = true := by decide

example : hasOtherRoadViolationAuthority true true = true := by decide
example : hasOtherRoadViolationAuthority false true = false := by decide
```

</details>

> 第二十六条　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。

[第 26 条 · 对行政处罚不服的救济 · 查看 Lean 形式化](乌鲁木齐市道路交通安全管理条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对行政处罚不服的救济。可依法选择行政复议或诉讼。 -/
def mayChallengeTrafficPenalty (disputedAdministrativePenalty : Bool) (reconsideration : Bool) (lawsuit : Bool) : Bool :=
  disputedAdministrativePenalty && (reconsideration || lawsuit)

theorem mayChallengeTrafficPenaltyCase : mayChallengeTrafficPenalty true false true = true := by decide

example : mayChallengeTrafficPenalty true false true = true := by decide
example : mayChallengeTrafficPenalty false true true = false := by decide
```

</details>

### [乌鲁木齐市防雷减灾管理条例](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161)

国家库快照版本 ff8080816f21a161016f285e69511161。

> 第十一条　本条例所称雷电防护装置（以下简称防雷装置），是指接闪器、引下线、接地装置、电涌保护器及其他连接导体的总称。

[第 11 条 · 防雷装置的法定分类 · 查看 Lean 形式化](乌鲁木齐市防雷减灾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 防雷装置的法定分类。将条文列举的五类部件统一归入防雷装置 -/
inductive LightningProtectionComponent where
  | airTerminal | downConductor | earthingDevice | surgeProtector
  | otherConnectingConductor | unrelated

def withinLightningProtectionDefinition : LightningProtectionComponent → Bool
  | .unrelated => false
  | _ => true

theorem other_connecting_conductor_included :
    withinLightningProtectionDefinition .otherConnectingConductor = true := rfl

example : withinLightningProtectionDefinition .surgeProtector = true := rfl
example : withinLightningProtectionDefinition .unrelated = false := rfl
```

</details>

### [乌鲁木齐市高新技术产业开发区管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a)

国家库快照版本 2c90e5ba6a291d8f016d6739fb99606a。

> 第六条　管委会对高新区的集中开发建设区、科技园区、工业园区、创业园区和出口加工可实行封闭式管理。

[第 6 条 · 管理授权行政适用条件 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理授权行政适用条件。管委会对条文明列开发区、园区及出口加工区可实行封闭管理。模型仅核对主管权限及适用区域。 -/
def developmentZoneManagementAuthority (zoneManagementCommittee listedDevelopmentArea : Bool) : Bool :=
  zoneManagementCommittee && listedDevelopmentArea

theorem developmentZoneManagementAuthorityIff (zoneManagementCommittee listedDevelopmentArea : Bool) :
    developmentZoneManagementAuthority zoneManagementCommittee listedDevelopmentArea = true ↔ zoneManagementCommittee = true ∧ listedDevelopmentArea = true := by
  simp [developmentZoneManagementAuthority, Bool.and_eq_true]

example : developmentZoneManagementAuthority true true = true := by decide
example : developmentZoneManagementAuthority false true = false := by decide
example : developmentZoneManagementAuthority true false = false := by decide
```

</details>

> 第八条　高新区所在区（县）人民政府和市政府各工作部门应为高新区的发展创造良好的投资与经营环境，高新区应支持所在区（县）发展经济，配合市政府各工作部门的工作。

[第 8 条 · 区县和市级部门协作 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区县和市级部门协作。区县政府及市部门改善投资经营环境，高新区支持属地区县并配合市政府部门。 -/
def highTechZoneGovernmentSupport (districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments : Bool) : Bool :=
  districtImprovesInvestmentEnvironment && cityDepartmentsImproveBusinessEnvironment && zoneSupportsDistrictEconomy && zoneCooperatesWithMunicipalDepartments

theorem highTechZoneGovernmentSupportIff (districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments : Bool) :
    highTechZoneGovernmentSupport districtImprovesInvestmentEnvironment cityDepartmentsImproveBusinessEnvironment zoneSupportsDistrictEconomy zoneCooperatesWithMunicipalDepartments = true ↔ districtImprovesInvestmentEnvironment = true ∧ cityDepartmentsImproveBusinessEnvironment = true ∧ zoneSupportsDistrictEconomy = true ∧ zoneCooperatesWithMunicipalDepartments = true := by
  simp [highTechZoneGovernmentSupport, Bool.and_eq_true, and_assoc]

example : highTechZoneGovernmentSupport true true true true = true := by decide
example : highTechZoneGovernmentSupport false true true true = false := by decide
example : highTechZoneGovernmentSupport true false true true = false := by decide
example : highTechZoneGovernmentSupport true true false true = false := by decide
example : highTechZoneGovernmentSupport true true true false = false := by decide
```

</details>

> 第十二条　管委会所属的工作部门可依法对管理中发现的违法行为予以行政处罚。

[第 12 条 · 行政处罚权限条件 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚权限条件。管委会工作部门对管理中发现违法可依法处罚。 -/
def highTechZoneAdministrativePenaltyScope (committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority : Bool) : Bool :=
  committeeDepartment && violationFoundDuringManagement && lawfulPenaltyAuthority

theorem highTechZoneAdministrativePenaltyScopeIff (committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority : Bool) :
    highTechZoneAdministrativePenaltyScope committeeDepartment violationFoundDuringManagement lawfulPenaltyAuthority = true ↔ committeeDepartment = true ∧ violationFoundDuringManagement = true ∧ lawfulPenaltyAuthority = true := by
  simp [highTechZoneAdministrativePenaltyScope, Bool.and_eq_true, and_assoc]

example : highTechZoneAdministrativePenaltyScope true true true = true := by decide
example : highTechZoneAdministrativePenaltyScope false true true = false := by decide
example : highTechZoneAdministrativePenaltyScope true false true = false := by decide
example : highTechZoneAdministrativePenaltyScope true true false = false := by decide
```

</details>

> 第十八条　土地使用权出让或转让的受让人，可依法将其受让的土地使用权用于抵押、担保。

[第 18 条 · 土地使用权抵押担保 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土地使用权抵押担保。出让或转让取得的土地使用权，可由受让人依法用于抵押和担保。 -/
def landRightSecurityPermission (transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity : Bool) : Bool :=
  transferee && rightObtainedByGrantOrTransfer && lawfulMortgageOrSecurity

theorem landRightSecurityPermissionIff (transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity : Bool) :
    landRightSecurityPermission transferee rightObtainedByGrantOrTransfer lawfulMortgageOrSecurity = true ↔ transferee = true ∧ rightObtainedByGrantOrTransfer = true ∧ lawfulMortgageOrSecurity = true := by
  simp [landRightSecurityPermission, Bool.and_eq_true, and_assoc]

example : landRightSecurityPermission true true true = true := by decide
example : landRightSecurityPermission false true true = false := by decide
example : landRightSecurityPermission true false true = false := by decide
example : landRightSecurityPermission true true false = false := by decide
```

</details>

> 第二十条　在高新区投资兴办各类企、事业项目或从事高新技术企业，应当向管委会提出申请，按规定权限审查批准后，依法办理工商登记和税务登记等手续。

[第 20 条 · 高新区项目办理登记 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区项目办理登记。在高新区投资兴办企事业项目或从事高新技术企业，应向管委会申请并按规定权限获批后依法办理登记。 -/
def registrationStage (inZone establishesProject conductsHighTechBusiness
    appliesToCommittee approvedWithinAuthority : Bool) : Bool :=
  inZone && (establishesProject || conductsHighTechBusiness) &&
    appliesToCommittee && approvedWithinAuthority

theorem registrationStage_of_project_and_approval
    (appliesToCommittee approvedWithinAuthority : Bool)
    (application : appliesToCommittee = true) (approval : approvedWithinAuthority = true) :
    registrationStage true true false appliesToCommittee approvedWithinAuthority = true := by
  simp [registrationStage, application, approval]

example : registrationStage true false true true true = true := by decide
example : registrationStage true true false true false = false := by decide
example : registrationStage false true false true true = false := by decide
```

</details>

> 第二十三条　禁止在高新区兴办法律、法规禁止的或污染环境又无有效治理措施和技术落后的项目。

[第 23 条 · 高新区禁止兴办项目 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 高新区禁止兴办项目。在高新区，法律法规禁止的项目禁止兴办。对同时污染环境、无有效治理措施且技术落后的项目亦适用禁令。 -/
def projectProhibition (inZone prohibitedByLaw polluting effectiveControl
    technologicallyBackward : Bool) : Bool :=
  inZone && (prohibitedByLaw || (polluting && !effectiveControl && technologicallyBackward))

theorem projectProhibition_of_environmental_and_technical_conditions
    (prohibitedByLaw : Bool) :
    projectProhibition true prohibitedByLaw true false true = true := by
  simp [projectProhibition]

example : projectProhibition true false true false true = true := by decide
example : projectProhibition false false true false true = false := by decide
example : projectProhibition true true false true false = true := by decide
```

</details>

> 第三十条　高新区开办创业园区，为归国留学人员、国内外科技人员、高学位获得者创业发展提供优惠条件。

[第 30 条 · 创业园优惠服务 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创业园优惠服务。高新区开办创业园，为所列回国留学、国内外科技及高学位人员创业提供优惠。 -/
def highTechStartupParkSupport (eligibleEntrepreneur coveredStartupDevelopment preferentialConditionsProvided : Bool) : Bool :=
  !(eligibleEntrepreneur && coveredStartupDevelopment) || (preferentialConditionsProvided)
theorem highTechStartupParkSupportRequired (preferentialConditionsProvided : Bool) :
    highTechStartupParkSupport true true preferentialConditionsProvided = true ↔ preferentialConditionsProvided = true := by
  simp [highTechStartupParkSupport]
example : highTechStartupParkSupport true true true = true := by decide
example : highTechStartupParkSupport true true false = false := by decide
```

</details>

> 第三十二条　条例自公布之日起施行。
> —1—

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](乌鲁木齐市高新技术产业开发区管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。原文自公布日施行；题录未载绝对公布日期，模型以已查明的公布日为输入，核对相邻日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def highTechZoneOrdinanceEffective (publication currentDay : Nat) : Bool := decide (publication ≤ currentDay)
theorem highTechZonePublicationBoundary (previousDay : Nat) :
    highTechZoneOrdinanceEffective (previousDay + 1) (previousDay + 1) = true ∧
    highTechZoneOrdinanceEffective (previousDay + 1) previousDay = false := by
  simp [highTechZoneOrdinanceEffective]
example : highTechZoneOrdinanceEffective 51 51 = true := by decide
example : highTechZoneOrdinanceEffective 51 50 = false := by decide
```

</details>

### [乌鲁木齐甘泉堡经济技术开发区（工业区）条例](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b)

索引公布日 2022-06-14，施行日 2022-07-01。

> 第二条　经国务院批准设立的乌鲁木齐甘泉堡经济技术开发区和经自治区人民政府批准设立的乌鲁木齐市甘泉堡工业区（乌鲁木齐市行政区域范围内）的开发、建设和管理，适用本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](乌鲁木齐甘泉堡经济技术开发区（工业区）条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。国务院批准设立的经开区和自治区政府批准设立且在乌鲁木齐市行政区内的工业区，其开发、建设和管理适用条例。 -/
inductive ZoneActivity where
  | develop | construct | manage | unrelated

def zoneCovered (economicZone nationalApproval regionalApproval inCity : Bool)
    (activity : ZoneActivity) : Bool :=
  let approved := if economicZone then nationalApproval else regionalApproval && inCity
  match activity with
  | .develop | .construct | .manage => approved
  | .unrelated => false

theorem industrialZoneNeedsCityLocation (inCity : Bool) : zoneCovered false false true inCity .manage = inCity := by
  rfl

example : zoneCovered true true false true .construct = true := by decide
example : zoneCovered false false true false .develop = false := by decide
```

</details>

> 第四条　开发区管委会是自治区人民政府的派出机构，受市人民政府委托，行使市一级经济管理权限和行政管理职能。

[第 4 条 · 管委会职能 · 查看 Lean 形式化](乌鲁木齐甘泉堡经济技术开发区（工业区）条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会职能。管委会是自治区人民政府派出机构，受市政府委托行使市一级经济管理权限和行政管理职能。 -/
inductive DelegatedPower where
  | cityEconomy | cityAdministration | regionalAdministration

inductive AppointingGovernment where
  | region | city
  deriving DecidableEq

def dispatchedByRegionalGovernment (issuer : AppointingGovernment) : Bool :=
  decide (issuer = .region)
example : dispatchedByRegionalGovernment .region = true := rfl
example : dispatchedByRegionalGovernment .city = false := rfl

def delegatedPower (cityEntrusted : Bool) : DelegatedPower → Bool
  | .cityEconomy | .cityAdministration => cityEntrusted
  | .regionalAdministration => false

theorem delegationCoversCityAdministration  : delegatedPower true .cityAdministration = true := by
  rfl

example : delegatedPower true .cityEconomy = true := by decide
example : delegatedPower false .cityEconomy = false := by decide
```

</details>

### [乌鲁木齐经济技术开发区管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665)

索引公布日 2020-11-19，施行日 2021-01-01。

> 第二条　经国务院批准设立的乌鲁木齐经济技术开发区（以下简称经开区）的建设、开发、管理适用于本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。国务院批准设立的经开区的建设、开发和管理纳入条例范围。 -/
def coveredActivity (stateCouncilApproved : Bool) (activity : Nat) : Bool :=
  stateCouncilApproved && decide (activity < 3)

theorem approvedEconomicZoneActivitiesCovered  : coveredActivity true 0 = true ∧ coveredActivity true 1 = true ∧ coveredActivity true 2 = true := by
  exact ⟨rfl, rfl, rfl⟩

example : coveredActivity true 2 = true := by decide
example : coveredActivity false 2 = false := by decide
```

</details>

> 第十二条　经开区管委会支持银行、证券、保险、信托等金融机构在经开区设立总部或分支机构，支持设立律师、公证、会计、信用、认证、检测、审计、评估、信息咨询、代理等中介服务机构，为生产经营和创新创业活动提供服务。

[第 12 条 · 机构设立支持 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机构设立支持。管委会支持区内金融机构总部、分支机构及列举的中介服务机构设立。 -/
inductive EstablishmentsupportItem where
  | financialHeadquarters
  | financialBranch
  | intermediaryService
  | outOfZoneHeadquarters

def establishmentSupport : EstablishmentsupportItem → Bool
  | .financialHeadquarters => true
  | .financialBranch => true
  | .intermediaryService => true
  | .outOfZoneHeadquarters => false

theorem financialHeadquartersSupported  : establishmentSupport .financialHeadquarters = true := by
  rfl

example : establishmentSupport .intermediaryService = true := by decide
example : establishmentSupport .outOfZoneHeadquarters = false := by decide
```

</details>

> 第十三条　经开区管委会建立健全外商投资促进体系，支持整合外商交流和经贸合作资源，建设开放战略通道和对外合作平台，建立与国际贸易投资通行规则相衔接的制度体系和监管服务模式。

[第 13 条 · 外商投资促进 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 外商投资促进。管委会建立健全促进体系，支持资源整合、建设开放通道和平台，并衔接国际贸易投资通行规则。 -/
inductive PromotionmeasureItem where
  | cooperationPlatform
  | promotionSystem
  | resourceIntegration
  | strategicChannel
  | alignedFramework
  | unconditionalSubsidy

def promotionMeasure : PromotionmeasureItem → Bool
  | .cooperationPlatform => true
  | .promotionSystem => true
  | .resourceIntegration => true
  | .strategicChannel => true
  | .alignedFramework => true
  | .unconditionalSubsidy => false

theorem cooperationPlatformListed  : promotionMeasure .cooperationPlatform = true := by
  rfl

example : promotionMeasure .alignedFramework = true := by decide
example : promotionMeasure .unconditionalSubsidy = false := by decide
```

</details>

> 第十五条　经开区管委会结合产业发展方向，依法制定相应的招商引资优惠政策和产业支持政策，加大对高新技术产业、战略性新兴产业等产业的支持力度。

[第 15 条 · 产业政策 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业政策。管委会结合产业发展方向依法制定招商引资优惠及产业支持政策，并加大对高新技术和战略性新兴产业的支持。 -/
inductive NamedindustryItem where
  | highTechnology
  | strategicEmerging
  | unspecified

def namedIndustry : NamedindustryItem → Bool
  | .highTechnology => true
  | .strategicEmerging => true
  | .unspecified => false

theorem highTechnologyIndustryListed  : namedIndustry .highTechnology = true := by
  rfl

example : namedIndustry .strategicEmerging = true := by decide
example : namedIndustry .unspecified = false := by decide
```

</details>

> 第十六条　经开区管委会支持市场主体创新能力建设，支持多渠道增加创新投入，支持众创空间、科技企业孵化器和加速器建设和发展，推动产学研协同创新，促进科技成果产业化。

[第 16 条 · 创新支持 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 创新支持。管委会支持创新能力建设、多渠道投入、创新载体发展，推动产学研协同并促进成果产业化。 -/
inductive InnovationmeasureItem where
  | incubator
  | capability
  | fundingChannels
  | makerspace
  | accelerator
  | collaboration
  | industrialization
  | guaranteedFunding

def innovationMeasure : InnovationmeasureItem → Bool
  | .incubator => true
  | .capability => true
  | .fundingChannels => true
  | .makerspace => true
  | .accelerator => true
  | .collaboration => true
  | .industrialization => true
  | .guaranteedFunding => false

theorem incubatorDevelopmentListed  : innovationMeasure .incubator = true := by
  rfl

example : innovationMeasure .industrialization = true := by decide
example : innovationMeasure .guaranteedFunding = false := by decide
```

</details>

> 第十八条　经开区创新选人用人机制，经批准可实行聘任制、绩效考核制等，允许实行兼职兼薪、年薪制、协议工资制等多种分配方式。

[第 18 条 · 选人用人机制 · 查看 Lean 形式化](乌鲁木齐经济技术开发区管理条例.lean#L127)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 选人用人机制。聘任制、绩效考核制经批准可以实行，条文并列举允许采用的多种分配方式。 -/
inductive PersonnelMeasure where
  | appointment | performanceReview | concurrentPay | annualSalary | negotiatedPay

def mayUseMeasure (approved : Bool) : PersonnelMeasure → Bool
  | .appointment | .performanceReview => approved
  | .concurrentPay | .annualSalary | .negotiatedPay => true

theorem appointmentRequiresApproval (approved : Bool) : mayUseMeasure approved .appointment = approved := by
  rfl

example : mayUseMeasure true .performanceReview = true := by decide
example : mayUseMeasure false .appointment = false := by decide
```

</details>

### [乌鲁木齐高新技术产业开发区管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d)

索引公布日 2020-11-18，施行日 2021-01-01。

> 第二条　经国务院批准设立的乌鲁木齐高新技术产业开发区（以下简称高新区）的建设、开发、管理适用于本条例。

[第 2 条 · 适用范围 · 查看 Lean 形式化](乌鲁木齐高新技术产业开发区管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。国务院批准设立的高新区的建设、开发和管理纳入条例范围。 -/
def coveredActivity (stateCouncilApproved : Bool) (activity : Nat) : Bool :=
  stateCouncilApproved && decide (activity < 3)

theorem approvedHighTechZoneActivitiesCovered  : coveredActivity true 0 = true ∧ coveredActivity true 1 = true ∧ coveredActivity true 2 = true := by
  exact ⟨rfl, rfl, rfl⟩

example : coveredActivity true 2 = true := by decide
example : coveredActivity true 3 = false := by decide
```

</details>

> 第十三条　高新区管委会应发挥协调职能，重点支持新一代信息技术、新材料、现代服务业、大健康等产业的发展，构建产业体系。

[第 13 条 · 产业支持 · 查看 Lean 形式化](乌鲁木齐高新技术产业开发区管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 产业支持。高新区管委会发挥协调职能，重点支持列举的产业并构建产业体系。 -/
inductive NamedpriorityItem where
  | informationTechnology
  | newMaterials
  | modernServices
  | healthIndustry
  | unspecified

def namedPriority : NamedpriorityItem → Bool
  | .informationTechnology => true
  | .newMaterials => true
  | .modernServices => true
  | .healthIndustry => true
  | .unspecified => false

theorem informationTechnologyPriority  : namedPriority .informationTechnology = true := by
  rfl

example : namedPriority .healthIndustry = true := by decide
example : namedPriority .unspecified = false := by decide
```

</details>

> 第十四条　高新区管委会建立资源共享激励机制，支持大型科学仪器设备、科技文献、科技数据、实验室等科技资源开放共享，引导各类科技资源面向社会提供服务。

[第 14 条 · 科技资源共享 · 查看 Lean 形式化](乌鲁木齐高新技术产业开发区管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技资源共享。高新区管委会建立资源共享激励机制，支持列举的科技资源开放并引导各类科技资源面向社会服务。 -/
inductive NamedresourceItem where
  | largeInstruments
  | scientificLiterature
  | scientificData
  | laboratories
  | unspecified

def namedResource : NamedresourceItem → Bool
  | .largeInstruments => true
  | .scientificLiterature => true
  | .scientificData => true
  | .laboratories => true
  | .unspecified => false

theorem largeScientificInstrumentsListed  : namedResource .largeInstruments = true := by
  rfl

example : namedResource .laboratories = true := by decide
example : namedResource .unspecified = false := by decide
```

</details>

### [乌鲁木齐市客运出租汽车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1)

索引公布日 2025-12-15。

> 第三十条　本条例自2026年1月1日起施行。

[第 30 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [乌鲁木齐市人大常委会讨论、决定重大事项](原文/乌鲁木齐市人大常委会讨论、决定重大事项.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f) | 14 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 5 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 6 条 · 清单义务适用](条文补录2001.lean#L13) · [第 7 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 8 条 · 办理场合与履行记录](条文补录10701.lean#L12) · [9](乌鲁木齐市人大常委会讨论、决定重大事项.lean#L11) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 14 条 · 何时开始施行](条文补录14201.lean#L14) |
| [乌鲁木齐市人民代表大会代表建议、批评、意见办理规则](原文/乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907351a501914b8328b621fd) | 25 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [2](乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.lean#L11) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 7 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 办理管理主体](条文补录2201.lean#L12) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 可选行为记录](条文补录9901.lean#L12) · [第 12 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 阶段义务](条文补录501.lean#L28) · [15](乌鲁木齐市人民代表大会代表建议、批评、意见办理规则.lean#L24) · [第 16 条 · 数量上限](条文补录101.lean#L13) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 条件义务](条文补录401.lean#L41) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 22 条 · 并列两项任务](条文补录1101.lean#L13) · [第 23 条 · 义务](行为规范001.lean#L28) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 25 条 · 何时开始施行](条文补录14201.lean#L31) |
| [乌鲁木齐市公共场所禁止吸烟规定](原文/乌鲁木齐市公共场所禁止吸烟规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856d4091622) | 14 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [2](乌鲁木齐市公共场所禁止吸烟规定.lean#L11) · [第 3 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 5 条 · 分项义务](条文补录301.lean#L89) · [6](乌鲁木齐市公共场所禁止吸烟规定.lean#L36) · [第 7 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 8 条 · 罚款区间](数值规则.lean#L11) · [9](乌鲁木齐市公共场所禁止吸烟规定.lean#L55) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 11 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 12 条 · 分句明示条件·完整前件与可选分支](条文补录18001.lean#L11) · [第 13 条 · 办理管理主体](条文补录2201.lean#L25) · [第 14 条 · 何时开始施行](条文补录14201.lean#L59) |
| [乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定](原文/乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095) | 13 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 4 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 5 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [7](乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定.lean#L11) · [第 8 条 · 分项义务](条文补录301.lean#L108) · [第 9 条 · 局部规范明示行为与前置范围](条文补录21701.lean#L9) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 11 条 · 罚款区间](数值规则.lean#L24) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 13 条 · 何时开始施行](条文补录14201.lean#L73) |
| [乌鲁木齐市养犬管理条例](原文/乌鲁木齐市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L141) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L26) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 6 条 · 明示途径核对](条文补录2701.lean#L12) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [9](乌鲁木齐市养犬管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L43) · [第 11 条 · 义务](行为规范001.lean#L86) · [第 12 条 · 全部条件](条文补录001.lean#L56) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 14 条 · 工作日数余量](条文补录001.lean#L73) · [第 15 条 · 日数余量](条文补录001.lean#L86) · [第 16 条 · 日数余量](条文补录001.lean#L99) · [第 17 条 · 义务](行为规范001.lean#L90) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 19 条 · 数量上限](条文补录101.lean#L26) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 明示途径核对](条文补录2701.lean#L25) · [第 22 条 · 立即办理](条文补录1201.lean#L13) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 条件义务](条文补录401.lean#L54) · [第 25 条 · 立即办理](条文补录1201.lean#L26) · [26](乌鲁木齐市养犬管理条例.lean#L26) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 工作日数余量](条文补录001.lean#L115) · [29](乌鲁木齐市养犬管理条例.lean#L53) · [第 30 条 · 期限余量](数值规则.lean#L50) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 32 条 · 明示途径核对](条文补录2701.lean#L38) · [第 33 条 · 罚款区间](条文补录001.lean#L129) · [第 34 条 · 数量上限](条文补录101.lean#L43) · [第 35 条 · 罚款区间](条文补录001.lean#L142) · [第 36 条 · 罚款区间](条文补录001.lean#L155) · [第 37 条 · 罚款区间](条文补录001.lean#L169) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 39 条 · 罚款上限](条文补录101.lean#L56) · [40](乌鲁木齐市养犬管理条例.lean#L73) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 42 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 43 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [44](乌鲁木齐市养犬管理条例.lean#L89) · [第 45 条 · 何时开始施行](条文补录14201.lean#L87) |
| [乌鲁木齐市制定地方性法规条例](原文/乌鲁木齐市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 8 条 · 义务](行为规范001.lean#L97) · [第 9 条 · 主体许可行为](条文补录901.lean#L25) · [第 10 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L12) · [第 11 条 · 并列两项任务](条文补录1101.lean#L39) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 14 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 17 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 18 条 · 派员职责核对](条文补录2801.lean#L26) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 21 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 23 条 · 过半数](条文补录101.lean#L67) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 条件义务](条文补录401.lean#L67) · [第 26 条 · 分句条件义务](条文补录601.lean#L27) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 30 条 · 决定审批主体](条文补录2201.lean#L38) · [第 31 条 · 决定审批主体](条文补录2201.lean#L51) · [第 32 条 · 决定审批主体](条文补录2201.lean#L64) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 34 条 · 事前授权分支核对](条文补录3701.lean#L82) · [第 35 条 · 条件义务](条文补录401.lean#L80) · [第 36 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 37 条 · 可选组织及规划](条文补录3101.lean#L54) · [38](乌鲁木齐市制定地方性法规条例.lean#L13) · [第 39 条 · 并列行为核对](条文补录2301.lean#L12) · [第 40 条 · 可选决策程序](条文补录3101.lean#L68) · [第 41 条 · 可选决策程序](条文补录3101.lean#L82) · [第 42 条 · 可选办理方式](条文补录3101.lean#L96) · [第 43 条 · 过半数](条文补录101.lean#L80) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 45 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 46 条 · 决定审批主体](条文补录2201.lean#L77) · [第 47 条 · 交付表决与表决记录](条文补录11601.lean#L13) · [第 48 条 · 过半数](条文补录101.lean#L93) · [第 49 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 51 条 · 明示途径核对](条文补录2701.lean#L51) · [第 52 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 53 条 · 组织职责核对](条文补录2801.lean#L39) · [第 54 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 55 条 · 并列行为核对](条文补录2301.lean#L26) · [第 56 条 · 日数余量](条文补录001.lean#L182) · [第 57 条 · 未通过议案重新提出](条文补录18601.lean#L26) · [第 58 条 · 及时办理](条文补录1201.lean#L39) · [第 59 条 · 条件义务](条文补录401.lean#L93) · [第 60 条 · 会同办理许可核对](条文补录4401.lean#L12) · [第 61 条 · 日数余量](条文补录001.lean#L195) · [第 62 条 · 义务](行为规范001.lean#L101) · [第 63 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 64 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 65 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 66 条 · 何时开始施行](条文补录14201.lean#L101) |
| [乌鲁木齐市国防教育条例](原文/乌鲁木齐市国防教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128645dfe234e) | 20 | [1](乌鲁木齐市国防教育条例.lean#L11) · [2](乌鲁木齐市国防教育条例.lean#L24) · [3](乌鲁木齐市国防教育条例.lean#L37) · [4](乌鲁木齐市国防教育条例.lean#L50) · [5](乌鲁木齐市国防教育条例.lean#L63) · [6](乌鲁木齐市国防教育条例.lean#L77) · [7](乌鲁木齐市国防教育条例.lean#L95) · [8](乌鲁木齐市国防教育条例.lean#L114) · [9](乌鲁木齐市国防教育条例.lean#L127) · [10](乌鲁木齐市国防教育条例.lean#L140) · [11](乌鲁木齐市国防教育条例.lean#L154) · [12](乌鲁木齐市国防教育条例.lean#L173) · [13](乌鲁木齐市国防教育条例.lean#L191) · [第 14 条 · 可选办理方式](条文补录3101.lean#L110) · [第 15 条 · 义务](行为规范001.lean#L35) · [16](乌鲁木齐市国防教育条例.lean#L204) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L78) · [18](乌鲁木齐市国防教育条例.lean#L217) · [19](乌鲁木齐市国防教育条例.lean#L230) · [20](乌鲁木齐市国防教育条例.lean#L243) |
| [乌鲁木齐市城乡规划管理条例](原文/乌鲁木齐市城乡规划管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0c3894e734ea) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L218) · [第 3 条 · 分项义务](条文补录301.lean#L235) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [第 7 条 · 及时办理](条文补录1201.lean#L65) · [第 8 条 · 办理管理主体](条文补录2201.lean#L90) · [9](乌鲁木齐市城乡规划管理条例.lean#L11) · [第 10 条 · 规划方案核对](条文补录1401.lean#L52) · [第 11 条 · 会同分工核对](条文补录4401.lean#L28) · [第 12 条 · 制定编制主体](条文补录2201.lean#L103) · [第 13 条 · 义务](行为规范001.lean#L146) · [第 14 条 · 数量下限](条文补录101.lean#L128) · [第 15 条 · 义务](行为规范001.lean#L150) · [第 16 条 · 并列行为核对](条文补录2301.lean#L40) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 18 条 · 列举情形之一](条文补录301.lean#L256) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 20 条 · 期限余量](数值规则.lean#L91) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 22 条 · 事后履责分支核对](条文补录3701.lean#L124) · [第 23 条 · 条件义务](条文补录401.lean#L119) · [第 24 条 · 事后履责分支核对](条文补录3701.lean#L138) · [第 25 条 · 阶段义务](条文补录501.lean#L54) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 28 条 · 分项义务](条文补录301.lean#L276) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L78) · [第 30 条 · 条件履责分支核对](条文补录3701.lean#L152) · [第 31 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 32 条 · 任一情形](条文补录001.lean#L254) · [第 33 条 · 工作日数余量](条文补录001.lean#L272) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 38 条 · 义务](行为规范001.lean#L154) · [第 39 条 · 两项明确义务](条文补录601.lean#L92) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 41 条 · 条件义务](条文补录401.lean#L145) · [第 42 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 43 条 · 义务与禁止](条文补录601.lean#L105) · [第 44 条 · 义务](行为规范001.lean#L158) · [第 45 条 · 倍数罚款](条文补录101.lean#L140) · [第 46 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 47 条 · 任一情形](条文补录001.lean#L285) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 49 条 · 任一情形](条文补录001.lean#L303) · [第 50 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 51 条 · 罚款区间](条文补录001.lean#L319) · [第 52 条 · 罚款区间](条文补录001.lean#L332) · [53](乌鲁木齐市城乡规划管理条例.lean#L33) · [第 54 条 · 条件许可行为](条文补录901.lean#L64) · [第 55 条 · 何时开始施行](条文补录14201.lean#L146) |
| [乌鲁木齐市城市供水用水条例](原文/乌鲁木齐市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L296) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L29) · [第 6 条 · 义务](行为规范001.lean#L165) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 标准规范核对](条文补录1401.lean#L65) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 13 条 · 条件禁止](条文补录401.lean#L158) · [第 14 条 · 明确事项核对](条文补录3001.lean#L38) · [第 15 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 数量下限](条文补录101.lean#L156) · [第 18 条 · 分项义务](条文补录301.lean#L312) · [第 19 条 · 全部条件](条文补录001.lean#L346) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 21 条 · 条件义务](条文补录401.lean#L171) · [第 22 条 · 提前量](条文补录101.lean#L172) · [第 23 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L30) · [第 24 条 · 提前量](条文补录101.lean#L183) · [第 25 条 · 义务](行为规范001.lean#L169) · [第 26 条 · 提前量](条文补录101.lean#L194) · [第 27 条 · 期限余量](数值规则.lean#L106) · [第 28 条 · 并列原则核对](条文补录1401.lean#L78) · [第 29 条 · 义务](行为规范001.lean#L173) · [第 30 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [31](乌鲁木齐市城市供水用水条例.lean#L11) · [第 32 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 33 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 34 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 35 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 36 条 · 禁止行为](条文补录001.lean#L367) · [第 37 条 · 办理管理主体](条文补录2201.lean#L116) · [第 38 条 · 义务](行为规范001.lean#L177) · [39](乌鲁木齐市城市供水用水条例.lean#L33) · [第 40 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L48) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 42 条 · 阶段义务](条文补录501.lean#L67) · [第 43 条 · 禁止](行为规范001.lean#L181) · [第 44 条 · 擅自行为限制](条文补录1301.lean#L52) · [第 45 条 · 禁止行为](条文补录001.lean#L383) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 47 条 · 罚款区间](条文补录001.lean#L401) · [第 48 条 · 罚款区间](条文补录001.lean#L414) · [第 49 条 · 任一情形](条文补录001.lean#L430) · [第 50 条 · 罚款区间](条文补录001.lean#L446) · [第 51 条 · 罚款区间](条文补录001.lean#L459) · [第 52 条 · 罚款区间](条文补录001.lean#L472) · [第 53 条 · 罚款区间](条文补录001.lean#L485) · [第 54 条 · 处罚条件及认定核对](条文补录13701.lean#L101) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 56 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 57 条 · 何时开始施行](条文补录14201.lean#L160) |
| [乌鲁木齐市城市市容和环境卫生管理条例](原文/乌鲁木齐市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6783950a6079) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L339) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L78) · [7](乌鲁木齐市城市市容和环境卫生管理条例.lean#L11) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 及时办理](条文补录1201.lean#L104) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 12 条 · 禁止](行为规范001.lean#L188) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 16 条 · 规定要求核对](条文补录1401.lean#L91) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 19 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L66) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L101) · [第 23 条 · 明示严禁分句的触发与排除](条文补录30201.lean#L9) · [第 24 条 · 组织实施主体](条文补录2201.lean#L129) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L84) · [第 26 条 · 办理管理主体](条文补录2201.lean#L142) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 28 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L102) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 30 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L120) · [31](乌鲁木齐市城市市容和环境卫生管理条例.lean#L25) · [第 32 条 · 制定编制主体](条文补录2201.lean#L155) · [第 33 条 · 必经手续要求](条文补录3501.lean#L13) · [第 34 条 · 标准规范核对](条文补录1401.lean#L104) · [第 35 条 · 组织实施主体](条文补录2201.lean#L168) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 37 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 38 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L92) · [第 39 条 · 任一情形](条文补录001.lean#L498) · [第 40 条 · 罚款区间](条文补录001.lean#L519) · [第 41 条 · 会同分工核对](条文补录4401.lean#L44) · [第 42 条 · 任一情形](条文补录001.lean#L535) · [第 43 条 · 罚款区间](数值规则.lean#L119) · [第 44 条 · 处罚条件及认定核对](条文补录13701.lean#L119) · [第 45 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 47 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L45) · [第 48 条 · 何时开始施行](条文补录14201.lean#L174) |
| [乌鲁木齐市城市热力管理条例](原文/乌鲁木齐市城市热力管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136) | 59 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L355) · [第 3 条 · 直接负责事项](条文补录801.lean#L101) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 7 条 · 表彰奖励适用对象核对](条文补录4801.lean#L12) · [第 8 条 · 会同办理](条文补录1201.lean#L117) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 12 条 · 分句条件义务](条文补录601.lean#L118) · [第 13 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 条件义务](条文补录401.lean#L223) · [第 15 条 · 条件许可行为](条文补录901.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L195) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 19 条 · 禁止行为](条文补录001.lean#L627) · [第 20 条 · 全部条件](条文补录001.lean#L644) · [21](乌鲁木齐市城市热力管理条例.lean#L11) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 23 条 · 期限余量](数值规则.lean#L145) · [第 24 条 · 义务](行为规范001.lean#L199) · [第 25 条 · 擅自行为限制](条文补录1301.lean#L182) · [第 26 条 · 提前量](条文补录101.lean#L205) · [第 27 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L166) · [第 30 条 · 立即办理](条文补录1201.lean#L130) · [第 31 条 · 规定要求核对](条文补录1401.lean#L130) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 33 条 · 可选申请及提议](条文补录3101.lean#L124) · [第 34 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L174) · [第 35 条 · 并列行为核对](条文补录2301.lean#L110) · [第 36 条 · 配合职责核对](条文补录2801.lean#L65) · [第 37 条 · 禁止行为](条文补录001.lean#L664) · [第 38 条 · 制定编制主体](条文补录2201.lean#L207) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 40 条 · 条件义务](条文补录401.lean#L236) · [第 41 条 · 会同分工核对](条文补录4401.lean#L60) · [第 42 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L192) · [第 43 条 · 前件合读与禁止行为](条文补录15301.lean#L119) · [第 44 条 · 日数余量](条文补录001.lean#L681) · [第 45 条 · 义务](行为规范001.lean#L203) · [第 46 条 · 并列两项任务](条文补录1101.lean#L52) · [第 47 条 · 义务](行为规范001.lean#L207) · [第 48 条 · 任一情形](条文补录001.lean#L695) · [第 49 条 · 罚款区间](条文补录001.lean#L712) · [第 50 条 · 任一情形](条文补录001.lean#L727) · [第 51 条 · 罚款区间](条文补录001.lean#L746) · [第 52 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 53 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 54 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 56 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 57 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L79) · [第 58 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 59 条 · 何时开始施行](条文补录14201.lean#L205) |
| [乌鲁木齐市城市节约用水管理条例](原文/乌鲁木齐市城市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L210) · [第 3 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L174) · [第 5 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L228) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 8 条 · 义务](行为规范001.lean#L244) · [第 9 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 10 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录18001.lean#L28) · [第 11 条 · 日数余量](条文补录001.lean#L835) · [第 12 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L246) · [13](乌鲁木齐市城市节约用水管理条例.lean#L11) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L49) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L264) · [第 17 条 · 分句条件禁止](条文补录601.lean#L170) · [第 18 条 · 分句条件禁止](条文补录601.lean#L183) · [第 19 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L228) · [第 22 条 · 义务](行为规范001.lean#L248) · [第 23 条 · 罚款区间](数值规则.lean#L185) · [第 24 条 · 罚款区间](条文补录001.lean#L848) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 26 条 · 分句明示条件·完整前件与可选分支](条文补录18001.lean#L45) · [第 27 条 · 处分对象及认定核对](条文补录14802.lean#L11) · [第 28 条 · 何时开始施行](条文补录14201.lean#L247) |
| [乌鲁木齐市城市道路照明设施管理条例](原文/乌鲁木齐市城市道路照明设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f) | 24 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 9 条 · 并列行为核对](条文补录2301.lean#L138) · [第 10 条 · 条件禁止](条文补录401.lean#L15) · [第 11 条 · 标准规范核对](条文补录1401.lean#L156) · [第 12 条 · 列举首项与共同条件之按项核对办理规定](条文补录18701.lean#L33) · [第 13 条 · 并列行为核对](条文补录2301.lean#L152) · [第 14 条 · 列举首项与共同条件之按项核对明列禁止](条文补录18701.lean#L54) · [第 15 条 · 必经手续要求](条文补录3501.lean#L55) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 17 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L282) · [第 18 条 · 明示条件下不受特定限制](条文补录23201.lean#L8) · [第 19 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L83) · [20](乌鲁木齐市城市道路照明设施管理条例.lean#L11) · [第 21 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L96) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 23 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 24 条 · 何时开始施行](条文补录14201.lean#L261) |
| [乌鲁木齐市居家养老服务条例](原文/乌鲁木齐市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 5 条 · 分项义务](条文补录301.lean#L520) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 12 条 · 禁止](行为规范001.lean#L269) · [第 13 条 · 分句条件义务](条文补录601.lean#L209) · [第 14 条 · 标准规范核对](条文补录1401.lean#L169) · [第 15 条 · 义务](行为规范001.lean#L273) · [第 16 条 · 义务](行为规范001.lean#L277) · [第 17 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 义务](行为规范001.lean#L281) · [第 20 条 · 公示公开要求](条文补录2401.lean#L37) · [第 21 条 · 并列两项任务](条文补录1101.lean#L78) · [第 22 条 · 罚款区间](数值规则.lean#L215) · [第 23 条 · 罚款区间](条文补录001.lean#L1072) · [第 24 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [26](乌鲁木齐市居家养老服务条例.lean#L11) |
| [乌鲁木齐市机动车停车场管理条例](原文/乌鲁木齐市机动车停车场管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L612) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L221) · [第 5 条 · 并列原则核对](条文补录1401.lean#L182) · [第 6 条 · 鼓励和支持措施的记录](条文补录21101.lean#L50) · [第 7 条 · 义务](行为规范001.lean#L373) · [第 8 条 · 义务](行为规范001.lean#L377) · [第 9 条 · 分句条件义务](条文补录601.lean#L313) · [第 10 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 11 条 · 义务](行为规范001.lean#L381) · [第 12 条 · 并列行为核对](条文补录2301.lean#L208) · [第 13 条 · 分句条件义务](条文补录601.lean#L326) · [第 14 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 15 条 · 数量上限](条文补录101.lean#L322) · [第 16 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 期限余量](数值规则.lean#L273) · [第 19 条 · 并列公开核对](条文补录2301.lean#L222) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [22](乌鲁木齐市机动车停车场管理条例.lean#L11) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L80) · [第 24 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 26 条 · 分句条件义务](条文补录601.lean#L339) · [第 27 条 · 数量上限](条文补录101.lean#L333) · [第 28 条 · 办理程度核对](条文补录2501.lean#L104) · [第 29 条 · 分项义务](条文补录301.lean#L628) · [第 30 条 · 罚款区间](条文补录001.lean#L1269) · [第 31 条 · 罚款区间](条文补录001.lean#L1282) · [第 32 条 · 罚款区间](条文补录001.lean#L1295) · [第 33 条 · 罚款区间](条文补录001.lean#L1308) · [第 34 条 · 罚款区间](条文补录001.lean#L1322) · [第 35 条 · 罚款区间](条文补录001.lean#L1336) · [第 36 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L93) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L164) · [第 39 条 · 何时开始施行](条文补录001.lean#L1349) |
| [乌鲁木齐市水资源管理条例](原文/乌鲁木齐市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5cdb1360d) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L689) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 6 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L336) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 8 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [12](乌鲁木齐市水资源管理条例.lean#L11) · [第 13 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 15 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L9) · [第 16 条 · 义务](行为规范001.lean#L411) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 19 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L354) · [第 20 条 · 决定审批主体](条文补录2201.lean#L272) · [第 21 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L9) · [第 22 条 · 罚款区间](条文补录001.lean#L1391) · [第 23 条 · 罚款区间](数值规则.lean#L307) · [第 24 条 · 责令事项核对](条文补录2601.lean#L54) · [第 25 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L110) · [第 26 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 27 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L181) · [第 28 条 · 何时开始施行](条文补录14201.lean#L345) |
| [乌鲁木齐市消防条例](原文/乌鲁木齐市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L705) · [3](乌鲁木齐市消防条例.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 职责分工事项](条文补录801.lean#L266) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 7 条 · 义务](行为规范001.lean#L418) · [第 8 条 · 条件义务](条文补录401.lean#L444) · [9](乌鲁木齐市消防条例.lean#L33) · [第 10 条 · 阶段义务](条文补录501.lean#L132) · [第 11 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L227) · [第 13 条 · 鼓励事项](条文补录1501.lean#L124) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 17 条 · 数量下限](条文补录101.lean#L346) · [第 18 条 · 分句条件义务](条文补录601.lean#L352) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 20 条 · 分项义务](条文补录301.lean#L721) · [第 21 条 · 规定要求核对](条文补录1401.lean#L221) · [第 22 条 · 普遍禁止](条文补录701.lean#L40) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 24 条 · 普遍禁止](条文补录701.lean#L53) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 27 条 · 条件义务](条文补录401.lean#L457) · [第 28 条 · 两项禁止](条文补录601.lean#L365) · [第 29 条 · 制定文件](条文补录1601.lean#L168) · [第 30 条 · 罚款区间](数值规则.lean#L320) · [第 31 条 · 罚款区间](条文补录001.lean#L1407) · [第 32 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L101) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 34 条 · 何时开始施行](条文补录14401.lean#L14) |
| [乌鲁木齐市突发公共卫生事件应急条例](原文/乌鲁木齐市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297) | 49 | [1](乌鲁木齐市突发公共卫生事件应急条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](乌鲁木齐市突发公共卫生事件应急条例.lean#L24) · [4](乌鲁木齐市突发公共卫生事件应急条例.lean#L38) · [第 5 条 · 并列两项任务](条文补录1101.lean#L117) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 8 条 · 开展活动](条文补录1701.lean#L77) · [第 9 条 · 建立与健全事项](条文补录1601.lean#L194) · [10](乌鲁木齐市突发公共卫生事件应急条例.lean#L51) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 12 条 · 制定文件](条文补录1601.lean#L207) · [13](乌鲁木齐市突发公共卫生事件应急条例.lean#L65) · [第 14 条 · 制定文件](条文补录1601.lean#L220) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 16 条 · 并列四项任务](条文补录1101.lean#L130) · [第 17 条 · 并列两项任务](条文补录1101.lean#L143) · [18](乌鲁木齐市突发公共卫生事件应急条例.lean#L80) · [第 19 条 · 并列两项任务](条文补录1101.lean#L156) · [第 20 条 · 义务](行为规范001.lean#L42) · [第 21 条 · 义务](行为规范001.lean#L46) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L51) · [23](乌鲁木齐市突发公共卫生事件应急条例.lean#L94) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 26 条 · 主体权利行使](条文补录901.lean#L194) · [27](乌鲁木齐市突发公共卫生事件应急条例.lean#L108) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L155) · [29](乌鲁木齐市突发公共卫生事件应急条例.lean#L121) · [30](乌鲁木齐市突发公共卫生事件应急条例.lean#L143) · [第 31 条 · 清单义务适用](条文补录2001.lean#L97) · [32](乌鲁木齐市突发公共卫生事件应急条例.lean#L156) · [33](乌鲁木齐市突发公共卫生事件应急条例.lean#L176) · [第 34 条 · 阶段义务](条文补录501.lean#L197) · [第 35 条 · 义务](行为规范001.lean#L50) · [第 36 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 38 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 39 条 · 义务](行为规范001.lean#L54) · [第 40 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L97) · [43](乌鲁木齐市突发公共卫生事件应急条例.lean#L189) · [第 44 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 45 条 · 义务](行为规范001.lean#L58) · [46](乌鲁木齐市突发公共卫生事件应急条例.lean#L202) · [47](乌鲁木齐市突发公共卫生事件应急条例.lean#L215) · [48](乌鲁木齐市突发公共卫生事件应急条例.lean#L232) · [第 49 条 · 何时开始施行](条文补录14401.lean#L28) |
| [乌鲁木齐市节约用水管理条例](原文/乌鲁木齐市节约用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 地域和事项](条文补录301.lean#L777) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 表彰适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [10](乌鲁木齐市节约用水管理条例.lean#L11) · [第 11 条 · 条件义务](条文补录401.lean#L509) · [第 12 条 · 期限余量](数值规则.lean#L347) · [第 13 条 · 条件义务](条文补录401.lean#L522) · [第 14 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 15 条 · 义务](行为规范001.lean#L440) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L204) · [第 17 条 · 编制文件](条文补录1601.lean#L272) · [第 18 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 19 条 · 分句条件义务](条文补录601.lean#L443) · [第 20 条 · 标准规范核对](条文补录1401.lean#L234) · [第 21 条 · 并列行为核对](条文补录2301.lean#L250) · [第 22 条 · 周期办理](条文补录1201.lean#L247) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L220) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 25 条 · 可选办理方式](条文补录3101.lean#L166) · [第 26 条 · 并列义务](条文补录401.lean#L535) · [第 27 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 29 条 · 层级履行核对](条文补录4701.lean#L58) · [第 30 条 · 层级履行核对](条文补录4701.lean#L73) · [第 31 条 · 鼓励事项](条文补录1501.lean#L138) · [第 32 条 · 按项核对办理要求](条文补录9301.lean#L114) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 35 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 37 条 · 罚款区间](条文补录001.lean#L1592) · [第 38 条 · 罚款区间](条文补录001.lean#L1605) · [第 39 条 · 罚款区间](条文补录001.lean#L1618) · [第 40 条 · 罚款区间](条文补录001.lean#L1631) · [第 41 条 · 罚款区间](条文补录001.lean#L1644) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L191) · [第 44 条 · 分项释义同一对象核对](条文补录9201.lean#L71) · [第 45 条 · 何时开始施行](条文补录001.lean#L1659) |
| [乌鲁木齐市道路交通安全管理条例](原文/乌鲁木齐市道路交通安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6) | 27 | [1](乌鲁木齐市道路交通安全管理条例.lean#L11) · [第 2 条 · 义务](行为规范001.lean#L470) · [第 3 条 · 层级职责核对](条文补录4701.lean#L88) · [第 4 条 · 直接负责事项](条文补录801.lean#L311) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 6 条 · 义务](行为规范001.lean#L474) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L482) · [8](乌鲁木齐市道路交通安全管理条例.lean#L24) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L298) · [10](乌鲁木齐市道路交通安全管理条例.lean#L37) · [第 11 条 · 义务](行为规范001.lean#L478) · [12](乌鲁木齐市道路交通安全管理条例.lean#L50) · [第 13 条 · 并列主体的行为义务](条文补录14804.lean#L11) · [14](乌鲁木齐市道路交通安全管理条例.lean#L63) · [第 15 条 · 清单义务适用](条文补录2001.lean#L111) · [16](乌鲁木齐市道路交通安全管理条例.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L482) · [18](乌鲁木齐市道路交通安全管理条例.lean#L95) · [第 19 条 · 任一情形](条文补录001.lean#L1706) · [第 20 条 · 罚款区间](条文补录001.lean#L1728) · [第 21 条 · 罚款区间](数值规则.lean#L375) · [22](乌鲁木齐市道路交通安全管理条例.lean#L114) · [23](乌鲁木齐市道路交通安全管理条例.lean#L127) · [24](乌鲁木齐市道路交通安全管理条例.lean#L140) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L299) · [26](乌鲁木齐市道路交通安全管理条例.lean#L153) · [第 27 条 · 何时开始施行](条文补录14201.lean#L387) |
| [乌鲁木齐市防雷减灾管理条例](原文/乌鲁木齐市防雷减灾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f285e69511161) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 直接负责事项](条文补录801.lean#L341) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L116) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 7 条 · 义务](行为规范001.lean#L516) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 9 条 · 义务](行为规范001.lean#L520) · [第 10 条 · 两项禁止](条文补录601.lean#L508) · [11](乌鲁木齐市防雷减灾管理条例.lean#L11) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L33) · [第 13 条 · 并列行为核对](条文补录2301.lean#L278) · [第 14 条 · 规定要求核对](条文补录1401.lean#L260) · [第 15 条 · 制度运行与推行核对](条文补录14803.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L524) · [第 17 条 · 通知告知要求](条文补录2401.lean#L50) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 19 条 · 规定要求核对](条文补录1401.lean#L273) · [第 20 条 · 义务](行为规范001.lean#L528) · [第 21 条 · 阶段义务](条文补录501.lean#L210) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 24 条 · 及时办理](条文补录1201.lean#L273) · [第 25 条 · 立即办理](条文补录1201.lean#L286) · [第 26 条 · 义务](行为规范001.lean#L532) · [第 27 条 · 义务](行为规范001.lean#L536) · [第 28 条 · 义务](行为规范001.lean#L540) · [第 29 条 · 罚款区间](条文补录001.lean#L1780) · [第 30 条 · 罚款区间](数值规则.lean#L402) · [第 31 条 · 罚款上限](条文补录101.lean#L390) · [第 32 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 33 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 35 条 · 何时开始施行](条文补录14201.lean#L401) |
| [乌鲁木齐市高新技术产业开发区管理条例](原文/乌鲁木齐市高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d6739fb99606a) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [6](乌鲁木齐市高新技术产业开发区管理条例.lean#L59) · [第 7 条 · 单项政策用词核对](条文补录6401.lean#L10) · [8](乌鲁木齐市高新技术产业开发区管理条例.lean#L75) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 10 条 · 义务](行为规范001.lean#L65) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L96) · [12](乌鲁木齐市高新技术产业开发区管理条例.lean#L93) · [第 13 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 15 条 · 组织实施主体](条文补录2201.lean#L311) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L86) · [18](乌鲁木齐市高新技术产业开发区管理条例.lean#L110) · [第 19 条 · 前件和对应事项之事后办理](条文补录19501.lean#L80) · [20](乌鲁木齐市高新技术产业开发区管理条例.lean#L11) · [第 21 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L372) · [第 22 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L390) · [23](乌鲁木齐市高新技术产业开发区管理条例.lean#L31) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 25 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L408) · [第 26 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 27 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 29 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L26) · [30](乌鲁木齐市高新技术产业开发区管理条例.lean#L127) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L29) · [32](乌鲁木齐市高新技术产业开发区管理条例.lean#L140) |
| [乌鲁木齐甘泉堡经济技术开发区（工业区）条例](原文/乌鲁木齐甘泉堡经济技术开发区（工业区）条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [2](乌鲁木齐甘泉堡经济技术开发区（工业区）条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [4](乌鲁木齐甘泉堡经济技术开发区（工业区）条例.lean#L32) · [第 5 条 · 分项义务](条文补录301.lean#L14) · [第 6 条 · 健全或完善事项](条文补录1601.lean#L337) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L350) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 11 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 19 条 · 制定文件](条文补录1601.lean#L402) · [第 20 条 · 规定要求核对](条文补录1401.lean#L299) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L142) · [第 22 条 · 明示途径核对](条文补录2701.lean#L181) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 24 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 25 条 · 司法机关追究分支](条文补录1001.lean#L338) · [第 26 条 · 何时开始施行](条文补录14201.lean#L415) |
| [乌鲁木齐经济技术开发区管理条例](原文/乌鲁木齐经济技术开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665) | 21 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L102) · [2](乌鲁木齐经济技术开发区管理条例.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 4 条 · 推进职责核对](条文补录2801.lean#L104) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 6 条 · 并列原则分项复核](条文补录5901.lean#L131) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 8 条 · 分项义务](条文补录301.lean#L39) · [第 9 条 · 可选行为及其限定核对](条文补录7601.lean#L316) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [12](乌鲁木齐经济技术开发区管理条例.lean#L25) · [13](乌鲁木齐经济技术开发区管理条例.lean#L48) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [15](乌鲁木齐经济技术开发区管理条例.lean#L75) · [16](乌鲁木齐经济技术开发区管理条例.lean#L96) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [18](乌鲁木齐经济技术开发区管理条例.lean#L127) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L428) · [第 21 条 · 何时开始施行](条文补录14201.lean#L429) |
| [乌鲁木齐高新技术产业开发区管理条例](原文/乌鲁木齐高新技术产业开发区管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [2](乌鲁木齐高新技术产业开发区管理条例.lean#L11) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 4 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L75) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 并列原则分项复核](条文补录5901.lean#L146) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 8 条 · 分项义务](条文补录301.lean#L64) · [第 9 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [13](乌鲁木齐高新技术产业开发区管理条例.lean#L25) · [14](乌鲁木齐高新技术产业开发区管理条例.lean#L50) · [第 15 条 · 鼓励事项](条文补录1501.lean#L152) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 17 条 · 促进职责核对](条文补录2801.lean#L130) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 23 条 · 何时开始施行](条文补录14201.lean#L443) |
| [乌鲁木齐市人民代表大会代表议案处理办法](原文/乌鲁木齐市人民代表大会代表议案处理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017a9f6227de1e2b) | 19 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L29) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录18002.lean#L12) · [第 3 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 4 条 · 全部条件](条文补录001.lean#L14) · [第 5 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 7 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L72) · [第 9 条 · 条件授权分支核对](条文补录3701.lean#L40) · [第 10 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 13 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 14 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 经指定机关办理的程序前提](条文补录29201.lean#L8) · [第 19 条 · 何时开始施行](条文补录14201.lean#L45) |
| [乌鲁木齐市公共文明行为条例](原文/乌鲁木齐市公共文明行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0cd8d35a63ab) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 8 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 9 条 · 禁止](行为规范001.lean#L79) · [第 10 条 · 同句分段核对权利与义务](条文补录13001.lean#L12) · [第 11 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 14 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 15 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 16 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 17 条 · 罚款区间](数值规则.lean#L37) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 19 条 · 处罚条件及认定核对](条文补录13701.lean#L65) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 21 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L11) · [第 22 条 · 何时开始施行](条文补录001.lean#L30) |
| [乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定](原文/乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 8 条 · 通知告知要求](条文补录2401.lean#L11) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 10 条 · 清单义务适用](条文补录2001.lean#L41) · [第 11 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 12 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 13 条 · 提前量](条文补录101.lean#L106) · [第 14 条 · 义务](行为规范001.lean#L108) · [第 15 条 · 清单义务适用](条文补录2001.lean#L55) · [第 16 条 · 义务](行为规范001.lean#L112) · [第 17 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L12) · [第 19 条 · 按项核对审议与决定事项](条文补录9301.lean#L29) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 21 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 22 条 · 前一环节结束后的事项时序](条文补录11201.lean#L31) · [第 23 条 · 日数余量](条文补录001.lean#L208) · [第 24 条 · 日数余量](条文补录001.lean#L222) · [第 25 条 · 期限余量](数值规则.lean#L63) · [第 26 条 · 事前授权分支核对](条文补录3701.lean#L96) · [第 27 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 当时履责分支核对](条文补录3701.lean#L110) · [第 30 条 · 按项核对择一事由](条文补录9301.lean#L46) · [第 31 条 · 说明与告知内容核对](条文补录3001.lean#L25) · [第 32 条 · 义务](行为规范001.lean#L116) · [第 33 条 · 义务](行为规范001.lean#L120) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 36 条 · 主体许可行为](条文补录901.lean#L38) · [第 37 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 38 条 · 向特定机关报告或申请](条文补录29201.lean#L26) · [第 39 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 40 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 41 条 · 何时开始施行](条文补录14201.lean#L118) |
| [乌鲁木齐市地下综合管廊管理条例](原文/乌鲁木齐市地下综合管廊管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L157) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L25) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 义务](行为规范001.lean#L127) · [第 9 条 · 规划方案核对](条文补录1401.lean#L13) · [第 10 条 · 标准规范核对](条文补录1401.lean#L26) · [第 11 条 · 依规办理核对](条文补录3801.lean#L12) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 14 条 · 标准规范核对](条文补录1401.lean#L39) · [第 15 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 义务](行为规范001.lean#L131) · [第 18 条 · 义务](行为规范001.lean#L135) · [第 19 条 · 分项义务](条文补录301.lean#L173) · [第 20 条 · 分项义务](条文补录301.lean#L194) · [第 21 条 · 条件许可行为](条文补录901.lean#L51) · [第 22 条 · 义务](行为规范001.lean#L139) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 禁止行为](条文补录001.lean#L236) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 26 条 · 立即办理](条文补录1201.lean#L52) · [第 27 条 · 明示的遵守事项与依据](条文补录25501.lean#L9) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 29 条 · 罚款上限](条文补录101.lean#L117) · [第 30 条 · 限期指令核对](条文补录2601.lean#L12) · [第 31 条 · 罚款区间](数值规则.lean#L76) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 33 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 34 条 · 何时开始施行](条文补录14201.lean#L132) |
| [乌鲁木齐市城市排水管理条例](原文/乌鲁木齐市城市排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 制定编制主体](条文补录2201.lean#L181) · [第 7 条 · 鼓励和支持措施的记录](条文补录21101.lean#L12) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L96) · [第 10 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L138) · [第 11 条 · 条件禁止](条文补录401.lean#L184) · [第 12 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L114) · [第 15 条 · 日数余量](条文补录001.lean#L551) · [第 16 条 · 条件禁止](条文补录401.lean#L197) · [第 17 条 · 条件义务](条文补录401.lean#L210) · [第 18 条 · 标准规范核对](条文补录1401.lean#L117) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 必经手续要求](条文补录3501.lean#L27) · [第 21 条 · 单字义务词与前件与履行记录](条文补录18301.lean#L156) · [第 22 条 · 报经批准等前提核验](条文补录29201.lean#L44) · [第 23 条 · 禁止行为](条文补录001.lean#L565) · [第 24 条 · 必经手续要求](条文补录3501.lean#L41) · [第 25 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 26 条 · 办理管理主体](条文补录2201.lean#L194) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 28 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L45) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 30 条 · 罚款区间](条文补录001.lean#L583) · [第 31 条 · 任一情形](条文补录001.lean#L596) · [第 32 条 · 罚款区间](条文补录001.lean#L613) · [第 33 条 · 罚款区间](数值规则.lean#L132) · [第 34 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L62) · [第 37 条 · 何时开始施行](条文补录14201.lean#L191) |
| [乌鲁木齐市城市管理行政综合执法条例](原文/乌鲁木齐市城市管理行政综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9) | 33 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 4 条 · 公告发布主体](条文补录2201.lean#L220) · [第 5 条 · 并列原则核对](条文补录1401.lean#L143) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 7 条 · 义务](行为规范001.lean#L214) · [第 8 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 9 条 · 分句条件义务](条文补录601.lean#L144) · [第 10 条 · 日数余量](条文补录001.lean#L759) · [第 11 条 · 条件义务](条文补录401.lean#L249) · [第 12 条 · 任一情形](条文补录001.lean#L773) · [第 13 条 · 条件义务](条文补录401.lean#L262) · [第 14 条 · 条件义务](条文补录401.lean#L275) · [第 15 条 · 日数余量](条文补录001.lean#L790) · [第 16 条 · 按条内指引核对完整前件与禁止分支](条文补录18501.lean#L11) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 18 条 · 期限余量](数值规则.lean#L159) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 20 条 · 办理管理主体](条文补录2201.lean#L233) · [第 21 条 · 日数余量](条文补录001.lean#L803) · [第 22 条 · 日数余量](条文补录001.lean#L821) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 25 条 · 加强工作](条文补录1701.lean#L51) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 27 条 · 义务](行为规范001.lean#L218) · [第 28 条 · 义务](行为规范001.lean#L222) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 30 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 31 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 32 条 · 条件许可行为](条文补录901.lean#L90) · [第 33 条 · 何时开始施行](条文补录14201.lean#L219) |
| [乌鲁木齐市城市绿化条例](原文/乌鲁木齐市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L143) · [第 7 条 · 主体许可行为](条文补录901.lean#L103) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 9 条 · 组织实施主体](条文补录2201.lean#L246) · [第 10 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 11 条 · 条件义务](条文补录401.lean#L288) · [第 12 条 · 条件义务](条文补录401.lean#L301) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 配套多阶段核对](条文补录5601.lean#L24) · [第 15 条 · 鼓励事项](条文补录1501.lean#L54) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 17 条 · 义务](行为规范001.lean#L229) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L157) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 条件义务](条文补录401.lean#L314) · [第 21 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 22 条 · 分项义务](条文补录301.lean#L371) · [第 23 条 · 禁止](行为规范001.lean#L233) · [第 24 条 · 并列行为核对](条文补录2301.lean#L124) · [第 25 条 · 禁止](行为规范001.lean#L237) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 27 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L62) · [第 28 条 · 并列五项任务](条文补录1101.lean#L65) · [第 29 条 · 罚款上限](条文补录101.lean#L216) · [第 30 条 · 罚款区间](数值规则.lean#L172) · [第 31 条 · 罚款上限](条文补录101.lean#L227) · [第 32 条 · 罚款上限](条文补录101.lean#L242) · [第 33 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L65) · [第 34 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 35 条 · 何时开始施行](条文补录14201.lean#L233) |
| [乌鲁木齐市城市道路管理条例](原文/乌鲁木齐市城市道路管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861fc9c2110) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L46) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 7 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 8 条 · 办理程度核对](条文补录2501.lean#L39) · [第 9 条 · 禁止行为](条文补录001.lean#L868) · [第 10 条 · 禁止](行为规范001.lean#L255) · [第 11 条 · 事前手续条件分支](条文补录3501.lean#L69) · [第 12 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 13 条 · 必经手续要求](条文补录14801.lean#L13) · [第 14 条 · 分项义务](条文补录301.lean#L393) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L137) · [第 16 条 · 必经手续要求](条文补录3501.lean#L83) · [第 17 条 · 单字义务词与办理场合与履行记录](条文补录18301.lean#L300) · [第 18 条 · 明示条件下不受特定限制](条文补录23201.lean#L29) · [第 19 条 · 罚款区间](条文补录001.lean#L887) · [第 20 条 · 罚款区间](数值规则.lean#L198) · [第 21 条 · 罚款上限](条文补录101.lean#L253) · [第 22 条 · 处理依据转引核对](条文补录13701.lean#L137) · [第 23 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L42) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 25 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 26 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L113) · [第 27 条 · 何时开始施行](条文补录14201.lean#L275) |
| [乌鲁木齐市客运出租汽车管理条例](原文/乌鲁木齐市客运出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b539fbb966ed1) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L413) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 职责分工事项](条文补录801.lean#L161) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 6 条 · 义务](行为规范001.lean#L262) · [第 7 条 · 条件义务](条文补录401.lean#L327) · [第 8 条 · 全部条件](条文补录001.lean#L906) · [第 9 条 · 全部条件](条文补录001.lean#L926) · [第 10 条 · 条件义务](条文补录401.lean#L340) · [第 11 条 · 全部条件](条文补录001.lean#L943) · [第 12 条 · 全部条件](条文补录001.lean#L962) · [第 13 条 · 全部条件](条文补录001.lean#L981) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 提前量](条文补录101.lean#L264) · [第 16 条 · 分项义务](条文补录301.lean#L430) · [第 17 条 · 分项义务](条文补录301.lean#L451) · [第 18 条 · 分项义务](条文补录301.lean#L475) · [第 19 条 · 任一情形](条文补录001.lean#L1000) · [第 20 条 · 分项义务](条文补录301.lean#L498) · [第 21 条 · 并列行为核对](条文补录2301.lean#L166) · [第 22 条 · 日数余量](条文补录001.lean#L1020) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 25 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L130) · [第 26 条 · 罚款区间](条文补录001.lean#L1033) · [第 27 条 · 罚款区间](条文补录001.lean#L1046) · [第 28 条 · 罚款区间](条文补录001.lean#L1059) · [第 29 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [30](施行日期.lean#L1) |
| [乌鲁木齐市建筑节能管理条例](原文/乌鲁木齐市建筑节能管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f) | 43 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 地域和事项](条文补录301.lean#L543) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 5 条 · 会同办理](条文补录1201.lean#L156) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 义务](行为规范001.lean#L288) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 10 条 · 期限余量](数值规则.lean#L228) · [第 11 条 · 分句条件禁止](条文补录601.lean#L222) · [第 12 条 · 义务](行为规范001.lean#L292) · [第 13 条 · 分句条件禁止](条文补录601.lean#L235) · [第 14 条 · 并列行为核对](条文补录2301.lean#L180) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 18 条 · 会同办理](条文补录1201.lean#L169) · [第 19 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L54) · [第 20 条 · 制定文件](条文补录1601.lean#L116) · [第 21 条 · 另有约定例外核对](条文补录8001.lean#L41) · [第 22 条 · 决定审批主体](条文补录2201.lean#L259) · [第 23 条 · 义务](行为规范001.lean#L296) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 28 条 · 并列依据核对](条文补录2301.lean#L194) · [第 29 条 · 办理程度核对](条文补录2501.lean#L65) · [第 30 条 · 办理程度核对](条文补录2501.lean#L78) · [第 31 条 · 义务](行为规范001.lean#L300) · [第 32 条 · 任一情形](条文补录001.lean#L1085) · [第 33 条 · 罚款区间](条文补录001.lean#L1102) · [第 34 条 · 罚款区间](条文补录001.lean#L1115) · [第 35 条 · 罚款区间](条文补录001.lean#L1130) · [第 36 条 · 罚款区间](条文补录001.lean#L1146) · [第 37 条 · 罚款区间](条文补录001.lean#L1159) · [第 38 条 · 罚款区间](条文补录001.lean#L1172) · [第 39 条 · 罚款区间](条文补录001.lean#L1185) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 41 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L59) · [第 42 条 · 条件许可行为](条文补录901.lean#L116) · [第 43 条 · 何时开始施行](条文补录14201.lean#L289) |
| [乌鲁木齐市户外广告设施设置管理条例](原文/乌鲁木齐市户外广告设施设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a) | 31 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 地域和事项](条文补录301.lean#L559) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 4 条 · 直接负责事项](条文补录801.lean#L206) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L307) · [第 7 条 · 义务](行为规范001.lean#L311) · [第 8 条 · 条件义务](条文补录401.lean#L353) · [第 9 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 10 条 · 分项义务](条文补录301.lean#L575) · [第 11 条 · 分项义务](条文补录301.lean#L594) · [第 12 条 · 任一情形](条文补录001.lean#L1199) · [第 13 条 · 数量上限](条文补录101.lean#L277) · [第 14 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 16 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L318) · [第 17 条 · 数量上限](条文补录101.lean#L288) · [第 18 条 · 及时办理](条文补录1201.lean#L182) · [第 19 条 · 限定方式与履行义务](条文补录13801.lean#L45) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 21 条 · 条件许可行为](条文补录901.lean#L129) · [第 22 条 · 提前量](条文补录101.lean#L299) · [第 23 条 · 义务](行为规范001.lean#L315) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 25 条 · 限期指令核对](条文补录2601.lean#L26) · [第 26 条 · 罚款区间](数值规则.lean#L242) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 28 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L76) · [第 29 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L147) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 31 条 · 何时开始施行](条文补录14201.lean#L303) |
| [乌鲁木齐市投资环境保障条例](原文/乌鲁木齐市投资环境保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 4 条 · 阶段义务](条文补录501.lean#L106) · [第 5 条 · 义务](行为规范001.lean#L322) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 8 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 11 条 · 义务](行为规范001.lean#L326) · [第 12 条 · 禁止](行为规范001.lean#L330) · [第 13 条 · 清单禁止适用](条文补录2001.lean#L69) · [第 14 条 · 条件义务](条文补录401.lean#L366) · [第 15 条 · 义务](行为规范001.lean#L334) · [第 16 条 · 义务](行为规范001.lean#L338) · [第 17 条 · 并列两项任务](条文补录1101.lean#L91) · [第 18 条 · 义务](行为规范001.lean#L342) · [第 19 条 · 分句条件义务](条文补录601.lean#L261) · [第 20 条 · 并列义务](条文补录401.lean#L379) · [第 21 条 · 当场办理](条文补录1201.lean#L195) · [第 22 条 · 条件义务](条文补录401.lean#L392) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 25 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L346) · [第 27 条 · 数量上限](条文补录101.lean#L310) · [第 28 条 · 日数余量](条文补录001.lean#L1219) · [第 29 条 · 日数余量](条文补录001.lean#L1234) · [第 30 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 31 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 32 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 33 条 · 权利和选项分句分别核对](条文补录10301.lean#L28) · [第 34 条 · 阶段义务](条文补录501.lean#L119) · [第 35 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 36 条 · 条件权利行使](条文补录901.lean#L142) · [第 37 条 · 分句条件义务](条文补录601.lean#L274) · [第 38 条 · 义务](行为规范001.lean#L350) · [第 39 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 44 条 · 义务](行为规范001.lean#L354) · [第 45 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 46 条 · 前件合读与禁止行为](条文补录15301.lean#L173) · [第 47 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 48 条 · 许可条件与方式](条文补录2101.lean#L103) · [第 49 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 51 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L79) · [第 52 条 · 义务](行为规范001.lean#L358) · [第 53 条 · 义务](行为规范001.lean#L362) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 55 条 · 义务](行为规范001.lean#L366) · [第 56 条 · 条件许可行为](条文补录901.lean#L155) · [第 57 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 58 条 · 期限余量](数值规则.lean#L260) · [第 59 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 60 条 · 任一情形](条文补录001.lean#L1247) · [第 61 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L165) · [第 62 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L182) · [第 63 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 64 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L11) · [第 65 条 · 分句条件义务](条文补录601.lean#L300) · [第 66 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 68 条 · 何时开始施行](条文补录14201.lean#L317) |
| [乌鲁木齐市机动车和非道路移动机械排气污染防治条例](原文/乌鲁木齐市机动车和非道路移动机械排气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L388) · [第 5 条 · 职责分工事项](条文补录801.lean#L236) · [第 6 条 · 义务](行为规范001.lean#L392) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 8 条 · 义务](行为规范001.lean#L396) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L69) · [第 10 条 · 许可条件与依据](条文补录2101.lean#L116) · [第 11 条 · 鼓励事项](条文补录1501.lean#L96) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 条件义务](条文补录401.lean#L418) · [第 14 条 · 周期办理](条文补录1201.lean#L208) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 16 条 · 义务](行为规范001.lean#L400) · [第 17 条 · 主体许可行为](条文补录901.lean#L168) · [第 18 条 · 条件禁止](条文补录401.lean#L431) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 20 条 · 分项义务](条文补录301.lean#L647) · [第 21 条 · 并列行为核对](条文补录2301.lean#L236) · [第 22 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 23 条 · 义务](行为规范001.lean#L404) · [第 24 条 · 标准规范核对](条文补录1401.lean#L195) · [第 25 条 · 分项义务](条文补录301.lean#L669) · [第 26 条 · 层级权限核对](条文补录4701.lean#L43) · [第 27 条 · 会同办理许可核对](条文补录4401.lean#L76) · [第 28 条 · 罚款区间](数值规则.lean#L294) · [第 29 条 · 罚款区间](条文补录001.lean#L1362) · [第 30 条 · 责令事项核对](条文补录2601.lean#L40) · [第 31 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 32 条 · 任一情形](条文补录001.lean#L1375) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 34 条 · 处罚条件及认定核对](条文补录13701.lean#L173) · [第 35 条 · 释义及其明列示例核对](条文补录9201.lean#L56) · [第 36 条 · 何时开始施行](条文补录14201.lean#L331) |
| [乌鲁木齐市物业管理条例](原文/乌鲁木齐市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 地域和事项](条文补录301.lean#L740) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 事前授权分支核对](条文补录3701.lean#L250) · [第 7 条 · 按项核对权利行使](条文补录9301.lean#L97) · [第 8 条 · 清单义务适用](条文补录2001.lean#L83) · [第 9 条 · 同案两步履行核对](条文补录6001.lean#L100) · [第 10 条 · 任一情形](条文补录001.lean#L1423) · [第 11 条 · 条件许可行为](条文补录901.lean#L181) · [第 12 条 · 日数余量](条文补录001.lean#L1438) · [第 13 条 · 办理管理主体](条文补录2201.lean#L285) · [第 14 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 16 条 · 分项义务](条文补录301.lean#L756) · [第 17 条 · 数量上限](条文补录101.lean#L357) · [第 18 条 · 期限余量](数值规则.lean#L334) · [第 19 条 · 分句条件义务](条文补录601.lean#L378) · [第 20 条 · 日数余量](条文补录001.lean#L1451) · [第 21 条 · 周期办理](条文补录1201.lean#L221) · [第 22 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 23 条 · 明示途径核对](条文补录2701.lean#L116) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L391) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L404) · [第 26 条 · 阶段义务](条文补录501.lean#L145) · [第 27 条 · 计量要求的包含式下限](条文补录11701.lean#L11) · [第 28 条 · 义务](行为规范001.lean#L425) · [第 29 条 · 日数余量](条文补录001.lean#L1471) · [第 30 条 · 阶段义务](条文补录501.lean#L158) · [第 31 条 · 批准或同意等前提](条文补录501.lean#L171) · [第 32 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L30) · [第 33 条 · 条件义务](条文补录401.lean#L470) · [第 34 条 · 条件义务](条文补录401.lean#L483) · [第 35 条 · 日数余量](条文补录001.lean#L1485) · [第 36 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [第 37 条 · 分句条件义务](条文补录601.lean#L417) · [第 38 条 · 并列两项任务](条文补录1101.lean#L104) · [第 39 条 · 义务](行为规范001.lean#L429) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 41 条 · 分句条件义务](条文补录601.lean#L430) · [第 42 条 · 禁止行为](条文补录001.lean#L1503) · [第 43 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 44 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 45 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 46 条 · 及时办理](条文补录1201.lean#L234) · [第 47 条 · 依规办理核对](条文补录3801.lean#L40) · [第 48 条 · 条件义务](条文补录401.lean#L496) · [第 49 条 · 禁止行为与对象同案核对](条文补录7601.lean#L188) · [第 50 条 · 会同分工核对](条文补录4401.lean#L92) · [第 51 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 52 条 · 义务](行为规范001.lean#L433) · [第 53 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 54 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 55 条 · 编制文件](条文补录1601.lean#L181) · [第 56 条 · 可选办理方式](条文补录3101.lean#L152) · [第 57 条 · 阶段义务](条文补录501.lean#L184) · [第 58 条 · 罚款上限](条文补录101.lean#L368) · [第 59 条 · 罚款区间](条文补录001.lean#L1523) · [第 60 条 · 罚款区间](条文补录001.lean#L1536) · [第 61 条 · 罚款区间](条文补录001.lean#L1549) · [第 62 条 · 罚款区间](条文补录001.lean#L1562) · [第 63 条 · 罚款区间](条文补录001.lean#L1579) · [第 64 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L119) · [第 65 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L127) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 67 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 68 条 · 何时开始施行](条文补录14201.lean#L359) |
| [乌鲁木齐市轨道交通管理条例](原文/乌鲁木齐市轨道交通管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 地域和事项](条文补录301.lean#L793) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 义务](行为规范001.lean#L447) · [第 5 条 · 义务](行为规范001.lean#L451) · [第 6 条 · 决定审批主体](条文补录2201.lean#L298) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 8 条 · 义务](行为规范001.lean#L455) · [第 9 条 · 并列依据核对](条文补录2301.lean#L264) · [第 10 条 · 条件义务](条文补录401.lean#L548) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 12 条 · 并列义务](条文补录401.lean#L561) · [第 13 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 14 条 · 义务](行为规范001.lean#L459) · [第 15 条 · 行动时效性核对](条文补录2501.lean#L130) · [第 16 条 · 条件义务](条文补录401.lean#L574) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 18 条 · 条件义务](条文补录401.lean#L587) · [第 19 条 · 工作日数余量](条文补录001.lean#L1672) · [第 20 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 21 条 · 期限余量](数值规则.lean#L361) · [第 22 条 · 分句前提与独立义务核查](条文补录19701.lean#L28) · [第 23 条 · 条件义务](条文补录401.lean#L600) · [第 24 条 · 分项禁止](条文补录301.lean#L809) · [第 25 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L147) · [第 26 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 27 条 · 首项明确行为的履行义务](条文补录18401.lean#L79) · [第 28 条 · 分句条件义务](条文补录601.lean#L456) · [第 29 条 · 义务](行为规范001.lean#L463) · [第 30 条 · 会同办理](条文补录1201.lean#L260) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 32 条 · 分句条件义务](条文补录601.lean#L469) · [第 33 条 · 罚款区间](条文补录001.lean#L1693) · [第 34 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L137) · [第 35 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L86) · [第 36 条 · 何时开始施行](条文补录14201.lean#L373) |
| [乌鲁木齐市邮政管理条例](原文/乌鲁木齐市邮政管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L838) · [第 3 条 · 职责分工事项](条文补录801.lean#L326) · [第 4 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 6 条 · 经准许或通过后的事项时序](条文补录11201.lean#L67) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L489) · [第 9 条 · 义务](行为规范001.lean#L493) · [第 10 条 · 义务](行为规范001.lean#L497) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 12 条 · 标准规范核对](条文补录1401.lean#L247) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 14 条 · 征求职责核对](条文补录2801.lean#L91) · [第 15 条 · 义务与禁止](条文补录601.lean#L495) · [第 16 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 义务](行为规范001.lean#L501) · [第 19 条 · 义务](行为规范001.lean#L505) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 23 条 · 期限余量](数值规则.lean#L388) · [第 24 条 · 义务](行为规范001.lean#L509) · [第 25 条 · 罚款区间](条文补录001.lean#L1741) · [第 26 条 · 罚款区间](条文补录001.lean#L1754) · [第 27 条 · 罚款上限](条文补录101.lean#L379) · [第 28 条 · 处罚条件及认定核对](条文补录13701.lean#L209) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 30 条 · 何时开始施行](条文补录001.lean#L1767) |
| [乌鲁木齐市查处违法建筑条例](原文/乌鲁木齐市查处违法建筑条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f289f6091) | 待核 | [原文第 27 行](原文/乌鲁木齐市查处违法建筑条例.md?plain=1#L27) · [节选 · 适用范围](条文节选.lean#L8) |

# 白银市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 13 件**　共归档 13 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 505 / 505 个可计条号，其中 492 条涉及具体规则，另有 13 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [白银市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b)

按索引 2024-07-31 公布版本，2024-08-01 施行。

> 第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 43 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](白银市人民代表大会及其常务委员会立法条例.lean#L13)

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

> 第五十四条　地方性法规的施行日期由该法规作出规定。

[第 54 条 · 全文 · 查看 Lean 形式化](白银市人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。地方性法规的施行日期由该法规规定。 -/
inductive EffectiveDateSource54 where
  | regulationItself | explanatoryMaterial | other
def acceptsDateSource54 (source : EffectiveDateSource54) (isLocalRegulation : Bool) : Bool :=
  isLocalRegulation && (match source with
  | .regulationItself => true
  | .explanatoryMaterial | .other => false)
theorem effectiveDateFromRegulation54 : acceptsDateSource54 .regulationItself true = true := rfl
example : acceptsDateSource54 .regulationItself false = false := rfl
example : acceptsDateSource54 .explanatoryMaterial true = false := rfl
```

</details>

### [白银市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b)

索引公布日 2021-04-20，施行日 2021-05-01。

> 第二条　本市行政区域内犬只的免疫、登记、饲养、留检、领养、经营以及相关管理活动，适用本条例。
> 军用、警用、应急救援以及动物园、科研机构等因特定工作需要饲养犬只和个人生活需要饲养辅助犬只的，按照有关法律、法规的规定执行。

[第 2 条 · 属地及特殊饲养的适用 · 查看 Lean 形式化](白银市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 属地及特殊饲养的适用。市域内属于条例所列活动，且未落入特殊用途另行规定的，适用条例 -/
def ordinaryScope (coveredActivityInCity outsideSpecialPurposeException : Bool) : Bool :=
  coveredActivityInCity && outsideSpecialPurposeException

theorem ordinaryScopeApplied (outsideSpecialPurposeException : Bool) :
    ordinaryScope true outsideSpecialPurposeException = outsideSpecialPurposeException := by
  rfl

example : ordinaryScope true true = true := by decide
example : ordinaryScope false true = false := by decide
```

</details>

> 第九条　城市管理综合执法部门履行下列职责：
> （一）办理养犬登记、核发智能犬牌；
> （二）建立、维护养犬管理服务电子信息系统；
> （三）查处影响市容环境卫生行为；
> （四）查处无证养犬、违法携犬出户行为；
> （五）查处占道养犬、流动售犬等违法经营犬只行为;
> （六）负责流浪犬捕捉、禁养犬没收投送、弃养犬收留和患有人畜共患传染性疾病的犬只犬尸无害化处理；
> （七）负责建设、管理犬只收容留检场所;
> （八）其他应当依法履行的职责。

[第 9 条 · 登记和核发智能犬牌 · 查看 Lean 形式化](白银市养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记和核发智能犬牌。城管综合执法部门同时负责养犬登记和核发智能犬牌 -/
def registrationDutiesMet (registrationHandled smartTagIssued : Bool) : Bool :=
  registrationHandled && smartTagIssued

theorem registrationDutiesMetApplied (smartTagIssued : Bool) :
    registrationDutiesMet true smartTagIssued = smartTagIssued := by
  rfl

example : registrationDutiesMet true true = true := by decide
example : registrationDutiesMet false true = false := by decide
```

</details>

> 第十条　公安机关履行下列职责:
> （一）查处犬只扰民、伤人引起的治安案件;
> （二）协助城管部门捕捉、没收投送禁养犬；
> （三）其他应当依法履行的职责。

[第 10 条 · 公安查处治安案件 · 查看 Lean 形式化](白银市养犬管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安查处治安案件。对因扰民或伤人引起的治安案件依法查处 -/
def policeHandlesDogCase (publicOrderCaseFromDisturbance publicOrderCaseFromInjury : Bool) : Bool :=
  publicOrderCaseFromDisturbance || publicOrderCaseFromInjury

theorem policeHandlesDogCaseApplied (publicOrderCaseFromInjury : Bool) :
    policeHandlesDogCase false publicOrderCaseFromInjury = publicOrderCaseFromInjury := by
  rfl

example : policeHandlesDogCase true false = true := by decide
example : policeHandlesDogCase false false = false := by decide
```

</details>

> 第十一条　农业农村部门履行下列职责:
> （一）负责犬只免疫和检疫，建立犬只免疫档案，核发动物免疫证和动物检疫合格证明；
> （二）负责犬只电子标识（电子芯片）的植入，协助城管部门建立养犬管理服务电子信息系统；
> （三）建立犬只疫情监测网络，监测、预防、控制犬只疫情；
> （四）按照方便群众原则，合理设置犬只免疫点；
> （五）其他应当依法履行的职责。

[第 11 条 · 管理信息系统协作 · 查看 Lean 形式化](白银市养犬管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理信息系统协作。农业农村部门协助城管部门建立养犬管理服务电子信息系统 -/
def systemAssistanceRequired (isAgricultureDepartment isCityManagementSystemProject : Bool) : Bool :=
  isAgricultureDepartment && isCityManagementSystemProject

theorem systemAssistanceRequiredApplied (isCityManagementSystemProject : Bool) :
    systemAssistanceRequired true isCityManagementSystemProject = isCityManagementSystemProject := by
  rfl

example : systemAssistanceRequired true true = true := by decide
example : systemAssistanceRequired false true = false := by decide
```

</details>

> 第十二条　卫生健康部门负责狂犬病等疾病的预防宣传教育，人患狂犬病等疫情的监测，人用狂犬病等疫苗的供应、运输、保存、使用和狂犬病患者的诊治工作，并对犬只犬尸无害化处理进行指导。

[第 12 条 · 主管部门宣传教育职责 · 查看 Lean 形式化](白银市养犬管理条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门宣传教育职责。卫生健康部门承担有关疾病的预防宣传教育 -/
def publicEducationDuty (isHealthDepartment isCoveredPreventionEducation : Bool) : Bool :=
  isHealthDepartment && isCoveredPreventionEducation

theorem publicEducationDutyApplied (isCoveredPreventionEducation : Bool) :
    publicEducationDuty true isCoveredPreventionEducation = isCoveredPreventionEducation := by
  rfl

example : publicEducationDuty true true = true := by decide
example : publicEducationDuty false true = false := by decide
```

</details>

> 第二十三条　养犬人应当遵守下列规定：
> （一）不得放任犬吠影响他人正常生活；
> （二）不得放任、驱使犬只恐吓伤害他人；
> （三）不得放任犬只在城市道路上影响交通秩序和安全；
> （四）不得携带犬只乘坐公共交通工具（小型出租车除外）。携犬乘坐小型出租汽车时，应当征得驾驶员同意；
> （五）不得随意遗弃（虐待）或擅自处死犬只；
> （六）不得自行组织、参与斗犬活动；
> （七）不得伪造、变造、买卖、转借、冒用养犬登记证、犬牌以及免疫检疫证明；
> （八）法律、法规的其他规定。

[第 23 条 · 小型出租汽车 · 查看 Lean 形式化](白银市养犬管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型出租汽车。携犬乘坐小型出租汽车须征得驾驶员同意 -/
def taxiExceptionMet (isSmallTaxi driverConsents : Bool) : Bool :=
  isSmallTaxi && driverConsents

theorem taxiExceptionMetApplied (driverConsents : Bool) :
    taxiExceptionMet true driverConsents = driverConsents := by
  rfl

example : taxiExceptionMet true true = true := by decide
example : taxiExceptionMet false true = false := by decide
```

</details>

> 第二十五条　除盲人携带导盲犬和肢体重残人携带扶助犬外，本条例规定的禁止养犬区域内禁止携带犬只进入。
> 前款规定以外区域的单位和场所管理者可以自主决定是否允许携带犬只进入。禁止犬只进入的，管理者应当在入口处设置明显的禁入标识。

[第 25 条 · 禁养区域以外场所入口标识 · 查看 Lean 形式化](白银市养犬管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁养区域以外场所入口标识。禁养区域以外场所自主禁止犬只进入时，管理者须设置明显入口标识 -/
def entranceSignRequired (outsideDogKeepingBanArea managerProhibitsEntry : Bool) : Bool :=
  outsideDogKeepingBanArea && managerProhibitsEntry

theorem entranceSignRequiredApplied (managerProhibitsEntry : Bool) :
    entranceSignRequired true managerProhibitsEntry = managerProhibitsEntry := by
  rfl

example : entranceSignRequired true true = true := by decide
example : entranceSignRequired false true = false := by decide
```

</details>

> 第二十八条　犬只伤害他人的，养犬人或者携犬人应当立即将被伤害人送至医疗机构诊治，接种狂犬病疫苗。给他人造成人身伤害或者财产损失的，依法承担责任。

[第 28 条 · 损害责任 · 查看 Lean 形式化](白银市养犬管理条例.lean#L142)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 损害责任。犬只造成他人人身伤害或财产损失的，依法承担责任 -/
def liabilityTriggered (causedPersonalInjury causedPropertyLoss : Bool) : Bool :=
  causedPersonalInjury || causedPropertyLoss

theorem liabilityTriggeredApplied (causedPropertyLoss : Bool) :
    liabilityTriggered false causedPropertyLoss = causedPropertyLoss := by
  rfl

example : liabilityTriggered true false = true := by decide
example : liabilityTriggered false false = false := by decide
```

</details>

> 第三十条　发生狂犬病等人畜共患传染性疾病疫情的，市、县（区）人民政府应当根据疫情划定疫点、疫区、受威胁区，并依法组织有关部门和单位采取隔离、扑杀、销毁、消毒、无害化处理、紧急免疫接种、限制易感染的动物和动物产品及有关物品出入等措施，养犬人应当予以配合。

[第 30 条 · 地方政府组织职责 · 查看 Lean 形式化](白银市养犬管理条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府组织职责。出现本条规定的疫情时，市县区政府负有依法组织有关部门和单位的职责 -/
def administrativeCoordinationRequired (isCityOrCountyDistrictGovernment coveredOutbreakOccurred : Bool) : Bool :=
  isCityOrCountyDistrictGovernment && coveredOutbreakOccurred

theorem administrativeCoordinationRequiredApplied (coveredOutbreakOccurred : Bool) :
    administrativeCoordinationRequired true coveredOutbreakOccurred = coveredOutbreakOccurred := by
  rfl

example : administrativeCoordinationRequired true true = true := by decide
example : administrativeCoordinationRequired false true = false := by decide
```

</details>

> 第三十八条　经营者从事犬只饲养、销售、诊疗、美容、寄养、训练、展览、表演等活动的，应当遵守下列规定，并接受相关行政管理部门的监督：
> （一）场所应当符合动物防疫条件和环境保护要求，并按规定配备冲洗、消毒和污水、污物无害化处理等设施；
> （二）按照规定对犬只进行强制免疫、检疫；
> （三）采取有效措施防止犬只扰乱公共秩序、影响环境卫生；
> （四）除免疫、诊疗、训练、配种和销售外，不得将所养犬只带出饲养场所；
> （五）对死亡犬只或者摘除的犬只组织、器官及对犬只进行诊疗、美容产生的废弃物进行无害化处理。

[第 38 条 · 行政监督 · 查看 Lean 形式化](白银市养犬管理条例.lean#L172)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政监督。从事本条所列经营活动的经营者接受相关行政管理部门监督 -/
def supervisionApplies (isOperator engagesInListedBusiness : Bool) : Bool :=
  isOperator && engagesInListedBusiness

theorem supervisionAppliesApplied (engagesInListedBusiness : Bool) :
    supervisionApplies true engagesInListedBusiness = engagesInListedBusiness := by
  rfl

example : supervisionApplies true true = true := by decide
example : supervisionApplies false true = false := by decide
```

</details>

> 第四十一条　违反本条例第二十三条第一、二、七项规定的，由公安机关依照《中华人民共和国治安管理处罚法》予以处罚。

[第 41 条 · 行为条项和处罚机关 · 查看 Lean 形式化](白银市养犬管理条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行为条项和处罚机关。公安机关处罚第二十三条第一、二、七项违法行为 -/
def policeHasPenaltyDuty (violatesArticle23ItemsOneOrTwo violatesArticle23ItemSeven : Bool) : Bool :=
  violatesArticle23ItemsOneOrTwo || violatesArticle23ItemSeven

theorem policeHasPenaltyDutyApplied (violatesArticle23ItemSeven : Bool) :
    policeHasPenaltyDuty false violatesArticle23ItemSeven = violatesArticle23ItemSeven := by
  rfl

example : policeHasPenaltyDuty true false = true := by decide
example : policeHasPenaltyDuty false false = false := by decide
```

</details>

> 第四十二条　违反本条例规定，有下列行为之一的，由农业农村部门予以处罚：
> （一）违反本条例第十六条规定的，责令限期改正，可以处一千元以下罚款；逾期不改正的，处一千元以上五千元以下罚款，由农业农村部门委托动物诊疗机构、无害化处理场所等代为处理，所需费用由违法行为人承担；
> （二）违反本条例第二十九条规定的，给予警告，并处五百元以上二千元以下罚款;

[第 42 条 · 第二十九条违法的行政处罚 · 查看 Lean 形式化](白银市养犬管理条例.lean#L207)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十九条违法的行政处罚。农业农村部门给予警告，并处五百至二千元罚款 -/
def article29Penalty (warned : Bool) (fine : Nat) : Bool :=
  warned && decide (500 ≤ fine ∧ fine ≤ 2000)

theorem article29LowerFineBoundary :
    article29Penalty true 500 = true ∧ article29Penalty true 499 = false := by
  decide

example : article29Penalty true 2000 = true := by decide
example : article29Penalty true 2001 = false := by decide
example : article29Penalty false 500 = false := by decide
```

</details>

> 第四十六条　本条例所称期间有关“日”的规定，指工作日，不含法定节假日。

[第 46 条 · 期间的日数计算 · 查看 Lean 形式化](白银市养犬管理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期间的日数计算。日按工作日计算并排除法定节假日 -/
def countsForPeriod (isWorkday isNotStatutoryHoliday : Bool) : Bool :=
  isWorkday && isNotStatutoryHoliday

theorem countsForPeriodApplied (isNotStatutoryHoliday : Bool) :
    countsForPeriod true isNotStatutoryHoliday = isNotStatutoryHoliday := by
  rfl

example : countsForPeriod true true = true := by decide
example : countsForPeriod false true = false := by decide
```

</details>

### [白银市农作物秸秆露天禁烧和利用条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　本条例所称农作物秸秆，包括粮食、油料、瓜菜、药材等收获籽实后的根、茎、秧、芯、壳及树木修剪后的废弃枝条等。

[第 3 条 · 秸秆定义的两类来源 · 查看 Lean 形式化](白银市农作物秸秆露天禁烧和利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 秸秆定义的两类来源。列明的收获后残余和修剪后的废弃树枝均纳入所称秸秆 -/
def coveredResidue (isListedPostHarvestResidue isDiscardedPrunedBranch : Bool) : Bool :=
  isListedPostHarvestResidue || isDiscardedPrunedBranch

theorem coveredResidueApplied (isDiscardedPrunedBranch : Bool) :
    coveredResidue false isDiscardedPrunedBranch = isDiscardedPrunedBranch := by
  rfl

example : coveredResidue true false = true := by decide
example : coveredResidue false false = false := by decide
```

</details>

> 第四条　农作物秸秆露天禁烧和利用工作坚持政府主导、社会参与、源头治理、疏堵结合的原则。

[第 4 条 · 组织原则 · 查看 Lean 形式化](白银市农作物秸秆露天禁烧和利用条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织原则。政府主导与社会参与同时适用 -/
def organizationPrinciples (governmentLed publicParticipation : Bool) : Bool :=
  governmentLed && publicParticipation

theorem organizationPrinciplesApplied (publicParticipation : Bool) :
    organizationPrinciples true publicParticipation = publicParticipation := by
  rfl

example : organizationPrinciples true true = true := by decide
example : organizationPrinciples false true = false := by decide
```

</details>

> 第七条　市、县（区）人民政府其他有关主管部门应当按照下列职责，共同推进农作物秸秆露天禁烧和利用工作：
> （一）发展和改革部门负责农作物秸秆利用及收储运体系建设项目等工作；
> （二）财政部门负责农作物秸秆露天禁烧和利用的资金保障等工作；
> （三）工业和信息化部门负责农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化利用相关技术推广等工作；
> （四）公安机关负责对露天焚烧农作物秸秆人员阻碍执法等违反治安管理的行为进行处罚；
> （五）林业和草原部门负责森林区域内农作物秸秆露天禁烧的监督管理工作。

[第 7 条 · 发改部门职责 · 查看 Lean 形式化](白银市农作物秸秆露天禁烧和利用条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发改部门职责。发改部门负责秸秆利用及收储运体系建设项目等工作 -/
def developmentReformResponsibility (isDevelopmentReformDepartment isCoveredUtilizationOrLogisticsProject : Bool) : Bool :=
  isDevelopmentReformDepartment && isCoveredUtilizationOrLogisticsProject

theorem developmentReformResponsibilityApplied (isCoveredUtilizationOrLogisticsProject : Bool) :
    developmentReformResponsibility true isCoveredUtilizationOrLogisticsProject = isCoveredUtilizationOrLogisticsProject := by
  rfl

example : developmentReformResponsibility true true = true := by decide
example : developmentReformResponsibility false true = false := by decide
```

</details>

> 第十六条　市、县（区）人民政府应当将下列农作物秸秆利用技术、设备、项目纳入政策优惠和资金补贴的扶持范围：
> （一）购置农作物秸秆利用设备；
> （二）建设农作物秸秆收贮点（站）；
> （三）研发、推广和应用农作物秸秆利用技术；
> （四）农作物秸秆饲料化、肥料化、能源化、食用菌基料化、工业原料化利用项目。
> 前款规定政府扶持的具体目录由市人民政府制定。

[第 16 条 · 具体目录制定 · 查看 Lean 形式化](白银市农作物秸秆露天禁烧和利用条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 具体目录制定。政府扶持的具体目录由市人民政府制定 -/
def catalogAuthority (isCityGovernment isSupportCatalog : Bool) : Bool :=
  isCityGovernment && isSupportCatalog

theorem catalogAuthorityApplied (isSupportCatalog : Bool) :
    catalogAuthority true isSupportCatalog = isSupportCatalog := by
  rfl

example : catalogAuthority true true = true := by decide
example : catalogAuthority false true = false := by decide
```

</details>

> 第二十一条　违反本条例规定，阻碍国家机关工作人员依法执行职务，构成违反治安管理行为的，由公安机关依法处罚。

[第 21 条 · 阻碍依法执行职务的行政处罚 · 查看 Lean 形式化](白银市农作物秸秆露天禁烧和利用条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍依法执行职务的行政处罚。阻碍国家机关工作人员依法执行职务并构成违反治安管理行为的，由公安机关依法处罚 -/
def policePenaltyApplies (obstructsLawfulOfficialDuties constitutesPublicOrderViolation : Bool) : Bool :=
  obstructsLawfulOfficialDuties && constitutesPublicOrderViolation

theorem policePenaltyAppliesApplied (constitutesPublicOrderViolation : Bool) :
    policePenaltyApplies true constitutesPublicOrderViolation = constitutesPublicOrderViolation := by
  rfl

example : policePenaltyApplies true true = true := by decide
example : policePenaltyApplies false true = false := by decide
```

</details>

### [白银市城市地下综合管廊管理办法](https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4)

索引公布日 2018-10-15，施行日 2018-10-15。

> 第三条　本办法所称的管廊，是指在城市地下用于集中敷设电力、有线电视、通信（含监控线路）、燃气、供热、供水、排水、中水、交通信号等公用设施管线的构筑物及其附属设施。附属设施包括用于维护管廊正常运行的排水、通风、照明、电气、通信、消防、安全监测系统等设施。

[第 3 条 · 管廊定义 · 查看 Lean 形式化](白银市城市地下综合管廊管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管廊定义。选取城市地下、集中敷设公用设施管线两个构筑物特征。 -/
def isUtilityTunnelStructure (underground centralPublicUtilityLines : Bool) : Bool :=
  underground && centralPublicUtilityLines

theorem isUtilityTunnelStructureSpec (central : Bool) : isUtilityTunnelStructure false central = false := rfl

example : isUtilityTunnelStructure true true = true := by decide
example : isUtilityTunnelStructure true false = false := by decide
```

</details>

> 第七条　管廊的建设资金采取政府投资和多渠道融资相结合的模式筹措。

[第 7 条 · 建设资金筹措 · 查看 Lean 形式化](白银市城市地下综合管廊管理办法.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设资金筹措。资金筹措模式结合政府投资与多渠道融资。 -/
def combinedFinancing (governmentInvestment multipleFinancingChannels : Bool) : Bool :=
  governmentInvestment && multipleFinancingChannels

theorem combinedFinancingSpec (government : Bool) : combinedFinancing government false = false := by cases government <;> rfl

example : combinedFinancing true true = true := by decide
example : combinedFinancing true false = false := by decide
```

</details>

> 第十一条　管廊建设单位应当按照建设程序办理管廊建设工程的相关手续，在设计方案评审时应当通知管线单位参加。
> 管廊建设需穿（跨）越或者利用城市道路、人防设施、河道以及堤防设施，或者涉及消防安全、军事用地、文物古迹和树木保护等，建设单位应当依法办理相关手续。

[第 11 条 · 设计方案评审通知 · 查看 Lean 形式化](白银市城市地下综合管廊管理办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设计方案评审通知。进入设计方案评审时，管廊建设单位须通知管线单位参加。 -/
def pipelineUnitNoticeMissing (designReview pipelineUnitNotified : Bool) : Bool :=
  designReview && !pipelineUnitNotified

theorem pipelineUnitNoticeRequiredSpec (notified : Bool) :
    pipelineUnitNoticeMissing true notified = !notified := rfl

example : pipelineUnitNoticeMissing true false = true := by decide
example : pipelineUnitNoticeMissing true true = false := by decide
example : pipelineUnitNoticeMissing false false = false := by decide
```

</details>

> 第十六条　建设行政管理部门按照管廊专项规划的要求，对于地下已建设管廊的城市道路，不得批准任何单位挖掘道路、敷设管线，以下情形除外：
> （一）根据国家标准或者规范无法纳入管廊的管线；
> （二）管廊与外部用户的连接管线；
> （三）管廊已经满载；
> （四）经市、县（区）人民政府批准的其他不得入廊的情形。

[第 16 条 · 城市道路开挖审批 · 查看 Lean 形式化](白银市城市地下综合管廊管理办法.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路开挖审批。已建管廊道路的开挖敷设审批受四项法定例外约束。 -/
def roadExcavationApprovalBarred (tunnelExists technicallyExcluded userConnection atCapacity governmentApprovedExclusion : Bool) : Bool :=
  tunnelExists && !(technicallyExcluded || userConnection || atCapacity || governmentApprovedExclusion)

theorem roadExcavationApprovalBarredSpec (technical connection approved : Bool) : roadExcavationApprovalBarred true technical connection true approved = false := by cases technical <;> cases connection <;> rfl

example : roadExcavationApprovalBarred true false false false false = true := by decide
example : roadExcavationApprovalBarred true false false true false = false := by decide
```

</details>

> 第二十七条　在管廊安全保护区内，从事下列可能危害管廊安全活动的，应当事先向建设行政管理部门和公安交警管理部门提出书面报告，并提供施工安全保护方案，经同级人民政府批准后方可实施：
> （一）因工程施工需要挖掘城市道路的；
> （二）建设与管廊设施无关的建筑物、构筑物的；
> （三）挪移管廊、移动管廊安全警示标识、接驳入廊管线的；
> （四）其他可能危害管廊安全的活动。

[第 27 条 · 区内无关建筑物施工的事前程序 · 查看 Lean 形式化](白银市城市地下综合管廊管理办法.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区内无关建筑物施工的事前程序。对保护区内建设与管廊设施无关的建筑，选取报建设部门、报公安交警部门、提交方案及同级政府事先批准的条件。 -/
def unrelatedConstructionProcedureMet (constructionDepartmentReport trafficDepartmentReport protectionPlan governmentApproval : Bool) : Bool :=
  constructionDepartmentReport && trafficDepartmentReport && protectionPlan && governmentApproval

theorem unrelatedConstructionProcedureMetSpec (construction traffic plan : Bool) : unrelatedConstructionProcedureMet construction traffic plan false = false := by cases construction <;> cases traffic <;> cases plan <;> rfl

example : unrelatedConstructionProcedureMet true true true true = true := by decide
example : unrelatedConstructionProcedureMet true true true false = false := by decide
```

</details>

### [白银市城市管理综合执法条例](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055)

索引公布日 2020-04-21，施行日 2020-05-01。

> 第四条　城市管理综合执法部门是同级人民政府设立的行使城市管理相对集中行政处罚权的部门，依法履行职责，并承担相应的法律责任。

[第 4 条 · 执法部门的定位 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法部门的定位。由同级政府设立，行使相对集中的城市管理行政处罚权，依法履职并承担相应法律责任 -/
inductive CityEnforcementDuty where
  | performDutiesLawfully
  | bearCorrespondingLegalResponsibility

def article4Duty (establishedByPeerGovernment hasConcentratedPenaltyPower : Bool)
    (_ : CityEnforcementDuty) : Bool :=
  establishedByPeerGovernment && hasConcentratedPenaltyPower

theorem departmentCarriesBothObligations :
    article4Duty true true .performDutiesLawfully = true ∧
    article4Duty true true .bearCorrespondingLegalResponsibility = true := by decide

example : article4Duty false true .performDutiesLawfully = false := by decide
example : article4Duty true false .bearCorrespondingLegalResponsibility = false := by decide
```

</details>

> 第十一条　城市管理综合执法部门与其他行政机关对职责范围发生争议的，报请同级人民政府或者共同的上级机关解决。

[第 11 条 · 职责范围争议的报请 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 职责范围争议的报请。综合执法部门与其他行政机关发生职责范围争议时，得报请同级人民政府或者共同上级机关解决 -/
inductive ScopeDisputeAuthority where
  | peerGovernment
  | sharedSuperior
  | other

def article11Referral (scopeDispute : Bool) (authority : ScopeDisputeAuthority) : Bool :=
  scopeDispute && (match authority with
    | .peerGovernment | .sharedSuperior => true
    | .other => false)

theorem scopeDisputeHasTwoReferralAuthorities :
    article11Referral true .peerGovernment = true ∧
    article11Referral true .sharedSuperior = true ∧
    article11Referral true .other = false := by decide

example : article11Referral true .sharedSuperior = true := by decide
example : article11Referral false .peerGovernment = false := by decide
```

</details>

> 第二十条　城市管理综合执法人员调查取证，应当全面、客观、公正，符合法定程序，不得以利诱、欺诈、胁迫、暴力等非法手段收集证据，不得伪造、隐匿证据。

[第 20 条 · 调查取证的要求 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调查取证的要求。要求全面、客观、公正并符合法定程序，同时禁止非法取证及伪造、隐匿证据 -/
def article20Compliance
    (comprehensive objective impartial lawfulProcedure unlawfulCollection fabricated concealed : Bool) :
    Bool :=
  comprehensive && objective && impartial && lawfulProcedure &&
    !unlawfulCollection && !fabricated && !concealed

theorem evidenceMisconductDefeatsCompliance
    (comprehensive objective impartial lawfulProcedure unlawfulCollection fabricated concealed : Bool)
    (misconduct : (unlawfulCollection || fabricated || concealed) = true) :
    article20Compliance comprehensive objective impartial lawfulProcedure unlawfulCollection
      fabricated concealed = false := by
  cases unlawfulCollection <;> cases fabricated <;> cases concealed <;> simp_all [article20Compliance]

example : article20Compliance true true true true false false false = true := by decide
example : article20Compliance true true true false false false false = false := by decide
```

</details>

> 第三十二条　对以暴力或者威胁手段阻碍城市管理综合执法人员依法执行职务的行为，公安部门应当依法及时制止和处理。

[第 32 条 · 公安部门的法定处置职责 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安部门的法定处置职责。对以暴力或威胁阻碍综合执法人员依法执行职务的行为，公安部门负有依法及时制止和处理的职责 -/
inductive PublicSecurityResponse where
  | timelyLawfulStop
  | timelyLawfulHandling

def article32Duty (lawfulPerformance violentObstruction threateningObstruction : Bool)
    (_ : PublicSecurityResponse) : Bool :=
  lawfulPerformance && (violentObstruction || threateningObstruction)

theorem qualifyingObstructionRequiresBothResponses (violence threat : Bool)
    (qualifies : (violence || threat) = true) :
    article32Duty true violence threat .timelyLawfulStop = true ∧
    article32Duty true violence threat .timelyLawfulHandling = true := by
  simp [article32Duty, qualifies]

example : article32Duty true false true .timelyLawfulHandling = true := by decide
example : article32Duty false true false .timelyLawfulStop = false := by decide
```

</details>

> 第四十二条　公民、法人或者其他组织阻碍城市管理综合执法人员依法执行职务，有下列情形之一的，由公安部门依照治安管理处罚法的有关规定处理，构成犯罪的，依法追究刑事责任：
> （一）以暴力、威胁方法妨碍综合执法人员依法执行职务的；
> （二）阻碍执法车辆通行或者破坏执法车辆和执法设备的；
> （三）扰乱公共秩序或者办公秩序，致使综合执法工作不能正常进行的；
> （四）对综合执法人员及其亲属进行威胁、侮辱、殴打或者打击报复的；
> （五）其他妨碍综合执法人员依法执行职务的情形。
> 7.  附 则

[第 42 条 · 妨碍依法履职的责任分支 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妨碍依法履职的责任分支。对公民、法人或其他组织妨碍依法履职且符合列举情形的行为规定公安部门依法处理，构成犯罪的依法追究刑事责任 -/
inductive EnforcementInterference where
  | violenceOrThreat
  | vehicleObstructionOrDamage
  | orderDisruptionPreventingNormalWork
  | mistreatmentOrRetaliationAgainstStaffOrFamily
  | otherInterference
  | outsideEnumeratedCases

def article42PoliceHandling (obstructsLawfulPerformance : Bool)
    (conduct : EnforcementInterference) : Bool :=
  obstructsLawfulPerformance && (match conduct with
    | .outsideEnumeratedCases => false
    | _ => true)

def article42CriminalResponsibility (obstructsLawfulPerformance : Bool)
    (conduct : EnforcementInterference) (constitutesCrime : Bool) : Bool :=
  article42PoliceHandling obstructsLawfulPerformance conduct && constitutesCrime

theorem crimeAddsCriminalResponsibility (conduct : EnforcementInterference)
    (qualifies : article42PoliceHandling true conduct = true) :
    article42CriminalResponsibility true conduct true = true ∧
    article42CriminalResponsibility true conduct false = false := by
  simp [article42CriminalResponsibility, qualifies]

example : article42PoliceHandling true .orderDisruptionPreventingNormalWork = true := by decide
example : article42CriminalResponsibility true .outsideEnumeratedCases true = false := by decide
```

</details>

> 第四十四条　本条例所称期间有关"日"的规定，指工作日，不含法定节假日。

[第 44 条 · 期间按日计算 · 查看 Lean 形式化](白银市城市管理综合执法条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 期间按日计算。本条例规定的期间以工作日计，法定节假日排除 -/
def article44CountedDay (workday statutoryHoliday : Bool) : Bool :=
  workday && !statutoryHoliday

theorem statutoryHolidayIsExcluded (workday : Bool) :
    article44CountedDay workday true = false := by simp [article44CountedDay]

example : article44CountedDay true false = true := by decide
example : article44CountedDay false false = false := by decide
```

</details>

### [白银市城市绿地管理条例](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f)

索引公布日 2023-10-20，施行日 2023-11-01。

> 第三条　城市绿地管理坚持以人民为中心，贯彻生态优先、适地适绿，政府主导、社会参与，合理规划、建管并重的原则。

[第 3 条 · 城市绿地管理原则 · 查看 Lean 形式化](白银市城市绿地管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市绿地管理原则。选取政府主导、社会参与两项相结合的治理原则。 -/
def greenSpaceParticipationPrinciple (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation

theorem greenSpaceParticipationPrincipleSpec (leadership : Bool) : greenSpaceParticipationPrinciple leadership false = false := by cases leadership <;> rfl

example : greenSpaceParticipationPrinciple true true = true := by decide
example : greenSpaceParticipationPrinciple true false = false := by decide
```

</details>

> 第十七条　城市绿地建设应当选用节水耐旱、抗病虫害、耐盐碱的植物，合理搭配乔、灌、花、草，广泛种植市树市花。
> 城市绿地建设引进植物种类应当按照国家和省有关规定进行检疫。

[第 17 条 · 绿地建设植物搭配 · 查看 Lean 形式化](白银市城市绿地管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿地建设植物搭配。选取乔灌花草搭配与广泛种植市树市花两项要求。 -/
def greenSpacePlantingRequirementsMet (balancedPlanting widelyPlantsCityTreeAndFlower : Bool) : Bool :=
  balancedPlanting && widelyPlantsCityTreeAndFlower

theorem greenSpacePlantingRequirementsMetSpec : greenSpacePlantingRequirementsMet true false = false := rfl

example : greenSpacePlantingRequirementsMet true true = true := by decide
example : greenSpacePlantingRequirementsMet true false = false := by decide
```

</details>

> 第三十四条　本条例中的绿地分类与国家有关绿地分类标准的调整保持一致。

[第 34 条 · 绿地分类随国家标准调整 · 查看 Lean 形式化](白银市城市绿地管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿地分类随国家标准调整。用分类版本自然数抽象表示本地和国家采用的分类，二者须一致。 -/
def greenClassificationAligned (localVersion nationalVersion : Nat) : Bool :=
  localVersion == nationalVersion

theorem greenClassificationAlignedSpec (version : Nat) : greenClassificationAligned version (version + 1) = false := by
  simp [greenClassificationAligned]

example : greenClassificationAligned 2 2 = true := by decide
example : greenClassificationAligned 1 2 = false := by decide
```

</details>

### [白银市民情直通平台诉求办理条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098)

索引公布日 2024-12-04，施行日 2024-12-15。

> 第三条　本条例所称民情直通平台（以下简称平台），是指由本市“码上反映·马上办理”平台、12345政务服务便民热线和人民网领导留言板等组成的公共服务平台。

[第 3 条 · 平台组成 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 平台组成。识别条例明列的本市扫码平台、12345热线和人民网领导留言板三个组成渠道。 -/
def isNamedPlatformChannel (cityCodePlatform hotline12345 messageBoard : Bool) : Bool :=
  cityCodePlatform || hotline12345 || messageBoard

theorem isNamedPlatformChannelSpec (cityCode board : Bool) : isNamedPlatformChannel cityCode true board = true := by cases cityCode <;> rfl

example : isNamedPlatformChannel false true false = true := by decide
example : isNamedPlatformChannel false false false = false := by decide
```

</details>

> 第四条　平台诉求办理活动坚持以人民为中心，坚持党委领导、政府协调、部门落实、社会参与的原则。

[第 4 条 · 诉求办理原则 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诉求办理原则。对党委领导、政府协调、部门落实、社会参与四个方面作联合检查。 -/
def petitionGovernancePrinciplesMet (partyLeadership governmentCoordination departmentExecution publicParticipation : Bool) : Bool :=
  partyLeadership && governmentCoordination && departmentExecution && publicParticipation

theorem petitionGovernancePrinciplesMetSpec : petitionGovernancePrinciplesMet true true true false = false := rfl

example : petitionGovernancePrinciplesMet true true true true = true := by decide
example : petitionGovernancePrinciplesMet true true true false = false := by decide
```

</details>

> 第五条　市、县（区）人民政府承担平台诉求办理工作的主体责任，协调解决平台诉求办理工作中的重大问题，对社会普遍关注和存在的共性问题主动治理；为平台建设、管理和诉求办理活动提供必要的支持和保障，逐步推动平台互联互通、线上线下融合，所需经费列入本级财政预算。
> 县（区）人民政府，市、县（区）人民政府有关工作部门、派出机构，乡镇人民政府、街道办事处，人民团体以及其他承担公共服务职责的企业事业单位等是平台诉求承办单位，按照各自职责做好平台诉求办理工作。
> 基层自治组织和其他社会组织配合做好平台诉求办理工作。

[第 5 条 · 同级财政预算 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 同级财政预算。市、县区人民政府为平台建设、管理和办理提供保障所需经费纳入本级财政预算。 -/
def ownLevelBudgetRequired (cityOrCountyDistrictGovernment fundingNeededForPlatformSupport : Bool) : Bool :=
  cityOrCountyDistrictGovernment && fundingNeededForPlatformSupport

theorem ownLevelBudgetRequiredSpec (covered : Bool) : ownLevelBudgetRequired covered true = covered := by cases covered <;> rfl

example : ownLevelBudgetRequired true true = true := by decide
example : ownLevelBudgetRequired true false = false := by decide
```

</details>

> 第八条　平台诉求办理实行接诉即办、归口办理、限时办结运行模式，按照“受理、解答、派单、办理、回复、督办、办结、回访、考核”的闭环式工作流程开展。

[第 8 条 · 闭环办理顺序 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭环办理顺序。用枚举记录条文列举的九个环节。 -/
inductive PetitionStage where
  | receipt | answer | dispatch | handling | reply | supervision | closure | followUp | assessment
  deriving DecidableEq

def closedLoopStages : List PetitionStage :=
  [.receipt, .answer, .dispatch, .handling, .reply, .supervision, .closure, .followUp, .assessment]

theorem assessmentFollowsFollowUp :
    closedLoopStages[7]? = some .followUp ∧ closedLoopStages[8]? = some .assessment := by decide

example : closedLoopStages[0]? = some .receipt := by decide
example : closedLoopStages[7]? ≠ some .assessment := by decide
```

</details>

> 第十七条　平台应当对承办单位诉求办理情况进行回访，发现承办单位对诉求应办未办或者诉求人对办理结果不满意且诉求合理的，应当交承办单位再次办理或者予以说明。

[第 17 条 · 回访后的再办理或说明 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 回访后的再办理或说明。触发条件是应办未办，或者诉求人不满意且诉求合理。 -/
def requiresRehandlingOrExplanation (unhandledRequiredRequest dissatisfied reasonableRequest : Bool) : Bool :=
  unhandledRequiredRequest || (dissatisfied && reasonableRequest)

theorem requiresRehandlingOrExplanationSpec (dissatisfied reasonable : Bool) : requiresRehandlingOrExplanation true dissatisfied reasonable = true := rfl

example : requiresRehandlingOrExplanation false true true = true := by decide
example : requiresRehandlingOrExplanation false true false = false := by decide
```

</details>

> 第二十九条　诉求人有下列行为之一的，由平台或者承办单位的工作人员进行劝阻、教育和批评，并告知法律后果；违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
> （一）无正当理由反复使用、长时间占用平台资源的；
> （二）歪曲、捏造事实，诽谤、诬告、陷害他人的；
> （三）利用平台谋取非法或者不正当利益的；
> （四）对办理诉求的工作人员采取骚扰、侮辱、威胁等行为的；
> （五）其他不当或者违法诉求行为。

[第 29 条 · 无正当理由占用平台资源 · 查看 Lean 形式化](白银市民情直通平台诉求办理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 无正当理由占用平台资源。选取反复使用或长时间占用平台资源，且无正当理由时工作人员劝阻、教育、批评和告知法律后果的触发条件。 -/
def platformStaffInterventionRequired (justified repeatedUse prolongedOccupation : Bool) : Bool :=
  !justified && (repeatedUse || prolongedOccupation)

theorem platformStaffInterventionRequiredSpec (repeated prolonged : Bool) : platformStaffInterventionRequired true repeated prolonged = false := rfl

example : platformStaffInterventionRequired false false true = true := by decide
example : platformStaffInterventionRequired true true true = false := by decide
```

</details>

### [白银市烟花爆竹燃放管理办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第一条　为了加强烟花爆竹燃放管理，防治大气污染和噪声污染，保障生态环境安全与公共安全，根据《中华人民共和国生态环境法典》等法律、法规，结合本市实际，制定本办法。

[第 1 条 · 立法目的中的污染防治 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的污染防治。污染防治同时涵盖大气污染和噪声污染 -/
def pollutionPurpose (airPollutionAddressed noisePollutionAddressed : Bool) : Bool :=
  airPollutionAddressed && noisePollutionAddressed

theorem pollutionPurposeApplied (noisePollutionAddressed : Bool) :
    pollutionPurpose true noisePollutionAddressed = noisePollutionAddressed := by
  rfl

example : pollutionPurpose true true = true := by decide
example : pollutionPurpose false true = false := by decide
```

</details>

> 第二条　本市城区规划区范围内烟花爆竹的燃放管理，适用本办法。

[第 2 条 · 地域及事项适用范围 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及事项适用范围。城区规划区内的燃放管理适用本办法 -/
def applies (inUrbanPlanningArea isDischargeManagement : Bool) : Bool :=
  inUrbanPlanningArea && isDischargeManagement

theorem appliesApplied (isDischargeManagement : Bool) :
    applies true isDischargeManagement = isDischargeManagement := by
  rfl

example : applies true true = true := by decide
example : applies false true = false := by decide
```

</details>

> 第三条　本办法所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。

[第 3 条 · 烟花爆竹制品 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 烟花爆竹制品。是烟花爆竹制品即纳入定义，另设生产用品纳入分支 -/
def withinDefinition (isFireworksProduct isCoveredProductionSupply : Bool) : Bool :=
  isFireworksProduct || isCoveredProductionSupply

theorem withinDefinitionApplied (isCoveredProductionSupply : Bool) :
    withinDefinition false isCoveredProductionSupply = isCoveredProductionSupply := by
  rfl

example : withinDefinition true false = true := by decide
example : withinDefinition false false = false := by decide
```

</details>

> 第四条　烟花爆竹燃放应当遵循政府主导、分级管理、安全环保、移风易俗、文明节俭的原则。

[第 4 条 · 管理组织原则 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理组织原则。管理工作同时遵循政府主导和分级管理 -/
def organizationPrinciples (governmentLed managedByLevel : Bool) : Bool :=
  governmentLed && managedByLevel

theorem organizationPrinciplesApplied (managedByLevel : Bool) :
    organizationPrinciples true managedByLevel = managedByLevel := by
  rfl

example : organizationPrinciples true true = true := by decide
example : organizationPrinciples false true = false := by decide
```

</details>

> 第八条　市、县（区）人民政府可以根据本行政区域的实际情况，依法确定、变更或者调整禁止燃放烟花爆竹的时段和区域，设置禁止燃放标志，并及时向社会公布。
> 下列区域和场所全时段禁止燃放烟花爆竹：
> （一）重要军事设施区、饮用水水源保护区、风景名胜区、文物保护单位；
> （二）车站、码头等交通枢纽及铁路、公路线路安全保护区；
> （三）加油（气）站、液化气供应站（点）、油库、仓库、输油（气）管道等禁火区或者其他生产、经营、储存易燃易爆危险物品安全保护区；
> （四）输变电设施、架空线路安全保护区；
> （五）林地、公共绿地、草原、湿地、自然保护地等区域；
> （六）图书馆、档案馆、博物馆、美术馆、展览馆、纪念馆、学校、医院及敬（养）老机构所在区；
> （七）党政机关、企业事业单位工作区；
> （八）城市主次干道、立交桥、人行天桥、地下通道及地下综合管廊；
> （九）公园、商场、集贸市场、公共娱乐场所等人群密集场所；
> （十）法律、法规规定禁止燃放烟花爆竹的其他区域和场所。

[第 8 条 · 禁燃范围调整的公示 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁燃范围调整的公示。依法调整后应设置标志并及时向社会公布 -/
def publicationDutiesMet (signsPosted promptlyPublished : Bool) : Bool :=
  signsPosted && promptlyPublished

theorem publicationDutiesMetApplied (promptlyPublished : Bool) :
    publicationDutiesMet true promptlyPublished = promptlyPublished := by
  rfl

example : publicationDutiesMet true true = true := by decide
example : publicationDutiesMet false true = false := by decide
```

</details>

> 第十条　禁止在城市市区布设烟花爆竹批发场所。城市市区的烟花爆竹零售网点，应当按照严格控制的原则合理布设。

[第 10 条 · 城区批发布点 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城区批发布点。批发场所位于城市市区的布设受禁止 -/
def wholesalePlacementProhibited (inUrbanDistrict isWholesaleSite : Bool) : Bool :=
  inUrbanDistrict && isWholesaleSite

theorem wholesalePlacementProhibitedApplied (isWholesaleSite : Bool) :
    wholesalePlacementProhibited true isWholesaleSite = isWholesaleSite := by
  rfl

example : wholesalePlacementProhibited true true = true := by decide
example : wholesalePlacementProhibited false true = false := by decide
```

</details>

> 第十二条　燃放单位和个人应当从具有《烟花爆竹经营（零售）许可证》的销售点购买烟花爆竹，燃放烟花爆竹时应当按照燃放说明正确、安全操作，并遵守下列规定：
> （一）不得采取可能危害公共安全、人身和财产安全的方式燃放烟花爆竹；
> （二）不得妨碍行人、车辆安全通行或影响交通秩序；
> （三）不得向行人、人群、车辆、建筑物、窨井、投掷或放置点燃的烟花爆竹；
> （四）不得在公共走廊、楼道、屋顶、阳台、窗口燃放或者向外抛掷烟花爆竹；
> （五）无民事行为能力人或者限制民事行为能力人燃放烟花爆竹的，应当由监护人或者其他完全民事行为能力人陪同；
> （六）不得采取违反法律、法规规定的其他燃放方式。

[第 12 条 · 零售许可证和购买渠道 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L112)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零售许可证和购买渠道。燃放单位和个人的购买点应持有零售许可证 -/
def licensedSellerRequirementMet (boughtAtSalesPoint hasRetailLicence : Bool) : Bool :=
  boughtAtSalesPoint && hasRetailLicence

theorem licensedSellerRequirementMetApplied (hasRetailLicence : Bool) :
    licensedSellerRequirementMet true hasRetailLicence = hasRetailLicence := by
  rfl

example : licensedSellerRequirementMet true true = true := by decide
example : licensedSellerRequirementMet false true = false := by decide
```

</details>

> 第十三条　从事婚庆、殡仪等服务的单位或者个人，不得在禁止燃放烟花爆竹的时段和区域内提供燃放烟花爆竹服务。

[第 13 条 · 婚庆殡仪等服务 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L133)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 婚庆殡仪等服务。处于适用禁燃时空条件的婚庆殡仪等燃放服务受禁止 -/
def serviceProhibited (withinApplicableBan isCoveredDischargeService : Bool) : Bool :=
  withinApplicableBan && isCoveredDischargeService

theorem serviceProhibitedApplied (isCoveredDischargeService : Bool) :
    serviceProhibited true isCoveredDischargeService = isCoveredDischargeService := by
  rfl

example : serviceProhibited true true = true := by decide
example : serviceProhibited false true = false := by decide
```

</details>

> 第十四条　在禁止燃放烟花爆竹的时段和区域内，承办宴席服务的饭店、酒店、宾馆或楼盘销售、车辆展销等经营者，应当以书面方式提前告知消费者不得违法燃放烟花爆竹，并对宴席等活动中违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安部门报告。

[第 14 条 · 经营者提前告知 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L148)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营者提前告知。禁燃条件下，条文所列经营者须提前书面告知 -/
def consumerNoticeRequired (withinApplicableBan isCoveredOperator : Bool) : Bool :=
  withinApplicableBan && isCoveredOperator

theorem consumerNoticeRequiredApplied (isCoveredOperator : Bool) :
    consumerNoticeRequired true isCoveredOperator = isCoveredOperator := by
  rfl

example : consumerNoticeRequired true true = true := by decide
example : consumerNoticeRequired false true = false := by decide
```

</details>

> 第十五条　在禁止燃放烟花爆竹的时段和区域内，宗教活动场所的管理人员应当做好相关人员不得违法燃放烟花爆竹的提醒、劝导和监督工作。

[第 15 条 · 宗教场所管理人员 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L163)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 宗教场所管理人员。禁燃条件下，宗教活动场所管理人员承担提醒劝导监督义务 -/
def venueDutiesRequired (withinApplicableBan isReligiousVenueManager : Bool) : Bool :=
  withinApplicableBan && isReligiousVenueManager

theorem venueDutiesRequiredApplied (isReligiousVenueManager : Bool) :
    venueDutiesRequired true isReligiousVenueManager = isReligiousVenueManager := by
  rfl

example : venueDutiesRequired true true = true := by decide
example : venueDutiesRequired false true = false := by decide
```

</details>

> 第十六条　在禁止燃放烟花爆竹的时段和区域内，物业服务人应当对其物业管理区域内违法燃放烟花爆竹的行为予以劝阻，劝阻无效的，应当及时向公安部门报告。

[第 16 条 · 物业服务人报告义务 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务人报告义务。禁燃条件下，管理区域内违法燃放经劝阻无效须及时报告 -/
def propertyReportRequired (illegalDischargeInManagedAreaDuringBan dissuasionFailed : Bool) : Bool :=
  illegalDischargeInManagedAreaDuringBan && dissuasionFailed

theorem propertyReportRequiredApplied (dissuasionFailed : Bool) :
    propertyReportRequired true dissuasionFailed = dissuasionFailed := by
  rfl

example : propertyReportRequired true true = true := by decide
example : propertyReportRequired false true = false := by decide
```

</details>

> 第十七条　违反本《办法》规定，在禁止燃放的时段和区域内燃放烟花爆竹的，由市、县（区）公安部门依法予以处罚。

[第 17 条 · 公安处罚条件 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安处罚条件。违反本办法并在禁止燃放的时空条件下燃放，由市或县区公安部门依法处罚 -/
def policePenaltyApplies (violatesMeasures dischargedWithinBan : Bool) : Bool :=
  violatesMeasures && dischargedWithinBan

theorem policePenaltyAppliesApplied (dischargedWithinBan : Bool) :
    policePenaltyApplies true dischargedWithinBan = dischargedWithinBan := by
  rfl

example : policePenaltyApplies true true = true := by decide
example : policePenaltyApplies false true = false := by decide
```

</details>

> 第二十条　法律、法规对烟花爆竹燃放管理另有规定的，从其规定。

[第 20 条 · 另有规定时的规则选择 · 查看 Lean 形式化](白银市烟花爆竹燃放管理办法.lean#L208)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 另有规定时的规则选择。法律或者法规另有规定即适用其规定 -/
def otherRuleControls (lawProvidesOtherwise regulationProvidesOtherwise : Bool) : Bool :=
  lawProvidesOtherwise || regulationProvidesOtherwise

theorem otherRuleControlsApplied (regulationProvidesOtherwise : Bool) :
    otherRuleControls false regulationProvidesOtherwise = regulationProvidesOtherwise := by
  rfl

example : otherRuleControls true false = true := by decide
example : otherRuleControls false false = false := by decide
```

</details>

### [白银市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第一条　为了改善城乡卫生环境，预防和控制疾病，提高全民健康水平，加强新时代爱国卫生工作，根据有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 环境和健康目的 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境和健康目的。改善城乡卫生环境与提高全民健康水平共同纳入立法目的 -/
def environmentAndHealth (improvesUrbanRuralSanitation improvesPublicHealth : Bool) : Bool :=
  improvesUrbanRuralSanitation && improvesPublicHealth

theorem environmentAndHealthApplied (improvesPublicHealth : Bool) :
    environmentAndHealth true improvesPublicHealth = improvesPublicHealth := by
  rfl

example : environmentAndHealth true true = true := by decide
example : environmentAndHealth false true = false := by decide
```

</details>

> 第三条　爱国卫生工作坚持以人民健康为中心，遵循政府主导、部门负责、全民参与、预防为主、群防群治的原则。

[第 3 条 · 组织原则 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织原则。组织机制同时纳入政府主导和部门负责 -/
def governancePrinciples (governmentLed departmentsResponsible : Bool) : Bool :=
  governmentLed && departmentsResponsible

theorem governancePrinciplesApplied (departmentsResponsible : Bool) :
    governancePrinciples true departmentsResponsible = departmentsResponsible := by
  rfl

example : governancePrinciples true true = true := by decide
example : governancePrinciples false true = false := by decide
```

</details>

> 第八条　每年四月是本市爱国卫生月，每月最后一日是本市爱国卫生日。

[第 8 条 · 年度和月度纪念安排 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度和月度纪念安排。四月为爱国卫生月，各月最后一日为爱国卫生日 -/
def sanitationObservance (month day lastDay : Nat) : Bool × Bool :=
  (month == 4, day == lastDay)

theorem aprilSanitationObservance (lastDay : Nat) :
    sanitationObservance 4 lastDay lastDay = (true, true) := by
  simp [sanitationObservance]

example : sanitationObservance 4 29 30 = (true, false) := by decide
example : sanitationObservance 5 31 31 = (false, true) := by decide
```

</details>

> 第十五条　市、县（区）人民政府应当制定病媒生物预防控制方案。
> 前款所称病媒生物，是指能够将病原体由人或者其他动物传播给人的蚊、蝇、蟑螂、鼠以及其他致病生物。
> 市、县（区）卫生健康主管部门及其他负有爱国卫生工作职责的部门应当根据病媒生物活动规律和密度，采取综合防治措施，适时组织开展病媒生物预防控制活动。
> 乡（镇）人民政府、街道办事处和村民委员会、社区居民委员会应当组织本辖区单位和个人，开展病媒生物预防控制和孳生地治理活动。

[第 15 条 · 市县政府制定方案 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市县政府制定方案。由市政府或县区政府负有制定方案的职责 -/
def planDuty (isCityGovernment isCountyDistrictGovernment : Bool) : Bool :=
  isCityGovernment || isCountyDistrictGovernment

theorem planDutyApplied (isCountyDistrictGovernment : Bool) :
    planDuty false isCountyDistrictGovernment = isCountyDistrictGovernment := by
  rfl

example : planDuty true false = true := by decide
example : planDuty false false = false := by decide
```

</details>

> 第十七条　国家机关、企业事业单位、社会组织、村民委员会、社区居民委员会等应当落实病媒生物预防控制措施，清理病媒生物孳生地，控制病媒生物密度。
> 居民应当做好住宅内的病媒生物预防控制。

[第 17 条 · 明示的责任主体 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明示的责任主体。只取明列的组织类别。等字涉及的其他主体范围和具体措施另核。 -/
inductive HygieneBody where
  | stateOrgan | enterprise | publicInstitution | socialOrganization | villageCommittee
  | residentsCommittee | unlisted
  deriving DecidableEq

def expresslyListedBody : HygieneBody → Bool
  | .stateOrgan | .enterprise | .publicInstitution | .socialOrganization
  | .villageCommittee | .residentsCommittee => true
  | .unlisted => false

theorem residentsCommitteeListed : expresslyListedBody .residentsCommittee = true := rfl
example : expresslyListedBody .socialOrganization = true := rfl
example : expresslyListedBody .unlisted = false := rfl
```

</details>

> 第十九条　在本市行政区域从事病媒生物预防控制服务的机构应当向市卫生健康主管部门备案，由市卫生健康主管部门对其相关备案信息进行公示。
> 病媒生物预防控制服务机构应当具备相应的资质。
> 病媒生物预防控制应当符合国家规定的技术标准和操作规程，保障人身安全，避免和减少环境污染。

[第 19 条 · 备案及备案信息公示 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案及备案信息公示。服务机构办理备案和市主管部门公示备案信息分别落实 -/
def filingProcedureComplete (institutionFiled cityAuthorityPublished : Bool) : Bool :=
  institutionFiled && cityAuthorityPublished

theorem filingProcedureCompleteApplied (cityAuthorityPublished : Bool) :
    filingProcedureComplete true cityAuthorityPublished = cityAuthorityPublished := by
  rfl

example : filingProcedureComplete true true = true := by decide
example : filingProcedureComplete false true = false := by decide
```

</details>

> 第二十一条　市、县（区）卫生健康主管部门应当加强对健康教育与健康促进的技术指导、培训和监测评价。
> 市、县（区）体育主管部门应当健全全民健身公共服务体系，推广普及广播体操、工间操等群众性体育健身活动。
> 医疗卫生机构应当加强传染病、慢性非传染性疾病等防治知识和技能的培训宣传。
> 学校、学前教育机构应当按照规定开展学生健康教育，加强心理辅导，执行国家体育锻炼标准，培养学生健康的生活方式和行为习惯。
> 用人单位应当对从业人员开展职业健康教育。
> 新闻媒体应当开设健康教育栏目，开展健康知识公益宣传，引导居民养成文明健康绿色环保的生活方式。

[第 21 条 · 用人单位职业健康教育 · 查看 Lean 形式化](白银市爱国卫生条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用人单位职业健康教育。用人单位对从业人员开展职业健康教育 -/
def occupationalEducationRequired (isEmployer isItsWorker : Bool) : Bool :=
  isEmployer && isItsWorker

theorem occupationalEducationRequiredApplied (isItsWorker : Bool) :
    occupationalEducationRequired true isItsWorker = isItsWorker := by
  rfl

example : occupationalEducationRequired true true = true := by decide
example : occupationalEducationRequired false true = false := by decide
```

</details>

### [白银市祖厉河流域水环境保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76)

索引公布日 2026-08-05，施行日 2026-08-15。

> 第三条　祖厉河流域水环境保护坚持重在保护、要在治理，防治结合、综合施策，协同推进、公众参与的原则。

[第 3 条 · 流域水环境保护原则 · 查看 Lean 形式化](白银市祖厉河流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 流域水环境保护原则。选取协同推进和公众参与两项原则。 -/
def watershedParticipationPrinciple (coordinatedAdvancement publicParticipation : Bool) : Bool :=
  coordinatedAdvancement && publicParticipation

theorem watershedParticipationPrincipleSpec : watershedParticipationPrinciple true false = false := rfl

example : watershedParticipationPrinciple true true = true := by decide
example : watershedParticipationPrinciple true false = false := by decide
```

</details>

> 第二十三条　在祖厉河河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：
> （一）采砂、取土、淘金、弃置砂石或者淤泥；
> （二）爆破、钻探、挖筑鱼塘；
> （三）在河道滩地存放物料、修建厂房或者其他建筑设施；
> （四）在河道滩地开采地下资源及进行考古发掘。

[第 23 条 · 河道范围内采砂审批 · 查看 Lean 形式化](白银市祖厉河流域水环境保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 河道范围内采砂审批。选取河道管理范围内采砂，涉及其他部门时由水行政主管部门会同有关部门批准。 -/
def sandExtractionNeedsJointApproval (withinManagedRiverArea sandExtraction otherDepartmentsInvolved : Bool) : Bool :=
  withinManagedRiverArea && sandExtraction && otherDepartmentsInvolved

theorem sandExtractionNeedsJointApprovalSpec (inArea extraction : Bool) : sandExtractionNeedsJointApproval inArea extraction false = false := by cases inArea <;> cases extraction <;> rfl

example : sandExtractionNeedsJointApproval true true true = true := by decide
example : sandExtractionNeedsJointApproval true true false = false := by decide
```

</details>

> 第二十九条　市人民政府、祖厉河流域县级人民政府有关部门应当加强农药、化肥等农业投入品使用总量控制、使用指导和技术服务，推广病虫害绿色防控等先进适用技术，推进农业生产有机废弃物回收利用，加强对农业污染源的监测预警。

[第 29 条 · 农业污染源监测预警 · 查看 Lean 形式化](白银市祖厉河流域水环境保护条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业污染源监测预警。选取相关部门对农业污染源同时开展监测和预警的要求。 -/
def agriculturalPollutionMonitoringDutyMet (monitoring earlyWarning : Bool) : Bool :=
  monitoring && earlyWarning

theorem agriculturalPollutionMonitoringDutyMetSpec (warning : Bool) : agriculturalPollutionMonitoringDutyMet true warning = warning := rfl

example : agriculturalPollutionMonitoringDutyMet true true = true := by decide
example : agriculturalPollutionMonitoringDutyMet true false = false := by decide
```

</details>

### [白银市黄河文化保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf)

索引公布日 2026-10-14。

> 第五十六条　本条例自2026年12月1日起施行。

[第 56 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [白银市人民代表大会及其常务委员会立法条例](原文/白银市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b) | 60 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 分项义务](条文补录301.lean#L14) · [第 4 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 5 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L51) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L55) · [第 9 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L59) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 会同分工核对](条文补录4401.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L12) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L15) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 23 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 24 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 27 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 28 条 · 议程及表决前阶段核对](条文补录5101.lean#L54) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 30 条 · 过半数](条文补录101.lean#L13) · [第 31 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 32 条 · 条件义务](条文补录401.lean#L28) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 36 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 派员职责核对](条文补录2801.lean#L13) · [第 38 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 39 条 · 条件义务](条文补录401.lean#L41) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [第 42 条 · 报告报送要求](条文补录2401.lean#L24) · [43](白银市人民代表大会及其常务委员会立法条例.lean#L13) · [第 44 条 · 会议议程入口核对](条文补录5101.lean#L82) · [第 45 条 · 事前授权分支核对](条文补录3701.lean#L26) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L42) · [第 47 条 · 过半数](条文补录101.lean#L26) · [第 48 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 50 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 51 条 · 公示材料内容核对](条文补录3001.lean#L12) · [第 52 条 · 首项明确行为的选择办理](条文补录18401.lean#L11) · [第 53 条 · 制定编制主体](条文补录2201.lean#L12) · [54](白银市人民代表大会及其常务委员会立法条例.lean#L43) · [第 55 条 · 主体许可行为](条文补录901.lean#L12) · [第 56 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 58 条 · 条件义务](条文补录401.lean#L54) · [第 59 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 60 条 · 何时开始施行](条文补录14201.lean#L14) |
| [白银市养犬管理条例](原文/白银市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](白银市养犬管理条例.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 5 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 8 条 · 社会公开](条文补录1201.lean#L13) · [9](白银市养犬管理条例.lean#L27) · [10](白银市养犬管理条例.lean#L50) · [11](白银市养犬管理条例.lean#L68) · [12](白银市养犬管理条例.lean#L88) · [第 13 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 14 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 16 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 17 条 · 日数余量](条文补录001.lean#L14) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 20 条 · 期限余量](数值规则.lean#L11) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 及时办理](条文补录1201.lean#L26) · [23](白银市养犬管理条例.lean#L103) · [第 24 条 · 数量上限](条文补录101.lean#L41) · [25](白银市养犬管理条例.lean#L126) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 鼓励事项](条文补录1501.lean#L12) · [28](白银市养犬管理条例.lean#L142) · [第 29 条 · 条件义务](条文补录401.lean#L80) · [30](白银市养犬管理条例.lean#L157) · [第 31 条 · 义务](行为规范001.lean#L66) · [第 32 条 · 条件义务](条文补录401.lean#L93) · [第 33 条 · 条件义务](条文补录401.lean#L106) · [第 34 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 36 条 · 条件义务](条文补录401.lean#L119) · [第 37 条 · 日数余量](条文补录001.lean#L28) · [38](白银市养犬管理条例.lean#L172) · [第 39 条 · 直接禁止行为](条文补录14805.lean#L13) · [第 40 条 · 罚款区间](条文补录001.lean#L42) · [41](白银市养犬管理条例.lean#L192) · [42](白银市养犬管理条例.lean#L207) · [第 43 条 · 罚款区间](条文补录001.lean#L63) · [第 44 条 · 任一情形](条文补录001.lean#L78) · [第 45 条 · 法律法规转致](条文补录1001.lean#L13) · [46](白银市养犬管理条例.lean#L225) · [第 47 条 · 何时开始施行](条文补录14201.lean#L31) |
| [白银市农作物秸秆露天禁烧和利用条例](原文/白银市农作物秸秆露天禁烧和利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [3](白银市农作物秸秆露天禁烧和利用条例.lean#L11) · [4](白银市农作物秸秆露天禁烧和利用条例.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [7](白银市农作物秸秆露天禁烧和利用条例.lean#L41) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 9 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 11 条 · 并列三项任务](条文补录1101.lean#L13) · [第 12 条 · 并列两项任务](条文补录1101.lean#L26) · [第 13 条 · 并列两项任务](条文补录1101.lean#L39) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L73) · [16](白银市农作物秸秆露天禁烧和利用条例.lean#L61) · [第 17 条 · 层级履行核对](条文补录4701.lean#L13) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 19 条 · 并列两项任务](条文补录1101.lean#L52) · [第 20 条 · 罚款区间](数值规则.lean#L24) · [21](白银市农作物秸秆露天禁烧和利用条例.lean#L81) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 23 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 24 条 · 何时开始施行](条文补录14201.lean#L45) |
| [白银市城市地下综合管廊管理办法](原文/白银市城市地下综合管廊管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [3](白银市城市地下综合管廊管理办法.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 并列三项任务](条文补录1101.lean#L65) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [7](白银市城市地下综合管廊管理办法.lean#L24) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 多项原则分项复核](条文补录5901.lean#L11) · [11](白银市城市地下综合管廊管理办法.lean#L37) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 义务](行为规范001.lean#L84) · [第 15 条 · 配合职责核对](条文补录2801.lean#L26) · [16](白银市城市地下综合管廊管理办法.lean#L53) · [第 17 条 · 义务](行为规范001.lean#L88) · [第 18 条 · 办理管理主体](条文补录2201.lean#L25) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L92) · [第 22 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L68) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L96) · [第 26 条 · 原列首项的适用要件与按项核对明列禁止](条文补录23001.lean#L12) · [27](白银市城市地下综合管廊管理办法.lean#L70) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 30 条 · 罚款区间](条文补录001.lean#L95) · [第 31 条 · 罚款上限](条文补录101.lean#L60) · [第 32 条 · 罚款区间](条文补录001.lean#L108) · [第 33 条 · 罚款区间](数值规则.lean#L37) · [第 34 条 · 罚款区间](条文补录001.lean#L121) · [第 35 条 · 罚款上限](条文补录101.lean#L71) · [第 36 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 37 条 · 条件许可行为](条文补录901.lean#L25) · [第 38 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 39 条 · 何时开始施行](条文补录14201.lean#L59) |
| [白银市城市管理综合执法条例](原文/白银市城市管理综合执法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L89) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [4](白银市城市管理综合执法条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 可选行为记录](条文补录9901.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L103) · [第 8 条 · 机构身份与应办事项记录](条文补录14803.lean#L10) · [第 9 条 · 主体许可行为](条文补录901.lean#L38) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [11](白银市城市管理综合执法条例.lean#L31) · [第 12 条 · 组织职责核对](条文补录2801.lean#L39) · [第 13 条 · 同句分段核对义务与禁止](条文补录14804.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L107) · [第 15 条 · 数量下限](条文补录101.lean#L82) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 17 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L111) · [第 19 条 · 义务](行为规范001.lean#L115) · [20](白银市城市管理综合执法条例.lean#L54) · [第 21 条 · 可选办理方式](条文补录3101.lean#L40) · [第 22 条 · 列举情形之一](条文补录301.lean#L106) · [第 23 条 · 分句条件义务](条文补录601.lean#L53) · [第 24 条 · 条件许可行为](条文补录901.lean#L51) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 26 条 · 条件义务](条文补录401.lean#L145) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 28 条 · 并列两项任务](条文补录1101.lean#L78) · [第 29 条 · 职责分工事项](条文补录801.lean#L56) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 31 条 · 期限余量](数值规则.lean#L50) · [32](白银市城市管理综合执法条例.lean#L75) · [第 33 条 · 并列行为核对](条文补录2301.lean#L26) · [第 34 条 · 加强工作](条文补录1701.lean#L25) · [第 35 条 · 义务](行为规范001.lean#L119) · [第 36 条 · 义务](行为规范001.lean#L123) · [第 37 条 · 义务](行为规范001.lean#L127) · [第 38 条 · 完整前件与行权分支](条文补录14801.lean#L11) · [第 39 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 40 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [42](白银市城市管理综合执法条例.lean#L97) · [第 43 条 · 另有规定援引核对](条文补录8001.lean#L11) · [44](白银市城市管理综合执法条例.lean#L135) · [第 45 条 · 何时开始施行](条文补录001.lean#L134) |
| [白银市城市绿地管理条例](原文/白银市城市绿地管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](白银市城市绿地管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 办理程度核对](条文补录2501.lean#L26) · [第 7 条 · 加强工作](条文补录1701.lean#L51) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 社会公开](条文补录1201.lean#L39) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 11 条 · 并列公开核对](条文补录2301.lean#L40) · [第 12 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 14 条 · 法律法规转致](条文补录1001.lean#L52) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 16 条 · 推进职责核对](条文补录2801.lean#L52) · [17](白银市城市绿地管理条例.lean#L24) · [第 18 条 · 义务](行为规范001.lean#L134) · [第 19 条 · 加强工作](条文补录1701.lean#L64) · [第 20 条 · 义务](行为规范001.lean#L138) · [第 21 条 · 法律法规转致](条文补录1001.lean#L65) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 23 条 · 分句条件义务](条文补录601.lean#L79) · [第 24 条 · 禁止行为](条文补录001.lean#L147) · [第 25 条 · 数量上限](条文补录101.lean#L93) · [第 26 条 · 分句条件义务](条文补录601.lean#L92) · [第 27 条 · 义务](行为规范001.lean#L142) · [第 28 条 · 义务](行为规范001.lean#L146) · [第 29 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 30 条 · 罚款区间](数值规则.lean#L69) · [第 31 条 · 倍数罚款](条文补录101.lean#L107) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 33 条 · 法律法规转致](条文补录1001.lean#L91) · [34](白银市城市绿地管理条例.lean#L38) · [第 35 条 · 何时开始施行](条文补录001.lean#L165) |
| [白银市民情直通平台诉求办理条例](原文/白银市民情直通平台诉求办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L26) · [3](白银市民情直通平台诉求办理条例.lean#L11) · [4](白银市民情直通平台诉求办理条例.lean#L24) · [5](白银市民情直通平台诉求办理条例.lean#L37) · [第 6 条 · 明示途径核对](条文补录2701.lean#L51) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L38) · [8](白银市民情直通平台诉求办理条例.lean#L52) · [第 9 条 · 可选办理方式](条文补录3101.lean#L54) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 11 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 12 条 · 及时办理](条文补录1201.lean#L65) · [第 13 条 · 条件许可行为](条文补录901.lean#L64) · [第 14 条 · 分项义务](条文补录301.lean#L125) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L51) · [17](白银市民情直通平台诉求办理条例.lean#L70) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 20 条 · 分句条件义务](条文补录601.lean#L183) · [第 21 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [第 22 条 · 按项核对可选方式](条文补录9301.lean#L29) · [第 23 条 · 任一情形](条文补录001.lean#L191) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 25 条 · 按项核对可选方式](条文补录9301.lean#L46) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 27 条 · 义务](行为规范001.lean#L164) · [第 28 条 · 并列两项任务](条文补录1101.lean#L104) · [29](白银市民情直通平台诉求办理条例.lean#L83) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 32 条 · 法律法规转致](条文补录1001.lean#L182) · [第 33 条 · 何时开始施行](条文补录001.lean#L210) |
| [白银市烟花爆竹燃放管理办法](原文/白银市烟花爆竹燃放管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d) | 21 | [1](白银市烟花爆竹燃放管理办法.lean#L11) · [2](白银市烟花爆竹燃放管理办法.lean#L26) · [3](白银市烟花爆竹燃放管理办法.lean#L41) · [4](白银市烟花爆竹燃放管理办法.lean#L56) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 主体许可行为](条文补录901.lean#L90) · [第 7 条 · 职责分工事项](条文补录801.lean#L131) · [8](白银市烟花爆竹燃放管理办法.lean#L71) · [第 9 条 · 及时办理](条文补录1201.lean#L78) · [10](白银市烟花爆竹燃放管理办法.lean#L97) · [第 11 条 · 分句条件义务](条文补录601.lean#L196) · [12](白银市烟花爆竹燃放管理办法.lean#L112) · [13](白银市烟花爆竹燃放管理办法.lean#L133) · [14](白银市烟花爆竹燃放管理办法.lean#L148) · [15](白银市烟花爆竹燃放管理办法.lean#L163) · [16](白银市烟花爆竹燃放管理办法.lean#L178) · [17](白银市烟花爆竹燃放管理办法.lean#L193) · [第 18 条 · 条件许可行为](条文补录901.lean#L103) · [第 19 条 · 任一情形](条文补录001.lean#L245) · [20](白银市烟花爆竹燃放管理办法.lean#L208) · [第 21 条 · 何时开始施行](条文补录14401.lean#L14) |
| [白银市爱国卫生条例](原文/白银市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0) | 32 | [1](白银市爱国卫生条例.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](白银市爱国卫生条例.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 分项义务](条文补录301.lean#L145) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 7 条 · 义务](行为规范001.lean#L198) · [8](白银市爱国卫生条例.lean#L41) · [第 9 条 · 分项义务](条文补录301.lean#L167) · [第 10 条 · 分项义务](条文补录301.lean#L191) · [第 11 条 · 分项义务](条文补录301.lean#L214) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 14 条 · 并列四项任务](条文补录1101.lean#L117) · [15](白银市爱国卫生条例.lean#L56) · [第 16 条 · 并列义务](条文补录401.lean#L171) · [17](白银市爱国卫生条例.lean#L74) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L77) · [19](白银市爱国卫生条例.lean#L94) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [21](白银市爱国卫生条例.lean#L111) · [第 22 条 · 组织开展活动](条文补录1701.lean#L77) · [第 23 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 24 条 · 鼓励事项](条文补录1501.lean#L26) · [第 25 条 · 并列义务](条文补录401.lean#L184) · [第 26 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 罚款区间](条文补录001.lean#L262) · [第 30 条 · 罚款区间](数值规则.lean#L82) · [第 31 条 · 处罚转致核对](条文补录3301.lean#L68) · [第 32 条 · 何时开始施行](条文补录14201.lean#L90) |
| [白银市祖厉河流域水环境保护条例](原文/白银市祖厉河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L41) · [3](白银市祖厉河流域水环境保护条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 10 条 · 明示途径核对](条文补录2701.lean#L64) · [第 11 条 · 义务](行为规范001.lean#L16) · [第 12 条 · 公示公开要求](条文补录2401.lean#L50) · [第 13 条 · 义务](行为规范001.lean#L20) · [第 14 条 · 义务](行为规范001.lean#L24) · [第 15 条 · 义务](行为规范001.lean#L28) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 17 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 20 条 · 义务](行为规范001.lean#L32) · [第 21 条 · 并列四项任务](条文补录1101.lean#L156) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [23](白银市祖厉河流域水环境保护条例.lean#L24) · [第 24 条 · 义务](行为规范001.lean#L36) · [第 25 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 26 条 · 条件义务](条文补录401.lean#L197) · [第 27 条 · 并列两项任务](条文补录1101.lean#L169) · [第 28 条 · 并列三项任务](条文补录1101.lean#L182) · [29](白银市祖厉河流域水环境保护条例.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L40) · [第 31 条 · 鼓励事项](条文补录1501.lean#L40) · [第 32 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 34 条 · 会同办理](条文补录1201.lean#L91) · [第 35 条 · 义务](行为规范001.lean#L44) · [第 36 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 37 条 · 公示公开要求](条文补录2401.lean#L63) · [第 38 条 · 公示公开要求](条文补录2401.lean#L76) · [第 39 条 · 并列两项任务](条文补录1101.lean#L195) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 41 条 · 法律法规转致](条文补录1001.lean#L234) · [第 42 条 · 何时开始施行](条文补录14201.lean#L104) |
| [白银市城镇再生水利用管理条例](原文/白银市城镇再生水利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 并列两项任务](条文补录1101.lean#L91) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 登记备案要求](条文补录2401.lean#L37) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 标准规范核对](条文补录1401.lean#L26) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 16 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 17 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 18 条 · 层级履行核对](条文补录4701.lean#L43) · [第 19 条 · 层级履行核对](条文补录4701.lean#L58) · [第 20 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 21 条 · 禁止](行为规范001.lean#L153) · [第 22 条 · 并列行为核对](条文补录2301.lean#L54) · [第 23 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 26 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 27 条 · 义务与禁止](条文补录601.lean#L144) · [第 28 条 · 推动职责核对](条文补录2801.lean#L65) · [第 29 条 · 清单义务适用](条文补录2001.lean#L41) · [第 30 条 · 义务](行为规范001.lean#L157) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 法律法规转致](条文补录1001.lean#L143) · [第 36 条 · 何时开始施行](条文补录001.lean#L178) |
| [白银市永泰城址保护条例](原文/白银市永泰城址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 规划方案核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列义务](条文补录401.lean#L158) · [第 7 条 · 制度运行与推行核对](条文补录14802.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 9 条 · 主体权利行使](条文补录901.lean#L77) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 12 条 · 禁止行为](条文补录001.lean#L223) · [第 13 条 · 义务](行为规范001.lean#L171) · [第 14 条 · 义务](行为规范001.lean#L175) · [第 15 条 · 义务](行为规范001.lean#L179) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 规划方案核对](条文补录1401.lean#L52) · [第 19 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L183) · [第 21 条 · 义务](行为规范001.lean#L187) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 23 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 24 条 · 义务](行为规范001.lean#L191) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 29 条 · 规划方案核对](条文补录1401.lean#L65) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 31 条 · 罚款上限](条文补录101.lean#L121) · [第 32 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 34 条 · 处罚转致核对](条文补录3301.lean#L54) · [第 35 条 · 何时开始施行](条文补录14201.lean#L76) |
| [白银市黄河文化保护条例](原文/白银市黄河文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L236) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 7 条 · 层级履行核对](条文补录4701.lean#L73) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 会同办理](条文补录1201.lean#L117) · [第 11 条 · 数量下限](条文补录101.lean#L132) · [第 12 条 · 义务](行为规范001.lean#L209) · [第 13 条 · 办理程度核对](条文补录2501.lean#L39) · [第 14 条 · 加强工作](条文补录1701.lean#L90) · [第 15 条 · 加强工作](条文补录1701.lean#L103) · [第 16 条 · 加强工作](条文补录1701.lean#L116) · [第 17 条 · 层级履行核对](条文补录4701.lean#L103) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 19 条 · 并列三项任务](条文补录1101.lean#L208) · [第 20 条 · 并列两项任务](条文补录1101.lean#L221) · [第 21 条 · 层级履行核对](条文补录4701.lean#L118) · [第 22 条 · 并列原则核对](条文补录1401.lean#L78) · [第 23 条 · 组织职责核对](条文补录2801.lean#L117) · [第 24 条 · 层级履行核对](条文补录4701.lean#L133) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L90) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 28 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 29 条 · 明示途径核对](条文补录2701.lean#L90) · [第 30 条 · 层级履行核对](条文补录4701.lean#L148) · [第 31 条 · 规定要求核对](条文补录1401.lean#L91) · [第 32 条 · 层级履行核对](条文补录4701.lean#L163) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 34 条 · 并列六项任务](条文补录1101.lean#L234) · [第 35 条 · 并列两项任务](条文补录1101.lean#L247) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 37 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 39 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 40 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 41 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 42 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 43 条 · 义务](行为规范001.lean#L213) · [第 44 条 · 义务](行为规范001.lean#L217) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 47 条 · 并列依据核对](条文补录2301.lean#L68) · [第 48 条 · 许可条件与方式](条文补录2101.lean#L51) · [第 49 条 · 并列四项任务](条文补录1101.lean#L260) · [第 50 条 · 可选事项正反记录核对](条文补录9701.lean#L12) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 53 条 · 会同办理](条文补录1201.lean#L130) · [第 54 条 · 处理依据转引核对](条文补录13701.lean#L29) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L247) · [56](施行日期.lean#L1) |

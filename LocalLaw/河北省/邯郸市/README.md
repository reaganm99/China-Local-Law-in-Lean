# 邯郸市地方性法规

[返回河北省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 41 件**　共归档 41 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 1,600 / 1,600 个可计条号，其中 1,559 条涉及具体规则，另有 41 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [邯郸市传统地方戏剧保护传承条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd)

索引公布日 2026-08-02，施行日 2026-09-01。

> 第十一条　市人民政府文化行政主管部门应当建立传统地方戏剧资源数据库和信息共享交流网络平台，采用文字、录音、录像等多种形式，真实、系统、全面记录、展示和传播传统地方戏剧。
> 传统地方戏剧资源数据库资料应当向社会公开，依法应当保密的除外。

[第 11 条 · 传统地方戏剧资源数据库资料的公开 · 查看 Lean 形式化](邯郸市传统地方戏剧保护传承条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 传统地方戏剧资源数据库资料的公开。数据库资料应当对社会公开，依法应当保密的资料除外 -/
def dramaDatabaseDisclosureRequired (inDatabase legallySecret : Bool) : Bool :=
  inDatabase && !legallySecret

theorem databaseDisclosureIffNoLegalSecrecy (legallySecret : Bool) :
    dramaDatabaseDisclosureRequired true legallySecret = true ↔ legallySecret = false := by
  cases legallySecret <;> decide

example : dramaDatabaseDisclosureRequired true false = true := rfl
example : dramaDatabaseDisclosureRequired true true = false := rfl
```

</details>

> 第十六条　支持国有传统地方戏剧院团按照有关规定引进专业人才，对优秀专业人员，可以按照特人特招的原则，合理确定招聘方式。
> 引进的高校毕业生及各类高层次人才，符合条件的可以对应享受生活补贴、购房补贴、安家补助、工作津贴以及周转住房等政策待遇。

[第 16 条 · 引进人才对应政策待遇的享受资格 · 查看 Lean 形式化](邯郸市传统地方戏剧保护传承条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 引进人才对应政策待遇的享受资格。引进的高校毕业生或高层次人才，符合所申请待遇条件时可以对应享受政策待遇 -/
def introducedTalentCanReceiveBenefit
    (introduced graduate highLevel meetsBenefitConditions : Bool) : Bool :=
  introduced && (graduate || highLevel) && meetsBenefitConditions

theorem introducedHighLevelTalentCanReceiveBenefit :
    introducedTalentCanReceiveBenefit true false true true = true := rfl

example : introducedTalentCanReceiveBenefit true true false true = true := rfl
example : introducedTalentCanReceiveBenefit true false true false = false := rfl
```

</details>

> 第二十九条　本条例自2026年9月1日起施行。

[第 29 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260901 day

theorem boundary : ¬ started 20260831 ∧ started 20260901 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [邯郸市养犬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46)

国家库快照版本 4028abcc612777930161281d0d145e46。

> 第十一条　重点管理区的居民符合下列条件的，每户可以饲养一只符合规定的犬只：
> （一）本市常住人口或一年以上的暂住人口；
> （二）有固定居所且独户居住的；
> （三）具有完全民事行为能力。

[第 11 条 · 重点管理区居民每户饲养一只犬的资格 · 查看 Lean 形式化](邯郸市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区居民每户饲养一只犬的资格。重点管理区居民须为本市常住人口或居住已满一年的暂住人口，有固定居所且独户居住，具有完全民事行为能力，拟饲养犬只符合规定 -/
def mayKeepOneDog (keyArea permanentResident temporaryResident fixedHome separateHousehold
    fullCivilCapacity compliantDog : Bool) (temporaryYears : Nat) : Prop :=
  keyArea = true ∧ (permanentResident = true ∨ (temporaryResident = true ∧ 1 ≤ temporaryYears)) ∧
    fixedHome = true ∧ separateHousehold = true ∧ fullCivilCapacity = true ∧ compliantDog = true

theorem temporaryResidentOneYearThreshold (years : Nat) :
    mayKeepOneDog true false true true true true true years ↔ 1 ≤ years := by
  simp [mayKeepOneDog]

example : mayKeepOneDog true false true true true true true 1 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true false true true true true true 0 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true true false true false true true 0 := by unfold mayKeepOneDog; decide
```

</details>

> 第二十条　盲人饲养导盲犬只、肢体重残人士饲养扶助犬只的，免缴养犬管理服务费。
> 饲养绝育犬只的，从犬只绝育的下年起免缴一年养犬管理服务费。
> 持本人饲养犬只的无害化处理证明再次养犬的，免缴第一年管理服务费。
> 外地犬只进入重点管理区进行临时登记的，免缴养犬管理服务费。

[第 20 条 · 全文 · 查看 Lean 形式化](邯郸市养犬管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。导盲、重残扶助、绝育次年、凭证明复养首年及外地犬临时登记免缴服务费。 -/
def dogFeeWaived20 (blindGuideDog seriouslyDisabledAssistanceDog nextYearAfterSterilization firstYearReplacementWithCertificate externalTemporaryRegistration : Bool) : Bool := blindGuideDog || seriouslyDisabledAssistanceDog || nextYearAfterSterilization || firstYearReplacementWithCertificate || externalTemporaryRegistration
theorem dogFeeWaived20Positive : dogFeeWaived20 false false true false false = true := rfl
example : dogFeeWaived20 false false true false false = true := rfl
example : dogFeeWaived20 false false false false false = false := rfl
```

</details>

> 第二十一条　养犬管理服务费由公安部门养犬管理机构在办理登记或者延续登记时收取，上缴同级财政，实行收支两条线管理，用于养犬管理、狂犬病强制免疫、犬只无害化处理等服务所需经费。

[第 21 条 · 征收职责 · 查看 Lean 形式化](邯郸市养犬管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 征收职责。公安部门养犬管理机构在初次或延续登记时收取应缴费用，上缴同级财政。 -/
def dogFeeCollected21 (policeDogAdministration initialRegistration renewal owesFee : Bool) : Bool := policeDogAdministration && (initialRegistration || renewal) && owesFee
theorem dogFeeCollected21Positive : dogFeeCollected21 true false true true = true := rfl
example : dogFeeCollected21 true false true true = true := rfl
example : dogFeeCollected21 true true false false = false := rfl
```

</details>

> 第二十二条　全市实行犬只狂犬病强制免疫。犬只出生满两个月的，养犬人应当携犬只到当地动物防疫监督机构进行狂犬病的免疫，取得狂犬病检疫免疫证。免疫有效期满前三十日内，养犬人应当送犬只再次进行免疫。
> 犬瘟热、细小病毒、传染性肝炎等其他犬只疫病实行计划免疫。

[第 22 条 · 登记凭证与期限 · 查看 Lean 形式化](邯郸市养犬管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 登记凭证与期限。犬只满两个月触发免疫和取得免疫证的义务，免疫有效期满前30日内再次免疫。 -/
def firstDogCertificateDue22 (monthsOld : Nat) : Bool := decide (2 ≤ monthsOld)
def renewalDue22 (daysUntilExpiry : Nat) : Bool := decide (daysUntilExpiry ≤ 30)
theorem dogCertificateBoundary22 : firstDogCertificateDue22 2 = true := by decide
example : firstDogCertificateDue22 1 = false := by decide
example : renewalDue22 30 = true := by decide
example : renewalDue22 31 = false := by decide
```

</details>

> 第三十一条　除本条例第二十九条、第三十条规定的犬只禁入区域外，任何单位和个人可以决定其经营或者管理的场所禁止携带犬只进入。

[第 31 条 · 单位和个人决定其场所是否禁止携犬进入的权限 · 查看 Lean 形式化](邯郸市养犬管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位和个人决定其场所是否禁止携犬进入的权限。除第二十九、三十条的犬只禁入区域外，单位和个人可以决定禁止携带犬只进入其经营或管理的场所 -/
def maySetVenueDogBan (alreadyInStatutoryBanArea operatesVenue managesVenue : Bool) : Prop :=
  alreadyInStatutoryBanArea = false ∧ (operatesVenue = true ∨ managesVenue = true)

theorem operatorOrManagerMaySetBan (operates manages : Bool) :
    maySetVenueDogBan false operates manages ↔ operates = true ∨ manages = true := by
  simp [maySetVenueDogBan]

example : maySetVenueDogBan false false true := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan false false false := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan true true false := by unfold maySetVenueDogBan; decide
```

</details>

### [邯郸市历史文化名城名镇名村和传统村落保护条例](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61)

索引公布日 2023-10-13，施行日 2023-12-01。

> 第十七条　城乡建设中发现有重要保护价值而且未公布为文物保护单位、未登记为不可移动文物、未确定为历史建筑的建筑物、构筑物，经市、县级建设行政主管部门会同同级文物主管部门初步确认后，可以参照本条例的有关规定要求其所有权人、管理人或者使用权人采取先予保护的措施。
> 市、县级人民政府应当在采取先予保护措施之日起二个月内作出是否为历史建筑的认定。不确定为历史建筑或者未在规定期限内公布确定的，该建筑物、构筑物的所有权人、管理人或者使用权人可以解除保护措施。

[第 17 条 · 先予保护后解除措施 · 查看 Lean 形式化](邯郸市历史文化名城名镇名村和传统村落保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 先予保护后解除措施。所有权人、管理人或者使用权人在不确定为历史建筑或期限内未公布确定时可解除 -/
def interimReleaseAllowed
    (protectedProvisionally eligiblePerson determinedNotHistoric announcedWithinTwoMonths : Bool) :
    Bool :=
  protectedProvisionally && eligiblePerson &&
    (determinedNotHistoric || !announcedWithinTwoMonths)

theorem lateAnnouncementPermitsRelease (determinedNotHistoric : Bool) :
    interimReleaseAllowed true true determinedNotHistoric false = true := by
  simp [interimReleaseAllowed]

example : interimReleaseAllowed true true false true = false := rfl
example : interimReleaseAllowed true false true false = false := rfl
example : interimReleaseAllowed true true true false = true := rfl
```

</details>

> 第三十条　历史建筑实行保护责任人制度。保护责任人按照下列规定确定：
> （一）国有历史建筑的保护责任人为管理人；没有管理人的，其保护责任人为使用权人；管理人、使用权人均不明确的，由所在地县级人民政府确定保护责任人。
> （二）非国有历史建筑的保护责任人为所有权人；所有权人不明的，其保护责任人为使用权人；所有权人、使用权人均不明确的，由所在地县级人民政府确定保护责任人。
> 县级建设行政主管部门应当在历史建筑确定公布之日起三个月内，书面告知保护责任人，并与之签订保护责任书。

[第 30 条 · 历史建筑保护责任人顺位 · 查看 Lean 形式化](邯郸市历史文化名城名镇名村和传统村落保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史建筑保护责任人顺位。国有以管理人优先，非国有以所有权人优先，缺少相应优先主体时由使用权人承担，均不明确时由所在地县级人民政府确定 -/
inductive HistoricBuildingResponsibility where
  | manager
  | owner
  | useRightHolder
  | countyDesignates

def historicBuildingResponsibility
    (stateOwned hasManager hasOwner hasUseRightHolder : Bool) : HistoricBuildingResponsibility :=
  match stateOwned, hasManager, hasOwner, hasUseRightHolder with
  | true, true, _, _ => .manager
  | false, _, true, _ => .owner
  | _, _, _, true => .useRightHolder
  | _, _, _, false => .countyDesignates

theorem managerTakesPriority (hasOwner hasUseRightHolder : Bool) :
    historicBuildingResponsibility true true hasOwner hasUseRightHolder = .manager := by
  cases hasOwner <;> cases hasUseRightHolder <;> rfl

example : historicBuildingResponsibility false true true true = .owner := rfl
example : historicBuildingResponsibility false true false true = .useRightHolder := rfl
example : historicBuildingResponsibility true false true false = .countyDesignates := rfl
```

</details>

### [邯郸市地方立法条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e)

按索引 2026-08-02 公布版本，2026-09-01 施行。

> 第三十九条　列入常务委员会会议议程的法规案，在法规案提交前，未向社会公开征求意见的，经常务委员会会议审议后，法制工作委员会应当将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。

[第 39 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](邯郸市地方立法条例.lean#L13)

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

### [邯郸市城乡规划条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696)

国家库快照版本 4028abcc6127779301612815d0255696。

> 第四十四条　个人新建、扩建、改建房屋应当遵守下列规定:
> （一）屋顶排水朝向本院的，房后可以不留滴水地；双向或者多向排水的，滴水地应在本主地界内；
> （二）房屋的挑廊、阳台、楼梯、台阶以及其他房屋凸出部分必须在本主地界内。
> 退地界距离和相邻建筑间距按市人民政府批准的技术规定执行。

[第 44 条 · 个人新建、扩建、改建房屋时的屋顶排水和用地边界 · 查看 Lean 形式化](邯郸市城乡规划条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 个人新建、扩建、改建房屋时的屋顶排水和用地边界。屋顶朝本院排水时，房后可以不留滴水地。双向或多向排水时，滴水地须在本主地界内，房屋凸出部分始终须在本主地界内，间距依技术规定执行。 -/
def personalHouseBoundaryConditions (drainsInMultipleDirections dripLandWithinBoundary
    projectionsWithinBoundary spacingComplies : Bool) : Prop :=
  (drainsInMultipleDirections = true → dripLandWithinBoundary = true) ∧
    projectionsWithinBoundary = true ∧ spacingComplies = true

theorem outOfBoundsDripLandViolates (projectionsWithinBoundary spacingComplies : Bool) :
    ¬ personalHouseBoundaryConditions true false projectionsWithinBoundary spacingComplies := by
  intro complies
  have dripLandInside : false = true := complies.1 rfl
  cases dripLandInside

example : personalHouseBoundaryConditions true true true true := by
  unfold personalHouseBoundaryConditions
  decide

example : ¬ personalHouseBoundaryConditions false false false true := by
  unfold personalHouseBoundaryConditions
  decide
```

</details>

> 第五十三条　分期实施的建设工程可以分期进行规划核实，但应当在建设工程规划许可证附图中明确分期同步配套建设的基础设施、公共服务设施。同步配套建设的基础设施、公共服务设施，应当与首期建设工程同时竣工。未同时竣工的，城乡规划主管部门不予分期核实。

[第 53 条 · 分期实施工程的分期规划核实 · 查看 Lean 形式化](邯郸市城乡规划条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分期实施工程的分期规划核实。分期核实要求规划许可证附图明确分期同步配套建设的基础设施及公共服务设施，两类配套设施均须与首期工程同时竣工。 -/
def phasedVerificationConditions (isPhased infrastructureIdentified
    publicServicesIdentified infrastructureCompletedWithFirstPhase
    publicServicesCompletedWithFirstPhase : Bool) : Prop :=
  isPhased = true ∧ infrastructureIdentified = true ∧ publicServicesIdentified = true ∧
    infrastructureCompletedWithFirstPhase = true ∧ publicServicesCompletedWithFirstPhase = true

theorem latePublicServicesPrecludePhasedVerification
    (isPhased infrastructureIdentified publicServicesIdentified
      infrastructureCompletedWithFirstPhase : Bool) :
    ¬ phasedVerificationConditions isPhased infrastructureIdentified publicServicesIdentified
      infrastructureCompletedWithFirstPhase false := by
  intro eligible
  have servicesCompleted : false = true := eligible.2.2.2.2
  cases servicesCompleted

example : phasedVerificationConditions true true true true true := by
  unfold phasedVerificationConditions
  decide

example : ¬ phasedVerificationConditions true true false true true := by
  unfold phasedVerificationConditions
  decide
```

</details>

### [邯郸市城市供水用水管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86)

索引公布日 2018-04-12，施行日 2018-05-01。

> 第十条　新安装或者维修后的供水管道及设备，应当进行清洗和消毒，经检验水质合格后，方可供水。

[第 10 条 · 仅表示新装或维修后供水的检验合格前提 · 查看 Lean 形式化](邯郸市城市供水用水管理条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示新装或维修后供水的检验合格前提。新装或者维修后，水质检验合格是恢复或开始供水的必要条件，其他法定前提由参数表示。 -/
def supplyConditionsMet (newlyInstalled repaired passedTest otherConditions : Bool) : Bool :=
  !(newlyInstalled || repaired) || (passedTest && otherConditions)

theorem supply_requires_passing_test (otherConditions : Bool) :
    supplyConditionsMet false true false otherConditions = false := rfl

example : supplyConditionsMet true false true true = true := rfl
example : supplyConditionsMet true false false true = false := rfl
```

</details>

> 第十六条　城市供水工程建设资金，除国家投资外，可以采取地方自筹、利用国内外资金和受益单位共同筹措等多种渠道解决。

[第 16 条 · 城市供水工程建设非国家投资渠道的明示列举 · 查看 Lean 形式化](邯郸市城市供水用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市供水工程建设非国家投资渠道的明示列举。国家投资之外，列举地方自筹、利用国内外资金和受益单位共同筹措等渠道 -/
inductive Article16FundingSource where
  | nationalInvestment
  | locallyRaised
  | domesticCapital
  | foreignCapital
  | jointlyRaisedByBeneficiaries

def article16ListedAdditionalSource : Article16FundingSource → Bool
  | .nationalInvestment => false
  | .locallyRaised | .domesticCapital | .foreignCapital | .jointlyRaisedByBeneficiaries =>
      true

def article16AllListedAdditionalSources (sources : List Article16FundingSource) : Bool :=
  sources.all article16ListedAdditionalSource

theorem article16_local_and_beneficiary_funding (sources : List Article16FundingSource) :
    article16AllListedAdditionalSources
      (.locallyRaised :: .jointlyRaisedByBeneficiaries :: sources) =
        article16AllListedAdditionalSources sources := by
  simp [article16AllListedAdditionalSources, article16ListedAdditionalSource]

example : article16AllListedAdditionalSources [.locallyRaised, .foreignCapital] = true := by
  decide

example : article16AllListedAdditionalSources [.locallyRaised, .nationalInvestment] =
    false := by
  decide
```

</details>

> 第二十二条　城市供水企业对居民用水应当达到结算水表一户一表、水表出户、向最终用户收费的给水要求。
> 不具备条件的，由市人民政府制定具体办法逐步予以改造。
> 新建、扩建、改建工程项目中的结算水表须按户外设置进行设计和施工。
> 城市供水企业应当定期查表计量，并以所设的结算水表示值收取水费。结算水表发生故障未影响用水或者由于用户责任造成无法抄表不能准确计量时，按前三个月平均用水量计收水费。

[第 22 条 · 第四款按前三个月平均用水量计费的两种情形 · 查看 Lean 形式化](邯郸市城市供水用水管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款按前三个月平均用水量计费的两种情形。结算水表故障且未影响用水，或者用户责任造成无法抄表且不能准确计量，触发前三个月平均用水量计费规则 -/
def article22ChargeByThreeMonthAverage
    (meterFault waterUseAffected userCausedUnreadability accurateMeasurementImpossible :
      Bool) : Bool :=
  (meterFault && !waterUseAffected) ||
    (userCausedUnreadability && accurateMeasurementImpossible)

theorem article22_disrupted_supply_without_user_fault
    (meterFault accurateMeasurementImpossible : Bool) :
    article22ChargeByThreeMonthAverage meterFault true false accurateMeasurementImpossible =
      false := by
  simp [article22ChargeByThreeMonthAverage]

example : article22ChargeByThreeMonthAverage true false false false = true := by decide
example : article22ChargeByThreeMonthAverage false false true true = true := by decide
example : article22ChargeByThreeMonthAverage true true false true = false := by decide
example : article22ChargeByThreeMonthAverage false false true false = false := by decide
```

</details>

### [邯郸市城市供热用热条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b)

索引公布日 2025-08-01，施行日 2025-10-01。

> 第二十四条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户要求整个供热期暂停供热或者恢复用热的，应当在供热开始之日起三十日前到供热单位办理相应手续，供热单位应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。

[第 24 条 · 整个供热期暂停或恢复的办理条件 · 查看 Lean 形式化](邯郸市城市供热用热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 整个供热期暂停或恢复的办理条件。以符合日期顺序的提前天数表示手续办理期限，并分别记录分户关闭能力、两项不影响条件及请求是否涵盖整个供热期 -/
def wholeSeasonHeatRequestEligible
    (separateShutoff otherUsersUnaffected sharedFacilitiesUnaffected wholeSeason : Bool)
    (daysBeforeHeating : Nat) : Prop :=
  separateShutoff = true ∧ otherUsersUnaffected = true ∧ sharedFacilitiesUnaffected = true ∧
  wholeSeason = true ∧ 30 ≤ daysBeforeHeating

theorem wholeSeasonRequestRemainsEligibleEarlier (separate users shared whole : Bool)
    (days earlierDays : Nat) (earlier : days ≤ earlierDays)
    (h : wholeSeasonHeatRequestEligible separate users shared whole days) :
    wholeSeasonHeatRequestEligible separate users shared whole earlierDays := by
  rcases h with ⟨hs, hu, hf, hw, ht⟩
  exact ⟨hs, hu, hf, hw, Nat.le_trans ht earlier⟩

example : wholeSeasonHeatRequestEligible true true true true 30 := by
  unfold wholeSeasonHeatRequestEligible
  decide

example : ¬ wholeSeasonHeatRequestEligible true true true true 29 := by
  unfold wholeSeasonHeatRequestEligible
  decide

example : ¬ wholeSeasonHeatRequestEligible true false true true 40 := by
  unfold wholeSeasonHeatRequestEligible
  decide
```

</details>

> 第三十六条　居民热用户应当按照城市供热期计交热费。
> 非居民热用户有特殊供热需求的，供热期限、用热方式以及热费核算，由供需双方在合同中约定，约定的最高热费不得超过城市供热期热费。

[第 36 条 · 非居民特殊供热合同最高热费 · 查看 Lean 形式化](邯郸市城市供热用热条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 非居民特殊供热合同最高热费。对适用该款的非居民特殊需求，以同一货币单位比较约定的最高热费与城市供热期热费 -/
def specialNonresidentialFeeWithinCap (seasonFee agreedMaximum : Nat) : Prop :=
  agreedMaximum ≤ seasonFee

theorem lowerAgreedMaximumStaysWithinHeatingCap (seasonFee agreedMaximum lowered : Nat)
    (withinCap : specialNonresidentialFeeWithinCap seasonFee agreedMaximum)
    (reduced : lowered ≤ agreedMaximum) :
    specialNonresidentialFeeWithinCap seasonFee lowered :=
  Nat.le_trans reduced withinCap

example : specialNonresidentialFeeWithinCap 1000 1000 := by
  unfold specialNonresidentialFeeWithinCap
  decide

example : ¬ specialNonresidentialFeeWithinCap 1000 1001 := by
  unfold specialNonresidentialFeeWithinCap
  decide
```

</details>

### [邯郸市城市公共汽车客运条例](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b)

索引公布日 2019-08-16，施行日 2019-09-01。

> 第二十七条　运营企业应当在运营站点配置下列服务设施和运营标识：
> （一）在规定位置公布线路票价、站点名称和服务时间；
> （二）在规定位置张贴投诉电话；
> （三）法律、法规规定的其他服务设施和运营标识。

[第 27 条 · 首两项固定站点公示义务 · 查看 Lean 形式化](邯郸市城市公共汽车客运条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首两项固定站点公示义务。在规定位置分别公示线路票价、站点名称、服务时间并张贴投诉电话 -/
def stationPostedInfo (fare name hours complaintPhone : Bool) : Bool :=
  fare && name && hours && complaintPhone

theorem stationComplaintNumberStillRequired (complaintPhone : Bool) :
    stationPostedInfo true true true complaintPhone = complaintPhone := by
  simp [stationPostedInfo]

example : stationPostedInfo true true true true = true := by decide
example : stationPostedInfo true true true false = false := by decide
example : stationPostedInfo true true false true = false := by decide
```

</details>

> 第三十一条　运营车辆因出现故障或者其他原因不能继续行驶时，驾驶员和乘务员应当向乘客说明原因，组织乘客免费转乘同线路的其他运营车辆，后续运营车辆的驾驶员和乘务员不得无故拒载，并及时报告运营企业。

[第 31 条 · 车辆无法续行时说明原因、组织转乘的义务 · 查看 Lean 形式化](邯郸市城市公共汽车客运条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 车辆无法续行时说明原因、组织转乘的义务。无法续行时，驾驶员和乘务员须说明原因并组织乘客免费转乘同线路其他运营车辆，以独立事实表示说明、组织、免费及同线路 -/
def interruptedTripResponse
    (cannotContinue explained arranged freeOfCharge sameRoute : Bool) : Bool :=
  !cannotContinue || (explained && arranged && freeOfCharge && sameRoute)

theorem freeDifferentRouteInsufficient :
    interruptedTripResponse true true true true false = false := by decide

example : interruptedTripResponse true true true true true = true := by decide
example : interruptedTripResponse true true true false true = false := by decide
example : interruptedTripResponse false false false false false = true := by decide
```

</details>

### [邯郸市城市市容和环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8)

索引公布日 2018-04-12，施行日 2018-05-01。

> 第七条　环境卫生专业规划由城乡规划行政主管部门审查并报县级以上人民政府批准后纳入城乡总体规划。

[第 7 条 · 环境卫生专业规划纳入城乡总体规划的前置程序 · 查看 Lean 形式化](邯郸市城市市容和环境卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生专业规划纳入城乡总体规划的前置程序。须经城乡规划行政主管部门审查，并报县级以上人民政府批准 -/
def sanitationPlanPrerequisites (planningReview governmentApproval : Bool)
    (governmentAtLeastCounty : Bool) : Bool :=
  planningReview && governmentApproval && governmentAtLeastCounty

theorem sanitationPlan_approvalAloneInsufficient (governmentAtLeastCounty : Bool) :
    sanitationPlanPrerequisites false true governmentAtLeastCounty = false := by
  simp [sanitationPlanPrerequisites]

example : sanitationPlanPrerequisites true true true = true := by decide
example : sanitationPlanPrerequisites true true false = false := by decide
```

</details>

> 第三十四条　户外广告设施不得闲置，闲置的应当无偿用公益广告内容覆盖。公益广告的内容由城市管理行政主管部门会同有关部门确定。

[第 34 条 · 闲置户外广告设施的公益广告覆盖 · 查看 Lean 形式化](邯郸市城市市容和环境卫生条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闲置户外广告设施的公益广告覆盖。设施闲置时须无偿覆盖公益广告，内容由城市管理行政主管部门会同有关部门确定 -/
def adFacilityCoverageComplies (idle freePublicInterestCover contentJointlyDetermined : Bool) :
    Bool :=
  !idle || (freePublicInterestCover && contentJointlyDetermined)

theorem adFacility_idleRequiresJointContentDetermination (freePublicInterestCover : Bool) :
    adFacilityCoverageComplies true freePublicInterestCover false = false := by
  simp [adFacilityCoverageComplies]

example : adFacilityCoverageComplies true true true = true := by decide
example : adFacilityCoverageComplies true false true = false := by decide
example : adFacilityCoverageComplies false false false = true := by decide
```

</details>

### [邯郸市城市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3)

索引公布日 2018-04-12，施行日 2018-05-01。

> 第二十条　直接向城市排水管理单位缴纳污水处理费的排水户应当与城市排水管理单位实行数据联网，并按规定时限，如实填报取水量数据。
> 代征污水处理费的部门或者单位应当与城市排水管理单位实行数据联网，实现信息共享；并按规定时限，如实填报用水量和收费数据。

[第 20 条 · 两类污水处理费填报主体的要求 · 查看 Lean 形式化](邯郸市城市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类污水处理费填报主体的要求。直接缴费排水户须联网并如实按时填报取水量，代征部门或者单位须联网共享信息并如实按时填报用水量和收费数据 -/
inductive FeeReportingRole where
  | directPayer
  | collector

def feeReportingCompliant (role : FeeReportingRole)
    (networked sharing timelyAccurateIntake timelyAccurateUsage timelyAccurateFees : Bool) : Bool :=
  networked && (match role with
    | .directPayer => timelyAccurateIntake
    | .collector => sharing && timelyAccurateUsage && timelyAccurateFees)

theorem collectorRequiresFeeData (networked sharing intake usage : Bool) :
    feeReportingCompliant .collector networked sharing intake usage false = false := by
  simp [feeReportingCompliant]

example : feeReportingCompliant .directPayer true false true false false = true := rfl
example : feeReportingCompliant .collector true true false true false = false := rfl
```

</details>

> 第二十二条　在再生水管网覆盖范围内的单位和个人，具备再生水使用条件的，下列用水应当优先使用再生水：
> （一）城市绿化、道路清扫和观赏性景观、湿地等环境用水；
> （二）钢铁、电力、化工等高耗水企业生产用水；
> （三）车辆冲洗、建筑施工等其它生产生活非饮用水。

[第 22 条 · 列举用途的再生水优先义务 · 查看 Lean 形式化](邯郸市城市排水与污水处理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举用途的再生水优先义务。在再生水管网覆盖范围内且具备使用条件的单位和个人，对列举的非饮用水用途优先使用再生水 -/
inductive WaterUse where
  | environmental
  | waterIntensiveProduction
  | otherListedNonpotable
  | outsideListedUses

def reclaimedWaterPriority (covered usable : Bool) (use : WaterUse) : Bool :=
  covered && usable && (match use with
    | .outsideListedUses => false
    | _ => true)

theorem priorityRequiresUsability (covered : Bool) (use : WaterUse) :
    reclaimedWaterPriority covered false use = false := by
  simp [reclaimedWaterPriority]

example : reclaimedWaterPriority true true .environmental = true := rfl
example : reclaimedWaterPriority true false .waterIntensiveProduction = false := rfl
```

</details>

### [邯郸市城市更新条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403)

索引公布日 2026-06-06，施行日 2026-07-01。

> 第十一条　市住房城乡建设部门会同市自然资源和规划等有关部门组织开展市级城市体检评估工作。市级城市体检评估范围包括丛台区、复兴区、邯山区、邯郸经济技术开发区、冀南新区。峰峰矿区、永年区、肥乡区和其他县（市）住房城乡建设部门会同同级自然资源和规划等有关部门组织开展本辖区的城市体检评估工作。城市体检评估成果报本级人民政府批准后应用。
> 城市体检评估成果是市、县（市、区）编制城市更新专项规划和片区策划方案、制定年度实施计划、优化调整城市更新项目库等城市更新工作的重要依据。

[第 11 条 · 第一款市级评估地域及成果应用批准条件 · 查看 Lean 形式化](邯郸市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款市级评估地域及成果应用批准条件。列举的五区纳入市级评估，成果应用前须获本级人民政府批准。 -/
inductive AssessmentArea where
  | congtai | fuxing | hanshan | economicDevelopment | jinanNewArea | other
  deriving DecidableEq

def municipalAssessmentArea : AssessmentArea → Bool
  | .congtai | .fuxing | .hanshan | .economicDevelopment | .jinanNewArea => true
  | .other => false

def municipalResultsApplicable (area : AssessmentArea) (cityApproved : Bool) : Bool :=
  municipalAssessmentArea area && cityApproved

theorem municipal_use_requires_city_approval {area approved}
    (h : municipalResultsApplicable area approved = true) :
    municipalAssessmentArea area = true ∧ approved = true := by
  unfold municipalResultsApplicable at h
  cases ha : municipalAssessmentArea area <;> cases approved <;> simp_all

example : municipalResultsApplicable .economicDevelopment true = true := rfl

example : municipalResultsApplicable .jinanNewArea false = false := rfl

example : municipalResultsApplicable .other true = false := rfl
```

</details>

> 第十三条　县级人民政府确定的城市更新主管部门组织划定本辖区城市更新片区的具体范围，会同有关部门组织编制城市更新片区策划方案。丛台区、复兴区、邯山区、邯郸经济技术开发区、冀南新区的城市更新片区策划方案经市城市更新专家委员会论证及市人民政府批准后实施。峰峰矿区、永年区、肥乡区和其他县（市）的城市更新片区策划方案经同级城市更新专家委员会论证及本级人民政府批准后实施。
> 城市更新片区策划方案应当综合考虑区域发展目标、群众意愿、公共利益、区域现状、社会稳定风险、资金筹措等方面因素，合理确定更新项目、更新总量、规划调整建议、资金测算等有关内容。
> 城市更新片区策划方案可以包含一个或者多个城市更新项目。

[第 13 条 · 第一款专家论证和政府批准程序 · 查看 Lean 形式化](邯郸市城市更新条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专家论证和政府批准程序。列举五区采用市级专家委员会论证和市政府批准；其他条文所列地区采用同级专家委员会论证和本级政府批准。 -/
def renewalPlanProcedure (listedArea cityReview cityApproval
    localReview localApproval : Bool) : Bool :=
  if listedArea then cityReview && cityApproval else localReview && localApproval

theorem listed_area_needs_both_city_steps {cityReview cityApproval localReview localApproval}
    (h : renewalPlanProcedure true cityReview cityApproval localReview localApproval = true) :
    cityReview = true ∧ cityApproval = true := by
  cases cityReview <;> cases cityApproval <;> simp_all [renewalPlanProcedure]

example : renewalPlanProcedure true true true false false = true := rfl

example : renewalPlanProcedure true false true true true = false := rfl

example : renewalPlanProcedure false true true true false = false := rfl
```

</details>

### [邯郸市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968)

索引公布日 2018-12-17，施行日 2018-12-17。

> 第七条　单位、个人投资建设游园、绿地、行道树、片林或者向具有一定规模的城市绿化建设项目捐资数额较大的，城市人民政府应当给予表彰，经城市人民政府同意，投资、捐资的单位或个人可以取得该绿化设施的冠名权，也可以取得在该绿化设施内三至五年的广告经营权。

[第 7 条 · 广告经营权的取得条件 · 查看 Lean 形式化](邯郸市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广告经营权的取得条件。符合投资建设条件或向达到一定规模的项目大额捐资，经市人民政府同意，可以取得三至五年的设施内广告经营权 -/
def mayObtainAdvertisingRight (qualifyingInvestment projectHasRequiredScale
    substantialDonation cityApproved : Bool) (years : Nat) : Bool :=
  (qualifyingInvestment || (projectHasRequiredScale && substantialDonation)) &&
    cityApproved && decide (3 ≤ years ∧ years ≤ 5)

theorem advertisingRightRequiresApproval (investment scale donation : Bool) (years : Nat) :
    mayObtainAdvertisingRight investment scale donation false years = false := by
  simp [mayObtainAdvertisingRight]

example : mayObtainAdvertisingRight false true true true 5 = true := by decide
example : mayObtainAdvertisingRight true false false true 6 = false := by decide
```

</details>

> 第十五条　城市人民政府城市规划行政主管部门对设计达不到本条例第十四条规定绿化标准的工程建设项目，不予办理建设工程规划许可证。
> 城市新建、改建、扩建工程建设项目，完成附属绿化工程建设的时间，不得晚于主体工程竣工后的第二个绿化季节。

[第 15 条 · 附属绿化工程的完成期限 · 查看 Lean 形式化](邯郸市城市绿化条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 附属绿化工程的完成期限。城市新建、改建、扩建工程的附属绿化工程应至迟在主体竣工后的第二个绿化季节完成 -/
def compliesWithGreeningDeadline (coveredUrbanProject : Bool)
    (seasonsAfterMainCompletion : Nat) : Bool :=
  !coveredUrbanProject || decide (seasonsAfterMainCompletion ≤ 2)

theorem secondSeasonIsLastTimelySeason :
    compliesWithGreeningDeadline true 2 = true ∧
    compliesWithGreeningDeadline true 3 = false := by decide

example : compliesWithGreeningDeadline true 1 = true := by decide
example : compliesWithGreeningDeadline true 4 = false := by decide
```

</details>

### [邯郸市基本农田保护管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839)

国家库快照版本 4028abcc612777930161287cba7f3839。

> 第十七条　缴纳占用基本农田保护区耕地造地费标准为：
> （一）三级基本农田缴纳征占土地实际价格的30％至60％；
> （二）二级基本农田缴纳征占土地实际价格的60％至80％；
> （三）一级基本农田缴纳征占土地实际价格的80％至100％。
> 征占土地实际价格是指土地补偿费、安置补助费、地面附着物补偿费、青苗补偿费之和。

[第 17 条 · 造地费的实际价格基数和分级费率 · 查看 Lean 形式化](邯郸市基本农田保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 造地费的实际价格基数和分级费率。实际价格等于四项补偿及补助费用之和；一、二、三级的费率区间依次为80%至100%、60%至80%、30%至60%，均含端点 -/
inductive FarmlandGrade where
  | first | second | third

def actualLandPrice (land resettlement attachments seedlings : Nat) : Nat :=
  land + resettlement + attachments + seedlings

def landCreationRateBounds : FarmlandGrade → Nat × Nat
  | .first => (80, 100)
  | .second => (60, 80)
  | .third => (30, 60)

def feeWithinBounds (grade : FarmlandGrade) (price feeTimes100 : Nat) : Prop :=
  let (low, high) := landCreationRateBounds grade
  low * price ≤ feeTimes100 ∧ feeTimes100 ≤ high * price

theorem eightyPercentAppliesToFirstAndSecondGrades (price : Nat) (positive : 0 < price) :
    feeWithinBounds .first price (80 * price) ∧
    feeWithinBounds .second price (80 * price) ∧
    ¬ feeWithinBounds .third price (80 * price) := by
  simp only [feeWithinBounds, landCreationRateBounds]
  omega

example : feeWithinBounds .second (actualLandPrice 40 20 30 10) 8000 := by
  unfold feeWithinBounds landCreationRateBounds actualLandPrice
  decide
example : ¬ feeWithinBounds .third (actualLandPrice 40 20 30 10) 8000 := by
  unfold feeWithinBounds landCreationRateBounds actualLandPrice
  decide
```

</details>

> 第十八条　不能开垦同等数量和质量的基本农田、又不缴纳占用基本农田保护区耕地造地费的，不予办理建设用地批准手续。

[第 18 条 · 建设用地批准手续的不予办理条件 · 查看 Lean 形式化](邯郸市基本农田保护管理规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建设用地批准手续的不予办理条件。只有无法开垦同等数量和质量的基本农田且未缴纳造地费时，本条所列障碍成立 -/
def article18ApprovalBar (canMatchQuantity canMatchQuality paidFee : Bool) : Bool :=
  !(canMatchQuantity && canMatchQuality) && !paidFee

theorem paymentRemovesArticle18Bar (quantity quality : Bool) :
    article18ApprovalBar quantity quality true = false := by
  simp [article18ApprovalBar]

example : article18ApprovalBar true false false = true := by decide
example : article18ApprovalBar false false true = false := by decide
example : article18ApprovalBar true true false = false := by decide
```

</details>

### [邯郸市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3)

索引公布日 2021-08-18，施行日 2021-10-01。

> 第八条　市、县（市、区）人民政府可以根据大气污染防治需要，划定高污染燃料禁燃区。高污染燃料禁燃区范围内除集中供热和重点企业原料用煤外，禁止储存、销售和使用高污染燃料。

[第 8 条 · 第八条第二句 · 查看 Lean 形式化](邯郸市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条第二句。高污染燃料禁燃区内，集中供热和重点企业原料用煤是储存、销售和使用高污染燃料禁令的列明例外。 -/
def highPollutionFuelProhibition8 (inDesignatedZone highPollutionFuel
    storageSaleOrUse centralHeating coalAsKeyEnterpriseInput : Bool) : Bool :=
  inDesignatedZone && highPollutionFuel && storageSaleOrUse &&
    !(centralHeating || coalAsKeyEnterpriseInput)

theorem listedFuelExceptionRemovesArticle8Prohibition (centralHeating coalAsKeyEnterpriseInput : Bool)
    (exceptionApplies : (centralHeating || coalAsKeyEnterpriseInput) = true) :
    highPollutionFuelProhibition8 true true true centralHeating coalAsKeyEnterpriseInput = false := by
  simp [highPollutionFuelProhibition8, exceptionApplies]

example : highPollutionFuelProhibition8 true true true false false = true := rfl
example : highPollutionFuelProhibition8 true true true false true = false := rfl
example : highPollutionFuelProhibition8 false true true false false = false := rfl
```

</details>

> 第二十五条　冀南新区、邯郸经济技术开发区管委会根据本条例规定，负责托管区域内大气污染防治工作。

[第 25 条 · 第二十五条 · 查看 Lean 形式化](邯郸市大气污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条。冀南新区、邯郸经济技术开发区管委会依本条例分别负责各自托管区域内的大气污染防治工作。 -/
inductive PollutionAuthority25 where
  | jinanNewArea | handanDevelopmentZone | other

def entrustedPollutionRemit25 (authority : PollutionAuthority25)
    (insideOwnEntrustedArea workIsAirPollutionPrevention : Bool) : Bool :=
  let listedAuthority := match authority with
    | .jinanNewArea | .handanDevelopmentZone => true
    | .other => false
  listedAuthority && insideOwnEntrustedArea && workIsAirPollutionPrevention

theorem outsideEntrustedAreaHasNoArticle25Remit (authority : PollutionAuthority25)
    (workIsAirPollutionPrevention : Bool) :
    entrustedPollutionRemit25 authority false workIsAirPollutionPrevention = false := by
  cases authority <;> rfl

example : entrustedPollutionRemit25 .jinanNewArea true true = true := rfl
example : entrustedPollutionRemit25 .handanDevelopmentZone true false = false := rfl
example : entrustedPollutionRemit25 .other true true = false := rfl
```

</details>

### [邯郸市妇女权益保障条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第八条　市、县（市、区）、乡（镇）人民代表大会在换届选举时，妇女代表候选人的比例不得低于候选人总数的百分之二十五，并采取措施逐步提高妇女代表的比例。
> 居民委员会、村民委员会中应当有适当数量的女性成员。居民代表会议、村民代表会议中妇女代表应当占适当比例。
> 企业事业单位职工代表大会中的女代表比例应当与本单位的女职工比例相适应。

[第 8 条 · 地方人大换届选举 · 查看 Lean 形式化](邯郸市妇女权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方人大换届选举。妇女候选人须占候选人总数至少四分之一 -/
def meetsWomenCandidateQuota (women total : Nat) : Bool :=
  (0 < total) && (women ≤ total) && (total ≤ 4 * women)

theorem women_candidates_meet_quarter_threshold (women total : Nat)
    (h : meetsWomenCandidateQuota women total = true) : total ≤ 4 * women := by
  simp [meetsWomenCandidateQuota] at h
  exact h.2

example : meetsWomenCandidateQuota 3 12 = true := by decide
example : meetsWomenCandidateQuota 3 13 = false := by decide
```

</details>

> 第十四条　每年3月8日国际劳动妇女节，国家机关、社会团体、企业事业单位和其他组织应当安排妇女放假半天。女职工较多的，可以安排调休。

[第 14 条 · 妇女节半天假与调休 · 查看 Lean 形式化](邯郸市妇女权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 妇女节半天假与调休。适用组织应安排半天假，女职工较多时可以调休 -/
def womensDayLeaveArranged (halfDay manyWomen adjustedLeave : Bool) : Bool :=
  halfDay || (manyWomen && adjustedLeave)

theorem adjusted_leave_requires_large_staff (manyWomen adjustedLeave : Bool)
    (h : womensDayLeaveArranged false manyWomen adjustedLeave = true) :
    manyWomen = true ∧ adjustedLeave = true := by
  simpa [womensDayLeaveArranged] using h

example : womensDayLeaveArranged false true true = true := by decide
example : womensDayLeaveArranged false false true = false := by decide
```

</details>

> 第十七条　妇女对夫妻共有财产享有知情权，有权了解由男方管理的共有财产的状况。
> 夫妻一方持结婚证或者户口本等证明夫妻关系的有效证件和本人身份证，可以向市场主体登记机关、不动产登记机构、车辆管理部门等申请查询另一方的财产状况，有关部门或者单位应当受理，并且出具相关书面材料。

[第 17 条 · 夫妻一方查询另一方财产 · 查看 Lean 形式化](邯郸市妇女权益保障条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 夫妻一方查询另一方财产。出示有效夫妻关系证件及本人身份证后，相关部门应受理并出具书面材料 -/
def spousePropertyQueryDocuments (marriageCertificate householdRegister
    otherValidProof ownId : Bool) : Bool :=
  (marriageCertificate || householdRegister || otherValidProof) && ownId

theorem marriage_certificate_and_id_qualify (householdRegister otherValidProof : Bool) :
    spousePropertyQueryDocuments true householdRegister otherValidProof true = true := by
  simp [spousePropertyQueryDocuments]

example : spousePropertyQueryDocuments false true false true = true := by decide
example : spousePropertyQueryDocuments true true true false = false := by decide
```

</details>

### [邯郸市学校安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d)

国家库快照版本 4028abcc6127779301612815c8dc568d。

> 第四条　各级人民政府对本行政区域内学校的安全工作负有领导、协调、监督、检查的职责，应当将学校安全工作纳入社会治安综合治理和安全生产目标责任制；对在学校安全工作中成绩显著或做出突出贡献的单位和个人，应当给予表彰、奖励。

[第 4 条 · 学校安全工作表彰奖励 · 查看 Lean 形式化](邯郸市学校安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校安全工作表彰奖励。成绩显著或贡献突出任一条件触发政府表彰奖励义务 -/
def recognitionRequired (significantAchievement outstandingContribution : Bool) : Bool :=
  significantAchievement || outstandingContribution

theorem outstandingContributionSuffices (significantAchievement : Bool) :
    recognitionRequired significantAchievement true = true := by
  cases significantAchievement <;> rfl

example : recognitionRequired true false = true := rfl
example : recognitionRequired false false = false := rfl
```

</details>

> 第十二条　学校每学期放假后第一周为安全工作隐患排查周；学校每学期开学后第一周和放假前最后一周为安全教育宣传周。

[第 12 条 · 全文 · 查看 Lean 形式化](邯郸市学校安全管理条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。开学后第一周及放假前最后一周为安全教育宣传周。 -/
def safetyEducationWeek12 (firstWeekAfterReturn lastWeekBeforeHoliday : Bool) : Bool := firstWeekAfterReturn || lastWeekBeforeHoliday
theorem safetyEducationWeek12Positive : safetyEducationWeek12 false true = true := rfl
example : safetyEducationWeek12 false true = true := rfl
example : safetyEducationWeek12 false false = false := rfl
def hazardInspectionWeek12 (isHoliday : Bool) (weekAfterHolidayStart : Nat) : Bool :=
  isHoliday && decide (weekAfterHolidayStart = 1)
example : hazardInspectionWeek12 true 1 = true := by decide
example : hazardInspectionWeek12 true 2 = false := by decide
```

</details>

> 第二十五条　在学校校园和周边50米范围内不得从事易燃、易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用活动，以及设立其他可能影响学校安全的场所或者设施。

[第 25 条 · 禁止区域 · 查看 Lean 形式化](邯郸市学校安全管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域。校园及周边50米内禁止所列危险活动和设立危及学校安全场所设施。 -/
def prohibitedSchoolVicinity25 (onCampus coveredActivity : Bool) (distance : Nat) : Bool :=
  coveredActivity && (onCampus || decide (distance ≤ 50))
theorem schoolProtectionBoundary25 : prohibitedSchoolVicinity25 false true 50 = true := by decide
example : prohibitedSchoolVicinity25 true true 0 = true := by decide
example : prohibitedSchoolVicinity25 false true 51 = false := by decide
```

</details>

> 第三十九条　学生伤害事故的赔偿责任、范围和标准，依据《中华人民共和国侵权责任法》等有关法律、法规和国家的有关规定确定。

[第 39 条 · 全文 · 查看 Lean 形式化](邯郸市学校安全管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。学生伤害事故的赔偿责任、范围、标准转由有关法律、法规和国家规定确定。 -/
def injuryCompensationReferral39 (studentInjury compensationResponsibility compensationScope compensationStandard : Bool) : Bool := studentInjury && (compensationResponsibility || compensationScope || compensationStandard)
theorem injuryCompensationReferral39Positive : injuryCompensationReferral39 true false false true = true := rfl
example : injuryCompensationReferral39 true false false true = true := rfl
example : injuryCompensationReferral39 false true false false = false := rfl
```

</details>

> 第四十三条　鼓励和提倡学生自愿参加意外伤害保险。学校可以为学生参加意外伤害保险提供便利条件，但不得从中收取任何费用。

[第 43 条 · 学校为学生自愿参保提供便利时的费用 · 查看 Lean 形式化](邯郸市学校安全管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学校为学生自愿参保提供便利时的费用。学校可为学生自愿参加意外伤害保险提供便利，提供便利时不得从中收取费用 -/
def violatesFacilitationFeeRule (schoolFacilitates : Bool) (feeCollected : Nat) : Prop :=
  schoolFacilitates = true ∧ 0 < feeCollected

theorem chargeWhenFacilitatingIsProhibited (feeCollected : Nat) (positive : 0 < feeCollected) :
    violatesFacilitationFeeRule true feeCollected :=
  ⟨rfl, positive⟩

example : violatesFacilitationFeeRule true 1 := by
  unfold violatesFacilitationFeeRule
  decide

example : ¬ violatesFacilitationFeeRule true 0 := by
  unfold violatesFacilitationFeeRule
  decide
```

</details>

### [邯郸市居住证条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第七条　非本市户籍公民到本市居住半年以上，或者本市户籍公民离开常住户口所在地到其他县（市、区）居住半年以上（不含本市市区间跨区居住），具有下列情形之一的，可以在居住地申领居住证：
> （一）合法稳定就业。具体包括：被国家机关、社会团体、事业单位录用或者聘用；与用人单位依法签订劳动合同；从事第二、三产业，并取得营业执照；虽未与用人单位建立劳动关系，但有不低于当地最低生活保障标准的合法经济收入（含养老保险金、退休金、银行存款利息、固定投资收益等）；
> （二）合法稳定住所。具体包括：通过购买、赠与、继承、自建等方式拥有房屋所有权的住房（含银行按揭的商品住房）；暂未取得房屋所有权证或者不动产权证，但具有其他合法手续的住房；政府、单位授权个人使用的保障性住房、单位公产房、公共租赁房、单位集体宿舍；亲属住所、借用租赁他人的房屋等；
> （三）合法连续就读。具体包括：在全日制小学、初级中学、高级中学、中等职业学校、中等师范学校、中等专业学校、特殊学校、技工学校等机构就读，并取得学籍；
> （四）市人民政府规定的其他情况。

[第 7 条 · 只处理在居住地提出居住证申请的条件 · 查看 Lean 形式化](邯郸市居住证条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 只处理在居住地提出居住证申请的条件。将四种资格按可选条件处理，并将本市市区间跨区居住排除在本市户籍分支之外。 -/
def mayApply (months : Nat) (localRegistration movedCounty urbanMove employed housed studying other : Bool) : Bool :=
  decide (6 ≤ months) && (!localRegistration || (movedCounty && !urbanMove)) &&
    (employed || housed || studying || other)

theorem urban_move_excluded (months : Nat) (move e h s o : Bool) :
    mayApply months true move true e h s o = false := by
  simp [mayApply]

example : mayApply 6 false false false false true false false = true := by decide
example : mayApply 5 false false false false true false false = false := by decide
```

</details>

> 第十条　在本市市区居住，具有下列情形之一的，本人及其共同居住生活的配偶、子女、夫妻双方父母等，可以在居住地申请登记常住户口；不选择申请登记常住户口的，可以在居住地申领居住证。
> （一）合法稳定就业；
> （二）合法稳定住所；
> （三）市人民政府规定的其他情况。

[第 10 条 · 市区居民的户口登记与居住证选择 · 查看 Lean 形式化](邯郸市居住证条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市区居民的户口登记与居住证选择。市区居住者满足三项之一时，本人及共同居住生活的相关家属可申请常住户口，未选择登记可申领居住证 -/
def urbanResidenceOptions (urban inCoveredHousehold stableJob stableHome
    otherCityCondition choosesRegistration : Bool) : Bool × Bool :=
  let eligible := urban && inCoveredHousehold && (stableJob || stableHome || otherCityCondition)
  (eligible, eligible && !choosesRegistration)

theorem choosingRegistrationClosesPermitBranch (urban household job home other : Bool) :
    (urbanResidenceOptions urban household job home other true).2 = false := by
  unfold urbanResidenceOptions
  simp

example : urbanResidenceOptions true true false true false false = (true, true) := rfl
example : urbanResidenceOptions true true true false false true = (true, false) := rfl
example : urbanResidenceOptions true true false false false false = (false, false) := rfl
example : urbanResidenceOptions true false true false false false = (false, false) := rfl
```

</details>

> 第二十九条　本市市区、县级市市区及下辖建制镇、县政府驻地镇及其他建制镇，应当以派出所或者社区为单位，在具有归属居委会的实体地址上，设立社区公共户口。
> 对符合申请登记常住户口条件，但无法在实际居住地址落户的迁入人员，可以在社区公共户口落户。
> 在社区公共户口落户的人员与其他具有本地常住户口人员享有同等权益。

[第 29 条 · 社区公共户口的落户条件和同等权益 · 查看 Lean 形式化](邯郸市居住证条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区公共户口的落户条件和同等权益。符合申请登记常住户口条件且无法在实际居住地址落户的迁入人员可在社区公共户口落户，落户人员享有同等权益 -/
def communityRegistrationOptions (movingIn qualifies actualAddressAvailable
    registeredInCommunity : Bool) : Bool × Bool :=
  (movingIn && qualifies && !actualAddressAvailable, registeredInCommunity)

theorem actualAddressLimitsCommunityRegistration (movingIn qualifies registered : Bool) :
    communityRegistrationOptions movingIn qualifies true registered = (false, registered) := by
  unfold communityRegistrationOptions
  simp

example : communityRegistrationOptions true true false false = (true, false) := rfl
example : communityRegistrationOptions true false false false = (false, false) := rfl
example : communityRegistrationOptions true true true false = (false, false) := rfl
example : communityRegistrationOptions true true false true = (true, true) := rfl
```

</details>

> 第三十条　本条例所称本市市区的具体范围是丛台区、邯山区、复兴区、永年区、肥乡区、峰峰矿区以及邯郸经济技术开发区和冀南新区托管的区域。

[第 30 条 · 本市市区范围 · 查看 Lean 形式化](邯郸市居住证条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市市区范围。列入条文点名的八类区域，托管区域按所属开发区或新区记录。 -/
inductive Area where
  | congtai | hanshan | fuxing | yongnian | feixiang | fengfeng
  | developmentZoneManaged | jinanNewAreaManaged | other

def isUrban : Area → Bool
  | .other => false
  | _ => true

theorem managed_areas_included :
    isUrban .developmentZoneManaged = true ∧ isUrban .jinanNewAreaManaged = true :=
  ⟨rfl, rfl⟩

example : isUrban .congtai = true := rfl
example : isUrban .other = false := rfl
```

</details>

### [邯郸市市政设施条例](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f)

索引公布日 2017-12-01，施行日 2018-01-01。

> 第七条　市政设施建设资金采取政府投资和吸收外资、社会各类资本等相结合的多元投资方式，鼓励和支持国内外企业、其他组织以及个人投资建设市政设施，参与市政设施的养护维修。

[第 7 条 · 仅表示建设资金来源的组合 · 查看 Lean 形式化](邯郸市市政设施条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示建设资金来源的组合。政府投资与外资或其他社会资本组合。该定义表示投资方式，不为单一投资项目设定出资比例。 -/
def diverseFunding (government foreignCapital socialCapital : Bool) : Bool :=
  government && (foreignCapital || socialCapital)

theorem public_investment_in_mix (foreignCapital socialCapital : Bool) :
    diverseFunding false foreignCapital socialCapital = false := rfl

example : diverseFunding true false true = true := rfl
example : diverseFunding true false false = false := rfl
```

</details>

> 第十六条　市政设施管理单位对其组织建设和管理的市政设施，按照市政设施的等级、数量及同期养护、维修定额，核定年度养护、维修经费，由市政设施行政主管部门报本级人民政府同意后，列入财政预算。

[第 16 条 · 年度养护维修经费入预算 · 查看 Lean 形式化](邯郸市市政设施条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度养护维修经费入预算。对管理单位组织建设和管理的设施，按规定核定经费后，由行政主管部门报本级人民政府并获同意，列入财政预算 -/
def maintenanceBudgetEntry (unitBuilt unitManaged assessed submitted governmentConsent : Bool) :
    Bool :=
  unitBuilt && unitManaged && assessed && submitted && governmentConsent

theorem budgetEntryRequiresGovernmentConsent (built managed assessed submitted : Bool) :
    maintenanceBudgetEntry built managed assessed submitted false = false := by
  simp [maintenanceBudgetEntry]

example : maintenanceBudgetEntry true true true true true = true := by decide
example : maintenanceBudgetEntry true true true false true = false := by decide
```

</details>

> 第二十一条　市政设施的养护维修工程应当按照规定的期限修复竣工，施工现场应当设置明显标志和安全防护设施，保障行人和车辆交通安全，并且应当符合环境保护及污染防治的相关要求。

[第 21 条 · 仅表示工期及环境合规部分 · 查看 Lean 形式化](邯郸市市政设施条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示工期及环境合规部分。按照规定期限竣工并满足环境保护、污染防治要求。 -/
def maintenanceConditions (completionDay deadline : Nat) (environment pollutionControl : Bool) : Bool :=
  decide (completionDay ≤ deadline) && environment && pollutionControl

theorem late_completion_fails (day deadline : Nat) (environment pollutionControl : Bool)
    (late : deadline < day) : maintenanceConditions day deadline environment pollutionControl = false := by
  simp [maintenanceConditions, Nat.not_le_of_lt late]

example : maintenanceConditions 4 4 true true = true := by decide
example : maintenanceConditions 4 4 true false = false := by decide
```

</details>

> 第二十六条　在城市桥涵安全保护范围内进行基坑挖掘、打桩、地下管道顶进、爆破等施工作业的单位和个人，在施工前应当与市政设施管理单位签订市政设施保护协议，采取安全措施后，方可施工。

[第 26 条 · 仅表示开工前签订保护协议的前提 · 查看 Lean 形式化](邯郸市市政设施条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示开工前签订保护协议的前提。对已经确定受本条约束的施工作业，施工前须与管理单位签订保护协议。 -/
def constructionPrerequisites (agreementSignedBeforeWork otherConditions : Bool) : Bool :=
  agreementSignedBeforeWork && otherConditions

theorem agreement_precedes_construction (otherConditions : Bool) :
    constructionPrerequisites false otherConditions = false := rfl

example : constructionPrerequisites true true = true := rfl
example : constructionPrerequisites false true = false := rfl
```

</details>

> 第三十八条　占用或者挖掘由市政设施行政主管部门管理的城市道路的单位和个人，应当向市政设施行政主管部门交纳城市道路占用费或者城市道路挖掘修复费。
> 城市道路占用费和城市道路挖掘修复费的收费标准，按照省人民政府有关部门制定的标准执行。

[第 38 条 · 城市道路占用费与挖掘修复费的适用 · 查看 Lean 形式化](邯郸市市政设施条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市道路占用费与挖掘修复费的适用。依道路是否由市政设施行政主管部门管理及对应行为，判断该条下各项费用的适用 -/
def cityRoadFees (departmentManaged occupies excavates : Bool) : Bool × Bool :=
  (departmentManaged && occupies, departmentManaged && excavates)

theorem excavationAloneSelectsRestorationFee :
    cityRoadFees true false true = (false, true) := by decide

example : cityRoadFees true true false = (true, false) := by decide
example : cityRoadFees false true true = (false, false) := by decide
```

</details>

### [邯郸市建筑垃圾处置条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679)

索引公布日 2024-10-10，施行日 2024-11-01。

> 第十六条　任何单位和个人不得随意倾倒、抛撒或者堆放建筑垃圾，不得将建筑垃圾混入生活垃圾，不得将危险废物混入建筑垃圾。

[第 16 条 · 建筑垃圾禁止混入规定 · 查看 Lean 形式化](邯郸市建筑垃圾处置条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾禁止混入规定。单位和个人均不得将建筑垃圾混入生活垃圾，也不得将危险废物混入建筑垃圾。 -/
def meetsWasteSeparationRule (constructionInHousehold hazardousInConstruction : Bool) :
    Bool :=
  !constructionInHousehold && !hazardousInConstruction

theorem hazardousMixingSeparatelyBarred (constructionInHousehold : Bool) :
    meetsWasteSeparationRule constructionInHousehold true = false := by
  cases constructionInHousehold <;> decide

example : meetsWasteSeparationRule false false = true := by decide
example : meetsWasteSeparationRule true false = false := by decide
example : meetsWasteSeparationRule false true = false := by decide
```

</details>

> 第二十条　建筑垃圾运输单位运输建筑垃圾时应当随车携带建筑垃圾处置核准文件，并遵守下列规定：
> （一）按照建筑垃圾处置核准文件规定的时间、地点、路线运输和倾倒建筑垃圾，在限行区域内运输的，还需取得公安机关交通管理部门核发的通行证；
> （二）不得带泥、挂泥上路行驶，保持密闭运输，不得沿途丢弃、遗撒建筑垃圾；
> （三）应当确保卫星定位装置正常使用，保持所属车辆运行实时在线。卫星定位装置出现故障时不能保持在线的运输车辆，不得安排其从事建筑垃圾运输经营活动。

[第 20 条 · 建筑垃圾运输随车核准文件及限行通行证 · 查看 Lean 形式化](邯郸市建筑垃圾处置条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾运输随车核准文件及限行通行证。建筑垃圾运输时须随车携带处置核准文件，在限行区域运输还须取得公安机关交通管理部门核发的通行证。 -/
def meetsTransportDocumentRule (approvalOnBoard restrictedArea trafficPermit : Bool) :
    Bool :=
  approvalOnBoard && (!restrictedArea || trafficPermit)

theorem restrictedTransportNeedsBothDocuments (approvalOnBoard trafficPermit : Bool) :
    meetsTransportDocumentRule approvalOnBoard true trafficPermit = true ↔
      approvalOnBoard = true ∧ trafficPermit = true := by
  cases approvalOnBoard <;> cases trafficPermit <;> decide

example : meetsTransportDocumentRule true false false = true := by decide
example : meetsTransportDocumentRule true true false = false := by decide
example : meetsTransportDocumentRule false true true = false := by decide
example : meetsTransportDocumentRule true true true = true := by decide
```

</details>

### [邯郸市志愿服务条例](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7)

索引公布日 2022-04-08，施行日 2022-05-01。

> 第十八条　志愿服务活动的组织者应当做好志愿服务记录，并根据志愿者的需要，以志愿服务记录信息为依据，为志愿者无偿、如实出具志愿服务记录证明。

[第 18 条 · 志愿服务记录与记录证明 · 查看 Lean 形式化](邯郸市志愿服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务记录与记录证明。组织者应做好志愿服务记录。志愿者需要证明时，证明应依据记录并无偿、如实出具。 -/
def volunteerRecordCompliant
    (recorded requested issued basedOnRecord freeOfCharge truthful : Bool) : Bool :=
  recorded && (!requested || (issued && basedOnRecord && freeOfCharge && truthful))

theorem requestedVolunteerCertificateMustBeFree (recorded issued basedOnRecord truthful : Bool) :
    volunteerRecordCompliant recorded true issued basedOnRecord false truthful = false := by
  simp [volunteerRecordCompliant]

example : volunteerRecordCompliant true false false false false false = true := by decide
example : volunteerRecordCompliant true true true true true true = true := by decide
example : volunteerRecordCompliant true true true true true false = false := by decide
```

</details>

> 第二十三条　志愿服务组织不依法记录志愿服务信息或者出具志愿服务记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。

[第 23 条 · 志愿服务记录或证明违法的民政处理 · 查看 Lean 形式化](邯郸市志愿服务条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务记录或证明违法的民政处理。发生不依法记录或出具证明时，民政部门应当警告并责令限期改正。逾期不改正时，应责令限期停止活动，并可以通报。 -/
structure VolunteerRecordResponse where
  warningRequired : Bool
  correctionOrderRequired : Bool
  suspensionOrderRequired : Bool
  noticePermitted : Bool
  deriving DecidableEq

def volunteerRecordResponse
    (unlawfulRecording unlawfulCertification uncorrectedAfterDeadline : Bool) : VolunteerRecordResponse :=
  let violation := unlawfulRecording || unlawfulCertification
  let escalated := violation && uncorrectedAfterDeadline
  ⟨violation, violation, escalated, escalated⟩

theorem volunteerRecordViolationBeforeEscalation
    (unlawfulRecording unlawfulCertification : Bool)
    (violation : (unlawfulRecording || unlawfulCertification) = true) :
    volunteerRecordResponse unlawfulRecording unlawfulCertification false =
      ⟨true, true, false, false⟩ := by
  simp [volunteerRecordResponse, violation]

example : volunteerRecordResponse false true true = ⟨true, true, true, true⟩ := by decide
example : volunteerRecordResponse true false false = ⟨true, true, false, false⟩ := by decide
example : volunteerRecordResponse false false true = ⟨false, false, false, false⟩ := by decide
```

</details>

### [邯郸市文物保护管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f)

国家库快照版本 4028abcc612777930161286985eb281f。

> 第十一条　对外开放的文物单位，按门票收入总额的一定比例上缴市文物行政管理部门，用于文物保护、维修、奖励等。占用文物保护单位或者利用文物受益的部门，向当地文物行政管理部门缴纳一定数量的文物使用补偿费。具体办法由市文物行政管理部门会同财政部门制定。

[第 11 条 · 门票收入上缴与文物使用补偿费 · 查看 Lean 形式化](邯郸市文物保护管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 门票收入上缴与文物使用补偿费。对外开放的文物单位按门票收入总额的一定比例上缴市文物行政管理部门；占用文物保护单位或利用文物受益的部门向当地文物行政管理部门缴纳补偿费 -/
def culturalPaymentDuties (openToPublic occupiesProtectedSite benefitsFromUse : Bool) :
    Bool × Bool :=
  (openToPublic, occupiesProtectedSite || benefitsFromUse)

theorem occupationTriggersCompensationWithoutPublicAccess (benefitsFromUse : Bool) :
    culturalPaymentDuties false true benefitsFromUse = (false, true) := by
  simp [culturalPaymentDuties]

example : culturalPaymentDuties true false true = (true, true) := by decide
example : culturalPaymentDuties false false false = (false, false) := by decide
```

</details>

> 第二十四条　违反本规定第六条、第七条、第九条、第十三条规定，对文物造成损害的，由文物行政管理部门责令停止破坏行为，赔偿损失，并处一万元至五万元罚款。

[第 24 条 · 列举条文违法致文物损害的罚款 · 查看 Lean 形式化](邯郸市文物保护管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举条文违法致文物损害的罚款。违反第六、七、九、十三条之一并造成文物损害时，适用一万元至五万元的罚款区间 -/
def withinHeritageFineRule (article : Nat) (causesDamage : Bool) (yuan : Nat) : Prop :=
  article ∈ ([6, 7, 9, 13] : List Nat) ∧
    causesDamage = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem heritageFineNeedsDamageAndStatutoryAmount (article yuan : Nat)
    (causesDamage : Bool) (h : withinHeritageFineRule article causesDamage yuan) :
    causesDamage = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000 :=
  h.2

example : withinHeritageFineRule 7 true 10000 := by
  unfold withinHeritageFineRule
  decide
example : ¬ withinHeritageFineRule 8 true 10000 := by
  unfold withinHeritageFineRule
  decide
example : ¬ withinHeritageFineRule 13 true 50001 := by
  unfold withinHeritageFineRule
  decide
```

</details>

### [邯郸市新型墙体材料与建筑保温材料促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962)

国家库快照版本 4028abcc61277793016128078daa4962。

> 第十一条
> 市墙体材料革新建筑节能管理机构应当建立新型墙体材料与建筑保温材料应用的诚信档案。记录以下信息，并定期向社会公布监督检查的结果。
> （一）建设项目的建设、设计、施工、监理单位的企业基本信息；
> （二）建设项目所使用新型墙体材料与建筑保温材料的生产、经营单位的企业基本信息；
> （三）监督检查、违法行为查处情况；
> （四）其他与诚信档案管理有关的信息。
> 建设单位应当在使用新型墙体材料和建筑保温材料前统一报送前款第（一）项、第（二）项规定的信息，并对其真实性、准确性负责。
> 前款第（一）项、第（二）项规定的单位生产、销售、使用伪劣新型墙体材料和建筑保温材料，情节严重的，除依法给予行政处罚外，两年内不得参与政府采购、工程招投标，不得授予荣誉称号。

[第 11 条 · 诚信档案资料报送 · 查看 Lean 形式化](邯郸市新型墙体材料与建筑保温材料促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 诚信档案资料报送。建设单位在使用相关材料前统一报送第（一）项、第（二）项企业基本信息，并对真实性与准确性负责。 -/
def meetsProjectReportingRequirements
    (beforeUse consolidated projectUnits materialSuppliers truthful accurate : Bool) :
    Bool :=
  beforeUse && consolidated && projectUnits && materialSuppliers && truthful && accurate

theorem complete_project_report :
    meetsProjectReportingRequirements true true true true true true = true := by decide

example : meetsProjectReportingRequirements true true true false true true = false := by decide
example : meetsProjectReportingRequirements false true true true true true = false := by decide
example : meetsProjectReportingRequirements true true true true true false = false := by decide
```

</details>

> 第十六条　 违反本条例第十三条规定的，由市、县级商品房销售行政主管部门责令房地产开发企业限期改正；逾期未改正的，处交付使用的房屋销售总额2%以下的罚款。

[第 16 条 · 商品房销售节能信息的责令改正与罚款 · 查看 Lean 形式化](邯郸市新型墙体材料与建筑保温材料促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商品房销售节能信息的责令改正与罚款。违反第十三条即责令限期改正，逾期未改正适用交付使用房屋销售总额百分之二的罚款上限。 -/
def correctionOrderRequired (violatesArticle13 : Bool) : Bool :=
  violatesArticle13

def withinArticle16FineLimit (violatesArticle13 overdueUncorrected : Bool)
    (deliveredSales fine : Nat) : Prop :=
  violatesArticle13 = true ∧ overdueUncorrected = true ∧
    100 * fine ≤ 2 * deliveredSales

theorem fine_at_two_percent (units : Nat) :
    withinArticle16FineLimit true true (50 * units) units := by
  unfold withinArticle16FineLimit
  exact ⟨rfl, rfl, by omega⟩

example : withinArticle16FineLimit true true 1000 20 := by
  unfold withinArticle16FineLimit
  decide
example : ¬ withinArticle16FineLimit true true 1000 21 := by
  unfold withinArticle16FineLimit
  decide
example : ¬ withinArticle16FineLimit true false 1000 20 := by
  unfold withinArticle16FineLimit
  decide
```

</details>

### [邯郸市村庄建设条例](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c)

索引公布日 2018-03-29，施行日 2018-06-01。

> 第二十一条　村庄主要街道应当布局合理，进出畅通，路面硬化并且同步建设排水管网或者沟（渠）。推广使用防滑、渗水材料或者当地特色材料建设道路和便道。
> 村庄应当利用道路周边、空余场地，适当规划建设公共停车场或者停车泊位。

[第 21 条 · 村庄主要街道和同步排水 · 查看 Lean 形式化](邯郸市村庄建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄主要街道和同步排水。主要街道须布局合理、进出畅通、路面硬化，且同步建设排水管网或者沟渠。 -/
def mainStreetReady (layout access hardened synchronousPipe synchronousChannel : Bool) : Bool :=
  layout && access && hardened && (synchronousPipe || synchronousChannel)

theorem mainStreetRequiresSynchronousDrainage (layout access hardened : Bool) :
    mainStreetReady layout access hardened false false = false := by
  simp [mainStreetReady]

example : mainStreetReady true true true false true = true := rfl
example : mainStreetReady true true true false false = false := rfl
```

</details>

> 第二十八条　村庄建设电力、照明和广播、电视、电话、网络、邮政等公共电力、通信设施，应当保证设施齐全，信号通畅，线路架设规范、安全有序。

[第 28 条 · 村庄公共电力与通信设施 · 查看 Lean 形式化](邯郸市村庄建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村庄公共电力与通信设施。设施齐全、信号通畅、线路架设规范和安全有序均为建设要求。 -/
def publicUtilityReady (complete signal compliant safeAndOrderly : Bool) : Bool :=
  complete && signal && compliant && safeAndOrderly

theorem publicUtilityRequiresCompliantLines (complete signal safeAndOrderly : Bool) :
    publicUtilityReady complete signal false safeAndOrderly = false := by
  simp [publicUtilityReady]

example : publicUtilityReady true true true true = true := rfl
example : publicUtilityReady true true false true = false := rfl
```

</details>

### [邯郸市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第九条　气象主管机构应当组织对下列规划和建设项目进行以气象灾害风险评估为重点的气候可行性论证：
> （一）国土空间规划、重点领域或者区域发展建设规划；
> （二）重大基础设施、公共工程和大型工程建设项目；
> （三）重大区域性经济开发、区域农业农村结构调整建设项目；
> （四）大型太阳能、风能等气候资源开发利用建设项目；
> （五）其他依法应当进行气候可行性论证的规划和建设项目。

[第 9 条 · 规划和建设项目的气候可行性论证 · 查看 Lean 形式化](邯郸市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划和建设项目的气候可行性论证。气象主管机构应对列举或依法应论证的规划和建设项目组织以气象灾害风险评估为重点的气候可行性论证 -/
inductive ClimateAssessmentCategory where
  | specifiedPlanning | majorInfrastructureOrPublicOrLargeProject
  | specifiedRegionalDevelopmentOrAgriculturalAdjustment
  | largeClimateResourceDevelopment | other

def organizeClimateAssessment (category : ClimateAssessmentCategory)
    (otherwiseRequiredByLaw : Bool) : Bool :=
  match category with
  | .other => otherwiseRequiredByLaw
  | _ => true

theorem assessment_for_major_projects_or_other_legal_case (legalRequirement : Bool) :
    organizeClimateAssessment .majorInfrastructureOrPublicOrLargeProject legalRequirement =
      true ∧ organizeClimateAssessment .other legalRequirement = legalRequirement :=
  ⟨rfl, rfl⟩

example : organizeClimateAssessment .largeClimateResourceDevelopment false = true := rfl
example : organizeClimateAssessment .other false = false := rfl
example : organizeClimateAssessment .other true = true := rfl
```

</details>

> 第二十条　广播电台、电视台应当每天在固定时段播出由气象主管机构所属的气象台（站）制作的天气预报节目，变更播出时间应征得有关气象台（站）的同意。

[第 20 条 · 广播电台和电视台的天气预报播出时段 · 查看 Lean 形式化](邯郸市气象灾害防御条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广播电台和电视台的天气预报播出时段。广播电台和电视台应每天定时播出指定气象台站制作的天气预报，变更播出时间须经有关气象台站同意 -/
def forecastBroadcastComplies
    (broadcastDaily producedByDesignatedStation changedSlot stationConsent : Bool) : Bool :=
  broadcastDaily && producedByDesignatedStation && (!changedSlot || stationConsent)

theorem changed_forecast_slot_complies_iff_station_consents (consent : Bool) :
    forecastBroadcastComplies true true true consent = true ↔ consent = true := by
  rfl

example : forecastBroadcastComplies true true false false = true := rfl
example : forecastBroadcastComplies true true true false = false := rfl
example : forecastBroadcastComplies true false true true = false := rfl
```

</details>

### [邯郸市水利工程管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817)

国家库快照版本 4028abcc61277793016128697cc42817。

> 第九条　县级以上人民政府水行政主管部门批准兴建的塘坝、水池、排灌站、渠道、机井等小型水利工程，由工程所在地的乡（镇）人民政府根据实际需要，划定管理范围和安全保护范围，并报县（市）、区人民政府水行政主管部门备案，任何单位和个人不得随意侵占、毁坏。

[第 9 条 · 小型水利工程划界备案 · 查看 Lean 形式化](邯郸市水利工程管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型水利工程划界备案。县级以上人民政府水行政主管部门批准兴建的小型工程由所在地乡镇政府划定管理范围及安全保护范围，并向县级水行政主管部门备案 -/
def smallWorksProcedureComplete
    (smallWorks countyWaterAuthorityApproved : Bool)
    (townshipSetManagementBoundary townshipSetProtectionBoundary filedWithCountyWaterAuthority : Bool) :
    Bool :=
  !(smallWorks && countyWaterAuthorityApproved) ||
    (townshipSetManagementBoundary && townshipSetProtectionBoundary && filedWithCountyWaterAuthority)

theorem demarcationWithoutFilingIsIncomplete :
    smallWorksProcedureComplete true true true true false = false := by
  decide

example : smallWorksProcedureComplete true true true true true = true := by decide
example : smallWorksProcedureComplete true true true false true = false := by decide
```

</details>

> 第十九条　县（市）、区、乡（镇）人民政府要加强对小型农田水利工程设施的管理，定期组织检查、维修和养护，保证农田灌溉和防洪排涝的需要。

[第 19 条 · 全文 · 查看 Lean 形式化](邯郸市水利工程管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。县市区乡镇定期组织检查、维修及养护小型农田水利设施。 -/
def irrigationFacilityDuty19 (countyCity district township smallFarmlandWorks inspection repair maintenance : Bool) : Bool := (countyCity || district || township) && smallFarmlandWorks && inspection && repair && maintenance
theorem irrigationFacilityDuty19Positive : irrigationFacilityDuty19 false false true true true true true = true := rfl
example : irrigationFacilityDuty19 false false true true true true true = true := rfl
example : irrigationFacilityDuty19 true false false true true true false = false := rfl
```

</details>

> 第二十一条　供水管理按照统一调配，分级管理的原则，实行计划用水，科学用水，节约用水，有偿供水。
> 供水工程管理单位遇水、旱灾害年份，应采取应急工程措施和必要的调控手段，保证城市生活和重点企业的基本用水量，所增加费用，经市政府核定后，由受益单位负担。

[第 21 条 · 第二款新增费用负担 · 查看 Lean 形式化](邯郸市水利工程管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款新增费用负担。灾害年份供水保障措施增加的费用经市政府核定后，由受益单位负担 -/
def beneficiaryBearsAddedCosts
    (addedByDisasterYearSupplyMeasures verifiedByMunicipalGovernment beneficiary : Bool) : Bool :=
  addedByDisasterYearSupplyMeasures && verifiedByMunicipalGovernment && beneficiary

theorem unverifiedCostsDoNotTriggerBeneficiaryPayment :
    beneficiaryBearsAddedCosts true false true = false := by
  decide

example : beneficiaryBearsAddedCosts true true true = true := by decide
example : beneficiaryBearsAddedCosts true true false = false := by decide
```

</details>

### [邯郸市水土保持管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第四条　市和有水土流失的县（市）、区、乡（镇）人民政府要将水土保持工作列为重要职责，实行政府领导任期内的水土保持目标考核制，并将水土保持规划所确定的任务纳入本地国民经济和社会发展计划，安排水土保持专项资金。随着财政收入的增长，专项资金应逐步增加。
> 市和有水土流失防治任务的县（市）、区，其小型农田水利水土保持补助费必须安排百分之二十以上用于水土保持。农业发展基金、以工代赈资金等也应结合水土流失的防治安排和使用。

[第 4 条 · 小型农田水利水土保持补助费 · 查看 Lean 形式化](邯郸市水土保持管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型农田水利水土保持补助费。对市及有水土流失防治任务的县（市）、区，水土保持用途安排额不得低于该补助费的百分之二十 -/
def meetsConservationFundingFloor (subsidy allocation : Nat) : Prop :=
  subsidy ≤ 5 * allocation

theorem oneFifthMeetsFundingFloor (allocation : Nat) :
    meetsConservationFundingFloor (5 * allocation) allocation :=
  Nat.le_refl _

example : meetsConservationFundingFloor 101 21 := by unfold meetsConservationFundingFloor; decide
example : ¬ meetsConservationFundingFloor 101 20 := by unfold meetsConservationFundingFloor; decide
```

</details>

> 第二十一条　因水土流失防治问题发生纠纷，应由当事人协商解决；协商不成的，由辖区或者上一级水行政主管部门负责调解；仍不能解决的，由同级或者上一级人民政府处理。

[第 21 条 · 水土流失防治纠纷处理 · 查看 Lean 形式化](邯郸市水土保持管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水土流失防治纠纷处理。协商成功则止于协商，协商不成进入水行政主管部门调解，调解仍不能解决则由人民政府处理 -/
inductive DisputeStage where
  | negotiation
  | waterDepartmentMediation
  | governmentHandling
  deriving DecidableEq

def disputeStage (negotiationResolved mediationResolved : Bool) : DisputeStage :=
  if negotiationResolved then .negotiation
  else if mediationResolved then .waterDepartmentMediation
  else .governmentHandling

theorem successfulNegotiationEndsDispute (mediationResolved : Bool) :
    disputeStage true mediationResolved = .negotiation := rfl

example : disputeStage false true = .waterDepartmentMediation := by decide
example : disputeStage false false ≠ .waterDepartmentMediation := by decide
```

</details>

### [邯郸市水网建设与保护条例](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4)

索引公布日 2018-04-12，施行日 2018-05-01。

> 第七条　市人民政府水行政主管部门根据年度水源预测可供水量和县（市、区）人民政府水行政主管部门、单位用水需求计划，制订水利年度水量分配方案和调度计划，实施水量统一调度，有关县（市、区）人民政府应当执行。

[第 7 条 · 年度水量分配及调度计划的编制依据 · 查看 Lean 形式化](邯郸市水网建设与保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度水量分配及调度计划的编制依据。市水行政主管部门编制方案及计划时，根据年度预测可供水量和县级水行政主管部门、单位的用水需求计划。 -/
def article7PlanningInputs (annualForecast countyDemand unitDemand : Bool) : Bool :=
  annualForecast && countyDemand && unitDemand

theorem article7_userDemandRequired (annualForecast countyDemand : Bool) :
    article7PlanningInputs annualForecast countyDemand false = false := by
  simp [article7PlanningInputs]

example : article7PlanningInputs true true true = true := by decide
example : article7PlanningInputs true false true = false := by decide
example : article7PlanningInputs false true true = false := by decide
```

</details>

> 第十九条　对城市水系具有管辖权的水网管理单位，须按城市景观建设与管护要求，制定建设规划和具体管理细则，报本级人民政府批准。

[第 19 条 · 城市水系建设规划及管理细则的报批职责 · 查看 Lean 形式化](邯郸市水网建设与保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市水系建设规划及管理细则的报批职责。对城市水系有管辖权的水网管理单位须按照城市景观建设与管护要求制定建设规划及具体管理细则，并报本级政府批准。 -/
def article19CompilationAndSubmission
    (hasJurisdiction followsLandscapeRequirements hasPlan hasRules submittedToSameLevel : Bool) : Bool :=
  !hasJurisdiction ||
    (followsLandscapeRequirements && hasPlan && hasRules && submittedToSameLevel)

theorem article19_submissionAloneInsufficient (landscape plan rules : Bool)
    (missing : plan = false ∨ rules = false) :
    article19CompilationAndSubmission true landscape plan rules true = false := by
  rcases missing with h | h <;> simp [article19CompilationAndSubmission, h]

example : article19CompilationAndSubmission true true true true true = true := by decide
example : article19CompilationAndSubmission true true true true false = false := by decide
example : article19CompilationAndSubmission true false true true true = false := by decide
```

</details>

> 第二十六条　市、县级水网管理单位要在所属危桥、危闸以及河渠危险地段设置明显的警示标志。

[第 26 条 · 全文 · 查看 Lean 形式化](邯郸市水网建设与保护条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市县水网单位须在所属危桥、危闸和危险河渠设明显警示。 -/
def waterNetworkWarning26 (municipalOrCountyManager withinAssignedArea unsafeBridge unsafeGate dangerousCanalReach : Bool) : Bool := municipalOrCountyManager && withinAssignedArea && (unsafeBridge || unsafeGate || dangerousCanalReach)
theorem waterNetworkWarning26Positive : waterNetworkWarning26 true true false false true = true := rfl
example : waterNetworkWarning26 true true false false true = true := rfl
example : waterNetworkWarning26 true false false false true = false := rfl
```

</details>

> 第二十八条　禁止在水网工程保护范围内从事影响水网安全运行的爆破、打井、采石、取土等活动。

[第 28 条 · 范围和禁令 · 查看 Lean 形式化](邯郸市水网建设与保护条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围和禁令。水网工程保护区内禁止从事影响水网安全运行的列举行为。 -/
def waterNetworkActivityBan28 (withinProtectedArea statutoryActivity affectsSafeNetworkOperation : Bool) : Bool := withinProtectedArea && statutoryActivity && affectsSafeNetworkOperation
theorem waterNetworkActivityBan28Positive : waterNetworkActivityBan28 true true true = true := rfl
example : waterNetworkActivityBan28 true true true = true := rfl
example : waterNetworkActivityBan28 true true false = false := rfl
```

</details>

> 第三十三条　水网管理单位要依法建立健全水量、水质监测站点，逐步实现自动测报和远程监控。

[第 33 条 · 全文 · 查看 Lean 形式化](邯郸市水网建设与保护条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。水网单位依法设置水量水质站点并逐步自动测报及远程监控。 -/
def waterMonitoringStations33 (networkManager lawfulStations waterQuantity waterQuality progressiveAutomation : Bool) : Bool := networkManager && lawfulStations && waterQuantity && waterQuality && progressiveAutomation
theorem waterMonitoringStations33Positive : waterMonitoringStations33 true true true true true = true := rfl
example : waterMonitoringStations33 true true true true true = true := rfl
example : waterMonitoringStations33 true true true false true = false := rfl
```

</details>

### [邯郸市水资源管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e)

索引公布日 2020-12-09，施行日 2021-01-01。

> 第十一条　取水单位或者个人的取水申请经审批机关批准后，方可建设取水工程或者设施。承建单位必须在申请取水单位取得取水申请批准文件后，方可按规定施工。

[第 11 条 · 取水工程承建施工 · 查看 Lean 形式化](邯郸市水资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 取水工程承建施工。承建单位施工须以取水申请单位已经取得取水申请批准文件并依规定施工为条件 -/
def contractorMayBuild (approvalDocumentObtained constructionConforms : Bool) : Bool :=
  approvalDocumentObtained && constructionConforms

theorem constructionRequiresApprovalDocument (constructionConforms : Bool) :
    contractorMayBuild false constructionConforms = false := by
  cases constructionConforms <;> decide

example : contractorMayBuild true true = true := by decide
example : contractorMayBuild true false = false := by decide
```

</details>

> 第十六条　纳入计划管理的用水单位应当于每月10日前向水行政主管部门报送上月供水量和实际用水量，水行政主管部门应当按季度对纳入计划管理的用水单位实行考核。

[第 16 条 · 计划管理用水单位月报 · 查看 Lean 形式化](邯郸市水资源管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计划管理用水单位月报。纳入计划管理的用水单位须在每月10日前报送上月供水量及实际用水量 -/
def monthlyReportMeetsRequirement
    (underPlan : Bool) (reportDay : Nat) (suppliedVolume actualVolume : Bool) : Bool :=
  !underPlan || (decide (reportDay < 10) && suppliedVolume && actualVolume)

theorem dayTenMissesDeadline :
    monthlyReportMeetsRequirement true 10 true true = false := by decide

example : monthlyReportMeetsRequirement true 9 true true = true := by decide
example : monthlyReportMeetsRequirement true 9 true false = false := by decide
```

</details>

### [邯郸市消防车通道管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d)

索引公布日 2025-06-05，施行日 2025-08-01。

> 第十五条　未成立业主委员会且未实行物业管理的住宅小区，由属地乡镇人民政府、街道办事处承担本条例第十四条所规定的消防安全职责。
> 已成立业主委员会但未实行物业管理的住宅小区，鼓励通过自治或者委托专门机构、组织承担本条例第十四条所规定的消防安全职责。

[第 15 条 · 第一款住宅小区属地行政职责归属 · 查看 Lean 形式化](邯郸市消防车通道管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款住宅小区属地行政职责归属。以业主委员会成立状态和物业管理状态确定是否触发属地机关职责 -/
def LocalAssignmentApplies (ownersCommittee propertyManagement : Bool) : Prop :=
  ownersCommittee = false ∧ propertyManagement = false

theorem localAssignmentWithoutManagement (ownersCommittee : Bool) :
    LocalAssignmentApplies ownersCommittee false ↔ ownersCommittee = false := by
  simp [LocalAssignmentApplies]

example : LocalAssignmentApplies false false := by unfold LocalAssignmentApplies; decide
example : ¬ LocalAssignmentApplies false true := by unfold LocalAssignmentApplies; decide
```

</details>

> 第十八条　任何单位和个人不得占用、堵塞、封闭消防车通道，不得擅自改变消防车通道用途，不得设置妨碍消防车通行和作业、火灾扑救和应急救援的障碍物。
> 鼓励单位和个人通过12345政务服务便民热线等渠道举报违反本条例的行为。

[第 18 条 · 第二款便民热线举报 · 查看 Lean 形式化](邯郸市消防车通道管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款便民热线举报。条文就违反本条例行为鼓励单位和个人通过便民热线等渠道举报 -/
inductive HotlineReporter where
  | organization
  | individual
  deriving DecidableEq

def EncouragedByHotlineClause (reporter : Option HotlineReporter)
    (isOrdinanceViolation : Bool) : Prop :=
  (reporter = some .organization ∨ reporter = some .individual) ∧ isOrdinanceViolation = true

theorem individualReportingCovered (isOrdinanceViolation : Bool) :
    EncouragedByHotlineClause (some .individual) isOrdinanceViolation ↔
      isOrdinanceViolation = true := by
  simp [EncouragedByHotlineClause]

example : EncouragedByHotlineClause (some .organization) true := by
  unfold EncouragedByHotlineClause
  decide
example : ¬ EncouragedByHotlineClause (some .individual) false := by
  unfold EncouragedByHotlineClause
  decide
```

</details>

### [邯郸市滏阳河管理条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f)

国家库快照版本 4028abcc6127779301612816785d572f。

> 第十二条　滏阳河堤防、工程设施以及经整治后增加的土地等，未经市人民政府水行政主管部门批准，任何单位和个人不得填堵、拆毁或者占用。

[第 12 条 · 滏阳河堤防、工程设施及整治后增加的土地等 · 查看 Lean 形式化](邯郸市滏阳河管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 滏阳河堤防、工程设施及整治后增加的土地等。对列明对象实施填堵、拆毁或占用，缺少市水行政主管部门批准即触发本条禁止 -/
def prohibitedWithoutRiverApproval
    (coveredObject filling demolition occupation cityWaterAuthorityApproval : Bool) : Bool :=
  coveredObject && (filling || demolition || occupation) && !cityWaterAuthorityApproval

theorem approval_excludesArticle12Prohibition (filling demolition occupation : Bool) :
    prohibitedWithoutRiverApproval true filling demolition occupation true = false := by
  cases filling <;> cases demolition <;> cases occupation <;> decide

example : prohibitedWithoutRiverApproval true false false true false = true := by decide
example : prohibitedWithoutRiverApproval false false false true false = false := by decide
```

</details>

> 第十三条　滏阳河河道的管理范围包括：
> 有堤防河段河道的管理范围为两岸堤防、堤防之间的水域、滩地，以及从堤防外堤脚向外延伸30米，市中心城区河段从堤防外堤脚向外延伸50米；
> 无堤防河道的管理范围为规划河道内的水域、滩地，以及从规划河道两岸上口边缘向外延伸30米，市中心城区河段从规划河道两岸上口边缘向外延伸50米。
> 安全保护范围为管理范围向外延伸100米。

[第 13 条 · 管理与安全保护距离 · 查看 Lean 形式化](邯郸市滏阳河管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理与安全保护距离。按有无堤防确定测量起点，中心城区从该起点向外50米，其余30米，安全保护范围从管理边缘再延伸100米。 -/
def withinManagedRiver13 (inCoreWaterOrBanks centralCity : Bool) (outwardMeters : Nat) : Bool :=
  inCoreWaterOrBanks || decide (outwardMeters ≤ if centralCity then 50 else 30)
def withinBuffer13 (metersBeyondManagement : Nat) : Bool := decide (metersBeyondManagement ≤ 100)
theorem cityRiverBoundary13 : withinManagedRiver13 false true 50 = true := by decide
example : withinManagedRiver13 false true 51 = false := by decide
example : withinManagedRiver13 false false 30 = true := by decide
example : withinManagedRiver13 false false 31 = false := by decide
example : withinBuffer13 100 = true := by decide
example : withinBuffer13 101 = false := by decide
```

</details>

> 第二十三条　市人民政府水行政主管部门根据滏阳河流域规划、市水中长期供求计划和各用水单位申报的年度用水计划，制定滏阳河年度水量分配方案和调度计划，并负责监督实施。
> 供水工程管理单位遇水、旱灾害年份，应当采取应急工程措施和必要的调控手段，保证城市生活和重点企业的基本用水量。所增加费用，经市人民政府核定后，由受益单位负担。

[第 23 条 · 灾害年份供水增加费用负担 · 查看 Lean 形式化](邯郸市滏阳河管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 灾害年份供水增加费用负担。以水、旱灾害年份的增加费用为范围，受益单位须在市政府核定后负担 -/
def bearsAdditionalWaterSupplyCosts
    (disasterYear extraSupplyCost cityGovernmentVerified beneficiary : Bool) : Bool :=
  disasterYear && extraSupplyCost && cityGovernmentVerified && beneficiary

theorem unverifiedCosts_doNotTriggerBeneficiaryDuty
    (disasterYear extraSupplyCost beneficiary : Bool) :
    bearsAdditionalWaterSupplyCosts disasterYear extraSupplyCost false beneficiary = false := by
  cases disasterYear <;> cases extraSupplyCost <;> cases beneficiary <;> decide

example : bearsAdditionalWaterSupplyCosts true true true true = true := by decide
example : bearsAdditionalWaterSupplyCosts true true true false = false := by decide
```

</details>

> 第二十五条　滏阳河防汛和清障工作实行各级人民政府行政首长负责制。沿河有防汛任务的县（区）人民政府在市防汛指挥机构的统一领导下，负责做好本行政区域内滏阳河的防汛工作。

[第 25 条 · 第二句 · 查看 Lean 形式化](邯郸市滏阳河管理条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句。沿河县区政府有防汛任务时，在市防汛指挥机构统一领导下负责本区域防汛。 -/
def countyFloodDuty25 (countyOrDistrict riverside assignedFloodTask ownTerritory municipalUnifiedLeadership : Bool) : Bool := countyOrDistrict && riverside && assignedFloodTask && ownTerritory && municipalUnifiedLeadership
theorem countyFloodDuty25Positive : countyFloodDuty25 true true true true true = true := rfl
example : countyFloodDuty25 true true true true true = true := rfl
example : countyFloodDuty25 true true false true true = false := rfl
```

</details>

> 第三十七条　在滏阳河内使用毒品、炸药及禁用渔具非法捕捞水生动物的，由渔业行政主管部门责令其停止违法行为，并依照有关法律法规给予处罚，造成损失的应当承担赔偿责任。

[第 37 条 · 行政处理及赔偿 · 查看 Lean 形式化](邯郸市滏阳河管理条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处理及赔偿。滏阳河内所列非法捕捞由渔业主管部门责令停止并依法处罚，造成损失承担赔偿责任。 -/
def fishingEnforcement37 (river coveredIllegalFishing fisheriesAuthority : Bool) : Bool := river && coveredIllegalFishing && fisheriesAuthority
theorem fishingEnforcement37Positive : fishingEnforcement37 true true true = true := rfl
example : fishingEnforcement37 true true true = true := rfl
example : fishingEnforcement37 true true false = false := rfl
def fishingDamages37 (coveredViolation lossCaused : Bool) : Bool := coveredViolation && lossCaused
example : fishingDamages37 true true = true := rfl
example : fishingDamages37 true false = false := rfl
```

</details>

### [邯郸市烈士纪念设施保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b)

索引公布日 2020-10-16，施行日 2020-11-01。

> 第七条　烈士纪念设施实行分级保护和属地管理。
> 烈士纪念设施分为国家级烈士纪念设施、省级烈士纪念设施、设区的市级烈士纪念设施、县级烈士纪念设施，并由所在地烈士纪念设施保护单位负责日常保护管理工作。
> 未列入等级的零散烈士纪念设施，由所在地县级退役军人事务主管部门负责保护管理工作，或者与有关单位、个人签订委托协议，明确保护管理职责。同等条件下，可以优先由烈士的近亲属负责保护。

[第 7 条 · 零散烈士纪念设施委托管理 · 查看 Lean 形式化](邯郸市烈士纪念设施保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 零散烈士纪念设施委托管理。未列级的零散设施可通过协议委托，在同等条件下可优先由烈士近亲属负责 -/
def eligibleForRelativePreference
    (scattered unranked equalConditions closeRelative : Bool) : Bool :=
  scattered && unranked && equalConditions && closeRelative

theorem rankedFacilityOutsideRelativePreference (scattered equalConditions relative : Bool) :
    eligibleForRelativePreference scattered false equalConditions relative = false := by
  cases scattered <;> rfl

example : eligibleForRelativePreference true true true true = true := by decide
example : eligibleForRelativePreference true true false true = false := by decide
```

</details>

> 第八条　申报国家级和省级烈士纪念设施，依照国家、省有关规定执行。
> 本市范围内集中安葬烈士较多，或者为纪念有重要影响的烈士和重大历史事件而修建的烈士纪念设施，可以申报为设区的市级烈士纪念设施，由市退役军人事务主管部门报市人民政府批准后公布，并报省退役军人事务主管部门备案。
> 本县（市、区）范围内集中安葬烈士较多，或者为纪念有重要影响的烈士和重大历史事件而修建的烈士纪念设施，可以申报为县级烈士纪念设施，由县级退役军人事务主管部门报县级人民政府批准后公布，并报市退役军人事务主管部门备案。
> 申报、审批设区的市级烈士纪念设施和县级烈士纪念设施，国家和省另有程序规定的，从其规定。

[第 8 条 · 市级和县级设施申报的地方程序 · 查看 Lean 形式化](邯郸市烈士纪念设施保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级和县级设施申报的地方程序。位于相应辖区且符合集中安葬条件或纪念条件的设施可依本条申报，国家或省另有程序规定的从其规定 -/
def mayApplyUnderLocalProcedure
    (inJurisdiction manyBurials importantMartyrs majorEvents commemorativePurpose
     higherProcedure : Bool) : Bool :=
  inJurisdiction &&
    (manyBurials || (commemorativePurpose && importantMartyrs && majorEvents)) &&
    !higherProcedure

theorem specialProcedureDisplacesLocalProcedure (area burials martyrs events purpose : Bool) :
    mayApplyUnderLocalProcedure area burials martyrs events purpose true = false := by
  unfold mayApplyUnderLocalProcedure
  simp

example : mayApplyUnderLocalProcedure true true false false false false = true := by decide
example : mayApplyUnderLocalProcedure true true true true true true = false := by decide
```

</details>

### [邯郸市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc)

索引公布日 2026-04-15，施行日 2026-04-15。

> 第七条　市、县级人民政府燃气行政主管部门会同自然资源和规划、发展改革等部门，组织编制本行政区域的燃气专项规划，报本级人民政府批准，并报上一级人民政府燃气行政主管部门备案。

[第 7 条 · 燃气专项规划的审批与备案 · 查看 Lean 形式化](邯郸市燃气管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 燃气专项规划的审批与备案。市、县级燃气行政主管部门会同有关部门组织编制规划，报同级政府批准并向上一级政府燃气行政主管部门备案 -/
def gasPlanProcedure
    (jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency : Bool) : Bool :=
  jointlyPrepared && approvedBySameLevel && filedWithNextHigherGasAgency

theorem planRequiresApprovalAndFiling
    (jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency : Bool)
    (h : gasPlanProcedure jointlyPrepared approvedBySameLevel filedWithNextHigherGasAgency = true) :
    approvedBySameLevel = true ∧ filedWithNextHigherGasAgency = true := by
  simp [gasPlanProcedure, Bool.and_eq_true] at h
  exact ⟨h.1.2, h.2⟩

example : gasPlanProcedure true true true = true := by decide
example : gasPlanProcedure true true false = false := by decide
```

</details>

> 第三十三条　居民燃气用户自燃气计量装置以前（含计量装置）的燃气设施由燃气经营者负责运行、维护、抢修和更新改造；燃气计量装置之后的阀门、连接管、燃气燃烧器具等由燃气用户负责维护、更新。
> 非居民燃气用户和燃气经营者应当在供气用气合同中明确各自对燃气设施的管理责任。

[第 33 条 · 居民维护更新责任和非居民合同责任 · 查看 Lean 形式化](邯郸市燃气管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 居民维护更新责任和非居民合同责任。居民燃气计量装置之前及计量装置本身由经营者负责，装置之后的列明设施由用户维护更新；非居民责任须在合同中明确 -/
inductive GasFacilityPosition where
  | beforeMeter | meter | afterMeter
  deriving DecidableEq

inductive FacilityResponsibility where
  | operator | resident | specifiedInContract
  deriving DecidableEq

def maintenanceAndRenewal (residential : Bool) (position : GasFacilityPosition) :
    FacilityResponsibility :=
  if residential then
    match position with
    | .beforeMeter | .meter => .operator
    | .afterMeter => .resident
  else .specifiedInContract

theorem meterResponsibilityDependsOnUserCategory (residential : Bool) :
    maintenanceAndRenewal residential .meter = .operator ↔ residential = true := by
  cases residential <;> decide

example : maintenanceAndRenewal true .afterMeter = .resident := by decide
example : maintenanceAndRenewal false .meter ≠ .operator := by decide
```

</details>

### [邯郸市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755)

索引公布日 2024-04-05，施行日 2024-06-01。

> 第八条　在发生重大传染病疫情、突发公共卫生事件和自然灾害时，爱卫会应当组织动员全社会参与爱国卫生活动，落实群防、群控、群治措施。

[第 8 条 · 仅表示自然灾害触发的组织动员职责 · 查看 Lean 形式化](邯郸市爱国卫生条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅表示自然灾害触发的组织动员职责。自然灾害发生时，爱卫会应当组织并动员社会参与。 -/
def organizationDutyMet (disaster organized mobilized : Bool) : Bool :=
  !disaster || (organized && mobilized)

theorem disaster_without_organization (mobilized : Bool) :
    organizationDutyMet true false mobilized = false := rfl

example : organizationDutyMet true true true = true := rfl
example : organizationDutyMet true true false = false := rfl
```

</details>

> 第九条　市、县、乡级人民政府应当将健康理念融入各项政策，把全生命周期健康管理理念贯穿城乡规划、建设、管理全过程，在开展卫生创建的基础上，因地制宜开展健康城市、健康县区、健康乡镇（街道）建设。
> 市、县、乡级人民政府应当逐步推进健康社区（村庄）、健康机关、健康学校、健康企业、健康家庭等健康细胞建设，建设健康步道、健康主题公园、健康教育基地、健康科普一条街等健康支持性环境，促进城乡建设与人民健康协调发展。

[第 9 条 · 第一款中的城乡治理环节 · 查看 Lean 形式化](邯郸市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款中的城乡治理环节。市、县、乡级人民政府须把全生命周期健康管理理念贯穿城乡规划、建设和管理全过程 -/
def integratesHealthThroughout (planning construction management : Bool) : Prop :=
  planning = true ∧ construction = true ∧ management = true

theorem wholeProcessIncludesConstructionAndManagement
    {planning construction management : Bool}
    (integrated : integratesHealthThroughout planning construction management) :
    construction = true ∧ management = true :=
  integrated.2

example : integratesHealthThroughout true true true := by
  unfold integratesHealthThroughout
  decide

example : ¬ integratesHealthThroughout true true false := by
  unfold integratesHealthThroughout
  decide
```

</details>

> 第二十六条　爱国卫生工作管理人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊，情节轻微的，由其所在单位或者上级主管部门给予处分；涉嫌犯罪的，依法追究刑事责任。

[第 26 条 · 情节轻微的处分 · 查看 Lean 形式化](邯郸市爱国卫生条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 情节轻微的处分。管理人员在爱国卫生工作中滥用职权、玩忽职守或徇私舞弊且情节轻微的，由所在单位或上级主管部门给予处分 -/
def disciplinaryRuleTriggered
    (manager inHealthWork abuse dereliction favoritism minor : Bool) : Prop :=
  manager = true ∧ inHealthWork = true ∧ minor = true ∧
    (abuse = true ∨ dereliction = true ∨ favoritism = true)

theorem minorDerelictionTriggersDisciplinaryRule {abuse favoritism : Bool} :
    disciplinaryRuleTriggered true true abuse true favoritism true :=
  ⟨rfl, rfl, rfl, Or.inr (Or.inl rfl)⟩

example : disciplinaryRuleTriggered true true false false true true := by
  unfold disciplinaryRuleTriggered
  decide

example : ¬ disciplinaryRuleTriggered true false false true false true := by
  unfold disciplinaryRuleTriggered
  decide
```

</details>

> 第二十八条　本条例所称病媒生物，是指能直接或者间接传播人类疾病，危害、威胁人类健康的生物，包括鼠、蚊、蝇、蟑螂等有害生物。

[第 28 条 · 病媒生物的地方条例定义 · 查看 Lean 形式化](邯郸市爱国卫生条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 病媒生物的地方条例定义。能直接或间接传播人类疾病并对健康造成危害或威胁的生物，属于本条例所称病媒生物 -/
def coveredDiseaseVector (direct indirect harmsHealth threatensHealth : Bool) : Bool :=
  (direct || indirect) && (harmsHealth || threatensHealth)

theorem indirectTransmissionAndThreatSuffice :
    coveredDiseaseVector false true false true = true ∧
    coveredDiseaseVector false false false true = false ∧
    coveredDiseaseVector false true false false = false := by decide

example : coveredDiseaseVector true false true false = true := by decide
example : coveredDiseaseVector true false false false = false := by decide
```

</details>

### [邯郸市电梯安全管理条例](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc)

索引公布日 2019-05-30，施行日 2019-07-01。

> 第十七条　电梯使用管理单位履行电梯安全管理责任，对电梯日常使用安全负责。未明确使用管理单位的电梯不得投入使用。电梯使用管理单位按照下列规定确定：
> （一）电梯安装后，建设单位尚未移交给电梯所有权人的，建设单位为电梯使用管理单位；
> （二）出租配有电梯的场所，租赁合同中应当约定电梯使用管理单位；未约定或者约定不明的，电梯所有权人为电梯使用管理单位；
> （三）政府出资建设的保障性住房，由项目建设单位负责落实电梯使用管理单位；
> （四）委托物业服务企业管理的电梯，受委托的物业服务企业为电梯使用管理单位；
> （五）未委托物业服务企业管理的电梯，只有一个所有权人的，该所有权人为电梯使用管理单位；有多个所有权人的，应当共同协商确定电梯使用管理单位。协商不成，经过所在地乡（镇）人民政府、街道办事处调解仍然不能确定的，提请县级人民政府确定。

[第 17 条 · 第二项租赁合同的补位规则 · 查看 Lean 形式化](邯郸市电梯安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项租赁合同的补位规则。出租配有电梯的场所且合同未明确约定管理单位时，由所有权人担任 -/
def ownerFallback (leased : Bool) (contract : Option Bool) : Bool :=
  leased && (contract.isNone || contract == some false)

theorem leasedElevatorOwnerFallback (contract : Option Bool)
    (h : contract = none ∨ contract = some false) :
    ownerFallback true contract = true := by
  rcases h with h | h <;> subst contract <;> rfl

example : ownerFallback true none = true := rfl
example : ownerFallback true (some true) = false := rfl
example : ownerFallback false none = false := rfl
```

</details>

> 第二十条　物业服务企业作为住宅小区电梯使用管理单位的，还应当履行下列安全管理义务:
> （一）物业服务合同中应当明确约定电梯安全使用管理方面的权利、义务和责任，接受业主、业主大会、业主委员会对电梯安全使用管理工作的监督；
> （二）公开电梯安全管理的相关记录，每年公布一次电梯运行维护费用收支情况；
> （三）电梯发生故障影响正常使用或者经检验存在事故隐患的，需要及时告知业主；
> （四）退出电梯管理前，向业主委员会移交完整的电梯安全技术档案，未成立业主委员会的，向所在地乡（镇）人民政府或者街道办事处移交。

[第 20 条 · 第四项退出电梯管理前的档案移交 · 查看 Lean 形式化](邯郸市电梯安全管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项退出电梯管理前的档案移交。住宅小区物业服务企业退出电梯管理前，按业主委员会是否成立确定完整档案的移交对象 -/
inductive FileRecipient where
  | ownersCommittee
  | localTownshipGovernmentOrSubdistrictOffice
  deriving DecidableEq

def exitFileRecipient (residentialPropertyManager beforeExit committeeFormed : Bool) :
    Option FileRecipient :=
  if residentialPropertyManager && beforeExit then
    if committeeFormed then some .ownersCommittee
    else some .localTownshipGovernmentOrSubdistrictOffice
  else none

theorem filingWithoutOwnersCommittee (residentialPropertyManager beforeExit : Bool)
    (hManager : residentialPropertyManager = true) (hExit : beforeExit = true) :
    exitFileRecipient residentialPropertyManager beforeExit false =
      some .localTownshipGovernmentOrSubdistrictOffice := by
  subst residentialPropertyManager
  subst beforeExit
  rfl

example : exitFileRecipient true true true = some .ownersCommittee := rfl
example : exitFileRecipient true true false =
    some .localTownshipGovernmentOrSubdistrictOffice := rfl
example : exitFileRecipient true false false = none := rfl
```

</details>

### [邯郸市磁州窑文化保护传承利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664)

索引公布日 2024-10-10，施行日 2024-11-01。

> 第十条　下列与磁州窑文化相关的资源，由市人民政府文化和旅游主管部门直接列入保护名录草案，报市人民政府核准公布：
> （一）已经公布的不可移动文物；
> （二）已经认定的可移动文物；
> （三）已经公布为历史建筑的建筑物、构筑物；
> （四）已经公布为工业遗产的窑址、厂址、矿场等工业文化遗存；
> （五）已经公布的非物质文化遗产代表性项目及其代表性传承人、工艺美术大师；
> （六）法律、法规规定应当保护的其他磁州窑文化资源。

[第 10 条 · 直接列入保护名录草案的范围 · 查看 Lean 形式化](邯郸市磁州窑文化保护传承利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 直接列入保护名录草案的范围。资源须与磁州窑文化相关，并属于所列六类之一 -/
def directDraftEntry (related : Bool)
    (immovable movable building industrial intangible statutory : Bool) : Bool :=
  related && (immovable || movable || building || industrial || intangible || statutory)

theorem directDraftOfRecognizedMovable (immovable building industrial intangible statutory : Bool) :
    directDraftEntry true immovable true building industrial intangible statutory = true := by
  cases immovable <;> rfl

example : directDraftEntry true false false true false false false = true := by decide
example : directDraftEntry false false true false false false false = false := by decide
```

</details>

> 第十三条　磁州窑文化资源保护名录实行动态管理。已列入保护名录的磁州窑文化资源，有下列情形之一的，应当退出保护名录：
> （一）磁州窑文化资源灭失或者丧失保护价值的；
> （二）非物质文化遗产代表性传承人、技艺代表人或者工艺美术大师被依法取消资格的；
> （三）其他应当退出保护名录的情形。
> 有上述情形之一的，由磁州窑文化资源所在地县级人民政府文化和旅游主管部门核实，经市人民政府文化和旅游主管部门审查，报请市人民政府核准后退出保护名录，并向社会公布。

[第 13 条 · 退出保护名录与审批 · 查看 Lean 形式化](邯郸市磁州窑文化保护传承利用条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 退出保护名录与审批。已列入保护名录且存在灭失、丧失保护价值、依法取消资格或其他退出事由时应退出，经所在地县级主管部门核实、市级主管部门审查及市政府核准后执行退出并公布 -/
def requiredExit (listed lost lostValue qualificationRemoved otherGround : Bool) : Bool :=
  listed && (lost || lostValue || qualificationRemoved || otherGround)

def exitAndPublish (required countyVerified cityReviewed cityApproved : Bool) : Prop :=
  required = true ∧ countyVerified = true ∧ cityReviewed = true ∧ cityApproved = true

theorem exitRequiresCityApproval (required countyVerified cityReviewed cityApproved : Bool)
    (ready : exitAndPublish required countyVerified cityReviewed cityApproved) :
    cityApproved = true := ready.2.2.2

example : exitAndPublish (requiredExit true true false false false) true true true := by
  unfold exitAndPublish requiredExit
  decide
example : ¬ exitAndPublish (requiredExit true false true false false) true true false := by
  unfold exitAndPublish requiredExit
  decide
```

</details>

### [邯郸市职业教育校企合作促进条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733)

国家库快照版本 4028abcc61277793016128167cfc5733。

> 第十条　企业与职业院校共同研究开发新产品、新技术、新工艺所发生的研究开发费用，税务部门应当按国家有关税前扣除规定加计扣除。

[第 10 条 · 校企联合研发费用 · 查看 Lean 形式化](邯郸市职业教育校企合作促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校企联合研发费用。企业与职业院校共同研发新产品、新技术或新工艺产生的研发费用，符合国家有关税前扣除规定时，税务部门应当加计扣除。 -/
def requiresAdditionalDeduction
    (jointResearch newProduct newTechnology newProcess researchExpense complies : Bool) : Prop :=
  jointResearch = true ∧
    (newProduct = true ∨ newTechnology = true ∨ newProcess = true) ∧
    researchExpense = true ∧ complies = true

theorem deductionForAnyListedResearch {product technology process : Bool}
    (eligibleObject : product = true ∨ technology = true ∨ process = true) :
    requiresAdditionalDeduction true product technology process true true :=
  ⟨rfl, eligibleObject, rfl, rfl⟩

example : requiresAdditionalDeduction true false false true true true := by
  unfold requiresAdditionalDeduction
  decide

example : ¬ requiresAdditionalDeduction true true false false true false := by
  unfold requiresAdditionalDeduction
  decide
```

</details>

> 第十一条　企业与职业院校合作开展订单式人才培养，企业所承担部分的支出可以从企业自留职工教育经费中列支。

[第 11 条 · 订单式人才培养的支出 · 查看 Lean 形式化](邯郸市职业教育校企合作促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 订单式人才培养的支出。企业与职业院校合作开展订单式人才培养时，企业承担的部分可从企业自留职工教育经费列支。 -/
def mayChargeRetainedEducationFunds
    (schoolEnterpriseCooperation orderBasedTraining borneByEnterprise : Bool) : Prop :=
  schoolEnterpriseCooperation = true ∧ orderBasedTraining = true ∧ borneByEnterprise = true

theorem noChargeForExpenseNotBorneByEnterprise (cooperation training : Bool) :
    ¬ mayChargeRetainedEducationFunds cooperation training false := by
  intro eligible
  have borne : false = true := eligible.2.2
  cases borne

example : mayChargeRetainedEducationFunds true true true := by
  unfold mayChargeRetainedEducationFunds
  decide

example : ¬ mayChargeRetainedEducationFunds true false true := by
  unfold mayChargeRetainedEducationFunds
  decide
```

</details>

### [邯郸市见义勇为人员奖励和保障条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270)

索引公布日 2023-12-03，施行日 2024-01-01。

> 第十七条　本市见义勇为称号包括“见义勇为模范”和“见义勇为先进个人”。
> 对事迹突出，在本市范围内有重大影响的，由市人民政府授予“见义勇为模范”称号，颁发荣誉证书，给予不低于五万元的奖励。
> 对事迹比较突出，在所辖范围内有较大影响的，由县级人民政府授予“见义勇为先进个人”称号，颁发荣誉证书，给予不低于一万元的奖励；
> “见义勇为模范”和“见义勇为先进个人”，享受同级劳动模范或者先进工作者相应待遇。

[第 17 条 · 市级模范与县级先进个人的奖励下限 · 查看 Lean 形式化](邯郸市见义勇为人员奖励和保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市级模范与县级先进个人的奖励下限。市级模范奖金至少五万元，县级先进个人奖金至少一万元 -/
inductive AwardLevel where
  | cityModel
  | countyAdvanced

def awardMinimum : AwardLevel → Nat
  | .cityModel => 50000
  | .countyAdvanced => 10000

def awardAmountComplies (level : AwardLevel) (amount : Nat) : Prop :=
  awardMinimum level ≤ amount

theorem awardAmountsMeetTwoFloors (city county : Nat)
    (hc : awardAmountComplies .cityModel city)
    (ha : awardAmountComplies .countyAdvanced county) :
    50000 ≤ city ∧ 10000 ≤ county :=
  ⟨hc, ha⟩

example : awardAmountComplies .cityModel 50000 ∧
    awardAmountComplies .countyAdvanced 10000 := by
  unfold awardAmountComplies awardMinimum
  decide

example : ¬ awardAmountComplies .cityModel 49999 ∧
    ¬ awardAmountComplies .countyAdvanced 9999 := by
  unfold awardAmountComplies awardMinimum
  decide
```

</details>

> 第十九条　对荣获县级以上见义勇为称号、嘉奖或者记功的见义勇为人员，由行为发生地县级承担平安建设职能的领导机构或者见义勇为工作协会以派员上门、委托告知、书面通知等方式向其户籍所在地乡镇人民政府和村（居）民委员会通报荣誉及先进事迹。但见义勇为人员及其近亲属要求保密或者确需保密的除外。
> 承担平安建设职能的领导机构或者见义勇为工作协会应当为荣获县级以上称号的见义勇为人员和因见义勇为死亡或者致残的见义勇为人员建立档案，定期走访慰问，做好分类管理和跟踪服务。对于需要给予救助、补助、心理疏导等保障措施的，应当将困难情况向相关部门反馈，由相关部门根据职责分工依照国家和省、市规定给予保障。

[第 19 条 · 第一款荣誉通报及保密例外 · 查看 Lean 形式化](邯郸市见义勇为人员奖励和保障条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款荣誉通报及保密例外。具备县级以上称号、嘉奖或记功之一触发通报，人员或近亲属要求保密以及确需保密分别构成例外 -/
def honorNoticeRequired (countyOrHigherTitle commendation meritRecord
    personRequestsConfidentiality relativeRequestsConfidentiality confidentialityNecessary : Bool) :
    Bool :=
  (countyOrHigherTitle || commendation || meritRecord) &&
    !(personRequestsConfidentiality || relativeRequestsConfidentiality ||
      confidentialityNecessary)

theorem honorTriggersNoticeAbsentConfidentiality (title commendation merit : Bool) :
    honorNoticeRequired title commendation merit false false false =
      (title || commendation || merit) := by
  simp [honorNoticeRequired]

example : honorNoticeRequired false true false false false false = true := by decide
example : honorNoticeRequired true false false false true false = false := by decide
example : honorNoticeRequired true false false false false true = false := by decide
```

</details>

### [邯郸市跃峰渠保护条例](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f)

索引公布日 2021-06-04，施行日 2021-07-01。

> 第八条　跃峰渠工程管理范围内国有土地的管理权和使用权属于跃峰渠管理机构，任何单位和个人不得侵占。

[第 8 条 · 跃峰渠工程管理范围内的国有土地 · 查看 Lean 形式化](邯郸市跃峰渠保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跃峰渠工程管理范围内的国有土地。土地须同时属于国有且位于工程管理范围，跃峰渠管理机构享有管理权和使用权。 -/
inductive Article8RightsHolder where
  | canalManagementAgency
  | outsideArticleScope
  deriving DecidableEq

def article8RightsHolder (withinManagementArea stateOwned : Bool) : Article8RightsHolder :=
  if withinManagementArea && stateOwned then .canalManagementAgency else .outsideArticleScope

theorem management_and_use_rights_on_state_land :
    article8RightsHolder true true = .canalManagementAgency := rfl

example : article8RightsHolder true false = .outsideArticleScope := rfl
example : article8RightsHolder false true = .outsideArticleScope := rfl
```

</details>

> 第九条　在跃峰渠工程管理范围内从事工程建设活动的，建设单位或个人应当将工程建设方案报送市水行政主管部门审查同意后，方可按照基本建设程序履行审批手续。市水行政主管部门依法对施工进行监督。
> 穿、跨、临渠的桥梁、道路、管道、缆线、取水、排水、监测等工程设施的建设单位、产权单位或者使用单位，应当对设施进行日常检查和维护，保证其正常运行，发现危害渠道安全、妨碍渠水畅通等情况的，应当及时进行整改、消除安全隐患。

[第 9 条 · 跃峰渠工程管理范围内建设的审批先后顺序 · 查看 Lean 形式化](邯郸市跃峰渠保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 跃峰渠工程管理范围内建设的审批先后顺序。建设单位或个人须将工程建设方案报市水行政主管部门，获审查同意后方可按基本建设程序履行审批手续。 -/
def article9BlocksConstructionApproval
    (withinManagementArea submittedToMunicipalWaterAuthority reviewConsented : Bool) : Bool :=
  withinManagementArea && !(submittedToMunicipalWaterAuthority && reviewConsented)

theorem submitted_plan_alone_does_not_open_approval :
    article9BlocksConstructionApproval true true false = true := rfl

example : article9BlocksConstructionApproval true true true = false := rfl
example : article9BlocksConstructionApproval true false false = true := rfl
example : article9BlocksConstructionApproval false false false = false := rfl
```

</details>

### [邯郸市防洪条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d)

国家库快照版本 4028abcc612777930161281d066f5e3d。

> 第十六条　小型防洪工程设施采取承包、租赁、股份制及股份合作制等形式经营的，经营者必须确保工程完整，服从防汛的统一管理和调度，承担相应的防洪责任。

[第 16 条 · 小型防洪工程设施经营者义务 · 查看 Lean 形式化](邯郸市防洪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型防洪工程设施经营者义务。小型设施按条文明列的经营形式经营时，经营者须确保工程完整、服从统一管理和调度，并承担相应防洪责任 -/
inductive FacilityOperatingForm where
  | contract | lease | shareholding | shareholdingCooperative | other

def isListedOperatingForm : FacilityOperatingForm → Prop
  | .other => False
  | _ => True

structure OperatorDuties where
  preservesIntegrity : Prop
  followsUnifiedManagementAndDispatch : Prop
  assumesFloodControlResponsibility : Prop

def meetsArticle16 (smallFacility : Prop) (form : FacilityOperatingForm)
    (duties : OperatorDuties) : Prop :=
  smallFacility → isListedOperatingForm form →
    duties.preservesIntegrity ∧ duties.followsUnifiedManagementAndDispatch ∧
    duties.assumesFloodControlResponsibility

theorem operatorDutiesOfListedOperation {smallFacility : Prop}
    {form : FacilityOperatingForm} {duties : OperatorDuties}
    (complies : meetsArticle16 smallFacility form duties)
    (small : smallFacility) (listed : isListedOperatingForm form) :
    duties.preservesIntegrity ∧ duties.followsUnifiedManagementAndDispatch ∧
    duties.assumesFloodControlResponsibility :=
  complies small listed

example : meetsArticle16 True .lease ⟨True, True, True⟩ :=
  fun _ _ => ⟨trivial, trivial, trivial⟩

example : ¬ meetsArticle16 True .shareholding ⟨True, True, False⟩ :=
  fun complies => (operatorDutiesOfListedOperation complies trivial trivial).2.2
```

</details>

> 第二十三条　在水库、河道、闸涵等水利工程管理范围内，经批准建设的工程项目，对在施工过程中可能损坏防洪工程、设置或者留置阻水障碍物的建设项目，开工前建设单位应当和水利工程管理单位签订与防洪安全相关的责任协议。

[第 23 条 · 开工前防洪安全责任协议 · 查看 Lean 形式化](邯郸市防洪条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 开工前防洪安全责任协议。经批准且位于水利工程管理范围内的工程，在施工可能损坏防洪工程或设置、留置阻水障碍物时，建设单位须于开工前与水利工程管理单位签订协议 -/
structure ConstructionProject where
  approved : Prop
  insideWaterworksManagementArea : Prop
  couldDamageFloodWorks : Prop
  couldPlaceObstruction : Prop
  couldLeaveObstruction : Prop
  agreementWithWaterworksManagerBeforeStart : Prop

def meetsArticle23 (project : ConstructionProject) : Prop :=
  project.approved → project.insideWaterworksManagementArea →
    (project.couldDamageFloodWorks ∨ project.couldPlaceObstruction ∨
      project.couldLeaveObstruction) →
    project.agreementWithWaterworksManagerBeforeStart

theorem agreementRequiredForPossibleRemainingObstruction
    {project : ConstructionProject} (complies : meetsArticle23 project)
    (approved : project.approved) (inside : project.insideWaterworksManagementArea)
    (couldLeave : project.couldLeaveObstruction) :
    project.agreementWithWaterworksManagerBeforeStart :=
  complies approved inside (Or.inr (Or.inr couldLeave))

example : meetsArticle23 ⟨True, True, False, True, False, True⟩ :=
  fun _ _ _ => trivial

example : ¬ meetsArticle23 ⟨True, True, False, False, True, False⟩ :=
  fun complies => agreementRequiredForPossibleRemainingObstruction
    complies trivial trivial trivial
```

</details>

> 第二十七条　防洪抢险救灾需要军队参加的，按照《军队参加抢险救灾条例》的有关规定执行。

[第 27 条 · 法定程序转引 · 查看 Lean 形式化](邯郸市防洪条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定程序转引。防洪救灾需军队参与时，按军队参加抢险救灾条例有关规定。 -/
def floodReliefReferral27 (floodRescue militaryParticipationIsNeeded statutoryReliefProcedure : Bool) : Bool := floodRescue && militaryParticipationIsNeeded && statutoryReliefProcedure
theorem floodReliefReferral27Positive : floodReliefReferral27 true true true = true := rfl
example : floodReliefReferral27 true true true = true := rfl
example : floodReliefReferral27 true false true = false := rfl
```

</details>

### [邯郸市预防职务犯罪条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb)

国家库快照版本 4028abcc61277793016128064a9c47fb。

> 第二条　本条例适用于本行政区域内的预防职务犯罪工作。
> 本行政区域内的国家机关、人民团体和国有公司、企业、事业单位（以下简称预防单位）以及国家工作人员均应遵守本条例。

[第 2 条 · 地域及主体 · 查看 Lean 形式化](邯郸市预防职务犯罪条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域及主体。以本行政区域和条文列举的主体身份刻画应遵守义务。 -/
def mustComply (inRegion preventiveUnit publicWorker : Bool) : Bool :=
  inRegion && (preventiveUnit || publicWorker)

theorem mustComply_iff (inRegion preventiveUnit publicWorker : Bool) :
    mustComply inRegion preventiveUnit publicWorker = true ↔
      inRegion = true ∧ (preventiveUnit = true ∨ publicWorker = true) := by
  cases inRegion <;> cases preventiveUnit <;> cases publicWorker <;> decide

example : mustComply true false true = true := by decide
example : mustComply false true true = false := by decide
```

</details>

> 第九条　预防单位开展预防职务犯罪宣传教育，应当联系实际，注重实效。
> 预防职务犯罪宣传教育可以采用法制讲座、警示教育、典型教育、以案释法等方式。

[第 9 条 · 预防单位开展宣传教育的要求 · 查看 Lean 形式化](邯郸市预防职务犯罪条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 预防单位开展宣传教育的要求。宣传教育须联系实际且注重实效。 -/
def educationRequirements (groundedInPractice focusedOnResults : Bool) : Bool :=
  groundedInPractice && focusedOnResults

theorem educationRequirements_iff (groundedInPractice focusedOnResults : Bool) :
    educationRequirements groundedInPractice focusedOnResults = true ↔
      groundedInPractice = true ∧ focusedOnResults = true := by
  cases groundedInPractice <;> cases focusedOnResults <;> decide

example : educationRequirements true true = true := by decide
example : educationRequirements true false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [邯郸市传统地方戏剧保护传承条例](原文/邯郸市传统地方戏剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 制定文件](条文补录1601.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L80) · [第 7 条 · 鼓励事项](条文补录1501.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L13) · [第 10 条 · 及时办理](条文补录1201.lean#L13) · [11](邯郸市传统地方戏剧保护传承条例.lean#L11) · [第 12 条 · 条件许可行为](条文补录901.lean#L12) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 15 条 · 并列两项任务](条文补录1101.lean#L26) · [16](邯郸市传统地方戏剧保护传承条例.lean#L27) · [第 17 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 19 条 · 支持职责核对](条文补录2801.lean#L26) · [第 20 条 · 支持事项](条文补录1501.lean#L40) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 22 条 · 鼓励事项](条文补录1501.lean#L54) · [第 23 条 · 层级履行核对](条文补录4701.lean#L13) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 26 条 · 并列两项任务](条文补录1101.lean#L39) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 28 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [29](施行日期.lean#L1) |
| [邯郸市养犬管理条例](原文/邯郸市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 5 条 · 义务](行为规范001.lean#L87) · [第 6 条 · 工作日数余量](条文补录001.lean#L14) · [第 7 条 · 主体许可行为](条文补录901.lean#L25) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 9 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 10 条 · 直接负责事项](条文补录801.lean#L26) · [11](邯郸市养犬管理条例.lean#L11) · [第 12 条 · 全部条件](条文补录001.lean#L29) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 14 条 · 工作日数余量](条文补录001.lean#L47) · [第 15 条 · 日数余量](条文补录001.lean#L62) · [第 16 条 · 日数余量](条文补录001.lean#L80) · [第 17 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 决定审批主体](条文补录2201.lean#L12) · [20](邯郸市养犬管理条例.lean#L58) · [21](邯郸市养犬管理条例.lean#L71) · [22](邯郸市养犬管理条例.lean#L81) · [第 23 条 · 同句分段核对禁止与义务](条文补录13001.lean#L12) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 27 条 · 分项义务](条文补录301.lean#L14) · [第 28 条 · 日数余量](条文补录001.lean#L95) · [第 29 条 · 条件义务](条文补录401.lean#L28) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L27) · [31](邯郸市养犬管理条例.lean#L32) · [第 32 条 · 正向行为及其限定核对](条文补录14811.lean#L12) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 34 条 · 期限余量](数值规则.lean#L11) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 36 条 · 罚款区间](条文补录001.lean#L108) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 38 条 · 罚款上限](条文补录101.lean#L13) · [第 39 条 · 罚款区间](条文补录001.lean#L131) · [第 40 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 41 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L14) |
| [邯郸市历史文化名城名镇名村和传统村落保护条例](原文/邯郸市历史文化名城名镇名村和传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 并列两项任务](条文补录1101.lean#L52) · [第 6 条 · 层级履行核对](条文补录4701.lean#L28) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 8 条 · 主体权利行使](条文补录901.lean#L38) · [第 9 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 11 条 · 全部条件](条文补录001.lean#L145) · [第 12 条 · 分项义务](条文补录301.lean#L39) · [第 13 条 · 全部条件](条文补录001.lean#L161) · [第 14 条 · 分项义务](条文补录301.lean#L59) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 列举条件择一核对](条文补录4201.lean#L25) · [17](邯郸市历史文化名城名镇名村和传统村落保护条例.lean#L11) · [第 18 条 · 衔接关系核对](条文补录2701.lean#L12) · [第 19 条 · 期限余量](数值规则.lean#L25) · [第 20 条 · 清单义务适用](条文补录2001.lean#L13) · [第 21 条 · 任一情形](条文补录001.lean#L177) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 24 条 · 两项禁止](条文补录601.lean#L53) · [第 25 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 26 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L45) · [第 27 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L32) · [第 29 条 · 加强工作力度核对](条文补录2801.lean#L39) · [30](邯郸市历史文化名城名镇名村和传统村落保护条例.lean#L31) · [第 31 条 · 清单义务适用](条文补录2001.lean#L27) · [第 32 条 · 条件义务](条文补录401.lean#L41) · [第 33 条 · 组织活动](条文补录1701.lean#L12) · [第 34 条 · 并列四项任务](条文补录1101.lean#L65) · [第 35 条 · 并列义务](条文补录401.lean#L54) · [第 36 条 · 条件义务](条文补录401.lean#L67) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 41 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 42 条 · 罚款区间](条文补录001.lean#L195) · [第 43 条 · 罚款区间](条文补录001.lean#L208) · [第 44 条 · 罚款区间](条文补录001.lean#L222) · [第 45 条 · 罚款区间](条文补录001.lean#L235) · [第 46 条 · 罚款区间](条文补录001.lean#L248) · [第 47 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 48 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 49 条 · 何时开始施行](条文补录001.lean#L261) |
| [邯郸市地方立法条例](原文/邯郸市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 3 条 · 分项义务](条文补录301.lean#L80) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L94) · [第 6 条 · 义务](行为规范001.lean#L98) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 10 条 · 条件义务](条文补录401.lean#L80) · [第 11 条 · 办理程度核对](条文补录2501.lean#L26) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 13 条 · 明示途径核对](条文补录2701.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L102) · [第 15 条 · 义务](行为规范001.lean#L106) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 17 条 · 并列行为核对](条文补录2301.lean#L12) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 19 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 20 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 派员职责核对](条文补录2801.lean#L52) · [第 24 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 28 条 · 过半数](条文补录101.lean#L24) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 31 条 · 所列节点之前的承办核对](条文补录10601.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L15) · [第 33 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 36 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 37 条 · 派员职责核对](条文补录2801.lean#L65) · [第 38 条 · 报告报送要求](条文补录2401.lean#L11) · [39](邯郸市地方立法条例.lean#L13) · [第 40 条 · 过半数](条文补录101.lean#L37) · [第 41 条 · 可选决策程序](条文补录3101.lean#L54) · [第 42 条 · 阶段义务](条文补录501.lean#L28) · [第 43 条 · 数量下限](条文补录101.lean#L53) · [第 44 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 45 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 46 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 47 条 · 任一情形](条文补录001.lean#L274) · [第 48 条 · 数量下限](条文补录101.lean#L64) · [第 49 条 · 条件义务](条文补录401.lean#L93) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 51 条 · 条件义务](条文补录401.lean#L106) · [第 52 条 · 阶段义务](条文补录501.lean#L41) · [第 53 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 54 条 · 办理管理主体](条文补录2201.lean#L25) · [第 55 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 56 条 · 公示公开要求](条文补录2401.lean#L24) · [第 57 条 · 日数余量](条文补录001.lean#L291) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L53) · [第 59 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 60 条 · 过半数](条文补录101.lean#L77) · [第 61 条 · 日数余量](条文补录001.lean#L304) · [第 62 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 63 条 · 日数余量](条文补录001.lean#L318) · [第 64 条 · 日数余量](条文补录001.lean#L332) · [第 65 条 · 任一情形](条文补录001.lean#L345) · [第 66 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 67 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 68 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 69 条 · 何时开始施行](条文补录14201.lean#L28) |
| [邯郸市城乡规划条例](原文/邯郸市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696) | 83 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 5 条 · 规划方案核对](条文补录1401.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L113) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 8 条 · 直接负责事项](条文补录801.lean#L56) · [第 9 条 · 义务](行为规范001.lean#L117) · [第 10 条 · 阶段义务](条文补录501.lean#L54) · [第 11 条 · 规划方案核对](条文补录1401.lean#L39) · [第 12 条 · 组织活动](条文补录1701.lean#L25) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 制定编制主体](条文补录2201.lean#L38) · [第 15 条 · 数量下限](条文补录101.lean#L90) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 数量下限](条文补录101.lean#L102) · [第 18 条 · 直接负责事项](条文补录801.lean#L71) · [第 19 条 · 并列义务](条文补录401.lean#L119) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 工作日数余量](条文补录001.lean#L363) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 24 条 · 分句条件义务](条文补录601.lean#L79) · [第 25 条 · 工作日数余量](条文补录001.lean#L384) · [第 26 条 · 工作日数余量](条文补录001.lean#L403) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 分句条件义务](条文补录601.lean#L92) · [第 29 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 30 条 · 期限余量](数值规则.lean#L40) · [第 31 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L12) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 34 条 · 工作日数余量](条文补录001.lean#L422) · [第 35 条 · 规划方案核对](条文补录1401.lean#L52) · [第 36 条 · 工作日数余量](条文补录001.lean#L442) · [第 37 条 · 工作日数余量](条文补录001.lean#L464) · [第 38 条 · 规划方案核对](条文补录1401.lean#L65) · [第 39 条 · 条件义务](条文补录401.lean#L171) · [第 40 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 42 条 · 条件义务](条文补录401.lean#L184) · [第 43 条 · 数量下限](条文补录101.lean#L114) · [44](邯郸市城乡规划条例.lean#L11) · [第 45 条 · 条件义务](条文补录401.lean#L197) · [第 46 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 47 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 48 条 · 擅自行为限制](条文补录1301.lean#L39) · [第 49 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 50 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 51 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 52 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [53](邯郸市城乡规划条例.lean#L38) · [第 54 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 55 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 56 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 57 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 58 条 · 工作日数余量](条文补录001.lean#L483) · [第 59 条 · 数量下限](条文补录101.lean#L125) · [第 60 条 · 条件禁止](条文补录401.lean#L210) · [第 61 条 · 条件禁止](条文补录401.lean#L223) · [第 62 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 63 条 · 公示公开要求](条文补录2401.lean#L37) · [第 64 条 · 条件义务](条文补录401.lean#L236) · [第 65 条 · 义务](行为规范001.lean#L121) · [第 66 条 · 义务](行为规范001.lean#L125) · [第 67 条 · 并列义务](条文补录401.lean#L249) · [第 68 条 · 义务与禁止](条文补录601.lean#L118) · [第 69 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 70 条 · 明列前提下的处罚条件及认定核对](条文补录17101.lean#L11) · [第 71 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 72 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 73 条 · 列举情形择一核对](条文补录4201.lean#L95) · [第 74 条 · 倍数罚款](条文补录101.lean#L141) · [第 75 条 · 责令停止事项核对](条文补录14802.lean#L11) · [第 76 条 · 责令事项核对](条文补录2601.lean#L12) · [第 77 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 78 条 · 罚款区间](条文补录001.lean#L496) · [第 79 条 · 罚款区间](条文补录001.lean#L509) · [第 80 条 · 罚款区间](条文补录001.lean#L522) · [第 81 条 · 罚款区间](条文补录001.lean#L535) · [第 82 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 83 条 · 何时开始施行](条文补录14201.lean#L42) |
| [邯郸市城市供水用水管理条例](原文/邯郸市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f498d56872c86) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L26) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L132) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 规定要求核对](条文补录1401.lean#L78) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 9 条 · 义务](行为规范001.lean#L136) · [10](邯郸市城市供水用水管理条例.lean#L79) · [第 11 条 · 数量下限](条文补录101.lean#L158) · [第 12 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 决定审批主体](条文补录2201.lean#L51) · [16](邯郸市城市供水用水管理条例.lean#L11) · [第 17 条 · 规定要求核对](条文补录1401.lean#L91) · [第 18 条 · 阶段义务](条文补录501.lean#L80) · [第 19 条 · 义务](行为规范001.lean#L140) · [第 20 条 · 提前量](条文补录101.lean#L170) · [第 21 条 · 工作日数余量](条文补录001.lean#L548) · [22](邯郸市城市供水用水管理条例.lean#L44) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 事后履责分支核对](条文补录3701.lean#L110) · [第 26 条 · 普遍禁止](条文补录701.lean#L27) · [第 27 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L11) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 29 条 · 必经手续要求](条文补录14801.lean#L13) · [第 30 条 · 办理管理主体](条文补录14803.lean#L12) · [第 31 条 · 工作日数余量](条文补录001.lean#L561) · [第 32 条 · 罚款区间](条文补录001.lean#L575) · [第 33 条 · 罚款区间](条文补录001.lean#L593) · [第 34 条 · 罚款区间](条文补录001.lean#L613) · [第 35 条 · 罚款区间](条文补录001.lean#L630) · [第 36 条 · 罚款区间](数值规则.lean#L54) · [第 37 条 · 任一情形](条文补录001.lean#L645) · [第 38 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 40 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 41 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 42 条 · 何时开始施行](条文补录14201.lean#L56) |
| [邯郸市城市供热用热条例](原文/邯郸市城市供热用热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L101) · [第 3 条 · 直接负责事项](条文补录801.lean#L86) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 6 条 · 组织职责核对](条文补录2801.lean#L91) · [第 7 条 · 日数余量](条文补录001.lean#L663) · [第 8 条 · 并列三项任务](条文补录1101.lean#L78) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [第 10 条 · 统筹推进职责核对](条文补录2801.lean#L104) · [第 11 条 · 事前履责分支核对](条文补录3701.lean#L124) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L103) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 17 条 · 期限余量](数值规则.lean#L68) · [第 18 条 · 条件义务](条文补录401.lean#L262) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 21 条 · 分句条件义务](条文补录601.lean#L144) · [第 22 条 · 条件义务](条文补录401.lean#L275) · [第 23 条 · 配合办理义务核对](条文补录4401.lean#L12) · [24](邯郸市城市供热用热条例.lean#L11) · [第 25 条 · 按项核对办理规定](条文补录9301.lean#L46) · [第 26 条 · 义务](行为规范001.lean#L147) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 29 条 · 条件义务](条文补录401.lean#L288) · [第 30 条 · 提前量](条文补录101.lean#L182) · [第 31 条 · 立即办理](条文补录1201.lean#L26) · [第 32 条 · 分项禁止](条文补录301.lean#L117) · [第 33 条 · 义务](行为规范001.lean#L151) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 35 条 · 数量上限](条文补录101.lean#L193) · [36](邯郸市城市供热用热条例.lean#L41) · [第 37 条 · 另有约定援引核对](条文补录8001.lean#L11) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 39 条 · 分句条件义务](条文补录601.lean#L157) · [第 40 条 · 条件义务](条文补录401.lean#L301) · [第 41 条 · 条件义务](条文补录401.lean#L314) · [第 42 条 · 义务](行为规范001.lean#L155) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 44 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 45 条 · 罚款区间](条文补录001.lean#L678) · [第 46 条 · 罚款区间](条文补录001.lean#L691) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 48 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 49 条 · 何时开始施行](条文补录14201.lean#L73) |
| [邯郸市城市公共汽车客运条例](原文/邯郸市城市公共汽车客运条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L140) · [第 3 条 · 职责分工事项](条文补录801.lean#L101) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 9 条 · 结合特定情况办理](条文补录1801.lean#L12) · [第 10 条 · 并列原则核对](条文补录1401.lean#L117) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 12 条 · 条件义务](条文补录401.lean#L327) · [第 13 条 · 可选办理方式](条文补录3101.lean#L68) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 办理管理主体](条文补录2201.lean#L64) · [第 17 条 · 及时办理](条文补录1201.lean#L39) · [第 18 条 · 全部条件](条文补录001.lean#L711) · [第 19 条 · 分项义务](条文补录301.lean#L158) · [第 20 条 · 数量下限](条文补录101.lean#L206) · [第 21 条 · 提前量](条文补录101.lean#L219) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 23 条 · 条件义务](条文补录401.lean#L340) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 25 条 · 义务](行为规范001.lean#L162) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [27](邯郸市城市公共汽车客运条例.lean#L11) · [第 28 条 · 全部条件](条文补录001.lean#L731) · [第 29 条 · 全部条件](条文补录001.lean#L747) · [第 30 条 · 分项义务](条文补录301.lean#L180) · [31](邯郸市城市公共汽车客运条例.lean#L30) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L123) · [第 33 条 · 年满周岁](条文补录101.lean#L231) · [第 34 条 · 分句条件义务](条文补录601.lean#L170) · [第 35 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 36 条 · 会同办理](条文补录1201.lean#L52) · [第 37 条 · 义务](行为规范001.lean#L166) · [第 38 条 · 义务](行为规范001.lean#L170) · [第 39 条 · 义务](行为规范001.lean#L174) · [第 40 条 · 层级履行核对](条文补录14805.lean#L13) · [第 41 条 · 分项禁止](条文补录301.lean#L204) · [第 42 条 · 清单禁止适用](条文补录2001.lean#L55) · [第 43 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 44 条 · 条件权利行使](条文补录901.lean#L51) · [第 45 条 · 义务](行为规范001.lean#L178) · [第 46 条 · 义务](行为规范001.lean#L182) · [第 47 条 · 义务](行为规范001.lean#L186) · [第 48 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 49 条 · 罚款区间](条文补录001.lean#L763) · [第 50 条 · 罚款区间](条文补录001.lean#L776) · [第 51 条 · 罚款上限](条文补录101.lean#L249) · [第 52 条 · 罚款区间](条文补录001.lean#L789) · [第 53 条 · 罚款区间](条文补录001.lean#L806) · [第 54 条 · 罚款区间](条文补录001.lean#L822) · [第 55 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L28) · [第 56 条 · 罚款区间](条文补录001.lean#L836) · [第 57 条 · 罚款区间](数值规则.lean#L82) · [第 58 条 · 何时开始施行](条文补录001.lean#L849) |
| [邯郸市城市市容和环境卫生条例](原文/邯郸市城市市容和环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8) | 85 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L193) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [7](邯郸市城市市容和环境卫生条例.lean#L11) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 9 条 · 条件义务](条文补录401.lean#L353) · [第 10 条 · 鼓励支持职责核对](条文补录2801.lean#L130) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 13 条 · 办理管理主体](条文补录2201.lean#L77) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 15 条 · 主体许可行为](条文补录901.lean#L64) · [第 16 条 · 义务](行为规范001.lean#L197) · [第 17 条 · 符合要求核对](条文补录3801.lean#L40) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 20 条 · 期限余量](数值规则.lean#L95) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L117) · [第 23 条 · 工作日数余量](条文补录001.lean#L862) · [第 24 条 · 符合要求核对](条文补录3801.lean#L54) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 26 条 · 义务中的两项关联记录](条文补录11901.lean#L29) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 29 条 · 条件义务](条文补录401.lean#L366) · [第 30 条 · 义务和禁令分句分别核对](条文补录14813.lean#L12) · [第 31 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 32 条 · 工作日数余量](条文补录001.lean#L876) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L63) · [34](邯郸市城市市容和环境卫生条例.lean#L27) · [第 35 条 · 及时办理](条文补录1201.lean#L65) · [第 36 条 · 日数余量](条文补录001.lean#L889) · [第 37 条 · 并列行为核对](条文补录2301.lean#L26) · [第 38 条 · 工作日数余量](条文补录001.lean#L904) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 41 条 · 条件义务](条文补录401.lean#L379) · [第 42 条 · 分项义务](条文补录301.lean#L228) · [第 43 条 · 日数余量](条文补录001.lean#L918) · [第 44 条 · 义务](行为规范001.lean#L201) · [第 45 条 · 义务](行为规范001.lean#L205) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 47 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 48 条 · 遵照依据核对](条文补录2701.lean#L129) · [第 49 条 · 及时办理](条文补录1201.lean#L78) · [第 50 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 51 条 · 正向行为及其限定核对](条文补录14202.lean#L12) · [第 52 条 · 禁止行为](条文补录001.lean#L931) · [第 53 条 · 分句前提与独立禁止事项核查](条文补录19701.lean#L28) · [第 54 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 56 条 · 并列义务](条文补录401.lean#L392) · [第 57 条 · 并列行为核对](条文补录2301.lean#L40) · [第 58 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 59 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L45) · [第 60 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 61 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 62 条 · 条件义务](条文补录401.lean#L405) · [第 63 条 · 义务](行为规范001.lean#L209) · [第 64 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 65 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 66 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 67 条 · 义务](行为规范001.lean#L213) · [第 68 条 · 鼓励事项](条文补录1501.lean#L82) · [第 69 条 · 禁止](行为规范001.lean#L217) · [第 70 条 · 禁止](行为规范001.lean#L221) · [第 71 条 · 条件许可行为](条文补录901.lean#L77) · [第 72 条 · 任一情形](条文补录001.lean#L950) · [第 73 条 · 罚款区间](条文补录001.lean#L966) · [第 74 条 · 罚款区间](条文补录001.lean#L990) · [第 75 条 · 任一情形](条文补录001.lean#L1012) · [第 76 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 77 条 · 分项义务](条文补录301.lean#L250) · [第 78 条 · 可选行为记录](条文补录9901.lean#L31) · [第 79 条 · 工作日数余量](条文补录001.lean#L1028) · [第 80 条 · 义务](行为规范001.lean#L225) · [第 81 条 · 任一情形](条文补录001.lean#L1043) · [第 82 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 83 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [第 84 条 · 可选行为逐份记录核对](条文补录9101.lean#L66) · [第 85 条 · 何时开始施行](条文补录14201.lean#L87) |
| [邯郸市城市排水与污水处理条例](原文/邯郸市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L269) · [第 3 条 · 机构身份与职责记录](条文补录14808.lean#L10) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 7 条 · 并列四项任务](条文补录1101.lean#L91) · [第 8 条 · 条件义务](条文补录401.lean#L418) · [第 9 条 · 主体许可行为](条文补录901.lean#L90) · [第 10 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 12 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 13 条 · 日数余量](条文补录001.lean#L1067) · [第 14 条 · 日数余量](条文补录001.lean#L1080) · [第 15 条 · 适用语境与履行义务](条文补录14812.lean#L11) · [第 16 条 · 办理管理主体](条文补录2201.lean#L90) · [第 17 条 · 期限余量](数值规则.lean#L108) · [第 18 条 · 义务](行为规范001.lean#L232) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [20](邯郸市城市排水与污水处理条例.lean#L11) · [第 21 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [22](邯郸市城市排水与污水处理条例.lean#L34) · [第 23 条 · 加强工作](条文补录1701.lean#L38) · [第 24 条 · 并列两项任务](条文补录1101.lean#L104) · [第 25 条 · 遵照依据核对](条文补录2701.lean#L142) · [第 26 条 · 阶段义务](条文补录501.lean#L119) · [第 27 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L137) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 30 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 31 条 · 何时开始施行](条文补录14201.lean#L101) |
| [邯郸市城市更新条例](原文/邯郸市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403) | 49 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 层级履行核对](条文补录4701.lean#L58) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L103) · [第 8 条 · 会同办理](条文补录1201.lean#L91) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L129) · [11](邯郸市城市更新条例.lean#L11) · [第 12 条 · 规划方案核对](条文补录1401.lean#L130) · [13](邯郸市城市更新条例.lean#L40) · [第 14 条 · 义务](行为规范001.lean#L239) · [第 15 条 · 义务](行为规范001.lean#L243) · [第 16 条 · 条件许可行为](条文补录901.lean#L103) · [第 17 条 · 编制文件](条文补录1601.lean#L142) · [第 18 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 19 条 · 分句条件义务](条文补录601.lean#L196) · [第 20 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 21 条 · 加强工作力度核对](条文补录2801.lean#L156) · [第 22 条 · 清单义务适用](条文补录2001.lean#L69) · [第 23 条 · 可选行为记录](条文补录15001.lean#L12) · [第 24 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L116) · [第 26 条 · 及时办理](条文补录1201.lean#L104) · [第 27 条 · 条件义务](条文补录401.lean#L431) · [第 28 条 · 明示途径核对](条文补录2701.lean#L155) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 30 条 · 鼓励事项](条文补录1501.lean#L96) · [第 31 条 · 协同职责核对](条文补录2801.lean#L169) · [第 32 条 · 条件义务](条文补录401.lean#L444) · [第 33 条 · 并列三项任务](条文补录1101.lean#L117) · [第 34 条 · 规定要求核对](条文补录1401.lean#L143) · [第 35 条 · 鼓励事项](条文补录1501.lean#L110) · [第 36 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 37 条 · 数量上限](条文补录101.lean#L260) · [第 38 条 · 数量上限](条文补录101.lean#L271) · [第 39 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 40 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 41 条 · 加强工作](条文补录1701.lean#L51) · [第 42 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 45 条 · 层级履行核对](条文补录4701.lean#L73) · [第 46 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 47 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 48 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 49 条 · 何时开始施行](条文补录001.lean#L1095) |
| [邯郸市城市绿化条例](原文/邯郸市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 直接负责事项](条文补录801.lean#L131) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 5 条 · 义务](行为规范001.lean#L250) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [7](邯郸市城市绿化条例.lean#L11) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 10 条 · 可选办理方式](条文补录3101.lean#L82) · [第 11 条 · 分句条件义务](条文补录601.lean#L209) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 13 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 14 条 · 数量下限](条文补录101.lean#L282) · [15](邯郸市城市绿化条例.lean#L28) · [第 16 条 · 当时履责分支核对](条文补录3701.lean#L152) · [第 17 条 · 条件义务](条文补录401.lean#L457) · [第 18 条 · 事后履责分支核对](条文补录3701.lean#L166) · [第 19 条 · 禁止](行为规范001.lean#L254) · [第 20 条 · 禁止](行为规范001.lean#L258) · [第 21 条 · 义务](行为规范001.lean#L262) · [第 22 条 · 阶段义务](条文补录501.lean#L132) · [第 23 条 · 期限余量](数值规则.lean#L122) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 25 条 · 组织实施主体](条文补录2201.lean#L103) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 27 条 · 同版引款前件](条文补录10201.lean#L12) · [第 28 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 29 条 · 同版引条前件](条文补录10201.lean#L30) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 31 条 · 分句条件义务](条文补录601.lean#L222) · [第 32 条 · 责令事项及前提核对](条文补录13701.lean#L47) · [第 33 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [第 34 条 · 罚款上限](条文补录101.lean#L301) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 38 条 · 条件下的两项义务](条文补录601.lean#L235) · [第 39 条 · 条件许可行为](条文补录901.lean#L129) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 41 条 · 何时开始施行](条文补录14201.lean#L115) |
| [邯郸市基本农田保护管理规定](原文/邯郸市基本农田保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839) | 26 | [第 1 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 2 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L302) · [第 4 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L146) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L168) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 12 条 · 分项义务](条文补录301.lean#L318) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L84) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 15 条 · 条件义务](条文补录401.lean#L470) · [第 16 条 · 会同办理事项与权限核对](条文补录9801.lean#L30) · [17](邯郸市基本农田保护管理规定.lean#L11) · [18](邯郸市基本农田保护管理规定.lean#L49) · [第 19 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 办理管理主体](条文补录2201.lean#L116) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 22 条 · 机关承办候选逐项核对](条文补录6601.lean#L26) · [第 23 条 · 罚款上限](条文补录101.lean#L318) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 26 条 · 何时开始施行](条文补录14201.lean#L129) |
| [邯郸市大气污染防治条例](原文/邯郸市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L340) · [第 3 条 · 职责分工事项](条文补录801.lean#L161) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L91) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L51) · [8](邯郸市大气污染防治条例.lean#L11) · [第 9 条 · 层级履行核对](条文补录4701.lean#L88) · [第 10 条 · 条件义务](条文补录401.lean#L483) · [第 11 条 · 义务](行为规范001.lean#L269) · [第 12 条 · 阶段义务](条文补录501.lean#L145) · [第 13 条 · 许可条件与依据](条文补录2101.lean#L129) · [第 14 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L273) · [第 16 条 · 阶段义务](条文补录501.lean#L158) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L182) · [第 19 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 20 条 · 会同办理](条文补录1201.lean#L117) · [第 21 条 · 罚款区间](条文补录001.lean#L1108) · [第 22 条 · 罚款区间](数值规则.lean#L135) · [第 23 条 · 罚款区间](条文补录001.lean#L1122) · [第 24 条 · 处罚转致核对](条文补录3301.lean#L26) · [25](邯郸市大气污染防治条例.lean#L30) · [第 26 条 · 何时开始施行](条文补录14201.lean#L146) |
| [邯郸市妇女权益保障条例](原文/邯郸市妇女权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L356) · [第 3 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 7 条 · 阶段义务](条文补录501.lean#L171) · [8](邯郸市妇女权益保障条例.lean#L11) · [第 9 条 · 义务与禁止](条文补录601.lean#L248) · [第 10 条 · 并列三项任务](条文补录1101.lean#L130) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 12 条 · 并列两项任务](条文补录1101.lean#L143) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [14](邯郸市妇女权益保障条例.lean#L29) · [第 15 条 · 鼓励事项](条文补录1501.lean#L124) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [17](邯郸市妇女权益保障条例.lean#L45) · [第 18 条 · 前件合读与禁止行为](条文补录15301.lean#L155) · [第 19 条 · 层级履行核对](条文补录4701.lean#L103) · [第 20 条 · 触发事实下的可选路径记录](条文补录14804.lean#L13) · [第 21 条 · 及时办理](条文补录1201.lean#L130) · [第 22 条 · 同句分段核对可选行为与义务](条文补录13001.lean#L30) · [第 23 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 25 条 · 何时开始施行](条文补录14201.lean#L160) |
| [邯郸市学校安全管理条例](原文/邯郸市学校安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c8dc568d) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L372) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [4](邯郸市学校安全管理条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 7 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L147) · [第 9 条 · 义务](行为规范001.lean#L280) · [第 10 条 · 分项义务](条文补录301.lean#L388) · [第 11 条 · 义务](行为规范001.lean#L284) · [12](邯郸市学校安全管理条例.lean#L56) · [第 13 条 · 义务](行为规范001.lean#L288) · [第 14 条 · 义务](行为规范001.lean#L292) · [第 15 条 · 周期办理](条文补录1201.lean#L143) · [第 16 条 · 条件禁止](条文补录401.lean#L496) · [第 17 条 · 禁止](行为规范001.lean#L296) · [第 18 条 · 分句条件义务](条文补录601.lean#L261) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 21 条 · 数量下限](条文补录101.lean#L329) · [第 22 条 · 义务](行为规范001.lean#L300) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L247) · [25](邯郸市学校安全管理条例.lean#L70) · [第 26 条 · 义务](行为规范001.lean#L304) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 28 条 · 义务](行为规范001.lean#L308) · [第 29 条 · 义务](行为规范001.lean#L312) · [第 30 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 31 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 33 条 · 规定要求核对](条文补录1401.lean#L156) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 35 条 · 并列两项任务](条文补录1101.lean#L156) · [第 36 条 · 原则适用核对](条文补录3801.lean#L68) · [第 37 条 · 立即办理](条文补录1201.lean#L156) · [第 38 条 · 阶段义务](条文补录501.lean#L184) · [39](邯郸市学校安全管理条例.lean#L81) · [第 40 条 · 期限余量](数值规则.lean#L149) · [第 41 条 · 单独分句中的履行义务](条文补录16401.lean#L47) · [第 42 条 · 义务](行为规范001.lean#L316) · [43](邯郸市学校安全管理条例.lean#L26) · [第 44 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 46 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 48 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 49 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L25) · [第 50 条 · 何时开始施行](条文补录14201.lean#L174) |
| [邯郸市居住证条例](原文/邯郸市居住证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L411) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [7](邯郸市居住证条例.lean#L65) · [第 8 条 · 条件许可行为](条文补录901.lean#L142) · [第 9 条 · 条件许可行为](条文补录901.lean#L155) · [10](邯郸市居住证条例.lean#L11) · [第 11 条 · 可选行为记录](条文补录9901.lean#L50) · [第 12 条 · 条件许可行为](条文补录901.lean#L168) · [第 13 条 · 期限余量](数值规则.lean#L162) · [第 14 条 · 协助职责核对](条文补录2801.lean#L195) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 16 条 · 制度运行与推行核对](条文补录14807.lean#L11) · [第 17 条 · 任一情形](条文补录001.lean#L1135) · [第 18 条 · 阶段义务](条文补录501.lean#L197) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 20 条 · 并列时效核对](条文补录2301.lean#L54) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 22 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 23 条 · 及时办理](条文补录1201.lean#L169) · [第 24 条 · 条件义务](条文补录401.lean#L509) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 27 条 · 任一情形](条文补录001.lean#L1152) · [第 28 条 · 罚款区间](条文补录001.lean#L1168) · [29](邯郸市居住证条例.lean#L34) · [30](邯郸市居住证条例.lean#L85) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L96) · [第 33 条 · 何时开始施行](条文补录14201.lean#L188) |
| [邯郸市市政设施条例](原文/邯郸市市政设施条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016247ac85821d7f) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L207) · [7](邯郸市市政设施条例.lean#L52) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 10 条 · 协调关系核对](条文补录2701.lean#L181) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L287) · [第 12 条 · 阶段义务](条文补录501.lean#L210) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 15 条 · 义务](行为规范001.lean#L323) · [16](邯郸市市政设施条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L327) · [第 18 条 · 并列行为核对](条文补录2301.lean#L68) · [第 19 条 · 在字限定与同案行为核对](条文补录8101.lean#L26) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [21](邯郸市市政设施条例.lean#L66) · [第 22 条 · 条件义务](条文补录401.lean#L522) · [第 23 条 · 义务](行为规范001.lean#L331) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 25 条 · 禁止行为](条文补录001.lean#L1184) · [26](邯郸市市政设施条例.lean#L81) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L313) · [第 28 条 · 办理管理主体](条文补录2201.lean#L129) · [第 29 条 · 阶段义务](条文补录501.lean#L223) · [第 30 条 · 条件义务](条文补录401.lean#L535) · [第 31 条 · 期限余量](数值规则.lean#L178) · [第 32 条 · 阶段义务](条文补录501.lean#L236) · [第 33 条 · 工作日数余量](条文补录001.lean#L1208) · [第 34 条 · 与字限定与同案行为核对](条文补录8101.lean#L41) · [第 35 条 · 义务](行为规范001.lean#L335) · [第 36 条 · 工作日数余量](条文补录001.lean#L1224) · [第 37 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L62) · [38](邯郸市市政设施条例.lean#L27) · [第 39 条 · 及时办理](条文补录1201.lean#L182) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L263) · [第 41 条 · 工作日数余量](条文补录001.lean#L1239) · [第 42 条 · 全部条件](条文补录001.lean#L1253) · [第 43 条 · 条件义务](条文补录401.lean#L548) · [第 44 条 · 义务](行为规范001.lean#L339) · [第 45 条 · 工作日数余量](条文补录001.lean#L1272) · [第 46 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 47 条 · 义务](行为规范001.lean#L343) · [第 48 条 · 罚款区间](条文补录001.lean#L1285) · [第 49 条 · 罚款区间](条文补录001.lean#L1307) · [第 50 条 · 罚款上限](条文补录101.lean#L342) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 52 条 · 何时开始施行](条文补录14201.lean#L202) |
| [邯郸市建筑垃圾处置条例](原文/邯郸市建筑垃圾处置条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae60848e6679) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14806.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L206) · [第 6 条 · 直接负责事项](条文补录801.lean#L221) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 8 条 · 义务](行为规范001.lean#L350) · [第 9 条 · 工作日数余量](条文补录001.lean#L1324) · [第 10 条 · 义务](行为规范001.lean#L354) · [第 11 条 · 义务](行为规范001.lean#L358) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 13 条 · 办理管理主体](条文补录2201.lean#L142) · [第 14 条 · 分项义务](条文补录301.lean#L427) · [第 15 条 · 明示途径核对](条文补录2701.lean#L194) · [16](邯郸市建筑垃圾处置条例.lean#L11) · [第 17 条 · 禁止](行为规范001.lean#L362) · [第 18 条 · 全部条件](条文补录001.lean#L1337) · [第 19 条 · 工作日数余量](条文补录001.lean#L1355) · [20](邯郸市建筑垃圾处置条例.lean#L28) · [第 21 条 · 组织职责核对](条文补录2801.lean#L208) · [第 22 条 · 全部条件](条文补录001.lean#L1368) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L299) · [第 24 条 · 阶段义务](条文补录501.lean#L249) · [第 25 条 · 可选办理方式](条文补录3101.lean#L110) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 27 条 · 义务](行为规范001.lean#L366) · [第 28 条 · 并列两项任务](条文补录1101.lean#L169) · [第 29 条 · 罚款区间](数值规则.lean#L192) · [第 30 条 · 罚款区间](条文补录001.lean#L1386) · [第 31 条 · 罚款区间](条文补录001.lean#L1399) · [第 32 条 · 任一情形](条文补录001.lean#L1413) · [第 33 条 · 罚款区间](条文补录001.lean#L1430) · [第 34 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 36 条 · 何时开始施行](条文补录001.lean#L1447) |
| [邯郸市志愿服务条例](原文/邯郸市志愿服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L444) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 直接负责事项](条文补录801.lean#L236) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 7 条 · 鼓励事项](条文补录1501.lean#L138) · [第 8 条 · 鼓励事项](条文补录1501.lean#L152) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 11 条 · 鼓励事项](条文补录1501.lean#L166) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 13 条 · 主体许可行为](条文补录901.lean#L181) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L168) · [第 15 条 · 义务](行为规范001.lean#L19) · [第 16 条 · 两项禁止](条文补录601.lean#L326) · [第 17 条 · 并列行为核对](条文补录2301.lean#L82) · [18](邯郸市志愿服务条例.lean#L11) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L281) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [23](邯郸市志愿服务条例.lean#L28) · [第 24 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 25 条 · 何时开始施行](条文补录14201.lean#L216) |
| [邯郸市文物保护管理规定](原文/邯郸市文物保护管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 3 条 · 可选办理方式](条文补录3101.lean#L124) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 5 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 6 条 · 办理管理主体](条文补录2201.lean#L155) · [第 7 条 · 前件合读与禁止行为](条文补录15301.lean#L299) · [第 8 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L12) · [第 9 条 · 组织实施主体](条文补录2201.lean#L168) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L312) · [11](邯郸市文物保护管理规定.lean#L11) · [第 12 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 14 条 · 办理管理主体](条文补录2201.lean#L181) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 16 条 · 阶段义务](条文补录501.lean#L262) · [第 17 条 · 立即办理](条文补录1201.lean#L195) · [第 18 条 · 适用语境与禁止行为](条文补录13801.lean#L28) · [第 19 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L29) · [第 20 条 · 期限余量](数值规则.lean#L205) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 22 条 · 罚款上限](条文补录101.lean#L356) · [第 23 条 · 任一情形](条文补录001.lean#L1460) · [24](邯郸市文物保护管理规定.lean#L27) · [第 25 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 27 条 · 何时开始施行](条文补录14201.lean#L230) |
| [邯郸市新型墙体材料与建筑保温材料促进条例](原文/邯郸市新型墙体材料与建筑保温材料促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128078daa4962) | 18 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L460) · [第 3 条 · 直接负责事项](条文补录801.lean#L251) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 5 条 · 义务](行为规范001.lean#L373) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 8 条 · 标准规范核对](条文补录1401.lean#L182) · [第 9 条 · 并列行为核对](条文补录2301.lean#L96) · [第 10 条 · 条件义务](条文补录401.lean#L561) · [11](邯郸市新型墙体材料与建筑保温材料促进条例.lean#L11) · [第 12 条 · 并列两项任务](条文补录1101.lean#L182) · [第 13 条 · 并列行为核对](条文补录2301.lean#L110) · [第 14 条 · 数量下限](条文补录101.lean#L367) · [第 15 条 · 罚款区间](数值规则.lean#L218) · [16](邯郸市新型墙体材料与建筑保温材料促进条例.lean#L35) · [第 17 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 18 条 · 何时开始施行](条文补录14201.lean#L247) |
| [邯郸市村庄建设条例](原文/邯郸市村庄建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a41f7d90a2c) | 38 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L40) · [第 3 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 4 条 · 直接负责事项](条文补录801.lean#L266) · [第 5 条 · 鼓励事项](条文补录1501.lean#L194) · [第 6 条 · 层级履行核对](条文补录4701.lean#L118) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 8 条 · 并列三项任务](条文补录1101.lean#L195) · [第 9 条 · 数量下限](条文补录101.lean#L379) · [第 10 条 · 明确事项核对](条文补录3001.lean#L25) · [第 11 条 · 协调关系核对](条文补录2701.lean#L207) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L103) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 14 条 · 并列两项任务](条文补录1101.lean#L208) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 16 条 · 办理依据核对](条文补录3801.lean#L82) · [第 17 条 · 条件义务](条文补录401.lean#L574) · [第 18 条 · 加强工作](条文补录1701.lean#L64) · [第 19 条 · 适用语境与选择办理](条文补录13801.lean#L45) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L259) · [21](邯郸市村庄建设条例.lean#L11) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 23 条 · 加强工作力度核对](条文补录2801.lean#L221) · [第 24 条 · 办理程度核对](条文补录2501.lean#L104) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 办理程度核对](条文补录2501.lean#L117) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L116) · [28](邯郸市村庄建设条例.lean#L27) · [第 29 条 · 同案两步履行核对](条文补录6001.lean#L70) · [第 30 条 · 义务](行为规范001.lean#L380) · [第 31 条 · 明示途径核对](条文补录2701.lean#L233) · [第 32 条 · 义务](行为规范001.lean#L384) · [第 33 条 · 义务](行为规范001.lean#L388) · [第 34 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 35 条 · 处罚条件及认定核对](条文补录13701.lean#L83) · [第 36 条 · 罚款区间](数值规则.lean#L233) · [第 37 条 · 罚款区间](条文补录001.lean#L1476) · [第 38 条 · 何时开始施行](条文补录14201.lean#L261) |
| [邯郸市气象灾害防御条例](原文/邯郸市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc) | 29 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L479) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 6 条 · 义务](行为规范001.lean#L395) · [第 7 条 · 分项义务](条文补录301.lean#L496) · [第 8 条 · 协调关系核对](条文补录2701.lean#L246) · [9](邯郸市气象灾害防御条例.lean#L11) · [第 10 条 · 层级履行核对](条文补录4701.lean#L133) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L129) · [第 15 条 · 并列义务](条文补录401.lean#L587) · [第 16 条 · 并列行为核对](条文补录2301.lean#L124) · [第 17 条 · 及时办理](条文补录1201.lean#L208) · [第 18 条 · 并列行为核对](条文补录2301.lean#L138) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L351) · [20](邯郸市气象灾害防御条例.lean#L41) · [第 21 条 · 并列行为核对](条文补录2301.lean#L152) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L142) · [第 23 条 · 分项义务](条文补录301.lean#L518) · [第 24 条 · 及时办理](条文补录1201.lean#L221) · [第 25 条 · 阶段义务](条文补录501.lean#L275) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 27 条 · 罚款区间](数值规则.lean#L246) · [第 28 条 · 罚款上限](条文补录101.lean#L394) · [第 29 条 · 何时开始施行](条文补录14201.lean#L275) |
| [邯郸市水利工程管理条例](原文/邯郸市水利工程管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817) | 27 | [第 1 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L281) · [第 4 条 · 办理管理主体](条文补录2201.lean#L194) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L402) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L364) · [9](邯郸市水利工程管理条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 11 条 · 条件义务](条文补录401.lean#L600) · [第 12 条 · 制定编制主体](条文补录2201.lean#L207) · [第 13 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 14 条 · 明示同意或批准门槛核对](条文补录6901.lean#L40) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L180) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 17 条 · 必经手续要求](条文补录3501.lean#L13) · [第 18 条 · 制定文件](条文补录1601.lean#L285) · [19](邯郸市水利工程管理条例.lean#L57) · [第 20 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [21](邯郸市水利工程管理条例.lean#L30) · [第 22 条 · 罚款区间](条文补录001.lean#L1493) · [第 23 条 · 罚款区间](条文补录001.lean#L1510) · [第 24 条 · 任一情形](条文补录001.lean#L1528) · [第 25 条 · 罚款区间](数值规则.lean#L259) · [第 26 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 27 条 · 何时开始施行](条文补录14201.lean#L289) |
| [邯郸市水土保持管理条例](原文/邯郸市水土保持管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L96) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [4](邯郸市水土保持管理条例.lean#L11) · [第 5 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 7 条 · 分句条件义务](条文补录601.lean#L339) · [第 8 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L416) · [第 11 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 12 条 · 工作日数余量](条文补录001.lean#L1544) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 14 条 · 单字义务词与主语或事项与履行记录](条文补录18301.lean#L30) · [第 15 条 · 办理管理主体](条文补录2201.lean#L220) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L194) · [第 18 条 · 可选行为记录](条文补录9901.lean#L69) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 20 条 · 普遍禁止](条文补录701.lean#L66) · [21](邯郸市水土保持管理条例.lean#L27) · [第 22 条 · 罚款区间](条文补录001.lean#L1561) · [第 23 条 · 罚款区间](条文补录001.lean#L1574) · [第 24 条 · 罚款区间](条文补录001.lean#L1589) · [第 25 条 · 罚款区间](条文补录001.lean#L1602) · [第 26 条 · 罚款区间](数值规则.lean#L272) · [第 27 条 · 罚款区间](条文补录001.lean#L1618) · [第 28 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L28) · [第 29 条 · 追责前提及认定核对](条文补录13701.lean#L101) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 31 条 · 何时开始施行](条文补录14201.lean#L306) |
| [邯郸市水网建设与保护条例](原文/邯郸市水网建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f49a0c96274a4) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 4 条 · 直接负责事项](条文补录801.lean#L296) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [7](邯郸市水网建设与保护条例.lean#L11) · [第 8 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L42) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L215) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 15 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 16 条 · 两项禁止](条文补录601.lean#L365) · [第 17 条 · 必经手续要求](条文补录3501.lean#L27) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L32) · [19](邯郸市水网建设与保护条例.lean#L27) · [第 20 条 · 办理管理主体](条文补录2201.lean#L233) · [第 21 条 · 办理管理主体](条文补录2201.lean#L246) · [第 22 条 · 组织实施主体](条文补录2201.lean#L259) · [第 23 条 · 职责分工事项](条文补录801.lean#L311) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 25 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [26](邯郸市水网建设与保护条例.lean#L56) · [第 27 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [28](邯郸市水网建设与保护条例.lean#L66) · [第 29 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 30 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 32 条 · 批准或同意等前提](条文补录501.lean#L288) · [33](邯郸市水网建设与保护条例.lean#L76) · [第 34 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 35 条 · 制度运行与推行核对](条文补录7201.lean#L71) · [第 36 条 · 地方措施的行为与目标分别核实](条文补录24101.lean#L12) · [第 37 条 · 履职行为行政处分核对](条文补录3401.lean#L40) · [第 38 条 · 罚款区间](数值规则.lean#L285) · [第 39 条 · 任一情形](条文补录001.lean#L1631) · [第 40 条 · 任一情形](条文补录001.lean#L1649) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 42 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 43 条 · 何时开始施行](条文补录14201.lean#L323) |
| [邯郸市水资源管理条例](原文/邯郸市水资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd4017699018dad1d9e) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 地域和事项](条文补录301.lean#L539) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 适应关系核对](条文补录2701.lean#L259) · [第 6 条 · 层级履行核对](条文补录4701.lean#L148) · [第 7 条 · 义务](行为规范001.lean#L409) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 9 条 · 期限余量](数值规则.lean#L299) · [第 10 条 · 条件禁止](条文补录401.lean#L613) · [11](邯郸市水资源管理条例.lean#L11) · [第 12 条 · 分句条件义务](条文补录601.lean#L378) · [第 13 条 · 条件义务](条文补录401.lean#L626) · [第 14 条 · 办理管理主体](条文补录2201.lean#L272) · [第 15 条 · 义务](行为规范001.lean#L413) · [16](邯郸市水资源管理条例.lean#L26) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [第 18 条 · 鼓励事项](条文补录1501.lean#L208) · [第 19 条 · 纳入或列入事项](条文补录1601.lean#L311) · [第 20 条 · 鼓励事项](条文补录1501.lean#L222) · [第 21 条 · 会同办理](条文补录1201.lean#L234) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 23 条 · 义务](行为规范001.lean#L417) · [第 24 条 · 工作日数余量](条文补录001.lean#L1665) · [第 25 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 26 条 · 当时履责分支核对](条文补录3701.lean#L208) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L272) · [第 28 条 · 条件义务](条文补录401.lean#L639) · [第 29 条 · 普遍禁止](条文补录701.lean#L79) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 32 条 · 分句条件义务](条文补录601.lean#L391) · [第 33 条 · 会同办理](条文补录1201.lean#L247) · [第 34 条 · 义务与禁止](条文补录601.lean#L404) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 36 条 · 普遍禁止](条文补录701.lean#L92) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 38 条 · 罚款区间](条文补录001.lean#L1679) · [第 39 条 · 处理依据转引核对](条文补录13701.lean#L119) · [第 40 条 · 条件许可行为](条文补录901.lean#L194) · [第 41 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 42 条 · 何时开始施行](条文补录14201.lean#L337) |
| [邯郸市消防车通道管理条例](原文/邯郸市消防车通道管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761e00b537a5d) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L326) · [第 2 条 · 地域和事项](条文补录301.lean#L555) · [第 3 条 · 并列义务](条文补录401.lean#L652) · [第 4 条 · 清单义务适用](条文补录2001.lean#L97) · [第 5 条 · 清单义务适用](条文补录2001.lean#L111) · [第 6 条 · 清单义务适用](条文补录2001.lean#L125) · [第 7 条 · 清单义务适用](条文补录2001.lean#L139) · [第 8 条 · 清单义务适用](条文补录2001.lean#L153) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 10 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L114) · [第 11 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 12 条 · 建立与健全事项](条文补录1601.lean#L324) · [第 13 条 · 清单义务适用](条文补录2001.lean#L167) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L417) · [15](邯郸市消防车通道管理条例.lean#L11) · [第 16 条 · 标准规范核对](条文补录1401.lean#L195) · [第 17 条 · 条件义务](条文补录401.lean#L665) · [18](邯郸市消防车通道管理条例.lean#L27) · [第 19 条 · 罚款区间](数值规则.lean#L313) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 21 条 · 完整引文语境下的履行义务](条文补录17801.lean#L47) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 23 条 · 何时开始施行](条文补录001.lean#L1698) |
| [邯郸市滏阳河管理条例](原文/邯郸市滏阳河管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L208) · [第 4 条 · 职责分工事项](条文补录801.lean#L341) · [第 5 条 · 义务](行为规范001.lean#L424) · [第 6 条 · 义务](行为规范001.lean#L428) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 8 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L42) · [第 9 条 · 征求职责核对](条文补录2801.lean#L234) · [第 10 条 · 并列行为核对](条文补录2301.lean#L166) · [第 11 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [12](邯郸市滏阳河管理条例.lean#L11) · [13](邯郸市滏阳河管理条例.lean#L55) · [第 14 条 · 行动时效性核对](条文补录2501.lean#L130) · [第 15 条 · 报经批准等前提核验](条文补录29201.lean#L26) · [第 16 条 · 并列义务](条文补录401.lean#L678) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 18 条 · 符合要求核对](条文补录3801.lean#L110) · [第 19 条 · 禁止行为](条文补录001.lean#L1711) · [第 20 条 · 禁止行为](条文补录001.lean#L1729) · [第 21 条 · 条件义务](条文补录401.lean#L691) · [第 22 条 · 义务](行为规范001.lean#L432) · [23](邯郸市滏阳河管理条例.lean#L27) · [第 24 条 · 并列行为核对](条文补录2301.lean#L180) · [25](邯郸市滏阳河管理条例.lean#L73) · [第 26 条 · 制定编制主体](条文补录2201.lean#L285) · [第 27 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 制定编制主体](条文补录2201.lean#L298) · [第 29 条 · 行动优先性核对](条文补录2501.lean#L143) · [第 30 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 31 条 · 罚款区间](条文补录001.lean#L1750) · [第 32 条 · 罚款区间](条文补录001.lean#L1763) · [第 33 条 · 同版引条前件](条文补录10201.lean#L48) · [第 34 条 · 罚款上限](条文补录101.lean#L405) · [第 35 条 · 罚款区间](数值规则.lean#L326) · [第 36 条 · 任一情形](条文补录001.lean#L1776) · [37](邯郸市滏阳河管理条例.lean#L83) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L247) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 40 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 41 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 42 条 · 何时开始施行](条文补录14201.lean#L351) |
| [邯郸市烈士纪念设施保护条例](原文/邯郸市烈士纪念设施保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e19a17e3f2b) | 24 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L572) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 4 条 · 层级职责核对](条文补录4701.lean#L163) · [第 5 条 · 职责分工事项](条文补录801.lean#L356) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L337) · [7](邯郸市烈士纪念设施保护条例.lean#L11) · [8](邯郸市烈士纪念设施保护条例.lean#L29) · [第 9 条 · 义务](行为规范001.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L30) · [第 11 条 · 免费办理](条文补录1201.lean#L260) · [第 12 条 · 义务](行为规范001.lean#L34) · [第 13 条 · 义务](行为规范001.lean#L38) · [第 14 条 · 义务](行为规范001.lean#L42) · [第 15 条 · 义务](行为规范001.lean#L46) · [第 16 条 · 义务](行为规范001.lean#L50) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 18 条 · 两项禁止](条文补录601.lean#L430) · [第 19 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 20 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 24 条 · 何时开始施行](条文补录14201.lean#L365) |
| [邯郸市燃气管理条例](原文/邯郸市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 直接负责事项](条文补录801.lean#L371) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 加强工作](条文补录1701.lean#L77) · [第 6 条 · 支持职责核对](条文补录2801.lean#L247) · [7](邯郸市燃气管理条例.lean#L11) · [第 8 条 · 分句条件义务](条文补录601.lean#L443) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L192) · [第 11 条 · 分句条件禁止](条文补录601.lean#L456) · [第 12 条 · 提前量](条文补录101.lean#L419) · [第 13 条 · 期限余量](数值规则.lean#L341) · [第 14 条 · 并列两项任务](条文补录1101.lean#L221) · [第 15 条 · 及时办理](条文补录1201.lean#L273) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 17 条 · 全部条件](条文补录001.lean#L1792) · [第 18 条 · 禁止行为](条文补录001.lean#L1810) · [第 19 条 · 数量下限](条文补录101.lean#L430) · [第 20 条 · 提前量](条文补录101.lean#L448) · [第 21 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 22 条 · 义务](行为规范001.lean#L439) · [第 23 条 · 工作日数余量](条文补录001.lean#L1832) · [第 24 条 · 义务](行为规范001.lean#L443) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L469) · [第 26 条 · 提前量](条文补录101.lean#L461) · [第 27 条 · 条件许可行为](条文补录901.lean#L207) · [第 28 条 · 及时办理](条文补录1201.lean#L286) · [第 29 条 · 工作日数余量](条文补录001.lean#L1846) · [第 30 条 · 建立与健全事项](条文补录1601.lean#L350) · [第 31 条 · 同句分段核对禁止与禁止](条文补录14809.lean#L12) · [第 32 条 · 分项义务](条文补录301.lean#L588) · [33](邯郸市燃气管理条例.lean#L30) · [第 34 条 · 义务](行为规范001.lean#L447) · [第 35 条 · 配合职责核对](条文补录2801.lean#L260) · [第 36 条 · 义务](行为规范001.lean#L451) · [第 37 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 38 条 · 规定要求核对](条文补录1401.lean#L221) · [第 39 条 · 禁止行为](条文补录001.lean#L1859) · [第 40 条 · 义务](行为规范001.lean#L455) · [第 41 条 · 日数余量](条文补录001.lean#L1880) · [第 42 条 · 依指定依据办理](条文补录1201.lean#L299) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L371) · [第 44 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 45 条 · 禁止行为](条文补录001.lean#L1893) · [第 46 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 47 条 · 立即办理](条文补录1201.lean#L312) · [第 48 条 · 前件合读与选择办理](条文补录15301.lean#L389) · [第 49 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 50 条 · 鼓励事项](条文补录1501.lean#L236) · [第 51 条 · 加强工作](条文补录1701.lean#L90) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 53 条 · 按引导语核对前两项的归属](条文补录16301.lean#L249) · [第 54 条 · 法律法规转致](条文补录1001.lean#L325) · [第 55 条 · 何时开始施行](条文补录14201.lean#L379) |
| [邯郸市爱国卫生条例](原文/邯郸市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755) | 30 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L607) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L272) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 6 条 · 鼓励事项](条文补录1501.lean#L250) · [第 7 条 · 普遍义务](条文补录701.lean#L105) · [8](邯郸市爱国卫生条例.lean#L66) · [9](邯郸市爱国卫生条例.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 13 条 · 组织开展活动](条文补录1701.lean#L116) · [第 14 条 · 条件权利行使](条文补录901.lean#L220) · [第 15 条 · 分项义务](条文补录301.lean#L624) · [第 16 条 · 分项义务](条文补录301.lean#L647) · [第 17 条 · 加强工作](条文补录1701.lean#L129) · [第 18 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 19 条 · 并列行为核对](条文补录2301.lean#L194) · [第 20 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 21 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 23 条 · 建立与健全事项](条文补录1601.lean#L389) · [第 24 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L325) · [26](邯郸市爱国卫生条例.lean#L34) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L42) · [28](邯郸市爱国卫生条例.lean#L90) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 何时开始施行](条文补录001.lean#L1913) |
| [邯郸市电梯安全管理条例](原文/邯郸市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 地域和事项](条文补录301.lean#L693) · [第 3 条 · 原则适用核对](条文补录3801.lean#L124) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L386) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 8 条 · 清单义务适用](条文补录2001.lean#L181) · [第 9 条 · 义务](行为规范001.lean#L469) · [第 10 条 · 义务](行为规范001.lean#L473) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 12 条 · 日数余量](条文补录001.lean#L1953) · [第 13 条 · 日数余量](条文补录001.lean#L1967) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L210) · [第 15 条 · 配合职责核对](条文补录2801.lean#L286) · [第 16 条 · 鼓励事项](条文补录1501.lean#L292) · [17](邯郸市电梯安全管理条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L477) · [第 19 条 · 清单义务适用](条文补录2001.lean#L195) · [20](邯郸市电梯安全管理条例.lean#L33) · [第 21 条 · 义务](行为规范001.lean#L481) · [第 22 条 · 决定审批主体](条文补录2201.lean#L311) · [第 23 条 · 工作日数余量](条文补录001.lean#L1980) · [第 24 条 · 分项禁止](条文补录301.lean#L710) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 26 条 · 期限余量](数值规则.lean#L368) · [第 27 条 · 数量下限](条文补录101.lean#L472) · [第 28 条 · 任一情形](条文补录001.lean#L1995) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 30 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 31 条 · 并列行为核对](条文补录2301.lean#L208) · [第 32 条 · 日数余量](条文补录001.lean#L2012) · [第 33 条 · 工作日数余量](条文补录001.lean#L2025) · [第 34 条 · 列举情形择一核对](条文补录4201.lean#L151) · [第 35 条 · 条件义务](条文补录401.lean#L717) · [第 36 条 · 阶段义务](条文补录501.lean#L314) · [第 37 条 · 直接负责事项](条文补录801.lean#L401) · [第 38 条 · 义务](行为规范001.lean#L485) · [第 39 条 · 直接负责事项](条文补录801.lean#L416) · [第 40 条 · 条件义务](条文补录401.lean#L730) · [第 41 条 · 立即办理](条文补录1201.lean#L338) · [第 42 条 · 鼓励事项](条文补录1501.lean#L306) · [第 43 条 · 义务](行为规范001.lean#L489) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 45 条 · 义务](行为规范001.lean#L493) · [第 46 条 · 义务](行为规范001.lean#L497) · [第 47 条 · 工作日数余量](条文补录001.lean#L2045) · [第 48 条 · 逐项权限核对](条文补录4301.lean#L44) · [第 49 条 · 任一情形](条文补录001.lean#L2059) · [第 50 条 · 罚款区间](条文补录001.lean#L2075) · [第 51 条 · 任一情形](条文补录001.lean#L2091) · [第 52 条 · 罚款区间](条文补录001.lean#L2106) · [第 53 条 · 罚款区间](条文补录001.lean#L2127) · [第 54 条 · 罚款区间](条文补录001.lean#L2140) · [第 55 条 · 罚款区间](条文补录001.lean#L2153) · [第 56 条 · 任一情形](条文补录001.lean#L2166) · [第 57 条 · 罚款区间](条文补录001.lean#L2184) · [第 58 条 · 罚款区间](条文补录001.lean#L2202) · [第 59 条 · 罚款区间](条文补录001.lean#L2215) · [第 60 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 61 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 62 条 · 何时开始施行](条文补录001.lean#L2228) |
| [邯郸市磁州窑文化保护传承利用条例](原文/邯郸市磁州窑文化保护传承利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ae5d5a396664) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 地域和事项](条文补录301.lean#L733) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 5 条 · 义务](行为规范001.lean#L504) · [第 6 条 · 直接负责事项](条文补录801.lean#L431) · [第 7 条 · 义务](行为规范001.lean#L508) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 9 条 · 义务](行为规范001.lean#L512) · [10](邯郸市磁州窑文化保护传承利用条例.lean#L11) · [第 11 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 12 条 · 数量下限](条文补录101.lean#L494) · [13](邯郸市磁州窑文化保护传承利用条例.lean#L33) · [第 14 条 · 并列行为核对](条文补录2301.lean#L222) · [第 15 条 · 义务](行为规范001.lean#L516) · [第 16 条 · 义务](行为规范001.lean#L520) · [第 17 条 · 义务](行为规范001.lean#L524) · [第 18 条 · 义务](行为规范001.lean#L528) · [第 19 条 · 层级履行核对](条文补录4701.lean#L178) · [第 20 条 · 义务](行为规范001.lean#L532) · [第 21 条 · 义务](行为规范001.lean#L536) · [第 22 条 · 义务](行为规范001.lean#L540) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 24 条 · 义务](行为规范001.lean#L544) · [第 25 条 · 义务](行为规范001.lean#L548) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 27 条 · 义务](行为规范001.lean#L552) · [第 28 条 · 义务](行为规范001.lean#L556) · [第 29 条 · 纳入或列入事项](条文补录1601.lean#L402) · [第 30 条 · 义务](行为规范001.lean#L560) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L97) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 35 条 · 何时开始施行](条文补录001.lean#L2241) |
| [邯郸市职业教育校企合作促进条例](原文/邯郸市职业教育校企合作促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128167cfc5733) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L749) · [第 3 条 · 并列原则核对](条文补录1401.lean#L260) · [第 4 条 · 层级履行核对](条文补录4701.lean#L193) · [第 5 条 · 直接负责事项](条文补录801.lean#L446) · [第 6 条 · 可选办理方式](条文补录3101.lean#L138) · [第 7 条 · 数量下限](条文补录101.lean#L511) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L415) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [10](邯郸市职业教育校企合作促进条例.lean#L11) · [11](邯郸市职业教育校企合作促进条例.lean#L35) · [第 12 条 · 义务](行为规范001.lean#L57) · [第 13 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 14 条 · 义务](行为规范001.lean#L61) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 16 条 · 并列义务](条文补录401.lean#L743) · [第 17 条 · 义务](行为规范001.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L69) · [第 19 条 · 并列义务](条文补录401.lean#L756) · [第 20 条 · 义务](行为规范001.lean#L73) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 22 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 23 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 24 条 · 何时开始施行](条文补录14201.lean#L393) |
| [邯郸市见义勇为人员奖励和保障条例](原文/邯郸市见义勇为人员奖励和保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270) | 40 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L228) · [第 5 条 · 主体许可行为](条文补录901.lean#L233) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L298) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 8 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 9 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L165) · [第 10 条 · 履行方式限定核对](条文补录6201.lean#L74) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 12 条 · 条件许可行为](条文补录901.lean#L246) · [第 13 条 · 期限余量](数值规则.lean#L381) · [第 14 条 · 及时办理](条文补录1201.lean#L351) · [第 15 条 · 逐年办理](条文补录1201.lean#L364) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [17](邯郸市见义勇为人员奖励和保障条例.lean#L11) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [19](邯郸市见义勇为人员奖励和保障条例.lean#L46) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L428) · [第 21 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 22 条 · 当时履责分支核对](条文补录3701.lean#L222) · [第 23 条 · 分句条件义务](条文补录601.lean#L482) · [第 24 条 · 分句条件义务](条文补录601.lean#L495) · [第 25 条 · 鼓励事项](条文补录1501.lean#L320) · [第 26 条 · 条件义务](条文补录401.lean#L769) · [第 27 条 · 加强工作](条文补录1701.lean#L142) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L311) · [第 29 条 · 并列两项任务](条文补录1101.lean#L273) · [第 30 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 31 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 32 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 33 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L567) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L266) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L165) · [第 37 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 38 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 39 条 · 直接适用与事项核对](条文补录8501.lean#L109) · [第 40 条 · 何时开始施行](条文补录001.lean#L2254) |
| [邯郸市跃峰渠保护条例](原文/邯郸市跃峰渠保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 4 条 · 义务](行为规范001.lean#L574) · [第 5 条 · 义务](行为规范001.lean#L578) · [第 6 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 7 条 · 并列主体义务核对](条文补录14810.lean#L11) · [8](邯郸市跃峰渠保护条例.lean#L11) · [9](邯郸市跃峰渠保护条例.lean#L30) · [第 10 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 11 条 · 办理管理主体](条文补录2201.lean#L324) · [第 12 条 · 禁止行为](条文补录001.lean#L2267) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 14 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 16 条 · 义务](行为规范001.lean#L582) · [第 17 条 · 义务](行为规范001.lean#L586) · [第 18 条 · 义务](行为规范001.lean#L590) · [第 19 条 · 罚款区间](条文补录001.lean#L2289) · [第 20 条 · 罚款区间](条文补录001.lean#L2302) · [第 21 条 · 罚款区间](条文补录001.lean#L2315) · [第 22 条 · 罚款区间](数值规则.lean#L395) · [第 23 条 · 罚款区间](条文补录001.lean#L2330) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 25 条 · 责令事项及前提核对](条文补录13701.lean#L155) · [第 26 条 · 分句条件义务](条文补录601.lean#L508) · [第 27 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 28 条 · 何时开始施行](条文补录14201.lean#L407) |
| [邯郸市防洪条例](原文/邯郸市防洪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d066f5e3d) | 36 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L152) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 4 条 · 主体许可行为](条文补录901.lean#L259) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 6 条 · 制度实行的事项与前提](条文补录25201.lean#L12) · [第 7 条 · 制定编制主体](条文补录2201.lean#L337) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 9 条 · 并列四项任务](条文补录1101.lean#L286) · [第 10 条 · 义务](行为规范001.lean#L597) · [第 11 条 · 结合情形核对](条文补录2701.lean#L324) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L337) · [第 13 条 · 制定文件](条文补录1601.lean#L454) · [第 14 条 · 义务](行为规范001.lean#L601) · [第 15 条 · 直接负责事项](条文补录801.lean#L461) · [16](邯郸市防洪条例.lean#L11) · [第 17 条 · 阶段禁止](条文补录501.lean#L327) · [第 18 条 · 期限余量](数值规则.lean#L408) · [第 19 条 · 擅自行为限制](条文补录1301.lean#L533) · [第 20 条 · 组织活动](条文补录1701.lean#L155) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 22 条 · 编制文件](条文补录1601.lean#L467) · [23](邯郸市防洪条例.lean#L48) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 25 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 26 条 · 建立与健全事项](条文补录1601.lean#L480) · [27](邯郸市防洪条例.lean#L91) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L363) · [第 30 条 · 任一情形](条文补录001.lean#L2343) · [第 31 条 · 罚款区间](条文补录001.lean#L2360) · [第 32 条 · 任一情形](条文补录001.lean#L2376) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L179) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 36 条 · 何时开始施行](条文补录14201.lean#L421) |
| [邯郸市预防职务犯罪条例](原文/邯郸市预防职务犯罪条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128064a9c47fb) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [2](邯郸市预防职务犯罪条例.lean#L11) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 4 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 6 条 · 清单许可适用](条文补录2001.lean#L209) · [第 7 条 · 分项义务](条文补录301.lean#L765) · [第 8 条 · 分项义务](条文补录301.lean#L787) · [9](邯郸市预防职务犯罪条例.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L608) · [第 11 条 · 并列行动分别核对](条文补录6001.lean#L115) · [第 12 条 · 义务](行为规范001.lean#L612) · [第 13 条 · 义务](行为规范001.lean#L616) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L493) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 16 条 · 并列行为核对](条文补录2301.lean#L236) · [第 17 条 · 及时办理](条文补录1201.lean#L377) · [第 18 条 · 期限余量](数值规则.lean#L426) · [第 19 条 · 权利行使对象核对](条文补录2901.lean#L54) · [第 20 条 · 义务](行为规范001.lean#L620) · [第 21 条 · 责令事项及前提核对](条文补录13701.lean#L173) · [第 22 条 · 处分对象及认定核对](条文补录13701.lean#L191) · [第 23 条 · 何时开始施行](条文补录14201.lean#L435) |
| [邯郸市电动自行车安全管理条例](原文/邯郸市电动自行车安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191692bd93d30a1) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 分项义务](条文补录301.lean#L671) · [第 5 条 · 并列三项任务](条文补录1101.lean#L234) · [第 6 条 · 规定要求核对](条文补录1401.lean#L234) · [第 7 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 8 条 · 鼓励事项](条文补录1501.lean#L264) · [第 9 条 · 并列三项任务](条文补录1101.lean#L247) · [第 10 条 · 鼓励事项](条文补录1501.lean#L278) · [第 11 条 · 并列两项任务](条文补录1101.lean#L260) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L155) · [第 14 条 · 标准规范核对](条文补录1401.lean#L247) · [第 15 条 · 阶段义务](条文补录501.lean#L301) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L273) · [第 17 条 · 义务](行为规范001.lean#L462) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 19 条 · 罚款区间](条文补录001.lean#L1926) · [第 20 条 · 罚款区间](数值规则.lean#L355) · [第 21 条 · 条件义务](条文补录401.lean#L704) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L351) · [第 23 条 · 何时开始施行](条文补录001.lean#L1940) |

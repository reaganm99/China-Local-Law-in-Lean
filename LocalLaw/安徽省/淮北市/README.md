# 淮北市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 16 件**　共归档 16 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 592 / 592 个可计条号，其中 576 条涉及具体规则，另有 16 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [淮北市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663)

索引公布日 2019-04-12，施行日 2019-05-01。

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规及其相关活动。

[第 2 条 · 适用范围 · 查看 Lean 形式化](淮北市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用范围。识别市人大或其常委会开展的地方性法规制定、修改、废止、解释及相关活动。 -/
def cityLegislativeScopeRule (designatedBody enacts amends repeals interprets related : Bool) : Bool :=
  designatedBody && (enacts || amends || repeals || interprets || related)

theorem cityLegislativeScope : cityLegislativeScopeRule false true false false false false = false := rfl

example : cityLegislativeScopeRule true false false true false false = true := by decide
example : cityLegislativeScopeRule true false false false false false = false := by decide
```

</details>

> 第三十四条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的法规进行部分补充和修改，但不得同该法规的基本原则相抵触。

[第 34 条 · 闭会期间的修改权限 · 查看 Lean 形式化](淮北市人民代表大会及其常务委员会立法程序规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间的修改权限。常委会闭会期间部分修改或补充市人大制定的法规不得抵触基本原则。 -/
def principlesLimitAmendmentRule (assemblyInRecess assemblyEnacted partialChange conflictsWithPrinciples : Bool) : Bool :=
  assemblyInRecess && assemblyEnacted && partialChange && !conflictsWithPrinciples

theorem principlesLimitAmendment : principlesLimitAmendmentRule true true true true = false := rfl

example : principlesLimitAmendmentRule true true true false = true := by decide
example : principlesLimitAmendmentRule false true true false = false := by decide
```

</details>

> 第三十七条　本规定自2019年5月1日起施行。
> PAGE
> — 1 —

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](淮北市人民代表大会及其常务委员会立法程序规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20190501 ≤ date)

theorem effectiveBoundary37 :
    startsOnEncodedDate 20190501 = true ∧ startsOnEncodedDate 20190430 = false := by decide

example : startsOnEncodedDate 20190501 = true := by decide
example : startsOnEncodedDate 20190430 = false := by decide
```

</details>

### [淮北市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071)

索引公布日 2022-07-30，施行日 2022-10-01。

> 第十三条　市、县（区）人民政府应当健全惠企政策直达机制，依托一网惠企等平台，按照谁制定、谁落实的原则，合理设置并公开申请条件，简化申报手续，实现政策动态管理、服务精确推送、政策及时兑现、数据辅助决策等。
> 建立惠企政策免申即享制度，市、县（区）人民政府和有关部门应当及时公布免申即享清单，对符合条件的企业免予申报、直接享受政策。

[第 13 条 · 免申即享 · 查看 Lean 形式化](淮北市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免申即享。对免申即享事项，符合条件的企业免予申报并直接享受政策。 -/
def eligibleEnterpriseDirectBenefitRule (listed eligible : Bool) : Bool :=
  listed && eligible

theorem eligibleEnterpriseDirectBenefit : eligibleEnterpriseDirectBenefitRule true false = false := rfl

example : eligibleEnterpriseDirectBenefitRule true true = true := by decide
example : eligibleEnterpriseDirectBenefitRule false true = false := by decide
```

</details>

> 第三十四条　有关单位和个人在营商环境改革创新工作中出现失误或者偏差，符合以下条件的，可以免除或者减轻责任：
> （一）符合国家和省确定的改革方向和政策取向；
> （二）决策及其执行程序符合法律、法规规定；
> （三）履行勤勉尽责义务且未谋取非法利益；
> （四）未恶意串通损害公共利益和他人合法权益；
> （五）未造成重大损失和社会负面影响；
> （六）法律法规规定的其他情形。

[第 34 条 · 免责减责条件 · 查看 Lean 形式化](淮北市优化营商环境条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 免责减责条件。模型仅检查政策方向、法定程序、尽责与利益条件、无恶意串通和损失影响及其他法定情形，结论是可以免减责任。 -/
def procedureRequiredForReliefRule (policyAligned lawfulProcedure diligentNoIllegalGain noMaliciousCollusion noMajorLossOrNegativeImpact otherLegalConditions : Bool) : Bool :=
  policyAligned && lawfulProcedure && diligentNoIllegalGain && noMaliciousCollusion && noMajorLossOrNegativeImpact && otherLegalConditions

theorem procedureRequiredForRelief : procedureRequiredForReliefRule true false true true true true = false := rfl

example : procedureRequiredForReliefRule true true true true true true = true := by decide
example : procedureRequiredForReliefRule true true true true false true = false := by decide
```

</details>

> 第三十六条　本条例自2022年10月1日起施行。
> PAGE
> — 16 —

[第 36 条 · 何时开始施行 · 查看 Lean 形式化](淮北市优化营商环境条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20221001 ≤ date)

theorem effectiveBoundary36 :
    startsOnEncodedDate 20221001 = true ∧ startsOnEncodedDate 20220930 = false := by decide

example : startsOnEncodedDate 20221001 = true := by decide
example : startsOnEncodedDate 20220930 = false := by decide
```

</details>

### [淮北市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688)

索引公布日 2025-09-26，施行日 2026-01-01。

> 第二十二条　物业服务人应当建立和保存下列档案、资料：
> （一）物业承接查验有关档案、资料；
> （二）监控安防系统、电梯、水泵、消防等设施设备改造、维修、运行、保养的有关资料及物业服务档案；
> （三）清算预收、代收的有关费用及相关账册、票据；
> （四）业主共有部分经营管理档案；
> （五）住宅装饰装修管理资料；
> （六）物业服务活动中形成的与业主利益相关的其他资料。

[第 22 条 · 物业服务档案的一般类别 · 查看 Lean 形式化](淮北市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务档案的一般类别。对物业服务人的承接查验、代预收费用清算、共有部分经营、装饰装修和业主利益相关其他资料，同时要求建立与保存。 -/
inductive GeneralPropertyRecord where
  | acceptance | feeSettlement | sharedBusiness | renovation | otherOwnerInterest | other

def generalRecordRequired : GeneralPropertyRecord → Bool
  | .other => false
  | _ => true

def generalRecordCompliant (kind : GeneralPropertyRecord) (created retained : Bool) : Bool :=
  !generalRecordRequired kind || (created && retained)

theorem sharedBusinessNeedsRetention :
    generalRecordCompliant .sharedBusiness true false = false := by decide

example : generalRecordCompliant .acceptance true true = true := by decide
example : generalRecordCompliant .feeSettlement false true = false := by decide
```

</details>

### [淮北市城镇排水管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200)

索引公布日 2023-11-22，施行日 2024-01-01。

> 第三十三条　城镇排水主管部门依法对排水管理工作进行监督检查，对发现的涉及排水相关违法行为，按照相对集中行政处罚权有关规定移交城市管理行政执法部门查处。

[第 33 条 · 排水违法发现后的移交 · 查看 Lean 形式化](淮北市城镇排水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 排水违法发现后的移交。城镇排水主管部门依法开展监督检查，发现涉及排水的违法行为时，按照相对集中行政处罚权有关规定移交城市管理行政执法部门查处。 -/
inductive DrainageReferralRecipient where
  | cityManagementEnforcement
  deriving DecidableEq

def drainageReferral (foundDrainageViolation applicableRules : Bool) :
    Option DrainageReferralRecipient :=
  if foundDrainageViolation && applicableRules then some .cityManagementEnforcement else none

theorem detectedDrainageViolationGoesToCityEnforcement :
    drainageReferral true true = some .cityManagementEnforcement := by decide

example : drainageReferral false true = none := by decide
example : drainageReferral true false = none := by decide
```

</details>

### [淮北市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd)

索引公布日 2022-11-30，施行日 2023-01-01。

> 第十六条　市、县（区）人民政府应当为符合条件的老年人提供下列居家养老服务：
> （一）为八十周岁以上老年人发放高龄津贴；
> （二）为已参加基本医疗保险的六十五周岁以上老年人进行定期免费体检；
> （三）为八十周岁以上特殊困难老年人、低保老年人，根据失能程度给予居家养老服务补贴；
> （四）为享受国家抚恤补助待遇的在乡复员退伍军人、计划生育特殊家庭和烈士遗属、因公牺牲军人遗属、病故军人遗属中的六十周岁以上老年人提供居家养老服务补贴；
> （五）依申请开展老年人能力综合评估；
> （六）国家、省和市规定的其他服务。

[第 16 条 · 第十六条第一项 · 查看 Lean 形式化](淮北市居家养老服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十六条第一项。以周岁判断高龄津贴的年龄条件，包含八十周岁 -/
def SeniorAllowanceAge (age : Nat) : Prop := 80 ≤ age

theorem seniorAllowance_after_threshold (age years : Nat)
    (eligible : SeniorAllowanceAge age) : SeniorAllowanceAge (age + years) :=
  Nat.le_trans eligible (Nat.le_add_right age years)

example : SeniorAllowanceAge 80 := by
  unfold SeniorAllowanceAge
  decide
example : ¬ SeniorAllowanceAge 79 := by
  unfold SeniorAllowanceAge
  decide
```

</details>

> 第二十八条　市、县（区）人民政府应当按照规定对下列参与居家养老服务的机构和个人给予相应补贴：
> （一）为特殊困难老年人提供短期托养服务的居家养老服务机构；
> （二）为符合条件家庭设置养老床位的养老机构和医疗机构；
> （三）进行日常生活设施适老化改造的特殊困难老年人家庭。

[第 28 条 · 第二十八条第一项和第三项 · 查看 Lean 形式化](淮北市居家养老服务条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十八条第一项和第三项。本模型分别记录短期托养服务机构及进行适老化改造的家庭的补贴事由 -/
def ModeledSubsidyGround
    (homeCareProvider shortStayForElderInSpecialDifficulty
      elderHouseholdInSpecialDifficulty adaptsDailyFacilities : Prop) : Prop :=
  (homeCareProvider ∧ shortStayForElderInSpecialDifficulty) ∨
  (elderHouseholdInSpecialDifficulty ∧ adaptsDailyFacilities)

theorem subsidy_needs_adaptation_without_short_stay (provider shortStay household adaptation : Prop)
    (ground : ModeledSubsidyGround provider shortStay household adaptation)
    (noShortStay : ¬ shortStay) : household ∧ adaptation :=
  ground.elim (fun h => False.elim (noShortStay h.2)) id

example : ModeledSubsidyGround True True False False := by
  unfold ModeledSubsidyGround
  decide
example : ModeledSubsidyGround False False True True := by
  unfold ModeledSubsidyGround
  decide
example : ¬ ModeledSubsidyGround True False True False := by
  unfold ModeledSubsidyGround
  decide
```

</details>

### [淮北市建筑装饰装修管理条例](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c)

索引公布日 2021-11-30，施行日 2022-03-01。

> 第十二条　从事建筑装饰装修活动，应当遵守施工安全操作规程，按照规定采取必要的安全防护和消防措施。
> 建筑装饰装修施工单位对供水、供电设施以及其他隐蔽工程中相关管线进行安装、改造的，应当符合有关施工技术标准和规范。
> 施工时应当严格按照环境保护法律、法规的有关规定，在施工现场采取措施，防止或者减少废气、废水、粉尘、振动、噪声、固体废弃物和施工照明等造成的危害和污染。
> 禁止在城市市区范围内十二时至十四时、十八时至次日七时，法定节假日以及县级以上人民政府规定的时间段内，进行对周围居民造成环境噪声污染的住宅装饰装修活动。其他时间进行装饰装修活动的，应当采取有效措施，防止或者减少对周围居民造成环境噪声污染。

[第 12 条 · 第十二条第四款禁噪规定 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第四款禁噪规定。仅记录市区污染性住宅装修的固定禁噪时段内点、法定节假日及政府规定时段，固定时段端点不在本模型中判定 -/
def ModeledNoiseProhibition
    (minute : Nat) (urban residential disturbsNeighbors holiday localRestricted : Prop) : Prop :=
  minute < 1440 ∧ urban ∧ residential ∧ disturbsNeighbors ∧
    ((720 < minute ∧ minute < 840) ∨ 1080 < minute ∨ minute < 420 ∨ holiday ∨ localRestricted)

theorem noisy_urban_home_work_prohibited_before_seven (minute : Nat)
    (urban residential disturbs holiday locallyRestricted : Prop)
    (early : minute < 420) (hUrban : urban) (hResidential : residential)
    (hNoise : disturbs) :
    ModeledNoiseProhibition minute urban residential disturbs holiday locallyRestricted :=
  ⟨Nat.lt_trans early (by decide), hUrban, hResidential, hNoise,
    Or.inr (Or.inr (Or.inl early))⟩

example : ModeledNoiseProhibition 0 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ModeledNoiseProhibition 900 True True True True False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 900 True True True False False := by
  unfold ModeledNoiseProhibition
  decide
example : ¬ ModeledNoiseProhibition 760 True False True False False := by
  unfold ModeledNoiseProhibition
  decide
```

</details>

> 第十三条　建筑装饰装修工程施工过程中产生的废弃物和建筑垃圾应当分类处置，并按照指定的位置、方式、时间进行堆放、清运和倾倒,不得与生活垃圾混放,不得随意抛洒,不得向下水道、通风孔、消防通道等处倾倒,并保持楼梯和电梯内等公共空间清洁。

[第 13 条 · 第十三条垃圾处置和公共空间清洁 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十三条垃圾处置和公共空间清洁。装修废弃物处置应同时满足分类、指定地点方式时间、混放及倾倒限制和公共空间清洁要求 -/
def RenovationWasteCompliance
    (sorted designatedPlace designatedMethod designatedTime mixedWithHousehold
      scattered dumpedInProhibitedPlace commonSpacesClean : Prop) : Prop :=
  sorted ∧ designatedPlace ∧ designatedMethod ∧ designatedTime ∧
    ¬ mixedWithHousehold ∧ ¬ scattered ∧ ¬ dumpedInProhibitedPlace ∧ commonSpacesClean

theorem mixing_with_household_waste_blocks_compliance
    (sorted place method time mixed scattered dumped clean : Prop) (hMixed : mixed) :
    ¬ RenovationWasteCompliance sorted place method time mixed scattered dumped clean :=
  fun compliant => compliant.2.2.2.2.1 hMixed

example : RenovationWasteCompliance True True True True False False False True := by
  unfold RenovationWasteCompliance
  decide
example : ¬ RenovationWasteCompliance True True True True True False False True := by
  unfold RenovationWasteCompliance
  decide
```

</details>

> 第十五条　建筑装饰装修工程依据《建筑工程施工许可管理办法》应当办理施工许可证的，装修人应当在开工前到县（区）住房和城乡建设行政主管部门申请领取施工许可证后方可进行施工。

[第 15 条 · 第十五条开工前的施工许可 · 查看 Lean 形式化](淮北市建筑装饰装修管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十五条开工前的施工许可。依法须办证的工程，开工前应向县区住建主管部门申请领取施工许可证 -/
def PreconstructionPermitCompliance
    (permitRequired receivedFromCountyAgency : Prop) (receipt start : Nat) : Prop :=
  permitRequired → receivedFromCountyAgency ∧ receipt < start

theorem late_permit_fails_preconstruction_requirement
    (required properAgency : Prop) (receipt start : Nat)
    (hRequired : required) (hLate : start ≤ receipt) :
    ¬ PreconstructionPermitCompliance required properAgency receipt start :=
  fun compliant => (Nat.not_lt_of_ge hLate) (compliant hRequired).2

example : PreconstructionPermitCompliance True True 5 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : ¬ PreconstructionPermitCompliance True True 6 6 := by
  unfold PreconstructionPermitCompliance
  decide
example : PreconstructionPermitCompliance False False 6 6 := by
  unfold PreconstructionPermitCompliance
  decide
```

</details>

### [淮北市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十三条　拥军优属，现役军人、残疾军人、军队离退休人员、军烈属凭有效证件免费乘坐市内公交车，免费游览市内各景点。

[第 13 条 · 全条中的有效证件与市内公交、景点免费待遇 · 查看 Lean 形式化](淮北市文明行为促进条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条中的有效证件与市内公交、景点免费待遇。现役军人、残疾军人、军队离退休人员和军烈属，凭有效证件可以免费乘坐市内公交车，并免费游览市内各景点。 -/
inductive BeneficiaryStatus where
  | activeDuty | disabledServiceMember | retiredMilitaryPersonnel | martyrFamily | other
  deriving DecidableEq

inductive CityService where
  | bus | scenicSpot | other

def receivesFreeCityService (person : BeneficiaryStatus) (service : CityService)
    (validDocument withinCity : Bool) : Bool :=
  let eligible := match person with
    | .activeDuty | .disabledServiceMember | .retiredMilitaryPersonnel | .martyrFamily => true
    | .other => false
  let covered := match service with
    | .bus | .scenicSpot => true
    | .other => false
  eligible && validDocument && withinCity && covered

theorem validDocumentGrantsBothCityBenefits (person : BeneficiaryStatus)
    (validDocument withinCity : Bool) :
    (receivesFreeCityService person .bus validDocument withinCity = true ∧
      receivesFreeCityService person .scenicSpot validDocument withinCity = true) ↔
    person ≠ .other ∧ validDocument = true ∧ withinCity = true := by
  cases person <;> cases validDocument <;> cases withinCity <;> decide

example : receivesFreeCityService .activeDuty .bus true true = true := rfl
example : receivesFreeCityService .martyrFamily .scenicSpot true true = true := rfl
example : receivesFreeCityService .disabledServiceMember .bus false true = false := rfl
example : receivesFreeCityService .retiredMilitaryPersonnel .scenicSpot true false = false := rfl
example : receivesFreeCityService .other .bus true true = false := rfl
```

</details>

> 第十四条　获得市级以上道德模范、身边好人、优秀志愿者等荣誉称号，或者文明行为按照规定受到表彰的，记入个人档案或者个人信用记录，并纳入市公共信用信息共享服务平台，但受表彰人员自愿放弃的除外。
> 鼓励单位在招聘时，同等条件下优先录用、聘用市级以上道德模范、身边好人、优秀志愿者等先进人物。

[第 14 条 · 第一款的荣誉记载 · 查看 Lean 形式化](淮北市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的荣誉记载。符合荣誉或表彰条件且未自愿放弃的，应纳入共享平台，并记入个人档案或者个人信用记录。 -/
def honorRecordSatisfied
    (qualifyingTitle prescribedCommendation waived archived creditRecorded platform : Bool) : Bool :=
  (!(qualifyingTitle || prescribedCommendation) || waived) ||
    ((archived || creditRecorded) && platform)

theorem platform_alone_does_not_satisfy_honor_record
    (title commendation : Bool) (h : (title || commendation) = true) :
    honorRecordSatisfied title commendation false false false true = false := by
  simp [honorRecordSatisfied, h]

example : honorRecordSatisfied true false false false true true = true := by decide
example : honorRecordSatisfied false true false true false false = false := by decide
example : honorRecordSatisfied true false true false false false = true := by decide
```

</details>

### [淮北市淮海战役红色资源保护条例](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd)

索引公布日 2024-12-30，施行日 2025-07-01。

> 第三条　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列红色资源：
> （一）不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源；
> （二）可移动红色物质资源，包括重要档案、文献、手稿、实物、书信、报刊、图书、声像资料，以及其他具有代表性的可移动红色物质资源；
> （三）红色非物质资源，包括英雄模范人物、集体的形象、事迹，人民群众支前故事，以及具有重要影响的文艺作品、口述记忆、红色地名等；
> （四）其他具有历史价值、纪念意义、教育意义的红色物质资源和非物质资源。

[第 3 条 · 第三条 · 查看 Lean 形式化](淮北市淮海战役红色资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三条。归类要求资源与淮海战役相关并具有历史价值、纪念意义、教育意义，资源类别包含第四项兜底类别 -/
inductive ResourceCategory where
  | immovableMaterial
  | movableMaterial
  | intangible
  | otherMaterialOrIntangible
  deriving DecidableEq

def CoveredResource (category : Option ResourceCategory)
    (campaignRelated historical commemorative educational : Prop) : Prop :=
  category.isSome = true ∧ campaignRelated ∧ historical ∧ commemorative ∧ educational

theorem recognized_in_any_listed_category (category : ResourceCategory)
    (related historical commemorative educational : Prop)
    (hRelated : related) (hHistorical : historical)
    (hCommemorative : commemorative) (hEducational : educational) :
    CoveredResource (some category) related historical commemorative educational :=
  ⟨rfl, hRelated, hHistorical, hCommemorative, hEducational⟩

example : CoveredResource (some .otherMaterialOrIntangible) True True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource (some .movableMaterial) False True True True := by
  unfold CoveredResource
  decide
example : ¬ CoveredResource none True True True True := by
  unfold CoveredResource
  decide
```

</details>

### [淮北市燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4)

索引公布日 2020-12-04，施行日 2021-01-01。

> 第一条　为了加强燃放烟花爆竹管理，保障公共安全和人身、财产安全，减少环境污染，根据国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。对公共安全、人身财产安全和减少环境污染的目的作识别。 -/
def pollutionIsStatedPurposeRule (publicSafety personalPropertySafety pollutionReduction : Bool) : Bool :=
  publicSafety || personalPropertySafety || pollutionReduction

theorem pollutionIsStatedPurpose : pollutionIsStatedPurposeRule false false true = true := rfl

example : pollutionIsStatedPurposeRule true false false = true := by decide
example : pollutionIsStatedPurposeRule false false false = false := by decide
```

</details>

> 第五条　国家机关、社会团体、企事业单位和其他组织是本单位燃放烟花爆竹管理的责任主体，应当做好本单位燃放烟花爆竹管理工作。
> 居（村）民委员会、业主委员会应当协助做好燃放烟花爆竹管理工作，劝阻违法燃放行为，可以组织居民、村民以及机关单位制定燃放烟花爆竹管理公约。
> 物业服务企业、宾馆、酒店等单位对服务区域或者责任区域内违法燃放烟花爆竹的行为，应当予以劝阻，劝阻无效的，及时向公安机关举报。

[第 5 条 · 举报程序 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报程序。物业服务企业等对服务或责任区域内违法燃放劝阻无效时须及时报告公安机关。 -/
def outsideAreaNoReportRule (inArea unlawful dissuasionFailed : Bool) : Bool :=
  inArea && unlawful && dissuasionFailed

theorem outsideAreaNoReport : outsideAreaNoReportRule false true true = false := rfl

example : outsideAreaNoReportRule true true true = true := by decide
example : outsideAreaNoReportRule true true false = false := by decide
```

</details>

> 第七条　本市市区东外环路以西，北外环路以南，S238省道以东，五宋路以北区域，以及濉溪县濉溪镇为禁止燃放烟花爆竹区域。
> 禁止燃放烟花爆竹区域确需调整的，由市人民政府决定并向社会公布。
> 禁止燃放烟花爆竹区域外，县（区）人民政府可以根据本行政区域的实际情况，确定禁止燃放烟花爆竹的时间、地点和种类。

[第 7 条 · 区域调整程序 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域调整程序。模型检查禁放区域调整由市政府决定并向社会公布。 -/
def publicationRequiredRule (cityDecision published : Bool) : Bool :=
  cityDecision && published

theorem publicationRequired : publicationRequiredRule true false = false := rfl

example : publicationRequiredRule true true = true := by decide
example : publicationRequiredRule false true = false := by decide
```

</details>

> 第八条　在禁止燃放区域外，下列地点和区域禁止燃放烟花爆竹：
> （一）国家机关；
> （二）文物保护单位；
> （三）医疗机构、幼儿园、学校、敬（养）老院、图书馆、档案馆、博物馆等；
> （四）商场、集贸市场、电影院等人员密集场所；
> （五）经济开发区、工业聚集区；
> （六）车站、码头等交通枢纽及城市主干道、铁路线路安全保护区内；
> （七）易燃易爆物品生产、储存、经营单位安全防护范围内；
> （八）输变电设施安全保护区内；
> （九）风景名胜区、山林、公园、绿地、苗圃、湿地；
> （十）县级以上人民政府规定应当禁止燃放烟花爆竹的其他地点。

[第 8 条 · 列明地点的禁放规则 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列明地点的禁放规则。在一般禁放区域外，选取图书馆和县级以上政府规定的其他地点。 -/
def libraryStillCoveredRule (outsideZone library otherwiseDesignated : Bool) : Bool :=
  outsideZone && (library || otherwiseDesignated)

theorem libraryStillCovered : libraryStillCoveredRule true true false = true := rfl

example : libraryStillCoveredRule true false true = true := by decide
example : libraryStillCoveredRule true false false = false := by decide
```

</details>

> 第十条　重大节日、庆典活动，确需举办焰火晚会或者其他大型焰火燃放活动的，经市、县（区）人民政府同意，依法获得许可后，办理相关手续。

[第 10 条 · 大型活动手续 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大型活动手续。对适用本条的活动，办理相关手续以政府同意和依法取得许可为前提。 -/
def approvalAndPermitRule (governmentAgreed permitObtained : Bool) : Bool :=
  governmentAgreed && permitObtained

theorem approvalAndPermit : approvalAndPermitRule false true = false := rfl

example : approvalAndPermitRule true true = true := by decide
example : approvalAndPermitRule true false = false := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域和地点，不得设置烟花爆竹销售网点，不得销售烟花爆竹。
> 在禁止燃放区域外设置零售点，应急管理部门应当按照保障安全、合理布局、总量控制的原则进行严格审查、核发许可证。

[第 11 条 · 销售网点禁止 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 销售网点禁止。设置网点或销售任一行为发生在禁放区域或地点即由第一款禁止。 -/
def saleWithoutOutletRule (prohibitedLocation setsOutlet sells : Bool) : Bool :=
  prohibitedLocation && (setsOutlet || sells)

theorem saleWithoutOutlet : saleWithoutOutletRule true false true = true := rfl

example : saleWithoutOutletRule true true false = true := by decide
example : saleWithoutOutletRule false true true = false := by decide
```

</details>

> 第十六条　负有燃放烟花爆竹管理职责的单位及其工作人员在燃放烟花爆竹管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。

[第 16 条 · 处分触发 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 处分触发。对存在法定管理职责且实施列明失职情形的主体依法给予处分。 -/
def favoritismTriggersDisciplineRule (hasDuty neglect abuse favoritism : Bool) : Bool :=
  hasDuty && (neglect || abuse || favoritism)

theorem favoritismTriggersDiscipline : favoritismTriggersDisciplineRule true false false true = true := rfl

example : favoritismTriggersDisciplineRule true true false false = true := by decide
example : favoritismTriggersDisciplineRule false true false false = false := by decide
```

</details>

> 第十八条　本条例自2021年1月1日起施行。
> PAGE
> — 1 —

[第 18 条 · 何时开始施行 · 查看 Lean 形式化](淮北市燃放烟花爆竹管理条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。用公历日期的年月日顺序编码表示施行起点。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def startsOnEncodedDate (date : Nat) : Bool :=
  decide (20210101 ≤ date)

theorem effectiveBoundary18 :
    startsOnEncodedDate 20210101 = true ∧ startsOnEncodedDate 20201231 = false := by decide

example : startsOnEncodedDate 20210101 = true := by decide
example : startsOnEncodedDate 20201231 = false := by decide
```

</details>

### [淮北市爱国卫生条例](https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc)

索引公布日 2024-06-12，施行日 2024-08-01。

> 第一条　为了加强爱国卫生工作，提高人民健康水平，推进健康淮北建设，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](淮北市爱国卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。识别加强爱国卫生工作、提高人民健康水平和推进健康淮北建设三项目的。 -/
def healthyCityIsPurposeRule (patrioticSanitation populationHealth healthyCity : Bool) : Bool :=
  patrioticSanitation || populationHealth || healthyCity

theorem healthyCityIsPurpose : healthyCityIsPurposeRule false false true = true := rfl

example : healthyCityIsPurposeRule false true false = true := by decide
example : healthyCityIsPurposeRule false false false = false := by decide
```

</details>

> 第七条　集贸市场应当建立健全环境卫生管理制度，实施标准化建设，规范功能分区设置，确保市场及周边环境卫生干净、整洁、有序。
> 集贸市场内经营畜禽的，要建立活禽管理制度，具备相关动物防疫条件，做好清洁消毒。

[第 7 条 · 集贸市场环境管理 · 查看 Lean 形式化](淮北市爱国卫生条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 集贸市场环境管理。检查市场卫生制度、标准化建设、功能分区和市场及周边环境秩序。 -/
def marketZoningRequiredRule (hasSystem standardized zonesCompliant surroundingsOrderly : Bool) : Bool :=
  hasSystem && standardized && zonesCompliant && surroundingsOrderly

theorem marketZoningRequired : marketZoningRequiredRule true true false true = false := rfl

example : marketZoningRequiredRule true true true true = true := by decide
example : marketZoningRequiredRule true true true false = false := by decide
```

</details>

> 第八条　学校、托幼机构、托育机构应当定期组织开展爱国卫生运动，保证学习、生活和活动场所的环境卫生。
> 学校、托幼机构、托育机构向师生提供的膳食、饮用水、餐饮用具以及卫生设施应当符合国家安全卫生标准。
> 学校、托幼机构、托育机构应当开展健康教育宣传，加强心理辅导，促进未成年人身心健康发展。
> 学校应当按照规定设立校医院或者卫生室（保健室），配备专职或者兼职人员，负责学校卫生保健工作；建立传染病防控制度，校园内突发传染病或者疑似传染病疫情等公共卫生事件时，应当立即向有关部门报告，视情采取暂时性隔离、停课等措施，配合做好相关调查和防控等工作。

[第 8 条 · 定期组织及环境管理 · 查看 Lean 形式化](淮北市爱国卫生条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 定期组织及环境管理。以第一款为范围检查定期组织爱国卫生运动和维持学习、生活及活动场所环境卫生。 -/
def activitySpaceMustBeSanitaryRule (holdsRegularActivities studySanitary livingSanitary activitySanitary : Bool) : Bool :=
  holdsRegularActivities && studySanitary && livingSanitary && activitySanitary

theorem activitySpaceMustBeSanitary : activitySpaceMustBeSanitaryRule true true true false = false := rfl

example : activitySpaceMustBeSanitaryRule true true true true = true := by decide
example : activitySpaceMustBeSanitaryRule false true true true = false := by decide
```

</details>

> 第十二条　爱卫会应当根据本区域病媒生物活动规律，组织指导病媒生物预防控制工作，防止病媒生物传播疾病的发生和流行。
> 从事病媒生物预防控制的社会服务机构和个人应当依法提供科学规范有效的社会化服务，并接受辖区内爱国卫生组织的监督管理。

[第 12 条 · 服务主体的监督管理 · 查看 Lean 形式化](淮北市爱国卫生条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务主体的监督管理。辖区内爱国卫生组织监督管理义务适用于条文所列社会服务机构和个人。 -/
def individualServiceUnderOversightRule (inJurisdiction eligibleOrganization eligibleIndividual : Bool) : Bool :=
  inJurisdiction && (eligibleOrganization || eligibleIndividual)

theorem individualServiceUnderOversight : individualServiceUnderOversightRule true false true = true := rfl

example : individualServiceUnderOversightRule true true false = true := by decide
example : individualServiceUnderOversightRule true false false = false := by decide
```

</details>

> 第十八条　对违反爱国卫生管理规定的单位，爱卫会应当督促其改正；拒不改正的，予以通报批评，并建议本级人民政府或者有关部门对其直接责任人给予处分。

[第 18 条 · 拒不改正的处理 · 查看 Lean 形式化](淮北市爱国卫生条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不改正的处理。爱卫会对违反规定且拒不改正的单位启动通报批评和建议处分。 -/
def correctedUnitAvoidsEscalationRule (violated refusedToCorrect : Bool) : Bool :=
  violated && refusedToCorrect

theorem correctedUnitAvoidsEscalation : correctedUnitAvoidsEscalationRule true false = false := rfl

example : correctedUnitAvoidsEscalationRule true true = true := by decide
example : correctedUnitAvoidsEscalationRule false true = false := by decide
```

</details>

### [淮北市电梯安全条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c)

国家库镜像公布日 2018-12-07，施行日 2019-01-01。

> 第四十四条　维护保养单位接到电梯困人故障报告或者事故通知后，维护保养人员应当及时抵达现场实施救援，市区抵达时间不超过三十分钟，其他地区一般不超过一小时。
> 现场救援完成后，维护保养单位应当对电梯进行检修，排除故障。

[第 44 条 · 维护保养人员到场时限 · 查看 Lean 形式化](淮北市电梯安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- inner 表示位于条文所指的市区，返回秒数上限。 -/
def deadline (inner : Bool) (ordinary : Bool) : Option Nat :=
  if inner then some 1800 else if ordinary then some 3600 else none

theorem region_difference (sec : Nat) :
    (¬ (∃ limit, deadline true true = some limit ∧ sec ≤ limit) ∧
      (∃ limit, deadline false true = some limit ∧ sec ≤ limit)) ↔
    1800 < sec ∧ sec ≤ 3600 := by
  simp [deadline]

example : deadline true true = some 1800 := by decide
example : deadline false true = some 3600 := by decide
example : deadline false false = none := by decide
```

</details>

### [淮北市科技创新促进条例](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9)

索引公布日 2026-01-05，施行日 2026-03-01。

> 第十一条　建立健全以增加知识价值为导向的科技成果权益分配机制，支持高等院校、科研机构等主体探索赋予科技人员职务科技成果所有权或者长期使用权制度，保障科技成果转化过程中各方主体的合法权益。

[第 11 条 · 全条，分别描述分配机制、探索制度和转化中合法权益保障 · 查看 Lean 形式化](淮北市科技创新促进条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全条，分别描述分配机制、探索制度和转化中合法权益保障。分配机制以增加知识价值为导向。支持高等院校、科研机构等主体探索赋予科技人员职务科技成果所有权或长期使用权的制度。保障科技成果转化过程各方主体的合法权益。 -/
def distributionMechanismMatches (established improved knowledgeValueOriented : Bool) : Bool :=
  established && improved && knowledgeValueOriented

inductive ExploringEntity where
  | higherEducation | researchInstitution | otherCoveredEntity | outsideScope
  deriving DecidableEq

inductive ExploredRight where
  | ownership | longTermUse | other
  deriving DecidableEq

def explorationSupported (entity : ExploringEntity)
    (sciencePersonnel workRelatedResult : Bool) (right : ExploredRight) : Bool :=
  let coveredEntity := match entity with
    | .higherEducation | .researchInstitution | .otherCoveredEntity => true
    | .outsideScope => false
  let coveredRight := match right with
    | .ownership | .longTermUse => true
    | .other => false
  coveredEntity && sciencePersonnel && workRelatedResult && coveredRight

def legalRightsProtected (inTransformation partyToTransformation lawfulRight : Bool) : Bool :=
  inTransformation && partyToTransformation && lawfulRight

theorem explorationSupportConditions (entity : ExploringEntity)
    (sciencePersonnel workRelatedResult : Bool) (right : ExploredRight) :
    explorationSupported entity sciencePersonnel workRelatedResult right = true ↔
      entity ≠ .outsideScope ∧ sciencePersonnel = true ∧ workRelatedResult = true ∧
        (right = .ownership ∨ right = .longTermUse) := by
  cases entity <;> cases sciencePersonnel <;> cases workRelatedResult <;> cases right <;> decide

example : explorationSupported .higherEducation true true .ownership = true := rfl
example : explorationSupported .researchInstitution true true .longTermUse = true := rfl
example : explorationSupported .otherCoveredEntity true false .ownership = false := rfl
example : explorationSupported .researchInstitution true true .other = false := rfl
example : distributionMechanismMatches true true true = true := rfl
example : distributionMechanismMatches true true false = false := rfl
example : legalRightsProtected true true true = true := rfl
example : legalRightsProtected true true false = false := rfl
```

</details>

> 第三十条　利用财政性资金资助的探索性强、风险性高的创新项目，原始记录证明承担项目的单位和科技人员已经履行勤勉尽责义务仍不能完成的，经项目主管部门组织专家论证后，可以允许该项目结题。承担该项目的单位和科技人员继续申请利用财政性资金的创新项目不受影响。
> 科学技术人员在承担探索性强、风险度高的科技创新活动中依法履职、勤勉尽责，但是由于客观原因未达到预期目标的，可以按照规定免除相关责任。

[第 30 条 · 第一款的结题许可 · 查看 Lean 形式化](淮北市科技创新促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的结题许可。财政资助、探索性强、风险性高、原始记录证明勤勉尽责、仍不能完成且主管部门已组织专家论证时，可以允许结题。 -/
def meetsClosureConditions
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish reviewed : Bool) : Bool :=
  publicFunding && exploratory && highRisk && recordsShowDiligence && unableToFinish && reviewed

theorem closure_conditions_require_expert_review
    (publicFunding exploratory highRisk recordsShowDiligence unableToFinish : Bool) :
    meetsClosureConditions publicFunding exploratory highRisk recordsShowDiligence unableToFinish
      false = false := by
  simp [meetsClosureConditions]

example : meetsClosureConditions true true true true true true = true := by decide
example : meetsClosureConditions true true true false true true = false := by decide
```

</details>

> 第三十二条　本条例自2026年3月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [淮北市绿化条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe)

索引公布日 2017-11-20，施行日 2018-01-01。

> 第三十三条　禁止擅自砍伐、移植绿地内的树木。
> 符合下列条件之一需要进行砍伐、移植的，须经绿化行政主管部门批准：
> （一）城乡建设需要；
> （二）城乡基础设施维护需要；
> （三）发生检疫性或者新传入的危险性有害生物侵害；
> （四）严重影响居民采光、通风和居住安全；
> （五）对人身安全、交通安全或者其他设施构成威胁；
> （六）法律、法规规定的其他情形。
> 因不可抗力发生前款第五项情形的,可以先行进行砍伐、移植或者修剪，但应当在二十四小时内通知绿化行政主管部门，并经绿化行政主管部门核实。
> 移植、砍伐树木的，应当给予所有权人补偿，并依据相关法律、法规进行补植补造。

[第 33 条 · 第三款的先行处置后续程序 · 查看 Lean 形式化](淮北市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款的先行处置后续程序。对不可抗力造成第五项所述威胁的先行处置，须在二十四小时内通知绿化行政主管部门，并经该部门核实。 -/
def meetsEmergencyFollowup (noticeHours : Nat) (verifiedByAuthority : Bool) : Prop :=
  noticeHours ≤ 24 ∧ verifiedByAuthority = true

theorem emergency_notice_within_twenty_four_hours
    (noticeHours : Nat) (verifiedByAuthority : Bool)
    (h : meetsEmergencyFollowup noticeHours verifiedByAuthority) : noticeHours ≤ 24 :=
  h.1

example : meetsEmergencyFollowup 24 true := by
  unfold meetsEmergencyFollowup
  decide

example : ¬ meetsEmergencyFollowup 25 true := by
  unfold meetsEmergencyFollowup
  decide

example : ¬ meetsEmergencyFollowup 1 false := by
  unfold meetsEmergencyFollowup
  decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [淮北市人民代表大会及其常务委员会立法程序规定](原文/淮北市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](淮北市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 义务](行为规范001.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L31) · [第 6 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 7 条 · 条件义务](条文补录401.lean#L15) · [第 8 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L28) · [第 12 条 · 明确事项核对](条文补录3001.lean#L12) · [第 13 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 16 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 17 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 18 条 · 过半数](条文补录101.lean#L13) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 20 条 · 分句条件义务](条文补录601.lean#L14) · [第 21 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 过半数](条文补录101.lean#L26) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 26 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 27 条 · 数量下限](条文补录101.lean#L42) · [第 28 条 · 期限余量](数值规则.lean#L11) · [第 29 条 · 日数余量](条文补录001.lean#L14) · [第 30 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 31 条 · 决定审批主体](条文补录2201.lean#L12) · [第 32 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 33 条 · 过半数](条文补录101.lean#L53) · [34](淮北市人民代表大会及其常务委员会立法程序规定.lean#L24) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 36 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [37](淮北市人民代表大会及其常务委员会立法程序规定.lean#L37) |
| [淮北市优化营商环境条例](原文/淮北市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 义务](行为规范001.lean#L12) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L16) · [第 6 条 · 义务与禁止](条文补录601.lean#L27) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L12) · [第 9 条 · 政策表述与资格](条文补录1901.lean#L13) · [第 10 条 · 并列两项任务](条文补录1101.lean#L13) · [第 11 条 · 并列三项任务](条文补录1101.lean#L26) · [第 12 条 · 加强工作](条文补录1701.lean#L12) · [13](淮北市优化营商环境条例.lean#L11) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 15 条 · 并列义务](条文补录401.lean#L54) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 两项禁止](条文补录601.lean#L53) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 19 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 文书及材料核对](条文补录3001.lean#L25) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 组织实施主体](条文补录2201.lean#L25) · [第 27 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 29 条 · 并列两项任务](条文补录1101.lean#L39) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 32 条 · 并列四项任务](条文补录1101.lean#L52) · [第 33 条 · 追责前提及认定核对](条文补录13701.lean#L11) · [34](淮北市优化营商环境条例.lean#L25) · [第 35 条 · 法律法规转致](条文补录1001.lean#L13) · [36](淮北市优化营商环境条例.lean#L44) |
| [淮北市住宅小区物业管理条例](原文/淮北市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 分项义务](条文补录301.lean#L47) · [第 6 条 · 分项义务](条文补录301.lean#L70) · [第 7 条 · 分项义务](条文补录301.lean#L90) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 9 条 · 义务](行为规范001.lean#L38) · [第 10 条 · 日数余量](条文补录001.lean#L28) · [第 11 条 · 期限余量](数值规则.lean#L24) · [第 12 条 · 数量上限](条文补录101.lean#L66) · [第 13 条 · 分项禁止](条文补录301.lean#L112) · [第 14 条 · 并列义务](条文补录401.lean#L67) · [第 15 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 16 条 · 分句条件义务](条文补录601.lean#L66) · [第 17 条 · 业主参与及过半同意](条文补录201.lean#L13) · [第 18 条 · 日数余量](条文补录001.lean#L43) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 并列义务](条文补录401.lean#L80) · [第 21 条 · 禁止行为](条文补录001.lean#L62) · [22](淮北市住宅小区物业管理条例.lean#L11) · [第 23 条 · 条件义务](条文补录401.lean#L93) · [第 24 条 · 分项义务](条文补录301.lean#L137) · [第 25 条 · 主体许可行为](条文补录901.lean#L12) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 27 条 · 义务](行为规范001.lean#L42) · [第 28 条 · 条件义务](条文补录401.lean#L106) · [第 29 条 · 制定文件](条文补录1601.lean#L38) · [第 30 条 · 分项禁止](条文补录301.lean#L159) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 36 条 · 分句条件义务](条文补录601.lean#L92) · [第 37 条 · 义务](行为规范001.lean#L46) · [第 38 条 · 义务](行为规范001.lean#L50) · [第 39 条 · 分句条件义务](条文补录601.lean#L105) · [第 40 条 · 限期指令核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L85) · [第 42 条 · 限期指令核对](条文补录2601.lean#L26) · [第 43 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 44 条 · 法律法规转致](条文补录1001.lean#L26) · [第 45 条 · 何时开始施行](条文补录001.lean#L99) |
| [淮北市城镇排水管理条例](原文/淮北市城镇排水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 6 条 · 并列行为核对](条文补录2301.lean#L26) · [第 7 条 · 条件义务](条文补录401.lean#L145) · [第 8 条 · 征求职责核对](条文补录2801.lean#L26) · [第 9 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 10 条 · 条件义务](条文补录401.lean#L158) · [第 11 条 · 分句条件义务](条文补录601.lean#L131) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 13 条 · 制定文件](条文补录1601.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L76) · [第 15 条 · 期限余量](数值规则.lean#L52) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 19 条 · 义务与禁止](条文补录601.lean#L144) · [第 20 条 · 条件义务](条文补录401.lean#L184) · [第 21 条 · 义务](行为规范001.lean#L80) · [第 22 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 23 条 · 分项义务](条文补录301.lean#L206) · [第 24 条 · 并列两项任务](条文补录1101.lean#L78) · [第 25 条 · 义务](行为规范001.lean#L84) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 29 条 · 并列三项任务](条文补录1101.lean#L104) · [第 30 条 · 及时办理](条文补录1201.lean#L26) · [第 31 条 · 立即办理](条文补录1201.lean#L39) · [第 32 条 · 禁止行为](条文补录001.lean#L230) · [33](淮北市城镇排水管理条例.lean#L11) · [第 34 条 · 罚款上限](条文补录101.lean#L137) · [第 35 条 · 罚款区间](条文补录001.lean#L252) · [第 36 条 · 罚款区间](条文补录001.lean#L265) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 38 条 · 法律法规转致](条文补录1001.lean#L52) · [第 39 条 · 何时开始施行](条文补录001.lean#L279) |
| [淮北市居家养老服务条例](原文/淮北市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L227) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 鼓励事项](条文补录1501.lean#L12) · [第 5 条 · 村居委员会职责](条文补录701.lean#L14) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 会同办理](条文补录1201.lean#L52) · [第 8 条 · 阶段义务](条文补录501.lean#L41) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 11 条 · 阶段义务](条文补录501.lean#L54) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 13 条 · 并列两项任务](条文补录1101.lean#L117) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [16](淮北市居家养老服务条例.lean#L11) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 19 条 · 并列两项任务](条文补录1101.lean#L130) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 21 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L91) · [第 23 条 · 会同办理](条文补录1201.lean#L65) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 27 条 · 并列三项任务](条文补录1101.lean#L143) · [28](淮北市居家养老服务条例.lean#L35) · [第 29 条 · 并列三项任务](条文补录1101.lean#L156) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 指定主体实际经办的核对](条文补录14202.lean#L10) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 33 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 34 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 何时开始施行](条文补录001.lean#L292) |
| [淮北市建筑装饰装修管理条例](原文/淮北市建筑装饰装修管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 3 条 · 释义及其明列示例核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录14202.lean#L27) · [第 6 条 · 义务](行为规范001.lean#L98) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 并列行为核对](条文补录2301.lean#L40) · [第 9 条 · 事前禁令分支核对](条文补录3701.lean#L96) · [第 10 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 11 条 · 加强工作](条文补录1701.lean#L90) · [12](淮北市建筑装饰装修管理条例.lean#L11) · [13](淮北市建筑装饰装修管理条例.lean#L45) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [15](淮北市建筑装饰装修管理条例.lean#L68) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 17 条 · 条件禁止](条文补录401.lean#L197) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 19 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 20 条 · 分句条件义务](条文补录601.lean#L157) · [第 21 条 · 逐项禁令核对](条文补录4301.lean#L44) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 23 条 · 并列三项任务](条文补录1101.lean#L169) · [第 24 条 · 及时办理](条文补录1201.lean#L78) · [第 25 条 · 责令事项核对](条文补录2601.lean#L40) · [第 26 条 · 罚款区间](数值规则.lean#L66) · [第 27 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 法律法规转致](条文补录1001.lean#L78) · [第 29 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 30 条 · 何时开始施行](条文补录14201.lean#L14) |
| [淮北市文明行为促进条例](原文/淮北市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L267) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 7 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 8 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 9 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 10 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 11 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 12 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [13](淮北市文明行为促进条例.lean#L41) · [14](淮北市文明行为促进条例.lean#L11) · [第 15 条 · 并列四项任务](条文补录1101.lean#L182) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 19 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 23 条 · 可选手段及所属事项核对](条文补录9001.lean#L11) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 26 条 · 并列两项任务](条文补录1101.lean#L195) · [第 27 条 · 健全或完善事项](条文补录1601.lean#L168) · [第 28 条 · 及时办理](条文补录1201.lean#L91) · [第 29 条 · 主体权利行使](条文补录901.lean#L25) · [第 30 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 31 条 · 罚款区间](条文补录001.lean#L403) · [第 32 条 · 罚款区间](数值规则.lean#L94) · [第 33 条 · 责令事项核对](条文补录2601.lean#L96) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 36 条 · 何时开始施行](条文补录14201.lean#L42) |
| [淮北市淮海战役红色资源保护条例](原文/淮北市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L284) · [3](淮北市淮海战役红色资源保护条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 13 条 · 并列两项任务](条文补录1101.lean#L208) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L124) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 办理程度核对](条文补录2501.lean#L78) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 分项义务](条文补录301.lean#L300) · [第 20 条 · 并列原则核对](条文补录1401.lean#L26) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 22 条 · 层级履行核对](条文补录4701.lean#L43) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 24 条 · 鼓励事项](条文补录1501.lean#L68) · [第 25 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 26 条 · 层级履行核对](条文补录4701.lean#L58) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 鼓励事项](条文补录1501.lean#L110) · [第 30 条 · 义务](行为规范001.lean#L120) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 并列四项任务](条文补录1101.lean#L221) · [第 33 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 35 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 42 条 · 法律法规转致](条文补录1001.lean#L143) · [第 43 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 44 条 · 何时开始施行](条文补录001.lean#L419) |
| [淮北市燃放烟花爆竹管理条例](原文/淮北市燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4) | 18 | [1](淮北市燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L321) · [第 3 条 · 并列两项任务](条文补录1101.lean#L234) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [5](淮北市燃放烟花爆竹管理条例.lean#L24) · [第 6 条 · 义务](行为规范001.lean#L127) · [7](淮北市燃放烟花爆竹管理条例.lean#L39) · [8](淮北市燃放烟花爆竹管理条例.lean#L54) · [第 9 条 · 条件义务](条文补录401.lean#L262) · [10](淮北市燃放烟花爆竹管理条例.lean#L77) · [11](淮北市燃放烟花爆竹管理条例.lean#L90) · [第 12 条 · 分项义务](条文补录301.lean#L337) · [第 13 条 · 分句条件义务](条文补录601.lean#L170) · [第 14 条 · 罚款区间](数值规则.lean#L107) · [第 15 条 · 罚款区间](条文补录001.lean#L432) · [16](淮北市燃放烟花爆竹管理条例.lean#L104) · [第 17 条 · 法律法规转致](条文补录1001.lean#L156) · [18](淮北市燃放烟花爆竹管理条例.lean#L117) |
| [淮北市爱国卫生条例](原文/淮北市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc) | 20 | [1](淮北市爱国卫生条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L356) · [第 3 条 · 义务](行为规范001.lean#L134) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 6 条 · 义务](行为规范001.lean#L138) · [7](淮北市爱国卫生条例.lean#L24) · [8](淮北市爱国卫生条例.lean#L38) · [第 9 条 · 并列五项任务](条文补录1101.lean#L247) · [第 10 条 · 义务](行为规范001.lean#L142) · [第 11 条 · 义务](行为规范001.lean#L146) · [12](淮北市爱国卫生条例.lean#L54) · [第 13 条 · 义务](行为规范001.lean#L150) · [第 14 条 · 义务](行为规范001.lean#L154) · [第 15 条 · 加强工作](条文补录1701.lean#L116) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 17 条 · 及时办理](条文补录1201.lean#L104) · [18](淮北市爱国卫生条例.lean#L68) · [第 19 条 · 法律法规转致](条文补录1001.lean#L169) · [第 20 条 · 何时开始施行](条文补录001.lean#L445) |
| [淮北市电梯安全条例](原文/淮北市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L129) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 义务](行为规范001.lean#L161) · [第 6 条 · 义务](行为规范001.lean#L165) · [第 7 条 · 数量下限](条文补录101.lean#L161) · [第 8 条 · 义务](行为规范001.lean#L169) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 10 条 · 数量下限](条文补录101.lean#L178) · [第 11 条 · 条件义务](条文补录401.lean#L275) · [第 12 条 · 义务限定核对·处置对象](条文补录10001.lean#L54) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 14 条 · 分句条件义务](条文补录601.lean#L196) · [第 15 条 · 日数余量](条文补录001.lean#L458) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 17 条 · 日数余量](条文补录001.lean#L472) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 19 条 · 日数余量](条文补录001.lean#L487) · [第 20 条 · 分项义务](条文补录301.lean#L373) · [第 21 条 · 列举情形之一](条文补录301.lean#L396) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 25 条 · 分项禁止](条文补录301.lean#L415) · [第 26 条 · 义务限定核对·实施方](条文补录10001.lean#L75) · [第 27 条 · 社会公开](条文补录1201.lean#L117) · [第 28 条 · 日数余量](条文补录001.lean#L511) · [第 29 条 · 义务](行为规范001.lean#L173) · [第 30 条 · 禁止](行为规范001.lean#L177) · [第 31 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 32 条 · 分项义务](条文补录301.lean#L438) · [第 33 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 34 条 · 日数余量](条文补录001.lean#L535) · [第 35 条 · 连续编号分项核对·列举禁令的行为命中](条文补录15401.lean#L46) · [第 36 条 · 义务](行为规范001.lean#L181) · [第 37 条 · 义务](行为规范001.lean#L185) · [第 38 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L11) · [第 39 条 · 义务](行为规范001.lean#L189) · [第 40 条 · 主体权利行使](条文补录901.lean#L38) · [第 41 条 · 义务](行为规范001.lean#L193) · [第 42 条 · 义务](行为规范001.lean#L197) · [第 43 条 · 立即办理](条文补录1201.lean#L130) · [44](淮北市电梯安全条例.lean#L13) · [第 45 条 · 立即办理](条文补录1201.lean#L143) · [第 46 条 · 限期指令核对](条文补录2601.lean#L110) · [第 47 条 · 罚款区间](条文补录001.lean#L550) · [第 48 条 · 罚款区间](条文补录001.lean#L564) · [第 49 条 · 罚款区间](条文补录001.lean#L580) · [第 50 条 · 任一情形](条文补录001.lean#L596) · [第 51 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 52 条 · 罚款区间](条文补录001.lean#L611) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 54 条 · 处罚转致核对](条文补录3301.lean#L26) · [第 55 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 56 条 · 何时开始施行](条文补录14201.lean#L56) |
| [淮北市科技创新促进条例](原文/淮北市科技创新促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L458) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 5 条 · 并列六项任务](条文补录1101.lean#L260) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L64) · [第 8 条 · 义务](行为规范001.lean#L204) · [第 9 条 · 支持职责核对](条文补录2801.lean#L39) · [第 10 条 · 并列两项任务](条文补录1101.lean#L273) · [11](淮北市科技创新促进条例.lean#L40) · [第 12 条 · 并列三项任务](条文补录1101.lean#L286) · [第 13 条 · 义务](行为规范001.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L212) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 16 条 · 并列两项任务](条文补录1101.lean#L299) · [第 17 条 · 鼓励事项](条文补录1501.lean#L124) · [第 18 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L216) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 21 条 · 支持事项](条文补录1501.lean#L138) · [第 22 条 · 义务](行为规范001.lean#L220) · [第 23 条 · 清单义务适用](条文补录2001.lean#L41) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L246) · [第 25 条 · 层级履行核对](条文补录4701.lean#L88) · [第 26 条 · 健全或完善事项](条文补录1601.lean#L259) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 28 条 · 会同办理](条文补录1201.lean#L156) · [第 29 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [30](淮北市科技创新促进条例.lean#L11) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L208) · [32](施行日期.lean#L1) |
| [淮北市绿化条例](原文/淮北市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L474) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列两项任务](条文补录1101.lean#L312) · [第 7 条 · 主体许可行为](条文补录901.lean#L51) · [第 8 条 · 主体权利行使](条文补录901.lean#L64) · [第 9 条 · 会同办理](条文补录1201.lean#L169) · [第 10 条 · 比例下限](条文补录101.lean#L191) · [第 11 条 · 并列义务](条文补录401.lean#L288) · [第 12 条 · 会同办理](条文补录1201.lean#L182) · [第 13 条 · 义务](行为规范001.lean#L227) · [第 14 条 · 推进职责核对](条文补录2801.lean#L52) · [第 15 条 · 数量下限](条文补录101.lean#L204) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 17 条 · 并列两项任务](条文补录1101.lean#L325) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L209) · [第 19 条 · 明确事项核对](条文补录3001.lean#L51) · [第 20 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 21 条 · 并列三项任务](条文补录1101.lean#L338) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [第 23 条 · 鼓励事项](条文补录1501.lean#L152) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 阶段义务](条文补录501.lean#L67) · [第 26 条 · 阶段义务](条文补录501.lean#L80) · [第 27 条 · 开展活动](条文补录1701.lean#L142) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 29 条 · 条件义务](条文补录401.lean#L301) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 31 条 · 禁止](行为规范001.lean#L231) · [第 32 条 · 条件义务](条文补录401.lean#L314) · [33](淮北市绿化条例.lean#L11) · [第 34 条 · 禁止行为](条文补录001.lean#L624) · [第 35 条 · 禁止行为](条文补录001.lean#L645) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 37 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 38 条 · 办理程度核对](条文补录2501.lean#L91) · [第 39 条 · 层级履行核对](条文补录4701.lean#L103) · [第 40 条 · 任一情形](条文补录001.lean#L664) · [第 41 条 · 罚款区间](数值规则.lean#L120) · [第 42 条 · 处罚条件及认定核对](条文补录13701.lean#L47) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L65) · [第 45 条 · 何时开始施行](条文补录14201.lean#L70) |
| [淮北市城乡规划条例](原文/淮北市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b) | 56 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L190) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 5 条 · 比例要求的包含式下限](条文补录11701.lean#L11) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 10 条 · 组织活动](条文补录1701.lean#L38) · [第 11 条 · 并列义务](条文补录401.lean#L119) · [第 12 条 · 法律法规转致](条文补录1001.lean#L39) · [第 13 条 · 编制文件](条文补录1601.lean#L51) · [第 14 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 15 条 · 组织活动](条文补录1701.lean#L51) · [第 16 条 · 制定编制主体](条文补录2201.lean#L38) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 18 条 · 义务](行为规范001.lean#L57) · [第 19 条 · 义务](行为规范001.lean#L61) · [第 20 条 · 组织活动](条文补录1701.lean#L64) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 22 条 · 并列行为核对](条文补录2301.lean#L12) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 并列义务](条文补录401.lean#L132) · [第 26 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 28 条 · 数量上限](条文补录101.lean#L80) · [第 29 条 · 期限余量](数值规则.lean#L39) · [第 30 条 · 日数余量](条文补录001.lean#L112) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 事后履责分支核对](条文补录3701.lean#L40) · [第 33 条 · 日数余量](条文补录001.lean#L126) · [第 34 条 · 数量下限](条文补录101.lean#L95) · [第 35 条 · 阶段义务](条文补录501.lean#L15) · [第 36 条 · 数量下限](条文补录101.lean#L108) · [第 37 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 38 条 · 数量上限](条文补录101.lean#L124) · [第 39 条 · 日数余量](条文补录001.lean#L142) · [第 40 条 · 日数余量](条文补录001.lean#L156) · [第 41 条 · 日数余量](条文补录001.lean#L171) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 43 条 · 阶段义务](条文补录501.lean#L28) · [第 44 条 · 义务](行为规范001.lean#L65) · [第 45 条 · 义务](行为规范001.lean#L69) · [第 46 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 47 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 48 条 · 日数余量](条文补录001.lean#L186) · [第 49 条 · 日数余量](条文补录001.lean#L204) · [第 50 条 · 分句条件义务](条文补录601.lean#L118) · [第 51 条 · 及时办理](条文补录1201.lean#L13) · [第 52 条 · 列举行为择一核对](条文补录4201.lean#L25) · [第 53 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 54 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 55 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 56 条 · 何时开始施行](条文补录001.lean#L217) |
| [淮北市户外广告和牌匾标识管理条例](原文/淮北市户外广告和牌匾标识管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L105) · [第 7 条 · 义务](行为规范001.lean#L109) · [第 8 条 · 明确事项核对](条文补录3001.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L113) · [第 10 条 · 规定要求核对](条文补录1401.lean#L13) · [第 11 条 · 列举情形之一](条文补录301.lean#L244) · [第 12 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 条件义务](条文补录401.lean#L210) · [第 14 条 · 直接负责事项](条文补录801.lean#L56) · [第 15 条 · 条件义务](条文补录401.lean#L223) · [第 16 条 · 工作日数余量](条文补录001.lean#L305) · [第 17 条 · 日数余量](条文补录001.lean#L319) · [第 18 条 · 期限余量](数值规则.lean#L81) · [第 19 条 · 日数余量](条文补录001.lean#L333) · [第 20 条 · 比例下限](条文补录101.lean#L148) · [第 21 条 · 日数余量](条文补录001.lean#L347) · [第 22 条 · 日数余量](条文补录001.lean#L361) · [第 23 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 24 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 25 条 · 条件义务](条文补录401.lean#L236) · [第 26 条 · 条件禁止](条文补录401.lean#L249) · [第 27 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 28 条 · 条件授权分支核对](条文补录3701.lean#L110) · [第 29 条 · 罚款区间](条文补录001.lean#L375) · [第 30 条 · 责令事项核对](条文补录2601.lean#L54) · [第 31 条 · 罚款区间](条文补录001.lean#L390) · [第 32 条 · 同版引条前件](条文补录10201.lean#L12) · [第 33 条 · 限期指令核对](条文补录2601.lean#L68) · [第 34 条 · 限期指令核对](条文补录2601.lean#L82) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 36 条 · 法律法规转致](条文补录1001.lean#L104) · [第 37 条 · 何时开始施行](条文补录14201.lean#L28) |
| [淮北市非机动车管理条例](原文/淮北市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 义务](行为规范001.lean#L238) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 6 条 · 标准规范核对](条文补录1401.lean#L39) · [第 7 条 · 分句条件义务](条文补录601.lean#L222) · [第 8 条 · 按项核对明列禁止](条文补录9301.lean#L80) · [第 9 条 · 并列义务](条文补录401.lean#L327) · [第 10 条 · 期限余量](数值规则.lean#L133) · [第 11 条 · 义务](行为规范001.lean#L242) · [第 12 条 · 鼓励事项](条文补录1501.lean#L166) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 14 条 · 年满周岁](条文补录101.lean#L221) · [第 15 条 · 义务](行为规范001.lean#L246) · [第 16 条 · 并列两项任务](条文补录1101.lean#L351) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 19 条 · 义务](行为规范001.lean#L250) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 21 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 22 条 · 任一情形](条文补录001.lean#L682) · [第 23 条 · 罚款区间](条文补录001.lean#L699) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 25 条 · 法律法规转致](条文补录1001.lean#L234) · [第 26 条 · 何时开始施行](条文补录14201.lean#L84) |

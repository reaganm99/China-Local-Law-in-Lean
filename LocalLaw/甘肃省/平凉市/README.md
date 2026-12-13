# 平凉市地方性法规

[返回甘肃省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 10 件**　共归档 10 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 401 / 401 个可计条号，其中 391 条涉及具体规则，另有 10 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [平凉市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111)

索引公布日 2022-10-20，施行日 2023-02-01。

> 第二条　本市行政区域内犬只的饲养、经营以及相关管理活动，适用本条例。
> 军事机关、公安机关以及动物园、科研机构等单位因特定工作需要饲养犬只的，不适用本条例。

[第 2 条 · 地域范围和特定工作用犬排除 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域范围和特定工作用犬排除。本市养犬活动中的特定工作用犬情形排除适用。 -/
def appliesToDogActivityRule (localActivity specialWorkDog : Bool) : Bool :=
  localActivity && !specialWorkDog

theorem appliesToDogActivity (localActivity : Bool) : appliesToDogActivityRule localActivity true = false := by cases localActivity <;> rfl

example : appliesToDogActivityRule true false = true := by decide
example : appliesToDogActivityRule true true = false := by decide
```

</details>

> 第十二条　公安机关是养犬管理工作的行政主管部门，履行下列职责:
> （一）组织、协调本辖区养犬管理工作；
> （二）办理养犬登记和年度审验;
> （三）建立养犬管理电子信息系统，提供养犬信息服务；
> （四）查处违法养犬行为；
> （五）法律法规规定的其他职责。

[第 12 条 · 公安登记及年度审验职责 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公安登记及年度审验职责。公安机关办理养犬登记和年度审验。 -/
def completesPoliceProcessingRule (registrationHandled annualReviewHandled : Bool) : Bool :=
  registrationHandled && annualReviewHandled

theorem completesPoliceProcessing (annualReviewHandled : Bool) : completesPoliceProcessingRule false annualReviewHandled = false := by rfl

example : completesPoliceProcessingRule true true = true := by decide
example : completesPoliceProcessingRule false true = false := by decide
```

</details>

> 第十四条　农业农村或者畜牧兽医部门履行下列职责:
> （一）负责犬只狂犬病免疫、检疫和电子标识的植入，建立免疫档案;
> （二）建立犬只疫情监测网络，对狂犬病等人畜共患病进行预警;
> （三）对犬只养殖、诊疗等活动监督管理;
> （四）法律法规规定的其他职责。

[第 14 条 · 农业农村或畜牧兽医部门的监督职责 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业农村或畜牧兽医部门的监督职责。农业农村或者畜牧兽医部门对养殖与诊疗活动开展监督管理。 -/
def coversSectorOversightRule (breedingOversight practiceOversight : Bool) : Bool :=
  breedingOversight && practiceOversight

theorem coversSectorOversight (practiceOversight : Bool) : coversSectorOversightRule false practiceOversight = false := by rfl

example : coversSectorOversightRule true true = true := by decide
example : coversSectorOversightRule false true = false := by decide
```

</details>

> 第十六条　卫生健康部门履行下列职责:
> （一）负责狂犬病等疾病的预防宣传，狂犬病疫情的监测；
> （二）人用狂犬病疫苗的供应、运输、保存、使用和患者的诊治工作；
> （三）法律法规规定的其他职责。
> 3.  犬只免疫与登记

[第 16 条 · 卫生健康部门的公共卫生职责 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 卫生健康部门的公共卫生职责。卫生健康部门开展预防宣传和疫情监测。 -/
def coversPublicHealthDutiesRule (preventionOutreach surveillance : Bool) : Bool :=
  preventionOutreach && surveillance

theorem coversPublicHealthDuties (surveillance : Bool) : coversPublicHealthDutiesRule false surveillance = false := by rfl

example : coversPublicHealthDutiesRule true true = true := by decide
example : coversPublicHealthDutiesRule false true = false := by decide
```

</details>

> 第十七条　严格管理区实行养犬登记、年度审验和免疫制度;一般管理区实行犬只免疫制度。

[第 17 条 · 严格管理区的登记和审验 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L77)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区的登记和审验。严格管理区同时实行登记和年度审验。 -/
def meetsStrictAreaAdministrationRule (registration annualReview : Bool) : Bool :=
  registration && annualReview

theorem meetsStrictAreaAdministration (annualReview : Bool) : meetsStrictAreaAdministrationRule false annualReview = false := by rfl

example : meetsStrictAreaAdministrationRule true true = true := by decide
example : meetsStrictAreaAdministrationRule false true = false := by decide
```

</details>

> 第十八条　养犬人应当按照法律法规规定对犬只定期接种狂犬病疫苗，并在养犬登记前植入电子标识，取得犬只免疫证明和电子标识植入证明。
> 犬只的免疫和电子标识植入费用由养犬人自行负担。

[第 18 条 · 费用负担 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 费用负担。养犬人自行负担免疫和电子标识植入费用。 -/
def ownerBearsBothCostsRule (immunizationCost identificationCost : Bool) : Bool :=
  immunizationCost && identificationCost

theorem ownerBearsBothCosts (identificationCost : Bool) : ownerBearsBothCostsRule false identificationCost = false := by rfl

example : ownerBearsBothCostsRule true true = true := by decide
example : ownerBearsBothCostsRule false true = false := by decide
```

</details>

> 第二十三条　养犬人违反本条例规定，一年内被行政处罚累计达三次，或者被没收犬只、注销犬只登记证的，自最后一次行政处罚决定作出之日起两年内不予办理养犬登记。

[第 23 条 · 两年登记限制及其触发条件 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两年登记限制及其触发条件。以一年内因违反本条例被行政处罚的次数为输入。没收犬只、注销登记证这一分支是否成立由外部核实，限制期从最后一次处罚决定作出之日起算。 -/
def dogRegistrationBar (annualPenalties : Nat) (otherGroundConfirmed : Bool)
    (completedYearsFromLastDecision : Nat) : Bool :=
  decide (completedYearsFromLastDecision < 2) &&
    (decide (3 ≤ annualPenalties) || otherGroundConfirmed)

theorem threePenaltiesBlockRegistration (other : Bool) (years : Nat) (h : years < 2) :
    dogRegistrationBar 3 other years = true := by simp [dogRegistrationBar,h]

example : dogRegistrationBar 2 true 1 = true := by decide
example : dogRegistrationBar 2 false 1 = false := by decide
example : dogRegistrationBar 3 false 2 = false := by decide
```

</details>

> 第二十九条　养犬人不得有下列行为:
> （一）在集体宿舍和合租屋内饲养犬只;
> （二）饲养犬只干扰他人正常生活;
> （三）放任、驱使犬只恐吓、伤害他人;
> （四）组织、参与"斗犬"活动;
> （五）遗弃、虐待或者擅自处死犬只;
> （六）擅自掩埋或者随意抛弃犬只尸体;
> （七）放任犬只在道路上影响交通秩序和安全;
> （八）携带禁养犬只进入严格管理区;
> （九）伪造、变造、涂改、冒用、转让、买卖养犬管理相关证件;
> （十）法律法规禁止的其他行为。

[第 29 条 · 养犬行为禁止中的住处与生活干扰 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 养犬行为禁止中的住处与生活干扰。在集体宿舍或合租屋内养犬及干扰他人正常生活的饲养行为属于禁止项。 -/
def hasSelectedDogKeepingViolationRule (prohibitedSharedResidence disruptsNormalLife : Bool) : Bool :=
  prohibitedSharedResidence || disruptsNormalLife

theorem hasSelectedDogKeepingViolation (disruptsNormalLife : Bool) : hasSelectedDogKeepingViolationRule true disruptsNormalLife = true := by rfl

example : hasSelectedDogKeepingViolationRule false true = true := by decide
example : hasSelectedDogKeepingViolationRule false false = false := by decide
```

</details>

> 第三十条　携带犬只外出时，在严格管理区应当遵守下列规定:
> （一）不得由无民事行为能力人或者限制民事行为能力人单独携带犬只;
> （二）用犬绳牵领，小型犬只应当用长度为一点五米以下的犬绳;大中型犬应当用长度为一米以下的犬绳;
> （三）在楼道、电梯及其他拥挤场合，应当收紧犬绳、贴身携带犬只、为犬只佩戴嘴套;
> （四）主动避让行人;
> （五）携带清洁用具，即时清理犬只排泄物;
> （六）有效制止犬只持续吠叫、追咬等攻击行人的行为;
> （七）单位饲养的犬只应当拴养或者圈养，确因需要离开饲养场所的，应当将犬只装入犬笼;
> （八）不得乘坐除出租汽车以外的公共交通工具，乘坐出租汽车的，应当征得驾驶人员同意。

[第 30 条 · 严格管理区外出乘坐公共交通 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 严格管理区外出乘坐公共交通。出租汽车须经驾驶人员同意，其他公共交通工具不得乘坐。 -/
def mayUsePublicTransportRule (taxi consentMissing : Bool) : Bool :=
  taxi && !consentMissing

theorem mayUsePublicTransport (taxi : Bool) : mayUsePublicTransportRule taxi true = false := by cases taxi <;> rfl

example : mayUsePublicTransportRule true false = true := by decide
example : mayUsePublicTransportRule true true = false := by decide
```

</details>

> 第三十二条　本条例第三十条第八项、第三十一条不适用于携带导盲犬的盲人和携带扶助犬的肢体重残人。

[第 32 条 · 两项规定的辅助犬例外 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两项规定的辅助犬例外。携带导盲犬的盲人及携带扶助犬的肢体重残人适用例外。 -/
def hasAssistanceDogExceptionRule (blindWithGuideDog severelyDisabledWithAssistanceDog : Bool) : Bool :=
  blindWithGuideDog || severelyDisabledWithAssistanceDog

theorem hasAssistanceDogException (severelyDisabledWithAssistanceDog : Bool) : hasAssistanceDogExceptionRule true severelyDisabledWithAssistanceDog = true := by rfl

example : hasAssistanceDogExceptionRule false true = true := by decide
example : hasAssistanceDogExceptionRule false false = false := by decide
```

</details>

> 第三十九条　犬只伤害他人的，养犬人应当在二十四小时内将伤人犬只送至犬只留检所进行传染病检验，并将检验情况报送公安机关载入养犬登记电子档案。

[第 39 条 · 检验情况报送与登记档案 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L178)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检验情况报送与登记档案。将检验情况报送公安机关并载入电子登记档案。 -/
def completesIncidentRecordRule (reportedToPolice enteredInElectronicFile : Bool) : Bool :=
  reportedToPolice && enteredInElectronicFile

theorem completesIncidentRecord (enteredInElectronicFile : Bool) : completesIncidentRecordRule false enteredInElectronicFile = false := by rfl

example : completesIncidentRecordRule true true = true := by decide
example : completesIncidentRecordRule false true = false := by decide
```

</details>

> 第四十条　从事犬只经营活动，应当符合国家规定的动物防疫条件和经营条件，依法办理相关许可、登记，并接受市场监督管理和农业农村或者畜牧兽医管理部门的监督检查。
> 从事犬只诊疗活动，应当依法取得农业农村或者畜牧兽医管理部门发放的动物诊疗许可证，诊疗人员应当具有相应的兽医资格。
> 犬只救助机构不得从事犬只繁殖、经营活动。

[第 40 条 · 犬只经营手续 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L191)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营手续。犬只经营依法办理相关许可和登记。 -/
def completesBusinessFormalitiesRule (permitObtained registrationCompleted : Bool) : Bool :=
  permitObtained && registrationCompleted

theorem completesBusinessFormalities (registrationCompleted : Bool) : completesBusinessFormalitiesRule false registrationCompleted = false := by rfl

example : completesBusinessFormalitiesRule true true = true := by decide
example : completesBusinessFormalitiesRule false true = false := by decide
```

</details>

> 第四十三条　县（市、区）人民政府应当按照国家规定的动物防疫条件设置犬只交易市场。
> 犬只交易应当在犬只交易市场内进行，不得流动交易或者占道交易。

[第 43 条 · 犬只市场交易场所 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只市场交易场所。犬只交易在犬只交易市场内进行，不得流动交易或占道交易。 -/
def meetsDogMarketVenueRuleRule (atDogMarket mobileOrRoadside : Bool) : Bool :=
  atDogMarket && !mobileOrRoadside

theorem meetsDogMarketVenueRule (atDogMarket : Bool) : meetsDogMarketVenueRuleRule atDogMarket true = false := by cases atDogMarket <;> rfl

example : meetsDogMarketVenueRuleRule true false = true := by decide
example : meetsDogMarketVenueRuleRule true true = false := by decide
```

</details>

> 第四十四条　进入市场交易的犬只，应当具备有效的犬只免疫、检疫合格证明和电子标识植入证明。
> 未按照规定对适龄犬只进行狂犬病免疫的，禁止交易。
> 犬只出生不满三个月交易的可以不受本条第一款中有关电子标识植入证明的限制。

[第 44 条 · 证件与未满三月标识例外 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L220)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证件与未满三月标识例外。交易犬只有有效免疫和检疫证明，未满三个月可免电子标识证明。 -/
def meetsMarketDocumentRequirementsRule (requiredHealthDocuments identificationOrYoungPuppyException : Bool) : Bool :=
  requiredHealthDocuments && identificationOrYoungPuppyException

theorem meetsMarketDocumentRequirements (identificationOrYoungPuppyException : Bool) : meetsMarketDocumentRequirementsRule false identificationOrYoungPuppyException = false := by rfl

example : meetsMarketDocumentRequirementsRule true true = true := by decide
example : meetsMarketDocumentRequirementsRule false true = false := by decide
```

</details>

> 第四十五条　犬只交易市场应当实行定期休市消毒或者市场区域轮休消毒制度。

[第 45 条 · 交易市场制度选项 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L235)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交易市场制度选项。交易市场可实行定期休市消毒或市场区域轮休消毒。 -/
def hasMarketSanitationScheduleRule (periodicClosure rotatingZoneClosure : Bool) : Bool :=
  periodicClosure || rotatingZoneClosure

theorem hasMarketSanitationSchedule (rotatingZoneClosure : Bool) : hasMarketSanitationScheduleRule true rotatingZoneClosure = true := by rfl

example : hasMarketSanitationScheduleRule false true = true := by decide
example : hasMarketSanitationScheduleRule false false = false := by decide
```

</details>

> 第四十六条　养犬人违反本条例第十八条第一款规定，不按期接种狂犬病疫苗、植入电子标识的，由农业农村或者畜牧兽医管理部门依照相关法律法规的规定处理。

[第 46 条 · 违规处理的主管部门 · 查看 Lean 形式化](平凉市养犬管理条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违规处理的主管部门。对所列违反第十八条的行为由农业农村或者畜牧兽医部门依法处理。 -/
def triggersSectorHandlingRule (listedViolation competentSectorDepartment : Bool) : Bool :=
  listedViolation && competentSectorDepartment

theorem triggersSectorHandling (competentSectorDepartment : Bool) : triggersSectorHandlingRule false competentSectorDepartment = false := by rfl

example : triggersSectorHandlingRule true true = true := by decide
example : triggersSectorHandlingRule false true = false := by decide
```

</details>

### [平凉市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c)

索引公布日 2022-08-01，施行日 2022-11-01。

> 第四条　古树名木保护坚持全面保护、政府主导、属地管理、原地保护、科学管护、社会参与的原则。

[第 4 条 · 保护原则中的属地与原地 · 查看 Lean 形式化](平凉市古树名木保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则中的属地与原地。古树名木保护坚持属地管理与原地保护。 -/
def meetsLocalTreeProtectionPrinciplesRule (territorialManagement inPlaceProtection : Bool) : Bool :=
  territorialManagement && inPlaceProtection

theorem meetsLocalTreeProtectionPrinciples (inPlaceProtection : Bool) : meetsLocalTreeProtectionPrinciplesRule false inPlaceProtection = false := by rfl

example : meetsLocalTreeProtectionPrinciplesRule true true = true := by decide
example : meetsLocalTreeProtectionPrinciplesRule false true = false := by decide
```

</details>

> 第七条　乡（镇）人民政府、街道办事处和村（居）民委员会在县（市、区）人民政府及其有关部门的指导下，依法协助做好本行政区域内古树名木保护管理工作。

[第 7 条 · 基层组织协助 · 查看 Lean 形式化](平凉市古树名木保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层组织协助。乡镇、街道及村居组织在县级政府及部门指导下依法协助辖区保护。 -/
def meetsLocalTreeAssistanceRuleRule (countyGuidance localLawfulAssistance : Bool) : Bool :=
  countyGuidance && localLawfulAssistance

theorem meetsLocalTreeAssistanceRule (localLawfulAssistance : Bool) : meetsLocalTreeAssistanceRuleRule false localLawfulAssistance = false := by rfl

example : meetsLocalTreeAssistanceRuleRule true true = true := by decide
example : meetsLocalTreeAssistanceRuleRule false true = false := by decide
```

</details>

> 第二十一条　日常养护责任人应当做好松土、浇水、施肥和防治病虫害等养护工作，并在古树名木行政主管部门的指导下采取措施，防止自然灾害对古树名木造成损害。
> 古树名木受到损毁或者生长异常的，日常养护责任人应当及时报告县（市、区）古树名木行政主管部门。古树名木行政主管部门接到报告后应当及时组织专业技术人员采取抢救、复壮等处理措施。

[第 21 条 · 日常养护责任人的报告条件 · 查看 Lean 形式化](平凉市古树名木保护条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 日常养护责任人的报告条件。古树名木受损或生长异常时及时报告县级主管部门。 -/
def needsTreeConditionReportRule (damaged abnormalGrowth : Bool) : Bool :=
  damaged || abnormalGrowth

theorem needsTreeConditionReport (abnormalGrowth : Bool) : needsTreeConditionReportRule true abnormalGrowth = true := by rfl

example : needsTreeConditionReportRule false true = true := by decide
example : needsTreeConditionReportRule false false = false := by decide
```

</details>

> 第二十七条　禁止移植古树名木，但有下列情形的除外：
> （一）古树名木的生长状况对公众生命、财产安全可能造成危害，且采取防护措施后仍无法消除隐患的；
> （二）原生长环境不适宜古树名木继续生长可能导致死亡的；
> （三）因实施重点工程建设项目，确实无法避让或无法进行有效保护的；
> （四）法律、法规规定的其他情形。

[第 27 条 · 移植禁令的所列情形例外 · 查看 Lean 形式化](平凉市古树名木保护条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 移植禁令的所列情形例外。隐患采取防护措施后仍无法消除，或原生环境不适宜并可能导致死亡的，属于移植禁令例外。 -/
def hasSelectedTransplantExceptionRule (unresolvedPublicHazard unsuitableHabitatRisksDeath : Bool) : Bool :=
  unresolvedPublicHazard || unsuitableHabitatRisksDeath

theorem hasSelectedTransplantException (unsuitableHabitatRisksDeath : Bool) : hasSelectedTransplantExceptionRule true unsuitableHabitatRisksDeath = true := by rfl

example : hasSelectedTransplantExceptionRule false true = true := by decide
example : hasSelectedTransplantExceptionRule false false = false := by decide
```

</details>

> 第二十八条　禁止砍伐古树名木，但有下列情形的除外：
> （一）符合本条例第二十七条第一项、第三项的规定，且树种生物学特性特殊，现有技术手段不能移植成活的；
> （二）感染传播性有害生物，且不可防治的；
> （三）法律、法规规定的其他情形。

[第 28 条 · 砍伐禁令的第一项例外 · 查看 Lean 形式化](平凉市古树名木保护条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砍伐禁令的第一项例外。符合前条第一项或者第三项，且树种特殊而现有技术不能移植成活的，为砍伐禁令例外。 -/
def hasFirstFellingExceptionRule (specifiedTransplantGround specialSpeciesCannotSurviveTransplant : Bool) : Bool :=
  specifiedTransplantGround && specialSpeciesCannotSurviveTransplant

theorem hasFirstFellingException (specialSpeciesCannotSurviveTransplant : Bool) : hasFirstFellingExceptionRule false specialSpeciesCannotSurviveTransplant = false := by rfl

example : hasFirstFellingExceptionRule true true = true := by decide
example : hasFirstFellingExceptionRule false true = false := by decide
```

</details>

### [平凉市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5)

按索引 2024-08-01 公布版本，2024-09-01 施行。

> 第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。

[第 32 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](平凉市地方立法条例.lean#L13)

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

> 第五十二条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出

[第 52 条 · 全文 · 查看 Lean 形式化](平凉市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。法规案全体会议未通过，提案人认为必须制定，可按本条例程序重提。 -/
def resubmitRejectedBill52 (legislativeBill rejectedAtFullSession sponsorConsidersNecessary followsStatutoryProcedure : Bool) : Bool := legislativeBill && rejectedAtFullSession && sponsorConsidersNecessary && followsStatutoryProcedure
theorem resubmitRejectedBill52Positive : resubmitRejectedBill52 true true true true = true := rfl
example : resubmitRejectedBill52 true true true true = true := rfl
example : resubmitRejectedBill52 true true true false = false := rfl
```

</details>

> 第六十二条　市人民代表大会及其常务委员会制定的地方性法规和市人民政府制定的规章，在本市行政区域内适用。

[第 62 条 · 全文 · 查看 Lean 形式化](平凉市地方立法条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。市人大及常委会法规和市政府规章均在本市行政区域适用。 -/
def municipalLawTerritorial62 (localRegulationFromCityCongress regulationFromStandingCommittee ruleFromCityGovernment insideCity : Bool) : Bool := (localRegulationFromCityCongress || regulationFromStandingCommittee || ruleFromCityGovernment) && insideCity
theorem municipalLawTerritorial62Positive : municipalLawTerritorial62 false false true true = true := rfl
example : municipalLawTerritorial62 false false true true = true := rfl
example : municipalLawTerritorial62 true true true false = false := rfl
```

</details>

### [平凉市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6)

索引公布日 2021-06-30，施行日 2021-10-01。

> 第四条　扬尘污染防治坚持政府主导、企业主体、公众参与、源头治理、防治结合的原则。

[第 4 条 · 扬尘污染防治基本原则 · 查看 Lean 形式化](平凉市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治基本原则。同时纳入政府主导、企业主体、公众参与、源头治理和防治结合五项原则。 -/
def dustPrinciples (government enterprise publicParticipation sourceControl combinedPrevention : Bool) : Bool :=
  government && enterprise && publicParticipation && sourceControl && combinedPrevention

theorem dustPrinciplesRequirePrevention (government enterprise publicParticipation sourceControl combinedPrevention : Bool) :
    dustPrinciples government enterprise publicParticipation sourceControl combinedPrevention = true →
    sourceControl = true ∧ combinedPrevention = true := by
  simp [dustPrinciples, Bool.and_eq_true]
  intro _ _ _ source combined
  exact ⟨source, combined⟩

example : dustPrinciples true true true true true = true := rfl
example : dustPrinciples true true true false true = false := rfl
```

</details>

### [平凉市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42)

索引公布日 2024-10-15，施行日 2024-11-01。

> 第五条　市、县（市、区）精神文明建设牵头协调部门统筹推进本行政区域内文明行为的促进工作，负责文明行为促进工作的指导、协调、监督、检查和宣传等事宜。

[第 5 条 · 文明行为促进的统筹职责 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进的统筹职责。本行政区域内的统筹推进由市、县（市、区）精神文明建设牵头协调部门负责。 -/
def coordinatesCivilConduct (isLeadDepartment withinJurisdiction : Bool) : Bool :=
  isLeadDepartment && withinJurisdiction

theorem leadDepartmentCoordinatesLocally : coordinatesCivilConduct true true = true := rfl

example : coordinatesCivilConduct true false = false := rfl
example : coordinatesCivilConduct false true = false := rfl
example : coordinatesCivilConduct true true = true := rfl
```

</details>

> 第八条　公民应当保护生态环境，自觉遵守下列规定：
> （一）在甘肃太统—崆峒山国家级自然保护区内，严格执行有关法律法规，不得擅自进入划定的保护区域，不得投喂、诱捕野生动物，不得食用野生动物及其制品；
> （二）在泾河、葫芦河等流域内，严格执行有关法律法规，不得破坏渔业资源和水域生态；
> （三）严格执行《平凉市饮用水水源地保护条例》，不得在饮用水水源保护区从事可能污染水体的活动；
> （四）严格执行《平凉市烟花爆竹燃放管理规定》，不得以不安全不文明的方式燃放烟花爆竹，不得在禁止的时段和区域内燃放烟花爆竹；
> （五）严格执行《平凉市扬尘污染防治条例》，不得从事对大气环境造成污染的活动；
> （六）严格执行《平凉市古树名木保护条例》，不得从事损害古树名木及古树后续资源的活动；
> （七）开展野外徒步、宿营、垂钓和观看演出等活动，自行清理废弃物；
> （八）其他保护生态环境的文明行为规范。

[第 8 条 · 第七项活动废弃物清理 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第七项活动废弃物清理。开展野外徒步、宿营、垂钓或观看演出等活动时，自行清理废弃物。 -/
def activityWasteCompliance (listedActivity hasWaste clearedPersonally : Bool) : Bool :=
  !(listedActivity && hasWaste) || clearedPersonally

theorem listedActivityWasteMustBeCleared (clearedPersonally : Bool) :
    activityWasteCompliance true true clearedPersonally = true ↔ clearedPersonally = true := by
  cases clearedPersonally <;> decide

example : activityWasteCompliance true true true = true := rfl
example : activityWasteCompliance true true false = false := rfl
```

</details>

> 第十条　公民应当爱护公共环境卫生，自觉遵守下列规定：
> （一）不随地吐痰、便溺，文明如厕，爱护公厕设施；
> （二）分类投放垃圾，不乱扔果皮、纸屑、塑料袋、口香糖、烟头等废弃物；
> （三）不随意在建筑物、构筑物、地面等公共设施上涂写、刻画、喷涂、粘贴；
> （四）不损坏公共环境卫生设施、花草树木，不在禁止的时段和区域内露天烧烤；
> （五）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有呼吸道传染性疾病时佩戴口罩；
> （六）文明祭祀，不随意抛撒、焚烧丧葬祭奠物品；
> （七）其他维护公共环境卫生的行为规范。

[第 10 条 · 第二项垃圾分类投放 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项垃圾分类投放。投放垃圾时应当分类，并不得乱扔废弃物。 -/
def wasteDisposalCompliance (sorted littered : Bool) : Bool :=
  sorted && !littered

theorem wasteDisposalRequiresNoLittering (sorted littered : Bool) :
    wasteDisposalCompliance sorted littered = true → littered = false := by
  cases sorted <;> cases littered <;> decide

example : wasteDisposalCompliance true false = true := rfl
example : wasteDisposalCompliance true true = false := rfl
```

</details>

> 第十一条　公民应当文明出行，自觉遵守下列规定：
> （一）行人在人行道内行走，通过有交通信号指示的路口，按照交通信号指示通行，不随意横穿道路、跨越道路隔离设施；
> （二）乘坐公共交通工具，先下后上，主动为老、幼、病、残、孕乘客让座，不得强行占座，不得干扰驾驶人员安全驾驶；
> （三）文明规范使用、停放共享交通工具，不得毁损、抛弃、私自占用共享交通工具及其附属设备；
> （四）非机动车应当按照交通信号指示行驶，不得违规占用机动车道，不得逆行、抢行；
> （五）摩托车、电动自行车驾驶人和乘坐人按规定佩戴安全头盔；
> （六）驾驶车辆礼让行人，规范使用灯光和喇叭，低速通过扬尘、积水路段，不向车外抛洒物品；
> （七）驾驶车辆主动避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，不得违法占用应急车道；
> （八）机动车、非机动车按规定停放，不得占用无障碍设施通道和应急通道，不得妨碍车辆和行人通行；
> （九）其他文明出行的行为规范。

[第 11 条 · 第一项行人路口通行 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项行人路口通行。行人通过设有交通信号指示的路口，应按信号指示通行。 -/
def pedestrianSignalCompliance (signalized followedSignal : Bool) : Bool :=
  !signalized || followedSignal

theorem signalizedCrossingRequiresCompliance (followedSignal : Bool) :
    pedestrianSignalCompliance true followedSignal = true ↔ followedSignal = true := by
  cases followedSignal <;> decide

example : pedestrianSignalCompliance true true = true := rfl
example : pedestrianSignalCompliance true false = false := rfl
```

</details>

> 第十三条　公民应当维护社区文明，自觉遵守下列规定：
> （一）合理使用共用区域，不得在建筑物的阳台外、窗外、屋顶、平台、外走廊、楼道等空间堆放、吊挂影响他人生活、危害他人安全的物品，不得私自占用绿地、空地、空间；
> （二）不得违章搭建，擅自设置地桩、地锁等，不得占用消防通道，不得占用他人车位；
> （三）在指定区域规范停放电动车，不得在建筑物公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电；
> （四）在室内进行装修装饰、安装维修作业或者娱乐、健身等活动时，采取有效措施，避免干扰周围居民正常生活；
> （五）饲养宠物自觉维护公共环境卫生，不得影响他人生活；
> （六）其他维护社区文明的行为规范。

[第 13 条 · 第四项室内活动减扰 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四项室内活动减扰。室内装修、安装维修、娱乐或健身等活动中，应采取有效措施避免干扰周围居民正常生活。 -/
def neighborhoodMitigationCompliance (listedIndoorActivity effectiveMeasures : Bool) : Bool :=
  !listedIndoorActivity || effectiveMeasures

theorem listedIndoorActivityRequiresMitigation (effectiveMeasures : Bool) :
    neighborhoodMitigationCompliance true effectiveMeasures = true ↔ effectiveMeasures = true := by
  cases effectiveMeasures <;> decide

example : neighborhoodMitigationCompliance true true = true := rfl
example : neighborhoodMitigationCompliance true false = false := rfl
```

</details>

> 第十五条　公民应当文明使用网络，自觉遵守下列规定：
> （一）不得编造、散布危害国家安全、公共秩序和侵犯他人合法权益的信息，不得传播暴力、色情等不良信息；
> （二）抵制网络暴力，不得以发帖、跟帖、评论等方式谩骂、侮辱、诽谤、恐吓、恶意诋毁他人；
> （三）不得使用生成式人工智能侵害他人肖像权、名誉权、荣誉权、隐私权和个人信息权益；
> （四）网络主播应当引导用户文明互动、理性表达、合理消费，不在自媒体上进行低俗媚俗庸俗表演；
> （五）其他维护网络空间秩序的行为规范。

[第 15 条 · 第三项生成式人工智能权益保护 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项生成式人工智能权益保护。禁止使用生成式人工智能侵害该项列举的他人权益。 -/
def prohibitedGenerativeAIUse (usesGenerativeAI infringesListedRight : Bool) : Bool :=
  usesGenerativeAI && infringesListedRight

theorem generativeAIInfringementIsProhibited (infringesListedRight : Bool) :
    prohibitedGenerativeAIUse true infringesListedRight = true ↔ infringesListedRight = true := by
  cases infringesListedRight <;> decide

example : prohibitedGenerativeAIUse true true = true := rfl
example : prohibitedGenerativeAIUse true false = false := rfl
```

</details>

> 第十八条　公民应当注重家庭、家教、家风，倡导下列行为：
> （一）尊敬长辈，经常关心、看望、照料老人；
> （二）夫妻和睦，相互尊重，勤俭持家；
> （三）关爱未成年人身心健康，从小培养文明行为习惯；
> （四）家庭成员忠诚友善、互敬互爱、相互扶助，自觉履行抚养、赡养和扶养义务，不得实施家庭暴力；
> （五）其他维护家庭和谐的行为。

[第 18 条 · 第一项关爱长辈 · 查看 Lean 形式化](平凉市文明行为促进条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项关爱长辈。将经常关心、看望、照料老人作为倡导行为。 -/
def encouragedRegularElderCare (regularConcern regularVisits regularCare : Bool) : Bool :=
  regularConcern && regularVisits && regularCare

theorem elderCareIncludesRegularVisits (regularConcern regularVisits regularCare : Bool) :
    encouragedRegularElderCare regularConcern regularVisits regularCare = true → regularVisits = true := by
  simp [encouragedRegularElderCare, Bool.and_eq_true]
  intro _ visits _
  exact visits

example : encouragedRegularElderCare true true true = true := rfl
example : encouragedRegularElderCare true false true = false := rfl
```

</details>

### [平凉市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2)

索引公布日 2025-08-05，施行日 2025-10-01。

> 第二条　本市行政区域内机动车停车设施的规划、建设、使用和管理以及停车管理、停车服务等活动，适用本条例。
> 公共交通、道路客货运输、危险化学品运输等专用车辆停车不适用本条例。
> 法律、法规对机动车停车设施的规划、建设、使用和管理，以及停车管理、停车服务等活动已有规定的，从其规定。

[第 2 条 · 本地停车事项和专用车辆例外 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本地停车事项和专用车辆例外。本市范围内所列停车事项适用本条例，专用车辆停车除外。 -/
def appliesToParkingActivityRule (coveredLocalActivity specialPurposeVehicle : Bool) : Bool :=
  coveredLocalActivity && !specialPurposeVehicle

theorem appliesToParkingActivity (coveredLocalActivity : Bool) : appliesToParkingActivityRule coveredLocalActivity true = false := by cases coveredLocalActivity <;> rfl

example : appliesToParkingActivityRule true false = true := by decide
example : appliesToParkingActivityRule true true = false := by decide
```

</details>

> 第二十六条　机动车停车服务收费，区分不同停车设施的性质和特点，分别实行政府定价、政府指导价和市场调节价。
> 政府投资建设的机动车停车设施实行政府定价；国家机关、社会组织及其他公益、公用企业事业单位面向社会公众开放的停车设施等实行政府指导价；政府定价、政府指导价之外的停车设施实行市场调节价。

[第 26 条 · 收费方式分类 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 收费方式分类。政府投资建设的设施实行政府定价，其余列入指导价的设施实行政府指导价，其他实行市场调节价。 -/
inductive PriceClass where
  | government
  | guided
  | market
  deriving DecidableEq

def priceClass (governmentInvestment guidanceCategory : Bool) : PriceClass :=
  if governmentInvestment then .government
  else if guidanceCategory then .guided else .market

theorem governmentInvestmentSetsPriceClass (guidanceCategory : Bool) :
    priceClass true guidanceCategory = .government := by rfl

example : priceClass false true = .guided := by decide
example : priceClass false false ≠ .guided := by decide
```

</details>

> 第三十二条　在停车设施内停放机动车，应当按照收费标准支付停车服务费，并遵守下列规定：
> （一）服从引导，按照标志指示方向规范停车，且车身不得超出停车泊位；
> （二）不得占用、堵塞、封闭消防通道、人行盲道、疏散通道和安全出口；
> （三）不得停放装有易燃、易爆、有毒、有害等危险物品的机动车；
> （四）不得损坏停车设施、设备；
> （五）不得占用新能源汽车专用泊位和无障碍停车设施；
> （六）不得实施其他妨碍停车设施正常使用的行为；
> （七）法律、法规规定的其他事项。

[第 32 条 · 付费及规范停泊 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 付费及规范停泊。应按标准付费并遵照标志指示方向停车。 -/
def meetsSelectedParkingDutiesRule (paidStandardCharge followedDirection : Bool) : Bool :=
  paidStandardCharge && followedDirection

theorem meetsSelectedParkingDuties (followedDirection : Bool) : meetsSelectedParkingDutiesRule false followedDirection = false := by rfl

example : meetsSelectedParkingDutiesRule true true = true := by decide
example : meetsSelectedParkingDutiesRule false true = false := by decide
```

</details>

> 第三十五条　任何单位和个人不得擅自设置、毁损、撤除公共停车设施停车泊位、道路停车泊位或者据为专用；不得设置地桩、地锁等障碍物，或者采取其他方式阻碍停车泊位的正常使用，但因城市市政公用设施日常维护确需临时占用的除外。

[第 35 条 · 阻碍车位正常使用和维护例外 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 阻碍车位正常使用和维护例外。阻碍泊位正常使用原则上禁止，市政公用设施日常维护确需临时占用的除外。 -/
def prohibitsParkingObstructionRule (obstructsSpace necessaryTemporaryMaintenanceUse : Bool) : Bool :=
  obstructsSpace && !necessaryTemporaryMaintenanceUse

theorem prohibitsParkingObstruction (obstructsSpace : Bool) : prohibitsParkingObstructionRule obstructsSpace true = false := by cases obstructsSpace <;> rfl

example : prohibitsParkingObstructionRule true false = true := by decide
example : prohibitsParkingObstructionRule true true = false := by decide
```

</details>

> 第三十六条　在法定节假日、旅游旺季、大型群众性活动等期间，因临时停放机动车，但未影响道路交通通行的，公安机关交通管理部门可以采取提醒、告知、劝导等柔性执法方式督促及时改正，减少对道路通行秩序的影响。

[第 36 条 · 柔性执法适用情形 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 柔性执法适用情形。在所列期间临时停车且未影响道路交通通行，可以采用柔性方式督促改正。 -/
def permitsFlexibleParkingEnforcementRule (temporaryParkingDuringListedPeriod trafficUnaffected : Bool) : Bool :=
  temporaryParkingDuringListedPeriod && trafficUnaffected

theorem permitsFlexibleParkingEnforcement (trafficUnaffected : Bool) : permitsFlexibleParkingEnforcementRule false trafficUnaffected = false := by rfl

example : permitsFlexibleParkingEnforcementRule true true = true := by decide
example : permitsFlexibleParkingEnforcementRule false true = false := by decide
```

</details>

> 第四十二条　本条例中下列用语的含义是：
> （一）停车设施是指供机动车停放的室内或者露天场所以及相关配套设施，包括公共停车设施（场、库）、专用停车设施（场、库）、道路停车泊位、临时停车场及其配套的无障碍设施、充电设施等附属设施。
> （二）公共停车设施是指根据规划独立建设、与公共建筑配套建设或者临时占地建设的供社会公众停放机动车的场所。
> （三）专用停车设施是指主要供本单位、本住宅小区业主停放机动车，或者供专业车辆停放的场所。
> （四）道路停车泊位是指在城市道路上依法施划的供社会公众停放机动车的场所。
> （五）临时停车场是指利用闲置空地或者为举办大型群众性活动临时设置的供机动车临时停放的场所。

[第 42 条 · 道路停车泊位定义 · 查看 Lean 形式化](平凉市机动车停车条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路停车泊位定义。道路停车泊位是城市道路上依法施划的供社会公众停放机动车的场所。 -/
def isRoadParkingSpaceRule (lawfullyMarkedOnCityRoad publicMotorVehicleParking : Bool) : Bool :=
  lawfullyMarkedOnCityRoad && publicMotorVehicleParking

theorem isRoadParkingSpace (publicMotorVehicleParking : Bool) : isRoadParkingSpaceRule false publicMotorVehicleParking = false := by rfl

example : isRoadParkingSpaceRule true true = true := by decide
example : isRoadParkingSpaceRule false true = false := by decide
```

</details>

> 第四十三条　本条例自2025年10月1日起施行。

[第 43 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251001 day

theorem boundary : ¬ started 20250930 ∧ started 20251001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [平凉市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666)

索引公布日 2023-10-30，施行日 2023-12-01。

> 第二十三条　海绵城市设施运营维护责任主体应当建立海绵城市设施维护管理制度和操作规程，按照相关法律法规和规范标准，对海绵城市重要设施和监测设施进行标识、登记、巡查、清理、养护和维修，确保海绵城市设施和监测设施正常运行。

[第 23 条 · 设施运营维护制度 · 查看 Lean 形式化](平凉市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施运营维护制度。设施运营维护责任主体应当建立维护管理制度和操作规程。 -/
def spongeFacilityDocumentationCompliance (responsible hasManagementSystem hasProcedures : Bool) : Bool :=
  !responsible || (hasManagementSystem && hasProcedures)

theorem maintenanceEntityNeedsProcedures (hasProcedures : Bool) :
    spongeFacilityDocumentationCompliance true true hasProcedures = true ↔ hasProcedures = true := by
  cases hasProcedures <;> decide

example : spongeFacilityDocumentationCompliance true true true = true := rfl
example : spongeFacilityDocumentationCompliance true true false = false := rfl
```

</details>

### [平凉市烟花爆竹燃放管理规定](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57)

索引公布日 2018-12-20，施行日 2019-04-01。

> 第一条　为了加强烟花爆竹燃放管理，保障公共安全和人身、财产安全，减少环境污染，根据有关法律、法规，结合本市实际，制定本规定。

[第 1 条 · 立法目的中的公共安全和环保 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的公共安全和环保。本规定兼顾保障公共安全与减少环境污染。 -/
def coversStatedPurposeRule (publicSafety pollutionReduction : Bool) : Bool :=
  publicSafety || pollutionReduction

theorem coversStatedPurpose (pollutionReduction : Bool) : coversStatedPurposeRule true pollutionReduction = true := by rfl

example : coversStatedPurposeRule false true = true := by decide
example : coversStatedPurposeRule false false = false := by decide
```

</details>

> 第二条　本市行政区域内的烟花爆竹燃放及其监督管理适用本规定。

[第 2 条 · 地域和事项适用范围 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项适用范围。本市行政区域内的燃放监督管理适用本规定。 -/
def appliesToSupervisionRule (inCity supervision : Bool) : Bool :=
  inCity && supervision

theorem appliesToSupervision (supervision : Bool) : appliesToSupervisionRule false supervision = false := by rfl

example : appliesToSupervisionRule true true = true := by decide
example : appliesToSupervisionRule false true = false := by decide
```

</details>

> 第三条　烟花爆竹燃放应当坚持移风易俗、安全环保、文明节俭的原则。
> 烟花爆竹燃放管理应当坚持教育引导、以禁为主、严格管控、综合治理的原则。

[第 3 条 · 管理原则中的教育和治理 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则中的教育和治理。管理应坚持教育引导和综合治理。 -/
def meetsManagementPrinciplesRule (education coordinatedGovernance : Bool) : Bool :=
  education && coordinatedGovernance

theorem meetsManagementPrinciples (coordinatedGovernance : Bool) : meetsManagementPrinciplesRule false coordinatedGovernance = false := by rfl

example : meetsManagementPrinciplesRule true true = true := by decide
example : meetsManagementPrinciplesRule false true = false := by decide
```

</details>

> 第七条　机关、团体、企事业单位和社会组织负责本单位烟花爆竹燃放活动的管理工作。
> 社区居民委员会、村民委员会负责组织责任区范围内居民、村民以及单位和服务企业，制定安全文明燃放烟花爆竹公约并组织实施。
> 提供婚庆、殡仪等服务的经营者和物业服务企业，应当向服务对象或者业主告知烟花爆竹燃放规定，及时劝阻或者制止违反规定的行为。

[第 7 条 · 社区居民委员会和村民委员会的公约职责 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区居民委员会和村民委员会的公约职责。责任区内组织制定公约并组织实施。 -/
def completesConventionWorkRule (draftOrganized implementationOrganized : Bool) : Bool :=
  draftOrganized && implementationOrganized

theorem completesConventionWork (implementationOrganized : Bool) : completesConventionWorkRule false implementationOrganized = false := by rfl

example : completesConventionWorkRule true true = true := by decide
example : completesConventionWorkRule false true = false := by decide
```

</details>

> 第八条　本市行政区域内严格控制举办焰火晚会以及其他大型焰火燃放活动。重大节庆活动确需举办的，由主办单位提出申请，公安机关按照分级管理原则审查许可，并向社会公告。

[第 8 条 · 重大节庆大型活动的申请与公告程序 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大节庆大型活动的申请与公告程序。主办单位提出申请，许可程序包含面向社会公告。 -/
def meetsSelectedEventStepsRule (organizerApplied publicAnnouncement : Bool) : Bool :=
  organizerApplied && publicAnnouncement

theorem meetsSelectedEventSteps (publicAnnouncement : Bool) : meetsSelectedEventStepsRule false publicAnnouncement = false := by rfl

example : meetsSelectedEventStepsRule true true = true := by decide
example : meetsSelectedEventStepsRule false true = false := by decide
```

</details>

> 第九条　禁止在下列区域（场所）和时间燃放烟花爆竹：
> （一）文物保护单位；
> （二）党政机关、人民团体、企事业单位办公区；
> （三）幼儿园、学校、科研院所、博物馆、图书馆、体育馆（场）以及其他文体娱乐场所；
> （四）金融机构、医疗机构、敬老院、福利院、公园、商场、广场、集贸市场以及其他人员密集场所；
> （五）汽车站、火车站、公交车站、码头、飞机场、停车场、公路收费站、立交桥、地下通道、过街天桥等区域以及铁路线路安全保护区内；
> （六）加（配）油（气）站等生产、销售、储存易燃易爆物品的场所和输油（气）管线安全保护区内；
> （七）广播电视、通讯线路和输变电设施安全保护区内；
> （八）饮用水水源地保护区、风景名胜区、自然保护区、草原、林地等重点防火区；
> （九）军事设施保护区、企业生产经营场所、物资储存仓库、环境质量监测站（点）及周边；
> （十）普通高等学校招生全国统一考试期间；
> （十一）重污染天气预警期间；
> （十二）法律、法规以及市、县（市、区）人民政府规定的其他禁止区域（场所）和时间。

[第 9 条 · 禁止期间中的两类时间 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止期间中的两类时间。全国普通高校招生统一考试期间和重污染天气预警期间均禁止燃放。 -/
def hasTimeProhibitionRule (entranceExam heavyPollutionAlert : Bool) : Bool :=
  entranceExam || heavyPollutionAlert

theorem hasTimeProhibition (heavyPollutionAlert : Bool) : hasTimeProhibitionRule true heavyPollutionAlert = true := by rfl

example : hasTimeProhibitionRule false true = true := by decide
example : hasTimeProhibitionRule false false = false := by decide
```

</details>

> 第十条　县（市、区）公安机关应当在禁止燃放区域（场所）设置明显的禁止燃放警示标志，由所有权人、使用人或者管理人负责维护管理。

[第 10 条 · 禁止燃放标志的设置与维护 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放标志的设置与维护。县级公安机关设置警示标志，相关权利人或者管理人负责维护。 -/
def completesSignDutiesRule (policeInstalled responsiblePartyMaintained : Bool) : Bool :=
  policeInstalled && responsiblePartyMaintained

theorem completesSignDuties (responsiblePartyMaintained : Bool) : completesSignDutiesRule false responsiblePartyMaintained = false := by rfl

example : completesSignDutiesRule true true = true := by decide
example : completesSignDutiesRule false true = false := by decide
```

</details>

> 第十三条　禁止以下列方式燃放烟花爆竹：
> （一）在建筑物、构筑物内，屋顶、阳台向外投射、抛掷、悬挂燃放；
> （二）向人群、车辆、航空器、建筑物、公共绿地、树木、地下管网、窨井投射、抛掷；
> （三）燃放不符合国家安全标准的烟花爆竹；
> （四）其他危害公共安全、人身安全的燃放方式。

[第 13 条 · 安全标准和公共安全兜底禁止项 · 查看 Lean 形式化](平凉市烟花爆竹燃放管理规定.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全标准和公共安全兜底禁止项。不符合国家安全标准或其他危害公共安全的燃放方式属于禁止范围。 -/
def fallsUnderSafetyProhibitionRule (failsNationalStandard otherPublicSafetyHazard : Bool) : Bool :=
  failsNationalStandard || otherPublicSafetyHazard

theorem fallsUnderSafetyProhibition (otherPublicSafetyHazard : Bool) : fallsUnderSafetyProhibitionRule true otherPublicSafetyHazard = true := by rfl

example : fallsUnderSafetyProhibitionRule false true = true := by decide
example : fallsUnderSafetyProhibitionRule false false = false := by decide
```

</details>

### [平凉市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25)

索引公布日 2023-09-01，施行日 2023-09-01。

> 第三十一条　物业服务人应当按照物业服务合同约定，制定安全事故应急预案，接受相关行政主管部门的监督指导，建立完善安全技术监控设施、设备，做好物业管理区域内的安全防范工作。
> 物业服务人应当对物业管理区域的人行道、消防设施、燃气管道、地下停车场、化粪池、窨井、电梯、楼道等重点部位进行经常性检查，及时处理隐患，发生突发事件时，应当立即启动应急预案进行处置，并向有关主管部门报告。

[第 31 条 · 监督指导与突发事件报告义务 · 查看 Lean 形式化](平凉市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督指导与突发事件报告义务。物业服务人应接受相关行政主管部门的监督指导。物业管理区域发生突发事件时，物业服务人应向有关主管部门报告。 -/
def compliesWithOversightAndReporting
    (acceptsOversightGuidance emergencyOccurred reportsToCompetentAuthority : Bool) : Bool :=
  acceptsOversightGuidance && (!emergencyOccurred || reportsToCompetentAuthority)

theorem compliesWithOversightAndReporting_duringEmergency
    (acceptsOversightGuidance reportsToCompetentAuthority : Bool) :
    compliesWithOversightAndReporting acceptsOversightGuidance true reportsToCompetentAuthority = true ↔
      acceptsOversightGuidance = true ∧ reportsToCompetentAuthority = true := by
  cases acceptsOversightGuidance <;> cases reportsToCompetentAuthority <;>
    simp [compliesWithOversightAndReporting]

example : compliesWithOversightAndReporting true true true = true := by decide
example : compliesWithOversightAndReporting true true false = false := by decide
example : compliesWithOversightAndReporting false false false = false := by decide
example : compliesWithOversightAndReporting true false false = true := by decide
```

</details>

### [平凉市饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244)

索引公布日 2022-04-11，施行日 2022-08-01。

> 第二十四条　县（市、区）人民政府公安机关应当根据饮用水水源地保护工作需要，划定危险化学品运输车辆限制通行的区域，并设置明显标志。
> 未经公安机关批准，运输危险化学品的车辆不得进入危险化学品车辆限制通行的区域。

[第 24 条 · 第一款限制通行区域的行政程序 · 查看 Lean 形式化](平凉市饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款限制通行区域的行政程序。县（市、区）公安机关根据水源地保护需要划定限制通行区域并设置明显标志。 -/
def waterSourceZoneDesignationComplete (designated visibleSign : Bool) : Bool :=
  designated && visibleSign

theorem designatedZoneNeedsVisibleSign (visibleSign : Bool) :
    waterSourceZoneDesignationComplete true visibleSign = true ↔ visibleSign = true := by
  cases visibleSign <;> decide

example : waterSourceZoneDesignationComplete true true = true := rfl
example : waterSourceZoneDesignationComplete true false = false := rfl
```

</details>

> 第二十七条　违反本条例第十五条第二款规定，盗窃、损毁饮用水水源保护区地理界标、警示标志、隔离防护等公共设施的，由市、县（市、区）人民政府公安机关依法予以处罚。

[第 27 条 · 水源保护区公共设施行政处罚 · 查看 Lean 形式化](平凉市饮用水水源地保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水源保护区公共设施行政处罚。违反第十五条第二款且盗窃或损毁所列公共设施的，由市、县（市、区）公安机关依法处罚。 -/
def waterSourceFacilityPenaltyTriggered (violatesArticle15Paragraph2 stoleFacility damagedFacility : Bool) : Bool :=
  violatesArticle15Paragraph2 && (stoleFacility || damagedFacility)

theorem damageTriggersWaterSourcePenalty (stoleFacility : Bool) :
    waterSourceFacilityPenaltyTriggered true stoleFacility true = true := by
  cases stoleFacility <;> rfl

example : waterSourceFacilityPenaltyTriggered true false true = true := rfl
example : waterSourceFacilityPenaltyTriggered true false false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [平凉市养犬管理条例](原文/平凉市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111) | 50 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [2](平凉市养犬管理条例.lean#L11) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 5 条 · 并列行为核对](条文补录2301.lean#L12) · [第 6 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 9 条 · 并列主体的权利行使](条文补录14804.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [12](平凉市养犬管理条例.lean#L25) · [第 13 条 · 逐项分工核对](条文补录4301.lean#L12) · [14](平凉市养犬管理条例.lean#L43) · [第 15 条 · 逐项分工核对](条文补录4301.lean#L28) · [16](平凉市养犬管理条例.lean#L60) · [17](平凉市养犬管理条例.lean#L77) · [18](平凉市养犬管理条例.lean#L90) · [第 19 条 · 日数余量](条文补录001.lean#L14) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 22 条 · 工作日数余量](条文补录001.lean#L27) · [23](平凉市养犬管理条例.lean#L104) · [第 24 条 · 制度运行与推行核对](条文补录14803.lean#L11) · [第 25 条 · 义务](行为规范001.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L42) · [第 28 条 · 日数余量](条文补录001.lean#L58) · [29](平凉市养犬管理条例.lean#L121) · [30](平凉市养犬管理条例.lean#L144) · [第 31 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [32](平凉市养犬管理条例.lean#L165) · [第 33 条 · 立即办理](条文补录1201.lean#L13) · [第 34 条 · 立即办理](条文补录1201.lean#L26) · [第 35 条 · 条件义务](条文补录401.lean#L15) · [第 36 条 · 正向行为及其限定核对](条文补录14805.lean#L12) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 38 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [39](平凉市养犬管理条例.lean#L178) · [40](平凉市养犬管理条例.lean#L191) · [第 41 条 · 日数余量](条文补录001.lean#L71) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L52) · [43](平凉市养犬管理条例.lean#L206) · [44](平凉市养犬管理条例.lean#L220) · [45](平凉市养犬管理条例.lean#L235) · [46](平凉市养犬管理条例.lean#L248) · [第 47 条 · 罚款区间](条文补录001.lean#L85) · [第 48 条 · 罚款区间](条文补录001.lean#L106) · [第 49 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 50 条 · 何时开始施行](条文补录001.lean#L123) |
| [平凉市古树名木保护条例](原文/平凉市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [4](平凉市古树名木保护条例.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [7](平凉市古树名木保护条例.lean#L24) · [第 8 条 · 周期办理](条文补录1201.lean#L39) · [第 9 条 · 支持职责核对](条文补录2801.lean#L26) · [第 10 条 · 主体许可行为](条文补录901.lean#L12) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 并列三项任务](条文补录1101.lean#L13) · [第 13 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 14 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 15 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 16 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 17 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L27) · [第 19 条 · 无偿办理](条文补录1201.lean#L52) · [第 20 条 · 周期办理](条文补录1201.lean#L65) · [21](平凉市古树名木保护条例.lean#L37) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 普遍禁止](条文补录701.lean#L14) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 26 条 · 禁止行为](条文补录001.lean#L136) · [27](平凉市古树名木保护条例.lean#L51) · [28](平凉市古树名木保护条例.lean#L68) · [第 29 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 30 条 · 分句条件义务](条文补录601.lean#L40) · [第 31 条 · 期限余量](数值规则.lean#L24) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 33 条 · 罚款区间](条文补录001.lean#L154) · [第 34 条 · 罚款区间](条文补录001.lean#L168) · [第 35 条 · 罚款区间](条文补录001.lean#L181) · [第 36 条 · 罚款区间](条文补录001.lean#L194) · [第 37 条 · 罚款区间](条文补录001.lean#L211) · [第 38 条 · 罚款区间](条文补录001.lean#L228) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 40 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 42 条 · 何时开始施行](条文补录001.lean#L243) |
| [平凉市地方立法条例](原文/平凉市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 分项义务](条文补录301.lean#L14) · [第 3 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 5 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 按条内指引核对完整前件与适用依据分支](条文补录18501.lean#L11) · [第 8 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 9 条 · 可选行为及其限定核对](条文补录14805.lean#L28) · [第 10 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 13 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 14 条 · 派员职责核对](条文补录2801.lean#L39) · [第 15 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 17 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 18 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 20 条 · 过半数](条文补录101.lean#L13) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 25 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 26 条 · 派员职责核对](条文补录2801.lean#L52) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 28 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 分句条件义务](条文补录601.lean#L53) · [32](平凉市地方立法条例.lean#L13) · [第 33 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 过半数](条文补录101.lean#L26) · [第 36 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 37 条 · 可选办理方式](条文补录3101.lean#L68) · [第 38 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 39 条 · 适用语境与选择办理](条文补录13801.lean#L28) · [第 40 条 · 决定审批主体](条文补录2201.lean#L12) · [第 41 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 42 条 · 过半数](条文补录101.lean#L41) · [第 43 条 · 登记备案要求](条文补录2401.lean#L11) · [第 44 条 · 地方解释的效力层级](条文补录18601.lean#L9) · [第 45 条 · 加强工作](条文补录1701.lean#L25) · [第 46 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 47 条 · 可选组织及规划](条文补录3101.lean#L82) · [第 48 条 · 办理程度核对](条文补录2501.lean#L13) · [第 49 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 50 条 · 条件义务](条文补录401.lean#L41) · [第 51 条 · 条件下的两项义务](条文补录601.lean#L66) · [52](平凉市地方立法条例.lean#L43) · [第 53 条 · 办理管理主体](条文补录2201.lean#L25) · [第 54 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 55 条 · 数量下限](条文补录101.lean#L54) · [第 56 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 57 条 · 阶段义务](条文补录501.lean#L28) · [第 58 条 · 直接负责事项](条文补录801.lean#L26) · [第 59 条 · 加强工作](条文补录1701.lean#L38) · [第 60 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 61 条 · 条件义务](条文补录401.lean#L54) · [62](平凉市地方立法条例.lean#L53) · [第 63 条 · 日数余量](条文补录001.lean#L256) · [第 64 条 · 日数余量](条文补录001.lean#L269) · [第 65 条 · 任一情形](条文补录001.lean#L282) · [第 66 条 · 主体许可行为](条文补录901.lean#L25) · [第 67 条 · 并列义务](条文补录401.lean#L67) · [第 68 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 69 条 · 何时开始施行](条文补录14201.lean#L14) |
| [平凉市扬尘污染防治条例](原文/平凉市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7c9526073db6) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [4](平凉市扬尘污染防治条例.lean#L11) · [第 5 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 9 条 · 直接负责事项](条文补录801.lean#L56) · [第 10 条 · 义务](行为规范001.lean#L19) · [第 11 条 · 义务](行为规范001.lean#L23) · [第 12 条 · 义务](行为规范001.lean#L27) · [第 13 条 · 直接负责事项](条文补录801.lean#L71) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 15 条 · 制定文件](条文补录1601.lean#L38) · [第 16 条 · 直接负责事项](条文补录801.lean#L86) · [第 17 条 · 义务限定核对·行为方式](条文补录10001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L31) · [第 19 条 · 直接负责事项](条文补录801.lean#L101) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 21 条 · 直接负责事项](条文补录801.lean#L116) · [第 22 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 23 条 · 分项义务](条文补录301.lean#L50) · [第 24 条 · 分句条件义务](条文补录601.lean#L79) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L35) · [第 27 条 · 义务](行为规范001.lean#L39) · [第 28 条 · 义务](行为规范001.lean#L43) · [第 29 条 · 罚款上限](条文补录101.lean#L65) · [第 30 条 · 罚款区间](条文补录001.lean#L299) · [第 31 条 · 罚款区间](条文补录001.lean#L312) · [第 32 条 · 罚款区间](条文补录001.lean#L327) · [第 33 条 · 罚款区间](数值规则.lean#L38) · [第 34 条 · 罚款区间](条文补录001.lean#L340) · [第 35 条 · 罚款区间](条文补录001.lean#L353) · [第 36 条 · 罚款区间](条文补录001.lean#L366) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 38 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 39 条 · 何时开始施行](条文补录14201.lean#L31) |
| [平凉市文明行为促进条例](原文/平凉市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42) | 29 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L69) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [5](平凉市文明行为促进条例.lean#L11) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [8](平凉市文明行为促进条例.lean#L25) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L12) · [10](平凉市文明行为促进条例.lean#L48) · [11](平凉市文明行为促进条例.lean#L70) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [13](平凉市文明行为促进条例.lean#L94) · [第 14 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [15](平凉市文明行为促进条例.lean#L115) · [第 16 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [18](平凉市文明行为促进条例.lean#L135) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 24 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 27 条 · 办理程度核对](条文补录2501.lean#L26) · [第 28 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 29 条 · 何时开始施行](条文补录001.lean#L379) |
| [平凉市机动车停车条例](原文/平凉市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](平凉市机动车停车条例.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 并列两项任务](条文补录1101.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 9 条 · 条件禁止](条文补录401.lean#L80) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 条件义务](条文补录401.lean#L93) · [第 12 条 · 义务](行为规范001.lean#L50) · [第 13 条 · 指定事件之后的办理记录](条文补录14802.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L54) · [第 15 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 16 条 · 鼓励事项](条文补录1501.lean#L40) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 加强工作](条文补录1701.lean#L51) · [第 19 条 · 制定文件](条文补录1601.lean#L64) · [第 20 条 · 主体许可行为](条文补录901.lean#L38) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 22 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 23 条 · 日数余量](条文补录001.lean#L392) · [第 24 条 · 分项义务](条文补录301.lean#L85) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L83) · [26](平凉市机动车停车条例.lean#L26) · [第 27 条 · 报批后两项程序核对](条文补录4501.lean#L12) · [第 28 条 · 列举情形之一](条文补录301.lean#L108) · [第 29 条 · 可选行为及其限定核对](条文补录7601.lean#L44) · [第 30 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [32](平凉市机动车停车条例.lean#L48) · [第 33 条 · 义务](行为规范001.lean#L58) · [第 34 条 · 直接禁止行为](条文补录14806.lean#L13) · [35](平凉市机动车停车条例.lean#L68) · [36](平凉市机动车停车条例.lean#L81) · [第 37 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 39 条 · 罚款区间](条文补录001.lean#L405) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 41 条 · 处罚转致核对](条文补录3301.lean#L12) · [42](平凉市机动车停车条例.lean#L94) · [43](施行日期.lean#L1) |
| [平凉市海绵城市建设管理条例](原文/平凉市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L29) · [第 7 条 · 并列三项任务](条文补录1101.lean#L39) · [第 8 条 · 会同办理](条文补录1201.lean#L78) · [第 9 条 · 阶段义务](条文补录501.lean#L41) · [第 10 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 11 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 14 条 · 明确事项核对](条文补录3001.lean#L25) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 16 条 · 并列义务](条文补录401.lean#L106) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 18 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 19 条 · 义务](行为规范001.lean#L65) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 21 条 · 条件禁止](条文补录401.lean#L119) · [第 22 条 · 明确事项核对](条文补录3001.lean#L38) · [23](平凉市海绵城市建设管理条例.lean#L11) · [第 24 条 · 禁止](行为规范001.lean#L69) · [第 25 条 · 层级职责核对](条文补录4701.lean#L28) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 27 条 · 并列四项任务](条文补录1101.lean#L52) · [第 28 条 · 层级履行核对](条文补录4701.lean#L43) · [第 29 条 · 罚款区间](条文补录001.lean#L418) · [第 30 条 · 罚款区间](数值规则.lean#L51) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 33 条 · 何时开始施行](条文补录001.lean#L431) |
| [平凉市烟花爆竹燃放管理规定](原文/平凉市烟花爆竹燃放管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd0168598177d50e57) | 17 | [1](平凉市烟花爆竹燃放管理规定.lean#L11) · [2](平凉市烟花爆竹燃放管理规定.lean#L24) · [3](平凉市烟花爆竹燃放管理规定.lean#L37) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 并列义务](条文补录401.lean#L132) · [7](平凉市烟花爆竹燃放管理规定.lean#L51) · [8](平凉市烟花爆竹燃放管理规定.lean#L66) · [9](平凉市烟花爆竹燃放管理规定.lean#L79) · [10](平凉市烟花爆竹燃放管理规定.lean#L104) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 12 条 · 适用语境与履行义务](条文补录14807.lean#L11) · [13](平凉市烟花爆竹燃放管理规定.lean#L117) · [第 14 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 罚款区间](数值规则.lean#L64) · [第 16 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 17 条 · 何时开始施行](条文补录001.lean#L444) |
| [平凉市物业管理条例](原文/平凉市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L129) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 加强工作](条文补录1701.lean#L64) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 8 条 · 适用语境与禁止行为](条文补录14601.lean#L11) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 10 条 · 办理管理主体](条文补录2201.lean#L38) · [第 11 条 · 数量下限](条文补录101.lean#L76) · [第 12 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 13 条 · 可选行为记录](条文补录9901.lean#L12) · [第 14 条 · 比例下限](条文补录101.lean#L88) · [第 15 条 · 期限余量](数值规则.lean#L84) · [第 16 条 · 列举情形之一](条文补录301.lean#L145) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 18 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 20 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 21 条 · 分项义务](条文补录301.lean#L165) · [第 22 条 · 禁止行为](条文补录001.lean#L457) · [第 23 条 · 所据情况和办理记录](条文补录10901.lean#L46) · [第 24 条 · 义务](行为规范001.lean#L76) · [第 25 条 · 义务限定核对·实施方](条文补录10001.lean#L33) · [第 26 条 · 义务与禁止](条文补录601.lean#L118) · [第 27 条 · 另有约定例外核对](条文补录8001.lean#L56) · [第 28 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 29 条 · 分项禁止](条文补录301.lean#L190) · [第 30 条 · 义务](行为规范001.lean#L80) · [31](平凉市物业管理条例.lean#L11) · [第 32 条 · 条件义务](条文补录401.lean#L145) · [第 33 条 · 条件义务](条文补录401.lean#L158) · [第 34 条 · 义务](行为规范001.lean#L84) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 36 条 · 罚款上限](条文补录101.lean#L111) · [第 37 条 · 罚款区间](条文补录001.lean#L481) · [第 38 条 · 罚款区间](条文补录001.lean#L494) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 40 条 · 另有规定援引核对](条文补录8001.lean#L71) · [第 41 条 · 何时开始施行](条文补录14201.lean#L45) |
| [平凉市饮用水水源地保护条例](原文/平凉市饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181806420f301806a06e4a12244) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L219) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L12) · [第 5 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 并列公开核对](条文补录2301.lean#L54) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 制定编制主体](条文补录2201.lean#L51) · [第 12 条 · 前件合读与禁止行为](条文补录15301.lean#L47) · [第 13 条 · 义务](行为规范001.lean#L91) · [第 14 条 · 组织活动](条文补录1701.lean#L77) · [第 15 条 · 并列义务](条文补录401.lean#L171) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 前件合读与禁止行为](条文补录15301.lean#L65) · [第 18 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 19 条 · 明列经办方与办理记录](条文补录14801.lean#L12) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 21 条 · 组织活动](条文补录1701.lean#L90) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 23 条 · 如实提供](条文补录1201.lean#L91) · [24](平凉市饮用水水源地保护条例.lean#L11) · [第 25 条 · 层级履行核对](条文补录4701.lean#L58) · [第 26 条 · 罚款区间](条文补录001.lean#L508) · [27](平凉市饮用水水源地保护条例.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L521) · [第 29 条 · 罚款区间](数值规则.lean#L97) · [第 30 条 · 罚款区间](条文补录001.lean#L534) · [第 31 条 · 罚款区间](条文补录001.lean#L547) · [第 32 条 · 倍数罚款](条文补录101.lean#L122) · [第 33 条 · 罚款区间](条文补录001.lean#L560) · [第 34 条 · 罚款区间](条文补录001.lean#L574) · [第 35 条 · 罚款区间](条文补录001.lean#L587) · [第 36 条 · 罚款区间](条文补录001.lean#L603) · [第 37 条 · 另有规定援引核对](条文补录8001.lean#L86) · [第 38 条 · 何时开始施行](条文补录001.lean#L616) |

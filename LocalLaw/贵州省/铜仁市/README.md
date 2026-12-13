# 铜仁市地方性法规

[返回贵州省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 14 件**　共归档 14 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 508 / 508 个可计条号，其中 494 条涉及具体规则，另有 14 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [铜仁古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d)

索引公布日 2021-11-29，施行日 2022-01-10。

> 第三条　铜仁古城保护坚持政府主导、统一管理、分类保护、合理利用、多方参与的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](铜仁古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。将五项原则分别核对 -/
def observesPrinciples (governmentLed unified classified reasonable participatory : Bool) : Bool :=
  governmentLed && unified && classified && reasonable && participatory

theorem withoutClassifiedProtection (g u r p : Bool) :
    observesPrinciples g u false r p = false := by
  cases g <;> cases u <;> rfl

example : observesPrinciples true true true true true = true := rfl
example : observesPrinciples true true true true false = false := rfl
```

</details>

> 第五条　市人民政府设立的铜仁古城保护管理机构（以下统称古城保护机构），负责古城保护管理的日常工作，履行下列职责：\
> （一）宣传实施古城保护有关法律、法规和本条例；\
> （二）组织编制古城保护名录、建立档案、设置保护标识、明确保护责任单位；
> （三）负责古城公共基础设施和有关建设、修缮、经营活动的监督管理工作；
> （四）会同碧江区人民政府、古城所在地街道办事处和相关部门建立古城保护共管共建机制；
> （五）与古城保护管理有关的其他工作。

[第 5 条 · 保护名录相关职责 · 查看 Lean 形式化](铜仁古城保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护名录相关职责。核对编制名录、建档、设置标识和明确保护责任单位 -/
def listDutiesComplete (listed archived marked assigned : Bool) : Bool :=
  listed && archived && marked && assigned

theorem missingProtectionSigns (l a s : Bool) :
    listDutiesComplete l a false s = false := by
  cases l <;> cases a <;> rfl

example : listDutiesComplete true true true true = true := rfl
example : listDutiesComplete true true true false = false := rfl
```

</details>

### [铜仁市中心城区山体保护条例](https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392)

索引公布日 2022-12-02，施行日 2023-02-01。

> 第三十二条　本条例一级保护山体中太乙峰包括天乙峰、笔架冲；架梁山包括人杰坡、三丘田等山丘。
> 本条例二级保护山体中烂泥垄包括白岩壁；长岭坡包括沙董、金盆山、冲天鼓；坞泥坳包括鸡鸣垌至登头湾等山丘。

[第 32 条 · 保护山体所列范围 · 查看 Lean 形式化](铜仁市中心城区山体保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护山体所列范围。列举五处保护山体、对应保护级别及明列的组成或区间，不封闭“等山丘”的范围 -/
inductive ProtectedMountain where
  | taiyiPeak
  | jialiang
  | lannilong
  | changlingpo
  | wuniAo

inductive ProtectionLevel where
  | first
  | second
  deriving DecidableEq

inductive ListedArea where
  | tianyiPeak
  | bijiachong
  | renjiepo
  | sanqiutian
  | baiyanbi
  | shadong
  | jinpenshan
  | chongtiangu
  | jimingdongToDengtouwan
  deriving DecidableEq

def protectionLevel : ProtectedMountain → ProtectionLevel
  | .taiyiPeak | .jialiang => .first
  | .lannilong | .changlingpo | .wuniAo => .second

def expresslyListedAreas : ProtectedMountain → List ListedArea
  | .taiyiPeak => [.tianyiPeak, .bijiachong]
  | .jialiang => [.renjiepo, .sanqiutian]
  | .lannilong => [.baiyanbi]
  | .changlingpo => [.shadong, .jinpenshan, .chongtiangu]
  | .wuniAo => [.jimingdongToDengtouwan]

theorem listedHillsFollowTheirProtectionLevel :
    ListedArea.bijiachong ∈ expresslyListedAreas .taiyiPeak ∧
    protectionLevel .taiyiPeak = .first ∧
    ListedArea.jinpenshan ∈ expresslyListedAreas .changlingpo ∧
    protectionLevel .changlingpo = .second := by
  unfold expresslyListedAreas protectionLevel
  decide

example : ListedArea.jimingdongToDengtouwan ∈ expresslyListedAreas .wuniAo := by
  unfold expresslyListedAreas
  decide

example : ListedArea.baiyanbi ∉ expresslyListedAreas .changlingpo := by
  unfold expresslyListedAreas
  decide
```

</details>

### [铜仁市中心城区燃放烟花爆竹管理条例](https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d)

索引公布日 2019-12-04，施行日 2020-01-10。

> 第一条　为了加强中心城区燃放烟花爆竹管理，防治环境污染，保障公共安全和人身、财产安全，根据有关法律、法规的规定，结合实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明中心城区燃放管理、环境污染防治、公共安全、人身安全和财产安全 -/
inductive PollutionPreventionIsPurposeItem where
  | strengthenUrbanDischargeManagement | preventEnvironmentalPollution | protectPublicSafety | protectPersonalSafety | protectProperty | expandSales
  deriving DecidableEq

def pollutionPreventionIsPurposeListed (item : PollutionPreventionIsPurposeItem) : Prop :=
  item ∈ ([.strengthenUrbanDischargeManagement, .preventEnvironmentalPollution, .protectPublicSafety, .protectPersonalSafety, .protectProperty] : List PollutionPreventionIsPurposeItem)

theorem pollutionPreventionIsPurpose : pollutionPreventionIsPurposeListed .preventEnvironmentalPollution ∧ ¬ pollutionPreventionIsPurposeListed .expandSales := by
  unfold pollutionPreventionIsPurposeListed
  decide

example : pollutionPreventionIsPurposeListed .preventEnvironmentalPollution := by unfold pollutionPreventionIsPurposeListed; decide
example : ¬ pollutionPreventionIsPurposeListed .expandSales := by unfold pollutionPreventionIsPurposeListed; decide
```

</details>

> 第三条　中心城区燃放烟花爆竹管理应当坚持综合治理、属地管理、禁限结合、安全环保的原则。

[第 3 条 · 管理原则 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则。并列规定综合治理、属地管理、禁限结合和安全环保 -/
inductive TerritorialManagementIsPrincipleItem where
  | comprehensiveGovernance | territorialManagement | combineProhibitionsAndRestrictions | safetyAndEnvironmentalProtection | salesGrowth
  deriving DecidableEq

def territorialManagementIsPrincipleListed (item : TerritorialManagementIsPrincipleItem) : Prop :=
  item ∈ ([.comprehensiveGovernance, .territorialManagement, .combineProhibitionsAndRestrictions, .safetyAndEnvironmentalProtection] : List TerritorialManagementIsPrincipleItem)

theorem territorialManagementIsPrinciple : territorialManagementIsPrincipleListed .territorialManagement ∧ ¬ territorialManagementIsPrincipleListed .salesGrowth := by
  unfold territorialManagementIsPrincipleListed
  decide

example : territorialManagementIsPrincipleListed .territorialManagement := by unfold territorialManagementIsPrincipleListed; decide
example : ¬ territorialManagementIsPrincipleListed .salesGrowth := by unfold territorialManagementIsPrincipleListed; decide
```

</details>

> 第四条　中心城区的下列场所禁止燃放烟花爆竹:
> （一）国家机关、科研机构、重要军事设施保护区等；
> （二）文物保护单位；
> （三）易燃易爆物品生产、储存和销售场所；
> （四）学校、医疗机构、养老机构、商贸集市、旅游景区、娱乐场所等人员密集场所；
> （五）机场、车站、码头、隧道等交通设施以及铁路线路安全保护区；
> （六）停车场、地下通道、人防设施、人行天桥、城市桥梁、地下管网等市政设施；
> （七）燃油、燃气、输变电等能源供应设施安全保护区；
> （八）法律、法规规定的其他场所。

[第 4 条 · 禁止场所 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止场所。中心城区中第四条所列或法律法规规定的其他场所实行禁放 -/
def dischargeProhibitedAtSite (centralUrbanArea listedSite otherStatutorySite : Bool) : Bool :=
  centralUrbanArea && (listedSite || otherStatutorySite)

theorem otherStatutorySiteIsProhibited (listed : Bool) : dischargeProhibitedAtSite true listed true = true := by cases listed <;> rfl

example : dischargeProhibitedAtSite true false true = true := by decide
example : dischargeProhibitedAtSite true false false = false := by decide
```

</details>

> 第五条　在中心城区内，除本条例第四条规定禁止燃放烟花爆竹的场所外，下列区域限制燃放烟花爆竹：
> （一）碧江区：市中街道；环北街道清水社区、两板桥社区、板桥社区、北门社区、北关社区、响塘龙社区、桂花塘社区、桐梓巷社区；灯塔街道灯塔社区、龙田社区、滨江社区、矮屯社区、白岩溪社区、打角冲社区、正光社区；锦江街道梵净山社区、铜江社区、熊家屯社区；滑石乡三寨村、芭蕉村;河西街道双江社区，文笔峰社区，大江坪社区，广场社区，花果山社区，凉水井社区，新华社区湾头组、凉水井组、杨家湾组、大土湾组、桐木坪组、长岩坡组、韩新区组、浅滩组、枫木坪一组和二组、坝地岗一组和二组、韩家坪一组和二组；川硐街道坞坭社区，川硐社区大坳组、木秀坪组、格落坡组、姚家庄组、新寨组、洋麻塘组、龙凤场组、街上组、云盘组、广场组、堰边组、坝关组、蛤蟆口组及凉湾村；
> （二）万山区：仁山街道仁山社区、唐家寨社区、贵苑社区、木杉河社区；谢桥街道谢桥社区、冲广坪社区、城南驿社区；丹都街道河坪社区、楚溪社区、旺家社区、龙生社区、龙都社区、丹苑社区;
> （三）铜仁高新区：工业园区。
> 除前款确定的区域外，市人民政府可以根据实际，确定并公布限制燃放烟花爆竹的区域。

[第 5 条 · 限放区域及增列 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限放区域及增列。中心城区禁放场所排除适用限放规则，区域由条文直接列明或由市政府另行确定并公布 -/
def restrictedZone (inCenter prohibited listed cityDesignated cityPublished : Bool) : Bool :=
  inCenter && !prohibited && (listed || (cityDesignated && cityPublished))

theorem prohibitedSiteExcludedFromRestrictedZone (listed designated published : Bool) : restrictedZone true true listed designated published = false := by rfl

example : restrictedZone true false false true true = true := by decide
example : restrictedZone true false false true false = false := by decide
```

</details>

> 第六条　在中心城区限制燃放烟花爆竹区域内，允许燃放烟花爆竹的时间为农历除夕12时至正月初一24时、正月十五12时至次日凌晨1时；除上述时间外，其他时间禁止燃放烟花爆竹。

[第 6 条 · 限制区域内的允许时段 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限制区域内的允许时段。区分农历除夕、正月初一、正月十五及其翌日，按每日本地分钟检验条文所列时段 -/
inductive FestivalDay where
  | eve | first | fifteenth | sixteenth | other

def permittedMinute (day : FestivalDay) (minute : Nat) : Prop :=
  minute < 1440 ∧
    match day with
    | .eve | .fifteenth => 720 ≤ minute
    | .first => True
    | .sixteenth => minute < 60
    | .other => False

theorem eveNoonStartsWindow :
    permittedMinute .eve 720 ∧ ¬ permittedMinute .eve 719 := by
  unfold permittedMinute
  decide

example : permittedMinute .first 1439 := by unfold permittedMinute; decide
example : ¬ permittedMinute .sixteenth 60 := by unfold permittedMinute; decide
```

</details>

> 第九条　广播、电视、报刊、网络媒体等应当做好燃放烟花爆竹管理的公益宣传，引导公众自觉遵守燃放烟花爆竹管理的有关规定。

[第 9 条 · 公益宣传职责 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公益宣传职责。媒体公益宣传与引导公众自觉守规 -/
inductive ComplianceGuidanceIsMediaDutyItem where
  | publicInterestPromotion | encouragePublicCompliance | issuePermits
  deriving DecidableEq

def complianceGuidanceIsMediaDutyListed (item : ComplianceGuidanceIsMediaDutyItem) : Prop :=
  item ∈ ([.publicInterestPromotion, .encouragePublicCompliance] : List ComplianceGuidanceIsMediaDutyItem)

theorem complianceGuidanceIsMediaDuty : complianceGuidanceIsMediaDutyListed .encouragePublicCompliance ∧ ¬ complianceGuidanceIsMediaDutyListed .issuePermits := by
  unfold complianceGuidanceIsMediaDutyListed
  decide

example : complianceGuidanceIsMediaDutyListed .encouragePublicCompliance := by unfold complianceGuidanceIsMediaDutyListed; decide
example : ¬ complianceGuidanceIsMediaDutyListed .issuePermits := by unfold complianceGuidanceIsMediaDutyListed; decide
```

</details>

> 第十四条　物业服务企业、酒店、宾馆等经营管理者，应当向服务对象告知燃放烟花爆竹管理的有关规定，对经营管理范围内的违法燃放行为予以劝阻；经劝阻无效的，及时向公安机关报告。

[第 14 条 · 经营管理者报告 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经营管理者报告。经营管理范围内违法燃放经劝阻无效，应及时向公安机关报告 -/
def reportToPublicSecurityRequired (inManagedArea illegalDischarge discouragementFailed : Bool) : Bool :=
  inManagedArea && illegalDischarge && discouragementFailed

theorem successfulDiscouragementDoesNotTriggerReport (inArea illegal : Bool) : reportToPublicSecurityRequired inArea illegal false = false := by cases inArea <;> cases illegal <;> rfl

example : reportToPublicSecurityRequired true true true = true := by decide
example : reportToPublicSecurityRequired true true false = false := by decide
```

</details>

> 第十五条　重大公共节庆活动需要举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照规定向公安机关申请，依法取得燃放许可后，在指定的时间和地点燃放。

[第 15 条 · 重大公共节庆燃放许可 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大公共节庆燃放许可。主办单位须向公安机关申请，依法取得许可后在指定时间、地点燃放 -/
def festivalDischargeRequirementsMet (appliedToPublicSecurity lawfullyLicensed designatedTime designatedVenue : Bool) : Bool :=
  appliedToPublicSecurity && lawfullyLicensed && designatedTime && designatedVenue

theorem specifiedVenueRemainsRequired : festivalDischargeRequirementsMet true true true false = false := by rfl

example : festivalDischargeRequirementsMet true true true true = true := by decide
example : festivalDischargeRequirementsMet true true false true = false := by decide
```

</details>

> 第十七条　烟花爆竹销售者应当在销售场所的醒目位置张贴烟花爆竹管理的有关规定，并遵照执行。
> 确因公共安全管理需要，对烟花爆竹购买者实行实名登记的，销售者应当如实记录销售信息；购买者不能提供相关身份信息的，销售者不得售予。

[第 17 条 · 实名登记情形下的拒售 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L156)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 实名登记情形下的拒售。公共安全管理确需实名登记而购买者不能提供相关身份信息的，销售者不得售予 -/
def saleBarredForMissingIdentification (realNameRegistrationRequired identificationSupplied : Bool) : Bool :=
  realNameRegistrationRequired && !identificationSupplied

theorem identificationAvoidsThisSalesBan (required : Bool) : saleBarredForMissingIdentification required true = false := by cases required <;> rfl

example : saleBarredForMissingIdentification true false = true := by decide
example : saleBarredForMissingIdentification false false = false := by decide
```

</details>

> 第二十四条　国家机关及公职人员违反本条例规定，在烟花爆竹管理工作中不履行职责或者不正确履行职责，造成不良影响，情节较轻的，责令改正，并给予通报批评；情节较重或者滥用职权、玩忽职守、徇私舞弊尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 24 条 · 较轻失职的责任 · 查看 Lean 形式化](铜仁市中心城区燃放烟花爆竹管理条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 较轻失职的责任。在管理工作中不履行或不正确履职，造成不良影响且情节较轻的，责令改正并通报批评 -/
def correctionAndCriticismRequired (failedOrImproperPerformance adverseEffect relativelyMinor : Bool) : Bool :=
  failedOrImproperPerformance && adverseEffect && relativelyMinor

theorem adverseEffectRequiredForMinorBreachResponse (failure minor : Bool) : correctionAndCriticismRequired failure false minor = false := by cases failure <;> rfl

example : correctionAndCriticismRequired true true true = true := by decide
example : correctionAndCriticismRequired true false true = false := by decide
```

</details>

### [铜仁市传统村落保护发展条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第三条　传统村落保护发展坚持保护为先、利用为基、传承为本，科学规划、突出特色、兼顾发展，政府主导、村民自治、社会参与的原则，体现铸牢中华民族共同体意识的要求。

[第 3 条 · 治理参与原则 · 查看 Lean 形式化](铜仁市传统村落保护发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治理参与原则。核对政府主导、村民自治和社会参与 -/
def observesGovernancePrinciples (governmentLed autonomous participatory : Bool) : Bool :=
  governmentLed && autonomous && participatory

theorem withoutVillagerAutonomy (g p : Bool) :
    observesGovernancePrinciples g false p = false := by
  cases g <;> rfl

example : observesGovernancePrinciples true true true = true := rfl
example : observesGovernancePrinciples true true false = false := rfl
```

</details>

### [铜仁市住宅物业管理条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe)

索引公布日 2024-08-01，施行日 2024-08-02。

> 第十七条　具备条件的住宅小区，业主可以约定业主委员会工作费用和业主委员会成员工作补贴，其经费从公共收益中列支或者由全体业主分摊，具体由管理规约明确。

[第 17 条 · 业主委员会工作费用与成员补贴 · 查看 Lean 形式化](铜仁市住宅物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 业主委员会工作费用与成员补贴。具备条件的小区可由业主约定费用或补贴，从公共收益列支或由全体业主分摊，并由管理规约明确 -/
inductive FundingSource where
  | publicProceeds
  | allOwnersShare
  | other
  deriving DecidableEq

def permittedArrangement (eligible agreed specifiedInRules : Prop)
    (source : FundingSource) : Prop :=
  eligible ∧ agreed ∧ specifiedInRules ∧
    (source = .publicProceeds ∨ source = .allOwnersShare)

theorem approvedFundingUsesAuthorizedSource (eligible agreed specifiedInRules : Prop)
    (source : FundingSource)
    (h : permittedArrangement eligible agreed specifiedInRules source) :
    source = .publicProceeds ∨ source = .allOwnersShare :=
  h.2.2.2

example : permittedArrangement True True True .publicProceeds := by
  unfold permittedArrangement
  decide

example : permittedArrangement True True True .allOwnersShare := by
  unfold permittedArrangement
  decide

example : ¬ permittedArrangement True True False .publicProceeds := by
  unfold permittedArrangement
  decide

example : ¬ permittedArrangement True True True .other := by
  unfold permittedArrangement
  decide
```

</details>

### [铜仁市农村饮用水管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373)

索引公布日 2026-07-31，施行日 2026-08-15。

> 第九条　农村饮用水水源地保护范围的划定，由乡级人民政府按照本条例第八条规定提出方案，征求相关村民委员会意见，经县级人民政府水行政主管部门会同卫生健康、生态环境主管部门审核后，报县级人民政府批准，并予以公告。
> 农村饮用水水源地保护范围因公共利益、水质水量发生变化等情形确需调整的，应当按照前款规定的程序重新报请批准。

[第 9 条 · 划定或调整保护范围的程序 · 查看 Lean 形式化](铜仁市农村饮用水管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 划定或调整保护范围的程序。程序依次包括乡级提出方案、征求相关村委会意见、县级相关部门联合审核、县政府批准及公告 -/
inductive DelimitationStep where
  | townshipProposal | villageConsultation | countyJointReview | countyApproval | notice
  deriving DecidableEq

def followsDelimitationProcedure (steps : List DelimitationStep) : Prop :=
  steps = [.townshipProposal, .villageConsultation, .countyJointReview, .countyApproval, .notice]

theorem approvalAndNoticeInsufficient :
    ¬ followsDelimitationProcedure [.countyApproval, .notice] := by
  unfold followsDelimitationProcedure
  decide

example : followsDelimitationProcedure
    [.townshipProposal, .villageConsultation, .countyJointReview, .countyApproval, .notice] := rfl
example : ¬ followsDelimitationProcedure
    [.townshipProposal, .villageConsultation, .countyJointReview, .notice, .countyApproval] := by
  unfold followsDelimitationProcedure
  decide
```

</details>

> 第二十三条　农村饮用水工程维护资金的来源主要为水费提留、工程经营权收益、社会捐赠、专项补贴以及其他资金。

[第 23 条 · 主要列举的维护资金来源 · 查看 Lean 形式化](铜仁市农村饮用水管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主要列举的维护资金来源。识别单独列明的四类资金来源，其他资金另列 -/
inductive MaintenanceSource where
  | reservedWaterFees | operatingRightsRevenue | socialDonations | earmarkedSubsidies | other
  deriving DecidableEq

def specificallyListedSource (source : MaintenanceSource) : Bool :=
  [MaintenanceSource.reservedWaterFees, .operatingRightsRevenue, .socialDonations,
    .earmarkedSubsidies].contains source

theorem earmarkedSubsidiesListed : specificallyListedSource .earmarkedSubsidies = true := rfl

example : specificallyListedSource .socialDonations = true := rfl
example : specificallyListedSource .other = false := rfl
```

</details>

### [铜仁市地方立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa)

按索引 2025-04-01 公布版本，2025-05-01 施行。

> 第九条　常务委员会法制工作委员会（以下简称法工委）根据市人民代表大会有关专门委员会（以下简称有关专门委员会）和有关方面的立法建议，统一研究、协调论证，提出立法规划和年度立法计划草案，征求有关专门委员会意见后，提请常务委员会主任会议（以下简称主任会议）决定并向社会公布。

[第 9 条 · 立法规划与年度计划形成 · 查看 Lean 形式化](铜仁市地方立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法规划与年度计划形成。法工委依建议统一研究协调论证并提出两类草案，征求专委会意见后提请主任会议决定并向社会公布。 -/
def legislativePlanningProcedure (basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced : Bool) : Bool :=
  basedOnLegislativeProposals && legalCommitteeStudiesAndCoordinates && draftsLegislativeProgram && draftsAnnualPlan && consultsSpecialCommitteesBeforeSubmission && submittedToChairsMeeting && chairsMeetingDecides && publiclyAnnounced

theorem legislativePlanningProcedureIff (basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced : Bool) :
    legislativePlanningProcedure basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced = true ↔ basedOnLegislativeProposals = true ∧ legalCommitteeStudiesAndCoordinates = true ∧ draftsLegislativeProgram = true ∧ draftsAnnualPlan = true ∧ consultsSpecialCommitteesBeforeSubmission = true ∧ submittedToChairsMeeting = true ∧ chairsMeetingDecides = true ∧ publiclyAnnounced = true := by
  simp [legislativePlanningProcedure, Bool.and_eq_true, and_assoc]

example : legislativePlanningProcedure true true true true true true true true = true := by decide
example : legislativePlanningProcedure false true true true true true true true = false := by decide
example : legislativePlanningProcedure true false true true true true true true = false := by decide
example : legislativePlanningProcedure true true false true true true true true = false := by decide
example : legislativePlanningProcedure true true true false true true true true = false := by decide
example : legislativePlanningProcedure true true true true false true true true = false := by decide
example : legislativePlanningProcedure true true true true true false true true = false := by decide
example : legislativePlanningProcedure true true true true true true false true = false := by decide
example : legislativePlanningProcedure true true true true true true true false = false := by decide
```

</details>

> 第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。

[第 37 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](铜仁市地方立法条例.lean#L13)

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

### [铜仁市梵净山保护条例](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635)

索引公布日 2018-10-12，施行日 2019-01-01。

> 第一条　为了加强梵净山生态环境、自然资源和生物多样性保护，规范资源利用，促进生态文明建设，根据有关法律、法规的规定，结合实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](铜仁市梵净山保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。列明生态环境、自然资源及生物多样性保护，规范资源利用并促进生态文明建设 -/
inductive RegulatedResourceUseIsPurposeItem where
  | protectEcologicalEnvironment | protectNaturalResources | protectBiodiversity | regulateResourceUse | promoteEcologicalCivilization | generalTourismSubsidy
  deriving DecidableEq

def regulatedResourceUseIsPurposeListed (item : RegulatedResourceUseIsPurposeItem) : Prop :=
  item ∈ ([.protectEcologicalEnvironment, .protectNaturalResources, .protectBiodiversity, .regulateResourceUse, .promoteEcologicalCivilization] : List RegulatedResourceUseIsPurposeItem)

theorem regulatedResourceUseIsPurpose : regulatedResourceUseIsPurposeListed .regulateResourceUse ∧ ¬ regulatedResourceUseIsPurposeListed .generalTourismSubsidy := by
  unfold regulatedResourceUseIsPurposeListed
  decide

example : regulatedResourceUseIsPurposeListed .regulateResourceUse := by unfold regulatedResourceUseIsPurposeListed; decide
example : ¬ regulatedResourceUseIsPurposeListed .generalTourismSubsidy := by unfold regulatedResourceUseIsPurposeListed; decide
```

</details>

> 第四条　梵净山实行分区保护管理，划分为一级保护区、二级保护区、三级保护区。
> 一级保护区是指梵净山国家级自然保护区的核心区和缓冲区、印江洋溪省级自然保护区茶元片区的核心区和缓冲区。
> 二级保护区是指梵净山国家级自然保护区的实验区、印江洋溪省级自然保护区茶元片区的实验区、梵净山---太平河省级风景名胜区凯文村至太平社区沿河一带、印江木黄省级风景名胜区金星村片区。
> 三级保护区是指除一、二级保护区以外的区域。

[第 4 条 · 分区管理 · 查看 Lean 形式化](铜仁市梵净山保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分区管理。按原文列明的核心、缓冲、实验及两个指定风景区片区划为一级或二级，余处三级 -/
inductive ProtectionArea where
  | fanjingCore | fanjingBuffer | fanjingExperiment
  | chayuanCore | chayuanBuffer | chayuanExperiment
  | taipingRiverCorridor | jinxingSection | remainingArea

def protectionLevel : ProtectionArea → Nat
  | .fanjingCore | .fanjingBuffer | .chayuanCore | .chayuanBuffer => 1
  | .fanjingExperiment | .chayuanExperiment | .taipingRiverCorridor | .jinxingSection => 2
  | .remainingArea => 3

theorem bothBufferAreasAreLevelOne :
    protectionLevel .fanjingBuffer = 1 ∧ protectionLevel .chayuanBuffer = 1 := by
  decide

example : protectionLevel .jinxingSection = 2 := by decide
example : protectionLevel .remainingArea ≠ 2 := by decide
```

</details>

### [铜仁市电动摩托车管理条例](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c)

索引公布日 2021-03-31，施行日 2021-07-01。

> 第八条　电动摩托车应当经公安机关交通管理部门登记后，方可上道路行驶。

[第 8 条 · 上道路行驶的登记前提 · 查看 Lean 形式化](铜仁市电动摩托车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 上道路行驶的登记前提。以公安机关交通管理部门完成登记为上道路行驶的必要条件 -/
def violatesRegistrationCondition (onRoad registeredByTrafficAuthority : Bool) : Bool :=
  onRoad && !registeredByTrafficAuthority

theorem unregisteredCannotRide :
    violatesRegistrationCondition true false = true := rfl

example : violatesRegistrationCondition true true = false := rfl
example : violatesRegistrationCondition false false = false := rfl
```

</details>

> 第十三条　公安机关交通管理部门对本条例实施后购买未经国家机动车产品主管部门许可生产的电动摩托车，不予登记。

[第 13 条 · 禁止登记条件 · 查看 Lean 形式化](铜仁市电动摩托车管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止登记条件。条例实施后购买且未经国家机动车产品主管部门许可生产时不予登记 -/
def mustDenyRegistration (boughtAfterImplementation licensedProduction : Bool) : Bool :=
  boughtAfterImplementation && !licensedProduction

theorem postImplementationUnlicensed : mustDenyRegistration true false = true := rfl

example : mustDenyRegistration true true = false := rfl
example : mustDenyRegistration false false = false := rfl
```

</details>

> 第二十一条　公安机关交通管理部门及其交通管理人员对电动摩托车驾驶人情节轻微的道路交通违法行为，及时纠正，予以口头警告后放行。

[第 21 条 · 轻微违法的处置顺序 · 查看 Lean 形式化](铜仁市电动摩托车管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 轻微违法的处置顺序。对情节轻微的道路交通违法，按及时纠正、口头警告、放行的顺序检查处置记录 -/
inductive DispositionStep where
  | timelyCorrection | oralWarning | release
  deriving DecidableEq

def compliesWithMinorDisposition (minorViolation : Bool) (steps : List DispositionStep) : Prop :=
  minorViolation → steps = [.timelyCorrection, .oralWarning, .release]

theorem releaseAloneInsufficient :
    ¬ compliesWithMinorDisposition true [.release] := by
  unfold compliesWithMinorDisposition
  decide

example : compliesWithMinorDisposition true [.timelyCorrection, .oralWarning, .release] := by
  unfold compliesWithMinorDisposition
  decide
example : ¬ compliesWithMinorDisposition true [.oralWarning, .timelyCorrection, .release] := by
  unfold compliesWithMinorDisposition
  decide
```

</details>

> 第二十三条　违反本条例规定，未在规定期限内办理备案登记的，或者过渡期满后上道路行驶的，由公安机关交通管理部门暂扣电动摩托车，处以500元罚款。逾期不接受处理的，依法进行处理。

[第 23 条 · 暂扣和罚款的触发条件 · 查看 Lean 形式化](铜仁市电动摩托车管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 暂扣和罚款的触发条件。未按期备案或过渡期满后上道路行驶时，暂扣车辆并处五百元罚款 -/
def prescribedPenalty (missedFiling rodeAfterTransition : Bool) : Option (Bool × Nat) :=
  if missedFiling || rodeAfterTransition then some (true, 500) else none

theorem missedFilingTriggersPenalty (rode : Bool) :
    prescribedPenalty true rode = some (true, 500) := rfl

example : prescribedPenalty false true = some (true, 500) := rfl
example : prescribedPenalty false false = none := rfl
```

</details>

### [铜仁市红色遗址遗迹保护条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1)

索引公布日 2023-11-30，施行日 2024-01-01。

> 第二条　本市行政区域内红色遗址遗迹的保护管理和传承利用等活动适用本条例。
> 本条例所称红色遗址遗迹，是指中国共产党自成立以来，团结带领各族人民进行革命、建设、改革中，在本市行政区域内形成的具有历史价值、纪念意义、教育作用的旧址、发生地、场馆和纪念设施。包括：
> （一）黔东特区革命委员会、苏维埃政府、红军指挥部等重要机构和枫香溪会议等重要会议的旧址；
> （二）木黄会师等重要事件和甘溪、困牛山、梵净山等重大战斗的发生地；
> （三）周逸群、旷继勋等英雄烈士故居、旧居、活动地；
> （四）烈士陵园、烈士墓地、纪念塑像、纪念碑（塔）等纪念设施；
> （五）红军、游击队、地下党组织驻地房屋以及反映其活动的桥梁、标语、文献资料；
> （六）纪念馆、展陈馆、博物馆和爱国主义教育基地等场馆；
> （七）万山汞矿工业建筑群等展现建设、改革成就的代表性史迹；
> （八）其他具有保护价值的红色遗址遗迹。

[第 2 条 · 地域和事项范围 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域和事项范围。本市行政区域内红色遗址遗迹保护管理、传承利用等活动适用 -/
def heritageActivityWithinScope (inCity protectionManagement inheritanceUse : Bool) : Bool :=
  inCity && (protectionManagement || inheritanceUse)

theorem activityOutsideCityIsOutsideScope (protect use : Bool) : heritageActivityWithinScope false protect use = false := by rfl

example : heritageActivityWithinScope true false true = true := by decide
example : heritageActivityWithinScope true false false = false := by decide
```

</details>

> 第六条　市人民政府文化主管部门设立由文物、党史、规划、建设、旅游、档案等方面专业人才组成的咨询专家库，为红色遗址遗迹保护、利用工作提供咨询、论证、评审和专业指导。

[第 6 条 · 专家库服务 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 专家库服务。市文化主管部门设立专家库，为保护、利用提供咨询、论证、评审和专业指导 -/
inductive ExpertAssessmentIsPoolServiceItem where
  | consultation | expertAssessment | review | professionalGuidance | administrativeApproval
  deriving DecidableEq

def expertAssessmentIsPoolServiceListed (item : ExpertAssessmentIsPoolServiceItem) : Prop :=
  item ∈ ([.consultation, .expertAssessment, .review, .professionalGuidance] : List ExpertAssessmentIsPoolServiceItem)

theorem expertAssessmentIsPoolService : expertAssessmentIsPoolServiceListed .expertAssessment ∧ ¬ expertAssessmentIsPoolServiceListed .administrativeApproval := by
  unfold expertAssessmentIsPoolServiceListed
  decide

example : expertAssessmentIsPoolServiceListed .expertAssessment := by unfold expertAssessmentIsPoolServiceListed; decide
example : ¬ expertAssessmentIsPoolServiceListed .administrativeApproval := by unfold expertAssessmentIsPoolServiceListed; decide
```

</details>

> 第十二条　红色遗址遗迹按照类型和形态特点实施保护：
> （一）重要机构、重要会议旧址，英雄烈士故居、旧居，红军、游击队、地下党组织驻地房屋，桥梁，场馆及其他建（构）筑物，应当加强原有格局、形制、外观的保护，以及附属建筑、庭院、屋场等历史空间和生活设施的保护；
> （二）重要事件、重大战斗的发生地，应当加强建（构）筑物以及环境、景观特征的保护；
> （三）烈士墓地、烈士陵园、纪念塑像、纪念碑（塔）等纪念设施，应当加强原有墓碑、石雕、石刻的保护；
> （四）反映红军、游击队、地下党组织活动的标语、文献资料，应当根据存在形式、不同材质及制作方法开展专业保护。

[第 12 条 · 分类型保护 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分类型保护。分别保护旧址建筑的原有格局等、发生地的环境景观等、纪念设施的原有墓碑等，并对标语文献实施专业保护 -/
inductive SiteForm where
  | historicBuilding | eventLocation | memorialFacility | sloganOrDocument

inductive ProtectionObject where
  | originalLayoutFormAndAppearance | associatedSpacesAndFacilities
  | structuresAndLandscape | originalStonesAndInscriptions | professionalConservation
  deriving DecidableEq

def protectionObjects : SiteForm → List ProtectionObject
  | .historicBuilding => [.originalLayoutFormAndAppearance, .associatedSpacesAndFacilities]
  | .eventLocation => [.structuresAndLandscape]
  | .memorialFacility => [.originalStonesAndInscriptions]
  | .sloganOrDocument => [.professionalConservation]

theorem differentFormsReceiveDifferentProtection :
    ProtectionObject.structuresAndLandscape ∈ protectionObjects .eventLocation ∧
      ProtectionObject.professionalConservation ∈ protectionObjects .sloganOrDocument := by
  decide

example : ProtectionObject.associatedSpacesAndFacilities ∈ protectionObjects .historicBuilding := by decide
example : ProtectionObject.originalStonesAndInscriptions ∉ protectionObjects .sloganOrDocument := by decide
```

</details>

> 第十三条　县级人民政府文化主管部门会同规划、退役军人事务、住房城乡建设等主管部门及乡镇人民政府、街道办事处，根据红色遗址遗迹保护需要和现状，按照程序划定必要的保护范围和建设控制地带，报县级人民政府批准后予以公布。
> 红色遗址遗迹实行原址保护。建设项目选址应当避让红色遗址遗迹保护范围和建设控制地带，确因公共利益需要进行建设不能避让的，应当依法办理有关审批手续。
> 重要事件和重大战斗等发生地，不得迁移。

[第 13 条 · 涉及保护范围或建设控制地带的建设审批 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉及保护范围或建设控制地带的建设审批。建设选址原则上避让保护范围和建设控制地带，确因公共利益需要进行建设且不能避让的应依法办理有关审批 -/
def exceptionalConstructionApprovalRequired (overlapsZone publicInterest unavoidable : Bool) : Bool :=
  overlapsZone && publicInterest && unavoidable

theorem publicInterestRequiredForException (overlap unavoidable : Bool) : exceptionalConstructionApprovalRequired overlap false unavoidable = false := by cases overlap <;> rfl

example : exceptionalConstructionApprovalRequired true true true = true := by decide
example : exceptionalConstructionApprovalRequired true true false = false := by decide
```

</details>

> 第十五条　保护责任人应当做好红色遗址遗迹日常维护和安全防护，保持环境卫生整洁，发现问题和隐患及时向县级人民政府有关主管部门或者所在地乡镇人民政府、街道办事处报告。
> 县级人民政府文化、退役军人事务、住房城乡建设等主管部门应当为保护责任人提供技术指导、安全培训，提高保护责任人的保护管理能力。

[第 15 条 · 问题与隐患报告对象 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 问题与隐患报告对象。保护责任人发现问题和隐患及时向县级有关主管部门或所在地乡镇政府、街道办报告 -/
inductive LocalSubdistrictReceivesReportsItem where
  | countyCompetentDepartment | localTownshipGovernment | localSubdistrictOffice | expertPool
  deriving DecidableEq

def localSubdistrictReceivesReportsListed (item : LocalSubdistrictReceivesReportsItem) : Prop :=
  item ∈ ([.countyCompetentDepartment, .localTownshipGovernment, .localSubdistrictOffice] : List LocalSubdistrictReceivesReportsItem)

theorem localSubdistrictReceivesReports : localSubdistrictReceivesReportsListed .localSubdistrictOffice ∧ ¬ localSubdistrictReceivesReportsListed .expertPool := by
  unfold localSubdistrictReceivesReportsListed
  decide

example : localSubdistrictReceivesReportsListed .localSubdistrictOffice := by unfold localSubdistrictReceivesReportsListed; decide
example : ¬ localSubdistrictReceivesReportsListed .expertPool := by unfold localSubdistrictReceivesReportsListed; decide
```

</details>

> 第二十九条　违反本条例第二十三条第三款规定的，由县级以上人民政府文化或者退役军人事务等主管部门给予批评教育、责令改正；有违反治安管理行为的，由县级以上人民政府公安机关依法给予处罚。

[第 29 条 · 治安管理处罚分支 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 治安管理处罚分支。违反第二十三条第三款的行为如有违反治安管理行为，由县级以上公安机关依法处罚 -/
def policePenaltyBranchApplies (citedParagraphViolated publicSecurityViolation : Bool) : Bool :=
  citedParagraphViolated && publicSecurityViolation

theorem publicSecurityViolationRequiredForPoliceBranch (violated : Bool) : policePenaltyBranchApplies violated false = false := by cases violated <;> rfl

example : policePenaltyBranchApplies true true = true := by decide
example : policePenaltyBranchApplies true false = false := by decide
```

</details>

> 第三十条　有关主管部门及其工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 30 条 · 主管部门相关人员处分 · 查看 Lean 形式化](铜仁市红色遗址遗迹保护条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主管部门相关人员处分。违反本条例且有玩忽职守、滥用职权或徇私舞弊，尚不构成犯罪的，依法处分直接责任人员 -/
def heritageDisciplineApplies (violatesRegulation neglect abuse favoritism crime : Bool) : Bool :=
  violatesRegulation && (neglect || abuse || favoritism) && !crime

theorem abuseOfAuthorityTriggersDiscipline (neglect favoritism : Bool) : heritageDisciplineApplies true neglect true favoritism false = true := by cases neglect <;> rfl

example : heritageDisciplineApplies true false true false false = true := by decide
example : heritageDisciplineApplies true false true false true = false := by decide
```

</details>

### [铜仁市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51)

索引公布日 2020-09-28，施行日 2021-01-01。

> 第二条　本市行政区域内非物质文化遗产的保护、传承、利用及其相关管理活动，适用本条例。
> 本条例所称非物质文化遗产，是指本市各族人民世代相传，并视为其文化遗产组成部分的各种传统文化表现形式，以及与之相关的实物和场所。包括：
> （一）苗族婚嫁礼辞、唱夜郎、苗族巴狄熊口传经典等民间文学类项目；
> （二）土家族民歌、龙灯钹、船工号子、侗家祝酒歌等传统音乐类项目；
> （三）松桃瓦窑四面花鼓、土家族摆手舞、金钱杆、莲花十八响等传统舞蹈类项目；
> （四）傩戏、花灯戏、木偶戏、苗族高台戏、采茶调等传统戏剧与曲艺类项目；
> （五）赛龙舟、德江土家舞龙、思南僰牌、苗族斜走大刀等传统体育、游艺与杂技类项目；
> （六）苗绣、土家刺绣、思南土家族剪纸、侗族刺绣等传统美术类项目；
> （七）玉屏箫笛制作技艺、石阡苔茶制作技艺、苗族银饰锻造技艺、油纸伞制作技艺等传统技艺类项目；
> （八）苗医药挑痧疗法、土家族医药、仡佬民间治疗鼻窦炎等传统医药类项目；
> （九）石阡说春、仡佬毛龙节、鼟锣、羌历年、红棺葬等民俗类项目；
> （十）其他非物质文化遗产。

[第 2 条 · 地域与事项适用 · 查看 Lean 形式化](铜仁市非物质文化遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地域与事项适用。本市行政区域内非物质文化遗产保护、传承、利用及相关管理活动适用 -/
def intangibleHeritageActivityInScope (inCity protection transmission utilization relatedManagement : Bool) : Bool :=
  inCity && (protection || transmission || utilization || relatedManagement)

theorem localRelatedManagementIsCovered : intangibleHeritageActivityInScope true false false false true = true := by rfl

example : intangibleHeritageActivityInScope true false true false false = true := by decide
example : intangibleHeritageActivityInScope false true true true true = false := by decide
```

</details>

> 第三条　非物质文化遗产保护应当坚持政府主导、分级保护、社会参与、传承发展的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](铜仁市非物质文化遗产保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。列明政府主导、分级保护、社会参与与传承发展 -/
inductive PublicParticipationIsProtectionPrincipleItem where
  | governmentLeadership | tieredProtection | publicParticipation | transmissionAndDevelopment | marketPricing
  deriving DecidableEq

def publicParticipationIsProtectionPrincipleListed (item : PublicParticipationIsProtectionPrincipleItem) : Prop :=
  item ∈ ([.governmentLeadership, .tieredProtection, .publicParticipation, .transmissionAndDevelopment] : List PublicParticipationIsProtectionPrincipleItem)

theorem publicParticipationIsProtectionPrinciple : publicParticipationIsProtectionPrincipleListed .publicParticipation ∧ ¬ publicParticipationIsProtectionPrincipleListed .marketPricing := by
  unfold publicParticipationIsProtectionPrincipleListed
  decide

example : publicParticipationIsProtectionPrincipleListed .publicParticipation := by unfold publicParticipationIsProtectionPrincipleListed; decide
example : ¬ publicParticipationIsProtectionPrincipleListed .marketPricing := by unfold publicParticipationIsProtectionPrincipleListed; decide
```

</details>

### [铜仁市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421)

索引公布日 2025-08-11。

> 第三十二条　本条例自2025年10月1日起施行。

[第 32 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [铜仁古城保护条例](原文/铜仁古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 公告发布主体](条文补录2201.lean#L12) · [3](铜仁古城保护条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L12) · [5](铜仁古城保护条例.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L16) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 加强工作](条文补录1701.lean#L12) · [第 9 条 · 协调关系核对](条文补录2701.lean#L12) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 会同办理](条文补录1201.lean#L13) · [第 12 条 · 义务](行为规范001.lean#L20) · [第 13 条 · 义务](行为规范001.lean#L24) · [第 14 条 · 分项义务](条文补录301.lean#L14) · [第 15 条 · 擅自行为禁止核对](条文补录14801.lean#L10) · [第 16 条 · 义务](行为规范001.lean#L28) · [第 17 条 · 义务](行为规范001.lean#L32) · [第 18 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 19 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 20 条 · 条件义务](条文补录401.lean#L15) · [第 21 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L36) · [第 23 条 · 义务](行为规范001.lean#L40) · [第 24 条 · 义务](行为规范001.lean#L44) · [第 25 条 · 义务](行为规范001.lean#L48) · [第 26 条 · 义务](行为规范001.lean#L52) · [第 27 条 · 禁止行为](条文补录001.lean#L14) · [第 28 条 · 禁止行为](条文补录001.lean#L38) · [第 29 条 · 统筹职责核对](条文补录2801.lean#L13) · [第 30 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 31 条 · 禁令和选项分句分别核对](条文补录10301.lean#L12) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 34 条 · 罚款区间](数值规则.lean#L11) · [第 35 条 · 罚款区间](条文补录001.lean#L59) · [第 36 条 · 处分对象及认定核对](条文补录14401.lean#L11) · [第 37 条 · 法律法规转致](条文补录1001.lean#L13) · [第 38 条 · 何时开始施行](条文补录001.lean#L78) |
| [铜仁市中心城区山体保护条例](原文/铜仁市中心城区山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392) | 33 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L59) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 主体权利行使](条文补录901.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L63) · [第 8 条 · 公示公开要求](条文补录2401.lean#L11) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 公告发布主体](条文补录2201.lean#L25) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 层级履行核对](条文补录4701.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L67) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 16 条 · 选项和禁令分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 义务](行为规范001.lean#L71) · [第 20 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 主体许可行为](条文补录901.lean#L51) · [第 24 条 · 禁止行为](条文补录001.lean#L91) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 26 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 27 条 · 罚款区间](数值规则.lean#L24) · [第 28 条 · 罚款区间](条文补录001.lean#L110) · [第 29 条 · 罚款区间](条文补录001.lean#L123) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 31 条 · 法律法规转致](条文补录1001.lean#L26) · [32](铜仁市中心城区山体保护条例.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L136) |
| [铜仁市中心城区燃放烟花爆竹管理条例](原文/铜仁市中心城区燃放烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d) | 26 | [1](铜仁市中心城区燃放烟花爆竹管理条例.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [3](铜仁市中心城区燃放烟花爆竹管理条例.lean#L30) · [4](铜仁市中心城区燃放烟花爆竹管理条例.lean#L49) · [5](铜仁市中心城区燃放烟花爆竹管理条例.lean#L70) · [6](铜仁市中心城区燃放烟花爆竹管理条例.lean#L87) · [第 7 条 · 义务](行为规范001.lean#L78) · [第 8 条 · 职责分工事项](条文补录801.lean#L26) · [9](铜仁市中心城区燃放烟花爆竹管理条例.lean#L111) · [第 10 条 · 义务](行为规范001.lean#L82) · [第 11 条 · 义务](行为规范001.lean#L86) · [第 12 条 · 义务](行为规范001.lean#L90) · [第 13 条 · 分项义务](条文补录301.lean#L32) · [14](铜仁市中心城区燃放烟花爆竹管理条例.lean#L130) · [15](铜仁市中心城区燃放烟花爆竹管理条例.lean#L143) · [第 16 条 · 禁止](行为规范001.lean#L94) · [17](铜仁市中心城区燃放烟花爆竹管理条例.lean#L156) · [第 18 条 · 并列义务](条文补录401.lean#L41) · [第 19 条 · 罚款区间](数值规则.lean#L37) · [第 20 条 · 罚款区间](条文补录001.lean#L149) · [第 21 条 · 罚款区间](条文补录001.lean#L162) · [第 22 条 · 罚款区间](条文补录001.lean#L175) · [第 23 条 · 罚款区间](条文补录001.lean#L188) · [24](铜仁市中心城区燃放烟花爆竹管理条例.lean#L170) · [第 25 条 · 法律法规转致](条文补录1001.lean#L39) · [第 26 条 · 何时开始施行](条文补录001.lean#L201) |
| [铜仁市传统村落保护发展条例](原文/铜仁市传统村落保护发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [3](铜仁市传统村落保护发展条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 分项义务](条文补录301.lean#L52) · [第 7 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 8 条 · 义务](行为规范001.lean#L101) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 11 条 · 义务](行为规范001.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L109) · [第 13 条 · 规划方案核对](条文补录1401.lean#L13) · [第 14 条 · 条件许可行为](条文补录901.lean#L64) · [第 15 条 · 义务](行为规范001.lean#L113) · [第 16 条 · 普遍禁止](条文补录701.lean#L14) · [第 17 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 18 条 · 禁止行为](条文补录001.lean#L214) · [第 19 条 · 义务](行为规范001.lean#L117) · [第 20 条 · 义务](行为规范001.lean#L121) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 22 条 · 支持职责核对](条文补录2801.lean#L26) · [第 23 条 · 按项核对办理规定](条文补录9301.lean#L12) · [第 24 条 · 按项核对政策支持](条文补录9301.lean#L29) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L125) · [第 27 条 · 支持职责核对](条文补录2801.lean#L39) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 29 条 · 罚款区间](数值规则.lean#L50) · [第 30 条 · 罚款区间](条文补录001.lean#L234) · [第 31 条 · 处分对象及认定核对](条文补录13701.lean#L29) · [第 32 条 · 法律法规转致](条文补录1001.lean#L52) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [铜仁市住宅物业管理条例](原文/铜仁市住宅物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 义务](行为规范001.lean#L132) · [第 4 条 · 分项义务](条文补录301.lean#L71) · [第 5 条 · 义务](行为规范001.lean#L136) · [第 6 条 · 分项义务](条文补录301.lean#L94) · [第 7 条 · 义务](行为规范001.lean#L140) · [第 8 条 · 鼓励事项](条文补录1501.lean#L26) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 10 条 · 主体许可行为](条文补录901.lean#L77) · [第 11 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 12 条 · 阶段义务](条文补录501.lean#L28) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L144) · [第 16 条 · 分项禁止](条文补录301.lean#L116) · [17](铜仁市住宅物业管理条例.lean#L11) · [第 18 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L12) · [第 19 条 · 任一情形](条文补录001.lean#L248) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 21 条 · 分句条件义务](条文补录601.lean#L14) · [第 22 条 · 鼓励事项](条文补录1501.lean#L40) · [第 23 条 · 并列行为核对](条文补录2301.lean#L12) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 25 条 · 日数余量](条文补录001.lean#L264) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 27 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 28 条 · 禁止行为](条文补录001.lean#L279) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 30 条 · 阶段禁止](条文补录501.lean#L41) · [第 31 条 · 鼓励事项](条文补录1501.lean#L54) · [第 32 条 · 分项禁止](条文补录301.lean#L136) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 34 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L30) · [第 35 条 · 日数余量](条文补录001.lean#L299) · [第 36 条 · 罚款区间](条文补录001.lean#L313) · [第 37 条 · 罚款区间](数值规则.lean#L63) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L47) · [第 39 条 · 法律法规转致](条文补录1001.lean#L65) · [第 40 条 · 义务](行为规范001.lean#L148) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 42 条 · 何时开始施行](条文补录14201.lean#L28) |
| [铜仁市农村饮用水管理条例](原文/铜仁市农村饮用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L164) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L155) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 主体权利行使](条文补录901.lean#L90) · [第 7 条 · 义务](行为规范001.lean#L159) · [第 8 条 · 按项核对办理规定](条文补录9301.lean#L46) · [9](铜仁市农村饮用水管理条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L163) · [第 11 条 · 禁止](行为规范001.lean#L167) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 13 条 · 先后原则逐项记录](条文补录11101.lean#L12) · [第 14 条 · 义务](行为规范001.lean#L171) · [第 15 条 · 禁止行为](条文补录001.lean#L330) · [第 16 条 · 义务](行为规范001.lean#L175) · [第 17 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 18 条 · 分项义务](条文补录301.lean#L181) · [第 19 条 · 分项义务](条文补录301.lean#L202) · [第 20 条 · 分项义务](条文补录301.lean#L222) · [第 21 条 · 义务](行为规范001.lean#L179) · [第 22 条 · 前件合读与禁止行为](条文补录15301.lean#L11) · [23](铜仁市农村饮用水管理条例.lean#L36) · [第 24 条 · 任一情形](条文补录001.lean#L352) · [第 25 条 · 罚款区间](数值规则.lean#L76) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 27 条 · 罚款区间](条文补录001.lean#L371) · [第 28 条 · 罚款区间](条文补录001.lean#L384) · [第 29 条 · 罚款区间](条文补录001.lean#L399) · [第 30 条 · 单独分句中的选择办理](条文补录16401.lean#L29) · [第 31 条 · 法律法规转致](条文补录1001.lean#L78) · [第 32 条 · 可选参照与事项核对](条文补录8501.lean#L39) · [第 33 条 · 何时开始施行](条文补录14201.lean#L42) |
| [铜仁市地方立法条例](原文/铜仁市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 主体许可行为](条文补录901.lean#L103) · [9](铜仁市地方立法条例.lean#L43) · [第 10 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 11 条 · 条件义务](条文补录401.lean#L54) · [第 12 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 13 条 · 并列行为核对](条文补录2301.lean#L26) · [第 14 条 · 并列行为核对](条文补录2301.lean#L40) · [第 15 条 · 报告报送要求](条文补录2401.lean#L24) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 18 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 19 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 20 条 · 派员职责核对](条文补录2801.lean#L65) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 23 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 24 条 · 并列行为核对](条文补录2301.lean#L54) · [第 25 条 · 过半数](条文补录101.lean#L13) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 邀请职责核对](条文补录2801.lean#L78) · [第 29 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 30 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 31 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 32 条 · 条件许可行为](条文补录901.lean#L116) · [第 33 条 · 条件义务](条文补录401.lean#L80) · [第 34 条 · 阶段义务](条文补录501.lean#L54) · [第 35 条 · 条件义务](条文补录401.lean#L93) · [第 36 条 · 报告报送要求](条文补录2401.lean#L37) · [37](铜仁市地方立法条例.lean#L13) · [第 38 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 39 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 40 条 · 过半数](条文补录101.lean#L26) · [第 41 条 · 可选办理方式](条文补录3101.lean#L40) · [第 42 条 · 可选决策程序](条文补录3101.lean#L54) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 44 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 45 条 · 决定审批主体](条文补录2201.lean#L51) · [第 46 条 · 过半数](条文补录101.lean#L42) · [第 47 条 · 及时办理](条文补录1201.lean#L26) · [第 48 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 49 条 · 登记备案要求](条文补录2401.lean#L50) · [第 50 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 条件义务](条文补录401.lean#L119) · [第 52 条 · 报告报送要求](条文补录2401.lean#L63) · [第 53 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 54 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 55 条 · 会同分工核对](条文补录4401.lean#L28) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 57 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 58 条 · 主体许可行为](条文补录901.lean#L129) · [第 59 条 · 日数余量](条文补录001.lean#L412) · [第 60 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 61 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 62 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 63 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 64 条 · 何时开始施行](条文补录14201.lean#L56) |
| [铜仁市梵净山保护条例](原文/铜仁市梵净山保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635) | 44 | [1](铜仁市梵净山保护条例.lean#L11) · [第 2 条 · 公告发布主体](条文补录2201.lean#L64) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [4](铜仁市梵净山保护条例.lean#L30) · [第 5 条 · 义务](行为规范001.lean#L201) · [第 6 条 · 分项义务](条文补录301.lean#L278) · [第 7 条 · 并列义务](条文补录401.lean#L132) · [第 8 条 · 义务](行为规范001.lean#L205) · [第 9 条 · 主体权利行使](条文补录901.lean#L142) · [第 10 条 · 义务](行为规范001.lean#L209) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 13 条 · 规划方案核对](条文补录1401.lean#L39) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 数量上限](条文补录101.lean#L56) · [第 16 条 · 义务](行为规范001.lean#L213) · [第 17 条 · 义务](行为规范001.lean#L217) · [第 18 条 · 并列四项任务](条文补录1101.lean#L13) · [第 19 条 · 义务](行为规范001.lean#L221) · [第 20 条 · 义务](行为规范001.lean#L225) · [第 21 条 · 并列义务](条文补录401.lean#L145) · [第 22 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 23 条 · 义务](行为规范001.lean#L229) · [第 24 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 26 条 · 禁止行为](条文补录001.lean#L452) · [第 27 条 · 禁止行为](条文补录001.lean#L475) · [第 28 条 · 禁止行为](条文补录001.lean#L495) · [第 29 条 · 义务](行为规范001.lean#L233) · [第 30 条 · 义务](行为规范001.lean#L237) · [第 31 条 · 义务](行为规范001.lean#L241) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 33 条 · 并列两项任务](条文补录1101.lean#L26) · [第 34 条 · 义务](行为规范001.lean#L245) · [第 35 条 · 义务](行为规范001.lean#L249) · [第 36 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 38 条 · 任一情形](条文补录001.lean#L511) · [第 39 条 · 任一情形](条文补录001.lean#L529) · [第 40 条 · 罚款区间](条文补录001.lean#L546) · [第 41 条 · 罚款区间](数值规则.lean#L89) · [第 42 条 · 罚款区间](条文补录001.lean#L559) · [第 43 条 · 法律法规转致](条文补录1001.lean#L104) · [第 44 条 · 何时开始施行](条文补录001.lean#L572) |
| [铜仁市电动摩托车管理条例](原文/铜仁市电动摩托车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c739bfb5e0b0c) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [8](铜仁市电动摩托车管理条例.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L585) · [第 10 条 · 任一情形](条文补录001.lean#L605) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 12 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [13](铜仁市电动摩托车管理条例.lean#L25) · [第 14 条 · 直接负责事项](条文补录801.lean#L116) · [第 15 条 · 直接负责事项](条文补录801.lean#L131) · [第 16 条 · 期限余量](数值规则.lean#L102) · [第 17 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 18 条 · 逐项要求的履行记录](条文补录12801.lean#L12) · [第 19 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 20 条 · 直接负责事项](条文补录801.lean#L146) · [21](铜仁市电动摩托车管理条例.lean#L38) · [第 22 条 · 条件义务](条文补录401.lean#L158) · [23](铜仁市电动摩托车管理条例.lean#L62) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 25 条 · 处分对象及认定核对](条文补录14401.lean#L29) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 29 条 · 何时开始施行](条文补录001.lean#L622) |
| [铜仁市红色遗址遗迹保护条例](原文/铜仁市红色遗址遗迹保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [2](铜仁市红色遗址遗迹保护条例.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [6](铜仁市红色遗址遗迹保护条例.lean#L33) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 条件许可行为](条文补录901.lean#L155) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 10 条 · 层级履行核对](条文补录4701.lean#L28) · [第 11 条 · 义务限定核对·依据或标准](条文补录10001.lean#L54) · [12](铜仁市红色遗址遗迹保护条例.lean#L52) · [13](铜仁市红色遗址遗迹保护条例.lean#L83) · [第 14 条 · 义务](行为规范001.lean#L256) · [15](铜仁市红色遗址遗迹保护条例.lean#L98) · [第 16 条 · 条件义务](条文补录401.lean#L171) · [第 17 条 · 条件许可行为](条文补录901.lean#L168) · [第 18 条 · 并列原则核对](条文补录1401.lean#L65) · [第 19 条 · 禁止行为](条文补录001.lean#L635) · [第 20 条 · 禁止行为](条文补录001.lean#L652) · [第 21 条 · 义务](行为规范001.lean#L260) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L52) · [第 26 条 · 鼓励事项](条文补录1501.lean#L68) · [第 27 条 · 罚款区间](数值规则.lean#L116) · [第 28 条 · 罚款区间](条文补录001.lean#L670) · [29](铜仁市红色遗址遗迹保护条例.lean#L118) · [30](铜仁市红色遗址遗迹保护条例.lean#L131) · [第 31 条 · 法律法规转致](条文补录1001.lean#L130) · [第 32 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L687) |
| [铜仁市非物质文化遗产保护条例](原文/铜仁市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [2](铜仁市非物质文化遗产保护条例.lean#L11) · [3](铜仁市非物质文化遗产保护条例.lean#L35) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L236) · [第 6 条 · 并列两项任务](条文补录1101.lean#L52) · [第 7 条 · 层级职责核对](条文补录4701.lean#L43) · [第 8 条 · 义务](行为规范001.lean#L305) · [第 9 条 · 义务](行为规范001.lean#L309) · [第 10 条 · 清单义务适用](条文补录2001.lean#L27) · [第 11 条 · 清单义务适用](条文补录2001.lean#L41) · [第 12 条 · 清单义务适用](条文补录2001.lean#L55) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 义务](行为规范001.lean#L313) · [第 15 条 · 分项义务](条文补录301.lean#L300) · [第 16 条 · 条件许可行为](条文补录901.lean#L194) · [第 17 条 · 逐项权利核对](条文补录4301.lean#L124) · [第 18 条 · 分项义务](条文补录301.lean#L320) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L317) · [第 21 条 · 逐项履行核对](条文补录4301.lean#L140) · [第 22 条 · 鼓励事项](条文补录1501.lean#L82) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 任一情形](条文补录001.lean#L918) · [第 25 条 · 法律法规转致](条文补录1001.lean#L169) · [第 26 条 · 何时开始施行](条文补录001.lean#L935) |
| [铜仁市文明行为促进条例](原文/铜仁市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L241) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 分项义务](条文补录301.lean#L258) · [第 6 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L33) · [第 7 条 · 义务](行为规范001.lean#L186) · [第 8 条 · 义务](行为规范001.lean#L190) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 13 条 · 义务](行为规范001.lean#L194) · [第 14 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 15 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 16 条 · 逐项履行核对](条文补录4301.lean#L92) · [第 17 条 · 按项核对办理规定](条文补录9301.lean#L63) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L80) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 20 条 · 按项核对政策支持](条文补录9301.lean#L114) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 23 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 24 条 · 职责分工事项](条文补录801.lean#L86) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 26 条 · 社会公开](条文补录1201.lean#L39) · [第 27 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L425) · [第 29 条 · 罚款区间](条文补录001.lean#L438) · [第 30 条 · 处分对象及认定核对](条文补录13701.lean#L65) · [第 31 条 · 法律法规转致](条文补录1001.lean#L91) · [32](施行日期.lean#L1) |
| [铜仁市锦江干流大江沿岸建设管理条例](原文/铜仁市锦江干流大江沿岸建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 并列原则核对](条文补录1401.lean#L78) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 7 条 · 分句条件义务](条文补录601.lean#L40) · [第 8 条 · 规划方案核对](条文补录1401.lean#L91) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 11 条 · 标准规范核对](条文补录1401.lean#L104) · [第 12 条 · 义务](行为规范001.lean#L267) · [第 13 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 14 条 · 加强工作](条文补录1701.lean#L51) · [第 15 条 · 数量下限](条文补录101.lean#L68) · [第 16 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 17 条 · 并列义务](条文补录401.lean#L184) · [第 18 条 · 禁止行为](条文补录001.lean#L700) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 20 条 · 处分对象及认定核对](条文补录13701.lean#L83) · [第 21 条 · 法律法规转致](条文补录1001.lean#L143) · [第 22 条 · 何时开始施行](条文补录14201.lean#L73) |
| [铜仁市锦江流域保护条例](原文/铜仁市锦江流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 制定编制主体](条文补录2201.lean#L77) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 7 条 · 逐年办理](条文补录1201.lean#L65) · [第 8 条 · 义务](行为规范001.lean#L274) · [第 9 条 · 主体权利行使](条文补录901.lean#L181) · [第 10 条 · 直接负责事项](条文补录801.lean#L206) · [第 11 条 · 义务](行为规范001.lean#L278) · [第 12 条 · 禁止行为](条文补录001.lean#L719) · [第 13 条 · 禁止行为](条文补录001.lean#L741) · [第 14 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 15 条 · 擅自行为限制](条文补录1301.lean#L78) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 普遍禁止](条文补录701.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L282) · [第 19 条 · 并列行为核对](条文补录2301.lean#L68) · [第 20 条 · 义务](行为规范001.lean#L286) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L47) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 28 条 · 义务](行为规范001.lean#L290) · [第 29 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 30 条 · 职责分工事项](条文补录801.lean#L221) · [第 31 条 · 组织实施主体](条文补录2201.lean#L90) · [第 32 条 · 分句条件义务](条文补录601.lean#L53) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 34 条 · 义务](行为规范001.lean#L294) · [第 35 条 · 义务](行为规范001.lean#L298) · [第 36 条 · 禁止行为](条文补录001.lean#L757) · [第 37 条 · 任一情形](条文补录001.lean#L777) · [第 38 条 · 罚款区间](条文补录001.lean#L800) · [第 39 条 · 罚款区间](条文补录001.lean#L820) · [第 40 条 · 罚款区间](数值规则.lean#L129) · [第 41 条 · 责令事项核对](条文补录2601.lean#L12) · [第 42 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L30) · [第 43 条 · 责令事项核对](条文补录2601.lean#L26) · [第 44 条 · 罚款区间](条文补录001.lean#L835) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 46 条 · 罚款区间](条文补录001.lean#L848) · [第 47 条 · 罚款区间](条文补录001.lean#L861) · [第 48 条 · 罚款区间](条文补录001.lean#L874) · [第 49 条 · 罚款区间](条文补录001.lean#L887) · [第 50 条 · 责令停止事项核对](条文补录8901.lean#L11) · [第 51 条 · 罚款区间](条文补录001.lean#L901) · [第 52 条 · 法律法规转致](条文补录1001.lean#L156) · [第 53 条 · 何时开始施行](条文补录14201.lean#L87) |

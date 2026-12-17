# 阜阳市地方性法规

[返回安徽省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 18 件**　共归档 18 件，其中 1 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 591 / 591 个可计条号，其中 574 条涉及具体规则，另有 17 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [阜阳市人民代表大会及其常务委员会立法程序规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf)

施行日 2016-06-01。

> 第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。

[第 2 条 · 立法活动的适用范围 · 查看 Lean 形式化](阜阳市人民代表大会及其常务委员会立法程序规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法活动的适用范围。本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动 -/
inductive LegislativeActor where
  | cityCongress | cityStandingCommittee | other

inductive RegulationActivity where
  | enact | amend | interpret | repeal | other

def legislationProcedureApplies (actor : LegislativeActor) (activity : RegulationActivity) : Bool :=
  match actor, activity with
  | .other, _ | _, .other => false
  | _, _ => true

theorem listedStandingCommitteeActivitiesAreInScope (activity : RegulationActivity)
    (listed : activity ≠ .other) :
    legislationProcedureApplies .cityStandingCommittee activity = true := by
  cases activity <;> simp_all [legislationProcedureApplies]

example : legislationProcedureApplies .cityCongress .repeal = true := rfl
example : legislationProcedureApplies .cityStandingCommittee .interpret = true := rfl
example : legislationProcedureApplies .other .amend = false := rfl
example : legislationProcedureApplies .cityStandingCommittee .other = false := rfl
```

</details>

> 第二十一条　充分发挥市人民代表大会代表、县（市、区）人民代表大会常务委员会和专家在立法工作中的作用。应当通过召开座谈会，发送法规草案，邀请列席有关会议、参加立法调研、论证等多种形式，广泛听取市人民代表大会代表、县（市、区）人民代表大会常务委员会和专家的意见和建议。

[第 21 条 · 广泛听取意见的对象 · 查看 Lean 形式化](阜阳市人民代表大会及其常务委员会立法程序规定.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 广泛听取意见的对象。立法过程中应当广泛听取市人大代表、县（市、区）人大常委会和专家的意见和建议 -/
def coversNamedConsultationGroups
    (cityDeputies countyStandingCommittees experts : Bool) : Bool :=
  cityDeputies && countyStandingCommittees && experts

theorem omittingCountyCommitteesLeavesIncompleteCoverage
    (cityDeputies countyStandingCommittees experts : Bool)
    (omitted : countyStandingCommittees = false) :
    coversNamedConsultationGroups cityDeputies countyStandingCommittees experts = false := by
  simp [coversNamedConsultationGroups, omitted]

example : coversNamedConsultationGroups true true true = true := rfl
example : coversNamedConsultationGroups true false true = false := rfl
```

</details>

### [阜阳市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9)

索引公布日 2023-08-04，施行日 2023-09-01。

> 第二十七条　建立健全市、县、乡、村四级政务服务体系，推动政务服务向基层延伸。政务服务体系应当标准化、规范化、便利化，实行同一政务服务事项全市同一办理标准、线上线下同一服务标准。
> 政务服务事项（包括垂直管理部门事项）以及关联的公用事业服务事项、行政事业性收费、税费减免等依申请办理的事项，除对场地、保密有特殊要求的外，应当全部进驻政务服务中心集中办理。
> 有关单位应当赋予派驻人员充分的行政审批权限，实现受理、审批、办结一站式服务。

[第 27 条 · 第二款 · 查看 Lean 形式化](阜阳市优化营商环境条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。列入第二款范围的依申请办理事项，除有特殊场地要求或者特殊保密要求外，须进驻政务服务中心。 -/
def requiresServiceCenter (inScope onApplication siteException secrecyException : Bool) : Bool :=
  inScope && onApplication && !siteException && !secrecyException

theorem specialRequirementsExcludeMandatoryEntry
    (inScope onApplication siteException secrecyException : Bool)
    (h : siteException = true ∨ secrecyException = true) :
    requiresServiceCenter inScope onApplication siteException secrecyException = false := by
  rcases h with h | h
  · simp [requiresServiceCenter, h]
  · simp [requiresServiceCenter, h]

example : requiresServiceCenter true true false false = true := by decide
example : requiresServiceCenter true true false true = false := by decide
```

</details>

> 第三十三条　执行统一的测绘测量技术标准和成果形式，分阶段整合规划、土地、房产、绿化、人防、消防等测绘测量事项，实现同一阶段一次委托、成果共享，避免对同一标的物重复测绘测量。

[第 33 条 · 分阶段整合测绘测量事项 · 查看 Lean 形式化](阜阳市优化营商环境条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分阶段整合测绘测量事项。统一技术标准和成果形式，分阶段整合有关事项；每个阶段委托一次并共享成果，且避免同一标的物重复测绘测量。对有测绘测量任务的单一阶段检验委托次数，另检验方案是否安排重复测量。 -/
def integratedSurveyStage (uniformTechnicalStandards uniformDeliverableFormat
    integratedByStage : Bool) (commissions : Nat)
    (resultsShared repeatsSurveyOfSameObject : Bool) : Bool :=
  uniformTechnicalStandards && uniformDeliverableFormat && integratedByStage &&
    (commissions == 1) && resultsShared && !repeatsSurveyOfSameObject

theorem twoCommissionsInStageFail (standards format integrated shared repeated : Bool) :
    integratedSurveyStage standards format integrated 2 shared repeated = false := by
  cases standards <;> cases format <;> cases integrated <;> rfl

example : integratedSurveyStage true true true 1 true false = true := by decide
example : integratedSurveyStage true true true 1 true true = false := by decide
```

</details>

> 第三十九条　市、县（市、区）人民政府应当健全惠企政策直达机制，按照谁制定、谁落实的原则，依托皖企通等平台，及时发布解读各类惠企政策，合理设置并公开申请条件，简化申报手续，实现政策动态管理、服务精确推送、政策及时兑现、数据辅助决策等。
> 建立惠企政策免申即享制度，市、县（市、区）人民政府及有关部门应当及时公布免申即享清单，对符合条件的企业免予申报、直接享受政策。

[第 39 条 · 第二款 · 查看 Lean 形式化](阜阳市优化营商环境条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。主管机关须及时公布免申即享清单，并对符合条件的企业免予申报、直接兑现相应政策。 -/
def meetsDirectBenefitDuties
    (publishedOnTime eligible applicationWaived directBenefit : Bool) : Bool :=
  publishedOnTime && (!eligible || (applicationWaived && directBenefit))

theorem applicationRequirementDefeatsDirectBenefitCompliance
    (publishedOnTime directBenefit : Bool) :
    meetsDirectBenefitDuties publishedOnTime true false directBenefit = false := by
  simp [meetsDirectBenefitDuties]

example : meetsDirectBenefitDuties true true true true = true := by decide
example : meetsDirectBenefitDuties true true false true = false := by decide
```

</details>

> 第四十七条　建立营商环境投诉维权机制，任何单位和个人均可以通过12345政务服务便民热线、创优营商环境为企服务平台等，对营商环境方面的问题进行投诉举报。接到举报的有关部门应当依法处理，及时将处理情况告知举报人，并对举报人信息予以保密。

[第 47 条 · 举报处理义务 · 查看 Lean 形式化](阜阳市优化营商环境条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理义务。有关部门接到举报后须依法处理、及时告知处理情况并保护举报人信息。 -/
def meetsBusinessReportDuties (received handledLawfully informedOnTime keptConfidential : Bool) :
    Bool :=
  !received || (handledLawfully && informedOnTime && keptConfidential)

theorem reportProcessingStillRequiresConfidentiality
    (handledLawfully informedOnTime : Bool)
    (h : meetsBusinessReportDuties true handledLawfully informedOnTime false = true) :
    False := by
  simp [meetsBusinessReportDuties] at h

example : meetsBusinessReportDuties true true true true = true := by decide
example : meetsBusinessReportDuties true true true false = false := by decide
```

</details>

### [阜阳市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378)

索引公布日 2023-11-24，施行日 2024-01-01。

> 第八条　建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷解决机制，化解物业管理纠纷。
> 公共法律服务中心应当免费为业主、物业使用人和物业服务人提供法律咨询。

[第 8 条 · 公共法律服务中心的免费咨询 · 查看 Lean 形式化](阜阳市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共法律服务中心的免费咨询。物业管理中，业主、物业使用人和物业服务人属于中心免费提供法律咨询的对象 -/
def coveredForFreeConsultation (owner user provider : Bool) : Bool :=
  owner || user || provider

theorem propertyUserOrProviderIsCovered (owner user provider : Bool)
    (qualifies : user = true ∨ provider = true) :
    coveredForFreeConsultation owner user provider = true := by
  rcases qualifies with h | h <;> simp [coveredForFreeConsultation, h]

example : coveredForFreeConsultation true false false = true := rfl
example : coveredForFreeConsultation false false true = true := rfl
example : coveredForFreeConsultation false false false = false := rfl
```

</details>

> 第十五条　业主委员会办理备案手续后，持街道办事处或者乡镇人民政府备案证明向公安机关申请刻制业主大会、业主委员会印章和业主委员会财务专用章，设立银行账户。
> 业主委员会印章应当刻制业主委员会的名称、届别和任期终止日期。

[第 15 条 · 申请刻章的备案前提 · 查看 Lean 形式化](阜阳市住宅小区物业管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请刻章的备案前提。业主委员会办理备案后，持街道办事处或者乡镇人民政府的备案证明向公安机关提出刻章申请 -/
def stampFilingRequirementsMet (filed streetCertificate townshipCertificate : Bool) : Bool :=
  filed && (streetCertificate || townshipCertificate)

theorem certificateAloneDoesNotMeetFilingRequirements
    (streetCertificate townshipCertificate : Bool) (filed : Bool) (notFiled : filed = false) :
    stampFilingRequirementsMet filed streetCertificate townshipCertificate = false := by
  simp [stampFilingRequirementsMet, notFiled]

example : stampFilingRequirementsMet true false true = true := rfl
example : stampFilingRequirementsMet true false false = false := rfl
example : stampFilingRequirementsMet false true false = false := rfl
```

</details>

### [阜阳市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f)

索引公布日 2022-04-01，施行日 2022-05-01。

> 第九条　任何单位和个人均有权对违反本条例规定的行为进行劝阻或者通过12345热线、110进行举报。接到举报的有关部门应当依法查处，及时将查处情况告知举报人，并对举报人信息予以保密。

[第 9 条 · 举报处理义务 · 查看 Lean 形式化](阜阳市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报处理义务。有关部门接到举报后须依法查处、及时告知举报人查处结果并对其信息保密。 -/
def meetsDogReportDuties (received investigatedLawfully notifiedOnTime keptConfidential : Prop) :
    Prop :=
  received → investigatedLawfully ∧ notifiedOnTime ∧ keptConfidential

theorem receivedDogReportRequiresNoticeAndConfidentiality
    (received investigatedLawfully notifiedOnTime keptConfidential : Prop)
    (h : meetsDogReportDuties received investigatedLawfully notifiedOnTime keptConfidential)
    (hReceived : received) : notifiedOnTime ∧ keptConfidential :=
  (h hReceived).2

example : meetsDogReportDuties True True True True := by
  intro _
  exact ⟨trivial, trivial, trivial⟩

example : ¬ meetsDogReportDuties True True False True := by
  intro h
  exact (h trivial).2.1
```

</details>

> 第十条　养犬管理按照重点管理区和一般管理区实行分区域管理。
> 重点管理区为本市市区建成区、县（市）人民政府所在地镇（街道）建成区、乡镇人民政府所在地建成区以及其他实行城市化管理的区域。
> 一般管理区为重点管理区以外的区域。

[第 10 条 · 管理区域划分 · 查看 Lean 形式化](阜阳市养犬管理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理区域划分。所列三类建成区及其他实行城市化管理的区域划为重点管理区，其余为一般管理区。 -/
def keyDogManagementArea
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement : Bool) : Bool :=
  cityBuiltUp || countySeatBuiltUp || townshipSeatBuiltUp || otherUrbanManagement

def ordinaryDogManagementArea
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement : Bool) : Bool :=
  !keyDogManagementArea cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp otherUrbanManagement

theorem urbanManagedAreaIsNotOrdinary
    (cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp : Bool) :
    ordinaryDogManagementArea cityBuiltUp countySeatBuiltUp townshipSeatBuiltUp true = false := by
  simp [ordinaryDogManagementArea, keyDogManagementArea]

example : ordinaryDogManagementArea false false false false = true := by decide
example : ordinaryDogManagementArea false false false true = false := by decide
```

</details>

> 第二十一条　养犬人、犬只经营机构、动物诊疗机构等发现犬只患有或者疑似患有狂犬病的，应当立即向农业农村部门报告，并迅速采取隔离等控制措施，防止疫情扩散。

[第 21 条 · 发现患病或疑似犬只的报告义务 · 查看 Lean 形式化](阜阳市养犬管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发现患病或疑似犬只的报告义务。养犬人及犬只经营或动物诊疗机构等发现犬只患有或疑似狂犬病时立即向农业农村部门报告 -/
def suspectedRabiesAdministrativeReport (dogKeeper canineBusiness veterinaryClinic otherCoveredActor dogHasRabies suspectedRabies : Bool) : Bool :=
  (dogKeeper || canineBusiness || veterinaryClinic || otherCoveredActor) && (dogHasRabies || suspectedRabies)

theorem suspectedRabiesAdministrativeReportBoundary :
    suspectedRabiesAdministrativeReport true true true true true true = true ∧ suspectedRabiesAdministrativeReport true true true true false false = false := by decide

example : suspectedRabiesAdministrativeReport true true true true true true = true := by decide
example : suspectedRabiesAdministrativeReport true true true true false false = false := by decide
```

</details>

### [阜阳市城市排水与污水处理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06)

索引公布日 2017-11-20，施行日 2018-01-01。

> 第三条　城市排水与污水处理坚持尊重自然，统筹规划，配套建设，保障安全，综合利用，建管并重的原则。

[第 3 条 · 原则列举 · 查看 Lean 形式化](阜阳市城市排水与污水处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 原则列举。序号0至5依次对应尊重自然、统筹规划、配套建设、保障安全、综合利用、建管并重。 -/
def listedPrincipleRule (principle : Nat) : Bool :=
  decide (principle < 6)

theorem listedPrinciple (principle : Nat) : listedPrincipleRule principle = (decide (principle < 6)) := rfl

example : listedPrincipleRule 5 = true := by decide
example : listedPrincipleRule 6 = false := by decide
```

</details>

> 第十九条　排水户向城市排水设施排放的污水，应当符合国家和省有关标准;不符合标准的，应当进行预处理，达标后方可排放。

[第 19 条 · 达标排放 · 查看 Lean 形式化](阜阳市城市排水与污水处理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 达标排放。已符合标准的污水可排放，原先不达标须经预处理并在达标后排放。 -/
def dischargeCompliantRule (initiallyCompliant pretreated finallyCompliant : Bool) : Bool :=
  initiallyCompliant || (pretreated && finallyCompliant)

theorem dischargeCompliant (initiallyCompliant pretreated finallyCompliant : Bool) : dischargeCompliantRule initiallyCompliant pretreated finallyCompliant = (initiallyCompliant || (pretreated && finallyCompliant)) := rfl

example : dischargeCompliantRule false true true = true := by decide
example : dischargeCompliantRule false true false = false := by decide
```

</details>

> 第三十二条　维护运营单位从事管网维护、应急排水、井下及有限空间作业时，应当安排专人进行现场安全管理，设置醒目警示标志，采取有效措施避免人员坠落、车辆陷落，并及时复原检查井井盖，确保遵守操作规程，落实安全措施。
> 从事抢修和巡查的专用车辆在公安机关交通管理部门登记为工程救险车的，应当喷涂统一颜色，安装警示标志、警报器、标志灯具，并在明显位置设置“排水抢修”标志。

[第 32 条 · 现场管理人员安排 · 查看 Lean 形式化](阜阳市城市排水与污水处理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 现场管理人员安排。维护运营单位开展条文列举的作业时，应安排专人负责现场安全管理。 -/
def assignSiteManagerRule (coveredOperation dedicatedSiteManager : Bool) : Bool :=
  !coveredOperation || dedicatedSiteManager

theorem assignSiteManager (coveredOperation dedicatedSiteManager : Bool) : assignSiteManagerRule coveredOperation dedicatedSiteManager = (!coveredOperation || dedicatedSiteManager) := rfl

example : assignSiteManagerRule true true = true := by decide
example : assignSiteManagerRule true false = false := by decide
```

</details>

> 第三十三条　排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
> （一）排水重力流管网外缘两侧各三米、压力流管网外缘两侧各五米；
> （二）排水泵站泵房边缘以外三十米；
> （三）出水口、泄水口和具有调蓄功能的人工或者天然水塘边缘以外十米；
> （四）检查井边缘以外三米。
> 在安全防护区范围内，从事爆破、钻探、打桩、顶进、挖掘、取土等可能影响城市排水设施安全活动的，应当与排水设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施。

[第 33 条 · 设施保护方案 · 查看 Lean 形式化](阜阳市城市排水与污水处理条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 设施保护方案。在防护区内从事可能影响设施安全的活动，应与维护运营单位等共同制定设施保护方案。 -/
def jointProtectionPlanRule (insideProtectionArea potentiallyAffectsFacility jointPlan : Bool) : Bool :=
  !(insideProtectionArea && potentiallyAffectsFacility) || jointPlan

theorem jointProtectionPlan (insideProtectionArea potentiallyAffectsFacility jointPlan : Bool) : jointProtectionPlanRule insideProtectionArea potentiallyAffectsFacility jointPlan = (!(insideProtectionArea && potentiallyAffectsFacility) || jointPlan) := rfl

example : jointProtectionPlanRule true true true = true := by decide
example : jointProtectionPlanRule true true false = false := by decide
```

</details>

> 第四十条　本条例自2018年1月1日起施行。
> PAGE
> — 2 —

[第 40 条 · 何时开始施行 · 查看 Lean 形式化](阜阳市城市排水与污水处理条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20180101 ≤ date)

theorem commencement : inCommencementPeriod 20180101 = true ∧
    inCommencementPeriod 20171231 = false := by decide

example : inCommencementPeriod 20180101 = true := by decide
example : inCommencementPeriod 20171231 = false := by decide
```

</details>

### [阜阳市城市绿化条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c)

索引公布日 2018-06-29，施行日 2018-07-01。

> 第八条　加强城市绿化科学研究，鼓励选育与引进适应本市自然条件的植物，优化植物配置，推广生物防治病虫害技术，促进绿化科技成果的转化。
> 城市绿化建设应当优先选用本地乡土植物，注重植物多样性，形成合理的种植结构，不得栽植影响居民生活的树种。

[第 8 条 · 绿化建设选用本地植物 · 查看 Lean 形式化](阜阳市城市绿化条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 绿化建设选用本地植物。城市绿化建设应优先选用本地乡土植物。 -/
def prioritizeNativePlantsRule (urbanGreening nativePlantsPrioritized : Bool) : Bool :=
  !urbanGreening || nativePlantsPrioritized

theorem prioritizeNativePlants (urbanGreening nativePlantsPrioritized : Bool) : prioritizeNativePlantsRule urbanGreening nativePlantsPrioritized = (!urbanGreening || nativePlantsPrioritized) := rfl

example : prioritizeNativePlantsRule true true = true := by decide
example : prioritizeNativePlantsRule true false = false := by decide
```

</details>

> 第十四条　城市新区建设和旧城区改建时三百米半径内应当规划建设一处一千平方米以上的绿地，五百米半径内应当规划建设一处五千平方米以上的游园，三千米半径内应当规划建设一处综合性公园。

[第 14 条 · 新区建设和旧城区改建的绿化配置 · 查看 Lean 形式化](阜阳市城市绿化条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 新区建设和旧城区改建的绿化配置。距离单位为米，面积单位为平方米，各参数指符合相应类型的规划设施。 -/
def greenSpacePlanRule (greenDistance greenArea gardenDistance gardenArea parkDistance : Nat) : Bool :=
  decide (greenDistance ≤ 300 ∧ 1000 ≤ greenArea ∧ gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea ∧ parkDistance ≤ 3000)

theorem greenSpacePlan (greenDistance greenArea gardenDistance gardenArea parkDistance : Nat) : greenSpacePlanRule greenDistance greenArea gardenDistance gardenArea parkDistance = (decide (greenDistance ≤ 300 ∧ 1000 ≤ greenArea ∧ gardenDistance ≤ 500 ∧ 5000 ≤ gardenArea ∧ parkDistance ≤ 3000)) := rfl

example : greenSpacePlanRule 300 1000 500 5000 3000 = true := by decide
example : greenSpacePlanRule 300 999 500 5000 3000 = false := by decide
```

</details>

> 第二十七条　政府投资的城市绿地的养护，优先采取政府购买服务的方式选聘养护单位。
> 养护单位应当按照国家、省和市城市园林绿化养护有关标准和规范对城市绿地进行养护，遇有大风、暴雨、暴雪等灾害性天气时应当对树木采取应急安全防护措施。
> 占用道路进行绿化养护影响交通的，应当征得公安交通管理部门同意，公安交通管理部门应当为道路绿化养护作业提供道路交通安全保障；电力、通信等部门对有电力、通信线路的道路附属绿地的养护工作应当予以配合。

[第 27 条 · 占用道路养护的同意要求 · 查看 Lean 形式化](阜阳市城市绿化条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用道路养护的同意要求。绿化养护占道且影响交通时，应征得公安交通管理部门同意。 -/
def trafficApprovalRule (occupiesRoad affectsTraffic approved : Bool) : Bool :=
  !(occupiesRoad && affectsTraffic) || approved

theorem trafficApproval (occupiesRoad affectsTraffic approved : Bool) : trafficApprovalRule occupiesRoad affectsTraffic approved = (!(occupiesRoad && affectsTraffic) || approved) := rfl

example : trafficApprovalRule true true true = true := by decide
example : trafficApprovalRule true true false = false := by decide
```

</details>

> 第三十条　符合下列条件之一的树木，经城市绿化行政主管部门同意，应当及时砍伐更新：
> （一）因病虫害等已无法挽救或者已经死亡的；
> （二）严重妨碍交通、电力、防洪排涝、通信、建筑物以及其他设施或者人身安全，且无移植价值的；
> （三）绿化苗木已达到更新期的；
> （四）严重影响居民正常生活的。

[第 30 条 · 砍伐更新的条件 · 查看 Lean 形式化](阜阳市城市绿化条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 砍伐更新的条件。具备列明情形之一且主管部门同意时，应及时砍伐更新。 -/
def renewalRequiredRule (irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved : Bool) : Bool :=
  approved && (irrecoverableOrDead || (seriousObstruction && noTransplantValue) || renewalDue || seriousResidentialImpact)

theorem renewalRequired (irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved : Bool) : renewalRequiredRule irrecoverableOrDead seriousObstruction noTransplantValue renewalDue seriousResidentialImpact approved = (approved && (irrecoverableOrDead || (seriousObstruction && noTransplantValue) || renewalDue || seriousResidentialImpact)) := rfl

example : renewalRequiredRule false false false true false true = true := by decide
example : renewalRequiredRule false true false false false true = false := by decide
```

</details>

> 第三十七条　本条例自2016年10月1日起施行。
> PAGE
> — 2 —

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](阜阳市城市绿化条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20161001 ≤ date)

theorem commencement : inCommencementPeriod 20161001 = true ∧
    inCommencementPeriod 20160930 = false := by decide

example : inCommencementPeriod 20161001 = true := by decide
example : inCommencementPeriod 20160930 = false := by decide
```

</details>

### [阜阳市城镇燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff)

国家库镜像公布日 2020-11-02，施行日 2020-12-01。

> 第十九条　管道燃气经营企业除遵守本条例第十八条规定外，还应当遵守下列规定：
> （一）按照燃气发展规划和燃气用户需求，制定并实施中长期发展规划和年度经营计划；
> （二）履行普遍服务的义务，向社会公布管道燃气安装、改装条件；
> （三）对燃气用户设施每年至少检查两次，发现安全隐患的，应当及时处理；发现用户违反安全用气规定的，应当予以劝告，不听劝告的，应当向燃气管理、应急管理等有关部门报告；
> （四）因施工、检修等原因确需对用户进行降压或者暂停供气的，应当提前四十八小时通知燃气用户并公告；因突发事故降压或者暂停供气的，应当及时采取紧急措施，通知燃气用户并报告燃气管理部门。引起停止供气的原因消除后，应当尽快恢复供气，恢复供气前应当及时通知燃气用户，恢复供气应当在八时至二十时之间进行。

[第 19 条 · 用户设施检查 · 查看 Lean 形式化](阜阳市城镇燃气管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 2 ≤ count

def shortfall (count : Nat) : Nat := 2 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 2 := by decide
example : ¬ meetsMinimum 1 := by unfold meetsMinimum; decide
example : meetsMinimum 2 := by unfold meetsMinimum; decide
example : shortfall 3 = 0 := by decide
```

</details>

> 第三十九条　单位燃气用户使用燃气应当履行下列安全管理责任：
> （一）建立健全安全用气责任制度，制定安全用气操作规程和燃气安全事故应急处置方案；
> （二）定期组织燃气设施的相关操作人员进行安全用气教育培训；
> （三）指定专人负责燃气设施的日常安全检查，并做好检查记录，检查中发现安全事故隐患的，应当及时采取措施消除事故隐患。

[第 39 条 · 单位燃气用户使用燃气时的安全管理责任 · 查看 Lean 形式化](阜阳市城镇燃气管理条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位燃气用户使用燃气时的安全管理责任。检验责任制度、操作规程、应急处置方案、定期培训、指定专人负责日常安全检查和检查记录，并检验发现事故隐患后的及时消除。 -/
structure GasUserSafetyManagement where
  responsibilitySystem : Bool
  operatingRules : Bool
  emergencyPlan : Bool
  periodicTrainingForOperators : Bool
  designeeForRoutineSafetyChecks : Bool
  checkRecords : Bool
  hazardIdentifiedInCheck : Bool
  timelyActionToEliminateHazard : Bool

def gasUserSafetyResponsibilitiesMet (m : GasUserSafetyManagement) : Bool :=
  m.responsibilitySystem && m.operatingRules && m.emergencyPlan &&
    m.periodicTrainingForOperators && m.designeeForRoutineSafetyChecks &&
    m.checkRecords && (!m.hazardIdentifiedInCheck || m.timelyActionToEliminateHazard)

theorem identifiedHazardRequiresTimelyRemediation :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, true, false⟩ =
      false := by decide

example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, false, false⟩ =
      true := by decide
example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, true, true, true⟩ =
      true := by decide
example :
    gasUserSafetyResponsibilitiesMet ⟨true, true, true, true, true, false, false, false⟩ =
      false := by decide
```

</details>

### [阜阳市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded)

索引公布日 2021-01-04，施行日 2021-03-01。

> 第二十条　在公共环境卫生方面，重点治理下列不文明行为：
> （一）在公共场所随地吐痰、便溺，乱扔果皮、烟头、纸屑等废弃物；
> （二）随意倾倒、抛撒、堆放垃圾；
> （三）在道路、居民区或者其他公共区域焚烧、抛撒丧葬祭奠物品；
> （四）在公共建筑物、公共设施设备上乱涂乱画、乱贴乱挂小广告；
> （五）违反规定露天焚烧秸秆、落叶、垃圾等。

[第 20 条 · 第五项 · 查看 Lean 形式化](阜阳市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项。违反规定且露天焚烧所列废弃物的，属于重点治理范围。 -/
def focusBurning (violatesRules openAir listedWaste : Bool) : Bool :=
  violatesRules && openAir && listedWaste

theorem noFocusBurningWhenCompliantOrNotOpenAir
    (violatesRules openAir listedWaste : Bool)
    (h : violatesRules = false ∨ openAir = false) :
    focusBurning violatesRules openAir listedWaste = false := by
  rcases h with h | h
  · simp [focusBurning, h]
  · simp [focusBurning, h]

example : focusBurning true true true = true := by decide
example : focusBurning true false true = false := by decide
```

</details>

> 第二十八条　市、县(市、区）精神文明建设工作机构和有关部门应当建立健全道德模范、时代楷模、最美人物、身边好人、优秀志愿者等先进人物的举荐、评选、表彰奖励、帮扶礼遇等机制，广泛宣传先进人物的先进事迹和突出贡献。

[第 28 条 · 机制建设与宣传 · 查看 Lean 形式化](阜阳市文明行为促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 机制建设与宣传。适用机构应建立健全举荐等机制，并广泛宣传先进事迹和突出贡献。 -/
def meetsRoleModelDuties
    (covered nomination selection recognition support publicity : Bool) : Bool :=
  !covered || (nomination && selection && recognition && support && publicity)

theorem mechanismsAloneInsufficient (nomination selection recognition support : Bool) :
    meetsRoleModelDuties true nomination selection recognition support false = false := by
  simp [meetsRoleModelDuties]

example : meetsRoleModelDuties true true true true true true = true := by decide
example : meetsRoleModelDuties true true true true true false = false := by decide
```

</details>

### [阜阳市消防安全管理规定](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda)

索引公布日 2025-07-18，施行日 2025-10-01。

> 第十二条　设置在地上一、二层且使用面积小于一百平方米的小型经营场所，应当落实消防安全措施，配备灭火器，设置电气线路保护装置，根据需要配备绳索、软梯等逃生器材和独立式火灾报警、简易喷水灭火等消防设施。

[第 12 条 · 小型经营场所首句的适用条件 · 查看 Lean 形式化](阜阳市消防安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 小型经营场所首句的适用条件。以属于小型经营场所为前提，核对地上一层或二层以及使用面积严格小于一百平方米两项要求。面积按平方米以分子和正分母表示，仅判断首句的适用门槛。 -/
def smallPremisesCovered (smallBusiness : Bool) (aboveGroundLevel : Nat) (areaNumerator areaDenominator : Nat) : Bool :=
  smallBusiness && (aboveGroundLevel == 1 || aboveGroundLevel == 2) &&
    decide (0 < areaDenominator ∧ areaNumerator < 100 * areaDenominator)

theorem smallPremisesLimit (s : Bool) (n : Nat) :
    smallPremisesCovered s n 100 1 = false := by
  simp [smallPremisesCovered]

example : smallPremisesCovered true 2 199 2 = true := by decide
example : smallPremisesCovered true 1 100 1 = false := by decide
example : smallPremisesCovered true 3 40 1 = false := by decide
```

</details>

> 第二十一条　本规定所称电动车，是指以电池为能量来源或者辅助能量来源，将电能转化为机械能的车辆，包括电动自行车、电动摩托车以及低速电动三轮、四轮车，电动汽车除外。

[第 21 条 · 本规定所称电动车的分类 · 查看 Lean 形式化](阜阳市消防安全管理规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本规定所称电动车的分类。以电池为能量来源或辅助能量来源、将电能转为机械能的车辆纳入定义，排除电动汽车。 -/
def electricVehicle (batteryEnergy batteryAuxiliary convertsElectricity electricCar : Bool) : Bool :=
  (batteryEnergy || batteryAuxiliary) && convertsElectricity && !electricCar

theorem electricCarExcluded (batteryEnergy batteryAuxiliary convertsElectricity : Bool) :
    electricVehicle batteryEnergy batteryAuxiliary convertsElectricity true = false := by
  cases batteryEnergy <;> cases batteryAuxiliary <;> cases convertsElectricity <;> decide

example : electricVehicle false true true false = true := by decide
example : electricVehicle true false true true = false := by decide
example : electricVehicle true false false false = false := by decide
```

</details>

### [阜阳市燃放烟花爆竹和大盘香管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557)

索引公布日 2018-12-10，施行日 2019-01-01。

> 第一条　为了加强烟花爆竹和大盘香燃放管理，保障公共安全和公民人身、财产安全，减少环境污染，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和有关法律、行政法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。管理事项的目的包括公共安全、人身财产安全和减少环境污染。 -/
def statedPurposeRule (purpose : Nat) : Bool :=
  purpose == 0 || purpose == 1 || purpose == 2

theorem statedPurpose (purpose : Nat) : statedPurposeRule purpose = (purpose == 0 || purpose == 1 || purpose == 2) := rfl

example : statedPurposeRule 2 = true := by decide
example : statedPurposeRule 3 = false := by decide
```

</details>

> 第三条　本条例所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
> 本条例所称大盘香，是指利用各种可燃材料、粘合剂、添加剂等制作的整体直径超过五厘米、高度超过十厘米的盘状或者其他形状的香。

[第 3 条 · 大盘香尺寸要件 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 大盘香尺寸要件。整体直径和高度均须超过各自的界限，尺寸以毫米表示。 -/
def incenseDimensionsRule (diameter height : Nat) : Bool :=
  decide (50 < diameter ∧ 100 < height)

theorem incenseDimensions (diameter height : Nat) : incenseDimensionsRule diameter height = (decide (50 < diameter ∧ 100 < height)) := rfl

example : incenseDimensionsRule 51 101 = true := by decide
example : incenseDimensionsRule 50 101 = false := by decide
```

</details>

> 第四条　阜阳市城市总体规划中确定的中心城区及阜合现代产业园区规划范围内全年禁止燃放烟花爆竹。
> 阜阳市城市规划区范围内全年禁止燃烧大盘香。
> 市人民政府根据城乡发展需要，可以适时调整禁止燃放烟花爆竹和大盘香的区域和时间，并向社会公布。
> 各县（市、区）人民政府应当按照本地实际情况确定并公布禁止燃放烟花爆竹和大盘香的区域和时间。

[第 4 条 · 禁放区域和时间的公布 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域和时间的公布。市政府作出调整或县级政府作出确定后，应向社会公布。 -/
def publishBanScheduleRule (municipalAdjustment countyDetermination : Bool) : Bool :=
  municipalAdjustment || countyDetermination

theorem publishBanSchedule (municipalAdjustment countyDetermination : Bool) : publishBanScheduleRule municipalAdjustment countyDetermination = (municipalAdjustment || countyDetermination) := rfl

example : publishBanScheduleRule true false = true := by decide
example : publishBanScheduleRule false false = false := by decide
```

</details>

> 第五条　禁止燃放烟花爆竹区域外，下列场所全年禁止燃放烟花爆竹：
> （一）国家机关；
> （二）文物保护单位；
> （三）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
> （四）易燃易爆等危险物品生产、储存、经营单位及周边一百米范围内；
> （五）输变电设施安全保护区内；
> （六）医疗机构、养老机构、教育机构；
> （七）图书馆、档案馆、博物馆等公共文化设施；
> （八）殡仪馆、公墓等公共祭扫场所；
> （九）监狱、看守所、拘留所、戒毒所；
> （十）旅游景区、林场、公园、绿地、苗圃等重点防火区；
> （十一）商场、集贸市场、公共活动场所等人员密集地；
> （十二）市、县（市、区）人民政府规定禁止燃放烟花爆竹的其他地点。
> 禁止燃放烟花爆竹的场所，其所有权人、使用权人或者管理人应当设置禁止燃放烟花爆竹警示标识。

[第 5 条 · 场所警示标识 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所警示标识。禁止燃放场所的所有权人、使用权人或者管理人承担设置禁放警示标识的义务。 -/
def postWarningSignRule (prohibited owner userOfSite manager : Bool) : Bool :=
  prohibited && (owner || userOfSite || manager)

theorem postWarningSign (prohibited owner userOfSite manager : Bool) : postWarningSignRule prohibited owner userOfSite manager = (prohibited && (owner || userOfSite || manager)) := rfl

example : postWarningSignRule true false false true = true := by decide
example : postWarningSignRule false true false false = false := by decide
```

</details>

> 第六条　重污染天气预警期间，本市行政区域内全面禁止燃放烟花爆竹和大盘香。
> 市人民政府应当通过多种形式及时发布重污染天气预警，提示市民在此期间禁止燃放烟花爆竹和大盘香。

[第 6 条 · 重污染天气预警发布 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重污染天气预警发布。出现重污染天气预警时，市政府应及时发布并提示禁放。 -/
def publishWarningRule (heavyPollutionWarning timelyPublication publicReminder : Bool) : Bool :=
  !heavyPollutionWarning || (timelyPublication && publicReminder)

theorem publishWarning (heavyPollutionWarning timelyPublication publicReminder : Bool) : publishWarningRule heavyPollutionWarning timelyPublication publicReminder = (!heavyPollutionWarning || (timelyPublication && publicReminder)) := rfl

example : publishWarningRule true true true = true := by decide
example : publishWarningRule true true false = false := by decide
```

</details>

> 第十条　各级人民政府及其有关部门，村（居）民委员会，企事业单位、社会团体应当开展烟花爆竹和大盘香燃放管理的宣传。
> 广播、电视、报刊、网络等媒体应当开展烟花爆竹和大盘香燃放管理及移风易俗的公益宣传。
> 学校和未成年人的监护人应当加强对学生、未成年人燃放烟花爆竹和大盘香的安全教育和监管。

[第 10 条 · 媒体公益宣传 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 媒体公益宣传。所列媒体应开展燃放管理及移风易俗的公益宣传。 -/
def mediaPublicityRule (coveredMedia managementPublicity customReformPublicity : Bool) : Bool :=
  !coveredMedia || (managementPublicity && customReformPublicity)

theorem mediaPublicity (coveredMedia managementPublicity customReformPublicity : Bool) : mediaPublicityRule coveredMedia managementPublicity customReformPublicity = (!coveredMedia || (managementPublicity && customReformPublicity)) := rfl

example : mediaPublicityRule true true true = true := by decide
example : mediaPublicityRule true true false = false := by decide
```

</details>

> 第十二条　举办焰火晚会以及其他大型焰火燃放活动，适用相关法律、法规的规定。

[第 12 条 · 相关法律法规适用 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关法律法规适用。焰火晚会和其他大型焰火燃放活动转由相关规定调整。 -/
def externalRulesApplyRule (fireworksShow otherLargeEvent : Bool) : Bool :=
  fireworksShow || otherLargeEvent

theorem externalRulesApply (fireworksShow otherLargeEvent : Bool) : externalRulesApplyRule fireworksShow otherLargeEvent = (fireworksShow || otherLargeEvent) := rfl

example : externalRulesApplyRule false true = true := by decide
example : externalRulesApplyRule false false = false := by decide
```

</details>

> 第十三条　在禁止燃放烟花爆竹和大盘香的区域，不得设置烟花爆竹和大盘香销售网点，不得销售烟花爆竹和大盘香。

[第 13 条 · 禁放区域的销售限制 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放区域的销售限制。在禁放区域，所涉商品的销售网点和销售行为都受到禁止。 -/
def retailComplianceRule (prohibitedArea hasOutlet sellsProducts : Bool) : Bool :=
  !prohibitedArea || (!hasOutlet && !sellsProducts)

theorem retailCompliance (prohibitedArea hasOutlet sellsProducts : Bool) : retailComplianceRule prohibitedArea hasOutlet sellsProducts = (!prohibitedArea || (!hasOutlet && !sellsProducts)) := rfl

example : retailComplianceRule true false false = true := by decide
example : retailComplianceRule true false true = false := by decide
```

</details>

> 第二十条　本条例自2019年1月1日起施行。
> PAGE
> — 2 —

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20190101 ≤ date)

theorem commencement : inCommencementPeriod 20190101 = true ∧
    inCommencementPeriod 20181231 = false := by decide

example : inCommencementPeriod 20190101 = true := by decide
example : inCommencementPeriod 20181231 = false := by decide
```

</details>

### [阜阳市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第二十一条　生活垃圾分类管理实行责任人制度。责任人按照下列规定确定：
> （一）实行物业管理的住宅小区，物业服务企业为责任人；未实行物业管理的住宅小区，所在地社区居民委员会为责任人；
> （二）机场、车站、码头、旅游景点、公园等公共场所，经营管理者为责任人；
> （三）商场、集贸市场、超市、饭店、展览展销等经营场所，经营管理者为责任人；
> （四）机关、部队、企业事业单位、社会团体以及其他组织的办公或者生产经营场所，单位为责任人；
> （五）建设工地的施工现场，施工单位为责任人；待建地块，业主为责任人；
> （六）河湖水面及其管理范围，管理单位为责任人；
> （七）城市道路、公路及其附属设施，管理单位为责任人；
> （八）农村居住区，所在地村民委员会为责任人。
> 按照前款规定不能确定生活垃圾分类管理责任人的，所在地乡镇人民政府或者街道办事处为责任人。

[第 21 条 · 住宅小区与兜底的分类管理责任人 · 查看 Lean 形式化](阜阳市生活垃圾管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区与兜底的分类管理责任人。实行物业管理的小区由物业服务企业负责，未实行物业管理的由所在地社区居民委员会负责。按第一款不能确定的，由所在地乡镇人民政府或者街道办事处负责 -/
inductive WasteManager where
  | propertyEnterprise | residentsCommittee | townshipOrSubdistrict
  deriving DecidableEq

def districtWasteManager (hasPropertyManagement : Bool) : WasteManager :=
  if hasPropertyManagement then .propertyEnterprise else .residentsCommittee

def wasteManagerWithFallback (primary : Option WasteManager) : WasteManager :=
  primary.getD .townshipOrSubdistrict

theorem residentialDistrictUsesPrimaryManager (hasPropertyManagement : Bool) :
    wasteManagerWithFallback (some (districtWasteManager hasPropertyManagement)) =
      districtWasteManager hasPropertyManagement := rfl

example : wasteManagerWithFallback (some (districtWasteManager true)) = .propertyEnterprise := rfl
example : wasteManagerWithFallback (some (districtWasteManager false)) = .residentsCommittee := rfl
example : wasteManagerWithFallback none = .townshipOrSubdistrict := rfl
example : wasteManagerWithFallback (some (districtWasteManager false)) ≠ .townshipOrSubdistrict := by decide
```

</details>

> 第二十四条　物业服务企业以及业主可就生活垃圾分类投放的要求以及不按要求投放的责任等内容进行约定。

[第 24 条 · 物业服务企业与业主之间的生活垃圾分类投放约定 · 查看 Lean 形式化](阜阳市生活垃圾管理条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业服务企业与业主之间的生活垃圾分类投放约定。双方可以约定分类投放的要求，也可以约定不按要求投放的责任。这里检验本条所列主体和约定事项。 -/
inductive WasteAgreementTopic where
  | sortingRequirements
  | responsibilityForNoncompliance
  | other
  deriving DecidableEq

def wasteAgreementCovered (hasPropertyServiceEnterprise hasOwners : Bool)
    (topic : WasteAgreementTopic) : Bool :=
  hasPropertyServiceEnterprise && hasOwners && (topic != .other)

theorem ownersMayAgreeOnMisplacementResponsibility :
    wasteAgreementCovered true true .responsibilityForNoncompliance = true := by decide

example : wasteAgreementCovered true true .sortingRequirements = true := by decide
example : wasteAgreementCovered true false .responsibilityForNoncompliance = false := by decide
```

</details>

### [阜阳市电梯安全管理规定](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3)

索引公布日 2024-10-14，施行日 2024-12-01。

> 第二条　本规定适用于本市行政区域内电梯安全管理活动。
> 本规定所称电梯，是指按照国家规定的特种设备目录确定的载人（货）电梯、自动扶梯、自动人行道等。非公共场所安装且仅供单一家庭自用的电梯除外。

[第 2 条 · 电梯管理规定的适用范围 · 查看 Lean 形式化](阜阳市电梯安全管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 电梯管理规定的适用范围。市域内目录设备纳入范围，非公共场所安装且只供单个家庭自用时除外。 -/
def equipmentInScopeRule (inCity listed nonpublic singleHousehold : Bool) : Bool :=
  inCity && listed && !(nonpublic && singleHousehold)

theorem equipmentInScope (inCity listed nonpublic singleHousehold : Bool) : equipmentInScopeRule inCity listed nonpublic singleHousehold = (inCity && listed && !(nonpublic && singleHousehold)) := rfl

example : equipmentInScopeRule true true true false = true := by decide
example : equipmentInScopeRule true true true true = false := by decide
```

</details>

### [阜阳市饮用水水源保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65)

索引公布日 2026-08-03，施行日 2026-08-15。

> 第十九条　在地下水饮用水水源保护区内，从事生产经营、开发建设和其他活动，应当采取防护措施，维持地下水合理水位，防止地下水体污染，并遵守下列规定：
> （一）人工回灌补给地下水，不得恶化地下水水质；
> （二）农田灌溉水的水质，应当符合国家标准；
> （三）兴建地下工程设施或者进行地下勘探、采矿等活动，应当采取防止地下水污染的措施；
> （四）对地下水饮用水水源保护区内停止使用的取水口，有关单位应当及时封闭；
> （五）禁止利用高压水井、渗井、渗坑、矿井、矿坑、裂隙等排放、倾倒含有毒污染物的废水、含病原体的污水和其他废弃物；
> （六）禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物；
> （七）禁止修建、铺设输送污水的渠道、管道或者输油管道通过一级保护区；
> （八）法律、法规和国家其他有关规定。

[第 19 条 · 地下水饮用水水源保护区内活动的一般义务及第一至四、七、八项 · 查看 Lean 形式化](阜阳市饮用水水源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下水饮用水水源保护区内活动的一般义务及第一至四、七、八项。在保护区内开展活动须采取防护措施、维持合理水位、防止地下水污染。回灌、灌溉、地下工程等活动以及停用取水口分别触发对应义务。新建污水输送设施或输油管道不得穿越一级保护区，并须符合其他适用规定。 -/
structure GroundwaterProtectionFacts where
  inProtectionZone : Bool
  hasProtectiveMeasures : Bool
  maintainsReasonableWaterLevel : Bool
  preventsPollution : Bool
  rechargeWorsensQuality : Bool
  irrigationWaterViolatesNationalStandard : Bool
  undergroundWorkLacksPollutionPrecautions : Bool
  retiredIntakeNotTimelyClosed : Bool
  prohibitedNewConveyanceCrossesPrimaryZone : Bool
  satisfiesOtherApplicableRules : Bool

def groundwaterProtectionRequirements (facts : GroundwaterProtectionFacts) : Bool :=
  !facts.inProtectionZone ||
    (facts.hasProtectiveMeasures && facts.maintainsReasonableWaterLevel &&
     facts.preventsPollution && !facts.rechargeWorsensQuality &&
     !facts.irrigationWaterViolatesNationalStandard &&
     !facts.undergroundWorkLacksPollutionPrecautions &&
     !facts.retiredIntakeNotTimelyClosed &&
     !facts.prohibitedNewConveyanceCrossesPrimaryZone && facts.satisfiesOtherApplicableRules)

theorem unclosedIntakeFailsRequirements (facts : GroundwaterProtectionFacts)
    (inZone : facts.inProtectionZone = true)
    (notClosed : facts.retiredIntakeNotTimelyClosed = true) :
    groundwaterProtectionRequirements facts = false := by
  simp [groundwaterProtectionRequirements, inZone, notClosed]

example : groundwaterProtectionRequirements
    ⟨true, true, true, true, false, false, false, false, false, true⟩ = true := by decide
example : groundwaterProtectionRequirements
    ⟨true, true, true, true, false, false, false, false, true, true⟩ = false := by decide
```

</details>

### [阜阳市非物质文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36)

索引公布日 2025-12-03。

> 第二十一条　本条例自2026年1月1日起施行。

[第 21 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [阜阳市人民代表大会及其常务委员会立法程序规定](原文/阜阳市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf) | 34 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [2](阜阳市人民代表大会及其常务委员会立法程序规定.lean#L11) · [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 13 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 14 条 · 决定审批主体](条文补录2201.lean#L25) · [第 15 条 · 过半数](条文补录101.lean#L13) · [第 16 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L28) · [第 18 条 · 过半数](条文补录101.lean#L26) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 报告报送要求](条文补录2401.lean#L24) · [21](阜阳市人民代表大会及其常务委员会立法程序规定.lean#L37) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 25 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 26 条 · 期限余量](数值规则.lean#L11) · [第 27 条 · 日数余量](条文补录001.lean#L14) · [第 28 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 29 条 · 决定审批主体](条文补录2201.lean#L38) · [第 30 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 31 条 · 过半数](条文补录101.lean#L42) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 33 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 34 条 · 何时开始施行](条文补录001.lean#L28) |
| [阜阳市优化营商环境条例](原文/阜阳市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L35) · [第 5 条 · 层级履行核对](条文补录4701.lean#L13) · [第 6 条 · 并列两项任务](条文补录1101.lean#L13) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L41) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 13 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 16 条 · 并列四项任务](条文补录1101.lean#L26) · [第 17 条 · 并列四项任务](条文补录1101.lean#L39) · [第 18 条 · 并列三项任务](条文补录1101.lean#L52) · [第 19 条 · 并列五项任务](条文补录1101.lean#L65) · [第 20 条 · 并列两项任务](条文补录1101.lean#L78) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 22 条 · 支持事项](条文补录1501.lean#L12) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 并列两项任务](条文补录1101.lean#L91) · [27](阜阳市优化营商环境条例.lean#L11) · [第 28 条 · 健全或完善事项](条文补录1601.lean#L25) · [第 29 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 30 条 · 层级履行核对](条文补录4701.lean#L28) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L13) · [33](阜阳市优化营商环境条例.lean#L78) · [第 34 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 35 条 · 义务](行为规范001.lean#L39) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L43) · [第 38 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [39](阜阳市优化营商环境条例.lean#L32) · [第 40 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 41 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 43 条 · 加强工作](条文补录1701.lean#L25) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 45 条 · 分句条件义务](条文补录601.lean#L14) · [第 46 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [47](阜阳市优化营商环境条例.lean#L50) · [第 48 条 · 分句条件义务](条文补录601.lean#L27) · [第 49 条 · 及时办理](条文补录1201.lean#L13) · [第 50 条 · 何时开始施行](条文补录001.lean#L41) |
| [阜阳市住宅小区物业管理条例](原文/阜阳市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 分项义务](条文补录301.lean#L46) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 7 条 · 分项义务](条文补录301.lean#L71) · [8](阜阳市住宅小区物业管理条例.lean#L11) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 10 条 · 日数余量](条文补录001.lean#L54) · [第 11 条 · 办理管理主体](条文补录2201.lean#L51) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [15](阜阳市住宅小区物业管理条例.lean#L29) · [第 16 条 · 日数余量](条文补录001.lean#L68) · [第 17 条 · 分项禁止](条文补录301.lean#L94) · [第 18 条 · 任一情形](条文补录001.lean#L92) · [第 19 条 · 期限余量](数值规则.lean#L24) · [第 20 条 · 数量上限](条文补录101.lean#L55) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L50) · [第 23 条 · 分句条件义务](条文补录601.lean#L40) · [第 24 条 · 鼓励事项](条文补录1501.lean#L40) · [第 25 条 · 分项义务](条文补录301.lean#L119) · [第 26 条 · 禁止行为](条文补录001.lean#L108) · [第 27 条 · 条件义务](条文补录401.lean#L80) · [第 28 条 · 首项核对办理要求](条文补录17501.lean#L12) · [第 29 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L54) · [第 31 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 32 条 · 分项禁止](条文补录301.lean#L142) · [第 33 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 34 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 36 条 · 限期指令核对](条文补录2601.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L133) · [第 38 条 · 限期指令核对](条文补录2601.lean#L26) · [第 39 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 40 条 · 法律法规转致](条文补录1001.lean#L13) · [第 41 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 42 条 · 何时开始施行](条文补录001.lean#L146) |
| [阜阳市养犬管理条例](原文/阜阳市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录14203.lean#L11) · [第 3 条 · 原则适用核对](条文补录3801.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 7 条 · 义务](行为规范001.lean#L61) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [9](阜阳市养犬管理条例.lean#L11) · [10](阜阳市养犬管理条例.lean#L34) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 13 条 · 全部条件](条文补录001.lean#L159) · [第 14 条 · 全部条件](条文补录001.lean#L176) · [第 15 条 · 工作日数余量](条文补录001.lean#L193) · [第 16 条 · 期限余量](数值规则.lean#L39) · [第 17 条 · 禁止行为](条文补录001.lean#L208) · [第 18 条 · 分项义务](条文补录301.lean#L173) · [第 19 条 · 条件义务](条文补录401.lean#L93) · [第 20 条 · 条件义务](条文补录401.lean#L106) · [21](阜阳市养犬管理条例.lean#L67) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 23 条 · 层级履行核对](条文补录4701.lean#L43) · [第 24 条 · 数量下限](条文补录101.lean#L67) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 26 条 · 分项义务](条文补录301.lean#L194) · [第 27 条 · 任一情形](条文补录001.lean#L228) · [第 28 条 · 任一情形](条文补录001.lean#L246) · [第 29 条 · 罚款区间](条文补录001.lean#L262) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 31 条 · 法律法规转致](条文补录1001.lean#L39) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 33 条 · 何时开始施行](条文补录14201.lean#L14) |
| [阜阳市城市排水与污水处理条例](原文/阜阳市城市排水与污水处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [3](阜阳市城市排水与污水处理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 7 条 · 义务](行为规范001.lean#L106) · [第 8 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 9 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 10 条 · 条件义务](条文补录401.lean#L132) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L145) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 15 条 · 阶段义务](条文补录501.lean#L54) · [第 16 条 · 通知告知要求](条文补录2401.lean#L37) · [第 17 条 · 期限余量](数值规则.lean#L84) · [第 18 条 · 条件义务](条文补录401.lean#L158) · [19](阜阳市城市排水与污水处理条例.lean#L24) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 22 条 · 义务](行为规范001.lean#L110) · [第 23 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 24 条 · 任一情形](条文补录001.lean#L400) · [第 25 条 · 办理管理主体](条文补录2201.lean#L77) · [第 26 条 · 办理管理主体](条文补录2201.lean#L90) · [第 27 条 · 办理管理主体](条文补录2201.lean#L103) · [第 28 条 · 义务](行为规范001.lean#L114) · [第 29 条 · 义务](行为规范001.lean#L118) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L131) · [32](阜阳市城市排水与污水处理条例.lean#L37) · [33](阜阳市城市排水与污水处理条例.lean#L51) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 35 条 · 罚款区间](条文补录001.lean#L417) · [第 36 条 · 罚款区间](条文补录001.lean#L430) · [第 37 条 · 罚款区间](条文补录001.lean#L443) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 39 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [40](阜阳市城市排水与污水处理条例.lean#L69) |
| [阜阳市城市绿化条例](原文/阜阳市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164cb6c9845071c) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 7 条 · 主体许可行为](条文补录901.lean#L12) · [8](阜阳市城市绿化条例.lean#L11) · [第 9 条 · 并列义务](条文补录401.lean#L171) · [第 10 条 · 会同职责核对](条文补录2801.lean#L13) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 13 条 · 比例下限](条文补录101.lean#L81) · [14](阜阳市城市绿化条例.lean#L25) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 比例下限](条文补录101.lean#L100) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 条件禁令分支核对](条文补录3701.lean#L54) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 22 条 · 义务](行为规范001.lean#L125) · [第 23 条 · 阶段义务](条文补录501.lean#L80) · [第 24 条 · 工作日数余量](条文补录001.lean#L456) · [第 25 条 · 阶段义务](条文补录501.lean#L93) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [27](阜阳市城市绿化条例.lean#L38) · [第 28 条 · 禁止](行为规范001.lean#L129) · [第 29 条 · 条件义务](条文补录401.lean#L197) · [30](阜阳市城市绿化条例.lean#L53) · [第 31 条 · 禁止行为](条文补录001.lean#L469) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 33 条 · 罚款区间](数值规则.lean#L104) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [37](阜阳市城市绿化条例.lean#L70) |
| [阜阳市城镇燃气管理条例](原文/阜阳市城镇燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 加强工作](条文补录1701.lean#L116) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 加强工作](条文补录1701.lean#L129) · [第 6 条 · 并列三项任务](条文补录1101.lean#L182) · [第 7 条 · 会同办理](条文补录1201.lean#L65) · [第 8 条 · 事后履责分支核对](条文补录3701.lean#L68) · [第 9 条 · 规定要求核对](条文补录1401.lean#L39) · [第 10 条 · 日数余量](条文补录001.lean#L490) · [第 11 条 · 并列三项任务](条文补录1101.lean#L195) · [第 12 条 · 组织活动](条文补录1701.lean#L142) · [第 13 条 · 会同办理](条文补录1201.lean#L78) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 条件义务](条文补录401.lean#L210) · [第 16 条 · 义务](行为规范001.lean#L136) · [第 17 条 · 条件禁止](条文补录401.lean#L223) · [第 18 条 · 分项义务](条文补录301.lean#L214) · [19](阜阳市城镇燃气管理条例.lean#L12) · [第 20 条 · 指定主体实际经办的核对](条文补录14802.lean#L10) · [第 21 条 · 禁止行为](条文补录001.lean#L503) · [第 22 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L11) · [第 26 条 · 阶段义务](条文补录501.lean#L106) · [第 27 条 · 工作日数余量](条文补录001.lean#L526) · [第 28 条 · 禁止行为](条文补录001.lean#L541) · [第 29 条 · 分项义务](条文补录301.lean#L234) · [第 30 条 · 标准规范核对](条文补录1401.lean#L52) · [第 31 条 · 并列三项任务](条文补录1101.lean#L208) · [第 32 条 · 立即办理](条文补录1201.lean#L91) · [第 33 条 · 并列义务](条文补录401.lean#L236) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 35 条 · 日数余量](条文补录001.lean#L562) · [第 36 条 · 义务](行为规范001.lean#L140) · [第 37 条 · 义务](行为规范001.lean#L144) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [39](阜阳市城镇燃气管理条例.lean#L45) · [第 40 条 · 鼓励事项](条文补录1501.lean#L54) · [第 41 条 · 罚款区间](条文补录001.lean#L577) · [第 42 条 · 罚款区间](条文补录001.lean#L590) · [第 43 条 · 罚款区间](条文补录001.lean#L603) · [第 44 条 · 罚款区间](条文补录001.lean#L617) · [第 45 条 · 登记备案要求](条文补录2401.lean#L50) · [第 46 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 47 条 · 法律法规转致](条文补录1001.lean#L143) · [第 48 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 49 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 50 条 · 何时开始施行](条文补录14201.lean#L42) |
| [阜阳市文明行为促进条例](原文/阜阳市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d867cda5ded) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L252) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 10 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 12 条 · 逐项履行核对](条文补录4301.lean#L44) · [第 13 条 · 逐项履行核对](条文补录4301.lean#L60) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 16 条 · 义务](行为规范001.lean#L20) · [第 17 条 · 义务](行为规范001.lean#L24) · [第 18 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [20](阜阳市文明行为促进条例.lean#L11) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 22 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 23 条 · 列举事项的分项归属](条文补录14202.lean#L12) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 27 条 · 组织开展活动](条文补录1701.lean#L155) · [28](阜阳市文明行为促进条例.lean#L35) · [第 29 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 30 条 · 义务](行为规范001.lean#L28) · [第 31 条 · 鼓励事项](条文补录1501.lean#L82) · [第 32 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 33 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 34 条 · 办理程度核对](条文补录2501.lean#L65) · [第 35 条 · 行使条件与完整事项](条文补录2101.lean#L25) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 37 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 38 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L28) · [第 39 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 40 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [第 41 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 43 条 · 何时开始施行](条文补录14201.lean#L56) |
| [阜阳市消防安全管理规定](原文/阜阳市消防安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L269) · [第 3 条 · 并列两项任务](条文补录1101.lean#L221) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 条件义务](条文补录401.lean#L249) · [第 6 条 · 办理管理主体](条文补录2201.lean#L116) · [第 7 条 · 并列三项任务](条文补录1101.lean#L234) · [第 8 条 · 条件义务](条文补录401.lean#L262) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 10 条 · 依指定依据办理](条文补录1201.lean#L104) · [第 11 条 · 明示并列义务同案核对](条文补录14801.lean#L11) · [12](阜阳市消防安全管理规定.lean#L11) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 15 条 · 推进职责核对](条文补录2801.lean#L26) · [第 16 条 · 鼓励事项](条文补录1501.lean#L96) · [第 17 条 · 罚款区间](数值规则.lean#L126) · [第 18 条 · 提前量](条文补录101.lean#L113) · [第 19 条 · 办理管理主体](条文补录2201.lean#L129) · [第 20 条 · 法律法规转致](条文补录1001.lean#L169) · [21](阜阳市消防安全管理规定.lean#L28) · [第 22 条 · 何时开始施行](条文补录001.lean#L639) |
| [阜阳市燃放烟花爆竹和大盘香管理条例](原文/阜阳市燃放烟花爆竹和大盘香管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e3120df34557) | 20 | [1](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [3](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L24) · [4](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L38) · [5](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L54) · [6](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L80) · [第 7 条 · 并列两项任务](条文补录1101.lean#L247) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 9 条 · 村居委员会职责](条文补录701.lean#L66) · [10](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L94) · [第 11 条 · 分项义务](条文补录301.lean#L301) · [12](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L109) · [13](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L122) · [第 14 条 · 工作日数余量](条文补录001.lean#L652) · [第 15 条 · 罚款区间](条文补录001.lean#L667) · [第 16 条 · 罚款区间](条文补录001.lean#L682) · [第 17 条 · 罚款区间](数值规则.lean#L141) · [第 18 条 · 任一情形](条文补录001.lean#L696) · [第 19 条 · 处罚转致核对](条文补录3301.lean#L12) · [20](阜阳市燃放烟花爆竹和大盘香管理条例.lean#L135) |
| [阜阳市生活垃圾管理条例](原文/阜阳市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L319) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 6 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 8 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 10 条 · 组织活动](条文补录1701.lean#L168) · [第 11 条 · 阶段义务](条文补录501.lean#L119) · [第 12 条 · 标准规范核对](条文补录1401.lean#L65) · [第 13 条 · 条件禁止](条文补录401.lean#L275) · [第 14 条 · 清单义务适用](条文补录2001.lean#L27) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L10) · [第 16 条 · 禁止](行为规范001.lean#L151) · [第 17 条 · 明示途径核对](条文补录2701.lean#L77) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [21](阜阳市生活垃圾管理条例.lean#L11) · [第 22 条 · 分项义务](条文补录301.lean#L337) · [第 23 条 · 分项义务](条文补录301.lean#L357) · [24](阜阳市生活垃圾管理条例.lean#L54) · [第 25 条 · 条件禁止](条文补录401.lean#L288) · [第 26 条 · 义务](行为规范001.lean#L155) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 28 条 · 分项义务](条文补录301.lean#L376) · [第 29 条 · 分项义务](条文补录301.lean#L394) · [第 30 条 · 义务](行为规范001.lean#L159) · [第 31 条 · 义务](行为规范001.lean#L163) · [第 32 条 · 义务](行为规范001.lean#L167) · [第 33 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 34 条 · 义务](行为规范001.lean#L171) · [第 35 条 · 义务](行为规范001.lean#L175) · [第 36 条 · 罚款区间](条文补录001.lean#L716) · [第 37 条 · 罚款区间](条文补录001.lean#L729) · [第 38 条 · 罚款区间](条文补录001.lean#L742) · [第 39 条 · 罚款区间](数值规则.lean#L154) · [第 40 条 · 罚款区间](条文补录001.lean#L755) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 42 条 · 法律法规转致](条文补录1001.lean#L195) · [第 43 条 · 何时开始施行](条文补录14201.lean#L70) |
| [阜阳市电梯安全管理规定](原文/阜阳市电梯安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d67ee7501b3) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [2](阜阳市电梯安全管理规定.lean#L11) · [第 3 条 · 并列两项任务](条文补录1101.lean#L260) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 明示途径核对](条文补录2701.lean#L90) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L182) · [第 8 条 · 义务](行为规范001.lean#L186) · [第 9 条 · 数量下限](条文补录101.lean#L124) · [第 10 条 · 并列行为核对](条文补录2301.lean#L40) · [第 11 条 · 分句条件义务](条文补录601.lean#L144) · [第 12 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 13 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 14 条 · 罚款区间](条文补录001.lean#L768) · [第 15 条 · 分项禁止](条文补录301.lean#L416) · [第 16 条 · 罚款区间](数值规则.lean#L167) · [第 17 条 · 任一情形](条文补录001.lean#L794) · [第 18 条 · 组织职责核对](条文补录2801.lean#L39) · [第 19 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 20 条 · 法律法规转致](条文补录1001.lean#L208) · [第 21 条 · 何时开始施行](条文补录001.lean#L812) |
| [阜阳市饮用水水源保护条例](原文/阜阳市饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551f7ab2e65) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L475) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 6 条 · 职责分工事项](条文补录801.lean#L131) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 加强工作](条文补录1701.lean#L181) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 14 条 · 普遍禁止](条文补录701.lean#L105) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L40) · [第 16 条 · 分项禁止](条文补录301.lean#L492) · [第 17 条 · 分项禁止](条文补录301.lean#L514) · [第 18 条 · 分项禁止](条文补录301.lean#L537) · [19](阜阳市饮用水水源保护条例.lean#L11) · [第 20 条 · 加强工作](条文补录1701.lean#L194) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 22 条 · 层级履行核对](条文补录4701.lean#L73) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 24 条 · 组织活动](条文补录1701.lean#L207) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [第 26 条 · 分工和事项分别核对](条文补录15001.lean#L10) · [第 27 条 · 义务](行为规范001.lean#L208) · [第 28 条 · 并列三项任务](条文补录1101.lean#L273) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 30 条 · 罚款区间](条文补录001.lean#L838) · [第 31 条 · 罚款区间](数值规则.lean#L201) · [第 32 条 · 罚款区间](条文补录001.lean#L851) · [第 33 条 · 罚款区间](条文补录001.lean#L864) · [第 34 条 · 罚款区间](条文补录001.lean#L877) · [第 35 条 · 罚款区间](条文补录001.lean#L890) · [第 36 条 · 罚款区间](条文补录001.lean#L904) · [第 37 条 · 任一情形](条文补录001.lean#L921) · [第 38 条 · 法律法规转致](条文补录1001.lean#L234) · [第 39 条 · 何时开始施行](条文补录14401.lean#L28) |
| [阜阳市地下水保护条例](原文/阜阳市地下水保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085512b852e5e) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 6 条 · 并列两项任务](条文补录1101.lean#L104) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 10 条 · 会同办理](条文补录1201.lean#L39) · [第 11 条 · 决定审批主体](条文补录2201.lean#L64) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 13 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L53) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L15) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 18 条 · 并列五项任务](条文补录1101.lean#L117) · [第 19 条 · 制定文件](条文补录1601.lean#L64) · [第 20 条 · 并列五项任务](条文补录1101.lean#L130) · [第 21 条 · 制定文件](条文补录1601.lean#L77) · [第 22 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 23 条 · 阶段义务](条文补录501.lean#L28) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 25 条 · 并列两项任务](条文补录1101.lean#L143) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L66) · [第 28 条 · 并列义务](条文补录401.lean#L119) · [第 29 条 · 并列两项任务](条文补录1101.lean#L156) · [第 30 条 · 义务](行为规范001.lean#L68) · [第 31 条 · 任一情形](条文补录001.lean#L275) · [第 32 条 · 罚款区间](条文补录001.lean#L296) · [第 33 条 · 罚款区间](数值规则.lean#L56) · [第 34 条 · 任一情形](条文补录001.lean#L309) · [第 35 条 · 罚款区间](条文补录001.lean#L325) · [第 36 条 · 同版引款前件](条文补录10201.lean#L12) · [第 37 条 · 罚款区间](条文补录001.lean#L338) · [第 38 条 · 罚款区间](条文补录001.lean#L351) · [第 39 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 40 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 41 条 · 何时开始施行](条文补录14201.lean#L28) |
| [阜阳市城市市容和环境卫生管理条例](原文/阜阳市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08551b85e2e61) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 并列三项任务](条文补录1101.lean#L169) · [第 6 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 编制文件](条文补录1601.lean#L90) · [第 8 条 · 参照事件与行动次序核对](条文补录8201.lean#L11) · [第 9 条 · 义务与禁止](条文补录601.lean#L79) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 12 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 13 条 · 义务](行为规范001.lean#L75) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 16 条 · 义务](行为规范001.lean#L79) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 周期办理](条文补录1201.lean#L52) · [第 19 条 · 层级履行核对](条文补录4701.lean#L58) · [第 20 条 · 标准规范核对](条文补录1401.lean#L26) · [第 21 条 · 两项禁止](条文补录601.lean#L92) · [第 22 条 · 分句条件义务](条文补录601.lean#L105) · [第 23 条 · 禁止](行为规范001.lean#L83) · [第 24 条 · 禁止](行为规范001.lean#L87) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 27 条 · 禁止](行为规范001.lean#L91) · [第 28 条 · 办理程度核对](条文补录2501.lean#L39) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 30 条 · 清单义务适用](条文补录2001.lean#L13) · [第 31 条 · 两项禁止](条文补录601.lean#L118) · [第 32 条 · 并列行为核对](条文补录2301.lean#L26) · [第 33 条 · 逐项履行和适用性核对](条文补录7901.lean#L28) · [第 34 条 · 义务](行为规范001.lean#L95) · [第 35 条 · 义务](行为规范001.lean#L99) · [第 36 条 · 阶段义务](条文补录501.lean#L41) · [第 37 条 · 禁止事项明示除外核对](条文补录8601.lean#L29) · [第 38 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 39 条 · 任一情形](条文补录001.lean#L365) · [第 40 条 · 罚款区间](条文补录001.lean#L382) · [第 41 条 · 罚款区间](数值规则.lean#L69) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 45 条 · 法律法规转致](条文补录1001.lean#L78) · [第 46 条 · 何时开始施行](条文补录14401.lean#L14) |
| [阜阳市非物质文化遗产保护条例](原文/阜阳市非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba07154594c36) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L443) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 4 条 · 建立或设立事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L193) · [第 8 条 · 条件禁止](条文补录401.lean#L301) · [第 9 条 · 逐项履行核对](条文补录4301.lean#L76) · [第 10 条 · 并列行为核对](条文补录2301.lean#L54) · [第 11 条 · 义务](行为规范001.lean#L197) · [第 12 条 · 鼓励事项](条文补录1501.lean#L110) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 鼓励事项](条文补录1501.lean#L124) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 18 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 19 条 · 依法履行事项核对](条文补录5501.lean#L26) · [第 20 条 · 法律法规转致](条文补录1001.lean#L221) · [21](施行日期.lean#L1) |
| [阜阳市餐饮服务从业人员佩戴口罩规定](原文/阜阳市餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f6f03911ebe) | 9 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L459) · [第 3 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 分句条件义务](条文补录601.lean#L157) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 8 条 · 罚款区间](数值规则.lean#L188) · [第 9 条 · 何时开始施行](条文补录001.lean#L825) |
| [阜阳市停车场建设与管理条例](原文/阜阳市停车场建设与管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fa1f5bc3622) | 待核 | [原文第 37 行](原文/阜阳市停车场建设与管理条例.md?plain=1#L37) · [节选 · 适用范围](条文节选.lean#L8) |

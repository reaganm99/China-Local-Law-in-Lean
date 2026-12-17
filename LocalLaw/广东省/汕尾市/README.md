# 汕尾市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 24 件**　共归档 24 件，其中 2 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 868 / 868 个可计条号，其中 846 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [汕尾市乡村振兴示范带条例](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28)

索引公布日 2023-12-29，施行日 2024-02-01。

> 第一条　为了实施乡村振兴战略，推进“百县千镇万村高质量发展工程”促进城乡区域协调发展，提高乡村振兴示范带建设成效，发挥引领辐射作用，推动连带成片、连片示范、全域提升，根据《中华人民共和国乡村振兴促进法》等有关法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的示范带建设 · 查看 Lean 形式化](汕尾市乡村振兴示范带条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的示范带建设。本条例以提高示范带建设成效和发挥引领辐射作用为目的。 -/
def coversBeltAims (improvement reach : Bool) : Bool :=
  improvement && reach
theorem noReachOmitsSelectedAim (improvement : Bool) : coversBeltAims improvement false = false := by
  cases improvement <;> rfl
example : coversBeltAims true true = true := by decide
example : coversBeltAims true false = false := by decide
```

</details>

> 第十五条　县级人民政府有关部门探索建立乡村振兴示范带市场化运营的第三方评估机制，定期评估示范带市场化运营的工作情况，探索具备条件的乡村振兴示范带项目开展市场化运营。

[第 15 条 · 市场化运营第三方评估机制 · 查看 Lean 形式化](汕尾市乡村振兴示范带条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市场化运营第三方评估机制。县级人民政府有关部门探索建立第三方评估机制并定期评估运营工作。 -/
def coversEvaluationElements (thirdParty periodic : Bool) : Bool :=
  thirdParty && periodic
theorem noPeriodicityOmitsReviewElement (thirdParty : Bool) : coversEvaluationElements thirdParty false = false := by
  cases thirdParty <;> rfl
example : coversEvaluationElements true true = true := by decide
example : coversEvaluationElements true false = false := by decide
```

</details>

> 第二十三条　鼓励和支持乡村振兴示范带依托本地文化、旅游资源，发展红色旅游、滨海旅游、生态旅游、人文旅游、文化体验等乡村产业，建设爱国主义教育基地、国防教育基地、农业研学基地等研学科普基地，推广具有本地文化特色的旅游线路、旅游服务、旅游产品，推动乡村文旅融合发展。

[第 23 条 · 依托本地资源的文化旅游产业 · 查看 Lean 形式化](汕尾市乡村振兴示范带条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依托本地资源的文化旅游产业。鼓励和支持示范带依托本地资源发展滨海旅游或生态旅游等产业。 -/
def matchesTourismSupport (belt localResources coastal ecological : Bool) : Bool :=
  belt && localResources && (coastal || ecological)
theorem coastalMatchesSelectedDirection (ecological : Bool) : matchesTourismSupport true true true ecological = true := by
  rfl
example : matchesTourismSupport true true false true = true := by decide
example : matchesTourismSupport true false true true = false := by decide
```

</details>

### [汕尾市企业信用促进条例](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6)

索引公布日 2021-10-09，施行日 2021-12-01。

> 第十六条　企业市场信用信息可以通过依法公开、企业主动公开的方式进行披露，也可以通过市场信用服务机构依法提供或者约定的其他方式进行披露，但涉及国家秘密、商业秘密、个人隐私的企业信用信息除外。

[第 16 条 · 企业市场信用信息披露途径及例外 · 查看 Lean 形式化](汕尾市企业信用促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业市场信用信息披露途径及例外。披露须有列举途径，且信息不得涉及国家秘密、商业秘密或个人隐私。 -/
inductive DisclosureRoute where
  | lawfulPublication | voluntaryEnterprisePublication | lawfulCreditService
  | agreedOtherRoute | other

def mayDisclose (route : DisclosureRoute)
    (stateSecret tradeSecret personalPrivacy : Bool) : Bool :=
  !(stateSecret || tradeSecret || personalPrivacy) &&
    match route with
    | .lawfulPublication | .voluntaryEnterprisePublication
    | .lawfulCreditService | .agreedOtherRoute => true
    | .other => false

theorem tradeSecretBlocksVoluntaryDisclosure (stateSecret personalPrivacy : Bool) :
    mayDisclose .voluntaryEnterprisePublication stateSecret true personalPrivacy = false := by
  simp [mayDisclose]

example : mayDisclose .lawfulCreditService false false false = true := by decide
example : mayDisclose .agreedOtherRoute false false true = false := by decide
```

</details>

> 第二十二条　企业可以依法查询自己的信用评价，发现信用评价不当的，有权提出异议并请求更正或者删除。
> 市发展改革主管部门应当在收到企业异议申请后及时核查，经核查属实的，应当立即更正或者删除。

[第 22 条 · 企业信用评价异议及核查处理 · 查看 Lean 形式化](汕尾市企业信用促进条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 企业信用评价异议及核查处理。收到企业异议申请后应及时核查，核查属实后应立即更正或者删除。 -/
inductive HandlingDuty where
  | none | promptReview | immediateCorrectionOrDeletion
  deriving DecidableEq

def objectionHandlingDuty (applicationReceived verified : Bool) : HandlingDuty :=
  if applicationReceived then
    if verified then .immediateCorrectionOrDeletion else .promptReview
  else .none

theorem verifiedObjectionTriggersImmediateRemedy :
    objectionHandlingDuty true true = .immediateCorrectionOrDeletion := by decide

example : objectionHandlingDuty true false = .promptReview := by decide
example : objectionHandlingDuty false false = .none := by decide
```

</details>

> 第二十七条　鼓励行业协会加强行业信用管理建设，与市场信用服务机构进行合作，开展业内信用等级分类和信用评价，依据组织章程对守信企业采取提升会员级别等激励措施，对失信企业采取业内警告、业内通报批评、公开谴责、不予接纳等惩戒措施。

[第 27 条 · 依据组织章程的行业信用措施 · 查看 Lean 形式化](汕尾市企业信用促进条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依据组织章程的行业信用措施。对守信企业列举提升会员级别的激励措施，对失信企业列举警告、通报批评、公开谴责和不予接纳的惩戒措施。 -/
inductive IndustryMeasure where
  | membershipUpgrade | industryWarning | industryCriticism | publicCondemnation | refusalOfAdmission

def listedCharterMeasure (charterBasis trustworthy : Bool) (measure : IndustryMeasure) : Bool :=
  charterBasis &&
    match measure with
    | .membershipUpgrade => trustworthy
    | .industryWarning | .industryCriticism | .publicCondemnation | .refusalOfAdmission =>
      !trustworthy

theorem warningListedForUntrustworthyEnterprise :
    listedCharterMeasure true false .industryWarning = true := by decide

example : listedCharterMeasure true true .membershipUpgrade = true := by decide
example : listedCharterMeasure false false .industryWarning = false := by decide
```

</details>

### [汕尾市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c)

按索引 2024-06-07 公布版本，2024-06-07 施行。

> 第四十条　列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 40 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汕尾市制定地方性法规条例.lean#L13)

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

### [汕尾市城乡生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第三条　城乡生活垃圾分类管理遵循政府推动、城乡统筹、属地管理、全民参与、因地制宜、简便易行的原则，实行生活垃圾减量化、资源化、无害化控制和管理。

[第 3 条 · 生活垃圾管理的三个控制方向 · 查看 Lean 形式化](汕尾市城乡生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生活垃圾管理的三个控制方向。城乡生活垃圾分类实行减量化、资源化、无害化控制和管理。 -/
def coversWasteControlGoals (reduction recovery harmlessness : Bool) : Bool :=
  reduction && recovery && harmlessness
theorem omittingHarmlessnessLeavesIncompleteCoverage (reduction recovery : Bool) : coversWasteControlGoals reduction recovery false = false := by
  cases reduction <;> cases recovery <;> rfl
example : coversWasteControlGoals true true true = true := by decide
example : coversWasteControlGoals true true false = false := by decide
```

</details>

### [汕尾市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第三条　市容和环境卫生管理工作实行统一领导、属地管理、分区负责、专业服务、公众参与、社会监督的原则。

[第 3 条 · 公众参与和社会监督原则 · 查看 Lean 形式化](汕尾市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众参与和社会监督原则。市容和环境卫生管理实行公众参与、社会监督等原则。 -/
def coversPublicGovernancePrinciples (participation oversight : Bool) : Bool :=
  participation && oversight
theorem publicParticipationAloneIsIncomplete : coversPublicGovernancePrinciples true false = false := by
  rfl
example : coversPublicGovernancePrinciples true true = true := by decide
example : coversPublicGovernancePrinciples true false = false := by decide
```

</details>

> 第十六条　市容和环境卫生责任区的责任人履行下列义务：
> （一）保持市容整洁，无乱摆卖、乱张贴、乱涂画、乱吊挂、乱堆放、乱开挖、乱搭建、乱设置广告设施等现象；
> （二）保持环境卫生整洁，无暴露垃圾、污水、污迹、余泥渣土，无鼠、蚊、蝇、蟑螂、蚤类等病媒生物孳生地，无违法饲养禽畜；
> （三）按规定设置环境卫生设施，并保持完好、整洁。

[第 16 条 · 责任区环境卫生设施义务 · 查看 Lean 形式化](汕尾市城市市容和环境卫生管理条例.lean#L23)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区环境卫生设施义务。责任人按规定设置环境卫生设施，并保持完好、整洁。 -/
def satisfiesSanitationFacilityDuty (properSetup intact clean : Bool) : Bool :=
  properSetup && intact && clean
theorem facilityMaintenanceDoesNotFulfillSetup (intact clean : Bool) : satisfiesSanitationFacilityDuty false intact clean = false := by
  rfl
example : satisfiesSanitationFacilityDuty true true true = true := by decide
example : satisfiesSanitationFacilityDuty false true true = false := by decide
```

</details>

> 第十七条　市容和环境卫生责任区的责任人对责任区内违反市容和环境卫生管理规定的行为，有权予以制止，并向市容和环境卫生行政主管部门报告。

[第 17 条 · 责任区违法行为的报告权 · 查看 Lean 形式化](汕尾市城市市容和环境卫生管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 责任区违法行为的报告权。责任区责任人可以将区内违反市容和环境卫生管理规定的行为向主管部门报告。 -/
def mayReportAreaViolation (responsible inside violatesRules : Bool) : Bool :=
  responsible && inside && violatesRules
theorem outsideDoesNotTriggerAreaReporting (responsible violatesRules : Bool) : mayReportAreaViolation responsible false violatesRules = false := by
  cases responsible <;> rfl
example : mayReportAreaViolation true true true = true := by decide
example : mayReportAreaViolation true false true = false := by decide
```

</details>

> 第四十九条　侮辱、殴打市容和环境卫生管理执法人员，或者以暴力、胁迫等方法阻挠其执行职务的，或者侮辱、殴打市容和环境卫生作业人员的，由公安机关依法予以治安处罚；涉嫌犯罪的，依法移送司法机关追究刑事责任。

[第 49 条 · 涉嫌犯罪案件的移送程序 · 查看 Lean 形式化](汕尾市城市市容和环境卫生管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉嫌犯罪案件的移送程序。在本条所涉案件中，涉嫌犯罪的依法移送司法机关。 -/
def mustReferCoveredCase (coveredCase suspectedCrime : Bool) : Bool :=
  coveredCase && suspectedCrime
theorem suspectedCoveredCaseTriggersReferral : mustReferCoveredCase true true = true := by
  rfl
example : mustReferCoveredCase true true = true := by decide
example : mustReferCoveredCase true false = false := by decide
```

</details>

### [汕尾市基层公共卫生服务条例](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050)

索引公布日 2024-08-02，施行日 2024-10-01。

> 第七条　市、县级人民政府应当根据医疗机构设置规划，综合考虑服务人口、服务半径、交通状况、乡村形态变化、人口迁徙流动等因素合理配置基层医疗卫生机构，保障基层医疗卫生机构服务覆盖所有镇（街道）、村（社区），推进十五分钟健康服务圈建设。
> 县级人民政府应当按照基层医疗卫生机构能力标准配置业务用房、医疗仪器设备、医疗卫生人员等资源，提高基层医疗卫生机构健康管理、防病治病、重大疫情和突发公共卫生事件应对处置能力。

[第 7 条 · 第一款服务规划 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款服务规划。按规划兼顾服务人口、半径、交通、乡村变化和人口流动，同时覆盖镇街及村社区并推进十五分钟服务圈。 -/
def primaryCarePlanning (usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle : Bool) : Bool :=
  usesPlan && considersPopulation && considersRadius && considersTransit && considersVillageChanges && considersMigration && coversTowns && coversVillages && advancesFifteenMinuteCircle

theorem primaryCarePlanning_requirements (usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle : Bool) :
    primaryCarePlanning usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle = true ↔ (usesPlan && considersPopulation && considersRadius && considersTransit && considersVillageChanges && considersMigration && coversTowns && coversVillages && advancesFifteenMinuteCircle) = true := Iff.rfl

example : primaryCarePlanning true true true true true true true true true = true := by decide
example : primaryCarePlanning true true true true true true true true false = false := by decide
```

</details>

> 第八条　县级人力资源社会保障、卫生健康主管部门应当按照规定科学设置基层医疗卫生机构岗位，合理提高中级、高级专业技术岗位比例，落实基层医疗卫生机构医师职称晋升倾斜政策。

[第 8 条 · 基层岗位管理 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 基层岗位管理。依规设置岗位，合理提高中高级岗位比例，落实医师职称晋升倾斜。 -/
def primaryCareStaffing (postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference : Bool) : Bool :=
  postsSetPerRules && improvesSeniorAndIntermediateShare && appliesPromotionPreference

theorem primaryCareStaffing_requirements (postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference : Bool) :
    primaryCareStaffing postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference = true ↔ (postsSetPerRules && improvesSeniorAndIntermediateShare && appliesPromotionPreference) = true := Iff.rfl

example : primaryCareStaffing true true true = true := by decide
example : primaryCareStaffing true true false = false := by decide
```

</details>

> 第十六条　从事预防接种工作的医疗机构应当加强预防接种门诊规范化建设，提高风险防范与应急处置能力，统筹做好日常预防接种和传染病暴发流行期间的应急接种工作。

[第 16 条 · 节选第一项管理职责，即从事预防接种工作的医疗机构加强预防接种门诊规范化建设 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L159)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选第一项管理职责，即从事预防接种工作的医疗机构加强预防接种门诊规范化建设。医疗机构从事预防接种工作时，负有加强其预防接种门诊规范化建设的职责。 -/
def vaccinationClinicStandardizationRequired
    (isMedicalInstitution conductsVaccination : Bool) : Bool :=
  isMedicalInstitution && conductsVaccination

def vaccinationClinicStandardizationUnfulfilled
    (isMedicalInstitution conductsVaccination hasStrengthenedStandardization : Bool) : Bool :=
  vaccinationClinicStandardizationRequired isMedicalInstitution conductsVaccination &&
    !hasStrengthenedStandardization

theorem vaccinationClinicStandardizationUnfulfilledImpliesConditions
    (isMedicalInstitution conductsVaccination hasStrengthenedStandardization : Bool)
    (h : vaccinationClinicStandardizationUnfulfilled isMedicalInstitution
      conductsVaccination hasStrengthenedStandardization = true) :
    isMedicalInstitution = true ∧ conductsVaccination = true ∧
      hasStrengthenedStandardization = false := by
  cases isMedicalInstitution <;> cases conductsVaccination <;>
    cases hasStrengthenedStandardization <;>
    simp_all [vaccinationClinicStandardizationUnfulfilled,
      vaccinationClinicStandardizationRequired]

example : vaccinationClinicStandardizationUnfulfilled true true false = true := by decide
example : vaccinationClinicStandardizationUnfulfilled true false false = false := by decide
example : vaccinationClinicStandardizationUnfulfilled false true false = false := by decide
example : vaccinationClinicStandardizationUnfulfilled true true true = false := by decide
```

</details>

> 第十七条　镇卫生院和社区卫生服务中心应当设置符合要求的中医馆等中医综合服务区，按规定配备中医医师，并运用和推广适宜的中医药技术方法，发挥中医药在治未病、疾病治疗和康复护理等方面的优势，不断提高中医药服务水平。
> 社区卫生服务站和村卫生站（室）应当提供中医药服务，有条件的可以设置中医阁。

[第 17 条 · 两类基层机构的服务配置 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两类基层机构的服务配置。镇卫生院及社区卫生服务中心设置综合服务区并按规定配备中医医师，社区卫生服务站及村卫生站提供服务。 -/
def traditionalServiceProvision (isCenter hasServiceArea hasPrescribedStaff providesStationServices : Bool) : Bool :=
  if isCenter then hasServiceArea && hasPrescribedStaff else providesStationServices

theorem traditionalServiceProvision_requirements (isCenter hasServiceArea hasPrescribedStaff providesStationServices : Bool) :
    traditionalServiceProvision isCenter hasServiceArea hasPrescribedStaff providesStationServices = true ↔ (if isCenter then hasServiceArea && hasPrescribedStaff else providesStationServices) = true := Iff.rfl

example : traditionalServiceProvision false false false true = true := by decide
example : traditionalServiceProvision false false false false = false := by decide
```

</details>

> 第二十一条　市、县级人民政府应当健全以疾病预防控制机构为骨干，医疗机构为依托，基层医疗卫生机构为网底，职能清晰、机制顺畅、上下协同、防治结合的疾病预防控制体系。
> 各级人民政府应当建立健全集中统一高效的传染病疫情和突发公共卫生事件应急指挥体系，落实属地、部门、单位、个人责任，依法依规、科学防治、联防联控、群防群治，提高公共卫生的治理能力和水平。
> 二级以上医疗机构、镇卫生院、社区卫生服务中心应当有专门的科室并指定专门的人员承担传染病预防控制工作，提升传染病监测、筛查、转诊、随访等能力。

[第 21 条 · 第一款组织关系 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款组织关系。疾控机构为骨干、医疗机构为依托、基层机构为网底，并要求职责明确、机制顺畅、协同与防治结合。 -/
def publicHealthOrganization (hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare : Bool) : Bool :=
  hasPreventionBackbone && hasMedicalSupport && hasPrimaryNetwork && clearDuties && functionalMechanisms && coordinatesLevels && combinesPreventionAndCare

theorem publicHealthOrganization_requirements (hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare : Bool) :
    publicHealthOrganization hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare = true ↔ (hasPreventionBackbone && hasMedicalSupport && hasPrimaryNetwork && clearDuties && functionalMechanisms && coordinatesLevels && combinesPreventionAndCare) = true := Iff.rfl

example : publicHealthOrganization true true true true true true true = true := by decide
example : publicHealthOrganization true true true true true true false = false := by decide
```

</details>

> 第二十二条　市、县级人民政府应当建立健全突发公共卫生事件应急工作机制，根据平急转换要求，完善体育场馆、展览馆、会展中心等公共基础设施，预留应急需求转换设备设施和改造空间，为临时性救治场所或者隔离区域提供条件。镇人民政府、街道办事处应当配合做好相关工作。
> 卫生健康主管部门、疾病预防控制机构应当依照职责为医疗卫生机构、学校、幼儿园、托育机构、养老机构、福利机构、救助管理机构、残疾人服务机构、体育场馆、高铁站、客运站、港口码头等人员密集的单位及其他可能引发传染病疫情的单位和基层组织制定本单位传染病疫情应急预案提供技术支持。

[第 22 条 · 第一款行政职责 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款行政职责。市县政府健全应急机制，完善公共基础设施并预留转换设备和改造空间，镇街配合。 -/
def emergencyFacilityAdministration (hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate : Bool) : Bool :=
  hasMechanism && improvesPublicInfrastructure && reservesEquipment && reservesConversionSpace && localAuthoritiesCooperate

theorem emergencyFacilityAdministration_requirements (hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate : Bool) :
    emergencyFacilityAdministration hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate = true ↔ (hasMechanism && improvesPublicInfrastructure && reservesEquipment && reservesConversionSpace && localAuthoritiesCooperate) = true := Iff.rfl

example : emergencyFacilityAdministration true true true true true = true := by decide
example : emergencyFacilityAdministration true true true true false = false := by decide
```

</details>

> 第二十四条　突发公共卫生事件发生后，市、县级人民政府应当根据应急预案的要求成立突发事件应急指挥机构，由其统一领导、指挥、组织、协调辖区突发应急工作。镇人民政府、街道办事处、村（居）民委员会及其公共卫生委员会应当根据突发事件应急指挥机构的统一部署做好应急处置工作。
> 突发公共卫生事件发生后，基层医疗卫生机构应当在职责范围内参与公共卫生事件应急处置，采取必要的治疗、卫生防护和控制传播措施，并对被传染病病原体污染的场所、物品以及医疗废物，实施消毒和无害化处理等相关处置工作。

[第 24 条 · 第一款事件指挥 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款事件指挥。应急事件发生后，市县依预案成立指挥机构并统一组织，镇街及基层委员会服从统一部署。 -/
def emergencyCommandResponse (eventOccurred commandEstablished unifiedDirection localExecution : Bool) : Bool :=
  !eventOccurred || (commandEstablished && unifiedDirection && localExecution)

theorem emergencyCommandResponse_requirements (eventOccurred commandEstablished unifiedDirection localExecution : Bool) :
    emergencyCommandResponse eventOccurred commandEstablished unifiedDirection localExecution = true ↔ (!eventOccurred || (commandEstablished && unifiedDirection && localExecution)) = true := Iff.rfl

example : emergencyCommandResponse true true true true = true := by decide
example : emergencyCommandResponse true true true false = false := by decide
```

</details>

> 第二十五条　市、县级人民政府应当建立健全分级分层分流救治体系，充实完善中西医结合的市、县专家组，组建可平急转换的医疗应急救治队伍，加强医疗应急救治队伍建设，提升应急响应和处置能力。
> 卫生健康主管部门应当按照医师、护士与床位数量比要求，组建呼吸内科、传染病科、心血管内科、神经内科、医院感染管理科、重症中医科、护理学等多学科一线救治团队，统筹人力资源调配，实行动态管理，做好人员储备，强化应急医疗救助人员的知识储备和培训演练。
> 镇卫生院、社区卫生服务中心应当完善急救设施设备，加强医务人员基本急救能力培训，健全急诊急救和巡诊服务体系，在应对突发公共卫生事件时，为急危重症患者提供及时、规范的急救和转诊服务。

[第 25 条 · 第一款组织建设 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款组织建设。市、县级政府建立分级分层分流救治体系，充实专家组、组建可平急转换队伍并加强队伍建设。 -/
def emergencyTeamAdministration (hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams : Bool) : Bool :=
  hasTieredSystem && strengthensExpertGroups && createsConvertibleTeams && strengthensTeams

theorem emergencyTeamAdministration_requirements (hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams : Bool) :
    emergencyTeamAdministration hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams = true ↔ (hasTieredSystem && strengthensExpertGroups && createsConvertibleTeams && strengthensTeams) = true := Iff.rfl

example : emergencyTeamAdministration true true true true = true := by decide
example : emergencyTeamAdministration true true true false = false := by decide
```

</details>

> 第二十七条　城市医疗集团和县域医疗卫生共同体的牵头医院应当建立医学影像、检查检验、病理诊断、药学服务和消毒供应等中心，为成员单位提供同质化服务，推行成员单位之间床位、号源、设备统筹使用，优先保障基层医疗卫生机构服务需要。在保障医疗质量的前提下，成员单位之间检查检验结果应当互认。
> 鼓励二级以上公立医院与镇卫生院、社区卫生服务中心建立专科专病协作关系，通过派驻管理人员、设置专家工作室、开设联合门诊和联合病房、建立远程医疗协作、教育培训协作、科研项目协作等方式，提升基层医疗服务能力与管理水平。

[第 27 条 · 第一款检验结果互认 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款检验结果互认。在保障医疗质量的前提下，集团或共同体成员单位之间的检查检验结果应互认。 -/
def mutualTestRecognitionRequired (bothAreMembers qualityAssured : Bool) : Bool :=
  bothAreMembers && qualityAssured

theorem mutualTestRecognitionRequired_requirements (bothAreMembers qualityAssured : Bool) :
    mutualTestRecognitionRequired bothAreMembers qualityAssured = true ↔ (bothAreMembers && qualityAssured) = true := Iff.rfl

example : mutualTestRecognitionRequired true true = true := by decide
example : mutualTestRecognitionRequired true false = false := by decide
```

</details>

> 第三十六条　市、县级人民政府应当加快信息化、智能化信息系统建设，推动跨区域、跨部门卫生健康信息互联互通，发挥“互联网+医疗健康”服务体系在公共卫生服务领域的作用。
> 市、县级人民政府应当推进应用互联网等信息技术拓展医疗服务空间和内容，推广远程会诊、预约转诊、互联网复诊、远程检查等方式，构建县镇村一体化远程医疗服务体系。鼓励有条件的医疗卫生机构通过镇、村党群服务中心的网络提供远程医疗服务。
> 鼓励基层医疗卫生机构与市、县级医院的检查检验结果互认。
> 发挥汕尾民情地图应用场景和大数据、人工智能、云计算等科技信息化手段在疫情监测分析、病毒溯源、防控救治、资源调配和智能化管理等方面的作用，提高科学精准处置水平。

[第 36 条 · 第一、二款信息化建设义务 · 查看 Lean 形式化](汕尾市基层公共卫生服务条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款信息化建设义务。建设智慧系统、推动跨区域跨部门共享和互联网服务应用，并构建县镇村一体化远程医疗体系。 -/
def remoteCareAdministration (developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare : Bool) : Bool :=
  developsSmartSystems && sharesAcrossRegions && sharesAcrossDepartments && advancesInternetServices && buildsIntegratedRemoteCare

theorem remoteCareAdministration_requirements (developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare : Bool) :
    remoteCareAdministration developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare = true ↔ (developsSmartSystems && sharesAcrossRegions && sharesAcrossDepartments && advancesInternetServices && buildsIntegratedRemoteCare) = true := Iff.rfl

example : remoteCareAdministration true true true true true = true := by decide
example : remoteCareAdministration true true true true false = false := by decide
```

</details>

### [汕尾市居住出租房屋安全管理条例](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84)

索引公布日 2020-12-08，施行日 2021-01-01。

> 第五条　公安机关负责居住出租房屋安全管理服务的综合协调、组织、指导、督促工作，具体履行以下职责：
> （一）完善租赁房屋信息管理网络系统，采集、查核租赁房屋信息；
> （二）健全租赁房屋信息登记制度等管理制度；
> （三）建立治安状况通报制度和租赁房屋治安违法行为举报制度, 接受并处理对出租房屋治安违法行为的投诉举报；
> （四）指导、督促出租人和承租人做好安全防范措施，督促其依法报送租赁房屋信息；
> （五）指导乡镇、街道和行政主管部门开展租赁房屋治安管理服务工作，培训机构工作人员；
> （六）对出租房屋进行日常巡查，定期走访并进行治安安全检查，组织开展治安宣传教育；
> （七）居住出租房屋其他治安管理服务工作。

[第 5 条 · 第（三）项投诉举报管理 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项投诉举报管理。公安机关建立治安状况通报与违法举报制度，并接受和处理投诉举报。 -/
def rentalComplaintAdministration (hasStatusNotice hasReportingSystem acceptsReports processesReports : Bool) : Bool :=
  hasStatusNotice && hasReportingSystem && acceptsReports && processesReports

theorem rentalComplaintAdministration_requirements (hasStatusNotice hasReportingSystem acceptsReports processesReports : Bool) :
    rentalComplaintAdministration hasStatusNotice hasReportingSystem acceptsReports processesReports = true ↔ (hasStatusNotice && hasReportingSystem && acceptsReports && processesReports) = true := Iff.rfl

example : rentalComplaintAdministration true true true true = true := by decide
example : rentalComplaintAdministration true true true false = false := by decide
```

</details>

> 第六条　消防救援机构负责居住出租房屋消防安全综合监督管理工作，具体履行以下职责：
> （一）建立完善居住出租房屋火灾防范工作指引；
> （二）指导乡镇、街道落实居住出租房屋消防安全管理责任、开展居住出租房屋消防安全检查和落实消防安全投诉举报查处；
> （三）指导乡镇、街道和行政主管部门开展居住出租房屋消防安全宣传与消防安全培训，开展居住出租房屋火灾警示教育；
> （四）居住出租房屋其他消防安全管理工作。

[第 6 条 · 消防行政职责 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 消防行政职责。消防救援机构建立工作指引并指导镇街落实责任、开展检查、处理投诉举报和组织宣传培训。 -/
def fireSafetyAdministration (hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining : Bool) : Bool :=
  hasGuidance && directsLocalResponsibility && directsInspections && directsComplaintHandling && directsEducationAndTraining

theorem fireSafetyAdministration_requirements (hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining : Bool) :
    fireSafetyAdministration hasGuidance directsLocalResponsibility directsInspections directsComplaintHandling directsEducationAndTraining = true ↔ (hasGuidance && directsLocalResponsibility && directsInspections && directsComplaintHandling && directsEducationAndTraining) = true := Iff.rfl

example : fireSafetyAdministration true true true true true = true := by decide
example : fireSafetyAdministration true true true true false = false := by decide
```

</details>

> 第七条　住房和城乡建设(房地产)管理部门负责居住出租房屋租赁的监督管理工作，具体履行以下职责：
> （一）指导、督促出租人、承租人做好居住出租房屋建筑安全防范措施；
> （二）负责物业服务企业、房地产中介服务机构、燃气经营企业的监督管理工作；
> （三）负责城镇居住出租房屋租赁登记备案，会同公安、消防、市场监督管理部门督促房屋租赁合同当事人使用统一格式的房屋租赁合同示范文本；
> （四）居住出租房屋其他租赁管理工作。

[第 7 条 · 第（三）项租赁备案及示范文本 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（三）项租赁备案及示范文本。城镇居住出租房屋由住建部门负责租赁登记备案，并会同有关部门督促合同当事人使用示范文本。 -/
def urbanRentalAdministration (urbanHome filesLease coordinatesModelContract : Bool) : Bool :=
  !urbanHome || (filesLease && coordinatesModelContract)

theorem urbanRentalAdministration_requirements (urbanHome filesLease coordinatesModelContract : Bool) :
    urbanRentalAdministration urbanHome filesLease coordinatesModelContract = true ↔ (!urbanHome || (filesLease && coordinatesModelContract)) = true := Iff.rfl

example : urbanRentalAdministration true true true = true := by decide
example : urbanRentalAdministration true true false = false := by decide
```

</details>

> 第九条　镇人民政府、街道办事处应当按属地管理履行以下职责：
> （一）建立、健全居住出租房屋安全管理工作机制，落实网格化管理措施；
> （二）对居住出租房屋以及出租人、承租人等信息进行动态核查，实时掌握本辖区内居住出租房屋以及出租人、承租人等基础数据；
> （三）组织开展居住出租房屋安全检查；
> （四）督促消除居住出租房屋安全隐患；
> （五）对违反居住出租房屋安全管理相关规定的行为及时通报有关部门依法处理；
> （六）开展居住出租房屋安全应急演练及宣传教育；
> （七）法律法规规定的其他职责。

[第 9 条 · 第（一）、（二）、（五）项属地管理 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）、（二）、（五）项属地管理。镇街建立健全管理机制、落实网格管理、动态核查并实时掌握基础数据，及时将违规行为通报有关部门。 -/
def localRentalAdministration (hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments : Bool) : Bool :=
  hasManagementMechanism && appliesGridManagement && checksDynamically && keepsCurrentData && notifiesDepartments

theorem localRentalAdministration_requirements (hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments : Bool) :
    localRentalAdministration hasManagementMechanism appliesGridManagement checksDynamically keepsCurrentData notifiesDepartments = true ↔ (hasManagementMechanism && appliesGridManagement && checksDynamically && keepsCurrentData && notifiesDepartments) = true := Iff.rfl

example : localRentalAdministration true true true true true = true := by decide
example : localRentalAdministration true true true true false = false := by decide
```

</details>

> 第十条　村民委员会、居民委员会协助做好居住出租房屋安全管理条例，履行以下职责：
> （一）按照要求协助建立居住出租房屋信息化服务管理系统，并落实专人负责；
> （二）协助做好本村、社区居住出租房屋信息采集、登记工作；
> （三）协助有关部门和镇人民政府、街道办事处进行居住出租房屋安全检查，及时报告安全隐患；
> （四）法律法规规定的其他职责。
> 鼓励村民委员会、居民委员会组织村民会议、居民会议，将居住出租房屋安全使用要求纳入村规民约、居民公约。

[第 10 条 · 第（一）至（三）项村居协助 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（一）至（三）项村居协助。协助建立信息系统并落实专人，协助收集登记信息及检查，及时报告隐患。 -/
def villageRentalAssistance (helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards : Bool) : Bool :=
  helpsBuildSystem && assignsStaff && helpsCollectAndRegister && assistsInspections && reportsHazards

theorem villageRentalAssistance_requirements (helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards : Bool) :
    villageRentalAssistance helpsBuildSystem assignsStaff helpsCollectAndRegister assistsInspections reportsHazards = true ↔ (helpsBuildSystem && assignsStaff && helpsCollectAndRegister && assistsInspections && reportsHazards) = true := Iff.rfl

example : villageRentalAssistance true true true true true = true := by decide
example : villageRentalAssistance true true true true false = false := by decide
```

</details>

> 第十四条　居住出租房屋实行信息登记管理制度，公安机关应当积极开展出租房屋信息采集登记。
> 出租房屋的，应当向公安机关报送以下信息：
> （一）出租人的姓名、身份证件的种类和号码、联系方式；
> （二）承租人、共同居住人的姓名、身份证件的种类和号码、联系方式；
> （三）出租房屋详细地址、出租用途和租期。

[第 14 条 · 第二款房屋出租信息报送 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款房屋出租信息报送。报送出租人、承租人及共同居住人各自的姓名、证件种类和号码及联系方式、房屋详细地址、出租用途和租期。 -/
def rentalReportComplete (landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term : Bool) : Bool :=
  landlordIdentityAndContact && tenantIdentityAndContact && occupantsIdentityAndContact && detailedAddress && rentalPurpose && term

theorem rentalReportComplete_requirements (landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term : Bool) :
    rentalReportComplete landlordIdentityAndContact tenantIdentityAndContact occupantsIdentityAndContact detailedAddress rentalPurpose term = true ↔ (landlordIdentityAndContact && tenantIdentityAndContact && occupantsIdentityAndContact && detailedAddress && rentalPurpose && term) = true := Iff.rfl

example : rentalReportComplete true true true true true true = true := by decide
example : rentalReportComplete true true true true true false = false := by decide
```

</details>

> 第十七条　公安机关应当建立完善以下出租房屋信息报送途径：
> （一）出租房屋所在地公安派出所；
> （二）电话、传真、微信等；
> （三）自助申报系统等。

[第 17 条 · 报送途径建设 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L126)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报送途径建设。公安机关应当建立完善属地派出所、电话等联系渠道及自助申报系统等报送途径。 -/
def rentalReportingChannels (localPoliceStation contactChannels selfServiceChannel : Bool) : Bool :=
  localPoliceStation && contactChannels && selfServiceChannel

theorem rentalReportingChannels_requirements (localPoliceStation contactChannels selfServiceChannel : Bool) :
    rentalReportingChannels localPoliceStation contactChannels selfServiceChannel = true ↔ (localPoliceStation && contactChannels && selfServiceChannel) = true := Iff.rfl

example : rentalReportingChannels true true true = true := by decide
example : rentalReportingChannels true true false = false := by decide
```

</details>

> 第二十七条　居住出租房屋内禁止以下行为：
> （一）制造、贩卖、非法持有、吸食、注射毒品或者容留他人吸食、注射毒品等涉嫌毒品违法犯罪行为；
> （二）卖淫、嫖宿、赌博、传播淫秽物品等违法犯罪行为；
> （三）生产、储存、经营爆炸性、毒害性、放射性、腐蚀性等危险品或者假冒伪劣商品等违法犯罪行为；
> （四）私藏枪支、弹药或者弩、匕首等国家规定的管制器具；
> （五）在不符合消防安全要求的居住出租房屋内停放电动车或者为电动车充电；
> （六）占用、堵塞、封闭、锁闭疏散楼梯、疏散通道、疏散平台、安全出口，在疏散楼梯、疏散通道、疏散平台、安全出口停放电动车或者为电动车充电等妨碍安全疏散行为；
> （七）损坏、挪用或者擅自拆除、停用消防设施和器材；
> （八）危害供电、用电安全，扰乱供电、用电秩序；
> （九）法律法规禁止的其他情形。

[第 27 条 · 第（五）项电动车消防要求 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（五）项电动车消防要求。在不符合消防安全要求的居住出租房屋停放电动车或者为其充电属于禁止行为。 -/
def unsafeRentalElectricVehicleProhibited (rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle : Bool) : Bool :=
  rentalHome && !meetsFireSafety && (parksElectricVehicle || chargesElectricVehicle)

theorem unsafeRentalElectricVehicleProhibited_requirements (rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle : Bool) :
    unsafeRentalElectricVehicleProhibited rentalHome meetsFireSafety parksElectricVehicle chargesElectricVehicle = true ↔ (rentalHome && !meetsFireSafety && (parksElectricVehicle || chargesElectricVehicle)) = true := Iff.rfl

example : unsafeRentalElectricVehicleProhibited true false false true = true := by decide
example : unsafeRentalElectricVehicleProhibited true true false true = false := by decide
```

</details>

> 第三十五条　鼓励和支持出租人、管理人主动安装符合技防标准的技防产品和技防系统，完善出租房屋消防设施、设备和器材。

[第 35 条 · 标准和鼓励措施 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标准和鼓励措施。鼓励和支持出租人或管理人主动安装符合技防标准的产品及系统。 -/
def rentalSafetyInstallationEncouraged (landlordOrManager voluntary compliantProduct compliantSystem : Bool) : Bool :=
  landlordOrManager && voluntary && compliantProduct && compliantSystem

theorem rentalSafetyInstallationEncouraged_requirements (landlordOrManager voluntary compliantProduct compliantSystem : Bool) :
    rentalSafetyInstallationEncouraged landlordOrManager voluntary compliantProduct compliantSystem = true ↔ (landlordOrManager && voluntary && compliantProduct && compliantSystem) = true := Iff.rfl

example : rentalSafetyInstallationEncouraged true true true true = true := by decide
example : rentalSafetyInstallationEncouraged true true true false = false := by decide
```

</details>

> 第三十六条　负有居住出租房屋监督管理职责的部门及其工作人员对居住出租房屋管理服务中获悉的各类信息应当予以保密，不得用于法定职责以外的用途，不得泄露、出售或者非法提供给他人。

[第 36 条 · 管理服务信息保密 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L180)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理服务信息保密。受保密义务约束的部门及工作人员处理在管理服务中获悉的信息时，限于法定用途并禁止泄露、出售和非法提供。 -/
def rentalInformationHandling (coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally : Bool) : Bool :=
  !(coveredHandler && obtainedInManagement) || (statutoryPurpose && !discloses && !sells && !providesIllegally)

theorem rentalInformationHandling_requirements (coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally : Bool) :
    rentalInformationHandling coveredHandler obtainedInManagement statutoryPurpose discloses sells providesIllegally = true ↔ (!(coveredHandler && obtainedInManagement) || (statutoryPurpose && !discloses && !sells && !providesIllegally)) = true := Iff.rfl

example : rentalInformationHandling true true true false false false = true := by decide
example : rentalInformationHandling true true true false false true = false := by decide
```

</details>

> 第三十八条　违反本条例第十九条第一款、第二款，未按规定签订出租房屋治安安全责任书的，由公安机关责令补签；拒不补签的，处二百元罚款。

[第 38 条 · 拒不补签处罚 · 查看 Lean 形式化](汕尾市居住出租房屋安全管理条例.lean#L194)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不补签处罚。违反第十九条第一、二款且拒不补签时，适用二百元罚款。 -/
def rentalSafetyFineApplies (missingRequiredAgreement refusesSupplement : Bool) : Bool :=
  missingRequiredAgreement && refusesSupplement

theorem rentalSafetyFineApplies_requirements (missingRequiredAgreement refusesSupplement : Bool) :
    rentalSafetyFineApplies missingRequiredAgreement refusesSupplement = true ↔ (missingRequiredAgreement && refusesSupplement) = true := Iff.rfl

example : rentalSafetyFineApplies true true = true := by decide
example : rentalSafetyFineApplies true false = false := by decide
```

</details>

### [汕尾市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第三条　本条例所称扬尘污染，是指下述活动和场所产生的粉尘颗粒物对大气环境造成的污染：
> （一）房屋建筑、市政工程、水利工程、交通基础设施的建设、维修、拆除等建设工程施工；
> （二）道路运输；
> （三）市政公用设施、城市道路和公路的清扫保洁；
> （四）绿化工程、绿化作业；
> （五）预拌混凝土和预拌砂浆生产；
> （六）矿产资源开采和加工活动；
> （七）建筑材料、工艺品加工等工业生产活动；
> （八）农村农用地平整等农业生产活动以及非道路移动农业机械作业；
> （九）港口码头工程的贮存物料和工业企业的物料堆场；
> （十）河道管理范围内的砂场；
> （十一）城市建成区裸露地面；
> （十二）其他易产生粉尘颗粒物的活动和场所。

[第 3 条 · 道路运输产生的扬尘污染 · 查看 Lean 形式化](汕尾市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路运输产生的扬尘污染。道路运输产生的粉尘颗粒物污染大气环境时，属于本条例所称的扬尘污染。 -/
def qualifiesAsRoadTransportDust (roadTransport generatesDust pollutesAir : Bool) : Bool :=
  roadTransport && generatesDust && pollutesAir
theorem transportDustWithoutAirPollutionDoesNotQualify (roadTransport generatesDust : Bool) : qualifiesAsRoadTransportDust roadTransport generatesDust false = false := by
  cases roadTransport <;> cases generatesDust <;> rfl
example : qualifiesAsRoadTransportDust true true true = true := by decide
example : qualifiesAsRoadTransportDust true true false = false := by decide
```

</details>

> 第十二条　公安机关交通管理部门负责规定建筑垃圾、建筑土方、预拌混凝土等易产生扬尘污染的运输车辆的行驶路线和通行时间，依法查处上述车辆未按照规定的行驶路线、通行时间行驶等违法行为。

[第 12 条 · 易产生扬尘污染的运输车辆违法查处 · 查看 Lean 形式化](汕尾市扬尘污染防治条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 易产生扬尘污染的运输车辆违法查处。公安机关交通管理部门依法查处所述运输车辆违反规定路线或通行时间的行为。 -/
def isTransportEnforcementCase (coveredVehicle offRoute offSchedule : Bool) : Bool :=
  coveredVehicle && (offRoute || offSchedule)
theorem routeViolationTriggersTrafficEnforcement (offSchedule : Bool) : isTransportEnforcementCase true true offSchedule = true := by
  rfl
example : isTransportEnforcementCase true false true = true := by decide
example : isTransportEnforcementCase true false false = false := by decide
```

</details>

> 第二十二条　城市建成区内的拆除工程应当采取全封闭湿法作业，施工现场应当采取持续加压喷淋措施。
> 采取爆破作业的，应当在爆破作业区外围洒水喷湿，防止扬尘扩散。
> 在生态环境主管部门公布的重污染天气或者气象部门发布五级以上风力期间，应当停止土石方作业、建（构）筑物拆除和爆破等施工活动。

[第 22 条 · 气象和重污染预警期间土石方停工 · 查看 Lean 形式化](汕尾市扬尘污染防治条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 气象和重污染预警期间土石方停工。生态环境主管部门公布重污染天气，或者气象部门发布五级以上风力期间，应停止土石方作业。 -/
def mustStopEarthwork (publishedHeavyPollution weatherWindPublished : Bool) (windLevel : Nat) : Bool :=
  publishedHeavyPollution || (weatherWindPublished && decide (5 ≤ windLevel))
theorem windThresholdAppliesAtFive : mustStopEarthwork false true 5 = true := by
  decide
example : mustStopEarthwork false true 5 = true := by decide
example : mustStopEarthwork false true 4 = false := by decide
```

</details>

> 第二十八条　城市建成区的裸露地面，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施铺装或者覆盖等有效扬尘污染防治措施：
> （一）属于单位范围内的，由所在单位负责；
> （二）属于居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；
> （三）属于市政道路、公共绿地、河道范围内的，由产权管理单位负责；
> （四）属于储备土地的，由土地储备管理机构负责；
> （五）属于闲置土地的，由土地使用权人负责；
> （六）其他裸露地面，由所在地镇人民政府、街道办事处等单位负责。

[第 28 条 · 城市建成区裸露储备土地责任人 · 查看 Lean 形式化](汕尾市扬尘污染防治条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区裸露储备土地责任人。城市建成区的裸露储备土地，由土地储备管理机构负责。 -/
def reserveAgencyResponsible (urbanBuiltUp bare reserveLand : Bool) : Bool :=
  urbanBuiltUp && bare && reserveLand
theorem bareUrbanReserveLandAssignsAgency : reserveAgencyResponsible true true true = true := by
  rfl
example : reserveAgencyResponsible true true true = true := by decide
example : reserveAgencyResponsible false true true = false := by decide
```

</details>

### [汕尾市文化旅游发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b)

索引公布日 2023-11-28，施行日 2024-01-01。

> 第八条　积极培育和扶持文化旅游行业组织，加强行业自律，充分发挥服务、引导、协调和监督作用，激发行业活力，维护行业合法权益和公平竞争秩序，促进文化旅游行业健康发展。

[第 8 条 · 行业组织的作用 · 查看 Lean 形式化](汕尾市文化旅游发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行业组织的作用。服务、引导、协调与监督属于明示的行业组织作用。 -/
inductive IndustryFunction where
  | service | guidance | coordination | oversight | licensing
  deriving DecidableEq

def isListedIndustryFunction (role : IndustryFunction) : Bool :=
  match role with
  | .service | .guidance | .coordination | .oversight => true
  | .licensing => false

theorem industryFunctionsIncludeCoordinationAndOversight :
    isListedIndustryFunction .coordination = true ∧
    isListedIndustryFunction .oversight = true := by decide

example : isListedIndustryFunction .service = true := by decide
example : isListedIndustryFunction .licensing = false := by decide
```

</details>

> 第三十条　车站、高铁站、码头、景区、酒店等旅游者相对集中的场所应当为旅游者提供文化旅游咨询、停车、通信网络、公共厕所、无障碍通行、母婴照护、医疗救护、行李寄存等优质公共服务。

[第 30 条 · 旅游者相对集中场所的咨询和无障碍服务 · 查看 Lean 形式化](汕尾市文化旅游发展促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游者相对集中场所的咨询和无障碍服务。列举场所在旅游者相对集中时应提供文化旅游咨询和无障碍通行服务。 -/
inductive Venue where
  | station | highSpeedRailStation | wharf | scenicArea | hotel | other

def selectedServicesRequired (venue : Venue) (touristsConcentrated : Bool) : Bool :=
  touristsConcentrated &&
    match venue with
    | .station | .highSpeedRailStation | .wharf | .scenicArea | .hotel => true
    | .other => false

theorem busyWharfMustProvideSelectedServices :
    selectedServicesRequired .wharf true = true := by decide

example : selectedServicesRequired .hotel true = true := by decide
example : selectedServicesRequired .hotel false = false := by decide
```

</details>

> 第四十四条　红海湾经济开发区管委会、华侨管理区管委会按照规定的职责做好文化旅游发展工作。

[第 44 条 · 两管理机构的文化旅游发展职责 · 查看 Lean 形式化](汕尾市文化旅游发展促进条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两管理机构的文化旅游发展职责。红海湾经济开发区和华侨管理区的管委会按照规定的职责做好文化旅游发展工作。 -/
inductive Committee where
  | redBayEconomicDevelopment | overseasChineseAdministration | other

def article44Duty (committee : Committee) (withinAssignedDuties : Bool) : Bool :=
  withinAssignedDuties &&
    match committee with
    | .redBayEconomicDevelopment | .overseasChineseAdministration => true
    | .other => false

theorem bothNamedCommitteesActWithinAssignedDuties :
    article44Duty .redBayEconomicDevelopment true = true ∧
    article44Duty .overseasChineseAdministration true = true := by decide

example : article44Duty .overseasChineseAdministration true = true := by decide
example : article44Duty .redBayEconomicDevelopment false = false := by decide
```

</details>

### [汕尾市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5)

索引公布日 2021-12-06，施行日 2022-01-01。

> 第三十八条　本条例所称“汕尾善文化”，是指对汕尾红色文化、传统人文历史和地域文化特征的综合和凝练，包括：为了国家富强与民族复兴的“大善”，为了社会进步与事业发展的“中善”，见义勇为、助人为乐的“小善”和遍布身边、触手可及的“微善”。

[第 38 条 · 汕尾善文化的列举分类 · 查看 Lean 形式化](汕尾市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 汕尾善文化的列举分类。将条文列举的善行目的、行为或特征归入大善、中善、小善、微善。 -/
inductive GoodDeedDescription where
  | nationalProsperityAndRevival | socialProgressAndDevelopment
  | righteousCourage | helpingOthers | withinEverydayReach

inductive GoodDeedCategory where
  | great | intermediate | small | micro
  deriving DecidableEq

def goodDeedCategory (description : GoodDeedDescription) : GoodDeedCategory :=
  match description with
  | .nationalProsperityAndRevival => .great
  | .socialProgressAndDevelopment => .intermediate
  | .righteousCourage | .helpingOthers => .small
  | .withinEverydayReach => .micro

theorem courageAndSocialProgressHaveSpecifiedCategories :
    goodDeedCategory .righteousCourage = .small ∧
    goodDeedCategory .socialProgressAndDevelopment = .intermediate := by decide

example : goodDeedCategory .withinEverydayReach = .micro := by decide
example : goodDeedCategory .helpingOthers ≠ .great := by decide
```

</details>

### [汕尾市海砂资源保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df)

索引公布日 2026-10-14，施行日 2026-10-14。

> 第九条　下列区域不得开采海砂资源：沿海防护林带、海洋自然保护区、海洋特别保护区、重要渔业水域、海滨风景名胜区、海底电缆管道保护区、军事用海区、港口总体规划区以及其它法律、法规规定保护的区域。

[第 9 条 · 明确列举的民用保护区域及其他法定保护区域 · 查看 Lean 形式化](汕尾市海砂资源保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 明确列举的民用保护区域及其他法定保护区域。若开采地点位于所取列举区域或其他法定保护区域，则不得开采海砂。 -/
structure ProtectedLocation where
  coastalShelterbelt : Bool
  marineNatureReserve : Bool
  specialMarineProtectedArea : Bool
  importantFisheryWaters : Bool
  coastalScenicArea : Bool
  submarineCableOrPipelineProtectionArea : Bool
  portMasterPlanArea : Bool
  otherStatutoryProtectedArea : Bool

def selectedExtractionBar (location : ProtectedLocation) : Bool :=
  location.coastalShelterbelt || location.marineNatureReserve ||
  location.specialMarineProtectedArea || location.importantFisheryWaters ||
  location.coastalScenicArea || location.submarineCableOrPipelineProtectionArea ||
  location.portMasterPlanArea || location.otherStatutoryProtectedArea

theorem importantFisheryWatersBarExtraction (location : ProtectedLocation)
    (protectedWaters : location.importantFisheryWaters = true) :
    selectedExtractionBar location = true := by
  simp [selectedExtractionBar, protectedWaters]

example : selectedExtractionBar ⟨false, false, false, false, false, false, false, true⟩ = true := by decide
example : selectedExtractionBar ⟨false, false, false, false, false, false, false, false⟩ = false := by decide
```

</details>

### [汕尾市电力设施保护和供用电秩序保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b)

索引公布日 2021-01-21，施行日 2021-03-01。

> 第三条　电力设施保护和供用电秩序维护坚持安全第一、高效有序、综合治理的方针，实行政府、企业和群众相结合的原则。

[第 3 条 · 行政管理方针 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政管理方针。统合安全优先、高效有序、综合治理，并结合政府、企业及群众。 -/
def powerManagementPrinciples (safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates : Bool) : Bool :=
  safetyFirst && efficientAndOrderly && comprehensiveGovernance && governmentParticipates && enterprisesParticipate && publicParticipates

theorem powerManagementPrinciples_requirements (safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates : Bool) :
    powerManagementPrinciples safetyFirst efficientAndOrderly comprehensiveGovernance governmentParticipates enterprisesParticipate publicParticipates = true ↔ (safetyFirst && efficientAndOrderly && comprehensiveGovernance && governmentParticipates && enterprisesParticipate && publicParticipates) = true := Iff.rfl

example : powerManagementPrinciples true true true true true true = true := by decide
example : powerManagementPrinciples true true true true true false = false := by decide
```

</details>

> 第七条　任何单位和个人都有保护电力设施的义务，对危害电力设施和供用电安全的行为，有权制止并向电力行政主管部门、公安部门举报。

[第 7 条 · 制止及举报权 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制止及举报权。单位或个人针对危害电力设施和供用电安全的行为享有制止及举报权。 -/
def powerHazardReportRight (unitOrIndividual endangersFacilitiesOrPowerSafety : Bool) : Bool :=
  unitOrIndividual && endangersFacilitiesOrPowerSafety

theorem powerHazardReportRight_requirements (unitOrIndividual endangersFacilitiesOrPowerSafety : Bool) :
    powerHazardReportRight unitOrIndividual endangersFacilitiesOrPowerSafety = true ↔ (unitOrIndividual && endangersFacilitiesOrPowerSafety) = true := Iff.rfl

example : powerHazardReportRight true true = true := by decide
example : powerHazardReportRight true false = false := by decide
```

</details>

> 第十六条　新建、改建或者扩建电力设施，需要损害农作物，砍伐树木、竹子等高杆植物，或者拆迁建筑物、构筑物及其他设施的，建设单位与有关权属人签订协议后，按照有关补偿标准对有关权属人给予一次性经济补偿，有关权属人不得再种植危及电力设施的植物或者建设建筑物、构筑物及其他设施。

[第 16 条 · 一次性经济补偿 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一次性经济补偿。建设、改建或扩建引起列明的损害、砍伐或拆迁需要时，签订协议后按照标准给予权属人一次性经济补偿。 -/
def powerProjectCompensationDue (isCoveredProject needsListedImpact agreementSigned : Bool) : Bool :=
  isCoveredProject && needsListedImpact && agreementSigned

theorem powerProjectCompensationDue_requirements (isCoveredProject needsListedImpact agreementSigned : Bool) :
    powerProjectCompensationDue isCoveredProject needsListedImpact agreementSigned = true ↔ (isCoveredProject && needsListedImpact && agreementSigned) = true := Iff.rfl

example : powerProjectCompensationDue true true true = true := by decide
example : powerProjectCompensationDue true true false = false := by decide
```

</details>

> 第十八条　电力设施与公用工程、城市绿化工程和其他工程在新建、改建或者扩建中相互妨碍时，双方应当按照国家有关规定协商，或共同委托有法定资质的第三方就迁移、采取必要的防护措施提出方案和预算，并在达成协议后，采取拆迁复建或资金补偿的方式进行处理。

[第 18 条 · 相互妨碍工程的处理 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相互妨碍工程的处理。双方协商或共同委托有资质第三方提出方案和预算，协议后采取拆迁复建或资金补偿。 -/
def powerProjectConflictResolved (directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation : Bool) : Bool :=
  (directConsultation || jointQualifiedPlan) && agreement && (replacesFacilities || paysCompensation)

theorem powerProjectConflictResolved_requirements (directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation : Bool) :
    powerProjectConflictResolved directConsultation jointQualifiedPlan agreement replacesFacilities paysCompensation = true ↔ ((directConsultation || jointQualifiedPlan) && agreement && (replacesFacilities || paysCompensation)) = true := Iff.rfl

example : powerProjectConflictResolved false true true false true = true := by decide
example : powerProjectConflictResolved false true false false true = false := by decide
```

</details>

> 第二十二条　电力行政主管部门、公安机关和电力企业应当建立电力设施保护联防制度，可以在电力企业设置建立实体化运作的联防协作专班，做好以下电力设施安全保卫工作：
> （一）组织、协调打击破坏或盗窃电力设施、盗窃电能等违法犯罪活动；
> （二）依法实施电力行政执法，维护正常的供用电秩序；
> （三）开展电力线路巡查等工作；
> （四）维护电力建设秩序，保障重点电力工程建设正常进行；
> （五）其他与电力设施保护有关的工作。

[第 22 条 · 行政协作和工程秩序 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政协作和工程秩序。电力行政主管部门、公安机关及电力企业建立联防制度，维护建设秩序并保障重点工程。 -/
def powerProtectionCoordination (administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects : Bool) : Bool :=
  administrationParticipates && policeParticipate && enterprisesParticipate && hasJointSystem && maintainsConstructionOrder && protectsKeyProjects

theorem powerProtectionCoordination_requirements (administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects : Bool) :
    powerProtectionCoordination administrationParticipates policeParticipate enterprisesParticipate hasJointSystem maintainsConstructionOrder protectsKeyProjects = true ↔ (administrationParticipates && policeParticipate && enterprisesParticipate && hasJointSystem && maintainsConstructionOrder && protectsKeyProjects) = true := Iff.rfl

example : powerProtectionCoordination true true true true true true = true := by decide
example : powerProtectionCoordination true true true true true false = false := by decide
```

</details>

> 第二十四条　任何单位和个人不得在变电设施、电力线路设施及电力线路保护区范围内实施下列行为：
> （一）破坏、哄抢、盗窃发电设施、变电设施的器材或者损坏其建筑物、构筑物，或者扰乱其运行秩序；
> （二）擅自攀登、拆卸变压器及其附属设施；
> （三）利用变电设施、发电设施的围墙搭建铁皮屋等建筑物、构筑物，或者挖掘沟渠危害其安全；
> （四）损坏、封堵变电设施的进站、检修道路，或者在其附近堆放、焚烧谷物、草料、稻草等物品；
> （五）在变电设施、发电设施及其辅助设施周围或者架空电力线路导线两侧各三百米的区域内施放风筝、气球、孔明灯等空中飘浮物体或者进行未经依法批准的飞行、滑翔活动；
> （六）擅自攀登架空电力线路的杆、塔等设施，或者在其杆、塔上架设线路、张贴广告、悬挂广告牌及其他物品；
> （七）损坏、擅自占用地下电力电缆通道或者其他电力辅助线路通道铺设管线；
> （八）在海洋、江河、湖泊、水库等水底电缆保护区内抛锚、拖锚、炸鱼、挖沙；
> （九）烧窑、烧荒、烧田埂、烧稻草和燃放烟花爆竹等可能危及电力设施安全的野外用火；
> （十）种植树木、竹子等高杆植物或者搭建棚屋、铁皮屋等建筑物、构筑物可能危及电力设施安全的；
> （十一）堆放谷物、草料、垃圾、矿渣、帆布、塑料薄膜以及其他易燃物、易爆物、易飘挂物或者使用钓竿、钓线钓鱼等可能危及电力设施安全的物品；
> （十二）损坏或者封堵发电厂专用的水、油、气、灰、渣、煤等输送管线及专用道路；
> （十三）法律、法规规定的其他可能危及电力设施安全的行为。

[第 24 条 · 第（十）项种植及搭建 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第（十）项种植及搭建。适用范围内，种植高杆植物或者搭建列明建筑物构筑物并可能危害设施安全的行为被禁止。 -/
def powerZoneVegetationProhibited (withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities : Bool) : Bool :=
  withinCoveredArea && (plantsTallVegetation || buildsCoveredStructure) && mayEndangerFacilities

theorem powerZoneVegetationProhibited_requirements (withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities : Bool) :
    powerZoneVegetationProhibited withinCoveredArea plantsTallVegetation buildsCoveredStructure mayEndangerFacilities = true ↔ (withinCoveredArea && (plantsTallVegetation || buildsCoveredStructure) && mayEndangerFacilities) = true := Iff.rfl

example : powerZoneVegetationProhibited true true false true = true := by decide
example : powerZoneVegetationProhibited true true false false = false := by decide
```

</details>

> 第三十七条　用户应当按照用电计量装置的计量值及时足额缴纳电费，不得危害供用电安全和扰乱供用电秩序。
> 禁止下列窃电行为：
> （一）在供电企业的电力设施上，擅自接线用电；
> （二）绕越供电企业的用电计量装置用电；
> （三）伪造或者开启法定的或者授权的计量检定机构加封的用电计量装置封印用电；
> （四）故意损坏供电企业用电计量装置用电；
> （五）故意使供电企业的用电计量装置计量不准或者失效用电；
> （六）采取非法技术手段给电费充值卡充值并使用；
> （七）使用特制窃电装置用电；
> （八）私自变更变压器铭牌参数用电；
> （九）私自调整分时用电计量装置的参数少交电费；
> （十）采用其他方法窃电的。
> 供电企业发现存在前款规定行为的，可以采取录像、摄影、现场封存非法用电装置和保存负荷监控、用电信息采集终端及其他监测装置记录等手段保留证据，及时向公安机关、电力行政主管部门报告，并配合处理。

[第 37 条 · 第一款电费缴纳 · 查看 Lean 形式化](汕尾市电力设施保护和供用电秩序保护条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款电费缴纳。按计量值缴纳电费，缴纳须及时、足额。 -/
def powerBillPaymentCompliant (basedOnMeter paidOnTime paidInFull : Bool) : Bool :=
  basedOnMeter && paidOnTime && paidInFull

theorem powerBillPaymentCompliant_requirements (basedOnMeter paidOnTime paidInFull : Bool) :
    powerBillPaymentCompliant basedOnMeter paidOnTime paidInFull = true ↔ (basedOnMeter && paidOnTime && paidInFull) = true := Iff.rfl

example : powerBillPaymentCompliant true true true = true := by decide
example : powerBillPaymentCompliant true true false = false := by decide
```

</details>

### [汕尾市矛盾纠纷预防化解条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7)

索引公布日 2026-06-01，施行日 2026-07-01。

> 第四条　平安建设组织协调机构负责矛盾纠纷预防化解的组织协调、指导监督、分析评估等工作，建立健全滚动排查、动态管控、信息共享、风险预警和联动处理等工作机制，统筹推动社会治安综合治理中心规范化建设，督促指导重大矛盾纠纷化解，促进多种预防化解途径有效衔接。

[第 4 条 · 工作机制与途径衔接 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作机制与途径衔接。协调机构健全排查、管控、共享、预警、联动机制并促进各渠道衔接。 -/
def disputeCoordinationMechanisms (hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels : Bool) : Bool :=
  hasRecurringReview && hasDynamicManagement && sharesInformation && hasEarlyWarnings && coordinatesResponse && linksChannels

theorem disputeCoordinationMechanisms_requirements (hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels : Bool) :
    disputeCoordinationMechanisms hasRecurringReview hasDynamicManagement sharesInformation hasEarlyWarnings coordinatesResponse linksChannels = true ↔ (hasRecurringReview && hasDynamicManagement && sharesInformation && hasEarlyWarnings && coordinatesResponse && linksChannels) = true := Iff.rfl

example : disputeCoordinationMechanisms true true true true true true = true := by decide
example : disputeCoordinationMechanisms true true true true true false = false := by decide
```

</details>

> 第二十条　行政机关、司法机关、仲裁机构、公证机构和调解组织等矛盾纠纷化解主体在不违反法律法规、不违背公序良俗的前提下，可以立足于本地文化特色和风俗习惯，结合“金厝边”“夜谈悦好”“咸茶议事”“螺溪有道”等特色调解品牌，采取公众易于接受的形式化解矛盾纠纷。

[第 20 条 · 地方特色调解许可 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方特色调解许可。矛盾纠纷化解主体采用公众易于接受的地方特色形式，以符合法律法规及公序良俗为前提。 -/
def localMediationPermitted (isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder : Bool) : Bool :=
  isResolutionBody && publicFriendly && localTradition && followsLaw && observesPublicOrder

theorem localMediationPermitted_requirements (isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder : Bool) :
    localMediationPermitted isResolutionBody publicFriendly localTradition followsLaw observesPublicOrder = true ↔ (isResolutionBody && publicFriendly && localTradition && followsLaw && observesPublicOrder) = true := Iff.rfl

example : localMediationPermitted true true true true true = true := by decide
example : localMediationPermitted true true true true false = false := by decide
```

</details>

> 第二十二条　行政调解实行属地管理，由所在地行政机关对与其职能相关的矛盾纠纷依法进行调解。
> 公安、司法行政、人力资源社会保障、自然资源、生态环境、住房城乡建设、交通运输、文化旅游、卫生健康、市场监督管理等行政调解需求较多的部门，应当确定专门机构负责本部门行政调解工作，承担相关调解工作。
> 行政机关开展行政调解工作，应当听取当事人陈述，向当事人讲解有关法律、法规和政策，收集当事人提交的证据或者依职权主动调查，在查明事实、分清责任的基础上，引导当事人达成调解协议；调解不成的，告知当事人依法通过行政裁决、行政复议或者诉讼等方式解决。

[第 22 条 · 第三款行政调解程序 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款行政调解程序。听取陈述、释明规范，收集提交证据或依职权调查，在查明事实及分清责任后引导达成协议，未成功时告知其他法定途径。 -/
def administrativeMediationProcedure (hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies : Bool) : Bool :=
  hearsParties && explainsRules && (collectsEvidence || investigates) && findsFacts && distinguishesResponsibility && guidesAgreement && (reachesAgreement || explainsRemedies)

theorem administrativeMediationProcedure_requirements (hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies : Bool) :
    administrativeMediationProcedure hearsParties explainsRules collectsEvidence investigates findsFacts distinguishesResponsibility guidesAgreement reachesAgreement explainsRemedies = true ↔ (hearsParties && explainsRules && (collectsEvidence || investigates) && findsFacts && distinguishesResponsibility && guidesAgreement && (reachesAgreement || explainsRemedies)) = true := Iff.rfl

example : administrativeMediationProcedure true true false true true true true false true = true := by decide
example : administrativeMediationProcedure true true false true true true true false false = false := by decide
```

</details>

> 第二十七条　社会治安综合治理中心应当充分发挥矛盾纠纷多元化解“一站式”平台的兜底协调作用，有效整合各类资源，推动有关部门、单位力量下沉，对矛盾纠纷实行一站式接收、一揽子调处、全链条解决。

[第 27 条 · 一站式纠纷化解 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 一站式纠纷化解。综治中心整合资源并推动力量下沉，实行一站接收、一揽子调处和全链条解决。 -/
def oneStopDisputeResolution (integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution : Bool) : Bool :=
  integratesResources && deploysLocalStaff && unifiedIntake && coordinatedMediation && followsThroughResolution

theorem oneStopDisputeResolution_requirements (integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution : Bool) :
    oneStopDisputeResolution integratesResources deploysLocalStaff unifiedIntake coordinatedMediation followsThroughResolution = true ↔ (integratesResources && deploysLocalStaff && unifiedIntake && coordinatedMediation && followsThroughResolution) = true := Iff.rfl

example : oneStopDisputeResolution true true true true true = true := by decide
example : oneStopDisputeResolution true true true true false = false := by decide
```

</details>

> 第二十九条　市社会治安综合治理中心应当统筹调度县级、镇（街道）社会治安综合治理中心、村（社区）社会治安综合治理工作站的规范化建设和实战化运行，组织协调有关部门、单位处理跨区域、跨部门、跨行业和涉及人数众多、社会影响较大的重大疑难复杂案事件。根据工作需要，有关部门可以安排人员进驻，共同开展工作。

[第 29 条 · 第二句进驻许可 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句进驻许可。根据工作需要，有关部门可以安排人员进驻并共同开展工作。 -/
def disputeCenterStaffPlacementPermitted (relevantDepartment workRequiresPlacement jointWork : Bool) : Bool :=
  relevantDepartment && workRequiresPlacement && jointWork

theorem disputeCenterStaffPlacementPermitted_requirements (relevantDepartment workRequiresPlacement jointWork : Bool) :
    disputeCenterStaffPlacementPermitted relevantDepartment workRequiresPlacement jointWork = true ↔ (relevantDepartment && workRequiresPlacement && jointWork) = true := Iff.rfl

example : disputeCenterStaffPlacementPermitted true true true = true := by decide
example : disputeCenterStaffPlacementPermitted true false true = false := by decide
```

</details>

> 第三十一条　村（社区）社会治安综合治理工作站应当组织村（社区）干部、驻村（社区）干部、驻村（社区）民（辅）警、网格员、驻村（社区）法律顾问等力量，常态化开展矛盾纠纷排查，协助处理信访事项和协调化解矛盾纠纷。

[第 31 条 · 工作站组织职责 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工作站组织职责。组织基层力量常态排查，协助信访处理及协调纠纷化解。 -/
def communityDisputeStationDuties (organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution : Bool) : Bool :=
  organizesLocalPersonnel && routinelyReviewsDisputes && assistsPetitionHandling && coordinatesDisputeResolution

theorem communityDisputeStationDuties_requirements (organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution : Bool) :
    communityDisputeStationDuties organizesLocalPersonnel routinelyReviewsDisputes assistsPetitionHandling coordinatesDisputeResolution = true ↔ (organizesLocalPersonnel && routinelyReviewsDisputes && assistsPetitionHandling && coordinatesDisputeResolution) = true := Iff.rfl

example : communityDisputeStationDuties true true true true = true := by decide
example : communityDisputeStationDuties true true true false = false := by decide
```

</details>

> 第三十三条　社会治安综合治理中心应当用好“粤平安”综治中心业务系统和市“民情地图”信息化系统，加强“粤平安”综治中心业务系统与公安基础管控中心、12345政务服务便民热线的信息联动、数据共享，为预防化解矛盾纠纷提供便捷高效的信息化服务。

[第 33 条 · 信息化协同 · 查看 Lean 形式化](汕尾市矛盾纠纷预防化解条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 信息化协同。综治中心使用粤平安和民情地图，加强粤平安与公安基础管控中心及12345热线的信息联动和共享。 -/
def disputeResolutionInformationServices (usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData : Bool) : Bool :=
  usesProvincialSystem && usesMunicipalMap && linksPoliceCenter && linksServiceHotline && sharesData

theorem disputeResolutionInformationServices_requirements (usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData : Bool) :
    disputeResolutionInformationServices usesProvincialSystem usesMunicipalMap linksPoliceCenter linksServiceHotline sharesData = true ↔ (usesProvincialSystem && usesMunicipalMap && linksPoliceCenter && linksServiceHotline && sharesData) = true := Iff.rfl

example : disputeResolutionInformationServices true true true true true = true := by decide
example : disputeResolutionInformationServices true true true true false = false := by decide
```

</details>

> 第三十八条　本条例自2026年7月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260701 day

theorem boundary : ¬ started 20260630 ∧ started 20260701 := by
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
| [汕尾市乡村振兴示范带条例](原文/汕尾市乡村振兴示范带条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28) | 31 | [1](汕尾市乡村振兴示范带条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 义务](行为规范001.lean#L31) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L35) · [第 10 条 · 义务](行为规范001.lean#L39) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 义务](行为规范001.lean#L47) · [第 13 条 · 并列六项任务](条文补录1101.lean#L26) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [15](汕尾市乡村振兴示范带条例.lean#L23) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 19 条 · 义务](行为规范001.lean#L51) · [第 20 条 · 义务](行为规范001.lean#L55) · [第 21 条 · 义务](行为规范001.lean#L59) · [第 22 条 · 义务](行为规范001.lean#L63) · [23](汕尾市乡村振兴示范带条例.lean#L35) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 25 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 26 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 27 条 · 义务](行为规范001.lean#L67) · [第 28 条 · 义务](行为规范001.lean#L71) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 30 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L14) |
| [汕尾市企业信用促进条例](原文/汕尾市企业信用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6) | 33 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L31) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 统筹推进职责核对](条文补录2801.lean#L13) · [第 6 条 · 职责分工事项](条文补录801.lean#L71) · [第 7 条 · 并列行为核对](条文补录2301.lean#L12) · [第 8 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 9 条 · 可选行为及其限定核对](条文补录7601.lean#L12) · [第 10 条 · 义务分支的明文例外](条文补录11501.lean#L30) · [第 11 条 · 条件义务](条文补录401.lean#L15) · [第 12 条 · 办理程度核对](条文补录2501.lean#L13) · [第 13 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 14 条 · 数量上限](条文补录101.lean#L13) · [第 15 条 · 期限余量](数值规则.lean#L11) · [16](汕尾市企业信用促进条例.lean#L11) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 19 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 义务](行为规范001.lean#L141) · [22](汕尾市企业信用促进条例.lean#L35) · [第 23 条 · 主体许可行为](条文补录901.lean#L12) · [第 24 条 · 鼓励事项](条文补录1501.lean#L12) · [第 25 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 26 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L11) · [27](汕尾市企业信用促进条例.lean#L56) · [第 28 条 · 义务](行为规范001.lean#L145) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 30 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 31 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 32 条 · 参照执行与事项核对](条文补录8501.lean#L11) · [第 33 条 · 何时开始施行](条文补录001.lean#L40) |
| [汕尾市制定地方性法规条例](原文/汕尾市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 10 条 · 义务](行为规范001.lean#L179) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 15 条 · 阶段义务](条文补录501.lean#L41) · [第 16 条 · 义务](行为规范001.lean#L183) · [第 17 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 18 条 · 职责分工事项](条文补录801.lean#L101) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 20 条 · 义务](行为规范001.lean#L187) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 22 条 · 按项核对地方立法事项](条文补录9301.lean#L12) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 24 条 · 并列行为核对](条文补录2301.lean#L26) · [第 25 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 26 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 27 条 · 派员职责核对](条文补录2801.lean#L39) · [第 28 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 29 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 31 条 · 过半数](条文补录101.lean#L25) · [第 32 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 33 条 · 条件义务](条文补录401.lean#L41) · [第 34 条 · 按参照援引核对办理](条文补录9401.lean#L31) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 36 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 37 条 · 条件许可行为](条文补录901.lean#L38) · [第 38 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 39 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [40](汕尾市制定地方性法规条例.lean#L13) · [第 41 条 · 报告报送要求](条文补录2401.lean#L24) · [第 42 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 43 条 · 过半数](条文补录101.lean#L38) · [第 44 条 · 可选决策程序](条文补录3101.lean#L82) · [第 45 条 · 报告报送要求](条文补录2401.lean#L37) · [第 46 条 · 条件义务](条文补录401.lean#L54) · [第 47 条 · 日数余量](条文补录001.lean#L66) · [第 48 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 49 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 50 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 51 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 52 条 · 日数余量](条文补录001.lean#L79) · [第 53 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 54 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 55 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 57 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 58 条 · 可选决策程序](条文补录3101.lean#L110) · [第 59 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 60 条 · 报告报送要求](条文补录2401.lean#L50) · [第 61 条 · 何时开始施行](条文补录14201.lean#L14) |
| [汕尾市城乡生活垃圾分类管理条例](原文/汕尾市城乡生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b30eea565be) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L47) · [3](汕尾市城乡生活垃圾分类管理条例.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 6 条 · 村居委员会职责](条文补录701.lean#L27) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 9 条 · 鼓励事项](条文补录1501.lean#L68) · [第 10 条 · 并列两项任务](条文补录1101.lean#L182) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 13 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 15 条 · 分项义务](条文补录301.lean#L63) · [第 16 条 · 清单义务适用](条文补录2001.lean#L13) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 20 条 · 分项义务](条文补录301.lean#L87) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 22 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 23 条 · 并列原则核对](条文补录1401.lean#L26) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 26 条 · 周期办理](条文补录1201.lean#L52) · [第 27 条 · 阶段义务](条文补录501.lean#L54) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 30 条 · 罚款区间](数值规则.lean#L39) · [第 31 条 · 罚款区间](条文补录001.lean#L191) · [第 32 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 33 条 · 何时开始施行](条文补录14201.lean#L45) |
| [汕尾市城市市容和环境卫生管理条例](原文/汕尾市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b2c109c60f0) | 52 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [3](汕尾市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L38) · [第 5 条 · 直接负责事项](条文补录801.lean#L146) · [第 6 条 · 组织实施主体](条文补录2201.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L244) · [第 8 条 · 义务](行为规范001.lean#L248) · [第 9 条 · 两项政策用词核对](条文补录6401.lean#L10) · [第 10 条 · 两项措施逐项核对](条文补录10401.lean#L69) · [第 11 条 · 并列义务](条文补录401.lean#L80) · [第 12 条 · 义务与禁止](条文补录601.lean#L79) · [第 13 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 14 条 · 决定审批主体](条文补录2201.lean#L38) · [第 15 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [16](汕尾市城市市容和环境卫生管理条例.lean#L23) · [17](汕尾市城市市容和环境卫生管理条例.lean#L38) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 19 条 · 标准规范核对](条文补录1401.lean#L65) · [第 20 条 · 标准规范核对](条文补录1401.lean#L78) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 23 条 · 禁止](行为规范001.lean#L252) · [第 24 条 · 禁止](行为规范001.lean#L256) · [第 25 条 · 分项义务](条文补录301.lean#L143) · [第 26 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 27 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 28 条 · 禁止](行为规范001.lean#L260) · [第 29 条 · 及时办理](条文补录1201.lean#L78) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 31 条 · 分句条件义务](条文补录601.lean#L92) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 33 条 · 标准规范核对](条文补录1401.lean#L91) · [第 34 条 · 义务](行为规范001.lean#L264) · [第 35 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 36 条 · 禁止](行为规范001.lean#L268) · [第 37 条 · 义务](行为规范001.lean#L272) · [第 38 条 · 义务](行为规范001.lean#L276) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 40 条 · 并列义务](条文补录401.lean#L93) · [第 41 条 · 义务](行为规范001.lean#L280) · [第 42 条 · 禁止行为](条文补录001.lean#L235) · [第 43 条 · 义务](行为规范001.lean#L284) · [第 44 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 45 条 · 义务与禁止](条文补录601.lean#L105) · [第 46 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 47 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 48 条 · 列举情形择一核对](条文补录4201.lean#L11) · [49](汕尾市城市市容和环境卫生管理条例.lean#L50) · [第 50 条 · 罚款区间](数值规则.lean#L52) · [第 51 条 · 罚款区间](条文补录001.lean#L256) · [第 52 条 · 何时开始施行](条文补录14201.lean#L59) |
| [汕尾市基层公共卫生服务条例](原文/汕尾市基层公共卫生服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050) | 39 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L208) · [第 3 条 · 直接负责事项](条文补录801.lean#L176) · [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 义务](行为规范001.lean#L326) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [7](汕尾市基层公共卫生服务条例.lean#L11) · [8](汕尾市基层公共卫生服务条例.lean#L26) · [第 9 条 · 并列两项任务](条文补录1101.lean#L260) · [第 10 条 · 义务](行为规范001.lean#L330) · [第 11 条 · 并列两项任务](条文补录1101.lean#L273) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 14 条 · 义务](行为规范001.lean#L334) · [第 15 条 · 义务](行为规范001.lean#L338) · [16](汕尾市基层公共卫生服务条例.lean#L159) · [17](汕尾市基层公共卫生服务条例.lean#L40) · [第 18 条 · 义务](行为规范001.lean#L342) · [第 19 条 · 书面方式](条文补录1201.lean#L117) · [第 20 条 · 并列两项任务](条文补录1101.lean#L286) · [21](汕尾市基层公共卫生服务条例.lean#L55) · [22](汕尾市基层公共卫生服务条例.lean#L71) · [第 23 条 · 义务](行为规范001.lean#L346) · [24](汕尾市基层公共卫生服务条例.lean#L86) · [25](汕尾市基层公共卫生服务条例.lean#L101) · [第 26 条 · 鼓励事项](条文补录1501.lean#L110) · [27](汕尾市基层公共卫生服务条例.lean#L117) · [第 28 条 · 及时办理](条文补录1201.lean#L130) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 30 条 · 并列两项任务](条文补录1101.lean#L299) · [第 31 条 · 制定编制主体](条文补录2201.lean#L51) · [第 32 条 · 条件义务](条文补录401.lean#L158) · [第 33 条 · 条件义务](条文补录401.lean#L171) · [第 34 条 · 义务](行为规范001.lean#L350) · [第 35 条 · 义务](行为规范001.lean#L354) · [36](汕尾市基层公共卫生服务条例.lean#L132) · [第 37 条 · 义务](行为规范001.lean#L358) · [第 38 条 · 立即办理](条文补录1201.lean#L143) · [第 39 条 · 何时开始施行](条文补录001.lean#L293) |
| [汕尾市居住出租房屋安全管理条例](原文/汕尾市居住出租房屋安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e1c164d30e84) | 44 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 层级职责核对](条文补录4701.lean#L58) · [5](汕尾市居住出租房屋安全管理条例.lean#L11) · [6](汕尾市居住出租房屋安全管理条例.lean#L32) · [7](汕尾市居住出租房屋安全管理条例.lean#L50) · [第 8 条 · 职责分工事项](条文补录801.lean#L191) · [9](汕尾市居住出租房屋安全管理条例.lean#L68) · [10](汕尾市居住出租房屋安全管理条例.lean#L89) · [第 11 条 · 分句条件义务](条文补录601.lean#L170) · [第 12 条 · 义务](行为规范001.lean#L365) · [第 13 条 · 及时办理](条文补录1201.lean#L156) · [14](汕尾市居住出租房屋安全管理条例.lean#L108) · [第 15 条 · 及时办理](条文补录1201.lean#L169) · [第 16 条 · 工作日数余量](条文补录001.lean#L306) · [17](汕尾市居住出租房屋安全管理条例.lean#L126) · [第 18 条 · 任一情形](条文补录001.lean#L324) · [第 19 条 · 工作日数余量](条文补录001.lean#L343) · [第 20 条 · 工作日数余量](条文补录001.lean#L357) · [第 21 条 · 期限余量](数值规则.lean#L92) · [第 22 条 · 日数余量](条文补录001.lean#L371) · [第 23 条 · 日数余量](条文补录001.lean#L395) · [第 24 条 · 数量下限](条文补录101.lean#L86) · [第 25 条 · 并列两项任务](条文补录1101.lean#L312) · [第 26 条 · 及时办理](条文补录1201.lean#L182) · [27](汕尾市居住出租房屋安全管理条例.lean#L143) · [第 28 条 · 条件下的义务与禁止](条文补录601.lean#L183) · [第 29 条 · 义务](行为规范001.lean#L369) · [第 30 条 · 义务](行为规范001.lean#L373) · [第 31 条 · 分句条件义务](条文补录601.lean#L196) · [第 32 条 · 并列义务](条文补录401.lean#L184) · [第 33 条 · 立即办理](条文补录1201.lean#L195) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [35](汕尾市居住出租房屋安全管理条例.lean#L166) · [36](汕尾市居住出租房屋安全管理条例.lean#L180) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L26) · [38](汕尾市居住出租房屋安全管理条例.lean#L194) · [第 39 条 · 罚款区间](条文补录001.lean#L419) · [第 40 条 · 罚款区间](条文补录001.lean#L432) · [第 41 条 · 罚款区间](条文补录001.lean#L445) · [第 42 条 · 罚款区间](条文补录001.lean#L458) · [第 43 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L471) |
| [汕尾市扬尘污染防治条例](原文/汕尾市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L242) · [3](汕尾市扬尘污染防治条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 5 条 · 村居委员会职责](条文补录701.lean#L66) · [第 6 条 · 义务](行为规范001.lean#L391) · [第 7 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 8 条 · 直接负责事项](条文补录801.lean#L221) · [第 9 条 · 直接负责事项](条文补录801.lean#L236) · [第 10 条 · 直接负责事项](条文补录801.lean#L251) · [第 11 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [12](汕尾市扬尘污染防治条例.lean#L35) · [第 13 条 · 直接负责事项](条文补录801.lean#L266) · [第 14 条 · 直接负责事项](条文补录801.lean#L281) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 16 条 · 职责分工事项](条文补录801.lean#L296) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 18 条 · 分句条件义务](条文补录601.lean#L222) · [第 19 条 · 数量下限](条文补录101.lean#L117) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [22](汕尾市扬尘污染防治条例.lean#L47) · [第 23 条 · 办理管理主体](条文补录2201.lean#L64) · [第 24 条 · 清单义务适用](条文补录2001.lean#L41) · [第 25 条 · 清单义务适用](条文补录2001.lean#L55) · [第 26 条 · 及时办理](条文补录1201.lean#L221) · [第 27 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [28](汕尾市扬尘污染防治条例.lean#L61) · [第 29 条 · 分句条件义务](条文补录601.lean#L235) · [第 30 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 31 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [第 32 条 · 清单义务适用](条文补录2001.lean#L69) · [第 33 条 · 清单义务适用](条文补录2001.lean#L83) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 35 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 37 条 · 层级履行核对](条文补录4701.lean#L88) · [第 38 条 · 义务](行为规范001.lean#L395) · [第 39 条 · 义务](行为规范001.lean#L399) · [第 40 条 · 义务](行为规范001.lean#L403) · [第 41 条 · 组织实施主体](条文补录2201.lean#L77) · [第 42 条 · 罚款区间](条文补录001.lean#L563) · [第 43 条 · 罚款区间](条文补录001.lean#L576) · [第 44 条 · 罚款区间](条文补录001.lean#L589) · [第 45 条 · 罚款区间](条文补录001.lean#L602) · [第 46 条 · 罚款区间](条文补录001.lean#L615) · [第 47 条 · 罚款区间](条文补录001.lean#L628) · [第 48 条 · 罚款区间](数值规则.lean#L119) · [第 49 条 · 罚款区间](条文补录001.lean#L641) · [第 50 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 51 条 · 何时开始施行](条文补录14201.lean#L101) |
| [汕尾市文化旅游发展促进条例](原文/汕尾市文化旅游发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 地域和事项](条文补录301.lean#L258) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 加强工作](条文补录1701.lean#L90) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [8](汕尾市文化旅游发展促进条例.lean#L11) · [第 9 条 · 规划方案核对](条文补录1401.lean#L117) · [第 10 条 · 并列两项任务](条文补录1101.lean#L351) · [第 11 条 · 政策表述与资格](条文补录1901.lean#L167) · [第 12 条 · 并列义务](条文补录401.lean#L197) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 明示途径核对](条文补录2701.lean#L64) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 16 条 · 并列五项任务](条文补录1101.lean#L364) · [第 17 条 · 组织职责核对](条文补录2801.lean#L65) · [第 18 条 · 层级履行核对](条文补录4701.lean#L103) · [第 19 条 · 机构身份与应办事项记录](条文补录13401.lean#L46) · [第 20 条 · 层级履行核对](条文补录4701.lean#L118) · [第 21 条 · 鼓励支持职责核对](条文补录2801.lean#L78) · [第 22 条 · 促进职责核对](条文补录2801.lean#L91) · [第 23 条 · 促进职责核对](条文补录2801.lean#L104) · [第 24 条 · 并列两项任务](条文补录1101.lean#L377) · [第 25 条 · 层级履行核对](条文补录4701.lean#L133) · [第 26 条 · 并列两项任务](条文补录1101.lean#L390) · [第 27 条 · 推动职责核对](条文补录2801.lean#L117) · [第 28 条 · 并列四项任务](条文补录1101.lean#L403) · [第 29 条 · 并列三项任务](条文补录1101.lean#L416) · [30](汕尾市文化旅游发展促进条例.lean#L32) · [第 31 条 · 制定文件](条文补录1601.lean#L142) · [第 32 条 · 义务](行为规范001.lean#L410) · [第 33 条 · 并列三项任务](条文补录1101.lean#L429) · [第 34 条 · 义务](行为规范001.lean#L414) · [第 35 条 · 并列五项任务](条文补录1101.lean#L442) · [第 36 条 · 并列三项任务](条文补录1101.lean#L455) · [第 37 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 38 条 · 阶段义务](条文补录501.lean#L93) · [第 39 条 · 建立或设立事项](条文补录1601.lean#L155) · [第 40 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 43 条 · 处罚条件及认定核对](条文补录13701.lean#L29) · [44](汕尾市文化旅游发展促进条例.lean#L52) · [第 45 条 · 何时开始施行](条文补录001.lean#L654) |
| [汕尾市文明行为促进条例](原文/汕尾市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e949b17f52be5) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L274) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 机构职责及分工核对](条文补录8401.lean#L11) · [第 5 条 · 村居委员会职责](条文补录701.lean#L79) · [第 6 条 · 并列两项任务](条文补录1101.lean#L468) · [第 7 条 · 义务](行为规范001.lean#L421) · [第 8 条 · 义务](行为规范001.lean#L425) · [第 9 条 · 逐项履行和适用性核对](条文补录7901.lean#L31) · [第 10 条 · 制定文件](条文补录1601.lean#L168) · [第 11 条 · 分项义务](条文补录301.lean#L291) · [第 12 条 · 分项义务](条文补录301.lean#L315) · [第 13 条 · 分项义务](条文补录301.lean#L335) · [第 14 条 · 分项义务](条文补录301.lean#L359) · [第 15 条 · 分项义务](条文补录301.lean#L382) · [第 16 条 · 分项义务](条文补录301.lean#L404) · [第 17 条 · 分项义务](条文补录301.lean#L425) · [第 18 条 · 分项义务](条文补录301.lean#L445) · [第 19 条 · 分项义务](条文补录301.lean#L464) · [第 20 条 · 分项义务](条文补录301.lean#L484) · [第 21 条 · 分项义务](条文补录301.lean#L505) · [第 22 条 · 分项义务](条文补录301.lean#L527) · [第 23 条 · 分项义务](条文补录301.lean#L547) · [第 24 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 25 条 · 各级职责](条文补录701.lean#L92) · [第 26 条 · 层级履行核对](条文补录4701.lean#L148) · [第 27 条 · 义务](行为规范001.lean#L429) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 29 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 32 条 · 阶段义务](条文补录501.lean#L106) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 34 条 · 并列三项任务](条文补录1101.lean#L481) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L28) · [第 37 条 · 程度条件与前段情形分开核对](条文补录14801.lean#L12) · [38](汕尾市文明行为促进条例.lean#L11) · [第 39 条 · 何时开始施行](条文补录001.lean#L667) |
| [汕尾市海砂资源保护条例](原文/汕尾市海砂资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b35344d12df) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L585) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 4 条 · 直接负责事项](条文补录801.lean#L341) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 6 条 · 义务](行为规范001.lean#L459) · [第 7 条 · 规划方案核对](条文补录1401.lean#L130) · [第 8 条 · 清单义务适用](条文补录2001.lean#L97) · [9](汕尾市海砂资源保护条例.lean#L11) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 11 条 · 禁止行为](条文补录001.lean#L793) · [第 12 条 · 法律法规转致](条文补录1001.lean#L117) · [第 13 条 · 并列行为核对](条文补录2301.lean#L54) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 15 条 · 数量上限](条文补录101.lean#L143) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 条件义务](条文补录401.lean#L301) · [第 18 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 19 条 · 数量下限](条文补录101.lean#L155) · [第 20 条 · 数量下限](条文补录101.lean#L167) · [第 21 条 · 分项义务](条文补录301.lean#L601) · [第 22 条 · 义务](行为规范001.lean#L463) · [第 23 条 · 义务](行为规范001.lean#L467) · [第 24 条 · 工作措施与目标分列核对](条文补录14802.lean#L12) · [第 25 条 · 条件义务](条文补录401.lean#L314) · [第 26 条 · 会同办理](条文补录1201.lean#L234) · [第 27 条 · 罚款区间](条文补录001.lean#L814) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 29 条 · 罚款区间](数值规则.lean#L145) · [第 30 条 · 罚款区间](条文补录001.lean#L827) · [第 31 条 · 罚款区间](条文补录001.lean#L846) · [第 32 条 · 罚款上限](条文补录101.lean#L180) · [第 33 条 · 罚款上限](条文补录101.lean#L191) · [第 34 条 · 罚款区间](条文补录001.lean#L859) · [第 35 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 37 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 38 条 · 何时开始施行](条文补录14201.lean#L129) |
| [汕尾市电力设施保护和供用电秩序保护条例](原文/汕尾市电力设施保护和供用电秩序保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178000295df197b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L637) · [3](汕尾市电力设施保护和供用电秩序保护条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 义务](行为规范001.lean#L474) · [7](汕尾市电力设施保护和供用电秩序保护条例.lean#L25) · [第 8 条 · 义务](行为规范001.lean#L478) · [第 9 条 · 义务](行为规范001.lean#L482) · [第 10 条 · 义务](行为规范001.lean#L486) · [第 11 条 · 条件义务](条文补录401.lean#L327) · [第 12 条 · 义务](行为规范001.lean#L490) · [第 13 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 条件义务](条文补录401.lean#L353) · [16](汕尾市电力设施保护和供用电秩序保护条例.lean#L39) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L117) · [18](汕尾市电力设施保护和供用电秩序保护条例.lean#L53) · [第 19 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 20 条 · 清单禁止适用](条文补录2001.lean#L111) · [第 21 条 · 义务](行为规范001.lean#L494) · [22](汕尾市电力设施保护和供用电秩序保护条例.lean#L67) · [第 23 条 · 普遍禁止](条文补录701.lean#L131) · [24](汕尾市电力设施保护和供用电秩序保护条例.lean#L86) · [第 25 条 · 清单义务适用](条文补录2001.lean#L125) · [第 26 条 · 提前量](条文补录101.lean#L202) · [第 27 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 28 条 · 条件义务](条文补录401.lean#L366) · [第 29 条 · 条件义务](条文补录401.lean#L379) · [第 30 条 · 条件义务](条文补录401.lean#L392) · [第 31 条 · 日数余量](条文补录001.lean#L873) · [第 32 条 · 义务](行为规范001.lean#L498) · [第 33 条 · 并列行为核对](条文补录2301.lean#L68) · [第 34 条 · 期限余量](数值规则.lean#L159) · [第 35 条 · 分句条件义务](条文补录601.lean#L261) · [第 36 条 · 数量下限](条文补录101.lean#L215) · [37](汕尾市电力设施保护和供用电秩序保护条例.lean#L113) · [第 38 条 · 任一情形](条文补录001.lean#L888) · [第 39 条 · 提前量](条文补录101.lean#L228) · [第 40 条 · 任一情形](条文补录001.lean#L910) · [第 41 条 · 任一情形](条文补录001.lean#L928) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 43 条 · 罚款区间](条文补录001.lean#L945) · [第 44 条 · 罚款区间](条文补录001.lean#L958) · [第 45 条 · 同版引条前件](条文补录10201.lean#L12) · [第 46 条 · 罚款区间](条文补录001.lean#L971) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 48 条 · 何时开始施行](条文补录001.lean#L984) |
| [汕尾市矛盾纠纷预防化解条例](原文/汕尾市矛盾纠纷预防化解条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L654) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L46) · [4](汕尾市矛盾纠纷预防化解条例.lean#L11) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 6 条 · 分句条件义务](条文补录601.lean#L274) · [第 7 条 · 结合特定情况办理](条文补录1801.lean#L77) · [第 8 条 · 加强工作](条文补录1701.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L505) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L246) · [第 11 条 · 义务](行为规范001.lean#L509) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 13 条 · 义务](行为规范001.lean#L513) · [第 14 条 · 义务](行为规范001.lean#L517) · [第 15 条 · 义务](行为规范001.lean#L521) · [第 16 条 · 并列五项任务](条文补录1101.lean#L572) · [第 17 条 · 义务](行为规范001.lean#L525) · [第 18 条 · 义务](行为规范001.lean#L529) · [第 19 条 · 主体许可行为](条文补录901.lean#L64) · [20](汕尾市矛盾纠纷预防化解条例.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L533) · [22](汕尾市矛盾纠纷预防化解条例.lean#L39) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 24 条 · 分句条件义务](条文补录601.lean#L287) · [第 25 条 · 条件义务](条文补录401.lean#L405) · [第 26 条 · 可选程序对象核对](条文补录2901.lean#L40) · [27](汕尾市矛盾纠纷预防化解条例.lean#L55) · [第 28 条 · 建立与健全事项](条文补录1601.lean#L259) · [29](汕尾市矛盾纠纷预防化解条例.lean#L69) · [第 30 条 · 鼓励与支持事项](条文补录1501.lean#L152) · [31](汕尾市矛盾纠纷预防化解条例.lean#L83) · [第 32 条 · 并列义务](条文补录401.lean#L418) · [33](汕尾市矛盾纠纷预防化解条例.lean#L97) · [第 34 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 35 条 · 义务](行为规范001.lean#L537) · [第 36 条 · 义务](行为规范001.lean#L541) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L156) · [38](施行日期.lean#L1) |
| [汕尾市乡村绿美条例](原文/汕尾市乡村绿美条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e43c7e8339ec) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 适用范围的明文例外](条文补录11501.lean#L12) · [第 3 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L78) · [第 7 条 · 义务](行为规范001.lean#L82) · [第 8 条 · 义务](行为规范001.lean#L86) · [第 9 条 · 义务](行为规范001.lean#L90) · [第 10 条 · 阶段义务](条文补录501.lean#L15) · [第 11 条 · 义务](行为规范001.lean#L94) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L98) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 15 条 · 义务](行为规范001.lean#L102) · [第 16 条 · 义务](行为规范001.lean#L106) · [第 17 条 · 义务](行为规范001.lean#L110) · [第 18 条 · 义务](行为规范001.lean#L114) · [第 19 条 · 义务](行为规范001.lean#L118) · [第 20 条 · 义务](行为规范001.lean#L122) · [第 21 条 · 办理管理主体](条文补录2201.lean#L12) · [第 22 条 · 并列五项任务](条文补录1101.lean#L39) · [第 23 条 · 义务](行为规范001.lean#L126) · [第 24 条 · 并列三项任务](条文补录1101.lean#L52) · [第 25 条 · 并列三项任务](条文补录1101.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L130) · [第 27 条 · 义务](行为规范001.lean#L134) · [第 28 条 · 层级履行核对](条文补录4701.lean#L13) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 31 条 · 何时开始施行](条文补录001.lean#L27) |
| [汕尾市优化营商环境条例](原文/汕尾市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 3 条 · 职责分工事项](条文补录801.lean#L86) · [第 4 条 · 健全或完善事项](条文补录1601.lean#L51) · [第 5 条 · 鼓励事项](条文补录1501.lean#L26) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 7 条 · 加强工作](条文补录1701.lean#L12) · [第 8 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L152) · [第 10 条 · 并列三项任务](条文补录1101.lean#L78) · [第 11 条 · 义务](行为规范001.lean#L156) · [第 12 条 · 义务](行为规范001.lean#L160) · [第 13 条 · 义务](行为规范001.lean#L164) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 15 条 · 并列两项任务](条文补录1101.lean#L91) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 17 条 · 义务](行为规范001.lean#L168) · [第 18 条 · 两项措施逐项核对](条文补录10401.lean#L12) · [第 19 条 · 并列五项任务](条文补录1101.lean#L104) · [第 20 条 · 层级履行核对](条文补录4701.lean#L28) · [第 21 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 22 条 · 义务](行为规范001.lean#L172) · [第 23 条 · 鼓励事项](条文补录1501.lean#L40) · [第 24 条 · 条件禁止](条文补录401.lean#L28) · [第 25 条 · 并列三项任务](条文补录1101.lean#L117) · [第 26 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 28 条 · 并列三项任务](条文补录1101.lean#L130) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 32 条 · 鼓励事项](条文补录1501.lean#L54) · [第 33 条 · 主体许可行为](条文补录901.lean#L25) · [第 34 条 · 各级职责](条文补录701.lean#L14) · [第 35 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 36 条 · 何时开始施行](条文补录001.lean#L53) |
| [汕尾市品清湖环境保护条例](原文/汕尾市品清湖环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b38be201338) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 并列两项任务](条文补录1101.lean#L143) · [第 5 条 · 职责分工事项](条文补录801.lean#L116) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 7 条 · 并列主体义务核对](条文补录14803.lean#L11) · [第 8 条 · 并列两项任务](条文补录1101.lean#L156) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 协调关系核对](条文补录2701.lean#L25) · [第 11 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 12 条 · 组织开展活动](条文补录1701.lean#L25) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 14 条 · 提前量](条文补录101.lean#L52) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 16 条 · 禁止行为](条文补录001.lean#L93) · [第 17 条 · 禁止行为](条文补录001.lean#L114) · [第 18 条 · 并列两项任务](条文补录1101.lean#L169) · [第 19 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 21 条 · 立即办理](条文补录1201.lean#L26) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 23 条 · 及时办理](条文补录1201.lean#L39) · [第 24 条 · 行使条件与完整事项](条文补录2101.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L194) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 27 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 28 条 · 倍数罚款](条文补录101.lean#L66) · [第 29 条 · 罚款区间](条文补录001.lean#L133) · [第 30 条 · 罚款区间](条文补录001.lean#L151) · [第 31 条 · 罚款区间](条文补录001.lean#L164) · [第 32 条 · 罚款区间](条文补录001.lean#L177) · [第 33 条 · 罚款区间](数值规则.lean#L26) · [第 34 条 · 何时开始施行](条文补录14201.lean#L31) |
| [汕尾市城乡电力线通信线广播电视线管理条例](原文/汕尾市城乡电力线通信线广播电视线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 村居委员会职责](条文补录701.lean#L40) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L201) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 8 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 9 条 · 义务](行为规范001.lean#L205) · [第 10 条 · 义务](行为规范001.lean#L209) · [第 11 条 · 阶段义务](条文补录501.lean#L67) · [第 12 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L123) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 义务](行为规范001.lean#L213) · [第 17 条 · 层级履行核对](条文补录4701.lean#L43) · [第 18 条 · 义务](行为规范001.lean#L217) · [第 19 条 · 义务](行为规范001.lean#L221) · [第 20 条 · 并列三项任务](条文补录1101.lean#L195) · [第 21 条 · 义务](行为规范001.lean#L225) · [第 22 条 · 明确要求的前件与履行记录](条文补录17201.lean#L12) · [第 23 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L229) · [第 26 条 · 禁止行为](条文补录001.lean#L204) · [第 27 条 · 规定要求核对](条文补录1401.lean#L52) · [第 28 条 · 并列义务](条文补录401.lean#L67) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 31 条 · 义务](行为规范001.lean#L233) · [第 32 条 · 鼓励事项](条文补录1501.lean#L82) · [第 33 条 · 义务](行为规范001.lean#L237) · [第 34 条 · 主体权利行使](条文补录901.lean#L51) · [第 35 条 · 周期办理](条文补录1201.lean#L65) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 37 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 39 条 · 释义及其明列示例核对](条文补录9201.lean#L26) · [第 40 条 · 何时开始施行](条文补录001.lean#L222) |
| [汕尾市城市管理条例](原文/汕尾市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b27d8b060b5) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L161) · [第 6 条 · 加强工作](条文补录1701.lean#L64) · [第 7 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 8 条 · 义务](行为规范001.lean#L291) · [第 9 条 · 并列公开核对](条文补录2301.lean#L40) · [第 10 条 · 义务](行为规范001.lean#L295) · [第 11 条 · 并列两项任务](条文补录1101.lean#L208) · [第 12 条 · 义务](行为规范001.lean#L299) · [第 13 条 · 义务](行为规范001.lean#L303) · [第 14 条 · 符合要求核对](条文补录3801.lean#L26) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [第 16 条 · 条件义务](条文补录401.lean#L119) · [第 17 条 · 义务](行为规范001.lean#L307) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 19 条 · 并列义务](条文补录401.lean#L132) · [第 20 条 · 分项义务](条文补录301.lean#L164) · [第 21 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 22 条 · 分句条件义务](条文补录601.lean#L131) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 24 条 · 依指定依据办理](条文补录1201.lean#L91) · [第 25 条 · 并列四项任务](条文补录1101.lean#L221) · [第 26 条 · 义务](行为规范001.lean#L311) · [第 27 条 · 条件义务](条文补录401.lean#L145) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 29 条 · 分项义务](条文补录301.lean#L187) · [第 30 条 · 及时办理](条文补录1201.lean#L104) · [第 31 条 · 义务](行为规范001.lean#L315) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 33 条 · 并列两项任务](条文补录1101.lean#L234) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 35 条 · 分句条件义务](条文补录601.lean#L157) · [第 36 条 · 期限余量](数值规则.lean#L73) · [第 37 条 · 并列两项任务](条文补录1101.lean#L247) · [第 38 条 · 义务](行为规范001.lean#L319) · [第 39 条 · 任一情形](条文补录001.lean#L276) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 42 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 43 条 · 何时开始施行](条文补录14201.lean#L73) |
| [汕尾市山体保护条例](原文/汕尾市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3cb8dc6237) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L226) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 直接负责事项](条文补录801.lean#L206) · [第 7 条 · 及时办理](条文补录1201.lean#L208) · [第 8 条 · 义务](行为规范001.lean#L380) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 并列三项任务](条文补录1101.lean#L325) · [第 11 条 · 规划方案核对](条文补录1401.lean#L104) · [第 12 条 · 数量下限](条文补录101.lean#L104) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 15 条 · 禁止行为](条文补录001.lean#L484) · [第 16 条 · 义务](行为规范001.lean#L384) · [第 17 条 · 禁止行为](条文补录001.lean#L503) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 21 条 · 并列两项任务](条文补录1101.lean#L338) · [第 22 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 23 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 24 条 · 罚款区间](条文补录001.lean#L523) · [第 25 条 · 处罚条件及认定核对](条文补录13701.lean#L11) · [第 26 条 · 罚款区间](条文补录001.lean#L536) · [第 27 条 · 罚款区间](数值规则.lean#L106) · [第 28 条 · 罚款区间](条文补录001.lean#L550) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 31 条 · 何时开始施行](条文补录14201.lean#L87) |
| [汕尾市水环境保护条例](原文/汕尾市水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L569) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 4 条 · 村居委员会职责](条文补录701.lean#L105) · [第 5 条 · 直接负责事项](条文补录801.lean#L326) · [第 6 条 · 义务](行为规范001.lean#L436) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L56) · [第 8 条 · 义务](行为规范001.lean#L440) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L96) · [第 10 条 · 数量下限](条文补录101.lean#L130) · [第 11 条 · 层级履行核对](条文补录4701.lean#L163) · [第 12 条 · 禁止](行为规范001.lean#L444) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 14 条 · 义务](行为规范001.lean#L448) · [第 15 条 · 并列义务](条文补录401.lean#L210) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 17 条 · 制定文件](条文补录1601.lean#L207) · [第 18 条 · 条件禁止](条文补录401.lean#L223) · [第 19 条 · 层级履行核对](条文补录4701.lean#L178) · [第 20 条 · 条件义务](条文补录401.lean#L236) · [第 21 条 · 普遍禁止](条文补录701.lean#L118) · [第 22 条 · 条件义务](条文补录401.lean#L249) · [第 23 条 · 条件义务](条文补录401.lean#L262) · [第 24 条 · 条件义务](条文补录401.lean#L275) · [第 25 条 · 条件义务](条文补录401.lean#L288) · [第 26 条 · 义务](行为规范001.lean#L452) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 28 条 · 限期指令核对](条文补录2601.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L680) · [第 30 条 · 罚款区间](数值规则.lean#L132) · [第 31 条 · 罚款区间](条文补录001.lean#L693) · [第 32 条 · 罚款区间](条文补录001.lean#L707) · [第 33 条 · 罚款区间](条文补录001.lean#L726) · [第 34 条 · 罚款区间](条文补录001.lean#L740) · [第 35 条 · 罚款区间](条文补录001.lean#L754) · [第 36 条 · 罚款区间](条文补录001.lean#L767) · [第 37 条 · 罚款区间](条文补录001.lean#L780) · [第 38 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [第 39 条 · 何时开始施行](条文补录14201.lean#L115) |
| [汕尾市现代化海洋牧场发展促进条例](原文/汕尾市现代化海洋牧场发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b42a05a676e) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L620) · [第 3 条 · 并列原则核对](条文补录1401.lean#L143) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L356) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 7 条 · 加强工作](条文补录1701.lean#L116) · [第 8 条 · 义务](行为规范001.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L16) · [第 10 条 · 并列两项任务](条文补录1101.lean#L494) · [第 11 条 · 并列两项任务](条文补录1101.lean#L507) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L209) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 15 条 · 加强工作](条文补录1701.lean#L129) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 17 条 · 并列两项任务](条文补录1101.lean#L520) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 20 条 · 并列两项任务](条文补录1101.lean#L533) · [第 21 条 · 并列三项任务](条文补录1101.lean#L546) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 并列三项任务](条文补录1101.lean#L559) · [第 26 条 · 何时开始施行](条文补录14201.lean#L143) |
| [汕尾市革命老区红色资源保护条例](原文/汕尾市革命老区红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e) | 36 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L12) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 原则适用核对](条文补录3801.lean#L40) · [第 5 条 · 加强工作](条文补录1701.lean#L168) · [第 6 条 · 直接负责事项](条文补录801.lean#L386) · [第 7 条 · 制定编制主体](条文补录2201.lean#L90) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 9 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L27) · [第 10 条 · 组织开展活动](条文补录1701.lean#L181) · [第 11 条 · 登记备案要求](条文补录2401.lean#L63) · [第 12 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 13 条 · 期限余量](数值规则.lean#L175) · [第 14 条 · 义务](行为规范001.lean#L548) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 条件义务](条文补录401.lean#L431) · [第 17 条 · 首项核对明列禁止](条文补录17501.lean#L33) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 19 条 · 制度建设动作核对](条文补录7201.lean#L71) · [第 20 条 · 义务](行为规范001.lean#L552) · [第 21 条 · 分项义务](条文补录301.lean#L670) · [第 22 条 · 并列原则核对](条文补录1401.lean#L156) · [第 23 条 · 条件许可行为](条文补录901.lean#L77) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 29 条 · 阶段义务](条文补录501.lean#L132) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 31 条 · 并列原则核对](条文补录1401.lean#L169) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 33 条 · 罚款上限](条文补录101.lean#L246) · [第 34 条 · 罚款上限](条文补录101.lean#L257) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 36 条 · 何时开始施行](条文补录14201.lean#L157) |
| [汕尾市人才发展促进条例](原文/汕尾市人才发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef1c6c9c7192) | 待核 | [原文第 44 行](原文/汕尾市人才发展促进条例.md?plain=1#L44) · [节选 · 适用范围](条文节选.lean#L8) |
| [汕尾市农村建房条例](原文/汕尾市农村建房条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018533ce57bd7d55) | 待核 | [原文第 46 行](原文/汕尾市农村建房条例.md?plain=1#L46) · [节选 · 适用范围](条文节选.lean#L28) |

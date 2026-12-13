# 潮州市地方性法规

[返回广东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 19 件**　共归档 19 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 752 / 752 个可计条号，其中 733 条涉及具体规则，另有 19 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [潮州市促进茶产业高质量发展条例](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4)

索引公布日 2025-04-11，施行日 2025-05-21。

> 第九条　市、县（区）人民政府可以按照国家和省有关规定，对下列在茶产业高质量发展工作中做出显著成绩的单位和个人，给予表彰或者奖励：
> （一）获得良好农业规范、食品安全管理体系认证以及绿色食品、有机产品等认证的单位和个人；
> （二）产品质量管理先进和产品质量达到国际先进水平、成绩显著的单位和个人；
> （三）长期从事茶叶生产加工技术推广，并做出突出贡献的农业技术推广单位和个人；
> （四）主要技术经济指标居省内领先水平，推动了区域产业结构调整和优化升级，提高了企业和相关行业竞争能力，为本区域同行所认可的茶叶生产企业；
> （五）在保护农业环境，推动茶树生态种植，实现茶叶加工绿色生产方面做出显著成绩的单位和个人；
> （六）其他在促进茶产业高质量发展工作中做出显著成绩的单位和个人。

[第 9 条 · 首款及第二项 · 查看 Lean 形式化](潮州市促进茶产业高质量发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 首款及第二项。按国家和省规定，质量管理先进、质量达到国际先进水平且成绩显著的单位或个人，可以由市、县区政府表彰或奖励。 -/
def qualityAwardRequiresAchievementCheck (nationalProvincialRules advancedManagement advancedInternationalQuality significant : Bool) : Bool :=
  nationalProvincialRules && advancedManagement && advancedInternationalQuality && significant

theorem QualityAwardRequiresAchievement (nationalProvincialRules advancedManagement advancedInternationalQuality significant : Bool)
    (h : qualityAwardRequiresAchievementCheck nationalProvincialRules advancedManagement advancedInternationalQuality significant = true) : significant = true := by
  simp [qualityAwardRequiresAchievementCheck] at h
  exact h.2

example : qualityAwardRequiresAchievementCheck true true true true = true := rfl
example : qualityAwardRequiresAchievementCheck true true false true = false := rfl
```

</details>

> 第十二条　市、县（区）人民政府有关主管部门应当按照各自职责，健全茶产业人才工作体制机制，支持茶产业专业人员的培养、引进和服务：
> （一）加强职业教育和继续教育，组织开展茶叶种植、加工、营销等技能培训、返乡创业就业培训和职业技能培训，组织技能等级认定和专项职业能力考核；
> （二）鼓励、支持普通高校、职业院校开设茶产业相关专业，加大茶产业专业人才培养力度，鼓励普通高校、职业院校毕业生到茶叶产区就业创业或者从事涉茶产业；
> （三）加强茶产业推广技术人才培养，鼓励支持举办茶叶种植、加工、评茶、茶艺等技能大赛；
> （四）引导各类主体在茶产业全链条创业创新，引入现代管理、经营理念、业态模式，培育茶产业领军人才、技术团队。

[第 12 条 · 第一项人才培养 · 查看 Lean 形式化](潮州市促进茶产业高质量发展条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项人才培养。有关主管部门依职责加强教育、组织技能培训并组织技能等级认定和专项职业能力考核。 -/
def trainingIncludesOccupationalAssessmentCheck (education training skillsRecognition occupationalAssessment : Bool) : Bool :=
  education && training && skillsRecognition && occupationalAssessment

theorem TrainingIncludesOccupationalAssessment (education training skillsRecognition occupationalAssessment : Bool)
    (h : trainingIncludesOccupationalAssessmentCheck education training skillsRecognition occupationalAssessment = true) : occupationalAssessment = true := by
  simp [trainingIncludesOccupationalAssessmentCheck] at h
  exact h.2

example : trainingIncludesOccupationalAssessmentCheck true true true true = true := rfl
example : trainingIncludesOccupationalAssessmentCheck true true true false = false := rfl
```

</details>

> 第十三条　市、县（区）人民政府鼓励培育茶叶龙头企业，鼓励和支持茶叶生产经营主体发展生产、加工、销售一体化经营。
> 支持茶叶生产经营主体建设茶叶全产业链，培育茶鲜叶采摘、除草、施肥、病虫害防控等专业化服务组织。
> 鼓励创新和推广符合茶叶产区生产经营的管理模式，推动形成企业带动，生产基地、仓储设施、加工流通等各环节经营主体有机衔接、分工协作、协调配合的全产业链发展格局。

[第 13 条 · 第一款一体化经营 · 查看 Lean 形式化](潮州市促进茶产业高质量发展条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款一体化经营。本款鼓励支持茶叶生产经营主体发展生产、加工、销售一体化经营。 -/
def integratedOperationIncludesSalesCheck (teaOperator production processing sales : Bool) : Bool :=
  teaOperator && production && processing && sales

theorem IntegratedOperationIncludesSales (teaOperator production processing sales : Bool)
    (h : integratedOperationIncludesSalesCheck teaOperator production processing sales = true) : sales = true := by
  simp [integratedOperationIncludesSalesCheck] at h
  exact h.2

example : integratedOperationIncludesSalesCheck true true true true = true := rfl
example : integratedOperationIncludesSalesCheck true true true false = false := rfl
```

</details>

> 第二十条　茶鲜叶生产企业、农民专业合作社、农业社会化服务组织应当建立茶鲜叶生产记录，如实记载下列事项：
> （一）使用农业投入品的名称、来源、用法、用量和使用、停用的日期；
> （二）茶树病虫害的发生和防治情况；
> （三）茶鲜叶的采摘日期。
> 茶鲜叶生产记录应当至少保存二年。禁止伪造、变造茶鲜叶生产记录。
> 鼓励其他茶鲜叶生产者建立茶鲜叶生产记录。

[第 20 条 · 第二款保存及真实性要求 · 查看 Lean 形式化](潮州市促进茶产业高质量发展条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款保存及真实性要求。茶鲜叶生产记录须至少保存二年且不得伪造、变造。 -/
def teaRecordCompliant (years : Nat) (forged altered : Bool) : Bool :=
  decide (2 ≤ years) && !forged && !altered

theorem RecordsKeptAtLeastTwoYears (years : Nat) (forged altered : Bool)
    (h : teaRecordCompliant years forged altered = true) : 2 ≤ years := by
  simp [teaRecordCompliant] at h
  exact h.1.1

example : teaRecordCompliant 2 false false = true := rfl
example : teaRecordCompliant 1 false false = false := rfl
example : teaRecordCompliant 2 false true = false := rfl
```

</details>

### [潮州市凤凰山区域生态环境保护条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb)

索引公布日 2020-10-27，施行日 2021-01-01。

> 第四条　市、县（区）人民政府对凤凰山区域生态环境保护工作负责，依照本条例和相关法律、法规的规定，负责本辖区内凤凰山区域生态环境保护的工作：
> （一）组织编制凤凰山区域生态环境保护规划；
> （二）组织实施凤凰山区域生态环境具体保护措施；
> （三）凤凰山区域生态资源的普查、评估、建档等管理工作；
> （四）组织建设、维护和管理凤凰山区域重大基础设施和公共设施；
> （五）本辖区内公共环境卫生、旅游秩序管理等工作；
> （六）组织落实生态补偿等有关制度和措施；
> （七）凤凰山区域植树造林、林地保护、森林采伐、野生动植物保护、森林病虫害防治和森林防火等工作；
> （八）法律法规或上级人民政府规定的其他职责。
> 凤凰山区域内的镇级人民政府根据上级人民政府的统一部署，依照本条例和相关法律法规的规定，负责本辖区内凤凰山区域生态环境保护工作。
> 凤凰山区域内的村（居）民委员会协助人民政府及有关部门做好生态环境保护工作，组织、动员村民、居民参与生态环境保护。

[第 4 条 · 村（居）民委员会的职责 · 查看 Lean 形式化](潮州市凤凰山区域生态环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 村（居）民委员会的职责。委员会协助政府及有关部门做好保护工作，组织和动员居民参与保护。 -/
def article4Check (assistsGovernmentAndDepartments organizesAndMobilizesResidents : Bool) : Bool :=
  assistsGovernmentAndDepartments && organizesAndMobilizesResidents

theorem communityDutiesIncludeGovernmentAssistance organizesAndMobilizesResidents :
    article4Check false organizesAndMobilizesResidents = false := rfl

example : article4Check true true = true := rfl
example : article4Check false true = false := rfl
```

</details>

> 第二十四条　市、县（区）人民政府应当组织应急管理、林业、农业农村、水务、自然资源、住房和城乡建设等有关主管部门制定森林火灾、林业农业有害生物灾害、滑坡、泥石流、崩塌等灾害的防治措施及应急预案。

[第 24 条 · 市、县（区）政府组织制定的文件 · 查看 Lean 形式化](潮州市凤凰山区域生态环境保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）政府组织制定的文件。政府应组织有关主管部门制定灾害防治措施及应急预案。 -/
def article24Check (preventionAndControlMeasures emergencyPlans : Bool) : Bool :=
  preventionAndControlMeasures && emergencyPlans

theorem disasterPreparationIncludesPreventionMeasures emergencyPlans :
    article24Check false emergencyPlans = false := rfl

example : article24Check true true = true := rfl
example : article24Check false true = false := rfl
```

</details>

### [潮州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee)

索引公布日 2024-08-12，施行日 2024-08-12。

> 第二条　本条例适用于潮州市地方性法规的制定、修改和废止。

[第 2 条 · 条例适用的行为范围 · 查看 Lean 形式化](潮州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 条例适用的行为范围。潮州市地方性法规的制定、修改和废止均属条例适用范围。 -/
inductive LegislativeAct where
  | enact | amend | repeal | other

def article2Applies (isChaozhouLocalRegulation : Bool) : LegislativeAct → Bool
  | .enact | .amend | .repeal => isChaozhouLocalRegulation
  | .other => false

theorem amendmentInScope : article2Applies true .amend = true := rfl

example : article2Applies true .repeal = true := rfl
example : article2Applies false .enact = false := rfl
```

</details>

> 第四十七条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；由会议分组会议对法规草案有关专门委员会的审议意见或常务委员会有关工作机构的审查意见等进行初步审议。

[第 47 条 · 常委会会议初次审议 · 查看 Lean 形式化](潮州市制定地方性法规条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常委会会议初次审议。在全体会议听取提案人说明，并由分组会议进行初步审议。 -/
def article47Check (plenaryHearsProposer groupsReviewPreliminarily : Bool) : Bool :=
  plenaryHearsProposer && groupsReviewPreliminarily

theorem firstReviewNeedsPlenaryExplanation groupsReviewPreliminarily :
    article47Check false groupsReviewPreliminarily = false := rfl

example : article47Check true true = true := rfl
example : article47Check false true = false := rfl
```

</details>

> 第六十八条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。

[第 68 条 · 列入议程的法规解释案 · 查看 Lean 形式化](潮州市制定地方性法规条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列入议程的法规解释案。法工委在会议上作解释说明，分组会议审议解释草案。 -/
def article68Check (committeeExplainsAtMeeting groupsReviewDraft : Bool) : Bool :=
  committeeExplainsAtMeeting && groupsReviewDraft

theorem interpretationDraftNeedsCommitteeExplanation groupsReviewDraft :
    article68Check false groupsReviewDraft = false := rfl

example : article68Check true true = true := rfl
example : article68Check false true = false := rfl
```

</details>

> 第七十条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。

[第 70 条 · 地方性法规解释效力 · 查看 Lean 形式化](潮州市制定地方性法规条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规解释效力。市人大常委会所作地方性法规解释与地方性法规具有同等效力。 -/
inductive MunicipalInstrument where
  | localRegulation | standingCommitteeInterpretation | other

inductive LegalEffect where
  | localRegulationEffect

def article70Effect : MunicipalInstrument → Option LegalEffect
  | .localRegulation | .standingCommitteeInterpretation => some .localRegulationEffect
  | .other => none

theorem interpretationHasEqualEffect :
    article70Effect .standingCommitteeInterpretation = article70Effect .localRegulation := rfl

example : article70Effect .standingCommitteeInterpretation = some .localRegulationEffect := rfl
example : article70Effect .other = none := rfl
```

</details>

### [潮州市历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb)

索引公布日 2026-08-13，施行日 2026-09-01。

> 第十九条　历史文化名城保护规划应当突出保护潮州历史文化内涵和历史风貌，体现潮州历史文化名城特色，符合历史城区保护框架主题：
> （一）“岭海名邦”以保护“三山一水、一城八景”的历史环境为主体，展示古城传统格局和自然景观风貌为主题；
> （二）“南国古郡”以保护各级文物保护单位，开发和利用唐宋至明清时期历史遗存资源，突出古城历史风貌为主题；
> （三）“海滨邹鲁”以保护历史文化街区，体现民俗生活氛围和弘扬潮州传统文化、民俗风貌为主题；
> （四）“商埠侨乡”以保护有代表性的近现代建筑、华侨华人及涉侨故居、旧居，弘扬潮籍华侨华人爱国爱乡的精神、反映潮州作为对外开放商埠的历史为主题；
> （五）“红色印迹”以保护红色文化资源，包括重要的革命史迹、重要人物和革命烈士故居、旧居、纪念设施等，弘扬革命精神，反映潮州市红色革命历史为主题。

[第 19 条 · 历史城区保护框架的五项主题 · 查看 Lean 形式化](潮州市历史文化名城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 历史城区保护框架的五项主题。名城保护规划的框架主题包括岭海名邦、南国古郡、海滨邹鲁、商埠侨乡、红色印迹。用五个条件表示规划是否体现各主题。 -/
def coversProtectionThemes
    (landscape relics historicDistricts overseasHeritage revolutionaryHeritage : Bool) : Bool :=
  landscape && relics && historicDistricts && overseasHeritage && revolutionaryHeritage

theorem missing_revolutionary_heritage_breaks_coverage
    (landscape relics historicDistricts overseasHeritage : Bool) :
    coversProtectionThemes landscape relics historicDistricts overseasHeritage false = false := by
  simp [coversProtectionThemes]

example : coversProtectionThemes true true true true true = true := by decide
example : coversProtectionThemes true true true true false = false := by decide
```

</details>

### [潮州市古茶树保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8)

索引公布日 2023-08-29，施行日 2023-10-01。

> 第十二条　市、县（区）人民政府林业主管部门按分级保护的要求，定期组织实施古茶树资源调查、登记，建立古茶树图文档案、电子信息数据库，并对古茶树资源进行动态管理，每十年组织开展一次古茶树资源普查。

[第 12 条 · 古茶树资源普查 · 查看 Lean 形式化](潮州市古茶树保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树资源普查。林业主管部门每十年组织开展一次普查。以距上次普查的完整年数表示期限。 -/
def surveyDue (elapsedYears : Nat) : Bool := decide (10 ≤ elapsedYears)

theorem survey_tenth_year_boundary :
    surveyDue 9 = false ∧ surveyDue 10 = true := by decide

example : surveyDue 10 = true := by decide
example : surveyDue 9 = false := by decide
```

</details>

> 第十五条　古茶树所有权人、实际经营权人不得对古茶树进行整株更新，在不破坏古茶树生长环境和正常生长的前提下，可以依照经营习惯或者技术规程从事下列活动：
> （一）对古茶树进行养护，采用农业防治、生物防治、物理机械防治等措施科学防治古茶树病虫害；
> （二）种植有利于古茶树生长的植物，优先施用有机肥；
> （三）对古茶树进行利用，实行因地、因树、因时制宜保护性采摘，合理采摘叶、花、果、枝；
> （四）其他有利于古茶树保护的活动。

[第 15 条 · 古茶树保护性采摘的条件 · 查看 Lean 形式化](潮州市古茶树保护条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 古茶树保护性采摘的条件。古茶树所有权人或实际经营权人须同时避免破坏生长环境和正常生长，并依经营习惯或者技术规程进行保护性采摘。 -/
def protectivePickingAllowed
    (environmentIntact normalGrowth followsPractice followsProtocol : Bool) : Bool :=
  environmentIntact && normalGrowth && (followsPractice || followsProtocol)

theorem growth_damage_blocks_picking (environmentIntact followsPractice followsProtocol : Bool) :
    protectivePickingAllowed environmentIntact false followsPractice followsProtocol = false := by
  cases environmentIntact <;> rfl

example : protectivePickingAllowed true true false true = true := by decide
example : protectivePickingAllowed true false true true = false := by decide
```

</details>

> 第二十五条　人民检察院在履行职责中发现破坏古茶树生长环境、古茶树资源等行为损害国家利益或者社会公共利益的，依法提出检察建议、支持起诉或者提起公益诉讼。

[第 25 条 · 检察机关依法采取措施的触发条件 · 查看 Lean 形式化](潮州市古茶树保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 检察机关依法采取措施的触发条件。检察机关履职发现破坏行为，且国家利益或社会公共利益受损时触发本条规定的措施。 -/
def prosecutorialTrigger (discoveredOnDuty harmsState harmsPublic : Bool) : Bool :=
  discoveredOnDuty && (harmsState || harmsPublic)

theorem no_duty_discovery_no_trigger (harmsState harmsPublic : Bool) :
    prosecutorialTrigger false harmsState harmsPublic = false := by rfl

example : prosecutorialTrigger true false true = true := by decide
example : prosecutorialTrigger true false false = false := by decide
```

</details>

### [潮州市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74)

索引公布日 2026-10-09，施行日 2026-10-15。

> 第三条　市容和环境卫生管理工作实行统一领导、属地管理、分区负责、专业服务、公众参与、社会监督的原则。

[第 3 条 · 市容和环境卫生管理原则 · 查看 Lean 形式化](潮州市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市容和环境卫生管理原则。以六项列明原则作为完整性检查。 -/
def article3Check (unifiedLeadership territorialManagement districtResponsibility professionalService publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && territorialManagement && districtResponsibility && professionalService && publicParticipation && socialOversight

theorem managementPrinciplesIncludeUnifiedLeadership territorialManagement districtResponsibility professionalService publicParticipation socialOversight :
    article3Check false territorialManagement districtResponsibility professionalService publicParticipation socialOversight = false := rfl

example : article3Check true true true true true true = true := rfl
example : article3Check false true true true true true = false := rfl
```

</details>

> 第六条　城市管理和综合执法部门或者本条例规定的其他职能部门，可以在其法定权限内将本条例规定的行政处罚权书面委托符合《中华人民共和国行政处罚法》第二十一条规定条件的组织实施。
> 在潮州古城区域内，城市管理和综合执法部门可以在其法定权限内书面委托潮州古城管理委员会实施本条例所规定的行政许可权、行政处罚权以及与之相关的行政检查权。

[第 6 条 · 第一款行政处罚书面委托 · 查看 Lean 形式化](潮州市城市市容和环境卫生管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款行政处罚书面委托。有权职能部门须在法定权限内书面委托符合规定条件的组织。 -/
def article6Check (withinStatutoryAuthority writtenDelegation organizationMeetsConditions : Bool) : Bool :=
  withinStatutoryAuthority && writtenDelegation && organizationMeetsConditions

theorem penaltyDelegationNeedsLegalAuthority writtenDelegation organizationMeetsConditions :
    article6Check false writtenDelegation organizationMeetsConditions = false := rfl

example : article6Check true true true = true := rfl
example : article6Check false true true = false := rfl
```

</details>

> 第四十九条　违反本条例市容管理规定的，按照下列规定予以处罚：
> （一）违反本条例第十二条的规定，责任人不履行市容和环境卫生责任区相应义务的，由市、县（区）城市管理和综合执法部门责令其纠正违法行为、采取补救措施；逾期不改正的，处一千元以上一万元以下的罚款。
> （二）违反本条例第十六条第三款规定，在广场、公园和中心城区城市道路两侧的公共设施或者临街建（构）筑物门窗、阳台、平台、观景台、天台、外墙、外走廊等堆放、吊挂或者张贴有碍市容的物品的，由市、县（区）城市管理和综合执法部门责令其纠正违法行为、采取补救措施，可以处警告或者一百元以上五百元以下的罚款。
> （三）违反本条例第十七条第一款规定，临街建（构）筑物外立面的各类附属设施未按照城市容貌标准规范设置的，由市、县（区）城市管理和综合执法部门责令限期改装或者拆除；逾期未改装或者未拆除的，依法强制拆除，可以处五百元以上二千元以下的罚款。违反本条例第十七条第二款规定，空调外机冷却水向外排放的，由市、县（区）城市管理和综合执法部门责令限期改正，可以处一百元以上五百元以下的罚款。
> （四）违反本条例第十八条第二款规定，挖掘施工现场未设置明显的安全标志和防围设施的，或者施工作业完毕后未及时清理现场的，由市、县（区）城市管理和综合执法部门责令限期改正，并可以处二万元以下的罚款。损坏城市道路的，应当修复或者给予赔偿。
> （五）违反本条例第十九条第二款规定，运输砂石、水泥、煤炭、渣土、泥浆、瓷泥等散装、流体物料的车辆，未采取密闭或者其他措施防止物料遗撒的，由市、县（区）城市管理和综合执法部门责令改正，处五千元以上二万元以下的罚款，公安机关交通管理部门、住房城乡建设、交通运输主管部门等应当协助取证；未按照规定的路线和通行时间行驶的，由公安机关交通管理部门责令改正，处五千元以上二万元以下的罚款；拒不改正的，车辆不得上道路行驶。
> （六）违反本条例第二十条第四款规定，对城市道路上的井盖、沟盖未及时更换、修复、补缺、正位的，由市、县（区）城市管理和综合执法部门责令限期改正，可以处二万元以下的罚款；造成损失的，应当依法承担赔偿责任。
> （七）违反本条例第二十一条第五款规定，擅自在城市道路停车泊位设置障碍物的，由市、县（区）城市管理和综合执法部门责令清除障碍，可以处警告或者二百元的罚款。擅自施划城市道路停车泊位的，由公安机关交通管理部门责令改正，对个人处五千元的罚款，对单位处二万元的罚款，有违法所得的，没收违法所得；擅自铲除城市道路停车泊位标线的，造成严重后果，尚不构成犯罪的，由公安机关交通管理部门处二百元以上二千元以下的罚款。
> （八）违反本条例第二十二条第一款规定，互联网租赁自行车、电动自行车经营者未取得投放数额或者超额投放车辆用于租赁经营的，由市、县（区）城市管理和综合执法部门责令限期改正；逾期未改正的，处一万元以上十万元以下的罚款，并可没收违规投放的车辆。违反本条例第二十二条第二款规定，互联网租赁自行车、电动自行车经营者未及时清理在指定停放点以外乱停放的车辆，由城市管理和综合执法部门责令限期改正、恢复原状，占用绿地的，可以按照乱停放占用的面积，处以每平方米三百元以上六百元以下的罚款，不足一平方米的按一平方米计；占用市政道路非机动车道（包括人行步道）的，可以处一千元以上五千元以下的罚款；拒不改正的，处二万元以上五万元以下的罚款。乱停放影响道路交通秩序的，由公安机关交通管理部门依法处理。
> （九）违反本条例第二十三条第一款规定，占用绿道（含盲道）堆放物品或者设置障碍拦截行人、车辆的，由市、县（区）城市管理和综合执法部门责令清除障碍，可以处警告或者二百元的罚款。
> （十）违反本条例第二十五条第二款规定的，户外广告设置人对外型污损、图文残缺、灯光显示不全等影响市容或者存在安全隐患的户外广告等设施未及时维修、更换或者拆除的，由市、县（区）城市管理和综合执法部门责令限期改正，逾期未改正的，对单位处五千元以上三万元以下的罚款，对个人处以五百元以上一千元以下的罚款。违反本条例第二十五条第四款规定，未经批准擅自设置大型户外广告，或者未按照批准要求设置大型户外广告的，或者批准设置期限届满后未及时拆除的，由市、县（区）城市管理和综合执法部门责令停止违法行为，限期清理、拆除或者采取其他补救措施；逾期未清理、拆除或者采取其他补救措施的，经县级以上人民政府批准，由城市管理和综合执法部门依法组织强制拆除，并可以对单位处以一万元以上五万元以下的罚款，对个人处以五百元以上一千元以下的罚款。
> （十一）违反本条例第二十六条第一款第一项、第二项和第二款规定，擅自在城市建筑物、设施上张挂、张贴宣传品等，在城市建筑物、构筑物、城市道路、树木以及其他户外设施或者公共场所涂写、刻画，或者经批准设置临时宣传品到期后未及时清理的，由市、县（区）城市管理和综合执法部门责令改正，可以处五百元以上五千元以下的罚款。违反本条例第二十六条第一款第三项，擅自往他人交通工具上投放广告印刷品的，由市、县（区）城市管理和综合执法部门责令改正，对广告主处五千元以上三万元以下的罚款。
> （十二）违反本条例第二十八条规定，城市雕塑、街景艺术品和其他景观设施出现污损、毁坏，设置或者管理单位不按规定及时清洗、整修或者拆除，由市、县（区）城市管理和综合执法部门责令限期改正，逾期不改正的，处以二百元以上二千元以下的罚款。
> （十三）违反本条例第二十九条第一款规定，擅自在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施，影响市容的，由市、县（区）城市管理和综合执法部门责令停止违法行为，限期清理、拆除或者采取其他补救措施，可以处二千元以上二万元以下的罚款；需强制拆除的，经县级以上人民政府批准，由城市管理和综合执法部门依法组织强制拆除。违反本条例第二十九条第三款规定，经批准临时占用街道两侧和公共场地，在建设或者活动结束后没有在规定期限拆除、清理临时设置的设施和产生的废弃物的，市、县（区）城市管理和综合执法部门可以处五百元以上二千元以下的罚款。
> （十四）违反本条例第三十条第一款规定，擅自占用街道两侧和道路、桥梁、人行天桥、地下通道、广场、各类建筑退让区域等公共场地设摊经营、兜售物品，影响市容的，由市、县（区）城市管理和综合执法部门责令改正，拒不改正的，处警告或者一百元以上一千元以下的罚款。
> （十五）违反本条例第三十一条第一款规定，擅自在城市道路上空、公共场所以及楼宇之间新设架空管线的，由市、县（区）城市管理和综合执法部门责令限期改正；逾期不改正的，处二千元以上二万元以下的罚款。

[第 49 条 · 第一项责任区义务逾期不改的罚款 · 查看 Lean 形式化](潮州市城市市容和环境卫生管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项责任区义务逾期不改的罚款。责任人不履行责任区义务，经责令纠正并采取补救措施后逾期不改的，罚款一千至一万元。 -/
def article49FineInRange (yuan : Nat) : Prop :=
  1000 ≤ yuan ∧ yuan ≤ 10000

theorem responsibilityAreaFineIncludesMinimum : article49FineInRange 1000 := by unfold article49FineInRange; decide

example : article49FineInRange 10000 := by unfold article49FineInRange; decide
example : ¬ article49FineInRange 10001 := by unfold article49FineInRange; decide
```

</details>

> 第五十条　违反本条例环境卫生管理规定的，按照下列规定予以处罚：
> （一）违反本条例第三十四条第二款规定，损坏环境卫生设施的，由市、县（区）城市管理和综合执法部门责令恢复原状，可以处修复费用或者重建价一倍以上三倍以下罚款。擅自拆除环境卫生设施的，由市、县（区）城市管理和综合执法部门责令停止违法行为、采取补救措施，可以处原环境卫生设施造价一倍以上三倍以下罚款。未按批准的拆迁方案进行拆迁的，由市、县（区）城市管理和综合执法部门责令停止违法行为、采取补救措施，可以处五百元以上五千元以下的罚款。涉及关闭、闲置或者拆除生活垃圾处理设施、场所的，按照《中华人民共和国生态环境法典》规定执行。
> （二）违反本条例第三十六条第三款规定，未在指定的地点分类投放生活垃圾的，由市、县（区）城市管理和综合执法部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。违反本条例第三十六条第四款规定，擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾的，由市、县（区）城市管理和综合执法部门责令停止违法行为，采取治理措施消除污染，没收违法所得，并处十万元以上一百万元以下的罚款；情节严重的，责令限制生产、停产整治；拒不采取治理措施的，指定有治理能力的单位代为治理，所需费用由违法者承担。个人擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧个人产生的生活垃圾的，由市、县（区）城市管理和综合执法部门责令改正，处一百元以上一千元以下的罚款。
> （三）违反本条例第三十七条第一款规定的，产生、收集厨余垃圾的单位和其他生产经营者未将厨余垃圾交由具有相应资质条件的单位进行无害化处理的，由市、县（区）城市管理和综合执法部门责令改正，对单位处十万元以上一百万元以下的罚款，对个人处一百元以上五百元以下的罚款；有违法所得的，没收违法所得。
> （四）违反本条例第三十八条第一款规定，排放油烟的餐饮服务业经营者未安装油烟净化等污染防治设施，未保持正常使用油烟净化等污染防治设施，或者未采取其他油烟净化措施，致使超过排放标准排放油烟污染物的，由市、县（区）城市管理和综合执法部门责令改正，处五千元以上五万元以下的罚款；拒不改正的，责令停业整治。违反本条例第三十八条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，由市、县（区）城市管理和综合执法部门责令改正；拒不改正的，责令关闭，并处二万元以上十万元以下的罚款。违反本条例第三十八条第四款规定，封堵、改变专用烟道和向城市地下排水管道排放油烟的，由市、县（区）城市管理和综合执法部门责令限期改正；逾期不改正的，处五千元以上二万元以下的罚款。
> （五）违反本条例第三十九条第一款规定，在建筑物外墙装修、装饰作业或者临街铺面装修作业时，未采取设置护栏或者围布遮挡等防护措施或者未妥善处置产生的污水、渣土或者废弃物，影响公共环境卫生的，由市、县（区）城市管理和综合执法部门责令其纠正违法行为、采取补救措施，可以并处警告、二百元以上二千元以下的罚款。
> （六）违反本条例第四十条第二款规定，未按分类规定将体积较大的废弃物品预约处理或者投放到专门收集点的，由市、县（区）城市管理和综合执法部门责令改正；拒不改正的，对单位处五万元以上五十万元以下的罚款，对个人处一百元以上五百元以下的罚款。
> （七）违反本条例第四十二条规定，在县（区）人民政府禁止的时段和区域内露天烧烤食品或者为露天烧烤食品提供场地的，由市、县（区）城市管理和综合执法部门责令改正，没收烧烤工具和违法所得，并处五百元以上五千元以下的罚款；拒不改正的，处五千元以上二万元以下的罚款。
> （八）违反本条例第四十三条第一款规定，从事经营性机动车辆清洗或者维修活动未采取措施导致污水、油污流溢或者废弃物向外散落，影响周围环境卫生的，由市、县（区）城市管理和综合执法部门责令限期改正；拒不改正的，处五百元以上三千元以下的罚款；违反本条例第四十三条第二款规定占用城市道路或者公共场地从事经营性机动车辆清洗或者维修业务的，由市、县（区）城市管理和综合执法部门责令限期改正；逾期不改正的，对个人处二百元以上五百元以下的罚款，对单位处五百元以上二千元以下的罚款。
> （九）违反本条例第四十四条规定，废旧物品收购场所未采取有效措施，导致废旧物品向外散落，影响周围环境卫生的，由市、县（区）城市管理和综合执法部门责令废旧物品收购单位或者个人限期改正；逾期不改正的，处五百元以上二千元以下的罚款。
> （十）违反本条例第四十六条第一款规定，在城区饲养家畜家禽影响环境的，由市、县（区）城市管理和综合执法部门责令限期处理；逾期未处理的，予以没收，处一百元以上二百元以下的罚款。违反本条例第四十六条第三款规定，未即时清理宠物的粪便等排泄物，污染市容环境卫生的，由市、县（区）城市管理和综合执法部门责令改正，清除污物，处一百元以上二百元以下的罚款。
> （十一）违反本条例第四十七条第一项至第三项规定，由市、县（区）城市管理和综合执法部门责令改正，可以处一百元以上一千元以下的罚款；乱扔动物尸体，由市、县（区）城市管理和综合执法部门责令限期改正或者采取补救措施，可以处每头（只）五十元以上五百元以下的罚款。

[第 50 条 · 第九项废旧物品散落逾期不改的罚款 · 查看 Lean 形式化](潮州市城市市容和环境卫生管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九项废旧物品散落逾期不改的罚款。废旧物品收购场所未有效防止物品散落并影响环境卫生，经责令限期改正而逾期不改的，罚款五百至二千元。 -/
def article50FineInRange (yuan : Nat) : Prop :=
  500 ≤ yuan ∧ yuan ≤ 2000

theorem recyclablesLitterFineIncludesMinimum : article50FineInRange 500 := by unfold article50FineInRange; decide

example : article50FineInRange 2000 := by unfold article50FineInRange; decide
example : ¬ article50FineInRange 2001 := by unfold article50FineInRange; decide
```

</details>

> 第五十五条　本条例自2026年10月15日起施行。

[第 55 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261015 day

theorem boundary : ¬ started 20261014 ∧ started 20261015 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [潮州市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac)

索引公布日 2018-12-27，施行日 2019-01-15。

> 第三条　扬尘污染防治工作坚持政府主导、公众参与、预防为主、防治结合、综合治理的原则。

[第 3 条 · 扬尘污染防治原则 · 查看 Lean 形式化](潮州市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 扬尘污染防治原则。以条文列出的五项原则作为完整性检查。 -/
def article3Check (governmentLeadership publicParticipation preventionFirst preventionWithControl integratedGovernance : Bool) : Bool :=
  governmentLeadership && publicParticipation && preventionFirst && preventionWithControl && integratedGovernance

theorem dustControlPrinciplesIncludeGovernmentLeadership publicParticipation preventionFirst preventionWithControl integratedGovernance :
    article3Check false publicParticipation preventionFirst preventionWithControl integratedGovernance = false := rfl

example : article3Check true true true true true = true := rfl
example : article3Check false true true true true = false := rfl
```

</details>

> 第十条　建设工程施工应当符合下列扬尘污染防治要求：
> （一）将扬尘污染防治措施、负责人、扬尘监督管理主管部门、举报方式与途径等信息张贴在施工围挡外围，接受社会监督。
> （二）在施工现场配备扬尘污染防治管理人员，按日做好包括覆盖面积、出入洗车次数及持续时间、洒水次数及持续时间等内容的扬尘污染防治措施实施情况记录。
> （三）施工工地周围按照规范要求设置连续硬质密闭围挡或者围墙，围挡或者围墙底部应当设置不低于三十厘米的硬质防溢座。需要拆除围挡、围墙及防溢座的，应当采取洒水、喷雾等有效措施防治扬尘污染。
> （四）施工工地出入口内侧应当设置车辆冲洗设施，驶离工地的机动车应当冲洗干净，保持施工工地出入口通道清洁，不得有泥浆、泥土和建筑垃圾。
> （五）施工工地内作业的裸露地面应当采取洒水、喷洒抑尘剂等措施；暂时不能开工的建设用地，土地使用权人应当对裸露地面进行覆盖、铺装；超过三个月的，应当进行绿化。
> （六）施工工地的出入口、材料堆放和加工区、生活区、主干道等区域应当采用混凝土硬底化、铺设礁渣、砾石或者其他功能相当的材料，并辅以洒水、喷洒抑尘剂和设置自动喷淋、喷雾系统等措施，防止扬尘。
> （七）施工工地内的散装物料、建筑土方、建筑垃圾和渣土应当及时清运；需要临时存放在施工工地的，应当集中堆放在围挡内，全部覆盖防尘网（布），或者辅以定期洒水、喷洒抑尘剂等措施。
> （八）土石方、地下工程、拆除、爆破等易产生扬尘的工程作业时，应当采取洒水抑尘和湿法施工等措施，防止扬尘；施工作业产生泥浆的，应当设置泥浆池、泥浆沟，确保泥浆不溢流。
> （九）在施工工地使用袋装水泥或现场搅拌混凝土的，应当采取封闭、降尘等有效的扬尘污染防治措施。
> （十）建筑施工脚手架外侧应当设置符合标准的密目防尘网（布）等有效扬尘污染防治设施，拆除时应当采取洒水、喷雾等防尘措施。

[第 10 条 · 第一、二项施工信息和记录义务 · 查看 Lean 形式化](潮州市扬尘污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二项施工信息和记录义务。施工围挡外围张贴规定信息，现场配备扬尘管理人员并逐日记录措施实施情况。 -/
def article10Check (requiredInformationPostedOutsideBarrier dustControlPersonnelAssigned dailyImplementationRecordsKept : Bool) : Bool :=
  requiredInformationPostedOutsideBarrier && dustControlPersonnelAssigned && dailyImplementationRecordsKept

theorem constructionRecordsNeedPublicPosting dustControlPersonnelAssigned dailyImplementationRecordsKept :
    article10Check false dustControlPersonnelAssigned dailyImplementationRecordsKept = false := rfl

example : article10Check true true true = true := rfl
example : article10Check false true true = false := rfl
```

</details>

> 第十三条　运输砂石、水泥、煤炭、渣土、泥浆、瓷泥等散装、流体物料的车辆，应当采取密闭或者其他措施防治物料遗撒造成扬尘污染，并按照公安机关交通管理部门规定的路线和通行时间行驶。

[第 13 条 · 散装或流体物料运输 · 查看 Lean 形式化](潮州市扬尘污染防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 散装或流体物料运输。此类车辆须防止物料遗撒，并遵守规定路线及通行时间。 -/
def article13Check (spillagePrevention designatedRoute designatedTravelTime : Bool) : Bool :=
  spillagePrevention && designatedRoute && designatedTravelTime

theorem bulkTransportRequiresSpillagePrevention designatedRoute designatedTravelTime :
    article13Check false designatedRoute designatedTravelTime = false := rfl

example : article13Check true true true = true := rfl
example : article13Check false true true = false := rfl
```

</details>

> 第十七条　城市建成区内的裸露土地，按照下列规定确定责任人进行绿化，不具备绿化条件的，应当实施覆盖或者硬化：
> （一）单位范围内的，由所在单位负责；
> （二）居住区内的，由物业服务企业负责；没有物业服务企业的，由其管理单位或者所在地镇人民政府、街道办事处负责；
> （三）市政道路、公共绿地、河道范围内的，由产权管理单位负责；
> （四）储备土地的，由土地储备管理机构负责；
> （五）空闲土地的，由土地使用权人负责；
> （六）其他区域的，由所在地镇人民政府、街道办事处负责。

[第 17 条 · 建成区裸露土地的绿化及替代措施 · 查看 Lean 形式化](潮州市扬尘污染防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建成区裸露土地的绿化及替代措施。有绿化条件时应绿化，否则应覆盖或硬化。 -/
def article17SurfaceComplies (canGreen greened covered hardened : Bool) : Bool :=
  if canGreen then greened else covered || hardened

theorem hardeningQualifiesWhereGreeningInfeasible (greened covered : Bool) :
    article17SurfaceComplies false greened covered true = true := by
  cases covered <;> rfl

example : article17SurfaceComplies false false true false = true := rfl
example : article17SurfaceComplies true false true true = false := rfl
```

</details>

> 第二十六条　市、县（区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案。在空气受到严重污染，发生或可能发生危害人体健康和安全的紧急情况时，市人民政府应当向社会发布重污染天气预警信息，并依据重污染天气的预警等级启动应急预案。根据应急需要，市人民政府可以采取责令有关企业停产或者限产、限制部分机动车行驶、禁止燃放烟花爆竹、停止工地土石方作业和建（构）筑物拆除施工、停止露天烧烤、停止幼儿园和学校组织的户外活动、组织开展人工影响天气作业等应急措施。

[第 26 条 · 市政府发布预警并启动预案的触发条件 · 查看 Lean 形式化](潮州市扬尘污染防治条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府发布预警并启动预案的触发条件。空气严重污染且发生或可能发生危害人体健康和安全的紧急情况时，市政府发布预警并按预警等级启动预案。 -/
def article26Check (severeAirPollution healthSafetyEmergencyActualOrPossible : Bool) : Bool :=
  severeAirPollution && healthSafetyEmergencyActualOrPossible

theorem municipalWarningRequiresSeverePollution healthSafetyEmergencyActualOrPossible :
    article26Check false healthSafetyEmergencyActualOrPossible = false := rfl

example : article26Check true true = true := rfl
example : article26Check false true = false := rfl
```

</details>

### [潮州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b)

索引公布日 2022-12-16，施行日 2023-01-01。

> 第十条　在遵循公共场所文明礼仪方面，自觉遵守下列规定：
> （一）在公共场所着装整洁得体，言行举止文明有礼；
> （二）等候服务依次排队，遵守公共场所设置的文明引导标识；
> （三）爱护公共设施，不得侵占、损毁或者以不恰当方式使用公共设施；
> （四）在公共场所不得大声喧哗，控制手机及其他电子产品外放音量，避免干扰他人；开展歌舞、健身、宣传等活动，应合理选择场地、时间，遵守噪声管理有关规定；
> （五）参加展览会、博览会、图书馆阅览等公众活动和文艺观演、体育观赛等，应当遵守活动现场秩序，服从文明引导；成年人应当教育、引导随行未成年人遵循文明礼仪；
> （六）遇突发事件应当服从现场指挥，配合应急处理，不盲目聚集围观；
> （七）其他公共场所文明行为规范。

[第 10 条 · 第二项等候服务 · 查看 Lean 形式化](潮州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项等候服务。等候服务需依次排队并遵守文明引导标识。 -/
def queueFollowsSignsCheck (queues followsSigns : Bool) : Bool :=
  queues && followsSigns

theorem QueueFollowsSigns (queues followsSigns : Bool) (h : queueFollowsSignsCheck queues followsSigns = true) : followsSigns = true := by
  simp [queueFollowsSignsCheck] at h
  exact h.2

example : queueFollowsSignsCheck true true = true := rfl
example : queueFollowsSignsCheck true false = false := rfl
```

</details>

> 第十一条　在维护公共卫生方面，自觉遵守下列规定：
> （一）维护公共场所干净、整洁；
> （二）依法依规分类投放垃圾和排污；
> （三）不在禁止吸烟的场所、区域和公共交通工具内吸烟；
> （四）在公共场所咳嗽、打喷嚏时遮掩口鼻，呼吸道传染性疾病患者外出时佩戴口罩；
> （五）不随地吐痰、便溺、乱扔烟头和其他废弃物；
> （六）不在禁止露天焚烧的区域焚烧秸杆、落叶、杂草等产生烟尘污染的物质；
> （七）不在城市建成区内违规饲养家禽家畜；
> （八）不在交通护栏、电力设施等公共设施上晾晒衣物；
> （九）临街商铺坐店经营，保持门前市容和环境卫生整洁、责任区内的设施、设备和绿地整洁；
> （十）不占用公共空间、占道经营、乱摆乱卖、乱贴乱挂；
> （十一）摊档不得违规排放废气、污水，污染路面；
> （十二）洗车场所不占用步行道，不违规排放污水，妨碍通行；
> （十三）农贸市场要及时进行清扫保洁，避免出现积水、异味、暴露性垃圾；
> （十四）其他公共卫生文明行为规范。

[第 11 条 · 第三项禁烟 · 查看 Lean 形式化](潮州市文明行为促进条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项禁烟。吸烟地点为禁烟场所、禁烟区域或公共交通工具之一时，触发本项禁止。 -/
def transitSmokingProhibitedCheck (smokes venue zone transit : Bool) : Bool :=
  smokes && (venue || zone || transit)

theorem TransitSmokingProhibited (smokes venue zone transit : Bool) (h : transitSmokingProhibitedCheck smokes venue zone transit = true) : smokes = true := by
  simp [transitSmokingProhibitedCheck] at h
  exact h.1

example : transitSmokingProhibitedCheck true false false true = true := rfl
example : transitSmokingProhibitedCheck true false false false = false := rfl
```

</details>

> 第十二条　在维护交通安全与秩序、文明出行方面，自觉遵守下列规定：
> （一）按照交通信号灯、交通标志、交通标线和交通警察的指挥通行；
> （二）驾驶机动车通过没有交通信号的交叉路口、行经人行横道和积水路段时，减速慢行，遵守让行有关规定；
> （三）驾驶机动车按规定鸣喇叭、使用灯光，遇到停车排队等候或者缓慢行驶时依次交替通行；
> （四）驾驶机动车遇到正在执行紧急任务的警车、消防车、救护车、工程救险车应当主动让行，非紧急情况不得占用应急车道；
> （五）驾驶非机动车在非机动车道内或者道路两侧行驶，不逆行，不乱穿马路；
> （六）驾驶、乘坐机动车按规定使用安全带，驾驶、乘坐摩托车、电动自行车按规定佩戴安全头盔；
> （七）车辆不得乱停乱放，不得以设置地锁、地桩等障碍物的方式占用停车位、盲道、消防车通道等，妨碍其他车辆和行人通行；
> （八）出租车驾驶员按照规定使用计价器，不拒载，不途中甩客，不故意绕道行驶；
> （九）警车、消防车、救护车、工程救险车非执行紧急任务时，不使用警报器、标志灯具，不享有道路优先通行权；
> （十）乘坐公共交通工具应有序候车，主动为老、弱、病、孕、幼、残等需要帮助的乘客让座，不妨碍安全驾驶；
> （十一）驾驶机动车不随意变更车道，不疲劳驾驶，不向道路上抛撒物品，不拨打接听手持电话；
> （十二）共享出行工具运营企业及时清理违规停放、存在安全隐患和不能使用的车辆；
> （十三）行人不得在人行横道、过街设施坐卧、停留或者嬉闹，不得跨越或者倚坐道路隔离设施，不得在机动车道兜售、发放物品；
> （十四）其他交通文明行为规范。

[第 12 条 · 第八项出租车服务 · 查看 Lean 形式化](潮州市文明行为促进条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八项出租车服务。出租车驾驶员应按规定计价，且不拒载、不甩客、不故意绕道。 -/
def taxiAvoidsDeliberateDetoursCheck (usesMeter accepts continuesRide avoidsDetours : Bool) : Bool :=
  usesMeter && accepts && continuesRide && avoidsDetours

theorem TaxiAvoidsDeliberateDetours (usesMeter accepts continuesRide avoidsDetours : Bool) (h : taxiAvoidsDeliberateDetoursCheck usesMeter accepts continuesRide avoidsDetours = true) : avoidsDetours = true := by
  simp [taxiAvoidsDeliberateDetoursCheck] at h
  exact h.2

example : taxiAvoidsDeliberateDetoursCheck true true true true = true := rfl
example : taxiAvoidsDeliberateDetoursCheck true true true false = false := rfl
```

</details>

> 第十三条　在维护城乡社区公共文明方面，自觉遵守下列规定：
> （一）遵守村规民约、居民公约、社区管理规约，配合社区工作者、物业服务企业依法依规开展服务和管理工作；
> （二）邻里之间和睦相处，依法、友善处理矛盾纠纷；
> （三）不从建筑物、构筑物内向外抛掷物品；
> （四）不违法违规搭建建筑物、构筑物；
> （五）遵守电动车消防安全管理有关规定，将电动车停放在安全地点，确保充电安全，不在建筑物内的共用通道、电梯间、楼梯间、安全出口处等公共区域停放电动自行车、电动摩托车和电动三轮车或者为其充电；
> （六）进行装修装饰作业，应当自觉遵守作业、作息时间和噪声管理等有关规定；
> （七）爱护社区公共绿地和设施，不占用公共绿地，不损坏公共设施；
> （八）文明开展民俗活动；
> （九）其他社区文明行为规范。

[第 13 条 · 第五项共用区域 · 查看 Lean 形式化](潮州市文明行为促进条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项共用区域。在建筑物公共区域停放所列电动车或为其充电均属于本项禁止。 -/
def sharedAreaVehicleActivityRequiredCheck (sharedArea coveredVehicle parking charging : Bool) : Bool :=
  sharedArea && coveredVehicle && (parking || charging)

theorem SharedAreaVehicleActivityRequired (sharedArea coveredVehicle parking charging : Bool) (h : sharedAreaVehicleActivityRequiredCheck sharedArea coveredVehicle parking charging = true) : parking = true ∨ charging = true := by
  simp [sharedAreaVehicleActivityRequiredCheck] at h
  exact h.2

example : sharedAreaVehicleActivityRequiredCheck true true false true = true := rfl
example : sharedAreaVehicleActivityRequiredCheck true true false false = false := rfl
```

</details>

### [潮州市生物多样性保护条例](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45)

索引公布日 2024-08-12，施行日 2024-09-01。

> 第一条　为了促进和保护生物多样性，推进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国环境保护法》《中华人民共和国野生动物保护法》《中华人民共和国野生植物保护条例》等法律法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的。立法兼顾生物多样性保护、生态文明建设与人与自然和谐共生。 -/
def purposeIncludesCoexistenceCheck (protects advancesEcology coexistence : Bool) : Bool :=
  protects && advancesEcology && coexistence

theorem PurposeIncludesCoexistence (protects advancesEcology coexistence : Bool)
    (h : purposeIncludesCoexistenceCheck protects advancesEcology coexistence = true) : coexistence = true := by
  simp [purposeIncludesCoexistenceCheck] at h
  exact h.2

example : purposeIncludesCoexistenceCheck true true true = true := rfl
example : purposeIncludesCoexistenceCheck true true false = false := rfl
```

</details>

> 第二条　本条例适用于本市行政区域内生物多样性的保护、利用和管理等活动。
> 本条例所称生物多样性，是指动物、植物、微生物与环境形成的生态复合体以及与此相关的各种生态过程的总和，包括生态系统多样性、物种多样性和基因多样性。

[第 2 条 · 第一款适用范围 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款适用范围。市内开展的保护、利用或管理活动属于第一款范围。 -/
def scopeRequiresCoveredActivityCheck (inCity conservation use management : Bool) : Bool :=
  inCity && (conservation || use || management)

theorem ScopeRequiresCoveredActivity (inCity conservation use management : Bool)
    (h : scopeRequiresCoveredActivityCheck inCity conservation use management = true) : (conservation = true ∨ use = true) ∨ management = true := by
  simp [scopeRequiresCoveredActivityCheck] at h
  exact h.2

example : scopeRequiresCoveredActivityCheck true false false true = true := rfl
example : scopeRequiresCoveredActivityCheck false true false false = false := rfl
```

</details>

> 第三条　生物多样性保护应当遵循保护优先、持续利用、科学管理、公众参与、惠益分享的原则。

[第 3 条 · 保护原则 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护原则。同时检验保护优先、持续利用、科学管理、公众参与和惠益分享。 -/
def principlesRequireBenefitSharingCheck (priority sustainable scientific publicParticipation benefitSharing : Bool) : Bool :=
  priority && sustainable && scientific && publicParticipation && benefitSharing

theorem PrinciplesRequireBenefitSharing (priority sustainable scientific publicParticipation benefitSharing : Bool)
    (h : principlesRequireBenefitSharingCheck priority sustainable scientific publicParticipation benefitSharing = true) : benefitSharing = true := by
  simp [principlesRequireBenefitSharingCheck] at h
  exact h.2

example : principlesRequireBenefitSharingCheck true true true true true = true := rfl
example : principlesRequireBenefitSharingCheck true true true true false = false := rfl
```

</details>

> 第四条　市、县（区）人民政府应当将生物多样性保护内容纳入国民经济和社会发展规划、国土空间规划等相关规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。

[第 4 条 · 地方政府规划义务 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方政府规划义务。纳入相关规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningRequiresPublicationCheck (incorporated conservationPlan actionPlan publishedImplemented : Bool) : Bool :=
  incorporated && (conservationPlan || actionPlan) && publishedImplemented

theorem PlanningRequiresPublication (incorporated conservationPlan actionPlan publishedImplemented : Bool)
    (h : planningRequiresPublicationCheck incorporated conservationPlan actionPlan publishedImplemented = true) : publishedImplemented = true := by
  simp [planningRequiresPublicationCheck] at h
  exact h.2

example : planningRequiresPublicationCheck true false true true = true := rfl
example : planningRequiresPublicationCheck true true false false = false := rfl
```

</details>

> 第二十五条　市、县（区）人民政府鼓励和支持公民、法人和其他组织对重要的原产或者特有的具有重大价值潜力的野生生物遗传资源、农业遗传资源和相关传统知识进行开发研究和可持续利用。

[第 25 条 · 市、县（区）人民政府的鼓励和支持对象 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市、县（区）人民政府的鼓励和支持对象。对象为公民、法人或其他组织，活动为条文所列重要资源及相关传统知识的开发研究和可持续利用 -/
inductive ActivityActor where
  | citizen | legalPerson | otherOrganization
deriving DecidableEq

def encouragesAndSupports (isCityOrCountyDistrictGov listedActivity : Bool)
    (actor : ActivityActor) : Bool :=
  isCityOrCountyDistrictGov && listedActivity &&
    (actor == .citizen || actor == .legalPerson || actor == .otherOrganization)

theorem listedRecipientsQualify (actor : ActivityActor) :
    encouragesAndSupports true true actor = true := by
  cases actor <;> decide

example : encouragesAndSupports true true .otherOrganization = true := by decide
example : encouragesAndSupports true false .citizen = false := by decide
example : encouragesAndSupports false true .legalPerson = false := by decide
```

</details>

> 第二十八条　市、县（区）人民政府建立健全本行政区域内生物遗传资源以及相关传统知识获取与惠益分享制度，促进特有经济作物、农作物、林木、花卉、畜、禽、鱼等乡土优良品种及其种质资源开发和可持续利用。
> 任何单位和个人在获取本行政区域内生物遗传资源以及相关传统知识时，应当遵守法律法规，并事先征得相关单位和生物遗传资源以及相关传统知识持有人同意，鼓励签署惠益分享协议，确保生物遗传资源以及相关传统知识持有人和合作开发方之间能够公平公正地分享利益。

[第 28 条 · 行政区域内的获取与惠益分享制度及第二款的法定要求 · 查看 Lean 形式化](潮州市生物多样性保护条例.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政区域内的获取与惠益分享制度及第二款的法定要求。市、县（区）人民政府应建立健全制度。单位和个人获取相关资源或知识须遵守法律法规并事先取得相关单位及持有人同意，惠益分享协议属于鼓励事项 -/
def mustEstablishAccessAndBenefitSharingSystem
    (isCityOrCountyDistrictGov inItsAdministrativeArea : Bool) : Bool :=
  isCityOrCountyDistrictGov && inItsAdministrativeArea

def meetsArticle28AccessRequirements
    (compliesWithLaw relatedUnitsConsentInAdvance holdersConsentInAdvance : Bool) : Bool :=
  compliesWithLaw && relatedUnitsConsentInAdvance && holdersConsentInAdvance

theorem accessRequiresAllThree (law units holders : Bool) :
    meetsArticle28AccessRequirements law units holders = true ↔
      law = true ∧ units = true ∧ holders = true := by
  cases law <;> cases units <;> cases holders <;> decide

example : mustEstablishAccessAndBenefitSharingSystem true true = true := by decide
example : mustEstablishAccessAndBenefitSharingSystem true false = false := by decide
example : meetsArticle28AccessRequirements true true true = true := by decide
example : meetsArticle28AccessRequirements true true false = false := by decide
```

</details>

### [潮州市红色文化资源保护利用条例](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8)

索引公布日 2021-12-16，施行日 2022-01-01。

> 第三条　本条例所称红色文化资源是指新民主主义革命、社会主义革命和建设、改革开放以来，传播马克思主义和中国共产党团结带领人民进行革命活动所形成的具有纪念、教育意义或者史料价值的旧址、遗址、遗迹、建筑、纪念设施和可移动实物，以及新中国成立后兴建的与新民主主义革命、社会主义革命和建设、改革开放有关的纪念设施。包括：
> （一）重要机构旧址、重要事件旧址、重要战役战斗遗址；
> （二）重要领导人的故居、旧居、活动地、纪念设施及其遗物；
> （三）革命烈士事迹发生地、烈士纪念设施或墓地，包括新中国成立后兴建的涉及新民主主义革命的各类纪念馆、陈列馆、纪念园、纪念碑、纪念亭、烈士陵园等纪念设施；
> （四）反映革命历史、革命精神的重要文献资料和其他代表性可移动实物；
> （五）法律法规规定需要保护利用的其他红色文化资源。

[第 3 条 · 第一句历史形成类资源 · 查看 Lean 形式化](潮州市红色文化资源保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一句历史形成类资源。历史形成类资源须具备规定历史渊源，并具有纪念、教育意义或史料价值之一。 -/
def historicResourceRequiresValueCheck (historicalOrigin coveredForm memorial educational historicalEvidence : Bool) : Bool :=
  historicalOrigin && coveredForm && (memorial || educational || historicalEvidence)

theorem HistoricResourceRequiresValue (historicalOrigin coveredForm memorial educational historicalEvidence : Bool)
    (h : historicResourceRequiresValueCheck historicalOrigin coveredForm memorial educational historicalEvidence = true) : (memorial = true ∨ educational = true) ∨ historicalEvidence = true := by
  simp [historicResourceRequiresValueCheck] at h
  exact h.2

example : historicResourceRequiresValueCheck true true false true false = true := rfl
example : historicResourceRequiresValueCheck true true false false false = false := rfl
```

</details>

> 第十二条　任何单位或者个人认为红色文化资源应当列入保护名录的，可以向红色文化资源所在地的县（区）人民政府文化主管部门或者党史工作部门提出申报建议，并提供相关依据。

[第 12 条 · 申报建议 · 查看 Lean 形式化](潮州市红色文化资源保护利用条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申报建议。认为资源应当列名的单位或个人可向所在地县区文化主管部门或者党史工作部门提出建议，并提供依据。 -/
def listingProposalRequiresEvidenceCheck (supportsListing localCultureOffice localPartyHistoryOffice evidence : Bool) : Bool :=
  supportsListing && (localCultureOffice || localPartyHistoryOffice) && evidence

theorem ListingProposalRequiresEvidence (supportsListing localCultureOffice localPartyHistoryOffice evidence : Bool)
    (h : listingProposalRequiresEvidenceCheck supportsListing localCultureOffice localPartyHistoryOffice evidence = true) : evidence = true := by
  simp [listingProposalRequiresEvidenceCheck] at h
  exact h.2

example : listingProposalRequiresEvidenceCheck true false true true = true := rfl
example : listingProposalRequiresEvidenceCheck true true false false = false := rfl
```

</details>

> 第十七条　红色文化资源保护利用经费应当重点保障列入保护名录的项目，并主要用于以下支出：
> （一）红色文化资源保护规划编制；
> （二）红色文化资源调查、认定、档案管理；
> （三）保护单位标志制作、设置；
> （四）不可移动红色文化资源的修缮和抢救性保护；
> （五）可移动红色文化资源的征集、收购、修复等；
> （六）聘请红色文化资源保护管理人员；
> （七）促进红色文化资源传承利用的项目申报；
> （八）红色文化资源的理论和应用研究；
> （九）对红色文化资源保护作出突出贡献的单位和个人的奖励；
> （十）红色文化资源保护方面的其他支出。
> 保护利用经费实行专款专用，接受财政、审计监督。

[第 17 条 · 经费专项使用和监督 · 查看 Lean 形式化](潮州市红色文化资源保护利用条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 经费专项使用和监督。保护利用经费实行专款专用，并接受财政和审计监督。 -/
def fundsRequireAuditCheck (earmarked fiscalOversight auditOversight : Bool) : Bool :=
  earmarked && fiscalOversight && auditOversight

theorem FundsRequireAudit (earmarked fiscalOversight auditOversight : Bool)
    (h : fundsRequireAuditCheck earmarked fiscalOversight auditOversight = true) : auditOversight = true := by
  simp [fundsRequireAuditCheck] at h
  exact h.2

example : fundsRequireAuditCheck true true true = true := rfl
example : fundsRequireAuditCheck true true false = false := rfl
```

</details>

> 第二十四条　红色文化资源应当按照产权情况确定保护责任人：
> （一）红色文化资源为国有的，其使用人或者实际管理人为保护责任人；
> （二）红色文化资源为非国有的，其所有权人为保护责任人。所有权人、使用人、实际管理人另有约定的，从其约定；
> （三）红色文化资源的所有权人、使用人、实际管理人均不明确的，红色文化资源所在地的县（区）人民政府为保护责任人。

[第 24 条 · 第三项政府兜底 · 查看 Lean 形式化](潮州市红色文化资源保护利用条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项政府兜底。所有权人、使用人、实际管理人均不明确时，资源所在地县区政府负责保护。 -/
def fallbackRequiresUnknownManagerCheck (ownerUnknown userUnknown managerUnknown : Bool) : Bool :=
  ownerUnknown && userUnknown && managerUnknown

theorem FallbackRequiresUnknownManager (ownerUnknown userUnknown managerUnknown : Bool)
    (h : fallbackRequiresUnknownManagerCheck ownerUnknown userUnknown managerUnknown = true) : managerUnknown = true := by
  simp [fallbackRequiresUnknownManagerCheck] at h
  exact h.2

example : fallbackRequiresUnknownManagerCheck true true true = true := rfl
example : fallbackRequiresUnknownManagerCheck true true false = false := rfl
```

</details>

### [潮州市黄冈河流域水环境保护条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242)

索引公布日 2019-04-29，施行日 2019-04-29。

> 第十六条　饶平县人民政府应当按照广东省主体功能区产业发展指导目录和广东省企业投资项目准入负面清单的要求，严格限制和禁止不符合黄冈河流域生态环境功能定位的产业项目，优化产业布局，从源头上控制和减少对水环境的污染。

[第 16 条 · 饶平县人民政府管制产业项目的对象 · 查看 Lean 形式化](潮州市黄冈河流域水环境保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饶平县人民政府管制产业项目的对象。将属于产业项目且不符合黄冈河流域生态环境功能定位作为本条严格限制和禁止的对象条件，不区分具体应限制或禁止的项目。 -/
def industrialControlTarget (industrialProject fitsEcologicalFunction : Bool) : Bool :=
  industrialProject && !fitsEcologicalFunction

theorem compatible_project_outside_target (industrialProject : Bool) :
    industrialControlTarget industrialProject true = false := by
  cases industrialProject <;> rfl

example : industrialControlTarget true false = true := by decide
example : industrialControlTarget true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [潮州市促进茶产业高质量发展条例](原文/潮州市促进茶产业高质量发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 层级履行核对](条文补录4701.lean#L13) · [第 7 条 · 并列六项任务](条文补录1101.lean#L13) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [9](潮州市促进茶产业高质量发展条例.lean#L11) · [第 10 条 · 加强工作](条文补录1701.lean#L12) · [第 11 条 · 逐项履行核对](条文补录4301.lean#L12) · [12](潮州市促进茶产业高质量发展条例.lean#L33) · [13](潮州市促进茶产业高质量发展条例.lean#L53) · [第 14 条 · 并列三项任务](条文补录1101.lean#L26) · [第 15 条 · 按项核对政策支持](条文补录9301.lean#L12) · [第 16 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 17 条 · 鼓励事项](条文补录1501.lean#L26) · [第 18 条 · 清单义务适用](条文补录2001.lean#L13) · [第 19 条 · 分项禁止](条文补录301.lean#L14) · [20](潮州市促进茶产业高质量发展条例.lean#L71) · [第 21 条 · 加强工作](条文补录1701.lean#L25) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 23 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 24 条 · 数量下限](条文补录101.lean#L13) · [第 25 条 · 规定要求核对](条文补录1401.lean#L13) · [第 26 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 27 条 · 分项义务](条文补录301.lean#L33) · [第 28 条 · 禁止行为](条文补录001.lean#L14) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 30 条 · 层级履行核对](条文补录4701.lean#L28) · [第 31 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 33 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 34 条 · 鼓励职责核对](条文补录2801.lean#L13) · [第 35 条 · 鼓励事项](条文补录1501.lean#L54) · [第 36 条 · 罚款区间](条文补录001.lean#L30) · [第 37 条 · 罚款区间](条文补录001.lean#L44) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 条内完整释义与用语一致性](条文补录19401.lean#L12) · [第 40 条 · 何时开始施行](条文补录001.lean#L57) |
| [潮州市凤凰山区域生态环境保护条例](原文/潮州市凤凰山区域生态环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 决定审批主体](条文补录2201.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [4](潮州市凤凰山区域生态环境保护条例.lean#L11) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 7 条 · 并列义务](条文补录401.lean#L15) · [第 8 条 · 逐年办理](条文补录1201.lean#L13) · [第 9 条 · 工作日数余量](条文补录001.lean#L70) · [第 10 条 · 加强工作](条文补录1701.lean#L38) · [第 11 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 12 条 · 数量下限](条文补录101.lean#L27) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 14 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 15 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 16 条 · 并列三项任务](条文补录1101.lean#L39) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 18 条 · 并列四项任务](条文补录1101.lean#L52) · [第 19 条 · 并列两项任务](条文补录1101.lean#L65) · [第 20 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 21 条 · 分句条件义务](条文补录601.lean#L27) · [第 22 条 · 规划方案核对](条文补录1401.lean#L26) · [第 23 条 · 条件义务](条文补录401.lean#L28) · [24](潮州市凤凰山区域生态环境保护条例.lean#L35) · [第 25 条 · 分项禁止](条文补录301.lean#L51) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 27 条 · 责令事项核对](条文补录2601.lean#L12) · [第 28 条 · 罚款区间](数值规则.lean#L24) · [第 29 条 · 罚款区间](条文补录001.lean#L85) · [第 30 条 · 何时开始施行](条文补录001.lean#L105) |
| [潮州市制定地方性法规条例](原文/潮州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee) | 82 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](潮州市制定地方性法规条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 11 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 12 条 · 报告报送要求](条文补录2401.lean#L11) · [第 13 条 · 阶段义务](条文补录501.lean#L15) · [第 14 条 · 义务](行为规范001.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L16) · [第 16 条 · 报告报送要求](条文补录2401.lean#L24) · [第 17 条 · 职责分工事项](条文补录801.lean#L26) · [第 18 条 · 制定编制主体](条文补录2201.lean#L25) · [第 19 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L20) · [第 21 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 23 条 · 按项核对地方立法事项](条文补录9301.lean#L46) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 25 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 27 条 · 并列行为核对](条文补录2301.lean#L12) · [第 28 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 29 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 30 条 · 派员职责核对](条文补录2801.lean#L26) · [第 31 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 34 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 35 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 36 条 · 过半数](条文补录101.lean#L39) · [第 37 条 · 日数余量](条文补录001.lean#L118) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 39 条 · 按项核对地方立法事项](条文补录9301.lean#L63) · [第 40 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 41 条 · 条件义务](条文补录401.lean#L41) · [第 42 条 · 并列行为核对](条文补录2301.lean#L26) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 44 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 45 条 · 阶段义务](条文补录501.lean#L28) · [第 46 条 · 条件授权分支核对](条文补录3701.lean#L26) · [47](潮州市制定地方性法规条例.lean#L28) · [第 48 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 49 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 50 条 · 条件义务](条文补录401.lean#L54) · [第 51 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 52 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 53 条 · 派员职责核对](条文补录2801.lean#L39) · [第 54 条 · 阶段义务](条文补录501.lean#L41) · [第 55 条 · 听取职责核对](条文补录2801.lean#L52) · [第 56 条 · 报告报送要求](条文补录2401.lean#L37) · [第 57 条 · 报告报送要求](条文补录2401.lean#L50) · [第 58 条 · 数量下限](条文补录101.lean#L52) · [第 59 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 60 条 · 议程及表决前阶段核对](条文补录5101.lean#L40) · [第 61 条 · 过半数](条文补录101.lean#L65) · [第 62 条 · 可选决策程序](条文补录3101.lean#L82) · [第 63 条 · 日数余量](条文补录001.lean#L132) · [第 64 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 66 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 67 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [68](潮州市制定地方性法规条例.lean#L42) · [第 69 条 · 过半数](条文补录101.lean#L80) · [70](潮州市制定地方性法规条例.lean#L56) · [第 71 条 · 期限余量](数值规则.lean#L38) · [第 72 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 73 条 · 机构身份与可选事项记录](条文补录13401.lean#L10) · [第 74 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 75 条 · 阶段义务](条文补录501.lean#L54) · [第 76 条 · 条件义务](条文补录401.lean#L67) · [第 77 条 · 日数余量](条文补录001.lean#L146) · [第 78 条 · 条件义务](条文补录401.lean#L80) · [第 79 条 · 报告报送要求](条文补录2401.lean#L63) · [第 80 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 81 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 82 条 · 何时开始施行](条文补录14201.lean#L14) |
| [潮州市历史文化名城保护条例](原文/潮州市历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb) | 49 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 层级职责核对](条文补录4701.lean#L43) · [第 5 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L27) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 11 条 · 鼓励事项](条文补录1501.lean#L82) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L54) · [第 14 条 · 并列三项任务](条文补录1101.lean#L78) · [第 15 条 · 义务](行为规范001.lean#L31) · [第 16 条 · 并列义务](条文补录401.lean#L93) · [第 17 条 · 分项义务](条文补录301.lean#L74) · [第 18 条 · 清单义务适用](条文补录2001.lean#L27) · [19](潮州市历史文化名城保护条例.lean#L11) · [第 20 条 · 义务](行为规范001.lean#L35) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 22 条 · 按项核对择一事由](条文补录9301.lean#L80) · [第 23 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 24 条 · 及时办理](条文补录1201.lean#L26) · [第 25 条 · 可选程序对象核对](条文补录2901.lean#L54) · [第 26 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L106) · [第 30 条 · 清单义务适用](条文补录2001.lean#L41) · [第 31 条 · 清单义务适用](条文补录2001.lean#L55) · [第 32 条 · 清单义务适用](条文补录2001.lean#L69) · [第 33 条 · 条件义务](条文补录401.lean#L119) · [第 34 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 35 条 · 期限余量](数值规则.lean#L51) · [第 36 条 · 并列方式核对](条文补录2301.lean#L40) · [第 37 条 · 分句条件义务](条文补录601.lean#L53) · [第 38 条 · 条件义务](条文补录401.lean#L132) · [第 39 条 · 禁止行为](条文补录001.lean#L159) · [第 40 条 · 工作日数余量](条文补录001.lean#L177) · [第 41 条 · 适应关系核对](条文补录2701.lean#L25) · [第 42 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 43 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 45 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 46 条 · 罚款区间](条文补录001.lean#L192) · [第 47 条 · 罚款区间](条文补录001.lean#L205) · [第 48 条 · 罚款区间](条文补录001.lean#L219) · [第 49 条 · 何时开始施行](条文补录001.lean#L232) |
| [潮州市古茶树保护条例](原文/潮州市古茶树保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L41) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 6 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 主体权利行使](条文补录901.lean#L12) · [第 8 条 · 办理管理主体](条文补录2201.lean#L38) · [第 9 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 10 条 · 组织实施主体](条文补录2201.lean#L51) · [第 11 条 · 普遍禁止](条文补录701.lean#L27) · [12](潮州市古茶树保护条例.lean#L11) · [第 13 条 · 适用语境与禁止行为](条文补录13801.lean#L11) · [第 14 条 · 无偿办理](条文补录1201.lean#L39) · [15](潮州市古茶树保护条例.lean#L24) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 分项禁止](条文补录301.lean#L96) · [第 18 条 · 条件义务](条文补录401.lean#L145) · [第 19 条 · 工作日数余量](条文补录001.lean#L245) · [第 20 条 · 并列两项任务](条文补录1101.lean#L91) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 22 条 · 责令事项核对](条文补录2601.lean#L26) · [第 23 条 · 罚款区间](数值规则.lean#L68) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L13) · [25](潮州市古茶树保护条例.lean#L44) · [第 26 条 · 何时开始施行](条文补录001.lean#L259) |
| [潮州市城市市容和环境卫生管理条例](原文/潮州市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [3](潮州市城市市容和环境卫生管理条例.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [6](潮州市城市市容和环境卫生管理条例.lean#L25) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 并列五项任务](条文补录1101.lean#L104) · [第 9 条 · 并列义务](条文补录401.lean#L158) · [第 10 条 · 义务与禁止](条文补录601.lean#L66) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 12 条 · 分项义务](条文补录301.lean#L119) · [第 13 条 · 义务](行为规范001.lean#L42) · [第 14 条 · 会同办理](条文补录1201.lean#L52) · [第 15 条 · 标准规范核对](条文补录1401.lean#L52) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 17 条 · 条件义务](条文补录401.lean#L171) · [第 18 条 · 及时办理](条文补录1201.lean#L65) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 20 条 · 禁止](行为规范001.lean#L46) · [第 21 条 · 两项禁止](条文补录601.lean#L79) · [第 22 条 · 及时办理](条文补录1201.lean#L78) · [第 23 条 · 禁止](行为规范001.lean#L50) · [第 24 条 · 义务](行为规范001.lean#L54) · [第 25 条 · 日数余量](条文补录001.lean#L272) · [第 26 条 · 分项禁止](条文补录301.lean#L142) · [第 27 条 · 行动与明示依据核对](条文补录2501.lean#L39) · [第 28 条 · 条件义务](条文补录401.lean#L184) · [第 29 条 · 日数余量](条文补录001.lean#L289) · [第 30 条 · 禁止](行为规范001.lean#L58) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 34 条 · 普遍禁止](条文补录701.lean#L40) · [第 35 条 · 标准规范核对](条文补录1401.lean#L65) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 37 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 38 条 · 义务](行为规范001.lean#L62) · [第 39 条 · 义务与禁止](条文补录601.lean#L92) · [第 40 条 · 义务](行为规范001.lean#L66) · [第 41 条 · 并列义务](条文补录401.lean#L197) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 43 条 · 普遍禁止](条文补录701.lean#L53) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 45 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 46 条 · 条件下的义务与禁止](条文补录601.lean#L105) · [第 47 条 · 禁止行为](条文补录001.lean#L304) · [第 48 条 · 免费办理](条文补录1201.lean#L91) · [49](潮州市城市市容和环境卫生管理条例.lean#L40) · [50](潮州市城市市容和环境卫生管理条例.lean#L68) · [第 51 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 53 条 · 选项和义务分句分别核对](条文补录10301.lean#L12) · [第 54 条 · 法律行政法规转致](条文补录1001.lean#L39) · [55](施行日期.lean#L1) |
| [潮州市扬尘污染防治条例](原文/潮州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [3](潮州市扬尘污染防治条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 明确事项核对](条文补录3001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L92) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L90) · [10](潮州市扬尘污染防治条例.lean#L25) · [第 11 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [13](潮州市扬尘污染防治条例.lean#L49) · [第 14 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 15 条 · 明示途径核对](条文补录2701.lean#L38) · [第 16 条 · 分项义务](条文补录301.lean#L197) · [17](潮州市扬尘污染防治条例.lean#L63) · [第 18 条 · 行动优先性核对](条文补录2501.lean#L65) · [第 19 条 · 并列行为核对](条文补录2301.lean#L54) · [第 20 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L96) · [第 22 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 23 条 · 义务](行为规范001.lean#L100) · [第 24 条 · 分句条件义务](条文补录601.lean#L131) · [第 25 条 · 义务](行为规范001.lean#L104) · [26](潮州市扬尘污染防治条例.lean#L84) · [第 27 条 · 列举行为处分核对](条文补录3401.lean#L40) · [第 28 条 · 罚款区间](条文补录001.lean#L365) · [第 29 条 · 罚款区间](条文补录001.lean#L384) · [第 30 条 · 罚款区间](条文补录001.lean#L397) · [第 31 条 · 罚款区间](条文补录001.lean#L410) · [第 32 条 · 罚款区间](条文补录001.lean#L423) · [第 33 条 · 罚款区间](数值规则.lean#L83) · [第 34 条 · 罚款区间](条文补录001.lean#L436) · [第 35 条 · 罚款区间](条文补录001.lean#L449) · [第 36 条 · 罚款区间](条文补录001.lean#L462) · [第 37 条 · 罚款区间](条文补录001.lean#L475) · [第 38 条 · 罚款区间](条文补录001.lean#L488) · [第 39 条 · 何时开始施行](条文补录001.lean#L501) |
| [潮州市文明行为促进条例](原文/潮州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b) | 47 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L232) · [第 3 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 8 条 · 并列两项任务](条文补录1101.lean#L260) · [第 9 条 · 义务](行为规范001.lean#L126) · [10](潮州市文明行为促进条例.lean#L11) · [11](潮州市文明行为促进条例.lean#L33) · [12](潮州市文明行为促进条例.lean#L62) · [13](潮州市文明行为促进条例.lean#L91) · [第 14 条 · 按项核对办理规定](条文补录9301.lean#L114) · [第 15 条 · 首项核对办理规定](条文补录17501.lean#L12) · [第 16 条 · 按项核对办理规定](条文补录9301.lean#L131) · [第 17 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L148) · [第 19 条 · 按项核对办理规定](条文补录9301.lean#L165) · [第 20 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 21 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 23 条 · 义务](行为规范001.lean#L130) · [第 24 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 26 条 · 首项明确行为的行使权利](条文补录18401.lean#L11) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 29 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 30 条 · 主体许可行为](条文补录901.lean#L77) · [第 31 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 32 条 · 并列三项任务](条文补录1101.lean#L273) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 34 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 35 条 · 鼓励事项](条文补录1501.lean#L180) · [第 36 条 · 阶段义务](条文补录501.lean#L106) · [第 37 条 · 条件义务](条文补录401.lean#L236) · [第 38 条 · 鼓励事项](条文补录1501.lean#L194) · [第 39 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 41 条 · 条件许可行为](条文补录901.lean#L90) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 43 条 · 责令事项核对](条文补录2601.lean#L40) · [第 44 条 · 罚款区间](数值规则.lean#L111) · [第 45 条 · 责令事项核对](条文补录2601.lean#L54) · [第 46 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 47 条 · 何时开始施行](条文补录001.lean#L546) |
| [潮州市生物多样性保护条例](原文/潮州市生物多样性保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cf511473b45) | 32 | [1](潮州市生物多样性保护条例.lean#L11) · [2](潮州市生物多样性保护条例.lean#L27) · [3](潮州市生物多样性保护条例.lean#L44) · [4](潮州市生物多样性保护条例.lean#L60) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L220) · [第 7 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 8 条 · 主体权利行使](条文补录901.lean#L103) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 12 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 14 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L50) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 16 条 · 并列三项任务](条文补录1101.lean#L338) · [第 17 条 · 层级履行核对](条文补录4701.lean#L148) · [第 18 条 · 并列两项任务](条文补录1101.lean#L351) · [第 19 条 · 条件义务](条文补录401.lean#L249) · [第 20 条 · 条件义务](条文补录401.lean#L262) · [第 21 条 · 义务](行为规范001.lean#L167) · [第 22 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 24 条 · 义务](行为规范001.lean#L171) · [25](潮州市生物多样性保护条例.lean#L86) · [第 26 条 · 义务](行为规范001.lean#L175) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [28](潮州市生物多样性保护条例.lean#L108) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 31 条 · 罚款区间](数值规则.lean#L124) · [第 32 条 · 何时开始施行](条文补录001.lean#L585) |
| [潮州市红色文化资源保护利用条例](原文/潮州市红色文化资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L338) · [3](潮州市红色文化资源保护利用条例.lean#L11) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 村居委员会职责](条文补录701.lean#L105) · [第 6 条 · 直接负责事项](条文补录801.lean#L176) · [第 7 条 · 会同职责核对](条文补录2801.lean#L91) · [第 8 条 · 禁止](行为规范001.lean#L197) · [第 9 条 · 办理管理主体](条文补录2201.lean#L116) · [第 10 条 · 登记备案要求](条文补录2401.lean#L76) · [第 11 条 · 数量下限](条文补录101.lean#L136) · [12](潮州市红色文化资源保护利用条例.lean#L32) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 14 条 · 义务](行为规范001.lean#L201) · [第 15 条 · 义务](行为规范001.lean#L205) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L259) · [17](潮州市红色文化资源保护利用条例.lean#L48) · [第 18 条 · 规划方案核对](条文补录1401.lean#L130) · [第 19 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 22 条 · 禁止行为](条文补录001.lean#L688) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [24](潮州市红色文化资源保护利用条例.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L209) · [第 26 条 · 分项义务](条文补录301.lean#L355) · [第 27 条 · 依指定依据办理](条文补录1201.lean#L195) · [第 28 条 · 条件义务](条文补录401.lean#L327) · [第 29 条 · 及时办理](条文补录1201.lean#L208) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 31 条 · 免费办理](条文补录1201.lean#L221) · [第 32 条 · 并列两项任务](条文补录1101.lean#L403) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 34 条 · 鼓励事项](条文补录1501.lean#L306) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 36 条 · 条件许可行为](条文补录901.lean#L116) · [第 37 条 · 分句条件义务](条文补录601.lean#L144) · [第 38 条 · 层级履行核对](条文补录4701.lean#L163) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L54) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 43 条 · 追责前提及认定核对](条文补录14401.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L709) |
| [潮州市黄冈河流域水环境保护条例](原文/潮州市黄冈河流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 4 条 · 义务](行为规范001.lean#L259) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 义务](行为规范001.lean#L263) · [第 7 条 · 义务](行为规范001.lean#L267) · [第 8 条 · 办理管理主体](条文补录2201.lean#L155) · [第 9 条 · 义务](行为规范001.lean#L271) · [第 10 条 · 决定审批主体](条文补录2201.lean#L168) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 12 条 · 义务](行为规范001.lean#L275) · [第 13 条 · 义务](行为规范001.lean#L279) · [第 14 条 · 条件权利行使](条文补录901.lean#L129) · [第 15 条 · 义务](行为规范001.lean#L283) · [16](潮州市黄冈河流域水环境保护条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L287) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 19 条 · 义务](行为规范001.lean#L291) · [第 20 条 · 义务](行为规范001.lean#L295) · [第 21 条 · 条件禁止](条文补录401.lean#L379) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 24 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 25 条 · 义务](行为规范001.lean#L299) · [第 26 条 · 义务](行为规范001.lean#L303) · [第 27 条 · 义务](行为规范001.lean#L307) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 29 条 · 义务](行为规范001.lean#L311) · [第 30 条 · 义务](行为规范001.lean#L315) · [第 31 条 · 义务](行为规范001.lean#L319) · [第 32 条 · 义务](行为规范001.lean#L323) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 35 条 · 义务](行为规范001.lean#L327) · [第 36 条 · 义务](行为规范001.lean#L331) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 38 条 · 义务](行为规范001.lean#L335) · [第 39 条 · 行动合法性核对](条文补录2501.lean#L156) · [第 40 条 · 义务](行为规范001.lean#L339) · [第 41 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 42 条 · 义务](行为规范001.lean#L343) · [第 43 条 · 列举行为处分核对](条文补录3401.lean#L68) · [第 44 条 · 罚款区间](条文补录001.lean#L814) · [第 45 条 · 罚款区间](条文补录001.lean#L831) · [第 46 条 · 罚款区间](条文补录001.lean#L844) · [第 47 条 · 罚款区间](条文补录001.lean#L858) · [第 48 条 · 罚款区间](条文补录001.lean#L875) · [第 49 条 · 罚款区间](条文补录001.lean#L888) · [第 50 条 · 罚款区间](数值规则.lean#L177) · [第 51 条 · 罚款区间](条文补录001.lean#L904) · [第 52 条 · 适用语境与选择办理](条文补录13801.lean#L79) · [第 53 条 · 何时开始施行](条文补录14201.lean#L42) |
| [潮州市工艺美术保护与促进条例](原文/潮州市工艺美术保护与促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L162) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 协助职责核对](条文补录2801.lean#L65) · [第 7 条 · 条件许可行为](条文补录901.lean#L25) · [第 8 条 · 并列三项任务](条文补录1101.lean#L117) · [第 9 条 · 义务](行为规范001.lean#L73) · [第 10 条 · 制定编制主体](条文补录2201.lean#L64) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 制定文件](条文补录1601.lean#L64) · [第 13 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 主体许可行为](条文补录901.lean#L38) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 17 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 18 条 · 并列两项任务](条文补录1101.lean#L130) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 义务](行为规范001.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L81) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 23 条 · 并列四项任务](条文补录1101.lean#L143) · [第 24 条 · 表彰奖励适用对象核对](条文补录4801.lean#L27) · [第 25 条 · 任一情形](条文补录001.lean#L321) · [第 26 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 27 条 · 何时开始施行](条文补录001.lean#L339) |
| [潮州市志愿服务促进条例](原文/潮州市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 4 条 · 并列两项任务](条文补录1101.lean#L156) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 6 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 8 条 · 开展活动](条文补录1701.lean#L90) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 12 条 · 清单义务适用](条文补录2001.lean#L83) · [第 13 条 · 鼓励事项](条文补录1501.lean#L96) · [第 14 条 · 并列义务](条文补录401.lean#L210) · [第 15 条 · 鼓励事项](条文补录1501.lean#L110) · [第 16 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 18 条 · 主体许可行为](条文补录901.lean#L51) · [第 19 条 · 阶段义务](条文补录501.lean#L80) · [第 20 条 · 并列两项任务](条文补录1101.lean#L169) · [第 21 条 · 规定要求核对](条文补录1401.lean#L78) · [第 22 条 · 何时开始施行](条文补录001.lean#L352) |
| [潮州市文化旅游促进条例](原文/潮州市文化旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L216) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 鼓励事项](条文补录1501.lean#L124) · [第 7 条 · 并列三项任务](条文补录1101.lean#L182) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 9 条 · 并列两项任务](条文补录1101.lean#L195) · [第 10 条 · 层级履行核对](条文补录4701.lean#L58) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 12 条 · 期限余量](数值规则.lean#L96) · [第 13 条 · 并列义务](条文补录401.lean#L223) · [第 14 条 · 加强工作](条文补录1701.lean#L116) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 16 条 · 加强工作](条文补录1701.lean#L129) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 18 条 · 并列五项任务](条文补录1101.lean#L208) · [第 19 条 · 按项核对政策支持](条文补录9301.lean#L97) · [第 20 条 · 支持事项](条文补录1501.lean#L152) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 23 条 · 层级履行核对](条文补录4701.lean#L73) · [第 24 条 · 会同办理](条文补录1201.lean#L104) · [第 25 条 · 会同办理](条文补录1201.lean#L117) · [第 26 条 · 并列两项任务](条文补录1101.lean#L221) · [第 27 条 · 义务](行为规范001.lean#L111) · [第 28 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 30 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 31 条 · 义务](行为规范001.lean#L115) · [第 32 条 · 条件许可行为](条文补录901.lean#L64) · [第 33 条 · 规定要求核对](条文补录1401.lean#L91) · [第 34 条 · 层级履行核对](条文补录4701.lean#L88) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 36 条 · 义务](行为规范001.lean#L119) · [第 37 条 · 健全或完善事项](条文补录1601.lean#L129) · [第 38 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 39 条 · 并列两项任务](条文补录1101.lean#L234) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 42 条 · 禁止行为](条文补录001.lean#L514) · [第 43 条 · 并列两项任务](条文补录1101.lean#L247) · [第 44 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 45 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 46 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 47 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 48 条 · 何时开始施行](条文补录001.lean#L533) |
| [潮州市潮剧保护传承条例](原文/潮州市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L249) · [第 3 条 · 按项核对列明范围](条文补录9301.lean#L182) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L142) · [第 6 条 · 直接负责事项](条文补录801.lean#L131) · [第 7 条 · 周期办理](条文补录1201.lean#L143) · [第 8 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 10 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 层级履行核对](条文补录4701.lean#L103) · [第 12 条 · 加强工作](条文补录1701.lean#L155) · [第 13 条 · 层级履行核对](条文补录4701.lean#L118) · [第 14 条 · 加强工作](条文补录1701.lean#L168) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 16 条 · 义务](行为规范001.lean#L141) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L91) · [第 18 条 · 鼓励事项](条文补录1501.lean#L208) · [第 19 条 · 支持事项](条文补录1501.lean#L222) · [第 20 条 · 加强工作](条文补录1701.lean#L181) · [第 21 条 · 加强工作](条文补录1701.lean#L194) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 23 条 · 层级履行核对](条文补录4701.lean#L133) · [第 24 条 · 加强工作](条文补录1701.lean#L207) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 26 条 · 何时开始施行](条文补录001.lean#L559) |
| [潮州市潮州菜传承与产业促进条例](原文/潮州市潮州菜传承与产业促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f95b17e60695) | 26 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 4 条 · 义务](行为规范001.lean#L148) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L207) · [第 6 条 · 义务](行为规范001.lean#L152) · [第 7 条 · 加强工作](条文补录1701.lean#L220) · [第 8 条 · 数量下限](条文补录101.lean#L94) · [第 9 条 · 义务](行为规范001.lean#L156) · [第 10 条 · 支持事项](条文补录1501.lean#L236) · [第 11 条 · 加强工作](条文补录1701.lean#L233) · [第 12 条 · 并列两项任务](条文补录1101.lean#L286) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 14 条 · 并列三项任务](条文补录1101.lean#L299) · [第 15 条 · 并列行为核对](条文补录2301.lean#L68) · [第 16 条 · 政策表述与资格](条文补录1901.lean#L195) · [第 17 条 · 并列两项任务](条文补录1101.lean#L312) · [第 18 条 · 并列三项任务](条文补录1101.lean#L325) · [第 19 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 20 条 · 政策表述与资格](条文补录1901.lean#L209) · [第 21 条 · 义务](行为规范001.lean#L160) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 24 条 · 明示前提的承办核对](条文补录10601.lean#L63) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 何时开始施行](条文补录001.lean#L572) |
| [潮州市电力设施建设与保护条例](原文/潮州市电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L265) · [第 3 条 · 加强工作](条文补录1701.lean#L246) · [第 4 条 · 直接负责事项](条文补录801.lean#L146) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L104) · [第 6 条 · 并列三项任务](条文补录1101.lean#L364) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L233) · [第 8 条 · 普遍禁止](条文补录701.lean#L79) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L246) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L117) · [第 14 条 · 规定要求核对](条文补录1401.lean#L104) · [第 15 条 · 规定要求核对](条文补录1401.lean#L117) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 17 条 · 阶段义务](条文补录501.lean#L119) · [第 18 条 · 条件义务](条文补录401.lean#L275) · [第 19 条 · 条件义务](条文补录401.lean#L288) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L169) · [第 21 条 · 分项禁止](条文补录301.lean#L283) · [第 22 条 · 办理程度核对](条文补录2501.lean#L130) · [第 23 条 · 条件义务](条文补录401.lean#L301) · [第 24 条 · 清单义务适用](条文补录2001.lean#L97) · [第 25 条 · 提前量](条文补录101.lean#L113) · [第 26 条 · 日数余量](条文补录001.lean#L598) · [第 27 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 28 条 · 条件义务](条文补录401.lean#L314) · [第 29 条 · 禁止行为](条文补录001.lean#L612) · [第 30 条 · 期限余量](数值规则.lean#L137) · [第 31 条 · 数量下限](条文补录101.lean#L124) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 34 条 · 罚款区间](条文补录001.lean#L635) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 36 条 · 罚款区间](条文补录001.lean#L648) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 何时开始施行](条文补录001.lean#L662) |
| [潮州市畲族文化保护条例](原文/潮州市畲族文化保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L302) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 5 条 · 义务](行为规范001.lean#L182) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 报批后两项程序核对](条文补录4501.lean#L25) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 9 条 · 制定编制主体](条文补录2201.lean#L77) · [第 10 条 · 鼓励与支持事项](条文补录1501.lean#L250) · [第 11 条 · 表彰奖励适用对象核对](条文补录4801.lean#L42) · [第 12 条 · 决定审批主体](条文补录2201.lean#L90) · [第 13 条 · 通过字限定与同案行为核对](条文补录8101.lean#L11) · [第 14 条 · 义务](行为规范001.lean#L186) · [第 15 条 · 鼓励事项](条文补录1501.lean#L264) · [第 16 条 · 义务](行为规范001.lean#L190) · [第 17 条 · 决定审批主体](条文补录2201.lean#L103) · [第 18 条 · 分项义务](条文补录301.lean#L318) · [第 19 条 · 鼓励与支持事项](条文补录1501.lean#L278) · [第 20 条 · 普遍禁止](条文补录701.lean#L92) · [第 21 条 · 并列两项任务](条文补录1101.lean#L377) · [第 22 条 · 并列两项任务](条文补录1101.lean#L390) · [第 23 条 · 鼓励事项](条文补录1501.lean#L292) · [第 24 条 · 鼓励职责核对](条文补录2801.lean#L78) · [第 25 条 · 会同办理](条文补录1201.lean#L182) · [第 26 条 · 罚款区间](数值规则.lean#L151) · [第 27 条 · 何时开始施行](条文补录001.lean#L675) |
| [潮州市韩江流域水环境保护条例](原文/潮州市韩江流域水环境保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L272) · [第 5 条 · 直接负责事项](条文补录801.lean#L191) · [第 6 条 · 义务](行为规范001.lean#L216) · [第 7 条 · 义务](行为规范001.lean#L220) · [第 8 条 · 办理管理主体](条文补录2201.lean#L129) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L285) · [第 10 条 · 决定审批主体](条文补录2201.lean#L142) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L298) · [第 12 条 · 逐年办理](条文补录1201.lean#L234) · [第 13 条 · 义务](行为规范001.lean#L224) · [第 14 条 · 工作日数余量](条文补录001.lean#L722) · [第 15 条 · 义务](行为规范001.lean#L228) · [第 16 条 · 普遍禁止](条文补录701.lean#L118) · [第 17 条 · 条件禁止](条文补录401.lean#L340) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 19 条 · 义务](行为规范001.lean#L232) · [第 20 条 · 并列义务](条文补录401.lean#L353) · [第 21 条 · 义务](行为规范001.lean#L236) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 23 条 · 义务](行为规范001.lean#L240) · [第 24 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 25 条 · 并列义务](条文补录401.lean#L366) · [第 26 条 · 组织活动](条文补录1701.lean#L259) · [第 27 条 · 义务](行为规范001.lean#L244) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 29 条 · 义务](行为规范001.lean#L248) · [第 30 条 · 义务](行为规范001.lean#L252) · [第 31 条 · 行动合法性核对](条文补录2501.lean#L143) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 33 条 · 加强工作](条文补录1701.lean#L272) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 35 条 · 罚款区间](条文补录001.lean#L737) · [第 36 条 · 罚款区间](条文补录001.lean#L754) · [第 37 条 · 罚款区间](条文补录001.lean#L768) · [第 38 条 · 罚款区间](条文补录001.lean#L785) · [第 39 条 · 罚款区间](条文补录001.lean#L798) · [第 40 条 · 罚款区间](数值规则.lean#L164) · [第 41 条 · 何时开始施行](条文补录14201.lean#L28) |

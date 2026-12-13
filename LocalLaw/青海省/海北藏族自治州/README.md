# 海北藏族自治州地方性法规

[返回青海省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 3 件**　共归档 3 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 153 / 153 个可计条号，其中 150 条涉及具体规则，另有 3 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [海北藏族自治州人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa)

索引公布日 2024-04-08，施行日 2024-05-01。

> 第七条　州人民代表大会及其常务委员会根据本州的具体情况和实际需要，在不与宪法、法律、行政法规和本省地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对制定地方性法规事项另有规定的，从其规定。

[第 7 条 · 地方性法规制定的一般权限 · 查看 Lean 形式化](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规制定的一般权限。一般权限以地方需要、属于授权事项、符合上位法和遵循法律特别规定为条件。 -/
def localLegislationAuthority (localNeed : Bool) (authorizedSubject : Bool) (higherLawCompatible : Bool) (specialRulesRespected : Bool) : Bool :=
  localNeed && authorizedSubject && higherLawCompatible && specialRulesRespected

theorem localLegislationAuthorityRequiresHigherLawCompatible (localNeed : Bool) (authorizedSubject : Bool) (higherLawCompatible : Bool) (specialRulesRespected : Bool)
    (h : localLegislationAuthority localNeed authorizedSubject higherLawCompatible specialRulesRespected = true) : higherLawCompatible = true := by
  simp [localLegislationAuthority, Bool.and_eq_true] at h
  grind

example : localLegislationAuthority true true true true = true := by decide
example : localLegislationAuthority true true false true = false := by decide
```

</details>

> 第十九条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，由州人民代表大会法制委员会根据各代表团和州人民代表大会有关专门委员会的审议意见，对自治条例、单行条例、地方性法规案进行统一审议，向主席团提出审议结果报告和草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 19 条 · 统一审议及送印程序 · 查看 Lean 形式化](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议及送印程序。法制委员会统一审议并报送审议结果报告与修改稿，主席团会议审议通过后印发。 -/
def billCirculation (reviewedByCommittee : Bool) (reportAndRevisionSubmitted : Bool) (presidiumApproved : Bool) : Bool :=
  reviewedByCommittee && reportAndRevisionSubmitted && presidiumApproved

theorem billCirculationRequiresPresidiumApproved (reviewedByCommittee : Bool) (reportAndRevisionSubmitted : Bool) (presidiumApproved : Bool)
    (h : billCirculation reviewedByCommittee reportAndRevisionSubmitted presidiumApproved = true) : presidiumApproved = true := by
  simp [billCirculation, Bool.and_eq_true] at h
  grind

example : billCirculation true true true = true := by decide
example : billCirculation true true false = false := by decide
```

</details>

> 第二十二条　列入州人民代表大会会议议程的自治条例、单行条例、地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对自治条例、单行条例、地方性法规案的审议即行终止。

[第 22 条 · 交付表决前撤回 · 查看 Lean 形式化](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回。交付表决前，提案人要求撤回并说明理由，经主席团同意且向大会报告后终止审议。 -/
def billWithdrawal (beforeVote : Bool) (proponentRequested : Bool) (reasonsStated : Bool) (presidiumAgreed : Bool) (reportedToAssembly : Bool) : Bool :=
  beforeVote && proponentRequested && reasonsStated && presidiumAgreed && reportedToAssembly

theorem billWithdrawalRequiresPresidiumAgreed (beforeVote : Bool) (proponentRequested : Bool) (reasonsStated : Bool) (presidiumAgreed : Bool) (reportedToAssembly : Bool)
    (h : billWithdrawal beforeVote proponentRequested reasonsStated presidiumAgreed reportedToAssembly = true) : presidiumAgreed = true := by
  simp [billWithdrawal, Bool.and_eq_true] at h
  grind

example : billWithdrawal true true true true true = true := by decide
example : billWithdrawal true true true false true = false := by decide
```

</details>

> 第五十五条　州人民代表大会闭会期间，常务委员会可以根据国家、省有关规定和本州实际需要，对州人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该法规的基本原则相抵触。

[第 55 条 · 闭会期间的部分补充和修改 · 查看 Lean 形式化](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 闭会期间的部分补充和修改。州人大常委会在闭会期间依有关规定和实际需要作部分补充、修改，并保持法规基本原则。 -/
def recessAmendment (assemblyInRecess : Bool) (rulesAndNeedsMet : Bool) (partialChange : Bool) (principlesPreserved : Bool) : Bool :=
  assemblyInRecess && rulesAndNeedsMet && partialChange && principlesPreserved

theorem recessAmendmentRequiresPrinciplesPreserved (assemblyInRecess : Bool) (rulesAndNeedsMet : Bool) (partialChange : Bool) (principlesPreserved : Bool)
    (h : recessAmendment assemblyInRecess rulesAndNeedsMet partialChange principlesPreserved = true) : principlesPreserved = true := by
  simp [recessAmendment, Bool.and_eq_true] at h
  grind

example : recessAmendment true true true true = true := by decide
example : recessAmendment true true true false = false := by decide
```

</details>

### [海北藏族自治州生态环境保护与修复条例](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91)

索引公布日 2023-08-30，施行日 2023-10-01。

> 第三条　生态环境保护与修复坚持尊重自然、顺应自然、保护自然；坚持生态保护优先、自然恢复为主；坚持山水林田湖草沙冰一体化保护修复和系统治理；坚持政府主导、科学规划、合理利用、综合治理、公众参与、损害担责的原则。

[第 3 条 · 生态保护修复原则 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态保护修复原则。生态保护优先且以自然恢复为主。 -/
def restorationPriority (protectionFirst : Bool) (naturalRestoration : Bool) : Bool :=
  protectionFirst && naturalRestoration

theorem restorationPriorityRequiresNaturalRestoration (protectionFirst : Bool) (naturalRestoration : Bool)
    (h : restorationPriority protectionFirst naturalRestoration = true) : naturalRestoration = true := by
  simp [restorationPriority, Bool.and_eq_true] at h
  grind

example : restorationPriority true true = true := by decide
example : restorationPriority true false = false := by decide
```

</details>

> 第十五条　全面实行林（草）长制。加强对门源仙米、祁连林场、黑河大峡谷等林区的保护与修复，落实天然林、公益林保护制度，加强森林火灾和有害生物防控，科学推进国土绿化，保持森林生态稳定。

[第 15 条 · 林草保护制度 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 林草保护制度。全面实行林草长制并落实天然林、公益林保护制度。 -/
def forestInstitutions (chiefSystem : Bool) (naturalForestProtection : Bool) (publicForestProtection : Bool) : Bool :=
  chiefSystem && naturalForestProtection && publicForestProtection

theorem forestInstitutionsRequiresNaturalForestProtection (chiefSystem : Bool) (naturalForestProtection : Bool) (publicForestProtection : Bool)
    (h : forestInstitutions chiefSystem naturalForestProtection publicForestProtection = true) : naturalForestProtection = true := by
  simp [forestInstitutions, Bool.and_eq_true] at h
  grind

example : forestInstitutions true true true = true := by decide
example : forestInstitutions true false true = false := by decide
```

</details>

> 第十六条　健全基本草原保护制度和草原调查制度，实行禁牧休牧和草畜平衡制度；禁止开垦草原，禁止在严重退化、沙化、盐碱化、石漠化、水土流失的草原和生态脆弱区的草原上采挖植物和从事破坏草原植被的其他活动。

[第 16 条 · 草原开垦和管理 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 草原开垦和管理。所选草原管理要求包括实行草畜平衡及禁止开垦。 -/
def grasslandManagement (stockBalanced : Bool) (notReclaimed : Bool) : Bool :=
  stockBalanced && notReclaimed

theorem grasslandManagementRequiresNotReclaimed (stockBalanced : Bool) (notReclaimed : Bool)
    (h : grasslandManagement stockBalanced notReclaimed = true) : notReclaimed = true := by
  simp [grasslandManagement, Bool.and_eq_true] at h
  grind

example : grasslandManagement true true = true := by decide
example : grasslandManagement true false = false := by decide
```

</details>

> 第二十七条　州、县人民政府应当统筹推进生物多样性保护与生态保护修复，组织编制生物多样性保护工作方案，实施生物多样性本底调查，系统开展生态系统多样性、物种多样性和遗传多样性保护工作。

[第 27 条 · 州县政府的工作方案 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的工作方案。政府统筹推进保护修复并组织编制生物多样性保护工作方案。 -/
def conservationPlanning (coordinated : Bool) (workPlanPrepared : Bool) : Bool :=
  coordinated && workPlanPrepared

theorem conservationPlanningRequiresWorkPlanPrepared (coordinated : Bool) (workPlanPrepared : Bool)
    (h : conservationPlanning coordinated workPlanPrepared = true) : workPlanPrepared = true := by
  simp [conservationPlanning, Bool.and_eq_true] at h
  grind

example : conservationPlanning true true = true := by decide
example : conservationPlanning true false = false := by decide
```

</details>

> 第三十条　州、县人民政府林业和草原主管部门应当建立野生动植物疫源疫病监测防控体系，完善疫源疫病防控应急制度；加强动物疫病和植物病虫害预防控治。

[第 30 条 · 应急制度的行政职责 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 应急制度的行政职责。州、县人民政府林业和草原主管部门承担完善应急制度的职责。 -/
def emergencyPolicyDuty (prefectureOrCounty forestryDepartment : Bool) : Bool :=
  prefectureOrCounty && forestryDepartment

theorem emergencyPolicyDutyRequiresForestryDepartment
    (prefectureOrCounty forestryDepartment : Bool)
    (h : emergencyPolicyDuty prefectureOrCounty forestryDepartment = true) :
    forestryDepartment = true := by
  simp [emergencyPolicyDuty, Bool.and_eq_true] at h
  exact h.2

example : emergencyPolicyDuty true true = true := by decide
example : emergencyPolicyDuty true false = false := by decide
```

</details>

> 第四十二条　州、县人民政府生态环境主管部门和其他负有生态环境保护与修复及其监督管理职责的部门，应当与公安机关、人民检察院、人民法院加强协调配合，建立健全生态环境行政执法与刑事司法、公益诉讼检察衔接机制。

[第 42 条 · 生态环境执法与司法衔接 · 查看 Lean 形式化](海北藏族自治州生态环境保护与修复条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态环境执法与司法衔接。有关部门应当加强司法协调，健全刑事司法和公益诉讼检察衔接机制。 -/
def environmentalJusticeLinkage (coordinated : Bool) (criminalJusticeLink : Bool) (publicInterestLink : Bool) : Bool :=
  coordinated && criminalJusticeLink && publicInterestLink

theorem environmentalJusticeLinkageRequiresPublicInterestLink (coordinated : Bool) (criminalJusticeLink : Bool) (publicInterestLink : Bool)
    (h : environmentalJusticeLinkage coordinated criminalJusticeLink publicInterestLink = true) : publicInterestLink = true := by
  simp [environmentalJusticeLinkage, Bool.and_eq_true] at h
  grind

example : environmentalJusticeLinkage true true true = true := by decide
example : environmentalJusticeLinkage true true false = false := by decide
```

</details>

### [海北藏族自治州社会治理促进条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099)

索引公布日 2024-10-12，施行日 2025-01-01。

> 第五条　自治州、县社会治理组织协调机构负责统一部署、组织协调、指导监督社会治理工作，负责制定本级人民政府职能机构社会治理权责清单。

[第 5 条 · 州县社会治理组织协调机构职责 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县社会治理组织协调机构职责。机构负责统一部署、组织协调、指导监督及制定本级权责清单。 -/
def governanceCoordination (deployed : Bool) (coordinated : Bool) (guidedAndSupervised : Bool) (dutiesListed : Bool) : Bool :=
  deployed && coordinated && guidedAndSupervised && dutiesListed

theorem governanceCoordinationRequiresDutiesListed (deployed : Bool) (coordinated : Bool) (guidedAndSupervised : Bool) (dutiesListed : Bool)
    (h : governanceCoordination deployed coordinated guidedAndSupervised dutiesListed = true) : dutiesListed = true := by
  simp [governanceCoordination, Bool.and_eq_true] at h
  grind

example : governanceCoordination true true true true = true := by decide
example : governanceCoordination true true true false = false := by decide
```

</details>

> 第十二条　自治州、县人民政府应当对食品药品开展安全风险评估，加强食品、药品安全监督管理，保障公民的生命安全和身体健康。

[第 12 条 · 州县政府监管职责 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府监管职责。政府对食品与药品开展风险评估并加强监督管理。 -/
def productOversight (foodRiskAssessed : Bool) (drugRiskAssessed : Bool) (supervisionStrengthened : Bool) : Bool :=
  foodRiskAssessed && drugRiskAssessed && supervisionStrengthened

theorem productOversightRequiresDrugRiskAssessed (foodRiskAssessed : Bool) (drugRiskAssessed : Bool) (supervisionStrengthened : Bool)
    (h : productOversight foodRiskAssessed drugRiskAssessed supervisionStrengthened = true) : drugRiskAssessed = true := by
  simp [productOversight, Bool.and_eq_true] at h
  grind

example : productOversight true true true = true := by decide
example : productOversight true false true = false := by decide
```

</details>

> 第十七条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹布局、线下线上融合、人技物防结合、打防管控一体的防控格局。

[第 17 条 · 城乡及线上线下统筹原则 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡及线上线下统筹原则。所选布局原则要求城乡统筹和线上线下融合。 -/
def governanceLayout (urbanRuralCoordinated : Bool) (onlineOfflineIntegrated : Bool) : Bool :=
  urbanRuralCoordinated && onlineOfflineIntegrated

theorem governanceLayoutRequiresUrbanRuralCoordinated (urbanRuralCoordinated : Bool) (onlineOfflineIntegrated : Bool)
    (h : governanceLayout urbanRuralCoordinated onlineOfflineIntegrated = true) : urbanRuralCoordinated = true := by
  simp [governanceLayout, Bool.and_eq_true] at h
  grind

example : governanceLayout true true = true := by decide
example : governanceLayout false true = false := by decide
```

</details>

> 第十八条　自治州、县人民政府应当对社会治安风险进行预警提示，指导基层组织和社会公众开展治安防范工作。

[第 18 条 · 州县政府的预警提示和指导职责 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县政府的预警提示和指导职责。政府进行风险预警提示，并面向基层组织与社会公众开展指导。 -/
def publicRiskNotification (warningIssued : Bool) (localGroupsGuided : Bool) (publicGuided : Bool) : Bool :=
  warningIssued && localGroupsGuided && publicGuided

theorem publicRiskNotificationRequiresWarningIssued (warningIssued : Bool) (localGroupsGuided : Bool) (publicGuided : Bool)
    (h : publicRiskNotification warningIssued localGroupsGuided publicGuided = true) : warningIssued = true := by
  simp [publicRiskNotification, Bool.and_eq_true] at h
  grind

example : publicRiskNotification true true true = true := by decide
example : publicRiskNotification false true true = false := by decide
```

</details>

> 第二十一条　自治州、县人民政府及其相关部门应当健全完善基层社会治安防控体系。
> 乡（镇）人民政府应当整合村警、基干民兵、生态管护员、河湖长、林草长等社会力量参与治安巡防。

[第 21 条 · 州县层级的体系建设分工 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 州县层级的体系建设分工。第一款将健全完善基层体系的职责赋予州县人民政府及其相关部门。 -/
def localSystemResponsibility (prefectureOrCounty : Bool) (governmentOrRelevantDepartment : Bool) : Bool :=
  prefectureOrCounty && governmentOrRelevantDepartment

theorem localSystemResponsibilityRequiresPrefectureOrCounty (prefectureOrCounty : Bool) (governmentOrRelevantDepartment : Bool)
    (h : localSystemResponsibility prefectureOrCounty governmentOrRelevantDepartment = true) : prefectureOrCounty = true := by
  simp [localSystemResponsibility, Bool.and_eq_true] at h
  grind

example : localSystemResponsibility true true = true := by decide
example : localSystemResponsibility false true = false := by decide
```

</details>

> 第三十六条　县、乡（镇）人民政府应当加强网格化管理，科学划分综合网格和专属网格，合理配置网格员，发挥网格化管理在采集基础信息、治安防范、实有人口和特殊人群服务管理、收集社情民意、整治安全隐患、排查化解矛盾纠纷、宣传法律法规政策、代办公共服务等社会治理工作中的基础性作用。
> 网格员应当做好日常走访巡查、意见收集、协助排查处置矛盾纠纷、上报社会治安问题和公共安全隐患等工作。

[第 36 条 · 县乡网格化管理配置 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县乡网格化管理配置。政府划分综合网格和专属网格，并合理配置网格员。 -/
def gridAdministration (generalGrids : Bool) (specialGrids : Bool) (staffConfigured : Bool) : Bool :=
  generalGrids && specialGrids && staffConfigured

theorem gridAdministrationRequiresSpecialGrids (generalGrids : Bool) (specialGrids : Bool) (staffConfigured : Bool)
    (h : gridAdministration generalGrids specialGrids staffConfigured = true) : specialGrids = true := by
  simp [gridAdministration, Bool.and_eq_true] at h
  grind

example : gridAdministration true true true = true := by decide
example : gridAdministration true false true = false := by decide
```

</details>

> 第四十一条　自治州、县的监察委员会、人民法院、人民检察院、公安机关，应当对存在社会治理隐患的单位和个人，及时发出监察建议书、司法建议书、检察建议书和公安提示函。

[第 41 条 · 监察、审判、检察及公安机关的书面处理 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监察、审判、检察及公安机关的书面处理。向存在社会治理隐患的对象及时发出与机关职责相应的建议书或提示函。 -/
def governanceNotice (hazardPresent : Bool) (timelyIssued : Bool) (matchingDocument : Bool) : Bool :=
  hazardPresent && timelyIssued && matchingDocument

theorem governanceNoticeRequiresMatchingDocument (hazardPresent : Bool) (timelyIssued : Bool) (matchingDocument : Bool)
    (h : governanceNotice hazardPresent timelyIssued matchingDocument = true) : matchingDocument = true := by
  simp [governanceNotice, Bool.and_eq_true] at h
  grind

example : governanceNotice true true true = true := by decide
example : governanceNotice true true false = false := by decide
```

</details>

> 第四十二条　鼓励和支持志愿服务组织、志愿者在纠纷化解、治安防控、紧急救援、精神文明建设、社会服务等方面开展志愿服务。
> 鼓励和支持企业事业单位、村（居）民委员会和其他组织为开展志愿服务提供场所和其他便利条件。
> 鼓励村（社区）、公共场所站点等设置相关设施，为志愿者开展志愿服务提供支持和帮助。

[第 42 条 · 其他组织为志愿服务提供便利 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 其他组织为志愿服务提供便利。鼓励和支持企业事业单位、村居民委员会和其他组织为志愿服务提供场所及其他便利条件。 -/
def volunteerVenueSupport (eligibleOrganization : Bool) (volunteerPurpose : Bool) (venueProvided : Bool) : Bool :=
  eligibleOrganization && volunteerPurpose && venueProvided

theorem volunteerVenueSupportRequiresVolunteerPurpose (eligibleOrganization : Bool) (volunteerPurpose : Bool) (venueProvided : Bool)
    (h : volunteerVenueSupport eligibleOrganization volunteerPurpose venueProvided = true) : volunteerPurpose = true := by
  simp [volunteerVenueSupport, Bool.and_eq_true] at h
  grind

example : volunteerVenueSupport true true true = true := by decide
example : volunteerVenueSupport true false true = false := by decide
```

</details>

> 第四十四条　弘扬见义勇为精神，鼓励、倡导见义勇为行为，依照相关规定给予见义勇为人员褒扬奖励，在医疗康复、就业扶持、教育保障等方面给予优待。

[第 44 条 · 见义勇为褒扬奖励 · 查看 Lean 形式化](海北藏族自治州社会治理促进条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 见义勇为褒扬奖励。依照相关规定给予见义勇为人员褒扬奖励。 -/
def meritoriousRecognition (recognizedConduct : Bool) (followsRules : Bool) (rewardGiven : Bool) : Bool :=
  recognizedConduct && followsRules && rewardGiven

theorem meritoriousRecognitionRequiresFollowsRules (recognizedConduct : Bool) (followsRules : Bool) (rewardGiven : Bool)
    (h : meritoriousRecognition recognizedConduct followsRules rewardGiven = true) : followsRules = true := by
  simp [meritoriousRecognition, Bool.and_eq_true] at h
  grind

example : meritoriousRecognition true true true = true := by decide
example : meritoriousRecognition true false true = false := by decide
```

</details>

> 第四十七条　本条例自2025年1月1日起施行。

[第 47 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [海北藏族自治州人民代表大会及其常务委员会立法条例](原文/海北藏族自治州人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 6 条 · 行使条件与依据](条文补录2101.lean#L12) · [7](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 9 条 · 结合情形核对](条文补录2701.lean#L12) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 11 条 · 职责分工事项](条文补录801.lean#L11) · [第 12 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 13 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 15 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 16 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [19](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L27) · [第 20 条 · 报告报送要求](条文补录2401.lean#L11) · [第 21 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [22](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L43) · [第 23 条 · 过半数](条文补录101.lean#L13) · [第 24 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 25 条 · 条件许可行为](条文补录901.lean#L12) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 28 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 29 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 32 条 · 邀请职责核对](条文补录2801.lean#L13) · [第 33 条 · 条件义务](条文补录401.lean#L15) · [第 34 条 · 报告报送要求](条文补录2401.lean#L24) · [第 35 条 · 数量下限](条文补录101.lean#L26) · [第 36 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 37 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 38 条 · 可选决策程序](条文补录3101.lean#L40) · [第 39 条 · 过半数](条文补录101.lean#L37) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 41 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 42 条 · 公示公开要求](条文补录2401.lean#L37) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 44 条 · 过半数](条文补录101.lean#L52) · [第 45 条 · 行动时效性核对](条文补录2501.lean#L13) · [第 46 条 · 条件义务](条文补录401.lean#L28) · [第 47 条 · 条件义务](条文补录401.lean#L41) · [第 48 条 · 主体许可行为](条文补录901.lean#L25) · [第 49 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 50 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 51 条 · 义务](行为规范001.lean#L12) · [第 52 条 · 义务](行为规范001.lean#L16) · [第 53 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 54 条 · 条件义务](条文补录401.lean#L54) · [55](海北藏族自治州人民代表大会及其常务委员会立法条例.lean#L59) · [第 56 条 · 期限余量](数值规则.lean#L11) · [第 57 条 · 及时办理](条文补录1201.lean#L13) · [第 58 条 · 何时开始施行](条文补录14201.lean#L14) |
| [海北藏族自治州生态环境保护与修复条例](原文/海北藏族自治州生态环境保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91) | 48 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [3](海北藏族自治州生态环境保护与修复条例.lean#L11) · [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 8 条 · 并列两项任务](条文补录1101.lean#L13) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 10 条 · 义务](行为规范001.lean#L23) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 加强工作](条文补录1701.lean#L12) · [15](海北藏族自治州生态环境保护与修复条例.lean#L27) · [16](海北藏族自治州生态环境保护与修复条例.lean#L43) · [第 17 条 · 加强工作](条文补录1701.lean#L25) · [第 18 条 · 会同办理](条文补录1201.lean#L26) · [第 19 条 · 加强工作](条文补录1701.lean#L38) · [第 20 条 · 并列两项任务](条文补录1101.lean#L26) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 23 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [27](海北藏族自治州生态环境保护与修复条例.lean#L59) · [第 28 条 · 加强工作](条文补录1701.lean#L51) · [第 29 条 · 并列三项任务](条文补录1101.lean#L39) · [30](海北藏族自治州生态环境保护与修复条例.lean#L75) · [第 31 条 · 并列两项任务](条文补录1101.lean#L52) · [第 32 条 · 条件下的两项禁止](条文补录601.lean#L27) · [第 33 条 · 并列三项任务](条文补录1101.lean#L65) · [第 34 条 · 制定文件](条文补录1601.lean#L25) · [第 35 条 · 加强工作](条文补录1701.lean#L64) · [第 36 条 · 并列三项任务](条文补录1101.lean#L78) · [第 37 条 · 周期办理](条文补录1201.lean#L39) · [第 38 条 · 逐年办理](条文补录1201.lean#L52) · [第 39 条 · 并列三项任务](条文补录1101.lean#L91) · [第 40 条 · 公示公开要求](条文补录2401.lean#L50) · [第 41 条 · 并列三项任务](条文补录1101.lean#L104) · [42](海北藏族自治州生态环境保护与修复条例.lean#L93) · [第 43 条 · 并列两项任务](条文补录1101.lean#L117) · [第 44 条 · 罚款区间](数值规则.lean#L24) · [第 45 条 · 罚款区间](条文补录001.lean#L14) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 47 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 48 条 · 何时开始施行](条文补录001.lean#L27) |
| [海北藏族自治州社会治理促进条例](原文/海北藏族自治州社会治理促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [5](海北藏族自治州社会治理促进条例.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 推动职责核对](条文补录2801.lean#L26) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L39) · [第 9 条 · 并列两项任务](条文补录1101.lean#L130) · [第 10 条 · 并列三项任务](条文补录1101.lean#L143) · [第 11 条 · 并列五项任务](条文补录1101.lean#L156) · [12](海北藏族自治州社会治理促进条例.lean#L27) · [第 13 条 · 并列两项任务](条文补录1101.lean#L169) · [第 14 条 · 加强工作](条文补录1701.lean#L77) · [第 15 条 · 并列三项任务](条文补录1101.lean#L182) · [第 16 条 · 并列四项任务](条文补录1101.lean#L195) · [17](海北藏族自治州社会治理促进条例.lean#L43) · [18](海北藏族自治州社会治理促进条例.lean#L59) · [第 19 条 · 事前履责分支核对](条文补录3701.lean#L26) · [第 20 条 · 加强工作](条文补录1701.lean#L90) · [21](海北藏族自治州社会治理促进条例.lean#L75) · [第 22 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L30) · [第 24 条 · 及时办理](条文补录1201.lean#L65) · [第 25 条 · 义务](行为规范001.lean#L34) · [第 26 条 · 并列四项任务](条文补录1101.lean#L208) · [第 27 条 · 组织开展活动](条文补录1701.lean#L103) · [第 28 条 · 鼓励事项](条文补录1501.lean#L12) · [第 29 条 · 可选行为记录](条文补录9901.lean#L12) · [第 30 条 · 条件义务](条文补录401.lean#L67) · [第 31 条 · 义务](行为规范001.lean#L38) · [第 32 条 · 并列三项任务](条文补录1101.lean#L221) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 34 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 35 条 · 义务](行为规范001.lean#L42) · [36](海北藏族自治州社会治理促进条例.lean#L92) · [第 37 条 · 加强工作](条文补录1701.lean#L116) · [第 38 条 · 义务](行为规范001.lean#L46) · [第 39 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 40 条 · 建立或设立事项](条文补录1601.lean#L64) · [41](海北藏族自治州社会治理促进条例.lean#L109) · [42](海北藏族自治州社会治理促进条例.lean#L125) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L77) · [44](海北藏族自治州社会治理促进条例.lean#L143) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 46 条 · 责任转致核对](条文补录3301.lean#L26) · [47](施行日期.lean#L1) |

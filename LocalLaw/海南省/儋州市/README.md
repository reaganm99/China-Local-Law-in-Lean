# 儋州市地方性法规

[返回海南省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 4 件**　共归档 4 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 149 / 149 个可计条号，其中 145 条涉及具体规则，另有 4 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [儋州市东坡文化资源保护利用规定](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb)

索引公布日 2025-06-05，施行日 2025-06-10。

> 第五条　旅游文化主管部门负责对东坡文化资源的保护利用实施监督管理，发展改革、自然资源和规划、住房和城乡建设、生态环境、财政、城市管理、教育、公安、市场监督管理、应急管理、综合行政执法等职能部门按照各自职责做好东坡文化资源保护利用相关工作。

[第 5 条 · 东坡文化资源保护利用的职责 · 查看 Lean 形式化](儋州市东坡文化资源保护利用规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 东坡文化资源保护利用的职责。旅游文化主管部门负责监督管理，其他所列职能部门按照各自职责负责相关工作 -/
inductive CultureAgency where
  | tourismCulture | listedFunctionalDepartment | other

def supervisesCultureResources (agency : CultureAgency) : Bool :=
  match agency with
  | .tourismCulture => true
  | _ => false

def handlesRelatedCultureWork (agency : CultureAgency) (withinAssignedDuties : Bool) : Bool :=
  match agency with
  | .listedFunctionalDepartment => withinAssignedDuties
  | _ => false

theorem relatedWorkDependsOnAssignedDuties :
    handlesRelatedCultureWork .listedFunctionalDepartment false = false := rfl

example : supervisesCultureResources .tourismCulture = true := by decide
example : supervisesCultureResources .listedFunctionalDepartment = false := by decide
example : handlesRelatedCultureWork .listedFunctionalDepartment true = true := by decide
```

</details>

> 第十三条　符合国家规定开放条件的东坡文化遗址遗迹，依法向社会公众开放。

[第 13 条 · 东坡文化遗址遗迹向公众开放 · 查看 Lean 形式化](儋州市东坡文化资源保护利用规定.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 东坡文化遗址遗迹向公众开放。开放义务以该遗址遗迹符合国家开放条件为前提，并应依法履行 -/
def publicOpeningCompliance (dongpoSite meetsNationalConditions opensLawfully : Bool) : Bool :=
  !(dongpoSite && meetsNationalConditions) || opensLawfully

theorem eligibleSitesMustOpenLawfully (opened : Bool) :
    publicOpeningCompliance true true opened = opened := rfl

example : publicOpeningCompliance true true true = true := by decide
example : publicOpeningCompliance true true false = false := by decide
```

</details>

### [儋州市优化营商环境若干规定](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4)

索引公布日 2025-10-11，施行日 2025-11-01。

> 第二条　坚持市场化、法治化、国际化原则，对标国际高水平规则，以市场主体需求为导向，以转变政府职能为核心，为各类市场主体投资兴业营造稳定、公平、透明、可预期的发展环境。

[第 2 条 · 营商环境建设 · 查看 Lean 形式化](儋州市优化营商环境若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 营商环境建设。市场化、法治化和国际化原则与国际对标、需求导向和政府职能转变共同构成营商环境建设要求 -/
def businessFramework (market legal international benchmarks needs functions stable fair transparent predictable : Bool) : Bool :=
  market && legal && international && benchmarks && needs && functions &&
    stable && fair && transparent && predictable

theorem businessFrameworkNeedsAndFunctions (market legal international benchmarks stable fair transparent predictable : Bool) :
    businessFramework market legal international benchmarks false true stable fair transparent predictable = false ∧
    businessFramework market legal international benchmarks true false stable fair transparent predictable = false := by
  simp [businessFramework]

example : businessFramework true true true true true true true true true true = true := by decide
example : businessFramework true true true false true true true true true true = false := by decide
```

</details>

> 第四条　市人民政府应根据本市发展定位、发展目标等相关规定，按照规定的权限和程序制定产业规划、空间布局及引导政策，并及时向社会公开。

[第 4 条 · 市政府制定产业规划、空间布局和引导政策 · 查看 Lean 形式化](儋州市优化营商环境若干规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市政府制定产业规划、空间布局和引导政策。制定须结合城市定位目标并符合权限和程序，所制定事项须及时公开 -/
def planningCompliance (cityPosition cityGoals authority procedure timelyDisclosure : Bool) : Bool :=
  cityPosition && cityGoals && authority && procedure && timelyDisclosure

theorem planningRequiresDisclosure (p g a r : Bool) :
    planningCompliance p g a r false = false := by
  simp [planningCompliance]

example : planningCompliance true true true true true = true := by decide
example : planningCompliance true true false true true = false := by decide
```

</details>

> 第三十四条　本规定自2025年11月1日起施行。

[第 34 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20251101 day

theorem boundary : ¬ started 20251031 ∧ started 20251101 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [儋州市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7)

索引公布日 2025-04-10，施行日 2025-05-01。

> 第二条　本市地方性法规的制定、修改、废止和解释，以及其他相关立法活动，适用本条例。

[第 2 条 · 本市地方立法活动 · 查看 Lean 形式化](儋州市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 本市地方立法活动。条例涵盖本市地方性法规的制定、修改、废止、解释及相关立法活动 -/
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | related | unrelated

def legislationInScope (ofThisCity : Bool) (activity : LegislativeActivity) : Bool :=
  ofThisCity && match activity with
  | .enact | .amend | .repeal | .interpret | .related => true
  | .unrelated => false

theorem localLegislationRequiresCity (activity : LegislativeActivity) :
    legislationInScope false activity = false := rfl

example : legislationInScope true .interpret = true := by decide
example : legislationInScope true .unrelated = false := by decide
```

</details>

> 第八条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在与宪法、法律、行政法规和本省省级地方性法规不相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律另有规定的，从其规定。
> 法律规定由地方人民代表大会制定的地方性法规、涉及本市特别重大事项的地方性法规以及市人民代表大会认为应当由其制定的地方性法规，应当由市人民代表大会审议通过。
> 在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称市人大常委会）可以对市人民代表大会制定的地方性法规进行部分补充、修改，但不得同该地方性法规的基本原则相抵触。

[第 8 条 · 地方立法权限及常委会闭会期间的部分补充和修改 · 查看 Lean 形式化](儋州市制定地方性法规条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方立法权限及常委会闭会期间的部分补充和修改。一般权限以地方实际需要、事项范围及与各上位规范相容为条件，法律特别规定优先，法定事项、特别重大事项及大会认定事项由大会审议通过 -/
def ordinaryLawmaking (localNeed coveredSubject constitution statutes regulations provincial specialLaw : Bool) : Bool :=
  localNeed && coveredSubject && constitution && statutes && regulations && provincial && !specialLaw

def assemblyApprovalRequired (assignedByLaw majorCityMatter reservedByAssembly : Bool) : Bool :=
  assignedByLaw || majorCityMatter || reservedByAssembly

def recessChangeAllowed (inRecess assemblyEnacted partialChange basicPrinciplesPreserved : Bool) : Bool :=
  inRecess && assemblyEnacted && partialChange && basicPrinciplesPreserved

theorem recessChangesPreservePrinciples (inRecess assemblyEnacted partialChange : Bool) :
    recessChangeAllowed inRecess assemblyEnacted partialChange false = false := by
  simp [recessChangeAllowed]

example : ordinaryLawmaking true true true true true true false = true := by decide
example : ordinaryLawmaking true true true true true true true = false := by decide
example : assemblyApprovalRequired false true false = true := by decide
example : recessChangeAllowed true true true false = false := by decide
```

</details>

> 第三十五条　市人大常委会会议审议地方性法规案，主要就法规草案内容的合法性、制度规范的合理性、具体规定的适当性、体例结构的科学性以及法律用语的规范性进行审议。

[第 35 条 · 市人大常委会审议法规案 · 查看 Lean 形式化](儋州市制定地方性法规条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市人大常委会审议法规案。主要审议维度包括内容合法、制度合理、具体规定适当、结构科学和用语规范 -/
def coversMainReviewTopics (legality reasonableness appropriateness draftStructure terminology : Bool) : Bool :=
  legality && reasonableness && appropriateness && draftStructure && terminology

theorem draftReviewIncludesTerminology (a b c d : Bool) :
    coversMainReviewTopics a b c d false = false := by simp [coversMainReviewTopics]

example : coversMainReviewTopics true true true true true = true := by decide
example : coversMainReviewTopics true false true true true = false := by decide
```

</details>

> 第五十八条　交付市人民代表大会及其常委会全体会议表决未获得通过的地方性法规案，提案人认为必须制定该法规的，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。

[第 58 条 · 表决未通过的法规案重新提出 · 查看 Lean 形式化](儋州市制定地方性法规条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过的法规案重新提出。提案人认为必须制定的可依程序重新提出，由主席团或主任会议决定是否列入议程 -/
def mayResubmit (failedPlenaryVote proponentDeemsNecessary procedureFollowed : Bool) : Bool :=
  failedPlenaryVote && proponentDeemsNecessary && procedureFollowed

def resubmittedOnAgenda (failedPlenaryVote proponentDeemsNecessary procedureFollowed agendaBodyApproves : Bool) : Bool :=
  mayResubmit failedPlenaryVote proponentDeemsNecessary procedureFollowed && agendaBodyApproves

theorem resubmissionDoesNotPlaceOnAgenda (failed necessary procedure : Bool) :
    resubmittedOnAgenda failed necessary procedure false = false := by
  simp [resubmittedOnAgenda]

example : resubmittedOnAgenda true true true true = true := by decide
example : mayResubmit true true false = false := by decide
```

</details>

### [儋州市矿山生态修复规定](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2)

索引公布日 2024-08-06，施行日 2024-09-01。

> 第六条　矿产资源开发利用造成生态环境破坏的，采矿权人应当履行矿山生态修复义务，不因采矿权出租、抵押、终止而免除；违反法律规定开采矿产资源的，非法开采行为人除依法承担相应法律责任外，还应当履行生态修复义务。
> 责任人灭失或者难以确定的，或者政策性关闭时确定由政府承担治理恢复责任的废弃矿山（以下统称历史遗留矿山）由市人民政府承担生态修复责任并组织实施。

[第 6 条 · 矿山生态修复责任归属 · 查看 Lean 形式化](儋州市矿山生态修复规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 矿山生态修复责任归属。采矿权人因开发利用造成生态破坏承担修复义务，采矿权变动不免责；非法开采者还承担修复义务；历史遗留矿山由市政府负责并组织修复 -/
def rightsHolderRestores (developmentCausedDamage _leased _mortgaged _ended : Bool) : Bool :=
  developmentCausedDamage

def illegalMinerComplies (illegalMining legalLiabilityFulfilled restorationFulfilled : Bool) : Bool :=
  !illegalMining || (legalLiabilityFulfilled && restorationFulfilled)

def cityGovernmentRestores (responsiblePartyGone difficultToIdentify policyClosureAssignedToGovernment abandoned : Bool) : Bool :=
  abandoned && (responsiblePartyGone || difficultToIdentify || policyClosureAssignedToGovernment)

theorem miningRightChangesDoNotReleaseRestoration (leased mortgaged ended : Bool) :
    rightsHolderRestores true leased mortgaged ended = true := rfl

example : cityGovernmentRestores false true false true = true := by decide
example : cityGovernmentRestores false false false true = false := by decide
example : illegalMinerComplies true true false = false := by decide
```

</details>

> 第七条　修复责任人应当根据实际情况，采取下列措施治理、修复矿产资源开发利用活动对生态环境造成的影响和损害：
> （一）对矿区及其周边采取清除危岩、削坡减荷、加固坡面、修建挡护设施和截（排）水沟、集水池等措施；
> （二）对可能被损毁的耕地、林地、草地等，进行表土剥离、集中存放和再利用，优先用于复垦土地的土壤改良；
> （三）对植被破坏后裸露的山体等进行生态复绿，对开采活动造成的岩坑、已经塌陷的采空区或者勘查矿产资源遗留的钻孔、探槽等进行封闭、回填、复垦或者综合利用，对不能及时进行回填的采空区，应当采取安全防范措施；
> （四）对尾矿库采取防渗漏、防扬散、防溃坝等措施，及时进行土地复垦或者生态复绿后闭库销号；
> （五）其他治理修复措施。

[第 7 条 · 生态修复措施选择及表土利用顺序 · 查看 Lean 形式化](儋州市矿山生态修复规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生态修复措施选择及表土利用顺序。建模依实际情况选择措施及表土再利用时优先用于复垦土地的土壤改良，限于行政义务层面 -/
def restorationPlanningCompliance (matchesSiteConditions topsoilProvisionApplies reclamationSoilPriority : Bool) : Bool :=
  matchesSiteConditions && (!topsoilProvisionApplies || reclamationSoilPriority)

theorem topsoilReuseRequiresReclaimedLandPriority (matchesSiteConditions : Bool) :
    restorationPlanningCompliance matchesSiteConditions true false = false := by
  simp [restorationPlanningCompliance]

example : restorationPlanningCompliance true true true = true := by decide
example : restorationPlanningCompliance false false true = false := by decide
```

</details>

> 第十六条　在符合国土空间规划前提下，支持通过建设矿山公园、地质博物馆、植物园、湿地公园、休闲农业、观光绿道、体育场所等多元化主题项目的方式开展矿山生态修复，推动矿山生态修复与文化、旅游、体育、康养等产业融合发展。

[第 16 条 · 多元主题项目生态修复 · 查看 Lean 形式化](儋州市矿山生态修复规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 多元主题项目生态修复。在符合国土空间规划的前提下，支持以多元主题项目开展矿山生态修复并推动产业融合 -/
def supportsThemedRestoration (spatialPlanCompliant themedProject restoresMine : Bool) : Bool :=
  spatialPlanCompliant && themedProject && restoresMine

theorem themedRestorationRequiresSpatialPlanning (themedProject restoresMine : Bool) :
    supportsThemedRestoration false themedProject restoresMine = false := rfl

example : supportsThemedRestoration true true true = true := by decide
example : supportsThemedRestoration false true true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [儋州市东坡文化资源保护利用规定](原文/儋州市东坡文化资源保护利用规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf019763050d6200cb) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [5](儋州市东坡文化资源保护利用规定.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 7 条 · 规划方案核对](条文补录1401.lean#L13) · [第 8 条 · 并列行为核对](条文补录2301.lean#L12) · [第 9 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 10 条 · 并列义务](条文补录401.lean#L15) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [13](儋州市东坡文化资源保护利用规定.lean#L36) · [第 14 条 · 鼓励职责核对](条文补录2801.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 17 条 · 行动合法性核对](条文补录2501.lean#L13) · [第 18 条 · 义务](行为规范001.lean#L16) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L12) · [第 21 条 · 何时开始施行](条文补录001.lean#L14) |
| [儋州市优化营商环境若干规定](原文/儋州市优化营商环境若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [2](儋州市优化营商环境若干规定.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L23) · [4](儋州市优化营商环境若干规定.lean#L28) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 10 条 · 制定编制主体](条文补录2201.lean#L12) · [第 11 条 · 并列两项任务](条文补录1101.lean#L13) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 14 条 · 义务](行为规范001.lean#L35) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 18 条 · 义务](行为规范001.lean#L43) · [第 19 条 · 可选办理方式](条文补录3101.lean#L12) · [第 20 条 · 并列三项任务](条文补录1101.lean#L26) · [第 21 条 · 义务](行为规范001.lean#L47) · [第 22 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L51) · [第 24 条 · 义务](行为规范001.lean#L55) · [第 25 条 · 并列行为核对](条文补录2301.lean#L26) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 27 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 28 条 · 义务](行为规范001.lean#L59) · [第 29 条 · 办理程度核对](条文补录2501.lean#L39) · [第 30 条 · 义务](行为规范001.lean#L63) · [第 31 条 · 可选办理方式](条文补录3101.lean#L26) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [34](施行日期.lean#L1) |
| [儋州市制定地方性法规条例](原文/儋州市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [2](儋州市制定地方性法规条例.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L70) · [8](儋州市制定地方性法规条例.lean#L30) · [第 9 条 · 义务](行为规范001.lean#L74) · [第 10 条 · 办理程度核对](条文补录2501.lean#L52) · [第 11 条 · 义务](行为规范001.lean#L78) · [第 12 条 · 义务](行为规范001.lean#L82) · [第 13 条 · 义务](行为规范001.lean#L86) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 制定编制主体](条文补录2201.lean#L25) · [第 16 条 · 主体许可行为](条文补录901.lean#L12) · [第 17 条 · 征求职责核对](条文补录2801.lean#L39) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 条件义务](条文补录401.lean#L28) · [第 20 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 21 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 22 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 23 条 · 分句条件义务](条文补录601.lean#L14) · [第 24 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 25 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 27 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 28 条 · 过半数](条文补录101.lean#L13) · [第 29 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 30 条 · 分句条件义务](条文补录601.lean#L27) · [第 31 条 · 决定审批主体](条文补录2201.lean#L38) · [第 32 条 · 条件义务](条文补录401.lean#L41) · [第 33 条 · 条件许可行为](条文补录901.lean#L25) · [第 34 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [35](儋州市制定地方性法规条例.lean#L55) · [第 36 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 37 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L82) · [第 39 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 阶段义务](条文补录501.lean#L28) · [第 42 条 · 数量下限](条文补录101.lean#L26) · [第 43 条 · 事前授权分支核对](条文补录3701.lean#L12) · [第 44 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 45 条 · 过半数](条文补录101.lean#L37) · [第 46 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 47 条 · 可选办理方式](条文补录3101.lean#L96) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 49 条 · 事前履责分支核对](条文补录3701.lean#L40) · [第 50 条 · 义务接收对象核对](条文补录2901.lean#L26) · [第 51 条 · 提请决定与决定记录](条文补录11601.lean#L13) · [第 52 条 · 期限余量](数值规则.lean#L11) · [第 53 条 · 主体许可行为](条文补录901.lean#L38) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 55 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 56 条 · 并列行为核对](条文补录2301.lean#L40) · [第 57 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [58](儋州市制定地方性法规条例.lean#L69) · [第 59 条 · 条件义务](条文补录401.lean#L67) · [第 60 条 · 主体许可行为](条文补录901.lean#L51) · [第 61 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 62 条 · 条件义务](条文补录401.lean#L80) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L11) · [第 64 条 · 条件义务](条文补录401.lean#L93) · [第 65 条 · 义务](行为规范001.lean#L90) · [第 66 条 · 何时开始施行](条文补录001.lean#L27) |
| [儋州市矿山生态修复规定](原文/儋州市矿山生态修复规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 义务](行为规范001.lean#L97) · [第 5 条 · 将字限定与同案行为核对](条文补录8101.lean#L26) · [6](儋州市矿山生态修复规定.lean#L11) · [7](儋州市矿山生态修复规定.lean#L33) · [第 8 条 · 义务](行为规范001.lean#L101) · [第 9 条 · 鼓励事项](条文补录1501.lean#L12) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 11 条 · 职责分工事项](条文补录801.lean#L11) · [第 12 条 · 编制文件](条文补录1601.lean#L64) · [第 13 条 · 编制文件](条文补录1601.lean#L77) · [第 14 条 · 主体许可行为](条文补录901.lean#L64) · [第 15 条 · 条件义务](条文补录401.lean#L106) · [16](儋州市矿山生态修复规定.lean#L53) · [第 17 条 · 并列义务](条文补录401.lean#L119) · [第 18 条 · 分句条件义务](条文补录601.lean#L53) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 20 条 · 加强工作](条文补录1701.lean#L25) · [第 21 条 · 义务](行为规范001.lean#L105) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 24 条 · 条件义务](条文补录401.lean#L132) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 26 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 28 条 · 何时开始施行](条文补录001.lean#L40) |

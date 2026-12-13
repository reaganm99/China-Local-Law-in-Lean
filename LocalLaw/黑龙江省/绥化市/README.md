# 绥化市地方性法规

[返回黑龙江省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 11 件**　共归档 11 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 458 / 458 个可计条号，其中 447 条涉及具体规则，另有 11 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [绥化市中小学校校园周边环境管理条例](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6)

索引公布日 2023-01-06，施行日 2023-03-01。

> 第十八条　禁止任何单位、个人在中小学校校园边界任意一点向外沿直线延伸二百米范围内燃放烟花爆竹。

[第 18 条 · 禁止燃放的距离边界 · 查看 Lean 形式化](绥化市中小学校校园周边环境管理条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止燃放的距离边界。单位和个人从中小学校边界任一点向外沿直线二百米范围内燃放烟花爆竹均受该条禁止。距离参数表示到边界某点的向外直线距离。 -/
def schoolFireworksProhibited (outwardFromBoundary : Bool) (metres : Rat) : Prop :=
  outwardFromBoundary = true ∧ 0 ≤ metres ∧ metres ≤ 200

theorem fireworksProhibitedAtBoundaryLimit : schoolFireworksProhibited true 200 := by
  unfold schoolFireworksProhibited
  decide +kernel

example : schoolFireworksProhibited true (399 / 2) := by
  unfold schoolFireworksProhibited
  decide +kernel

example : ¬ schoolFireworksProhibited true (401 / 2) := by
  unfold schoolFireworksProhibited
  decide +kernel

example : ¬ schoolFireworksProhibited false 150 := by
  unfold schoolFireworksProhibited
  decide +kernel
```

</details>

> 第二十三条　未经中小学校允许，未成年学生不得将手机等智能终端产品带入课堂。学生确有将手机等智能终端产品带入校园需求的，须经学生家长同意、书面提出申请，进校后应将手机等智能终端产品交由学校统一保管。
> 禁止将手机等智能终端产品计时出租给未成年学生，变相从事互联网上网服务经营活动。

[第 23 条 · 学生携带智能终端进校 · 查看 Lean 形式化](绥化市中小学校校园周边环境管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 学生携带智能终端进校。确有携带需求的学生须取得家长同意并书面申请，进校后将终端交学校统一保管。 -/
def campusDeviceCompliance
    (genuineNeed parentalConsent writtenApplication handedToSchool : Bool) : Bool :=
  genuineNeed && parentalConsent && writtenApplication && handedToSchool

theorem missing_written_application_excludes_compliance
    (genuineNeed parentalConsent handedToSchool : Bool) :
    campusDeviceCompliance genuineNeed parentalConsent false handedToSchool = false := by
  cases genuineNeed <;> cases parentalConsent <;> rfl

example : campusDeviceCompliance true true true true = true := rfl
example : campusDeviceCompliance true true false true = false := rfl
```

</details>

> 第三十条　中小学校校园周边的食品经营者严禁采购、贮存和销售包装或者标签标识具有色情、暴力、不良诱导形式或者内容的食品。

[第 30 条 · 校园周边食品经营者的采购、贮存和销售禁令 · 查看 Lean 形式化](绥化市中小学校校园周边环境管理条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 校园周边食品经营者的采购、贮存和销售禁令。包装或标签标识任一含色情、暴力或不良诱导的形式或内容时，校园周边食品经营者不得采购、贮存或销售该食品。 -/
inductive FoodHandling where
  | purchase | store | sell | other

structure FoodMark where
  sexual : Bool
  violent : Bool
  improperInducement : Bool

def prohibitedFoodMark (mark : FoodMark) : Bool :=
  mark.sexual || mark.violent || mark.improperInducement

def schoolFoodHandlingProhibited (nearbyFoodOperator : Bool) (action : FoodHandling)
    (packaging labelMark : FoodMark) : Bool :=
  nearbyFoodOperator && (prohibitedFoodMark packaging || prohibitedFoodMark labelMark) &&
    match action with
    | .purchase | .store | .sell => true
    | .other => false

theorem labelAloneBarsHandling (packaging labelMark : FoodMark)
    (h : prohibitedFoodMark labelMark = true) :
    schoolFoodHandlingProhibited true .purchase packaging labelMark = true ∧
    schoolFoodHandlingProhibited true .store packaging labelMark = true ∧
    schoolFoodHandlingProhibited true .sell packaging labelMark = true := by
  simp [schoolFoodHandlingProhibited, h]

example : schoolFoodHandlingProhibited true .store ⟨false, true, false⟩
    ⟨false, false, false⟩ = true := by decide
example : schoolFoodHandlingProhibited true .sell ⟨false, false, false⟩
    ⟨false, false, false⟩ = false := by decide
example : schoolFoodHandlingProhibited false .purchase ⟨true, false, false⟩
    ⟨false, false, false⟩ = false := by decide
```

</details>

### [绥化市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79)

索引公布日 2025-04-03，施行日 2025-04-03。

> 第四十三条　经市人民代表大会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以依照本章规定的程序重新提出。

[第 43 条 · 未通过的地方性法规案重新提出 · 查看 Lean 形式化](绥化市人民代表大会及其常务委员会立法条例.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未通过的地方性法规案重新提出。经市人民代表大会全体会议表决未获通过的地方性法规案，提案人认为必须制定的，可以依本章规定程序重新提出。 -/
inductive PlenaryVoteResult where
  | notHeld | passed | failed

def municipalBillResubmissionAllowed (localRegulationBill : Bool) (vote : PlenaryVoteResult)
    (proposerConsidersNecessary followsChapterProcedure : Bool) : Bool :=
  match vote with
  | .failed => localRegulationBill && proposerConsidersNecessary && followsChapterProcedure
  | .notHeld | .passed => false

theorem failedBillMayBeResubmitted :
    municipalBillResubmissionAllowed true .failed true true = true := by rfl

example : municipalBillResubmissionAllowed true .failed true true = true := by decide
example : municipalBillResubmissionAllowed true .failed true false = false := by decide
example : municipalBillResubmissionAllowed true .notHeld true true = false := by decide
```

</details>

> 第六十七条　经常务委员会表决未获通过的地方性法规案，如果提案人认为必须制定地方性法规的，可以按照本章规定的程序重新提出。

[第 67 条 · 常务委员会未通过的地方性法规案 · 查看 Lean 形式化](绥化市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 常务委员会未通过的地方性法规案。常务委员会表决未通过后，提案人认为必须制定的，可以按照本章程序重新提出。 -/
def resubmissionUnderArticle67
    (voteFailed sponsorFindsNecessary chapterProcedureFollowed : Bool) : Bool :=
  voteFailed && sponsorFindsNecessary && chapterProcedureFollowed

theorem failed_vote_and_necessity_allow_procedural_resubmission
    (procedureFollowed : Bool) :
    resubmissionUnderArticle67 true true procedureFollowed = procedureFollowed := rfl

example : resubmissionUnderArticle67 true true true = true := rfl
example : resubmissionUnderArticle67 true true false = false := rfl
```

</details>

> 第七十三条　地方性法规在本市行政区域内具有法律效力，其效力高于本市人民政府规章。

[第 73 条 · 地方性法规效力地域和层级 · 查看 Lean 形式化](绥化市人民代表大会及其常务委员会立法条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规效力地域和层级。地方性法规在本市行政区域内具有法律效力，且高于本市人民政府规章。 -/
inductive MunicipalNorm where
  | localRegulation | governmentRule

def municipalNormRank (norm : MunicipalNorm) : Nat :=
  match norm with
  | .localRegulation => 2
  | .governmentRule => 1

def localRegulationEffective (inCityAdministrativeArea : Bool) : Prop :=
  inCityAdministrativeArea = true

theorem municipalRegulationHasHigherForce :
    localRegulationEffective true ∧
      municipalNormRank .governmentRule < municipalNormRank .localRegulation := by
  exact ⟨rfl, by decide⟩

example : municipalNormRank .governmentRule < municipalNormRank .localRegulation := by decide
example : ¬ municipalNormRank .localRegulation < municipalNormRank .governmentRule := by decide
example : ¬ localRegulationEffective false := by
  unfold localRegulationEffective
  decide
```

</details>

> 第七十六条　地方性法规适用中，如果与国务院部门规章对同一事项的规定不一致，不能确定如何适用时，执行机关应当向市人民代表大会常务委员会及时报告，由市人民代表大会常务委员会履行有关程序，依法报请国务院提出处理意见。

[第 76 条 · 地方性法规与国务院部门规章的适用冲突 · 查看 Lean 形式化](绥化市人民代表大会及其常务委员会立法条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规与国务院部门规章的适用冲突。对同一事项规定不一致且不能确定如何适用的，执行机关应及时向市人大常委会报告，市人大常委会履行程序并依法报请国务院提出处理意见。 -/
def article76ProcedureTriggered
    (sameMatter inconsistent applicationUndetermined : Bool) : Bool :=
  sameMatter && inconsistent && applicationUndetermined

theorem determinate_application_leaves_article_76_procedure_untriggered
    (sameMatter inconsistent : Bool) :
    article76ProcedureTriggered sameMatter inconsistent false = false := by
  cases sameMatter <;> cases inconsistent <;> rfl

example : article76ProcedureTriggered true true true = true := rfl
example : article76ProcedureTriggered true true false = false := rfl
```

</details>

### [绥化市保护松花江新发饮用水水源规定](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2)

索引公布日 2025-06-05，施行日 2025-08-01。

> 第十七条　违反本规定，负有职责的人民政府以及有关部门滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法处理。

[第 17 条 · 第十七条 · 查看 Lean 形式化](绥化市保护松花江新发饮用水水源规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十七条。负有职责的政府或有关部门违反本规定且有滥用职权、玩忽职守或徇私舞弊情形时，依法处理两类直接责任人员 -/
def waterSourceAccountabilityApplies (coveredBody violates abuse neglect favoritism
    supervisor otherDirectlyResponsible : Bool) : Bool :=
  coveredBody && violates && (abuse || neglect || favoritism) &&
    (supervisor || otherDirectlyResponsible)

theorem waterSourceNeglectTriggersAccountability (abuse favoritism : Bool) :
    waterSourceAccountabilityApplies true true abuse true favoritism true false = true ∧
    waterSourceAccountabilityApplies true true abuse true favoritism false true = true := by
  simp [waterSourceAccountabilityApplies]

example : waterSourceAccountabilityApplies true true false false true false true = true := by decide
example : waterSourceAccountabilityApplies true false true true true true false = false := by decide
```

</details>

### [绥化市城市公园条例](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163)

索引公布日 2018-12-27，施行日 2019-03-01。

> 第二十一条　在城市公园举办大型群众性活动应当征得城市公园行政主管部门同意，并按照有关规定报公安机关等相关部门审批。其他宣传、演出、展览等公众活动，应当征得城市公园管理单位同意。活动内容应当健康、文明，活动开展应当遵守法律、法规的相关规定。

[第 21 条 · 第二十一条前两句 · 查看 Lean 形式化](绥化市城市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十一条前两句。区分大型群众性活动与其他公众活动的同意和审批要求 -/
def parkEventApprovalsMet (large authorityConsent approvalsAsRequired managementConsent : Bool) : Bool :=
  if large then authorityConsent && approvalsAsRequired else managementConsent

theorem largeParkEventNeedsAuthorityConsent (approvalsAsRequired managementConsent : Bool) :
    parkEventApprovalsMet true false approvalsAsRequired managementConsent = false := by
  simp [parkEventApprovalsMet]

example : parkEventApprovalsMet true true true false = true := by decide
example : parkEventApprovalsMet true true false true = false := by decide
example : parkEventApprovalsMet false false false true = true := by decide
```

</details>

> 第二十四条　在城市公园开展广场舞、乐器演奏、播放歌曲、唱歌等体育健身、文化娱乐活动，应当于每日六时至二十一时在城市公园规定的区域进行，所产生的社会生活噪声不得超过《声环境质量标准》相关规定。
> 城市公园管理单位应当在健身娱乐主要活动区域设置告示牌，告知城市公园环境噪声限值和禁止事项。

[第 24 条 · 第二十四条第一款 · 查看 Lean 形式化](绥化市城市公园条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十四条第一款。公园健身娱乐活动须在指定区域于每日六时至二十一时进行，噪声不得超过适用限值 -/
def parkActivityRequirementsMet (startMinute endMinute noise applicableLimit : Nat)
    (designatedArea : Bool) : Prop :=
  360 ≤ startMinute ∧ startMinute ≤ endMinute ∧ endMinute ≤ 1260 ∧
    designatedArea = true ∧ noise ≤ applicableLimit

theorem parkActivityMeetsTimeAreaAndNoiseRules (startMinute endMinute noise limit : Nat)
    (startsOnTime : 360 ≤ startMinute) (ordered : startMinute ≤ endMinute)
    (endsOnTime : endMinute ≤ 1260) (withinLimit : noise ≤ limit) :
    parkActivityRequirementsMet startMinute endMinute noise limit true :=
  ⟨startsOnTime, ordered, endsOnTime, rfl, withinLimit⟩

example : parkActivityRequirementsMet 360 1260 55 55 true := by
  unfold parkActivityRequirementsMet
  decide
example : ¬ parkActivityRequirementsMet 360 1261 55 55 true := by
  unfold parkActivityRequirementsMet
  decide
```

</details>

### [绥化市城市市容和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff)

索引公布日 2019-12-25，施行日 2020-03-01。

> 第三十三条　从事运输建筑垃圾的车辆所有权人应当到市容环境主管部门办理建筑垃圾准运证，并按照市容环境主管部门指定的时间、路线运送到指定的场地倾倒。

[第 33 条 · 建筑垃圾运输车辆所有权人 · 查看 Lean 形式化](绥化市城市市容和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑垃圾运输车辆所有权人。从事建筑垃圾运输的车辆所有权人应办理建筑垃圾准运证，并按主管部门指定的时间、路线运送到指定场地倾倒。 -/
def constructionWasteTransportCompliance
    (hasPermit designatedTime designatedRoute designatedDisposalSite : Bool) : Bool :=
  hasPermit && designatedTime && designatedRoute && designatedDisposalSite

theorem authorized_transport_requires_designated_disposal_site (designatedSite : Bool) :
    constructionWasteTransportCompliance true true true designatedSite = designatedSite := rfl

example : constructionWasteTransportCompliance true true true true = true := rfl
example : constructionWasteTransportCompliance true true true false = false := rfl
```

</details>

> 第四十条　市容环境主管部门或者其他有关行政管理部门查处违法行为时无法确定当事人的，可以在公共媒体或者违法违规行为发生地显著位置发布公告，督促当事人依法接受处理，公告十五日后仍未清理的，由市容环境主管部门或者其他有关行政管理部门依法作出清理或者拆除决定。
> 市容环境主管部门或者其他有关行政管理部门可以将行政执法文书张贴在违法行为发生地显著位置，予以公告送达，同时应当采取拍照、录像等方式记录张贴过程。

[第 40 条 · 查处违法行为无法确定当事人时的清理或拆除决定 · 查看 Lean 形式化](绥化市城市市容和环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 查处违法行为无法确定当事人时的清理或拆除决定。无法确定当事人而依法公告的，公告满十五日仍未清理时，由有关主管部门依法作出清理或拆除决定。 -/
def cleanupDecisionTriggered
    (partyUnidentified lawfulNotice stillUncleared : Bool) (completedDays : Nat) : Prop :=
  partyUnidentified = true ∧ lawfulNotice = true ∧ stillUncleared = true ∧
    15 ≤ completedDays

theorem decision_requires_fifteen_days_after_notice
    {partyUnidentified lawfulNotice stillUncleared : Bool} {completedDays : Nat}
    (triggered : cleanupDecisionTriggered partyUnidentified lawfulNotice stillUncleared completedDays) :
    15 ≤ completedDays :=
  triggered.2.2.2

example : cleanupDecisionTriggered true true true 15 := by
  unfold cleanupDecisionTriggered
  decide

example : ¬ cleanupDecisionTriggered true true true 14 := by
  unfold cleanupDecisionTriggered
  decide
```

</details>

### [绥化市安肇新河流域水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e)

索引公布日 2026-05-21，施行日 2026-09-01。

> 第三十五条　流域内各级人民政府、负有生态环境保护监督管理职责的部门、机构，有《中华人民共和国生态环境法典》第一千零六十二条规定情形的，或者不履行跨区域协作职责的，对负有责任的领导人员和直接责任人员依法给予处分。

[第 35 条 · 第三十五条 · 查看 Lean 形式化](绥化市安肇新河流域水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十五条。流域内所列机关有法典所列情形或不履行跨区域协作职责时，对两类责任人员依法处分 -/
def disciplineUnderBasinRule (coveredBody codeGround cooperationFailure responsibleLeader
    directlyResponsible : Bool) : Bool :=
  coveredBody && (codeGround || cooperationFailure) &&
    (responsibleLeader || directlyResponsible)

theorem cooperationFailureTriggersDiscipline (codeGround : Bool) :
    disciplineUnderBasinRule true codeGround true true false = true ∧
    disciplineUnderBasinRule true codeGround true false true = true := by
  simp [disciplineUnderBasinRule]

example : disciplineUnderBasinRule true true false false true = true := by decide
example : disciplineUnderBasinRule true true true false false = false := by decide
```

</details>

> 第三十六条　企业事业单位有本条例规定的违法情形，其负有责任的领导人员和直接责任人员属于公职人员的，依法给予处分。

[第 36 条 · 第三十六条 · 查看 Lean 形式化](绥化市安肇新河流域水污染防治条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十六条。企事业单位违反本条例时，属于公职人员的责任领导人员和直接责任人员依法受处分 -/
def enterpriseDisciplineUnderBasinRule (enterpriseViolation responsibleLeader
    directlyResponsible publicServant : Bool) : Bool :=
  enterpriseViolation && (responsibleLeader || directlyResponsible) && publicServant

theorem basinEnterpriseDisciplineRequiresPublicService
    (enterpriseViolation responsibleLeader directlyResponsible : Bool) :
    enterpriseDisciplineUnderBasinRule enterpriseViolation responsibleLeader directlyResponsible false =
      false := by
  simp [enterpriseDisciplineUnderBasinRule]

example : enterpriseDisciplineUnderBasinRule true false true true = true := by decide
example : enterpriseDisciplineUnderBasinRule false true false true = false := by decide
```

</details>

> 第三十八条　本条例自2026年9月1日起施行。

[第 38 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [绥化市机动车停车管理条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3)

国家库镜像公布日 2023-11-15，施行日 2024-01-01。

> 第十六条　居民住宅小区内，在不影响消防安全、道路通行的前提下，依照《中华人民共和国民法典》第二百七十八条规定，经业主大会同意后，可以在业主共有的道路或者其他场地上施划停车位，供业主有偿或者无偿使用。收取费用的，计费方式、收费标准、收益分配和管理等事项由业主大会决定。利用业主共有部分产生的停车服务收入，在扣除合理成本后，属于业主共有。
> 依法取得居民住宅小区规划外停车位经营管理资格的人应当以合理的方式向业主公开停车位经营、收益以及收益分配等情况，且每年不少于一次向业主大会、业主委员会报告，并及时答复业主提出的询问。

[第 16 条 · 停车经营报告 · 查看 Lean 形式化](绥化市机动车停车管理条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide
```

</details>

> 第三十一条　执行任务的军车、警车、消防车、救护车、救灾抢险车、环卫车、市政设施维护维修车、救助管理车以及持有肢体残疾证的人驾驶的专用机动车等车辆停放免收停车服务费。

[第 31 条 · 停车服务费减免 · 查看 Lean 形式化](绥化市机动车停车管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 停车服务费减免。所列公务、救助等车辆执行任务时免收停车服务费。持有肢体残疾证者驾驶专用机动车时也免收。其他获认定为条文所指等车辆的类别保留为外部事实。 -/
inductive ParkingVehicle where
  | military | police | fire | ambulance | disasterRelief | sanitation
  | municipalMaintenance | socialAssistance | disabilitySpecialMotor | other

def parkingFeeExempt (vehicle : ParkingVehicle) (onDuty driverHasPhysicalDisabilityCard
    otherVehicleCovered : Bool) : Bool :=
  match vehicle with
  | .military | .police | .fire | .ambulance | .disasterRelief | .sanitation
    | .municipalMaintenance | .socialAssistance => onDuty
  | .disabilitySpecialMotor => driverHasPhysicalDisabilityCard
  | .other => otherVehicleCovered

theorem certifiedDriverSpecialVehicleFree (onDuty otherCovered : Bool) :
    parkingFeeExempt .disabilitySpecialMotor onDuty true otherCovered = true := by rfl

example : parkingFeeExempt .sanitation true false false = true := by decide
example : parkingFeeExempt .sanitation false false false = false := by decide
example : parkingFeeExempt .disabilitySpecialMotor false false false = false := by decide
```

</details>

> 第三十二条　经营性公共停车场应当配建监控、门禁、车位占用状态提示、停车引导、电子信息数据处理以及接驳等信息化管理系统。

[第 32 条 · 节选车位占用状态提示、停车引导、电子信息数据处理和接驳 · 查看 Lean 形式化](绥化市机动车停车管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选车位占用状态提示、停车引导、电子信息数据处理和接驳。经营性公共停车场应配建条文所列系统，本模型核对其中四类信息化系统。 -/
def parkingInformationRequirementsMet (commercialPublicLot occupancyDisplay
    parkingGuidance dataProcessing connection : Bool) : Prop :=
  commercialPublicLot = true →
    occupancyDisplay = true ∧ parkingGuidance = true ∧
      dataProcessing = true ∧ connection = true

theorem commercialLotNeedsGuidance (occupancyDisplay parkingGuidance dataProcessing connection : Bool)
    (h : parkingInformationRequirementsMet true occupancyDisplay parkingGuidance dataProcessing connection) :
    parkingGuidance = true :=
  (h rfl).2.1

example : parkingInformationRequirementsMet true true true true true := by
  unfold parkingInformationRequirementsMet
  decide
example : ¬ parkingInformationRequirementsMet true true false true true := by
  unfold parkingInformationRequirementsMet
  decide
example : parkingInformationRequirementsMet false false false false false := by
  unfold parkingInformationRequirementsMet
  decide
```

</details>

### [绥化市规模以下畜禽养殖污染防治条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014)

索引公布日 2024-12-31，施行日 2025-03-01。

> 第五条　本条例由市、县（市、区）人民政府指定的规模以下畜禽养殖污染防治行政主管部门负责组织实施。
> 生态环境、农业农村、发展和改革、自然资源、住房和城乡建设、财政、公安、卫生健康、水务、林业和草原、市场监督管理、城市管理行政执法等部门在各自职责范围内，做好规模以下畜禽养殖污染防治相关工作。
> 乡（镇）人民政府、街道办事处在职责范围内负责本区域内规模以下畜禽养殖污染防治执法监督、畜禽养殖废弃物无害化处理等相关工作。

[第 5 条 · 组织实施和职责分工 · 查看 Lean 形式化](绥化市规模以下畜禽养殖污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组织实施和职责分工。市、县（市、区）人民政府可以指定相应行政主管部门负责组织实施。相关部门在各自职责范围内履职，乡镇政府和街道办事处在职责及辖区内履职。 -/
inductive DesignatingLevel where
  | city | countyLevel | township
  deriving DecidableEq

def OrganizesImplementation (level : DesignatingLevel)
    (designated : Bool) : Prop :=
  designated = true ∧ (level = .city ∨ level = .countyLevel)

def HasLocalAdministrativeDuty (withinFunctions withinTerritory : Bool) : Prop :=
  withinFunctions = true ∧ withinTerritory = true

theorem designated_authority_organizes_implementation
    (level : DesignatingLevel) (h : level = .city ∨ level = .countyLevel) :
    OrganizesImplementation level true := ⟨rfl, h⟩

example : OrganizesImplementation .countyLevel true := by
  exact designated_authority_organizes_implementation .countyLevel (Or.inr rfl)
example : ¬ OrganizesImplementation .township true := by
  unfold OrganizesImplementation
  decide
example : HasLocalAdministrativeDuty true true := ⟨rfl, rfl⟩
example : ¬ HasLocalAdministrativeDuty true false := by
  unfold HasLocalAdministrativeDuty
  decide
```

</details>

> 第十九条　任何单位和个人都有权对畜禽养殖废弃物直接排放、随意弃置和处理染疫畜禽或者病死畜禽等污染环境行为向负有监管职责的行政主管部门进行举报。

[第 19 条 · 举报权 · 查看 Lean 形式化](绥化市规模以下畜禽养殖污染防治条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报权。单位和个人均有权就列举的污染环境行为以及其他污染环境行为，向负有监管职责的行政主管部门举报。 -/
inductive PollutionReporter where
  | organization | individual

inductive ReportedPollution where
  | directLivestockWasteDischarge
  | arbitraryDisposalOfAffectedOrDeadAnimals
  | arbitraryHandlingOfAffectedOrDeadAnimals
  | otherPollutingConduct
  | nonpollutingConduct

def hasPollutionReportRight (reporter : PollutionReporter) (conduct : ReportedPollution)
    (competentAdministrativeAuthority : Bool) : Bool :=
  let eligible := match reporter with
    | .organization | .individual => true
  eligible && competentAdministrativeAuthority &&
    match conduct with
    | .nonpollutingConduct => false
    | _ => true

theorem directDischargeReportByEither (reporter : PollutionReporter) :
    hasPollutionReportRight reporter .directLivestockWasteDischarge true = true := by
  cases reporter <;> rfl

example : hasPollutionReportRight .individual .otherPollutingConduct true = true := by decide
example : hasPollutionReportRight .organization .directLivestockWasteDischarge false = false := by decide
example : hasPollutionReportRight .individual .nonpollutingConduct true = false := by decide
```

</details>

> 第二十一条　市人民政府及其有关部门应当自本条例颁布实施两年后组织评估行政处罚的实施情况和必要性，对不适当的行政处罚事项、种类、罚款数额以及乡（镇）人民政府或者街道办事处不能有效承接行政处罚权情况等，应当向市人大常委会提出修改或者废止的建议。

[第 21 条 · 行政处罚评估和修改废止建议 · 查看 Lean 形式化](绥化市规模以下畜禽养殖污染防治条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 行政处罚评估和修改废止建议。市人民政府及有关部门在条例颁布实施两年后组织评估行政处罚实施情况和必要性，发现处罚设定不适当或基层不能有效承接处罚权等情况时向市人大常委会提出修改或者废止建议。 -/
def MustOrganizePenaltyReview (twoYearsElapsed : Bool) : Prop :=
  twoYearsElapsed = true

def MustRecommendAmendmentOrRepeal
    (inappropriatePenalty ineffectiveLocalAssumption otherReviewIssue : Bool) : Prop :=
  inappropriatePenalty = true ∨ ineffectiveLocalAssumption = true ∨ otherReviewIssue = true

theorem ineffective_local_assumption_requires_recommendation
    (inappropriatePenalty otherReviewIssue : Bool) :
    MustRecommendAmendmentOrRepeal inappropriatePenalty true otherReviewIssue :=
  Or.inr (Or.inl rfl)

example : MustOrganizePenaltyReview true := rfl
example : ¬ MustOrganizePenaltyReview false := by
  unfold MustOrganizePenaltyReview
  decide
example : MustRecommendAmendmentOrRepeal true false false := Or.inl rfl
example : ¬ MustRecommendAmendmentOrRepeal false false false := by
  unfold MustRecommendAmendmentOrRepeal
  decide
```

</details>

> 第二十二条　负有规模以下畜禽养殖污染防治监督管理职责的单位、部门及其工作人员违反本条例，未依法履行职责的，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分。

[第 22 条 · 监督管理机关及人员失职责任 · 查看 Lean 形式化](绥化市规模以下畜禽养殖污染防治条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督管理机关及人员失职责任。负有监督管理职责的单位、部门及工作人员违反条例且未依法履职，由有权机关责令改正，对负有直接责任的主管人员和其他直接责任人员依法给予处分。 -/
def MustOrderCorrection (hasDuty violatesOrdinance failedLawfulPerformance : Bool) : Prop :=
  hasDuty = true ∧ violatesOrdinance = true ∧ failedLawfulPerformance = true

def MustDiscipline (hasDuty violatesOrdinance failedLawfulPerformance
    directlyResponsible : Bool) : Prop :=
  MustOrderCorrection hasDuty violatesOrdinance failedLawfulPerformance ∧
  directlyResponsible = true

theorem direct_responsibility_requires_discipline
    (hasDuty violatesOrdinance failedLawfulPerformance : Bool)
    (h : MustOrderCorrection hasDuty violatesOrdinance failedLawfulPerformance) :
    MustDiscipline hasDuty violatesOrdinance failedLawfulPerformance true := ⟨h, rfl⟩

example : MustDiscipline true true true true := ⟨⟨rfl, rfl, rfl⟩, rfl⟩
example : ¬ MustDiscipline true true true false := by
  unfold MustDiscipline MustOrderCorrection
  decide
example : ¬ MustOrderCorrection false true true := by
  unfold MustOrderCorrection
  decide
```

</details>

### [绥化市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c)

索引公布日 2021-01-07，施行日 2021-05-01。

> 第二十二条　餐厨废弃物处置单位应当遵守下列规定：
> （1） 按照餐厨废弃物处置经营协议的约定接收餐厨废弃物；不得接收未取得餐厨废弃物收集、运输特许经营权的单位或者个人运送来的餐厨废弃物；
> （2） 不得使用淘汰的餐厨废弃物处置设备，或者采用淘汰的生产工艺；
> （三）安装使用监测设备，实时监测污染物的排放情况，将监测数据实时公开；监测设备应当与所在地生态环境主管部门的监控设备联网；
> （四）餐厨废弃物贮存、处置过程中排放的废气、废水、废渣等排放物应当符合环境保护和环境卫生要求，防止二次污染；
> （五）利用餐厨废弃物生产的产品应当符合相关的质量标准。

[第 22 条 · 第二十二条第一项 · 查看 Lean 形式化](绥化市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十二条第一项。处置单位应按协议接收餐厨废弃物，并不得接收无收集、运输特许经营权的单位或个人运送的废弃物 -/
def kitchenWasteReceiptRequirementsMet (meetsAgreement carrierHasFranchise : Bool) : Bool :=
  meetsAgreement && carrierHasFranchise

theorem kitchenWasteReceiptRequiresFranchise (meetsAgreement : Bool) :
    kitchenWasteReceiptRequirementsMet meetsAgreement false = false := by
  simp [kitchenWasteReceiptRequirementsMet]

example : kitchenWasteReceiptRequirementsMet true true = true := by decide
example : kitchenWasteReceiptRequirementsMet false true = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [绥化市中小学校校园周边环境管理条例](原文/绥化市中小学校校园周边环境管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 4 条 · 并列三项任务](条文补录1101.lean#L13) · [第 5 条 · 分项义务](条文补录301.lean#L31) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 8 条 · 并列义务](条文补录401.lean#L15) · [第 9 条 · 并列义务](条文补录401.lean#L28) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 11 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 12 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 部门的职能领域与原文称谓](条文补录32101.lean#L9) · [第 14 条 · 义务](行为规范001.lean#L16) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 分项义务](条文补录301.lean#L52) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [18](绥化市中小学校校园周边环境管理条例.lean#L39) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 22 条 · 分句条件义务](条文补录601.lean#L14) · [23](绥化市中小学校校园周边环境管理条例.lean#L11) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 25 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 26 条 · 分项义务](条文补录301.lean#L70) · [第 27 条 · 加强工作](条文补录1701.lean#L12) · [第 28 条 · 加强工作](条文补录1701.lean#L25) · [第 29 条 · 工作日数余量](条文补录001.lean#L14) · [30](绥化市中小学校校园周边环境管理条例.lean#L63) · [第 31 条 · 义务](行为规范001.lean#L24) · [第 32 条 · 地方分句所列主体与事项类别](条文补录31001.lean#L8) · [第 33 条 · 分句条件义务](条文补录601.lean#L27) · [第 34 条 · 及时办理](条文补录1201.lean#L13) · [第 35 条 · 义务](行为规范001.lean#L28) · [第 36 条 · 处罚转致核对](条文补录3301.lean#L12) · [第 37 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 38 条 · 罚款区间](数值规则.lean#L11) · [第 39 条 · 罚款区间](条文补录001.lean#L28) · [第 40 条 · 罚款区间](条文补录001.lean#L41) · [第 41 条 · 罚款区间](条文补录001.lean#L55) · [第 42 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 43 条 · 术语与末尾属类同一对象核对](条文补录14801.lean#L11) · [第 44 条 · 何时开始施行](条文补录001.lean#L69) |
| [绥化市人民代表大会及其常务委员会立法条例](原文/绥化市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79) | 93 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 并列措施记录核对](条文补录11101.lean#L12) · [第 12 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 13 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 14 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 15 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 17 条 · 明确事项核对](条文补录3001.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L35) · [第 19 条 · 办理程度核对](条文补录2501.lean#L26) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 22 条 · 义务](行为规范001.lean#L39) · [第 23 条 · 任一情形](条文补录001.lean#L82) · [第 24 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 25 条 · 直接负责事项](条文补录801.lean#L11) · [第 26 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 27 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 29 条 · 可选办理方式](条文补录3101.lean#L26) · [第 30 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 32 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 33 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 34 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 35 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 36 条 · 派员职责核对](条文补录2801.lean#L13) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 38 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 40 条 · 议程及表决前阶段核对](条文补录5101.lean#L26) · [第 41 条 · 可选委托、授权及邀请](条文补录3101.lean#L68) · [第 42 条 · 过半数](条文补录101.lean#L13) · [43](绥化市人民代表大会及其常务委员会立法条例.lean#L54) · [第 44 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 45 条 · 条件许可行为](条文补录901.lean#L12) · [第 46 条 · 条件义务](条文补录401.lean#L54) · [第 47 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 48 条 · 并列行为核对](条文补录2301.lean#L12) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 50 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 51 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 52 条 · 条件授权分支核对](条文补录3701.lean#L26) · [第 53 条 · 派员职责核对](条文补录2801.lean#L26) · [第 54 条 · 条件许可行为](条文补录901.lean#L25) · [第 55 条 · 数量下限](条文补录101.lean#L27) · [第 56 条 · 条件义务](条文补录401.lean#L67) · [第 57 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 58 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 59 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 60 条 · 条件义务](条文补录401.lean#L80) · [第 61 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 62 条 · 可选决策程序](条文补录3101.lean#L82) · [第 63 条 · 可选办理方式](条文补录3101.lean#L96) · [第 64 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 65 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 66 条 · 过半数](条文补录101.lean#L39) · [67](绥化市人民代表大会及其常务委员会立法条例.lean#L11) · [第 68 条 · 阶段义务](条文补录501.lean#L15) · [第 69 条 · 阶段义务](条文补录501.lean#L28) · [第 70 条 · 及时办理](条文补录1201.lean#L26) · [第 71 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 72 条 · 期限余量](数值规则.lean#L24) · [73](绥化市人民代表大会及其常务委员会立法条例.lean#L75) · [第 74 条 · 分项义务](条文补录301.lean#L88) · [第 75 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [76](绥化市人民代表大会及其常务委员会立法条例.lean#L27) · [第 77 条 · 明列经办方与办理记录](条文补录14201.lean#L12) · [第 78 条 · 任一情形](条文补录001.lean#L100) · [第 79 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 80 条 · 制定编制主体](条文补录2201.lean#L12) · [第 81 条 · 过半数](条文补录101.lean#L52) · [第 82 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 83 条 · 条件义务](条文补录401.lean#L93) · [第 84 条 · 条件义务](条文补录401.lean#L106) · [第 85 条 · 报告报送要求](条文补录2401.lean#L11) · [第 86 条 · 义务](行为规范001.lean#L43) · [第 87 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 88 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 89 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 90 条 · 办理管理主体](条文补录2201.lean#L25) · [第 91 条 · 义务](行为规范001.lean#L47) · [第 92 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 93 条 · 何时开始施行](条文补录14202.lean#L14) |
| [绥化市保护松花江新发饮用水水源规定](原文/绥化市保护松花江新发饮用水水源规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 义务](行为规范001.lean#L54) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 5 条 · 义务](行为规范001.lean#L58) · [第 6 条 · 义务](行为规范001.lean#L62) · [第 7 条 · 并列行为核对](条文补录2301.lean#L26) · [第 8 条 · 规定要求核对](条文补录1401.lean#L13) · [第 9 条 · 义务](行为规范001.lean#L66) · [第 10 条 · 禁止行为](条文补录001.lean#L115) · [第 11 条 · 禁止行为](条文补录001.lean#L130) · [第 12 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 13 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 14 条 · 组织开展活动](条文补录1701.lean#L38) · [第 15 条 · 义务](行为规范001.lean#L70) · [第 16 条 · 义务](行为规范001.lean#L74) · [17](绥化市保护松花江新发饮用水水源规定.lean#L11) · [第 18 条 · 罚款区间](条文补录001.lean#L147) · [第 19 条 · 罚款区间](条文补录001.lean#L165) · [第 20 条 · 罚款区间](数值规则.lean#L38) · [第 21 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 22 条 · 何时开始施行](条文补录001.lean#L180) |
| [绥化市城市公园条例](原文/绥化市城市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163) | 38 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 5 条 · 并列义务](条文补录401.lean#L158) · [第 6 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L120) · [第 8 条 · 条件义务](条文补录401.lean#L171) · [第 9 条 · 规定要求核对](条文补录1401.lean#L52) · [第 10 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 13 条 · 分项义务](条文补录301.lean#L123) · [第 14 条 · 条件义务](条文补录401.lean#L184) · [第 15 条 · 义务](行为规范001.lean#L124) · [第 16 条 · 条件义务](条文补录401.lean#L197) · [第 17 条 · 义务](行为规范001.lean#L128) · [第 18 条 · 义务](行为规范001.lean#L132) · [第 19 条 · 义务](行为规范001.lean#L136) · [第 20 条 · 义务](行为规范001.lean#L140) · [21](绥化市城市公园条例.lean#L11) · [第 22 条 · 免费办理](条文补录1201.lean#L39) · [第 23 条 · 清单义务适用](条文补录2001.lean#L13) · [24](绥化市城市公园条例.lean#L27) · [第 25 条 · 同案履行及禁止核对](条文补录6001.lean#L70) · [第 26 条 · 分项禁止](条文补录301.lean#L144) · [第 27 条 · 义务](行为规范001.lean#L144) · [第 28 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 29 条 · 义务](行为规范001.lean#L148) · [第 30 条 · 义务](行为规范001.lean#L152) · [第 31 条 · 条件义务](条文补录401.lean#L210) · [第 32 条 · 阶段义务](条文补录501.lean#L41) · [第 33 条 · 条件义务](条文补录401.lean#L223) · [第 34 条 · 条件义务](条文补录401.lean#L236) · [第 35 条 · 罚款区间](条文补录001.lean#L226) · [第 36 条 · 罚款区间](数值规则.lean#L65) · [第 37 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 38 条 · 何时开始施行](条文补录001.lean#L239) |
| [绥化市城市市容和环境卫生管理条例](原文/绥化市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域和事项](条文补录301.lean#L171) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L159) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L163) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 决定审批主体](条文补录2201.lean#L38) · [第 9 条 · 分项义务](条文补录301.lean#L187) · [第 10 条 · 义务](行为规范001.lean#L167) · [第 11 条 · 义务](行为规范001.lean#L171) · [第 12 条 · 必经手续要求](条文补录3501.lean#L13) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 14 条 · 可选办理方式](条文补录3101.lean#L110) · [第 15 条 · 普遍禁止](条文补录701.lean#L14) · [第 16 条 · 并列义务](条文补录401.lean#L249) · [第 17 条 · 前件合读与选择办理](条文补录15301.lean#L47) · [第 18 条 · 义务与禁止](条文补录601.lean#L53) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L68) · [第 20 条 · 任一情形](条文补录001.lean#L252) · [第 21 条 · 分项义务](条文补录301.lean#L208) · [第 22 条 · 日数余量](条文补录001.lean#L271) · [第 23 条 · 义务](行为规范001.lean#L175) · [第 24 条 · 并列行为核对](条文补录2301.lean#L40) · [第 25 条 · 分项禁止](条文补录301.lean#L227) · [第 26 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 28 条 · 义务](行为规范001.lean#L179) · [第 29 条 · 标准规范核对](条文补录1401.lean#L65) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L183) · [33](绥化市城市市容和环境卫生管理条例.lean#L11) · [第 34 条 · 同案履行及禁止核对](条文补录6001.lean#L85) · [第 35 条 · 及时办理](条文补录1201.lean#L52) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 37 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 38 条 · 禁止行为](条文补录001.lean#L286) · [第 39 条 · 义务](行为规范001.lean#L187) · [40](绥化市城市市容和环境卫生管理条例.lean#L26) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 43 条 · 责任转致核对](条文补录3301.lean#L68) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 45 条 · 罚款区间](条文补录001.lean#L306) · [第 46 条 · 罚款区间](条文补录001.lean#L319) · [第 47 条 · 罚款区间](条文补录001.lean#L341) · [第 48 条 · 罚款区间](条文补录001.lean#L356) · [第 49 条 · 罚款区间](条文补录001.lean#L372) · [第 50 条 · 任一情形](条文补录001.lean#L391) · [第 51 条 · 任一情形](条文补录001.lean#L408) · [第 52 条 · 罚款区间](数值规则.lean#L78) · [第 53 条 · 罚款区间](条文补录001.lean#L425) · [第 54 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 55 条 · 何时开始施行](条文补录001.lean#L442) |
| [绥化市安肇新河流域水污染防治条例](原文/绥化市安肇新河流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8734ed58459e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L38) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 7 条 · 阶段义务](条文补录501.lean#L54) · [第 8 条 · 义务](行为规范001.lean#L194) · [第 9 条 · 书面方式](条文补录1201.lean#L65) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 11 条 · 义务](行为规范001.lean#L198) · [第 12 条 · 义务](行为规范001.lean#L202) · [第 13 条 · 及时办理](条文补录1201.lean#L78) · [第 14 条 · 阶段义务](条文补录501.lean#L67) · [第 15 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L206) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L210) · [第 20 条 · 组织活动](条文补录1701.lean#L90) · [第 21 条 · 义务](行为规范001.lean#L214) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 23 条 · 周期办理](条文补录1201.lean#L91) · [第 24 条 · 义务](行为规范001.lean#L218) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L96) · [第 26 条 · 义务](行为规范001.lean#L222) · [第 27 条 · 义务](行为规范001.lean#L226) · [第 28 条 · 义务](行为规范001.lean#L230) · [第 29 条 · 义务](行为规范001.lean#L234) · [第 30 条 · 义务](行为规范001.lean#L238) · [第 31 条 · 义务](行为规范001.lean#L242) · [第 32 条 · 义务](行为规范001.lean#L246) · [第 33 条 · 条件义务](条文补录401.lean#L262) · [第 34 条 · 可选申请及提议](条文补录3101.lean#L124) · [35](绥化市安肇新河流域水污染防治条例.lean#L11) · [36](绥化市安肇新河流域水污染防治条例.lean#L29) · [第 37 条 · 已有规定转致核对](条文补录3301.lean#L82) · [38](施行日期.lean#L1) |
| [绥化市机动车停车管理条例](原文/绥化市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3) | 44 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 并列三项任务](条文补录1101.lean#L26) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 6 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 7 条 · 依法许可事项核对](条文补录5501.lean#L12) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 9 条 · 义务](行为规范001.lean#L264) · [第 10 条 · 义务](行为规范001.lean#L268) · [第 11 条 · 明确事项核对](条文补录3001.lean#L25) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 13 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L100) · [16](绥化市机动车停车管理条例.lean#L12) · [第 17 条 · 义务](行为规范001.lean#L272) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 19 条 · 义务](行为规范001.lean#L276) · [第 20 条 · 分句条件义务](条文补录601.lean#L131) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 22 条 · 前件和对应事项之同时办理](条文补录19501.lean#L8) · [第 23 条 · 义务](行为规范001.lean#L280) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 25 条 · 条件义务](条文补录401.lean#L275) · [第 26 条 · 义务](行为规范001.lean#L284) · [第 27 条 · 并列行为核对](条文补录2301.lean#L54) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 29 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 30 条 · 条件义务](条文补录401.lean#L288) · [31](绥化市机动车停车管理条例.lean#L42) · [32](绥化市机动车停车管理条例.lean#L66) · [第 33 条 · 分项义务](条文补录301.lean#L264) · [第 34 条 · 条件许可行为](条文补录901.lean#L38) · [第 35 条 · 条件义务](条文补录401.lean#L301) · [第 36 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 37 条 · 按项核对明列禁止](条文补录9301.lean#L12) · [第 38 条 · 已有规定转致核对](条文补录3301.lean#L110) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 40 条 · 责令事项核对](条文补录2601.lean#L12) · [第 41 条 · 罚款区间](条文补录001.lean#L500) · [第 42 条 · 任一情形](条文补录001.lean#L514) · [第 43 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 44 条 · 何时开始施行](条文补录001.lean#L534) |
| [绥化市规模以下畜禽养殖污染防治条例](原文/绥化市规模以下畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019467bb0e5e6014) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L91) · [第 4 条 · 并列四项任务](条文补录1101.lean#L39) · [5](绥化市规模以下畜禽养殖污染防治条例.lean#L11) · [第 6 条 · 条件义务](条文补录401.lean#L314) · [第 7 条 · 政策表述与资格](条文补录1901.lean#L69) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 10 条 · 层级履行核对](条文补录4701.lean#L43) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 12 条 · 鼓励事项](条文补录1501.lean#L12) · [第 13 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 14 条 · 条件义务](条文补录401.lean#L327) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L64) · [第 16 条 · 禁止行为](条文补录001.lean#L547) · [第 17 条 · 指定办理主体与事项](条文补录19601.lean#L7) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L77) · [19](绥化市规模以下畜禽养殖污染防治条例.lean#L105) · [第 20 条 · 罚款区间](数值规则.lean#L107) · [21](绥化市规模以下畜禽养殖污染防治条例.lean#L43) · [22](绥化市规模以下畜禽养殖污染防治条例.lean#L69) · [第 23 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 24 条 · 何时开始施行](条文补录001.lean#L564) |
| [绥化市餐厨废弃物管理条例](原文/绥化市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 决定审批主体](条文补录2201.lean#L64) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录14203.lean#L12) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 5 条 · 义务](行为规范001.lean#L291) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 义务](行为规范001.lean#L295) · [第 8 条 · 义务](行为规范001.lean#L299) · [第 9 条 · 并列三项任务](条文补录1101.lean#L52) · [第 10 条 · 各级职责](条文补录701.lean#L27) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 12 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L52) · [第 14 条 · 日数余量](条文补录001.lean#L577) · [第 15 条 · 县级以上职责](条文补录701.lean#L40) · [第 16 条 · 阶段义务](条文补录501.lean#L93) · [第 17 条 · 数量下限](条文补录101.lean#L79) · [第 18 条 · 阶段义务](条文补录501.lean#L106) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 20 条 · 分项义务](条文补录301.lean#L285) · [第 21 条 · 分项义务](条文补录301.lean#L303) · [22](绥化市餐厨废弃物管理条例.lean#L11) · [第 23 条 · 逐项禁令核对](条文补录4301.lean#L28) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 25 条 · 义务](行为规范001.lean#L303) · [第 26 条 · 罚款区间](条文补录001.lean#L591) · [第 27 条 · 罚款区间](条文补录001.lean#L606) · [第 28 条 · 责令事项核对](条文补录2601.lean#L26) · [第 29 条 · 罚款区间](条文补录001.lean#L621) · [第 30 条 · 罚款区间](数值规则.lean#L121) · [第 31 条 · 罚款区间](条文补录001.lean#L637) · [第 32 条 · 列举情形之一](条文补录301.lean#L323) · [第 33 条 · 何时开始施行](条文补录001.lean#L651) |
| [绥化市城市供水用水管理条例](原文/绥化市城市供水用水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 义务限定核对·依据或标准](条文补录10001.lean#L33) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 7 条 · 组织活动](条文补录1701.lean#L51) · [第 8 条 · 加强工作](条文补录1701.lean#L64) · [第 9 条 · 组织活动](条文补录1701.lean#L77) · [第 10 条 · 并列义务](条文补录401.lean#L119) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 征求职责核对](条文补录2801.lean#L39) · [第 13 条 · 条件义务](条文补录401.lean#L132) · [第 14 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 15 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L193) · [第 17 条 · 义务](行为规范001.lean#L81) · [第 18 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 19 条 · 义务](行为规范001.lean#L85) · [第 20 条 · 义务](行为规范001.lean#L89) · [第 21 条 · 义务](行为规范001.lean#L93) · [第 22 条 · 义务](行为规范001.lean#L97) · [第 23 条 · 义务](行为规范001.lean#L101) · [第 24 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 25 条 · 义务](行为规范001.lean#L105) · [第 26 条 · 并列原则核对](条文补录1401.lean#L26) · [第 27 条 · 期限余量](数值规则.lean#L51) · [第 28 条 · 标准规范核对](条文补录1401.lean#L39) · [第 29 条 · 条件义务](条文补录401.lean#L145) · [第 30 条 · 层级履行核对](条文补录4701.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L109) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 33 条 · 义务](行为规范001.lean#L113) · [第 34 条 · 逐项权利核对](条文补录4301.lean#L12) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 36 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 37 条 · 数量下限](条文补录101.lean#L67) · [第 38 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 39 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 40 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 41 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 42 条 · 何时开始施行](条文补录001.lean#L213) |
| [绥化市小型农田水利设施建设与管护条例](原文/绥化市小型农田水利设施建设与管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be9d148ef4e6f) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L247) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 分句条件义务](条文补录601.lean#L105) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 制定编制主体](条文补录2201.lean#L51) · [第 10 条 · 分句条件义务](条文补录601.lean#L118) · [第 11 条 · 可选办理方式](条文补录3101.lean#L138) · [第 12 条 · 义务](行为规范001.lean#L253) · [第 13 条 · 建立与健全事项](条文补录1601.lean#L64) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 16 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 17 条 · 期限余量](数值规则.lean#L92) · [第 18 条 · 会同职责核对](条文补录2801.lean#L78) · [第 19 条 · 日数余量](条文补录001.lean#L455) · [第 20 条 · 义务](行为规范001.lean#L257) · [第 21 条 · 禁止行为](条文补录001.lean#L469) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 23 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 24 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 25 条 · 何时开始施行](条文补录001.lean#L487) |

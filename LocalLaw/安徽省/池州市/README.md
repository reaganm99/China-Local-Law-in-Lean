# 池州市地方性法规

[返回安徽省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **18 件**。其中 18 件合计 **619 条**，0 件条数待核。已开始 18 件，含 548 条规则和 17 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [池州市住宅小区物业管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff)

索引公布日 2023-04-12，施行日 2023-06-01。

> 第二十条　业主大会、业主委员会作出的决定违反法律、法规的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者予以撤销，并通告全体业主。
> 业主大会、业主委员会不依法履行职责或者作出的决定侵害业主合法权益的，县区住房和城乡建设主管部门或者街道办事处、乡镇人民政府应当责令限期改正，受侵害的业主也可以依法请求人民法院撤销决定。

[第 20 条 · 违法决定的行政纠正 · 查看 Lean 形式化](池州市住宅小区物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法决定的行政纠正。业主大会或业主委员会决定违反法律法规时，主管机关应责令限期改正或者撤销，并通告全体业主。 -/
def unlawfulDecisionResponse
    (ownersBody violatesLaw correctionOrder revocation noticeAll : Bool) : Prop :=
  (ownersBody = true ∧ violatesLaw = true) →
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true

theorem unlawfulDecisionRequiresActionAndNotice
    {correctionOrder revocation noticeAll : Bool}
    (response : unlawfulDecisionResponse true true correctionOrder revocation noticeAll) :
    (correctionOrder = true ∨ revocation = true) ∧ noticeAll = true :=
  response ⟨rfl, rfl⟩

example : unlawfulDecisionResponse true true false true true := by
  unfold unlawfulDecisionResponse
  decide
example : ¬ unlawfulDecisionResponse true true true false false := by
  unfold unlawfulDecisionResponse
  decide
```

</details>

> 第四十条　物业管理区域内共有部分的水、电费用需要分摊的，物业服务企业应当按照收费周期及时向业主公开用量、单价、金额等情况，由业主按照约定方式分摊；没有约定或者约定不明确的，按照业主专有部分面积所占比例分摊。

[第 40 条 · 共有水电费用分摊方式 · 查看 Lean 形式化](池州市住宅小区物业管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 共有水电费用分摊方式。共有水电费用需分摊时按明确约定分摊，未约定或约定不明则按专有部分面积占比。 -/
inductive UtilityAllocation where
  | agreedMethod
  | exclusiveAreaShare
  deriving DecidableEq

def sharedUtilityAllocation (needsAllocation hasAgreement clearAgreement : Bool) :
    Option UtilityAllocation :=
  if needsAllocation then
    some (if hasAgreement && clearAgreement then .agreedMethod else .exclusiveAreaShare)
  else none

theorem unclearOrMissingAgreementUsesAreaShare
    (hasAgreement clearAgreement : Bool)
    (fallback : hasAgreement = false ∨ clearAgreement = false) :
    sharedUtilityAllocation true hasAgreement clearAgreement = some .exclusiveAreaShare := by
  cases fallback with
  | inl missing => simp [sharedUtilityAllocation, missing]
  | inr unclear => simp [sharedUtilityAllocation, unclear]

example : sharedUtilityAllocation true false true = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true false = some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation true true true ≠ some .exclusiveAreaShare := by decide
example : sharedUtilityAllocation false false false = none := by decide
```

</details>

### [池州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1)

索引公布日 2022-10-14，施行日 2022-10-14。

> 第三十一条　从事犬只养殖、销售、美容等经营活动的，应当符合有关法律、法规规定的条件，依法办理市场主体登记以及犬只防疫、检疫等手续，如实记录犬只的品种、数量和流向。
> 从事犬只经营活动，应当远离学校、居民小区等人群密集区域，不得干扰他人正常生活，不得影响公共秩序、市容环境卫生。

[第 31 条 · 犬只经营的公共秩序与环境卫生义务 · 查看 Lean 形式化](池州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 犬只经营的公共秩序与环境卫生义务。针对第二款，犬只经营须远离学校、居民小区等人群密集区域，且不得干扰正常生活或影响公共秩序、市容环境卫生。 -/
def dogBusinessPublicDuties
    (awayFromCrowds disruptsLife affectsOrder affectsSanitation : Bool) : Prop :=
  awayFromCrowds = true ∧ disruptsLife = false ∧
    affectsOrder = false ∧ affectsSanitation = false

theorem distanceDoesNotExcuseDisruption (affectsOrder affectsSanitation : Bool) :
    ¬ dogBusinessPublicDuties true true affectsOrder affectsSanitation := by
  intro duties
  have noDisruption : true = false := duties.2.1
  cases noDisruption

example : dogBusinessPublicDuties true false false false := by
  unfold dogBusinessPublicDuties
  decide
example : ¬ dogBusinessPublicDuties true false false true := by
  unfold dogBusinessPublicDuties
  decide
```

</details>

> 第三十六条　违反本条例第二十条第一项、第二项规定，在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的,由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
> 违反本条例第二十条第三项规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。

[第 36 条 · 违法养犬警告及罚款 · 查看 Lean 形式化](池州市养犬管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法养犬警告及罚款。在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的，由公安部门处警告，警告后不改正才触发罚款。放任犬只恐吓他人独立触发罚款。两种罚款的额度均为二百元以上五百元以下。 -/
def dogKeepingWarningTrigger (keptInSharedArea disruptsLife : Bool) : Bool :=
  keptInSharedArea || disruptsLife

def dogKeepingFineTrigger
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool) : Bool :=
  allowedIntimidation ||
    (dogKeepingWarningTrigger keptInSharedArea disruptsLife && warned && !corrected)

def dogKeepingFineWithinRange (fineTriggered : Bool) (yuan : Nat) : Prop :=
  fineTriggered = true ∧ 200 ≤ yuan ∧ yuan ≤ 500

theorem triggeredFineIncludesBothEndpoints
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool)
    (triggered :
      dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation = true) :
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 200 ∧
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 500 :=
  ⟨⟨triggered, by decide, by decide⟩, ⟨triggered, by decide, by decide⟩⟩

example : dogKeepingFineWithinRange (dogKeepingFineTrigger true false true false false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger true false true true false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 500 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 501 := by
  unfold dogKeepingFineWithinRange
  decide
```

</details>

### [池州市古建筑保护条例](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459)

国家库镜像公布日 2021-10-20，施行日 2022-01-01。

> 第二十四条　古建筑应当原址保护。禁止任何单位或者个人擅自迁移、拆除古建筑。
> 古建筑确需迁移保护或者拆除的，由所有权人提出申请，文化旅游主管部门提出迁移或者拆除方案，经县、区人民政府审核后，报市人民政府批准。
> 经批准实施迁移保护的古建筑，实施单位应当做好测绘、文字、影像等建档工作。

[第 24 条 · 第三款 · 查看 Lean 形式化](池州市古建筑保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 两个事实分别表示迁移保护经批准和迁移保护已实施。
def recordsRequired (approved relocatedForProtection : Bool) : Prop :=
  approved = true ∧ relocatedForProtection = true

def listedRecordsComplete (survey written images : Bool) : Prop :=
  survey = true ∧ written = true ∧ images = true

theorem approvedRelocationRequiresRecords {survey written images : Bool} :
    (recordsRequired true true → listedRecordsComplete survey written images) ↔
      (survey = true ∧ written = true ∧ images = true) := by
  simp [recordsRequired, listedRecordsComplete]

example : recordsRequired true true := by unfold recordsRequired; decide
example : ¬ recordsRequired true false := by unfold recordsRequired; decide
example : listedRecordsComplete true true true := by unfold listedRecordsComplete; decide
example : ¬ listedRecordsComplete true true false := by unfold listedRecordsComplete; decide
```

</details>

### [池州市城市管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第八条　江南产业集中区、相关开发区和风景区管委会依法履行本辖区内城市管理职责，接受城市管理行政主管部门和相关行政管理部门委托依法行使相关职权。

[第 8 条 · 管委会受委托行使职权 · 查看 Lean 形式化](池州市城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管委会受委托行使职权。适格管委会接受城市管理行政主管部门或相关行政管理部门的有效委托，依法在委托范围内行使相关职权 -/
def mayExerciseDelegatedPower
    (eligibleCommittee validDelegation withinScope : Bool) : Bool :=
  eligibleCommittee && validDelegation && withinScope

theorem delegatedPowerRequiresScope (eligibleCommittee validDelegation : Bool) :
    mayExerciseDelegatedPower eligibleCommittee validDelegation false = false := by
  simp [mayExerciseDelegatedPower]

example : mayExerciseDelegatedPower true true true = true := by decide
example : mayExerciseDelegatedPower true false true = false := by decide
```

</details>

> 第五十一条　城市管理行政主管部门和相关行政管理部门依法实施查封、扣押后，对于经调查核实没有违法行为或者不再需要查封、扣押的，应当解除查封、扣押并立即退还财物。

[第 51 条 · 解除查封扣押和立即退还 · 查看 Lean 形式化](池州市城市管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 解除查封扣押和立即退还。主管部门依法实施措施后，核实无违法行为或措施不再必要，均应解除措施并立即退还财物 -/
def mustLiftAndReturnImmediately
    (lawfullyImposed verifiedNoViolation noLongerNeeded : Bool) : Bool :=
  lawfullyImposed && (verifiedNoViolation || noLongerNeeded)

theorem liftAndReturnWhenNoLongerNeeded (lawfullyImposed verifiedNoViolation : Bool)
    (imposed : lawfullyImposed = true) :
    mustLiftAndReturnImmediately lawfullyImposed verifiedNoViolation true = true := by
  simp [mustLiftAndReturnImmediately, imposed]

example : mustLiftAndReturnImmediately true true false = true := by decide
example : mustLiftAndReturnImmediately true false false = false := by decide
```

</details>

### [池州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a)

索引公布日 2020-08-11，施行日 2020-09-01。

> 第四条　市和县、区精神文明建设指导委员会统筹本行政区域内文明行为促进工作。
> 市和县、区精神文明建设指导委员会办事机构具体负责本区域内文明行为促进工作的指导协调、督促检查和测评评估。

[第 4 条 · 第二款办事机构职责 · 查看 Lean 形式化](池州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款办事机构职责。同一行政区域内，市、县、区精神文明建设指导委员会办事机构负责指导协调、督促检查及测评评估 -/
inductive CivilityDuty where
  | guidance | inspection | evaluation | directManagement
  deriving DecidableEq

def civilityOfficeResponsible (localOffice withinJurisdiction : Bool)
    (duty : CivilityDuty) : Prop :=
  localOffice = true ∧ withinJurisdiction = true ∧
    (duty = .guidance ∨ duty = .inspection ∨ duty = .evaluation)

theorem localCivilityOfficeDuties (localOffice withinJurisdiction : Bool)
    (office : localOffice = true) (within : withinJurisdiction = true) :
    civilityOfficeResponsible localOffice withinJurisdiction .guidance ∧
    civilityOfficeResponsible localOffice withinJurisdiction .inspection ∧
    civilityOfficeResponsible localOffice withinJurisdiction .evaluation := by
  simp [civilityOfficeResponsible, office, within]

example : civilityOfficeResponsible true true .evaluation := by
  simp [civilityOfficeResponsible]

example : ¬ civilityOfficeResponsible true false .evaluation := by
  simp [civilityOfficeResponsible]
```

</details>

> 第十四条　尊重和关爱见义勇为人员，保护见义勇为人员合法权益，并依法为其提供法律援助。
> 尊重造血干细胞、遗体、人体器官捐献者的捐献意愿，依法保护其人格权。
> 无偿献血者本人及其配偶、直系亲属可以在血液临床使用方面依法获得优惠待遇。
> 对慈善公益活动中表现突出的单位和人员按照规定给予表彰。捐赠财产用于慈善活动的，依法享受税收优惠。

[第 14 条 · 第四款慈善公益表彰 · 查看 Lean 形式化](池州市文明行为促进条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四款慈善公益表彰。单位和个人在慈善公益活动中表现突出并符合适用规定的，应当获得表彰 -/
def charityRecognitionDue (outstandingCharitableActivity meetsCriteria : Bool) : Bool :=
  outstandingCharitableActivity && meetsCriteria

theorem charityRecognitionRequiresApplicableCriteria (outstanding meetsCriteria : Bool)
    (recognized : charityRecognitionDue outstanding meetsCriteria = true) :
    meetsCriteria = true := by
  cases outstanding <;> cases meetsCriteria <;> simp_all [charityRecognitionDue]

example : charityRecognitionDue true true = true := by decide
example : charityRecognitionDue true false = false := by decide
```

</details>

### [池州市河道采砂管理条例](https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b)

索引公布日 2024-08-12，施行日 2024-09-01。

> 第十三条　下列时段为禁采期：
> （一）汛期；
> （二）河道达到或者超过警戒水位、汛限水位时；
> （三）法律、法规规定的其他时段。

[第 13 条 · 禁采期 · 查看 Lean 形式化](池州市河道采砂管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁采期。汛期、河道达到或超过警戒水位或汛限水位的时段，以及法规另定时段，均属于禁采期 -/
def prohibitedMiningPeriod (floodSeason otherStatutoryPeriod : Prop)
    (level warningLevel floodLimit : Int) : Prop :=
  floodSeason ∨ warningLevel ≤ level ∨ floodLimit ≤ level ∨ otherStatutoryPeriod

theorem thresholdSufficesForProhibitedPeriod (level warningLevel floodLimit : Int)
    (reached : warningLevel ≤ level ∨ floodLimit ≤ level) :
    prohibitedMiningPeriod False False level warningLevel floodLimit := by
  rcases reached with warning | limit
  · exact Or.inr (Or.inl warning)
  · exact Or.inr (Or.inr (Or.inl limit))

example : prohibitedMiningPeriod False False 10 10 12 := by
  unfold prohibitedMiningPeriod
  decide

example : ¬ prohibitedMiningPeriod False False 9 10 12 := by
  unfold prohibitedMiningPeriod
  decide
```

</details>

> 第三十八条　从事违法采砂、运砂活动的单位或者个人拒不接受处理或者逃离现场的，有关部门有权将采砂船舶、设备、工具或者违法运砂工具拖至指定地点停放，并依法处理，因此发生的费用由责任者承担。

[第 38 条 · 拒不接受处理或逃离时的拖移权限 · 查看 Lean 形式化](池州市河道采砂管理条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒不接受处理或逃离时的拖移权限。行为人从事违法采砂或运砂且拒不接受处理或逃离现场时，有关部门可依法拖移条文列举的物品 -/
def mayTowListedEquipment (illegalMining illegalTransport refusedHandling fled : Bool) :
    Bool :=
  (illegalMining || illegalTransport) && (refusedHandling || fled)

theorem illegalTransportAndDepartureAllowTow (illegalMining refusedHandling : Bool) :
    mayTowListedEquipment illegalMining true refusedHandling true = true := by
  simp [mayTowListedEquipment]

example : mayTowListedEquipment true false true false = true := by decide
example : mayTowListedEquipment false true false false = false := by decide
```

</details>

### [池州市居家养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024)

索引公布日 2026-04-10。

> 第三十九条　本条例自2026年6月1日起施行。

[第 39 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260601 day

theorem boundary : ¬ started 20260531 ∧ started 20260601 := by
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
| [池州市住宅小区物业管理条例](原文/池州市住宅小区物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 依指定依据办理](条文补录1201.lean#L39) · [第 5 条 · 分项义务](条文补录301.lean#L46) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 分项义务](条文补录301.lean#L72) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L43) · [第 10 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 11 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 12 条 · 期限余量](数值规则.lean#L38) · [第 13 条 · 日数余量](条文补录001.lean#L54) · [第 14 条 · 日数余量](条文补录001.lean#L69) · [第 15 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 16 条 · 分项义务](条文补录301.lean#L95) · [第 17 条 · 禁止行为](条文补录001.lean#L84) · [第 18 条 · 鼓励事项](条文补录1501.lean#L26) · [第 19 条 · 义务限定核对·接收方](条文补录10001.lean#L12) · [20](池州市住宅小区物业管理条例.lean#L11) · [第 21 条 · 数量上限](条文补录101.lean#L67) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 24 条 · 数量上限](条文补录101.lean#L80) · [第 25 条 · 日数余量](条文补录001.lean#L106) · [第 26 条 · 两项义务分句核对](条文补录4901.lean#L29) · [第 27 条 · 组织实施主体](条文补录2201.lean#L51) · [第 28 条 · 义务](行为规范001.lean#L47) · [第 29 条 · 并列义务](条文补录401.lean#L41) · [第 30 条 · 阶段义务](条文补录501.lean#L15) · [第 31 条 · 书面方式](条文补录1201.lean#L52) · [第 32 条 · 义务](行为规范001.lean#L51) · [第 33 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 34 条 · 清单义务适用](条文补录2001.lean#L13) · [第 35 条 · 分项禁止](条文补录301.lean#L120) · [第 36 条 · 主体许可行为](条文补录901.lean#L12) · [第 38 条 · 阶段义务](条文补录501.lean#L28) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L27) · [40](池州市住宅小区物业管理条例.lean#L35) · [第 41 条 · 义务](行为规范001.lean#L55) · [第 42 条 · 义务](行为规范001.lean#L59) · [第 43 条 · 数量上限](条文补录101.lean#L92) · [第 44 条 · 分句条件义务](条文补录601.lean#L40) · [第 45 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L12) · [第 46 条 · 分项禁止](条文补录301.lean#L145) · [第 47 条 · 分句条件义务](条文补录601.lean#L53) · [第 48 条 · 履行方式限定核对](条文补录15001.lean#L10) · [第 49 条 · 可选行为及其限定核对](条文补录14802.lean#L12) · [第 50 条 · 义务](行为规范001.lean#L63) · [第 51 条 · 限定方式与禁止行为](条文补录13801.lean#L11) · [第 52 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 53 条 · 罚款区间](条文补录001.lean#L120) · [第 54 条 · 罚款区间](条文补录001.lean#L137) · [第 55 条 · 履职行为处分核对](条文补录3401.lean#L26) · [第 56 条 · 法律法规转致](条文补录1001.lean#L26) · [第 57 条 · 施行日](条文补录14202.lean#L14) |
| [池州市养犬管理条例](原文/池州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1) | 45 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 3 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 4 条 · 原则的逐项及关联记录](条文补录11101.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 主体权利行使](条文补录901.lean#L25) · [第 10 条 · 两处明示条件及对应事项核对](条文补录14201.lean#L30) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 12 条 · 日数余量](条文补录001.lean#L214) · [第 13 条 · 全部条件](条文补录001.lean#L230) · [第 14 条 · 全部条件](条文补录001.lean#L247) · [第 15 条 · 日数余量](条文补录001.lean#L265) · [第 16 条 · 任一情形](条文补录001.lean#L278) · [第 17 条 · 任一情形](条文补录001.lean#L295) · [第 19 条 · 义务](行为规范001.lean#L85) · [第 20 条 · 禁止行为](条文补录001.lean#L311) · [第 21 条 · 条件义务](条文补录401.lean#L67) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 23 条 · 分项义务](条文补录301.lean#L224) · [第 24 条 · 条件义务](条文补录401.lean#L80) · [第 25 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 27 条 · 层级履行核对](条文补录4701.lean#L13) · [第 28 条 · 期限余量](数值规则.lean#L65) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [31](池州市养犬管理条例.lean#L11) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 33 条 · 罚款区间](条文补录001.lean#L332) · [第 34 条 · 罚款区间](条文补录001.lean#L345) · [第 35 条 · 罚款区间](条文补录001.lean#L358) · [36](池州市养犬管理条例.lean#L35) · [第 37 条 · 罚款区间](条文补录001.lean#L372) · [第 38 条 · 罚款区间](条文补录001.lean#L385) · [第 39 条 · 罚款区间](条文补录001.lean#L399) · [第 40 条 · 倍数罚款](条文补录101.lean#L130) · [第 41 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 42 条 · 任一情形](条文补录001.lean#L412) · [第 43 条 · 法律法规转致](条文补录1001.lean#L52) · [第 44 条 · 日数余量](条文补录001.lean#L429) · [第 45 条 · 施行日](条文补录14202.lean#L28) |
| [池州市古建筑保护条例](原文/池州市古建筑保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 3 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L66) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 办理程度核对](条文补录2501.lean#L52) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 12 条 · 周期办理](条文补录1201.lean#L78) · [第 13 条 · 完整前件与指定办理分支](条文补录13201.lean#L11) · [第 14 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 15 条 · 择一事由和适用性核对](条文补录7901.lean#L28) · [第 16 条 · 工作日数余量](条文补录001.lean#L548) · [第 17 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 18 条 · 编制文件](条文补录1601.lean#L51) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L246) · [第 21 条 · 制定文件](条文补录1601.lean#L64) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 23 条 · 立即办理](条文补录1201.lean#L91) · [24](池州市古建筑保护条例.lean#L11) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 义务](行为规范001.lean#L134) · [第 27 条 · 义务](行为规范001.lean#L138) · [第 28 条 · 禁止行为](条文补录001.lean#L562) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 33 条 · 鼓励事项](条文补录1501.lean#L82) · [第 34 条 · 条件下的两项义务](条文补录601.lean#L131) · [第 35 条 · 罚款区间](条文补录001.lean#L583) · [第 36 条 · 罚款区间](条文补录001.lean#L596) · [第 37 条 · 罚款区间](条文补录001.lean#L610) · [第 38 条 · 处分对象及认定核对](条文补录13701.lean#L11) · [第 39 条 · 法律法规转致](条文补录1001.lean#L91) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 41 条 · 施行日](条文补录14202.lean#L42) |
| [池州市城市管理条例](原文/池州市城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19) | 64 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 并列行为核对](条文补录2301.lean#L12) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [8](池州市城市管理条例.lean#L11) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 12 条 · 义务](行为规范001.lean#L145) · [第 13 条 · 分句条件义务](条文补录601.lean#L144) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 15 条 · 标准规范核对](条文补录1401.lean#L39) · [第 16 条 · 分项义务](条文补录301.lean#L265) · [第 17 条 · 清单义务适用](条文补录2001.lean#L27) · [第 18 条 · 并列义务](条文补录401.lean#L145) · [第 19 条 · 清单义务适用](条文补录2001.lean#L41) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L91) · [第 21 条 · 禁止行为](条文补录001.lean#L623) · [第 22 条 · 清单义务适用](条文补录2001.lean#L55) · [第 23 条 · 清单义务适用](条文补录2001.lean#L69) · [第 24 条 · 清单义务适用](条文补录2001.lean#L83) · [第 25 条 · 清单义务适用](条文补录2001.lean#L97) · [第 26 条 · 禁止行为](条文补录001.lean#L640) · [第 27 条 · 禁止行为](条文补录001.lean#L660) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L46) · [第 29 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 30 条 · 并列义务](条文补录401.lean#L158) · [第 31 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L64) · [第 32 条 · 条件许可行为](条文补录901.lean#L38) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 34 条 · 层级权限核对](条文补录4701.lean#L28) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 36 条 · 禁止行为](条文补录001.lean#L681) · [第 38 条 · 各级职责](条文补录701.lean#L79) · [第 39 条 · 阶段义务](条文补录501.lean#L54) · [第 41 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 43 条 · 加强工作](条文补录1701.lean#L51) · [第 44 条 · 会同办理](条文补录1201.lean#L104) · [第 45 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 46 条 · 及时办理](条文补录1201.lean#L117) · [第 47 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 48 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 49 条 · 清单许可适用](条文补录2001.lean#L111) · [第 50 条 · 条件义务](条文补录401.lean#L171) · [51](池州市城市管理条例.lean#L27) · [第 52 条 · 义务](行为规范001.lean#L149) · [第 53 条 · 条件义务](条文补录401.lean#L184) · [第 54 条 · 并列行为核对](条文补录2301.lean#L26) · [第 55 条 · 义务](行为规范001.lean#L153) · [第 56 条 · 义务](行为规范001.lean#L157) · [第 57 条 · 罚款区间](条文补录001.lean#L702) · [第 58 条 · 罚款区间](条文补录001.lean#L716) · [第 59 条 · 罚款区间](条文补录001.lean#L730) · [第 60 条 · 罚款区间](数值规则.lean#L106) · [第 61 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 62 条 · 法律法规转致](条文补录1001.lean#L104) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L30) · [第 64 条 · 施行日](条文补录14202.lean#L56) |
| [池州市文明行为促进条例](原文/池州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a406d0b1b3a) | 33 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L301) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [4](池州市文明行为促进条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L131) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 7 条 · 办理程度核对](条文补录2501.lean#L91) · [第 8 条 · 义务](行为规范001.lean#L183) · [第 9 条 · 分项义务](条文补录301.lean#L318) · [第 10 条 · 清单禁止适用](条文补录2001.lean#L125) · [第 13 条 · 并列两项任务](条文补录1101.lean#L182) · [14](池州市文明行为促进条例.lean#L39) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 16 条 · 支持事项](条文补录1501.lean#L96) · [第 19 条 · 鼓励事项](条文补录1501.lean#L110) · [第 20 条 · 鼓励事项](条文补录1501.lean#L124) · [第 21 条 · 办理程度核对](条文补录2501.lean#L104) · [第 22 条 · 加强工作](条文补录1701.lean#L64) · [第 23 条 · 组织开展职责核对](条文补录2801.lean#L39) · [第 24 条 · 义务](行为规范001.lean#L187) · [第 25 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 27 条 · 村居委员会职责](条文补录701.lean#L144) · [第 28 条 · 主体权利行使](条文补录901.lean#L51) · [第 29 条 · 罚款区间](数值规则.lean#L119) · [第 31 条 · 履职行为处分核对](条文补录3401.lean#L96) · [第 32 条 · 法律法规转致](条文补录1001.lean#L143) · [第 33 条 · 施行日](条文补录14202.lean#L70) |
| [池州市河道采砂管理条例](原文/池州市河道采砂管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L379) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 6 条 · 职责分工事项](条文补录801.lean#L161) · [第 7 条 · 明示主体的整句选择办理](条文补录14901.lean#L28) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 9 条 · 征求职责核对](条文补录2801.lean#L65) · [第 10 条 · 办理程度核对](条文补录2501.lean#L143) · [第 11 条 · 分项义务](条文补录301.lean#L398) · [13](池州市河道采砂管理条例.lean#L11) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 16 条 · 根据实际情况办理](条文补录1801.lean#L77) · [第 17 条 · 分项义务](条文补录301.lean#L423) · [第 18 条 · 组织实施主体](条文补录2201.lean#L90) · [第 19 条 · 条件义务](条文补录401.lean#L236) · [第 20 条 · 数量上限](条文补录101.lean#L180) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 23 条 · 分项义务](条文补录301.lean#L449) · [第 24 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 25 条 · 条件义务](条文补录401.lean#L249) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 义务与禁止](条文补录601.lean#L170) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 29 条 · 清单许可适用](条文补录2001.lean#L139) · [第 30 条 · 两项禁止](条文补录601.lean#L196) · [第 31 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 32 条 · 明示主体的整句选择办理](条文补录14901.lean#L45) · [第 33 条 · 罚款区间](条文补录001.lean#L783) · [第 34 条 · 罚款区间](条文补录001.lean#L796) · [第 35 条 · 罚款区间](条文补录001.lean#L809) · [第 36 条 · 罚款区间](条文补录001.lean#L824) · [第 37 条 · 罚款区间](数值规则.lean#L159) · [38](池州市河道采砂管理条例.lean#L38) · [第 39 条 · 任一情形](条文补录001.lean#L837) · [第 40 条 · 法律法规转致](条文补录1001.lean#L182) · [第 41 条 · 施行日](条文补录14202.lean#L98) |
| [池州市九华黄精产业发展条例](原文/池州市九华黄精产业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8) | 23 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 义务](行为规范001.lean#L20) · [第 10 条 · 如实提供](条文补录1201.lean#L13) · [第 11 条 · 义务](行为规范001.lean#L24) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L28) · [第 15 条 · 义务](行为规范001.lean#L32) · [第 16 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 义务](行为规范001.lean#L36) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 22 条 · 法律法规转致](条文补录1001.lean#L13) · [第 23 条 · 施行日](条文补录001.lean#L14) |
| [池州市人民代表大会及其常务委员会立法程序规定](原文/池州市人民代表大会及其常务委员会立法程序规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4) | 28 | [第 3 条 · 报告报送要求](条文补录2401.lean#L11) · [第 4 条 · 组织实施主体](条文补录2201.lean#L12) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 6 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 8 条 · 条件义务](条文补录401.lean#L15) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 12 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 13 条 · 过半数](条文补录101.lean#L13) · [第 14 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 15 条 · 条件义务](条文补录401.lean#L28) · [第 16 条 · 过半数](条文补录101.lean#L26) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 19 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 20 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 21 条 · 期限余量](数值规则.lean#L11) · [第 22 条 · 日数余量](条文补录001.lean#L27) · [第 23 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 24 条 · 决定审批主体](条文补录2201.lean#L25) · [第 25 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 26 条 · 过半数](条文补录101.lean#L42) · [第 27 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 施行日](条文补录001.lean#L41) |
| [池州市优化营商环境条例](原文/池州市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 组织开展活动](条文补录1701.lean#L12) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 6 条 · 期限余量](数值规则.lean#L24) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 8 条 · 并列三项任务](条文补录1101.lean#L13) · [第 9 条 · 并列三项任务](条文补录1101.lean#L26) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 11 条 · 办理管理主体](条文补录2201.lean#L38) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 13 条 · 并列三项任务](条文补录1101.lean#L39) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 15 条 · 并列三项任务](条文补录1101.lean#L52) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 20 条 · 组织开展活动](条文补录1701.lean#L25) · [第 21 条 · 数量下限](条文补录101.lean#L55) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 23 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 25 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 26 条 · 协同原则与两端核对](条文补录14801.lean#L11) · [第 27 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 30 条 · 施行日](条文补录14401.lean#L14) |
| [池州市住宅电梯安全管理条例](原文/池州市住宅电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L177) · [第 3 条 · 加强工作](条文补录1701.lean#L38) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 义务](行为规范001.lean#L70) · [第 6 条 · 义务](行为规范001.lean#L74) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L78) · [第 9 条 · 数量下限](条文补录101.lean#L106) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 11 条 · 数量下限](条文补录101.lean#L119) · [第 12 条 · 日数余量](条文补录001.lean#L152) · [第 13 条 · 条件禁止](条文补录401.lean#L54) · [第 14 条 · 分项义务](条文补录301.lean#L194) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 16 条 · 两项禁止](条文补录601.lean#L66) · [第 17 条 · 禁止行为](条文补录001.lean#L166) · [第 18 条 · 工作日数余量](条文补录001.lean#L188) · [第 19 条 · 条件授权分支核对](条文补录3701.lean#L68) · [第 20 条 · 标准规范核对](条文补录1401.lean#L26) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L62) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 23 条 · 限期指令核对](条文补录2601.lean#L12) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 26 条 · 法律法规转致](条文补录1001.lean#L39) · [第 27 条 · 施行日](条文补录001.lean#L201) |
| [池州市农村供水条例](原文/池州市农村供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 直接负责事项](条文补录801.lean#L71) · [第 6 条 · 义务](行为规范001.lean#L92) · [第 7 条 · 行动优先性核对](条文补录2501.lean#L26) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 10 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 11 条 · 分句条件义务](条文补录601.lean#L105) · [第 12 条 · 义务](行为规范001.lean#L96) · [第 13 条 · 分句条件义务](条文补录601.lean#L118) · [第 14 条 · 明确事项核对](条文补录3001.lean#L25) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 提前量](条文补录101.lean#L144) · [第 18 条 · 按时办理](条文补录1201.lean#L65) · [第 19 条 · 义务](行为规范001.lean#L104) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 21 条 · 擅自行为限制](条文补录1301.lean#L65) · [第 22 条 · 罚款区间](数值规则.lean#L80) · [第 23 条 · 罚款区间](条文补录001.lean#L442) · [第 24 条 · 罚款区间](条文补录001.lean#L455) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 26 条 · 法律法规转致](条文补录1001.lean#L65) · [第 27 条 · 分项释义同一对象核对](条文补录9201.lean#L11) · [第 28 条 · 施行日](条文补录001.lean#L469) |
| [池州市农村村民住房建设管理条例](原文/池州市农村村民住房建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807489439e12cf) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 并列两项任务](条文补录1101.lean#L65) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 并列义务](条文补录401.lean#L106) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 9 条 · 义务](行为规范001.lean#L111) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 12 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 14 条 · 任一情形](条文补录001.lean#L482) · [第 15 条 · 前一环节结束后的事项时序](条文补录11201.lean#L30) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 任一情形](条文补录001.lean#L499) · [第 19 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 20 条 · 数量上限](条文补录101.lean#L157) · [第 21 条 · 任一情形](条文补录001.lean#L517) · [第 22 条 · 工作日数余量](条文补录001.lean#L534) · [第 23 条 · 数量上限](条文补录101.lean#L169) · [第 24 条 · 义务](行为规范001.lean#L115) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 26 条 · 条件义务](条文补录401.lean#L132) · [第 27 条 · 期限余量](数值规则.lean#L93) · [第 28 条 · 制定编制主体](条文补录2201.lean#L64) · [第 29 条 · 支持事项](条文补录1501.lean#L54) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 31 条 · 阶段义务](条文补录501.lean#L41) · [第 32 条 · 为字限定与同案行为核对](条文补录8101.lean#L26) · [第 33 条 · 义务](行为规范001.lean#L119) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 35 条 · 义务](行为规范001.lean#L123) · [第 36 条 · 义务](行为规范001.lean#L127) · [第 38 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 40 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 41 条 · 按参照援引核对办理](条文补录9401.lean#L12) · [第 42 条 · 施行日](条文补录14401.lean#L28) |
| [池州市居家养老服务条例](原文/池州市居家养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd82ee85f4024) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L79) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 6 条 · 直接负责事项](条文补录801.lean#L116) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L65) · [第 9 条 · 及时办理](条文补录1201.lean#L130) · [第 10 条 · 义务](行为规范001.lean#L164) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L78) · [第 13 条 · 条件义务](条文补录401.lean#L197) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 15 条 · 阶段义务](条文补录501.lean#L67) · [第 16 条 · 禁止](行为规范001.lean#L168) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 18 条 · 并列三项任务](条文补录1101.lean#L78) · [第 19 条 · 并列两项任务](条文补录1101.lean#L91) · [第 20 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 21 条 · 义务](行为规范001.lean#L172) · [第 22 条 · 并列两项任务](条文补录1101.lean#L104) · [第 23 条 · 并列行为核对](条文补录2301.lean#L40) · [第 24 条 · 根据实际情况办理](条文补录1801.lean#L38) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 26 条 · 并列两项任务](条文补录1101.lean#L117) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 并列两项任务](条文补录1101.lean#L143) · [第 30 条 · 并列两项任务](条文补录1101.lean#L156) · [第 31 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 34 条 · 并列四项任务](条文补录1101.lean#L169) · [第 35 条 · 义务](行为规范001.lean#L176) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L82) · [第 38 条 · 法律法规转致](条文补录1001.lean#L130) · [39](施行日期.lean#L1) |
| [池州市旅游垃圾管理办法](原文/池州市旅游垃圾管理办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a4864d837f4) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L346) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 职责分工事项](条文补录801.lean#L146) · [第 5 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [第 6 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 7 条 · 决定审批主体](条文补录2201.lean#L77) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 12 条 · 明确事项核对](条文补录3001.lean#L38) · [第 13 条 · 行动与明示依据核对](条文补录2501.lean#L117) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 15 条 · 罚款区间](数值规则.lean#L132) · [第 16 条 · 法律法规转致](条文补录1001.lean#L156) · [第 17 条 · 施行日](条文补录14202.lean#L84) |
| [池州市松材线虫病防治条例](原文/池州市松材线虫病防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844232f701844fbfb59a3710) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L363) · [第 3 条 · 原则适用核对](条文补录3801.lean#L54) · [第 6 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 8 条 · 条件义务](条文补录401.lean#L210) · [第 10 条 · 义务](行为规范001.lean#L194) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 16 条 · 及时办理](条文补录1201.lean#L143) · [第 17 条 · 责令事项核对](条文补录2601.lean#L26) · [第 18 条 · 罚款区间](条文补录001.lean#L743) · [第 19 条 · 罚款区间](条文补录001.lean#L757) · [第 20 条 · 罚款区间](数值规则.lean#L146) · [第 21 条 · 履职行为处分核对](条文补录3401.lean#L110) · [第 22 条 · 法律行政法规转致](条文补录1001.lean#L169) · [第 24 条 · 施行日](条文补录001.lean#L770) |
| [池州市海绵城市建设和管理条例](原文/池州市海绵城市建设和管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a) | 34 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 5 条 · 职责分工事项](条文补录801.lean#L176) · [第 6 条 · 并列四项任务](条文补录1101.lean#L195) · [第 7 条 · 许可条件与方式](条文补录2101.lean#L38) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 9 条 · 阶段义务](条文补录501.lean#L80) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L209) · [第 11 条 · 标准规范核对](条文补录1401.lean#L65) · [第 12 条 · 并列义务](条文补录401.lean#L262) · [第 13 条 · 加强工作](条文补录1701.lean#L77) · [第 14 条 · 清单义务适用](条文补录2001.lean#L153) · [第 15 条 · 义务](行为规范001.lean#L201) · [第 16 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 17 条 · 组织职责核对](条文补录2801.lean#L78) · [第 18 条 · 条件禁止](条文补录401.lean#L275) · [第 19 条 · 并列两项任务](条文补录1101.lean#L208) · [第 20 条 · 并列义务](条文补录401.lean#L288) · [第 21 条 · 义务](行为规范001.lean#L205) · [第 22 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [第 23 条 · 义务](行为规范001.lean#L209) · [第 24 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 25 条 · 禁止](行为规范001.lean#L213) · [第 26 条 · 并列行为核对](条文补录2301.lean#L68) · [第 27 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 28 条 · 罚款区间](条文补录001.lean#L855) · [第 29 条 · 任一情形](条文补录001.lean#L871) · [第 30 条 · 罚款区间](数值规则.lean#L172) · [第 31 条 · 限期指令核对](条文补录2601.lean#L40) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L124) · [第 33 条 · 法律法规转致](条文补录1001.lean#L195) · [第 34 条 · 施行日](条文补录14202.lean#L112) |
| [池州市燃放经营烟花爆竹管理条例](原文/池州市燃放经营烟花爆竹管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369) | 22 | [第 3 条 · 义务](行为规范001.lean#L220) · [第 4 条 · 职责分工事项](条文补录801.lean#L191) · [第 14 条 · 分句条件义务](条文补录601.lean#L222) · [第 15 条 · 阶段义务](条文补录501.lean#L93) · [第 16 条 · 罚款区间](条文补录001.lean#L886) · [第 17 条 · 罚款区间](条文补录001.lean#L899) · [第 18 条 · 罚款区间](条文补录001.lean#L912) · [第 19 条 · 罚款区间](数值规则.lean#L185) · [第 20 条 · 任一情形](条文补录001.lean#L926) · [第 21 条 · 法律法规转致](条文补录1001.lean#L208) |
| [池州市爱国卫生条例](原文/池州市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b8497fa484167) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L470) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 4 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 7 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 9 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 10 条 · 适用语境与履行义务](条文补录14203.lean#L11) · [第 11 条 · 并列三项任务](条文补录1101.lean#L221) · [第 13 条 · 并列两项任务](条文补录1101.lean#L234) · [第 14 条 · 义务](行为规范001.lean#L227) · [第 15 条 · 并列义务](条文补录401.lean#L301) · [第 16 条 · 并列四项任务](条文补录1101.lean#L247) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 21 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 22 条 · 法律法规转致](条文补录1001.lean#L221) · [第 24 条 · 施行日](条文补录001.lean#L943) |

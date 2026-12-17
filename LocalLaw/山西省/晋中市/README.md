# 晋中市地方性法规

[返回山西省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 28 件**　共归档 28 件，其中 6 件按原文位置查阅节选，条数待核。

**条号覆盖率 100%**　已覆盖 713 / 713 个可计条号，其中 691 条涉及具体规则，另有 22 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [平遥推光漆器髹饰技艺保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a)

索引公布日 2023-08-09，施行日 2023-10-01。

> 第十三条　“平遥推光漆器”地理标志证明商标注册人应当向社会公开证明商标使用管理规则，并依法对证明商标的使用进行管理。

[第 13 条 · 证明商标注册人 · 查看 Lean 形式化](平遥推光漆器髹饰技艺保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明商标注册人。公开使用管理规则，并依法管理商标使用。 -/
def trademarkDutiesMet (rulesPublic useManagedLawfully : Bool) : Bool :=
  rulesPublic && useManagedLawfully

theorem disclosureAloneInsufficient :
    trademarkDutiesMet true false = false := rfl

example : trademarkDutiesMet true true = true := rfl
example : trademarkDutiesMet false true = false := rfl
```

</details>

### [晋中市中小学校幼儿园规划建设条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4)

索引公布日 2020-08-12，施行日 2020-09-01。

> 第十九条　县（市、区）人民政府应当根据布局专项规划和控制性详细规划，有计划地建设中小学校、幼儿园，确保本行政区域内适龄青少年、儿童按照标准班额、校额就近入学。
> 教育行政部门应当根据中小学校、幼儿园布局专项规划和入学需求，会同本级发展和改革、住房和城乡建设、规划和自然资源、财政、公安等部门提出中小学校、幼儿园年度建设计划，报请本级人民政府批准。公办中小学校、幼儿园的建设资金纳入财政预算。

[第 19 条 · 年度建设计划及公办建设资金 · 查看 Lean 形式化](晋中市中小学校幼儿园规划建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 年度建设计划及公办建设资金。教育行政部门依据专项规划和入学需求会同有关部门提出年度计划并报本级政府批准，公办项目建设资金纳入财政预算。 -/
def annualPlanComplete (layoutBasis enrollmentBasis jointProposal submitted
    publicProject budgeted : Bool) : Bool :=
  layoutBasis && enrollmentBasis && jointProposal && submitted &&
    (!publicProject || budgeted)

theorem annualPlanRequiresSubmissionAndPublicFunding
    {layoutBasis enrollmentBasis jointProposal submitted publicProject budgeted : Bool}
    (complete : annualPlanComplete layoutBasis enrollmentBasis jointProposal submitted
      publicProject budgeted = true) :
    submitted = true ∧ (publicProject = true → budgeted = true) := by
  simp [annualPlanComplete, Bool.and_eq_true] at complete
  refine ⟨complete.1.2, ?_⟩
  intro isPublic
  simpa [isPublic] using complete.2

example : annualPlanComplete true true true true true true = true := by decide
example : annualPlanComplete true true true true true false = false := by decide
example : annualPlanComplete true true true true false false = true := by decide
example : annualPlanComplete true true true false false false = false := by decide
```

</details>

> 第三十二条　建设单位未按照建设工程规划许可证的规定进行建设的，由规划和自然资源部门责令停止建设；尚可采取改正措施消除对规划实施影响的，限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除影响的，限期拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。\

[第 32 条 · 违反建设工程规划许可证时尚可改正的分支 · 查看 Lean 形式化](晋中市中小学校幼儿园规划建设条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反建设工程规划许可证时尚可改正的分支。限期改正，并处工程造价百分之五以上百分之十以下罚款。罚款额和造价使用相同货币单位，以交叉相乘保留边界。 -/
def correctableFine (projectCost fine : Nat) : Prop :=
  5 * projectCost ≤ 100 * fine ∧ 100 * fine ≤ 10 * projectCost

theorem correctableFineHasBothBounds {projectCost fine : Nat}
    (valid : correctableFine projectCost fine) :
    20 * fine ≥ projectCost ∧ 10 * fine ≤ projectCost := by
  unfold correctableFine at valid
  omega

example : correctableFine 100 5 := by unfold correctableFine; decide
example : correctableFine 100 10 := by unfold correctableFine; decide
example : ¬ correctableFine 100 4 := by unfold correctableFine; decide
example : ¬ correctableFine 100 11 := by unfold correctableFine; decide
```

</details>

### [晋中市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79)

索引公布日 2020-08-10，施行日 2020-10-01。

> 第十一条　重点管理区禁止饲养烈性犬、大型犬（导盲犬、扶助犬除外），禁止饲养的烈性犬、大型犬具体目录由市级人民政府公安机关、农业农村部门联合认定，并向社会公布。

[第 11 条 · 重点管理区饲养禁令 · 查看 Lean 形式化](晋中市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重点管理区饲养禁令。重点管理区内饲养烈性犬或大型犬适用禁令，导盲犬与扶助犬例外 -/
def dogKeepingProhibited (keyZone listedFierce listedLarge guide assistance : Bool) : Bool :=
  keyZone && (listedFierce || listedLarge) && !(guide || assistance)

theorem assistanceDogExempt (keyZone fierce large guide assistance : Bool)
    (h : (guide || assistance) = true) :
    dogKeepingProhibited keyZone fierce large guide assistance = false := by
  simp [dogKeepingProhibited, h]

example : dogKeepingProhibited true false true false false = true := by decide
example : dogKeepingProhibited true true false true false = false := by decide
example : dogKeepingProhibited false true false false false = false := by decide
```

</details>

> 第二十五条　携带犬只进入有禁入标识区域的，禁入区域的所有权人或者管理者有权予以劝阻，劝阻无效的，可以向公安机关报告。

[第 25 条 · 标识禁入区域的劝阻和报告 · 查看 Lean 形式化](晋中市养犬管理条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 标识禁入区域的劝阻和报告。犬只被带入有禁入标识的区域时，所有权人或管理者可以劝阻，劝阻无效后可以向公安机关报告 -/
inductive DissuasionResult where
  | notAttempted | succeeded | failed

def mayDissuade (enteredWithDog postedBan owner manager : Bool) : Bool :=
  enteredWithDog && postedBan && (owner || manager)

def mayReport (enteredWithDog postedBan owner manager : Bool)
    (result : DissuasionResult) : Bool :=
  mayDissuade enteredWithDog postedBan owner manager &&
    (match result with | .failed => true | _ => false)

theorem successfulDissuasionDoesNotTriggerReport (entered posted owner manager : Bool) :
    mayReport entered posted owner manager .succeeded = false := by
  simp [mayReport]

example : mayReport true true false true .failed = true := by decide
example : mayReport true true true false .notAttempted = false := by decide
example : mayReport true false true false .failed = false := by decide
```

</details>

### [晋中市农村自建房屋质量管理条例](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e)

索引公布日 2022-01-23，施行日 2022-07-01。

> 第十二条　承揽农民自建低层住宅施工、监理业务的单位应当具备相应资质，严格执行国家有关标准、规范和操作规程等，对承揽的房屋工程质量终身负责。
> 承揽农民自建低层住宅施工项目的建筑工匠，应当经县级以上人民政府住房和城乡建设主管部门培训。

[第 12 条 · 单位承揽农民自建低层住宅施工或监理 · 查看 Lean 形式化](晋中市农村自建房屋质量管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 单位承揽农民自建低层住宅施工或监理。要求相应资质、执行国家有关标准规范和操作规程，并对承揽工程承担终身质量责任 -/
def contractorMeetsArt12 (qualified followsStandards followsNorms followsProcedures lifelongResponsibility : Bool) : Bool :=
  qualified && followsStandards && followsNorms && followsProcedures && lifelongResponsibility

theorem qualificationAloneIsInsufficient (standards norms responsibility : Bool) :
    contractorMeetsArt12 true standards norms false responsibility = false := by
  simp [contractorMeetsArt12]

example : contractorMeetsArt12 true true true true true = true := by decide
example : contractorMeetsArt12 true true true true false = false := by decide
```

</details>

> 第十八条　建房人应当在施工完成后及时组织设计、施工、监理等各方进行竣工验收。
> 竣工验收合格后,建房人应当报乡（镇）人民政府申请宅基地和建房规划许可验收。

[第 18 条 · 竣工验收合格后的报验 · 查看 Lean 形式化](晋中市农村自建房屋质量管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 竣工验收合格后的报验。建房人向乡镇人民政府申请宅基地和建房规划许可验收 -/
def followupAcceptanceMet (completionAccepted reportedToTownship landApplication permitApplication : Bool) : Bool :=
  !completionAccepted || (reportedToTownship && landApplication && permitApplication)

theorem planningPermitApplicationRequired (landApplication : Bool) :
    followupAcceptanceMet true true landApplication false = false := by
  simp [followupAcceptanceMet]

example : followupAcceptanceMet true true true true = true := by decide
example : followupAcceptanceMet true false true true = false := by decide
```

</details>

> 第二十条　农民自建低层住宅改建、扩建、翻建的建筑质量管理，按照新建项目执行。

[第 20 条 · 全文 · 查看 Lean 形式化](晋中市农村自建房屋质量管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。农民自建低层住宅改扩建或翻建，质量管理依新建项目执行。 -/
def newConstructionStandard20 (farmerBuilt ruralLowRiseHome remodel expand rebuild : Bool) : Bool := farmerBuilt && ruralLowRiseHome && (remodel || expand || rebuild)
theorem newConstructionStandard20Positive : newConstructionStandard20 true true false false true = true := rfl
example : newConstructionStandard20 true true false false true = true := rfl
example : newConstructionStandard20 true false true false false = false := rfl
```

</details>

### [晋中市医疗废物管理条例](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e)

索引公布日 2020-04-07，施行日 2020-05-01。

> 第二条　本条例所称医疗废物，是指医疗卫生机构在医疗、预防、保健以及其他相关活动中产生的具有直接或者间接感染性、毒性以及其他危害性的废物。

[第 2 条 · 医疗卫生机构所产废物的定义 · 查看 Lean 形式化](晋中市医疗废物管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗卫生机构所产废物的定义。医疗卫生机构在相关活动所产废物具有任一法定危害即纳入定义。 -/
def medicalWaste (institution relatedActivity direct indirect toxic other : Bool) : Bool :=
  institution && relatedActivity && (direct || indirect || toxic || other)

theorem indirectHazardQualifies : medicalWaste true true false true false false = true := by decide
example : medicalWaste false true true true true true = false := by decide
example : medicalWaste true true false false false false = false := by decide
```

</details>

> 第十六条　医疗卫生机构和医疗废物集中处置单位，应当分别建立医疗废物工作登记台账，台账内容应当包含医疗废物来源、种类、数量或重量、包装贮存时间、去向、处置方法、移交时间、移交人签名。登记资料至少保存3年。

[第 16 条 · 医疗废物台账 · 查看 Lean 形式化](晋中市医疗废物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 医疗废物台账。分别建账并记录法定项目，资料至少保存三年。 -/
def LedgerCompliant (separate source kind quantity weight storage destination disposal transfer signature : Bool) (years : Nat) : Prop :=
  (separate && source && kind && (quantity || weight) && storage && destination &&
    disposal && transfer && signature) = true ∧ 3 ≤ years

theorem ledger_requires_three_years {separate source kind quantity weight storage destination disposal transfer signature : Bool} {years : Nat}
    (h : LedgerCompliant separate source kind quantity weight storage destination disposal transfer signature years) :
    3 ≤ years := h.2

example : LedgerCompliant true true true false true true true true true true 3 := by
  unfold LedgerCompliant
  decide
example : ¬ LedgerCompliant true true true true false true true true true true 2 := by
  unfold LedgerCompliant
  decide
```

</details>

> 第十七条　医疗废物的运输路线应当避开水源保护地等生态环境敏感区域。

[第 17 条 · 运输路线的生态限制 · 查看 Lean 形式化](晋中市医疗废物管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 运输路线的生态限制。运输路线应避开水源保护地和其他生态环境敏感区域。 -/
def RouteAvoidsSensitiveAreas (crossesWaterProtection crossesOtherSensitive : Bool) : Bool :=
  !crossesWaterProtection && !crossesOtherSensitive

theorem water_protection_area_blocks_route (crossesOtherSensitive : Bool) :
    RouteAvoidsSensitiveAreas true crossesOtherSensitive = false := rfl

example : RouteAvoidsSensitiveAreas false false = true := rfl
example : RouteAvoidsSensitiveAreas false true = false := rfl
```

</details>

> 第二十五条　动物诊疗机构、检疫站等产生的医疗废物参照本条例执行。

[第 25 条 · 参照执行的机构范围 · 查看 Lean 形式化](晋中市医疗废物管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 参照执行的机构范围。已认定为医疗废物的废物如来自动物诊疗机构、检疫站或同类机构，参照执行。 -/
def appliesByReference (medical animalClinic quarantineStation similar : Bool) : Bool :=
  medical && (animalClinic || quarantineStation || similar)

theorem animalClinicCovered : appliesByReference true true false false = true := by decide
example : appliesByReference true false true false = true := by decide
example : appliesByReference false true true true = false := by decide
```

</details>

### [晋中市国家湿地公园保护条例](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7)

索引公布日 2023-08-09，施行日 2023-08-09。

> 第十条　国家湿地公园实行分区管理，应当划定保育区。保育区除开展保护、监测、科学研究等必需的保护管理活动外，不得进行任何与湿地生态系统保护和管理无关的其他活动。
> 根据自然条件和管理需要，可以划分恢复重建区、合理利用区。恢复重建区应当开展培育和恢复湿地的相关活动。合理利用区应当开展以生态展示、科普教育为主的宣教活动，可以开展不损害湿地生态系统功能的生态体验及管理服务等活动。

[第 10 条 · 国家湿地公园合理利用区 · 查看 Lean 形式化](晋中市国家湿地公园保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家湿地公园合理利用区。生态体验及管理服务不得损害湿地生态系统功能。 -/
def reasonableZoneServiceEligible (ecologicalExperience managementService harmsFunction : Bool) : Bool :=
  (ecologicalExperience || managementService) && !harmsFunction

theorem harmfulActivityFails (ecologicalExperience managementService : Bool) :
    reasonableZoneServiceEligible ecologicalExperience managementService true = false := by
  cases ecologicalExperience <;> cases managementService <;> rfl

example : reasonableZoneServiceEligible true false false = true := rfl
example : reasonableZoneServiceEligible true false true = false := rfl
```

</details>

> 第十四条　国家湿地公园的利用应当符合总体规划，不得超出湿地承载能力、改变湿地生态系统基本功能或者破坏湿地生物生存环境。
> 国家湿地公园可以根据功能定位和自然条件，采取生态展示、科普教育、生态旅游、休闲健身等方式进行合理利用。

[第 14 条 · 国家湿地公园利用 · 查看 Lean 形式化](晋中市国家湿地公园保护条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 国家湿地公园利用。利用须符合总体规划，并同时满足承载能力、基本功能和生存环境要求。 -/
def useMeetsGeneralLimits
    (followsPlan exceedsCapacity changesBasicFunction damagesHabitat : Bool) : Bool :=
  followsPlan && !exceedsCapacity && !changesBasicFunction && !damagesHabitat

theorem changedFunctionFails (damagesHabitat : Bool) :
    useMeetsGeneralLimits true false true damagesHabitat = false := rfl

example : useMeetsGeneralLimits true false false false = true := rfl
example : useMeetsGeneralLimits true false false true = false := rfl
```

</details>

### [晋中市地方立法条例](https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292)

按索引 2024-06-04 公布版本，2024-07-01 施行。

> 第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在市级主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。

[第 46 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](晋中市地方立法条例.lean#L13)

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

### [晋中市城市集中供热条例](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a)

索引公布日 2023-09-28，施行日 2023-11-01。

> 第十八条　供热期内，除不可抗力或者用户的原因外，供热企业应当保证居民用户卧室、起居室温度全天不低于十八摄氏度。其他部位的室温应当符合国家住宅设计规范的要求。
> 非居民用户室内温度标准，由供用热双方合同约定。

[第 18 条 · 供热期居民卧室和起居室温度 · 查看 Lean 形式化](晋中市城市集中供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 供热期居民卧室和起居室温度。供热期内，无不可抗力或用户原因时，两室全天最低温均须达到十八摄氏度。 -/
def temperatureDuty (heating forceMajeure userCause : Bool) : Bool :=
  heating && !forceMajeure && !userCause

def meetsTemperatureMinimum (bedroomMin livingRoomMin : Int) : Bool :=
  decide (18 ≤ bedroomMin) && decide (18 ≤ livingRoomMin)

def violatesTemperatureDuty (heating forceMajeure userCause : Bool)
    (bedroomMin livingRoomMin : Int) : Bool :=
  temperatureDuty heating forceMajeure userCause &&
    !meetsTemperatureMinimum bedroomMin livingRoomMin

theorem belowThresholdFails (bedroomMin livingRoomMin : Int)
    (h : bedroomMin < 18 ∨ livingRoomMin < 18) :
    violatesTemperatureDuty true false false bedroomMin livingRoomMin = true := by
  rcases h with h | h
  · have hb : ¬ 18 ≤ bedroomMin := by omega
    simp [violatesTemperatureDuty, temperatureDuty, meetsTemperatureMinimum, hb]
  · have hl : ¬ 18 ≤ livingRoomMin := by omega
    simp [violatesTemperatureDuty, temperatureDuty, meetsTemperatureMinimum, hl]

example : violatesTemperatureDuty true false false 18 17 = true := by decide
example : violatesTemperatureDuty true true false 17 17 = false := by decide
example : violatesTemperatureDuty true false false 18 18 = false := by decide
```

</details>

### [晋中市左权县红色文化遗址保护利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6)

索引公布日 2024-10-10，施行日 2025-01-01。

> 第三条　本条例所称红色文化遗址，是指左权县（以下简称“县”）遗存的下列反映中国共产党领导中国各族人民进行新民主主义革命，具有历史价值、教育意义、纪念意义的遗址、旧址和纪念设施等：
> （一）八路军前方总部、八路军129师司令部、晋冀鲁豫边区临时参议会、苏亭战斗等重要机构、重要会议、重大战役、重要战斗或者其他重要事件的遗址、旧址；
> （二）丰婆峪邓小平路居、武军寺彭德怀旧居、西河头彭真旧居等故居、旧居、活动地、墓地；
> （三）左权将军殉难处、左权烈士陵园、西山太行新闻烈士纪念碑等烈士陵园和纪念堂馆、纪念碑亭、纪念雕塑、纪念塔祠等纪念设施；
> （四）反映新民主主义革命的其他遗址、旧址和纪念设施等。

[第 3 条 · 县内红色文化遗址定义 · 查看 Lean 形式化](晋中市左权县红色文化遗址保护利用条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县内红色文化遗址定义。县内遗存具备法定历史关联、历史价值、教育意义、纪念意义并属于所列类别。 -/
inductive HeritageKind where
  | institutionOrEvent | residenceActivityOrBurial | memorial | otherRevolutionarySite | unrelated

def isRedHeritage (inCounty historicalConnection historicalValue educational commemorative : Bool)
    (kind : HeritageKind) : Bool :=
  inCounty && historicalConnection && historicalValue && educational && commemorative &&
    (match kind with
      | .unrelated => false
      | _ => true)

theorem outsideCountyExcluded (connection value educational commemorative : Bool)
    (kind : HeritageKind) :
    isRedHeritage false connection value educational commemorative kind = false := by rfl
example : isRedHeritage true true true true true .memorial = true := by decide
example : isRedHeritage true true true false true .residenceActivityOrBurial = false := by decide
```

</details>

> 第十二条　县人民政府文物行政主管部门会同退役军人事务、规划和自然资源等主管部门根据县国土空间总体规划和省红色文化遗址保护总体规划，编制县红色文化遗址保护专项规划，征求宣传部门、史志研究机构意见后，报县人民政府批准后实施，并报送市人民政府文物行政主管部门。
> 县红色文化遗址保护专项规划应当自本条例施行之日起二年内编制完成。

[第 12 条 · 县红色文化遗址保护专项规划 · 查看 Lean 形式化](晋中市左权县红色文化遗址保护利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 县红色文化遗址保护专项规划。建模规划编制的依据、意见征求、报批报送和完成期限。 -/
def planRequirements (countyGeneral provincialGeneral publicityConsulted historyConsulted countyApproved citySubmitted : Bool) (elapsedYears : Nat) : Bool :=
  countyGeneral && provincialGeneral && publicityConsulted && historyConsulted &&
  countyApproved && citySubmitted && decide (elapsedYears ≤ 2)

theorem planFailsWithoutHistoryConsultationOrAfterTwoYears (years : Nat) (late : 2 < years) :
    planRequirements true true true false true true years = false ∧
    planRequirements true true true true true true years = false := by
  have beyond : ¬ years ≤ 2 := Nat.not_le_of_gt late
  simp [planRequirements, beyond]

example : planRequirements true true true true true true 2 = true := by decide
example : planRequirements true true true true true true 3 = false := by decide
```

</details>

> 第二十九条　利用红色文化遗址拍摄电影、电视或者举办大型文化活动的，拍摄单位或者举办者应当事先征求县人民政府文物或者退役军人事务行政主管部门的意见，并征得保护责任人的同意，提出拍摄方案或者活动计划，制定保护预案，不得使用危害红色文化遗址安全的设备和手段。

[第 29 条 · 利用遗址拍摄影视或举办大型文化活动 · 查看 Lean 形式化](晋中市左权县红色文化遗址保护利用条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 利用遗址拍摄影视或举办大型文化活动。建模事先征求任一相应行政主管部门意见、保护责任人同意、方案或计划、保护预案及设备和手段要求。 -/
def activityRequirements (heritageConsulted veteransConsulted consent proposal contingency safeMethods : Bool) : Bool :=
  (heritageConsulted || veteransConsulted) && consent && proposal && contingency && safeMethods

theorem eitherDepartmentConsultationSuffices :
    activityRequirements true false true true true true = true ∧
    activityRequirements false true true true true true = true := by decide

example : activityRequirements true false true true true true = true := by decide
example : activityRequirements true false false true true true = false := by decide
example : activityRequirements false true true true true false = false := by decide
```

</details>

### [晋中市平遥牛肉保护和发展条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70)

索引公布日 2025-12-01，施行日 2026-01-01。

> 第九条　市、县人民政府市场监督管理、生态环境等主管部门应当鼓励和引导平遥牛肉生产者申请食品安全管理体系、质量管理体系和环境管理体系等认证，提高食品安全管理水平，确保产品质量安全。

[第 9 条 · 列举认证的申请鼓励和引导 · 查看 Lean 形式化](晋中市平遥牛肉保护和发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举认证的申请鼓励和引导。市县有关主管部门对平遥牛肉生产者负有申请列举认证的鼓励和引导职责 -/
inductive ListedManagementCertification where
  | foodSafety | quality | environment

def certificationGuidanceApplies (cityLevel countyLevel competent producer : Bool)
    (_certification : ListedManagementCertification) : Bool :=
  (cityLevel || countyLevel) && competent && producer

theorem cityDepartmentGuidesListedCertification (certification : ListedManagementCertification) :
    certificationGuidanceApplies true false true true certification = true := rfl

example : certificationGuidanceApplies false true true true .environment = true := rfl
example : certificationGuidanceApplies true false true false .quality = false := rfl
```

</details>

> 第十三条　鼓励平遥牛肉生产经营者申报“晋中老字号”、“三晋老字号”、“中华老字号”。

[第 13 条 · 列举老字号申报的鼓励范围 · 查看 Lean 形式化](晋中市平遥牛肉保护和发展条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 列举老字号申报的鼓励范围。平遥牛肉生产者或经营者申报条文列举的老字号受到鼓励 -/
inductive ListedTimeHonoredDesignation where
  | jinzhong | sanjin | national

def designationApplicationEncouraged (pingyaoBeef producer operator : Bool)
    (_designation : ListedTimeHonoredDesignation) : Bool :=
  pingyaoBeef && (producer || operator)

theorem operatorMaySeekListedDesignation (designation : ListedTimeHonoredDesignation) :
    designationApplicationEncouraged true false true designation = true := rfl

example : designationApplicationEncouraged true true false .jinzhong = true := rfl
example : designationApplicationEncouraged false true true .national = false := rfl
```

</details>

### [晋中市扬尘污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f)

索引公布日 2019-10-09，施行日 2020-01-01。

> 第十三条　建设工程施工应当遵守下列扬尘污染防治规定：
> （一）施工工地周围设置连续、封闭围挡。城市主干道两侧项目围挡高度不得低于2.5米，其他路段两侧项目围挡高度不得低于1.8米，并安装喷淋设施；
> （二）施工工地内裸露场地覆盖防尘布或者防尘网；
> （三）土方工程开工前，施工工地车行道路、作业区、生活区采用混凝土、沥青或者细石等材料实施硬化处理，并定时洒水或者采取喷洒抑尘剂等措施；
> （四）土方工程开工前，施工工地出入口内侧安装车辆冲洗设备，车辆冲洗干净后方可驶出；
> （五）保持施工工地出入口通道及其周围一百米内道路的清洁；
> （六）建筑垃圾和渣土应当及时清运，超过四十八小时不能及时清运的，采取覆盖防尘布、防尘网或者其他有效防尘抑尘措施；
> （七）施工作业产生泥浆的，设置泥浆池、泥浆沟，确保泥浆不溢流，废弃泥浆采用密封式罐车清运；
> （八）经批准允许在施工现场搅拌混凝土、砂浆的，采取降尘防尘措施；
> （九）拆除、爆破等易产生扬尘的工程作业时，采取洒水、喷淋等降尘抑尘措施；
> （十）水泥、粉煤灰、灰土、砂石等易产生扬尘的细颗粒建筑材料密闭存放或覆盖，使用过程中采取有效措施防止扬尘。

[第 13 条 · 第六项逾期清运 · 查看 Lean 形式化](晋中市扬尘污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六项逾期清运。超过四十八小时不能及时清运须采取有效防尘抑尘措施 -/
def debrisCompliant (hours : Nat) (effectiveControl : Bool) : Prop :=
  hours > 48 → effectiveControl = true

theorem uncoveredDelayViolates (hours : Nat) (late : hours > 48) :
    ¬ debrisCompliant hours false := by
  intro compliant
  have impossible := compliant late
  cases impossible

example : debrisCompliant 49 true := by unfold debrisCompliant; decide
example : ¬ debrisCompliant 49 false := by unfold debrisCompliant; decide
example : debrisCompliant 48 false := by unfold debrisCompliant; decide
```

</details>

> 第二十条　道路保洁作业，应当符合相关市容环境作业质量标准，并采取下列扬尘污染防治措施：
> （一）城市主次道路实施无尘机扫，并根据气象条件和扬尘污染防治需要，对道路进行洒水冲洗；
> （二）过境国、省道实施无尘机扫等有效的降尘抑尘措施；
> （三）采用人工方式清扫的，采取有效的降尘抑尘措施。
> 旅游景区、广场、公园、停车场、车站、市场等露天公共场所，经营管理单位应当依照前款规定进行清扫保洁，防止扬尘污染。

[第 20 条 · 第一款第一项 · 查看 Lean 形式化](晋中市扬尘污染防治条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款第一项。城市主次道路实行无尘机扫，并在气象及扬尘防治条件需要时洒水冲洗 -/
def urbanRoadMeasures (dustlessSweeping washingNeeded washed : Bool) : Prop :=
  dustlessSweeping = true ∧ (washingNeeded = true → washed = true)

theorem requiredWashingCannotBeOmitted (dustlessSweeping : Bool) :
    ¬ urbanRoadMeasures dustlessSweeping true false := by
  intro measures
  have impossible := measures.2 rfl
  cases impossible

example : urbanRoadMeasures true true true := by unfold urbanRoadMeasures; decide
example : ¬ urbanRoadMeasures true true false := by unfold urbanRoadMeasures; decide
example : urbanRoadMeasures true false false := by unfold urbanRoadMeasures; decide
```

</details>

### [晋中市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c)

索引公布日 2019-12-03，施行日 2020-01-01。

> 第十四条　市、县（市、区）城市建成区禁止饲养大型犬、烈性犬。大型犬、烈性犬的具体目录由市公安机关会同有关部门向社会公布。
> 携犬出户应当由成年人用束犬链（绳）牵领，并及时清理犬只粪便。
> 禁止携带（工作犬和导盲犬除外）犬只出入托幼机构、中小学校、公园、医院、商场、宾馆、饭店等人员密集场所和乘坐公共交通工具。

[第 14 条 · 携犬出入人员密集场所或乘坐公共交通工具 · 查看 Lean 形式化](晋中市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 携犬出入人员密集场所或乘坐公共交通工具。对普通犬只适用场所和公共交通限制，工作犬与导盲犬除外。 -/
def dogEntryProhibited (crowdedPlace publicTransit workingDog guideDog : Bool) : Bool :=
  (crowdedPlace || publicTransit) && !(workingDog || guideDog)

theorem assistanceOrWorkingDogExcepted
    (crowdedPlace publicTransit workingDog guideDog : Bool)
    (exempt : (workingDog || guideDog) = true) :
    dogEntryProhibited crowdedPlace publicTransit workingDog guideDog = false := by
  simp [dogEntryProhibited, exempt]

example : dogEntryProhibited false true false false = true := by decide
example : dogEntryProhibited true true false true = false := by decide
```

</details>

> 第二十四条　市、县（市、区）城市建成区内，禁止在主次干道搭设舞台、拱门、餐棚、灵棚，抛撒冥币纸钱、焚烧祭品。

[第 24 条 · 城市建成区主次干道上的列举行为 · 查看 Lean 形式化](晋中市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城市建成区主次干道上的列举行为。搭设所列设施、抛撒冥币纸钱或焚烧祭品，均受城市建成区和主次干道两个地域条件约束。 -/
def roadConductProhibited (builtUp arterialRoad listedStructure scatterPaper burnOfferings : Bool) : Bool :=
  builtUp && arterialRoad && (listedStructure || scatterPaper || burnOfferings)

theorem listedRoadConductProhibited (listedStructure scatterPaper burnOfferings : Bool)
    (conduct : (listedStructure || scatterPaper || burnOfferings) = true) :
    roadConductProhibited true true listedStructure scatterPaper burnOfferings = true := by
  simp [roadConductProhibited, conduct]

example : roadConductProhibited true true false true false = true := by decide
example : roadConductProhibited true false true true true = false := by decide
```

</details>

### [晋中市极端天气应对条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e)

索引公布日 2026-08-06，施行日 2026-10-01。

> 第八条　市、县（市、区）人民政府应当组织气象主管机构和行业主管部门按照国家标准，结合地理位置、气候特点、行业特性，确定极端天气应对重点单位并定期更新。
> 重点单位的确定范围主要包括：
> （一）托幼机构、学校、医院、社会福利机构、大型商场、体育场馆、图书馆、车站等人员密集场所运营、管理单位；
> （二）公路、铁路、城乡公共交通、地下空间等运营、管理单位；
> （三）粮食储备、电力、供气、供热、供（排）水、污水处理、通信、广播、电视等对民生有重大影响的生产、运营、管理单位；
> （四）易燃易爆、有毒有害、放射性物品的生产、储存、经营单位；
> （五）煤矿和非煤矿山企业；
> （六）A级旅游景区、博物馆、文物保护单位、古树名木保护责任单位；
> （七）其他可能因极端天气造成较大人员伤亡、经济损失的单位。

[第 8 条 · 第一款的确定和更新程序 · 查看 Lean 形式化](晋中市极端天气应对条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款的确定和更新程序。市、县（市、区）政府组织气象主管机构及行业主管部门，按国家标准并结合地理位置、气候特点、行业特性确定重点单位，并定期更新 -/
def designationProcedure (meteorologicalDepartment industryDepartment nationalStandards
    geography climate industryFactors regularUpdates : Bool) : Bool :=
  meteorologicalDepartment && industryDepartment && nationalStandards &&
    geography && climate && industryFactors && regularUpdates

theorem designationMissingIndustryFactors (weatherOffice industryOffice standards geography climate updates : Bool) :
    designationProcedure weatherOffice industryOffice standards geography climate false updates = false := by
  simp [designationProcedure]

example : designationProcedure true true true true true true true = true := by decide
example : designationProcedure true true true true true true false = false := by decide
```

</details>

> 第十七条　暴雨、暴雪、大风、雷暴大风、冰雹红色预警信号生效期间，托幼机构、中小学校、城乡公共交通、旅游景区可以主动采取临时停课、停运、停业措施，并立即向其主管部门报备。

[第 17 条 · 临时停课、停运、停业与报备 · 查看 Lean 形式化](晋中市极端天气应对条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 临时停课、停运、停业与报备。所列五类红色预警信号生效期间，所列单位可以主动采取对应的临时措施；采取措施即须立即向主管部门报备 -/
inductive WarningKind where
  | rainstorm | snowstorm | highWind | thunderstormWind | hail | other

inductive Institution where
  | childcare | school | publicTransit | touristSite | other

inductive TemporaryMeasure where
  | suspendClasses | suspendService | closeBusiness

def coveredWarning : WarningKind → Bool
  | .other => false
  | _ => true

def matchesInstitution : Institution → TemporaryMeasure → Bool
  | .childcare, .suspendClasses => true
  | .school, .suspendClasses => true
  | .publicTransit, .suspendService => true
  | .touristSite, .closeBusiness => true
  | _, _ => false

def permittedVoluntaryMeasure (kind : WarningKind) (red inEffect : Bool)
    (institution : Institution) (measure : TemporaryMeasure) : Bool :=
  coveredWarning kind && red && inEffect && matchesInstitution institution measure

def compliantVoluntaryMeasure (kind : WarningKind) (red inEffect : Bool)
    (institution : Institution) (measure : TemporaryMeasure) (immediatelyReported : Bool) : Bool :=
  permittedVoluntaryMeasure kind red inEffect institution measure && immediatelyReported

theorem schoolClosureRequiresImmediateReporting (kind : WarningKind)
    (red inEffect immediatelyReported : Bool)
    (compliant : compliantVoluntaryMeasure kind red inEffect .school .suspendClasses immediatelyReported = true) :
    immediatelyReported = true := by
  exact (Bool.and_eq_true_iff.mp compliant).2

example : compliantVoluntaryMeasure .hail true true .school .suspendClasses true = true := by decide
example : compliantVoluntaryMeasure .hail true true .school .suspendClasses false = false := by decide
example : permittedVoluntaryMeasure .hail true false .school .suspendClasses = false := by decide
example : permittedVoluntaryMeasure .hail true true .publicTransit .closeBusiness = false := by decide
```

</details>

> 第二十条　本条例自2026年10月1日起施行。

[第 20 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261001 day

theorem boundary : ¬ started 20260930 ∧ started 20261001 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [晋中市海绵城市建设管理条例](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9)

索引公布日 2023-06-02，施行日 2023-10-01。

> 第九条　编制详细规划以及道路、绿地、水系、排水防涝、再生水利用等相关专项规划，应当将海绵城市建设内容和有关要求纳入其中。
> 雨水年径流总量控制率应当作为详细规划的控制指标，在规划设计条件中予以明确。

[第 9 条 · 规划编制 · 查看 Lean 形式化](晋中市海绵城市建设管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 规划编制。相关专项规划及详细规划纳入海绵城市内容，详细规划另明确径流指标 -/
def planReady (detailed relevantSpecial spongeContent runoffCondition : Bool) : Bool :=
  (!(detailed || relevantSpecial) || spongeContent) && (!detailed || runoffCondition)

theorem detailedPlanNeedsRunoffCondition (special content : Bool) :
    planReady true special content false = false := by
  cases special <;> cases content <;> decide

example : planReady false true true false = true := by decide
example : planReady true false true false = false := by decide
```

</details>

> 第十三条　位于地质灾害易发区、特殊污染源地区内的建设项目，以及桥梁、隧道、照明、文物保护、零星修缮、应急抢险、保密工程等建设项目可以在建设审批环节对其海绵城市建设管控指标不作要求，纳入海绵城市建设项目豁免清单。
> 海绵城市建设项目豁免清单由市人民政府海绵城市建设管理主管部门会同住房和城乡建设、城市管理、交通运输、水行政等主管部门制定，报市人民政府同意后实施。

[第 13 条 · 项目豁免清单 · 查看 Lean 形式化](晋中市海绵城市建设管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目豁免清单。列举情形在建设审批环节可以纳入豁免清单；清单经会同制定并经市政府同意后实施 -/
def mayApplyListedExemption
    (listedLocation listedProject approvalStage jointlyPrepared cityConsent : Bool) : Bool :=
  (listedLocation || listedProject) && approvalStage && jointlyPrepared && cityConsent

theorem exemptionNeedsCityConsent (location project : Bool) :
    mayApplyListedExemption location project true true false = false := by
  cases location <;> cases project <;> decide

example : mayApplyListedExemption false true true true true = true := by decide
example : mayApplyListedExemption true false false true true = false := by decide
```

</details>

### [晋中市燃煤污染防治条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd)

索引公布日 2018-12-10，施行日 2019-01-01。

> 第十三条　禁煤区内禁止任何单位和个人销售煤炭及其制品。
> 禁煤区内除燃煤电厂、集中供热站和原料用煤单位外，禁止其他单位和个人燃用煤炭及其制品。

[第 13 条 · 禁煤区煤炭及其制品销售与燃用 · 查看 Lean 形式化](晋中市燃煤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁煤区煤炭及其制品销售与燃用。任何单位和个人不得在禁煤区销售煤炭及其制品，燃用禁令设有三类单位例外。 -/
inductive CoalUser where
  | powerPlant | centralHeatingStation | feedstockUser | other
  deriving DecidableEq

def coalUseExempt : CoalUser → Bool
  | .other => false
  | _ => true

def saleProhibited (inRestrictedZone sellsCoalOrProducts : Bool) : Bool :=
  inRestrictedZone && sellsCoalOrProducts

def burningProhibited (inRestrictedZone burnsCoalOrProducts : Bool) (user : CoalUser) : Bool :=
  inRestrictedZone && burnsCoalOrProducts && !coalUseExempt user

theorem saleProhibitedEvenForExemptUser (user : CoalUser)
    (exempt : coalUseExempt user = true) :
    saleProhibited true true = true ∧ burningProhibited true true user = false := by
  simp [saleProhibited, burningProhibited, exempt]

example : burningProhibited true true .other = true := by decide
example : burningProhibited true true .centralHeatingStation = false := by decide
example : saleProhibited false true = false := by decide
```

</details>

> 第二十八条　违反本条例第十四条第一款规定，运输煤炭
> 及其制品的车辆进入禁煤区的，由公安交通管理部门处警告或者二百元以下的罚款。

[第 28 条 · 违反禁煤区车辆通行限制的处罚 · 查看 Lean 形式化](晋中市燃煤污染防治条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违反禁煤区车辆通行限制的处罚。公安交通管理部门可以处警告或者二百元以下罚款。 -/
inductive CoalEntryPenalty where
  | warning
  | fine (yuan : Nat)

def penaltyWithinArticle (violatesArticle14Paragraph1 : Bool) : CoalEntryPenalty → Bool
  | .warning => violatesArticle14Paragraph1
  | .fine yuan => violatesArticle14Paragraph1 && decide (yuan ≤ 200)

theorem fineLimit (yuan : Nat) :
    penaltyWithinArticle true (.fine yuan) = true ↔ yuan ≤ 200 := by
  simp [penaltyWithinArticle]

example : penaltyWithinArticle true (.fine 200) = true := by decide
example : penaltyWithinArticle true (.fine 201) = false := by decide
example : penaltyWithinArticle true .warning = true := by decide
example : penaltyWithinArticle false .warning = false := by decide
```

</details>

### [晋中市生活垃圾分类管理条例](https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa)

索引公布日 2025-03-31，施行日 2025-07-01。

> 第八条　城市生活垃圾按照可回收物、厨余垃圾、有害垃圾和其他垃圾进行分类。
> 农村生活垃圾按照可回收物、有害垃圾、渣土和其他垃圾进行分类。

[第 8 条 · 城乡生活垃圾分类 · 查看 Lean 形式化](晋中市生活垃圾分类管理条例.lean#L42)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城乡生活垃圾分类。城乡均设可回收物、有害垃圾及其他垃圾，城市设厨余垃圾，农村设渣土。 -/
inductive WasteClass where
  | recyclable | kitchen | hazardous | rubble | other

def listedWasteClass (urban : Bool) (kind : WasteClass) : Bool :=
  match kind with
  | .recyclable | .hazardous | .other => true
  | .kitchen => urban
  | .rubble => !urban

theorem kitchenAndRubbleDiffer :
    listedWasteClass true .kitchen = true ∧ listedWasteClass false .rubble = true := by decide
example : listedWasteClass false .kitchen = false := by decide
example : listedWasteClass true .hazardous = true := by decide
example : listedWasteClass true .rubble = false := by decide
```

</details>

> 第十七条　生活垃圾应当按照下列规定进行分类处理与资源化利用：
> （一）可回收物由再生资源回收利用单位进行资源化利用；
> （二）厨余垃圾采用生化处理等方式进行资源化利用、无害化处理；
> （三）有害垃圾按照国家和山西省有关规定进行无害化处理，属于危险废物的，按照危险废物处理；
> （四）其他垃圾采用焚烧发电等方式进行无害化处理。

[第 17 条 · 有害垃圾处理分流 · 查看 Lean 形式化](晋中市生活垃圾分类管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 有害垃圾处理分流。有害垃圾须按国家和山西省规定进行无害化处理；其中属于危险废物的，还须按危险废物处理。 -/
def harmfulWasteHandled (isHazardous harmlessTreatment hazardousTreatment : Bool) : Bool :=
  harmlessTreatment && (!isHazardous || hazardousTreatment)

theorem hazardousWasteNeedsBoth (harmlessTreatment hazardousTreatment : Bool) :
    harmfulWasteHandled true harmlessTreatment hazardousTreatment = true ↔
      harmlessTreatment = true ∧ hazardousTreatment = true := by
  cases harmlessTreatment <;> cases hazardousTreatment <;> decide

example : harmfulWasteHandled false true false = true := by decide
example : harmfulWasteHandled true true false = false := by decide
example : harmfulWasteHandled true true true = true := by decide
```

</details>

### [晋中市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1)

索引公布日 2023-04-06，施行日 2023-07-01。

> 第十三条　本条例施行前购买的不符合电动自行车强制性国家标准的车辆，实行过渡期备案登记管理。过渡期三年，自本条例施行之日起计算。
> 实行过渡期备案登记管理的车辆(以下简称备案车辆)，其所有人应当依照本条例第十一条的规定，向户籍所在地或者居住地公安机关交通管理部门申请办理备案登记。
> 备案车辆过渡期限届满的，其牌证自行作废。

[第 13 条 · 备案登记的适用条件及牌证失效 · 查看 Lean 形式化](晋中市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 备案登记的适用条件及牌证失效。施行前购买且不符合强制性国家标准的车辆实行过渡期备案登记。备案车辆过渡期届满后牌证自行作废。 -/
def transitionFiling (boughtBeforeEffect meetsStandard : Bool) : Bool :=
  boughtBeforeEffect && !meetsStandard

def filingPlateVoided (isFiled transitionEnded : Bool) : Bool :=
  isFiled && transitionEnded

theorem transitionFilingConditions (boughtBeforeEffect meetsStandard : Bool) :
    transitionFiling boughtBeforeEffect meetsStandard = true ↔
      boughtBeforeEffect = true ∧ meetsStandard = false := by
  cases boughtBeforeEffect <;> cases meetsStandard <;> decide

example : transitionFiling true false = true := by decide
example : transitionFiling false false = false := by decide
example : transitionFiling true true = false := by decide
example : filingPlateVoided true true = true := by decide
example : filingPlateVoided true false = false := by decide
```

</details>

> 第二十一条　新建住宅小区应当规划和配套建设电动自行车集中停放场所和集中充电设施。已建成的住宅小区，应当根据实际情况增建、改建电动自行车集中停放场所，完善集中充电等配套设施。
> 新建、改建、扩建的公共建筑、公共场所、商业街区等应当配建、增建电动自行车集中停放场所，有条件的应当提供充电等配套设施。

[第 21 条 · 公共建筑等的集中停放与充电配套 · 查看 Lean 形式化](晋中市电动自行车管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共建筑等的集中停放与充电配套。公共建筑、公共场所、商业街区等在新改扩建时应配建或增建集中停放场所，有条件的还应提供充电等配套设施。 -/
def publicSiteParkingRequired (newRebuiltOrExpanded : Bool) : Bool :=
  newRebuiltOrExpanded

def publicSiteChargingRequired (newRebuiltOrExpanded chargingFeasible : Bool) : Bool :=
  newRebuiltOrExpanded && chargingFeasible

theorem parkingIndependentOfChargingConditions (chargingFeasible : Bool) :
    publicSiteParkingRequired true = true ∧
      publicSiteChargingRequired true chargingFeasible = chargingFeasible := by
  cases chargingFeasible <;> decide

example : publicSiteChargingRequired true true = true := by decide
example : publicSiteChargingRequired true false = false := by decide
example : publicSiteChargingRequired false true = false := by decide
```

</details>

### [晋中市电梯安全条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a)

索引公布日 2023-12-04，施行日 2024-01-01。

> 第十六条　电梯使用单位为电梯安全使用的责任主体，按照下列规定确定：
> （一）新安装未移交所有权人的，项目建设单位为使用单位；
> （二）委托物业服务企业或者其他管理人管理的，受托人为使用单位；
> （三）单一产权且自行管理的，所有权人为使用单位；
> （四）共有产权共有人未委托的，共有人或者实际管理人为使用单位；
> （五）出租房屋内安装的电梯或者出租电梯的，出租人为使用单位，法律另有规定或者当事人另有约定的，从其规定或者约定。
> 根据前款规定无法确定使用单位的，由电梯所在地乡（镇）人民政府、街道办事处协调确定使用单位。

[第 16 条 · 第五项、第二款 · 查看 Lean 形式化](晋中市电梯安全条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第五项、第二款。出租情形须考虑法律规定和当事人约定，无法按第一款确定时由属地协调 -/
def lessorIsDefaultUseEntity (leased separateLaw separateAgreement : Bool) : Bool :=
  leased && !separateLaw && !separateAgreement

def localCoordinationRequired (determinedUnderFirstParagraph : Bool) : Bool :=
  !determinedUnderFirstParagraph

theorem leaseDefaultBlockedByAgreement (leased separateLaw : Bool) :
    lessorIsDefaultUseEntity leased separateLaw true = false := by
  simp [lessorIsDefaultUseEntity]

example : lessorIsDefaultUseEntity true false false = true := by decide
example : lessorIsDefaultUseEntity true true false = false := by decide
example : localCoordinationRequired false = true := by decide
example : localCoordinationRequired true = false := by decide
```

</details>

> 第三十二条　市、县（市、区）人民政府市场监督管理部门依法履行职责时，发现电梯存在事故隐患或者违反法律、法规和安全技术规范的，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。

[第 32 条 · 书面监察指令的触发条件 · 查看 Lean 形式化](晋中市电梯安全条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 书面监察指令的触发条件。市场监管部门依法履职发现事故隐患或规范违法时应发书面指令 -/
def writtenOrderRequired (marketRegulatorOnDuty discoveredHazard discoveredViolation : Bool) :
    Bool :=
  marketRegulatorOnDuty && (discoveredHazard || discoveredViolation)

theorem violationTriggersWrittenOrder (discoveredHazard : Bool) :
    writtenOrderRequired true discoveredHazard true = true := by
  simp [writtenOrderRequired]

example : writtenOrderRequired true true false = true := by decide
example : writtenOrderRequired true false false = false := by decide
```

</details>

### [晋中市禁止燃放烟花爆竹规定](https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476)

索引公布日 2018-01-23，施行日 2018-01-23。

> 第二条　本规定所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。

[第 2 条 · 法定物品分类 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法定物品分类。烟花爆竹制品和已归入法定范围的生产用物品纳入定义。 -/
def statutoryFireworks (finishedProduct coveredProductionItem : Bool) : Bool :=
  finishedProduct || coveredProductionItem

theorem finishedProductIncluded : statutoryFireworks true false = true := by decide
example : statutoryFireworks false true = true := by decide
example : statutoryFireworks false false = false := by decide
```

</details>

> 第四条　禁止在晋中市中心城区燃放烟花爆竹，中心城区范围为：东至环城东路，南至环城南路，西至108国道，北至太旧高速公路。

[第 4 条 · 中心城区内的燃放禁令 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 中心城区内的燃放禁令。以条文四至界定的中心城区为输入，中心城区内的燃放受到本条禁止。 -/
def centralAreaProhibition (inCentralArea lightingFireworks : Bool) : Bool :=
  inCentralArea && lightingFireworks

theorem otherActivityOutsideRule : centralAreaProhibition true false = false := by decide
example : centralAreaProhibition true true = true := by decide
example : centralAreaProhibition false true = false := by decide
```

</details>

> 第五条　本市行政区域内，下列地点禁止燃放烟花爆竹：
> (一)文物保护单位;
> (二)汽车站、火车站、轻轨站等交通枢纽以及铁路线路安全保护区内;
> (三)易燃易爆物品生产、储存、经营单位;
> (四)输变电设施安全保护区内;
> (五)医疗机构、幼儿园、学校、敬老院；
> (六)城市主次干道、桥梁和地下空间;
> (七)风景名胜区和林地、公共绿地、苗圃等重点防火区;
> (八)商场、集贸市场、文化娱乐场所等人员密集场所。

[第 5 条 · 市域内指定场所的燃放禁令 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L94)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 市域内指定场所的燃放禁令。市行政区域内落入任一法定场所类别的地点适用燃放禁令。 -/
inductive Place where
  | culturalRelic | transportOrRailZone | flammableBusiness | electricalZone
  | careOrEducation | roadBridgeOrUnderground | scenicOrFirePrevention | crowded | other

def placeProhibition (inMunicipality : Bool) (place : Place) : Bool :=
  inMunicipality && (match place with
    | .other => false
    | _ => true)

theorem outsideMunicipalityExcluded (place : Place) : placeProhibition false place = false := by rfl
example : placeProhibition true .culturalRelic = true := by decide
example : placeProhibition true .other = false := by decide
```

</details>

> 第七条　在禁止燃放烟花爆竹区域和地点，任何单位和个人不得生产、储存、运输、销售烟花爆竹。

[第 7 条 · 禁放地区内的经营及相关行为 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁放地区内的经营及相关行为。禁放区域、地点内，单位和个人均不得生产、储存、运输或销售烟花爆竹。 -/
inductive Activity where
  | production | storage | transport | sales | other

def tradeProhibition (prohibitedArea : Bool) (_isOrganization : Bool) (activity : Activity) : Bool :=
  prohibitedArea && (match activity with
    | .other => false
    | _ => true)

theorem salesBanForEitherActor (isOrganization : Bool) :
    tradeProhibition true isOrganization .sales = true := by rfl
example : tradeProhibition true false .transport = true := by decide
example : tradeProhibition false true .storage = false := by decide
```

</details>

> 第八条　本市各级人民政府及其有关部门应当组织开展禁止燃放烟花爆竹的宣传活动。
> 新闻媒体应当做好禁止燃放烟花爆竹的公益宣传。
> 学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
> 鼓励社会组织和个人参与禁止燃放烟花爆竹志愿服务活动。

[第 8 条 · 第一、二款的公益宣传职责 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一、二款的公益宣传职责。区分本市政府及其有关部门的组织职责和新闻媒体的公益宣传职责 -/
inductive PublicityActor where
  | localGovernment | relevantDepartment | newsMedia | other

inductive PublicityDuty where
  | organizeCampaign | publicInterestPublicity

def publicityDutyApplies : PublicityActor → PublicityDuty → Bool
  | .localGovernment, .organizeCampaign => true
  | .relevantDepartment, .organizeCampaign => true
  | .newsMedia, .publicInterestPublicity => true
  | _, _ => false

theorem mediaPublicityRole :
    publicityDutyApplies .newsMedia .publicInterestPublicity = true ∧
      publicityDutyApplies .newsMedia .organizeCampaign = false := by decide

example : publicityDutyApplies .relevantDepartment .organizeCampaign = true := rfl
example : publicityDutyApplies .other .publicInterestPublicity = false := rfl
```

</details>

> 第九条　任何人均有权对违法生产、储存、运输、销售、燃放烟花爆竹的行为进行劝阻或举报。

[第 9 条 · 公众劝阻及举报权 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L138)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公众劝阻及举报权。对已认定违法且属于法定五类的行为，任何人均可劝阻或举报。 -/
inductive Conduct where
  | production | storage | transport | sales | lighting | other

inductive Response where
  | discourage | report | other

def publicResponse (unlawful : Bool) (conduct : Conduct) (response : Response) : Bool :=
  unlawful && (match conduct with
    | .other => false
    | _ => true) && (match response with
    | .other => false
    | _ => true)

theorem publicResponseToUnlawfulLighting :
    publicResponse true .lighting .discourage = true ∧
    publicResponse true .lighting .report = true := by decide
example : publicResponse true .production .report = true := by decide
example : publicResponse false .lighting .report = false := by decide
```

</details>

> 第十条　社区居民委员会、村民委员会、业主委员会，可以根据本规定就禁止燃放烟花爆竹事项制定公约，并组织监督实施。

[第 10 条 · 公约制定权限 · 查看 Lean 形式化](晋中市禁止燃放烟花爆竹规定.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公约制定权限。居民委员会、村民委员会和业主委员会可依据本规定就相关事项制定公约 -/
inductive CovenantActor where
  | residentsCommittee | villagersCommittee | ownersCommittee | other

def mayAdoptCovenant (actor : CovenantActor) (basedOnProvision relevantTopic : Bool) :
    Bool :=
  match actor with
  | .residentsCommittee | .villagersCommittee | .ownersCommittee =>
      basedOnProvision && relevantTopic
  | .other => false

theorem communityCovenantNeedsBasis (actor : CovenantActor) (relevantTopic : Bool) :
    mayAdoptCovenant actor false relevantTopic = false := by
  cases actor <;> rfl

example : mayAdoptCovenant .ownersCommittee true true = true := rfl
example : mayAdoptCovenant .villagersCommittee true false = false := rfl
```

</details>

### [晋中市集中式饮用水水源地保护条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e)

索引公布日 2024-11-29，施行日 2025-01-01。

> 第十二条　集中式饮用水水源保护区因公共利益、自然环境、水质水量发生变化等情况需要调整的，由原提出划定方案的人民政府或者相关部门提出调整方案，按照原批准程序重新报请批准后公布。

[第 12 条 · 保护区调整程序 · 查看 Lean 形式化](晋中市集中式饮用水水源地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区调整程序。需要调整时，由原提案主体提出方案，按原程序重新获批后公布 -/
def followsAdjustmentProcedure
    (needsAdjustment originalProposer approvedAgainByOriginalProcedure publishedAfterApproval : Bool) :
    Bool :=
  !needsAdjustment ||
    (originalProposer && approvedAgainByOriginalProcedure && publishedAfterApproval)

theorem adjustmentRequiresOriginalProcedure (proposer approval publication : Bool) :
    followsAdjustmentProcedure true proposer approval publication = true ↔
      proposer = true ∧ approval = true ∧ publication = true := by
  cases proposer <;> cases approval <;> cases publication <;> decide

example : followsAdjustmentProcedure true true true true = true := by decide
example : followsAdjustmentProcedure true true false true = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府农业农村、生态环境等有关主管部门应当按照各自职责指导、监督农业生产者科学合理使用化肥、农药、地膜等化学投入品以及合理处置畜禽水产养殖废弃物、农作物秸秆等，加强集中式饮用水水源地农业面源污染防治。

[第 17 条 · 农业面源污染防治中的指导监督 · 查看 Lean 形式化](晋中市集中式饮用水水源地保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 农业面源污染防治中的指导监督。有关主管部门按职责就投入品使用和废弃物处置两方面指导、监督农业生产者 -/
def coversAgriculturalOversight
    (withinResponsibility guidesInputUse supervisesInputUse
      guidesWasteHandling supervisesWasteHandling : Bool) : Bool :=
  !withinResponsibility ||
    (guidesInputUse && supervisesInputUse && guidesWasteHandling && supervisesWasteHandling)

theorem agriculturalOversightCoversBothSubjects
    (inputGuidance inputSupervision wasteGuidance wasteSupervision : Bool) :
    coversAgriculturalOversight true inputGuidance inputSupervision
        wasteGuidance wasteSupervision = true ↔
      inputGuidance = true ∧ inputSupervision = true ∧
      wasteGuidance = true ∧ wasteSupervision = true := by
  cases inputGuidance <;> cases inputSupervision <;>
    cases wasteGuidance <;> cases wasteSupervision <;> decide

example : coversAgriculturalOversight true true true true true = true := by decide
example : coversAgriculturalOversight true true true true false = false := by decide
```

</details>

### [晋中市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a)

索引公布日 2018-10-11，施行日 2019-01-01。

> 第三条　本条例所称餐厨废弃物，是指除居民家庭生活以外从事餐饮服务、单位供餐、食品生产加工等活动中产生的食物残余、食品废料和废弃食用油脂等。
> 餐厨废弃物产生单位是指在生产、经营过程中产生餐厨废弃物的单位和个体经营户。

[第 3 条 · 第一款餐厨废弃物分类 · 查看 Lean 形式化](晋中市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款餐厨废弃物分类。食物残余、食品废料、废弃食用油脂等须产生于居民家庭生活以外的餐饮服务、单位供餐、食品生产加工等活动 -/
def isKitchenWaste (householdLife coveredActivity coveredResidue : Bool) : Bool :=
  !householdLife && coveredActivity && coveredResidue

theorem householdExcluded (coveredActivity coveredResidue : Bool) :
    isKitchenWaste true coveredActivity coveredResidue = false := rfl

example : isKitchenWaste false true true = true := by decide
example : isKitchenWaste true true true = false := by decide
example : isKitchenWaste false false true = false := by decide
```

</details>

> 第十七条　市、县（市、区）人民政府可以根据餐厨废弃物管理实际需要，定期组织市容环境卫生管理、食品药品监管、工商、质监、公安、环境保护、卫生、畜牧等部门开展联合执法。

[第 17 条 · 按实际管理需要组织定期联合执法 · 查看 Lean 形式化](晋中市餐厨废弃物管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 按实际管理需要组织定期联合执法。符合餐厨废弃物管理实际需要时，市或县级人民政府可以定期组织相关部门联合执法 -/
inductive OrganizingGovernment where
  | city | countyLevel | other
  deriving DecidableEq

def mayOrganizePeriodicJointEnforcement
    (government : OrganizingGovernment) (managementNeed : Bool) : Bool :=
  (decide (government = .city) || decide (government = .countyLevel)) && managementNeed

theorem bothLocalLevelsMayCoordinate :
    mayOrganizePeriodicJointEnforcement .city true = true ∧
    mayOrganizePeriodicJointEnforcement .countyLevel true = true := by decide

example : mayOrganizePeriodicJointEnforcement .countyLevel true = true := by decide
example : mayOrganizePeriodicJointEnforcement .city false = false := by decide
example : mayOrganizePeriodicJointEnforcement .other true = false := by decide
```

</details>

> 第三十条　废弃食用油脂是指不可再食用的动植物油脂和各类油水混合物，包括煎炸过食品不能再食用的油脂、餐厨废弃物中的油脂和油水混合物以及经油水分离器、隔油池等分离处理后产生的油脂等。

[第 30 条 · 全文 · 查看 Lean 形式化](晋中市餐厨废弃物管理条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 全文。废弃食用油脂包括已不可食用的动植物油脂和各类油水混合物。 -/
def discardedCookingFat30 (inedible animalFat plantFat oilWaterMixture : Bool) : Bool := inedible && (animalFat || plantFat || oilWaterMixture)
theorem discardedCookingFat30Positive : discardedCookingFat30 true false false true = true := rfl
example : discardedCookingFat30 true false false true = true := rfl
example : discardedCookingFat30 false true false false = false := rfl
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号或节选 |
|---|---|---:|---|
| [平遥推光漆器髹饰技艺保护条例](原文/平遥推光漆器髹饰技艺保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a839d226f7a7a) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列两项任务](条文补录1101.lean#L13) · [第 4 条 · 直接负责事项](条文补录801.lean#L11) · [第 5 条 · 逐年活动日期核对](条文补录11301.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L16) · [第 8 条 · 义务](行为规范001.lean#L20) · [第 9 条 · 数量下限](条文补录101.lean#L13) · [第 10 条 · 周期办理](条文补录1201.lean#L13) · [第 11 条 · 层级履行核对](条文补录4701.lean#L13) · [第 12 条 · 并列义务](条文补录401.lean#L15) · [13](平遥推光漆器髹饰技艺保护条例.lean#L11) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 15 条 · 鼓励与支持事项](条文补录1501.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L26) · [第 17 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 18 条 · 责任转致核对](条文补录3301.lean#L12) · [第 19 条 · 何时开始施行](条文补录001.lean#L14) |
| [晋中市中小学校幼儿园规划建设条例](原文/晋中市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b437cec3ef4) | 36 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14802.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L26) · [第 6 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 7 条 · 数量下限](条文补录101.lean#L25) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 9 条 · 日数余量](条文补录001.lean#L27) · [第 10 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 11 条 · 阶段义务](条文补录501.lean#L15) · [第 12 条 · 并列行为核对](条文补录2301.lean#L12) · [第 13 条 · 条件义务](条文补录401.lean#L28) · [第 14 条 · 会同分工核对](条文补录4401.lean#L28) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 16 条 · 禁止行为](条文补录001.lean#L41) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 18 条 · 直接负责事项](条文补录801.lean#L41) · [19](晋中市中小学校幼儿园规划建设条例.lean#L11) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 21 条 · 办理程度核对](条文补录2501.lean#L13) · [第 22 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 23 条 · 主语或事项与履行记录](条文补录14801.lean#L12) · [第 24 条 · 阶段义务](条文补录501.lean#L28) · [第 25 条 · 条件义务](条文补录401.lean#L41) · [第 26 条 · 分句条件义务](条文补录601.lean#L14) · [第 27 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 28 条 · 并列义务](条文补录401.lean#L54) · [第 29 条 · 责任转致核对](条文补录3301.lean#L26) · [第 30 条 · 按条内指引核对完整前件与指定办理分支](条文补录18501.lean#L11) · [第 31 条 · 罚款区间](数值规则.lean#L11) · [32](晋中市中小学校幼儿园规划建设条例.lean#L37) · [第 33 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 34 条 · 前件和对应事项之事前办理](条文补录19501.lean#L8) · [第 35 条 · 术语与末尾属类同一对象核对](条文补录14204.lean#L11) · [第 36 条 · 何时开始施行](条文补录001.lean#L58) |
| [晋中市养犬管理条例](原文/晋中市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808175265dd401769775058a1a79) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 5 条 · 加强工作](条文补录1701.lean#L12) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 8 条 · 开展活动](条文补录1701.lean#L25) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 10 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [11](晋中市养犬管理条例.lean#L11) · [第 12 条 · 日数余量](条文补录001.lean#L71) · [第 13 条 · 义务](行为规范001.lean#L27) · [第 14 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 15 条 · 全部条件](条文补录001.lean#L86) · [第 16 条 · 分项义务](条文补录301.lean#L31) · [第 17 条 · 全部条件](条文补录001.lean#L103) · [第 18 条 · 分项义务](条文补录301.lean#L49) · [第 19 条 · 期限余量](数值规则.lean#L24) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 21 条 · 日数余量](条文补录001.lean#L120) · [第 22 条 · 禁止行为](条文补录001.lean#L139) · [第 23 条 · 分项义务](条文补录301.lean#L67) · [第 24 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [25](晋中市养犬管理条例.lean#L28) · [第 26 条 · 立即办理](条文补录1201.lean#L26) · [第 27 条 · 条件义务](条文补录401.lean#L67) · [第 28 条 · 条件义务](条文补录401.lean#L80) · [第 29 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 30 条 · 条件义务](条文补录401.lean#L93) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 32 条 · 条件许可行为](条文补录901.lean#L12) · [第 33 条 · 明示途径核对](条文补录2701.lean#L12) · [第 34 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 35 条 · 责任转致核对](条文补录3301.lean#L40) · [第 36 条 · 任一情形](条文补录001.lean#L159) · [第 37 条 · 罚款区间](条文补录001.lean#L178) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 39 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 40 条 · 释义及其明列示例核对](条文补录14204.lean#L26) · [第 41 条 · 何时开始施行](条文补录001.lean#L192) |
| [晋中市农村自建房屋质量管理条例](原文/晋中市农村自建房屋质量管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd394d8ff575e) | 31 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 直接负责事项](条文补录801.lean#L86) · [第 7 条 · 同一记录可选事项核对](条文补录6701.lean#L11) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 9 条 · 分句条件义务](条文补录601.lean#L27) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 11 条 · 义务](行为规范001.lean#L34) · [12](晋中市农村自建房屋质量管理条例.lean#L11) · [第 13 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 16 条 · 义务与禁止](条文补录601.lean#L40) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L27) · [18](晋中市农村自建房屋质量管理条例.lean#L27) · [第 19 条 · 期限余量](数值规则.lean#L37) · [20](晋中市农村自建房屋质量管理条例.lean#L53) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 22 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 23 条 · 义务](行为规范001.lean#L38) · [第 24 条 · 层级履行核对](条文补录4701.lean#L28) · [第 25 条 · 义务](行为规范001.lean#L42) · [第 26 条 · 开展活动](条文补录1701.lean#L38) · [第 27 条 · 责任转致核对](条文补录3301.lean#L54) · [第 28 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 29 条 · 任一情形](条文补录001.lean#L205) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 何时开始施行](条文补录001.lean#L222) |
| [晋中市医疗废物管理条例](原文/晋中市医疗废物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747affa404133e) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [2](晋中市医疗废物管理条例.lean#L55) · [第 3 条 · 地域和事项](条文补录301.lean#L91) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 并列两项任务](条文补录1101.lean#L39) · [第 7 条 · 职责分工事项](条文补录801.lean#L101) · [第 8 条 · 主体权利行使](条文补录901.lean#L25) · [第 9 条 · 及时办理](条文补录1201.lean#L39) · [第 10 条 · 义务](行为规范001.lean#L49) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 12 条 · 义务](行为规范001.lean#L53) · [第 13 条 · 义务](行为规范001.lean#L57) · [第 14 条 · 义务](行为规范001.lean#L61) · [第 15 条 · 义务](行为规范001.lean#L65) · [16](晋中市医疗废物管理条例.lean#L11) · [17](晋中市医疗废物管理条例.lean#L31) · [第 18 条 · 义务](行为规范001.lean#L69) · [第 19 条 · 禁止](行为规范001.lean#L73) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 义务](行为规范001.lean#L77) · [第 23 条 · 数量下限](条文补录101.lean#L36) · [第 24 条 · 责任转致核对](条文补录3301.lean#L68) · [25](晋中市医疗废物管理条例.lean#L67) · [第 26 条 · 何时开始施行](条文补录001.lean#L235) |
| [晋中市国家湿地公园保护条例](原文/晋中市国家湿地公园保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a83a2e46d27b7) | 26 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L107) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 并列四项任务](条文补录1101.lean#L52) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 6 条 · 并列义务](条文补录401.lean#L106) · [第 7 条 · 并列两项任务](条文补录1101.lean#L65) · [第 8 条 · 条件义务](条文补录401.lean#L119) · [第 9 条 · 条件义务](条文补录401.lean#L132) · [10](晋中市国家湿地公园保护条例.lean#L11) · [第 11 条 · 普遍禁止](条文补录701.lean#L40) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 13 条 · 禁止行为](条文补录001.lean#L248) · [14](晋中市国家湿地公园保护条例.lean#L27) · [第 15 条 · 须事先取得批准](条文补录1301.lean#L39) · [第 16 条 · 数量上限](条文补录101.lean#L49) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L51) · [第 19 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 20 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 22 条 · 责任转致核对](条文补录3301.lean#L82) · [第 23 条 · 罚款区间](数值规则.lean#L50) · [第 24 条 · 罚款区间](条文补录001.lean#L268) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 26 条 · 何时开始施行](条文补录14201.lean#L14) |
| [晋中市地方立法条例](原文/晋中市地方立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 3 条 · 分项义务](条文补录301.lean#L123) · [第 4 条 · 义务](行为规范001.lean#L84) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 6 条 · 义务](行为规范001.lean#L88) · [第 7 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 8 条 · 按项核对可选方式](条文补录9301.lean#L12) · [第 9 条 · 按项核对地方立法事项](条文补录9301.lean#L29) · [第 10 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 义务](行为规范001.lean#L92) · [第 14 条 · 直接负责事项](条文补录801.lean#L116) · [第 15 条 · 制定编制主体](条文补录2201.lean#L12) · [第 16 条 · 报告报送要求](条文补录2401.lean#L11) · [第 17 条 · 阶段义务](条文补录501.lean#L54) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 20 条 · 议程前撤回权核对](条文补录3901.lean#L12) · [第 21 条 · 文件送达要求](条文补录2401.lean#L24) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 派员职责核对](条文补录2801.lean#L13) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L12) · [第 27 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 28 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 29 条 · 过半数](条文补录101.lean#L61) · [第 30 条 · 条件许可行为](条文补录901.lean#L51) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 32 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 33 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 36 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [第 38 条 · 所列节点之后的承办核对](条文补录10601.lean#L12) · [第 39 条 · 单独分句中的选择办理](条文补录16401.lean#L11) · [第 40 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 41 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 42 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 43 条 · 派员职责核对](条文补录2801.lean#L26) · [第 44 条 · 分句条件义务](条文补录601.lean#L66) · [第 45 条 · 条件义务](条文补录401.lean#L171) · [46](晋中市地方立法条例.lean#L13) · [第 47 条 · 会议议程入口核对](条文补录5101.lean#L68) · [第 48 条 · 议程及表决前阶段核对](条文补录5101.lean#L82) · [第 49 条 · 事前授权分支核对](条文补录3701.lean#L40) · [第 50 条 · 会议议程入口核对](条文补录5101.lean#L96) · [第 51 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L12) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 53 条 · 可选办理方式](条文补录3101.lean#L54) · [第 54 条 · 过半数](条文补录101.lean#L76) · [第 55 条 · 阶段义务](条文补录501.lean#L67) · [第 56 条 · 阶段义务](条文补录501.lean#L80) · [第 57 条 · 日数余量](条文补录001.lean#L281) · [第 58 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [第 59 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 60 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 61 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 62 条 · 日数余量](条文补录001.lean#L294) · [第 63 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 64 条 · 登记备案要求](条文补录2401.lean#L37) · [第 65 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 66 条 · 日数余量](条文补录001.lean#L308) · [第 67 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 68 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 69 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 70 条 · 可选办理方式](条文补录3101.lean#L68) · [第 71 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 72 条 · 及时办理](条文补录1201.lean#L52) · [第 73 条 · 条件义务](条文补录401.lean#L184) · [第 74 条 · 未通过议案重新提出](条文补录18601.lean#L9) · [第 75 条 · 条件义务](条文补录401.lean#L197) · [第 76 条 · 义务](行为规范001.lean#L96) · [第 77 条 · 报告报送要求](条文补录2401.lean#L50) · [第 78 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 79 条 · 义务](行为规范001.lean#L100) · [第 80 条 · 何时开始施行](条文补录001.lean#L322) |
| [晋中市城市集中供热条例](原文/晋中市城市集中供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a) | 41 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [第 3 条 · 并列原则核对](条文补录1401.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 7 条 · 分句条件义务](条文补录601.lean#L92) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 9 条 · 规划方案核对](条文补录1401.lean#L52) · [第 10 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 11 条 · 条件义务](条文补录401.lean#L210) · [第 12 条 · 条件义务](条文补录401.lean#L223) · [第 13 条 · 阶段义务](条文补录501.lean#L93) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 可选决策程序](条文补录3101.lean#L82) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 17 条 · 义务](行为规范001.lean#L107) · [18](晋中市城市集中供热条例.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L111) · [第 20 条 · 提前量](条文补录101.lean#L90) · [第 21 条 · 分项禁止](条文补录301.lean#L161) · [第 22 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 23 条 · 文书及材料核对](条文补录3001.lean#L12) · [第 24 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 25 条 · 办理程度核对](条文补录2501.lean#L39) · [第 26 条 · 条件义务](条文补录401.lean#L236) · [第 27 条 · 期限余量](数值规则.lean#L63) · [第 28 条 · 禁止行为与对象同案核对](条文补录7601.lean#L108) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 31 条 · 分项禁止](条文补录301.lean#L182) · [第 32 条 · 条件义务](条文补录401.lean#L249) · [第 33 条 · 按项核对办理规定](条文补录14202.lean#L12) · [第 34 条 · 禁止行为](条文补录001.lean#L335) · [第 35 条 · 并列时效核对](条文补录2301.lean#L26) · [第 36 条 · 责任转致核对](条文补录3301.lean#L110) · [第 37 条 · 罚款区间](条文补录001.lean#L354) · [第 38 条 · 罚款区间](条文补录001.lean#L368) · [第 39 条 · 罚款区间](条文补录001.lean#L382) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 41 条 · 何时开始施行](条文补录001.lean#L395) |
| [晋中市左权县红色文化遗址保护利用条例](原文/晋中市左权县红色文化遗址保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310193059e4bd477d6) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [第 2 条 · 已有规定转致核对](条文补录3301.lean#L124) · [3](晋中市左权县红色文化遗址保护利用条例.lean#L56) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 并列两项任务](条文补录1101.lean#L78) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 7 条 · 职责分工事项](条文补录801.lean#L146) · [第 8 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 9 条 · 列明手段与对应事项核对](条文补录14203.lean#L11) · [第 10 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 11 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [12](晋中市左权县红色文化遗址保护利用条例.lean#L11) · [第 13 条 · 禁止行为](条文补录001.lean#L408) · [第 14 条 · 按项核对办理规定](条文补录14202.lean#L29) · [第 15 条 · 分项义务](条文补录301.lean#L202) · [第 16 条 · 条件义务](条文补录401.lean#L262) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 18 条 · 分句条件禁止](条文补录601.lean#L105) · [第 19 条 · 条件义务](条文补录401.lean#L275) · [第 20 条 · 义务](行为规范001.lean#L118) · [第 21 条 · 义务](行为规范001.lean#L122) · [第 22 条 · 义务](行为规范001.lean#L126) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 24 条 · 阶段义务](条文补录501.lean#L106) · [第 25 条 · 征求职责核对](条文补录2801.lean#L39) · [第 26 条 · 并列三项任务](条文补录1101.lean#L91) · [第 27 条 · 并列两项任务](条文补录1101.lean#L104) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L103) · [29](晋中市左权县红色文化遗址保护利用条例.lean#L30) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 责任转致核对](条文补录3301.lean#L138) · [第 32 条 · 罚款区间](数值规则.lean#L77) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 34 条 · 何时开始施行](条文补录001.lean#L429) |
| [晋中市平遥牛肉保护和发展条例](原文/晋中市平遥牛肉保护和发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb688cad20b70) | 27 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L223) · [第 3 条 · 加强工作](条文补录1701.lean#L51) · [第 4 条 · 直接负责事项](条文补录801.lean#L161) · [第 5 条 · 义务](行为规范001.lean#L133) · [第 6 条 · 并列义务](条文补录401.lean#L288) · [第 7 条 · 支持职责核对](条文补录2801.lean#L52) · [第 8 条 · 层级履行核对](条文补录4701.lean#L58) · [9](晋中市平遥牛肉保护和发展条例.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L137) · [第 11 条 · 鼓励与支持事项](条文补录1501.lean#L40) · [第 12 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L28) · [13](晋中市平遥牛肉保护和发展条例.lean#L29) · [第 14 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 15 条 · 并列三项任务](条文补录1101.lean#L117) · [第 16 条 · 加强工作](条文补录1701.lean#L64) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 19 条 · 义务](行为规范001.lean#L141) · [第 20 条 · 并列三项任务](条文补录1101.lean#L130) · [第 21 条 · 加强工作](条文补录1701.lean#L77) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L116) · [第 23 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 24 条 · 责任转致核对](条文补录3301.lean#L152) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 26 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 27 条 · 何时开始施行](条文补录001.lean#L442) |
| [晋中市扬尘污染防治条例](原文/晋中市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171a64365900a7f) | 36 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域和事项](条文补录301.lean#L240) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 5 条 · 义务](行为规范001.lean#L148) · [第 6 条 · 并列两项任务](条文补录1101.lean#L143) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 分项义务](条文补录301.lean#L256) · [第 9 条 · 直接负责事项](条文补录801.lean#L176) · [第 10 条 · 直接负责事项](条文补录801.lean#L191) · [第 11 条 · 义务](行为规范001.lean#L152) · [第 12 条 · 并列行为核对](条文补录2301.lean#L40) · [13](晋中市扬尘污染防治条例.lean#L11) · [第 14 条 · 分项义务](条文补录301.lean#L277) · [第 15 条 · 分项义务](条文补录301.lean#L294) · [第 16 条 · 前件合读与禁止行为](条文补录15301.lean#L83) · [第 17 条 · 分项义务](条文补录301.lean#L313) · [第 18 条 · 分项义务](条文补录301.lean#L333) · [第 19 条 · 分句条件义务](条文补录601.lean#L118) · [20](晋中市扬尘污染防治条例.lean#L39) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [第 22 条 · 行动优先性核对](条文补录2501.lean#L52) · [第 23 条 · 义务](行为规范001.lean#L156) · [第 24 条 · 分句条件义务](条文补录601.lean#L131) · [第 25 条 · 义务](行为规范001.lean#L160) · [第 26 条 · 并列义务](条文补录401.lean#L314) · [第 27 条 · 层级履行核对](条文补录4701.lean#L73) · [第 28 条 · 责任转致核对](条文补录3301.lean#L166) · [第 29 条 · 罚款区间](条文补录001.lean#L455) · [第 30 条 · 罚款区间](条文补录001.lean#L468) · [第 31 条 · 责令事项核对](条文补录2601.lean#L12) · [第 32 条 · 罚款区间](数值规则.lean#L90) · [第 33 条 · 罚款区间](条文补录001.lean#L482) · [第 34 条 · 罚款区间](条文补录001.lean#L495) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 36 条 · 何时开始施行](条文补录001.lean#L508) |
| [晋中市文明行为促进条例](原文/晋中市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106735505786c) | 48 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L352) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 并列原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 职责分工事项](条文补录801.lean#L206) · [第 6 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 7 条 · 结合情形核对](条文补录2701.lean#L38) · [第 8 条 · 义务](行为规范001.lean#L167) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 10 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L46) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 12 条 · 分句条件义务](条文补录601.lean#L144) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L44) · [14](晋中市文明行为促进条例.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 21 条 · 单独分句中的禁止行为](条文补录16401.lean#L29) · [第 22 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 23 条 · 禁止行为与对象同案核对](条文补录7601.lean#L140) · [24](晋中市文明行为促进条例.lean#L30) · [第 25 条 · 并列两项任务](条文补录1101.lean#L156) · [第 26 条 · 制定文件](条文补录1601.lean#L129) · [第 27 条 · 义务](行为规范001.lean#L171) · [第 28 条 · 义务](行为规范001.lean#L175) · [第 29 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L179) · [第 31 条 · 义务](行为规范001.lean#L183) · [第 32 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 33 条 · 义务](行为规范001.lean#L187) · [第 34 条 · 组织与个人的权利适用及行使](条文补录25401.lean#L9) · [第 35 条 · 责任转致核对](条文补录3301.lean#L180) · [第 36 条 · 罚款区间](条文补录001.lean#L521) · [第 37 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 38 条 · 罚款区间](条文补录001.lean#L535) · [第 39 条 · 罚款区间](条文补录001.lean#L548) · [第 40 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L29) · [第 41 条 · 罚款区间](条文补录001.lean#L563) · [第 42 条 · 罚款区间](条文补录001.lean#L577) · [第 43 条 · 罚款区间](条文补录001.lean#L591) · [第 44 条 · 罚款区间](数值规则.lean#L103) · [第 45 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L47) · [第 46 条 · 罚款区间](条文补录001.lean#L604) · [第 47 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 48 条 · 何时开始施行](条文补录001.lean#L617) |
| [晋中市极端天气应对条例](原文/晋中市极端天气应对条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bcb1e8e7729e) | 20 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L368) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 6 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 7 条 · 依规办理核对](条文补录3801.lean#L26) · [8](晋中市极端天气应对条例.lean#L11) · [第 9 条 · 分项义务](条文补录301.lean#L385) · [第 10 条 · 并列两项任务](条文补录1101.lean#L169) · [第 11 条 · 普遍禁止](条文补录701.lean#L66) · [第 12 条 · 并列两项任务](条文补录1101.lean#L182) · [第 13 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 16 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [17](晋中市极端天气应对条例.lean#L36) · [第 18 条 · 及时办理](条文补录1201.lean#L65) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L104) · [20](施行日期.lean#L1) |
| [晋中市海绵城市建设管理条例](原文/晋中市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a6fb59717d9) | 21 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L407) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 5 条 · 直接负责事项](条文补录801.lean#L221) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 义务](行为规范001.lean#L194) · [第 8 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [9](晋中市海绵城市建设管理条例.lean#L11) · [第 10 条 · 条件下的两项义务](条文补录601.lean#L157) · [第 11 条 · 分项义务](条文补录301.lean#L424) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [13](晋中市海绵城市建设管理条例.lean#L27) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 15 条 · 阶段义务](条文补录501.lean#L119) · [第 16 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 17 条 · 义务](行为规范001.lean#L198) · [第 18 条 · 义务](行为规范001.lean#L202) · [第 19 条 · 禁止](行为规范001.lean#L206) · [第 20 条 · 责任转致核对](条文补录3301.lean#L194) · [第 21 条 · 何时开始施行](条文补录001.lean#L630) |
| [晋中市燃煤污染防治条例](原文/晋中市燃煤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbdd00d66ddd) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L27) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 职责分工事项](条文补录801.lean#L236) · [第 5 条 · 行动合法性核对](条文补录2501.lean#L78) · [第 6 条 · 义务](行为规范001.lean#L213) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 并列行为核对](条文补录2301.lean#L54) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 10 条 · 分句条件义务](条文补录601.lean#L183) · [第 11 条 · 义务](行为规范001.lean#L217) · [第 12 条 · 义务](行为规范001.lean#L221) · [13](晋中市燃煤污染防治条例.lean#L11) · [第 14 条 · 禁止分支的明文例外](条文补录15001.lean#L12) · [第 15 条 · 期限余量](数值规则.lean#L116) · [第 16 条 · 鼓励事项](条文补录1501.lean#L54) · [第 17 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 18 条 · 社会公开](条文补录1201.lean#L78) · [第 19 条 · 并列四项任务](条文补录1101.lean#L195) · [第 20 条 · 并列义务](条文补录401.lean#L327) · [第 21 条 · 普遍禁止](条文补录701.lean#L92) · [第 22 条 · 鼓励事项](条文补录1501.lean#L68) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 24 条 · 明示途径核对](条文补录2701.lean#L51) · [第 25 条 · 义务](行为规范001.lean#L225) · [第 26 条 · 法律法规转致](条文补录1001.lean#L117) · [第 27 条 · 倍数罚款](条文补录101.lean#L109) · [28](晋中市燃煤污染防治条例.lean#L40) · [第 29 条 · 限期指令核对](条文补录2601.lean#L26) · [第 30 条 · 倍数罚款](条文补录101.lean#L123) · [第 31 条 · 罚款区间](条文补录001.lean#L643) · [第 32 条 · 罚款区间](条文补录001.lean#L656) · [第 33 条 · 罚款区间](条文补录001.lean#L669) · [第 34 条 · 罚款区间](条文补录001.lean#L683) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 37 条 · 何时开始施行](条文补录001.lean#L696) |
| [晋中市生活垃圾分类管理条例](原文/晋中市生活垃圾分类管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196ad97a00c04fa) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L444) · [第 3 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 5 条 · 直接负责事项](条文补录801.lean#L251) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 7 条 · 村居委员会职责](条文补录701.lean#L105) · [8](晋中市生活垃圾分类管理条例.lean#L42) · [第 9 条 · 义务](行为规范001.lean#L232) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 12 条 · 决定审批主体](条文补录2201.lean#L25) · [第 13 条 · 按引导语核对前两项义务](条文补录16301.lean#L62) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 15 条 · 按项核对办理规定](条文补录14202.lean#L46) · [第 16 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L11) · [17](晋中市生活垃圾分类管理条例.lean#L11) · [第 18 条 · 分项义务](条文补录301.lean#L461) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 20 条 · 鼓励事项](条文补录1501.lean#L82) · [第 21 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 22 条 · 建立与健全事项](条文补录1601.lean#L181) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 24 条 · 义务](行为规范001.lean#L236) · [第 25 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 26 条 · 会同办理](条文补录1201.lean#L91) · [第 27 条 · 主体权利行使](条文补录901.lean#L64) · [第 28 条 · 责任转致核对](条文补录3301.lean#L208) · [第 29 条 · 罚款区间](条文补录001.lean#L709) · [第 30 条 · 罚款区间](数值规则.lean#L130) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 33 条 · 何时开始施行](条文补录001.lean#L722) |
| [晋中市电动自行车管理条例](原文/晋中市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L483) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 5 条 · 直接负责事项](条文补录801.lean#L266) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 7 条 · 鼓励事项](条文补录1501.lean#L96) · [第 8 条 · 标准规范核对](条文补录1401.lean#L78) · [第 9 条 · 分项禁止](条文补录301.lean#L499) · [第 10 条 · 期限余量](数值规则.lean#L143) · [第 11 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 12 条 · 工作日数余量](条文补录001.lean#L735) · [13](晋中市电动自行车管理条例.lean#L11) · [第 14 条 · 条件义务](条文补录401.lean#L340) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 17 条 · 年满周岁](条文补录101.lean#L137) · [第 18 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 19 条 · 禁止行为](条文补录001.lean#L748) · [第 20 条 · 年满周岁](条文补录101.lean#L154) · [21](晋中市电动自行车管理条例.lean#L35) · [第 22 条 · 禁止行为](条文补录001.lean#L772) · [第 23 条 · 责任转致核对](条文补录3301.lean#L222) · [第 24 条 · 前件和对应事项之事实前提](条文补录19501.lean#L44) · [第 25 条 · 任一情形](条文补录001.lean#L789) · [第 26 条 · 任一情形](条文补录001.lean#L804) · [第 27 条 · 任一情形](条文补录001.lean#L820) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 29 条 · 何时开始施行](条文补录14201.lean#L28) |
| [晋中市电梯安全条例](原文/晋中市电梯安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cce699732132a) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 4 条 · 直接负责事项](条文补录801.lean#L281) · [第 5 条 · 义务](行为规范001.lean#L243) · [第 6 条 · 鼓励事项](条文补录1501.lean#L110) · [第 7 条 · 社会公开](条文补录1201.lean#L104) · [第 8 条 · 加强工作](条文补录1701.lean#L90) · [第 9 条 · 义务](行为规范001.lean#L247) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 11 条 · 标准规范核对](条文补录1401.lean#L91) · [第 12 条 · 数量下限](条文补录101.lean#L167) · [第 13 条 · 并列两项任务](条文补录1101.lean#L208) · [第 14 条 · 日数余量](条文补录001.lean#L835) · [第 15 条 · 规定要求核对](条文补录1401.lean#L104) · [16](晋中市电梯安全条例.lean#L11) · [第 17 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L196) · [第 19 条 · 日数余量](条文补录001.lean#L850) · [第 20 条 · 办理管理主体](条文补录2201.lean#L38) · [第 21 条 · 分项禁止](条文补录301.lean#L518) · [第 22 条 · 日数余量](条文补录001.lean#L864) · [第 23 条 · 条件义务](条文补录401.lean#L353) · [第 24 条 · 数量上限](条文补录101.lean#L180) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L96) · [第 27 条 · 义务](行为规范001.lean#L251) · [第 28 条 · 及时办理](条文补录1201.lean#L117) · [第 29 条 · 并列义务](条文补录401.lean#L366) · [第 30 条 · 列举情形之一](条文补录301.lean#L544) · [第 31 条 · 义务](行为规范001.lean#L255) · [32](晋中市电梯安全条例.lean#L37) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 34 条 · 立即办理](条文补录1201.lean#L143) · [第 35 条 · 层级履行核对](条文补录4701.lean#L88) · [第 36 条 · 责任转致核对](条文补录3301.lean#L236) · [第 37 条 · 罚款区间](数值规则.lean#L158) · [第 38 条 · 罚款区间](条文补录001.lean#L878) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 40 条 · 何时开始施行](条文补录001.lean#L891) |
| [晋中市禁止燃放烟花爆竹规定](原文/晋中市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171527187821476) | 19 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [2](晋中市禁止燃放烟花爆竹规定.lean#L70) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [4](晋中市禁止燃放烟花爆竹规定.lean#L82) · [5](晋中市禁止燃放烟花爆竹规定.lean#L94) · [第 6 条 · 及时办理](条文补录1201.lean#L156) · [7](晋中市禁止燃放烟花爆竹规定.lean#L120) · [8](晋中市禁止燃放烟花爆竹规定.lean#L11) · [9](晋中市禁止燃放烟花爆竹规定.lean#L138) · [10](晋中市禁止燃放烟花爆竹规定.lean#L38) · [第 11 条 · 条件义务](条文补录401.lean#L379) · [第 12 条 · 责任转致核对](条文补录3301.lean#L250) · [第 13 条 · 罚款区间](数值规则.lean#L171) · [第 14 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 15 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 16 条 · 前件和对应事项之事实前提](条文补录19501.lean#L62) · [第 17 条 · 罚款区间](条文补录001.lean#L904) · [第 18 条 · 行使选择权的主体范围](条文补录27201.lean#L9) · [第 19 条 · 何时开始施行](条文补录14401.lean#L14) |
| [晋中市集中式饮用水水源地保护条例](原文/晋中市集中式饮用水水源地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101940748f1ef286e) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 加强工作](条文补录1701.lean#L103) · [第 5 条 · 直接负责事项](条文补录801.lean#L296) · [第 6 条 · 并列三项任务](条文补录1101.lean#L221) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 8 条 · 根据实际情况办理](条文补录1801.lean#L51) · [第 9 条 · 层级履行核对](条文补录4701.lean#L103) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 11 条 · 制定编制主体](条文补录2201.lean#L51) · [12](晋中市集中式饮用水水源地保护条例.lean#L11) · [第 13 条 · 普遍禁止](条文补录701.lean#L157) · [第 14 条 · 禁止行为](条文补录001.lean#L917) · [第 15 条 · 分项禁止](条文补录301.lean#L564) · [第 16 条 · 分项禁止](条文补录301.lean#L590) · [17](晋中市集中式饮用水水源地保护条例.lean#L30) · [第 18 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L28) · [第 19 条 · 并列两项任务](条文补录1101.lean#L234) · [第 20 条 · 层级履行核对](条文补录4701.lean#L118) · [第 21 条 · 加强工作](条文补录1701.lean#L116) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 24 条 · 并列义务](条文补录401.lean#L392) · [第 25 条 · 立即办理](条文补录1201.lean#L169) · [第 26 条 · 义务](行为规范001.lean#L262) · [第 27 条 · 责任转致核对](条文补录3301.lean#L264) · [第 28 条 · 罚款区间](数值规则.lean#L184) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 30 条 · 何时开始施行](条文补录001.lean#L940) |
| [晋中市餐厨废弃物管理条例](原文/晋中市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169db78f8966f0a) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [3](晋中市餐厨废弃物管理条例.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L311) · [第 6 条 · 义务](行为规范001.lean#L269) · [第 7 条 · 义务](行为规范001.lean#L273) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 鼓励事项](条文补录1501.lean#L124) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 11 条 · 分项义务](条文补录301.lean#L611) · [第 12 条 · 并列义务](条文补录401.lean#L405) · [第 13 条 · 全部条件](条文补录001.lean#L953) · [第 14 条 · 分项义务](条文补录301.lean#L635) · [第 15 条 · 全部条件](条文补录001.lean#L971) · [第 16 条 · 分项义务](条文补录301.lean#L660) · [17](晋中市餐厨废弃物管理条例.lean#L27) · [第 18 条 · 义务](行为规范001.lean#L277) · [第 19 条 · 清单许可适用](条文补录2001.lean#L27) · [第 20 条 · 提前量](条文补录101.lean#L203) · [第 21 条 · 义务](行为规范001.lean#L281) · [第 22 条 · 及时办理](条文补录1201.lean#L182) · [第 23 条 · 罚款区间](数值规则.lean#L198) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 25 条 · 任一情形](条文补录001.lean#L990) · [第 26 条 · 任一情形](条文补录001.lean#L1009) · [第 27 条 · 任一情形](条文补录001.lean#L1028) · [第 28 条 · 法律法规转致](条文补录1001.lean#L221) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L234) · [30](晋中市餐厨废弃物管理条例.lean#L58) · [第 31 条 · 何时开始施行](条文补录001.lean#L1044) |
| [晋中市餐饮服务从业人员佩戴口罩规定](原文/晋中市餐饮服务从业人员佩戴口罩规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c26307d63e1) | 8 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域和事项](条文补录301.lean#L681) · [第 3 条 · 并列行为核对](条文补录2301.lean#L68) · [第 4 条 · 直接负责事项](条文补录801.lean#L326) · [第 5 条 · 义务](行为规范001.lean#L288) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 7 条 · 罚款区间](数值规则.lean#L211) · [第 8 条 · 何时开始施行](条文补录001.lean#L1057) |
| [晋中市云竹湖保护条例](原文/晋中市云竹湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024faf01860ad5e9f23653) | 待核 | [原文第 107 行](原文/晋中市云竹湖保护条例.md?plain=1#L107) · [节选 · 行为要求](条文节选.lean#L8) |
| [晋中市城市居民二次供水管理条例](原文/晋中市城市居民二次供水管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d075bf1687808) | 待核 | [原文第 36 行](原文/晋中市城市居民二次供水管理条例.md?plain=1#L36) · [节选 · 适用范围](条文节选.lean#L33) |
| [晋中市城市建筑垃圾管理条例](原文/晋中市城市建筑垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd98341018046144e4b267f) | 待核 | [原文第 33 行](原文/晋中市城市建筑垃圾管理条例.md?plain=1#L33) · [节选 · 适用范围](条文节选.lean#L53) |
| [晋中市太谷传统医药国家级非物质文化遗产保护条例](原文/晋中市太谷传统医药国家级非物质文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc2742e114c7) | 待核 | [原文第 86 行](原文/晋中市太谷传统医药国家级非物质文化遗产保护条例.md?plain=1#L86) · [节选 · 行为要求](条文节选.lean#L73) |
| [晋中市漳河流域生态保护与修复条例](原文/晋中市漳河流域生态保护与修复条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181844230ec0185295316b67e79) | 待核 | [原文第 31 行](原文/晋中市漳河流域生态保护与修复条例.md?plain=1#L31) · [节选 · 适用范围](条文节选.lean#L98) |
| [晋中市静升古镇保护条例](原文/晋中市静升古镇保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fc1f87a7147e) | 待核 | [原文第 134 行](原文/晋中市静升古镇保护条例.md?plain=1#L134) · [节选 · 禁止](条文节选.lean#L118) |

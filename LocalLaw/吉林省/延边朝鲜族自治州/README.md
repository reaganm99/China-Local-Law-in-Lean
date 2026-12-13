# 延边朝鲜族自治州地方性法规

[返回吉林省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 5 件**　共归档 5 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 228 / 228 个可计条号，其中 223 条涉及具体规则，另有 5 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [延边朝鲜族自治州养犬管理条例](https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054)

索引公布日 2020-12-18，施行日 2021-03-01。

> 第八条　任何单位和个人对于违法养犬行为，有权进行投诉和举报。
> 城市管理行政执法部门应当向社会公布信箱、电子邮箱和电话等投诉和举报渠道。对接到的投诉和举报，及时登记，并按照职责交由相关部门或者机构处理。相关部门或者机构应当在接到投诉和举报后十个工作日内，将处理情况告知投诉人或者举报人。

[第 8 条 · 第二款处理情况告知 · 查看 Lean 形式化](延边朝鲜族自治州养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款处理情况告知。有关部门或者机构收到违法养犬投诉或者举报后，应当在十个工作日内将处理情况告知投诉人或者举报人。 -/
def dogComplaintNoticeTimely (notified : Bool) (workingDays : Nat) : Bool :=
  notified && decide (workingDays ≤ 10)

theorem noticeOnTenthWorkingDay : dogComplaintNoticeTimely true 10 = true := by
  decide

example : dogComplaintNoticeTimely true 9 = true := by decide
example : dogComplaintNoticeTimely true 11 = false := by decide
example : dogComplaintNoticeTimely false 2 = false := by decide
```

</details>

> 第九条　养犬人应当对其饲养的犬只做好狂犬病免疫等防疫工作。养犬人应当在犬只出生满三个月或者犬只狂犬病免疫有效期届满前到犬只免疫机构为犬只接种兽用狂犬病疫苗，并领取农业农村部门制发的犬只免疫证明。

[第 9 条 · 第二句犬只免疫证明子句 · 查看 Lean 形式化](延边朝鲜族自治州养犬管理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二句犬只免疫证明子句。养犬人应领取农业农村部门制发的犬只免疫证明；单独检查证明的制发机关。 -/
inductive CertificateIssuer where
  | agricultureAndRuralAffairs
  | other
  deriving DecidableEq

def satisfiesCertificateRequirement (received : Bool) (issuer : CertificateIssuer) : Bool :=
  received && decide (issuer = .agricultureAndRuralAffairs)

theorem otherIssuerDoesNotSatisfy (received : Bool) :
    satisfiesCertificateRequirement received .other = false := by
  cases received <;> decide

example : satisfiesCertificateRequirement true .agricultureAndRuralAffairs = true := by decide
example : satisfiesCertificateRequirement false .agricultureAndRuralAffairs = false := by decide
```

</details>

> 第十九条　禁止携带犬只进入办公楼、学校、医院、体育场馆、博物馆、图书馆，电影院、KTV等文化娱乐场所，候车（机、船）室、餐饮场所、商场、宾馆等场所或者乘坐公共交通工具。
> 前款规定以外的公园、广场、公厕等其他场所的管理单位或者管理者可以决定其管理场所是否允许携带犬只进入。禁止犬只进入的，应当设置明显的禁入标识。

[第 19 条 · 第二款禁入标识 · 查看 Lean 形式化](延边朝鲜族自治州养犬管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款禁入标识。第一款规定以外的场所，管理单位或者管理者决定禁止携犬进入的，应当设置明显禁入标识。 -/
def dogBanSignRequired (outsideFirstParagraph managerBansDogs : Bool) : Bool :=
  outsideFirstParagraph && managerBansDogs

theorem managerBanRequiresSign : dogBanSignRequired true true = true := by
  decide

example : dogBanSignRequired true true = true := by decide
example : dogBanSignRequired true false = false := by decide
example : dogBanSignRequired false true = false := by decide
```

</details>

> 第三十七条　本条例自2021年3月1日起施行。

[第 37 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20210301 day

theorem boundary : ¬ started 20210228 ∧ started 20210301 := by
  unfold started reached
  decide

example (a b : Nat) (ha : started a) (hab : a ≤ b) : started b :=
  reached_later ha hab
```

</details>

### [延边朝鲜族自治州城市管理条例](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第六条　供水、供热、供电、供气、邮政、通信、有线电视、公共交通等服务单位应当保证经营服务范围内设备和设施的正常运行和安全整洁，配合做好城市管理工作。
> 物业服务单位和社区居民委员会有权对所辖住宅小区范围内违反城市管理规定的行为进行劝阻；劝阻无效的，应当及时报告并协助城市管理部门或者相关部门依法查处。

[第 6 条 · 住宅小区内劝阻无效后的处置 · 查看 Lean 形式化](延边朝鲜族自治州城市管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 住宅小区内劝阻无效后的处置。物业服务单位或社区居民委员会对所辖小区的城市管理违规行为劝阻无效后应及时报告并协助查处 -/
def reportAndAssistRequired (responsibleBody localViolation dissuasionFailed : Bool) : Bool :=
  responsibleBody && localViolation && dissuasionFailed

theorem article6_successfulDissuasion (responsibleBody localViolation : Bool) :
    reportAndAssistRequired responsibleBody localViolation false = false := by
  simp [reportAndAssistRequired]

example : reportAndAssistRequired true true true = true := by decide
example : reportAndAssistRequired true true false = false := by decide
```

</details>

> 第十一条　户外广告、牌匾设施（含电子屏）应当符合城市市容专业规划；尚未制定规划的，应当符合当地城市管理部门规定的位置、体量、数量等要求。
> 设置大型户外广告牌必须征得城市管理部门同意后，按照有关规定办理审批手续。
> 户外广告、牌匾设施应当按照《延边朝鲜族自治州朝鲜语言文字工作条例》规定，使用规范汉字和朝鲜文字。
> 户外广告、牌匾设置者应当加强日常维护，对破损、脱色、字体残缺等影响市容或者危及公共安全的广告牌匾，及时维修或者更新；到期、废弃的，应当及时拆除。

[第 11 条 · 户外广告和牌匾的规划符合性 · 查看 Lean 形式化](延边朝鲜族自治州城市管理条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 户外广告和牌匾的规划符合性。已有市容专业规划的按规划判断，尚未制定规划的按城市管理部门的相关要求判断 -/
def advertisingMeetsPlanningRule (hasPlan meetsPlan meetsDepartmentRequirements : Bool) : Bool :=
  if hasPlan then meetsPlan else meetsDepartmentRequirements

theorem article11_advertisingPlanApplies (meetsPlan meetsDepartmentRequirements : Bool) :
    advertisingMeetsPlanningRule true meetsPlan meetsDepartmentRequirements = meetsPlan := rfl

example : advertisingMeetsPlanningRule false false true = true := by decide
example : advertisingMeetsPlanningRule true false true = false := by decide
```

</details>

> 第十八条　任何单位和个人不得擅自占用城镇绿地或者改变国土空间规划用途。因建设或者其他特殊需要临时占用城镇绿地的，须经国土空间规划主管部门同意，并按照有关规定办理临时用地手续；临时占用结束后，应当在规定期限内恢复原状，造成损失的，应当予以补偿。

[第 18 条 · 城镇绿地临时占用 · 查看 Lean 形式化](延边朝鲜族自治州城市管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 城镇绿地临时占用。建设或其他特殊需要、规划主管部门同意和依规定办理临时用地手续是临时占用的条件 -/
def greenSpaceTemporaryUsePermitted (specialNeed planningConsent landProcedures : Bool) : Bool :=
  specialNeed && planningConsent && landProcedures

theorem article18_proceduresRequired (specialNeed planningConsent : Bool) :
    greenSpaceTemporaryUsePermitted specialNeed planningConsent false = false := by
  simp [greenSpaceTemporaryUsePermitted]

example : greenSpaceTemporaryUsePermitted true true true = true := by decide
example : greenSpaceTemporaryUsePermitted true true false = false := by decide
```

</details>

> 第二十五条　机动车、非机动车应当在规定地点有序停放，不得妨碍其他车辆和行人通行。
> 禁止在城市道路或者其他公共场所停放废弃机动车。
> 有下列情形之一的，可以视为废弃机动车：
> （一）经认定为报废的；
> （二）经认定为无主的；
> （三）其他可以认定为废弃机动车的情形。

[第 25 条 · 公共场所废弃机动车停放 · 查看 Lean 形式化](延边朝鲜族自治州城市管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共场所废弃机动车停放。公共道路或其他公共场所停放已经认定报废、无主或符合其他可认定废弃情形的机动车，触发本款禁止规则 -/
def abandonedParkingProhibited (publicPlace scrapped ownerless otherGround : Bool) : Bool :=
  publicPlace && (scrapped || ownerless || otherGround)

theorem article25_ownerlessVehicle (scrapped otherGround : Bool) :
    abandonedParkingProhibited true scrapped true otherGround = true := by
  simp [abandonedParkingProhibited]

example : abandonedParkingProhibited true false true false = true := by decide
example : abandonedParkingProhibited true false false false = false := by decide
example : abandonedParkingProhibited false true false false = false := by decide
```

</details>

### [延边朝鲜族自治州安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9)

索引公布日 2023-04-20，施行日 2023-04-20。

> 第十条　生产经营单位的工会依法组织职工参加本单位安全生产工作的民主管理和民主监督，维护职工在安全生产方面的合法权益。生产经营单位制定或者修改安全生产管理制度、作出有关安全生产的决定，应当听取工会的意见。

[第 10 条 · 第十条第二句 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十条第二句。生产经营单位制定或修改安全生产管理制度、作出有关决定时，应听取工会意见 -/
def requiresUnionInput (adoptsRules revisesRules makesSafetyDecision : Bool) : Bool :=
  adoptsRules || revisesRules || makesSafetyDecision

theorem revisionRequiresUnionInput (adoptsRules makesSafetyDecision : Bool) :
    requiresUnionInput adoptsRules true makesSafetyDecision = true := by
  cases adoptsRules <;> rfl

example : requiresUnionInput false false true = true := rfl
example : requiresUnionInput false false false = false := rfl
```

</details>

> 第十一条　州、县（市）人民政府及其有关部门对在改善安全生产条件、防止或者减少生产安全事故、参加抢险救护、应急处置等安全生产工作中取得显著成绩的单位和个人，按照有关规定给予表彰或者奖励。

[第 11 条 · 安全生产工作的表彰奖励 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 安全生产工作的表彰奖励。由州、县（市）人民政府及其有关部门，对在安全生产工作中取得显著成绩的单位和个人，按照有关规定给予表彰或奖励。 -/
inductive AwardAuthority where
  | prefectureGovernment
  | countyOrCityGovernment
  | relevantDepartmentAtEitherLevel
  | other

inductive Candidate where
  | organization
  | individual
  | other

def triggersRecognition (authority : AwardAuthority) (candidate : Candidate)
    (safetyProductionWork distinguished : Bool) : Bool :=
  match authority, candidate with
  | .other, _ | _, .other => false
  | _, _ => safetyProductionWork && distinguished

theorem noRecognitionTriggerWithoutDistinction (authority : AwardAuthority)
    (candidate : Candidate) (safetyProductionWork : Bool) :
    triggersRecognition authority candidate safetyProductionWork false = false := by
  cases authority <;> cases candidate <;> cases safetyProductionWork <;> decide

example : triggersRecognition .countyOrCityGovernment .individual true true = true := by decide
example : triggersRecognition .other .organization true true = false := by decide
```

</details>

> 第二十三条　危险化学品应当储存在专用仓库、专用场地或者专用储存室内，并由专人负责管理；剧毒化学品以及储存数量构成重大危险源的其他危险化学品，应当在专用仓库内单独存放，并实行双人收发、双人保管制度。
> 危险化学品商店内只能存放民用小包装的危险化学品。

[第 23 条 · 第一款专人管理子句 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款专人管理子句。危险化学品应由专人负责管理；单独检查是否指定负责管理的人员。 -/
def meetsAssignedManagerRequirement (hazardousChemical assignedManager : Bool) : Bool :=
  !hazardousChemical || assignedManager

theorem hazardousChemicalsWithoutManagerFail :
    meetsAssignedManagerRequirement true false = false := by decide

example : meetsAssignedManagerRequirement true true = true := by decide
example : meetsAssignedManagerRequirement true false = false := by decide
```

</details>

> 第三十二条　负有安全生产监督管理职责的部门应当按照国家有关规定建立举报奖励制度，并向社会公布。
> 任何单位或者个人对事故隐患、安全生产违法行为可以向负有安全生产监督管理职责的部门报告、举报。收到报告、举报的部门应当及时组织核查，并依法处理。
> 州、县（市）人民政府及其有关部门对报告重大事故隐患或者举报安全生产违法行为的有功人员，按照国家有关规定给予奖励。

[第 32 条 · 第三十二条第三款 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十二条第三款。奖励规定适用于报告重大事故隐患或举报安全生产违法行为的有功人员 -/
def inRewardScope (meritorious reportsMajorHazard reportsViolation : Bool) : Bool :=
  meritorious && (reportsMajorHazard || reportsViolation)

theorem meritoriousReportsMeetScope (reportsMajorHazard reportsViolation : Bool) :
    inRewardScope true reportsMajorHazard reportsViolation =
      (reportsMajorHazard || reportsViolation) := rfl

example : inRewardScope true false true = true := rfl
example : inRewardScope false true true = false := rfl
```

</details>

> 第三十四条　负有安全生产监督管理职责的部门在履行安全生产监督管理职责中，对涉及的专业技术问题，可以向社会专业组织等第三方购买专业技术服务。
> 州、县（市）人民政府将购买第三方服务的相关费用列入本级地方政府财政预算。

[第 34 条 · 第三十四条 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三十四条。在履行监管职责中涉及专业技术问题时，可以向第三方购买专业技术服务 -/
def mayPurchaseTechnicalService (performingOversight hasTechnicalIssue : Bool) : Bool :=
  performingOversight && hasTechnicalIssue

theorem purchaseRequiresTechnicalIssue (hasTechnicalIssue : Bool) :
    mayPurchaseTechnicalService true hasTechnicalIssue = hasTechnicalIssue := rfl

example : mayPurchaseTechnicalService true true = true := rfl
example : mayPurchaseTechnicalService false true = false := rfl
```

</details>

> 第四十五条　承担安全评价、认证、检测、检验职责的机构，出具失实报告的，责令停业整顿，并处三万元以上十万元以下的罚款；给他人造成损害的，依法承担赔偿责任。
> 承担安全评价、认证、检测、检验职责的机构租借资质、挂靠、出具虚假报告的，没收违法所得；违法所得在十万元以上的，并处违法所得二倍以上五倍以下的罚款，没有违法所得或者违法所得不足十万元的，单处或者并处十万元以上二十万元以下的罚款；对其直接负责的主管人员和其他直接责任人员处五万元以上十万元以下的罚款；给他人造成损害的，与生产经营单位承担连带赔偿责任；构成犯罪的，依照刑法有关规定追究刑事责任。
> 对有前款违法行为的机构及其直接责任人员，吊销其相应资质和资格，五年内不得从事安全评价、认证、检测、检验等工作；情节严重的，实行终身行业和职业禁入。

[第 45 条 · 第四十五条第二款罚款区间 · 查看 Lean 形式化](延边朝鲜族自治州安全生产条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第四十五条第二款罚款区间。仅抽取租借资质、挂靠或出具虚假报告时以违法所得为基准划分的两档罚款区间 -/
def institutionalFineRange (proceedsYuan : Nat) : Nat × Nat :=
  if proceedsYuan < 100000 then (100000, 200000)
  else (2 * proceedsYuan, 5 * proceedsYuan)

theorem penaltyRangeAtThreshold :
    institutionalFineRange 100000 = (200000, 500000) := by decide

example : institutionalFineRange 0 = (100000, 200000) := by decide
example : institutionalFineRange 99999 ≠ (199998, 499995) := by decide
```

</details>

### [延边朝鲜族自治州文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d)

索引公布日 2021-12-10，施行日 2021-12-10。

> 第十五条　公民应当保护生态环境，自觉遵守下列规定：
> （一）不违反规定焚烧垃圾、秸秆、杂草；
> （二）不违反规定燃放烟花爆竹；
> （三）不在禁止区域内露天烧烤；
> （四）不破坏野生动植物资源，不随意进入野生动物栖息地和各类自然保护区；
> （五）不向江河、湖泊、水库、池塘等水体倾倒污染物；
> （六）其他相关规定。

[第 15 条 · 禁止区域露天烧烤 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止区域露天烧烤。在禁止区域露天烧烤触发本条第三项禁止，禁止区域的认定作为外部事实 -/
def outdoorBarbecueProhibited (barbecue outdoors prohibitedArea : Bool) : Bool :=
  barbecue && outdoors && prohibitedArea

theorem indoorBarbecueOutsideClause (barbecue prohibitedArea : Bool) :
    outdoorBarbecueProhibited barbecue false prohibitedArea = false := by
  simp [outdoorBarbecueProhibited]

example : outdoorBarbecueProhibited true true true = true := by decide
example : outdoorBarbecueProhibited true true false = false := by decide
```

</details>

> 第十六条　公民应当维护社区文明，自觉遵守下列规定：
> （一）不挤占公共空间、应急出口、消防通道和无障碍设施；
> （二）不私搭乱建；
> （三）从事娱乐、健身、装修等活动时，符合国家规定的环境噪声排放标准，不干扰他人的正常生活；
> （四）不乱停乱放车辆，不违反规定为电动车充电；
> （五）不违反规定饲养畜禽、宠物、大型或者烈性犬只，携犬出户采取犬绳牵犬等安全措施，即时清除犬只粪便；
> （六）不在小区公共区域种植农作物；
> （七）其他相关规定。

[第 16 条 · 社区娱乐、健身和装修等活动的噪声要求 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社区娱乐、健身和装修等活动的噪声要求。从事所列活动须同时符合国家环境噪声排放标准且不干扰他人正常生活，标准符合情况作为外部事实 -/
def communityNoiseRuleSatisfied
    (coveredActivity meetsNationalStandard disruptsNormalLife : Bool) : Bool :=
  !coveredActivity || (meetsNationalStandard && !disruptsNormalLife)

theorem disturbanceViolatesNoiseRule (meetsNationalStandard : Bool) :
    communityNoiseRuleSatisfied true meetsNationalStandard true = false := by
  simp [communityNoiseRuleSatisfied]

example : communityNoiseRuleSatisfied true true false = true := by decide
example : communityNoiseRuleSatisfied true false false = false := by decide
```

</details>

> 第二十五条　鼓励无偿献血，自愿捐献造血干细胞、人体器官（组织），依法保障捐献者的合法权益。

[第 25 条 · 捐献倡导及捐献者权益保障 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 捐献倡导及捐献者权益保障。区分无偿献血、造血干细胞自愿捐献和人体器官（组织）自愿捐献，另登记依法保障捐献者合法权益。 -/
inductive DonationKind where
  | blood
  | hematopoieticStemCells
  | organOrTissue

def encouragesDonation (kind : DonationKind) (unpaid voluntary : Bool) : Bool :=
  match kind with
  | .blood => unpaid
  | .hematopoieticStemCells | .organOrTissue => voluntary

def triggersLawfulDonorRightsProtection (donor rightRecognizedByLaw : Bool) : Bool :=
  donor && rightRecognizedByLaw

theorem involuntaryOrganDonationNotEncouraged (unpaid : Bool) :
    encouragesDonation .organOrTissue unpaid false = false := by
  cases unpaid <;> decide

example : encouragesDonation .blood true true = true := by decide
example : encouragesDonation .organOrTissue true false = false := by decide
example : triggersLawfulDonorRightsProtection true true = true := by decide
example : triggersLawfulDonorRightsProtection true false = false := by decide
```

</details>

> 第二十七条　倡导为他人提供必要的帮助或者救助，鼓励具备急救技能的公民，对需要急救的人员实施紧急现场救护。

[第 27 条 · 为他人提供必要帮助或者救助的倡导 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 为他人提供必要帮助或者救助的倡导。为他人提供必要的帮助或者救助受倡导；单独区分必要性、行为类别和受助对象。 -/
inductive AssistanceKind where
  | help
  | rescue
  | other

def advocatesAssistance (kind : AssistanceKind) (forOthers necessary : Bool) : Bool :=
  match kind with
  | .help | .rescue => forOthers && necessary
  | .other => false

theorem necessityRequiredForAssistance (kind : AssistanceKind) (forOthers : Bool) :
    advocatesAssistance kind forOthers false = false := by
  cases kind <;> cases forOthers <;> decide

example : advocatesAssistance .rescue true true = true := by decide
example : advocatesAssistance .help false true = false := by decide
```

</details>

> 第二十八条　积极参加志愿服务活动，支持和发展各类志愿服务组织，倡导公民、法人和其他组织为开展志愿服务提供场所和其他便利条件。

[第 28 条 · 志愿服务的参与、组织发展与便利条件 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务的参与、组织发展与便利条件。积极参加志愿服务活动，支持和发展志愿服务组织，倡导公民、法人和其他组织为开展志愿服务提供场所或者其他便利。 -/
inductive VolunteerAction where
  | participate
  | supportOrganization
  | developOrganization
  | provideVenue
  | provideOtherConvenience
  | other

inductive Provider where
  | citizen
  | legalPerson
  | otherOrganization
  | other

def coveredVolunteerAction (action : VolunteerAction) (relatesToVolunteerService : Bool) : Bool :=
  match action with
  | .participate | .supportOrganization | .developOrganization => relatesToVolunteerService
  | _ => false

def advocatesVolunteerConvenience (provider : Provider) (action : VolunteerAction)
    (facilitatesVolunteerService : Bool) : Bool :=
  match provider, action with
  | .other, _ => false
  | _, .provideVenue | _, .provideOtherConvenience => facilitatesVolunteerService
  | _, _ => false

theorem organizationVenueAdvocated :
    advocatesVolunteerConvenience .otherOrganization .provideVenue true = true := by decide

example : advocatesVolunteerConvenience .legalPerson .provideOtherConvenience true = true := by decide
example : advocatesVolunteerConvenience .citizen .provideVenue false = false := by decide
example : coveredVolunteerAction .developOrganization true = true := by decide
example : coveredVolunteerAction .participate false = false := by decide
```

</details>

> 第三十七条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育，制止和纠正不文明行为。
> 交通管理部门应当会同有关部门建设完善道路监控系统，保持道路交通信号灯、交通标志、交通标线等交通安全设施清晰、醒目、准确、完好，加强文明出行宣传，及时制止不文明行为。

[第 37 条 · 第二款交通安全设施及文明出行宣传子句 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L193)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款交通安全设施及文明出行宣传子句。交通管理部门应会同有关部门保持交通安全设施清晰、醒目、准确、完好，加强文明出行宣传；此处核对设施四项状态。 -/
def meetsTrafficFacilityRequirements (clear noticeable accurate intact : Bool) : Bool :=
  clear && noticeable && accurate && intact

theorem inaccurateFacilityFails (clear noticeable intact : Bool) :
    meetsTrafficFacilityRequirements clear noticeable false intact = false := by
  simp [meetsTrafficFacilityRequirements]

example : meetsTrafficFacilityRequirements true true true true = true := by decide
example : meetsTrafficFacilityRequirements true false true true = false := by decide
```

</details>

> 第四十五条　任何单位和个人有权劝阻和制止不文明行为，有权举报、投诉不文明行为和不履行文明行为促进工作职责的单位及工作人员，对文明行为促进工作提出意见和建议。
> 机关、社会团体、企事业单位应当对其工作场所、营业场所或者服务区域内发生的不文明行为进行劝阻。属于违法行为的，应当及时制止，通知有关行政执法部门并协助取证。
> 有关行政主管部门应当向社会公布受理举报、投诉的方式和途径。接到举报、投诉和意见建议的部门，应当依法及时调查处理，并将处理结果告知有关单位和个人。对举报人、投诉人的身份信息等应当予以保密。

[第 45 条 · 场所内违法的不文明行为 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 场所内违法的不文明行为。机关、社会团体、企事业单位对规定场所内的不文明行为负劝阻义务，属于违法行为时另负及时制止、通知执法部门和协助取证义务 -/
def venueResponseSatisfied
    (coveredOrganization coveredSite uncivil unlawful dissuaded stoppedPromptly notified
      assistedEvidence : Bool) : Bool :=
  !(coveredOrganization && coveredSite && uncivil) ||
    (dissuaded && (!unlawful || (stoppedPromptly && notified && assistedEvidence)))

theorem unlawfulConductRequiresEvidenceAssistance :
    venueResponseSatisfied true true true true true true true false = false := by decide

example : venueResponseSatisfied true true true true true true true true = true := by decide
example : venueResponseSatisfied true true true false true false false false = true := by decide
example : venueResponseSatisfied true true true true true false true true = false := by decide
```

</details>

> 第四十七条　对社会反响强烈、群众反映集中的不文明行为，有关部门应当重点监管。
> 对造成恶劣社会影响的不文明行为，除涉及国家秘密、商业秘密、未成年人个人信息、个人隐私及其它不应曝光的情形外，相关行政执法部门可以向其所在单位、居住社区通报，由公共媒体依法曝光。
> 鼓励、支持群众依法对不文明行为进行监督。

[第 47 条 · 造成恶劣社会影响的不文明行为通报和曝光 · 查看 Lean 形式化](延边朝鲜族自治州文明行为促进条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 造成恶劣社会影响的不文明行为通报和曝光。相关行政执法部门可以向所在单位和居住社区通报、公共媒体依法曝光，但排除涉及法定保护事项及其他不应曝光的情形 -/
def publicityCondition
    (uncivil severeImpact stateSecret tradeSecret minorInformation privateInformation
      otherwiseExcluded : Bool) : Bool :=
  uncivil && severeImpact &&
    !(stateSecret || tradeSecret || minorInformation || privateInformation || otherwiseExcluded)

theorem minorInformationExcludesPublicity (stateSecret tradeSecret privateInformation other : Bool) :
    publicityCondition true true stateSecret tradeSecret true privateInformation other = false := by
  simp [publicityCondition]

example : publicityCondition true true false false false false false = true := by decide
example : publicityCondition true true false false false true false = false := by decide
```

</details>

### [延边朝鲜族自治州立法规定](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267)

索引公布日 2024-06-11，施行日 2024-06-11。

> 第六条　法规的规定应当明确、具体，结构严谨，条理清楚，语言文字符合规范，具有针对性和可行性，一般不作重复性规定，并与自治州制定的有关法规相衔接。

[第 6 条 · 法规规定的起草要求 · 查看 Lean 形式化](延边朝鲜族自治州立法规定.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 法规规定的起草要求。明确具体、结构严谨、条理清楚、语言文字符合规范、具有针对性和可行性并与州内有关法规衔接；重复性规定通常不作，单列通常情形。 -/
structure DraftQualities where
  clearAndSpecific : Bool
  rigorousStructure : Bool
  orderly : Bool
  standardLanguage : Bool
  targeted : Bool
  feasible : Bool
  coordinatedWithPrefectureLaw : Bool

def meetsDraftingRequirements (q : DraftQualities)
    (ordinaryCase duplicatesRules : Bool) : Bool :=
  q.clearAndSpecific && q.rigorousStructure && q.orderly &&
  q.standardLanguage && q.targeted && q.feasible &&
  q.coordinatedWithPrefectureLaw && (!ordinaryCase || !duplicatesRules)

theorem ordinaryDraftExcludesDuplication (q : DraftQualities) :
    meetsDraftingRequirements q true true = false := by
  simp [meetsDraftingRequirements]

example : meetsDraftingRequirements ⟨true, true, true, true, true, true, true⟩ true false = true := by decide
example : meetsDraftingRequirements ⟨true, true, true, true, true, true, false⟩ true false = false := by decide
```

</details>

> 第七条　代表大会根据下列情况可以制定自治条例和单行条例：
> （一）国家法律、行政法规或者吉林省地方性法规原则规定，根据自治州实际需要作出具体规定的；
> （二）除国家专属立法权外，国家法律、行政法规及吉林省地方性法规没有规定，而根据自治州政治、经济、文化等各项事业发展情况需要制定的；
> （三）根据自治州民族特点对国家法律、行政法规或者吉林省地方性法规的规定需要作出变通规定的；
> （四）代表大会认为有必要制定的。

[第 7 条 · 自治条例和单行条例的制定事由 · 查看 Lean 形式化](延边朝鲜族自治州立法规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 自治条例和单行条例的制定事由。代表大会可因需具体化上位规范原则规定、填补非国家专属立法的规范空白、按民族特点变通或自行认定必要而制定 -/
def mayEnactAutonomousRule
    (needsLocalSpecification exclusiveNationalPower noNationalOrProvincialRule
     developmentNeedsRule needsEthnicAdaptation congressDeemsNecessary : Bool) : Bool :=
  needsLocalSpecification ||
    (!exclusiveNationalPower && noNationalOrProvincialRule && developmentNeedsRule) ||
    needsEthnicAdaptation || congressDeemsNecessary

theorem exclusivePowerBlocksGapGround :
    mayEnactAutonomousRule false true true true false false = false := by decide

example : mayEnactAutonomousRule false false true true false false = true := by decide
example : mayEnactAutonomousRule false false true false false false = false := by decide
```

</details>

> 第八条　代表大会及其常务委员会可以依照立法法的规定，行使设区的市制定地方性法规的职权，根据下列情况可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规：
> （一）为执行法律、行政法规和吉林省地方性法规的规定，需要根据自治州实际情况作出具体规定的；
> （二）属于地方性事务，需要制定地方性法规的；
> （三）除国家专属立法权外，国家尚未制定法律、行政法规的。

[第 8 条 · 地方性法规的事项范围和制定事由 · 查看 Lean 形式化](延边朝鲜族自治州立法规定.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地方性法规的事项范围和制定事由。按本条属于设区的市立法职权范围的事项，还须符合三项制定事由之一 -/
def mayEnactLocalRegulation
    (withinSubjectCompetence needsLocalImplementation localMatterNeedsRegulation
     exclusiveNationalPower noNationalLawOrAdministrativeRegulation : Bool) : Bool :=
  withinSubjectCompetence &&
    (needsLocalImplementation || localMatterNeedsRegulation ||
      (!exclusiveNationalPower && noNationalLawOrAdministrativeRegulation))

theorem absenceOfNationalRuleWithinCompetence :
    mayEnactLocalRegulation true false false false true = true := by decide

example : mayEnactLocalRegulation true false true true false = true := by decide
example : mayEnactLocalRegulation false true true false true = false := by decide
```

</details>

> 第二十三条　法规案经过常务委员会会议两次审议，各方面意见比较一致时，可以就法规草案和关于提请审议法规草案的议案进行表决，决定是否列入代表大会会议议程。
> 调整事项较为单一或者部分修改的法规案，各方面意见比较一致，或者遇有紧急情形的，也可以经常务委员会会议一次审议即交付表决，决定是否列入代表大会会议议程。
> 不列入代表大会会议议程的法规案，常务委员会应当向提案人说明。

[第 23 条 · 交付表决决定是否列入代表大会会议议程 · 查看 Lean 形式化](延边朝鲜族自治州立法规定.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决决定是否列入代表大会会议议程。两次审议且意见比较一致时可以交付表决；一次审议时，事项较单一或部分修改且意见比较一致，或者有紧急情形的，也可以交付表决 -/
def mayVoteOnCongressAgenda
    (readings : Nat) (singleIssue partialAmendment broadAgreement urgent : Bool) : Bool :=
  (decide (readings = 2) && broadAgreement) ||
    (decide (readings = 1) && (((singleIssue || partialAmendment) && broadAgreement) || urgent))

theorem urgencyRequiresOneReadingForExpeditedVote :
    mayVoteOnCongressAgenda 0 false false false true = false := by decide

example : mayVoteOnCongressAgenda 1 false false false true = true := by decide
example : mayVoteOnCongressAgenda 1 true false false false = false := by decide
example : mayVoteOnCongressAgenda 2 false false true false = true := by decide
```

</details>

> 第三十五条　未付表决需要进一步修改的法规草案，由主任会议交有关专门委员会同有关部门根据审议意见进行修改，并在下次或者以后的常务委员会会议审议之前作修改意见的报告。
> 交付代表大会或者常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定法规，可以按照规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。

[第 35 条 · 未获通过后的重新提案 · 查看 Lean 形式化](延边朝鲜族自治州立法规定.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未获通过后的重新提案。法规案经代表大会或者常务委员会全体会议表决未获通过，提案人认为必须制定的，可以按规定程序重新提出 -/
def mayResubmitRejectedBill
    (putToPlenaryVote passed proposerDeemsNecessary : Bool) : Bool :=
  putToPlenaryVote && !passed && proposerDeemsNecessary

theorem rejectedBillMayBeResubmittedIfNecessary :
    mayResubmitRejectedBill true false true = true := by decide

example : mayResubmitRejectedBill true false true = true := by decide
example : mayResubmitRejectedBill false false true = false := by decide
example : mayResubmitRejectedBill true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [延边朝鲜族自治州养犬管理条例](原文/延边朝鲜族自治州养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录14034.lean#L11) · [第 4 条 · 指定主体实际经办的核对](条文补录14021.lean#L10) · [第 5 条 · 机构身份与应办事项记录](条文补录14024.lean#L10) · [第 6 条 · 主语或事项与履行记录](条文补录14014.lean#L12) · [第 7 条 · 适用语境与履行义务](条文补录14034.lean#L28) · [8](延边朝鲜族自治州养犬管理条例.lean#L11) · [9](延边朝鲜族自治州养犬管理条例.lean#L53) · [第 10 条 · 直接禁止行为](条文补录14032.lean#L13) · [第 11 条 · 正向行为及其限定核对](条文补录14029.lean#L12) · [第 12 条 · 按引导语核对前两项义务](条文补录16301.lean#L11) · [第 13 条 · 择一事由的触发](条文补录14016.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录14029.lean#L28) · [第 15 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L28) · [第 17 条 · 整句前提与履行义务](条文补录27101.lean#L11) · [第 18 条 · 按引导语核对前两项义务](条文补录16301.lean#L45) · [19](延边朝鲜族自治州养犬管理条例.lean#L27) · [第 20 条 · 明文义务的履行记录](条文补录19201.lean#L11) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 23 条 · 适用语境与选择办理](条文补录14034.lean#L45) · [第 24 条 · 说明与告知内容核对](条文补录14013.lean#L12) · [第 25 条 · 主语或事项与履行记录](条文补录14014.lean#L30) · [第 26 条 · 适用语境与禁止行为](条文补录14034.lean#L62) · [第 27 条 · 同句分段核对义务与禁止](条文补录14025.lean#L12) · [第 28 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 29 条 · 责令事项及前提核对](条文补录14011.lean#L11) · [第 30 条 · 责令事项及前提核对](条文补录14011.lean#L29) · [第 31 条 · 后续条件和初始情形分开核对](条文补录14009.lean#L12) · [第 32 条 · 列举行为择一核对](条文补录14004.lean#L11) · [第 33 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 34 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录14018.lean#L12) · [第 36 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [37](施行日期.lean#L1) |
| [延边朝鲜族自治州城市管理条例](原文/延边朝鲜族自治州城市管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d) | 45 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录14006.lean#L11) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14024.lean#L28) · [第 5 条 · 指定主体实际经办的核对](条文补录14021.lean#L27) · [6](延边朝鲜族自治州城市管理条例.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14024.lean#L46) · [第 8 条 · 机构身份与应办事项记录](条文补录14024.lean#L64) · [第 9 条 · 指定主体实际经办的核对](条文补录14021.lean#L44) · [第 10 条 · 并列主体的禁止行为](条文补录14028.lean#L11) · [11](延边朝鲜族自治州城市管理条例.lean#L27) · [第 12 条 · 机构身份与应办事项记录](条文补录14024.lean#L82) · [第 13 条 · 机构身份与应办事项记录](条文补录14024.lean#L100) · [第 14 条 · 义务和禁令分句分别核对](条文补录14035.lean#L12) · [第 15 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 16 条 · 机构身份与职责记录](条文补录14024.lean#L118) · [第 17 条 · 机构身份与应办事项记录](条文补录14024.lean#L136) · [18](延边朝鲜族自治州城市管理条例.lean#L44) · [第 19 条 · 机构身份与应办事项记录](条文补录14024.lean#L154) · [第 20 条 · 明列经办方与办理记录](条文补录14001.lean#L12) · [第 21 条 · 适用语境与履行义务](条文补录14034.lean#L79) · [第 22 条 · 同句分段核对义务与禁止](条文补录14025.lean#L30) · [第 23 条 · 机构身份与应办事项记录](条文补录14024.lean#L172) · [第 24 条 · 适用语境与禁止行为](条文补录14034.lean#L96) · [25](延边朝鲜族自治州城市管理条例.lean#L59) · [第 26 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 27 条 · 义务和禁令分句分别核对](条文补录14035.lean#L28) · [第 28 条 · 列举禁令的行为命中](条文补录14016.lean#L29) · [第 29 条 · 机构身份与应办事项记录](条文补录14024.lean#L190) · [第 30 条 · 机构身份与应办事项记录](条文补录14024.lean#L208) · [第 31 条 · 同句分段核对义务与义务](条文补录14025.lean#L48) · [第 32 条 · 机构身份与应办事项记录](条文补录14024.lean#L226) · [第 33 条 · 明列依据与办理记录核对](条文补录14002.lean#L11) · [第 34 条 · 公示公开要求](条文补录14008.lean#L11) · [第 35 条 · 完整前件与适用依据分支](条文补录14010.lean#L11) · [第 36 条 · 责令事项及前提核对](条文补录14011.lean#L47) · [第 37 条 · 责令事项及前提核对](条文补录14011.lean#L65) · [第 38 条 · 责令事项及前提核对](条文补录14011.lean#L83) · [第 39 条 · 责令事项及前提核对](条文补录14011.lean#L101) · [第 40 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L11) · [第 41 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 42 条 · 指定单位办理及其前提](条文补录23601.lean#L10) · [第 43 条 · 责令事项及前提核对](条文补录14011.lean#L119) · [第 44 条 · 转引依据与办理记录](条文补录14019.lean#L10) · [第 45 条 · 何时开始施行](条文补录14201.lean#L14) |
| [延边朝鲜族自治州安全生产条例](原文/延边朝鲜族自治州安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c2962001882831b6c471f9) | 48 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [第 2 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L28) · [第 3 条 · 适用语境与履行义务](条文补录14034.lean#L113) · [第 4 条 · 指定主体实际经办的核对](条文补录14021.lean#L61) · [第 5 条 · 机构身份与应办事项记录](条文补录14024.lean#L244) · [第 6 条 · 适用语境与履行义务](条文补录14034.lean#L130) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 8 条 · 正向行为及其限定核对](条文补录14029.lean#L44) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [10](延边朝鲜族自治州安全生产条例.lean#L11) · [11](延边朝鲜族自治州安全生产条例.lean#L85) · [第 12 条 · 条件与行为同案核对](条文补录14022.lean#L11) · [第 13 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 15 条 · 适用语境与履行义务](条文补录14034.lean#L147) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 17 条 · 单类引用要求核对](条文补录14801.lean#L12) · [第 18 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 21 条 · 工作措施与目标分列核对](条文补录14026.lean#L12) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [23](延边朝鲜族自治州安全生产条例.lean#L115) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 25 条 · 适用语境与履行义务](条文补录14034.lean#L164) · [第 26 条 · 单项政策用词核对](条文补录14027.lean#L10) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 29 条 · 遵照依据核对](条文补录14007.lean#L12) · [第 30 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L29) · [第 31 条 · 适用语境与禁止行为](条文补录14034.lean#L181) · [32](延边朝鲜族自治州安全生产条例.lean#L26) · [第 33 条 · 适用语境与履行义务](条文补录14034.lean#L198) · [34](延边朝鲜族自治州安全生产条例.lean#L43) · [第 35 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 36 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 37 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 38 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L48) · [第 39 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 40 条 · 计量要求的包含式上限](条文补录14020.lean#L11) · [第 41 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 42 条 · 连续编号分项核对·职责清单中适用项目的记录](条文补录15401.lean#L46) · [第 43 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 44 条 · 首项核对列明范围](条文补录17501.lean#L12) · [45](延边朝鲜族自治州安全生产条例.lean#L58) · [第 46 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 47 条 · 完整前件与适用依据分支](条文补录14010.lean#L28) · [第 48 条 · 何时开始施行](条文补录14201.lean#L31) |
| [延边朝鲜族自治州文明行为促进条例](原文/延边朝鲜族自治州文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea39c9886342d) | 55 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录14015.lean#L47) · [第 2 条 · 地域边界与适用事项比对](条文补录14033.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录14003.lean#L11) · [第 4 条 · 同一义务下的连续要求记录](条文补录14003.lean#L28) · [第 5 条 · 机构身份与应办事项记录](条文补录14024.lean#L262) · [第 6 条 · 属地管辖及办理职责核对](条文补录14023.lean#L11) · [第 7 条 · 机构身份与应办事项记录](条文补录14024.lean#L280) · [第 8 条 · 并列主体的行为义务](条文补录14028.lean#L26) · [第 9 条 · 逐年活动月份核对](条文补录14005.lean#L11) · [第 10 条 · 适用语境与履行义务](条文补录14034.lean#L215) · [第 11 条 · 按项核对办理要求](条文补录14017.lean#L12) · [第 12 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L63) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 14 条 · 首项核对办理要求](条文补录17501.lean#L33) · [15](延边朝鲜族自治州文明行为促进条例.lean#L11) · [16](延边朝鲜族自治州文明行为促进条例.lean#L32) · [第 17 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L80) · [第 18 条 · 按项核对办理要求](条文补录14017.lean#L29) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 20 条 · 适用语境与履行义务](条文补录14034.lean#L232) · [第 21 条 · 同一义务下的连续要求记录](条文补录14003.lean#L45) · [第 22 条 · 适用语境与履行义务](条文补录14034.lean#L249) · [第 23 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 24 条 · 工作措施与目标分列核对](条文补录14026.lean#L31) · [25](延边朝鲜族自治州文明行为促进条例.lean#L105) · [第 26 条 · 工作措施与目标分列核对](条文补录14026.lean#L50) · [27](延边朝鲜族自治州文明行为促进条例.lean#L132) · [28](延边朝鲜族自治州文明行为促进条例.lean#L154) · [第 29 条 · 单项政策用词核对](条文补录14027.lean#L29) · [第 30 条 · 机构身份与应办事项记录](条文补录14024.lean#L298) · [第 31 条 · 职责清单中适用项目的记录](条文补录14016.lean#L46) · [第 32 条 · 职责清单中适用项目的记录](条文补录14016.lean#L63) · [第 33 条 · 按项核对办理要求](条文补录14017.lean#L46) · [第 34 条 · 机构身份与应办事项记录](条文补录14024.lean#L316) · [第 35 条 · 机构身份与应办事项记录](条文补录14024.lean#L334) · [第 36 条 · 机构身份与应办事项记录](条文补录14024.lean#L352) · [37](延边朝鲜族自治州文明行为促进条例.lean#L193) · [第 38 条 · 机构身份与应办事项记录](条文补录14024.lean#L370) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 40 条 · 义务履行逐份记录核对](条文补录14030.lean#L12) · [第 41 条 · 机构身份与应办事项记录](条文补录14024.lean#L388) · [第 42 条 · 机构身份与应办事项记录](条文补录14024.lean#L406) · [第 43 条 · 机构身份与应办事项记录](条文补录14024.lean#L424) · [第 44 条 · 机构身份与应办事项记录](条文补录14024.lean#L442) · [45](延边朝鲜族自治州文明行为促进条例.lean#L55) · [第 46 条 · 适用语境与履行义务](条文补录14034.lean#L266) · [47](延边朝鲜族自治州文明行为促进条例.lean#L75) · [第 48 条 · 机构身份与应办事项记录](条文补录14024.lean#L460) · [第 49 条 · 机构身份与应办事项记录](条文补录14024.lean#L478) · [第 50 条 · 完整前件与适用依据分支](条文补录14010.lean#L45) · [第 51 条 · 责令改正事项核对](条文补录14012.lean#L11) · [第 52 条 · 后续条件和初始情形分开核对](条文补录14009.lean#L30) · [第 53 条 · 刑事责任分支](条文补录14031.lean#L13) · [第 54 条 · 责令事项及前提核对](条文补录14011.lean#L137) · [第 55 条 · 何时开始施行](条文补录14201.lean#L48) |
| [延边朝鲜族自治州立法规定](原文/延边朝鲜族自治州立法规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 5 条 · 义务](行为规范001.lean#L12) · [6](延边朝鲜族自治州立法规定.lean#L100) · [7](延边朝鲜族自治州立法规定.lean#L11) · [8](延边朝鲜族自治州立法规定.lean#L33) · [第 9 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 10 条 · 联名路径人数下限](条文补录11001.lean#L30) · [第 11 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 12 条 · 任一情形](条文补录001.lean#L14) · [第 13 条 · 报告报送要求](条文补录2401.lean#L11) · [第 14 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 15 条 · 数量下限](条文补录101.lean#L13) · [第 16 条 · 前件和对应事项之事后办理](条文补录19501.lean#L8) · [第 17 条 · 清单义务适用](条文补录2001.lean#L13) · [第 18 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 19 条 · 可选行为记录](条文补录9901.lean#L12) · [第 20 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 22 条 · 报告报送要求](条文补录2401.lean#L24) · [23](延边朝鲜族自治州立法规定.lean#L54) · [第 24 条 · 清单义务适用](条文补录2001.lean#L27) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L15) · [第 27 条 · 主体权利行使](条文补录901.lean#L12) · [第 28 条 · 义务和选项分句分别核对](条文补录10301.lean#L12) · [第 29 条 · 事项发生阶段核对](条文补录7001.lean#L11) · [第 30 条 · 可选决策程序](条文补录3101.lean#L40) · [第 31 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 32 条 · 办理管理主体](条文补录2201.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L28) · [第 34 条 · 比例下限](条文补录101.lean#L25) · [35](延边朝鲜族自治州立法规定.lean#L73) · [第 36 条 · 期限余量](数值规则.lean#L11) · [第 37 条 · 列举前两项分别核对](条文补录6101.lean#L11) · [第 38 条 · 条件义务](条文补录401.lean#L41) · [第 39 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 40 条 · 过半数](条文补录101.lean#L40) · [第 41 条 · 列举情形之一](条文补录301.lean#L14) · [第 42 条 · 主体许可行为](条文补录901.lean#L25) · [第 43 条 · 何时开始施行](条文补录14201.lean#L65) |

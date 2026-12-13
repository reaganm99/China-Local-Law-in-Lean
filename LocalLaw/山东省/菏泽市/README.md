# 菏泽市地方性法规

[返回山东省](../) · [项目首页](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

**已有形式化的法规 21 件**　共归档 21 件，其中 0 件条数待核。

**条号覆盖率 100%**　已覆盖 824 / 824 个可计条号，其中 803 条涉及具体规则，另有 21 条只判断法规何时开始施行。

部分翻译也计入覆盖率。法规的公布日期和开始施行的日期可能不同。请按条号查看具体翻译范围。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。“何时开始施行”只判断是否已到条文规定的起始日期。列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [菏泽市12345政务服务便民热线条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502)

索引公布日 2024-09-29，施行日 2025-01-01。

> 第三条　热线工作坚持以人民为中心，遵循党委领导、政府负责、部门协同、公众参与、主动治理的工作原则。

[第 3 条 · 热线工作原则中的公共参与 · 查看 Lean 形式化](菏泽市12345政务服务便民热线条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 热线工作原则中的公共参与。公众参与和主动治理均列为热线工作的原则。 -/
def a3Rule (participation activeGovernance : Bool) : Bool := participation && activeGovernance

theorem includesPublicParticipationAndActiveGovernance : a3Rule true true = true := by decide
example : a3Rule true true = true := by decide
example : a3Rule false true = false := by decide
```

</details>

> 第六条　热线工作中涉及的国家秘密、商业秘密、个人信息，有关部门、单位和工作人员应当依法履行保密义务，不得泄露。

[第 6 条 · 商业秘密与个人信息保密 · 查看 Lean 形式化](菏泽市12345政务服务便民热线条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 商业秘密与个人信息保密。热线工作涉及商业秘密或个人信息时，有关部门、单位和工作人员依法保密，不得泄露。 -/
def a6Rule (commercial personal disclosed : Bool) : Bool := (commercial || personal) && disclosed

theorem personalInformationDisclosureViolatesDuty : a6Rule false true true = true := by decide
example : a6Rule false true true = true := by decide
example : a6Rule false true false = false := by decide
```

</details>

> 第八条　热线实行一号对外、集中受理、归口办理、分级负责、限时办结、监督问责的工作机制。
> 热线实行二十四小时（含节假日）人工服务。

[第 8 条 · 人工服务时间 · 查看 Lean 形式化](菏泽市12345政务服务便民热线条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 人工服务时间。热线提供含节假日在内的二十四小时人工服务。 -/
def a8Rule (allHours holidays : Bool) : Bool := allHours && holidays

theorem roundTheClockServiceIncludesHolidays : a8Rule true false = false := by decide
example : a8Rule true false = false := by decide
example : a8Rule true true = true := by decide
```

</details>

> 第十五条　承办单位应当按照下列规定办理诉求事项：
> （一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况；
> （二）按照规定时限及时办理，法律、法规另有规定的从其规定；
> （三）特别复杂、解决难度大或者受客观条件限制暂时无法解决的，应当向诉求人作出相关解释；
> （四）在规定时限内回复诉求人、反馈市热线工作机构；
> （五）诉求人拒绝提供相关信息导致诉求事项无法办理的，应当向市热线工作机构提供相关材料并经审核后终止办理；
> （六）对不符合法律、法规、规章、政策规定以及违反公序良俗等的诉求，已向诉求人解释说明，但诉求人仍不满意的，应当向市热线工作机构提供相关材料并经审核后终止办理。

[第 15 条 · 拒绝提供信息导致无法办理的终止程序 · 查看 Lean 形式化](菏泽市12345政务服务便民热线条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 拒绝提供信息导致无法办理的终止程序。诉求人拒供相关信息导致无法办理的，承办单位提供材料，经市热线工作机构审核后终止办理。 -/
def a15Rule (refusalPreventsHandling materials reviewed : Bool) : Bool := refusalPreventsHandling && materials && reviewed

theorem terminationRequiresReview : a15Rule true true false = false := by decide
example : a15Rule true true false = false := by decide
example : a15Rule true true true = true := by decide
```

</details>

> 第三十四条　诉求人有下列行为之一的，由市、县（区）热线工作机构、承办单位进行劝阻、教育和批评，并告知法律后果；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
> （一）无正当理由反复使用、长时间占用热线资源，干扰热线正常运行的；
> （二）骚扰、侮辱、威胁工作人员的；
> （三）捏造事实诽谤、诬告、陷害他人或者其他损害他人合法权益的；
> （四）利用热线资源谋取不正当利益的；
> （五）其他采取不正当手段扰乱热线工作秩序的。

[第 34 条 · 占用热线干扰正常运行时的处置 · 查看 Lean 形式化](菏泽市12345政务服务便民热线条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占用热线干扰正常运行时的处置。无正当理由反复使用或长时间占用热线资源并干扰正常运行，触发劝阻、教育、批评和告知法律后果。 -/
def a34Rule (unjustified repeated prolonged disruption : Bool) : Bool := unjustified && (repeated || prolonged) && disruption

theorem prolongedDisruptionTriggersAdministrativeResponse : a34Rule true false true true = true := by decide
example : a34Rule true false true true = true := by decide
example : a34Rule true false true false = false := by decide
```

</details>

### [菏泽市供热条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068)

索引公布日 2017-12-02，施行日 2017-12-01。

> 第十一条　未安装供热设施的既有住宅具备集中供热条件，且申请安装供热设施居民户数达到住宅小区（单位）总户数百分之六十以上的，供热企业应当安装供热设施并供热，申请人应当按照有关规定承担相应供热设施建设费用。

[第 11 条 · 既有住宅集中供热 · 查看 Lean 形式化](菏泽市供热条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 既有住宅集中供热。既有住宅未安装设施、具备集中供热条件且申请户达到总户数六成时，供热企业承担安装和供热义务，申请人按规定承担相应建设费用。 -/
def installationTrigger (uninstalled centralReady : Bool) (applicants total : Nat) : Bool :=
  uninstalled && centralReady && decide (0 < total ∧ 60 * total ≤ 100 * applicants)

theorem installationTriggerAtSixtyPercent :
    installationTrigger true true 60 100 = true := by decide

example : installationTrigger true true 59 100 = false := by decide
example : installationTrigger false true 60 100 = false := by decide
example : installationTrigger true false 60 100 = false := by decide
```

</details>

> 第二十一条　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖期内热用户卧室、起居室（厅）的温度不低于十八摄氏度，其他部位的温度应当符合国家住宅设计规范标准要求。供用热合同另有约定的，从其约定。

[第 21 条 · 采暖期卧室和起居室 · 查看 Lean 形式化](菏泽市供热条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 采暖期卧室和起居室。采暖期内，系统、室外温度和围护结构满足所列条件，且合同无另行约定时，卧室和起居室均须达到十八摄氏度。 -/
def defaultTemperatureRuleApplies
    (heatingSeason outdoorMeetsDesign envelopeCompliant systemNormal otherAgreement : Bool) : Bool :=
  heatingSeason && outdoorMeetsDesign && envelopeCompliant && systemNormal && !otherAgreement

def meetsDefaultRoomMinimum (bedroom livingRoom : Int) : Bool :=
  decide (18 ≤ bedroom ∧ 18 ≤ livingRoom)

theorem livingRoomBelowMinimum : meetsDefaultRoomMinimum 18 17 = false := by decide

example : meetsDefaultRoomMinimum 18 18 = true := by decide
example : defaultTemperatureRuleApplies true true true true false = true := by decide
example : defaultTemperatureRuleApplies true true true true true = false := by decide
```

</details>

> 第二十六条　已接入城市供热管网，具备供热条件的住宅小区，申请热用户达到百分之五十以上的，供热企业应当供热；申请热用户未达到百分之五十的，由建设单位、社区居民委员会、业主与供热企业协商供热。

[第 26 条 · 已接入供热管网的住宅小区 · 查看 Lean 形式化](菏泽市供热条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已接入供热管网的住宅小区。已接入且具备供热条件时，申请比例达到一半触发企业供热义务，低于一半进入协商。 -/
inductive HeatApplicationOutcome where
  | supplyRequired | negotiate | outsideScope
  deriving DecidableEq

def heatApplicationOutcome (connected ready : Bool) (applicants total : Nat) :
    HeatApplicationOutcome :=
  if connected && ready && decide (0 < total) then
    if total ≤ 2 * applicants then .supplyRequired else .negotiate
  else .outsideScope

theorem halfApplicationsRequireSupply :
    heatApplicationOutcome true true 10 20 = .supplyRequired := by decide

example : heatApplicationOutcome true true 9 20 = .negotiate := by decide
example : heatApplicationOutcome false true 10 20 = .outsideScope := by decide
```

</details>

### [菏泽市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee)

按索引 2024-09-29 公布版本，2024-09-29 施行。

> 第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。

[第 45 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](菏泽市制定地方性法规条例.lean#L13)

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

### [菏泽市土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十七条　禁止向耕地、林地、草地等农用地排放重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣等。

[第 17 条 · 受限制物料向农用地排放 · 查看 Lean 形式化](菏泽市土壤污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受限制物料向农用地排放。向农用地排放的物料属于条文所列超标污水污泥或可能造成土壤污染的物料时，适用禁止规定。 -/
def dischargeProhibited (agriculturalLand excessWastewaterOrSludge otherPollutingMaterial : Bool) : Bool :=
  agriculturalLand && (excessWastewaterOrSludge || otherPollutingMaterial)

theorem excessDischargeOnAgriculturalLandIsProhibited (otherPollutingMaterial : Bool) : dischargeProhibited true true otherPollutingMaterial = true := by
  rfl

example : dischargeProhibited true false true = true := by decide
example : dischargeProhibited true false false = false := by decide
```

</details>

> 第十九条　生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放情况，制定土壤污染重点监管单位名录，向社会公示并适时更新，同时应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。

[第 19 条 · 土壤污染重点监管单位名录管理 · 查看 Lean 形式化](菏泽市土壤污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 土壤污染重点监管单位名录管理。生态环境主管部门制定重点监管单位名录后，须向社会公示并在适当时机更新。 -/
def supervisionListProcedure (compiled published updateDue updated : Bool) : Bool :=
  compiled && published && (!updateDue || updated)

theorem supervisionListNeedsPublication (compiled updateDue updated : Bool) : supervisionListProcedure compiled false updateDue updated = false := by
  simp [supervisionListProcedure]

example : supervisionListProcedure true true false false = true := by decide
example : supervisionListProcedure true true true false = false := by decide
```

</details>

### [菏泽市地下管线管理条例](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c)

索引公布日 2023-12-02，施行日 2024-01-01。

> 第三条　本条例所称地下管线，是指建设于地下的供水、排水（含雨水、污水）、中水、燃气、热力、电力、通信、照明、广播电视、交通信号、公共视频监控、工业等管线及其附属设施，以及用于集中敷设上述管线的地下综合管廊、管沟及其相关设施。

[第 3 条 · 地下供排水管线的范围 · 查看 Lean 形式化](菏泽市地下管线管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 地下供排水管线的范围。建于地下的供水、排水管线纳入定义，其他管线及附属设施不在本模型范围内。 -/
def a3Rule (belowGround waterSupply drainage : Bool) : Bool := belowGround && (waterSupply || drainage)

theorem undergroundDrainageIncluded : a3Rule true false true = true := by decide
example : a3Rule true false true = true := by decide
example : a3Rule false false true = false := by decide
```

</details>

> 第八条　鼓励、支持开展地下管线科技研发和创新，鼓励在地下管线规划建设、运行维护和应急防灾等工作中广泛应用智能化监测技术。推广使用新材料、新工艺、新设备，提高地下管线的规划、建设和管理水平。

[第 8 条 · 科技研发创新及智能化监测 · 查看 Lean 形式化](菏泽市地下管线管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 科技研发创新及智能化监测。对科技研发创新给予鼓励、支持，并鼓励在相关工作中应用智能化监测。 -/
def a8Rule (research monitoring : Bool) : Bool := research && monitoring

theorem researchAndMonitoringEncouraged : a8Rule true true = true := by decide
example : a8Rule true true = true := by decide
example : a8Rule true false = false := by decide
```

</details>

> 第二十七条　因地下管线发生故障需要紧急抢修的，地下管线权属单位可以先行破路抢修，做好记录，并同时向城市道路行政主管部门、公安交通管理部门和其他相关管理部门报告，按照规定补办批准手续。

[第 27 条 · 紧急抢修的记录、报告和补办程序 · 查看 Lean 形式化](菏泽市地下管线管理条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 紧急抢修的记录、报告和补办程序。紧急抢修先行破路后，其程序包括记录、同时向相关各部门报告和按规定补办批准手续。 -/
def a27Rule (recorded reported approvalCompleted : Bool) : Bool := recorded && reported && approvalCompleted

theorem emergencyRepairRequiresFollowUpApproval : a27Rule true true false = false := by decide
example : a27Rule true true false = false := by decide
example : a27Rule true true true = true := by decide
```

</details>

> 第三十条　在地下管线保护范围内，禁止下列行为：
> （一）擅自占压地下管线或者占压地下管线进行建设；
> （二）损坏、擅自占用、非法挪移、非法拆除地下管线；
> （三）损坏、擅自移动、覆盖、涂改、拆除地下管线安全标识；
> （四）擅自在地下管线上方进行爆破、挖掘、取土等作业；
> （五）堆放易燃、易爆危险物品，倾倒、排放腐蚀性物质或者其他危险化学品；
> （六）种植危及地下管线安全的深根植物；
> （七）法律、法规规定的其他禁止行为。
> 单位和个人有权制止和举报危害地下管线安全的行为。

[第 30 条 · 占压行为与制止举报权 · 查看 Lean 形式化](菏泽市地下管线管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 占压行为与制止举报权。擅自占压地下管线、占压地下管线进行建设属于第一项所列禁止行为；对危害地下管线安全的行为享有制止举报权。 -/
def a30Rule (protectedArea unauthorizedOccupation constructionOverPipeline : Bool) : Bool := protectedArea && (unauthorizedOccupation || constructionOverPipeline)

theorem constructionOverPipelineProhibited : a30Rule true false true = true := by decide
example : a30Rule true false true = true := by decide
example : a30Rule false false true = false := by decide
```

</details>

### [菏泽市城镇容貌和环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三条　城镇容貌和环境卫生管理坚持以人为本、服务优先、统一领导、分级负责、公众参与、社会监督的原则。

[第 3 条 · 管理原则中的公众参与和社会监督 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 管理原则中的公众参与和社会监督。公众参与和社会监督均是管理原则。 -/
def a3Rule (participation oversight : Bool) : Bool := participation && oversight

theorem includesParticipationAndOversight : a3Rule true true = true := by decide
example : a3Rule true true = true := by decide
example : a3Rule true false = false := by decide
```

</details>

> 第十二条　城镇容貌和环境卫生责任人的责任如下：
> （一）保持责任区内容貌整洁，无占道经营、店外经营、乱堆乱放、乱停车辆、乱贴乱画等现象；
> （二）保持责任区内环境卫生，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
> （三）按照规定设置环境卫生公共设施，保持整洁、完好；
> （四）法律、法规规定的其他城镇容貌和环境卫生工作。

[第 12 条 · 环境卫生公共设施管护 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 环境卫生公共设施管护。责任人按规定设置环境卫生公共设施，并使其保持整洁、完好。 -/
def a12Rule (provided clean intact : Bool) : Bool := provided && clean && intact

theorem sanitationFacilitiesMustBeIntact : a12Rule true true false = false := by decide
example : a12Rule true true false = false := by decide
example : a12Rule true true true = true := by decide
```

</details>

> 第二十条　再生资源回收企业和个体经营者，应当采取设置围墙、硬质围挡或者遮盖等措施，保持收储场所整洁，不得在收储场所之外堆放废旧物品，不得焚烧废旧物品。

[第 20 条 · 再生资源收储场所的措施与维护 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 再生资源收储场所的措施与维护。再生资源回收经营者应采取围墙、硬质围挡或遮盖等措施，保持场所整洁，且不得在场外堆放废旧物品或焚烧废旧物品。 -/
def a20Rule (protectiveMeasure clean externalStorage burning : Bool) : Bool := protectiveMeasure && clean && !externalStorage && !burning

theorem burningPreventsCompliance : a20Rule true true false true = false := by decide
example : a20Rule true true false true = false := by decide
example : a20Rule true true false false = true := by decide
```

</details>

> 第二十九条　下列情形不得设置户外广告：
> （一）利用交通安全设施、交通标志的；
> （二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
> （三）妨碍生产或者居民生活的；
> （四）在建筑物顶部；
> （五）在国家机关、文物保护单位、风景名胜区等建筑控制地带；
> （六）在所在地人民政府禁止的其他区域。

[第 29 条 · 建筑物顶部或妨碍生产生活的广告设置 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 建筑物顶部或妨碍生产生活的广告设置。建筑物顶部以及妨碍生产或居民生活时禁止设置户外广告。 -/
def a29Rule (rooftop interferes : Bool) : Bool := rooftop || interferes

theorem rooftopAdvertisementProhibited : a29Rule true false = true := by decide
example : a29Rule true false = true := by decide
example : a29Rule false false = false := by decide
```

</details>

> 第四十二条　对工业垃圾、医疗垃圾、电子垃圾等，应当按照国家有关规定单独收集、运输，严禁混入生活垃圾。

[第 42 条 · 工业和电子垃圾的收集运输 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业和电子垃圾的收集运输。工业和电子垃圾按国家有关规定单独收集、运输，严禁混入生活垃圾。 -/
def a42Rule (separateCollection separateTransport mixed : Bool) : Bool := separateCollection && separateTransport && !mixed

theorem separateCollectionAndTransportRequired : a42Rule true false false = false := by decide
example : a42Rule true false false = false := by decide
example : a42Rule true true false = true := by decide
```

</details>

> 第五十一条　本条例自2016年12月1日起施行。

[第 51 条 · 何时开始施行 · 查看 Lean 形式化](菏泽市城镇容貌和环境卫生管理条例.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 施行日。以条文原文2016年12月1日为起点，对有效日历日期的年月日整数编码作比较。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def a51ReachedStatedDate (dateCode : Nat) : Bool :=
  decide (20161201 ≤ dateCode)

theorem includesStatedEffectiveDate : a51ReachedStatedDate 20161201 = true := by decide
example : a51ReachedStatedDate 20161202 = true := by decide
example : a51ReachedStatedDate 20161130 = false := by decide
```

</details>

### [菏泽市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第十条　企业事业单位和其他生产经营者排放的大气污染物，不得超过核定的大气污染物总量控制指标和规定的排放标准。

[第 10 条 · 生产经营者排放的大气污染物 · 查看 Lean 形式化](菏泽市大气污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 生产经营者排放的大气污染物。排放同时不得超过核定的总量控制指标和规定的排放标准。 -/
def meetsAirEmissionLimits (total totalLimit measured standardLimit : Nat) : Bool :=
  decide (total ≤ totalLimit ∧ measured ≤ standardLimit)

theorem emissionsAtBothLimits : meetsAirEmissionLimits 70 70 12 12 = true := by decide

example : meetsAirEmissionLimits 71 70 12 12 = false := by decide
example : meetsAirEmissionLimits 70 70 13 12 = false := by decide
```

</details>

> 第十二条　企业事业单位和其他生产经营者违反法律法规规定排放大气污染物，造成或者可能造成严重大气污染，或者有关证据可能灭失、被隐匿的，负有大气环境保护监督管理职责的部门，可以依法查封、扣押有关场所、船舶、设施、设备、工具、物品。

[第 12 条 · 违法排放时的行政查封、扣押裁量 · 查看 Lean 形式化](菏泽市大气污染防治条例.lean#L24)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 违法排放时的行政查封、扣押裁量。违法排放并且存在严重污染的实害或风险，或有关证据有灭失、隐匿风险时，主管部门可以依法查封、扣押。 -/
def airEnforcementTrigger
    (unlawful serious actualRisk evidenceLoss evidenceConcealment : Bool) : Bool :=
  unlawful && (serious || actualRisk || evidenceLoss || evidenceConcealment)

theorem concealmentRiskCanTriggerMeasures :
    airEnforcementTrigger true false false false true = true := by decide

example : airEnforcementTrigger true false true false false = true := by decide
example : airEnforcementTrigger false true true true true = false := by decide
example : airEnforcementTrigger true false false false false = false := by decide
```

</details>

### [菏泽市旅游促进条例](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae)

索引公布日 2022-09-27，施行日 2023-01-01。

> 第十四条　市、县（区）人民政府应当挖掘利用水浒文化资源，支持建设水浒文化旅游项目，丰富完善水浒文化旅游产品，加强区域合作，打造"水浒故里"名片。

[第 14 条 · 水浒文化旅游项目建设支持 · 查看 Lean 形式化](菏泽市旅游促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 水浒文化旅游项目建设支持。市及县（区）人民政府承担支持建设水浒文化旅游项目的职责。 -/
inductive GovernmentLevel where
  | city | countyOrDistrict | township

def projectSupportDuty (level : GovernmentLevel) : Bool :=
  match level with
  | .city | .countyOrDistrict => true
  | .township => false

theorem countySupportsProjects : projectSupportDuty .countyOrDistrict = true := rfl

example : projectSupportDuty .city = true := by decide
example : projectSupportDuty .township = false := by decide
```

</details>

> 第二十五条　旅游景区、交通枢纽、旅游者相对集中的场所，应当根据国家、省有关规定和标准配备停车场、厕所、无障碍设施、母婴设施、医疗救治设施等公共服务设施。

[第 25 条 · 涉旅场所的停车场配置 · 查看 Lean 形式化](菏泽市旅游促进条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 涉旅场所的停车场配置。旅游景区、交通枢纽和旅游者相对集中场所按国家、省有关规定和标准配置停车场。 -/
def parkingRequirement (scenic hub concentrated : Bool) : Bool :=
  scenic || hub || concentrated

theorem scenicSiteRequiresParking (hub concentrated : Bool) : parkingRequirement true hub concentrated = true := by
  rfl

example : parkingRequirement false true false = true := by decide
example : parkingRequirement false false false = false := by decide
```

</details>

> 第二十八条　"12345政务服务便民热线"应当接受旅游投诉，并及时转交同级旅游主管部门或者有关部门处理。

[第 28 条 · 旅游投诉受理与转交 · 查看 Lean 形式化](菏泽市旅游促进条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 旅游投诉受理与转交。便民热线受理旅游投诉后，应及时转交同级旅游主管部门或者有关部门。 -/
def complaintHandling (accepted timely tourismAuthority relevantDepartment : Bool) : Bool :=
  accepted && timely && (tourismAuthority || relevantDepartment)

theorem complaintNeedsEligibleRecipient (accepted timely : Bool) : complaintHandling accepted timely false false = false := by
  simp [complaintHandling]

example : complaintHandling true true false true = true := by decide
example : complaintHandling true false true false = false := by decide
```

</details>

### [菏泽市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69)

索引公布日 2026-07-27，施行日 2026-08-15。

> 第三十一条　饮用水水源保护区所在地县（区）人民政府应当加强饮用水水源地保护区地理界标、警示标志以及隔离防护设施的建设。在饮用水水源保护区的边界应当设立明确的地理界标和明显的警示标志，在一级保护区周边人类活动频繁的区域设置隔离防护设施。
> 禁止损毁、涂改或者擅自移动前款规定的地理界标、警示标志和隔离防护设施。

[第 31 条 · 饮用水水源保护区边界标识 · 查看 Lean 形式化](菏泽市水污染防治条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 饮用水水源保护区边界标识。保护区边界应同时设立明确的地理界标和明显的警示标志。 -/
def meetsBoundarySignageDuty (clearMarker visibleWarning : Bool) : Bool :=
  clearMarker && visibleWarning

theorem missingWarningFailsBoundaryRule : meetsBoundarySignageDuty true false = false := by decide

example : meetsBoundarySignageDuty true true = true := by decide
example : meetsBoundarySignageDuty false true = false := by decide
```

</details>

> 第三十二条　饮用水水源一级保护区、二级保护区、准保护区内的禁止行为以及农村饮用水水源保护、治理和水质监测，依照有关法律、法规的规定执行。

[第 32 条 · 禁止行为及农村饮用水水源事项的适用依据 · 查看 Lean 形式化](菏泽市水污染防治条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 禁止行为及农村饮用水水源事项的适用依据。一级、二级及准保护区内的禁止行为，以及农村饮用水水源保护、治理和水质监测，依照有关法律、法规执行。 -/
inductive SourceArea where
  | primary | secondary | quasi | outside
  deriving DecidableEq

inductive WaterSourceMatter where
  | prohibitedConduct | protection | remediation | qualityMonitoring

def waterSourceRefersToOtherLaw
    (area : SourceArea) (rural : Bool) (matter : WaterSourceMatter) : Bool :=
  match matter with
  | .prohibitedConduct => decide (area ≠ .outside)
  | .protection | .remediation | .qualityMonitoring => rural

theorem quasiZoneProhibitionRefersToOtherLaw :
    waterSourceRefersToOtherLaw .quasi false .prohibitedConduct = true := by decide

example : waterSourceRefersToOtherLaw .outside true .prohibitedConduct = false := by decide
example : waterSourceRefersToOtherLaw .outside true .qualityMonitoring = true := by decide
example : waterSourceRefersToOtherLaw .primary false .qualityMonitoring = false := by decide
```

</details>

### [菏泽市烟花爆竹燃放管理条例](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d)

索引公布日 2019-10-17，施行日 2020-01-01。

> 第一条　为了保障公共安全和公民人身、财产安全，改善大气环境质量，控制噪声污染，推进文明城市建设，根据《中华人民共和国大气污染防治法》《烟花爆竹安全管理条例》等法律、法规，结合本市实际，制定本条例。

[第 1 条 · 立法目的中的环境治理 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 立法目的中的环境治理。改善大气环境质量和控制噪声污染均属于条例所列环境治理目的。 -/
def a1Rule (airQuality noiseControl : Bool) : Bool := airQuality && noiseControl

theorem airAndNoiseGoals : a1Rule true true = true := by decide
example : a1Rule true true = true := by decide
example : a1Rule true false = false := by decide
```

</details>

> 第六条　本市下列区域禁止燃放烟花爆竹：
> （一）菏泽市城区昆明路以东，上海路以西，北外环以南，南外环以北区域；
> （二）定陶区、曹县、成武县、单县、巨野县、郓城县、鄄城县、东明县的城区范围内的区域。具体区域由县区人民政府划定并公布。

[第 6 条 · 第二项具体区域的行政公布 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L22)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项具体区域的行政公布。县区人民政府划定具体区域并公布。 -/
def a6Rule (delimited announced : Bool) : Bool := delimited && announced

theorem designationAloneInsufficient : a6Rule true false = false := by decide
example : a6Rule true false = false := by decide
example : a6Rule true true = true := by decide
```

</details>

> 第七条　本条例第六条规定区域之外的下列场所，禁止燃放烟花爆竹：
> （一）机关办公场所；
> （二）文物保护单位；
> （三）车站、码头、飞机场等交通枢纽，高速公路、立交桥、轨道交通设施以及铁路线路安全保护区；
> （四）化工园区、加油（气）站、液化气供应站（点）、油库等易燃易爆物品生产、储存单位安全保护范围；
> （五）军事设施保护区，人防工程，输变电、通讯、燃油、燃气等设施安全保护区；
> （六）学校、幼儿园、福利院、医疗机构、科研机构、养老机构、烈士陵园；
> （七）山林、草原、湿地、苗圃、防护林、公共绿地等重点防火区；
> （八）饮用水水源保护区、大中型水库管理区以及灌溉渠道、泵站等重要农田水利工程管理范围；
> （九）商场、集贸市场、旅游景区、风景名胜区、公园、室内公共娱乐场所、公共文化场所、宗教活动场所等人员密集场所；
> （十）停车场、桥梁、仓库；
> （十一）高层建筑物、地下建筑物、在建高层建筑物施工现场；
> （十二）市、县区人民政府划定并公布的其他场所。
> 市、县区人民政府应当在前款规定的场所，组织设置禁止燃放烟花爆竹的统一警示标识，并做好安全提示和防范工作。

[第 7 条 · 第二款的行政工作 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款的行政工作。市、县区人民政府在前款场所组织设置统一警示标识并做好安全提示和防范。 -/
def a7Rule (signs notice prevention : Bool) : Bool := signs && notice && prevention

theorem signWarningAndPrevention : a7Rule true true true = true := by decide
example : a7Rule true true true = true := by decide
example : a7Rule true false true = false := by decide
```

</details>

> 第八条　下列时间内，本市行政区域内禁止燃放烟花爆竹、举办焰火晚会以及其他大型焰火燃放活动:
> （一）市人民政府发布的重污染天气预警期间；
> （二）中考、高考期间；
> （三）市、县区人民政府依法发布的其他禁止燃放烟花爆竹时间。
> 有关部门、新闻媒体在重污染天气预警和中考、高考期间发布相关信息时，应当提示社会公众禁止燃放烟花爆竹。

[第 8 条 · 发布相关信息时的提示义务 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 发布相关信息时的提示义务。有关部门、新闻媒体在重污染天气预警或中考、高考期间发布相关信息时，应当作出公众提示。 -/
def a8Rule (alert exams releasing : Bool) : Bool := (alert || exams) && releasing

theorem alertInformationRequiresNotice : a8Rule true false true = true := by decide
example : a8Rule true false true = true := by decide
example : a8Rule false true false = false := by decide
```

</details>

> 第九条　除本条例第六条、第七条、第八条规定之外，市、县区人民政府可以根据需要，划定其他禁止燃放烟花爆竹的区域、场所和时间，并向社会公布。

[第 9 条 · 增设禁限安排的行政公布 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 增设禁限安排的行政公布。市、县区政府可以根据需要划定新增区域、场所和时间，并向社会公布。 -/
def a9Rule (designated published : Bool) : Bool := designated && published

theorem additionalDesignationNeedsPublication : a9Rule true false = false := by decide
example : a9Rule true false = false := by decide
example : a9Rule true true = true := by decide
```

</details>

> 第十一条　在禁止燃放烟花爆竹的区域、场所和时间，酒店、宾馆以及从事庆典、婚庆、殡仪服务的单位和个人不得违反本条例规定为服务对象提供燃放烟花爆竹的相关服务。

[第 11 条 · 服务提供者的适用范围 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 服务提供者的适用范围。本条对指定行业服务提供者在禁放区域、场所或时间为服务对象提供相关服务设定限制。 -/
def a11Rule (covered area venue time service : Bool) : Bool := covered && (area || venue || time) && service

theorem coveredServiceAtRestrictedVenue : a11Rule true false true false true = true := by decide
example : a11Rule true false true false true = true := by decide
example : a11Rule false false true false true = false := by decide
```

</details>

> 第十二条　申请举办焰火晚会以及其他大型焰火燃放活动，主办单位应当按照分级管理的规定，向公安部门提出申请，经许可后按照焰火燃放安全规程和燃放作业方案进行燃放作业。

[第 12 条 · 主办单位申请的行政程序 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 主办单位申请的行政程序。主办单位按分级管理规定向公安部门提出申请，并以获得许可为前置程序。 -/
def a12Rule (applied permitted : Bool) : Bool := applied && permitted

theorem applicationRequiresPermission : a12Rule true false = false := by decide
example : a12Rule true false = false := by decide
example : a12Rule true true = true := by decide
```

</details>

> 第十三条　单位和个人发现有违反本条例禁止行为的，有权向公安部门举报。
> 公安部门接到举报后应当对相关举报及时查处，将查处结果答复举报人，并对举报人的信息予以保密。
> 经查证属实的，对举报人给予奖励。举报奖励办法由市人民政府制定并公布。

[第 13 条 · 举报奖励和办法公布 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 举报奖励和办法公布。举报经查证属实的给予举报人奖励；奖励办法由市政府制定并公布。模型检查属实举报奖励及办法发布工作是否均已落实。 -/
def a13Rule (verified rewarded published : Bool) : Bool := (!verified || rewarded) && published

theorem verifiedReportRewardAndPublishedRules : a13Rule true true true = true := by decide
example : a13Rule true true true = true := by decide
example : a13Rule true false true = false := by decide
```

</details>

> 第十八条　违反本条例规定,燃放烟花爆竹构成民事侵权的,依法承担民事责任；构成违反治安管理行为的,依法给予治安管理处罚；构成犯罪的,依法追究刑事责任。

[第 18 条 · 民事侵权责任分支 · 查看 Lean 形式化](菏泽市烟花爆竹燃放管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 民事侵权责任分支。违反条例的燃放行为构成民事侵权时依法承担民事责任。 -/
def a18Rule (violates tort : Bool) : Bool := violates && tort

theorem civilLiabilityForTort : a18Rule true true = true := by decide
example : a18Rule true true = true := by decide
example : a18Rule true false = false := by decide
```

</details>

### [菏泽市牡丹产业发展促进条例](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c)

索引公布日 2025-10-10，施行日 2025-10-10。

> 第十二条　林业主管部门、农业农村部门应当加强牡丹病虫害综合防控体系建设，建立健全重大病虫害统防统控应对机制，推广生物、物理和其他综合性病虫害防控技术。
> 牡丹生产经营主体应当科学合理使用农药、肥料，不得使用剧毒、高毒、高残留农药。

[第 12 条 · 重大病虫害统防统控应对机制建设 · 查看 Lean 形式化](菏泽市牡丹产业发展促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 重大病虫害统防统控应对机制建设。林业主管部门和农业农村部门均承担建立健全应对机制的职责。 -/
def jointMechanism (forestry agriculture : Bool) : Bool :=
  forestry && agriculture

theorem jointMechanismRequiresBoth (forestry agriculture : Bool) (h : jointMechanism forestry agriculture = true) : forestry = true ∧ agriculture = true := by
  cases forestry <;> cases agriculture <;> simp_all [jointMechanism]

example : jointMechanism true true = true := by decide
example : jointMechanism true false = false := by decide
```

</details>

### [菏泽市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6)

索引公布日 2022-01-21，施行日 2022-01-21。

> 第十六条　建设单位应当在物业主管部门、街道办事处或者乡镇人民政府的监督下，按照规定向前期物业服务人移交物业服务用房和下列资料：
> 1.  规划竣工总平面图，单体建筑、结构、设备竣工图，配套设施、地下管网工程竣工图、分户验收交接单等竣工验收资料；
> （二）共用设施设备安装、使用和维护保养等技术资料；
> （三）物业质量保修文件和物业使用说明文件；
> （四）业主名册；
> （五）物业的使用、维护、管理必需的其他资料。
> 未能全部移交前款所列资料的，建设单位应当列出未移交资料的清单，并书面承诺补交的具体时限。

[第 16 条 · 物业交接资料缺项补交 · 查看 Lean 形式化](菏泽市物业管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 物业交接资料缺项补交。资料未全部移交时，建设单位须列出缺项并书面承诺具体补交时限。 -/
def missingRecordsProcedure (allRecords listed writtenDeadline : Bool) : Bool :=
  allRecords || (listed && writtenDeadline)

theorem incompleteHandoverNeedsCommitment (listed : Bool) : missingRecordsProcedure false listed false = false := by
  simp [missingRecordsProcedure]

example : missingRecordsProcedure false true true = true := by decide
example : missingRecordsProcedure false false true = false := by decide
```

</details>

> 第二十二条　物业服务人与业主委员会办理交接时，交接各方应当对物业服务区域内电梯、消防、监控等共用设施设备的使用维护现状进行确认。

[第 22 条 · 交接时共用设施现状确认 · 查看 Lean 形式化](菏泽市物业管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交接时共用设施现状确认。物业服务人与业主委员会办理交接时，各方均确认共用设施设备的使用维护现状。 -/
def commonFacilitiesConfirmation (handover serviceProvider committee : Bool) : Bool :=
  !handover || (serviceProvider && committee)

theorem handoverRequiresCommitteeConfirmation (serviceProvider : Bool) : commonFacilitiesConfirmation true serviceProvider false = false := by
  simp [commonFacilitiesConfirmation]

example : commonFacilitiesConfirmation true true true = true := by decide
example : commonFacilitiesConfirmation true false true = false := by decide
```

</details>

### [菏泽市餐厨废弃物管理条例](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f)

索引公布日 2020-09-28，施行日 2021-01-01。

> 第二十一条　任何单位和个人都有权对违反餐厨废弃物管理规定的行为进行投诉举报，城市管理行政主管部门应当及时受理并依法查处。

[第 21 条 · 餐厨废弃物管理违规投诉举报 · 查看 Lean 形式化](菏泽市餐厨废弃物管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 餐厨废弃物管理违规投诉举报。对违反餐厨废弃物管理规定的行为，任何单位和个人可以投诉或举报。城市管理行政主管部门对这类投诉举报负有及时受理和依法查处的义务。 -/
inductive Article21Reporter where
  | unit
  | individual

inductive Article21Submission where
  | complaint
  | report

def article21MaySubmit (_reporter : Article21Reporter)
    (_submission : Article21Submission) (allegesViolation : Bool) : Prop :=
  allegesViolation = true

inductive Article21Duty where
  | timelyAcceptance
  | lawfulInvestigationAndHandling

def article21AuthorityOwes (_submission : Article21Submission)
    (allegesViolation : Bool) (duty : Article21Duty) : Prop :=
  match duty with
  | .timelyAcceptance | .lawfulInvestigationAndHandling => allegesViolation = true

theorem article21_violation_reports (reporter : Article21Reporter)
    (submission : Article21Submission) :
    article21MaySubmit reporter submission true ∧
      article21AuthorityOwes submission true .timelyAcceptance ∧
      article21AuthorityOwes submission true .lawfulInvestigationAndHandling :=
  ⟨rfl, rfl, rfl⟩

example : article21MaySubmit .individual .report true := rfl

example : ¬ article21AuthorityOwes .complaint false .timelyAcceptance := by
  unfold article21AuthorityOwes
  decide
```

</details>

### [菏泽市城市绿化条例](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a)

索引公布日 2026-01-26。

> 第四十二条　本条例自2026年3月1日起施行。

[第 42 条 · 何时开始施行 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20260301 day

theorem boundary : ¬ started 20260228 ∧ started 20260301 := by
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
| [菏泽市12345政务服务便民热线条例](原文/菏泽市12345政务服务便民热线条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [3](菏泽市12345政务服务便民热线条例.lean#L11) · [第 4 条 · 义务](行为规范001.lean#L94) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L12) · [6](菏泽市12345政务服务便民热线条例.lean#L22) · [第 7 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [8](菏泽市12345政务服务便民热线条例.lean#L33) · [第 9 条 · 可选行为记录](条文补录9901.lean#L12) · [第 10 条 · 鼓励事项](条文补录1501.lean#L12) · [第 11 条 · 禁止行为与对象同案核对](条文补录7601.lean#L12) · [第 12 条 · 分句条件义务](条文补录601.lean#L14) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [15](菏泽市12345政务服务便民热线条例.lean#L45) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 义务](行为规范001.lean#L98) · [第 18 条 · 义务](行为规范001.lean#L102) · [第 19 条 · 并列三项任务](条文补录1101.lean#L13) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L25) · [第 21 条 · 周期办理](条文补录1201.lean#L13) · [第 22 条 · 列举情形之一](条文补录301.lean#L14) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 24 条 · 并列两项任务](条文补录1101.lean#L26) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 26 条 · 义务](行为规范001.lean#L106) · [第 27 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 28 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 29 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 30 条 · 义务](行为规范001.lean#L110) · [第 31 条 · 责任转致核对](条文补录3301.lean#L12) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L13) · [34](菏泽市12345政务服务便民热线条例.lean#L62) · [第 35 条 · 何时开始施行](条文补录001.lean#L14) |
| [菏泽市供热条例](原文/菏泽市供热条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068) | 59 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L52) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 5 条 · 并列行动分别核对](条文补录6001.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L140) · [第 7 条 · 条件义务](条文补录401.lean#L41) · [第 8 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 9 条 · 并列行为核对](条文补录2301.lean#L12) · [第 10 条 · 并列义务](条文补录401.lean#L54) · [11](菏泽市供热条例.lean#L11) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 义务](行为规范001.lean#L144) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 15 条 · 许可条件与依据](条文补录2101.lean#L25) · [第 16 条 · 并列义务](条文补录401.lean#L80) · [第 17 条 · 提前量](条文补录101.lean#L13) · [第 18 条 · 期限余量](数值规则.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L148) · [第 20 条 · 擅自行为限制](条文补录1301.lean#L39) · [21](菏泽市供热条例.lean#L26) · [第 22 条 · 会同办理](条文补录1201.lean#L39) · [第 23 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L45) · [第 25 条 · 义务](行为规范001.lean#L152) · [26](菏泽市供热条例.lean#L44) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 28 条 · 日数余量](条文补录001.lean#L40) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 30 条 · 日数余量](条文补录001.lean#L54) · [第 31 条 · 决定审批主体](条文补录2201.lean#L12) · [第 32 条 · 分句条件禁止](条文补录601.lean#L53) · [第 33 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 34 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 35 条 · 义务](行为规范001.lean#L156) · [第 36 条 · 义务](行为规范001.lean#L160) · [第 37 条 · 会同办理](条文补录1201.lean#L52) · [第 38 条 · 原列首项的适用要件与按项核对明列禁止](条文补录21901.lean#L12) · [第 39 条 · 义务](行为规范001.lean#L164) · [第 40 条 · 义务](行为规范001.lean#L168) · [第 41 条 · 日数余量](条文补录001.lean#L68) · [第 42 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 43 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 44 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 45 条 · 条件义务](条文补录401.lean#L93) · [第 46 条 · 条件义务](条文补录401.lean#L106) · [第 47 条 · 任一情形](条文补录001.lean#L83) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 49 条 · 两条可选路径核对](条文补录5301.lean#L11) · [第 50 条 · 责任转致核对](条文补录3301.lean#L26) · [第 51 条 · 罚款区间](条文补录001.lean#L101) · [第 52 条 · 罚款区间](条文补录001.lean#L114) · [第 53 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 54 条 · 罚款区间](条文补录001.lean#L127) · [第 55 条 · 罚款区间](条文补录001.lean#L140) · [第 56 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 57 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 58 条 · 明示办理依据和办理记录](条文补录10901.lean#L12) · [第 59 条 · 何时开始施行](条文补录14202.lean#L14) |
| [菏泽市制定地方性法规条例](原文/菏泽市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee) | 68 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 可选行为记录](条文补录9901.lean#L31) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 办理程度核对](条文补录2501.lean#L52) · [第 13 条 · 阶段义务](条文补录501.lean#L28) · [第 14 条 · 义务](行为规范001.lean#L182) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 16 条 · 可选行为记录](条文补录9901.lean#L50) · [第 17 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 19 条 · 可选委托、授权及邀请](条文补录3101.lean#L26) · [第 20 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 可选行为记录](条文补录9901.lean#L69) · [第 22 条 · 派员职责核对](条文补录2801.lean#L65) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 24 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 25 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L54) · [第 28 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 29 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 30 条 · 过半数](条文补录101.lean#L25) · [第 31 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 32 条 · 条件义务](条文补录401.lean#L119) · [第 33 条 · 在字限定与同案行为核对](条文补录8101.lean#L41) · [第 34 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 35 条 · 会议议程入口核对](条文补录5101.lean#L54) · [第 36 条 · 条件义务](条文补录401.lean#L132) · [第 37 条 · 明列事项的承办核对](条文补录10601.lean#L29) · [第 38 条 · 过半数](条文补录101.lean#L38) · [第 39 条 · 过半数](条文补录101.lean#L52) · [第 40 条 · 可选议事与提交程序](条文补录3101.lean#L68) · [第 41 条 · 派员职责核对](条文补录2801.lean#L78) · [第 42 条 · 邀请职责核对](条文补录2801.lean#L91) · [第 43 条 · 阶段义务](条文补录501.lean#L41) · [第 44 条 · 条件义务](条文补录401.lean#L145) · [45](菏泽市制定地方性法规条例.lean#L13) · [第 46 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 47 条 · 可选决策程序](条文补录3101.lean#L82) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L67) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 51 条 · 决定审批主体](条文补录2201.lean#L25) · [第 52 条 · 过半数](条文补录101.lean#L65) · [第 53 条 · 经准许或通过后的事项时序](条文补录11201.lean#L30) · [第 54 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 55 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 56 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 57 条 · 前件合读与选择办理](条文补录15301.lean#L29) · [第 58 条 · 并列行为核对](条文补录2301.lean#L26) · [第 59 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 60 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 61 条 · 及时办理](条文补录1201.lean#L117) · [第 62 条 · 条件义务](条文补录401.lean#L158) · [第 63 条 · 明列依据与可选行为核对](条文补录7401.lean#L11) · [第 64 条 · 日数余量](条文补录001.lean#L275) · [第 65 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 66 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 67 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 68 条 · 何时开始施行](条文补录14202.lean#L31) |
| [菏泽市土壤污染防治条例](原文/菏泽市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L124) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 4 条 · 层级履行核对](条文补录4701.lean#L118) · [第 5 条 · 行动与明示依据核对](条文补录2501.lean#L65) · [第 6 条 · 义务](行为规范001.lean#L12) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 8 条 · 义务](行为规范001.lean#L16) · [第 9 条 · 会同职责核对](条文补录2801.lean#L104) · [第 10 条 · 层级履行核对](条文补录4701.lean#L133) · [第 11 条 · 层级履行核对](条文补录4701.lean#L148) · [第 12 条 · 分句条件义务](条文补录601.lean#L66) · [第 13 条 · 会同分工核对](条文补录4401.lean#L12) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 16 条 · 及时办理](条文补录1201.lean#L130) · [17](菏泽市土壤污染防治条例.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L20) · [19](菏泽市土壤污染防治条例.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 义务](行为规范001.lean#L28) · [第 22 条 · 义务](行为规范001.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L36) · [第 24 条 · 条件与规范方向核对](条文补录7001.lean#L26) · [第 25 条 · 规定要求核对](条文补录1401.lean#L26) · [第 26 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 27 条 · 并列三项任务](条文补录1101.lean#L208) · [第 28 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 30 条 · 何时开始施行](条文补录14401.lean#L14) |
| [菏泽市地下管线管理条例](原文/菏泽市地下管线管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c) | 43 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L48) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [3](菏泽市地下管线管理条例.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L168) · [第 7 条 · 义务](行为规范001.lean#L189) · [8](菏泽市地下管线管理条例.lean#L22) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 分项义务](条文补录301.lean#L140) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 事前履责分支核对](条文补录3701.lean#L68) · [第 14 条 · 义务接收对象核对](条文补录2901.lean#L40) · [第 15 条 · 工作日数余量](条文补录001.lean#L288) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 17 条 · 及时办理](条文补录1201.lean#L143) · [第 18 条 · 条件义务](条文补录401.lean#L184) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 21 条 · 条件义务](条文补录401.lean#L197) · [第 22 条 · 义务](行为规范001.lean#L197) · [第 23 条 · 条件义务](条文补录401.lean#L210) · [第 24 条 · 义务](行为规范001.lean#L201) · [第 25 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 26 条 · 分项义务](条文补录301.lean#L159) · [27](菏泽市地下管线管理条例.lean#L33) · [第 28 条 · 义务](行为规范001.lean#L205) · [第 29 条 · 义务](行为规范001.lean#L209) · [30](菏泽市地下管线管理条例.lean#L44) · [第 31 条 · 组织开展活动](条文补录1701.lean#L64) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L79) · [第 33 条 · 同句分段核对义务与义务](条文补录13001.lean#L12) · [第 34 条 · 义务](行为规范001.lean#L213) · [第 35 条 · 义务](行为规范001.lean#L217) · [第 36 条 · 规定要求核对](条文补录1401.lean#L52) · [第 37 条 · 义务](行为规范001.lean#L221) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 39 条 · 罚款区间](条文补录001.lean#L301) · [第 40 条 · 罚款区间](数值规则.lean#L40) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 42 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 43 条 · 何时开始施行](条文补录001.lean#L314) |
| [菏泽市城镇容貌和环境卫生管理条例](原文/菏泽市城镇容貌和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [3](菏泽市城镇容貌和环境卫生管理条例.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L117) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 9 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 10 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 11 条 · 办理管理主体](条文补录2201.lean#L90) · [12](菏泽市城镇容貌和环境卫生管理条例.lean#L22) · [第 13 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 14 条 · 禁止](行为规范001.lean#L258) · [第 15 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 义务](行为规范001.lean#L262) · [第 18 条 · 分项义务](条文补录301.lean#L196) · [第 19 条 · 义务和义务分句分别核对](条文补录10301.lean#L60) · [20](菏泽市城镇容貌和环境卫生管理条例.lean#L37) · [第 21 条 · 分项义务](条文补录301.lean#L217) · [第 22 条 · 禁止](行为规范001.lean#L266) · [第 23 条 · 禁止](行为规范001.lean#L270) · [第 24 条 · 阶段义务](条文补录501.lean#L106) · [第 25 条 · 分句条件义务](条文补录601.lean#L118) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L41) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 28 条 · 义务和义务分句分别核对](条文补录10301.lean#L76) · [29](菏泽市城镇容貌和环境卫生管理条例.lean#L48) · [第 30 条 · 分项义务](条文补录301.lean#L241) · [第 31 条 · 比例下限](条文补录101.lean#L171) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 34 条 · 在字限定与同案行为核对](条文补录8101.lean#L71) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 37 条 · 鼓励事项](条文补录1501.lean#L54) · [第 38 条 · 可选事项正反记录核对](条文补录9701.lean#L32) · [第 39 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 40 条 · 组织实施主体](条文补录2201.lean#L103) · [第 41 条 · 普遍义务](条文补录701.lean#L66) · [42](菏泽市城镇容貌和环境卫生管理条例.lean#L65) · [第 43 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 44 条 · 及时办理](条文补录1201.lean#L195) · [第 45 条 · 禁止行为](条文补录001.lean#L471) · [第 46 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 47 条 · 罚款区间](数值规则.lean#L68) · [第 48 条 · 任一情形](条文补录001.lean#L489) · [第 49 条 · 责令事项核对](条文补录2601.lean#L12) · [第 50 条 · 刑事责任分支](条文补录1001.lean#L65) · [51](菏泽市城镇容貌和环境卫生管理条例.lean#L76) |
| [菏泽市大气污染防治条例](原文/菏泽市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67) | 56 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L261) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 4 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) · [第 5 条 · 指定主体实际经办的核对](条文补录14203.lean#L44) · [第 6 条 · 并列两项任务](条文补录1101.lean#L247) · [第 7 条 · 普遍义务](条文补录701.lean#L79) · [第 8 条 · 层级履行核对](条文补录4701.lean#L178) · [第 9 条 · 义务](行为规范001.lean#L277) · [10](菏泽市大气污染防治条例.lean#L11) · [第 11 条 · 公示公开要求](条文补录2401.lean#L11) · [12](菏泽市大气污染防治条例.lean#L24) · [第 13 条 · 阶段义务](条文补录501.lean#L119) · [第 14 条 · 义务](行为规范001.lean#L281) · [第 15 条 · 条件义务](条文补录401.lean#L288) · [第 16 条 · 义务](行为规范001.lean#L285) · [第 17 条 · 周期办理](条文补录1201.lean#L208) · [第 18 条 · 义务](行为规范001.lean#L289) · [第 19 条 · 逐年办理](条文补录1201.lean#L221) · [第 20 条 · 义务](行为规范001.lean#L293) · [第 21 条 · 会同办理](条文补录1201.lean#L234) · [第 22 条 · 义务](行为规范001.lean#L297) · [第 23 条 · 义务](行为规范001.lean#L301) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 26 条 · 制定文件](条文补录1601.lean#L233) · [第 27 条 · 制定文件](条文补录1601.lean#L246) · [第 28 条 · 义务](行为规范001.lean#L305) · [第 29 条 · 明示途径核对](条文补录2701.lean#L25) · [第 30 条 · 单类引用要求核对](条文补录5201.lean#L27) · [第 31 条 · 数量下限](条文补录101.lean#L186) · [第 32 条 · 条件义务](条文补录401.lean#L301) · [第 33 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 35 条 · 鼓励与支持事项](条文补录1501.lean#L82) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L96) · [第 37 条 · 义务](行为规范001.lean#L309) · [第 38 条 · 条件禁止](条文补录401.lean#L314) · [第 39 条 · 并列四项任务](条文补录1101.lean#L260) · [第 40 条 · 办理程度核对](条文补录2501.lean#L91) · [第 41 条 · 并列两项任务](条文补录1101.lean#L273) · [第 42 条 · 分句条件义务](条文补录601.lean#L131) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 44 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 45 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 46 条 · 层级权限核对](条文补录4701.lean#L193) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 48 条 · 明示途径核对](条文补录2701.lean#L38) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 51 条 · 按属地及机关层级核对可选权限主体](条文补录25301.lean#L10) · [第 52 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 53 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 54 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 55 条 · 罚款区间](数值规则.lean#L81) · [第 56 条 · 何时开始施行](条文补录14202.lean#L48) |
| [菏泽市旅游促进条例](原文/菏泽市旅游促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd6290186e408179764ae) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L293) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L107) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 5 条 · 并列两项任务](条文补录1101.lean#L286) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L130) · [第 8 条 · 并列三项任务](条文补录1101.lean#L299) · [第 9 条 · 及时办理](条文补录1201.lean#L247) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 11 条 · 加强工作](条文补录1701.lean#L103) · [第 12 条 · 义务](行为规范001.lean#L323) · [第 13 条 · 并列两项任务](条文补录1101.lean#L312) · [14](菏泽市旅游促进条例.lean#L11) · [第 15 条 · 层级履行核对](条文补录4701.lean#L208) · [第 16 条 · 并列三项任务](条文补录1101.lean#L325) · [第 17 条 · 加强工作](条文补录1701.lean#L116) · [第 18 条 · 鼓励支持职责核对](条文补录2801.lean#L143) · [第 19 条 · 主体许可行为](条文补录901.lean#L25) · [第 20 条 · 并列三项任务](条文补录1101.lean#L338) · [第 21 条 · 义务](行为规范001.lean#L327) · [第 22 条 · 主体许可行为](条文补录901.lean#L38) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 24 条 · 鼓励事项](条文补录1501.lean#L110) · [25](菏泽市旅游促进条例.lean#L29) · [第 26 条 · 并列行为核对](条文补录2301.lean#L54) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L123) · [28](菏泽市旅游促进条例.lean#L43) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 30 条 · 何时开始施行](条文补录001.lean#L524) |
| [菏泽市水污染防治条例](原文/菏泽市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 地域和事项](条文补录301.lean#L309) · [第 3 条 · 行动优先性核对](条文补录2501.lean#L104) · [第 4 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 5 条 · 职责分工事项](条文补录801.lean#L71) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L272) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L285) · [第 8 条 · 并列三项任务](条文补录1101.lean#L351) · [第 9 条 · 指定主体实际经办的核对](条文补录14203.lean#L61) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 11 条 · 条件禁止](条文补录401.lean#L327) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 13 条 · 义务](行为规范001.lean#L334) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 15 条 · 义务](行为规范001.lean#L338) · [第 16 条 · 条件义务](条文补录401.lean#L340) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 19 条 · 并列两项任务](条文补录1101.lean#L364) · [第 20 条 · 并列两项任务](条文补录1101.lean#L377) · [第 21 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 22 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [第 23 条 · 并列义务](条文补录401.lean#L353) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 25 条 · 纳入或列入事项](条文补录1601.lean#L298) · [第 26 条 · 数量下限](条文补录101.lean#L209) · [第 27 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 29 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 30 条 · 制度运行与推行核对](条文补录7201.lean#L56) · [31](菏泽市水污染防治条例.lean#L11) · [32](菏泽市水污染防治条例.lean#L25) · [第 33 条 · 处理依据转引核对](条文补录14201.lean#L11) · [第 34 条 · 罚款区间](数值规则.lean#L94) · [第 35 条 · 罚款区间](条文补录001.lean#L537) · [第 36 条 · 罚款区间](条文补录001.lean#L551) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 38 条 · 何时开始施行](条文补录14202.lean#L62) |
| [菏泽市烟花爆竹燃放管理条例](原文/菏泽市烟花爆竹燃放管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e103cfd22079d) | 20 | [1](菏泽市烟花爆竹燃放管理条例.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L325) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 4 条 · 职责分工事项](条文补录801.lean#L86) · [第 5 条 · 分句条件义务](条文补录601.lean#L144) · [6](菏泽市烟花爆竹燃放管理条例.lean#L22) · [7](菏泽市烟花爆竹燃放管理条例.lean#L35) · [8](菏泽市烟花爆竹燃放管理条例.lean#L59) · [9](菏泽市烟花爆竹燃放管理条例.lean#L74) · [第 10 条 · 分项禁止](条文补录301.lean#L342) · [11](菏泽市烟花爆竹燃放管理条例.lean#L85) · [12](菏泽市烟花爆竹燃放管理条例.lean#L96) · [13](菏泽市烟花爆竹燃放管理条例.lean#L107) · [第 14 条 · 转引和本地补充规定](条文补录10501.lean#L88) · [第 15 条 · 罚款区间](数值规则.lean#L111) · [第 16 条 · 罚款区间](条文补录001.lean#L565) · [第 17 条 · 罚款区间](条文补录001.lean#L578) · [18](菏泽市烟花爆竹燃放管理条例.lean#L120) · [第 19 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 20 条 · 何时开始施行](条文补录001.lean#L591) |
| [菏泽市牡丹产业发展促进条例](原文/菏泽市牡丹产业发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a105354d82f3c) | 48 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L362) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L56) · [第 4 条 · 义务](行为规范001.lean#L43) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L47) · [第 7 条 · 义务](行为规范001.lean#L51) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 9 条 · 鼓励事项](条文补录1501.lean#L138) · [第 10 条 · 加强工作](条文补录1701.lean#L129) · [第 11 条 · 义务](行为规范001.lean#L55) · [12](菏泽市牡丹产业发展促进条例.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L59) · [第 14 条 · 层级履行核对](条文补录4701.lean#L223) · [第 15 条 · 层级履行核对](条文补录4701.lean#L238) · [第 16 条 · 鼓励事项](条文补录1501.lean#L152) · [第 17 条 · 规定要求核对](条文补录1401.lean#L117) · [第 18 条 · 鼓励与支持事项](条文补录1501.lean#L166) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 21 条 · 并列两项任务](条文补录1101.lean#L390) · [第 22 条 · 并列两项任务](条文补录1101.lean#L403) · [第 23 条 · 义务](行为规范001.lean#L63) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L180) · [第 25 条 · 推动职责核对](条文补录2801.lean#L156) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 27 条 · 义务](行为规范001.lean#L67) · [第 28 条 · 义务](行为规范001.lean#L71) · [第 29 条 · 支持职责核对](条文补录2801.lean#L169) · [第 30 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 31 条 · 逐年活动月份核对](条文补录11301.lean#L11) · [第 32 条 · 层级履行核对](条文补录4701.lean#L253) · [第 33 条 · 并列两项任务](条文补录1101.lean#L416) · [第 34 条 · 义务](行为规范001.lean#L75) · [第 35 条 · 义务](行为规范001.lean#L79) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 37 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 38 条 · 层级履行核对](条文补录4701.lean#L268) · [第 39 条 · 鼓励事项](条文补录1501.lean#L194) · [第 40 条 · 义务](行为规范001.lean#L83) · [第 41 条 · 并列三项任务](条文补录1101.lean#L429) · [第 42 条 · 义务](行为规范001.lean#L87) · [第 43 条 · 鼓励事项](条文补录1501.lean#L208) · [第 44 条 · 加强工作](条文补录1701.lean#L142) · [第 45 条 · 责任转致核对](条文补录3301.lean#L54) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 47 条 · 定义的列明主体择一核对](条文补录7301.lean#L26) · [第 48 条 · 何时开始施行](条文补录14202.lean#L76) |
| [菏泽市物业管理条例](原文/菏泽市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b0cb071cb6) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 地域和事项](条文补录301.lean#L378) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 直接负责事项](条文补录801.lean#L116) · [第 5 条 · 义务](行为规范001.lean#L345) · [第 6 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 7 条 · 期限余量](数值规则.lean#L124) · [第 8 条 · 条件许可行为](条文补录901.lean#L51) · [第 9 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 10 条 · 数量上限](条文补录101.lean#L222) · [第 11 条 · 日数余量](条文补录001.lean#L604) · [第 12 条 · 义务](行为规范001.lean#L349) · [第 13 条 · 日数余量](条文补录001.lean#L620) · [第 14 条 · 义务](行为规范001.lean#L353) · [第 15 条 · 日数余量](条文补录001.lean#L644) · [16](菏泽市物业管理条例.lean#L11) · [第 17 条 · 义务](行为规范001.lean#L357) · [第 18 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 19 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 20 条 · 禁止行为](条文补录001.lean#L661) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L49) · [22](菏泽市物业管理条例.lean#L31) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 24 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L44) · [第 28 条 · 工作日数余量](条文补录001.lean#L684) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L155) · [第 30 条 · 阶段义务](条文补录501.lean#L132) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 32 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 33 条 · 分句条件义务](条文补录601.lean#L157) · [第 34 条 · 条件许可行为](条文补录901.lean#L64) · [第 35 条 · 及时办理](条文补录1201.lean#L260) · [第 36 条 · 日数余量](条文补录001.lean#L700) · [第 37 条 · 周期办理](条文补录1201.lean#L273) · [第 38 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 39 条 · 罚款区间](条文补录001.lean#L715) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 41 条 · 何时开始施行](条文补录14202.lean#L93) |
| [菏泽市餐厨废弃物管理条例](原文/菏泽市餐厨废弃物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757887f5734a6f) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L394) · [第 3 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 5 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 鼓励与支持事项](条文补录1501.lean#L236) · [第 7 条 · 并列三项任务](条文补录1101.lean#L455) · [第 8 条 · 义务](行为规范001.lean#L375) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 10 条 · 义务](行为规范001.lean#L379) · [第 11 条 · 义务](行为规范001.lean#L383) · [第 12 条 · 义务](行为规范001.lean#L387) · [第 13 条 · 义务](行为规范001.lean#L391) · [第 14 条 · 分项义务](条文补录301.lean#L410) · [第 15 条 · 分项义务](条文补录301.lean#L428) · [第 16 条 · 分项义务](条文补录301.lean#L446) · [第 17 条 · 分项禁止](条文补录301.lean#L464) · [第 18 条 · 并列三项任务](条文补录1101.lean#L468) · [第 19 条 · 义务](行为规范001.lean#L395) · [第 20 条 · 条件义务](条文补录401.lean#L418) · [21](菏泽市餐厨废弃物管理条例.lean#L11) · [第 22 条 · 有外部责任规定时转引](条文补录10501.lean#L126) · [第 23 条 · 罚款区间](条文补录001.lean#L759) · [第 24 条 · 罚款区间](条文补录001.lean#L772) · [第 25 条 · 罚款区间](条文补录001.lean#L789) · [第 26 条 · 罚款区间](数值规则.lean#L154) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 28 条 · 何时开始施行](条文补录001.lean#L806) |
| [菏泽市优化营商环境条例](原文/菏泽市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L36) · [第 3 条 · 并列三项任务](条文补录1101.lean#L39) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 6 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 7 条 · 并列三项任务](条文补录1101.lean#L52) · [第 8 条 · 义务](行为规范001.lean#L117) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 11 条 · 并列四项任务](条文补录1101.lean#L65) · [第 12 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 14 条 · 义务](行为规范001.lean#L121) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 16 条 · 层级履行核对](条文补录4701.lean#L43) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 18 条 · 制定文件](条文补录1601.lean#L77) · [第 19 条 · 分句条件义务](条文补录601.lean#L27) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 21 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L90) · [第 23 条 · 义务](行为规范001.lean#L125) · [第 24 条 · 条件禁令分支核对](条文补录3701.lean#L26) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 26 条 · 义务](行为规范001.lean#L129) · [第 27 条 · 单独分句中的履行义务](条文补录16401.lean#L11) · [第 28 条 · 并列五项任务](条文补录1101.lean#L78) · [第 29 条 · 加强工作](条文补录1701.lean#L12) · [第 30 条 · 并列两项任务](条文补录1101.lean#L91) · [第 31 条 · 并列四项任务](条文补录1101.lean#L104) · [第 32 条 · 实施事项](条文补录1701.lean#L25) · [第 33 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 34 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 35 条 · 分句条件义务](条文补录601.lean#L40) · [第 36 条 · 条件义务](条文补录401.lean#L28) · [第 37 条 · 机构身份与应办事项记录](条文补录13401.lean#L28) · [第 38 条 · 阶段义务](条文补录501.lean#L15) · [第 39 条 · 健全或完善事项](条文补录1601.lean#L103) · [第 40 条 · 并列两项任务](条文补录1101.lean#L117) · [第 41 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 42 条 · 并列两项任务](条文补录1101.lean#L130) · [第 43 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 44 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 46 条 · 层级履行核对](条文补录4701.lean#L58) · [第 47 条 · 义务](行为规范001.lean#L133) · [第 48 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 50 条 · 何时开始施行](条文补录001.lean#L27) |
| [菏泽市儿童友好城市建设促进条例](原文/菏泽市儿童友好城市建设促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L68) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L116) · [第 7 条 · 推进职责核对](条文补录2801.lean#L13) · [第 8 条 · 推进职责核对](条文补录2801.lean#L26) · [第 9 条 · 支持职责核对](条文补录2801.lean#L39) · [第 10 条 · 并列四项任务](条文补录1101.lean#L143) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L129) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 13 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 14 条 · 办理程度核对](条文补录2501.lean#L39) · [第 15 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 16 条 · 并列两项任务](条文补录1101.lean#L156) · [第 17 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 18 条 · 层级履行核对](条文补录4701.lean#L73) · [第 19 条 · 层级履行核对](条文补录4701.lean#L88) · [第 20 条 · 周期办理](条文补录1201.lean#L65) · [第 21 条 · 加强工作](条文补录1701.lean#L38) · [第 22 条 · 加强工作](条文补录1701.lean#L51) · [第 23 条 · 并列两项任务](条文补录1101.lean#L169) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 25 条 · 义务](行为规范001.lean#L175) · [第 26 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 27 条 · 并列三项任务](条文补录1101.lean#L182) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 29 条 · 支持职责核对](条文补录2801.lean#L52) · [第 30 条 · 层级履行核对](条文补录4701.lean#L103) · [第 31 条 · 并列两项任务](条文补录1101.lean#L195) · [第 32 条 · 制定文件](条文补录1601.lean#L155) · [第 33 条 · 何时开始施行](条文补录001.lean#L153) |
| [菏泽市养犬管理条例](原文/菏泽市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 及时办理](条文补录1201.lean#L78) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 6 条 · 村居委员会职责](条文补录701.lean#L53) · [第 7 条 · 鼓励事项](条文补录1501.lean#L26) · [第 8 条 · 并列主体的权利行使](条文补录14802.lean#L11) · [第 9 条 · 日数余量](条文补录001.lean#L166) · [第 10 条 · 日数余量](条文补录001.lean#L183) · [第 11 条 · 工作日数余量](条文补录001.lean#L201) · [第 12 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 13 条 · 期限余量](数值规则.lean#L24) · [第 14 条 · 周期办理](条文补录1201.lean#L91) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 17 条 · 日数余量](条文补录001.lean#L215) · [第 18 条 · 逐项履行和适用性核对](条文补录7901.lean#L29) · [第 19 条 · 分项义务](条文补录301.lean#L85) · [第 20 条 · 禁令和义务分句分别核对](条文补录10301.lean#L12) · [第 21 条 · 立即办理](条文补录1201.lean#L104) · [第 22 条 · 分项义务](条文补录301.lean#L105) · [第 23 条 · 罚款区间](条文补录001.lean#L231) · [第 24 条 · 罚款区间](条文补录001.lean#L249) · [第 25 条 · 分句明示条件·完整前件与排除分支](条文补录16101.lean#L11) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 27 条 · 何时开始施行](条文补录001.lean#L262) |
| [菏泽市城乡规划条例](原文/菏泽市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L180) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L26) · [第 5 条 · 制定编制主体](条文补录2201.lean#L38) · [第 6 条 · 规划方案核对](条文补录1401.lean#L65) · [第 7 条 · 并列义务](条文补录401.lean#L223) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L181) · [第 9 条 · 事项发生阶段核对](条文补录7001.lean#L41) · [第 10 条 · 事项发生阶段核对](条文补录7001.lean#L56) · [第 11 条 · 组织实施主体](条文补录2201.lean#L51) · [第 12 条 · 组织实施主体](条文补录2201.lean#L64) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 15 条 · 明示办理依据核对](条文补录6301.lean#L26) · [第 16 条 · 规划方案核对](条文补录1401.lean#L78) · [第 17 条 · 义务和义务分句分别核对](条文补录10301.lean#L28) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 19 条 · 阶段义务](条文补录501.lean#L54) · [第 20 条 · 日数余量](条文补录001.lean#L327) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 22 条 · 报请批准或通过与结果记录](条文补录11601.lean#L13) · [第 23 条 · 依规办理核对](条文补录3801.lean#L26) · [第 24 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 25 条 · 义务和义务分句分别核对](条文补录10301.lean#L44) · [第 26 条 · 义务](行为规范001.lean#L228) · [第 27 条 · 数量上限](条文补录101.lean#L78) · [第 28 条 · 阶段义务](条文补录501.lean#L67) · [第 29 条 · 并列行为核对](条文补录2301.lean#L40) · [第 30 条 · 禁止行为明示修饰语核对](条文补录7601.lean#L140) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 32 条 · 条件禁止](条文补录401.lean#L236) · [第 33 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 34 条 · 数量上限](条文补录101.lean#L90) · [第 35 条 · 依指定依据办理](条文补录1201.lean#L156) · [第 36 条 · 条件义务](条文补录401.lean#L249) · [第 37 条 · 数量下限](条文补录101.lean#L102) · [第 38 条 · 数量上限](条文补录101.lean#L118) · [第 39 条 · 期限余量](数值规则.lean#L53) · [第 40 条 · 条件义务](条文补录401.lean#L262) · [第 41 条 · 数量上限](条文补录101.lean#L131) · [第 42 条 · 义务](行为规范001.lean#L232) · [第 43 条 · 阶段义务](条文补录501.lean#L80) · [第 44 条 · 阶段义务](条文补录501.lean#L93) · [第 45 条 · 向字限定与同案行为核对](条文补录8101.lean#L56) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 47 条 · 数量上限](条文补录101.lean#L143) · [第 48 条 · 按参照援引核对办理](条文补录9401.lean#L50) · [第 49 条 · 并列三项任务](条文补录1101.lean#L221) · [第 50 条 · 逐年办理](条文补录1201.lean#L169) · [第 51 条 · 分句条件义务](条文补录601.lean#L105) · [第 52 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 53 条 · 日数余量](条文补录001.lean#L342) · [第 54 条 · 责任转致核对](条文补录3301.lean#L40) · [第 55 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L109) · [第 57 条 · 罚款区间](条文补录001.lean#L356) · [第 58 条 · 何时开始施行](条文补录001.lean#L370) |
| [菏泽市城市绿化条例](原文/菏泽市城市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L66) · [第 2 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L12) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L194) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 并列三项任务](条文补录1101.lean#L234) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 8 条 · 健全或完善事项](条文补录1601.lean#L207) · [第 9 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L275) · [第 11 条 · 标准规范核对](条文补录1401.lean#L91) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 13 条 · 层级履行核对](条文补录4701.lean#L163) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L40) · [第 18 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L30) · [第 19 条 · 行动优先性核对](条文补录2501.lean#L78) · [第 20 条 · 日数余量](条文补录001.lean#L383) · [第 21 条 · 禁止行为与对象同案核对](条文补录7601.lean#L156) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 23 条 · 办理管理主体](条文补录2201.lean#L77) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L83) · [第 25 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 26 条 · 禁止行为](条文补录001.lean#L397) · [第 27 条 · 禁止](行为规范001.lean#L239) · [第 28 条 · 禁止](行为规范001.lean#L243) · [第 29 条 · 规定要求核对](条文补录1401.lean#L104) · [第 30 条 · 工作日数余量](条文补录001.lean#L418) · [第 31 条 · 会同办理](条文补录1201.lean#L182) · [第 32 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 33 条 · 义务](行为规范001.lean#L247) · [第 34 条 · 义务](行为规范001.lean#L251) · [第 35 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 36 条 · 罚款区间](条文补录001.lean#L432) · [第 37 条 · 倍数罚款](条文补录101.lean#L155) · [第 38 条 · 罚款区间](条文补录001.lean#L445) · [第 39 条 · 罚款区间](条文补录001.lean#L458) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [42](施行日期.lean#L1) |
| [菏泽市文明行为促进条例](原文/菏泽市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12) | 22 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L84) · [第 2 条 · 地域和事项](条文补录301.lean#L277) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 村居委员会职责](条文补录701.lean#L92) · [第 5 条 · 义务](行为规范001.lean#L316) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L75) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 11 条 · 按项核对政策支持](条文补录9301.lean#L46) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 13 条 · 加强工作](条文补录1701.lean#L77) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L259) · [第 15 条 · 加强工作](条文补录1701.lean#L90) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 17 条 · 主体权利行使](条文补录901.lean#L12) · [第 18 条 · 转引和本地补充规定](条文补录10501.lean#L69) · [第 19 条 · 罚款上限](条文补录101.lean#L198) · [第 20 条 · 责令事项核对](条文补录2601.lean#L26) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 22 条 · 何时开始施行](条文补录001.lean#L511) |
| [菏泽市非物质文化遗产条例](原文/菏泽市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c7bcc9600c00) | 25 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 4 条 · 结合情形核对](条文补录2701.lean#L77) · [第 5 条 · 组织活动](条文补录1701.lean#L155) · [第 6 条 · 村居委员会职责](条文补录701.lean#L131) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L222) · [第 8 条 · 日数余量](条文补录001.lean#L730) · [第 9 条 · 并列义务](条文补录401.lean#L366) · [第 10 条 · 按项核对可选方式](条文补录9301.lean#L63) · [第 11 条 · 制定编制主体](条文补录2201.lean#L116) · [第 12 条 · 条件禁止](条文补录401.lean#L379) · [第 13 条 · 条件义务](条文补录401.lean#L392) · [第 14 条 · 可选办理方式](条文补录3101.lean#L96) · [第 15 条 · 并列两项任务](条文补录1101.lean#L442) · [第 16 条 · 组织活动](条文补录1701.lean#L168) · [第 17 条 · 条件禁止](条文补录401.lean#L405) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 19 条 · 义务](行为规范001.lean#L364) · [第 20 条 · 义务](行为规范001.lean#L368) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 22 条 · 转引和本地补充规定](条文补录10501.lean#L107) · [第 23 条 · 罚款区间](数值规则.lean#L141) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 25 条 · 何时开始施行](条文补录001.lean#L746) |
| [菏泽市黄河水资源节约集约利用促进条例](原文/菏泽市黄河水资源节约集约利用促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域和事项](条文补录301.lean#L483) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L144) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L182) · [第 6 条 · 层级履行核对](条文补录4701.lean#L283) · [第 7 条 · 义务](行为规范001.lean#L402) · [第 8 条 · 配合职责核对](条文补录2801.lean#L195) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 10 条 · 条件义务](条文补录401.lean#L431) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L90) · [第 12 条 · 加强工作力度核对](条文补录2801.lean#L208) · [第 13 条 · 并列五项任务](条文补录1101.lean#L481) · [第 14 条 · 建立与健全事项](条文补录1601.lean#L311) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 17 条 · 并列四项任务](条文补录1101.lean#L494) · [第 18 条 · 组织开展活动](条文补录1701.lean#L181) · [第 19 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 20 条 · 何时开始施行](条文补录001.lean#L819) |

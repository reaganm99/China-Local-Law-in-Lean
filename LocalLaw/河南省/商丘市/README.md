# 商丘市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **16 件**。其中 16 件合计 **550 条**，0 件条数待核。已开始 16 件，含 467 条规则和 14 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [商丘古城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第二十八条　归德府古城内的消防设施、消防通道，应当按照消防技术标准和规范设置。确因古城保护需要，无法按照标准和规范设置的，由消防救援机构会同自然资源和规划主管部门制定相应的防火安全保护方案。
> 归德府古城内的单位和个人应当做好消防工作，按照有关法律法规和技术规范配备相应的消防器材。
> 禁止在归德府古城内经营或者储存易燃易爆、有毒有害物品。

[第 28 条 · 归德府古城内特定物品经营和储存禁令 · 查看 Lean 形式化](商丘古城保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归德府古城内特定物品经营和储存禁令。在古城内经营或者储存易燃易爆、有毒有害物品，适用禁令。 -/
def prohibitedGoodsActivity (inOldCity listedGoods sellingOrOperating storing : Bool) : Bool :=
  inOldCity && listedGoods && (sellingOrOperating || storing)

theorem listedGoodsBusinessProhibited (storing : Bool) :
    prohibitedGoodsActivity true true true storing = true := by
  simp [prohibitedGoodsActivity]

example : prohibitedGoodsActivity true true false true = true := by decide
example : prohibitedGoodsActivity false true true true = false := by decide
example : prohibitedGoodsActivity true false true true = false := by decide
```

</details>

> 第三十二条　归德府古城内禁止露天烧烤食品，禁止焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘或者恶臭气体的物质。

[第 32 条 · 归德府古城内露天烧烤与焚烧禁令 · 查看 Lean 形式化](商丘古城保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 归德府古城内露天烧烤与焚烧禁令。古城内露天烧烤食品即受禁止。焚烧则以物质明列或者产生有毒有害烟尘、恶臭气体为条件。 -/
def prohibitedOpenAirActivity
    (inOldCity outdoorFoodGrilling burning listedMaterial harmfulSmoke foulGas : Bool) : Bool :=
  inOldCity && (outdoorFoodGrilling || (burning && (listedMaterial || harmfulSmoke || foulGas)))

theorem unlistedOdorousBurningProhibited :
    prohibitedOpenAirActivity true false true false false true = true := by decide

example : prohibitedOpenAirActivity true true false false false false = true := by decide
example : prohibitedOpenAirActivity true false true true false false = true := by decide
example : prohibitedOpenAirActivity true false true false false false = false := by decide
```

</details>

### [商丘市农田机井沟渠管护条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049)

索引公布日 2025-10-20，施行日 2026-01-01。

> 第七条　乡镇人民政府、街道办事处履行以下农田机井管护责任：
> （一）明确管护主体，建立管护机制，开展管护人员培训，对机井管护主体的履约情况进行监督；
> （二）确定维修员，对维修员的工作进行监督指导；
> （三）指导管护主体建立机井设备储备库，储备电力设施、管件、水泵等易损配件；
> （四）对辖区内机井登记造册，建立台账，及时更新机井信息，动态管理；
> （五）设置机井管护公示牌和警示标志等标识。

[第 7 条 · 乡镇和街道的农田机井台账责任 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道的农田机井台账责任。对辖区内农田机井登记造册，并建立台账、及时更新信息和动态管理。 -/
def meetsWellRegisterDuties
    (registered ledgerEstablished timelyUpdates dynamicManagement : Bool) : Bool :=
  registered && ledgerEstablished && timelyUpdates && dynamicManagement

theorem registerWithoutTimelyUpdatesFails (dynamicManagement : Bool) :
    meetsWellRegisterDuties true true false dynamicManagement = false := by
  simp [meetsWellRegisterDuties]

example : meetsWellRegisterDuties true true true true = true := by decide
example : meetsWellRegisterDuties false true true true = false := by decide
```

</details>

> 第十条　报废农田机井应当由县（市）、区人民政府按照规定组织专家进行认定，由乡镇人民政府、街道办事处负责处置工作，消除安全隐患，恢复地貌。

[第 10 条 · 报废农田机井认定和处置 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 报废农田机井认定和处置。县级人民政府依规组织专家认定，乡镇或者街道负责处置，消除安全隐患并恢复地貌。 -/
def meetsWellRetirementDuties
    (countyOrganizedExpertDetermination townOrStreetDisposed hazardsResolved terrainRestored :
      Bool) : Bool :=
  countyOrganizedExpertDetermination && townOrStreetDisposed && hazardsResolved && terrainRestored

theorem restoringTerrainRequired (hazardsResolved : Bool) :
    meetsWellRetirementDuties true true hazardsResolved false = false := by
  simp [meetsWellRetirementDuties]

example : meetsWellRetirementDuties true true true true = true := by decide
example : meetsWellRetirementDuties false true true true = false := by decide
```

</details>

> 第十三条　乡镇人民政府、街道办事处履行以下沟渠管护责任：
> （一）建立健全沟渠管护机制和管护队伍，组织开展日常巡查，增加汛前巡查频次；
> （二）组织实施田沟、路沟、村沟和干渠、支渠、斗渠、农渠等沟渠的清淤、疏浚、边坡加固等管护工作；
> （三）组织实施沟渠配套的桥涵、水闸、提灌站等设施管护工作；
> （四）督促指导村民委员会落实管护责任，协调跨行政村沟渠及其配套设施管护工作。

[第 13 条 · 乡镇和街道的沟渠巡查责任 · 查看 Lean 形式化](商丘市农田机井沟渠管护条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 乡镇和街道的沟渠巡查责任。建立健全管护机制和队伍并组织日常巡查，汛前须增加巡查频次。 -/
def meetsDitchPatrolDuties
    (mechanism team routinePatrol : Bool) (routineFrequency preFloodFrequency : Nat) : Bool :=
  mechanism && team && routinePatrol && decide (routineFrequency < preFloodFrequency)

theorem unchangedPatrolFrequencyFails (frequency : Nat) :
    meetsDitchPatrolDuties true true true frequency frequency = false := by
  simp [meetsDitchPatrolDuties]

example : meetsDitchPatrolDuties true true true 2 3 = true := by decide
example : meetsDitchPatrolDuties true true true 3 2 = false := by decide
example : meetsDitchPatrolDuties true false true 2 3 = false := by decide
```

</details>

### [商丘市城市供水条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第十一条　用水单位自行建设的与城市公共供水管道连接的管道及其附属设施，其设计方案技术审查和竣工验收应当有城市公共供水企业参与；验收合格后，方可与城市公共供水管网连接使用。

[第 11 条 · 用水单位自建连接设施的审查与验收 · 查看 Lean 形式化](商丘市城市供水条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用水单位自建连接设施的审查与验收。用水单位自建的连接管道及附属设施，公共供水企业须参与技术审查和竣工验收。连接使用以验收合格为前提。 -/
def meetsConnectionRequirements
    (supplierInDesignReview supplierInAcceptance acceptancePassed : Bool) : Bool :=
  supplierInDesignReview && supplierInAcceptance && acceptancePassed

theorem reviewAndParticipationDoNotReplaceAcceptance
    (designParticipation acceptanceParticipation : Bool) :
    meetsConnectionRequirements designParticipation acceptanceParticipation false = false := by
  simp [meetsConnectionRequirements]

example : meetsConnectionRequirements true true true = true := by decide
example : meetsConnectionRequirements true false true = false := by decide
```

</details>

> 第二十五条　城市公共供水企业应当与用户依法签订供用水合同，主要内容包括：水质水压标准、收费标准、结算方式、服务范围、供水设施维护责任、违约责任以及约定的其他事项。

[第 25 条 · 公共供水企业与用户的供用水合同 · 查看 Lean 形式化](商丘市城市供水条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 公共供水企业与用户的供用水合同。合同须依法签订，列入水质水压标准、收费标准、结算方式、服务范围、设施维护责任、违约责任及双方约定的其他事项。 -/
def meetsWaterContractRequirements
    (lawfullySigned qualityAndPressure rates settlement serviceScope maintenance breach
      agreedOtherTermsIncluded : Bool) : Bool :=
  lawfullySigned && qualityAndPressure && rates && settlement && serviceScope &&
    maintenance && breach && agreedOtherTermsIncluded

theorem missingBreachTermsFailsContractRequirements (otherTerms : Bool) :
    meetsWaterContractRequirements true true true true true true false otherTerms = false := by
  simp [meetsWaterContractRequirements]

example : meetsWaterContractRequirements true true true true true true true true = true := by decide
example : meetsWaterContractRequirements true true true false true true true true = false := by decide
```

</details>

> 第三十七条　二次供水设施管理单位对二次供水水质每半年至少检测一次；对二次供水设施每半年至少清洗、消毒一次，并建立清洗、消毒档案。
> 二次供水设施管理单位应当于清洗、消毒三日前在供水区域内发布公告，清洗、消毒后应当委托具有相应资质的水质检测机构对水质进行检测，检测合格后方可投入使用，将检测结果记入相关档案，并向用户公开。

[第 37 条 · 二次供水定期维护与复用的管理条件 · 查看 Lean 形式化](商丘市城市供水条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 二次供水定期维护与复用的管理条件。每半年至少各检测、清洗消毒一次，建立档案。清洗消毒三日前在供水区域公告，完成后由有资质机构检测合格才可复用，并记录和公开结果。 -/
def meetsHalfYearDuties (tests cleaningAndDisinfection : Nat) (maintenanceArchived : Bool) : Bool :=
  decide (1 ≤ tests ∧ 1 ≤ cleaningAndDisinfection) && maintenanceArchived

def meetsResumptionRequirements
    (noticeDays : Nat) (localNotice qualifiedTestingAfterCleaning passed archived published : Bool) :
    Bool :=
  decide (3 ≤ noticeDays) && localNotice && qualifiedTestingAfterCleaning && passed && archived &&
    published

theorem cleaningNoticeBoundary :
    meetsResumptionRequirements 3 true true true true true = true ∧
      meetsResumptionRequirements 2 true true true true true = false := by decide

example : meetsHalfYearDuties 1 1 true = true := by decide
example : meetsHalfYearDuties 2 0 true = false := by decide
example : meetsResumptionRequirements 3 true true false true true = false := by decide
```

</details>

### [商丘市黄河故道生态林保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53)

索引公布日 2026-08-19。

> 第十九条　本条例自2026年10月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [商丘古城保护条例](原文/商丘古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5) | 45 | [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 事后履责分支核对](条文补录3701.lean#L12) · [第 7 条 · 制定编制主体](条文补录2201.lean#L12) · [第 8 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [第 10 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 数量上限](条文补录101.lean#L13) · [第 12 条 · 义务限定核对·实施方](条文补录10001.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L16) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 19 条 · 义务](行为规范001.lean#L20) · [第 20 条 · 义务](行为规范001.lean#L24) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 22 条 · 义务](行为规范001.lean#L28) · [第 23 条 · 分句条件禁止](条文补录601.lean#L27) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L12) · [28](商丘古城保护条例.lean#L11) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 30 条 · 义务](行为规范001.lean#L32) · [32](商丘古城保护条例.lean#L29) · [第 33 条 · 禁止行为](条文补录001.lean#L14) · [第 34 条 · 禁止行为](条文补录001.lean#L32) · [第 35 条 · 禁止行为](条文补录001.lean#L50) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 38 条 · 罚款区间](条文补录001.lean#L69) · [第 39 条 · 罚款区间](条文补录001.lean#L84) · [第 40 条 · 罚款区间](数值规则.lean#L11) · [第 41 条 · 罚款区间](条文补录001.lean#L101) · [第 42 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 43 条 · 罚款区间](条文补录001.lean#L115) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L13) |
| [商丘市农田机井沟渠管护条例](原文/商丘市农田机井沟渠管护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L87) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 4 条 · 直接负责事项](条文补录801.lean#L71) · [第 5 条 · 公示公开要求](条文补录2401.lean#L11) · [7](商丘市农田机井沟渠管护条例.lean#L11) · [第 8 条 · 直接负责事项](条文补录801.lean#L86) · [第 9 条 · 两项义务分句核对](条文补录4901.lean#L12) · [10](商丘市农田机井沟渠管护条例.lean#L32) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [13](商丘市农田机井沟渠管护条例.lean#L49) · [第 14 条 · 分工和明示地域核对](条文补录6801.lean#L10) · [第 15 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 17 条 · 任一情形](条文补录001.lean#L219) · [第 19 条 · 禁止](行为规范001.lean#L65) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 21 条 · 责任转致核对](条文补录3301.lean#L12) · [第 22 条 · 施行日](条文补录001.lean#L236) |
| [商丘市城市供水条例](原文/商丘市城市供水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L91) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 并列时效核对](条文补录2301.lean#L26) · [第 7 条 · 会同办理](条文补录1201.lean#L65) · [第 8 条 · 鼓励事项](条文补录1501.lean#L12) · [第 9 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 10 条 · 阶段义务](条文补录501.lean#L28) · [11](商丘市城市供水条例.lean#L11) · [第 13 条 · 条件义务](条文补录401.lean#L93) · [第 14 条 · 办理管理主体](条文补录2201.lean#L51) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 16 条 · 阶段义务](条文补录501.lean#L41) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 18 条 · 义务](行为规范001.lean#L72) · [第 19 条 · 禁止行为](条文补录001.lean#L249) · [第 20 条 · 义务](行为规范001.lean#L76) · [第 21 条 · 分句条件义务](条文补录601.lean#L131) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 23 条 · 并列义务](条文补录401.lean#L106) · [第 24 条 · 义务](行为规范001.lean#L80) · [25](商丘市城市供水条例.lean#L28) · [第 27 条 · 履行方式限定核对](条文补录6201.lean#L26) · [第 28 条 · 并列行为核对](条文补录2301.lean#L40) · [第 29 条 · 条件许可行为](条文补录901.lean#L25) · [第 30 条 · 逐项禁令核对](条文补录4301.lean#L12) · [第 32 条 · 并列公开核对](条文补录2301.lean#L54) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L64) · [第 34 条 · 条件义务](条文补录401.lean#L119) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [37](商丘市城市供水条例.lean#L46) · [第 38 条 · 立即办理](条文补录1201.lean#L78) · [第 39 条 · 义务](行为规范001.lean#L84) · [第 40 条 · 分句条件义务](条文补录601.lean#L157) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 任一情形](条文补录001.lean#L273) · [第 43 条 · 罚款区间](条文补录001.lean#L290) · [第 44 条 · 罚款区间](数值规则.lean#L50) · [第 45 条 · 任一情形](条文补录001.lean#L306) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) |
| [商丘市中小学校幼儿园规划建设条例](原文/商丘市中小学校幼儿园规划建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706) | 42 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 4 条 · 协助职责核对](条文补录2801.lean#L13) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 7 条 · 会同办理](条文补录1201.lean#L13) · [第 8 条 · 组织活动](条文补录1701.lean#L12) · [第 9 条 · 规定要求核对](条文补录1401.lean#L26) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 11 条 · 数量上限](条文补录101.lean#L24) · [第 12 条 · 履行方式限定核对](条文补录6201.lean#L10) · [第 13 条 · 分项义务](条文补录301.lean#L32) · [第 14 条 · 日数余量](条文补录001.lean#L131) · [第 15 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 16 条 · 条件下的两项义务](条文补录601.lean#L40) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 18 条 · 会同分工核对](条文补录4401.lean#L12) · [第 19 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 20 条 · 并列义务](条文补录401.lean#L28) · [第 21 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 24 条 · 禁止](行为规范001.lean#L39) · [第 26 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 27 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L26) · [第 29 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 配套多阶段核对](条文补录5601.lean#L11) · [第 31 条 · 义务](行为规范001.lean#L43) · [第 32 条 · 义务](行为规范001.lean#L47) · [第 33 条 · 义务](行为规范001.lean#L51) · [第 34 条 · 办理管理主体](条文补录2201.lean#L25) · [第 35 条 · 法律法规转致](条文补录1001.lean#L26) · [第 36 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 38 条 · 限期指令核对](条文补录2601.lean#L12) · [第 39 条 · 罚款区间](数值规则.lean#L24) · [第 40 条 · 条件许可行为](条文补录901.lean#L12) · [第 42 条 · 施行日](条文补录001.lean#L146) |
| [商丘市中心城区河道保护管理条例](原文/商丘市中心城区河道保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3) | 23 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L14) · [第 4 条 · 职责分工事项](条文补录801.lean#L41) · [第 6 条 · 义务](行为规范001.lean#L58) · [第 7 条 · 规划方案核对](条文补录1401.lean#L39) · [第 8 条 · 规定要求核对](条文补录1401.lean#L52) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 条件义务](条文补录401.lean#L54) · [第 11 条 · 数量上限](条文补录101.lean#L42) · [第 12 条 · 条件义务](条文补录401.lean#L67) · [第 13 条 · 加强工作](条文补录1701.lean#L25) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 并列四项任务](条文补录1101.lean#L13) · [第 16 条 · 会同办理](条文补录1201.lean#L26) · [第 17 条 · 禁止行为](条文补录001.lean#L159) · [第 18 条 · 罚款区间](数值规则.lean#L37) · [第 19 条 · 责令事项核对](条文补录2601.lean#L26) · [第 20 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 21 条 · 法律法规转致](条文补录1001.lean#L52) · [第 22 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 23 条 · 施行日](条文补录001.lean#L180) |
| [商丘市人大代表联络站工作条例](原文/商丘市人大代表联络站工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623fb53f5b89) | 26 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L53) · [第 3 条 · 直接负责事项](条文补录801.lean#L56) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L39) · [第 6 条 · 制定编制主体](条文补录2201.lean#L38) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L25) · [第 8 条 · 条件义务](条文补录401.lean#L80) · [第 9 条 · 清单义务适用](条文补录2001.lean#L13) · [第 10 条 · 按项核对明列职责](条文补录9301.lean#L12) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 12 条 · 推进职责核对](条文补录2801.lean#L52) · [第 13 条 · 数量下限](条文补录101.lean#L55) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 16 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 17 条 · 可选行为记录](条文补录9901.lean#L12) · [第 18 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 19 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 20 条 · 及时办理](条文补录1201.lean#L39) · [第 21 条 · 并列行动分别核对](条文补录6001.lean#L25) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 23 条 · 逐年办理](条文补录1201.lean#L52) · [第 24 条 · 加强工作](条文补录1701.lean#L38) · [第 25 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 26 条 · 施行日](条文补录001.lean#L193) |
| [商丘市优化营商环境条例](原文/商丘市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1) | 37 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 地域和事项](条文补录301.lean#L70) · [第 3 条 · 并列原则核对](条文补录1401.lean#L65) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L27) · [第 5 条 · 层级履行核对](条文补录4701.lean#L28) · [第 6 条 · 并列公开核对](条文补录2301.lean#L12) · [第 7 条 · 分句条件禁止](条文补录601.lean#L53) · [第 8 条 · 两项禁止](条文补录601.lean#L66) · [第 9 条 · 分句条件义务](条文补录601.lean#L79) · [第 10 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 12 条 · 阶段禁止](条文补录501.lean#L15) · [第 13 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 14 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 15 条 · 层级履行核对](条文补录4701.lean#L43) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 17 条 · 义务与禁止](条文补录601.lean#L92) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 19 条 · 引导职责核对](条文补录2801.lean#L65) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 21 条 · 规定要求核对](条文补录1401.lean#L78) · [第 22 条 · 分句条件义务](条文补录601.lean#L105) · [第 24 条 · 数量下限](条文补录101.lean#L67) · [第 25 条 · 分句条件义务](条文补录601.lean#L118) · [第 26 条 · 加强工作](条文补录1701.lean#L51) · [第 28 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 29 条 · 层级履行核对](条文补录4701.lean#L58) · [第 30 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 31 条 · 层级履行核对](条文补录4701.lean#L73) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 33 条 · 法律法规转致](条文补录1001.lean#L65) · [第 35 条 · 倍数罚款](条文补录101.lean#L79) · [第 36 条 · 参照执行与事项核对](条文补录8501.lean#L39) · [第 37 条 · 施行日](条文补录001.lean#L206) |
| [商丘市城市市容和环境卫生管理条例](原文/商丘市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090) | 50 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L29) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L53) · [第 4 条 · 加强工作](条文补录1701.lean#L64) · [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 办理管理主体](条文补录2201.lean#L64) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 11 条 · 义务](行为规范001.lean#L91) · [第 12 条 · 周期办理](条文补录1201.lean#L91) · [第 13 条 · 禁止](行为规范001.lean#L95) · [第 14 条 · 分项义务](条文补录301.lean#L104) · [第 15 条 · 禁止](行为规范001.lean#L99) · [第 16 条 · 主语或事项与履行记录](条文补录10701.lean#L66) · [第 17 条 · 分句条件义务](条文补录601.lean#L170) · [第 18 条 · 普遍禁止](条文补录701.lean#L40) · [第 19 条 · 加强工作](条文补录1701.lean#L77) · [第 20 条 · 规定要求核对](条文补录1401.lean#L104) · [第 21 条 · 普遍禁止](条文补录701.lean#L53) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 23 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 24 条 · 周期办理](条文补录1201.lean#L104) · [第 25 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 26 条 · 必经手续要求](条文补录3501.lean#L13) · [第 27 条 · 任一情形](条文补录001.lean#L324) · [第 28 条 · 条件义务](条文补录401.lean#L132) · [第 29 条 · 阶段义务](条文补录501.lean#L54) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 31 条 · 两项禁止](条文补录601.lean#L183) · [第 32 条 · 免费办理](条文补录1201.lean#L117) · [第 34 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 35 条 · 普遍义务](条文补录701.lean#L66) · [第 36 条 · 分项义务](条文补录301.lean#L124) · [第 37 条 · 分项义务](条文补录301.lean#L144) · [第 38 条 · 禁止行为](条文补录001.lean#L343) · [第 39 条 · 禁止行为与对象同案核对](条文补录7601.lean#L76) · [第 40 条 · 义务](行为规范001.lean#L103) · [第 41 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 42 条 · 罚款区间](条文补录001.lean#L366) · [第 43 条 · 罚款区间](条文补录001.lean#L386) · [第 44 条 · 罚款区间](条文补录001.lean#L405) · [第 45 条 · 罚款区间](条文补录001.lean#L418) · [第 46 条 · 罚款区间](条文补录001.lean#L431) · [第 47 条 · 罚款区间](条文补录001.lean#L444) · [第 48 条 · 罚款区间](数值规则.lean#L68) · [第 49 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 50 条 · 施行日](条文补录14201.lean#L14) |
| [商丘市城市扬尘污染防治条例](原文/商丘市城市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28) | 28 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 5 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L110) · [第 7 条 · 义务](行为规范001.lean#L114) · [第 8 条 · 义务](行为规范001.lean#L118) · [第 11 条 · 分项义务](条文补录301.lean#L165) · [第 12 条 · 分句条件义务](条文补录601.lean#L196) · [第 13 条 · 分项义务](条文补录301.lean#L183) · [第 14 条 · 分项义务](条文补录301.lean#L201) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 17 条 · 分句条件义务](条文补录601.lean#L209) · [第 18 条 · 罚款区间](条文补录001.lean#L457) · [第 19 条 · 责令限期改正事项核对](条文补录8901.lean#L11) · [第 20 条 · 罚款区间](条文补录001.lean#L470) · [第 21 条 · 罚款区间](条文补录001.lean#L483) · [第 22 条 · 罚款区间](数值规则.lean#L81) · [第 23 条 · 罚款区间](条文补录001.lean#L496) · [第 24 条 · 罚款区间](条文补录001.lean#L509) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 28 条 · 施行日](条文补录14201.lean#L28) |
| [商丘市居民住宅区消防安全管理条例](原文/商丘市居民住宅区消防安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L220) · [第 4 条 · 建立与健全事项](条文补录1601.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L125) · [第 7 条 · 分项义务](条文补录301.lean#L238) · [第 8 条 · 分项义务](条文补录301.lean#L257) · [第 10 条 · 分项义务](条文补录301.lean#L278) · [第 12 条 · 义务](行为规范001.lean#L129) · [第 13 条 · 分句条件义务](条文补录601.lean#L222) · [第 15 条 · 清单义务适用](条文补录2001.lean#L41) · [第 16 条 · 制定文件](条文补录1601.lean#L103) · [第 17 条 · 并列两项任务](条文补录1101.lean#L26) · [第 18 条 · 分句条件义务](条文补录601.lean#L235) · [第 19 条 · 阶段义务](条文补录501.lean#L67) · [第 21 条 · 鼓励事项](条文补录1501.lean#L26) · [第 22 条 · 规定要求核对](条文补录1401.lean#L117) · [第 23 条 · 条件义务](条文补录401.lean#L145) · [第 24 条 · 数量下限](条文补录101.lean#L94) · [第 25 条 · 条件禁止](条文补录401.lean#L158) · [第 27 条 · 法律法规转致](条文补录1001.lean#L130) · [第 28 条 · 罚款区间](数值规则.lean#L94) · [第 31 条 · 施行日](条文补录001.lean#L522) |
| [商丘市市区饮用水水源保护条例](原文/商丘市市区饮用水水源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 3 条 · 直接负责事项](条文补录801.lean#L146) · [第 4 条 · 并列两项任务](条文补录1101.lean#L39) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 义务](行为规范001.lean#L136) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 9 条 · 义务](行为规范001.lean#L140) · [第 10 条 · 义务](行为规范001.lean#L144) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L84) · [第 15 条 · 公示公开要求](条文补录2401.lean#L24) · [第 16 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 17 条 · 分项义务](条文补录301.lean#L298) · [第 18 条 · 分项义务](条文补录301.lean#L318) · [第 19 条 · 分项义务](条文补录301.lean#L340) · [第 20 条 · 主语或事项与履行记录](条文补录10701.lean#L102) · [第 21 条 · 处罚转致核对](条文补录3301.lean#L40) · [第 22 条 · 罚款区间](条文补录001.lean#L535) · [第 23 条 · 罚款区间](数值规则.lean#L111) · [第 24 条 · 罚款区间](条文补录001.lean#L548) · [第 25 条 · 罚款区间](条文补录001.lean#L562) · [第 26 条 · 罚款区间](条文补录001.lean#L580) · [第 28 条 · 列举行为处分核对](条文补录3401.lean#L12) · [第 29 条 · 参照执行与事项核对](条文补录8501.lean#L81) · [第 30 条 · 施行日](条文补录14201.lean#L42) |
| [商丘市文明行为促进条例](原文/商丘市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15) | 39 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 6 条 · 村居委员会职责](条文补录701.lean#L79) · [第 7 条 · 办理程度核对](条文补录2501.lean#L13) · [第 9 条 · 分项义务](条文补录301.lean#L364) · [第 10 条 · 规定要求核对](条文补录1401.lean#L130) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 12 条 · 规定要求核对](条文补录1401.lean#L143) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L120) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 15 条 · 分项义务](条文补录301.lean#L394) · [第 16 条 · 分项义务](条文补录301.lean#L416) · [第 17 条 · 分项义务](条文补录301.lean#L440) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 21 条 · 义务](行为规范001.lean#L151) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 23 条 · 义务](行为规范001.lean#L155) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L138) · [第 26 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 28 条 · 清单职责适用](条文补录2001.lean#L55) · [第 29 条 · 义务](行为规范001.lean#L159) · [第 30 条 · 主语或事项与履行记录](条文补录10701.lean#L156) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L174) · [第 32 条 · 并列义务](条文补录401.lean#L171) · [第 33 条 · 责任转致核对](条文补录3301.lean#L54) · [第 34 条 · 罚款区间](数值规则.lean#L124) · [第 35 条 · 罚款区间](条文补录001.lean#L599) · [第 36 条 · 任一情形](条文补录001.lean#L615) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 39 条 · 施行日](条文补录14201.lean#L56) |
| [商丘市气象灾害防御条例](原文/商丘市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102) | 28 | [第 2 条 · 地域和事项](条文补录301.lean#L462) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 5 条 · 并列五项任务](条文补录1101.lean#L52) · [第 6 条 · 鼓励事项](条文补录1501.lean#L40) · [第 7 条 · 并列义务](条文补录401.lean#L184) · [第 8 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 9 条 · 并列两项任务](条文补录1101.lean#L65) · [第 10 条 · 结合特定情况办理](条文补录1801.lean#L38) · [第 11 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 加强工作](条文补录1701.lean#L103) · [第 14 条 · 条件义务](条文补录401.lean#L210) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 16 条 · 并列三项任务](条文补录1101.lean#L78) · [第 17 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 18 条 · 层级履行核对](条文补录4701.lean#L88) · [第 21 条 · 义务](行为规范001.lean#L166) · [第 22 条 · 层级履行核对](条文补录4701.lean#L103) · [第 23 条 · 乡镇和街道职责](条文补录701.lean#L105) · [第 24 条 · 法律法规转致](条文补录1001.lean#L156) · [第 25 条 · 罚款区间](数值规则.lean#L140) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 28 条 · 施行日](条文补录001.lean#L633) |
| [商丘市淮海战役红色资源保护条例](原文/商丘市淮海战役红色资源保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L480) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L129) · [第 6 条 · 直接负责事项](条文补录801.lean#L161) · [第 7 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 8 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 10 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 11 条 · 普遍禁止](条文补录701.lean#L118) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L142) · [第 13 条 · 并列两项任务](条文补录1101.lean#L91) · [第 14 条 · 阶段义务](条文补录501.lean#L80) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 16 条 · 并列行为核对](条文补录2301.lean#L68) · [第 17 条 · 鼓励事项](条文补录1501.lean#L54) · [第 18 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 19 条 · 制度运行与推行核对](条文补录7201.lean#L26) · [第 20 条 · 分项义务](条文补录301.lean#L496) · [第 21 条 · 并列原则核对](条文补录1401.lean#L156) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 将字限定与同案行为核对](条文补录8101.lean#L41) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 25 条 · 鼓励事项](条文补录1501.lean#L68) · [第 26 条 · 层级履行核对](条文补录4701.lean#L118) · [第 27 条 · 鼓励事项](条文补录1501.lean#L82) · [第 28 条 · 鼓励事项](条文补录1501.lean#L96) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L130) · [第 30 条 · 鼓励事项](条文补录1501.lean#L110) · [第 31 条 · 将字限定与同案行为核对](条文补录8101.lean#L56) · [第 32 条 · 推动职责核对](条文补录2801.lean#L91) · [第 33 条 · 并列三项任务](条文补录1101.lean#L104) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L41) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 40 条 · 并列三项任务](条文补录1101.lean#L117) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L26) · [第 42 条 · 并列两项任务](条文补录1101.lean#L130) · [第 43 条 · 可选申请及提议](条文补录3101.lean#L40) · [第 44 条 · 法律法规转致](条文补录1001.lean#L182) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 46 条 · 参照执行与事项核对](条文补录8501.lean#L95) · [第 47 条 · 施行日](条文补录001.lean#L646) |
| [商丘市黄河故道湿地保护条例](原文/商丘市黄河故道湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52) | 36 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 4 条 · 并列原则核对](条文补录1401.lean#L169) · [第 5 条 · 直接负责事项](条文补录801.lean#L176) · [第 6 条 · 加强工作](条文补录1701.lean#L116) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 8 条 · 社会公开](条文补录1201.lean#L143) · [第 9 条 · 及时办理](条文补录1201.lean#L156) · [第 10 条 · 义务](行为规范001.lean#L173) · [第 11 条 · 义务与禁止](条文补录601.lean#L261) · [第 12 条 · 会同办理](条文补录1201.lean#L169) · [第 13 条 · 义务](行为规范001.lean#L177) · [第 14 条 · 制定编制主体](条文补录2201.lean#L77) · [第 15 条 · 义务](行为规范001.lean#L181) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 17 条 · 规划方案核对](条文补录1401.lean#L182) · [第 18 条 · 分句条件义务](条文补录601.lean#L274) · [第 19 条 · 禁止行为](条文补录001.lean#L659) · [第 20 条 · 可选行为及其限定核对](条文补录7601.lean#L108) · [第 21 条 · 规划方案核对](条文补录1401.lean#L195) · [第 22 条 · 并列两项任务](条文补录1101.lean#L143) · [第 23 条 · 条件义务](条文补录401.lean#L223) · [第 24 条 · 数量上限](条文补录101.lean#L106) · [第 25 条 · 并列三项任务](条文补录1101.lean#L156) · [第 26 条 · 义务](行为规范001.lean#L185) · [第 28 条 · 责任转致核对](条文补录3301.lean#L68) · [第 29 条 · 罚款区间](数值规则.lean#L156) · [第 30 条 · 罚款区间](条文补录001.lean#L684) · [第 31 条 · 罚款区间](条文补录001.lean#L698) · [第 33 条 · 列举行为处分核对](条文补录3401.lean#L26) · [第 34 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 35 条 · 明示办理依据和办理记录](条文补录10901.lean#L29) · [第 36 条 · 施行日](条文补录14201.lean#L70) |
| [商丘市黄河故道生态林保护条例](原文/商丘市黄河故道生态林保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 直接负责事项](条文补录801.lean#L191) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L138) · [第 6 条 · 义务](行为规范001.lean#L192) · [第 9 条 · 分句条件义务](条文补录601.lean#L287) · [第 10 条 · 禁止行为](条文补录001.lean#L711) · [第 11 条 · 并列四项任务](条文补录1101.lean#L169) · [第 14 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 16 条 · 规划方案核对](条文补录1401.lean#L208) · [第 17 条 · 法律法规转致](条文补录1001.lean#L208) · [第 18 条 · 刑事责任分支](条文补录1001.lean#L221) · [19](施行日期.lean#L1) |

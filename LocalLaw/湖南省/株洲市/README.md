# 株洲市地方性法规

[返回湖南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **13 件**。其中 13 件合计 **379 条**，0 件条数待核。已开始 13 件，含 332 条规则和 12 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [株洲市人民代表大会及其常务委员会立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b)

索引公布日 2024-12-16，施行日 2025-01-01。

> 第十四条　法制委员会根据各代表团和有关专门委员会的审议意见，对地方性法规案进行统一审议，向主席团提出审议结果报告和法规草案修改稿，对重要的不同意见应当在审议结果报告中予以说明，经主席团会议审议通过后，印发会议。

[第 14 条 · 统一审议后的报告印发 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 统一审议后的报告印发。报告与修改稿经主席团会议审议通过后印发，报告须说明重要的不同意见。 -/
def materialsReadyForDistribution
    (reportSubmitted revisionSubmitted importantDissent dissentExplained presidiumApproved : Bool) : Bool :=
  reportSubmitted && revisionSubmitted && (!importantDissent || dissentExplained) && presidiumApproved

theorem importantDissentRequiresExplanation :
    materialsReadyForDistribution true true true false true = false := rfl

example : materialsReadyForDistribution true true true true true = true := rfl
example : materialsReadyForDistribution true true false false false = false := rfl
```

</details>

> 第三十五条　列入市人民代表大会或者常务委员会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团或者主任会议同意，并向大会或者常务委员会会议报告，对该地方性法规案的审议即行终止。

[第 35 条 · 交付表决前撤回法规案 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交付表决前撤回法规案。列入会议议程的法规案须由提案人在交付表决前请求撤回，经说明理由、有关机关同意及向相应会议报告后终止审议。 -/
def terminatesDeliberationOnWithdrawal
    (onAgenda beforeSubmissionForVote proposerRequests reasonsGiven properApproval meetingInformed : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && proposerRequests && reasonsGiven && properApproval && meetingInformed

theorem withdrawalRequiresMeetingReport :
    terminatesDeliberationOnWithdrawal true true true true true false = false := rfl

example : terminatesDeliberationOnWithdrawal true true true true true true = true := rfl
example : terminatesDeliberationOnWithdrawal true false true true true true = false := rfl
```

</details>

> 第三十六条　交付市人民代表大会或者常务委员会会议表决未获通过的地方性法规案，提案人修改完善后可以按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。

[第 36 条 · 表决未通过后重新提出 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 表决未通过后重新提出。未获表决通过的法规案，可由提案人修改完善后按规定程序重新提出，由相应机关决定是否列入议程。 -/
def mayResubmitBill
    (failedVote revisedByProposer followsProcedure : Bool) : Bool :=
  failedVote && revisedByProposer && followsProcedure

def mayPlaceResubmittedBillOnAgenda
    (failedVote revisedByProposer followsProcedure properDecision : Bool) : Bool :=
  mayResubmitBill failedVote revisedByProposer followsProcedure && properDecision

theorem resubmissionDoesNotSetAgenda (failedVote revisedByProposer followsProcedure : Bool) :
    mayPlaceResubmittedBillOnAgenda failedVote revisedByProposer followsProcedure false = false := by
  simp [mayPlaceResubmittedBillOnAgenda]

example : mayPlaceResubmittedBillOnAgenda true true true true = true := rfl
example : mayPlaceResubmittedBillOnAgenda true false true true = false := rfl
```

</details>

> 第四十六条　法制委员会或者有关专门委员会审查认为市人民政府制定的规章同宪法、法律、行政法规和本省、市地方性法规相抵触而市人民政府不予修改或者废止的，应当向常务委员会提出予以撤销的议案，由主任会议决定提请常务委员会会议审议决定。

[第 46 条 · 政府规章撤销议案 · 查看 Lean 形式化](株洲市人民代表大会及其常务委员会立法条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 政府规章撤销议案。有权委员会审查认为市政府规章与所列上位规范相抵触，且市政府不予修改或者废止时，应向常委会提出撤销议案。 -/
def mustProposeRevocation
    (competentCommitteeFoundConflict cityAmends cityRepeals : Bool) : Bool :=
  competentCommitteeFoundConflict && !(cityAmends || cityRepeals)

theorem correctionPrecludesRevocationProposalDuty :
    mustProposeRevocation true true false = false ∧ mustProposeRevocation true false true = false :=
  ⟨rfl, rfl⟩

example : mustProposeRevocation true false false = true := rfl
example : mustProposeRevocation false false false = false := rfl
```

</details>

### [株洲市城市养犬管理条例](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D)

2020-12-08公布，自2021-05-01施行。

> 第七条 养犬人或者犬只管理人携犬出户后应当遵守下列规范：
> （一）用两米以下的犬绳牵领犬只。不得以犬只不咬人等为由放任犬只近距离接触他人。在楼道、电梯以及其他拥挤场合收紧犬绳贴身携犬或者怀抱犬只。

[第 7 条 · 第一项（含条首） · 查看 Lean 形式化](株洲市城市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 按毫米计量。仅形式化第一项的犬绳长度要求，“以下”含本数。
def meetsLeashLength (lengthMm : Nat) : Prop := lengthMm ≤ 2000

theorem leashOverLimit (lengthMm : Nat) (h : 2000 < lengthMm) :
    ¬ meetsLeashLength lengthMm := by
  exact Nat.not_le_of_gt h

example : meetsLeashLength 1999 := by
  unfold meetsLeashLength
  decide
example : meetsLeashLength 2000 := by
  unfold meetsLeashLength
  decide
example : ¬ meetsLeashLength 2001 := by
  exact leashOverLimit 2001 (by decide)
```

</details>

### [株洲市城市综合管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第三十一条　市、县（市）人民政府可以根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。
> 燃放烟花爆竹后应当及时清理燃放废弃物。

[第 31 条 · 第二款燃放废弃物清理义务 · 查看 Lean 形式化](株洲市城市综合管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款燃放废弃物清理义务。有燃放行为时应及时清理燃放废弃物。 -/
def dischargeWasteRule (discharged timelyCleanup : Bool) : Bool :=
  !discharged || timelyCleanup

theorem dischargeWithoutTimelyCleanup :
    dischargeWasteRule true false = false := rfl

example : dischargeWasteRule true true = true := rfl
example : dischargeWasteRule false false = true := rfl
```

</details>

### [株洲市工业遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118)

索引公布日 2026-10-19，施行日 2026-10-19。

> 第十一条　单位或者个人有下列事迹之一的，由市、县（市、区）人民政府给予表彰或者奖励：
> （一）在工业遗产保护科学研究方面有重要发明创造或者其他重要贡献的；
> （二）在工业遗产面临破坏危险时，抢救保护工业遗产有重要贡献的；
> （三）将重要工业遗产捐献给国家或者为工业遗产保护事业作出捐赠的；
> （四）长期从事工业遗产保护工作，成绩显著的；
> （五）应当给予表彰或者奖励的其他事迹。

[第 11 条 · 工业遗产保护表彰奖励 · 查看 Lean 形式化](株洲市工业遗产保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 工业遗产保护表彰奖励。单位或者个人具备任一列举事迹或其他应奖励事迹，由市、县（市、区）人民政府表彰或者奖励。 -/
def qualifiesForHeritageRecognition
    (importantResearch importantRescue qualifyingDonation distinguishedLongService otherQualifyingDeed : Bool) : Bool :=
  importantResearch || importantRescue || qualifyingDonation || distinguishedLongService || otherQualifyingDeed

theorem donationSufficesForRecognition :
    qualifiesForHeritageRecognition false false true false false = true := rfl

example : qualifiesForHeritageRecognition false true false false false = true := rfl
example : qualifiesForHeritageRecognition false false false false false = false := rfl
```

</details>

> 第二十条　工业遗产保护责任人负责工业遗产的修缮整治、安全防卫、建立台账等维护管理工作。
> 工业遗产保护责任人应当根据工业遗产保护专项规划，制定工业遗产保护方案，明确工业遗产的保护形式、修缮维护、保护管理等具体要求，报市、县（市、区）人民政府文物行政主管部门备案。
> 工业遗产权属变更的，工业遗产所有权人应当将变更情况书面报告文物行政主管部门。

[第 20 条 · 保护方案与权属变更报告 · 查看 Lean 形式化](株洲市工业遗产保护条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护方案与权属变更报告。保护责任人须根据专项规划制定保护方案，明确保护形式、修缮维护、保护管理要求并向主管部门备案。权属变更时，所有权人另须书面报告变更。 -/
def meetsHeritagePlanAndReportRequirements
    (planBasedOnSpecialPlan protectionForm maintenance management filed ownershipChanged writtenReport : Bool) : Bool :=
  planBasedOnSpecialPlan && protectionForm && maintenance && management && filed &&
    (!ownershipChanged || writtenReport)

theorem ownershipChangeRequiresWrittenReport :
    meetsHeritagePlanAndReportRequirements true true true true true true false = false := rfl

example : meetsHeritagePlanAndReportRequirements true true true true true false false = true := rfl
example : meetsHeritagePlanAndReportRequirements true true true true false true true = false := rfl
```

</details>

### [株洲市电力设施保护若干规定](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e)

索引公布日 2026-02-03。

> 第十九条　本规定自2026年3月1日起施行。

[第 19 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [株洲市人民代表大会及其常务委员会立法条例](原文/株洲市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 5 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 7 条 · 义务](行为规范001.lean#L12) · [第 8 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 9 条 · 可选委托、授权及邀请](条文补录3101.lean#L12) · [第 10 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 11 条 · 月数提前量核对](条文补录3201.lean#L12) · [第 12 条 · 派员职责核对](条文补录2801.lean#L13) · [第 13 条 · 会议议程入口核对](条文补录5101.lean#L12) · [14](株洲市人民代表大会及其常务委员会立法条例.lean#L11) · [第 15 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 16 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 17 条 · 过半数](条文补录101.lean#L13) · [第 18 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 19 条 · 条件义务](条文补录401.lean#L15) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 21 条 · 条件许可行为](条文补录901.lean#L12) · [第 22 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 23 条 · 派员职责核对](条文补录2801.lean#L26) · [第 24 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 25 条 · 主体许可行为](条文补录901.lean#L25) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 27 条 · 过半数](条文补录101.lean#L26) · [第 28 条 · 阶段义务](条文补录501.lean#L15) · [第 29 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 30 条 · 过半数](条文补录101.lean#L39) · [第 31 条 · 主体许可行为](条文补录901.lean#L38) · [第 32 条 · 决定审批主体](条文补录2201.lean#L12) · [第 33 条 · 条件义务](条文补录401.lean#L41) · [第 34 条 · 义务](行为规范001.lean#L16) · [35](株洲市人民代表大会及其常务委员会立法条例.lean#L26) · [36](株洲市人民代表大会及其常务委员会立法条例.lean#L41) · [第 37 条 · 日数余量](条文补录001.lean#L14) · [第 38 条 · 日数余量](条文补录001.lean#L28) · [第 39 条 · 日数余量](条文补录001.lean#L43) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 报告报送要求](条文补录2401.lean#L11) · [第 42 条 · 义务](行为规范001.lean#L20) · [第 43 条 · 期限余量](数值规则.lean#L11) · [第 44 条 · 主体许可行为](条文补录901.lean#L51) · [第 45 条 · 条件许可行为](条文补录901.lean#L64) · [46](株洲市人民代表大会及其常务委员会立法条例.lean#L61) · [第 47 条 · 公告发布主体](条文补录2201.lean#L25) · [第 48 条 · 指定主体实际经办的核对](条文补录14403.lean#L10) |
| [株洲市城市养犬管理条例](原文/株洲市城市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?ZmY4MDgwODE3NmY0ZGYzNzAxNzZmOTdhYWMzYzA0Yzg%3D) | 27 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 3 条 · 并列两项任务](条文补录1101.lean#L26) · [第 4 条 · 先义务后禁止分句核对](条文补录4901.lean#L12) · [第 5 条 · 鼓励事项](条文补录1501.lean#L40) · [第 6 条 · 条件许可行为](条文补录901.lean#L77) · [7](株洲市城市养犬管理条例.lean#L11) · [第 8 条 · 立即办理](条文补录1201.lean#L13) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 11 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 12 条 · 条件下的义务与禁止](条文补录601.lean#L14) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 14 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [第 15 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 17 条 · 主体许可行为](条文补录901.lean#L90) · [第 18 条 · 列举情形之一](条文补录301.lean#L30) · [第 19 条 · 责令事项及前提核对](条文补录13701.lean#L11) · [第 20 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 22 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [第 23 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L47) · [第 24 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L65) · [第 25 条 · 责令事项核对](条文补录2601.lean#L26) · [第 27 条 · 施行日](条文补录14201.lean#L28) |
| [株洲市城市综合管理条例](原文/株洲市城市综合管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7) | 76 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 公示公开要求](条文补录2401.lean#L24) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 义务](行为规范001.lean#L49) · [第 6 条 · 直接负责事项](条文补录801.lean#L41) · [第 7 条 · 条件义务](条文补录401.lean#L93) · [第 8 条 · 义务](行为规范001.lean#L53) · [第 9 条 · 分项义务](条文补录301.lean#L49) · [第 10 条 · 分项义务](条文补录301.lean#L69) · [第 11 条 · 标准规范核对](条文补录1401.lean#L26) · [第 12 条 · 标准规范核对](条文补录1401.lean#L39) · [第 13 条 · 任一情形](条文补录001.lean#L147) · [第 14 条 · 层级履行核对](条文补录4701.lean#L13) · [第 15 条 · 将字限定与同案行为核对](条文补录8101.lean#L11) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 17 条 · 比例下限](条文补录101.lean#L73) · [第 18 条 · 禁止行为](条文补录001.lean#L165) · [第 19 条 · 鼓励事项](条文补录1501.lean#L54) · [第 20 条 · 阶段义务](条文补录501.lean#L28) · [第 21 条 · 禁止](行为规范001.lean#L57) · [第 22 条 · 条件义务](条文补录401.lean#L106) · [第 23 条 · 主体许可行为](条文补录901.lean#L103) · [第 24 条 · 分项禁止](条文补录301.lean#L87) · [第 25 条 · 两项禁止](条文补录601.lean#L27) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 27 条 · 分句条件禁止](条文补录601.lean#L40) · [第 28 条 · 分项义务](条文补录301.lean#L106) · [第 29 条 · 义务](行为规范001.lean#L61) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [31](株洲市城市综合管理条例.lean#L11) · [第 32 条 · 条件禁止](条文补录401.lean#L119) · [第 33 条 · 条件义务](条文补录401.lean#L132) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 35 条 · 清单禁止适用](条文补录2001.lean#L27) · [第 36 条 · 清单义务适用](条文补录2001.lean#L41) · [第 37 条 · 普遍禁止](条文补录701.lean#L14) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 41 条 · 制定文件](条文补录1601.lean#L12) · [第 43 条 · 主体许可行为](条文补录901.lean#L116) · [第 44 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 45 条 · 义务](行为规范001.lean#L65) · [第 46 条 · 清单许可适用](条文补录2001.lean#L55) · [第 47 条 · 义务](行为规范001.lean#L69) · [第 48 条 · 适用语境与履行义务](条文补录14404.lean#L11) · [第 49 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 50 条 · 任一情形](条文补录001.lean#L182) · [第 51 条 · 罚款区间](条文补录001.lean#L199) · [第 52 条 · 罚款区间](条文补录001.lean#L212) · [第 53 条 · 罚款区间](条文补录001.lean#L225) · [第 54 条 · 罚款区间](条文补录001.lean#L238) · [第 55 条 · 罚款区间](条文补录001.lean#L251) · [第 56 条 · 罚款区间](条文补录001.lean#L266) · [第 57 条 · 罚款区间](条文补录001.lean#L280) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 59 条 · 罚款区间](条文补录001.lean#L294) · [第 60 条 · 罚款区间](条文补录001.lean#L307) · [第 61 条 · 罚款区间](条文补录001.lean#L320) · [第 62 条 · 罚款区间](条文补录001.lean#L333) · [第 63 条 · 罚款区间](条文补录001.lean#L347) · [第 64 条 · 罚款区间](条文补录001.lean#L360) · [第 65 条 · 罚款区间](条文补录001.lean#L373) · [第 66 条 · 罚款区间](条文补录001.lean#L388) · [第 67 条 · 罚款区间](条文补录001.lean#L401) · [第 68 条 · 罚款区间](条文补录001.lean#L414) · [第 69 条 · 罚款区间](条文补录001.lean#L427) · [第 70 条 · 罚款区间](条文补录001.lean#L440) · [第 71 条 · 罚款区间](条文补录001.lean#L454) · [第 72 条 · 罚款区间](数值规则.lean#L51) · [第 73 条 · 罚款上限](条文补录101.lean#L92) · [第 74 条 · 处理依据转引核对](条文补录14401.lean#L11) · [第 75 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 76 条 · 施行日](条文补录14402.lean#L14) |
| [株洲市工业遗产保护条例](原文/株洲市工业遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 职责分工事项](条文补录801.lean#L56) · [第 6 条 · 主体许可行为](条文补录901.lean#L129) · [第 8 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 9 条 · 加强工作力度核对](条文补录2801.lean#L78) · [第 10 条 · 并列三项任务](条文补录1101.lean#L39) · [11](株洲市工业遗产保护条例.lean#L11) · [第 12 条 · 会同办理](条文补录1201.lean#L52) · [第 13 条 · 日数余量](条文补录001.lean#L480) · [第 14 条 · 按项核对择一事由](条文补录9301.lean#L12) · [第 15 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 16 条 · 明示途径核对](条文补录2701.lean#L25) · [第 17 条 · 会同办理](条文补录1201.lean#L65) · [第 18 条 · 日数余量](条文补录001.lean#L494) · [第 19 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [20](株洲市工业遗产保护条例.lean#L31) · [第 21 条 · 阶段义务](条文补录501.lean#L41) · [第 22 条 · 阶段义务](条文补录501.lean#L54) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 24 条 · 禁止行为](条文补录001.lean#L508) · [第 25 条 · 普遍禁止](条文补录701.lean#L27) · [第 26 条 · 指导职责核对](条文补录2801.lean#L91) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 28 条 · 条件义务](条文补录401.lean#L145) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 30 条 · 层级履行核对](条文补录4701.lean#L43) · [第 31 条 · 规划方案核对](条文补录1401.lean#L65) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L39) · [第 35 条 · 罚款区间](条文补录001.lean#L528) · [第 36 条 · 罚款区间](条文补录001.lean#L541) · [第 37 条 · 罚款区间](数值规则.lean#L64) · [第 38 条 · 施行日](条文补录14402.lean#L28) |
| [株洲市公共安全视频图像信息系统管理条例](原文/株洲市公共安全视频图像信息系统管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 3 条 · 并列原则核对](条文补录1401.lean#L13) · [第 4 条 · 办理程度核对](条文补录2501.lean#L13) · [第 5 条 · 直接负责事项](条文补录801.lean#L11) · [第 6 条 · 义务](行为规范001.lean#L27) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 11 条 · 另有规定援引核对](条文补录8001.lean#L26) · [第 12 条 · 数量下限](条文补录101.lean#L55) · [第 13 条 · 义务](行为规范001.lean#L31) · [第 15 条 · 禁止行为](条文补录001.lean#L58) · [第 16 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 17 条 · 罚款区间](数值规则.lean#L24) · [第 18 条 · 法律法规转致](条文补录1001.lean#L13) · [第 19 条 · 施行日](条文补录001.lean#L79) |
| [株洲市农村村庄规划建设管理条例](原文/株洲市农村村庄规划建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L26) · [第 4 条 · 清单职责适用](条文补录2001.lean#L13) · [第 5 条 · 协助职责核对](条文补录2801.lean#L39) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 8 条 · 日数余量](条文补录001.lean#L92) · [第 9 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 11 条 · 义务](行为规范001.lean#L38) · [第 12 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 13 条 · 任一情形](条文补录001.lean#L107) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 15 条 · 鼓励事项](条文补录1501.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L42) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 鼓励事项](条文补录1501.lean#L26) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 21 条 · 禁止行为](条文补录001.lean#L126) · [第 22 条 · 罚款区间](数值规则.lean#L37) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 25 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 26 条 · 施行日](条文补录14201.lean#L14) |
| [株洲市大气污染协同防治条例](原文/株洲市大气污染协同防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997) | 20 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 加强工作](条文补录1701.lean#L12) · [第 4 条 · 义务](行为规范001.lean#L76) · [第 5 条 · 征求职责核对](条文补录2801.lean#L52) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L80) · [第 8 条 · 依指定依据办理](条文补录1201.lean#L26) · [第 9 条 · 层级履行核对](条文补录4701.lean#L28) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 义务](行为规范001.lean#L88) · [第 12 条 · 义务](行为规范001.lean#L92) · [第 13 条 · 会同办理](条文补录1201.lean#L39) · [第 14 条 · 义务](行为规范001.lean#L96) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L100) · [第 17 条 · 义务](行为规范001.lean#L104) · [第 18 条 · 限期指令核对](条文补录2601.lean#L40) · [第 19 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 20 条 · 施行日](条文补录001.lean#L467) |
| [株洲市文明行为促进条例](原文/株洲市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193286d9545472f) | 15 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 村居委员会职责](条文补录701.lean#L53) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 7 条 · 鼓励事项](条文补录1501.lean#L68) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L111) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 11 条 · 会同办理](条文补录1201.lean#L78) · [第 12 条 · 条件义务](条文补录401.lean#L158) · [第 13 条 · 并列公开核对](条文补录2301.lean#L12) · [第 14 条 · 完整前件与指定办理分支](条文补录13201.lean#L62) · [第 15 条 · 施行日](条文补录001.lean#L556) |
| [株洲市海绵城市建设管理条例](原文/株洲市海绵城市建设管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L128) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L29) · [第 4 条 · 职责分工事项](条文补录801.lean#L71) · [第 5 条 · 阶段义务](条文补录501.lean#L67) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 7 条 · 组织活动](条文补录1701.lean#L25) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L40) · [第 9 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L29) · [第 10 条 · 阶段义务](条文补录501.lean#L80) · [第 11 条 · 分句条件禁止](条文补录601.lean#L53) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 分句条件义务](条文补录601.lean#L66) · [第 14 条 · 分句条件义务](条文补录601.lean#L79) · [第 15 条 · 清单义务适用](条文补录2001.lean#L69) · [第 16 条 · 及时办理](条文补录1201.lean#L91) · [第 17 条 · 责任转致核对](条文补录3301.lean#L12) · [第 19 条 · 施行日](条文补录001.lean#L569) |
| [株洲市烟花爆竹安全生产与产业引导条例](原文/株洲市烟花爆竹安全生产与产业引导条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bced60e370d0b) | 27 | [第 3 条 · 义务](行为规范001.lean#L118) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 义务](行为规范001.lean#L122) · [第 6 条 · 义务](行为规范001.lean#L126) · [第 7 条 · 禁止行为](条文补录001.lean#L582) · [第 8 条 · 义务](行为规范001.lean#L130) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 13 条 · 义务](行为规范001.lean#L138) · [第 19 条 · 阶段义务](条文补录501.lean#L93) · [第 25 条 · 罚款区间](数值规则.lean#L77) · [第 26 条 · 责任转致核对](条文补录3301.lean#L26) · [第 27 条 · 施行日](条文补录001.lean#L601) |
| [株洲市电力设施保护若干规定](原文/株洲市电力设施保护若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域和事项](条文补录301.lean#L144) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 清单义务适用](条文补录2001.lean#L83) · [第 6 条 · 义务](行为规范001.lean#L145) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 9 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 11 条 · 工作日数余量](条文补录001.lean#L614) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 16 条 · 工作日数余量](条文补录001.lean#L630) · [第 17 条 · 并列三项任务](条文补录1101.lean#L52) · [第 18 条 · 完整前件与适用依据分支](条文补录13201.lean#L79) · [19](施行日期.lean#L1) |
| [株洲市畜禽养殖污染防治条例](原文/株洲市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 地域和事项](条文补录301.lean#L161) · [第 3 条 · 并列四项任务](条文补录1101.lean#L65) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 义务](行为规范001.lean#L152) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 7 条 · 条件许可行为](条文补录901.lean#L142) · [第 8 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L38) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 11 条 · 条件义务](条文补录401.lean#L184) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 13 条 · 条件禁止](条文补录401.lean#L197) · [第 14 条 · 数量下限](条文补录101.lean#L103) · [第 15 条 · 并列义务](条文补录401.lean#L210) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L38) · [第 17 条 · 并列两项任务](条文补录1101.lean#L78) · [第 18 条 · 及时办理](条文补录1201.lean#L104) · [第 19 条 · 规定要求核对](条文补录1401.lean#L78) · [第 21 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 22 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L11) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 24 条 · 罚款区间](数值规则.lean#L90) · [第 25 条 · 罚款上限](条文补录101.lean#L115) · [第 26 条 · 罚款上限](条文补录101.lean#L126) · [第 27 条 · 行动合法性核对](条文补录2501.lean#L26) · [第 29 条 · 施行日](条文补录14201.lean#L42) |
| [株洲市萍水河—渌水流域协同保护条例](原文/株洲市萍水河—渌水流域协同保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d) | 16 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 地域和事项](条文补录301.lean#L178) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 5 条 · 书面方式](条文补录1201.lean#L117) · [第 6 条 · 征求职责核对](条文补录2801.lean#L117) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 8 条 · 逐项履行核对](条文补录4301.lean#L12) · [第 9 条 · 数量下限](条文补录101.lean#L142) · [第 10 条 · 及时办理](条文补录1201.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L159) · [第 12 条 · 义务](行为规范001.lean#L163) · [第 13 条 · 层级履行核对](条文补录4701.lean#L58) · [第 14 条 · 义务](行为规范001.lean#L167) · [第 15 条 · 数量下限](条文补录101.lean#L153) · [第 16 条 · 施行日](条文补录001.lean#L650) |

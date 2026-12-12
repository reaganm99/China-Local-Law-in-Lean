# 汕头市地方性法规

[返回广东省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **24 件**。其中 24 件合计 **879 条**，0 件条数待核。已开始 24 件，含 322 条规则和 9 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [汕头市人民代表大会常务委员会讨论决定重大事项规定](https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca)

索引公布日 2020-04-03，施行日 2020-05-01。

> 第九条　对提请审议的重大事项的议案，市人大常委会应当在四个月内予以讨论、决定，情形复杂的，经主任会议决定可以适当延长期限；对提请审议的重大事项的报告，市人大常委会一般在两个月内予以讨论，可以提出审议意见、建议。但对于情况紧急的重大事项，市人大常委会应当及时讨论、决定。
> 有关重大事项的决议、决定草案，应当由主任会议、市人民代表大会有关专门委员会提出，并向市人大常委会会议作出说明。

[第 9 条 · 第九条第一款关于非紧急议案的期限规则 · 查看 Lean 形式化](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第九条第一款关于非紧急议案的期限规则。普通期限为四个月；情形复杂且经主任会议决定的，可以适当延期。 -/
def motionWithinPeriod (months : Nat) (complex approved : Bool)
    (withinGrantedExtension : Bool) : Bool :=
  decide (months ≤ 4) || (complex && approved && withinGrantedExtension)

theorem afterOrdinaryPeriodRequiresGrantedExtension
    (months : Nat) (late : ¬ months ≤ 4) (complex approved within : Bool) :
    motionWithinPeriod months complex approved within = (complex && approved && within) := by
  simp [motionWithinPeriod, late]

example : motionWithinPeriod 4 false false false = true := by decide
example : motionWithinPeriod 5 true true true = true := by decide
example : motionWithinPeriod 5 true false true = false := by decide
example : motionWithinPeriod 5 true true false = false := by decide
```

</details>

> 第十二条　市人大常委会对重大事项作出的决议、决定，有关机关应当严格执行，并在决议、决定规定的期限内向市人大常委会报告执行情况。执行情况可以在年度工作报告中集中报告，或者在有关专项工作报告中报告，对需要较长时间办理的，可以分阶段报告。
> 市人大常委会讨论重大事项的报告，提出审议意见、建议的，经主任会议决定，由市人大常委会办公室将审议意见、建议转送报告机关。报告机关应当自收到审议意见、建议之日起三个月内向市人大常委会报告办理结果。

[第 12 条 · 第十二条第二款关于收到审议意见、建议后的办理结果报告 · 查看 Lean 形式化](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第十二条第二款关于收到审议意见、建议后的办理结果报告。报告机关自收到转送的审议意见、建议之日起三个月内向市人大常委会报告办理结果。 -/
def resultReportWithinPeriod (received reported : Bool) (monthsSinceReceipt : Nat) : Bool :=
  received && reported && decide (monthsSinceReceipt ≤ 3)

theorem lateResultReportFailsPeriodCheck (months : Nat) (late : ¬ months ≤ 3) :
    resultReportWithinPeriod true true months = false := by
  simp [resultReportWithinPeriod, late]

example : resultReportWithinPeriod true true 3 = true := by decide
example : resultReportWithinPeriod true true 4 = false := by decide
example : resultReportWithinPeriod true false 2 = false := by decide
```

</details>

### [汕头市立法条例](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13)

按索引 2024-12-03 公布版本，2024-12-03 施行。

> 第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
> 征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。

[第 34 条 · 公开征求意见的一般期限和不公布例外 · 查看 Lean 形式化](汕头市立法条例.lean#L13)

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

### [汕头市荣誉市民称号授予办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd)

索引公布日 2001-10-19。

> 第六条　荣誉市民在本市可以享受以下待遇：
> （一）应邀列席每年市人民代表大会全体会议；
> （二）应邀参加由市人民政府有关部门组织的考察观光活动；
> （三）应邀参加本市举行的重大庆典活动，并享受贵宾礼遇；
> （四）在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利；
> （五）进出汕头口岸时，享受贵宾礼遇，各查验单位优先办理相关手续。

[第 6 条 · 第六条第三、四项 · 查看 Lean 形式化](汕头市荣誉市民称号授予办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第六条第三、四项。获邀参加本市重大庆典时享受贵宾礼遇。在本市短期停留期间，有关部门在食宿、交通、就医等方面提供便利 -/
def eligibleForCeremonyCourtesy (honoraryCitizen invitedToLocalMajorCeremony : Bool) : Bool :=
  honoraryCitizen && invitedToLocalMajorCeremony

def eligibleForShortStayConveniences (honoraryCitizen onLocalShortStay : Bool) : Bool :=
  honoraryCitizen && onLocalShortStay

theorem shortStayConveniencesDoNotRequireCeremonyInvitation :
    eligibleForShortStayConveniences true true = true ∧
    eligibleForCeremonyCourtesy true false = false := by decide

example : eligibleForCeremonyCourtesy true true = true := by decide
example : eligibleForShortStayConveniences false true = false := by decide
```

</details>

> 第八条　有关行政管理部门在依法处理涉及荣誉市民的案件之前，应当及时向市人民政府办公室或市人民政府外事侨务部门、台湾事务部门通报，并将处理意见及时报告市人民政府。

[第 8 条 · 第八条 · 查看 Lean 形式化](汕头市荣誉市民称号授予办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第八条。有关行政管理部门依法处理涉及荣誉市民的案件时，须事先及时向条文所列部门之一通报，并及时向市人民政府报告处理意见 -/
def satisfiesCaseNoticeAndReport
    (caseInvolvesHonoraryCitizen timelyPriorNoticeToGovernmentOffice
      timelyPriorNoticeToForeignAndOverseasChineseAffairs
      timelyPriorNoticeToTaiwanAffairs timelyOpinionReportToCityGovernment : Bool) : Bool :=
  !caseInvolvesHonoraryCitizen ||
    ((timelyPriorNoticeToGovernmentOffice ||
        timelyPriorNoticeToForeignAndOverseasChineseAffairs ||
        timelyPriorNoticeToTaiwanAffairs) && timelyOpinionReportToCityGovernment)

theorem reportDoesNotCureMissingPriorNotice :
    satisfiesCaseNoticeAndReport true false false false true = false := by decide

example : satisfiesCaseNoticeAndReport true false true false true = true := by decide
example : satisfiesCaseNoticeAndReport true true false false false = false := by decide
```

</details>

### [汕头市城市市容环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e)

索引公布日 2026-10-08。

> 第四十条　本条例自2026年12月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20261201 day

theorem boundary : ¬ started 20261130 ∧ started 20261201 := by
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
| [汕头市人民代表大会常务委员会讨论决定重大事项规定](原文/汕头市人民代表大会常务委员会讨论决定重大事项规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca) | 15 | [9](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L11) · [12](汕头市人民代表大会常务委员会讨论决定重大事项规定.lean#L31) |
| [汕头市立法条例](原文/汕头市立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13) | 69 | [第 4 条 · 义务](行为规范001.lean#L313) · [第 11 条 · 义务](行为规范001.lean#L317) · [第 12 条 · 阶段义务](条文补录501.lean#L80) · [第 14 条 · 分句条件义务](条文补录601.lean#L391) · [第 19 条 · 义务](行为规范001.lean#L321) · [第 24 条 · 过半数](条文补录101.lean#L179) · [第 32 条 · 分项义务](条文补录301.lean#L242) · [34](汕头市立法条例.lean#L13) · [第 36 条 · 阶段义务](条文补录501.lean#L93) · [第 37 条 · 阶段义务](条文补录501.lean#L106) · [第 51 条 · 过半数](条文补录101.lean#L193) · [第 53 条 · 日数余量](条文补录001.lean#L952) · [第 54 条 · 日数余量](条文补录001.lean#L966) · [第 55 条 · 阶段义务](条文补录501.lean#L119) · [第 57 条 · 过半数](条文补录101.lean#L207) · [第 60 条 · 日数余量](条文补录001.lean#L979) · [第 62 条 · 日数余量](条文补录001.lean#L992) · [第 63 条 · 阶段义务](条文补录501.lean#L132) · [第 67 条 · 义务](行为规范001.lean#L325) |
| [汕头市荣誉市民称号授予办法](原文/汕头市荣誉市民称号授予办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f6d722fd) | 11 | [6](汕头市荣誉市民称号授予办法.lean#L11) · [8](汕头市荣誉市民称号授予办法.lean#L34) |
| [汕头市专利保护和促进条例](原文/汕头市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017ce5b267042faa) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L14) · [第 5 条 · 义务](行为规范001.lean#L65) · [第 7 条 · 义务](行为规范001.lean#L69) · [第 8 条 · 禁止](行为规范001.lean#L73) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 10 条 · 日数余量](条文补录001.lean#L14) · [第 12 条 · 期限余量](数值规则.lean#L11) · [第 13 条 · 分句条件义务](条文补录601.lean#L27) · [第 14 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 分句条件禁止](条文补录601.lean#L53) · [第 20 条 · 义务](行为规范001.lean#L77) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 条件义务](条文补录401.lean#L15) · [第 26 条 · 条件义务](条文补录401.lean#L28) · [第 28 条 · 义务](行为规范001.lean#L81) · [第 31 条 · 罚款区间](条文补录001.lean#L27) · [第 32 条 · 罚款区间](条文补录001.lean#L43) · [第 33 条 · 罚款区间](条文补录001.lean#L56) · [第 36 条 · 施行日](条文补录001.lean#L69) |
| [汕头市人民代表大会常务委员会立法听证条例](原文/汕头市人民代表大会常务委员会立法听证条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6c7fb25eb) | 35 | [第 4 条 · 任一情形](条文补录001.lean#L82) · [第 10 条 · 义务](行为规范001.lean#L88) · [第 11 条 · 义务](行为规范001.lean#L92) · [第 14 条 · 数量下限](条文补录101.lean#L13) · [第 15 条 · 义务](行为规范001.lean#L96) · [第 20 条 · 条件义务](条文补录401.lean#L41) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L79) · [第 23 条 · 任一情形](条文补录001.lean#L100) · [第 24 条 · 阶段义务](条文补录501.lean#L15) · [第 32 条 · 义务](行为规范001.lean#L100) · [第 33 条 · 义务](行为规范001.lean#L104) · [第 35 条 · 施行日](条文补录001.lean#L116) |
| [汕头市人民代表大会常务委员会议事规则](原文/汕头市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a) | 55 | [第 6 条 · 过半数](条文补录101.lean#L26) · [第 9 条 · 条件义务](条文补录401.lean#L54) · [第 30 条 · 分句条件义务](条文补录601.lean#L92) · [第 33 条 · 义务](行为规范001.lean#L111) · [第 34 条 · 义务](行为规范001.lean#L115) · [第 40 条 · 分句条件义务](条文补录601.lean#L105) · [第 46 条 · 条件义务](条文补录401.lean#L67) · [第 47 条 · 义务](行为规范001.lean#L119) · [第 50 条 · 过半数](条文补录101.lean#L43) · [第 55 条 · 施行日](条文补录001.lean#L129) |
| [汕头市噪声污染防治条例](原文/汕头市噪声污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a) | 30 | [第 2 条 · 地域和事项](条文补录301.lean#L30) · [第 4 条 · 义务](行为规范001.lean#L126) · [第 6 条 · 义务](行为规范001.lean#L130) · [第 7 条 · 义务](行为规范001.lean#L134) · [第 12 条 · 提前量](条文补录101.lean#L58) · [第 14 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 15 条 · 义务](行为规范001.lean#L138) · [第 18 条 · 条件下的义务与禁止](条文补录601.lean#L131) · [第 25 条 · 罚款区间](条文补录001.lean#L142) · [第 26 条 · 罚款区间](数值规则.lean#L29) · [第 27 条 · 罚款区间](条文补录001.lean#L157) · [第 28 条 · 任一情形](条文补录001.lean#L170) |
| [汕头市城市供水用水条例](原文/汕头市城市供水用水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f15631311e) | 75 | [第 2 条 · 地域和事项](条文补录301.lean#L46) · [第 3 条 · 直接负责事项](条文补录801.lean#L11) · [第 7 条 · 分句条件义务](条文补录601.lean#L144) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 14 条 · 义务](行为规范001.lean#L145) · [第 15 条 · 条件义务](条文补录401.lean#L80) · [第 17 条 · 义务](行为规范001.lean#L149) · [第 18 条 · 阶段义务](条文补录501.lean#L28) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 22 条 · 禁止行为](条文补录001.lean#L187) · [第 24 条 · 义务](行为规范001.lean#L153) · [第 26 条 · 条件义务](条文补录401.lean#L93) · [第 27 条 · 义务](行为规范001.lean#L157) · [第 28 条 · 义务](行为规范001.lean#L161) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L183) · [第 30 条 · 义务](行为规范001.lean#L165) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L196) · [第 33 条 · 义务](行为规范001.lean#L169) · [第 35 条 · 期限余量](数值规则.lean#L42) · [第 39 条 · 义务](行为规范001.lean#L173) · [第 40 条 · 义务](行为规范001.lean#L177) · [第 41 条 · 日数余量](条文补录001.lean#L206) · [第 43 条 · 日数余量](条文补录001.lean#L220) · [第 44 条 · 分句条件禁止](条文补录601.lean#L209) · [第 47 条 · 义务](行为规范001.lean#L181) · [第 48 条 · 条件义务](条文补录401.lean#L106) · [第 51 条 · 义务](行为规范001.lean#L185) · [第 54 条 · 义务](行为规范001.lean#L189) · [第 55 条 · 义务](行为规范001.lean#L193) · [第 56 条 · 任一情形](条文补录001.lean#L234) · [第 57 条 · 义务](行为规范001.lean#L197) · [第 58 条 · 并列义务](条文补录401.lean#L119) · [第 59 条 · 阶段义务](条文补录501.lean#L41) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 61 条 · 义务](行为规范001.lean#L201) · [第 62 条 · 义务](行为规范001.lean#L205) · [第 63 条 · 罚款区间](条文补录001.lean#L253) · [第 64 条 · 罚款区间](条文补录001.lean#L270) · [第 65 条 · 任一情形](条文补录001.lean#L289) · [第 66 条 · 罚款区间](条文补录001.lean#L306) · [第 67 条 · 任一情形](条文补录001.lean#L319) · [第 68 条 · 罚款区间](条文补录001.lean#L336) · [第 69 条 · 罚款区间](条文补录001.lean#L352) |
| [汕头市城市市容环境卫生管理条例](原文/汕头市城市市容环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4b4724150e) | 40 | [第 4 条 · 村居委员会职责](条文补录701.lean#L14) · [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 7 条 · 义务与禁止](条文补录601.lean#L235) · [第 8 条 · 并列义务](条文补录401.lean#L132) · [第 10 条 · 罚款区间](条文补录001.lean#L367) · [第 11 条 · 罚款区间](条文补录001.lean#L382) · [第 12 条 · 条件义务](条文补录401.lean#L145) · [第 13 条 · 罚款区间](条文补录001.lean#L395) · [第 14 条 · 罚款区间](条文补录001.lean#L409) · [第 15 条 · 义务](行为规范001.lean#L212) · [第 16 条 · 罚款区间](条文补录001.lean#L423) · [第 17 条 · 罚款区间](条文补录001.lean#L437) · [第 18 条 · 罚款区间](条文补录001.lean#L455) · [第 19 条 · 罚款区间](条文补录001.lean#L470) · [第 20 条 · 罚款区间](条文补录001.lean#L483) · [第 22 条 · 罚款区间](条文补录001.lean#L497) · [第 23 条 · 罚款区间](条文补录001.lean#L517) · [第 24 条 · 罚款区间](条文补录001.lean#L537) · [第 25 条 · 罚款区间](条文补录001.lean#L550) · [第 26 条 · 义务](行为规范001.lean#L216) · [第 27 条 · 罚款区间](条文补录001.lean#L564) · [第 29 条 · 罚款区间](条文补录001.lean#L579) · [第 32 条 · 罚款区间](条文补录001.lean#L594) · [第 34 条 · 罚款区间](条文补录001.lean#L609) · [第 35 条 · 罚款区间](条文补录001.lean#L624) · [第 37 条 · 条件义务](条文补录401.lean#L158) · [40](施行日期.lean#L1) |
| [汕头市基础教育投入保障条例](原文/汕头市基础教育投入保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302) | 29 | [第 2 条 · 地域和事项](条文补录301.lean#L62) · [第 3 条 · 职责分工事项](条文补录801.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L12) · [第 13 条 · 分句条件义务](条文补录601.lean#L248) · [第 19 条 · 义务](行为规范001.lean#L16) · [第 21 条 · 义务](行为规范001.lean#L20) · [第 23 条 · 义务](行为规范001.lean#L24) |
| [汕头市市政设施管理条例](原文/汕头市市政设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e) | 51 | [第 4 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 分句条件义务](条文补录601.lean#L261) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L274) · [第 11 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 分句条件义务](条文补录601.lean#L287) · [第 14 条 · 分句条件禁止](条文补录601.lean#L300) · [第 15 条 · 批准或同意等前提](条文补录501.lean#L54) · [第 17 条 · 禁止行为](条文补录001.lean#L640) · [第 20 条 · 禁止](行为规范001.lean#L223) · [第 22 条 · 提前量](条文补录101.lean#L70) · [第 23 条 · 条件义务](条文补录401.lean#L184) · [第 24 条 · 条件义务](条文补录401.lean#L197) · [第 25 条 · 禁止行为](条文补录001.lean#L662) · [第 29 条 · 禁止行为](条文补录001.lean#L683) · [第 31 条 · 义务](行为规范001.lean#L227) · [第 33 条 · 罚款区间](条文补录001.lean#L702) · [第 34 条 · 罚款区间](条文补录001.lean#L715) · [第 35 条 · 罚款区间](条文补录001.lean#L728) · [第 36 条 · 罚款区间](条文补录001.lean#L741) · [第 37 条 · 罚款区间](条文补录001.lean#L757) · [第 38 条 · 罚款区间](条文补录001.lean#L770) · [第 39 条 · 罚款区间](条文补录001.lean#L783) · [第 41 条 · 罚款区间](数值规则.lean#L55) · [第 42 条 · 罚款区间](条文补录001.lean#L796) · [第 43 条 · 罚款区间](条文补录001.lean#L809) · [第 45 条 · 条件义务](条文补录401.lean#L210) |
| [汕头市旅游资源保护和开发条例](原文/汕头市旅游资源保护和开发条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3) | 27 | [第 6 条 · 义务](行为规范001.lean#L31) · [第 12 条 · 义务](行为规范001.lean#L35) · [第 16 条 · 义务](行为规范001.lean#L39) · [第 18 条 · 条件义务](条文补录401.lean#L223) · [第 21 条 · 条件义务](条文补录401.lean#L236) |
| [汕头市殡葬管理条例](原文/汕头市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840939c0014) | 42 | [第 4 条 · 义务](行为规范001.lean#L234) · [第 5 条 · 分项义务](条文补录301.lean#L78) · [第 7 条 · 条件义务](条文补录401.lean#L249) · [第 10 条 · 分句条件义务](条文补录601.lean#L313) · [第 12 条 · 数量上限](条文补录101.lean#L91) · [第 16 条 · 条件禁止](条文补录401.lean#L262) · [第 26 条 · 义务](行为规范001.lean#L238) · [第 30 条 · 义务](行为规范001.lean#L242) · [第 31 条 · 罚款区间](条文补录001.lean#L822) · [第 32 条 · 罚款区间](条文补录001.lean#L835) · [第 33 条 · 倍数罚款](条文补录101.lean#L103) · [第 34 条 · 罚款区间](条文补录001.lean#L848) · [第 35 条 · 罚款区间](数值规则.lean#L68) · [第 36 条 · 罚款区间](条文补录001.lean#L861) |
| [汕头市河长制条例](原文/汕头市河长制条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b4fc3e1155f) | 32 | [第 5 条 · 义务](行为规范001.lean#L46) · [第 6 条 · 义务](行为规范001.lean#L50) · [第 9 条 · 并列义务](条文补录401.lean#L275) · [第 10 条 · 数量下限](条文补录101.lean#L118) · [第 12 条 · 数量下限](条文补录101.lean#L133) · [第 13 条 · 数量下限](条文补录101.lean#L149) · [第 17 条 · 条件义务](条文补录401.lean#L288) · [第 21 条 · 条件义务](条文补录401.lean#L301) · [第 23 条 · 义务](行为规范001.lean#L54) · [第 24 条 · 义务](行为规范001.lean#L58) · [第 26 条 · 并列义务](条文补录401.lean#L314) |
| [汕头市潮剧保护传承条例](原文/汕头市潮剧保护传承条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e908669e50d6d) | 26 | [第 2 条 · 地域和事项](条文补录301.lean#L98) · [第 5 条 · 并列义务](条文补录401.lean#L327) · [第 8 条 · 义务](行为规范001.lean#L249) · [第 10 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 并列义务](条文补录401.lean#L340) · [第 16 条 · 义务](行为规范001.lean#L253) · [第 26 条 · 施行日](条文补录001.lean#L874) |
| [汕头市潮汕菜特色品牌促进条例](原文/汕头市潮汕菜特色品牌促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818187c29b500187ef14db0470f3) | 23 | [第 2 条 · 地域和事项](条文补录301.lean#L114) · [第 4 条 · 义务](行为规范001.lean#L260) · [第 6 条 · 阶段禁止](条文补录501.lean#L67) · [第 8 条 · 并列义务](条文补录401.lean#L353) · [第 12 条 · 义务](行为规范001.lean#L264) · [第 16 条 · 义务](行为规范001.lean#L268) · [第 17 条 · 义务](行为规范001.lean#L272) · [第 21 条 · 并列义务](条文补录401.lean#L366) · [第 23 条 · 施行日](条文补录001.lean#L887) |
| [汕头市爱国卫生条例](原文/汕头市爱国卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e42cbd211d4c) | 24 | [第 2 条 · 地域和事项](条文补录301.lean#L130) · [第 11 条 · 义务](行为规范001.lean#L279) · [第 14 条 · 条件义务](条文补录401.lean#L379) · [第 16 条 · 义务](行为规范001.lean#L283) · [第 24 条 · 施行日](条文补录001.lean#L900) |
| [汕头市电力设施建设与保护条例](原文/汕头市电力设施建设与保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d) | 58 | [第 2 条 · 地域和事项](条文补录301.lean#L146) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 义务](行为规范001.lean#L290) · [第 9 条 · 分项义务](条文补录301.lean#L162) · [第 10 条 · 条件义务](条文补录401.lean#L392) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L326) · [第 13 条 · 义务](行为规范001.lean#L294) · [第 20 条 · 普遍禁止](条文补录701.lean#L40) · [第 21 条 · 条件义务](条文补录401.lean#L405) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L339) · [第 25 条 · 日数余量](条文补录001.lean#L913) · [第 35 条 · 禁止](行为规范001.lean#L298) · [第 37 条 · 禁止](行为规范001.lean#L302) · [第 39 条 · 禁止](行为规范001.lean#L306) · [第 42 条 · 分项禁止](条文补录301.lean#L184) · [第 43 条 · 分项禁止](条文补录301.lean#L203) · [第 44 条 · 分项禁止](条文补录301.lean#L223) · [第 47 条 · 分句条件义务](条文补录601.lean#L352) · [第 49 条 · 罚款区间](数值规则.lean#L81) · [第 51 条 · 罚款区间](条文补录001.lean#L926) · [第 52 条 · 倍数罚款](条文补录101.lean#L165) · [第 53 条 · 分句条件义务](条文补录601.lean#L365) |
| [汕头市禁止燃放烟花爆竹规定](原文/汕头市禁止燃放烟花爆竹规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4e57e3335c5) | 8 | [第 4 条 · 村居委员会职责](条文补录701.lean#L53) · [第 5 条 · 分句条件义务](条文补录601.lean#L378) · [第 7 条 · 罚款区间](数值规则.lean#L94) · [第 8 条 · 施行日](条文补录001.lean#L939) |
| [汕头市练江流域水污染防治条例](原文/汕头市练江流域水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441) | 51 | [第 4 条 · 义务](行为规范001.lean#L332) · [第 7 条 · 义务](行为规范001.lean#L336) · [第 8 条 · 任一情形](条文补录001.lean#L1006) · [第 9 条 · 义务](行为规范001.lean#L340) · [第 10 条 · 义务](行为规范001.lean#L344) · [第 13 条 · 义务](行为规范001.lean#L348) · [第 16 条 · 义务](行为规范001.lean#L352) · [第 19 条 · 义务](行为规范001.lean#L356) · [第 21 条 · 分句条件禁止](条文补录601.lean#L404) · [第 23 条 · 义务](行为规范001.lean#L360) · [第 25 条 · 义务](行为规范001.lean#L364) · [第 28 条 · 义务](行为规范001.lean#L368) · [第 29 条 · 义务](行为规范001.lean#L372) · [第 30 条 · 义务](行为规范001.lean#L376) · [第 32 条 · 义务](行为规范001.lean#L380) · [第 33 条 · 义务](行为规范001.lean#L384) · [第 35 条 · 义务](行为规范001.lean#L388) · [第 36 条 · 义务](行为规范001.lean#L392) · [第 37 条 · 义务](行为规范001.lean#L396) · [第 41 条 · 义务](行为规范001.lean#L400) · [第 42 条 · 义务](行为规范001.lean#L404) · [第 43 条 · 义务](行为规范001.lean#L408) · [第 44 条 · 义务](行为规范001.lean#L412) · [第 45 条 · 义务](行为规范001.lean#L416) |
| [汕头市行政执法监督条例](原文/汕头市行政执法监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384) | 40 | [第 7 条 · 并列义务](条文补录401.lean#L418) · [第 9 条 · 分句条件义务](条文补录601.lean#L417) · [第 10 条 · 义务](行为规范001.lean#L423) · [第 13 条 · 工作日数余量](条文补录001.lean#L1023) · [第 14 条 · 日数余量](条文补录001.lean#L1047) · [第 15 条 · 义务](行为规范001.lean#L427) · [第 18 条 · 义务](行为规范001.lean#L431) · [第 19 条 · 义务](行为规范001.lean#L435) · [第 21 条 · 义务](行为规范001.lean#L439) · [第 22 条 · 条件义务](条文补录401.lean#L431) · [第 23 条 · 数量下限](条文补录101.lean#L225) · [第 24 条 · 条件义务](条文补录401.lean#L444) · [第 28 条 · 条件义务](条文补录401.lean#L457) · [第 34 条 · 工作日数余量](条文补录001.lean#L1060) · [第 36 条 · 期限余量](数值规则.lean#L110) |
| [汕头市防御雷电灾害条例](原文/汕头市防御雷电灾害条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72) | 27 | [第 4 条 · 义务](行为规范001.lean#L446) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 8 条 · 义务](行为规范001.lean#L450) · [第 16 条 · 义务](行为规范001.lean#L454) · [第 17 条 · 并列义务](条文补录401.lean#L470) · [第 18 条 · 期限余量](数值规则.lean#L124) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L430) · [第 20 条 · 条件义务](条文补录401.lean#L483) · [第 21 条 · 义务](行为规范001.lean#L458) · [第 22 条 · 义务](行为规范001.lean#L462) · [第 27 条 · 施行日](条文补录001.lean#L1080) |
| [汕头市青年志愿服务促进条例](原文/汕头市青年志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4) | 41 | [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 条件义务](条文补录401.lean#L496) · [第 8 条 · 义务](行为规范001.lean#L469) · [第 10 条 · 阶段义务](条文补录501.lean#L145) · [第 12 条 · 义务](行为规范001.lean#L473) · [第 13 条 · 义务](行为规范001.lean#L477) · [第 18 条 · 分项义务](条文补录301.lean#L264) · [第 21 条 · 任一情形](条文补录001.lean#L1093) · [第 23 条 · 义务](行为规范001.lean#L481) · [第 26 条 · 禁止](行为规范001.lean#L485) · [第 34 条 · 义务](行为规范001.lean#L489) · [第 38 条 · 分句条件义务](条文补录601.lean#L443) |
| [汕头市预防和查处窃电行为条例](原文/汕头市预防和查处窃电行为条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6481f2569) | 34 | [第 2 条 · 地域和事项](条文补录301.lean#L285) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 10 条 · 义务](行为规范001.lean#L496) · [第 11 条 · 并列义务](条文补录401.lean#L509) · [第 14 条 · 义务](行为规范001.lean#L500) · [第 16 条 · 条件义务](条文补录401.lean#L522) · [第 17 条 · 日数余量](条文补录001.lean#L1112) · [第 18 条 · 日数余量](条文补录001.lean#L1125) · [第 19 条 · 数量上限](条文补录101.lean#L237) · [第 21 条 · 数量上限](条文补录101.lean#L252) · [第 23 条 · 义务](行为规范001.lean#L504) · [第 24 条 · 数量下限](条文补录101.lean#L267) · [第 27 条 · 罚款区间](数值规则.lean#L138) |

# 三门峡市地方性法规

[返回河南省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 12 件合计 **430 条**，0 件条数待核。已开始 12 件，含 383 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [三门峡市古树名木保护条例](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197)

2025-12-25公布，自2026-03-01施行。

> 第九条　对古树按照下列标准实行分级保护：
> （一）树龄五百年以上的，实行一级保护；
> （二）树龄三百年以上不满五百年的，实行二级保护；
> （三）树龄一百年以上不满三百年的，实行三级保护。
> 对名木均实行一级保护，不受树龄限制。

[第 9 条 · 全条 · 查看 Lean 形式化](三门峡市古树名木保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ProtectionLevel where
  | first
  | second
  | third
  deriving DecidableEq

-- 适用于已认定的名木，以及评定树龄等级的非名木树木。
-- excludedForestTree 表示属于第三条所排除的人工培育、以生产木材为主要目的的
-- 商品林中的树木；该排除条件仅用于判断古树，不用于判断名木。
def protectionLevel (age : Nat) (notable excludedForestTree : Bool) :
    Option ProtectionLevel :=
  if notable then some .first
  else if excludedForestTree then none
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem notableTreeAlwaysFirstLevel (age : Nat) (excludedForestTree : Bool) :
    protectionLevel age true excludedForestTree = some .first := by
  simp [protectionLevel]

example : protectionLevel 99 false false = none := by decide
example : protectionLevel 100 false false = some .third := by decide
example : protectionLevel 299 false false = some .third := by decide
example : protectionLevel 300 false false = some .second := by decide
example : protectionLevel 499 false false = some .second := by decide
example : protectionLevel 500 false false = some .first := by decide
example : protectionLevel 500 false true = none := by decide
example : protectionLevel 25 true false = some .first := by decide
```

</details>

> 第二十九条　本条例自2026年3月1日起施行。

[第 29 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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

### [三门峡市城市环境卫生管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十四条　环境卫生行政主管部门应当对环境卫生责任区和责任人制度的实施情况进行指导、监督、检查，监督、检查情况应当向社会公布。

[第 14 条 · 监督与检查情况公开 · 查看 Lean 形式化](三门峡市城市环境卫生管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 监督与检查情况公开。环境卫生主管部门应当公开环境卫生责任区和责任人制度实施的监督及检查情况。 -/
def article14PublicationRequired (coveredSystem supervisionResults inspectionResults : Bool) : Bool :=
  coveredSystem && (supervisionResults || inspectionResults)

theorem inspectionResultsRequirePublication (supervisionResults : Bool) :
    article14PublicationRequired true supervisionResults true = true := by
  cases supervisionResults <;> decide

example : article14PublicationRequired true true false = true := by decide
example : article14PublicationRequired false true true = false := by decide
```

</details>

> 第十七条　城市道路、广场、商场、公园、会展中心、车站、码头等公共场所的公共厕所应当免费使用。
> 公共厕所应当设置统一的明显标志，由专人管理，按时冲刷、清掏，定期消毒，保持内外整洁、设施完好。
> 公共厕所使用人应当自觉维护公共厕所的清洁卫生，爱护公共卫生设施。
> 提倡、鼓励和支持沿街单位内部厕所对外开放使用。

[第 17 条 · 第一款 · 查看 Lean 形式化](三门峡市城市环境卫生管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款。公共场所的公共厕所应当免费使用。 -/
def article17FreeUseCompliant (publicVenue publicToilet chargesForUse : Bool) : Bool :=
  !(publicVenue && publicToilet && chargesForUse)

theorem chargingAtPublicToiletViolatesFreeUse :
    article17FreeUseCompliant true true true = false := by decide

example : article17FreeUseCompliant true true false = true := by decide
example : article17FreeUseCompliant true false true = true := by decide
```

</details>

### [三门峡市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十五条　公民应当参与文明社区建设，自觉遵守下列规定：
> （一）不得侵占疏散通道、安全出口、消防通道、无障碍通道，不乱停乱放车辆和堆放杂物，不私搭乱建，不挤占公共区域，不私拉电线为电动车充电；
> （二）进行装修装饰作业、娱乐健身等行为应当遵守有关规定，避免干扰周边居民正常生活；
> （三）不在室外悬挂、摆放有碍观瞻或者危害公共安全的物品；
> （四）不得从建筑物或者其他高空抛掷物品；
> （五）法律、法规的其他规定。

[第 15 条 · 第二项 · 查看 Lean 形式化](三门峡市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二项。装修装饰、娱乐健身活动须遵守规定并避免干扰周边居民正常生活。 -/
def article15ActivityCompliant (regulatedActivity followsRules disruptsNeighbors : Bool) : Bool :=
  !regulatedActivity || (followsRules && !disruptsNeighbors)

theorem disruptiveRenovationFails (followsRules : Bool) :
    article15ActivityCompliant true followsRules true = false := by
  cases followsRules <;> decide

example : article15ActivityCompliant true true false = true := by decide
example : article15ActivityCompliant true false false = false := by decide
```

</details>

> 第三十条　市、县（市、区）人民政府应当根据共享交通工具运营企业车辆管理和服务质量，控制其车辆投放总量。城市管理部门、公安机关交通管理部门共同指导共享交通工具停放管理。
> 共享交通工具运营企业应当按照当地政府规划，科学合理布局车辆停放点，规范用户停车行为，及时清理违规停放、存在安全隐患和不能使用的车辆。

[第 30 条 · 第二款 · 查看 Lean 形式化](三门峡市文明行为促进条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款。运营企业须及时清理违规停放、存在安全隐患或不能使用的车辆。 -/
def article30PromptRemovalRequired (sharedVehicle improperlyParked hasSafetyHazard unusable : Bool) : Bool :=
  sharedVehicle && (improperlyParked || hasSafetyHazard || unusable)

theorem unusableVehicleRequiresRemoval (improperlyParked hasSafetyHazard : Bool) :
    article30PromptRemovalRequired true improperlyParked hasSafetyHazard true = true := by
  cases improperlyParked <;> cases hasSafetyHazard <;> decide

example : article30PromptRemovalRequired true true false false = true := by decide
example : article30PromptRemovalRequired true false false false = false := by decide
```

</details>

### [三门峡市白天鹅及其栖息地保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b)

索引公布日 2026-08-13，施行日 2026-08-15。

> 第十五条　禁止任何单位和个人损毁、涂改、擅自移动保护区、重点保护区的相关界标、保护标识、标牌或者其他设施。

[第 15 条 · 保护区域设施 · 查看 Lean 形式化](三门峡市白天鹅及其栖息地保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 保护区域设施。禁止损毁、涂改或擅自移动保护区、重点保护区的界标、保护标识、标牌及其他相关设施。 -/
def article15FacilityActionProhibited
    (coveredFacility damaged defaced moved authorized : Bool) : Bool :=
  coveredFacility && (damaged || defaced || (moved && !authorized))

theorem authorizedMovementDoesNotExcuseDamage :
    article15FacilityActionProhibited true true false true true = true := by decide

example : article15FacilityActionProhibited true false false true false = true := by decide
example : article15FacilityActionProhibited true false false true true = false := by decide
```

</details>

> 第三十六条　违反本条例相关规定，被责令限期恢复而不恢复的，经催告后仍不恢复，已经或者将对白天鹅栖息地自然资源造成破坏的，县级以上林业行政主管部门可以代履行，代履行的费用由当事人承担。

[第 36 条 · 恢复命令的代履行 · 查看 Lean 形式化](三门峡市白天鹅及其栖息地保护条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 恢复命令的代履行。相关恢复命令逾期未履行，经催告仍未恢复，且已经或将造成法定资源损害时，县级以上林业主管部门可代履行。 -/
def article36SubstitutePerformanceAllowed
    (competentAuthority relevantOrder deadlineMissed demandUnfulfilled actualDamage futureDamage : Bool) : Bool :=
  competentAuthority && relevantOrder && deadlineMissed && demandUnfulfilled &&
    (actualDamage || futureDamage)

theorem substitutePerformanceRequiresDemand (futureDamage : Bool) :
    article36SubstitutePerformanceAllowed true true true false true futureDamage = false := by
  cases futureDamage <;> decide

example : article36SubstitutePerformanceAllowed true true true true false true = true := by decide
example : article36SubstitutePerformanceAllowed true true true true false false = false := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [三门峡市古树名木保护条例](原文/三门峡市古树名木保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 加强工作](条文补录1701.lean#L38) · [第 6 条 · 直接负责事项](条文补录801.lean#L26) · [第 7 条 · 鼓励事项](条文补录1501.lean#L40) · [第 8 条 · 鼓励事项](条文补录1501.lean#L54) · [9](三门峡市古树名木保护条例.lean#L12) · [第 10 条 · 工作日数余量](条文补录001.lean#L73) · [第 11 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 12 条 · 普遍禁止](条文补录701.lean#L27) · [第 13 条 · 阶段义务](条文补录501.lean#L41) · [第 14 条 · 机构身份与应办事项记录](条文补录13401.lean#L10) · [第 15 条 · 分句条件义务](条文补录601.lean#L40) · [第 16 条 · 条件义务](条文补录401.lean#L15) · [第 17 条 · 及时办理](条文补录1201.lean#L39) · [第 18 条 · 并列两项任务](条文补录1101.lean#L13) · [第 19 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 21 条 · 清单禁止适用](条文补录2001.lean#L13) · [第 22 条 · 条件义务](条文补录401.lean#L28) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L12) · [第 25 条 · 义务](行为规范001.lean#L19) · [第 26 条 · 罚款区间](条文补录001.lean#L87) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 28 条 · 法律法规转致](条文补录1001.lean#L78) · [29](施行日期.lean#L1) |
| [三门峡市城市环境卫生管理条例](原文/三门峡市城市环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 6 条 · 义务](行为规范001.lean#L26) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 8 条 · 层级履行核对](条文补录4701.lean#L28) · [第 9 条 · 办理程度核对](条文补录2501.lean#L13) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 11 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 12 条 · 决定审批主体](条文补录2201.lean#L12) · [14](三门峡市城市环境卫生管理条例.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L30) · [第 16 条 · 义务](行为规范001.lean#L34) · [17](三门峡市城市环境卫生管理条例.lean#L26) · [第 18 条 · 义务和禁令分句分别核对](条文补录10301.lean#L12) · [第 19 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 20 条 · 在字限定与同案行为核对](条文补录8101.lean#L11) · [第 21 条 · 义务](行为规范001.lean#L38) · [第 22 条 · 义务与禁止](条文补录601.lean#L53) · [第 23 条 · 擅自行为限制](条文补录1301.lean#L26) · [第 24 条 · 建立与健全事项](条文补录1601.lean#L38) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L68) · [第 26 条 · 义务](行为规范001.lean#L42) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 28 条 · 条件义务](条文补录401.lean#L41) · [第 30 条 · 明示途径核对](条文补录2701.lean#L25) · [第 31 条 · 并列行为核对](条文补录2301.lean#L12) · [第 32 条 · 分项义务](条文补录301.lean#L75) · [第 33 条 · 义务](行为规范001.lean#L46) · [第 34 条 · 义务](行为规范001.lean#L50) · [第 36 条 · 禁止行为](条文补录001.lean#L100) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L51) · [第 38 条 · 法律法规转致](条文补录1001.lean#L91) · [第 40 条 · 罚款区间](条文补录001.lean#L124) · [第 41 条 · 罚款区间](条文补录001.lean#L142) · [第 42 条 · 罚款区间](条文补录001.lean#L157) · [第 43 条 · 罚款区间](条文补录001.lean#L172) · [第 44 条 · 罚款区间](数值规则.lean#L40) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 47 条 · 施行日](条文补录14201.lean#L14) |
| [三门峡市文明行为促进条例](原文/三门峡市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L12) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 5 条 · 属地管辖及办理职责核对](条文补录8401.lean#L11) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 7 条 · 义务](行为规范001.lean#L107) · [第 8 条 · 逐年活动指定周核对](条文补录11301.lean#L11) · [第 13 条 · 逐项履行和适用性核对](条文补录7901.lean#L32) · [15](三门峡市文明行为促进条例.lean#L11) · [第 18 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 19 条 · 义务](行为规范001.lean#L111) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 21 条 · 义务](行为规范001.lean#L115) · [第 22 条 · 鼓励事项](条文补录1501.lean#L124) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 26 条 · 鼓励事项](条文补录1501.lean#L138) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L181) · [第 28 条 · 加强工作](条文补录1701.lean#L90) · [第 29 条 · 义务](行为规范001.lean#L119) · [30](三门峡市文明行为促进条例.lean#L31) · [第 31 条 · 办理程度核对](条文补录2501.lean#L39) · [第 32 条 · 明示办理依据核对](条文补录6301.lean#L10) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L194) · [第 34 条 · 建立与健全事项](条文补录1601.lean#L207) · [第 35 条 · 社会公开](条文补录1201.lean#L78) · [第 36 条 · 法律法规转致](条文补录1001.lean#L195) · [第 37 条 · 立即指令核对](条文补录2601.lean#L26) · [第 38 条 · 罚款区间](条文补录001.lean#L239) · [第 39 条 · 罚款区间](条文补录001.lean#L254) · [第 40 条 · 罚款区间](数值规则.lean#L79) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 42 条 · 施行日](条文补录14201.lean#L42) |
| [三门峡市白天鹅及其栖息地保护条例](原文/三门峡市白天鹅及其栖息地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L30) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录14202.lean#L12) · [第 3 条 · 地域和管理活动扩展核对](条文补录5001.lean#L102) · [第 4 条 · 原则适用核对](条文补录3801.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L145) · [第 7 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 9 条 · 协助职责核对](条文补录2801.lean#L26) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 11 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 13 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 14 条 · 义务](行为规范001.lean#L149) · [15](三门峡市白天鹅及其栖息地保护条例.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L337) · [第 17 条 · 禁止行为](条文补录001.lean#L358) · [第 18 条 · 分项禁止](条文补录301.lean#L157) · [第 19 条 · 义务](行为规范001.lean#L153) · [第 20 条 · 义务](行为规范001.lean#L157) · [第 21 条 · 义务](行为规范001.lean#L161) · [第 22 条 · 义务](行为规范001.lean#L165) · [第 24 条 · 义务](行为规范001.lean#L169) · [第 25 条 · 规定要求核对](条文补录1401.lean#L78) · [第 26 条 · 逐年活动日期核对](条文补录11301.lean#L26) · [第 27 条 · 县级以上职责](条文补录701.lean#L79) · [第 28 条 · 县级以上职责](条文补录701.lean#L92) · [第 29 条 · 阶段义务](条文补录501.lean#L67) · [第 31 条 · 法律法规转致](条文补录1001.lean#L234) · [第 32 条 · 罚款区间](数值规则.lean#L105) · [第 33 条 · 罚款区间](条文补录001.lean#L377) · [第 34 条 · 罚款区间](条文补录001.lean#L395) · [第 35 条 · 罚款区间](条文补录001.lean#L413) · [36](三门峡市白天鹅及其栖息地保护条例.lean#L26) · [第 37 条 · 列举行为行政处分核对](条文补录3401.lean#L12) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L42) · [第 39 条 · 施行日](条文补录14201.lean#L56) |
| [三门峡市仰韶文化遗址保护条例](原文/三门峡市仰韶文化遗址保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5) | 32 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 4 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 加强工作](条文补录1701.lean#L12) · [第 7 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 8 条 · 组织及个人监督权核对](条文补录4001.lean#L11) · [第 9 条 · 禁止事项正反记录核对](条文补录9701.lean#L12) · [第 10 条 · 两类引用要求核对](条文补录5201.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L12) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 13 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 14 条 · 阶段义务](条文补录501.lean#L15) · [第 15 条 · 根据实际情况办理](条文补录1801.lean#L25) · [第 16 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 17 条 · 分项禁止](条文补录301.lean#L14) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L27) · [第 21 条 · 层级履行核对](条文补录4701.lean#L13) · [第 22 条 · 支持职责核对](条文补录2801.lean#L13) · [第 23 条 · 鼓励事项](条文补录1501.lean#L12) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 28 条 · 罚款区间](数值规则.lean#L11) · [第 29 条 · 罚款区间](条文补录001.lean#L14) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 31 条 · 法律法规转致](条文补录1001.lean#L26) · [第 32 条 · 施行日](条文补录001.lean#L27) |
| [三门峡市传统村落保护条例](原文/三门峡市传统村落保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 地域和事项](条文补录301.lean#L34) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 4 条 · 加强工作](条文补录1701.lean#L25) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 6 条 · 分项义务](条文补录301.lean#L53) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 9 条 · 阶段义务](条文补录501.lean#L28) · [第 10 条 · 期限余量](数值规则.lean#L24) · [第 11 条 · 规划方案核对](条文补录1401.lean#L13) · [第 12 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 13 条 · 会同办理](条文补录1201.lean#L13) · [第 14 条 · 普遍禁止](条文补录701.lean#L14) · [第 15 条 · 同案履行及禁止核对](条文补录6001.lean#L10) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 17 条 · 禁止行为](条文补录001.lean#L40) · [第 18 条 · 义务限定核对·依据或标准](条文补录10001.lean#L12) · [第 19 条 · 明示途径核对](条文补录2701.lean#L12) · [第 20 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 21 条 · 鼓励与支持事项](条文补录1501.lean#L26) · [第 22 条 · 会同办理](条文补录1201.lean#L26) · [第 23 条 · 责令事项核对](条文补录2601.lean#L12) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 25 条 · 法律法规转致](条文补录1001.lean#L52) · [第 26 条 · 施行日](条文补录001.lean#L60) |
| [三门峡市大气污染防治条例](原文/三门峡市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 4 条 · 义务](行为规范001.lean#L57) · [第 5 条 · 指定主体实际经办的核对](条文补录14203.lean#L10) · [第 6 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 7 条 · 公示公开要求](条文补录2401.lean#L11) · [第 8 条 · 阶段义务](条文补录501.lean#L54) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 10 条 · 义务](行为规范001.lean#L61) · [第 11 条 · 条件禁止](条文补录401.lean#L54) · [第 12 条 · 同案履行及禁止核对](条文补录6001.lean#L25) · [第 13 条 · 指定主体实际经办的核对](条文补录14203.lean#L27) · [第 14 条 · 制定编制主体](条文补录2201.lean#L25) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 16 条 · 义务](行为规范001.lean#L65) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 18 条 · 标准规范核对](条文补录1401.lean#L26) · [第 19 条 · 层级履行核对](条文补录4701.lean#L43) · [第 20 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L30) · [第 22 条 · 并列行为核对](条文补录2301.lean#L26) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 24 条 · 主体许可行为](条文补录901.lean#L12) · [第 25 条 · 会同办理](条文补录1201.lean#L52) · [第 26 条 · 禁止](行为规范001.lean#L69) · [第 27 条 · 义务](行为规范001.lean#L73) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 29 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 30 条 · 义务](行为规范001.lean#L77) · [第 31 条 · 并列行为核对](条文补录2301.lean#L40) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L66) · [第 33 条 · 同案履行及禁止核对](条文补录6001.lean#L40) · [第 34 条 · 并列五项任务](条文补录1101.lean#L26) · [第 35 条 · 层级履行核对](条文补录4701.lean#L58) · [第 36 条 · 并列四项任务](条文补录1101.lean#L39) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 38 条 · 并列主体禁令核对](条文补录5401.lean#L11) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 40 条 · 适用语境与履行义务](条文补录14204.lean#L11) · [第 41 条 · 并列两项任务](条文补录1101.lean#L52) · [第 42 条 · 制定文件](条文补录1601.lean#L64) · [第 43 条 · 机构身份与应办事项记录](条文补录14801.lean#L10) · [第 44 条 · 法律法规转致](条文补录1001.lean#L117) · [第 46 条 · 罚款区间](数值规则.lean#L53) · [第 47 条 · 罚款区间](条文补录001.lean#L187) · [第 48 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 50 条 · 施行日](条文补录14201.lean#L28) |
| [三门峡市居家社区养老服务促进条例](原文/三门峡市居家社区养老服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L57) · [第 4 条 · 加强工作](条文补录1701.lean#L51) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 7 条 · 鼓励事项](条文补录1501.lean#L82) · [第 8 条 · 层级履行核对](条文补录4701.lean#L73) · [第 9 条 · 条件义务](条文补录401.lean#L67) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 11 条 · 并列两项任务](条文补录1101.lean#L65) · [第 12 条 · 政策表述与资格](条文补录1901.lean#L125) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 14 条 · 并列行为核对](条文补录2301.lean#L54) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 18 条 · 支持事项](条文补录1501.lean#L96) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L77) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 22 条 · 鼓励与支持事项](条文补录1501.lean#L110) · [第 23 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 24 条 · 并列两项任务](条文补录1101.lean#L78) · [第 25 条 · 制定文件](条文补录1601.lean#L90) · [第 26 条 · 比例下限](条文补录101.lean#L13) · [第 27 条 · 分句条件义务](条文补录601.lean#L79) · [第 28 条 · 纳入或列入事项](条文补录1601.lean#L103) · [第 29 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L139) · [第 31 条 · 并列三项任务](条文补录1101.lean#L91) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L116) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L129) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 37 条 · 法律法规转致](条文补录1001.lean#L169) · [第 39 条 · 施行日](条文补录001.lean#L200) |
| [三门峡市山体保护条例](原文/三门峡市山体保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L72) · [第 3 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 4 条 · 并列原则核对](条文补录1401.lean#L39) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L142) · [第 6 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L27) · [第 7 条 · 并列行动分别核对](条文补录6001.lean#L55) · [第 8 条 · 开展活动](条文补录1701.lean#L64) · [第 9 条 · 并列义务](条文补录401.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 明确事项核对](条文补录3001.lean#L12) · [第 12 条 · 禁止](行为规范001.lean#L88) · [第 13 条 · 义务](行为规范001.lean#L92) · [第 14 条 · 择一事由和适用性核对](条文补录7901.lean#L12) · [第 15 条 · 会同办理](条文补录1201.lean#L65) · [第 16 条 · 义务](行为规范001.lean#L96) · [第 17 条 · 普遍禁止](条文补录701.lean#L53) · [第 18 条 · 条件义务](条文补录401.lean#L93) · [第 19 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L100) · [第 21 条 · 并列原则核对](条文补录1401.lean#L52) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 23 条 · 行动与明示依据核对](条文补录2501.lean#L26) · [第 24 条 · 层级职责核对](条文补录4701.lean#L88) · [第 25 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L155) · [第 27 条 · 层级履行核对](条文补录4701.lean#L103) · [第 28 条 · 加强工作](条文补录1701.lean#L77) · [第 29 条 · 建立或设立事项](条文补录1601.lean#L168) · [第 30 条 · 责任转致核对](条文补录3301.lean#L12) · [第 31 条 · 罚款区间](数值规则.lean#L66) · [第 32 条 · 罚款区间](条文补录001.lean#L213) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 34 条 · 授权范围和办理记录](条文补录10901.lean#L12) · [第 35 条 · 施行日](条文补录001.lean#L226) |
| [三门峡市电梯安全管理条例](原文/三门峡市电梯安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 原则适用核对](条文补录3801.lean#L12) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 义务](行为规范001.lean#L126) · [第 7 条 · 义务](行为规范001.lean#L130) · [第 8 条 · 主体许可行为](条文补录901.lean#L25) · [第 9 条 · 义务](行为规范001.lean#L134) · [第 10 条 · 日数余量](条文补录001.lean#L269) · [第 11 条 · 清单义务适用](条文补录2001.lean#L27) · [第 13 条 · 数量下限](条文补录101.lean#L28) · [第 14 条 · 分项禁止](条文补录301.lean#L95) · [第 15 条 · 期限余量](数值规则.lean#L92) · [第 16 条 · 数量下限](条文补录101.lean#L48) · [第 17 条 · 分项义务](条文补录301.lean#L118) · [第 18 条 · 列举情形之一](条文补录301.lean#L137) · [第 19 条 · 并列原则核对](条文补录1401.lean#L65) · [第 20 条 · 许可条件与依据](条文补录2101.lean#L38) · [第 21 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 22 条 · 并列三项任务](条文补录1101.lean#L104) · [第 23 条 · 义务](行为规范001.lean#L138) · [第 24 条 · 罚款区间](条文补录001.lean#L285) · [第 25 条 · 罚款区间](条文补录001.lean#L298) · [第 26 条 · 罚款区间](条文补录001.lean#L311) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 28 条 · 责任转致核对](条文补录3301.lean#L26) · [第 29 条 · 施行日](条文补录001.lean#L324) |
| [三门峡市红色资源保护利用条例](原文/三门峡市红色资源保护利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f) | 32 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L11) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 7 条 · 直接负责事项](条文补录801.lean#L71) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L48) · [第 9 条 · 并列两项任务](条文补录1101.lean#L117) · [第 10 条 · 登记备案要求](条文补录2401.lean#L24) · [第 11 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 12 条 · 数量下限](条文补录101.lean#L63) · [第 13 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 15 条 · 阶段义务](条文补录501.lean#L80) · [第 16 条 · 并列原则核对](条文补录1401.lean#L91) · [第 17 条 · 分项义务](条文补录301.lean#L181) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L220) · [第 19 条 · 鼓励事项](条文补录1501.lean#L152) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 21 条 · 并列三项任务](条文补录1101.lean#L130) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 23 条 · 鼓励事项](条文补录1501.lean#L166) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L233) · [第 25 条 · 鼓励事项](条文补录1501.lean#L180) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L195) · [第 27 条 · 层级履行核对](条文补录4701.lean#L118) · [第 28 条 · 义务](行为规范001.lean#L176) · [第 29 条 · 法律法规转致](条文补录1001.lean#L247) · [第 30 条 · 罚款区间](数值规则.lean#L118) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 32 条 · 施行日](条文补录001.lean#L431) |
| [河南小秦岭国家级自然保护区条例](原文/河南小秦岭国家级自然保护区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c) | 30 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 4 条 · 并列原则核对](条文补录1401.lean#L104) · [第 5 条 · 义务](行为规范001.lean#L183) · [第 6 条 · 并列四项任务](条文补录1101.lean#L143) · [第 7 条 · 义务](行为规范001.lean#L187) · [第 9 条 · 义务](行为规范001.lean#L191) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 12 条 · 普遍禁止](条文补录701.lean#L105) · [第 13 条 · 事前手续条件分支](条文补录3501.lean#L27) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 15 条 · 义务分支的明文例外](条文补录11501.lean#L12) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 17 条 · 规定要求核对](条文补录1401.lean#L117) · [第 18 条 · 条件义务](条文补录401.lean#L106) · [第 19 条 · 禁止](行为规范001.lean#L195) · [第 20 条 · 立即办理](条文补录1201.lean#L91) · [第 21 条 · 义务](行为规范001.lean#L199) · [第 22 条 · 罚款区间](数值规则.lean#L131) · [第 23 条 · 罚款区间](条文补录001.lean#L444) · [第 24 条 · 任一情形](条文补录001.lean#L457) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 26 条 · 罚款区间](条文补录001.lean#L473) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L11) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 29 条 · 法律法规转致](条文补录1001.lean#L299) |

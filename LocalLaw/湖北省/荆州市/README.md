# 荆州市地方性法规

[返回湖北省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **11 件**。其中 11 件合计 **451 条**，0 件条数待核。已开始 11 件，含 412 条规则和 11 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [荆州市中心城区机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614)

2021年10月27日荆州市人大常委会通过，2021年11月26日湖北省人大常委会批准，2022年1月1日公布，2022年3月1日施行。

> 第二十五条　有下列情形之一的，应当免收机动车停车服务费：
> （一）停车时间不足三十分钟的车辆；
> （二）执行任务的军车、警车、消防车、救护车、救灾抢险车、邮递车、环卫车、市政设施维护维修车、殡葬车、救助管理车等；
> （三）在市人民政府批准的免费时段和场所停放的车辆；
> （四）根据有关法律、法规规定，应当免收停车服务费的车辆。

[第 25 条 · 全条 · 查看 Lean 形式化](荆州市中心城区机动车停车条例.lean#L9)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
namespace LocalLaw.«湖北省».«荆州市».«机动车停车»

/- 假定停车位于中心城区且属于本条例适用范围。时长按秒比较，
   避免将不足三十分钟与恰满三十分钟混同。其余免收事由由事实输入给出。 -/
def mustWaiveFee (durationSeconds : Nat) (qualifyingVehicleOnDuty
    governmentApprovedFreeTimeAndPlace otherwiseExemptByLaw : Bool) : Bool :=
  decide (durationSeconds < 30 * 60) || qualifyingVehicleOnDuty ||
    governmentApprovedFreeTimeAndPlace || otherwiseExemptByLaw

theorem exemptionWithoutOtherGrounds (durationSeconds : Nat) :
    mustWaiveFee durationSeconds false false false = true ↔
      durationSeconds < 30 * 60 := by
  simp [mustWaiveFee]

example : mustWaiveFee 1799 false false false = true := by decide
example : mustWaiveFee 1800 false false false = false := by decide
example : mustWaiveFee 1800 true false false = true := by decide
```

</details>

### [荆州市养犬管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第九条　任何单位和个人有权对违法违规养犬行为进行劝阻，可以通过12345政务服务便民热线或者直接向有关部门投诉、举报。相关部门接到投诉、举报后应当及时处理，并对投诉人、举报人的相关信息予以保密。

[第 9 条 · 相关部门接到投诉、举报后的义务 · 查看 Lean 形式化](荆州市养犬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 相关部门接到投诉、举报后的义务。投诉与举报任一被接收即触发及时处理和信息保密义务。 -/
def handlingAndConfidentialityRequired (complaint report : Bool) : Bool :=
  complaint || report

theorem reportTriggersDuties (complaint : Bool) :
    handlingAndConfidentialityRequired complaint true = true := by
  cases complaint <;> decide

example : handlingAndConfidentialityRequired true false = true := by decide
example : handlingAndConfidentialityRequired false false = false := by decide
```

</details>

> 第三十二条　养犬人因违反本条例规定受到两次以上行政处罚或者未采取安全措施造成饲养犬只伤害他人的，对违法行为人五年内不予办理养犬登记。

[第 32 条 · 五年内不予办理养犬登记的事由 · 查看 Lean 形式化](荆州市养犬管理条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 五年内不予办理养犬登记的事由。计算因违反条例而受罚的次数，并考虑未采取安全措施致犬伤人的独立事由。 -/
def fiveYearRegistrationBar (penalties : Nat) (omittedPrecautions injuryResulted : Bool) : Bool :=
  decide (2 ≤ penalties) || (omittedPrecautions && injuryResulted)

theorem twoPenaltiesTriggerBar (omittedPrecautions injuryResulted : Bool) :
    fiveYearRegistrationBar 2 omittedPrecautions injuryResulted = true := rfl

example : fiveYearRegistrationBar 1 true true = true := by decide
example : fiveYearRegistrationBar 1 true false = false := by decide
```

</details>

### [荆州市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540)

索引公布日 2026-08-15，施行日 2026-08-15。

> 第八条　公民应当维护公共环境卫生、爱护公共设施：
> （一）不随地吐痰，不随地大小便，不乱扔果皮纸屑等废弃物，不乱发小广告；
> （二）不在树木、地面、建筑物、构筑物等公共设施和文物古迹上刻画、涂写、张贴；
> （三）开展广场舞等户外活动应当合理使用场地、器材和音响设施，不噪声扰民；
> （四）不攀折花木，不占用、不毁坏公共绿地；
> （五）不高空抛物。

[第 8 条 · 第三项户外活动规范 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项户外活动规范。户外活动应合理使用场地、器材、音响设施，且不得噪声扰民。 -/
def outdoorActivityCompliant (venue equipment audio disturbingNoise : Bool) : Bool :=
  venue && equipment && audio && !disturbingNoise

theorem disturbingNoiseFails :
    outdoorActivityCompliant true true true true = false := rfl

example : outdoorActivityCompliant true true true false = true := by decide
example : outdoorActivityCompliant true false true false = false := by decide
```

</details>

> 第三十九条　违反本条例规定，应当受到罚款行政处罚的，行为人可以向相关执法部门申请参加社会服务，经执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除处罚。

[第 39 条 · 社会服务后的裁量条件 · 查看 Lean 形式化](荆州市文明行为促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 社会服务后的裁量条件。对依法应受罚款的行为，经申请、执法部门同意并完成相应社会服务时，可以依法从轻、减轻或者免除处罚。 -/
def socialServiceReliefAvailable (fineApplicable applied approved completed : Bool) : Bool :=
  fineApplicable && applied && approved && completed

theorem approvalNeededForRelief (completed : Bool) :
    socialServiceReliefAvailable true true false completed = false := rfl

example : socialServiceReliefAvailable true true true true = true := by decide
example : socialServiceReliefAvailable true true true false = false := by decide
```

</details>

### [荆州市湘鄂西苏区革命遗存保护条例](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048)

索引公布日 2021-01-01，施行日 2021-04-01。

> 第十四条　保护名录内尚未被公布为文物的革命遗存，市、县两级人民政府可以根据其历史价值和保护现状，认定或者申报相应级别的文物保护单位。

[第 14 条 · 认定或申报文物保护单位的对象 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 认定或申报文物保护单位的对象。保护名录内尚未公布为文物的革命遗存符合本条的对象条件。 -/
def eligibleSiteForRecognition (listed publishedAsRelic : Bool) : Bool :=
  listed && !publishedAsRelic

theorem publishedSiteOutsideScope (listed : Bool) :
    eligibleSiteForRecognition listed true = false := by cases listed <;> decide

example : eligibleSiteForRecognition true false = true := by decide
example : eligibleSiteForRecognition false false = false := by decide
```

</details>

> 第十九条　革命遗存应当按照权属类型确定保护管理责任人：
> （一）革命遗存属于国有的，使用权人为保护管理责任人；
> （二）革命遗存为非国有的，产权所有人为保护管理责任人；
> （三）革命遗存产权不明，且暂无使用权人的，由所在地县级文化和旅游部门指定保护管理责任人。

[第 19 条 · 第三项指定保护管理责任人 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三项指定保护管理责任人。产权不明且暂无使用权人时，由所在地县级文化和旅游部门指定保护管理责任人。 -/
def countyDesignationRequired (ownershipUnclear existingUser : Bool) : Bool :=
  ownershipUnclear && !existingUser

theorem existingUserBarsDesignation (ownershipUnclear : Bool) :
    countyDesignationRequired ownershipUnclear true = false := by
  cases ownershipUnclear <;> decide

example : countyDesignationRequired true false = true := by decide
example : countyDesignationRequired false false = false := by decide
```

</details>

> 第二十三条　未被公布为文物和烈士纪念设施的革命遗存的修缮、保养，应当在所在地县级文化和旅游部门的指导下进行，尊重历史，注重保持原貌。

[第 23 条 · 受县级文化和旅游部门指导的修缮保养 · 查看 Lean 形式化](荆州市湘鄂西苏区革命遗存保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 受县级文化和旅游部门指导的修缮保养。革命遗存未公布为文物或烈士纪念设施时，其修缮保养应在所在地县级文化和旅游部门指导下进行。 -/
def countyGuidanceRequired (maintenance publishedRelic publishedMemorial : Bool) : Bool :=
  maintenance && !publishedRelic && !publishedMemorial

theorem publishedMemorialOutsideScope :
    countyGuidanceRequired true false true = false := rfl

example : countyGuidanceRequired true false false = true := by decide
example : countyGuidanceRequired false false false = false := by decide
```

</details>

### [荆州市电动自行车管理条例](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216)

索引公布日 2022-12-20，施行日 2023-03-01。

> 第十四条　电动自行车实行登记管理制度，未经公安机关交通管理部门登记上牌，不得上道路行驶。

[第 14 条 · 未经登记上牌的道路行驶限制 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 未经登记上牌的道路行驶限制。登记或上牌欠缺时，电动自行车不得上道路行驶。 -/
def roadUseBarredByRegistration (registered plated : Bool) : Bool :=
  !(registered && plated)

theorem registrationAloneInsufficient :
    roadUseBarredByRegistration true false = true := rfl

example : roadUseBarredByRegistration false false = true := by decide
example : roadUseBarredByRegistration true true = false := by decide
```

</details>

> 第十八条　已登记的电动自行车发生登记内容变更、所有权转移或者因遗失、灭失等原因不再上道路行驶的，应当及时向公安机关交通管理部门申请办理变更登记、转移登记或者注销登记。

[第 18 条 · 已登记车辆的三类手续 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已登记车辆的三类手续。登记内容变更、所有权转移、因遗失或灭失等不再上道路分别触发对应手续。 -/
def registrationTriggers (registered detailsChanged ownershipTransferred noLongerOnRoad : Bool) :
    Bool × Bool × Bool :=
  (registered && detailsChanged, registered && ownershipTransferred, registered && noLongerOnRoad)

theorem changesAndTransferTriggers (noLongerOnRoad : Bool) :
    registrationTriggers true true true noLongerOnRoad = (true, true, noLongerOnRoad) := rfl

example : registrationTriggers true false false true = (false, false, true) := by decide
example : registrationTriggers false true true true = (false, false, false) := by decide
```

</details>

> 第三十一条　违反本条例第二十二条第二项、第五项、第六项、第七项规定，未佩戴安全头盔、逆向行驶、遇红灯时未在规定区域依次等候或者在未设置非机动车道的道路上行驶最高时速超过二十五公里的，由公安机关交通管理部门责令改正，处警告或者二十元罚款。
> 违反本条例第二十二条第四项规定，驾驶电动自行车不按照交通信号灯通行的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。

[第 31 条 · 第一款时速情形 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款时速情形。在未设置非机动车道的道路上驾驶电动自行车，最高时速须超过二十五公里才触发该款时速事由。 -/
def speedGroundForCorrectionAndWarningOrFine (hasNonMotorLane : Bool) (topSpeed : Nat) : Bool :=
  !hasNonMotorLane && decide (25 < topSpeed)

theorem thresholdSpeedDoesNotTrigger :
    speedGroundForCorrectionAndWarningOrFine false 25 = false := rfl

example : speedGroundForCorrectionAndWarningOrFine false 26 = true := by decide
example : speedGroundForCorrectionAndWarningOrFine true 26 = false := by decide
```

</details>

> 第三十四条　电动自行车驾驶人违反本条例关于道路通行的规定，自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法减轻或者免除罚款处罚。

[第 34 条 · 道路通行罚款减免的裁量条件 · 查看 Lean 形式化](荆州市电动自行车管理条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 道路通行罚款减免的裁量条件。违反本条例道路通行规定且自愿接受交通安全学习教育、协助维护交通秩序或参加其他社会服务时，可以依法减免罚款。 -/
def discretionaryFineRelief (roadViolation voluntary education trafficHelp otherService : Bool) : Bool :=
  roadViolation && voluntary && (education || trafficHelp || otherService)

theorem otherServiceQualifies (education trafficHelp : Bool) :
    discretionaryFineRelief true true education trafficHelp true = true := by
  cases education <;> cases trafficHelp <;> decide

example : discretionaryFineRelief true true false true false = true := by decide
example : discretionaryFineRelief true false false true false = false := by decide
```

</details>

> 第三十六条　本条例自2023年3月1日起施行。

[第 36 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断所列起始日是否已到。不推断此后是否修订、废止或适用于个案。 -/
def started (day : Nat) : Prop := reached 20230301 day

theorem boundary : ¬ started 20230228 ∧ started 20230301 := by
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
| [荆州市中心城区机动车停车条例](原文/荆州市中心城区机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66c77b286614) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 4 条 · 并列原则核对](条文补录1401.lean#L26) · [第 5 条 · 义务](行为规范001.lean#L35) · [第 6 条 · 职责分工事项](条文补录801.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L39) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 9 条 · 明确事项核对](条文补录3001.lean#L12) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 11 条 · 义务](行为规范001.lean#L43) · [第 12 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 13 条 · 支持职责核对](条文补录2801.lean#L13) · [第 14 条 · 条件义务](条文补录401.lean#L15) · [第 15 条 · 条件履责分支核对](条文补录3701.lean#L12) · [第 16 条 · 可选组织及规划](条文补录3101.lean#L12) · [第 17 条 · 条件下的两项禁止](条文补录601.lean#L40) · [第 18 条 · 明示主体的整句选择办理](条文补录14901.lean#L11) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 20 条 · 条件下的义务与禁止](条文补录601.lean#L53) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 免费办理](条文补录1201.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L47) · [第 24 条 · 分句条件义务](条文补录601.lean#L66) · [25](荆州市中心城区机动车停车条例.lean#L9) · [第 26 条 · 分项义务](条文补录301.lean#L14) · [第 27 条 · 条件许可行为](条文补录901.lean#L25) · [第 28 条 · 条件义务](条文补录401.lean#L28) · [第 29 条 · 分项义务](条文补录301.lean#L34) · [第 30 条 · 分句条件义务](条文补录601.lean#L79) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 32 条 · 法律法规转致](条文补录1001.lean#L39) · [第 33 条 · 罚款区间](条文补录001.lean#L47) · [第 34 条 · 罚款区间](条文补录001.lean#L60) · [第 35 条 · 罚款区间](条文补录001.lean#L73) · [第 36 条 · 罚款区间](条文补录001.lean#L86) · [第 38 条 · 罚款区间](条文补录001.lean#L102) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 41 条 · 施行日](条文补录001.lean#L119) |
| [荆州市养犬管理条例](原文/荆州市养犬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 地域边界与适用事项比对](条文补录12901.lean#L26) · [第 3 条 · 定义的列明主体择一核对](条文补录7301.lean#L11) · [第 4 条 · 明列事项的承办核对](条文补录10601.lean#L12) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L40) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 7 条 · 协助职责核对](条文补录2801.lean#L91) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [9](荆州市养犬管理条例.lean#L11) · [第 10 条 · 日数余量](条文补录001.lean#L186) · [第 11 条 · 日数余量](条文补录001.lean#L199) · [第 12 条 · 日数余量](条文补录001.lean#L214) · [第 13 条 · 制度运行与推行核对](条文补录14801.lean#L11) · [第 14 条 · 期限余量](数值规则.lean#L37) · [第 15 条 · 清单义务适用](条文补录2001.lean#L13) · [第 16 条 · 工作日数余量](条文补录001.lean#L232) · [第 17 条 · 适用语境与履行义务](条文补录14402.lean#L11) · [第 18 条 · 义务](行为规范001.lean#L73) · [第 19 条 · 分项义务](条文补录301.lean#L54) · [第 20 条 · 分项义务](条文补录301.lean#L74) · [第 22 条 · 立即办理](条文补录1201.lean#L52) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L11) · [第 24 条 · 日数余量](条文补录001.lean#L247) · [第 25 条 · 条件履责分支核对](条文补录3701.lean#L26) · [第 28 条 · 法律法规转致](条文补录1001.lean#L65) · [第 29 条 · 罚款区间](条文补录001.lean#L261) · [第 30 条 · 罚款区间](条文补录001.lean#L282) · [第 31 条 · 罚款区间](条文补录001.lean#L295) · [32](荆州市养犬管理条例.lean#L26) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 34 条 · 明示前提的承办核对](条文补录10601.lean#L29) · [第 35 条 · 施行日](条文补录14401.lean#L14) |
| [荆州市文明行为促进条例](原文/荆州市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540) | 42 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 地域和事项](条文补录301.lean#L139) · [第 3 条 · 分项义务](条文补录301.lean#L155) · [第 4 条 · 结合特定情况办理](条文补录1801.lean#L25) · [第 5 条 · 义务](行为规范001.lean#L115) · [第 6 条 · 列举前两项分别核对](条文补录6101.lean#L28) · [第 7 条 · 列举前两项分别核对](条文补录6101.lean#L45) · [8](荆州市文明行为促进条例.lean#L11) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 10 条 · 义务](行为规范001.lean#L119) · [第 11 条 · 义务](行为规范001.lean#L123) · [第 12 条 · 鼓励事项](条文补录1501.lean#L26) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 20 条 · 义务](行为规范001.lean#L127) · [第 21 条 · 义务](行为规范001.lean#L131) · [第 22 条 · 义务](行为规范001.lean#L135) · [第 23 条 · 义务](行为规范001.lean#L139) · [第 24 条 · 义务](行为规范001.lean#L143) · [第 25 条 · 组织活动](条文补录1701.lean#L25) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L25) · [第 27 条 · 制定文件](条文补录1601.lean#L38) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L104) · [第 29 条 · 义务](行为规范001.lean#L147) · [第 30 条 · 义务](行为规范001.lean#L151) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 32 条 · 阶段义务](条文补录501.lean#L28) · [第 34 条 · 鼓励事项](条文补录1501.lean#L40) · [第 35 条 · 已有规定转致核对](条文补录3301.lean#L26) · [第 36 条 · 罚款上限](条文补录101.lean#L80) · [第 37 条 · 任一情形](条文补录001.lean#L338) · [第 38 条 · 任一情形](条文补录001.lean#L356) · [39](荆州市文明行为促进条例.lean#L30) · [第 40 条 · 条件义务](条文补录401.lean#L80) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 42 条 · 施行日](条文补录14401.lean#L28) |
| [荆州市湘鄂西苏区革命遗存保护条例](原文/荆州市湘鄂西苏区革命遗存保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048) | 36 | [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 按引导语核对前两项的归属](条文补录16301.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L52) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 6 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 7 条 · 义务](行为规范001.lean#L189) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 10 条 · 义务](行为规范001.lean#L193) · [第 11 条 · 并列两项任务](条文补录1101.lean#L130) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 13 条 · 期限余量](数值规则.lean#L76) · [14](荆州市湘鄂西苏区革命遗存保护条例.lean#L11) · [第 15 条 · 条件义务](条文补录401.lean#L119) · [第 16 条 · 并列分句核对义务与禁止](条文补录16501.lean#L12) · [第 17 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 18 条 · 禁止行为](条文补录001.lean#L400) · [19](荆州市湘鄂西苏区革命遗存保护条例.lean#L25) · [第 20 条 · 义务](行为规范001.lean#L197) · [第 21 条 · 分项义务](条文补录301.lean#L177) · [第 22 条 · 条件义务](条文补录401.lean#L132) · [23](荆州市湘鄂西苏区革命遗存保护条例.lean#L43) · [第 24 条 · 会同办理](条文补录1201.lean#L91) · [第 25 条 · 义务](行为规范001.lean#L201) · [第 26 条 · 义务](行为规范001.lean#L205) · [第 27 条 · 义务](行为规范001.lean#L209) · [第 28 条 · 当时履责分支核对](条文补录3701.lean#L40) · [第 29 条 · 义务](行为规范001.lean#L213) · [第 30 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 31 条 · 罚款区间](条文补录001.lean#L418) · [第 32 条 · 罚款区间](条文补录001.lean#L431) · [第 33 条 · 罚款区间](条文补录001.lean#L444) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 35 条 · 参照执行与事项核对](条文补录8501.lean#L25) · [第 36 条 · 施行日](条文补录001.lean#L460) |
| [荆州市电动自行车管理条例](原文/荆州市电动自行车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216) | 36 | [第 2 条 · 地域和事项](条文补录301.lean#L196) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 并列原则核对](条文补录1401.lean#L65) · [第 5 条 · 义务](行为规范001.lean#L220) · [第 6 条 · 直接负责事项](条文补录801.lean#L71) · [第 7 条 · 义务](行为规范001.lean#L224) · [第 8 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L90) · [第 10 条 · 标准规范核对](条文补录1401.lean#L78) · [第 11 条 · 社会公开](条文补录1201.lean#L104) · [第 12 条 · 分项禁止](条文补录301.lean#L212) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L52) · [14](荆州市电动自行车管理条例.lean#L11) · [第 15 条 · 日数余量](条文补录001.lean#L473) · [第 16 条 · 分句条件禁止](条文补录601.lean#L144) · [第 17 条 · 阶段义务](条文补录501.lean#L41) · [18](荆州市电动自行车管理条例.lean#L25) · [第 19 条 · 普遍禁止](条文补录701.lean#L66) · [第 20 条 · 鼓励事项](条文补录1501.lean#L54) · [第 21 条 · 义务](行为规范001.lean#L228) · [第 22 条 · 年满周岁](条文补录101.lean#L91) · [第 23 条 · 义务](行为规范001.lean#L232) · [第 24 条 · 义务](行为规范001.lean#L236) · [第 25 条 · 条件义务](条文补录401.lean#L145) · [第 26 条 · 分句条件义务](条文补录601.lean#L157) · [第 27 条 · 已有规定转致核对](条文补录3301.lean#L54) · [第 29 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 30 条 · 罚款区间](条文补录001.lean#L487) · [31](荆州市电动自行车管理条例.lean#L40) · [第 32 条 · 责令事项核对](条文补录2601.lean#L12) · [第 33 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L29) · [34](荆州市电动自行车管理条例.lean#L55) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L143) · [36](施行日期.lean#L1) |
| [荆州古城保护条例](原文/荆州古城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475832b7033d) | 39 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 3 条 · 遵守执行核对](条文补录3801.lean#L12) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L11) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L12) · [第 6 条 · 委员会的设立记录](条文补录12001.lean#L12) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 8 条 · 主体权利行使](条文补录901.lean#L12) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 10 条 · 义务](行为规范001.lean#L12) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L14) · [第 12 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 13 条 · 协调关系核对](条文补录2701.lean#L12) · [第 14 条 · 行动与明示依据核对](条文补录2501.lean#L13) · [第 15 条 · 决定审批主体](条文补录2201.lean#L12) · [第 16 条 · 周期办理](条文补录1201.lean#L13) · [第 17 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 18 条 · 禁止行为](条文补录001.lean#L14) · [第 19 条 · 加强工作](条文补录1701.lean#L12) · [第 20 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 21 条 · 普遍禁止](条文补录701.lean#L14) · [第 22 条 · 义务](行为规范001.lean#L16) · [第 23 条 · 普遍禁止](条文补录701.lean#L27) · [第 24 条 · 义务](行为规范001.lean#L20) · [第 25 条 · 义务与禁止](条文补录601.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L24) · [第 28 条 · 规划方案核对](条文补录1401.lean#L13) · [第 29 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 30 条 · 并列两项任务](条文补录1101.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L28) · [第 32 条 · 鼓励事项](条文补录1501.lean#L12) · [第 33 条 · 并列两项任务](条文补录1101.lean#L26) · [第 34 条 · 基金或专项资金的设立记录](条文补录12001.lean#L27) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 36 条 · 罚款区间](条文补录001.lean#L33) · [第 37 条 · 罚款区间](数值规则.lean#L11) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 施行日](条文补录14201.lean#L14) |
| [荆州市人民代表大会及其常务委员会立法条例](原文/荆州市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 机关边界与适用事项比对](条文补录12901.lean#L11) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 5 条 · 并列原则核对](条文补录1401.lean#L39) · [第 6 条 · 报告报送要求](条文补录2401.lean#L11) · [第 7 条 · 义务](行为规范001.lean#L54) · [第 8 条 · 并列两项任务](条文补录1101.lean#L39) · [第 9 条 · 配合职责核对](条文补录2801.lean#L26) · [第 10 条 · 并列行为核对](条文补录2301.lean#L26) · [第 11 条 · 主体许可行为](条文补录901.lean#L38) · [第 12 条 · 义务](行为规范001.lean#L58) · [第 13 条 · 并列行为核对](条文补录2301.lean#L40) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 15 条 · 义务](行为规范001.lean#L62) · [第 16 条 · 行动时效性核对](条文补录2501.lean#L26) · [第 17 条 · 报告报送要求](条文补录2401.lean#L24) · [第 18 条 · 许可条件与完整事项](条文补录2101.lean#L12) · [第 19 条 · 前一环节结束后的事项时序](条文补录11201.lean#L12) · [第 20 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 21 条 · 派员职责核对](条文补录2801.lean#L39) · [第 22 条 · 会议议程入口核对](条文补录5101.lean#L12) · [第 23 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L26) · [第 25 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 26 条 · 可选委托、授权及邀请](条文补录3101.lean#L40) · [第 27 条 · 过半数](条文补录101.lean#L13) · [第 28 条 · 日数余量](条文补录001.lean#L132) · [第 29 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 30 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 31 条 · 提前量](条文补录101.lean#L26) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 33 条 · 派员职责核对](条文补录2801.lean#L52) · [第 34 条 · 主体许可行为](条文补录901.lean#L51) · [第 35 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L41) · [第 37 条 · 阶段义务](条文补录501.lean#L15) · [第 38 条 · 报告报送要求](条文补录2401.lean#L37) · [第 39 条 · 数量下限](条文补录101.lean#L38) · [第 40 条 · 邀请职责核对](条文补录2801.lean#L65) · [第 41 条 · 表决前撤回程序核对](条文补录3901.lean#L27) · [第 42 条 · 暂缓表决记录](条文补录9901.lean#L12) · [第 43 条 · 议案搁置与暂缓表决期限核对](条文补录4101.lean#L12) · [第 44 条 · 组织职责核对](条文补录2801.lean#L78) · [第 45 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 46 条 · 过半数](条文补录101.lean#L51) · [第 47 条 · 可选决策程序](条文补录3101.lean#L54) · [第 48 条 · 日数余量](条文补录001.lean#L145) · [第 49 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 50 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 51 条 · 决定审批主体](条文补录2201.lean#L25) · [第 52 条 · 日数余量](条文补录001.lean#L158) · [第 53 条 · 并列行为核对](条文补录2301.lean#L54) · [第 54 条 · 议程前撤回权核对](条文补录3901.lean#L42) · [第 56 条 · 数量下限](条文补录101.lean#L65) · [第 57 条 · 应为事项正反记录核对](条文补录9701.lean#L52) · [第 58 条 · 日数余量](条文补录001.lean#L171) · [第 59 条 · 条件义务](条文补录401.lean#L54) · [第 60 条 · 报告报送要求](条文补录2401.lean#L50) · [第 61 条 · 条件义务](条文补录401.lean#L67) · [第 62 条 · 期限余量](数值规则.lean#L24) · [第 63 条 · 可选行为逐份记录核对](条文补录9101.lean#L12) · [第 64 条 · 义务](行为规范001.lean#L66) · [第 65 条 · 及时办理](条文补录1201.lean#L39) · [第 66 条 · 施行日](条文补录14201.lean#L28) |
| [荆州市扬尘污染防治条例](原文/荆州市扬尘污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047593cdc754c) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 地域和事项](条文补录301.lean#L100) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L26) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 5 条 · 分项义务](条文补录301.lean#L116) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L11) · [第 7 条 · 直接负责事项](条文补录801.lean#L26) · [第 8 条 · 建立或设立事项](条文补录1601.lean#L12) · [第 9 条 · 义务](行为规范001.lean#L80) · [第 10 条 · 义务](行为规范001.lean#L84) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 13 条 · 清单义务适用](条文补录2001.lean#L27) · [第 16 条 · 清单义务适用](条文补录2001.lean#L41) · [第 17 条 · 清单义务适用](条文补录2001.lean#L55) · [第 18 条 · 清单义务适用](条文补录2001.lean#L69) · [第 19 条 · 逐项履行和适用性核对](条文补录7901.lean#L12) · [第 20 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 21 条 · 义务](行为规范001.lean#L88) · [第 22 条 · 办理依据核对](条文补录3801.lean#L26) · [第 23 条 · 义务](行为规范001.lean#L92) · [第 24 条 · 义务](行为规范001.lean#L96) · [第 25 条 · 义务](行为规范001.lean#L100) · [第 26 条 · 义务](行为规范001.lean#L104) · [第 27 条 · 义务](行为规范001.lean#L108) · [第 28 条 · 已有规定转致核对](条文补录3301.lean#L12) · [第 29 条 · 罚款区间](条文补录001.lean#L308) · [第 30 条 · 罚款区间](条文补录001.lean#L325) · [第 31 条 · 罚款区间](数值规则.lean#L50) · [第 32 条 · 履职行为处分核对](条文补录3401.lean#L12) · [第 33 条 · 施行日](条文补录14201.lean#L45) |
| [荆州市沮漳河流域保护条例](原文/荆州市沮漳河流域保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 原则适用核对](条文补录3801.lean#L40) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 6 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 7 条 · 义务](行为规范001.lean#L158) · [第 8 条 · 义务](行为规范001.lean#L162) · [第 9 条 · 衔接关系核对](条文补录2701.lean#L25) · [第 10 条 · 条件禁止](条文补录401.lean#L93) · [第 11 条 · 义务](行为规范001.lean#L166) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 13 条 · 行动优先性核对](条文补录2501.lean#L39) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 15 条 · 会同办理义务核对](条文补录4401.lean#L28) · [第 16 条 · 并列五项任务](条文补录1101.lean#L52) · [第 17 条 · 并列四项任务](条文补录1101.lean#L65) · [第 18 条 · 义务](行为规范001.lean#L170) · [第 19 条 · 并列义务](条文补录401.lean#L106) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L13) · [第 21 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 22 条 · 会同办理](条文补录1201.lean#L65) · [第 23 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 24 条 · 并列三项任务](条文补录1101.lean#L78) · [第 25 条 · 层级履行核对](条文补录4701.lean#L13) · [第 27 条 · 加强工作](条文补录1701.lean#L38) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 29 条 · 建立与健全事项](条文补录1601.lean#L77) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 31 条 · 加强工作](条文补录1701.lean#L51) · [第 32 条 · 条件下的义务与禁止](条文补录601.lean#L118) · [第 33 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 34 条 · 加强工作](条文补录1701.lean#L64) · [第 35 条 · 并列两项任务](条文补录1101.lean#L91) · [第 37 条 · 并列两项任务](条文补录1101.lean#L104) · [第 38 条 · 并列两项任务](条文补录1101.lean#L117) · [第 39 条 · 行使条件与完整事项](条文补录2101.lean#L51) · [第 41 条 · 周期办理](条文补录1201.lean#L78) · [第 42 条 · 义务](行为规范001.lean#L174) · [第 43 条 · 义务](行为规范001.lean#L178) · [第 44 条 · 分句条件义务](条文补录601.lean#L131) · [第 45 条 · 义务](行为规范001.lean#L182) · [第 46 条 · 可选行为及其限定核对](条文补录7601.lean#L60) · [第 47 条 · 与字限定与同案行为核对](条文补录8101.lean#L11) · [第 48 条 · 法律法规转致](条文补录1001.lean#L104) · [第 49 条 · 罚款区间](条文补录001.lean#L374) · [第 50 条 · 罚款区间](数值规则.lean#L63) · [第 51 条 · 罚款区间](条文补录001.lean#L387) · [第 52 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 53 条 · 施行日](条文补录14201.lean#L59) |
| [荆州市长湖保护条例](原文/荆州市长湖保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04759ad6b7557) | 46 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L42) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 4 条 · 义务](行为规范001.lean#L243) · [第 5 条 · 分项义务](条文补录301.lean#L234) · [第 7 条 · 义务](行为规范001.lean#L247) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 依指定依据办理](条文补录1201.lean#L117) · [第 11 条 · 义务](行为规范001.lean#L251) · [第 12 条 · 数量下限](条文补录101.lean#L113) · [第 13 条 · 义务](行为规范001.lean#L255) · [第 14 条 · 条件义务](条文补录401.lean#L158) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L91) · [第 18 条 · 规划方案核对](条文补录1401.lean#L91) · [第 20 条 · 实施事项](条文补录1701.lean#L77) · [第 21 条 · 义务](行为规范001.lean#L259) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 23 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 24 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [第 25 条 · 义务](行为规范001.lean#L263) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 27 条 · 标准规范核对](条文补录1401.lean#L104) · [第 28 条 · 义务](行为规范001.lean#L267) · [第 29 条 · 禁止行为](条文补录001.lean#L500) · [第 30 条 · 阶段义务](条文补录501.lean#L54) · [第 31 条 · 明示途径核对](条文补录2701.lean#L51) · [第 32 条 · 并列三项任务](条文补录1101.lean#L143) · [第 34 条 · 周期办理](条文补录1201.lean#L130) · [第 35 条 · 适用语境与禁止行为](条文补录13801.lean#L45) · [第 36 条 · 义务](行为规范001.lean#L271) · [第 37 条 · 当时履责分支核对](条文补录3701.lean#L54) · [第 38 条 · 义务](行为规范001.lean#L275) · [第 39 条 · 义务](行为规范001.lean#L279) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 41 条 · 已有规定转致核对](条文补录3301.lean#L68) · [第 43 条 · 罚款区间](数值规则.lean#L91) · [第 44 条 · 罚款区间](条文补录001.lean#L519) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 46 条 · 施行日](条文补录14201.lean#L73) |
| [荆州市餐饮服务业油烟污染防治条例](原文/荆州市餐饮服务业油烟污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047585b0b0346) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 地域和事项](条文补录301.lean#L255) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L79) · [第 4 条 · 直接负责事项](条文补录801.lean#L86) · [第 5 条 · 规定要求核对](条文补录1401.lean#L117) · [第 6 条 · 义务](行为规范001.lean#L286) · [第 7 条 · 按项核对明列禁止](条文补录9301.lean#L29) · [第 9 条 · 义务](行为规范001.lean#L290) · [第 10 条 · 义务](行为规范001.lean#L294) · [第 11 条 · 当时履责分支核对](条文补录3701.lean#L68) · [第 12 条 · 义务](行为规范001.lean#L298) · [第 13 条 · 义务](行为规范001.lean#L302) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 15 条 · 义务](行为规范001.lean#L306) · [第 16 条 · 层级履行核对](条文补录4701.lean#L28) · [第 17 条 · 条件下的两项义务](条文补录601.lean#L170) · [第 18 条 · 已有规定转致核对](条文补录3301.lean#L82) · [第 19 条 · 罚款区间](条文补录001.lean#L534) · [第 20 条 · 罚款区间](数值规则.lean#L106) · [第 21 条 · 罚款区间](条文补录001.lean#L547) · [第 22 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 23 条 · 明示前提的承办核对](条文补录10601.lean#L46) · [第 24 条 · 施行日](条文补录14201.lean#L87) |

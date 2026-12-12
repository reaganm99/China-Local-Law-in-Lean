# 铁岭市地方性法规

[返回辽宁省](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **12 件**。其中 11 件合计 **431 条**，1 件条数待核。已开始 11 件，含 157 条规则和 5 条施行日。

## 原文与 Lean 形式化

本地区另有[数值规则原文与 Lean 代码](数值规则.lean)。点击下方法规目录中的条号可跳到对应模型。

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [铁岭市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4)

索引公布日 2026-08-12，施行日 2026-08-12。

> 第五条　市、县（市、区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，所需经费列入同级财政预算。
> 市、县（市、区）人民政府相关主管部门应当按照各自职责加强协作，共同做好文明行为促进工作。
> 乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实。
> 居（村）民委员会应当加强文明行为的宣传、教育和引导，协助做好文明行为促进相关工作。

[第 5 条 · 文明行为促进工作的计划和预算 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 文明行为促进工作的计划和预算。市、县（市、区）人民政府应将相关工作同时纳入国民经济和社会发展规划、年度计划，并将所需经费列入同级财政预算。 -/
def governmentPlanningCompliant (developmentPlan annualPlan sameLevelBudget : Bool) : Bool :=
  developmentPlan && annualPlan && sameLevelBudget

theorem planningWithoutBudgetFails :
    governmentPlanningCompliant true true false = false := by decide

example : governmentPlanningCompliant true true true = true := by decide
example : governmentPlanningCompliant true false true = false := by decide
```

</details>

> 第十九条　在维护校园秩序方面，自觉遵守下列文明行为规范：
> （一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；
> （二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；
> （三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为；
> （四）其他维护校园秩序的文明行为规范。

[第 19 条 · 教育工作者维护校园秩序的要求 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 教育工作者维护校园秩序的要求。教育工作者应加强师德修养、文明教学、关爱学生并尊重学生人格尊严。各项履行情况由个案给定。 -/
def educatorConductCompliant (ethics civilTeaching care respectDignity : Bool) : Bool :=
  ethics && civilTeaching && care && respectDignity

theorem lackOfRespectViolatesEducatorRule (ethics civilTeaching care : Bool) :
    educatorConductCompliant ethics civilTeaching care false = false := by
  simp [educatorConductCompliant]

example : educatorConductCompliant true true true true = true := by decide
example : educatorConductCompliant true true true false = false := by decide
```

</details>

> 第二十二条　市、县（市、区）人民政府及有关部门，应当建立健全下列文明行为表彰激励机制：
> （一）志愿服务激励机制。对在志愿服务事业发展中作出突出贡献的志愿者、志愿服务组织予以表彰、奖励；
> （二）慈善公益激励机制。对从事慈善公益活动表现突出的，按照有关规定予以奖励；
> （三）见义勇为激励机制。落实见义勇为伤亡人员保护、优待、抚恤补助政策，尊重、保护、帮助和奖励见义勇为人员；
> （四）法律、法规规定的其他表彰激励机制。

[第 22 条 · 志愿服务表彰与奖励 · 查看 Lean 形式化](铁岭市文明行为促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 志愿服务表彰与奖励。市、县（市、区）人民政府及有关部门对在志愿服务事业发展中作出突出贡献的志愿者或志愿服务组织予以表彰和奖励。突出贡献由外部给定。 -/
def volunteerRecognitionDue (volunteer organization outstandingContribution : Bool) : Bool :=
  (volunteer || organization) && outstandingContribution

theorem outstandingOrganizationQualifies (volunteer : Bool) :
    volunteerRecognitionDue volunteer true true = true := by
  simp [volunteerRecognitionDue]

example : volunteerRecognitionDue true false true = true := by decide
example : volunteerRecognitionDue false true false = false := by decide
example : volunteerRecognitionDue false false true = false := by decide
```

</details>

### [铁岭市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35)

国家库镜像公布日 2024-06-12，施行日 2024-07-01。

> 第三十八条　业主委员会会议由主任召集和主持，主任因故不能履行职责，可以委托副主任召集。
> 三分之一以上业主委员会委员提议或者业主委员会主任认为有必要的，应当召开业主委员会会议。业主委员会会议每年至少召开一次。
> 召开业主委员会会议，应当有过半数委员出席。业主委员会作出决定应当经全体委员半数以上同意。
> 业主委员会的决定应当自决定作出之日起三日内，在物业管理区域内显著位置进行不少于七日的公告。
> 业主委员会委员不能委托代理人参加会议。

[第 38 条 · 业主委员会会议 · 查看 Lean 形式化](铁岭市物业管理条例.lean#L12)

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

### [铁岭市新能源发展促进条例](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4)

索引公布日 2026-02-03。

> 第四十条　本条例自2026年3月1日起施行。

[第 40 条 · 施行日 · 查看 Lean 形式化](施行日期.lean#L1)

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
| [铁岭市文明行为促进条例](原文/铁岭市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4) | 33 | [5](铁岭市文明行为促进条例.lean#L11) · [19](铁岭市文明行为促进条例.lean#L28) · [22](铁岭市文明行为促进条例.lean#L47) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L78) |
| [铁岭市物业管理条例](原文/铁岭市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35) | 84 | [第 2 条 · 地域和事项](条文补录301.lean#L159) · [第 7 条 · 村居委员会职责](条文补录701.lean#L105) · [第 8 条 · 义务](行为规范001.lean#L86) · [第 12 条 · 义务](行为规范001.lean#L90) · [第 14 条 · 日数余量](条文补录001.lean#L264) · [第 16 条 · 阶段义务](条文补录501.lean#L67) · [第 17 条 · 条件义务](条文补录401.lean#L119) · [第 18 条 · 批准或同意等前提](条文补录501.lean#L80) · [第 20 条 · 日数余量](条文补录001.lean#L277) · [第 21 条 · 阶段义务](条文补录501.lean#L93) · [第 22 条 · 义务](行为规范001.lean#L94) · [第 24 条 · 主体许可行为](条文补录901.lean#L64) · [第 26 条 · 分项义务](条文补录301.lean#L176) · [第 29 条 · 日数余量](条文补录001.lean#L299) · [第 31 条 · 数量下限](条文补录101.lean#L101) · [第 32 条 · 日数余量](条文补录001.lean#L313) · [第 34 条 · 业主参与及分类表决](条文补录201.lean#L13) · [第 35 条 · 列举情形之一](条文补录301.lean#L199) · [第 36 条 · 日数余量](条文补录001.lean#L328) · [第 37 条 · 分项义务](条文补录301.lean#L219) · [38](铁岭市物业管理条例.lean#L12) · [第 39 条 · 日数余量](条文补录001.lean#L350) · [第 40 条 · 分项禁止](条文补录301.lean#L245) · [第 42 条 · 数量下限](条文补录101.lean#L119) · [第 43 条 · 日数余量](条文补录001.lean#L371) · [第 44 条 · 任一情形](条文补录001.lean#L386) · [第 45 条 · 日数余量](条文补录001.lean#L403) · [第 46 条 · 日数余量](条文补录001.lean#L419) · [第 49 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 50 条 · 数量下限](条文补录101.lean#L140) · [第 53 条 · 数量上限](条文补录101.lean#L154) · [第 54 条 · 条件义务](条文补录401.lean#L132) · [第 56 条 · 分句条件义务](条文补录601.lean#L105) · [第 57 条 · 分项禁止](条文补录301.lean#L270) · [第 58 条 · 日数余量](条文补录001.lean#L434) · [第 59 条 · 分句条件义务](条文补录601.lean#L118) · [第 60 条 · 数量下限](条文补录101.lean#L168) · [第 61 条 · 义务](行为规范001.lean#L98) · [第 65 条 · 义务](行为规范001.lean#L102) · [第 66 条 · 义务](行为规范001.lean#L106) · [第 67 条 · 分句条件义务](条文补录601.lean#L131) · [第 69 条 · 条件下的两项义务](条文补录601.lean#L144) · [第 71 条 · 并列义务](条文补录401.lean#L145) · [第 73 条 · 分句条件义务](条文补录601.lean#L157) · [第 75 条 · 罚款区间](条文补录001.lean#L449) · [第 76 条 · 罚款区间](条文补录001.lean#L466) · [第 77 条 · 罚款区间](条文补录001.lean#L483) · [第 78 条 · 罚款区间](条文补录001.lean#L500) · [第 81 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 82 条 · 法律法规转致](条文补录1001.lean#L130) · [第 84 条 · 施行日](条文补录001.lean#L517) |
| [铁岭市人民代表大会及其常务委员会立法条例](原文/铁岭市人民代表大会及其常务委员会立法条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a) | 76 | [第 10 条 · 义务](行为规范001.lean#L19) · [第 16 条 · 任一情形](条文补录001.lean#L14) · [第 18 条 · 阶段义务](条文补录501.lean#L15) · [第 21 条 · 义务](行为规范001.lean#L23) · [第 22 条 · 条件许可行为](条文补录901.lean#L12) · [第 34 条 · 过半数](条文补录101.lean#L13) · [第 35 条 · 条件许可行为](条文补录901.lean#L25) · [第 36 条 · 条件义务](条文补录401.lean#L15) · [第 42 条 · 阶段义务](条文补录501.lean#L28) · [第 43 条 · 条件许可行为](条文补录901.lean#L38) · [第 47 条 · 条件义务](条文补录401.lean#L28) · [第 48 条 · 阶段义务](条文补录501.lean#L41) · [第 51 条 · 数量下限](条文补录101.lean#L26) · [第 55 条 · 过半数](条文补录101.lean#L38) · [第 62 条 · 过半数](条文补录101.lean#L53) · [第 64 条 · 条件许可行为](条文补录901.lean#L51) · [第 65 条 · 列举情形之一](条文补录301.lean#L14) · [第 70 条 · 条件义务](条文补录401.lean#L41) |
| [铁岭市农村生活垃圾分类及资源化利用管理条例](原文/铁岭市农村生活垃圾分类及资源化利用管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5) | 20 | [第 4 条 · 义务](行为规范001.lean#L12) · [第 5 条 · 职责分工事项](条文补录801.lean#L11) · [第 9 条 · 并列义务](条文补录401.lean#L54) · [第 11 条 · 普遍禁止](条文补录701.lean#L14) |
| [铁岭市城市市容和环境卫生管理条例](原文/铁岭市城市市容和环境卫生管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d830fc1a7ee0) | 41 | [第 5 条 · 职责分工事项](条文补录801.lean#L26) · [第 6 条 · 法律法规转致](条文补录1001.lean#L13) · [第 8 条 · 罚款区间](条文补录001.lean#L31) · [第 9 条 · 罚款区间](条文补录001.lean#L57) · [第 13 条 · 阶段义务](条文补录501.lean#L54) · [第 15 条 · 罚款区间](条文补录001.lean#L73) · [第 17 条 · 罚款区间](条文补录001.lean#L95) · [第 18 条 · 分句条件义务](条文补录601.lean#L14) · [第 19 条 · 条件义务](条文补录401.lean#L67) · [第 21 条 · 罚款区间](条文补录001.lean#L110) · [第 22 条 · 普遍禁止](条文补录701.lean#L27) · [第 23 条 · 罚款区间](条文补录001.lean#L130) · [第 24 条 · 义务](行为规范001.lean#L30) · [第 25 条 · 倍数罚款](条文补录101.lean#L70) · [第 26 条 · 罚款区间](数值规则.lean#L11) · [第 27 条 · 分句条件义务](条文补录601.lean#L27) · [第 28 条 · 罚款区间](条文补录001.lean#L147) · [第 29 条 · 义务](行为规范001.lean#L34) · [第 30 条 · 罚款区间](条文补录001.lean#L163) · [第 31 条 · 普遍禁止](条文补录701.lean#L40) · [第 32 条 · 罚款区间](条文补录001.lean#L178) · [第 34 条 · 罚款区间](条文补录001.lean#L200) · [第 37 条 · 罚款区间](条文补录001.lean#L224) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L39) |
| [铁岭市城市机动车停车管理条例](原文/铁岭市城市机动车停车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973) | 33 | [第 5 条 · 直接负责事项](条文补录801.lean#L41) · [第 8 条 · 义务](行为规范001.lean#L41) · [第 9 条 · 义务](行为规范001.lean#L45) · [第 14 条 · 条件义务](条文补录401.lean#L80) · [第 16 条 · 并列义务](条文补录401.lean#L93) · [第 17 条 · 期限余量](数值规则.lean#L26) · [第 19 条 · 分项义务](条文补录301.lean#L36) · [第 20 条 · 分句条件义务](条文补录601.lean#L40) · [第 22 条 · 分项禁止](条文补录301.lean#L58) · [第 25 条 · 分项义务](条文补录301.lean#L83) · [第 26 条 · 分项义务](条文补录301.lean#L104) · [第 30 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 31 条 · 法律法规转致](条文补录1001.lean#L65) · [第 33 条 · 施行日](条文补录001.lean#L238) |
| [铁岭市新能源发展促进条例](原文/铁岭市新能源发展促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d70fc9b847fb4) | 40 | [第 2 条 · 地域和事项](条文补录301.lean#L125) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L53) · [第 5 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 直接负责事项](条文补录801.lean#L71) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L53) · [第 20 条 · 义务](行为规范001.lean#L52) · [第 22 条 · 分句条件义务](条文补录601.lean#L66) · [第 25 条 · 义务](行为规范001.lean#L56) · [第 30 条 · 普遍禁止](条文补录701.lean#L66) · [第 32 条 · 义务](行为规范001.lean#L60) · [第 34 条 · 条件义务](条文补录401.lean#L106) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 39 条 · 法律法规转致](条文补录1001.lean#L104) · [40](施行日期.lean#L1) |
| [铁岭市气象灾害防御条例](原文/铁岭市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a) | 31 | [第 2 条 · 地域和事项](条文补录301.lean#L142) · [第 4 条 · 村居委员会职责](条文补录701.lean#L79) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 19 条 · 普遍禁止](条文补录701.lean#L92) · [第 20 条 · 义务与禁止](条文补录601.lean#L79) · [第 22 条 · 义务](行为规范001.lean#L67) · [第 23 条 · 义务](行为规范001.lean#L71) · [第 24 条 · 义务](行为规范001.lean#L75) · [第 25 条 · 义务](行为规范001.lean#L79) · [第 28 条 · 罚款上限](条文补录101.lean#L87) · [第 31 条 · 施行日](条文补录001.lean#L251) |
| [铁岭市电动车管理条例](原文/铁岭市电动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081729c65d80172a1291db00683) | 31 | [第 4 条 · 直接负责事项](条文补录801.lean#L101) · [第 12 条 · 普遍禁止](条文补录701.lean#L118) · [第 13 条 · 义务](行为规范001.lean#L113) · [第 15 条 · 年满周岁](条文补录101.lean#L182) · [第 16 条 · 分项义务](条文补录301.lean#L299) · [第 17 条 · 年满周岁](条文补录101.lean#L194) · [第 19 条 · 条件禁止](条文补录401.lean#L158) · [第 22 条 · 条件义务](条文补录401.lean#L171) · [第 24 条 · 罚款区间](数值规则.lean#L52) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 31 条 · 施行日](条文补录001.lean#L530) |
| [铁岭市畜禽养殖污染防治条例](原文/铁岭市畜禽养殖污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d830fc3510fd) | 18 | [第 5 条 · 直接负责事项](条文补录801.lean#L116) · [第 15 条 · 罚款区间](数值规则.lean#L67) · [第 17 条 · 法律法规转致](条文补录1001.lean#L156) |
| [铁岭莲花湖国家湿地公园保护管理条例](原文/铁岭莲花湖国家湿地公园保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9) | 24 | [第 4 条 · 直接负责事项](条文补录801.lean#L131) · [第 6 条 · 义务](行为规范001.lean#L120) · [第 7 条 · 义务](行为规范001.lean#L124) · [第 16 条 · 数量上限](条文补录101.lean#L209) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [第 19 条 · 罚款区间](数值规则.lean#L81) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L169) |
| [铁岭市城乡规划条例](原文/铁岭市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806609c4813) | 待核 | — |

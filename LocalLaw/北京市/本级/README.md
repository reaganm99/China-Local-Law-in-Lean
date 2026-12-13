# 北京市地方性法规

[返回北京市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **174 件**。其中 167 件合计 **8,159 条**，7 件条数待核。已开始 167 件，含 7725 条规则和 162 条施行日。

## 原文与 Lean 形式化

补录条文的原文和模型可从[法规目录](#法规目录)逐条打开。施行日仅检查起始日期，列举项按原文顺序输入。

“义务”和“禁止”链接对应条文首句。模型核对原文主体、行为与规范方向，适用条件和事实须另行核实。

### [中关村国家自主创新示范区条例](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D)

2010年12月23日通过。

> 第二条 本条例适用于中关村国家自主创新示范区内的组织和个人。
>
> 中关村国家自主创新示范区外的组织和个人从事与中关村国家自主创新示范区建设相关的活动，也适用本条例。

[第 2 条 · 全条 · 查看 Lean 形式化](中关村国家自主创新示范区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 主体为组织或个人。区外主体是否从事与示范区建设相关的活动作为已认定事实输入。 -/
def regulationApplies (withinZone constructionActivity : Prop) : Prop :=
  withinZone ∨ (¬ withinZone ∧ constructionActivity)

theorem outsideZoneAppliesIffConstructionActivity
    (withinZone constructionActivity : Prop) (outsideZone : ¬ withinZone) :
    regulationApplies withinZone constructionActivity ↔ constructionActivity := by
  simp [regulationApplies, outsideZone]

example : regulationApplies True False := Or.inl trivial

example : regulationApplies False True := Or.inr ⟨id, trivial⟩

example : ¬ regulationApplies False False := by
  simp [regulationApplies]
```

</details>

> 第三条
> 中关村国家自主创新示范区（以下简称"示范区"）由海淀园、丰台园、昌平园、电子城、亦庄园、德胜园、石景山园、雍和园、通州园、大兴生物医药产业基地以及市人民政府根据国务院批准划定的其他区域等多园构成。

[第 3 条 · 全条 · 查看 Lean 形式化](中关村国家自主创新示范区条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ListedPark where
  | haidian | fengtai | changping | electronicsCity | yizhuang
  | desheng | shijingshan | yonghe | tongzhou | daxingBiomedicine

inductive Region where
  | listed (park : ListedPark)
  | other

/-- 判断第三条明示的纳入依据。qualifiedDesignation 表示市人民政府根据国务院批准划定该区域。 -/
def includedByExpressGround (region : Region) (qualifiedDesignation : Prop) : Prop :=
  match region with
  | .listed _ => True
  | .other => qualifiedDesignation

theorem includedIffListedOrDesignated (region : Region) (qualifiedDesignation : Prop) :
    includedByExpressGround region qualifiedDesignation ↔
      (∃ park, region = .listed park) ∨ qualifiedDesignation := by
  cases region <;> simp [includedByExpressGround]

example : includedByExpressGround (.listed .haidian) False := trivial

example : includedByExpressGround .other True := trivial

example : ¬ includedByExpressGround .other False := by
  simp [includedByExpressGround]
```

</details>

### [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D)

1996年10月17日北京市第十届人民代表大会常务委员会第三十一次会议通过。

> 第二条
> 市人民政府根据本市经济和社会发展的需要对城市总体规划进行局部调整，应当报市人大常委会备案；对总体布局作重大变更的，须经市人大常委会审查同意后报国务院审批。

[第 2 条 · 全文 · 查看 Lean 形式化](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 市人民政府拟作的变更类型由外部认定。 -/
inductive PlanChange where
  | partialAdjustment
  | majorLayoutChange
  deriving DecidableEq

inductive ProcedureStep where
  | fileWithMunicipalStandingCommittee
  | obtainMunicipalStandingCommitteeConsent
  | submitToStateCouncilForApproval
  deriving DecidableEq

/-- 按第二条列出市人民政府须走的程序，列表顺序表示先后。 -/
def requiredSteps : PlanChange → List ProcedureStep
  | .partialAdjustment => [.fileWithMunicipalStandingCommittee]
  | .majorLayoutChange =>
      [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval]

theorem majorChangeRequiresPriorConsent (change : PlanChange) :
    requiredSteps change =
        [.obtainMunicipalStandingCommitteeConsent, .submitToStateCouncilForApproval] ↔
      change = .majorLayoutChange := by
  cases change <;> simp [requiredSteps]

example : requiredSteps .partialAdjustment = [.fileWithMunicipalStandingCommittee] := rfl

example : requiredSteps .majorLayoutChange ≠ [.fileWithMunicipalStandingCommittee] := by
  decide

example : requiredSteps .majorLayoutChange ≠
    [.submitToStateCouncilForApproval, .obtainMunicipalStandingCommitteeConsent] := by
  decide
```

</details>

### [北京中轴线世界文化遗产保护条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b)

2025年5月30日通过、公布并施行。

> 第五条　市人民政府和保护对象所在地的区人民政府应当加强组织领导，完善体制机制和政策保障，将保护工作纳入本级国民经济和社会发展规划，将保护经费列入本级预算，促进遗产内涵挖掘、价值传播和保护利用。

[第 5 条 · 规划和预算义务（节选建模） · 查看 Lean 形式化](北京中轴线世界文化遗产保护条例.lean#L12)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：规划与预算两项义务。区人民政府是否位于保护对象所在地由输入提供。 -/
inductive PlanningGovernment where
  | municipal
  | district (containsProtectedObject : Bool)

def meetsPlanningAndBudgetDuties
    (government : PlanningGovernment) (inOwnDevelopmentPlan inOwnBudget : Bool) : Bool :=
  match government with
  | .municipal | .district true => inOwnDevelopmentPlan && inOwnBudget
  | .district false => true

theorem requiredPlanningAndBudget (government : PlanningGovernment)
    (inOwnDevelopmentPlan inOwnBudget : Bool)
    (covered : government = .municipal ∨ government = .district true) :
    meetsPlanningAndBudgetDuties government inOwnDevelopmentPlan inOwnBudget = true ↔
      inOwnDevelopmentPlan = true ∧ inOwnBudget = true := by
  rcases covered with rfl | rfl <;> simp [meetsPlanningAndBudgetDuties]

example : meetsPlanningAndBudgetDuties .municipal true false = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) false true = false := by decide
example : meetsPlanningAndBudgetDuties (.district true) true true = true := by decide
example : meetsPlanningAndBudgetDuties (.district false) false false = true := by decide
```

</details>

> 第八条　本市建立北京中轴线保护专家咨询制度。遴选文物保护、规划、建筑、历史、考古、法律等相关领域专家学者组成北京中轴线保护专家库；市、区人民政府及其有关部门作出涉及北京中轴线保护等方面决策时，应当征求专家意见。

[第 8 条 · 决策征求专家意见（节选建模） · 查看 Lean 形式化](北京中轴线世界文化遗产保护条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 节选建模：作出相关决策时征求专家意见。部门是否属于有关部门、决策是否涉及
   北京中轴线保护等方面均由输入提供。 -/
inductive DecisionMaker where
  | municipalGovernment
  | districtGovernment
  | department (isRelevant : Bool)
  | other

def requiresExpertOpinion (decisionMaker : DecisionMaker) (relevantDecision : Bool) : Bool :=
  match decisionMaker with
  | .municipalGovernment | .districtGovernment | .department true => relevantDecision
  | .department false | .other => false

theorem expertOpinionForCoveredDecision (decisionMaker : DecisionMaker)
    (relevantDecision : Bool)
    (covered : decisionMaker = .municipalGovernment ∨ decisionMaker = .districtGovernment ∨
      decisionMaker = .department true) :
    requiresExpertOpinion decisionMaker relevantDecision = true ↔ relevantDecision = true := by
  rcases covered with rfl | rfl | rfl <;> rfl

example : requiresExpertOpinion .districtGovernment true = true := by decide
example : requiresExpertOpinion (.department true) false = false := by decide
example : requiresExpertOpinion (.department false) true = false := by decide
example : requiresExpertOpinion .other true = false := by decide
```

</details>

### [北京历史文化名城保护条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1)

国家库镜像公布日 2021-01-27，施行日 2021-03-01。

> 第二十四条　尚未纳入保护名录，区人民政府初步确认具有保护价值的，应当确定为预先保护对象，并自确定之日起七个工作日内向所有权人、使用人发出预先保护通知，告知其应当采取的保护措施。
> 任何单位和个人不得损坏、擅自迁移、拆除预先保护对象。确定为预先保护对象的，所在地的区人民政府应当在预先保护通知发出之日起两个月内向北京历史文化名城保护委员会提出将预先保护对象纳入保护名录的建议；北京历史文化名城保护委员会应当在收到建议之日起两个月内报市人民政府批准、公布。逾期未纳入的，预先保护通知自然失效。

[第 24 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L151)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自确定之日起七个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft24 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (7 - (elapsed : Int))
  | _, _ => none

theorem notOverdue24 (elapsed : Nat) :
    ((∃ r : Int, daysLeft24 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 7) := by
  all_goals simp [daysLeft24] <;> omega

example : (daysLeft24 1 true 6, daysLeft24 1 true 7, daysLeft24 1 true 8, daysLeft24 1 false 7) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第二十九条　保护规划按照下列规定审批和备案：
> （一）北京历史文化名城、老城和三山五园地区的保护规划经北京历史文化名城保护委员会审议，由市人民政府批准，报市人民代表大会常务委员会备案，北京历史文化名城保护规划还应当依法报国务院有关主管部门备案；
> （二）历史文化街区、名镇、名村的保护规划经市规划和自然资源、文物主管部门组织审查，由市人民政府批准；
> （三）传统村落的保护发展规划经市规划和自然资源、农业农村主管部门组织审查，由区人民政府批准，报区人民代表大会常务委员会以及市规划和自然资源、农业农村主管部门备案。
> 上述规划应当自批准之日起三十日内通过公共媒体向社会公布。

[第 29 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L170)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自批准之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft29 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue29 (elapsed : Nat) :
    ((∃ r : Int, daysLeft29 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft29] <;> omega

example : (daysLeft29 1 false 29, daysLeft29 1 false 30, daysLeft29 1 false 31, daysLeft29 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第七十条　违反本条例第三十八条第一款规定，未履行历史建筑保护责任的，由规划和自然资源主管部门责令改正；逾期不改正的，对单位处五万元以上二十万元以下罚款，对个人处一万元以上十万元以下罚款；造成历史建筑损毁的，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款，并责令限期恢复原状，逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由历史建筑保护责任人承担。

[第 70 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「二十万元以上五十万元以下罚款」、4 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount70 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount70 3 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount70 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 4999999, amount70 1 5000000, amount70 1 20000000, amount70 1 20000001) =
    (false, true, true, false) := by decide
example : (amount70 2 999999, amount70 2 1000000, amount70 2 10000000, amount70 2 10000001) =
    (false, true, true, false) := by decide
example : (amount70 3 19999999, amount70 3 20000000, amount70 3 50000000, amount70 3 50000001) =
    (false, true, true, false) := by decide
example : (amount70 4 9999999, amount70 4 10000000, amount70 4 20000000, amount70 4 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十一条　违反本条例第三十九条第（一）项至第（四）项规定的，由规划和自然资源主管部门依照国务院《历史文化名城名镇名村保护条例》的规定处罚。
> 违反本条例第三十九条第（五）项规定的，依照《北京市城乡规划条例》的规定处罚。
> 违反本条例第三十九条第（六）项、第（七）项规定的，由规划和自然资源主管部门责令限期恢复原状；逾期不恢复原状的，可以指定有能力的单位代为恢复原状，所需费用由违法者承担；造成不利后果的，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款。

[第 71 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount71 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 4999999, amount71 1 5000000, amount71 1 10000000, amount71 1 10000001) =
    (false, true, true, false) := by decide
example : (amount71 2 999999, amount71 2 1000000, amount71 2 5000000, amount71 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十二条　违反本条例第四十七条规定，未报批保护设计方案或者未按照批准的保护设计方案对历史建筑进行修缮的，由规划和自然资源主管部门对单位处一万元以上五万元以下罚款，对个人处五千元以上一万元以下罚款；造成不利后果的，责令限期恢复原状，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款；逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由违法者承担。
> 违反本条例第四十七条规定，施工方案未经批准擅自施工或者未按照批准的施工方案施工的，由住房和城乡建设主管部门依照前款规定对施工单位进行处罚。

[第 72 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「五千元以上一万元以下罚款」、3 号「五万元以上十万元以下罚款」、4 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount72 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset72 (fen : Nat) :
    (amount72 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount72 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount72 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount72 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount72, decide_eq_true_eq] <;> omega

example : (amount72 1 999999, amount72 1 1000000, amount72 1 5000000, amount72 1 5000001) =
    (false, true, true, false) := by decide
example : (amount72 2 499999, amount72 2 500000, amount72 2 1000000, amount72 2 1000001) =
    (false, true, true, false) := by decide
example : (amount72 3 4999999, amount72 3 5000000, amount72 3 10000000, amount72 3 10000001) =
    (false, true, true, false) := by decide
example : (amount72 4 999999, amount72 4 1000000, amount72 4 5000000, amount72 4 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十三条　违反本条例第二十四条第二款、第四十九条第一款规定，损坏、擅自迁移、拆除历史建筑或者预先保护对象的，由规划和自然资源主管部门责令限期恢复原状，对单位处十万元以上二十万元以下罚款，对个人处五万元以上十万元以下罚款；逾期不恢复原状的，指定有能力的单位代为恢复原状，所需费用由违法者承担，对单位处二十万元以上五十万元以下罚款，对个人处十万元以上二十万元以下罚款；无法恢复原状的，处历史建筑或者预先保护对象重置价三倍至五倍罚款。
> 损坏、擅自迁移、拆除历史建筑造成损失的，依法承担赔偿责任；损害公共利益的，法律规定的机关和有关组织可以依法对当事人提起民事公益诉讼，追究其损害赔偿责任。

[第 73 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上二十万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「二十万元以上五十万元以下罚款」、4 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount73 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset73 (fen : Nat) :
    (amount73 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount73 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount73 3 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount73 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount73, decide_eq_true_eq] <;> omega

example : (amount73 1 9999999, amount73 1 10000000, amount73 1 20000000, amount73 1 20000001) =
    (false, true, true, false) := by decide
example : (amount73 2 4999999, amount73 2 5000000, amount73 2 10000000, amount73 2 10000001) =
    (false, true, true, false) := by decide
example : (amount73 3 19999999, amount73 3 20000000, amount73 3 50000000, amount73 3 50000001) =
    (false, true, true, false) := by decide
example : (amount73 4 9999999, amount73 4 10000000, amount73 4 20000000, amount73 4 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十四条　违反本条例第五十二条第二款规定，擅自设置、移动、拆除或者损毁、涂改、遮挡保护标志的，由所在地的街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，对单位处一万元以上五万元以下罚款，对个人处一千元以上一万元以下罚款。

[第 74 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京历史文化名城保护条例.lean#L129)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount74 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 999999, amount74 1 1000000, amount74 1 5000000, amount74 1 5000001) =
    (false, true, true, false) := by decide
example : (amount74 2 99999, amount74 2 100000, amount74 2 1000000, amount74 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京国际商事仲裁中心建设条例](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782)

2025年9月26日通过，2025年12月1日起施行。

> 第十七条　在京仲裁机构办理的仲裁地在境外的涉外仲裁案件，当事人可以约定仲裁协议和仲裁程序适用的法律。

[第 17 条 · 全文 · 查看 Lean 形式化](北京国际商事仲裁中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只判断第十七条规定的法律选择权。
@[reducible]
def articleAllowsChoiceOfLaw (beijingInstitution foreignRelated foreignSeat : Bool) : Prop :=
  beijingInstitution = true ∧ foreignRelated = true ∧ foreignSeat = true

theorem foreignSeatNecessaryUnderArticle {institution foreignRelated seat : Bool}
    (h : articleAllowsChoiceOfLaw institution foreignRelated seat) : seat = true := h.2.2

example : articleAllowsChoiceOfLaw true true true := by decide
example : ¬ articleAllowsChoiceOfLaw true true false := by decide
example : ¬ articleAllowsChoiceOfLaw false true true := by decide
```

</details>

> 第二十条　涉外海事争议或者在境内自由贸易试验区以及国家规定的其他区域内设立的企业之间发生的涉外商事争议，当事人可以约定进行特别仲裁。
>
> 特别仲裁案件的当事人可以从在京仲裁机构、境外仲裁业务机构公布的仲裁员名册中选定仲裁员，也可以选择其他符合法定条件的人员担任仲裁员。
>
> 特别仲裁案件的当事人可以约定适用联合国国际贸易法委员会仲裁规则，在京仲裁机构、境外仲裁业务机构、境外知名仲裁机构、行业协会、商会制定并发布的特别仲裁规则，或者自行约定能够适用的仲裁规则。当事人没有约定特定仲裁规则，已经组成仲裁庭的，由仲裁庭确定适用的仲裁规则。

[第 20 条 · 全文 · 查看 Lean 形式化](北京国际商事仲裁中心建设条例.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 区域条件按设立地认定，限于境内自贸试验区及国家规定的其他区域。
@[reducible]
def mayAgreeSpecialArbitration (foreignMaritime foreignCommercial qualifyingEnterprises : Bool) : Prop :=
  foreignMaritime = true ∨ (foreignCommercial = true ∧ qualifyingEnterprises = true)

theorem maritimeDisputeIndependentOfZone (commercial qualifyingEnterprises : Bool) :
    mayAgreeSpecialArbitration true commercial qualifyingEnterprises := Or.inl rfl

example : mayAgreeSpecialArbitration false true true := by decide
example : ¬ mayAgreeSpecialArbitration false true false := by decide
example : ¬ mayAgreeSpecialArbitration false false true := by decide
```

</details>

> 第二十一条　特别仲裁案件的当事人可以协议指定在京仲裁机构、境外仲裁业务机构为特别仲裁提供协助。鼓励在京仲裁机构、境外仲裁业务机构制定特别仲裁服务指引，根据当事人的约定或者请求，提供特别仲裁协助。
>
> 当事人对组成仲裁庭等事项没有约定或者约定不明确，也未就提供协助的仲裁机构达成合意，且依据案件适用的仲裁规则仍无法确定组庭等事项的，可以请求北京仲裁协会提供协助。

[第 21 条 · 全文 · 查看 Lean 形式化](北京国际商事仲裁中心建设条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于特别仲裁案件中的组庭等事项。
@[reducible]
def mayRequestAssociationHelp (clearAgreement agreedInstitution ruleDetermines : Bool) : Prop :=
  clearAgreement = false ∧ agreedInstitution = false ∧ ruleDetermines = false

theorem availableRulesForecloseAssociationRoute (agreement institution : Bool) :
    ¬ mayRequestAssociationHelp agreement institution true := by
  simp [mayRequestAssociationHelp]

example : mayRequestAssociationHelp false false false := by decide
example : ¬ mayRequestAssociationHelp false true false := by decide
example : ¬ mayRequestAssociationHelp false false true := by decide
```

</details>

> 第二十二条　在京仲裁机构和境外仲裁业务机构受理的仲裁案件，当事人及其代理人因客观原因不能自行收集证据，仲裁庭调查收集也存在困难，但确有必要收集的，人民法院可以根据仲裁机构的申请依法予以协助。

[第 22 条 · 全文 · 查看 Lean 形式化](北京国际商事仲裁中心建设条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于在京仲裁机构、境外仲裁业务机构受理的案件。
@[reducible]
def judicialEvidenceHelpEligible
    (objectiveInability tribunalDifficulty necessary institutionRequests : Bool) : Prop :=
  objectiveInability = true ∧ tribunalDifficulty = true ∧ necessary = true ∧
    institutionRequests = true

theorem judicialEvidenceSupportNeedsInstitutionRequest
    {inability difficulty necessary request : Bool}
    (h : judicialEvidenceHelpEligible inability difficulty necessary request) : request = true :=
  h.2.2.2

example : judicialEvidenceHelpEligible true true true true := by decide
example : ¬ judicialEvidenceHelpEligible true true true false := by decide
example : ¬ judicialEvidenceHelpEligible true false true true := by decide
```

</details>

### [北京国际科技创新中心建设条例](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb)

2024年1月25日通过，2024年3月1日起施行。

> 第五十条　市科学技术部门会同有关部门建立科技项目综合管理平台，对财政性资金设立的科技项目加强统筹管理；合理设置科技项目申报条件，不得将职称、论文、奖项等作为申报的限制性条件。
>
> 市科学技术、财政等部门应当健全财政性资金设立的科技项目经费管理使用制度，推行经费包干制、预算加负面清单等方式，扩大经费管理使用自主权，完善经费跨境使用和管理机制。
>
> 对市财政性资金设立的科技项目，市财政部门、审计机关以及项目管理部门、单位主管部门应当创新经费管理和审计监督方式，避免重复性检查和评估。

[第 50 条 · 第一款部分 · 查看 Lean 形式化](北京国际科技创新中心建设条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只判断第一款所列三类申报限制，其他限制和管理职责不在模型范围内。
@[reducible]
def avoidsListedApplicationBars (requiresTitle requiresPaper requiresAward : Bool) : Prop :=
  requiresTitle = false ∧ requiresPaper = false ∧ requiresAward = false

theorem listedApplicationBarIsForbidden (title paper award : Bool)
    (h : title = true ∨ paper = true ∨ award = true) :
    ¬ avoidsListedApplicationBars title paper award := by
  rintro ⟨noTitle, noPaper, noAward⟩
  rcases h with h | h | h
  · simp_all
  · simp_all
  · simp_all

example : avoidsListedApplicationBars false false false := by decide
example : ¬ avoidsListedApplicationBars false true false := by decide
example : ¬ avoidsListedApplicationBars true false false := by decide
example : ¬ avoidsListedApplicationBars false false true := by decide
```

</details>

### [北京城市副中心条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de)

2026年1月29日通过，2026年5月1日起施行。

> 第二十二条　城市副中心应当规范划拨建设用地使用权出租管理。以划拨方式取得建设用地使用权的公共公益类设施，在不改变主导功能且满足规划要求的前提下，可以根据实际需要，将部分建设用地使用权连同地上建筑物、其他附着物进行出租，并按照一定比例上缴租金中所含土地收益，纳入政府土地收入管理，具体上缴比例由城市副中心管理委员会评估确定。

[第 22 条 · 第二十二条第二句出租条件 · 查看 Lean 形式化](北京城市副中心条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于拟按本条出租部分划拨用地使用权及随附建筑物、附着物的公共公益类设施。
-- 仅建模出租条件，租金中土地收益的上缴另由条文规定。
@[reducible]
def rentalConditions (actualNeed preservesMainUse meetsPlanning : Bool) : Prop :=
  actualNeed = true ∧ preservesMainUse = true ∧ meetsPlanning = true

theorem leaseFailsWithoutPlanningCompliance (actualNeed preservesMainUse : Bool) :
    ¬ rentalConditions actualNeed preservesMainUse false := by
  simp [rentalConditions]

example : rentalConditions true true true := by decide
example : ¬ rentalConditions true false true := by decide
example : ¬ rentalConditions false true true := by decide
```

</details>

### [北京市专业技术人员继续教育规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77)

1995年6月8日通过，2001年5月18日第一次修正，2016年11月25日第二次修正。

> 第二条　本规定适用于对本市专业技术人员进行知识增新、扩展、加深与能力提高的继续教育。
>
> 本规定所称专业技术人员是指企业、事业单位按照国家专业技术职务制度被聘任的在职人员。

[第 2 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第二款的人员定义。 -/
def isCoveredProfessional (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop) :
    Prop :=
  (atEnterprise ∨ atPublicInstitution) ∧ appointedUnderSystem ∧ inService

theorem inServiceStatusRequired
    (atEnterprise atPublicInstitution appointedUnderSystem inService : Prop)
    (eligibleEmployer : atEnterprise ∨ atPublicInstitution)
    (appointment : appointedUnderSystem) :
    isCoveredProfessional atEnterprise atPublicInstitution appointedUnderSystem inService ↔
      inService := by
  simp [isCoveredProfessional, eligibleEmployer, appointment]

example : isCoveredProfessional False True True True := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False True False := by simp [isCoveredProfessional]
example : ¬ isCoveredProfessional True False False True := by simp [isCoveredProfessional]
```

</details>

> 第六条　专业技术人员有接受继续教育的权利和义务。
>
> 专业技术人员每年参加继续教育的学习时间不少于90学时，可以在专业技术职务聘任期内累计计算。

[第 6 条 · 第二款（原文节选第一、二款） · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- completeYears 是同一专业技术职务聘任期内参与累计计算的完整年度数。
这里计算需参加继续教育的完整年度对应的最低学时。 -/
def meetsCumulativeHours (completeYears totalHours : Nat) : Prop :=
  90 * completeYears ≤ totalHours

theorem twoYearAppointmentRequires180Hours (totalHours : Nat) :
    meetsCumulativeHours 2 totalHours ↔ 180 ≤ totalHours := by
  rfl

example : meetsCumulativeHours 1 90 := by simp [meetsCumulativeHours]
example : meetsCumulativeHours 2 180 := by simp [meetsCumulativeHours]
example : ¬ meetsCumulativeHours 2 179 := by simp [meetsCumulativeHours]
```

</details>

> 第十条　接受学历教育的专业技术人员经所在单位同意，在学历教育期间可以免予参加继续教育。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 给定专业技术人员，判断学历教育免予参加继续教育的条件。 -/
def maySkipContinuingEducation (inDegreeEducation employerConsents : Prop) : Prop :=
  inDegreeEducation ∧ employerConsents

theorem degreeEducationExemptionRequiresConsent
    (inDegreeEducation employerConsents : Prop) (enrolled : inDegreeEducation) :
    maySkipContinuingEducation inDegreeEducation employerConsents ↔ employerConsents := by
  simp [maySkipContinuingEducation, enrolled]

example : maySkipContinuingEducation True True := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation True False := by simp [maySkipContinuingEducation]
example : ¬ maySkipContinuingEducation False True := by simp [maySkipContinuingEducation]
```

</details>

> 第十六条　专业技术人员接受继续教育的权利受到侵害时，有权向本单位或者上一级行政主管部门提出申诉。接受申诉的部门应当在接到申诉书之日起30日内作出处理决定，并答复本人。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市专业技术人员继续教育规定.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def mayAppeal (rightsInfringed atEmployer atSuperiorAuthority : Prop) : Prop :=
  rightsInfringed ∧ (atEmployer ∨ atSuperiorAuthority)

/-- 日次按接到申诉书后的法定期限起算规则确定。 -/
def appealHandledWithinDeadline (decisionDay replyDay : Nat) : Prop :=
  (1 ≤ decisionDay ∧ decisionDay ≤ 30) ∧ (1 ≤ replyDay ∧ replyDay ≤ 30)

theorem appealDeadlineRequiresDecisionAndReply (replyDay : Nat) :
    appealHandledWithinDeadline 30 replyDay ↔ 1 ≤ replyDay ∧ replyDay ≤ 30 := by
  simp [appealHandledWithinDeadline]

example : mayAppeal True False True := by simp [mayAppeal]
example : ¬ mayAppeal True False False := by simp [mayAppeal]
example : appealHandledWithinDeadline 30 30 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 30 31 := by simp [appealHandledWithinDeadline]
example : ¬ appealHandledWithinDeadline 31 30 := by simp [appealHandledWithinDeadline]
```

</details>

### [北京市专利保护和促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e)

国家库镜像公布日 2021-03-12，施行日 2021-03-12。

> 第四十七条　专利侵权纠纷的行政处理决定或者法院判决生效后，同一侵权人再次侵犯同一专利权的，可以由市专利管理部门责令改正，没收违法所得，并处二万元以上二十万元以下的罚款。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市专利保护和促进条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 1999999, amount47 1 2000000, amount47 1 20000000, amount47 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市中医药条例](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b)

国家库镜像公布日 2020-11-27，施行日 2021-05-01。

> 第五十六条　违反本条例第二十三条第一款规定，举办中医诊所应当备案而未备案，或者备案时提供虚假材料的，由所在区中医药主管部门责令改正，没收违法所得，并处三万元以下罚款，向社会公告相关信息；拒不改正的，责令其停止执业活动，已经取得《中医诊所备案证》的予以注销，其直接责任人员自处罚决定作出之日起五年内不得从事中医药相关活动。
> 中医诊所违反本条例第二十三条第三款规定，超出备案范围开展医疗活动的，由所在区中医药主管部门责令改正，没收违法所得，并处一万元以上三万元以下罚款；情节严重的，责令停止执业活动，并注销《中医诊所备案证》，其直接责任人员自处罚决定作出之日起五年内不得在医疗机构内从事管理工作。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市中医药条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 999999, amount56 1 1000000, amount56 1 3000000, amount56 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市中小学生人身伤害事故预防与处理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25)

2003年9月5日通过，2021年3月12日修正。

> 第十七条　事故发生后，学校应当在二十四小时内将有关情况报告学校所在地的区教育部门；属于重大事故的，应当在二小时内报告区教育部门及有关部门，区教育部门接到报告后，应当在二小时内报告同级人民政府和市教育部门，并及时派人指导、协助事故处理。

[第 17 条 · 全文 · 查看 Lean 形式化](北京市中小学生人身伤害事故预防与处理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只比较报告时限，分别自事故发生和区教育部门收到报告起算；具体接收机关和派员义务见原文。
@[reducible]
def timelySchoolReport (major : Bool) (hoursAfterAccident : Nat) : Prop :=
  hoursAfterAccident ≤ (if major then 2 else 24)

@[reducible]
def timelyDistrictMajorReport (hoursAfterReceipt : Nat) : Prop :=
  hoursAfterReceipt ≤ 2

theorem majorAccidentHasTwoReportingDeadlines (schoolHours districtHours : Nat) :
    (timelySchoolReport true schoolHours ∧ timelyDistrictMajorReport districtHours) ↔
      schoolHours ≤ 2 ∧ districtHours ≤ 2 := Iff.rfl

example : timelySchoolReport false 24 := by decide
example : ¬ timelySchoolReport false 25 := by decide
example : timelySchoolReport true 2 ∧ timelyDistrictMajorReport 2 := by decide
example : ¬ timelySchoolReport true 3 := by decide
example : ¬ timelyDistrictMajorReport 3 := by decide
```

</details>

> 第十九条　对事故的处理，当事人可以通过协商方式解决，也可以按照自愿的原则，书面请求学校所在地的区教育部门协调。经协调，当事人对事故处理达成一致意见的，应当签订事故处理协议。区教育部门自接到请求之日起超过六十日，经协调仍不能达成一致意见的，可以终止协调。
>
> 当事人不愿协商、协调，或者经协商、协调不能达成一致意见的，可以依法向人民法院提起诉讼。

[第 19 条 · 全文 · 查看 Lean 形式化](北京市中小学生人身伤害事故预防与处理条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于应书面请求已进行的区教育部门协调；天数以接到请求之日为起算点。
@[reducible]
def mayEndCoordination (daysElapsed : Nat) (agreementReached : Bool) : Prop :=
  60 < daysElapsed ∧ agreementReached = false

theorem sixtiethDayDoesNotPermitTermination (agreementReached : Bool) :
    ¬ mayEndCoordination 60 agreementReached := by
  simp [mayEndCoordination]

example : mayEndCoordination 61 false := by decide
example : ¬ mayEndCoordination 60 false := by decide
example : ¬ mayEndCoordination 61 true := by decide
```

</details>

> 第二十三条　学校可以本着自愿原则，根据其条件和实际情况，对非因学校责任受到伤害的学生提供帮助。

[第 23 条 · 全文 · 查看 Lean 形式化](北京市中小学生人身伤害事故预防与处理条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只判断本条自愿帮助的适用范围；自身条件和实际情况由学校评估。
@[reducible]
def mayOfferVoluntaryAid (schoolResponsible schoolVolunteers conditionsAllow : Bool) : Prop :=
  schoolResponsible = false ∧ schoolVolunteers = true ∧ conditionsAllow = true

theorem schoolResponsibilityExcludesVoluntaryAidRule (schoolVolunteers conditionsAllow : Bool) :
    ¬ mayOfferVoluntaryAid true schoolVolunteers conditionsAllow := by
  simp [mayOfferVoluntaryAid]

example : mayOfferVoluntaryAid false true true := by decide
example : ¬ mayOfferVoluntaryAid false false true := by decide
example : ¬ mayOfferVoluntaryAid false true false := by decide
```

</details>

### [北京市乡、民族乡、镇人民代表大会工作条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af)

2026年7月31日通过，2026年9月1日起施行。

> 第十四条　乡、民族乡、镇人民代表大会会议，每半年至少举行一次；每年的第一次会议，应当不迟于三月底举行。
>
> 会议召开的日期由主席团决定，并予以公布。遇有特殊情况，主席团可以决定适当提前或者推迟召开会议。提前或者推迟召开会议的日期未能在当次会议上决定的，主席团可以另行决定，并予以公布。
>
> 主席团认为必要，或者经过五分之一以上代表提议，可以临时召集本级人民代表大会会议。
>
> 乡、民族乡、镇人民代表大会会议，必须有三分之二以上代表出席，始得举行。

[第 14 条 · 第三款、第四款 · 查看 Lean 形式化](北京市乡、民族乡、镇人民代表大会工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分别检验临时召集的事由和举行会议的最低出席人数。 -/
def temporaryConvocationAllowed (bureauDeemsNecessary : Bool) (total proposing : Nat) : Prop :=
  bureauDeemsNecessary = true ∨ total ≤ 5 * proposing

def meetingQuorum (total attending : Nat) : Prop :=
  2 * total ≤ 3 * attending

theorem proposalThresholdSuffices (total proposing : Nat)
    (enough : total ≤ 5 * proposing) :
    temporaryConvocationAllowed false total proposing :=
  Or.inr enough

example : temporaryConvocationAllowed false 30 6 := by
  unfold temporaryConvocationAllowed
  decide
example : ¬ temporaryConvocationAllowed false 30 5 := by
  unfold temporaryConvocationAllowed
  decide
example : meetingQuorum 30 20 := by
  unfold meetingQuorum
  decide
example : ¬ meetingQuorum 30 19 := by
  unfold meetingQuorum
  decide
```

</details>

> 第十七条　乡、民族乡、镇人民代表大会会议召开三日前，主席团将会议时间和主要事项通知代表，并至少提前一日将会议文件送交代表。临时召集的会议，不受上述时间规定限制。

[第 17 条 · 全文 · 查看 Lean 形式化](北京市乡、民族乡、镇人民代表大会工作条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入通知和送交文件各自提前的天数，仅检验本条时限。 -/
def meetingLeadTimesMet (temporary : Bool) (noticeDays documentDays : Nat) : Prop :=
  temporary = true ∨ (3 ≤ noticeDays ∧ 1 ≤ documentDays)

theorem temporaryMeetingExemptFromLeadTimes (noticeDays documentDays : Nat) :
    meetingLeadTimesMet true noticeDays documentDays :=
  Or.inl rfl

example : meetingLeadTimesMet false 3 1 := by
  unfold meetingLeadTimesMet
  decide
example : ¬ meetingLeadTimesMet false 2 1 := by
  unfold meetingLeadTimesMet
  decide
example : ¬ meetingLeadTimesMet false 3 0 := by
  unfold meetingLeadTimesMet
  decide
example : meetingLeadTimesMet true 0 0 := by
  unfold meetingLeadTimesMet
  decide
```

</details>

> 第二十三条　乡、民族乡、镇人民代表大会进行选举和通过决议、决定，以全体代表的过半数通过，选举和表决结果由会议主持人当场宣布。

[第 23 条 · 多数门槛 · 查看 Lean 形式化](北京市乡、民族乡、镇人民代表大会工作条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- total 是全体代表人数，输入已核定的赞成票数。 -/
def resolutionPassesThreshold (total votes : Nat) : Prop :=
  total < 2 * votes

theorem exactlyHalfDoesNotPass (votes : Nat) :
    ¬ resolutionPassesThreshold (2 * votes) votes := by
  simp [resolutionPassesThreshold]

example : resolutionPassesThreshold 30 16 := by
  unfold resolutionPassesThreshold
  decide
example : ¬ resolutionPassesThreshold 30 15 := by
  unfold resolutionPassesThreshold
  decide
```

</details>

> 第三十二条　补选乡、民族乡、镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长，应当召开人民代表大会会议。补选时，候选人数可以多于应选人数，也可以同应选人数相等。选举办法由本级人民代表大会决定。

[第 32 条 · 第一句、第二句 · 查看 Lean 形式化](北京市乡、民族乡、镇人民代表大会工作条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 用于本条列举职务的补选，检验是否召开会议及候选人是否足额。 -/
def officeByElectionConditions (meetingHeld : Bool) (seats candidates : Nat) : Prop :=
  meetingHeld = true ∧ seats ≤ candidates

theorem officeByElectionRequiresMeeting (meetingHeld : Bool) (seats candidates : Nat)
    (conditions : officeByElectionConditions meetingHeld seats candidates) :
    meetingHeld = true :=
  conditions.1

example : officeByElectionConditions true 2 2 := by
  unfold officeByElectionConditions
  decide
example : officeByElectionConditions true 2 3 := by
  unfold officeByElectionConditions
  decide
example : ¬ officeByElectionConditions false 2 2 := by
  unfold officeByElectionConditions
  decide
example : ¬ officeByElectionConditions true 2 1 := by
  unfold officeByElectionConditions
  decide
```

</details>

### [北京市乡村振兴促进条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422)

2024年5月31日通过，2024年7月1日起施行。

> 第五十一条　村规民约应当弘扬社会主义核心价值观，倡导孝老爱亲、尊重妇女、关爱儿童、扶弱济困、勤俭节约、和谐邻里、诚实守信、健康卫生等文明风尚。
>
> 村规民约不得与宪法、法律法规和国家政策相抵触，不得有侵犯村民人身权利、民主权利和合法财产权利的内容。

[第 51 条 · 第二款 · 查看 Lean 形式化](北京市乡村振兴促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第二款的禁止性要求，第一款的倡导性内容不在此定义中。
@[reducible]
def meetsProhibitions (conflictsWithHigherNorms infringesPersonalRights
    infringesDemocraticRights infringesLawfulPropertyRights : Bool) : Prop :=
  conflictsWithHigherNorms = false ∧ infringesPersonalRights = false ∧
    infringesDemocraticRights = false ∧ infringesLawfulPropertyRights = false

theorem villageConventionProtectsDemocraticRights {conflict personal democratic property : Bool}
    (h : meetsProhibitions conflict personal democratic property) : democratic = false :=
  h.2.2.1

example : meetsProhibitions false false false false := by decide
example : ¬ meetsProhibitions false false true false := by decide
example : ¬ meetsProhibitions true false false false := by decide
```

</details>

### [北京市人口与计划生育条例](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523)

国家库镜像公布日 2021-11-26，施行日 2021-11-26。

> 第三十九条　托育机构违反托育服务相关标准和规范的，由卫生健康部门责令改正，给予警告；拒不改正的，处五千元以上五万元以下的罚款；情节严重的，责令停止托育服务，并处五万元以上十万元以下的罚款。

[第 39 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市人口与计划生育条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下的罚款」、2 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount39 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 499999, amount39 1 500000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide
example : (amount39 2 4999999, amount39 2 5000000, amount39 2 10000000, amount39 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市人大常委会组成人员守则](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8)

1993年9月16日通过，自通过之日起施行。

> 第一条　常委会组成人员要努力学习建设有中国特色社会主义的理论，学习宪法、有关的法律、法规和国家的方针政策，掌握行使职权所必备的知识。

[第 1 条 · 组成人员学习职责 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 组成人员学习职责。分别记录理论学习、宪法法律法规和方针政策学习、履职知识掌握 -/
def memberStudyRequirements (theoryStudied legalAndPolicyMaterialsStudied knowledgeAcquired : Bool) : Bool :=
  theoryStudied && legalAndPolicyMaterialsStudied && knowledgeAcquired

theorem memberStudyRequirementsRequiresKnowledgeAcquired (theoryStudied legalAndPolicyMaterialsStudied : Bool) :
    memberStudyRequirements theoryStudied legalAndPolicyMaterialsStudied false = false := by
  simp [memberStudyRequirements]

example : memberStudyRequirements true true true = true := by decide
example : memberStudyRequirements true true false = false := by decide
```

</details>

> 第二条　常委会组成人员在行使职权中，要遵循以下指导思想：坚持建设有中国特色社会主义的理论和党的基本路线，围绕经济建设这个中心，推进社会主义民主和法制建设，巩固和发展安定团结的政治局面，促进社会主义精神文明建设，保证首都改革开放和社会主义现代化建设的顺利进行。

[第 2 条 · 履职指导思想 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 履职指导思想。分别记录条文列出的履职指导方向 -/
def memberGuidingPrinciples (theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress capitalReformAndModernization : Bool) : Bool :=
  theoryAndBasicLine && economicDevelopment && democracyAndLegalSystem && politicalUnity && culturalProgress && capitalReformAndModernization

theorem memberGuidingPrinciplesRequiresCapitalReformAndModernization (theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress : Bool) :
    memberGuidingPrinciples theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress false = false := by
  simp [memberGuidingPrinciples]

example : memberGuidingPrinciples true true true true true true = true := by decide
example : memberGuidingPrinciples true true true true true false = false := by decide
```

</details>

> 第三条　常委会组成人员要根据常委会每年度各次会议的预定日期，妥善安排工作，社会活动和能够自主安排的工作，在时间上要服从常委会会议的需要。
> 驻会的组成人员要集中精力从事常委会的工作。

[第 3 条 · 会议日程优先及驻会职责 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 会议日程优先及驻会职责。社会活动和可自主安排的工作受会议时间优先约束；驻会成员应集中精力从事常委会工作 -/
def committeeScheduleOk (arrangedAroundPlannedMeetings socialActivity discretionaryWork
    meetingConflict yielded resident focusesOnCommittee : Bool) : Bool :=
  arrangedAroundPlannedMeetings &&
    (!(meetingConflict && (socialActivity || discretionaryWork)) || yielded) &&
    (!resident || focusesOnCommittee)

theorem conflictingDiscretionaryWorkMustYield (planned social resident focus : Bool) :
    committeeScheduleOk planned social true true false resident focus = false := by
  simp [committeeScheduleOk]

example : committeeScheduleOk true false true true true false false = true := by decide
example : committeeScheduleOk true false false false false true false = false := by decide
```

</details>

> 第九条　常委会组成人员要积极参加常委会组织的检查法律、法规和决议、决定执行情况的活动。

[第 9 条 · 执法检查活动参与职责 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 执法检查活动参与职责。参加常委会组织的法律法规或决议决定执行情况检查，且要求积极参与 -/
def mustActivelyParticipate (committeeOrganized statuteImplementation decisionImplementation : Bool) :
    Bool :=
  committeeOrganized && (statuteImplementation || decisionImplementation)

theorem statuteInspectionTriggersParticipation (decisionImplementation : Bool) :
    mustActivelyParticipate true true decisionImplementation = true := by
  simp [mustActivelyParticipate]

example : mustActivelyParticipate true false true = true := by decide
example : mustActivelyParticipate false true true = false := by decide
```

</details>

> 第十一条　常委会组成人员要清正廉洁，克己奉公，勇于向腐败现象作斗争。

[第 11 条 · 廉洁履职 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 廉洁履职。廉洁、克己奉公与勇于反腐分别列入履职要求 -/
def memberIntegrityRequirements (integrity publicService opposesCorruption : Bool) : Bool :=
  integrity && publicService && opposesCorruption

theorem memberIntegrityRequirementsRequiresOpposesCorruption (integrity publicService : Bool) :
    memberIntegrityRequirements integrity publicService false = false := by
  simp [memberIntegrityRequirements]

example : memberIntegrityRequirements true true true = true := by decide
example : memberIntegrityRequirements true true false = false := by decide
```

</details>

> 第十三条
> 常委会组成人员严重违反本守则的，应当向主任会议或常委会会议作出检查。

[第 13 条 · 全文 · 查看 Lean 形式化](北京市人大常委会组成人员守则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断常委会组成人员依本条作出检查的义务。
@[reducible]
def reviewDutyMet (seriousViolation reportedToChairMeeting reportedToStandingCommittee : Bool) : Prop :=
  seriousViolation = false ∨ reportedToChairMeeting = true ∨ reportedToStandingCommittee = true

theorem seriousViolationRequiresReview (chair standing : Bool) :
    reviewDutyMet true chair standing ↔ chair = true ∨ standing = true := by
  simp [reviewDutyMet]

example : reviewDutyMet true false true := by decide
example : reviewDutyMet false false false := by decide
example : ¬ reviewDutyMet true false false := by decide
```

</details>

### [北京市人民代表大会代表建议、批评和意见办理条例](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1)

国家库镜像公布日 2026-07-31，施行日 2026-07-31。

> 第二十五条　代表应当自收到答复意见之日起十五个工作日内，书面反馈对建议、批评和意见办理工作的意见。因特殊原因不能及时反馈的，应当说明情况。

[第 25 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市人民代表大会代表建议、批评和意见办理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到答复意见之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft25 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue25 (elapsed : Nat) :
    ((∃ r : Int, daysLeft25 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft25] <;> omega

example : (daysLeft25 1 true 14, daysLeft25 1 true 15, daysLeft25 1 true 16, daysLeft25 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市人民代表大会代表视察办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30)

2007年10月30日修订。

> 第三条　市人民代表大会常务委员会（以下简称市人大常委会）在市人民代表大会召开之前，应当组织或者委托区、县人大常委会组织代表就市人民代表大会及其常务委员会决议、决定的贯彻落实情况，本市国民经济和社会发展计划、预算的执行情况，以及人民群众普遍关心的问题进行集中视察。
>
> 集中视察应当制定视察方案，确定视察内容时应当听取代表和有关方面的意见。视察方案经市人大常委会主任会议同意后实施。

[第 3 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会代表视察办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第二款的方案程序，意见须在确定视察内容时听取，同意须先于实施。
@[reducible]
def «集中视察方案程序» («已制定方案» «已听取代表意见» «已听取有关方面意见» «主任会议事先同意» : Bool) : Prop :=
  «已制定方案» = true ∧ «已听取代表意见» = true ∧
    «已听取有关方面意见» = true ∧ «主任会议事先同意» = true

theorem «集中视察方案实施需经同意» («同意» : Bool) :
    «集中视察方案程序» true true true «同意» ↔ «同意» = true := by
  simp [«集中视察方案程序»]

example : «集中视察方案程序» true true true true := by decide
example : ¬ «集中视察方案程序» true true true false := by decide
example : ¬ «集中视察方案程序» true true false true := by decide
```

</details>

> 第十条　代表参加市人大常委会统一安排的视察，可以就视察中发现的重大问题，向市人大常委会有关工作机构书面提出约见本级或者下级有关国家机关负责人。
>
> 市人大常委会有关工作机构接到代表提出的约见要求后，应当及时同有关国家机关联系，并作出安排。
>
> 被约见的有关国家机关负责人或者其委托的负责人员应当听取代表的建议、批评和意见，给予必要的说明和回答。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会代表视察办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只建模第一款。书面请求须向市人大常委会有关工作机构提出，
-- 拟约见对象须为本级或者下级有关国家机关负责人。
@[reducible]
def «可提出约见» («统一安排视察» «视察中发现重大问题» «书面请求符合上述要求» : Bool) : Prop :=
  «统一安排视察» = true ∧ «视察中发现重大问题» = true ∧ «书面请求符合上述要求» = true

theorem «书面约见适用统一安排视察中的重大问题» («统一安排» «重大问题» : Bool) :
    «可提出约见» «统一安排» «重大问题» true ↔
      «统一安排» = true ∧ «重大问题» = true := by
  simp [«可提出约见»]

example : «可提出约见» true true true := by decide
example : ¬ «可提出约见» false true true := by decide
example : ¬ «可提出约见» true false true := by decide
example : ¬ «可提出约见» true true false := by decide
```

</details>

### [北京市人民代表大会常务委员会任免国家机关工作人员条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7)

国家库镜像公布日 2023-07-28，施行日 2023-07-28。

> 第二十一条　市人大常委会通过本市国家机关工作人员的任免后，应当自通过之日起三日内发文通知有关机关，并在市人大常委会公报上予以公告。
> 市人大常委会代理主任，市人民代表大会专门委员会副主任委员、委员，市人大常委会代表资格审查委员会主任委员、副主任委员和委员，市人大常委会副秘书长和各工作机构的主任，市人民政府代理市长、副市长和秘书长，市人民政府组成部门的局长、主任，市监察委员会代理主任、副主任、委员，市高级人民法院代理院长、副院长和市各中级人民法院、北京知识产权法院、北京金融法院、北京互联网法院的院长、副院长，市人民检察院代理检察长、副检察长和市人民检察院各分院检察长、副检察长，以上人员的任免案在市人大常委会会议通过后，即通过本市新闻媒体予以公布。

[第 21 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自通过之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft21 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue21 (elapsed : Nat) :
    ((∃ r : Int, daysLeft21 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft21] <;> omega

example : (daysLeft21 1 false 2, daysLeft21 1 false 3, daysLeft21 1 false 4, daysLeft21 1 true 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市人民代表大会常务委员会讨论、决定重大事项的规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b)

2017年12月1日通过。

> 第六条　市人大常委会主任会议、市人民政府、市人民代表大会各专门委员会以及市人大常委会组成人员5人以上联名，可以提出需要由市人大常委会作出决议、决定的重大事项的议案。
>
> 市人大常委会主任会议、市人民政府、市高级人民法院、市人民检察院、市人民代表大会各专门委员会可以向市人大常委会提出有关重大事项的报告。

[第 6 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第六条列举的提出主体，议案须为需要常委会作出决议、决定的重大事项。
inductive Submitter where
  | chairsMeeting | government | specialCommittee | members (count : Nat)
  | highCourt | procuratorate

@[reducible]
def maySubmitMotion : Submitter → Prop
  | .chairsMeeting | .government | .specialCommittee => True
  | .members count => 5 ≤ count
  | .highCourt | .procuratorate => False

@[reducible]
def maySubmitReport : Submitter → Prop
  | .members _ => False
  | _ => True

theorem courtsAndProcuratorateMayReport :
    maySubmitReport .highCourt ∧ maySubmitReport .procuratorate ∧
    ¬ maySubmitMotion .highCourt ∧ ¬ maySubmitMotion .procuratorate := by decide

example : maySubmitMotion (.members 5) := by decide
example : ¬ maySubmitMotion (.members 4) := by decide
example : ¬ maySubmitReport (.members 5) := by decide
```

</details>

> 第九条　提请市人大常委会讨论、决定的重大事项议案或者报告，应当真实、准确，包括以下主要内容：
>
> （一）该重大事项的基本情况和需要解决的问题；
>
> （二）该重大事项的法律、法规和政策依据；
>
> （三）该重大事项的决策方案及必要性、可行性说明；
> （四）与该重大事项有关的其他资料。
>
> 列为市人大常委会会议议题的重大事项，应当在会议举行的二十日前向市人大常委会报送议案或者报告。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L41)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已列为常委会会议议题的重大事项，仅审查报送期限。
@[reducible]
def submittedInTime (daysBeforeMeeting : Nat) : Prop := 20 ≤ daysBeforeMeeting

theorem submissionAtTwentyDayBoundary :
    submittedInTime 20 ∧ ¬ submittedInTime 19 := by decide

example : submittedInTime 25 := by decide
example : ¬ submittedInTime 0 := by decide
```

</details>

> 第十一条　市人大常委会主任会议决定提请市人大常委会讨论、决定的重大事项议题，市人大常委会应当在三个月内予以讨论、决定；对于情况紧急的重大事项，市人大常委会应当及时讨论、决定。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于主任会议决定提请常委会讨论、决定的议题。
-- withinThreeMonths 按日期计算，urgentTimeliness 由个案判断。
@[reducible]
def handlingMeetsDeadline (urgent withinThreeMonths urgentTimeliness : Bool) : Prop :=
  if urgent then urgentTimeliness = true else withinThreeMonths = true

theorem urgentMatterRequiresPromptHandling (withinThreeMonths urgentTimeliness : Bool) :
    handlingMeetsDeadline true withinThreeMonths urgentTimeliness ↔
      urgentTimeliness = true := by
  rfl

example : handlingMeetsDeadline false true false := by decide
example : ¬ handlingMeetsDeadline false false true := by decide
example : ¬ handlingMeetsDeadline true true false := by decide
```

</details>

> 第十六条　对于讨论中的重要分歧意见，或者涉及重大体制和重大政策调整的决议、决定草案，应当通过市人大常委会党组及时向中共北京市委报告。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L83)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- adjustmentDraft 表示属于原文“涉及重大体制和重大政策调整”的决议、决定草案。
@[reducible]
def mustReportViaPartyGroup (importantDisagreement adjustmentDraft : Bool) : Prop :=
  importantDisagreement = true ∨ adjustmentDraft = true

theorem eitherTriggerRequiresPartyReport :
    mustReportViaPartyGroup true false ∧ mustReportViaPartyGroup false true := by decide

example : mustReportViaPartyGroup true true := by decide
example : ¬ mustReportViaPartyGroup false false := by decide
```

</details>

> 第十八条　市人大常委会作出的决议、决定或者提出的审议意见，有关国家机关应当执行、办理，并在规定的时间内向市人大常委会报告执行、办理情况。不能在规定时间内报告的，经市人大常委会主任会议同意，可以分阶段报告。

[第 18 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断有关国家机关适用分阶段报告安排的条件。
@[reducible]
def mayReportInStages (unableToReportOnTime chairsMeetingConsent : Bool) : Prop :=
  unableToReportOnTime = true ∧ chairsMeetingConsent = true

theorem stagedReportNeedsConsentWhenDeadlineCannotBeMet (consent : Bool) :
    mayReportInStages true consent ↔ consent = true := by
  simp [mayReportInStages]

example : mayReportInStages true true := by decide
example : ¬ mayReportInStages true false := by decide
example : ¬ mayReportInStages false true := by decide
```

</details>

### [北京市人民代表大会常务委员会议事规则](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9)

2022年11月25日修订并施行。

> 第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
> 常务委员会组成人员应当按时出席常务委员会会议，因健康或者特殊原因不能出席常务委员会会议的，应当按规定请假。
> 遇有特殊情况，经市人民代表大会常务委员会主任会议（以下简称主任会议）决定，常务委员会组成人员可以通过网络视频方式出席会议。

[第 6 条 · 第一款、第三款 · 查看 Lean 形式化](北京市人民代表大会常务委员会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 出席者按现场与视频去重计数，二者之和须在全体组成人员人数以内。 -/
def standingQuorum (total inPerson byVideo : Nat)
    (specialCircumstances videoAuthorized : Bool) : Prop :=
  inPerson + byVideo ≤ total ∧
    total < 2 * (inPerson + if specialCircumstances && videoAuthorized then byVideo else 0)

theorem videoAttendanceRequiresAuthorization (total inPerson byVideo : Nat) (special : Bool) :
    standingQuorum total inPerson byVideo special false ↔
      inPerson + byVideo ≤ total ∧ total < 2 * inPerson := by
  simp [standingQuorum]

example : standingQuorum 60 30 1 true true := by simp [standingQuorum]
example : ¬ standingQuorum 60 30 1 true false := by simp [standingQuorum]
example : ¬ standingQuorum 60 30 1 false true := by simp [standingQuorum]
```

</details>

> 第八条　常务委员会举行会议，应当在会议举行七日前，将开会日期、建议会议讨论的主要事项通知常务委员会组成人员和列席会议的人员，同时将准备审议的主要文件发给常务委员会组成人员。
> 临时召集的会议不适用前款规定。

[第 8 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会议事规则.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- daysAhead 为发出通知时距举行会议的日数。通知须覆盖组成人员及列席人员。 -/
def standingNoticeCompliant (extraordinary : Bool) (daysAhead : Nat)
    (dateAndMainItemsNotified documentsSentAtSameTime : Bool) : Prop :=
  extraordinary = true ∨
    (7 ≤ daysAhead ∧ dateAndMainItemsNotified = true ∧ documentsSentAtSameTime = true)

theorem regularNoticeConditions (daysAhead : Nat) (notified documents : Bool) :
    standingNoticeCompliant false daysAhead notified documents ↔
      7 ≤ daysAhead ∧ notified = true ∧ documents = true := by
  simp [standingNoticeCompliant]

example : standingNoticeCompliant false 7 true true := by simp [standingNoticeCompliant]
example : ¬ standingNoticeCompliant false 6 true true := by simp [standingNoticeCompliant]
example : ¬ standingNoticeCompliant false 7 true false := by simp [standingNoticeCompliant]
example : standingNoticeCompliant true 0 false false := by simp [standingNoticeCompliant]
```

</details>

> 第二十三条　主任会议、市人民代表大会各专门委员会、提议案的机关或者常务委员会组成人员五人以上联名，可以对拟提请常务委员会全体会议表决的议案提出修正案。
> 修正案应当采用书面形式，在议案交付表决至少一日前提出，并附有修正案草案。

[第 23 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会常务委员会议事规则.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive AmendmentProposer where
  | councilOfChairs
  | specialCommittee
  | originalProposingBody
  | members (signers : Nat)

/- 议案已拟提请常务委员会全体会议表决，signers 只计组成人员。 -/
def amendmentSubmissionValid (proposer : AmendmentProposer) (daysAhead : Nat)
    (written draftAttached : Bool) : Prop :=
  (match proposer with
    | .councilOfChairs | .specialCommittee | .originalProposingBody => True
    | .members signers => 5 ≤ signers) ∧
  1 ≤ daysAhead ∧ written = true ∧ draftAttached = true

theorem fourMembersCannotAmend :
    ¬ amendmentSubmissionValid (.members 4) 1 true true := by simp [amendmentSubmissionValid]

example : amendmentSubmissionValid (.members 5) 1 true true := by simp [amendmentSubmissionValid]
example : amendmentSubmissionValid .specialCommittee 1 true true := by simp [amendmentSubmissionValid]
example : ¬ amendmentSubmissionValid .councilOfChairs 0 true true := by simp [amendmentSubmissionValid]
example : ¬ amendmentSubmissionValid .originalProposingBody 1 true false := by simp [amendmentSubmissionValid]
```

</details>

> 第四十条　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以向主任会议提出由受质询机关再作答复的要求。必要时，常务委员会可以作出决议，由受质询机关执行。

[第 40 条 · 第一句 · 查看 Lean 形式化](北京市人民代表大会常务委员会议事规则.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以原质询案的全体提出者为分母，只计算其中对答复不满意的人数。 -/
def mayRequestAnotherAnswer (originalProposers dissatisfied : Nat) : Prop :=
  dissatisfied ≤ originalProposers ∧ originalProposers < 2 * dissatisfied

theorem halfOfProposersCannotRequestAnotherAnswer (half : Nat) :
    ¬ mayRequestAnotherAnswer (2 * half) half := by
  simp [mayRequestAnotherAnswer]

example : mayRequestAnotherAnswer 6 4 := by simp [mayRequestAnotherAnswer]
example : ¬ mayRequestAnotherAnswer 6 3 := by simp [mayRequestAnotherAnswer]
```

</details>

> 第四十五条　常务委员会会议表决议案和决议，由常务委员会以全体组成人员的过半数通过。
> 表决结果由会议主持人当场宣布。
> 出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。

[第 45 条 · 第一款 · 查看 Lean 形式化](北京市人民代表大会常务委员会议事规则.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于本条所定的议案和决议表决票数门槛。法规案的专门程序见第二十条。 -/
def standingMotionPasses (total yesVotes : Nat) : Prop :=
  yesVotes ≤ total ∧ total < 2 * yesVotes

theorem votesAtOrBelowHalfDoNotPass (total yesVotes : Nat)
    (insufficient : 2 * yesVotes ≤ total) :
    ¬ standingMotionPasses total yesVotes := by
  unfold standingMotionPasses
  omega

example : standingMotionPasses 60 31 := by simp [standingMotionPasses]
example : ¬ standingMotionPasses 60 30 := by simp [standingMotionPasses]
```

</details>

### [北京市人民代表大会常务委员会财政经济工作监督办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688)

国家库镜像公布日 2026-07-31，施行日 2026-09-01。

> 第五十七条　市财政部门应当自市级决算批准之日起二十日内，批复市级各预算单位的部门决算；自批复市级部门决算后三十日内，将批复情况抄送财政经济工作机构（预算工作委员会）。
> 市财政等部门应当在市级决算批准后，依法及时公开市级决算、部门及所属二级单位决算。

[第 57 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市人民代表大会常务委员会财政经济工作监督办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自市级决算批准之日起二十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft57 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (20 - (elapsed : Int))
  | _, _ => none

theorem notOverdue57 (elapsed : Nat) :
    ((∃ r : Int, daysLeft57 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 20) := by
  all_goals simp [daysLeft57] <;> omega

example : (daysLeft57 1 false 19, daysLeft57 1 false 20, daysLeft57 1 false 21, daysLeft57 1 true 20) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市人民代表大会议事规则](https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de)

2022年1月10日修订并施行。

> 第五条　市人民代表大会会议每年至少举行一次。有五分之一以上的市人民代表大会代表提议，可以临时召集市人民代表大会会议。

[第 5 条 · 第二句 · 查看 Lean 形式化](北京市人民代表大会议事规则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- total 为全体代表人数，proposers 为提出临时召集的代表人数。 -/
def extraordinaryProposalThreshold (total proposers : Nat) : Prop :=
  0 < total ∧ proposers ≤ total ∧ total ≤ 5 * proposers

theorem oneFifthSuffices (total proposers : Nat)
    (positive : 0 < total) (exactFifth : total = 5 * proposers) :
    extraordinaryProposalThreshold total proposers := by
  unfold extraordinaryProposalThreshold
  omega

example : extraordinaryProposalThreshold 100 20 := by simp [extraordinaryProposalThreshold]
example : ¬ extraordinaryProposalThreshold 101 20 := by simp [extraordinaryProposalThreshold]
```

</details>

> 第七条　市人民代表大会会议有三分之二以上的市人民代表大会代表出席，始得举行。

[第 7 条 · 全文 · 查看 Lean 形式化](北京市人民代表大会议事规则.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- total 为全体代表人数，present 为出席代表人数。 -/
def assemblyQuorum (total present : Nat) : Prop :=
  0 < total ∧ present ≤ total ∧ 2 * total ≤ 3 * present

theorem exactTwoThirdsFormsQuorum (groups : Nat) (positive : 0 < groups) :
    assemblyQuorum (3 * groups) (2 * groups) := by
  unfold assemblyQuorum
  omega

example : assemblyQuorum 101 68 := by simp [assemblyQuorum]
example : ¬ assemblyQuorum 101 67 := by simp [assemblyQuorum]
```

</details>

> 第五十三条　市人民代表大会举行会议的时候，代表十人以上联名可以书面提出对市人民政府和它所属各工作部门、市监察委员会、市高级人民法院、市人民检察院的质询案。
>
> 质询案必须写明质询对象、质询的问题和内容。

[第 53 条 · 第一款、第二款 · 查看 Lean 形式化](北京市人民代表大会议事规则.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于大会举行会议期间向本条所列机关提出的质询案。 -/
def writtenInquiryComplete (signers : Nat) (written targetNamed questionStated
    contentStated : Bool) : Prop :=
  10 ≤ signers ∧ written = true ∧ targetNamed = true ∧ questionStated = true ∧
    contentStated = true

theorem nineSignaturesInsufficient :
    ¬ writtenInquiryComplete 9 true true true true := by simp [writtenInquiryComplete]

example : writtenInquiryComplete 10 true true true true := by simp [writtenInquiryComplete]
example : ¬ writtenInquiryComplete 10 true true true false := by simp [writtenInquiryComplete]
```

</details>

> 第五十六条　主席团或者十分之一以上代表书面联名，可以向市人民代表大会提议组织关于特定问题的调查委员会，由主席团提请全体会议决定。
>
> 调查委员会由主任委员、副主任委员和委员组成，由主席团在代表中提名，提请市人民代表大会全体会议通过。

[第 56 条 · 第一款 · 查看 Lean 形式化](北京市人民代表大会议事规则.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive InvestigationProposer where
  | presidium
  | representatives (signers : Nat) (written : Bool)

/- 本定义只判断向大会提议组织调查委员会的资格。 -/
def mayProposeInvestigation (total : Nat) (proposer : InvestigationProposer) : Prop :=
  match proposer with
  | .presidium => True
  | .representatives signers written =>
    0 < total ∧ signers ≤ total ∧ total ≤ 10 * signers ∧ written = true

theorem presidiumMayProposeInvestigation (total : Nat) :
    mayProposeInvestigation total .presidium := by
  trivial

example : mayProposeInvestigation 101 (.representatives 11 true) := by simp [mayProposeInvestigation]
example : ¬ mayProposeInvestigation 101 (.representatives 10 true) := by simp [mayProposeInvestigation]
example : ¬ mayProposeInvestigation 100 (.representatives 10 false) := by simp [mayProposeInvestigation]
```

</details>

> 第六十三条　市人民代表大会表决议案，由全体代表的过半数通过。表决结果由会议主持人当场宣布。
>
> 会议表决采取无记名按表决器方式。如遇到表决器无法使用的情况，采取无记名投票方式、举手方式或者其他方式。具体表决方式由主席团决定。

[第 63 条 · 第一款第一句 · 查看 Lean 形式化](北京市人民代表大会议事规则.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- total 为全体代表人数，yesVotes 为赞成票数。本定义只判断议案票数门槛。 -/
def assemblyMotionPasses (total yesVotes : Nat) : Prop :=
  yesVotes ≤ total ∧ total < 2 * yesVotes

theorem exactHalfCannotPass (half : Nat) :
    ¬ assemblyMotionPasses (2 * half) half := by
  simp [assemblyMotionPasses]

example : assemblyMotionPasses 100 51 := by simp [assemblyMotionPasses]
example : ¬ assemblyMotionPasses 100 50 := by simp [assemblyMotionPasses]
```

</details>

### [北京市人民防空条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42)

2002年3月29日通过，2002年5月1日起施行。

> 第四条 市和区、县人民政府应当将负担的人民防空经费列入同级财政预算。
>
> 有关单位应当按照国家和本市的规定负担人民防空费用。

[第 4 条 · 全文 · 查看 Lean 形式化](北京市人民防空条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模市和区、县人民政府将自身负担的经费列入同级财政预算的要求。
@[reducible]
def meetsBudgetDuty (governmentBearsExpense inSameLevelBudget : Bool) : Prop :=
  governmentBearsExpense = true → inSameLevelBudget = true

theorem requiredExpenseNeedsSameLevelBudget (budgeted : Bool) :
    meetsBudgetDuty true budgeted ↔ budgeted = true := by
  simp [meetsBudgetDuty]

example : meetsBudgetDuty true true := by decide
example : ¬ meetsBudgetDuty true false := by decide
example : meetsBudgetDuty false false := by decide
```

</details>

> 第二十五条　人民防空主管部门依法收取的人民防空工程易地建设、维护等费用应当纳入财政预算，专款专用，不得挪用和挤占，并接受同级财政、审计部门的监督、检查。

[第 25 条 · 依法收取的工程相关费用财政管理 · 查看 Lean 形式化](北京市人民防空条例.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法收取的工程相关费用财政管理。纳入财政预算、专用、不得挪用挤占并接受同级财政和审计监督检查 -/
def civilDefenseFeesFiscalCompliance (budgeted earmarked noDiversion noEncroachment fiscalOversight auditOversight : Bool) : Bool :=
  budgeted && earmarked && noDiversion && noEncroachment && fiscalOversight && auditOversight

theorem civilDefenseFeesFiscalComplianceRequiresAuditOversight (budgeted earmarked noDiversion noEncroachment fiscalOversight : Bool) :
    civilDefenseFeesFiscalCompliance budgeted earmarked noDiversion noEncroachment fiscalOversight false = false := by
  simp [civilDefenseFeesFiscalCompliance]

example : civilDefenseFeesFiscalCompliance true true true true true true = true := by decide
example : civilDefenseFeesFiscalCompliance true true true true true false = false := by decide
```

</details>

> 第四十九条　人民防空主管部门的工作人员有下列行为之一，构成犯罪的，依法追究刑事责任；尚未构成犯罪的，依法给予行政处分；有违法所得的，没收违法所得：
> （一）贪污、挪用、挤占人民防空工程易地建设、维护等费用的；
> （二）不按规定履行审批和监督管理职责，致使人民防空工程、人民防空通信和警报设施出现重大损毁，丧失防空效能的；
> （三）其他玩忽职守、滥用职权、徇私舞弊的。

[第 49 条 · 第一项和第三项的责任分流 · 查看 Lean 形式化](北京市人民防空条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一项和第三项的责任分流。在已确定实施第一项或第三项所列行为时，依是否构成犯罪区分处理，有违法所得须没收 -/
inductive StaffMisconductResponse where
  | criminalLiability
  | administrativeDiscipline
  deriving DecidableEq

def staffMisconductResponse (crime unlawfulProceeds : Bool) : StaffMisconductResponse × Bool :=
  (if crime then .criminalLiability else .administrativeDiscipline, unlawfulProceeds)

theorem unlawfulProceedsConfiscated (crime : Bool) :
    (staffMisconductResponse crime true).2 = true := rfl

example : staffMisconductResponse true false = (.criminalLiability, false) := by decide
example : staffMisconductResponse false true = (.administrativeDiscipline, true) := by decide
```

</details>

### [北京市优化营商环境条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed)

国家库镜像公布日 2024-11-29，施行日 2024-11-29。

> 第四十七条　供电企业应当保障供电设施的正常、稳定运行，确保供电质量符合国家规定。市城市管理部门应当加强对供电企业年供电可靠率的监督，对年供电可靠率低于国家规定的，责令改正；拒不改正的，处五万元以上五十万元以下罚款。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市优化营商环境条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 50000000, amount47 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市住房租赁条例](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa)

2022年5月25日北京市第十五届人民代表大会常务委员会第三十九次会议通过。

> 第十五条　出租人应当自住房租赁合同订立之日起三十日内按照规定到租赁住房所在地的区住房和城乡建设或者房屋主管部门办理住房租赁登记备案；登记备案内容发生变更的，出租人应当自变更之日起三十日内办理变更手续。
> 出租人应当自住房租赁合同订立之日起三个工作日内，到住房所在地的流动人口基层管理服务机构或者通过公安机关指定的信息系统办理出租登记，填报租赁住房信息和出租人、承租人以及其他实际居住人员信息等内容；居住人员发生变更的，出租人应当自变更之日起二个工作日内办理变更登记手续。

[第 15 条 · 第一款及第二款的时限 · 查看 Lean 形式化](北京市住房租赁条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十五条规定的四项手续。线上签约的另行出租登记豁免见第十七条。 -/
inductive FilingEvent where
  | contractFiling
  | filingChange
  | initialRentalRegistration
  | residentChange

/-- 前两项以日计，后两项以工作日计。各自从条文规定的事件起算。 -/
def filingDeadline (event : FilingEvent) : Nat :=
  match event with
  | .contractFiling | .filingChange => 30
  | .initialRentalRegistration => 3
  | .residentChange => 2

def withinFilingDeadline (event : FilingEvent) (elapsed : Nat) : Prop :=
  elapsed ≤ filingDeadline event

theorem thirdWorkingDayDistinguishesRegistrations :
    withinFilingDeadline .initialRentalRegistration 3 ∧
    ¬ withinFilingDeadline .residentChange 3 := by
  simp [withinFilingDeadline, filingDeadline]

example : withinFilingDeadline .residentChange 2 := by
  simp [withinFilingDeadline, filingDeadline]
example : withinFilingDeadline .contractFiling 30 ∧
    ¬ withinFilingDeadline .filingChange 31 := by
  simp [withinFilingDeadline, filingDeadline]
```

</details>

> 第十七条　鼓励出租人、承租人通过市住房和城乡建设部门建立的住房租赁管理服务平台完成住房租赁合同在线签约，自动提交登记备案。通过平台完成在线签约的，平台将签约信息同步向公安机关共享，出租人不需要另行办理出租登记。

[第 17 条 · 第二句 · 查看 Lean 形式化](北京市住房租赁条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 对第十五条初次出租登记义务适用第十七条豁免。完成指定平台在线签约触发豁免。 -/
def separateRentalRegistrationRequired (completedPlatformSigning : Bool) : Prop :=
  completedPlatformSigning = false

theorem platformSigningWaivesSeparateRegistration (completedPlatformSigning : Bool) :
    ¬ separateRentalRegistrationRequired completedPlatformSigning ↔
      completedPlatformSigning = true := by
  cases completedPlatformSigning <;> simp [separateRentalRegistrationRequired]

example : separateRentalRegistrationRequired false := rfl
example : ¬ separateRentalRegistrationRequired true := by
  simp [separateRentalRegistrationRequired]
```

</details>

> 第二十七条　住房租赁企业应当自领取营业执照之日起三十日内向所在地的区住房和城乡建设或者房屋主管部门备案。

[第 27 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市住房租赁条例.lean#L119)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自领取营业执照之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft27 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue27 (elapsed : Nat) :
    ((∃ r : Int, daysLeft27 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft27] <;> omega

example : (daysLeft27 1 false 29, daysLeft27 1 false 30, daysLeft27 1 false 31, daysLeft27 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第三十六条　住房租赁企业向承租人收取的押金一般不得超过一个月租金，并按照规定通过第三方专用账户托管。
> 住房租赁企业向承租人单次收取租金的数额一般不得超过三个月租金，超收的租金应当纳入监管。
> 押金托管和租金监管的具体规定由市住房和城乡建设部门制定。
> 住房租赁合同期满或者解除的，除抵扣租金、违约金以及其他费用外，住房租赁企业应当自承租人返还住房后三个工作日内向承租人退还剩余押金、租金。

[第 36 条 · 第四款 · 查看 Lean 形式化](北京市住房租赁条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 合同期满或解除、已返还住房且法定抵扣后有剩余款项时，退还义务触发。 -/
def balanceRefundRequired (expired terminated homeReturned hasBalance : Prop) : Prop :=
  (expired ∨ terminated) ∧ homeReturned ∧ hasBalance

def withinBalanceRefundDeadline (workingDaysSinceReturn : Nat) : Prop :=
  workingDaysSinceReturn ≤ 3

theorem refundDeadlineIncludesThirdWorkingDay (workingDaysSinceReturn : Nat) :
    withinBalanceRefundDeadline workingDaysSinceReturn ↔ workingDaysSinceReturn < 4 := by
  unfold withinBalanceRefundDeadline
  omega

example : balanceRefundRequired False True True True ∧ withinBalanceRefundDeadline 3 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]
example : ¬ balanceRefundRequired True False False True ∧
    ¬ withinBalanceRefundDeadline 4 := by
  simp [balanceRefundRequired, withinBalanceRefundDeadline]
```

</details>

> 第四十条　房地产经纪机构应当自领取营业执照之日起三十日内向所在地的区住房和城乡建设或者房屋主管部门备案。

[第 40 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市住房租赁条例.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自领取营业执照之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft40 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue40 (elapsed : Nat) :
    ((∃ r : Int, daysLeft40 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft40] <;> omega

example : (daysLeft40 1 false 29, daysLeft40 1 false 30, daysLeft40 1 false 31, daysLeft40 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十六条　房地产经纪机构提供中介服务收取的佣金一般不得超过一个月租金。
> 住房租赁合同期满，出租人和承租人续订或者重新签订住房租赁合同的，房地产经纪机构不得再次收取佣金。

[第 46 条 · 第二款 · 查看 Lean 形式化](北京市住房租赁条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def repeatCommissionProhibited (expired renewed signedAgain : Prop) : Prop :=
  expired ∧ (renewed ∨ signedAgain)

theorem expiredContractRepeatCommission (expired renewed signedAgain : Prop) (h : expired) :
    repeatCommissionProhibited expired renewed signedAgain ↔ renewed ∨ signedAgain := by
  simp [repeatCommissionProhibited, h]

example : repeatCommissionProhibited True True False := by simp [repeatCommissionProhibited]
example : repeatCommissionProhibited True False True := by simp [repeatCommissionProhibited]
example : ¬ repeatCommissionProhibited True False False := by simp [repeatCommissionProhibited]
```

</details>

> 第五十二条　对两年内因违法发布房源信息、推荐房源受到三次以上行政处罚，或者在停业整顿期间的信息发布者，互联网信息平台应当采取一定期限内限制其信息发布等必要措施，保障消费者权益。

[第 52 条 · 全文 · 查看 Lean 形式化](北京市住房租赁条例.lean#L102)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 处罚次数仅计相关发布者在两年内因违法发布房源信息、推荐房源所受行政处罚。 -/
def platformMeasuresRequired (qualifyingPenalties : Nat) (underRectification : Prop) : Prop :=
  3 ≤ qualifyingPenalties ∨ underRectification

theorem platformMeasureThreshold (qualifyingPenalties : Nat) (underRectification : Prop)
    (h : ¬ underRectification) :
    platformMeasuresRequired qualifyingPenalties underRectification ↔ 3 ≤ qualifyingPenalties := by
  simp [platformMeasuresRequired, h]

example : platformMeasuresRequired 3 False := by simp [platformMeasuresRequired]
example : ¬ platformMeasuresRequired 2 False := by simp [platformMeasuresRequired]
example : platformMeasuresRequired 0 True := by simp [platformMeasuresRequired]
```

</details>

### [北京市体育设施管理条例](https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf)

1999年10月28日通过，2019年11月27日修正。

> 第十条　新建、改建、扩建居住区的开发建设单位应当按照本市公共服务设施配套建设指标的规定配套建设体育设施。规划设计方案未达到规定指标的，规划和自然资源部门不发建设工程规划许可证，住房和城乡建设部门不发施工许可证。居住区配套体育设施应当与居住区住宅工程同时规划、同步建设、同期交付使用。

[第 10 条 · 第二句 · 查看 Lean 形式化](北京市体育设施管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对新建、改建或扩建居住区的开发建设项目，只判定本条第二句的禁发条件。 -/
def planningPermitBarred (residentialProject meetsIndicator : Bool) : Bool :=
  residentialProject && !meetsIndicator

def constructionPermitBarred (residentialProject meetsIndicator : Bool) : Bool :=
  residentialProject && !meetsIndicator

theorem bothPermitsBarred :
    planningPermitBarred true false = true ∧
      constructionPermitBarred true false = true := by decide

example : planningPermitBarred true true = false := by decide
example : constructionPermitBarred false false = false := by decide
```

</details>

> 第十五条　公共体育设施和居住区配套体育设施必须对社会开放，开放时间每年不得少于三百天，每天不得少于八小时；受季节限制的公共体育设施的开放时间，由市体育部门另行规定。
>
> 公共体育设施管理者应当制定具体措施，优惠向儿童、学生、教师、老年人和残疾人开放。

[第 15 条 · 第一款 · 查看 Lean 形式化](北京市体育设施管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive FacilityKind where
  | publicFacility
  | residentialFacility
  | other

def ordinaryOpeningThresholdApplies (kind : FacilityKind) (seasonRestricted : Bool) : Bool :=
  match kind with
  | .publicFacility => !seasonRestricted
  | .residentialFacility => true
  | .other => false

/- 按实际开放日计算年开放天数。dailyMinimumHours 表示所有开放日中最短的开放时长。 -/
def meetsOrdinaryOpeningThreshold (annualDays dailyMinimumHours : Nat) : Prop :=
  300 ≤ annualDays ∧ 8 ≤ dailyMinimumHours

theorem daysAtEightHours (days : Nat) :
    meetsOrdinaryOpeningThreshold days 8 ↔ 300 ≤ days := by
  simp [meetsOrdinaryOpeningThreshold]

example : meetsOrdinaryOpeningThreshold 300 8 := ⟨by decide, by decide⟩
example : ¬ meetsOrdinaryOpeningThreshold 299 8 := by
  simp [meetsOrdinaryOpeningThreshold]
example : ¬ meetsOrdinaryOpeningThreshold 300 7 := by
  simp [meetsOrdinaryOpeningThreshold]
example : ordinaryOpeningThresholdApplies .publicFacility true = false := by decide
example : ordinaryOpeningThresholdApplies .residentialFacility true = true := by decide
```

</details>

> 第二十条　本市对体育设施实行注册登记制度，体育设施管理者应当按照规定到体育部门办理注册登记手续。
>
> 新建、改建、扩建的体育设施，体育设施管理者应当在主体工程验收合格之日起三十日内，到体育部门办理注册登记手续。

[第 20 条 · 第二款 · 查看 Lean 形式化](北京市体育设施管理条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 对新建、改建或扩建的设施，输入按照适用的期间计算规则得到的日数。 -/
def timelyRegistration (daysFromAcceptance : Nat) : Bool :=
  decide (daysFromAcceptance ≤ 30)

theorem registrationWithinThirtyDays (days : Nat) :
    timelyRegistration days = true ↔ days ≤ 30 := by
  simp [timelyRegistration]

example : timelyRegistration 30 = true := by decide
example : timelyRegistration 31 = false := by decide
```

</details>

### [北京市促进中小企业发展条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea)

2013年12月27日通过，2020年9月25日修订，2020年12月1日起施行。

> 第二条　本市促进中小企业发展工作适用本条例。
>
> 本条例所称中小企业，是指依法在本市行政区域内设立，并符合国家划型标准的中型企业、小型企业和微型企业。

[第 2 条 · 第二款 · 查看 Lean 形式化](北京市促进中小企业发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive EnterpriseSize where
  | large
  | medium
  | small
  | micro

/- size 由国家划型标准确定，lawfullyEstablishedInBeijing 包含设立地及依法设立两项事实。 -/
def isBeijingSME (lawfullyEstablishedInBeijing : Bool) (size : EnterpriseSize) : Bool :=
  lawfullyEstablishedInBeijing &&
    match size with
    | .medium | .small | .micro => true
    | .large => false

theorem qualifyingEnterpriseSizes (size : EnterpriseSize) :
    isBeijingSME true size = true ↔
      size = .medium ∨ size = .small ∨ size = .micro := by
  cases size <;> simp [isBeijingSME]

example : isBeijingSME true .micro = true := by decide
example : isBeijingSME true .large = false := by decide
example : isBeijingSME false .small = false := by decide
```

</details>

> 第十六条　本市设立中小企业发展基金，遵循政策性导向和市场化运作原则，引导和带动社会资金通过合作设立子基金、直接投资等方式，重点支持处于初创期、成长期的中小企业，重点支持拥有自主核心技术、前沿技术的创新型中小企业以及利用新技术、新模式改造提升传统产业的中小企业；其中，投资于初创期中小企业资金占比不低于百分之五十。
>
> 市、区财政设立的其他支持企业和产业发展的政策性基金、投资基金等基金，应当加强统筹协调，优先支持符合条件的中小企业。

[第 16 条 · 第一款 · 查看 Lean 形式化](北京市促进中小企业发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅核验本市中小企业发展基金的初创期中小企业投资比例。
   两项金额采用同一最小货币单位，总投资额为零时无法计算占比。 -/
def meetsStartupInvestmentShare (startupInvestment totalInvestment : Nat) : Prop :=
  0 < totalInvestment ∧ startupInvestment ≤ totalInvestment ∧
    totalInvestment ≤ 2 * startupInvestment

theorem startupInvestmentAtLeastHalf (startup total : Nat)
    (positive : 0 < total) (valid : startup ≤ total) :
    meetsStartupInvestmentShare startup total ↔ total ≤ 2 * startup := by
  simp [meetsStartupInvestmentShare, positive, valid]

example : meetsStartupInvestmentShare 50 100 := by
  exact ⟨by decide, by decide, by decide⟩
example : ¬ meetsStartupInvestmentShare 49 100 := by
  intro h
  exact (by decide : ¬ (100 ≤ 2 * 49)) h.2.2
```

</details>

> 第二十条　本市建立与中小企业融资担保需求规模相适应的政府性融资担保体系。
>
> 本市政府性国有担保机构不以营利为目的，应当坚持以中小企业特别是小型微型企业业务为重点，服务小型微型企业的业务占比不低于百分之八十。推广政府、银行、担保机构风险共担机制，提高担保机构对小型微型企业的风险容忍度。对代偿率控制在合理区间的担保、再担保机构，给予一定比例的代偿补偿；对降低担保、再担保费率，取消反担保，提高首贷担保比重的担保机构给予奖励。

[第 20 条 · 第二款第一句 · 查看 Lean 形式化](北京市促进中小企业发展条例.lean#L62)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限于本市政府性国有担保机构。使用同一统计口径的业务量，
   总业务量为零时无法计算占比。 -/
def meetsSmallMicroGuaranteeShare (smallMicroBusiness totalBusiness : Nat) : Prop :=
  0 < totalBusiness ∧ smallMicroBusiness ≤ totalBusiness ∧
    4 * totalBusiness ≤ 5 * smallMicroBusiness

theorem smallMicroGuaranteeShareAtLeastFourFifths (smallMicro total : Nat)
    (positive : 0 < total) (valid : smallMicro ≤ total) :
    meetsSmallMicroGuaranteeShare smallMicro total ↔ 4 * total ≤ 5 * smallMicro := by
  simp [meetsSmallMicroGuaranteeShare, positive, valid]

example : meetsSmallMicroGuaranteeShare 80 100 := by
  exact ⟨by decide, by decide, by decide⟩
example : ¬ meetsSmallMicroGuaranteeShare 79 100 := by
  intro h
  exact (by decide : ¬ (4 * 100 ≤ 5 * 79)) h.2.2
```

</details>

> 第二十二条　本市推进政务数据开放，加强金融数据专区建设，支持首贷服务中心、续贷受理中心和确权融资中心建设运行。
>
> 市金融管理部门组织银行业等金融机构在政务服务中心建设首贷服务中心、续贷受理中心和确权融资中心，开展首贷、无还本续贷、应收账款融资、信用贷款、中长期贷款、知识产权质押等业务，提供信息查验、受理、涉企政务数据支持等服务，提高中小企业首贷获得率，提高无还本续贷、信用贷款和知识产权质押业务比例。开展首贷和无还本续贷业务给予担保优惠费率，通过首贷服务中心获得首次贷款的中小企业给予财政贴息。

[第 22 条 · 第二款末句 · 查看 Lean 形式化](北京市促进中小企业发展条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已核实贷款取得途径和是否为首次贷款。仅判断本款关于财政贴息的条件。 -/
def firstLoanInterestSubsidy (sme throughFirstLoanCenter obtainedFirstLoan : Bool) : Bool :=
  sme && throughFirstLoanCenter && obtainedFirstLoan

theorem firstLoanInterestSubsidyConditions (sme center first : Bool) :
    firstLoanInterestSubsidy sme center first = true ↔
      sme = true ∧ center = true ∧ first = true := by
  simp [firstLoanInterestSubsidy, and_assoc]

example : firstLoanInterestSubsidy true true true = true := by decide
example : firstLoanInterestSubsidy true false true = false := by decide
example : firstLoanInterestSubsidy true true false = false := by decide
```

</details>

### [北京市促进私营个体经济发展条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34)

国家库镜像公布日 2021-03-12，施行日 2021-03-12。

> 第二十八条　政府有关部门对于私营企业、个体工商户提出的投诉事项，应当自接到投诉之日起十个工作日内作出处理。对不属于本部门职权范围内的投诉事项，应当自接到投诉之日起五个工作日内向负有责任的部门移送，并通知投诉人。政府有关部门对于私营个体经济协会反映的问题，应当在十个工作日内给予答复。

[第 28 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市促进私营个体经济发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自接到投诉之日起十个工作日内」、2 号「自接到投诉之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft28 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (10 - (elapsed : Int))
  | 2, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue28 (elapsed : Nat) :
    ((∃ r : Int, daysLeft28 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft28 2 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft28] <;> omega

example : (daysLeft28 1 true 9, daysLeft28 1 true 10, daysLeft28 1 true 11, daysLeft28 1 false 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft28 2 true 4, daysLeft28 2 true 5, daysLeft28 2 true 6, daysLeft28 2 false 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市促进科技成果转化条例](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e)

国家库镜像公布日 2019-11-27，施行日 2020-01-01。

> 第四十条　研发机构、高等院校、企业及相关人员违反本条例规定，在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励和荣誉称号、非法牟利的，由市人民政府有关部门依照管理职责责令改正，取消该奖励和荣誉称号，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。

[第 40 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市促进科技成果转化条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 4999999, amount40 1 5000000, amount40 1 10000000, amount40 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十二条　科技成果转化服务机构及其从业人员违反本条例规定，故意提供虚假信息、实验结果或者评估意见等欺骗当事人，或者与当事人一方串通欺骗另一方当事人的，由市人民政府有关部门依照管理职责责令改正，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；没有违法所得的，处以五万元以上十万元以下的罚款；情节严重的，由市场监督管理部门依法吊销营业执照。给他人造成经济损失的，依法承担民事赔偿责任；构成犯罪的，依法追究刑事责任。

[第 42 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市促进科技成果转化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 4999999, amount42 1 5000000, amount42 1 10000000, amount42 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市保守国家秘密条例](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172)

2021年4月16日通过，2021年10月1日起施行。

> 第八条　市、区人民政府应当加强保密基础设施建设和关键保密科技产品配备。市保密行政管理部门应当指导推动关键保密科技产品的研发、应用工作。
>
> 保密行政管理部门履行职责所需经费，列入本级预算。机关、单位开展保密工作所需经费应当列入本机关、本单位的年度预算或者年度收支计划。

[第 8 条 · 第二款经费 · 查看 Lean 形式化](北京市保守国家秘密条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第二款，两个经费项目分别由相应的部门和机关、单位落实。
@[reducible]
def fundingRequirementsMet (localBudget annualBudget annualPlan : Bool) : Prop :=
  localBudget = true ∧ (annualBudget = true ∨ annualPlan = true)

theorem agencyBudgetRequiresLocalBudget (annualBudget annualPlan : Bool) :
    fundingRequirementsMet true annualBudget annualPlan ↔
      annualBudget = true ∨ annualPlan = true := by
  simp [fundingRequirementsMet]

example : fundingRequirementsMet true false true := by decide
example : ¬ fundingRequirementsMet false true true := by decide
example : ¬ fundingRequirementsMet true false false := by decide
```

</details>

### [北京市信访条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e)

2006年9月15日修订，2007年1月1日起施行。

> 第二十五条
> 信访人采用走访形式提出信访请求的，应当在公布的接待时间到依法有权处理的本级或者上级机关设立或者指定的信访接待场所提出。
>
> 多人采用走访形式提出共同信访请求的，应当推举代表，代表人数不得超过五人。代表应当如实向其他信访人转达处理或者答复意见。

[第 25 条 · 全文 · 查看 Lean 形式化](北京市信访条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于多人共同走访时的代表推举及意见转达。
@[reducible]
def jointVisitRepresentation (representatives : Nat) (faithfulRelay : Bool) : Prop :=
  0 < representatives ∧ representatives ≤ 5 ∧ faithfulRelay = true

theorem jointVisitRequiresRepresentatives {representatives : Nat} {faithfulRelay : Bool}
    (h : jointVisitRepresentation representatives faithfulRelay) :
    representatives ∈ [1, 2, 3, 4, 5] := by
  obtain ⟨positive, bounded, _⟩ := h
  simp
  omega

example : jointVisitRepresentation 5 true := by decide
example : ¬ jointVisitRepresentation 6 true := by decide
example : ¬ jointVisitRepresentation 0 true := by decide
example : ¬ jointVisitRepresentation 5 false := by decide
```

</details>

### [北京市全民健身条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1)

2017年1月20日通过，2017年3月1日起施行。

> 第十七条　政府投资建设、实行专业运营的体育场馆，负有为全民健身服务的责任。场馆所属区域应当根据实际情况开辟全民健身场所。场馆及附属体育设施应当提供免费或者低收费的普遍服务。组织健身赛事和活动使用场馆的，场馆应当与赛事和活动的组织者签订合同或者协议，明确活动规则，可以适当收取费用。

[第 17 条 · 第三句、第四句 · 查看 Lean 形式化](北京市全民健身条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def universalServiceDuty (governmentBuilt professionallyOperated : Bool) : Bool :=
  governmentBuilt && professionallyOperated

/- 调用方已确认本场馆属于第十七条且用于组织健身赛事或活动。 -/
def eventContractComplete (contractOrAgreementSigned rulesSpecified : Bool) : Bool :=
  contractOrAgreementSigned && rulesSpecified

theorem eventContractRequiresRules (signed rules : Bool) :
    eventContractComplete signed rules = true ↔ signed = true ∧ rules = true := by
  simp [eventContractComplete]

example : eventContractComplete true true = true := by decide
example : eventContractComplete true false = false := by decide
example : universalServiceDuty true false = false := by decide
```

</details>

> 第十九条　区人民政府应当采取措施，推动中小学校在课余时间和节假日向未成年人免费开放体育设施。
>
> 中小学校用于体育教学的场馆和设施主要在乡镇人民政府、街道办事处辖区和城乡社区内按照互助合作、社区共建、资源共享的方式有序开放。区人民政府应当提供经费支持。
>
> 乡镇人民政府、街道办事处辖区内的互助合作由乡镇人民政府、街道办事处主管部门或者辖区内的健身社会组织、健身团队与学校共同负责，签订合同或者协议，明确安全责任、活动规则和费用。
>
> 城乡社区使用本区域内中小学校场馆和设施的，纳入社区共建范围。

[第 19 条 · 第一款 · 查看 Lean 形式化](北京市全民健身条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive SchoolPeriod where
  | afterClass
  | holiday
  | other

def districtPromotionApplies (schoolSportsFacility minor : Bool) (period : SchoolPeriod) : Bool :=
  schoolSportsFacility && minor &&
    match period with
    | .afterClass | .holiday => true
    | .other => false

theorem bothOpeningPeriods :
    districtPromotionApplies true true .afterClass = true ∧
      districtPromotionApplies true true .holiday = true := by decide

example : districtPromotionApplies true false .holiday = false := by decide
example : districtPromotionApplies true true .other = false := by decide
```

</details>

> 第二十二条　乡镇人民政府、街道办事处辖区内的健身团队可以向本乡镇人民政府、街道办事处或者居民委员会、村民委员会申请备案，经备案的可以加入本辖区的综合性健身社会组织，并享受场地、资金等方面的政策支持。

[第 22 条 · 全文 · 查看 Lean 形式化](北京市全民健身条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- localTeam 表示团队属于相关乡镇或街道辖区，filed 表示备案已经完成。 -/
def mayJoinLocalOrganization (localTeam filed : Bool) : Bool :=
  localTeam && filed

def mayReceivePolicySupport (localTeam filed : Bool) : Bool :=
  localTeam && filed

theorem filingEnablesBoth (filed : Bool) :
    (mayJoinLocalOrganization true filed = true ∧
      mayReceivePolicySupport true filed = true) ↔ filed = true := by
  simp [mayJoinLocalOrganization, mayReceivePolicySupport]

example : mayJoinLocalOrganization true true = true := by decide
example : mayReceivePolicySupport true false = false := by decide
```

</details>

### [北京市公共文化服务保障条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81)

2022年9月23日通过，2023年1月1日起施行。

> 第十六条  新建、改建、扩建居民住宅区，整体进行统一规划、建设的，应当按照有关居住公共服务设施的规定和标准，规划、建设和移交配套公共文化设施。配套公共文化设施应当与居民住宅区的主体工程同步设计、同步施工、同步验收、同步交付使用。
> 老旧小区更新改造，利用现有房屋和公共空间补充配套设施的，按照本市有关规定执行。

[第 16 条 · 第一款第二句 · 查看 Lean 形式化](北京市公共文化服务保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限于第一款规定的整体统一规划、建设的住宅区配套设施。
   四个参数分别记录该环节与主体工程是否同步。 -/
def synchronizedWithMainProject (design construction acceptance handover : Bool) : Bool :=
  design && construction && acceptance && handover

theorem synchronizationRequiresAllStages (d c a h : Bool) :
    synchronizedWithMainProject d c a h = true ↔
      d = true ∧ c = true ∧ a = true ∧ h = true := by
  simp [synchronizedWithMainProject, and_assoc]

example : synchronizedWithMainProject true true true true = true := by decide
example : synchronizedWithMainProject true true false true = false := by decide
```

</details>

> 第二十三条  公共文化设施应当根据其功能、特点，按照国家有关规定，实行免费或者优惠开放；在满足公共文化服务要求的前提下，可以开展与公共文化服务相关联的收费服务。
>
> 公共文化设施开放或者提供服务等收取费用的，由发展改革、财政、文化和旅游等部门按照各自职责批准。收取的费用，应当用于公共文化设施的维护、管理和事业发展，不得挪作他用。

[第 23 条 · 第一款分号后、第二款第一句 · 查看 Lean 形式化](北京市公共文化服务保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 范围为公共文化设施拟开展的收费服务，仅检查本条所列的这三项条件。 -/
def paidServiceConditions (publicRequirementsMet related approvedByCompetentDepartments : Bool) : Bool :=
  publicRequirementsMet && related && approvedByCompetentDepartments

theorem paidServiceRequiresApproval (requirements related approved : Bool) :
    paidServiceConditions requirements related approved = true ↔
      requirements = true ∧ related = true ∧ approved = true := by
  simp [paidServiceConditions, and_assoc]

example : paidServiceConditions true true true = true := by decide
example : paidServiceConditions true true false = false := by decide
example : paidServiceConditions true false true = false := by decide
```

</details>

> 第二十四条  公共文化设施应当根据其功能、特点以及服务对象的需求，合理确定开放时间。开放时间不得少于国家和本市规定的最低时限。鼓励延时开放、错时开放、夜间开放。
> 公共文化设施在公休日应当开放，在国家法定节假日和学校寒暑假期间应当适当延长开放时间。

[第 24 条 · 第一款第二句 · 查看 Lean 形式化](北京市公共文化服务保障条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调用方按同一考核周期和同一单位提供实际开放时长及两项适用最低时长。
   本定义仅检查最低时限，公休日开放和假期延时要求另行判断。 -/
def minimumOpeningHoursMet (actual nationalMinimum cityMinimum : Nat) : Prop :=
  nationalMinimum ≤ actual ∧ cityMinimum ≤ actual

theorem openingHoursMeetHigherMinimum (actual nationalMinimum cityMinimum : Nat) :
    minimumOpeningHoursMet actual nationalMinimum cityMinimum ↔
      max nationalMinimum cityMinimum ≤ actual := by
  exact Nat.max_le.symm

example : minimumOpeningHoursMet 42 40 42 := by unfold minimumOpeningHoursMet; decide
example : ¬ minimumOpeningHoursMet 41 40 42 := by unfold minimumOpeningHoursMet; decide
```

</details>

### [北京市公园条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef)

2002年10月17日通过，2019年7月26日修正。

> 第十九条  建造公园应当以创造优美的绿色环境为基本任务。公园绿化应当科学合理地配置植物群落，注重生态和景观效应。公园的绿化用地比例应当不少于陆地面积的65％。
>
> 已建成公园的绿化用地比例未达到规定标准的，不得新建、扩建各类建筑物、构筑物。

[第 19 条 · 第一款第三句、第二款 · 查看 Lean 形式化](北京市公园条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 陆地面积为正，绿化面积与陆地面积使用同一面积单位。 -/
def greenSpaceMeetsMinimum (green land : Nat) : Prop :=
  65 * land ≤ 100 * green

def constructionProhibited (built newOrExpanded : Prop) (green land : Nat) : Prop :=
  built ∧ newOrExpanded ∧ ¬ greenSpaceMeetsMinimum green land

theorem expansionRequiresGreenSpace (green land : Nat) :
    ¬ constructionProhibited True True green land ↔ greenSpaceMeetsMinimum green land := by
  simp [constructionProhibited]

example : ¬ constructionProhibited True True 65 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : constructionProhibited True True 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]

example : ¬ constructionProhibited True False 64 100 := by
  simp [constructionProhibited, greenSpaceMeetsMinimum]
```

</details>

> 第二十条  公园设计必须确定公园的游人容量，游人人均占有公园的陆地面积不得低于15平方米。
>
> 公园主要出入口的位置必须与城市交通和游人走向、流量相适应。公园主要出入口外应当根据规划和交通的需要设置游人集散广场、停车场、自行车存放处。收费公园主要出入口外集散场地的面积不得低于每万人500平方米。
>
> 大、中型公园出入口周围50米范围内禁止设置商业、服务业摊点。

[第 20 条 · 第一款第二分句、第二款第三句、第三款 · 查看 Lean 形式化](北京市公园条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 容量取设计游人容量且为正。面积以平方米计，交叉相乘可保留精确比例。 -/
def visitorAreasMeetMinimum (paid : Prop) (capacity land gathering : Nat) : Prop :=
  15 * capacity ≤ land ∧ (paid → 500 * capacity ≤ 10000 * gathering)

/-- 距离以厘米计，5000厘米等于50米。 -/
def entranceStallProhibited (largeOrMedium commercialOrService : Prop)
    (distanceCm : Nat) : Prop :=
  largeOrMedium ∧ commercialOrService ∧ distanceCm ≤ 5000

theorem paidParkNumericRequirements (capacity land gathering distanceCm : Nat) :
    (visitorAreasMeetMinimum True capacity land gathering ∧
      ¬ entranceStallProhibited True True distanceCm) ↔
      (15 * capacity ≤ land ∧ 500 * capacity ≤ 10000 * gathering) ∧ 5000 < distanceCm := by
  simp [visitorAreasMeetMinimum, entranceStallProhibited, Nat.not_le]

example : visitorAreasMeetMinimum True 10000 150000 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 149999 500 := by simp [visitorAreasMeetMinimum]
example : ¬ visitorAreasMeetMinimum True 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : visitorAreasMeetMinimum False 10000 150000 499 := by simp [visitorAreasMeetMinimum]
example : entranceStallProhibited True True 5000 := by simp [entranceStallProhibited]
example : ¬ entranceStallProhibited True True 5001 := by simp [entranceStallProhibited]
```

</details>

> 第二十四条  在公园内进行工程施工的，建设单位应当征得公园管理机构同意，报有关部门批准后方可进行。
>
> 在公园内进行工程施工的，不得破坏公园景观及各类设施，不得影响游人游览安全。施工现场用地范围的周边应当进行围挡，围挡设置高度不低于1.8米。对可能影响游人游览安全的，应当设置安全警示标志，并在工程险要处采取有效的安全保障措施。施工结束后，应当恢复原貌。

[第 24 条 · 第一款、第二款第二句至第三句 · 查看 Lean 形式化](北京市公园条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 高度以厘米计。命题适用于公园内进行的工程施工。 -/
def parkWorkRequirements (managerAgreed authorityApproved enclosed safetyRisk warning protection :
    Prop) (heightCm : Nat) : Prop :=
  managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
    (safetyRisk → warning ∧ protection)

theorem unsafeWorkNeedsBothSafeguards (managerAgreed authorityApproved enclosed warning
    protection : Prop) (heightCm : Nat) :
    parkWorkRequirements managerAgreed authorityApproved enclosed True warning protection
      heightCm ↔
      managerAgreed ∧ authorityApproved ∧ enclosed ∧ 180 ≤ heightCm ∧
        (warning ∧ protection) := by
  simp [parkWorkRequirements]

example : parkWorkRequirements True True True True True True 180 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True True 179 := by simp [parkWorkRequirements]
example : ¬ parkWorkRequirements True True True True True False 180 := by simp [parkWorkRequirements]
example : parkWorkRequirements True True True False False False 180 := by simp [parkWorkRequirements]
```

</details>

> 第四十三条  除老年人、残疾人、儿童等使用的手摇、手推轮椅车和儿童车外，其他车辆未经允许不得进入公园。

[第 43 条 · 全文 · 查看 Lean 形式化](北京市公园条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 使用者是否属于条文列举的群体及其等同情形由适用者认定。 -/
def vehicleEntryProhibited (listedUser listedVehicle permitted : Prop) : Prop :=
  ¬ (listedUser ∧ listedVehicle) ∧ ¬ permitted

theorem unapprovedVehicleException (listedUser listedVehicle : Prop) :
    ¬ vehicleEntryProhibited listedUser listedVehicle False ↔ listedUser ∧ listedVehicle := by
  simp [vehicleEntryProhibited]

example : ¬ vehicleEntryProhibited True True False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited True False False := by simp [vehicleEntryProhibited]
example : vehicleEntryProhibited False True False := by simp [vehicleEntryProhibited]
example : ¬ vehicleEntryProhibited False False True := by simp [vehicleEntryProhibited]
```

</details>

### [北京市公路条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b)

2007年7月27日通过，2010年12月23日修正。

> 第四十五条
> 政府还贷收费公路的车辆通行费，除必要的管理、养护费用从财政部门批准的车辆通行费预算中列支外，应当全部用于偿还贷款，不得挪作他用。
>
> 经营性收费公路的通行费收入应当按照国家和本市规定的标准，保证收费公路的养护费用。
>
> 收费公路经营管理者应当按照规定及时向市公路管理机构提供收费、还贷、路况、交通流量、养护和管理等有关信息资料。信息资料涉及商业秘密的，市公路管理机构应当予以保密。

[第 45 条 · 全文 · 查看 Lean 形式化](北京市公路条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于政府还贷收费公路通行费，必要管理养护费用已获财政部门批准。
@[reducible]
def allocationMeetsArticle (total approvedCosts repayment : Nat) : Prop :=
  approvedCosts + repayment = total

theorem repaymentEqualsRemainder {total approvedCosts repayment : Nat}
    (h : allocationMeetsArticle total approvedCosts repayment) :
    repayment = total - approvedCosts := by
  unfold allocationMeetsArticle at h
  omega

example : allocationMeetsArticle 100 20 80 := by decide
example : ¬ allocationMeetsArticle 100 20 79 := by decide
example : ¬ allocationMeetsArticle 100 101 0 := by decide
```

</details>

> 第五十一条 乡道、村道建设资金应当按照本市有关规定列入政府的财政预算。
>
> 鼓励沿线受益单位捐助、企业和个人捐款用于乡道、村道建设；鼓励多渠道筹集社会资金投资乡道、村道建设。

[第 51 条 · 全文 · 查看 Lean 形式化](北京市公路条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模乡道、村道建设资金的财政预算义务。
@[reducible]
def budgetDutyMet (includedInBudget : Bool) : Prop :=
  includedInBudget = true

theorem socialFundingDoesNotDischargeBudgetDuty :
    ¬ budgetDutyMet false := by decide

example : budgetDutyMet true := by decide
example : ¬ budgetDutyMet false := by decide
```

</details>

### [北京市养犬管理规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1)

2003年9月5日通过。

> 第九条
> 本市实行养犬登记、年检制度。未经登记和年检，任何单位、个人不得养犬。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def satisfiesRegistrationAndInspection (registered inspectionCompleted : Prop) : Prop :=
  registered ∧ inspectionCompleted

theorem registeredKeepingRequiresInspection
    (registered inspectionCompleted : Prop) (hasRegistration : registered) :
    satisfiesRegistrationAndInspection registered inspectionCompleted ↔ inspectionCompleted := by
  simp [satisfiesRegistrationAndInspection, hasRegistration]

example : satisfiesRegistrationAndInspection True True := ⟨trivial, trivial⟩
example : ¬ satisfiesRegistrationAndInspection True False := fun requirements => requirements.2
```

</details>

> 第十一条 个人养犬，应当具备下列条件：
>
> （一）有合法身份证明：
>
> （二）有完全民事行为能力；
>
> （三）有固定住所且独户居住；
>
> （四）住所在禁止养犬区域以外。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L27)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsIndividualKeepingConditions
    (lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea : Prop) :
    Prop :=
  lawfulId ∧ fullCivilCapacity ∧ fixedResidence ∧ separateHousehold ∧ outsideProhibitedArea

theorem fixedResidenceRequiresSeparateHousehold
    (lawfulId fullCivilCapacity fixedResidence outsideProhibitedArea separateHousehold : Prop)
    (hasId : lawfulId) (hasCapacity : fullCivilCapacity) (hasResidence : fixedResidence)
    (outside : outsideProhibitedArea) :
    meetsIndividualKeepingConditions
      lawfulId fullCivilCapacity fixedResidence separateHousehold outsideProhibitedArea ↔
        separateHousehold := by
  simp [meetsIndividualKeepingConditions, hasId, hasCapacity, hasResidence, outside]

example : meetsIndividualKeepingConditions True True True True True := by
  simp [meetsIndividualKeepingConditions]

example : ¬ meetsIndividualKeepingConditions True True True False True := by
  simp [meetsIndividualKeepingConditions]
```

</details>

> 第十五条
> 养犬人丢失养犬登记证的，应当自丢失之日起15日内，到原登记机关申请补发。

[第 15 条 · 全文 · 查看 Lean 形式化](北京市养犬管理规定.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 日次是按法定期限起算规则确定的正整数。给定已丢失养犬登记证。 -/
def validReplacementApplication (day : Nat) (atOriginalAuthority : Prop) : Prop :=
  1 ≤ day ∧ day ≤ 15 ∧ atOriginalAuthority

theorem replacementDaysAtOriginalAuthority (day : Nat) (atOriginalAuthority : Prop)
    (correctAuthority : atOriginalAuthority) :
    validReplacementApplication day atOriginalAuthority ↔ 1 ≤ day ∧ day ≤ 15 := by
  simp [validReplacementApplication, correctAuthority]

example : validReplacementApplication 15 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 16 True := by simp [validReplacementApplication]
example : ¬ validReplacementApplication 15 False := by simp [validReplacementApplication]
```

</details>

> 第十六条
> 犬死亡或者失踪的，养犬人应当到登记机关办理注销手续。未办理注销手续的，不得再养犬。
>
> 养犬人因故确需放弃所饲养犬的，应当将犬送交犬类留检所，并到公安机关办理注销手续。

[第 16 条 · 第一款 · 查看 Lean 形式化](北京市养犬管理规定.lean#L76)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断第一款因死亡或失踪且未注销而触发的再养犬限制。 -/
def furtherKeepingBarred (dogDied dogMissing cancellationCompleted : Prop) : Prop :=
  (dogDied ∨ dogMissing) ∧ ¬ cancellationCompleted

theorem missingDogBarsFurtherKeepingUntilCancellation
    (dogDied dogMissing cancellationCompleted : Prop) (missing : dogMissing) :
    furtherKeepingBarred dogDied dogMissing cancellationCompleted ↔ ¬ cancellationCompleted := by
  simp [furtherKeepingBarred, missing]

example : furtherKeepingBarred False True False := by simp [furtherKeepingBarred]
example : furtherKeepingBarred True False False := by simp [furtherKeepingBarred]
example : ¬ furtherKeepingBarred True False True := by simp [furtherKeepingBarred]
```

</details>

> 第三十三条
> 市公安机关设立犬类留检所，负责收容处理养犬人放弃饲养的犬、被没收的犬以及无主犬。
>
> 公安机关设立的犬类留检所收容的犬，自收容之日起7日内可以被认领、领养；对无人认领、领养的，由公安机关负责处理；对病死犬，应当进行无害化处理。

[第 33 条 · 第二款 · 查看 Lean 形式化](北京市养犬管理规定.lean#L96)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 只判断第二款的收容范围和认领或领养期限。日次按法定起算规则确定。 -/
def claimOrAdoptionWithinShelterWindow (publicSecurityShelterIntake : Prop) (day : Nat) : Prop :=
  publicSecurityShelterIntake ∧ 1 ≤ day ∧ day ≤ 7

theorem shelterClaimOrAdoptionDeadline (publicSecurityShelterIntake : Prop)
    (admitted : publicSecurityShelterIntake) :
    claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake 7 ∧
      ∀ day > 7, ¬ claimOrAdoptionWithinShelterWindow publicSecurityShelterIntake day := by
  constructor
  · exact ⟨admitted, by decide, by decide⟩
  · intro day late withinWindow
    exact Nat.not_lt_of_ge withinWindow.2.2 late

example : claimOrAdoptionWithinShelterWindow True 7 := by
  simp [claimOrAdoptionWithinShelterWindow]

example : ¬ claimOrAdoptionWithinShelterWindow True 8 := by
  simp [claimOrAdoptionWithinShelterWindow]
```

</details>

### [北京市养老服务条例](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e)

国家库镜像公布日 2026-01-29，施行日 2026-07-01。

> 第六十九条　养老机构有下列行为之一的，由民政部门责令改正，给予警告；情节严重的，处一万元以上三万元以下的罚款：
> （一）未建立入院评估制度或者未按照规定开展评估活动；
> （二）未按照养老服务有关规范标准提供服务；
> （三）利用养老机构场地、建筑物、设施，开展与养老服务无关的活动；
> （四）配备人员的资格不符合规定；
> （五）歧视、侮辱、虐待老年人以及其他侵害老年人人身和财产权益的行为；
> （六）向负责监督检查的部门隐瞒有关情况、提供虚假材料或者拒绝提供反映其活动情况的真实材料。
> 违反前款规定，构成犯罪的，依法追究刑事责任。

[第 69 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市养老服务条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 999999, amount69 1 1000000, amount69 1 3000000, amount69 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十条　养老服务中心、养老服务站未按照第十八条规定的服务功能开展活动、开展活动不符合要求，或者提供的居家社区养老服务不符合相关标准的，由民政部门责令改正；拒不改正的，处一万元以上三万元以下的罚款；造成严重后果的，终止运营服务。

[第 70 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市养老服务条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 999999, amount70 1 1000000, amount70 1 3000000, amount70 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市农业机械化促进条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b)

国家库镜像公布日 2025-05-30，施行日 2025-05-30。

> 第四十五条　违反本条例第四十条第二款规定，拖拉机、联合收割机操作人员及其他应当依法取得相应操作证件的农业机械操作人员，在作业过程中未随身携带本人合法、有效操作证件的，由农业机械化主管部门给予警告，责令改正，可以并处五十元以上一百元以下罚款。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市农业机械化促进条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五十元以上一百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 100 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 5000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 4999, amount45 1 5000, amount45 1 10000, amount45 1 10001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本条例第四十一条第二款规定，改装、拆除农业机械安全设施的，由农业机械化主管部门给予警告，责令限期改正；逾期不改正的，责令停止使用，并处二百元以上五百元以下罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市农业机械化促进条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二百元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 19999, amount46 1 20000, amount46 1 50000, amount46 1 50001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市农村股份合作企业暂行条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7)

1996年9月6日通过，2016年11月25日修正。

> 第七条　农村股份合作企业不得向负无限责任的经济组织投资。向其他经济组织投资的，其投资总额不得超过本企业净资产的百分之五十；在投资后，接受被投资经济组织以利润转增的资本，其增加额不包括在内。
>
> 农村股份合作企业向其他经济组织投资、为合作股东或者他人提供经济担保，必须由理事会决定。

[第 7 条 · 本条部分规则 · 查看 Lean 形式化](北京市农村股份合作企业暂行条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅形式化对外投资的对象、投资上限及理事会决定。投资额不计投资后以被投资组织利润转增的资本。
@[reducible]
def investmentMeetsArticle
    (netAssets countedInvestment : Nat) (unlimitedLiability boardDecided : Bool) : Prop :=
  unlimitedLiability = false ∧ 2 * countedInvestment ≤ netAssets ∧ boardDecided = true

theorem investmentCapWithBoardDecision (netAssets countedInvestment : Nat) :
    investmentMeetsArticle netAssets countedInvestment false true ↔
      countedInvestment ≤ netAssets / 2 := by
  simp only [investmentMeetsArticle, and_true, true_and]
  omega

example : investmentMeetsArticle 101 50 false true := by decide
example : ¬ investmentMeetsArticle 101 51 false true := by decide
example : ¬ investmentMeetsArticle 100 50 true true := by decide
example : ¬ investmentMeetsArticle 100 50 false false := by decide
```

</details>

### [北京市农村集体资产管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265)

1993年5月7日通过，2010年12月23日第二次修正。

> 第十条　乡联社、村合作社的土地、企业和其它资产实行承包经营或者租赁经营的，资产的所有权不变。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市农村集体资产管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive OperationMode where
  | contract
  | lease
  | other

/- 资产已确认为乡联社或村合作社的集体资产。返回 false 表示本条未规定该方式。 -/
def ownershipPreservationApplies : OperationMode → Bool
  | .contract | .lease => true
  | .other => false

theorem contractAndLeasePreserveOwnership :
    ownershipPreservationApplies .contract = true ∧
      ownershipPreservationApplies .lease = true := by decide

example : ownershipPreservationApplies .contract = true := by decide
example : ownershipPreservationApplies .other = false := by decide
```

</details>

> 第十三条　集体资产实行承包经营或者租赁经营的，应当依法签订承包合同或者租赁合同。经营者的债务责任，按照合同规定承担；合同没有规定的，个人经营的，以个人财产承担，家庭经营的，以家庭财产承担。

[第 13 条 · 第二句 · 查看 Lean 形式化](北京市农村集体资产管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Operator where
  | individual
  | household

inductive DebtBasis where
  | contractTerms
  | individualAssets
  | householdAssets
  deriving DecidableEq

/- 限集体资产承包或租赁经营中的个人经营与家庭经营。 -/
def debtBasis (hasDebtTerms : Bool) (operator : Operator) : DebtBasis :=
  if hasDebtTerms then .contractTerms
  else
    match operator with
    | .individual => .individualAssets
    | .household => .householdAssets

theorem contractTermsTakePrecedence (operator : Operator) :
    debtBasis true operator = .contractTerms := rfl

example : debtBasis false .household = .householdAssets := by decide
example : debtBasis true .household ≠ .householdAssets := by decide
example : debtBasis false .individual = .individualAssets := by decide
```

</details>

> 第二十一条　下列事项必须经同级社员大会或者社员代表大会讨论通过：
>
> （一）乡联杜、村合作社年度财务预算、决算；
>
> （二）集体资产经营方式的确定和重大变更；
>
> （三）重大项目投资；
>
> （四）年度收益分配方案；
>
> （五）主要资产处置和其它重大事项。

[第 21 条 · 全文 · 查看 Lean 形式化](北京市农村集体资产管理条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调用方已确认事项属于本条清单。各输入表示相应的同级大会已讨论通过。 -/
def itemApproved (memberAssembly representativeAssembly : Bool) : Bool :=
  memberAssembly || representativeAssembly

theorem sameLevelAssemblyApproval (members representatives : Bool) :
    itemApproved members representatives = true ↔
      members = true ∨ representatives = true := by
  simp [itemApproved]

example : itemApproved false true = true := by decide
example : itemApproved false false = false := by decide
```

</details>

> 第三十条　乡联社、村合作社及其经营单位主要干部离任、年终收益分配、社员代表大会提出要求或者乡（镇）人民政府认为需要时，应当对集体资产进行审计。

[第 30 条 · 全文 · 查看 Lean 形式化](北京市农村集体资产管理条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用于乡联社、村合作社及其经营单位。 -/
def auditRequired (principalCadreLeaves yearEndDistribution memberRepresentativesRequest
    townshipGovernmentDeemsNecessary : Bool) : Bool :=
  principalCadreLeaves || yearEndDistribution || memberRepresentativesRequest ||
    townshipGovernmentDeemsNecessary

theorem auditOnAnyListedTrigger (leaves distribution request government : Bool) :
    auditRequired leaves distribution request government = true ↔
      leaves = true ∨ distribution = true ∨ request = true ∨ government = true := by
  cases leaves <;> cases distribution <;> cases request <;> cases government <;> decide

example : auditRequired false false true false = true := by decide
example : auditRequired false false false false = false := by decide
```

</details>

### [北京市出租汽车管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4)

1997年10月16日通过，2001年5月18日第一次修订，2002年3月29日第二次修订。

> 第十八条　出租汽车乘客对出租汽车经营者及其从业人员在营运中侵犯其合法权益的行为，有权向出租汽车经营者反映或者向交通行政主管部门投诉。
>
> 乘客反映服务质量问题或者投诉应当自权利被侵犯之日起30天内提出，投诉时应当提供书面材料和出租汽车专用收费凭证、车辆牌号等证据。

[第 18 条 · 投诉时限及举证 · 查看 Lean 形式化](北京市出租汽车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断针对营运中侵害合法权益行为的投诉时限和举证要求。
@[reducible]
def taxiComplaintMeetsRequirements (daysSinceInfringement : Nat)
    (writtenMaterials requiredEvidence : Bool) : Prop :=
  daysSinceInfringement ≤ 30 ∧ writtenMaterials = true ∧ requiredEvidence = true

theorem lateTaxiComplaintFails (days : Nat) (materials evidence : Bool)
    (late : 30 < days) : ¬ taxiComplaintMeetsRequirements days materials evidence := by
  intro eligible
  exact (Nat.not_le_of_lt late) eligible.1

example : taxiComplaintMeetsRequirements 30 true true := by decide
example : ¬ taxiComplaintMeetsRequirements 31 true true := by decide
example : ¬ taxiComplaintMeetsRequirements 30 true false := by decide
```

</details>

> 第十九条　交通行政主管部门受理乘客投诉后，应当及时调查处理，并在30天内将处理结果答复投诉人。

[第 19 条 · 答复时限 · 查看 Lean 形式化](北京市出租汽车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断已受理投诉的答复时限，参数为受理至答复的天数。
@[reducible]
def taxiComplaintResponseInTime (daysAfterAcceptance : Nat) : Prop :=
  daysAfterAcceptance ≤ 30

theorem responseOnDayThirtyMeetsDeadline : taxiComplaintResponseInTime 30 := by decide

example : taxiComplaintResponseInTime 29 := by decide
example : ¬ taxiComplaintResponseInTime 31 := by decide
```

</details>

### [北京市制定地方性法规条例](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0)

2001年2月10日通过，2023年7月28日修正。

> 第二十二条　对于拟提请常务委员会会议审议的法规案，提案人应当在会议举行的二十日前报送常务委员会。

[第 22 条 · 全文 · 查看 Lean 形式化](北京市制定地方性法规条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于提案人将拟提请审议的法规案报送常委会，参数为距会议的提前日数。
@[reducible]
def timelySubmission (daysBeforeMeeting : Nat) : Prop := 20 ≤ daysBeforeMeeting

theorem submissionAtTwentyDayBoundary :
    timelySubmission 20 ∧ ¬ timelySubmission 19 := by decide

example : timelySubmission 21 := by decide
example : ¬ timelySubmission 0 := by decide
```

</details>

> 第二十四条　一个代表团或者十名以上的代表联名，可以向市人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。
>
> 有关专门委员会审议时，应当邀请提案人列席会议，发表意见。

[第 24 条 · 全文 · 查看 Lean 形式化](北京市制定地方性法规条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断向市人大提出法规案的两类主体条件，议程仍由主席团决定。
@[reducible]
def maySubmitToAssembly (byDelegation : Bool) (jointRepresentatives : Nat) : Prop :=
  byDelegation = true ∨ 10 ≤ jointRepresentatives

theorem nineRepresentativesNeedDelegationRoute (byDelegation : Bool) :
    maySubmitToAssembly byDelegation 9 ↔ byDelegation = true := by
  simp [maySubmitToAssembly]

example : maySubmitToAssembly false 10 := by decide
example : maySubmitToAssembly true 0 := by decide
example : ¬ maySubmitToAssembly false 9 := by decide
```

</details>

> 第三十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。

[第 33 条 · 全文 · 查看 Lean 形式化](北京市制定地方性法规条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于依第三十三条提交全体会议表决的表决稿，分母为全体代表人数。
@[reducible]
def assemblyDraftPasses (allRepresentatives votesInFavor : Nat) : Prop :=
  votesInFavor ≤ allRepresentatives ∧ allRepresentatives < 2 * votesInFavor

theorem exactlyHalfDoesNotPass (half : Nat) :
    ¬ assemblyDraftPasses (2 * half) half := by
  unfold assemblyDraftPasses
  omega

example : assemblyDraftPasses 101 51 := by decide
example : ¬ assemblyDraftPasses 101 50 := by decide
```

</details>

> 第三十九条　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。

[第 39 条 · 全文 · 查看 Lean 形式化](北京市制定地方性法规条例.lean#L61)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已列入议程并已向组成人员发送草案的情形，仅判断七日期限。
@[reducible]
def circulationMeetsTimingRule (daysBeforeMeeting : Nat) (specialCircumstances : Bool) : Prop :=
  specialCircumstances = true ∨ 7 ≤ daysBeforeMeeting

theorem lateCirculationNeedsSpecialCircumstances (days : Nat) (special : Bool)
    (late : days < 7) : circulationMeetsTimingRule days special ↔ special = true := by
  simp [circulationMeetsTimingRule, Nat.not_le.mpr late]

example : circulationMeetsTimingRule 7 false := by decide
example : circulationMeetsTimingRule 6 true := by decide
example : ¬ circulationMeetsTimingRule 6 false := by decide
```

</details>

> 第四十八条　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。

[第 48 条 · 全文 · 查看 Lean 形式化](北京市制定地方性法规条例.lean#L78)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已列入常委会议程且交付表决前由提案人申请撤回的法规案。
@[reducible]
def withdrawalTerminatesReview (reasonsGiven consented reported : Bool) : Prop :=
  reasonsGiven = true ∧ consented = true ∧ reported = true

theorem withdrawalWithoutConsentDoesNotTerminateReview (reasonsGiven reported : Bool) :
    ¬ withdrawalTerminatesReview reasonsGiven false reported := by
  simp [withdrawalTerminatesReview]

example : withdrawalTerminatesReview true true true := by decide
example : ¬ withdrawalTerminatesReview true true false := by decide
```

</details>

### [北京市区、乡、民族乡、镇人民代表大会代表选举实施细则](https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301)

2021年5月27日修正，同日起施行。

> 第二十六条　选区的大小，按照每一选区选一名至三名代表划分。
>
> 本行政区域内各选区每一代表所代表的人口数应当大体相等。

[第 26 条 · 第一款 · 查看 Lean 形式化](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅检验选区的应选名额。第二款的人口代表比例另行判断。 -/
def districtSeatCount (seats : Nat) : Prop :=
  1 ≤ seats ∧ seats ≤ 3

theorem districtSeatBounds (seats : Nat) :
    districtSeatCount seats ↔ seats = 1 ∨ seats = 2 ∨ seats = 3 := by
  unfold districtSeatCount
  omega

example : districtSeatCount 1 := by
  unfold districtSeatCount
  decide
example : districtSeatCount 3 := by
  unfold districtSeatCount
  decide
example : ¬ districtSeatCount 0 := by
  unfold districtSeatCount
  decide
example : ¬ districtSeatCount 4 := by
  unfold districtSeatCount
  decide
```

</details>

> 第四十一条　预选按选区进行，参加预选的选民人数不得少于该选区选民总数的三分之一；预选采用无记名投票的方式，可以召开选民大会或者以选民小组为单位进行投票；预选由选举委员会主持，或者由选举委员会委托选区工作组主持；预选结果由选举委员会审查确认后向选民公告。

[第 41 条 · 第一句 · 查看 Lean 形式化](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 输入该选区实际参加预选人数与选民总数，仅检验最低人数。 -/
def primaryTurnoutThreshold (participating electorate : Nat) : Prop :=
  electorate ≤ 3 * participating

theorem primaryExactThird (participating : Nat) :
    primaryTurnoutThreshold participating (3 * participating) := by
  exact Nat.le_refl _

example : primaryTurnoutThreshold 3 9 := by
  unfold primaryTurnoutThreshold
  decide
example : ¬ primaryTurnoutThreshold 3 10 := by
  unfold primaryTurnoutThreshold
  decide
```

</details>

> 第五十四条　每次选举所投的票数，等于或者少于投票人数的有效，多于投票人数的无效。
>
> 每一张选票所选的人数，等于或者少于规定应选代表人数的有效，多于规定应选代表人数的作废。

[第 54 条 · 全文 · 查看 Lean 形式化](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分别检验整场投票的票数与单张选票所选人数。 -/
def pollingCountWithinLimit (ballots participating : Nat) : Prop :=
  ballots ≤ participating

def ballotSelectionsWithinLimit (selected seats : Nat) : Prop :=
  selected ≤ seats

theorem exactCountsMeetLimits (participating seats : Nat) :
    pollingCountWithinLimit participating participating ∧
      ballotSelectionsWithinLimit seats seats :=
  ⟨Nat.le_refl _, Nat.le_refl _⟩

example : pollingCountWithinLimit 99 100 := by
  unfold pollingCountWithinLimit
  decide
example : ¬ pollingCountWithinLimit 101 100 := by
  unfold pollingCountWithinLimit
  decide
example : ballotSelectionsWithinLimit 2 3 := by
  unfold ballotSelectionsWithinLimit
  decide
example : ¬ ballotSelectionsWithinLimit 4 3 := by
  unfold ballotSelectionsWithinLimit
  decide
```

</details>

> 第六十四条　补选代表，采用无记名投票方式进行。选区全体选民的过半数参加投票，补选有效。代表候选人获得参加投票的选民过半数的选票时，始得当选。

[第 64 条 · 全文 · 查看 Lean 形式化](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅检验补选的投票方式和两项人数门槛。 -/
def byElectionThresholds (secretBallot : Bool) (electorate participating votes : Nat) : Prop :=
  secretBallot = true ∧ electorate < 2 * participating ∧ participating < 2 * votes

theorem halfTurnoutFailsByElection (secretBallot : Bool) (participating votes : Nat) :
    ¬ byElectionThresholds secretBallot (2 * participating) participating votes := by
  simp [byElectionThresholds]

example : byElectionThresholds true 100 51 26 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds true 100 50 50 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds true 100 60 30 := by
  unfold byElectionThresholds
  decide
example : ¬ byElectionThresholds false 100 51 26 := by
  unfold byElectionThresholds
  decide
```

</details>

### [北京市医院安全秩序管理规定](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc)

2020年6月5日通过，2020年7月1日起施行。

> 第十四条　医院应当建立健全投诉接待制度，规范投诉处理程序，做好宣传疏导工作，引导投诉人通过协商、调解、诉讼等合法途径解决纠纷。
>
> 发生医疗纠纷，医院医患关系调解部门应当立即派员与患者或者其近亲属沟通，积极化解纠纷；对可能引发治安或者刑事案件的，医院负责人应当及时介入处理。

[第 14 条 · 第二款 · 查看 Lean 形式化](北京市医院安全秩序管理规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只建模已发生医疗纠纷时的派员沟通与负责人介入义务。首个参数表示
-- 纠纷可能引发治安或者刑事案件，第二个参数表示已立即派员与患者或其近亲属沟通。
@[reducible]
def disputeResponse (caseRisk immediateCommunication timelyDirectorResponse : Bool) : Prop :=
  immediateCommunication = true ∧ (caseRisk = false ∨ timelyDirectorResponse = true)

theorem escalatedDisputeNeedsBothActions (communication directorResponse : Bool) :
    disputeResponse true communication directorResponse ↔
      communication = true ∧ directorResponse = true := by
  simp [disputeResponse]

example : disputeResponse true true true := by decide
example : disputeResponse false true false := by decide
example : ¬ disputeResponse true true false := by decide
example : ¬ disputeResponse false false true := by decide
```

</details>

### [北京市单用途预付卡管理条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e)

2021年11月26日通过，2022年6月1日起施行。

> 第十六条　消费者自购买预付卡之日起七日内未兑付商品或者服务的，有权要求经营者退卡，经营者应当自消费者要求退卡之日起五日内一次性全额退回预收款；消费者因购买预付卡获得的赠品或者赠送的服务，应当退回或者支付合理的价款。

[第 16 条 · 退卡后的全额退款期限（节选建模） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十六条。以已适用本条且消费者已要求退卡为前提。金额使用同一货币单位，
退款天数从退卡请求起算。赠品、赠送服务的处理不在本模型范围内。 -/
def coolingOffRefundComplies
    (elapsedDays advancePaid refunded : Nat) (inOnePayment : Prop) : Prop :=
  elapsedDays ≤ 5 ∧ refunded = advancePaid ∧ inOnePayment

theorem coolingOffRefundDeadline (elapsedDays advancePaid : Nat) :
    coolingOffRefundComplies elapsedDays advancePaid advancePaid True ↔ elapsedDays ≤ 5 := by
  simp [coolingOffRefundComplies]

example : coolingOffRefundComplies 5 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 6 100 100 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 99 True := by unfold coolingOffRefundComplies; decide
example : ¬ coolingOffRefundComplies 5 100 100 False := by unfold coolingOffRefundComplies; decide
```

</details>

> 第十七条　符合下列情形之一，消费者要求退款的，经营者应当按照约定期限一次性退回预收款余额；没有约定或者约定不明确的，应当自消费者提出退款要求之日起十五日内退回：
>
> （一）经营者未按照约定提供商品或者服务的；
>
> （二）双方协商一致的；
>
> （三）法律规定可以解除合同的其他情形。
>
> 余额不足以兑付单次最低消费项目的，依照本条前款规定处理。

[第 17 条 · 第一款、第二款（节选） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 请求退款与四项退款条件均由外部认定。none 表示没有约定期限或约定不明，
some 表示已经确定可适用的约定期限。结果表示一次性退回余额的期限。 -/
def balanceRefundDeadline (requested failedToProvide agreedToRefund
    otherGroundForTermination belowMinimumPurchase : Bool)
    (agreedDays : Option Nat) : Option Nat :=
  if requested &&
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase)
  then some (agreedDays.getD 15)
  else none

theorem defaultRefundDeadline
    (failedToProvide agreedToRefund otherGroundForTermination belowMinimumPurchase : Bool) :
    balanceRefundDeadline true failedToProvide agreedToRefund otherGroundForTermination
      belowMinimumPurchase none = some 15 ↔
      (failedToProvide || agreedToRefund || otherGroundForTermination || belowMinimumPurchase) =
        true := by
  cases failedToProvide <;> cases agreedToRefund <;>
    cases otherGroundForTermination <;> cases belowMinimumPurchase <;> decide

example : balanceRefundDeadline true false false false true none = some 15 := by decide
example : balanceRefundDeadline true true false false false (some 20) = some 20 := by decide
example : balanceRefundDeadline true false false false false none = none := by decide
example : balanceRefundDeadline false true false false false none = none := by decide
```

</details>

> 第二十五条　消费者向有关行业主管部门或者执法部门投诉的，有关部门应当自收到投诉之日起七个工作日内予以处理，并将处理结果告知消费者。

[第 25 条 · 全文 · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 收到消费者投诉后，工作日数由外部日历计算。工作日期限针对处理行为。 -/
def complaintHandlingComplies (elapsedWorkdays : Nat) (resultNotified : Prop) : Prop :=
  elapsedWorkdays ≤ 7 ∧ resultNotified

theorem complaintProcessingDeadline (elapsedWorkdays : Nat) :
    complaintHandlingComplies elapsedWorkdays True ↔ elapsedWorkdays ≤ 7 := by
  simp [complaintHandlingComplies]

example : complaintHandlingComplies 7 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 8 True := by unfold complaintHandlingComplies; decide
example : ¬ complaintHandlingComplies 7 False := by unfold complaintHandlingComplies; decide
```

</details>

> 第二十八条　经营者违反本条例第十一条规定发行预付卡或者为消费者办理续卡的，责令立即停止发卡、续卡，处两万元以上十万元以下罚款；情节严重的，责令停业。

[第 28 条 · 罚款金额（节选建模） · 查看 Lean 形式化](北京市单用途预付卡管理条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 以已认定违反第十一条规定发卡或续卡为前提，罚款金额以人民币元计。 -/
def article28FineInRange (yuan : Nat) : Prop :=
  20000 ≤ yuan ∧ yuan ≤ 100000

theorem article28FineOffset (yuan : Nat) :
    article28FineInRange yuan ↔ ∃ offset ≤ 80000, yuan = 20000 + offset := by
  unfold article28FineInRange
  constructor
  · intro ⟨lower, upper⟩
    exact ⟨yuan - 20000, by omega, by omega⟩
  · rintro ⟨offset, bound, rfl⟩
    omega

example : article28FineInRange 20000 := by unfold article28FineInRange; decide
example : article28FineInRange 100000 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 19999 := by unfold article28FineInRange; decide
example : ¬ article28FineInRange 100001 := by unfold article28FineInRange; decide
```

</details>

### [北京市危险废物污染环境防治条例](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955)

国家库镜像公布日 2020-06-05，施行日 2020-09-01。

> 第三十六条　违反本条例第十三条第一款第（一）项规定的，由区生态环境主管部门责令改正或者限制生产、停产整治，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业或者关闭。
> 违反本条例第十三条第一款第（二）项、第（四）项规定的，由区生态环境主管部门责令改正，处二十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
> 违反本条例第十三条第一款第（三）项、第（五）项规定的，由区生态环境主管部门责令限期改正，处五万元以上二十万元以下罚款。
> 违反本条例第十三条第二款规定的，由区生态环境主管部门责令限期移交危险废物管理台账；逾期不移交的，对单位负责人处二万元以上十万元以下罚款。

[第 36 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市危险废物污染环境防治条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十万元以上一百万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五万元以上二十万元以下罚款」、4 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 4 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount36 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount36 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount36 4 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 19999999, amount36 1 20000000, amount36 1 100000000, amount36 1 100000001) =
    (false, true, true, false) := by decide
example : (amount36 2 19999999, amount36 2 20000000, amount36 2 100000000, amount36 2 100000001) =
    (false, true, true, false) := by decide
example : (amount36 3 4999999, amount36 3 5000000, amount36 3 20000000, amount36 3 20000001) =
    (false, true, true, false) := by decide
example : (amount36 4 1999999, amount36 4 2000000, amount36 4 10000000, amount36 4 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十八条　违反本条例第十七条第一款规定，未及时收集、接收危险废物，或者无故拒收危险废物的，由区生态环境主管部门责令限期改正，处二万元以上十万元以下罚款。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市危险废物污染环境防治条例.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 1999999, amount38 1 2000000, amount38 1 10000000, amount38 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十条　违反本条例第二十一条第（一）项规定的，由区生态环境主管部门责令改正，处所需处置费用三倍以上五倍以下罚款，所需处置费用不足二十万元的，按二十万元计算，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
> 违反本条例第二十一条第（二）项、第（三）项、第（六）项规定的，由区生态环境主管部门责令改正，处二十万元以上一百万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
> 违反本条例第二十一条第（四）项规定的，由区生态环境主管部门责令停止违法行为，限期改正，没收违法所得，并处二十万元以上一百万元以下罚款。
> 违反本条例第二十一条第（五）项规定的，由区生态环境主管部门责令改正，处五万元以上二十万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。

[第 40 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市危险废物污染环境防治条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十万元以上一百万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount40 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount40 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 19999999, amount40 1 20000000, amount40 1 100000000, amount40 1 100000001) =
    (false, true, true, false) := by decide
example : (amount40 2 19999999, amount40 2 20000000, amount40 2 100000000, amount40 2 100000001) =
    (false, true, true, false) := by decide
example : (amount40 3 4999999, amount40 3 5000000, amount40 3 20000000, amount40 3 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十二条　违反本条例第二十五条第二款规定的，由区生态环境主管部门责令限期改正，处二万元以上十万元以下罚款。

[第 42 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市危险废物污染环境防治条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 1999999, amount42 1 2000000, amount42 1 10000000, amount42 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市古树名木保护管理条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf)

1998年6月5日通过，2019年7月26日修正。

> 第二条　本条例所称古树，是指树龄在百年以上的树木。凡树龄在三百年以上的树木为一级古树；其余的为二级古树。

[第 2 条 · 第一款（节选） · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 仅按第一款计算树龄分级，输入为以年计的树龄。 -/
def gradeByAge (age : Nat) : Option Nat :=
  if 300 ≤ age then some 1 else if 100 ≤ age then some 2 else none

theorem firstGrade_iff (age : Nat) : gradeByAge age = some 1 ↔ 300 ≤ age := by
  by_cases first : 300 ≤ age
  · simp [gradeByAge, first]
  · by_cases second : 100 ≤ age <;> simp [gradeByAge, first, second]

example : gradeByAge 99 = none := by decide
example : gradeByAge 100 = some 2 := by decide
example : gradeByAge 299 = some 2 := by decide
example : gradeByAge 300 = some 1 := by decide
```

</details>

> 第十条　古树名木管护费用由管护责任单位或者个人负担；抢救、复壮费用，管护责任单位或者个人负担确有困难的，由园林绿化部门给予补贴。

[第 10 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive Expense where
  | routineCare
  | rescue
  | rehabilitation

def subsidyRequired (expense : Expense) (establishedHardship : Bool) : Bool :=
  match expense with
  | .routineCare => false
  | .rescue | .rehabilitation => establishedHardship

theorem routineCareNoSubsidy (hardship : Bool) :
    subsidyRequired .routineCare hardship = false := rfl

example : subsidyRequired .rescue true = true := rfl
example : subsidyRequired .rehabilitation false = false := rfl
```

</details>

> 第十五条　建设项目涉及古树名木的，在规划、设计和施工、安装中，应当采取避让保护措施。避让保护措施由建设单位报园林绿化部门批准，未经批准，不得施工。
> 　　因特殊情况确需迁移古树名木的，应当经市园林绿化部门审核，报市人民政府批准后，办理移植许可证，按照古树名木移植的有关规定组织施工。移植所需费用，由建设单位承担。

[第 15 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def constructionMayProceed (involvesProtectedTree avoidsAndProtects approved : Bool) : Bool :=
  !involvesProtectedTree || (avoidsAndProtects && approved)

def transplantMayProceed
    (exceptionalNecessity cityDepartmentReviewed cityGovernmentApproved
      permit compliesWithTransplantRules : Bool) : Bool :=
  exceptionalNecessity && cityDepartmentReviewed && cityGovernmentApproved &&
    permit && compliesWithTransplantRules

theorem transplantRequiresPermit (compliesWithTransplantRules : Bool) :
    transplantMayProceed true true true false compliesWithTransplantRules = false := rfl

example : constructionMayProceed true true false = false := rfl
example : constructionMayProceed true true true = true := rfl
example : transplantMayProceed true true true true true = true := rfl
example : transplantMayProceed true false true true true = false := rfl
```

</details>

> 第二十条　违反本条例第十二条第(六)项规定，砍伐古树名木的，由城市管理综合执法部门处以损失额3倍至5倍的罚款。

[第 20 条 · 全条 · 查看 Lean 形式化](北京市古树名木保护管理条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 以同一最小货币单位表示已认定的损失额与拟处罚款金额。 -/
def fellingFineInRange (loss fine : Nat) : Prop :=
  3 * loss ≤ fine ∧ fine ≤ 5 * loss

instance (loss fine : Nat) : Decidable (fellingFineInRange loss fine) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem fellingFineEndpoints (loss : Nat) :
    fellingFineInRange loss (3 * loss) ∧ fellingFineInRange loss (5 * loss) := by
  unfold fellingFineInRange
  omega

example : fellingFineInRange 100 300 := by decide
example : fellingFineInRange 100 500 := by decide
example : ¬ fellingFineInRange 100 299 := by decide
example : ¬ fellingFineInRange 100 501 := by decide
```

</details>

### [北京市可再生能源开发利用条例](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d)

2025年3月26日通过，2025年5月1日起施行。

> 第八条　市发展改革部门应当会同经济和信息化、规划和自然资源、城市管理、水务、气象等部门和区人民政府，对本市可再生能源的类型、分布情况、应用领域等资源情况开展调查。
>
> 可再生能源资源的调查结果应当公布，但国家和本市规定需要保密的内容除外。

[第 8 条 · 第二款 · 查看 Lean 形式化](北京市可再生能源开发利用条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
@[reducible]
def disclosureRequired (nationallySecret municipallySecret : Bool) : Prop :=
  nationallySecret = false ∧ municipallySecret = false

theorem municipalSecrecyExceptsDisclosure (nationallySecret : Bool) :
    ¬ disclosureRequired nationallySecret true := by
  simp [disclosureRequired]

example : disclosureRequired false false := by decide
example : ¬ disclosureRequired true false := by decide
```

</details>

> 第二十四条　建设项目需要编制固定资产投资项目节能报告的，建设单位应当在节能报告中明确可再生能源开发利用情况，发展改革部门应当依法进行审查。

[第 24 条 · 全文 · 查看 Lean 形式化](北京市可再生能源开发利用条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
@[reducible]
def energyReportObligationsMet (reportRequired renewableUseStated lawfullyReviewed : Bool) : Prop :=
  reportRequired = true → renewableUseStated = true ∧ lawfullyReviewed = true

theorem requiredReportNeedsDisclosureAndReview {stated reviewed : Bool}
    (h : energyReportObligationsMet true stated reviewed) :
    stated = true ∧ reviewed = true := h rfl

example : energyReportObligationsMet true true true := by decide
example : ¬ energyReportObligationsMet true true false := by decide
example : energyReportObligationsMet false false false := by decide
```

</details>

> 第三十四条　本市优化可再生能源开发利用项目的相关审批程序，简化申报材料，缩短审批时间。
>
> 在固定资产投资项目立项手续中，对建设项目主体工程已经明确可再生能源开发利用内容的，不再单独办理可再生能源项目立项手续。

[第 34 条 · 第二款 · 查看 Lean 形式化](北京市可再生能源开发利用条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
@[reducible]
def separateProjectApprovalDispensedWith
    (inFixedAssetApproval specifiedInMainWorks : Bool) : Prop :=
  inFixedAssetApproval = true ∧ specifiedInMainWorks = true

theorem specifiedInMainWorksDispensesWithSeparateApproval {specified : Bool}
    (h : specified = true) : separateProjectApprovalDispensedWith true specified :=
  ⟨rfl, h⟩

example : separateProjectApprovalDispensedWith true true := by decide
example : ¬ separateProjectApprovalDispensedWith true false := by decide
example : ¬ separateProjectApprovalDispensedWith false true := by decide
```

</details>

### [北京市司法鉴定管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d)

国家库镜像公布日 2020-09-25，施行日 2021-01-01。

> 第三十五条　违反本条例第九条规定，个人、法人或者其他组织未经登记从事司法鉴定业务的，由市司法行政部门责令停止违法活动；有违法所得的，没收违法所得，并处三万元以上五万元以下罚款；没有违法所得的，处一万元以上三万元以下罚款。

[第 35 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市司法鉴定管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上五万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) ∧
    (amount35 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 2999999, amount35 1 3000000, amount35 1 5000000, amount35 1 5000001) =
    (false, true, true, false) := by decide
example : (amount35 2 999999, amount35 2 1000000, amount35 2 3000000, amount35 2 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市各级人民代表大会常务委员会监督条例](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a)

国家库镜像公布日 2026-07-31，施行日 2026-09-01。

> 第五十一条　制定机关应当依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案的机构和人员，加强规范性文件报送备案工作。
> 制定机关应当自规范性文件公布之日起三十日内，按照规定报送纸质材料一式两份，并通过备案审查信息平台报送电子文本。报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草或者修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。发布规范性文件公告的，应当报送公告。
> 制定机关应当于每年一月底前，向接受规范性文件备案的常务委员会报送上一年度制定、修改和废止文件的发文目录。

[第 51 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自规范性文件公布之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft51 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue51 (elapsed : Nat) :
    ((∃ r : Int, daysLeft51 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft51] <;> omega

example : (daysLeft51 1 false 29, daysLeft51 1 false 30, daysLeft51 1 false 31, daysLeft51 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十四条　备案审查工作机构应当自收到报送备案材料之日起十日内进行形式审查。对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。对不符合格式标准、要求的，暂缓备案登记并以电子指令通知制定机关补充报送或者重新报送，制定机关应当自收到电子指令之日起十日内补充报送或者重新报送。对不属于备案范围的，应当以电子指令退回并说明理由。
> 备案审查工作机构对备案的规范性文件，应当自登记之日起五个工作日内，分送有关专门委员会、常务委员会工作机构开展审查。有关专门委员会、常务委员会工作机构对分送的规范性文件，应当于三十日内向备案审查工作机构反馈书面审查意见。情况复杂需要延长的，应当经相关负责人批准并及时告知备案审查工作机构。延长期限一般不得超过三十日。
> 备案审查工作机构应当自备案登记之日起三个月内完成审查工作。情况复杂需要延长的，应当经备案审查工作机构负责人批准。延长期限一般不得超过三个月。

[第 54 条 · 原定期限余量（3 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到报送备案材料之日起十日内」、2 号「自收到电子指令之日起十日内」、3 号「自登记之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft54 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | 2, false => some (10 - (elapsed : Int))
  | 3, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue54 (elapsed : Nat) :
    ((∃ r : Int, daysLeft54 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft54 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft54 3 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp [daysLeft54] <;> omega

example : (daysLeft54 1 false 9, daysLeft54 1 false 10, daysLeft54 1 false 11, daysLeft54 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft54 2 false 9, daysLeft54 2 false 10, daysLeft54 2 false 11, daysLeft54 2 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft54 3 true 4, daysLeft54 3 true 5, daysLeft54 3 true 6, daysLeft54 3 false 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十六条　书面提出审查要求、审查建议的，应当写明要求或者建议审查的规范性文件名称、审查的事项和理由，以及审查要求或者审查建议提起人的名称、姓名、联系方式等基本信息。对审查要求、审查建议内容不完整的，备案审查工作机构应当自收到之日起五个工作日内告知补充。对不属于规范性文件的，不予登记并告知理由。
> 备案审查工作机构对属于本级人民代表大会常务委员会审查范围的审查要求、审查建议，应当及时组织研究处理，提出意见。对不属于本级人民代表大会常务委员会审查范围的审查建议，告知审查建议提起人向有权审查的机关提出。

[第 56 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft56 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue56 (elapsed : Nat) :
    ((∃ r : Int, daysLeft56 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft56] <;> omega

example : (daysLeft56 1 true 4, daysLeft56 1 true 5, daysLeft56 1 true 6, daysLeft56 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十七条　审查建议有下列情形之一的，可以不启动审查程序：
> （一）建议审查的理由不明确或者明显不成立；
> （二）此前就同一事项已经进行过审查，并有审查结论；
> （三）建议审查的规范性文件相关规定已经修改或者废止；
> （四）制定机关已经同意修改或者废止建议审查的规范性文件并提出书面处理计划；
> （五）不需要启动审查程序的其他情形。
> 不启动审查程序的，备案审查工作机构应当自作出决定之日起十日内告知审查建议提起人，并说明理由。

[第 57 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自作出决定之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft57 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue57 (elapsed : Nat) :
    ((∃ r : Int, daysLeft57 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft57] <;> omega

example : (daysLeft57 1 false 9, daysLeft57 1 false 10, daysLeft57 1 false 11, daysLeft57 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十九条　备案审查工作机构对有关机关按照规定移送的规范性文件，应当接收处理。对不属于本级人民代表大会常务委员会审查范围的，应当自收到之日起十日内移送有权审查机关处理。移送时，可以提出研究处理的意见和建议。

[第 59 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft59 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue59 (elapsed : Nat) :
    ((∃ r : Int, daysLeft59 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft59] <;> omega

example : (daysLeft59 1 false 9, daysLeft59 1 false 10, daysLeft59 1 false 11, daysLeft59 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第六十三条　制定机关按照书面审查意见、处理计划修改或者废止规范性文件的，应当自修改或者废止之日起三十日内向常务委员会书面报告，并将修改后的规范性文件报送备案。
> 制定机关未按照书面审查意见、处理计划修改或者废止规范性文件的，备案审查工作机构、专门委员会、常务委员会工作机构可以依法提出下列建议、议案，由主任会议决定提请常务委员会会议审议：
> （一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；
> （二）要求制定机关自行修改完善有关规范性文件，或者要求制定机关进行清理；
> （三）依法予以撤销。
> 经常务委员会会议审议，认为规范性文件存在本条例第五十二条所列情形，予以撤销的，常务委员会作出的撤销决定，应当向社会公布；常务委员会要求修改、废止、清理规范性文件的，有关国家机关应当及时处理，并在处理后三十日内向常务委员会书面报告。
> 规范性文件被纠正或者撤销后，其他规范性文件存在相同问题的，制定机关应当及时修改或者废止。

[第 63 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自修改或者废止之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft63 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue63 (elapsed : Nat) :
    ((∃ r : Int, daysLeft63 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft63] <;> omega

example : (daysLeft63 1 false 29, daysLeft63 1 false 30, daysLeft63 1 false 31, daysLeft63 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第六十八条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作，由常务委员会会议审议。备案审查工作报告应当包括接收备案、开展审查、对规范性文件的纠正处理、开展备案审查制度和能力建设等内容。
> 备案审查工作报告及上一年度规范性文件备案目录，应当通过本级人民代表大会常务委员会公报或者网站，向社会公布。
> 备案审查工作机构应当自备案审查工作报告审议结束之日起三十日内，向上一级人民代表大会常务委员会报告听取和审议备案审查工作报告的情况。
> 人民政府、监察委员会、人民法院、人民检察院应当每年以适当方式，向本级人民代表大会或者人民代表大会常务委员会报告备案审查工作。

[第 68 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会监督条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自备案审查工作报告审议结束之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft68 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue68 (elapsed : Nat) :
    ((∃ r : Int, daysLeft68 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft68] <;> omega

example : (daysLeft68 1 false 29, daysLeft68 1 false 30, daysLeft68 1 false 31, daysLeft68 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市各级人民代表大会常务委员会规范性文件备案审查条例](https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb)

国家库镜像公布日 2024-09-27，施行日 2024-11-01。

> 第十一条　规范性文件应当自公布之日起三十日内报送备案。
> 报送备案材料包括备案报告、规范性文件正式文本、有关修改或者废止的决定、规范性文件起草和修改情况的说明、制定或者修改规范性文件的主要依据以及其他参考资料等。有公布该规范性文件公告的，还应当报送公告。
> 报送备案材料，应当按照规定格式标准、要求，报送纸质材料一式两份，并通过备案审查信息平台报送电子文本。

[第 11 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自公布之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 false 29, daysLeft11 1 false 30, daysLeft11 1 false 31, daysLeft11 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第十二条　备案审查工作机构应当自收到报送备案材料之日起十日内进行形式审查。对符合备案要求的，予以登记、存档，并通过备案审查信息平台反馈电子回执。
> 对不属于备案范围的规范性文件，应当以电子指令退回并说明理由。对不符合格式标准、要求的，暂缓备案登记并以电子指令通知制定机关补充报送或者重新报送。制定机关应当自收到电子指令之日起十日内补充报送或者重新报送。

[第 12 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到报送备案材料之日起十日内」、2 号「自收到电子指令之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft12 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | 2, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue12 (elapsed : Nat) :
    ((∃ r : Int, daysLeft12 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) ∧
    ((∃ r : Int, daysLeft12 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft12] <;> omega

example : (daysLeft12 1 false 9, daysLeft12 1 false 10, daysLeft12 1 false 11, daysLeft12 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft12 2 false 9, daysLeft12 2 false 10, daysLeft12 2 false 11, daysLeft12 2 true 10) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第十七条　备案审查工作机构对有关机关按照规定移送的规范性文件，应当接收处理。对不属于本级人民代表大会常务委员会审查范围的规范性文件，应当自收到之日起十日内移送有权审查机关处理。移送时，可以提出研究处理的意见和建议。

[第 17 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft17 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue17 (elapsed : Nat) :
    ((∃ r : Int, daysLeft17 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft17] <;> omega

example : (daysLeft17 1 false 9, daysLeft17 1 false 10, daysLeft17 1 false 11, daysLeft17 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第二十二条　备案审查工作机构对备案登记的规范性文件，应当进行主动审查，并自登记之日起五个工作日内，按照职责分工，分送有关人民代表大会专门委员会、常务委员会工作机构开展同步审查。
> 开展依申请审查、移送审查、专项审查、联合审查，备案审查工作机构可以将规范性文件分送有关人民代表大会专门委员会、常务委员会工作机构审查。

[第 22 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自登记之日起五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft22 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue22 (elapsed : Nat) :
    ((∃ r : Int, daysLeft22 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft22] <;> omega

example : (daysLeft22 1 true 4, daysLeft22 1 true 5, daysLeft22 1 true 6, daysLeft22 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第二十五条　经研究，审查建议有下列情形之一的，可以不启动审查程序：
> （一）建议审查的理由不明确或者明显不成立；
> （二）此前就同一事项已经进行过审查，并有审查结论；
> （三）建议审查的规范性文件相关规定已经修改或者废止；
> （四）制定机关已经同意修改或者废止建议审查的规范性文件并提出书面处理计划；
> （五）不需要启动审查程序的其他情形。
> 不启动审查程序的，备案审查工作机构应当自作出决定之日起十日内告知审查建议提起人，并说明理由。

[第 25 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自作出决定之日起十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft25 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (10 - (elapsed : Int))
  | _, _ => none

theorem notOverdue25 (elapsed : Nat) :
    ((∃ r : Int, daysLeft25 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 10) := by
  all_goals simp [daysLeft25] <;> omega

example : (daysLeft25 1 false 9, daysLeft25 1 false 10, daysLeft25 1 false 11, daysLeft25 1 true 10) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第三十条　制定机关按照书面审查意见、处理计划修改或者废止规范性文件的，应当自修改或者废止之日起三十日内向人民代表大会常务委员会书面报告，并将修改后的规范性文件报送备案。

[第 30 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L116)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自修改或者废止之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft30 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue30 (elapsed : Nat) :
    ((∃ r : Int, daysLeft30 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft30] <;> omega

example : (daysLeft30 1 false 29, daysLeft30 1 false 30, daysLeft30 1 false 31, daysLeft30 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十条　备案审查工作机构应当每年向本级人民代表大会常务委员会报告备案审查工作，由常务委员会会议审议。
> 备案审查工作报告应当包括接收备案、开展审查、对规范性文件的纠正处理、开展备案审查制度和能力建设等内容。
> 备案审查工作报告及上一年度规范性文件备案目录，应当通过本级人民代表大会常务委员会公报或者网站，向社会公布。
> 备案审查工作机构应当自备案审查工作报告审议结束之日起三十日内将本级人民代表大会常务委员会听取和审议备案审查工作报告的情况，报告上一级人民代表大会常务委员会。

[第 40 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L134)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自备案审查工作报告审议结束之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft40 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue40 (elapsed : Nat) :
    ((∃ r : Int, daysLeft40 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft40] <;> omega

example : (daysLeft40 1 false 29, daysLeft40 1 false 30, daysLeft40 1 false 31, daysLeft40 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市国家工作人员宪法宣誓组织办法](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9)

2015年11月27日通过，2018年3月30日修正。

> 第八条　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式应当奏唱中华人民共和国国歌。
> 宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。诵读誓词后，宣誓人报出自己姓名。

[第 8 条 · 全文 · 查看 Lean 形式化](北京市国家工作人员宪法宣誓组织办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本模型判断第八条首段的场所和国歌要求。
@[reducible]
def venueAndAnthemCompliant (solemn flag emblem anthem : Bool) : Prop :=
  solemn = true ∧ (flag = true ∨ emblem = true) ∧ anthem = true

theorem flagOrEmblemStillRequiresAnthem (solemn flag emblem : Bool) :
    ¬ venueAndAnthemCompliant solemn flag emblem false := by
  simp [venueAndAnthemCompliant]

example : venueAndAnthemCompliant true true false true := by decide
example : venueAndAnthemCompliant true false true true := by decide
example : ¬ venueAndAnthemCompliant true false false true := by decide
```

</details>

> 第九条　由市人民代表大会会议主席团组织的宣誓仪式，一般在市人民代表大会全体会议上进行。
> 新一届市人大常委会组成人员和市人民代表大会专门委员会组成人员的集体宣誓可以分批进行，主任、副主任、秘书长的集体宣誓，由市人大常委会主任领誓，市人大常委会委员、市人民代表大会专门委员会组成人员的集体宣誓，由一人领誓；市长、副市长的集体宣誓，由市长领誓；市监察委员会主任、市高级人民法院院长分别单独宣誓。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市国家工作人员宪法宣誓组织办法.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于市人大会议主席团组织的这两类职务的仪式。
@[reducible]
def individualOathsCompliant (commissionHeadIndividual courtHeadIndividual : Bool) : Prop :=
  commissionHeadIndividual = true ∧ courtHeadIndividual = true

theorem commissionAndCourtHeadsSwearIndividually (commissionHead courtHead : Bool)
    (jointOath : commissionHead = false ∨ courtHead = false) :
    ¬ individualOathsCompliant commissionHead courtHead := by
  intro compliant
  rcases jointOath with h | h
  · simp [h, individualOathsCompliant] at compliant
  · simp [h, individualOathsCompliant] at compliant

example : individualOathsCompliant true true := by decide
example : ¬ individualOathsCompliant true false := by decide
example : ¬ individualOathsCompliant false true := by decide
```

</details>

> 第十条　由市人大常委会主任会议组织的宣誓仪式，一般在市人大常委会全体会议上进行。
> 市人民检察院检察长经最高人民检察院检察长提请全国人大常委会批准后单独宣誓。
> 新一届市人大常委会代表资格审查委员会组成人员、副秘书长和各工作机构主任、副主任的集体宣誓，由一人领誓；其中，同时担任市人大常委会、市人民代表大会专门委员会组成人员，在市人民代表大会会议期间已经进行宪法宣誓的，可以不再进行。
> 新一届市人民政府秘书长和组成部门的局长、主任的集体宣誓，由秘书长领誓；市监察委员会副主任、委员，市各中级人民法院、北京知识产权法院院长和市人民检察院各分院检察长的集体宣誓，由一人领誓。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市国家工作人员宪法宣誓组织办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于第三段所列新一届市人大常委会代表资格审查委员会组成人员、
-- 副秘书长和各工作机构主任、副主任。兼任身份须依第三段核实。
@[reducible]
def maySkipRepeatOath (qualifyingConcurrentRole alreadySwornDuringAssembly : Bool) : Prop :=
  qualifyingConcurrentRole = true ∧ alreadySwornDuringAssembly = true

theorem repeatOathExemptionRequiresPriorOath (alreadySworn : Bool) :
    maySkipRepeatOath true alreadySworn ↔ alreadySworn = true := by
  simp [maySkipRepeatOath]

example : maySkipRepeatOath true true := by decide
example : ¬ maySkipRepeatOath true false := by decide
example : ¬ maySkipRepeatOath false true := by decide
```

</details>

> 第十三条　宪法宣誓应当在国家工作人员依照法定程序产生后及时进行，一般不超过三十日。

[第 13 条 · 全文 · 查看 Lean 形式化](北京市国家工作人员宪法宣誓组织办法.lean#L72)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 参数为依法产生后至宣誓所经日数，仅判断通常的三十日上限。
@[reducible]
def withinOrdinaryOathPeriod (daysAfterLawfulSelection : Nat) : Prop :=
  daysAfterLawfulSelection ≤ 30

theorem thirtiethDayMeetsOrdinaryTimeLimit :
    withinOrdinaryOathPeriod 30 ∧ ¬ withinOrdinaryOathPeriod 31 := by decide

example : withinOrdinaryOathPeriod 1 := by decide
example : ¬ withinOrdinaryOathPeriod 45 := by decide
```

</details>

### [北京市国际交往语言环境建设条例](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb)

国家库镜像公布日 2021-11-26，施行日 2022-01-01。

> 第三十条　违反本条例第十六条第一款规定，公共场所标识单独使用外语的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处五千元以上一万元以下罚款。

[第 30 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市国际交往语言环境建设条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount30 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset30 (fen : Nat) :
    (amount30 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount30, decide_eq_true_eq] <;> omega

example : (amount30 1 499999, amount30 1 500000, amount30 1 1000000, amount30 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十一条　违反本条例第十七条第一款规定，应当设置、使用公共场所外语标识而未设置、使用的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处二千元以上五千元以下罚款。

[第 31 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市国际交往语言环境建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount31 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset31 (fen : Nat) :
    (amount31 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount31, decide_eq_true_eq] <;> omega

example : (amount31 1 199999, amount31 1 200000, amount31 1 500000, amount31 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十二条　违反本条例第十八条规定，公共场所外语标识含有禁止性内容的，由城市管理综合执法机构责令改正，处五千元以上一万元以下罚款；情节严重、造成恶劣影响的，处一万元以上三万元以下罚款；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任。

[第 32 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市国际交往语言环境建设条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount32 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset32 (fen : Nat) :
    (amount32 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount32 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount32, decide_eq_true_eq] <;> omega

example : (amount32 1 499999, amount32 1 500000, amount32 1 1000000, amount32 1 1000001) =
    (false, true, true, false) := by decide
example : (amount32 2 999999, amount32 2 1000000, amount32 2 3000000, amount32 2 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十三条　违反本条例第十九条第一款规定，公共场所外语标识译写错误或者明显不当的，由城市管理综合执法机构责令改正；拒不改正的，给予警告，并可处二千元以上五千元以下罚款。

[第 33 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市国际交往语言环境建设条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount33 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset33 (fen : Nat) :
    (amount33 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount33, decide_eq_true_eq] <;> omega

example : (amount33 1 199999, amount33 1 200000, amount33 1 500000, amount33 1 500001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市图书馆条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1)

2002年7月18日通过。

> 第十七条
> 新建、改建、扩建公共图书馆应当适应图书馆应用现代科学技术进行管理和服务的需要，并符合下列基本要求：
>
> （一）市公共图书馆的建筑面积应当达到20000平方米以上，阅览座位应当达到1200席以上；
>
> （二）区公共图书馆的建筑面积应当达到5000平方米以上，阅览座位应当达到500席以上，县公共图书馆的建筑面积应当达到3000平方米以上，阅览座位应当达到300席以上；
>
> （三）街道、乡镇公共图书馆（室）的建筑面积应当达到100平方米以上，阅览座位应当达到30席以上。
>
> 其他各类图书馆的布局、馆舍面积和阅览座位按照有关规定执行。

[第 17 条 · 第一款第一项至第三项的数值要求 · 查看 Lean 形式化](北京市图书馆条例.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive PublicLibraryLevel where
  | municipal | district | county | streetOrTownship

/-- 用于新建、改建、扩建公共图书馆。面积以平方米计。 -/
def constructionMinimums (level : PublicLibraryLevel) : Nat × Nat :=
  match level with
  | .municipal => (20000, 1200)
  | .district => (5000, 500)
  | .county => (3000, 300)
  | .streetOrTownship => (100, 30)

def meetsConstructionMinimums (level : PublicLibraryLevel) (area seats : Nat) : Prop :=
  let (minArea, minSeats) := constructionMinimums level
  minArea ≤ area ∧ minSeats ≤ seats

theorem districtConstructionMinimums (area seats : Nat) :
    meetsConstructionMinimums .district area seats ↔ 5000 ≤ area ∧ 500 ≤ seats := by
  rfl

example : meetsConstructionMinimums .district 5000 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 4999 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 5000 499 := by simp [meetsConstructionMinimums, constructionMinimums]
example : meetsConstructionMinimums .streetOrTownship 100 30 := by simp [meetsConstructionMinimums, constructionMinimums]
```

</details>

> 第二十一条
> 公共图书馆应当每天向读者开放，其中市公共图书馆每周的开放时间不少于70小时，区、县公共图书馆每周的开放时间不少于63小时。
>
> 少年儿童图书馆每周的开放时间不少于43小时。在国家法定节假日和学生寒暑假期间，每天开放时间不少于8小时。
>
> 其他各类图书馆的开放时间按照各自主管部门的规定执行。

[第 21 条 · 第一款、第二款 · 查看 Lean 形式化](北京市图书馆条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 对每个自然日，开放时长和节假日或学生寒暑假的认定由事实给出。 -/
def childrensLibraryHours (weeklyHours : Nat) (holidayOrSchoolBreak : Nat → Prop)
    (dailyHours : Nat → Nat) : Prop :=
  43 ≤ weeklyHours ∧ ∀ day, holidayOrSchoolBreak day → 8 ≤ dailyHours day

def publicLibraryHours (level : PublicLibraryLevel) (weeklyHours : Nat)
    (openEveryDay : Prop) : Prop :=
  openEveryDay ∧
    match level with
    | .municipal => 70 ≤ weeklyHours
    | .district | .county => 63 ≤ weeklyHours
    | .streetOrTownship => True

theorem childrensLibraryShortHolidayFails (weeklyHours day : Nat)
    (holidayOrSchoolBreak : Nat → Prop) (dailyHours : Nat → Nat)
    (holiday : holidayOrSchoolBreak day) (shortHours : dailyHours day < 8) :
    ¬ childrensLibraryHours weeklyHours holidayOrSchoolBreak dailyHours :=
  fun compliant => Nat.not_le_of_lt shortHours (compliant.2 day holiday)

example : childrensLibraryHours 43 (fun _ => True) (fun _ => 8) := by
  simp [childrensLibraryHours]

example : ¬ childrensLibraryHours 43 (fun _ => True) (fun _ => 7) := by
  exact childrensLibraryShortHolidayFails 43 0 _ _ trivial (by decide)

example : publicLibraryHours .county 63 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 69 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 70 False := by simp [publicLibraryHours]
```

</details>

> 第二十二条
> 公共图书馆应当将本馆的服务对象、服务范围、开放时间等服务事项进行公示。因故变更开放时间或者闭馆的，至少应当提前3日进行公示。

[第 22 条 · 全文 · 查看 Lean 形式化](北京市图书馆条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 公示日和变更或闭馆日采用同一连续的日期编号。 -/
def publicNoticeCompliant (servicesPublished hoursChanged closed : Prop)
    (eventNoticeDay : Option Nat) (eventDay : Nat) : Prop :=
  servicesPublished ∧ ((hoursChanged ∨ closed) →
    ∃ noticeDay, eventNoticeDay = some noticeDay ∧ noticeDay + 3 ≤ eventDay)

theorem closureRequiresThreeDaysNotice (servicesPublished : Prop) (noticeDay eventDay : Nat) :
    publicNoticeCompliant servicesPublished False True (some noticeDay) eventDay ↔
      servicesPublished ∧ noticeDay + 3 ≤ eventDay := by
  simp [publicNoticeCompliant]

example : publicNoticeCompliant True False True (some 7) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True True False (some 8) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True False True none 10 := by simp [publicNoticeCompliant]
example : publicNoticeCompliant True False False none 10 := by simp [publicNoticeCompliant]
```

</details>

> 第三十条 读者在图书馆应当履行下列义务：
>
> （一）爱护馆藏文献信息资料和公共设施；
>
> （二）按照规定日期归还所借馆藏文献信息资料，超过规定日期的，应当按照规定交纳滞还费；
>
> （三）遵守图书馆有关维护公共秩序的规章制度。

[第 30 条 · 第二项 · 查看 Lean 形式化](北京市图书馆条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 到期日和实际归还日采用同一连续的日期编号。 -/
def lateFeeDueOnReturn (dueDay returnDay : Nat) : Prop :=
  dueDay < returnDay

theorem noLateFeeForTimelyReturn (dueDay returnDay : Nat) :
    ¬ lateFeeDueOnReturn dueDay returnDay ↔ returnDay ≤ dueDay := by
  exact Nat.not_lt

example : lateFeeDueOnReturn 10 11 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 10 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 9 := by simp [lateFeeDueOnReturn]
```

</details>

> 第四十条
> 首都图书馆是本市出版物版本的收藏单位。出版单位应当在公开出版物发行后2个月内，向首都图书馆送缴两套出版物。
>
> 首都图书馆应当在接到出版物之后进行公开展陈，展陈时间不得少于2个月。

[第 40 条 · 全文的送缴与展陈要求 · 查看 Lean 形式化](北京市图书馆条例.lean#L128)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 各日期以同一连续编号表示。送缴截止日为发行后两个月的截止日。 -/
def publicationDepositCompliant (issueDay depositDueDay depositDay copies : Nat) : Prop :=
  issueDay ≤ depositDay ∧ depositDay ≤ depositDueDay ∧ 2 ≤ copies

/-- 最早结束日为开始公开展陈后达到两个月的日期。 -/
def publicationDisplayCompliant (publicDisplay : Prop)
    (receiptDay startDay earliestEndDay endDay : Nat) : Prop :=
  publicDisplay ∧ receiptDay ≤ startDay ∧ earliestEndDay ≤ endDay

theorem exactDeadlinesSatisfyDepositAndDisplay
    (issueDay depositDueDay receiptDay startDay earliestEndDay : Nat)
    (issueBeforeDue : issueDay ≤ depositDueDay) (receivedBeforeStart : receiptDay ≤ startDay) :
    publicationDepositCompliant issueDay depositDueDay depositDueDay 2 ∧
      publicationDisplayCompliant True receiptDay startDay earliestEndDay earliestEndDay :=
  ⟨⟨issueBeforeDue, Nat.le_refl _, Nat.le_refl _⟩,
    ⟨trivial, receivedBeforeStart, Nat.le_refl _⟩⟩

example : publicationDepositCompliant 10 71 71 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 72 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 71 1 := by simp [publicationDepositCompliant]
example : publicationDisplayCompliant True 72 73 134 134 := by simp [publicationDisplayCompliant]
example : ¬ publicationDisplayCompliant True 72 73 134 133 := by simp [publicationDisplayCompliant]
```

</details>

### [北京市土壤污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c)

国家库镜像公布日 2022-09-23，施行日 2023-01-01。

> 第四十七条　违反本条例第十七条第一款规定，将污泥及相关产品、厨余垃圾用于种植食用农产品的，由区农业农村、园林绿化部门依据职责责令改正，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 999999, amount47 1 1000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十八条　违反本条例第二十三条第二款、第二十六条第二款、第二十七条第三款规定，有下列行为之一的，由生态环境部门责令改正，处以罚款；拒不改正的，责令停产整治：
> （一）土壤污染重点监管单位未建立土壤和地下水污染防治制度的；
> （二）土壤和地下水存在污染迹象或者污染物含量呈现上升趋势，土壤污染重点监管单位未采取移除污染源、防止污染扩散等措施，或者相关处置情况未及时报区生态环境部门的；
> （三）埋地储罐的所有者或者运营者未向区生态环境部门报告或者更新储存含有毒有害物质埋地储罐的基本信息的；
> （四）埋地储罐的所有者或者运营者发现物料泄漏或者地下水受到污染，未及时妥善处置的；
> （五）金矿等尾矿库运营、管理单位未按照规定开展环境风险评估，并将评估报告报区生态环境部门的。
> 有前款规定行为之一的，处二万元以上二十万元以下罚款；有前款第二项、第四项规定行为之一，造成严重后果的，处二十万元以上二百万元以下罚款。

[第 48 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上二百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 2000000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount48 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 180000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 1999999, amount48 1 2000000, amount48 1 20000000, amount48 1 20000001) =
    (false, true, true, false) := by decide
example : (amount48 2 19999999, amount48 2 20000000, amount48 2 200000000, amount48 2 200000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十九条　违反本条例第二十四条第二款规定，未按照国家有关技术规范完成土壤环境现状调查的，由区生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款。

[第 49 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount49 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 1999999, amount49 1 2000000, amount49 1 20000000, amount49 1 20000001) =
    (false, true, true, false) := by decide
example : (amount49 2 19999999, amount49 2 20000000, amount49 2 100000000, amount49 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十条　违反本条例第三十四条规定，未对污染物含量超过建设用地土壤污染风险管控标准筛选值的土壤采取风险防范措施的，由生态环境部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。

[第 50 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 999999, amount50 1 1000000, amount50 1 5000000, amount50 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十一条　违反本条例第三十六条第一款规定，土地使用权人未按照规定进行土壤污染状况调查的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，处二十万元以上一百万元以下罚款，并委托他人代为履行，所需费用由土地使用权人承担；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。

[第 51 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「二十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount51 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount51 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 1999999, amount51 1 2000000, amount51 1 20000000, amount51 1 20000001) =
    (false, true, true, false) := by decide
example : (amount51 2 19999999, amount51 2 20000000, amount51 2 100000000, amount51 2 100000001) =
    (false, true, true, false) := by decide
example : (amount51 3 499999, amount51 3 500000, amount51 3 2000000, amount51 3 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十二条　违反本条例第三十七条规定，开工建设与土壤污染风险管控和修复无关的项目的，由生态环境部门责令改正，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。

[第 52 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) ∧
    (amount52 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount52 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 9999999, amount52 1 10000000, amount52 1 50000000, amount52 1 50000001) =
    (false, true, true, false) := by decide
example : (amount52 2 49999999, amount52 2 50000000, amount52 2 100000000, amount52 2 100000001) =
    (false, true, true, false) := by decide
example : (amount52 3 499999, amount52 3 500000, amount52 3 2000000, amount52 3 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十三条　违反本条例第三十九条规定，土壤污染责任人未按照规定将风险管控、修复方案向区生态环境部门备案的，由区生态环境部门责令改正；拒不改正的，处一万元以上五万元以下罚款。

[第 53 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L149)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 999999, amount53 1 1000000, amount53 1 5000000, amount53 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十四条　违反本条例第四十一条第一款规定，修复实施单位未遵守有关规定转运污染土壤的，由生态环境部门责令改正，处十万元以上五十万元以下罚款；情节严重的，处五十万元以上一百万元以下罚款；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员处五千元以上二万元以下罚款。

[第 54 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L166)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) ∧
    (amount54 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount54 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 9999999, amount54 1 10000000, amount54 1 50000000, amount54 1 50000001) =
    (false, true, true, false) := by decide
example : (amount54 2 49999999, amount54 2 50000000, amount54 2 100000000, amount54 2 100000001) =
    (false, true, true, false) := by decide
example : (amount54 3 499999, amount54 3 500000, amount54 3 2000000, amount54 3 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　违反本条例第四十二条第三款规定，土壤污染责任人、土地使用权人未按照承诺的时限和措施完成转运污染土壤处置的，由生态环境部门责令改正，处未完成处置污染土壤所需费用三倍以上五倍以下罚款；未在承诺时限内完成效果评估的，由生态环境部门责令改正，处二万元以上二十万元以下罚款；未按照要求将效果评估报告备案的，由生态环境部门责令改正，拒不改正的，处一万元以上五万元以下罚款。

[第 55 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L192)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount55 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 1999999, amount55 1 2000000, amount55 1 20000000, amount55 1 20000001) =
    (false, true, true, false) := by decide
example : (amount55 2 999999, amount55 2 1000000, amount55 2 5000000, amount55 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十六条　违反本条例第四十五条规定，未如实记录从业单位和个人相关信息，未规范档案管理的，由生态环境部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市土壤污染防治条例.lean#L214)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 999999, amount56 1 1000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市地方金融监督管理条例](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5)

国家库镜像公布日 2021-04-16，施行日 2021-07-01。

> 第三十二条　地方金融组织经营活动存在重大金融风险隐患，且严重损害金融消费者合法权益的，市地方金融监督管理部门可以区别情形，对其采取下列措施，并在必要时向社会提示风险：
> （一）责令暂停部分业务、停止批准开办新业务；
> （二）暂停批准设立分支机构；
> （三）责令调整董事、监事和高级管理人员或者限制其权利；
> （四）暂停审批变更董事、监事和高级管理人员；
> （五）限制重大资产处置；
> （六）责令其暂停控股股东转让股权或者限制实际控制人、有关股东的权利；
> （七）责令暂停或者限制向股东、相关人员分配利润或者其他利益；
> （八）法律、行政法规以及国家规定的其他措施。
> 地方金融组织应当采取有效措施，及时消除重大金融风险隐患，保障金融消费者合法权益，并向市地方金融监督管理部门报告相关情况。市地方金融监督管理部门确认隐患已经消除的，应当自确认之日起三个工作日内解除措施，并告知地方金融组织。

[第 32 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L169)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自确认之日起三个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft32 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue32 (elapsed : Nat) :
    ((∃ r : Int, daysLeft32 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft32] <;> omega

example : (daysLeft32 1 true 2, daysLeft32 1 true 3, daysLeft32 1 true 4, daysLeft32 1 false 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十六条　违反本条例第十一条第三款规定，未经批准设立地方金融组织，或者从事、变相从事地方金融组织业务活动的，由市地方金融监督管理部门予以取缔或者责令停止经营，没收违法所得，违法所得五十万元以上的，处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五十万元的，处五十万元以上三百万元以下的罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五十万元以上三百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500000 * 100 ≤ fen ∧ fen ≤ 3000000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 250000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 49999999, amount46 1 50000000, amount46 1 300000000, amount46 1 300000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十七条　违反本条例第十三条规定，地方金融组织对相关事项未按照规定报经审批的，由市地方金融监督管理部门责令限期改正，处十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 9999999, amount47 1 10000000, amount47 1 50000000, amount47 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十八条　违反本条例第十四条规定，地方金融组织对相关事项未按照规定报经备案的，由市地方金融监督管理部门责令限期改正；逾期不改正的，处五万元以上二十万元以下的罚款；情节严重的，责令停业整顿。

[第 48 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 4999999, amount48 1 5000000, amount48 1 20000000, amount48 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十九条　违反本条例第十五条第二款规定，未经登记在名称或者经营范围中使用金融业务活动特征字样的，由市地方金融监督管理部门责令限期改正，没收违法所得，违法所得五万元以上的，处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五万元的，处五万元以上二十万元以下的罚款。

[第 49 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 4999999, amount49 1 5000000, amount49 1 20000000, amount49 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十条　违反本条例第十六条第一款规定，地方金融组织未遵守国家规定的业务经营和监督管理规则的，由市地方金融监督管理部门责令限期改正；逾期不改正的，处十万元以上一百万元以下的罚款，并可以责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。

[第 50 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 9999999, amount50 1 10000000, amount50 1 100000000, amount50 1 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十一条　违反本条例规定，地方金融组织有下列行为之一的，由市地方金融监督管理部门责令限期改正，没收违法所得，违法所得十万元以上的，处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足十万元的，处十万元以上五十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件：
> （一）违反本条例第十二条第二款规定，超越经营范围从事金融业务活动，出租、出借或者变相出租、出借金融业务活动经营许可证或者其他审批文件的；
> （二）违反本条例第二十条第一款规定，未依法保障金融消费者知情、自主选择等权益的；
> （三）违反本条例第二十一条规定开展营销宣传的。

[第 51 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 9999999, amount51 1 10000000, amount51 1 50000000, amount51 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十二条　违反本条例第十七条第二款规定，地方金融组织未及时报告其发生重大风险事件的，或者违反本条例第二十八条规定，地方金融组织未按照要求报送有关材料或者有关材料不真实、准确、完整的，由市地方金融监督管理部门责令限期改正，处五万元以上二十万元以下的罚款；逾期不改正的，责令停业整顿；情节严重的，吊销其经营许可证或者其他审批文件。

[第 52 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L118)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 4999999, amount52 1 5000000, amount52 1 20000000, amount52 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十三条　违反本条例第三十条第二款规定，相关人员拒绝或者拖延监管谈话，或者未如实回答监管谈话事项，由市地方金融监督管理部门责令限期改正，可以处一万元以上五万元以下的罚款；情节严重的，可以处一定期限的市场禁入。

[第 53 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L135)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 999999, amount53 1 1000000, amount53 1 5000000, amount53 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　市地方金融监督管理部门依据本条例对地方金融组织给予行政处罚的，根据具体情形，可以同时对负有直接责任的法定代表人、董事、监事、高级管理人员和其他直接责任人员处以罚款，没收违法所得，违法所得五万元以上的，处违法所得一倍以上五倍以下的罚款；没有违法所得或者违法所得不足五万元的，处一万元以上五万元以下的罚款；情节严重的，可以处一定期限的市场禁入。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市地方金融监督管理条例.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 999999, amount55 1 1000000, amount55 1 5000000, amount55 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市城乡规划条例](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0)

国家库镜像公布日 2021-09-24，施行日 2021-09-24。

> 第八十一条　设计单位为没有取得规划许可的建设工程提供用于施工的设计图纸，或者不按照规划许可的要求提供用于施工的设计图纸，由规划自然资源主管部门给予警告，并处十万元以上二十万元以下的罚款；情节严重的，处以二十万元以上五十万元以下罚款，并可责令停业整顿、降低资质等级，对直接责任人员给予警告，并处五千元以上五万元以下罚款，对于注册建筑师和其他专业技术人员可以吊销资格证书，五年内不予注册。

[第 81 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市城乡规划条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二十万元以上五十万元以下罚款」、3 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount81 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount81 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 9999999, amount81 1 10000000, amount81 1 20000000, amount81 1 20000001) =
    (false, true, true, false) := by decide
example : (amount81 2 19999999, amount81 2 20000000, amount81 2 50000000, amount81 2 50000001) =
    (false, true, true, false) := by decide
example : (amount81 3 499999, amount81 3 500000, amount81 3 5000000, amount81 3 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十五条　城镇建设项目的建设单位未按照规定在施工现场对外公示建设工程规划许可证、临时建设工程规划许可证、乡村建设规划许可证、临时乡村建设规划许可证及附件、附图的，由市人民政府确定的有关执法机关责令限期改正，可以并处五千元以上一万元以下罚款。

[第 85 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市城乡规划条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount85 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset85 (fen : Nat) :
    (amount85 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount85, decide_eq_true_eq] <;> omega

example : (amount85 1 499999, amount85 1 500000, amount85 1 1000000, amount85 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市城市基础设施特许经营条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610)

2005年12月1日通过，2006年3月1日起施行。

> 第十一条
> 实施机关按照实施方案，通过招标等公平竞争方式确定特许经营者并与之签订特许经营协议。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市城市基础设施特许经营条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于实施机关确定特许经营者并签约的程序，招标以外的方式也可满足公平竞争要求。
@[reducible]
def selectionProcedure (followsPlan fairCompetition agreementSigned : Bool) : Prop :=
  followsPlan = true ∧ fairCompetition = true ∧ agreementSigned = true

theorem selectionNeedsFairCompetition (fairCompetition : Bool) :
    selectionProcedure true fairCompetition true ↔ fairCompetition = true := by
  simp [selectionProcedure]

example : selectionProcedure true true true := by decide
example : ¬ selectionProcedure true false true := by decide
example : ¬ selectionProcedure true true false := by decide
```

</details>

> 第十三条
> 特许经营协议中约定的特许经营期限根据行业特点、经营规模、经营方式等因素确定，但最长不得超过三十年。

[第 13 条 · 全文 · 查看 Lean 形式化](北京市城市基础设施特许经营条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅检验条文的上限，具体期限由相关因素决定。
@[reducible]
def withinTermCap (years : Nat) : Prop := years ≤ 30

theorem maximumTermBoundary : withinTermCap 30 ∧ ¬ withinTermCap 31 := by decide

example : withinTermCap 20 := by decide
example : ¬ withinTermCap 45 := by decide
```

</details>

> 第十六条
> 对于微利或者享受财政补贴的项目，特许经营协议中可以约定减免特许经营权使用费。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市城市基础设施特许经营条例.lean#L43)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断协议可约定减免的条件。
@[reducible]
def feeReliefMayBeAgreed (lowProfit enjoysFiscalSubsidy : Bool) : Prop :=
  lowProfit = true ∨ enjoysFiscalSubsidy = true

theorem feeReliefEligibility (lowProfit : Bool) :
    feeReliefMayBeAgreed lowProfit false ↔ lowProfit = true := by
  simp [feeReliefMayBeAgreed]

example : feeReliefMayBeAgreed false true := by decide
example : feeReliefMayBeAgreed true false := by decide
example : ¬ feeReliefMayBeAgreed false false := by decide
```

</details>

### [北京市城市更新条例](https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf)

2022年11月25日通过，2023年3月1日起施行。

> 第十七条　城市更新项目应当依据控制性详细规划和项目更新需要，编制实施方案。符合本市简易低风险工程建设项目要求的，可以直接编制项目设计方案用于更新实施。

[第 17 条 · 全文（仅形式化实施文件的编制条件） · 查看 Lean 形式化](北京市城市更新条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于城市更新项目。选择直接编制项目设计方案时，由调用方核实其是否符合本市简易低风险工程建设项目要求。
inductive DocumentPath where
  | implementationPlan
  | directDesign

@[reducible]
def satisfiesDocumentationRule (path : DocumentPath)
    (basedOnDetailedPlan basedOnUpdateNeeds qualifiesAsSimpleLowRisk : Bool) : Prop :=
  match path with
  | .implementationPlan => basedOnDetailedPlan = true ∧ basedOnUpdateNeeds = true
  | .directDesign => qualifiesAsSimpleLowRisk = true

theorem directDesignRequiresQualification (detailedPlan updateNeeds qualifies : Bool) :
    satisfiesDocumentationRule .directDesign detailedPlan updateNeeds qualifies ↔ qualifies = true := by
  rfl

example : satisfiesDocumentationRule .implementationPlan true true false := by decide
example : ¬ satisfiesDocumentationRule .implementationPlan true false true := by decide
example : satisfiesDocumentationRule .directDesign false false true := by decide
example : ¬ satisfiesDocumentationRule .directDesign true true false := by decide
```

</details>

### [北京市基本农田保护条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c)

1994年5月21日通过，2016年11月25日修正。

> 第八条　市人民政府对基本农田面积实行指标控制。全市基本农田划定方案由市土地、农业行政主管部门制定，报市人民政府批准。
>
> 区人民政府根据全市基本农田划定方案，结合当地实际情况，制定具体方案，报市人民政府批准后组织实施。
>
> 任何单位和个人不得擅自改变基本农田划定方案。确需改变的，必须报经原批准机关批准。

[第 8 条 · 全文 · 查看 Lean 形式化](北京市基本农田保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第三款对基本农田划定方案变更的要求。
@[reducible]
def designationChangeMeetsArticle (necessary approvedByOriginalAuthority : Bool) : Prop :=
  necessary = true ∧ approvedByOriginalAuthority = true

theorem changeNeedsOriginalApproval (approved : Bool) :
    designationChangeMeetsArticle true approved ↔ approved = true := by
  simp [designationChangeMeetsArticle]

example : designationChangeMeetsArticle true true := by decide
example : ¬ designationChangeMeetsArticle true false := by decide
example : ¬ designationChangeMeetsArticle false true := by decide
```

</details>

> 第十条　基本农田的划定，由乡、镇人民政府负责。划定的基本农田面积不得低于上级人民政府下达的指标，并应当绘图、登记、造册，建立档案。
>
> 划定的基本农田，由区人民政府批准，并予以公布。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市基本农田保护条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于乡镇人民政府负责的划定，两项面积使用同一计量单位。
@[reducible]
def designationMeetsArticle
    (target area : Nat) (mapped registered listed archived districtApproved published : Bool) :
    Prop :=
  target ≤ area ∧ mapped = true ∧ registered = true ∧ listed = true ∧
    archived = true ∧ districtApproved = true ∧ published = true

theorem designationMeetsTargetAndPublication {target area : Nat}
    {mapped registered listed archived districtApproved published : Bool}
    (h : designationMeetsArticle target area mapped registered listed archived districtApproved
      published) : target ≤ area ∧ districtApproved = true ∧ published = true := by
  obtain ⟨minimum, _, _, _, _, approval, publication⟩ := h
  exact ⟨minimum, approval, publication⟩

example : designationMeetsArticle 100 100 true true true true true true := by decide
example : ¬ designationMeetsArticle 100 99 true true true true true true := by decide
example : ¬ designationMeetsArticle 100 100 true true true true true false := by decide
```

</details>

### [北京市外商投资条例](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d)

2024年5月31日通过，2024年7月1日起施行。

> 第四条　本市依法实行外商投资准入前国民待遇加负面清单管理制度。
>
> 外商投资准入负面清单规定禁止投资的领域，外国投资者不得投资；负面清单规定限制投资的领域，外国投资者进行投资，应当符合负面清单规定的限制性准入特别管理措施。
>
> 外商投资准入负面清单规定禁止投资和限制投资以外的领域，按照内外资一致的原则实施管理。

[第 4 条 · 全文 · 查看 Lean 形式化](北京市外商投资条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断外国投资者的负面清单准入要求。其他法定要求另行判断。
inductive EntryCategory where
  | prohibited | restricted | outsideList

@[reducible]
def passesNegativeList (category : EntryCategory) (meetsSpecialMeasures : Bool) : Prop :=
  match category with
  | .prohibited => False
  | .restricted => meetsSpecialMeasures = true
  | .outsideList => True

theorem restrictedEntryNeedsSpecialMeasures {compliant : Bool}
    (h : passesNegativeList .restricted compliant) : compliant = true := h

example : passesNegativeList .restricted true := by decide
example : ¬ passesNegativeList .restricted false := by decide
example : ¬ passesNegativeList .prohibited true := by decide
example : passesNegativeList .outsideList false := by decide
```

</details>

> 第九条　本市制定与外商投资有关的地方性法规、规章、规范性文件，应当根据实际情况，采取书面、网上征求意见或者召开座谈会、论证会、听证会等多种形式，听取外商投资企业和有关商会、协会等方面的意见和建议；对反映集中或者涉及外商投资企业重大权利义务问题的意见建议，征求意见的单位应当通过适当方式反馈采纳的情况。
>
> 与外商投资有关的规范性文件应当依法及时公布，未经公布的不得作为行政管理依据。与外商投资企业生产经营活动密切相关的规范性文件，应当结合实际，合理确定公布到施行之间的时间。
>
> 制定机关公布与外商投资有关的地方性法规、规章、规范性文件应当进行解读，并根据需要公布实施指引或者案例指引。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市外商投资条例.lean#L38)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本市制定与外商投资有关的地方性法规、规章和规范性文件时收到的意见建议。
@[reducible]
def adoptionFeedbackRequired (widelyRaised majorRightsOrDuties : Bool) : Prop :=
  widelyRaised = true ∨ majorRightsOrDuties = true

theorem eitherKindOfCommentRequiresFeedback (widelyRaised : Bool) :
    adoptionFeedbackRequired widelyRaised true := Or.inr rfl

example : adoptionFeedbackRequired true false := by decide
example : adoptionFeedbackRequired false true := by decide
example : ¬ adoptionFeedbackRequired false false := by decide
```

</details>

> 第四十条　本市依法实施外商投资安全审查制度。实施投资前，外国投资者或者境内相关当事人应当按照规定的主动申报范围向国家有关部门申报。市发展改革部门会同有关部门配合开展安全审查工作。

[第 40 条 · 全文 · 查看 Lean 形式化](北京市外商投资条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本市外商投资及外国投资者或者境内相关当事人。范围由相关规定确定。
@[reducible]
def meetsAdvanceFilingDuty (withinRequiredScope filedBeforeWithNationalAuthority : Bool) : Prop :=
  withinRequiredScope = true → filedBeforeWithNationalAuthority = true

theorem preInvestmentFilingForCoveredInvestment {advanceFiling : Bool}
    (h : meetsAdvanceFilingDuty true advanceFiling) : advanceFiling = true := h rfl

example : meetsAdvanceFilingDuty true true := by decide
example : ¬ meetsAdvanceFilingDuty true false := by decide
example : meetsAdvanceFilingDuty false false := by decide
```

</details>

> 第四十三条　香港特别行政区、澳门特别行政区、台湾地区投资者以及定居在国外的中国公民在本市投资的，参照本条例执行；法律、行政法规或者国务院有规定的，从其规定。

[第 43 条 · 全文 · 查看 Lean 形式化](北京市外商投资条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于在本市投资。covered 表示港澳台投资者或定居国外的中国公民。
@[reducible]
def appliesByReference (covered specialProvision : Bool) : Prop :=
  covered = true ∧ specialProvision = false

theorem higherRuleControlsCoveredInvestors (covered : Bool) :
    ¬ appliesByReference covered true := by
  simp [appliesByReference]

example : appliesByReference true false := by decide
example : ¬ appliesByReference true true := by decide
example : ¬ appliesByReference false false := by decide
```

</details>

### [北京市大型群众性活动安全管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e)

2005年9月9日通过，2010年7月30日修订，2010年12月1日起施行。

> 第二十三条
> 作出安全许可决定所依据的客观情况发生重大变化的，为了公共利益的需要，作出行政许可决定的公安机关可以变更或者撤回已经生效的安全许可并及时告知承办者。由此给大型活动承办者造成财产损失的，应当依法给予补偿。

[第 23 条 · 全文 · 查看 Lean 形式化](北京市大型群众性活动安全管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于原许可机关已依本条变更或撤回生效许可后的补偿触发条件。
@[reducible]
def compensationRequired (qualifyingChangeOrWithdrawal resultingPropertyLoss : Bool) : Prop :=
  qualifyingChangeOrWithdrawal = true ∧ resultingPropertyLoss = true

theorem qualifyingLossRequiresCompensation (loss : Bool) :
    compensationRequired true loss ↔ loss = true := by
  simp [compensationRequired]

example : compensationRequired true true := by decide
example : ¬ compensationRequired true false := by decide
example : ¬ compensationRequired false true := by decide
```

</details>

> 第二十四条
> 负有大型活动安全监督管理职责的部门及其工作人员不得向承办者或者主办者提出与安全监督管理无关的要求，不得强制承办者委托指定的风险评估机构或者保安服务公司。

[第 24 条 · 全文 · 查看 Lean 形式化](北京市大型群众性活动安全管理条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本条所列监督部门及其工作人员对主办者、承办者的行为。
@[reducible]
def supervisionMeetsArticle
    (unrelatedDemand forcedDesignatedRiskAssessor forcedDesignatedSecurityCompany : Bool) : Prop :=
  unrelatedDemand = false ∧ forcedDesignatedRiskAssessor = false ∧
    forcedDesignatedSecurityCompany = false

theorem unrelatedDemandViolatesArticle (riskAssessor securityCompany : Bool) :
    ¬ supervisionMeetsArticle true riskAssessor securityCompany := by
  simp [supervisionMeetsArticle]

example : supervisionMeetsArticle false false false := by decide
example : ¬ supervisionMeetsArticle false true false := by decide
example : ¬ supervisionMeetsArticle false false true := by decide
```

</details>

### [北京市大气污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b)

国家库镜像公布日 2018-03-30，施行日 2018-03-30。

> 第九十一条　违反本条例第二十条第三款规定，有关排污单位拒不执行市人民政府责令停产、限产决定的，市或者区环境保护行政主管部门可以查封排污设施，处一万元以上十万元以下罚款；拒不执行停止工地土石方作业、建筑拆除施工或露天烧烤的应对措施的，由城市管理综合执法部门处一万元以上十万元以下罚款。
> 拒不执行机动车停驶和禁止燃放烟花爆竹的应对措施的，由公安机关依据有关规定予以处罚。

[第 91 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount91 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 999999, amount91 1 1000000, amount91 1 10000000, amount91 1 10000001) =
    (false, true, true, false) := by decide
example : (amount91 2 999999, amount91 2 1000000, amount91 2 10000000, amount91 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十二条　违反本条例第二十七条规定，向大气排放污染物不符合国家或本市大气污染物排放和控制标准的，由环境保护行政主管部门责令改正或者限制生产、停业整治，处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭；向大气排放污染物超过排放总量指标的，由环境保护行政主管部门责令停止排污，处十万元以上一百万元以下罚款。

[第 92 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上一百万元以下罚款」、2 号「十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount92 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 9999999, amount92 1 10000000, amount92 1 100000000, amount92 1 100000001) =
    (false, true, true, false) := by decide
example : (amount92 2 9999999, amount92 2 10000000, amount92 2 100000000, amount92 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十三条　违反本条例第三十条规定，需要配套建设的大气污染防治设施未建成，主体工程正式投入生产或者使用的，由环境保护行政主管部门责令限期改正，处二十万元以上一百万元以下罚款；逾期不改正的，处一百万元以上二百万元以下罚款。

[第 93 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十万元以上一百万元以下罚款」、2 号「一百万元以上二百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (1000000 * 100 ≤ fen ∧ fen ≤ 2000000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount93 2 fen = true ↔ 100000000 ≤ fen ∧ fen - 100000000 ≤ 100000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 19999999, amount93 1 20000000, amount93 1 100000000, amount93 1 100000001) =
    (false, true, true, false) := by decide
example : (amount93 2 99999999, amount93 2 100000000, amount93 2 200000000, amount93 2 200000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十四条　违反本条例第三十一条规定，不正常使用大气污染防治设施的，由环境保护行政主管部门责令停止违法行为，限期改正，处五千元以上五万元以下罚款。

[第 94 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L80)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 499999, amount94 1 500000, amount94 1 5000000, amount94 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十五条　违反本条例第三十三条第一款规定，未按照规定设置大气污染物排放口的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
> 违反本条例第三十三条第二款规定，通过逃避监管的方式排放大气污染物的，由环境保护行政主管部门责令改正或者限制生产、停产整治，并处十万元以上一百万元以下罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。

[第 95 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「十万元以上一百万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount95 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 1999999, amount95 1 2000000, amount95 1 20000000, amount95 1 20000001) =
    (false, true, true, false) := by decide
example : (amount95 2 9999999, amount95 2 10000000, amount95 2 100000000, amount95 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十六条　违反本条例第三十四条第一款规定，未按照规定公布或者保存监测数据的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
> 违反本条例第三十四条第二款规定，未按照规定设置监测点位或者采样平台的，由环境保护行政主管部门责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。

[第 96 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount96 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset96 (fen : Nat) :
    (amount96 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount96 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount96, decide_eq_true_eq] <;> omega

example : (amount96 1 1999999, amount96 1 2000000, amount96 1 20000000, amount96 1 20000001) =
    (false, true, true, false) := by decide
example : (amount96 2 999999, amount96 2 1000000, amount96 2 10000000, amount96 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十七条　违反本条例第三十五条规定，未按照规定安装大气污染物排放自动监控设备，或者自动监控设备未稳定运行、数据不准确的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。

[第 97 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 1999999, amount97 1 2000000, amount97 1 20000000, amount97 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十八条　违反本条例第四十二条规定，应当取得而未取得排污许可证排放污染物的，由环境保护行政主管部门责令停止排污，处十万元以上一百万元以下罚款；拒不停止排污的，环境保护行政主管部门可以查封排污设施。未按照排污许可证的规定排放污染物的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款。

[第 98 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L160)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上一百万元以下罚款」、2 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount98 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 9999999, amount98 1 10000000, amount98 1 100000000, amount98 1 100000001) =
    (false, true, true, false) := by decide
example : (amount98 2 1999999, amount98 2 2000000, amount98 2 20000000, amount98 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十九条　违反本条例第四十六条第二款规定，在替代的排放量未削减完成前，建设项目投入生产的，由环境保护行政主管部门责令停止生产，处二万元以上二十万元以下罚款。

[第 99 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L182)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 1999999, amount99 1 2000000, amount99 1 20000000, amount99 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百条　违反本条例第五十条规定，在禁燃区内新建、扩建燃烧高污染燃料的设施的，或者在规定的期限届满后，继续燃用煤炭、重油、渣油等高污染燃料的，由环境保护行政主管部门没收燃用高污染燃料的设施，组织拆除燃煤供热锅炉，并处二万元以上二十万元以下罚款。

[第 100 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 1999999, amount100 1 2000000, amount100 1 20000000, amount100 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零一条　违反本条例第五十一条规定，新建、扩建燃烧煤炭、重油、渣油设施或者燃用煤炭、重油、渣油的工业锅炉、炉窑、发电机组等设施未按照规定停止燃用高污染燃料的，由环境保护行政主管部门没收燃用高污染燃料的设施，组织拆除燃煤供热锅炉，并处二万元以上二十万元以下罚款。

[第 101 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L216)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount101 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset101 (fen : Nat) :
    (amount101 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount101, decide_eq_true_eq] <;> omega

example : (amount101 1 1999999, amount101 1 2000000, amount101 1 20000000, amount101 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零三条　违反本条例第五十三条第一款规定，销售不符合标准的散煤及制品的，由质量技术监督、工商行政管理部门按照职责责令改正，停止销售，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下的罚款。
> 违反本条例第五十三条第三款规定，不使用清洁能源的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款。

[第 103 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L233)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount103 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset103 (fen : Nat) :
    (amount103 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount103, decide_eq_true_eq] <;> omega

example : (amount103 1 999999, amount103 1 1000000, amount103 1 10000000, amount103 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零五条　违反本条例第五十六条第一款规定，未在密闭空间或者设备中进行产生含挥发性有机物废气的生产和服务活动或者未按规定安装并使用污染防治设施的，由环境保护行政主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。
> 违反本条例第五十六条第二款规定，未按照本市有关规定安装油气回收装置或者不正常使用的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款。

[第 105 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L251)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount105 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset105 (fen : Nat) :
    (amount105 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount105 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount105, decide_eq_true_eq] <;> omega

example : (amount105 1 1999999, amount105 1 2000000, amount105 1 20000000, amount105 1 20000001) =
    (false, true, true, false) := by decide
example : (amount105 2 1999999, amount105 2 2000000, amount105 2 20000000, amount105 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零六条　违反本条例第五十七条规定，未按照规定使用低挥发性有机物含量涂料或者未按照要求记录、保存相关数据和信息、弄虚作假的，由环境保护行政主管部门责令改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。

[第 106 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L274)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount106 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset106 (fen : Nat) :
    (amount106 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount106, decide_eq_true_eq] <;> omega

example : (amount106 1 1999999, amount106 1 2000000, amount106 1 20000000, amount106 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零七条　违反本条例第五十八条规定，未采取措施减少物料泄漏或者对泄漏的物料未及时收集处理的，由环境保护行政主管部门责令限期改正，处二万元以上二十万元以下罚款；拒不改正的，责令停产整治。

[第 107 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L291)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount107 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset107 (fen : Nat) :
    (amount107 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount107, decide_eq_true_eq] <;> omega

example : (amount107 1 1999999, amount107 1 2000000, amount107 1 20000000, amount107 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零八条　违反本条例第五十九条第一款规定，未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，由环境保护行政主管部门责令限期改正，处五千元以上五万元以下罚款；拒不改正的，责令停业整治。
> 违反本条例第五十九条第二款规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务、干洗、汽修等项目的，由城市管理综合执法部门责令改正；拒不改正的，予以关闭，并处一万元以上十万元以下罚款。

[第 108 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L308)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount108 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset108 (fen : Nat) :
    (amount108 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount108 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount108, decide_eq_true_eq] <;> omega

example : (amount108 1 499999, amount108 1 500000, amount108 1 5000000, amount108 1 5000001) =
    (false, true, true, false) := by decide
example : (amount108 2 999999, amount108 2 1000000, amount108 2 10000000, amount108 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百零九条　违反本条例第六十条规定，未安装净化装置或者采取其他措施防止污染周边环境的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。

[第 109 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L331)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount109 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset109 (fen : Nat) :
    (amount109 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount109, decide_eq_true_eq] <;> omega

example : (amount109 1 999999, amount109 1 1000000, amount109 1 10000000, amount109 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十条　违反本条例第六十一条第一款规定，露天焚烧秸秆、树叶、枯草的，由城市管理综合执法部门责令改正，可以处五百元以上二千元以下罚款；露天焚烧垃圾、电子废物、油毡、橡胶、塑料、皮革、沥青的，由城市管理综合执法部门责令改正，对单位处一万元以上十万元以下罚款，对个人处五百元以上二千元以下罚款。
> 违反本条例第六十一条第二款规定，在政府划定的禁止范围内露天烧烤食品或者为露天烧烤食品提供场地的，由城市管理综合执法部门责令改正，没收烧烤工具和违法所得，处五百元以上二万元以下罚款。

[第 110 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L348)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上二千元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「五百元以上二千元以下罚款」、4 号「五百元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount110 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 4 => decide (500 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset110 (fen : Nat) :
    (amount110 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount110 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount110 3 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount110 4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 1950000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount110, decide_eq_true_eq] <;> omega

example : (amount110 1 49999, amount110 1 50000, amount110 1 200000, amount110 1 200001) =
    (false, true, true, false) := by decide
example : (amount110 2 999999, amount110 2 1000000, amount110 2 10000000, amount110 2 10000001) =
    (false, true, true, false) := by decide
example : (amount110 3 49999, amount110 3 50000, amount110 3 200000, amount110 3 200001) =
    (false, true, true, false) := by decide
example : (amount110 4 49999, amount110 4 50000, amount110 4 2000000, amount110 4 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十二条　违反本条例第六十六条第一款规定，在用机动车排放污染物超过规定排放标准的，由环境保护行政主管部门责令改正，对机动车所有者或者使用者处三百元以上三千元以下罚款；逾期未进行机动车排放污染定期检测的，由环境保护行政主管部门责令改正，每超过一个检测周期处五百元罚款。
> 机动车驾驶人驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚。

[第 112 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L379)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount112 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset112 (fen : Nat) :
    (amount112 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount112, decide_eq_true_eq] <;> omega

example : (amount112 1 29999, amount112 1 30000, amount112 1 300000, amount112 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十三条　违反本条例第六十八条第一款规定，检验机构未按照规定进行检测的，由环境保护行政主管部门责令停止违法行为，限期改正，处五千元以上五万元以下罚款；情节严重的，由负责资质认定的部门取消其检验资格。

[第 113 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L397)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount113 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset113 (fen : Nat) :
    (amount113 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount113, decide_eq_true_eq] <;> omega

example : (amount113 1 499999, amount113 1 500000, amount113 1 5000000, amount113 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十四条　违反本条例第六十九条第一款规定，机动车和非道路移动机械所有者或者使用人拆除、闲置或者擅自更改排放污染控制装置的，由环境保护行政主管部门责令改正，处五千元以上一万元以下罚款。
> 违反本条例第六十九条第二款规定，机动车所有者或者使用者在车载排放诊断系统报警后，未对机动车进行维修，车辆行驶超过二百公里的，由环境保护行政主管部门处三百元罚款。

[第 114 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L414)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount114 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset114 (fen : Nat) :
    (amount114 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount114, decide_eq_true_eq] <;> omega

example : (amount114 1 499999, amount114 1 500000, amount114 1 1000000, amount114 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十六条　违反本条例第七十四条第二款规定，在禁止区域内使用高排放非道路移动机械的，由环境保护行政主管部门责令停止违法行为，处五万元以上十万元以下罚款。

[第 116 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L432)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount116 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset116 (fen : Nat) :
    (amount116 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount116, decide_eq_true_eq] <;> omega

example : (amount116 1 4999999, amount116 1 5000000, amount116 1 10000000, amount116 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十七条　违反本条例第七十八条规定，销售不符合国家或本市标准的车用燃料的，由工商行政主管部门责令停止销售，没收违法销售的产品，有违法所得的，没收违法所得，处违法销售金额一倍以上三倍以下的罚款；销售的车用油品不符合国家或本市车用油品清净性规定的，由环境保护行政主管部门责令限期改正违法行为，处一万元以上十万元以下罚款；情节严重的，由市商务行政主管部门吊销其经营资质。

[第 117 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L449)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount117 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset117 (fen : Nat) :
    (amount117 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount117, decide_eq_true_eq] <;> omega

example : (amount117 1 999999, amount117 1 1000000, amount117 1 10000000, amount117 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百一十九条　违反本条例第八十一条第一款规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治。

[第 119 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L466)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount119 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset119 (fen : Nat) :
    (amount119 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount119, decide_eq_true_eq] <;> omega

example : (amount119 1 999999, amount119 1 1000000, amount119 1 10000000, amount119 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百二十条　违反本条例第八十二条规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；其中，对工业企业，由环境保护行政主管部门责令改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。

[第 120 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L483)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount120 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset120 (fen : Nat) :
    (amount120 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount120 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount120, decide_eq_true_eq] <;> omega

example : (amount120 1 999999, amount120 1 1000000, amount120 1 10000000, amount120 1 10000001) =
    (false, true, true, false) := by decide
example : (amount120 2 999999, amount120 2 1000000, amount120 2 10000000, amount120 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百二十一条　违反本条例第八十三条规定的，由城市管理综合执法部门责令改正，处二千元以上二万元以下罚款；拒不改正的，车辆不得上道路行驶。

[第 121 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L505)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount121 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset121 (fen : Nat) :
    (amount121 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount121, decide_eq_true_eq] <;> omega

example : (amount121 1 199999, amount121 1 200000, amount121 1 2000000, amount121 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百二十二条　违反本条例第八十四条规定的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。

[第 122 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L522)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount122 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset122 (fen : Nat) :
    (amount122 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount122, decide_eq_true_eq] <;> omega

example : (amount122 1 999999, amount122 1 1000000, amount122 1 10000000, amount122 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百二十三条　违反本条例第八十七条规定，在矿产资源开采过程中未采取措施防治扬尘污染的，由环境保护行政主管部门责令限期改正，处一万元以上十万元以下罚款；拒不改正的，责令停工整治或者停业整治。

[第 123 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L539)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount123 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset123 (fen : Nat) :
    (amount123 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount123, decide_eq_true_eq] <;> omega

example : (amount123 1 999999, amount123 1 1000000, amount123 1 10000000, amount123 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百二十四条　违反本条例第八十八条第一款规定的，由住房城乡建设行政主管部门责令限期改正，处二万元以上二十万元以下罚款；逾期未改正的，责令停工整顿。
> 违反本条例第八十八条第二款规定，新建、扩建混凝土搅拌站的，由市住房城乡建设行政主管部门责令关闭；不符合环境治理规划的已建成企业在规定期限内未关闭的，由市住房城乡建设行政主管部门关闭，处五万元以上二十万元以下罚款。

[第 124 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市大气污染防治条例.lean#L556)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」、2 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount124 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset124 (fen : Nat) :
    (amount124 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount124 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount124, decide_eq_true_eq] <;> omega

example : (amount124 1 1999999, amount124 1 2000000, amount124 1 20000000, amount124 1 20000001) =
    (false, true, true, false) := by decide
example : (amount124 2 4999999, amount124 2 5000000, amount124 2 20000000, amount124 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市学前教育条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7)

2001年6月22日通过，2016年11月25日修正。

> 第十三条　举办学前教育机构必须符合下列条件：
>
> （一）办学地点安全，环境适宜；
>
> （二）有与学前教育要求相适应并符合国家规定的安全、卫生标准的房舍、设施和设备；
>
> （三）具备相应的举办资金；
>
> （四）具有符合国家规定的任职资格和健康条件的工作人员。

[第 13 条 · 全条 · 查看 Lean 形式化](北京市学前教育条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def establishmentRequirements
    (safeAndSuitable compliantFacilities adequateFunds qualifiedAndHealthyStaff : Prop) : Prop :=
  safeAndSuitable ∧ compliantFacilities ∧ adequateFunds ∧ qualifiedAndHealthyStaff

theorem qualifiedStaffRequired
    (safeAndSuitable compliantFacilities adequateFunds qualifiedAndHealthyStaff : Prop)
    (site : safeAndSuitable) (facilities : compliantFacilities) (funds : adequateFunds) :
    establishmentRequirements safeAndSuitable compliantFacilities adequateFunds
      qualifiedAndHealthyStaff ↔ qualifiedAndHealthyStaff := by
  simp [establishmentRequirements, site, facilities, funds]

example : establishmentRequirements True True True True := by simp [establishmentRequirements]
example : ¬ establishmentRequirements True True True False := by simp [establishmentRequirements]
```

</details>

> 第十四条　举办学前教育机构应当到所在区教育行政部门办理登记注册。农村边远地区举办学前教育机构可以到所在乡、镇人民政府办理登记注册，由乡、镇人民政府向区教育行政部门备案。
>
> 学前教育机构变更登记事项或者停办，应当提前3个月到原登记注册机关办理变更或者撤销手续。

[第 14 条 · 第一、二款 · 查看 Lean 形式化](北京市学前教育条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive RegistrationRoute where
  | districtEducation
  | townshipGovernment

def registrationCompliant (route : RegistrationRoute) (remoteRural filedWithDistrict : Prop) :
    Prop :=
  match route with
  | .districtEducation => True
  | .townshipGovernment => remoteRural ∧ filedWithDistrict

def timelyRegistrationChange (withOriginalAuthority : Prop) (monthsInAdvance : Nat) : Prop :=
  withOriginalAuthority ∧ 3 ≤ monthsInAdvance

theorem townshipRegistrationRequiresFiling (remoteRural filedWithDistrict : Prop)
    (remote : remoteRural) :
    registrationCompliant .townshipGovernment remoteRural filedWithDistrict ↔ filedWithDistrict :=
  by simp [registrationCompliant, remote]

example : registrationCompliant .townshipGovernment True True := by simp [registrationCompliant]
example : ¬ registrationCompliant .townshipGovernment True False := by simp [registrationCompliant]
example : ¬ registrationCompliant .townshipGovernment False True := by simp [registrationCompliant]
example : registrationCompliant .districtEducation False False := by simp [registrationCompliant]
example : timelyRegistrationChange True 3 := by simp [timelyRegistrationChange]
example : ¬ timelyRegistrationChange True 2 := by simp [timelyRegistrationChange]
example : ¬ timelyRegistrationChange False 3 := by simp [timelyRegistrationChange]
```

</details>

> 第十六条　在学前教育机构中从事教育的人员，必须具有相关专业知识，并获得教育行政部门颁发的学前教育任职资格证书。

[第 16 条 · 全条 · 查看 Lean 形式化](北京市学前教育条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def eligibleEducator (professionalKnowledge educationAuthorityCertificate : Prop) : Prop :=
  professionalKnowledge ∧ educationAuthorityCertificate

theorem educationCertificateRequired (professionalKnowledge educationAuthorityCertificate : Prop)
    (knowledge : professionalKnowledge) :
    eligibleEducator professionalKnowledge educationAuthorityCertificate ↔
      educationAuthorityCertificate := by
  simp [eligibleEducator, knowledge]

example : eligibleEducator True True := by simp [eligibleEducator]
example : ¬ eligibleEducator True False := by simp [eligibleEducator]
```

</details>

> 第十九条　城市新建、改建居住区，应当按照市人民政府的有关规定和建设标准，规划建设配套的学前教育设施。
>
> 为居住区配套建设的学前教育设施必须用于发展学前教育事业。配套的学前教育设施竣工验收后，应当在3个月内交付区教育行政部门管理，由区教育行政部门商社区管理机构举办或者向社会公开招标举办学前教育机构，任何组织和个人不得擅自将学前教育设施挪作他用。
>
> 利用居住区的配套设施举办的学前教育机构应当为社区居民服务。任何组织和个人不得向使用配套设施的学前教育机构收取国家和本市规定以外的费用。

[第 19 条 · 第二款交付期限（引全文） · 查看 Lean 形式化](北京市学前教育条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 适用于验收至交付的实际间隔恰为整月的情形。elapsedMonths 是这一间隔的月数。 -/
def timelyFacilityHandover (toDistrictEducation : Prop) (elapsedMonths : Nat) : Prop :=
  toDistrictEducation ∧ elapsedMonths ≤ 3

theorem acceptedFacilityHandoverDeadline (elapsedMonths : Nat) :
    timelyFacilityHandover True elapsedMonths ↔ elapsedMonths ≤ 3 := by
  simp [timelyFacilityHandover]

example : timelyFacilityHandover True 3 := by simp [timelyFacilityHandover]
example : ¬ timelyFacilityHandover True 4 := by simp [timelyFacilityHandover]
example : ¬ timelyFacilityHandover False 2 := by simp [timelyFacilityHandover]
```

</details>

### [北京市安全生产条例](https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2)

国家库镜像公布日 2022-05-25，施行日 2022-08-01。

> 第五十八条　生产经营单位有下列行为之一的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款：
> （一）未按照本条例第十九条或者第二十条规定，设置安全生产管理机构或者配备安全生产管理人员的；
> （二）未按照本条例第二十二条规定，对从业人员进行安全生产教育和培训的。

[第 58 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市安全生产条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount58 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 9999999, amount58 1 10000000, amount58 1 20000000, amount58 1 20000001) =
    (false, true, true, false) := by decide
example : (amount58 2 1999999, amount58 2 2000000, amount58 2 5000000, amount58 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　生产经营单位违反本条例第三十六条第二款规定，未投保安全生产责任保险的，责令限期改正，处五万元以上十万元以下的罚款；逾期未改正的，处十万元以上二十万元以下的罚款。

[第 59 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市安全生产条例.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」、2 号「十万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount59 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 4999999, amount59 1 5000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide
example : (amount59 2 9999999, amount59 2 10000000, amount59 2 20000000, amount59 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十条　生产经营单位违反本条例第三十七条第一款规定，未履行告知义务的，责令限期改正，处十万元以下的罚款；逾期未改正的，责令停产停业整顿，并处十万元以上二十万元以下的罚款，对其直接负责的主管人员和其他直接责任人员处二万元以上五万元以下的罚款。

[第 60 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市安全生产条例.lean#L59)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上二十万元以下的罚款」、2 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) ∧
    (amount60 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 9999999, amount60 1 10000000, amount60 1 20000000, amount60 1 20000001) =
    (false, true, true, false) := by decide
example : (amount60 2 1999999, amount60 2 2000000, amount60 2 5000000, amount60 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十二条　生产经营单位违反本条例第四十七条第二款规定，未执行本市危险化学品禁止、限制、控制措施的，责令改正；拒不改正的，处二万元以上十万元以下的罚款。

[第 62 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市安全生产条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 1999999, amount62 1 2000000, amount62 1 10000000, amount62 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市宗教事务条例](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf)

国家库镜像公布日 2020-07-30，施行日 2020-11-01。

> 第十一条　宗教团体的成立、变更、注销，由申请人向市或者区宗教事务部门提出申请。市或者区宗教事务部门应当自受理申请之日起二十日内提出审查意见。市或者区宗教事务部门审查同意的，申请人应当依照国家社会团体登记管理的有关规定，到同级民政部门办理登记。
> 未经宗教事务部门审查同意，并在民政部门登记，不得以宗教团体的名义开展活动。

[第 11 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市宗教事务条例.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理申请之日起二十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (20 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 20) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 false 19, daysLeft11 1 false 20, daysLeft11 1 false 21, daysLeft11 1 true 20) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第十五条　宗教院校由全国性宗教团体或者市宗教团体设立，其他任何组织或者个人不得在本市设立宗教院校。
> 市宗教团体拟设立宗教院校，应当向市宗教事务部门提出申请。市宗教事务部门应当自收到申请之日起三十日内提出意见，报国务院宗教事务部门审批。
> 宗教院校变更校址、校名、隶属关系、培养目标、学制、办学规模等以及合并、分设和终止，应当按照前款规定的程序办理相关手续。

[第 15 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市宗教事务条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到申请之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft15 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue15 (elapsed : Nat) :
    ((∃ r : Int, daysLeft15 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft15] <;> omega

example : (daysLeft15 1 false 29, daysLeft15 1 false 30, daysLeft15 1 false 31, daysLeft15 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第二十九条　在本市举行跨省、自治区、直辖市超过宗教活动场所容纳规模的大型宗教活动，或者在宗教活动场所外举行大型宗教活动，主办活动的宗教团体、寺观教堂应当在拟举行日的三十日前，报举办地的区宗教事务部门批准。区宗教事务部门应当自受理之日起十五日内，在征求区公安机关意见后，作出批准或者不予批准的决定；作出批准决定的，向市宗教事务部门备案。

[第 29 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市宗教事务条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft29 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue29 (elapsed : Nat) :
    ((∃ r : Int, daysLeft29 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft29] <;> omega

example : (daysLeft29 1 false 14, daysLeft29 1 false 15, daysLeft29 1 false 16, daysLeft29 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十六条　违反本条例第二十六条、第三十三条规定，有下列情形之一的，由宗教事务部门予以警告，责令改正或者停止活动，可以并处二千元以上一万元以下罚款；有违法所得、非法财物的，予以没收；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：
> （一）在寺观教堂外修建大型露天宗教造像以外的其他露天宗教造像的；
> （二）在宗教活动场所以外的公共场所设置宗教设施的；
> （三）在宗教活动场所、宗教院校、指定的临时活动地点以外的公共场所、办公场所、生产经营场所传教的。
> 违反本条例第二十六条规定，在寺观教堂外修建大型露天宗教造像的，按照《宗教事务条例》的规定处理。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市宗教事务条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 199999, amount46 1 200000, amount46 1 1000000, amount46 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十七条　违反本条例第三十四条第二款规定，以举办夏（冬）令营、研学旅行等方式传教或者开展宗教方面的教育培训活动的，由宗教事务部门会同有关部门责令停止活动，可以并处五万元以上二十万元以下罚款；有违法所得、非法财物的，予以没收；构成犯罪的，依法追究刑事责任。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市宗教事务条例.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 20000000, amount47 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国义务教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22)

1986年7月8日通过，1993年11月26日修正，2008年11月21日修订。

> 第八条
> 凡年满六周岁的儿童，其父母或者其他法定监护人应当送其入学接受并完成义务教育。
>
> 适龄儿童、少年因身体状况需要延缓入学或者休学的，其父母或者其他法定监护人应当依法办理相关手续。
>
> 区、县教育行政部门和乡、镇人民政府、街道办事处应当采取措施防止适龄儿童、少年辍学。

[第 8 条 · 第一、二款（引全文） · 查看 Lean 形式化](北京市实施《中华人民共和国义务教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsEnrollmentAge (ageInCompletedYears : Nat) : Prop :=
  6 ≤ ageInCompletedYears

def requiresHealthRelatedProcedure (schoolAge healthRequiresDelayOrSuspension : Prop) : Prop :=
  schoolAge ∧ healthRequiresDelayOrSuspension

theorem sixYearsMeetsEnrollmentThreshold : meetsEnrollmentAge 6 := by
  simp [meetsEnrollmentAge]

example : meetsEnrollmentAge 7 := by simp [meetsEnrollmentAge]
example : ¬ meetsEnrollmentAge 5 := by simp [meetsEnrollmentAge]
example : requiresHealthRelatedProcedure True True := by simp [requiresHealthRelatedProcedure]
example : ¬ requiresHealthRelatedProcedure True False := by simp [requiresHealthRelatedProcedure]
```

</details>

> 第十条
> 适龄儿童、少年免试入学。学校不得采取或者变相采取考试、测试、面试等形式选拔学生，不得将各种竞赛成绩、奖励、证书作为入学的依据。
>
> 区、县人民政府应当保障适龄儿童、少年在户籍所在地就近入学。区、县教育行政部门应当根据适龄儿童、少年的数量和分布状况，合理确定本行政区域内每所公办学校的就近接收学生范围和人数，并向社会公布。学校应当按照教育行政部门的规定接收学生，并将接收学生结果向社会公布。
>
> 区、县教育行政部门应当对本行政区域内的军人子女接受义务教育予以保障。

[第 10 条 · 第一款（引全文） · 查看 Lean 形式化](北京市实施《中华人民共和国义务教育法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def respectsExamFreeAdmission (usesSelectionAssessment usesCompetitionEvidence : Prop) : Prop :=
  ¬ usesSelectionAssessment ∧ ¬ usesCompetitionEvidence

theorem selectionMethodsIndependentlyProhibited (usesSelectionAssessment : Prop) :
    respectsExamFreeAdmission usesSelectionAssessment False ↔ ¬ usesSelectionAssessment := by
  simp [respectsExamFreeAdmission]

example : respectsExamFreeAdmission False False := by simp [respectsExamFreeAdmission]
example : ¬ respectsExamFreeAdmission True False := by simp [respectsExamFreeAdmission]
example : ¬ respectsExamFreeAdmission False True := by simp [respectsExamFreeAdmission]
```

</details>

> 第十一条
> 具有本市户籍的适龄儿童、少年，由父母或者其他法定监护人持本人及儿童、少年的身份证明，到户籍所在区、县的教育行政部门确定的学校办理入学手续。
>
> 具有本市户籍的适龄儿童、少年，随父母或者其他法定监护人在非户籍所在区、县长期居住需要接受义务教育的，由父母或者其他法定监护人持本人及儿童、少年的身份证明、居住证明等材料，到居住地所在区、县的教育行政部门确定的学校联系就读；学校接收有困难的，可申请居住地所在区、县的教育行政部门协调解决。

[第 11 条 · 第一、二款 · 查看 Lean 形式化](北京市实施《中华人民共和国义务教育法》办法.lean#L54)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 适用于本市户籍适龄儿童、少年在户籍所在区、县办理入学手续。 -/
def householdDistrictEnrollment (guardianAndChildIdentity designatedHouseholdSchool : Prop) :
    Prop :=
  guardianAndChildIdentity ∧ designatedHouseholdSchool

/-- 适用于本市户籍适龄儿童、少年随监护人在非户籍所在区、县长期居住并需在当地就学的情形。
residenceMaterials 包含居住证明和条文所指其他应交材料。 -/
def crossDistrictSchoolContact
    (longTermResidenceWithGuardian guardianAndChildIdentity residenceMaterials
      designatedResidenceSchool : Prop) : Prop :=
  longTermResidenceWithGuardian ∧ guardianAndChildIdentity ∧ residenceMaterials ∧
    designatedResidenceSchool

def canRequestCrossDistrictCoordination (contactRequirements schoolHasDifficulty : Prop) :
    Prop :=
  contactRequirements ∧ schoolHasDifficulty

theorem crossDistrictCoordinationRequiresDifficulty (schoolHasDifficulty : Prop) :
    canRequestCrossDistrictCoordination (crossDistrictSchoolContact True True True True)
      schoolHasDifficulty ↔ schoolHasDifficulty := by
  simp [canRequestCrossDistrictCoordination, crossDistrictSchoolContact]

example : householdDistrictEnrollment True True := by simp [householdDistrictEnrollment]
example : ¬ householdDistrictEnrollment False True := by simp [householdDistrictEnrollment]
example : crossDistrictSchoolContact True True True True := by simp [crossDistrictSchoolContact]
example : ¬ crossDistrictSchoolContact True True False True := by simp [crossDistrictSchoolContact]
example : ¬ canRequestCrossDistrictCoordination True False := by
  simp [canRequestCrossDistrictCoordination]
```

</details>

> 第十二条
> 非本市户籍的适龄儿童、少年，因父母或者其他法定监护人在本市工作或者居住需要在本市接受义务教育的，由父母或者其他法定监护人持本人及儿童、少年的身份证明、居住证明、工作证明等材料，经居住地所在街道办事处或者乡、镇人民政府审核确认后，到居住地所在区、县的教育行政部门确定的学校联系就读；学校接收有困难的，可申请居住地所在区、县的教育行政部门协调解决。

[第 12 条 · 全条 · 查看 Lean 形式化](北京市实施《中华人民共和国义务教育法》办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 适用于第十二条所述非本市户籍适龄儿童、少年的联系就读程序。
localReview 是居住地街道办事处或者乡、镇人民政府审核确认。 -/
def nonLocalSchoolContact
    (guardianWorksHere guardianLivesHere completeMaterials localReview
      designatedResidenceSchool : Prop) : Prop :=
  (guardianWorksHere ∨ guardianLivesHere) ∧ completeMaterials ∧ localReview ∧
    designatedResidenceSchool

def canRequestNonLocalCoordination (contactRequirements schoolHasDifficulty : Prop) : Prop :=
  contactRequirements ∧ schoolHasDifficulty

theorem reviewRequiredBeforeSchoolContact (guardianWorksHere guardianLivesHere localReview : Prop)
    (connection : guardianWorksHere ∨ guardianLivesHere) :
    nonLocalSchoolContact guardianWorksHere guardianLivesHere True localReview True ↔
      localReview := by
  simp [nonLocalSchoolContact, connection]

example : nonLocalSchoolContact True False True True True := by simp [nonLocalSchoolContact]
example : nonLocalSchoolContact False True True True True := by simp [nonLocalSchoolContact]
example : ¬ nonLocalSchoolContact True False True False True := by simp [nonLocalSchoolContact]
example : canRequestNonLocalCoordination True True := by simp [canRequestNonLocalCoordination]
example : ¬ canRequestNonLocalCoordination True False := by simp [canRequestNonLocalCoordination]
```

</details>

### [北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d)

2014年1月22日通过，2026年7月31日修订，自公布之日起施行。

> 第十三条　代表应当按时出席本级人民代表大会会议。因健康等特殊原因不能出席会议的，市和区人民代表大会代表应当向代表团团长书面请假并得到批准，乡、民族乡、镇的人民代表大会代表应当向人民代表大会主席或者副主席书面请假并得到批准。
>
> 人民代表大会会议期间，因健康等特殊原因临时不能出席本级人民代表大会全体会议、代表团全体会议、小组会议的，市和区人民代表大会代表应当书面请假，经代表团团长同意后报大会秘书长批准，乡、民族乡、镇的人民代表大会代表应当向人民代表大会主席或者副主席书面请假并得到批准。

[第 13 条 · 全文，建模范围见 rule · 查看 Lean 形式化](北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于因健康等特殊原因不能出席本级人民代表大会会议的代表。
inductive CongressLevel where
  | cityOrDistrict
  | township

@[reducible]
def absenceLeaveComplies (level : CongressLevel)
    (writtenRequestToDelegationHead headApproved writtenRequestToChair chairApproved : Bool) : Prop :=
  match level with
  | .cityOrDistrict => writtenRequestToDelegationHead = true ∧ headApproved = true
  | .township => writtenRequestToChair = true ∧ chairApproved = true

theorem leaveAuthoritiesByLevel (headRequest headApproval chairRequest chairApproval : Bool) :
    (absenceLeaveComplies .cityOrDistrict headRequest headApproval chairRequest chairApproval ↔
      headRequest = true ∧ headApproval = true) ∧
    (absenceLeaveComplies .township headRequest headApproval chairRequest chairApproval ↔
      chairRequest = true ∧ chairApproval = true) :=
  ⟨Iff.rfl, Iff.rfl⟩

example : absenceLeaveComplies .cityOrDistrict true true false false := by decide
example : absenceLeaveComplies .township false false true true := by decide
example : ¬ absenceLeaveComplies .township true true true false := by decide
```

</details>

> 第十九条　市和区人民代表大会会议期间，代表十人以上联名，有权依照法律规定的程序书面提出对本级人民政府及其所属各部门、监察委员会、人民法院、人民检察院的质询案。乡、民族乡、镇的人民代表大会会议期间，代表十人以上联名，有权依照法律规定的程序书面提出对本级人民政府的质询案。
>
> 质询案应当写明质询对象、质询的问题和内容。
>
> 质询案按照主席团的决定，由受质询机关的负责人在主席团会议、大会全体会议或者有关的专门委员会会议上口头答复，或者由受质询机关书面答复。在主席团会议或者有关的专门委员会会议上答复的，提出质询案的代表有权列席会议，发表意见。
>
> 提出质询案的代表半数以上对答复不满意的，可以要求受质询机关再作答复。

[第 19 条 · 全文，建模范围见 rule · 查看 Lean 形式化](北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本模型只覆盖会议期间针对本级人民政府的质询案。
@[reducible]
def governmentInquiryMeetsArticle (signatories : Nat) (written procedureFollowed : Bool) : Prop :=
  10 ≤ signatories ∧ written = true ∧ procedureFollowed = true

theorem tenSignatoriesSuffice (signatories : Nat) :
    governmentInquiryMeetsArticle signatories true true ↔ 10 ≤ signatories := by
  simp [governmentInquiryMeetsArticle]

example : governmentInquiryMeetsArticle 10 true true := by decide
example : ¬ governmentInquiryMeetsArticle 9 true true := by decide
example : ¬ governmentInquiryMeetsArticle 10 false true := by decide
```

</details>

### [北京市实施《中华人民共和国农业技术推广法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e)

1995年6月8日通过。

> 第九条
> 农业技术推广机构的人员应当以专业技术人员为主，专业技术人员的比例应当占编制人员总数的百分之八十以上。
>
> 乡、镇以上农业技术推广机构中的专业技术人员，应当具有中等以上有关专业学历。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国农业技术推广法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已有正数人员编制的乡、镇以上农业技术推广机构。专业和学历条件由调用方核实。
@[reducible]
def staffingMeetsArticle (total technical : Nat) (allHaveRelevantEducation : Bool) : Prop :=
  0 < total ∧ technical ≤ total ∧ 4 * total ≤ 5 * technical ∧
    allHaveRelevantEducation = true

theorem fourFifthsWithRequiredEducation (technical : Nat) (education : Bool) :
    staffingMeetsArticle 100 technical education ↔
      80 ≤ technical ∧ technical ≤ 100 ∧ education = true := by
  constructor
  · rintro ⟨_, capacity, ratio, qualified⟩
    exact ⟨by omega, capacity, qualified⟩
  · rintro ⟨minimum, capacity, qualified⟩
    exact ⟨by decide, capacity, by omega, qualified⟩

example : staffingMeetsArticle 100 80 true := by decide
example : ¬ staffingMeetsArticle 100 79 true := by decide
example : ¬ staffingMeetsArticle 100 80 false := by decide
```

</details>

> 第十三条
> 各级农业技术推广机构应当制定农业技术推广项目计划，经同级农业技术推广行政部门批准后实施。重点农业技术推广项目应当列入同级人民政府科技发展计划，并下达实施。
>
> 列入计划的农业技术推广项目所需经费，在农业技术推广资金或者科技经费中列支。

[第 13 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国农业技术推广法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第一款的实施程序。批准、列入计划和下达实施均按原文规定的机关和顺序判定。
@[reducible]
def implementationProcedureMet (key priorApproval listed dispatched : Bool) : Prop :=
  priorApproval = true ∧ (key = true → listed = true ∧ dispatched = true)

theorem keyProjectRequiresBothPlans (approved listed dispatched : Bool) :
    implementationProcedureMet true approved listed dispatched ↔
      approved = true ∧ listed = true ∧ dispatched = true := by
  simp [implementationProcedureMet]

example : implementationProcedureMet true true true true := by decide
example : ¬ implementationProcedureMet true true true false := by decide
example : implementationProcedureMet false true false false := by decide
example : ¬ implementationProcedureMet false false true true := by decide
```

</details>

### [北京市实施《中华人民共和国农民专业合作社法》办法](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd)

2009年11月20日通过，2025年5月30日修正。

> 第十条　农民专业合作社的成员中，农民至少应当占成员总数的百分之八十。
>
> 农民专业合作社的成员为农民的，成员身份证明为本市农业人口户口簿；拥有本市农村土地承包经营权证的非农业户籍人员，凭本人居民身份证和本市农村土地承包经营权证或者村民委员会、居民委员会出具的身份证明，可以以农民成员身份申请办理入社登记。

[第 10 条 · 第一款 · 查看 Lean 形式化](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 调用方已确认成员总数为正，且农民成员计数不超过成员总数。 -/
def farmerShareMeetsThreshold (farmers members : Nat) : Prop :=
  4 * members ≤ 5 * farmers

theorem exactlyFourFifthsMeetsThreshold (groups : Nat) :
    farmerShareMeetsThreshold (4 * groups) (5 * groups) := by
  unfold farmerShareMeetsThreshold
  omega

example : farmerShareMeetsThreshold 8 10 := by
  unfold farmerShareMeetsThreshold
  decide
example : ¬ farmerShareMeetsThreshold 79 100 := by
  unfold farmerShareMeetsThreshold
  decide
```

</details>

> 第十一条　三个以上的农民专业合作社在自愿的基础上，可以出资设立农民专业合作社联合社。
>
> 设立农民专业合作社联合社，应当依法向市场监督管理部门申请登记，取得法人资格，领取营业执照，登记类型为农民专业合作社联合社。

[第 11 条 · 第一款 · 查看 Lean 形式化](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 计数对象为出资设立联合社的农民专业合作社。登记适用第二款。 -/
def canFundFederation (cooperatives : Nat) (voluntary : Bool) : Prop :=
  3 ≤ cooperatives ∧ voluntary = true

theorem federationFoundingConditions (cooperatives : Nat) (voluntary : Bool) :
    canFundFederation cooperatives voluntary ↔ 3 ≤ cooperatives ∧ voluntary = true := Iff.rfl

example : canFundFederation 3 true := by
  unfold canFundFederation
  decide
example : ¬ canFundFederation 2 true := by
  unfold canFundFederation
  decide
example : ¬ canFundFederation 3 false := by
  unfold canFundFederation
  decide
```

</details>

> 第十五条　农民专业合作社成员大会由全体成员组成，是本社的权力机构，依法行使职权。
>
> 农民专业合作社成员超过一百五十人的，可以按照章程规定设立成员代表大会。成员代表大会按照章程规定可以行使成员大会的部分或者全部职权。
>
> 依法设立成员代表大会的，成员代表人数一般为成员总人数的百分之十，最低人数为五十一人。成员代表大会代表的选举办法由章程规定。

[第 15 条 · 第二款第一句、第三款第一句 · 查看 Lean 形式化](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def canEstablishRepresentativeAssembly (members : Nat) (authorizedByCharter : Bool) : Prop :=
  150 < members ∧ authorizedByCharter = true

/- 已依法设立的代表大会。本定义只检查绝对最低人数。 -/
def representativeCountMeetsMinimum (representatives : Nat) : Prop :=
  51 ≤ representatives

/- 单列“一般为百分之十”的精确比例。它不代替最低人数，也不推断取整规则。 -/
def exactUsualShare (members representatives : Nat) : Prop :=
  10 * representatives = members

example : exactUsualShare 500 50 ∧ ¬ representativeCountMeetsMinimum 50 := by
  unfold exactUsualShare representativeCountMeetsMinimum
  decide

example : exactUsualShare 510 51 ∧ representativeCountMeetsMinimum 51 := by
  unfold exactUsualShare representativeCountMeetsMinimum
  decide

theorem representativeCountAtLeastFiftyOne (representatives : Nat)
    (h : representativeCountMeetsMinimum representatives) : 50 < representatives := by
  exact h

example : canEstablishRepresentativeAssembly 151 true := by
  unfold canEstablishRepresentativeAssembly
  decide
example : ¬ canEstablishRepresentativeAssembly 150 true := by
  unfold canEstablishRepresentativeAssembly
  decide
example : representativeCountMeetsMinimum 51 := by
  unfold representativeCountMeetsMinimum
  decide
example : ¬ representativeCountMeetsMinimum 50 := by
  unfold representativeCountMeetsMinimum
  decide
```

</details>

> 第十九条　在弥补亏损、提取公积金后的当年盈余，为农民专业合作社的可分配盈余。
>
> 农民专业合作社的可分配盈余按成员与本社交易量（额）比例返还，返还总额不得低于可分配盈余的百分之六十；剩余部分以成员的出资额、公积金份额及本社接受国家财政直接补助和他人捐赠形成的财产平均量化到成员的份额，按比例分配给成员。可分配盈余的具体分配办法，按照章程规定或者经成员大会决议确定。
>
> 年度盈余分配方案，应当经成员大会批准后实施。

[第 19 条 · 第二款第一句（返还总额下限） · 查看 Lean 形式化](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L100)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 两个金额以同一非负整数计量单位表示。这里只检查交易比例返还总额的下限。 -/
def patronageReturnMeetsMinimum (returned distributable : Nat) : Prop :=
  3 * distributable ≤ 5 * returned

theorem exactlyThreeFifthsMeetsMinimum (units : Nat) :
    patronageReturnMeetsMinimum (3 * units) (5 * units) := by
  unfold patronageReturnMeetsMinimum
  omega

example : patronageReturnMeetsMinimum 60 100 := by
  unfold patronageReturnMeetsMinimum
  decide
example : ¬ patronageReturnMeetsMinimum 59 100 := by
  unfold patronageReturnMeetsMinimum
  decide
```

</details>

> 第三十四条　农民专业合作社有下列情形之一的，不列入国家和本市财政资金扶持范围：
>
> （一）与本社成员的交易量（额）不足全部交易量（额）百分之五十的；
>
> （二）可分配盈余未依法按成员与本社的交易量（额）返还给成员的；
>
> （三）未依法实行民主管理造成不良影响的。

[第 34 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L124)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 交易量或交易额须使用同一单位。第三项的最后一个参数只在该项违法造成不良影响时成立，无关的影响不计入。 -/
def excludedFromFiscalSupport (memberTrade totalTrade : Nat)
    (returnViolation democraticManagementViolation violationCausedAdverseImpact : Prop) : Prop :=
  2 * memberTrade < totalTrade ∨ returnViolation ∨
    (democraticManagementViolation ∧ violationCausedAdverseImpact)

theorem atHalfOnlyOtherGroundsExclude (memberTrade : Nat)
    (returnViolation managementViolation violationCausedAdverseImpact : Prop) :
    excludedFromFiscalSupport memberTrade (2 * memberTrade)
        returnViolation managementViolation violationCausedAdverseImpact ↔
      returnViolation ∨ (managementViolation ∧ violationCausedAdverseImpact) := by
  simp [excludedFromFiscalSupport]

example : excludedFromFiscalSupport 49 100 False False False := by
  unfold excludedFromFiscalSupport
  decide
example : ¬ excludedFromFiscalSupport 50 100 False True False := by
  unfold excludedFromFiscalSupport
  decide
example : excludedFromFiscalSupport 50 100 False True True := by
  unfold excludedFromFiscalSupport
  decide
```

</details>

### [北京市实施《中华人民共和国动物防疫法》办法](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f)

国家库镜像公布日 2024-07-26，施行日 2025-01-01。

> 第一条　为了实施《中华人民共和国动物防疫法》，结合本市实际情况，制定本办法。

[第 1 条 · 制定依据 · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 制定依据。实施上位法并结合北京市实际 -/
def animalMeasureBasis (implementsNationalLaw reflectsLocalConditions : Bool) : Bool :=
  implementsNationalLaw && reflectsLocalConditions

theorem animalMeasureBasisRequiresReflectsLocalConditions (implementsNationalLaw : Bool) :
    animalMeasureBasis implementsNationalLaw false = false := by
  simp [animalMeasureBasis]

example : animalMeasureBasis true true = true := by decide
example : animalMeasureBasis true false = false := by decide
```

</details>

> 第六条　鼓励社会力量参与动物防疫工作。支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。
> 鼓励符合条件的行业协会、动物诊疗机构、专业实验室、执业兽医等单位和个人参与强制免疫、动物疫情应急处置、无害化处理、流浪犬猫的控制和处置等动物防疫工作，其中符合政府购买服务条件的，可以纳入政府购买服务指导性目录。

[第 6 条 · 第一款社会参与 · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一款社会参与。对单位或个人开展宣传教育、志愿服务和捐赠给予支持 -/
def socialParticipationSupported (organization individual education volunteering donation : Bool) : Bool :=
  (organization || individual) && (education || volunteering || donation)

theorem individualVolunteeringSupported (organization education donation : Bool) :
    socialParticipationSupported organization true education true donation = true := by
  simp [socialParticipationSupported]

example : socialParticipationSupported true false false false true = true := by decide
example : socialParticipationSupported true false false false false = false := by decide
```

</details>

> 第十四条　本市对生猪、牛、羊、鸡、鸭实行定点屠宰、集中检疫。农村地区个人自宰自食的除外。

[第 14 条 · 适用对象及农村例外 · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 适用对象及农村例外。列举五类畜禽；农村个人自宰自食排除该条要求 -/
inductive SlaughterSpecies where
  | pig | cattle | sheep | chicken | duck | other

def designatedSlaughterAndInspectionRequired (species : SlaughterSpecies)
    (rural personalSelfSlaughter ownConsumption : Bool) : Bool :=
  (match species with
    | .pig | .cattle | .sheep | .chicken | .duck => true
    | .other => false) &&
  !(rural && personalSelfSlaughter && ownConsumption)

theorem ruralPersonalConsumptionExempt (species : SlaughterSpecies) :
    designatedSlaughterAndInspectionRequired species true true true = false := by
  cases species <;> rfl

example : designatedSlaughterAndInspectionRequired .duck true true false = true := by decide
example : designatedSlaughterAndInspectionRequired .cattle true true true = false := by decide
```

</details>

> 第十七条　市农业农村部门按照国家规定，统筹考虑城市规划建设等情况，提出禁止家畜家禽活体交易的区域或者场所，报市人民政府批准后向社会公布。
> 禁止携带家畜家禽活体乘坐公共电汽车、轨道交通车辆、道路客运车辆等公共交通工具，法律法规另有规定的除外。

[第 17 条 · 区域公布与乘车例外 · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L137)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 区域公布与乘车例外。提出区域或场所后须经市政府批准方可公布；活体畜禽乘公共交通受禁，法律法规例外除外 -/
def liveTradeAreaPublicationAllowed (proposedByAgricultureDepartment approvedByCity : Bool) : Bool :=
  proposedByAgricultureDepartment && approvedByCity

def liveAnimalTransitProhibited (liveLivestockOrPoultry publicTransit statutoryException : Bool) : Bool :=
  liveLivestockOrPoultry && publicTransit && !statutoryException

theorem statutoryTransportExceptionApplies (live transit : Bool) :
    liveAnimalTransitProhibited live transit true = false := by
  simp [liveAnimalTransitProhibited]

example : liveTradeAreaPublicationAllowed true true = true := by decide
example : liveTradeAreaPublicationAllowed true false = false := by decide
example : liveAnimalTransitProhibited true true false = true := by decide
example : liveAnimalTransitProhibited true true true = false := by decide
```

</details>

> 第十八条　动物展示、演出、比赛活动的举办者以及互动体验场所的经营者，应当在活动和经营场所显著位置公示依法取得的动物检疫证明、入境货物检验检疫证明和免疫证明，建立并执行免疫、消毒、无害化处理、疫情报告、应急预案等防疫制度。
> 活动举办场所和经营场所的提供者应当对检疫证明、免疫证明等文件进行查验，督促活动举办者和经营者落实动物防疫要求。
> 动物展示、演出、比赛活动的举办者，应当在活动举办五个工作日前向活动举办地的动物防疫部门报告。

[第 18 条 · 证明公示、场所提供者文件查验及活动报送期限 · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 证明公示、场所提供者文件查验及活动报送期限。用主体类别分配公示与核验职责；展示演出比赛举办者须向属地动物防疫部门提前至少五个工作日报告 -/
def animalDocumentsDisplayRequired (organizer operator : Bool) : Bool :=
  organizer || operator

def animalDocumentsVerificationRequired (eventVenueProvider businessVenueProvider : Bool) : Bool :=
  eventVenueProvider || businessVenueProvider

def animalEventReportOk (organizer reportedToLocalDepartment : Bool) (workingDaysAhead : Nat) :
    Bool :=
  !organizer || (reportedToLocalDepartment && decide (5 ≤ workingDaysAhead))

theorem fourWorkingDaysInsufficient (localReport : Bool) :
    animalEventReportOk true localReport 4 = false := by
  cases localReport <;> decide

example : animalEventReportOk true true 5 = true := by decide
example : animalEventReportOk true false 5 = false := by decide
```

</details>

> 第二十三条　违反本办法第十五条规定，未取得定点屠宰证从事牛、羊、鸡、鸭屠宰活动的，由农业农村部门责令关闭，没收动物、动物产品、屠宰工具和设备以及违法所得。屠宰鸡、鸭货值金额不足一千元的，并处五千元以上一万元以下罚款；货值金额一千元以上的，并处货值金额十倍以上二十倍以下罚款。屠宰牛、羊货值金额不足一万元的，并处五万元以上十万元以下罚款；货值金额一万元以上的，并处货值金额十倍以上二十倍以下罚款。
> 牛、羊、鸡、鸭定点屠宰厂（场）出借、转让定点屠宰证的，由农业农村部门吊销定点屠宰证；有违法所得的，由农业农村部门没收违法所得，并处五万元以上十万元以下罚款。

[第 23 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount23 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset23 (fen : Nat) :
    (amount23 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount23 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount23 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount23, decide_eq_true_eq] <;> omega

example : (amount23 1 499999, amount23 1 500000, amount23 1 1000000, amount23 1 1000001) =
    (false, true, true, false) := by decide
example : (amount23 2 4999999, amount23 2 5000000, amount23 2 10000000, amount23 2 10000001) =
    (false, true, true, false) := by decide
example : (amount23 3 4999999, amount23 3 5000000, amount23 3 10000000, amount23 3 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十四条　违反本办法第十七条规定，在本市禁止区域或者场所销售家畜家禽活体的，由市场监督管理部门责令改正，给予警告，没收经营的家畜家禽和器具；情节严重的，对销售者可以并处一千元以上一万元以下罚款。

[第 24 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L40)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 99999, amount24 1 100000, amount24 1 1000000, amount24 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十五条　违反本办法第十八条规定，动物展示、演出、比赛活动的举办者以及互动体验场所的经营者，未建立并执行免疫、消毒、无害化处理、疫情报告、应急预案等防疫制度，或者动物展示、演出、比赛活动的举办者未按照规定报告的，由农业农村部门责令改正，给予警告；情节严重的，并处一千元以上一万元以下罚款。

[第 25 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国动物防疫法》办法.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount25 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset25 (fen : Nat) :
    (amount25 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount25, decide_eq_true_eq] <;> omega

example : (amount25 1 99999, amount25 1 100000, amount25 1 1000000, amount25 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国反恐怖主义法》办法](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89)

国家库镜像公布日 2023-07-28，施行日 2024-01-01。

> 第四条　反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。

[第 4 条 · 依法履职和权利保障 · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 依法履职和权利保障。分别检查依法进行、尊重保障人权及维护公民与组织合法权益 -/
def publicAuthorityRightsRequirements (lawful humanRightsRespected humanRightsProtected citizenInterestsProtected organizationInterestsProtected : Bool) : Bool :=
  lawful && humanRightsRespected && humanRightsProtected && citizenInterestsProtected && organizationInterestsProtected

theorem publicAuthorityRightsRequirementsRequiresOrganizationInterestsProtected (lawful humanRightsRespected humanRightsProtected citizenInterestsProtected : Bool) :
    publicAuthorityRightsRequirements lawful humanRightsRespected humanRightsProtected citizenInterestsProtected false = false := by
  simp [publicAuthorityRightsRequirements]

example : publicAuthorityRightsRequirements true true true true true = true := by decide
example : publicAuthorityRightsRequirements true true true true false = false := by decide
```

</details>

> 第五条　市、区反恐怖主义工作领导机构，在上级反恐怖主义工作领导机构的领导和指挥下，负责制定和组织实施反恐怖主义工作规划、预案、措施，建立健全跨部门情报信息工作机制，指挥对恐怖事件的应对处置，组织开展反恐怖主义宣传教育，加强专业队伍建设，监督反恐怖主义工作责任落实等工作。
> 市、区反恐怖主义工作领导机构的日常工作由其办事机构承担。

[第 5 条 · 第二款日常工作的承担机构 · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二款日常工作的承担机构。市级或区级领导机构的日常工作由其办事机构承担 -/
inductive AdministrativeLevel where
  | city | district
  deriving DecidableEq

inductive AdministrativeOffice where
  | standingOffice (level : AdministrativeLevel)
  deriving DecidableEq

def routineWorkOffice (cityLevel : Bool) : AdministrativeOffice :=
  if cityLevel then .standingOffice .city else .standingOffice .district

theorem cityAndDistrictUseOwnOffice :
    routineWorkOffice true = .standingOffice .city ∧
      routineWorkOffice false = .standingOffice .district :=
  ⟨rfl, rfl⟩

example : routineWorkOffice true = .standingOffice .city := by decide
example : routineWorkOffice true ≠ .standingOffice .district := by decide
```

</details>

> 第十一条　市、区人民政府应当按照事权划分，建立健全反恐怖主义工作经费保障机制，将反恐怖主义工作经费列入本级财政预算。

[第 11 条 · 分级财政责任 · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 分级财政责任。按事权划分建立经费保障机制并将经费列入本级财政预算 -/
def cityDistrictBudgetRequirements (responsibilityAllocationFollowed fundingMechanismEstablished ownLevelBudgetIncluded : Bool) : Bool :=
  responsibilityAllocationFollowed && fundingMechanismEstablished && ownLevelBudgetIncluded

theorem cityDistrictBudgetRequirementsRequiresOwnLevelBudgetIncluded (responsibilityAllocationFollowed fundingMechanismEstablished : Bool) :
    cityDistrictBudgetRequirements responsibilityAllocationFollowed fundingMechanismEstablished false = false := by
  simp [cityDistrictBudgetRequirements]

example : cityDistrictBudgetRequirements true true true = true := by decide
example : cityDistrictBudgetRequirements true true false = false := by decide
```

</details>

> 第二十二条　民用无人驾驶航空器系统销售者应当销售符合有关强制性国家标准的产品；对公安机关、国家安全机关开展有关调查工作予以协助配合。

[第 22 条 · 第一分句销售条件 · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第一分句销售条件。民用无人驾驶航空器系统销售者销售符合有关强制性国家标准的产品 -/
def droneSaleStandardOk (seller productMeetsMandatoryStandards : Bool) : Bool :=
  !seller || productMeetsMandatoryStandards

theorem sellerMustMeetMandatoryStandards :
    droneSaleStandardOk true false = false := rfl

example : droneSaleStandardOk true true = true := by decide
example : droneSaleStandardOk true false = false := by decide
```

</details>

> 第二十九条　互联网服务提供者应当依法落实网络安全、信息内容监督制度和安全技术防范措施，防止含有恐怖主义、极端主义内容的信息传播；发现含有恐怖主义、极端主义内容的信息的，应当立即停止传输，保存相关记录，删除相关信息，并向公安机关或者有关部门报告。
> 提供商品销售或者住宿、即时递送、机动车租赁等信息服务的互联网服务提供者，应当为公安机关、国家安全机关依法进行防范、调查恐怖活动，提供技术接口和解密等技术支持与协助。
> 公安机关、国家安全机关、有关部门和单位、个人在履行反恐怖主义工作职责、义务过程中知悉的个人隐私、个人信息、商业秘密、保密商务信息等，应当依法予以保密，不得泄露或者非法向他人提供。

[第 29 条 · 第三款保密义务 · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第三款保密义务。履职或履行义务中知悉受保护信息的，应依法保密，不得泄露或非法提供 -/
def protectedInformationDutyOk (learnedInDuty protectedInformation preservedConfidence
    leaked providedUnlawfully : Bool) : Bool :=
  !(learnedInDuty && protectedInformation) ||
    (preservedConfidence && !leaked && !providedUnlawfully)

theorem protectedInformationLeakViolatesDuty (preserved unlawful : Bool) :
    protectedInformationDutyOk true true preserved true unlawful = false := by
  simp [protectedInformationDutyOk]

example : protectedInformationDutyOk true true true false false = true := by decide
example : protectedInformationDutyOk true true true false true = false := by decide
```

</details>

> 第三十六条　长途客运业务经营者、服务提供者违反本办法第十八条第二款规定，未在规定的配客站点上下旅客的，由交通运输管理部门责令改正，处一千元以上三千元以下罚款。
> 客运场站经营者违反本办法第十八条第三款规定的，由公安机关责令改正；拒不改正的，处十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处一万元以下罚款。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 99999, amount36 1 100000, amount36 1 300000, amount36 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十七条　小微型客车租赁业务经营者、服务提供者违反本办法第十九条第二款规定，未依法对承租人身份进行查验，或者对身份不明、拒绝身份查验的承租人提供服务的，由公安机关责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。

[第 37 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 9999999, amount37 1 10000000, amount37 1 50000000, amount37 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　即时递送业务经营者、服务提供者违反本办法第二十八条规定的，由主管部门责令改正；拒不改正的，处十万元以上五十万元以下罚款，并对其直接负责的主管人员和其他直接责任人员处十万元以下罚款。

[第 39 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 9999999, amount39 1 10000000, amount39 1 50000000, amount39 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国国家通用语言文字法》若干规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97)

2003年5月30日通过，2003年8月1日起施行。

> 第九条　本市各有关部门新录（聘）用以普通话作为工作语言的播音员、节目主持人和影视话剧演员、教师、国家机关工作人员时，应当进行普通话水平测试，达到国家规定的等级标准。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本市有关部门新录（聘）用第九条列明的岗位人员时，判断本条的测试和等级要求。
@[reducible]
def appointmentMeetsLanguageRequirement (mandarinWorkLanguage tested meetsNationalGrade : Bool) : Prop :=
  mandarinWorkLanguage = true → tested = true ∧ meetsNationalGrade = true

theorem mandarinWorkLanguageRequiresTestAndStandard (tested meetsNationalGrade : Bool) :
    appointmentMeetsLanguageRequirement true tested meetsNationalGrade ↔
      tested = true ∧ meetsNationalGrade = true := by
  simp [appointmentMeetsLanguageRequirement]

example : appointmentMeetsLanguageRequirement true true true := by decide
example : ¬ appointmentMeetsLanguageRequirement true true false := by decide
example : ¬ appointmentMeetsLanguageRequirement true false true := by decide
example : appointmentMeetsLanguageRequirement false false false := by decide
```

</details>

> 第十二条　本市公共场所使用的题词和招牌中的手书字，提倡使用规范汉字。
>
> 本市山川、河流等地名标志，行政区划名称标志，居民地名称以及路名、街名、站名、桥名、建筑物名称标志，名胜古迹、纪念地、游览地标志等公共场所的设施用字应当使用规范汉字。
>
> 违反第二款规定的，由有关行政部门责令改正；拒不改正的，予以警告，并督促其限期改正。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第三款的警告与督促限期改正，违反第二款时的责令改正独立适用。
@[reducible]
def warningAndTimedCorrection (facilityTextViolation refusalToCorrect : Bool) : Prop :=
  facilityTextViolation = true ∧ refusalToCorrect = true

theorem warningRequiresViolationAndRefusal {violation refusal : Bool}
    (h : warningAndTimedCorrection violation refusal) :
    violation = true ∧ refusal = true := h

example : warningAndTimedCorrection true true := by decide
example : ¬ warningAndTimedCorrection true false := by decide
example : ¬ warningAndTimedCorrection false true := by decide
```

</details>

> 第十五条　以普通话作为工作语言的岗位，其工作人员应当在工作中坚持使用普通话。违反规定的，由所在单位对其进行批评教育，责令改正。

[第 15 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断所在单位批评教育并责令改正的触发条件。
@[reducible]
def employerMustEducateAndOrderCorrection (mandarinWorkLanguage usesMandarinAtWork : Bool) : Prop :=
  mandarinWorkLanguage = true ∧ usesMandarinAtWork = false

theorem nonuseTriggersEmployerAction (usesMandarinAtWork : Bool) :
    employerMustEducateAndOrderCorrection true usesMandarinAtWork ↔
      usesMandarinAtWork = false := by
  simp [employerMustEducateAndOrderCorrection]

example : employerMustEducateAndOrderCorrection true false := by decide
example : ¬ employerMustEducateAndOrderCorrection true true := by decide
example : ¬ employerMustEducateAndOrderCorrection false false := by decide
```

</details>

### [北京市实施《中华人民共和国国防教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169)

2007年7月27日通过，2007年9月15日起施行。

> 第二十五条 市和区、县人民政府应当统筹国防教育基地的规划、建设和管理。
>
> 国防教育基地应当对有组织的中小学生免费开放，在全民国防教育日向社会免费开放。

[第 25 条 · 第二款 · 查看 Lean 形式化](北京市实施《中华人民共和国国防教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只判断第二款的免费开放义务。organizedSchoolPupils 表示有组织的中小学生。
@[reducible]
def freeAdmissionRequired (organizedSchoolPupils educationDay : Bool) : Prop :=
  organizedSchoolPupils = true ∨ educationDay = true

theorem educationDayTriggersFreeAdmission (organizedSchoolPupils : Bool) :
    freeAdmissionRequired organizedSchoolPupils true := Or.inr rfl

example : freeAdmissionRequired true false := by decide
example : freeAdmissionRequired false true := by decide
example : ¬ freeAdmissionRequired false false := by decide
```

</details>

### [北京市实施《中华人民共和国城市居民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f)

国家库镜像公布日 2026-07-31，施行日 2026-12-01。

> 第十五条　选民名单应当在选举日的二十日前由居民选举委员会张榜公布。采取每户派代表或者居民代表选举方式的，应当同时公布户的代表或者新一届居民代表名单。
> 对名单有异议的，应当自名单公布之日起五日内向居民选举委员会提出申诉；居民选举委员会应当自收到申诉之日起三日内作出书面处理决定，并公布处理结果。

[第 15 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自名单公布之日起五日内」、2 号「自收到申诉之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft15 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | 2, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue15 (elapsed : Nat) :
    ((∃ r : Int, daysLeft15 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) ∧
    ((∃ r : Int, daysLeft15 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft15] <;> omega

example : (daysLeft15 1 false 4, daysLeft15 1 false 5, daysLeft15 1 false 6, daysLeft15 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft15 2 false 2, daysLeft15 2 false 3, daysLeft15 2 false 4, daysLeft15 2 true 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市实施《中华人民共和国妇女权益保障法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26)

1994年5月21日通过，2009年9月25日修订，2009年11月1日起施行。

> 第十五条
> 学校在录取学生时应当坚持男女平等的原则，除国家规定的特殊专业外，不得以性别为由拒绝录取女性或者提高对女性的录取标准。
>
> 学校应当进行男女平等基本国策教育，并根据女性青少年特点，进行青春期的心理、生理卫生教育，开展适合女性青少年特点的体育、文化娱乐活动，保障女性青少年身心健康发展。

[第 15 条 · 第一款录取限制及例外 · 查看 Lean 形式化](北京市实施《中华人民共和国妇女权益保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于学校录取。后两个参数均指以性别为由的行为。
-- 此处表达第一款的具体禁止及例外，第二款职责另由条文规定。
@[reducible]
def admissionPracticeProhibited
    (nationallyDesignatedSpecialMajor rejectedWoman raisedStandardForWomen : Bool) : Prop :=
  nationallyDesignatedSpecialMajor = false ∧
    (rejectedWoman = true ∨ raisedStandardForWomen = true)

theorem ordinaryMajorProhibitsEitherAdmissionPractice (rejected raised : Bool) :
    admissionPracticeProhibited false rejected raised ↔
      rejected = true ∨ raised = true := by
  simp [admissionPracticeProhibited]

example : admissionPracticeProhibited false true false := by decide
example : admissionPracticeProhibited false false true := by decide
example : ¬ admissionPracticeProhibited true true false := by decide
example : ¬ admissionPracticeProhibited false false false := by decide
```

</details>

### [北京市实施《中华人民共和国工会法》办法](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe)

国家库镜像公布日 2026-03-27，施行日 2026-05-01。

> 第二十六条　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形之一的，工会应当代表职工与其交涉，要求停止侵害，采取措施予以改正；单位应当予以研究处理，并在十五日内向工会作出书面答复；拒不改正的，工会有权提请人力资源社会保障、应急管理和卫生健康等部门依法处理：
> （一）克扣、拖欠职工工资的；
> （二）不提供劳动安全卫生设施、条件或者劳动安全卫生设施、条件不符合国家规定的；
> （三）随意延长劳动时间的；
> （四）不按照规定支付加班费的；
> （五）未依法为职工缴纳社会保险费、住房公积金的；
> （六）侵犯女职工、残疾职工或者未成年工特殊权益的；
> （七）其他严重侵犯职工劳动权益的。
> 人力资源社会保障、应急管理和卫生健康等部门接到工会书面处理建议，应当依法作出处理，并自作出处理决定之日起十五个工作日内将处理结果书面告知工会。

[第 26 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市实施《中华人民共和国工会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自作出处理决定之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft26 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue26 (elapsed : Nat) :
    ((∃ r : Int, daysLeft26 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft26] <;> omega

example : (daysLeft26 1 true 14, daysLeft26 1 true 15, daysLeft26 1 true 16, daysLeft26 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十一条　工会对违反本办法规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
> 人民政府或者有关部门接到工会提出的申请，应当依法作出处理，并自作出处理决定之日起十五个工作日内将处理结果书面告知工会。

[第 51 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市实施《中华人民共和国工会法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自作出处理决定之日起十五个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft51 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue51 (elapsed : Nat) :
    ((∃ r : Int, daysLeft51 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft51] <;> omega

example : (daysLeft51 1 true 14, daysLeft51 1 true 15, daysLeft51 1 true 16, daysLeft51 1 false 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市实施《中华人民共和国归侨侨眷权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81)

1994年1月14日通过，2005年10月20日修正。

> 第十六条
> 国家机关、社会团体和国有企业、事业单位招用职工时，在同等条件下，应当优先录用归侨学生、归侨子女和华侨在国内的子女。
>
> 归侨学生、归侨子女和华侨在国内的子女组织起来就业和自谋职业的，有关部门应当给予扶持。

[第 16 条 · 第一款 · 查看 Lean 形式化](北京市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第一款的招用职工情形，单位和人员的身份由调用方核实。
@[reducible]
def priorityRequired (coveredEmployer equalQualifications returnedOverseasStudent
    childOfReturnee childInChinaOfOverseasChinese : Bool) : Prop :=
  coveredEmployer = true ∧ equalQualifications = true ∧
    (returnedOverseasStudent = true ∨ childOfReturnee = true ∨
      childInChinaOfOverseasChinese = true)

theorem equalQualificationsTriggerPriority (student child childInChina : Bool) :
    priorityRequired true true student child childInChina ↔
      student = true ∨ child = true ∨ childInChina = true := by
  simp [priorityRequired]

example : priorityRequired true true false false true := by decide
example : ¬ priorityRequired true false false false true := by decide
example : ¬ priorityRequired false true true false false := by decide
example : ¬ priorityRequired true true false false false := by decide
```

</details>

### [北京市实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6)

国家库镜像公布日 2019-11-27，施行日 2019-11-27。

> 第十九条　在地下文物埋藏区进行建设工程的，建设单位应当在施工前报请市文物部门组织考古调查、勘探。
> 在旧城区进行建设用地一万平方米以上建设工程的，建设单位应当在施工前报请市文物部门组织在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
> 市文物部门应当自收到申请之日起五日内组织考古调查、勘探。考古调查、勘探中发现文物的，由市文物部门根据文物保护的要求会同建设单位共同商定保护措施。在发现重要文物的区域，市文物部门可以会同市规划和自然资源部门划定临时禁止建设区。

[第 19 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市实施《中华人民共和国文物保护法》办法.lean#L51)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到申请之日起五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft19 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue19 (elapsed : Nat) :
    ((∃ r : Int, daysLeft19 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft19] <;> omega

example : (daysLeft19 1 false 4, daysLeft19 1 false 5, daysLeft19 1 false 6, daysLeft19 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第二十八条　有下列行为之一的，由市或者区文物部门责令改正，造成严重后果的，处五万元以上五十万元以下的罚款：
> （一）违反本办法第十三条第一款规定，擅自变更修缮方案修缮不可移动文物，明显改变文物原状的；
> （二）违反本办法第十三条第二款规定，对文物建筑进行装修，不符合文物建筑装修标准，对文物建筑造成破坏的；
> （三）违反本办法第十四条第一款规定，安装、使用自动报警、灭火、避雷等设施对文物建筑造成破坏的；
> （四）违反本办法第十四条第二款规定，遇有危及文物安全的重大险情，未及时采取措施或者未向文物部门报告的。

[第 28 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国文物保护法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 4999999, amount28 1 5000000, amount28 1 50000000, amount28 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十九条　违反本办法第十六条的规定，举办者擅自举办活动或者更改活动计划，由原批准的文物部门责令改正，没收违法所得，并处十万元以上二十万元以下的罚款。

[第 29 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国文物保护法》办法.lean#L34)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上二十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount29 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset29 (fen : Nat) :
    (amount29 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  all_goals simp only [amount29, decide_eq_true_eq] <;> omega

example : (amount29 1 9999999, amount29 1 10000000, amount29 1 20000000, amount29 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国村民委员会组织法》办法](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804)

国家库镜像公布日 2026-07-31，施行日 2026-12-01。

> 第十四条　登记参加选举的村民名单应当在选举日的二十日前由村民选举委员会张榜公布。
> 对登记参加选举的村民名单有异议的，应当自名单公布之日起五日内向村民选举委员会提出申诉；村民选举委员会应当自收到申诉之日起三日内作出书面处理决定，并公布处理结果。
> 已在户籍所在村或者居住村登记参加选举的村民，不得再参加其他地方村民委员会的选举。

[第 14 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市实施《中华人民共和国村民委员会组织法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自名单公布之日起五日内」、2 号「自收到申诉之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft14 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (5 - (elapsed : Int))
  | 2, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue14 (elapsed : Nat) :
    ((∃ r : Int, daysLeft14 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) ∧
    ((∃ r : Int, daysLeft14 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft14] <;> omega

example : (daysLeft14 1 false 4, daysLeft14 1 false 5, daysLeft14 1 false 6, daysLeft14 1 true 5) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft14 2 false 2, daysLeft14 2 false 3, daysLeft14 2 false 4, daysLeft14 2 true 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市实施《中华人民共和国档案法》办法](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96)

1997年10月16日通过，2001年8月3日第一次修正，2016年11月25日第二次修正。

> 第九条　综合档案馆的设立、变更和撤销，由同级人民政府批准；专门档案馆的设立、变更和撤销，经市档案行政管理部门审核后，由市人民政府批准；单位档案机构的设立、变更和撤销，应当分别向市或者区档案行政管理部门申报登记。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国档案法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ArchiveKind where
  | comprehensive | specialized | unit

-- 限于设立、变更或撤销。申报登记的管辖机关由调用方核实。
@[reducible]
def organizationProcedureMet (kind : ArchiveKind)
    (sameLevelApproval priorMunicipalReview municipalApproval filedWithCompetentOffice : Bool) :
    Prop :=
  match kind with
  | .comprehensive => sameLevelApproval = true
  | .specialized => priorMunicipalReview = true ∧ municipalApproval = true
  | .unit => filedWithCompetentOffice = true

theorem specializedArchiveRequiresPriorReview (localApproval review cityApproval filed : Bool) :
    organizationProcedureMet .specialized localApproval review cityApproval filed ↔
      review = true ∧ cityApproval = true := by
  rfl

example : organizationProcedureMet .specialized false true true false := by decide
example : ¬ organizationProcedureMet .specialized true false true true := by decide
example : organizationProcedureMet .unit false false false true := by decide
```

</details>

> 第三十二条　单位或者个人可以无偿利用其移交、捐赠、寄存在档案馆的档案；利用其他档案的，应当按照国家和本市的有关规定缴纳费用。

[第 32 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国档案法》办法.lean#L37)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于单位或个人利用档案馆档案。三个参数均指该利用者本人的行为。
@[reducible]
def eligibleForFreeUse (transferred donated deposited : Bool) : Prop :=
  transferred = true ∨ donated = true ∨ deposited = true

theorem ownContributionsQualifyForFreeUse (transferred donated deposited : Bool) :
    eligibleForFreeUse transferred donated deposited ↔
      transferred = true ∨ donated = true ∨ deposited = true := by
  rfl

example : eligibleForFreeUse false true false := by decide
example : eligibleForFreeUse false false true := by decide
example : ¬ eligibleForFreeUse false false false := by decide
```

</details>

### [北京市实施《中华人民共和国森林法》办法](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f)

国家库镜像公布日 2025-09-26，施行日 2026-01-01。

> 第三十六条　违反本办法第十八条第二款第二项规定，采集本市重点保护野生植物未按照规定报告的，由区园林绿化部门或者农业农村部门责令停止违法行为，给予警告；情节严重的，并处一千元以上一万元以下罚款。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国森林法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 99999, amount36 1 100000, amount36 1 1000000, amount36 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国残疾人保障法》办法](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935)

1994年7月22日通过，2011年11月18日修订，2019年5月30日修正。

> 第十一条  申请残疾评定的人员应当按照本市有关规定到户籍所在地居民委员会或者村民委员会领取残疾评定申请表，并到区卫生健康部门会同残疾人联合会确定的医疗机构进行医学诊断；区残疾评定委员会根据医学诊断结果作出残疾评定结论。申请残疾评定人员对区残疾评定委员会作出的残疾评定结论有异议的，可以向市残疾评定委员会申请复查。经评定符合国务院规定的残疾标准的人员，由区残疾人联合会核发残疾人证。
>
> 居民委员会、村民委员会、有关医疗机构及残疾人联合会应当为残疾人申请残疾评定提供便利和服务。
>
> 残疾人凭残疾人证享受国家和本市规定的相关福利待遇。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国残疾人保障法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本市残疾评定申请人；仅判断复查申请和发证两个环节。
def assessmentOutcomes (objects meetsStandard : Bool) : Bool × Bool :=
  (objects, meetsStandard)

theorem objectionAndCertificationHaveSeparateConditions (meetsStandard : Bool) :
    assessmentOutcomes true meetsStandard = (true, meetsStandard) := rfl

example : assessmentOutcomes true true = (true, true) := by decide
example : assessmentOutcomes true false ≠ (true, true) := by decide
example : assessmentOutcomes false true ≠ (true, true) := by decide
```

</details>

> 第二十六条  普通高级中等学校、中等职业学校和高等院校应当按照国家和本市有关规定，允许符合条件的残疾人报考，对达到录取标准的，必须录取，不得拒收。
>
> 普通高级中等学校、中等职业学校和高等院校应当通过随班就读或者附设的特殊教育班，对残疾人实施文化教育和职业教育。
>
> 高级中等以上特殊教育机构应当根据残疾人特点开展职业教育。

[第 26 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国残疾人保障法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于原文列举的学校和残疾人报考，条件及录取标准依国家和本市规定认定。
def admissionOutcomes (eligibleToApply meetsAdmissionStandard : Bool) : Bool × Bool :=
  (eligibleToApply, eligibleToApply && meetsAdmissionStandard)

theorem qualifiedApplicantMustBeAdmitted (meetsAdmissionStandard : Bool) :
    admissionOutcomes true meetsAdmissionStandard = (true, meetsAdmissionStandard) := rfl

example : admissionOutcomes true true = (true, true) := by decide
example : admissionOutcomes true false = (true, false) := by decide
example : admissionOutcomes true false ≠ (true, true) := by decide
```

</details>

> 第四十三条  机关、团体、企业事业单位应当支持、鼓励、组织本单位残疾人参加文化、体育、娱乐活动。残疾人参加区级以上组织的文艺、体育活动，所在单位应当支持，保证其工资和福利待遇不受影响；无工作单位的，由组织单位给予适当补助。

[第 43 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国残疾人保障法》办法.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第二句的活动保障；活动类型和组织层级由调用方认定。
inductive ActivitySupport where
  | outsideSpecificRule | preservePayAndBenefits | organizerSubsidy
  deriving DecidableEq

def activitySupport (organizedAtDistrictLevelOrAbove hasWorkUnit : Bool) : ActivitySupport :=
  if organizedAtDistrictLevelOrAbove then
    if hasWorkUnit then .preservePayAndBenefits else .organizerSubsidy
  else .outsideSpecificRule

theorem supportDependsOnWorkUnit (hasWorkUnit : Bool) :
    activitySupport true hasWorkUnit = .organizerSubsidy ↔ hasWorkUnit = false := by
  cases hasWorkUnit <;> decide

example : activitySupport true false = .organizerSubsidy := by decide
example : activitySupport true true ≠ .organizerSubsidy := by decide
example : activitySupport false false = .outsideSpecificRule := by decide
```

</details>

### [北京市实施《中华人民共和国母婴保健法》办法](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61)

国家库镜像公布日 2021-03-12，施行日 2021-03-12。

> 第三十六条　未取得市、区卫生健康部门颁发的有关合格证书，有母婴保健法第三十五条所列行为之一的，由市、区卫生健康部门给予警告，责令停止违法行为，没收违法所得；违法所得五千元以上的，并处违法所得三倍以上五倍以下的罚款；没有违法所得或者违法所得不足五千元的，并处五千元以上二万元以下的罚款。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国母婴保健法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上二万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 499999, amount36 1 500000, amount36 1 2000000, amount36 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国民办教育促进法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3)

2006年11月3日通过。

> 第二十条　实施学历教育的民办学校应当建立学籍管理制度，并报审批机关备案；实施非学历教育的民办学校应当建立学生注册登记制度，建立学业成绩档案。

[第 20 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国民办教育促进法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 按民办学校所实施的教育类型，核对该类型的义务。
@[reducible]
def «学生管理程序» («学历教育» «有学籍制度» «已向审批机关备案» «有注册制度» «有成绩档案» : Bool) : Prop :=
  if «学历教育» then «有学籍制度» = true ∧ «已向审批机关备案» = true
  else «有注册制度» = true ∧ «有成绩档案» = true

theorem «学籍管理制度须报审批机关备案» («备案» «注册» «成绩» : Bool) :
    «学生管理程序» true true «备案» «注册» «成绩» ↔ «备案» = true := by
  simp [«学生管理程序»]

example : «学生管理程序» true true true false false := by decide
example : ¬ «学生管理程序» true true false true true := by decide
example : «学生管理程序» false false false true true := by decide
example : ¬ «学生管理程序» false false false true false := by decide
```

</details>

> 第二十八条　民办学校变更学校地址或者在审批机关批准的区域外增设教学地点的，应当重新办理审批、登记手续。民办学校在审批机关批准的区域内增设教学地点的，应当报审批机关备案，未备案的，由审批机关责令限期改正。

[第 28 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国民办教育促进法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 每次核对一项地址变更或教学地点增设。这里只建模学校办理手续的义务。
inductive «地点事项» where
  | «变更地址»
  | «区域外增设»
  | «区域内增设»

@[reducible]
def «地点手续完成» («事项» : «地点事项») («已重新审批» «已重新登记» «已向审批机关备案» : Bool) : Prop :=
  match «事项» with
  | .«变更地址» | .«区域外增设» => «已重新审批» = true ∧ «已重新登记» = true
  | .«区域内增设» => «已向审批机关备案» = true

theorem «区域外增设须重新审批和登记» («审批» «登记» «备案» : Bool) :
    «地点手续完成» .«区域外增设» «审批» «登记» «备案» ↔ «审批» = true ∧ «登记» = true := by
  rfl

example : «地点手续完成» .«变更地址» true true false := by decide
example : «地点手续完成» .«区域内增设» false false true := by decide
example : ¬ «地点手续完成» .«区域外增设» true false true := by decide
example : ¬ «地点手续完成» .«区域内增设» true true false := by decide
```

</details>

### [北京市实施《中华人民共和国气象法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0)

2005年12月1日通过，2019年7月26日修正。

> 第五条  市和区气象主管机构在上级气象主管机构和本级人民政府的领导下，负责本行政区域内的气象工作。未设置气象主管机构的区，其气象工作由市气象主管机构负责。
>
> 发展改革、财政、规划自然资源、住房城乡建设、水务、公安、应急管理、广播电视、通信等部门应当按照各自的职责做好与气象相关的工作。

[第 5 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国气象法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第一款的区内气象工作主管机构，既有区级机构与未设区级机构两种情形分别处理。
inductive MeteorologicalAgency
  | city
  | district
  deriving DecidableEq

def responsibleDistrictAgency (hasDistrictAgency : Bool) : MeteorologicalAgency :=
  if hasDistrictAgency then .district else .city

theorem cityResponsibleWithoutDistrictAgency :
    responsibleDistrictAgency false = .city := rfl

example : responsibleDistrictAgency true = .district := rfl
example : responsibleDistrictAgency true ≠ .city := by decide
```

</details>

### [北京市实施《中华人民共和国水法》办法](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae)

国家库镜像公布日 2025-05-30，施行日 2025-05-30。

> 第四十四条　违反本办法第十七条规定，未经批准开凿机井的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，限期补办手续，并处二万元以上六万元以下的罚款；逾期不补办手续的，责令封井。

[第 44 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国水法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上六万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 60000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 4000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 1999999, amount44 1 2000000, amount44 1 6000000, amount44 1 6000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十五条　违反本办法第十八条规定，在禁止开凿机井的地区开凿机井的，由水务部门责令停止违法行为，限期封井，并处七万元以上十万元以下的罚款。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国水法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「七万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (70000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 7000000 ≤ fen ∧ fen - 7000000 ≤ 3000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 6999999, amount45 1 7000000, amount45 1 10000000, amount45 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本办法第十九条规定，未经批准在严格限制开凿机井的地区开凿机井的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，限期封井，并处五万元以上八万元以下的罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国水法》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上八万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 80000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 3000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 4999999, amount46 1 5000000, amount46 1 8000000, amount46 1 8000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十七条　违反本办法第二十条规定，未经批准开采基岩水的，或者未依照批准的取水许可规定条件取水的，由水务部门责令停止违法行为，并处六万元以上十万元以下的罚款。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国水法》办法.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「六万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (60000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 6000000 ≤ fen ∧ fen - 6000000 ≤ 4000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 5999999, amount47 1 6000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国消费者权益保护法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e)

1995年6月8日通过，1997年9月5日修正，1998年1月1日起施行。

> 第七条　实行保修的商品，在保修期内没有保修点或者保修点已经撤销的，商品的销售者应当按照消费者的要求负责修理、更换或者退货。

[第 7 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive WarrantyPoint where
  | absent
  | withdrawn
  | operating

/- 已提出修理、更换或者退货要求。返回是否触发本条所定的销售者义务。 -/
def sellerHandlesWarrantyClaim (covered withinPeriod : Bool) (point : WarrantyPoint) : Bool :=
  covered && withinPeriod &&
    match point with
    | .absent | .withdrawn => true
    | .operating => false

theorem sellerDutyWithoutWarrantyPoint (point : WarrantyPoint) :
    sellerHandlesWarrantyClaim true true point = true ↔
      point = .absent ∨ point = .withdrawn := by
  cases point <;> simp [sellerHandlesWarrantyClaim]

example : sellerHandlesWarrantyClaim true true .withdrawn = true := by decide
example : sellerHandlesWarrantyClaim true false .withdrawn = false := by decide
example : sellerHandlesWarrantyClaim true true .operating = false := by decide
```

</details>

> 第十条　因商品存在质量问题，消费者要求退货的，遇价格下降时，按原价格退还货款；价格上涨时，按新价格退还货款。法律、法规另有规定或者当事人双方另有约定的除外。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 已确认商品存在质量问题且消费者要求退货。价格使用同一最小货币单位。
   none 表示本条默认计算规则因法律、法规规定或双方约定而让位。 -/
def defaultRefund (original current : Nat) (otherLaw otherAgreement : Bool) : Option Nat :=
  if otherLaw || otherAgreement then none
  else some (if original < current then current else original)

theorem defaultRefundWhenPriceChanges (original current : Nat) :
    (current < original → defaultRefund original current false false = some original) ∧
    (original < current → defaultRefund original current false false = some current) := by
  constructor
  · intro h
    simp [defaultRefund, Nat.not_lt_of_ge (Nat.le_of_lt h)]
  · intro h
    simp [defaultRefund, h]

example : defaultRefund 100 120 false false = some 120 := by decide
example : defaultRefund 100 80 false false = some 100 := by decide
example : defaultRefund 100 120 true false = none := by decide
example : defaultRefund 100 120 false true = none := by decide
```

</details>

> 第十二条　从事服务业的经营者，应当明示服务项目，标明服务价格，保证服务质量。
>
> 从事服务业的经营者在提供服务的过程中给消费者造成损失的，应当赔偿消费者受到的直接损失。

[第 12 条 · 第二款 · 查看 Lean 形式化](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L60)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ServiceLoss where
  | direct
  | indirect

/- 对象为从事服务业的经营者。causedDuringService 表示提供服务时给消费者造成该损失。 -/
def mustCompensateServiceLoss (causedDuringService : Bool) (loss : ServiceLoss) : Bool :=
  causedDuringService &&
    match loss with
    | .direct => true
    | .indirect => false

theorem directLossIsCompensable (causedDuringService : Bool) (loss : ServiceLoss) :
    mustCompensateServiceLoss causedDuringService loss = true ↔
      causedDuringService = true ∧ loss = .direct := by
  cases causedDuringService <;> cases loss <;> simp [mustCompensateServiceLoss]

example : mustCompensateServiceLoss true .direct = true := by decide
example : mustCompensateServiceLoss true .indirect = false := by decide
example : mustCompensateServiceLoss false .direct = false := by decide
```

</details>

### [北京市实施《中华人民共和国渔业法》办法](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c)

1990年9月8日通过，1997年4月15日修正，2007年7月27日修订，2007年9月1日起施行。

> 第十四条
> 在密云水库、怀柔水库、官厅水库以及其他重要渔业水域从事捕捞作业的单位和个人应当依法申请领取捕捞许可证。区、县渔政监督管理机构具体负责捕捞许可证的办理。
>
> 前款规定的其他重要渔业水域由市渔业行政主管部门向社会公布。

[第 14 条 · 申请义务 · 查看 Lean 形式化](北京市实施《中华人民共和国渔业法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断本条对捕捞作业单位或个人的申请义务，不判断许可证办理或核发结果。
@[reducible]
def mustApplyForFishingPermit (fishing namedReservoir announcedImportantWaters : Bool) : Prop :=
  fishing = true ∧ (namedReservoir = true ∨ announcedImportantWaters = true)

theorem announcedImportantWatersRequireApplication (namedReservoir : Bool) :
    mustApplyForFishingPermit true namedReservoir true := by
  simp [mustApplyForFishingPermit]

example : mustApplyForFishingPermit true true false := by decide
example : ¬ mustApplyForFishingPermit true false false := by decide
example : ¬ mustApplyForFishingPermit false true false := by decide
```

</details>

### [北京市实施《中华人民共和国矿山安全法》办法](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c)

国家库镜像公布日 2021-09-24，施行日 2021-09-24。

> 第十九条　当事人应当自收到行政处罚决定书之日起十五日内，到指定的银行缴纳罚款；到期不缴纳罚款的，每日按罚款数额的百分之三加处罚款，加处罚款的数额不得超出罚款的数额。

[第 19 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市实施《中华人民共和国矿山安全法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到行政处罚决定书之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft19 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue19 (elapsed : Nat) :
    ((∃ r : Int, daysLeft19 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft19] <;> omega

example : (daysLeft19 1 false 14, daysLeft19 1 false 15, daysLeft19 1 false 16, daysLeft19 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

### [北京市实施《中华人民共和国突发事件应对法》办法](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d)

2008年5月23日通过，2008年7月1日起施行。

> 第六十条
> 公民参加应急救援工作或者协助维护社会秩序期间，其在本单位的工资待遇和福利不变。没有工作单位的，由所在地区、县人民政府给予补贴。
>
> 市和区、县人民政府对在应急救援工作中伤亡的人员，依法给予抚恤。

[第 60 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国突发事件应对法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于参加应急救援或协助维护社会秩序期间的待遇，条文另有伤亡抚恤规定。
inductive ParticipationBenefit where
  | preservedEmploymentPayAndBenefits
  | localDistrictOrCountySubsidy
  deriving DecidableEq

def participationBenefit (hasWorkUnit : Bool) : ParticipationBenefit :=
  if hasWorkUnit then .preservedEmploymentPayAndBenefits else .localDistrictOrCountySubsidy

theorem subsidyIffWithoutWorkUnit (hasWorkUnit : Bool) :
    participationBenefit hasWorkUnit = .localDistrictOrCountySubsidy ↔ hasWorkUnit = false := by
  cases hasWorkUnit <;> decide

example : participationBenefit true = .preservedEmploymentPayAndBenefits := by decide
example : participationBenefit false = .localDistrictOrCountySubsidy := by decide
example : participationBenefit true ≠ .localDistrictOrCountySubsidy := by decide
```

</details>

### [北京市实施《中华人民共和国红十字会法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7)

1994年10月19日通过，自公布之日起施行。

> 第十四条
> 各级红十字会应当建立经费收支、财产管理和所办社会福利单位经济活动的审查监督制度，并每年向理事会报告。

[第 14 条 · 全文 · 查看 Lean 形式化](北京市实施《中华人民共和国红十字会法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 社会福利单位经济活动的覆盖条件按实际开办情况判断。
@[reducible]
def oversightMeetsArticle
    (finances property hasWelfareUnits welfareActivities annualCouncilReport : Bool) : Prop :=
  finances = true ∧ property = true ∧
    (hasWelfareUnits = true → welfareActivities = true) ∧ annualCouncilReport = true

theorem welfareUnitsRequireCoverage {finances property welfareActivities report : Bool}
    (h : oversightMeetsArticle finances property true welfareActivities report) :
    welfareActivities = true ∧ report = true :=
  ⟨h.2.2.1 rfl, h.2.2.2⟩

example : oversightMeetsArticle true true false false true := by decide
example : ¬ oversightMeetsArticle true true true false true := by decide
example : ¬ oversightMeetsArticle true true true true false := by decide
```

</details>

### [北京市实施《中华人民共和国职业教育法》办法](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc)

1997年9月5日通过，1997年10月1日起施行。

> 第十条
> 在本市行政区域内设立职业学校和职业培训机构应当具备法律规定的基本条件，并经过审批。职业学校和职业培训机构设立、变更、终止的审批办法，由市人民政府规定。

[第 10 条 · 本条部分规则 · 查看 Lean 形式化](北京市实施《中华人民共和国职业教育法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于在北京市设立职业学校或职业培训机构的条件和审批，不涉及变更、终止或具体审批办法。
@[reducible]
def establishmentMeetsArticle (legalConditions approved : Bool) : Prop :=
  legalConditions = true ∧ approved = true

theorem qualifiedEstablishmentRequiresApproval (approved : Bool) :
    establishmentMeetsArticle true approved ↔ approved = true := by
  simp [establishmentMeetsArticle]

example : establishmentMeetsArticle true true := by decide
example : ¬ establishmentMeetsArticle true false := by decide
example : ¬ establishmentMeetsArticle false true := by decide
```

</details>

### [北京市实施《中华人民共和国节约能源法》办法](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e)

国家库镜像公布日 2019-11-27，施行日 2019-11-27。

> 第六十六条　节能服务机构从事节能咨询、设计、评估、检测、审计、认证等活动提供虚假信息的，由发展改革部门责令改正，没收违法所得，并处五万元以上十万元以下罚款，并将违法行为信息记入本市企业信用信息系统。

[第 66 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国节约能源法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 4999999, amount66 1 5000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　用能单位未按照规定配备、使用能源计量器具的，由市场监督管理部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。

[第 67 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国节约能源法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 999999, amount67 1 1000000, amount67 1 5000000, amount67 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十九条　能源生产经营单位无偿向本单位职工提供能源或者对能源消费实行包费制的，由发展改革部门责令限期改正；逾期不改正的，处五万元以上二十万元以下罚款。

[第 69 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国节约能源法》办法.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 4999999, amount69 1 5000000, amount69 1 20000000, amount69 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国道路交通安全法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d)

国家库镜像公布日 2018-09-28，施行日 2018-09-28。

> 第十一条　公安机关交通管理部门应当自受理机动车登记申请之日起5个工作日内完成审查工作，对符合规定条件的，应当发放机动车登记证书、号牌和行驶证；对不符合规定条件的，应当向申请人说明不予登记的理由。
> 摩托车和道路专项作业车辆登记，应当符合本市的交通发展规划，在限定的区域内实行总量控制。

[第 11 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市实施《中华人民共和国道路交通安全法》办法.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理机动车登记申请之日起5个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft11 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (5 - (elapsed : Int))
  | _, _ => none

theorem notOverdue11 (elapsed : Nat) :
    ((∃ r : Int, daysLeft11 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 5) := by
  all_goals simp [daysLeft11] <;> omega

example : (daysLeft11 1 true 4, daysLeft11 1 true 5, daysLeft11 1 true 6, daysLeft11 1 false 5) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第一百零八条　违反本办法第七十六条规定，未履行道路交通安全防范责任制度的，公安机关交通管理部门可以约谈负责人，责令限期改正；逾期不改正的，禁止其机动车上道路行驶，可并处1万元以上5万元以下罚款。

[第 108 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国道路交通安全法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount108 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset108 (fen : Nat) :
    (amount108 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount108, decide_eq_true_eq] <;> omega

example : (amount108 1 999999, amount108 1 1000000, amount108 1 5000000, amount108 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国防洪法》办法](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e)

国家库镜像公布日 2019-07-26，施行日 2019-07-26。

> 第四十五条　违反本办法第十九条规定，在水库、闸坝管理和保护范围内以及河道、湖泊保护范围内，进行爆破、打井、采石、取土等危害防洪工程设施安全的活动的，由水行政主管部门责令停止违法行为，恢复原状或者采取其他补救措施，可以处1万元以上5万元以下罚款。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国防洪法》办法.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 5000000, amount45 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国防震减灾法》规定](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93)

国家库镜像公布日 2013-07-26，施行日 2014-01-01。

> 第二十八条　违反本规定第七条第二款规定，建设单位未建设强震动监测设施的，地震工作主管部门应当责令限期改正；逾期不改正的，处2万元以上20万元以下罚款。

[第 28 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实施《中华人民共和国防震减灾法》规定.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上20万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 1999999, amount28 1 2000000, amount28 1 20000000, amount28 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市实施《中华人民共和国集会游行示威法》办法](https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057)

1989年12月28日通过。

> 第四条　本市集会、游行、示威的主管机关，是集会、游行、示威举行地的公安分局和县公安局；游行、示威路线经过本市两个以上区、县的，主管机关为市公安局。

[第 4 条 · 游行、示威的主管机关 · 查看 Lean 形式化](北京市实施《中华人民共和国集会游行示威法》办法.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 只判断本市游行、示威的路线是否触发市公安局主管；参数为经过的不同区、县数。
@[reducible]
def municipalAuthorityForRoute (districtCount : Nat) : Prop :=
  2 ≤ districtCount

theorem twoDistrictsRequireMunicipalAuthority : municipalAuthorityForRoute 2 := by decide

example : municipalAuthorityForRoute 3 := by decide
example : ¬ municipalAuthorityForRoute 1 := by decide
```

</details>

> 第九条　集会、游行、示威的负责人对公安机关不许可的决定不服的，可以自接到决定通知书之日起三日内，向作出不许可决定的公安机关的同级人民政府申请复议。人民政府应当自接到申请复议书之日起三日内作出决定。

[第 9 条 · 申请复议与作出决定的时限 · 查看 Lean 形式化](北京市实施《中华人民共和国集会游行示威法》办法.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于负责人不服不许可决定且向有权机关申请复议，两段天数分别从各自收件时起算。
@[reducible]
def reviewTimingsMeetArticle (applicationDays decisionDays : Nat) : Prop :=
  applicationDays ≤ 3 ∧ decisionDays ≤ 3

theorem reviewDeadlinesAreIndependent (applicationDays decisionDays : Nat)
    (h : reviewTimingsMeetArticle applicationDays decisionDays) :
    applicationDays ≤ 3 ∧ decisionDays ≤ 3 := h

example : reviewTimingsMeetArticle 3 3 := by decide
example : ¬ reviewTimingsMeetArticle 4 1 := by decide
example : ¬ reviewTimingsMeetArticle 1 4 := by decide
```

</details>

### [北京市实验动物管理条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de)

国家库镜像公布日 2021-07-30，施行日 2021-07-30。

> 第三十五条　违反本条例第六条第三款规定，未取得实验动物生产许可证、实验动物使用许可证或者许可证已过期，从事实验动物工作的，由市科学技术部门责令停止违法行为，处五万元以上十万元以下的罚款；对责任人员由其所在单位或者上级主管部门给予处分。

[第 35 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实验动物管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 4999999, amount35 1 5000000, amount35 1 10000000, amount35 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十八条　违反本条例第二十九条第三款规定，将使用后的实验动物流入市场的，由市科学技术部门责令改正，处三万元以上五万元以下的罚款；情节严重的，吊销实验动物生产许可证、实验动物使用许可证。法律、法规另有规定的，从其规定。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市实验动物管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 2999999, amount38 1 3000000, amount38 1 5000000, amount38 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市审计条例](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94)

2012年7月27日通过，2017年9月22日第一次修正，2023年11月24日第二次修正。

> 第九条　审计机关应当依据法律、法规和其他有关规定，按照本级人民政府和上一级审计机关的要求，于每年第四季度提出下一年度审计项目计划草案，征求本级人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。市和区人民代表大会常务委员会按照监督工作需要，可以要求本级人民政府开展相关审计或者专项审计调查。
>
> 审计项目计划按照规定程序批准后执行。
>
> 区年度审计项目计划经批准后应当按照规定上报；区年度审计项目计划的执行情况，应当按照规定向市审计机关报告。

[第 9 条 · 全文 · 查看 Lean 形式化](北京市审计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 检查草案提出季度、人大有关机构意见征求，以及执行前批准这三项程序。
@[reducible]
def annualPlanProcedure (draftQuarter : Nat) (consulted approvedBeforeExecution : Bool) : Prop :=
  draftQuarter = 4 ∧ consulted = true ∧ approvedBeforeExecution = true

theorem planNeedsFourthQuarterAndApproval {quarter : Nat} {consulted approved : Bool}
    (h : annualPlanProcedure quarter consulted approved) : quarter = 4 ∧ approved = true :=
  ⟨h.1, h.2.2⟩

example : annualPlanProcedure 4 true true := by decide
example : ¬ annualPlanProcedure 3 true true := by decide
example : ¬ annualPlanProcedure 4 true false := by decide
```

</details>

> 第二十二条　审计结果应当通过新闻媒体、政府网站等途径向社会公布。
>
> 审计工作报告经本级人民代表大会常务委员会审议后向社会公布。其他审计结果经履行规定的审核程序后7个工作日内，由审计机关向社会公布。
>
> 审计机关公布的审计结果应当包括被审计单位的基本情况，审计机关对被审计单位作出的审计评价，被审计单位存在的问题，审计机关提出的处理意见和建议，被审计单位的整改情况等内容。审计结果涉及国家秘密、工作秘密、商业秘密、个人隐私和个人信息的，应当依据相关法律、法规的规定处理。

[第 22 条 · 全文 · 查看 Lean 形式化](北京市审计条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第二款公布程序。工作日从完成规定审核后计算。
inductive PublicationRoute where
  | workReport (reviewedByStandingCommittee : Bool)
  | otherResults (reviewCompleted : Bool) (workingDaysAfterReview : Nat)

@[reducible]
def publicationProcedure (route : PublicationRoute) : Prop :=
  match route with
  | .workReport reviewed => reviewed = true
  | .otherResults reviewed days => reviewed = true ∧ days ≤ 7

theorem eighthWorkingDayFailsOtherResultsDeadline (days : Nat) (h : 8 ≤ days) :
    ¬ publicationProcedure (.otherResults true days) := by
  intro published
  have deadline : days ≤ 7 := published.2
  omega

example : publicationProcedure (.otherResults true 7) := by decide
example : ¬ publicationProcedure (.otherResults true 8) := by decide
example : ¬ publicationProcedure (.otherResults false 1) := by decide
example : publicationProcedure (.workReport true) := by decide
example : ¬ publicationProcedure (.workReport false) := by decide
```

</details>

> 第二十三条　审计机关应当建立信息系统，记录被审计单位违法违规行为，以及处理处罚等情况。
>
> 被审计单位为企业的，其违法违规行为信息应当按照有关规定同时纳入本市企业信用信息系统。

[第 23 条 · 全文 · 查看 Lean 形式化](北京市审计条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已经发现违法违规行为。信用系统纳入按有关规定判断。
@[reducible]
def misconductRecording (enterprise auditRecord cityCreditRecord : Bool) : Prop :=
  auditRecord = true ∧ (enterprise = true → cityCreditRecord = true)

theorem enterpriseMisconductNeedsBothRecords {auditRecord cityCreditRecord : Bool}
    (h : misconductRecording true auditRecord cityCreditRecord) :
    auditRecord = true ∧ cityCreditRecord = true := ⟨h.1, h.2 rfl⟩

example : misconductRecording true true true := by decide
example : ¬ misconductRecording true true false := by decide
example : misconductRecording false true false := by decide
```

</details>

> 第三十一条　审计机关在审计过程中，有权就审计事项的相关问题向有关单位和个人进行调查，获取审计证据。
>
> 有关单位和个人应当如实向审计机关反映情况，对所提供资料的真实性和完整性负责。
>
> 有关单位和个人向审计机关提供重要情况和相关信息，对审计机关获取审计证据作出重大贡献的，由审计机关给予奖励。

[第 31 条 · 全文 · 查看 Lean 形式化](北京市审计条例.lean#L82)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于有关单位和个人向审计机关提供重要情况和相关信息。
@[reducible]
def rewardDue (providedImportantInformation majorEvidenceContribution : Bool) : Prop :=
  providedImportantInformation = true ∧ majorEvidenceContribution = true

theorem rewardNeedsMajorContribution {information contribution : Bool}
    (h : rewardDue information contribution) : contribution = true := h.2

example : rewardDue true true := by decide
example : ¬ rewardDue true false := by decide
example : ¬ rewardDue false true := by decide
```

</details>

### [北京市小规模食品生产经营管理规定](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943)

国家库镜像公布日 2018-12-27，施行日 2019-07-01。

> 第二十二条　小作坊违反本规定第九条第二款规定、小餐饮店违反本规定第十条规定，未取得许可从事食品生产经营活动的，由市场监督管理部门没收违法所得和违法生产经营的食品以及违法生产经营的工具、设备、原料等物品，并处5000元以上5万元以下罚款；情节严重的，并处5万元以上10万元以下罚款。
> 小食杂店违反本规定第十一条规定，未取得备案从事食品经营活动的，由市场监督管理部门责令停止违法经营活动、限期改正；逾期拒不改正的，没收违法所得和违法经营的食品，并处2000元以上5000元以下罚款；情节严重的，并处5000元以上5万元以下罚款。
> 食品摊贩违反本规定第十二条第二款规定，未取得备案从事食品经营活动的，由城管执法部门依照相关法律、法规予以处罚。

[第 22 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下罚款」、2 号「5万元以上10万元以下罚款」、3 号「2000元以上5000元以下罚款」、4 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 4 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount22 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount22 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) ∧
    (amount22 4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 499999, amount22 1 500000, amount22 1 5000000, amount22 1 5000001) =
    (false, true, true, false) := by decide
example : (amount22 2 4999999, amount22 2 5000000, amount22 2 10000000, amount22 2 10000001) =
    (false, true, true, false) := by decide
example : (amount22 3 199999, amount22 3 200000, amount22 3 500000, amount22 3 500001) =
    (false, true, true, false) := by decide
example : (amount22 4 499999, amount22 4 500000, amount22 4 5000000, amount22 4 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十三条　小规模食品生产经营者以欺骗、贿赂等不正当手段取得许可或者备案的，由市场监督管理部门或者城管执法部门对小作坊、小餐饮店、小食杂店处5000元以上5万元以下罚款，对食品摊贩处2000元以上5000元以下罚款，并由原许可部门撤销许可；当事人在3年内不得再次申请许可。

[第 23 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount23 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset23 (fen : Nat) :
    (amount23 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount23 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount23, decide_eq_true_eq] <;> omega

example : (amount23 1 499999, amount23 1 500000, amount23 1 5000000, amount23 1 5000001) =
    (false, true, true, false) := by decide
example : (amount23 2 199999, amount23 2 200000, amount23 2 500000, amount23 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十四条　小作坊、小食杂店违反本规定第八条第二款规定，超出许可或备案载明的生产经营范围从事食品生产经营活动的，由市场监督管理部门对小作坊、小食杂店依照本规定第二十二条的规定处理。
> 小餐饮店违反本规定第八条第二款规定，超出许可载明的经营范围从事食品经营活动的，由市场监督管理部门责令停止违法经营活动、限期改正；逾期拒不改正的，没收违法所得和违法经营的食品以及违法经营的工具、设备、原料等物品；并处2000元以上1万元以下罚款；情节严重的，并处1万元以上5万元以下罚款。
> 食品摊贩违反本规定第八条第二款规定，超出备案载明的经营区域、经营时段从事食品生产经营活动的，由城管执法部门依照相关法律、法规予以处罚。

[第 24 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上1万元以下罚款」、2 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount24 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 199999, amount24 1 200000, amount24 1 1000000, amount24 1 1000001) =
    (false, true, true, false) := by decide
example : (amount24 2 999999, amount24 2 1000000, amount24 2 5000000, amount24 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十五条　小规模食品生产经营者违反本规定第十三条第一项至第五项规定，尚不构成犯罪的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；违法生产经营的食品货值金额不足1万元的，并处10万元以上15万元以下罚款；货值金额1万元以上的，并处货值金额15倍以上30倍以下罚款；情节严重的，吊销许可证，并可以按照相关法律规定，由公安机关对其直接负责的主管人员和其他直接责任人员处以相关行政处罚。

[第 25 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「10万元以上15万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount25 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 150000 * 100)
  | _ => false

theorem offset25 (fen : Nat) :
    (amount25 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 5000000) := by
  all_goals simp only [amount25, decide_eq_true_eq] <;> omega

example : (amount25 1 9999999, amount25 1 10000000, amount25 1 15000000, amount25 1 15000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十六条　小规模食品生产经营者违反本规定第十三条第六项至第十一项，第十七条第七项、第八项，第十九条第五项，第二十条第二项规定，尚不构成犯罪的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收用于违法生产经营的工具、设备、原料等物品；对小作坊、小餐饮店、小食杂店并处5000元以上5万元以下罚款，对食品摊贩并处5000元以上1万元以下罚款；情节严重的，由原许可部门吊销许可证。

[第 26 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下罚款」、2 号「5000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount26 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset26 (fen : Nat) :
    (amount26 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount26 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount26, decide_eq_true_eq] <;> omega

example : (amount26 1 499999, amount26 1 500000, amount26 1 5000000, amount26 1 5000001) =
    (false, true, true, false) := by decide
example : (amount26 2 499999, amount26 2 500000, amount26 2 1000000, amount26 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十七条　小规模食品生产经营者违反本规定第十三条第十二项、第十三项，第十六条第二款规定的，由市场监督管理部门或者城管执法部门没收违法所得和违法生产经营的食品，并可以没收违法生产经营的工具、设备、原料等物品；对小作坊、小餐饮店、小食杂店并处2000元以上1万元以下罚款，对食品摊贩并处1000元以上5000元以下罚款；情节严重的，责令停产停业，直至由原许可部门吊销许可证。

[第 27 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L130)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上1万元以下罚款」、2 号「1000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount27 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset27 (fen : Nat) :
    (amount27 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount27 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount27, decide_eq_true_eq] <;> omega

example : (amount27 1 199999, amount27 1 200000, amount27 1 1000000, amount27 1 1000001) =
    (false, true, true, false) := by decide
example : (amount27 2 99999, amount27 2 100000, amount27 2 500000, amount27 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十八条　小规模食品生产经营者违反本规定第十三条第十四项至第十六项，第十五条，第十六条第一款、第十七条第一项至第六项，第十八条第一项至第六项，第十九条第一项至第四项规定的，由市场监督管理部门或者城管执法部门责令限期改正；逾期拒不改正的，对小作坊、小餐饮店、小食杂店处1000元以上5000元以下罚款，对食品摊贩处500元以上2000元以下罚款；情节严重的，责令停产停业，直至由原许可部门吊销许可证。

[第 28 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L152)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1000元以上5000元以下罚款」、2 号「500元以上2000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount28 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset28 (fen : Nat) :
    (amount28 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount28 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount28, decide_eq_true_eq] <;> omega

example : (amount28 1 99999, amount28 1 100000, amount28 1 500000, amount28 1 500001) =
    (false, true, true, false) := by decide
example : (amount28 2 49999, amount28 2 50000, amount28 2 200000, amount28 2 200001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十九条　小规模食品生产经营者违反本规定第十四条、第十八条第七项、第二十条第一项规定的，由市场监督管理部门或者城管执法部门责令限期改正；逾期拒不改正的，对小作坊、小餐饮店、小食杂店处500元以上1000元以下罚款，对食品摊贩处200元以上500元以下罚款。

[第 29 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市小规模食品生产经营管理规定.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「500元以上1000元以下罚款」、2 号「200元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount29 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset29 (fen : Nat) :
    (amount29 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) ∧
    (amount29 2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount29, decide_eq_true_eq] <;> omega

example : (amount29 1 49999, amount29 1 50000, amount29 1 100000, amount29 1 100001) =
    (false, true, true, false) := by decide
example : (amount29 2 19999, amount29 2 20000, amount29 2 50000, amount29 2 50001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市少数民族权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224)

1998年11月5日通过，2016年11月25日修正。

> 第十一条　少数民族人口达到总人口30％以上的乡级行政区域，可以设立民族乡；特殊情况的，可以略低于这个比例。民族乡的乡长由建立民族乡的少数民族公民担任。民族乡的建立以及合并、撤销，由区人民政府报请市人民政府审批。
>
> 少数民族人口达到总人口30％以上的村，可以向区人民政府申请认定为民族村。
>
> 民族村的主要领导成员中，应当有建立民族村的少数民族公民。

[第 11 条 · 首句及次句（设立比例） · 查看 Lean 形式化](北京市少数民族权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断设立民族乡的人口比例条件。特殊情况以及是否属于“略低”
-- 由调用方按个案分别确认。区政府报市政府审批及乡长任职另属本条要求。
@[reducible]
def meetsPopulationCondition
    (total minority : Nat) (specialCase slightlyBelow : Bool) : Prop :=
  0 < total ∧ minority ≤ total ∧
    (30 * total ≤ 100 * minority ∨
      (100 * minority < 30 * total ∧ specialCase = true ∧ slightlyBelow = true))

theorem ordinaryCaseRequiresThirtyPercent {total minority : Nat} {slightlyBelow : Bool}
    (h : meetsPopulationCondition total minority false slightlyBelow) :
    30 * total ≤ 100 * minority := by
  simpa [meetsPopulationCondition] using h.2.2

example : meetsPopulationCondition 100 30 false false := by decide
example : meetsPopulationCondition 100 29 true true := by decide
example : ¬ meetsPopulationCondition 100 29 false true := by decide
example : ¬ meetsPopulationCondition 100 29 true false := by decide
example : ¬ meetsPopulationCondition 0 0 false false := by decide
```

</details>

### [北京市就业援助规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c)

2011年12月23日通过，2012年5月1日起施行。

> 第二条　本规定适用于对本市就业困难人员的就业援助。
>
> 本规定所称就业困难人员，是指在法定劳动年龄内，有劳动能力和就业愿望，处于无业状态并难以实现就业的本市城乡劳动者，具体范围包括：
>
> （一）属于零就业家庭成员的；
>
> （二）享受城乡居民最低生活保障待遇的；
>
> （三）女满四十周岁以上、男满五十周岁以上的；
>
> （四）经残疾评定机构评定为残疾的；
>
> （五）连续失业一年以上的；
>
> （六）市人民政府规定的其他情形。
>
> 本市绿化隔离、矿山关闭、资源枯竭或者受保护性限制等地区的农村劳动力，进行转移就业登记后，纳入本市就业困难人员范围。

[第 2 条 · 第二款第三项 · 查看 Lean 形式化](北京市就业援助规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive AgeCategory where
  | female
  | male

-- 调用方核实第二款共同条件，包括处于法定劳动年龄。本定义只检查第三项。
@[reducible]
def meetsAgeRoute (commonConditions : Bool) (category : AgeCategory) (age : Nat) : Prop :=
  commonConditions = true ∧
    match category with
    | .female => 40 ≤ age
    | .male => 50 ≤ age

theorem ageThresholdsAreInclusive :
    meetsAgeRoute true .female 40 ∧ meetsAgeRoute true .male 50 := by
  constructor <;> decide

example : meetsAgeRoute true .male 55 := by decide
example : ¬ meetsAgeRoute true .female 39 := by decide
example : ¬ meetsAgeRoute true .male 49 := by decide
example : ¬ meetsAgeRoute false .female 40 := by decide
```

</details>

> 第三条　本规定第二条第二款、第三款所列范围内的人员可以按照本市有关规定，到住所地街道、乡镇公共就业服务机构进行失业登记或者转移就业登记，申请就业困难人员认定。
>
> 街道、乡镇公共就业服务机构应当自受理就业困难人员认定申请之日起5个工作日内完成审查认定，对符合法定条件属于就业困难人员的，应当依法给予就业援助。
>
> 申请人对认定结果有异议的，可以自收到认定结果之日起15个工作日内向作出认定结果的公共就业服务机构所在区、县人力资源和社会保障行政部门申请复核。
>
> 就业困难人员认定、复核的具体程序由市人力资源和社会保障行政部门制定并向社会公布。

[第 3 条 · 第二款审查期限、第三款复核条件与期限 · 查看 Lean 形式化](北京市就业援助规定.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅检查期限及异议条件。工作日分别由受理日和收到认定结果之日起算。
@[reducible]
def recognitionTimely (workingDaysSinceAcceptance : Nat) : Prop :=
  workingDaysSinceAcceptance ≤ 5

@[reducible]
def reviewTimely (disputesResult : Bool) (workingDaysSinceReceipt : Nat) : Prop :=
  disputesResult = true ∧ workingDaysSinceReceipt ≤ 15

theorem deadlinesIncludeLastWorkingDay :
    recognitionTimely 5 ∧ reviewTimely true 15 := by decide

example : recognitionTimely 4 := by decide
example : ¬ recognitionTimely 6 := by decide
example : ¬ reviewTimely true 16 := by decide
example : ¬ reviewTimely false 15 := by decide
```

</details>

> 第七条　市和区、县人民政府在调整产业结构时，应当统筹协调产业政策与就业政策；安排政府投资和确定重大建设项目时，应当进行就业需求预测，增加就业岗位。
>
> 政府投资和以政府投资为主的建设项目的建设、施工或者运营管理单位应当优先招用符合岗位要求的就业困难人员。

[第 7 条 · 第二款 · 查看 Lean 形式化](北京市就业援助规定.lean#L79)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive ConstructionFunding where
  | government
  | mainlyGovernment
  | other

-- 限于建设项目的建设、施工或者运营管理单位。
@[reducible]
def priorityHiringRequired (funding : ConstructionFunding)
    (employmentDifficulty meetsJobRequirements : Bool) : Prop :=
  employmentDifficulty = true ∧ meetsJobRequirements = true ∧
    match funding with
    | .government | .mainlyGovernment => True
    | .other => False

theorem priorityForEitherPublicFundingCategory :
    priorityHiringRequired .government true true ∧
      priorityHiringRequired .mainlyGovernment true true := by
  constructor <;> decide

example : priorityHiringRequired .government true true := by decide
example : ¬ priorityHiringRequired .other true true := by decide
example : ¬ priorityHiringRequired .government true false := by decide
```

</details>

> 第二十条　有关人员违反本规定，以欺诈、伪造证明材料或者其他手段骗取就业援助相关补贴的，由人力资源和社会保障行政部门责令退回骗取的相关补贴，并处骗取金额2倍以上5倍以下罚款，同时将违法行为信息记入有关个人信用信息系统。

[第 20 条 · 罚款幅度 · 查看 Lean 形式化](北京市就业援助规定.lean#L108)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 适用于本条规定的个人骗补事实。金额采用同一最小货币单位。
@[reducible]
def fineWithinRange (fraudulentSubsidy fine : Nat) : Prop :=
  2 * fraudulentSubsidy ≤ fine ∧ fine ≤ 5 * fraudulentSubsidy

theorem fineIncludesBothMultiples (subsidy : Nat) :
    fineWithinRange subsidy (2 * subsidy) ∧ fineWithinRange subsidy (5 * subsidy) := by
  unfold fineWithinRange
  omega

example : fineWithinRange 100 350 := by decide
example : ¬ fineWithinRange 100 199 := by decide
example : ¬ fineWithinRange 100 501 := by decide
```

</details>

### [北京市市容环境卫生条例](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352)

国家库镜像公布日 2021-09-24，施行日 2021-09-24。

> 第二十四条　市容环境卫生责任区的具体范围和责任要求，由区城市管理部门书面告知责任人。
> 市容环境卫生责任人应当按照规定的要求履行维护市容环境卫生责任。违反规定的，责令改正，并处二百元以上一千元以下罚款。

[第 24 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount24 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset24 (fen : Nat) :
    (amount24 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 80000) := by
  all_goals simp only [amount24, decide_eq_true_eq] <;> omega

example : (amount24 1 19999, amount24 1 20000, amount24 1 100000, amount24 1 100001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十六条　建筑物、构筑物的容貌应当符合以下规定：
> （一）建筑物、构筑物的体量、造型、色调和风格应当与周围景观相协调。
> （二）不得擅自改变建筑物原设计风格、色调。
> （三）不得擅自在临街的建筑物上插挂彩旗、加装灯饰以及其他装饰物。
> （四）建筑物、构筑物外立面应当保持整洁和完好，并按照本市有关规定定期粉刷、修饰。
> （五）建筑物顶部、外走廊等应当保持整洁、无堆物堆料；主要街道两侧和重点地区的建筑物的顶部、阳台外和窗外不得设置不符合容貌景观标准的设施，不得吊挂、晾晒和摆放物品，平台、阳台内堆放的物品不得超出护栏的高度，并保持整洁。主要街道和重点地区的范围由市人民政府确定并公布。
> （六）新建、改建建筑物，应当按照设计标准统一设置阳台和窗户的护栏、空调设备托架、公用电视接收系统等设施；现有建筑物设置的护栏、空调设备托架、公用电视接收系统等设施没有达到要求的，应当逐步改装或者拆除。
> 违反前款第（三）项、第（五）项规定的，责令限期改正；逾期不改正的，强制拆除或者清除，并可处五十元以上五百元以下罚款。违反前款第（四）项规定的，由区人民政府责令限期改正；逾期不改正的，委托专业企业按照规定代为粉刷、修饰，所需费用由责任人承担；对不支付费用的，可以依法申请人民法院执行。

[第 26 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五十元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount26 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset26 (fen : Nat) :
    (amount26 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  all_goals simp only [amount26, decide_eq_true_eq] <;> omega

example : (amount26 1 4999, amount26 1 5000, amount26 1 50000, amount26 1 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十七条　对未经批准建设的影响市容的建筑物、构筑物或者其他设施，由城市管理综合执法部门责令限期拆除；逾期未拆除的，经市或者区人民政府批准后，予以强制拆除，并可对建筑物按照建筑面积处每平方米三百元以上三千元以下罚款，可对构筑物、其他设施处工程造价一倍的罚款。
> 对未经批准正在建设的影响市容的建筑物、构筑物或者其他设施，城市管理综合执法部门可以查封、暂扣其施工工具和设备，并依照前款规定予以处理。
> 未经批准建设的影响市容的建筑物、构筑物或者其他设施，无法确定其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及建筑物、构筑物或者其他设施的所在地发布公告，督促所有权人或者管理人改正违法行为。公告期间不得少于十五日。公告期间届满，未改正违法行为的，由城市管理综合执法部门报经市或者区人民政府批准后予以强制拆除。
> 对未经批准建设的影响市容的建筑物、构筑物或者其他设施，供水、供电、供气、供热等企业不得提供服务；从事经营活动的，有关主管部门不得办理相关证照。对参与建设的工程设计单位和施工单位，由规划自然资源、住房和城乡建设主管部门依照有关规定予以处理。

[第 27 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L55)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount27 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset27 (fen : Nat) :
    (amount27 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount27, decide_eq_true_eq] <;> omega

example : (amount27 1 29999, amount27 1 30000, amount27 1 300000, amount27 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十一条　在道路上设置的井盖、雨箅，应当保持完好。出现损坏、丢失、移位的，所有权人或者维护管理单位应当立即采取设置警示标志、护栏等临时防护措施并及时维修、更换。
> 违反前款规定的，责令改正，并可处二百元以上二千元以下罚款。公路范围内违法行为的行政处罚由交通行政管理部门依法负责实施。

[第 31 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二百元以上二千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount31 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset31 (fen : Nat) :
    (amount31 1 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000) := by
  all_goals simp only [amount31, decide_eq_true_eq] <;> omega

example : (amount31 1 19999, amount31 1 20000, amount31 1 200000, amount31 1 200001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十四条　在道路及其他公共场所设置的交通、电信、邮政、电力、环境卫生等各类设施，应当保持完好和整洁美观。出现破旧、污损或者丢失的，所有权人或者维护单位应当及时维修、更换、清洗或者补设。违反规定的，责令限期改正，并可处五百元以上五千元以下罚款。

[第 34 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L93)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount34 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset34 (fen : Nat) :
    (amount34 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount34, decide_eq_true_eq] <;> omega

example : (amount34 1 49999, amount34 1 50000, amount34 1 500000, amount34 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十五条　任何单位和个人不得擅自占用城市道路、人行过街桥、人行地下过街通道及其他公共场所堆物堆料、摆摊设点，影响市容环境卫生。
> 经批准临时占用城市道路、广场等公共场所举办文化、商业等活动的，应当保持公共场所整洁，举办单位应当按照要求设置环境卫生设施，及时清除产生的垃圾等废弃物；举办活动结束，应当及时清除设置的设施。
> 临街的商业、饮食业等行业的经营者不得超出门、窗进行店外经营。
> 机动车、非机动车辆应当按照规定停放。
> 违反第一款规定的，责令改正，没收违法所得和非法财物，并可处五百元以上五千元以下的罚款；对在城市道路及其他公共场所堆放的影响市容的物品无法确认其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及物品所在地发布公告，督促物品所有人或者管理人履行责任。公告期间不得少于七日。公告期间届满无人认领的，城市管理综合执法部门可以对违法堆放的物品予以清除。违反第二款规定的，责令改正，并可处一千元以上一万元以下罚款。违反第三款规定的，责令改正，并可处三百元以上三千元以下罚款。

[第 35 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L110)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下的罚款」、2 号「一千元以上一万元以下罚款」、3 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount35 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount35 3 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 49999, amount35 1 50000, amount35 1 500000, amount35 1 500001) =
    (false, true, true, false) := by decide
example : (amount35 2 99999, amount35 2 100000, amount35 2 1000000, amount35 2 1000001) =
    (false, true, true, false) := by decide
example : (amount35 3 29999, amount35 3 30000, amount35 3 300000, amount35 3 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十六条　禁止在城市道路及其他公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物或者吊挂物品。
> 违反前款规定的，责令改正，并可处二十元以上五十元以下罚款。公路范围内违法行为的行政处罚由交通行政管理部门依法负责实施。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十元以上五十元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 1999, amount36 1 2000, amount36 1 5000, amount36 1 5001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十八条　本市对户外广告设施实行统一规划。户外广告应当按照设置专业规划的规定进行设置，并应当符合户外广告设施安全技术标准。
> 违反规定的，由城市管理综合执法部门责令限期拆除，逾期未拆除的，强制拆除，并可处一万元以上十万元以下罚款。无法确定其所有人和管理人的，城市管理综合执法部门应当在公共媒体以及户外广告的所在地发布公告，督促所有权人或者管理人改正违法行为。公告期间不得少于十五日。公告期间届满，未改正违法行为的，由城市管理综合执法部门予以强制拆除。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 999999, amount38 1 1000000, amount38 1 10000000, amount38 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　机关、团体、部队、院校、企事业单位和其他组织及个体工商户的名称、字号、标志等牌匾标识，应当按照本市牌匾标识设置规范规定的位置、体量、数量等要求进行设置，与周围景观相协调。违反规定的，由城市管理综合执法部门责令限期改正，逾期不改正的，予以强制拆除，并可处五百元以上五千元以下罚款。
> 牌匾标识的设置应当牢固安全、整洁美观，照明和显亮设施功能完好，不断亮、不残损。牌匾标识画面污损、字体残缺、灯光显示不完整等影响市容的，应当及时维修或者更换。违反规定的，责令停止使用，限期修复，并可处五百元以上五千元以下罚款。

[第 39 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L176)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」、2 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount39 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 49999, amount39 1 50000, amount39 1 500000, amount39 1 500001) =
    (false, true, true, false) := by decide
example : (amount39 2 49999, amount39 2 50000, amount39 2 500000, amount39 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十一条　任何人不得擅自在公共场所散发、悬挂、张贴宣传品、广告，不得在建筑物、构筑物等处刻画、涂写、喷涂标语及宣传品、广告。违反规定的，责令清除，没收非法财物和违法所得，并处一百元以上一千元以下罚款；情节严重的，处一千元以上一万元以下罚款。
> 擅自利用或者组织张贴、涂写、刻画、喷涂、散发标语、宣传品和广告进行宣传的，没收非法财物和违法所得，并处一万元以上十万元以下罚款；情节严重的，处十万元以上五十万元以下罚款。

[第 41 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L199)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一百元以上一千元以下罚款」、2 号「一千元以上一万元以下罚款」、3 号「一万元以上十万元以下罚款」、4 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) ∧
    (amount41 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount41 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount41 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 9999, amount41 1 10000, amount41 1 100000, amount41 1 100001) =
    (false, true, true, false) := by decide
example : (amount41 2 99999, amount41 2 100000, amount41 2 1000000, amount41 2 1000001) =
    (false, true, true, false) := by decide
example : (amount41 3 999999, amount41 3 1000000, amount41 3 10000000, amount41 3 10000001) =
    (false, true, true, false) := by decide
example : (amount41 4 9999999, amount41 4 10000000, amount41 4 50000000, amount41 4 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十三条　本市夜景照明规划区域内的建筑物、构筑物、道路、广场、绿地等，应当按照规划要求建设夜景照明设施。
> 夜景照明建设方案，应当按照规定经区城市管理部门审核同意后，方可实施。
> 本市对夜景照明设施实行供用电优惠政策，鼓励夜景照明设施的建设和开启。
> 违反第一款、第二款规定，未按照规划要求建设夜景照明设施、夜景照明建设方案未经行政许可或者夜景照明设施未按照许可要求进行设置的，责令限期改正，逾期不改正的，处五百元以上五千元以下罚款。

[第 43 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L230)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 49999, amount43 1 50000, amount43 1 500000, amount43 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十四条　夜景照明和路灯照明的设置单位或者管理单位应当加强照明设施的维护管理，做到整洁美观、使用安全，并达到规定的标准和要求。
> 夜景照明和路灯照明设施损坏、断亮的，应当及时维修或者更换。夜景照明和路灯照明的设置单位或者管理单位应当按照规定开闭夜景照明和路灯照明设施。违反规定的，责令限期改正；逾期不改正的，可处五百元以上一千元以下罚款。

[第 44 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L250)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 49999, amount44 1 50000, amount44 1 100000, amount44 1 100001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十五条　道路及其他公共场所的专业清扫保洁责任单位应当按照作业规范和环境卫生标准要求，定时清扫，及时保洁。违反规定的，责令改正，并可处一百元以上一千元以下罚款。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L268)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 9999, amount45 1 10000, amount45 1 100000, amount45 1 100001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　城镇地区内新建、改建、扩建建设工程应当按照规定设置围挡、临时厕所和垃圾收集设施。建设工程施工或者拆除作业期间，应当采取措施防止尘土飞扬、污水流溢；产生的建筑垃圾应当日产日清；对需要回填的土方，应当进行苫盖。建设工程竣工后，施工单位或者建设单位应当及时清除弃物弃料和围挡、临时厕所、垃圾收集设施及其他临时建筑设施。违反规定的，责令限期改正，并处二千元以上二万元以下罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L285)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 199999, amount46 1 200000, amount46 1 2000000, amount46 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十七条　维修、清疏排水管道、沟渠，维修、更换路灯、电线杆及其他公共设施所产生的废弃物，作业单位应当按照规定及时清除，不得乱堆乱放。违反规定的，责令限期清理，并可处五百元以上五千元以下罚款。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L302)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 49999, amount47 1 50000, amount47 1 500000, amount47 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十八条　城市绿地管理养护单位应当保持绿地整洁。在道路两侧栽培、修剪树木或者花卉等作业所产生的枝叶、泥土，作业单位应当及时清除，不得乱堆乱放。违反规定的，责令限期改正，并可处五百元以上五千元以下罚款。

[第 48 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L319)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 49999, amount48 1 50000, amount48 1 500000, amount48 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十条　不得占用道路、绿地等公共场所从事车辆清洗、维修等业务。
> 进行车辆清洗、维修的，应当保持场所整洁，采取措施防止污水流溢、废弃物向外散落。
> 违反第一款、第二款规定的，责令改正，并处五十元以上三百元以下罚款；情节严重的，处三百元以上三千元以下罚款。

[第 50 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L336)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五十元以上三百元以下罚款」、2 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 300 * 100)
  | 2 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 25000) ∧
    (amount50 2 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 4999, amount50 1 5000, amount50 1 30000, amount50 1 30001) =
    (false, true, true, false) := by decide
example : (amount50 2 29999, amount50 2 30000, amount50 2 300000, amount50 2 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十一条　收购废旧物品的经营者应当保持收购场所整洁，不得乱堆乱放、焚烧废旧物品。废旧物品存储场所的经营者应当对收购废旧物品采取围挡、遮盖等措施，不得污染周围环境。违反规定的，责令限期改正，并处三百元以上三千元以下罚款。

[第 51 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L360)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 29999, amount51 1 30000, amount51 1 300000, amount51 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十三条　禁止在城镇地区饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜；因教学、科研以及其他特殊需要饲养的，按照有关规定执行。违反规定的，责令限期改正，并可按照每只（头）处二十元以上五十元以下罚款。
> 禁止在居民住宅楼房的顶部、阳台外和窗外搭建鸽舍。饲养鸽子应当采取有效措施防止影响市容环境卫生。影响市容环境卫生的，责令限期改正，并处五十元以上五百元以下罚款；严重影响市容环境卫生和周围居民正常生活的，可以责令拆除鸽舍。

[第 53 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L377)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十元以上五十元以下罚款」、2 号「五十元以上五百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) ∧
    (amount53 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 1999, amount53 1 2000, amount53 1 5000, amount53 1 5001) =
    (false, true, true, false) := by decide
example : (amount53 2 4999, amount53 2 5000, amount53 2 50000, amount53 2 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　设置建筑垃圾、渣土消纳场所的，应当向城市管理部门提出申请，经许可后，方可设置。违反规定的，责令改正，并处五千元以上一万元以下罚款。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L400)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 499999, amount55 1 500000, amount55 1 1000000, amount55 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十七条　新建、改建、扩建公共厕所，应当符合本市环境卫生设施建设定额指标的规定和公共厕所建设标准。现有公共厕所不符合公共厕所建设标准的，由所在地区人民政府负责制定改造方案，逐步达到规定标准。
> 公共厕所的维护管理责任人，应当按照国家和本市的有关标准对公共厕所进行维护和管理，确保公共厕所正常使用。违反规定，不能保证公共厕所正常使用的，责令限期改正，并可处五百元以上三千元以下罚款。
> 本市鼓励商场、饭店、旅馆、体育场（馆）、停车场等公共建筑和公共场所的附属式公共厕所对外开放。

[第 57 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L417)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上三千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 49999, amount57 1 50000, amount57 1 300000, amount57 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十八条　对厕所的粪便应当排入污水处理系统或者贮（化）粪池。
> 城镇地区内负有清掏粪便责任的单位应当及时清掏，对清掏的粪便密闭运输，并倾倒在指定的消纳场所。
> 违反第一款、第二款规定的，责令改正，并处一千元以上二千元以下罚款；其中违反第二款规定，随意倾倒粪便的，处五千元以上五万元以下罚款。

[第 58 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L436)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上二千元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 100000) ∧
    (amount58 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 99999, amount58 1 100000, amount58 1 200000, amount58 1 200001) =
    (false, true, true, false) := by decide
example : (amount58 2 499999, amount58 2 500000, amount58 2 5000000, amount58 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十条　建设环境卫生设施应当严格按照规划批准的内容进行，保证工程质量。规划自然资源主管部门审批时，应当征求城市管理部门的意见。
> 新建、改建、扩建建设工程竣工后，其配套环境卫生设施应当由城市管理部门验收；验收合格后，方可投入使用。
> 违反第二款规定，环境卫生设施未经验收或者验收不合格擅自投入使用的，责令限期改正，并处五千元以上三万元以下罚款。

[第 60 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L460)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 499999, amount60 1 500000, amount60 1 3000000, amount60 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十一条　禁止任何单位和个人占用、损毁环境卫生设施。
> 任何单位和个人不得擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途。因市政工程、房屋拆迁等确需拆除、迁移或者停用环境卫生设施的，应当提前报告城市管理部门，并按照规定重建或者补建。
> 违反第一款规定的，责令恢复原状或者赔偿损失，并处五百元以上三千元以下罚款；违反第二款规定的，责令改正，并可处五千元以上五万元以下罚款。

[第 61 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市市容环境卫生条例.lean#L479)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上三千元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 250000) ∧
    (amount61 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 49999, amount61 1 50000, amount61 1 300000, amount61 1 300001) =
    (false, true, true, false) := by decide
example : (amount61 2 499999, amount61 2 500000, amount61 2 5000000, amount61 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市建筑绿色发展条例](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758)

国家库镜像公布日 2023-11-24，施行日 2024-03-01。

> 第五十三条　违反本条例第十五条第三款规定，建设、设计或者施工单位使用禁止使用目录中的建筑技术、工艺、材料和设备的，由住房城乡建设、规划和自然资源部门依照职责责令改正，对建设单位处二十万元以上五十万元以下罚款，对设计单位处十万元以上三十万元以下罚款，对施工单位处十万元以上二十万元以下罚款；情节严重的，由颁发资质证书的部门责令停业整顿，降低资质等级或者吊销资质证书。

[第 53 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市建筑绿色发展条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十万元以上五十万元以下罚款」、2 号「十万元以上三十万元以下罚款」、3 号「十万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | 3 => decide (100000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 30000000) ∧
    (amount53 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000) ∧
    (amount53 3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 10000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 19999999, amount53 1 20000000, amount53 1 50000000, amount53 1 50000001) =
    (false, true, true, false) := by decide
example : (amount53 2 9999999, amount53 2 10000000, amount53 2 30000000, amount53 2 30000001) =
    (false, true, true, false) := by decide
example : (amount53 3 9999999, amount53 3 10000000, amount53 3 20000000, amount53 3 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十四条　违反本条例第十六条第一款规定，建设、设计、施工或者监理单位未按照规定编制绿色专篇的，由住房城乡建设、规划和自然资源部门依照职责责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。

[第 54 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市建筑绿色发展条例.lean#L39)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 4999999, amount54 1 5000000, amount54 1 10000000, amount54 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十六条　违反本条例第二十条规定，建设单位未在房屋建筑质量保证书和使用说明书，或者房地产开发企业未在销售现场、房屋销售合同和验房指南中明示相关内容的，由住房城乡建设部门责令限期改正；逾期不改正的，处三万元以上五万元以下罚款。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市建筑绿色发展条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 2999999, amount56 1 3000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十七条　违反本条例第二十四条第一款规定，建筑所有权人或者受托管理人擅自拆改或者损坏与建筑绿色性能相关设备设施的，由住房城乡建设部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。

[第 57 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市建筑绿色发展条例.lean#L73)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 99999, amount57 1 100000, amount57 1 1000000, amount57 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　违反本条例第二十七条第一款规定，连续两年用能超过标准约束值百分之八十的大型公共建筑，未按照规定实施节能绿色化改造的，由住房城乡建设部门责令限期改正；逾期不改正的，处三万元以上十万元以下罚款。

[第 59 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市建筑绿色发展条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 2999999, amount59 1 3000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市建设工程质量条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde)

2015年9月25日通过，2016年1月1日起施行。

> 第二十四条　建设单位进行工程发包，不得将一个单位工程发包给两个以上的施工单位。禁止建设单位对预拌混凝土直接发包。

[第 24 条 · 全文 · 查看 Lean 形式化](北京市建设工程质量条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
@[reducible]
def contractingMeetsArticle (contractors : Nat) (directReadyMixContract : Bool) : Prop :=
  contractors < 2 ∧ directReadyMixContract = false

theorem twoContractorsViolateUnitProjectLimit (directReadyMixContract : Bool) :
    ¬ contractingMeetsArticle 2 directReadyMixContract := by
  simp [contractingMeetsArticle]

example : contractingMeetsArticle 1 false := by decide
example : ¬ contractingMeetsArticle 1 true := by decide
```

</details>

> 第二十五条　建设单位、施工单位应当将工程建设合同、勘察合同、设计合同、监理合同、施工分包合同、重要材料设备采购合同，按照规定报有关行政主管部门备案；建设工程规模标准、结构形式、使用功能等发生重大变更，依法应当由有关行政主管部门批准的，建设单位、施工单位应当将相关合同重新报备。

[第 25 条 · 全文 · 查看 Lean 形式化](北京市建设工程质量条例.lean#L26)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本条列明的合同，由调用方判断重大变更及法定批准要求。
@[reducible]
def filingObligationsMet
    (filed majorChange approvalRequired refiled : Bool) : Prop :=
  filed = true ∧ (majorChange = true → approvalRequired = true → refiled = true)

theorem approvedTypeMajorChangeRequiresRefiling {refiled : Bool}
    (h : filingObligationsMet true true true refiled) : refiled = true :=
  h.2 rfl rfl

example : filingObligationsMet true true true true := by decide
example : ¬ filingObligationsMet true true true false := by decide
example : filingObligationsMet true true false false := by decide
example : ¬ filingObligationsMet false false false false := by decide
```

</details>

> 第六十二条　本市推行建设工程质量保险制度。
>
> 从事住宅工程房地产开发的建设单位在工程开工前，按照本市有关规定投保建设工程质量潜在缺陷责任保险，保险费用计入建设费用。保险范围包括地基基础、主体结构以及防水工程，地基基础和主体结构的保险期间至少为10年，防水工程的保险期间至少为5年。
>
> 鼓励建设工程有关单位和从业人员投保职业责任保险。

[第 62 条 · 第二款保险期限 · 查看 Lean 形式化](北京市建设工程质量条例.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于住宅工程房地产开发建设单位的工程质量潜在缺陷责任保险期限。
@[reducible]
def insuranceTermsMeetMinimum (foundationYears structureYears waterproofingYears : Nat) : Prop :=
  10 ≤ foundationYears ∧ 10 ≤ structureYears ∧ 5 ≤ waterproofingYears

theorem minimumInsuranceTermsSuffice : insuranceTermsMeetMinimum 10 10 5 := by decide

example : insuranceTermsMeetMinimum 12 11 6 := by decide
example : ¬ insuranceTermsMeetMinimum 10 9 5 := by decide
example : ¬ insuranceTermsMeetMinimum 10 10 4 := by decide
```

</details>

### [北京市征兵工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b)

国家库镜像，施行日 2003-07-01。

> 第四十一条　机关、团体、企业事业单位及其他组织违反本条例有下列行为之一的，由区、县人民政府责令改正，并可以处年优待金标准5倍以上10倍以下罚款；对单位直接负责的主管人员和其他直接责任人员，处2000元以上5000元以下罚款：
> （一）拒绝完成征兵任务的；
> （二）不按规定组织适龄公民进行兵役登记的；
> （三）阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
> （四）隐瞒适龄公民人数、弄虚作假或者采用其他手段庇护应征公民逃避服兵役的；
> （五）录用或者录取本条例第三十九条第二款规定的应征公民就业、就学的；
> （六）拒绝接收、安置退出现役军人的。

[第 41 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市征兵工作条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 199999, amount41 1 200000, amount41 1 500000, amount41 1 500001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市志愿服务促进条例](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88)

2007年9月14日通过，2020年12月25日修订，2021年3月1日起施行。

> 第十八条　开展志愿服务活动，志愿者、志愿服务组织、志愿服务对象之间应当通过当面协商、电子数据交换等方式达成协议，约定志愿服务的内容、方式、时间、地点、工作条件和安全保障措施等，明确当事人的权利和义务。有下列情形之一的，应当签订书面协议：
>
> （一）志愿服务活动对人身安全、身心健康有较高风险的；
>
> （二）志愿服务期限在一个月以上的；
>
> （三）为大型社会活动提供志愿服务的；
>
> （四）组织志愿者在本市行政区域外开展志愿服务活动的；
>
> （五）境外人员在本市行政区域内参加志愿服务组织开展的志愿服务活动的；
>
> （六）任何一方要求签订书面协议的；
>
> （七）法律、法规规定的其他情形。

[第 18 条 · 全条，书面协议触发条件 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 日期使用可按先后顺序比较的自然数编号。满一个月的日期由实际起算日和适用的期间计算规则提供。 -/
structure AgreementFacts where
  higherRisk : Bool
  serviceEndDay : Nat
  oneMonthDay : Nat
  largeSocialEvent : Bool
  organizedOutsideBeijing : Bool
  overseasParticipantInLocalOrganizedService : Bool
  partyRequestsWriting : Bool
  otherLegalGround : Bool

def requiresWrittenAgreement (facts : AgreementFacts) : Prop :=
  facts.higherRisk = true ∨ facts.oneMonthDay ≤ facts.serviceEndDay ∨
  facts.largeSocialEvent = true ∨ facts.organizedOutsideBeijing = true ∨
  facts.overseasParticipantInLocalOrganizedService = true ∨
  facts.partyRequestsWriting = true ∨ facts.otherLegalGround = true

theorem writtenAgreementMonthThreshold (endDay monthDay : Nat) :
    requiresWrittenAgreement ⟨false, endDay, monthDay, false, false, false, false, false⟩ ↔
      monthDay ≤ endDay := by
  simp [requiresWrittenAgreement]

example : requiresWrittenAgreement ⟨false, 131, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : ¬ requiresWrittenAgreement ⟨false, 130, 131, false, false, false, false, false⟩ := by
  unfold requiresWrittenAgreement
  decide

example : requiresWrittenAgreement ⟨false, 130, 131, false, false, false, true, false⟩ := by
  unfold requiresWrittenAgreement
  decide
```

</details>

> 第十九条　志愿服务组织安排志愿者参与志愿服务活动，应当向志愿者普及志愿服务通用知识，明确志愿者岗位职责和服务规范；志愿服务活动需要专门知识、技能的，应当对志愿者开展相关培训。
>
> 志愿服务组织应当维护志愿者的合法权益，为志愿者参与志愿服务活动提供必要的安全、卫生等条件；根据志愿服务活动的需要，可以提供交通、食宿、通讯等保障；确需安排志愿者参与可能发生人身危险的志愿服务活动的，应当就可能发生的人身危险和相应的防范措施向志愿者作出必要的告知和说明，并事先为志愿者购买相应的人身意外伤害保险。

[第 19 条 · 全文，第二款危险活动义务 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L63)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入表示已依法认定的危险活动安排、必要告知说明和事先投保情况。 -/
def dangerSafeguardsMet (necessaryDangerousAssignment noticeAndExplanation
    priorAccidentInsurance : Bool) : Prop :=
  necessaryDangerousAssignment = true →
    noticeAndExplanation = true ∧ priorAccidentInsurance = true

theorem dangerousAssignmentNeedsNoticeAndInsurance (noticed insured : Bool) :
    dangerSafeguardsMet true noticed insured ↔ noticed = true ∧ insured = true := by
  simp [dangerSafeguardsMet]

example : dangerSafeguardsMet true true true := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true true false := by
  unfold dangerSafeguardsMet
  decide

example : ¬ dangerSafeguardsMet true false true := by
  unfold dangerSafeguardsMet
  decide

example : dangerSafeguardsMet false false false := by
  unfold dangerSafeguardsMet
  decide
```

</details>

> 第四十一条　本市为通过"志愿北京"信息平台注册并开展志愿服务活动的志愿者购买人身意外伤害保险。

[第 41 条 · 第一款（节选） · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L95)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def qualifiesForMunicipalInsurance (registeredOnPlatform hasVolunteered : Bool) : Bool :=
  registeredOnPlatform && hasVolunteered

theorem municipalInsuranceRequiresServiceAndRegistration (registered volunteered : Bool) :
    qualifiesForMunicipalInsurance registered volunteered = true ↔
      registered = true ∧ volunteered = true := by
  cases registered <;> cases volunteered <;> decide

example : qualifiesForMunicipalInsurance true true = true := by decide
example : qualifiesForMunicipalInsurance true false = false := by decide
example : qualifiesForMunicipalInsurance false true = false := by decide
```

</details>

> 第四十九条　志愿服务组织伪造志愿服务记录、出具虚假记录证明的，由民政部门予以警告，责令限期改正；逾期不改正的，责令限期停止活动，并可以向社会和有关单位通报。

[第 49 条 · 全条 · 查看 Lean 形式化](北京市志愿服务促进条例.lean#L111)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive RecordViolationStage where
  | noViolation
  | warningAndCorrectionOrder
  | stopActivityAndMayNotify
  deriving DecidableEq

/-- 结果表示当前触发的处置阶段。逾期未改正以前阶段已责令限期改正为前提。 -/
def recordViolationStage (forgedRecord issuedFalseProof overdueUncorrected : Bool) :
    RecordViolationStage :=
  if forgedRecord || issuedFalseProof then
    if overdueUncorrected then .stopActivityAndMayNotify else .warningAndCorrectionOrder
  else
    .noViolation

theorem overdueViolationEscalation (forged issuedFalse overdue : Bool)
    (violation : (forged || issuedFalse) = true) :
    recordViolationStage forged issuedFalse overdue = .stopActivityAndMayNotify ↔
      overdue = true := by
  cases overdue <;> simp [recordViolationStage, violation]

example : recordViolationStage true false true = .stopActivityAndMayNotify := by decide
example : recordViolationStage false true false = .warningAndCorrectionOrder := by decide
example : recordViolationStage false false true = .noViolation := by decide
```

</details>

### [北京市户外广告设施、牌匾标识和标语宣传品设置管理条例](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295)

国家库镜像公布日 2021-05-27，施行日 2021-09-01。

> 第三十六条　在公共场所设置标语宣传品，应当经城市管理部门许可。
> 跨区或者在下列区域设置标语宣传品的，应当向市城市管理部门申请许可：
> （一）天安门广场地区；
> （二）长安街及其延长线东起国贸桥东端西至新兴桥西端、各环路和高速公路；
> （三）城市副中心行政办公区；
> （四）市人民政府确定的其他区域。
> 在其他区域设置标语宣传品的，应当向设置地的区城市管理部门申请许可。
> 城市管理部门应当自受理申请之日起十五日内作出是否许可的决定。

[第 36 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理申请之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft36 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue36 (elapsed : Nat) :
    ((∃ r : Int, daysLeft36 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft36] <;> omega

example : (daysLeft36 1 false 14, daysLeft36 1 false 15, daysLeft36 1 false 16, daysLeft36 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十九条　违反本条例第十五条、第十六条第一款、第十七条、第十八条第三款、第二十四条、第二十五条规定，违法设置户外广告设施的，按照《北京市市容环境卫生条例》的规定处理。
> 违反本条例第十八条第二款规定，为违法设置的户外广告设施提供载体的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处一万元以上十万元以下罚款。
> 违反本条例第三十条、第三十一条、第三十五条第二款规定，违法设置固定式牌匾标识的，按照《北京市市容环境卫生条例》的规定处理。

[第 49 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 10000000, amount49 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十条　违反本条例第二十三条规定，电子显示装置不符合设置规范或者运行时间要求的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。电子显示装置不符合网络安全管理要求的，由公安机关责令其关闭、限期改正，并依法予以查处。

[第 50 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 99999, amount50 1 100000, amount50 1 1000000, amount50 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十四条　违反本条例第三十六条第一款、第三十七条、第三十八条、第三十九条规定，未经许可设置标语宣传品或者设置标语宣传品不符合相关要求的，由街道办事处或者乡镇人民政府责令立即改正；造成恶劣影响或者拒不改正的，处五百元以上五千元以下罚款。
> 前款规定的拒不改正，符合代履行情形的，按照《中华人民共和国行政强制法》的规定处理。

[第 54 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 49999, amount54 1 50000, amount54 1 500000, amount54 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　违反本条例第四十条第一款第（一）项、第（三）项、第（四）项、第（五）项以及第四十一条规定，相关所有人未履行安全管理或者日常维护责任的，由街道办事处或者乡镇人民政府责令其履行相关责任，恢复相关设施正常功能，处一千元以上一万元以下罚款。
> 违反本条例第四十条第一款第（二）项规定，未定期对大型或者距地十米以上的户外广告设施、固定式牌匾标识进行安全鉴定，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，按照违法设置户外广告设施、固定式牌匾标识的行为处理。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 99999, amount55 1 100000, amount55 1 1000000, amount55 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市房屋建筑使用安全条例](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19)

国家库镜像公布日 2025-11-28，施行日 2026-04-01。

> 第三十五条　区住房城乡建设或者房屋主管部门应当自收到房屋安全鉴定机构报送的危险房屋信息之日起三日内，向房屋建筑使用安全责任人制发危险房屋解危提示函，提示其按照房屋建筑安全鉴定报告的处理建议进行解危，并及时将危险房屋信息告知房屋建筑所在地乡镇人民政府、街道办事处，用于生产经营、公益事业等活动的，同时告知有关行业主管部门。
> 乡镇人民政府、街道办事处应当协助有关部门督促、协调房屋建筑使用安全责任人采取解危治理措施；有关行业主管部门应当督促、协调房屋建筑使用安全责任人采取解危治理措施。

[第 35 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L175)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到房屋安全鉴定机构报送的危险房屋信息之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft35 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue35 (elapsed : Nat) :
    ((∃ r : Int, daysLeft35 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft35] <;> omega

example : (daysLeft35 1 false 2, daysLeft35 1 false 3, daysLeft35 1 false 4, daysLeft35 1 true 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十五条　违反本条例第十七条第三款规定，未配备房屋建筑安全管理人员或者未将安全检查情况如实记录的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 3000000, amount45 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本条例第二十条第一款规定，超过设计荷载使用房屋建筑的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。
> 违反本条例第二十条第二款规定，涉及建筑主体或者承重结构变动的装修工程，没有设计方案擅自施工的，由区住房城乡建设或者房屋主管部门责令改正，处五十万元以上一百万元以下罚款；房屋建筑使用者在装修过程中擅自变动房屋建筑主体和承重结构的，由区住房城乡建设或者房屋主管部门责令改正，处五万元以上十万元以下罚款。
> 违反本条例第二十条第四款规定，房屋建筑使用安全责任人出租危险房屋的，由区住房城乡建设或者房屋主管部门责令限期改正，对个人可处二千元以上一万元以下罚款，对单位可处二万元以上十万元以下罚款；逾期不改正的，改正前停止出租，对个人处一万元以上五万元以下罚款，对单位处十万元以上五十万元以下罚款。
> 擅自变动建筑主体和承重结构导致房屋建筑危及公共安全，构成犯罪的，依法追究刑事责任。

[第 46 条 · 罚款金额区间（7 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「五十万元以上一百万元以下罚款」、3 号「五万元以上十万元以下罚款」、4 号「二千元以上一万元以下罚款」、5 号「二万元以上十万元以下罚款」、6 号「一万元以上五万元以下罚款」、7 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (500000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 5 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 6 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 7 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount46 2 fen = true ↔ 50000000 ≤ fen ∧ fen - 50000000 ≤ 50000000) ∧
    (amount46 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount46 4 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount46 5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount46 6 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount46 7 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 3000000, amount46 1 3000001) =
    (false, true, true, false) := by decide
example : (amount46 2 49999999, amount46 2 50000000, amount46 2 100000000, amount46 2 100000001) =
    (false, true, true, false) := by decide
example : (amount46 3 4999999, amount46 3 5000000, amount46 3 10000000, amount46 3 10000001) =
    (false, true, true, false) := by decide
example : (amount46 4 199999, amount46 4 200000, amount46 4 1000000, amount46 4 1000001) =
    (false, true, true, false) := by decide
example : (amount46 5 1999999, amount46 5 2000000, amount46 5 10000000, amount46 5 10000001) =
    (false, true, true, false) := by decide
example : (amount46 6 999999, amount46 6 1000000, amount46 6 5000000, amount46 6 5000001) =
    (false, true, true, false) := by decide
example : (amount46 7 9999999, amount46 7 10000000, amount46 7 50000000, amount46 7 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十七条　违反本条例第二十八条第二款、第二十九条规定，房屋建筑使用安全责任人未按照规定进行安全评估或者安全鉴定的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。

[第 47 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L75)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount47 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset47 (fen : Nat) :
    (amount47 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount47, decide_eq_true_eq] <;> omega

example : (amount47 1 4999999, amount47 1 5000000, amount47 1 10000000, amount47 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十八条　违反本条例第三十一条规定，从事房屋建筑安全评估、安全鉴定活动的单位未按照规定备案的，由住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。

[第 48 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L92)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 4999999, amount48 1 5000000, amount48 1 10000000, amount48 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十九条　违反本条例第三十二条第一款规定，房屋安全鉴定机构未按照法律法规以及国家和本市规定的技术要求开展房屋安全评估、安全鉴定活动的，由区住房城乡建设或者房屋主管部门责令限期改正，处一万元以上三万元以下罚款，暂停承接相关业务三个月至九个月。出具虚假、结论错误的安全评估、安全鉴定报告的，由区住房城乡建设或者房屋主管部门责令限期改正，处五万元以上十万元以下罚款，暂停承接相关业务十二个月。
> 违反本条例第三十二条第二款规定，房屋安全鉴定机构未按照规定上传安全评估、安全鉴定报告的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款，暂停承接相关业务三个月至六个月。

[第 49 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L109)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount49 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount49 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 3000000, amount49 1 3000001) =
    (false, true, true, false) := by decide
example : (amount49 2 4999999, amount49 2 5000000, amount49 2 10000000, amount49 2 10000001) =
    (false, true, true, false) := by decide
example : (amount49 3 999999, amount49 3 1000000, amount49 3 5000000, amount49 3 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十条　违反本条例第三十三条规定，房屋安全鉴定机构未及时将危险房屋鉴定结论通知或者报告的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；导致房屋建筑使用安全责任人未及时履责发生事故的，处五万元以上十万元以下罚款，暂停承接相关业务十二个月。

[第 50 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount50 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset50 (fen : Nat) :
    (amount50 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount50 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount50, decide_eq_true_eq] <;> omega

example : (amount50 1 999999, amount50 1 1000000, amount50 1 5000000, amount50 1 5000001) =
    (false, true, true, false) := by decide
example : (amount50 2 4999999, amount50 2 5000000, amount50 2 10000000, amount50 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十一条　违反本条例第三十四条第二款规定，使用危险房屋用于生产经营、公益事业等活动的，由区住房城乡建设或者房屋主管部门责令限期改正；逾期不改正的，处五万元以上十万元以下罚款。安全生产相关法律法规另有规定的，从其规定。

[第 51 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市房屋建筑使用安全条例.lean#L158)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 4999999, amount51 1 5000000, amount51 1 10000000, amount51 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市技术市场条例](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb)

国家库镜像公布日 2021-03-12，施行日 2021-03-12。

> 第三十五条　违反本条例第二十二条规定，以不正当手段骗取技术合同登记证明的，由市科学技术部门责令技术合同登记机构撤销登记证明，并可以对当事人处五千元以上一万元以下的罚款；已经享受优惠政策的，由市科学技术部门通知有关部门予以查处。

[第 35 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市技术市场条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount35 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset35 (fen : Nat) :
    (amount35 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount35, decide_eq_true_eq] <;> omega

example : (amount35 1 499999, amount35 1 500000, amount35 1 1000000, amount35 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市招标投标条例](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884)

国家库镜像公布日 2021-09-24，施行日 2021-09-24。

> 第三十五条　依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。
> 提交书面报告时，应当同时附送下列文件或者文件的复制件：
> （一）招标文件；
> （二）招标公告及发布媒介或者投标邀请书；
> （三）实行资格预审的，资格预审文件和资格预审结果；
> （四）评标委员会成员和评标报告；
> （五）中标结果及中标人的投标文件。

[第 35 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市招标投标条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自确定中标人之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft35 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue35 (elapsed : Nat) :
    ((∃ r : Int, daysLeft35 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  all_goals simp [daysLeft35] <;> omega

example : (daysLeft35 1 false 14, daysLeft35 1 false 15, daysLeft35 1 false 16, daysLeft35 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十四条　任何单位和个人认为招标投标活动违反《招标投标法》和本条例规定的，可以向有关行政监督部门举报。有关行政监督部门应当及时调查处理，将处理情况告知举报人，并为举报人保密。
> 投标人和其他利害关系人认为招标投标活动违反《招标投标法》和本条例规定的，有权向有关行政监督部门投诉。行政监督部门应当自收到投诉之日起三个工作日内决定是否受理投诉，并自受理投诉之日起三十个工作日内作出书面处理决定；需要检验、检测、鉴定、专家评审的，所需时间不计算在内。投诉人对有关行政监督部门逾期未作出受理决定或者对投诉处理决定不服的，可以依法申请行政复议或者提起行政诉讼。

[第 44 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市招标投标条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自收到投诉之日起三个工作日内」、2 号「自受理投诉之日起三十个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft44 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (3 - (elapsed : Int))
  | 2, true => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue44 (elapsed : Nat) :
    ((∃ r : Int, daysLeft44 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) ∧
    ((∃ r : Int, daysLeft44 2 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft44] <;> omega

example : (daysLeft44 1 true 2, daysLeft44 1 true 3, daysLeft44 1 true 4, daysLeft44 1 false 3) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft44 2 true 29, daysLeft44 2 true 30, daysLeft44 2 true 31, daysLeft44 2 false 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十八条　招标人违反本条例第十一条规定，应当公开招标的项目未经批准擅自邀请招标的，由项目审批部门责令限期改正，可以处一万元以上五万元以下罚款；有关部门可以对单位直接负责的主管人员和其他责任人员依法给予处分；其中使用政府投资的项目，可以暂停项目执行或者暂停资金拨付。

[第 48 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市招标投标条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 999999, amount48 1 1000000, amount48 1 5000000, amount48 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十九条　招标人违反本条例第十五条第一款规定，对依法必须进行招标的项目，应当发布招标公告而不发布的，由有关行政监督部门责令限期改正，可以处项目合同金额千分之五以上千分之十以下罚款；违反本条例第十五条第二款规定，对依法必须进行招标的项目不在指定媒介发布招标公告的，或者违反本条例第二十条规定，在招标公告中以不合理的条件限制或者排斥潜在投标人的，由有关行政监督部门责令限期改正，可以处一万元以上五万元以下罚款。

[第 49 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市招标投标条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 5000000, amount49 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市接诉即办工作条例](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e)

2021年9月24日通过并公布，自公布之日起施行。

> 第十二条　市民热线服务工作机构应当按照以下流程派单：
>
> （一）对权责明确、管辖清晰的，直接派单至承办单位；其中，直接派单至街道办事处、乡镇人民政府的，同时送区人民政府督促协调解决；
>
> （二）无法直接派单至具体承办单位，但能够确定诉求所属行政区域的，派单至区人民政府协调办理。区人民政府应当组织相关单位推动诉求解决。
>
> 市民热线服务工作机构应当建立健全派单工作机制，完善派单标准和工作规范，提升派单精准度，对疑难复杂诉求可以在派单前进行会商。
>
> 承办单位对职责、管辖等有异议的，可以向市民热线服务工作机构提出；市政务服务部门应当建立派单异议审核机制，协调解决派单异议。

[第 12 条 · 第一款 · 查看 Lean 形式化](北京市接诉即办工作条例.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive DispatchFacts where
  | streetOrTownship | otherResponsibleUnit | districtOnly | districtUnknown

inductive DispatchProcedure where
  | directAndCopyDistrict | directOnly | districtCoordinates | unspecified
  deriving DecidableEq

def dispatchProcedure : DispatchFacts → DispatchProcedure
  | .streetOrTownship => .directAndCopyDistrict
  | .otherResponsibleUnit => .directOnly
  | .districtOnly => .districtCoordinates
  | .districtUnknown => .unspecified

theorem districtCopyIffTownship (facts : DispatchFacts) :
    dispatchProcedure facts = .directAndCopyDistrict ↔
      facts = .streetOrTownship := by
  cases facts <;> simp [dispatchProcedure]

example : dispatchProcedure .streetOrTownship = .directAndCopyDistrict := rfl
example : dispatchProcedure .districtOnly ≠ .directAndCopyDistrict := by decide

/-
第十四条　本市对接诉即办工作实行首接负责制，接到派单的单位不得推诿。

办理诉求涉及其他单位的，首接单位应当牵头协调办理，其他有关单位应当配合，并在规定期限内将办理结果报送至首接单位；不能按期办结的，应当说明理由并报告阶段性工作情况。

提出派单异议的，按照第十二条第三款规定处理。

建模范围：第二款。
-/
def givesReason (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

def reportsProgress (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

theorem delayRequiresBoth (otherUnits canFinishOnTime : Bool) :
    (givesReason otherUnits canFinishOnTime = true ∧
      reportsProgress otherUnits canFinishOnTime = true) ↔
      otherUnits = true ∧ canFinishOnTime = false := by
  cases otherUnits <;> cases canFinishOnTime <;> decide

example : givesReason true false = true ∧ reportsProgress true false = true := by decide
example : reportsProgress true true = false := rfl

/-
第十五条　承办单位办理诉求应当遵守下列规定：

（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况。

（二）依法履行职责，及时办理诉求；确需依法延长办理时限的，向诉求人说明理由，并通报市民热线服务工作机构；对受客观因素制约暂时无法解决的，向诉求人做好解释工作。

（三）在规定时限内向诉求人和市民热线服务工作机构反馈办理情况。

建模范围：第二项中延期要求、第三项。
-/
def satisfiesExtensionCommunication (extensionNeeded explained reported : Bool) : Bool :=
  !extensionNeeded || (explained && reported)

theorem extensionNeedsBoth (explained reported : Bool) :
    satisfiesExtensionCommunication true explained reported = true ↔
      explained = true ∧ reported = true := by
  cases explained <;> cases reported <;> decide

example : satisfiesExtensionCommunication true true true = true := rfl
example : satisfiesExtensionCommunication true true false = false := rfl
example : satisfiesExtensionCommunication false false false = true := rfl

def satisfiesTimelyFeedback (timelyToRequester timelyToHotline : Bool) : Bool :=
  timelyToRequester && timelyToHotline

example : satisfiesTimelyFeedback true true = true := rfl
example : satisfiesTimelyFeedback false true = false := rfl

/-
第二十九条　市民热线服务工作机构在工作中发现可能发生突发事件的情况或者风险，应当即时向政府有关部门报告情况。

建模范围：全条。
-/
def requiresImmediateReport (situationFound riskFound : Bool) : Bool :=
  situationFound || riskFound

theorem riskAloneTriggersReport (situationFound : Bool) :
    requiresImmediateReport situationFound true = true := by
  cases situationFound <;> rfl

example : requiresImmediateReport false true = true := rfl
example : requiresImmediateReport false false = false := rfl
```

</details>

> 第十四条　本市对接诉即办工作实行首接负责制，接到派单的单位不得推诿。
>
> 办理诉求涉及其他单位的，首接单位应当牵头协调办理，其他有关单位应当配合，并在规定期限内将办理结果报送至首接单位；不能按期办结的，应当说明理由并报告阶段性工作情况。
>
> 提出派单异议的，按照第十二条第三款规定处理。

[第 14 条 · 第二款 · 查看 Lean 形式化](北京市接诉即办工作条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def givesReason (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

def reportsProgress (otherUnits canFinishOnTime : Bool) : Bool :=
  otherUnits && !canFinishOnTime

theorem delayRequiresBoth (otherUnits canFinishOnTime : Bool) :
    (givesReason otherUnits canFinishOnTime = true ∧
      reportsProgress otherUnits canFinishOnTime = true) ↔
      otherUnits = true ∧ canFinishOnTime = false := by
  cases otherUnits <;> cases canFinishOnTime <;> decide

example : givesReason true false = true ∧ reportsProgress true false = true := by decide
example : reportsProgress true true = false := rfl

/-
第十五条　承办单位办理诉求应当遵守下列规定：

（一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况。

（二）依法履行职责，及时办理诉求；确需依法延长办理时限的，向诉求人说明理由，并通报市民热线服务工作机构；对受客观因素制约暂时无法解决的，向诉求人做好解释工作。

（三）在规定时限内向诉求人和市民热线服务工作机构反馈办理情况。

建模范围：第二项中延期要求、第三项。
-/
def satisfiesExtensionCommunication (extensionNeeded explained reported : Bool) : Bool :=
  !extensionNeeded || (explained && reported)

theorem extensionNeedsBoth (explained reported : Bool) :
    satisfiesExtensionCommunication true explained reported = true ↔
      explained = true ∧ reported = true := by
  cases explained <;> cases reported <;> decide

example : satisfiesExtensionCommunication true true true = true := rfl
example : satisfiesExtensionCommunication true true false = false := rfl
example : satisfiesExtensionCommunication false false false = true := rfl

def satisfiesTimelyFeedback (timelyToRequester timelyToHotline : Bool) : Bool :=
  timelyToRequester && timelyToHotline

example : satisfiesTimelyFeedback true true = true := rfl
example : satisfiesTimelyFeedback false true = false := rfl

/-
第二十九条　市民热线服务工作机构在工作中发现可能发生突发事件的情况或者风险，应当即时向政府有关部门报告情况。

建模范围：全条。
-/
def requiresImmediateReport (situationFound riskFound : Bool) : Bool :=
  situationFound || riskFound

theorem riskAloneTriggersReport (situationFound : Bool) :
    requiresImmediateReport situationFound true = true := by
  cases situationFound <;> rfl

example : requiresImmediateReport false true = true := rfl
example : requiresImmediateReport false false = false := rfl
```

</details>

> 第十五条　承办单位办理诉求应当遵守下列规定：
>
> （一）及时联系诉求人，听取诉求人意见建议，了解诉求具体情况。
>
> （二）依法履行职责，及时办理诉求；确需依法延长办理时限的，向诉求人说明理由，并通报市民热线服务工作机构；对受客观因素制约暂时无法解决的，向诉求人做好解释工作。
>
> （三）在规定时限内向诉求人和市民热线服务工作机构反馈办理情况。

[第 15 条 · 第二项中延期要求、第三项 · 查看 Lean 形式化](北京市接诉即办工作条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def satisfiesExtensionCommunication (extensionNeeded explained reported : Bool) : Bool :=
  !extensionNeeded || (explained && reported)

theorem extensionNeedsBoth (explained reported : Bool) :
    satisfiesExtensionCommunication true explained reported = true ↔
      explained = true ∧ reported = true := by
  cases explained <;> cases reported <;> decide

example : satisfiesExtensionCommunication true true true = true := rfl
example : satisfiesExtensionCommunication true true false = false := rfl
example : satisfiesExtensionCommunication false false false = true := rfl

def satisfiesTimelyFeedback (timelyToRequester timelyToHotline : Bool) : Bool :=
  timelyToRequester && timelyToHotline

example : satisfiesTimelyFeedback true true = true := rfl
example : satisfiesTimelyFeedback false true = false := rfl

/-
第二十九条　市民热线服务工作机构在工作中发现可能发生突发事件的情况或者风险，应当即时向政府有关部门报告情况。

建模范围：全条。
-/
def requiresImmediateReport (situationFound riskFound : Bool) : Bool :=
  situationFound || riskFound

theorem riskAloneTriggersReport (situationFound : Bool) :
    requiresImmediateReport situationFound true = true := by
  cases situationFound <;> rfl

example : requiresImmediateReport false true = true := rfl
example : requiresImmediateReport false false = false := rfl
```

</details>

> 第二十九条　市民热线服务工作机构在工作中发现可能发生突发事件的情况或者风险，应当即时向政府有关部门报告情况。

[第 29 条 · 全条 · 查看 Lean 形式化](北京市接诉即办工作条例.lean#L97)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def requiresImmediateReport (situationFound riskFound : Bool) : Bool :=
  situationFound || riskFound

theorem riskAloneTriggersReport (situationFound : Bool) :
    requiresImmediateReport situationFound true = true := by
  cases situationFound <;> rfl

example : requiresImmediateReport false true = true := rfl
example : requiresImmediateReport false false = false := rfl
```

</details>

### [北京市控制吸烟条例](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html)

2014年11月28日通过，2021年9月24日修正。

> 第十四条　个人应当遵守法律法规的规定，不得在禁止吸烟场所和排队等候队伍中吸烟；在非禁止吸烟场所吸烟的，应当合理避让不吸烟者，不乱弹烟灰，不乱扔烟头。

[第 14 条 · 前半句 · 查看 Lean 形式化](北京市控制吸烟条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第十四条。地点和是否在排队等候队伍中是独立事实。只判断吸烟禁令。 -/
def smokingProhibited (bannedPlace inQueue : Prop) : Prop :=
  bannedPlace ∨ inQueue

theorem queueOutsideBan (bannedPlace inQueue : Prop) (h : ¬ bannedPlace) :
    smokingProhibited bannedPlace inQueue ↔ inQueue := by
  simp [smokingProhibited, h]

example : smokingProhibited False True := Or.inr trivial
```

</details>

> 第二十五条　个人违反本条例第十四条规定，在幼儿园、中小学校、少年宫、儿童福利机构等以未成年人为主要活动人群的场所吸烟的，由市或者区卫生健康部门责令改正，给予警告，可以并处二百元以上五百元以下罚款；在其他禁止吸烟场所或者排队等候队伍中吸烟的，由市或者区卫生健康部门责令改正，可以处五十元罚款，拒不改正的，处二百元罚款。
> 个人违反本条例第十四条规定，乱扔烟头的，由城市管理综合执法部门按照市容环境管理的相关法规予以处罚。

[第 25 条 · 第一款 · 查看 Lean 形式化](北京市控制吸烟条例.lean#L25)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 第二十五条第一款。假设个人已违反第十四条，地点类型与拒不改正由外部认定。
仅比较条文明确列出的正数金额，单位为元，“以上”和“以下”按含本数处理。
比较的是两处列举的金额集合。可处罚款时也可能不罚，不将未罚记成零元罚款。
未模拟责令改正、警告、裁量、从轻或减免。两个场景独立比较，不合并处罚。 -/
def youthVenueFine (yuan : Nat) : Prop :=
  200 ≤ yuan ∧ yuan ≤ 500

def otherFine (refused : Bool) (yuan : Nat) : Prop :=
  if refused then yuan = 200 else yuan = 50

theorem commonFine (yuan : Nat) :
    (youthVenueFine yuan ∧ ∃ refused, otherFine refused yuan) ↔ yuan = 200 := by
  constructor
  · rintro ⟨⟨lo, _⟩, refused, h⟩
    cases refused <;> simp [otherFine] at h <;> omega
  · rintro rfl
    exact ⟨by unfold youthVenueFine; omega, true, rfl⟩

example : youthVenueFine 500 ∧ ¬ otherFine true 500 := by
  simp [youthVenueFine, otherFine]
```

</details>

### [北京市推进京津冀社会保障卡一卡通规定](https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05)

2024年9月27日通过并施行。

> 第十一条　参加基本医疗保险的京津冀社会保障卡持卡人，可以持社会保障卡在三地的定点医药机构就医购药，发生的医疗费用可以直接结算。

[第 11 条 · 全文 · 查看 Lean 形式化](北京市推进京津冀社会保障卡一卡通规定.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于京津冀社会保障卡持卡人持卡在三地发生的就医购药费用。
@[reducible]
def directSettlement (enrolled designatedProvider : Bool) : Prop :=
  enrolled = true ∧ designatedProvider = true

theorem directSettlementRequiresEnrollmentAndDesignation {enrolled designatedProvider : Bool}
    (allowed : directSettlement enrolled designatedProvider) :
    enrolled = true := allowed.1

example : directSettlement true true := by decide
example : ¬ directSettlement false true := by decide
example : ¬ directSettlement true false := by decide
```

</details>

> 第十二条　京津冀社会保障卡持卡人可以持加载交通功能的社会保障卡在三地乘坐常规公共汽车、无轨电车、轨道交通等公共交通工具。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市推进京津冀社会保障卡一卡通规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于京津冀社会保障卡持卡人，公共交通类别依原文认定。
@[reducible]
def mayUseCardForTransport (transportFunctionLoaded eligibleTrip : Bool) : Prop :=
  transportFunctionLoaded = true ∧ eligibleTrip = true

theorem publicTransportNeedsLoadedFunction (eligibleTrip : Bool) :
    ¬ mayUseCardForTransport false eligibleTrip := by
  simp [mayUseCardForTransport]

example : mayUseCardForTransport true true := by decide
example : ¬ mayUseCardForTransport false true := by decide
example : ¬ mayUseCardForTransport true false := by decide
```

</details>

> 第十七条　国家和本市确定应当使用社会保障卡的领域，不再发放功能重复的民生服务卡（码）。国家另有发卡（码）要求的，按照规定实现融合使用，推动多卡集成、多码融合、一码通用。

[第 17 条 · 全文 · 查看 Lean 形式化](北京市推进京津冀社会保障卡一卡通规定.lean#L45)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第十七条所列发卡码限制及融合使用例外。
@[reducible]
def duplicateIssuanceBarred (designatedField duplicatesFunction nationalRequirement : Bool) :
    Prop :=
  designatedField = true ∧ duplicatesFunction = true ∧ nationalRequirement = false

theorem nationalRequirementDisplacesDuplicateIssuanceBar (designatedField duplicatesFunction : Bool) :
    ¬ duplicateIssuanceBarred designatedField duplicatesFunction true := by
  simp [duplicateIssuanceBarred]

example : duplicateIssuanceBarred true true false := by decide
example : ¬ duplicateIssuanceBarred true true true := by decide
example : ¬ duplicateIssuanceBarred true false false := by decide
```

</details>

### [北京市数字经济促进条例](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67)

2022年11月25日通过，2023年1月1日起施行。

> 第七条　市统计部门会同经济和信息化部门完善数字经济统计测度和评价体系，开展数字经济评价，定期向社会公布主要统计结果、监测结果和综合评价指数。

[第 7 条 · 全文 · 查看 Lean 形式化](北京市数字经济促进条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于两部门向社会定期公布的义务，各参数表示对应内容已定期公开。
@[reducible]
def periodicRelease (mainStatistics monitoringResults evaluationIndex : Bool) : Prop :=
  mainStatistics = true ∧ monitoringResults = true ∧ evaluationIndex = true

theorem periodicReleaseNeedsEvaluationIndex (evaluationIndex : Bool) :
    periodicRelease true true evaluationIndex ↔ evaluationIndex = true := by
  simp [periodicRelease]

example : periodicRelease true true true := by decide
example : ¬ periodicRelease true true false := by decide
example : ¬ periodicRelease false true true := by decide
```

</details>

> 第十四条　除法律、行政法规另有规定外，数字基础设施建设可以采取政府投资、政企合作、特许经营等多种方式；符合条件的各类市场主体和社会资本，有权平等参与投资、建设和运营。
>
> 第三章　数据资源

[第 14 条 · 全文 · 查看 Lean 形式化](北京市数字经济促进条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于投资、建设和运营的平等参与权，输入主体为市场主体或社会资本。
@[reducible]
def participationRightUnderArticle (qualified overridingProvision : Bool) : Prop :=
  qualified = true ∧ overridingProvision = false

theorem qualificationRequiredUnderGeneralRule (qualified : Bool) :
    participationRightUnderArticle qualified false ↔ qualified = true := by
  simp [participationRightUnderArticle]

example : participationRightUnderArticle true false := by decide
example : ¬ participationRightUnderArticle false false := by decide
example : ¬ participationRightUnderArticle true true := by decide
```

</details>

> 第五十四条　政务服务、卫生健康、民政、经济和信息化等部门应当采取措施，鼓励为老年人、残疾人等提供便利适用的智能化产品和服务，推进数字无障碍建设。对使用数字公共服务确有困难的人群，应当提供可替代的服务和产品。

[第 54 条 · 全文 · 查看 Lean 形式化](北京市数字经济促进条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于第二句的替代义务，困难事实由调用方核实。
@[reducible]
def alternativesProvidedWhenRequired
    (hasActualDifficulty alternateService alternateProduct : Bool) : Prop :=
  hasActualDifficulty = true → alternateService = true ∧ alternateProduct = true

theorem difficultyRequiresBothAlternatives (alternateService alternateProduct : Bool) :
    alternativesProvidedWhenRequired true alternateService alternateProduct ↔
      alternateService = true ∧ alternateProduct = true := by
  simp [alternativesProvidedWhenRequired]

example : alternativesProvidedWhenRequired true true true := by decide
example : alternativesProvidedWhenRequired false false false := by decide
example : ¬ alternativesProvidedWhenRequired true true false := by decide
```

</details>

### [北京市文明行为促进条例](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866)

国家库镜像公布日 2020-04-24，施行日 2020-06-01。

> 第五十八条　互联网租赁自行车经营企业及物流配送等企业违反本条例规定，未落实道路交通安全防范责任制度，采取措施促进本企业相关人员遵守交通秩序、文明出行，造成严重不良影响的，公安机关交通管理部门可以约谈企业负责人，责令限期改正；逾期不改正的，可以处一万元以上五万元以下罚款，并将其纳入公共信用信息平台。

[第 58 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市文明行为促进条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 999999, amount58 1 1000000, amount58 1 5000000, amount58 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市旅游条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716)

国家库镜像公布日 2017-05-26，施行日 2017-08-01。

> 第六十六条　旅行社违反本条例第二十五条第一款规定，未通过旅游公共信息和咨询平台向旅游行政部门进行团队旅游信息备案的，由旅游行政部门责令改正，处以5000元以上5万元以下罚款，并可以责令停业整顿；情节严重的，吊销旅行社业务经营许可证。
> 旅游客运经营者及其车辆驾驶人员违反本条例第二十五条第二款规定，未按照旅游电子行程单提供交通服务的，由交通行政部门对旅游客运经营者处以2000元罚款。

[第 66 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市旅游条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 499999, amount66 1 500000, amount66 1 5000000, amount66 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　导游未按照本条例第二十六条规定向市旅游行政部门申请变更、换发导游证而在本市执业的，由旅游行政部门责令改正，处以1000元以上1万元以下罚款，并予以公告。

[第 67 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市旅游条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 99999, amount67 1 100000, amount67 1 1000000, amount67 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十一条　景区违反本条例第三十四条规定，未设置区域界限标识、服务设施标识、游览导向标识，对具有危险性的区域和项目未设立明显的安全警示标识或者未采取必要的防护措施的，由景区主管部门责令改正；情节严重的，责令停业整顿，并处以2万元以上20万元以下罚款。

[第 71 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市旅游条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上20万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 1999999, amount71 1 2000000, amount71 1 20000000, amount71 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十四条　旅游客运经营者违反本条例第四十一条第一款规定，承运电子行程单以外的旅游者的，由交通行政部门责令改正，对旅游客运经营者处以1000元以上3000元以下罚款。
> 旅游客运经营者违反本条例第四十一条第二款规定，为未在旅游公共信息和咨询平台进行团队旅游信息备案的旅行社、未取得旅行社经营许可的单位或者个人提供交通服务的，由交通行政部门对旅游客运经营者处以5000元以上1万元以下罚款；情节严重的，并责令相关车辆停止运营、暂扣车辆营运证，期限不得超过三十日。

[第 74 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市旅游条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1000元以上3000元以下罚款」、2 号「5000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) ∧
    (amount74 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 99999, amount74 1 100000, amount74 1 300000, amount74 1 300001) =
    (false, true, true, false) := by decide
example : (amount74 2 499999, amount74 2 500000, amount74 2 1000000, amount74 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十五条　旅游购物场所、另行付费旅游项目经营场所违反本条例第四十四条规定，未向团队旅游者之外的社会公众开放的，由工商行政管理部门责令改正，并处以5000元以上5万元以下罚款；情节严重的，责令停业整顿。

[第 75 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市旅游条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount75 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset75 (fen : Nat) :
    (amount75 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount75, decide_eq_true_eq] <;> omega

example : (amount75 1 499999, amount75 1 500000, amount75 1 5000000, amount75 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十八条　网络交易平台经营者违反本条例第四十九条第一款规定，未经审核允许旅行社在平台从事相关经营活动的，由工商行政管理部门予以警告，责令改正；拒不改正的，处以1万元以上3万元以下罚款。

[第 78 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市旅游条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上3万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount78 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset78 (fen : Nat) :
    (amount78 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount78, decide_eq_true_eq] <;> omega

example : (amount78 1 999999, amount78 1 1000000, amount78 1 3000000, amount78 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十条　单位和个人违反本条例第五十三条规定，《中华人民共和国旅游法》《中华人民共和国治安管理处罚法》《中华人民共和国道路运输条例》等有关法律、法规以及本条例规定法律责任的，从其规定；没有规定的，按照本条规定处罚。
> 违反本条例第五十三条规定的，由旅游、工商、交通、城管执法等有关行政部门责令改正，没收违法所得，并处以1万元以上10万元以下罚款；违法所得10万元以上的，并处违法所得1倍以上5倍以下罚款；对有关责任人员，处以2000元以上2万元以下罚款；构成犯罪的，依法追究刑事责任。

[第 80 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市旅游条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上10万元以下罚款」、2 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount80 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset80 (fen : Nat) :
    (amount80 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount80 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount80, decide_eq_true_eq] <;> omega

example : (amount80 1 999999, amount80 1 1000000, amount80 1 10000000, amount80 1 10000001) =
    (false, true, true, false) := by decide
example : (amount80 2 199999, amount80 2 200000, amount80 2 2000000, amount80 2 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十一条　旅馆业经营者及其从业人员违反本条例第五十四条规定，为非法一日游经营活动提供便利的，由旅游行政部门责令改正，对旅馆业经营者处以1万元以上10万元以下罚款，对有关责任人员处以2000元以上2万元以下罚款。

[第 81 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市旅游条例.lean#L145)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上10万元以下罚款」、2 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount81 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 999999, amount81 1 1000000, amount81 1 10000000, amount81 1 10000001) =
    (false, true, true, false) := by decide
example : (amount81 2 199999, amount81 2 200000, amount81 2 2000000, amount81 2 2000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市无人驾驶航空器管理规定](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a)

国家库镜像公布日 2026-09-11，施行日 2026-11-15。

> 第八条　违反本规定第三条第二款规定的，由公安机关责令停止飞行，没收实施违规飞行的无人驾驶航空器，并处一千元以上一万元以下罚款。
> 违反本规定第三条第三款、第四款或者第四条第一款、第五条规定的，由公安机关没收无人驾驶航空器及其核心部件，对个人可以处五百元以上五千元以下罚款，对单位可以处五千元以上五万元以下罚款。
> 违反本规定第四条第二款规定的，由市场监管部门责令改正，可以处一万元以上十万元以下罚款；对其中的电子商务平台经营者违反该规定的，可以处二万元以上十万元以下罚款。

[第 8 条 · 罚款金额区间（5 档） · 查看 Lean 形式化](北京市无人驾驶航空器管理规定.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」、2 号「五百元以上五千元以下罚款」、3 号「五千元以上五万元以下罚款」、4 号「一万元以上十万元以下罚款」、5 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount8 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 5 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset8 (fen : Nat) :
    (amount8 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount8 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount8 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount8 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount8 5 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount8, decide_eq_true_eq] <;> omega

example : (amount8 1 99999, amount8 1 100000, amount8 1 1000000, amount8 1 1000001) =
    (false, true, true, false) := by decide
example : (amount8 2 49999, amount8 2 50000, amount8 2 500000, amount8 2 500001) =
    (false, true, true, false) := by decide
example : (amount8 3 499999, amount8 3 500000, amount8 3 5000000, amount8 3 5000001) =
    (false, true, true, false) := by decide
example : (amount8 4 999999, amount8 4 1000000, amount8 4 10000000, amount8 4 10000001) =
    (false, true, true, false) := by decide
example : (amount8 5 1999999, amount8 5 2000000, amount8 5 10000000, amount8 5 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市无障碍环境建设条例](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831)

国家库镜像公布日 2021-09-24，施行日 2021-11-01。

> 第三十七条　违反本条例第十四条规定，管理责任人未履行维护管理责任的，由街道办事处、乡镇人民政府或者相关部门依据职权责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。

[第 37 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市无障碍环境建设条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 299999, amount37 1 300000, amount37 1 3000000, amount37 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十条　违反本条例第十九条第一款规定，损毁、侵占或者擅自停止使用道路、公共建筑、居住建筑和居住区内无障碍设施的，由街道办事处、乡镇人民政府或者相关部门依据职权责令限期改正；逾期不改正的，处三千元以上三万元以下罚款。
> 违反本条例第十九条第二款规定，未设置护栏、警示标志或者语音提示，或者未采取必要的替代措施的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处三千元以上三万元以下罚款；临时占用期届满，未及时恢复无障碍设施功能的，由街道办事处或者乡镇人民政府责令限期改正；逾期不改正的，处恢复无障碍设施功能所需的工程造价一倍以上二倍以下罚款。
> 在城市道路上违反规定停放机动车占用无障碍设施的，由公安机关交通管理部门依法处罚。

[第 40 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市无障碍环境建设条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三千元以上三万元以下罚款」、2 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) ∧
    (amount40 2 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 299999, amount40 1 300000, amount40 1 3000000, amount40 1 3000001) =
    (false, true, true, false) := by decide
example : (amount40 2 299999, amount40 2 300000, amount40 2 3000000, amount40 2 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市未成年人保护条例](https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0)

国家库镜像公布日 2023-05-26，施行日 2023-06-01。

> 第六十三条　相关经营者违反本条例第二十九条第二款、第三款规定的，由文化市场综合执法、市场监督管理、烟草专卖、公安等部门按照职责分工责令限期改正，给予警告，没收违法所得，可以并处五万元以下罚款；拒不改正或者情节严重的，责令停业整顿或者吊销营业执照、吊销相关许可证，可以并处五万元以上五十万元以下罚款。

[第 63 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市未成年人保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 50000000, amount63 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　违反本条例第三十条第（二）项规定，未经未成年人的父母或者其他监护人同意，向未成年人提供医疗美容服务的，由卫生健康部门责令改正，处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，处三万元以上三十万元以下罚款，对有关医务人员可以责令暂停一个月以上六个月以下执业活动。未依法取得医疗机构执业许可证，向未成年人提供医疗美容服务的，按照国家有关规定处理。

[第 65 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市未成年人保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount65 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 999999, amount65 1 1000000, amount65 1 3000000, amount65 1 3000001) =
    (false, true, true, false) := by decide
example : (amount65 2 2999999, amount65 2 3000000, amount65 2 30000000, amount65 2 30000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十六条　违反本条例第三十条第（三）项规定，向未成年人提供文身服务的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿，可以并处三万元以上三十万元以下罚款；医疗美容机构向未成年人提供文身服务的，由卫生健康部门按照上述规定予以处罚。

[第 66 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市未成年人保护条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount66 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 999999, amount66 1 1000000, amount66 1 3000000, amount66 1 3000001) =
    (false, true, true, false) := by decide
example : (amount66 2 2999999, amount66 2 3000000, amount66 2 30000000, amount66 2 30000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　密切接触未成年人的单位违反本条例第三十三条规定的，由教育、人力资源和社会保障、市场监督管理等部门按照职责分工责令限期改正，给予警告，并处五万元以下罚款；拒不改正或者造成严重后果的，责令停业整顿或者吊销营业执照、吊销相关许可证，并处五万元以上五十万元以下罚款，对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 67 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市未成年人保护条例.lean#L74)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 4999999, amount67 1 5000000, amount67 1 50000000, amount67 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市机动车停车条例](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c)

2018年3月30日通过，2021年9月24日第一次修正，2024年3月29日第二次修正。

> 第十二条　既有居住小区内配建的停车设施不能满足业主停车需求的，按照物业管理相关法律法规并经业主同意，可以统筹利用业主共有场地设置临时停车设施。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市机动车停车条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 适用于既有居住小区内拟利用场地设置临时停车设施的情形。 -/
def temporaryParkingAllowed (insufficient complies sharedSite consent : Prop) : Prop :=
  insufficient ∧ complies ∧ sharedSite ∧ consent

theorem temporaryParkingIffOwnerConsent {insufficient complies sharedSite consent : Prop}
    (shortage : insufficient) (lawful : complies) (shared : sharedSite) :
    temporaryParkingAllowed insufficient complies sharedSite consent ↔ consent := by
  simp [temporaryParkingAllowed, shortage, lawful, shared]

example : temporaryParkingAllowed True True True True := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed True True True False := by
  simp [temporaryParkingAllowed]

example : ¬ temporaryParkingAllowed False True True True := by
  simp [temporaryParkingAllowed]
```

</details>

> 第二十二条　停车设施设置后十日内，设置单位应当将停车泊位情况报送区停车管理部门。

[第 22 条 · 第一款（节选） · 查看 Lean 形式化](北京市机动车停车条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入为停车设施设置后按规定起算的法定日次，第一日记作 1。 -/
def spaceReportWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 10

theorem tenthDayIsLastReportingDay :
    spaceReportWithinDeadline 10 ∧ ∀ day, 10 < day → ¬ spaceReportWithinDeadline day := by
  constructor
  · unfold spaceReportWithinDeadline
    decide
  · intro day late within
    exact (Nat.not_lt_of_ge within.2) late

example : spaceReportWithinDeadline 1 := by
  unfold spaceReportWithinDeadline
  decide

example : ¬ spaceReportWithinDeadline 11 := by
  unfold spaceReportWithinDeadline
  decide
```

</details>

> 第三十二条　停车设施经营单位应当遵守下列规定：
>
> （一）在显著位置明示停车设施名称、范围、编号、服务项目、收费标准、车位数量及监督电话；
>
> （二）按照明示的标准收费，并出具专用票据；
>
> （三）实行计时收费的停车设施，满一个计时单位后方可收取停车费，不足一个计时单位的不收取费用。
>
> 中心城区范围内的经营性停车设施，应当二十四小时开放。违反规定的，由城市管理综合执法部门责令限期改正，并处五千元以上一万元以下罚款。
>
> 违反第一款规定的，依照价格、税务相关法律法规进行处罚。

[第 32 条 · 第一款第三项 · 查看 Lean 形式化](北京市机动车停车条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 停放时长和单个计时单位用同一时间刻度表示，计时单位应为正。 -/
def meetsTimedChargeThreshold (duration unitLength : Nat) : Prop :=
  0 < unitLength ∧ unitLength ≤ duration

theorem chargeThresholdAtFirstUnit (unitLength : Nat) (positive : 0 < unitLength) :
    meetsTimedChargeThreshold unitLength unitLength ∧
      ¬ meetsTimedChargeThreshold (unitLength - 1) unitLength := by
  unfold meetsTimedChargeThreshold
  omega

example : meetsTimedChargeThreshold 15 15 := by
  unfold meetsTimedChargeThreshold
  decide

example : ¬ meetsTimedChargeThreshold 14 15 := by
  unfold meetsTimedChargeThreshold
  decide
```

</details>

> 第三十三条　任何单位和个人不得违反规划将停车设施改作他用。
>
> 向社会开放的公共停车设施确需停止经营的，停车设施经营单位应当将处理方案提前报告区停车管理部门；决定停止经营的，停车设施经营单位应当提前三十日向社会公告。临时停车设施停止使用的，停车设施经营单位应当在停止使用前三十日向社会公告，并到有关部门办理相关手续。
>
> 确需改变停车设施用途的，应当依法报原审批部门办理规划变更手续，但为实现原规划用途，将临时停车设施停止使用的情况除外。
>
> 违反第一款规定，改变停车设施用途的，由城市管理综合执法部门责令限期改正、恢复原状，并处每个泊位一万元罚款。

[第 33 条 · 第三款 · 查看 Lean 形式化](北京市机动车停车条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- temporaryClosure 表示将临时停车设施停止使用。 -/
def planningChangeRequired (necessary temporaryClosure originalPurpose : Prop) : Prop :=
  necessary ∧ ¬ (temporaryClosure ∧ originalPurpose)

theorem planningChangeExceptionDependsOnOriginalPurpose {necessary temporaryClosure originalPurpose : Prop}
    (need : necessary) (closure : temporaryClosure) :
    planningChangeRequired necessary temporaryClosure originalPurpose ↔ ¬ originalPurpose := by
  simp [planningChangeRequired, need, closure]

example : planningChangeRequired True True False := by
  simp [planningChangeRequired]

example : ¬ planningChangeRequired True True True := by
  simp [planningChangeRequired]

example : planningChangeRequired True False True := by
  simp [planningChangeRequired]
```

</details>

> 第四十条　停车人应当在停车泊位或者区域内按照规定的时段停放车辆，不得妨碍其他车辆、行人通行。违反规定的，由公安机关交通管理部门依照道路交通安全法律、法规进行处理。
>
> 机动车违法停放，驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，公安机关交通管理部门可以依法作出拖移决定。具体拖移行为可由公安机关交通管理部门或者其委托的相关拖车单位实施。

[第 40 条 · 第二款 · 查看 Lean 形式化](北京市机动车停车条例.lean#L117)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 仅判断本款列明的拖移条件，拒绝立即驶离以驾驶人在现场为前提。 -/
def meetsTowingConditions (illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop) :
    Prop :=
  illegallyParked ∧ obstructsTraffic ∧
    (¬ driverPresent ∨ (driverPresent ∧ refusesToLeave))

theorem towingWhenDriverPresent {illegallyParked obstructsTraffic driverPresent refusesToLeave : Prop}
    (illegal : illegallyParked) (obstruction : obstructsTraffic) (present : driverPresent) :
    meetsTowingConditions illegallyParked obstructsTraffic driverPresent refusesToLeave ↔
      refusesToLeave := by
  simp [meetsTowingConditions, illegal, obstruction, present]

example : meetsTowingConditions True True False False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True True True False := by
  simp [meetsTowingConditions]

example : ¬ meetsTowingConditions True False False False := by
  simp [meetsTowingConditions]
```

</details>

### [北京市机动车和非道路移动机械排放污染防治条例](https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977)

国家库镜像公布日 2020-01-17，施行日 2020-05-01。

> 第三十六条　违反本条例第十二条第一款规定的，由生态环境部门责令改正，处五千元以上一万元以下罚款。
> 违反本条例第十二条第二款规定的，由市生态环境部门责令改正，处每辆车或者每台非道路移动机械一万元罚款。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 499999, amount36 1 500000, amount36 1 1000000, amount36 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十八条　违反本条例第十五条第一款规定，驾驶排放检验不合格的机动车上道路行驶的，由公安机关交通管理部门依法予以处罚，并责令在十个工作日内对机动车进行维修并复检。
> 违反本条例第十六条第一款规定，逾期未按照规定进行维修并复检合格，又驾驶机动车上道路行驶的，由公安机关交通管理部门对机动车所有人或者驾驶人处三千元以上五千元以下罚款，可以暂扣机动车行驶证；经维修复检合格的，及时发还机动车行驶证。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 200000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 299999, amount38 1 300000, amount38 1 500000, amount38 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　违反本条例第十七条规定，城市公交、道路运输、环卫、邮政、快递、出租车等企业事业单位和其他生产经营者有下列情形之一的，生态环境部门对其直接负责的主管人员和其他直接责任人员分别处一万元以上五万元以下罚款：
> （一）本单位注册车辆二十辆以上，在一个自然年内经排放检验不合格的车辆数量超过注册车辆数量百分之十的；
> （二）同一辆车因不符合排放标准在一个自然年内受到罚款处罚五次以上的。

[第 39 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 999999, amount39 1 1000000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十一条　违反本条例第二十条第一项、第二项规定的，由市场监督管理部门责令改正，处五万元以上二十万元以下罚款；违反第三项至第七项规定的，由生态环境部门责令停止违法行为，限期改正，处五万元以上十万元以下罚款；情节严重的，由市场监督管理部门取消其检验资格。

[第 41 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上二十万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount41 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 4999999, amount41 1 5000000, amount41 1 20000000, amount41 1 20000001) =
    (false, true, true, false) := by decide
example : (amount41 2 4999999, amount41 2 5000000, amount41 2 10000000, amount41 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十四条　违反本条例第二十四条第一项、第二项规定的，由交通部门责令改正，处一万元以上十万元以下罚款；情节严重的，责令停业整顿。

[第 44 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 999999, amount44 1 1000000, amount44 1 10000000, amount44 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本条例第二十八条规定，在监督检查中，当事人以拒绝执法人员进入现场或者拖延、围堵、滞留执法人员等方式阻扰监督检查的，由生态环境部门或者其他负有监督管理职责的部门责令改正，处二万元以上二十万元以下罚款；构成违反治安管理行为的，由公安机关依法予以处罚。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市机动车和非道路移动机械排放污染防治条例.lean#L107)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 1999999, amount46 1 2000000, amount46 1 20000000, amount46 1 20000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市查处非法客运若干规定](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0)

国家库镜像公布日 2018-05-31，施行日 2018-07-01。

> 第三条　禁止巡游出租汽车以外的其他车辆喷涂巡游出租汽车专用车身配色和图案标识，安装专用号牌、营运标识和设施，假冒巡游出租汽车。
> 违反前款规定，假冒巡游出租汽车的，由交通行政执法部门责令停止经营，没收车辆和专用营运标识、设施，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处3万元以上10万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款。

[第 3 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市查处非法客运若干规定.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「3万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount3 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset3 (fen : Nat) :
    (amount3 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount3, decide_eq_true_eq] <;> omega

example : (amount3 1 2999999, amount3 1 3000000, amount3 1 10000000, amount3 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四条　未经许可擅自从事或者组织从事巡游出租汽车客运经营的，由交通行政执法部门、城市管理综合行政执法机关（以下统称执法部门）依照职责分工责令停止经营，扣押车辆，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处1万元以上5万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款；对非法安装的专用营运标识、设施，予以没收。

[第 4 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市查处非法客运若干规定.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上5万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount4 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset4 (fen : Nat) :
    (amount4 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount4, decide_eq_true_eq] <;> omega

example : (amount4 1 999999, amount4 1 1000000, amount4 1 5000000, amount4 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七条　未经许可擅自从事道路运输班车客运、包车客运、旅游客运经营的，由交通行政执法部门责令停止经营，有违法所得的，没收违法所得；没有违法所得或者违法所得不足2万元的，处3万元以上10万元以下罚款；违法所得2万元以上的，处违法所得2倍以上10倍以下罚款。

[第 7 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市查处非法客运若干规定.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「3万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount7 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset7 (fen : Nat) :
    (amount7 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount7, decide_eq_true_eq] <;> omega

example : (amount7 1 2999999, amount7 1 3000000, amount7 1 10000000, amount7 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八条　禁止利用摩托车、三轮车、残疾人机动轮椅车等车辆从事客运经营。具体车辆类型由市交通行政主管部门会同公安机关交通管理部门和城市管理综合行政执法机关确定，并向社会公示。
> 违反前款规定的，由城市管理综合行政执法机关没收车辆，没收违法所得，并可处500元以上2000元以下罚款。

[第 8 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市查处非法客运若干规定.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「500元以上2000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount8 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset8 (fen : Nat) :
    (amount8 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  all_goals simp only [amount8, decide_eq_true_eq] <;> omega

example : (amount8 1 49999, amount8 1 50000, amount8 1 200000, amount8 1 200001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市殡葬管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d)

1996年7月11日通过，2001年8月3日、2016年11月25日修正。

> 第二十条　在公墓中安葬单人或者双人骨灰的墓穴，占地面积不得超过1平方米；安葬多人骨灰的墓穴，占地面积不得超过3平方米。
>
> 墓穴和骨灰格位的一个使用周期最长为20年，期满后可以续租。

[第 20 条 · 全文（仅形式化第一款的面积上限） · 查看 Lean 形式化](北京市殡葬管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 第一款适用于公墓中安葬骨灰的墓穴，第二款的使用周期与续租规则留在模型范围之外。
-- 面积以平方米计，使用有理数表示。多人档对应三人及以上。
inductive BurialCapacity where
  | single
  | double
  | multiple

@[reducible]
def burialAreaWithinLimit (capacity : BurialCapacity) (area : Rat) : Prop :=
  match capacity with
  | .single | .double => area ≤ 1
  | .multiple => area ≤ 3

theorem doubleBurialAreaAtMostOne (area : Rat) :
    burialAreaWithinLimit .double area ↔ area ≤ 1 := by
  rfl

example : burialAreaWithinLimit .single (9 / 10) := by decide +kernel
example : burialAreaWithinLimit .double 1 := by decide
example : ¬ burialAreaWithinLimit .double (101 / 100) := by decide +kernel
example : burialAreaWithinLimit .multiple 3 := by decide
example : ¬ burialAreaWithinLimit .multiple (301 / 100) := by decide +kernel
```

</details>

### [北京市民兵预备役工作条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd)

1994年9月9日通过，1994年12月1日起施行。

> 第十五条
> 民兵、预备役人员参加军事训练期间原有的待遇不变。是农村村民的，比照当地同等劳动力的收入水平由所在乡、镇人民政府给予误工补贴；是企业、事业单位职工的，由所在单位照发工资和奖金；是城市个体工商者和待业人员的，由所在街道办事处给予适当补助。
>
> 民兵、预备役人员参加军事训练期间的伙食补助和往返交通费，比照国家和本市有关规定办理。

[第 15 条 · 全文 · 查看 Lean 形式化](北京市民兵预备役工作条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模参加军事训练的企业、事业单位职工由所在单位照发工资和奖金的要求。
@[reducible]
def employeePayMeetsArticle (wagesPaidAsUsual bonusesPaidAsUsual : Bool) : Prop :=
  wagesPaidAsUsual = true ∧ bonusesPaidAsUsual = true

theorem employeePayRequiresWagesAndBonuses (wages bonuses : Bool) :
    employeePayMeetsArticle wages bonuses ↔ wages = true ∧ bonuses = true := Iff.rfl

example : employeePayMeetsArticle true true := by decide
example : ¬ employeePayMeetsArticle true false := by decide
example : ¬ employeePayMeetsArticle false true := by decide
```

</details>

### [北京市气象灾害防御条例](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc)

2018年11月23日通过，2019年1月1日起施行。

> 第四条　市和区人民政府应当加强对气象灾害防御工作的组织、领导和协调，健全管理体制和工作机制，将气象灾害防御工作纳入本级国民经济和社会发展规划，所需经费列入本级政府预算。
>
> 市和区气象主管机构及政府有关部门应当按照职责分工，共同做好本行政区域的气象灾害防御工作。

[第 4 条 · 全文 · 查看 Lean 形式化](北京市气象灾害防御条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于市、区人民政府的本级发展规划与政府预算义务。
@[reducible]
def planningAndBudgetMet (includedInOwnPlan includedInOwnBudget : Bool) : Prop :=
  includedInOwnPlan = true ∧ includedInOwnBudget = true

theorem planningAndBudgetAreBothRequired {inPlan inBudget : Bool}
    (h : planningAndBudgetMet inPlan inBudget) : inPlan = true ∧ inBudget = true := h

example : planningAndBudgetMet true true := by decide
example : ¬ planningAndBudgetMet true false := by decide
example : ¬ planningAndBudgetMet false true := by decide
```

</details>

> 第十四条　市人民政府应当每五年组织气象主管机构及政府有关部门对本行政区域内发生的气象灾害的种类、次数、强度和造成的损失等情况开展普查，进行风险评估。根据气象灾害风险评估结果划定气象灾害风险区域，并向社会公布。

[第 14 条 · 全文 · 查看 Lean 形式化](北京市气象灾害防御条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 以市政府依法组织一个五年周期内的工作为范围。
@[reducible]
def riskDesignationProcedureMet
    (surveyInCycle assessmentInCycle assessmentBasedDesignation publicNotice : Bool) : Prop :=
  surveyInCycle = true ∧ assessmentInCycle = true ∧ assessmentBasedDesignation = true ∧
    publicNotice = true

theorem publicNoticeRequiresAssessmentBasedDesignation {survey assessed designated : Bool}
    (h : riskDesignationProcedureMet survey assessed designated true) : designated = true :=
  h.2.2.1

example : riskDesignationProcedureMet true true true true := by decide
example : ¬ riskDesignationProcedureMet true true false true := by decide
example : ¬ riskDesignationProcedureMet true true true false := by decide
example : ¬ riskDesignationProcedureMet false true true true := by decide
```

</details>

### [北京市水土保持条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808)

国家库镜像公布日 2025-05-30，施行日 2025-05-30。

> 第三十六条　违反本条例第二十条规定，有禁止行为之一的，由水行政部门责令改正，对个人可处五百元以上五千元以下罚款；对单位可处一万元以上十万元以下罚款。

[第 36 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市水土保持条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount36 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 49999, amount36 1 50000, amount36 1 500000, amount36 1 500001) =
    (false, true, true, false) := by decide
example : (amount36 2 999999, amount36 2 1000000, amount36 2 10000000, amount36 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十七条　违反本条例第二十五条第一款规定，未将水土保持设施纳入项目主体工程设计的，由水行政部门责令改正，处五万元以上五十万元以下罚款。
> 违反本条例第二十五条第三款规定，水土保持设施管护单位未保存水土保持设施清单和管护记录的，由水行政部门责令改正，可处五千元罚款。

[第 37 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水土保持条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 4999999, amount37 1 5000000, amount37 1 50000000, amount37 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十八条　违反本条例第二十六条规定，生产建设单位造成水土流失的，由水行政部门责令改正，处五万元以上五十万元以下罚款。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水土保持条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 4999999, amount38 1 5000000, amount38 1 50000000, amount38 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　违反本条例第二十八条规定，未按时报送监测情况的，由水行政部门责令限期改正，处五千元以上二万元以下罚款。

[第 39 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水土保持条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上二万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 499999, amount39 1 500000, amount39 1 2000000, amount39 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十条　违反本条例第三十条第二款规定，未建设集雨式绿地、透水铺装、雨水集蓄利用等设施的，由水行政部门责令改正，处五万元以上五十万元以下罚款。

[第 40 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水土保持条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 4999999, amount40 1 5000000, amount40 1 50000000, amount40 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市水污染防治条例](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876)

国家库镜像公布日 2019-11-27，施行日 2019-11-27。

> 第七十九条　违反本条例规定，有下列行为之一的，由区级以上人民政府生态环境部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭：
> （一）超过水污染物排放标准或者超过重点水污染物排放总量控制指标排放水污染物的；
> （二）利用渗井、渗坑、裂隙、溶洞，私设暗管，篡改、伪造监测数据，或者不正常运行水污染防治设施等逃避监管的方式排放水污染物的。

[第 79 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount79 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset79 (fen : Nat) :
    (amount79 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  all_goals simp only [amount79, decide_eq_true_eq] <;> omega

example : (amount79 1 9999999, amount79 1 10000000, amount79 1 100000000, amount79 1 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十条　违反本条例规定，装载有毒污染物的车辆驶入地表饮用水水源保护区的，由公安机关交通管理部门责令改正，并依法处理。
> 在地表饮用水水源保护区组织水上旅游或者其他可能污染饮用水水源活动的，以及在地表饮用水水源保护区和准保护区内从事网箱养殖的，由所在地区生态环境部门或者水务部门按照职责分工责令停止违法行为，并处二万元以上十万元以下的罚款。个人在地表饮用水水源一级保护区内游泳、垂钓或者从事其他可能污染饮用水水体的活动的，由所在地区生态环境部门或者水务部门按照职责分工责令停止违法行为，并可以处五百元以下的罚款。

[第 80 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount80 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset80 (fen : Nat) :
    (amount80 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount80, decide_eq_true_eq] <;> omega

example : (amount80 1 1999999, amount80 1 2000000, amount80 1 10000000, amount80 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十一条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令限期改正，并处一万元以上十万元以下的罚款：
> （一）在地下饮用水水源保护区或者准保护区内堆放和贮存易溶、含有毒污染物的废弃物；
> （二）在地下饮用水水源保护区内堆放垃圾、粪便及其他可能污染地下饮用水水源的固体废弃物；
> （三）在地下饮用水水源保护区内新建贮存液体化学原料、油类或者其他含有毒污染物物质的地下工程设施。

[第 81 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount81 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset81 (fen : Nat) :
    (amount81 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount81, decide_eq_true_eq] <;> omega

example : (amount81 1 999999, amount81 1 1000000, amount81 1 10000000, amount81 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十二条　有关排污单位违反本条例规定，不执行市人民政府采取的更加严格的水污染防治措施，造成水环境污染的，由市或者区生态环境部门处一万元以上十万元以下的罚款；情节严重的，市或者区人民政府可以责令其停产、停业。

[第 82 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount82 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset82 (fen : Nat) :
    (amount82 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount82, decide_eq_true_eq] <;> omega

example : (amount82 1 999999, amount82 1 1000000, amount82 1 10000000, amount82 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十三条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令停止违法行为，采取限期治理措施，消除污染，处以罚款；逾期不采取治理措施的，生态环境部门可以指定有治理能力的单位代为治理，所需费用由违法者承担：
> （一）向水体排放油类、酸液、碱液；
> （二）向水体排放剧毒废液，或者将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下的；
> （三）在水体清洗装贮过油类、有毒污染物的车辆或者容器的；
> （四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物，或者在河流、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物或者其他污染物的；
> （五）向水体排放、倾倒放射性固体废物或者含高放射性和中放射性物质的废水的；
> （六）违反国家有关规定或者标准，向水体排放含低放射性物质的废水、热废水或者含病原体的污水的；
> （七）未采取防渗漏等措施，或者未建设地下水水质监测井进行监测的；
> （八）加油站等的地下油罐未使用双层罐或者采取建造防渗池等其他有效措施，或者未进行防渗漏监测的；
> （九）未按照规定采取防护性措施，或者利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水或者其他废弃物的；
> （十）在砂石坑、窑坑、滩地等低洼地排放污水，倾倒、存贮垃圾、粪便及其他污染物，或者以漫流方式排放、倾倒污水的；
> （十一）未将实验室、检验室、化验室废液按照国家和本市关于危险废物的有关规定单独收集，进行安全处置的。
> 有前款第（三）项、第（四）项、第（六）项、第（七）项、第（八）项、第（十）项、第（十一）项行为之一的，处二万元以上二十万元以下的罚款；有前款第（一）项、第（二）项、第（五）项、第（九）项行为之一的，处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。

[第 83 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L87)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上二十万元以下的罚款」、2 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount83 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset83 (fen : Nat) :
    (amount83 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount83 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount83, decide_eq_true_eq] <;> omega

example : (amount83 1 1999999, amount83 1 2000000, amount83 1 20000000, amount83 1 20000001) =
    (false, true, true, false) := by decide
example : (amount83 2 9999999, amount83 2 10000000, amount83 2 100000000, amount83 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十四条　违反本条例规定，生产含磷洗涤用品的，由市或者区生态环境部门责令停止违法行为，并处一万元以上十万元以下的罚款；销售含磷洗涤用品的，由市或者区市场监督管理部门责令停止违法行为，并处一千元以上一万元以下的罚款。

[第 84 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L121)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」、2 号「一千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount84 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset84 (fen : Nat) :
    (amount84 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount84 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount84, decide_eq_true_eq] <;> omega

example : (amount84 1 999999, amount84 1 1000000, amount84 1 10000000, amount84 1 10000001) =
    (false, true, true, false) := by decide
example : (amount84 2 99999, amount84 2 100000, amount84 2 1000000, amount84 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十五条　违反本条例规定，未按规定对排放的水污染物进行预处理的，由市或者区生态环境部门责令限期改正，并处一万元以上三万元以下的罚款。其中，未按照规定进行预处理，向污水集中处理设施排放不符合处理工艺要求的工业废水的，由市或者区生态环境部门责令改正或者责令限制生产、停产整治，并处十万元以上一百万元以下的罚款；情节严重的，报经有批准权的人民政府批准，责令停业、关闭。

[第 85 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L143)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下的罚款」、2 号「十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount85 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset85 (fen : Nat) :
    (amount85 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount85 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount85, decide_eq_true_eq] <;> omega

example : (amount85 1 999999, amount85 1 1000000, amount85 1 3000000, amount85 1 3000001) =
    (false, true, true, false) := by decide
example : (amount85 2 9999999, amount85 2 10000000, amount85 2 100000000, amount85 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十六条　违反本条例规定，向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物的，由水务部门责令停止违法行为，对个人处一千元以上一万元以下的罚款；对单位处一万元以上十万元以下的罚款。

[第 86 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L165)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下的罚款」、2 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount86 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset86 (fen : Nat) :
    (amount86 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount86 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount86, decide_eq_true_eq] <;> omega

example : (amount86 1 99999, amount86 1 100000, amount86 1 1000000, amount86 1 1000001) =
    (false, true, true, false) := by decide
example : (amount86 2 999999, amount86 2 1000000, amount86 2 10000000, amount86 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十七条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令停止违法行为，消除污染，并处一万元以上十万元以下的罚款：
> （一）用倾倒、堆放、直接填埋的方式对污泥进行处置；
> （二）未按照规划确定配套的污泥处理工艺、措施，或者污泥处置设施未正常运行。

[第 87 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L187)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount87 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset87 (fen : Nat) :
    (amount87 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount87, decide_eq_true_eq] <;> omega

example : (amount87 1 999999, amount87 1 1000000, amount87 1 10000000, amount87 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十八条　违反本条例规定，规模化畜禽养殖企业未采取有效措施，致使畜禽养殖废水、粪污渗漏、溢流、散落对环境造成污染的，由市或者区生态环境部门责令停止违法行为，并处一千元以上一万元以下的罚款。

[第 88 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L206)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount88 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset88 (fen : Nat) :
    (amount88 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount88, decide_eq_true_eq] <;> omega

example : (amount88 1 99999, amount88 1 100000, amount88 1 1000000, amount88 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第八十九条　违反本条例规定，有下列行为之一的，由市或者区生态环境部门责令改正；情节严重的，处二万元以上十万元以下的罚款：
> （一）企业事业单位和其他生产经营者未按照规定制定水污染事故的应急方案；
> （二）企业事业单位和其他生产经营者未按照规定建立事故状态下的水污染防治设施、储备相应的应急救援物资；
> （三）水污染事故发生后，造成事故的单位和个人未及时采取有关应急措施，做好事故的事后处置和事后恢复工作。

[第 89 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L223)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount89 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset89 (fen : Nat) :
    (amount89 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount89, decide_eq_true_eq] <;> omega

example : (amount89 1 1999999, amount89 1 2000000, amount89 1 10000000, amount89 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十一条　违反本条例规定，使用地下水或者自来水作为城市景观水体补水的，由市或者区水务部门责令停止违法行为，并处一万元以上三万元以下的罚款。

[第 91 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市水污染防治条例.lean#L243)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 999999, amount91 1 1000000, amount91 1 3000000, amount91 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市永定河保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5)

2025年11月28日通过，2026年1月1日起施行。

> 第五条　市、有关区人民政府负责统筹协调永定河保护工作，将永定河保护工作纳入国民经济和社会发展规划，所需费用列入本级财政预算，推进本行政区域内永定河保护工作。
>
> 永定河流域实行河湖长制，分级分段落实永定河保护责任。

[第 5 条 · 全文，建模范围见 rule · 查看 Lean 形式化](北京市永定河保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本模型只覆盖市、有关区人民政府纳入规划和列入预算的义务。
@[reducible]
def planningAndBudgetComply (includedInDevelopmentPlan includedInOwnBudget : Bool) : Prop :=
  includedInDevelopmentPlan = true ∧ includedInOwnBudget = true

theorem budgetRequiredDespitePlanning (includedInOwnBudget : Bool) :
    planningAndBudgetComply true includedInOwnBudget ↔ includedInOwnBudget = true := by
  simp [planningAndBudgetComply]

example : planningAndBudgetComply true true := by decide
example : ¬ planningAndBudgetComply true false := by decide
example : ¬ planningAndBudgetComply false true := by decide
```

</details>

> 第十五条　市生态环境部门会同有关部门编制全市生态环境分区管控方案，应当按照生态保护红线、环境质量底线、资源利用上线的要求，划定永定河流域范围内的生态环境管控单元，明确各管控单元的生态环境准入清单。
>
> 在流域内开展的各类开发建设活动，应当符合生态保护红线、环境质量底线、资源利用上线和生态环境准入清单的管控要求。

[第 15 条 · 全文，建模范围见 rule · 查看 Lean 形式化](北京市永定河保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 本模型只覆盖流域内开发建设活动的准入要求。
@[reducible]
def developmentComplies (redline qualityFloor resourceCeiling accessList : Bool) : Prop :=
  redline = true ∧ qualityFloor = true ∧ resourceCeiling = true ∧ accessList = true

theorem accessListRequired (accessList : Bool) :
    developmentComplies true true true accessList ↔ accessList = true := by
  simp [developmentComplies]

example : developmentComplies true true true true := by decide
example : ¬ developmentComplies true true true false := by decide
example : ¬ developmentComplies true false true true := by decide
```

</details>

### [北京市河湖保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363)

国家库镜像公布日 2025-05-30，施行日 2025-05-30。

> 第三十八条　违反本条例第十九条规定，由水行政主管部门责令停止违法行为，排除阻碍或者采取其他补救措施，有第（一）项规定行为的，处一万元以上五万元以下罚款；有其他项规定行为的，可以处五万元以下罚款，有违法所得的，没收违法所得。

[第 38 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount38 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset38 (fen : Nat) :
    (amount38 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount38, decide_eq_true_eq] <;> omega

example : (amount38 1 999999, amount38 1 1000000, amount38 1 5000000, amount38 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　违反本条例第二十条规定，未经水行政主管部门批准，擅自在河湖管理范围、保护范围内从事以下活动的，由水行政主管部门按照管辖权限责令停止违法行为，限期补办行政许可手续，并按以下规定予以处罚；逾期未能取得行政许可手续的，责令限期恢复原状，赔偿损失或者采取补救措施。逾期不恢复原状的，按程序依法强制清除，所需费用由当事人承担：
> （一）围河、挖筑鱼塘、挖坑开槽、勘探或者设立线杆、线塔、无线通信塔、标识，或者建设临时性建筑物、构筑物的，处一万元以上五万元以下的罚款；
> （二）设置固定停车场所的，处五万元以下的罚款；
> （三）修路，或者修建园林小品、管理房及其附属设施的，处一万元以上十万元以下的罚款；
> （四）取土、开采地下资源、进行考古发掘的，可以处一万元以上五万元以下的罚款；
> （五）河道改线、开挖人工湖泊的，处一万元以上五万元以下的罚款；
> （六）爆破、打井、挖窖、挖取沙土、堆放物料的，依照水、防洪、水污染防治、水土保持等法律、法规的有关规定进行处罚。

[第 39 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下的罚款」、2 号「一万元以上十万元以下的罚款」、3 号「一万元以上五万元以下的罚款」、4 号「一万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount39 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount39 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount39 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 999999, amount39 1 1000000, amount39 1 5000000, amount39 1 5000001) =
    (false, true, true, false) := by decide
example : (amount39 2 999999, amount39 2 1000000, amount39 2 10000000, amount39 2 10000001) =
    (false, true, true, false) := by decide
example : (amount39 3 999999, amount39 3 1000000, amount39 3 5000000, amount39 3 5000001) =
    (false, true, true, false) := by decide
example : (amount39 4 999999, amount39 4 1000000, amount39 4 5000000, amount39 4 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十条　违反本条例第二十一条规定，建设单位的工程建设方案未经水行政主管部门同意擅自开工的，由水行政主管部门责令停止违法行为，限期补办有关手续；逾期不补办或者补办未被批准的，责令限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。
> 建设单位未按照经批准的工程建设方案修建工程设施，影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪，但尚可采取补救措施的，责令限期采取补救措施；逾期不采取补救措施或者未达到要求的，由水行政主管部门责令停止违法行为，限期拆除违法建筑物、构筑物，恢复原状；逾期不拆除、不恢复原状的，强制拆除，所需费用由违法单位或者个人负担，并处一万元以上十万元以下的罚款。

[第 40 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」、2 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount40 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 999999, amount40 1 1000000, amount40 1 10000000, amount40 1 10000001) =
    (false, true, true, false) := by decide
example : (amount40 2 999999, amount40 2 1000000, amount40 2 10000000, amount40 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十一条　违反本条例第二十三条规定，非河湖工程及相关设施不符合河湖保护管理标准规范，且产权单位或者管理单位未按规定及时改正的，由水行政主管部门按照管辖权限责令限期改正或者采取补救措施，可以处一万元以上十万元以下的罚款。

[第 41 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L89)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 999999, amount41 1 1000000, amount41 1 10000000, amount41 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十二条　违反本条例第二十四条规定，毁坏或者拆除保护名录中的河道、水域和水工建筑物、构筑物、遗址的，由水行政主管部门按照管辖权限责令其停止违法行为，限期恢复原状，处十万元以上五十万元以下的罚款。

[第 42 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L106)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上五十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount42 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset42 (fen : Nat) :
    (amount42 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  all_goals simp only [amount42, decide_eq_true_eq] <;> omega

example : (amount42 1 9999999, amount42 1 10000000, amount42 1 50000000, amount42 1 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十三条　违反本条例第二十八条第一款规定，未经水行政主管部门批准，擅自在河湖管理范围内新建、改建或者扩大排水口的，由水行政主管部门按照管辖权限责令停止违法行为，限期恢复原状，处五万元以上十万元以下的罚款。

[第 43 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L123)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 4999999, amount43 1 5000000, amount43 1 10000000, amount43 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十四条　违反本条例第三十一条第一款规定，开展水上旅游项目或者其他利用活动时使用以柴油、汽油为动力的游船的，由水行政主管部门按照管辖权限责令停止违法行为，限期改正，处八千元以上八万元以下的罚款；造成损失的，依法赔偿损失或者采取补救措施。
> 违反本条例第三十一条第二款规定，未经批准擅自进行开发利用活动的，由水行政主管部门按照管辖权限责令停止违法行为，限期改正，处二万元以上十万元以下的罚款。

[第 44 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市河湖保护管理条例.lean#L140)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「八千元以上八万元以下的罚款」、2 号「二万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (8000 * 100 ≤ fen ∧ fen ≤ 80000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 800000 ≤ fen ∧ fen - 800000 ≤ 7200000) ∧
    (amount44 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 799999, amount44 1 800000, amount44 1 8000000, amount44 1 8000001) =
    (false, true, true, false) := by decide
example : (amount44 2 1999999, amount44 2 2000000, amount44 2 10000000, amount44 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市法律援助条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd)

2008年12月19日通过，2009年3月1日起施行。

> 第二十六条
> 由人民法院指定辩护的案件，人民法院应当在开庭10日前将指定辩护通知书和起诉书副本或者判决书副本送交其所在地的法律援助机构。
>
> 法律援助机构应当及时将与案件有关的材料转交法律援助服务机构，并在人民法院开庭3日前，将确定的承办人员名单告知作出指定的人民法院。

[第 26 条 · 第一款送交材料、第二款通知名单的期限 · 查看 Lean 形式化](北京市法律援助条例.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def meetsDesignatedDefenseDeadlines (courtDaysBefore noticeDaysBefore : Nat) : Prop :=
  10 ≤ courtDaysBefore ∧ 3 ≤ noticeDaysBefore

theorem bothDeadlinesRequired (courtDaysBefore noticeDaysBefore : Nat) :
    meetsDesignatedDefenseDeadlines courtDaysBefore noticeDaysBefore ↔
      10 ≤ courtDaysBefore ∧ 3 ≤ noticeDaysBefore := Iff.rfl

example : meetsDesignatedDefenseDeadlines 10 3 := by
  simp [meetsDesignatedDefenseDeadlines]
example : ¬ meetsDesignatedDefenseDeadlines 9 3 := by
  simp [meetsDesignatedDefenseDeadlines]
example : ¬ meetsDesignatedDefenseDeadlines 10 2 := by
  simp [meetsDesignatedDefenseDeadlines]

/-
第二十七条
法律援助机构提供法律援助的诉讼案件，受援人向人民法院提起诉讼的，人民法院应当缓收诉讼费。

人民法院判决受援人胜诉的，诉讼费应当由对方当事人负担；判决受援人败诉的，人民法院根据受援人的经济状况决定减收、免收诉讼费。

建模范围：第二款。
-/
inductive RecipientJudgment where
  | wins | loses

inductive LitigationFeeDisposition where
  | paidByOtherParty | courtDecidesReductionOrWaiver
  deriving DecidableEq

def litigationFeeDisposition : RecipientJudgment → LitigationFeeDisposition
  | .wins => .paidByOtherParty
  | .loses => .courtDecidesReductionOrWaiver

theorem otherPartyPaysIffRecipientWins (judgment : RecipientJudgment) :
    litigationFeeDisposition judgment = .paidByOtherParty ↔ judgment = .wins := by
  cases judgment <;> simp [litigationFeeDisposition]

example : litigationFeeDisposition .wins = .paidByOtherParty := rfl
example : litigationFeeDisposition .loses ≠ .paidByOtherParty := by decide

/-
第二十九条 有下列情形之一的，法律援助机构可以先行提供法律援助：

（一）不及时提供法律援助可能使当事人面临重大人身或者财产危险的；

（二）不及时提供法律援助可能会造成不良社会影响的；

（三）有其他紧急或者特殊情形的。

法律援助机构发现先行提供法律援助的受援人不符合本条例规定的法律援助条件，应当终止法律援助。因先行提供法律援助而发生的费用，由受援人承担。

建模范围：全条。
-/
def permitsEarlyAid (majorRisk socialImpact otherUrgentOrSpecial : Bool) : Bool :=
  majorRisk || socialImpact || otherUrgentOrSpecial

def requiresTerminationOfEarlyAid (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

def recipientBearsEarlyAidCosts (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

theorem discoveredIneligibilityAfterEarlyAid (ineligibilityFound : Bool) :
    requiresTerminationOfEarlyAid true ineligibilityFound = true ∧
      recipientBearsEarlyAidCosts true ineligibilityFound = true ↔
        ineligibilityFound = true := by
  cases ineligibilityFound <;> decide

example : permitsEarlyAid false true false = true := rfl
example : permitsEarlyAid false false false = false := rfl
example : requiresTerminationOfEarlyAid true true = true := rfl
example : requiresTerminationOfEarlyAid true false = false := rfl

/-
第三十条
发现下列情形之一的，法律援助人员应当向作出提供法律援助决定的法律援助机构报告，法律援助机构经审查核实，应当终止法律援助：

（一）以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；

（二）受援人的经济状况发生变化，不再符合法律援助条件的；

（三）案件终止审理或者已被撤销的；

（四）受援人另行委托律师或者其他代理人的；

（五）受援人要求终止法律援助的；

（六）受援人违反法律援助协议，使协议难以继续履行的。

建模范围：全条。
-/
structure TerminationGrounds where
  improperMeans : Bool
  financialChangeAndIneligible : Bool
  proceedingsEndedOrRevoked : Bool
  retainedAnotherRepresentative : Bool
  recipientRequestedTermination : Bool
  agreementBreachImpairsPerformance : Bool

def requiresAidReport (grounds : TerminationGrounds) : Bool :=
  grounds.improperMeans || grounds.financialChangeAndIneligible ||
    grounds.proceedingsEndedOrRevoked || grounds.retainedAnotherRepresentative ||
    grounds.recipientRequestedTermination || grounds.agreementBreachImpairsPerformance

def requiresAidTermination (grounds : TerminationGrounds) (verified : Bool) : Bool :=
  requiresAidReport grounds && verified

theorem verificationNeededForTermination (grounds : TerminationGrounds) :
    requiresAidTermination grounds false = false := by
  simp [requiresAidTermination]

example : requiresAidTermination ⟨false, false, false, false, true, false⟩ true = true := rfl
example : requiresAidTermination ⟨false, false, false, false, true, false⟩ false = false := rfl
example : requiresAidTermination ⟨false, false, false, false, false, false⟩ true = false := rfl
```

</details>

> 第二十七条
> 法律援助机构提供法律援助的诉讼案件，受援人向人民法院提起诉讼的，人民法院应当缓收诉讼费。
>
> 人民法院判决受援人胜诉的，诉讼费应当由对方当事人负担；判决受援人败诉的，人民法院根据受援人的经济状况决定减收、免收诉讼费。

[第 27 条 · 第二款 · 查看 Lean 形式化](北京市法律援助条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
inductive RecipientJudgment where
  | wins | loses

inductive LitigationFeeDisposition where
  | paidByOtherParty | courtDecidesReductionOrWaiver
  deriving DecidableEq

def litigationFeeDisposition : RecipientJudgment → LitigationFeeDisposition
  | .wins => .paidByOtherParty
  | .loses => .courtDecidesReductionOrWaiver

theorem otherPartyPaysIffRecipientWins (judgment : RecipientJudgment) :
    litigationFeeDisposition judgment = .paidByOtherParty ↔ judgment = .wins := by
  cases judgment <;> simp [litigationFeeDisposition]

example : litigationFeeDisposition .wins = .paidByOtherParty := rfl
example : litigationFeeDisposition .loses ≠ .paidByOtherParty := by decide

/-
第二十九条 有下列情形之一的，法律援助机构可以先行提供法律援助：

（一）不及时提供法律援助可能使当事人面临重大人身或者财产危险的；

（二）不及时提供法律援助可能会造成不良社会影响的；

（三）有其他紧急或者特殊情形的。

法律援助机构发现先行提供法律援助的受援人不符合本条例规定的法律援助条件，应当终止法律援助。因先行提供法律援助而发生的费用，由受援人承担。

建模范围：全条。
-/
def permitsEarlyAid (majorRisk socialImpact otherUrgentOrSpecial : Bool) : Bool :=
  majorRisk || socialImpact || otherUrgentOrSpecial

def requiresTerminationOfEarlyAid (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

def recipientBearsEarlyAidCosts (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

theorem discoveredIneligibilityAfterEarlyAid (ineligibilityFound : Bool) :
    requiresTerminationOfEarlyAid true ineligibilityFound = true ∧
      recipientBearsEarlyAidCosts true ineligibilityFound = true ↔
        ineligibilityFound = true := by
  cases ineligibilityFound <;> decide

example : permitsEarlyAid false true false = true := rfl
example : permitsEarlyAid false false false = false := rfl
example : requiresTerminationOfEarlyAid true true = true := rfl
example : requiresTerminationOfEarlyAid true false = false := rfl

/-
第三十条
发现下列情形之一的，法律援助人员应当向作出提供法律援助决定的法律援助机构报告，法律援助机构经审查核实，应当终止法律援助：

（一）以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；

（二）受援人的经济状况发生变化，不再符合法律援助条件的；

（三）案件终止审理或者已被撤销的；

（四）受援人另行委托律师或者其他代理人的；

（五）受援人要求终止法律援助的；

（六）受援人违反法律援助协议，使协议难以继续履行的。

建模范围：全条。
-/
structure TerminationGrounds where
  improperMeans : Bool
  financialChangeAndIneligible : Bool
  proceedingsEndedOrRevoked : Bool
  retainedAnotherRepresentative : Bool
  recipientRequestedTermination : Bool
  agreementBreachImpairsPerformance : Bool

def requiresAidReport (grounds : TerminationGrounds) : Bool :=
  grounds.improperMeans || grounds.financialChangeAndIneligible ||
    grounds.proceedingsEndedOrRevoked || grounds.retainedAnotherRepresentative ||
    grounds.recipientRequestedTermination || grounds.agreementBreachImpairsPerformance

def requiresAidTermination (grounds : TerminationGrounds) (verified : Bool) : Bool :=
  requiresAidReport grounds && verified

theorem verificationNeededForTermination (grounds : TerminationGrounds) :
    requiresAidTermination grounds false = false := by
  simp [requiresAidTermination]

example : requiresAidTermination ⟨false, false, false, false, true, false⟩ true = true := rfl
example : requiresAidTermination ⟨false, false, false, false, true, false⟩ false = false := rfl
example : requiresAidTermination ⟨false, false, false, false, false, false⟩ true = false := rfl
```

</details>

> 第二十九条 有下列情形之一的，法律援助机构可以先行提供法律援助：
>
> （一）不及时提供法律援助可能使当事人面临重大人身或者财产危险的；
>
> （二）不及时提供法律援助可能会造成不良社会影响的；
>
> （三）有其他紧急或者特殊情形的。
>
> 法律援助机构发现先行提供法律援助的受援人不符合本条例规定的法律援助条件，应当终止法律援助。因先行提供法律援助而发生的费用，由受援人承担。

[第 29 条 · 全条 · 查看 Lean 形式化](北京市法律援助条例.lean#L58)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
def permitsEarlyAid (majorRisk socialImpact otherUrgentOrSpecial : Bool) : Bool :=
  majorRisk || socialImpact || otherUrgentOrSpecial

def requiresTerminationOfEarlyAid (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

def recipientBearsEarlyAidCosts (alreadyProvided ineligibilityFound : Bool) : Bool :=
  alreadyProvided && ineligibilityFound

theorem discoveredIneligibilityAfterEarlyAid (ineligibilityFound : Bool) :
    requiresTerminationOfEarlyAid true ineligibilityFound = true ∧
      recipientBearsEarlyAidCosts true ineligibilityFound = true ↔
        ineligibilityFound = true := by
  cases ineligibilityFound <;> decide

example : permitsEarlyAid false true false = true := rfl
example : permitsEarlyAid false false false = false := rfl
example : requiresTerminationOfEarlyAid true true = true := rfl
example : requiresTerminationOfEarlyAid true false = false := rfl

/-
第三十条
发现下列情形之一的，法律援助人员应当向作出提供法律援助决定的法律援助机构报告，法律援助机构经审查核实，应当终止法律援助：

（一）以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；

（二）受援人的经济状况发生变化，不再符合法律援助条件的；

（三）案件终止审理或者已被撤销的；

（四）受援人另行委托律师或者其他代理人的；

（五）受援人要求终止法律援助的；

（六）受援人违反法律援助协议，使协议难以继续履行的。

建模范围：全条。
-/
structure TerminationGrounds where
  improperMeans : Bool
  financialChangeAndIneligible : Bool
  proceedingsEndedOrRevoked : Bool
  retainedAnotherRepresentative : Bool
  recipientRequestedTermination : Bool
  agreementBreachImpairsPerformance : Bool

def requiresAidReport (grounds : TerminationGrounds) : Bool :=
  grounds.improperMeans || grounds.financialChangeAndIneligible ||
    grounds.proceedingsEndedOrRevoked || grounds.retainedAnotherRepresentative ||
    grounds.recipientRequestedTermination || grounds.agreementBreachImpairsPerformance

def requiresAidTermination (grounds : TerminationGrounds) (verified : Bool) : Bool :=
  requiresAidReport grounds && verified

theorem verificationNeededForTermination (grounds : TerminationGrounds) :
    requiresAidTermination grounds false = false := by
  simp [requiresAidTermination]

example : requiresAidTermination ⟨false, false, false, false, true, false⟩ true = true := rfl
example : requiresAidTermination ⟨false, false, false, false, true, false⟩ false = false := rfl
example : requiresAidTermination ⟨false, false, false, false, false, false⟩ true = false := rfl
```

</details>

> 第三十条
> 发现下列情形之一的，法律援助人员应当向作出提供法律援助决定的法律援助机构报告，法律援助机构经审查核实，应当终止法律援助：
>
> （一）以欺骗、隐瞒事实或者其他不正当手段获得法律援助的；
>
> （二）受援人的经济状况发生变化，不再符合法律援助条件的；
>
> （三）案件终止审理或者已被撤销的；
>
> （四）受援人另行委托律师或者其他代理人的；
>
> （五）受援人要求终止法律援助的；
>
> （六）受援人违反法律援助协议，使协议难以继续履行的。

[第 30 条 · 全条 · 查看 Lean 形式化](北京市法律援助条例.lean#L91)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
structure TerminationGrounds where
  improperMeans : Bool
  financialChangeAndIneligible : Bool
  proceedingsEndedOrRevoked : Bool
  retainedAnotherRepresentative : Bool
  recipientRequestedTermination : Bool
  agreementBreachImpairsPerformance : Bool

def requiresAidReport (grounds : TerminationGrounds) : Bool :=
  grounds.improperMeans || grounds.financialChangeAndIneligible ||
    grounds.proceedingsEndedOrRevoked || grounds.retainedAnotherRepresentative ||
    grounds.recipientRequestedTermination || grounds.agreementBreachImpairsPerformance

def requiresAidTermination (grounds : TerminationGrounds) (verified : Bool) : Bool :=
  requiresAidReport grounds && verified

theorem verificationNeededForTermination (grounds : TerminationGrounds) :
    requiresAidTermination grounds false = false := by
  simp [requiresAidTermination]

example : requiresAidTermination ⟨false, false, false, false, true, false⟩ true = true := rfl
example : requiresAidTermination ⟨false, false, false, false, true, false⟩ false = false := rfl
example : requiresAidTermination ⟨false, false, false, false, false, false⟩ true = false := rfl
```

</details>

### [北京市测绘条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce)

2003年10月17日通过。

> 第二十六条
> 在本市从事测绘活动的专业技术人员应当具备国家规定的相应执业资格条件。
>
> 测绘人员进行测绘活动时，应当持有国家统一制作的测绘作业证件。市测绘行政主管部门负责本市测绘作业证件的审核、发放和监督管理。
>
> 测绘单位需要进入机关、团体、企业事业单位进行测绘活动的，应当提前5日书面告知有关单位。有关单位和个人应当协助和配合测绘人员依法进行测绘活动。

[第 26 条 · 全文 · 查看 Lean 形式化](北京市测绘条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断第三款中测绘单位进入所列单位时对有关单位的提前书面告知义务。
@[reducible]
def entryNoticeMeetsArticle (daysBeforeEntry : Nat) (isWritten : Bool) : Prop :=
  5 ≤ daysBeforeEntry ∧ isWritten = true

theorem writtenNoticeRequiresFiveDays (days : Nat) :
    entryNoticeMeetsArticle days true ↔ 5 ≤ days := by
  simp [entryNoticeMeetsArticle]

example : entryNoticeMeetsArticle 5 true := by decide
example : ¬ entryNoticeMeetsArticle 4 true := by decide
example : ¬ entryNoticeMeetsArticle 5 false := by decide
```

</details>

> 第三十二条
> 使用财政资金的测绘项目，批准立项前有关部门应当征求市测绘行政主管部门的意见，有适宜测绘成果的，应当充分利用已有的测绘成果，避免重复测绘。

[第 32 条 · 全文 · 查看 Lean 形式化](北京市测绘条例.lean#L33)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于使用财政资金的测绘项目。已有成果是否适宜由调用方核实。
@[reducible]
def fundedProjectMeetsArticle (consultedBeforeApproval suitable fullyReused : Bool) : Prop :=
  consultedBeforeApproval = true ∧ (suitable = true → fullyReused = true)

theorem suitableResultsRequireReuse (consulted reused : Bool) :
    fundedProjectMeetsArticle consulted true reused ↔ consulted = true ∧ reused = true := by
  simp [fundedProjectMeetsArticle]

example : fundedProjectMeetsArticle true true true := by decide
example : ¬ fundedProjectMeetsArticle true true false := by decide
example : fundedProjectMeetsArticle true false false := by decide
example : ¬ fundedProjectMeetsArticle false false false := by decide
```

</details>

### [北京市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66)

国家库镜像公布日 2025-03-26，施行日 2025-05-01。

> 第八十五条　规划和自然资源、住房城乡建设、消防监管部门应当优化消防审批协同机制。
> 住房城乡建设部门应当将经规划和自然资源部门审查合格的特殊建设工程消防设计文件及审查意见，以及涉及消防的建设工程竣工图纸，作为消防验收、备案和抽查的依据，按照图纸验收；消防监管部门应当将住房城乡建设部门的消防验收结果作为公众聚集场所投入使用、营业前消防安全检查的依据，不再检查消防验收内容。城市更新中既有建筑改造工程的消防设计审查验收，按照本市有关规定执行。
> 住房城乡建设部门办理消防验收可以会同消防监管部门同步实施公众聚集场所投入使用、营业前消防安全检查。具体办法由市住房城乡建设、消防监管部门制定。
> 消防设计审查，消防验收、备案和抽查，公众聚集场所投入使用、营业前消防安全检查，应当自受理之日起七个工作日内告知办理结果。

[第 85 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市消防条例.lean#L213)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理之日起七个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft85 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (7 - (elapsed : Int))
  | _, _ => none

theorem notOverdue85 (elapsed : Nat) :
    ((∃ r : Int, daysLeft85 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 7) := by
  all_goals simp [daysLeft85] <;> omega

example : (daysLeft85 1 true 6, daysLeft85 1 true 7, daysLeft85 1 true 8, daysLeft85 1 false 7) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第九十二条　单位消防控制室的值班人员有擅离职守等违反国家和本市消防控制室操作规程行为，或者单位未对本单位消防设备操作控制人员、专职和兼职防火人员等重点岗位的人员进行专项培训的，责令改正，可以处五百元以上五千元以下罚款。

[第 92 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市消防条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 49999, amount92 1 50000, amount92 1 500000, amount92 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十三条　住宅区的物业服务企业或者其他管理人违反本条例规定有下列行为之一的，责令改正，处五千元以上五万元以下罚款：
> （一）未按照规定对管理区域内的共用消防设施、器材进行维护管理，造成消防设施、器材不能保持完好有效；
> （二）划定和设置停车泊位及设施占用、堵塞消防车通道。
> 住宅区的物业服务企业或者其他管理人对占用、堵塞、封闭疏散通道、安全出口的行为未进行劝阻，或者未按照规定报告的，责令改正，处五百元以上一千元以下罚款。
> 住宅区的物业服务企业对占用、堵塞、封闭消防车通道的行为未进行劝阻，或者未按照规定报告的，由住房城乡建设部门按照本市物业管理的有关规定作出处罚。

[第 93 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市消防条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下罚款」、2 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount93 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 499999, amount93 1 500000, amount93 1 5000000, amount93 1 5000001) =
    (false, true, true, false) := by decide
example : (amount93 2 49999, amount93 2 50000, amount93 2 100000, amount93 2 100001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十四条　建设工程的施工单位违反本条例规定，有下列行为之一的，责令改正，处警告或者二千元以上二万元以下罚款，对单位直接负责的主管人员和其他直接责任人员可以并处二百元以上二千元以下罚款：
> （一）施工暂设和安全网、围网、施工保温材料不符合消防安全规范或者使用易燃、可燃材料；
> （二）违反消防安全管理规定存放、保管、使用施工材料；
> （三）在建设工程内设置宿舍；
> （四）未设置临时消防车通道或者有在临时消防车通道上堆物、堆料等挤占临时消防车通道情形；
> （五）未按照规定配置消防器材或者设置临时消防给水系统；
> （六）使用不符合产品质量标准的临时用电设备和电线。

[第 94 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市消防条例.lean#L56)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上二万元以下罚款」、2 号「二百元以上二千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (200 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount94 2 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 180000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 199999, amount94 1 200000, amount94 1 2000000, amount94 1 2000001) =
    (false, true, true, false) := by decide
example : (amount94 2 19999, amount94 2 20000, amount94 2 200000, amount94 2 200001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十五条　人员密集场所的经营管理人未在使用天然气、液化石油气的场所安装浓度检测报警装置的，由城市管理综合执法部门责令改正，可以处一万元以上三万元以下罚款。

[第 95 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市消防条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 999999, amount95 1 1000000, amount95 1 3000000, amount95 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十六条　违反本条例规定，有下列行为之一的，责令改正，可以处一万元以上三万元以下罚款：
> （一）高层建筑、人防工程和普通地下室的管理使用人维修消防设施未采取有效替代措施；
> （二）占用人防工程和普通地下室安全出口外的人员疏散场地；
> （三）在人防工程和普通地下室内使用液化石油气；
> （四）对共用的消防场地和设施，未明确统一的管理责任人；
> （五）高层建筑未按规定进行带水运行测试；
> （六）大型商业综合体商户经营区域和布局违反平面布置、防火分区、安全疏散等消防安全要求；
> （七）违规占用医疗机构和养老、康复、托管等服务机构避难间。
> 在高层建筑、人防工程和普通地下室内生产、经营、储存易燃易爆危险品的，依法采取本条例规定的临时查封、扣押等措施，处五千元以上五万元以下罚款。

[第 96 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市消防条例.lean#L101)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount96 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset96 (fen : Nat) :
    (amount96 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount96 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount96, decide_eq_true_eq] <;> omega

example : (amount96 1 999999, amount96 1 1000000, amount96 1 3000000, amount96 1 3000001) =
    (false, true, true, false) := by decide
example : (amount96 2 499999, amount96 2 500000, amount96 2 5000000, amount96 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十七条　违反本条例规定停放电动自行车、为电动自行车充电，或者携带电动自行车、充电电池进入电梯轿厢的，责令改正；拒不改正的，对单位处二千元以上一万元以下罚款；对个人处五百元以上一千元以下罚款。

[第 97 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市消防条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上一万元以下罚款」、2 号「五百元以上一千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount97 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 50000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 199999, amount97 1 200000, amount97 1 1000000, amount97 1 1000001) =
    (false, true, true, false) := by decide
example : (amount97 2 49999, amount97 2 50000, amount97 2 100000, amount97 2 100001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十八条　不可移动文物、历史建筑的管理使用人违反本条例规定，有下列行为之一的，责令改正，处五千元以上五万元以下罚款：
> （一）未按照消防安全规定设置禁止烟火标志；
> （二）在宗教场所进行点灯、烧纸、焚香等宗教活动，未采取有效防火措施；
> （三）在保护范围内存放易燃可燃物品；
> （四）未按照消防安全规定安装避雷设施、设置消防通道和消防供水。

[第 98 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市消防条例.lean#L153)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 499999, amount98 1 500000, amount98 1 5000000, amount98 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十九条　食品生产加工、餐饮服务企业和有食堂的单位未按照有关规定对集烟罩、排油烟管道等集排油烟设施进行清洗的，责令改正，可以处一千元以上五千元以下罚款；造成火灾的，处一万元以上三万元以下罚款。

[第 99 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市消防条例.lean#L174)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上五千元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount99 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 99999, amount99 1 100000, amount99 1 500000, amount99 1 500001) =
    (false, true, true, false) := by decide
example : (amount99 2 999999, amount99 2 1000000, amount99 2 3000000, amount99 2 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百条　消防技术服务机构未制定管理制度和服务质量规范，或者未通过信息管理系统真实、准确、完整记录服务情况的，责令改正，处二千元以上一万元以下罚款。

[第 100 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市消防条例.lean#L196)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 199999, amount100 1 200000, amount100 1 1000000, amount100 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市湿地保护条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f)

国家库镜像公布日 2019-07-26，施行日 2019-07-26。

> 第三十九条　违反本条例第二十条第二款规定，损毁、涂改、擅自移动湿地保护标志的，由湿地保护管理部门责令限期改正，可以处500元以上5000元以下罚款。

[第 39 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市湿地保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「500元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 49999, amount39 1 50000, amount39 1 500000, amount39 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十三条　违反本条例第三十一条第一项规定的，由湿地保护管理部门责令改正或者恢复原状，处500元以上5000元以下罚款。
> 违反本条例第三十一条第二项至第七项规定的，由湿地保护管理部门责令改正或者恢复原状，处5000元以上5万元以下罚款；造成严重后果的，处5万元以上50万元以下罚款。

[第 43 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市湿地保护条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「500元以上5000元以下罚款」、2 号「5000元以上5万元以下罚款」、3 号「5万元以上50万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount43 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 3 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset43 (fen : Nat) :
    (amount43 1 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount43 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount43 3 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount43, decide_eq_true_eq] <;> omega

example : (amount43 1 49999, amount43 1 50000, amount43 1 500000, amount43 1 500001) =
    (false, true, true, false) := by decide
example : (amount43 2 499999, amount43 2 500000, amount43 2 5000000, amount43 2 5000001) =
    (false, true, true, false) := by decide
example : (amount43 3 4999999, amount43 3 5000000, amount43 3 50000000, amount43 3 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市烟花爆竹安全管理规定](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983)

国家库镜像公布日 2017-12-01，施行日 2017-12-01。

> 第二十一条　违反本规定，有下列情形之一的，由公安部门责令改正，收缴其烟花爆竹，对单位处1000元以上5000元以下罚款，对个人处100元以上200元以下罚款；情节严重的，对单位处5000元以上3万元以下罚款，对个人处200元以上500元以下罚款：
> （一）违反第十二条第二款规定，携带、燃放的烟花爆竹不符合本市公布的规格和品种的；
> （二）违反第十三条第一款规定，在禁止燃放烟花爆竹的地点燃放的；
> （三）违反第十四条第一款、第二款规定，在禁止燃放烟花爆竹的区域燃放的；
> （四）违反第十四条第三款规定，在限制燃放烟花爆竹的区域内不按照规定燃放时间燃放的；
> （五）违反第十五条规定，在空气重污染橙色或者红色预警期间燃放的；
> （六）违反第十九条第一款规定，燃放、存放烟花爆竹的。

[第 21 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市烟花爆竹安全管理规定.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1000元以上5000元以下罚款」、2 号「100元以上200元以下罚款」、3 号「5000元以上3万元以下罚款」、4 号「200元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount21 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (100 * 100 ≤ fen ∧ fen ≤ 200 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 4 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset21 (fen : Nat) :
    (amount21 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount21 2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 10000) ∧
    (amount21 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) ∧
    (amount21 4 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount21, decide_eq_true_eq] <;> omega

example : (amount21 1 99999, amount21 1 100000, amount21 1 500000, amount21 1 500001) =
    (false, true, true, false) := by decide
example : (amount21 2 9999, amount21 2 10000, amount21 2 20000, amount21 2 20001) =
    (false, true, true, false) := by decide
example : (amount21 3 499999, amount21 3 500000, amount21 3 3000000, amount21 3 3000001) =
    (false, true, true, false) := by decide
example : (amount21 4 19999, amount21 4 20000, amount21 4 50000, amount21 4 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第二十二条　违反第十七条第二款规定，烟花爆竹销售单位和临时销售网点采购、销售的烟花爆竹不符合本市规定的品种和规格的，由工商行政管理部门没收违法收入，收缴烟花爆竹，并可以处1万元以上10万元以下罚款；由有关行政主管部门吊销销售许可证。

[第 22 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市烟花爆竹安全管理规定.lean#L49)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 999999, amount22 1 1000000, amount22 1 10000000, amount22 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市燃气管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4)

国家库镜像公布日 2020-09-25，施行日 2021-01-01。

> 第十六条　在本市行政区域内从事燃气经营活动的，应当取得区城市管理部门颁发的燃气经营许可证。
> 取得燃气经营许可证应当具备下列条件：
> （一）经依法登记的企业，并符合燃气发展规划的要求；
> （二）有稳定和符合国家标准的燃气气源，并建立燃气气质检测制度；
> （三）经营场所、燃气设施符合国家和本市的有关规定；场站内安装公共图像视频信息系统，并与有关部门联网，保持系统正常运行；
> （四）企业的主要负责人、安全生产管理人员以及运行、维护和抢修人员经专业培训并考核合格；
> （五）具有与业务规模相适应的偿债和抗风险能力；
> （六）有完善的经营管理体系和安全管理制度；
> （七）有健全的燃气应急预案，具有与供气规模相适应的抢险能力；
> （八）有安全评价机构出具的安全评价报告，并达到安全运行的要求；
> （九）从事瓶装液化石油气供应经营活动的企业应当建立气瓶档案管理制度，其中从事充装作业的企业还应当建立气瓶充装质量保证体系，并具有残液回收处置措施。
> 区城市管理部门应当自受理燃气经营许可申请之日起十二个工作日内作出行政许可决定。
> 燃气供应企业应当按照燃气经营许可决定的要求从事经营活动。

[第 16 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市燃气管理条例.lean#L225)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理燃气经营许可申请之日起十二个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft16 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (12 - (elapsed : Int))
  | _, _ => none

theorem notOverdue16 (elapsed : Nat) :
    ((∃ r : Int, daysLeft16 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 12) := by
  all_goals simp [daysLeft16] <;> omega

example : (daysLeft16 1 true 11, daysLeft16 1 true 12, daysLeft16 1 true 13, daysLeft16 1 false 12) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第三十六条　任何单位和个人不得侵占、毁损，擅自拆除、改装、安装或者移动燃气设施。
> 燃气供应企业对燃气门站、储配站、区域性调压站、燃气供应站、市政燃气管道等燃气设施进行拆除、改造、迁移的，应当到区城市管理部门办理燃气设施改动行政许可手续。
> 燃气供应企业改动燃气设施，应当符合下列条件：
> （一）有改动燃气设施的申请报告；
> （二）改动后的燃气设施符合燃气发展规划、安全等有关规定；
> （三）有安全施工的组织、设计和实施方案；
> （四）有安全防护及不影响燃气用户安全、正常用气的措施；
> （五）法律、法规和规章规定的其他条件。
> 区城市管理部门应当自受理燃气设施改动申请之日起十二个工作日内，依照法定程序作出行政许可决定。
> 燃气供应企业应当按照行政许可决定的要求实施作业。

[第 36 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市燃气管理条例.lean#L255)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自受理燃气设施改动申请之日起十二个工作日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft36 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, true => some (12 - (elapsed : Int))
  | _, _ => none

theorem notOverdue36 (elapsed : Nat) :
    ((∃ r : Int, daysLeft36 1 true elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 12) := by
  all_goals simp [daysLeft36] <;> omega

example : (daysLeft36 1 true 11, daysLeft36 1 true 12, daysLeft36 1 true 13, daysLeft36 1 false 12) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十五条　违反本条例第十六条第一款规定，未取得燃气经营许可从事燃气经营活动的，由城市管理综合执法部门责令停止违法行为，处五万元以上五十万元以下罚款；有违法所得的，没收违法所得。
> 违反本条例第十六条第二款、第四款规定，燃气供应企业不符合燃气经营许可条件要求，或者不按照燃气经营许可决定的要求从事燃气经营活动的，由城市管理综合执法部门责令限期改正，处三万元以上二十万元以下罚款，有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。

[第 55 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」、2 号「三万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount55 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 17000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 4999999, amount55 1 5000000, amount55 1 50000000, amount55 1 50000001) =
    (false, true, true, false) := by decide
example : (amount55 2 2999999, amount55 2 3000000, amount55 2 20000000, amount55 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十七条　燃气供应企业违反本条例第二十条，第二十一条第一款，第二十二条，第二十三条，第二十四条，第二十五条第一款和第二款，第二十六条第一款第（一）项、第（四）项至第（六）项，第三十一条规定的，由城市管理综合执法部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。
> 违反本条例第二十六条第一款第（二）项规定，未对使用的气瓶进行维护、保养，或者未按照规定将气瓶送检验机构进行检验的，由市场监督管理部门责令限期改正；逾期未改正的，责令停止使用，处一万元以上十万元以下罚款。
> 违反本条例第二十六条第一款第（三）项规定，充装非自有产权气瓶的，由市场监督管理部门责令改正，处一万元以上三万元以下罚款；情节严重的，暂停充装，直至吊销其充装许可证；使用未经检验、检验不合格或者已经报废的气瓶的，由市场监督管理部门责令停止使用，处三万元以上三十万元以下罚款。

[第 57 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「一万元以上三万元以下罚款」、4 号「三万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 4 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount57 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount57 3 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount57 4 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 1999999, amount57 1 2000000, amount57 1 10000000, amount57 1 10000001) =
    (false, true, true, false) := by decide
example : (amount57 2 999999, amount57 2 1000000, amount57 2 10000000, amount57 2 10000001) =
    (false, true, true, false) := by decide
example : (amount57 3 999999, amount57 3 1000000, amount57 3 3000000, amount57 3 3000001) =
    (false, true, true, false) := by decide
example : (amount57 4 2999999, amount57 4 3000000, amount57 4 30000000, amount57 4 30000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　违反本条例第二十七条第一款规定，未安装、使用符合要求的燃气燃烧器具及其连接管、燃气泄漏报警装置的，由城市管理综合执法部门责令限期改正；逾期不改正的，对非居民用户处二万元以上十万元以下罚款。

[第 59 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L68)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 1999999, amount59 1 2000000, amount59 1 10000000, amount59 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十条　非居民用户有本条例第三十条规定情形之一的，由城市管理综合执法部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款。
> 居民用户有本条例第三十条第一款第（一）项至第（九）项、第（十一）项、第（十二）项情形之一的，由城市管理综合执法部门责令限期改正；逾期不改正的，处一千元以下罚款。

[第 60 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L85)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 1999999, amount60 1 2000000, amount60 1 10000000, amount60 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十一条　违反本条例第三十三条第一款规定，管道燃气供应企业未按照规范维修、安装、改装、移动或者拆除居民用户专有部分的燃气设施的，由城市管理综合执法部门责令限期改正，处二万元以上十万元以下罚款；有违法所得的，没收违法所得；情节严重的，吊销燃气经营许可证。

[第 61 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 1999999, amount61 1 2000000, amount61 1 10000000, amount61 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十二条　违反本条例第三十六条规定，单位侵占、毁损，擅自拆除、改装、安装、移动燃气设施或者不按照燃气设施改动许可的要求实施作业的，由城市管理综合执法部门责令限期改正，恢复原状或者采取其他补救措施，处五万元以上十万元以下罚款。
> 个人擅自拆除、改装、安装或者移动户内管道燃气设施的，由城市管理综合执法部门责令限期改正；逾期不改正的，处一千元以下罚款；侵占、毁损，擅自拆除、改装、安装或者移动户外燃气设施的，处五千元以上五万元以下罚款。
> 存在安全隐患的，城市管理综合执法部门可以指定燃气供应企业代为采取改正措施，相关费用由当事人承担。

[第 62 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L120)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount62 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 4999999, amount62 1 5000000, amount62 1 10000000, amount62 1 10000001) =
    (false, true, true, false) := by decide
example : (amount62 2 499999, amount62 2 500000, amount62 2 5000000, amount62 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十三条　违反本条例第三十七条第一款规定，建设单位未发布施工作业信息，或者燃气供应企业未及时就地下管道燃气设施情况及时告知建设单位的，由城市管理综合执法部门责令限期改正，处五万元以上十万元以下罚款。
> 违反本条例第三十七条第二款规定，由城市管理综合执法部门责令限期改正，对建设单位处一万元以上十万元以下罚款。

[第 63 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L144)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount63 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 10000000, amount63 1 10000001) =
    (false, true, true, false) := by decide
example : (amount63 2 999999, amount63 2 1000000, amount63 2 10000000, amount63 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十四条　违反本条例第三十八条第一款规定，施工单位未按照安全保护方案进行施工的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款。

[第 64 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L167)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 10000000, amount64 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　违反本条例第三十九条第一款规定，燃气供应企业未按照安全监护协议的约定履行监护职责并进行现场指导的，由应急管理部门责令限期改正，处五万元以上十万元以下罚款。

[第 65 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L184)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 4999999, amount65 1 5000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十六条　有本条例第四十一条第二款第（一）项规定情形的，依照有关城乡规划的法律、法规进行处罚。
> 有本条例第四十一条第二款第（二）项至第（四）项规定情形之一的，由城市管理综合执法部门责令停止违法行为，限期恢复原状或者采取其他补救措施，对单位处五万元以上十万元以下罚款，对个人处五千元以上五万元以下罚款。
> 有本条例第四十一条第二款第（五）项规定情形的，由城市管理综合执法部门责令限期改正，恢复原状，处五千元以下罚款。

[第 66 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市燃气管理条例.lean#L201)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」、2 号「五千元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount66 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 4999999, amount66 1 5000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide
example : (amount66 2 499999, amount66 2 500000, amount66 2 5000000, amount66 2 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市物业管理条例](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07)

国家库镜像公布日 2024-03-29，施行日 2024-03-29。

> 第三十二条　筹备组应当开展以下工作，并就其确定的事项在首次业主大会会议召开十五日前在物业管理区域内显著位置公示：
> （一）确认业主身份、人数及所拥有的专有部分面积；
> （二）制定首次业主大会会议召开方案；
> （三）拟订管理规约和业主大会议事规则草案；
> （四）制定业主委员会委员候选人产生办法，确定业主委员会委员候选人名单；
> （五）制定业主委员会选举办法；
> （六）完成召开首次业主大会会议的其他准备工作。
> 前款规定的业主大会议事规则，至少应当包括业主大会的议事方式、表决程序，业主委员会的组成、任期、罢免和递补等事项，并不得违反法律法规的强制性规定。
> 业主对公示内容有异议的，筹备组应当研究处理并在首次业主大会会议召开前作出答复。
> 筹备组应当自成立之日起六十日内，组织召开首次业主大会会议。

[第 32 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L236)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自成立之日起六十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft32 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (60 - (elapsed : Int))
  | _, _ => none

theorem notOverdue32 (elapsed : Nat) :
    ((∃ r : Int, daysLeft32 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 60) := by
  all_goals simp [daysLeft32] <;> omega

example : (daysLeft32 1 false 59, daysLeft32 1 false 60, daysLeft32 1 false 61, daysLeft32 1 true 60) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第三十七条　业主大会会议依法作出的决定，对本物业管理区域内的全体业主具有约束力。
> 业主大会会议的决定应当自作出之日起三日内在物业管理区域内显著位置公示。
> 物业使用人应当依法遵守业主大会会议的决定。物业使用人，是指除业主以外合法占有、使用物业的单位或者个人，包括但是不限于物业的承租人。

[第 37 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L263)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自作出之日起三日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft37 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (3 - (elapsed : Int))
  | _, _ => none

theorem notOverdue37 (elapsed : Nat) :
    ((∃ r : Int, daysLeft37 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 3) := by
  all_goals simp [daysLeft37] <;> omega

example : (daysLeft37 1 false 2, daysLeft37 1 false 3, daysLeft37 1 false 4, daysLeft37 1 true 3) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十二条　业主委员会应当自选举产生之日起七日内召开首次会议，在业主委员会委员中推选业主委员会主任和副主任，并在推选完成之日起三日内，在物业管理区域内显著位置公示业主委员会主任、副主任和其他委员的名单。

[第 42 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L283)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自选举产生之日起七日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft42 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (7 - (elapsed : Int))
  | _, _ => none

theorem notOverdue42 (elapsed : Nat) :
    ((∃ r : Int, daysLeft42 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 7) := by
  all_goals simp [daysLeft42] <;> omega

example : (daysLeft42 1 false 6, daysLeft42 1 false 7, daysLeft42 1 false 8, daysLeft42 1 true 7) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第四十三条　业主委员会应当自选举产生之日起三十日内，持下列材料向物业所在地的街道办事处、乡镇人民政府申请备案：
> （一）首次业主大会会议记录和会议决定；
> （二）业主大会议事规则；
> （三）管理规约；
> （四）业主委员会首次会议记录和会议决定；
> （五）业主委员会委员和候补委员的名单、基本情况。
> 街道办事处、乡镇人民政府对以上材料的真实性、规范性进行核实，符合要求的，五个工作日内予以备案，并出具业主大会、业主委员会备案证明和印章刻制证明，解散筹备组。
> 业主委员会可持备案证明和印章刻制证明向公安机关申请刻制业主大会印章和业主委员会印章。
> 业主委员会印章由业主委员会保管，需要使用业主委员会印章的，应当有业主委员会过半数委员签字。

[第 43 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L301)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自选举产生之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft43 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue43 (elapsed : Nat) :
    ((∃ r : Int, daysLeft43 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft43] <;> omega

example : (daysLeft43 1 false 29, daysLeft43 1 false 30, daysLeft43 1 false 31, daysLeft43 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十五条　成立业主大会但是尚未成立业主委员会的，物业管理委员会自成立之日起三十日内，持下列材料向物业所在地的街道办事处、乡镇人民政府申请备案：
> （一）业主大会会议记录和会议决定；
> （二）业主大会议事规则；
> （三）管理规约。
> 街道办事处、乡镇人民政府对以上材料进行核实，符合要求的，五个工作日内予以备案，并出具业主大会备案证明和印章刻制证明。物业管理委员会持业主大会备案证明和印章刻制证明向公安机关申请刻制业主大会印章，持街道办事处、乡镇人民政府出具的成立证明申请刻制物业管理委员会印章。
> 未成立业主大会的，物业管理委员会持街道办事处、乡镇人民政府出具的成立证明申请刻制物业管理委员会印章。

[第 55 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L327)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自成立之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft55 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue55 (elapsed : Nat) :
    ((∃ r : Int, daysLeft55 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft55] <;> omega

example : (daysLeft55 1 false 29, daysLeft55 1 false 30, daysLeft55 1 false 31, daysLeft55 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第七十六条　业主共同决定解聘物业服务人的，物业服务人应当自接到通知之日起三十日内履行下列交接义务，并且退出物业管理区域：
> （一）移交物业共用部分；
> （二）移交本条例第二十一条、第七十一条规定的档案和资料；
> （三）结清预收、代收的有关费用；
> （四）物业服务合同约定的其他事项。
> 原物业服务人不得以业主欠交物业费、对业主共同决定有异议等为由拒绝办理交接，不得以任何理由阻挠新物业服务人进场服务。原物业服务人拒不移交有关资料或者财物的，或者拒不退出物业管理区域的，业主委员会或者物业管理委员会可以向街道办事处、乡镇人民政府、区住房和城乡建设或者房屋主管部门报告，并向辖区内公安机关请求协助，或者依法向人民法院提起诉讼，要求原物业服务人退出物业管理区域。物业所在地的街道办事处、乡镇人民政府、区住房和城乡建设或者房屋主管部门应当加强对物业服务人交接工作的监管。
> 原物业服务人应当在办理交接至退出物业管理区域期间，维持正常的物业管理秩序。
> 新物业服务人不得强行接管物业，按照约定承接物业时，应当对共用部位、共用设施设备进行查验。

[第 76 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市物业管理条例.lean#L350)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自接到通知之日起三十日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft76 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue76 (elapsed : Nat) :
    ((∃ r : Int, daysLeft76 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft76] <;> omega

example : (daysLeft76 1 false 29, daysLeft76 1 false 30, daysLeft76 1 false 31, daysLeft76 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第九十条　违反本条例第二十一条规定，建设单位不移交或者补齐资料的，由区住房和城乡建设或者房屋主管部门责令限期改正；逾期不改的，处五万元以上十万元以下的罚款。

[第 90 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount90 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset90 (fen : Nat) :
    (amount90 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount90, decide_eq_true_eq] <;> omega

example : (amount90 1 4999999, amount90 1 5000000, amount90 1 10000000, amount90 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十一条　违反本条例第六十三条规定，物业服务人未按规定将物业服务合同报街道办事处、乡镇人民政府、区住房和城乡建设或者房屋主管部门备案的，由街道办事处、乡镇人民政府责令限期改正，给予警告；逾期不改的，处五千元以上一万元以下的罚款。

[第 91 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount91 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset91 (fen : Nat) :
    (amount91 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount91, decide_eq_true_eq] <;> omega

example : (amount91 1 499999, amount91 1 500000, amount91 1 1000000, amount91 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十二条　违反本条例第六十五条第（一）项至第（六）项规定，物业服务人提供服务未遵守相关规定的，由区住房和城乡建设或者房屋主管部门给予警告，处五千元以上一万元以下的罚款；违反第（七）项规定，物业服务人泄露业主个人信息的，由公安机关依法处理；违反第（八）项规定，物业服务人未履行生活垃圾分类管理责任人责任的，由城市管理综合行政执法部门依照生活垃圾管理法律法规予以处理。

[第 92 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount92 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset92 (fen : Nat) :
    (amount92 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount92, decide_eq_true_eq] <;> omega

example : (amount92 1 499999, amount92 1 500000, amount92 1 1000000, amount92 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十三条　违反本条例第六十六条规定，物业服务企业项目负责人未按时报到的，由街道办事处、乡镇人民政府责令限期改正；逾期不改的，处五千元以上一万元以下的罚款。

[第 93 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount93 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset93 (fen : Nat) :
    (amount93 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount93, decide_eq_true_eq] <;> omega

example : (amount93 1 499999, amount93 1 500000, amount93 1 1000000, amount93 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十四条　违反本条例第七十条规定，物业服务人未按照规定如实公示有关信息的，由区住房和城乡建设或者房屋主管部门责令限期改正，给予警告；逾期不改的，处一千元以上五千元以下的罚款。

[第 94 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L81)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount94 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset94 (fen : Nat) :
    (amount94 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  all_goals simp only [amount94, decide_eq_true_eq] <;> omega

example : (amount94 1 99999, amount94 1 100000, amount94 1 500000, amount94 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十五条　违反本条例第七十一条规定，物业服务人未建立、保存相关档案和资料的，由区住房和城乡建设或者房屋主管部门责令限期改正，处二万元以上五万元以下的罚款。

[第 95 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L98)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount95 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset95 (fen : Nat) :
    (amount95 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount95, decide_eq_true_eq] <;> omega

example : (amount95 1 1999999, amount95 1 2000000, amount95 1 5000000, amount95 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十七条　物业服务人违反本条例第七十六条第一款规定的，由区住房和城乡建设或者房屋主管部门责令限期改正；逾期不改的，对物业服务人予以通报，对拒不移交有关资料或者财物的，处一万元以上十万元以下的罚款；拒不退出物业管理区域的，自规定时间届满次日起处每日一万元的罚款。物业服务人有违反治安管理行为的，由公安机关依法给予治安管理处罚。

[第 97 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L115)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount97 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset97 (fen : Nat) :
    (amount97 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount97, decide_eq_true_eq] <;> omega

example : (amount97 1 999999, amount97 1 1000000, amount97 1 10000000, amount97 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十八条　物业管理区域内有下列行为之一的，由有关主管部门按照下列规定予以查处：
> （一）违反本条例第七十八条第二款第（一）项规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，处五万元以上十万元以下的罚款；
> （二）违反本条例第七十八条第二款第（二）项规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，给予警告，对单位处五万元以上二十万元以下的罚款；对个人处一千元以上一万元以下的罚款；有违法所得的，责令退还违法所得；
> （三）违反本条例第七十八条第二款第（三）项规定的，由城市管理综合行政执法部门依照城乡规划法律法规给予责令拆除或者回填、罚款等处罚；
> （四）违反本条例第七十八条第二款第（四）项规定的，由公安机关依照治安管理处罚法律法规予以处罚；
> （五）违反本条例第七十八条第二款第（五）项规定的，由消防救援机构责令改正，拒不改正的，处五百元以上五千元以下的罚款；
> （六）违反本条例第七十八条第二款第（六）项规定的，由水主管部门责令限期改正，处一万元以上三万元以下的罚款；
> （七）违反本条例第七十八条第二款第（七）项规定的，由公安机关给予警告，处五百元以上五千元以下的罚款；
> （八）违反本条例第七十八条第二款第（八）项规定的，由公安机关责令改正，拒不改正的，处二百元以上五百元以下的罚款；
> （九）违反本条例第七十八条第二款第（九）项规定的，由城市管理综合行政执法部门责令改正，拒不改正的，处五百元以上五千元以下的罚款；
> （十）违反本条例第七十八条第二款第（十）项规定，占用、堵塞、封闭消防通道、疏散通道，或者损坏消防设施的，由消防救援机构责令改正，对单位处五千元以上五万元以下的罚款，对个人处五百元的罚款；占用、堵塞、封闭其他共用部位，或者损坏其他共用设施设备的，由城市管理综合行政执法部门责令改正，给予警告，对单位处二千元以上二万元以下的罚款，对个人处二百元以上五百元以下的罚款；
> （十一）违反本条例第七十八条第二款第（十一）项规定的，由规划自然资源主管部门责令当事人限期改正、按照实际使用用途类型应当缴纳的土地使用权地价款数额的二倍处以罚款；情节严重的，依法无偿收回土地使用权；
> （十二）违反本条例第七十八条第二款第（十二）项、第（十三）项规定的，由公安机关依照治安管理处罚法律法规予以处罚。

[第 98 条 · 罚款金额区间（11 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L132)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下的罚款」、2 号「五万元以上二十万元以下的罚款」、3 号「一千元以上一万元以下的罚款」、4 号「五百元以上五千元以下的罚款」、5 号「一万元以上三万元以下的罚款」、6 号「五百元以上五千元以下的罚款」、7 号「二百元以上五百元以下的罚款」、8 号「五百元以上五千元以下的罚款」、9 号「五千元以上五万元以下的罚款」、10 号「二千元以上二万元以下的罚款」、11 号「二百元以上五百元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount98 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 5 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 6 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 7 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | 8 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 9 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 10 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 11 => decide (200 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset98 (fen : Nat) :
    (amount98 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount98 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) ∧
    (amount98 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount98 4 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 5 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount98 6 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 7 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) ∧
    (amount98 8 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) ∧
    (amount98 9 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount98 10 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount98 11 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  all_goals simp only [amount98, decide_eq_true_eq] <;> omega

example : (amount98 1 4999999, amount98 1 5000000, amount98 1 10000000, amount98 1 10000001) =
    (false, true, true, false) := by decide
example : (amount98 2 4999999, amount98 2 5000000, amount98 2 20000000, amount98 2 20000001) =
    (false, true, true, false) := by decide
example : (amount98 3 99999, amount98 3 100000, amount98 3 1000000, amount98 3 1000001) =
    (false, true, true, false) := by decide
example : (amount98 4 49999, amount98 4 50000, amount98 4 500000, amount98 4 500001) =
    (false, true, true, false) := by decide
example : (amount98 5 999999, amount98 5 1000000, amount98 5 3000000, amount98 5 3000001) =
    (false, true, true, false) := by decide
example : (amount98 6 49999, amount98 6 50000, amount98 6 500000, amount98 6 500001) =
    (false, true, true, false) := by decide
example : (amount98 7 19999, amount98 7 20000, amount98 7 50000, amount98 7 50001) =
    (false, true, true, false) := by decide
example : (amount98 8 49999, amount98 8 50000, amount98 8 500000, amount98 8 500001) =
    (false, true, true, false) := by decide
example : (amount98 9 499999, amount98 9 500000, amount98 9 5000000, amount98 9 5000001) =
    (false, true, true, false) := by decide
example : (amount98 10 199999, amount98 10 200000, amount98 10 2000000, amount98 10 2000001) =
    (false, true, true, false) := by decide
example : (amount98 11 19999, amount98 11 20000, amount98 11 50000, amount98 11 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第九十九条　违反本条例第八十条规定，将车位、车库提供给业主以外的其他人的，由区住房和城乡建设或者房屋主管部门责令限期改正，有违法出租所得的，责令退还违法所得，按每个违法出租车位处五千元以上一万元以下的罚款；拒不改正的，按每个违法出租车位处每月二千元的罚款。

[第 99 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L202)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上一万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount99 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset99 (fen : Nat) :
    (amount99 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  all_goals simp only [amount99, decide_eq_true_eq] <;> omega

example : (amount99 1 499999, amount99 1 500000, amount99 1 1000000, amount99 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第一百条　物业服务人违反本条例第八十八条第一款规定的，由区住房和城乡建设或者房屋主管部门责令限期改正，处二万元以上五万元以下的罚款。

[第 100 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市物业管理条例.lean#L219)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount100 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset100 (fen : Nat) :
    (amount100 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount100, decide_eq_true_eq] <;> omega

example : (amount100 1 1999999, amount100 1 2000000, amount100 1 5000000, amount100 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市献血条例](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74)

2021年11月26日通过，2022年2月1日起施行。

> 第二十三条　单位应当为献血者参加献血提供便利条件，并可以根据实际情况给予适当补贴、奖励。

[第 23 条 · 全文 · 查看 Lean 形式化](北京市献血条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于单位为献血者参加献血提供便利的义务。补贴、奖励的适当性由调用方判断。
@[reducible]
def convenienceDutyMet (providedConvenience _gaveSubsidyOrReward : Bool) : Prop :=
  providedConvenience = true

theorem subsidyOrRewardDoesNotReplaceConvenience (providedConvenience : Bool) :
    convenienceDutyMet providedConvenience true ↔ providedConvenience = true := by
  rfl

example : convenienceDutyMet true false := by decide
example : convenienceDutyMet true true := by decide
example : ¬ convenienceDutyMet false true := by decide
```

</details>

> 第二十九条　市、区献血工作机构应当根据同级人民政府制定的献血工作年度计划，制定本行政区域的具体实施方案，明确献血动员组织等工作的时间进度安排和支持措施。

[第 29 条 · 全文 · 查看 Lean 形式化](北京市献血条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于市、区献血工作机构已经制定的本行政区域实施方案。
@[reducible]
def implementationPlanMeetsArticle (basedOnSameLevelPlan specifiesSchedule specifiesSupport : Bool) :
    Prop :=
  basedOnSameLevelPlan = true ∧ specifiesSchedule = true ∧ specifiesSupport = true

theorem implementationPlanRequiresScheduleAndSupport (schedule support : Bool) :
    implementationPlanMeetsArticle true schedule support ↔ schedule = true ∧ support = true := by
  simp [implementationPlanMeetsArticle]

example : implementationPlanMeetsArticle true true true := by decide
example : ¬ implementationPlanMeetsArticle true true false := by decide
example : ¬ implementationPlanMeetsArticle true false true := by decide
example : ¬ implementationPlanMeetsArticle false true true := by decide
```

</details>

> 第三十条　国家机关、企事业单位、社会团体应当明确负责献血动员组织工作的部门或者人员，每年至少开展一次献血动员组织活动。

[第 30 条 · 全文 · 查看 Lean 形式化](北京市献血条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 对国家机关、企事业单位、社会团体，按单个年度判断。
@[reducible]
def annualMobilizationMeetsArticle (departmentAssigned personAssigned : Bool) (events : Nat) :
    Prop :=
  (departmentAssigned = true ∨ personAssigned = true) ∧ 1 ≤ events

theorem annualMobilizationNeedsResponsiblePartyAndActivity
    {departmentAssigned personAssigned : Bool} {events : Nat}
    (h : annualMobilizationMeetsArticle departmentAssigned personAssigned events) :
    (departmentAssigned = true ∨ personAssigned = true) ∧ 0 < events := by
  exact ⟨h.1, h.2⟩

example : annualMobilizationMeetsArticle true false 1 := by decide
example : annualMobilizationMeetsArticle false true 1 := by decide
example : ¬ annualMobilizationMeetsArticle true true 0 := by decide
example : ¬ annualMobilizationMeetsArticle false false 1 := by decide
```

</details>

### [北京市生态涵养区生态保护和绿色发展条例](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a)

2021年4月16日通过，2021年6月5日起施行。

> 第五十三条　违反本条例第十五条第一款或者第二款第（一）项、第（二）项、第（四）项规定，开展国家禁止的人为活动，法律法规有相关规定的，从其规定；法律法规没有规定，经评估该行为已对生态系统的服务功能造成损害的，由生态环境部门处以生态修复成本一倍以上三倍以下罚款。
>
> 原住居民违反本条例第十五条第二款第（三）项规定，开展国家禁止的人为活动，由所在地乡镇人民政府责令其限期改正，并恢复原状。

[第 53 条 · 第一款 · 查看 Lean 形式化](北京市生态涵养区生态保护和绿色发展条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于第一款。coveredActivity 须已满足对应条款与国家禁止的人为活动条件。
-- assessedDamage 表示经评估已损害生态系统的服务功能。金额使用同一非负整数单位。
@[reducible]
def withinArticleFine
    (coveredActivity otherRule assessedDamage : Bool) (cost fine : Nat) : Prop :=
  coveredActivity = true ∧ otherRule = false ∧ assessedDamage = true ∧
    cost ≤ fine ∧ fine ≤ 3 * cost

theorem tripleRestorationCostAllowed (cost : Nat) :
    withinArticleFine true false true cost (3 * cost) := by
  refine ⟨rfl, rfl, rfl, ?_, Nat.le_refl _⟩
  omega

example : withinArticleFine true false true 100 100 := by decide
example : ¬ withinArticleFine true false true 100 99 := by decide
example : ¬ withinArticleFine true false true 100 301 := by decide
example : ¬ withinArticleFine true true true 100 200 := by decide
example : ¬ withinArticleFine true false false 100 200 := by decide
```

</details>

### [北京市生活垃圾管理条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657)

国家库镜像公布日 2020-09-25，施行日 2020-09-25。

> 第六十六条　违反本条例第二十六条第一款规定，超市、商场、集贸市场等商品零售场所使用超薄塑料袋的，由市场监督管理部门责令立即改正，处一万元以上五万元以下罚款；再次违反规定的，处五万元以上十万元以下罚款。
> 违反本条例第二十六条第二款规定，餐饮经营者、餐饮配送服务提供者或者旅馆经营单位主动向消费者提供一次性用品的，由城市管理综合执法部门责令立即改正，处五千元以上一万元以下罚款；再次违反规定的，处一万元以上五万元以下罚款。

[第 66 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上十万元以下罚款」、3 号「五千元以上一万元以下罚款」、4 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount66 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount66 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) ∧
    (amount66 4 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 999999, amount66 1 1000000, amount66 1 5000000, amount66 1 5000001) =
    (false, true, true, false) := by decide
example : (amount66 2 4999999, amount66 2 5000000, amount66 2 10000000, amount66 2 10000001) =
    (false, true, true, false) := by decide
example : (amount66 3 499999, amount66 3 500000, amount66 3 1000000, amount66 3 1000001) =
    (false, true, true, false) := by decide
example : (amount66 4 999999, amount66 4 1000000, amount66 4 5000000, amount66 4 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　违反本条例第三十二条规定，再生资源回收经营者未分类贮存物品的，由区城市管理综合执法部门责令限期改正，处一千元以上五千元以下罚款；再次违反规定的，处五千元以上一万元以下罚款。

[第 67 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L44)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上五千元以下罚款」、2 号「五千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount67 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 99999, amount67 1 100000, amount67 1 500000, amount67 1 500001) =
    (false, true, true, false) := by decide
example : (amount67 2 499999, amount67 2 500000, amount67 2 1000000, amount67 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十八条　单位违反本条例第三十四条第一款规定，由城市管理综合执法部门责令立即改正，情节严重的，处五万元以上五十万元以下罚款。
> 个人违反本条例第三十四条规定，由生活垃圾分类管理责任人进行劝阻；对拒不听从劝阻的，生活垃圾分类管理责任人应当向城市管理综合执法部门报告，由城市管理综合执法部门给予书面警告；再次违反规定的，处五十元以上二百元以下罚款。
> 依据前款规定应当受到处罚的个人，自愿参加生活垃圾分类等社区服务活动的，不予行政处罚。

[第 68 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L66)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上五十万元以下罚款」、2 号「五十元以上二百元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 200 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount68 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 15000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 4999999, amount68 1 5000000, amount68 1 50000000, amount68 1 50000001) =
    (false, true, true, false) := by decide
example : (amount68 2 4999, amount68 2 5000, amount68 2 20000, amount68 2 20001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十九条　生活垃圾分类管理责任人违反本条例第三十六条第一款第（一）项、第（二）项、第（三）项、第（四）项、第（六）项规定的，由城市管理综合执法部门责令立即改正，处三千元以上三万元以下罚款。
> 违反本条例第三十六条第一款第（五）项规定，生活垃圾分类管理责任人将生活垃圾交由未经许可或者备案的企业和个人进行处置的，由城市管理综合执法部门责令立即改正，处一万元以上十万元以下罚款。

[第 69 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L90)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三千元以上三万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) ∧
    (amount69 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 299999, amount69 1 300000, amount69 1 3000000, amount69 1 3000001) =
    (false, true, true, false) := by decide
example : (amount69 2 999999, amount69 2 1000000, amount69 2 10000000, amount69 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十条　违反本条例第三十八条第一款规定，生活垃圾分类管理责任人未办理生活垃圾排放登记或者登记信息虚假的，由城市管理综合执法部门责令立即改正，处一千元以上五千元以下罚款。
> 违反本条例第三十八条第二款规定，生活垃圾分类管理责任人未建立生活垃圾管理台账，或者不如实记录责任范围内生活垃圾排放情况的，由城市管理综合执法部门责令立即改正，处一千元以上一万元以下罚款。

[第 70 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L113)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上五千元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) ∧
    (amount70 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 99999, amount70 1 100000, amount70 1 500000, amount70 1 500001) =
    (false, true, true, false) := by decide
example : (amount70 2 99999, amount70 2 100000, amount70 2 1000000, amount70 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十一条　生活垃圾收集、运输单位违反本条例第四十五条第一款第（一）项规定的，由城市管理综合执法部门责令限期改正，处一万元以上三万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。
> 生活垃圾收集、运输单位违反本条例第四十五条第一款第（二）项规定的，由城市管理综合执法部门责令清除，处五万元以上五十万元以下罚款，没收违法所得；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。
> 生活垃圾收集、运输单位违反本条例第四十五条第一款第（三）项规定的，由城市管理综合执法部门责令限期改正，处一千元以上一万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾收集、运输经营许可证。

[第 71 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L136)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「五万元以上五十万元以下罚款」、3 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount71 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000) ∧
    (amount71 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 999999, amount71 1 1000000, amount71 1 3000000, amount71 1 3000001) =
    (false, true, true, false) := by decide
example : (amount71 2 4999999, amount71 2 5000000, amount71 2 50000000, amount71 2 50000001) =
    (false, true, true, false) := by decide
example : (amount71 3 99999, amount71 3 100000, amount71 3 1000000, amount71 3 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十二条　违反本条例第四十六条第一款规定，生活垃圾集中转运、处理设施未按照要求接收生活垃圾，或者未进行分类处理的，由城市管理综合执法部门责令限期改正，处五万元以上十万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证或者渣土消纳场所许可证。

[第 72 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L164)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount72 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset72 (fen : Nat) :
    (amount72 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  all_goals simp only [amount72, decide_eq_true_eq] <;> omega

example : (amount72 1 4999999, amount72 1 5000000, amount72 1 10000000, amount72 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十三条　建设工程的建设单位、拆除工程的承担单位违反本条例第四十七条第一款规定处理建筑垃圾的，由城市管理综合执法部门责令限期改正，处一万元以上十万元以下罚款。

[第 73 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L181)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount73 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset73 (fen : Nat) :
    (amount73 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount73, decide_eq_true_eq] <;> omega

example : (amount73 1 999999, amount73 1 1000000, amount73 1 10000000, amount73 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十四条　餐饮服务单位违反本条例第四十八条第二款规定收集、处理厨余垃圾的，由城市管理综合执法部门处十万元以上一百万元以下罚款，没收违法所得。
> 违反本条例第四十八条第三款规定，使用未经无害化处理的厨余垃圾饲养畜禽，或者生产、销售、使用以厨余废弃食用油脂为原料的食用油的，由农业农村、市场监督管理等部门依据各自职责依法予以查处；构成犯罪的，依法追究刑事责任。
> 无资质的单位和个人违反本条例第四十八条第三款规定收集、运输厨余垃圾的，由城市管理综合执法部门暂扣其车辆，没收违法收运的厨余垃圾及其容器，处一万元以上十万元以下罚款。违反道路交通安全法律、法规关于道路通行规定，上道路行驶的车辆，由公安机关交通管理部门依法予以查处。

[第 74 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L198)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「十万元以上一百万元以下罚款」、2 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount74 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset74 (fen : Nat) :
    (amount74 1 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount74 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount74, decide_eq_true_eq] <;> omega

example : (amount74 1 9999999, amount74 1 10000000, amount74 1 100000000, amount74 1 100000001) =
    (false, true, true, false) := by decide
example : (amount74 2 999999, amount74 2 1000000, amount74 2 10000000, amount74 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十五条　违反本条例第五十二条第一款第（一）项、第（二）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处三万元以上十万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证；由于排放未达到标准，给单位和个人造成损失的，应当依法进行赔偿。
> 违反本条例第五十二条第一款第（三）项、第（四）项、第（六）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处十万元以上一百万元以下罚款，没收违法所得；情节严重的，报经有批准权的人民政府批准，可以责令停业或者关闭。
> 违反本条例第五十二条第一款第（五）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位限期改正，处一千元以上一万元以下罚款；情节严重的，由城市管理综合执法部门吊销生活垃圾处理经营许可证。
> 违反本条例第五十二条第一款第（七）项规定的，由城市管理综合执法部门责令生活垃圾集中转运、处理设施的运行管理单位立即改正，处二千元罚款；拒不改正的，处五千元以上三万元以下罚款。

[第 75 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市生活垃圾管理条例.lean#L222)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上十万元以下罚款」、2 号「十万元以上一百万元以下罚款」、3 号「一千元以上一万元以下罚款」、4 号「五千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount75 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 4 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset75 (fen : Nat) :
    (amount75 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) ∧
    (amount75 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 90000000) ∧
    (amount75 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount75 4 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount75, decide_eq_true_eq] <;> omega

example : (amount75 1 2999999, amount75 1 3000000, amount75 1 10000000, amount75 1 10000001) =
    (false, true, true, false) := by decide
example : (amount75 2 9999999, amount75 2 10000000, amount75 2 100000000, amount75 2 100000001) =
    (false, true, true, false) := by decide
example : (amount75 3 99999, amount75 3 100000, amount75 3 1000000, amount75 3 1000001) =
    (false, true, true, false) := by decide
example : (amount75 4 499999, amount75 4 500000, amount75 4 3000000, amount75 4 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市生活饮用水卫生监督管理条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5)

1997年4月16日通过，1997年7月1日起施行，2016年11月25日修正。

> 第八条　供水设施的规划、设计和安装，应当符合卫生要求。
>
> 　　新建、扩建、改建供水设施工程的选址、设计审查和竣工验收，必须有卫生计生行政部门参加。

[第 8 条 · 第二款行政部门参与要求 · 查看 Lean 形式化](北京市生活饮用水卫生监督管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于新建、扩建、改建供水设施工程。
-- 三个参数分别表示卫生计生行政部门是否参加相应环节。
@[reducible]
def departmentParticipated (siteSelection designReview finalAcceptance : Bool) : Prop :=
  siteSelection = true ∧ designReview = true ∧ finalAcceptance = true

theorem participationRequiresFinalAcceptance {siteSelection designReview finalAcceptance : Bool}
    (h : departmentParticipated siteSelection designReview finalAcceptance) :
    finalAcceptance = true :=
  h.2.2

example : departmentParticipated true true true := by decide
example : ¬ departmentParticipated true true false := by decide
example : ¬ departmentParticipated false true true := by decide
example : ¬ departmentParticipated true false true := by decide
```

</details>

### [北京市知识产权保护条例](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e)

国家库镜像公布日 2022-03-31，施行日 2022-07-01。

> 第五十四条　网络服务提供者违反本条例第二十八条规定的，由文化和旅游、市场监督管理等部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款；情节严重的，处五万元以上二十万元以下罚款。

[第 54 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市知识产权保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「五万元以上二十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount54 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 15000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 999999, amount54 1 1000000, amount54 1 5000000, amount54 1 5000001) =
    (false, true, true, false) := by decide
example : (amount54 2 4999999, amount54 2 5000000, amount54 2 20000000, amount54 2 20000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　展会主办方、承办方违反本条例第二十九条规定的，由知识产权部门责令改正，根据情节轻重，可以处警告、通报批评或者三万元以上十万元以下罚款。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市知识产权保护条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 2999999, amount55 1 3000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市矿产资源管理条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85)

1998年4月16日通过，2006年7月28日第一次修正，2016年11月25日第二次修正。

> 第十八条
> 地质矿产行政主管部门应当自颁发采矿许可证之日起90日内，对矿区范围予以公告，并可以根据采矿权人的申请，组织埋设界桩或者设置地面标志。

[第 18 条 · 公告义务 · 查看 Lean 形式化](北京市矿产资源管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅判断矿区范围公告义务，假定已经颁发采矿许可证。
-- 天数为从颁证日起计至公告日经过的天数。界桩和地面标志另有规定。
@[reducible]
def announcementMeetsDeadline (announced : Bool) (elapsedDays : Nat) : Prop :=
  announced = true ∧ elapsedDays ≤ 90

theorem announcementOnDayNinetyMeetsDeadline :
    announcementMeetsDeadline true 90 := by decide

example : announcementMeetsDeadline true 89 := by decide
example : ¬ announcementMeetsDeadline true 91 := by decide
example : ¬ announcementMeetsDeadline false 90 := by decide
```

</details>

### [北京市禁止赌博条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3)

1990年9月8日通过，1997年4月16日第一次修正，2010年12月23日第二次修正，2016年11月25日第三次修正。

> 第八条　经营旅馆业、客运交通业、公共文化娱乐场所的单位和个人，必须建立禁止赌博的管理制度并严格执行。对其经营的场所及客运交通工具内发生的赌博活动，应当立即制止并报告公安机关。

[第 8 条 · 全文 · 查看 Lean 形式化](北京市禁止赌博条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于旅馆业、客运交通业及公共文化娱乐场所的经营单位和个人。
@[reducible]
def operatorDutiesMet
    (rulesEstablished rulesEnforced incident immediatelyStopped reportedToPolice : Bool) : Prop :=
  rulesEstablished = true ∧ rulesEnforced = true ∧
    (incident = false ∨ (immediatelyStopped = true ∧ reportedToPolice = true))

theorem incidentRequiresInterventionAndReport (established enforced stopped reported : Bool) :
    operatorDutiesMet established enforced true stopped reported ↔
      established = true ∧ enforced = true ∧ stopped = true ∧ reported = true := by
  simp [operatorDutiesMet]

example : operatorDutiesMet true true true true true := by decide
example : ¬ operatorDutiesMet true true true true false := by decide
example : operatorDutiesMet true true false false false := by decide
example : ¬ operatorDutiesMet true false false false false := by decide
```

</details>

### [北京市禁毒条例](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6)

国家库镜像公布日 2021-07-30，施行日 2021-10-01。

> 第四十五条　违反本条例第十八条第一款规定，在食品和食品添加剂中添加毒品原植物、种子、幼苗或者其他含有毒品成分的物质的，依照《中华人民共和国食品安全法》相关规定给予行政处罚。
> 违反本条例第十八条第二款规定，在商业广告中使用含有毒品、毒品原植物的文字、图案等元素的，由市场监督管理部门责令停止发布广告，对广告主处二十万元以上一百万元以下的罚款，情节严重的，由广告审查机关撤销广告审查批准文件、一年内不受理其广告审查申请；对广告经营者、广告发布者，由市场监督管理部门没收广告费用，处二十万元以上一百万元以下的罚款。在商标中使用含有毒品、毒品原植物的文字、图案等元素的，由市场监督管理部门予以制止，限期改正，并可以予以通报，违法经营额五万元以上的，可以处违法经营额百分之二十以下的罚款，没有违法经营额或者违法经营额不足五万元的，可以处一万元以下的罚款。

[第 45 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市禁毒条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二十万元以上一百万元以下的罚款」、2 号「二十万元以上一百万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | 2 => decide (200000 * 100 ≤ fen ∧ fen ≤ 1000000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) ∧
    (amount45 2 fen = true ↔ 20000000 ≤ fen ∧ fen - 20000000 ≤ 80000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 19999999, amount45 1 20000000, amount45 1 100000000, amount45 1 100000001) =
    (false, true, true, false) := by decide
example : (amount45 2 19999999, amount45 2 20000000, amount45 2 100000000, amount45 2 100000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本条例第二十条规定，有关单位未按照国家要求建立可用于制造毒品或者鉴定毒品的重点仪器设备信息登记制度，或者未如实记录仪器设备的购置、销售、租赁、使用等情况的，由公安机关责令改正，给予警告；造成严重后果的，处一万元以上五万元以下罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市禁毒条例.lean#L36)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 5000000, amount46 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十八条　违反本条例第二十五条第一款规定，有关场所的经营者、管理者未落实禁毒防范措施、建立巡查制度的，由公安机关责令改正，给予警告；发现场所内有毒品违法犯罪活动未向公安机关报告的，由公安机关给予警告，并处一万元以上五万元以下罚款，情节严重的，责令停业整顿三至六个月。

[第 48 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市禁毒条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount48 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset48 (fen : Nat) :
    (amount48 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount48, decide_eq_true_eq] <;> omega

example : (amount48 1 999999, amount48 1 1000000, amount48 1 5000000, amount48 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十九条　违反本条例第二十七条规定，有关单位未建立驾驶人员、教练员涉毒筛查制度的，由公安机关责令改正，给予警告；发现驾驶人员、教练员有吸食、注射毒品行为未采取停止驾驶措施并向相关部门报告的，由公安机关给予警告，并处一万元以上五万元以下罚款，情节严重的，责令停业整顿三至六个月。

[第 49 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市禁毒条例.lean#L70)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount49 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset49 (fen : Nat) :
    (amount49 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount49, decide_eq_true_eq] <;> omega

example : (amount49 1 999999, amount49 1 1000000, amount49 1 5000000, amount49 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市种子条例](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173)

国家库镜像公布日 2022-01-10，施行日 2022-04-01。

> 第五十一条　违反本条例第十二条第二款规定，未经批准擅自采集或者采伐列入市级目录的天然种质资源的，由农业农村或者园林绿化部门责令停止违法行为，没收种质资源和违法所得，处三千元以上三万元以下罚款；造成损失的，依法承担赔偿责任。

[第 51 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市种子条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三千元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount51 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (3000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset51 (fen : Nat) :
    (amount51 1 fen = true ↔ 300000 ≤ fen ∧ fen - 300000 ≤ 2700000) := by
  all_goals simp only [amount51, decide_eq_true_eq] <;> omega

example : (amount51 1 299999, amount51 1 300000, amount51 1 3000000, amount51 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十三条　违反本条例第三十四条第一款规定，利用互联网等信息网络经营种子的种子经营者未在首页显著位置持续公示种子生产经营许可证或者备案信息的，由市场监督管理部门责令限期改正，可以处两千元以上一万元以下罚款；电子商务平台经营者对平台内种子经营者未依法采取必要措施的，由市场监督管理部门责令限期改正，可以处二万元以上十万元以下罚款。
> 违反本条例第三十四条第二款规定，电子商务平台经营者未核验、登记平台内种子经营者有关信息或者未建立经营者档案的，由市场监督管理部门责令限期改正；逾期不改正的，处二万元以上十万元以下罚款；情节严重的，责令停业整顿，并处十万元以上五十万元以下罚款。

[第 53 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市种子条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「两千元以上一万元以下罚款」、2 号「二万元以上十万元以下罚款」、3 号「二万元以上十万元以下罚款」、4 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount53 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 2 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 4 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset53 (fen : Nat) :
    (amount53 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) ∧
    (amount53 2 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount53 3 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount53 4 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount53, decide_eq_true_eq] <;> omega

example : (amount53 1 199999, amount53 1 200000, amount53 1 1000000, amount53 1 1000001) =
    (false, true, true, false) := by decide
example : (amount53 2 1999999, amount53 2 2000000, amount53 2 10000000, amount53 2 10000001) =
    (false, true, true, false) := by decide
example : (amount53 3 1999999, amount53 3 2000000, amount53 3 10000000, amount53 3 10000001) =
    (false, true, true, false) := by decide
example : (amount53 4 9999999, amount53 4 10000000, amount53 4 50000000, amount53 4 50000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市科学技术普及条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c)

1998年11月5日通过。

> 第七条　各单位应当组织或者支持本单位人员接受科普教育。

[第 7 条 · 全文 · 查看 Lean 形式化](北京市科学技术普及条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于单位对本单位人员接受科普教育的义务。
@[reducible]
def «单位履行科普教育义务» («已组织» «已支持» : Bool) : Prop :=
  «已组织» = true ∨ «已支持» = true

theorem «组织或支持任一方式满足义务» («组织» «支持» : Bool) :
    «单位履行科普教育义务» «组织» «支持» ↔ («组织» || «支持») = true := by
  cases «组织» <;> cases «支持» <;> decide

example : «单位履行科普教育义务» true false := by decide
example : «单位履行科普教育义务» false true := by decide
example : ¬ «单位履行科普教育义务» false false := by decide
```

</details>

> 第十条　乡、镇人民政府应当组织开展辖区内的科普活动。
>
> 街道办事处应当支持和协调辖区内的社区科普活动。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市科学技术普及条例.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 各主体均以其辖区内属于本条所述范围的活动为限。
inductive «基层主体» where
  | «乡镇政府»
  | «街道办事处»

@[reducible]
def «基层科普义务履行» («主体» : «基层主体») («已组织» «已支持» «已协调» : Bool) : Prop :=
  match «主体» with
  | .«乡镇政府» => «已组织» = true
  | .«街道办事处» => «已支持» = true ∧ «已协调» = true

theorem «街道应同时支持和协调» («组织» «支持» «协调» : Bool) :
    «基层科普义务履行» .«街道办事处» «组织» «支持» «协调» ↔
      «支持» = true ∧ «协调» = true := by
  rfl

example : «基层科普义务履行» .«乡镇政府» true false false := by decide
example : «基层科普义务履行» .«街道办事处» false true true := by decide
example : ¬ «基层科普义务履行» .«街道办事处» true true false := by decide
example : ¬ «基层科普义务履行» .«乡镇政府» false true true := by decide
```

</details>

### [北京市突发公共卫生事件应急条例](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830)

2020年9月25日通过，自公布之日起施行。

> 第十二条　市、区人民政府作出应对突发公共卫生事件的决定、命令，应当报本级人民代表大会常务委员会备案；突发公共卫生事件应急处置结束后，应当向本级人民代表大会常务委员会作出专项工作报告。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市突发公共卫生事件应急条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模市、区政府备案和作出专项工作报告的触发条件。两个手续均以本级人大常委会为接收机关。
@[reducible]
def meetsLegislativeOversight
    (decisionOrOrderMade responseEnded filedWithStandingCommittee
      specialReportToStandingCommittee : Bool) : Prop :=
  (decisionOrOrderMade = true → filedWithStandingCommittee = true) ∧
  (responseEnded = true → specialReportToStandingCommittee = true)

theorem decisionAndEndRequireBothProcedures (filed reported : Bool) :
    meetsLegislativeOversight true true filed reported ↔
      filed = true ∧ reported = true := by
  simp [meetsLegislativeOversight]

example : meetsLegislativeOversight true true true true := by decide
example : ¬ meetsLegislativeOversight true true false true := by decide
example : ¬ meetsLegislativeOversight true true true false := by decide
example : meetsLegislativeOversight true false true false := by decide
```

</details>

### [北京市精神卫生条例](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8)

2006年12月8日通过，2007年3月1日起施行。

> 第四十五条 精神疾病患者康复后，依法享有受教育、就业等方面的权利。
>
> 精神疾病患者康复后，有权参加职业技能培训，提高就业能力，劳动和社会保障部门、残联应当推动其就业培训、安置等工作。
>
> 在劳动关系存续期间或者聘用合同期内，用人单位不得在规定的医疗期内以罹患精神疾病为由解除与精神疾病患者的劳动关系或者聘用关系；精神疾病患者康复后，在劳动关系存续期间或者聘用合同期内，其所在单位应当为其安排适当的工作，在待遇和福利等方面不得歧视。

[第 45 条 · 第三款解除关系限制 · 查看 Lean 形式化](北京市精神卫生条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第三款关于解除关系的禁止，不涉及康复后的工作安排和待遇。
@[reducible]
def dismissalProhibited (activeRelation medicalPeriod illnessGround : Bool) : Prop :=
  activeRelation = true ∧ medicalPeriod = true ∧ illnessGround = true

theorem protectionAppliesDuringMedicalPeriod (medicalPeriod : Bool) :
    dismissalProhibited true medicalPeriod true ↔ medicalPeriod = true := by
  simp [dismissalProhibited]

example : dismissalProhibited true true true := by decide
example : ¬ dismissalProhibited true false true := by decide
example : ¬ dismissalProhibited true true false := by decide
example : ¬ dismissalProhibited false true true := by decide
```

</details>

### [北京市统计条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d)

2015年11月27日通过，2016年1月1日起施行。

> 第十六条
> 地方统计调查项目组织实施机关应当在项目完成之日起30个工作日内，将调查结果和相关资料报送地方统计调查项目审批机关。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市统计条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于地方统计调查项目完成后向审批机关报送本条规定的材料。
@[reducible]
def submissionMeetsArticle
    (elapsedWorkdays : Nat) (resultsSent materialsSent sentToApprover : Bool) : Prop :=
  elapsedWorkdays ≤ 30 ∧ resultsSent = true ∧ materialsSent = true ∧ sentToApprover = true

theorem submissionDeadlineBoundary :
    submissionMeetsArticle 30 true true true ∧ ¬ submissionMeetsArticle 31 true true true := by
  decide

example : submissionMeetsArticle 12 true true true := by decide
example : ¬ submissionMeetsArticle 12 true false true := by decide
example : ¬ submissionMeetsArticle 12 true true false := by decide
```

</details>

### [北京市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764)

国家库镜像公布日 2019-07-26，施行日 2019-07-26。

> 第六十一条　代征的城市绿化用地，建设单位应当自规划验收合格之日起30日内交区园林绿化部门组织绿化，不得擅自转作他用。

[第 61 条 · 原定期限余量（1 项） · 查看 Lean 形式化](北京市绿化条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自规划验收合格之日起30日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft61 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (30 - (elapsed : Int))
  | _, _ => none

theorem notOverdue61 (elapsed : Nat) :
    ((∃ r : Int, daysLeft61 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 30) := by
  all_goals simp [daysLeft61] <;> omega

example : (daysLeft61 1 false 29, daysLeft61 1 false 30, daysLeft61 1 false 31, daysLeft61 1 true 30) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第六十四条　违反本条例第二十七条规定，土地使用权人未按照规定对闲置土地进行临时绿化的，责令限期改正；逾期不改正的，处2000元以上2万元以下罚款。

[第 64 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市绿化条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 199999, amount64 1 200000, amount64 1 2000000, amount64 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　违反本条例第四十条规定，管护单位未按照养护规范进行养护并做好防火工作的，责令限期改正；逾期不改正，造成树木死亡、绿化设施损毁、景区风貌破坏的，处2000元以上2万元以下罚款。

[第 65 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市绿化条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 199999, amount65 1 200000, amount65 1 2000000, amount65 1 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十六条　违反本条例第四十六条规定，未按照国家和本市有关建设规范开发利用绿地地下空间，影响树木正常生长或者绿地使用功能的，责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 66 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市绿化条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 1999999, amount66 1 2000000, amount66 1 10000000, amount66 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　违反本条例第五十条第（一）项至第（五）项、第（七）项规定，损害绿化成果及绿化设施的，责令停止违法行为。情节较轻的，处20元以上50元以下罚款；情节严重的，处50元以上500元以下罚款。

[第 67 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市绿化条例.lean#L64)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「20元以上50元以下罚款」、2 号「50元以上500元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20 * 100 ≤ fen ∧ fen ≤ 50 * 100)
  | 2 => decide (50 * 100 ≤ fen ∧ fen ≤ 500 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000) ∧
    (amount67 2 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 1999, amount67 1 2000, amount67 1 5000, amount67 1 5001) =
    (false, true, true, false) := by decide
example : (amount67 2 4999, amount67 2 5000, amount67 2 50000, amount67 2 50001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十八条　违反本条例第五十七条或者第六十条规定，未经许可擅自改变绿地性质和用途或者临时占用绿地的，责令限期改正、恢复原状，并按照改变的面积处每平方米300元以上3000元以下罚款。

[第 68 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市绿化条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「300元以上3000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (300 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 30000 ≤ fen ∧ fen - 30000 ≤ 270000) := by
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 29999, amount68 1 30000, amount68 1 300000, amount68 1 300001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市老年人权益保障条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d)

1995年9月22日通过，1996年1月1日起施行。

> 第十二条 赡养人对患病的老年人有提供医疗费用和护理的义务。

[第 12 条 · 全文 · 查看 Lean 形式化](北京市老年人权益保障条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 适用于患病老年人与负有赡养义务的人。
@[reducible]
def illnessCareMeetsArticle (medicalExpenses nursing : Bool) : Prop :=
  medicalExpenses = true ∧ nursing = true

theorem illnessCareRequiresBoth {medicalExpenses nursing : Bool}
    (h : illnessCareMeetsArticle medicalExpenses nursing) :
    nursing = true ∧ medicalExpenses = true :=
  ⟨h.2, h.1⟩

example : illnessCareMeetsArticle true true := by decide
example : ¬ illnessCareMeetsArticle true false := by decide
example : ¬ illnessCareMeetsArticle false true := by decide
```

</details>

> 第十六条
> 老年人的财产依法由老年人自主支配，子女或者其他亲属不得向老年人强行索取。

[第 16 条 · 全文 · 查看 Lean 形式化](北京市老年人权益保障条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 仅建模第二分句的禁止。
@[reducible]
def demandProhibited (childOrOtherRelative forcibleDemand : Bool) : Prop :=
  childOrOtherRelative = true ∧ forcibleDemand = true

theorem forcibleDemandByRelativeIsProhibited (childOrOtherRelative : Bool) :
    demandProhibited childOrOtherRelative true ↔ childOrOtherRelative = true := by
  simp [demandProhibited]

example : demandProhibited true true := by decide
example : ¬ demandProhibited true false := by decide
example : ¬ demandProhibited false true := by decide
```

</details>

### [北京市自动驾驶汽车条例](https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1)

国家库镜像公布日 2024-12-31，施行日 2025-04-01。

> 第四十四条　违反本条例第二十七条规定，未经同意擅自利用自动驾驶汽车开展道路应用试点活动的，由交通部门责令停止违法活动，没收违法所得，可以并处三万元以上十万元以下罚款。

[第 44 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市自动驾驶汽车条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount44 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset44 (fen : Nat) :
    (amount44 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount44, decide_eq_true_eq] <;> omega

example : (amount44 1 2999999, amount44 1 3000000, amount44 1 10000000, amount44 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十五条　违反本条例第三十六条规定，道路应用试点主体未履行运营车辆日常维护和检测职责的，由交通部门责令改正；拒不改正的，处一万元以上三万元以下罚款；造成严重后果的，终止道路应用试点。

[第 45 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市自动驾驶汽车条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount45 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset45 (fen : Nat) :
    (amount45 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount45, decide_eq_true_eq] <;> omega

example : (amount45 1 999999, amount45 1 1000000, amount45 1 3000000, amount45 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十六条　违反本条例第三十七条规定，道路应用试点主体未按照规定配备符合条件的安全员、平台安全监控人员或者未履行相关人员日常管理职责的，由交通部门责令改正；拒不改正的，处一万元以上三万元以下罚款。

[第 46 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市自动驾驶汽车条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount46 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset46 (fen : Nat) :
    (amount46 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount46, decide_eq_true_eq] <;> omega

example : (amount46 1 999999, amount46 1 1000000, amount46 1 3000000, amount46 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市节水条例](https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8)

国家库镜像公布日 2022-11-25，施行日 2023-03-01。

> 第五十八条　违反本条例第二十一条第二款规定，供水单位未按照国家和本市有关规定对供水管网进行巡护、检查、维修、管理的，由水务部门责令限期改正，给予警告；逾期不改正的，处一万元以上十万元以下罚款；造成严重后果的，处十万元以上五十万元以下罚款。

[第 58 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市节水条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」、2 号「十万元以上五十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (100000 * 100 ≤ fen ∧ fen ≤ 500000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount58 2 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 40000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 999999, amount58 1 1000000, amount58 1 10000000, amount58 1 10000001) =
    (false, true, true, false) := by decide
example : (amount58 2 9999999, amount58 2 10000000, amount58 2 50000000, amount58 2 50000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　违反本条例第二十五条第二款规定，建设单位或者施工单位未与公共供水单位商定并采取相应的保护措施的，由水务部门责令限期改正，给予警告；逾期不改正的，处二万元以上五万元以下罚款。

[第 59 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市节水条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 1999999, amount59 1 2000000, amount59 1 5000000, amount59 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十一条　违反本条例第二十九条第三款规定，用水单位未依法取得临时用水指标擅自用水的，由水务部门责令限期改正，处二万元以上十万元以下罚款。

[第 61 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市节水条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 1999999, amount61 1 2000000, amount61 1 10000000, amount61 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十三条　违反本条例第三十二条第一款规定，有下列行为之一的，由水务部门责令停止违法行为，限期恢复原状或者采取其他补救措施并承担相关费用，对单位处五万元以上十万元以下罚款，对个人处一万元以上五万元以下罚款：
> （一）产生或者使用有毒有害物质的单位将其生产用水管网与供水管网直接连接的；
> （二）将再生水、供暖等非饮用水管网与供水管网连接的；
> （三）将雨水管网、污水管网、再生水管网混接的。
> 违反本条例第三十二条第二款规定，破坏或者损坏供水管网、雨水管网、污水管网、再生水管网及其附属设施的，由水务部门责令改正，恢复原状或者采取其他补救措施，处十万元以下罚款；造成严重后果的，处十万元以上三十万元以下罚款；造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任。

[第 63 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市节水条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五万元以上十万元以下罚款」、2 号「一万元以上五万元以下罚款」、3 号「十万元以上三十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 3 => decide (100000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) ∧
    (amount63 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount63 3 fen = true ↔ 10000000 ≤ fen ∧ fen - 10000000 ≤ 20000000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 4999999, amount63 1 5000000, amount63 1 10000000, amount63 1 10000001) =
    (false, true, true, false) := by decide
example : (amount63 2 999999, amount63 2 1000000, amount63 2 5000000, amount63 2 5000001) =
    (false, true, true, false) := by decide
example : (amount63 3 9999999, amount63 3 10000000, amount63 3 30000000, amount63 3 30000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十四条　违反本条例第三十五条第二款规定，园林绿化用水未采用节水灌溉方式或者未采取其他节水措施，造成浪费用水的，由水务部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
> 违反本条例第三十五条第三款规定，住宅小区、单位内部的景观用水使用地下水、自来水的，由水务部门责令限期改正；逾期不改正的，处一万元以上三万元以下罚款。

[第 64 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市节水条例.lean#L99)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」、2 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount64 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 5000000, amount64 1 5000001) =
    (false, true, true, false) := by decide
example : (amount64 2 999999, amount64 2 1000000, amount64 2 3000000, amount64 2 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　违反本条例第三十六条第一款、第二款规定，工业用水的重复利用率未达到强制性标准且未及时进行技术改造的，或者纯净水生产企业产水率不符合国家和本市有关规定的，由水务部门责令限期改正，处一万元以上十万元以下罚款。
> 违反本条例第三十六条第三款规定，以水为主要原料生成高纯度制剂的单位未回收利用生产后的尾水的，由水务部门责令限期改正，处一万元以上十万元以下罚款。
> 违反本条例第三十六条第四款规定，现场制售饮用水的单位或者个人未安装尾水回收设施对尾水进行利用的，由水务部门责令限期改正；逾期不改正的，责令拆除，处五千元以上二万元以下罚款；未按照规定备案的，由卫生健康部门责令限期改正；逾期不改正的，处一千元以上五千元以下罚款。

[第 65 条 · 罚款金额区间（4 档） · 查看 Lean 形式化](北京市节水条例.lean#L122)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」、2 号「一万元以上十万元以下罚款」、3 号「五千元以上二万元以下罚款」、4 号「一千元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 3 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 4 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount65 2 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount65 3 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) ∧
    (amount65 4 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 999999, amount65 1 1000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide
example : (amount65 2 999999, amount65 2 1000000, amount65 2 10000000, amount65 2 10000001) =
    (false, true, true, false) := by decide
example : (amount65 3 499999, amount65 3 500000, amount65 3 2000000, amount65 3 2000001) =
    (false, true, true, false) := by decide
example : (amount65 4 99999, amount65 4 100000, amount65 4 500000, amount65 4 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十六条　违反本条例第三十七条第一款规定，服务业用水单位未按照规定安装、使用循环用水设施的，由水务部门责令限期改正；逾期不改正的，处一千元以上一万元以下罚款。

[第 66 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市节水条例.lean#L154)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 99999, amount66 1 100000, amount66 1 1000000, amount66 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　违反本条例第三十八条规定，提供洗车服务的用水户未建设、使用循环用水设施或者未按照规定使用再生水的，由水务部门责令限期改正，给予警告；逾期不改正的，处一万元以上五万元以下罚款；未按照规定向水务部门报送已建成循环用水设施的登记表或者提供再生水供水合同的，由水务部门责令限期改正，给予警告；逾期不改正的，处一千元以下罚款。

[第 67 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市节水条例.lean#L171)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 999999, amount67 1 1000000, amount67 1 5000000, amount67 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十八条　违反本条例第三十九条第一款规定，从园林绿化、环境卫生、消防等公共用水设施非法用水的，由水务部门责令停止违法行为，对单位处一万元以上十万元以下罚款，对个人处一千元以上一万元以下罚款。

[第 68 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市节水条例.lean#L188)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」、2 号「一千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) ∧
    (amount68 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 999999, amount68 1 1000000, amount68 1 10000000, amount68 1 10000001) =
    (false, true, true, false) := by decide
example : (amount68 2 99999, amount68 2 100000, amount68 2 1000000, amount68 2 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十九条　违反本条例第五十二条规定，供水单位、用水户擅自停止使用或者拆除水计量设施的，由水务部门责令限期改正，对单位处五千元以上二万元以下罚款，对个人处五百元以上五千元以下罚款；破坏水计量设施准确度的，由水务部门责令限期改正，可以处二千元以下罚款。

[第 69 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市节水条例.lean#L210)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上二万元以下罚款」、2 号「五百元以上五千元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) ∧
    (amount69 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 450000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 499999, amount69 1 500000, amount69 1 2000000, amount69 1 2000001) =
    (false, true, true, false) := by decide
example : (amount69 2 49999, amount69 2 50000, amount69 2 500000, amount69 2 500001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市街道办事处条例](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce)

2019年11月27日通过，2020年1月1日起施行。

> 第九条　街道办事处实行主任负责制。
>
> 本市按照精简、效能、便民的原则，整合相关职能，构建面向人民群众、符合基层事务特点、简约高效的基层治理体制。街道办事处根据本市规定设立民生保障、城市管理、平安建设、社区建设、综合行政执法等工作机构，并做好政务服务、市民活动、诉求处置等工作。
>
> 除法律、法规明确规定外，市、区人民政府工作部门不得要求街道办事处、居民委员会对口设立机构或者加挂牌子。

[第 9 条 · 本条部分规则 · 查看 Lean 形式化](北京市街道办事处条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于第三款。调用者传入市、区政府工作部门要求街道办事处或居民委员会对口设立机构、加挂牌子的事实。
@[reducible]
def requirementBarred (departmentRequires expresslyProvidedByLawOrRegulation : Bool) : Prop :=
  departmentRequires = true ∧ expresslyProvidedByLawOrRegulation = false

theorem requirementBarredWithoutExpressProvision (expressProvision : Bool) :
    requirementBarred true expressProvision ↔ expressProvision = false := by
  simp [requirementBarred]

example : requirementBarred true false := by decide
example : ¬ requirementBarred true true := by decide
example : ¬ requirementBarred false false := by decide
```

</details>

### [北京市见义勇为人员奖励和保护条例](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118)

2000年4月21日通过，2016年11月25日修正。

> 第十条　对事迹特别突出的见义勇为人员，经区人民政府推荐，由市人民政府决定授予"首都见义勇为好市民"称号。

[第 10 条 · 首都见义勇为好市民的授予程序 · 查看 Lean 形式化](北京市见义勇为人员奖励和保护条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于已确认的见义勇为人员，记录本条称号授予的事迹及程序条件。
@[reducible]
def goodCitizenAwardMeetsArticle
    (especiallyOutstanding districtRecommended municipalAwardDecision : Bool) : Prop :=
  especiallyOutstanding = true ∧ districtRecommended = true ∧ municipalAwardDecision = true

theorem districtRecommendationIsNecessary {outstanding recommended decision : Bool}
    (h : goodCitizenAwardMeetsArticle outstanding recommended decision) :
    recommended = true := h.2.1

example : goodCitizenAwardMeetsArticle true true true := by decide
example : ¬ goodCitizenAwardMeetsArticle true false true := by decide
example : ¬ goodCitizenAwardMeetsArticle true true false := by decide
```

</details>

> 第十八条　见义勇为牺牲人员的家属、致残人员及其家属，在支付住房租金、医疗费、子女上学费用等方面有实际困难的，由所在区人民政府给予经济补助。

[第 18 条 · 经济补助 · 查看 Lean 形式化](北京市见义勇为人员奖励和保护条例.lean#L29)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 支出困难限于本条所指住房租金、医疗费、子女上学费用等方面。
@[reducible]
def districtSubsidyRequired
    (familyOfDeceased disabledPerson familyOfDisabled spendingHardship : Bool) : Prop :=
  (familyOfDeceased = true ∨ disabledPerson = true ∨ familyOfDisabled = true) ∧
    spendingHardship = true

theorem subsidyRequiresActualHardship {familyDeceased disabled familyDisabled hardship : Bool}
    (h : districtSubsidyRequired familyDeceased disabled familyDisabled hardship) :
    hardship = true := h.2

example : districtSubsidyRequired false false true true := by decide
example : ¬ districtSubsidyRequired false true false false := by decide
example : ¬ districtSubsidyRequired false false false true := by decide
```

</details>

### [北京市规章设定罚款限额规定](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98)

1996年9月3日通过，2007年3月30日修正。

> 第二条
> 市人民政府制定的规章，对违反行政管理秩序的行为需要设定罚款的，设定罚款的限额为3万元。但对涉及公共安全、生态环境保护、有限自然资源开发利用以及关系人身健康、生命财产安全方面的违反行政管理秩序的行为，可以设定不超过10万元的罚款。

[第 2 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L10)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 是否属于本条列举的特殊事项由外部认定，拟设定的最高金额用元计。 -/
def withinCap (special : Bool) (yuan : Nat) : Prop :=
  yuan ≤ if special then 100000 else 30000

theorem specialOnly (yuan : Nat) :
    (withinCap true yuan ∧ ¬ withinCap false yuan) ↔ 30000 < yuan ∧ yuan ≤ 100000 := by
  simp [withinCap, and_comm]

example : withinCap false 30000 := by simp [withinCap]
example : ¬ withinCap false 30001 := by simp [withinCap]
example : withinCap true 100000 := by simp [withinCap]
example : ¬ withinCap true 100001 := by simp [withinCap]
```

</details>

> 第三条
> 市人民政府制定规章时，可以在前条规定的罚款限额内，根据过罚相当的原则，对公民、法人或者其他组织违反行政管理秩序的行为设定不同幅度的罚款。

[第 3 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L28)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 两个拟定幅度均合法有序。这里只核对过罚相当原则和第二条的金额上限。 -/
def proposedRanges (proportionate : Prop) (special : Bool) (a b : Nat) : Prop :=
  proportionate ∧ withinCap special a ∧ withinCap special b

theorem largerMaximum (special : Bool) (a b : Nat) :
    proposedRanges True special a b ↔ withinCap special (max a b) := by
  simp [proposedRanges, withinCap]
  omega

example : proposedRanges True false 12000 30000 := by simp [proposedRanges, withinCap]
example : ¬ proposedRanges False true 500 700 := by simp [proposedRanges]
example : ¬ proposedRanges True false 30001 20000 := by simp [proposedRanges, withinCap]
```

</details>

> 第四条
> 法律、法规已经设定了罚款，规章需要在其范围内作具体规定的，不适用本规定。

[第 4 条 · 全文 · 查看 Lean 形式化](北京市规章设定罚款限额规定.lean#L46)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- none 只表示第四条排除适用，不表示不受其他限制。 -/
def capCheck (alreadySet specifiesWithin special : Bool) (yuan : Nat) : Option Bool :=
  if alreadySet && specifiesWithin then none
  else some (decide (yuan ≤ if special then 100000 else 30000))

theorem noLocalCapIff (alreadySet specifiesWithin special : Bool) (yuan : Nat) :
    capCheck alreadySet specifiesWithin special yuan = none ↔
      alreadySet = true ∧ specifiesWithin = true := by
  cases alreadySet <;> cases specifiesWithin <;> simp [capCheck]

example : capCheck true true false 60000 = none := by decide
example : capCheck false false false 60000 = some false := by decide
example : capCheck false false true 60000 = some true := by decide
```

</details>

### [北京市轨道交通运营安全条例](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843)

国家库镜像，施行日 2015-05-01。

> 第五十四条　违反本条例第十二条第二款的规定，未申请综合评审或者综合评审不符合试运营条件擅自投入试运营的，由市交通行政主管部门处2万元以上20万元以下罚款；对主要负责人处5000元以上2万元以下罚款。

[第 54 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上20万元以下罚款」、2 号「5000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (5000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount54 2 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 1500000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 1999999, amount54 1 2000000, amount54 1 20000000, amount54 1 20000001) =
    (false, true, true, false) := by decide
example : (amount54 2 499999, amount54 2 500000, amount54 2 2000000, amount54 2 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　违反本条例第十三条第一款的规定，未按照规定对设备设施运行情况和运营状况进行安全监控的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L35)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 1999999, amount55 1 2000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十六条　违反本条例第十四条第一款的规定，未申请综合评审或者经综合评审不符合正式运营条件擅自投入正式运营的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L52)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 1999999, amount56 1 2000000, amount56 1 10000000, amount56 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十七条　违反本条例第十六条的规定，采用不符合相关标准的设备设施，或者未督促生产者、销售者或者安装者采取措施消除缺陷的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 57 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 1999999, amount57 1 2000000, amount57 1 10000000, amount57 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十八条　违反本条例第十七条第一款的规定，影响安全标志和乘客导向标识的识别、设备设施的使用和检修，挤占疏散通道的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。
> 违反本条例第十七条第二款规定的，由城管执法部门依法予以处理。

[第 58 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 1999999, amount58 1 2000000, amount58 1 10000000, amount58 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　违反本条例第十九条第一款的规定，作业单位未经运营单位同意擅自施工影响轨道交通安全的，由市交通行政主管部门责令限期改正，并可对单位处3万元以上30万元以下的罚款，对个人处2000元以上2万元以下的罚款；拒不改正的，市交通行政主管部门可依法查封违法施工作业场所、扣押违法施工作业工具。单位实施以上违法行为的，可对主要负责人依法处2000元以上2万元以下罚款。
> 违反本条例第十九条第一款的规定，作业单位未经相关行政主管部门许可或者未按照许可要求作业的，运营单位有权制止，并报告相关行政主管部门依法予以处理。

[第 59 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L104)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「3万元以上30万元以下的罚款」、2 号「2000元以上2万元以下的罚款」、3 号「2000元以上2万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 300000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 27000000) ∧
    (amount59 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount59 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 2999999, amount59 1 3000000, amount59 1 30000000, amount59 1 30000001) =
    (false, true, true, false) := by decide
example : (amount59 2 199999, amount59 2 200000, amount59 2 2000000, amount59 2 2000001) =
    (false, true, true, false) := by decide
example : (amount59 3 199999, amount59 3 200000, amount59 3 2000000, amount59 3 2000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十条　违反本条例第二十条的规定，在作业过程中或者作业结束后出现危及或者可能危及运营安全情形，作业单位未停止作业或者采取补救措施消除影响的，由市交通行政主管部门责令限期改正，并可对单位处2万元以上20万元以下的罚款，对个人处1000元以上1万元以下的罚款。单位实施以上违法行为的，可对主要负责人依法处1000元以上1万元以下罚款。

[第 60 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L131)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上20万元以下的罚款」、2 号「1000元以上1万元以下的罚款」、3 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 200000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 18000000) ∧
    (amount60 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) ∧
    (amount60 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 1999999, amount60 1 2000000, amount60 1 20000000, amount60 1 20000001) =
    (false, true, true, false) := by decide
example : (amount60 2 99999, amount60 2 100000, amount60 2 1000000, amount60 2 1000001) =
    (false, true, true, false) := by decide
example : (amount60 3 99999, amount60 3 100000, amount60 3 1000000, amount60 3 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十一条　违反本条例第二十三条第一款规定，使用高架桥下空间危害轨道交通运营安全的，产权单位有权制止，由市交通行政主管部门责令限期改正，并可对单位处1万元以上5万元以下的罚款，对个人处500元以上2000元以下的罚款；单位实施以上违法行为的，可对主要负责人依法处2000元以上5000元以下罚款。

[第 61 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L157)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上5万元以下的罚款」、2 号「500元以上2000元以下的罚款」、3 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount61 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset61 (fen : Nat) :
    (amount61 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount61 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) ∧
    (amount61 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount61, decide_eq_true_eq] <;> omega

example : (amount61 1 999999, amount61 1 1000000, amount61 1 5000000, amount61 1 5000001) =
    (false, true, true, false) := by decide
example : (amount61 2 49999, amount61 2 50000, amount61 2 200000, amount61 2 200001) =
    (false, true, true, false) := by decide
example : (amount61 3 199999, amount61 3 200000, amount61 3 500000, amount61 3 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十二条　违反本条例第二十五条第二款的规定，未及时修剪、清除或者改移种植物，危及轨道交通运营安全的，由市交通行政主管部门责令限期改正，并可对单位处2000元以上5000元以下的罚款，对个人处2000元以下的罚款；逾期不改正的，市交通行政主管部门可以依法实施代履行。

[第 62 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L183)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上5000元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 199999, amount62 1 200000, amount62 1 500000, amount62 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十三条　违反本条例第二十六条第一款的规定，妨碍行车瞭望或侵入轨道交通线路限界，由市交通行政主管部门责令限期改正，并可对单位处5000元以上5万元以下的罚款，对个人处2000元以上5000元以下的罚款。逾期不改正的，市交通行政主管部门可以依法代履行。单位实施以上违法行为的，可对主要负责人依法处2000元以上5000元以下罚款。

[第 63 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L200)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「5000元以上5万元以下的罚款」、2 号「2000元以上5000元以下的罚款」、3 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | 3 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000) ∧
    (amount63 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) ∧
    (amount63 3 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 499999, amount63 1 500000, amount63 1 5000000, amount63 1 5000001) =
    (false, true, true, false) := by decide
example : (amount63 2 199999, amount63 2 200000, amount63 2 500000, amount63 2 500001) =
    (false, true, true, false) := by decide
example : (amount63 3 199999, amount63 3 200000, amount63 3 500000, amount63 3 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十四条　违反本条例第二十七条规定，危害轨道交通设备设施安全的，轨道交通产权单位和运营单位有权予以制止，由市交通行政主管部门责令改正，并可以对单位处1万元以上5万元以下的罚款，对个人处500元以上2000元以下的罚款；违反治安管理的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。

[第 64 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L226)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「1万元以上5万元以下的罚款」、2 号「500元以上2000元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount64 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (500 * 100 ≤ fen ∧ fen ≤ 2000 * 100)
  | _ => false

theorem offset64 (fen : Nat) :
    (amount64 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount64 2 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount64, decide_eq_true_eq] <;> omega

example : (amount64 1 999999, amount64 1 1000000, amount64 1 5000000, amount64 1 5000001) =
    (false, true, true, false) := by decide
example : (amount64 2 49999, amount64 2 50000, amount64 2 200000, amount64 2 200001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十五条　违反本条例第三十条规定，运营单位未履行安全运营职责的，由市交通行政管理部门责令限期改正，逾期不改正的，处2万元以上10万元以下罚款，可以对主要负责人依法处2000元以上5000元以下罚款。

[第 65 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L248)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount65 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset65 (fen : Nat) :
    (amount65 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount65 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount65, decide_eq_true_eq] <;> omega

example : (amount65 1 1999999, amount65 1 2000000, amount65 1 10000000, amount65 1 10000001) =
    (false, true, true, false) := by decide
example : (amount65 2 199999, amount65 2 200000, amount65 2 500000, amount65 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十六条　违反本条例第三十一条第一款规定，运营单位未按规定开展从业人员安全教育的，由市交通行政管理部门责令限期改正，逾期不改正的，处2000元以上2万元以下罚款，可以对主要负责人处2000元以上5000元以下罚款。

[第 66 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L270)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上2万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount66 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 20000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset66 (fen : Nat) :
    (amount66 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000) ∧
    (amount66 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount66, decide_eq_true_eq] <;> omega

example : (amount66 1 199999, amount66 1 200000, amount66 1 2000000, amount66 1 2000001) =
    (false, true, true, false) := by decide
example : (amount66 2 199999, amount66 2 200000, amount66 2 500000, amount66 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十七条　违反本条例第三十三条的规定，未按照规定提供信息服务的，由市交通行政主管部门责令限期改正；逾期不改正的，处2000元以上5000元以下罚款。

[第 67 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L292)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount67 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset67 (fen : Nat) :
    (amount67 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount67, decide_eq_true_eq] <;> omega

example : (amount67 1 199999, amount67 1 200000, amount67 1 500000, amount67 1 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十八条　违反本条例第三十四条规定，未按规定制定、执行安全防护方案的，由市交通行政管理部门责令限期改正，逾期不改正的，处2万元以上10万元以下罚款，可以对主要负责人依法处2000元以上5000元以下罚款。

[第 68 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L309)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」、2 号「2000元以上5000元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount68 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | 2 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset68 (fen : Nat) :
    (amount68 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) ∧
    (amount68 2 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount68, decide_eq_true_eq] <;> omega

example : (amount68 1 1999999, amount68 1 2000000, amount68 1 10000000, amount68 1 10000001) =
    (false, true, true, false) := by decide
example : (amount68 2 199999, amount68 2 200000, amount68 2 500000, amount68 2 500001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十九条　违反本条例第四十三条第一项至第十项规定的，运营单位有权制止；违反治安管理的，由公安机关依法处理；构成犯罪的，依法追究刑事责任。
> 违反本条例第四十三条第十一项至第十五项规定的，运营单位有权制止，由市交通行政主管部门予以警告，并可处50元以上1000元以下罚款。
> 违反本条例第四十三条第十六项规定的，运营单位有权制止，由市交通行政主管部门没收派发的广告等物品，处100元以上1000元以下罚款；情节严重的，处1000元以上1万元以下罚款。

[第 69 条 · 罚款金额区间（3 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L331)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「50元以上1000元以下罚款」、2 号「100元以上1000元以下罚款」、3 号「1000元以上1万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount69 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (50 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 2 => decide (100 * 100 ≤ fen ∧ fen ≤ 1000 * 100)
  | 3 => decide (1000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset69 (fen : Nat) :
    (amount69 1 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 95000) ∧
    (amount69 2 fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000) ∧
    (amount69 3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000) := by
  refine ⟨?_, ?_, ?_⟩
  all_goals simp only [amount69, decide_eq_true_eq] <;> omega

example : (amount69 1 4999, amount69 1 5000, amount69 1 100000, amount69 1 100001) =
    (false, true, true, false) := by decide
example : (amount69 2 9999, amount69 2 10000, amount69 2 100000, amount69 2 100001) =
    (false, true, true, false) := by decide
example : (amount69 3 99999, amount69 3 100000, amount69 3 1000000, amount69 3 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十条　违反本条例第四十七条的规定，运营单位未按照规定组织开展应急演练，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 70 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L359)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount70 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset70 (fen : Nat) :
    (amount70 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount70, decide_eq_true_eq] <;> omega

example : (amount70 1 1999999, amount70 1 2000000, amount70 1 10000000, amount70 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第七十一条　违反本条例第五十条的规定，未按照规定发布信息的，由市交通行政主管部门责令限期改正；逾期不改正的，处2万元以上10万元以下罚款。

[第 71 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市轨道交通运营安全条例.lean#L376)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「2万元以上10万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount71 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset71 (fen : Nat) :
    (amount71 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount71, decide_eq_true_eq] <;> omega

example : (amount71 1 1999999, amount71 1 2000000, amount71 1 10000000, amount71 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市道路运输条例](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc)

国家库镜像公布日 2021-09-24，施行日 2021-09-24。

> 第三十四条　道路运输货运代理经营者和机动车综合性能检测机构，应当依法办理工商、税务登记手续；自取得营业执照之日起十五日内持相关登记证件向所在地的道路运输管理机构备案，并接受备案机构的监督管理；备案信息发生变更的，应当自变更之日起十五日内向原备案机构办理变更备案手续。
> 国家另有规定的，按照国家规定执行。

[第 34 条 · 原定期限余量（2 项） · 查看 Lean 形式化](北京市道路运输条例.lean#L125)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「自取得营业执照之日起十五日内」、2 号「自变更之日起十五日内」。按原文选择事项，true 代表明写工作日，false 代表只写日。输入依适用口径已计入的天数，起算、日历折算、顺延和例外另行处理。
余量为负表示超过原定日数。事项或单位不匹配时返回 none。 -/
def daysLeft34 (item : Nat) (workingDays : Bool) (elapsed : Nat) : Option Int :=
  match item, workingDays with
  | 1, false => some (15 - (elapsed : Int))
  | 2, false => some (15 - (elapsed : Int))
  | _, _ => none

theorem notOverdue34 (elapsed : Nat) :
    ((∃ r : Int, daysLeft34 1 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) ∧
    ((∃ r : Int, daysLeft34 2 false elapsed = some r ∧ 0 ≤ r) ↔ elapsed ≤ 15) := by
  refine ⟨?_, ?_⟩
  all_goals simp [daysLeft34] <;> omega

example : (daysLeft34 1 false 14, daysLeft34 1 false 15, daysLeft34 1 false 16, daysLeft34 1 true 15) =
    (some 1, some 0, some (-1), none) := by decide
example : (daysLeft34 2 false 14, daysLeft34 2 false 15, daysLeft34 2 false 16, daysLeft34 2 true 15) =
    (some 1, some 0, some (-1), none) := by decide
```

</details>

> 第五十五条　违反本条例的规定，未经许可擅自从事客运经营或者货运经营的，由道路运输管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足二万元的，处三万元以上十万元以下的罚款；构成犯罪的，依法追究刑事责任。

[第 55 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上十万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 2999999, amount55 1 3000000, amount55 1 10000000, amount55 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十六条　违反本条例的规定，未经许可擅自从事道路运输场站经营的，由道路运输管理机构责令停止经营；有违法所得的，没收违法所得，处违法所得二倍以上十倍以下的罚款；没有违法所得或者违法所得不足一万元的，处二万元以上五万元以下的罚款；构成犯罪的，依法追究刑事责任。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上五万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 3000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 1999999, amount56 1 2000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十九条　违反本条例的规定，客运经营者有下列情形之一的，由道路运输管理机构责令改正，处一千元以上三千元以下的罚款；严重影响客运市场秩序的，由原许可机关吊销道路运输经营许可证：
> （一）强迫旅客乘车、甩客或者转由他人运送的；
> （二）班线客运经营者违反统一售票制度擅自在站外组织客源的；
> （三）班线客运经营者不按照许可的线路、场站或者核准的经营范围、班次和时间运营的；
> （四）班线客运经营者站外上客或者沿途揽客的；
> （五）班线客运经营者未经批准擅自停业或者歇业的；
> （六）包车客运经营者承运包车合同之外的旅客的；
> （七）跨省市客运的运营线路一端不在车籍所在地的。

[第 59 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上三千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount59 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset59 (fen : Nat) :
    (amount59 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount59, decide_eq_true_eq] <;> omega

example : (amount59 1 99999, amount59 1 100000, amount59 1 300000, amount59 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十条　违反本条例的规定，道路运输场站经营者允许非法的道路运输经营者或者车辆进站从事经营活动的，由道路运输管理机构责令改正，处一万元以上三万元以下的罚款。

[第 60 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L71)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount60 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset60 (fen : Nat) :
    (amount60 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount60, decide_eq_true_eq] <;> omega

example : (amount60 1 999999, amount60 1 1000000, amount60 1 3000000, amount60 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十二条　违反本条例的规定，道路运输货运代理经营者将受理的货物运输业务交给不具有相应合法资格的货运经营者承运的，由道路运输管理机构责令改正，处一千元以上三千元以下的罚款。

[第 62 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L88)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一千元以上三千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount62 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (1000 * 100 ≤ fen ∧ fen ≤ 3000 * 100)
  | _ => false

theorem offset62 (fen : Nat) :
    (amount62 1 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 200000) := by
  all_goals simp only [amount62, decide_eq_true_eq] <;> omega

example : (amount62 1 99999, amount62 1 100000, amount62 1 300000, amount62 1 300001) =
    (false, true, true, false) := by decide
```

</details>

> 第六十三条　违反本条例的规定，机动车维修经营者有下列情形之一的，由道路运输管理机构责令改正；逾期未改正的，处二千元以上五千元以下的罚款；严重侵犯消费者合法权益的，由道路运输管理机构处五日以上十五日以下的停业整顿：
> （一）未按照规定执行机动车配件采购、检验、使用和公示制度的；
> （二）未按照规定分项计算工时费、材料费或者将结算清单交付托修方的；
> （三）使用的机动车维修设备不符合国家和本市相关标准的。

[第 63 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市道路运输条例.lean#L105)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount63 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset63 (fen : Nat) :
    (amount63 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 300000) := by
  all_goals simp only [amount63, decide_eq_true_eq] <;> omega

example : (amount63 1 199999, amount63 1 200000, amount63 1 500000, amount63 1 500001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市野生动物保护管理条例](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c)

国家库镜像公布日 2025-05-30，施行日 2025-05-30。

> 第三十六条　违反本条例第十五条第五项规定，以收容救护为名从事买卖野生动物及其制品的，没收野生动物及其制品、没收违法所得，并处野生动物及其制品价值二倍以上二十倍以下罚款。
> 违反本条例第十五条其他规定之一，未按照规定开展野生动物收容救护工作的，处一万元以上五万元以下罚款。

[第 36 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市野生动物保护管理条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount36 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset36 (fen : Nat) :
    (amount36 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount36, decide_eq_true_eq] <;> omega

example : (amount36 1 999999, amount36 1 1000000, amount36 1 5000000, amount36 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十七条　违反本条例第十六条第二款规定，擅自实施放生活动的，处二千元以上一万元以下罚款。

[第 37 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市野生动物保护管理条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount37 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset37 (fen : Nat) :
    (amount37 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount37, decide_eq_true_eq] <;> omega

example : (amount37 1 199999, amount37 1 200000, amount37 1 1000000, amount37 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第三十九条　违反本条例第二十四条规定，未按照规定从事人工繁育野生动物活动的，处二万元以上十万元以下罚款。

[第 39 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市野生动物保护管理条例.lean#L48)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount39 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (20000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset39 (fen : Nat) :
    (amount39 1 fen = true ↔ 2000000 ≤ fen ∧ fen - 2000000 ≤ 8000000) := by
  all_goals simp only [amount39, decide_eq_true_eq] <;> omega

example : (amount39 1 1999999, amount39 1 2000000, amount39 1 10000000, amount39 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十条　违反本条例第二十六条第一款、第四款规定，食用或者为食用购买北京市重点保护水生野生动物及其制品的，责令停止违法行为，给予批评教育，没收野生动物及其制品；情节严重的，并处野生动物及其制品价值一倍以上五倍以下罚款。
> 违反本条例第二十六条第二款规定，以食用为目的猎捕在野外环境自然生长繁殖的北京市重点保护水生野生动物的，没收猎获物、猎捕工具和违法所得；情节严重的，并处猎获物价值一倍以上五倍以下罚款，没有猎获物或者猎获物价值不足二千元的，并处二千元以上一万元以下罚款。以食用为目的交易、运输在野外环境自然生长繁殖的北京市重点保护水生野生动物的，没收野生动物；情节严重的，并处野生动物价值一倍以上五倍以下罚款。
> 违反本条例第二十六条第三款、第二十七条规定，以食用为目的生产、经营使用北京市重点保护水生野生动物及其制品制作的食品的，给予批评教育，没收野生动物及其制品和违法所得；情节严重的，并处违法所得一倍以上十倍以下罚款。

[第 40 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市野生动物保护管理条例.lean#L65)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「二千元以上一万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount40 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (2000 * 100 ≤ fen ∧ fen ≤ 10000 * 100)
  | _ => false

theorem offset40 (fen : Nat) :
    (amount40 1 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 800000) := by
  all_goals simp only [amount40, decide_eq_true_eq] <;> omega

example : (amount40 1 199999, amount40 1 200000, amount40 1 1000000, amount40 1 1000001) =
    (false, true, true, false) := by decide
```

</details>

> 第四十一条　违反本条例第二十八条规定，为违法买卖陆生野生动物及其制品、列入名录水生野生动物及其制品提供交易服务，或者为违法买卖以陆生野生动物及其制品、列入名录水生野生动物及其制品为原材料制作的食品提供交易服务的，责令停止违法行为，限期改正，没收违法所得，并处违法所得二倍以上十倍以下罚款；没有违法所得或者违法所得不足五千元的，处一万元以上十万元以下罚款。

[第 41 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市野生动物保护管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount41 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset41 (fen : Nat) :
    (amount41 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 9000000) := by
  all_goals simp only [amount41, decide_eq_true_eq] <;> omega

example : (amount41 1 999999, amount41 1 1000000, amount41 1 10000000, amount41 1 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市长城保护条例](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8)

国家库镜像公布日 2025-11-28，施行日 2026-03-01。

> 第二十二条　禁止在长城上从事下列活动：
> （一）取土、取砖（石）或者种植作物；
> （二）刻划、涂污；
> （三）用火；
> （四）架设、安装与长城保护无关的设施、设备；
> （五）驾驶交通工具，或者利用交通工具等跨越长城；
> （六）展示可能损坏长城的器具；
> （七）有组织地在未辟为参观游览区的长城举行活动；
> （八）文物保护有关法律、行政法规禁止的其他活动。
> 禁止在长城本体外种植对长城本体造成挤压或者破坏的树木。
> 违反本条第一款第一项、第二项，以及第四项至第七项规定的，依照有关法律、行政法规给予处罚。
> 违反本条第一款第三项和第二款规定的，由区文物部门责令改正，给予警告；情节严重的，对单位处一万元以上五万元以下的罚款，对个人处一千元以上五千元以下的罚款。

[第 22 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市长城保护条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下的罚款」、2 号「一千元以上五千元以下的罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount22 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | 2 => decide (1000 * 100 ≤ fen ∧ fen ≤ 5000 * 100)
  | _ => false

theorem offset22 (fen : Nat) :
    (amount22 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) ∧
    (amount22 2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 400000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount22, decide_eq_true_eq] <;> omega

example : (amount22 1 999999, amount22 1 1000000, amount22 1 5000000, amount22 1 5000001) =
    (false, true, true, false) := by decide
example : (amount22 2 99999, amount22 2 100000, amount22 2 500000, amount22 2 500001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市院前医疗急救服务条例](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8)

国家库镜像公布日 2021-05-27，施行日 2021-05-27。

> 第五十二条　院前医疗急救机构违反本条例第十八条第一款，拒不配合日常监督检查和定期考核的，由市或者区卫生健康部门责令改正，处三万元以上五万元以下罚款，并根据情节对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 52 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L13)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「三万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount52 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (30000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset52 (fen : Nat) :
    (amount52 1 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 2000000) := by
  all_goals simp only [amount52, decide_eq_true_eq] <;> omega

example : (amount52 1 2999999, amount52 1 3000000, amount52 1 5000000, amount52 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十四条　急救人员违反本条例第二十一条、第二十三条，提供服务不符合规定的，由市或者区卫生健康部门责令改正，并可对院前医疗急救机构处一万元以上三万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 54 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L30)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount54 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | _ => false

theorem offset54 (fen : Nat) :
    (amount54 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) := by
  all_goals simp only [amount54, decide_eq_true_eq] <;> omega

example : (amount54 1 999999, amount54 1 1000000, amount54 1 3000000, amount54 1 3000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十五条　院前医疗急救机构违反本条例第二十二条，不按照规定转运患者的，由市或者区卫生健康部门责令改正，并处一万元以上三万元以下罚款；造成严重后果的，处三万元以上十万元以下罚款，并对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 55 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L47)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上三万元以下罚款」、2 号「三万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount55 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (30000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset55 (fen : Nat) :
    (amount55 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 2000000) ∧
    (amount55 2 fen = true ↔ 3000000 ≤ fen ∧ fen - 3000000 ≤ 7000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount55, decide_eq_true_eq] <;> omega

example : (amount55 1 999999, amount55 1 1000000, amount55 1 3000000, amount55 1 3000001) =
    (false, true, true, false) := by decide
example : (amount55 2 2999999, amount55 2 3000000, amount55 2 10000000, amount55 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十六条　院内医疗急救机构违反本条例第二十三条、第二十四条，不按照规定与院前医疗急救机构交接急、危、重患者信息或者拒不接收院前医疗急救机构转运的急、危、重患者的，由市或者区卫生健康部门处一万元以上五万元以下罚款。

[第 56 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L69)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount56 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset56 (fen : Nat) :
    (amount56 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount56, decide_eq_true_eq] <;> omega

example : (amount56 1 999999, amount56 1 1000000, amount56 1 5000000, amount56 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十七条　院前医疗急救机构违反本条例第二十五条第二款，停业、中断服务前未按照规定报告的，由市或者区卫生健康部门处一万元以上五万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。

[第 57 条 · 罚款金额区间（1 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L86)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「一万元以上五万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount57 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (10000 * 100 ≤ fen ∧ fen ≤ 50000 * 100)
  | _ => false

theorem offset57 (fen : Nat) :
    (amount57 1 fen = true ↔ 1000000 ≤ fen ∧ fen - 1000000 ≤ 4000000) := by
  all_goals simp only [amount57, decide_eq_true_eq] <;> omega

example : (amount57 1 999999, amount57 1 1000000, amount57 1 5000000, amount57 1 5000001) =
    (false, true, true, false) := by decide
```

</details>

> 第五十八条　院前医疗急救机构及其工作人员违反本条例第二十八条第一款规定，使用院前救护车从事院前医疗急救服务以外其他活动的，由市或者区卫生健康部门责令改正，并可处五千元以上三万元以下罚款；造成严重后果的，并对直接负责的主管人员和其他直接责任人员依法给予处分。
> 任何单位或者个人违反本条例第二十八条第二款规定，擅自配置、使用院前救护车或者使用假院前救护车提供院前医疗急救服务的，由区卫生健康部门予以取缔，没收违法所得及其药品、器械，并处五万元以上十万元以下罚款；非法安装警报器、标志灯具的，由公安机关交通管理部门依法强制拆除、收缴，并处罚款。

[第 58 条 · 罚款金额区间（2 档） · 查看 Lean 形式化](北京市院前医疗急救服务条例.lean#L103)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 1 号「五千元以上三万元以下罚款」、2 号「五万元以上十万元以下罚款」。先确定对应情形，再按分输入金额。未列档号返回 false。 -/
def amount58 (band fen : Nat) : Bool :=
  match band with
  | 1 => decide (5000 * 100 ≤ fen ∧ fen ≤ 30000 * 100)
  | 2 => decide (50000 * 100 ≤ fen ∧ fen ≤ 100000 * 100)
  | _ => false

theorem offset58 (fen : Nat) :
    (amount58 1 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 2500000) ∧
    (amount58 2 fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 5000000) := by
  refine ⟨?_, ?_⟩
  all_goals simp only [amount58, decide_eq_true_eq] <;> omega

example : (amount58 1 499999, amount58 1 500000, amount58 1 3000000, amount58 1 3000001) =
    (false, true, true, false) := by decide
example : (amount58 2 4999999, amount58 2 5000000, amount58 2 10000000, amount58 2 10000001) =
    (false, true, true, false) := by decide
```

</details>

### [北京市集体合同条例](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016)

2005年7月22日通过，2005年11月1日起施行。

> 第十条　用人单位和职工一方可以委托本单位以外的有关专业人员作为本方协商代表参加协商，委托人数不得超过本方协商代表的三分之一。
>
> 首席代表不得由非本单位人员担任。

[第 10 条 · 全文 · 查看 Lean 形式化](北京市集体合同条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 外聘人员的专业资格由调用方先核实。
@[reducible]
def delegationComposition (total external : Nat) (chiefInternal : Bool) : Prop :=
  0 < total ∧ 3 * external ≤ total ∧ chiefInternal = true

theorem externalDelegatesRequireInternalChief {total external : Nat} {chiefInternal : Bool}
    (h : delegationComposition total external chiefInternal) :
    chiefInternal = true ∧ external ≤ total / 3 := by
  obtain ⟨_, cap, chief⟩ := h
  exact ⟨chief, by omega⟩

example : delegationComposition 6 2 true := by decide
example : ¬ delegationComposition 5 2 true := by decide
example : ¬ delegationComposition 6 2 false := by decide
```

</details>

> 第十七条　职工一方的协商代表履行协商代表职责期间，用人单位不得随意变更职工协商代表的工作岗位。因工作需要确需变更协商代表的工作岗位，应当事先征求本单位工会的意见，并征得职工本人同意。

[第 17 条 · 全文 · 查看 Lean 形式化](北京市集体合同条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于本单位职工一方的协商代表履职期间变更岗位。
@[reducible]
def reassignmentMeetsArticle (workNecessity priorUnionConsultation employeeConsent : Bool) : Prop :=
  workNecessity = true ∧ priorUnionConsultation = true ∧ employeeConsent = true

theorem reassignmentNeedsConsultationAndConsent (consulted consent : Bool) :
    reassignmentMeetsArticle true consulted consent ↔
      consulted = true ∧ consent = true := by
  simp [reassignmentMeetsArticle]

example : reassignmentMeetsArticle true true true := by decide
example : ¬ reassignmentMeetsArticle true true false := by decide
example : ¬ reassignmentMeetsArticle true false true := by decide
```

</details>

> 第十八条　职工一方的协商代表在履行协商代表职责期间，劳动合同期限届满，协商代表本人要求顺延劳动合同期限的，用人单位应当将其劳动合同期限顺延至完成履行协商代表职责之时。

[第 18 条 · 全文 · 查看 Lean 形式化](北京市集体合同条例.lean#L50)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 限于职工一方的协商代表，届满事实以其履职状态为准。
@[reducible]
def mustExtendUntilDutiesComplete (expiryDuringDuties requestedByRepresentative : Bool) : Prop :=
  expiryDuringDuties = true ∧ requestedByRepresentative = true

theorem requestTriggersExtensionDuringDuties (expiryDuringDuties : Bool) :
    mustExtendUntilDutiesComplete expiryDuringDuties true ↔ expiryDuringDuties = true := by
  simp [mustExtendUntilDutiesComplete]

example : mustExtendUntilDutiesComplete true true := by decide
example : ¬ mustExtendUntilDutiesComplete true false := by decide
example : ¬ mustExtendUntilDutiesComplete false true := by decide
```

</details>

> 第十九条　职工一方协商代表在履行协商代表职责期间，用人单位不得解除其劳动合同，但有下列情形的除外：
>
> （一）严重违反劳动纪律或者用人单位依法制定的规章制度的；
>
> （二）严重失职、营私舞弊，对用人单位利益造成重大损害的；
>
> （三）被依法追究刑事责任的。

[第 19 条 · 全文 · 查看 Lean 形式化](北京市集体合同条例.lean#L67)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 适用于履职中的职工方代表。这里只判断第十九条的禁止及例外。
@[reducible]
def terminationBarred
    (seriousRulesBreach seriousDerelictionOrMalpractice majorHarm criminalLiability : Bool) :
    Prop :=
  ¬ (seriousRulesBreach = true ∨
    (seriousDerelictionOrMalpractice = true ∧ majorHarm = true) ∨ criminalLiability = true)

theorem misconductWithoutMajorHarmKeepsProtection :
    terminationBarred false true false false := by decide

example : terminationBarred false false false false := by decide
example : ¬ terminationBarred false true true false := by decide
example : ¬ terminationBarred false false false true := by decide
```

</details>

### [北京市非机动车管理条例](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2)

2018年9月28日通过，2025年11月28日修订。

> 第十一条　电动自行车电池超过生产日期五年的，应当进行安全性评估；未通过安全性评估的，应当停止使用。

[第 11 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 比较日与电池生产日期的第五个周年日。 -/
def assessmentRequired (relativeToFifthAnniversary : Ordering) : Prop :=
  relativeToFifthAnniversary = .gt

/-- 输入表示已有安全性评估认定电池未通过。 -/
def batteryUseMustStop (failedAssessment : Prop) : Prop :=
  failedAssessment

theorem failedAssessmentAtFiveYears (failedAssessment : Prop) (failed : failedAssessment) :
    ¬ assessmentRequired .eq ∧ batteryUseMustStop failedAssessment := by
  simp [assessmentRequired, batteryUseMustStop, failed]

example : assessmentRequired .gt := rfl

example : ¬ assessmentRequired .lt ∧ ¬ batteryUseMustStop False := by
  simp [assessmentRequired, batteryUseMustStop]
```

</details>

> 第十五条　申请非机动车注册登记的，应当自购车之日起十五日内到公安机关交通管理部门申请登记，现场交验车辆，并提交所有人身份证明、车辆合格证以及购车凭证等车辆来历证明。申请人为单位的，还应当说明车辆用途。

[第 15 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L32)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 输入为按购车日起算的法定日次，第一日记作 1。 -/
def registrationWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 15

theorem registrationDays (day : Nat) :
    registrationWithinDeadline day ↔ ∃ offset < 15, day = offset + 1 := by
  unfold registrationWithinDeadline
  constructor
  · intro bounds
    exact ⟨day - 1, by omega, by omega⟩
  · rintro ⟨offset, beforeDeadline, rfl⟩
    omega

example : registrationWithinDeadline 15 := by
  unfold registrationWithinDeadline
  decide

example : ¬ registrationWithinDeadline 16 := by
  unfold registrationWithinDeadline
  decide
```

</details>

> 第十六条　已注册登记的非机动车，所有人信息等登记事项发生改变或者所有权转让的，应当按照规定在三十日内向公安机关交通管理部门申请变更或者转让登记。

[第 16 条 · 第一款（节选） · 查看 Lean 形式化](北京市非机动车管理条例.lean#L57)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第一款规定的申请义务，事实以是否已经发生为准。 -/
def changeOrTransferApplicationRequired (registered detailsChanged transferred : Prop) : Prop :=
  registered ∧ (detailsChanged ∨ transferred)

/-- 输入为相应事项发生后按规定起算的法定日次。 -/
def changeOrTransferWithinDeadline (day : Nat) : Prop :=
  1 ≤ day ∧ day ≤ 30

theorem transferOnLastDay (registered transferred : Prop)
    (registration : registered) (transfer : transferred) :
    changeOrTransferApplicationRequired registered False transferred ∧
      changeOrTransferWithinDeadline 30 := by
  refine ⟨⟨registration, Or.inr transfer⟩, ?_⟩
  unfold changeOrTransferWithinDeadline
  decide

example : changeOrTransferApplicationRequired True True False := by
  exact ⟨trivial, Or.inl trivial⟩

example : ¬ changeOrTransferApplicationRequired False False True ∧
    ¬ changeOrTransferWithinDeadline 31 := by
  simp [changeOrTransferApplicationRequired, changeOrTransferWithinDeadline]
```

</details>

> 第二十四条　驾驶电动自行车、残疾人机动轮椅车上道路行驶，除遵守本条例第二十二条、第二十三条的规定外，还应当遵守下列规定：
>
> （一）驾驶人年满十六周岁；
>
> （二）保持车辆的制动、鸣号、夜间反光装置等安全设备性能正常；
>
> （三）成年人驾驶电动自行车的，可以在驾驶人座位后部的固定座椅内载一名十六周岁以下的未成年人；
>
> （四）驾驶、乘坐电动自行车应当规范佩戴符合国家标准并经过强制性产品认证的乘员头盔。

[第 24 条 · 第一项、第三项 · 查看 Lean 形式化](北京市非机动车管理条例.lean#L84)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/-- 第一项按驾驶人已满的周岁数计。 -/
def driverAgeMet (age : Nat) : Prop := 16 ≤ age

/-- 限电动自行车第三项所列的单人载乘情形。乘客是否属于条文规定的
“十六周岁以下的未成年人”作为外部输入，避免把年龄界限的解释写进模型。
rearFixedSeat 表示座椅固定在驾驶人座位后部。 -/
def singlePassengerAllowed (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) : Prop :=
  adultDriver ∧ rearFixedSeat ∧ qualifyingMinor ∧ passengers = 1

theorem passengerConditions (adultDriver rearFixedSeat qualifyingMinor : Prop)
    (passengers : Nat) (h : rearFixedSeat) (q : qualifyingMinor) :
    singlePassengerAllowed adultDriver rearFixedSeat qualifyingMinor passengers ↔
      adultDriver ∧ passengers = 1 := by
  simp [singlePassengerAllowed, h, q]

example : driverAgeMet 16 ∧ ¬ driverAgeMet 15 := by simp [driverAgeMet]
example : singlePassengerAllowed True True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True True 2 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True False True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed False True True 1 := by simp [singlePassengerAllowed]
example : ¬ singlePassengerAllowed True True False 1 := by simp [singlePassengerAllowed]
```

</details>

### [北京市非物质文化遗产条例](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912)

2019年1月20日通过，2019年6月1日起施行。

> 第二十条　市、区文化和旅游主管部门应当将经专家评审拟列入本级代表性项目名录的项目予以公示。公示时间不得少于二十日。
> 公示期间，公民、法人和其他组织可以向文化和旅游主管部门书面提出异议。文化和旅游主管部门经审查认为有必要的，应当组织专家进行复审，并将复审意见予以反馈。

[第 20 条 · 第一款 · 查看 Lean 形式化](北京市非物质文化遗产条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 限于经专家评审拟列入本级名录项目的公示。days 是按适用规则计算的公示天数。 -/
def minimumNoticeMet (days : Nat) : Bool :=
  decide (20 ≤ days)

theorem minimumNoticeBoundary :
    minimumNoticeMet 20 = true ∧
      ∀ days, days < 20 → minimumNoticeMet days = false := by
  constructor
  · decide
  · intro days short
    simp [minimumNoticeMet, Nat.not_le.mpr short]

example : minimumNoticeMet 20 = true := by decide
example : minimumNoticeMet 19 = false := by decide
```

</details>

> 第二十二条　市、区文化和旅游主管部门对代表性项目可以认定代表性传承人。代表性传承人可以是个人或者团体。
> 代表性传承人应当符合下列条件：
> （一）熟练掌握其传承的非物质文化遗产；
> （二）在特定领域内具有公认的代表性，并在一定区域内具有较大影响；
> （三）积极开展传承活动。
> 同一个代表性项目有两个以上个人或者团体符合前款规定条件的，可以同时认定为代表性传承人。

[第 22 条 · 第二款 · 查看 Lean 形式化](北京市非物质文化遗产条例.lean#L31)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 项目已为代表性项目，候选人为个人或团体。此处检查第二款条件；
   主管部门是否作出认定，以及能否同时认定多个候选人，另行判断。 -/
def meetsInheritorConditions (proficient recognizedInField influentialInArea active : Bool) : Bool :=
  proficient && recognizedInField && influentialInArea && active

theorem inheritorConditionsRequireAllFacts (p r i a : Bool) :
    meetsInheritorConditions p r i a = true ↔
      p = true ∧ r = true ∧ i = true ∧ a = true := by
  simp [meetsInheritorConditions, and_assoc]

example : meetsInheritorConditions true true true true = true := by decide
example : meetsInheritorConditions true true false true = false := by decide
```

</details>

> 第二十三条　传承代表性项目的个人或者团体可以向市、区文化和旅游主管部门申请成为代表性传承人；公民、法人和其他组织征得被推荐人书面同意，可以向文化和旅游主管部门推荐代表性传承人。
> 市、区文化和旅游主管部门参照本条例代表性项目评审的有关规定认定代表性传承人并予以公布。

[第 23 条 · 第一款 · 查看 Lean 形式化](北京市非物质文化遗产条例.lean#L53)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
/- 申请人按条文为个人或团体，推荐人按条文为公民、法人或其他组织；
   两种路径均以向本款对应的主管部门提交为前提。 -/
inductive SubmissionRoute where
  | application (transmitsRepresentativeProject : Bool)
  | recommendation (candidateWrittenConsent : Bool)

def submissionConditionMet : SubmissionRoute → Bool
  | .application transmits => transmits
  | .recommendation consent => consent

theorem recommendationRequiresWrittenConsent (consent : Bool) :
    submissionConditionMet (.recommendation consent) = true ↔ consent = true :=
  Iff.rfl

example : submissionConditionMet (.recommendation true) = true := by decide
example : submissionConditionMet (.recommendation false) = false := by decide
example : submissionConditionMet (.application true) = true := by decide
example : submissionConditionMet (.application false) = false := by decide
```

</details>

### [北京经济技术开发区条例](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb)

1995年4月14日通过，1995年6月1日起施行。

> 第十一条
> 本市有关部门在开发区设立分支机构，必须经开发区管委会同意，并报市人民政府批准。

[第 11 条 · 全文 · 查看 Lean 形式化](北京经济技术开发区条例.lean#L11)

<details>
<summary>展开本条 Lean 代码</summary>

```lean
-- 适用于本市有关部门在开发区设立分支机构。市政府批准参数表示已报请并获得批准。
@[reducible]
def branchMeetsApprovalRequirements (committeeConsent cityApproval : Bool) : Prop :=
  committeeConsent = true ∧ cityApproval = true

theorem branchRequiresBothApprovals {committeeConsent cityApproval : Bool}
    (h : branchMeetsApprovalRequirements committeeConsent cityApproval) :
    committeeConsent = true ∧ cityApproval = true := h

example : branchMeetsApprovalRequirements true true := by decide
example : ¬ branchMeetsApprovalRequirements true false := by decide
example : ¬ branchMeetsApprovalRequirements false true := by decide
```

</details>

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中关村国家自主创新示范区条例](原文/中关村国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D) | 68 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L11) · [2](中关村国家自主创新示范区条例.lean#L11) · [3](中关村国家自主创新示范区条例.lean#L32) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L12) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L31) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L12) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L12) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L13) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L31) · [第 10 条 · 直接负责事项](条文补录801.lean#L11) · [第 11 条 · 分句条件义务](条文补录601.lean#L14) · [第 12 条 · 可选行为记录](条文补录9901.lean#L12) · [第 13 条 · 条件授权分支核对](条文补录3701.lean#L12) · [第 14 条 · 条件许可行为](条文补录901.lean#L12) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L27) · [第 16 条 · 选择分支的明文例外](条文补录11501.lean#L12) · [第 17 条 · 许可条件与方式](条文补录2101.lean#L12) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L28) · [第 19 条 · 鼓励事项](条文补录1501.lean#L12) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L12) · [第 21 条 · 阶段义务](条文补录501.lean#L15) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L11) · [第 23 条 · 并列三项任务](条文补录1101.lean#L13) · [第 24 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L50) · [第 25 条 · 鼓励事项](条文补录1501.lean#L26) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L12) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L12) · [第 28 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L12) · [第 29 条 · 义务](行为规范001.lean#L12) · [第 30 条 · 义务限定核对·所涉对象](条文补录10001.lean#L12) · [第 31 条 · 层级履行核对](条文补录4701.lean#L13) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L25) · [第 33 条 · 并列三项任务](条文补录1101.lean#L26) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L69) · [第 35 条 · 并列两项任务](条文补录1101.lean#L39) · [第 36 条 · 会同办理义务核对](条文补录4401.lean#L12) · [第 37 条 · 前件合读与履行义务](条文补录15301.lean#L29) · [第 38 条 · 主体许可行为](条文补录901.lean#L25) · [第 39 条 · 支持事项](条文补录1501.lean#L40) · [第 40 条 · 政策表述与事项](条文补录1901.lean#L41) · [第 41 条 · 并列两项任务](条文补录1101.lean#L52) · [第 42 条 · 义务](行为规范001.lean#L16) · [第 43 条 · 并列两项任务](条文补录1101.lean#L65) · [第 44 条 · 支持事项](条文补录1501.lean#L54) · [第 45 条 · 指定主体实际经办的核对](条文补录13901.lean#L10) · [第 46 条 · 义务](行为规范001.lean#L20) · [第 47 条 · 支持事项](条文补录1501.lean#L68) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L12) · [第 49 条 · 依明示要求办理](条文补录1801.lean#L25) · [第 50 条 · 并列两项任务](条文补录1101.lean#L78) · [第 51 条 · 义务](行为规范001.lean#L24) · [第 52 条 · 擅自行为限制](条文补录1301.lean#L13) · [第 53 条 · 会同机构与办理环节](条文补录7501.lean#L11) · [第 54 条 · 职责分工事项](条文补录801.lean#L26) · [第 55 条 · 层级履行核对](条文补录4701.lean#L28) · [第 56 条 · 层级履行核对](条文补录4701.lean#L43) · [第 57 条 · 并列两项任务](条文补录1101.lean#L91) · [第 58 条 · 义务](行为规范001.lean#L28) · [第 59 条 · 鼓励事项](条文补录1501.lean#L82) · [第 60 条 · 层级履行核对](条文补录4701.lean#L58) · [第 61 条 · 办理事项与权限核对](条文补录9801.lean#L12) · [第 62 条 · 支持事项](条文补录1501.lean#L96) · [第 63 条 · 义务](行为规范001.lean#L32) · [第 64 条 · 义务](行为规范001.lean#L36) · [第 65 条 · 义务](行为规范001.lean#L40) · [第 66 条 · 明示承办与办理环节](条文补录6501.lean#L10) · [第 67 条 · 明示前提的承办核对](条文补录10601.lean#L12) · [第 68 条 · 施行日](条文补录14201.lean#L14) |
| [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](原文/关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D) | 7 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L11) · [2](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10) · [第 3 条 · 制定编制主体](条文补录2201.lean#L12) · [第 4 条 · 制定编制主体](条文补录2201.lean#L25) · [第 5 条 · 按项核对办理要求](条文补录9301.lean#L12) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L26) · [第 7 条 · 施行日](条文补录14201.lean#L31) |
| [北京中轴线世界文化遗产保护条例](原文/北京中轴线世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b) | 33 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L26) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L11) · [第 3 条 · 列举前两项归类核对](条文补录6101.lean#L11) · [第 4 条 · 并列原则核对](条文补录1401.lean#L13) · [5](北京中轴线世界文化遗产保护条例.lean#L12) · [第 6 条 · 职责分工事项](条文补录801.lean#L41) · [第 7 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L31) · [8](北京中轴线世界文化遗产保护条例.lean#L39) · [第 9 条 · 并列两项任务](条文补录1101.lean#L104) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L11) · [第 11 条 · 依指定依据办理](条文补录1201.lean#L13) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L47) · [第 14 条 · 适用语境与履行义务](条文补录13801.lean#L11) · [第 15 条 · 义务](行为规范001.lean#L51) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L12) · [第 17 条 · 条件义务](条文补录401.lean#L15) · [第 18 条 · 条件义务](条文补录401.lean#L28) · [第 19 条 · 条件许可行为](条文补录901.lean#L38) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L11) · [第 21 条 · 并列行为核对](条文补录2301.lean#L12) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L10) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L55) · [第 24 条 · 并列两项任务](条文补录1101.lean#L117) · [第 25 条 · 加强工作](条文补录1701.lean#L12) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L69) · [第 27 条 · 义务](行为规范001.lean#L55) · [第 28 条 · 并列两项任务](条文补录1101.lean#L130) · [第 29 条 · 义务](行为规范001.lean#L59) · [第 30 条 · 处分对象与直接责任核对](条文补录8701.lean#L11) · [第 31 条 · 处理依据转引核对](条文补录13701.lean#L11) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L13) · [第 33 条 · 施行日](条文补录14201.lean#L48) |
| [北京历史文化名城保护条例](原文/北京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L41) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L25) · [第 3 条 · 并列原则核对](条文补录1401.lean#L26) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L50) · [第 5 条 · 层级职责核对](条文补录4701.lean#L73) · [第 6 条 · 办理管理主体](条文补录2201.lean#L38) · [第 7 条 · 直接负责事项](条文补录801.lean#L56) · [第 8 条 · 并列主体义务核对](条文补录5401.lean#L11) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L11) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L83) · [第 11 条 · 支持事项](条文补录1501.lean#L110) · [第 12 条 · 地方治理明确措施的记录](条文补录21101.lean#L12) · [第 13 条 · 范围含有明示项目](条文补录21201.lean#L12) · [第 14 条 · 分句条件义务](条文补录601.lean#L27) · [第 16 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L29) · [第 17 条 · 列举事项的分项归属](条文补录12801.lean#L12) · [第 18 条 · 列举事项的分项归属](条文补录12801.lean#L29) · [第 19 条 · 加强工作力度核对](条文补录2801.lean#L13) · [第 20 条 · 义务](行为规范001.lean#L66) · [第 21 条 · 数量下限](条文补录101.lean#L13) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L25) · [第 23 条 · 条件履责分支核对](条文补录3701.lean#L26) · [24](北京历史文化名城保护条例.lean#L151) · [第 25 条 · 并列义务](条文补录401.lean#L41) · [第 26 条 · 应为事项正反记录核对](条文补录9701.lean#L32) · [第 27 条 · 分项义务](条文补录301.lean#L14) · [第 28 条 · 数量下限](条文补录101.lean#L28) · [29](北京历史文化名城保护条例.lean#L170) · [第 30 条 · 事前手续条件分支](条文补录3501.lean#L13) · [第 31 条 · 义务](行为规范001.lean#L70) · [第 32 条 · 纳入或列入事项](条文补录1601.lean#L12) · [第 33 条 · 按项核对办理规定](条文补录9301.lean#L29) · [第 34 条 · 清单义务适用](条文补录2001.lean#L13) · [第 35 条 · 清单义务适用](条文补录2001.lean#L27) · [第 36 条 · 并列两项任务](条文补录1101.lean#L143) · [第 37 条 · 逐项分工核对](条文补录4301.lean#L12) · [第 38 条 · 及时办理](条文补录1201.lean#L26) · [第 39 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L11) · [第 40 条 · 条件义务](条文补录401.lean#L54) · [第 41 条 · 规定要求核对](条文补录1401.lean#L39) · [第 42 条 · 义务和义务分句分别核对](条文补录10301.lean#L12) · [第 43 条 · 条件履责分支核对](条文补录3701.lean#L40) · [第 44 条 · 条件义务](条文补录401.lean#L67) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L42) · [第 46 条 · 义务](行为规范001.lean#L74) · [第 47 条 · 分句条件义务](条文补录601.lean#L40) · [第 48 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L11) · [第 49 条 · 禁止](行为规范001.lean#L78) · [第 50 条 · 条件义务](条文补录401.lean#L80) · [第 51 条 · 单类引用要求核对](条文补录5201.lean#L12) · [第 52 条 · 义务](行为规范001.lean#L82) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L11) · [第 54 条 · 普遍禁止](条文补录701.lean#L14) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L38) · [第 56 条 · 会同办理](条文补录1201.lean#L39) · [第 58 条 · 鼓励与支持事项](条文补录1501.lean#L124) · [第 59 条 · 义务](行为规范001.lean#L86) · [第 60 条 · 同一记录办理事项核对](条文补录6701.lean#L27) · [第 61 条 · 列明手段与对应事项核对](条文补录9001.lean#L11) · [第 62 条 · 义务](行为规范001.lean#L90) · [第 63 条 · 政策表述与事项](条文补录1901.lean#L97) · [第 64 条 · 可选程序对象核对](条文补录2901.lean#L12) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L111) · [第 66 条 · 转引依据与办理记录](条文补录13501.lean#L10) · [第 67 条 · 鼓励事项](条文补录1501.lean#L138) · [第 68 条 · 鼓励事项](条文补录1501.lean#L152) · [第 69 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L88) · [70](北京历史文化名城保护条例.lean#L13) · [71](北京历史文化名城保护条例.lean#L43) · [72](北京历史文化名城保护条例.lean#L67) · [73](北京历史文化名城保护条例.lean#L98) · [74](北京历史文化名城保护条例.lean#L129) · [第 75 条 · 条件履责分支核对](条文补录3701.lean#L54) · [第 76 条 · 按引导语核对前两项的归属](条文补录16301.lean#L28) · [第 77 条 · 施行日](条文补录14201.lean#L65) |
| [北京国际商事仲裁中心建设条例](原文/北京国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782) | 34 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L12) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L69) · [第 3 条 · 直接负责事项](条文补录801.lean#L71) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L31) · [第 5 条 · 政策表述与事项](条文补录1901.lean#L125) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L139) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L153) · [第 8 条 · 支持事项](条文补录1501.lean#L166) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L167) · [第 10 条 · 同一记录办理事项核对](条文补录6701.lean#L43) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L25) · [第 12 条 · 制定文件](条文补录1601.lean#L38) · [第 13 条 · 主语或事项与履行记录](条文补录14807.lean#L12) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L27) · [第 15 条 · 政策表述与事项](条文补录1901.lean#L181) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L195) · [17](北京国际商事仲裁中心建设条例.lean#L11) · [第 18 条 · 可选事项正反记录核对](条文补录9701.lean#L52) · [第 19 条 · 可选决策程序](条文补录3101.lean#L12) · [20](北京国际商事仲裁中心建设条例.lean#L27) · [21](北京国际商事仲裁中心建设条例.lean#L47) · [22](北京国际商事仲裁中心建设条例.lean#L66) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L88) · [第 24 条 · 明列依据与办理记录核对](条文补录7401.lean#L11) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L12) · [第 26 条 · 工作措施与目标分列核对](条文补录14814.lean#L12) · [第 27 条 · 条件许可行为](条文补录901.lean#L51) · [第 28 条 · 支持事项](条文补录1501.lean#L180) · [第 29 条 · 工作措施与目标分列核对](条文补录10401.lean#L107) · [第 30 条 · 政策表述与资格](条文补录1901.lean#L209) · [第 31 条 · 单项政策用词核对](条文补录6401.lean#L10) · [第 32 条 · 鼓励事项](条文补录1501.lean#L194) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L223) · [第 34 条 · 施行日](条文补录001.lean#L14) |
| [北京国际科技创新中心建设条例](原文/北京国际科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb) | 76 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L30) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L72) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L47) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L49) · [第 5 条 · 办理程度核对](条文补录2501.lean#L13) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L107) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L51) · [第 8 条 · 按分工核对各方职责与具体任务](条文补录12601.lean#L11) · [第 9 条 · 工作措施与目标分列核对](条文补录10401.lean#L126) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L126) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L145) · [第 12 条 · 鼓励事项](条文补录1501.lean#L208) · [第 14 条 · 义务](行为规范001.lean#L97) · [第 15 条 · 并列五项任务](条文补录1101.lean#L156) · [第 16 条 · 健全或完善事项](条文补录1601.lean#L64) · [第 17 条 · 地方治理明确措施的记录](条文补录21101.lean#L50) · [第 19 条 · 义务](行为规范001.lean#L101) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L164) · [第 21 条 · 支持事项](条文补录1501.lean#L222) · [第 22 条 · 并列三项任务](条文补录1101.lean#L169) · [第 23 条 · 并列两项任务](条文补录1101.lean#L182) · [第 25 条 · 前件合读与履行义务](条文补录15301.lean#L65) · [第 26 条 · 义务](行为规范001.lean#L105) · [第 27 条 · 并列两项任务](条文补录1101.lean#L195) · [第 28 条 · 义务](行为规范001.lean#L109) · [第 29 条 · 可选行为记录](条文补录9901.lean#L31) · [第 30 条 · 前件合读与选择办理](条文补录15301.lean#L83) · [第 31 条 · 义务](行为规范001.lean#L113) · [第 32 条 · 并列四项任务](条文补录1101.lean#L208) · [第 33 条 · 建立或设立事项](条文补录1601.lean#L77) · [第 34 条 · 并列两项任务](条文补录1101.lean#L221) · [第 35 条 · 义务](行为规范001.lean#L117) · [第 36 条 · 义务](行为规范001.lean#L121) · [第 37 条 · 并列两项任务](条文补录1101.lean#L234) · [第 38 条 · 制定文件](条文补录1601.lean#L90) · [第 39 条 · 并列两项任务](条文补录1101.lean#L247) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L183) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L145) · [第 42 条 · 主体许可行为](条文补录901.lean#L64) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L202) · [第 45 条 · 义务](行为规范001.lean#L125) · [第 46 条 · 并列两项任务](条文补录1101.lean#L260) · [第 47 条 · 明示主体的整句履行义务](条文补录14901.lean#L28) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L221) · [第 49 条 · 义务](行为规范001.lean#L129) · [50](北京国际科技创新中心建设条例.lean#L11) · [第 51 条 · 许可条件与完整事项](条文补录2101.lean#L51) · [第 52 条 · 建立与健全事项](条文补录1601.lean#L103) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L237) · [第 54 条 · 支持事项](条文补录1501.lean#L236) · [第 55 条 · 健全或完善事项](条文补录1601.lean#L116) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L240) · [第 57 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L164) · [第 58 条 · 办理程度核对](条文补录2501.lean#L26) · [第 59 条 · 制度建立和完善分项核对](条文补录7201.lean#L26) · [第 60 条 · 加强工作](条文补录1701.lean#L25) · [第 61 条 · 义务](行为规范001.lean#L133) · [第 62 条 · 加强工作](条文补录1701.lean#L38) · [第 63 条 · 会同办理](条文补录1201.lean#L52) · [第 64 条 · 并列两项任务](条文补录1101.lean#L273) · [第 65 条 · 层级履行核对](条文补录4701.lean#L88) · [第 66 条 · 工作措施与目标分列核对](条文补录10401.lean#L259) · [第 67 条 · 政策表述与事项](条文补录1901.lean#L251) · [第 68 条 · 工作措施与目标分列核对](条文补录10401.lean#L278) · [第 69 条 · 前件合读与履行义务](条文补录15301.lean#L101) · [第 70 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L183) · [第 71 条 · 支持事项](条文补录1501.lean#L250) · [第 72 条 · 可选办理依据核对](条文补录6301.lean#L10) · [第 73 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L202) · [第 74 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L50) · [第 75 条 · 办理依据核对](条文补录3801.lean#L12) · [第 76 条 · 施行日](条文补录001.lean#L27) |
| [北京城市副中心条例](原文/北京城市副中心条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de) | 65 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L11) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L39) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L69) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L26) · [第 5 条 · 方针原则的适用记录](条文补录21101.lean#L69) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L11) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L265) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L39) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L88) · [第 10 条 · 支持职责核对](条文补录2801.lean#L39) · [第 11 条 · 清单职责适用](条文补录2001.lean#L41) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L12) · [第 13 条 · 并列三项任务](条文补录1101.lean#L286) · [第 14 条 · 制度建立和完善分项核对](条文补录7201.lean#L41) · [第 15 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L12) · [第 16 条 · 政策表述与事项](条文补录1901.lean#L279) · [第 17 条 · 分句明示机构与承办事项](条文补录16201.lean#L10) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L52) · [第 19 条 · 条件许可行为](条文补录901.lean#L77) · [第 20 条 · 两类引用要求核对](条文补录5201.lean#L27) · [第 21 条 · 办理事项与权限核对](条文补录9801.lean#L30) · [22](北京城市副中心条例.lean#L11) · [第 23 条 · 前件合读与履行义务](条文补录15301.lean#L119) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L65) · [第 25 条 · 推动职责核对](条文补录2801.lean#L78) · [第 26 条 · 制定文件](条文补录1601.lean#L129) · [第 27 条 · 推进职责核对](条文补录2801.lean#L91) · [第 28 条 · 义务限定核对·所涉对象](条文补录10001.lean#L33) · [第 29 条 · 适用语境与履行义务](条文补录13801.lean#L28) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L221) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L297) · [第 32 条 · 建立与健全事项](条文补录1601.lean#L142) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L293) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L307) · [第 35 条 · 统筹职责核对](条文补录2801.lean#L104) · [第 36 条 · 建立与健全事项](条文补录1601.lean#L155) · [第 37 条 · 推进职责核对](条文补录2801.lean#L117) · [第 38 条 · 推进职责核对](条文补录2801.lean#L130) · [第 39 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L12) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L143) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L45) · [第 42 条 · 支持事项](条文补录1501.lean#L264) · [第 43 条 · 主语或事项与履行记录](条文补录10701.lean#L68) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L168) · [第 45 条 · 主语或事项与履行记录](条文补录10701.lean#L86) · [第 46 条 · 促进职责核对](条文补录2801.lean#L156) · [第 47 条 · 推进职责核对](条文补录2801.lean#L169) · [第 48 条 · 推动职责核对](条文补录2801.lean#L182) · [第 49 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L9) · [第 50 条 · 分句明示机构与承办事项](条文补录16201.lean#L28) · [第 51 条 · 同一记录办理事项核对](条文补录6701.lean#L59) · [第 52 条 · 工作措施与目标分列核对](条文补录10401.lean#L316) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L240) · [第 54 条 · 正向行为及其限定核对](条文补录7601.lean#L44) · [第 55 条 · 主语或事项与履行记录](条文补录10701.lean#L104) · [第 56 条 · 健全或完善事项](条文补录1601.lean#L181) · [第 57 条 · 主语或事项与履行记录](条文补录10701.lean#L122) · [第 58 条 · 指定主体共同办理的核对](条文补录13901.lean#L44) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L335) · [第 60 条 · 并列两项任务](条文补录1101.lean#L299) · [第 61 条 · 按引导语核对前两项的归属](条文补录16301.lean#L45) · [第 62 条 · 地方治理明确措施的记录](条文补录21101.lean#L88) · [第 63 条 · 依明示要求办理](条文补录1801.lean#L38) · [第 64 条 · 按引导语核对前两项的归属](条文补录16301.lean#L62) · [第 65 条 · 施行日](条文补录001.lean#L40) |
| [北京市专业技术人员继续教育规定](原文/北京市专业技术人员继续教育规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77) | 19 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L56) · [2](北京市专业技术人员继续教育规定.lean#L11) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L92) · [第 5 条 · 同一记录可选事项核对](条文补录6701.lean#L75) · [6](北京市专业技术人员继续教育规定.lean#L34) · [第 7 条 · 制定文件](条文补录1601.lean#L194) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L51) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L30) · [10](北京市专业技术人员继续教育规定.lean#L53) · [第 11 条 · 义务履行逐份记录核对](条文补录9101.lean#L48) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L64) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L112) · [第 14 条 · 鼓励事项](条文补录1501.lean#L278) · [第 15 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L12) · [16](北京市专业技术人员继续教育规定.lean#L70) · [第 17 条 · 责令事项及前提核对](条文补录13701.lean#L29) · [第 19 条 · 施行日](条文补录14201.lean#L79) |
| [北京市专利保护和促进条例](原文/北京市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L71) · [第 2 条 · 地域和事项](条文补录301.lean#L39) · [第 3 条 · 并列原则核对](条文补录1401.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L140) · [第 5 条 · 直接负责事项](条文补录801.lean#L86) · [第 6 条 · 义务](行为规范001.lean#L144) · [第 7 条 · 义务](行为规范001.lean#L148) · [第 8 条 · 义务](行为规范001.lean#L152) · [第 9 条 · 建立或设立事项](条文补录1601.lean#L207) · [第 10 条 · 完整引文语境下的履行义务](条文补录17801.lean#L11) · [第 11 条 · 按项核对办理要求](条文补录9301.lean#L46) · [第 12 条 · 制度建设动作核对](条文补录7201.lean#L56) · [第 13 条 · 主体许可行为](条文补录901.lean#L90) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L46) · [第 15 条 · 分句条件义务](条文补录601.lean#L53) · [第 16 条 · 义务和禁令分句分别核对](条文补录10301.lean#L28) · [第 17 条 · 两项义务分句核对](条文补录4901.lean#L12) · [第 18 条 · 分句条件义务](条文补录601.lean#L66) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L91) · [第 20 条 · 条件义务](条文补录401.lean#L93) · [第 21 条 · 义务](行为规范001.lean#L156) · [第 22 条 · 义务](行为规范001.lean#L160) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L321) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L140) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L335) · [第 26 条 · 制定编制主体](条文补录2201.lean#L51) · [第 27 条 · 并列四项任务](条文补录1101.lean#L312) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L354) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L132) · [第 30 条 · 会同机构与办理环节](条文补录7501.lean#L26) · [第 31 条 · 当时授权分支核对](条文补录3701.lean#L68) · [第 32 条 · 前件和对应事项之事实前提](条文补录19501.lean#L8) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L41) · [第 34 条 · 鼓励事项](条文补录1501.lean#L292) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L82) · [第 36 条 · 条件义务](条文补录401.lean#L106) · [第 37 条 · 条件义务](条文补录401.lean#L119) · [第 38 条 · 列举情形之一](条文补录301.lean#L55) · [第 39 条 · 义务](行为规范001.lean#L164) · [第 40 条 · 分句条件义务](条文补录601.lean#L79) · [第 41 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L8) · [第 42 条 · 明示途径核对](条文补录2701.lean#L12) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L373) · [第 44 条 · 行动合法性核对](条文补录2501.lean#L52) · [第 45 条 · 登记备案要求](条文补录2401.lean#L11) · [第 46 条 · 义务](行为规范001.lean#L168) · [47](北京市专利保护和促进条例.lean#L13) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L11) · [第 49 条 · 明列经办方与办理记录](条文补录12401.lean#L12) · [第 50 条 · 追责前提及认定核对](条文补录13701.lean#L47) · [第 51 条 · 施行日](条文补录14201.lean#L93) |
| [北京市中医药条例](原文/北京市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b) | 59 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L12) · [第 2 条 · 地域和事项](条文补录301.lean#L76) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L259) · [第 4 条 · 并列四项任务](条文补录1101.lean#L325) · [第 5 条 · 依明示要求办理](条文补录1801.lean#L64) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L278) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L297) · [第 8 条 · 明确转引的办理依据及事项](条文补录21601.lean#L10) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L316) · [第 10 条 · 条件义务](条文补录401.lean#L132) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L137) · [第 12 条 · 鼓励事项](条文补录1501.lean#L306) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L63) · [第 14 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L335) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L220) · [第 16 条 · 主体许可行为](条文补录901.lean#L103) · [第 17 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L10) · [第 18 条 · 支持事项](条文补录1501.lean#L320) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L233) · [第 20 条 · 并列行为核对](条文补录2301.lean#L26) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L11) · [第 22 条 · 条件下的两项义务](条文补录601.lean#L92) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L105) · [第 24 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L9) · [第 25 条 · 数量下限](条文补录101.lean#L43) · [第 26 条 · 义务](行为规范001.lean#L175) · [第 27 条 · 义务](行为规范001.lean#L179) · [第 28 条 · 事项与原文指定办理方](条文补录18801.lean#L11) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L118) · [第 30 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L41) · [第 31 条 · 两项禁止](条文补录601.lean#L131) · [第 32 条 · 义务](行为规范001.lean#L183) · [第 33 条 · 条件义务](条文补录401.lean#L145) · [第 34 条 · 组织开展活动](条文补录1701.lean#L51) · [第 35 条 · 并列三项任务](条文补录1101.lean#L338) · [第 36 条 · 并列两项任务](条文补录1101.lean#L351) · [第 37 条 · 义务](行为规范001.lean#L187) · [第 38 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L80) · [第 39 条 · 办理程度核对](条文补录2501.lean#L65) · [第 40 条 · 并列义务](条文补录401.lean#L158) · [第 41 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L354) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L155) · [第 43 条 · 两项禁止](条文补录601.lean#L144) · [第 44 条 · 义务](行为规范001.lean#L191) · [第 45 条 · 义务](行为规范001.lean#L195) · [第 46 条 · 政策表述与事项](条文补录1901.lean#L349) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L173) · [第 48 条 · 义务](行为规范001.lean#L199) · [第 49 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L72) · [第 50 条 · 制定文件](条文补录1601.lean#L246) · [第 51 条 · 义务](行为规范001.lean#L203) · [第 52 条 · 鼓励事项](条文补录1501.lean#L334) · [第 53 条 · 条件许可行为](条文补录901.lean#L116) · [第 54 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L373) · [第 55 条 · 支持事项](条文补录1501.lean#L348) · [56](北京市中医药条例.lean#L13) · [第 57 条 · 罚款上限](条文补录101.lean#L56) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L26) · [第 59 条 · 施行日](条文补录14401.lean#L14) |
| [北京市中小学生人身伤害事故预防与处理条例](原文/北京市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25) | 32 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L11) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L11) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L107) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L191) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L40) · [第 6 条 · 义务](行为规范001.lean#L210) · [第 7 条 · 义务](行为规范001.lean#L214) · [第 8 条 · 义务](行为规范001.lean#L218) · [第 9 条 · 标准规范核对](条文补录1401.lean#L65) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L259) · [第 11 条 · 分句条件义务](条文补录601.lean#L157) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L209) · [第 13 条 · 义务履行逐份记录核对](条文补录14817.lean#L12) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L60) · [第 15 条 · 先义务后禁止分句核对](条文补录4901.lean#L29) · [第 16 条 · 立即办理](条文补录1201.lean#L65) · [17](北京市中小学生人身伤害事故预防与处理条例.lean#L11) · [第 18 条 · 分句条件义务](条文补录601.lean#L170) · [19](北京市中小学生人身伤害事故预防与处理条例.lean#L34) · [第 20 条 · 阶段禁止](条文补录501.lean#L28) · [第 21 条 · 分句条件义务](条文补录601.lean#L183) · [第 22 条 · 行动合法性核对](条文补录2501.lean#L78) · [23](北京市中小学生人身伤害事故预防与处理条例.lean#L53) · [第 24 条 · 列举情形择一核对](条文补录4201.lean#L11) · [第 25 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L11) · [第 26 条 · 分句条件义务](条文补录601.lean#L196) · [第 27 条 · 完整引文语境下的履行义务](条文补录17801.lean#L29) · [第 28 条 · 明示条件分句·处分对象及认定核对](条文补录15501.lean#L29) · [第 29 条 · 首项核对列明范围](条文补录17501.lean#L33) · [第 30 条 · 明确转引的办理依据及事项](条文补录21601.lean#L26) · [第 31 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L11) · [第 32 条 · 施行日](条文补录14401.lean#L28) |
| [北京市乡、民族乡、镇人民代表大会工作条例](原文/北京市乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L86) · [第 2 条 · 机构定位的正向归入](条文补录21201.lean#L34) · [第 3 条 · 转引依据与办理记录](条文补录13501.lean#L26) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L392) · [第 5 条 · 并列原则分项复核](条文补录5901.lean#L11) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L392) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L76) · [第 8 条 · 义务](行为规范001.lean#L225) · [第 9 条 · 地方会议名义任期](条文补录18601.lean#L9) · [第 10 条 · 清单职权适用](条文补录2001.lean#L55) · [第 11 条 · 主体权利行使](条文补录901.lean#L129) · [第 12 条 · 条件义务](条文补录401.lean#L171) · [第 13 条 · 同一记录可选事项核对](条文补录6701.lean#L107) · [14](北京市乡、民族乡、镇人民代表大会工作条例.lean#L11) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L58) · [第 16 条 · 数量下限](条文补录101.lean#L67) · [17](北京市乡、民族乡、镇人民代表大会工作条例.lean#L46) · [第 18 条 · 明示承办与办理环节](条文补录6501.lean#L74) · [第 19 条 · 可选申请及提议](条文补录3101.lean#L26) · [第 20 条 · 可选行为记录](条文补录9901.lean#L50) · [第 21 条 · 可选程序对象核对](条文补录2901.lean#L26) · [第 22 条 · 分句条件义务](条文补录601.lean#L209) · [23](北京市乡、民族乡、镇人民代表大会工作条例.lean#L71) · [第 24 条 · 数量上限](条文补录101.lean#L79) · [第 25 条 · 所列节点之后的承办核对](条文补录10601.lean#L29) · [第 26 条 · 可选议事与提交程序](条文补录3101.lean#L40) · [第 27 条 · 本地机关的归属和特定职务](条文补录31401.lean#L9) · [第 28 条 · 如实提供](条文补录1201.lean#L78) · [第 29 条 · 选项和选项分句分别核对](条文补录10301.lean#L44) · [第 30 条 · 完整引文语境下的选择办理](条文补录17801.lean#L47) · [第 31 条 · 两条可选路径核对](条文补录5301.lean#L11) · [32](北京市乡、民族乡、镇人民代表大会工作条例.lean#L90) · [第 33 条 · 明示记载内容核对](条文补录3001.lean#L12) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L11) · [第 35 条 · 分项义务](条文补录301.lean#L92) · [第 36 条 · 分项义务](条文补录301.lean#L121) · [第 37 条 · 过半数](条文补录101.lean#L90) · [第 38 条 · 分项义务](条文补录301.lean#L151) · [第 39 条 · 可选议事与提交程序](条文补录3101.lean#L54) · [第 40 条 · 许可条件与完整事项](条文补录2101.lean#L77) · [第 41 条 · 明列依据与办理记录核对](条文补录7401.lean#L26) · [第 42 条 · 每届会议任期起止核对](条文补录4601.lean#L10) · [第 43 条 · 转引依据与办理记录](条文补录13501.lean#L42) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L152) · [第 45 条 · 代表发言表决范围](条文补录18601.lean#L24) · [第 46 条 · 立即办理](条文补录1201.lean#L91) · [第 47 条 · 按时办理](条文补录1201.lean#L104) · [第 48 条 · 正向行为及其限定核对](条文补录7601.lean#L92) · [第 49 条 · 与字限定与同案行为核对](条文补录8101.lean#L26) · [第 50 条 · 及时办理](条文补录1201.lean#L117) · [第 51 条 · 过半数](条文补录101.lean#L106) · [第 52 条 · 两条可选路径核对](条文补录5301.lean#L25) · [第 53 条 · 施行日](条文补录14201.lean#L107) |
| [北京市乡村振兴促进条例](原文/北京市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L101) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L107) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L108) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L172) · [第 5 条 · 直接负责事项](条文补录801.lean#L101) · [第 6 条 · 义务](行为规范001.lean#L232) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L411) · [第 8 条 · 并列原则核对](条文补录1401.lean#L78) · [第 9 条 · 并列三项任务](条文补录1101.lean#L364) · [第 10 条 · 并列两项任务](条文补录1101.lean#L377) · [第 11 条 · 并列三项任务](条文补录1101.lean#L390) · [第 12 条 · 并列两项任务](条文补录1101.lean#L403) · [第 13 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L411) · [第 14 条 · 健全或完善事项](条文补录1601.lean#L272) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L77) · [第 16 条 · 义务](行为规范001.lean#L236) · [第 17 条 · 结合情形核对](条文补录2701.lean#L25) · [第 18 条 · 义务](行为规范001.lean#L240) · [第 19 条 · 并列四项任务](条文补录1101.lean#L416) · [第 20 条 · 会同办理](条文补录1201.lean#L130) · [第 21 条 · 并列四项任务](条文补录1101.lean#L429) · [第 22 条 · 并列三项任务](条文补录1101.lean#L442) · [第 23 条 · 并列四项任务](条文补录1101.lean#L455) · [第 24 条 · 义务](行为规范001.lean#L244) · [第 25 条 · 擅自行为禁止核对](条文补录6901.lean#L10) · [第 26 条 · 许可条件与完整事项](条文补录2101.lean#L90) · [第 27 条 · 并列两项任务](条文补录1101.lean#L468) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L363) · [第 29 条 · 并列两项任务](条文补录1101.lean#L481) · [第 30 条 · 鼓励事项](条文补录1501.lean#L362) · [第 31 条 · 义务](行为规范001.lean#L248) · [第 32 条 · 并列三项任务](条文补录1101.lean#L494) · [第 33 条 · 支持职责核对](条文补录2801.lean#L195) · [第 34 条 · 并列四项任务](条文补录1101.lean#L507) · [第 35 条 · 并列三项任务](条文补录1101.lean#L520) · [第 36 条 · 并列两项任务](条文补录1101.lean#L533) · [第 37 条 · 依明示要求办理](条文补录1801.lean#L90) · [第 38 条 · 支持职责核对](条文补录2801.lean#L208) · [第 39 条 · 主语或事项与履行记录](条文补录10701.lean#L158) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L227) · [第 41 条 · 符合要求核对](条文补录3801.lean#L26) · [第 42 条 · 并列两项任务](条文补录1101.lean#L546) · [第 43 条 · 统筹职责核对](条文补录2801.lean#L221) · [第 44 条 · 义务](行为规范001.lean#L252) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L430) · [第 46 条 · 前件合读与履行义务](条文补录15301.lean#L245) · [第 47 条 · 并列两项任务](条文补录1101.lean#L559) · [第 48 条 · 按明文援引核对办理](条文补录9401.lean#L31) · [第 49 条 · 加强工作](条文补录1701.lean#L64) · [第 50 条 · 并列两项任务](条文补录1101.lean#L572) · [51](北京市乡村振兴促进条例.lean#L11) · [第 52 条 · 健全或完善事项](条文补录1601.lean#L285) · [第 53 条 · 加强工作力度核对](条文补录2801.lean#L234) · [第 54 条 · 义务](行为规范001.lean#L256) · [第 55 条 · 并列两项任务](条文补录1101.lean#L585) · [第 56 条 · 明示主体的整句选择办理](条文补录14901.lean#L45) · [第 57 条 · 适用语境与履行义务](条文补录13801.lean#L62) · [第 58 条 · 义务](行为规范001.lean#L260) · [第 59 条 · 可选行为记录](条文补录9901.lean#L69) · [第 60 条 · 义务](行为规范001.lean#L264) · [第 61 条 · 义务履行逐份记录核对](条文补录9101.lean#L66) · [第 62 条 · 施行日](条文补录001.lean#L53) |
| [北京市人口与计划生育条例](原文/北京市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523) | 42 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L29) · [第 2 条 · 义务](行为规范001.lean#L271) · [第 3 条 · 直接负责事项](条文补录801.lean#L116) · [第 4 条 · 村居委员会职责](条文补录701.lean#L27) · [第 5 条 · 义务](行为规范001.lean#L275) · [第 6 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L10) · [第 7 条 · 并列行为核对](条文补录2301.lean#L40) · [第 8 条 · 直接负责事项](条文补录801.lean#L131) · [第 9 条 · 制度建立和完善分项核对](条文补录7201.lean#L71) · [第 10 条 · 建立与健全事项](条文补录1601.lean#L298) · [第 11 条 · 并列义务](条文补录401.lean#L184) · [第 12 条 · 义务](行为规范001.lean#L279) · [第 13 条 · 村居委员会职责](条文补录701.lean#L40) · [第 14 条 · 明列事项的承办核对](条文补录10601.lean#L46) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L126) · [第 16 条 · 本地婚假增加日数](条文补录29401.lean#L8) · [第 17 条 · 单类引用要求核对](条文补录5201.lean#L42) · [第 18 条 · 前件和对应事项之事实前提](条文补录19501.lean#L26) · [第 19 条 · 数量上限](条文补录101.lean#L120) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L97) · [第 21 条 · 职责分工事项](条文补录801.lean#L146) · [第 22 条 · 年满周岁](条文补录101.lean#L134) · [第 23 条 · 年满周岁](条文补录101.lean#L151) · [第 24 条 · 可选办理方式](条文补录3101.lean#L68) · [第 25 条 · 义务](行为规范001.lean#L283) · [第 26 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L145) · [第 27 条 · 许可条件与依据](条文补录2101.lean#L103) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L57) · [第 29 条 · 促进职责核对](条文补录2801.lean#L247) · [第 30 条 · 可选行为逐份记录核对](条文补录9101.lean#L84) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L86) · [第 32 条 · 义务](行为规范001.lean#L287) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L263) · [第 34 条 · 义务](行为规范001.lean#L291) · [第 35 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L164) · [第 36 条 · 事项与原文指定办理方](条文补录18801.lean#L28) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L124) · [第 38 条 · 单独分句中的禁止行为](条文补录16401.lean#L11) · [39](北京市人口与计划生育条例.lean#L13) · [第 40 条 · 前件合读与选择办理](条文补录15301.lean#L281) · [第 41 条 · 任一情形](条文补录001.lean#L66) · [第 42 条 · 施行日](条文补录14201.lean#L121) |
| [北京市人大常委会组成人员守则](原文/北京市人大常委会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8) | 14 | [1](北京市人大常委会组成人员守则.lean#L39) · [2](北京市人大常委会组成人员守则.lean#L54) · [3](北京市人大常委会组成人员守则.lean#L69) · [第 4 条 · 条件授权分支核对](条文补录3701.lean#L96) · [第 5 条 · 指定事件之前的办理记录](条文补录13601.lean#L10) · [第 6 条 · 义务](行为规范001.lean#L298) · [第 7 条 · 义务](行为规范001.lean#L302) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L126) · [9](北京市人大常委会组成人员守则.lean#L88) · [第 10 条 · 监督主体与受监督对象](条文补录23201.lean#L8) · [11](北京市人大常委会组成人员守则.lean#L104) · [第 12 条 · 适用语境与禁止行为](条文补录13801.lean#L79) · [13](北京市人大常委会组成人员守则.lean#L11) · [第 14 条 · 施行日](条文补录18101.lean#L14) |
| [北京市人民代表大会代表建议、批评和意见办理条例](原文/北京市人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1) | 37 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L116) · [第 2 条 · 列明范围的单向归入](条文补录19401.lean#L12) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L145) · [第 5 条 · 统筹职责核对](条文补录2801.lean#L260) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L102) · [第 7 条 · 义务](行为规范001.lean#L309) · [第 8 条 · 义务](行为规范001.lean#L313) · [第 9 条 · 义务](行为规范001.lean#L317) · [第 10 条 · 向特定机关报告或申请](条文补录29201.lean#L8) · [第 11 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L32) · [第 12 条 · 条件义务](条文补录401.lean#L197) · [第 13 条 · 规定要求核对](条文补录1401.lean#L91) · [第 14 条 · 主体许可行为](条文补录901.lean#L142) · [第 15 条 · 及时办理](条文补录1201.lean#L143) · [第 17 条 · 义务](行为规范001.lean#L321) · [第 18 条 · 明列事项的承办核对](条文补录10601.lean#L63) · [第 19 条 · 条件义务](条文补录401.lean#L210) · [第 20 条 · 办理程度核对](条文补录2501.lean#L91) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L116) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L192) · [第 23 条 · 数量上限](条文补录101.lean#L162) · [第 24 条 · 条件义务](条文补录401.lean#L223) · [25](北京市人民代表大会代表建议、批评和意见办理条例.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L236) · [第 27 条 · 规定要求核对](条文补录1401.lean#L104) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L222) · [第 30 条 · 分句条件义务](条文补录601.lean#L235) · [第 31 条 · 直接负责事项](条文补录801.lean#L161) · [第 32 条 · 条件许可行为](条文补录901.lean#L155) · [第 33 条 · 公示公开要求](条文补录2401.lean#L24) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L50) · [第 35 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L12) · [第 36 条 · 按参照援引核对办理](条文补录9401.lean#L69) · [第 37 条 · 施行日](条文补录14201.lean#L135) |
| [北京市人民代表大会代表视察办法](原文/北京市人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30) | 17 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L131) · [第 2 条 · 并列行动分别核对](条文补录6001.lean#L10) · [3](北京市人民代表大会代表视察办法.lean#L11) · [第 4 条 · 主体许可行为](条文补录901.lean#L168) · [第 5 条 · 指定事件之后的办理记录](条文补录13601.lean#L26) · [第 6 条 · 主体许可行为](条文补录901.lean#L181) · [第 7 条 · 主语或事项与履行记录](条文补录10701.lean#L176) · [第 8 条 · 义务](行为规范001.lean#L328) · [第 9 条 · 当时授权分支核对](条文补录3701.lean#L110) · [10](北京市人民代表大会代表视察办法.lean#L31) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L248) · [第 12 条 · 及时办理](条文补录1201.lean#L156) · [第 13 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L11) · [第 14 条 · 支持职责核对](条文补录2801.lean#L273) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L41) · [第 16 条 · 可选参照与事项核对](条文补录8501.lean#L53) · [第 17 条 · 施行日](条文补录14201.lean#L152) |
| [北京市人民代表大会常务委员会任免国家机关工作人员条例](原文/北京市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7) | 30 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L47) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L58) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L67) · [第 4 条 · 分工和事项分别核对](条文补录6801.lean#L55) · [第 5 条 · 义务履行逐份记录核对](条文补录9101.lean#L120) · [第 6 条 · 按引导语核对前两项的归属](条文补录16301.lean#L79) · [第 7 条 · 指定主体实际经办的核对](条文补录13901.lean#L61) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L96) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L113) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L96) · [第 11 条 · 送交审议或审核与办理记录](条文补录11601.lean#L13) · [第 12 条 · 决定审批主体](条文补录2201.lean#L64) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L194) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L63) · [第 15 条 · 主语或事项与履行记录](条文补录10701.lean#L212) · [第 16 条 · 暂缓表决记录](条文补录9901.lean#L88) · [第 17 条 · 过半数](条文补录101.lean#L173) · [第 18 条 · 可选办理方式](条文补录3101.lean#L82) · [第 19 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L12) · [第 20 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L12) · [21](北京市人民代表大会常务委员会任免国家机关工作人员条例.lean#L11) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L25) · [第 23 条 · 完整前件与适用依据分支](条文补录13201.lean#L11) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L26) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L90) · [第 26 条 · 报告报送要求](条文补录2401.lean#L37) · [第 27 条 · 明示记载内容核对](条文补录3001.lean#L25) · [第 28 条 · 决定审批主体](条文补录2201.lean#L77) · [第 29 条 · 明示承办与办理环节](条文补录6501.lean#L106) · [第 30 条 · 施行日](条文补录14201.lean#L169) |
| [北京市人民代表大会常务委员会讨论、决定重大事项的规定](原文/北京市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b) | 24 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L146) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L81) · [第 3 条 · 主语或事项与履行记录](条文补录10701.lean#L230) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L80) · [第 5 条 · 已有规定转致核对](条文补录3301.lean#L12) · [6](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L11) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L430) · [第 8 条 · 明示办理机关与程序步骤](条文补录29201.lean#L26) · [9](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L41) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L122) · [11](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L64) · [第 12 条 · 事项发生阶段核对](条文补录7001.lean#L26) · [第 13 条 · 加强工作力度核对](条文补录2801.lean#L286) · [第 14 条 · 地方治理明确措施的记录](条文补录21101.lean#L164) · [第 15 条 · 并列行为核对](条文补录2301.lean#L54) · [16](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L83) · [第 17 条 · 及时办理](条文补录1201.lean#L169) · [18](北京市人民代表大会常务委员会讨论、决定重大事项的规定.lean#L98) · [第 19 条 · 列明手段与对应事项核对](条文补录9001.lean#L26) · [第 20 条 · 报告报送要求](条文补录2401.lean#L50) · [第 21 条 · 条件下的两项义务](条文补录601.lean#L261) · [第 22 条 · 可选行为记录](条文补录9901.lean#L107) · [第 23 条 · 列明范围的单向归入](条文补录19401.lean#L34) · [第 24 条 · 施行日](条文补录14201.lean#L186) |
| [北京市人民代表大会常务委员会议事规则](原文/北京市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9) | 57 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L74) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L449) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L449) · [第 5 条 · 条件许可行为](条文补录901.lean#L194) · [6](北京市人民代表大会常务委员会议事规则.lean#L11) · [第 7 条 · 决定审批主体](条文补录2201.lean#L90) · [8](北京市人民代表大会常务委员会议事规则.lean#L32) · [第 9 条 · 主体许可行为](条文补录901.lean#L207) · [第 10 条 · 同一记录可选事项核对](条文补录6701.lean#L123) · [第 11 条 · 及时办理](条文补录1201.lean#L182) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L129) · [第 13 条 · 办理程度核对](条文补录2501.lean#L104) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L183) · [第 15 条 · 联名路径人数下限](条文补录11001.lean#L13) · [第 16 条 · 可选程序对象核对](条文补录2901.lean#L40) · [第 17 条 · 许可条件与完整事项](条文补录2101.lean#L142) · [第 18 条 · 同案两步履行核对](条文补录6001.lean#L40) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L155) · [第 20 条 · 按明文援引核对办理](条文补录9401.lean#L88) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L138) · [第 22 条 · 可选行为记录](条文补录9901.lean#L126) · [23](北京市人民代表大会常务委员会议事规则.lean#L53) · [第 24 条 · 议程及表决前阶段核对](条文补录5101.lean#L12) · [第 25 条 · 报告报送要求](条文补录2401.lean#L63) · [第 26 条 · 按项核对审议与决定事项](条文补录9301.lean#L97) · [第 27 条 · 日数提前量核对](条文补录3201.lean#L12) · [第 28 条 · 可选决策程序](条文补录3101.lean#L96) · [第 29 条 · 主体许可行为](条文补录901.lean#L220) · [第 30 条 · 事后授权分支核对](条文补录3701.lean#L124) · [第 31 条 · 义务履行逐份记录核对](条文补录9101.lean#L138) · [第 32 条 · 前件和对应事项之事后办理](条文补录19501.lean#L44) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L212) · [第 34 条 · 主体权利行使](条文补录901.lean#L233) · [第 35 条 · 日数余量](条文补录001.lean#L83) · [第 36 条 · 及时办理](条文补录1201.lean#L195) · [第 37 条 · 明示记载内容核对](条文补录3001.lean#L38) · [第 38 条 · 行使条件与完整事项](条文补录2101.lean#L168) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L274) · [40](北京市人民代表大会常务委员会议事规则.lean#L80) · [第 41 条 · 特定发言或表决不受追究](条文补录23201.lean#L29) · [第 42 条 · 主语或事项与履行记录](条文补录10701.lean#L248) · [第 43 条 · 登记备案要求](条文补录2401.lean#L76) · [45](北京市人民代表大会常务委员会议事规则.lean#L95) · [第 46 条 · 修正案优先表决](条文补录18601.lean#L41) · [第 47 条 · 同句分段核对义务与可选行为](条文补录13001.lean#L30) · [第 48 条 · 义务履行逐份记录核对](条文补录9101.lean#L156) · [第 49 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L28) · [第 50 条 · 公告发布主体](条文补录2201.lean#L103) · [第 51 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L9) · [第 52 条 · 公告发布主体](条文补录2201.lean#L116) · [第 53 条 · 向字限定与同案行为核对](条文补录8101.lean#L41) · [第 54 条 · 办理事项与权限核对](条文补录9801.lean#L48) · [第 55 条 · 履行时间限定核对](条文补录6201.lean#L10) · [第 56 条 · 依指定依据办理](条文补录1201.lean#L208) · [第 57 条 · 施行日](条文补录14201.lean#L200) |
| [北京市人民代表大会常务委员会财政经济工作监督办法](原文/北京市人民代表大会常务委员会财政经济工作监督办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688) | 80 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L161) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L95) · [第 3 条 · 及时办理](条文补录1201.lean#L221) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L56) · [第 5 条 · 可选决策程序](条文补录3101.lean#L110) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L78) · [第 7 条 · 许可条件与完整事项](条文补录2101.lean#L181) · [第 8 条 · 义务](行为规范001.lean#L335) · [第 9 条 · 义务](行为规范001.lean#L339) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L38) · [第 11 条 · 义务](行为规范001.lean#L343) · [第 12 条 · 并列主体的权利行使](条文补录13101.lean#L11) · [第 13 条 · 义务](行为规范001.lean#L347) · [第 14 条 · 前件和对应事项之事前办理](条文补录19501.lean#L62) · [第 15 条 · 条件许可行为](条文补录901.lean#L246) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L194) · [第 17 条 · 机构身份与职责记录](条文补录13401.lean#L10) · [第 18 条 · 按项核对审议与决定事项](条文补录9301.lean#L114) · [第 19 条 · 明确事项核对](条文补录3001.lean#L51) · [第 20 条 · 逐项履行核对](条文补录4301.lean#L28) · [第 21 条 · 按项核对办理要求](条文补录9301.lean#L131) · [第 22 条 · 明确事项核对](条文补录3001.lean#L64) · [第 23 条 · 指定事件之后的办理记录](条文补录13601.lean#L42) · [第 24 条 · 并列行为核对](条文补录2301.lean#L68) · [第 25 条 · 条件许可行为](条文补录901.lean#L259) · [第 26 条 · 按项核对审议与决定事项](条文补录9301.lean#L148) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L114) · [第 28 条 · 按项核对审议与决定事项](条文补录9301.lean#L165) · [第 29 条 · 日数余量](条文补录001.lean#L97) · [第 30 条 · 阶段义务](条文补录501.lean#L41) · [第 31 条 · 义务](行为规范001.lean#L351) · [第 32 条 · 义务](行为规范001.lean#L355) · [第 33 条 · 主体许可行为](条文补录901.lean#L272) · [第 34 条 · 列举事项的分项归属](条文补录12801.lean#L46) · [第 35 条 · 主体许可行为](条文补录901.lean#L285) · [第 36 条 · 分句条件义务](条文补录601.lean#L287) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L138) · [第 38 条 · 联名路径人数下限](条文补录11001.lean#L30) · [第 39 条 · 当时授权分支核对](条文补录3701.lean#L152) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L25) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L39) · [第 42 条 · 义务](行为规范001.lean#L359) · [第 43 条 · 条件下的两项义务](条文补录601.lean#L300) · [第 44 条 · 按项核对审议与决定事项](条文补录9301.lean#L182) · [第 45 条 · 按项核对审议与决定事项](条文补录9301.lean#L199) · [第 46 条 · 日数余量](条文补录001.lean#L113) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L232) · [第 48 条 · 报告报送要求](条文补录2401.lean#L89) · [第 49 条 · 义务](行为规范001.lean#L363) · [第 50 条 · 如实提供](条文补录1201.lean#L234) · [第 51 条 · 义务](行为规范001.lean#L367) · [第 52 条 · 并列行为核对](条文补录2301.lean#L82) · [第 53 条 · 许可条件与完整事项](条文补录2101.lean#L207) · [第 54 条 · 日数余量](条文补录001.lean#L128) · [第 55 条 · 并列行为核对](条文补录2301.lean#L96) · [第 56 条 · 分句条件义务](条文补录601.lean#L313) · [57](北京市人民代表大会常务委员会财政经济工作监督办法.lean#L11) · [第 58 条 · 列举事项的分项归属](条文补录12801.lean#L63) · [第 59 条 · 义务](行为规范001.lean#L371) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L51) · [第 62 条 · 许可条件与完整事项](条文补录2101.lean#L220) · [第 64 条 · 义务](行为规范001.lean#L375) · [第 65 条 · 并列行为核对](条文补录2301.lean#L110) · [第 66 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L131) · [第 67 条 · 文书及材料核对](条文补录3001.lean#L77) · [第 68 条 · 指定事件之前的办理记录](条文补录13601.lean#L58) · [第 69 条 · 日数提前量核对](条文补录3201.lean#L26) · [第 70 条 · 义务](行为规范001.lean#L379) · [第 71 条 · 许可条件与完整事项](条文补录2101.lean#L233) · [第 72 条 · 义务](行为规范001.lean#L383) · [第 73 条 · 义务](行为规范001.lean#L387) · [第 74 条 · 列举首项与共同条件之按项核对列明范围](条文补录18701.lean#L33) · [第 75 条 · 日数余量](条文补录001.lean#L143) · [第 76 条 · 同案两步履行核对](条文补录6001.lean#L55) · [第 77 条 · 阶段义务](条文补录501.lean#L54) · [第 78 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L11) · [第 79 条 · 参照执行与事项核对](条文补录8501.lean#L109) · [第 80 条 · 施行日](条文补录14201.lean#L217) |
| [北京市人民代表大会议事规则](原文/北京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de) | 65 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L29) · [第 2 条 · 转引依据与办理记录](条文补录13501.lean#L90) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L468) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L468) · [5](北京市人民代表大会议事规则.lean#L11) · [第 6 条 · 明示承办与办理环节](条文补录6501.lean#L154) · [7](北京市人民代表大会议事规则.lean#L28) · [第 8 条 · 按项核对列明工作](条文补录9301.lean#L216) · [第 9 条 · 阶段义务](条文补录501.lean#L67) · [第 10 条 · 并列行为核对](条文补录2301.lean#L124) · [第 11 条 · 前件和对应事项之事前办理](条文补录19501.lean#L80) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L170) · [第 14 条 · 许可条件与完整事项](条文补录2101.lean#L246) · [第 15 条 · 可选行为记录](条文补录9901.lean#L145) · [第 16 条 · 过半数](条文补录101.lean#L188) · [第 17 条 · 按项核对审议与决定事项](条文补录9301.lean#L233) · [第 18 条 · 分项义务](条文补录301.lean#L171) · [第 19 条 · 协同办理与事项范围](条文补录21501.lean#L9) · [第 20 条 · 决定审批主体](条文补录2201.lean#L129) · [第 21 条 · 义务接收对象核对](条文补录2901.lean#L54) · [第 22 条 · 主体许可行为](条文补录901.lean#L298) · [第 23 条 · 对字限定与同案行为核对](条文补录8101.lean#L56) · [第 24 条 · 可选议事与提交程序](条文补录3101.lean#L124) · [第 25 条 · 及时办理](条文补录1201.lean#L247) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L487) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L138) · [第 28 条 · 同句分段核对义务与义务](条文补录13001.lean#L48) · [第 29 条 · 义务接收对象核对](条文补录2901.lean#L68) · [第 30 条 · 办理事项与权限核对](条文补录9801.lean#L66) · [第 31 条 · 可选委托、授权及邀请](条文补录3101.lean#L152) · [第 32 条 · 会议议程入口核对](条文补录5101.lean#L26) · [第 33 条 · 会议议程入口核对](条文补录5101.lean#L40) · [第 34 条 · 制定编制主体](条文补录2201.lean#L142) · [第 35 条 · 并列义务](条文补录401.lean#L249) · [第 36 条 · 可选决策程序](条文补录3101.lean#L166) · [第 37 条 · 所据情况和办理记录](条文补录10901.lean#L12) · [第 38 条 · 明示承办与办理环节](条文补录6501.lean#L186) · [第 39 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L11) · [第 40 条 · 按参照援引核对办理](条文补录9401.lean#L107) · [第 41 条 · 两条可选路径核对](条文补录5301.lean#L39) · [第 42 条 · 明示并列义务同案核对](条文补录8801.lean#L11) · [第 43 条 · 指定事件之后的办理记录](条文补录13601.lean#L74) · [第 44 条 · 制定文件](条文补录1601.lean#L311) · [第 45 条 · 依法办理主体核对](条文补录5501.lean#L12) · [第 46 条 · 依法办理主体核对](条文补录5501.lean#L26) · [第 47 条 · 事后履责分支核对](条文补录3701.lean#L166) · [第 48 条 · 明示记载内容核对](条文补录3001.lean#L90) · [第 49 条 · 机关承办候选逐项核对](条文补录6601.lean#L10) · [第 50 条 · 阶段义务](条文补录501.lean#L80) · [第 51 条 · 备案报送路径与载明机关](条文补录7801.lean#L10) · [第 52 条 · 向字限定与同案行为核对](条文补录8101.lean#L71) · [53](北京市人民代表大会议事规则.lean#L44) · [第 54 条 · 条件义务](条文补录401.lean#L262) · [第 55 条 · 可选行为记录](条文补录9901.lean#L164) · [56](北京市人民代表大会议事规则.lean#L62) · [第 57 条 · 条件义务](条文补录401.lean#L275) · [第 58 条 · 义务](行为规范001.lean#L394) · [第 59 条 · 代表发言表决范围](条文补录18601.lean#L58) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L259) · [第 61 条 · 条件与规范方向核对](条文补录7001.lean#L41) · [第 62 条 · 条件与规范方向核对](条文补录7001.lean#L56) · [63](北京市人民代表大会议事规则.lean#L87) · [第 64 条 · 过半数](条文补录101.lean#L213) · [第 65 条 · 施行日](条文补录14201.lean#L231) |
| [北京市人民防空条例](原文/北京市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42) | 50 | [4](北京市人民防空条例.lean#L11) · [第 6 条 · 职责分工事项](条文补录801.lean#L176) · [第 11 条 · 义务](行为规范001.lean#L401) · [第 14 条 · 直接负责事项](条文补录801.lean#L191) · [第 16 条 · 会同办理事项与权限核对](条文补录9801.lean#L84) · [第 18 条 · 条件义务](条文补录401.lean#L288) · [25](北京市人民防空条例.lean#L40) · [第 28 条 · 义务](行为规范001.lean#L405) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L180) · [第 34 条 · 并列两项任务](条文补录1101.lean#L598) · [第 41 条 · 义务](行为规范001.lean#L409) · [第 44 条 · 罚款区间](条文补录001.lean#L158) · [第 45 条 · 罚款区间](条文补录001.lean#L174) · [第 46 条 · 罚款上限](条文补录101.lean#L226) · [第 47 条 · 罚款区间](条文补录001.lean#L193) · [49](北京市人民防空条例.lean#L55) · [第 50 条 · 施行日](条文补录14201.lean#L248) |
| [北京市优化营商环境条例](原文/北京市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed) | 94 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L176) · [第 2 条 · 适用语境与履行义务](条文补录13801.lean#L130) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L252) · [第 4 条 · 职责分工事项](条文补录801.lean#L206) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L487) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L101) · [第 7 条 · 逐年办理](条文补录1201.lean#L260) · [第 8 条 · 并列行动分别核对](条文补录6001.lean#L70) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L39) · [第 12 条 · 报批后单项程序核对](条文补录4501.lean#L12) · [第 13 条 · 工作日数余量](条文补录001.lean#L206) · [第 14 条 · 另有规定例外核对](条文补录8001.lean#L11) · [第 15 条 · 条件许可行为](条文补录901.lean#L311) · [第 16 条 · 义务](行为规范001.lean#L416) · [第 17 条 · 制度建立和完善分项核对](条文补录7201.lean#L116) · [第 18 条 · 政策表述与事项](条文补录1901.lean#L377) · [第 19 条 · 可选事项正反记录核对](条文补录9701.lean#L272) · [第 20 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L202) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L506) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L391) · [第 23 条 · 义务](行为规范001.lean#L420) · [第 24 条 · 分句条件义务](条文补录601.lean#L326) · [第 25 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L12) · [第 26 条 · 工作措施与目标分列核对](条文补录10401.lean#L506) · [第 27 条 · 及时办理](条文补录1201.lean#L273) · [第 28 条 · 任一情形](条文补录001.lean#L227) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L405) · [第 30 条 · 义务](行为规范001.lean#L424) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L52) · [第 32 条 · 逐项履行和适用性核对](条文补录7901.lean#L30) · [第 33 条 · 分句条件义务](条文补录601.lean#L339) · [第 34 条 · 制度建设动作核对](条文补录7201.lean#L131) · [第 35 条 · 义务](行为规范001.lean#L428) · [第 36 条 · 单项禁止记录核对](条文补录10101.lean#L12) · [第 37 条 · 另有规定例外核对](条文补录8001.lean#L26) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L146) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L65) · [第 40 条 · 报批后单项程序核对](条文补录4501.lean#L25) · [第 41 条 · 首项明确行为的履行义务](条文补录18401.lean#L28) · [第 42 条 · 条件许可行为](条文补录901.lean#L324) · [第 43 条 · 数量上限](条文补录101.lean#L237) · [第 44 条 · 可选事项正反记录核对](条文补录9701.lean#L292) · [第 45 条 · 前件合读与选择办理](条文补录15301.lean#L299) · [第 46 条 · 公示公开要求](条文补录2401.lean#L102) · [47](北京市优化营商环境条例.lean#L13) · [第 48 条 · 清单义务适用](条文补录2001.lean#L69) · [第 49 条 · 数量上限](条文补录101.lean#L250) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L317) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L419) · [第 52 条 · 会同机构与办理环节](条文补录7501.lean#L56) · [第 53 条 · 义务](行为规范001.lean#L432) · [第 54 条 · 义务](行为规范001.lean#L436) · [第 55 条 · 可选申请及提议](条文补录3101.lean#L194) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L525) · [第 57 条 · 同一记录办理事项核对](条文补录6701.lean#L139) · [第 58 条 · 制定编制主体](条文补录2201.lean#L155) · [第 59 条 · 义务](行为规范001.lean#L440) · [第 60 条 · 明确事项核对](条文补录3001.lean#L103) · [第 61 条 · 可选事项正反记录核对](条文补录9701.lean#L312) · [第 62 条 · 条件下的两项义务](条文补录601.lean#L352) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L544) · [第 64 条 · 义务](行为规范001.lean#L444) · [第 65 条 · 机构身份与应办事项记录](条文补录14811.lean#L10) · [第 66 条 · 条件义务](条文补录401.lean#L301) · [第 67 条 · 义务](行为规范001.lean#L448) · [第 68 条 · 义务](行为规范001.lean#L452) · [第 69 条 · 条件义务](条文补录401.lean#L314) · [第 70 条 · 首项明确行为的履行义务](条文补录18401.lean#L45) · [第 72 条 · 义务](行为规范001.lean#L456) · [第 73 条 · 数量上限](条文补录101.lean#L270) · [第 74 条 · 前件合读与履行义务](条文补录15301.lean#L335) · [第 75 条 · 阶段义务](条文补录501.lean#L93) · [第 76 条 · 条件许可行为](条文补录901.lean#L337) · [第 77 条 · 公示公开要求](条文补录2401.lean#L115) · [第 78 条 · 建立或设立事项](条文补录1601.lean#L324) · [第 79 条 · 政策表述与事项](条文补录1901.lean#L433) · [第 80 条 · 义务](行为规范001.lean#L460) · [第 81 条 · 指定主体实际经办的核对](条文补录13901.lean#L95) · [第 82 条 · 义务](行为规范001.lean#L464) · [第 83 条 · 社会公开](条文补录1201.lean#L286) · [第 84 条 · 并列三项任务](条文补录1101.lean#L611) · [第 85 条 · 明示主体的整句履行义务](条文补录14901.lean#L62) · [第 86 条 · 义务](行为规范001.lean#L468) · [第 87 条 · 并列三项任务](条文补录1101.lean#L624) · [第 88 条 · 前件和对应事项之期间办理](条文补录19501.lean#L98) · [第 89 条 · 相邻行为分别核对可选行为与义务](条文补录17701.lean#L12) · [第 90 条 · 条件授权分支核对](条文补录3701.lean#L180) · [第 91 条 · 义务](行为规范001.lean#L472) · [第 92 条 · 追责前提及认定核对](条文补录13701.lean#L65) · [第 93 条 · 可选行为逐份记录核对](条文补录9101.lean#L174) · [第 94 条 · 施行日](条文补录14201.lean#L262) |
| [北京市住房租赁条例](原文/北京市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa) | 75 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L48) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L123) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L525) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L447) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L221) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L26) · [第 7 条 · 直接负责事项](条文补录801.lean#L221) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L563) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L112) · [第 10 条 · 并列四项任务](条文补录1101.lean#L637) · [第 11 条 · 建立或设立事项](条文补录1601.lean#L337) · [第 12 条 · 义务](行为规范001.lean#L479) · [第 13 条 · 分项义务](条文补录301.lean#L191) · [第 14 条 · 数量上限](条文补录101.lean#L283) · [15](北京市住房租赁条例.lean#L11) · [第 16 条 · 义务](行为规范001.lean#L483) · [17](北京市住房租赁条例.lean#L44) · [第 18 条 · 可选议事与提交程序](条文补录3101.lean#L208) · [第 19 条 · 分项义务](条文补录301.lean#L213) · [第 20 条 · 分项义务](条文补录301.lean#L233) · [第 21 条 · 并列义务](条文补录401.lean#L327) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L155) · [第 23 条 · 适用语境与履行义务](条文补录13801.lean#L147) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L78) · [第 25 条 · 鼓励事项](条文补录1501.lean#L376) · [第 26 条 · 登记备案要求](条文补录2401.lean#L128) · [27](北京市住房租赁条例.lean#L119) · [第 29 条 · 义务履行逐份记录核对](条文补录9101.lean#L192) · [第 30 条 · 义务](行为规范001.lean#L487) · [第 31 条 · 并列行为核对](条文补录2301.lean#L138) · [第 32 条 · 触发事实下的义务记录](条文补录12301.lean#L13) · [第 33 条 · 同案两步履行核对](条文补录6001.lean#L85) · [第 34 条 · 义务](行为规范001.lean#L491) · [第 35 条 · 分句条件义务](条文补录601.lean#L365) · [36](北京市住房租赁条例.lean#L61) · [第 37 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L48) · [第 38 条 · 分句条件义务](条文补录601.lean#L378) · [第 39 条 · 直接禁止行为](条文补录1301.lean#L91) · [40](北京市住房租赁条例.lean#L137) · [第 41 条 · 义务](行为规范001.lean#L495) · [第 42 条 · 并列行为核对](条文补录2301.lean#L152) · [第 43 条 · 事前履责分支核对](条文补录3701.lean#L194) · [第 44 条 · 数量下限](条文补录101.lean#L306) · [第 45 条 · 义务](行为规范001.lean#L499) · [46](北京市住房租赁条例.lean#L86) · [第 48 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L64) · [第 49 条 · 数量下限](条文补录101.lean#L323) · [第 50 条 · 分句条件义务](条文补录601.lean#L391) · [第 51 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L28) · [52](北京市住房租赁条例.lean#L102) · [第 53 条 · 鼓励事项](条文补录1501.lean#L390) · [第 54 条 · 前件和对应事项之事实前提](条文补录19501.lean#L116) · [第 55 条 · 主体许可行为](条文补录901.lean#L350) · [第 56 条 · 并列禁止记录核对](条文补录10101.lean#L32) · [第 57 条 · 主体许可行为](条文补录901.lean#L363) · [第 58 条 · 鼓励事项](条文补录1501.lean#L404) · [第 59 条 · 义务](行为规范001.lean#L503) · [第 60 条 · 义务](行为规范001.lean#L507) · [第 61 条 · 制度建设动作核对](条文补录7201.lean#L161) · [第 62 条 · 主体许可行为](条文补录901.lean#L376) · [第 63 条 · 罚款区间](条文补录001.lean#L243) · [第 64 条 · 罚款区间](条文补录001.lean#L258) · [第 65 条 · 罚款区间](条文补录001.lean#L272) · [第 66 条 · 罚款区间](条文补录001.lean#L285) · [第 67 条 · 罚款区间](条文补录001.lean#L298) · [第 68 条 · 罚款区间](条文补录001.lean#L317) · [第 69 条 · 罚款区间](条文补录001.lean#L330) · [第 70 条 · 罚款区间](条文补录001.lean#L349) · [第 71 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L28) · [第 72 条 · 罚款区间](条文补录001.lean#L366) · [第 73 条 · 完整前件与适用依据分支](条文补录13201.lean#L28) · [第 74 条 · 完整前件与适用依据分支](条文补录13201.lean#L45) · [第 75 条 · 施行日](条文补录14201.lean#L279) |
| [北京市体育设施管理条例](原文/北京市体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L191) · [第 2 条 · 地域和事项](条文补录301.lean#L253) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L52) · [第 4 条 · 机构定位的正向归入](条文补录21201.lean#L56) · [第 5 条 · 鼓励事项](条文补录1501.lean#L418) · [第 6 条 · 条件义务](条文补录401.lean#L340) · [第 7 条 · 义务](行为规范001.lean#L514) · [第 8 条 · 义务](行为规范001.lean#L518) · [第 9 条 · 阶段义务](条文补录501.lean#L106) · [10](北京市体育设施管理条例.lean#L11) · [第 11 条 · 通知告知要求](条文补录2401.lean#L141) · [第 12 条 · 义务](行为规范001.lean#L522) · [第 13 条 · 义务](行为规范001.lean#L526) · [第 14 条 · 义务履行逐份记录核对](条文补录9101.lean#L210) · [15](北京市体育设施管理条例.lean#L29) · [第 16 条 · 条件许可行为](条文补录901.lean#L389) · [第 17 条 · 禁止](行为规范001.lean#L530) · [第 18 条 · 及时办理](条文补录1201.lean#L299) · [第 19 条 · 义务](行为规范001.lean#L534) · [20](北京市体育设施管理条例.lean#L62) · [第 21 条 · 制度运行与推行核对](条文补录7201.lean#L176) · [第 22 条 · 义务](行为规范001.lean#L538) · [第 23 条 · 列举行为择一核对](条文补录4201.lean#L53) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L39) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L202) · [第 26 条 · 明示前提的承办核对](条文补录10601.lean#L80) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L52) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L65) · [第 29 条 · 施行日](条文补录14201.lean#L293) |
| [北京市促进中小企业发展条例](原文/北京市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea) | 52 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L66) · [2](北京市促进中小企业发展条例.lean#L11) · [第 3 条 · 并列工作原则逐项记录](条文补录11101.lean#L12) · [第 4 条 · 鼓励与支持事项](条文补录1501.lean#L432) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L350) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L28) · [第 7 条 · 直接禁止行为](条文补录1301.lean#L104) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L240) · [第 9 条 · 禁止行为逐份记录核对](条文补录9101.lean#L228) · [第 10 条 · 层级履行核对](条文补录4701.lean#L103) · [第 11 条 · 会同职责核对](条文补录2801.lean#L299) · [第 12 条 · 支持事项](条文补录1501.lean#L446) · [第 13 条 · 统筹职责核对](条文补录2801.lean#L312) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L72) · [第 15 条 · 行动优先性核对](条文补录2501.lean#L117) · [16](北京市促进中小企业发展条例.lean#L39) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L461) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L130) · [第 19 条 · 支持事项](条文补录1501.lean#L460) · [20](北京市促进中小企业发展条例.lean#L62) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L475) · [22](北京市促进中小企业发展条例.lean#L85) · [第 23 条 · 支持事项](条文补录1501.lean#L474) · [第 24 条 · 所据情况和办理记录](条文补录10901.lean#L29) · [第 25 条 · 鼓励事项](条文补录1501.lean#L488) · [第 26 条 · 制度建设动作核对](条文补录7201.lean#L191) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L489) · [第 28 条 · 比例下限](条文补录101.lean#L334) · [第 29 条 · 并列两项任务](条文补录1101.lean#L650) · [第 30 条 · 支持职责核对](条文补录2801.lean#L325) · [第 31 条 · 条件义务](条文补录401.lean#L353) · [第 32 条 · 工作措施与目标分列核对](条文补录10401.lean#L582) · [第 33 条 · 支持事项](条文补录1501.lean#L502) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L503) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L517) · [第 36 条 · 支持事项](条文补录1501.lean#L516) · [第 37 条 · 并列行为核对](条文补录2301.lean#L166) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L259) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L272) · [第 40 条 · 会同职责核对](条文补录2801.lean#L338) · [第 42 条 · 会同职责核对](条文补录2801.lean#L351) · [第 43 条 · 条件许可行为](条文补录901.lean#L402) · [第 44 条 · 条件许可行为](条文补录901.lean#L415) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L531) · [第 46 条 · 同一记录办理事项核对](条文补录6701.lean#L171) · [第 47 条 · 及时办理](条文补录1201.lean#L312) · [第 48 条 · 鼓励事项](条文补录1501.lean#L530) · [第 49 条 · 逐年办理](条文补录1201.lean#L325) · [第 50 条 · 分句条件义务](条文补录601.lean#L404) · [第 51 条 · 并列义务](条文补录401.lean#L366) · [第 52 条 · 施行日](条文补录001.lean#L379) |
| [北京市促进私营个体经济发展条例](原文/北京市促进私营个体经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L206) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L12) · [第 3 条 · 单项禁止记录核对](条文补录10101.lean#L52) · [第 4 条 · 义务](行为规范001.lean#L545) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L187) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L364) · [第 7 条 · 义务](行为规范001.lean#L549) · [第 8 条 · 鼓励事项](条文补录1501.lean#L544) · [第 9 条 · 义务](行为规范001.lean#L553) · [第 10 条 · 禁止](行为规范001.lean#L557) · [第 11 条 · 义务](行为规范001.lean#L561) · [第 12 条 · 工作措施与目标分列核对](条文补录10401.lean#L601) · [第 13 条 · 许可条件与完整事项](条文补录2101.lean#L285) · [第 14 条 · 义务](行为规范001.lean#L565) · [第 15 条 · 前件合读与选择办理](条文补录15301.lean#L353) · [第 16 条 · 鼓励事项](条文补录1501.lean#L558) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L545) · [第 18 条 · 支持职责核对](条文补录2801.lean#L377) · [第 19 条 · 两项措施逐项核对](条文补录10401.lean#L620) · [第 20 条 · 鼓励事项](条文补录1501.lean#L572) · [第 21 条 · 义务](行为规范001.lean#L569) · [第 22 条 · 义务](行为规范001.lean#L573) · [第 23 条 · 受保护事项及适用前提](条文补录23201.lean#L50) · [第 24 条 · 指定主体实际经办的核对](条文补录13901.lean#L129) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L338) · [第 26 条 · 普遍禁止](条文补录701.lean#L53) · [第 27 条 · 逐项可选行为核对](条文补录7901.lean#L81) · [28](北京市促进私营个体经济发展条例.lean#L11) · [第 29 条 · 义务](行为规范001.lean#L577) · [第 30 条 · 并列行动分别核对](条文补录6001.lean#L100) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L351) · [第 32 条 · 义务](行为规范001.lean#L581) · [第 33 条 · 遵照依据核对](条文补录2701.lean#L64) · [第 34 条 · 义务](行为规范001.lean#L585) · [第 35 条 · 义务](行为规范001.lean#L589) · [第 36 条 · 另有规定援引核对](条文补录8001.lean#L41) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L218) · [第 38 条 · 责令事项及前提核对](条文补录13701.lean#L83) · [第 39 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L47) · [第 40 条 · 处理依据转引核对](条文补录13701.lean#L101) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L78) · [第 42 条 · 条件履责分支核对](条文补录3701.lean#L208) · [第 43 条 · 施行日](条文补录14201.lean#L307) |
| [北京市促进科技成果转化条例](原文/北京市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L221) · [第 2 条 · 地域和事项](条文补录301.lean#L270) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L26) · [第 4 条 · 加强工作](条文补录1701.lean#L77) · [第 5 条 · 义务](行为规范001.lean#L596) · [第 6 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L278) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L77) · [第 8 条 · 制度建立和完善分项核对](条文补录7201.lean#L206) · [第 9 条 · 前件合读与选择办理](条文补录15301.lean#L371) · [第 11 条 · 可选组织及规划](条文补录3101.lean#L222) · [第 12 条 · 比例下限](条文补录101.lean#L352) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L87) · [第 14 条 · 条件许可行为](条文补录901.lean#L428) · [第 15 条 · 建立或设立事项](条文补录1601.lean#L363) · [第 16 条 · 清单义务适用](条文补录2001.lean#L83) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L332) · [第 18 条 · 建立或设立事项](条文补录1601.lean#L376) · [第 19 条 · 明列经办方与办理记录](条文补录12401.lean#L27) · [第 20 条 · 鼓励事项](条文补录1501.lean#L586) · [第 21 条 · 工作措施与目标分列核对](条文补录10401.lean#L639) · [第 22 条 · 义务](行为规范001.lean#L600) · [第 23 条 · 鼓励事项](条文补录1501.lean#L600) · [第 24 条 · 政策表述与事项](条文补录1901.lean#L559) · [第 25 条 · 政策表述与事项](条文补录1901.lean#L573) · [第 26 条 · 并列两项任务](条文补录1101.lean#L663) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L587) · [第 28 条 · 支持事项](条文补录1501.lean#L614) · [第 29 条 · 依指定依据办理](条文补录1201.lean#L364) · [第 30 条 · 义务](行为规范001.lean#L604) · [第 31 条 · 层级履行核对](条文补录4701.lean#L118) · [第 32 条 · 并列四项任务](条文补录1101.lean#L676) · [第 33 条 · 义务与禁止](条文补录601.lean#L417) · [第 34 条 · 会同办理](条文补录1201.lean#L377) · [第 35 条 · 义务](行为规范001.lean#L608) · [第 36 条 · 鼓励与支持事项](条文补录1501.lean#L628) · [第 37 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L544) · [第 38 条 · 制度建设动作核对](条文补录7201.lean#L221) · [第 39 条 · 责令事项核对](条文补录2601.lean#L12) · [40](北京市促进科技成果转化条例.lean#L13) · [第 41 条 · 列举情形择一核对](条文补录4201.lean#L67) · [42](北京市促进科技成果转化条例.lean#L30) · [第 43 条 · 列明范围的单向归入](条文补录19401.lean#L56) · [第 45 条 · 施行日](条文补录001.lean#L392) |
| [北京市保守国家秘密条例](原文/北京市保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172) | 41 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L84) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L389) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L297) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L316) · [第 5 条 · 同级机关与参照层级的匹配](条文补录30401.lean#L9) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L66) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L407) · [8](北京市保守国家秘密条例.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L689) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L45) · [第 11 条 · 及时办理](条文补录1201.lean#L390) · [第 12 条 · 主体许可行为](条文补录901.lean#L441) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L148) · [第 14 条 · 分句条件义务](条文补录601.lean#L430) · [第 15 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L11) · [第 16 条 · 禁止行为](条文补录001.lean#L405) · [第 17 条 · 分项义务](条文补录301.lean#L286) · [第 18 条 · 明示义务主体与共同条件](条文补录27201.lean#L9) · [第 19 条 · 义务与禁止](条文补录601.lean#L443) · [第 20 条 · 建立或设立事项](条文补录1601.lean#L389) · [第 21 条 · 全部条件](条文补录001.lean#L425) · [第 22 条 · 及时办理](条文补录1201.lean#L403) · [第 23 条 · 明示义务主体与共同条件](条文补录27201.lean#L30) · [第 24 条 · 建立或设立事项](条文补录1601.lean#L402) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L119) · [第 26 条 · 并列义务](条文补录401.lean#L379) · [第 27 条 · 前件合读与履行义务](条文补录15301.lean#L425) · [第 28 条 · 及时办理](条文补录1201.lean#L416) · [第 29 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L29) · [第 30 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L50) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L443) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L461) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L479) · [第 34 条 · 义务](行为规范001.lean#L615) · [第 35 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L165) · [第 36 条 · 阶段义务](条文补录501.lean#L132) · [第 37 条 · 任一情形](条文补录001.lean#L445) · [第 38 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L71) · [第 39 条 · 任一情形](条文补录001.lean#L464) · [第 40 条 · 会同办理](条文补录1201.lean#L429) · [第 41 条 · 施行日](条文补录14401.lean#L42) |
| [北京市信访条例](原文/北京市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e) | 70 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L65) · [第 2 条 · 同版术语与属类核对](条文补录10801.lean#L12) · [第 3 条 · 完整前件与适用依据分支](条文补录13201.lean#L62) · [第 4 条 · 义务](行为规范001.lean#L622) · [第 5 条 · 分项义务](条文补录301.lean#L307) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L236) · [第 7 条 · 义务](行为规范001.lean#L626) · [第 8 条 · 义务](行为规范001.lean#L630) · [第 9 条 · 条件下的两项义务](条文补录601.lean#L456) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L251) · [第 11 条 · 义务](行为规范001.lean#L634) · [第 12 条 · 应为事项正反记录核对](条文补录9701.lean#L352) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L103) · [第 14 条 · 各级预算列入核对](条文补录12101.lean#L11) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L117) · [第 16 条 · 按引导语核对前两项的归属](条文补录16301.lean#L113) · [第 17 条 · 分项义务](条文补录301.lean#L326) · [第 18 条 · 义务](行为规范001.lean#L638) · [第 19 条 · 分项义务](条文补录301.lean#L346) · [第 20 条 · 条件义务](条文补录401.lean#L392) · [第 21 条 · 义务](行为规范001.lean#L642) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L130) · [第 23 条 · 明示途径核对](条文补录2701.lean#L90) · [第 24 条 · 条件义务](条文补录401.lean#L405) · [25](北京市信访条例.lean#L11) · [第 26 条 · 条件义务](条文补录401.lean#L418) · [第 27 条 · 可选委托、授权及邀请](条文补录3101.lean#L236) · [第 28 条 · 条件义务](条文补录401.lean#L431) · [第 29 条 · 按项核对可选方式](条文补录9301.lean#L250) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L146) · [第 31 条 · 按项核对办理要求](条文补录9301.lean#L267) · [第 32 条 · 按引导语核对前两项的归属](条文补录16301.lean#L147) · [第 33 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L182) · [第 34 条 · 及时办理](条文补录1201.lean#L442) · [第 35 条 · 日数余量](条文补录001.lean#L482) · [第 36 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L45) · [第 37 条 · 任一情形](条文补录001.lean#L497) · [第 38 条 · 报告报送要求](条文补录2401.lean#L154) · [第 39 条 · 许可条件与完整事项](条文补录2101.lean#L298) · [第 40 条 · 日数余量](条文补录001.lean#L513) · [第 41 条 · 可选议事与提交程序](条文补录3101.lean#L250) · [第 42 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L199) · [第 43 条 · 分项义务](条文补录301.lean#L369) · [第 44 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L216) · [第 45 条 · 日数余量](条文补录001.lean#L526) · [第 46 条 · 分句条件义务](条文补录601.lean#L469) · [第 47 条 · 日数余量](条文补录001.lean#L539) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L134) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L311) · [第 50 条 · 日数余量](条文补录001.lean#L553) · [第 51 条 · 完整前件与排除分支](条文补录13201.lean#L79) · [第 52 条 · 工作日数余量](条文补录001.lean#L571) · [第 53 条 · 义务履行逐份记录核对](条文补录9101.lean#L246) · [第 54 条 · 按项核对可选方式](条文补录9301.lean#L284) · [第 55 条 · 按项核对可选方式](条文补录9301.lean#L301) · [第 56 条 · 按明文援引核对办理](条文补录9401.lean#L126) · [第 57 条 · 协助职责核对](条文补录2801.lean#L390) · [第 58 条 · 禁止行为](条文补录001.lean#L593) · [第 59 条 · 单独分句中的履行义务](条文补录16401.lean#L29) · [第 60 条 · 条件义务](条文补录401.lean#L444) · [第 61 条 · 追责前提及认定核对](条文补录13701.lean#L119) · [第 62 条 · 责令事项及前提核对](条文补录13701.lean#L137) · [第 63 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L45) · [第 64 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L62) · [第 65 条 · 追责前提及认定核对](条文补录13701.lean#L155) · [第 66 条 · 追责前提及认定核对](条文补录13701.lean#L173) · [第 67 条 · 刑事责任分支](条文补录1001.lean#L91) · [第 68 条 · 明列事项的承办核对](条文补录10601.lean#L97) · [第 69 条 · 参照执行与事项核对](条文补录8501.lean#L137) · [第 70 条 · 施行日](条文补录14201.lean#L321) |
| [北京市全民健身条例](原文/北京市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L236) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L335) · [第 3 条 · 义务履行逐份记录核对](条文补录9101.lean#L264) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L658) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L140) · [第 6 条 · 各级职责](条文补录701.lean#L79) · [第 7 条 · 鼓励事项](条文补录1501.lean#L642) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L656) · [第 9 条 · 多项原则分项复核](条文补录5901.lean#L41) · [第 10 条 · 并列两项任务](条文补录1101.lean#L702) · [第 11 条 · 并列两项任务](条文补录1101.lean#L715) · [第 12 条 · 清单义务适用](条文补录2001.lean#L97) · [第 13 条 · 分项义务](条文补录301.lean#L389) · [第 14 条 · 分项义务](条文补录301.lean#L409) · [第 15 条 · 行动与明示依据核对](条文补录2501.lean#L143) · [第 16 条 · 义务](行为规范001.lean#L649) · [17](北京市全民健身条例.lean#L11) · [第 18 条 · 明示办理依据和办理记录](条文补录10901.lean#L46) · [19](北京市全民健身条例.lean#L30) · [第 20 条 · 条件许可行为](条文补录901.lean#L454) · [第 21 条 · 两项禁止](条文补录601.lean#L482) · [22](北京市全民健身条例.lean#L58) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L282) · [第 24 条 · 条件授权分支核对](条文补录3701.lean#L222) · [第 25 条 · 义务限定核对·处置对象](条文补录10001.lean#L54) · [第 26 条 · 按项核对可选方式](条文补录9301.lean#L318) · [第 27 条 · 许可条件与完整事项](条文补录2101.lean#L324) · [第 28 条 · 义务](行为规范001.lean#L653) · [第 29 条 · 结合特定情况办理](条文补录1801.lean#L116) · [第 30 条 · 义务](行为规范001.lean#L657) · [第 31 条 · 单类引用要求核对](条文补录5201.lean#L102) · [第 32 条 · 鼓励事项](条文补录1501.lean#L670) · [第 33 条 · 列明手段与对应事项核对](条文补录9001.lean#L41) · [第 34 条 · 遵照依据核对](条文补录2701.lean#L103) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L601) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L615) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L629) · [第 38 条 · 制度运行与推行核对](条文补录7201.lean#L266) · [第 39 条 · 政策表述与事项](条文补录1901.lean#L643) · [第 40 条 · 两类引用要求核对](条文补录5201.lean#L117) · [第 41 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L65) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L104) · [第 43 条 · 施行日](条文补录14201.lean#L335) |
| [北京市公共文化服务保障条例](原文/北京市公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L251) · [第 2 条 · 地域和事项](条文补录301.lean#L432) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L72) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L415) · [第 5 条 · 并列五项任务](条文补录1101.lean#L728) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L92) · [第 7 条 · 职责分工事项](条文补录801.lean#L236) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L46) · [第 9 条 · 义务](行为规范001.lean#L664) · [第 10 条 · 列明手段与对应事项核对](条文补录9001.lean#L56) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L657) · [第 12 条 · 公示公开要求](条文补录2401.lean#L167) · [第 13 条 · 层级履行核对](条文补录4701.lean#L133) · [第 14 条 · 普遍禁止](条文补录701.lean#L105) · [第 15 条 · 许可条件与方式](条文补录2101.lean#L337) · [16](北京市公共文化服务保障条例.lean#L11) · [第 17 条 · 鼓励事项](条文补录1501.lean#L684) · [第 18 条 · 政策表述与资格](条文补录1901.lean#L671) · [第 19 条 · 义务](行为规范001.lean#L668) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L677) · [第 21 条 · 办理程度核对](条文补录2501.lean#L156) · [第 22 条 · 义务](行为规范001.lean#L672) · [23](北京市公共文化服务保障条例.lean#L29) · [24](北京市公共文化服务保障条例.lean#L48) · [第 25 条 · 义务](行为规范001.lean#L676) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L685) · [第 27 条 · 及时办理](条文补录1201.lean#L455) · [第 28 条 · 并列三项任务](条文补录1101.lean#L741) · [第 29 条 · 支持事项](条文补录1501.lean#L698) · [第 30 条 · 义务](行为规范001.lean#L680) · [第 31 条 · 乡镇和街道职责](条文补录701.lean#L118) · [第 32 条 · 首项明确行为的履行义务](条文补录18401.lean#L62) · [第 33 条 · 义务](行为规范001.lean#L684) · [第 34 条 · 对应履行行为与禁止行为](条文补录9501.lean#L12) · [第 36 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L563) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L354) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L373) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L582) · [第 40 条 · 并列四项任务](条文补录1101.lean#L754) · [第 41 条 · 政策表述与事项](条文补录1901.lean#L699) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L713) · [第 43 条 · 并列两项任务](条文补录1101.lean#L767) · [第 44 条 · 政策表述与事项](条文补录1901.lean#L727) · [第 45 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L601) · [第 46 条 · 支持职责核对](条文补录2801.lean#L403) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L741) · [第 48 条 · 主体许可行为](条文补录901.lean#L467) · [第 49 条 · 政策表述与事项](条文补录1901.lean#L755) · [第 50 条 · 乡镇和街道职责](条文补录701.lean#L131) · [第 51 条 · 政策表述与事项](条文补录1901.lean#L769) · [第 52 条 · 转引依据与办理记录](条文补录13501.lean#L106) · [第 53 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L620) · [第 54 条 · 鼓励事项](条文补录1501.lean#L712) · [第 55 条 · 义务](行为规范001.lean#L688) · [第 56 条 · 纳入或列入事项](条文补录1601.lean#L428) · [第 57 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L28) · [第 58 条 · 义务](行为规范001.lean#L692) · [第 59 条 · 义务](行为规范001.lean#L696) · [第 60 条 · 并列两项任务](条文补录1101.lean#L780) · [第 61 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L639) · [第 62 条 · 义务](行为规范001.lean#L700) · [第 63 条 · 明示承办与办理环节](条文补录6501.lean#L234) · [第 64 条 · 列举情形择一核对](条文补录4201.lean#L81) · [第 65 条 · 同版引条前件](条文补录10201.lean#L12) · [第 66 条 · 刑事责任分支](条文补录1001.lean#L117) · [第 67 条 · 施行日](条文补录14201.lean#L349) |
| [北京市公园条例](原文/北京市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef) | 61 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L29) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L27) · [第 3 条 · 遵照依据核对](条文补录2701.lean#L116) · [第 4 条 · 义务](行为规范001.lean#L707) · [第 5 条 · 各级职责](条文补录701.lean#L144) · [第 6 条 · 制度运行与推行核对](条文补录7201.lean#L281) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L27) · [第 8 条 · 单位及个人监督权核对](条文补录4001.lean#L26) · [第 9 条 · 义务](行为规范001.lean#L711) · [第 10 条 · 办理程度核对](条文补录2501.lean#L169) · [第 11 条 · 擅自行为禁止核对](条文补录6901.lean#L25) · [第 12 条 · 鼓励事项](条文补录1501.lean#L726) · [第 13 条 · 鼓励事项](条文补录1501.lean#L740) · [第 14 条 · 义务](行为规范001.lean#L715) · [第 15 条 · 义务](行为规范001.lean#L719) · [第 16 条 · 义务限定核对·依据或标准](条文补录10001.lean#L75) · [第 17 条 · 条件义务](条文补录401.lean#L457) · [第 18 条 · 阶段义务](条文补录501.lean#L145) · [19](北京市公园条例.lean#L11) · [20](北京市公园条例.lean#L37) · [第 21 条 · 条件义务](条文补录401.lean#L470) · [第 22 条 · 条件义务](条文补录401.lean#L483) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L203) · [24](北京市公园条例.lean#L67) · [第 25 条 · 条件义务](条文补录401.lean#L496) · [第 26 条 · 规定要求核对](条文补录1401.lean#L117) · [第 27 条 · 协调关系核对](条文补录2701.lean#L129) · [第 28 条 · 义务](行为规范001.lean#L723) · [第 29 条 · 协调关系核对](条文补录2701.lean#L142) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L130) · [第 31 条 · 并列行为核对](条文补录2301.lean#L180) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L372) · [第 33 条 · 正向行为及其限定核对](条文补录7601.lean#L156) · [第 34 条 · 分项义务](条文补录301.lean#L449) · [第 35 条 · 条件义务](条文补录401.lean#L509) · [第 36 条 · 分项义务](条文补录301.lean#L471) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L143) · [第 38 条 · 条件义务](条文补录401.lean#L522) · [第 39 条 · 义务](行为规范001.lean#L727) · [第 40 条 · 为字限定与同案行为核对](条文补录8101.lean#L86) · [第 41 条 · 周期办理](条文补录1201.lean#L468) · [第 42 条 · 同一记录办理事项核对](条文补录6701.lean#L219) · [43](北京市公园条例.lean#L92) · [第 44 条 · 条件义务](条文补录401.lean#L535) · [第 45 条 · 同案履行及禁止核对](条文补录6001.lean#L115) · [第 46 条 · 禁止行为](条文补录001.lean#L616) · [第 47 条 · 单项禁止记录核对](条文补录10101.lean#L72) · [第 48 条 · 义务](行为规范001.lean#L731) · [第 49 条 · 条件义务](条文补录401.lean#L548) · [第 50 条 · 有外部责任规定时转引](条文补录10501.lean#L12) · [第 51 条 · 罚款区间](条文补录001.lean#L633) · [第 52 条 · 罚款区间](条文补录001.lean#L648) · [第 53 条 · 罚款区间](条文补录001.lean#L661) · [第 54 条 · 罚款区间](条文补录001.lean#L675) · [第 55 条 · 任一情形](条文补录001.lean#L688) · [第 56 条 · 罚款区间](条文补录001.lean#L705) · [第 57 条 · 罚款区间](条文补录001.lean#L722) · [第 58 条 · 事项与原文指定办理方](条文补录18801.lean#L62) · [第 59 条 · 条件履责分支核对](条文补录3701.lean#L236) · [第 60 条 · 刑事责任分支](条文补录1001.lean#L130) · [第 61 条 · 施行日](条文补录14201.lean#L363) |
| [北京市公路条例](原文/北京市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L266) · [第 2 条 · 地域和事项](条文补录301.lean#L492) · [第 3 条 · 并列原则核对](条文补录1401.lean#L130) · [第 4 条 · 直接负责事项](条文补录801.lean#L251) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L41) · [第 6 条 · 并列原则核对](条文补录1401.lean#L143) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L38) · [第 8 条 · 制定编制主体](条文补录2201.lean#L168) · [第 9 条 · 行动与明示依据核对](条文补录2501.lean#L182) · [第 10 条 · 并列原则分项复核](条文补录5901.lean#L56) · [第 11 条 · 条件义务](条文补录401.lean#L561) · [第 12 条 · 条件禁止](条文补录401.lean#L574) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L155) · [第 14 条 · 并列行为核对](条文补录2301.lean#L194) · [第 15 条 · 报批后单项程序核对](条文补录4501.lean#L51) · [第 16 条 · 明示途径核对](条文补录2701.lean#L168) · [第 17 条 · 依明示要求办理](条文补录1801.lean#L129) · [第 18 条 · 义务](行为规范001.lean#L738) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L392) · [第 20 条 · 义务](行为规范001.lean#L742) · [第 21 条 · 条件义务](条文补录401.lean#L587) · [第 22 条 · 明列依据与办理记录核对](条文补录14801.lean#L11) · [第 23 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L233) · [第 24 条 · 义务](行为规范001.lean#L746) · [第 25 条 · 明示办理依据和办理记录](条文补录10901.lean#L63) · [第 26 条 · 禁止事项明示除外核对](条文补录8601.lean#L11) · [第 27 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L250) · [第 28 条 · 全部条件](条文补录001.lean#L735) · [第 29 条 · 前件与履行记录](条文补录10701.lean#L266) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L172) · [第 31 条 · 数量下限](条文补录101.lean#L372) · [第 32 条 · 分项禁止](条文补录301.lean#L509) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L497) · [第 34 条 · 分句条件义务](条文补录601.lean#L495) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L508) · [第 36 条 · 会同分工核对](条文补录4401.lean#L28) · [第 37 条 · 分项义务](条文补录301.lean#L532) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L45) · [第 39 条 · 规划方案核对](条文补录1401.lean#L156) · [第 40 条 · 义务限定核对·实施方](条文补录10001.lean#L96) · [第 41 条 · 条件义务](条文补录401.lean#L600) · [第 42 条 · 分项义务](条文补录301.lean#L552) · [第 43 条 · 义务](行为规范001.lean#L750) · [第 44 条 · 明示办理依据核对](条文补录6301.lean#L26) · [45](北京市公路条例.lean#L11) · [第 46 条 · 明列依据与办理记录核对](条文补录7401.lean#L71) · [第 47 条 · 建立与健全事项](条文补录1601.lean#L441) · [第 48 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L62) · [第 49 条 · 条件义务](条文补录401.lean#L613) · [第 50 条 · 登记备案要求](条文补录2401.lean#L180) · [51](北京市公路条例.lean#L35) · [第 52 条 · 并列行为核对](条文补录2301.lean#L208) · [第 53 条 · 可选办理方式](条文补录3101.lean#L264) · [第 54 条 · 直接负责事项](条文补录801.lean#L266) · [第 55 条 · 义务](行为规范001.lean#L754) · [第 56 条 · 条件义务](条文补录401.lean#L626) · [第 57 条 · 并列义务](条文补录401.lean#L639) · [第 58 条 · 处分对象与直接责任核对](条文补录8701.lean#L27) · [第 59 条 · 罚款区间](条文补录001.lean#L752) · [第 60 条 · 罚款区间](条文补录001.lean#L765) · [第 61 条 · 明示承办与办理环节](条文补录6501.lean#L250) · [第 62 条 · 施行日](条文补录14201.lean#L377) |
| [北京市养犬管理规定](原文/北京市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L281) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L40) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L392) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L515) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L533) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L350) · [第 7 条 · 可选行为记录](条文补录9901.lean#L183) · [第 8 条 · 决定审批主体](条文补录2201.lean#L181) · [9](北京市养犬管理规定.lean#L10) · [第 10 条 · 条件义务](条文补录401.lean#L652) · [11](北京市养犬管理规定.lean#L27) · [第 12 条 · 日数余量](条文补录001.lean#L778) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L235) · [第 14 条 · 日数余量](条文补录001.lean#L794) · [15](北京市养犬管理规定.lean#L58) · [16](北京市养犬管理规定.lean#L76) · [第 17 条 · 分项义务](条文补录301.lean#L573) · [第 18 条 · 立即办理](条文补录1201.lean#L481) · [第 19 条 · 分句明示机构与承办事项](条文补录16201.lean#L64) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L156) · [第 21 条 · 分项义务](条文补录301.lean#L598) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L169) · [第 23 条 · 完整引文语境下的行使权利](条文补录17801.lean#L65) · [第 24 条 · 可选程序对象核对](条文补录2901.lean#L82) · [第 25 条 · 义务](行为规范001.lean#L761) · [第 26 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L10) · [第 27 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L83) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L101) · [第 29 条 · 罚款上限](条文补录101.lean#L385) · [第 30 条 · 责令事项核对](条文补录2601.lean#L26) · [第 31 条 · 依法办理主体核对](条文补录5501.lean#L40) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L412) · [33](北京市养犬管理规定.lean#L96) · [第 34 条 · 义务](行为规范001.lean#L765) · [第 35 条 · 施行日](条文补录14201.lean#L391) |
| [北京市养老服务条例](原文/北京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e) | 77 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L102) · [第 2 条 · 地域和事项](条文补录301.lean#L616) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L195) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L411) · [第 5 条 · 行政区域与归属范围](条文补录31601.lean#L8) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L102) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L454) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L658) · [第 9 条 · 层级履行核对](条文补录4701.lean#L148) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L677) · [第 11 条 · 乡镇和街道职责](条文补录701.lean#L157) · [第 12 条 · 制度建立和完善分项核对](条文补录7201.lean#L296) · [第 13 条 · 层级履行核对](条文补录4701.lean#L163) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L783) · [第 15 条 · 正向行为及其限定核对](条文补录7601.lean#L188) · [第 16 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L696) · [第 17 条 · 义务](行为规范001.lean#L772) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L284) · [第 19 条 · 办理程度核对](条文补录2501.lean#L208) · [第 20 条 · 纳入或列入事项](条文补录1601.lean#L467) · [第 21 条 · 制定文件](条文补录1601.lean#L480) · [第 22 条 · 前件合读与选择办理](条文补录15301.lean#L551) · [第 23 条 · 条件许可行为](条文补录901.lean#L480) · [第 24 条 · 乡镇和街道职责](条文补录701.lean#L170) · [第 25 条 · 条件义务](条文补录401.lean#L665) · [第 26 条 · 层级履行核对](条文补录4701.lean#L178) · [第 27 条 · 条件许可行为](条文补录901.lean#L493) · [第 28 条 · 许可条件与方式](条文补录2101.lean#L363) · [第 29 条 · 义务](行为规范001.lean#L776) · [第 30 条 · 制定编制主体](条文补录2201.lean#L194) · [第 31 条 · 标准规范核对](条文补录1401.lean#L169) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L797) · [第 33 条 · 会同机构与办理环节](条文补录7501.lean#L71) · [第 34 条 · 义务](行为规范001.lean#L780) · [第 35 条 · 会同办理](条文补录1201.lean#L494) · [第 36 条 · 义务](行为规范001.lean#L784) · [第 37 条 · 义务](行为规范001.lean#L788) · [第 38 条 · 义务](行为规范001.lean#L792) · [第 39 条 · 并列两项任务](条文补录1101.lean#L793) · [第 40 条 · 政策表述与资格](条文补录1901.lean#L811) · [第 41 条 · 并列两项任务](条文补录1101.lean#L806) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L825) · [第 43 条 · 纳入或列入事项](条文补录1601.lean#L493) · [第 44 条 · 明示主体的整句履行义务](条文补录14901.lean#L79) · [第 45 条 · 工作措施与目标分列核对](条文补录10401.lean#L696) · [第 46 条 · 义务](行为规范001.lean#L796) · [第 47 条 · 健全或完善事项](条文补录1601.lean#L506) · [第 48 条 · 明列依据与办理记录核对](条文补录7401.lean#L86) · [第 49 条 · 条件许可行为](条文补录901.lean#L506) · [第 50 条 · 义务](行为规范001.lean#L800) · [第 51 条 · 条件义务](条文补录401.lean#L678) · [第 52 条 · 政策表述与事项](条文补录1901.lean#L839) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L853) · [第 54 条 · 鼓励和支持措施的记录](条文补录21101.lean#L183) · [第 55 条 · 鼓励事项](条文补录1501.lean#L754) · [第 56 条 · 政策表述与事项](条文补录1901.lean#L867) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L881) · [第 58 条 · 工作措施与目标分列核对](条文补录10401.lean#L715) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L734) · [第 60 条 · 应为事项正反记录核对](条文补录9701.lean#L432) · [第 61 条 · 义务](行为规范001.lean#L804) · [第 62 条 · 登记备案要求](条文补录2401.lean#L193) · [第 63 条 · 义务](行为规范001.lean#L808) · [第 64 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L267) · [第 65 条 · 转引依据与办理记录](条文补录14809.lean#L10) · [第 66 条 · 义务](行为规范001.lean#L812) · [第 67 条 · 直接禁止行为](条文补录1301.lean#L182) · [第 68 条 · 并列行为核对](条文补录2301.lean#L222) · [69](北京市养老服务条例.lean#L13) · [70](北京市养老服务条例.lean#L37) · [第 71 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L119) · [第 72 条 · 条件许可行为](条文补录901.lean#L519) · [第 73 条 · 刑事责任分支](条文补录1001.lean#L143) · [第 74 条 · 明列经办方与办理记录](条文补录12401.lean#L42) · [第 75 条 · 倍数罚款](条文补录101.lean#L401) · [第 76 条 · 按引导语核对前两项的归属](条文补录16301.lean#L164) · [第 77 条 · 施行日](条文补录14201.lean#L405) |
| [北京市农业机械化促进条例](原文/北京市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b) | 47 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L296) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L11) · [第 3 条 · 义务](行为规范001.lean#L819) · [第 4 条 · 职责分工事项](条文补录801.lean#L281) · [第 5 条 · 鼓励与支持事项](条文补录1501.lean#L768) · [第 6 条 · 义务](行为规范001.lean#L823) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L300) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L895) · [第 9 条 · 公示公开要求](条文补录2401.lean#L206) · [第 10 条 · 义务](行为规范001.lean#L827) · [第 11 条 · 义务](行为规范001.lean#L831) · [第 12 条 · 义务](行为规范001.lean#L835) · [第 13 条 · 支持事项](条文补录1501.lean#L782) · [第 14 条 · 条件履责分支核对](条文补录3701.lean#L250) · [第 15 条 · 义务](行为规范001.lean#L839) · [第 16 条 · 规定要求核对](条文补录1401.lean#L182) · [第 17 条 · 条件义务](条文补录401.lean#L691) · [第 18 条 · 规定要求核对](条文补录1401.lean#L195) · [第 19 条 · 条件履责分支核对](条文补录3701.lean#L264) · [第 20 条 · 条件许可行为](条文补录901.lean#L532) · [第 21 条 · 义务](行为规范001.lean#L843) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L909) · [第 23 条 · 义务](行为规范001.lean#L847) · [第 24 条 · 义务](行为规范001.lean#L851) · [第 25 条 · 义务](行为规范001.lean#L855) · [第 26 条 · 政策表述与事项](条文补录1901.lean#L923) · [第 27 条 · 为字限定与同案行为核对](条文补录8101.lean#L101) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L416) · [第 29 条 · 鼓励与支持事项](条文补录1501.lean#L796) · [第 30 条 · 鼓励事项](条文补录1501.lean#L810) · [第 31 条 · 义务](行为规范001.lean#L859) · [第 32 条 · 义务](行为规范001.lean#L863) · [第 33 条 · 鼓励事项](条文补录1501.lean#L824) · [第 34 条 · 义务](行为规范001.lean#L867) · [第 35 条 · 义务](行为规范001.lean#L871) · [第 36 条 · 制度建设动作核对](条文补录14810.lean#L11) · [第 37 条 · 周期办理](条文补录1201.lean#L507) · [第 38 条 · 并列依据核对](条文补录2301.lean#L236) · [第 39 条 · 义务](行为规范001.lean#L875) · [第 40 条 · 前件合读与履行义务](条文补录15301.lean#L569) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L195) · [第 42 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L12) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L156) · [第 44 条 · 条件与规范方向核对](条文补录7001.lean#L71) · [45](北京市农业机械化促进条例.lean#L13) · [46](北京市农业机械化促进条例.lean#L30) · [第 47 条 · 施行日](条文补录14201.lean#L419) |
| [北京市农村股份合作企业暂行条例](原文/北京市农村股份合作企业暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7) | 62 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L120) · [第 2 条 · 地域和事项](条文补录301.lean#L632) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L430) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L284) · [第 5 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L9) · [第 6 条 · 禁止行为与对象同案核对](条文补录7601.lean#L204) · [7](北京市农村股份合作企业暂行条例.lean#L11) · [第 8 条 · 所引规范类别与依据范围](条文补录31701.lean#L9) · [第 9 条 · 义务](行为规范001.lean#L882) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L163) · [第 11 条 · 义务](行为规范001.lean#L886) · [第 12 条 · 分项释义同一对象核对](条文补录9201.lean#L26) · [第 13 条 · 分句条件义务](条文补录601.lean#L521) · [第 14 条 · 另有规定援引核对](条文补录8001.lean#L56) · [第 15 条 · 明列依据与办理记录核对](条文补录7401.lean#L101) · [第 16 条 · 条件义务](条文补录401.lean#L704) · [第 17 条 · 适用语境与禁止行为](条文补录13801.lean#L164) · [第 18 条 · 义务](行为规范001.lean#L890) · [第 19 条 · 所列节点之后的承办核对](条文补录10601.lean#L114) · [第 20 条 · 义务](行为规范001.lean#L894) · [第 22 条 · 选项和选项分句分别核对](条文补录10301.lean#L60) · [第 23 条 · 选项和选项分句分别核对](条文补录10301.lean#L76) · [第 24 条 · 可选行为记录](条文补录9901.lean#L202) · [第 25 条 · 必经手续要求](条文补录3501.lean#L27) · [第 26 条 · 义务](行为规范001.lean#L898) · [第 27 条 · 义务](行为规范001.lean#L902) · [第 28 条 · 主语或事项与履行记录](条文补录10701.lean#L302) · [第 29 条 · 指定主体实际经办的核对](条文补录13901.lean#L180) · [第 30 条 · 清单职权适用](条文补录2001.lean#L111) · [第 31 条 · 比例下限](条文补录101.lean#L415) · [第 32 条 · 数量下限](条文补录101.lean#L429) · [第 33 条 · 比例下限](条文补录101.lean#L441) · [第 34 条 · 清单职权适用](条文补录2001.lean#L125) · [第 35 条 · 清单职权适用](条文补录2001.lean#L139) · [第 36 条 · 数量下限](条文补录101.lean#L464) · [第 37 条 · 比例下限](条文补录101.lean#L476) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L208) · [第 39 条 · 列举情形之一](条文补录301.lean#L648) · [第 40 条 · 义务](行为规范001.lean#L906) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L301) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L221) · [第 46 条 · 义务](行为规范001.lean#L910) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L251) · [第 48 条 · 主语或事项与履行记录](条文补录10701.lean#L320) · [第 49 条 · 当时履责分支核对](条文补录3701.lean#L278) · [第 50 条 · 明示承办与办理环节](条文补录6501.lean#L266) · [第 51 条 · 分句条件义务](条文补录601.lean#L534) · [第 52 条 · 条件下的两项义务](条文补录601.lean#L547) · [第 53 条 · 按项核对办理规定](条文补录9301.lean#L335) · [第 54 条 · 文书及材料核对](条文补录3001.lean#L116) · [第 55 条 · 刑事责任分支](条文补录1001.lean#L169) · [第 56 条 · 责令改正事项核对](条文补录8901.lean#L11) · [第 57 条 · 条件许可行为](条文补录901.lean#L545) · [第 58 条 · 责令改正事项核对](条文补录8901.lean#L26) · [第 59 条 · 条件许可行为](条文补录901.lean#L558) · [第 60 条 · 完整前件与指定办理分支](条文补录13201.lean#L96) · [第 61 条 · 办理管理主体](条文补录2201.lean#L207) · [第 62 条 · 施行日](条文补录14201.lean#L433) |
| [北京市农村集体资产管理条例](原文/北京市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L311) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L25) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L234) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L429) · [第 5 条 · 普遍义务](条文补录701.lean#L183) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L70) · [第 9 条 · 列举前两项归类核对](条文补录6101.lean#L28) · [10](北京市农村集体资产管理条例.lean#L11) · [第 11 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L8) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L197) · [13](北京市农村集体资产管理条例.lean#L32) · [第 14 条 · 明文权利的行使记录](条文补录19201.lean#L11) · [第 15 条 · 分句条件义务](条文补录601.lean#L560) · [第 16 条 · 明示办理依据核对](条文补录6301.lean#L42) · [第 17 条 · 分句前提与独立义务核查](条文补录19701.lean#L11) · [第 18 条 · 备案报送路径与载明机关](条文补录7801.lean#L25) · [第 19 条 · 列举前两项归类核对](条文补录6101.lean#L45) · [第 20 条 · 制度运行与推行核对](条文补录7201.lean#L311) · [21](北京市农村集体资产管理条例.lean#L61) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L214) · [第 23 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L449) · [第 24 条 · 前件合读与履行义务](条文补录15301.lean#L587) · [第 25 条 · 及时办理](条文补录1201.lean#L520) · [第 26 条 · 同一事项的主体范围与行使权利](条文补录23501.lean#L11) · [第 27 条 · 主语或事项与履行记录](条文补录10701.lean#L338) · [第 28 条 · 制定编制主体](条文补录2201.lean#L220) · [第 29 条 · 明示办理依据核对](条文补录6301.lean#L58) · [30](北京市农村集体资产管理条例.lean#L87) · [第 31 条 · 条件义务](条文补录401.lean#L717) · [第 32 条 · 条件与规范方向核对](条文补录7001.lean#L86) · [第 33 条 · 条件履责分支核对](条文补录3701.lean#L292) · [第 34 条 · 追责前提及认定核对](条文补录13701.lean#L191) · [第 35 条 · 追责前提及认定核对](条文补录13701.lean#L209) · [第 36 条 · 条件许可行为](条文补录901.lean#L571) · [第 37 条 · 向字限定与同案行为核对](条文补录8101.lean#L116) · [第 38 条 · 可选行为及其限定核对](条文补录7601.lean#L220) · [第 39 条 · 明示承办与办理环节](条文补录6501.lean#L282) · [第 40 条 · 施行日](条文补录14201.lean#L447) |
| [北京市出租汽车管理条例](原文/北京市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4) | 38 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L326) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L54) · [第 3 条 · 直接负责事项](条文补录801.lean#L296) · [第 4 条 · 并列原则核对](条文补录1401.lean#L208) · [第 5 条 · 义务](行为规范001.lean#L917) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L937) · [第 7 条 · 义务履行逐份记录核对](条文补录9101.lean#L318) · [第 8 条 · 全部条件](条文补录001.lean#L809) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L605) · [第 10 条 · 按引导语核对前两项的归属](条文补录16301.lean#L181) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L573) · [第 12 条 · 分项义务](条文补录301.lean#L669) · [第 13 条 · 分项义务](条文补录301.lean#L690) · [第 14 条 · 分项义务](条文补录301.lean#L716) · [第 15 条 · 条件下的两项义务](条文补录601.lean#L586) · [第 16 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L11) · [第 17 条 · 分项义务](条文补录301.lean#L741) · [18](北京市出租汽车管理条例.lean#L11) · [19](北京市出租汽车管理条例.lean#L32) · [第 20 条 · 提前量](条文补录101.lean#L495) · [第 22 条 · 分项义务](条文补录301.lean#L760) · [第 23 条 · 分项义务](条文补录301.lean#L780) · [第 24 条 · 日数余量](条文补录001.lean#L826) · [第 25 条 · 限期指令核对](条文补录2601.lean#L40) · [第 26 条 · 限期指令核对](条文补录2601.lean#L54) · [第 27 条 · 列举行为择一核对](条文补录4201.lean#L95) · [第 28 条 · 列举行为择一核对](条文补录4201.lean#L109) · [第 29 条 · 前件和对应事项之事实前提](条文补录19501.lean#L152) · [第 30 条 · 处罚条件及认定核对](条文补录13701.lean#L227) · [第 31 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L137) · [第 32 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L28) · [第 33 条 · 罚款上限](条文补录101.lean#L507) · [第 34 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L79) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L79) · [第 36 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L96) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L182) · [第 38 条 · 施行日](条文补录14201.lean#L461) |
| [北京市制定地方性法规条例](原文/北京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0) | 76 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L341) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L39) · [第 3 条 · 明示办理依据和办理记录](条文补录10901.lean#L80) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L11) · [第 5 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L92) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L267) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L236) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L356) · [第 9 条 · 主语或事项与履行记录](条文补录10701.lean#L374) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L252) · [第 11 条 · 义务限定核对·原则要求](条文补录10001.lean#L117) · [第 12 条 · 义务](行为规范001.lean#L924) · [第 13 条 · 协调关系核对](条文补录2701.lean#L181) · [第 16 条 · 直接负责事项](条文补录801.lean#L311) · [第 17 条 · 列明手段与对应事项核对](条文补录9001.lean#L71) · [第 18 条 · 办理管理主体](条文补录2201.lean#L233) · [第 19 条 · 办理管理主体](条文补录2201.lean#L246) · [第 20 条 · 组织实施主体](条文补录2201.lean#L259) · [第 21 条 · 选项和选项分句分别核对](条文补录10301.lean#L92) · [22](北京市制定地方性法规条例.lean#L11) · [第 23 条 · 可选程序对象核对](条文补录2901.lean#L96) · [24](北京市制定地方性法规条例.lean#L25) · [第 25 条 · 可选事项正反记录核对](条文补录9701.lean#L452) · [第 26 条 · 条件义务](条文补录401.lean#L730) · [第 27 条 · 派员职责核对](条文补录2801.lean#L442) · [第 28 条 · 明列事项的承办核对](条文补录10601.lean#L131) · [第 29 条 · 邀请职责核对](条文补录2801.lean#L455) · [第 30 条 · 可选议事与提交程序](条文补录3101.lean#L278) · [第 31 条 · 表决前撤回程序核对](条文补录3901.lean#L12) · [第 32 条 · 可选委托、授权及邀请](条文补录3101.lean#L292) · [33](北京市制定地方性法规条例.lean#L44) · [第 34 条 · 公告发布主体](条文补录2201.lean#L272) · [第 35 条 · 条件许可行为](条文补录901.lean#L584) · [第 36 条 · 条件义务](条文补录401.lean#L743) · [第 37 条 · 数量下限](条文补录101.lean#L519) · [第 38 条 · 并列公开核对](条文补录2301.lean#L250) · [39](北京市制定地方性法规条例.lean#L61) · [第 40 条 · 条件许可行为](条文补录901.lean#L597) · [第 41 条 · 会议承办候选逐项核对](条文补录6601.lean#L26) · [第 42 条 · 会议承办候选逐项核对](条文补录6601.lean#L42) · [第 43 条 · 明示承办与办理环节](条文补录6501.lean#L298) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L314) · [第 45 条 · 明示承办与办理环节](条文补录6501.lean#L330) · [第 46 条 · 条件义务](条文补录401.lean#L756) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L376) · [48](北京市制定地方性法规条例.lean#L78) · [第 49 条 · 决定审批主体](条文补录2201.lean#L285) · [第 50 条 · 条件义务](条文补录401.lean#L769) · [第 51 条 · 过半数](条文补录101.lean#L530) · [第 52 条 · 条件与规范方向核对](条文补录7001.lean#L101) · [第 53 条 · 公告发布主体](条文补录2201.lean#L298) · [第 54 条 · 择一事由和适用性核对](条文补录7901.lean#L98) · [第 55 条 · 许可条件与完整事项](条文补录2101.lean#L389) · [第 56 条 · 决定审批主体](条文补录2201.lean#L311) · [第 57 条 · 交付表决与表决记录](条文补录11601.lean#L30) · [第 58 条 · 过半数](条文补录101.lean#L545) · [第 59 条 · 地方解释的效力层级](条文补录18601.lean#L75) · [第 60 条 · 条件下的两项义务](条文补录601.lean#L599) · [第 61 条 · 阶段义务](条文补录501.lean#L158) · [第 62 条 · 议程前撤回权核对](条文补录3901.lean#L27) · [第 63 条 · 未通过议案重新提出](条文补录18601.lean#L92) · [第 64 条 · 及时办理](条文补录1201.lean#L533) · [第 65 条 · 应为事项正反记录核对](条文补录9701.lean#L472) · [第 66 条 · 条件义务](条文补录401.lean#L782) · [第 67 条 · 可选组织及规划](条文补录3101.lean#L306) · [第 68 条 · 义务](行为规范001.lean#L928) · [第 69 条 · 直接适用与事项核对](条文补录8501.lean#L151) · [第 70 条 · 指定主体实际经办的核对](条文补录13901.lean#L231) · [第 71 条 · 可选组织及规划](条文补录3101.lean#L320) · [第 72 条 · 所据情况和办理记录](条文补录10901.lean#L97) · [第 73 条 · 义务履行逐份记录核对](条文补录9101.lean#L336) · [第 74 条 · 义务](行为规范001.lean#L932) · [第 75 条 · 条件义务](条文补录401.lean#L795) · [第 76 条 · 施行日](条文补录14201.lean#L475) |
| [北京市区、乡、民族乡、镇人民代表大会代表选举实施细则](原文/北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301) | 68 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L29) · [第 2 条 · 方针原则的适用记录](条文补录21101.lean#L202) · [第 3 条 · 事项与原文指定办理方](条文补录18801.lean#L96) · [第 4 条 · 年满周岁](条文补录101.lean#L558) · [第 5 条 · 一次选举单一投票权](条文补录29401.lean#L21) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L268) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L116) · [第 9 条 · 指定经费与列支范围之明示预算列入核对](条文补录23401.lean#L27) · [第 10 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L46) · [第 11 条 · 条件义务](条文补录401.lean#L808) · [第 12 条 · 及时办理](条文补录1201.lean#L546) · [第 13 条 · 指定主体实际经办的核对](条文补录13901.lean#L248) · [第 14 条 · 决定审批主体](条文补录2201.lean#L324) · [第 15 条 · 完整引文语境下的选择办理](条文补录17801.lean#L83) · [第 16 条 · 列举前两项归类核对](条文补录6101.lean#L62) · [第 17 条 · 并列行为核对](条文补录2301.lean#L264) · [第 18 条 · 分句前提与独立选择许可核查](条文补录19701.lean#L28) · [第 19 条 · 数量上限](条文补录101.lean#L570) · [第 20 条 · 备案报送路径与载明机关](条文补录7801.lean#L40) · [第 21 条 · 日数余量](条文补录001.lean#L840) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L265) · [第 23 条 · 可选行为记录](条文补录9901.lean#L221) · [第 24 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L10) · [第 25 条 · 主语或事项与履行记录](条文补录10701.lean#L392) · [26](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L11) · [第 27 条 · 条件许可行为](条文补录901.lean#L610) · [第 28 条 · 参加职责核对](条文补录2801.lean#L468) · [第 29 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L79) · [第 30 条 · 按项核对办理规定](条文补录9301.lean#L352) · [第 31 条 · 义务和选项分句分别核对](条文补录10301.lean#L108) · [第 32 条 · 可选议事与提交程序](条文补录3101.lean#L334) · [第 35 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L113) · [第 36 条 · 日数余量](条文补录001.lean#L854) · [第 37 条 · 可选行为记录](条文补录9901.lean#L240) · [第 38 条 · 条件义务](条文补录401.lean#L821) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L284) · [第 40 条 · 公示公开要求](条文补录2401.lean#L219) · [41](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L39) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L623) · [第 43 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L30) · [第 44 条 · 义务](行为规范001.lean#L939) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L247) · [第 46 条 · 普遍禁止](条文补录701.lean#L196) · [第 47 条 · 义务限定核对·依据或标准](条文补录10001.lean#L138) · [第 48 条 · 义务](行为规范001.lean#L943) · [第 49 条 · 直接禁止行为](条文补录1301.lean#L260) · [第 50 条 · 阶段义务](条文补录501.lean#L171) · [第 51 条 · 数量上限](条文补录101.lean#L585) · [第 52 条 · 完整引文语境下的选择办理](条文补录17801.lean#L101) · [第 53 条 · 明示并列义务同案核对](条文补录8801.lean#L27) · [54](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L58) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L492) · [第 56 条 · 依法办理主体核对](条文补录5501.lean#L54) · [第 57 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L64) · [第 58 条 · 直接禁止行为](条文补录1301.lean#L273) · [第 60 条 · 决定审批主体](条文补录2201.lean#L337) · [第 61 条 · 阶段义务](条文补录501.lean#L184) · [第 62 条 · 选项和选项分句分别核对](条文补录10301.lean#L124) · [第 63 条 · 义务](行为规范001.lean#L947) · [64](北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.lean#L89) · [第 65 条 · 完整前件与适用依据分支](条文补录13201.lean#L113) · [第 66 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L62) · [第 67 条 · 及时办理](条文补录1201.lean#L559) · [第 68 条 · 施行日](条文补录18101.lean#L31) |
| [北京市医院安全秩序管理规定](原文/北京市医院安全秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc) | 31 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L29) · [第 2 条 · 地域和事项](条文补录301.lean#L802) · [第 3 条 · 原则适用核对](条文补录3801.lean#L68) · [第 4 条 · 两项禁止](条文补录601.lean#L612) · [第 5 条 · 加强工作](条文补录1701.lean#L90) · [第 6 条 · 分项义务](条文补录301.lean#L818) · [第 7 条 · 分项义务](条文补录301.lean#L837) · [第 8 条 · 分项义务](条文补录301.lean#L856) · [第 9 条 · 分项义务](条文补录301.lean#L874) · [第 10 条 · 建立或设立事项](条文补录1601.lean#L519) · [第 12 条 · 义务](行为规范001.lean#L954) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L532) · [14](北京市医院安全秩序管理规定.lean#L11) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L641) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L659) · [第 18 条 · 分句条件义务](条文补录601.lean#L625) · [第 19 条 · 完整引文语境下的选择办理](条文补录17801.lean#L119) · [第 20 条 · 单独分句中的选择办理](条文补录16401.lean#L47) · [第 21 条 · 前件合读与履行义务](条文补录15301.lean#L677) · [第 22 条 · 立即办理](条文补录1201.lean#L572) · [第 23 条 · 禁止行为](条文补录001.lean#L868) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L195) · [第 25 条 · 任一情形](条文补录001.lean#L888) · [第 26 条 · 明示依据与义务适用事项](条文补录25501.lean#L9) · [第 27 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L130) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L208) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L221) · [第 30 条 · 独立分句的参照执行与事项核对](条文补录16801.lean#L53) · [第 31 条 · 施行日](条文补录001.lean#L904) |
| [北京市单用途预付卡管理条例](原文/北京市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e) | 35 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L356) · [第 2 条 · 地域边界与适用事项比对](条文补录15005.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L71) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L354) · [第 5 条 · 并列四项任务](条文补录1101.lean#L819) · [第 6 条 · 职责分工事项](条文补录801.lean#L326) · [第 7 条 · 义务](行为规范001.lean#L961) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L481) · [第 9 条 · 向字限定与同案行为核对](条文补录8101.lean#L131) · [第 10 条 · 条件下的义务与禁止](条文补录601.lean#L638) · [第 11 条 · 任一情形](条文补录001.lean#L917) · [第 12 条 · 逐项权利核对](条文补录4301.lean#L44) · [第 13 条 · 清单义务适用](条文补录2001.lean#L153) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L512) · [第 15 条 · 单项禁止记录核对](条文补录10101.lean#L92) · [16](北京市单用途预付卡管理条例.lean#L11) · [17](北京市单用途预付卡管理条例.lean#L30) · [第 18 条 · 及时办理](条文补录1201.lean#L585) · [第 19 条 · 数量下限](条文补录101.lean#L596) · [第 20 条 · 决定审批主体](条文补录2201.lean#L350) · [第 21 条 · 制定编制主体](条文补录2201.lean#L363) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L532) · [第 23 条 · 义务限定核对·依据或标准](条文补录10001.lean#L159) · [第 24 条 · 同案履行及禁止核对](条文补录6001.lean#L130) · [25](北京市单用途预付卡管理条例.lean#L66) · [第 26 条 · 条件与规范方向核对](条文补录7001.lean#L116) · [第 27 条 · 事项与原文指定办理方](条文补录18801.lean#L113) · [28](北京市单用途预付卡管理条例.lean#L82) · [第 29 条 · 罚款区间](条文补录001.lean#L935) · [第 30 条 · 罚款区间](条文补录001.lean#L951) · [第 31 条 · 罚款区间](条文补录001.lean#L964) · [第 32 条 · 罚款区间](条文补录001.lean#L977) · [第 33 条 · 处理依据转引核对](条文补录13701.lean#L245) · [第 34 条 · 义务](行为规范001.lean#L965) · [第 35 条 · 施行日](条文补录14201.lean#L492) |
| [北京市危险废物污染环境防治条例](原文/北京市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955) | 52 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L47) · [第 2 条 · 地域和事项](条文补录301.lean#L895) · [第 3 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L318) · [第 4 条 · 普遍义务](条文补录701.lean#L209) · [第 5 条 · 加强工作](条文补录1701.lean#L103) · [第 6 条 · 职责分工事项](条文补录801.lean#L341) · [第 7 条 · 义务](行为规范001.lean#L972) · [第 8 条 · 及时办理](条文补录1201.lean#L598) · [第 9 条 · 阶段义务](条文补录501.lean#L197) · [第 10 条 · 义务](行为规范001.lean#L976) · [第 11 条 · 条件权利行使](条文补录901.lean#L623) · [第 12 条 · 义务](行为规范001.lean#L980) · [第 13 条 · 数量下限](条文补录101.lean#L609) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L286) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L142) · [第 16 条 · 前件合读与履行义务](条文补录15301.lean#L695) · [第 17 条 · 义务与禁止](条文补录601.lean#L651) · [第 18 条 · 条件义务](条文补录401.lean#L834) · [第 19 条 · 条件义务](条文补录401.lean#L847) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L96) · [第 21 条 · 分项义务](条文补录301.lean#L911) · [第 22 条 · 依明示要求办理](条文补录1801.lean#L155) · [第 23 条 · 义务](行为规范001.lean#L984) · [第 24 条 · 列举情形之一](条文补录301.lean#L933) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L545) · [第 26 条 · 义务](行为规范001.lean#L988) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L11) · [第 28 条 · 明示义务主体与共同条件](条文补录27201.lean#L51) · [第 29 条 · 分句条件义务](条文补录601.lean#L664) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L713) · [第 31 条 · 前件合读与履行义务](条文补录15301.lean#L731) · [第 32 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L9) · [第 33 条 · 前件合读与履行义务](条文补录15301.lean#L749) · [第 34 条 · 义务](行为规范001.lean#L992) · [第 35 条 · 义务](行为规范001.lean#L996) · [36](北京市危险废物污染环境防治条例.lean#L13) · [第 37 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L155) · [38](北京市危险废物污染环境防治条例.lean#L46) · [第 39 条 · 倍数罚款](条文补录101.lean#L626) · [40](北京市危险废物污染环境防治条例.lean#L63) · [第 41 条 · 同版引条前件](条文补录10201.lean#L30) · [42](北京市危险废物污染环境防治条例.lean#L92) · [第 43 条 · 倍数罚款](条文补录101.lean#L640) · [第 44 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L173) · [第 45 条 · 责令事项及前提核对](条文补录13701.lean#L263) · [第 46 条 · 主体许可行为](条文补录901.lean#L636) · [第 47 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L11) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L767) · [第 49 条 · 列举的两种以上主体身份](条文补录31801.lean#L8) · [第 50 条 · 首项明确行为的选择办理](条文补录18401.lean#L79) · [第 51 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L67) · [第 52 条 · 施行日](条文补录001.lean#L990) |
| [北京市古树名木保护管理条例](原文/北京市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf) | 26 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L65) · [2](北京市古树名木保护管理条例.lean#L11) · [第 3 条 · 直接负责事项](条文补录801.lean#L356) · [第 4 条 · 鼓励事项](条文补录1501.lean#L838) · [第 5 条 · 义务](行为规范001.lean#L1003) · [第 6 条 · 并列主体义务核对](条文补录5401.lean#L25) · [第 7 条 · 义务](行为规范001.lean#L1007) · [第 8 条 · 义务](行为规范001.lean#L1011) · [第 9 条 · 应为事项正反记录核对](条文补录9701.lean#L552) · [10](北京市古树名木保护管理条例.lean#L29) · [第 11 条 · 及时办理](条文补录1201.lean#L611) · [第 12 条 · 禁止行为](条文补录001.lean#L1003) · [第 13 条 · 明示承办与办理环节](条文补录6501.lean#L346) · [第 14 条 · 主语或事项与履行记录](条文补录10701.lean#L410) · [15](北京市古树名木保护管理条例.lean#L49) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L120) · [第 17 条 · 明示承办与办理环节](条文补录6501.lean#L362) · [第 18 条 · 责令事项核对](条文补录2601.lean#L68) · [第 19 条 · 明示承办与办理环节](条文补录6501.lean#L378) · [20](北京市古树名木保护管理条例.lean#L71) · [第 21 条 · 条件与规范方向核对](条文补录7001.lean#L131) · [第 22 条 · 擅自行为禁止核对](条文补录6901.lean#L40) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L394) · [第 24 条 · 追责前提及认定核对](条文补录13701.lean#L281) · [第 25 条 · 履职行为行政处分核对](条文补录3401.lean#L12) · [第 26 条 · 施行日](条文补录14201.lean#L506) |
| [北京市可再生能源开发利用条例](原文/北京市可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L371) · [第 2 条 · 地域和事项](条文补录301.lean#L951) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L86) · [第 4 条 · 加强工作力度核对](条文补录2801.lean#L494) · [第 5 条 · 直接负责事项](条文补录801.lean#L371) · [第 6 条 · 各级职责](条文补录701.lean#L222) · [第 7 条 · 制度建立和完善分项核对](条文补录7201.lean#L326) · [8](北京市可再生能源开发利用条例.lean#L11) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L282) · [第 10 条 · 指定事件之后的办理记录](条文补录13601.lean#L90) · [第 11 条 · 纳入或列入事项](条文补录1601.lean#L558) · [第 12 条 · 按项核对办理要求](条文补录9301.lean#L369) · [第 13 条 · 鼓励与支持事项](条文补录1501.lean#L852) · [第 14 条 · 义务](行为规范001.lean#L1018) · [第 15 条 · 支持事项](条文补录1501.lean#L866) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L132) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L951) · [第 18 条 · 规定要求核对](条文补录1401.lean#L221) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L785) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L300) · [第 22 条 · 义务](行为规范001.lean#L1022) · [第 23 条 · 会同办理](条文补录1201.lean#L624) · [24](北京市可再生能源开发利用条例.lean#L28) · [第 25 条 · 依规办理核对](条文补录3801.lean#L82) · [第 26 条 · 义务](行为规范001.lean#L1026) · [第 27 条 · 单类引用要求核对](条文补录5201.lean#L147) · [第 28 条 · 制度建设动作核对](条文补录7201.lean#L341) · [第 29 条 · 健全或完善事项](条文补录1601.lean#L571) · [第 30 条 · 义务](行为规范001.lean#L1030) · [第 31 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L715) · [第 32 条 · 支持事项](条文补录1501.lean#L880) · [第 33 条 · 义务](行为规范001.lean#L1034) · [34](北京市可再生能源开发利用条例.lean#L44) · [第 35 条 · 根据实际情况办理](条文补录1801.lean#L168) · [第 36 条 · 单项政策用词核对](条文补录6401.lean#L29) · [第 37 条 · 义务](行为规范001.lean#L1038) · [第 38 条 · 施行日](条文补录001.lean#L1023) |
| [北京市司法鉴定管理条例](原文/北京市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d) | 40 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L386) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L26) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L101) · [第 4 条 · 职责分工事项](条文补录801.lean#L386) · [第 5 条 · 并列五项任务](条文补录1101.lean#L832) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L734) · [第 7 条 · 鼓励事项](条文补录1501.lean#L894) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L753) · [第 9 条 · 须事先办理手续](条文补录1301.lean#L299) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L803) · [第 11 条 · 条件义务](条文补录401.lean#L860) · [第 12 条 · 条件义务](条文补录401.lean#L873) · [第 13 条 · 单类引用要求核对](条文补录5201.lean#L162) · [第 14 条 · 任一情形](条文补录001.lean#L1036) · [第 15 条 · 任一情形](条文补录001.lean#L1054) · [第 16 条 · 义务](行为规范001.lean#L1045) · [第 17 条 · 条件义务](条文补录401.lean#L886) · [第 18 条 · 条件下的两项义务](条文补录601.lean#L677) · [第 19 条 · 数量下限](条文补录101.lean#L654) · [第 20 条 · 禁止行为](条文补录001.lean#L1076) · [第 21 条 · 许可条件与依据](条文补录2101.lean#L402) · [第 22 条 · 可选行为记录](条文补录9901.lean#L259) · [第 23 条 · 列举情形之一](条文补录301.lean#L967) · [第 24 条 · 列举情形之一](条文补录301.lean#L988) · [第 25 条 · 前件和对应事项之事实前提](条文补录19501.lean#L170) · [第 26 条 · 任一情形](条文补录001.lean#L1099) · [第 27 条 · 规定要求核对](条文补录1401.lean#L234) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L283) · [第 29 条 · 可选委托、授权及邀请](条文补录3101.lean#L348) · [第 30 条 · 前件合读与履行义务](条文补录15301.lean#L821) · [第 31 条 · 任一情形](条文补录001.lean#L1118) · [第 32 条 · 前件合读与履行义务](条文补录15301.lean#L839) · [第 33 条 · 义务](行为规范001.lean#L1049) · [第 34 条 · 依法办理主体核对](条文补录5501.lean#L68) · [35](北京市司法鉴定管理条例.lean#L13) · [第 36 条 · 本项后果与明列前提下的处罚条件及认定核对](条文补录19301.lean#L46) · [第 37 条 · 按引导语核对前两项的归属](条文补录16301.lean#L198) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L299) · [第 39 条 · 指定主体实际经办的核对](条文补录13901.lean#L299) · [第 40 条 · 施行日](条文补录001.lean#L1135) |
| [北京市各级人民代表大会常务委员会监督条例](原文/北京市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a) | 91 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L401) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L165) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L857) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L428) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L316) · [第 6 条 · 各级职责](条文补录701.lean#L235) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L299) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L333) · [第 9 条 · 报告报送要求](条文补录2401.lean#L232) · [第 10 条 · 义务](行为规范001.lean#L1056) · [第 11 条 · 义务](行为规范001.lean#L1060) · [第 12 条 · 本级机关与本地层级的匹配](条文补录30401.lean#L27) · [第 13 条 · 主体许可行为](条文补录901.lean#L649) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L131) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L362) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L145) · [第 17 条 · 日数提前量核对](条文补录3201.lean#L40) · [第 18 条 · 对字限定与同案行为核对](条文补录8101.lean#L146) · [第 19 条 · 履行时间限定核对](条文补录6201.lean#L26) · [第 20 条 · 前件和对应事项之事后办理](条文补录19501.lean#L188) · [第 21 条 · 可选事项正反记录核对](条文补录9701.lean#L572) · [第 22 条 · 可选决策程序](条文补录3101.lean#L376) · [第 23 条 · 义务](行为规范001.lean#L1064) · [第 24 条 · 列举事项的分项归属](条文补录12801.lean#L80) · [第 25 条 · 义务](行为规范001.lean#L1068) · [第 26 条 · 义务](行为规范001.lean#L1072) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L145) · [第 28 条 · 条件履责分支核对](条文补录3701.lean#L306) · [第 29 条 · 条件义务](条文补录401.lean#L899) · [第 30 条 · 义务](行为规范001.lean#L1076) · [第 31 条 · 义务](行为规范001.lean#L1080) · [第 32 条 · 可选事项正反记录核对](条文补录9701.lean#L592) · [第 33 条 · 可选决策程序](条文补录3101.lean#L390) · [第 34 条 · 列明手段与对应事项核对](条文补录9001.lean#L86) · [第 35 条 · 所引规范类别与依据范围](条文补录31701.lean#L24) · [第 36 条 · 明确事项核对](条文补录3001.lean#L129) · [第 37 条 · 许可条件与完整事项](条文补录2101.lean#L415) · [第 38 条 · 可选办理方式](条文补录3101.lean#L404) · [第 39 条 · 两项义务分句核对](条文补录4901.lean#L46) · [第 40 条 · 及时办理](条文补录1201.lean#L637) · [第 41 条 · 同一记录办理事项核对](条文补录6701.lean#L315) · [第 42 条 · 履行时间限定核对](条文补录6201.lean#L42) · [第 43 条 · 前件和对应事项之事后办理](条文补录19501.lean#L206) · [第 44 条 · 可选事项正反记录核对](条文补录9701.lean#L612) · [第 45 条 · 可选决策程序](条文补录3101.lean#L418) · [第 46 条 · 义务](行为规范001.lean#L1084) · [第 47 条 · 许可条件与完整事项](条文补录2101.lean#L428) · [第 48 条 · 工作措施与目标分列核对](条文补录10401.lean#L772) · [第 49 条 · 直接负责事项](条文补录801.lean#L401) · [第 50 条 · 工作措施与目标分列核对](条文补录10401.lean#L791) · [51](北京市各级人民代表大会常务委员会监督条例.lean#L11) · [第 52 条 · 列举前两项分别核对](条文补录6101.lean#L79) · [第 53 条 · 地方治理明确措施的记录](条文补录21101.lean#L221) · [54](北京市各级人民代表大会常务委员会监督条例.lean#L31) · [第 55 条 · 选项和选项分句分别核对](条文补录10301.lean#L140) · [56](北京市各级人民代表大会常务委员会监督条例.lean#L60) · [57](北京市各级人民代表大会常务委员会监督条例.lean#L79) · [第 58 条 · 列举情形之一](条文补录301.lean#L1011) · [59](北京市各级人民代表大会常务委员会监督条例.lean#L103) · [第 60 条 · 许可条件与完整事项](条文补录2101.lean#L441) · [第 61 条 · 完整前件与指定办理分支](条文补录13201.lean#L130) · [第 62 条 · 日数余量](条文补录001.lean#L1148) · [63](北京市各级人民代表大会常务委员会监督条例.lean#L121) · [第 64 条 · 完整前件与应办分支](条文补录13201.lean#L147) · [第 65 条 · 义务](行为规范001.lean#L1088) · [第 66 条 · 触发事实下的义务记录](条文补录12301.lean#L30) · [第 67 条 · 义务](行为规范001.lean#L1092) · [68](北京市各级人民代表大会常务委员会监督条例.lean#L145) · [第 69 条 · 加强工作](条文补录1701.lean#L116) · [第 70 条 · 条件履责分支核对](条文补录3701.lean#L320) · [第 71 条 · 按参照援引核对办理](条文补录9401.lean#L164) · [第 72 条 · 当时履责分支核对](条文补录3701.lean#L334) · [第 73 条 · 主语或事项与履行记录](条文补录10701.lean#L446) · [第 74 条 · 可选行为记录](条文补录9901.lean#L278) · [第 75 条 · 明列依据与办理记录核对](条文补录7401.lean#L146) · [第 76 条 · 及时办理](条文补录1201.lean#L650) · [第 77 条 · 日数余量](条文补录001.lean#L1163) · [第 78 条 · 及时办理](条文补录1201.lean#L663) · [第 79 条 · 明示记载内容核对](条文补录3001.lean#L142) · [第 80 条 · 行使条件与完整事项](条文补录2101.lean#L454) · [第 81 条 · 条件与行为同案核对](条文补录8201.lean#L11) · [第 82 条 · 明示前提的承办核对](条文补录10601.lean#L148) · [第 83 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L147) · [第 84 条 · 许可条件与完整事项](条文补录2101.lean#L467) · [第 85 条 · 主体许可行为](条文补录901.lean#L662) · [第 86 条 · 条件义务](条文补录401.lean#L912) · [第 87 条 · 义务](行为规范001.lean#L1096) · [第 88 条 · 条件许可行为](条文补录901.lean#L675) · [第 89 条 · 向字限定与同案行为核对](条文补录8101.lean#L161) · [第 90 条 · 过半数](条文补录101.lean#L665) · [第 91 条 · 施行日](条文补录14201.lean#L520) |
| [北京市各级人民代表大会常务委员会规范性文件备案审查条例](原文/北京市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L83) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L356) · [第 3 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L82) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L114) · [第 5 条 · 义务](行为规范001.lean#L1103) · [第 6 条 · 协同原则与两端核对](条文补录7701.lean#L41) · [第 7 条 · 义务](行为规范001.lean#L1107) · [第 8 条 · 按项核对办理要求](条文补录9301.lean#L386) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L403) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L810) · [11](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L11) · [12](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L31) · [第 13 条 · 义务](行为规范001.lean#L1111) · [第 14 条 · 列举前两项分别核对](条文补录6101.lean#L96) · [第 15 条 · 义务](行为规范001.lean#L1115) · [第 16 条 · 同句分段核对可选行为与可选行为](条文补录13001.lean#L66) · [17](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L55) · [第 18 条 · 任一情形](条文补录001.lean#L1180) · [第 19 条 · 许可条件与完整事项](条文补录2101.lean#L480) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L57) · [第 21 条 · 义务](行为规范001.lean#L1119) · [22](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L73) · [第 23 条 · 日数余量](条文补录001.lean#L1199) · [第 24 条 · 工作日数余量](条文补录001.lean#L1213) · [25](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L92) · [第 26 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L96) · [第 27 条 · 正向行为及其限定核对](条文补录7601.lean#L316) · [第 28 条 · 加强工作力度核对](条文补录2801.lean#L507) · [第 29 条 · 日数余量](条文补录001.lean#L1228) · [30](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L116) · [第 31 条 · 按项核对可选方式](条文补录9301.lean#L420) · [第 32 条 · 日数余量](条文补录001.lean#L1244) · [第 33 条 · 条件许可行为](条文补录901.lean#L688) · [第 34 条 · 阶段义务](条文补录501.lean#L210) · [第 35 条 · 条件义务](条文补录401.lean#L925) · [第 36 条 · 并列行为核对](条文补录2301.lean#L278) · [第 37 条 · 义务](行为规范001.lean#L1123) · [第 38 条 · 义务](行为规范001.lean#L1127) · [第 39 条 · 逐年办理](条文补录1201.lean#L676) · [40](北京市各级人民代表大会常务委员会规范性文件备案审查条例.lean#L134) · [第 41 条 · 义务](行为规范001.lean#L1131) · [第 42 条 · 报告报送要求](条文补录2401.lean#L245) · [第 43 条 · 触发事实下的义务记录](条文补录12301.lean#L47) · [第 44 条 · 参照执行与事项核对](条文补录8501.lean#L179) · [第 45 条 · 施行日](条文补录001.lean#L1258) |
| [北京市国家工作人员宪法宣誓组织办法](原文/北京市国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9) | 14 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L138) · [第 2 条 · 履行方式限定核对](条文补录6201.lean#L58) · [第 3 条 · 按项核对办理要求](条文补录9301.lean#L437) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L454) · [第 5 条 · 公示公开要求](条文补录2401.lean#L258) · [第 6 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L335) · [8](北京市国家工作人员宪法宣誓组织办法.lean#L11) · [9](北京市国家工作人员宪法宣誓组织办法.lean#L29) · [10](北京市国家工作人员宪法宣誓组织办法.lean#L51) · [第 11 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L352) · [第 12 条 · 可选行为记录](条文补录9901.lean#L297) · [13](北京市国家工作人员宪法宣誓组织办法.lean#L72) · [第 14 条 · 施行日](条文补录14201.lean#L534) |
| [北京市国际交往语言环境建设条例](原文/北京市国际交往语言环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb) | 35 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L156) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L193) · [第 3 条 · 规定要求核对](条文补录1401.lean#L247) · [第 4 条 · 加强工作](条文补录1701.lean#L129) · [第 5 条 · 直接负责事项](条文补录801.lean#L416) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L965) · [第 7 条 · 义务](行为规范001.lean#L1138) · [第 8 条 · 所据情况和办理记录](条文补录10901.lean#L131) · [第 9 条 · 两项措施逐项核对](条文补录10401.lean#L829) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L148) · [第 11 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L100) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L753) · [第 13 条 · 条件许可行为](条文补录901.lean#L701) · [第 14 条 · 义务](行为规范001.lean#L1142) · [第 15 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L468) · [第 16 条 · 同案履行及禁止核对](条文补录6001.lean#L160) · [第 17 条 · 可选事项正反记录核对](条文补录9701.lean#L632) · [第 18 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L215) · [第 19 条 · 鼓励事项](条文补录1501.lean#L908) · [第 20 条 · 义务](行为规范001.lean#L1146) · [第 21 条 · 义务](行为规范001.lean#L1150) · [第 22 条 · 并列原则分项复核](条文补录5901.lean#L116) · [第 23 条 · 加强工作](条文补录1701.lean#L142) · [第 24 条 · 加强工作](条文补录1701.lean#L155) · [第 25 条 · 工作措施与目标分列核对](条文补录10401.lean#L848) · [第 26 条 · 义务](行为规范001.lean#L1154) · [第 27 条 · 鼓励事项](条文补录1501.lean#L922) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L979) · [第 29 条 · 鼓励事项](条文补录1501.lean#L936) · [30](北京市国际交往语言环境建设条例.lean#L13) · [31](北京市国际交往语言环境建设条例.lean#L30) · [32](北京市国际交往语言环境建设条例.lean#L47) · [33](北京市国际交往语言环境建设条例.lean#L69) · [第 34 条 · 规定要求核对](条文补录1401.lean#L260) · [第 35 条 · 施行日](条文补录14201.lean#L548) |
| [北京市图书馆条例](原文/北京市图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1) | 45 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L101) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L41) · [第 3 条 · 义务限定核对·原则要求](条文补录10001.lean#L180) · [第 4 条 · 职责分工事项](条文补录801.lean#L431) · [第 5 条 · 义务](行为规范002.lean#L12) · [第 6 条 · 义务](行为规范002.lean#L16) · [第 7 条 · 义务](行为规范002.lean#L20) · [第 8 条 · 义务](行为规范002.lean#L24) · [第 9 条 · 加强工作](条文补录1701.lean#L168) · [第 10 条 · 鼓励事项](条文补录1501.lean#L950) · [第 11 条 · 鼓励事项](条文补录1501.lean#L964) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L690) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L471) · [第 14 条 · 协助职责核对](条文补录2801.lean#L520) · [第 15 条 · 义务](行为规范002.lean#L28) · [第 16 条 · 义务](行为规范002.lean#L32) · [17](北京市图书馆条例.lean#L10) · [第 18 条 · 两项禁止](条文补录601.lean#L703) · [第 19 条 · 义务](行为规范002.lean#L36) · [第 20 条 · 遵照依据核对](条文补录2701.lean#L194) · [21](北京市图书馆条例.lean#L47) · [22](北京市图书馆条例.lean#L85) · [第 23 条 · 同一记录办理事项核对](条文补录6701.lean#L331) · [第 24 条 · 并列行为核对](条文补录2301.lean#L292) · [第 25 条 · 可选行为记录](条文补录9901.lean#L316) · [第 26 条 · 行动合法性核对](条文补录2501.lean#L221) · [第 27 条 · 办理程度核对](条文补录2501.lean#L234) · [第 28 条 · 单项政策用词核对](条文补录6401.lean#L48) · [第 29 条 · 逐项权利核对](条文补录4301.lean#L60) · [30](北京市图书馆条例.lean#L107) · [第 31 条 · 应为事项正反记录核对](条文补录9701.lean#L652) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L672) · [第 33 条 · 参加职责核对](条文补录2801.lean#L533) · [第 34 条 · 主语或事项与履行记录](条文补录10701.lean#L464) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L692) · [第 36 条 · 标准规范核对](条文补录1401.lean#L273) · [第 37 条 · 办理程度核对](条文补录2501.lean#L247) · [第 38 条 · 首项明确行为的履行义务](条文补录18401.lean#L96) · [第 39 条 · 周期办理](条文补录1201.lean#L689) · [40](北京市图书馆条例.lean#L128) · [第 41 条 · 鼓励事项](条文补录1501.lean#L978) · [第 42 条 · 列举行为择一核对](条文补录4201.lean#L123) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L234) · [第 44 条 · 罚款区间](条文补录001.lean#L1271) · [第 45 条 · 施行日](条文补录001.lean#L1287) |
| [北京市土壤污染防治条例](原文/北京市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L416) · [第 2 条 · 地域和事项](条文补录301.lean#L1033) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L112) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L248) · [第 5 条 · 职责分工事项](条文补录801.lean#L446) · [第 6 条 · 行动合法性核对](条文补录2501.lean#L260) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L546) · [第 8 条 · 支持事项](条文补录1501.lean#L992) · [第 9 条 · 阶段义务](条文补录501.lean#L223) · [第 10 条 · 直接负责事项](条文补录801.lean#L461) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L493) · [第 12 条 · 分工和事项分别核对](条文补录6801.lean#L85) · [第 13 条 · 范围含有明示项目](条文补录21201.lean#L78) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L875) · [第 15 条 · 义务](行为规范002.lean#L43) · [第 16 条 · 数量下限](条文补录101.lean#L680) · [第 17 条 · 直接禁止行为](条文补录1301.lean#L312) · [第 18 条 · 分句条件义务](条文补录601.lean#L716) · [第 19 条 · 会同办理](条文补录1201.lean#L702) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L893) · [第 21 条 · 条件义务](条文补录401.lean#L938) · [第 22 条 · 正向行为及其限定核对](条文补录7601.lean#L332) · [第 23 条 · 义务](行为规范002.lean#L47) · [第 24 条 · 并列行为核对](条文补录2301.lean#L306) · [第 25 条 · 分句条件义务](条文补录601.lean#L729) · [第 26 条 · 分项义务](条文补录301.lean#L1050) · [第 27 条 · 办理管理主体](条文补录2201.lean#L376) · [第 28 条 · 义务](行为规范002.lean#L51) · [第 29 条 · 主体许可行为](条文补录901.lean#L714) · [第 30 条 · 会同办理义务核对](条文补录4401.lean#L44) · [第 31 条 · 条件义务](条文补录401.lean#L951) · [第 32 条 · 条件义务](条文补录401.lean#L964) · [第 33 条 · 义务](行为规范002.lean#L55) · [第 34 条 · 同一记录办理事项核对](条文补录6701.lean#L347) · [第 36 条 · 按引导语核对前两项的归属](条文补录16301.lean#L232) · [第 38 条 · 两类引用要求核对](条文补录5201.lean#L177) · [第 39 条 · 应为事项正反记录核对](条文补录9701.lean#L712) · [第 40 条 · 条件义务](条文补录401.lean#L977) · [第 41 条 · 提前量](条文补录101.lean#L692) · [第 42 条 · 分项义务](条文补录301.lean#L1068) · [第 43 条 · 直接禁止行为](条文补录1301.lean#L325) · [第 44 条 · 并列时效核对](条文补录2301.lean#L320) · [第 45 条 · 首项核对办理要求](条文补录17501.lean#L54) · [第 46 条 · 罚款上限](条文补录101.lean#L707) · [47](北京市土壤污染防治条例.lean#L13) · [48](北京市土壤污染防治条例.lean#L30) · [49](北京市土壤污染防治条例.lean#L58) · [50](北京市土壤污染防治条例.lean#L80) · [51](北京市土壤污染防治条例.lean#L97) · [52](北京市土壤污染防治条例.lean#L123) · [53](北京市土壤污染防治条例.lean#L149) · [54](北京市土壤污染防治条例.lean#L166) · [55](北京市土壤污染防治条例.lean#L192) · [56](北京市土壤污染防治条例.lean#L214) · [第 57 条 · 施行日](条文补录14201.lean#L562) |
| [北京市地方金融监督管理条例](原文/北京市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5) | 57 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L83) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L26) · [第 3 条 · 并列原则核对](条文补录1401.lean#L286) · [第 4 条 · 依法履行事项核对](条文补录5501.lean#L82) · [第 5 条 · 层级职责核对](条文补录4701.lean#L193) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L867) · [第 7 条 · 职责分工事项](条文补录801.lean#L476) · [第 8 条 · 义务](行为规范002.lean#L62) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L772) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L993) · [第 11 条 · 报批后两项程序核对](条文补录4501.lean#L64) · [第 12 条 · 条件义务](条文补录401.lean#L990) · [第 13 条 · 按项核对办理要求](条文补录9301.lean#L488) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L505) · [第 15 条 · 义务](行为规范002.lean#L66) · [第 16 条 · 义务](行为规范002.lean#L70) · [第 17 条 · 并列两项任务](条文补录1101.lean#L845) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L181) · [第 19 条 · 主体许可行为](条文补录901.lean#L727) · [第 20 条 · 建立与健全事项](条文补录1601.lean#L584) · [第 21 条 · 禁止](行为规范002.lean#L74) · [第 22 条 · 并列行为核对](条文补录2301.lean#L334) · [第 23 条 · 主体许可行为](条文补录901.lean#L740) · [第 24 条 · 义务](行为规范002.lean#L78) · [第 25 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L30) · [第 26 条 · 义务](行为规范002.lean#L82) · [第 27 条 · 数量下限](条文补录101.lean#L718) · [第 28 条 · 按项核对可选方式](条文补录9301.lean#L522) · [第 29 条 · 前件合读与选择办理](条文补录15301.lean#L911) · [第 30 条 · 可选行为记录](条文补录9901.lean#L335) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L506) · [32](北京市地方金融监督管理条例.lean#L169) · [第 33 条 · 条件许可行为](条文补录901.lean#L753) · [第 34 条 · 向字限定与同案行为核对](条文补录8101.lean#L176) · [第 35 条 · 义务](行为规范002.lean#L86) · [第 36 条 · 义务](行为规范002.lean#L90) · [第 37 条 · 政策表述与事项](条文补录1901.lean#L1007) · [第 38 条 · 单类引用要求核对](条文补录5201.lean#L192) · [第 39 条 · 义务](行为规范002.lean#L94) · [第 40 条 · 义务](行为规范002.lean#L98) · [第 41 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L369) · [第 42 条 · 分句条件义务](条文补录601.lean#L742) · [第 43 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L386) · [第 44 条 · 并列义务](条文补录401.lean#L1003) · [第 45 条 · 刑事责任分支](条文补录1001.lean#L247) · [46](北京市地方金融监督管理条例.lean#L13) · [47](北京市地方金融监督管理条例.lean#L30) · [48](北京市地方金融监督管理条例.lean#L47) · [49](北京市地方金融监督管理条例.lean#L64) · [50](北京市地方金融监督管理条例.lean#L81) · [51](北京市地方金融监督管理条例.lean#L98) · [52](北京市地方金融监督管理条例.lean#L118) · [53](北京市地方金融监督管理条例.lean#L135) · [第 54 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L164) · [55](北京市地方金融监督管理条例.lean#L152) · [第 56 条 · 直接适用与事项核对](条文补录8501.lean#L207) · [第 57 条 · 施行日](条文补录001.lean#L1300) |
| [北京市城乡规划条例](原文/北京市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0) | 93 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L431) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L81) · [第 3 条 · 同一义务下的连续要求记录](条文补录13301.lean#L28) · [第 4 条 · 遵照依据核对](条文补录2701.lean#L207) · [第 5 条 · 前件合读与履行义务](条文补录15301.lean#L929) · [第 6 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L12) · [第 7 条 · 正向行为及其限定核对](条文补录7601.lean#L348) · [第 8 条 · 直接负责事项](条文补录801.lean#L491) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1021) · [第 10 条 · 加强工作力度核对](条文补录2801.lean#L559) · [第 11 条 · 规划方案核对](条文补录1401.lean#L299) · [第 12 条 · 普遍义务](条文补录701.lean#L261) · [第 13 条 · 健全或完善事项](条文补录1601.lean#L597) · [第 14 条 · 制定编制主体](条文补录2201.lean#L389) · [第 15 条 · 制度建立和完善分项核对](条文补录7201.lean#L371) · [第 16 条 · 首项明确行为的履行义务](条文补录18401.lean#L113) · [第 17 条 · 数量下限](条文补录101.lean#L735) · [第 18 条 · 按项核对办理规定](条文补录9301.lean#L539) · [第 19 条 · 按明文援引核对办理](条文补录9401.lean#L183) · [第 20 条 · 义务限定核对·依据或标准](条文补录10001.lean#L201) · [第 21 条 · 选项和义务分句分别核对](条文补录10301.lean#L156) · [第 22 条 · 义务](行为规范002.lean#L105) · [第 23 条 · 义务](行为规范002.lean#L109) · [第 24 条 · 依明示要求办理](条文补录1801.lean#L194) · [第 25 条 · 制定编制主体](条文补录2201.lean#L402) · [第 26 条 · 职责主体与前置条件](条文补录19601.lean#L7) · [第 27 条 · 数量下限](条文补录101.lean#L750) · [第 28 条 · 制定编制主体](条文补录2201.lean#L415) · [第 29 条 · 规划方案核对](条文补录1401.lean#L312) · [第 30 条 · 并列两项任务](条文补录1101.lean#L858) · [第 31 条 · 义务](行为规范002.lean#L113) · [第 32 条 · 义务](行为规范002.lean#L117) · [第 33 条 · 义务](行为规范002.lean#L121) · [第 34 条 · 分句条件义务](条文补录601.lean#L755) · [第 35 条 · 条件义务](条文补录401.lean#L1016) · [第 36 条 · 按项核对办理要求](条文补录9301.lean#L556) · [第 37 条 · 条件义务](条文补录401.lean#L1029) · [第 38 条 · 日数余量](条文补录001.lean#L1313) · [第 39 条 · 数量上限](条文补录101.lean#L763) · [第 40 条 · 分句条件禁止](条文补录601.lean#L768) · [第 41 条 · 完整前件与指定办理分支](条文补录13201.lean#L164) · [第 42 条 · 数量上限](条文补录101.lean#L774) · [第 43 条 · 条件许可行为](条文补录901.lean#L766) · [第 44 条 · 明示办理依据核对](条文补录6301.lean#L74) · [第 45 条 · 条件义务](条文补录401.lean#L1042) · [第 46 条 · 分句条件义务](条文补录601.lean#L781) · [第 47 条 · 直接禁止行为](条文补录1301.lean#L338) · [第 48 条 · 分句条件义务](条文补录601.lean#L794) · [第 49 条 · 建立或设立事项](条文补录1601.lean#L610) · [第 50 条 · 条件义务](条文补录401.lean#L1055) · [第 51 条 · 分句条件义务](条文补录601.lean#L807) · [第 52 条 · 行动合法性核对](条文补录2501.lean#L273) · [第 53 条 · 首项明确行为的履行义务](条文补录18401.lean#L130) · [第 54 条 · 义务](行为规范002.lean#L125) · [第 55 条 · 正向行为及其限定核对](条文补录7601.lean#L364) · [第 56 条 · 义务](行为规范002.lean#L129) · [第 57 条 · 建立与健全事项](条文补录1601.lean#L623) · [第 58 条 · 义务](行为规范002.lean#L133) · [第 59 条 · 义务](行为规范002.lean#L137) · [第 60 条 · 义务](行为规范002.lean#L141) · [第 61 条 · 直接负责事项](条文补录801.lean#L506) · [第 62 条 · 条件履责分支核对](条文补录3701.lean#L348) · [第 63 条 · 对应履行行为与禁止行为](条文补录9501.lean#L33) · [第 64 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L222) · [第 65 条 · 分句条件禁止](条文补录601.lean#L820) · [第 66 条 · 条件禁止](条文补录401.lean#L1068) · [第 67 条 · 条件履责分支核对](条文补录3701.lean#L362) · [第 68 条 · 义务](行为规范002.lean#L145) · [第 69 条 · 登记备案要求](条文补录2401.lean#L271) · [第 70 条 · 条件下的两项义务](条文补录601.lean#L833) · [第 71 条 · 工作日数余量](条文补录001.lean#L1328) · [第 72 条 · 完整前件与适用依据分支](条文补录13201.lean#L181) · [第 73 条 · 列举情形之一](条文补录301.lean#L1087) · [第 74 条 · 条件义务](条文补录401.lean#L1081) · [第 75 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L191) · [第 76 条 · 明示承办与办理环节](条文补录6501.lean#L410) · [第 77 条 · 本项后果与明列前提下的责令事项及前提核对](条文补录19301.lean#L64) · [第 78 条 · 数量下限](条文补录101.lean#L787) · [第 79 条 · 完整前件与适用依据分支](条文补录13201.lean#L198) · [第 80 条 · 条件许可行为](条文补录901.lean#L779) · [81](北京市城乡规划条例.lean#L13) · [第 82 条 · 处罚条件及认定核对](条文补录13701.lean#L317) · [第 83 条 · 倍数罚款](条文补录101.lean#L799) · [第 84 条 · 处罚条件及认定核对](条文补录13701.lean#L335) · [85](北京市城乡规划条例.lean#L39) · [第 86 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L181) · [第 87 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L198) · [第 88 条 · 完整引文语境下的选择办理](条文补录17801.lean#L137) · [第 89 条 · 分句条件义务](条文补录601.lean#L846) · [第 90 条 · 条件与规范方向核对](条文补录14808.lean#L11) · [第 91 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L30) · [第 92 条 · 列明范围的单向归入](条文补录19401.lean#L78) · [第 93 条 · 施行日](条文补录14201.lean#L576) |
| [北京市城市基础设施特许经营条例](原文/北京市城市基础设施特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610) | 43 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L101) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L221) · [第 4 条 · 清单许可适用](条文补录2001.lean#L167) · [第 5 条 · 原则适用核对](条文补录3801.lean#L96) · [第 6 条 · 直接负责事项](条文补录801.lean#L521) · [第 7 条 · 可选行为记录](条文补录9901.lean#L354) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L380) · [第 9 条 · 分项义务](条文补录301.lean#L1110) · [第 10 条 · 决定审批主体](条文补录2201.lean#L428) · [11](北京市城市基础设施特许经营条例.lean#L11) · [第 12 条 · 分项义务](条文补录301.lean#L1136) · [13](北京市城市基础设施特许经营条例.lean#L29) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L732) · [第 15 条 · 按项核对可选方式](条文补录9301.lean#L573) · [16](北京市城市基础设施特许经营条例.lean#L43) · [第 17 条 · 针对授权或禁止的依据核验](条文补录31701.lean#L39) · [第 18 条 · 阶段义务](条文补录501.lean#L236) · [第 19 条 · 义务](行为规范002.lean#L152) · [第 20 条 · 义务](行为规范002.lean#L156) · [第 21 条 · 分句条件义务](条文补录601.lean#L859) · [第 22 条 · 可选程序对象核对](条文补录2901.lean#L110) · [第 23 条 · 主语或事项与履行记录](条文补录10701.lean#L482) · [第 24 条 · 义务](行为规范002.lean#L160) · [第 25 条 · 批准或同意等前提](条文补录501.lean#L249) · [第 26 条 · 义务](行为规范002.lean#L164) · [第 27 条 · 义务](行为规范002.lean#L168) · [第 28 条 · 义务](行为规范002.lean#L172) · [第 29 条 · 特定人义务与承担记录](条文补录21401.lean#L26) · [第 30 条 · 条件义务](条文补录401.lean#L1094) · [第 31 条 · 条件义务](条文补录401.lean#L1107) · [第 32 条 · 并列主体的禁止行为](条文补录13101.lean#L26) · [第 33 条 · 可选行为中的两个分支](条文补录11801.lean#L12) · [第 34 条 · 义务](行为规范002.lean#L176) · [第 35 条 · 明示办理依据核对](条文补录6301.lean#L90) · [第 36 条 · 义务](行为规范002.lean#L180) · [第 37 条 · 直接禁止行为](条文补录1301.lean#L351) · [第 38 条 · 义务](行为规范002.lean#L184) · [第 39 条 · 义务](行为规范002.lean#L188) · [第 40 条 · 列举情形择一核对](条文补录4201.lean#L137) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L364) · [第 42 条 · 刑事责任分支](条文补录1001.lean#L260) · [第 43 条 · 施行日](条文补录14201.lean#L590) |
| [北京市城市更新条例](原文/北京市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf) | 59 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L46) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L42) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L487) · [第 4 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L28) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L350) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L220) · [第 7 条 · 分句条件义务](条文补录601.lean#L872) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1006) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L386) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L240) · [第 11 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L506) · [第 12 条 · 转引依据与办理记录](条文补录13501.lean#L122) · [第 13 条 · 公示公开要求](条文补录2401.lean#L284) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L363) · [第 15 条 · 条件义务](条文补录401.lean#L1120) · [第 16 条 · 分句明示机构与承办事项](条文补录16201.lean#L82) · [17](北京市城市更新条例.lean#L11) · [第 18 条 · 清单权利适用](条文补录2001.lean#L181) · [第 19 条 · 清单义务适用](条文补录2001.lean#L195) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L752) · [第 21 条 · 可选行为记录](条文补录9901.lean#L373) · [第 22 条 · 许可条件与依据](条文补录2101.lean#L519) · [第 23 条 · 可选事项正反记录核对](条文补录9701.lean#L772) · [第 24 条 · 条件许可行为](条文补录901.lean#L792) · [第 25 条 · 并列两项任务](条文补录1101.lean#L871) · [第 26 条 · 条件许可行为](条文补录901.lean#L805) · [第 27 条 · 条件许可行为](条文补录901.lean#L818) · [第 28 条 · 条件许可行为](条文补录901.lean#L831) · [第 29 条 · 条件义务](条文补录401.lean#L1133) · [第 30 条 · 条件许可行为](条文补录901.lean#L844) · [第 31 条 · 可选事项正反记录核对](条文补录9701.lean#L792) · [第 32 条 · 条件义务](条文补录401.lean#L1146) · [第 33 条 · 适用语境与选择办理](条文补录13801.lean#L181) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L636) · [第 35 条 · 条件许可行为](条文补录901.lean#L857) · [第 36 条 · 条件义务](条文补录401.lean#L1159) · [第 37 条 · 主体许可行为](条文补录901.lean#L870) · [第 38 条 · 参照事件与行动次序核对](条文补录8201.lean#L26) · [第 39 条 · 听取职责核对](条文补录2801.lean#L572) · [第 40 条 · 加强工作](条文补录1701.lean#L181) · [第 41 条 · 数量下限](条文补录101.lean#L814) · [第 42 条 · 可选组织及规划](条文补录3101.lean#L432) · [第 43 条 · 会同办理义务核对](条文补录4401.lean#L60) · [第 44 条 · 许可条件与依据](条文补录2101.lean#L532) · [第 45 条 · 并列原则分项复核](条文补录5901.lean#L131) · [第 46 条 · 条件义务](条文补录401.lean#L1172) · [第 47 条 · 完整引文语境下的选择办理](条文补录17801.lean#L155) · [第 48 条 · 前件合读与履行义务](条文补录15301.lean#L947) · [第 49 条 · 批准或同意等前提](条文补录501.lean#L262) · [第 50 条 · 选项和选项分句分别核对](条文补录10301.lean#L172) · [第 51 条 · 数量上限](条文补录101.lean#L833) · [第 52 条 · 同一记录办理事项核对](条文补录6701.lean#L379) · [第 53 条 · 政策表述与事项](条文补录1901.lean#L1035) · [第 54 条 · 加强工作](条文补录1701.lean#L194) · [第 55 条 · 行动合法性核对](条文补录2501.lean#L286) · [第 56 条 · 义务](行为规范002.lean#L195) · [第 57 条 · 同案履行及禁止核对](条文补录6001.lean#L175) · [第 58 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L48) · [第 59 条 · 施行日](条文补录14201.lean#L604) |
| [北京市基本农田保护条例](原文/北京市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c) | 29 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L174) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L56) · [第 3 条 · 地域和事项](条文补录301.lean#L1168) · [第 4 条 · 并列主体义务核对](条文补录5401.lean#L39) · [第 5 条 · 义务](行为规范002.lean#L202) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L198) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L233) · [8](北京市基本农田保护条例.lean#L11) · [第 9 条 · 按项核对办理要求](条文补录9301.lean#L590) · [10](北京市基本农田保护条例.lean#L32) · [第 11 条 · 职责分工事项](条文补录801.lean#L536) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L377) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L390) · [第 15 条 · 行动合法性核对](条文补录2501.lean#L299) · [第 16 条 · 办理事项与权限核对](条文补录9801.lean#L138) · [第 17 条 · 明列事项的承办核对](条文补录10601.lean#L165) · [第 18 条 · 直接禁止行为](条文补录1301.lean#L403) · [第 19 条 · 加强工作](条文补录1701.lean#L207) · [第 20 条 · 义务](行为规范002.lean#L206) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1049) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L395) · [第 23 条 · 会同办理](条文补录1201.lean#L715) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L426) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L273) · [第 26 条 · 刑事责任分支](条文补录1001.lean#L286) · [第 27 条 · 完整前件与适用依据分支](条文补录13201.lean#L215) · [第 28 条 · 补充转引与本地空缺记录](条文补录13501.lean#L138) · [第 29 条 · 施行日](条文补录14201.lean#L618) |
| [北京市外商投资条例](原文/北京市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d) | 44 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L446) · [第 2 条 · 地域和事项](条文补录301.lean#L1184) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L791) · [4](北京市外商投资条例.lean#L11) · [第 5 条 · 职责分工事项](条文补录801.lean#L551) · [第 6 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L810) · [第 7 条 · 条件下的义务与禁止](条文补录601.lean#L885) · [第 8 条 · 许可条件与依据](条文补录2101.lean#L545) · [9](北京市外商投资条例.lean#L38) · [第 10 条 · 并列五项任务](条文补录1101.lean#L884) · [第 11 条 · 统筹职责核对](条文补录2801.lean#L585) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L376) · [第 13 条 · 会同办理](条文补录1201.lean#L728) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1063) · [第 15 条 · 鼓励事项](条文补录1501.lean#L1020) · [第 16 条 · 鼓励事项](条文补录1501.lean#L1034) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1077) · [第 18 条 · 开展活动](条文补录1701.lean#L220) · [第 19 条 · 政策表述与事项](条文补录1901.lean#L1091) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L161) · [第 21 条 · 可选办理方式](条文补录3101.lean#L446) · [第 22 条 · 依规办理核对](条文补录3801.lean#L110) · [第 23 条 · 条件下的两项义务](条文补录601.lean#L898) · [第 24 条 · 并列两项任务](条文补录1101.lean#L897) · [第 25 条 · 并列行为核对](条文补录2301.lean#L348) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L401) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L886) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1105) · [第 29 条 · 列明手段与对应事项核对](条文补录9001.lean#L101) · [第 30 条 · 义务](行为规范002.lean#L213) · [第 31 条 · 会同办理](条文补录1201.lean#L741) · [第 32 条 · 义务](行为规范002.lean#L217) · [第 33 条 · 建立与健全事项](条文补录1601.lean#L649) · [第 34 条 · 按明文援引核对办理](条文补录9401.lean#L202) · [第 35 条 · 并列两项任务](条文补录1101.lean#L910) · [第 36 条 · 主体许可行为](条文补录901.lean#L883) · [第 37 条 · 条件履责分支核对](条文补录3701.lean#L390) · [第 38 条 · 加强工作](条文补录1701.lean#L233) · [第 39 条 · 同一记录办理事项核对](条文补录6701.lean#L411) · [40](北京市外商投资条例.lean#L58) · [第 41 条 · 任一情形](条文补录001.lean#L1342) · [第 42 条 · 条件义务](条文补录401.lean#L1185) · [43](北京市外商投资条例.lean#L74) · [第 44 条 · 施行日](条文补录001.lean#L1360) |
| [北京市大型群众性活动安全管理条例](原文/北京市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L461) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L95) · [第 3 条 · 同一记录办理事项核对](条文补录6701.lean#L427) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L525) · [第 5 条 · 义务](行为规范002.lean#L224) · [第 6 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L28) · [第 7 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L829) · [第 8 条 · 按引导语核对前两项义务](条文补录16301.lean#L249) · [第 9 条 · 条件履责分支核对](条文补录3701.lean#L404) · [第 10 条 · 按引导语核对前两项义务](条文补录16301.lean#L266) · [第 11 条 · 明确事项核对](条文补录3001.lean#L155) · [第 12 条 · 并列义务](条文补录401.lean#L1198) · [第 13 条 · 分项义务](条文补录301.lean#L1200) · [第 14 条 · 任一情形](条文补录001.lean#L1373) · [第 15 条 · 列举情形之一](条文补录301.lean#L1225) · [第 16 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L403) · [第 17 条 · 明确事项核对](条文补录3001.lean#L168) · [第 18 条 · 分项义务](条文补录301.lean#L1244) · [第 19 条 · 工作日数余量](条文补录001.lean#L1389) · [第 20 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L420) · [第 21 条 · 任一情形](条文补录001.lean#L1403) · [第 22 条 · 擅自行为限制](条文补录1301.lean#L416) · [23](北京市大型群众性活动安全管理条例.lean#L11) · [24](北京市大型群众性活动安全管理条例.lean#L29) · [第 25 条 · 并列行为核对](条文补录2301.lean#L362) · [第 26 条 · 分项义务](条文补录301.lean#L1269) · [第 27 条 · 同案两步履行核对](条文补录6001.lean#L190) · [第 28 条 · 条件下的两项义务](条文补录601.lean#L911) · [第 29 条 · 分项义务](条文补录301.lean#L1290) · [第 30 条 · 分项义务](条文补录301.lean#L1309) · [第 31 条 · 义务](行为规范002.lean#L228) · [第 33 条 · 罚款区间](条文补录001.lean#L1420) · [第 34 条 · 罚款区间](条文补录001.lean#L1433) · [第 35 条 · 罚款区间](条文补录001.lean#L1447) · [第 36 条 · 罚款区间](条文补录001.lean#L1460) · [第 37 条 · 罚款区间](条文补录001.lean#L1474) · [第 38 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L215) · [第 39 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L209) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L299) · [第 41 条 · 刑事责任分支](条文补录1001.lean#L312) · [第 42 条 · 前件合读与履行义务](条文补录15301.lean#L965) · [第 43 条 · 施行日](条文补录14201.lean#L635) |
| [北京市大气污染防治条例](原文/北京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b) | 126 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L476) · [第 2 条 · 地域和事项](条文补录301.lean#L1329) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L544) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L812) · [第 5 条 · 主语或事项与履行记录](条文补录10701.lean#L500) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L662) · [第 7 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L118) · [第 8 条 · 义务](行为规范002.lean#L235) · [第 9 条 · 纳入或列入事项](条文补录1601.lean#L675) · [第 10 条 · 义务](行为规范002.lean#L239) · [第 11 条 · 义务](行为规范002.lean#L243) · [第 12 条 · 义务](行为规范002.lean#L247) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L207) · [第 14 条 · 层级履行核对](条文补录4701.lean#L208) · [第 15 条 · 层级履行核对](条文补录4701.lean#L223) · [第 16 条 · 义务](行为规范002.lean#L251) · [第 17 条 · 分工和事项分别核对](条文补录6801.lean#L100) · [第 18 条 · 并列义务](条文补录401.lean#L1211) · [第 19 条 · 义务](行为规范002.lean#L255) · [第 20 条 · 明示主体的整句履行义务](条文补录14901.lean#L113) · [第 21 条 · 义务](行为规范002.lean#L259) · [第 22 条 · 义务](行为规范002.lean#L263) · [第 23 条 · 义务](行为规范002.lean#L267) · [第 24 条 · 义务](行为规范002.lean#L271) · [第 25 条 · 并列义务](条文补录401.lean#L1224) · [第 26 条 · 特定人义务与承担记录](条文补录21401.lean#L43) · [第 27 条 · 标准规范核对](条文补录1401.lean#L325) · [第 28 条 · 建立或设立事项](条文补录1601.lean#L688) · [第 29 条 · 阶段义务](条文补录501.lean#L275) · [第 30 条 · 义务](行为规范002.lean#L275) · [第 31 条 · 正向行为及其限定核对](条文补录7601.lean#L396) · [第 32 条 · 依明示要求办理](条文补录1801.lean#L220) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L754) · [第 34 条 · 数量下限](条文补录101.lean#L846) · [第 35 条 · 并列行为核对](条文补录2301.lean#L376) · [第 36 条 · 义务](行为规范002.lean#L279) · [第 37 条 · 规定要求核对](条文补录1401.lean#L338) · [第 38 条 · 明示主体的整句行使权利](条文补录14901.lean#L130) · [第 39 条 · 权利行使逐份记录核对](条文补录9101.lean#L372) · [第 40 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L563) · [第 41 条 · 依明示要求办理](条文补录1801.lean#L233) · [第 42 条 · 并列行为核对](条文补录2301.lean#L390) · [第 43 条 · 并列工作原则逐项记录](条文补录11101.lean#L29) · [第 44 条 · 制定编制主体](条文补录2201.lean#L441) · [第 45 条 · 决定审批主体](条文补录2201.lean#L454) · [第 46 条 · 事前禁令分支核对](条文补录3701.lean#L418) · [第 47 条 · 单独分句中的禁止行为](条文补录16401.lean#L65) · [第 48 条 · 会同分工核对](条文补录4401.lean#L76) · [第 49 条 · 会同办理](条文补录1201.lean#L767) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L429) · [第 51 条 · 在字限定与同案行为核对](条文补录8101.lean#L191) · [第 52 条 · 单项禁止记录核对](条文补录10101.lean#L112) · [第 53 条 · 依明示要求办理](条文补录1801.lean#L246) · [第 54 条 · 会同办理义务核对](条文补录4401.lean#L92) · [第 55 条 · 义务](行为规范002.lean#L283) · [第 56 条 · 分句条件义务](条文补录601.lean#L924) · [第 57 条 · 义务](行为规范002.lean#L287) · [第 58 条 · 并列行为核对](条文补录2301.lean#L404) · [第 59 条 · 直接禁止行为](条文补录1301.lean#L442) · [第 60 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L31) · [第 61 条 · 禁止](行为规范002.lean#L291) · [第 62 条 · 工作措施与目标分列核对](条文补录10401.lean#L905) · [第 63 条 · 许可条件与完整事项](条文补录2101.lean#L558) · [第 64 条 · 并列行为核对](条文补录2301.lean#L418) · [第 65 条 · 明示必要前提与行为顺序](条文补录23301.lean#L8) · [第 66 条 · 标准规范核对](条文补录1401.lean#L351) · [第 67 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L66) · [第 68 条 · 对字限定与同案行为核对](条文补录8101.lean#L206) · [第 69 条 · 及时办理](条文补录1201.lean#L780) · [第 70 条 · 义务](行为规范002.lean#L295) · [第 71 条 · 许可条件与依据](条文补录2101.lean#L571) · [第 72 条 · 层级履行核对](条文补录4701.lean#L238) · [第 73 条 · 当时履责分支核对](条文补录3701.lean#L432) · [第 74 条 · 标准规范核对](条文补录1401.lean#L364) · [第 75 条 · 分句条件义务](条文补录601.lean#L937) · [第 76 条 · 工作措施与目标分列核对](条文补录10401.lean#L924) · [第 77 条 · 鼓励事项](条文补录1501.lean#L1048) · [第 78 条 · 并列行为核对](条文补录2301.lean#L432) · [第 79 条 · 明示途径核对](条文补录2701.lean#L246) · [第 80 条 · 义务](行为规范002.lean#L299) · [第 81 条 · 及时办理](条文补录1201.lean#L793) · [第 82 条 · 条件下的义务与禁止](条文补录601.lean#L950) · [第 83 条 · 行动合法性核对](条文补录2501.lean#L312) · [第 84 条 · 同一记录办理事项核对](条文补录6701.lean#L443) · [第 85 条 · 义务](行为规范002.lean#L303) · [第 86 条 · 分句条件义务](条文补录601.lean#L963) · [第 87 条 · 阶段义务](条文补录501.lean#L288) · [第 88 条 · 条件义务](条文补录401.lean#L1237) · [第 89 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L227) · [第 90 条 · 列举行为择一核对](条文补录4201.lean#L151) · [91](北京市大气污染防治条例.lean#L13) · [92](北京市大气污染防治条例.lean#L36) · [93](北京市大气污染防治条例.lean#L58) · [94](北京市大气污染防治条例.lean#L80) · [95](北京市大气污染防治条例.lean#L97) · [96](北京市大气污染防治条例.lean#L120) · [97](北京市大气污染防治条例.lean#L143) · [98](北京市大气污染防治条例.lean#L160) · [99](北京市大气污染防治条例.lean#L182) · [100](北京市大气污染防治条例.lean#L199) · [101](北京市大气污染防治条例.lean#L216) · [第 102 条 · 完整前件与指定办理分支](条文补录13201.lean#L232) · [103](北京市大气污染防治条例.lean#L233) · [第 104 条 · 同版引款前件](条文补录10201.lean#L48) · [105](北京市大气污染防治条例.lean#L251) · [106](北京市大气污染防治条例.lean#L274) · [107](北京市大气污染防治条例.lean#L291) · [108](北京市大气污染防治条例.lean#L308) · [109](北京市大气污染防治条例.lean#L331) · [110](北京市大气污染防治条例.lean#L348) · [第 111 条 · 倍数罚款](条文补录101.lean#L858) · [112](北京市大气污染防治条例.lean#L379) · [113](北京市大气污染防治条例.lean#L397) · [114](北京市大气污染防治条例.lean#L414) · [第 115 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L245) · [116](北京市大气污染防治条例.lean#L432) · [117](北京市大气污染防治条例.lean#L449) · [第 118 条 · 责令事项核对](条文补录2601.lean#L82) · [119](北京市大气污染防治条例.lean#L466) · [120](北京市大气污染防治条例.lean#L483) · [121](北京市大气污染防治条例.lean#L505) · [122](北京市大气污染防治条例.lean#L522) · [123](北京市大气污染防治条例.lean#L539) · [124](北京市大气污染防治条例.lean#L556) · [第 125 条 · 追责前提及认定核对](条文补录13701.lean#L353) · [第 126 条 · 施行日](条文补录14201.lean#L649) |
| [北京市学前教育条例](原文/北京市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7) | 29 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L491) · [第 2 条 · 地域和事项](条文补录301.lean#L1345) · [第 3 条 · 政策表述与事项](条文补录1901.lean#L1119) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L943) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L832) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L962) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L42) · [第 8 条 · 义务](行为规范002.lean#L310) · [第 9 条 · 职责分工事项](条文补录801.lean#L566) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L412) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L983) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L390) · [13](北京市学前教育条例.lean#L11) · [14](北京市学前教育条例.lean#L37) · [第 15 条 · 义务](行为规范002.lean#L314) · [16](北京市学前教育条例.lean#L69) · [第 17 条 · 前件合读与履行义务](条文补录15301.lean#L1001) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L459) · [19](北京市学前教育条例.lean#L85) · [第 20 条 · 依规办理核对](条文补录3801.lean#L124) · [第 21 条 · 指定主体实际经办的核对](条文补录13901.lean#L367) · [第 22 条 · 同案两步履行核对](条文补录6001.lean#L205) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L455) · [第 24 条 · 完整前件与适用依据分支](条文补录13201.lean#L249) · [第 25 条 · 同版引款前件](条文补录10201.lean#L66) · [第 26 条 · 明示承办与办理环节](条文补录6501.lean#L442) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L58) · [第 28 条 · 两类引用要求核对](条文补录5201.lean#L207) · [第 29 条 · 施行日](条文补录14201.lean#L663) |
| [北京市安全生产条例](原文/北京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2) | 66 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L506) · [第 2 条 · 地域和事项](条文补录301.lean#L1363) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L215) · [第 4 条 · 义务](行为规范002.lean#L321) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L274) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L100) · [第 7 条 · 并列义务](条文补录401.lean#L1250) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L384) · [第 9 条 · 义务](行为规范002.lean#L325) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L848) · [第 11 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L867) · [第 12 条 · 制度建立和完善分项核对](条文补录7201.lean#L416) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1019) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L259) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L460) · [第 17 条 · 义务](行为规范002.lean#L329) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L75) · [第 19 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L9) · [第 20 条 · 分句条件义务](条文补录601.lean#L976) · [第 21 条 · 义务](行为规范002.lean#L333) · [第 22 条 · 义务](行为规范002.lean#L337) · [第 23 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L49) · [第 24 条 · 明示应办分句的履行与缺失](条文补录30201.lean#L32) · [第 25 条 · 首项明确行为的履行义务](条文补录18401.lean#L147) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L468) · [第 27 条 · 并列三项任务](条文补录1101.lean#L923) · [第 29 条 · 分项义务](条文补录301.lean#L1379) · [第 30 条 · 分句条件义务](条文补录601.lean#L989) · [第 31 条 · 分项义务](条文补录301.lean#L1399) · [第 32 条 · 两类标准或规定的适用分支](条文补录31301.lean#L26) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L598) · [第 34 条 · 分项义务](条文补录301.lean#L1418) · [第 35 条 · 条件下的两项义务](条文补录601.lean#L1002) · [第 36 条 · 前件合读与履行义务](条文补录15301.lean#L1037) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L437) · [第 38 条 · 前件合读与履行义务](条文补录15301.lean#L1055) · [第 39 条 · 指定承办关系与权限](条文补录21501.lean#L31) · [第 40 条 · 组织活动](条文补录1701.lean#L246) · [第 41 条 · 同案两步履行核对](条文补录6001.lean#L220) · [第 42 条 · 制度建立和完善分项核对](条文补录7201.lean#L431) · [第 43 条 · 义务](行为规范002.lean#L341) · [第 44 条 · 明示途径核对](条文补录2701.lean#L259) · [第 45 条 · 义务](行为规范002.lean#L345) · [第 47 条 · 报请办理环节与受文机关](条文补录29201.lean#L44) · [第 48 条 · 直接禁止行为](条文补录1301.lean#L481) · [第 49 条 · 分句条件义务](条文补录601.lean#L1015) · [第 50 条 · 条件下的义务与禁止](条文补录601.lean#L1028) · [第 51 条 · 建立与健全事项](条文补录1601.lean#L701) · [第 52 条 · 根据实际情况办理](条文补录1801.lean#L272) · [第 53 条 · 加强工作](条文补录1701.lean#L259) · [第 54 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L45) · [第 55 条 · 义务](行为规范002.lean#L349) · [第 56 条 · 分句条件义务](条文补录601.lean#L1041) · [第 57 条 · 义务](行为规范002.lean#L353) · [58](北京市安全生产条例.lean#L13) · [59](北京市安全生产条例.lean#L37) · [60](北京市安全生产条例.lean#L59) · [第 61 条 · 责令事项及前提核对](条文补录13701.lean#L371) · [62](北京市安全生产条例.lean#L81) · [第 63 条 · 事项与原文指定办理方](条文补录18801.lean#L130) · [第 66 条 · 施行日](条文补录001.lean#L1487) |
| [北京市宗教事务条例](原文/北京市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L521) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L235) · [第 3 条 · 两项禁止](条文补录601.lean#L1054) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L582) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L146) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1073) · [第 7 条 · 禁止行为与对象同案核对](条文补录7601.lean#L428) · [第 8 条 · 行动合法性核对](条文补录2501.lean#L325) · [第 9 条 · 职责分工事项](条文补录801.lean#L581) · [第 10 条 · 分句条件义务](条文补录601.lean#L1067) · [11](北京市宗教事务条例.lean#L51) · [第 12 条 · 义务](行为规范002.lean#L360) · [第 13 条 · 义务](行为规范002.lean#L364) · [第 14 条 · 义务](行为规范002.lean#L368) · [15](北京市宗教事务条例.lean#L70) · [第 16 条 · 义务](行为规范002.lean#L372) · [第 17 条 · 条件禁止](条文补录401.lean#L1263) · [第 18 条 · 并列行为核对](条文补录2301.lean#L446) · [第 19 条 · 登记备案要求](条文补录2401.lean#L297) · [第 20 条 · 条件义务](条文补录401.lean#L1276) · [第 21 条 · 办理程度核对](条文补录2501.lean#L338) · [第 22 条 · 事后授权分支核对](条文补录3701.lean#L446) · [第 23 条 · 并列行为核对](条文补录2301.lean#L460) · [第 24 条 · 前件和对应事项之同时办理](条文补录19501.lean#L224) · [第 25 条 · 义务与禁止](条文补录601.lean#L1080) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L494) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L507) · [第 28 条 · 备案报送与收件事实](条文补录11601.lean#L47) · [29](北京市宗教事务条例.lean#L90) · [第 30 条 · 正向行为及其限定核对](条文补录7601.lean#L444) · [第 31 条 · 明示办理依据核对](条文补录6301.lean#L106) · [第 32 条 · 并列禁止记录核对](条文补录10101.lean#L132) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L520) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L533) · [第 35 条 · 立即办理](条文补录1201.lean#L806) · [第 36 条 · 义务](行为规范002.lean#L376) · [第 37 条 · 普遍禁止](条文补录701.lean#L287) · [第 38 条 · 规定要求核对](条文补录1401.lean#L377) · [第 39 条 · 会同办理](条文补录1201.lean#L819) · [第 40 条 · 单独分句中的禁止行为](条文补录16401.lean#L83) · [第 41 条 · 阶段义务](条文补录501.lean#L301) · [第 42 条 · 直接禁止行为](条文补录1301.lean#L546) · [第 43 条 · 依明示要求办理](条文补录1801.lean#L285) · [第 44 条 · 并列行为核对](条文补录2301.lean#L474) · [第 45 条 · 责令事项核对](条文补录2601.lean#L96) · [46](北京市宗教事务条例.lean#L13) · [47](北京市宗教事务条例.lean#L34) · [第 48 条 · 施行日](条文补录001.lean#L1500) |
| [北京市实施《中华人民共和国义务教育法》办法](原文/北京市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22) | 60 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L119) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L446) · [第 3 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L31) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L460) · [第 5 条 · 办理程度核对](条文补录2501.lean#L351) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L300) · [第 7 条 · 义务](行为规范002.lean#L383) · [8](北京市实施《中华人民共和国义务教育法》办法.lean#L11) · [第 9 条 · 并列两项任务](条文补录1101.lean#L936) · [10](北京市实施《中华人民共和国义务教育法》办法.lean#L34) · [11](北京市实施《中华人民共和国义务教育法》办法.lean#L54) · [12](北京市实施《中华人民共和国义务教育法》办法.lean#L90) · [第 13 条 · 行动合法性核对](条文补录2501.lean#L364) · [第 14 条 · 明示办理依据核对](条文补录6301.lean#L122) · [第 15 条 · 禁止](行为规范002.lean#L387) · [第 16 条 · 义务](行为规范002.lean#L391) · [第 17 条 · 义务](行为规范002.lean#L395) · [第 18 条 · 周期办理](条文补录1201.lean#L832) · [第 19 条 · 制定编制主体](条文补录2201.lean#L467) · [第 20 条 · 条件义务](条文补录401.lean#L1289) · [第 21 条 · 并列义务](条文补录401.lean#L1302) · [第 22 条 · 应为事项正反记录核对](条文补录9701.lean#L852) · [第 23 条 · 两项禁止](条文补录601.lean#L1093) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L559) · [第 25 条 · 两项禁止](条文补录601.lean#L1106) · [第 26 条 · 义务](行为规范002.lean#L399) · [第 27 条 · 组织职责核对](条文补录2801.lean#L611) · [第 28 条 · 工作措施与目标分列核对](条文补录10401.lean#L981) · [第 29 条 · 明列依据与办理记录核对](条文补录7401.lean#L176) · [第 30 条 · 义务](行为规范002.lean#L403) · [第 31 条 · 义务](行为规范002.lean#L407) · [第 32 条 · 并列行为核对](条文补录2301.lean#L488) · [第 33 条 · 应为事项正反记录核对](条文补录9701.lean#L872) · [第 34 条 · 统筹职责核对](条文补录2801.lean#L624) · [第 35 条 · 行动与明示依据核对](条文补录2501.lean#L377) · [第 36 条 · 并列行为核对](条文补录2301.lean#L502) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L1000) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L476) · [第 39 条 · 义务](行为规范002.lean#L411) · [第 40 条 · 义务](行为规范002.lean#L415) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L572) · [第 42 条 · 义务](行为规范002.lean#L419) · [第 43 条 · 义务](行为规范002.lean#L423) · [第 44 条 · 纳入或列入事项](条文补录1601.lean#L714) · [第 45 条 · 义务](行为规范002.lean#L427) · [第 46 条 · 纳入或列入事项](条文补录1601.lean#L727) · [第 47 条 · 义务](行为规范002.lean#L431) · [第 48 条 · 制定编制主体](条文补录2201.lean#L480) · [第 49 条 · 并列三项任务](条文补录1101.lean#L949) · [第 50 条 · 分句明示机构与承办事项](条文补录16201.lean#L118) · [第 51 条 · 义务](行为规范002.lean#L435) · [第 52 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L454) · [第 53 条 · 加强工作](条文补录1701.lean#L272) · [第 54 条 · 义务和义务分句分别核对](条文补录10301.lean#L188) · [第 55 条 · 公示公开要求](条文补录2401.lean#L310) · [第 56 条 · 完整前件与适用依据分支](条文补录13201.lean#L266) · [第 57 条 · 处分对象与直接责任核对](条文补录8701.lean#L43) · [第 58 条 · 限期指令核对](条文补录2601.lean#L110) · [第 59 条 · 列举情形择一核对](条文补录4201.lean#L165) · [第 60 条 · 施行日](条文补录14201.lean#L677) |
| [北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d) | 56 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L137) · [第 2 条 · 单类引用要求核对](条文补录5201.lean#L222) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L232) · [第 4 条 · 义务履行逐份记录核对](条文补录9101.lean#L408) · [第 5 条 · 义务](行为规范002.lean#L442) · [第 6 条 · 义务](行为规范002.lean#L446) · [第 7 条 · 逐项权利核对](条文补录4301.lean#L76) · [第 8 条 · 分项义务](条文补录301.lean#L1440) · [第 9 条 · 同一记录办理事项核对](条文补录6701.lean#L475) · [第 10 条 · 监督主体与受监督对象](条文补录23201.lean#L71) · [第 11 条 · 各级职责](条文补录701.lean#L313) · [第 12 条 · 委员会的设立记录](条文补录12001.lean#L12) · [13](北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L11) · [第 14 条 · 按项核对办理要求](条文补录9301.lean#L607) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L584) · [第 16 条 · 过半数](条文补录101.lean#L873) · [第 17 条 · 条件许可行为](条文补录901.lean#L896) · [第 18 条 · 条件许可行为](条文补录901.lean#L909) · [19](北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.lean#L40) · [第 20 条 · 明示记载内容核对](条文补录3001.lean#L181) · [第 21 条 · 明示记载内容核对](条文补录3001.lean#L194) · [第 22 条 · 完整引文语境下的选择办理](条文补录17801.lean#L173) · [第 23 条 · 分工和事项分别核对](条文补录6801.lean#L115) · [第 24 条 · 主体许可行为](条文补录901.lean#L922) · [第 25 条 · 应为事项正反记录核对](条文补录9701.lean#L892) · [第 26 条 · 主体许可行为](条文补录901.lean#L935) · [第 27 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L601) · [第 28 条 · 通知告知要求](条文补录2401.lean#L323) · [第 29 条 · 主体许可行为](条文补录901.lean#L948) · [第 30 条 · 义务](行为规范002.lean#L450) · [第 31 条 · 明示办理依据和办理记录](条文补录10901.lean#L165) · [第 32 条 · 数量下限](条文补录101.lean#L895) · [第 33 条 · 并列行动分别核对](条文补录6001.lean#L235) · [第 34 条 · 义务](行为规范002.lean#L454) · [第 35 条 · 代表发言表决范围](条文补录18601.lean#L109) · [第 36 条 · 立即办理](条文补录1201.lean#L845) · [第 37 条 · 及时办理](条文补录1201.lean#L858) · [第 38 条 · 所据情况和办理记录](条文补录10901.lean#L182) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L492) · [第 40 条 · 义务](行为规范002.lean#L458) · [第 41 条 · 义务](行为规范002.lean#L462) · [第 42 条 · 许可条件与完整事项](条文补录2101.lean#L597) · [第 43 条 · 数量上限](条文补录101.lean#L907) · [第 44 条 · 许可条件与完整事项](条文补录2101.lean#L610) · [第 45 条 · 支持职责核对](条文补录2801.lean#L637) · [第 46 条 · 加强工作力度核对](条文补录2801.lean#L650) · [第 47 条 · 阶段义务](条文补录501.lean#L314) · [第 48 条 · 阶段义务](条文补录501.lean#L327) · [第 49 条 · 处分对象及认定核对](条文补录13701.lean#L389) · [第 50 条 · 明示途径核对](条文补录2701.lean#L272) · [第 51 条 · 义务](行为规范002.lean#L466) · [第 52 条 · 义务](行为规范002.lean#L470) · [第 53 条 · 义务](行为规范002.lean#L474) · [第 54 条 · 列举情形之一](条文补录301.lean#L1463) · [第 55 条 · 列举情形之一](条文补录301.lean#L1481) · [第 56 条 · 施行日](条文补录14201.lean#L691) |
| [北京市实施《中华人民共和国农业技术推广法》办法](原文/北京市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e) | 30 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L155) · [第 2 条 · 义务](行为规范002.lean#L481) · [第 3 条 · 加强工作](条文补录1701.lean#L285) · [第 4 条 · 奖励适用对象核对](条文补录4801.lean#L57) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L461) · [第 6 条 · 建立或设立事项](条文补录1601.lean#L740) · [第 8 条 · 义务](行为规范002.lean#L485) · [9](北京市实施《中华人民共和国农业技术推广法》办法.lean#L11) · [第 10 条 · 实际情况和需要核对](条文补录7401.lean#L191) · [第 11 条 · 许可条件与完整事项](条文补录2101.lean#L623) · [第 12 条 · 政策表述与事项](条文补录1901.lean#L1133) · [13](北京市实施《中华人民共和国农业技术推广法》办法.lean#L37) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L508) · [第 15 条 · 义务](行为规范002.lean#L489) · [第 16 条 · 可选行为记录](条文补录9901.lean#L392) · [第 17 条 · 制度运行与推行核对](条文补录7201.lean#L476) · [第 18 条 · 工作措施与目标分列核对](条文补录10401.lean#L1019) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L912) · [第 20 条 · 鼓励事项](条文补录1501.lean#L1062) · [第 21 条 · 普遍禁止](条文补录701.lean#L326) · [第 22 条 · 普遍禁止](条文补录701.lean#L339) · [第 23 条 · 首项明确行为的选择办理](条文补录18401.lean#L164) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L585) · [第 25 条 · 义务](行为规范002.lean#L493) · [第 26 条 · 义务](行为规范002.lean#L497) · [第 27 条 · 义务](行为规范002.lean#L501) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L221) · [第 29 条 · 办理管理主体](条文补录2201.lean#L493) |
| [北京市实施《中华人民共和国农民专业合作社法》办法](原文/北京市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd) | 51 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L173) · [第 2 条 · 地域和事项](条文补录301.lean#L1505) · [第 3 条 · 定义的属类与限定语核对](条文补录7301.lean#L71) · [第 4 条 · 分项义务](条文补录301.lean#L1521) · [第 5 条 · 依法履行事项核对](条文补录5501.lean#L96) · [第 6 条 · 义务](行为规范002.lean#L508) · [第 7 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L72) · [第 8 条 · 条件义务](条文补录401.lean#L1315) · [第 9 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L132) · [10](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L11) · [11](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L33) · [第 12 条 · 为字限定与同案行为核对](条文补录8101.lean#L236) · [第 13 条 · 完整引文语境下的选择办理](条文补录17801.lean#L191) · [第 14 条 · 登记备案要求](条文补录2401.lean#L336) · [15](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L56) · [第 16 条 · 数量下限](条文补录101.lean#L922) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L753) · [第 18 条 · 分句条件义务](条文补录601.lean#L1119) · [19](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L100) · [第 20 条 · 并列依据核对](条文补录2301.lean#L516) · [第 21 条 · 公示公开要求](条文补录2401.lean#L349) · [第 22 条 · 可选委托、授权及邀请](条文补录3101.lean#L474) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L871) · [第 24 条 · 加强工作力度核对](条文补录2801.lean#L663) · [第 25 条 · 分句条件义务](条文补录601.lean#L1132) · [第 26 条 · 义务](行为规范002.lean#L512) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L471) · [第 28 条 · 遵照依据核对](条文补录2701.lean#L285) · [第 29 条 · 义务](行为规范002.lean#L516) · [第 31 条 · 条件禁止](条文补录401.lean#L1328) · [第 32 条 · 义务](行为规范002.lean#L520) · [第 33 条 · 各级职责](条文补录701.lean#L352) · [34](北京市实施《中华人民共和国农民专业合作社法》办法.lean#L124) · [第 35 条 · 对字限定与同案行为核对](条文补录8101.lean#L251) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L766) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1076) · [第 38 条 · 鼓励事项](条文补录1501.lean#L1090) · [第 39 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L60) · [第 40 条 · 义务](行为规范002.lean#L524) · [第 41 条 · 可选组织及规划](条文补录3101.lean#L488) · [第 42 条 · 义务](行为规范002.lean#L528) · [第 43 条 · 义务](行为规范002.lean#L532) · [第 44 条 · 分句条件义务](条文补录601.lean#L1145) · [第 45 条 · 条件义务](条文补录401.lean#L1341) · [第 47 条 · 列举情形之一](条文补录301.lean#L1541) · [第 48 条 · 办理管理主体](条文补录2201.lean#L506) · [第 49 条 · 追责前提及认定核对](条文补录13701.lean#L407) · [第 50 条 · 条件履责分支核对](条文补录3701.lean#L460) · [第 51 条 · 施行日](条文补录14201.lean#L708) |
| [北京市实施《中华人民共和国动物防疫法》办法](原文/北京市实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f) | 27 | [1](北京市实施《中华人民共和国动物防疫法》办法.lean#L84) · [第 3 条 · 明示义务主体与共同条件](条文补录27201.lean#L72) · [第 4 条 · 按属地及机关层级核对办理主体](条文补录25301.lean#L103) · [第 5 条 · 明示依据与义务适用事项](条文补录25501.lean#L25) · [6](北京市实施《中华人民共和国动物防疫法》办法.lean#L99) · [第 8 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L134) · [第 9 条 · 义务](行为规范002.lean#L539) · [第 10 条 · 义务](行为规范002.lean#L543) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1091) · [第 13 条 · 条件义务](条文补录401.lean#L1354) · [14](北京市实施《中华人民共和国动物防疫法》办法.lean#L115) · [第 15 条 · 分项义务](条文补录301.lean#L1562) · [第 16 条 · 数量下限](条文补录101.lean#L933) · [17](北京市实施《中华人民共和国动物防疫法》办法.lean#L137) · [18](北京市实施《中华人民共和国动物防疫法》办法.lean#L158) · [第 19 条 · 事项与原文指定办理方](条文补录18801.lean#L147) · [第 20 条 · 前件合读与选择办理](条文补录15301.lean#L1109) · [第 21 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L55) · [第 22 条 · 条件义务](条文补录401.lean#L1367) · [23](北京市实施《中华人民共和国动物防疫法》办法.lean#L13) · [24](北京市实施《中华人民共和国动物防疫法》办法.lean#L40) · [25](北京市实施《中华人民共和国动物防疫法》办法.lean#L57) · [第 27 条 · 施行日](条文补录18101.lean#L48) |
| [北京市实施《中华人民共和国反恐怖主义法》办法](原文/北京市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89) | 41 | [第 2 条 · 地域和事项](条文补录301.lean#L1586) · [4](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L75) · [5](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L90) · [第 9 条 · 义务](行为规范002.lean#L550) · [11](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L115) · [第 13 条 · 义务](行为规范002.lean#L554) · [第 17 条 · 义务](行为规范002.lean#L558) · [第 18 条 · 立即办理](条文补录1201.lean#L884) · [第 19 条 · 分句条件义务](条文补录601.lean#L1158) · [第 20 条 · 明示办理依据核对](条文补录6301.lean#L138) · [第 21 条 · 协助职责核对](条文补录2801.lean#L676) · [22](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L130) · [第 23 条 · 分句条件义务](条文补录601.lean#L1171) · [第 25 条 · 条件许可行为](条文补录901.lean#L961) · [第 26 条 · 分句条件禁止](条文补录601.lean#L1184) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L298) · [29](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L144) · [第 35 条 · 罚款上限](条文补录101.lean#L946) · [36](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L13) · [37](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L31) · [第 38 条 · 罚款上限](条文补录101.lean#L958) · [39](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L48) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L325) · [第 41 条 · 施行日](条文补录001.lean#L1513) |
| [北京市实施《中华人民共和国国家通用语言文字法》若干规定](原文/北京市实施《中华人民共和国国家通用语言文字法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97) | 18 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L191) · [第 2 条 · 应为事项正反记录核对](条文补录9701.lean#L932) · [第 3 条 · 义务](行为规范002.lean#L565) · [第 4 条 · 办理管理主体](条文补录2201.lean#L519) · [第 5 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L92) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L524) · [第 7 条 · 纳入或列入事项](条文补录1601.lean#L779) · [第 8 条 · 主语或事项与履行记录](条文补录10701.lean#L518) · [9](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L11) · [第 10 条 · 纳入或列入事项](条文补录1601.lean#L792) · [第 11 条 · 主语或事项与履行记录](条文补录10701.lean#L536) · [12](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L30) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L554) · [第 14 条 · 标准规范核对](条文补录1401.lean#L390) · [15](北京市实施《中华人民共和国国家通用语言文字法》若干规定.lean#L51) · [第 16 条 · 责令事项及前提核对](条文补录13701.lean#L425) · [第 17 条 · 依法履行事项核对](条文补录5501.lean#L110) · [第 18 条 · 施行日](条文补录001.lean#L1526) |
| [北京市实施《中华人民共和国国防教育法》办法](原文/北京市实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169) | 33 | [第 2 条 · 地域和事项](条文补录301.lean#L1602) · [第 8 条 · 明示途径核对](条文补录2701.lean#L298) · [第 9 条 · 义务](行为规范002.lean#L572) · [第 10 条 · 义务](行为规范002.lean#L576) · [第 13 条 · 建立或设立事项](条文补录1601.lean#L805) · [第 14 条 · 义务](行为规范002.lean#L580) · [第 16 条 · 义务](行为规范002.lean#L584) · [第 19 条 · 村居委员会职责](条文补录701.lean#L365) · [第 21 条 · 义务](行为规范002.lean#L588) · [25](北京市实施《中华人民共和国国防教育法》办法.lean#L11) · [第 26 条 · 并列行为核对](条文补录2301.lean#L530) · [第 29 条 · 并列两项任务](条文补录1101.lean#L962) · [第 31 条 · 刑事责任分支](条文补录1001.lean#L338) · [第 32 条 · 刑事责任分支](条文补录1001.lean#L351) |
| [北京市实施《中华人民共和国城市居民委员会组织法》办法](原文/北京市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f) | 39 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L209) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L46) · [第 3 条 · 条件下的两项义务](条文补录601.lean#L1197) · [第 4 条 · 制度建立和完善分项核对](条文补录7201.lean#L491) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L237) · [第 6 条 · 指定主体实际经办的核对](条文补录13901.lean#L401) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L252) · [第 8 条 · 可选事项正反记录核对](条文补录9701.lean#L952) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1104) · [第 10 条 · 分项义务](条文补录301.lean#L1618) · [第 11 条 · 数量下限](条文补录101.lean#L969) · [第 12 条 · 及时办理](条文补录1201.lean#L897) · [第 13 条 · 条件义务](条文补录401.lean#L1380) · [第 14 条 · 分项义务](条文补录301.lean#L1643) · [15](北京市实施《中华人民共和国城市居民委员会组织法》办法.lean#L11) · [第 16 条 · 机构身份与职责记录](条文补录13401.lean#L46) · [第 17 条 · 义务](行为规范002.lean#L595) · [第 18 条 · 数量上限](条文补录101.lean#L982) · [第 19 条 · 日数余量](条文补录001.lean#L1539) · [第 20 条 · 比例下限](条文补录101.lean#L994) · [第 21 条 · 明列经办方与办理记录](条文补录12401.lean#L72) · [第 22 条 · 条件义务](条文补录401.lean#L1393) · [第 23 条 · 比例下限](条文补录101.lean#L1009) · [第 24 条 · 义务](行为规范002.lean#L599) · [第 25 条 · 义务](行为规范002.lean#L603) · [第 26 条 · 分句条件义务](条文补录601.lean#L1210) · [第 27 条 · 义务](行为规范002.lean#L607) · [第 28 条 · 义务](行为规范002.lean#L611) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L598) · [第 30 条 · 分期最低次数核对](条文补录5701.lean#L11) · [第 31 条 · 办理管理主体](条文补录2201.lean#L532) · [第 32 条 · 义务](行为规范002.lean#L615) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L267) · [第 34 条 · 履行时间限定核对](条文补录6201.lean#L74) · [第 35 条 · 直接禁止行为](条文补录1301.lean#L611) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1147) · [第 38 条 · 职责分配中的具体承办事项](条文补录21501.lean#L53) · [第 39 条 · 施行日](条文补录001.lean#L1554) |
| [北京市实施《中华人民共和国妇女权益保障法》办法](原文/北京市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26) | 49 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L227) · [第 2 条 · 依明示要求办理](条文补录1801.lean#L311) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1038) · [第 4 条 · 政策表述与事项](条文补录1901.lean#L1161) · [第 5 条 · 并列行为核对](条文补录2301.lean#L544) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L378) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1118) · [第 8 条 · 村居委员会职责](条文补录701.lean#L391) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L540) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L556) · [第 11 条 · 主体权利行使](条文补录901.lean#L974) · [第 12 条 · 适应关系核对](条文补录2701.lean#L311) · [第 13 条 · 并列行为核对](条文补录2301.lean#L558) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L624) · [15](北京市实施《中华人民共和国妇女权益保障法》办法.lean#L11) · [第 16 条 · 村居委员会职责](条文补录701.lean#L404) · [第 17 条 · 并列三项任务](条文补录1101.lean#L975) · [第 18 条 · 对应履行行为与禁止行为](条文补录9501.lean#L54) · [第 19 条 · 同案履行及禁止核对](条文补录6001.lean#L250) · [第 20 条 · 可选办理方式](条文补录3101.lean#L502) · [第 21 条 · 义务](行为规范002.lean#L622) · [第 22 条 · 义务](行为规范002.lean#L626) · [第 23 条 · 义务](行为规范002.lean#L630) · [第 24 条 · 组织实施主体](条文补录2201.lean#L545) · [第 25 条 · 阶段禁止](条文补录501.lean#L340) · [第 26 条 · 前件合读与禁止行为](条文补录15301.lean#L1127) · [第 27 条 · 条件禁止](条文补录401.lean#L1406) · [第 28 条 · 适用语境与禁止行为](条文补录13801.lean#L249) · [第 29 条 · 行动合法性核对](条文补录2501.lean#L390) · [第 30 条 · 相邻行为分别核对权利与禁止](条文补录17701.lean#L84) · [第 31 条 · 单独分句中的禁止行为](条文补录16401.lean#L101) · [第 32 条 · 直接禁止行为](条文补录14818.lean#L13) · [第 33 条 · 阶段义务](条文补录501.lean#L353) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L637) · [第 35 条 · 适用语境与行使权利](条文补录13801.lean#L266) · [第 36 条 · 应为事项正反记录核对](条文补录9701.lean#L972) · [第 37 条 · 禁止行为与对象同案核对](条文补录7601.lean#L572) · [第 38 条 · 明示权利分句的行使与保留](条文补录30201.lean#L78) · [第 39 条 · 并列义务](条文补录401.lean#L1419) · [第 40 条 · 应为事项正反记录核对](条文补录9701.lean#L992) · [第 41 条 · 条件许可行为](条文补录901.lean#L987) · [第 42 条 · 选项和权利分句分别核对](条文补录10301.lean#L204) · [第 43 条 · 选项和义务分句分别核对](条文补录10301.lean#L220) · [第 44 条 · 机关承办候选逐项核对](条文补录6601.lean#L74) · [第 45 条 · 责令改正事项核对](条文补录8901.lean#L41) · [第 46 条 · 两条可选路径核对](条文补录5301.lean#L53) · [第 47 条 · 处分对象及认定核对](条文补录13701.lean#L443) · [第 48 条 · 完整前件与适用依据分支](条文补录13201.lean#L283) · [第 49 条 · 施行日](条文补录14201.lean#L722) |
| [北京市实施《中华人民共和国工会法》办法](原文/北京市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe) | 57 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L245) · [第 2 条 · 工作措施与目标分列核对](条文补录10401.lean#L1057) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L650) · [第 4 条 · 同一义务下的连续要求记录](条文补录13301.lean#L45) · [第 5 条 · 单类引用要求核对](条文补录5201.lean#L282) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L506) · [第 7 条 · 会同机构与办理环节](条文补录7501.lean#L86) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1076) · [第 9 条 · 禁止行为与对象同案核对](条文补录7601.lean#L588) · [第 10 条 · 分句条件义务](条文补录601.lean#L1223) · [第 11 条 · 条件与规范方向核对](条文补录7001.lean#L146) · [第 12 条 · 行动与明示依据核对](条文补录2501.lean#L403) · [第 13 条 · 条件义务](条文补录401.lean#L1432) · [第 14 条 · 禁止](行为规范002.lean#L637) · [第 15 条 · 分句条件义务](条文补录601.lean#L1236) · [第 16 条 · 按明文援引核对办理](条文补录9401.lean#L221) · [第 17 条 · 义务履行逐份记录核对](条文补录9101.lean#L426) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L444) · [第 19 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L113) · [第 20 条 · 提前量](条文补录101.lean#L1024) · [第 21 条 · 义务履行逐份记录核对](条文补录9101.lean#L462) · [第 22 条 · 许可条件与完整事项](条文补录2101.lean#L636) · [第 23 条 · 会同办理义务核对](条文补录4401.lean#L108) · [第 24 条 · 分句条件义务](条文补录601.lean#L1249) · [第 25 条 · 当时履责分支核对](条文补录3701.lean#L474) · [26](北京市实施《中华人民共和国工会法》办法.lean#L11) · [第 27 条 · 同案履行及禁止核对](条文补录6001.lean#L265) · [第 28 条 · 完整引文语境下的行使权利](条文补录17801.lean#L209) · [第 29 条 · 分句条件义务](条文补录601.lean#L1262) · [第 30 条 · 立即办理](条文补录1201.lean#L910) · [第 31 条 · 工作措施与目标分列核对](条文补录10401.lean#L1095) · [第 32 条 · 许可条件与完整事项](条文补录2101.lean#L649) · [第 33 条 · 指定主体实际经办的核对](条文补录13901.lean#L418) · [第 34 条 · 地方治理明确措施的记录](条文补录21101.lean#L259) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L435) · [第 36 条 · 分句条件义务](条文补录601.lean#L1275) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L521) · [第 38 条 · 周期办理](条文补录1201.lean#L923) · [第 39 条 · 并列两项任务](条文补录1101.lean#L988) · [第 40 条 · 义务中的两个备选分支](条文补录11801.lean#L30) · [第 41 条 · 义务履行逐份记录核对](条文补录9101.lean#L480) · [第 42 条 · 指定主体实际经办的核对](条文补录13901.lean#L452) · [第 43 条 · 义务](行为规范002.lean#L641) · [第 44 条 · 数量上限](条文补录101.lean#L1038) · [第 45 条 · 两类引用要求核对](条文补录5201.lean#L297) · [第 46 条 · 行动合法性核对](条文补录2501.lean#L416) · [第 47 条 · 分句条件义务](条文补录601.lean#L1288) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L488) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L1012) · [第 50 条 · 直接禁止行为](条文补录1301.lean#L663) · [51](北京市实施《中华人民共和国工会法》办法.lean#L37) · [第 52 条 · 列举情形择一核对](条文补录4201.lean#L179) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L461) · [第 54 条 · 转引依据与办理记录](条文补录13501.lean#L154) · [第 55 条 · 列举情形择一核对](条文补录4201.lean#L193) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L207) · [第 57 条 · 施行日](条文补录001.lean#L1567) |
| [北京市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/北京市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81) | 25 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L192) · [第 2 条 · 单项禁止记录核对](条文补录10101.lean#L152) · [第 3 条 · 并列义务](条文补录401.lean#L1445) · [第 4 条 · 可选承办与办理环节](条文补录6501.lean#L458) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1032) · [第 6 条 · 可选组织及规划](条文补录3101.lean#L516) · [第 7 条 · 普遍禁止](条文补录701.lean#L417) · [第 8 条 · 两类引用要求核对](条文补录5201.lean#L312) · [第 9 条 · 单独分句中的禁止行为](条文补录16401.lean#L119) · [第 10 条 · 条件权利行使](条文补录901.lean#L1000) · [第 11 条 · 条件下的两项义务](条文补录601.lean#L1301) · [第 12 条 · 正向行为及其限定核对](条文补录7601.lean#L604) · [第 13 条 · 明列事项的承办核对](条文补录10601.lean#L182) · [第 14 条 · 明列依据与办理记录核对](条文补录7401.lean#L206) · [第 15 条 · 两类引用要求核对](条文补录5201.lean#L327) · [16](北京市实施《中华人民共和国归侨侨眷权益保护法》办法.lean#L11) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L342) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1145) · [第 19 条 · 事项发生阶段核对](条文补录7001.lean#L161) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L676) · [第 21 条 · 条件义务](条文补录401.lean#L1458) · [第 22 条 · 阶段禁止](条文补录501.lean#L366) · [第 23 条 · 普遍禁止](条文补录701.lean#L430) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L364) · [第 25 条 · 施行日](条文补录14201.lean#L736) |
| [北京市实施《中华人民共和国文物保护法》办法](原文/北京市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6) | 30 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L210) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L57) · [第 3 条 · 直接负责事项](条文补录801.lean#L596) · [第 4 条 · 义务](行为规范002.lean#L648) · [第 5 条 · 直接负责事项](条文补录801.lean#L611) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L536) · [第 7 条 · 层级履行核对](条文补录4701.lean#L253) · [第 8 条 · 分工和事项分别核对](条文补录6801.lean#L130) · [第 9 条 · 制定文件](条文补录1601.lean#L818) · [第 10 条 · 阶段义务](条文补录501.lean#L379) · [第 11 条 · 事项发生阶段核对](条文补录7001.lean#L176) · [第 12 条 · 明示承办与办理环节](条文补录6501.lean#L474) · [第 13 条 · 条件义务](条文补录401.lean#L1471) · [第 14 条 · 及时办理](条文补录1201.lean#L936) · [第 15 条 · 条件义务](条文补录401.lean#L1484) · [第 16 条 · 条件义务](条文补录401.lean#L1497) · [第 17 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L79) · [第 18 条 · 义务](行为规范002.lean#L652) · [19](北京市实施《中华人民共和国文物保护法》办法.lean#L51) · [第 20 条 · 登记备案要求](条文补录2401.lean#L362) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L491) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L831) · [第 23 条 · 事前手续条件分支](条文补录3501.lean#L41) · [第 24 条 · 禁止行为与对象同案核对](条文补录7601.lean#L620) · [第 25 条 · 事前手续条件分支](条文补录3501.lean#L55) · [第 26 条 · 条件义务](条文补录401.lean#L1510) · [第 27 条 · 日数余量](条文补录001.lean#L1580) · [28](北京市实施《中华人民共和国文物保护法》办法.lean#L13) · [29](北京市实施《中华人民共和国文物保护法》办法.lean#L34) · [第 30 条 · 施行日](条文补录14201.lean#L753) |
| [北京市实施《中华人民共和国村民委员会组织法》办法](原文/北京市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804) | 42 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L263) · [第 2 条 · 并列措施记录核对](条文补录11101.lean#L63) · [第 3 条 · 条件下的两项义务](条文补录601.lean#L1314) · [第 4 条 · 制度建立和完善分项核对](条文补录7201.lean#L551) · [第 5 条 · 两类引用要求核对](条文补录5201.lean#L357) · [第 6 条 · 分句明示机构与承办事项](条文补录16201.lean#L136) · [第 7 条 · 单类引用要求核对](条文补录5201.lean#L372) · [第 8 条 · 会议承办候选逐项核对](条文补录6601.lean#L90) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1132) · [第 10 条 · 分项义务](条文补录301.lean#L1671) · [第 11 条 · 普遍禁止](条文补录701.lean#L443) · [第 12 条 · 条件义务](条文补录401.lean#L1523) · [第 13 条 · 分项义务](条文补录301.lean#L1695) · [14](北京市实施《中华人民共和国村民委员会组织法》办法.lean#L11) · [第 15 条 · 机构身份与职责记录](条文补录13401.lean#L64) · [第 16 条 · 义务](行为规范002.lean#L659) · [第 17 条 · 数量上限](条文补录101.lean#L1050) · [第 18 条 · 日数余量](条文补录001.lean#L1594) · [第 19 条 · 日数余量](条文补录001.lean#L1609) · [第 20 条 · 明列经办方与办理记录](条文补录12401.lean#L87) · [第 21 条 · 条件义务](条文补录401.lean#L1536) · [第 22 条 · 分期最低次数核对](条文补录5701.lean#L25) · [第 23 条 · 权利行使逐份记录核对](条文补录9101.lean#L498) · [第 24 条 · 年满周岁](条文补录101.lean#L1062) · [第 25 条 · 义务](行为规范002.lean#L663) · [第 26 条 · 义务](行为规范002.lean#L667) · [第 27 条 · 条件义务](条文补录401.lean#L1549) · [第 28 条 · 分句条件义务](条文补录601.lean#L1327) · [第 29 条 · 义务](行为规范002.lean#L671) · [第 30 条 · 义务](行为规范002.lean#L675) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L689) · [第 32 条 · 分期最低次数核对](条文补录5701.lean#L39) · [第 33 条 · 义务](行为规范002.lean#L679) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L702) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L280) · [第 36 条 · 两类引用要求核对](条文补录5201.lean#L387) · [第 37 条 · 加强工作力度核对](条文补录2801.lean#L689) · [第 38 条 · 直接禁止行为](条文补录1301.lean#L715) · [第 39 条 · 层级履行核对](条文补录4701.lean#L268) · [第 41 条 · 职责分配中的具体承办事项](条文补录21501.lean#L75) · [第 42 条 · 施行日](条文补录14201.lean#L767) |
| [北京市实施《中华人民共和国档案法》办法](原文/北京市实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96) | 39 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L281) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1163) · [第 4 条 · 义务](行为规范002.lean#L686) · [第 5 条 · 义务](行为规范002.lean#L690) · [第 6 条 · 并列原则分项复核](条文补录5901.lean#L161) · [第 7 条 · 分工和事项分别核对](条文补录6801.lean#L145) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L221) · [9](北京市实施《中华人民共和国档案法》办法.lean#L11) · [第 10 条 · 义务](行为规范002.lean#L694) · [第 11 条 · 普遍禁止](条文补录701.lean#L456) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L469) · [第 13 条 · 列举情形择一核对](条文补录4201.lean#L221) · [第 14 条 · 所列场合的承办核对](条文补录10601.lean#L199) · [第 15 条 · 按明文援引核对办理](条文补录9401.lean#L240) · [第 16 条 · 明示承办与办理环节](条文补录6501.lean#L490) · [第 17 条 · 条件义务](条文补录401.lean#L1562) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L844) · [第 19 条 · 主语或事项与履行记录](条文补录10701.lean#L572) · [第 20 条 · 周期办理](条文补录1201.lean#L949) · [第 21 条 · 单类引用要求核对](条文补录5201.lean#L402) · [第 22 条 · 相邻行为分别核对可选行为与可选行为](条文补录17701.lean#L102) · [第 23 条 · 禁令和禁令分句分别核对](条文补录14820.lean#L12) · [第 24 条 · 日数余量](条文补录001.lean#L1626) · [第 25 条 · 依指定依据办理](条文补录1201.lean#L962) · [第 26 条 · 为字限定与同案行为核对](条文补录8101.lean#L266) · [第 27 条 · 可选办理方式](条文补录3101.lean#L530) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L283) · [第 29 条 · 同一记录办理事项核对](条文补录6701.lean#L507) · [第 30 条 · 加强工作](条文补录1701.lean#L298) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L857) · [32](北京市实施《中华人民共和国档案法》办法.lean#L37) · [第 33 条 · 任一情形](条文补录001.lean#L1640) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L283) · [第 35 条 · 罚款区间](条文补录001.lean#L1659) · [第 36 条 · 罚款区间](条文补录001.lean#L1672) · [第 37 条 · 责令限期改正事项核对](条文补录8901.lean#L56) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L377) · [第 39 条 · 施行日](条文补录14201.lean#L781) |
| [北京市实施《中华人民共和国森林法》办法](原文/北京市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L228) · [第 2 条 · 多项原则分项复核](条文补录5901.lean#L176) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L620) · [第 4 条 · 直接负责事项](条文补录801.lean#L626) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1114) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1001) · [第 8 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L26) · [第 9 条 · 义务](行为规范002.lean#L701) · [第 10 条 · 义务](行为规范002.lean#L705) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1014) · [第 12 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L67) · [第 13 条 · 相邻行为分别核对义务与可选行为](条文补录17701.lean#L120) · [第 14 条 · 首项明确行为的履行义务](条文补录18401.lean#L181) · [第 15 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L165) · [第 16 条 · 义务](行为规范002.lean#L709) · [第 17 条 · 单独分句中的履行义务](条文补录16401.lean#L137) · [第 18 条 · 义务](行为规范002.lean#L713) · [第 19 条 · 分项义务](条文补录301.lean#L1724) · [第 20 条 · 义务](行为规范002.lean#L717) · [第 21 条 · 义务](行为规范002.lean#L721) · [第 22 条 · 条件义务](条文补录401.lean#L1575) · [第 23 条 · 依指定依据办理](条文补录1201.lean#L975) · [第 24 条 · 并列两项任务](条文补录1101.lean#L1027) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1040) · [第 26 条 · 义务](行为规范002.lean#L725) · [第 27 条 · 按明文援引核对办理](条文补录9401.lean#L259) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L324) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1175) · [第 30 条 · 加强工作](条文补录1701.lean#L311) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L124) · [第 32 条 · 列明手段与对应事项核对](条文补录9001.lean#L116) · [第 33 条 · 并列三项任务](条文补录1101.lean#L1053) · [第 34 条 · 已有规定转致核对](条文补录3301.lean#L40) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L263) · [36](北京市实施《中华人民共和国森林法》办法.lean#L13) · [第 37 条 · 赔偿和致损归属核对](条文补录13701.lean#L479) · [第 38 条 · 施行日](条文补录14201.lean#L795) |
| [北京市实施《中华人民共和国残疾人保障法》办法](原文/北京市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935) | 65 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L299) · [第 2 条 · 直接禁止行为](条文补录1301.lean#L728) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1133) · [第 4 条 · 义务](行为规范002.lean#L732) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L199) · [第 6 条 · 村居委员会职责](条文补录701.lean#L469) · [第 7 条 · 义务](行为规范002.lean#L736) · [第 8 条 · 政策表述与事项](条文补录1901.lean#L1189) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1203) · [第 10 条 · 义务](行为规范002.lean#L740) · [11](北京市实施《中华人民共和国残疾人保障法》办法.lean#L11) · [第 12 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L87) · [第 13 条 · 义务](行为规范002.lean#L744) · [第 14 条 · 义务](行为规范002.lean#L748) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1066) · [第 16 条 · 并列行为核对](条文补录2301.lean#L572) · [第 17 条 · 对字限定与同案行为核对](条文补录8101.lean#L281) · [第 18 条 · 义务](行为规范002.lean#L752) · [第 19 条 · 义务](行为规范002.lean#L756) · [第 20 条 · 义务](行为规范002.lean#L760) · [第 21 条 · 并列三项任务](条文补录1101.lean#L1079) · [第 22 条 · 义务](行为规范002.lean#L764) · [第 23 条 · 会同办理](条文补录1201.lean#L988) · [第 24 条 · 义务](行为规范002.lean#L768) · [第 25 条 · 建立或设立事项](条文补录1601.lean#L870) · [26](北京市实施《中华人民共和国残疾人保障法》办法.lean#L30) · [第 27 条 · 义务](行为规范002.lean#L772) · [第 28 条 · 鼓励与支持事项](条文补录1501.lean#L1146) · [第 29 条 · 义务](行为规范002.lean#L776) · [第 30 条 · 义务](行为规范002.lean#L780) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1001) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1160) · [第 33 条 · 明列依据与办理记录核对](条文补录7401.lean#L236) · [第 34 条 · 各级职责](条文补录701.lean#L482) · [第 35 条 · 政策表述与资格](条文补录1901.lean#L1217) · [第 36 条 · 义务](行为规范002.lean#L784) · [第 37 条 · 正向行为及其限定核对](条文补录7601.lean#L636) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L652) · [第 39 条 · 鼓励与支持事项](条文补录1501.lean#L1174) · [第 40 条 · 义务](行为规范002.lean#L788) · [第 41 条 · 义务中的两项关联记录](条文补录11901.lean#L12) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1231) · [43](北京市实施《中华人民共和国残疾人保障法》办法.lean#L49) · [第 44 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L639) · [第 45 条 · 义务](行为规范002.lean#L792) · [第 46 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L886) · [第 47 条 · 阶段义务](条文补录501.lean#L392) · [第 48 条 · 义务](行为规范002.lean#L796) · [第 49 条 · 义务](行为规范002.lean#L800) · [第 50 条 · 办理程度核对](条文补录2501.lean#L429) · [第 51 条 · 两项措施逐项核对](条文补录14814.lean#L31) · [第 52 条 · 鼓励与支持事项](条文补录1501.lean#L1188) · [第 53 条 · 各级职责](条文补录701.lean#L495) · [第 54 条 · 义务](行为规范002.lean#L804) · [第 55 条 · 义务](行为规范002.lean#L808) · [第 56 条 · 义务](行为规范002.lean#L812) · [第 57 条 · 同案两步履行核对](条文补录6001.lean#L295) · [第 58 条 · 刑事责任分支](条文补录1001.lean#L390) · [第 59 条 · 刑事责任分支](条文补录1001.lean#L403) · [第 60 条 · 责令事项及前提核对](条文补录13701.lean#L497) · [第 61 条 · 任一情形](条文补录001.lean#L1685) · [第 62 条 · 完整前件与指定办理分支](条文补录14806.lean#L11) · [第 63 条 · 刑事责任分支](条文补录1001.lean#L416) · [第 64 条 · 明示前提的承办核对](条文补录10601.lean#L216) · [第 65 条 · 施行日](条文补录14201.lean#L809) |
| [北京市实施《中华人民共和国母婴保健法》办法](原文/北京市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61) | 39 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L317) · [第 2 条 · 前件合读与履行义务](条文补录15301.lean#L1181) · [第 3 条 · 鼓励事项](条文补录1501.lean#L1202) · [第 4 条 · 职责分工事项](条文补录801.lean#L641) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L668) · [第 6 条 · 登记备案要求](条文补录2401.lean#L375) · [第 7 条 · 义务](行为规范002.lean#L819) · [第 8 条 · 分句条件义务](条文补录601.lean#L1340) · [第 9 条 · 义务履行逐份记录核对](条文补录9101.lean#L516) · [第 10 条 · 清单义务适用](条文补录2001.lean#L209) · [第 11 条 · 条件义务](条文补录401.lean#L1588) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L337) · [第 13 条 · 义务](行为规范002.lean#L823) · [第 14 条 · 依指定依据办理](条文补录1201.lean#L1014) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1199) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1092) · [第 17 条 · 行动与明示依据核对](条文补录2501.lean#L442) · [第 18 条 · 义务](行为规范002.lean#L827) · [第 19 条 · 直接负责事项](条文补录801.lean#L656) · [第 20 条 · 义务](行为规范002.lean#L831) · [第 21 条 · 逐年办理](条文补录1201.lean#L1027) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1217) · [第 23 条 · 条件许可行为](条文补录901.lean#L1013) · [第 24 条 · 日数余量](条文补录001.lean#L1702) · [第 25 条 · 比例下限](条文补录101.lean#L1081) · [第 26 条 · 行政区域与归属范围](条文补录31601.lean#L26) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L1152) · [第 28 条 · 义务](行为规范002.lean#L835) · [第 30 条 · 直接负责事项](条文补录801.lean#L671) · [第 31 条 · 事项与原文指定办理方](条文补录18801.lean#L164) · [第 32 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L113) · [第 33 条 · 办理程度核对](条文补录14816.lean#L13) · [第 34 条 · 任一情形](条文补录001.lean#L1716) · [第 35 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L281) · [36](北京市实施《中华人民共和国母婴保健法》办法.lean#L13) · [第 37 条 · 刑事责任分支](条文补录1001.lean#L429) · [第 38 条 · 条件许可行为](条文补录901.lean#L1026) · [第 39 条 · 施行日](条文补录14201.lean#L823) |
| [北京市实施《中华人民共和国民办教育促进法》办法](原文/北京市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3) | 42 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L246) · [第 2 条 · 文内指定范围与直接适用](条文补录21301.lean#L25) · [第 3 条 · 层级履行核对](条文补录4701.lean#L283) · [第 4 条 · 并列原则核对](条文补录1401.lean#L403) · [第 5 条 · 并列义务](条文补录401.lean#L1601) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1245) · [第 7 条 · 建立或设立事项](条文补录1601.lean#L883) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1171) · [第 9 条 · 义务](行为规范002.lean#L842) · [第 10 条 · 行动合法性核对](条文补录2501.lean#L455) · [第 11 条 · 直接负责事项](条文补录801.lean#L686) · [第 12 条 · 义务](行为规范002.lean#L846) · [第 13 条 · 按引导语核对前两项的归属](条文补录16301.lean#L300) · [第 14 条 · 单项禁止记录核对](条文补录10101.lean#L172) · [第 15 条 · 并列行为核对](条文补录2301.lean#L586) · [第 16 条 · 规定要求核对](条文补录1401.lean#L416) · [第 17 条 · 规定要求核对](条文补录1401.lean#L429) · [第 18 条 · 建立与健全事项](条文补录1601.lean#L896) · [第 19 条 · 义务](行为规范002.lean#L850) · [20](北京市实施《中华人民共和国民办教育促进法》办法.lean#L11) · [第 21 条 · 义务](行为规范002.lean#L854) · [第 22 条 · 义务](行为规范002.lean#L858) · [第 23 条 · 条件许可行为](条文补录901.lean#L1039) · [第 24 条 · 权利行使逐份记录核对](条文补录9101.lean#L534) · [第 25 条 · 履行时间限定核对](条文补录6201.lean#L90) · [第 26 条 · 纳入或列入事项](条文补录1601.lean#L909) · [第 27 条 · 纳入或列入事项](条文补录1601.lean#L922) · [28](北京市实施《中华人民共和国民办教育促进法》办法.lean#L30) · [第 29 条 · 依明示要求办理](条文补录1801.lean#L350) · [第 30 条 · 两项义务分句核对](条文补录4901.lean#L63) · [第 31 条 · 登记备案要求](条文补录2401.lean#L388) · [第 32 条 · 并列义务](条文补录401.lean#L1614) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L1040) · [第 34 条 · 义务](行为规范002.lean#L862) · [第 35 条 · 按明文援引核对办理](条文补录9401.lean#L278) · [第 36 条 · 分句条件义务](条文补录601.lean#L1353) · [第 37 条 · 明示承办与办理环节](条文补录6501.lean#L506) · [第 38 条 · 限期指令核对](条文补录2601.lean#L124) · [第 39 条 · 按条内指引核对完整前件与可选分支](条文补录18501.lean#L96) · [第 40 条 · 明列经办方与办理记录](条文补录12401.lean#L102) · [第 41 条 · 两类引用要求核对](条文补录5201.lean#L417) · [第 42 条 · 施行日](条文补录14201.lean#L837) |
| [北京市实施《中华人民共和国气象法》办法](原文/北京市实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0) | 44 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L335) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L138) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1052) · [第 4 条 · 义务](行为规范002.lean#L869) · [5](北京市实施《中华人民共和国气象法》办法.lean#L11) · [第 6 条 · 标准规范核对](条文补录1401.lean#L442) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L102) · [第 8 条 · 衔接关系核对](条文补录2701.lean#L324) · [第 9 条 · 义务](行为规范002.lean#L873) · [第 10 条 · 分句条件义务](条文补录601.lean#L1366) · [第 11 条 · 依规办理核对](条文补录3801.lean#L152) · [第 12 条 · 前件合读与履行义务](条文补录15301.lean#L1235) · [第 14 条 · 直接禁止行为](条文补录1301.lean#L741) · [第 15 条 · 同案两步履行核对](条文补录6001.lean#L310) · [第 16 条 · 义务](行为规范002.lean#L877) · [第 17 条 · 根据实际情况办理](条文补录1801.lean#L363) · [第 18 条 · 及时办理](条文补录1201.lean#L1053) · [第 19 条 · 条件下的两项义务](条文补录601.lean#L1379) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L754) · [第 21 条 · 义务](行为规范002.lean#L881) · [第 22 条 · 义务](行为规范002.lean#L885) · [第 23 条 · 义务](行为规范002.lean#L889) · [第 24 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L30) · [第 25 条 · 许可条件与完整事项](条文补录2101.lean#L662) · [第 26 条 · 立即办理](条文补录1201.lean#L1066) · [第 27 条 · 义务](行为规范002.lean#L893) · [第 28 条 · 前件合读与履行义务](条文补录15301.lean#L1253) · [第 29 条 · 规定要求核对](条文补录1401.lean#L455) · [第 30 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L152) · [第 31 条 · 义务](行为规范002.lean#L897) · [第 32 条 · 义务](行为规范002.lean#L901) · [第 33 条 · 鼓励事项](条文补录1501.lean#L1216) · [第 34 条 · 行动合法性核对](条文补录2501.lean#L468) · [第 35 条 · 义务](行为规范002.lean#L905) · [第 36 条 · 罚款上限](条文补录101.lean#L1096) · [第 37 条 · 罚款上限](条文补录101.lean#L1107) · [第 38 条 · 罚款上限](条文补录101.lean#L1118) · [第 39 条 · 罚款上限](条文补录101.lean#L1129) · [第 40 条 · 限期指令核对](条文补录2601.lean#L138) · [第 41 条 · 条件义务](条文补录401.lean#L1627) · [第 42 条 · 履职行为行政处分核对](条文补录3401.lean#L26) · [第 43 条 · 地方文件明列术语与完整释义](条文补录24001.lean#L12) · [第 44 条 · 施行日](条文补录14201.lean#L851) |
| [北京市实施《中华人民共和国水法》办法](原文/北京市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae) | 48 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L353) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L166) · [第 3 条 · 适应关系核对](条文补录2701.lean#L337) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L658) · [第 5 条 · 义务](行为规范002.lean#L912) · [第 6 条 · 直接负责事项](条文补录801.lean#L701) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L278) · [第 8 条 · 鼓励与支持事项](条文补录1501.lean#L1230) · [第 9 条 · 义务](行为规范002.lean#L916) · [第 10 条 · 制定编制主体](条文补录2201.lean#L558) · [第 11 条 · 规划方案核对](条文补录1401.lean#L468) · [第 12 条 · 分句条件义务](条文补录601.lean#L1392) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L590) · [第 14 条 · 工作措施与目标分列核对](条文补录10401.lean#L1190) · [第 15 条 · 并列原则核对](条文补录1401.lean#L481) · [第 16 条 · 义务](行为规范002.lean#L920) · [第 17 条 · 阶段义务](条文补录501.lean#L405) · [第 18 条 · 列举禁令的行为命中](条文补录12801.lean#L97) · [第 19 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L488) · [第 20 条 · 条件下的两项义务](条文补录601.lean#L1405) · [第 21 条 · 依指定依据办理](条文补录1201.lean#L1079) · [第 22 条 · 政策表述与事项](条文补录1901.lean#L1259) · [第 23 条 · 制定编制主体](条文补录2201.lean#L571) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1244) · [第 25 条 · 分句条件义务](条文补录601.lean#L1418) · [第 26 条 · 两类引用要求核对](条文补录5201.lean#L432) · [第 27 条 · 工作措施与目标分列核对](条文补录10401.lean#L1209) · [第 28 条 · 义务](行为规范002.lean#L924) · [第 29 条 · 按明文援引核对办理](条文补录9401.lean#L297) · [第 30 条 · 义务](行为规范002.lean#L928) · [第 31 条 · 直接禁止行为](条文补录1301.lean#L767) · [第 32 条 · 义务](行为规范002.lean#L932) · [第 33 条 · 依指定依据办理](条文补录1201.lean#L1092) · [第 34 条 · 义务](行为规范002.lean#L936) · [第 35 条 · 明示承办与办理环节](条文补录6501.lean#L522) · [第 36 条 · 直接负责事项](条文补录801.lean#L716) · [第 37 条 · 报批后单项程序核对](条文补录4501.lean#L77) · [第 38 条 · 义务](行为规范002.lean#L940) · [第 39 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L677) · [第 40 条 · 法律行政法规转致](条文补录1001.lean#L442) · [第 41 条 · 主语或事项与履行记录](条文补录10701.lean#L608) · [第 42 条 · 明列经办方与办理记录](条文补录12401.lean#L117) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L235) · [44](北京市实施《中华人民共和国水法》办法.lean#L13) · [45](北京市实施《中华人民共和国水法》办法.lean#L30) · [46](北京市实施《中华人民共和国水法》办法.lean#L47) · [47](北京市实施《中华人民共和国水法》办法.lean#L64) · [第 48 条 · 施行日](条文补录14201.lean#L865) |
| [北京市实施《中华人民共和国消费者权益保护法》办法](原文/北京市实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e) | 26 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L371) · [第 2 条 · 制度建设动作核对](条文补录7201.lean#L566) · [第 3 条 · 并列两项任务](条文补录1101.lean#L1105) · [第 4 条 · 普遍禁止](条文补录701.lean#L508) · [第 5 条 · 分句条件义务](条文补录601.lean#L1431) · [第 6 条 · 数量下限](条文补录101.lean#L1140) · [7](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L11) · [第 8 条 · 义务和选项分句分别核对](条文补录10301.lean#L236) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L300) · [10](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L36) · [第 11 条 · 分句条件义务](条文补录601.lean#L1444) · [12](北京市实施《中华人民共和国消费者权益保护法》办法.lean#L60) · [第 13 条 · 主体许可行为](条文补录901.lean#L1052) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L317) · [第 15 条 · 并列原则分项复核](条文补录5901.lean#L191) · [第 16 条 · 日数余量](条文补录001.lean#L1732) · [第 17 条 · 责令事项核对](条文补录2601.lean#L152) · [第 18 条 · 处罚条件及认定核对](条文补录13701.lean#L515) · [第 19 条 · 责令事项核对](条文补录2601.lean#L166) · [第 20 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L232) · [第 21 条 · 条件义务](条文补录401.lean#L1640) · [第 22 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L299) · [第 23 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L66) · [第 24 条 · 条件许可行为](条文补录901.lean#L1065) · [第 25 条 · 办理管理主体](条文补录2201.lean#L584) · [第 26 条 · 施行日](条文补录14201.lean#L879) |
| [北京市实施《中华人民共和国渔业法》办法](原文/北京市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c) | 29 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L63) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L249) · [第 3 条 · 并列两项任务](条文补录1101.lean#L1118) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1271) · [第 5 条 · 分工和事项分别核对](条文补录6801.lean#L160) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L780) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1273) · [第 8 条 · 义务接收对象核对](条文补录2901.lean#L124) · [第 9 条 · 前件合读与履行义务](条文补录15301.lean#L1289) · [第 10 条 · 直接禁止行为](条文补录1301.lean#L793) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L523) · [第 12 条 · 并列义务](条文补录401.lean#L1653) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L806) · [14](北京市实施《中华人民共和国渔业法》办法.lean#L11) · [第 15 条 · 义务](行为规范002.lean#L947) · [第 16 条 · 条件履责分支核对](条文补录3701.lean#L502) · [第 17 条 · 并列禁止记录核对](条文补录10101.lean#L192) · [第 18 条 · 义务](行为规范002.lean#L951) · [第 19 条 · 并列三项任务](条文补录1101.lean#L1131) · [第 20 条 · 单项禁止记录核对](条文补录10101.lean#L212) · [第 21 条 · 清单禁止适用](条文补录2001.lean#L223) · [第 22 条 · 所引规范类别与依据范围](条文补录31701.lean#L54) · [第 23 条 · 阶段义务](条文补录501.lean#L418) · [第 24 条 · 逐项可选行为核对](条文补录7901.lean#L114) · [第 25 条 · 条件义务](条文补录401.lean#L1666) · [第 26 条 · 罚款区间](条文补录001.lean#L1747) · [第 27 条 · 刑事责任分支](条文补录1001.lean#L455) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L468) · [第 29 条 · 施行日](条文补录14201.lean#L893) |
| [北京市实施《中华人民共和国矿山安全法》办法](原文/北京市实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L536) · [第 2 条 · 同一记录办理事项核对](条文补录6701.lean#L539) · [第 3 条 · 授权范围和办理记录](条文补录10901.lean#L216) · [第 4 条 · 指定主体实际经办的核对](条文补录13901.lean#L486) · [第 5 条 · 同一事项的多项并列要求](条文补录31901.lean#L8) · [第 6 条 · 分项义务](条文补录301.lean#L1743) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L555) · [第 8 条 · 明示承办与办理环节](条文补录6501.lean#L538) · [第 9 条 · 数量下限](条文补录101.lean#L1156) · [第 10 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L505) · [第 11 条 · 责令事项核对](条文补录2601.lean#L180) · [第 12 条 · 遵照依据核对](条文补录2701.lean#L350) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1307) · [第 14 条 · 义务](行为规范002.lean#L958) · [第 15 条 · 义务](行为规范002.lean#L962) · [第 16 条 · 建立或设立事项](条文补录1601.lean#L935) · [第 17 条 · 完整前件与适用依据分支](条文补录13201.lean#L300) · [第 18 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L317) · [19](北京市实施《中华人民共和国矿山安全法》办法.lean#L11) · [第 20 条 · 奖励适用对象核对](条文补录4801.lean#L117) · [第 21 条 · 追责前提及认定核对](条文补录13701.lean#L533) · [第 22 条 · 施行日](条文补录14201.lean#L907) |
| [北京市实施《中华人民共和国突发事件应对法》办法](原文/北京市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d) | 68 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L119) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L317) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L12) · [第 4 条 · 并列义务](条文补录401.lean#L1679) · [第 5 条 · 直接负责事项](条文补录801.lean#L731) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L521) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1105) · [第 8 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L134) · [第 9 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L44) · [第 10 条 · 制度建设动作核对](条文补录7201.lean#L581) · [第 11 条 · 明示主体的整句履行义务](条文补录14901.lean#L147) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L376) · [第 13 条 · 登记备案要求](条文补录2401.lean#L401) · [第 14 条 · 根据实际情况办理](条文补录1801.lean#L389) · [第 15 条 · 义务](行为规范002.lean#L969) · [第 16 条 · 分句条件义务](条文补录601.lean#L1457) · [第 17 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L905) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1118) · [第 19 条 · 前件合读与履行义务](条文补录15301.lean#L1325) · [第 20 条 · 首项核对办理要求](条文补录17501.lean#L96) · [第 21 条 · 首项明确行为的履行义务](条文补录18401.lean#L198) · [第 22 条 · 制度建设动作核对](条文补录7201.lean#L596) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L948) · [第 24 条 · 层级履行核对](条文补录4701.lean#L298) · [第 25 条 · 义务](行为规范002.lean#L973) · [第 26 条 · 无偿办理](条文补录1201.lean#L1131) · [第 27 条 · 义务](行为规范002.lean#L977) · [第 28 条 · 明示依据与义务适用事项](条文补录25501.lean#L41) · [第 29 条 · 免费办理](条文补录1201.lean#L1144) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1144) · [第 31 条 · 依指定依据办理](条文补录1201.lean#L1157) · [第 32 条 · 并列两项任务](条文补录1101.lean#L1157) · [第 33 条 · 周期办理](条文补录1201.lean#L1170) · [第 34 条 · 前件合读与履行义务](条文补录15301.lean#L1343) · [第 35 条 · 义务](行为规范002.lean#L981) · [第 36 条 · 立即办理](条文补录1201.lean#L1183) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L522) · [第 38 条 · 按引导语核对前两项的归属](条文补录16301.lean#L334) · [第 39 条 · 制度建设动作核对](条文补录7201.lean#L611) · [第 40 条 · 履行时间限定核对](条文补录6201.lean#L106) · [第 41 条 · 条件与规范方向核对](条文补录7001.lean#L191) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L1228) · [第 43 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L30) · [第 44 条 · 同一事项的主体范围与选择办理](条文补录23501.lean#L28) · [第 45 条 · 立即办理](条文补录1201.lean#L1196) · [第 46 条 · 及时办理](条文补录1201.lean#L1209) · [第 47 条 · 同一记录办理事项核对](条文补录6701.lean#L571) · [第 48 条 · 同案两步履行核对](条文补录6001.lean#L325) · [第 49 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L25) · [第 50 条 · 前件合读与履行义务](条文补录15301.lean#L1361) · [第 51 条 · 明示途径核对](条文补录2701.lean#L363) · [第 52 条 · 普遍禁止](条文补录701.lean#L534) · [第 53 条 · 明示主体的整句履行义务](条文补录14901.lean#L164) · [第 54 条 · 及时办理](条文补录1201.lean#L1222) · [第 55 条 · 及时办理](条文补录1201.lean#L1235) · [第 56 条 · 条件义务](条文补录401.lean#L1692) · [第 57 条 · 组织活动](条文补录1701.lean#L324) · [第 58 条 · 分句条件义务](条文补录601.lean#L1470) · [第 59 条 · 制定文件](条文补录1601.lean#L961) · [60](北京市实施《中华人民共和国突发事件应对法》办法.lean#L11) · [第 61 条 · 遵照依据核对](条文补录2701.lean#L376) · [第 62 条 · 通知告知要求](条文补录2401.lean#L414) · [第 63 条 · 组织开展职责核对](条文补录2801.lean#L702) · [第 64 条 · 制度建设动作核对](条文补录7201.lean#L626) · [第 65 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L335) · [第 66 条 · 任一情形](条文补录001.lean#L1766) · [第 67 条 · 罚款区间](条文补录001.lean#L1785) · [第 68 条 · 施行日](条文补录14201.lean#L924) |
| [北京市实施《中华人民共和国红十字会法》办法](原文/北京市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7) | 16 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L389) · [第 2 条 · 主语或事项与履行记录](条文补录10701.lean#L626) · [第 3 条 · 机构定位的正向归入](条文补录21201.lean#L100) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1247) · [第 5 条 · 同一记录办理事项核对](条文补录6701.lean#L587) · [第 6 条 · 办理事项与权限核对](条文补录9801.lean#L156) · [第 7 条 · 按引导语核对前两项义务](条文补录16301.lean#L351) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L503) · [第 9 条 · 单类引用要求核对](条文补录5201.lean#L447) · [第 10 条 · 单类引用要求核对](条文补录5201.lean#L462) · [第 11 条 · 按引导语核对前两项的归属](条文补录16301.lean#L368) · [第 12 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L696) · [第 13 条 · 可选办理方式](条文补录3101.lean#L544) · [14](北京市实施《中华人民共和国红十字会法》办法.lean#L11) · [第 15 条 · 同一事项的多项并列要求](条文补录31901.lean#L23) · [第 16 条 · 施行日](条文补录14201.lean#L938) |
| [北京市实施《中华人民共和国职业教育法》办法](原文/北京市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc) | 32 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L407) · [第 2 条 · 另有规定例外核对](条文补录8001.lean#L71) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L684) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1266) · [第 5 条 · 加强工作](条文补录1701.lean#L337) · [第 6 条 · 直接负责事项](条文补录801.lean#L746) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1170) · [第 8 条 · 分项义务](条文补录301.lean#L1767) · [第 9 条 · 分项义务](条文补录301.lean#L1787) · [10](北京市实施《中华人民共和国职业教育法》办法.lean#L11) · [第 11 条 · 各级职责](条文补录701.lean#L547) · [第 12 条 · 义务](行为规范002.lean#L988) · [第 13 条 · 正向行为及其限定核对](条文补录7601.lean#L700) · [第 14 条 · 主体许可行为](条文补录901.lean#L1078) · [第 15 条 · 并列两项任务](条文补录1101.lean#L1183) · [第 16 条 · 各级职责](条文补录701.lean#L560) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L716) · [第 18 条 · 并列行为核对](条文补录2301.lean#L600) · [第 19 条 · 并列四项任务](条文补录1101.lean#L1196) · [第 20 条 · 普遍禁止](条文补录701.lean#L573) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L603) · [第 22 条 · 同一记录办理事项核对](条文补录6701.lean#L619) · [第 23 条 · 制定编制主体](条文补录2201.lean#L597) · [第 24 条 · 主体许可行为](条文补录901.lean#L1091) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L732) · [第 26 条 · 机关承办候选逐项核对](条文补录6601.lean#L106) · [第 27 条 · 机关承办候选逐项核对](条文补录6601.lean#L122) · [第 28 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L353) · [第 29 条 · 刑事责任分支](条文补录1001.lean#L481) · [第 30 条 · 完整前件与指定办理分支](条文补录13201.lean#L334) · [第 31 条 · 办理管理主体](条文补录2201.lean#L610) · [第 32 条 · 施行日](条文补录14201.lean#L955) |
| [北京市实施《中华人民共和国节约能源法》办法](原文/北京市实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e) | 70 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L425) · [第 2 条 · 地域和事项](条文补录301.lean#L1808) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L715) · [第 4 条 · 义务](行为规范002.lean#L995) · [第 5 条 · 义务](行为规范002.lean#L999) · [第 6 条 · 分工和明示地域核对](条文补录6801.lean#L175) · [第 7 条 · 鼓励与支持事项](条文补录1501.lean#L1258) · [第 8 条 · 义务](行为规范002.lean#L1003) · [第 9 条 · 制度建设动作核对](条文补录7201.lean#L641) · [第 10 条 · 结合情形核对](条文补录2701.lean#L389) · [第 11 条 · 明确事项核对](条文补录3001.lean#L207) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L340) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L402) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L520) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L819) · [第 16 条 · 单类引用要求核对](条文补录5201.lean#L477) · [第 17 条 · 制度建立和完善分项核对](条文补录7201.lean#L656) · [第 18 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L136) · [第 19 条 · 主体许可行为](条文补录901.lean#L1104) · [第 20 条 · 阶段义务](条文补录501.lean#L431) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1287) · [第 22 条 · 义务](行为规范002.lean#L1007) · [第 23 条 · 义务](行为规范002.lean#L1011) · [第 24 条 · 清单义务适用](条文补录2001.lean#L237) · [第 25 条 · 义务](行为规范002.lean#L1015) · [第 26 条 · 义务](行为规范002.lean#L1019) · [第 27 条 · 禁止](行为规范002.lean#L1023) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1301) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1315) · [第 30 条 · 义务](行为规范002.lean#L1027) · [第 31 条 · 单独分句中的履行义务](条文补录16401.lean#L155) · [第 32 条 · 条件下的两项义务](条文补录601.lean#L1483) · [第 33 条 · 报批后单项程序核对](条文补录4501.lean#L90) · [第 34 条 · 当时履责分支核对](条文补录3701.lean#L516) · [第 35 条 · 单类引用要求核对](条文补录5201.lean#L492) · [第 36 条 · 并列行为核对](条文补录2301.lean#L614) · [第 37 条 · 条件禁止](条文补录401.lean#L1705) · [第 38 条 · 行动优先性核对](条文补录2501.lean#L481) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L924) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L1285) · [第 41 条 · 鼓励与支持事项](条文补录1501.lean#L1272) · [第 42 条 · 清单义务适用](条文补录2001.lean#L251) · [第 43 条 · 条件义务](条文补录401.lean#L1718) · [第 44 条 · 鼓励与支持事项](条文补录1501.lean#L1286) · [第 45 条 · 义务限定核对·依据或标准](条文补录10001.lean#L243) · [第 46 条 · 单类引用要求核对](条文补录5201.lean#L507) · [第 47 条 · 单类引用要求核对](条文补录5201.lean#L522) · [第 48 条 · 组织活动](条文补录1701.lean#L350) · [第 49 条 · 列举前两项归类核对](条文补录6101.lean#L113) · [第 50 条 · 义务](行为规范002.lean#L1031) · [第 51 条 · 许可条件与方式](条文补录2101.lean#L675) · [第 52 条 · 义务](行为规范002.lean#L1035) · [第 53 条 · 会同机构与办理环节](条文补录7501.lean#L101) · [第 54 条 · 政策表述与事项](条文补录1901.lean#L1329) · [第 55 条 · 明示工作方针与并列要求](条文补录25101.lean#L29) · [第 56 条 · 义务](行为规范002.lean#L1039) · [第 57 条 · 层级履行核对](条文补录4701.lean#L313) · [第 58 条 · 鼓励事项](条文补录1501.lean#L1300) · [第 59 条 · 工作措施与目标分列核对](条文补录10401.lean#L1304) · [第 60 条 · 履行方式限定核对](条文补录6201.lean#L122) · [第 61 条 · 政策表述与事项](条文补录1901.lean#L1343) · [第 62 条 · 鼓励与支持事项](条文补录1501.lean#L1314) · [第 63 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L132) · [第 64 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L371) · [第 65 条 · 明示承办与办理环节](条文补录6501.lean#L554) · [66](北京市实施《中华人民共和国节约能源法》办法.lean#L13) · [67](北京市实施《中华人民共和国节约能源法》办法.lean#L30) · [第 68 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L389) · [69](北京市实施《中华人民共和国节约能源法》办法.lean#L47) · [第 70 条 · 施行日](条文补录14201.lean#L969) |
| [北京市实施《中华人民共和国道路交通安全法》办法](原文/北京市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d) | 111 | [第 1 条 · 制定目的与本地前提核对](条文补录12201.lean#L443) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L180) · [第 3 条 · 并列原则核对](条文补录1401.lean#L494) · [第 4 条 · 适应关系核对](条文补录2701.lean#L415) · [第 5 条 · 分句明示机构与承办事项](条文补录16201.lean#L154) · [第 6 条 · 直接负责事项](条文补录801.lean#L761) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1379) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L974) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1357) · [第 10 条 · 条件义务](条文补录401.lean#L1731) · [11](北京市实施《中华人民共和国道路交通安全法》办法.lean#L30) · [第 12 条 · 条件履责分支核对](条文补录3701.lean#L530) · [第 13 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L62) · [第 14 条 · 指定事件之前的办理记录](条文补录13601.lean#L106) · [第 15 条 · 分项义务](条文补录301.lean#L1824) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L428) · [第 17 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L85) · [第 18 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L45) · [第 19 条 · 首项明确行为的履行义务](条文补录18401.lean#L215) · [第 20 条 · 条件义务](条文补录401.lean#L1744) · [第 22 条 · 前件合读与履行义务](条文补录15301.lean#L1397) · [第 23 条 · 条件义务](条文补录401.lean#L1757) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L644) · [第 25 条 · 阶段义务](条文补录501.lean#L444) · [第 26 条 · 标准规范核对](条文补录1401.lean#L507) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L402) · [第 28 条 · 规定要求核对](条文补录1401.lean#L520) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L832) · [第 30 条 · 阶段义务](条文补录501.lean#L457) · [第 31 条 · 数量下限](条文补录101.lean#L1173) · [第 32 条 · 数量下限](条文补录101.lean#L1189) · [第 33 条 · 按项核对办理要求](条文补录9301.lean#L624) · [第 34 条 · 按引导语核对前两项的归属](条文补录16301.lean#L385) · [第 35 条 · 分项义务](条文补录301.lean#L1848) · [第 36 条 · 立即办理](条文补录1201.lean#L1248) · [第 37 条 · 可选行为记录](条文补录9901.lean#L411) · [第 38 条 · 前件合读与选择办理](条文补录15301.lean#L1415) · [第 39 条 · 前件合读与禁止行为](条文补录15301.lean#L1433) · [第 40 条 · 相邻行为分别核对义务与禁止](条文补录17701.lean#L138) · [第 41 条 · 阶段义务](条文补录501.lean#L470) · [第 42 条 · 对应履行行为与禁止行为](条文补录9501.lean#L75) · [第 43 条 · 当时履责分支核对](条文补录3701.lean#L544) · [第 44 条 · 条件义务](条文补录401.lean#L1770) · [第 45 条 · 单独分句中的履行义务](条文补录16401.lean#L173) · [第 46 条 · 所引规范类别与依据范围](条文补录31701.lean#L69) · [第 47 条 · 前件合读与履行义务](条文补录15301.lean#L1451) · [第 48 条 · 分项义务](条文补录301.lean#L1867) · [第 49 条 · 分项义务](条文补录301.lean#L1888) · [第 50 条 · 分项义务](条文补录301.lean#L1906) · [第 51 条 · 分项义务](条文补录301.lean#L1923) · [第 52 条 · 分项义务](条文补录301.lean#L1941) · [第 53 条 · 分句条件义务](条文补录601.lean#L1496) · [第 54 条 · 分项义务](条文补录301.lean#L1961) · [第 55 条 · 按引导语核对前两项的归属](条文补录16301.lean#L402) · [第 56 条 · 分项义务](条文补录301.lean#L1980) · [第 57 条 · 分项义务](条文补录301.lean#L1997) · [第 58 条 · 条件下的两项义务](条文补录601.lean#L1509) · [第 59 条 · 阶段义务](条文补录501.lean#L483) · [第 60 条 · 按项核对办理要求](条文补录9301.lean#L641) · [第 61 条 · 阶段义务](条文补录501.lean#L496) · [第 62 条 · 义务](行为规范002.lean#L1046) · [第 63 条 · 依指定依据办理](条文补录1201.lean#L1261) · [第 64 条 · 前件合读与履行义务](条文补录15301.lean#L1469) · [第 65 条 · 地方治理明确措施的记录](条文补录21101.lean#L297) · [第 66 条 · 主语或事项与履行记录](条文补录14807.lean#L30) · [第 67 条 · 首项明确行为的选择办理](条文补录18401.lean#L232) · [第 68 条 · 分句条件义务](条文补录601.lean#L1522) · [第 69 条 · 制度运行与推行核对](条文补录7201.lean#L671) · [第 70 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L407) · [第 71 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L425) · [第 72 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L443) · [第 73 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L539) · [第 74 条 · 条件义务](条文补录401.lean#L1783) · [第 75 条 · 义务](行为规范002.lean#L1050) · [第 76 条 · 分项义务](条文补录301.lean#L2023) · [第 77 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L79) · [第 78 条 · 事项与原文指定办理方](条文补录18801.lean#L181) · [第 79 条 · 义务](行为规范002.lean#L1054) · [第 80 条 · 处理依据转引核对](条文补录13701.lean#L551) · [第 81 条 · 及时办理](条文补录1201.lean#L1274) · [第 82 条 · 任一情形](条文补录001.lean#L1803) · [第 83 条 · 任一情形](条文补录001.lean#L1826) · [第 84 条 · 任一情形](条文补录001.lean#L1845) · [第 85 条 · 未满周岁](条文补录101.lean#L1204) · [第 86 条 · 任一情形](条文补录001.lean#L1862) · [第 87 条 · 任一情形](条文补录001.lean#L1887) · [第 88 条 · 任一情形](条文补录001.lean#L1906) · [第 89 条 · 列举情形之一](条文补录301.lean#L2043) · [第 90 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L249) · [第 91 条 · 任一情形](条文补录001.lean#L1925) · [第 92 条 · 任一情形](条文补录001.lean#L1943) · [第 93 条 · 列举情形之一](条文补录302.lean#L14) · [第 94 条 · 任一情形](条文补录001.lean#L1963) · [第 95 条 · 任一情形](条文补录001.lean#L1980) · [第 96 条 · 任一情形](条文补录001.lean#L1999) · [第 97 条 · 任一情形](条文补录001.lean#L2017) · [第 98 条 · 按引导语核对前两项的归属](条文补录16301.lean#L419) · [第 99 条 · 任一情形](条文补录001.lean#L2040) · [第 100 条 · 任一情形](条文补录001.lean#L2058) · [第 101 条 · 任一情形](条文补录001.lean#L2077) · [第 102 条 · 任一情形](条文补录001.lean#L2095) · [第 103 条 · 任一情形](条文补录001.lean#L2113) · [第 104 条 · 任一情形](条文补录001.lean#L2129) · [第 105 条 · 倍数罚款](条文补录101.lean#L1215) · [第 106 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L461) · [第 107 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L479) · [108](北京市实施《中华人民共和国道路交通安全法》办法.lean#L13) · [第 109 条 · 相邻行为分别核对义务与义务](条文补录17701.lean#L156) · [第 110 条 · 明列依据与办理记录核对](条文补录7401.lean#L251) · [第 111 条 · 施行日](条文补录14201.lean#L983) |
| [北京市实施《中华人民共和国防洪法》办法](原文/北京市实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e) | 48 | [第 2 条 · 原则的逐项及关联记录](条文补录11101.lean#L80) · [第 3 条 · 加强工作力度核对](条文补录2801.lean#L715) · [第 4 条 · 加强工作](条文补录1701.lean#L363) · [第 5 条 · 职责分工事项](条文补录801.lean#L776) · [第 6 条 · 单位及个人监督权核对](条文补录4001.lean#L56) · [第 7 条 · 义务](行为规范002.lean#L1061) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L635) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L116) · [第 11 条 · 明列事项的承办核对](条文补录10601.lean#L233) · [第 12 条 · 主语或事项与履行记录](条文补录10701.lean#L662) · [第 13 条 · 义务](行为规范002.lean#L1065) · [第 14 条 · 正向行为及其限定核对](条文补录7601.lean#L748) · [第 15 条 · 明示承办与办理环节](条文补录6501.lean#L570) · [第 17 条 · 明示办理依据核对](条文补录6301.lean#L154) · [第 18 条 · 单项禁止记录核对](条文补录10101.lean#L232) · [第 20 条 · 明列依据与办理记录核对](条文补录7401.lean#L266) · [第 21 条 · 另有规定例外核对](条文补录8001.lean#L86) · [第 22 条 · 主语或事项与履行记录](条文补录10701.lean#L680) · [第 23 条 · 明示途径核对](条文补录2701.lean#L441) · [第 24 条 · 义务](行为规范002.lean#L1069) · [第 25 条 · 直接禁止行为](条文补录1301.lean#L845) · [第 26 条 · 及时办理](条文补录1201.lean#L1287) · [第 27 条 · 层级履行核对](条文补录4701.lean#L328) · [第 28 条 · 普遍禁止](条文补录701.lean#L586) · [第 30 条 · 指定主体实际经办的核对](条文补录13901.lean#L537) · [第 31 条 · 建立或设立事项](条文补录1601.lean#L987) · [第 33 条 · 事项发生阶段核对](条文补录7001.lean#L206) · [第 35 条 · 加强工作](条文补录1701.lean#L376) · [第 36 条 · 组织实施主体](条文补录2201.lean#L623) · [第 38 条 · 义务](行为规范002.lean#L1073) · [第 39 条 · 正向行为及其限定核对](条文补录7601.lean#L764) · [第 40 条 · 义务](行为规范002.lean#L1077) · [第 42 条 · 义务](行为规范002.lean#L1081) · [第 43 条 · 各级职责](条文补录701.lean#L599) · [第 44 条 · 处理依据转引核对](条文补录13701.lean#L569) · [45](北京市实施《中华人民共和国防洪法》办法.lean#L13) · [第 46 条 · 罚款上限](条文补录101.lean#L1229) · [第 47 条 · 追责前提及认定核对](条文补录13701.lean#L587) |
| [北京市实施《中华人民共和国防震减灾法》规定](原文/北京市实施《中华人民共和国防震减灾法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93) | 30 | [第 2 条 · 规定要求核对](条文补录1401.lean#L533) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L612) · [第 4 条 · 义务](行为规范002.lean#L1088) · [第 5 条 · 加强工作](条文补录1701.lean#L389) · [第 7 条 · 并列义务](条文补录401.lean#L1796) · [第 8 条 · 义务](行为规范002.lean#L1092) · [第 9 条 · 办理管理主体](条文补录2201.lean#L636) · [第 10 条 · 遵照依据核对](条文补录2701.lean#L454) · [第 12 条 · 列举情形择一核对](条文补录4201.lean#L249) · [第 13 条 · 同一记录办理事项核对](条文补录6701.lean#L651) · [第 14 条 · 普遍禁止](条文补录701.lean#L625) · [第 16 条 · 并列义务](条文补录401.lean#L1809) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1371) · [第 18 条 · 义务](行为规范002.lean#L1096) · [第 19 条 · 健全或完善事项](条文补录1601.lean#L1000) · [第 20 条 · 义务](行为规范002.lean#L1100) · [第 22 条 · 义务](行为规范002.lean#L1104) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1385) · [第 24 条 · 并列三项任务](条文补录1101.lean#L1209) · [第 25 条 · 免费办理](条文补录1201.lean#L1300) · [第 26 条 · 建立或设立事项](条文补录1601.lean#L1013) · [28](北京市实施《中华人民共和国防震减灾法》规定.lean#L13) |
| [北京市实施《中华人民共和国集会游行示威法》办法](原文/北京市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057) | 20 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L47) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L194) · [第 3 条 · 行动合法性核对](条文补录2501.lean#L494) · [4](北京市实施《中华人民共和国集会游行示威法》办法.lean#L11) · [第 5 条 · 主语或事项与履行记录](条文补录14807.lean#L48) · [第 6 条 · 义务事项明示除外核对](条文补录8601.lean#L29) · [第 7 条 · 前件和对应事项之事前办理](条文补录19501.lean#L242) · [第 8 条 · 明示主体的整句履行义务](条文补录14901.lean#L181) · [9](北京市实施《中华人民共和国集会游行示威法》办法.lean#L25) · [第 10 条 · 前件合读与履行义务](条文补录15301.lean#L1487) · [第 11 条 · 单项禁止记录核对](条文补录10101.lean#L252) · [第 12 条 · 整句前提与禁止行为](条文补录27101.lean#L11) · [第 13 条 · 指定办理主体与事项](条文补录19601.lean#L29) · [第 14 条 · 批准或同意等前提](条文补录501.lean#L509) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1505) · [第 16 条 · 并列义务](条文补录401.lean#L1822) · [第 17 条 · 连续编号分项核对·择一事由的触发](条文补录15401.lean#L556) · [第 18 条 · 追责前提及认定核对](条文补录13701.lean#L605) · [第 19 条 · 办理管理主体](条文补录2201.lean#L649) · [第 20 条 · 施行日](条文补录14201.lean#L997) |
| [北京市实验动物管理条例](原文/北京市实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de) | 41 | [第 3 条 · 地域和事项](条文补录302.lean#L44) · [第 5 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L196) · [第 6 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L130) · [第 10 条 · 分句明示条件·完整前件与禁止分支](条文补录16101.lean#L266) · [第 18 条 · 前件合读与履行义务](条文补录15301.lean#L1523) · [第 27 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L51) · [第 28 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L72) · [35](北京市实验动物管理条例.lean#L13) · [第 36 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L26) · [第 37 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L42) · [38](北京市实验动物管理条例.lean#L30) · [第 39 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L12) · [第 40 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L10) · [第 41 条 · 施行日](条文补录18101.lean#L62) |
| [北京市审计条例](原文/北京市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94) | 37 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L264) · [第 2 条 · 制度运行与推行核对](条文补录7201.lean#L686) · [第 3 条 · 所引规范类别与依据范围](条文补录31701.lean#L84) · [第 4 条 · 义务](行为规范002.lean#L1111) · [第 5 条 · 义务](行为规范002.lean#L1115) · [第 6 条 · 义务履行逐份记录核对](条文补录9101.lean#L552) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1323) · [第 8 条 · 许可条件与完整事项](条文补录2101.lean#L688) · [9](北京市审计条例.lean#L11) · [第 10 条 · 当时授权分支核对](条文补录3701.lean#L558) · [第 11 条 · 义务](行为规范002.lean#L1119) · [第 12 条 · 义务](行为规范002.lean#L1123) · [第 13 条 · 并列义务](条文补录402.lean#L15) · [第 14 条 · 义务](行为规范002.lean#L1127) · [第 15 条 · 义务](行为规范002.lean#L1131) · [第 16 条 · 义务](行为规范002.lean#L1135) · [第 17 条 · 义务](行为规范002.lean#L1139) · [第 18 条 · 正向行为及其限定核对](条文补录7601.lean#L780) · [第 19 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L154) · [第 20 条 · 义务](行为规范002.lean#L1143) · [第 21 条 · 义务](行为规范002.lean#L1147) · [22](北京市审计条例.lean#L32) · [23](北京市审计条例.lean#L63) · [第 24 条 · 书面办理要求核对](条文补录5801.lean#L10) · [第 25 条 · 义务](行为规范002.lean#L1151) · [第 26 条 · 义务](行为规范002.lean#L1155) · [第 27 条 · 禁止行为](条文补录001.lean#L2154) · [第 28 条 · 许可条件与依据](条文补录2101.lean#L701) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L1072) · [第 30 条 · 主体权利行使](条文补录901.lean#L1117) · [31](北京市审计条例.lean#L82) · [第 32 条 · 两项禁止](条文补录601.lean#L1535) · [第 33 条 · 刑事责任分支](条文补录1001.lean#L494) · [第 34 条 · 刑事责任分支](条文补录1001.lean#L507) · [第 35 条 · 责令事项核对](条文补录2601.lean#L194) · [第 36 条 · 刑事责任分支](条文补录1001.lean#L520) · [第 37 条 · 施行日](条文补录14201.lean#L1014) |
| [北京市小规模食品生产经营管理规定](原文/北京市小规模食品生产经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943) | 31 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L551) · [第 2 条 · 地域和管理活动扩展核对](条文补录5001.lean#L72) · [第 3 条 · 同版术语与属类核对](条文补录10801.lean#L29) · [第 4 条 · 规定要求核对](条文补录1401.lean#L546) · [第 5 条 · 多项原则分项复核](条文补录5901.lean#L206) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1026) · [第 7 条 · 鼓励事项](条文补录1501.lean#L1328) · [第 8 条 · 制定编制主体](条文补录2201.lean#L662) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L554) · [第 10 条 · 首项核对办理要求](条文补录17501.lean#L117) · [第 11 条 · 逐项履行和适用性核对](条文补录7901.lean#L133) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L714) · [第 13 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L45) · [第 14 条 · 义务](行为规范002.lean#L1162) · [第 15 条 · 数量下限](条文补录101.lean#L1240) · [第 16 条 · 义务](行为规范002.lean#L1166) · [第 17 条 · 数量上限](条文补录101.lean#L1251) · [第 18 条 · 数量下限](条文补录101.lean#L1270) · [第 19 条 · 分项义务](条文补录302.lean#L60) · [第 20 条 · 数量下限](条文补录101.lean#L1288) · [第 21 条 · 处理依据转引核对](条文补录13701.lean#L623) · [22](北京市小规模食品生产经营管理规定.lean#L13) · [23](北京市小规模食品生产经营管理规定.lean#L45) · [24](北京市小规模食品生产经营管理规定.lean#L67) · [25](北京市小规模食品生产经营管理规定.lean#L91) · [26](北京市小规模食品生产经营管理规定.lean#L108) · [27](北京市小规模食品生产经营管理规定.lean#L130) · [28](北京市小规模食品生产经营管理规定.lean#L152) · [29](北京市小规模食品生产经营管理规定.lean#L174) · [第 30 条 · 单独分句中的禁止行为](条文补录16401.lean#L191) · [第 31 条 · 施行日](条文补录001.lean#L2172) |
| [北京市少数民族权益保障条例](原文/北京市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L566) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L11) · [第 3 条 · 普遍禁止](条文补录701.lean#L638) · [第 4 条 · 义务](行为规范003.lean#L12) · [第 5 条 · 义务](行为规范003.lean#L16) · [第 6 条 · 直接负责事项](条文补录801.lean#L791) · [第 7 条 · 履行时间限定核对](条文补录6201.lean#L138) · [第 8 条 · 明列依据与办理记录核对](条文补录7401.lean#L281) · [第 9 条 · 听取职责核对](条文补录2801.lean#L728) · [第 10 条 · 义务](行为规范003.lean#L20) · [11](北京市少数民族权益保障条例.lean#L11) · [第 12 条 · 当时禁令分支核对](条文补录3701.lean#L572) · [第 13 条 · 义务](行为规范003.lean#L24) · [第 14 条 · 明示办理依据和办理记录](条文补录10901.lean#L233) · [第 15 条 · 层级履行核对](条文补录4701.lean#L343) · [第 16 条 · 明示途径核对](条文补录2701.lean#L467) · [第 17 条 · 两类引用要求核对](条文补录5201.lean#L537) · [第 18 条 · 各级职责](条文补录701.lean#L651) · [第 19 条 · 可选组织及规划](条文补录3101.lean#L558) · [第 20 条 · 开展活动](条文补录1701.lean#L402) · [第 21 条 · 遵照依据核对](条文补录2701.lean#L480) · [第 22 条 · 义务](行为规范003.lean#L28) · [第 23 条 · 义务履行逐份记录核对](条文补录9101.lean#L570) · [第 24 条 · 义务](行为规范003.lean#L32) · [第 25 条 · 单项禁止记录核对](条文补录10101.lean#L272) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L415) · [第 27 条 · 直接禁止行为](条文补录1301.lean#L858) · [第 28 条 · 义务](行为规范003.lean#L36) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L871) · [第 30 条 · 同一记录办理事项核对](条文补录6701.lean#L667) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L698) · [第 32 条 · 分句条件义务](条文补录601.lean#L1548) · [第 33 条 · 单类引用要求核对](条文补录5201.lean#L552) · [第 34 条 · 单项禁止记录核对](条文补录10101.lean#L292) · [第 35 条 · 义务](行为规范003.lean#L40) · [第 36 条 · 两项禁止](条文补录601.lean#L1561) · [第 37 条 · 任一情形](条文补录001.lean#L2185) · [第 38 条 · 追责前提及认定核对](条文补录13701.lean#L641) · [第 39 条 · 罚款区间](条文补录001.lean#L2202) · [第 40 条 · 罚款区间](条文补录001.lean#L2215) · [第 41 条 · 施行日](条文补录14201.lean#L1028) |
| [北京市就业援助规定](原文/北京市就业援助规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c) | 22 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L581) · [2](北京市就业援助规定.lean#L11) · [3](北京市就业援助规定.lean#L52) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L221) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L664) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1342) · [7](北京市就业援助规定.lean#L79) · [第 8 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L41) · [第 9 条 · 义务](行为规范003.lean#L47) · [第 10 条 · 义务](行为规范003.lean#L51) · [第 11 条 · 行使条件与完整事项](条文补录2101.lean#L727) · [第 12 条 · 义务](行为规范003.lean#L55) · [第 13 条 · 履行方式限定核对](条文补录6201.lean#L154) · [第 14 条 · 两类引用要求核对](条文补录5201.lean#L567) · [第 15 条 · 前件合读与履行义务](条文补录15301.lean#L1541) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L740) · [第 17 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L147) · [第 18 条 · 履职行为处分核对](条文补录3401.lean#L40) · [第 19 条 · 罚款区间](条文补录001.lean#L2228) · [20](北京市就业援助规定.lean#L108) · [第 21 条 · 完整前件与适用依据分支](条文补录13201.lean#L351) · [第 22 条 · 施行日](条文补录14201.lean#L1042) |
| [北京市市容环境卫生条例](原文/北京市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352) | 67 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L596) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L87) · [第 3 条 · 义务](行为规范003.lean#L62) · [第 4 条 · 直接负责事项](条文补录801.lean#L806) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L734) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L741) · [第 7 条 · 明文权利的行使记录](条文补录19201.lean#L28) · [第 8 条 · 两项政策用词核对](条文补录6401.lean#L67) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L162) · [第 10 条 · 明确转引的办理依据及事项](条文补录21601.lean#L42) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L701) · [第 12 条 · 处分对象与直接责任核对](条文补录8701.lean#L59) · [第 13 条 · 刑事责任分支](条文补录1001.lean#L533) · [第 14 条 · 办理程度核对](条文补录2501.lean#L507) · [第 15 条 · 义务](行为规范003.lean#L66) · [第 16 条 · 义务](行为规范003.lean#L70) · [第 17 条 · 义务](行为规范003.lean#L74) · [第 18 条 · 义务](行为规范003.lean#L78) · [第 19 条 · 应为事项正反记录核对](条文补录9701.lean#L1092) · [第 20 条 · 分项义务](条文补录302.lean#L80) · [第 21 条 · 并列主体义务核对](条文补录5401.lean#L53) · [第 22 条 · 办理管理主体](条文补录2201.lean#L675) · [第 23 条 · 会同机构与办理环节](条文补录7501.lean#L131) · [24](北京市市容环境卫生条例.lean#L13) · [第 25 条 · 义务](行为规范003.lean#L82) · [26](北京市市容环境卫生条例.lean#L31) · [27](北京市市容环境卫生条例.lean#L55) · [第 28 条 · 条件义务](条文补录402.lean#L28) · [第 29 条 · 分句条件义务](条文补录601.lean#L1574) · [第 30 条 · 分句条件义务](条文补录601.lean#L1587) · [31](北京市市容环境卫生条例.lean#L75) · [第 32 条 · 适用语境与履行义务](条文补录13801.lean#L317) · [第 33 条 · 会同办理](条文补录1201.lean#L1313) · [34](北京市市容环境卫生条例.lean#L93) · [35](北京市市容环境卫生条例.lean#L110) · [36](北京市市容环境卫生条例.lean#L140) · [第 37 条 · 擅自行为限制](条文补录1301.lean#L884) · [38](北京市市容环境卫生条例.lean#L158) · [39](北京市市容环境卫生条例.lean#L176) · [第 40 条 · 乡镇和街道职责](条文补录701.lean#L677) · [41](北京市市容环境卫生条例.lean#L199) · [第 42 条 · 并列行为核对](条文补录2301.lean#L628) · [43](北京市市容环境卫生条例.lean#L230) · [44](北京市市容环境卫生条例.lean#L250) · [45](北京市市容环境卫生条例.lean#L268) · [46](北京市市容环境卫生条例.lean#L285) · [47](北京市市容环境卫生条例.lean#L302) · [48](北京市市容环境卫生条例.lean#L319) · [第 49 条 · 条件义务](条文补录402.lean#L41) · [50](北京市市容环境卫生条例.lean#L336) · [51](北京市市容环境卫生条例.lean#L360) · [第 52 条 · 逐项禁止与行为发生核对](条文补录7901.lean#L149) · [53](北京市市容环境卫生条例.lean#L377) · [第 54 条 · 标准规范核对](条文补录1401.lean#L559) · [55](北京市市容环境卫生条例.lean#L400) · [第 56 条 · 组织实施主体](条文补录2201.lean#L688) · [57](北京市市容环境卫生条例.lean#L417) · [58](北京市市容环境卫生条例.lean#L436) · [第 59 条 · 明列依据与办理记录核对](条文补录7401.lean#L296) · [60](北京市市容环境卫生条例.lean#L460) · [61](北京市市容环境卫生条例.lean#L479) · [第 62 条 · 鼓励事项](条文补录1501.lean#L1342) · [第 63 条 · 直接禁止行为](条文补录1301.lean#L897) · [第 64 条 · 义务](行为规范003.lean#L86) · [第 65 条 · 刑事责任分支](条文补录1001.lean#L546) · [第 66 条 · 可选行为逐份记录核对](条文补录9101.lean#L588) · [第 67 条 · 施行日](条文补录14201.lean#L1056) |
| [北京市建筑绿色发展条例](原文/北京市建筑绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L611) · [第 2 条 · 地域和事项](条文补录302.lean#L99) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L753) · [第 4 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L573) · [第 5 条 · 加强工作](条文补录1701.lean#L415) · [第 6 条 · 直接负责事项](条文补录801.lean#L821) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L311) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L754) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1399) · [第 10 条 · 工作措施与目标分列核对](条文补录10401.lean#L1361) · [第 11 条 · 义务](行为规范003.lean#L93) · [第 12 条 · 同案两步履行核对](条文补录6001.lean#L355) · [第 13 条 · 条件义务](条文补录402.lean#L54) · [第 14 条 · 支持职责核对](条文补录2801.lean#L767) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1380) · [第 16 条 · 并列行动分别核对](条文补录6001.lean#L370) · [第 17 条 · 义务](行为规范003.lean#L97) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L606) · [第 19 条 · 条件禁止](条文补录402.lean#L67) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L624) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L796) · [第 22 条 · 分工和事项分别核对](条文补录6801.lean#L190) · [第 23 条 · 依规办理核对](条文补录3801.lean#L208) · [第 24 条 · 阶段禁止](条文补录501.lean#L522) · [第 25 条 · 分项义务](条文补录302.lean#L115) · [第 26 条 · 行动与明示依据核对](条文补录2501.lean#L520) · [第 27 条 · 明示办理依据核对](条文补录6301.lean#L170) · [第 28 条 · 同一记录办理事项核对](条文补录6701.lean#L683) · [第 29 条 · 直接负责事项](条文补录801.lean#L836) · [第 30 条 · 阶段义务](条文补录501.lean#L535) · [第 31 条 · 政策表述与方式](条文补录1901.lean#L1413) · [第 32 条 · 当时履责分支核对](条文补录3701.lean#L586) · [第 33 条 · 政策表述与事项](条文补录1901.lean#L1427) · [第 34 条 · 支持事项](条文补录1501.lean#L1356) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1441) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1455) · [第 37 条 · 制度建立和完善分项核对](条文补录7201.lean#L716) · [第 38 条 · 履行方式限定核对](条文补录6201.lean#L170) · [第 39 条 · 行动与明示依据核对](条文补录2501.lean#L533) · [第 40 条 · 工作措施与目标分列核对](条文补录10401.lean#L1399) · [第 41 条 · 地方治理明确措施的记录](条文补录21101.lean#L316) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L1418) · [第 43 条 · 工作措施与目标分列核对](条文补录10401.lean#L1437) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L731) · [第 45 条 · 按项核对政策支持](条文补录9301.lean#L658) · [第 46 条 · 制度建设动作核对](条文补录7201.lean#L746) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1469) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1483) · [第 49 条 · 可选行为记录](条文补录9901.lean#L430) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1497) · [第 51 条 · 制度建设动作核对](条文补录7201.lean#L761) · [第 52 条 · 并列三项任务](条文补录1101.lean#L1222) · [53](北京市建筑绿色发展条例.lean#L13) · [54](北京市建筑绿色发展条例.lean#L39) · [第 55 条 · 责令事项核对](条文补录2601.lean#L208) · [56](北京市建筑绿色发展条例.lean#L56) · [57](北京市建筑绿色发展条例.lean#L73) · [第 58 条 · 同版引款前件](条文补录10201.lean#L84) · [59](北京市建筑绿色发展条例.lean#L90) · [第 60 条 · 参照执行与事项核对](条文补录8501.lean#L263) · [第 61 条 · 施行日](条文补录001.lean#L2241) |
| [北京市建设工程质量条例](原文/北京市建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde) | 106 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L626) · [第 2 条 · 条件履责分支核对](条文补录3701.lean#L600) · [第 3 条 · 前件合读与履行义务](条文补录15301.lean#L1559) · [第 4 条 · 直接负责事项](条文补录801.lean#L851) · [第 5 条 · 加强工作力度核对](条文补录2801.lean#L780) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1370) · [第 7 条 · 前件合读与行使权利](条文补录15301.lean#L1577) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L699) · [第 9 条 · 明列依据与办理记录核对](条文补录7401.lean#L326) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L341) · [第 11 条 · 义务和禁令分句分别核对](条文补录10301.lean#L252) · [第 12 条 · 条件下的两项义务](条文补录601.lean#L1600) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L642) · [第 14 条 · 并列行为核对](条文补录2301.lean#L642) · [第 15 条 · 义务](行为规范003.lean#L104) · [第 16 条 · 阶段义务](条文补录501.lean#L548) · [第 17 条 · 义务](行为规范003.lean#L108) · [第 18 条 · 签署事项核对](条文补录3001.lean#L220) · [第 19 条 · 指定主体实际经办的核对](条文补录13901.lean#L571) · [第 20 条 · 应为事项正反记录核对](条文补录9701.lean#L1112) · [第 21 条 · 正向行为及其限定核对](条文补录7601.lean#L812) · [第 22 条 · 义务](行为规范003.lean#L112) · [第 23 条 · 向字限定与同案行为核对](条文补录8101.lean#L296) · [24](北京市建设工程质量条例.lean#L11) · [25](北京市建设工程质量条例.lean#L26) · [第 26 条 · 明列事项的承办核对](条文补录10601.lean#L250) · [第 27 条 · 义务](行为规范003.lean#L116) · [第 28 条 · 明示办理依据核对](条文补录6301.lean#L186) · [第 29 条 · 条件义务](条文补录402.lean#L80) · [第 30 条 · 条件义务](条文补录402.lean#L93) · [第 31 条 · 义务](行为规范003.lean#L120) · [第 32 条 · 条件义务](条文补录402.lean#L106) · [第 33 条 · 分句条件义务](条文补录601.lean#L1613) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L910) · [第 35 条 · 义务](行为规范003.lean#L124) · [第 36 条 · 义务](行为规范003.lean#L128) · [第 37 条 · 并列行动分别核对](条文补录6001.lean#L385) · [第 38 条 · 条件义务](条文补录402.lean#L119) · [第 39 条 · 条件下的两项义务](条文补录601.lean#L1626) · [第 40 条 · 分句条件禁止](条文补录601.lean#L1639) · [第 41 条 · 义务](行为规范003.lean#L132) · [第 42 条 · 工作日数余量](条文补录001.lean#L2254) · [第 43 条 · 义务](行为规范003.lean#L136) · [第 44 条 · 义务](行为规范003.lean#L140) · [第 45 条 · 分句条件义务](条文补录601.lean#L1652) · [第 46 条 · 日数余量](条文补录001.lean#L2268) · [第 47 条 · 分句条件义务](条文补录601.lean#L1665) · [第 48 条 · 分句条件义务](条文补录601.lean#L1678) · [第 49 条 · 应为事项正反记录核对](条文补录9701.lean#L1132) · [第 50 条 · 义务限定核对·依据或标准](条文补录10001.lean#L264) · [第 51 条 · 阶段义务](条文补录501.lean#L561) · [第 52 条 · 义务接收对象核对](条文补录2901.lean#L138) · [第 53 条 · 事前履责分支核对](条文补录3701.lean#L614) · [第 54 条 · 义务](行为规范003.lean#L144) · [第 55 条 · 制定编制主体](条文补录2201.lean#L701) · [第 56 条 · 指定事件之后的办理记录](条文补录13601.lean#L122) · [第 57 条 · 条件许可行为](条文补录901.lean#L1130) · [第 58 条 · 义务](行为规范003.lean#L148) · [第 59 条 · 同一记录办理事项核对](条文补录6701.lean#L715) · [第 60 条 · 遵照依据核对](条文补录2701.lean#L493) · [第 61 条 · 条件义务](条文补录402.lean#L132) · [62](北京市建设工程质量条例.lean#L45) · [第 63 条 · 工作措施与目标分列核对](条文补录10401.lean#L1456) · [第 64 条 · 许可条件与依据](条文补录2101.lean#L753) · [第 65 条 · 前件合读与选择办理](条文补录15301.lean#L1595) · [第 66 条 · 义务](行为规范003.lean#L152) · [第 67 条 · 义务](行为规范003.lean#L156) · [第 68 条 · 义务](行为规范003.lean#L160) · [第 69 条 · 可选行为记录](条文补录9901.lean#L449) · [第 70 条 · 列举前两项归类核对](条文补录6101.lean#L130) · [第 71 条 · 分句条件义务](条文补录601.lean#L1691) · [第 72 条 · 追责前提及认定核对](条文补录13701.lean#L659) · [第 73 条 · 首项明确行为的禁止行为](条文补录18401.lean#L249) · [第 74 条 · 罚款区间](条文补录001.lean#L2281) · [第 75 条 · 责令事项及前提核对](条文补录13701.lean#L677) · [第 76 条 · 罚款区间](条文补录001.lean#L2294) · [第 77 条 · 罚款区间](条文补录001.lean#L2308) · [第 78 条 · 罚款区间](条文补录001.lean#L2322) · [第 79 条 · 罚款区间](条文补录001.lean#L2335) · [第 80 条 · 罚款区间](条文补录001.lean#L2348) · [第 81 条 · 任一情形](条文补录001.lean#L2361) · [第 82 条 · 责令事项及前提核对](条文补录13701.lean#L695) · [第 83 条 · 责令改正事项核对](条文补录8901.lean#L71) · [第 84 条 · 责令改正事项核对](条文补录8901.lean#L86) · [第 85 条 · 罚款区间](条文补录001.lean#L2379) · [第 86 条 · 罚款区间](条文补录001.lean#L2392) · [第 87 条 · 罚款区间](条文补录001.lean#L2405) · [第 88 条 · 罚款区间](条文补录001.lean#L2421) · [第 89 条 · 罚款区间](条文补录001.lean#L2434) · [第 90 条 · 罚款区间](条文补录001.lean#L2447) · [第 91 条 · 罚款区间](条文补录001.lean#L2461) · [第 92 条 · 罚款区间](条文补录001.lean#L2474) · [第 93 条 · 责令事项核对](条文补录2601.lean#L222) · [第 94 条 · 责令事项核对](条文补录2601.lean#L236) · [第 95 条 · 责令限期改正事项核对](条文补录8901.lean#L101) · [第 96 条 · 罚款区间](条文补录001.lean#L2487) · [第 97 条 · 罚款区间](条文补录001.lean#L2500) · [第 98 条 · 责令改正事项核对](条文补录8901.lean#L116) · [第 99 条 · 罚款区间](条文补录001.lean#L2513) · [第 100 条 · 罚款区间](条文补录001.lean#L2526) · [第 101 条 · 罚款区间](条文补录001.lean#L2539) · [第 102 条 · 直接禁止行为](条文补录1301.lean#L923) · [第 103 条 · 追责前提及认定核对](条文补录13701.lean#L713) · [第 104 条 · 定义的属类与限定语核对](条文补录7301.lean#L86) · [第 106 条 · 施行日](条文补录14201.lean#L1070) |
| [北京市征兵工作条例](原文/北京市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b) | 45 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L47) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L277) · [第 4 条 · 前件合读与履行义务](条文补录15301.lean#L1613) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L772) · [第 6 条 · 前件合读与履行义务](条文补录15301.lean#L1631) · [第 7 条 · 前件合读与履行义务](条文补录15301.lean#L1649) · [第 8 条 · 正向行为及其限定核对](条文补录7601.lean#L828) · [第 9 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L177) · [第 10 条 · 事项与原文指定办理方](条文补录18801.lean#L198) · [第 11 条 · 前件合读与履行义务](条文补录15301.lean#L1667) · [第 12 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L283) · [第 13 条 · 前件合读与履行义务](条文补录15301.lean#L1685) · [第 14 条 · 前件合读与履行义务](条文补录15301.lean#L1703) · [第 15 条 · 前件合读与禁止行为](条文补录15301.lean#L1721) · [第 16 条 · 阶段义务](条文补录501.lean#L574) · [第 17 条 · 组织实施主体](条文补录2201.lean#L714) · [第 18 条 · 依指定依据办理](条文补录1201.lean#L1326) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L428) · [第 20 条 · 义务](行为规范003.lean#L167) · [第 21 条 · 条件履责分支核对](条文补录3701.lean#L628) · [第 22 条 · 义务限定核对·共同参与](条文补录14815.lean#L12) · [第 23 条 · 转引依据与办理记录](条文补录14809.lean#L26) · [第 24 条 · 地方治理明确措施的记录](条文补录21101.lean#L335) · [第 25 条 · 对字限定与同案行为核对](条文补录8101.lean#L311) · [第 26 条 · 依明示要求办理](条文补录1801.lean#L441) · [第 27 条 · 在字限定与同案行为核对](条文补录8101.lean#L326) · [第 28 条 · 前件合读与禁止行为](条文补录15301.lean#L1739) · [第 29 条 · 分句条件义务](条文补录601.lean#L1704) · [第 30 条 · 鼓励事项](条文补录1501.lean#L1384) · [第 31 条 · 条件义务](条文补录402.lean#L145) · [第 32 条 · 分句条件义务](条文补录601.lean#L1717) · [第 33 条 · 条件下的义务与禁止](条文补录601.lean#L1730) · [第 34 条 · 阶段义务](条文补录501.lean#L587) · [第 35 条 · 前件合读与履行义务](条文补录15301.lean#L1757) · [第 36 条 · 条件履责分支核对](条文补录3701.lean#L642) · [第 37 条 · 并列行为核对](条文补录2301.lean#L656) · [第 38 条 · 履行方式限定核对](条文补录6201.lean#L186) · [第 39 条 · 按引导语核对前两项的归属](条文补录16301.lean#L436) · [第 40 条 · 原句承办机关与指定办理环节](条文补录27501.lean#L58) · [41](北京市征兵工作条例.lean#L13) · [第 42 条 · 事项与原文指定办理方](条文补录18801.lean#L215) · [第 43 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L300) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L559) · [第 45 条 · 施行日](条文补录14201.lean#L1084) |
| [北京市志愿服务促进条例](原文/北京市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L641) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L101) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L943) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L731) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L205) · [第 6 条 · 乡镇和街道职责](条文补录701.lean#L690) · [第 7 条 · 职责分工事项](条文补录801.lean#L866) · [第 8 条 · 地方治理明确措施的记录](条文补录21101.lean#L354) · [第 9 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L44) · [第 10 条 · 正向行为及其限定核对](条文补录7601.lean#L844) · [第 11 条 · 鼓励事项](条文补录1501.lean#L1398) · [第 12 条 · 条件义务](条文补录402.lean#L158) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1152) · [第 14 条 · 逐项权利核对](条文补录4301.lean#L92) · [第 15 条 · 分项义务](条文补录302.lean#L134) · [第 16 条 · 主体许可行为](条文补录901.lean#L1143) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1511) · [18](北京市志愿服务促进条例.lean#L11) · [19](北京市志愿服务促进条例.lean#L63) · [第 20 条 · 前件合读与履行义务](条文补录15301.lean#L1775) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1412) · [第 22 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L962) · [第 23 条 · 制度建立和完善分项核对](条文补录7201.lean#L776) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1426) · [第 25 条 · 会同办理](条文补录1201.lean#L1339) · [第 26 条 · 义务](行为规范003.lean#L174) · [第 27 条 · 明示主体的整句选择办理](条文补录14901.lean#L198) · [第 28 条 · 禁止行为](条文补录001.lean#L2552) · [第 29 条 · 条件下的两项义务](条文补录601.lean#L1743) · [第 30 条 · 可选办理方式](条文补录3101.lean#L572) · [第 31 条 · 许可条件与完整事项](条文补录2101.lean#L766) · [第 32 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L981) · [第 33 条 · 普遍禁止](条文补录701.lean#L703) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1525) · [第 35 条 · 政策表述与事项](条文补录1901.lean#L1539) · [第 36 条 · 列明手段与对应事项核对](条文补录9001.lean#L131) · [第 37 条 · 主体许可行为](条文补录901.lean#L1156) · [第 38 条 · 条件权利行使](条文补录901.lean#L1169) · [第 39 条 · 许可条件与依据](条文补录2101.lean#L779) · [第 40 条 · 许可条件与方式](条文补录2101.lean#L792) · [41](北京市志愿服务促进条例.lean#L95) · [第 42 条 · 单项政策用词核对](条文补录6401.lean#L86) · [第 43 条 · 支持事项](条文补录1501.lean#L1440) · [第 44 条 · 规定要求核对](条文补录1401.lean#L572) · [第 45 条 · 政策表述与事项](条文补录1901.lean#L1553) · [第 46 条 · 周期办理](条文补录1201.lean#L1352) · [第 47 条 · 任一情形](条文补录001.lean#L2569) · [第 48 条 · 事项与原文指定办理方](条文补录18801.lean#L232) · [49](北京市志愿服务促进条例.lean#L111) · [第 50 条 · 施行日](条文补录001.lean#L2585) |
| [北京市户外广告设施、牌匾标识和标语宣传品设置管理条例](原文/北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L656) · [第 2 条 · 地域和事项](条文补录302.lean#L155) · [第 3 条 · 规定要求核对](条文补录1401.lean#L585) · [第 4 条 · 直接负责事项](条文补录801.lean#L881) · [第 5 条 · 直接负责事项](条文补录801.lean#L896) · [第 6 条 · 明示主体的整句履行义务](条文补录14901.lean#L215) · [第 7 条 · 加强工作](条文补录1701.lean#L428) · [第 8 条 · 同一记录办理事项核对](条文补录6701.lean#L747) · [第 9 条 · 义务](行为规范003.lean#L181) · [第 10 条 · 明示承办与办理环节](条文补录6501.lean#L586) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L763) · [第 12 条 · 数量下限](条文补录101.lean#L1302) · [第 13 条 · 数量上限](条文补录101.lean#L1314) · [第 14 条 · 分句条件义务](条文补录601.lean#L1756) · [第 15 条 · 条件禁止](条文补录402.lean#L171) · [第 16 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L453) · [第 17 条 · 完整引文语境下的禁止行为](条文补录17801.lean#L227) · [第 18 条 · 普遍禁止](条文补录701.lean#L716) · [第 19 条 · 阶段义务](条文补录501.lean#L600) · [第 20 条 · 报批后单项程序核对](条文补录4501.lean#L103) · [第 21 条 · 分句条件义务](条文补录601.lean#L1769) · [第 22 条 · 分句条件义务](条文补录601.lean#L1782) · [第 23 条 · 指定主体实际经办的核对](条文补录13901.lean#L588) · [第 24 条 · 分项义务](条文补录302.lean#L174) · [第 25 条 · 日数余量](条文补录001.lean#L2598) · [第 26 条 · 义务](行为规范003.lean#L185) · [第 27 条 · 义务](行为规范003.lean#L189) · [第 28 条 · 义务](行为规范003.lean#L193) · [第 29 条 · 义务](行为规范003.lean#L197) · [第 30 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L62) · [第 31 条 · 条件下的两项义务](条文补录601.lean#L1795) · [第 32 条 · 分句条件禁止](条文补录601.lean#L1808) · [第 33 条 · 许可条件与完整事项](条文补录2101.lean#L805) · [第 34 条 · 规定要求核对](条文补录1401.lean#L598) · [第 35 条 · 条件履责分支核对](条文补录3701.lean#L656) · [36](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L85) · [第 37 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L590) · [第 38 条 · 条件义务](条文补录402.lean#L184) · [第 39 条 · 分项义务](条文补录302.lean#L200) · [第 40 条 · 同一事项的两项地方行动记录](条文补录15601.lean#L1000) · [第 41 条 · 连续编号分项核对·逐项要求的履行记录](条文补录15401.lean#L607) · [第 42 条 · 指定主体实际经办的核对](条文补录13901.lean#L605) · [第 43 条 · 建立或设立事项](条文补录1601.lean#L1039) · [第 44 条 · 建立或设立事项](条文补录1601.lean#L1052) · [第 45 条 · 许可条件与依据](条文补录2101.lean#L818) · [第 46 条 · 建立或设立事项](条文补录1601.lean#L1065) · [第 47 条 · 义务](行为规范003.lean#L201) · [第 48 条 · 前件合读与选择办理](条文补录15301.lean#L1793) · [49](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L13) · [50](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L32) · [第 51 条 · 责令事项及前提核对](条文补录13701.lean#L731) · [第 52 条 · 机关承办候选逐项核对](条文补录6601.lean#L138) · [第 53 条 · 责令事项及前提核对](条文补录13701.lean#L749) · [54](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L49) · [55](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L67) · [第 56 条 · 办理事项与权限核对](条文补录9801.lean#L174) · [第 57 条 · 施行日](条文补录001.lean#L2612) |
| [北京市房屋建筑使用安全条例](原文/北京市房屋建筑使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19) | 53 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L671) · [第 2 条 · 另有规定转致核对](条文补录3301.lean#L54) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L791) · [第 4 条 · 工作措施与目标分列核对](条文补录10401.lean#L1475) · [第 5 条 · 义务](行为规范003.lean#L208) · [第 6 条 · 机构身份与职责记录](条文补录13401.lean#L82) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L454) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L729) · [第 9 条 · 政策表述与事项](条文补录1901.lean#L1567) · [第 10 条 · 义务](行为规范003.lean#L212) · [第 12 条 · 义务](行为规范003.lean#L216) · [第 13 条 · 义务](行为规范003.lean#L220) · [第 14 条 · 相邻行为分别核对权利与义务](条文补录17701.lean#L174) · [第 15 条 · 阶段义务](条文补录501.lean#L613) · [第 16 条 · 首项核对办理要求](条文补录17501.lean#L138) · [第 17 条 · 建立与健全事项](条文补录1601.lean#L1078) · [第 18 条 · 完整引文语境下的履行义务](条文补录17801.lean#L245) · [第 19 条 · 前件合读与选择办理](条文补录15302.lean#L11) · [第 20 条 · 义务限定核对·处置对象](条文补录10001.lean#L285) · [第 21 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L113) · [第 22 条 · 依指定依据办理](条文补录1201.lean#L1365) · [第 23 条 · 主体许可行为](条文补录901.lean#L1182) · [第 24 条 · 条件义务](条文补录402.lean#L197) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1454) · [第 26 条 · 主体许可行为](条文补录901.lean#L1195) · [第 27 条 · 分句条件义务](条文补录601.lean#L1821) · [第 28 条 · 鼓励事项](条文补录1501.lean#L1468) · [第 29 条 · 列举情形择一核对](条文补录4201.lean#L263) · [第 30 条 · 可选委托、授权及邀请](条文补录3101.lean#L586) · [第 31 条 · 制定编制主体](条文补录2201.lean#L727) · [第 32 条 · 义务](行为规范003.lean#L224) · [第 33 条 · 及时办理](条文补录1201.lean#L1378) · [第 34 条 · 普遍禁止](条文补录701.lean#L742) · [35](北京市房屋建筑使用安全条例.lean#L175) · [第 36 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L497) · [第 37 条 · 义务](行为规范003.lean#L228) · [第 38 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L147) · [第 39 条 · 明示办理依据核对](条文补录6301.lean#L202) · [第 40 条 · 并列四项任务](条文补录1101.lean#L1235) · [第 41 条 · 依规办理核对](条文补录3801.lean#L222) · [第 42 条 · 条件下的两项义务](条文补录602.lean#L14) · [第 43 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L103) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1482) · [45](北京市房屋建筑使用安全条例.lean#L13) · [46](北京市房屋建筑使用安全条例.lean#L30) · [47](北京市房屋建筑使用安全条例.lean#L75) · [48](北京市房屋建筑使用安全条例.lean#L92) · [49](北京市房屋建筑使用安全条例.lean#L109) · [50](北京市房屋建筑使用安全条例.lean#L136) · [51](北京市房屋建筑使用安全条例.lean#L158) · [第 52 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L317) · [第 53 条 · 施行日](条文补录001.lean#L2625) |
| [北京市技术市场条例](原文/北京市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb) | 39 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L686) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L291) · [第 3 条 · 条件义务](条文补录402.lean#L210) · [第 4 条 · 同一记录办理事项核对](条文补录6701.lean#L779) · [第 5 条 · 层级履行核对](条文补录4701.lean#L358) · [第 6 条 · 授权范围和办理记录](条文补录10901.lean#L250) · [第 7 条 · 应为事项正反记录核对](条文补录9701.lean#L1172) · [第 8 条 · 义务](行为规范003.lean#L235) · [第 9 条 · 并列行为核对](条文补录2301.lean#L670) · [第 10 条 · 禁止行为](条文补录001.lean#L2638) · [第 11 条 · 条件义务](条文补录402.lean#L223) · [第 12 条 · 单项禁止记录核对](条文补录10101.lean#L312) · [第 13 条 · 同案履行及禁止核对](条文补录6001.lean#L400) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1581) · [第 15 条 · 另有规定援引核对](条文补录8001.lean#L101) · [第 16 条 · 定义的列明主体择一核对](条文补录7301.lean#L116) · [第 17 条 · 依指定依据办理](条文补录1201.lean#L1391) · [第 18 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L810) · [第 19 条 · 义务](行为规范003.lean#L239) · [第 20 条 · 义务](行为规范003.lean#L243) · [第 21 条 · 可选办理方式](条文补录3101.lean#L600) · [第 22 条 · 日数余量](条文补录002.lean#L14) · [第 23 条 · 可选决策程序](条文补录3101.lean#L614) · [第 24 条 · 另有规定援引核对](条文补录8001.lean#L116) · [第 25 条 · 特定人享有权益或待遇的条件](条文补录21401.lean#L77) · [第 26 条 · 可选行为记录](条文补录9901.lean#L468) · [第 27 条 · 两类引用要求核对](条文补录5201.lean#L582) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L597) · [第 29 条 · 直接禁止行为](条文补录1301.lean#L936) · [第 30 条 · 义务](行为规范003.lean#L247) · [第 31 条 · 义务](行为规范003.lean#L251) · [第 32 条 · 有外部责任规定时转引](条文补录10501.lean#L31) · [第 33 条 · 倍数罚款](条文补录101.lean#L1326) · [第 34 条 · 倍数罚款](条文补录101.lean#L1340) · [35](北京市技术市场条例.lean#L13) · [第 36 条 · 列举行为择一核对](条文补录4201.lean#L277) · [第 37 条 · 履职行为处分核对](条文补录3401.lean#L54) · [第 38 条 · 条件许可行为](条文补录901.lean#L1208) · [第 39 条 · 施行日](条文补录14201.lean#L1098) |
| [北京市招标投标条例](原文/北京市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L701) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L305) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L236) · [第 4 条 · 按项核对办理要求](条文补录9301.lean#L675) · [第 5 条 · 组织与个人的行为限制及命中](条文补录25401.lean#L9) · [第 6 条 · 禁止](行为规范003.lean#L258) · [第 7 条 · 职责分工事项](条文补录801.lean#L911) · [第 8 条 · 工作日数余量](条文补录002.lean#L29) · [第 9 条 · 首项明确行为的履行义务](条文补录18401.lean#L266) · [第 10 条 · 分类列举的正向归入](条文补录21201.lean#L122) · [第 11 条 · 列举情形之一](条文补录302.lean#L220) · [第 12 条 · 主体许可行为](条文补录901.lean#L1221) · [第 13 条 · 禁止](行为规范003.lean#L262) · [第 14 条 · 义务](行为规范003.lean#L266) · [第 15 条 · 条件义务](条文补录402.lean#L236) · [第 16 条 · 条件禁止](条文补录402.lean#L249) · [第 17 条 · 条件义务](条文补录402.lean#L262) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1192) · [第 19 条 · 分句条件禁止](条文补录602.lean#L27) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L949) · [第 21 条 · 条件义务](条文补录402.lean#L275) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L670) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L962) · [第 24 条 · 义务和义务分句分别核对](条文补录10301.lean#L268) · [第 25 条 · 普遍禁止](条文补录701.lean#L755) · [第 26 条 · 指定主体实际经办的核对](条文补录13901.lean#L622) · [第 27 条 · 前件和对应事项之事实前提](条文补录19501.lean#L260) · [第 28 条 · 列举情形之一](条文补录302.lean#L239) · [第 29 条 · 条件义务](条文补录402.lean#L288) · [第 30 条 · 义务](行为规范003.lean#L270) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L470) · [第 32 条 · 列举情形择一核对](条文补录4201.lean#L291) · [第 33 条 · 条件授权分支核对](条文补录3701.lean#L684) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L698) · [35](北京市招标投标条例.lean#L47) · [第 36 条 · 分句条件义务](条文补录602.lean#L40) · [第 37 条 · 阶段义务](条文补录501.lean#L626) · [第 38 条 · 工作日数余量](条文补录002.lean#L44) · [第 39 条 · 遵照依据核对](条文补录2701.lean#L506) · [第 40 条 · 加强工作](条文补录1701.lean#L441) · [第 41 条 · 正向行为及其限定核对](条文补录7601.lean#L860) · [第 42 条 · 行使条件与完整事项](条文补录2101.lean#L831) · [第 43 条 · 列举前两项归类核对](条文补录6101.lean#L147) · [44](北京市招标投标条例.lean#L71) · [第 45 条 · 主体权利行使](条文补录901.lean#L1234) · [第 46 条 · 处理依据转引核对](条文补录13701.lean#L767) · [第 47 条 · 事项与原文指定办理方](条文补录18801.lean#L249) · [48](北京市招标投标条例.lean#L13) · [49](北京市招标投标条例.lean#L30) · [第 50 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L164) · [第 51 条 · 施行日](条文补录14201.lean#L1112) |
| [北京市接诉即办工作条例](原文/北京市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e) | 38 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L716) · [第 2 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L84) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L251) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L373) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1248) · [第 6 条 · 层级履行核对](条文补录4701.lean#L373) · [第 7 条 · 地方治理明确措施的记录](条文补录21101.lean#L392) · [第 8 条 · 列明手段与对应事项核对](条文补录9001.lean#L146) · [第 9 条 · 如实提供](条文补录1201.lean#L1404) · [第 10 条 · 义务](行为规范003.lean#L277) · [第 11 条 · 会同办理事项与权限核对](条文补录9801.lean#L192) · [12](北京市接诉即办工作条例.lean#L10) · [第 13 条 · 明示办理依据和办理记录](条文补录10901.lean#L267) · [14](北京市接诉即办工作条例.lean#L44) · [15](北京市接诉即办工作条例.lean#L68) · [第 16 条 · 及时办理](条文补录1201.lean#L1417) · [第 17 条 · 两项禁止](条文补录602.lean#L53) · [第 18 条 · 并列两项任务](条文补录1101.lean#L1261) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L1091) · [第 20 条 · 及时办理](条文补录1201.lean#L1430) · [第 21 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1019) · [第 22 条 · 指定主体实际经办的核对](条文补录13901.lean#L639) · [第 23 条 · 应为事项正反记录核对](条文补录9701.lean#L1212) · [第 24 条 · 层级履行核对](条文补录4701.lean#L388) · [第 25 条 · 按项核对办理要求](条文补录9301.lean#L692) · [第 26 条 · 办理程度核对](条文补录2501.lean#L546) · [第 27 条 · 村居委员会职责](条文补录701.lean#L768) · [第 28 条 · 义务履行逐份记录核对](条文补录9101.lean#L660) · [29](北京市接诉即办工作条例.lean#L97) · [第 30 条 · 列明手段与对应事项核对](条文补录9001.lean#L161) · [第 31 条 · 并列公开核对](条文补录2301.lean#L684) · [第 32 条 · 听取职责核对](条文补录2801.lean#L793) · [第 33 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L227) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L1104) · [第 35 条 · 义务](行为规范003.lean#L281) · [第 36 条 · 制度建设动作核对](条文补录7201.lean#L791) · [第 37 条 · 完整引文语境下的履行义务](条文补录17801.lean#L263) · [第 38 条 · 施行日](条文补录14201.lean#L1126) |
| [北京市控制吸烟条例](原文/北京市控制吸烟条例.md) | [法源](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html) | 30 | [14](北京市控制吸烟条例.lean#L11) · [25](北京市控制吸烟条例.lean#L25) |
| [北京市推进京津冀社会保障卡一卡通规定](原文/北京市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L731) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L12) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L266) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L829) · [第 5 条 · 义务](行为规范003.lean#L288) · [第 6 条 · 直接负责事项](条文补录801.lean#L926) · [第 7 条 · 义务](行为规范003.lean#L292) · [第 8 条 · 明确事项核对](条文补录3001.lean#L233) · [第 9 条 · 另有规定例外核对](条文补录8001.lean#L131) · [第 10 条 · 前件合读与选择办理](条文补录15302.lean#L29) · [11](北京市推进京津冀社会保障卡一卡通规定.lean#L11) · [12](北京市推进京津冀社会保障卡一卡通规定.lean#L28) · [第 13 条 · 前件合读与选择办理](条文补录15302.lean#L47) · [第 14 条 · 政策表述与事项](条文补录1901.lean#L1595) · [第 15 条 · 工作措施与目标分列核对](条文补录10401.lean#L1494) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1232) · [17](北京市推进京津冀社会保障卡一卡通规定.lean#L45) · [第 18 条 · 义务](行为规范003.lean#L296) · [第 19 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L848) · [第 20 条 · 依法履行事项核对](条文补录5501.lean#L124) · [第 21 条 · 并列五项任务](条文补录1101.lean#L1274) · [第 22 条 · 义务](行为规范003.lean#L300) · [第 23 条 · 阶段义务](条文补录501.lean#L639) · [第 24 条 · 责令事项核对](条文补录2601.lean#L250) · [第 25 条 · 履职行为处分核对](条文补录3401.lean#L68) · [第 26 条 · 施行日](条文补录14201.lean#L1143) |
| [北京市数字经济促进条例](原文/北京市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67) | 58 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L746) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L102) · [第 3 条 · 并列原则核对](条文补录1401.lean#L611) · [第 4 条 · 加强工作](条文补录1701.lean#L454) · [第 5 条 · 直接负责事项](条文补录801.lean#L941) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1609) · [7](北京市数字经济促进条例.lean#L11) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L867) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L467) · [第 10 条 · 应为事项正反记录核对](条文补录9701.lean#L1252) · [第 11 条 · 政策表述与事项](条文补录1901.lean#L1623) · [第 12 条 · 依明示要求办理](条文补录1801.lean#L480) · [第 13 条 · 支持事项](条文补录1501.lean#L1496) · [14](北京市数字经济促进条例.lean#L28) · [第 15 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1038) · [第 16 条 · 并列义务](条文补录402.lean#L301) · [第 17 条 · 许可条件与依据](条文补录2101.lean#L844) · [第 18 条 · 主体许可行为](条文补录901.lean#L1247) · [第 19 条 · 前件合读与选择办理](条文补录15302.lean#L65) · [第 20 条 · 另有规定例外核对](条文补录8001.lean#L146) · [第 21 条 · 政策表述与事项](条文补录1901.lean#L1637) · [第 22 条 · 支持事项](条文补录1501.lean#L1510) · [第 23 条 · 政策表述与事项](条文补录1901.lean#L1651) · [第 24 条 · 工作措施与目标分列核对](条文补录10401.lean#L1513) · [第 25 条 · 支持事项](条文补录1501.lean#L1524) · [第 26 条 · 正向行为及其限定核对](条文补录7601.lean#L876) · [第 27 条 · 政策表述与事项](条文补录1901.lean#L1665) · [第 28 条 · 政策表述与事项](条文补录1901.lean#L1679) · [第 29 条 · 政策表述与事项](条文补录1901.lean#L1693) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1057) · [第 31 条 · 推动职责核对](条文补录2801.lean#L806) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L1272) · [第 33 条 · 义务](行为规范003.lean#L307) · [第 34 条 · 义务](行为规范003.lean#L311) · [第 35 条 · 义务](行为规范003.lean#L315) · [第 36 条 · 政策表述与事项](条文补录1901.lean#L1707) · [第 37 条 · 指定主体实际经办的核对](条文补录13901.lean#L656) · [第 38 条 · 义务](行为规范003.lean#L319) · [第 39 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L258) · [第 40 条 · 会同办理](条文补录1201.lean#L1443) · [第 41 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L57) · [第 42 条 · 义务](行为规范003.lean#L323) · [第 43 条 · 数量下限](条文补录101.lean#L1354) · [第 44 条 · 并列三项任务](条文补录1101.lean#L1287) · [第 45 条 · 普遍禁止](条文补录701.lean#L781) · [第 46 条 · 建立与健全事项](条文补录1601.lean#L1117) · [第 47 条 · 制度或文件的指定形成与实施阶段](条文补录31501.lean#L62) · [第 48 条 · 立即办理](条文补录1201.lean#L1456) · [第 49 条 · 并列三项任务](条文补录1101.lean#L1300) · [第 50 条 · 政策表述与事项](条文补录1901.lean#L1721) · [第 51 条 · 前件合读与履行义务](条文补录15302.lean#L83) · [第 52 条 · 并列四项任务](条文补录1101.lean#L1313) · [第 53 条 · 同一记录办理事项核对](条文补录6701.lean#L795) · [54](北京市数字经济促进条例.lean#L47) · [第 55 条 · 层级履行核对](条文补录4701.lean#L403) · [第 56 条 · 工作措施与目标分列核对](条文补录10401.lean#L1532) · [第 57 条 · 政策表述与事项](条文补录1901.lean#L1735) · [第 58 条 · 施行日](条文补录002.lean#L57) |
| [北京市文明行为促进条例](原文/北京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866) | 63 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L461) · [第 2 条 · 地域和事项](条文补录302.lean#L259) · [第 3 条 · 符合关系核对](条文补录2701.lean#L519) · [第 4 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L172) · [第 5 条 · 原则适用核对](条文补录3801.lean#L236) · [第 6 条 · 直接负责事项](条文补录801.lean#L956) · [第 7 条 · 职责分工事项](条文补录801.lean#L971) · [第 8 条 · 乡镇和街道职责](条文补录701.lean#L794) · [第 9 条 · 正向行为及其限定核对](条文补录7601.lean#L892) · [第 10 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L192) · [第 11 条 · 前件合读与履行义务](条文补录15302.lean#L101) · [第 12 条 · 前件合读与履行义务](条文补录15302.lean#L119) · [第 13 条 · 主语或事项与履行记录](条文补录10701.lean#L716) · [第 14 条 · 首项核对政策支持](条文补录17501.lean#L159) · [第 15 条 · 同一记录办理事项核对](条文补录6701.lean#L811) · [第 16 条 · 分项义务](条文补录302.lean#L276) · [第 17 条 · 分项义务](条文补录302.lean#L301) · [第 18 条 · 分项义务](条文补录302.lean#L324) · [第 19 条 · 分项义务](条文补录302.lean#L348) · [第 20 条 · 分项义务](条文补录302.lean#L369) · [第 21 条 · 分项义务](条文补录302.lean#L389) · [第 22 条 · 分项义务](条文补录302.lean#L409) · [第 23 条 · 分项义务](条文补录302.lean#L428) · [第 24 条 · 首项核对政策支持](条文补录17501.lean#L180) · [第 25 条 · 鼓励事项](条文补录1501.lean#L1538) · [第 26 条 · 所引规范类别与依据范围](条文补录31701.lean#L99) · [第 27 条 · 列举事项的分项归属](条文补录12801.lean#L114) · [第 28 条 · 按引导语核对前两项的归属](条文补录16301.lean#L487) · [第 29 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L624) · [第 30 条 · 按引导语核对前两项的归属](条文补录16301.lean#L504) · [第 31 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L641) · [第 32 条 · 列举事项的分项归属](条文补录12801.lean#L131) · [第 33 条 · 阶段义务](条文补录501.lean#L652) · [第 34 条 · 及时办理](条文补录1201.lean#L1469) · [第 35 条 · 可选议事与提交程序](条文补录3101.lean#L628) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L1130) · [第 37 条 · 制度建设动作核对](条文补录7201.lean#L806) · [第 38 条 · 各级职责](条文补录701.lean#L807) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1076) · [第 40 条 · 制定编制主体](条文补录2201.lean#L740) · [第 41 条 · 制度建立和完善分项核对](条文补录7201.lean#L821) · [第 42 条 · 阶段义务](条文补录501.lean#L665) · [第 43 条 · 义务](行为规范003.lean#L330) · [第 44 条 · 加强工作](条文补录1701.lean#L467) · [第 45 条 · 加强工作力度核对](条文补录2801.lean#L819) · [第 46 条 · 依明示要求办理](条文补录1801.lean#L493) · [第 47 条 · 政策表述与事项](条文补录1901.lean#L1749) · [第 48 条 · 政策表述与事项](条文补录1901.lean#L1763) · [第 49 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L886) · [第 50 条 · 义务](行为规范003.lean#L334) · [第 51 条 · 义务](行为规范003.lean#L338) · [第 52 条 · 依指定依据办理](条文补录1201.lean#L1482) · [第 53 条 · 前件合读与履行义务](条文补录15302.lean#L137) · [第 54 条 · 并列三项任务](条文补录1101.lean#L1326) · [第 55 条 · 并列两项任务](条文补录1101.lean#L1339) · [第 56 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L515) · [第 57 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L334) · [58](北京市文明行为促进条例.lean#L13) · [第 59 条 · 许可条件与完整事项](条文补录2101.lean#L857) · [第 60 条 · 首项核对列明范围](条文补录17501.lean#L201) · [第 61 条 · 办理事项与权限核对](条文补录9801.lean#L210) · [第 62 条 · 责令改正事项核对](条文补录8901.lean#L131) · [第 63 条 · 施行日](条文补录002.lean#L70) |
| [北京市旅游条例](原文/北京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716) | 84 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L761) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L319) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L908) · [第 4 条 · 并列原则核对](条文补录1401.lean#L624) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1143) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L832) · [第 7 条 · 并列三项任务](条文补录1101.lean#L1352) · [第 8 条 · 义务](行为规范003.lean#L345) · [第 9 条 · 阶段义务](条文补录501.lean#L678) · [第 10 条 · 层级履行核对](条文补录4701.lean#L418) · [第 11 条 · 结合特定情况办理](条文补录1801.lean#L506) · [第 12 条 · 并列时效核对](条文补录2301.lean#L698) · [第 13 条 · 推进职责核对](条文补录2801.lean#L845) · [第 14 条 · 会同办理](条文补录1201.lean#L1495) · [第 15 条 · 并列五项任务](条文补录1101.lean#L1365) · [第 16 条 · 义务](行为规范003.lean#L349) · [第 17 条 · 政策表述与事项](条文补录1901.lean#L1777) · [第 18 条 · 并列三项任务](条文补录1101.lean#L1378) · [第 19 条 · 义务](行为规范003.lean#L353) · [第 20 条 · 义务](行为规范003.lean#L357) · [第 21 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L121) · [第 22 条 · 义务](行为规范003.lean#L361) · [第 23 条 · 明示主体的整句履行义务](条文补录14901.lean#L232) · [第 24 条 · 会同办理](条文补录1201.lean#L1508) · [第 25 条 · 制度运行与推行核对](条文补录7201.lean#L836) · [第 26 条 · 与字限定与同案行为核对](条文补录8101.lean#L341) · [第 27 条 · 义务](行为规范003.lean#L365) · [第 28 条 · 对应履行行为与禁止行为](条文补录9501.lean#L96) · [第 29 条 · 许可条件与依据](条文补录2101.lean#L870) · [第 30 条 · 两类引用要求核对](条文补录5201.lean#L612) · [第 31 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L905) · [第 32 条 · 政策表述与事项](条文补录1901.lean#L1791) · [第 33 条 · 提前量](条文补录101.lean#L1366) · [第 34 条 · 建立或设立事项](条文补录1601.lean#L1156) · [第 35 条 · 制定文件](条文补录1601.lean#L1169) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L827) · [第 37 条 · 同案履行及禁止核对](条文补录6001.lean#L415) · [第 38 条 · 分句条件义务](条文补录602.lean#L66) · [第 39 条 · 义务](行为规范003.lean#L369) · [第 40 条 · 义务](行为规范003.lean#L373) · [第 41 条 · 加强工作](条文补录1701.lean#L480) · [第 42 条 · 可选办理方式](条文补录3101.lean#L642) · [第 43 条 · 单类引用要求核对](条文补录5201.lean#L627) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L1292) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L975) · [第 46 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L101) · [第 47 条 · 日数余量](条文补录002.lean#L83) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L79) · [第 49 条 · 条件义务](条文补录402.lean#L314) · [第 50 条 · 可选申请及提议](条文补录3101.lean#L656) · [第 51 条 · 条件义务](条文补录402.lean#L327) · [第 52 条 · 主语或事项与履行记录](条文补录10701.lean#L735) · [第 53 条 · 禁止行为](条文补录002.lean#L98) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L712) · [第 55 条 · 登记备案要求](条文补录2401.lean#L427) · [第 56 条 · 定义的属类与限定语核对](条文补录7301.lean#L131) · [第 57 条 · 并列行动分别核对](条文补录6001.lean#L430) · [第 58 条 · 依明示要求办理](条文补录1801.lean#L519) · [第 59 条 · 义务](行为规范003.lean#L377) · [第 60 条 · 直接负责事项](条文补录801.lean#L986) · [第 61 条 · 工作日数余量](条文补录002.lean#L118) · [第 62 条 · 条件义务](条文补录402.lean#L340) · [第 63 条 · 许可条件与依据](条文补录2101.lean#L883) · [第 64 条 · 义务](行为规范003.lean#L381) · [第 65 条 · 政策表述与事项](条文补录1901.lean#L1805) · [66](北京市旅游条例.lean#L13) · [67](北京市旅游条例.lean#L31) · [第 68 条 · 处罚条件及认定核对](条文补录13701.lean#L785) · [第 69 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L181) · [第 70 条 · 明示承办与办理环节](条文补录6501.lean#L602) · [71](北京市旅游条例.lean#L48) · [第 72 条 · 处罚条件及认定核对](条文补录13701.lean#L803) · [第 73 条 · 处罚条件及认定核对](条文补录13701.lean#L821) · [74](北京市旅游条例.lean#L65) · [75](北京市旅游条例.lean#L88) · [第 76 条 · 处罚条件及认定核对](条文补录13701.lean#L839) · [第 77 条 · 处罚条件及认定核对](条文补录13701.lean#L857) · [78](北京市旅游条例.lean#L105) · [第 79 条 · 正向行为及其限定核对](条文补录7601.lean#L924) · [80](北京市旅游条例.lean#L122) · [81](北京市旅游条例.lean#L145) · [第 82 条 · 处罚条件及认定核对](条文补录13701.lean#L875) · [第 83 条 · 列举行为择一核对](条文补录4201.lean#L305) · [第 84 条 · 施行日](条文补录14201.lean#L1160) |
| [北京市无人驾驶航空器管理规定](原文/北京市无人驾驶航空器管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a) | 12 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L65) · [第 2 条 · 职责分工事项](条文补录801.lean#L1001) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L988) · [第 4 条 · 直接禁止行为](条文补录1301.lean#L1001) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1014) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L155) · [第 7 条 · 前件和对应事项之事实前提](条文补录19501.lean#L278) · [8](北京市无人驾驶航空器管理规定.lean#L13) · [第 9 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L533) · [第 10 条 · 刑事责任分支](条文补录1001.lean#L572) · [第 11 条 · 办理事项与权限核对](条文补录9801.lean#L228) · [第 12 条 · 施行日](条文补录002.lean#L132) |
| [北京市无障碍环境建设条例](原文/北京市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L776) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L146) · [第 3 条 · 义务](行为规范003.lean#L388) · [第 4 条 · 加强工作](条文补录1701.lean#L493) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1182) · [第 6 条 · 许可条件与完整事项](条文补录2101.lean#L896) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1391) · [第 8 条 · 并列四项任务](条文补录1101.lean#L1404) · [第 9 条 · 标准规范核对](条文补录1401.lean#L637) · [第 10 条 · 分工和事项分别核对](条文补录6801.lean#L220) · [第 11 条 · 标准规范核对](条文补录1401.lean#L650) · [第 12 条 · 义务](行为规范003.lean#L392) · [第 13 条 · 义务](行为规范003.lean#L396) · [第 14 条 · 按引导语核对前两项的归属](条文补录16301.lean#L521) · [第 15 条 · 主体许可行为](条文补录901.lean#L1260) · [第 16 条 · 并列义务](条文补录402.lean#L353) · [第 17 条 · 并列义务](条文补录402.lean#L366) · [第 18 条 · 行动与明示依据核对](条文补录2501.lean#L559) · [第 19 条 · 分句条件义务](条文补录602.lean#L92) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L1551) · [第 21 条 · 鼓励事项](条文补录1501.lean#L1552) · [第 22 条 · 标准规范核对](条文补录1401.lean#L663) · [第 23 条 · 条件义务](条文补录402.lean#L379) · [第 24 条 · 遵照依据核对](条文补录2701.lean#L532) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L940) · [第 26 条 · 前件合读与履行义务](条文补录15302.lean#L173) · [第 27 条 · 根据实际情况办理](条文补录1801.lean#L532) · [第 28 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1095) · [第 29 条 · 协同原则与两端核对](条文补录14813.lean#L11) · [第 30 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1114) · [第 31 条 · 条件义务](条文补录402.lean#L392) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L726) · [第 33 条 · 选项和禁令分句分别核对](条文补录10301.lean#L284) · [第 34 条 · 政策表述与事项](条文补录1901.lean#L1819) · [第 35 条 · 加强工作力度核对](条文补录2801.lean#L858) · [第 36 条 · 处罚条件及认定核对](条文补录13701.lean#L893) · [37](北京市无障碍环境建设条例.lean#L13) · [第 38 条 · 倍数罚款](条文补录101.lean#L1379) · [第 39 条 · 责令事项及前提核对](条文补录13701.lean#L911) · [40](北京市无障碍环境建设条例.lean#L30) · [第 41 条 · 后续条件和初始情形分开核对](条文补录12501.lean#L48) · [第 42 条 · 明确转引的办理依据及事项](条文补录21601.lean#L58) · [第 43 条 · 施行日](条文补录14201.lean#L1174) |
| [北京市未成年人保护条例](原文/北京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0) | 68 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L282) · [第 2 条 · 分项义务](条文补录302.lean#L447) · [第 3 条 · 对字限定与同案行为核对](条文补录8101.lean#L356) · [第 4 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L924) · [第 5 条 · 村居委员会职责](条文补录701.lean#L820) · [第 6 条 · 协助职责核对](条文补录2801.lean#L871) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L191) · [第 8 条 · 立即办理](条文补录1201.lean#L1521) · [第 9 条 · 两类引用要求核对](条文补录5201.lean#L642) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1833) · [第 11 条 · 单独分句中的履行义务](条文补录16401.lean#L209) · [第 12 条 · 符合要求核对](条文补录3801.lean#L250) · [第 13 条 · 完整前件与行权分支](条文补录14806.lean#L28) · [第 14 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L192) · [第 15 条 · 单独分句中的履行义务](条文补录16401.lean#L227) · [第 16 条 · 建立与健全事项](条文补录1601.lean#L1195) · [第 17 条 · 义务](行为规范003.lean#L403) · [第 18 条 · 同一记录办理事项核对](条文补录6701.lean#L843) · [第 19 条 · 并列两项任务](条文补录1101.lean#L1417) · [第 20 条 · 义务](行为规范003.lean#L407) · [第 21 条 · 支持事项](条文补录1501.lean#L1566) · [第 22 条 · 义务](行为规范003.lean#L411) · [第 23 条 · 建立或设立事项](条文补录1601.lean#L1208) · [第 24 条 · 义务](行为规范003.lean#L415) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L209) · [第 26 条 · 鼓励与支持事项](条文补录1501.lean#L1580) · [第 27 条 · 鼓励事项](条文补录1501.lean#L1594) · [第 28 条 · 义务](行为规范003.lean#L419) · [第 29 条 · 条件义务](条文补录402.lean#L405) · [第 30 条 · 条件或办理时点对应的完整前件与禁止分支](条文补录17401.lean#L198) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L227) · [第 32 条 · 未满周岁](条文补录101.lean#L1393) · [第 33 条 · 直接禁止行为](条文补录1301.lean#L1027) · [第 34 条 · 直接负责事项](条文补录801.lean#L1016) · [第 35 条 · 首项明确行为的履行义务](条文补录18401.lean#L283) · [第 36 条 · 同一记录办理事项核对](条文补录6701.lean#L859) · [第 37 条 · 未满周岁](条文补录101.lean#L1406) · [第 38 条 · 义务](行为规范003.lean#L423) · [第 39 条 · 明示主体的整句履行义务](条文补录14901.lean#L249) · [第 40 条 · 并列四项任务](条文补录1101.lean#L1430) · [第 41 条 · 列明手段与对应事项核对](条文补录9001.lean#L176) · [第 42 条 · 纳入或列入事项](条文补录1601.lean#L1221) · [第 43 条 · 明示主体的整句履行义务](条文补录14901.lean#L266) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1234) · [第 45 条 · 并列两项任务](条文补录1101.lean#L1443) · [第 46 条 · 村居委员会职责](条文补录701.lean#L833) · [第 47 条 · 前件合读与履行义务](条文补录15302.lean#L245) · [第 48 条 · 依法办理主体核对](条文补录5501.lean#L138) · [第 49 条 · 义务](行为规范003.lean#L427) · [第 50 条 · 政策表述与资格](条文补录1901.lean#L1847) · [第 51 条 · 适用语境与履行义务](条文补录13801.lean#L334) · [第 52 条 · 并列三项任务](条文补录1101.lean#L1456) · [第 53 条 · 条件下的两项义务](条文补录602.lean#L105) · [第 54 条 · 义务履行逐份记录核对](条文补录9101.lean#L678) · [第 55 条 · 适用语境与履行义务](条文补录13801.lean#L351) · [第 56 条 · 适用语境与选择办理](条文补录13801.lean#L368) · [第 57 条 · 同句分段核对义务与义务](条文补录14812.lean#L12) · [第 58 条 · 条件授权分支核对](条文补录3701.lean#L740) · [第 59 条 · 年满周岁](条文补录101.lean#L1420) · [第 60 条 · 单独分句中的履行义务](条文补录16401.lean#L245) · [第 61 条 · 分句条件义务](条文补录602.lean#L118) · [第 62 条 · 及时办理](条文补录1201.lean#L1534) · [63](北京市未成年人保护条例.lean#L13) · [第 64 条 · 罚款上限](条文补录101.lean#L1433) · [65](北京市未成年人保护条例.lean#L30) · [66](北京市未成年人保护条例.lean#L52) · [67](北京市未成年人保护条例.lean#L74) · [第 68 条 · 施行日](条文补录002.lean#L145) |
| [北京市机动车停车条例](原文/北京市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c) | 43 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L791) · [第 2 条 · 地域与主事项核对](条文补录5001.lean#L117) · [第 3 条 · 核对同一事项的多项行动记录](条文补录9601.lean#L212) · [第 4 条 · 职责分工事项](条文补录801.lean#L1031) · [第 5 条 · 直接负责事项](条文补录801.lean#L1046) · [第 6 条 · 鼓励事项](条文补录1501.lean#L1608) · [第 7 条 · 工作措施与目标分列核对](条文补录10401.lean#L1570) · [第 8 条 · 依明示要求办理](条文补录1801.lean#L545) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L943) · [第 10 条 · 义务](行为规范003.lean#L434) · [第 11 条 · 并列三项任务](条文补录1101.lean#L1469) · [12](北京市机动车停车条例.lean#L11) · [第 13 条 · 并列义务](条文补录402.lean#L418) · [第 14 条 · 会同机构与办理环节](条文补录7501.lean#L146) · [第 15 条 · 许可条件与完整事项](条文补录2101.lean#L909) · [第 16 条 · 许可条件与完整事项](条文补录2101.lean#L922) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L956) · [第 18 条 · 条件义务](条文补录402.lean#L431) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L263) · [第 20 条 · 标准规范核对](条文补录1401.lean#L676) · [第 21 条 · 限期指令核对](条文补录2601.lean#L264) · [22](北京市机动车停车条例.lean#L33) · [第 23 条 · 罚款区间](条文补录002.lean#L158) · [第 24 条 · 义务](行为规范003.lean#L438) · [第 25 条 · 正向行为及其限定核对](条文补录7601.lean#L972) · [第 26 条 · 罚款区间](条文补录002.lean#L174) · [第 27 条 · 办理事项与权限核对](条文补录9801.lean#L246) · [第 28 条 · 依指定依据办理](条文补录1201.lean#L1547) · [第 29 条 · 限期指令核对](条文补录2601.lean#L278) · [第 30 条 · 可选组织及规划](条文补录3101.lean#L670) · [第 31 条 · 会同机构与办理环节](条文补录7501.lean#L161) · [32](北京市机动车停车条例.lean#L57) · [33](北京市机动车停车条例.lean#L89) · [第 34 条 · 制定文件](条文补录1601.lean#L1247) · [第 35 条 · 指定主体实际经办的核对](条文补录13901.lean#L673) · [第 36 条 · 罚款区间](条文补录002.lean#L189) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L962) · [第 38 条 · 许可条件与方式](条文补录2101.lean#L935) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L585) · [40](北京市机动车停车条例.lean#L117) · [第 41 条 · 罚款区间](条文补录002.lean#L205) · [第 42 条 · 前件合读与履行义务](条文补录15302.lean#L281) · [第 43 条 · 施行日](条文补录14201.lean#L1188) |
| [北京市机动车和非道路移动机械排放污染防治条例](原文/北京市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977) | 51 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L806) · [第 2 条 · 地域和事项](条文补录302.lean#L469) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1589) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1260) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L690) · [第 6 条 · 义务](行为规范003.lean#L445) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1861) · [第 8 条 · 义务](行为规范003.lean#L449) · [第 9 条 · 义务](行为规范003.lean#L453) · [第 10 条 · 标准规范核对](条文补录1401.lean#L689) · [第 11 条 · 遵照依据核对](条文补录2701.lean#L545) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1040) · [第 13 条 · 应为事项正反记录核对](条文补录9701.lean#L1312) · [第 14 条 · 直接负责事项](条文补录801.lean#L1061) · [第 15 条 · 及时办理](条文补录1201.lean#L1560) · [第 16 条 · 两项义务分句核对](条文补录4901.lean#L80) · [第 17 条 · 建立或设立事项](条文补录1601.lean#L1273) · [第 18 条 · 条件义务](条文补录402.lean#L444) · [第 19 条 · 同一记录办理事项核对](条文补录6701.lean#L875) · [第 20 条 · 清单义务适用](条文补录2001.lean#L265) · [第 21 条 · 分句条件禁止](条文补录602.lean#L131) · [第 22 条 · 建立或设立事项](条文补录1601.lean#L1286) · [第 23 条 · 并列义务](条文补录402.lean#L457) · [第 24 条 · 清单义务适用](条文补录2001.lean#L279) · [第 25 条 · 行动与明示依据核对](条文补录2501.lean#L572) · [第 26 条 · 登记备案要求](条文补录2401.lean#L440) · [第 27 条 · 义务](行为规范003.lean#L457) · [第 28 条 · 如实提供](条文补录1201.lean#L1573) · [第 29 条 · 义务](行为规范003.lean#L461) · [第 30 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L981) · [第 31 条 · 制度建设动作核对](条文补录7201.lean#L851) · [第 32 条 · 制度运行与推行核对](条文补录7201.lean#L866) · [第 33 条 · 义务](行为规范003.lean#L465) · [第 34 条 · 倍数罚款](条文补录101.lean#L1444) · [第 35 条 · 责令事项核对](条文补录2601.lean#L292) · [36](北京市机动车和非道路移动机械排放污染防治条例.lean#L13) · [第 37 条 · 倍数罚款](条文补录101.lean#L1458) · [38](北京市机动车和非道路移动机械排放污染防治条例.lean#L31) · [39](北京市机动车和非道路移动机械排放污染防治条例.lean#L49) · [第 40 条 · 同版引款前件](条文补录10201.lean#L102) · [41](北京市机动车和非道路移动机械排放污染防治条例.lean#L68) · [第 42 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L351) · [第 43 条 · 倍数罚款](条文补录101.lean#L1472) · [44](北京市机动车和非道路移动机械排放污染防治条例.lean#L90) · [第 45 条 · 责令事项核对](条文补录2601.lean#L306) · [46](北京市机动车和非道路移动机械排放污染防治条例.lean#L107) · [第 47 条 · 适用语境与履行义务](条文补录14601.lean#L11) · [第 48 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L368) · [第 49 条 · 依法许可事项核对](条文补录5501.lean#L152) · [第 50 条 · 定义的属类与限定语核对](条文补录7301.lean#L161) · [第 51 条 · 施行日](条文补录14201.lean#L1202) |
| [北京市查处非法客运若干规定](原文/北京市查处非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0) | 16 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L137) · [第 2 条 · 须事先办理手续](条文补录1301.lean#L1053) · [3](北京市查处非法客运若干规定.lean#L13) · [4](北京市查处非法客运若干规定.lean#L31) · [第 5 条 · 责令停止事项核对](条文补录8901.lean#L146) · [第 6 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L385) · [7](北京市查处非法客运若干规定.lean#L48) · [8](北京市查处非法客运若干规定.lean#L65) · [第 9 条 · 事项与原文指定办理方](条文补录18801.lean#L266) · [第 10 条 · 分句条件义务](条文补录602.lean#L144) · [第 11 条 · 义务接收对象核对](条文补录2901.lean#L152) · [第 12 条 · 义务](行为规范003.lean#L472) · [第 13 条 · 义务](行为规范003.lean#L476) · [第 14 条 · 分句条件义务](条文补录602.lean#L157) · [第 15 条 · 机构身份与应办事项记录](条文补录13401.lean#L100) · [第 16 条 · 施行日](条文补录14201.lean#L1216) |
| [北京市殡葬管理条例](原文/北京市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L821) · [第 2 条 · 义务](行为规范003.lean#L483) · [第 3 条 · 职责分工事项](条文补录801.lean#L1076) · [第 4 条 · 制度运行与推行核对](条文补录7201.lean#L881) · [第 5 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L73) · [第 6 条 · 单类引用要求核对](条文补录5201.lean#L657) · [第 7 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L306) · [第 8 条 · 条件义务](条文补录402.lean#L470) · [第 10 条 · 分句条件义务](条文补录602.lean#L170) · [第 11 条 · 直接禁止行为](条文补录1301.lean#L1066) · [第 12 条 · 直接禁止行为](条文补录1301.lean#L1079) · [第 13 条 · 必经手续要求](条文补录3501.lean#L69) · [第 14 条 · 同一记录办理事项核对](条文补录6701.lean#L891) · [第 15 条 · 规定要求核对](条文补录1401.lean#L702) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1092) · [第 17 条 · 明列依据与可选行为核对](条文补录7401.lean#L356) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L672) · [第 19 条 · 直接禁止行为](条文补录1301.lean#L1105) · [20](北京市殡葬管理条例.lean#L11) · [第 21 条 · 禁止](行为规范003.lean#L487) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1118) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1131) · [第 24 条 · 分句前提与独立义务核查](条文补录19701.lean#L45) · [第 25 条 · 倍数罚款](条文补录101.lean#L1486) · [第 26 条 · 条件许可行为](条文补录901.lean#L1273) · [第 27 条 · 罚款区间](条文补录002.lean#L220) · [第 28 条 · 刑事责任分支](条文补录1001.lean#L598) · [第 29 条 · 罚款区间](条文补录002.lean#L233) · [第 30 条 · 机关承办候选逐项核对](条文补录6601.lean#L154) · [第 31 条 · 倍数罚款](条文补录101.lean#L1500) · [第 32 条 · 罚款区间](条文补录002.lean#L246) · [第 33 条 · 倍数罚款](条文补录101.lean#L1514) · [第 34 条 · 倍数罚款](条文补录101.lean#L1528) · [第 35 条 · 罚款区间](条文补录002.lean#L259) · [第 36 条 · 明示承办与办理环节](条文补录6501.lean#L618) · [第 37 条 · 条件许可行为](条文补录901.lean#L1286) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L611) · [第 39 条 · 刑事责任分支](条文补录1001.lean#L624) · [第 40 条 · 单类引用要求核对](条文补录5201.lean#L687) · [第 41 条 · 施行日](条文补录14201.lean#L1230) |
| [北京市民兵预备役工作条例](原文/北京市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd) | 22 | [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L333) · [第 7 条 · 条件义务](条文补录402.lean#L483) · [第 8 条 · 纳入或列入事项](条文补录1601.lean#L1299) · [15](北京市民兵预备役工作条例.lean#L11) · [第 16 条 · 制定编制主体](条文补录2201.lean#L753) · [第 21 条 · 明示承办与办理环节](条文补录6501.lean#L634) · [第 22 条 · 施行日](条文补录14201.lean#L1244) |
| [北京市气象灾害防御条例](原文/北京市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc) | 49 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L155) · [第 2 条 · 地域和事项](条文补录302.lean#L485) · [4](北京市气象灾害防御条例.lean#L11) · [第 5 条 · 乡镇和街道职责](条文补录701.lean#L846) · [第 6 条 · 村居委员会职责](条文补录701.lean#L859) · [第 7 条 · 会同办理](条文补录1201.lean#L1586) · [第 8 条 · 义务](行为规范003.lean#L494) · [第 9 条 · 义务](行为规范003.lean#L498) · [第 10 条 · 义务履行逐份记录核对](条文补录9101.lean#L696) · [第 11 条 · 支持事项](条文补录1501.lean#L1622) · [第 12 条 · 建立或设立事项](条文补录1601.lean#L1312) · [第 13 条 · 义务](行为规范003.lean#L502) · [14](北京市气象灾害防御条例.lean#L29) · [第 15 条 · 义务](行为规范003.lean#L506) · [第 16 条 · 正向行为及其限定核对](条文补录7601.lean#L988) · [第 17 条 · 并列行为核对](条文补录2301.lean#L712) · [第 18 条 · 并列义务](条文补录402.lean#L496) · [第 19 条 · 办理程度核对](条文补录2501.lean#L585) · [第 20 条 · 义务](行为规范003.lean#L510) · [第 21 条 · 明示主体的整句履行义务](条文补录15006.lean#L11) · [第 22 条 · 义务](行为规范003.lean#L514) · [第 23 条 · 义务](行为规范003.lean#L518) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L1325) · [第 25 条 · 义务](行为规范003.lean#L522) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1144) · [第 27 条 · 义务](行为规范003.lean#L526) · [第 28 条 · 同案两步履行核对](条文补录6001.lean#L445) · [第 29 条 · 义务](行为规范003.lean#L530) · [第 30 条 · 义务](行为规范003.lean#L534) · [第 31 条 · 依明示要求办理](条文补录1801.lean#L558) · [第 33 条 · 前件合读与履行义务](条文补录15302.lean#L299) · [第 34 条 · 义务](行为规范003.lean#L538) · [第 35 条 · 义务](行为规范003.lean#L542) · [第 36 条 · 会同职责核对](条文补录2801.lean#L884) · [第 37 条 · 义务](行为规范003.lean#L546) · [第 38 条 · 加强工作](条文补录1701.lean#L506) · [第 39 条 · 并列义务](条文补录402.lean#L509) · [第 40 条 · 前件合读与履行义务](条文补录15302.lean#L317) · [第 41 条 · 适用语境与履行义务](条文补录13801.lean#L385) · [第 42 条 · 引导职责核对](条文补录2801.lean#L897) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L1004) · [第 44 条 · 义务](行为规范003.lean#L550) · [第 45 条 · 列举行为择一核对](条文补录4201.lean#L319) · [第 46 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L551) · [第 47 条 · 罚款上限](条文补录101.lean#L1542) · [第 48 条 · 完整前件与应办分支](条文补录13201.lean#L368) · [第 49 条 · 施行日](条文补录002.lean#L272) |
| [北京市水土保持条例](原文/北京市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808) | 41 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L836) · [第 2 条 · 地域和事项](条文补录302.lean#L502) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1000) · [第 4 条 · 乡镇和街道职责](条文补录701.lean#L872) · [第 5 条 · 直接负责事项](条文补录801.lean#L1091) · [第 6 条 · 正向行为及其限定核对](条文补录7601.lean#L1020) · [第 7 条 · 义务](行为规范003.lean#L557) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L707) · [第 9 条 · 会同机构与办理环节](条文补录7501.lean#L176) · [第 10 条 · 分句条件义务](条文补录602.lean#L183) · [第 11 条 · 并列行为核对](条文补录2301.lean#L726) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L289) · [第 13 条 · 直接禁止行为](条文补录1301.lean#L1157) · [第 14 条 · 义务](行为规范003.lean#L561) · [第 15 条 · 并列义务](条文补录402.lean#L522) · [第 16 条 · 听取职责核对](条文补录2801.lean#L910) · [第 17 条 · 分句条件义务](条文补录602.lean#L196) · [第 18 条 · 阶段义务](条文补录501.lean#L691) · [第 19 条 · 加强工作](条文补录1701.lean#L519) · [第 20 条 · 分项禁止](条文补录302.lean#L518) · [第 21 条 · 报批后单项程序核对](条文补录4501.lean#L116) · [第 22 条 · 义务履行逐份记录核对](条文补录9101.lean#L714) · [第 23 条 · 义务](行为规范003.lean#L565) · [第 24 条 · 标准规范核对](条文补录1401.lean#L715) · [第 25 条 · 并列三项任务](条文补录1101.lean#L1482) · [第 26 条 · 如实提供](条文补录1201.lean#L1599) · [第 27 条 · 义务](行为规范003.lean#L569) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L702) · [第 29 条 · 义务](行为规范003.lean#L573) · [第 30 条 · 依指定依据办理](条文补录1201.lean#L1612) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L754) · [第 32 条 · 义务](行为规范003.lean#L577) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L753) · [第 34 条 · 条件许可行为](条文补录901.lean#L1299) · [第 35 条 · 列举行为择一核对](条文补录4201.lean#L333) · [36](北京市水土保持条例.lean#L13) · [37](北京市水土保持条例.lean#L35) · [38](北京市水土保持条例.lean#L53) · [39](北京市水土保持条例.lean#L70) · [40](北京市水土保持条例.lean#L87) · [第 41 条 · 施行日](条文补录14201.lean#L1258) |
| [北京市水污染防治条例](原文/北京市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876) | 95 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L851) · [第 2 条 · 地域和事项](条文补录302.lean#L538) · [第 3 条 · 原则适用核对](条文补录3801.lean#L264) · [第 4 条 · 明列依据与办理记录核对](条文补录7401.lean#L371) · [第 5 条 · 监督、指导与职权范围](条文补录21501.lean#L97) · [第 6 条 · 职责分工事项](条文补录801.lean#L1106) · [第 7 条 · 遵照依据核对](条文补录2701.lean#L558) · [第 8 条 · 前件合读与禁止行为](条文补录15302.lean#L335) · [第 9 条 · 许可条件与依据](条文补录2101.lean#L948) · [第 10 条 · 层级履行核对](条文补录4701.lean#L433) · [第 11 条 · 各级职责](条文补录701.lean#L885) · [第 12 条 · 义务](行为规范003.lean#L584) · [第 13 条 · 义务](行为规范003.lean#L588) · [第 14 条 · 义务](行为规范003.lean#L592) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L571) · [第 16 条 · 制定编制主体](条文补录2201.lean#L766) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L717) · [第 19 条 · 并列行为核对](条文补录2301.lean#L740) · [第 20 条 · 依指定依据办理](条文补录1201.lean#L1625) · [第 21 条 · 并列行为核对](条文补录2301.lean#L754) · [第 22 条 · 明示承办与办理环节](条文补录6501.lean#L650) · [第 23 条 · 条件义务](条文补录402.lean#L535) · [第 24 条 · 纳入或列入事项](条文补录1601.lean#L1338) · [第 25 条 · 条件义务](条文补录402.lean#L548) · [第 26 条 · 许可条件与依据](条文补录2101.lean#L961) · [第 27 条 · 禁止行为](条文补录002.lean#L285) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L402) · [第 30 条 · 明示依据与义务适用事项](条文补录25501.lean#L57) · [第 31 条 · 政策表述与事项](条文补录1901.lean#L1875) · [第 32 条 · 明列依据与办理记录核对](条文补录7401.lean#L386) · [第 33 条 · 主语或事项与履行记录](条文补录10701.lean#L771) · [第 34 条 · 直接禁止行为](条文补录1301.lean#L1170) · [第 35 条 · 同案两步履行核对](条文补录6001.lean#L460) · [第 36 条 · 主语或事项与履行记录](条文补录10701.lean#L789) · [第 37 条 · 依指定依据办理](条文补录1201.lean#L1638) · [第 38 条 · 任一情形](条文补录002.lean#L306) · [第 39 条 · 普遍禁止](条文补录701.lean#L898) · [第 40 条 · 直接禁止行为](条文补录1301.lean#L1183) · [第 41 条 · 义务](行为规范003.lean#L596) · [第 42 条 · 条件义务](条文补录402.lean#L561) · [第 43 条 · 条件义务](条文补录402.lean#L574) · [第 44 条 · 条件义务](条文补录402.lean#L587) · [第 45 条 · 依明示要求办理](条文补录1801.lean#L584) · [第 46 条 · 并列行为核对](条文补录2301.lean#L768) · [第 47 条 · 对字限定与同案行为核对](条文补录8101.lean#L371) · [第 48 条 · 鼓励事项](条文补录1501.lean#L1636) · [第 49 条 · 层级履行核对](条文补录4701.lean#L448) · [第 50 条 · 条件义务](条文补录402.lean#L600) · [第 52 条 · 直接负责事项](条文补录801.lean#L1121) · [第 53 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L96) · [第 54 条 · 条件下的两项义务](条文补录602.lean#L209) · [第 55 条 · 公示公开要求](条文补录2401.lean#L453) · [第 56 条 · 许可条件与依据](条文补录2101.lean#L974) · [第 57 条 · 直接禁止行为](条文补录1301.lean#L1196) · [第 58 条 · 分句条件义务](条文补录602.lean#L222) · [第 59 条 · 各级职责](条文补录701.lean#L911) · [第 60 条 · 分项禁止](条文补录302.lean#L554) · [第 61 条 · 分项禁止](条文补录302.lean#L573) · [第 62 条 · 并列分句核对义务与义务](条文补录16501.lean#L12) · [第 63 条 · 对字限定与同案行为核对](条文补录8101.lean#L386) · [第 64 条 · 分句条件义务](条文补录602.lean#L235) · [第 65 条 · 行动合法性核对](条文补录2501.lean#L598) · [第 66 条 · 条件禁止](条文补录402.lean#L613) · [第 67 条 · 当时履责分支核对](条文补录3701.lean#L768) · [第 68 条 · 会同机构与办理环节](条文补录7501.lean#L191) · [第 69 条 · 条件下的义务与禁止](条文补录602.lean#L248) · [第 70 条 · 义务](行为规范003.lean#L600) · [第 71 条 · 条件履责分支核对](条文补录3701.lean#L782) · [第 72 条 · 行动与明示依据核对](条文补录2501.lean#L611) · [第 73 条 · 义务](行为规范003.lean#L604) · [第 74 条 · 义务](行为规范003.lean#L608) · [第 75 条 · 加强工作](条文补录1701.lean#L532) · [第 77 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L66) · [第 78 条 · 列举行为择一核对](条文补录4201.lean#L347) · [79](北京市水污染防治条例.lean#L13) · [80](北京市水污染防治条例.lean#L32) · [81](北京市水污染防治条例.lean#L50) · [82](北京市水污染防治条例.lean#L70) · [83](北京市水污染防治条例.lean#L87) · [84](北京市水污染防治条例.lean#L121) · [85](北京市水污染防治条例.lean#L143) · [86](北京市水污染防治条例.lean#L165) · [87](北京市水污染防治条例.lean#L187) · [88](北京市水污染防治条例.lean#L206) · [89](北京市水污染防治条例.lean#L223) · [第 90 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L569) · [91](北京市水污染防治条例.lean#L243) · [第 92 条 · 条件许可行为](条文补录901.lean#L1312) · [第 93 条 · 许可条件与完整事项](条文补录2101.lean#L987) · [第 94 条 · 定义的属类与限定语核对](条文补录7301.lean#L176) · [第 95 条 · 施行日](条文补录14201.lean#L1272) |
| [北京市永定河保护条例](原文/北京市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5) | 69 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L866) · [第 2 条 · 按明文援引核对办理](条文补录9401.lean#L316) · [第 3 条 · 应为事项正反记录核对](条文补录9701.lean#L1332) · [第 4 条 · 专门事项的工作原则与地方行动](条文补录18901.lean#L50) · [5](北京市永定河保护条例.lean#L11) · [第 6 条 · 直接负责事项](条文补录801.lean#L1136) · [第 7 条 · 政策表述与事项](条文补录1901.lean#L1889) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1133) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1152) · [第 10 条 · 明示途径核对](条文补录2701.lean#L571) · [第 11 条 · 同一记录办理事项核对](条文补录6701.lean#L907) · [第 12 条 · 统筹职责核对](条文补录2801.lean#L923) · [第 13 条 · 义务](行为规范003.lean#L615) · [第 14 条 · 依明示要求办理](条文补录1801.lean#L597) · [15](北京市永定河保护条例.lean#L30) · [第 16 条 · 应为事项正反记录核对](条文补录9701.lean#L1352) · [第 17 条 · 加强工作](条文补录1701.lean#L545) · [第 18 条 · 普遍禁止](条文补录701.lean#L924) · [第 19 条 · 标准规范核对](条文补录1401.lean#L728) · [第 20 条 · 逐项禁令核对](条文补录4301.lean#L108) · [第 21 条 · 分句条件禁止](条文补录602.lean#L261) · [第 22 条 · 会同办理](条文补录1201.lean#L1651) · [第 23 条 · 并列两项任务](条文补录1101.lean#L1495) · [第 24 条 · 义务](行为规范003.lean#L619) · [第 25 条 · 村居委员会职责](条文补录701.lean#L937) · [第 26 条 · 分句条件义务](条文补录602.lean#L274) · [第 27 条 · 义务与禁止](条文补录602.lean#L287) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L353) · [第 29 条 · 多项原则分项复核](条文补录5901.lean#L281) · [第 30 条 · 加强工作](条文补录1701.lean#L558) · [第 31 条 · 义务](行为规范003.lean#L623) · [第 32 条 · 公示公开要求](条文补录2401.lean#L466) · [第 33 条 · 工作措施与目标分列核对](条文补录10401.lean#L1608) · [第 34 条 · 并列三项任务](条文补录1101.lean#L1508) · [第 35 条 · 应为事项正反记录核对](条文补录9701.lean#L1372) · [第 36 条 · 依明示要求办理](条文补录1801.lean#L610) · [第 37 条 · 并列原则分项复核](条文补录5901.lean#L296) · [第 38 条 · 义务](行为规范003.lean#L627) · [第 39 条 · 同案履行及禁止核对](条文补录6001.lean#L475) · [第 40 条 · 正向行为及其限定核对](条文补录7601.lean#L1036) · [第 41 条 · 义务](行为规范003.lean#L631) · [第 42 条 · 政策表述与事项](条文补录1901.lean#L1903) · [第 43 条 · 健全或完善事项](条文补录1601.lean#L1351) · [第 44 条 · 制度建设动作核对](条文补录7201.lean#L896) · [第 45 条 · 并列三项任务](条文补录1101.lean#L1521) · [第 46 条 · 直接禁止行为](条文补录1301.lean#L1209) · [第 47 条 · 应为事项正反记录核对](条文补录9701.lean#L1392) · [第 48 条 · 组织活动](条文补录1701.lean#L571) · [第 49 条 · 普遍禁止](条文补录701.lean#L950) · [第 50 条 · 会同办理](条文补录1201.lean#L1664) · [第 51 条 · 并列三项任务](条文补录1101.lean#L1534) · [第 52 条 · 会同办理](条文补录1201.lean#L1677) · [第 53 条 · 加强工作](条文补录1701.lean#L584) · [第 54 条 · 义务](行为规范003.lean#L635) · [第 55 条 · 应为事项正反记录核对](条文补录9701.lean#L1412) · [第 56 条 · 当时履责分支核对](条文补录3701.lean#L796) · [第 57 条 · 多项原则分项复核](条文补录5901.lean#L311) · [第 58 条 · 配合职责核对](条文补录2801.lean#L936) · [第 59 条 · 可选组织及规划](条文补录3101.lean#L684) · [第 60 条 · 及时办理](条文补录1201.lean#L1690) · [第 61 条 · 鼓励事项](条文补录1501.lean#L1650) · [第 63 条 · 义务](行为规范003.lean#L639) · [第 64 条 · 明列经办方与办理记录](条文补录12401.lean#L132) · [第 65 条 · 明列经办方与办理记录](条文补录12401.lean#L147) · [第 66 条 · 所引规范类别与依据范围](条文补录31701.lean#L114) · [第 67 条 · 同版引款前件](条文补录10201.lean#L120) · [第 68 条 · 责任转致核对](条文补录3301.lean#L68) · [第 69 条 · 施行日](条文补录002.lean#L322) |
| [北京市河湖保护管理条例](原文/北京市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363) | 48 | [第 1 条 · 制定目的与明列依据核对](条文补录12201.lean#L479) · [第 2 条 · 地域和事项](条文补录302.lean#L592) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L326) · [第 4 条 · 加强工作](条文补录1701.lean#L597) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1019) · [第 6 条 · 加强工作力度核对](条文补录2801.lean#L949) · [第 7 条 · 层级履行核对](条文补录4701.lean#L463) · [第 8 条 · 分句明示机构与承办事项](条文补录16201.lean#L172) · [第 9 条 · 备案报送与收件事实](条文补录11601.lean#L64) · [第 10 条 · 政策表述与事项](条文补录1901.lean#L1917) · [第 11 条 · 许可条件与依据](条文补录2101.lean#L1000) · [第 12 条 · 分句前提与独立义务核查](条文补录19701.lean#L62) · [第 13 条 · 结合特定情况办理](条文补录1801.lean#L623) · [第 14 条 · 条件义务](条文补录402.lean#L626) · [第 15 条 · 分句条件义务](条文补录602.lean#L300) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L401) · [第 17 条 · 义务](行为规范003.lean#L646) · [第 18 条 · 条件下的两项义务](条文补录602.lean#L313) · [第 19 条 · 禁止行为](条文补录002.lean#L335) · [第 20 条 · 前件合读与选择办理](条文补录15302.lean#L371) · [第 21 条 · 工作日数余量](条文补录002.lean#L359) · [第 22 条 · 条件与规范方向核对](条文补录7001.lean#L221) · [第 23 条 · 周期办理](条文补录1201.lean#L1703) · [第 24 条 · 普遍禁止](条文补录701.lean#L963) · [第 25 条 · 义务](行为规范003.lean#L650) · [第 26 条 · 办理程度核对](条文补录2501.lean#L624) · [第 27 条 · 两项禁止](条文补录602.lean#L326) · [第 28 条 · 条件义务](条文补录402.lean#L639) · [第 29 条 · 并列两项任务](条文补录1101.lean#L1547) · [第 30 条 · 阶段义务](条文补录501.lean#L704) · [第 31 条 · 条件履责分支核对](条文补录3701.lean#L810) · [第 32 条 · 前件合读与履行义务](条文补录15302.lean#L389) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L923) · [第 34 条 · 依明示要求办理](条文补录1801.lean#L636) · [第 35 条 · 义务](行为规范003.lean#L654) · [第 36 条 · 义务](行为规范003.lean#L658) · [第 37 条 · 处理依据转引核对](条文补录13701.lean#L929) · [38](北京市河湖保护管理条例.lean#L13) · [39](北京市河湖保护管理条例.lean#L30) · [40](北京市河湖保护管理条例.lean#L66) · [41](北京市河湖保护管理条例.lean#L89) · [42](北京市河湖保护管理条例.lean#L106) · [43](北京市河湖保护管理条例.lean#L123) · [44](北京市河湖保护管理条例.lean#L140) · [第 45 条 · 前件和对应事项之事实前提](条文补录19501.lean#L296) · [第 46 条 · 刑事责任分支](条文补录1001.lean#L637) · [第 47 条 · 按明文援引核对办理](条文补录9401.lean#L335) · [第 48 条 · 施行日](条文补录14201.lean#L1286) |
| [北京市法律援助条例](原文/北京市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd) | 39 | [第 1 条 · 制定目的与依据及本地背景核对](条文补录12201.lean#L497) · [第 2 条 · 并列两项任务](条文补录1101.lean#L1560) · [第 3 条 · 层级履行核对](条文补录4701.lean#L478) · [第 4 条 · 直接负责事项](条文补录801.lean#L1151) · [第 5 条 · 义务](行为规范003.lean#L665) · [第 6 条 · 主体许可行为](条文补录901.lean#L1325) · [第 7 条 · 依指定依据办理](条文补录1201.lean#L1716) · [第 8 条 · 明列事项的承办核对](条文补录10601.lean#L267) · [第 9 条 · 按引导语核对前两项的归属](条文补录16301.lean#L538) · [第 10 条 · 明示办理依据和办理记录](条文补录10901.lean#L284) · [第 11 条 · 明示条件下不受特定限制](条文补录23201.lean#L92) · [第 12 条 · 两类引用要求核对](条文补录5201.lean#L732) · [第 13 条 · 任一情形](条文补录002.lean#L373) · [第 14 条 · 当时履责分支核对](条文补录3701.lean#L824) · [第 15 条 · 完整前件与行权分支](条文补录15001.lean#L11) · [第 16 条 · 明示前提的承办核对](条文补录10601.lean#L284) · [第 17 条 · 阶段义务](条文补录501.lean#L717) · [第 18 条 · 分项义务](条文补录302.lean#L608) · [第 19 条 · 任一情形](条文补录002.lean#L391) · [第 20 条 · 阶段义务](条文补录501.lean#L730) · [第 21 条 · 工作日数余量](条文补录002.lean#L409) · [第 22 条 · 按引导语核对前两项的归属](条文补录16301.lean#L555) · [第 23 条 · 主体许可行为](条文补录901.lean#L1338) · [第 24 条 · 日数余量](条文补录002.lean#L424) · [第 25 条 · 清单许可适用](条文补录2001.lean#L293) · [26](北京市法律援助条例.lean#L10) · [27](北京市法律援助条例.lean#L32) · [第 28 条 · 单类引用要求核对](条文补录5201.lean#L747) · [29](北京市法律援助条例.lean#L58) · [30](北京市法律援助条例.lean#L91) · [第 31 条 · 分项禁止](条文补录302.lean#L628) · [第 32 条 · 并列行为核对](条文补录2301.lean#L782) · [第 33 条 · 如实提供](条文补录1201.lean#L1729) · [第 34 条 · 义务](行为规范003.lean#L669) · [第 35 条 · 义务](行为规范003.lean#L673) · [第 36 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L587) · [第 37 条 · 倍数罚款](条文补录101.lean#L1553) · [第 38 条 · 有外部责任规定时转引](条文补录10501.lean#L50) · [第 39 条 · 施行日](条文补录14201.lean#L1300) |
| [北京市测绘条例](原文/北京市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L881) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L278) · [第 3 条 · 加强工作](条文补录1701.lean#L610) · [第 4 条 · 授权范围和办理记录](条文补录10901.lean#L301) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L1052) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1931) · [第 7 条 · 明列依据与办理记录核对](条文补录7401.lean#L416) · [第 8 条 · 分句条件义务](条文补录602.lean#L339) · [第 9 条 · 适用语境与履行义务](条文补录13801.lean#L419) · [第 10 条 · 直接负责事项](条文补录801.lean#L1166) · [第 11 条 · 可选行为记录](条文补录9901.lean#L487) · [第 12 条 · 标准规范核对](条文补录1401.lean#L741) · [第 13 条 · 周期办理](条文补录1201.lean#L1742) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L1364) · [第 15 条 · 纳入或列入事项](条文补录1601.lean#L1377) · [第 16 条 · 遵照依据核对](条文补录2701.lean#L584) · [第 17 条 · 义务限定核对·依据或标准](条文补录10001.lean#L327) · [第 18 条 · 义务](行为规范003.lean#L680) · [第 19 条 · 及时办理](条文补录1201.lean#L1755) · [第 20 条 · 义务履行逐份记录核对](条文补录9101.lean#L732) · [第 21 条 · 两类引用要求核对](条文补录5201.lean#L762) · [第 22 条 · 会同机构与办理环节](条文补录7501.lean#L206) · [第 23 条 · 阶段义务](条文补录501.lean#L743) · [第 24 条 · 主语或事项与履行记录](条文补录10701.lean#L807) · [第 25 条 · 决定审批主体](条文补录2201.lean#L779) · [26](北京市测绘条例.lean#L11) · [第 27 条 · 两项禁止](条文补录602.lean#L352) · [第 28 条 · 禁止事项正反记录核对](条文补录9701.lean#L1432) · [第 29 条 · 应为事项正反记录核对](条文补录9701.lean#L1452) · [第 30 条 · 适用语境与履行义务](条文补录13801.lean#L436) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L407) · [32](北京市测绘条例.lean#L33) · [第 33 条 · 未办手续禁止分支](条文补录14803.lean#L13) · [第 34 条 · 义务](行为规范003.lean#L684) · [第 35 条 · 按引导语核对前两项的归属](条文补录16301.lean#L572) · [第 36 条 · 条件禁令分支核对](条文补录3701.lean#L838) · [第 37 条 · 条件义务](条文补录402.lean#L652) · [第 38 条 · 义务](行为规范003.lean#L688) · [第 39 条 · 义务](行为规范003.lean#L692) · [第 40 条 · 义务](行为规范003.lean#L696) · [第 41 条 · 分项义务](条文补录302.lean#L647) · [第 42 条 · 日数余量](条文补录002.lean#L438) · [第 43 条 · 明示办理依据核对](条文补录6301.lean#L218) · [第 44 条 · 直接禁止行为](条文补录1301.lean#L1222) · [第 45 条 · 直接禁止行为](条文补录1301.lean#L1235) · [第 46 条 · 有外部责任规定时转引](条文补录10501.lean#L69) · [第 47 条 · 罚款上限](条文补录101.lean#L1568) · [第 48 条 · 条件与规范方向核对](条文补录7001.lean#L236) · [第 49 条 · 罚款上限](条文补录101.lean#L1581) · [第 50 条 · 罚款区间](条文补录002.lean#L455) · [第 51 条 · 罚款区间](条文补录002.lean#L468) · [第 52 条 · 办理管理主体](条文补录2201.lean#L792) · [第 53 条 · 明列前提下的追责前提及认定核对](条文补录17101.lean#L29) · [第 54 条 · 事项与原文指定办理方](条文补录18801.lean#L283) · [第 55 条 · 施行日](条文补录14201.lean#L1314) |
| [北京市消防条例](原文/北京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66) | 104 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L896) · [第 2 条 · 前件合读与履行义务](条文补录15302.lean#L425) · [第 3 条 · 明示工作方针与协调关系](条文补录25101.lean#L46) · [第 4 条 · 分句明示机构与承办事项](条文补录16201.lean#L190) · [第 5 条 · 制度运行与推行核对](条文补录7201.lean#L911) · [第 6 条 · 列举的两种以上主体身份](条文补录31801.lean#L23) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L637) · [第 8 条 · 义务](行为规范003.lean#L703) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1171) · [第 10 条 · 分句明示机构与承办事项](条文补录16201.lean#L208) · [第 11 条 · 首项核对办理要求](条文补录17501.lean#L222) · [第 12 条 · 首项核对办理要求](条文补录17501.lean#L243) · [第 13 条 · 分句明示机构与承办事项](条文补录16201.lean#L226) · [第 14 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L402) · [第 15 条 · 村居委员会职责](条文补录701.lean#L976) · [第 16 条 · 数量下限](条文补录101.lean#L1592) · [第 17 条 · 清单义务适用](条文补录2001.lean#L307) · [第 18 条 · 首项核对办理要求](条文补录17501.lean#L264) · [第 19 条 · 分句条件义务](条文补录602.lean#L365) · [第 20 条 · 条件义务](条文补录402.lean#L665) · [第 21 条 · 主语或事项与履行记录](条文补录10701.lean#L825) · [第 22 条 · 符合要求核对](条文补录3801.lean#L292) · [第 23 条 · 阶段义务](条文补录501.lean#L756) · [第 24 条 · 义务](行为规范003.lean#L707) · [第 25 条 · 前件合读与履行义务](条文补录15302.lean#L443) · [第 26 条 · 乡镇和街道职责](条文补录701.lean#L989) · [第 27 条 · 首项核对办理要求](条文补录17501.lean#L285) · [第 28 条 · 数量下限](条文补录101.lean#L1613) · [第 29 条 · 首项核对办理要求](条文补录17501.lean#L306) · [第 30 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L62) · [第 31 条 · 分句条件禁止](条文补录602.lean#L378) · [第 32 条 · 清单义务适用](条文补录2001.lean#L321) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L939) · [第 34 条 · 同一事项的主体范围与履行义务](条文补录23501.lean#L79) · [第 35 条 · 首项核对列明范围](条文补录17501.lean#L327) · [第 36 条 · 并列三项任务](条文补录1101.lean#L1573) · [第 37 条 · 鼓励事项](条文补录1501.lean#L1664) · [第 38 条 · 标准规范核对](条文补录1401.lean#L754) · [第 39 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L172) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L453) · [第 41 条 · 依指定依据办理](条文补录1201.lean#L1768) · [第 42 条 · 制定文件](条文补录1601.lean#L1390) · [第 43 条 · 规划方案核对](条文补录1401.lean#L767) · [第 44 条 · 义务](行为规范003.lean#L711) · [第 45 条 · 分项禁止](条文补录302.lean#L666) · [第 46 条 · 普遍禁止](条文补录701.lean#L1002) · [第 47 条 · 逐项履行核对](条文补录4301.lean#L124) · [第 48 条 · 义务](行为规范003.lean#L715) · [第 49 条 · 分句条件义务](条文补录602.lean#L391) · [第 50 条 · 前件合读与履行义务](条文补录15302.lean#L461) · [第 51 条 · 并列两项任务](条文补录1101.lean#L1586) · [第 52 条 · 条件义务](条文补录402.lean#L678) · [第 53 条 · 分句条件义务](条文补录602.lean#L404) · [第 54 条 · 义务](行为规范003.lean#L719) · [第 55 条 · 义务](行为规范003.lean#L723) · [第 56 条 · 加强工作](条文补录1701.lean#L623) · [第 57 条 · 纳入或列入事项](条文补录1601.lean#L1403) · [第 58 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L139) · [第 59 条 · 结合特定情况办理](条文补录1801.lean#L649) · [第 60 条 · 义务](行为规范003.lean#L727) · [第 61 条 · 对字限定与同案行为核对](条文补录8101.lean#L401) · [第 62 条 · 主体许可行为](条文补录901.lean#L1351) · [第 63 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L157) · [第 64 条 · 各级职责](条文补录701.lean#L1015) · [第 65 条 · 统筹职责核对](条文补录2801.lean#L962) · [第 66 条 · 条件下的两项义务](条文补录602.lean#L417) · [第 67 条 · 并列义务](条文补录402.lean#L691) · [第 68 条 · 明示主体的整句履行义务](条文补录14901.lean#L283) · [第 69 条 · 政策表述与事项](条文补录1901.lean#L1945) · [第 70 条 · 许可条件与完整事项](条文补录2101.lean#L1013) · [第 71 条 · 并列两项任务](条文补录1101.lean#L1599) · [第 72 条 · 立即办理](条文补录1201.lean#L1781) · [第 73 条 · 条件许可行为](条文补录901.lean#L1364) · [第 74 条 · 前件合读与履行义务](条文补录15302.lean#L479) · [第 75 条 · 行使条件与完整事项](条文补录2101.lean#L1026) · [第 76 条 · 地方条文所列复数依据的逐项核对](条文补录29501.lean#L93) · [第 77 条 · 事项与原文指定办理方](条文补录18801.lean#L300) · [第 78 条 · 按共同前提逐项核对前两项归属](条文补录16901.lean#L79) · [第 79 条 · 明示主体的整句履行义务](条文补录14901.lean#L300) · [第 80 条 · 周期办理](条文补录1201.lean#L1794) · [第 81 条 · 日数余量](条文补录002.lean#L481) · [第 83 条 · 履行时间限定核对](条文补录6201.lean#L202) · [第 84 条 · 义务](行为规范003.lean#L731) · [85](北京市消防条例.lean#L213) · [第 86 条 · 乡镇和街道职责](条文补录701.lean#L1028) · [第 87 条 · 及时办理](条文补录1201.lean#L1807) · [第 88 条 · 数量下限](条文补录101.lean#L1635) · [第 89 条 · 直接禁止行为](条文补录1301.lean#L1248) · [第 90 条 · 单位及个人监督权核对](条文补录4001.lean#L71) · [第 91 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L605) · [92](北京市消防条例.lean#L13) · [93](北京市消防条例.lean#L30) · [94](北京市消防条例.lean#L56) · [95](北京市消防条例.lean#L84) · [96](北京市消防条例.lean#L101) · [97](北京市消防条例.lean#L131) · [98](北京市消防条例.lean#L153) · [99](北京市消防条例.lean#L174) · [100](北京市消防条例.lean#L196) · [第 101 条 · 义务](行为规范003.lean#L735) · [第 102 条 · 任一情形](条文补录002.lean#L498) · [第 103 条 · 单独分句中的选择办理](条文补录16401.lean#L263) · [第 104 条 · 施行日](条文补录002.lean#L515) |
| [北京市湿地保护条例](原文/北京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f) | 46 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L65) · [第 2 条 · 地域边界与适用事项比对](条文补录15005.lean#L26) · [第 3 条 · 乡镇和街道职责](条文补录701.lean#L1041) · [第 4 条 · 周期办理](条文补录1201.lean#L1820) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1038) · [第 6 条 · 直接负责事项](条文补录801.lean#L1181) · [第 7 条 · 两项措施逐项核对](条文补录10401.lean#L1627) · [第 8 条 · 鼓励事项](条文补录1501.lean#L1678) · [第 9 条 · 义务](行为规范003.lean#L742) · [第 10 条 · 规划方案核对](条文补录1401.lean#L780) · [第 11 条 · 条件义务](条文补录402.lean#L704) · [第 12 条 · 两项义务分句核对](条文补录4901.lean#L97) · [第 13 条 · 会同办理](条文补录1202.lean#L13) · [第 14 条 · 义务和禁令分句分别核对](条文补录15007.lean#L12) · [第 15 条 · 义务](行为规范003.lean#L746) · [第 16 条 · 列明手段与对应事项核对](条文补录9001.lean#L191) · [第 17 条 · 征求职责核对](条文补录2801.lean#L975) · [第 18 条 · 择一事由和适用性核对](条文补录7901.lean#L166) · [第 19 条 · 报批后单项程序核对](条文补录4501.lean#L129) · [第 20 条 · 义务](行为规范003.lean#L750) · [第 21 条 · 主语或事项与履行记录](条文补录14807.lean#L66) · [第 22 条 · 可选组织及规划](条文补录3101.lean#L698) · [第 23 条 · 明示承办与办理环节](条文补录6501.lean#L666) · [第 24 条 · 分项义务](条文补录302.lean#L688) · [第 25 条 · 规划方案核对](条文补录1401.lean#L793) · [第 26 条 · 主语或事项与履行记录](条文补录10701.lean#L843) · [第 27 条 · 分句条件义务](条文补录602.lean#L430) · [第 28 条 · 阶段义务](条文补录501.lean#L769) · [第 29 条 · 组织活动](条文补录1701.lean#L636) · [第 30 条 · 分句条件义务](条文补录602.lean#L443) · [第 31 条 · 禁止行为](条文补录002.lean#L528) · [第 32 条 · 义务](行为规范003.lean#L754) · [第 33 条 · 同一记录办理事项核对](条文补录6701.lean#L955) · [第 34 条 · 分句条件义务](条文补录602.lean#L456) · [第 35 条 · 义务](行为规范003.lean#L758) · [第 36 条 · 公示公开要求](条文补录2401.lean#L479) · [第 37 条 · 分句条件义务](条文补录602.lean#L469) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L650) · [39](北京市湿地保护条例.lean#L13) · [第 40 条 · 责令事项核对](条文补录2601.lean#L320) · [第 41 条 · 直接禁止行为](条文补录1301.lean#L1261) · [第 42 条 · 条件许可行为](条文补录901.lean#L1377) · [43](北京市湿地保护条例.lean#L30) · [第 44 条 · 适用语境与行使权利](条文补录13801.lean#L470) · [第 45 条 · 责任转致核对](条文补录3301.lean#L82) · [第 46 条 · 施行日](条文补录14201.lean#L1328) |
| [北京市烟花爆竹安全管理规定](原文/北京市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983) | 25 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L83) · [第 2 条 · 法律法规转致](条文补录1001.lean#L663) · [第 3 条 · 指定主体实际经办的核对](条文补录13901.lean#L724) · [第 4 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L155) · [第 5 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L176) · [第 6 条 · 适用语境与履行义务](条文补录13801.lean#L487) · [第 7 条 · 明示义务主体与共同条件](条文补录27201.lean#L93) · [第 8 条 · 义务](行为规范003.lean#L765) · [第 9 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L51) · [第 10 条 · 适用语境与履行义务](条文补录13801.lean#L504) · [第 11 条 · 行政区域与归属范围](条文补录31601.lean#L44) · [第 12 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L320) · [第 13 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L197) · [第 14 条 · 明示办理机关与程序步骤](条文补录29201.lean#L62) · [第 15 条 · 行政区域与归属范围](条文补录31601.lean#L62) · [第 16 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L351) · [第 17 条 · 分句条件禁止](条文补录602.lean#L482) · [第 18 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L124) · [第 19 条 · 分项义务](条文补录302.lean#L711) · [第 20 条 · 所引规范类别与依据范围](条文补录31701.lean#L129) · [21](北京市烟花爆竹安全管理规定.lean#L13) · [22](北京市烟花爆竹安全管理规定.lean#L49) · [第 23 条 · 刑事责任分支](条文补录1001.lean#L676) · [第 24 条 · 完整前件与适用依据分支](条文补录13201.lean#L385) · [第 25 条 · 施行日](条文补录14401.lean#L56) |
| [北京市燃气管理条例](原文/北京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4) | 72 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L911) · [第 2 条 · 地域和事项](条文补录302.lean#L732) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1057) · [第 4 条 · 直接负责事项](条文补录801.lean#L1196) · [第 5 条 · 并列义务](条文补录402.lean#L717) · [第 6 条 · 加强工作](条文补录1701.lean#L649) · [第 7 条 · 报批后单项程序核对](条文补录4501.lean#L142) · [第 8 条 · 规划方案核对](条文补录1401.lean#L806) · [第 9 条 · 规划方案核对](条文补录1401.lean#L819) · [第 10 条 · 征求职责核对](条文补录2801.lean#L988) · [第 11 条 · 条件义务](条文补录402.lean#L730) · [第 12 条 · 直接负责事项](条文补录801.lean#L1211) · [第 13 条 · 并列行为核对](条文补录2301.lean#L796) · [第 14 条 · 会同办理](条文补录1202.lean#L26) · [第 15 条 · 可选组织及规划](条文补录3101.lean#L712) · [16](北京市燃气管理条例.lean#L225) · [第 17 条 · 条件义务](条文补录402.lean#L743) · [第 18 条 · 义务](行为规范003.lean#L772) · [第 19 条 · 建立与健全事项](条文补录1601.lean#L1416) · [第 20 条 · 任一情形](条文补录002.lean#L549) · [第 21 条 · 义务](行为规范003.lean#L776) · [第 22 条 · 提前量](条文补录101.lean#L1647) · [第 23 条 · 按引导语核对前两项义务](条文补录16301.lean#L589) · [第 24 条 · 如实提供](条文补录1202.lean#L39) · [第 25 条 · 分句条件义务](条文补录602.lean#L495) · [第 26 条 · 分项义务](条文补录302.lean#L748) · [第 27 条 · 前件合读与履行义务](条文补录15302.lean#L497) · [第 28 条 · 并列行为核对](条文补录2301.lean#L810) · [第 29 条 · 条件义务](条文补录402.lean#L756) · [第 30 条 · 分项禁止](条文补录302.lean#L770) · [第 31 条 · 任一情形](条文补录002.lean#L565) · [第 32 条 · 分句条件义务](条文补录602.lean#L508) · [第 33 条 · 首项明确行为的履行义务](条文补录18401.lean#L300) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L750) · [第 35 条 · 义务与禁止](条文补录602.lean#L521) · [36](北京市燃气管理条例.lean#L255) · [第 37 条 · 义务](行为规范003.lean#L780) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L534) · [第 39 条 · 分句条件义务](条文补录602.lean#L547) · [第 40 条 · 立即办理](条文补录1202.lean#L52) · [第 41 条 · 义务](行为规范003.lean#L784) · [第 42 条 · 规定要求核对](条文补录1401.lean#L832) · [第 43 条 · 分工和事项分别核对](条文补录6801.lean#L235) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1429) · [第 45 条 · 条件义务](条文补录402.lean#L769) · [第 46 条 · 禁止](行为规范003.lean#L788) · [第 47 条 · 义务](行为规范003.lean#L792) · [第 48 条 · 阶段义务](条文补录501.lean#L782) · [第 49 条 · 义务](行为规范003.lean#L796) · [第 50 条 · 分句条件义务](条文补录602.lean#L560) · [第 51 条 · 立即办理](条文补录1202.lean#L65) · [第 52 条 · 分句条件义务](条文补录602.lean#L573) · [第 53 条 · 义务与禁止](条文补录602.lean#L586) · [第 54 条 · 会同办理](条文补录1202.lean#L78) · [55](北京市燃气管理条例.lean#L13) · [第 56 条 · 列举情形择一核对](条文补录4201.lean#L361) · [57](北京市燃气管理条例.lean#L36) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L682) · [59](北京市燃气管理条例.lean#L68) · [60](北京市燃气管理条例.lean#L85) · [61](北京市燃气管理条例.lean#L103) · [62](北京市燃气管理条例.lean#L120) · [63](北京市燃气管理条例.lean#L144) · [64](北京市燃气管理条例.lean#L167) · [65](北京市燃气管理条例.lean#L184) · [66](北京市燃气管理条例.lean#L201) · [第 67 条 · 明示承办与办理环节](条文补录6501.lean#L698) · [第 68 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L623) · [第 69 条 · 刑事责任分支](条文补录1001.lean#L689) · [第 70 条 · 加强工作力度核对](条文补录2801.lean#L1001) · [第 71 条 · 按引导语核对前两项的归属](条文补录16301.lean#L606) · [第 72 条 · 施行日](条文补录002.lean#L580) |
| [北京市物业管理条例](原文/北京市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07) | 104 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L926) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L191) · [第 3 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1190) · [第 4 条 · 支持事项](条文补录1501.lean#L1692) · [第 5 条 · 支持事项](条文补录1501.lean#L1706) · [第 6 条 · 清单职责适用](条文补录2001.lean#L335) · [第 7 条 · 义务](行为规范003.lean#L803) · [第 8 条 · 完整引文语境下的行使权利](条文补录17801.lean#L281) · [第 9 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L190) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L431) · [第 11 条 · 完整引文语境下的行使权利](条文补录17801.lean#L299) · [第 12 条 · 鼓励与支持事项](条文补录1501.lean#L1720) · [第 13 条 · 条件许可行为](条文补录901.lean#L1390) · [第 14 条 · 制度建立和完善分项核对](条文补录7201.lean#L926) · [第 15 条 · 直接禁止行为](条文补录1301.lean#L1274) · [第 16 条 · 事前履责分支核对](条文补录3701.lean#L852) · [第 17 条 · 前件和对应事项之事实前提](条文补录19501.lean#L314) · [第 18 条 · 义务限定核对·时间地点或场合](条文补录10001.lean#L348) · [第 19 条 · 数量上限](条文补录101.lean#L1666) · [第 20 条 · 日数余量](条文补录002.lean#L593) · [第 21 条 · 分句条件义务](条文补录602.lean#L599) · [第 22 条 · 办理管理主体](条文补录2201.lean#L805) · [第 23 条 · 直接禁止行为](条文补录1301.lean#L1287) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L971) · [第 25 条 · 两处明示条件及对应事项核对](条文补录12501.lean#L84) · [第 26 条 · 按引导语核对前两项的归属](条文补录16301.lean#L623) · [第 27 条 · 逐项权利核对](条文补录4301.lean#L140) · [第 28 条 · 分项义务](条文补录302.lean#L798) · [第 29 条 · 主体许可行为](条文补录901.lean#L1403) · [第 30 条 · 向字限定与同案行为核对](条文补录8101.lean#L416) · [第 31 条 · 公示公开要求](条文补录2401.lean#L492) · [32](北京市物业管理条例.lean#L236) · [第 33 条 · 义务履行逐份记录核对](条文补录9101.lean#L768) · [第 34 条 · 按项核对审议与决定事项](条文补录9301.lean#L709) · [第 35 条 · 分句条件义务](条文补录602.lean#L612) · [第 36 条 · 条件许可行为](条文补录901.lean#L1416) · [37](北京市物业管理条例.lean#L263) · [第 38 条 · 可选委托、授权及邀请](条文补录3101.lean#L726) · [第 39 条 · 全部条件](条文补录002.lean#L608) · [第 40 条 · 两项措施逐项核对](条文补录10401.lean#L1646) · [第 41 条 · 数量上限](条文补录101.lean#L1679) · [42](北京市物业管理条例.lean#L283) · [43](北京市物业管理条例.lean#L301) · [第 44 条 · 分项义务](条文补录302.lean#L823) · [第 45 条 · 日数余量](条文补录002.lean#L630) · [第 46 条 · 列举情形之一](条文补录302.lean#L851) · [第 47 条 · 条件下的两项义务](条文补录602.lean#L625) · [第 48 条 · 条件履责分支核对](条文补录3701.lean#L866) · [第 49 条 · 日数余量](条文补录002.lean#L647) · [第 50 条 · 日数余量](条文补录002.lean#L662) · [第 51 条 · 依法履行事项核对](条文补录5501.lean#L166) · [第 52 条 · 直接负责事项](条文补录801.lean#L1226) · [第 53 条 · 列举情形之一](条文补录302.lean#L870) · [第 54 条 · 公示公开要求](条文补录2401.lean#L505) · [55](北京市物业管理条例.lean#L327) · [第 56 条 · 前件和对应事项之事实前提](条文补录19501.lean#L332) · [第 57 条 · 日数余量](条文补录002.lean#L676) · [第 58 条 · 数量上限](条文补录101.lean#L1692) · [第 59 条 · 日数余量](条文补录002.lean#L691) · [第 60 条 · 制定编制主体](条文补录2201.lean#L818) · [第 61 条 · 两条可选路径核对](条文补录5301.lean#L67) · [第 62 条 · 正向行为及其限定核对](条文补录7601.lean#L1068) · [第 63 条 · 日数余量](条文补录002.lean#L704) · [第 64 条 · 工作措施与目标分列核对](条文补录10401.lean#L1665) · [第 65 条 · 按引导语核对前两项的归属](条文补录16301.lean#L640) · [第 66 条 · 日数余量](条文补录002.lean#L720) · [第 67 条 · 依指定依据办理](条文补录1202.lean#L91) · [第 68 条 · 义务](行为规范003.lean#L807) · [第 69 条 · 相邻行为分别核对可选行为与禁止](条文补录17701.lean#L192) · [第 70 条 · 条件义务](条文补录402.lean#L782) · [第 71 条 · 逐项履行核对](条文补录4301.lean#L156) · [第 72 条 · 义务](行为规范003.lean#L811) · [第 73 条 · 并列两项任务](条文补录1101.lean#L1612) · [第 74 条 · 条件义务](条文补录402.lean#L795) · [第 75 条 · 提前量](条文补录101.lean#L1703) · [76](北京市物业管理条例.lean#L350) · [第 77 条 · 数量上限](条文补录101.lean#L1715) · [第 78 条 · 前件合读与履行义务](条文补录15302.lean#L515) · [第 79 条 · 分句条件义务](条文补录602.lean#L638) · [第 80 条 · 分句条件义务](条文补录602.lean#L651) · [第 81 条 · 分句条件义务](条文补录602.lean#L664) · [第 82 条 · 条件履责分支核对](条文补录3701.lean#L880) · [第 83 条 · 条件义务](条文补录402.lean#L808) · [第 84 条 · 条件义务](条文补录402.lean#L821) · [第 85 条 · 同案履行及禁止核对](条文补录6001.lean#L490) · [第 86 条 · 按引导语核对前两项的归属](条文补录16301.lean#L657) · [第 87 条 · 及时办理](条文补录1202.lean#L104) · [第 88 条 · 分句明示条件·完整前件与适用依据分支](条文补录16101.lean#L419) · [第 89 条 · 及时办理](条文补录1202.lean#L117) · [90](北京市物业管理条例.lean#L13) · [91](北京市物业管理条例.lean#L30) · [92](北京市物业管理条例.lean#L47) · [93](北京市物业管理条例.lean#L64) · [94](北京市物业管理条例.lean#L81) · [95](北京市物业管理条例.lean#L98) · [第 96 条 · 责令改正事项核对](条文补录8901.lean#L161) · [97](北京市物业管理条例.lean#L115) · [98](北京市物业管理条例.lean#L132) · [99](北京市物业管理条例.lean#L202) · [100](北京市物业管理条例.lean#L219) · [第 101 条 · 转引依据与办理记录](条文补录13501.lean#L170) · [第 102 条 · 刑事责任分支](条文补录1001.lean#L702) · [第 103 条 · 义务](行为规范003.lean#L815) · [第 104 条 · 施行日](条文补录14201.lean#L1342) |
| [北京市献血条例](原文/北京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74) | 49 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L101) · [第 2 条 · 地域和事项](条文补录302.lean#L888) · [第 3 条 · 制度运行与推行核对](条文补录7201.lean#L941) · [第 4 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1209) · [第 5 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1228) · [第 6 条 · 政策表述与事项](条文补录1901.lean#L1959) · [第 7 条 · 如实提供](条文补录1202.lean#L130) · [第 8 条 · 加强工作](条文补录1701.lean#L662) · [第 9 条 · 直接负责事项](条文补录801.lean#L1241) · [第 10 条 · 明列依据与办理记录核对](条文补录7401.lean#L446) · [第 11 条 · 指定主体实际经办的核对](条文补录13901.lean#L741) · [第 14 条 · 表彰奖励适用对象核对](条文补录4801.lean#L207) · [第 15 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L218) · [第 16 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L72) · [第 17 条 · 义务](行为规范003.lean#L822) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L533) · [第 19 条 · 指定事件之后的办理记录](条文补录13601.lean#L138) · [第 20 条 · 明确转引的办理依据及事项](条文补录21601.lean#L74) · [第 22 条 · 鼓励事项](条文补录1501.lean#L1734) · [23](北京市献血条例.lean#L11) · [第 24 条 · 鼓励事项](条文补录1501.lean#L1748) · [第 25 条 · 结合情形核对](条文补录2701.lean#L597) · [第 27 条 · 义务](行为规范003.lean#L826) · [第 28 条 · 明示途径核对](条文补录2701.lean#L610) · [29](北京市献血条例.lean#L28) · [30](北京市献血条例.lean#L47) · [第 31 条 · 义务](行为规范003.lean#L830) · [第 32 条 · 整句前提与选择办理](条文补录27101.lean#L28) · [第 33 条 · 义务](行为规范003.lean#L834) · [第 34 条 · 义务](行为规范003.lean#L838) · [第 35 条 · 事项与原文指定办理方](条文补录18801.lean#L317) · [第 36 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L239) · [第 38 条 · 地方分句中的行为和依据核对](条文补录31201.lean#L93) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L551) · [第 40 条 · 义务](行为规范003.lean#L842) · [第 41 条 · 并列三项任务](条文补录1101.lean#L1625) · [第 42 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L260) · [第 43 条 · 并列义务](条文补录402.lean#L834) · [第 44 条 · 鼓励事项](条文补录1501.lean#L1762) · [第 46 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L382) · [第 47 条 · 罚款上限](条文补录101.lean#L1728) · [第 48 条 · 明确要求的前件与履行记录](条文补录17201.lean#L175) · [第 49 条 · 施行日](条文补录002.lean#L733) |
| [北京市生态涵养区生态保护和绿色发展条例](原文/北京市生态涵养区生态保护和绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a) | 55 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L300) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L347) · [第 3 条 · 适用语境与履行义务](条文补录13801.lean#L521) · [第 4 条 · 多项原则分项复核](条文补录5901.lean#L341) · [第 5 条 · 加强工作](条文补录1701.lean#L675) · [第 6 条 · 直接负责事项](条文补录801.lean#L1256) · [第 7 条 · 并列两项任务](条文补录1101.lean#L1638) · [第 8 条 · 义务](行为规范003.lean#L849) · [第 9 条 · 主体权利行使](条文补录901.lean#L1429) · [第 10 条 · 会同办理](条文补录1202.lean#L143) · [第 11 条 · 制度运行与推行核对](条文补录7201.lean#L956) · [第 12 条 · 许可条件与完整事项](条文补录2101.lean#L1039) · [第 13 条 · 义务](行为规范003.lean#L853) · [第 14 条 · 单类引用要求核对](条文补录5201.lean#L777) · [第 15 条 · 另有规定转致核对](条文补录3301.lean#L96) · [第 16 条 · 前件合读与履行义务](条文补录15302.lean#L569) · [第 17 条 · 义务](行为规范003.lean#L857) · [第 18 条 · 会同职责核对](条文补录2801.lean#L1014) · [第 19 条 · 依明示要求办理](条文补录1801.lean#L662) · [第 20 条 · 义务](行为规范003.lean#L861) · [第 21 条 · 义务](行为规范003.lean#L865) · [第 22 条 · 明示途径核对](条文补录2701.lean#L623) · [第 23 条 · 地方机关的辖区与机构类别](条文补录31401.lean#L89) · [第 24 条 · 主体许可行为](条文补录901.lean#L1442) · [第 25 条 · 义务](行为规范003.lean#L869) · [第 26 条 · 义务](行为规范003.lean#L873) · [第 27 条 · 推动职责核对](条文补录2801.lean#L1027) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L675) · [第 29 条 · 义务](行为规范003.lean#L877) · [第 30 条 · 并列两项任务](条文补录1101.lean#L1651) · [第 31 条 · 主语或事项与履行记录](条文补录10701.lean#L861) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L1472) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L688) · [第 34 条 · 工作措施与目标分列核对](条文补录10401.lean#L1684) · [第 35 条 · 并列五项任务](条文补录1101.lean#L1664) · [第 36 条 · 健全或完善事项](条文补录1601.lean#L1442) · [第 37 条 · 义务](行为规范003.lean#L881) · [第 38 条 · 明示依据与义务适用事项](条文补录25501.lean#L73) · [第 39 条 · 完整引文语境下的履行义务](条文补录17801.lean#L317) · [第 40 条 · 行动优先性核对](条文补录2501.lean#L650) · [第 41 条 · 义务](行为规范003.lean#L885) · [第 42 条 · 义务](行为规范003.lean#L889) · [第 43 条 · 制度建设动作核对](条文补录7201.lean#L971) · [第 44 条 · 实际情况和需要核对](条文补录7401.lean#L461) · [第 45 条 · 义务](行为规范003.lean#L893) · [第 46 条 · 列明手段与对应事项核对](条文补录9001.lean#L206) · [第 47 条 · 义务](行为规范003.lean#L897) · [第 48 条 · 义务](行为规范003.lean#L901) · [第 49 条 · 许可条件与完整事项](条文补录2101.lean#L1052) · [第 50 条 · 义务履行逐份记录核对](条文补录9101.lean#L786) · [第 51 条 · 应为事项正反记录核对](条文补录9701.lean#L1492) · [第 52 条 · 赔偿和致损归属核对](条文补录13701.lean#L947) · [53](北京市生态涵养区生态保护和绿色发展条例.lean#L11) · [第 54 条 · 按引导语核对前两项的归属](条文补录16301.lean#L674) · [第 55 条 · 施行日](条文补录002.lean#L746) |
| [北京市生活垃圾管理条例](原文/北京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657) | 79 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L941) · [第 2 条 · 地域边界与适用事项比对](条文补录14819.lean#L11) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L356) · [第 4 条 · 层级职责核对](条文补录4701.lean#L493) · [第 5 条 · 遵照依据核对](条文补录2701.lean#L636) · [第 6 条 · 规定要求核对](条文补录1401.lean#L845) · [第 7 条 · 依明示要求办理](条文补录1801.lean#L701) · [第 8 条 · 行动与明示依据核对](条文补录2501.lean#L663) · [第 9 条 · 鼓励事项](条文补录1501.lean#L1776) · [第 10 条 · 并列两项任务](条文补录1101.lean#L1677) · [第 11 条 · 奖励适用对象核对](条文补录4801.lean#L222) · [第 12 条 · 义务](行为规范003.lean#L908) · [第 13 条 · 义务](行为规范003.lean#L912) · [第 14 条 · 数量下限](条文补录101.lean#L1742) · [第 15 条 · 阶段义务](条文补录501.lean#L795) · [第 16 条 · 会同办理](条文补录1202.lean#L156) · [第 18 条 · 规划方案核对](条文补录1401.lean#L858) · [第 19 条 · 阶段义务](条文补录501.lean#L808) · [第 20 条 · 义务](行为规范003.lean#L916) · [第 21 条 · 分句条件义务](条文补录602.lean#L677) · [第 22 条 · 禁止](行为规范003.lean#L920) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L690) · [第 24 条 · 条件义务](条文补录402.lean#L847) · [第 25 条 · 义务](行为规范003.lean#L924) · [第 26 条 · 直接禁止行为](条文补录1301.lean#L1300) · [第 27 条 · 政策表述与事项](条文补录1902.lean#L13) · [第 28 条 · 会同机构与办理环节](条文补录7501.lean#L221) · [第 29 条 · 并列四项任务](条文补录1101.lean#L1690) · [第 30 条 · 义务](行为规范003.lean#L928) · [第 31 条 · 会同办理](条文补录1202.lean#L169) · [第 32 条 · 许可条件与方式](条文补录2101.lean#L1065) · [第 33 条 · 会同办理](条文补录1202.lean#L182) · [第 34 条 · 按项核对办理要求](条文补录9301.lean#L726) · [第 35 条 · 办理管理主体](条文补录2201.lean#L831) · [第 36 条 · 分项义务](条文补录302.lean#L904) · [第 37 条 · 并列义务](条文补录402.lean#L860) · [第 38 条 · 及时办理](条文补录1202.lean#L195) · [第 39 条 · 公示公开要求](条文补录2401.lean#L518) · [第 40 条 · 行动合法性核对](条文补录2501.lean#L676) · [第 41 条 · 义务与禁止](条文补录602.lean#L703) · [第 42 条 · 义务](行为规范003.lean#L932) · [第 43 条 · 正向行为及其限定核对](条文补录7601.lean#L1084) · [第 44 条 · 正向行为及其限定核对](条文补录7601.lean#L1100) · [第 45 条 · 分项义务](条文补录302.lean#L928) · [第 46 条 · 条件义务](条文补录402.lean#L873) · [第 47 条 · 义务](行为规范003.lean#L936) · [第 48 条 · 依指定依据办理](条文补录1202.lean#L208) · [第 49 条 · 条件义务](条文补录402.lean#L886) · [第 50 条 · 可选组织及规划](条文补录3101.lean#L740) · [第 51 条 · 分句条件义务](条文补录602.lean#L716) · [第 52 条 · 分项义务](条文补录302.lean#L948) · [第 53 条 · 义务](行为规范003.lean#L940) · [第 54 条 · 义务](行为规范003.lean#L944) · [第 55 条 · 并列义务](条文补录402.lean#L899) · [第 56 条 · 会同办理](条文补录1202.lean#L221) · [第 57 条 · 义务](行为规范003.lean#L948) · [第 58 条 · 义务](行为规范003.lean#L952) · [第 59 条 · 义务](行为规范003.lean#L956) · [第 60 条 · 义务履行逐份记录核对](条文补录9101.lean#L804) · [第 61 条 · 制度运行与推行核对](条文补录7201.lean#L986) · [第 62 条 · 政策表述与事项](条文补录1902.lean#L27) · [第 63 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L436) · [第 64 条 · 刑事责任分支](条文补录1001.lean#L715) · [第 65 条 · 同版引款前件](条文补录10201.lean#L138) · [66](北京市生活垃圾管理条例.lean#L13) · [67](北京市生活垃圾管理条例.lean#L44) · [68](北京市生活垃圾管理条例.lean#L66) · [69](北京市生活垃圾管理条例.lean#L90) · [70](北京市生活垃圾管理条例.lean#L113) · [71](北京市生活垃圾管理条例.lean#L136) · [72](北京市生活垃圾管理条例.lean#L164) · [73](北京市生活垃圾管理条例.lean#L181) · [74](北京市生活垃圾管理条例.lean#L198) · [75](北京市生活垃圾管理条例.lean#L222) · [第 76 条 · 完整前件与指定办理分支](条文补录13201.lean#L402) · [第 77 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L641) · [第 78 条 · 首项核对列明范围](条文补录17501.lean#L348) · [第 79 条 · 施行日](条文补录14201.lean#L1356) |
| [北京市生活饮用水卫生监督管理条例](原文/北京市生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5) | 28 | [第 1 条 · 并列立法目的分项核对](条文补录7101.lean#L956) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L306) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L371) · [第 4 条 · 并列义务](条文补录402.lean#L912) · [第 5 条 · 单位及个人监督权核对](条文补录4001.lean#L86) · [第 6 条 · 前件合读与履行义务](条文补录15302.lean#L587) · [第 7 条 · 同一事项的主体范围与禁止行为](条文补录23501.lean#L96) · [8](北京市生活饮用水卫生监督管理条例.lean#L11) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L758) · [第 11 条 · 义务](行为规范003.lean#L963) · [第 12 条 · 指定主体实际经办的核对](条文补录13901.lean#L775) · [第 13 条 · 义务](行为规范003.lean#L967) · [第 14 条 · 整句前提与履行义务](条文补录27101.lean#L45) · [第 15 条 · 直接负责事项](条文补录801.lean#L1271) · [第 16 条 · 直接禁止行为](条文补录1301.lean#L1313) · [第 18 条 · 应为事项正反记录核对](条文补录9701.lean#L1512) · [第 19 条 · 单独分句中的履行义务](条文补录16401.lean#L281) · [第 20 条 · 任一情形](条文补录002.lean#L759) · [第 21 条 · 任一情形](条文补录002.lean#L776) · [第 22 条 · 罚款区间](条文补录002.lean#L793) · [第 23 条 · 条件与规范方向核对](条文补录7001.lean#L251) · [第 24 条 · 刑事责任分支](条文补录1001.lean#L728) · [第 25 条 · 刑事责任分支](条文补录1001.lean#L741) · [第 26 条 · 按参照援引核对办理](条文补录9401.lean#L354) · [第 28 条 · 施行日](条文补录14201.lean#L1370) |
| [北京市知识产权保护条例](原文/北京市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e) | 57 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L971) · [第 2 条 · 地域和事项](条文补录302.lean#L972) · [第 3 条 · 列举事项的分项归属](条文补录12801.lean#L148) · [第 4 条 · 政策表述与事项](条文补录1902.lean#L41) · [第 5 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1076) · [第 6 条 · 加强工作](条文补录1701.lean#L688) · [第 7 条 · 职责分工事项](条文补录801.lean#L1286) · [第 8 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1095) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1247) · [第 10 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1114) · [第 11 条 · 表彰奖励适用对象核对](条文补录4801.lean#L237) · [第 12 条 · 健全或完善事项](条文补录1601.lean#L1455) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L658) · [第 14 条 · 列明手段与对应事项核对](条文补录9001.lean#L221) · [第 15 条 · 加强工作](条文补录1701.lean#L701) · [第 16 条 · 并列两项任务](条文补录1101.lean#L1703) · [第 17 条 · 义务](行为规范003.lean#L974) · [第 18 条 · 义务](行为规范003.lean#L978) · [第 19 条 · 义务](行为规范003.lean#L982) · [第 20 条 · 工作措施与目标分列核对](条文补录10401.lean#L1703) · [第 21 条 · 条件义务](条文补录402.lean#L925) · [第 22 条 · 主体权利行使](条文补录901.lean#L1455) · [第 23 条 · 健全或完善事项](条文补录1601.lean#L1468) · [第 24 条 · 明示主体的整句履行义务](条文补录14901.lean#L317) · [第 25 条 · 制度建设动作核对](条文补录7201.lean#L1001) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1790) · [第 27 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1266) · [第 28 条 · 逐项履行和适用性核对](条文补录7901.lean#L183) · [第 29 条 · 选项和义务分句分别核对](条文补录10301.lean#L300) · [第 30 条 · 行动合法性核对](条文补录2501.lean#L689) · [第 31 条 · 政策表述与事项](条文补录1902.lean#L55) · [第 32 条 · 制定文件](条文补录1601.lean#L1481) · [第 33 条 · 并列公开核对](条文补录2301.lean#L824) · [第 34 条 · 条件授权分支核对](条文补录3701.lean#L894) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1716) · [第 36 条 · 政策表述与事项](条文补录1902.lean#L69) · [第 37 条 · 政策表述与事项](条文补录1902.lean#L83) · [第 38 条 · 会同机构与办理环节](条文补录7501.lean#L236) · [第 39 条 · 会同办理义务核对](条文补录4401.lean#L140) · [第 40 条 · 政策表述与事项](条文补录1902.lean#L97) · [第 41 条 · 政策表述与事项](条文补录1902.lean#L111) · [第 42 条 · 工作措施与目标分列核对](条文补录10401.lean#L1722) · [第 43 条 · 政策表述与事项](条文补录1902.lean#L125) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1494) · [第 45 条 · 鼓励事项](条文补录1501.lean#L1804) · [第 46 条 · 义务](行为规范003.lean#L986) · [第 47 条 · 鼓励事项](条文补录1501.lean#L1818) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L139) · [第 49 条 · 主体许可行为](条文补录901.lean#L1468) · [第 50 条 · 主体许可行为](条文补录901.lean#L1481) · [第 51 条 · 鼓励事项](条文补录1501.lean#L1832) · [第 52 条 · 两条可选路径核对](条文补录5301.lean#L81) · [第 53 条 · 政策表述与事项](条文补录1902.lean#L153) · [54](北京市知识产权保护条例.lean#L13) · [55](北京市知识产权保护条例.lean#L35) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L754) · [第 57 条 · 施行日](条文补录14201.lean#L1384) |
| [北京市矿产资源管理条例](原文/北京市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85) | 37 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L173) · [第 2 条 · 法律行政法规转致](条文补录1001.lean#L767) · [第 3 条 · 直接禁止行为](条文补录14818.lean#L26) · [第 4 条 · 规定要求核对](条文补录1401.lean#L871) · [第 5 条 · 分工和明示地域核对](条文补录6801.lean#L250) · [第 6 条 · 同一记录办理事项核对](条文补录6701.lean#L987) · [第 7 条 · 行动合法性核对](条文补录2501.lean#L702) · [第 8 条 · 必经手续要求](条文补录3501.lean#L83) · [第 9 条 · 直接禁止行为](条文补录14818.lean#L39) · [第 10 条 · 日数余量](条文补录002.lean#L806) · [第 11 条 · 登记备案要求](条文补录2401.lean#L531) · [第 12 条 · 义务](行为规范003.lean#L993) · [第 13 条 · 按明文援引核对办理](条文补录9401.lean#L373) · [第 14 条 · 并列行为核对](条文补录2301.lean#L838) · [第 16 条 · 清单义务适用](条文补录2001.lean#L349) · [第 17 条 · 日数余量](条文补录002.lean#L820) · [18](北京市矿产资源管理条例.lean#L11) · [第 20 条 · 直接禁止行为](条文补录1301.lean#L1326) · [第 21 条 · 同一记录办理事项核对](条文补录6701.lean#L1003) · [第 22 条 · 依指定依据办理](条文补录1202.lean#L234) · [第 23 条 · 及时办理](条文补录1202.lean#L247) · [第 24 条 · 行动与明示依据核对](条文补录2501.lean#L715) · [第 25 条 · 条件义务](条文补录402.lean#L938) · [第 26 条 · 日数余量](条文补录002.lean#L834) · [第 27 条 · 同一记录办理事项核对](条文补录6701.lean#L1019) · [第 28 条 · 对字限定与同案行为核对](条文补录8101.lean#L431) · [第 29 条 · 协助职责核对](条文补录2801.lean#L1040) · [第 30 条 · 义务](行为规范003.lean#L997) · [第 31 条 · 制定编制主体](条文补录2201.lean#L844) · [第 32 条 · 罚款区间](条文补录002.lean#L852) · [第 33 条 · 罚款区间](条文补录002.lean#L875) · [第 34 条 · 罚款区间](条文补录002.lean#L888) · [第 35 条 · 刑事责任分支](条文补录1001.lean#L780) · [第 36 条 · 追责前提及认定核对](条文补录13701.lean#L965) · [第 37 条 · 施行日](条文补录14201.lean#L1398) |
| [北京市禁止赌博条例](原文/北京市禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3) | 19 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L80) · [第 2 条 · 完整前件与适用依据分支](条文补录13201.lean#L419) · [第 3 条 · 单项禁止记录核对](条文补录14802.lean#L12) · [第 4 条 · 单独分句中的履行义务](条文补录16401.lean#L299) · [第 5 条 · 分句前提与独立义务核查](条文补录19701.lean#L79) · [第 6 条 · 分句前提与独立义务核查](条文补录19701.lean#L96) · [第 7 条 · 分句前提与独立义务核查](条文补录19701.lean#L113) · [8](北京市禁止赌博条例.lean#L11) · [第 9 条 · 适用语境与行使权利](条文补录13801.lean#L538) · [第 10 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L215) · [第 11 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L232) · [第 12 条 · 罚款上限](条文补录101.lean#L1753) · [第 13 条 · 罚款上限](条文补录101.lean#L1764) · [第 14 条 · 刑事责任分支](条文补录1001.lean#L793) · [第 16 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L453) · [第 17 条 · 条件下的义务与禁止](条文补录602.lean#L729) · [第 18 条 · 明列经办方与办理记录](条文补录12401.lean#L162) · [第 19 条 · 施行日](条文补录14201.lean#L1412) |
| [北京市禁毒条例](原文/北京市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6) | 50 | [第 1 条 · 立法目的中相邻的多项目标](条文补录23701.lean#L83) · [第 2 条 · 地域和事项](条文补录302.lean#L988) · [第 4 条 · 纳入或列入事项](条文补录1601.lean#L1507) · [第 5 条 · 事项与原文指定办理方](条文补录18801.lean#L334) · [第 6 条 · 同一办理主体的机构身份与职责记录](条文补录17601.lean#L10) · [第 7 条 · 村居委员会职责](条文补录701.lean#L1054) · [第 8 条 · 义务](行为规范003.lean#L1004) · [第 10 条 · 明示途径核对](条文补录2701.lean#L649) · [第 11 条 · 加强工作力度核对](条文补录2801.lean#L1053) · [第 12 条 · 义务](行为规范003.lean#L1008) · [第 13 条 · 义务](行为规范003.lean#L1012) · [第 14 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1133) · [第 15 条 · 公示公开要求](条文补录2401.lean#L544) · [第 16 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L281) · [第 17 条 · 首项明确行为的履行义务](条文补录18401.lean#L317) · [第 19 条 · 明示义务与依据的逐项核对](条文补录29501.lean#L114) · [第 20 条 · 本地事项的依据条件与匹配结果](条文补录31301.lean#L61) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L605) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L623) · [第 23 条 · 首项明确行为的履行义务](条文补录18401.lean#L334) · [第 24 条 · 首项明确行为的履行义务](条文补录18401.lean#L351) · [第 25 条 · 完整引文语境下的履行义务](条文补录17801.lean#L335) · [第 26 条 · 所引规范类别与依据范围](条文补录31701.lean#L144) · [第 27 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L113) · [第 28 条 · 并列两项任务](条文补录1101.lean#L1729) · [第 29 条 · 义务](行为规范003.lean#L1016) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L193) · [第 31 条 · 工作日数余量](条文补录002.lean#L901) · [第 32 条 · 明确要求的前件与履行记录](条文补录17201.lean#L211) · [第 33 条 · 义务](行为规范003.lean#L1020) · [第 34 条 · 同一办理主体的机构身份与应办事项记录](条文补录17601.lean#L28) · [第 35 条 · 单独分句中的履行义务](条文补录16401.lean#L317) · [第 36 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1152) · [第 37 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1171) · [第 38 条 · 政策表述与事项](条文补录1902.lean#L167) · [第 39 条 · 首项明确行为的履行义务](条文补录18401.lean#L368) · [第 40 条 · 加强工作](条文补录1701.lean#L714) · [第 41 条 · 同一主体整组行为的选择办理](条文补录17001.lean#L130) · [第 42 条 · 明示程序对象和机关层级范围](条文补录30101.lean#L25) · [第 43 条 · 明示禁止分句的触发与排除](条文补录30201.lean#L147) · [第 44 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L30) · [45](北京市禁毒条例.lean#L13) · [46](北京市禁毒条例.lean#L36) · [第 47 条 · 同一地方版本的明示违款条件](条文补录29101.lean#L48) · [48](北京市禁毒条例.lean#L53) · [49](北京市禁毒条例.lean#L70) · [第 50 条 · 施行日](条文补录14401.lean#L70) |
| [北京市种子条例](原文/北京市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173) | 56 | [第 1 条 · 首条整组目的和明示背景核对](条文补录15002.lean#L11) · [第 2 条 · 转引依据与办理记录](条文补录15004.lean#L10) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1741) · [第 4 条 · 加强工作](条文补录1701.lean#L727) · [第 5 条 · 授权范围和办理记录](条文补录10901.lean#L318) · [第 6 条 · 制度建设动作核对](条文补录7201.lean#L1016) · [第 7 条 · 表彰和奖励适用对象核对](条文补录4801.lean#L252) · [第 8 条 · 加强工作力度核对](条文补录2801.lean#L1066) · [第 9 条 · 主体权利行使](条文补录901.lean#L1494) · [第 10 条 · 主语或事项与履行记录](条文补录10701.lean#L879) · [第 11 条 · 会同办理](条文补录1202.lean#L260) · [第 12 条 · 禁止](行为规范003.lean#L1027) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1742) · [第 14 条 · 明列依据与可选行为核对](条文补录7401.lean#L476) · [第 15 条 · 直接负责事项](条文补录801.lean#L1301) · [第 16 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L147) · [第 17 条 · 分句条件义务](条文补录602.lean#L742) · [第 19 条 · 鼓励事项](条文补录1501.lean#L1846) · [第 22 条 · 会同办理](条文补录1202.lean#L273) · [第 23 条 · 条件权利行使](条文补录901.lean#L1507) · [第 24 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L79) · [第 25 条 · 鼓励与支持事项](条文补录1501.lean#L1860) · [第 26 条 · 阶段义务](条文补录501.lean#L821) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L286) · [第 28 条 · 适用语境与履行义务](条文补录13801.lean#L555) · [第 29 条 · 报告报送要求](条文补录14805.lean#L11) · [第 30 条 · 任一情形](条文补录002.lean#L915) · [第 31 条 · 按引导语核对前两项的归属](条文补录16301.lean#L691) · [第 32 条 · 条件履责分支核对](条文补录3701.lean#L908) · [第 33 条 · 规定要求核对](条文补录1401.lean#L884) · [第 34 条 · 条件义务](条文补录402.lean#L951) · [第 35 条 · 规定要求核对](条文补录1401.lean#L897) · [第 36 条 · 义务](行为规范003.lean#L1031) · [第 37 条 · 地方治理明确措施的记录](条文补录21101.lean#L411) · [第 38 条 · 依明示要求办理](条文补录1801.lean#L714) · [第 39 条 · 制度或文件的并列阶段要求](条文补录31501.lean#L97) · [第 40 条 · 与字限定与同案行为核对](条文补录8101.lean#L446) · [第 41 条 · 义务](行为规范003.lean#L1035) · [第 42 条 · 义务](行为规范003.lean#L1039) · [第 43 条 · 可选办理方式](条文补录3101.lean#L754) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L181) · [第 45 条 · 制度建立和完善分项核对](条文补录7201.lean#L1031) · [第 46 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1190) · [第 47 条 · 制度建立和完善分项核对](条文补录7201.lean#L1046) · [第 48 条 · 会同办理](条文补录1202.lean#L299) · [第 49 条 · 义务](行为规范003.lean#L1043) · [第 50 条 · 政策表述与事项](条文补录1902.lean#L195) · [51](北京市种子条例.lean#L13) · [第 52 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L659) · [53](北京市种子条例.lean#L30) · [第 54 条 · 主体许可行为](条文补录901.lean#L1520) · [第 56 条 · 施行日](条文补录14201.lean#L1429) |
| [北京市科学技术普及条例](原文/北京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c) | 43 | [第 1 条 · 首条整组目的和明示背景核对](条文补录14971.lean#L191) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L30) · [第 3 条 · 地域和事项](条文补录302.lean#L1004) · [第 4 条 · 应为事项正反记录核对](条文补录9701.lean#L1532) · [第 5 条 · 直接禁止行为](条文补录1301.lean#L1339) · [第 6 条 · 并列三项任务](条文补录1101.lean#L1755) · [7](北京市科学技术普及条例.lean#L11) · [第 8 条 · 特定人义务与承担记录](条文补录21401.lean#L94) · [第 9 条 · 加强工作](条文补录1701.lean#L740) · [10](北京市科学技术普及条例.lean#L28) · [第 11 条 · 分工和明示地域核对](条文补录6801.lean#L265) · [第 12 条 · 义务](行为规范003.lean#L1050) · [第 13 条 · 组织活动](条文补录1701.lean#L753) · [第 14 条 · 结合特定情况办理](条文补录1801.lean#L727) · [第 15 条 · 义务](行为规范003.lean#L1054) · [第 16 条 · 义务](行为规范003.lean#L1058) · [第 17 条 · 遵照依据核对](条文补录2701.lean#L662) · [第 18 条 · 义务履行逐份记录核对](条文补录9101.lean#L822) · [第 19 条 · 结合特定情况办理](条文补录1801.lean#L740) · [第 20 条 · 根据实际情况办理](条文补录1801.lean#L753) · [第 23 条 · 办理程度核对](条文补录2501.lean#L728) · [第 24 条 · 直接禁止行为](条文补录1301.lean#L1352) · [第 25 条 · 列明范围的单向归入](条文补录19401.lean#L100) · [第 26 条 · 逐项权利核对](条文补录4301.lean#L172) · [第 27 条 · 分项义务](条文补录302.lean#L1020) · [第 28 条 · 受保护事项及适用前提](条文补录23201.lean#L113) · [第 29 条 · 正向行为及其限定核对](条文补录7601.lean#L1116) · [第 30 条 · 明确要求的办理场合与履行记录](条文补录17201.lean#L229) · [第 31 条 · 同案两步履行核对](条文补录6001.lean#L505) · [第 32 条 · 可选组织及规划](条文补录3101.lean#L768) · [第 33 条 · 可选办理方式](条文补录3101.lean#L782) · [第 34 条 · 义务](行为规范003.lean#L1062) · [第 35 条 · 义务](行为规范003.lean#L1066) · [第 36 条 · 义务](行为规范003.lean#L1070) · [第 37 条 · 同一事项的多项并列要求](条文补录31901.lean#L38) · [第 38 条 · 刑事责任分支](条文补录1001.lean#L806) · [第 39 条 · 责令事项核对](条文补录2601.lean#L334) · [第 40 条 · 刑事责任分支](条文补录1001.lean#L819) · [第 41 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L677) · [第 42 条 · 明示承办与办理环节](条文补录6501.lean#L714) · [第 43 条 · 施行日](条文补录14201.lean#L1443) |
| [北京市突发公共卫生事件应急条例](原文/北京市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830) | 62 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L986) · [第 2 条 · 地域和事项](条文补录302.lean#L1039) · [第 3 条 · 前件合读与履行义务](条文补录15302.lean#L641) · [第 4 条 · 地方治理明确措施的记录](条文补录21101.lean#L430) · [第 5 条 · 并列三项任务](条文补录1101.lean#L1768) · [第 6 条 · 依指定依据办理](条文补录1202.lean#L312) · [第 7 条 · 前件合读与履行义务](条文补录15302.lean#L659) · [第 8 条 · 单独分句中的选择办理](条文补录16401.lean#L335) · [第 9 条 · 地方治理明确措施的记录](条文补录21101.lean#L449) · [第 10 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1285) · [第 11 条 · 首项明确行为的履行义务](条文补录18401.lean#L385) · [12](北京市突发公共卫生事件应急条例.lean#L11) · [第 13 条 · 遵照依据核对](条文补录2701.lean#L675) · [第 14 条 · 制定文件](条文补录1601.lean#L1520) · [第 15 条 · 按属地及机关层级核对义务主体](条文补录25301.lean#L413) · [第 16 条 · 列举首项与共同条件之按项核对办理要求](条文补录18701.lean#L54) · [第 18 条 · 明示公职主体的承办范围](条文补录23601.lean#L10) · [第 19 条 · 前件合读与履行义务](条文补录15302.lean#L677) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L209) · [第 21 条 · 义务](行为规范003.lean#L1077) · [第 22 条 · 会同办理](条文补录1202.lean#L325) · [第 23 条 · 义务](行为规范003.lean#L1081) · [第 24 条 · 直接负责事项](条文补录801.lean#L1316) · [第 25 条 · 条件义务](条文补录402.lean#L964) · [第 26 条 · 分句条件义务](条文补录602.lean#L755) · [第 27 条 · 主体权利行使](条文补录901.lean#L1533) · [第 28 条 · 立即办理](条文补录1202.lean#L338) · [第 29 条 · 并列行为核对](条文补录2301.lean#L852) · [第 30 条 · 明示义务主体与共同条件](条文补录27201.lean#L114) · [第 31 条 · 按并列称谓核对人员和机关范围](条文补录30301.lean#L302) · [第 32 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L164) · [第 33 条 · 地方治理明确措施的记录](条文补录21101.lean#L468) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L766) · [第 35 条 · 前件合读与履行义务](条文补录15302.lean#L695) · [第 36 条 · 鼓励事项](条文补录1501.lean#L1874) · [第 37 条 · 机构身份与职责记录](条文补录13401.lean#L118) · [第 38 条 · 指定主体实际经办的核对](条文补录13901.lean#L792) · [第 39 条 · 分项义务](条文补录302.lean#L1057) · [第 40 条 · 首项核对列明工作](条文补录17501.lean#L369) · [第 41 条 · 明示义务主体与共同条件](条文补录27201.lean#L135) · [第 42 条 · 按引导语核对前两项义务](条文补录16301.lean#L708) · [第 43 条 · 首项核对列明工作](条文补录17501.lean#L390) · [第 44 条 · 前件合读与履行义务](条文补录15302.lean#L713) · [第 45 条 · 首项明确行为的履行义务](条文补录18401.lean#L402) · [第 46 条 · 明示办理依据核对](条文补录6301.lean#L234) · [第 47 条 · 加强工作力度核对](条文补录2801.lean#L1079) · [第 48 条 · 前件合读与履行义务](条文补录15302.lean#L731) · [第 49 条 · 条件义务](条文补录402.lean#L977) · [第 50 条 · 主体权利行使](条文补录901.lean#L1546) · [第 51 条 · 建立或设立事项](条文补录1601.lean#L1533) · [第 52 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1304) · [第 53 条 · 鼓励事项](条文补录1501.lean#L1888) · [第 54 条 · 应为事项正反记录核对](条文补录9701.lean#L1552) · [第 55 条 · 加强工作](条文补录1701.lean#L766) · [第 56 条 · 遵照依据核对](条文补录2701.lean#L688) · [第 57 条 · 刑事责任分支](条文补录1001.lean#L832) · [第 58 条 · 首项核对列明范围](条文补录17501.lean#L411) · [第 59 条 · 首项核对列明范围](条文补录17501.lean#L432) · [第 60 条 · 构成犯罪后依法追究的记录](条文补录19101.lean#L28) · [第 61 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L695) · [第 62 条 · 施行日](条文补录14401.lean#L84) |
| [北京市精神卫生条例](原文/北京市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8) | 55 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L119) · [第 2 条 · 地域和事项](条文补录302.lean#L1075) · [第 3 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1209) · [第 4 条 · 实际情况和需要核对](条文补录7401.lean#L491) · [第 5 条 · 指定主体实际经办的核对](条文补录13901.lean#L809) · [第 6 条 · 直接禁止行为](条文补录1301.lean#L1365) · [第 7 条 · 普遍禁止](条文补录701.lean#L1067) · [第 8 条 · 表彰或者奖励适用对象核对](条文补录14804.lean#L12) · [第 9 条 · 指定主体实际经办的核对](条文补录13901.lean#L826) · [第 10 条 · 并列义务](条文补录402.lean#L990) · [第 11 条 · 并列义务](条文补录402.lean#L1003) · [第 12 条 · 组织开展活动](条文补录1701.lean#L779) · [第 13 条 · 并列两项任务](条文补录1101.lean#L1781) · [第 14 条 · 纳入或列入事项](条文补录1601.lean#L1546) · [第 15 条 · 适用语境与履行义务](条文补录13801.lean#L572) · [第 16 条 · 义务](行为规范003.lean#L1088) · [第 17 条 · 正向行为及其限定核对](条文补录7601.lean#L1132) · [第 18 条 · 义务](行为规范003.lean#L1092) · [第 19 条 · 义务履行逐份记录核对](条文补录9101.lean#L840) · [第 20 条 · 义务限定核对·接收方](条文补录10001.lean#L369) · [第 21 条 · 应为事项正反记录核对](条文补录9701.lean#L1572) · [第 22 条 · 直接禁止行为](条文补录1301.lean#L1378) · [第 23 条 · 办理事项与权限核对](条文补录9801.lean#L264) · [第 24 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L247) · [第 25 条 · 根据实际情况办理](条文补录1801.lean#L779) · [第 26 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L265) · [第 27 条 · 条件义务](条文补录402.lean#L1016) · [第 28 条 · 直接禁止行为](条文补录1301.lean#L1391) · [第 29 条 · 前件合读与选择办理](条文补录15302.lean#L749) · [第 30 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L470) · [第 31 条 · 前件合读与选择办理](条文补录15302.lean#L767) · [第 32 条 · 分句明示条件·完整前件与可选分支](条文补录16101.lean#L487) · [第 33 条 · 分项义务](条文补录302.lean#L1091) · [第 34 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1323) · [第 35 条 · 遵照依据核对](条文补录2701.lean#L701) · [第 36 条 · 义务](行为规范003.lean#L1096) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L785) · [第 38 条 · 义务](行为规范003.lean#L1100) · [第 39 条 · 前件合读与履行义务](条文补录15302.lean#L803) · [第 40 条 · 禁止](行为规范003.lean#L1104) · [第 41 条 · 普遍禁止](条文补录701.lean#L1080) · [第 42 条 · 条件义务](条文补录402.lean#L1029) · [第 43 条 · 书面方式](条文补录1202.lean#L351) · [45](北京市精神卫生条例.lean#L11) · [第 48 条 · 制定文件](条文补录1601.lean#L1559) · [第 49 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L249) · [第 50 条 · 罚款区间](条文补录002.lean#L932) · [第 51 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L266) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L725) · [第 53 条 · 责令改正事项核对](条文补录8901.lean#L176) · [第 54 条 · 本法规术语与完整定义的双向比对](条文补录15003.lean#L12) · [第 55 条 · 施行日](条文补录14201.lean#L1457) |
| [北京市统计条例](原文/北京市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d) | 39 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L318) · [第 2 条 · 直接适用与事项核对](条文补录8501.lean#L361) · [第 3 条 · 工作措施与目标分列核对](条文补录10401.lean#L1760) · [第 4 条 · 并列原则核对](条文补录1401.lean#L910) · [第 5 条 · 工作措施与目标分列核对](条文补录10401.lean#L1779) · [第 6 条 · 主语或事项与履行记录](条文补录10701.lean#L897) · [第 7 条 · 政策表述与事项](条文补录1902.lean#L223) · [第 8 条 · 直接负责事项](条文补录801.lean#L1331) · [第 9 条 · 工作日数余量](条文补录002.lean#L950) · [第 10 条 · 义务](行为规范003.lean#L1111) · [第 11 条 · 条件禁止](条文补录402.lean#L1042) · [第 12 条 · 分句条件义务](条文补录602.lean#L768) · [第 13 条 · 工作日数余量](条文补录002.lean#L965) · [第 14 条 · 工作日数余量](条文补录002.lean#L980) · [第 15 条 · 分句条件义务](条文补录602.lean#L781) · [16](北京市统计条例.lean#L11) · [第 17 条 · 并列义务](条文补录402.lean#L1055) · [第 18 条 · 加强工作力度核对](条文补录2801.lean#L1092) · [第 19 条 · 数量下限](条文补录101.lean#L1775) · [第 20 条 · 并列行为核对](条文补录2301.lean#L866) · [第 21 条 · 禁止](行为规范003.lean#L1115) · [第 22 条 · 条件义务](条文补录402.lean#L1068) · [第 23 条 · 另有规定例外核对](条文补录8001.lean#L161) · [第 24 条 · 鼓励与支持事项](条文补录1501.lean#L1902) · [第 25 条 · 报批后单项程序核对](条文补录4501.lean#L155) · [第 26 条 · 制度建立和完善分项核对](条文补录7201.lean#L1061) · [第 27 条 · 应为事项正反记录核对](条文补录9701.lean#L1592) · [第 28 条 · 条件义务](条文补录402.lean#L1081) · [第 29 条 · 及时办理](条文补录1202.lean#L364) · [第 30 条 · 依法履行事项核对](条文补录5501.lean#L180) · [第 31 条 · 加强工作力度核对](条文补录2801.lean#L1105) · [第 32 条 · 义务](行为规范003.lean#L1119) · [第 33 条 · 罚款上限](条文补录101.lean#L1787) · [第 34 条 · 列举行为择一核对](条文补录4201.lean#L375) · [第 35 条 · 任一情形](条文补录002.lean#L995) · [第 36 条 · 任一情形](条文补录002.lean#L1011) · [第 37 条 · 适用语境与履行义务](条文补录13801.lean#L589) · [第 38 条 · 本地术语明示范围的正向核对](条文补录27301.lean#L12) · [第 39 条 · 施行日](条文补录14202.lean#L14) |
| [北京市绿化条例](原文/北京市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764) | 77 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1001) · [第 2 条 · 另有规定援引核对](条文补录8001.lean#L176) · [第 3 条 · 正向行为及其限定核对](条文补录7601.lean#L1148) · [第 4 条 · 义务](行为规范003.lean#L1126) · [第 5 条 · 直接负责事项](条文补录801.lean#L1346) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L792) · [第 7 条 · 加强工作力度核对](条文补录2801.lean#L1118) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L1798) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L237) · [第 10 条 · 单位及个人监督权核对](条文补录4001.lean#L101) · [第 11 条 · 表彰、奖励适用对象核对](条文补录4801.lean#L267) · [第 12 条 · 义务](行为规范003.lean#L1130) · [第 13 条 · 明确事项核对](条文补录3001.lean#L246) · [第 14 条 · 组织实施主体](条文补录2201.lean#L857) · [第 15 条 · 条件义务](条文补录402.lean#L1094) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L506) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L1817) · [第 18 条 · 前件合读与履行义务](条文补录15302.lean#L821) · [第 19 条 · 决定审批主体](条文补录2201.lean#L870) · [第 20 条 · 阶段义务](条文补录501.lean#L834) · [第 21 条 · 规定要求核对](条文补录1401.lean#L923) · [第 22 条 · 主体许可行为](条文补录901.lean#L1559) · [第 23 条 · 配套单阶段核对](条文补录5601.lean#L11) · [第 24 条 · 同一记录办理事项核对](条文补录6701.lean#L1035) · [第 25 条 · 事后履责分支核对](条文补录3701.lean#L922) · [第 26 条 · 鼓励事项](条文补录1501.lean#L1916) · [第 27 条 · 依指定依据办理](条文补录1202.lean#L377) · [第 28 条 · 前件合读与履行义务](条文补录15302.lean#L839) · [第 29 条 · 两项义务分句核对](条文补录4901.lean#L114) · [第 30 条 · 前件和对应事项之事实前提](条文补录19501.lean#L350) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L390) · [第 32 条 · 鼓励事项](条文补录1501.lean#L1930) · [第 33 条 · 主体许可行为](条文补录901.lean#L1572) · [第 34 条 · 义务](行为规范003.lean#L1134) · [第 35 条 · 并列两项任务](条文补录1101.lean#L1794) · [第 36 条 · 条件许可行为](条文补录901.lean#L1585) · [第 37 条 · 条件与规范方向核对](条文补录7001.lean#L266) · [第 38 条 · 遵照依据核对](条文补录2701.lean#L714) · [第 39 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1342) · [第 40 条 · 义务](行为规范003.lean#L1138) · [第 41 条 · 义务](行为规范003.lean#L1142) · [第 42 条 · 协助职责核对](条文补录2801.lean#L1131) · [第 43 条 · 应为事项正反记录核对](条文补录9701.lean#L1612) · [第 44 条 · 日数余量](条文补录002.lean#L1030) · [第 45 条 · 条件下的两项义务](条文补录602.lean#L794) · [第 46 条 · 条件下的义务与禁止](条文补录602.lean#L807) · [第 47 条 · 条件下的义务与禁止](条文补录602.lean#L820) · [第 48 条 · 办理程度核对](条文补录2501.lean#L741) · [第 49 条 · 并列原则核对](条文补录1401.lean#L936) · [第 50 条 · 禁止行为](条文补录002.lean#L1044) · [第 51 条 · 两类引用要求核对](条文补录5201.lean#L792) · [第 52 条 · 义务](行为规范003.lean#L1146) · [第 53 条 · 加强工作](条文补录1701.lean#L792) · [第 54 条 · 条件履责分支核对](条文补录3701.lean#L936) · [第 55 条 · 直接禁止行为](条文补录1301.lean#L1404) · [第 56 条 · 工作日数余量](条文补录002.lean#L1064) · [第 57 条 · 条件义务](条文补录402.lean#L1107) · [第 58 条 · 条件义务](条文补录402.lean#L1120) · [第 59 条 · 前件合读与履行义务](条文补录15302.lean#L857) · [第 60 条 · 数量上限](条文补录101.lean#L1798) · [61](北京市绿化条例.lean#L103) · [第 62 条 · 义务](行为规范003.lean#L1150) · [第 63 条 · 责令事项及前提核对](条文补录13701.lean#L983) · [64](北京市绿化条例.lean#L13) · [65](北京市绿化条例.lean#L30) · [66](北京市绿化条例.lean#L47) · [67](北京市绿化条例.lean#L64) · [68](北京市绿化条例.lean#L86) · [第 69 条 · 责令事项及前提核对](条文补录13701.lean#L1001) · [第 70 条 · 责令事项及前提核对](条文补录13701.lean#L1019) · [第 71 条 · 同版引条前件](条文补录10201.lean#L156) · [第 72 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L504) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L713) · [第 74 条 · 刑事责任分支](条文补录1001.lean#L845) · [第 75 条 · 刑事责任分支](条文补录1001.lean#L858) · [第 76 条 · 完整前件与可选分支](条文补录13201.lean#L436) · [第 77 条 · 施行日](条文补录14202.lean#L28) |
| [北京市老年人权益保障条例](原文/北京市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d) | 45 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1016) · [第 2 条 · 定义的属类与限定语核对](条文补录7301.lean#L206) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L1417) · [第 4 条 · 义务](行为规范003.lean#L1157) · [第 5 条 · 指定主体共同办理的核对](条文补录13901.lean#L843) · [第 6 条 · 依明示要求办理](条文补录1801.lean#L805) · [第 7 条 · 对字限定与同案行为核对](条文补录8101.lean#L461) · [第 8 条 · 指定主体实际经办的核对](条文补录13901.lean#L860) · [第 9 条 · 地方活动日的日期和历法](条文补录31101.lean#L8) · [第 10 条 · 条件义务](条文补录402.lean#L1133) · [12](北京市老年人权益保障条例.lean#L11) · [第 13 条 · 可选行为记录](条文补录9901.lean#L506) · [第 14 条 · 并列禁止记录核对](条文补录10101.lean#L332) · [第 15 条 · 条件义务](条文补录402.lean#L1146) · [16](北京市老年人权益保障条例.lean#L29) · [第 17 条 · 明文权利的行使记录](条文补录19201.lean#L45) · [第 18 条 · 制度建设动作核对](条文补录7201.lean#L1076) · [第 19 条 · 义务](行为规范003.lean#L1161) · [第 20 条 · 义务与禁止](条文补录602.lean#L833) · [第 21 条 · 前件合读与履行义务](条文补录15302.lean#L875) · [第 22 条 · 制度运行与推行核对](条文补录7201.lean#L1091) · [第 23 条 · 分句明示条件·完整前件与指定办理分支](条文补录16101.lean#L521) · [第 24 条 · 依指定依据办理](条文补录1202.lean#L403) · [第 25 条 · 义务](行为规范003.lean#L1165) · [第 26 条 · 加强工作力度核对](条文补录2801.lean#L1144) · [第 27 条 · 义务](行为规范003.lean#L1169) · [第 28 条 · 正向行为及其限定核对](条文补录7601.lean#L1164) · [第 29 条 · 政策表述与事项](条文补录1902.lean#L251) · [第 30 条 · 义务](行为规范003.lean#L1173) · [第 31 条 · 办理程度核对](条文补录2501.lean#L754) · [第 32 条 · 义务](行为规范003.lean#L1177) · [第 33 条 · 两项措施逐项核对](条文补录10401.lean#L1836) · [第 34 条 · 根据实际情况办理](条文补录1801.lean#L818) · [第 35 条 · 为字限定与同案行为核对](条文补录8101.lean#L476) · [第 36 条 · 义务履行逐份记录核对](条文补录9101.lean#L858) · [第 37 条 · 制定编制主体](条文补录2201.lean#L883) · [第 38 条 · 同一主体整组行为的行使权利](条文补录17001.lean#L181) · [第 39 条 · 向字限定与同案行为核对](条文补录8101.lean#L491) · [第 40 条 · 条件许可行为](条文补录901.lean#L1598) · [第 41 条 · 责令事项及前提核对](条文补录13701.lean#L1037) · [第 42 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L731) · [第 43 条 · 刑事责任分支](条文补录1001.lean#L871) · [第 44 条 · 明示承办与办理环节](条文补录6501.lean#L730) · [第 45 条 · 施行日](条文补录14202.lean#L42) |
| [北京市自动驾驶汽车条例](原文/北京市自动驾驶汽车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1) | 48 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1031) · [第 2 条 · 地域和事项](条文补录302.lean#L1111) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L386) · [第 4 条 · 义务](行为规范004.lean#L12) · [第 5 条 · 直接负责事项](条文补录801.lean#L1361) · [第 6 条 · 义务](行为规范004.lean#L16) · [第 7 条 · 义务](行为规范004.lean#L20) · [第 8 条 · 政策表述与事项](条文补录1902.lean#L265) · [第 9 条 · 支持事项](条文补录1501.lean#L1944) · [第 10 条 · 地方治理明确措施的记录](条文补录21101.lean#L487) · [第 11 条 · 工作措施与目标分列核对](条文补录10401.lean#L1855) · [第 12 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1361) · [第 13 条 · 加强工作](条文补录1701.lean#L805) · [第 14 条 · 政策表述与事项](条文补录1902.lean#L279) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L293) · [第 16 条 · 办理程度核对](条文补录2501.lean#L767) · [第 17 条 · 适用语境与选择办理](条文补录13801.lean#L606) · [第 18 条 · 适用语境与选择办理](条文补录13801.lean#L623) · [第 19 条 · 依指定依据办理](条文补录1202.lean#L416) · [第 20 条 · 政策表述与事项](条文补录1902.lean#L307) · [第 21 条 · 政策表述与事项](条文补录1902.lean#L321) · [第 22 条 · 工作措施与目标分列核对](条文补录10401.lean#L1874) · [第 23 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L208) · [第 24 条 · 条件许可行为](条文补录901.lean#L1611) · [第 25 条 · 条件与规范方向核对](条文补录7001.lean#L281) · [第 26 条 · 适用语境与选择办理](条文补录13801.lean#L640) · [第 27 条 · 指定主体实际经办的核对](条文补录13901.lean#L877) · [第 28 条 · 并列行为核对](条文补录2301.lean#L880) · [第 29 条 · 条件下的两项义务](条文补录602.lean#L846) · [第 30 条 · 并列行为核对](条文补录2301.lean#L894) · [第 31 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L749) · [第 32 条 · 条件下的两项义务](条文补录602.lean#L859) · [第 34 条 · 分项义务](条文补录302.lean#L1128) · [第 35 条 · 义务](行为规范004.lean#L24) · [第 36 条 · 适用语境与履行义务](条文补录13801.lean#L657) · [第 37 条 · 分项义务](条文补录302.lean#L1148) · [第 38 条 · 整句前提与履行义务](条文补录27101.lean#L62) · [第 39 条 · 立即办理](条文补录1202.lean#L429) · [第 40 条 · 条件下的两项义务](条文补录602.lean#L872) · [第 41 条 · 条件义务](条文补录402.lean#L1159) · [第 42 条 · 政策表述与事项](条文补录1902.lean#L335) · [第 43 条 · 处理依据转引核对](条文补录13701.lean#L1055) · [44](北京市自动驾驶汽车条例.lean#L13) · [45](北京市自动驾驶汽车条例.lean#L30) · [46](北京市自动驾驶汽车条例.lean#L47) · [第 47 条 · 两类引用要求核对](条文补录5201.lean#L807) · [第 48 条 · 施行日](条文补录002.lean#L1077) |
| [北京市节水条例](原文/北京市节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1046) · [第 2 条 · 地域和事项](条文补录302.lean#L1168) · [第 3 条 · 并列原则核对](条文补录1401.lean#L949) · [第 4 条 · 鼓励事项](条文补录1501.lean#L1958) · [第 5 条 · 直接负责事项](条文补录801.lean#L1376) · [第 6 条 · 义务](行为规范004.lean#L31) · [第 7 条 · 表彰奖励适用对象核对](条文补录4801.lean#L282) · [第 8 条 · 义务](行为规范004.lean#L35) · [第 9 条 · 依明示要求办理](条文补录1801.lean#L831) · [第 10 条 · 会同办理](条文补录1202.lean#L442) · [第 11 条 · 并列行为核对](条文补录2301.lean#L908) · [第 12 条 · 根据实际情况办理](条文补录1801.lean#L844) · [第 13 条 · 根据实际情况办理](条文补录1801.lean#L857) · [第 14 条 · 义务](行为规范004.lean#L39) · [第 15 条 · 条件义务](条文补录402.lean#L1172) · [第 16 条 · 并列义务](条文补录402.lean#L1185) · [第 17 条 · 工作措施与目标分列核对](条文补录10401.lean#L1893) · [第 18 条 · 条件义务](条文补录402.lean#L1198) · [第 19 条 · 工作日数余量](条文补录002.lean#L1090) · [第 20 条 · 义务](行为规范004.lean#L43) · [第 21 条 · 依指定依据办理](条文补录1202.lean#L455) · [第 22 条 · 条件履责分支核对](条文补录3701.lean#L950) · [第 23 条 · 清单义务适用](条文补录2001.lean#L363) · [第 24 条 · 义务](行为规范004.lean#L47) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L746) · [第 26 条 · 制度运行与推行核对](条文补录7201.lean#L1106) · [第 27 条 · 义务](行为规范004.lean#L51) · [第 28 条 · 及时办理](条文补录1202.lean#L468) · [第 29 条 · 条件义务](条文补录402.lean#L1211) · [第 30 条 · 分项义务](条文补录302.lean#L1185) · [第 31 条 · 依指定依据办理](条文补录1202.lean#L481) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1430) · [第 33 条 · 根据实际情况办理](条文补录1801.lean#L870) · [第 34 条 · 鼓励事项](条文补录1502.lean#L12) · [第 35 条 · 义务](行为规范004.lean#L55) · [第 36 条 · 条件义务](条文补录402.lean#L1224) · [第 37 条 · 义务](行为规范004.lean#L59) · [第 38 条 · 条件下的两项义务](条文补录602.lean#L885) · [第 39 条 · 禁止](行为规范004.lean#L63) · [第 40 条 · 加强工作力度核对](条文补录2801.lean#L1157) · [第 41 条 · 可选办理方式](条文补录3101.lean#L796) · [第 42 条 · 义务](行为规范004.lean#L67) · [第 43 条 · 列举情形择一核对](条文补录4201.lean#L389) · [第 44 条 · 政策表述与事项](条文补录1902.lean#L349) · [第 45 条 · 鼓励事项](条文补录1502.lean#L26) · [第 46 条 · 并列两项任务](条文补录1101.lean#L1807) · [第 47 条 · 单类引用要求核对](条文补录5201.lean#L822) · [第 48 条 · 政策表述与事项](条文补录1902.lean#L363) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L377) · [第 50 条 · 义务](行为规范004.lean#L71) · [第 51 条 · 政策表述与事项](条文补录1902.lean#L391) · [第 52 条 · 并列行为核对](条文补录2301.lean#L922) · [第 53 条 · 义务](行为规范004.lean#L75) · [第 54 条 · 分句条件义务](条文补录602.lean#L898) · [第 55 条 · 履行方式限定核对](条文补录6201.lean#L218) · [第 56 条 · 适用语境与履行义务](条文补录13801.lean#L674) · [第 57 条 · 条件许可行为](条文补录901.lean#L1624) · [58](北京市节水条例.lean#L13) · [59](北京市节水条例.lean#L35) · [第 60 条 · 倍数罚款](条文补录101.lean#L1809) · [61](北京市节水条例.lean#L52) · [第 62 条 · 罚款上限](条文补录101.lean#L1824) · [63](北京市节水条例.lean#L69) · [64](北京市节水条例.lean#L99) · [65](北京市节水条例.lean#L122) · [66](北京市节水条例.lean#L154) · [67](北京市节水条例.lean#L171) · [68](北京市节水条例.lean#L188) · [69](北京市节水条例.lean#L210) · [第 70 条 · 按引导语核对前两项的归属](条文补录16301.lean#L742) · [第 71 条 · 施行日](条文补录002.lean#L1104) |
| [北京市街道办事处条例](原文/北京市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce) | 50 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1061) · [第 2 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1228) · [第 3 条 · 地方治理明确措施的记录](条文补录21101.lean#L506) · [第 4 条 · 促进职责核对](条文补录2801.lean#L1170) · [第 5 条 · 建立与健全事项](条文补录1601.lean#L1572) · [第 6 条 · 遵照依据核对](条文补录2701.lean#L727) · [第 7 条 · 明示途径核对](条文补录2701.lean#L740) · [第 8 条 · 条件义务](条文补录402.lean#L1237) · [9](北京市街道办事处条例.lean#L11) · [第 10 条 · 分项义务](条文补录302.lean#L1206) · [第 11 条 · 清单职权适用](条文补录2001.lean#L377) · [第 12 条 · 义务履行逐份记录核对](条文补录9101.lean#L876) · [第 13 条 · 义务履行逐份记录核对](条文补录9101.lean#L894) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L1632) · [第 15 条 · 依明示要求办理](条文补录1801.lean#L883) · [第 16 条 · 结合特定情况办理](条文补录1801.lean#L896) · [第 17 条 · 通知告知要求](条文补录2401.lean#L557) · [第 18 条 · 主语或事项与履行记录](条文补录10701.lean#L915) · [第 19 条 · 配合职责核对](条文补录2801.lean#L1183) · [第 20 条 · 配合职责核对](条文补录2801.lean#L1196) · [第 21 条 · 依明示要求办理](条文补录1801.lean#L909) · [第 22 条 · 根据实际情况办理](条文补录1801.lean#L922) · [第 23 条 · 层级履行核对](条文补录4701.lean#L508) · [第 24 条 · 及时办理](条文补录1202.lean#L494) · [第 25 条 · 加强工作](条文补录1701.lean#L818) · [第 26 条 · 分句条件义务](条文补录602.lean#L911) · [第 27 条 · 分工和事项分别核对](条文补录6801.lean#L280) · [第 28 条 · 依明示要求办理](条文补录1801.lean#L935) · [第 29 条 · 遵照依据核对](条文补录2701.lean#L753) · [第 30 条 · 分句条件义务](条文补录602.lean#L924) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L226) · [第 32 条 · 正向行为及其限定核对](条文补录7601.lean#L1180) · [第 33 条 · 适用语境与履行义务](条文补录13801.lean#L691) · [第 34 条 · 义务履行逐份记录核对](条文补录9101.lean#L912) · [第 35 条 · 行动合法性核对](条文补录2501.lean#L780) · [第 36 条 · 鼓励支持职责核对](条文补录2801.lean#L1209) · [第 37 条 · 推进职责核对](条文补录2801.lean#L1222) · [第 38 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1247) · [第 39 条 · 建立与健全事项](条文补录1601.lean#L1585) · [第 40 条 · 义务](行为规范004.lean#L82) · [第 41 条 · 条件下的两项义务](条文补录602.lean#L937) · [第 42 条 · 加强工作](条文补录1701.lean#L831) · [第 43 条 · 单项禁止记录核对](条文补录10101.lean#L352) · [第 44 条 · 应为事项正反记录核对](条文补录9701.lean#L1652) · [第 45 条 · 可选组织及规划](条文补录3101.lean#L810) · [第 46 条 · 义务](行为规范004.lean#L86) · [第 47 条 · 明示承办与办理环节](条文补录6501.lean#L762) · [第 48 条 · 前件和对应事项之事实前提](条文补录19501.lean#L368) · [第 49 条 · 明示选择分句的行使与保留](条文补录30201.lean#L170) · [第 50 条 · 施行日](条文补录002.lean#L1117) |
| [北京市见义勇为人员奖励和保护条例](原文/北京市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118) | 25 | [第 1 条 · 制定目的与概括依据核对](条文补录8301.lean#L336) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L48) · [第 3 条 · 直接适用与事项核对](条文补录8501.lean#L375) · [第 4 条 · 主语或事项与履行记录](条文补录10701.lean#L933) · [第 5 条 · 义务](行为规范004.lean#L93) · [第 6 条 · 办理管理主体](条文补录2201.lean#L896) · [第 7 条 · 鼓励事项](条文补录1502.lean#L40) · [第 8 条 · 及时办理](条文补录1202.lean#L507) · [第 9 条 · 协同原则与两端核对](条文补录7701.lean#L56) · [10](北京市见义勇为人员奖励和保护条例.lean#L11) · [第 11 条 · 及时办理](条文补录1202.lean#L520) · [第 12 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L283) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L675) · [第 14 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L300) · [第 15 条 · 决定审批主体](条文补录2201.lean#L909) · [第 16 条 · 明列依据与办理记录核对](条文补录7401.lean#L521) · [第 17 条 · 条件履责分支核对](条文补录3701.lean#L964) · [18](北京市见义勇为人员奖励和保护条例.lean#L29) · [第 19 条 · 单类引用要求核对](条文补录5201.lean#L837) · [第 20 条 · 指定主体实际经办的核对](条文补录13901.lean#L894) · [第 21 条 · 刑事责任分支](条文补录1001.lean#L884) · [第 22 条 · 完整前件与适用依据分支](条文补录13201.lean#L453) · [第 23 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L66) · [第 24 条 · 明示承办与办理环节](条文补录6501.lean#L778) · [第 25 条 · 施行日](条文补录14202.lean#L56) |
| [北京市规章设定罚款限额规定](原文/北京市规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98) | 5 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L97) · [2](北京市规章设定罚款限额规定.lean#L10) · [3](北京市规章设定罚款限额规定.lean#L28) · [4](北京市规章设定罚款限额规定.lean#L46) · [第 5 条 · 施行日](条文补录14202.lean#L70) |
| [北京市轨道交通运营安全条例](原文/北京市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843) | 78 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1076) · [第 2 条 · 遵守执行核对](条文补录3801.lean#L320) · [第 3 条 · 义务](行为规范004.lean#L100) · [第 4 条 · 行动优先性核对](条文补录2501.lean#L793) · [第 5 条 · 并列两项任务](条文补录1101.lean#L1820) · [第 6 条 · 配合职责核对](条文补录2801.lean#L1235) · [第 7 条 · 标准规范核对](条文补录1401.lean#L962) · [第 8 条 · 适用语境与履行义务](条文补录13801.lean#L708) · [第 10 条 · 对应履行行为与禁止行为](条文补录9501.lean#L117) · [第 11 条 · 数量下限](条文补录101.lean#L1835) · [第 12 条 · 阶段义务](条文补录501.lean#L847) · [第 13 条 · 数量下限](条文补录101.lean#L1847) · [第 14 条 · 日数余量](条文补录002.lean#L1130) · [第 15 条 · 分工和事项分别核对](条文补录6801.lean#L295) · [第 16 条 · 标准规范核对](条文补录1401.lean#L975) · [第 17 条 · 条件义务](条文补录402.lean#L1250) · [第 18 条 · 公告发布主体](条文补录2201.lean#L922) · [第 19 条 · 相邻行为分别核对可选行为与权利](条文补录17701.lean#L210) · [第 20 条 · 条件义务](条文补录402.lean#L1263) · [第 21 条 · 义务](行为规范004.lean#L104) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L893) · [第 23 条 · 制定编制主体](条文补录2201.lean#L935) · [第 24 条 · 条件义务](条文补录402.lean#L1276) · [第 25 条 · 分句明示条件·完整前件与应办分支](条文补录16101.lean#L538) · [第 26 条 · 条件下的两项禁止](条文补录602.lean#L950) · [第 27 条 · 禁止行为](条文补录002.lean#L1144) · [第 28 条 · 义务](行为规范004.lean#L108) · [第 29 条 · 义务](行为规范004.lean#L112) · [第 30 条 · 兜底项列明的依据及事项类型](条文补录30501.lean#L8) · [第 31 条 · 义务](行为规范004.lean#L116) · [第 32 条 · 义务](行为规范004.lean#L120) · [第 33 条 · 清单义务适用](条文补录2001.lean#L391) · [第 34 条 · 分句条件义务](条文补录602.lean#L963) · [第 35 条 · 义务](行为规范004.lean#L124) · [第 36 条 · 义务](行为规范004.lean#L128) · [第 37 条 · 义务](行为规范004.lean#L132) · [第 38 条 · 正向行为及其限定核对](条文补录7601.lean#L1196) · [第 39 条 · 明示依据与义务适用事项](条文补录25501.lean#L89) · [第 40 条 · 义务](行为规范004.lean#L136) · [第 41 条 · 单独分句中的禁止行为](条文补录16401.lean#L353) · [第 42 条 · 义务](行为规范004.lean#L140) · [第 43 条 · 按引导语核对前两项禁止事项](条文补录16301.lean#L759) · [第 44 条 · 建立与健全事项](条文补录1601.lean#L1598) · [第 45 条 · 义务](行为规范004.lean#L144) · [第 46 条 · 并列两项任务](条文补录1102.lean#L13) · [第 47 条 · 依指定依据办理](条文补录1202.lean#L533) · [第 48 条 · 条件下的两项义务](条文补录602.lean#L976) · [第 49 条 · 分句条件义务](条文补录602.lean#L989) · [第 50 条 · 立即办理](条文补录1202.lean#L546) · [第 51 条 · 及时办理](条文补录1202.lean#L559) · [第 52 条 · 按引导语核对前两项的归属](条文补录16301.lean#L776) · [第 53 条 · 列举行为择一核对](条文补录4201.lean#L403) · [54](北京市轨道交通运营安全条例.lean#L13) · [55](北京市轨道交通运营安全条例.lean#L35) · [56](北京市轨道交通运营安全条例.lean#L52) · [57](北京市轨道交通运营安全条例.lean#L69) · [58](北京市轨道交通运营安全条例.lean#L86) · [59](北京市轨道交通运营安全条例.lean#L104) · [60](北京市轨道交通运营安全条例.lean#L131) · [61](北京市轨道交通运营安全条例.lean#L157) · [62](北京市轨道交通运营安全条例.lean#L183) · [63](北京市轨道交通运营安全条例.lean#L200) · [64](北京市轨道交通运营安全条例.lean#L226) · [65](北京市轨道交通运营安全条例.lean#L248) · [66](北京市轨道交通运营安全条例.lean#L270) · [67](北京市轨道交通运营安全条例.lean#L292) · [68](北京市轨道交通运营安全条例.lean#L309) · [69](北京市轨道交通运营安全条例.lean#L331) · [70](北京市轨道交通运营安全条例.lean#L359) · [71](北京市轨道交通运营安全条例.lean#L376) · [第 72 条 · 刑事责任分支](条文补录1001.lean#L897) · [第 73 条 · 明示条件分句·处罚条件及认定核对](条文补录15501.lean#L767) · [第 74 条 · 单独分句中的选择办理](条文补录16401.lean#L371) · [第 75 条 · 参照执行与事项核对](条文补录8501.lean#L389) · [第 76 条 · 本法规术语与完整定义的双向比对](条文补录12701.lean#L102) · [第 77 条 · 定义的属类与限定语核对](条文补录7301.lean#L221) · [第 78 条 · 施行日](条文补录14202.lean#L84) |
| [北京市道路运输条例](原文/北京市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc) | 71 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1091) · [第 2 条 · 排除适用与事项核对](条文补录8501.lean#L403) · [第 3 条 · 并列原则核对](条文补录1401.lean#L988) · [第 4 条 · 分句条件义务](条文补录602.lean#L1002) · [第 5 条 · 应为事项正反记录核对](条文补录9701.lean#L1672) · [第 6 条 · 统筹职责核对](条文补录2801.lean#L1248) · [第 7 条 · 同一记录办理事项核对](条文补录6701.lean#L1051) · [第 8 条 · 直接负责事项](条文补录801.lean#L1391) · [第 9 条 · 并列公开核对](条文补录2301.lean#L936) · [第 10 条 · 指定主体实际经办的核对](条文补录13901.lean#L911) · [第 11 条 · 义务](行为规范004.lean#L151) · [第 12 条 · 依规办理核对](条文补录3801.lean#L334) · [第 13 条 · 分项义务](条文补录302.lean#L1230) · [第 14 条 · 条件下的两项禁止](条文补录602.lean#L1015) · [第 15 条 · 分句明示机构与承办事项](条文补录16201.lean#L244) · [第 16 条 · 义务](行为规范004.lean#L155) · [第 17 条 · 条件下的两项义务](条文补录602.lean#L1028) · [第 18 条 · 分项义务](条文补录302.lean#L1254) · [第 19 条 · 数量下限](条文补录101.lean#L1860) · [第 20 条 · 义务](行为规范004.lean#L159) · [第 21 条 · 义务](行为规范004.lean#L163) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L911) · [第 23 条 · 工作措施与目标分列核对](条文补录10401.lean#L1912) · [第 24 条 · 会同机构与办理环节](条文补录7501.lean#L251) · [第 25 条 · 制定编制主体](条文补录2201.lean#L948) · [第 26 条 · 义务](行为规范004.lean#L167) · [第 27 条 · 阶段义务](条文补录501.lean#L860) · [第 28 条 · 并列分句核对可选行为与义务](条文补录16501.lean#L30) · [第 29 条 · 条件下的两项义务](条文补录602.lean#L1041) · [第 30 条 · 明示条件分句·赔偿和致损归属核对](条文补录15501.lean#L785) · [第 31 条 · 组织实施主体](条文补录2201.lean#L961) · [第 32 条 · 直接禁止行为](条文补录1301.lean#L1443) · [第 33 条 · 义务](行为规范004.lean#L171) · [34](北京市道路运输条例.lean#L125) · [第 35 条 · 按引导语核对前两项义务](条文补录16301.lean#L793) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L1931) · [第 37 条 · 清单义务适用](条文补录2001.lean#L405) · [第 38 条 · 明示同意或批准门槛核对](条文补录6901.lean#L55) · [第 39 条 · 义务](行为规范004.lean#L175) · [第 40 条 · 按引导语核对前两项的归属](条文补录16301.lean#L810) · [第 41 条 · 义务](行为规范004.lean#L179) · [第 42 条 · 义务](行为规范004.lean#L183) · [第 43 条 · 清单义务适用](条文补录2001.lean#L419) · [第 44 条 · 首项核对办理要求](条文补录17501.lean#L453) · [第 45 条 · 阶段义务](条文补录501.lean#L873) · [第 46 条 · 符合要求核对](条文补录3801.lean#L348) · [第 47 条 · 义务](行为规范004.lean#L187) · [第 48 条 · 义务](行为规范004.lean#L191) · [第 49 条 · 依法履行事项核对](条文补录5501.lean#L194) · [第 50 条 · 阶段义务](条文补录501.lean#L886) · [第 51 条 · 阶段义务](条文补录501.lean#L899) · [第 52 条 · 义务](行为规范004.lean#L195) · [第 53 条 · 条件许可行为](条文补录901.lean#L1637) · [第 54 条 · 列举行为处分核对](条文补录3401.lean#L82) · [55](北京市道路运输条例.lean#L13) · [56](北京市道路运输条例.lean#L30) · [第 57 条 · 任一情形](条文补录002.lean#L1163) · [第 58 条 · 列举情形择一核对](条文补录4201.lean#L417) · [59](北京市道路运输条例.lean#L47) · [60](北京市道路运输条例.lean#L71) · [第 61 条 · 列举行为择一核对](条文补录4201.lean#L431) · [62](北京市道路运输条例.lean#L88) · [63](北京市道路运输条例.lean#L105) · [第 64 条 · 条件许可行为](条文补录901.lean#L1650) · [第 65 条 · 按明文援引核对办理](条文补录9401.lean#L392) · [第 66 条 · 按引导语核对前两项的归属](条文补录16301.lean#L827) · [第 67 条 · 按条内指引核对完整前件与应办分支](条文补录18501.lean#L130) · [第 68 条 · 完整前件与适用依据分支](条文补录13201.lean#L470) · [第 69 条 · 列明范围的单向归入](条文补录19401.lean#L122) · [第 70 条 · 许可条件与依据](条文补录2101.lean#L1078) · [第 71 条 · 施行日](条文补录14202.lean#L98) |
| [北京市野生动物保护管理条例](原文/北京市野生动物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c) | 46 | [第 1 条 · 地方制定条款中的本地实际](条文补录18201.lean#L114) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L109) · [第 3 条 · 多项原则分项复核](条文补录5901.lean#L401) · [第 4 条 · 加强工作](条文补录1701.lean#L844) · [第 5 条 · 职责分工事项](条文补录801.lean#L1406) · [第 6 条 · 公示公开要求](条文补录2401.lean#L570) · [第 7 条 · 办理程度核对](条文补录2501.lean#L806) · [第 8 条 · 义务](行为规范004.lean#L202) · [第 9 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1266) · [第 10 条 · 同一主体整组行为的履行义务](条文补录17001.lean#L198) · [第 11 条 · 义务](行为规范004.lean#L206) · [第 12 条 · 明列依据与办理记录核对](条文补录7401.lean#L536) · [第 13 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L692) · [第 14 条 · 分工和事项分别核对](条文补录6801.lean#L310) · [第 15 条 · 分项义务](条文补录302.lean#L1277) · [第 16 条 · 擅自行为限制](条文补录1301.lean#L1456) · [第 17 条 · 明示途径核对](条文补录2701.lean#L766) · [第 18 条 · 义务](行为规范004.lean#L210) · [第 19 条 · 义务](行为规范004.lean#L214) · [第 20 条 · 前件和对应事项之事实前提](条文补录19501.lean#L386) · [第 21 条 · 义务](行为规范004.lean#L218) · [第 22 条 · 前件合读与履行义务](条文补录15302.lean#L929) · [第 23 条 · 条件义务](条文补录402.lean#L1289) · [第 24 条 · 分项义务](条文补录302.lean#L1299) · [第 25 条 · 所引规范类别与依据范围](条文补录31701.lean#L159) · [第 26 条 · 单独分句中的禁止行为](条文补录16401.lean#L389) · [第 28 条 · 单独分句中的禁止行为](条文补录16401.lean#L407) · [第 29 条 · 条件义务](条文补录402.lean#L1302) · [第 30 条 · 直接禁止行为](条文补录1301.lean#L1469) · [第 31 条 · 前件合读与履行义务](条文补录15302.lean#L947) · [第 32 条 · 会同办理](条文补录1202.lean#L572) · [第 33 条 · 义务](行为规范004.lean#L222) · [第 34 条 · 有外部责任规定时转引](条文补录10501.lean#L88) · [第 35 条 · 明示条件分句·追责前提及认定核对](条文补录15501.lean#L803) · [36](北京市野生动物保护管理条例.lean#L13) · [37](北京市野生动物保护管理条例.lean#L31) · [第 38 条 · 倍数罚款](条文补录101.lean#L1872) · [39](北京市野生动物保护管理条例.lean#L48) · [40](北京市野生动物保护管理条例.lean#L65) · [41](北京市野生动物保护管理条例.lean#L84) · [第 42 条 · 倍数罚款](条文补录101.lean#L1886) · [第 43 条 · 明示条件分句·处理依据转引核对](条文补录15501.lean#L821) · [第 44 条 · 刑事责任分支](条文补录1001.lean#L910) · [第 45 条 · 义务](行为规范004.lean#L226) · [第 46 条 · 施行日](条文补录14401.lean#L101) |
| [北京市长城保护条例](原文/北京市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8) | 38 | [第 1 条 · 制定目的与混合依据核对](条文补录8301.lean#L354) · [第 2 条 · 地域和事项](条文补录302.lean#L1323) · [第 3 条 · 并列原则分项复核](条文补录5901.lean#L416) · [第 4 条 · 并列措施记录核对](条文补录11101.lean#L97) · [第 5 条 · 直接负责事项](条文补录801.lean#L1421) · [第 6 条 · 工作措施与目标分列核对](条文补录10401.lean#L1950) · [第 7 条 · 并列主体义务核对](条文补录5401.lean#L67) · [第 8 条 · 多项原则分项复核](条文补录5901.lean#L431) · [第 9 条 · 政策表述与事项](条文补录1902.lean#L405) · [第 10 条 · 义务](行为规范004.lean#L233) · [第 11 条 · 义务](行为规范004.lean#L237) · [第 12 条 · 义务](行为规范004.lean#L241) · [第 13 条 · 义务](行为规范004.lean#L245) · [第 14 条 · 前件合读与禁止行为](条文补录15302.lean#L965) · [第 15 条 · 条件下的两项义务](条文补录602.lean#L1054) · [第 16 条 · 行动合法性核对](条文补录2501.lean#L819) · [第 17 条 · 义务](行为规范004.lean#L249) · [第 18 条 · 义务](行为规范004.lean#L253) · [第 19 条 · 义务限定核对·所涉对象](条文补录10001.lean#L390) · [第 20 条 · 条件下的义务与禁止](条文补录602.lean#L1067) · [第 21 条 · 会同办理](条文补录1202.lean#L585) · [22](北京市长城保护条例.lean#L13) · [第 23 条 · 纳入或列入事项](条文补录1601.lean#L1611) · [第 24 条 · 义务](行为规范004.lean#L257) · [第 25 条 · 听取职责核对](条文补录2801.lean#L1261) · [第 26 条 · 条件义务](条文补录402.lean#L1315) · [第 27 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L709) · [第 28 条 · 办理管理主体](条文补录2201.lean#L974) · [第 29 条 · 义务](行为规范004.lean#L261) · [第 30 条 · 条件义务](条文补录402.lean#L1328) · [第 31 条 · 义务](行为规范004.lean#L265) · [第 32 条 · 应为事项正反记录核对](条文补录9701.lean#L1692) · [第 33 条 · 加强工作力度核对](条文补录2801.lean#L1274) · [第 34 条 · 政策表述与事项](条文补录1902.lean#L419) · [第 35 条 · 结合情形核对](条文补录2701.lean#L779) · [第 36 条 · 工作措施与目标分列核对](条文补录10401.lean#L1969) · [第 37 条 · 工作措施与目标分列核对](条文补录10401.lean#L1988) · [第 38 条 · 施行日](条文补录002.lean#L1180) |
| [北京市院前医疗急救服务条例](原文/北京市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8) | 65 | [第 1 条 · 首条公共目的和立法依据分栏核对](条文补录16601.lean#L137) · [第 2 条 · 独立分句的直接适用与事项核对](条文补录16801.lean#L123) · [第 3 条 · 直接禁止行为](条文补录1301.lean#L1482) · [第 4 条 · 义务](行为规范004.lean#L272) · [第 5 条 · 纳入或列入事项](条文补录1601.lean#L1624) · [第 6 条 · 职责分工事项](条文补录801.lean#L1436) · [第 7 条 · 义务](行为规范004.lean#L276) · [第 8 条 · 义务](行为规范004.lean#L280) · [第 9 条 · 明示主体的整句履行义务](条文补录14901.lean#L334) · [第 10 条 · 地方分句所列主体与事项类别](条文补录30301.lean#L323) · [第 11 条 · 鼓励事项](条文补录1502.lean#L54) · [第 12 条 · 义务](行为规范004.lean#L284) · [第 13 条 · 规划方案核对](条文补录1401.lean#L1001) · [第 14 条 · 标准规范核对](条文补录1401.lean#L1014) · [第 15 条 · 地方程序中的时间与方式要求](条文补录31201.lean#L114) · [第 16 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L283) · [第 17 条 · 义务](行为规范004.lean#L288) · [第 18 条 · 依明示要求办理](条文补录1801.lean#L948) · [第 19 条 · 普遍禁止](条文补录701.lean#L1093) · [第 20 条 · 义务](行为规范004.lean#L292) · [第 21 条 · 及时办理](条文补录1202.lean#L598) · [第 22 条 · 义务](行为规范004.lean#L296) · [第 23 条 · 条件下的两项义务](条文补录602.lean#L1080) · [第 24 条 · 明确要求的前件与履行记录](条文补录17201.lean#L301) · [第 25 条 · 禁止](行为规范004.lean#L300) · [第 26 条 · 并列义务](条文补录402.lean#L1341) · [第 27 条 · 义务](行为规范004.lean#L304) · [第 28 条 · 两项禁止](条文补录602.lean#L1093) · [第 30 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L319) · [第 31 条 · 义务](行为规范004.lean#L308) · [第 32 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L337) · [第 33 条 · 分句条件禁止](条文补录602.lean#L1106) · [第 34 条 · 义务](行为规范004.lean#L312) · [第 35 条 · 条件义务](条文补录402.lean#L1354) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1495) · [第 37 条 · 前件合读与履行义务](条文补录15302.lean#L983) · [第 38 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L355) · [第 39 条 · 条件或办理时点对应的完整前件与可选分支](条文补录17401.lean#L317) · [第 40 条 · 条件或办理时点对应的完整前件与适用依据分支](条文补录17401.lean#L334) · [第 41 条 · 加强工作](条文补录1701.lean#L857) · [第 42 条 · 并列两项任务](条文补录1102.lean#L26) · [第 43 条 · 义务](行为规范004.lean#L316) · [第 44 条 · 鼓励事项](条文补录1502.lean#L68) · [第 45 条 · 政策表述与事项](条文补录1902.lean#L433) · [第 46 条 · 主体许可行为](条文补录901.lean#L1663) · [第 47 条 · 政策表述与事项](条文补录1902.lean#L447) · [第 48 条 · 并列义务](条文补录402.lean#L1367) · [第 49 条 · 义务](行为规范004.lean#L320) · [第 50 条 · 明确要求的主语或事项与履行记录](条文补录17201.lean#L373) · [第 51 条 · 并列义务](条文补录402.lean#L1380) · [52](北京市院前医疗急救服务条例.lean#L13) · [第 53 条 · 明示条件分句·责令事项及前提核对](条文补录15501.lean#L839) · [54](北京市院前医疗急救服务条例.lean#L30) · [55](北京市院前医疗急救服务条例.lean#L47) · [56](北京市院前医疗急救服务条例.lean#L69) · [57](北京市院前医疗急救服务条例.lean#L86) · [58](北京市院前医疗急救服务条例.lean#L103) · [第 59 条 · 罚款上限](条文补录101.lean#L1900) · [第 60 条 · 首项核对列明范围](条文补录17501.lean#L474) · [第 61 条 · 明列前提下的处分对象及认定核对](条文补录17101.lean#L47) · [第 62 条 · 条件义务](条文补录402.lean#L1393) · [第 63 条 · 条件或办理时点对应的完整前件与指定办理分支](条文补录17401.lean#L351) · [第 64 条 · 制定编制主体](条文补录2201.lean#L987) · [第 65 条 · 施行日](条文补录14401.lean#L115) |
| [北京市集体合同条例](原文/北京市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016) | 58 | [第 1 条 · 制定目的与具名依据核对](条文补录8301.lean#L372) · [第 2 条 · 地域和事项](条文补录302.lean#L1341) · [第 3 条 · 术语与末尾属类同一对象核对](条文补录9201.lean#L41) · [第 4 条 · 规定要求核对](条文补录1401.lean#L1027) · [第 5 条 · 前件合读与禁止行为](条文补录15302.lean#L1001) · [第 6 条 · 同一事项的多项并列要求](条文补录31901.lean#L53) · [第 7 条 · 同版术语及简称与属类核对](条文补录10801.lean#L46) · [第 8 条 · 比例下限](条文补录101.lean#L1911) · [10](北京市集体合同条例.lean#L11) · [第 11 条 · 阶段义务](条文补录501.lean#L912) · [第 12 条 · 事项与原文指定办理方](条文补录18801.lean#L351) · [第 13 条 · 分项义务](条文补录302.lean#L1357) · [第 14 条 · 应为事项正反记录核对](条文补录9701.lean#L1712) · [第 15 条 · 遵照依据核对](条文补录2701.lean#L792) · [第 16 条 · 义务](行为规范004.lean#L327) · [17](北京市集体合同条例.lean#L32) · [18](北京市集体合同条例.lean#L50) · [19](北京市集体合同条例.lean#L67) · [第 20 条 · 按项核对可选方式](条文补录9301.lean#L743) · [第 22 条 · 列举前两项归类核对](条文补录6101.lean#L164) · [第 23 条 · 列举前两项归类核对](条文补录6101.lean#L181) · [第 24 条 · 列举前两项归类核对](条文补录6101.lean#L198) · [第 25 条 · 首项核对列明范围](条文补录17501.lean#L495) · [第 26 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L726) · [第 27 条 · 列举前两项归类核对](条文补录6101.lean#L215) · [第 28 条 · 列举前两项归类核对](条文补录6101.lean#L232) · [第 29 条 · 列举前两项归类核对](条文补录6101.lean#L249) · [第 30 条 · 列举前两项归类核对](条文补录6101.lean#L266) · [第 31 条 · 列举前两项归类核对](条文补录6101.lean#L283) · [第 32 条 · 日数余量](条文补录002.lean#L1193) · [第 33 条 · 按引导语核对前两项的归属](条文补录16301.lean#L844) · [第 34 条 · 事项与原文指定办理方](条文补录18801.lean#L368) · [第 35 条 · 事项发生阶段核对](条文补录7001.lean#L296) · [第 37 条 · 数量上限](条文补录101.lean#L1925) · [第 38 条 · 比例下限](条文补录101.lean#L1936) · [第 39 条 · 日数余量](条文补录002.lean#L1207) · [第 40 条 · 适用语境与履行义务](条文补录13801.lean#L725) · [第 41 条 · 建立或设立事项](条文补录1601.lean#L1637) · [第 42 条 · 列举情形择一核对](条文补录4201.lean#L445) · [第 43 条 · 前件和对应事项之事实前提](条文补录19501.lean#L404) · [第 44 条 · 任一情形](条文补录002.lean#L1220) · [第 45 条 · 可选程序对象核对](条文补录2901.lean#L166) · [第 46 条 · 清单义务适用](条文补录2001.lean#L433) · [第 47 条 · 条件履责分支核对](条文补录3701.lean#L978) · [第 48 条 · 日数余量](条文补录002.lean#L1236) · [第 49 条 · 会同机构与办理环节](条文补录7501.lean#L266) · [第 50 条 · 日数余量](条文补录002.lean#L1249) · [第 51 条 · 文书及材料核对](条文补录3001.lean#L259) · [第 52 条 · 分句条件义务](条文补录602.lean#L1119) · [第 53 条 · 分句条件义务](条文补录602.lean#L1132) · [第 54 条 · 同版引款前件](条文补录10201.lean#L174) · [第 55 条 · 分句条件义务](条文补录602.lean#L1145) · [第 56 条 · 刑事责任分支](条文补录1001.lean#L923) · [第 57 条 · 参照执行与事项核对](条文补录8501.lean#L417) · [第 58 条 · 施行日](条文补录14202.lean#L112) |
| [北京市非机动车管理条例](原文/北京市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2) | 55 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1106) · [第 2 条 · 地域和事项](条文补录302.lean#L1379) · [第 3 条 · 并列两项任务](条文补录1102.lean#L39) · [第 4 条 · 前件合读与履行义务](条文补录15302.lean#L1019) · [第 5 条 · 并列四项任务](条文补录1102.lean#L52) · [第 6 条 · 结合特定情况办理](条文补录1801.lean#L961) · [第 7 条 · 标准规范核对](条文补录1401.lean#L1040) · [第 8 条 · 及时办理](条文补录1202.lean#L611) · [第 9 条 · 条件许可行为](条文补录901.lean#L1676) · [第 10 条 · 义务](行为规范004.lean#L334) · [11](北京市非机动车管理条例.lean#L11) · [第 12 条 · 条件义务](条文补录402.lean#L1406) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1037) · [第 14 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L743) · [15](北京市非机动车管理条例.lean#L32) · [16](北京市非机动车管理条例.lean#L57) · [第 17 条 · 条件义务](条文补录402.lean#L1419) · [第 18 条 · 条件义务](条文补录402.lean#L1432) · [第 19 条 · 义务](行为规范004.lean#L338) · [第 20 条 · 义务](行为规范004.lean#L342) · [第 21 条 · 适用语境与禁止行为](条文补录13801.lean#L742) · [第 22 条 · 批准或同意等前提](条文补录501.lean#L925) · [第 23 条 · 分项义务](条文补录302.lean#L1395) · [24](北京市非机动车管理条例.lean#L84) · [第 25 条 · 明示主体的整句履行义务](条文补录14901.lean#L351) · [第 26 条 · 逐项禁令核对](条文补录4301.lean#L188) · [第 27 条 · 条件下的义务与禁止](条文补录602.lean#L1158) · [第 28 条 · 鼓励事项](条文补录1502.lean#L82) · [第 29 条 · 义务](行为规范004.lean#L346) · [第 30 条 · 条件义务](条文补录402.lean#L1445) · [第 31 条 · 明示公共机构与工作事项核对](条文补录14941.lean#L244) · [第 32 条 · 并列行为核对](条文补录2301.lean#L950) · [第 33 条 · 条件与规范方向核对](条文补录14808.lean#L26) · [第 34 条 · 正向行为及其限定核对](条文补录7601.lean#L1212) · [第 35 条 · 并列义务](条文补录402.lean#L1458) · [第 36 条 · 直接禁止行为](条文补录1301.lean#L1508) · [第 37 条 · 建立与健全事项](条文补录1601.lean#L1650) · [第 38 条 · 分项义务](条文补录302.lean#L1413) · [第 39 条 · 分句条件义务](条文补录602.lean#L1171) · [第 40 条 · 分项义务](条文补录302.lean#L1434) · [第 41 条 · 分项义务](条文补录302.lean#L1455) · [第 42 条 · 许可条件与依据](条文补录2101.lean#L1091) · [第 43 条 · 罚款区间](条文补录002.lean#L1262) · [第 44 条 · 罚款区间](条文补录002.lean#L1280) · [第 45 条 · 罚款区间](条文补录002.lean#L1294) · [第 46 条 · 罚款区间](条文补录002.lean#L1308) · [第 47 条 · 罚款区间](条文补录002.lean#L1322) · [第 48 条 · 罚款区间](条文补录002.lean#L1335) · [第 49 条 · 罚款区间](条文补录002.lean#L1348) · [第 50 条 · 罚款区间](条文补录002.lean#L1361) · [第 51 条 · 罚款区间](条文补录002.lean#L1375) · [第 52 条 · 罚款区间](条文补录002.lean#L1389) · [第 53 条 · 条件义务](条文补录402.lean#L1471) · [第 54 条 · 条件义务](条文补录402.lean#L1484) · [第 55 条 · 施行日](条文补录002.lean#L1402) |
| [北京市非物质文化遗产条例](原文/北京市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912) | 61 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1121) · [第 2 条 · 地方用语在完整释义下的个案归类](条文补录17301.lean#L84) · [第 3 条 · 列明手段与对应事项核对](条文补录9001.lean#L236) · [第 4 条 · 正向行为及其限定核对](条文补录7601.lean#L1228) · [第 5 条 · 并列两项任务](条文补录1102.lean#L65) · [第 6 条 · 建立与健全事项](条文补录1601.lean#L1663) · [第 7 条 · 乡镇和街道职责](条文补录701.lean#L1106) · [第 8 条 · 工作措施与目标分列核对](条文补录10401.lean#L2007) · [第 9 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1380) · [第 10 条 · 鼓励与支持事项](条文补录1502.lean#L96) · [第 11 条 · 鼓励与支持事项](条文补录1502.lean#L110) · [第 12 条 · 对字限定与同案行为核对](条文补录8101.lean#L506) · [第 13 条 · 前件合读与履行义务](条文补录15302.lean#L1055) · [第 14 条 · 组织实施主体](条文补录2201.lean#L1000) · [第 15 条 · 政策表述与事项](条文补录1902.lean#L461) · [第 16 条 · 条件义务](条文补录402.lean#L1497) · [第 17 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L760) · [第 18 条 · 主体许可行为](条文补录901.lean#L1689) · [第 19 条 · 并列原则核对](条文补录1401.lean#L1053) · [20](北京市非物质文化遗产条例.lean#L11) · [第 21 条 · 登记备案要求](条文补录2401.lean#L583) · [22](北京市非物质文化遗产条例.lean#L31) · [23](北京市非物质文化遗产条例.lean#L53) · [第 24 条 · 两类引用要求核对](条文补录5201.lean#L852) · [第 25 条 · 清单义务适用](条文补录2001.lean#L447) · [第 26 条 · 分句条件义务](条文补录602.lean#L1184) · [第 27 条 · 分项义务](条文补录302.lean#L1480) · [第 28 条 · 分项义务](条文补录302.lean#L1501) · [第 29 条 · 并列两项任务](条文补录1102.lean#L78) · [第 30 条 · 按项核对办理要求](条文补录9301.lean#L760) · [第 31 条 · 会同办理义务核对](条文补录4401.lean#L156) · [第 32 条 · 制度和政策行动的记录与成效分核](条文补录17901.lean#L1285) · [第 33 条 · 制定编制主体](条文补录2201.lean#L1013) · [第 34 条 · 制定编制主体](条文补录2201.lean#L1026) · [第 35 条 · 会同机构与办理环节](条文补录7501.lean#L281) · [第 36 条 · 支持职责核对](条文补录2801.lean#L1287) · [第 37 条 · 应为事项正反记录核对](条文补录9701.lean#L1732) · [第 38 条 · 纳入或列入事项](条文补录1601.lean#L1676) · [第 39 条 · 鼓励事项](条文补录1502.lean#L124) · [第 40 条 · 并列三项任务](条文补录1102.lean#L91) · [第 41 条 · 层级履行核对](条文补录4701.lean#L523) · [第 42 条 · 层级履行核对](条文补录4701.lean#L538) · [第 43 条 · 遵照依据核对](条文补录2701.lean#L805) · [第 44 条 · 明示途径核对](条文补录2701.lean#L818) · [第 45 条 · 义务](行为规范004.lean#L353) · [第 46 条 · 鼓励事项](条文补录1502.lean#L138) · [第 47 条 · 并列三项任务](条文补录1102.lean#L104) · [第 48 条 · 建立或设立事项](条文补录1601.lean#L1689) · [第 49 条 · 政策表述与事项](条文补录1902.lean#L475) · [第 50 条 · 鼓励事项](条文补录1502.lean#L152) · [第 51 条 · 政策表述与事项](条文补录1902.lean#L489) · [第 52 条 · 会同办理义务核对](条文补录4401.lean#L172) · [第 53 条 · 单独分句中的履行义务](条文补录16401.lean#L425) · [第 54 条 · 支持事项](条文补录1502.lean#L166) · [第 55 条 · 工作措施与目标分列核对](条文补录10401.lean#L2026) · [第 56 条 · 可选办理方式](条文补录3101.lean#L824) · [第 57 条 · 列举行为择一核对](条文补录4201.lean#L459) · [第 58 条 · 明示承办与办理环节](条文补录6501.lean#L794) · [第 59 条 · 责令事项核对](条文补录2601.lean#L348) · [第 60 条 · 有外部责任规定时转引](条文补录10501.lean#L107) · [第 61 条 · 施行日](条文补录14202.lean#L126) |
| [北京经济技术开发区条例](原文/北京经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb) | 26 | [第 1 条 · 并列立法目的与制定依据](条文补录7101.lean#L1136) · [第 2 条 · 本地文件明列的适用事项或地域](条文补录23901.lean#L25) · [第 3 条 · 鼓励事项](条文补录1502.lean#L180) · [第 5 条 · 正向行为及其限定核对](条文补录7601.lean#L1244) · [第 6 条 · 明列依据与可选行为核对](条文补录7401.lean#L551) · [第 7 条 · 规定要求核对](条文补录1401.lean#L1066) · [第 8 条 · 地方行动与政策成效分开记录](条文补录15601.lean#L1399) · [第 9 条 · 连续编号分项核对·列举事项的分项归属](条文补录15401.lean#L777) · [第 10 条 · 并列两项任务](条文补录1102.lean#L117) · [11](北京经济技术开发区条例.lean#L11) · [第 12 条 · 经准许或通过后的事项时序](条文补录11201.lean#L12) · [第 13 条 · 分句条件义务](条文补录602.lean#L1197) · [第 14 条 · 指定主体实际经办的核对](条文补录13901.lean#L928) · [第 15 条 · 义务](行为规范004.lean#L360) · [第 16 条 · 义务](行为规范004.lean#L364) · [第 17 条 · 义务](行为规范004.lean#L368) · [第 18 条 · 两类引用要求核对](条文补录5201.lean#L867) · [第 19 条 · 清单权利适用](条文补录2001.lean#L461) · [第 21 条 · 许可条件与完整事项](条文补录2101.lean#L1104) · [第 24 条 · 主体许可行为](条文补录901.lean#L1702) · [第 25 条 · 明示承办与办理环节](条文补录6501.lean#L810) · [第 26 条 · 施行日](条文补录14202.lean#L140) |
| [中国（北京）自由贸易试验区条例](原文/中国（北京）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501801b5c531c1120) | 待核 | — |
| [关于议案的若干暂行规定](原文/关于议案的若干暂行规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287672d4345e) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cfd5c7026) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定](原文/北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998dd3d266823) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cf65c9d205499) | 待核 | — |
| [北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999d692a36933) | 待核 | — |
| [北京市反食品浪费规定](原文/北京市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9f347f902e2) | 待核 | — |

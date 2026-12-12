# 北京市地方性法规

[返回北京市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **174 件**。其中 167 件合计 **8,159 条**，7 件条数待核。已开始 84 件，含 385 条规则和 0 条施行日。

## 原文与 Lean 形式化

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

### [北京市实施《中华人民共和国动物防疫法》办法](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f)

国家库镜像公布日 2024-07-26，施行日 2025-01-01。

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

### [北京市实施《中华人民共和国文物保护法》办法](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6)

国家库镜像公布日 2019-11-27，施行日 2019-11-27。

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

### [北京市消防条例](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66)

国家库镜像公布日 2025-03-26，施行日 2025-05-01。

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

### [北京市绿化条例](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764)

国家库镜像公布日 2019-07-26，施行日 2019-07-26。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中关村国家自主创新示范区条例](原文/中关村国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D) | 68 | [2](中关村国家自主创新示范区条例.lean#L11) · [3](中关村国家自主创新示范区条例.lean#L32) |
| [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](原文/关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D) | 7 | [2](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10) |
| [北京中轴线世界文化遗产保护条例](原文/北京中轴线世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b) | 33 | [5](北京中轴线世界文化遗产保护条例.lean#L12) · [8](北京中轴线世界文化遗产保护条例.lean#L39) |
| [北京历史文化名城保护条例](原文/北京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1) | 77 | [70](北京历史文化名城保护条例.lean#L13) · [71](北京历史文化名城保护条例.lean#L43) · [72](北京历史文化名城保护条例.lean#L67) · [73](北京历史文化名城保护条例.lean#L98) · [74](北京历史文化名城保护条例.lean#L129) |
| [北京市专业技术人员继续教育规定](原文/北京市专业技术人员继续教育规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77) | 19 | [2](北京市专业技术人员继续教育规定.lean#L11) · [6](北京市专业技术人员继续教育规定.lean#L34) · [10](北京市专业技术人员继续教育规定.lean#L53) · [16](北京市专业技术人员继续教育规定.lean#L70) |
| [北京市专利保护和促进条例](原文/北京市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e) | 51 | [47](北京市专利保护和促进条例.lean#L13) |
| [北京市中医药条例](原文/北京市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b) | 59 | [56](北京市中医药条例.lean#L13) |
| [北京市人口与计划生育条例](原文/北京市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523) | 42 | [39](北京市人口与计划生育条例.lean#L13) |
| [北京市优化营商环境条例](原文/北京市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed) | 94 | [47](北京市优化营商环境条例.lean#L13) |
| [北京市住房租赁条例](原文/北京市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa) | 75 | [15](北京市住房租赁条例.lean#L11) · [17](北京市住房租赁条例.lean#L44) · [36](北京市住房租赁条例.lean#L61) · [46](北京市住房租赁条例.lean#L86) · [52](北京市住房租赁条例.lean#L102) |
| [北京市体育设施管理条例](原文/北京市体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf) | 29 | [10](北京市体育设施管理条例.lean#L11) · [15](北京市体育设施管理条例.lean#L29) · [20](北京市体育设施管理条例.lean#L62) |
| [北京市促进科技成果转化条例](原文/北京市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e) | 45 | [40](北京市促进科技成果转化条例.lean#L13) · [42](北京市促进科技成果转化条例.lean#L30) |
| [北京市全民健身条例](原文/北京市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1) | 43 | [17](北京市全民健身条例.lean#L11) · [19](北京市全民健身条例.lean#L30) · [22](北京市全民健身条例.lean#L58) |
| [北京市公园条例](原文/北京市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef) | 61 | [19](北京市公园条例.lean#L11) · [20](北京市公园条例.lean#L37) · [24](北京市公园条例.lean#L67) · [43](北京市公园条例.lean#L92) |
| [北京市养犬管理规定](原文/北京市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1) | 35 | [9](北京市养犬管理规定.lean#L10) · [11](北京市养犬管理规定.lean#L27) · [15](北京市养犬管理规定.lean#L58) · [16](北京市养犬管理规定.lean#L76) · [33](北京市养犬管理规定.lean#L96) |
| [北京市养老服务条例](原文/北京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e) | 77 | [69](北京市养老服务条例.lean#L13) · [70](北京市养老服务条例.lean#L37) |
| [北京市农业机械化促进条例](原文/北京市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b) | 47 | [45](北京市农业机械化促进条例.lean#L13) · [46](北京市农业机械化促进条例.lean#L30) |
| [北京市单用途预付卡管理条例](原文/北京市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e) | 35 | [16](北京市单用途预付卡管理条例.lean#L11) · [17](北京市单用途预付卡管理条例.lean#L30) · [25](北京市单用途预付卡管理条例.lean#L66) · [28](北京市单用途预付卡管理条例.lean#L82) |
| [北京市危险废物污染环境防治条例](原文/北京市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955) | 52 | [36](北京市危险废物污染环境防治条例.lean#L13) · [38](北京市危险废物污染环境防治条例.lean#L46) · [40](北京市危险废物污染环境防治条例.lean#L63) · [42](北京市危险废物污染环境防治条例.lean#L92) |
| [北京市古树名木保护管理条例](原文/北京市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf) | 26 | [2](北京市古树名木保护管理条例.lean#L11) · [10](北京市古树名木保护管理条例.lean#L29) · [15](北京市古树名木保护管理条例.lean#L49) · [20](北京市古树名木保护管理条例.lean#L71) |
| [北京市司法鉴定管理条例](原文/北京市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d) | 40 | [35](北京市司法鉴定管理条例.lean#L13) |
| [北京市国际交往语言环境建设条例](原文/北京市国际交往语言环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb) | 35 | [30](北京市国际交往语言环境建设条例.lean#L13) · [31](北京市国际交往语言环境建设条例.lean#L30) · [32](北京市国际交往语言环境建设条例.lean#L47) · [33](北京市国际交往语言环境建设条例.lean#L69) |
| [北京市图书馆条例](原文/北京市图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1) | 45 | [17](北京市图书馆条例.lean#L10) · [21](北京市图书馆条例.lean#L47) · [22](北京市图书馆条例.lean#L85) · [30](北京市图书馆条例.lean#L107) · [40](北京市图书馆条例.lean#L128) |
| [北京市土壤污染防治条例](原文/北京市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c) | 57 | [47](北京市土壤污染防治条例.lean#L13) · [48](北京市土壤污染防治条例.lean#L30) · [49](北京市土壤污染防治条例.lean#L58) · [50](北京市土壤污染防治条例.lean#L80) · [51](北京市土壤污染防治条例.lean#L97) · [52](北京市土壤污染防治条例.lean#L123) · [53](北京市土壤污染防治条例.lean#L149) · [54](北京市土壤污染防治条例.lean#L166) · [55](北京市土壤污染防治条例.lean#L192) · [56](北京市土壤污染防治条例.lean#L214) |
| [北京市地方金融监督管理条例](原文/北京市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5) | 57 | [46](北京市地方金融监督管理条例.lean#L13) · [47](北京市地方金融监督管理条例.lean#L30) · [48](北京市地方金融监督管理条例.lean#L47) · [49](北京市地方金融监督管理条例.lean#L64) · [50](北京市地方金融监督管理条例.lean#L81) · [51](北京市地方金融监督管理条例.lean#L98) · [52](北京市地方金融监督管理条例.lean#L118) · [53](北京市地方金融监督管理条例.lean#L135) · [55](北京市地方金融监督管理条例.lean#L152) |
| [北京市城乡规划条例](原文/北京市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0) | 93 | [81](北京市城乡规划条例.lean#L13) · [85](北京市城乡规划条例.lean#L39) |
| [北京市大气污染防治条例](原文/北京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b) | 126 | [91](北京市大气污染防治条例.lean#L13) · [92](北京市大气污染防治条例.lean#L36) · [93](北京市大气污染防治条例.lean#L58) · [94](北京市大气污染防治条例.lean#L80) · [95](北京市大气污染防治条例.lean#L97) · [96](北京市大气污染防治条例.lean#L120) · [97](北京市大气污染防治条例.lean#L143) · [98](北京市大气污染防治条例.lean#L160) · [99](北京市大气污染防治条例.lean#L182) · [100](北京市大气污染防治条例.lean#L199) · [101](北京市大气污染防治条例.lean#L216) · [103](北京市大气污染防治条例.lean#L233) · [105](北京市大气污染防治条例.lean#L251) · [106](北京市大气污染防治条例.lean#L274) · [107](北京市大气污染防治条例.lean#L291) · [108](北京市大气污染防治条例.lean#L308) · [109](北京市大气污染防治条例.lean#L331) · [110](北京市大气污染防治条例.lean#L348) · [112](北京市大气污染防治条例.lean#L379) · [113](北京市大气污染防治条例.lean#L397) · [114](北京市大气污染防治条例.lean#L414) · [116](北京市大气污染防治条例.lean#L432) · [117](北京市大气污染防治条例.lean#L449) · [119](北京市大气污染防治条例.lean#L466) · [120](北京市大气污染防治条例.lean#L483) · [121](北京市大气污染防治条例.lean#L505) · [122](北京市大气污染防治条例.lean#L522) · [123](北京市大气污染防治条例.lean#L539) · [124](北京市大气污染防治条例.lean#L556) |
| [北京市学前教育条例](原文/北京市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7) | 29 | [13](北京市学前教育条例.lean#L11) · [14](北京市学前教育条例.lean#L37) · [16](北京市学前教育条例.lean#L69) · [19](北京市学前教育条例.lean#L85) |
| [北京市安全生产条例](原文/北京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2) | 66 | [58](北京市安全生产条例.lean#L13) · [59](北京市安全生产条例.lean#L37) · [60](北京市安全生产条例.lean#L59) · [62](北京市安全生产条例.lean#L81) |
| [北京市宗教事务条例](原文/北京市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf) | 48 | [46](北京市宗教事务条例.lean#L13) · [47](北京市宗教事务条例.lean#L34) |
| [北京市实施《中华人民共和国义务教育法》办法](原文/北京市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22) | 60 | [8](北京市实施《中华人民共和国义务教育法》办法.lean#L11) · [10](北京市实施《中华人民共和国义务教育法》办法.lean#L34) · [11](北京市实施《中华人民共和国义务教育法》办法.lean#L54) · [12](北京市实施《中华人民共和国义务教育法》办法.lean#L90) |
| [北京市实施《中华人民共和国动物防疫法》办法](原文/北京市实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f) | 27 | [23](北京市实施《中华人民共和国动物防疫法》办法.lean#L13) · [24](北京市实施《中华人民共和国动物防疫法》办法.lean#L40) · [25](北京市实施《中华人民共和国动物防疫法》办法.lean#L57) |
| [北京市实施《中华人民共和国反恐怖主义法》办法](原文/北京市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89) | 41 | [36](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L13) · [37](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L31) · [39](北京市实施《中华人民共和国反恐怖主义法》办法.lean#L48) |
| [北京市实施《中华人民共和国文物保护法》办法](原文/北京市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6) | 30 | [28](北京市实施《中华人民共和国文物保护法》办法.lean#L13) · [29](北京市实施《中华人民共和国文物保护法》办法.lean#L34) |
| [北京市实施《中华人民共和国森林法》办法](原文/北京市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f) | 38 | [36](北京市实施《中华人民共和国森林法》办法.lean#L13) |
| [北京市实施《中华人民共和国母婴保健法》办法](原文/北京市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61) | 39 | [36](北京市实施《中华人民共和国母婴保健法》办法.lean#L13) |
| [北京市实施《中华人民共和国水法》办法](原文/北京市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae) | 48 | [44](北京市实施《中华人民共和国水法》办法.lean#L13) · [45](北京市实施《中华人民共和国水法》办法.lean#L30) · [46](北京市实施《中华人民共和国水法》办法.lean#L47) · [47](北京市实施《中华人民共和国水法》办法.lean#L64) |
| [北京市实施《中华人民共和国节约能源法》办法](原文/北京市实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e) | 70 | [66](北京市实施《中华人民共和国节约能源法》办法.lean#L13) · [67](北京市实施《中华人民共和国节约能源法》办法.lean#L30) · [69](北京市实施《中华人民共和国节约能源法》办法.lean#L47) |
| [北京市实施《中华人民共和国道路交通安全法》办法](原文/北京市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d) | 111 | [108](北京市实施《中华人民共和国道路交通安全法》办法.lean#L13) |
| [北京市实施《中华人民共和国防洪法》办法](原文/北京市实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e) | 48 | [45](北京市实施《中华人民共和国防洪法》办法.lean#L13) |
| [北京市实施《中华人民共和国防震减灾法》规定](原文/北京市实施《中华人民共和国防震减灾法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93) | 30 | [28](北京市实施《中华人民共和国防震减灾法》规定.lean#L13) |
| [北京市实验动物管理条例](原文/北京市实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de) | 41 | [35](北京市实验动物管理条例.lean#L13) · [38](北京市实验动物管理条例.lean#L30) |
| [北京市小规模食品生产经营管理规定](原文/北京市小规模食品生产经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943) | 31 | [22](北京市小规模食品生产经营管理规定.lean#L13) · [23](北京市小规模食品生产经营管理规定.lean#L45) · [24](北京市小规模食品生产经营管理规定.lean#L67) · [25](北京市小规模食品生产经营管理规定.lean#L91) · [26](北京市小规模食品生产经营管理规定.lean#L108) · [27](北京市小规模食品生产经营管理规定.lean#L130) · [28](北京市小规模食品生产经营管理规定.lean#L152) · [29](北京市小规模食品生产经营管理规定.lean#L174) |
| [北京市市容环境卫生条例](原文/北京市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352) | 67 | [24](北京市市容环境卫生条例.lean#L13) · [26](北京市市容环境卫生条例.lean#L31) · [27](北京市市容环境卫生条例.lean#L55) · [31](北京市市容环境卫生条例.lean#L75) · [34](北京市市容环境卫生条例.lean#L93) · [35](北京市市容环境卫生条例.lean#L110) · [36](北京市市容环境卫生条例.lean#L140) · [38](北京市市容环境卫生条例.lean#L158) · [39](北京市市容环境卫生条例.lean#L176) · [41](北京市市容环境卫生条例.lean#L199) · [43](北京市市容环境卫生条例.lean#L230) · [44](北京市市容环境卫生条例.lean#L250) · [45](北京市市容环境卫生条例.lean#L268) · [46](北京市市容环境卫生条例.lean#L285) · [47](北京市市容环境卫生条例.lean#L302) · [48](北京市市容环境卫生条例.lean#L319) · [50](北京市市容环境卫生条例.lean#L336) · [51](北京市市容环境卫生条例.lean#L360) · [53](北京市市容环境卫生条例.lean#L377) · [55](北京市市容环境卫生条例.lean#L400) · [57](北京市市容环境卫生条例.lean#L417) · [58](北京市市容环境卫生条例.lean#L436) · [60](北京市市容环境卫生条例.lean#L460) · [61](北京市市容环境卫生条例.lean#L479) |
| [北京市建筑绿色发展条例](原文/北京市建筑绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758) | 61 | [53](北京市建筑绿色发展条例.lean#L13) · [54](北京市建筑绿色发展条例.lean#L39) · [56](北京市建筑绿色发展条例.lean#L56) · [57](北京市建筑绿色发展条例.lean#L73) · [59](北京市建筑绿色发展条例.lean#L90) |
| [北京市征兵工作条例](原文/北京市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b) | 45 | [41](北京市征兵工作条例.lean#L13) |
| [北京市志愿服务促进条例](原文/北京市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88) | 50 | [18](北京市志愿服务促进条例.lean#L11) · [19](北京市志愿服务促进条例.lean#L63) · [41](北京市志愿服务促进条例.lean#L95) · [49](北京市志愿服务促进条例.lean#L111) |
| [北京市户外广告设施、牌匾标识和标语宣传品设置管理条例](原文/北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295) | 57 | [49](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L13) · [50](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L32) · [54](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L49) · [55](北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.lean#L67) |
| [北京市房屋建筑使用安全条例](原文/北京市房屋建筑使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19) | 53 | [45](北京市房屋建筑使用安全条例.lean#L13) · [46](北京市房屋建筑使用安全条例.lean#L30) · [47](北京市房屋建筑使用安全条例.lean#L75) · [48](北京市房屋建筑使用安全条例.lean#L92) · [49](北京市房屋建筑使用安全条例.lean#L109) · [50](北京市房屋建筑使用安全条例.lean#L136) · [51](北京市房屋建筑使用安全条例.lean#L158) |
| [北京市技术市场条例](原文/北京市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb) | 39 | [35](北京市技术市场条例.lean#L13) |
| [北京市招标投标条例](原文/北京市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884) | 51 | [48](北京市招标投标条例.lean#L13) · [49](北京市招标投标条例.lean#L30) |
| [北京市接诉即办工作条例](原文/北京市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e) | 38 | [12](北京市接诉即办工作条例.lean#L10) · [14](北京市接诉即办工作条例.lean#L44) · [15](北京市接诉即办工作条例.lean#L68) · [29](北京市接诉即办工作条例.lean#L97) |
| [北京市控制吸烟条例](原文/北京市控制吸烟条例.md) | [法源](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html) | 30 | [14](北京市控制吸烟条例.lean#L11) · [25](北京市控制吸烟条例.lean#L25) |
| [北京市文明行为促进条例](原文/北京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866) | 63 | [58](北京市文明行为促进条例.lean#L13) |
| [北京市旅游条例](原文/北京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716) | 84 | [66](北京市旅游条例.lean#L13) · [67](北京市旅游条例.lean#L31) · [71](北京市旅游条例.lean#L48) · [74](北京市旅游条例.lean#L65) · [75](北京市旅游条例.lean#L88) · [78](北京市旅游条例.lean#L105) · [80](北京市旅游条例.lean#L122) · [81](北京市旅游条例.lean#L145) |
| [北京市无人驾驶航空器管理规定](原文/北京市无人驾驶航空器管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a) | 12 | [8](北京市无人驾驶航空器管理规定.lean#L13) |
| [北京市无障碍环境建设条例](原文/北京市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831) | 43 | [37](北京市无障碍环境建设条例.lean#L13) · [40](北京市无障碍环境建设条例.lean#L30) |
| [北京市未成年人保护条例](原文/北京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0) | 68 | [63](北京市未成年人保护条例.lean#L13) · [65](北京市未成年人保护条例.lean#L30) · [66](北京市未成年人保护条例.lean#L52) · [67](北京市未成年人保护条例.lean#L74) |
| [北京市机动车停车条例](原文/北京市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c) | 43 | [12](北京市机动车停车条例.lean#L11) · [22](北京市机动车停车条例.lean#L33) · [32](北京市机动车停车条例.lean#L57) · [33](北京市机动车停车条例.lean#L89) · [40](北京市机动车停车条例.lean#L117) |
| [北京市机动车和非道路移动机械排放污染防治条例](原文/北京市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977) | 51 | [36](北京市机动车和非道路移动机械排放污染防治条例.lean#L13) · [38](北京市机动车和非道路移动机械排放污染防治条例.lean#L31) · [39](北京市机动车和非道路移动机械排放污染防治条例.lean#L49) · [41](北京市机动车和非道路移动机械排放污染防治条例.lean#L68) · [44](北京市机动车和非道路移动机械排放污染防治条例.lean#L90) · [46](北京市机动车和非道路移动机械排放污染防治条例.lean#L107) |
| [北京市查处非法客运若干规定](原文/北京市查处非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0) | 16 | [3](北京市查处非法客运若干规定.lean#L13) · [4](北京市查处非法客运若干规定.lean#L31) · [7](北京市查处非法客运若干规定.lean#L48) · [8](北京市查处非法客运若干规定.lean#L65) |
| [北京市水土保持条例](原文/北京市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808) | 41 | [36](北京市水土保持条例.lean#L13) · [37](北京市水土保持条例.lean#L35) · [38](北京市水土保持条例.lean#L53) · [39](北京市水土保持条例.lean#L70) · [40](北京市水土保持条例.lean#L87) |
| [北京市水污染防治条例](原文/北京市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876) | 95 | [79](北京市水污染防治条例.lean#L13) · [80](北京市水污染防治条例.lean#L32) · [81](北京市水污染防治条例.lean#L50) · [82](北京市水污染防治条例.lean#L70) · [83](北京市水污染防治条例.lean#L87) · [84](北京市水污染防治条例.lean#L121) · [85](北京市水污染防治条例.lean#L143) · [86](北京市水污染防治条例.lean#L165) · [87](北京市水污染防治条例.lean#L187) · [88](北京市水污染防治条例.lean#L206) · [89](北京市水污染防治条例.lean#L223) · [91](北京市水污染防治条例.lean#L243) |
| [北京市河湖保护管理条例](原文/北京市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363) | 48 | [38](北京市河湖保护管理条例.lean#L13) · [39](北京市河湖保护管理条例.lean#L30) · [40](北京市河湖保护管理条例.lean#L66) · [41](北京市河湖保护管理条例.lean#L89) · [42](北京市河湖保护管理条例.lean#L106) · [43](北京市河湖保护管理条例.lean#L123) · [44](北京市河湖保护管理条例.lean#L140) |
| [北京市法律援助条例](原文/北京市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd) | 39 | [26](北京市法律援助条例.lean#L10) · [27](北京市法律援助条例.lean#L32) · [29](北京市法律援助条例.lean#L58) · [30](北京市法律援助条例.lean#L91) |
| [北京市消防条例](原文/北京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66) | 104 | [92](北京市消防条例.lean#L13) · [93](北京市消防条例.lean#L30) · [94](北京市消防条例.lean#L56) · [95](北京市消防条例.lean#L84) · [96](北京市消防条例.lean#L101) · [97](北京市消防条例.lean#L131) · [98](北京市消防条例.lean#L153) · [99](北京市消防条例.lean#L174) · [100](北京市消防条例.lean#L196) |
| [北京市湿地保护条例](原文/北京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f) | 46 | [39](北京市湿地保护条例.lean#L13) · [43](北京市湿地保护条例.lean#L30) |
| [北京市烟花爆竹安全管理规定](原文/北京市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983) | 25 | [21](北京市烟花爆竹安全管理规定.lean#L13) · [22](北京市烟花爆竹安全管理规定.lean#L49) |
| [北京市燃气管理条例](原文/北京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4) | 72 | [55](北京市燃气管理条例.lean#L13) · [57](北京市燃气管理条例.lean#L36) · [59](北京市燃气管理条例.lean#L68) · [60](北京市燃气管理条例.lean#L85) · [61](北京市燃气管理条例.lean#L103) · [62](北京市燃气管理条例.lean#L120) · [63](北京市燃气管理条例.lean#L144) · [64](北京市燃气管理条例.lean#L167) · [65](北京市燃气管理条例.lean#L184) · [66](北京市燃气管理条例.lean#L201) |
| [北京市物业管理条例](原文/北京市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07) | 104 | [90](北京市物业管理条例.lean#L13) · [91](北京市物业管理条例.lean#L30) · [92](北京市物业管理条例.lean#L47) · [93](北京市物业管理条例.lean#L64) · [94](北京市物业管理条例.lean#L81) · [95](北京市物业管理条例.lean#L98) · [97](北京市物业管理条例.lean#L115) · [98](北京市物业管理条例.lean#L132) · [99](北京市物业管理条例.lean#L202) · [100](北京市物业管理条例.lean#L219) |
| [北京市生活垃圾管理条例](原文/北京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657) | 79 | [66](北京市生活垃圾管理条例.lean#L13) · [67](北京市生活垃圾管理条例.lean#L44) · [68](北京市生活垃圾管理条例.lean#L66) · [69](北京市生活垃圾管理条例.lean#L90) · [70](北京市生活垃圾管理条例.lean#L113) · [71](北京市生活垃圾管理条例.lean#L136) · [72](北京市生活垃圾管理条例.lean#L164) · [73](北京市生活垃圾管理条例.lean#L181) · [74](北京市生活垃圾管理条例.lean#L198) · [75](北京市生活垃圾管理条例.lean#L222) |
| [北京市知识产权保护条例](原文/北京市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e) | 57 | [54](北京市知识产权保护条例.lean#L13) · [55](北京市知识产权保护条例.lean#L35) |
| [北京市禁毒条例](原文/北京市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6) | 50 | [45](北京市禁毒条例.lean#L13) · [46](北京市禁毒条例.lean#L36) · [48](北京市禁毒条例.lean#L53) · [49](北京市禁毒条例.lean#L70) |
| [北京市种子条例](原文/北京市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173) | 56 | [51](北京市种子条例.lean#L13) · [53](北京市种子条例.lean#L30) |
| [北京市绿化条例](原文/北京市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764) | 77 | [64](北京市绿化条例.lean#L13) · [65](北京市绿化条例.lean#L30) · [66](北京市绿化条例.lean#L47) · [67](北京市绿化条例.lean#L64) · [68](北京市绿化条例.lean#L86) |
| [北京市自动驾驶汽车条例](原文/北京市自动驾驶汽车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1) | 48 | [44](北京市自动驾驶汽车条例.lean#L13) · [45](北京市自动驾驶汽车条例.lean#L30) · [46](北京市自动驾驶汽车条例.lean#L47) |
| [北京市节水条例](原文/北京市节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8) | 71 | [58](北京市节水条例.lean#L13) · [59](北京市节水条例.lean#L35) · [61](北京市节水条例.lean#L52) · [63](北京市节水条例.lean#L69) · [64](北京市节水条例.lean#L99) · [65](北京市节水条例.lean#L122) · [66](北京市节水条例.lean#L154) · [67](北京市节水条例.lean#L171) · [68](北京市节水条例.lean#L188) · [69](北京市节水条例.lean#L210) |
| [北京市规章设定罚款限额规定](原文/北京市规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98) | 5 | [2](北京市规章设定罚款限额规定.lean#L10) · [3](北京市规章设定罚款限额规定.lean#L28) · [4](北京市规章设定罚款限额规定.lean#L46) |
| [北京市轨道交通运营安全条例](原文/北京市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843) | 78 | [54](北京市轨道交通运营安全条例.lean#L13) · [55](北京市轨道交通运营安全条例.lean#L35) · [56](北京市轨道交通运营安全条例.lean#L52) · [57](北京市轨道交通运营安全条例.lean#L69) · [58](北京市轨道交通运营安全条例.lean#L86) · [59](北京市轨道交通运营安全条例.lean#L104) · [60](北京市轨道交通运营安全条例.lean#L131) · [61](北京市轨道交通运营安全条例.lean#L157) · [62](北京市轨道交通运营安全条例.lean#L183) · [63](北京市轨道交通运营安全条例.lean#L200) · [64](北京市轨道交通运营安全条例.lean#L226) · [65](北京市轨道交通运营安全条例.lean#L248) · [66](北京市轨道交通运营安全条例.lean#L270) · [67](北京市轨道交通运营安全条例.lean#L292) · [68](北京市轨道交通运营安全条例.lean#L309) · [69](北京市轨道交通运营安全条例.lean#L331) · [70](北京市轨道交通运营安全条例.lean#L359) · [71](北京市轨道交通运营安全条例.lean#L376) |
| [北京市道路运输条例](原文/北京市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc) | 71 | [55](北京市道路运输条例.lean#L13) · [56](北京市道路运输条例.lean#L30) · [59](北京市道路运输条例.lean#L47) · [60](北京市道路运输条例.lean#L71) · [62](北京市道路运输条例.lean#L88) · [63](北京市道路运输条例.lean#L105) |
| [北京市野生动物保护管理条例](原文/北京市野生动物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c) | 46 | [36](北京市野生动物保护管理条例.lean#L13) · [37](北京市野生动物保护管理条例.lean#L31) · [39](北京市野生动物保护管理条例.lean#L48) · [40](北京市野生动物保护管理条例.lean#L65) · [41](北京市野生动物保护管理条例.lean#L84) |
| [北京市长城保护条例](原文/北京市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8) | 38 | [22](北京市长城保护条例.lean#L13) |
| [北京市院前医疗急救服务条例](原文/北京市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8) | 65 | [52](北京市院前医疗急救服务条例.lean#L13) · [54](北京市院前医疗急救服务条例.lean#L30) · [55](北京市院前医疗急救服务条例.lean#L47) · [56](北京市院前医疗急救服务条例.lean#L69) · [57](北京市院前医疗急救服务条例.lean#L86) · [58](北京市院前医疗急救服务条例.lean#L103) |
| [北京市非机动车管理条例](原文/北京市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2) | 55 | [11](北京市非机动车管理条例.lean#L11) · [15](北京市非机动车管理条例.lean#L32) · [16](北京市非机动车管理条例.lean#L57) · [24](北京市非机动车管理条例.lean#L84) |
| [中国（北京）自由贸易试验区条例](原文/中国（北京）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501801b5c531c1120) | 待核 | — |
| [关于议案的若干暂行规定](原文/关于议案的若干暂行规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287672d4345e) | 待核 | — |
| [北京国际商事仲裁中心建设条例](原文/北京国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782) | 34 | — |
| [北京国际科技创新中心建设条例](原文/北京国际科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb) | 76 | — |
| [北京城市副中心条例](原文/北京城市副中心条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de) | 65 | — |
| [北京市中小学生人身伤害事故预防与处理条例](原文/北京市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25) | 32 | — |
| [北京市乡、民族乡、镇人民代表大会工作条例](原文/北京市乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af) | 53 | — |
| [北京市乡村振兴促进条例](原文/北京市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422) | 62 | — |
| [北京市人大常委会组成人员守则](原文/北京市人大常委会组成人员守则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8) | 14 | — |
| [北京市人民代表大会代表建议、批评和意见办理条例](原文/北京市人民代表大会代表建议、批评和意见办理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1) | 37 | — |
| [北京市人民代表大会代表视察办法](原文/北京市人民代表大会代表视察办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30) | 17 | — |
| [北京市人民代表大会常务委员会任免国家机关工作人员条例](原文/北京市人民代表大会常务委员会任免国家机关工作人员条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15c518fa5ee7) | 30 | — |
| [北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市应税大气污染物和水污染物环境保护税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cfd5c7026) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定](原文/北京市人民代表大会常务委员会关于北京市第十五届人民代表大会第二次会议召开时间的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998dd3d266823) | 待核 | — |
| [北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定](原文/北京市人民代表大会常务委员会关于北京市耕地占用税适用税额的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cf65c9d205499) | 待核 | — |
| [北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定](原文/北京市人民代表大会常务委员会关于市人民政府机构改革涉及地方性法规规定的行政机关职责调整问题的决定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999d692a36933) | 待核 | — |
| [北京市人民代表大会常务委员会讨论、决定重大事项的规定](原文/北京市人民代表大会常务委员会讨论、决定重大事项的规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828ad766b7b) | 24 | — |
| [北京市人民代表大会常务委员会议事规则](原文/北京市人民代表大会常务委员会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9) | 57 | — |
| [北京市人民代表大会常务委员会财政经济工作监督办法](原文/北京市人民代表大会常务委员会财政经济工作监督办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688) | 80 | — |
| [北京市人民代表大会议事规则](原文/北京市人民代表大会议事规则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de) | 65 | — |
| [北京市人民防空条例](原文/北京市人民防空条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42) | 50 | — |
| [北京市促进中小企业发展条例](原文/北京市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea) | 52 | — |
| [北京市促进私营个体经济发展条例](原文/北京市促进私营个体经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34) | 43 | — |
| [北京市保守国家秘密条例](原文/北京市保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172) | 41 | — |
| [北京市信访条例](原文/北京市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e) | 70 | — |
| [北京市公共文化服务保障条例](原文/北京市公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81) | 67 | — |
| [北京市公路条例](原文/北京市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b) | 62 | — |
| [北京市农村股份合作企业暂行条例](原文/北京市农村股份合作企业暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7) | 62 | — |
| [北京市农村集体资产管理条例](原文/北京市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265) | 40 | — |
| [北京市出租汽车管理条例](原文/北京市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4) | 38 | — |
| [北京市制定地方性法规条例](原文/北京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0) | 76 | — |
| [北京市区、乡、民族乡、镇人民代表大会代表选举实施细则](原文/北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301) | 68 | — |
| [北京市医院安全秩序管理规定](原文/北京市医院安全秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc) | 31 | — |
| [北京市反食品浪费规定](原文/北京市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9f347f902e2) | 待核 | — |
| [北京市可再生能源开发利用条例](原文/北京市可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d) | 38 | — |
| [北京市各级人民代表大会常务委员会监督条例](原文/北京市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a) | 91 | — |
| [北京市各级人民代表大会常务委员会规范性文件备案审查条例](原文/北京市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb) | 45 | — |
| [北京市国家工作人员宪法宣誓组织办法](原文/北京市国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9) | 14 | — |
| [北京市城市基础设施特许经营条例](原文/北京市城市基础设施特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610) | 43 | — |
| [北京市城市更新条例](原文/北京市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf) | 59 | — |
| [北京市基本农田保护条例](原文/北京市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c) | 29 | — |
| [北京市外商投资条例](原文/北京市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d) | 44 | — |
| [北京市大型群众性活动安全管理条例](原文/北京市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e) | 43 | — |
| [北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d) | 56 | — |
| [北京市实施《中华人民共和国农业技术推广法》办法](原文/北京市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e) | 30 | — |
| [北京市实施《中华人民共和国农民专业合作社法》办法](原文/北京市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd) | 51 | — |
| [北京市实施《中华人民共和国国家通用语言文字法》若干规定](原文/北京市实施《中华人民共和国国家通用语言文字法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97) | 18 | — |
| [北京市实施《中华人民共和国国防教育法》办法](原文/北京市实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169) | 33 | — |
| [北京市实施《中华人民共和国城市居民委员会组织法》办法](原文/北京市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f) | 39 | — |
| [北京市实施《中华人民共和国妇女权益保障法》办法](原文/北京市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26) | 49 | — |
| [北京市实施《中华人民共和国工会法》办法](原文/北京市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe) | 57 | — |
| [北京市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/北京市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81) | 25 | — |
| [北京市实施《中华人民共和国村民委员会组织法》办法](原文/北京市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804) | 42 | — |
| [北京市实施《中华人民共和国档案法》办法](原文/北京市实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96) | 39 | — |
| [北京市实施《中华人民共和国残疾人保障法》办法](原文/北京市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935) | 65 | — |
| [北京市实施《中华人民共和国民办教育促进法》办法](原文/北京市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3) | 42 | — |
| [北京市实施《中华人民共和国气象法》办法](原文/北京市实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0) | 44 | — |
| [北京市实施《中华人民共和国消费者权益保护法》办法](原文/北京市实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e) | 26 | — |
| [北京市实施《中华人民共和国渔业法》办法](原文/北京市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c) | 29 | — |
| [北京市实施《中华人民共和国矿山安全法》办法](原文/北京市实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c) | 22 | — |
| [北京市实施《中华人民共和国突发事件应对法》办法](原文/北京市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d) | 68 | — |
| [北京市实施《中华人民共和国红十字会法》办法](原文/北京市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7) | 16 | — |
| [北京市实施《中华人民共和国职业教育法》办法](原文/北京市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc) | 32 | — |
| [北京市实施《中华人民共和国集会游行示威法》办法](原文/北京市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057) | 20 | — |
| [北京市审计条例](原文/北京市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94) | 37 | — |
| [北京市少数民族权益保障条例](原文/北京市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224) | 41 | — |
| [北京市就业援助规定](原文/北京市就业援助规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c) | 22 | — |
| [北京市建设工程质量条例](原文/北京市建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde) | 106 | — |
| [北京市推进京津冀社会保障卡一卡通规定](原文/北京市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05) | 26 | — |
| [北京市数字经济促进条例](原文/北京市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67) | 58 | — |
| [北京市殡葬管理条例](原文/北京市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d) | 41 | — |
| [北京市民兵预备役工作条例](原文/北京市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd) | 22 | — |
| [北京市气象灾害防御条例](原文/北京市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc) | 49 | — |
| [北京市永定河保护条例](原文/北京市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5) | 69 | — |
| [北京市测绘条例](原文/北京市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce) | 55 | — |
| [北京市献血条例](原文/北京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74) | 49 | — |
| [北京市生态涵养区生态保护和绿色发展条例](原文/北京市生态涵养区生态保护和绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a) | 55 | — |
| [北京市生活饮用水卫生监督管理条例](原文/北京市生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5) | 28 | — |
| [北京市矿产资源管理条例](原文/北京市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85) | 37 | — |
| [北京市禁止赌博条例](原文/北京市禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3) | 19 | — |
| [北京市科学技术普及条例](原文/北京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c) | 43 | — |
| [北京市突发公共卫生事件应急条例](原文/北京市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830) | 62 | — |
| [北京市精神卫生条例](原文/北京市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8) | 55 | — |
| [北京市统计条例](原文/北京市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d) | 39 | — |
| [北京市老年人权益保障条例](原文/北京市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d) | 45 | — |
| [北京市街道办事处条例](原文/北京市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce) | 50 | — |
| [北京市见义勇为人员奖励和保护条例](原文/北京市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118) | 25 | — |
| [北京市集体合同条例](原文/北京市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016) | 58 | — |
| [北京市非物质文化遗产条例](原文/北京市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912) | 61 | — |
| [北京经济技术开发区条例](原文/北京经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb) | 26 | — |

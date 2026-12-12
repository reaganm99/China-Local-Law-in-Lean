# 北京市地方性法规

[返回北京市](../) · [中国大陆地区总表](../../../README.md) · [全部原文](原文/) · [法规目录](#法规目录) · [统计口径](../../../SCOPE.md)

候选 **174 件**。其中 167 件合计 **8,159 条**，7 件条数待核。已开始 4 件，含 7 条规则和 0 条施行日。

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

## 法规目录

点击法规名称阅读本地原文，点击法源访问外部资料。手工核对的版本与目录快照可能不同。原文按国家库 ID 匹配，未逐件核定效力。条数待核的文件仍可阅读。

| 地方性法规 | 来源 | 可计条数 | 已形式化条号 |
|---|---|---:|---|
| [中关村国家自主创新示范区条例](原文/中关村国家自主创新示范区条例.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyODBjYTg3ODRkMjI%3D) | 68 | [2](中关村国家自主创新示范区条例.lean#L11) · [3](中关村国家自主创新示范区条例.lean#L32) |
| [关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定](原文/关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.md) | [法源](https://flk.npc.gov.cn/detail2.html?NDAyOGFiY2M2MTI3Nzc5MzAxNjEyN2Q4MDI4ZDE2ZmM%3D) | 7 | [2](关于市人民政府向市人民代表大会常务委员会报告重大事项的若干规定.lean#L10) |
| [北京中轴线世界文化遗产保护条例](原文/北京中轴线世界文化遗产保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b) | 33 | [5](北京中轴线世界文化遗产保护条例.lean#L12) · [8](北京中轴线世界文化遗产保护条例.lean#L39) |
| [北京市控制吸烟条例](原文/北京市控制吸烟条例.md) | [法源](https://www.beijing.gov.cn/zhengce/dfxfg/202111/t20211103_2528426.html) | 30 | [14](北京市控制吸烟条例.lean#L11) · [25](北京市控制吸烟条例.lean#L25) |
| [中国（北京）自由贸易试验区条例](原文/中国（北京）自由贸易试验区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9862501801b5c531c1120) | 待核 | — |
| [关于议案的若干暂行规定](原文/关于议案的若干暂行规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161287672d4345e) | 待核 | — |
| [北京历史文化名城保护条例](原文/北京历史文化名城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1) | 77 | — |
| [北京国际商事仲裁中心建设条例](原文/北京国际商事仲裁中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782) | 34 | — |
| [北京国际科技创新中心建设条例](原文/北京国际科技创新中心建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb) | 76 | — |
| [北京城市副中心条例](原文/北京城市副中心条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de) | 65 | — |
| [北京市专业技术人员继续教育规定](原文/北京市专业技术人员继续教育规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77) | 19 | — |
| [北京市专利保护和促进条例](原文/北京市专利保护和促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e) | 51 | — |
| [北京市中医药条例](原文/北京市中医药条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b) | 59 | — |
| [北京市中小学生人身伤害事故预防与处理条例](原文/北京市中小学生人身伤害事故预防与处理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25) | 32 | — |
| [北京市乡、民族乡、镇人民代表大会工作条例](原文/北京市乡、民族乡、镇人民代表大会工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af) | 53 | — |
| [北京市乡村振兴促进条例](原文/北京市乡村振兴促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422) | 62 | — |
| [北京市人口与计划生育条例](原文/北京市人口与计划生育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523) | 42 | — |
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
| [北京市优化营商环境条例](原文/北京市优化营商环境条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed) | 94 | — |
| [北京市住房租赁条例](原文/北京市住房租赁条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa) | 75 | — |
| [北京市体育设施管理条例](原文/北京市体育设施管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf) | 29 | — |
| [北京市促进中小企业发展条例](原文/北京市促进中小企业发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea) | 52 | — |
| [北京市促进私营个体经济发展条例](原文/北京市促进私营个体经济发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34) | 43 | — |
| [北京市促进科技成果转化条例](原文/北京市促进科技成果转化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e) | 45 | — |
| [北京市保守国家秘密条例](原文/北京市保守国家秘密条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172) | 41 | — |
| [北京市信访条例](原文/北京市信访条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e) | 70 | — |
| [北京市全民健身条例](原文/北京市全民健身条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1) | 43 | — |
| [北京市公共文化服务保障条例](原文/北京市公共文化服务保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81) | 67 | — |
| [北京市公园条例](原文/北京市公园条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef) | 61 | — |
| [北京市公路条例](原文/北京市公路条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b) | 62 | — |
| [北京市养犬管理规定](原文/北京市养犬管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1) | 35 | — |
| [北京市养老服务条例](原文/北京市养老服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e) | 77 | — |
| [北京市农业机械化促进条例](原文/北京市农业机械化促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b) | 47 | — |
| [北京市农村股份合作企业暂行条例](原文/北京市农村股份合作企业暂行条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7) | 62 | — |
| [北京市农村集体资产管理条例](原文/北京市农村集体资产管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265) | 40 | — |
| [北京市出租汽车管理条例](原文/北京市出租汽车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4) | 38 | — |
| [北京市制定地方性法规条例](原文/北京市制定地方性法规条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0) | 76 | — |
| [北京市区、乡、民族乡、镇人民代表大会代表选举实施细则](原文/北京市区、乡、民族乡、镇人民代表大会代表选举实施细则.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301) | 68 | — |
| [北京市医院安全秩序管理规定](原文/北京市医院安全秩序管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc) | 31 | — |
| [北京市单用途预付卡管理条例](原文/北京市单用途预付卡管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e) | 35 | — |
| [北京市危险废物污染环境防治条例](原文/北京市危险废物污染环境防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955) | 52 | — |
| [北京市反食品浪费规定](原文/北京市反食品浪费规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9f347f902e2) | 待核 | — |
| [北京市古树名木保护管理条例](原文/北京市古树名木保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf) | 26 | — |
| [北京市可再生能源开发利用条例](原文/北京市可再生能源开发利用条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d) | 38 | — |
| [北京市司法鉴定管理条例](原文/北京市司法鉴定管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d) | 40 | — |
| [北京市各级人民代表大会常务委员会监督条例](原文/北京市各级人民代表大会常务委员会监督条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a) | 91 | — |
| [北京市各级人民代表大会常务委员会规范性文件备案审查条例](原文/北京市各级人民代表大会常务委员会规范性文件备案审查条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb) | 45 | — |
| [北京市国家工作人员宪法宣誓组织办法](原文/北京市国家工作人员宪法宣誓组织办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9) | 14 | — |
| [北京市国际交往语言环境建设条例](原文/北京市国际交往语言环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb) | 35 | — |
| [北京市图书馆条例](原文/北京市图书馆条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1) | 45 | — |
| [北京市土壤污染防治条例](原文/北京市土壤污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c) | 57 | — |
| [北京市地方金融监督管理条例](原文/北京市地方金融监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5) | 57 | — |
| [北京市城乡规划条例](原文/北京市城乡规划条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0) | 93 | — |
| [北京市城市基础设施特许经营条例](原文/北京市城市基础设施特许经营条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610) | 43 | — |
| [北京市城市更新条例](原文/北京市城市更新条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf) | 59 | — |
| [北京市基本农田保护条例](原文/北京市基本农田保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c) | 29 | — |
| [北京市外商投资条例](原文/北京市外商投资条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d) | 44 | — |
| [北京市大型群众性活动安全管理条例](原文/北京市大型群众性活动安全管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e) | 43 | — |
| [北京市大气污染防治条例](原文/北京市大气污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b) | 126 | — |
| [北京市学前教育条例](原文/北京市学前教育条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7) | 29 | — |
| [北京市安全生产条例](原文/北京市安全生产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2) | 66 | — |
| [北京市宗教事务条例](原文/北京市宗教事务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf) | 48 | — |
| [北京市实施《中华人民共和国义务教育法》办法](原文/北京市实施《中华人民共和国义务教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22) | 60 | — |
| [北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法](原文/北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d) | 56 | — |
| [北京市实施《中华人民共和国农业技术推广法》办法](原文/北京市实施《中华人民共和国农业技术推广法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e) | 30 | — |
| [北京市实施《中华人民共和国农民专业合作社法》办法](原文/北京市实施《中华人民共和国农民专业合作社法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd) | 51 | — |
| [北京市实施《中华人民共和国动物防疫法》办法](原文/北京市实施《中华人民共和国动物防疫法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f) | 27 | — |
| [北京市实施《中华人民共和国反恐怖主义法》办法](原文/北京市实施《中华人民共和国反恐怖主义法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89) | 41 | — |
| [北京市实施《中华人民共和国国家通用语言文字法》若干规定](原文/北京市实施《中华人民共和国国家通用语言文字法》若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97) | 18 | — |
| [北京市实施《中华人民共和国国防教育法》办法](原文/北京市实施《中华人民共和国国防教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169) | 33 | — |
| [北京市实施《中华人民共和国城市居民委员会组织法》办法](原文/北京市实施《中华人民共和国城市居民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f) | 39 | — |
| [北京市实施《中华人民共和国妇女权益保障法》办法](原文/北京市实施《中华人民共和国妇女权益保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26) | 49 | — |
| [北京市实施《中华人民共和国工会法》办法](原文/北京市实施《中华人民共和国工会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe) | 57 | — |
| [北京市实施《中华人民共和国归侨侨眷权益保护法》办法](原文/北京市实施《中华人民共和国归侨侨眷权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81) | 25 | — |
| [北京市实施《中华人民共和国文物保护法》办法](原文/北京市实施《中华人民共和国文物保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6) | 30 | — |
| [北京市实施《中华人民共和国村民委员会组织法》办法](原文/北京市实施《中华人民共和国村民委员会组织法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804) | 42 | — |
| [北京市实施《中华人民共和国档案法》办法](原文/北京市实施《中华人民共和国档案法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96) | 39 | — |
| [北京市实施《中华人民共和国森林法》办法](原文/北京市实施《中华人民共和国森林法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f) | 38 | — |
| [北京市实施《中华人民共和国残疾人保障法》办法](原文/北京市实施《中华人民共和国残疾人保障法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935) | 65 | — |
| [北京市实施《中华人民共和国母婴保健法》办法](原文/北京市实施《中华人民共和国母婴保健法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61) | 39 | — |
| [北京市实施《中华人民共和国民办教育促进法》办法](原文/北京市实施《中华人民共和国民办教育促进法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3) | 42 | — |
| [北京市实施《中华人民共和国气象法》办法](原文/北京市实施《中华人民共和国气象法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0) | 44 | — |
| [北京市实施《中华人民共和国水法》办法](原文/北京市实施《中华人民共和国水法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae) | 48 | — |
| [北京市实施《中华人民共和国消费者权益保护法》办法](原文/北京市实施《中华人民共和国消费者权益保护法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e) | 26 | — |
| [北京市实施《中华人民共和国渔业法》办法](原文/北京市实施《中华人民共和国渔业法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c) | 29 | — |
| [北京市实施《中华人民共和国矿山安全法》办法](原文/北京市实施《中华人民共和国矿山安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c) | 22 | — |
| [北京市实施《中华人民共和国突发事件应对法》办法](原文/北京市实施《中华人民共和国突发事件应对法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d) | 68 | — |
| [北京市实施《中华人民共和国红十字会法》办法](原文/北京市实施《中华人民共和国红十字会法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceeef00ed7) | 16 | — |
| [北京市实施《中华人民共和国职业教育法》办法](原文/北京市实施《中华人民共和国职业教育法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc) | 32 | — |
| [北京市实施《中华人民共和国节约能源法》办法](原文/北京市实施《中华人民共和国节约能源法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e) | 70 | — |
| [北京市实施《中华人民共和国道路交通安全法》办法](原文/北京市实施《中华人民共和国道路交通安全法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d) | 111 | — |
| [北京市实施《中华人民共和国防洪法》办法](原文/北京市实施《中华人民共和国防洪法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e) | 48 | — |
| [北京市实施《中华人民共和国防震减灾法》规定](原文/北京市实施《中华人民共和国防震减灾法》规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93) | 30 | — |
| [北京市实施《中华人民共和国集会游行示威法》办法](原文/北京市实施《中华人民共和国集会游行示威法》办法.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057) | 20 | — |
| [北京市实验动物管理条例](原文/北京市实验动物管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de) | 41 | — |
| [北京市审计条例](原文/北京市审计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94) | 37 | — |
| [北京市小规模食品生产经营管理规定](原文/北京市小规模食品生产经营管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943) | 31 | — |
| [北京市少数民族权益保障条例](原文/北京市少数民族权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224) | 41 | — |
| [北京市就业援助规定](原文/北京市就业援助规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c) | 22 | — |
| [北京市市容环境卫生条例](原文/北京市市容环境卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352) | 67 | — |
| [北京市建筑绿色发展条例](原文/北京市建筑绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758) | 61 | — |
| [北京市建设工程质量条例](原文/北京市建设工程质量条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde) | 106 | — |
| [北京市征兵工作条例](原文/北京市征兵工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b) | 45 | — |
| [北京市志愿服务促进条例](原文/北京市志愿服务促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88) | 50 | — |
| [北京市户外广告设施、牌匾标识和标语宣传品设置管理条例](原文/北京市户外广告设施、牌匾标识和标语宣传品设置管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295) | 57 | — |
| [北京市房屋建筑使用安全条例](原文/北京市房屋建筑使用安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19) | 53 | — |
| [北京市技术市场条例](原文/北京市技术市场条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb) | 39 | — |
| [北京市招标投标条例](原文/北京市招标投标条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884) | 51 | — |
| [北京市接诉即办工作条例](原文/北京市接诉即办工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e) | 38 | — |
| [北京市推进京津冀社会保障卡一卡通规定](原文/北京市推进京津冀社会保障卡一卡通规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05) | 26 | — |
| [北京市数字经济促进条例](原文/北京市数字经济促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67) | 58 | — |
| [北京市文明行为促进条例](原文/北京市文明行为促进条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866) | 63 | — |
| [北京市旅游条例](原文/北京市旅游条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716) | 84 | — |
| [北京市无人驾驶航空器管理规定](原文/北京市无人驾驶航空器管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d26853e47e3a) | 12 | — |
| [北京市无障碍环境建设条例](原文/北京市无障碍环境建设条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831) | 43 | — |
| [北京市未成年人保护条例](原文/北京市未成年人保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0) | 68 | — |
| [北京市机动车停车条例](原文/北京市机动车停车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c) | 43 | — |
| [北京市机动车和非道路移动机械排放污染防治条例](原文/北京市机动车和非道路移动机械排放污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977) | 51 | — |
| [北京市查处非法客运若干规定](原文/北京市查处非法客运若干规定.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0) | 16 | — |
| [北京市殡葬管理条例](原文/北京市殡葬管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b914c2a0d) | 41 | — |
| [北京市民兵预备役工作条例](原文/北京市民兵预备役工作条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd) | 22 | — |
| [北京市气象灾害防御条例](原文/北京市气象灾害防御条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc) | 49 | — |
| [北京市水土保持条例](原文/北京市水土保持条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808) | 41 | — |
| [北京市水污染防治条例](原文/北京市水污染防治条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876) | 95 | — |
| [北京市永定河保护条例](原文/北京市永定河保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5) | 69 | — |
| [北京市河湖保护管理条例](原文/北京市河湖保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363) | 48 | — |
| [北京市法律援助条例](原文/北京市法律援助条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd) | 39 | — |
| [北京市测绘条例](原文/北京市测绘条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce) | 55 | — |
| [北京市消防条例](原文/北京市消防条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66) | 104 | — |
| [北京市湿地保护条例](原文/北京市湿地保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee589cf8077f) | 46 | — |
| [北京市烟花爆竹安全管理规定](原文/北京市烟花爆竹安全管理规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892e3454983) | 25 | — |
| [北京市燃气管理条例](原文/北京市燃气管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857c2aecd75a4) | 72 | — |
| [北京市物业管理条例](原文/北京市物业管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07) | 104 | — |
| [北京市献血条例](原文/北京市献血条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74) | 49 | — |
| [北京市生态涵养区生态保护和绿色发展条例](原文/北京市生态涵养区生态保护和绿色发展条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a) | 55 | — |
| [北京市生活垃圾管理条例](原文/北京市生活垃圾管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657) | 79 | — |
| [北京市生活饮用水卫生监督管理条例](原文/北京市生活饮用水卫生监督管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5) | 28 | — |
| [北京市知识产权保护条例](原文/北京市知识产权保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e) | 57 | — |
| [北京市矿产资源管理条例](原文/北京市矿产资源管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85) | 37 | — |
| [北京市禁止赌博条例](原文/北京市禁止赌博条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3) | 19 | — |
| [北京市禁毒条例](原文/北京市禁毒条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6) | 50 | — |
| [北京市种子条例](原文/北京市种子条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173) | 56 | — |
| [北京市科学技术普及条例](原文/北京市科学技术普及条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c) | 43 | — |
| [北京市突发公共卫生事件应急条例](原文/北京市突发公共卫生事件应急条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830) | 62 | — |
| [北京市精神卫生条例](原文/北京市精神卫生条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8) | 55 | — |
| [北京市统计条例](原文/北京市统计条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d) | 39 | — |
| [北京市绿化条例](原文/北京市绿化条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764) | 77 | — |
| [北京市老年人权益保障条例](原文/北京市老年人权益保障条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d) | 45 | — |
| [北京市自动驾驶汽车条例](原文/北京市自动驾驶汽车条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1) | 48 | — |
| [北京市节水条例](原文/北京市节水条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8) | 71 | — |
| [北京市街道办事处条例](原文/北京市街道办事处条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce) | 50 | — |
| [北京市见义勇为人员奖励和保护条例](原文/北京市见义勇为人员奖励和保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810b20b5118) | 25 | — |
| [北京市规章设定罚款限额规定](原文/北京市规章设定罚款限额规定.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c2db92a98) | 5 | — |
| [北京市轨道交通运营安全条例](原文/北京市轨道交通运营安全条例.md) | [法源](https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843) | 78 | — |
| [北京市道路运输条例](原文/北京市道路运输条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc) | 71 | — |
| [北京市野生动物保护管理条例](原文/北京市野生动物保护管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c) | 46 | — |
| [北京市长城保护条例](原文/北京市长城保护条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8) | 38 | — |
| [北京市院前医疗急救服务条例](原文/北京市院前医疗急救服务条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8) | 65 | — |
| [北京市集体合同条例](原文/北京市集体合同条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016) | 58 | — |
| [北京市非机动车管理条例](原文/北京市非机动车管理条例.md) | [法源](https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed97bf5838b2) | 55 | — |
| [北京市非物质文化遗产条例](原文/北京市非物质文化遗产条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912) | 61 | — |
| [北京经济技术开发区条例](原文/北京经济技术开发区条例.md) | [法源](https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164882eac9002eb) | 26 | — |

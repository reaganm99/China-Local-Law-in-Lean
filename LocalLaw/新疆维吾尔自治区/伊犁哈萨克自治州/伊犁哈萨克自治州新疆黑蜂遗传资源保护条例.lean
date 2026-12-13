import Std

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-04-25，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例»

/- 原文
第六条　自治州人民政府对新疆黑蜂遗传资源保护工作实行统一领导和组织协调；尼勒克县人民政府负责保护区的建设与管理。新疆黑蜂遗传资源保护经费应当列入本级财政预算。
-/

/- 行政职责与本级财政预算。自治州人民政府统一领导和组织协调，尼勒克县人民政府负责保护区建设与管理，所需保护经费列入本级财政预算。 -/
def administrativeAndBudgetDutiesComplete
    (prefectureLeads prefectureCoordinates countyBuilds countyManages budgeted : Bool) : Bool :=
  prefectureLeads && prefectureCoordinates && countyBuilds && countyManages && budgeted

theorem budget_missing_after_roles_fulfilled :
    administrativeAndBudgetDutiesComplete true true true true false = false := by decide

example : administrativeAndBudgetDutiesComplete true true true true true = true := by decide
example : administrativeAndBudgetDutiesComplete true true false true true = false := by decide

/- 原文
第二十六条　违反本条例规定，擅自移动或者破坏保护区区碑、界碑、界桩和标识的，由尼勒克县农业农村主管部门责令改正，处一百元以上五千元以下罚款。
-/

/- 擅自移动或者破坏保护区标识的行政罚款。就该条列举的保护区标记，擅自移动或破坏触发由尼勒克县农业农村主管部门责令改正并处一百元以上五千元以下罚款。模型只判定行为是否落入该条及金额范围。 -/
def signFineAllowed (listedMarker unauthorized moved damaged : Bool) (yuan : Nat) : Prop :=
  listedMarker = true ∧ unauthorized = true ∧ (moved = true ∨ damaged = true) ∧
  100 ≤ yuan ∧ yuan ≤ 5000

theorem sign_fine_includes_both_boundaries :
    signFineAllowed true true true false 100 ∧ signFineAllowed true true true false 5000 := by
  unfold signFineAllowed
  decide

example : signFineAllowed true true false true 400 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true true true false 5001 := by unfold signFineAllowed; decide
example : ¬ signFineAllowed true false true false 100 := by unfold signFineAllowed; decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例»


/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
伊犁哈萨克自治州人民代表大会常务委员会 · 索引公布日 2022-04-25，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例».Extra4

/- 原文
第四条　新疆黑蜂遗传资源保护区（以下简称保护区），以《新疆黑蜂遗传资源保护区总体规划》确定的范围为准。
-/

/- 全文。黑蜂遗传资源保护区以专门总体规划确定的范围为准。 -/
def blackBeeReserveBoundary4 (withinMasterPlan officialBlackBeePlan : Bool) : Bool := withinMasterPlan && officialBlackBeePlan
theorem blackBeeReserveBoundary4Positive : blackBeeReserveBoundary4 true true = true := rfl
example : blackBeeReserveBoundary4 true true = true := rfl
example : blackBeeReserveBoundary4 true false = false := rfl

/- 原文
第五条　新疆黑蜂遗传资源的保护坚持物种优先、分区管理、科学规划、合理利用的原则。
-/

/- 全文。保护遵循物种优先、分区管理、科学规划及合理利用。 -/
def blackBeeProtectionPrinciples5 (speciesPriority zoning scientificPlan reasonableUse : Bool) : Bool := speciesPriority && zoning && scientificPlan && reasonableUse
theorem blackBeeProtectionPrinciples5Positive : blackBeeProtectionPrinciples5 true true true true = true := rfl
example : blackBeeProtectionPrinciples5 true true true true = true := rfl
example : blackBeeProtectionPrinciples5 true false true true = false := rfl

/- 原文
第七条　自治州农业农村主管部门指导新疆黑蜂遗传资源保护工作；尼勒克县农业农村主管部门具体负责新疆黑蜂遗传资源保护与管理工作。
生态环境、发展和改革、自然资源、公安、林业和草原、畜牧兽医、市场监督等部门在各自职责范围内，负责新疆黑蜂遗传资源保护与管理的相关工作。
-/

/- 全文。自治州主管部门指导，尼勒克县主管部门具体实施，其他所列部门按职责保护管理。 -/
def blackBeeAgency7 (prefectureAgriculture nilkaAgriculture otherListedAgency withinAssignedResponsibility : Bool) : Bool := (prefectureAgriculture || nilkaAgriculture || otherListedAgency) && withinAssignedResponsibility
theorem blackBeeAgency7Positive : blackBeeAgency7 false false true true = true := rfl
example : blackBeeAgency7 false false true true = true := rfl
example : blackBeeAgency7 true false false false = false := rfl

/- 原文
第九条　支持社会力量参与新疆黑蜂遗传资源保护，鼓励国内科研机构与科研人员对新疆黑蜂遗传资源进行科学研究，提升保护、开发与利用水平。
-/

/- 参与与扶持范围。支持社会参与，鼓励国内科研机构及人员参与黑蜂遗传资源保护研究。 -/
def blackBeePublicParticipation9 (socialContributor domesticResearchBody domesticResearcher blackBeeConservation : Bool) : Bool := (socialContributor || domesticResearchBody || domesticResearcher) && blackBeeConservation
theorem blackBeePublicParticipation9Positive : blackBeePublicParticipation9 false false true true = true := rfl
example : blackBeePublicParticipation9 false false true true = true := rfl
example : blackBeePublicParticipation9 true true true false = false := rfl

/- 原文
第十四条　根据新疆黑蜂分布及其生活和繁衍习性，将保护区内纯种新疆黑蜂自然繁殖、栖息比较密集的区域，划分为自然交尾区；将避免纯种新疆黑蜂与其他异（杂）种蜂群杂交划定的隔离区域划分为隔离区。
-/

/- 行政分区。保护区内符合依法界定条件的区域分别划为自然交尾区和隔离区。 -/
def blackBeeZoning14 (insideReserve naturalBreedingHabitat formallyDesignatedIsolation : Bool) : Bool := insideReserve && (naturalBreedingHabitat || formallyDesignatedIsolation)
theorem blackBeeZoning14Positive : blackBeeZoning14 true false true = true := rfl
example : blackBeeZoning14 true false true = true := rfl
example : blackBeeZoning14 false true true = false := rfl

/- 原文
第三十条　自治州纳入《国家级畜禽遗传资源保护名录》中的其它蜜蜂遗传资源，可以由该蜜蜂遗传资源所在地的县级人民政府参照本条例实施保护与管理。
-/

/- 全文。州内国家级保护名录中的其他蜜蜂遗传资源，可由所在地县政府参照条例保护管理。 -/
def otherBeeReference30 (inPrefecture otherBeeResource onNationalList countyGovernmentOfOrigin : Bool) : Bool := inPrefecture && otherBeeResource && onNationalList && countyGovernmentOfOrigin
theorem otherBeeReference30Positive : otherBeeReference30 true true true true = true := rfl
example : otherBeeReference30 true true true true = true := rfl
example : otherBeeReference30 true true false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«伊犁哈萨克自治州新疆黑蜂遗传资源保护条例».Extra4

import Std

/- 《广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2011-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127debd031d89
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定»

/- 原文
第三条　各级人民政府应当将控制出生人口性别比失衡工作纳入人口发展规划，并对实施情况进行考核。
-/

/- 政府规划与考核。各级政府须将控制出生人口性别比失衡工作纳入人口发展规划，并考核实施情况。 -/
def planningCompliant (included assessed : Bool) : Prop :=
  (included && assessed) = true

theorem planningRequiresAssessment (included assessed : Bool)
    (compliant : planningCompliant included assessed) : assessed = true := by
  cases included <;> cases assessed <;> simp_all [planningCompliant]

example : planningCompliant true true := by unfold planningCompliant; decide
example : ¬ planningCompliant true false := by unfold planningCompliant; decide
example : ¬ planningCompliant false true := by unfold planningCompliant; decide

/- 原文
第十九条　人口和计划生育、卫生、食品药品监督管理、工商等行政部门发现违反本规定的行为，应当按照各自的职责依法查处，并及时互相通报有关信息。
-/

/- 部门履职和信息通报。有关行政部门发现违法行为后，须按职责依法查处，并及时互相通报信息。 -/
def responseCompliant (coveredDepartment violationFound lawfullyHandled timelyNotice : Bool) : Prop :=
  (coveredDepartment && violationFound) = true →
    lawfullyHandled = true ∧ timelyNotice = true

theorem missingNoticeFailsAfterDetection (lawfullyHandled : Bool) :
    ¬ responseCompliant true true lawfullyHandled false := by
  intro compliant
  have missing := (compliant rfl).2
  cases missing

example : responseCompliant true true true true := by unfold responseCompliant; decide
example : ¬ responseCompliant true true false true := by unfold responseCompliant; decide
example : responseCompliant true false false false := by unfold responseCompliant; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区禁止非医学需要鉴定胎儿性别和选择性别人工终止妊娠的规定»

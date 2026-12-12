import Std

/- 《新疆维吾尔自治区法治宣传教育条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2021-05-27，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2d8f0a2c3f18
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区法治宣传教育条例»

/- 原文
第十九条　国家机关应当健全完善领导干部集体学法制度。领导干部应当带头学法、模范守法、严格执法，每季度参加一次集体学法，坚持重大决策前专题学法，把尊法学法守法用法情况作为考核领导班子和领导干部的重要内容，提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力。
-/

/- 第十九条领导干部集体学法与重大决策前专题学法。用四个季度的参加次数表示集体学法要求，存在重大决策时另检查是否在决策前开展专题学法。 -/
def leadershipStudyRequirements
    (firstQuarter secondQuarter thirdQuarter fourthQuarter : Nat)
    (majorDecision priorSpecialStudy : Prop) : Prop :=
  1 ≤ firstQuarter ∧ 1 ≤ secondQuarter ∧ 1 ≤ thirdQuarter ∧ 1 ≤ fourthQuarter ∧
    (majorDecision → priorSpecialStudy)

theorem majorDecisionRequiresPriorStudy {q1 q2 q3 q4 : Nat} {major prior : Prop}
    (requirements : leadershipStudyRequirements q1 q2 q3 q4 major prior)
    (decision : major) : prior :=
  requirements.2.2.2.2 decision

example : leadershipStudyRequirements 1 1 1 1 True True := by
  unfold leadershipStudyRequirements
  decide

example : ¬ leadershipStudyRequirements 1 1 0 1 False False := by
  unfold leadershipStudyRequirements
  decide

example : ¬ leadershipStudyRequirements 1 1 1 1 True False := by
  unfold leadershipStudyRequirements
  decide

/- 原文
第三十六条　国家机关、人民团体、企业事业单位和其他社会组织未按照本条例规定履行法治宣传教育工作职责的，由县级以上人民政府司法行政部门提出限期整改建议；逾期不改正的，由具有管理权限的机关给予通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 第三十六条未履行普法职责后的整改与责任。以未依法履行职责、逾期不改正、情节严重表示本条各项处理条件。 -/
def rectificationRecommendation (dutyFailure : Bool) : Bool :=
  dutyFailure

def publicCriticism (dutyFailure overdueUncorrected : Bool) : Bool :=
  dutyFailure && overdueUncorrected

def disciplineForSeriousFailure (dutyFailure seriousCircumstances : Bool) : Bool :=
  dutyFailure && seriousCircumstances

theorem overdueCriticismRequiresDutyFailure (failure overdue : Bool)
    (criticism : publicCriticism failure overdue = true) :
    rectificationRecommendation failure = true := by
  cases failure <;> simp_all [publicCriticism, rectificationRecommendation]

example : publicCriticism true true = true ∧
    disciplineForSeriousFailure true true = true := by decide

example : rectificationRecommendation true = true ∧
    publicCriticism true false = false ∧
    disciplineForSeriousFailure true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区法治宣传教育条例»

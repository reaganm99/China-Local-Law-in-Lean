import Std

/- 《宁夏回族自治区结核病防治条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2002-07-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c364ba0442
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区结核病防治条例»

/- 原文
第四条　各级人民政府应当加强对结核病防治工作的领导，将结核病防治工作纳入国民经济和社会发展规划。
-/

/- 政府领导与发展规划。各级人民政府应当加强领导，并将相关工作纳入国民经济和社会发展规划。 -/
def governmentPlanning (strengthensLeadership includesInDevelopmentPlan : Bool) : Prop :=
  (strengthensLeadership && includesInDevelopmentPlan) = true

theorem governmentPlanning_leadershipAloneInsufficient :
    ¬ governmentPlanning true false := by simp [governmentPlanning]

example : governmentPlanning true true := by simp [governmentPlanning]
example : ¬ governmentPlanning false true := by simp [governmentPlanning]

/- 原文
第三十四条　当事人对卫生行政部门的行政处罚决定不服的，可以依法申请行政复议；也可以依法向人民法院起诉。
-/

/- 行政处罚救济。当事人对卫生行政部门的行政处罚决定不服时，可以依法申请行政复议或者依法向人民法院起诉。 -/
inductive PenaltyRemedy where
  | reconsideration
  | litigation

def penaltyRemedy (contestsDecision meetsReviewRequirements meetsSuitRequirements : Bool)
    (route : PenaltyRemedy) : Prop :=
  (contestsDecision && match route with
    | .reconsideration => meetsReviewRequirements
    | .litigation => meetsSuitRequirements) = true

theorem penaltyRemedy_bothRoutesAvailable (route : PenaltyRemedy) :
    penaltyRemedy true true true route := by
  cases route <;> simp [penaltyRemedy]

example : penaltyRemedy true true false .reconsideration := by simp [penaltyRemedy]
example : ¬ penaltyRemedy true true false .litigation := by simp [penaltyRemedy]

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区结核病防治条例»

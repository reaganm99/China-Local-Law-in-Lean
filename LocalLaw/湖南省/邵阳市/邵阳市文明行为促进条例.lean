import Std

/- 《邵阳市文明行为促进条例》
邵阳市人民代表大会常务委员会 · 索引公布日 2020-12-24，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例»

/- 原文
第三十条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律法规规定的行政处罚幅度范围内从重处罚。
-/

/- 有关行政执法部门适用从重处罚。实施条例规定的不文明行为，拒不改正或者多次违反的，得在法定行政处罚幅度内从重处罚。 -/
def heavierPenaltyEligible (covered refused repeated withinRange : Bool) : Bool :=
  covered && (refused || repeated) && withinRange

theorem heavierPenaltyGrounds (refused repeated : Bool) :
    heavierPenaltyEligible true refused repeated true = (refused || repeated) := by
  cases refused <;> cases repeated <;> rfl

example : heavierPenaltyEligible true false true true = true := by rfl
example : heavierPenaltyEligible true true true false = false := by rfl

end LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例»


/- 《邵阳市文明行为促进条例》
邵阳市人民代表大会常务委员会 · 索引公布日 2020-12-24，施行日 2021-04-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例».Extra18

/- 原文
第十八条　鼓励和支持个人无偿献血和自愿捐献造血干细胞、人体（遗体）组织和器官等行为。
鼓励和支持公民参加应急救护、逃生避险知识技能培训，提高自救、互救能力。
-/

/- 第二款公民参加知识技能培训的鼓励与支持。公民参加应急救护或逃生避险知识技能培训属于鼓励与支持的范围。 -/
inductive TrainingTopic where
  | emergencyFirstAid
  | escapeAndRiskAvoidance
  | other
  deriving DecidableEq

def citizenTrainingSupported (isCitizen attends : Bool) (topic : TrainingTopic) : Bool :=
  isCitizen && attends &&
    (decide (topic = .emergencyFirstAid) || decide (topic = .escapeAndRiskAvoidance))

theorem eligibleCitizenTrainingIsSupported (topic : TrainingTopic)
    (eligible : topic = .emergencyFirstAid ∨ topic = .escapeAndRiskAvoidance) :
    citizenTrainingSupported true true topic = true := by
  rcases eligible with h | h <;> subst topic <;> decide

example : citizenTrainingSupported true true .escapeAndRiskAvoidance = true := by decide
example : citizenTrainingSupported true true .other = false := by decide
example : citizenTrainingSupported true false .emergencyFirstAid = false := by decide

end LocalLaw.«湖南省».«邵阳市».«邵阳市文明行为促进条例».Extra18

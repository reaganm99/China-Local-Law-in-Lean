import Std

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-10-08，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市草原丝绸之路公园文化轴带保护条例»

/- 原文
第二十五条　违反本条例规定的行为，《中华人民共和国公共文化服务保障法》《中华人民共和国城乡规划法》等有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 既有处罚规定的适用。违反本条例且有关法律、法规已就该行为作出具体处罚规定的，从其规定。 -/
def followsExistingPenalty (violatesOrdinance hasSpecificPenalty : Bool) : Bool :=
  violatesOrdinance && hasSpecificPenalty

theorem no_specific_penalty_no_referral :
    followsExistingPenalty true false = false := by
  rfl

example : followsExistingPenalty true true = true := by
  rfl

example : followsExistingPenalty false true = false := by
  rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市草原丝绸之路公园文化轴带保护条例»

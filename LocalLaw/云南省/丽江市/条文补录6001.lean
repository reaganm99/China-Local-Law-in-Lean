import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
原文节选
第五十六条（节选）　常务委员会或者有关委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。
并列行动分别核对
-/
def check_ce7feb9a3e25_56 : Rule :=
  ⟨"常务委员会或者有关委员会应当", "建立健全立法专家顾问制度", "", "完善立法专家结构和管理办法", .must⟩
theorem rule_ce7feb9a3e25_56 (e : Evidence) :
    review check_ce7feb9a3e25_56 e = .met ↔ complete check_ce7feb9a3e25_56 e :=
  met_iff check_ce7feb9a3e25_56 e
example : tests check_ce7feb9a3e25_56 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

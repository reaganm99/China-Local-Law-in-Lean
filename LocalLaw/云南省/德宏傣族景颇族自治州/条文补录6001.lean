import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第五十二条（节选）　常务委员会或者有关委员会应当建立健全立法专家顾问制度，完善立法专家结构和管理办法。
并列行动分别核对
-/
def check_888f755b0196_52 : Rule :=
  ⟨"常务委员会或者有关委员会应当", "建立健全立法专家顾问制度", "", "完善立法专家结构和管理办法", .must⟩
theorem rule_888f755b0196_52 (e : Evidence) :
    review check_888f755b0196_52 e = .met ↔ complete check_888f755b0196_52 e :=
  met_iff check_888f755b0196_52 e
example : tests check_888f755b0196_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

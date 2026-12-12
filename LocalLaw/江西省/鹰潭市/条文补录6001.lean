import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的法规，应当于通过之日起一个月内向省人民代表大会常务委员会提出报请批准的报告和法规文本，并附有关说明及参阅资料。
同案两步履行核对
-/
def check_ac889c8e4b5b_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规，应当", "于通过之日起一个月内向省人民代表大会常务委员会提出报请批准的报告和法规文本", "并", "附有关说明及参阅资料", .must⟩
theorem rule_ac889c8e4b5b_50 (e : Evidence) :
    review check_ac889c8e4b5b_50 e = .met ↔ complete check_ac889c8e4b5b_50 e :=
  met_iff check_ac889c8e4b5b_50 e
example : tests check_ac889c8e4b5b_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

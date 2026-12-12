import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第十六条（节选）　采矿权人应当在核定的日开采量内开采地热资源，不得超量开采。
同案履行及禁止核对
-/
def check_78057e6cea68_16 : Rule :=
  ⟨"采矿权人应当", "在核定的日开采量内开采地热资源", "不得", "超量开采", .mustNot⟩
theorem rule_78057e6cea68_16 (e : Evidence) :
    review check_78057e6cea68_16 e = .met ↔ complete check_78057e6cea68_16 e :=
  met_iff check_78057e6cea68_16 e
example : tests check_78057e6cea68_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十九条（节选）　经依法批准的建设项目应当采取措施将山体破坏控制到最低限度，并及时修复治理。
同案两步履行核对
-/
def check_a8a6ce332521_29 : Rule :=
  ⟨"经依法批准的建设项目应当", "采取措施将山体破坏控制到最低限度", "并", "及时修复治理", .must⟩
theorem rule_a8a6ce332521_29 (e : Evidence) :
    review check_a8a6ce332521_29 e = .met ↔ complete check_a8a6ce332521_29 e :=
  met_iff check_a8a6ce332521_29 e
example : tests check_a8a6ce332521_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

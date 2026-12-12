import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第十九条（节选）　加强鹏山保护范围内的地形地貌保护，生产、建设应当有利于山体保护和管理的要求，并与景观相协调。
同案两步履行核对
-/
def check_9010004980d3_19 : Rule :=
  ⟨"加强鹏山保护范围内的地形地貌保护，生产、建设应当", "有利于山体保护和管理的要求", "并", "与景观相协调", .must⟩
theorem rule_9010004980d3_19 (e : Evidence) :
    review check_9010004980d3_19 e = .met ↔ complete check_9010004980d3_19 e :=
  met_iff check_9010004980d3_19 e
example : tests check_9010004980d3_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

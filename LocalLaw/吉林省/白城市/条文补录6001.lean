import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第五条（节选）　赡养人应当尊重、关心老年人，履行对老年人的经济供养、生活照料等义务。
并列行动分别核对
-/
def check_9cdedb8abc3d_5 : Rule :=
  ⟨"赡养人应当", "尊重、关心老年人", "", "履行对老年人的经济供养、生活照料等义务", .must⟩
theorem rule_9cdedb8abc3d_5 (e : Evidence) :
    review check_9cdedb8abc3d_5 e = .met ↔ complete check_9cdedb8abc3d_5 e :=
  met_iff check_9cdedb8abc3d_5 e
example : tests check_9cdedb8abc3d_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

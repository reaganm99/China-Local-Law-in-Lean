import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《伊春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be310af763a6f
原文节选
第二十七条（节选）　县（市）区应当建设三级新时代文明实践中心、所、站，组织开展文明实践活动。
并列行动分别核对
-/
def check_4fdea2e1b9e2_27 : Rule :=
  ⟨"县（市）区应当", "建设三级新时代文明实践中心、所、站", "", "组织开展文明实践活动", .must⟩
theorem rule_4fdea2e1b9e2_27 (e : Evidence) :
    review check_4fdea2e1b9e2_27 e = .met ↔ complete check_4fdea2e1b9e2_27 e :=
  met_iff check_4fdea2e1b9e2_27 e
example : tests check_4fdea2e1b9e2_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

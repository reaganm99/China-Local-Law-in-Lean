import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
原文节选
第十四条（节选）　建设项目的海绵城市设计应当与建设项目方案设计同步审查，并纳入施工图设计审查范围。
同案两步履行核对
-/
def check_20a3838f59d5_14 : Rule :=
  ⟨"建设项目的海绵城市设计应当", "与建设项目方案设计同步审查", "并", "纳入施工图设计审查范围", .must⟩
theorem rule_20a3838f59d5_14 (e : Evidence) :
    review check_20a3838f59d5_14 e = .met ↔ complete check_20a3838f59d5_14 e :=
  met_iff check_20a3838f59d5_14 e
example : tests check_20a3838f59d5_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

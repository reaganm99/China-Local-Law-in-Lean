import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第六条（节选）　市、县（市）城市市容和环境卫生主管部门应当会同自然资源和规划部门，根据城市国土空间总体规划编制城市市容和环境卫生专项规划，报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_9c84fe52b9f0_6 : Rule := ⟨"市、县（市）城市市容和环境卫生主管部门应当会同自然资源和规划部门，根据城市国土空间总体规划编制城市市容和环境卫生专项规划，", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_9c84fe52b9f0_6 (e : Evidence) : review check_9c84fe52b9f0_6 e = .met ↔ inOrder check_9c84fe52b9f0_6 e :=
  ordered_iff check_9c84fe52b9f0_6 e
example : tests check_9c84fe52b9f0_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

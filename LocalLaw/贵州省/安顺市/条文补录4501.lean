import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第八条（节选）　市人民政府旅游主管部门会同自然资源、林业等部门根据国土空间规划、风景名胜区规划编制黄果树旅游景区建设规划，报市人民政府批准后公布实施。
报批后两项程序核对
-/
def check_e8b59fe22a8a_8 : Rule := ⟨"市人民政府旅游主管部门会同自然资源、林业等部门根据国土空间规划、风景名胜区规划编制黄果树旅游景区建设规划，", "报", "市人民政府", .approval, .publish, some .implement⟩
theorem rule_e8b59fe22a8a_8 (e : Evidence) : review check_e8b59fe22a8a_8 e = .met ↔ inOrder check_e8b59fe22a8a_8 e :=
  ordered_iff check_e8b59fe22a8a_8 e
example : tests check_e8b59fe22a8a_8 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

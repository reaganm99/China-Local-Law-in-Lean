import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第十九条（节选）　鼓励社区养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务。
单项政策用词核对
-/
def check_c46b76b7736f_19 : Rule :=
  ⟨"", "社区养老服务机构开展社区日间照护服务，为有需要的老年人提供照料护理、康复辅助、精神慰藉、文化娱乐、交通接送等服务", .encourage, none⟩
theorem rule_c46b76b7736f_19 (e : Evidence) (t : Term) :
    review check_c46b76b7736f_19 e t = .stated ↔
    e.applies check_c46b76b7736f_19 = .yes ∧ e.matchesTopic check_c46b76b7736f_19 = .yes ∧
    (t = check_c46b76b7736f_19.main ∨ check_c46b76b7736f_19.paired = some t) :=
  stated_iff check_c46b76b7736f_19 e t
example : tests check_c46b76b7736f_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

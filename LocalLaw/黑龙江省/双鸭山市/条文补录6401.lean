import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十四条（节选）　鼓励群众对煤矸石污染环境行为进行监督。
单项政策用词核对
-/
def check_b9de4df9ca9e_14 : Rule :=
  ⟨"", "群众对煤矸石污染环境行为进行监督", .encourage, none⟩
theorem rule_b9de4df9ca9e_14 (e : Evidence) (t : Term) :
    review check_b9de4df9ca9e_14 e t = .stated ↔
    e.applies check_b9de4df9ca9e_14 = .yes ∧ e.matchesTopic check_b9de4df9ca9e_14 = .yes ∧
    (t = check_b9de4df9ca9e_14.main ∨ check_b9de4df9ca9e_14.paired = some t) :=
  stated_iff check_b9de4df9ca9e_14 e t
example : tests check_b9de4df9ca9e_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

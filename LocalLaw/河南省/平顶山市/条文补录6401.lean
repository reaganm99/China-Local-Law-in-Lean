import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第二十一条（节选）　鼓励和支持传统村落村民依法以农村土地的经营权、传统建筑、房屋、资金、劳务等入股的方式参与传统村落保护发展。
两项政策用词核对
-/
def check_de5ed7ab6582_21 : Rule :=
  ⟨"", "传统村落村民依法以农村土地的经营权、传统建筑、房屋、资金、劳务等入股的方式参与传统村落保护发展", .encourage, (some .support)⟩
theorem rule_de5ed7ab6582_21 (e : Evidence) (t : Term) :
    review check_de5ed7ab6582_21 e t = .stated ↔
    e.applies check_de5ed7ab6582_21 = .yes ∧ e.matchesTopic check_de5ed7ab6582_21 = .yes ∧
    (t = check_de5ed7ab6582_21.main ∨ check_de5ed7ab6582_21.paired = some t) :=
  stated_iff check_de5ed7ab6582_21 e t
example : tests check_de5ed7ab6582_21 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《天水市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016afc561ad5146a
原文节选
第十二条（节选）　鼓励单位和个人以捐资、认养等方式参与古树名木保护。
单项政策用词核对
-/
def check_218e73942c8d_12 : Rule :=
  ⟨"", "单位和个人以捐资、认养等方式参与古树名木保护", .encourage, none⟩
theorem rule_218e73942c8d_12 (e : Evidence) (t : Term) :
    review check_218e73942c8d_12 e t = .stated ↔
    e.applies check_218e73942c8d_12 = .yes ∧ e.matchesTopic check_218e73942c8d_12 = .yes ∧
    (t = check_218e73942c8d_12.main ∨ check_218e73942c8d_12.paired = some t) :=
  stated_iff check_218e73942c8d_12 e t
example : tests check_218e73942c8d_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

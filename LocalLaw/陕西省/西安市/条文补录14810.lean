import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第二十条（节选）　鼓励社会各界为献血者提供优待。
单项政策用词核对
-/
def check_9bda1af5ee4e_20 : Rule :=
  ⟨"", "社会各界为献血者提供优待", .encourage, none⟩
theorem rule_9bda1af5ee4e_20 (e : Evidence) (t : Term) :
    review check_9bda1af5ee4e_20 e t = .stated ↔
    e.applies check_9bda1af5ee4e_20 = .yes ∧ e.matchesTopic check_9bda1af5ee4e_20 = .yes ∧
    (t = check_9bda1af5ee4e_20.main ∨ check_9bda1af5ee4e_20.paired = some t) :=
  stated_iff check_9bda1af5ee4e_20 e t
example : tests check_9bda1af5ee4e_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

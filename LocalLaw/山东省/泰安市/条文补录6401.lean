import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第六条（节选）　倡导公众和社会团体参与大气污染防治工作和公益活动。
单项政策用词核对
-/
def check_0e8a7e200f7a_6 : Rule :=
  ⟨"", "公众和社会团体参与大气污染防治工作和公益活动", .advocate, none⟩
theorem rule_0e8a7e200f7a_6 (e : Evidence) (t : Term) :
    review check_0e8a7e200f7a_6 e t = .stated ↔
    e.applies check_0e8a7e200f7a_6 = .yes ∧ e.matchesTopic check_0e8a7e200f7a_6 = .yes ∧
    (t = check_0e8a7e200f7a_6.main ∨ check_0e8a7e200f7a_6.paired = some t) :=
  stated_iff check_0e8a7e200f7a_6 e t
example : tests check_0e8a7e200f7a_6 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

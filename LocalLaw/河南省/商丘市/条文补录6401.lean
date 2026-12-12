import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
原文节选
第八条（节选）　鼓励其他项目的建设单位充分考虑气象灾害可能造成的影响，根据需要开展气候可行性论证，提高建设项目的气象灾害防御水平。
单项政策用词核对
-/
def check_ee5e55183f5b_8 : Rule :=
  ⟨"", "其他项目的建设单位充分考虑气象灾害可能造成的影响，根据需要开展气候可行性论证，提高建设项目的气象灾害防御水平", .encourage, none⟩
theorem rule_ee5e55183f5b_8 (e : Evidence) (t : Term) :
    review check_ee5e55183f5b_8 e t = .stated ↔
    e.applies check_ee5e55183f5b_8 = .yes ∧ e.matchesTopic check_ee5e55183f5b_8 = .yes ∧
    (t = check_ee5e55183f5b_8.main ∨ check_ee5e55183f5b_8.paired = some t) :=
  stated_iff check_ee5e55183f5b_8 e t
example : tests check_ee5e55183f5b_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

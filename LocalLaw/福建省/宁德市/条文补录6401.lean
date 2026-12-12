import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第七条（节选）　鼓励、支持公民、法人和其他组织以捐赠、资助等形式，参与畲族文化保护工作。
两项政策用词核对
-/
def check_d8a11a7b0d59_7 : Rule :=
  ⟨"", "公民、法人和其他组织以捐赠、资助等形式，参与畲族文化保护工作", .encourage, (some .support)⟩
theorem rule_d8a11a7b0d59_7 (e : Evidence) (t : Term) :
    review check_d8a11a7b0d59_7 e t = .stated ↔
    e.applies check_d8a11a7b0d59_7 = .yes ∧ e.matchesTopic check_d8a11a7b0d59_7 = .yes ∧
    (t = check_d8a11a7b0d59_7.main ∨ check_d8a11a7b0d59_7.paired = some t) :=
  stated_iff check_d8a11a7b0d59_7 e t
example : tests check_d8a11a7b0d59_7 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

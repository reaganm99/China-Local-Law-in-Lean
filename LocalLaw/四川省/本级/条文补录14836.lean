import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第六条（节选）　鼓励自然科学、社会科学不同领域、不同专业之间开展科普交流，共享科普资源；
单项政策用词核对
-/
def check_25cf2ed37aa3_6 : Rule :=
  ⟨"", "自然科学、社会科学不同领域、不同专业之间开展科普交流，共享科普资源", .encourage, none⟩
theorem rule_25cf2ed37aa3_6 (e : Evidence) (t : Term) :
    review check_25cf2ed37aa3_6 e t = .stated ↔
    e.applies check_25cf2ed37aa3_6 = .yes ∧ e.matchesTopic check_25cf2ed37aa3_6 = .yes ∧
    (t = check_25cf2ed37aa3_6.main ∨ check_25cf2ed37aa3_6.paired = some t) :=
  stated_iff check_25cf2ed37aa3_6 e t
example : tests check_25cf2ed37aa3_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

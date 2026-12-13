import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《咸阳市中小学校幼儿园周边交通安全治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196aa2612175a14
原文节选
第十六条（节选）　鼓励学生家长、志愿者和其他社会力量参与护学岗位，共同维护校园周边交通安全。
单项政策用词核对
-/
def check_c9327c69fa52_16 : Rule :=
  ⟨"", "学生家长、志愿者和其他社会力量参与护学岗位，共同维护校园周边交通安全", .encourage, none⟩
theorem rule_c9327c69fa52_16 (e : Evidence) (t : Term) :
    review check_c9327c69fa52_16 e t = .stated ↔
    e.applies check_c9327c69fa52_16 = .yes ∧ e.matchesTopic check_c9327c69fa52_16 = .yes ∧
    (t = check_c9327c69fa52_16.main ∨ check_c9327c69fa52_16.paired = some t) :=
  stated_iff check_c9327c69fa52_16 e t
example : tests check_c9327c69fa52_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

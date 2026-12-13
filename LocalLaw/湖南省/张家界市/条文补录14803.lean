import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《张家界市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c02550de05fa
原文节选
第十六条（节选）　倡导助人为乐。
单项政策用词核对
-/
def check_6ec67b33b8f9_16 : Rule :=
  ⟨"", "助人为乐", .advocate, none⟩
theorem rule_6ec67b33b8f9_16 (e : Evidence) (t : Term) :
    review check_6ec67b33b8f9_16 e t = .stated ↔
    e.applies check_6ec67b33b8f9_16 = .yes ∧ e.matchesTopic check_6ec67b33b8f9_16 = .yes ∧
    (t = check_6ec67b33b8f9_16.main ∨ check_6ec67b33b8f9_16.paired = some t) :=
  stated_iff check_6ec67b33b8f9_16 e t
example : tests check_6ec67b33b8f9_16 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

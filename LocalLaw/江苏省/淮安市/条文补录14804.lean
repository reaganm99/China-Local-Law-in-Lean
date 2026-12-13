import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第八条（节选）　倡导助人为乐。
单项政策用词核对
-/
def check_da58e444018b_8 : Rule :=
  ⟨"", "助人为乐", .advocate, none⟩
theorem rule_da58e444018b_8 (e : Evidence) (t : Term) :
    review check_da58e444018b_8 e t = .stated ↔
    e.applies check_da58e444018b_8 = .yes ∧ e.matchesTopic check_da58e444018b_8 = .yes ∧
    (t = check_da58e444018b_8.main ∨ check_da58e444018b_8.paired = some t) :=
  stated_iff check_da58e444018b_8 e t
example : tests check_da58e444018b_8 =
    [.notStated, .notStated, .stated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第六条（节选）　鼓励建立各类特种行业协会，加强行业自律管理，促进行业规范有序发展。
单项政策用词核对
-/
def check_89ac5b2ca3da_6 : Rule :=
  ⟨"", "建立各类特种行业协会，加强行业自律管理，促进行业规范有序发展", .encourage, none⟩
theorem rule_89ac5b2ca3da_6 (e : Evidence) (t : Term) :
    review check_89ac5b2ca3da_6 e t = .stated ↔
    e.applies check_89ac5b2ca3da_6 = .yes ∧ e.matchesTopic check_89ac5b2ca3da_6 = .yes ∧
    (t = check_89ac5b2ca3da_6.main ∨ check_89ac5b2ca3da_6.paired = some t) :=
  stated_iff check_89ac5b2ca3da_6 e t
example : tests check_89ac5b2ca3da_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

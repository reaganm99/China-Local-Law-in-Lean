import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第二十一条（节选）　鼓励赣南客家围屋所有人依法成立保护组织，或者委托有条件的村（居）民委员会，代表所有人进行日常管理。
单项政策用词核对
-/
def check_c6344acd3aa4_21 : Rule :=
  ⟨"", "赣南客家围屋所有人依法成立保护组织，或者委托有条件的村（居）民委员会，代表所有人进行日常管理", .encourage, none⟩
theorem rule_c6344acd3aa4_21 (e : Evidence) (t : Term) :
    review check_c6344acd3aa4_21 e t = .stated ↔
    e.applies check_c6344acd3aa4_21 = .yes ∧ e.matchesTopic check_c6344acd3aa4_21 = .yes ∧
    (t = check_c6344acd3aa4_21.main ∨ check_c6344acd3aa4_21.paired = some t) :=
  stated_iff check_c6344acd3aa4_21 e t
example : tests check_c6344acd3aa4_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

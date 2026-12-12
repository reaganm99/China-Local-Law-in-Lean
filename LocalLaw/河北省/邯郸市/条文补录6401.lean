import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《邯郸市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc126711d2dbc
原文节选
第二十九条（节选）　提倡由电梯制造单位维护保养本单位制造的电梯。
单项政策用词核对
-/
def check_27b225a0a9f6_29 : Rule :=
  ⟨"", "由电梯制造单位维护保养本单位制造的电梯", .promote, none⟩
theorem rule_27b225a0a9f6_29 (e : Evidence) (t : Term) :
    review check_27b225a0a9f6_29 e t = .stated ↔
    e.applies check_27b225a0a9f6_29 = .yes ∧ e.matchesTopic check_27b225a0a9f6_29 = .yes ∧
    (t = check_27b225a0a9f6_29.main ∨ check_27b225a0a9f6_29.paired = some t) :=
  stated_iff check_27b225a0a9f6_29 e t
example : tests check_27b225a0a9f6_29 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

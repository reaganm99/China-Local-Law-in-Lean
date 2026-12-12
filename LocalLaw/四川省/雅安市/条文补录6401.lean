import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第十条（节选）　鼓励自行出售可回收物。
单项政策用词核对
-/
def check_e2921eecb814_10 : Rule :=
  ⟨"", "自行出售可回收物", .encourage, none⟩
theorem rule_e2921eecb814_10 (e : Evidence) (t : Term) :
    review check_e2921eecb814_10 e t = .stated ↔
    e.applies check_e2921eecb814_10 = .yes ∧ e.matchesTopic check_e2921eecb814_10 = .yes ∧
    (t = check_e2921eecb814_10.main ∨ check_e2921eecb814_10.paired = some t) :=
  stated_iff check_e2921eecb814_10 e t
example : tests check_e2921eecb814_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

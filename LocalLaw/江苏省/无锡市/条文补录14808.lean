import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第十九条（节选）　提倡养绝育犬。
单项政策用词核对
-/
def check_5109e43796b2_19 : Rule :=
  ⟨"", "养绝育犬", .promote, none⟩
theorem rule_5109e43796b2_19 (e : Evidence) (t : Term) :
    review check_5109e43796b2_19 e t = .stated ↔
    e.applies check_5109e43796b2_19 = .yes ∧ e.matchesTopic check_5109e43796b2_19 = .yes ∧
    (t = check_5109e43796b2_19.main ∨ check_5109e43796b2_19.paired = some t) :=
  stated_iff check_5109e43796b2_19 e t
example : tests check_5109e43796b2_19 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

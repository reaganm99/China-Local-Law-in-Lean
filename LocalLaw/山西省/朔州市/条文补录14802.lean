import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三十六条（节选）　提倡认养犬只。
单项政策用词核对
-/
def check_764cad82d8c7_36 : Rule :=
  ⟨"", "认养犬只", .promote, none⟩
theorem rule_764cad82d8c7_36 (e : Evidence) (t : Term) :
    review check_764cad82d8c7_36 e t = .stated ↔
    e.applies check_764cad82d8c7_36 = .yes ∧ e.matchesTopic check_764cad82d8c7_36 = .yes ∧
    (t = check_764cad82d8c7_36.main ∨ check_764cad82d8c7_36.paired = some t) :=
  stated_iff check_764cad82d8c7_36 e t
example : tests check_764cad82d8c7_36 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

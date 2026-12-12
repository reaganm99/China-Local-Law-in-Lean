import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十六条（节选）　鼓励社会资本参与海绵城市建设和运营维护。
单项政策用词核对
-/
def check_cf90b48eede3_26 : Rule :=
  ⟨"", "社会资本参与海绵城市建设和运营维护", .encourage, none⟩
theorem rule_cf90b48eede3_26 (e : Evidence) (t : Term) :
    review check_cf90b48eede3_26 e t = .stated ↔
    e.applies check_cf90b48eede3_26 = .yes ∧ e.matchesTopic check_cf90b48eede3_26 = .yes ∧
    (t = check_cf90b48eede3_26.main ∨ check_cf90b48eede3_26.paired = some t) :=
  stated_iff check_cf90b48eede3_26 e t
example : tests check_cf90b48eede3_26 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

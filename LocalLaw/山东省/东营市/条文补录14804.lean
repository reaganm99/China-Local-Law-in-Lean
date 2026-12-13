import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第二十条（节选）　鼓励无偿献血。
单项政策用词核对
-/
def check_e77ecc27275b_20 : Rule :=
  ⟨"", "无偿献血", .encourage, none⟩
theorem rule_e77ecc27275b_20 (e : Evidence) (t : Term) :
    review check_e77ecc27275b_20 e t = .stated ↔
    e.applies check_e77ecc27275b_20 = .yes ∧ e.matchesTopic check_e77ecc27275b_20 = .yes ∧
    (t = check_e77ecc27275b_20.main ∨ check_e77ecc27275b_20.paired = some t) :=
  stated_iff check_e77ecc27275b_20 e t
example : tests check_e77ecc27275b_20 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

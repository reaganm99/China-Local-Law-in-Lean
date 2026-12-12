import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《忻州市有机旱作农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882dc43495484f
原文节选
第十二条（节选）　鼓励农业机械生产者、经营者建立农业机械示范点，引导农民和农业生产经营组织使用先进适用的农业机械。
单项政策用词核对
-/
def check_f9ee8a9e03da_12 : Rule :=
  ⟨"", "农业机械生产者、经营者建立农业机械示范点，引导农民和农业生产经营组织使用先进适用的农业机械", .encourage, none⟩
theorem rule_f9ee8a9e03da_12 (e : Evidence) (t : Term) :
    review check_f9ee8a9e03da_12 e t = .stated ↔
    e.applies check_f9ee8a9e03da_12 = .yes ∧ e.matchesTopic check_f9ee8a9e03da_12 = .yes ∧
    (t = check_f9ee8a9e03da_12.main ∨ check_f9ee8a9e03da_12.paired = some t) :=
  stated_iff check_f9ee8a9e03da_12 e t
example : tests check_f9ee8a9e03da_12 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

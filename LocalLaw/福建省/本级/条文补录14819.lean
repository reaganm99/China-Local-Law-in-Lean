import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十九条（节选）　鼓励、支持单位和个人投资造林、营林，保护投资经营者的合法权益。
两项政策用词核对
-/
def check_16e65e9f344c_19 : Rule :=
  ⟨"", "单位和个人投资造林、营林，保护投资经营者的合法权益", .encourage, (some .support)⟩
theorem rule_16e65e9f344c_19 (e : Evidence) (t : Term) :
    review check_16e65e9f344c_19 e t = .stated ↔
    e.applies check_16e65e9f344c_19 = .yes ∧ e.matchesTopic check_16e65e9f344c_19 = .yes ∧
    (t = check_16e65e9f344c_19.main ∨ check_16e65e9f344c_19.paired = some t) :=
  stated_iff check_16e65e9f344c_19 e t
example : tests check_16e65e9f344c_19 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

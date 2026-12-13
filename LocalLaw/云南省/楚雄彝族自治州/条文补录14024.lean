import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《楚雄彝族自治州元谋土林保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b303b6e26
原文节选
第十一条（节选）　鼓励、支持单位、个人参与元谋土林的保护和开发利用。
两项政策用词核对
-/
def check_bbf0491bf909_11 : Rule :=
  ⟨"", "单位、个人参与元谋土林的保护和开发利用", .encourage, (some .support)⟩
theorem rule_bbf0491bf909_11 (e : Evidence) (t : Term) :
    review check_bbf0491bf909_11 e t = .stated ↔
    e.applies check_bbf0491bf909_11 = .yes ∧ e.matchesTopic check_bbf0491bf909_11 = .yes ∧
    (t = check_bbf0491bf909_11.main ∨ check_bbf0491bf909_11.paired = some t) :=
  stated_iff check_bbf0491bf909_11 e t
example : tests check_bbf0491bf909_11 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

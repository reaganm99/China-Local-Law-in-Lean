import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第十八条（节选）　鼓励和支持有条件的地区建立刑事诉讼法律援助律师团，合理确定承办律师。
两项政策用词核对
-/
def check_78fa0e06bc4f_18 : Rule :=
  ⟨"", "有条件的地区建立刑事诉讼法律援助律师团，合理确定承办律师", .encourage, (some .support)⟩
theorem rule_78fa0e06bc4f_18 (e : Evidence) (t : Term) :
    review check_78fa0e06bc4f_18 e t = .stated ↔
    e.applies check_78fa0e06bc4f_18 = .yes ∧ e.matchesTopic check_78fa0e06bc4f_18 = .yes ∧
    (t = check_78fa0e06bc4f_18.main ∨ check_78fa0e06bc4f_18.paired = some t) :=
  stated_iff check_78fa0e06bc4f_18 e t
example : tests check_78fa0e06bc4f_18 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

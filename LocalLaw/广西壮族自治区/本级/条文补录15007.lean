import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《广西壮族自治区献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5b8d9a02e09
原文节选
第三条（节选）　提倡十八周岁至五十五周岁的健康公民（包括暂住的外地人员）自愿无偿献血。
单项政策用词核对
-/
def check_7bc53df7de51_3 : Rule :=
  ⟨"", "十八周岁至五十五周岁的健康公民（包括暂住的外地人员）自愿无偿献血", .promote, none⟩
theorem rule_7bc53df7de51_3 (e : Evidence) (t : Term) :
    review check_7bc53df7de51_3 e t = .stated ↔
    e.applies check_7bc53df7de51_3 = .yes ∧ e.matchesTopic check_7bc53df7de51_3 = .yes ∧
    (t = check_7bc53df7de51_3.main ∨ check_7bc53df7de51_3.paired = some t) :=
  stated_iff check_7bc53df7de51_3 e t
example : tests check_7bc53df7de51_3 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

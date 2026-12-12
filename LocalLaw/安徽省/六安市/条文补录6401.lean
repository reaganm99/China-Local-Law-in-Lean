import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《六安市革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831c043f7f6f15
原文节选
第十二条（节选）　鼓励、支持将符合条件的革命遗址遗迹申报为国家级、省级文物保护单位或者烈士纪念设施。
两项政策用词核对
-/
def check_11cf1ac2f1c6_12 : Rule :=
  ⟨"", "将符合条件的革命遗址遗迹申报为国家级、省级文物保护单位或者烈士纪念设施", .encourage, (some .support)⟩
theorem rule_11cf1ac2f1c6_12 (e : Evidence) (t : Term) :
    review check_11cf1ac2f1c6_12 e t = .stated ↔
    e.applies check_11cf1ac2f1c6_12 = .yes ∧ e.matchesTopic check_11cf1ac2f1c6_12 = .yes ∧
    (t = check_11cf1ac2f1c6_12.main ∨ check_11cf1ac2f1c6_12.paired = some t) :=
  stated_iff check_11cf1ac2f1c6_12 e t
example : tests check_11cf1ac2f1c6_12 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

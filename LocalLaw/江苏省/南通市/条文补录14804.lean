import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第十八条（节选）　鼓励依法利用符合条件的政府储备土地、桥下空间、边角空地等闲置场地，进行场地硬化后，设置临时公共停车场。
单项政策用词核对
-/
def check_ce0b4a0c23b1_18 : Rule :=
  ⟨"", "依法利用符合条件的政府储备土地、桥下空间、边角空地等闲置场地，进行场地硬化后，设置临时公共停车场", .encourage, none⟩
theorem rule_ce0b4a0c23b1_18 (e : Evidence) (t : Term) :
    review check_ce0b4a0c23b1_18 e t = .stated ↔
    e.applies check_ce0b4a0c23b1_18 = .yes ∧ e.matchesTopic check_ce0b4a0c23b1_18 = .yes ∧
    (t = check_ce0b4a0c23b1_18.main ∨ check_ce0b4a0c23b1_18.paired = some t) :=
  stated_iff check_ce0b4a0c23b1_18 e t
example : tests check_ce0b4a0c23b1_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

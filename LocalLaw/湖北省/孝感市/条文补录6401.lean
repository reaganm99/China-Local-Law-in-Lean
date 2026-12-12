import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《孝感市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a71e9cbbc04d6
原文节选
第十三条（节选）　鼓励利用待建土地、空闲厂区、桥下空间、边角空地等闲置场所，依法设置临时停车场。
单项政策用词核对
-/
def check_eda5b6702c72_13 : Rule :=
  ⟨"", "利用待建土地、空闲厂区、桥下空间、边角空地等闲置场所，依法设置临时停车场", .encourage, none⟩
theorem rule_eda5b6702c72_13 (e : Evidence) (t : Term) :
    review check_eda5b6702c72_13 e t = .stated ↔
    e.applies check_eda5b6702c72_13 = .yes ∧ e.matchesTopic check_eda5b6702c72_13 = .yes ∧
    (t = check_eda5b6702c72_13.main ∨ check_eda5b6702c72_13.paired = some t) :=
  stated_iff check_eda5b6702c72_13 e t
example : tests check_eda5b6702c72_13 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

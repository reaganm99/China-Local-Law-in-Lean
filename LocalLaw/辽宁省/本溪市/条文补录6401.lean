import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《本溪市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0682c757b55
原文节选
第十条（节选）　鼓励大中型企业和企业集团建立健全科学技术开发机构，小型企业可根据需要建立科学技术开发组织，乡镇、区街企业也应有相应的技术开发依托。
单项政策用词核对
-/
def check_01507dc4aa16_10 : Rule :=
  ⟨"", "大中型企业和企业集团建立健全科学技术开发机构，小型企业可根据需要建立科学技术开发组织，乡镇、区街企业也应有相应的技术开发依托", .encourage, none⟩
theorem rule_01507dc4aa16_10 (e : Evidence) (t : Term) :
    review check_01507dc4aa16_10 e t = .stated ↔
    e.applies check_01507dc4aa16_10 = .yes ∧ e.matchesTopic check_01507dc4aa16_10 = .yes ∧
    (t = check_01507dc4aa16_10.main ∨ check_01507dc4aa16_10.paired = some t) :=
  stated_iff check_01507dc4aa16_10 e t
example : tests check_01507dc4aa16_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

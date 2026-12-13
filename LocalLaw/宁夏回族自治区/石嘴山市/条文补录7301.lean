import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《石嘴山市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a92ae7753e08
原文节选
第三条（节选）　本条例所称城市公园是指由政府投资建设和管理，具有良好园林景观和相应的设施，具备改善生态、美化环境、游览休憩、文化健身和防灾避险等功能，向公众开放的公共场所。
定义的属类与限定语核对
-/
def check_216f9cbd1eb5_3 : Rule :=
  ⟨"城市公园", "由政府投资建设和管理，具有良好园林景观和相应的设施，具备改善生态、美化环境、游览休憩、文化健身和防灾避险等功能，向公众开放", "公共场所", []⟩
theorem rule_216f9cbd1eb5_3 (e : Evidence) :
    review check_216f9cbd1eb5_3 e = .matched ↔ fits check_216f9cbd1eb5_3 e :=
  matched_iff check_216f9cbd1eb5_3 e
example : tests check_216f9cbd1eb5_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第三条（节选）　本条例所称城市公园，是指在城市和县城规划区范围内具有良好的园林景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩、文化健身、科普宣传和防灾避险等功能，并向社会公众开放的公共场所。
定义的属类与限定语核对
-/
def check_946653ca0774_3 : Rule :=
  ⟨"城市公园", "在城市和县城规划区范围内具有良好的园林景观和较完善的配套设施，具备改善生态、美化环境、休闲游憩、文化健身、科普宣传和防灾避险等功能，并向社会公众开放", "公共场所", []⟩
theorem rule_946653ca0774_3 (e : Evidence) :
    review check_946653ca0774_3 e = .matched ↔ fits check_946653ca0774_3 e :=
  matched_iff check_946653ca0774_3 e
example : tests check_946653ca0774_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第二条（节选）　本规定所称前山河流域，是指本市行政区域内前山水道、广昌涌、沙心涌和东灌渠以及直接相连的重要支流形成的集水区域。
定义的属类与限定语核对
-/
def check_07cf58786979_2 : Rule :=
  ⟨"前山河流域", "本市行政区域内前山水道、广昌涌、沙心涌和东灌渠以及直接相连的重要支流形成", "集水区域", []⟩
theorem rule_07cf58786979_2 (e : Evidence) :
    review check_07cf58786979_2 e = .matched ↔ fits check_07cf58786979_2 e :=
  matched_iff check_07cf58786979_2 e
example : tests check_07cf58786979_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

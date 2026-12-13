import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第二条（节选）　本条例所称的地方性法规，是指由市人民代表大会及其常务委员会制定，报经省人民代表大会常务委员会批准，在本市行政区域内实施，具有普遍约束力的规范性文件。
定义的属类与限定语核对
-/
def check_88a1a68cbcbc_2 : Rule :=
  ⟨"地方性法规", "由市人民代表大会及其常务委员会制定，报经省人民代表大会常务委员会批准，在本市行政区域内实施，具有普遍约束力", "规范性文件", []⟩
theorem rule_88a1a68cbcbc_2 (e : Evidence) :
    review check_88a1a68cbcbc_2 e = .matched ↔ fits check_88a1a68cbcbc_2 e :=
  matched_iff check_88a1a68cbcbc_2 e
example : tests check_88a1a68cbcbc_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

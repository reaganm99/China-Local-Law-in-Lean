import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第三条（节选）　本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，恪守社会主义道德，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
定义的属类与限定语核对
-/
def check_59343dd7948c_3 : Rule :=
  ⟨"文明行为", "遵守宪法和法律、法规规定，践行社会主义核心价值观，恪守社会主义道德，维护公序良俗，引领社会风尚，推动社会文明进步", "行为", []⟩
theorem rule_59343dd7948c_3 (e : Evidence) :
    review check_59343dd7948c_3 e = .matched ↔ fits check_59343dd7948c_3 e :=
  matched_iff check_59343dd7948c_3 e
example : tests check_59343dd7948c_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

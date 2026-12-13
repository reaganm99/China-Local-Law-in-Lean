import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第五十一条（节选）　本条例所称热源单位，是指利用自行生产的热能为供热单位提供热能的单位。
定义的属类与限定语核对
-/
def check_428261599381_51 : Rule :=
  ⟨"热源单位", "利用自行生产的热能为供热单位提供热能", "单位", []⟩
theorem rule_428261599381_51 (e : Evidence) :
    review check_428261599381_51 e = .matched ↔ fits check_428261599381_51 e :=
  matched_iff check_428261599381_51 e
example : tests check_428261599381_51 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

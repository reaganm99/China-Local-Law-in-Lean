import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第三条（节选）　本条例所称城区重点绿地，是指以自然植被和人工植被为主要存在形态，生态、游憩、景观以及防灾等功能突出、需要长期保留的城市用地。
定义的属类与限定语核对
-/
def check_b0a44e93ee50_3 : Rule :=
  ⟨"城区重点绿地", "以自然植被和人工植被为主要存在形态，生态、游憩、景观以及防灾等功能突出、需要长期保留", "城市用地", []⟩
theorem rule_b0a44e93ee50_3 (e : Evidence) :
    review check_b0a44e93ee50_3 e = .matched ↔ fits check_b0a44e93ee50_3 e :=
  matched_iff check_b0a44e93ee50_3 e
example : tests check_b0a44e93ee50_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

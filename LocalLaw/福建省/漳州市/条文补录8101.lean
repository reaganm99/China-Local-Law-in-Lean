import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第五十四条（节选）　常务委员会法制工作委员会可以对具体问题的法规询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_a97c2fdcdf8b_54 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "具体问题的法规询问", "进行", "研究予以答复"⟩
theorem rule_a97c2fdcdf8b_54 (e : Evidence) :
    review check_a97c2fdcdf8b_54 e = .matched ↔ confirmed check_a97c2fdcdf8b_54 e :=
  matched_iff check_a97c2fdcdf8b_54 e
example : tests check_a97c2fdcdf8b_54 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
原文节选
第十八条（节选）　市、县（区）人民政府及其农业农村等主管部门应当对优先保护类耕地实施严格保护；
对字限定与同案行为核对
-/
def check_14f6752e9731_18 : Rule :=
  ⟨"市、县（区）人民政府及其农业农村等主管部门", false, .regarding, "优先保护类耕地", "实施", "严格保护"⟩
theorem rule_14f6752e9731_18 (e : Evidence) :
    review check_14f6752e9731_18 e = .matched ↔ confirmed check_14f6752e9731_18 e :=
  matched_iff check_14f6752e9731_18 e
example : tests check_14f6752e9731_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

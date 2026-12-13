import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第十条（节选）　乡级人民政府、街道办事处应当与村级河（湖）长签订协议书，
与字限定与同案行为核对
-/
def check_cff69a0b8181_10 : Rule :=
  ⟨"乡级人民政府、街道办事处", false, .withParty, "村级河（湖）长", "签订", "协议书"⟩
theorem rule_cff69a0b8181_10 (e : Evidence) :
    review check_cff69a0b8181_10 e = .matched ↔ confirmed check_cff69a0b8181_10 e :=
  matched_iff check_cff69a0b8181_10 e
example : tests check_cff69a0b8181_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第六十八条（节选）　市人民代表大会常务委员会工作机构可以对有关地方性法规具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_c9885e79679d_68 : Rule :=
  ⟨"市人民代表大会常务委员会工作机构", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_c9885e79679d_68 (e : Evidence) :
    review check_c9885e79679d_68 e = .matched ↔ confirmed check_c9885e79679d_68 e :=
  matched_iff check_c9885e79679d_68 e
example : tests check_c9885e79679d_68 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

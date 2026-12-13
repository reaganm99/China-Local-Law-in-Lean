import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十三条（节选）　法制工作委员会可以对有关法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_b974e8d83f89_53 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_b974e8d83f89_53 (e : Evidence) :
    review check_b974e8d83f89_53 e = .matched ↔ confirmed check_b974e8d83f89_53 e :=
  matched_iff check_b974e8d83f89_53 e
example : tests check_b974e8d83f89_53 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十九条（节选）　与梅州市相邻的乡镇人民政府、村民委员会可以与相邻乡镇、行政村加强暴雨灾害预警与响应合作，
与字限定与同案行为核对
-/
def check_26d719a891ec_39 : Rule :=
  ⟨"与梅州市相邻的乡镇人民政府、村民委员会", true, .withParty, "相邻乡镇、行政村", "加强", "暴雨灾害预警与响应合作"⟩
theorem rule_26d719a891ec_39 (e : Evidence) :
    review check_26d719a891ec_39 e = .matched ↔ confirmed check_26d719a891ec_39 e :=
  matched_iff check_26d719a891ec_39 e
example : tests check_26d719a891ec_39 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

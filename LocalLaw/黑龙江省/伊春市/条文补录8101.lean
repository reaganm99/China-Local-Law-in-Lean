import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十三条（节选）　常务委员会法制工作机构可以对地方性法规有关具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_b49fe23c210b_73 : Rule :=
  ⟨"常务委员会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_b49fe23c210b_73 (e : Evidence) :
    review check_b49fe23c210b_73 e = .matched ↔ confirmed check_b49fe23c210b_73 e :=
  matched_iff check_b49fe23c210b_73 e
example : tests check_b49fe23c210b_73 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第三十八条（节选）　建设单位或者个人申请规划许可，应当对申请材料的真实性、准确性和合法性负责。
对字限定与同案行为核对
-/
def check_e661935c6fa3_38 : Rule :=
  ⟨"建设单位或者个人申请规划许可，", false, .regarding, "申请材料的真实性、准确性和合法性", "负责", ""⟩
theorem rule_e661935c6fa3_38 (e : Evidence) :
    review check_e661935c6fa3_38 e = .matched ↔ confirmed check_e661935c6fa3_38 e :=
  matched_iff check_e661935c6fa3_38 e
example : tests check_e661935c6fa3_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

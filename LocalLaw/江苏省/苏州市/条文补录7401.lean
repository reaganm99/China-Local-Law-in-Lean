import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第五条（节选）　继续教育的内容，应当根据社会主义市场经济和现代科学技术的发展需要，以有关专业技术方面的新理论、新技术、新技能、新信息、新知识、新方法为重点，
实际情况和需要核对
-/
def check_2a212e78adea_5 : Rule :=
  ⟨"继续教育的内容，", .duty, .need, "根据社会主义市场经济和现代科学技术的发展需要", "以有关专业技术方面的新理论、新技术、新技能、新信息、新知识、新方法为重点"⟩
theorem rule_2a212e78adea_5 (e : Evidence) :
    review check_2a212e78adea_5 e = .matched ↔ confirmed check_2a212e78adea_5 e :=
  matched_iff check_2a212e78adea_5 e
example : tests check_2a212e78adea_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第十一条（节选）　市民按照规定开展终身学习，
明列依据与办理记录核对
-/
def check_20e22f94e454_11 : Rule :=
  ⟨"市民", .record, .rule, "按照规定", "开展终身学习"⟩
theorem rule_20e22f94e454_11 (e : Evidence) :
    review check_20e22f94e454_11 e = .matched ↔ confirmed check_20e22f94e454_11 e :=
  matched_iff check_20e22f94e454_11 e
example : tests check_20e22f94e454_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第五十八条（节选）　按照国家和自治区有关规定，自主设置、调整和评聘专业技术职务岗位；
明列依据与办理记录核对
-/
def check_b3f9693070ff_58 : Rule :=
  ⟨"", .record, .rule, "按照国家和自治区有关规定", "自主设置、调整和评聘专业技术职务岗位"⟩
theorem rule_b3f9693070ff_58 (e : Evidence) :
    review check_b3f9693070ff_58 e = .matched ↔ confirmed check_b3f9693070ff_58 e :=
  matched_iff check_b3f9693070ff_58 e
example : tests check_b3f9693070ff_58 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

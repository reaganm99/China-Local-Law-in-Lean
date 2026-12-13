import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十五条（节选）　市人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促年度立法计划的落实。
明列依据与办理记录核对
-/
def check_0ce8f41ab7e1_15 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促年度立法计划的落实"⟩
theorem rule_0ce8f41ab7e1_15 (e : Evidence) :
    review check_0ce8f41ab7e1_15 e = .matched ↔ confirmed check_0ce8f41ab7e1_15 e :=
  matched_iff check_0ce8f41ab7e1_15 e
example : tests check_0ce8f41ab7e1_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第七条（节选）　市、县（市、区）人民政府按照全国统一大市场建设要求，落实国家和省发展战略，
明列依据与办理记录核对
-/
def check_8dd29563165c_7 : Rule :=
  ⟨"市、县（市、区）人民政府", .record, .requirement, "按照全国统一大市场建设要求", "落实国家和省发展战略"⟩
theorem rule_8dd29563165c_7 (e : Evidence) :
    review check_8dd29563165c_7 e = .matched ↔ confirmed check_8dd29563165c_7 e :=
  matched_iff check_8dd29563165c_7 e
example : tests check_8dd29563165c_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

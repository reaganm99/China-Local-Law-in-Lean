import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
原文节选
第十八条（节选）　市人民代表大会常务委员会法制工作机构按照常务委员会的要求，督促年度立法计划的落实。
明列依据与办理记录核对
-/
def check_6debdb6cee23_18 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促年度立法计划的落实"⟩
theorem rule_6debdb6cee23_18 (e : Evidence) :
    review check_6debdb6cee23_18 e = .matched ↔ confirmed check_6debdb6cee23_18 e :=
  matched_iff check_6debdb6cee23_18 e
example : tests check_6debdb6cee23_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《宜宾市茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c02716347e95
原文节选
第十六条（节选）　一百年树龄以上的古茶树或者具有重要历史、文化、科学、景观价值以及重要纪念意义的茶树，按照古树名木相关规定进行保护。
明列依据与办理记录核对
-/
def check_e092c89d0bea_16 : Rule :=
  ⟨"一百年树龄以上的古茶树或者具有重要历史、文化、科学、景观价值以及重要纪念意义的茶树，", .record, .rule, "按照古树名木相关规定", "进行保护"⟩
theorem rule_e092c89d0bea_16 (e : Evidence) :
    review check_e092c89d0bea_16 e = .matched ↔ confirmed check_e092c89d0bea_16 e :=
  matched_iff check_e092c89d0bea_16 e
example : tests check_e092c89d0bea_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

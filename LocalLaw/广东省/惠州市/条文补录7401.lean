import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《惠州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d6278545b1e61
原文节选
第二十三条（节选）　市、县（区）人民政府及有关部门，按照治理工作方案要求，建立健全治理协作和联动机制，
明列依据与办理记录核对
-/
def check_43dc1652ebf3_23 : Rule :=
  ⟨"市、县（区）人民政府及有关部门，", .record, .requirement, "按照治理工作方案要求", "建立健全治理协作和联动机制"⟩
theorem rule_43dc1652ebf3_23 (e : Evidence) :
    review check_43dc1652ebf3_23 e = .matched ↔ confirmed check_43dc1652ebf3_23 e :=
  matched_iff check_43dc1652ebf3_23 e
example : tests check_43dc1652ebf3_23 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第五条（节选）　市、县（市）区人民政府的其他有关部门、园区管理机构、中省直驻营单位，按照各自职责做好对民营经济组织的服务指导等工作。
明列依据与办理记录核对
-/
def check_f29c50d73e8b_5 : Rule :=
  ⟨"市、县（市）区人民政府的其他有关部门、园区管理机构、中省直驻营单位，", .record, .division, "按照各自职责", "做好对民营经济组织的服务指导等工作"⟩
theorem rule_f29c50d73e8b_5 (e : Evidence) :
    review check_f29c50d73e8b_5 e = .matched ↔ confirmed check_f29c50d73e8b_5 e :=
  matched_iff check_f29c50d73e8b_5 e
example : tests check_f29c50d73e8b_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十八条（节选）　养老服务机构根据相关规定享受税费优惠政策。
明列依据与办理记录核对
-/
def check_55da72512b7b_58 : Rule :=
  ⟨"养老服务机构", .record, .rule, "根据相关规定", "享受税费优惠政策"⟩
theorem rule_55da72512b7b_58 (e : Evidence) :
    review check_55da72512b7b_58 e = .matched ↔ confirmed check_55da72512b7b_58 e :=
  matched_iff check_55da72512b7b_58 e
example : tests check_55da72512b7b_58 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

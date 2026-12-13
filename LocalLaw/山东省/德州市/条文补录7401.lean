import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第六十四条（节选）　审计机关按照有关规定，对政府设立的养老服务组织的财务状况和其他养老服务组织接受的政府补贴、补助资金使用情况进行审计监督。
明列依据与办理记录核对
-/
def check_ea2533851d58_64 : Rule :=
  ⟨"审计机关", .record, .rule, "按照有关规定", "对政府设立的养老服务组织的财务状况和其他养老服务组织接受的政府补贴、补助资金使用情况进行审计监督"⟩
theorem rule_ea2533851d58_64 (e : Evidence) :
    review check_ea2533851d58_64 e = .matched ↔ confirmed check_ea2533851d58_64 e :=
  matched_iff check_ea2533851d58_64 e
example : tests check_ea2533851d58_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

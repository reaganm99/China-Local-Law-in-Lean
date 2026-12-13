import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《濮阳市戚城遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a74c46d5f
原文节选
第六条（节选）　市人民政府依照法定程序组织编制戚城遗址保护规划。
明列依据与办理记录核对
-/
def check_282153c93621_6 : Rule :=
  ⟨"市人民政府", .record, .process, "依照法定程序", "组织编制戚城遗址保护规划"⟩
theorem rule_282153c93621_6 (e : Evidence) :
    review check_282153c93621_6 e = .matched ↔ confirmed check_282153c93621_6 e :=
  matched_iff check_282153c93621_6 e
example : tests check_282153c93621_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

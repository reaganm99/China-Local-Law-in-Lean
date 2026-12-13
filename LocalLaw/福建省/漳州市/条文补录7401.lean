import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十一条（节选）　漳州古城保护规划依照法定程序报批；
明列依据与办理记录核对
-/
def check_ee2e672cd247_11 : Rule :=
  ⟨"漳州古城保护规划", .record, .process, "依照法定程序", "报批"⟩
theorem rule_ee2e672cd247_11 (e : Evidence) :
    review check_ee2e672cd247_11 e = .matched ↔ confirmed check_ee2e672cd247_11 e :=
  matched_iff check_ee2e672cd247_11 e
example : tests check_ee2e672cd247_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

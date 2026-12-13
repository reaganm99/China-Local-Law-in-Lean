import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《呼和浩特市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a465528d7
原文节选
第二十六条（节选）　抚恤金及家属待遇由市民政局按国家有关规定办理。
明列依据与办理记录核对
-/
def check_6763d18b9d4d_26 : Rule :=
  ⟨"抚恤金及家属待遇由市民政局", .record, .rule, "按国家有关规定", "办理"⟩
theorem rule_6763d18b9d4d_26 (e : Evidence) :
    review check_6763d18b9d4d_26 e = .matched ↔ confirmed check_6763d18b9d4d_26 e :=
  matched_iff check_6763d18b9d4d_26 e
example : tests check_6763d18b9d4d_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

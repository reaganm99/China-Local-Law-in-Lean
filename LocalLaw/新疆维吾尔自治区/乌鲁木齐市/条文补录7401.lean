import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第十七条（节选）　投资者在经开区投资，按规定享受国家、自治区、市和经开区的优惠政策。
明列依据与办理记录核对
-/
def check_ffcc97c95ed1_17 : Rule :=
  ⟨"投资者在经开区投资，", .record, .rule, "按规定", "享受国家、自治区、市和经开区的优惠政策"⟩
theorem rule_ffcc97c95ed1_17 (e : Evidence) :
    review check_ffcc97c95ed1_17 e = .matched ↔ confirmed check_ffcc97c95ed1_17 e :=
  matched_iff check_ffcc97c95ed1_17 e
example : tests check_ffcc97c95ed1_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

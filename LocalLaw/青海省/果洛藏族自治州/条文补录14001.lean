import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《果洛藏族自治州全域无垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04797309208ee
原文节选
第十条（节选）　可回收物、可降解有机物应当按照相关规定进行利用处置，
明列依据与办理记录核对
-/
def check_1710a407b6c0_10 : Rule :=
  ⟨"可回收物、可降解有机物", .duty, .rule, "按照相关规定", "进行利用处置"⟩
theorem rule_1710a407b6c0_10 (e : Evidence) :
    review check_1710a407b6c0_10 e = .matched ↔ confirmed check_1710a407b6c0_10 e :=
  matched_iff check_1710a407b6c0_10 e
example : tests check_1710a407b6c0_10 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

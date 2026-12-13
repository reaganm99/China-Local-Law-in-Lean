import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第三条（节选）　本条例规定之外的其他分散式饮用水水源的保护和管理依照国家有关规定执行。
明列依据与办理记录核对
-/
def check_b01c60b5529a_3 : Rule :=
  ⟨"本条例规定之外的其他分散式饮用水水源的保护和管理", .record, .rule, "依照国家有关规定", "执行"⟩
theorem rule_b01c60b5529a_3 (e : Evidence) :
    review check_b01c60b5529a_3 e = .matched ↔ confirmed check_b01c60b5529a_3 e :=
  matched_iff check_b01c60b5529a_3 e
example : tests check_b01c60b5529a_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

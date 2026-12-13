import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文节选
第十三条（节选）　市、县级人民政府人力资源社会保障主管部门对在本地开办农家乐的创业主体，按照相关规定落实就业创业优惠政策，
明列依据与办理记录核对
-/
def check_825d5d748cb5_13 : Rule :=
  ⟨"市、县级人民政府人力资源社会保障主管部门对在本地开办农家乐的创业主体，", .record, .rule, "按照相关规定", "落实就业创业优惠政策"⟩
theorem rule_825d5d748cb5_13 (e : Evidence) :
    review check_825d5d748cb5_13 e = .matched ↔ confirmed check_825d5d748cb5_13 e :=
  matched_iff check_825d5d748cb5_13 e
example : tests check_825d5d748cb5_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

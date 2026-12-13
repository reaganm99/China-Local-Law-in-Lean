import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第十六条（节选）　采石场修复工程由市、县（区）人民政府国土资源行政主管部门按照有关规定组织验收。
明列依据与办理记录核对
-/
def check_5c8d379578ef_16 : Rule :=
  ⟨"采石场修复工程由市、县（区）人民政府国土资源行政主管部门", .record, .rule, "按照有关规定", "组织验收"⟩
theorem rule_5c8d379578ef_16 (e : Evidence) :
    review check_5c8d379578ef_16 e = .matched ↔ confirmed check_5c8d379578ef_16 e :=
  matched_iff check_5c8d379578ef_16 e
example : tests check_5c8d379578ef_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

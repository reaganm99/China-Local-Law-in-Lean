import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十四条（节选）　区民防办应当根据市民防工程建设规划，会同有关部门编制本行政区域的民防工程建设规划，
明列依据与办理记录核对
-/
def check_aca421d320bd_34 : Rule :=
  ⟨"区民防办", .duty, .plan, "根据市民防工程建设规划", "会同有关部门编制本行政区域的民防工程建设规划"⟩
theorem rule_aca421d320bd_34 (e : Evidence) :
    review check_aca421d320bd_34 e = .matched ↔ confirmed check_aca421d320bd_34 e :=
  matched_iff check_aca421d320bd_34 e
example : tests check_aca421d320bd_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

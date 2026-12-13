import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十四条（节选）　市人民政府规章制定程序按国务院有关规定执行。
明列依据与办理记录核对
-/
def check_220289818c48_64 : Rule :=
  ⟨"市人民政府规章制定程序", .record, .rule, "按国务院有关规定", "执行"⟩
theorem rule_220289818c48_64 (e : Evidence) :
    review check_220289818c48_64 e = .matched ↔ confirmed check_220289818c48_64 e :=
  matched_iff check_220289818c48_64 e
example : tests check_220289818c48_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

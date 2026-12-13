import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第四条（节选）　羊卓雍错保护范围按照功能和保护要求，分为核心保护区和一般保护区。
明列依据与办理记录核对
-/
def check_0a781e34c219_4 : Rule :=
  ⟨"羊卓雍错保护范围", .record, .requirement, "按照功能和保护要求", "分为核心保护区和一般保护区"⟩
theorem rule_0a781e34c219_4 (e : Evidence) :
    review check_0a781e34c219_4 e = .matched ↔ confirmed check_0a781e34c219_4 e :=
  matched_iff check_0a781e34c219_4 e
example : tests check_0a781e34c219_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

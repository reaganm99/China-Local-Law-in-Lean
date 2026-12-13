import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二条（节选）　按照国家标准，风景区划分为特级保护区、一级保护区、二级保护区和三级保护区。
明列依据与办理记录核对
-/
def check_e398a73395eb_2 : Rule :=
  ⟨"", .record, .standard, "按照国家标准", "风景区划分为特级保护区、一级保护区、二级保护区和三级保护区"⟩
theorem rule_e398a73395eb_2 (e : Evidence) :
    review check_e398a73395eb_2 e = .matched ↔ confirmed check_e398a73395eb_2 e :=
  matched_iff check_e398a73395eb_2 e
example : tests check_e398a73395eb_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

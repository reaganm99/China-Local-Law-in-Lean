import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第六十五条（节选）　旅游景区（点）管理机构应当根据有关规定对游览范围作出明确界定，
明列依据与办理记录核对
-/
def check_00a1e21648f1_65 : Rule :=
  ⟨"旅游景区（点）管理机构", .duty, .rule, "根据有关规定", "对游览范围作出明确界定"⟩
theorem rule_00a1e21648f1_65 (e : Evidence) :
    review check_00a1e21648f1_65 e = .matched ↔ confirmed check_00a1e21648f1_65 e :=
  matched_iff check_00a1e21648f1_65 e
example : tests check_00a1e21648f1_65 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

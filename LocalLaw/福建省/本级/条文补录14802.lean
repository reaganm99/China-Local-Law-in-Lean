import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第四条（节选）　武夷山风景名胜区、城村汉城遗址、自然保护区管理机构(以下称武夷山世界遗产管理机构)，按照各自职责，具体负责武夷山世界遗产的保护管理工作。
明列依据与办理记录核对
-/
def check_0bc4ca759e9e_4 : Rule :=
  ⟨"武夷山风景名胜区、城村汉城遗址、自然保护区管理机构(以下称武夷山世界遗产管理机构)，", .record, .division, "按照各自职责", "具体负责武夷山世界遗产的保护管理工作"⟩
theorem rule_0bc4ca759e9e_4 (e : Evidence) :
    review check_0bc4ca759e9e_4 e = .matched ↔ confirmed check_0bc4ca759e9e_4 e :=
  matched_iff check_0bc4ca759e9e_4 e
example : tests check_0bc4ca759e9e_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

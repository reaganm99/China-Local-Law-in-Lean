import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第三十二条（节选）　城市规划区内闲置的国有建设用地，土地使用权人应当按照城市绿化主管部门的要求进行临时绿化，
明列依据与办理记录核对
-/
def check_95a3f9332520_32 : Rule :=
  ⟨"城市规划区内闲置的国有建设用地，土地使用权人", .duty, .requirement, "按照城市绿化主管部门的要求", "进行临时绿化"⟩
theorem rule_95a3f9332520_32 (e : Evidence) :
    review check_95a3f9332520_32 e = .matched ↔ confirmed check_95a3f9332520_32 e :=
  matched_iff check_95a3f9332520_32 e
example : tests check_95a3f9332520_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

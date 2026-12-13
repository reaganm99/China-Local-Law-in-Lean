import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《曲靖市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856243182e7bae
原文节选
第七条（节选）　发展改革、财政、住房城乡建设、生态环境、自然资源规划、卫生健康等相关职能部门依照各自职责做好乡村清洁工作，
明列依据与办理记录核对
-/
def check_7eb5eaa6fd6e_7 : Rule :=
  ⟨"发展改革、财政、住房城乡建设、生态环境、自然资源规划、卫生健康等相关职能部门", .record, .division, "依照各自职责", "做好乡村清洁工作"⟩
theorem rule_7eb5eaa6fd6e_7 (e : Evidence) :
    review check_7eb5eaa6fd6e_7 e = .matched ↔ confirmed check_7eb5eaa6fd6e_7 e :=
  matched_iff check_7eb5eaa6fd6e_7 e
example : tests check_7eb5eaa6fd6e_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

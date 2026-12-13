import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吕梁市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169faba1fb56f5a
原文节选
第十一条（节选）　市、县（市、区）人民政府发改、经信、住建、农业、林业、水利、交通、国土等行政主管部门，按照各自职责做好机动车和非道路移动机械排气污染防治工作。
明列依据与办理记录核对
-/
def check_5b4100ec8d2b_11 : Rule :=
  ⟨"市、县（市、区）人民政府发改、经信、住建、农业、林业、水利、交通、国土等行政主管部门，", .record, .division, "按照各自职责", "做好机动车和非道路移动机械排气污染防治工作"⟩
theorem rule_5b4100ec8d2b_11 (e : Evidence) :
    review check_5b4100ec8d2b_11 e = .matched ↔ confirmed check_5b4100ec8d2b_11 e :=
  matched_iff check_5b4100ec8d2b_11 e
example : tests check_5b4100ec8d2b_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

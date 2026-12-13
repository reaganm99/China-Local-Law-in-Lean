import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第六条（节选）　市、县（市、区）人才科技融合发展工作责任单位按照职责分工，指导、管理本行业、本系统的人才科技融合发展工作，
明列依据与办理记录核对
-/
def check_c473d4a755b9_6 : Rule :=
  ⟨"市、县（市、区）人才科技融合发展工作责任单位", .record, .division, "按照职责分工", "指导、管理本行业、本系统的人才科技融合发展工作"⟩
theorem rule_c473d4a755b9_6 (e : Evidence) :
    review check_c473d4a755b9_6 e = .matched ↔ confirmed check_c473d4a755b9_6 e :=
  matched_iff check_c473d4a755b9_6 e
example : tests check_c473d4a755b9_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

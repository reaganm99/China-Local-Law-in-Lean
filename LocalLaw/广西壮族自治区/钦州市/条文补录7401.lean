import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第二十六条（节选）　年度绩效考评结果按照规定进行通报，
明列依据与办理记录核对
-/
def check_92d9d18e5196_26 : Rule :=
  ⟨"年度绩效考评结果", .record, .rule, "按照规定", "进行通报"⟩
theorem rule_92d9d18e5196_26 (e : Evidence) :
    review check_92d9d18e5196_26 e = .matched ↔ confirmed check_92d9d18e5196_26 e :=
  matched_iff check_92d9d18e5196_26 e
example : tests check_92d9d18e5196_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

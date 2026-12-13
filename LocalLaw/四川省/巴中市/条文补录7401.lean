import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第十九条（节选）　常务委员会法制工作机构按照常务委员会的要求，督促年度立法计划的落实。
明列依据与办理记录核对
-/
def check_a86a5b2b49ea_19 : Rule :=
  ⟨"常务委员会法制工作机构", .record, .requirement, "按照常务委员会的要求", "督促年度立法计划的落实"⟩
theorem rule_a86a5b2b49ea_19 (e : Evidence) :
    review check_a86a5b2b49ea_19 e = .matched ↔ confirmed check_a86a5b2b49ea_19 e :=
  matched_iff check_a86a5b2b49ea_19 e
example : tests check_a86a5b2b49ea_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第八条（节选）　石窟保护规划依照法定权限、法定程序进行编制、批准和公布，
明列依据与办理记录核对
-/
def check_8a715ae5fc2c_8 : Rule :=
  ⟨"石窟保护规划", .record, .process, "依照法定权限、法定程序", "进行编制、批准和公布"⟩
theorem rule_8a715ae5fc2c_8 (e : Evidence) :
    review check_8a715ae5fc2c_8 e = .matched ↔ confirmed check_8a715ae5fc2c_8 e :=
  matched_iff check_8a715ae5fc2c_8 e
example : tests check_8a715ae5fc2c_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

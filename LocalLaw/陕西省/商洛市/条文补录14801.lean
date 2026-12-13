import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第二十条（节选）　市、县（区）人民政府根据实际情况，在重大节假日或者举办大型活动期间，
实际情况和需要核对
-/
def check_2c9f7054c36e_20 : Rule :=
  ⟨"市、县（区）人民政府", .record, .circumstance, "根据实际情况", "在重大节假日或者举办大型活动期间"⟩
theorem rule_2c9f7054c36e_20 (e : Evidence) :
    review check_2c9f7054c36e_20 e = .matched ↔ confirmed check_2c9f7054c36e_20 e :=
  matched_iff check_2c9f7054c36e_20 e
example : tests check_2c9f7054c36e_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

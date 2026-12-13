import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第十四条（节选）　县（市）、乡（镇）人民政府应当结合当地实际，因地制宜，
实际情况和需要核对
-/
def check_9c91266d1792_14 : Rule :=
  ⟨"县（市）、乡（镇）人民政府", .duty, .circumstance, "结合当地实际", "因地制宜"⟩
theorem rule_9c91266d1792_14 (e : Evidence) :
    review check_9c91266d1792_14 e = .matched ↔ confirmed check_9c91266d1792_14 e :=
  matched_iff check_9c91266d1792_14 e
example : tests check_9c91266d1792_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

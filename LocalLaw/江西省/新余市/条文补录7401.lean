import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第四条（节选）　颐养之家遵循政府主导、社会参与、家庭尽责、适度普惠、自愿选择、就近便利的原则，按照可复制、可推广、可持续、可提升的要求，推动颐养之家健康发展。
明列依据与办理记录核对
-/
def check_0ea7872f2569_4 : Rule :=
  ⟨"颐养之家遵循政府主导、社会参与、家庭尽责、适度普惠、自愿选择、就近便利的原则，", .record, .requirement, "按照可复制、可推广、可持续、可提升的要求", "推动颐养之家健康发展"⟩
theorem rule_0ea7872f2569_4 (e : Evidence) :
    review check_0ea7872f2569_4 e = .matched ↔ confirmed check_0ea7872f2569_4 e :=
  matched_iff check_0ea7872f2569_4 e
example : tests check_0ea7872f2569_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十七条（节选）　逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准支付赔偿金。
明列依据与办理记录核对
-/
def check_505ecf508649_47 : Rule :=
  ⟨"逾期不支付的，责令用人单位", .record, .standard, "按照应付金额百分之五十以上百分之一百以下的标准", "支付赔偿金"⟩
theorem rule_505ecf508649_47 (e : Evidence) :
    review check_505ecf508649_47 e = .matched ↔ confirmed check_505ecf508649_47 e :=
  matched_iff check_505ecf508649_47 e
example : tests check_505ecf508649_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

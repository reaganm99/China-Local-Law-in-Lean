import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十四条（节选）　自治区人民政府以及玉林市人民政府根据需要，在不违背法律、法规的原则下，
实际情况和需要核对
-/
def check_f121466f2ac8_24 : Rule :=
  ⟨"自治区人民政府以及玉林市人民政府", .record, .need, "根据需要", "在不违背法律、法规的原则下"⟩
theorem rule_f121466f2ac8_24 (e : Evidence) :
    review check_f121466f2ac8_24 e = .matched ↔ confirmed check_f121466f2ac8_24 e :=
  matched_iff check_f121466f2ac8_24 e
example : tests check_f121466f2ac8_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十九条（节选）　市人民政府生态环境主管部门会同发展改革、工业和信息化部门根据国家产业政策指导目录和市大气污染防治工作要求，制定市环境准入清单，
明列依据与办理记录核对
-/
def check_69e1f0ff1adc_19 : Rule :=
  ⟨"市人民政府生态环境主管部门会同发展改革、工业和信息化部门", .record, .requirement, "根据国家产业政策指导目录和市大气污染防治工作要求", "制定市环境准入清单"⟩
theorem rule_69e1f0ff1adc_19 (e : Evidence) :
    review check_69e1f0ff1adc_19 e = .matched ↔ confirmed check_69e1f0ff1adc_19 e :=
  matched_iff check_69e1f0ff1adc_19 e
example : tests check_69e1f0ff1adc_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

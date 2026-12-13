import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十三条（节选）　设立市、县、乡、村四级河湖长，各级河湖长按照法律法规及相关规定履行职责。
明列依据与办理记录核对
-/
def check_d69535dbb2d1_13 : Rule :=
  ⟨"设立市、县、乡、村四级河湖长，各级河湖长", .record, .rule, "按照法律法规及相关规定", "履行职责"⟩
theorem rule_d69535dbb2d1_13 (e : Evidence) :
    review check_d69535dbb2d1_13 e = .matched ↔ confirmed check_d69535dbb2d1_13 e :=
  matched_iff check_d69535dbb2d1_13 e
example : tests check_d69535dbb2d1_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第三十九条（节选）　在历史城区、历史文化街区内，根据整体风貌特点和不同风貌要素的保护要求，分区控制建筑高度。
明列依据与办理记录核对
-/
def check_f8e0212388ad_39 : Rule :=
  ⟨"在历史城区、历史文化街区内，", .record, .requirement, "根据整体风貌特点和不同风貌要素的保护要求", "分区控制建筑高度"⟩
theorem rule_f8e0212388ad_39 (e : Evidence) :
    review check_f8e0212388ad_39 e = .matched ↔ confirmed check_f8e0212388ad_39 e :=
  matched_iff check_f8e0212388ad_39 e
example : tests check_f8e0212388ad_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第二十条（节选）　需要上级处理、查处的违法行为，按照规定履行报告职责。
明列依据与办理记录核对
-/
def check_5e7102f40bf4_20 : Rule :=
  ⟨"需要上级处理、查处的违法行为，", .record, .rule, "按照规定", "履行报告职责"⟩
theorem rule_5e7102f40bf4_20 (e : Evidence) :
    review check_5e7102f40bf4_20 e = .matched ↔ confirmed check_5e7102f40bf4_20 e :=
  matched_iff check_5e7102f40bf4_20 e
example : tests check_5e7102f40bf4_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

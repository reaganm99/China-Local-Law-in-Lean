import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十条（节选）　市、县区人民政府对在红色革命遗址遗迹保护和利用工作中做出突出贡献的单位和个人，按照有关规定给予表扬。
明列依据与办理记录核对
-/
def check_51abef99a56e_10 : Rule :=
  ⟨"市、县区人民政府对在红色革命遗址遗迹保护和利用工作中做出突出贡献的单位和个人，", .record, .rule, "按照有关规定", "给予表扬"⟩
theorem rule_51abef99a56e_10 (e : Evidence) :
    review check_51abef99a56e_10 e = .matched ↔ confirmed check_51abef99a56e_10 e :=
  matched_iff check_51abef99a56e_10 e
example : tests check_51abef99a56e_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第十四条（节选）　根据保护要求，划分为一级保护区、二级保护区和准保护区。
明列依据与办理记录核对
-/
def check_8c227f46cd81_14 : Rule :=
  ⟨"", .record, .requirement, "根据保护要求", "划分为一级保护区、二级保护区和准保护区"⟩
theorem rule_8c227f46cd81_14 (e : Evidence) :
    review check_8c227f46cd81_14 e = .matched ↔ confirmed check_8c227f46cd81_14 e :=
  matched_iff check_8c227f46cd81_14 e
example : tests check_8c227f46cd81_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

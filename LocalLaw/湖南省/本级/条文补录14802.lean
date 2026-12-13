import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《湖南省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281876cb592c
原文节选
第二十条（节选）　法律援助事项办结后，法律援助人员应当按有关规定向法律援助机构提交结案报告和有关法律文书，
明列依据与办理记录核对
-/
def check_750fb3fb3356_20 : Rule :=
  ⟨"法律援助事项办结后，法律援助人员", .duty, .rule, "按有关规定", "向法律援助机构提交结案报告和有关法律文书"⟩
theorem rule_750fb3fb3356_20 (e : Evidence) :
    review check_750fb3fb3356_20 e = .matched ↔ confirmed check_750fb3fb3356_20 e :=
  matched_iff check_750fb3fb3356_20 e
example : tests check_750fb3fb3356_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

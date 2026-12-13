import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
原文节选
第八条（节选）　市江河岸线及陆域资源管理委员会成员单位按照各自职责，依法对岸线利用实施监督管理。
明列依据与办理记录核对
-/
def check_f9994dfa1545_8 : Rule :=
  ⟨"市江河岸线及陆域资源管理委员会成员单位", .record, .division, "按照各自职责", "依法对岸线利用实施监督管理"⟩
theorem rule_f9994dfa1545_8 (e : Evidence) :
    review check_f9994dfa1545_8 e = .matched ↔ confirmed check_f9994dfa1545_8 e :=
  matched_iff check_f9994dfa1545_8 e
example : tests check_f9994dfa1545_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

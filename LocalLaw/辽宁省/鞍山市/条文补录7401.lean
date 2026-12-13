import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第八条（节选）　住房和城乡建设、财政、金融、审计、工会等部门和组织，按照各自职责，共同做好全市住房公积金的管理与监督工作。
明列依据与办理记录核对
-/
def check_ed219cc9e0fa_8 : Rule :=
  ⟨"住房和城乡建设、财政、金融、审计、工会等部门和组织，", .record, .division, "按照各自职责", "共同做好全市住房公积金的管理与监督工作"⟩
theorem rule_ed219cc9e0fa_8 (e : Evidence) :
    review check_ed219cc9e0fa_8 e = .matched ↔ confirmed check_ed219cc9e0fa_8 e :=
  matched_iff check_ed219cc9e0fa_8 e
example : tests check_ed219cc9e0fa_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第十二条（节选）　物业服务企业应当按照要求服从政府统一指挥，
明列依据与办理记录核对
-/
def check_88c5a80c8c16_12 : Rule :=
  ⟨"物业服务企业", .duty, .requirement, "按照要求", "服从政府统一指挥"⟩
theorem rule_88c5a80c8c16_12 (e : Evidence) :
    review check_88c5a80c8c16_12 e = .matched ↔ confirmed check_88c5a80c8c16_12 e :=
  matched_iff check_88c5a80c8c16_12 e
example : tests check_88c5a80c8c16_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第十五条（节选）　快递经营企业在分拣、运输、收投快件时，应当按照行业标准规范操作，
明列依据与办理记录核对
-/
def check_fcc82348d1ae_15 : Rule :=
  ⟨"快递经营企业在分拣、运输、收投快件时，", .duty, .standard, "按照行业标准", "规范操作"⟩
theorem rule_fcc82348d1ae_15 (e : Evidence) :
    review check_fcc82348d1ae_15 e = .matched ↔ confirmed check_fcc82348d1ae_15 e :=
  matched_iff check_fcc82348d1ae_15 e
example : tests check_fcc82348d1ae_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十六条（节选）　取水审批机关按照审批程序进行审查并做出决定。
明列依据与办理记录核对
-/
def check_3c866d3e024b_16 : Rule :=
  ⟨"取水审批机关", .record, .process, "按照审批程序", "进行审查并做出决定"⟩
theorem rule_3c866d3e024b_16 (e : Evidence) :
    review check_3c866d3e024b_16 e = .matched ↔ confirmed check_3c866d3e024b_16 e :=
  matched_iff check_3c866d3e024b_16 e
example : tests check_3c866d3e024b_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

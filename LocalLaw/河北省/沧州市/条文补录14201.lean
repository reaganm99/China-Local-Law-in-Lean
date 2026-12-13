import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《沧州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6e29d382026
原文节选
第十七条（节选）　快递企业在分拣作业时应当按照行业标准进行操作，
明列依据与办理记录核对
-/
def check_0f20c2466ad0_17 : Rule :=
  ⟨"快递企业在分拣作业时", .duty, .standard, "按照行业标准", "进行操作"⟩
theorem rule_0f20c2466ad0_17 (e : Evidence) :
    review check_0f20c2466ad0_17 e = .matched ↔ confirmed check_0f20c2466ad0_17 e :=
  matched_iff check_0f20c2466ad0_17 e
example : tests check_0f20c2466ad0_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

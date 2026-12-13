import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十七条（节选）　列入立法规划、立法计划的地方性法规一般由市人民政府、专门委员会、常务委员会工作机构按照各自职责组织起草。
明列依据与办理记录核对
-/
def check_293e5007a7be_17 : Rule :=
  ⟨"列入立法规划、立法计划的地方性法规一般由市人民政府、专门委员会、常务委员会工作机构", .record, .division, "按照各自职责", "组织起草"⟩
theorem rule_293e5007a7be_17 (e : Evidence) :
    review check_293e5007a7be_17 e = .matched ↔ confirmed check_293e5007a7be_17 e :=
  matched_iff check_293e5007a7be_17 e
example : tests check_293e5007a7be_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

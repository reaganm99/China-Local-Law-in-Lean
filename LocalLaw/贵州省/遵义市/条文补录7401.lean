import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第十一条（节选）　市人民政府民政主管部门、交通运输主管部门依法组织对全市农村公路进行命名和编号管理，农村公路的命名和编号按照法律法规及相关标准确定。
明列依据与办理记录核对
-/
def check_be816bd445be_11 : Rule :=
  ⟨"市人民政府民政主管部门、交通运输主管部门依法组织对全市农村公路进行命名和编号管理，农村公路的命名和编号", .record, .standard, "按照法律法规及相关标准", "确定"⟩
theorem rule_be816bd445be_11 (e : Evidence) :
    review check_be816bd445be_11 e = .matched ↔ confirmed check_be816bd445be_11 e :=
  matched_iff check_be816bd445be_11 e
example : tests check_be816bd445be_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

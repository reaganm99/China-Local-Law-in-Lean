import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第五条（节选）　根据渡口管理工作的需要，市、县、市辖区人民政府可设置渡口管理机构或指定有关部门，
实际情况和需要核对
-/
def check_d7b5c707d80f_5 : Rule :=
  ⟨"", .record, .need, "根据渡口管理工作的需要", "市、县、市辖区人民政府可设置渡口管理机构或指定有关部门"⟩
theorem rule_d7b5c707d80f_5 (e : Evidence) :
    review check_d7b5c707d80f_5 e = .matched ↔ confirmed check_d7b5c707d80f_5 e :=
  matched_iff check_d7b5c707d80f_5 e
example : tests check_d7b5c707d80f_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

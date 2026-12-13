import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第五条（节选）　各种收费项目及其标准，按照国家法律、法规和国务院授权的部门及省人民政府的规定执行；
明列依据与办理记录核对
-/
def check_bc76a49b776c_5 : Rule :=
  ⟨"各种收费项目及其标准，", .record, .rule, "按照国家法律、法规和国务院授权的部门及省人民政府的规定", "执行"⟩
theorem rule_bc76a49b776c_5 (e : Evidence) :
    review check_bc76a49b776c_5 e = .matched ↔ confirmed check_bc76a49b776c_5 e :=
  matched_iff check_bc76a49b776c_5 e
example : tests check_bc76a49b776c_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

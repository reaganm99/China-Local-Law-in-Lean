import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十八条（节选）　第一类赣南客家围屋的保护范围和建设控制地带依照文物保护有关法律、法规的规定进行管理。
明列依据与办理记录核对
-/
def check_c6344acd3aa4_18 : Rule :=
  ⟨"第一类赣南客家围屋的保护范围和建设控制地带", .record, .rule, "依照文物保护有关法律、法规的规定", "进行管理"⟩
theorem rule_c6344acd3aa4_18 (e : Evidence) :
    review check_c6344acd3aa4_18 e = .matched ↔ confirmed check_c6344acd3aa4_18 e :=
  matched_iff check_c6344acd3aa4_18 e
example : tests check_c6344acd3aa4_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第十九条（节选）　瓶装燃气经营者设立瓶装燃气服务点的，依照有关法律法规和省规定办理。
明列依据与办理记录核对
-/
def check_0193af348d4b_19 : Rule :=
  ⟨"瓶装燃气经营者设立瓶装燃气服务点的，", .record, .rule, "依照有关法律法规和省规定", "办理"⟩
theorem rule_0193af348d4b_19 (e : Evidence) :
    review check_0193af348d4b_19 e = .matched ↔ confirmed check_0193af348d4b_19 e :=
  matched_iff check_0193af348d4b_19 e
example : tests check_0193af348d4b_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

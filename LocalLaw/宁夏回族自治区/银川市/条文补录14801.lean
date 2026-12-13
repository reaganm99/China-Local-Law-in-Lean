import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《银川市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd02ec0212d36
原文节选
第四条（节选）　出租汽车的营运收费标准，依据国家、市政府的规定，做到合理、公平。
明列依据与办理记录核对
-/
def check_c8cff48f3701_4 : Rule :=
  ⟨"出租汽车的营运收费标准，", .record, .rule, "依据国家、市政府的规定", "做到合理、公平"⟩
theorem rule_c8cff48f3701_4 (e : Evidence) :
    review check_c8cff48f3701_4 e = .matched ↔ confirmed check_c8cff48f3701_4 e :=
  matched_iff check_c8cff48f3701_4 e
example : tests check_c8cff48f3701_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

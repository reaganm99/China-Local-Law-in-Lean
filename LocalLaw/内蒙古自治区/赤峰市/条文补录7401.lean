import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第五条（节选）　苏木乡镇人民政府和街道办事处按照职责权限，协助市、旗县区人民政府及其有关部门做好旅游市场管理相关工作。
明列依据与办理记录核对
-/
def check_d778c271d5ab_5 : Rule :=
  ⟨"苏木乡镇人民政府和街道办事处", .record, .division, "按照职责权限", "协助市、旗县区人民政府及其有关部门做好旅游市场管理相关工作"⟩
theorem rule_d778c271d5ab_5 (e : Evidence) :
    review check_d778c271d5ab_5 e = .matched ↔ confirmed check_d778c271d5ab_5 e :=
  matched_iff check_d778c271d5ab_5 e
example : tests check_d778c271d5ab_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement

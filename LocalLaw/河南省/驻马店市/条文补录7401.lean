import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第四十一条（节选）　二次供水设施更新改造需要使用住宅专项维修资金的，按照相关规定执行。
明列依据与办理记录核对
-/
def check_065526bfbc6a_41 : Rule :=
  ⟨"二次供水设施更新改造需要使用住宅专项维修资金的，", .record, .rule, "按照相关规定", "执行"⟩
theorem rule_065526bfbc6a_41 (e : Evidence) :
    review check_065526bfbc6a_41 e = .matched ↔ confirmed check_065526bfbc6a_41 e :=
  matched_iff check_065526bfbc6a_41 e
example : tests check_065526bfbc6a_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

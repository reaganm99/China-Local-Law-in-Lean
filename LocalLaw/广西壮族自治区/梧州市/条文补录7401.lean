import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第八条（节选）　市、县（市、区）人民政府按照有关规定对在六堡茶文化保护工作中做出突出贡献的组织或者个人给予表彰、奖励。
明列依据与办理记录核对
-/
def check_679791455ea8_8 : Rule :=
  ⟨"市、县（市、区）人民政府", .record, .rule, "按照有关规定", "对在六堡茶文化保护工作中做出突出贡献的组织或者个人给予表彰、奖励"⟩
theorem rule_679791455ea8_8 (e : Evidence) :
    review check_679791455ea8_8 e = .matched ↔ confirmed check_679791455ea8_8 e :=
  matched_iff check_679791455ea8_8 e
example : tests check_679791455ea8_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

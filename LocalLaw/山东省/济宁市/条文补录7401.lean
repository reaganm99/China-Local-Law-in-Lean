import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《济宁市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc8cdc17272c
原文节选
第三十七条（节选）　对古树名木的保护，依照国家、省和本市的有关规定执行。
明列依据与办理记录核对
-/
def check_ff61b9dc1ac9_37 : Rule :=
  ⟨"对古树名木的保护，", .record, .rule, "依照国家、省和本市的有关规定", "执行"⟩
theorem rule_ff61b9dc1ac9_37 (e : Evidence) :
    review check_ff61b9dc1ac9_37 e = .matched ↔ confirmed check_ff61b9dc1ac9_37 e :=
  matched_iff check_ff61b9dc1ac9_37 e
example : tests check_ff61b9dc1ac9_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第二十九条（节选）　市防汛抗旱指挥机构根据防汛抗旱需要，对泗河流域大中型水库、干流闸坝的开启、关闭下达调度指令，
实际情况和需要核对
-/
def check_e4bb4907277a_29 : Rule :=
  ⟨"市防汛抗旱指挥机构", .record, .need, "根据防汛抗旱需要", "对泗河流域大中型水库、干流闸坝的开启、关闭下达调度指令"⟩
theorem rule_e4bb4907277a_29 (e : Evidence) :
    review check_e4bb4907277a_29 e = .matched ↔ confirmed check_e4bb4907277a_29 e :=
  matched_iff check_e4bb4907277a_29 e
example : tests check_e4bb4907277a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

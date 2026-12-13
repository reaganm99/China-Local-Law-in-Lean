import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律、法规以及本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_eda75d09a9c1_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律、法规以及本条例的相关规定", "执行"⟩
theorem rule_eda75d09a9c1_2 (e : Evidence) :
    review check_eda75d09a9c1_2 e = .matched ↔ confirmed check_eda75d09a9c1_2 e :=
  matched_iff check_eda75d09a9c1_2 e
example : tests check_eda75d09a9c1_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第八条（节选）　在陕北民歌保护传承发展中做出突出贡献的单位和个人，市、县（市、区）人民政府按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_b33a8b7e0bf3_8 : Rule :=
  ⟨"在陕北民歌保护传承发展中做出突出贡献的单位和个人，市、县（市、区）人民政府", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_b33a8b7e0bf3_8 (e : Evidence) :
    review check_b33a8b7e0bf3_8 e = .matched ↔ confirmed check_b33a8b7e0bf3_8 e :=
  matched_iff check_b33a8b7e0bf3_8 e
example : tests check_b33a8b7e0bf3_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

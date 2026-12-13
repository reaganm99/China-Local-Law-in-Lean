import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第二十一条（节选）　经批准从细河流域取水的单位或者个人，应当按照要求安装取水计量设施，
明列依据与办理记录核对
-/
def check_99b2301e1739_21 : Rule :=
  ⟨"经批准从细河流域取水的单位或者个人，", .duty, .requirement, "按照要求", "安装取水计量设施"⟩
theorem rule_99b2301e1739_21 (e : Evidence) :
    review check_99b2301e1739_21 e = .matched ↔ confirmed check_99b2301e1739_21 e :=
  matched_iff check_99b2301e1739_21 e
example : tests check_99b2301e1739_21 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第四条（节选）　乡镇人民政府按照有关规定做好防沙治沙工作。
明列依据与办理记录核对
-/
def check_b8d03d69c54a_4 : Rule :=
  ⟨"乡镇人民政府", .record, .rule, "按照有关规定", "做好防沙治沙工作"⟩
theorem rule_b8d03d69c54a_4 (e : Evidence) :
    review check_b8d03d69c54a_4 e = .matched ↔ confirmed check_b8d03d69c54a_4 e :=
  matched_iff check_b8d03d69c54a_4 e
example : tests check_b8d03d69c54a_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

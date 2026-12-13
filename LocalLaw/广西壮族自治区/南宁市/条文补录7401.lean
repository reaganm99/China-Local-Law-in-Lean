import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《南宁市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bab4dc4563be1
原文节选
第十八条（节选）　城市轨道交通建设实行工程质量责任终身制，按照规定建立参建单位和相关人员质量责任终身制档案。
明列依据与办理记录核对
-/
def check_809b243de5be_18 : Rule :=
  ⟨"城市轨道交通建设实行工程质量责任终身制，", .record, .rule, "按照规定", "建立参建单位和相关人员质量责任终身制档案"⟩
theorem rule_809b243de5be_18 (e : Evidence) :
    review check_809b243de5be_18 e = .matched ↔ confirmed check_809b243de5be_18 e :=
  matched_iff check_809b243de5be_18 e
example : tests check_809b243de5be_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南宁市奖励和保护见义勇为人员规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019052a4294f0ca1
原文节选
第三条（节选）　见义勇为人员的申报、确认按照自治区见义勇为人员奖励和保护有关规定执行。
明列依据与办理记录核对
-/
def check_d3a0b07802f0_3 : Rule :=
  ⟨"见义勇为人员的申报、确认", .record, .rule, "按照自治区见义勇为人员奖励和保护有关规定", "执行"⟩
theorem rule_d3a0b07802f0_3 (e : Evidence) :
    review check_d3a0b07802f0_3 e = .matched ↔ confirmed check_d3a0b07802f0_3 e :=
  matched_iff check_d3a0b07802f0_3 e
example : tests check_d3a0b07802f0_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《南宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa01899a4aadbd15bf
原文节选
第十一条（节选）　特殊情况需要挖掘的，按规定办理审批手续，
明列依据与办理记录核对
-/
def check_8307063fe04e_11 : Rule :=
  ⟨"特殊情况需要挖掘的，", .record, .rule, "按规定", "办理审批手续"⟩
theorem rule_8307063fe04e_11 (e : Evidence) :
    review check_8307063fe04e_11 e = .matched ↔ confirmed check_8307063fe04e_11 e :=
  matched_iff check_8307063fe04e_11 e
example : tests check_8307063fe04e_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

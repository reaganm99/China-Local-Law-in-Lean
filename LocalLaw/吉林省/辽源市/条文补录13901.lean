import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第十二条（节选）　支持保险机构开展梅花鹿养殖保险业务，鼓励养殖单位和个人参加梅花鹿养殖保险，提高梅花鹿产业风险防控能力。
指定主体实际经办的核对
-/
def check_4376fc22870e_12 : Rule :=
  ⟨"支持保险机构", "支持保险机构", "开展梅花鹿养殖保险业务，鼓励养殖单位和个人参加梅花鹿养殖保险，提高梅花鹿产业风险防控能力", .routine⟩
theorem rule_4376fc22870e_12 (e : Evidence) :
    completed check_4376fc22870e_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_4376fc22870e_12.scope = .yes ∧
    e.identity check_4376fc22870e_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4376fc22870e_12.office check_4376fc22870e_12.task = .yes ∧
    e.recorded check_4376fc22870e_12.office check_4376fc22870e_12.task = .yes ∧ routeCheck check_4376fc22870e_12.route e = .yes :=
  completed_iff check_4376fc22870e_12 e
example : tests check_4376fc22870e_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

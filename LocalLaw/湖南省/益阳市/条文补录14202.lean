import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《益阳市城市规划区山体水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181867dc1c90186810030e9551f
原文节选
第二十八条（节选）　本条例经省人民代表大会常务委员会批准，由市人民代表大会常务委员会公布，自2017年7月1日起施行。
指定主体实际经办的核对
-/
def check_0aa0c0866e5c_28 : Rule :=
  ⟨"本条例经省人民代表大会常务委员会批准，由", "市人民代表大会常务委员会", "公布，自2017年7月1日起施行", .routine⟩
theorem rule_0aa0c0866e5c_28 (e : Evidence) :
    completed check_0aa0c0866e5c_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_0aa0c0866e5c_28.scope = .yes ∧
    e.identity check_0aa0c0866e5c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0aa0c0866e5c_28.office check_0aa0c0866e5c_28.task = .yes ∧
    e.recorded check_0aa0c0866e5c_28.office check_0aa0c0866e5c_28.task = .yes ∧ routeCheck check_0aa0c0866e5c_28.route e = .yes :=
  completed_iff check_0aa0c0866e5c_28 e
example : tests check_0aa0c0866e5c_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

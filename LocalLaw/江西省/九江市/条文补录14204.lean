import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二条（节选）　九江市城市市容管理适用本条例，市辖区内具体适用范围和县（市）实行城市化管理的区域由市、县（市）人民政府确定并公布。
指定主体实际经办的核对
-/
def check_61f000019b6e_2 : Rule :=
  ⟨"九江市城市市容管理适用本条例，市辖区内具体适用范围和县（市）实行城市化管理的区域由", "市、县（市）人民政府", "确定并公布", .routine⟩
theorem rule_61f000019b6e_2 (e : Evidence) :
    completed check_61f000019b6e_2 e = true ↔ e.sameMatter = true ∧ e.conditions check_61f000019b6e_2.scope = .yes ∧
    e.identity check_61f000019b6e_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_61f000019b6e_2.office check_61f000019b6e_2.task = .yes ∧
    e.recorded check_61f000019b6e_2.office check_61f000019b6e_2.task = .yes ∧ routeCheck check_61f000019b6e_2.route e = .yes :=
  completed_iff check_61f000019b6e_2 e
example : tests check_61f000019b6e_2 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

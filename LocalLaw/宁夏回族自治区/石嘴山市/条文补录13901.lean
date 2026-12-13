import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《石嘴山市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d47cc763fd
原文节选
第六条（节选）　城市管理主管部门负责统筹、协调、监督、指导停车管理与服务，做好停车设施与市政基础设施的衔接、道路范围以外的停车行为管理。
指定主体实际经办的核对
-/
def check_7678dc79ca7b_6 : Rule :=
  ⟨"城市管理主管部门", "城市管理主管部门", "负责统筹、协调、监督、指导停车管理与服务，做好停车设施与市政基础设施的衔接、道路范围以外的停车行为管理", .routine⟩
theorem rule_7678dc79ca7b_6 (e : Evidence) :
    completed check_7678dc79ca7b_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_7678dc79ca7b_6.scope = .yes ∧
    e.identity check_7678dc79ca7b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7678dc79ca7b_6.office check_7678dc79ca7b_6.task = .yes ∧
    e.recorded check_7678dc79ca7b_6.office check_7678dc79ca7b_6.task = .yes ∧ routeCheck check_7678dc79ca7b_6.route e = .yes :=
  completed_iff check_7678dc79ca7b_6 e
example : tests check_7678dc79ca7b_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第四条（节选）　市人民政府市容和环境卫生管理部门主管本市市容和环境卫生工作。
指定主体实际经办的核对
-/
def check_049b5ff1637b_4 : Rule :=
  ⟨"市人民政府市容和环境卫生管理部门", "市人民政府市容和环境卫生管理部门", "主管本市市容和环境卫生工作", .routine⟩
theorem rule_049b5ff1637b_4 (e : Evidence) :
    completed check_049b5ff1637b_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_049b5ff1637b_4.scope = .yes ∧
    e.identity check_049b5ff1637b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_049b5ff1637b_4.office check_049b5ff1637b_4.task = .yes ∧
    e.recorded check_049b5ff1637b_4.office check_049b5ff1637b_4.task = .yes ∧ routeCheck check_049b5ff1637b_4.route e = .yes :=
  completed_iff check_049b5ff1637b_4 e
example : tests check_049b5ff1637b_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

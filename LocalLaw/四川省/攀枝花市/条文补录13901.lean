import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第五条（节选）　市人民政府生态环境主管部门对本行政区域内噪声污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_c131f019448e_5 : Rule :=
  ⟨"市人民政府生态环境主管部门", "市人民政府生态环境主管部门", "对本行政区域内噪声污染防治实施统一监督管理", .routine⟩
theorem rule_c131f019448e_5 (e : Evidence) :
    completed check_c131f019448e_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c131f019448e_5.scope = .yes ∧
    e.identity check_c131f019448e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c131f019448e_5.office check_c131f019448e_5.task = .yes ∧
    e.recorded check_c131f019448e_5.office check_c131f019448e_5.task = .yes ∧ routeCheck check_c131f019448e_5.route e = .yes :=
  completed_iff check_c131f019448e_5 e
example : tests check_c131f019448e_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处负责本辖区内城市市容和环境卫生的相关管理工作。
指定主体实际经办的核对
-/
def check_f6dbdcda5567_6 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "乡（镇）人民政府、街道办事处", "负责本辖区内城市市容和环境卫生的相关管理工作", .routine⟩
theorem rule_f6dbdcda5567_6 (e : Evidence) :
    completed check_f6dbdcda5567_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_f6dbdcda5567_6.scope = .yes ∧
    e.identity check_f6dbdcda5567_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f6dbdcda5567_6.office check_f6dbdcda5567_6.task = .yes ∧
    e.recorded check_f6dbdcda5567_6.office check_f6dbdcda5567_6.task = .yes ∧ routeCheck check_f6dbdcda5567_6.route e = .yes :=
  completed_iff check_f6dbdcda5567_6 e
example : tests check_f6dbdcda5567_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

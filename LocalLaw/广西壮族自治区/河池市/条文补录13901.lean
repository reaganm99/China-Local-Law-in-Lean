import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第五条（节选）　市、县（区）城市市容和环境卫生行政主管部门按照国家、自治区关于城市容貌和环境卫生的标准及要求负责本行政区域内城市市容和环境卫生管理工作。
指定主体实际经办的核对
-/
def check_95c5dd905a4d_5 : Rule :=
  ⟨"市、县（区）城市市容和环境卫生行政主管部门", "市、县（区）城市市容和环境卫生行政主管部门", "按照国家、自治区关于城市容貌和环境卫生的标准及要求负责本行政区域内城市市容和环境卫生管理工作", .routine⟩
theorem rule_95c5dd905a4d_5 (e : Evidence) :
    completed check_95c5dd905a4d_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_95c5dd905a4d_5.scope = .yes ∧
    e.identity check_95c5dd905a4d_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_95c5dd905a4d_5.office check_95c5dd905a4d_5.task = .yes ∧
    e.recorded check_95c5dd905a4d_5.office check_95c5dd905a4d_5.task = .yes ∧ routeCheck check_95c5dd905a4d_5.route e = .yes :=
  completed_iff check_95c5dd905a4d_5 e
example : tests check_95c5dd905a4d_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第九条（节选）　利用政府储备土地、边角空地等地块建设临时公共停车场的，由住房城乡建设、城市管理等主管部门按照管理权限牵头征求有关部门意见后报同级人民政府决定。
指定主体实际经办的核对
-/
def check_73ed7a73f7ae_9 : Rule :=
  ⟨"利用政府储备土地、边角空地等地块建设临时公共停车场的，由", "住房城乡建设、城市管理等主管部门", "按照管理权限牵头征求有关部门意见后报同级人民政府决定", .routine⟩
theorem rule_73ed7a73f7ae_9 (e : Evidence) :
    completed check_73ed7a73f7ae_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_73ed7a73f7ae_9.scope = .yes ∧
    e.identity check_73ed7a73f7ae_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_73ed7a73f7ae_9.office check_73ed7a73f7ae_9.task = .yes ∧
    e.recorded check_73ed7a73f7ae_9.office check_73ed7a73f7ae_9.task = .yes ∧ routeCheck check_73ed7a73f7ae_9.route e = .yes :=
  completed_iff check_73ed7a73f7ae_9 e
example : tests check_73ed7a73f7ae_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

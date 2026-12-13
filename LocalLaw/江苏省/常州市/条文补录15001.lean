import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三条（节选）　市城市管理主管部门根据经济社会发展水平、生活垃圾特性以及处理利用方式等，制定本市生活垃圾分类指导目录并及时向社会公布。
指定主体实际经办的核对
-/
def check_677d81819e91_3 : Rule :=
  ⟨"市城市管理主管部门", "市城市管理主管部门", "根据经济社会发展水平、生活垃圾特性以及处理利用方式等，制定本市生活垃圾分类指导目录并及时向社会公布", .routine⟩
theorem rule_677d81819e91_3 (e : Evidence) :
    completed check_677d81819e91_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_677d81819e91_3.scope = .yes ∧
    e.identity check_677d81819e91_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_677d81819e91_3.office check_677d81819e91_3.task = .yes ∧
    e.recorded check_677d81819e91_3.office check_677d81819e91_3.task = .yes ∧ routeCheck check_677d81819e91_3.route e = .yes :=
  completed_iff check_677d81819e91_3 e
example : tests check_677d81819e91_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

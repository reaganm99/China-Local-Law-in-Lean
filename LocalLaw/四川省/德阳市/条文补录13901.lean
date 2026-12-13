import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文节选
第五条（节选）　德阳市生态环境主管部门负责对华强沟水库饮用水水源污染防治实施统一监督管理，加强水源环境保护工作。
指定主体实际经办的核对
-/
def check_423f8109b586_5 : Rule :=
  ⟨"德阳市生态环境主管部门", "德阳市生态环境主管部门", "负责对华强沟水库饮用水水源污染防治实施统一监督管理，加强水源环境保护工作", .routine⟩
theorem rule_423f8109b586_5 (e : Evidence) :
    completed check_423f8109b586_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_423f8109b586_5.scope = .yes ∧
    e.identity check_423f8109b586_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_423f8109b586_5.office check_423f8109b586_5.task = .yes ∧
    e.recorded check_423f8109b586_5.office check_423f8109b586_5.task = .yes ∧ routeCheck check_423f8109b586_5.route e = .yes :=
  completed_iff check_423f8109b586_5 e
example : tests check_423f8109b586_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文节选
第十二条（节选）　业主在物业管理活动中根据法律法规规定、管理规约和物业服务合同约定，享有业主权利，承担业主义务，按照约定支付物业费。
指定主体实际经办的核对
-/
def check_aaa98b92eee5_12 : Rule :=
  ⟨"业主", "业主", "在物业管理活动中根据法律法规规定、管理规约和物业服务合同约定，享有业主权利，承担业主义务，按照约定支付物业费", .routine⟩
theorem rule_aaa98b92eee5_12 (e : Evidence) :
    completed check_aaa98b92eee5_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_aaa98b92eee5_12.scope = .yes ∧
    e.identity check_aaa98b92eee5_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aaa98b92eee5_12.office check_aaa98b92eee5_12.task = .yes ∧
    e.recorded check_aaa98b92eee5_12.office check_aaa98b92eee5_12.task = .yes ∧ routeCheck check_aaa98b92eee5_12.route e = .yes :=
  completed_iff check_aaa98b92eee5_12 e
example : tests check_aaa98b92eee5_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

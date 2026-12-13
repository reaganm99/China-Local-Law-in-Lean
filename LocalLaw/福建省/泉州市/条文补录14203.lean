import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《泉州市孤独症儿童关爱服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbd71416f0b69
原文节选
第十一条（节选）　0—6岁儿童孤独症筛查诊断费用由市、县（市、区）财政部门安排专项资金保障。
指定主体实际经办的核对
-/
def check_1cb202aeb7f6_11 : Rule :=
  ⟨"0—6岁儿童孤独症筛查诊断费用由", "市、县（市、区）财政部门", "安排专项资金保障", .routine⟩
theorem rule_1cb202aeb7f6_11 (e : Evidence) :
    completed check_1cb202aeb7f6_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_1cb202aeb7f6_11.scope = .yes ∧
    e.identity check_1cb202aeb7f6_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1cb202aeb7f6_11.office check_1cb202aeb7f6_11.task = .yes ∧
    e.recorded check_1cb202aeb7f6_11.office check_1cb202aeb7f6_11.task = .yes ∧ routeCheck check_1cb202aeb7f6_11.route e = .yes :=
  completed_iff check_1cb202aeb7f6_11 e
example : tests check_1cb202aeb7f6_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

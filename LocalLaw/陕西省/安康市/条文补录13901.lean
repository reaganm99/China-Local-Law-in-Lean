import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第六十条（节选）　业主因自身原因逾期不办理物业交付手续的，其物业服务费、停车服务费从建设单位书面通知业主办理交付手续截止日期的次日起由业主按月交纳。
指定主体实际经办的核对
-/
def check_653562bb8a03_60 : Rule :=
  ⟨"业主因自身原因逾期不办理物业交付手续的，其物业服务费、停车服务费从建设单位书面通知业主办理交付手续截止日期的次日起由", "业主", "按月交纳", .routine⟩
theorem rule_653562bb8a03_60 (e : Evidence) :
    completed check_653562bb8a03_60 e = true ↔ e.sameMatter = true ∧ e.conditions check_653562bb8a03_60.scope = .yes ∧
    e.identity check_653562bb8a03_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_653562bb8a03_60.office check_653562bb8a03_60.task = .yes ∧
    e.recorded check_653562bb8a03_60.office check_653562bb8a03_60.task = .yes ∧ routeCheck check_653562bb8a03_60.route e = .yes :=
  completed_iff check_653562bb8a03_60 e
example : tests check_653562bb8a03_60 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第二十二条（节选）　无固定工资收入的成员参加议事活动，根据实际情况由县（市、区）财政给予适当补贴。
指定主体实际经办的核对
-/
def check_f027bfb22b4c_22 : Rule :=
  ⟨"无固定工资收入的成员参加议事活动，根据实际情况由", "县（市、区）财政", "给予适当补贴", .routine⟩
theorem rule_f027bfb22b4c_22 (e : Evidence) :
    completed check_f027bfb22b4c_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_f027bfb22b4c_22.scope = .yes ∧
    e.identity check_f027bfb22b4c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f027bfb22b4c_22.office check_f027bfb22b4c_22.task = .yes ∧
    e.recorded check_f027bfb22b4c_22.office check_f027bfb22b4c_22.task = .yes ∧ routeCheck check_f027bfb22b4c_22.route e = .yes :=
  completed_iff check_f027bfb22b4c_22 e
example : tests check_f027bfb22b4c_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

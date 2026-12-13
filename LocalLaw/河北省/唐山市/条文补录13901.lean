import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第二十六条（节选）　市、县（市）区人民政府投资或者接收的公共健身设施的更新、维修费用由同级人民政府财政负担。
指定主体实际经办的核对
-/
def check_3a09da08384f_26 : Rule :=
  ⟨"市、县（市）区人民政府投资或者接收的公共健身设施的更新、维修费用由", "同级人民政府财政", "负担", .routine⟩
theorem rule_3a09da08384f_26 (e : Evidence) :
    completed check_3a09da08384f_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_3a09da08384f_26.scope = .yes ∧
    e.identity check_3a09da08384f_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3a09da08384f_26.office check_3a09da08384f_26.task = .yes ∧
    e.recorded check_3a09da08384f_26.office check_3a09da08384f_26.task = .yes ∧ routeCheck check_3a09da08384f_26.route e = .yes :=
  completed_iff check_3a09da08384f_26 e
example : tests check_3a09da08384f_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四十九条（节选）　鼓励有条件的物业服务人与养老、托育、餐饮、家政、装饰装修等企业开展合作，发展“物业服务+生活服务”模式。
指定主体实际经办的核对
-/
def check_25c00395baee_49 : Rule :=
  ⟨"鼓励有条件的物业服务人与养老、托育、餐饮、家政、装饰装修等企业", "鼓励有条件的物业服务人与养老、托育、餐饮、家政、装饰装修等企业", "开展合作，发展“物业服务+生活服务”模式", .routine⟩
theorem rule_25c00395baee_49 (e : Evidence) :
    completed check_25c00395baee_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_25c00395baee_49.scope = .yes ∧
    e.identity check_25c00395baee_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_25c00395baee_49.office check_25c00395baee_49.task = .yes ∧
    e.recorded check_25c00395baee_49.office check_25c00395baee_49.task = .yes ∧ routeCheck check_25c00395baee_49.route e = .yes :=
  completed_iff check_25c00395baee_49 e
example : tests check_25c00395baee_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

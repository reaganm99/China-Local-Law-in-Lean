import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第四条（节选）　公民、法人和其他组织依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治的权利。
指定主体实际经办的核对
-/
def check_c3575f281dbf_4 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治的权利", .routine⟩
theorem rule_c3575f281dbf_4 (e : Evidence) :
    completed check_c3575f281dbf_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3575f281dbf_4.scope = .yes ∧
    e.identity check_c3575f281dbf_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3575f281dbf_4.office check_c3575f281dbf_4.task = .yes ∧
    e.recorded check_c3575f281dbf_4.office check_c3575f281dbf_4.task = .yes ∧ routeCheck check_c3575f281dbf_4.route e = .yes :=
  completed_iff check_c3575f281dbf_4 e
example : tests check_c3575f281dbf_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第十二条（节选）　市、县（市、区）交通运输主管部门监督管理道路、公路等交通建设工程及道路管养施工、物料运输等扬尘污染防治工作。
指定主体实际经办的核对
-/
def check_c3575f281dbf_12 : Rule :=
  ⟨"市、县（市、区）交通运输主管部门", "市、县（市、区）交通运输主管部门", "监督管理道路、公路等交通建设工程及道路管养施工、物料运输等扬尘污染防治工作", .routine⟩
theorem rule_c3575f281dbf_12 (e : Evidence) :
    completed check_c3575f281dbf_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3575f281dbf_12.scope = .yes ∧
    e.identity check_c3575f281dbf_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3575f281dbf_12.office check_c3575f281dbf_12.task = .yes ∧
    e.recorded check_c3575f281dbf_12.office check_c3575f281dbf_12.task = .yes ∧ routeCheck check_c3575f281dbf_12.route e = .yes :=
  completed_iff check_c3575f281dbf_12 e
example : tests check_c3575f281dbf_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《吕梁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830349e73bc
原文节选
第十三条（节选）　市、县（市、区）水务主管部门监督管理水利工程施工及河道采砂扬尘污染防治工作。
指定主体实际经办的核对
-/
def check_c3575f281dbf_13 : Rule :=
  ⟨"市、县（市、区）水务主管部门", "市、县（市、区）水务主管部门", "监督管理水利工程施工及河道采砂扬尘污染防治工作", .routine⟩
theorem rule_c3575f281dbf_13 (e : Evidence) :
    completed check_c3575f281dbf_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_c3575f281dbf_13.scope = .yes ∧
    e.identity check_c3575f281dbf_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c3575f281dbf_13.office check_c3575f281dbf_13.task = .yes ∧
    e.recorded check_c3575f281dbf_13.office check_c3575f281dbf_13.task = .yes ∧ routeCheck check_c3575f281dbf_13.route e = .yes :=
  completed_iff check_c3575f281dbf_13 e
example : tests check_c3575f281dbf_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

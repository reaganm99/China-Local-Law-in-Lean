import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十二条（节选）　停车行业协会牵头制定停车场经营服务地方标准和行业自律规范，开展行业服务质量评价和培训工作，受理投诉，调解停车服务纠纷。
指定主体实际经办的核对
-/
def check_03b784ddc9c4_22 : Rule :=
  ⟨"停车行业协会", "停车行业协会", "牵头制定停车场经营服务地方标准和行业自律规范，开展行业服务质量评价和培训工作，受理投诉，调解停车服务纠纷", .routine⟩
theorem rule_03b784ddc9c4_22 (e : Evidence) :
    completed check_03b784ddc9c4_22 e = true ↔ e.sameMatter = true ∧ e.conditions check_03b784ddc9c4_22.scope = .yes ∧
    e.identity check_03b784ddc9c4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03b784ddc9c4_22.office check_03b784ddc9c4_22.task = .yes ∧
    e.recorded check_03b784ddc9c4_22.office check_03b784ddc9c4_22.task = .yes ∧ routeCheck check_03b784ddc9c4_22.route e = .yes :=
  completed_iff check_03b784ddc9c4_22 e
example : tests check_03b784ddc9c4_22 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第二十五条（节选）　免费停放的具体规定由市人民政府制定。
指定主体实际经办的核对
-/
def check_03b784ddc9c4_25 : Rule :=
  ⟨"免费停放的具体规定由", "市人民政府", "制定", .routine⟩
theorem rule_03b784ddc9c4_25 (e : Evidence) :
    completed check_03b784ddc9c4_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_03b784ddc9c4_25.scope = .yes ∧
    e.identity check_03b784ddc9c4_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_03b784ddc9c4_25.office check_03b784ddc9c4_25.task = .yes ∧
    e.recorded check_03b784ddc9c4_25.office check_03b784ddc9c4_25.task = .yes ∧ routeCheck check_03b784ddc9c4_25.route e = .yes :=
  completed_iff check_03b784ddc9c4_25 e
example : tests check_03b784ddc9c4_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十七条（节选）　公民、法人和其他组织依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治的权利。
指定主体实际经办的核对
-/
def check_7cea6337b33b_27 : Rule :=
  ⟨"公民、法人和其他组织", "公民、法人和其他组织", "依法享有获取扬尘污染防治信息、参与和监督扬尘污染防治的权利", .routine⟩
theorem rule_7cea6337b33b_27 (e : Evidence) :
    completed check_7cea6337b33b_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_7cea6337b33b_27.scope = .yes ∧
    e.identity check_7cea6337b33b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7cea6337b33b_27.office check_7cea6337b33b_27.task = .yes ∧
    e.recorded check_7cea6337b33b_27.office check_7cea6337b33b_27.task = .yes ∧ routeCheck check_7cea6337b33b_27.route e = .yes :=
  completed_iff check_7cea6337b33b_27 e
example : tests check_7cea6337b33b_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

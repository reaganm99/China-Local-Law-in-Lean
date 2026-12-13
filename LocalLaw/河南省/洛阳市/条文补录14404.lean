import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第五条（节选）　市文物保护管理委员会设立以专家为主组成的学术委员会，负责学术研究的指导咨询工作。
指定主体实际经办的核对
-/
def check_12c9344db151_5 : Rule :=
  ⟨"市文物保护管理委员会", "市文物保护管理委员会", "设立以专家为主组成的学术委员会，负责学术研究的指导咨询工作", .routine⟩
theorem rule_12c9344db151_5 (e : Evidence) :
    completed check_12c9344db151_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_12c9344db151_5.scope = .yes ∧
    e.identity check_12c9344db151_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_12c9344db151_5.office check_12c9344db151_5.task = .yes ∧
    e.recorded check_12c9344db151_5.office check_12c9344db151_5.task = .yes ∧ routeCheck check_12c9344db151_5.route e = .yes :=
  completed_iff check_12c9344db151_5 e
example : tests check_12c9344db151_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第二十七条（节选）　各级人民政府负责全民所有制文物收藏单位的文物库房建设，配置安全保护设施。
指定主体实际经办的核对
-/
def check_12c9344db151_27 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "负责全民所有制文物收藏单位的文物库房建设，配置安全保护设施", .routine⟩
theorem rule_12c9344db151_27 (e : Evidence) :
    completed check_12c9344db151_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_12c9344db151_27.scope = .yes ∧
    e.identity check_12c9344db151_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_12c9344db151_27.office check_12c9344db151_27.task = .yes ∧
    e.recorded check_12c9344db151_27.office check_12c9344db151_27.task = .yes ∧ routeCheck check_12c9344db151_27.route e = .yes :=
  completed_iff check_12c9344db151_27 e
example : tests check_12c9344db151_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《洛阳市《文物保护法》实施细则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f623a49e22e59
原文节选
第三十一条（节选）　文物的收购、拣选或接收，由文物行政管理部门统一管理，非文物单位和个人不准征集收购。
指定主体实际经办的核对
-/
def check_12c9344db151_31 : Rule :=
  ⟨"文物的收购、拣选或接收，由", "文物行政管理部门", "统一管理，非文物单位和个人不准征集收购", .routine⟩
theorem rule_12c9344db151_31 (e : Evidence) :
    completed check_12c9344db151_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_12c9344db151_31.scope = .yes ∧
    e.identity check_12c9344db151_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_12c9344db151_31.office check_12c9344db151_31.task = .yes ∧
    e.recorded check_12c9344db151_31.office check_12c9344db151_31.task = .yes ∧ routeCheck check_12c9344db151_31.route e = .yes :=
  completed_iff check_12c9344db151_31 e
example : tests check_12c9344db151_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

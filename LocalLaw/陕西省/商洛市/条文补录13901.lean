import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第三条（节选）　养犬管理实行养犬人自律、政府依法监管、基层组织参与、社会公众监督相结合的原则。
指定主体实际经办的核对
-/
def check_2c9f7054c36e_3 : Rule :=
  ⟨"养犬管理实行养犬人自律、政府", "养犬管理实行养犬人自律、政府", "依法监管、基层组织参与、社会公众监督相结合的原则", .routine⟩
theorem rule_2c9f7054c36e_3 (e : Evidence) :
    completed check_2c9f7054c36e_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2c9f7054c36e_3.scope = .yes ∧
    e.identity check_2c9f7054c36e_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2c9f7054c36e_3.office check_2c9f7054c36e_3.task = .yes ∧
    e.recorded check_2c9f7054c36e_3.office check_2c9f7054c36e_3.task = .yes ∧ routeCheck check_2c9f7054c36e_3.route e = .yes :=
  completed_iff check_2c9f7054c36e_3 e
example : tests check_2c9f7054c36e_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第六条（节选）　市、县（区）生态环境主管部门对本行政区域内的大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_b5e6b62656eb_6 : Rule :=
  ⟨"市、县（区）生态环境主管部门", "市、县（区）生态环境主管部门", "对本行政区域内的大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_b5e6b62656eb_6 (e : Evidence) :
    completed check_b5e6b62656eb_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_b5e6b62656eb_6.scope = .yes ∧
    e.identity check_b5e6b62656eb_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b5e6b62656eb_6.office check_b5e6b62656eb_6.task = .yes ∧
    e.recorded check_b5e6b62656eb_6.office check_b5e6b62656eb_6.task = .yes ∧ routeCheck check_b5e6b62656eb_6.route e = .yes :=
  completed_iff check_b5e6b62656eb_6 e
example : tests check_b5e6b62656eb_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

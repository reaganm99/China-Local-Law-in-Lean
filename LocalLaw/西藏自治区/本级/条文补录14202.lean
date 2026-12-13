import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西藏自治区学习、使用和发展藏语文的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab83d005192d
原文节选
第十九条（节选）　自治区人民政府根据本规定制定实施细则。
指定主体实际经办的核对
-/
def check_530fdc978db8_19 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "根据本规定制定实施细则", .routine⟩
theorem rule_530fdc978db8_19 (e : Evidence) :
    completed check_530fdc978db8_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_530fdc978db8_19.scope = .yes ∧
    e.identity check_530fdc978db8_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_530fdc978db8_19.office check_530fdc978db8_19.task = .yes ∧
    e.recorded check_530fdc978db8_19.office check_530fdc978db8_19.task = .yes ∧ routeCheck check_530fdc978db8_19.route e = .yes :=
  completed_iff check_530fdc978db8_19 e
example : tests check_530fdc978db8_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第五十九条（节选）　本办法自2007年3月1日起施行，1994年10月27日由自治区第六届人大常委会公布的《西藏自治区实施〈中华人民共和国草原法〉细则》同时废止。
指定主体实际经办的核对
-/
def check_8d22e6f31869_59 : Rule :=
  ⟨"本办法自2007年3月1日起施行，1994年10月27日由", "自治区第六届人大常委会", "公布的《西藏自治区实施〈中华人民共和国草原法〉细则》同时废止", .routine⟩
theorem rule_8d22e6f31869_59 (e : Evidence) :
    completed check_8d22e6f31869_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_8d22e6f31869_59.scope = .yes ∧
    e.identity check_8d22e6f31869_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8d22e6f31869_59.office check_8d22e6f31869_59.task = .yes ∧
    e.recorded check_8d22e6f31869_59.office check_8d22e6f31869_59.task = .yes ∧ routeCheck check_8d22e6f31869_59.route e = .yes :=
  completed_iff check_8d22e6f31869_59 e
example : tests check_8d22e6f31869_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第三十五条（节选）　职工董事、职工监事、职工协商代表、职工代表大会代表违背职工（代表）大会决议，失职渎职，损害职工权益的，由其选举单位依法罢免。
指定主体实际经办的核对
-/
def check_4217b32fbe9f_35 : Rule :=
  ⟨"职工董事、职工监事、职工协商代表、职工代表大会代表违背职工（代表）大会决议，失职渎职，损害职工权益的，由", "其选举单位", "依法罢免", .routine⟩
theorem rule_4217b32fbe9f_35 (e : Evidence) :
    completed check_4217b32fbe9f_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_4217b32fbe9f_35.scope = .yes ∧
    e.identity check_4217b32fbe9f_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4217b32fbe9f_35.office check_4217b32fbe9f_35.task = .yes ∧
    e.recorded check_4217b32fbe9f_35.office check_4217b32fbe9f_35.task = .yes ∧ routeCheck check_4217b32fbe9f_35.route e = .yes :=
  completed_iff check_4217b32fbe9f_35 e
example : tests check_4217b32fbe9f_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

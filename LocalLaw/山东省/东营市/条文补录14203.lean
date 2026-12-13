import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《东营市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df95fa7ad4efe
原文节选
第三条（节选）　市、县（区）宣传部门统一领导本区域内的文明行为促进工作。
指定主体实际经办的核对
-/
def check_e77ecc27275b_3 : Rule :=
  ⟨"市、县（区）宣传部门", "市、县（区）宣传部门", "统一领导本区域内的文明行为促进工作", .routine⟩
theorem rule_e77ecc27275b_3 (e : Evidence) :
    completed check_e77ecc27275b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_e77ecc27275b_3.scope = .yes ∧
    e.identity check_e77ecc27275b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e77ecc27275b_3.office check_e77ecc27275b_3.task = .yes ∧
    e.recorded check_e77ecc27275b_3.office check_e77ecc27275b_3.task = .yes ∧ routeCheck check_e77ecc27275b_3.route e = .yes :=
  completed_iff check_e77ecc27275b_3 e
example : tests check_e77ecc27275b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第三十二条（节选）　爱卫会成员单位对本行业爱国卫生工作开展监督考核。
指定主体实际经办的核对
-/
def check_43baf589ed49_32 : Rule :=
  ⟨"爱卫会成员单位", "爱卫会成员单位", "对本行业爱国卫生工作开展监督考核", .routine⟩
theorem rule_43baf589ed49_32 (e : Evidence) :
    completed check_43baf589ed49_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_43baf589ed49_32.scope = .yes ∧
    e.identity check_43baf589ed49_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_43baf589ed49_32.office check_43baf589ed49_32.task = .yes ∧
    e.recorded check_43baf589ed49_32.office check_43baf589ed49_32.task = .yes ∧ routeCheck check_43baf589ed49_32.route e = .yes :=
  completed_iff check_43baf589ed49_32 e
example : tests check_43baf589ed49_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

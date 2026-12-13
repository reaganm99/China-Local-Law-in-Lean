import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第三十四条（节选）　2005年6月8日苏州市人民政府制定的《苏州市古村落保护办法》同时废止。
指定主体实际经办的核对
-/
def check_4b4dd3722bfd_34 : Rule :=
  ⟨"2005年6月8日苏州市人民政府", "2005年6月8日苏州市人民政府", "制定的《苏州市古村落保护办法》同时废止", .routine⟩
theorem rule_4b4dd3722bfd_34 (e : Evidence) :
    completed check_4b4dd3722bfd_34 e = true ↔ e.sameMatter = true ∧ e.conditions check_4b4dd3722bfd_34.scope = .yes ∧
    e.identity check_4b4dd3722bfd_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4b4dd3722bfd_34.office check_4b4dd3722bfd_34.task = .yes ∧
    e.recorded check_4b4dd3722bfd_34.office check_4b4dd3722bfd_34.task = .yes ∧ routeCheck check_4b4dd3722bfd_34.route e = .yes :=
  completed_iff check_4b4dd3722bfd_34 e
example : tests check_4b4dd3722bfd_34 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《苏州市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283de2a97d60
原文节选
第二十八条（节选）　1997年12月31日苏州市人民政府制定的《苏州市文物保护管理办法》同时废止。
指定主体实际经办的核对
-/
def check_2e2051e25932_28 : Rule :=
  ⟨"1997年12月31日苏州市人民政府", "1997年12月31日苏州市人民政府", "制定的《苏州市文物保护管理办法》同时废止", .routine⟩
theorem rule_2e2051e25932_28 (e : Evidence) :
    completed check_2e2051e25932_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_2e2051e25932_28.scope = .yes ∧
    e.identity check_2e2051e25932_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2e2051e25932_28.office check_2e2051e25932_28.task = .yes ∧
    e.recorded check_2e2051e25932_28.office check_2e2051e25932_28.task = .yes ∧ routeCheck check_2e2051e25932_28.route e = .yes :=
  completed_iff check_2e2051e25932_28 e
example : tests check_2e2051e25932_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

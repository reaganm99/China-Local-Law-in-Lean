import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第三十六条（节选）　考核评价办法由市、县（市、区）人民政府制定后公布实施。
指定主体实际经办的核对
-/
def check_331d1c6e4aec_36 : Rule :=
  ⟨"考核评价办法由", "市、县（市、区）人民政府", "制定后公布实施", .routine⟩
theorem rule_331d1c6e4aec_36 (e : Evidence) :
    completed check_331d1c6e4aec_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_331d1c6e4aec_36.scope = .yes ∧
    e.identity check_331d1c6e4aec_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_331d1c6e4aec_36.office check_331d1c6e4aec_36.task = .yes ∧
    e.recorded check_331d1c6e4aec_36.office check_331d1c6e4aec_36.task = .yes ∧ routeCheck check_331d1c6e4aec_36.route e = .yes :=
  completed_iff check_331d1c6e4aec_36 e
example : tests check_331d1c6e4aec_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《酒泉市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3e8bb741a
原文节选
第三条（节选）　扬尘污染防治遵循政府主导、部门监管、企业负责、公众参与、防治结合、综合治理的原则。
指定主体实际经办的核对
-/
def check_7b82deb6ddfb_3 : Rule :=
  ⟨"扬尘污染防治遵循政府主导、部门监管、企业", "扬尘污染防治遵循政府主导、部门监管、企业", "负责、公众参与、防治结合、综合治理的原则", .routine⟩
theorem rule_7b82deb6ddfb_3 (e : Evidence) :
    completed check_7b82deb6ddfb_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_7b82deb6ddfb_3.scope = .yes ∧
    e.identity check_7b82deb6ddfb_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7b82deb6ddfb_3.office check_7b82deb6ddfb_3.task = .yes ∧
    e.recorded check_7b82deb6ddfb_3.office check_7b82deb6ddfb_3.task = .yes ∧ routeCheck check_7b82deb6ddfb_3.route e = .yes :=
  completed_iff check_7b82deb6ddfb_3 e
example : tests check_7b82deb6ddfb_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第二十四条（节选）　饮用水水源一级保护区实行退耕还林、退牧还草，相关工作实施方案由所在地县（市、区）人民政府制定并组织实施。
指定主体实际经办的核对
-/
def check_0d34ae0a35ec_24 : Rule :=
  ⟨"饮用水水源一级保护区实行退耕还林、退牧还草，相关工作实施方案由", "所在地县（市、区）人民政府", "制定并组织实施", .routine⟩
theorem rule_0d34ae0a35ec_24 (e : Evidence) :
    completed check_0d34ae0a35ec_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d34ae0a35ec_24.scope = .yes ∧
    e.identity check_0d34ae0a35ec_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d34ae0a35ec_24.office check_0d34ae0a35ec_24.task = .yes ∧
    e.recorded check_0d34ae0a35ec_24.office check_0d34ae0a35ec_24.task = .yes ∧ routeCheck check_0d34ae0a35ec_24.route e = .yes :=
  completed_iff check_0d34ae0a35ec_24 e
example : tests check_0d34ae0a35ec_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

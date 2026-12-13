import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第五条（节选）　市、县级人民政府水行政主管部门按照管理权限负责本行政区域内地下水统一监督管理工作，生态环境主管部门负责本行政区域内地下水污染防治监督管理工作，自然资源等主管部门按照职责分工做好本行政区域内地下水调查与监测等相关工作。
指定主体实际经办的核对
-/
def check_c03a27a1bde6_5 : Rule :=
  ⟨"市、县级人民政府水行政主管部门", "市、县级人民政府水行政主管部门", "按照管理权限负责本行政区域内地下水统一监督管理工作，生态环境主管部门负责本行政区域内地下水污染防治监督管理工作，自然资源等主管部门按照职责分工做好本行政区域内地下水调查与监测等相关工作", .routine⟩
theorem rule_c03a27a1bde6_5 (e : Evidence) :
    completed check_c03a27a1bde6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_c03a27a1bde6_5.scope = .yes ∧
    e.identity check_c03a27a1bde6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c03a27a1bde6_5.office check_c03a27a1bde6_5.task = .yes ∧
    e.recorded check_c03a27a1bde6_5.office check_c03a27a1bde6_5.task = .yes ∧ routeCheck check_c03a27a1bde6_5.route e = .yes :=
  completed_iff check_c03a27a1bde6_5 e
example : tests check_c03a27a1bde6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第五条（节选）　生态环境主管部门对本行政区域内的大气污染防治工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_9eefe054f758_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本行政区域内的大气污染防治工作实施统一监督管理", .routine⟩
theorem rule_9eefe054f758_5 (e : Evidence) :
    completed check_9eefe054f758_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_9eefe054f758_5.scope = .yes ∧
    e.identity check_9eefe054f758_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9eefe054f758_5.office check_9eefe054f758_5.task = .yes ∧
    e.recorded check_9eefe054f758_5.office check_9eefe054f758_5.task = .yes ∧ routeCheck check_9eefe054f758_5.route e = .yes :=
  completed_iff check_9eefe054f758_5 e
example : tests check_9eefe054f758_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

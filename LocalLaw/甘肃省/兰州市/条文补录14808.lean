import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《兰州市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829541e6c29
原文节选
第四条（节选）　市、县（区）人民政府交通运输行政主管部门负责本行政区域内公共汽车客运管理工作，其所属的道路运输管理机构承担具体的监督管理工作。
机构身份与职责记录
-/
def check_22902c37acd9_4 : Rule :=
  ⟨"市、县（区）人民政府交通运输行政主管部门", "本行政区域内公共汽车客运管理工作，其所属的道路运输管理机构承担具体的监督管理工作", .responsible⟩
theorem rule_22902c37acd9_4 (e : Evidence) :
    review check_22902c37acd9_4 e = finding check_22902c37acd9_4.role true ↔ e.sameCase = true ∧
    e.identity check_22902c37acd9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_22902c37acd9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_22902c37acd9_4.office check_22902c37acd9_4.remit = .yes :=
  seen_iff check_22902c37acd9_4 e
example : tests check_22902c37acd9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七条（节选）　发展和改革部门负责物业区域内物业服务收费项目和收费标准政府指导价的制定工作。
机构身份与职责记录
-/
def check_1688784fbd3c_7 : Rule :=
  ⟨"发展和改革部门", "物业区域内物业服务收费项目和收费标准政府指导价的制定工作", .responsible⟩
theorem rule_1688784fbd3c_7 (e : Evidence) :
    review check_1688784fbd3c_7 e = finding check_1688784fbd3c_7.role true ↔ e.sameCase = true ∧
    e.identity check_1688784fbd3c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1688784fbd3c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1688784fbd3c_7.office check_1688784fbd3c_7.remit = .yes :=
  seen_iff check_1688784fbd3c_7 e
example : tests check_1688784fbd3c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

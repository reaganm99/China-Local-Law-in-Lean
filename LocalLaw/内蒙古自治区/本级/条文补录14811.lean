import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第四条（节选）　旗县级以上人民政府价格主管部门负责本行政区域内的价格监督检查工作，其所属的价格监督检查机构具体实施价格监督检查工作。
机构身份与职责记录
-/
def check_b691a735d832_4 : Rule :=
  ⟨"旗县级以上人民政府价格主管部门", "本行政区域内的价格监督检查工作，其所属的价格监督检查机构具体实施价格监督检查工作", .responsible⟩
theorem rule_b691a735d832_4 (e : Evidence) :
    review check_b691a735d832_4 e = finding check_b691a735d832_4.role true ↔ e.sameCase = true ∧
    e.identity check_b691a735d832_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b691a735d832_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b691a735d832_4.office check_b691a735d832_4.remit = .yes :=
  seen_iff check_b691a735d832_4 e
example : tests check_b691a735d832_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第三十五条（节选）　旗县级以上人民政府扶贫开发行政主管部门应当按照各自的审批权限，分类审批扶贫开发项目。
机构身份与应办事项记录
-/
def check_c79355125bd7_35 : Rule :=
  ⟨"旗县级以上人民政府扶贫开发行政主管部门", "按照各自的审批权限，分类审批扶贫开发项目", .duty⟩
theorem rule_c79355125bd7_35 (e : Evidence) :
    review check_c79355125bd7_35 e = finding check_c79355125bd7_35.role true ↔ e.sameCase = true ∧
    e.identity check_c79355125bd7_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c79355125bd7_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c79355125bd7_35.office check_c79355125bd7_35.remit = .yes :=
  seen_iff check_c79355125bd7_35 e
example : tests check_c79355125bd7_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区农村牧区扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e73276265c
原文节选
第四十二条（节选）　旗县级以上人民政府财政、扶贫开发行政主管部门应当对财政专项扶贫资金的使用和管理进行绩效考核评价。
机构身份与应办事项记录
-/
def check_c79355125bd7_42 : Rule :=
  ⟨"旗县级以上人民政府财政、扶贫开发行政主管部门", "对财政专项扶贫资金的使用和管理进行绩效考核评价", .duty⟩
theorem rule_c79355125bd7_42 (e : Evidence) :
    review check_c79355125bd7_42 e = finding check_c79355125bd7_42.role true ↔ e.sameCase = true ∧
    e.identity check_c79355125bd7_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c79355125bd7_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c79355125bd7_42.office check_c79355125bd7_42.remit = .yes :=
  seen_iff check_c79355125bd7_42 e
example : tests check_c79355125bd7_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

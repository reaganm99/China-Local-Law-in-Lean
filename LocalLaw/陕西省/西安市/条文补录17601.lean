import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第四十八条（节选）　卫生健康、医疗保障和市场监管等部门负责健全药品配送渠道，加强市场监管，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病的用药需求。
同一办理主体的机构身份与职责记录
-/
def check_9d9c457ca49c_48 : Rule :=
  ⟨"卫生健康、医疗保障和市场监管等部门", "健全药品配送渠道，加强市场监管，保障基层医疗卫生机构药品配备，满足老年人常见病、慢性病的用药需求", .responsible⟩
theorem rule_9d9c457ca49c_48 (e : Evidence) :
    review check_9d9c457ca49c_48 e = finding check_9d9c457ca49c_48.role true ↔ e.sameCase = true ∧
    e.identity check_9d9c457ca49c_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9d9c457ca49c_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9d9c457ca49c_48.office check_9d9c457ca49c_48.remit = .yes :=
  seen_iff check_9d9c457ca49c_48 e
example : tests check_9d9c457ca49c_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d662aa72c93
原文节选
第十条（节选）　城市建设档案馆等专门档案馆负责收集和管理城市建设领域或者其他专门领域、某种特殊载体形式的档案，并向社会提供利用。
同一办理主体的机构身份与职责记录
-/
def check_99e3e5a0c876_10 : Rule :=
  ⟨"城市建设档案馆等专门档案馆", "收集和管理城市建设领域或者其他专门领域、某种特殊载体形式的档案，并向社会提供利用", .responsible⟩
theorem rule_99e3e5a0c876_10 (e : Evidence) :
    review check_99e3e5a0c876_10 e = finding check_99e3e5a0c876_10.role true ↔ e.sameCase = true ∧
    e.identity check_99e3e5a0c876_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_99e3e5a0c876_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_99e3e5a0c876_10.office check_99e3e5a0c876_10.remit = .yes :=
  seen_iff check_99e3e5a0c876_10 e
example : tests check_99e3e5a0c876_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第六条（节选）　市、区、县人民政府统计机构，负责组织、领导、协调、管理、监督本行政区域内的统计工作，对本行政区域内的国民经济和社会发展情况进行统计调查、统计分析，提供统计资料和咨询意见，组织国民经济核算，并有计划地加强统计信息处理、传输技术和数据库体系的现代化建设。
同一办理主体的机构身份与职责记录
-/
def check_96b0e35bfeda_6 : Rule :=
  ⟨"市、区、县人民政府统计机构", "组织、领导、协调、管理、监督本行政区域内的统计工作，对本行政区域内的国民经济和社会发展情况进行统计调查、统计分析，提供统计资料和咨询意见，组织国民经济核算，并有计划地加强统计信息处理、传输技术和数据库体系的现代化建设", .responsible⟩
theorem rule_96b0e35bfeda_6 (e : Evidence) :
    review check_96b0e35bfeda_6 e = finding check_96b0e35bfeda_6.role true ↔ e.sameCase = true ∧
    e.identity check_96b0e35bfeda_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_96b0e35bfeda_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_96b0e35bfeda_6.office check_96b0e35bfeda_6.remit = .yes :=
  seen_iff check_96b0e35bfeda_6 e
example : tests check_96b0e35bfeda_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

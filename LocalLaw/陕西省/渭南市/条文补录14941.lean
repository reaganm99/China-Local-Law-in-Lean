import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第七条（节选）　供水行政主管部门依据城镇供水专项规划，科学设置二次供水设施，确保管网压力平稳均衡，促进节能降耗。
明示公共机构与工作事项核对
-/
def check_ce0b0a05f96d_7 : Rule :=
  ⟨"供水行政主管部门", "依据城镇供水专项规划，科学设置二次供水设施，确保管网压力平稳均衡，促进节能降耗", .responsible⟩
theorem rule_ce0b0a05f96d_7 (e : Evidence) :
    review check_ce0b0a05f96d_7 e = finding check_ce0b0a05f96d_7.role true ↔ e.sameCase = true ∧
    e.identity check_ce0b0a05f96d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce0b0a05f96d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce0b0a05f96d_7.office check_ce0b0a05f96d_7.remit = .yes :=
  seen_iff check_ce0b0a05f96d_7 e
example : tests check_ce0b0a05f96d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十一条（节选）　生态环境行政主管部门会同公安、交通运输、市场监督管理、城市管理执法等部门对机动车大气污染防治实施监督管理，会同住房和城乡建设、城市管理执法、交通运输、农业农村、自然资源和规划、林业、水务等部门按行业对非道路移动机械的大气污染防治实施监督管理。
明示公共机构与工作事项核对
-/
def check_baec4ad0fda2_21 : Rule :=
  ⟨"生态环境行政主管部门", "会同公安、交通运输、市场监督管理、城市管理执法等部门对机动车大气污染防治实施监督管理，会同住房和城乡建设、城市管理执法、交通运输、农业农村、自然资源和规划、林业、水务等部门按行业对非道路移动机械的大气污染防治实施监督管理", .responsible⟩
theorem rule_baec4ad0fda2_21 (e : Evidence) :
    review check_baec4ad0fda2_21 e = finding check_baec4ad0fda2_21.role true ↔ e.sameCase = true ∧
    e.identity check_baec4ad0fda2_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_baec4ad0fda2_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_baec4ad0fda2_21.office check_baec4ad0fda2_21.remit = .yes :=
  seen_iff check_baec4ad0fda2_21 e
example : tests check_baec4ad0fda2_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

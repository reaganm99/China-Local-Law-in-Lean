import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第五条（节选）　城市管理主管部门负责指导、监督城市公园、广场等公共场所设置犬只禁入标识；
分句明示机构与承办事项
-/
def check_9ef7b94ca5c5_5 : Rule :=
  ⟨"城市管理主管部门", "负责指导、监督城市公园、广场等公共场所设置犬只禁入标识", .responsible⟩
theorem rule_9ef7b94ca5c5_5 (e : Evidence) :
    review check_9ef7b94ca5c5_5 e = finding check_9ef7b94ca5c5_5.role true ↔ e.sameCase = true ∧
    e.identity check_9ef7b94ca5c5_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ef7b94ca5c5_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ef7b94ca5c5_5.office check_9ef7b94ca5c5_5.remit = .yes :=
  seen_iff check_9ef7b94ca5c5_5 e
example : tests check_9ef7b94ca5c5_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第四十条（节选）　山东省滨海公安局、黄河三角洲农业高新技术产业示范区公安机关按照管理权限，负责本市其管辖区内的养犬相关管理工作。
分句明示机构与承办事项
-/
def check_9ef7b94ca5c5_40 : Rule :=
  ⟨"山东省滨海公安局、黄河三角洲农业高新技术产业示范区公安机关", "按照管理权限，负责本市其管辖区内的养犬相关管理工作", .responsible⟩
theorem rule_9ef7b94ca5c5_40 (e : Evidence) :
    review check_9ef7b94ca5c5_40 e = finding check_9ef7b94ca5c5_40.role true ↔ e.sameCase = true ∧
    e.identity check_9ef7b94ca5c5_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9ef7b94ca5c5_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9ef7b94ca5c5_40.office check_9ef7b94ca5c5_40.remit = .yes :=
  seen_iff check_9ef7b94ca5c5_40 e
example : tests check_9ef7b94ca5c5_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

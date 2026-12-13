import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《许昌市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f55a3be55b8
原文节选
第十条（节选）　市场监督管理部门对本市销售的机动车、非道路移动机械，以及机动车、非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂、其他添加剂的产品质量，依法采取监督抽查等方式进行监督管理。
分句明示机构与承办事项
-/
def check_52e7d72d2274_10 : Rule :=
  ⟨"市场监督管理部门", "对本市销售的机动车、非道路移动机械，以及机动车、非道路移动机械用燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂、其他添加剂的产品质量，依法采取监督抽查等方式进行监督管理", .responsible⟩
theorem rule_52e7d72d2274_10 (e : Evidence) :
    review check_52e7d72d2274_10 e = finding check_52e7d72d2274_10.role true ↔ e.sameCase = true ∧
    e.identity check_52e7d72d2274_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_52e7d72d2274_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_52e7d72d2274_10.office check_52e7d72d2274_10.remit = .yes :=
  seen_iff check_52e7d72d2274_10 e
example : tests check_52e7d72d2274_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

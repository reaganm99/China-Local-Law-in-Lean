import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第五条（节选）　城市管理主管部门负责查处影响市容环境卫生的养犬行为、违法占道经营犬只等行为，配合公安机关捕捉流浪犬。
分句明示机构与承办事项
-/
def check_10b47653f684_5 : Rule :=
  ⟨"城市管理主管部门", "负责查处影响市容环境卫生的养犬行为、违法占道经营犬只等行为，配合公安机关捕捉流浪犬", .responsible⟩
theorem rule_10b47653f684_5 (e : Evidence) :
    review check_10b47653f684_5 e = finding check_10b47653f684_5.role true ↔ e.sameCase = true ∧
    e.identity check_10b47653f684_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_10b47653f684_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_10b47653f684_5.office check_10b47653f684_5.remit = .yes :=
  seen_iff check_10b47653f684_5 e
example : tests check_10b47653f684_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第四条（节选）　市、县（市、区）精神文明建设工作机构指导、协调、督促本行政区域内的文明行为促进工作。
分句明示机构与承办事项
-/
def check_c5c7a528b6c9_4 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构", "指导、协调、督促本行政区域内的文明行为促进工作", .responsible⟩
theorem rule_c5c7a528b6c9_4 (e : Evidence) :
    review check_c5c7a528b6c9_4 e = finding check_c5c7a528b6c9_4.role true ↔ e.sameCase = true ∧
    e.identity check_c5c7a528b6c9_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c5c7a528b6c9_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c5c7a528b6c9_4.office check_c5c7a528b6c9_4.remit = .yes :=
  seen_iff check_c5c7a528b6c9_4 e
example : tests check_c5c7a528b6c9_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

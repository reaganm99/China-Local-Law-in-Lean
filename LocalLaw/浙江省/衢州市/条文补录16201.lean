import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《衢州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c9ea081c3b
原文节选
第四条（节选）　城市建成区以及市、县（市、区）人民政府划定并公布的其他区域为重点管理区，重点管理区以外的区域为一般管理区。
分句明示机构与承办事项
-/
def check_19c6fb9332c4_4 : Rule :=
  ⟨"城市建成区以及市、县（市、区）人民政府", "划定并公布的其他区域为重点管理区，重点管理区以外的区域为一般管理区", .responsible⟩
theorem rule_19c6fb9332c4_4 (e : Evidence) :
    review check_19c6fb9332c4_4 e = finding check_19c6fb9332c4_4.role true ↔ e.sameCase = true ∧
    e.identity check_19c6fb9332c4_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_19c6fb9332c4_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_19c6fb9332c4_4.office check_19c6fb9332c4_4.remit = .yes :=
  seen_iff check_19c6fb9332c4_4 e
example : tests check_19c6fb9332c4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

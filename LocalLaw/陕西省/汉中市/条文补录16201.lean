import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第八条（节选）　重点管理区为街道办事处辖区以及市、县（区）人民政府划定并公布的其他重点管理区域。
分句明示机构与承办事项
-/
def check_433b3eab09f7_8 : Rule :=
  ⟨"重点管理区为街道办事处辖区以及市、县（区）人民政府", "划定并公布的其他重点管理区域", .responsible⟩
theorem rule_433b3eab09f7_8 (e : Evidence) :
    review check_433b3eab09f7_8 e = finding check_433b3eab09f7_8.role true ↔ e.sameCase = true ∧
    e.identity check_433b3eab09f7_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_433b3eab09f7_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_433b3eab09f7_8.office check_433b3eab09f7_8.remit = .yes :=
  seen_iff check_433b3eab09f7_8 e
example : tests check_433b3eab09f7_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十一条（节选）　镇人民政府、街道办事处组织协调居民委员会、村民委员会，做好本辖区流浪犬的控制和处置，防止疾病传播。
分句明示机构与承办事项
-/
def check_433b3eab09f7_21 : Rule :=
  ⟨"镇人民政府、街道办事处", "组织协调居民委员会、村民委员会，做好本辖区流浪犬的控制和处置，防止疾病传播", .responsible⟩
theorem rule_433b3eab09f7_21 (e : Evidence) :
    review check_433b3eab09f7_21 e = finding check_433b3eab09f7_21.role true ↔ e.sameCase = true ∧
    e.identity check_433b3eab09f7_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_433b3eab09f7_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_433b3eab09f7_21.office check_433b3eab09f7_21.remit = .yes :=
  seen_iff check_433b3eab09f7_21 e
example : tests check_433b3eab09f7_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第四十三条（节选）　市及有关区（市）县人民政府水行政主管部门应当建立水土保持信用体系，对违反水土保持法律、法规的单位和个人依法实行信用监管或者惩戒。
机构身份与应办事项记录
-/
def check_fe93f5db987d_43 : Rule :=
  ⟨"市及有关区（市）县人民政府水行政主管部门", "建立水土保持信用体系，对违反水土保持法律、法规的单位和个人依法实行信用监管或者惩戒", .duty⟩
theorem rule_fe93f5db987d_43 (e : Evidence) :
    review check_fe93f5db987d_43 e = finding check_fe93f5db987d_43.role true ↔ e.sameCase = true ∧
    e.identity check_fe93f5db987d_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fe93f5db987d_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fe93f5db987d_43.office check_fe93f5db987d_43.remit = .yes :=
  seen_iff check_fe93f5db987d_43 e
example : tests check_fe93f5db987d_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第十一条（节选）　市及区（市）县人民政府及其相关部门和工会、共青团、妇联、科协等组织应当通过多种方式，开展生活垃圾分类宣传教育，普及生活垃圾分类知识，提高公众生活垃圾分类意识，推动全社会共同参与生活垃圾分类。
机构身份与应办事项记录
-/
def check_4f9a76a581cd_11 : Rule :=
  ⟨"市及区（市）县人民政府及其相关部门和工会、共青团、妇联、科协等组织", "通过多种方式，开展生活垃圾分类宣传教育，普及生活垃圾分类知识，提高公众生活垃圾分类意识，推动全社会共同参与生活垃圾分类", .duty⟩
theorem rule_4f9a76a581cd_11 (e : Evidence) :
    review check_4f9a76a581cd_11 e = finding check_4f9a76a581cd_11.role true ↔ e.sameCase = true ∧
    e.identity check_4f9a76a581cd_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4f9a76a581cd_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4f9a76a581cd_11.office check_4f9a76a581cd_11.remit = .yes :=
  seen_iff check_4f9a76a581cd_11 e
example : tests check_4f9a76a581cd_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

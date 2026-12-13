import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第五十七条（节选）　文化旅游、交通、市场监管、应急、公安、卫生健康等有关部门依照法律、法规履行旅游安全监管职责。
明示公共机构与工作事项核对
-/
def check_14146639e4df_57 : Rule :=
  ⟨"文化旅游、交通、市场监管、应急、公安、卫生健康等有关部门", "依照法律、法规履行旅游安全监管职责", .responsible⟩
theorem rule_14146639e4df_57 (e : Evidence) :
    review check_14146639e4df_57 e = finding check_14146639e4df_57.role true ↔ e.sameCase = true ∧
    e.identity check_14146639e4df_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14146639e4df_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14146639e4df_57.office check_14146639e4df_57.remit = .yes :=
  seen_iff check_14146639e4df_57 e
example : tests check_14146639e4df_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第五条（节选）　生活垃圾分类坚持政府推动、全民参与、城乡统筹、因地制宜、简便易行的原则。
明示公共机构与工作事项核对
-/
def check_bd90f033091b_5 : Rule :=
  ⟨"生活垃圾分类坚持政府", "推动、全民参与、城乡统筹、因地制宜、简便易行的原则", .responsible⟩
theorem rule_bd90f033091b_5 (e : Evidence) :
    review check_bd90f033091b_5 e = finding check_bd90f033091b_5.role true ↔ e.sameCase = true ∧
    e.identity check_bd90f033091b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bd90f033091b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bd90f033091b_5.office check_bd90f033091b_5.remit = .yes :=
  seen_iff check_bd90f033091b_5 e
example : tests check_bd90f033091b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十三条（节选）　市人大财经委员会对预算调整方案进行审议，向市人大常委会提出审查报告。
明示公共机构与工作事项核对
-/
def check_e4794d8d1fb3_23 : Rule :=
  ⟨"市人大财经委员会", "对预算调整方案进行审议，向市人大常委会提出审查报告", .responsible⟩
theorem rule_e4794d8d1fb3_23 (e : Evidence) :
    review check_e4794d8d1fb3_23 e = finding check_e4794d8d1fb3_23.role true ↔ e.sameCase = true ∧
    e.identity check_e4794d8d1fb3_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4794d8d1fb3_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4794d8d1fb3_23.office check_e4794d8d1fb3_23.remit = .yes :=
  seen_iff check_e4794d8d1fb3_23 e
example : tests check_e4794d8d1fb3_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陇南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184648202a1162d
原文节选
第十条（节选）　公安机关负责查处犬只扰民或者伤人、养犬人阻碍执法人员依法执行公务等违反有关法律法规的案件，协助城市管理部门捕捉狂犬和无主犬只、没收投送禁养犬等。
明示公共机构与工作事项核对
-/
def check_e400bf82e349_10 : Rule :=
  ⟨"公安机关", "负责查处犬只扰民或者伤人、养犬人阻碍执法人员依法执行公务等违反有关法律法规的案件，协助城市管理部门捕捉狂犬和无主犬只、没收投送禁养犬等", .responsible⟩
theorem rule_e400bf82e349_10 (e : Evidence) :
    review check_e400bf82e349_10 e = finding check_e400bf82e349_10.role true ↔ e.sameCase = true ∧
    e.identity check_e400bf82e349_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e400bf82e349_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e400bf82e349_10.office check_e400bf82e349_10.remit = .yes :=
  seen_iff check_e400bf82e349_10 e
example : tests check_e400bf82e349_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第十五条（节选）　市、县（区）人民政府民政、教育、公安、人力资源和社会保障、卫生健康、文化广电和旅游、市场监督管理等有关部门依法在各自职责范围内做好留守儿童的关爱保护工作。
明示公共机构与工作事项核对
-/
def check_6181c52bb955_15 : Rule :=
  ⟨"市、县（区）人民政府民政、教育、公安、人力资源和社会保障、卫生健康、文化广电和旅游、市场监督管理等有关部门", "依法在各自职责范围内做好留守儿童的关爱保护工作", .responsible⟩
theorem rule_6181c52bb955_15 (e : Evidence) :
    review check_6181c52bb955_15 e = finding check_6181c52bb955_15.role true ↔ e.sameCase = true ∧
    e.identity check_6181c52bb955_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6181c52bb955_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6181c52bb955_15.office check_6181c52bb955_15.remit = .yes :=
  seen_iff check_6181c52bb955_15 e
example : tests check_6181c52bb955_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

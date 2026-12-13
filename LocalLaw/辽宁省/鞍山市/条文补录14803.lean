import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第九条（节选）　市、县人民政府及其有关部门应当执行国家统一的市场准入负面清单制度，及时向社会公布市场准入负面清单。
机构身份与应办事项记录
-/
def check_0935029951d5_9 : Rule :=
  ⟨"市、县人民政府及其有关部门", "执行国家统一的市场准入负面清单制度，及时向社会公布市场准入负面清单", .duty⟩
theorem rule_0935029951d5_9 (e : Evidence) :
    review check_0935029951d5_9 e = finding check_0935029951d5_9.role true ↔ e.sameCase = true ∧
    e.identity check_0935029951d5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0935029951d5_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0935029951d5_9.office check_0935029951d5_9.remit = .yes :=
  seen_iff check_0935029951d5_9 e
example : tests check_0935029951d5_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第三十三条（节选）　市、县（市）区人民政府及相关部门应当对工业遗产保护与利用项目予以支持。
机构身份与应办事项记录
-/
def check_217b2e9e0490_33 : Rule :=
  ⟨"市、县（市）区人民政府及相关部门", "对工业遗产保护与利用项目予以支持", .duty⟩
theorem rule_217b2e9e0490_33 (e : Evidence) :
    review check_217b2e9e0490_33 e = finding check_217b2e9e0490_33.role true ↔ e.sameCase = true ∧
    e.identity check_217b2e9e0490_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_217b2e9e0490_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_217b2e9e0490_33.office check_217b2e9e0490_33.remit = .yes :=
  seen_iff check_217b2e9e0490_33 e
example : tests check_217b2e9e0490_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第二十三条（节选）　有关部门应当依照相关规定，对表现突出的献血者和捐献者，给予表彰、奖励。
机构身份与应办事项记录
-/
def check_b1296230f444_23 : Rule :=
  ⟨"有关部门", "依照相关规定，对表现突出的献血者和捐献者，给予表彰、奖励", .duty⟩
theorem rule_b1296230f444_23 (e : Evidence) :
    review check_b1296230f444_23 e = finding check_b1296230f444_23.role true ↔ e.sameCase = true ∧
    e.identity check_b1296230f444_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1296230f444_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1296230f444_23.office check_b1296230f444_23.remit = .yes :=
  seen_iff check_b1296230f444_23 e
example : tests check_b1296230f444_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

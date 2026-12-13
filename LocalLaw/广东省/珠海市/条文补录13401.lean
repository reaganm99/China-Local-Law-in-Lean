import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第十六条（节选）　渡口所在地的镇人民政府、街道办事处负责落实渡口船舶、船员、旅客定额的安全管理责任制。
机构身份与职责记录
-/
def check_3c4dcfe661fa_16 : Rule :=
  ⟨"渡口所在地的镇人民政府、街道办事处", "落实渡口船舶、船员、旅客定额的安全管理责任制", .responsible⟩
theorem rule_3c4dcfe661fa_16 (e : Evidence) :
    review check_3c4dcfe661fa_16 e = finding check_3c4dcfe661fa_16.role true ↔ e.sameCase = true ∧
    e.identity check_3c4dcfe661fa_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c4dcfe661fa_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c4dcfe661fa_16.office check_3c4dcfe661fa_16.remit = .yes :=
  seen_iff check_3c4dcfe661fa_16 e
example : tests check_3c4dcfe661fa_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第四十二条（节选）　搜救行动所在地民政行政管理部门和获救人员所在单位负责获救人员的安置和善后处理工作。
机构身份与职责记录
-/
def check_3c4dcfe661fa_42 : Rule :=
  ⟨"搜救行动所在地民政行政管理部门和获救人员所在单位", "获救人员的安置和善后处理工作", .responsible⟩
theorem rule_3c4dcfe661fa_42 (e : Evidence) :
    review check_3c4dcfe661fa_42 e = finding check_3c4dcfe661fa_42.role true ↔ e.sameCase = true ∧
    e.identity check_3c4dcfe661fa_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3c4dcfe661fa_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3c4dcfe661fa_42.office check_3c4dcfe661fa_42.remit = .yes :=
  seen_iff check_3c4dcfe661fa_42 e
example : tests check_3c4dcfe661fa_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十二条（节选）　综合档案馆负责收集、整理、保管、向社会开放和提供利用本行政区域内多种门类和载体形式的档案。
同一办理主体的机构身份与职责记录
-/
def check_d5645e67f5b6_12 : Rule :=
  ⟨"综合档案馆", "收集、整理、保管、向社会开放和提供利用本行政区域内多种门类和载体形式的档案", .responsible⟩
theorem rule_d5645e67f5b6_12 (e : Evidence) :
    review check_d5645e67f5b6_12 e = finding check_d5645e67f5b6_12.role true ↔ e.sameCase = true ∧
    e.identity check_d5645e67f5b6_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5645e67f5b6_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5645e67f5b6_12.office check_d5645e67f5b6_12.remit = .yes :=
  seen_iff check_d5645e67f5b6_12 e
example : tests check_d5645e67f5b6_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十三条（节选）　部门档案馆负责收集、整理、保管和提供利用本部门及其所属单位形成的档案。
同一办理主体的机构身份与职责记录
-/
def check_d5645e67f5b6_13 : Rule :=
  ⟨"部门档案馆", "收集、整理、保管和提供利用本部门及其所属单位形成的档案", .responsible⟩
theorem rule_d5645e67f5b6_13 (e : Evidence) :
    review check_d5645e67f5b6_13 e = finding check_d5645e67f5b6_13.role true ↔ e.sameCase = true ∧
    e.identity check_d5645e67f5b6_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d5645e67f5b6_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d5645e67f5b6_13.office check_d5645e67f5b6_13.remit = .yes :=
  seen_iff check_d5645e67f5b6_13 e
example : tests check_d5645e67f5b6_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第十条（节选）　理事会、监事会向会员代表大会负责并报告工作，接受其监督。
同一办理主体的机构身份与职责记录
-/
def check_ed8919f13dc8_10 : Rule :=
  ⟨"理事会、监事会向会员代表大会", "并报告工作，接受其监督", .responsible⟩
theorem rule_ed8919f13dc8_10 (e : Evidence) :
    review check_ed8919f13dc8_10 e = finding check_ed8919f13dc8_10.role true ↔ e.sameCase = true ∧
    e.identity check_ed8919f13dc8_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed8919f13dc8_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed8919f13dc8_10.office check_ed8919f13dc8_10.remit = .yes :=
  seen_iff check_ed8919f13dc8_10 e
example : tests check_ed8919f13dc8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

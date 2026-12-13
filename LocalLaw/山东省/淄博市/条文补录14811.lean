import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第七条（节选）　市、区县人民政府应当鼓励发展节能供热方式，完善供热价格形成机制，逐步实行按照用热量收费制度，扶持在民用建筑节能活动中采用太阳能、地热能等可再生能源。
机构身份与应办事项记录
-/
def check_9dc7230bb69a_7 : Rule :=
  ⟨"市、区县人民政府", "鼓励发展节能供热方式，完善供热价格形成机制，逐步实行按照用热量收费制度，扶持在民用建筑节能活动中采用太阳能、地热能等可再生能源", .duty⟩
theorem rule_9dc7230bb69a_7 (e : Evidence) :
    review check_9dc7230bb69a_7 e = finding check_9dc7230bb69a_7.role true ↔ e.sameCase = true ∧
    e.identity check_9dc7230bb69a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9dc7230bb69a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9dc7230bb69a_7.office check_9dc7230bb69a_7.remit = .yes :=
  seen_iff check_9dc7230bb69a_7 e
example : tests check_9dc7230bb69a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四条（节选）　村民委员会、居民委员会应当及时协调解决电梯使用管理中出现的矛盾和纠纷。
机构身份与应办事项记录
-/
def check_67190466cbb5_4 : Rule :=
  ⟨"村民委员会、居民委员会", "及时协调解决电梯使用管理中出现的矛盾和纠纷", .duty⟩
theorem rule_67190466cbb5_4 (e : Evidence) :
    review check_67190466cbb5_4 e = finding check_67190466cbb5_4.role true ↔ e.sameCase = true ∧
    e.identity check_67190466cbb5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_67190466cbb5_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_67190466cbb5_4.office check_67190466cbb5_4.remit = .yes :=
  seen_iff check_67190466cbb5_4 e
example : tests check_67190466cbb5_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第五条（节选）　市、区县人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，并每年向本级人民代表大会或者其常务委员会报告节能工作。
机构身份与应办事项记录
-/
def check_95c5e029e881_5 : Rule :=
  ⟨"市、区县人民政府", "将节能工作纳入国民经济和社会发展规划、年度计划，并每年向本级人民代表大会或者其常务委员会报告节能工作", .duty⟩
theorem rule_95c5e029e881_5 (e : Evidence) :
    review check_95c5e029e881_5 e = finding check_95c5e029e881_5.role true ↔ e.sameCase = true ∧
    e.identity check_95c5e029e881_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95c5e029e881_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95c5e029e881_5.office check_95c5e029e881_5.remit = .yes :=
  seen_iff check_95c5e029e881_5 e
example : tests check_95c5e029e881_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第七条（节选）　市、区县人民政府发展改革部门主管本行政区域内的节能监督管理工作。
机构身份与职责记录
-/
def check_95c5e029e881_7 : Rule :=
  ⟨"市、区县人民政府发展改革部门", "本行政区域内的节能监督管理工作", .responsible⟩
theorem rule_95c5e029e881_7 (e : Evidence) :
    review check_95c5e029e881_7 e = finding check_95c5e029e881_7.role true ↔ e.sameCase = true ∧
    e.identity check_95c5e029e881_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_95c5e029e881_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_95c5e029e881_7.office check_95c5e029e881_7.remit = .yes :=
  seen_iff check_95c5e029e881_7 e
example : tests check_95c5e029e881_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

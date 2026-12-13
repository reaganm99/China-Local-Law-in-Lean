import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第十四条（节选）　市、县（市、区）人民政府应当按照中小学校、幼儿园布局专项规划，将中小学校、幼儿园建设列入政府年度投资建设计划，有计划地建设中小学校、幼儿园，满足本行政区域内适龄青少年、儿童的入学、入园需求。
机构身份与应办事项记录
-/
def check_1854fdbb75aa_14 : Rule :=
  ⟨"市、县（市、区）人民政府", "按照中小学校、幼儿园布局专项规划，将中小学校、幼儿园建设列入政府年度投资建设计划，有计划地建设中小学校、幼儿园，满足本行政区域内适龄青少年、儿童的入学、入园需求", .duty⟩
theorem rule_1854fdbb75aa_14 (e : Evidence) :
    review check_1854fdbb75aa_14 e = finding check_1854fdbb75aa_14.role true ↔ e.sameCase = true ∧
    e.identity check_1854fdbb75aa_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1854fdbb75aa_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1854fdbb75aa_14.office check_1854fdbb75aa_14.remit = .yes :=
  seen_iff check_1854fdbb75aa_14 e
example : tests check_1854fdbb75aa_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第六条（节选）　市、县（市）人民政府应当组织城镇供水主管部门和发展改革、规划等相关部门编制城镇供水专项规划。
机构身份与应办事项记录
-/
def check_2d399d8d95c9_6 : Rule :=
  ⟨"市、县（市）人民政府", "组织城镇供水主管部门和发展改革、规划等相关部门编制城镇供水专项规划", .duty⟩
theorem rule_2d399d8d95c9_6 (e : Evidence) :
    review check_2d399d8d95c9_6 e = finding check_2d399d8d95c9_6.role true ↔ e.sameCase = true ∧
    e.identity check_2d399d8d95c9_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d399d8d95c9_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d399d8d95c9_6.office check_2d399d8d95c9_6.remit = .yes :=
  seen_iff check_2d399d8d95c9_6 e
example : tests check_2d399d8d95c9_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
原文节选
第七条（节选）　市、县（市）人民政府应当将城镇供水纳入国民经济和社会发展规划，统筹安排资金，推动城镇区域供水及其配套管网等基础设施建设。
机构身份与应办事项记录
-/
def check_2d399d8d95c9_7 : Rule :=
  ⟨"市、县（市）人民政府", "将城镇供水纳入国民经济和社会发展规划，统筹安排资金，推动城镇区域供水及其配套管网等基础设施建设", .duty⟩
theorem rule_2d399d8d95c9_7 (e : Evidence) :
    review check_2d399d8d95c9_7 e = finding check_2d399d8d95c9_7.role true ↔ e.sameCase = true ∧
    e.identity check_2d399d8d95c9_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2d399d8d95c9_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2d399d8d95c9_7.office check_2d399d8d95c9_7.remit = .yes :=
  seen_iff check_2d399d8d95c9_7 e
example : tests check_2d399d8d95c9_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701854248df5f0f94
原文节选
第八条（节选）　常务委员会领导或者主持市人民代表大会代表的选举；
分句明示机构与承办事项
-/
def check_1e6d29cf4ee6_8 : Rule :=
  ⟨"常务委员会", "领导或者主持市人民代表大会代表的选举", .responsible⟩
theorem rule_1e6d29cf4ee6_8 (e : Evidence) :
    review check_1e6d29cf4ee6_8 e = finding check_1e6d29cf4ee6_8.role true ↔ e.sameCase = true ∧
    e.identity check_1e6d29cf4ee6_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1e6d29cf4ee6_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1e6d29cf4ee6_8.office check_1e6d29cf4ee6_8.remit = .yes :=
  seen_iff check_1e6d29cf4ee6_8 e
example : tests check_1e6d29cf4ee6_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第二十九条（节选）　市人民政府住房和城乡建设主管部门负责公共消防用水设施的规划，供水企业负责建设、日常管理和维护。
分句明示机构与承办事项
-/
def check_b3d531296679_29 : Rule :=
  ⟨"市人民政府住房和城乡建设主管部门", "负责公共消防用水设施的规划，供水企业负责建设、日常管理和维护", .responsible⟩
theorem rule_b3d531296679_29 (e : Evidence) :
    review check_b3d531296679_29 e = finding check_b3d531296679_29.role true ↔ e.sameCase = true ∧
    e.identity check_b3d531296679_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b3d531296679_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b3d531296679_29.office check_b3d531296679_29.remit = .yes :=
  seen_iff check_b3d531296679_29 e
example : tests check_b3d531296679_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第十九条（节选）　市、旗县区人民政府领导本行政区域内的气象灾害防御工作，编制气象灾害防御规划，制定应急预案。
分句明示机构与承办事项
-/
def check_0b71e1d3bd4a_19 : Rule :=
  ⟨"市、旗县区人民政府", "领导本行政区域内的气象灾害防御工作，编制气象灾害防御规划，制定应急预案", .responsible⟩
theorem rule_0b71e1d3bd4a_19 (e : Evidence) :
    review check_0b71e1d3bd4a_19 e = finding check_0b71e1d3bd4a_19.role true ↔ e.sameCase = true ∧
    e.identity check_0b71e1d3bd4a_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b71e1d3bd4a_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b71e1d3bd4a_19.office check_0b71e1d3bd4a_19.remit = .yes :=
  seen_iff check_0b71e1d3bd4a_19 e
example : tests check_0b71e1d3bd4a_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

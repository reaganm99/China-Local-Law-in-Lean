import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第八条（节选）　市、旗县级人民政府农牧主管部门负责规划建设药材道地化、规模化生产基地，建立药材质量追溯体系，监督管理农业投入品的使用，推进药材地理标志认证等工作。
分句明示机构与承办事项
-/
def check_18d7ca693cf3_8 : Rule :=
  ⟨"市、旗县级人民政府农牧主管部门", "负责规划建设药材道地化、规模化生产基地，建立药材质量追溯体系，监督管理农业投入品的使用，推进药材地理标志认证等工作", .responsible⟩
theorem rule_18d7ca693cf3_8 (e : Evidence) :
    review check_18d7ca693cf3_8 e = finding check_18d7ca693cf3_8.role true ↔ e.sameCase = true ∧
    e.identity check_18d7ca693cf3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18d7ca693cf3_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18d7ca693cf3_8.office check_18d7ca693cf3_8.remit = .yes :=
  seen_iff check_18d7ca693cf3_8 e
example : tests check_18d7ca693cf3_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第九条（节选）　市、旗县级人民政府科学技术主管部门负责指导蒙药科技创新，完善创新和服务平台建设，组织实施蒙药科技项目，促进科技成果转化。
分句明示机构与承办事项
-/
def check_18d7ca693cf3_9 : Rule :=
  ⟨"市、旗县级人民政府科学技术主管部门", "负责指导蒙药科技创新，完善创新和服务平台建设，组织实施蒙药科技项目，促进科技成果转化", .responsible⟩
theorem rule_18d7ca693cf3_9 (e : Evidence) :
    review check_18d7ca693cf3_9 e = finding check_18d7ca693cf3_9.role true ↔ e.sameCase = true ∧
    e.identity check_18d7ca693cf3_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18d7ca693cf3_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18d7ca693cf3_9.office check_18d7ca693cf3_9.remit = .yes :=
  seen_iff check_18d7ca693cf3_9 e
example : tests check_18d7ca693cf3_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《通辽市蒙药保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019661914c6b1e34
原文节选
第十条（节选）　市、旗县级人民政府文化旅游主管部门负责组织申报、评审和推荐蒙药非物质文化遗产代表性项目，认定代表性传承人，开展蒙药非物质文化遗产代表性项目数字化记录工作，推动蒙药产业与旅游康养相结合。
分句明示机构与承办事项
-/
def check_18d7ca693cf3_10 : Rule :=
  ⟨"市、旗县级人民政府文化旅游主管部门", "负责组织申报、评审和推荐蒙药非物质文化遗产代表性项目，认定代表性传承人，开展蒙药非物质文化遗产代表性项目数字化记录工作，推动蒙药产业与旅游康养相结合", .responsible⟩
theorem rule_18d7ca693cf3_10 (e : Evidence) :
    review check_18d7ca693cf3_10 e = finding check_18d7ca693cf3_10.role true ↔ e.sameCase = true ∧
    e.identity check_18d7ca693cf3_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_18d7ca693cf3_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_18d7ca693cf3_10.office check_18d7ca693cf3_10.remit = .yes :=
  seen_iff check_18d7ca693cf3_10 e
example : tests check_18d7ca693cf3_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

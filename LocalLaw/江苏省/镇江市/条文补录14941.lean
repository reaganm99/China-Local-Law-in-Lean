import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十二条（节选）　市物业管理主管部门依据物业服务企业信用状况，授予信用星级标识，实行分级分类监管，会同有关部门实行守信激励和失信约束措施，将信用信息运用在前期物业管理招标投标、业主大会选聘物业服务企业、政府采购等方面。
明示公共机构与工作事项核对
-/
def check_d7f796a17a9e_72 : Rule :=
  ⟨"市物业管理主管部门", "依据物业服务企业信用状况，授予信用星级标识，实行分级分类监管，会同有关部门实行守信激励和失信约束措施，将信用信息运用在前期物业管理招标投标、业主大会选聘物业服务企业、政府采购等方面", .responsible⟩
theorem rule_d7f796a17a9e_72 (e : Evidence) :
    review check_d7f796a17a9e_72 e = finding check_d7f796a17a9e_72.role true ↔ e.sameCase = true ∧
    e.identity check_d7f796a17a9e_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d7f796a17a9e_72.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d7f796a17a9e_72.office check_d7f796a17a9e_72.remit = .yes :=
  seen_iff check_d7f796a17a9e_72 e
example : tests check_d7f796a17a9e_72 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第十五条（节选）　文化主管部门根据公示结果认定非遗代表性传承人名单，对外公布，颁发证书。
明示公共机构与工作事项核对
-/
def check_7da007a04c20_15 : Rule :=
  ⟨"文化主管部门", "根据公示结果认定非遗代表性传承人名单，对外公布，颁发证书", .responsible⟩
theorem rule_7da007a04c20_15 (e : Evidence) :
    review check_7da007a04c20_15 e = finding check_7da007a04c20_15.role true ↔ e.sameCase = true ∧
    e.identity check_7da007a04c20_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7da007a04c20_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7da007a04c20_15.office check_7da007a04c20_15.remit = .yes :=
  seen_iff check_7da007a04c20_15 e
example : tests check_7da007a04c20_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

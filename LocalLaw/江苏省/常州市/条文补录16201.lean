import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第四条（节选）　城市管理主管部门负责对养犬影响市容环境卫生行为的监督管理。
分句明示机构与承办事项
-/
def check_c36c09a03563_4 : Rule :=
  ⟨"城市管理主管部门", "负责对养犬影响市容环境卫生行为的监督管理", .responsible⟩
theorem rule_c36c09a03563_4 (e : Evidence) :
    review check_c36c09a03563_4 e = finding check_c36c09a03563_4.role true ↔ e.sameCase = true ∧
    e.identity check_c36c09a03563_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c36c09a03563_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c36c09a03563_4.office check_c36c09a03563_4.remit = .yes :=
  seen_iff check_c36c09a03563_4 e
example : tests check_c36c09a03563_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第六十四条（节选）　公安机关交通管理等主管部门按照法律、法规、国家和省有关规定，对道路交通安全失信单位和个人实行信用分类监管，并将相关信息报送政府公共信用信息系统。
分句明示机构与承办事项
-/
def check_924585373bff_64 : Rule :=
  ⟨"公安机关交通管理等主管部门", "按照法律、法规、国家和省有关规定，对道路交通安全失信单位和个人实行信用分类监管，并将相关信息报送政府公共信用信息系统", .responsible⟩
theorem rule_924585373bff_64 (e : Evidence) :
    review check_924585373bff_64 e = finding check_924585373bff_64.role true ↔ e.sameCase = true ∧
    e.identity check_924585373bff_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_924585373bff_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_924585373bff_64.office check_924585373bff_64.remit = .yes :=
  seen_iff check_924585373bff_64 e
example : tests check_924585373bff_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

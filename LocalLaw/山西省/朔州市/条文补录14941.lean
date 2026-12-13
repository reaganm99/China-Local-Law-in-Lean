import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第二条（节选）　市人民代表大会行使职权，实行民主集中制的原则。
明示公共机构与工作事项核对
-/
def check_6dfd6f3d15ff_2 : Rule :=
  ⟨"市人民代表大会", "行使职权，实行民主集中制的原则", .responsible⟩
theorem rule_6dfd6f3d15ff_2 (e : Evidence) :
    review check_6dfd6f3d15ff_2 e = finding check_6dfd6f3d15ff_2.role true ↔ e.sameCase = true ∧
    e.identity check_6dfd6f3d15ff_2.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6dfd6f3d15ff_2.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6dfd6f3d15ff_2.office check_6dfd6f3d15ff_2.remit = .yes :=
  seen_iff check_6dfd6f3d15ff_2 e
example : tests check_6dfd6f3d15ff_2 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《朔州市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781b0c8c8e35cf
原文节选
第二十九条（节选）　公安机关交通管理、市场监督管理、城市管理、生态环境、应急管理等部门依据各自相应的职责，依法查处电动自行车生产、销售、登记、道路通行等方面的违法行为，并公布投诉举报电话，及时处理有关投诉举报事项。
明示公共机构与工作事项核对
-/
def check_1ccf96265737_29 : Rule :=
  ⟨"公安机关交通管理、市场监督管理、城市管理、生态环境、应急管理等部门", "依据各自相应的职责，依法查处电动自行车生产、销售、登记、道路通行等方面的违法行为，并公布投诉举报电话，及时处理有关投诉举报事项", .responsible⟩
theorem rule_1ccf96265737_29 (e : Evidence) :
    review check_1ccf96265737_29 e = finding check_1ccf96265737_29.role true ↔ e.sameCase = true ∧
    e.identity check_1ccf96265737_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1ccf96265737_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1ccf96265737_29.office check_1ccf96265737_29.remit = .yes :=
  seen_iff check_1ccf96265737_29 e
example : tests check_1ccf96265737_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

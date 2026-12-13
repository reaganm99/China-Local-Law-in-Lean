import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第五条（节选）　县级以上人民政府工业和信息化、住房和城乡建设、交通运输、科技、财政、农业农村、自然资源、生态环境、市场监督管理、统计等部门在各自的职责范围内，负责节能监督管理工作，并接受同级节能行政主管部门的指导。
同一办理主体的机构身份与职责记录
-/
def check_cc38368cd389_5 : Rule :=
  ⟨"县级以上人民政府工业和信息化、住房和城乡建设、交通运输、科技、财政、农业农村、自然资源、生态环境、市场监督管理、统计等部门", "节能监督管理工作，并接受同级节能行政主管部门的指导", .responsible⟩
theorem rule_cc38368cd389_5 (e : Evidence) :
    review check_cc38368cd389_5 e = finding check_cc38368cd389_5.role true ↔ e.sameCase = true ∧
    e.identity check_cc38368cd389_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc38368cd389_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc38368cd389_5.office check_cc38368cd389_5.remit = .yes :=
  seen_iff check_cc38368cd389_5 e
example : tests check_cc38368cd389_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
原文节选
第四条（节选）　县级以上人民政府民族事务、市场监督管理部门，负责辖区内清真食品的管理监督工作。
同一办理主体的机构身份与职责记录
-/
def check_90ce0cc03161_4 : Rule :=
  ⟨"县级以上人民政府民族事务、市场监督管理部门", "辖区内清真食品的管理监督工作", .responsible⟩
theorem rule_90ce0cc03161_4 (e : Evidence) :
    review check_90ce0cc03161_4 e = finding check_90ce0cc03161_4.role true ↔ e.sameCase = true ∧
    e.identity check_90ce0cc03161_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90ce0cc03161_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90ce0cc03161_4.office check_90ce0cc03161_4.remit = .yes :=
  seen_iff check_90ce0cc03161_4 e
example : tests check_90ce0cc03161_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

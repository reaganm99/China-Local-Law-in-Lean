import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第二十一条（节选）　设区的市环境卫生主管部门应当按照国家有关规定，结合本地实际，组织编制生活垃圾分类投放指导目录，明确分类的标识、颜色及投放、收集、运输、处理规则等内容，并向社会公布。
机构身份与应办事项记录
-/
def check_8c4495325ef9_21 : Rule :=
  ⟨"设区的市环境卫生主管部门", "按照国家有关规定，结合本地实际，组织编制生活垃圾分类投放指导目录，明确分类的标识、颜色及投放、收集、运输、处理规则等内容，并向社会公布", .duty⟩
theorem rule_8c4495325ef9_21 (e : Evidence) :
    review check_8c4495325ef9_21 e = finding check_8c4495325ef9_21.role true ↔ e.sameCase = true ∧
    e.identity check_8c4495325ef9_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8c4495325ef9_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8c4495325ef9_21.office check_8c4495325ef9_21.remit = .yes :=
  seen_iff check_8c4495325ef9_21 e
example : tests check_8c4495325ef9_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c328b665812eb
原文节选
第六条（节选）　县级以上人民政府公安机关负责本级公安机关辅警的管理和使用等工作，并指导和监督下级公安机关开展辅警管理工作。
明示公共机构与工作事项核对
-/
def check_e4fbd3fe73ca_6 : Rule :=
  ⟨"县级以上人民政府公安机关", "负责本级公安机关辅警的管理和使用等工作，并指导和监督下级公安机关开展辅警管理工作", .responsible⟩
theorem rule_e4fbd3fe73ca_6 (e : Evidence) :
    review check_e4fbd3fe73ca_6 e = finding check_e4fbd3fe73ca_6.role true ↔ e.sameCase = true ∧
    e.identity check_e4fbd3fe73ca_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4fbd3fe73ca_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4fbd3fe73ca_6.office check_e4fbd3fe73ca_6.remit = .yes :=
  seen_iff check_e4fbd3fe73ca_6 e
example : tests check_e4fbd3fe73ca_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

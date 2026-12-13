import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十二条（节选）　农业农村主管部门负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止秸秆、废弃农用薄膜、农药包装废弃物以及畜禽粪污等农业固体废物污染环境。
分句明示机构与承办事项
-/
def check_4ccffeecb6d9_42 : Rule :=
  ⟨"农业农村主管部门", "负责指导农业固体废物回收利用体系建设，鼓励和引导有关单位和其他生产经营者依法收集、贮存、运输、利用、处置农业固体废物，加强监督管理，防止秸秆、废弃农用薄膜、农药包装废弃物以及畜禽粪污等农业固体废物污染环境", .responsible⟩
theorem rule_4ccffeecb6d9_42 (e : Evidence) :
    review check_4ccffeecb6d9_42 e = finding check_4ccffeecb6d9_42.role true ↔ e.sameCase = true ∧
    e.identity check_4ccffeecb6d9_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ccffeecb6d9_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ccffeecb6d9_42.office check_4ccffeecb6d9_42.remit = .yes :=
  seen_iff check_4ccffeecb6d9_42 e
example : tests check_4ccffeecb6d9_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第四条（节选）　环保、工商等行政部门和公安机关依照有关法律、法规、规章规定的权限，配合野生动物主管部门做好野生动物的保护和管理工作。
分句明示机构与承办事项
-/
def check_031e4642103b_4 : Rule :=
  ⟨"环保、工商等行政部门和公安机关", "依照有关法律、法规、规章规定的权限，配合野生动物主管部门做好野生动物的保护和管理工作", .responsible⟩
theorem rule_031e4642103b_4 (e : Evidence) :
    review check_031e4642103b_4 e = finding check_031e4642103b_4.role true ↔ e.sameCase = true ∧
    e.identity check_031e4642103b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_031e4642103b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_031e4642103b_4.office check_031e4642103b_4.remit = .yes :=
  seen_iff check_031e4642103b_4 e
example : tests check_031e4642103b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第二十四条（节选）　医疗保健机构按照分级管理的原则，负责分管范围内托幼园所卫生保健的业务指导和监测。
分句明示机构与承办事项
-/
def check_e4c371b8f299_24 : Rule :=
  ⟨"医疗保健机构", "按照分级管理的原则，负责分管范围内托幼园所卫生保健的业务指导和监测", .responsible⟩
theorem rule_e4c371b8f299_24 (e : Evidence) :
    review check_e4c371b8f299_24 e = finding check_e4c371b8f299_24.role true ↔ e.sameCase = true ∧
    e.identity check_e4c371b8f299_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4c371b8f299_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4c371b8f299_24.office check_e4c371b8f299_24.remit = .yes :=
  seen_iff check_e4c371b8f299_24 e
example : tests check_e4c371b8f299_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十一条（节选）　医疗保健机构依照本条例开展母婴保健服务实行许可证制度。
分句明示机构与承办事项
-/
def check_e4c371b8f299_31 : Rule :=
  ⟨"医疗保健机构", "依照本条例开展母婴保健服务实行许可证制度", .responsible⟩
theorem rule_e4c371b8f299_31 (e : Evidence) :
    review check_e4c371b8f299_31 e = finding check_e4c371b8f299_31.role true ↔ e.sameCase = true ∧
    e.identity check_e4c371b8f299_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e4c371b8f299_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e4c371b8f299_31.office check_e4c371b8f299_31.remit = .yes :=
  seen_iff check_e4c371b8f299_31 e
example : tests check_e4c371b8f299_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

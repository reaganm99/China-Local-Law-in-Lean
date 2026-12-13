import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第六条（节选）　市、区应急管理部门对本行政区域内安全生产工作实施综合监督管理，指导、协调和监督本级人民政府其他负有安全生产监督管理职责的部门依法履行安全生产监督管理职责。
分句明示机构与承办事项
-/
def check_bf01e52da037_6 : Rule :=
  ⟨"市、区应急管理部门", "对本行政区域内安全生产工作实施综合监督管理，指导、协调和监督本级人民政府其他负有安全生产监督管理职责的部门依法履行安全生产监督管理职责", .responsible⟩
theorem rule_bf01e52da037_6 (e : Evidence) :
    review check_bf01e52da037_6 e = finding check_bf01e52da037_6.role true ↔ e.sameCase = true ∧
    e.identity check_bf01e52da037_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bf01e52da037_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bf01e52da037_6.office check_bf01e52da037_6.remit = .yes :=
  seen_iff check_bf01e52da037_6 e
example : tests check_bf01e52da037_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十五条（节选）　森林公园管理机构依法保护森林公园范围内的森林资源、旅游资源和野生动植物资源；
分句明示机构与承办事项
-/
def check_0b64f3448075_15 : Rule :=
  ⟨"森林公园管理机构", "依法保护森林公园范围内的森林资源、旅游资源和野生动植物资源", .responsible⟩
theorem rule_0b64f3448075_15 (e : Evidence) :
    review check_0b64f3448075_15 e = finding check_0b64f3448075_15.role true ↔ e.sameCase = true ∧
    e.identity check_0b64f3448075_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0b64f3448075_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0b64f3448075_15.office check_0b64f3448075_15.remit = .yes :=
  seen_iff check_0b64f3448075_15 e
example : tests check_0b64f3448075_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三十四条（节选）　公安机关指导督促公安派出所依法开展日常消防监督检查和消防宣传教育，具体按照国务院公安部门的规定执行；
分句明示机构与承办事项
-/
def check_6ed59a425910_34 : Rule :=
  ⟨"公安机关", "指导督促公安派出所依法开展日常消防监督检查和消防宣传教育，具体按照国务院公安部门的规定执行", .responsible⟩
theorem rule_6ed59a425910_34 (e : Evidence) :
    review check_6ed59a425910_34 e = finding check_6ed59a425910_34.role true ↔ e.sameCase = true ∧
    e.identity check_6ed59a425910_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ed59a425910_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ed59a425910_34.office check_6ed59a425910_34.remit = .yes :=
  seen_iff check_6ed59a425910_34 e
example : tests check_6ed59a425910_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四条（节选）　食品药品监督管理部门负责对生猪产品质量安全管理行为的综合监督，并组织查处生猪产品安全方面的重大事故。
分句明示机构与承办事项
-/
def check_03f283a6cda7_4 : Rule :=
  ⟨"食品药品监督管理部门", "负责对生猪产品质量安全管理行为的综合监督，并组织查处生猪产品安全方面的重大事故", .responsible⟩
theorem rule_03f283a6cda7_4 (e : Evidence) :
    review check_03f283a6cda7_4 e = finding check_03f283a6cda7_4.role true ↔ e.sameCase = true ∧
    e.identity check_03f283a6cda7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_03f283a6cda7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_03f283a6cda7_4.office check_03f283a6cda7_4.remit = .yes :=
  seen_iff check_03f283a6cda7_4 e
example : tests check_03f283a6cda7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第四十八条（节选）　即时配送相关行业组织依照章程指导科学制定即时配送制度规则、考核指标、平台算法，制定即时配送行业交通安全和消防安全自律公约，并督促会员单位予以落实。
分句明示机构与承办事项
-/
def check_4d4de3aad202_48 : Rule :=
  ⟨"即时配送相关行业组织", "依照章程指导科学制定即时配送制度规则、考核指标、平台算法，制定即时配送行业交通安全和消防安全自律公约，并督促会员单位予以落实", .responsible⟩
theorem rule_4d4de3aad202_48 (e : Evidence) :
    review check_4d4de3aad202_48 e = finding check_4d4de3aad202_48.role true ↔ e.sameCase = true ∧
    e.identity check_4d4de3aad202_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4d4de3aad202_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4d4de3aad202_48.office check_4d4de3aad202_48.remit = .yes :=
  seen_iff check_4d4de3aad202_48 e
example : tests check_4d4de3aad202_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

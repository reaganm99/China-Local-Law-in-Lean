import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第九条（节选）　农业行政主管部门应当配备专职或者兼职农业环境监察员，具体履行农业环境监督管理职责。
机构身份与应办事项记录
-/
def check_5daa6db1bd0f_9 : Rule :=
  ⟨"农业行政主管部门", "配备专职或者兼职农业环境监察员，具体履行农业环境监督管理职责", .duty⟩
theorem rule_5daa6db1bd0f_9 (e : Evidence) :
    review check_5daa6db1bd0f_9 e = finding check_5daa6db1bd0f_9.role true ↔ e.sameCase = true ∧
    e.identity check_5daa6db1bd0f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5daa6db1bd0f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5daa6db1bd0f_9.office check_5daa6db1bd0f_9.remit = .yes :=
  seen_iff check_5daa6db1bd0f_9 e
example : tests check_5daa6db1bd0f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十条（节选）　县（市、区）、乡（镇）人民政府应当组织开展农村公路的绿化工作。
机构身份与应办事项记录
-/
def check_d68e3d3cfcfe_30 : Rule :=
  ⟨"县（市、区）、乡（镇）人民政府", "组织开展农村公路的绿化工作", .duty⟩
theorem rule_d68e3d3cfcfe_30 (e : Evidence) :
    review check_d68e3d3cfcfe_30 e = finding check_d68e3d3cfcfe_30.role true ↔ e.sameCase = true ∧
    e.identity check_d68e3d3cfcfe_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d68e3d3cfcfe_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d68e3d3cfcfe_30.office check_d68e3d3cfcfe_30.remit = .yes :=
  seen_iff check_d68e3d3cfcfe_30 e
example : tests check_d68e3d3cfcfe_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第三十四条（节选）　县级以上人民政府交通运输、财政、审计等部门应当按照各自的职责，加强对农村公路规划、建设、养护和管理资金分配、拨付和使用情况的监督检查。
机构身份与应办事项记录
-/
def check_d68e3d3cfcfe_34 : Rule :=
  ⟨"县级以上人民政府交通运输、财政、审计等部门", "按照各自的职责，加强对农村公路规划、建设、养护和管理资金分配、拨付和使用情况的监督检查", .duty⟩
theorem rule_d68e3d3cfcfe_34 (e : Evidence) :
    review check_d68e3d3cfcfe_34 e = finding check_d68e3d3cfcfe_34.role true ↔ e.sameCase = true ∧
    e.identity check_d68e3d3cfcfe_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d68e3d3cfcfe_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d68e3d3cfcfe_34.office check_d68e3d3cfcfe_34.remit = .yes :=
  seen_iff check_d68e3d3cfcfe_34 e
example : tests check_d68e3d3cfcfe_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十一条（节选）　住房城乡建设、市场监管、城市管理等部门应当依法加强对学校及其周边建设和生产经营活动的监督管理，依法查处危害学校安全的行为。
机构身份与应办事项记录
-/
def check_97b28c9ae061_21 : Rule :=
  ⟨"住房城乡建设、市场监管、城市管理等部门", "依法加强对学校及其周边建设和生产经营活动的监督管理，依法查处危害学校安全的行为", .duty⟩
theorem rule_97b28c9ae061_21 (e : Evidence) :
    review check_97b28c9ae061_21 e = finding check_97b28c9ae061_21.role true ↔ e.sameCase = true ∧
    e.identity check_97b28c9ae061_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97b28c9ae061_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97b28c9ae061_21.office check_97b28c9ae061_21.remit = .yes :=
  seen_iff check_97b28c9ae061_21 e
example : tests check_97b28c9ae061_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十三条（节选）　劳动保障行政部门及其社会保险经办机构、地方税务机关和财政部门应当加强社会保险费征缴管理信息系统的建设，建立征缴信息互联网络和信息共享制度，免费为缴费单位和缴费个人提供信息服务。
机构身份与应办事项记录
-/
def check_86cf78450574_23 : Rule :=
  ⟨"劳动保障行政部门及其社会保险经办机构、地方税务机关和财政部门", "加强社会保险费征缴管理信息系统的建设，建立征缴信息互联网络和信息共享制度，免费为缴费单位和缴费个人提供信息服务", .duty⟩
theorem rule_86cf78450574_23 (e : Evidence) :
    review check_86cf78450574_23 e = finding check_86cf78450574_23.role true ↔ e.sameCase = true ∧
    e.identity check_86cf78450574_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_86cf78450574_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_86cf78450574_23.office check_86cf78450574_23.remit = .yes :=
  seen_iff check_86cf78450574_23 e
example : tests check_86cf78450574_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第四条（节选）　省人民政府应当加强对纳西族东巴文化保护工作的领导，并按照有关规定给予支持。
机构身份与应办事项记录
-/
def check_74fbb3b67dc7_4 : Rule :=
  ⟨"省人民政府", "加强对纳西族东巴文化保护工作的领导，并按照有关规定给予支持", .duty⟩
theorem rule_74fbb3b67dc7_4 (e : Evidence) :
    review check_74fbb3b67dc7_4 e = finding check_74fbb3b67dc7_4.role true ↔ e.sameCase = true ∧
    e.identity check_74fbb3b67dc7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_74fbb3b67dc7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_74fbb3b67dc7_4.office check_74fbb3b67dc7_4.remit = .yes :=
  seen_iff check_74fbb3b67dc7_4 e
example : tests check_74fbb3b67dc7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

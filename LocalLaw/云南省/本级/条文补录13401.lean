import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第二十一条（节选）　各级人民政府应当以乡村优势特色资源为依托，支持、促进农村一二三产业融合发展，鼓励和支持发展壮大农村集体经济组织，建立健全便捷高效的农业社会化服务体系，开展多种形式适度规模经营，扶持农民专业合作社、家庭农场、农业企业等新型农业经营主体，健全新型农业经营主体带动农户增收的扶持政策，引导小农户与新型农业经营主体之间建立紧密的利益联结机制。
机构身份与应办事项记录
-/
def check_c42008274b45_21 : Rule :=
  ⟨"各级人民政府", "以乡村优势特色资源为依托，支持、促进农村一二三产业融合发展，鼓励和支持发展壮大农村集体经济组织，建立健全便捷高效的农业社会化服务体系，开展多种形式适度规模经营，扶持农民专业合作社、家庭农场、农业企业等新型农业经营主体，健全新型农业经营主体带动农户增收的扶持政策，引导小农户与新型农业经营主体之间建立紧密的利益联结机制", .duty⟩
theorem rule_c42008274b45_21 (e : Evidence) :
    review check_c42008274b45_21 e = finding check_c42008274b45_21.role true ↔ e.sameCase = true ∧
    e.identity check_c42008274b45_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c42008274b45_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c42008274b45_21.office check_c42008274b45_21.remit = .yes :=
  seen_iff check_c42008274b45_21 e
example : tests check_c42008274b45_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第六十一条（节选）　各地区、各部门应当深入开展法治宣传教育，提高国家机关工作人员依法履职的能力，落实“谁执法谁普法”的普法工作责任制，引导市场主体合法经营、依法维护自身合法权益，不断增强全社会的法治意识，为营造法治化营商环境提供基础性支撑。
机构身份与应办事项记录
-/
def check_dbcf27b4b922_61 : Rule :=
  ⟨"各地区、各部门", "深入开展法治宣传教育，提高国家机关工作人员依法履职的能力，落实“谁执法谁普法”的普法工作责任制，引导市场主体合法经营、依法维护自身合法权益，不断增强全社会的法治意识，为营造法治化营商环境提供基础性支撑", .duty⟩
theorem rule_dbcf27b4b922_61 (e : Evidence) :
    review check_dbcf27b4b922_61 e = finding check_dbcf27b4b922_61.role true ↔ e.sameCase = true ∧
    e.identity check_dbcf27b4b922_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbcf27b4b922_61.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbcf27b4b922_61.office check_dbcf27b4b922_61.remit = .yes :=
  seen_iff check_dbcf27b4b922_61 e
example : tests check_dbcf27b4b922_61 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处负责综合文化服务中心（文化站）和其他公共文化设施的日常管理，丰富公共文化产品供给，组织开展群众性文化体育活动，配合有关部门做好公共文化服务工作。
机构身份与职责记录
-/
def check_e2cb45fe740c_7 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "综合文化服务中心（文化站）和其他公共文化设施的日常管理，丰富公共文化产品供给，组织开展群众性文化体育活动，配合有关部门做好公共文化服务工作", .responsible⟩
theorem rule_e2cb45fe740c_7 (e : Evidence) :
    review check_e2cb45fe740c_7 e = finding check_e2cb45fe740c_7.role true ↔ e.sameCase = true ∧
    e.identity check_e2cb45fe740c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e2cb45fe740c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e2cb45fe740c_7.office check_e2cb45fe740c_7.remit = .yes :=
  seen_iff check_e2cb45fe740c_7 e
example : tests check_e2cb45fe740c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十五条（节选）　省人民政府口岸主管部门负责推进中国（云南）国际贸易“单一窗口”建设，建立跨部门的综合服务管理平台，并对运行情况进行绩效评估。
机构身份与职责记录
-/
def check_0d599cdc0152_35 : Rule :=
  ⟨"省人民政府口岸主管部门", "推进中国（云南）国际贸易“单一窗口”建设，建立跨部门的综合服务管理平台，并对运行情况进行绩效评估", .responsible⟩
theorem rule_0d599cdc0152_35 (e : Evidence) :
    review check_0d599cdc0152_35 e = finding check_0d599cdc0152_35.role true ↔ e.sameCase = true ∧
    e.identity check_0d599cdc0152_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d599cdc0152_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d599cdc0152_35.office check_0d599cdc0152_35.remit = .yes :=
  seen_iff check_0d599cdc0152_35 e
example : tests check_0d599cdc0152_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十六条（节选）　村（居）民委员会可以依托城乡社区公共服务设施，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务。
机构身份与可选事项记录
-/
def check_d0a85bb772f3_26 : Rule :=
  ⟨"村（居）民委员会", "依托城乡社区公共服务设施，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构组织面向居民、村民的家庭教育知识宣传，为未成年人的父母或者其他监护人提供家庭教育指导服务", .permission⟩
theorem rule_d0a85bb772f3_26 (e : Evidence) :
    review check_d0a85bb772f3_26 e = finding check_d0a85bb772f3_26.role true ↔ e.sameCase = true ∧
    e.identity check_d0a85bb772f3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0a85bb772f3_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0a85bb772f3_26.office check_d0a85bb772f3_26.remit = .yes :=
  seen_iff check_d0a85bb772f3_26 e
example : tests check_d0a85bb772f3_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十五条（节选）　教育行政部门、妇女联合会应当为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育提供服务，引导其积极关注未成年人身心健康状况、加强亲情关爱。
机构身份与应办事项记录
-/
def check_d0a85bb772f3_35 : Rule :=
  ⟨"教育行政部门、妇女联合会", "为留守未成年人和困境未成年人的父母或者其他监护人实施家庭教育提供服务，引导其积极关注未成年人身心健康状况、加强亲情关爱", .duty⟩
theorem rule_d0a85bb772f3_35 (e : Evidence) :
    review check_d0a85bb772f3_35 e = finding check_d0a85bb772f3_35.role true ↔ e.sameCase = true ∧
    e.identity check_d0a85bb772f3_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0a85bb772f3_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0a85bb772f3_35.office check_d0a85bb772f3_35.remit = .yes :=
  seen_iff check_d0a85bb772f3_35 e
example : tests check_d0a85bb772f3_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc9fc81b69
原文节选
第四条（节选）　县级以上地方总工会负责组织、指导、协调和实施本行政区域内的工会劳动法律监督。
机构身份与职责记录
-/
def check_b1b055269ebd_4 : Rule :=
  ⟨"县级以上地方总工会", "组织、指导、协调和实施本行政区域内的工会劳动法律监督", .responsible⟩
theorem rule_b1b055269ebd_4 (e : Evidence) :
    review check_b1b055269ebd_4 e = finding check_b1b055269ebd_4.role true ↔ e.sameCase = true ∧
    e.identity check_b1b055269ebd_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b1b055269ebd_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b1b055269ebd_4.office check_b1b055269ebd_4.remit = .yes :=
  seen_iff check_b1b055269ebd_4 e
example : tests check_b1b055269ebd_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第三十三条（节选）　玉溪市、有关县级人民政府及其住房城乡建设主管部门负责编制城镇污水治理专项规划，统筹城镇污水处理设施及配套管网建设和运行维护，实施雨污分流改造，实现城镇污水收集和处理全覆盖。
机构身份与职责记录
-/
def check_825220ef7a38_33 : Rule :=
  ⟨"玉溪市、有关县级人民政府及其住房城乡建设主管部门", "编制城镇污水治理专项规划，统筹城镇污水处理设施及配套管网建设和运行维护，实施雨污分流改造，实现城镇污水收集和处理全覆盖", .responsible⟩
theorem rule_825220ef7a38_33 (e : Evidence) :
    review check_825220ef7a38_33 e = finding check_825220ef7a38_33.role true ↔ e.sameCase = true ∧
    e.identity check_825220ef7a38_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_825220ef7a38_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_825220ef7a38_33.office check_825220ef7a38_33.remit = .yes :=
  seen_iff check_825220ef7a38_33 e
example : tests check_825220ef7a38_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《云南省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46b4a3836f3a
原文节选
第三条（节选）　州（市）、县（市）人民政府可以根据城乡规划法律、法规制定违法建筑的具体认定标准，向社会公布，并报上一级人民政府备案。
机构身份与可选事项记录
-/
def check_4ed51133e6c5_3 : Rule :=
  ⟨"州（市）、县（市）人民政府", "根据城乡规划法律、法规制定违法建筑的具体认定标准，向社会公布，并报上一级人民政府备案", .permission⟩
theorem rule_4ed51133e6c5_3 (e : Evidence) :
    review check_4ed51133e6c5_3 e = finding check_4ed51133e6c5_3.role true ↔ e.sameCase = true ∧
    e.identity check_4ed51133e6c5_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ed51133e6c5_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ed51133e6c5_3.office check_4ed51133e6c5_3.remit = .yes :=
  seen_iff check_4ed51133e6c5_3 e
example : tests check_4ed51133e6c5_3 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

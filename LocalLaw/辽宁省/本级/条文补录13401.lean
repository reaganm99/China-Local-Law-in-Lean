import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十四条（节选）　省、市、县人民政府应当加快推进社会信用体系建设，加强信用信息公开和共享，依法依规运用信用激励和约束手段，构建政府、社会共同参与的跨地区、跨部门、跨领域的守信联合激励和失信联合惩戒机制，促进市场主体依法诚信经营，维护市场正常秩序。
机构身份与应办事项记录
-/
def check_40647c718fb4_54 : Rule :=
  ⟨"省、市、县人民政府", "加快推进社会信用体系建设，加强信用信息公开和共享，依法依规运用信用激励和约束手段，构建政府、社会共同参与的跨地区、跨部门、跨领域的守信联合激励和失信联合惩戒机制，促进市场主体依法诚信经营，维护市场正常秩序", .duty⟩
theorem rule_40647c718fb4_54 (e : Evidence) :
    review check_40647c718fb4_54 e = finding check_40647c718fb4_54.role true ↔ e.sameCase = true ∧
    e.identity check_40647c718fb4_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_40647c718fb4_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_40647c718fb4_54.office check_40647c718fb4_54.remit = .yes :=
  seen_iff check_40647c718fb4_54 e
example : tests check_40647c718fb4_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第二十八条（节选）　省、市、县体育行政部门应当鼓励并支持体育类社团组织，宣传健身知识，对全民健身活动给予指导，扶持体育类社团组织的发展，促进体育健身活动与教育、文化、旅游、娱乐、休闲等各类活动的结合，推行科学、文明、健康的健身活动。
机构身份与应办事项记录
-/
def check_8524f5f043c9_28 : Rule :=
  ⟨"省、市、县体育行政部门", "鼓励并支持体育类社团组织，宣传健身知识，对全民健身活动给予指导，扶持体育类社团组织的发展，促进体育健身活动与教育、文化、旅游、娱乐、休闲等各类活动的结合，推行科学、文明、健康的健身活动", .duty⟩
theorem rule_8524f5f043c9_28 (e : Evidence) :
    review check_8524f5f043c9_28 e = finding check_8524f5f043c9_28.role true ↔ e.sameCase = true ∧
    e.identity check_8524f5f043c9_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8524f5f043c9_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8524f5f043c9_28.office check_8524f5f043c9_28.remit = .yes :=
  seen_iff check_8524f5f043c9_28 e
example : tests check_8524f5f043c9_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128641e392311
原文节选
第二十七条（节选）　各级工会组织、企业职工代表大会有权对缴纳失业保险费和发放失业保险金情况进行监督。
机构身份与权利行使记录
-/
def check_3aadb7c6210c_27 : Rule :=
  ⟨"各级工会组织、企业职工代表大会", "对缴纳失业保险费和发放失业保险金情况进行监督", .entitlement⟩
theorem rule_3aadb7c6210c_27 (e : Evidence) :
    review check_3aadb7c6210c_27 e = finding check_3aadb7c6210c_27.role true ↔ e.sameCase = true ∧
    e.identity check_3aadb7c6210c_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3aadb7c6210c_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3aadb7c6210c_27.office check_3aadb7c6210c_27.remit = .yes :=
  seen_iff check_3aadb7c6210c_27 e
example : tests check_3aadb7c6210c_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十条（节选）　国有农场、林场、牧场、渔场设立的农业技术推广机构负责本场的农业技术推广工作，同时应做好对农民的技术推广示范。
机构身份与职责记录
-/
def check_32defba479e6_10 : Rule :=
  ⟨"国有农场、林场、牧场、渔场设立的农业技术推广机构", "本场的农业技术推广工作，同时应做好对农民的技术推广示范", .responsible⟩
theorem rule_32defba479e6_10 (e : Evidence) :
    review check_32defba479e6_10 e = finding check_32defba479e6_10.role true ↔ e.sameCase = true ∧
    e.identity check_32defba479e6_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_32defba479e6_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_32defba479e6_10.office check_32defba479e6_10.remit = .yes :=
  seen_iff check_32defba479e6_10 e
example : tests check_32defba479e6_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

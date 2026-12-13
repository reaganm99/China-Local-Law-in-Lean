import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十七条（节选）　财政经济委员会负责对政府“四本预算”的预审查，有关专门委员会负责对对口部门预算草案的预审查，市人民代表大会代表参与财政支出政策和预算项目的事前绩效评估，相关意见建议及时反馈市人民政府有关部门研究吸纳。
机构身份与职责记录
-/
def check_c1a93b6a9d2c_17 : Rule :=
  ⟨"财政经济委员会", "对政府“四本预算”的预审查，有关专门委员会负责对对口部门预算草案的预审查，市人民代表大会代表参与财政支出政策和预算项目的事前绩效评估，相关意见建议及时反馈市人民政府有关部门研究吸纳", .responsible⟩
theorem rule_c1a93b6a9d2c_17 (e : Evidence) :
    review check_c1a93b6a9d2c_17 e = finding check_c1a93b6a9d2c_17.role true ↔ e.sameCase = true ∧
    e.identity check_c1a93b6a9d2c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c1a93b6a9d2c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c1a93b6a9d2c_17.office check_c1a93b6a9d2c_17.remit = .yes :=
  seen_iff check_c1a93b6a9d2c_17 e
example : tests check_c1a93b6a9d2c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第六条（节选）　市、区中小企业工作主管部门负责组织实施中小企业发展的规划、计划，对中小企业工作进行综合协调、督促、指导和服务，建立健全中小企业公共服务体系，建立、完善中小企业公共服务平台，开展中小企业发展环境评估和促进中小企业发展政策实施效果评价，引导市场化服务机构、行业协会、商会等参与促进中小企业发展工作。
机构身份与职责记录
-/
def check_6c2c6488da41_6 : Rule :=
  ⟨"市、区中小企业工作主管部门", "组织实施中小企业发展的规划、计划，对中小企业工作进行综合协调、督促、指导和服务，建立健全中小企业公共服务体系，建立、完善中小企业公共服务平台，开展中小企业发展环境评估和促进中小企业发展政策实施效果评价，引导市场化服务机构、行业协会、商会等参与促进中小企业发展工作", .responsible⟩
theorem rule_6c2c6488da41_6 (e : Evidence) :
    review check_6c2c6488da41_6 e = finding check_6c2c6488da41_6.role true ↔ e.sameCase = true ∧
    e.identity check_6c2c6488da41_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6c2c6488da41_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6c2c6488da41_6.office check_6c2c6488da41_6.remit = .yes :=
  seen_iff check_6c2c6488da41_6 e
example : tests check_6c2c6488da41_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第十六条（节选）　换届选举工作指导机构负责对提名的候选人进行资格审查。
机构身份与职责记录
-/
def check_d951e40849cc_16 : Rule :=
  ⟨"换届选举工作指导机构", "对提名的候选人进行资格审查", .responsible⟩
theorem rule_d951e40849cc_16 (e : Evidence) :
    review check_d951e40849cc_16 e = finding check_d951e40849cc_16.role true ↔ e.sameCase = true ∧
    e.identity check_d951e40849cc_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d951e40849cc_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d951e40849cc_16.office check_d951e40849cc_16.remit = .yes :=
  seen_iff check_d951e40849cc_16 e
example : tests check_d951e40849cc_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第十五条（节选）　换届选举工作指导机构负责对提名的候选人进行资格审查。
机构身份与职责记录
-/
def check_7a1c3c943ebe_15 : Rule :=
  ⟨"换届选举工作指导机构", "对提名的候选人进行资格审查", .responsible⟩
theorem rule_7a1c3c943ebe_15 (e : Evidence) :
    review check_7a1c3c943ebe_15 e = finding check_7a1c3c943ebe_15.role true ↔ e.sameCase = true ∧
    e.identity check_7a1c3c943ebe_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a1c3c943ebe_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a1c3c943ebe_15.office check_7a1c3c943ebe_15.remit = .yes :=
  seen_iff check_7a1c3c943ebe_15 e
example : tests check_7a1c3c943ebe_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第六条（节选）　市住房城乡建设部门负责本市房屋建筑使用安全的监督管理，研究制定房屋建筑使用安全政策和标准，对房屋安全鉴定机构进行监督管理。
机构身份与职责记录
-/
def check_0358d2cfdd3e_6 : Rule :=
  ⟨"市住房城乡建设部门", "本市房屋建筑使用安全的监督管理，研究制定房屋建筑使用安全政策和标准，对房屋安全鉴定机构进行监督管理", .responsible⟩
theorem rule_0358d2cfdd3e_6 (e : Evidence) :
    review check_0358d2cfdd3e_6 e = finding check_0358d2cfdd3e_6.role true ↔ e.sameCase = true ∧
    e.identity check_0358d2cfdd3e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0358d2cfdd3e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0358d2cfdd3e_6.office check_0358d2cfdd3e_6.remit = .yes :=
  seen_iff check_0358d2cfdd3e_6 e
example : tests check_0358d2cfdd3e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第十五条（节选）　执法部门应当将违反本规定的行为记入本市信用信息系统。
机构身份与应办事项记录
-/
def check_55e51e2ce587_15 : Rule :=
  ⟨"执法部门", "将违反本规定的行为记入本市信用信息系统", .duty⟩
theorem rule_55e51e2ce587_15 (e : Evidence) :
    review check_55e51e2ce587_15 e = finding check_55e51e2ce587_15.role true ↔ e.sameCase = true ∧
    e.identity check_55e51e2ce587_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55e51e2ce587_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55e51e2ce587_15.office check_55e51e2ce587_15.remit = .yes :=
  seen_iff check_55e51e2ce587_15 e
example : tests check_55e51e2ce587_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第三十七条（节选）　市、区民政部门负责指导或者协助捐赠单位和个人精准对接需求，并督促、监督慈善组织等及时、准确、详细公示捐赠物资接收、使用情况，主动接受社会监督。
机构身份与职责记录
-/
def check_d0d3c410d074_37 : Rule :=
  ⟨"市、区民政部门", "指导或者协助捐赠单位和个人精准对接需求，并督促、监督慈善组织等及时、准确、详细公示捐赠物资接收、使用情况，主动接受社会监督", .responsible⟩
theorem rule_d0d3c410d074_37 (e : Evidence) :
    review check_d0d3c410d074_37 e = finding check_d0d3c410d074_37.role true ↔ e.sameCase = true ∧
    e.identity check_d0d3c410d074_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d0d3c410d074_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d0d3c410d074_37.office check_d0d3c410d074_37.remit = .yes :=
  seen_iff check_d0d3c410d074_37 e
example : tests check_d0d3c410d074_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

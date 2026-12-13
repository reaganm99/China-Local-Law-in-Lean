import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十条（节选）　负有知识产权管理职责的部门应当建立健全知识产权公共服务体系，制定和发布公共服务清单和流程，提供知识产权政策咨询、维权援助、信息共享等一站式公共服务。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_30 : Rule :=
  ⟨"负有知识产权管理职责的部门", "建立健全知识产权公共服务体系，制定和发布公共服务清单和流程，提供知识产权政策咨询、维权援助、信息共享等一站式公共服务", .duty⟩
theorem rule_ce6ed26cd901_30 (e : Evidence) :
    review check_ce6ed26cd901_30 e = finding check_ce6ed26cd901_30.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_30.office check_ce6ed26cd901_30.remit = .yes :=
  seen_iff check_ce6ed26cd901_30 e
example : tests check_ce6ed26cd901_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十一条（节选）　负有知识产权管理职责的部门应当采取措施，支持知识产权代理、运营、评估、法律服务等服务机构发展。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_31 : Rule :=
  ⟨"负有知识产权管理职责的部门", "采取措施，支持知识产权代理、运营、评估、法律服务等服务机构发展", .duty⟩
theorem rule_ce6ed26cd901_31 (e : Evidence) :
    review check_ce6ed26cd901_31 e = finding check_ce6ed26cd901_31.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_31.office check_ce6ed26cd901_31.remit = .yes :=
  seen_iff check_ce6ed26cd901_31 e
example : tests check_ce6ed26cd901_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十三条（节选）　知识产权行业组织应当严格行业自律，按照章程规定，制定行业自律规范和惩戒规则，加强业务培训和职业道德、职业纪律教育，组织引导知识产权服务机构和从业人员依法规范从业，提高服务水平。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_33 : Rule :=
  ⟨"知识产权行业组织", "严格行业自律，按照章程规定，制定行业自律规范和惩戒规则，加强业务培训和职业道德、职业纪律教育，组织引导知识产权服务机构和从业人员依法规范从业，提高服务水平", .duty⟩
theorem rule_ce6ed26cd901_33 (e : Evidence) :
    review check_ce6ed26cd901_33 e = finding check_ce6ed26cd901_33.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_33.office check_ce6ed26cd901_33.remit = .yes :=
  seen_iff check_ce6ed26cd901_33 e
example : tests check_ce6ed26cd901_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
原文节选
第三十五条（节选）　负有知识产权管理职责的部门应当会同有关部门引导企业、高等学校、科研机构建立健全知识产权管理制度，落实知识产权管理规范，明确知识产权管理人员。
机构身份与应办事项记录
-/
def check_ce6ed26cd901_35 : Rule :=
  ⟨"负有知识产权管理职责的部门", "会同有关部门引导企业、高等学校、科研机构建立健全知识产权管理制度，落实知识产权管理规范，明确知识产权管理人员", .duty⟩
theorem rule_ce6ed26cd901_35 (e : Evidence) :
    review check_ce6ed26cd901_35 e = finding check_ce6ed26cd901_35.role true ↔ e.sameCase = true ∧
    e.identity check_ce6ed26cd901_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ce6ed26cd901_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ce6ed26cd901_35.office check_ce6ed26cd901_35.remit = .yes :=
  seen_iff check_ce6ed26cd901_35 e
example : tests check_ce6ed26cd901_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第七条（节选）　各级人民政府应当采取措施，加强矿产资源的保护，依法维护本行政区域内的矿业秩序，保护探矿权、采矿权不受侵犯，保障勘查作业区和矿区的正常生产秩序和工作秩序。
机构身份与应办事项记录
-/
def check_965f39e06827_7 : Rule :=
  ⟨"各级人民政府", "采取措施，加强矿产资源的保护，依法维护本行政区域内的矿业秩序，保护探矿权、采矿权不受侵犯，保障勘查作业区和矿区的正常生产秩序和工作秩序", .duty⟩
theorem rule_965f39e06827_7 (e : Evidence) :
    review check_965f39e06827_7 e = finding check_965f39e06827_7.role true ↔ e.sameCase = true ∧
    e.identity check_965f39e06827_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_965f39e06827_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_965f39e06827_7.office check_965f39e06827_7.remit = .yes :=
  seen_iff check_965f39e06827_7 e
example : tests check_965f39e06827_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第八条（节选）　县级以上地质矿产主管部门负责本行政区域内矿产资源勘查、开采的监督管理工作，有关主管部门协助同级地质矿产主管部门做好矿产资源勘查、开采的监督管理工作。
机构身份与职责记录
-/
def check_965f39e06827_8 : Rule :=
  ⟨"县级以上地质矿产主管部门", "本行政区域内矿产资源勘查、开采的监督管理工作，有关主管部门协助同级地质矿产主管部门做好矿产资源勘查、开采的监督管理工作", .responsible⟩
theorem rule_965f39e06827_8 (e : Evidence) :
    review check_965f39e06827_8 e = finding check_965f39e06827_8.role true ↔ e.sameCase = true ∧
    e.identity check_965f39e06827_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_965f39e06827_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_965f39e06827_8.office check_965f39e06827_8.remit = .yes :=
  seen_iff check_965f39e06827_8 e
example : tests check_965f39e06827_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十三条（节选）　地质矿产主管部门应当自收到申请之日起40日内，作出准予登记或者不予登记的决定，并书面通知采矿权申请人。
机构身份与应办事项记录
-/
def check_965f39e06827_23 : Rule :=
  ⟨"地质矿产主管部门", "自收到申请之日起40日内，作出准予登记或者不予登记的决定，并书面通知采矿权申请人", .duty⟩
theorem rule_965f39e06827_23 (e : Evidence) :
    review check_965f39e06827_23 e = finding check_965f39e06827_23.role true ↔ e.sameCase = true ∧
    e.identity check_965f39e06827_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_965f39e06827_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_965f39e06827_23.office check_965f39e06827_23.remit = .yes :=
  seen_iff check_965f39e06827_23 e
example : tests check_965f39e06827_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5ad28a72cab
原文节选
第二十五条（节选）　有关县级人民政府应当自收到通知之日起90日内，对矿区范围予以公告，并可根据采矿权人的申请，组织埋设界桩或者设置地面标志。
机构身份与应办事项记录
-/
def check_965f39e06827_25 : Rule :=
  ⟨"有关县级人民政府", "自收到通知之日起90日内，对矿区范围予以公告，并可根据采矿权人的申请，组织埋设界桩或者设置地面标志", .duty⟩
theorem rule_965f39e06827_25 (e : Evidence) :
    review check_965f39e06827_25 e = finding check_965f39e06827_25.role true ↔ e.sameCase = true ∧
    e.identity check_965f39e06827_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_965f39e06827_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_965f39e06827_25.office check_965f39e06827_25.remit = .yes :=
  seen_iff check_965f39e06827_25 e
example : tests check_965f39e06827_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障行政部门应当公开社会保障卡经办业务的办理指南、服务网点等信息，完善基层服务网点，多渠道提供申领、挂失、补换、注销等服务。
机构身份与应办事项记录
-/
def check_65ff37285e87_6 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "公开社会保障卡经办业务的办理指南、服务网点等信息，完善基层服务网点，多渠道提供申领、挂失、补换、注销等服务", .duty⟩
theorem rule_65ff37285e87_6 (e : Evidence) :
    review check_65ff37285e87_6 e = finding check_65ff37285e87_6.role true ↔ e.sameCase = true ∧
    e.identity check_65ff37285e87_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65ff37285e87_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65ff37285e87_6.office check_65ff37285e87_6.remit = .yes :=
  seen_iff check_65ff37285e87_6 e
example : tests check_65ff37285e87_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第七条（节选）　设区的市人民政府人力资源社会保障行政部门可以会同有关部门结合实际创新应用场景、拓展应用场所，制定本行政区域一卡通应用补充目录，报自治区人民政府人力资源社会保障行政部门备案。
机构身份与可选事项记录
-/
def check_65ff37285e87_7 : Rule :=
  ⟨"设区的市人民政府人力资源社会保障行政部门", "会同有关部门结合实际创新应用场景、拓展应用场所，制定本行政区域一卡通应用补充目录，报自治区人民政府人力资源社会保障行政部门备案", .permission⟩
theorem rule_65ff37285e87_7 (e : Evidence) :
    review check_65ff37285e87_7 e = finding check_65ff37285e87_7.role true ↔ e.sameCase = true ∧
    e.identity check_65ff37285e87_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65ff37285e87_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65ff37285e87_7.office check_65ff37285e87_7.remit = .yes :=
  seen_iff check_65ff37285e87_7 e
example : tests check_65ff37285e87_7 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十三条（节选）　县级以上人民政府人力资源社会保障行政部门应当会同有关部门加强对合作金融机构一卡通有关工作的规范管理。
机构身份与应办事项记录
-/
def check_65ff37285e87_13 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "会同有关部门加强对合作金融机构一卡通有关工作的规范管理", .duty⟩
theorem rule_65ff37285e87_13 (e : Evidence) :
    review check_65ff37285e87_13 e = finding check_65ff37285e87_13.role true ↔ e.sameCase = true ∧
    e.identity check_65ff37285e87_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65ff37285e87_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65ff37285e87_13.office check_65ff37285e87_13.remit = .yes :=
  seen_iff check_65ff37285e87_13 e
example : tests check_65ff37285e87_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第十八条（节选）　国家机关、人民团体、企业事业单位、社会组织应当依法为一卡通平台的建立与应用提供信息系统对接和业务数据支持。
机构身份与应办事项记录
-/
def check_65ff37285e87_18 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位、社会组织", "依法为一卡通平台的建立与应用提供信息系统对接和业务数据支持", .duty⟩
theorem rule_65ff37285e87_18 (e : Evidence) :
    review check_65ff37285e87_18 e = finding check_65ff37285e87_18.role true ↔ e.sameCase = true ∧
    e.identity check_65ff37285e87_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65ff37285e87_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65ff37285e87_18.office check_65ff37285e87_18.remit = .yes :=
  seen_iff check_65ff37285e87_18 e
example : tests check_65ff37285e87_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd0199933e54721edf
原文节选
第二十条（节选）　县级以上人民政府人力资源社会保障行政部门应当会同有关部门通过新闻媒体等多种渠道，对一卡通有关政策措施、应用场景和使用方式等开展宣传，引导持卡人和相关单位积极、规范、安全使用社会保障卡，营造良好用卡环境。
机构身份与应办事项记录
-/
def check_65ff37285e87_20 : Rule :=
  ⟨"县级以上人民政府人力资源社会保障行政部门", "会同有关部门通过新闻媒体等多种渠道，对一卡通有关政策措施、应用场景和使用方式等开展宣传，引导持卡人和相关单位积极、规范、安全使用社会保障卡，营造良好用卡环境", .duty⟩
theorem rule_65ff37285e87_20 (e : Evidence) :
    review check_65ff37285e87_20 e = finding check_65ff37285e87_20.role true ↔ e.sameCase = true ∧
    e.identity check_65ff37285e87_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_65ff37285e87_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_65ff37285e87_20.office check_65ff37285e87_20.remit = .yes :=
  seen_iff check_65ff37285e87_20 e
example : tests check_65ff37285e87_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第五条（节选）　县级以上人民政府应当将社会信用体系建设纳入国民经济和社会发展规划以及政府目标责任制考核体系，建立健全协调推进机制，并将社会信用体系建设所需工作经费列入本级预算，统筹推进本行政区域社会信用体系建设。
机构身份与应办事项记录
-/
def check_c7b050c547da_5 : Rule :=
  ⟨"县级以上人民政府", "将社会信用体系建设纳入国民经济和社会发展规划以及政府目标责任制考核体系，建立健全协调推进机制，并将社会信用体系建设所需工作经费列入本级预算，统筹推进本行政区域社会信用体系建设", .duty⟩
theorem rule_c7b050c547da_5 (e : Evidence) :
    review check_c7b050c547da_5 e = finding check_c7b050c547da_5.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_5.office check_c7b050c547da_5.remit = .yes :=
  seen_iff check_c7b050c547da_5 e
example : tests check_c7b050c547da_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六条（节选）　县级以上人民政府发展改革部门负责本行政区域社会信用体系建设综合协调和监督管理工作。
机构身份与职责记录
-/
def check_c7b050c547da_6 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "本行政区域社会信用体系建设综合协调和监督管理工作", .responsible⟩
theorem rule_c7b050c547da_6 (e : Evidence) :
    review check_c7b050c547da_6 e = finding check_c7b050c547da_6.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_6.office check_c7b050c547da_6.remit = .yes :=
  seen_iff check_c7b050c547da_6 e
example : tests check_c7b050c547da_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第八条（节选）　信用服务机构、金融机构、行业协会商会以及其他企业事业单位应当加强自身信用管理，遵守法律、法规、行业规约和职业道德准则，参与社会信用体系建设，承担社会责任。
机构身份与应办事项记录
-/
def check_c7b050c547da_8 : Rule :=
  ⟨"信用服务机构、金融机构、行业协会商会以及其他企业事业单位", "加强自身信用管理，遵守法律、法规、行业规约和职业道德准则，参与社会信用体系建设，承担社会责任", .duty⟩
theorem rule_c7b050c547da_8 (e : Evidence) :
    review check_c7b050c547da_8 e = finding check_c7b050c547da_8.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_8.office check_c7b050c547da_8.remit = .yes :=
  seen_iff check_c7b050c547da_8 e
example : tests check_c7b050c547da_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十一条（节选）　各级人民政府、有关部门应当加强政务诚信建设，健全权力制约和监督机制，加强政府采购、政府和社会资本合作、招标投标、招商引资、政府债务偿还等重点领域的政务诚信建设。
机构身份与应办事项记录
-/
def check_c7b050c547da_11 : Rule :=
  ⟨"各级人民政府、有关部门", "加强政务诚信建设，健全权力制约和监督机制，加强政府采购、政府和社会资本合作、招标投标、招商引资、政府债务偿还等重点领域的政务诚信建设", .duty⟩
theorem rule_c7b050c547da_11 (e : Evidence) :
    review check_c7b050c547da_11 e = finding check_c7b050c547da_11.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_11.office check_c7b050c547da_11.remit = .yes :=
  seen_iff check_c7b050c547da_11 e
example : tests check_c7b050c547da_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十二条（节选）　县级以上人民政府应当加强生产、流通、消费、金融、税务、工程建设、招标投标、交通运输、养老托育、会展广告、中介服务等重点领域商务诚信建设，引导市场主体增强社会责任感、强化信用自律。
机构身份与应办事项记录
-/
def check_c7b050c547da_12 : Rule :=
  ⟨"县级以上人民政府", "加强生产、流通、消费、金融、税务、工程建设、招标投标、交通运输、养老托育、会展广告、中介服务等重点领域商务诚信建设，引导市场主体增强社会责任感、强化信用自律", .duty⟩
theorem rule_c7b050c547da_12 (e : Evidence) :
    review check_c7b050c547da_12 e = finding check_c7b050c547da_12.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_12.office check_c7b050c547da_12.remit = .yes :=
  seen_iff check_c7b050c547da_12 e
example : tests check_c7b050c547da_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十四条（节选）　司法机关应当依法履行职责，加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，严格公正司法，提高司法公信力，维护社会公平正义。
机构身份与应办事项记录
-/
def check_c7b050c547da_14 : Rule :=
  ⟨"司法机关", "依法履行职责，加强司法公信建设，强化内部监督，完善制约机制，推进司法公开，严格公正司法，提高司法公信力，维护社会公平正义", .duty⟩
theorem rule_c7b050c547da_14 (e : Evidence) :
    review check_c7b050c547da_14 e = finding check_c7b050c547da_14.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_14.office check_c7b050c547da_14.remit = .yes :=
  seen_iff check_c7b050c547da_14 e
example : tests check_c7b050c547da_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第十五条（节选）　县级以上人民政府发展改革部门应当统筹推进诚信教育与诚信文化建设。
机构身份与应办事项记录
-/
def check_c7b050c547da_15 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "统筹推进诚信教育与诚信文化建设", .duty⟩
theorem rule_c7b050c547da_15 (e : Evidence) :
    review check_c7b050c547da_15 e = finding check_c7b050c547da_15.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_15.office check_c7b050c547da_15.remit = .yes :=
  seen_iff check_c7b050c547da_15 e
example : tests check_c7b050c547da_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十二条（节选）　公共信用信息提供单位应当按照公共信用信息目录以及相关标准规范要求记录、存储公共信用信息，及时、准确、完整地向信用信息共享平台提供公共信用信息，并对其合法性、真实性、准确性、完整性负责。
机构身份与应办事项记录
-/
def check_c7b050c547da_22 : Rule :=
  ⟨"公共信用信息提供单位", "按照公共信用信息目录以及相关标准规范要求记录、存储公共信用信息，及时、准确、完整地向信用信息共享平台提供公共信用信息，并对其合法性、真实性、准确性、完整性负责", .duty⟩
theorem rule_c7b050c547da_22 (e : Evidence) :
    review check_c7b050c547da_22 e = finding check_c7b050c547da_22.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_22.office check_c7b050c547da_22.remit = .yes :=
  seen_iff check_c7b050c547da_22 e
example : tests check_c7b050c547da_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第二十五条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织不得超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息。
机构身份与禁止事项记录
-/
def check_c7b050c547da_25 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织", "超出履行职责的范围使用或者擅自公开通过政务共享、依职权查询获得的公共信用信息", .prohibition⟩
theorem rule_c7b050c547da_25 (e : Evidence) :
    review check_c7b050c547da_25 e = finding check_c7b050c547da_25.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_25.office check_c7b050c547da_25.remit = .yes :=
  seen_iff check_c7b050c547da_25 e
example : tests check_c7b050c547da_25 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当积极推行信用承诺制度。
机构身份与应办事项记录
-/
def check_c7b050c547da_33 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "积极推行信用承诺制度", .duty⟩
theorem rule_c7b050c547da_33 (e : Evidence) :
    review check_c7b050c547da_33 e = finding check_c7b050c547da_33.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_33.office check_c7b050c547da_33.remit = .yes :=
  seen_iff check_c7b050c547da_33 e
example : tests check_c7b050c547da_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第三十五条（节选）　县级以上人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织应当综合运用公共信用综合评价和行业信用评价结果，对信用主体实施分级分类监管。
机构身份与应办事项记录
-/
def check_c7b050c547da_35 : Rule :=
  ⟨"县级以上人民政府有关部门以及法律、法规授权的具有管理公共事务职能的组织", "综合运用公共信用综合评价和行业信用评价结果，对信用主体实施分级分类监管", .duty⟩
theorem rule_c7b050c547da_35 (e : Evidence) :
    review check_c7b050c547da_35 e = finding check_c7b050c547da_35.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_35.office check_c7b050c547da_35.remit = .yes :=
  seen_iff check_c7b050c547da_35 e
example : tests check_c7b050c547da_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第四十五条（节选）　制定机关应当对认定标准执行情况定期进行评估并实行动态调整。
机构身份与应办事项记录
-/
def check_c7b050c547da_45 : Rule :=
  ⟨"制定机关", "对认定标准执行情况定期进行评估并实行动态调整", .duty⟩
theorem rule_c7b050c547da_45 (e : Evidence) :
    review check_c7b050c547da_45 e = finding check_c7b050c547da_45.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_45.office check_c7b050c547da_45.remit = .yes :=
  seen_iff check_c7b050c547da_45 e
example : tests check_c7b050c547da_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十三条（节选）　县级以上人民政府发展改革部门应当会同有关部门建立健全信用服务市场监督管理机制，完善信用服务市场监督管理制度。
机构身份与应办事项记录
-/
def check_c7b050c547da_63 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "会同有关部门建立健全信用服务市场监督管理机制，完善信用服务市场监督管理制度", .duty⟩
theorem rule_c7b050c547da_63 (e : Evidence) :
    review check_c7b050c547da_63 e = finding check_c7b050c547da_63.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_63.office check_c7b050c547da_63.remit = .yes :=
  seen_iff check_c7b050c547da_63 e
example : tests check_c7b050c547da_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十四条（节选）　县级以上人民政府发展改革部门应当建立信用服务机构及其从业人员的诚信档案，加强对信用服务机构相关业务活动的监督管理。
机构身份与应办事项记录
-/
def check_c7b050c547da_64 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "建立信用服务机构及其从业人员的诚信档案，加强对信用服务机构相关业务活动的监督管理", .duty⟩
theorem rule_c7b050c547da_64 (e : Evidence) :
    review check_c7b050c547da_64 e = finding check_c7b050c547da_64.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_64.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_64.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_64.office check_c7b050c547da_64.remit = .yes :=
  seen_iff check_c7b050c547da_64 e
example : tests check_c7b050c547da_64 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e9c80e1b63f6
原文节选
第六十八条（节选）　国家机关以及法律、法规授权的具有管理公共事务职能的组织可以通过购买信用服务机构的信用服务，识别信用主体的信用状况。
机构身份与可选事项记录
-/
def check_c7b050c547da_68 : Rule :=
  ⟨"国家机关以及法律、法规授权的具有管理公共事务职能的组织", "通过购买信用服务机构的信用服务，识别信用主体的信用状况", .permission⟩
theorem rule_c7b050c547da_68 (e : Evidence) :
    review check_c7b050c547da_68 e = finding check_c7b050c547da_68.role true ↔ e.sameCase = true ∧
    e.identity check_c7b050c547da_68.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c7b050c547da_68.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c7b050c547da_68.office check_c7b050c547da_68.remit = .yes :=
  seen_iff check_c7b050c547da_68 e
example : tests check_c7b050c547da_68 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第九条（节选）　各级人民政府、有关部门和单位应当集中组织开展贴近实际、贴近生活、贴近公众的社会科学普及活动。
机构身份与应办事项记录
-/
def check_9bac753f9712_9 : Rule :=
  ⟨"各级人民政府、有关部门和单位", "集中组织开展贴近实际、贴近生活、贴近公众的社会科学普及活动", .duty⟩
theorem rule_9bac753f9712_9 (e : Evidence) :
    review check_9bac753f9712_9 e = finding check_9bac753f9712_9.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_9.office check_9bac753f9712_9.remit = .yes :=
  seen_iff check_9bac753f9712_9 e
example : tests check_9bac753f9712_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十一条（节选）　县级以上人民政府应当将社会科学普及工作纳入国民经济和社会发展规划及年度计划，为开展社会科学普及创造良好的环境和条件。
机构身份与应办事项记录
-/
def check_9bac753f9712_11 : Rule :=
  ⟨"县级以上人民政府", "将社会科学普及工作纳入国民经济和社会发展规划及年度计划，为开展社会科学普及创造良好的环境和条件", .duty⟩
theorem rule_9bac753f9712_11 (e : Evidence) :
    review check_9bac753f9712_11 e = finding check_9bac753f9712_11.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_11.office check_9bac753f9712_11.remit = .yes :=
  seen_iff check_9bac753f9712_11 e
example : tests check_9bac753f9712_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十三条（节选）　县级以上人民政府教育、人力资源和社会保障行政部门应当将社会科学普及作为素质教育的重要内容，组织、指导教育机构和职业培训机构开展社会科学普及活动。
机构身份与应办事项记录
-/
def check_9bac753f9712_13 : Rule :=
  ⟨"县级以上人民政府教育、人力资源和社会保障行政部门", "将社会科学普及作为素质教育的重要内容，组织、指导教育机构和职业培训机构开展社会科学普及活动", .duty⟩
theorem rule_9bac753f9712_13 (e : Evidence) :
    review check_9bac753f9712_13 e = finding check_9bac753f9712_13.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_13.office check_9bac753f9712_13.remit = .yes :=
  seen_iff check_9bac753f9712_13 e
example : tests check_9bac753f9712_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十六条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当结合各自工作对象的特点，组织开展社会科学普及活动。
机构身份与应办事项记录
-/
def check_9bac753f9712_16 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等人民团体", "结合各自工作对象的特点，组织开展社会科学普及活动", .duty⟩
theorem rule_9bac753f9712_16 (e : Evidence) :
    review check_9bac753f9712_16 e = finding check_9bac753f9712_16.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_16.office check_9bac753f9712_16.remit = .yes :=
  seen_iff check_9bac753f9712_16 e
example : tests check_9bac753f9712_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十七条（节选）　社会科学研究机构和社会科学类学会、协会、研究会等社会组织应当发挥自身优势，组织开展社会科学普及研究和活动。
机构身份与应办事项记录
-/
def check_9bac753f9712_17 : Rule :=
  ⟨"社会科学研究机构和社会科学类学会、协会、研究会等社会组织", "发挥自身优势，组织开展社会科学普及研究和活动", .duty⟩
theorem rule_9bac753f9712_17 (e : Evidence) :
    review check_9bac753f9712_17 e = finding check_9bac753f9712_17.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_17.office check_9bac753f9712_17.remit = .yes :=
  seen_iff check_9bac753f9712_17 e
example : tests check_9bac753f9712_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第十九条（节选）　图书出版、发行单位应当将社会科学普及作品纳入出版、发行计划，支持有关专家学者创作、编辑社会科学普及图书、音像制品、电子出版物。
机构身份与应办事项记录
-/
def check_9bac753f9712_19 : Rule :=
  ⟨"图书出版、发行单位", "将社会科学普及作品纳入出版、发行计划，支持有关专家学者创作、编辑社会科学普及图书、音像制品、电子出版物", .duty⟩
theorem rule_9bac753f9712_19 (e : Evidence) :
    review check_9bac753f9712_19 e = finding check_9bac753f9712_19.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_19.office check_9bac753f9712_19.remit = .yes :=
  seen_iff check_9bac753f9712_19 e
example : tests check_9bac753f9712_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十条（节选）　村民委员会、居民委员会应当针对村民、居民的需求，利用当地的教育、科技、文化、卫生计生等资源，开展睦邻友善、尊老爱幼、移风易俗、健康生活、家庭美德、反对邪教、破除封建迷信等内容的社会科学普及活动。
机构身份与应办事项记录
-/
def check_9bac753f9712_20 : Rule :=
  ⟨"村民委员会、居民委员会", "针对村民、居民的需求，利用当地的教育、科技、文化、卫生计生等资源，开展睦邻友善、尊老爱幼、移风易俗、健康生活、家庭美德、反对邪教、破除封建迷信等内容的社会科学普及活动", .duty⟩
theorem rule_9bac753f9712_20 (e : Evidence) :
    review check_9bac753f9712_20 e = finding check_9bac753f9712_20.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_20.office check_9bac753f9712_20.remit = .yes :=
  seen_iff check_9bac753f9712_20 e
example : tests check_9bac753f9712_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十二条（节选）　公共文化场馆管理机构应当积极为其他机构、团体或者个人在公共文化场馆开展社会科学普及工作提供便利条件，并适当减免相关费用。
机构身份与应办事项记录
-/
def check_9bac753f9712_22 : Rule :=
  ⟨"公共文化场馆管理机构", "积极为其他机构、团体或者个人在公共文化场馆开展社会科学普及工作提供便利条件，并适当减免相关费用", .duty⟩
theorem rule_9bac753f9712_22 (e : Evidence) :
    review check_9bac753f9712_22 e = finding check_9bac753f9712_22.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_22.office check_9bac753f9712_22.remit = .yes :=
  seen_iff check_9bac753f9712_22 e
example : tests check_9bac753f9712_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十七条（节选）　县级以上人民政府应当建立社会科学普及场馆，在图书馆、纪念馆、艺术馆、科技馆、博物馆、文化馆、展览馆、体育场馆等场所增设普及社会科学有关设施和内容。
机构身份与应办事项记录
-/
def check_9bac753f9712_27 : Rule :=
  ⟨"县级以上人民政府", "建立社会科学普及场馆，在图书馆、纪念馆、艺术馆、科技馆、博物馆、文化馆、展览馆、体育场馆等场所增设普及社会科学有关设施和内容", .duty⟩
theorem rule_9bac753f9712_27 (e : Evidence) :
    review check_9bac753f9712_27 e = finding check_9bac753f9712_27.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_27.office check_9bac753f9712_27.remit = .yes :=
  seen_iff check_9bac753f9712_27 e
example : tests check_9bac753f9712_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第二十八条（节选）　县级以上人民政府应当利用教育、文化、科技、卫生计生等场馆、设施建设社会科学普及基地。
机构身份与应办事项记录
-/
def check_9bac753f9712_28 : Rule :=
  ⟨"县级以上人民政府", "利用教育、文化、科技、卫生计生等场馆、设施建设社会科学普及基地", .duty⟩
theorem rule_9bac753f9712_28 (e : Evidence) :
    review check_9bac753f9712_28 e = finding check_9bac753f9712_28.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_28.office check_9bac753f9712_28.remit = .yes :=
  seen_iff check_9bac753f9712_28 e
example : tests check_9bac753f9712_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c80776f9c
原文节选
第三十四条（节选）　各级人民政府应当支持公民、法人和其他组织参加社会科学普及志愿服务，并开展相应培训工作。
机构身份与应办事项记录
-/
def check_9bac753f9712_34 : Rule :=
  ⟨"各级人民政府", "支持公民、法人和其他组织参加社会科学普及志愿服务，并开展相应培训工作", .duty⟩
theorem rule_9bac753f9712_34 (e : Evidence) :
    review check_9bac753f9712_34 e = finding check_9bac753f9712_34.role true ↔ e.sameCase = true ∧
    e.identity check_9bac753f9712_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_9bac753f9712_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_9bac753f9712_34.office check_9bac753f9712_34.remit = .yes :=
  seen_iff check_9bac753f9712_34 e
example : tests check_9bac753f9712_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第三条（节选）　各级人民政府应当坚持平等准入、公平竞争原则，把私营经济纳入国民经济与社会发展总体规划，鼓励、支持、引导和保护私营企业发展。
机构身份与应办事项记录
-/
def check_7a9b32ae00ee_3 : Rule :=
  ⟨"各级人民政府", "坚持平等准入、公平竞争原则，把私营经济纳入国民经济与社会发展总体规划，鼓励、支持、引导和保护私营企业发展", .duty⟩
theorem rule_7a9b32ae00ee_3 (e : Evidence) :
    review check_7a9b32ae00ee_3 e = finding check_7a9b32ae00ee_3.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_3.office check_7a9b32ae00ee_3.remit = .yes :=
  seen_iff check_7a9b32ae00ee_3 e
example : tests check_7a9b32ae00ee_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十条（节选）　各级人民政府有关行政主管部门应当积极帮助私营企业解决贷款、生产经营用地、用水、用电、通信、产品鉴定、产品出口、技术培训、引进人才、专业技术任职资格评定等方面的困难。
机构身份与应办事项记录
-/
def check_7a9b32ae00ee_10 : Rule :=
  ⟨"各级人民政府有关行政主管部门", "积极帮助私营企业解决贷款、生产经营用地、用水、用电、通信、产品鉴定、产品出口、技术培训、引进人才、专业技术任职资格评定等方面的困难", .duty⟩
theorem rule_7a9b32ae00ee_10 (e : Evidence) :
    review check_7a9b32ae00ee_10 e = finding check_7a9b32ae00ee_10.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_10.office check_7a9b32ae00ee_10.remit = .yes :=
  seen_iff check_7a9b32ae00ee_10 e
example : tests check_7a9b32ae00ee_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十三条（节选）　私营企业可以依法作为发起人设立股份有限公司。
机构身份与可选事项记录
-/
def check_7a9b32ae00ee_13 : Rule :=
  ⟨"私营企业", "依法作为发起人设立股份有限公司", .permission⟩
theorem rule_7a9b32ae00ee_13 (e : Evidence) :
    review check_7a9b32ae00ee_13 e = finding check_7a9b32ae00ee_13.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_13.office check_7a9b32ae00ee_13.remit = .yes :=
  seen_iff check_7a9b32ae00ee_13 e
example : tests check_7a9b32ae00ee_13 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第十五条（节选）　私营企业可以依法成立私营企业协会。
机构身份与可选事项记录
-/
def check_7a9b32ae00ee_15 : Rule :=
  ⟨"私营企业", "依法成立私营企业协会", .permission⟩
theorem rule_7a9b32ae00ee_15 (e : Evidence) :
    review check_7a9b32ae00ee_15 e = finding check_7a9b32ae00ee_15.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_15.office check_7a9b32ae00ee_15.remit = .yes :=
  seen_iff check_7a9b32ae00ee_15 e
example : tests check_7a9b32ae00ee_15 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十一条（节选）　私营企业不得招用或者变相招用童工。
机构身份与禁止事项记录
-/
def check_7a9b32ae00ee_21 : Rule :=
  ⟨"私营企业", "招用或者变相招用童工", .prohibition⟩
theorem rule_7a9b32ae00ee_21 (e : Evidence) :
    review check_7a9b32ae00ee_21 e = finding check_7a9b32ae00ee_21.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_21.office check_7a9b32ae00ee_21.remit = .yes :=
  seen_iff check_7a9b32ae00ee_21 e
example : tests check_7a9b32ae00ee_21 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十二条（节选）　私营企业必须按照国家财务会计法规和税务机关的规定，健全财务会计制度，建立会计帐簿，向同级财政、税务部门提供会计报表，接受税务机关的监督检查。
机构身份与应办事项记录
-/
def check_7a9b32ae00ee_22 : Rule :=
  ⟨"私营企业", "按照国家财务会计法规和税务机关的规定，健全财务会计制度，建立会计帐簿，向同级财政、税务部门提供会计报表，接受税务机关的监督检查", .duty⟩
theorem rule_7a9b32ae00ee_22 (e : Evidence) :
    review check_7a9b32ae00ee_22 e = finding check_7a9b32ae00ee_22.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_22.office check_7a9b32ae00ee_22.remit = .yes :=
  seen_iff check_7a9b32ae00ee_22 e
example : tests check_7a9b32ae00ee_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0de3de85288
原文节选
第二十三条（节选）　县级以上人民政府有关行政主管部门应当在职责范围内为私营企业的生产经营活动提供服务，依法监督管理。
机构身份与应办事项记录
-/
def check_7a9b32ae00ee_23 : Rule :=
  ⟨"县级以上人民政府有关行政主管部门", "在职责范围内为私营企业的生产经营活动提供服务，依法监督管理", .duty⟩
theorem rule_7a9b32ae00ee_23 (e : Evidence) :
    review check_7a9b32ae00ee_23 e = finding check_7a9b32ae00ee_23.role true ↔ e.sameCase = true ∧
    e.identity check_7a9b32ae00ee_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a9b32ae00ee_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a9b32ae00ee_23.office check_7a9b32ae00ee_23.remit = .yes :=
  seen_iff check_7a9b32ae00ee_23 e
example : tests check_7a9b32ae00ee_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d8cf172a
原文节选
第十三条（节选）　各级人民政府应当对科协及其所属学会（协会）开展工作和科技活动给予支持。
机构身份与应办事项记录
-/
def check_bcadcf823a91_13 : Rule :=
  ⟨"各级人民政府", "对科协及其所属学会（协会）开展工作和科技活动给予支持", .duty⟩
theorem rule_bcadcf823a91_13 (e : Evidence) :
    review check_bcadcf823a91_13 e = finding check_bcadcf823a91_13.role true ↔ e.sameCase = true ∧
    e.identity check_bcadcf823a91_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bcadcf823a91_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bcadcf823a91_13.office check_bcadcf823a91_13.remit = .yes :=
  seen_iff check_bcadcf823a91_13 e
example : tests check_bcadcf823a91_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第三条（节选）　各级人民政府应当加强对科普工作的领导，将科普工作纳入国民经济和社会发展计划，加强科普设施和科普队伍建设。
机构身份与应办事项记录
-/
def check_a2780e125de7_3 : Rule :=
  ⟨"各级人民政府", "加强对科普工作的领导，将科普工作纳入国民经济和社会发展计划，加强科普设施和科普队伍建设", .duty⟩
theorem rule_a2780e125de7_3 (e : Evidence) :
    review check_a2780e125de7_3 e = finding check_a2780e125de7_3.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_3.office check_a2780e125de7_3.remit = .yes :=
  seen_iff check_a2780e125de7_3 e
example : tests check_a2780e125de7_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第四条（节选）　县级以上人民政府应当将科普经费列入同级财政预算，随本级财力的增长，逐步增加科普经费的投入。
机构身份与应办事项记录
-/
def check_a2780e125de7_4 : Rule :=
  ⟨"县级以上人民政府", "将科普经费列入同级财政预算，随本级财力的增长，逐步增加科普经费的投入", .duty⟩
theorem rule_a2780e125de7_4 (e : Evidence) :
    review check_a2780e125de7_4 e = finding check_a2780e125de7_4.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_4.office check_a2780e125de7_4.remit = .yes :=
  seen_iff check_a2780e125de7_4 e
example : tests check_a2780e125de7_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第六条（节选）　乡镇人民政府应当采取措施，利用多种形式提高农民的科学文化素质，引导农民学习先进适用的科学技术知识，反对封建迷信活动。
机构身份与应办事项记录
-/
def check_a2780e125de7_6 : Rule :=
  ⟨"乡镇人民政府", "采取措施，利用多种形式提高农民的科学文化素质，引导农民学习先进适用的科学技术知识，反对封建迷信活动", .duty⟩
theorem rule_a2780e125de7_6 (e : Evidence) :
    review check_a2780e125de7_6 e = finding check_a2780e125de7_6.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_6.office check_a2780e125de7_6.remit = .yes :=
  seen_iff check_a2780e125de7_6 e
example : tests check_a2780e125de7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第七条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内的科普行政管理工作，贯彻执行国家有关法律法规，制定并组织实施科普工作总体规划和年度计划，对科普工作实行政策引导、业务指导和督促检查。
机构身份与职责记录
-/
def check_a2780e125de7_7 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "本行政区域内的科普行政管理工作，贯彻执行国家有关法律法规，制定并组织实施科普工作总体规划和年度计划，对科普工作实行政策引导、业务指导和督促检查", .responsible⟩
theorem rule_a2780e125de7_7 (e : Evidence) :
    review check_a2780e125de7_7 e = finding check_a2780e125de7_7.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_7.office check_a2780e125de7_7.remit = .yes :=
  seen_iff check_a2780e125de7_7 e
example : tests check_a2780e125de7_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十二条（节选）　农村基层组织应当根据实际需要开展科普活动。
机构身份与应办事项记录
-/
def check_a2780e125de7_12 : Rule :=
  ⟨"农村基层组织", "根据实际需要开展科普活动", .duty⟩
theorem rule_a2780e125de7_12 (e : Evidence) :
    review check_a2780e125de7_12 e = finding check_a2780e125de7_12.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_12.office check_a2780e125de7_12.remit = .yes :=
  seen_iff check_a2780e125de7_12 e
example : tests check_a2780e125de7_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第十八条（节选）　县级以上人民政府科学技术行政部门应当鼓励和支持科普作品的创作，组织开展科普方法、理论研究。
机构身份与应办事项记录
-/
def check_a2780e125de7_18 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "鼓励和支持科普作品的创作，组织开展科普方法、理论研究", .duty⟩
theorem rule_a2780e125de7_18 (e : Evidence) :
    review check_a2780e125de7_18 e = finding check_a2780e125de7_18.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_18.office check_a2780e125de7_18.remit = .yes :=
  seen_iff check_a2780e125de7_18 e
example : tests check_a2780e125de7_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7ba9d16b2
原文节选
第二十条（节选）　科普组织可以依法接受捐赠。
机构身份与可选事项记录
-/
def check_a2780e125de7_20 : Rule :=
  ⟨"科普组织", "依法接受捐赠", .permission⟩
theorem rule_a2780e125de7_20 (e : Evidence) :
    review check_a2780e125de7_20 e = finding check_a2780e125de7_20.role true ↔ e.sameCase = true ∧
    e.identity check_a2780e125de7_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a2780e125de7_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a2780e125de7_20.office check_a2780e125de7_20.remit = .yes :=
  seen_iff check_a2780e125de7_20 e
example : tests check_a2780e125de7_20 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五条（节选）　县级以上人民政府负责本行政区域内科技创新工作，制定科技创新政策，将科技创新工作纳入国民经济和社会发展规划，整合科技创新资源，加大科技创新投入力度，引导各类创新主体参与科技创新活动并为其提供良好创新环境。
机构身份与职责记录
-/
def check_54b7a84fb807_5 : Rule :=
  ⟨"县级以上人民政府", "本行政区域内科技创新工作，制定科技创新政策，将科技创新工作纳入国民经济和社会发展规划，整合科技创新资源，加大科技创新投入力度，引导各类创新主体参与科技创新活动并为其提供良好创新环境", .responsible⟩
theorem rule_54b7a84fb807_5 (e : Evidence) :
    review check_54b7a84fb807_5 e = finding check_54b7a84fb807_5.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_5.office check_54b7a84fb807_5.remit = .yes :=
  seen_iff check_54b7a84fb807_5 e
example : tests check_54b7a84fb807_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八条（节选）　县级以上人民政府应当采取措施，建立以财政投入为引导、企业投入为主体、金融市场为支撑的多元科技创新投入体系。
机构身份与应办事项记录
-/
def check_54b7a84fb807_8 : Rule :=
  ⟨"县级以上人民政府", "采取措施，建立以财政投入为引导、企业投入为主体、金融市场为支撑的多元科技创新投入体系", .duty⟩
theorem rule_54b7a84fb807_8 (e : Evidence) :
    review check_54b7a84fb807_8 e = finding check_54b7a84fb807_8.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_8.office check_54b7a84fb807_8.remit = .yes :=
  seen_iff check_54b7a84fb807_8 e
example : tests check_54b7a84fb807_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十二条（节选）　县级以上人民政府应当设立科学技术专项资金，加大创新需求侧投入，采用事前资助、事后补助、奖励、配套补助等方式，支持科技创新活动。
机构身份与应办事项记录
-/
def check_54b7a84fb807_12 : Rule :=
  ⟨"县级以上人民政府", "设立科学技术专项资金，加大创新需求侧投入，采用事前资助、事后补助、奖励、配套补助等方式，支持科技创新活动", .duty⟩
theorem rule_54b7a84fb807_12 (e : Evidence) :
    review check_54b7a84fb807_12 e = finding check_54b7a84fb807_12.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_12.office check_54b7a84fb807_12.remit = .yes :=
  seen_iff check_54b7a84fb807_12 e
example : tests check_54b7a84fb807_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当支持企业加大研究开发经费投入，并按照企业研究开发经费投入情况给予财政奖励补助。
机构身份与应办事项记录
-/
def check_54b7a84fb807_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持企业加大研究开发经费投入，并按照企业研究开发经费投入情况给予财政奖励补助", .duty⟩
theorem rule_54b7a84fb807_14 (e : Evidence) :
    review check_54b7a84fb807_14 e = finding check_54b7a84fb807_14.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_14.office check_54b7a84fb807_14.remit = .yes :=
  seen_iff check_54b7a84fb807_14 e
example : tests check_54b7a84fb807_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十五条（节选）　县级以上人民政府应当鼓励各类国有企业采取灵活多样的方式加大科技创新投入，推进企业信息化、数字化、智能化转型，加快发展新产业、新业态、新模式。
机构身份与应办事项记录
-/
def check_54b7a84fb807_15 : Rule :=
  ⟨"县级以上人民政府", "鼓励各类国有企业采取灵活多样的方式加大科技创新投入，推进企业信息化、数字化、智能化转型，加快发展新产业、新业态、新模式", .duty⟩
theorem rule_54b7a84fb807_15 (e : Evidence) :
    review check_54b7a84fb807_15 e = finding check_54b7a84fb807_15.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_15.office check_54b7a84fb807_15.remit = .yes :=
  seen_iff check_54b7a84fb807_15 e
example : tests check_54b7a84fb807_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第十九条（节选）　县级以上人民政府应当推进以企业为主体，市场为导向，产学研用深度融合的科技创新体系建设，引导和扶持企业开展科技创新活动，促进各类创新要素向企业集聚，推动企业成为科技创新决策、科研投入、组织科研和成果转化的主体，保障各类企业平等获取科技创新资源，提高企业科技创新能力。
机构身份与应办事项记录
-/
def check_54b7a84fb807_19 : Rule :=
  ⟨"县级以上人民政府", "推进以企业为主体，市场为导向，产学研用深度融合的科技创新体系建设，引导和扶持企业开展科技创新活动，促进各类创新要素向企业集聚，推动企业成为科技创新决策、科研投入、组织科研和成果转化的主体，保障各类企业平等获取科技创新资源，提高企业科技创新能力", .duty⟩
theorem rule_54b7a84fb807_19 (e : Evidence) :
    review check_54b7a84fb807_19 e = finding check_54b7a84fb807_19.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_19.office check_54b7a84fb807_19.remit = .yes :=
  seen_iff check_54b7a84fb807_19 e
example : tests check_54b7a84fb807_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十条（节选）　县级以上人民政府应当推动规模以上工业企业设立研究开发机构。
机构身份与应办事项记录
-/
def check_54b7a84fb807_20 : Rule :=
  ⟨"县级以上人民政府", "推动规模以上工业企业设立研究开发机构", .duty⟩
theorem rule_54b7a84fb807_20 (e : Evidence) :
    review check_54b7a84fb807_20 e = finding check_54b7a84fb807_20.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_20.office check_54b7a84fb807_20.remit = .yes :=
  seen_iff check_54b7a84fb807_20 e
example : tests check_54b7a84fb807_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十二条（节选）　县级以上人民政府应当支持龙头企业牵头与科学技术研究开发机构、高等院校和其他企业建立优势互补、成果共享、风险共担的合作机制，按照市场机制联合组建创新联合体，推动产业链上中下游、大中小企业融通创新。
机构身份与应办事项记录
-/
def check_54b7a84fb807_22 : Rule :=
  ⟨"县级以上人民政府", "支持龙头企业牵头与科学技术研究开发机构、高等院校和其他企业建立优势互补、成果共享、风险共担的合作机制，按照市场机制联合组建创新联合体，推动产业链上中下游、大中小企业融通创新", .duty⟩
theorem rule_54b7a84fb807_22 (e : Evidence) :
    review check_54b7a84fb807_22 e = finding check_54b7a84fb807_22.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_22.office check_54b7a84fb807_22.remit = .yes :=
  seen_iff check_54b7a84fb807_22 e
example : tests check_54b7a84fb807_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第二十八条（节选）　县级以上人民政府应当支持企业和其他社会力量引进、共建和发展新型研究开发机构等新型创新主体，对经认定的自治区新型研究开发机构给予财政经费支持。
机构身份与应办事项记录
-/
def check_54b7a84fb807_28 : Rule :=
  ⟨"县级以上人民政府", "支持企业和其他社会力量引进、共建和发展新型研究开发机构等新型创新主体，对经认定的自治区新型研究开发机构给予财政经费支持", .duty⟩
theorem rule_54b7a84fb807_28 (e : Evidence) :
    review check_54b7a84fb807_28 e = finding check_54b7a84fb807_28.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_28.office check_54b7a84fb807_28.remit = .yes :=
  seen_iff check_54b7a84fb807_28 e
example : tests check_54b7a84fb807_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十八条（节选）　县级以上人民政府应当建立健全科技创新人才服务制度，在资金支持、薪酬福利、子女教育、配偶安置、住房保障、岗位聘用、职称评定、社会保险等方面，为科技创新人才提供便利，保障科技创新人才把主要精力投入科技创新活动。
机构身份与应办事项记录
-/
def check_54b7a84fb807_38 : Rule :=
  ⟨"县级以上人民政府", "建立健全科技创新人才服务制度，在资金支持、薪酬福利、子女教育、配偶安置、住房保障、岗位聘用、职称评定、社会保险等方面，为科技创新人才提供便利，保障科技创新人才把主要精力投入科技创新活动", .duty⟩
theorem rule_54b7a84fb807_38 (e : Evidence) :
    review check_54b7a84fb807_38 e = finding check_54b7a84fb807_38.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_38.office check_54b7a84fb807_38.remit = .yes :=
  seen_iff check_54b7a84fb807_38 e
example : tests check_54b7a84fb807_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十九条（节选）　用人单位应当将自主创新成果转化与产业化情况作为科学技术人员职称评审、岗位聘用、项目申报和成果奖励的重要依据。
机构身份与应办事项记录
-/
def check_54b7a84fb807_39 : Rule :=
  ⟨"用人单位", "将自主创新成果转化与产业化情况作为科学技术人员职称评审、岗位聘用、项目申报和成果奖励的重要依据", .duty⟩
theorem rule_54b7a84fb807_39 (e : Evidence) :
    review check_54b7a84fb807_39 e = finding check_54b7a84fb807_39.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_39.office check_54b7a84fb807_39.remit = .yes :=
  seen_iff check_54b7a84fb807_39 e
example : tests check_54b7a84fb807_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十条（节选）　县级以上人民政府、企业事业单位和社会组织应当采取措施改善科学技术人员的工作、生活条件，建立工资稳定增长机制，提高科学技术人员工资水平。
机构身份与应办事项记录
-/
def check_54b7a84fb807_40 : Rule :=
  ⟨"县级以上人民政府、企业事业单位和社会组织", "采取措施改善科学技术人员的工作、生活条件，建立工资稳定增长机制，提高科学技术人员工资水平", .duty⟩
theorem rule_54b7a84fb807_40 (e : Evidence) :
    review check_54b7a84fb807_40 e = finding check_54b7a84fb807_40.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_40.office check_54b7a84fb807_40.remit = .yes :=
  seen_iff check_54b7a84fb807_40 e
example : tests check_54b7a84fb807_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十一条（节选）　县级以上人民政府应当健全科技成果评价机制，创新评价方式方法，建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，提高成果评价的标准化、规范化水平，构建政府、社会组织、企业、投融资机构、第三方评价机构、专家学者等共同参与的多元评价体系，强化科技成果高质量供给与转化应用。
机构身份与应办事项记录
-/
def check_54b7a84fb807_41 : Rule :=
  ⟨"县级以上人民政府", "健全科技成果评价机制，创新评价方式方法，建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，提高成果评价的标准化、规范化水平，构建政府、社会组织、企业、投融资机构、第三方评价机构、专家学者等共同参与的多元评价体系，强化科技成果高质量供给与转化应用", .duty⟩
theorem rule_54b7a84fb807_41 (e : Evidence) :
    review check_54b7a84fb807_41 e = finding check_54b7a84fb807_41.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_41.office check_54b7a84fb807_41.remit = .yes :=
  seen_iff check_54b7a84fb807_41 e
example : tests check_54b7a84fb807_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十二条（节选）　县级以上人民政府应当结合产业链布局需要，推动各类创新主体建立科技成果转化合作机制，拓宽合作领域和渠道，提高科技成果转化水平。
机构身份与应办事项记录
-/
def check_54b7a84fb807_42 : Rule :=
  ⟨"县级以上人民政府", "结合产业链布局需要，推动各类创新主体建立科技成果转化合作机制，拓宽合作领域和渠道，提高科技成果转化水平", .duty⟩
theorem rule_54b7a84fb807_42 (e : Evidence) :
    review check_54b7a84fb807_42 e = finding check_54b7a84fb807_42.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_42.office check_54b7a84fb807_42.remit = .yes :=
  seen_iff check_54b7a84fb807_42 e
example : tests check_54b7a84fb807_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十四条（节选）　科学技术研究开发机构、高等院校和企业可以依法实行产权激励，采取科技成果折股、知识产权入股、科技成果收益分成、股权奖励、股权出售、股票期权等方式对科学技术人员、管理人员和技能人员进行激励，促进成果转化与产业化。
机构身份与可选事项记录
-/
def check_54b7a84fb807_44 : Rule :=
  ⟨"科学技术研究开发机构、高等院校和企业", "依法实行产权激励，采取科技成果折股、知识产权入股、科技成果收益分成、股权奖励、股权出售、股票期权等方式对科学技术人员、管理人员和技能人员进行激励，促进成果转化与产业化", .permission⟩
theorem rule_54b7a84fb807_44 (e : Evidence) :
    review check_54b7a84fb807_44 e = finding check_54b7a84fb807_44.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_44.office check_54b7a84fb807_44.remit = .yes :=
  seen_iff check_54b7a84fb807_44 e
example : tests check_54b7a84fb807_44 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十七条（节选）　县级以上人民政府及其有关部门应当支持技术转移服务机构发展，按照其促成科学技术研究开发机构、高等院校、企业、新型研究开发机构等签订登记技术合同交易额，以及引进的境外技术交易额的一定比例给予奖励补助。
机构身份与应办事项记录
-/
def check_54b7a84fb807_47 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "支持技术转移服务机构发展，按照其促成科学技术研究开发机构、高等院校、企业、新型研究开发机构等签订登记技术合同交易额，以及引进的境外技术交易额的一定比例给予奖励补助", .duty⟩
theorem rule_54b7a84fb807_47 (e : Evidence) :
    review check_54b7a84fb807_47 e = finding check_54b7a84fb807_47.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_47.office check_54b7a84fb807_47.remit = .yes :=
  seen_iff check_54b7a84fb807_47 e
example : tests check_54b7a84fb807_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十八条（节选）　县级以上人民政府应当充分利用科技成果转化基金或者风险基金，促进科技成果转化和产业化。
机构身份与应办事项记录
-/
def check_54b7a84fb807_48 : Rule :=
  ⟨"县级以上人民政府", "充分利用科技成果转化基金或者风险基金，促进科技成果转化和产业化", .duty⟩
theorem rule_54b7a84fb807_48 (e : Evidence) :
    review check_54b7a84fb807_48 e = finding check_54b7a84fb807_48.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_48.office check_54b7a84fb807_48.remit = .yes :=
  seen_iff check_54b7a84fb807_48 e
example : tests check_54b7a84fb807_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第四十九条（节选）　县级以上人民政府应当组织推进面向产业高质量发展的关键核心技术攻关，组织实施体现战略需求的科学技术重大任务，系统布局具有前瞻性、战略性的科学技术重大项目，加快新技术新工艺新材料新设备应用，围绕产业链部署创新链、围绕创新链布局产业链，推动产业链、供应链、创新链、资金链、人才链、政策链多链协同，提升产业链供应链现代化水平。
机构身份与应办事项记录
-/
def check_54b7a84fb807_49 : Rule :=
  ⟨"县级以上人民政府", "组织推进面向产业高质量发展的关键核心技术攻关，组织实施体现战略需求的科学技术重大任务，系统布局具有前瞻性、战略性的科学技术重大项目，加快新技术新工艺新材料新设备应用，围绕产业链部署创新链、围绕创新链布局产业链，推动产业链、供应链、创新链、资金链、人才链、政策链多链协同，提升产业链供应链现代化水平", .duty⟩
theorem rule_54b7a84fb807_49 (e : Evidence) :
    review check_54b7a84fb807_49 e = finding check_54b7a84fb807_49.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_49.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_49.office check_54b7a84fb807_49.remit = .yes :=
  seen_iff check_54b7a84fb807_49 e
example : tests check_54b7a84fb807_49 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十条（节选）　县级以上人民政府应当建立绿色低碳技术创新体系，围绕实现碳达峰碳中和目标，推动产业生态化、生态产业化，推进高效、清洁、低碳、循环的绿色产业发展，推行工业产品绿色设计，加强工业固体废物综合利用科技创新，促进全产业链和产品全生命周期绿色发展。
机构身份与应办事项记录
-/
def check_54b7a84fb807_50 : Rule :=
  ⟨"县级以上人民政府", "建立绿色低碳技术创新体系，围绕实现碳达峰碳中和目标，推动产业生态化、生态产业化，推进高效、清洁、低碳、循环的绿色产业发展，推行工业产品绿色设计，加强工业固体废物综合利用科技创新，促进全产业链和产品全生命周期绿色发展", .duty⟩
theorem rule_54b7a84fb807_50 (e : Evidence) :
    review check_54b7a84fb807_50 e = finding check_54b7a84fb807_50.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_50.office check_54b7a84fb807_50.remit = .yes :=
  seen_iff check_54b7a84fb807_50 e
example : tests check_54b7a84fb807_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十六条（节选）　县级以上人民政府有关部门应当建立健全创新产品采购应用、问题反馈和技术改进升级机制，发布优质基础产品推广目录，并加强政策引导，促进创新产品在应用中优化升级。
机构身份与应办事项记录
-/
def check_54b7a84fb807_56 : Rule :=
  ⟨"县级以上人民政府有关部门", "建立健全创新产品采购应用、问题反馈和技术改进升级机制，发布优质基础产品推广目录，并加强政策引导，促进创新产品在应用中优化升级", .duty⟩
theorem rule_54b7a84fb807_56 (e : Evidence) :
    review check_54b7a84fb807_56 e = finding check_54b7a84fb807_56.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_56.office check_54b7a84fb807_56.remit = .yes :=
  seen_iff check_54b7a84fb807_56 e
example : tests check_54b7a84fb807_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十三条（节选）　县级以上人民政府及其有关部门应当鼓励、支持和保障企业事业单位、社会组织和个人，开展基础研究、应用基础研究、技术创新、成果转化等科技创新活动，依法保护各类创新主体合法权益。
机构身份与应办事项记录
-/
def check_54b7a84fb807_63 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "鼓励、支持和保障企业事业单位、社会组织和个人，开展基础研究、应用基础研究、技术创新、成果转化等科技创新活动，依法保护各类创新主体合法权益", .duty⟩
theorem rule_54b7a84fb807_63 (e : Evidence) :
    review check_54b7a84fb807_63 e = finding check_54b7a84fb807_63.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_63.office check_54b7a84fb807_63.remit = .yes :=
  seen_iff check_54b7a84fb807_63 e
example : tests check_54b7a84fb807_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十五条（节选）　县级以上人民政府应当建立健全科技创新决策咨询机制，成立由科技、产业、投资、法律、知识产权等领域专家组成的科技创新决策咨询委员会，在编制实施重大战略规划、制定重要科技创新政策、作出重大科技任务部署等方面咨询其意见。
机构身份与应办事项记录
-/
def check_54b7a84fb807_65 : Rule :=
  ⟨"县级以上人民政府", "建立健全科技创新决策咨询机制，成立由科技、产业、投资、法律、知识产权等领域专家组成的科技创新决策咨询委员会，在编制实施重大战略规划、制定重要科技创新政策、作出重大科技任务部署等方面咨询其意见", .duty⟩
theorem rule_54b7a84fb807_65 (e : Evidence) :
    review check_54b7a84fb807_65 e = finding check_54b7a84fb807_65.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_65.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_65.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_65.office check_54b7a84fb807_65.remit = .yes :=
  seen_iff check_54b7a84fb807_65 e
example : tests check_54b7a84fb807_65 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十六条（节选）　各级人民政府应当推进科学技术普及事业发展，弘扬科学精神，传播科学思想，倡导科学方法，普及科学知识，提高全民科学素质。
机构身份与应办事项记录
-/
def check_54b7a84fb807_66 : Rule :=
  ⟨"各级人民政府", "推进科学技术普及事业发展，弘扬科学精神，传播科学思想，倡导科学方法，普及科学知识，提高全民科学素质", .duty⟩
theorem rule_54b7a84fb807_66 (e : Evidence) :
    review check_54b7a84fb807_66 e = finding check_54b7a84fb807_66.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_66.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_66.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_66.office check_54b7a84fb807_66.remit = .yes :=
  seen_iff check_54b7a84fb807_66 e
example : tests check_54b7a84fb807_66 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第六十九条（节选）　县级以上人民政府科学技术行政部门应当完善科研诚信和科技伦理管理工作机制和责任体系，强化科技创新活动全流程诚信管理和伦理审查，建立科研诚信联合惩戒机制。
机构身份与应办事项记录
-/
def check_54b7a84fb807_69 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "完善科研诚信和科技伦理管理工作机制和责任体系，强化科技创新活动全流程诚信管理和伦理审查，建立科研诚信联合惩戒机制", .duty⟩
theorem rule_54b7a84fb807_69 (e : Evidence) :
    review check_54b7a84fb807_69 e = finding check_54b7a84fb807_69.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_69.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_69.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_69.office check_54b7a84fb807_69.remit = .yes :=
  seen_iff check_54b7a84fb807_69 e
example : tests check_54b7a84fb807_69 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十一条（节选）　县级以上人民政府应当按照有关法律法规赋予的科技创新职能，健全科技管理机构，配备专职科技管理人员，加强基层科技创新队伍建设。
机构身份与应办事项记录
-/
def check_54b7a84fb807_71 : Rule :=
  ⟨"县级以上人民政府", "按照有关法律法规赋予的科技创新职能，健全科技管理机构，配备专职科技管理人员，加强基层科技创新队伍建设", .duty⟩
theorem rule_54b7a84fb807_71 (e : Evidence) :
    review check_54b7a84fb807_71 e = finding check_54b7a84fb807_71.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_71.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_71.office check_54b7a84fb807_71.remit = .yes :=
  seen_iff check_54b7a84fb807_71 e
example : tests check_54b7a84fb807_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十三条（节选）　县级以上人民政府应当加强科技孵化载体建设，完善服务能力，建立健全以孵化绩效、可持续发展为导向的科技孵化载体评价体系，对运行成效突出的科技孵化载体给予扶持和奖励。
机构身份与应办事项记录
-/
def check_54b7a84fb807_73 : Rule :=
  ⟨"县级以上人民政府", "加强科技孵化载体建设，完善服务能力，建立健全以孵化绩效、可持续发展为导向的科技孵化载体评价体系，对运行成效突出的科技孵化载体给予扶持和奖励", .duty⟩
theorem rule_54b7a84fb807_73 (e : Evidence) :
    review check_54b7a84fb807_73 e = finding check_54b7a84fb807_73.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_73.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_73.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_73.office check_54b7a84fb807_73.remit = .yes :=
  seen_iff check_54b7a84fb807_73 e
example : tests check_54b7a84fb807_73 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第七十六条（节选）　县级以上人民政府可以建立知识产权质押融资风险补偿机制，支持金融机构开展知识产权质押融资业务。
机构身份与可选事项记录
-/
def check_54b7a84fb807_76 : Rule :=
  ⟨"县级以上人民政府", "建立知识产权质押融资风险补偿机制，支持金融机构开展知识产权质押融资业务", .permission⟩
theorem rule_54b7a84fb807_76 (e : Evidence) :
    review check_54b7a84fb807_76 e = finding check_54b7a84fb807_76.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_76.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_76.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_76.office check_54b7a84fb807_76.remit = .yes :=
  seen_iff check_54b7a84fb807_76 e
example : tests check_54b7a84fb807_76 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十二条（节选）　县级以上人民政府应当鼓励各类创新主体设立研究开发、技术转移、创业孵化、知识产权、科技咨询等科技服务机构和科技公共服务平台，为科技创新活动提供专业服务。
机构身份与应办事项记录
-/
def check_54b7a84fb807_82 : Rule :=
  ⟨"县级以上人民政府", "鼓励各类创新主体设立研究开发、技术转移、创业孵化、知识产权、科技咨询等科技服务机构和科技公共服务平台，为科技创新活动提供专业服务", .duty⟩
theorem rule_54b7a84fb807_82 (e : Evidence) :
    review check_54b7a84fb807_82 e = finding check_54b7a84fb807_82.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_82.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_82.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_82.office check_54b7a84fb807_82.remit = .yes :=
  seen_iff check_54b7a84fb807_82 e
example : tests check_54b7a84fb807_82 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十五条（节选）　县级以上人民代表大会常务委员会应当定期通过听取和审议专项工作报告、开展执法检查、询问、质询等方式，对科技创新工作进行监督。
机构身份与应办事项记录
-/
def check_54b7a84fb807_85 : Rule :=
  ⟨"县级以上人民代表大会常务委员会", "定期通过听取和审议专项工作报告、开展执法检查、询问、质询等方式，对科技创新工作进行监督", .duty⟩
theorem rule_54b7a84fb807_85 (e : Evidence) :
    review check_54b7a84fb807_85 e = finding check_54b7a84fb807_85.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_85.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_85.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_85.office check_54b7a84fb807_85.remit = .yes :=
  seen_iff check_54b7a84fb807_85 e
example : tests check_54b7a84fb807_85 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第八十六条（节选）　上级人民政府应当对未依照本条例规定履行科技创新职责和年度科技创新考评不合格的下一级人民政府主要负责人进行约谈。
机构身份与应办事项记录
-/
def check_54b7a84fb807_86 : Rule :=
  ⟨"上级人民政府", "对未依照本条例规定履行科技创新职责和年度科技创新考评不合格的下一级人民政府主要负责人进行约谈", .duty⟩
theorem rule_54b7a84fb807_86 (e : Evidence) :
    review check_54b7a84fb807_86 e = finding check_54b7a84fb807_86.role true ↔ e.sameCase = true ∧
    e.identity check_54b7a84fb807_86.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54b7a84fb807_86.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54b7a84fb807_86.office check_54b7a84fb807_86.remit = .yes :=
  seen_iff check_54b7a84fb807_86 e
example : tests check_54b7a84fb807_86 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第四条（节选）　县级以上人民政府应当加强税收保障工作的领导，建立健全税收保障工作机制，组织协调有关部门和单位落实税收保障措施，完善税收保障考核制度，按照财政管理体制保障税收工作经费。
机构身份与应办事项记录
-/
def check_7fee84fa050b_4 : Rule :=
  ⟨"县级以上人民政府", "加强税收保障工作的领导，建立健全税收保障工作机制，组织协调有关部门和单位落实税收保障措施，完善税收保障考核制度，按照财政管理体制保障税收工作经费", .duty⟩
theorem rule_7fee84fa050b_4 (e : Evidence) :
    review check_7fee84fa050b_4 e = finding check_7fee84fa050b_4.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_4.office check_7fee84fa050b_4.remit = .yes :=
  seen_iff check_7fee84fa050b_4 e
example : tests check_7fee84fa050b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第五条（节选）　各级税务机关负责本行政区域内的税收保障工作。
机构身份与职责记录
-/
def check_7fee84fa050b_5 : Rule :=
  ⟨"各级税务机关", "本行政区域内的税收保障工作", .responsible⟩
theorem rule_7fee84fa050b_5 (e : Evidence) :
    review check_7fee84fa050b_5 e = finding check_7fee84fa050b_5.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_5.office check_7fee84fa050b_5.remit = .yes :=
  seen_iff check_7fee84fa050b_5 e
example : tests check_7fee84fa050b_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第六条（节选）　县级以上人民政府应当根据国民经济和社会发展规划，结合本地实际，适时调整优化经济结构和产业结构，培植税源，保障税收增长与经济发展相协调。
机构身份与应办事项记录
-/
def check_7fee84fa050b_6 : Rule :=
  ⟨"县级以上人民政府", "根据国民经济和社会发展规划，结合本地实际，适时调整优化经济结构和产业结构，培植税源，保障税收增长与经济发展相协调", .duty⟩
theorem rule_7fee84fa050b_6 (e : Evidence) :
    review check_7fee84fa050b_6 e = finding check_7fee84fa050b_6.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_6.office check_7fee84fa050b_6.remit = .yes :=
  seen_iff check_7fee84fa050b_6 e
example : tests check_7fee84fa050b_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第七条（节选）　税务机关应当根据经济发展实际和税源状况，科学预测税收收入，及时向同级财政部门提供重大税收增减变化因素和收入预测情况，为财政部门编制预算和组织财政收入提供依据。
机构身份与应办事项记录
-/
def check_7fee84fa050b_7 : Rule :=
  ⟨"税务机关", "根据经济发展实际和税源状况，科学预测税收收入，及时向同级财政部门提供重大税收增减变化因素和收入预测情况，为财政部门编制预算和组织财政收入提供依据", .duty⟩
theorem rule_7fee84fa050b_7 (e : Evidence) :
    review check_7fee84fa050b_7 e = finding check_7fee84fa050b_7.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_7.office check_7fee84fa050b_7.remit = .yes :=
  seen_iff check_7fee84fa050b_7 e
example : tests check_7fee84fa050b_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十条（节选）　县级以上税务机关应当按照国家规定与受委托代征税款的单位或者个人签订委托代征协议，并发给委托代征证书。
机构身份与应办事项记录
-/
def check_7fee84fa050b_10 : Rule :=
  ⟨"县级以上税务机关", "按照国家规定与受委托代征税款的单位或者个人签订委托代征协议，并发给委托代征证书", .duty⟩
theorem rule_7fee84fa050b_10 (e : Evidence) :
    review check_7fee84fa050b_10 e = finding check_7fee84fa050b_10.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_10.office check_7fee84fa050b_10.remit = .yes :=
  seen_iff check_7fee84fa050b_10 e
example : tests check_7fee84fa050b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十一条（节选）　扣缴义务人和其他有关单位应当依法向税务机关如实提供与代扣代缴、代收代缴税款有关的涉税信息。
机构身份与应办事项记录
-/
def check_7fee84fa050b_11 : Rule :=
  ⟨"扣缴义务人和其他有关单位", "依法向税务机关如实提供与代扣代缴、代收代缴税款有关的涉税信息", .duty⟩
theorem rule_7fee84fa050b_11 (e : Evidence) :
    review check_7fee84fa050b_11 e = finding check_7fee84fa050b_11.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_11.office check_7fee84fa050b_11.remit = .yes :=
  seen_iff check_7fee84fa050b_11 e
example : tests check_7fee84fa050b_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十二条（节选）　税务机关应当合理确定推行实名办税的业务事项，明确实名办税人员范围，按照国家规定收集和使用办税人员身份信息，优化办税流程，方便纳税。
机构身份与应办事项记录
-/
def check_7fee84fa050b_12 : Rule :=
  ⟨"税务机关", "合理确定推行实名办税的业务事项，明确实名办税人员范围，按照国家规定收集和使用办税人员身份信息，优化办税流程，方便纳税", .duty⟩
theorem rule_7fee84fa050b_12 (e : Evidence) :
    review check_7fee84fa050b_12 e = finding check_7fee84fa050b_12.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_12.office check_7fee84fa050b_12.remit = .yes :=
  seen_iff check_7fee84fa050b_12 e
example : tests check_7fee84fa050b_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十七条（节选）　有关部门和单位应当根据涉税信息目录的要求，提供相关涉税信息，并对其进行校核、确认，确保信息完整、准确、有效、可用。
机构身份与应办事项记录
-/
def check_7fee84fa050b_17 : Rule :=
  ⟨"有关部门和单位", "根据涉税信息目录的要求，提供相关涉税信息，并对其进行校核、确认，确保信息完整、准确、有效、可用", .duty⟩
theorem rule_7fee84fa050b_17 (e : Evidence) :
    review check_7fee84fa050b_17 e = finding check_7fee84fa050b_17.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_17.office check_7fee84fa050b_17.remit = .yes :=
  seen_iff check_7fee84fa050b_17 e
example : tests check_7fee84fa050b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十六条（节选）　税务机关应当加强税法宣传，为纳税人、扣缴义务人提供政策咨询、纳税辅导、办税指南等服务，普及纳税知识。
机构身份与应办事项记录
-/
def check_7fee84fa050b_26 : Rule :=
  ⟨"税务机关", "加强税法宣传，为纳税人、扣缴义务人提供政策咨询、纳税辅导、办税指南等服务，普及纳税知识", .duty⟩
theorem rule_7fee84fa050b_26 (e : Evidence) :
    review check_7fee84fa050b_26 e = finding check_7fee84fa050b_26.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_26.office check_7fee84fa050b_26.remit = .yes :=
  seen_iff check_7fee84fa050b_26 e
example : tests check_7fee84fa050b_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十七条（节选）　税务机关应当创新办税服务，改进办税方式，切实减轻办税负担，维护纳税人、扣缴义务人合法权益。
机构身份与应办事项记录
-/
def check_7fee84fa050b_27 : Rule :=
  ⟨"税务机关", "创新办税服务，改进办税方式，切实减轻办税负担，维护纳税人、扣缴义务人合法权益", .duty⟩
theorem rule_7fee84fa050b_27 (e : Evidence) :
    review check_7fee84fa050b_27 e = finding check_7fee84fa050b_27.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_27.office check_7fee84fa050b_27.remit = .yes :=
  seen_iff check_7fee84fa050b_27 e
example : tests check_7fee84fa050b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十八条（节选）　税务机关应当严格执行政务公开制度，公开税收政策、办税程序、服务规范、税收优惠、权利救济等事项，依法保障纳税人的知情权、参与权、救济权和监督权。
机构身份与应办事项记录
-/
def check_7fee84fa050b_28 : Rule :=
  ⟨"税务机关", "严格执行政务公开制度，公开税收政策、办税程序、服务规范、税收优惠、权利救济等事项，依法保障纳税人的知情权、参与权、救济权和监督权", .duty⟩
theorem rule_7fee84fa050b_28 (e : Evidence) :
    review check_7fee84fa050b_28 e = finding check_7fee84fa050b_28.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_28.office check_7fee84fa050b_28.remit = .yes :=
  seen_iff check_7fee84fa050b_28 e
example : tests check_7fee84fa050b_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第二十九条（节选）　税务机关应当加强税收信用体系建设，依法公正、公平、公开地开展纳税人信用等级评价工作，并为所有纳税人提供自身纳税信用级别查询服务，对纳税人欠缴税款的情况定期予以公布。
机构身份与应办事项记录
-/
def check_7fee84fa050b_29 : Rule :=
  ⟨"税务机关", "加强税收信用体系建设，依法公正、公平、公开地开展纳税人信用等级评价工作，并为所有纳税人提供自身纳税信用级别查询服务，对纳税人欠缴税款的情况定期予以公布", .duty⟩
theorem rule_7fee84fa050b_29 (e : Evidence) :
    review check_7fee84fa050b_29 e = finding check_7fee84fa050b_29.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_29.office check_7fee84fa050b_29.remit = .yes :=
  seen_iff check_7fee84fa050b_29 e
example : tests check_7fee84fa050b_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十二条（节选）　各级审计机关应当依法对税务机关组织税收收入和征收管理情况实施审计监督。
机构身份与应办事项记录
-/
def check_7fee84fa050b_32 : Rule :=
  ⟨"各级审计机关", "依法对税务机关组织税收收入和征收管理情况实施审计监督", .duty⟩
theorem rule_7fee84fa050b_32 (e : Evidence) :
    review check_7fee84fa050b_32 e = finding check_7fee84fa050b_32.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_32.office check_7fee84fa050b_32.remit = .yes :=
  seen_iff check_7fee84fa050b_32 e
example : tests check_7fee84fa050b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第三十三条（节选）　税务机关应当建立健全社会监督机制，接受纳税人、新闻媒体、社会组织和个人对税收征收管理工作的评议和监督，反馈改进结果。
机构身份与应办事项记录
-/
def check_7fee84fa050b_33 : Rule :=
  ⟨"税务机关", "建立健全社会监督机制，接受纳税人、新闻媒体、社会组织和个人对税收征收管理工作的评议和监督，反馈改进结果", .duty⟩
theorem rule_7fee84fa050b_33 (e : Evidence) :
    review check_7fee84fa050b_33 e = finding check_7fee84fa050b_33.role true ↔ e.sameCase = true ∧
    e.identity check_7fee84fa050b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7fee84fa050b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7fee84fa050b_33.office check_7fee84fa050b_33.remit = .yes :=
  seen_iff check_7fee84fa050b_33 e
example : tests check_7fee84fa050b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第九条（节选）　县级以上人民政府教育部门、各级各类学校和其他教育机构应当重视教师心理健康，组织教师接受相关心理健康知识培训。
机构身份与应办事项记录
-/
def check_84890e31113d_9 : Rule :=
  ⟨"县级以上人民政府教育部门、各级各类学校和其他教育机构", "重视教师心理健康，组织教师接受相关心理健康知识培训", .duty⟩
theorem rule_84890e31113d_9 (e : Evidence) :
    review check_84890e31113d_9 e = finding check_84890e31113d_9.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_9.office check_84890e31113d_9.remit = .yes :=
  seen_iff check_84890e31113d_9 e
example : tests check_84890e31113d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《广西壮族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d5e02eca2bf7
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当采取多种形式，在各自职责范围内，组织开展经常性、针对性的精神卫生宣传教育活动，提升社会公众的精神卫生认知水平和精神障碍预防能力。
机构身份与应办事项记录
-/
def check_84890e31113d_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "采取多种形式，在各自职责范围内，组织开展经常性、针对性的精神卫生宣传教育活动，提升社会公众的精神卫生认知水平和精神障碍预防能力", .duty⟩
theorem rule_84890e31113d_11 (e : Evidence) :
    review check_84890e31113d_11 e = finding check_84890e31113d_11.role true ↔ e.sameCase = true ∧
    e.identity check_84890e31113d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_84890e31113d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_84890e31113d_11.office check_84890e31113d_11.remit = .yes :=
  seen_iff check_84890e31113d_11 e
example : tests check_84890e31113d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

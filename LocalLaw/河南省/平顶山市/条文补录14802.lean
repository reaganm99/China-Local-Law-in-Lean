import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十三条（节选）　市、县（市）、区人民政府应当整合中小微企业服务机构资源为中小微企业提供政策咨询、人才培训、技术支持和对接投资融资、知识产权、财会税务、法律咨询等服务。
机构身份与应办事项记录
-/
def check_06d138934ef5_13 : Rule :=
  ⟨"市、县（市）、区人民政府", "整合中小微企业服务机构资源为中小微企业提供政策咨询、人才培训、技术支持和对接投资融资、知识产权、财会税务、法律咨询等服务", .duty⟩
theorem rule_06d138934ef5_13 (e : Evidence) :
    review check_06d138934ef5_13 e = finding check_06d138934ef5_13.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_13.office check_06d138934ef5_13.remit = .yes :=
  seen_iff check_06d138934ef5_13 e
example : tests check_06d138934ef5_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十六条（节选）　各级人民政府及有关部门、事业单位不得违反合同约定增加市场主体义务，变相延长货物、工程、服务等验收和账款结算。
机构身份与禁止事项记录
-/
def check_06d138934ef5_16 : Rule :=
  ⟨"各级人民政府及有关部门、事业单位", "违反合同约定增加市场主体义务，变相延长货物、工程、服务等验收和账款结算", .prohibition⟩
theorem rule_06d138934ef5_16 (e : Evidence) :
    review check_06d138934ef5_16 e = finding check_06d138934ef5_16.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_16.office check_06d138934ef5_16.remit = .yes :=
  seen_iff check_06d138934ef5_16 e
example : tests check_06d138934ef5_16 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十七条（节选）　市、县（市）、区人民政府应当与人民法院建立健全企业破产处置协调联动机制，统筹推进业务协调、信息共享、民生保障、风险防范、经费保障等工作，依法支持市场化债务重组，及时协调解决企业破产过程中产生的财产处置、税务办理、股权变动、证照更换、信用修复、企业注销、档案管理、职工权益保护等问题。
机构身份与应办事项记录
-/
def check_06d138934ef5_17 : Rule :=
  ⟨"市、县（市）、区人民政府", "与人民法院建立健全企业破产处置协调联动机制，统筹推进业务协调、信息共享、民生保障、风险防范、经费保障等工作，依法支持市场化债务重组，及时协调解决企业破产过程中产生的财产处置、税务办理、股权变动、证照更换、信用修复、企业注销、档案管理、职工权益保护等问题", .duty⟩
theorem rule_06d138934ef5_17 (e : Evidence) :
    review check_06d138934ef5_17 e = finding check_06d138934ef5_17.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_17.office check_06d138934ef5_17.remit = .yes :=
  seen_iff check_06d138934ef5_17 e
example : tests check_06d138934ef5_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第十八条（节选）　市、县（市）、区人民政府及有关部门应当鼓励行业协会商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作。
机构身份与应办事项记录
-/
def check_06d138934ef5_18 : Rule :=
  ⟨"市、县（市）、区人民政府及有关部门", "鼓励行业协会商会搭建各类产业对接交流平台，举办具有影响力的行业活动，开展招商引资、人才引进等工作", .duty⟩
theorem rule_06d138934ef5_18 (e : Evidence) :
    review check_06d138934ef5_18 e = finding check_06d138934ef5_18.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_18.office check_06d138934ef5_18.remit = .yes :=
  seen_iff check_06d138934ef5_18 e
example : tests check_06d138934ef5_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第二十三条（节选）　市、县（市）、区人民政府财政部门应当组织梳理需要使用财政资金支付的行政奖励、资助、补贴等各项优惠政策和产业促进政策，编制政策兑现事项清单和办事指南，并向社会公布。
机构身份与应办事项记录
-/
def check_06d138934ef5_23 : Rule :=
  ⟨"市、县（市）、区人民政府财政部门", "组织梳理需要使用财政资金支付的行政奖励、资助、补贴等各项优惠政策和产业促进政策，编制政策兑现事项清单和办事指南，并向社会公布", .duty⟩
theorem rule_06d138934ef5_23 (e : Evidence) :
    review check_06d138934ef5_23 e = finding check_06d138934ef5_23.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_23.office check_06d138934ef5_23.remit = .yes :=
  seen_iff check_06d138934ef5_23 e
example : tests check_06d138934ef5_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当加强行政执法监督，防止和纠正违法或者不当的行政执法行为，督促有关部门依法履行职责，切实保障市场主体的合法权益。
机构身份与应办事项记录
-/
def check_06d138934ef5_31 : Rule :=
  ⟨"市、县（市）、区人民政府", "加强行政执法监督，防止和纠正违法或者不当的行政执法行为，督促有关部门依法履行职责，切实保障市场主体的合法权益", .duty⟩
theorem rule_06d138934ef5_31 (e : Evidence) :
    review check_06d138934ef5_31 e = finding check_06d138934ef5_31.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_31.office check_06d138934ef5_31.remit = .yes :=
  seen_iff check_06d138934ef5_31 e
example : tests check_06d138934ef5_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第三十四条（节选）　市、县（市）、区人民政府及有关部门应当鼓励和支持对营商环境进行舆论监督，建立健全舆情收集和回应机制。
机构身份与应办事项记录
-/
def check_06d138934ef5_34 : Rule :=
  ⟨"市、县（市）、区人民政府及有关部门", "鼓励和支持对营商环境进行舆论监督，建立健全舆情收集和回应机制", .duty⟩
theorem rule_06d138934ef5_34 (e : Evidence) :
    review check_06d138934ef5_34 e = finding check_06d138934ef5_34.role true ↔ e.sameCase = true ∧
    e.identity check_06d138934ef5_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_06d138934ef5_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_06d138934ef5_34.office check_06d138934ef5_34.remit = .yes :=
  seen_iff check_06d138934ef5_34 e
example : tests check_06d138934ef5_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第十条（节选）　市、县（市）、石龙区文化和旅游主管部门应当会同自然资源和规划等部门组织编制汝瓷文化保护发展专项规划，报同级人民政府批准后实施。
机构身份与应办事项记录
-/
def check_501c16c9925d_10 : Rule :=
  ⟨"市、县（市）、石龙区文化和旅游主管部门", "会同自然资源和规划等部门组织编制汝瓷文化保护发展专项规划，报同级人民政府批准后实施", .duty⟩
theorem rule_501c16c9925d_10 (e : Evidence) :
    review check_501c16c9925d_10 e = finding check_501c16c9925d_10.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_10.office check_501c16c9925d_10.remit = .yes :=
  seen_iff check_501c16c9925d_10 e
example : tests check_501c16c9925d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第十一条（节选）　市、县（市）、区文化和旅游主管部门应当定期开展汝瓷文化资源普查工作，建立汝瓷文化资源数据库。
机构身份与应办事项记录
-/
def check_501c16c9925d_11 : Rule :=
  ⟨"市、县（市）、区文化和旅游主管部门", "定期开展汝瓷文化资源普查工作，建立汝瓷文化资源数据库", .duty⟩
theorem rule_501c16c9925d_11 (e : Evidence) :
    review check_501c16c9925d_11 e = finding check_501c16c9925d_11.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_11.office check_501c16c9925d_11.remit = .yes :=
  seen_iff check_501c16c9925d_11 e
example : tests check_501c16c9925d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第十八条（节选）　市和有条件的县（市）、区人民政府应当加强汝瓷类博物馆建设。
机构身份与应办事项记录
-/
def check_501c16c9925d_18 : Rule :=
  ⟨"市和有条件的县（市）、区人民政府", "加强汝瓷类博物馆建设", .duty⟩
theorem rule_501c16c9925d_18 (e : Evidence) :
    review check_501c16c9925d_18 e = finding check_501c16c9925d_18.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_18.office check_501c16c9925d_18.remit = .yes :=
  seen_iff check_501c16c9925d_18 e
example : tests check_501c16c9925d_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十五条（节选）　市、县（市）、区人民政府应当鼓励和支持汝瓷文创产品研发和创意设计，推动汝瓷设计及创意产业机构集聚，加大对优秀原创产品扶持力度，推动发展汝瓷文化创意产业。
机构身份与应办事项记录
-/
def check_501c16c9925d_25 : Rule :=
  ⟨"市、县（市）、区人民政府", "鼓励和支持汝瓷文创产品研发和创意设计，推动汝瓷设计及创意产业机构集聚，加大对优秀原创产品扶持力度，推动发展汝瓷文化创意产业", .duty⟩
theorem rule_501c16c9925d_25 (e : Evidence) :
    review check_501c16c9925d_25 e = finding check_501c16c9925d_25.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_25.office check_501c16c9925d_25.remit = .yes :=
  seen_iff check_501c16c9925d_25 e
example : tests check_501c16c9925d_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第二十九条（节选）　市、县（市）、区人民政府应当在城乡规划和建设中融入汝瓷文化特色，将汝瓷文化元素应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名，推动汝瓷文化特色小镇、主题公园、特色文化街区等建设。
机构身份与应办事项记录
-/
def check_501c16c9925d_29 : Rule :=
  ⟨"市、县（市）、区人民政府", "在城乡规划和建设中融入汝瓷文化特色，将汝瓷文化元素应用于公共建筑、公共场所、交通设施等的设计、装饰或者命名，推动汝瓷文化特色小镇、主题公园、特色文化街区等建设", .duty⟩
theorem rule_501c16c9925d_29 (e : Evidence) :
    review check_501c16c9925d_29 e = finding check_501c16c9925d_29.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_29.office check_501c16c9925d_29.remit = .yes :=
  seen_iff check_501c16c9925d_29 e
example : tests check_501c16c9925d_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十条（节选）　市、县（市）、区人民政府应当加强汝瓷知识产权保护，构建汝瓷知识产权服务体系。
机构身份与应办事项记录
-/
def check_501c16c9925d_30 : Rule :=
  ⟨"市、县（市）、区人民政府", "加强汝瓷知识产权保护，构建汝瓷知识产权服务体系", .duty⟩
theorem rule_501c16c9925d_30 (e : Evidence) :
    review check_501c16c9925d_30 e = finding check_501c16c9925d_30.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_30.office check_501c16c9925d_30.remit = .yes :=
  seen_iff check_501c16c9925d_30 e
example : tests check_501c16c9925d_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十一条（节选）　市、县（市）、区人民政府应当加强对汝瓷原材料资源的保护，通过采取总量控制、限量开采、明确适用范围、提高利用率等措施，实现经济效益、资源效益、社会效益和环境效益的统一。
机构身份与应办事项记录
-/
def check_501c16c9925d_31 : Rule :=
  ⟨"市、县（市）、区人民政府", "加强对汝瓷原材料资源的保护，通过采取总量控制、限量开采、明确适用范围、提高利用率等措施，实现经济效益、资源效益、社会效益和环境效益的统一", .duty⟩
theorem rule_501c16c9925d_31 (e : Evidence) :
    review check_501c16c9925d_31 e = finding check_501c16c9925d_31.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_31.office check_501c16c9925d_31.remit = .yes :=
  seen_iff check_501c16c9925d_31 e
example : tests check_501c16c9925d_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《平顶山市汝瓷文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184d2351b322711
原文节选
第三十三条（节选）　市、县（市）、区人民政府应当通过举办汝瓷文化产品交易会等形式，加强对汝瓷文化的宣传。
机构身份与应办事项记录
-/
def check_501c16c9925d_33 : Rule :=
  ⟨"市、县（市）、区人民政府", "通过举办汝瓷文化产品交易会等形式，加强对汝瓷文化的宣传", .duty⟩
theorem rule_501c16c9925d_33 (e : Evidence) :
    review check_501c16c9925d_33 e = finding check_501c16c9925d_33.role true ↔ e.sameCase = true ∧
    e.identity check_501c16c9925d_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_501c16c9925d_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_501c16c9925d_33.office check_501c16c9925d_33.remit = .yes :=
  seen_iff check_501c16c9925d_33 e
example : tests check_501c16c9925d_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

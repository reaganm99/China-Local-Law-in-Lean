import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《陕西省个体工商户和私营企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4248a863bc
原文节选
第三十四条（节选）　任何部门和单位不得违反法律、法规和国务院、省人民政府规定，向个体工商户和私营企业收费、集资和强行摊派。
机构身份与禁止事项记录
-/
def check_2b3f3302ce0d_34 : Rule :=
  ⟨"任何部门和单位", "违反法律、法规和国务院、省人民政府规定，向个体工商户和私营企业收费、集资和强行摊派", .prohibition⟩
theorem rule_2b3f3302ce0d_34 (e : Evidence) :
    review check_2b3f3302ce0d_34 e = finding check_2b3f3302ce0d_34.role true ↔ e.sameCase = true ∧
    e.identity check_2b3f3302ce0d_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2b3f3302ce0d_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2b3f3302ce0d_34.office check_2b3f3302ce0d_34.remit = .yes :=
  seen_iff check_2b3f3302ce0d_34 e
example : tests check_2b3f3302ce0d_34 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第九条（节选）　县级以上人民政府及其有关部门应当坚持以农民为主体，以乡村特色优势资源为依托，挖掘农业农村多重价值，支持、促进农村一二三产业融合发展，因地制宜扶持发展现代种业、种植业、养殖业、农业装备制造业、农产品加工及商贸流通业、农村电商、乡村手工业等涉农产业，培育新产业、新业态、新模式和新型农业经营主体，推进农业与文化、旅游、康养等深度融合，支持创建农村产业融合发展示范园、特色小镇，发展红色旅游、乡村全域旅游。
机构身份与应办事项记录
-/
def check_7d7d74c86e4d_9 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "坚持以农民为主体，以乡村特色优势资源为依托，挖掘农业农村多重价值，支持、促进农村一二三产业融合发展，因地制宜扶持发展现代种业、种植业、养殖业、农业装备制造业、农产品加工及商贸流通业、农村电商、乡村手工业等涉农产业，培育新产业、新业态、新模式和新型农业经营主体，推进农业与文化、旅游、康养等深度融合，支持创建农村产业融合发展示范园、特色小镇，发展红色旅游、乡村全域旅游", .duty⟩
theorem rule_7d7d74c86e4d_9 (e : Evidence) :
    review check_7d7d74c86e4d_9 e = finding check_7d7d74c86e4d_9.role true ↔ e.sameCase = true ∧
    e.identity check_7d7d74c86e4d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7d7d74c86e4d_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7d7d74c86e4d_9.office check_7d7d74c86e4d_9.remit = .yes :=
  seen_iff check_7d7d74c86e4d_9 e
example : tests check_7d7d74c86e4d_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f0daf100b67
原文节选
第二十五条（节选）　县（市、区）和设区的市人力资源社会保障行政部门应当通过政府网站等，将职业中介许可和人力资源服务业务备案的依据、程序、期限、条件、需要提交的材料目录，以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，向社会公布。
机构身份与应办事项记录
-/
def check_0d5e7ec4a0ea_25 : Rule :=
  ⟨"县（市、区）和设区的市人力资源社会保障行政部门", "通过政府网站等，将职业中介许可和人力资源服务业务备案的依据、程序、期限、条件、需要提交的材料目录，以及取得行政许可或者经过备案的经营性人力资源服务机构名单及其变更、延续等情况，向社会公布", .duty⟩
theorem rule_0d5e7ec4a0ea_25 (e : Evidence) :
    review check_0d5e7ec4a0ea_25 e = finding check_0d5e7ec4a0ea_25.role true ↔ e.sameCase = true ∧
    e.identity check_0d5e7ec4a0ea_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d5e7ec4a0ea_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d5e7ec4a0ea_25.office check_0d5e7ec4a0ea_25.remit = .yes :=
  seen_iff check_0d5e7ec4a0ea_25 e
example : tests check_0d5e7ec4a0ea_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第八条（节选）　常务委员会应当在省人民代表大会会议举行的二十日前，将开会日期、地点和建议会议讨论的主要事项通知代表。
机构身份与应办事项记录
-/
def check_39dd36ea59f5_8 : Rule :=
  ⟨"常务委员会", "在省人民代表大会会议举行的二十日前，将开会日期、地点和建议会议讨论的主要事项通知代表", .duty⟩
theorem rule_39dd36ea59f5_8 (e : Evidence) :
    review check_39dd36ea59f5_8 e = finding check_39dd36ea59f5_8.role true ↔ e.sameCase = true ∧
    e.identity check_39dd36ea59f5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_39dd36ea59f5_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_39dd36ea59f5_8.office check_39dd36ea59f5_8.remit = .yes :=
  seen_iff check_39dd36ea59f5_8 e
example : tests check_39dd36ea59f5_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第五条（节选）　县级以上人民政府司法行政部门主管本行政区域内的人民调解工作。
机构身份与职责记录
-/
def check_5f75d21c9deb_5 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "本行政区域内的人民调解工作", .responsible⟩
theorem rule_5f75d21c9deb_5 (e : Evidence) :
    review check_5f75d21c9deb_5 e = finding check_5f75d21c9deb_5.role true ↔ e.sameCase = true ∧
    e.identity check_5f75d21c9deb_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f75d21c9deb_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f75d21c9deb_5.office check_5f75d21c9deb_5.remit = .yes :=
  seen_iff check_5f75d21c9deb_5 e
example : tests check_5f75d21c9deb_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十三条（节选）　人力资源和社会保障行政部门在查处举报投诉用人单位侵害劳动者合法劳动报酬权益的案件时,用人单位应当在规定的期限内提供有关工资支付的凭证,逾期不能提供或者拒绝提供的,人力资源和社会保障行政部门按照劳动者提供的凭证对工资金额直接认定。
机构身份与应办事项记录
-/
def check_0abbfd823baa_33 : Rule :=
  ⟨"人力资源和社会保障行政部门在查处举报投诉用人单位侵害劳动者合法劳动报酬权益的案件时,用人单位", "在规定的期限内提供有关工资支付的凭证,逾期不能提供或者拒绝提供的,人力资源和社会保障行政部门按照劳动者提供的凭证对工资金额直接认定", .duty⟩
theorem rule_0abbfd823baa_33 (e : Evidence) :
    review check_0abbfd823baa_33 e = finding check_0abbfd823baa_33.role true ↔ e.sameCase = true ∧
    e.identity check_0abbfd823baa_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abbfd823baa_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abbfd823baa_33.office check_0abbfd823baa_33.remit = .yes :=
  seen_iff check_0abbfd823baa_33 e
example : tests check_0abbfd823baa_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十四条（节选）　发包人或者承包人违法将工程发包或者分包给不具备相应资质条件的单位或者个人,该单位或者个人拖欠劳动者工资时,人力资源和社会保障行政部门可以责令发包人或者承包人先予支付。
机构身份与可选事项记录
-/
def check_0abbfd823baa_34 : Rule :=
  ⟨"发包人或者承包人违法将工程发包或者分包给不具备相应资质条件的单位或者个人,该单位或者个人拖欠劳动者工资时,人力资源和社会保障行政部门", "责令发包人或者承包人先予支付", .permission⟩
theorem rule_0abbfd823baa_34 (e : Evidence) :
    review check_0abbfd823baa_34 e = finding check_0abbfd823baa_34.role true ↔ e.sameCase = true ∧
    e.identity check_0abbfd823baa_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0abbfd823baa_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0abbfd823baa_34.office check_0abbfd823baa_34.remit = .yes :=
  seen_iff check_0abbfd823baa_34 e
example : tests check_0abbfd823baa_34 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十条（节选）　县级以上交通运输主管部门及其公路管理机构负责公路出行信息管理工作，及时发布公路出行信息。
机构身份与职责记录
-/
def check_d932bb9df816_50 : Rule :=
  ⟨"县级以上交通运输主管部门及其公路管理机构", "公路出行信息管理工作，及时发布公路出行信息", .responsible⟩
theorem rule_d932bb9df816_50 (e : Evidence) :
    review check_d932bb9df816_50 e = finding check_d932bb9df816_50.role true ↔ e.sameCase = true ∧
    e.identity check_d932bb9df816_50.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d932bb9df816_50.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d932bb9df816_50.office check_d932bb9df816_50.remit = .yes :=
  seen_iff check_d932bb9df816_50 e
example : tests check_d932bb9df816_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十八条（节选）　城镇绿化主管部门和镇人民政府负责城镇绿地建设的监督检查，协调解决城镇绿地建设中的问题，并对绿地建设给予指导。
机构身份与职责记录
-/
def check_71781dd3b785_18 : Rule :=
  ⟨"城镇绿化主管部门和镇人民政府", "城镇绿地建设的监督检查，协调解决城镇绿地建设中的问题，并对绿地建设给予指导", .responsible⟩
theorem rule_71781dd3b785_18 (e : Evidence) :
    review check_71781dd3b785_18 e = finding check_71781dd3b785_18.role true ↔ e.sameCase = true ∧
    e.identity check_71781dd3b785_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_71781dd3b785_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_71781dd3b785_18.office check_71781dd3b785_18.remit = .yes :=
  seen_iff check_71781dd3b785_18 e
example : tests check_71781dd3b785_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十二条（节选）　机关、事业单位和大型企业不得利用行政权力或者市场优势地位，强迫中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件，签订不平等协议，违约拖欠中小企业的货物、工程、服务款项。
机构身份与禁止事项记录
-/
def check_4bdb5d66fb2b_52 : Rule :=
  ⟨"机关、事业单位和大型企业", "利用行政权力或者市场优势地位，强迫中小企业接受不合理的付款期限、方式、条件和违约责任等交易条件，签订不平等协议，违约拖欠中小企业的货物、工程、服务款项", .prohibition⟩
theorem rule_4bdb5d66fb2b_52 (e : Evidence) :
    review check_4bdb5d66fb2b_52 e = finding check_4bdb5d66fb2b_52.role true ↔ e.sameCase = true ∧
    e.identity check_4bdb5d66fb2b_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4bdb5d66fb2b_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4bdb5d66fb2b_52.office check_4bdb5d66fb2b_52.remit = .yes :=
  seen_iff check_4bdb5d66fb2b_52 e
example : tests check_4bdb5d66fb2b_52 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十六条（节选）　有批准权的人民政府应当对征收土地的必要性、合理性、符合《中华人民共和国土地管理法》第四十五条规定的为了公共利益确需征收土地的情形以及是否符合法定程序进行审查。
机构身份与应办事项记录
-/
def check_1882bff3fd14_36 : Rule :=
  ⟨"有批准权的人民政府", "对征收土地的必要性、合理性、符合《中华人民共和国土地管理法》第四十五条规定的为了公共利益确需征收土地的情形以及是否符合法定程序进行审查", .duty⟩
theorem rule_1882bff3fd14_36 (e : Evidence) :
    review check_1882bff3fd14_36 e = finding check_1882bff3fd14_36.role true ↔ e.sameCase = true ∧
    e.identity check_1882bff3fd14_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1882bff3fd14_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1882bff3fd14_36.office check_1882bff3fd14_36.remit = .yes :=
  seen_iff check_1882bff3fd14_36 e
example : tests check_1882bff3fd14_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十九条（节选）　职业学校、职业培训机构应当面向新业态、新职业、新岗位，创新职业技能培训模式，强化就业导向，科学合理设置专业课程和培训内容，将职业道德、人文素养教育贯穿培训全过程，突出实际操作技能，开展订单式培训、定向培训、定岗培训等，增强职业培训的针对性和有效性，服务全民终身学习和技能型社会建设。
机构身份与应办事项记录
-/
def check_732fcf0854bd_29 : Rule :=
  ⟨"职业学校、职业培训机构", "面向新业态、新职业、新岗位，创新职业技能培训模式，强化就业导向，科学合理设置专业课程和培训内容，将职业道德、人文素养教育贯穿培训全过程，突出实际操作技能，开展订单式培训、定向培训、定岗培训等，增强职业培训的针对性和有效性，服务全民终身学习和技能型社会建设", .duty⟩
theorem rule_732fcf0854bd_29 (e : Evidence) :
    review check_732fcf0854bd_29 e = finding check_732fcf0854bd_29.role true ↔ e.sameCase = true ∧
    e.identity check_732fcf0854bd_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_732fcf0854bd_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_732fcf0854bd_29.office check_732fcf0854bd_29.remit = .yes :=
  seen_iff check_732fcf0854bd_29 e
example : tests check_732fcf0854bd_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第五十六条（节选）　县级以上人力资源和社会保障行政部门应当对本条例的实施情况进行监督检查，建立健全举报投诉制度，及时受理和依法查处违反本条例的行为。
机构身份与应办事项记录
-/
def check_561be661a124_56 : Rule :=
  ⟨"县级以上人力资源和社会保障行政部门", "对本条例的实施情况进行监督检查，建立健全举报投诉制度，及时受理和依法查处违反本条例的行为", .duty⟩
theorem rule_561be661a124_56 (e : Evidence) :
    review check_561be661a124_56 e = finding check_561be661a124_56.role true ↔ e.sameCase = true ∧
    e.identity check_561be661a124_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_561be661a124_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_561be661a124_56.office check_561be661a124_56.remit = .yes :=
  seen_iff check_561be661a124_56 e
example : tests check_561be661a124_56 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第五条（节选）　县级以上总工会负责本行政区域内的工会劳动法律监督工作。
机构身份与职责记录
-/
def check_30978083a6d0_5 : Rule :=
  ⟨"县级以上总工会", "本行政区域内的工会劳动法律监督工作", .responsible⟩
theorem rule_30978083a6d0_5 (e : Evidence) :
    review check_30978083a6d0_5 e = finding check_30978083a6d0_5.role true ↔ e.sameCase = true ∧
    e.identity check_30978083a6d0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_30978083a6d0_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_30978083a6d0_5.office check_30978083a6d0_5.remit = .yes :=
  seen_iff check_30978083a6d0_5 e
example : tests check_30978083a6d0_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第二十七条（节选）　县级以上爱卫会和乡（镇）人民政府、街道办事处可以聘任专、兼职爱国卫生监督员，负责所属辖区的社会卫生监督，对社会卫生情况及时向爱卫会、乡（镇）人民政府或街道办事处反映，对违反社会卫生管理的行为进行制止并协助有关部门查处。
机构身份与可选事项记录
-/
def check_ac633ebc2004_27 : Rule :=
  ⟨"县级以上爱卫会和乡（镇）人民政府、街道办事处", "聘任专、兼职爱国卫生监督员，负责所属辖区的社会卫生监督，对社会卫生情况及时向爱卫会、乡（镇）人民政府或街道办事处反映，对违反社会卫生管理的行为进行制止并协助有关部门查处", .permission⟩
theorem rule_ac633ebc2004_27 (e : Evidence) :
    review check_ac633ebc2004_27 e = finding check_ac633ebc2004_27.role true ↔ e.sameCase = true ∧
    e.identity check_ac633ebc2004_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ac633ebc2004_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ac633ebc2004_27.office check_ac633ebc2004_27.remit = .yes :=
  seen_iff check_ac633ebc2004_27 e
example : tests check_ac633ebc2004_27 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第二十六条（节选）　邮政企业负责免费查询，并按规定的期限将查询结果通知查询人。
机构身份与职责记录
-/
def check_1dd78c77459d_26 : Rule :=
  ⟨"邮政企业", "免费查询，并按规定的期限将查询结果通知查询人", .responsible⟩
theorem rule_1dd78c77459d_26 (e : Evidence) :
    review check_1dd78c77459d_26 e = finding check_1dd78c77459d_26.role true ↔ e.sameCase = true ∧
    e.identity check_1dd78c77459d_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1dd78c77459d_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1dd78c77459d_26.office check_1dd78c77459d_26.remit = .yes :=
  seen_iff check_1dd78c77459d_26 e
example : tests check_1dd78c77459d_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

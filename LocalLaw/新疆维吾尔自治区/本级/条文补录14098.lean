import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第二十六条（节选）　铁路运输企业应当在列车、车站等场所公告铁路安全管理规定。
机构身份与应办事项记录
-/
def check_4dbc59060259_26 : Rule :=
  ⟨"铁路运输企业", "在列车、车站等场所公告铁路安全管理规定", .duty⟩
theorem rule_4dbc59060259_26 (e : Evidence) :
    review check_4dbc59060259_26 e = finding check_4dbc59060259_26.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_26.office check_4dbc59060259_26.remit = .yes :=
  seen_iff check_4dbc59060259_26 e
example : tests check_4dbc59060259_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十一条（节选）　铁路运输企业有权对填报的货物、包裹的品名、重量、数量进行检查。
机构身份与权利行使记录
-/
def check_4dbc59060259_31 : Rule :=
  ⟨"铁路运输企业", "对填报的货物、包裹的品名、重量、数量进行检查", .entitlement⟩
theorem rule_4dbc59060259_31 (e : Evidence) :
    review check_4dbc59060259_31 e = finding check_4dbc59060259_31.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_31.office check_4dbc59060259_31.remit = .yes :=
  seen_iff check_4dbc59060259_31 e
example : tests check_4dbc59060259_31 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第三十三条（节选）　铁路运输企业应当配合海关、边防检查等部门加强对中欧班列和中亚班列等国际列车、铁路口岸跨境人员、进出口货物的联合检查，提升口岸通行效率，为共建“一带一路”提供服务保障。
机构身份与应办事项记录
-/
def check_4dbc59060259_33 : Rule :=
  ⟨"铁路运输企业", "配合海关、边防检查等部门加强对中欧班列和中亚班列等国际列车、铁路口岸跨境人员、进出口货物的联合检查，提升口岸通行效率，为共建“一带一路”提供服务保障", .duty⟩
theorem rule_4dbc59060259_33 (e : Evidence) :
    review check_4dbc59060259_33 e = finding check_4dbc59060259_33.role true ↔ e.sameCase = true ∧
    e.identity check_4dbc59060259_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4dbc59060259_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4dbc59060259_33.office check_4dbc59060259_33.remit = .yes :=
  seen_iff check_4dbc59060259_33 e
example : tests check_4dbc59060259_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四条（节选）　用人单位应当依法建立健全集体协商和集体合同制度。
机构身份与应办事项记录
-/
def check_505ecf508649_4 : Rule :=
  ⟨"用人单位", "依法建立健全集体协商和集体合同制度", .duty⟩
theorem rule_505ecf508649_4 (e : Evidence) :
    review check_505ecf508649_4 e = finding check_505ecf508649_4.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_4.office check_505ecf508649_4.remit = .yes :=
  seen_iff check_505ecf508649_4 e
example : tests check_505ecf508649_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十一条（节选）　用人单位工会可以根据职工意见和用人单位的具体情况决定是否向用人单位提出集体协商要求。
机构身份与可选事项记录
-/
def check_505ecf508649_11 : Rule :=
  ⟨"用人单位工会", "根据职工意见和用人单位的具体情况决定是否向用人单位提出集体协商要求", .permission⟩
theorem rule_505ecf508649_11 (e : Evidence) :
    review check_505ecf508649_11 e = finding check_505ecf508649_11.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_11.office check_505ecf508649_11.remit = .yes :=
  seen_iff check_505ecf508649_11 e
example : tests check_505ecf508649_11 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十四条（节选）　职工方和用人单位应当在集体协商会议召开五日前，向对方提供协商方案以及相关资料，并保证其真实性、完整性、有效性。
机构身份与应办事项记录
-/
def check_505ecf508649_14 : Rule :=
  ⟨"职工方和用人单位", "在集体协商会议召开五日前，向对方提供协商方案以及相关资料，并保证其真实性、完整性、有效性", .duty⟩
theorem rule_505ecf508649_14 (e : Evidence) :
    review check_505ecf508649_14 e = finding check_505ecf508649_14.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_14.office check_505ecf508649_14.remit = .yes :=
  seen_iff check_505ecf508649_14 e
example : tests check_505ecf508649_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第二十六条（节选）　县级以上地方工会应当建立集体协商指导员队伍，在熟悉劳动关系领域工作并具备一定协商谈判能力和技巧的专业人员中聘任集体协商指导员，并加强对集体协商指导员的培训、考核和监督。
机构身份与应办事项记录
-/
def check_505ecf508649_26 : Rule :=
  ⟨"县级以上地方工会", "建立集体协商指导员队伍，在熟悉劳动关系领域工作并具备一定协商谈判能力和技巧的专业人员中聘任集体协商指导员，并加强对集体协商指导员的培训、考核和监督", .duty⟩
theorem rule_505ecf508649_26 (e : Evidence) :
    review check_505ecf508649_26 e = finding check_505ecf508649_26.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_26.office check_505ecf508649_26.remit = .yes :=
  seen_iff check_505ecf508649_26 e
example : tests check_505ecf508649_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十一条（节选）　用人单位应当在集体合同生效之日起五日内，向全体职工公布。
机构身份与应办事项记录
-/
def check_505ecf508649_31 : Rule :=
  ⟨"用人单位", "在集体合同生效之日起五日内，向全体职工公布", .duty⟩
theorem rule_505ecf508649_31 (e : Evidence) :
    review check_505ecf508649_31 e = finding check_505ecf508649_31.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_31.office check_505ecf508649_31.remit = .yes :=
  seen_iff check_505ecf508649_31 e
example : tests check_505ecf508649_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十八条（节选）　区域性、行业性工会可以组织职工与企业代表就区域、行业内具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同。
机构身份与可选事项记录
-/
def check_505ecf508649_38 : Rule :=
  ⟨"区域性、行业性工会", "组织职工与企业代表就区域、行业内具有共性特点的劳动条件、劳动报酬等标准开展区域性、行业性集体协商，订立区域性、行业性集体合同", .permission⟩
theorem rule_505ecf508649_38 (e : Evidence) :
    review check_505ecf508649_38 e = finding check_505ecf508649_38.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_38.office check_505ecf508649_38.remit = .yes :=
  seen_iff check_505ecf508649_38 e
example : tests check_505ecf508649_38 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第四十二条（节选）　县级以上人民政府人力资源和社会保障行政部门应当将用人单位开展集体协商、签订和履行集体合同情况纳入劳动保障监察范围，记入劳动保障守法诚信档案，及时纠正和查处用人单位违法行为，并依法向社会公布。
机构身份与应办事项记录
-/
def check_505ecf508649_42 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门", "将用人单位开展集体协商、签订和履行集体合同情况纳入劳动保障监察范围，记入劳动保障守法诚信档案，及时纠正和查处用人单位违法行为，并依法向社会公布", .duty⟩
theorem rule_505ecf508649_42 (e : Evidence) :
    review check_505ecf508649_42 e = finding check_505ecf508649_42.role true ↔ e.sameCase = true ∧
    e.identity check_505ecf508649_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_505ecf508649_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_505ecf508649_42.office check_505ecf508649_42.remit = .yes :=
  seen_iff check_505ecf508649_42 e
example : tests check_505ecf508649_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十四条（节选）　企业工会应当帮助、指导劳动者与企业签订劳动合同。
机构身份与应办事项记录
-/
def check_f13fb516ab1d_14 : Rule :=
  ⟨"企业工会", "帮助、指导劳动者与企业签订劳动合同", .duty⟩
theorem rule_f13fb516ab1d_14 (e : Evidence) :
    review check_f13fb516ab1d_14 e = finding check_f13fb516ab1d_14.role true ↔ e.sameCase = true ∧
    e.identity check_f13fb516ab1d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f13fb516ab1d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f13fb516ab1d_14.office check_f13fb516ab1d_14.remit = .yes :=
  seen_iff check_f13fb516ab1d_14 e
example : tests check_f13fb516ab1d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第十七条（节选）　县级以上人民政府可以结合当地实际情况和需要，通过多种途径和方式确定家庭教育指导机构。
机构身份与可选事项记录
-/
def check_6ebf0ceac28a_17 : Rule :=
  ⟨"县级以上人民政府", "结合当地实际情况和需要，通过多种途径和方式确定家庭教育指导机构", .permission⟩
theorem rule_6ebf0ceac28a_17 (e : Evidence) :
    review check_6ebf0ceac28a_17 e = finding check_6ebf0ceac28a_17.role true ↔ e.sameCase = true ∧
    e.identity check_6ebf0ceac28a_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ebf0ceac28a_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ebf0ceac28a_17.office check_6ebf0ceac28a_17.remit = .yes :=
  seen_iff check_6ebf0ceac28a_17 e
example : tests check_6ebf0ceac28a_17 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十一条（节选）　未成年人的父母或者其他监护人、学校应当加强与有严重不良行为的未成年人日常心理、行为等方面的沟通，强化家庭监护和学校教育的协作配合，防止未成年人脱离与家庭、学校的联系。
机构身份与应办事项记录
-/
def check_6ebf0ceac28a_31 : Rule :=
  ⟨"未成年人的父母或者其他监护人、学校", "加强与有严重不良行为的未成年人日常心理、行为等方面的沟通，强化家庭监护和学校教育的协作配合，防止未成年人脱离与家庭、学校的联系", .duty⟩
theorem rule_6ebf0ceac28a_31 (e : Evidence) :
    review check_6ebf0ceac28a_31 e = finding check_6ebf0ceac28a_31.role true ↔ e.sameCase = true ∧
    e.identity check_6ebf0ceac28a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6ebf0ceac28a_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6ebf0ceac28a_31.office check_6ebf0ceac28a_31.remit = .yes :=
  seen_iff check_6ebf0ceac28a_31 e
example : tests check_6ebf0ceac28a_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第八条（节选）　行业协会应当加强行业自律,引导食品小作坊、小餐饮店、小食杂店和食品摊贩合法生产经营，宣传、普及食品安全及相关法律知识，引导公众树立科学的消费理念和健康的饮食方式。
机构身份与应办事项记录
-/
def check_60dd0b435128_8 : Rule :=
  ⟨"行业协会", "加强行业自律,引导食品小作坊、小餐饮店、小食杂店和食品摊贩合法生产经营，宣传、普及食品安全及相关法律知识，引导公众树立科学的消费理念和健康的饮食方式", .duty⟩
theorem rule_60dd0b435128_8 (e : Evidence) :
    review check_60dd0b435128_8 e = finding check_60dd0b435128_8.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_8.office check_60dd0b435128_8.remit = .yes :=
  seen_iff check_60dd0b435128_8 e
example : tests check_60dd0b435128_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当如实记录经营者的姓名、住址、联系方式、经营种类、经营地点等信息，并将备案信息通报所在地县（市、区）市场监督管理部门和城市管理行政执法部门。
机构身份与应办事项记录
-/
def check_60dd0b435128_30 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "如实记录经营者的姓名、住址、联系方式、经营种类、经营地点等信息，并将备案信息通报所在地县（市、区）市场监督管理部门和城市管理行政执法部门", .duty⟩
theorem rule_60dd0b435128_30 (e : Evidence) :
    review check_60dd0b435128_30 e = finding check_60dd0b435128_30.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_30.office check_60dd0b435128_30.remit = .yes :=
  seen_iff check_60dd0b435128_30 e
example : tests check_60dd0b435128_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十三条（节选）　县级以上人民政府应当加强对食品小作坊、小餐饮店、小食杂店和食品摊贩食品安全监督管理工作的领导，将食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理纳入本行政区域的食品安全年度监督管理计划，并组织实施。
机构身份与应办事项记录
-/
def check_60dd0b435128_33 : Rule :=
  ⟨"县级以上人民政府", "加强对食品小作坊、小餐饮店、小食杂店和食品摊贩食品安全监督管理工作的领导，将食品小作坊、小餐饮店、小食杂店和食品摊贩的监督管理纳入本行政区域的食品安全年度监督管理计划，并组织实施", .duty⟩
theorem rule_60dd0b435128_33 (e : Evidence) :
    review check_60dd0b435128_33 e = finding check_60dd0b435128_33.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_33.office check_60dd0b435128_33.remit = .yes :=
  seen_iff check_60dd0b435128_33 e
example : tests check_60dd0b435128_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十六条（节选）　乡(镇)人民政府、街道办事处应当建立食品安全监督员、协管员、信息员队伍，协助市场监督管理部门开展工作。
机构身份与应办事项记录
-/
def check_60dd0b435128_36 : Rule :=
  ⟨"乡(镇)人民政府、街道办事处", "建立食品安全监督员、协管员、信息员队伍，协助市场监督管理部门开展工作", .duty⟩
theorem rule_60dd0b435128_36 (e : Evidence) :
    review check_60dd0b435128_36 e = finding check_60dd0b435128_36.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_36.office check_60dd0b435128_36.remit = .yes :=
  seen_iff check_60dd0b435128_36 e
example : tests check_60dd0b435128_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十八条（节选）　县级以上人民政府市场监督管理部门应当采取重点检查与随机抽取被检查对象、随机选派检查人员抽查相结合的方式，对食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营的食品进行监督抽查，并及时向社会公布抽查结果。
机构身份与应办事项记录
-/
def check_60dd0b435128_38 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "采取重点检查与随机抽取被检查对象、随机选派检查人员抽查相结合的方式，对食品小作坊、小餐饮店、小食杂店和食品摊贩生产经营的食品进行监督抽查，并及时向社会公布抽查结果", .duty⟩
theorem rule_60dd0b435128_38 (e : Evidence) :
    review check_60dd0b435128_38 e = finding check_60dd0b435128_38.role true ↔ e.sameCase = true ∧
    e.identity check_60dd0b435128_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_60dd0b435128_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_60dd0b435128_38.office check_60dd0b435128_38.remit = .yes :=
  seen_iff check_60dd0b435128_38 e
example : tests check_60dd0b435128_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四条（节选）　高速公路沿线州、市（地）人民政府（行政公署）、县（市、区）人民政府应当将高速公路发展纳入本级国民经济和社会发展规划，科学规划商贸、物流、文化旅游等产业布局，促进本地经济社会发展与高速公路规划、建设和运营相协调。
机构身份与应办事项记录
-/
def check_da3c012ad40b_4 : Rule :=
  ⟨"高速公路沿线州、市（地）人民政府（行政公署）、县（市、区）人民政府", "将高速公路发展纳入本级国民经济和社会发展规划，科学规划商贸、物流、文化旅游等产业布局，促进本地经济社会发展与高速公路规划、建设和运营相协调", .duty⟩
theorem rule_da3c012ad40b_4 (e : Evidence) :
    review check_da3c012ad40b_4 e = finding check_da3c012ad40b_4.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_4.office check_da3c012ad40b_4.remit = .yes :=
  seen_iff check_da3c012ad40b_4 e
example : tests check_da3c012ad40b_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十条（节选）　交通运输主管部门、高速公路经营者应当公布投诉举报电话，接受社会监督。
机构身份与应办事项记录
-/
def check_da3c012ad40b_10 : Rule :=
  ⟨"交通运输主管部门、高速公路经营者", "公布投诉举报电话，接受社会监督", .duty⟩
theorem rule_da3c012ad40b_10 (e : Evidence) :
    review check_da3c012ad40b_10 e = finding check_da3c012ad40b_10.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_10.office check_da3c012ad40b_10.remit = .yes :=
  seen_iff check_da3c012ad40b_10 e
example : tests check_da3c012ad40b_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十六条（节选）　高速公路经营者可以根据不同时段、路段、方向、车型、支付方式以及出入口等情形，向自治区人民政府交通运输主管部门申请实行差异化收费，促进路网流量均衡和物流提质降本增效。
机构身份与可选事项记录
-/
def check_da3c012ad40b_26 : Rule :=
  ⟨"高速公路经营者", "根据不同时段、路段、方向、车型、支付方式以及出入口等情形，向自治区人民政府交通运输主管部门申请实行差异化收费，促进路网流量均衡和物流提质降本增效", .permission⟩
theorem rule_da3c012ad40b_26 (e : Evidence) :
    review check_da3c012ad40b_26 e = finding check_da3c012ad40b_26.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_26.office check_da3c012ad40b_26.remit = .yes :=
  seen_iff check_da3c012ad40b_26 e
example : tests check_da3c012ad40b_26 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十七条（节选）　高速公路经营者应当按照国家和自治区有关规定，建设联网电子不停车收费、移动支付等智能收费系统，提高通行效率，并配备相应工作人员，确保智能收费系统发生故障时，车辆顺利通行。
机构身份与应办事项记录
-/
def check_da3c012ad40b_27 : Rule :=
  ⟨"高速公路经营者", "按照国家和自治区有关规定，建设联网电子不停车收费、移动支付等智能收费系统，提高通行效率，并配备相应工作人员，确保智能收费系统发生故障时，车辆顺利通行", .duty⟩
theorem rule_da3c012ad40b_27 (e : Evidence) :
    review check_da3c012ad40b_27 e = finding check_da3c012ad40b_27.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_27.office check_da3c012ad40b_27.remit = .yes :=
  seen_iff check_da3c012ad40b_27 e
example : tests check_da3c012ad40b_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十二条（节选）　高速公路管理机构应当按照国家和自治区有关规定，对高速公路服务区运营进行监督管理。
机构身份与应办事项记录
-/
def check_da3c012ad40b_32 : Rule :=
  ⟨"高速公路管理机构", "按照国家和自治区有关规定，对高速公路服务区运营进行监督管理", .duty⟩
theorem rule_da3c012ad40b_32 (e : Evidence) :
    review check_da3c012ad40b_32 e = finding check_da3c012ad40b_32.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_32.office check_da3c012ad40b_32.remit = .yes :=
  seen_iff check_da3c012ad40b_32 e
example : tests check_da3c012ad40b_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十三条（节选）　高速公路经营者应当根据高速公路流量和车型结构，科学调整客、货车位占比。
机构身份与应办事项记录
-/
def check_da3c012ad40b_33 : Rule :=
  ⟨"高速公路经营者", "根据高速公路流量和车型结构，科学调整客、货车位占比", .duty⟩
theorem rule_da3c012ad40b_33 (e : Evidence) :
    review check_da3c012ad40b_33 e = finding check_da3c012ad40b_33.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_33.office check_da3c012ad40b_33.remit = .yes :=
  seen_iff check_da3c012ad40b_33 e
example : tests check_da3c012ad40b_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第三十六条（节选）　高速公路经营者应当运用科技创新手段优化鲜活农产品运输绿色通道查验方式，依托进出疆大通道、服务区以及农产品货运枢纽进行集中查验，与源头集散市场等相关单位共享车货信息，实行查验结果互认，降低出入收费站时的查验频次，提升运输服务质效。
机构身份与应办事项记录
-/
def check_da3c012ad40b_36 : Rule :=
  ⟨"高速公路经营者", "运用科技创新手段优化鲜活农产品运输绿色通道查验方式，依托进出疆大通道、服务区以及农产品货运枢纽进行集中查验，与源头集散市场等相关单位共享车货信息，实行查验结果互认，降低出入收费站时的查验频次，提升运输服务质效", .duty⟩
theorem rule_da3c012ad40b_36 (e : Evidence) :
    review check_da3c012ad40b_36 e = finding check_da3c012ad40b_36.role true ↔ e.sameCase = true ∧
    e.identity check_da3c012ad40b_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da3c012ad40b_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da3c012ad40b_36.office check_da3c012ad40b_36.remit = .yes :=
  seen_iff check_da3c012ad40b_36 e
example : tests check_da3c012ad40b_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第二十条（节选）　开发区内的企业应当设立完整的会计帐簿，并依照规定向开发区有关部门报送统计、会计报表和企业年检报告，自觉接受相关部门的指导监督。
机构身份与应办事项记录
-/
def check_a07bc7351f03_20 : Rule :=
  ⟨"开发区内的企业", "设立完整的会计帐簿，并依照规定向开发区有关部门报送统计、会计报表和企业年检报告，自觉接受相关部门的指导监督", .duty⟩
theorem rule_a07bc7351f03_20 (e : Evidence) :
    review check_a07bc7351f03_20 e = finding check_a07bc7351f03_20.role true ↔ e.sameCase = true ∧
    e.identity check_a07bc7351f03_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a07bc7351f03_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a07bc7351f03_20.office check_a07bc7351f03_20.remit = .yes :=
  seen_iff check_a07bc7351f03_20 e
example : tests check_a07bc7351f03_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第十八条（节选）　开发区内的企业应当设立会计账簿，按规定向管委会报送统计、会计报表，并自觉接受有关部门的监督。
机构身份与应办事项记录
-/
def check_5e04ada246c0_18 : Rule :=
  ⟨"开发区内的企业", "设立会计账簿，按规定向管委会报送统计、会计报表，并自觉接受有关部门的监督", .duty⟩
theorem rule_5e04ada246c0_18 (e : Evidence) :
    review check_5e04ada246c0_18 e = finding check_5e04ada246c0_18.role true ↔ e.sameCase = true ∧
    e.identity check_5e04ada246c0_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5e04ada246c0_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5e04ada246c0_18.office check_5e04ada246c0_18.remit = .yes :=
  seen_iff check_5e04ada246c0_18 e
example : tests check_5e04ada246c0_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

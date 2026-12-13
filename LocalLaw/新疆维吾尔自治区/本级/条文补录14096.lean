import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十一条（节选）　县级以上人民政府以及有关部门应当将公共厕所、污水处理、供排水等公共卫生设施建设纳入国土空间规划、环境卫生专项规划等，加强城乡公共卫生设施建设。
机构身份与应办事项记录
-/
def check_a50b22545b23_11 : Rule :=
  ⟨"县级以上人民政府以及有关部门", "将公共厕所、污水处理、供排水等公共卫生设施建设纳入国土空间规划、环境卫生专项规划等，加强城乡公共卫生设施建设", .duty⟩
theorem rule_a50b22545b23_11 (e : Evidence) :
    review check_a50b22545b23_11 e = finding check_a50b22545b23_11.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_11.office check_a50b22545b23_11.remit = .yes :=
  seen_iff check_a50b22545b23_11 e
example : tests check_a50b22545b23_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十二条（节选）　各级人民政府应当建立环境卫生管理长效机制，开展城乡环境卫生整治，统筹治理老旧小区、城中村、城乡接合部、背街小巷等重点区域的环境卫生。
机构身份与应办事项记录
-/
def check_a50b22545b23_12 : Rule :=
  ⟨"各级人民政府", "建立环境卫生管理长效机制，开展城乡环境卫生整治，统筹治理老旧小区、城中村、城乡接合部、背街小巷等重点区域的环境卫生", .duty⟩
theorem rule_a50b22545b23_12 (e : Evidence) :
    review check_a50b22545b23_12 e = finding check_a50b22545b23_12.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_12.office check_a50b22545b23_12.remit = .yes :=
  seen_iff check_a50b22545b23_12 e
example : tests check_a50b22545b23_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十四条（节选）　各级人民政府应当加强城乡生活垃圾基础设施建设，推行生活垃圾源头减量和分类投放，实现生活垃圾处理的减量化、资源化和无害化。
机构身份与应办事项记录
-/
def check_a50b22545b23_14 : Rule :=
  ⟨"各级人民政府", "加强城乡生活垃圾基础设施建设，推行生活垃圾源头减量和分类投放，实现生活垃圾处理的减量化、资源化和无害化", .duty⟩
theorem rule_a50b22545b23_14 (e : Evidence) :
    review check_a50b22545b23_14 e = finding check_a50b22545b23_14.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_14.office check_a50b22545b23_14.remit = .yes :=
  seen_iff check_a50b22545b23_14 e
example : tests check_a50b22545b23_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十九条（节选）　施工单位应当加强对建筑工地的卫生管理，配备专（兼）职人员负责卫生工作，采取措施抑制扬尘、降低噪声，及时清运处置建筑土方、工程渣土、建筑垃圾。
机构身份与应办事项记录
-/
def check_a50b22545b23_19 : Rule :=
  ⟨"施工单位", "加强对建筑工地的卫生管理，配备专（兼）职人员负责卫生工作，采取措施抑制扬尘、降低噪声，及时清运处置建筑土方、工程渣土、建筑垃圾", .duty⟩
theorem rule_a50b22545b23_19 (e : Evidence) :
    review check_a50b22545b23_19 e = finding check_a50b22545b23_19.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_19.office check_a50b22545b23_19.remit = .yes :=
  seen_iff check_a50b22545b23_19 e
example : tests check_a50b22545b23_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十二条（节选）　各级人民政府应当组织开展健康教育与促进活动，普及健康科学知识，向公众提供科学、准确的健康信息，提高全民健康素养。
机构身份与应办事项记录
-/
def check_a50b22545b23_22 : Rule :=
  ⟨"各级人民政府", "组织开展健康教育与促进活动，普及健康科学知识，向公众提供科学、准确的健康信息，提高全民健康素养", .duty⟩
theorem rule_a50b22545b23_22 (e : Evidence) :
    review check_a50b22545b23_22 e = finding check_a50b22545b23_22.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_22.office check_a50b22545b23_22.remit = .yes :=
  seen_iff check_a50b22545b23_22 e
example : tests check_a50b22545b23_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十七条（节选）　各级人民政府以及有关部门应当加强心理健康服务体系建设和规范化管理，加大全民心理健康科普宣传力度，提升心理健康素养，加强对抑郁症、焦虑症等常见精神障碍和心理行为问题的关注、识别和干预。
机构身份与应办事项记录
-/
def check_a50b22545b23_27 : Rule :=
  ⟨"各级人民政府以及有关部门", "加强心理健康服务体系建设和规范化管理，加大全民心理健康科普宣传力度，提升心理健康素养，加强对抑郁症、焦虑症等常见精神障碍和心理行为问题的关注、识别和干预", .duty⟩
theorem rule_a50b22545b23_27 (e : Evidence) :
    review check_a50b22545b23_27 e = finding check_a50b22545b23_27.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_27.office check_a50b22545b23_27.remit = .yes :=
  seen_iff check_a50b22545b23_27 e
example : tests check_a50b22545b23_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十六条（节选）　乡镇人民政府、街道办事处应当组织检查辖区内的爱国卫生工作。
机构身份与应办事项记录
-/
def check_a50b22545b23_36 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "组织检查辖区内的爱国卫生工作", .duty⟩
theorem rule_a50b22545b23_36 (e : Evidence) :
    review check_a50b22545b23_36 e = finding check_a50b22545b23_36.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_36.office check_a50b22545b23_36.remit = .yes :=
  seen_iff check_a50b22545b23_36 e
example : tests check_a50b22545b23_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第三十七条（节选）　县级以上人民政府应当建立健全健康影响评估制度，在制定重大政策、重大规划，实施重大工程项目时，根据实际需要组织开展健康影响评估。
机构身份与应办事项记录
-/
def check_a50b22545b23_37 : Rule :=
  ⟨"县级以上人民政府", "建立健全健康影响评估制度，在制定重大政策、重大规划，实施重大工程项目时，根据实际需要组织开展健康影响评估", .duty⟩
theorem rule_a50b22545b23_37 (e : Evidence) :
    review check_a50b22545b23_37 e = finding check_a50b22545b23_37.role true ↔ e.sameCase = true ∧
    e.identity check_a50b22545b23_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a50b22545b23_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a50b22545b23_37.office check_a50b22545b23_37.remit = .yes :=
  seen_iff check_a50b22545b23_37 e
example : tests check_a50b22545b23_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四条（节选）　县级以上人民政府应当加强对物业管理工作的领导，规范物业管理工作，协调解决物业管理工作中的重大问题，促进物业管理规范化、专业化、市场化发展。
机构身份与应办事项记录
-/
def check_4ff48313a194_4 : Rule :=
  ⟨"县级以上人民政府", "加强对物业管理工作的领导，规范物业管理工作，协调解决物业管理工作中的重大问题，促进物业管理规范化、专业化、市场化发展", .duty⟩
theorem rule_4ff48313a194_4 (e : Evidence) :
    review check_4ff48313a194_4 e = finding check_4ff48313a194_4.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_4.office check_4ff48313a194_4.remit = .yes :=
  seen_iff check_4ff48313a194_4 e
example : tests check_4ff48313a194_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十一条（节选）　物业服务行业协会应当加强行业自律，制定物业服务规范和标准，开展物业服务质量评价，建立和完善物业服务企业及其从业人员的自律制度，督促物业服务企业诚信经营，提高服务质量。
机构身份与应办事项记录
-/
def check_4ff48313a194_11 : Rule :=
  ⟨"物业服务行业协会", "加强行业自律，制定物业服务规范和标准，开展物业服务质量评价，建立和完善物业服务企业及其从业人员的自律制度，督促物业服务企业诚信经营，提高服务质量", .duty⟩
theorem rule_4ff48313a194_11 (e : Evidence) :
    review check_4ff48313a194_11 e = finding check_4ff48313a194_11.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_11.office check_4ff48313a194_11.remit = .yes :=
  seen_iff check_4ff48313a194_11 e
example : tests check_4ff48313a194_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十三条（节选）　县（市、区）人民政府住房城乡建设主管部门应当会同街道办事处、乡镇人民政府，自收到申请之日起二十日内，划分物业管理区域，并书面告知建设单位。
机构身份与应办事项记录
-/
def check_4ff48313a194_13 : Rule :=
  ⟨"县（市、区）人民政府住房城乡建设主管部门", "会同街道办事处、乡镇人民政府，自收到申请之日起二十日内，划分物业管理区域，并书面告知建设单位", .duty⟩
theorem rule_4ff48313a194_13 (e : Evidence) :
    review check_4ff48313a194_13 e = finding check_4ff48313a194_13.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_13.office check_4ff48313a194_13.remit = .yes :=
  seen_iff check_4ff48313a194_13 e
example : tests check_4ff48313a194_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十一条（节选）　业主委员会应当自选举产生之日起三十日内，向物业所在地的街道办事处、乡镇人民政府备案。
机构身份与应办事项记录
-/
def check_4ff48313a194_31 : Rule :=
  ⟨"业主委员会", "自选举产生之日起三十日内，向物业所在地的街道办事处、乡镇人民政府备案", .duty⟩
theorem rule_4ff48313a194_31 (e : Evidence) :
    review check_4ff48313a194_31 e = finding check_4ff48313a194_31.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_31.office check_4ff48313a194_31.remit = .yes :=
  seen_iff check_4ff48313a194_31 e
example : tests check_4ff48313a194_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十二条（节选）　业主委员会应当按照业主大会议事规则的规定及业主大会会议的决定召开会议。
机构身份与应办事项记录
-/
def check_4ff48313a194_32 : Rule :=
  ⟨"业主委员会", "按照业主大会议事规则的规定及业主大会会议的决定召开会议", .duty⟩
theorem rule_4ff48313a194_32 (e : Evidence) :
    review check_4ff48313a194_32 e = finding check_4ff48313a194_32.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_32.office check_4ff48313a194_32.remit = .yes :=
  seen_iff check_4ff48313a194_32 e
example : tests check_4ff48313a194_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十三条（节选）　业主大会会议应当由业主委员会制作书面记录并存档。
机构身份与应办事项记录
-/
def check_4ff48313a194_33 : Rule :=
  ⟨"业主大会会议", "由业主委员会制作书面记录并存档", .duty⟩
theorem rule_4ff48313a194_33 (e : Evidence) :
    review check_4ff48313a194_33 e = finding check_4ff48313a194_33.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_33.office check_4ff48313a194_33.remit = .yes :=
  seen_iff check_4ff48313a194_33 e
example : tests check_4ff48313a194_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十四条（节选）　原业主委员会应当在换届选举结束后十日内将印章、档案资料以及属于全体业主的财物等移交给新一届业主委员会，并配合办理金融机构账户信息更改。
机构身份与应办事项记录
-/
def check_4ff48313a194_34 : Rule :=
  ⟨"原业主委员会", "在换届选举结束后十日内将印章、档案资料以及属于全体业主的财物等移交给新一届业主委员会，并配合办理金融机构账户信息更改", .duty⟩
theorem rule_4ff48313a194_34 (e : Evidence) :
    review check_4ff48313a194_34 e = finding check_4ff48313a194_34.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_34.office check_4ff48313a194_34.remit = .yes :=
  seen_iff check_4ff48313a194_34 e
example : tests check_4ff48313a194_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第三十七条（节选）　物业所在地的街道办事处、乡镇人民政府应当加强对业主自行管理物业的指导和监督。
机构身份与应办事项记录
-/
def check_4ff48313a194_37 : Rule :=
  ⟨"物业所在地的街道办事处、乡镇人民政府", "加强对业主自行管理物业的指导和监督", .duty⟩
theorem rule_4ff48313a194_37 (e : Evidence) :
    review check_4ff48313a194_37 e = finding check_4ff48313a194_37.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_37.office check_4ff48313a194_37.remit = .yes :=
  seen_iff check_4ff48313a194_37 e
example : tests check_4ff48313a194_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十四条（节选）　建设单位应当在新建物业交付使用十五日前，与选聘的物业服务人按照国家有关规定和前期物业服务合同约定，完成对物业共用部位、共用设施设备的承接查验工作，移交相关资料。
机构身份与应办事项记录
-/
def check_4ff48313a194_44 : Rule :=
  ⟨"建设单位", "在新建物业交付使用十五日前，与选聘的物业服务人按照国家有关规定和前期物业服务合同约定，完成对物业共用部位、共用设施设备的承接查验工作，移交相关资料", .duty⟩
theorem rule_4ff48313a194_44 (e : Evidence) :
    review check_4ff48313a194_44 e = finding check_4ff48313a194_44.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_44.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_44.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_44.office check_4ff48313a194_44.remit = .yes :=
  seen_iff check_4ff48313a194_44 e
example : tests check_4ff48313a194_44 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十二条（节选）　接到投诉的单位应当及时处理，并自受理之日起三十日内将处理结果回复投诉人。
机构身份与应办事项记录
-/
def check_4ff48313a194_52 : Rule :=
  ⟨"接到投诉的单位", "及时处理，并自受理之日起三十日内将处理结果回复投诉人", .duty⟩
theorem rule_4ff48313a194_52 (e : Evidence) :
    review check_4ff48313a194_52 e = finding check_4ff48313a194_52.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_52.office check_4ff48313a194_52.remit = .yes :=
  seen_iff check_4ff48313a194_52 e
example : tests check_4ff48313a194_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十三条（节选）　县级以上人民政府住房城乡建设主管部门应当加强对物业服务活动的监督管理，建立健全以业主满意度为主要指标的物业服务质量评价制度、物业服务企业信用评价体系。
机构身份与应办事项记录
-/
def check_4ff48313a194_53 : Rule :=
  ⟨"县级以上人民政府住房城乡建设主管部门", "加强对物业服务活动的监督管理，建立健全以业主满意度为主要指标的物业服务质量评价制度、物业服务企业信用评价体系", .duty⟩
theorem rule_4ff48313a194_53 (e : Evidence) :
    review check_4ff48313a194_53 e = finding check_4ff48313a194_53.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_53.office check_4ff48313a194_53.remit = .yes :=
  seen_iff check_4ff48313a194_53 e
example : tests check_4ff48313a194_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第五十四条（节选）　有关部门不得擅自作出减损物业服务人权益或者增加其义务的决定。
机构身份与禁止事项记录
-/
def check_4ff48313a194_54 : Rule :=
  ⟨"有关部门", "擅自作出减损物业服务人权益或者增加其义务的决定", .prohibition⟩
theorem rule_4ff48313a194_54 (e : Evidence) :
    review check_4ff48313a194_54 e = finding check_4ff48313a194_54.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_54.office check_4ff48313a194_54.remit = .yes :=
  seen_iff check_4ff48313a194_54 e
example : tests check_4ff48313a194_54 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第七十一条（节选）　建设单位应当按照国家和自治区规定的保修范围和保修期限，承担物业保修责任。
机构身份与应办事项记录
-/
def check_4ff48313a194_71 : Rule :=
  ⟨"建设单位", "按照国家和自治区规定的保修范围和保修期限，承担物业保修责任", .duty⟩
theorem rule_4ff48313a194_71 (e : Evidence) :
    review check_4ff48313a194_71 e = finding check_4ff48313a194_71.role true ↔ e.sameCase = true ∧
    e.identity check_4ff48313a194_71.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4ff48313a194_71.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4ff48313a194_71.office check_4ff48313a194_71.remit = .yes :=
  seen_iff check_4ff48313a194_71 e
example : tests check_4ff48313a194_71 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第六条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府应当加强对玛纳斯非物质文化遗产保护工作的组织领导，建立相关名录，并向社会公布，将玛纳斯非物质文化遗产保护纳入国民经济和社会发展规划以及文化和旅游发展规划，将保护所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_f1681b35eb3d_6 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府", "加强对玛纳斯非物质文化遗产保护工作的组织领导，建立相关名录，并向社会公布，将玛纳斯非物质文化遗产保护纳入国民经济和社会发展规划以及文化和旅游发展规划，将保护所需经费列入本级财政预算", .duty⟩
theorem rule_f1681b35eb3d_6 (e : Evidence) :
    review check_f1681b35eb3d_6 e = finding check_f1681b35eb3d_6.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_6.office check_f1681b35eb3d_6.remit = .yes :=
  seen_iff check_f1681b35eb3d_6 e
example : tests check_f1681b35eb3d_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第七条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门负责本行政区域内玛纳斯非物质文化遗产保护工作，依法认定玛纳斯史诗的项目保护单位、代表性传承人。
机构身份与职责记录
-/
def check_f1681b35eb3d_7 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", "本行政区域内玛纳斯非物质文化遗产保护工作，依法认定玛纳斯史诗的项目保护单位、代表性传承人", .responsible⟩
theorem rule_f1681b35eb3d_7 (e : Evidence) :
    review check_f1681b35eb3d_7 e = finding check_f1681b35eb3d_7.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_7.office check_f1681b35eb3d_7.remit = .yes :=
  seen_iff check_f1681b35eb3d_7 e
example : tests check_f1681b35eb3d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十二条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府应当组织开展玛纳斯非物质文化遗产资源调查，进行真实、系统、全面记录，并建立档案。
机构身份与应办事项记录
-/
def check_f1681b35eb3d_12 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府", "组织开展玛纳斯非物质文化遗产资源调查，进行真实、系统、全面记录，并建立档案", .duty⟩
theorem rule_f1681b35eb3d_12 (e : Evidence) :
    review check_f1681b35eb3d_12 e = finding check_f1681b35eb3d_12.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_12.office check_f1681b35eb3d_12.remit = .yes :=
  seen_iff check_f1681b35eb3d_12 e
example : tests check_f1681b35eb3d_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十四条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府应当按照有关规定向玛纳斯史诗代表性传承人发放补助。
机构身份与应办事项记录
-/
def check_f1681b35eb3d_14 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府", "按照有关规定向玛纳斯史诗代表性传承人发放补助", .duty⟩
theorem rule_f1681b35eb3d_14 (e : Evidence) :
    review check_f1681b35eb3d_14 e = finding check_f1681b35eb3d_14.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_14.office check_f1681b35eb3d_14.remit = .yes :=
  seen_iff check_f1681b35eb3d_14 e
example : tests check_f1681b35eb3d_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十六条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门可以将玛纳斯非物质文化遗产相关演出、展示等纳入基本公共文化服务目录，通过政府购买服务等方式组织演出。
机构身份与可选事项记录
-/
def check_f1681b35eb3d_16 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", "将玛纳斯非物质文化遗产相关演出、展示等纳入基本公共文化服务目录，通过政府购买服务等方式组织演出", .permission⟩
theorem rule_f1681b35eb3d_16 (e : Evidence) :
    review check_f1681b35eb3d_16 e = finding check_f1681b35eb3d_16.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_16.office check_f1681b35eb3d_16.remit = .yes :=
  seen_iff check_f1681b35eb3d_16 e
example : tests check_f1681b35eb3d_16 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第十七条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门应当建立本行政区域内的玛纳斯非物质文化遗产项目库，加强对玛纳斯非物质文化遗产文艺创作的扶持。
机构身份与应办事项记录
-/
def check_f1681b35eb3d_17 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", "建立本行政区域内的玛纳斯非物质文化遗产项目库，加强对玛纳斯非物质文化遗产文艺创作的扶持", .duty⟩
theorem rule_f1681b35eb3d_17 (e : Evidence) :
    review check_f1681b35eb3d_17 e = finding check_f1681b35eb3d_17.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_17.office check_f1681b35eb3d_17.remit = .yes :=
  seen_iff check_f1681b35eb3d_17 e
example : tests check_f1681b35eb3d_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十二条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门可以根据实际情况，开展玛纳斯非物质文化遗产保护纪念活动。
机构身份与可选事项记录
-/
def check_f1681b35eb3d_22 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", "根据实际情况，开展玛纳斯非物质文化遗产保护纪念活动", .permission⟩
theorem rule_f1681b35eb3d_22 (e : Evidence) :
    review check_f1681b35eb3d_22 e = finding check_f1681b35eb3d_22.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_22.office check_f1681b35eb3d_22.remit = .yes :=
  seen_iff check_f1681b35eb3d_22 e
example : tests check_f1681b35eb3d_22 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区玛纳斯非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963e4cd92e4872
原文节选
第二十三条（节选）　玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门应当在职责范围内统一组织开展玛纳斯非物质文化遗产对外交流活动，采取有效措施促进玛纳斯非物质文化遗产学术理论、保护研究的国际交流与合作。
机构身份与应办事项记录
-/
def check_f1681b35eb3d_23 : Rule :=
  ⟨"玛纳斯非物质文化遗产分布地的县级以上人民政府文化和旅游主管部门", "在职责范围内统一组织开展玛纳斯非物质文化遗产对外交流活动，采取有效措施促进玛纳斯非物质文化遗产学术理论、保护研究的国际交流与合作", .duty⟩
theorem rule_f1681b35eb3d_23 (e : Evidence) :
    review check_f1681b35eb3d_23 e = finding check_f1681b35eb3d_23.role true ↔ e.sameCase = true ∧
    e.identity check_f1681b35eb3d_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f1681b35eb3d_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f1681b35eb3d_23.office check_f1681b35eb3d_23.remit = .yes :=
  seen_iff check_f1681b35eb3d_23 e
example : tests check_f1681b35eb3d_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第八条（节选）　各级人民政府应当将环境保护工作经费列入本级财政年度预算，加大污染防治、节能减排和生态保护的投入。
机构身份与应办事项记录
-/
def check_b58c4cce1097_8 : Rule :=
  ⟨"各级人民政府", "将环境保护工作经费列入本级财政年度预算，加大污染防治、节能减排和生态保护的投入", .duty⟩
theorem rule_b58c4cce1097_8 (e : Evidence) :
    review check_b58c4cce1097_8 e = finding check_b58c4cce1097_8.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_8.office check_b58c4cce1097_8.remit = .yes :=
  seen_iff check_b58c4cce1097_8 e
example : tests check_b58c4cce1097_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第九条（节选）　各级人民政府应当支持开展能源节约、资源循环利用、新能源开发、污染治理、生态修复等领域关键技术攻关，鼓励使用清洁能源，支持发展节能环保产业。
机构身份与应办事项记录
-/
def check_b58c4cce1097_9 : Rule :=
  ⟨"各级人民政府", "支持开展能源节约、资源循环利用、新能源开发、污染治理、生态修复等领域关键技术攻关，鼓励使用清洁能源，支持发展节能环保产业", .duty⟩
theorem rule_b58c4cce1097_9 (e : Evidence) :
    review check_b58c4cce1097_9 e = finding check_b58c4cce1097_9.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_9.office check_b58c4cce1097_9.remit = .yes :=
  seen_iff check_b58c4cce1097_9 e
example : tests check_b58c4cce1097_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十二条（节选）　县级以上人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门应当完善公众参与程序，健全公众监督制度，为公民、法人和其他组织参与和监督环境保护提供便利。
机构身份与应办事项记录
-/
def check_b58c4cce1097_12 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门和其他负有环境保护监督管理职责的部门", "完善公众参与程序，健全公众监督制度，为公民、法人和其他组织参与和监督环境保护提供便利", .duty⟩
theorem rule_b58c4cce1097_12 (e : Evidence) :
    review check_b58c4cce1097_12 e = finding check_b58c4cce1097_12.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_12.office check_b58c4cce1097_12.remit = .yes :=
  seen_iff check_b58c4cce1097_12 e
example : tests check_b58c4cce1097_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第十三条（节选）　县级以上人民政府环境保护主管部门应当组织开展环境信用评价，纳入本级政府社会信用体系，将企业事业单位和其他生产经营者的环境违法信息记入社会信用记录，并向社会公布违法者名单。
机构身份与应办事项记录
-/
def check_b58c4cce1097_13 : Rule :=
  ⟨"县级以上人民政府环境保护主管部门", "组织开展环境信用评价，纳入本级政府社会信用体系，将企业事业单位和其他生产经营者的环境违法信息记入社会信用记录，并向社会公布违法者名单", .duty⟩
theorem rule_b58c4cce1097_13 (e : Evidence) :
    review check_b58c4cce1097_13 e = finding check_b58c4cce1097_13.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_13.office check_b58c4cce1097_13.remit = .yes :=
  seen_iff check_b58c4cce1097_13 e
example : tests check_b58c4cce1097_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十一条（节选）　建设单位应当在开工建设前向有审批权的环境保护主管部门报批建设项目环境影响评价报告书、报告表。
机构身份与应办事项记录
-/
def check_b58c4cce1097_21 : Rule :=
  ⟨"建设单位", "在开工建设前向有审批权的环境保护主管部门报批建设项目环境影响评价报告书、报告表", .duty⟩
theorem rule_b58c4cce1097_21 (e : Evidence) :
    review check_b58c4cce1097_21 e = finding check_b58c4cce1097_21.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_21.office check_b58c4cce1097_21.remit = .yes :=
  seen_iff check_b58c4cce1097_21 e
example : tests check_b58c4cce1097_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十五条（节选）　县级以上人民政府应当在每年6月30日前向本级人民代表大会或者人民代表大会常务委员会报告上一年度环境状况和环境保护目标完成情况。
机构身份与应办事项记录
-/
def check_b58c4cce1097_25 : Rule :=
  ⟨"县级以上人民政府", "在每年6月30日前向本级人民代表大会或者人民代表大会常务委员会报告上一年度环境状况和环境保护目标完成情况", .duty⟩
theorem rule_b58c4cce1097_25 (e : Evidence) :
    review check_b58c4cce1097_25 e = finding check_b58c4cce1097_25.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_25.office check_b58c4cce1097_25.remit = .yes :=
  seen_iff check_b58c4cce1097_25 e
example : tests check_b58c4cce1097_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十六条（节选）　各级人民政府应当采取措施，调整能源结构，淘汰落后产能，加强煤炭清洁高效利用，实施燃煤电厂超低排放和节能改造，鼓励开发利用低污染、无污染的清洁能源。
机构身份与应办事项记录
-/
def check_b58c4cce1097_26 : Rule :=
  ⟨"各级人民政府", "采取措施，调整能源结构，淘汰落后产能，加强煤炭清洁高效利用，实施燃煤电厂超低排放和节能改造，鼓励开发利用低污染、无污染的清洁能源", .duty⟩
theorem rule_b58c4cce1097_26 (e : Evidence) :
    review check_b58c4cce1097_26 e = finding check_b58c4cce1097_26.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_26.office check_b58c4cce1097_26.remit = .yes :=
  seen_iff check_b58c4cce1097_26 e
example : tests check_b58c4cce1097_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十八条（节选）　县级以上人民政府可以根据本行政区域的大气环境质量和机动车排放污染状况，划定限制高污染排放车辆行驶的区域和时段，并向社会公告。
机构身份与可选事项记录
-/
def check_b58c4cce1097_28 : Rule :=
  ⟨"县级以上人民政府", "根据本行政区域的大气环境质量和机动车排放污染状况，划定限制高污染排放车辆行驶的区域和时段，并向社会公告", .permission⟩
theorem rule_b58c4cce1097_28 (e : Evidence) :
    review check_b58c4cce1097_28 e = finding check_b58c4cce1097_28.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_28.office check_b58c4cce1097_28.remit = .yes :=
  seen_iff check_b58c4cce1097_28 e
example : tests check_b58c4cce1097_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第二十九条（节选）　各级人民政府应当优先保护饮用水水源，加强重点流域、区域、近岸水域水污染防治和湖泊生态环境保护，严格控制缺水地区、水污染严重区域和敏感区域高耗水、高污染行业发展，改善水环境质量。
机构身份与应办事项记录
-/
def check_b58c4cce1097_29 : Rule :=
  ⟨"各级人民政府", "优先保护饮用水水源，加强重点流域、区域、近岸水域水污染防治和湖泊生态环境保护，严格控制缺水地区、水污染严重区域和敏感区域高耗水、高污染行业发展，改善水环境质量", .duty⟩
theorem rule_b58c4cce1097_29 (e : Evidence) :
    review check_b58c4cce1097_29 e = finding check_b58c4cce1097_29.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_29.office check_b58c4cce1097_29.remit = .yes :=
  seen_iff check_b58c4cce1097_29 e
example : tests check_b58c4cce1097_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第三十四条（节选）　县、乡级人民政府应当采取集中连片与分散治理相结合的方式，推进农村环境综合整治，加强农村生活污水处理、生活垃圾处置等基础设施建设，保护和改善农村生产生活环境。
机构身份与应办事项记录
-/
def check_b58c4cce1097_34 : Rule :=
  ⟨"县、乡级人民政府", "采取集中连片与分散治理相结合的方式，推进农村环境综合整治，加强农村生活污水处理、生活垃圾处置等基础设施建设，保护和改善农村生产生活环境", .duty⟩
theorem rule_b58c4cce1097_34 (e : Evidence) :
    review check_b58c4cce1097_34 e = finding check_b58c4cce1097_34.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_34.office check_b58c4cce1097_34.remit = .yes :=
  seen_iff check_b58c4cce1097_34 e
example : tests check_b58c4cce1097_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十三条（节选）　排放污染物的企业事业单位和其他生产经营者应当依法取得排污许可证。
机构身份与应办事项记录
-/
def check_b58c4cce1097_43 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者", "依法取得排污许可证", .duty⟩
theorem rule_b58c4cce1097_43 (e : Evidence) :
    review check_b58c4cce1097_43 e = finding check_b58c4cce1097_43.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_43.office check_b58c4cce1097_43.remit = .yes :=
  seen_iff check_b58c4cce1097_43 e
example : tests check_b58c4cce1097_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第四十六条（节选）　重点排污单位应当依法如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况，接受社会监督。
机构身份与应办事项记录
-/
def check_b58c4cce1097_46 : Rule :=
  ⟨"重点排污单位", "依法如实向社会公开其主要污染物的名称、排放方式、排放浓度和总量、超标排放情况，以及防治污染设施的建设和运行情况，接受社会监督", .duty⟩
theorem rule_b58c4cce1097_46 (e : Evidence) :
    review check_b58c4cce1097_46 e = finding check_b58c4cce1097_46.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_46.office check_b58c4cce1097_46.remit = .yes :=
  seen_iff check_b58c4cce1097_46 e
example : tests check_b58c4cce1097_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第五十四条（节选）　排放污染物的企业事业单位和其他生产经营者可以按照规定有偿转让排污权。
机构身份与可选事项记录
-/
def check_b58c4cce1097_54 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者", "按照规定有偿转让排污权", .permission⟩
theorem rule_b58c4cce1097_54 (e : Evidence) :
    review check_b58c4cce1097_54 e = finding check_b58c4cce1097_54.role true ↔ e.sameCase = true ∧
    e.identity check_b58c4cce1097_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_b58c4cce1097_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_b58c4cce1097_54.office check_b58c4cce1097_54.remit = .yes :=
  seen_iff check_b58c4cce1097_54 e
example : tests check_b58c4cce1097_54 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b069760922983
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门应当建立举报制度，公布举报电话、信箱或者电子邮箱等，受理对违反本条例规定行为的举报，并及时依法处理。
机构身份与应办事项记录
-/
def check_fa1568400a61_33 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "建立举报制度，公布举报电话、信箱或者电子邮箱等，受理对违反本条例规定行为的举报，并及时依法处理", .duty⟩
theorem rule_fa1568400a61_33 (e : Evidence) :
    review check_fa1568400a61_33 e = finding check_fa1568400a61_33.role true ↔ e.sameCase = true ∧
    e.identity check_fa1568400a61_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa1568400a61_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa1568400a61_33.office check_fa1568400a61_33.remit = .yes :=
  seen_iff check_fa1568400a61_33 e
example : tests check_fa1568400a61_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源勘查投入监督管理规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b4a7cb472999
原文节选
第三条（节选）　县级以上人民政府应当加强对本行政区域内探矿权人勘查投入监督管理工作的领导。
机构身份与应办事项记录
-/
def check_55eebc574f1b_3 : Rule :=
  ⟨"县级以上人民政府", "加强对本行政区域内探矿权人勘查投入监督管理工作的领导", .duty⟩
theorem rule_55eebc574f1b_3 (e : Evidence) :
    review check_55eebc574f1b_3 e = finding check_55eebc574f1b_3.role true ↔ e.sameCase = true ∧
    e.identity check_55eebc574f1b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55eebc574f1b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55eebc574f1b_3.office check_55eebc574f1b_3.remit = .yes :=
  seen_iff check_55eebc574f1b_3 e
example : tests check_55eebc574f1b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十五条（节选）　地质矿产主管部门及其他有关部门应当指导、帮助集体矿山企业加强技术改造，提高资源回收率，改善经营管理，提高经济效益。
机构身份与应办事项记录
-/
def check_262cd64c1084_25 : Rule :=
  ⟨"地质矿产主管部门及其他有关部门", "指导、帮助集体矿山企业加强技术改造，提高资源回收率，改善经营管理，提高经济效益", .duty⟩
theorem rule_262cd64c1084_25 (e : Evidence) :
    review check_262cd64c1084_25 e = finding check_262cd64c1084_25.role true ↔ e.sameCase = true ∧
    e.identity check_262cd64c1084_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_262cd64c1084_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_262cd64c1084_25.office check_262cd64c1084_25.remit = .yes :=
  seen_iff check_262cd64c1084_25 e
example : tests check_262cd64c1084_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十条（节选）　各级人民政府及有关部门应当履行依法作出的政策承诺以及依法订立的各类合同，增强决策透明度，提升政府公信力。
机构身份与应办事项记录
-/
def check_e1a22fb29741_10 : Rule :=
  ⟨"各级人民政府及有关部门", "履行依法作出的政策承诺以及依法订立的各类合同，增强决策透明度，提升政府公信力", .duty⟩
theorem rule_e1a22fb29741_10 (e : Evidence) :
    review check_e1a22fb29741_10 e = finding check_e1a22fb29741_10.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_10.office check_e1a22fb29741_10.remit = .yes :=
  seen_iff check_e1a22fb29741_10 e
example : tests check_e1a22fb29741_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十三条（节选）　各级人民政府及有关部门和社会组织应当组织开展信用示范创建活动，建设诚信市场、诚信街区、诚信商户、诚信单位，树立诚信典范，营造知信、用信、守信的社会环境。
机构身份与应办事项记录
-/
def check_e1a22fb29741_13 : Rule :=
  ⟨"各级人民政府及有关部门和社会组织", "组织开展信用示范创建活动，建设诚信市场、诚信街区、诚信商户、诚信单位，树立诚信典范，营造知信、用信、守信的社会环境", .duty⟩
theorem rule_e1a22fb29741_13 (e : Evidence) :
    review check_e1a22fb29741_13 e = finding check_e1a22fb29741_13.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_13.office check_e1a22fb29741_13.remit = .yes :=
  seen_iff check_e1a22fb29741_13 e
example : tests check_e1a22fb29741_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十四条（节选）　各级人民政府应当在全社会开展社会公德、职业道德、家庭美德、个人品德教育和诚信文化建设。
机构身份与应办事项记录
-/
def check_e1a22fb29741_14 : Rule :=
  ⟨"各级人民政府", "在全社会开展社会公德、职业道德、家庭美德、个人品德教育和诚信文化建设", .duty⟩
theorem rule_e1a22fb29741_14 (e : Evidence) :
    review check_e1a22fb29741_14 e = finding check_e1a22fb29741_14.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_14.office check_e1a22fb29741_14.remit = .yes :=
  seen_iff check_e1a22fb29741_14 e
example : tests check_e1a22fb29741_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第十六条（节选）　县级以上人民政府发展和改革部门应当会同有关部门加强对信用服务机构的监督管理，健全信用服务机构及其从业人员信用记录机制。
机构身份与应办事项记录
-/
def check_e1a22fb29741_16 : Rule :=
  ⟨"县级以上人民政府发展和改革部门", "会同有关部门加强对信用服务机构的监督管理，健全信用服务机构及其从业人员信用记录机制", .duty⟩
theorem rule_e1a22fb29741_16 (e : Evidence) :
    review check_e1a22fb29741_16 e = finding check_e1a22fb29741_16.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_16.office check_e1a22fb29741_16.remit = .yes :=
  seen_iff check_e1a22fb29741_16 e
example : tests check_e1a22fb29741_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十一条（节选）　公共信用信息提供组织应当按照公共信用信息目录记录、存储、归集公共信用信息，建立公共信用信息审查机制，及时、准确、完整地向自治区信用信息共享平台提供，并对其合法性、真实性、准确性、完整性负责。
机构身份与应办事项记录
-/
def check_e1a22fb29741_21 : Rule :=
  ⟨"公共信用信息提供组织", "按照公共信用信息目录记录、存储、归集公共信用信息，建立公共信用信息审查机制，及时、准确、完整地向自治区信用信息共享平台提供，并对其合法性、真实性、准确性、完整性负责", .duty⟩
theorem rule_e1a22fb29741_21 (e : Evidence) :
    review check_e1a22fb29741_21 e = finding check_e1a22fb29741_21.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_21.office check_e1a22fb29741_21.remit = .yes :=
  seen_iff check_e1a22fb29741_21 e
example : tests check_e1a22fb29741_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十二条（节选）　信用信息共享平台和公共信用信息提供组织应当依照法律法规和公共信用信息目录向社会公示公共信用信息。
机构身份与应办事项记录
-/
def check_e1a22fb29741_22 : Rule :=
  ⟨"信用信息共享平台和公共信用信息提供组织", "依照法律法规和公共信用信息目录向社会公示公共信用信息", .duty⟩
theorem rule_e1a22fb29741_22 (e : Evidence) :
    review check_e1a22fb29741_22 e = finding check_e1a22fb29741_22.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_22.office check_e1a22fb29741_22.remit = .yes :=
  seen_iff check_e1a22fb29741_22 e
example : tests check_e1a22fb29741_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十条（节选）　各级人民政府及有关部门应当推进信用承诺制度，将信用承诺和履行状况纳入信用主体信用信息记录，并向社会公开，建立完善信用主体自我约束、自我管理机制。
机构身份与应办事项记录
-/
def check_e1a22fb29741_30 : Rule :=
  ⟨"各级人民政府及有关部门", "推进信用承诺制度，将信用承诺和履行状况纳入信用主体信用信息记录，并向社会公开，建立完善信用主体自我约束、自我管理机制", .duty⟩
theorem rule_e1a22fb29741_30 (e : Evidence) :
    review check_e1a22fb29741_30 e = finding check_e1a22fb29741_30.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_30.office check_e1a22fb29741_30.remit = .yes :=
  seen_iff check_e1a22fb29741_30 e
example : tests check_e1a22fb29741_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十一条（节选）　行业主管部门应当根据信用评价结果，对信用主体采取差异化的监管措施。
机构身份与应办事项记录
-/
def check_e1a22fb29741_31 : Rule :=
  ⟨"行业主管部门", "根据信用评价结果，对信用主体采取差异化的监管措施", .duty⟩
theorem rule_e1a22fb29741_31 (e : Evidence) :
    review check_e1a22fb29741_31 e = finding check_e1a22fb29741_31.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_31.office check_e1a22fb29741_31.remit = .yes :=
  seen_iff check_e1a22fb29741_31 e
example : tests check_e1a22fb29741_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十二条（节选）　县级以上人民政府发展和改革部门应当依法建立社会信用守信激励和失信惩戒机制，加强对守信行为的褒扬和激励、对失信行为的约束和惩戒。
机构身份与应办事项记录
-/
def check_e1a22fb29741_32 : Rule :=
  ⟨"县级以上人民政府发展和改革部门", "依法建立社会信用守信激励和失信惩戒机制，加强对守信行为的褒扬和激励、对失信行为的约束和惩戒", .duty⟩
theorem rule_e1a22fb29741_32 (e : Evidence) :
    review check_e1a22fb29741_32 e = finding check_e1a22fb29741_32.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_32.office check_e1a22fb29741_32.remit = .yes :=
  seen_iff check_e1a22fb29741_32 e
example : tests check_e1a22fb29741_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十二条（节选）　社会信用信息记录、采集、归集、存储、披露等公共信用信息提供组织应当采取提供免费查询服务等措施，保障信用主体的知情权。
机构身份与应办事项记录
-/
def check_e1a22fb29741_42 : Rule :=
  ⟨"社会信用信息记录、采集、归集、存储、披露等公共信用信息提供组织", "采取提供免费查询服务等措施，保障信用主体的知情权", .duty⟩
theorem rule_e1a22fb29741_42 (e : Evidence) :
    review check_e1a22fb29741_42 e = finding check_e1a22fb29741_42.role true ↔ e.sameCase = true ∧
    e.identity check_e1a22fb29741_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e1a22fb29741_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e1a22fb29741_42.office check_e1a22fb29741_42.remit = .yes :=
  seen_iff check_e1a22fb29741_42 e
example : tests check_e1a22fb29741_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十一条（节选）　各级人民政府负责本行政区域内的社会科学普及工作，对社会科学普及工作进行组织协调和督促检查。
机构身份与职责记录
-/
def check_2908167ed3f8_11 : Rule :=
  ⟨"各级人民政府", "本行政区域内的社会科学普及工作，对社会科学普及工作进行组织协调和督促检查", .responsible⟩
theorem rule_2908167ed3f8_11 (e : Evidence) :
    review check_2908167ed3f8_11 e = finding check_2908167ed3f8_11.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_11.office check_2908167ed3f8_11.remit = .yes :=
  seen_iff check_2908167ed3f8_11 e
example : tests check_2908167ed3f8_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十二条（节选）　县级以上人民政府应当建立社会科学普及工作联席会议制度，研究解决社会科学普及工作中的重大问题，统筹规划、组织协调本行政区域内的社会科学普及工作。
机构身份与应办事项记录
-/
def check_2908167ed3f8_12 : Rule :=
  ⟨"县级以上人民政府", "建立社会科学普及工作联席会议制度，研究解决社会科学普及工作中的重大问题，统筹规划、组织协调本行政区域内的社会科学普及工作", .duty⟩
theorem rule_2908167ed3f8_12 (e : Evidence) :
    review check_2908167ed3f8_12 e = finding check_2908167ed3f8_12.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_12.office check_2908167ed3f8_12.remit = .yes :=
  seen_iff check_2908167ed3f8_12 e
example : tests check_2908167ed3f8_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十五条（节选）　国家机关、企业事业单位和其他社会组织应当结合各自实际开展社会科学普及活动。
机构身份与应办事项记录
-/
def check_2908167ed3f8_15 : Rule :=
  ⟨"国家机关、企业事业单位和其他社会组织", "结合各自实际开展社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_15 (e : Evidence) :
    review check_2908167ed3f8_15 e = finding check_2908167ed3f8_15.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_15.office check_2908167ed3f8_15.remit = .yes :=
  seen_iff check_2908167ed3f8_15 e
example : tests check_2908167ed3f8_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第十八条（节选）　各级各类学校应当把普及社会科学基础知识作为素质教育的重要内容，结合学生身心特点，开展以中华民族共同体意识、社会主义核心价值观、理想信念、法治观念、人文修养、安全常识等为重点内容的社会科学普及教育。
机构身份与应办事项记录
-/
def check_2908167ed3f8_18 : Rule :=
  ⟨"各级各类学校", "把普及社会科学基础知识作为素质教育的重要内容，结合学生身心特点，开展以中华民族共同体意识、社会主义核心价值观、理想信念、法治观念、人文修养、安全常识等为重点内容的社会科学普及教育", .duty⟩
theorem rule_2908167ed3f8_18 (e : Evidence) :
    review check_2908167ed3f8_18 e = finding check_2908167ed3f8_18.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_18.office check_2908167ed3f8_18.remit = .yes :=
  seen_iff check_2908167ed3f8_18 e
example : tests check_2908167ed3f8_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十条（节选）　高等院校、党校（行政学院）和社会科学院等社会科学研究机构应当结合学科优势，组织、指导、支持本单位社会科学工作者开展社会科学普及和研究成果应用，加强智库研究成果的转化应用，面向公众举办讲座、提供咨询，发挥示范带动作用。
机构身份与应办事项记录
-/
def check_2908167ed3f8_20 : Rule :=
  ⟨"高等院校、党校（行政学院）和社会科学院等社会科学研究机构", "结合学科优势，组织、指导、支持本单位社会科学工作者开展社会科学普及和研究成果应用，加强智库研究成果的转化应用，面向公众举办讲座、提供咨询，发挥示范带动作用", .duty⟩
theorem rule_2908167ed3f8_20 (e : Evidence) :
    review check_2908167ed3f8_20 e = finding check_2908167ed3f8_20.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_20.office check_2908167ed3f8_20.remit = .yes :=
  seen_iff check_2908167ed3f8_20 e
example : tests check_2908167ed3f8_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十一条（节选）　社会科学类学会、协会、研究会和民办社会科学研究机构等社会组织应当发挥自身优势，创作社会科学普及作品，开展社会科学普及活动。
机构身份与应办事项记录
-/
def check_2908167ed3f8_21 : Rule :=
  ⟨"社会科学类学会、协会、研究会和民办社会科学研究机构等社会组织", "发挥自身优势，创作社会科学普及作品，开展社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_21 (e : Evidence) :
    review check_2908167ed3f8_21 e = finding check_2908167ed3f8_21.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_21.office check_2908167ed3f8_21.remit = .yes :=
  seen_iff check_2908167ed3f8_21 e
example : tests check_2908167ed3f8_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十二条（节选）　图书和电子音像出版、影视制作以及发行放映机构应当加强社会科学普及作品的出版、制作和发行、放映。
机构身份与应办事项记录
-/
def check_2908167ed3f8_22 : Rule :=
  ⟨"图书和电子音像出版、影视制作以及发行放映机构", "加强社会科学普及作品的出版、制作和发行、放映", .duty⟩
theorem rule_2908167ed3f8_22 (e : Evidence) :
    review check_2908167ed3f8_22 e = finding check_2908167ed3f8_22.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_22.office check_2908167ed3f8_22.remit = .yes :=
  seen_iff check_2908167ed3f8_22 e
example : tests check_2908167ed3f8_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十三条（节选）　公共文化场馆管理机构应当积极为其他机构、团体或者个人在公共文化场馆开展社会科学普及工作提供便利条件，并按规定减免相关费用。
机构身份与应办事项记录
-/
def check_2908167ed3f8_23 : Rule :=
  ⟨"公共文化场馆管理机构", "积极为其他机构、团体或者个人在公共文化场馆开展社会科学普及工作提供便利条件，并按规定减免相关费用", .duty⟩
theorem rule_2908167ed3f8_23 (e : Evidence) :
    review check_2908167ed3f8_23 e = finding check_2908167ed3f8_23.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_23.office check_2908167ed3f8_23.remit = .yes :=
  seen_iff check_2908167ed3f8_23 e
example : tests check_2908167ed3f8_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十四条（节选）　洽谈会、博览会、交易会等大型活动的承办单位应当利用其场馆、设施开展相关的社会科学普及活动。
机构身份与应办事项记录
-/
def check_2908167ed3f8_24 : Rule :=
  ⟨"洽谈会、博览会、交易会等大型活动的承办单位", "利用其场馆、设施开展相关的社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_24 (e : Evidence) :
    review check_2908167ed3f8_24 e = finding check_2908167ed3f8_24.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_24.office check_2908167ed3f8_24.remit = .yes :=
  seen_iff check_2908167ed3f8_24 e
example : tests check_2908167ed3f8_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第二十八条（节选）　县级以上人民政府应当将社会科学普及经费列入本级财政预算，并随国民经济、社会事业发展和财政收入增长进行动态调整。
机构身份与应办事项记录
-/
def check_2908167ed3f8_28 : Rule :=
  ⟨"县级以上人民政府", "将社会科学普及经费列入本级财政预算，并随国民经济、社会事业发展和财政收入增长进行动态调整", .duty⟩
theorem rule_2908167ed3f8_28 (e : Evidence) :
    review check_2908167ed3f8_28 e = finding check_2908167ed3f8_28.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_28.office check_2908167ed3f8_28.remit = .yes :=
  seen_iff check_2908167ed3f8_28 e
example : tests check_2908167ed3f8_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十条（节选）　县级以上人民政府应当加强区域合作和城乡统筹，推动社会科学普及资源的整合与共享。
机构身份与应办事项记录
-/
def check_2908167ed3f8_30 : Rule :=
  ⟨"县级以上人民政府", "加强区域合作和城乡统筹，推动社会科学普及资源的整合与共享", .duty⟩
theorem rule_2908167ed3f8_30 (e : Evidence) :
    review check_2908167ed3f8_30 e = finding check_2908167ed3f8_30.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_30.office check_2908167ed3f8_30.remit = .yes :=
  seen_iff check_2908167ed3f8_30 e
example : tests check_2908167ed3f8_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十二条（节选）　社会科学界联合会应当通过数字化、信息化等技术手段，建设信息化、网络化社会科学普及平台，推动社会科学普及资源的利用和共享。
机构身份与应办事项记录
-/
def check_2908167ed3f8_32 : Rule :=
  ⟨"社会科学界联合会", "通过数字化、信息化等技术手段，建设信息化、网络化社会科学普及平台，推动社会科学普及资源的利用和共享", .duty⟩
theorem rule_2908167ed3f8_32 (e : Evidence) :
    review check_2908167ed3f8_32 e = finding check_2908167ed3f8_32.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_32.office check_2908167ed3f8_32.remit = .yes :=
  seen_iff check_2908167ed3f8_32 e
example : tests check_2908167ed3f8_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十三条（节选）　社会科学界联合会应当培育和推广受众面大、社会认可度高的社会科学普及品牌，增强社会科学普及工作的吸引力和影响力。
机构身份与应办事项记录
-/
def check_2908167ed3f8_33 : Rule :=
  ⟨"社会科学界联合会", "培育和推广受众面大、社会认可度高的社会科学普及品牌，增强社会科学普及工作的吸引力和影响力", .duty⟩
theorem rule_2908167ed3f8_33 (e : Evidence) :
    review check_2908167ed3f8_33 e = finding check_2908167ed3f8_33.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_33.office check_2908167ed3f8_33.remit = .yes :=
  seen_iff check_2908167ed3f8_33 e
example : tests check_2908167ed3f8_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十四条（节选）　社会科学界联合会应当建立和完善社会科学普及示范体系，创建社会科学普及示范县（市、区）、乡（镇）、村（社区）和单位，开展社会科学普及惠民工作。
机构身份与应办事项记录
-/
def check_2908167ed3f8_34 : Rule :=
  ⟨"社会科学界联合会", "建立和完善社会科学普及示范体系，创建社会科学普及示范县（市、区）、乡（镇）、村（社区）和单位，开展社会科学普及惠民工作", .duty⟩
theorem rule_2908167ed3f8_34 (e : Evidence) :
    review check_2908167ed3f8_34 e = finding check_2908167ed3f8_34.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_34.office check_2908167ed3f8_34.remit = .yes :=
  seen_iff check_2908167ed3f8_34 e
example : tests check_2908167ed3f8_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十五条（节选）　社会科学界联合会应当建立社会科学普及指导员制度，遴选、聘任社会科学普及指导员，组织其进入机关、学校、社区、企业、农村，指导社会科学普及活动。
机构身份与应办事项记录
-/
def check_2908167ed3f8_35 : Rule :=
  ⟨"社会科学界联合会", "建立社会科学普及指导员制度，遴选、聘任社会科学普及指导员，组织其进入机关、学校、社区、企业、农村，指导社会科学普及活动", .duty⟩
theorem rule_2908167ed3f8_35 (e : Evidence) :
    review check_2908167ed3f8_35 e = finding check_2908167ed3f8_35.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_35.office check_2908167ed3f8_35.remit = .yes :=
  seen_iff check_2908167ed3f8_35 e
example : tests check_2908167ed3f8_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十六条（节选）　各级人民政府应当支持公民、法人和其他组织参加社会科学普及志愿服务，并开展相应培训工作。
机构身份与应办事项记录
-/
def check_2908167ed3f8_36 : Rule :=
  ⟨"各级人民政府", "支持公民、法人和其他组织参加社会科学普及志愿服务，并开展相应培训工作", .duty⟩
theorem rule_2908167ed3f8_36 (e : Evidence) :
    review check_2908167ed3f8_36 e = finding check_2908167ed3f8_36.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_36.office check_2908167ed3f8_36.remit = .yes :=
  seen_iff check_2908167ed3f8_36 e
example : tests check_2908167ed3f8_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十八条（节选）　县级以上人民政府应当支持社会科学界联合会建立健全社会科学普及交流合作机制，多领域、多渠道、多层次组织开展交流与合作活动。
机构身份与应办事项记录
-/
def check_2908167ed3f8_38 : Rule :=
  ⟨"县级以上人民政府", "支持社会科学界联合会建立健全社会科学普及交流合作机制，多领域、多渠道、多层次组织开展交流与合作活动", .duty⟩
theorem rule_2908167ed3f8_38 (e : Evidence) :
    review check_2908167ed3f8_38 e = finding check_2908167ed3f8_38.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_38.office check_2908167ed3f8_38.remit = .yes :=
  seen_iff check_2908167ed3f8_38 e
example : tests check_2908167ed3f8_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f40eb851770f
原文节选
第三十九条（节选）　县级以上人民政府应当建立社会科学普及工作绩效评估激励机制，组织实施社会科学普及优秀成果的评比、展示、转化和推荐。
机构身份与应办事项记录
-/
def check_2908167ed3f8_39 : Rule :=
  ⟨"县级以上人民政府", "建立社会科学普及工作绩效评估激励机制，组织实施社会科学普及优秀成果的评比、展示、转化和推荐", .duty⟩
theorem rule_2908167ed3f8_39 (e : Evidence) :
    review check_2908167ed3f8_39 e = finding check_2908167ed3f8_39.role true ↔ e.sameCase = true ∧
    e.identity check_2908167ed3f8_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2908167ed3f8_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2908167ed3f8_39.office check_2908167ed3f8_39.remit = .yes :=
  seen_iff check_2908167ed3f8_39 e
example : tests check_2908167ed3f8_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第六条（节选）　县级以上人民政府应当将科协工作纳入国民经济和社会发展规划，制定促进科协发展的政策措施，建立相应的工作协调机制，统筹解决科协建设发展中的突出问题。
机构身份与应办事项记录
-/
def check_ea2f880d44ee_6 : Rule :=
  ⟨"县级以上人民政府", "将科协工作纳入国民经济和社会发展规划，制定促进科协发展的政策措施，建立相应的工作协调机制，统筹解决科协建设发展中的突出问题", .duty⟩
theorem rule_ea2f880d44ee_6 (e : Evidence) :
    review check_ea2f880d44ee_6 e = finding check_ea2f880d44ee_6.role true ↔ e.sameCase = true ∧
    e.identity check_ea2f880d44ee_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2f880d44ee_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2f880d44ee_6.office check_ea2f880d44ee_6.remit = .yes :=
  seen_iff check_ea2f880d44ee_6 e
example : tests check_ea2f880d44ee_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十条（节选）　县级以上人民政府应当重视和支持科协工作，发挥科协作用，将科协主要工作纳入工作部署和目标考核，并采取有效措施，为科协开展各项工作创造必要的条件。
机构身份与应办事项记录
-/
def check_ea2f880d44ee_20 : Rule :=
  ⟨"县级以上人民政府", "重视和支持科协工作，发挥科协作用，将科协主要工作纳入工作部署和目标考核，并采取有效措施，为科协开展各项工作创造必要的条件", .duty⟩
theorem rule_ea2f880d44ee_20 (e : Evidence) :
    review check_ea2f880d44ee_20 e = finding check_ea2f880d44ee_20.role true ↔ e.sameCase = true ∧
    e.identity check_ea2f880d44ee_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2f880d44ee_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2f880d44ee_20.office check_ea2f880d44ee_20.remit = .yes :=
  seen_iff check_ea2f880d44ee_20 e
example : tests check_ea2f880d44ee_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十二条（节选）　各级人民政府应当支持科协开展农牧区的科学技术普及和推广活动，对少数民族语言文字的科学技术普及类报纸、期刊、图书、影视音像制品和电子出版物等的编译、出版和发行给予扶持。
机构身份与应办事项记录
-/
def check_ea2f880d44ee_22 : Rule :=
  ⟨"各级人民政府", "支持科协开展农牧区的科学技术普及和推广活动，对少数民族语言文字的科学技术普及类报纸、期刊、图书、影视音像制品和电子出版物等的编译、出版和发行给予扶持", .duty⟩
theorem rule_ea2f880d44ee_22 (e : Evidence) :
    review check_ea2f880d44ee_22 e = finding check_ea2f880d44ee_22.role true ↔ e.sameCase = true ∧
    e.identity check_ea2f880d44ee_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2f880d44ee_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2f880d44ee_22.office check_ea2f880d44ee_22.remit = .yes :=
  seen_iff check_ea2f880d44ee_22 e
example : tests check_ea2f880d44ee_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十三条（节选）　各级人民政府应当发挥新疆科学文化传播平台和新媒体科学传播优势，培育本土科普新媒体品牌，在各级各类新闻媒体开辟科普专栏，加大宣传力度。
机构身份与应办事项记录
-/
def check_ea2f880d44ee_23 : Rule :=
  ⟨"各级人民政府", "发挥新疆科学文化传播平台和新媒体科学传播优势，培育本土科普新媒体品牌，在各级各类新闻媒体开辟科普专栏，加大宣传力度", .duty⟩
theorem rule_ea2f880d44ee_23 (e : Evidence) :
    review check_ea2f880d44ee_23 e = finding check_ea2f880d44ee_23.role true ↔ e.sameCase = true ∧
    e.identity check_ea2f880d44ee_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2f880d44ee_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2f880d44ee_23.office check_ea2f880d44ee_23.remit = .yes :=
  seen_iff check_ea2f880d44ee_23 e
example : tests check_ea2f880d44ee_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190b96b64030706
原文节选
第二十四条（节选）　机关、企业、事业单位应当为科协和学术团体开展活动创造条件，在人员、经费和活动场所等方面给予支持和保障，并保持所属科协和学术团体专兼职人员相对稳定。
机构身份与应办事项记录
-/
def check_ea2f880d44ee_24 : Rule :=
  ⟨"机关、企业、事业单位", "为科协和学术团体开展活动创造条件，在人员、经费和活动场所等方面给予支持和保障，并保持所属科协和学术团体专兼职人员相对稳定", .duty⟩
theorem rule_ea2f880d44ee_24 (e : Evidence) :
    review check_ea2f880d44ee_24 e = finding check_ea2f880d44ee_24.role true ↔ e.sameCase = true ∧
    e.identity check_ea2f880d44ee_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ea2f880d44ee_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ea2f880d44ee_24.office check_ea2f880d44ee_24.remit = .yes :=
  seen_iff check_ea2f880d44ee_24 e
example : tests check_ea2f880d44ee_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第八条（节选）　县级以上人民政府应当加强对科普工作的领导，将科普工作纳入本行政区域国民经济和社会发展规划，制定促进科普工作发展的措施，为科普工作的开展创造良好的社会环境和条件。
机构身份与应办事项记录
-/
def check_48693efb5448_8 : Rule :=
  ⟨"县级以上人民政府", "加强对科普工作的领导，将科普工作纳入本行政区域国民经济和社会发展规划，制定促进科普工作发展的措施，为科普工作的开展创造良好的社会环境和条件", .duty⟩
theorem rule_48693efb5448_8 (e : Evidence) :
    review check_48693efb5448_8 e = finding check_48693efb5448_8.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_8.office check_48693efb5448_8.remit = .yes :=
  seen_iff check_48693efb5448_8 e
example : tests check_48693efb5448_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第九条（节选）　科普工作联席会议负责审议本行政区域科普工作发展规划和年度计划，统筹协调、研究解决科普工作中的重大问题。
机构身份与职责记录
-/
def check_48693efb5448_9 : Rule :=
  ⟨"科普工作联席会议", "审议本行政区域科普工作发展规划和年度计划，统筹协调、研究解决科普工作中的重大问题", .responsible⟩
theorem rule_48693efb5448_9 (e : Evidence) :
    review check_48693efb5448_9 e = finding check_48693efb5448_9.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_9.office check_48693efb5448_9.remit = .yes :=
  seen_iff check_48693efb5448_9 e
example : tests check_48693efb5448_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十条（节选）　县级以上人民政府科学技术行政部门负责本行政区域内的科普工作，拟定科普工作发展规划和年度计划，对科普工作进行政策引导、组织管理、服务协调和督促检查。
机构身份与职责记录
-/
def check_48693efb5448_10 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "本行政区域内的科普工作，拟定科普工作发展规划和年度计划，对科普工作进行政策引导、组织管理、服务协调和督促检查", .responsible⟩
theorem rule_48693efb5448_10 (e : Evidence) :
    review check_48693efb5448_10 e = finding check_48693efb5448_10.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_10.office check_48693efb5448_10.remit = .yes :=
  seen_iff check_48693efb5448_10 e
example : tests check_48693efb5448_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十三条（节选）　各类干部教育培训机构应当结合实际，开设现代科技基础知识课程或者举办科技知识专题讲座。
机构身份与应办事项记录
-/
def check_48693efb5448_13 : Rule :=
  ⟨"各类干部教育培训机构", "结合实际，开设现代科技基础知识课程或者举办科技知识专题讲座", .duty⟩
theorem rule_48693efb5448_13 (e : Evidence) :
    review check_48693efb5448_13 e = finding check_48693efb5448_13.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_13.office check_48693efb5448_13.remit = .yes :=
  seen_iff check_48693efb5448_13 e
example : tests check_48693efb5448_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十四条（节选）　教育行政主管部门应当将科普作为素质教育的重要内容，指导学校开展科普活动。
机构身份与应办事项记录
-/
def check_48693efb5448_14 : Rule :=
  ⟨"教育行政主管部门", "将科普作为素质教育的重要内容，指导学校开展科普活动", .duty⟩
theorem rule_48693efb5448_14 (e : Evidence) :
    review check_48693efb5448_14 e = finding check_48693efb5448_14.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_14.office check_48693efb5448_14.remit = .yes :=
  seen_iff check_48693efb5448_14 e
example : tests check_48693efb5448_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十六条（节选）　人力资源和社会保障行政主管部门应当引导科普资源为城镇劳动者和进城务工人员提供服务。
机构身份与应办事项记录
-/
def check_48693efb5448_16 : Rule :=
  ⟨"人力资源和社会保障行政主管部门", "引导科普资源为城镇劳动者和进城务工人员提供服务", .duty⟩
theorem rule_48693efb5448_16 (e : Evidence) :
    review check_48693efb5448_16 e = finding check_48693efb5448_16.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_16.office check_48693efb5448_16.remit = .yes :=
  seen_iff check_48693efb5448_16 e
example : tests check_48693efb5448_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十七条（节选）　城镇基层组织应当结合居民的生活和工作需要，利用社区的科技、教育、文化、卫生、旅游等资源，组织社区居民参与各种形式的科普活动。
机构身份与应办事项记录
-/
def check_48693efb5448_17 : Rule :=
  ⟨"城镇基层组织", "结合居民的生活和工作需要，利用社区的科技、教育、文化、卫生、旅游等资源，组织社区居民参与各种形式的科普活动", .duty⟩
theorem rule_48693efb5448_17 (e : Evidence) :
    review check_48693efb5448_17 e = finding check_48693efb5448_17.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_17.office check_48693efb5448_17.remit = .yes :=
  seen_iff check_48693efb5448_17 e
example : tests check_48693efb5448_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第十八条（节选）　新闻出版、广播电影电视、文化等行政主管部门应当发挥各自优势，做好科普宣传工作。
机构身份与应办事项记录
-/
def check_48693efb5448_18 : Rule :=
  ⟨"新闻出版、广播电影电视、文化等行政主管部门", "发挥各自优势，做好科普宣传工作", .duty⟩
theorem rule_48693efb5448_18 (e : Evidence) :
    review check_48693efb5448_18 e = finding check_48693efb5448_18.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_18.office check_48693efb5448_18.remit = .yes :=
  seen_iff check_48693efb5448_18 e
example : tests check_48693efb5448_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十一条（节选）　工会、共青团、妇联等社会团体应当发挥各自优势，组织开展多种形式的科普宣传、教育活动。
机构身份与应办事项记录
-/
def check_48693efb5448_21 : Rule :=
  ⟨"工会、共青团、妇联等社会团体", "发挥各自优势，组织开展多种形式的科普宣传、教育活动", .duty⟩
theorem rule_48693efb5448_21 (e : Evidence) :
    review check_48693efb5448_21 e = finding check_48693efb5448_21.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_21.office check_48693efb5448_21.remit = .yes :=
  seen_iff check_48693efb5448_21 e
example : tests check_48693efb5448_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十三条（节选）　洽谈会、博览会等大型活动的承办单位应当利用其场馆、设施开展相关内容的科普宣传。
机构身份与应办事项记录
-/
def check_48693efb5448_23 : Rule :=
  ⟨"洽谈会、博览会等大型活动的承办单位", "利用其场馆、设施开展相关内容的科普宣传", .duty⟩
theorem rule_48693efb5448_23 (e : Evidence) :
    review check_48693efb5448_23 e = finding check_48693efb5448_23.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_23.office check_48693efb5448_23.remit = .yes :=
  seen_iff check_48693efb5448_23 e
example : tests check_48693efb5448_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f32160e5f1778
原文节选
第二十六条（节选）　县级以上人民政府及其有关部门应当加强少数民族语言文字科普类报刊图书、影视作品的制作、出版和发行工作，并重点支持群众生产、生活必需的科普类作品的编译、出版和发行。
机构身份与应办事项记录
-/
def check_48693efb5448_26 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强少数民族语言文字科普类报刊图书、影视作品的制作、出版和发行工作，并重点支持群众生产、生活必需的科普类作品的编译、出版和发行", .duty⟩
theorem rule_48693efb5448_26 (e : Evidence) :
    review check_48693efb5448_26 e = finding check_48693efb5448_26.role true ↔ e.sameCase = true ∧
    e.identity check_48693efb5448_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_48693efb5448_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_48693efb5448_26.office check_48693efb5448_26.remit = .yes :=
  seen_iff check_48693efb5448_26 e
example : tests check_48693efb5448_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第五条（节选）　县级以上人民政府农业农村行政主管部门负责指导粮食生产，落实有关促进粮食生产发展、培育粮食生产主体、增强粮食综合生产能力的措施。
机构身份与职责记录
-/
def check_66cf3fe83bc4_5 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门", "指导粮食生产，落实有关促进粮食生产发展、培育粮食生产主体、增强粮食综合生产能力的措施", .responsible⟩
theorem rule_66cf3fe83bc4_5 (e : Evidence) :
    review check_66cf3fe83bc4_5 e = finding check_66cf3fe83bc4_5.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_5.office check_66cf3fe83bc4_5.remit = .yes :=
  seen_iff check_66cf3fe83bc4_5 e
example : tests check_66cf3fe83bc4_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第六条（节选）　县级以上人民政府应当组织相关职能部门做好粮食生产、收购、储存、加工、销售、运输等环节的粮食节约、减损工作，开展粮食安全和爱粮节粮宣传教育，并纳入国民教育体系，倡导科学消费，提高全社会粮食安全和爱粮节粮意识。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_6 : Rule :=
  ⟨"县级以上人民政府", "组织相关职能部门做好粮食生产、收购、储存、加工、销售、运输等环节的粮食节约、减损工作，开展粮食安全和爱粮节粮宣传教育，并纳入国民教育体系，倡导科学消费，提高全社会粮食安全和爱粮节粮意识", .duty⟩
theorem rule_66cf3fe83bc4_6 (e : Evidence) :
    review check_66cf3fe83bc4_6 e = finding check_66cf3fe83bc4_6.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_6.office check_66cf3fe83bc4_6.remit = .yes :=
  seen_iff check_66cf3fe83bc4_6 e
example : tests check_66cf3fe83bc4_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第七条（节选）　县级以上人民政府应当对粮食安全保障有关部门及下一级人民政府履行粮食安全工作责任情况进行评议、考核。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_7 : Rule :=
  ⟨"县级以上人民政府", "对粮食安全保障有关部门及下一级人民政府履行粮食安全工作责任情况进行评议、考核", .duty⟩
theorem rule_66cf3fe83bc4_7 (e : Evidence) :
    review check_66cf3fe83bc4_7 e = finding check_66cf3fe83bc4_7.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_7.office check_66cf3fe83bc4_7.remit = .yes :=
  seen_iff check_66cf3fe83bc4_7 e
example : tests check_66cf3fe83bc4_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第八条（节选）　县级以上人民政府应当组织有关部门制定粮食生产发展规划，根据本地区土壤、水资源、农业气候资源等条件合理布局粮食生产，稳步提升粮食综合生产能力，做到区内结余、供给国家。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_8 : Rule :=
  ⟨"县级以上人民政府", "组织有关部门制定粮食生产发展规划，根据本地区土壤、水资源、农业气候资源等条件合理布局粮食生产，稳步提升粮食综合生产能力，做到区内结余、供给国家", .duty⟩
theorem rule_66cf3fe83bc4_8 (e : Evidence) :
    review check_66cf3fe83bc4_8 e = finding check_66cf3fe83bc4_8.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_8.office check_66cf3fe83bc4_8.remit = .yes :=
  seen_iff check_66cf3fe83bc4_8 e
example : tests check_66cf3fe83bc4_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十条（节选）　县级以上人民政府应当落实粮食种植面积，制定相应扶持政策。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_10 : Rule :=
  ⟨"县级以上人民政府", "落实粮食种植面积，制定相应扶持政策", .duty⟩
theorem rule_66cf3fe83bc4_10 (e : Evidence) :
    review check_66cf3fe83bc4_10 e = finding check_66cf3fe83bc4_10.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_10.office check_66cf3fe83bc4_10.remit = .yes :=
  seen_iff check_66cf3fe83bc4_10 e
example : tests check_66cf3fe83bc4_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十一条（节选）　县级以上人民政府应当以永久基本农田为基础，组织划定粮食生产功能区、粮食产业带、重要农产品生产保护区并加强建设和管理，实行严格保护和政策支持。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_11 : Rule :=
  ⟨"县级以上人民政府", "以永久基本农田为基础，组织划定粮食生产功能区、粮食产业带、重要农产品生产保护区并加强建设和管理，实行严格保护和政策支持", .duty⟩
theorem rule_66cf3fe83bc4_11 (e : Evidence) :
    review check_66cf3fe83bc4_11 e = finding check_66cf3fe83bc4_11.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_11.office check_66cf3fe83bc4_11.remit = .yes :=
  seen_iff check_66cf3fe83bc4_11 e
example : tests check_66cf3fe83bc4_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十二条（节选）　各级人民政府应当加强水资源规划，严格落实水资源管理制度，保障粮食生产合理用水需求。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_12 : Rule :=
  ⟨"各级人民政府", "加强水资源规划，严格落实水资源管理制度，保障粮食生产合理用水需求", .duty⟩
theorem rule_66cf3fe83bc4_12 (e : Evidence) :
    review check_66cf3fe83bc4_12 e = finding check_66cf3fe83bc4_12.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_12.office check_66cf3fe83bc4_12.remit = .yes :=
  seen_iff check_66cf3fe83bc4_12 e
example : tests check_66cf3fe83bc4_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第十八条（节选）　县级以上人民政府应当加大对粮食生产的科技投入，支持科研机构、高等院校和企业等对新技术、新品种的研究开发，加快粮食产业科技成果推广应用，增强科技支撑保障能力，引导和支持种植符合市场需求的绿色、优质、高产、高效新品种，提高单位面积产量和效益。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_18 : Rule :=
  ⟨"县级以上人民政府", "加大对粮食生产的科技投入，支持科研机构、高等院校和企业等对新技术、新品种的研究开发，加快粮食产业科技成果推广应用，增强科技支撑保障能力，引导和支持种植符合市场需求的绿色、优质、高产、高效新品种，提高单位面积产量和效益", .duty⟩
theorem rule_66cf3fe83bc4_18 (e : Evidence) :
    review check_66cf3fe83bc4_18 e = finding check_66cf3fe83bc4_18.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_18.office check_66cf3fe83bc4_18.remit = .yes :=
  seen_iff check_66cf3fe83bc4_18 e
example : tests check_66cf3fe83bc4_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十二条（节选）　县级以上人民政府应当优化地方政府储备粮区域布局和品种结构，按照核定的规模，及时足额落实地方政府粮食储备，确保数量真实、结构合理、质量良好、存储安全、调用高效。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_22 : Rule :=
  ⟨"县级以上人民政府", "优化地方政府储备粮区域布局和品种结构，按照核定的规模，及时足额落实地方政府粮食储备，确保数量真实、结构合理、质量良好、存储安全、调用高效", .duty⟩
theorem rule_66cf3fe83bc4_22 (e : Evidence) :
    review check_66cf3fe83bc4_22 e = finding check_66cf3fe83bc4_22.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_22.office check_66cf3fe83bc4_22.remit = .yes :=
  seen_iff check_66cf3fe83bc4_22 e
example : tests check_66cf3fe83bc4_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十四条（节选）　县级以上人民政府应当统筹规划建设与地方粮食收储任务相匹配、符合国家和自治区粮食仓储设施建设标准的粮食仓储设施，优化布局、提升功能。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_24 : Rule :=
  ⟨"县级以上人民政府", "统筹规划建设与地方粮食收储任务相匹配、符合国家和自治区粮食仓储设施建设标准的粮食仓储设施，优化布局、提升功能", .duty⟩
theorem rule_66cf3fe83bc4_24 (e : Evidence) :
    review check_66cf3fe83bc4_24 e = finding check_66cf3fe83bc4_24.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_24.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_24.office check_66cf3fe83bc4_24.remit = .yes :=
  seen_iff check_66cf3fe83bc4_24 e
example : tests check_66cf3fe83bc4_24 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《新疆维吾尔自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e96018611415a234dda
原文节选
第二十五条（节选）　县级以上人民政府发展和改革、财政、粮食和储备行政管理等相关部门应当根据地方政府粮食储备的品种特点、储存品质指标和市场等情况安排年度轮换计划，实行科学轮换，避免市场粮食价格大幅波动。
机构身份与应办事项记录
-/
def check_66cf3fe83bc4_25 : Rule :=
  ⟨"县级以上人民政府发展和改革、财政、粮食和储备行政管理等相关部门", "根据地方政府粮食储备的品种特点、储存品质指标和市场等情况安排年度轮换计划，实行科学轮换，避免市场粮食价格大幅波动", .duty⟩
theorem rule_66cf3fe83bc4_25 (e : Evidence) :
    review check_66cf3fe83bc4_25 e = finding check_66cf3fe83bc4_25.role true ↔ e.sameCase = true ∧
    e.identity check_66cf3fe83bc4_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_66cf3fe83bc4_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_66cf3fe83bc4_25.office check_66cf3fe83bc4_25.remit = .yes :=
  seen_iff check_66cf3fe83bc4_25 e
example : tests check_66cf3fe83bc4_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

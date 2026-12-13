import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第五条（节选）　县级以上人民政府水行政主管部门负责指导、监督农村饮水工程建设和运行管理，做好农村生活饮用水卫生监督管理有关工作。
机构身份与职责记录
-/
def check_ab2880f1a728_5 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "指导、监督农村饮水工程建设和运行管理，做好农村生活饮用水卫生监督管理有关工作", .responsible⟩
theorem rule_ab2880f1a728_5 (e : Evidence) :
    review check_ab2880f1a728_5 e = finding check_ab2880f1a728_5.role true ↔ e.sameCase = true ∧
    e.identity check_ab2880f1a728_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ab2880f1a728_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ab2880f1a728_5.office check_ab2880f1a728_5.remit = .yes :=
  seen_iff check_ab2880f1a728_5 e
example : tests check_ab2880f1a728_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第七条（节选）　供水单位、管道直饮水和现制现售饮用水经营单位、涉水产品生产经营单位应当依照法律、法规和相关国家标准、规范从事生产经营活动，保证生活饮用水和涉水产品卫生安全，及时公布生活饮用水卫生信息，接受社会监督。
机构身份与应办事项记录
-/
def check_ab2880f1a728_7 : Rule :=
  ⟨"供水单位、管道直饮水和现制现售饮用水经营单位、涉水产品生产经营单位", "依照法律、法规和相关国家标准、规范从事生产经营活动，保证生活饮用水和涉水产品卫生安全，及时公布生活饮用水卫生信息，接受社会监督", .duty⟩
theorem rule_ab2880f1a728_7 (e : Evidence) :
    review check_ab2880f1a728_7 e = finding check_ab2880f1a728_7.role true ↔ e.sameCase = true ∧
    e.identity check_ab2880f1a728_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ab2880f1a728_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ab2880f1a728_7.office check_ab2880f1a728_7.remit = .yes :=
  seen_iff check_ab2880f1a728_7 e
example : tests check_ab2880f1a728_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十二条（节选）　县级以上人民政府有关部门应当至少每季度向社会公开一次生活饮用水卫生状况信息。
机构身份与应办事项记录
-/
def check_ab2880f1a728_32 : Rule :=
  ⟨"县级以上人民政府有关部门", "至少每季度向社会公开一次生活饮用水卫生状况信息", .duty⟩
theorem rule_ab2880f1a728_32 (e : Evidence) :
    review check_ab2880f1a728_32 e = finding check_ab2880f1a728_32.role true ↔ e.sameCase = true ∧
    e.identity check_ab2880f1a728_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ab2880f1a728_32.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ab2880f1a728_32.office check_ab2880f1a728_32.remit = .yes :=
  seen_iff check_ab2880f1a728_32 e
example : tests check_ab2880f1a728_32 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第五条（节选）　县级以上人民政府电力管理部门负责电力设施保护的监督、检查、指导和协调工作。
机构身份与职责记录
-/
def check_cde6c0e0527e_5 : Rule :=
  ⟨"县级以上人民政府电力管理部门", "电力设施保护的监督、检查、指导和协调工作", .responsible⟩
theorem rule_cde6c0e0527e_5 (e : Evidence) :
    review check_cde6c0e0527e_5 e = finding check_cde6c0e0527e_5.role true ↔ e.sameCase = true ∧
    e.identity check_cde6c0e0527e_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde6c0e0527e_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde6c0e0527e_5.office check_cde6c0e0527e_5.remit = .yes :=
  seen_iff check_cde6c0e0527e_5 e
example : tests check_cde6c0e0527e_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第十条（节选）　县级以上人民政府应当按照城乡建设总体规划和土地利用总体规划，统筹安排城乡变电站、配电站等供用电设施和输配电线路走廊、电缆通道用地。
机构身份与应办事项记录
-/
def check_cde6c0e0527e_10 : Rule :=
  ⟨"县级以上人民政府", "按照城乡建设总体规划和土地利用总体规划，统筹安排城乡变电站、配电站等供用电设施和输配电线路走廊、电缆通道用地", .duty⟩
theorem rule_cde6c0e0527e_10 (e : Evidence) :
    review check_cde6c0e0527e_10 e = finding check_cde6c0e0527e_10.role true ↔ e.sameCase = true ∧
    e.identity check_cde6c0e0527e_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde6c0e0527e_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde6c0e0527e_10.office check_cde6c0e0527e_10.remit = .yes :=
  seen_iff check_cde6c0e0527e_10 e
example : tests check_cde6c0e0527e_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十八条（节选）　电力企业应当设立电力设施保护标志，标明保护区范围和保护规定。
机构身份与应办事项记录
-/
def check_cde6c0e0527e_28 : Rule :=
  ⟨"电力企业", "设立电力设施保护标志，标明保护区范围和保护规定", .duty⟩
theorem rule_cde6c0e0527e_28 (e : Evidence) :
    review check_cde6c0e0527e_28 e = finding check_cde6c0e0527e_28.role true ↔ e.sameCase = true ∧
    e.identity check_cde6c0e0527e_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cde6c0e0527e_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cde6c0e0527e_28.office check_cde6c0e0527e_28.remit = .yes :=
  seen_iff check_cde6c0e0527e_28 e
example : tests check_cde6c0e0527e_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第三条（节选）　县级以上人民政府应当加强对电动自行车管理工作的领导，建立健全工作协调机制，推进电动自行车管理工作，统筹保障管理工作经费，督促有关部门依法履行监督管理职责。
机构身份与应办事项记录
-/
def check_780393bb079a_3 : Rule :=
  ⟨"县级以上人民政府", "加强对电动自行车管理工作的领导，建立健全工作协调机制，推进电动自行车管理工作，统筹保障管理工作经费，督促有关部门依法履行监督管理职责", .duty⟩
theorem rule_780393bb079a_3 (e : Evidence) :
    review check_780393bb079a_3 e = finding check_780393bb079a_3.role true ↔ e.sameCase = true ∧
    e.identity check_780393bb079a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_780393bb079a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_780393bb079a_3.office check_780393bb079a_3.remit = .yes :=
  seen_iff check_780393bb079a_3 e
example : tests check_780393bb079a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十三条（节选）　县级以上人民政府应当加大电动自行车集中停放场所和充电设施建设的投入。
机构身份与应办事项记录
-/
def check_780393bb079a_13 : Rule :=
  ⟨"县级以上人民政府", "加大电动自行车集中停放场所和充电设施建设的投入", .duty⟩
theorem rule_780393bb079a_13 (e : Evidence) :
    review check_780393bb079a_13 e = finding check_780393bb079a_13.role true ↔ e.sameCase = true ∧
    e.identity check_780393bb079a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_780393bb079a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_780393bb079a_13.office check_780393bb079a_13.remit = .yes :=
  seen_iff check_780393bb079a_13 e
example : tests check_780393bb079a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十六条（节选）　物业服务企业应当协助配合电动自行车充电设施建设运营单位建设充电设施。
机构身份与应办事项记录
-/
def check_780393bb079a_16 : Rule :=
  ⟨"物业服务企业", "协助配合电动自行车充电设施建设运营单位建设充电设施", .duty⟩
theorem rule_780393bb079a_16 (e : Evidence) :
    review check_780393bb079a_16 e = finding check_780393bb079a_16.role true ↔ e.sameCase = true ∧
    e.identity check_780393bb079a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_780393bb079a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_780393bb079a_16.office check_780393bb079a_16.remit = .yes :=
  seen_iff check_780393bb079a_16 e
example : tests check_780393bb079a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b21cd4356e58
原文节选
第十八条（节选）　城市管理主管部门应当加强电动自行车停放管理，合理设置非机动车停放区域，引导电动自行车有序停放。
机构身份与应办事项记录
-/
def check_780393bb079a_18 : Rule :=
  ⟨"城市管理主管部门", "加强电动自行车停放管理，合理设置非机动车停放区域，引导电动自行车有序停放", .duty⟩
theorem rule_780393bb079a_18 (e : Evidence) :
    review check_780393bb079a_18 e = finding check_780393bb079a_18.role true ↔ e.sameCase = true ∧
    e.identity check_780393bb079a_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_780393bb079a_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_780393bb079a_18.office check_780393bb079a_18.remit = .yes :=
  seen_iff check_780393bb079a_18 e
example : tests check_780393bb079a_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四条（节选）　县级以上人民政府应当健全知识产权保护工作协调机制，落实知识产权保护属地责任，加强知识产权保护工作队伍建设，支持、督促各有关部门依法履行知识产权保护职责，统筹推进、协调解决知识产权保护中的重要事项和重大问题。
机构身份与应办事项记录
-/
def check_34823ee79c50_4 : Rule :=
  ⟨"县级以上人民政府", "健全知识产权保护工作协调机制，落实知识产权保护属地责任，加强知识产权保护工作队伍建设，支持、督促各有关部门依法履行知识产权保护职责，统筹推进、协调解决知识产权保护中的重要事项和重大问题", .duty⟩
theorem rule_34823ee79c50_4 (e : Evidence) :
    review check_34823ee79c50_4 e = finding check_34823ee79c50_4.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_4.office check_34823ee79c50_4.remit = .yes :=
  seen_iff check_34823ee79c50_4 e
example : tests check_34823ee79c50_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五条（节选）　县级以上人民政府应当将知识产权保护工作纳入国民经济和社会发展规划，建立稳定长效的知识产权发展投入保障机制，知识产权保护工作所需经费纳入本级财政预算。
机构身份与应办事项记录
-/
def check_34823ee79c50_5 : Rule :=
  ⟨"县级以上人民政府", "将知识产权保护工作纳入国民经济和社会发展规划，建立稳定长效的知识产权发展投入保障机制，知识产权保护工作所需经费纳入本级财政预算", .duty⟩
theorem rule_34823ee79c50_5 (e : Evidence) :
    review check_34823ee79c50_5 e = finding check_34823ee79c50_5.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_5.office check_34823ee79c50_5.remit = .yes :=
  seen_iff check_34823ee79c50_5 e
example : tests check_34823ee79c50_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第七条（节选）　县级以上人民政府及有关部门应当加强知识产权保护的宣传普及工作，提升全社会保护知识产权的意识，营造尊重知识产权、崇尚创新、诚信守法的社会环境。
机构身份与应办事项记录
-/
def check_34823ee79c50_7 : Rule :=
  ⟨"县级以上人民政府及有关部门", "加强知识产权保护的宣传普及工作，提升全社会保护知识产权的意识，营造尊重知识产权、崇尚创新、诚信守法的社会环境", .duty⟩
theorem rule_34823ee79c50_7 (e : Evidence) :
    review check_34823ee79c50_7 e = finding check_34823ee79c50_7.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_7.office check_34823ee79c50_7.remit = .yes :=
  seen_iff check_34823ee79c50_7 e
example : tests check_34823ee79c50_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十条（节选）　县级以上人民政府应当推动建立行政保护与司法保护、政府监管与行业自律、公民诚信与社会共治相结合的知识产权保护体系，构建分工合理、权责一致、运转高效的保护机制。
机构身份与应办事项记录
-/
def check_34823ee79c50_10 : Rule :=
  ⟨"县级以上人民政府", "推动建立行政保护与司法保护、政府监管与行业自律、公民诚信与社会共治相结合的知识产权保护体系，构建分工合理、权责一致、运转高效的保护机制", .duty⟩
theorem rule_34823ee79c50_10 (e : Evidence) :
    review check_34823ee79c50_10 e = finding check_34823ee79c50_10.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_10.office check_34823ee79c50_10.remit = .yes :=
  seen_iff check_34823ee79c50_10 e
example : tests check_34823ee79c50_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十三条（节选）　负有知识产权管理职责的部门应当加强网络环境下的知识产权保护，依法查处利用互联网侵犯知识产权的违法行为，推进线上线下一体化保护与执法。
机构身份与应办事项记录
-/
def check_34823ee79c50_13 : Rule :=
  ⟨"负有知识产权管理职责的部门", "加强网络环境下的知识产权保护，依法查处利用互联网侵犯知识产权的违法行为，推进线上线下一体化保护与执法", .duty⟩
theorem rule_34823ee79c50_13 (e : Evidence) :
    review check_34823ee79c50_13 e = finding check_34823ee79c50_13.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_13.office check_34823ee79c50_13.remit = .yes :=
  seen_iff check_34823ee79c50_13 e
example : tests check_34823ee79c50_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十一条（节选）　人民法院应当加强知识产权审判信息化建设，建立健全线上诉讼机制，实现信息化建设与知识产权审判深度融合。
机构身份与应办事项记录
-/
def check_34823ee79c50_21 : Rule :=
  ⟨"人民法院", "加强知识产权审判信息化建设，建立健全线上诉讼机制，实现信息化建设与知识产权审判深度融合", .duty⟩
theorem rule_34823ee79c50_21 (e : Evidence) :
    review check_34823ee79c50_21 e = finding check_34823ee79c50_21.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_21.office check_34823ee79c50_21.remit = .yes :=
  seen_iff check_34823ee79c50_21 e
example : tests check_34823ee79c50_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十二条（节选）　负有知识产权管理职责的部门、司法行政部门应当与人民法院开展知识产权纠纷诉调对接工作，畅通线上线下调解与诉讼对接渠道。
机构身份与应办事项记录
-/
def check_34823ee79c50_22 : Rule :=
  ⟨"负有知识产权管理职责的部门、司法行政部门", "与人民法院开展知识产权纠纷诉调对接工作，畅通线上线下调解与诉讼对接渠道", .duty⟩
theorem rule_34823ee79c50_22 (e : Evidence) :
    review check_34823ee79c50_22 e = finding check_34823ee79c50_22.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_22.office check_34823ee79c50_22.remit = .yes :=
  seen_iff check_34823ee79c50_22 e
example : tests check_34823ee79c50_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十六条（节选）　负有知识产权管理职责的部门、司法行政部门应当根据工作职责，指导人民调解组织、行业组织以及其他社会组织开展知识产权纠纷调解，公正、高效地化解知识产权纠纷。
机构身份与应办事项记录
-/
def check_34823ee79c50_26 : Rule :=
  ⟨"负有知识产权管理职责的部门、司法行政部门", "根据工作职责，指导人民调解组织、行业组织以及其他社会组织开展知识产权纠纷调解，公正、高效地化解知识产权纠纷", .duty⟩
theorem rule_34823ee79c50_26 (e : Evidence) :
    review check_34823ee79c50_26 e = finding check_34823ee79c50_26.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_26.office check_34823ee79c50_26.remit = .yes :=
  seen_iff check_34823ee79c50_26 e
example : tests check_34823ee79c50_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十条（节选）　电子商务平台经营者应当建立知识产权保护规则，与知识产权权利人加强合作，依法保护知识产权。
机构身份与应办事项记录
-/
def check_34823ee79c50_30 : Rule :=
  ⟨"电子商务平台经营者", "建立知识产权保护规则，与知识产权权利人加强合作，依法保护知识产权", .duty⟩
theorem rule_34823ee79c50_30 (e : Evidence) :
    review check_34823ee79c50_30 e = finding check_34823ee79c50_30.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_30.office check_34823ee79c50_30.remit = .yes :=
  seen_iff check_34823ee79c50_30 e
example : tests check_34823ee79c50_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当加强知识产权领域信用体系建设，建立健全信用评价、失信惩戒、信用修复等机制，根据信用状况及风险程度，对市场主体依法进行分级分类监督管理。
机构身份与应办事项记录
-/
def check_34823ee79c50_35 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强知识产权领域信用体系建设，建立健全信用评价、失信惩戒、信用修复等机制，根据信用状况及风险程度，对市场主体依法进行分级分类监督管理", .duty⟩
theorem rule_34823ee79c50_35 (e : Evidence) :
    review check_34823ee79c50_35 e = finding check_34823ee79c50_35.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_35.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_35.office check_34823ee79c50_35.remit = .yes :=
  seen_iff check_34823ee79c50_35 e
example : tests check_34823ee79c50_35 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十六条（节选）　县级以上人民政府应当促进区域知识产权协调发展，为新兴产业、特色优势产业的知识产权创造与运用工作提供支持。
机构身份与应办事项记录
-/
def check_34823ee79c50_36 : Rule :=
  ⟨"县级以上人民政府", "促进区域知识产权协调发展，为新兴产业、特色优势产业的知识产权创造与运用工作提供支持", .duty⟩
theorem rule_34823ee79c50_36 (e : Evidence) :
    review check_34823ee79c50_36 e = finding check_34823ee79c50_36.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_36.office check_34823ee79c50_36.remit = .yes :=
  seen_iff check_34823ee79c50_36 e
example : tests check_34823ee79c50_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十八条（节选）　县级以上人民政府应当充分发挥知识产权制度的激励创新作用，鼓励发明创造，支持培育高价值专利，推进专利产业化，加快专利价值实现。
机构身份与应办事项记录
-/
def check_34823ee79c50_38 : Rule :=
  ⟨"县级以上人民政府", "充分发挥知识产权制度的激励创新作用，鼓励发明创造，支持培育高价值专利，推进专利产业化，加快专利价值实现", .duty⟩
theorem rule_34823ee79c50_38 (e : Evidence) :
    review check_34823ee79c50_38 e = finding check_34823ee79c50_38.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_38.office check_34823ee79c50_38.remit = .yes :=
  seen_iff check_34823ee79c50_38 e
example : tests check_34823ee79c50_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第三十九条（节选）　县级以上人民政府应当实施商标品牌战略，发挥集体商标、证明商标作用，培育区域公共品牌。
机构身份与应办事项记录
-/
def check_34823ee79c50_39 : Rule :=
  ⟨"县级以上人民政府", "实施商标品牌战略，发挥集体商标、证明商标作用，培育区域公共品牌", .duty⟩
theorem rule_34823ee79c50_39 (e : Evidence) :
    review check_34823ee79c50_39 e = finding check_34823ee79c50_39.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_39.office check_34823ee79c50_39.remit = .yes :=
  seen_iff check_34823ee79c50_39 e
example : tests check_34823ee79c50_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十一条（节选）　县级以上版权部门应当建立健全软件正版化工作动态监管机制，推进使用正版软件工作。
机构身份与应办事项记录
-/
def check_34823ee79c50_41 : Rule :=
  ⟨"县级以上版权部门", "建立健全软件正版化工作动态监管机制，推进使用正版软件工作", .duty⟩
theorem rule_34823ee79c50_41 (e : Evidence) :
    review check_34823ee79c50_41 e = finding check_34823ee79c50_41.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_41.office check_34823ee79c50_41.remit = .yes :=
  seen_iff check_34823ee79c50_41 e
example : tests check_34823ee79c50_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十六条（节选）　县级以上人民政府应当综合运用科技、财政、投资、税收、人才、产业等政策，加强知识产权体系化服务与管理。
机构身份与应办事项记录
-/
def check_34823ee79c50_46 : Rule :=
  ⟨"县级以上人民政府", "综合运用科技、财政、投资、税收、人才、产业等政策，加强知识产权体系化服务与管理", .duty⟩
theorem rule_34823ee79c50_46 (e : Evidence) :
    review check_34823ee79c50_46 e = finding check_34823ee79c50_46.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_46.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_46.office check_34823ee79c50_46.remit = .yes :=
  seen_iff check_34823ee79c50_46 e
example : tests check_34823ee79c50_46 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十七条（节选）　县级以上人民政府应当推进知识产权公共服务体系建设，推动知识产权基本公共服务标准化、规范化、便利化，构建政府引导、多元参与、互联共享的知识产权公共服务体系。
机构身份与应办事项记录
-/
def check_34823ee79c50_47 : Rule :=
  ⟨"县级以上人民政府", "推进知识产权公共服务体系建设，推动知识产权基本公共服务标准化、规范化、便利化，构建政府引导、多元参与、互联共享的知识产权公共服务体系", .duty⟩
theorem rule_34823ee79c50_47 (e : Evidence) :
    review check_34823ee79c50_47 e = finding check_34823ee79c50_47.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_47.office check_34823ee79c50_47.remit = .yes :=
  seen_iff check_34823ee79c50_47 e
example : tests check_34823ee79c50_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十八条（节选）　县级以上人民政府及其有关部门应当依托政务服务平台和网上办事大厅优化知识产权政务服务，简化服务流程，推进知识产权相关事项集中办理、就近办理和网上办理。
机构身份与应办事项记录
-/
def check_34823ee79c50_48 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "依托政务服务平台和网上办事大厅优化知识产权政务服务，简化服务流程，推进知识产权相关事项集中办理、就近办理和网上办理", .duty⟩
theorem rule_34823ee79c50_48 (e : Evidence) :
    review check_34823ee79c50_48 e = finding check_34823ee79c50_48.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_48.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_48.office check_34823ee79c50_48.remit = .yes :=
  seen_iff check_34823ee79c50_48 e
example : tests check_34823ee79c50_48 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十三条（节选）　负有知识产权管理职责的部门应当加强知识产权保护能力建设，完善知识产权快速维权机制，提升知识产权服务和管理水平。
机构身份与应办事项记录
-/
def check_34823ee79c50_53 : Rule :=
  ⟨"负有知识产权管理职责的部门", "加强知识产权保护能力建设，完善知识产权快速维权机制，提升知识产权服务和管理水平", .duty⟩
theorem rule_34823ee79c50_53 (e : Evidence) :
    review check_34823ee79c50_53 e = finding check_34823ee79c50_53.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_53.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_53.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_53.office check_34823ee79c50_53.remit = .yes :=
  seen_iff check_34823ee79c50_53 e
example : tests check_34823ee79c50_53 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十五条（节选）　负有知识产权管理职责的部门和其他有关部门应当按照各自职责加强对从事知识产权代理、信息、咨询、鉴定、评估、运营等服务机构的培育、指导和监管，引导知识产权服务机构加强自律管理，提高知识产权服务水平。
机构身份与应办事项记录
-/
def check_34823ee79c50_55 : Rule :=
  ⟨"负有知识产权管理职责的部门和其他有关部门", "按照各自职责加强对从事知识产权代理、信息、咨询、鉴定、评估、运营等服务机构的培育、指导和监管，引导知识产权服务机构加强自律管理，提高知识产权服务水平", .duty⟩
theorem rule_34823ee79c50_55 (e : Evidence) :
    review check_34823ee79c50_55 e = finding check_34823ee79c50_55.role true ↔ e.sameCase = true ∧
    e.identity check_34823ee79c50_55.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_34823ee79c50_55.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_34823ee79c50_55.office check_34823ee79c50_55.remit = .yes :=
  seen_iff check_34823ee79c50_55 e
example : tests check_34823ee79c50_55 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a17621010ae
原文节选
第三条（节选）　各级人民政府必须依法加强矿产资源的保护工作。
机构身份与应办事项记录
-/
def check_c3bf56cf6a9a_3 : Rule :=
  ⟨"各级人民政府", "依法加强矿产资源的保护工作", .duty⟩
theorem rule_c3bf56cf6a9a_3 (e : Evidence) :
    review check_c3bf56cf6a9a_3 e = finding check_c3bf56cf6a9a_3.role true ↔ e.sameCase = true ∧
    e.identity check_c3bf56cf6a9a_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c3bf56cf6a9a_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c3bf56cf6a9a_3.office check_c3bf56cf6a9a_3.remit = .yes :=
  seen_iff check_c3bf56cf6a9a_3 e
example : tests check_c3bf56cf6a9a_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第七条（节选）　审计机关应当对本级人民政府有关部门和下级人民政府执行有关社会保障资金的法律、法规以及社会保障资金筹集、使用和管理情况进行分析研究，提出审计意见、建议。
机构身份与应办事项记录
-/
def check_4cfc2a16b61d_7 : Rule :=
  ⟨"审计机关", "对本级人民政府有关部门和下级人民政府执行有关社会保障资金的法律、法规以及社会保障资金筹集、使用和管理情况进行分析研究，提出审计意见、建议", .duty⟩
theorem rule_4cfc2a16b61d_7 (e : Evidence) :
    review check_4cfc2a16b61d_7 e = finding check_4cfc2a16b61d_7.role true ↔ e.sameCase = true ∧
    e.identity check_4cfc2a16b61d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4cfc2a16b61d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4cfc2a16b61d_7.office check_4cfc2a16b61d_7.remit = .yes :=
  seen_iff check_4cfc2a16b61d_7 e
example : tests check_4cfc2a16b61d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十条（节选）　审计机关应当加强对管理社会保障资金单位内部审计机构和受委托的社会中介机构的监督和业务指导。
机构身份与应办事项记录
-/
def check_4cfc2a16b61d_10 : Rule :=
  ⟨"审计机关", "加强对管理社会保障资金单位内部审计机构和受委托的社会中介机构的监督和业务指导", .duty⟩
theorem rule_4cfc2a16b61d_10 (e : Evidence) :
    review check_4cfc2a16b61d_10 e = finding check_4cfc2a16b61d_10.role true ↔ e.sameCase = true ∧
    e.identity check_4cfc2a16b61d_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4cfc2a16b61d_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4cfc2a16b61d_10.office check_4cfc2a16b61d_10.remit = .yes :=
  seen_iff check_4cfc2a16b61d_10 e
example : tests check_4cfc2a16b61d_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十一条（节选）　审计机关应当每年对社会保障资金实施审计。
机构身份与应办事项记录
-/
def check_4cfc2a16b61d_11 : Rule :=
  ⟨"审计机关", "每年对社会保障资金实施审计", .duty⟩
theorem rule_4cfc2a16b61d_11 (e : Evidence) :
    review check_4cfc2a16b61d_11 e = finding check_4cfc2a16b61d_11.role true ↔ e.sameCase = true ∧
    e.identity check_4cfc2a16b61d_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4cfc2a16b61d_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4cfc2a16b61d_11.office check_4cfc2a16b61d_11.remit = .yes :=
  seen_iff check_4cfc2a16b61d_11 e
example : tests check_4cfc2a16b61d_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十三条（节选）　被审计单位应当自审计决定生效之日起三十日内，将审计决定的执行情况书面报告审计机关。
机构身份与应办事项记录
-/
def check_4cfc2a16b61d_13 : Rule :=
  ⟨"被审计单位", "自审计决定生效之日起三十日内，将审计决定的执行情况书面报告审计机关", .duty⟩
theorem rule_4cfc2a16b61d_13 (e : Evidence) :
    review check_4cfc2a16b61d_13 e = finding check_4cfc2a16b61d_13.role true ↔ e.sameCase = true ∧
    e.identity check_4cfc2a16b61d_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4cfc2a16b61d_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4cfc2a16b61d_13.office check_4cfc2a16b61d_13.remit = .yes :=
  seen_iff check_4cfc2a16b61d_13 e
example : tests check_4cfc2a16b61d_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会保障资金审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de737c1d3b
原文节选
第十五条（节选）　县级以上人民政府应当将社会保障资金审计结果向本级人民代表大会常务委员会报告。
机构身份与应办事项记录
-/
def check_4cfc2a16b61d_15 : Rule :=
  ⟨"县级以上人民政府", "将社会保障资金审计结果向本级人民代表大会常务委员会报告", .duty⟩
theorem rule_4cfc2a16b61d_15 (e : Evidence) :
    review check_4cfc2a16b61d_15 e = finding check_4cfc2a16b61d_15.role true ↔ e.sameCase = true ∧
    e.identity check_4cfc2a16b61d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4cfc2a16b61d_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4cfc2a16b61d_15.office check_4cfc2a16b61d_15.remit = .yes :=
  seen_iff check_4cfc2a16b61d_15 e
example : tests check_4cfc2a16b61d_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第六条（节选）　县级以上人民政府发展改革部门负责本行政区域内社会信用体系建设的统筹规划、综合协调和督促指导工作。
机构身份与职责记录
-/
def check_54615066a49c_6 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "本行政区域内社会信用体系建设的统筹规划、综合协调和督促指导工作", .responsible⟩
theorem rule_54615066a49c_6 (e : Evidence) :
    review check_54615066a49c_6 e = finding check_54615066a49c_6.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_6.office check_54615066a49c_6.remit = .yes :=
  seen_iff check_54615066a49c_6 e
example : tests check_54615066a49c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第七条（节选）　县级以上人民政府发展改革部门应当加强信用信息共享平台应用，整合信用信息资源，发挥信用信息共享平台的枢纽作用，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用。
机构身份与应办事项记录
-/
def check_54615066a49c_7 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "加强信用信息共享平台应用，整合信用信息资源，发挥信用信息共享平台的枢纽作用，推动实现信用信息跨地区、跨部门、跨领域互联互通、共享共用", .duty⟩
theorem rule_54615066a49c_7 (e : Evidence) :
    review check_54615066a49c_7 e = finding check_54615066a49c_7.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_7.office check_54615066a49c_7.remit = .yes :=
  seen_iff check_54615066a49c_7 e
example : tests check_54615066a49c_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十一条（节选）　各级人民政府应当发挥在信用建设中的表率作用，坚持依法履职、政务公开、守信践诺，加强对公职人员的诚信教育，建设诚信政府。
机构身份与应办事项记录
-/
def check_54615066a49c_11 : Rule :=
  ⟨"各级人民政府", "发挥在信用建设中的表率作用，坚持依法履职、政务公开、守信践诺，加强对公职人员的诚信教育，建设诚信政府", .duty⟩
theorem rule_54615066a49c_11 (e : Evidence) :
    review check_54615066a49c_11 e = finding check_54615066a49c_11.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_11.office check_54615066a49c_11.remit = .yes :=
  seen_iff check_54615066a49c_11 e
example : tests check_54615066a49c_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十四条（节选）　上级人民政府应当定期对下级人民政府进行政务诚信监督检查，实施政务诚信考核评价，考核结果作为对下级人民政府绩效考核的重要参考。
机构身份与应办事项记录
-/
def check_54615066a49c_14 : Rule :=
  ⟨"上级人民政府", "定期对下级人民政府进行政务诚信监督检查，实施政务诚信考核评价，考核结果作为对下级人民政府绩效考核的重要参考", .duty⟩
theorem rule_54615066a49c_14 (e : Evidence) :
    review check_54615066a49c_14 e = finding check_54615066a49c_14.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_14.office check_54615066a49c_14.remit = .yes :=
  seen_iff check_54615066a49c_14 e
example : tests check_54615066a49c_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当加强商务诚信建设，按照有关规定建立行业信用记录，开展行业诚信宣传、信用承诺、信用风险提示等活动，加大诚信市场主体示范宣传力度，依法曝光典型失信案件。
机构身份与应办事项记录
-/
def check_54615066a49c_15 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "加强商务诚信建设，按照有关规定建立行业信用记录，开展行业诚信宣传、信用承诺、信用风险提示等活动，加大诚信市场主体示范宣传力度，依法曝光典型失信案件", .duty⟩
theorem rule_54615066a49c_15 (e : Evidence) :
    review check_54615066a49c_15 e = finding check_54615066a49c_15.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_15.office check_54615066a49c_15.remit = .yes :=
  seen_iff check_54615066a49c_15 e
example : tests check_54615066a49c_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当在公共服务、社会治理过程中，积极发挥信用建设作用，不断提高公共服务质量，提升社会治理水平。
机构身份与应办事项记录
-/
def check_54615066a49c_17 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "在公共服务、社会治理过程中，积极发挥信用建设作用，不断提高公共服务质量，提升社会治理水平", .duty⟩
theorem rule_54615066a49c_17 (e : Evidence) :
    review check_54615066a49c_17 e = finding check_54615066a49c_17.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_17.office check_54615066a49c_17.remit = .yes :=
  seen_iff check_54615066a49c_17 e
example : tests check_54615066a49c_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第十九条（节选）　司法机关应当加强司法公信建设，依法履行职能，完善监督制约机制，严格公正司法，推进司法机关及其工作人员信用管理，维护法律权威和社会公平正义，提高司法公信力。
机构身份与应办事项记录
-/
def check_54615066a49c_19 : Rule :=
  ⟨"司法机关", "加强司法公信建设，依法履行职能，完善监督制约机制，严格公正司法，推进司法机关及其工作人员信用管理，维护法律权威和社会公平正义，提高司法公信力", .duty⟩
theorem rule_54615066a49c_19 (e : Evidence) :
    review check_54615066a49c_19 e = finding check_54615066a49c_19.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_19.office check_54615066a49c_19.remit = .yes :=
  seen_iff check_54615066a49c_19 e
example : tests check_54615066a49c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十条（节选）　仲裁、律师事务、公证、司法鉴定、基层法律服务等机构应当加强自身信用建设，依法公平公正执业。
机构身份与应办事项记录
-/
def check_54615066a49c_20 : Rule :=
  ⟨"仲裁、律师事务、公证、司法鉴定、基层法律服务等机构", "加强自身信用建设，依法公平公正执业", .duty⟩
theorem rule_54615066a49c_20 (e : Evidence) :
    review check_54615066a49c_20 e = finding check_54615066a49c_20.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_20.office check_54615066a49c_20.remit = .yes :=
  seen_iff check_54615066a49c_20 e
example : tests check_54615066a49c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十一条（节选）　各级人民政府及有关部门应当加强农村信用体系建设，逐步完善涉农信用信息归集共享，将农民专业合作社等新型农业经营组织的信用信息纳入信用信息共享平台。
机构身份与应办事项记录
-/
def check_54615066a49c_21 : Rule :=
  ⟨"各级人民政府及有关部门", "加强农村信用体系建设，逐步完善涉农信用信息归集共享，将农民专业合作社等新型农业经营组织的信用信息纳入信用信息共享平台", .duty⟩
theorem rule_54615066a49c_21 (e : Evidence) :
    review check_54615066a49c_21 e = finding check_54615066a49c_21.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_21.office check_54615066a49c_21.remit = .yes :=
  seen_iff check_54615066a49c_21 e
example : tests check_54615066a49c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十二条（节选）　各级人民政府及有关部门应当建立健全告知承诺制度，对证明事项和涉企经营许可事项依照有关规定实行告知承诺制管理，完善告知承诺信用信息记录、归集、推送工作机制，将承诺人履行承诺情况全面纳入信用信息记录。
机构身份与应办事项记录
-/
def check_54615066a49c_22 : Rule :=
  ⟨"各级人民政府及有关部门", "建立健全告知承诺制度，对证明事项和涉企经营许可事项依照有关规定实行告知承诺制管理，完善告知承诺信用信息记录、归集、推送工作机制，将承诺人履行承诺情况全面纳入信用信息记录", .duty⟩
theorem rule_54615066a49c_22 (e : Evidence) :
    review check_54615066a49c_22 e = finding check_54615066a49c_22.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_22.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_22.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_22.office check_54615066a49c_22.remit = .yes :=
  seen_iff check_54615066a49c_22 e
example : tests check_54615066a49c_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第二十三条（节选）　各级人民政府及有关部门应当统筹推进诚信教育和诚信文化建设，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚信文化。
机构身份与应办事项记录
-/
def check_54615066a49c_23 : Rule :=
  ⟨"各级人民政府及有关部门", "统筹推进诚信教育和诚信文化建设，开展社会公德、职业道德、家庭美德和个人品德教育，树立诚信典范，弘扬诚信文化", .duty⟩
theorem rule_54615066a49c_23 (e : Evidence) :
    review check_54615066a49c_23 e = finding check_54615066a49c_23.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_23.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_23.office check_54615066a49c_23.remit = .yes :=
  seen_iff check_54615066a49c_23 e
example : tests check_54615066a49c_23 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十三条（节选）　县级以上人民政府发展改革部门应当公布公共信用信息查询服务指引，通过信用信息共享平台、信用网站、移动终端、服务窗口等途径提供便捷的免费查询服务。
机构身份与应办事项记录
-/
def check_54615066a49c_33 : Rule :=
  ⟨"县级以上人民政府发展改革部门", "公布公共信用信息查询服务指引，通过信用信息共享平台、信用网站、移动终端、服务窗口等途径提供便捷的免费查询服务", .duty⟩
theorem rule_54615066a49c_33 (e : Evidence) :
    review check_54615066a49c_33 e = finding check_54615066a49c_33.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_33.office check_54615066a49c_33.remit = .yes :=
  seen_iff check_54615066a49c_33 e
example : tests check_54615066a49c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当建立以信用为基础的新型监管机制，对行业信用实行分级分类监管，定期评价信用信息，并将信用评价结果信息依法依规在信用网站公示。
机构身份与应办事项记录
-/
def check_54615066a49c_38 : Rule :=
  ⟨"县级以上人民政府及其有关部门", "建立以信用为基础的新型监管机制，对行业信用实行分级分类监管，定期评价信用信息，并将信用评价结果信息依法依规在信用网站公示", .duty⟩
theorem rule_54615066a49c_38 (e : Evidence) :
    review check_54615066a49c_38 e = finding check_54615066a49c_38.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_38.office check_54615066a49c_38.remit = .yes :=
  seen_iff check_54615066a49c_38 e
example : tests check_54615066a49c_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第四十七条（节选）　国家机关以及法律法规授权的具有管理公共事务职能的组织应当依托信用信息共享平台，加强守信激励对象和失信主体信息交换共享，按照各自职责启动和运行守信激励和失信惩戒程序。
机构身份与应办事项记录
-/
def check_54615066a49c_47 : Rule :=
  ⟨"国家机关以及法律法规授权的具有管理公共事务职能的组织", "依托信用信息共享平台，加强守信激励对象和失信主体信息交换共享，按照各自职责启动和运行守信激励和失信惩戒程序", .duty⟩
theorem rule_54615066a49c_47 (e : Evidence) :
    review check_54615066a49c_47 e = finding check_54615066a49c_47.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_47.office check_54615066a49c_47.remit = .yes :=
  seen_iff check_54615066a49c_47 e
example : tests check_54615066a49c_47 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十六条（节选）　受理单位不得以任何形式向申请信用修复的主体收取费用。
机构身份与禁止事项记录
-/
def check_54615066a49c_56 : Rule :=
  ⟨"受理单位", "以任何形式向申请信用修复的主体收取费用", .prohibition⟩
theorem rule_54615066a49c_56 (e : Evidence) :
    review check_54615066a49c_56 e = finding check_54615066a49c_56.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_56.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_56.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_56.office check_54615066a49c_56.remit = .yes :=
  seen_iff check_54615066a49c_56 e
example : tests check_54615066a49c_56 =
    [.detected, .notSeen, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十七条（节选）　管理信用信息共享平台的机构、公共信用信息提供单位应当建立健全信用信息修复、变更协同联动机制，提高信用信息修复、变更效率，保障信用信息修复、变更的及时性、协同性和有效性。
机构身份与应办事项记录
-/
def check_54615066a49c_57 : Rule :=
  ⟨"管理信用信息共享平台的机构、公共信用信息提供单位", "建立健全信用信息修复、变更协同联动机制，提高信用信息修复、变更效率，保障信用信息修复、变更的及时性、协同性和有效性", .duty⟩
theorem rule_54615066a49c_57 (e : Evidence) :
    review check_54615066a49c_57 e = finding check_54615066a49c_57.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_57.office check_54615066a49c_57.remit = .yes :=
  seen_iff check_54615066a49c_57 e
example : tests check_54615066a49c_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十九条（节选）　县级以上人民政府有关部门应当加强信用服务市场监督管理，建立健全信用服务机构及其从业人员管理机制，完善信用服务市场监督管理制度。
机构身份与应办事项记录
-/
def check_54615066a49c_59 : Rule :=
  ⟨"县级以上人民政府有关部门", "加强信用服务市场监督管理，建立健全信用服务机构及其从业人员管理机制，完善信用服务市场监督管理制度", .duty⟩
theorem rule_54615066a49c_59 (e : Evidence) :
    review check_54615066a49c_59 e = finding check_54615066a49c_59.role true ↔ e.sameCase = true ∧
    e.identity check_54615066a49c_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_54615066a49c_59.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_54615066a49c_59.office check_54615066a49c_59.remit = .yes :=
  seen_iff check_54615066a49c_59 e
example : tests check_54615066a49c_59 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第八条（节选）　县级以上社会科学界联合会及其他部门应当按照各自职责，做好本地区本部门的社会科学普及工作。
机构身份与应办事项记录
-/
def check_5f8f937f020a_8 : Rule :=
  ⟨"县级以上社会科学界联合会及其他部门", "按照各自职责，做好本地区本部门的社会科学普及工作", .duty⟩
theorem rule_5f8f937f020a_8 (e : Evidence) :
    review check_5f8f937f020a_8 e = finding check_5f8f937f020a_8.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_8.office check_5f8f937f020a_8.remit = .yes :=
  seen_iff check_5f8f937f020a_8 e
example : tests check_5f8f937f020a_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第九条（节选）　各级社会科学界联合会应当建立专兼职相结合的社会科学普及队伍，建设社会科学人才库,为开展社会科学普及工作提供组织保障和智力支持。
机构身份与应办事项记录
-/
def check_5f8f937f020a_9 : Rule :=
  ⟨"各级社会科学界联合会", "建立专兼职相结合的社会科学普及队伍，建设社会科学人才库,为开展社会科学普及工作提供组织保障和智力支持", .duty⟩
theorem rule_5f8f937f020a_9 (e : Evidence) :
    review check_5f8f937f020a_9 e = finding check_5f8f937f020a_9.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_9.office check_5f8f937f020a_9.remit = .yes :=
  seen_iff check_5f8f937f020a_9 e
example : tests check_5f8f937f020a_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十条（节选）　国家机关、事业单位和社会团体应当结合各自工作，开展多种形式的社会科学普及活动。
机构身份与应办事项记录
-/
def check_5f8f937f020a_10 : Rule :=
  ⟨"国家机关、事业单位和社会团体", "结合各自工作，开展多种形式的社会科学普及活动", .duty⟩
theorem rule_5f8f937f020a_10 (e : Evidence) :
    review check_5f8f937f020a_10 e = finding check_5f8f937f020a_10.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_10.office check_5f8f937f020a_10.remit = .yes :=
  seen_iff check_5f8f937f020a_10 e
example : tests check_5f8f937f020a_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十一条（节选）　社会科学研究机构应当结合各自学科优势，在社会科学普及活动中发挥带动作用。
机构身份与应办事项记录
-/
def check_5f8f937f020a_11 : Rule :=
  ⟨"社会科学研究机构", "结合各自学科优势，在社会科学普及活动中发挥带动作用", .duty⟩
theorem rule_5f8f937f020a_11 (e : Evidence) :
    review check_5f8f937f020a_11 e = finding check_5f8f937f020a_11.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_11.office check_5f8f937f020a_11.remit = .yes :=
  seen_iff check_5f8f937f020a_11 e
example : tests check_5f8f937f020a_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十二条（节选）　各级各类学校应当把提高学生的社会科学素养作为全面实施素质教育的重要内容，组织开展形式多样的社会科学普及活动。
机构身份与应办事项记录
-/
def check_5f8f937f020a_12 : Rule :=
  ⟨"各级各类学校", "把提高学生的社会科学素养作为全面实施素质教育的重要内容，组织开展形式多样的社会科学普及活动", .duty⟩
theorem rule_5f8f937f020a_12 (e : Evidence) :
    review check_5f8f937f020a_12 e = finding check_5f8f937f020a_12.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_12.office check_5f8f937f020a_12.remit = .yes :=
  seen_iff check_5f8f937f020a_12 e
example : tests check_5f8f937f020a_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十三条（节选）　影视制作、书刊出版和放映机构应当扶持社会科学普及影视作品、书刊的制作、发行和放映。
机构身份与应办事项记录
-/
def check_5f8f937f020a_13 : Rule :=
  ⟨"影视制作、书刊出版和放映机构", "扶持社会科学普及影视作品、书刊的制作、发行和放映", .duty⟩
theorem rule_5f8f937f020a_13 (e : Evidence) :
    review check_5f8f937f020a_13 e = finding check_5f8f937f020a_13.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_13.office check_5f8f937f020a_13.remit = .yes :=
  seen_iff check_5f8f937f020a_13 e
example : tests check_5f8f937f020a_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当利用集市、文化馆等公共场所开展经常性的社会科学普及活动。
机构身份与应办事项记录
-/
def check_5f8f937f020a_15 : Rule :=
  ⟨"乡镇人民政府、街道办事处", "利用集市、文化馆等公共场所开展经常性的社会科学普及活动", .duty⟩
theorem rule_5f8f937f020a_15 (e : Evidence) :
    review check_5f8f937f020a_15 e = finding check_5f8f937f020a_15.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_15.office check_5f8f937f020a_15.remit = .yes :=
  seen_iff check_5f8f937f020a_15 e
example : tests check_5f8f937f020a_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第十六条（节选）　县级以上人民政府应当将社会科学普及经费列入同级财政预算，并随着国民经济增长逐步提高，保障社会科学普及工作的开展。
机构身份与应办事项记录
-/
def check_5f8f937f020a_16 : Rule :=
  ⟨"县级以上人民政府", "将社会科学普及经费列入同级财政预算，并随着国民经济增长逐步提高，保障社会科学普及工作的开展", .duty⟩
theorem rule_5f8f937f020a_16 (e : Evidence) :
    review check_5f8f937f020a_16 e = finding check_5f8f937f020a_16.role true ↔ e.sameCase = true ∧
    e.identity check_5f8f937f020a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5f8f937f020a_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5f8f937f020a_16.office check_5f8f937f020a_16.remit = .yes :=
  seen_iff check_5f8f937f020a_16 e
example : tests check_5f8f937f020a_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第五条（节选）　县级以上人民政府负责组织实施禁牧封育工作，建立健全工作协调机制和目标考核机制，将禁牧封育工作纳入环境保护和生态建设规划，所需经费列入本级财政预算。
机构身份与职责记录
-/
def check_bc0cb4762cbd_5 : Rule :=
  ⟨"县级以上人民政府", "组织实施禁牧封育工作，建立健全工作协调机制和目标考核机制，将禁牧封育工作纳入环境保护和生态建设规划，所需经费列入本级财政预算", .responsible⟩
theorem rule_bc0cb4762cbd_5 (e : Evidence) :
    review check_bc0cb4762cbd_5 e = finding check_bc0cb4762cbd_5.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_5.office check_bc0cb4762cbd_5.remit = .yes :=
  seen_iff check_bc0cb4762cbd_5 e
example : tests check_bc0cb4762cbd_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第七条（节选）　各级人民政府应当加强对禁牧封育工作的宣传，对在禁牧封育中做出显著成绩的单位和个人，给予表彰和奖励。
机构身份与应办事项记录
-/
def check_bc0cb4762cbd_7 : Rule :=
  ⟨"各级人民政府", "加强对禁牧封育工作的宣传，对在禁牧封育中做出显著成绩的单位和个人，给予表彰和奖励", .duty⟩
theorem rule_bc0cb4762cbd_7 (e : Evidence) :
    review check_bc0cb4762cbd_7 e = finding check_bc0cb4762cbd_7.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_7.office check_bc0cb4762cbd_7.remit = .yes :=
  seen_iff check_bc0cb4762cbd_7 e
example : tests check_bc0cb4762cbd_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十一条（节选）　县级人民政府农牧、林业主管部门和乡（镇）人民政府应当加强对禁牧区域的管理，制定管护制度，落实管护责任。
机构身份与应办事项记录
-/
def check_bc0cb4762cbd_11 : Rule :=
  ⟨"县级人民政府农牧、林业主管部门和乡（镇）人民政府", "加强对禁牧区域的管理，制定管护制度，落实管护责任", .duty⟩
theorem rule_bc0cb4762cbd_11 (e : Evidence) :
    review check_bc0cb4762cbd_11 e = finding check_bc0cb4762cbd_11.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_11.office check_bc0cb4762cbd_11.remit = .yes :=
  seen_iff check_bc0cb4762cbd_11 e
example : tests check_bc0cb4762cbd_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十三条（节选）　县级以上人民政府应当根据国家和自治区规定对禁牧区域内的单位和个人给予生态保护补偿和奖励。
机构身份与应办事项记录
-/
def check_bc0cb4762cbd_13 : Rule :=
  ⟨"县级以上人民政府", "根据国家和自治区规定对禁牧区域内的单位和个人给予生态保护补偿和奖励", .duty⟩
theorem rule_bc0cb4762cbd_13 (e : Evidence) :
    review check_bc0cb4762cbd_13 e = finding check_bc0cb4762cbd_13.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_13.office check_bc0cb4762cbd_13.remit = .yes :=
  seen_iff check_bc0cb4762cbd_13 e
example : tests check_bc0cb4762cbd_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十五条（节选）　县级以上人民政府应当增加草原、林地建设投入，支持、鼓励单位和个人采取补播、补种、围栏等措施，改良、培育草原、林地，恢复生态植被。
机构身份与应办事项记录
-/
def check_bc0cb4762cbd_15 : Rule :=
  ⟨"县级以上人民政府", "增加草原、林地建设投入，支持、鼓励单位和个人采取补播、补种、围栏等措施，改良、培育草原、林地，恢复生态植被", .duty⟩
theorem rule_bc0cb4762cbd_15 (e : Evidence) :
    review check_bc0cb4762cbd_15 e = finding check_bc0cb4762cbd_15.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_15.office check_bc0cb4762cbd_15.remit = .yes :=
  seen_iff check_bc0cb4762cbd_15 e
example : tests check_bc0cb4762cbd_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第十七条（节选）　各级人民政府应当加强禁牧区域内农村产业结构调整，引导、扶持适宜当地发展的产业，促进农民增收。
机构身份与应办事项记录
-/
def check_bc0cb4762cbd_17 : Rule :=
  ⟨"各级人民政府", "加强禁牧区域内农村产业结构调整，引导、扶持适宜当地发展的产业，促进农民增收", .duty⟩
theorem rule_bc0cb4762cbd_17 (e : Evidence) :
    review check_bc0cb4762cbd_17 e = finding check_bc0cb4762cbd_17.role true ↔ e.sameCase = true ∧
    e.identity check_bc0cb4762cbd_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc0cb4762cbd_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc0cb4762cbd_17.office check_bc0cb4762cbd_17.remit = .yes :=
  seen_iff check_bc0cb4762cbd_17 e
example : tests check_bc0cb4762cbd_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第八条（节选）　县级以上人民政府应当加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，组织实施全民科学素质行动，建立科普工作协调机制，为开展科普活动创造良好的环境和条件。
机构身份与应办事项记录
-/
def check_01dabb1abfae_8 : Rule :=
  ⟨"县级以上人民政府", "加强对科普工作的领导，将科普工作纳入国民经济和社会发展规划，组织实施全民科学素质行动，建立科普工作协调机制，为开展科普活动创造良好的环境和条件", .duty⟩
theorem rule_01dabb1abfae_8 (e : Evidence) :
    review check_01dabb1abfae_8 e = finding check_01dabb1abfae_8.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_8.office check_01dabb1abfae_8.remit = .yes :=
  seen_iff check_01dabb1abfae_8 e
example : tests check_01dabb1abfae_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十条（节选）　县级以上人民政府教育主管部门应当建立健全学校科普课程和考核评价体系，加强学校科普师资建设，支持中小学科普研学实践活动，提高学生的科学素质。
机构身份与应办事项记录
-/
def check_01dabb1abfae_10 : Rule :=
  ⟨"县级以上人民政府教育主管部门", "建立健全学校科普课程和考核评价体系，加强学校科普师资建设，支持中小学科普研学实践活动，提高学生的科学素质", .duty⟩
theorem rule_01dabb1abfae_10 (e : Evidence) :
    review check_01dabb1abfae_10 e = finding check_01dabb1abfae_10.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_10.office check_01dabb1abfae_10.remit = .yes :=
  seen_iff check_01dabb1abfae_10 e
example : tests check_01dabb1abfae_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十一条（节选）　县级以上人民政府工业和信息化主管部门应当围绕现代化工、新型材料、数字信息、高端装备等产业领域，开展相关科普活动。
机构身份与应办事项记录
-/
def check_01dabb1abfae_11 : Rule :=
  ⟨"县级以上人民政府工业和信息化主管部门", "围绕现代化工、新型材料、数字信息、高端装备等产业领域，开展相关科普活动", .duty⟩
theorem rule_01dabb1abfae_11 (e : Evidence) :
    review check_01dabb1abfae_11 e = finding check_01dabb1abfae_11.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_11.office check_01dabb1abfae_11.remit = .yes :=
  seen_iff check_01dabb1abfae_11 e
example : tests check_01dabb1abfae_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十二条（节选）　县级以上人民政府农业农村主管部门应当组织开展农业技术培训、指导和咨询服务等活动，支持农技推广人员、农业技术专家等开展农业科普服务，普及农业科技知识。
机构身份与应办事项记录
-/
def check_01dabb1abfae_12 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门", "组织开展农业技术培训、指导和咨询服务等活动，支持农技推广人员、农业技术专家等开展农业科普服务，普及农业科技知识", .duty⟩
theorem rule_01dabb1abfae_12 (e : Evidence) :
    review check_01dabb1abfae_12 e = finding check_01dabb1abfae_12.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_12.office check_01dabb1abfae_12.remit = .yes :=
  seen_iff check_01dabb1abfae_12 e
example : tests check_01dabb1abfae_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十四条（节选）　县级以上人民政府文化和旅游主管部门应当支持旅游经营者开发科普旅游线路和科普文创产品，会同科学技术协会等单位向社会公众推介特色科普旅游资源。
机构身份与应办事项记录
-/
def check_01dabb1abfae_14 : Rule :=
  ⟨"县级以上人民政府文化和旅游主管部门", "支持旅游经营者开发科普旅游线路和科普文创产品，会同科学技术协会等单位向社会公众推介特色科普旅游资源", .duty⟩
theorem rule_01dabb1abfae_14 (e : Evidence) :
    review check_01dabb1abfae_14 e = finding check_01dabb1abfae_14.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_14.office check_01dabb1abfae_14.remit = .yes :=
  seen_iff check_01dabb1abfae_14 e
example : tests check_01dabb1abfae_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第十九条（节选）　高等学校应当发挥科教资源优势，开设科技相关通识课程，加强科研诚信和科技伦理教育，支持和组织师生开展面向社会公众的科普活动，将教师、科技人员的科普工作和成果纳入业绩考核范畴。
机构身份与应办事项记录
-/
def check_01dabb1abfae_19 : Rule :=
  ⟨"高等学校", "发挥科教资源优势，开设科技相关通识课程，加强科研诚信和科技伦理教育，支持和组织师生开展面向社会公众的科普活动，将教师、科技人员的科普工作和成果纳入业绩考核范畴", .duty⟩
theorem rule_01dabb1abfae_19 (e : Evidence) :
    review check_01dabb1abfae_19 e = finding check_01dabb1abfae_19.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_19.office check_01dabb1abfae_19.remit = .yes :=
  seen_iff check_01dabb1abfae_19 e
example : tests check_01dabb1abfae_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十五条（节选）　干部教育培训机构应当将科学素质教育纳入教育培训内容，加强科学精神、科学思想培育，组织开展前沿科技知识和全球科技发展趋势学习，提高领导干部的科学决策水平、科学治理能力和公务员的科学履职能力。
机构身份与应办事项记录
-/
def check_01dabb1abfae_25 : Rule :=
  ⟨"干部教育培训机构", "将科学素质教育纳入教育培训内容，加强科学精神、科学思想培育，组织开展前沿科技知识和全球科技发展趋势学习，提高领导干部的科学决策水平、科学治理能力和公务员的科学履职能力", .duty⟩
theorem rule_01dabb1abfae_25 (e : Evidence) :
    review check_01dabb1abfae_25 e = finding check_01dabb1abfae_25.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_25.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_25.office check_01dabb1abfae_25.remit = .yes :=
  seen_iff check_01dabb1abfae_25 e
example : tests check_01dabb1abfae_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十八条（节选）　图书馆、博物馆、文化馆、规划展览馆、体育场馆、青少年宫、妇女儿童活动中心等公共文化设施管理单位应当组织开展科普教育活动，提高服务供给能力，增强公众科普体验。
机构身份与应办事项记录
-/
def check_01dabb1abfae_28 : Rule :=
  ⟨"图书馆、博物馆、文化馆、规划展览馆、体育场馆、青少年宫、妇女儿童活动中心等公共文化设施管理单位", "组织开展科普教育活动，提高服务供给能力，增强公众科普体验", .duty⟩
theorem rule_01dabb1abfae_28 (e : Evidence) :
    review check_01dabb1abfae_28 e = finding check_01dabb1abfae_28.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_28.office check_01dabb1abfae_28.remit = .yes :=
  seen_iff check_01dabb1abfae_28 e
example : tests check_01dabb1abfae_28 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十条（节选）　县级以上人民政府科学技术行政部门、科学技术协会应当加强对科普教育基地建设和运营的指导，鼓励和支持高等学校、科研机构、企业等创建科普教育基地。
机构身份与应办事项记录
-/
def check_01dabb1abfae_30 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门、科学技术协会", "加强对科普教育基地建设和运营的指导，鼓励和支持高等学校、科研机构、企业等创建科普教育基地", .duty⟩
theorem rule_01dabb1abfae_30 (e : Evidence) :
    review check_01dabb1abfae_30 e = finding check_01dabb1abfae_30.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_30.office check_01dabb1abfae_30.remit = .yes :=
  seen_iff check_01dabb1abfae_30 e
example : tests check_01dabb1abfae_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十九条（节选）　科学技术协会应当会同有关部门加强科普志愿者队伍建设，建立健全科普服务激励机制，规范科普志愿者招募、注册和管理等工作，组织开展科普业务培训和工作交流，维护科普志愿者合法权益。
机构身份与应办事项记录
-/
def check_01dabb1abfae_39 : Rule :=
  ⟨"科学技术协会", "会同有关部门加强科普志愿者队伍建设，建立健全科普服务激励机制，规范科普志愿者招募、注册和管理等工作，组织开展科普业务培训和工作交流，维护科普志愿者合法权益", .duty⟩
theorem rule_01dabb1abfae_39 (e : Evidence) :
    review check_01dabb1abfae_39 e = finding check_01dabb1abfae_39.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_39.office check_01dabb1abfae_39.remit = .yes :=
  seen_iff check_01dabb1abfae_39 e
example : tests check_01dabb1abfae_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十条（节选）　县级以上人民政府应当将科普经费列入本级财政预算，完善科普投入经费保障机制，逐步提高科普投入水平，保障科普工作顺利开展。
机构身份与应办事项记录
-/
def check_01dabb1abfae_40 : Rule :=
  ⟨"县级以上人民政府", "将科普经费列入本级财政预算，完善科普投入经费保障机制，逐步提高科普投入水平，保障科普工作顺利开展", .duty⟩
theorem rule_01dabb1abfae_40 (e : Evidence) :
    review check_01dabb1abfae_40 e = finding check_01dabb1abfae_40.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_40.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_40.office check_01dabb1abfae_40.remit = .yes :=
  seen_iff check_01dabb1abfae_40 e
example : tests check_01dabb1abfae_40 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十二条（节选）　县级以上人民政府应当加强科普信息化建设，支持数字化科普场馆、专业性科普网站等公共服务平台建设，利用大数据、人工智能等先进技术手段拓宽传播渠道，满足公众多元化、个性化科普需求。
机构身份与应办事项记录
-/
def check_01dabb1abfae_42 : Rule :=
  ⟨"县级以上人民政府", "加强科普信息化建设，支持数字化科普场馆、专业性科普网站等公共服务平台建设，利用大数据、人工智能等先进技术手段拓宽传播渠道，满足公众多元化、个性化科普需求", .duty⟩
theorem rule_01dabb1abfae_42 (e : Evidence) :
    review check_01dabb1abfae_42 e = finding check_01dabb1abfae_42.role true ↔ e.sameCase = true ∧
    e.identity check_01dabb1abfae_42.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_01dabb1abfae_42.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_01dabb1abfae_42.office check_01dabb1abfae_42.remit = .yes :=
  seen_iff check_01dabb1abfae_42 e
example : tests check_01dabb1abfae_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六条（节选）　县级以上人民政府应当将科学技术进步工作纳入国民经济和社会发展规划，制定科技创新规划，建立科学技术进步考核体系，保障科学技术进步与经济社会发展相协调。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_6 : Rule :=
  ⟨"县级以上人民政府", "将科学技术进步工作纳入国民经济和社会发展规划，制定科技创新规划，建立科学技术进步考核体系，保障科学技术进步与经济社会发展相协调", .duty⟩
theorem rule_898d4aa30c8c_6 (e : Evidence) :
    review check_898d4aa30c8c_6 e = finding check_898d4aa30c8c_6.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_6.office check_898d4aa30c8c_6.remit = .yes :=
  seen_iff check_898d4aa30c8c_6 e
example : tests check_898d4aa30c8c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十条（节选）　各级人民政府及有关部门应当推进科学技术普及工作，加强科学技术普及基础设施和能力建设，开展多种形式的科学技术普及活动，提高全体公民特别是青少年的科学文化素养。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_10 : Rule :=
  ⟨"各级人民政府及有关部门", "推进科学技术普及工作，加强科学技术普及基础设施和能力建设，开展多种形式的科学技术普及活动，提高全体公民特别是青少年的科学文化素养", .duty⟩
theorem rule_898d4aa30c8c_10 (e : Evidence) :
    review check_898d4aa30c8c_10 e = finding check_898d4aa30c8c_10.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_10.office check_898d4aa30c8c_10.remit = .yes :=
  seen_iff check_898d4aa30c8c_10 e
example : tests check_898d4aa30c8c_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十八条（节选）　县级以上人民政府应当支持开展关键核心技术攻关和产业共性技术研发。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_18 : Rule :=
  ⟨"县级以上人民政府", "支持开展关键核心技术攻关和产业共性技术研发", .duty⟩
theorem rule_898d4aa30c8c_18 (e : Evidence) :
    review check_898d4aa30c8c_18 e = finding check_898d4aa30c8c_18.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_18.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_18.office check_898d4aa30c8c_18.remit = .yes :=
  seen_iff check_898d4aa30c8c_18 e
example : tests check_898d4aa30c8c_18 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第十九条（节选）　县级以上人民政府应当创新科学技术计划项目形成机制，促进科学技术计划项目组织实施，吸引集聚区内外优势力量协同创新，提升科研攻关的精准性、实效性。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_19 : Rule :=
  ⟨"县级以上人民政府", "创新科学技术计划项目形成机制，促进科学技术计划项目组织实施，吸引集聚区内外优势力量协同创新，提升科研攻关的精准性、实效性", .duty⟩
theorem rule_898d4aa30c8c_19 (e : Evidence) :
    review check_898d4aa30c8c_19 e = finding check_898d4aa30c8c_19.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_19.office check_898d4aa30c8c_19.remit = .yes :=
  seen_iff check_898d4aa30c8c_19 e
example : tests check_898d4aa30c8c_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十条（节选）　县级以上人民政府及有关部门应当采取措施，支持农业科学技术基础研究和应用研究，加强农业科技创新体系、农业技术推广体系和农村信息化服务体系建设，加快农业新品种、新技术的开发、引进和推广应用。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_20 : Rule :=
  ⟨"县级以上人民政府及有关部门", "采取措施，支持农业科学技术基础研究和应用研究，加强农业科技创新体系、农业技术推广体系和农村信息化服务体系建设，加快农业新品种、新技术的开发、引进和推广应用", .duty⟩
theorem rule_898d4aa30c8c_20 (e : Evidence) :
    review check_898d4aa30c8c_20 e = finding check_898d4aa30c8c_20.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_20.office check_898d4aa30c8c_20.remit = .yes :=
  seen_iff check_898d4aa30c8c_20 e
example : tests check_898d4aa30c8c_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十一条（节选）　县级以上人民政府应当加强科技园区、大学科技园、产业技术研究院、科技成果转化示范区等成果转化载体建设，促进科技成果扩散、流动、共享、应用，提高科技成果转化和产业化水平。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_21 : Rule :=
  ⟨"县级以上人民政府", "加强科技园区、大学科技园、产业技术研究院、科技成果转化示范区等成果转化载体建设，促进科技成果扩散、流动、共享、应用，提高科技成果转化和产业化水平", .duty⟩
theorem rule_898d4aa30c8c_21 (e : Evidence) :
    review check_898d4aa30c8c_21 e = finding check_898d4aa30c8c_21.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_21.office check_898d4aa30c8c_21.remit = .yes :=
  seen_iff check_898d4aa30c8c_21 e
example : tests check_898d4aa30c8c_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第二十九条（节选）　县级以上人民政府应当采取措施，引导企业与科学技术研究开发机构、高等学校等合作建立创新联合体，建设共性技术平台，协同开展关键技术研究开发，促进科技成果转化。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_29 : Rule :=
  ⟨"县级以上人民政府", "采取措施，引导企业与科学技术研究开发机构、高等学校等合作建立创新联合体，建设共性技术平台，协同开展关键技术研究开发，促进科技成果转化", .duty⟩
theorem rule_898d4aa30c8c_29 (e : Evidence) :
    review check_898d4aa30c8c_29 e = finding check_898d4aa30c8c_29.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_29.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_29.office check_898d4aa30c8c_29.remit = .yes :=
  seen_iff check_898d4aa30c8c_29 e
example : tests check_898d4aa30c8c_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十三条（节选）　县级以上人民政府应当支持建立新型研究开发机构。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_33 : Rule :=
  ⟨"县级以上人民政府", "支持建立新型研究开发机构", .duty⟩
theorem rule_898d4aa30c8c_33 (e : Evidence) :
    review check_898d4aa30c8c_33 e = finding check_898d4aa30c8c_33.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_33.office check_898d4aa30c8c_33.remit = .yes :=
  seen_iff check_898d4aa30c8c_33 e
example : tests check_898d4aa30c8c_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第三十九条（节选）　各级人民政府应当建立和完善科学技术人员流动机制。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_39 : Rule :=
  ⟨"各级人民政府", "建立和完善科学技术人员流动机制", .duty⟩
theorem rule_898d4aa30c8c_39 (e : Evidence) :
    review check_898d4aa30c8c_39 e = finding check_898d4aa30c8c_39.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_39.office check_898d4aa30c8c_39.remit = .yes :=
  seen_iff check_898d4aa30c8c_39 e
example : tests check_898d4aa30c8c_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十三条（节选）　县级以上人民政府及有关部门应当坚持以创新价值、能力、贡献为导向，实行符合科技创新规律和人才成长规律的科学技术人员分类评价制度。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_43 : Rule :=
  ⟨"县级以上人民政府及有关部门", "坚持以创新价值、能力、贡献为导向，实行符合科技创新规律和人才成长规律的科学技术人员分类评价制度", .duty⟩
theorem rule_898d4aa30c8c_43 (e : Evidence) :
    review check_898d4aa30c8c_43 e = finding check_898d4aa30c8c_43.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_43.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_43.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_43.office check_898d4aa30c8c_43.remit = .yes :=
  seen_iff check_898d4aa30c8c_43 e
example : tests check_898d4aa30c8c_43 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第四十五条（节选）　科学技术研究开发机构、高等学校、企业事业单位应当鼓励和支持科学技术人员参加科技特派员工作，开展科学技术服务和成果转化活动。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_45 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业单位", "鼓励和支持科学技术人员参加科技特派员工作，开展科学技术服务和成果转化活动", .duty⟩
theorem rule_898d4aa30c8c_45 (e : Evidence) :
    review check_898d4aa30c8c_45 e = finding check_898d4aa30c8c_45.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_45.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_45.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_45.office check_898d4aa30c8c_45.remit = .yes :=
  seen_iff check_898d4aa30c8c_45 e
example : tests check_898d4aa30c8c_45 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十二条（节选）　县级以上人民政府应当优化科技投入结构，改进财政科技投入方式，建立和完善科学技术投融资机制，通过普惠性财政补贴、风险补偿、奖励补助、金融支持等多种投入方式，激励全社会开展科技创新。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_52 : Rule :=
  ⟨"县级以上人民政府", "优化科技投入结构，改进财政科技投入方式，建立和完善科学技术投融资机制，通过普惠性财政补贴、风险补偿、奖励补助、金融支持等多种投入方式，激励全社会开展科技创新", .duty⟩
theorem rule_898d4aa30c8c_52 (e : Evidence) :
    review check_898d4aa30c8c_52 e = finding check_898d4aa30c8c_52.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_52.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_52.office check_898d4aa30c8c_52.remit = .yes :=
  seen_iff check_898d4aa30c8c_52 e
example : tests check_898d4aa30c8c_52 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十四条（节选）　县级以上人民政府应当将科学技术基础设施建设纳入本级财政预算，支持科学技术研究基地、创新平台和创新创业载体建设，在政策、资金、人才、土地、场所等方面予以优先保障。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_54 : Rule :=
  ⟨"县级以上人民政府", "将科学技术基础设施建设纳入本级财政预算，支持科学技术研究基地、创新平台和创新创业载体建设，在政策、资金、人才、土地、场所等方面予以优先保障", .duty⟩
theorem rule_898d4aa30c8c_54 (e : Evidence) :
    review check_898d4aa30c8c_54 e = finding check_898d4aa30c8c_54.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_54.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_54.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_54.office check_898d4aa30c8c_54.remit = .yes :=
  seen_iff check_898d4aa30c8c_54 e
example : tests check_898d4aa30c8c_54 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第五十七条（节选）　县级以上人民政府财政、科学技术行政部门应当加强财政性科学技术资金统筹和绩效管理，提高资金配置效率和使用效益。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_57 : Rule :=
  ⟨"县级以上人民政府财政、科学技术行政部门", "加强财政性科学技术资金统筹和绩效管理，提高资金配置效率和使用效益", .duty⟩
theorem rule_898d4aa30c8c_57 (e : Evidence) :
    review check_898d4aa30c8c_57 e = finding check_898d4aa30c8c_57.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_57.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_57.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_57.office check_898d4aa30c8c_57.remit = .yes :=
  seen_iff check_898d4aa30c8c_57 e
example : tests check_898d4aa30c8c_57 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十条（节选）　县级以上人民政府科学技术行政部门和相关行业部门应当加强科学技术计划项目管理，强化对项目实效的考核评价。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_60 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门和相关行业部门", "加强科学技术计划项目管理，强化对项目实效的考核评价", .duty⟩
theorem rule_898d4aa30c8c_60 (e : Evidence) :
    review check_898d4aa30c8c_60 e = finding check_898d4aa30c8c_60.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_60.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_60.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_60.office check_898d4aa30c8c_60.remit = .yes :=
  seen_iff check_898d4aa30c8c_60 e
example : tests check_898d4aa30c8c_60 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十三条（节选）　县级以上人民政府及有关部门应当健全科技成果评价机制，建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，构建政府、社会组织、企业、投融资机构、第三方评价机构、专家学者等共同参与的多元评价体系，强化科技成果高质量供给与转化应用。
机构身份与应办事项记录
-/
def check_898d4aa30c8c_63 : Rule :=
  ⟨"县级以上人民政府及有关部门", "健全科技成果评价机制，建立以成果创新水平、转化应用绩效、对经济社会发展的实际贡献为核心的评价导向，构建政府、社会组织、企业、投融资机构、第三方评价机构、专家学者等共同参与的多元评价体系，强化科技成果高质量供给与转化应用", .duty⟩
theorem rule_898d4aa30c8c_63 (e : Evidence) :
    review check_898d4aa30c8c_63 e = finding check_898d4aa30c8c_63.role true ↔ e.sameCase = true ∧
    e.identity check_898d4aa30c8c_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_898d4aa30c8c_63.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_898d4aa30c8c_63.office check_898d4aa30c8c_63.remit = .yes :=
  seen_iff check_898d4aa30c8c_63 e
example : tests check_898d4aa30c8c_63 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第四条（节选）　县级以上人民政府应当按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，将粮食安全保障纳入国民经济和社会发展规划，并将粮食安全保障所需经费列入本级财政预算。
机构身份与应办事项记录
-/
def check_35c773aaf66f_4 : Rule :=
  ⟨"县级以上人民政府", "按照粮食安全党政同责的要求，承担保障本行政区域粮食安全的具体责任，将粮食安全保障纳入国民经济和社会发展规划，并将粮食安全保障所需经费列入本级财政预算", .duty⟩
theorem rule_35c773aaf66f_4 (e : Evidence) :
    review check_35c773aaf66f_4 e = finding check_35c773aaf66f_4.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_4.office check_35c773aaf66f_4.remit = .yes :=
  seen_iff check_35c773aaf66f_4 e
example : tests check_35c773aaf66f_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第六条（节选）　县级以上人民政府应当建立健全粮食安全保障投入机制，完善加强粮食安全保障的财政、金融、用地、用水等政策制度，引导社会资本投入粮食生产、储备、流通、加工等领域。
机构身份与应办事项记录
-/
def check_35c773aaf66f_6 : Rule :=
  ⟨"县级以上人民政府", "建立健全粮食安全保障投入机制，完善加强粮食安全保障的财政、金融、用地、用水等政策制度，引导社会资本投入粮食生产、储备、流通、加工等领域", .duty⟩
theorem rule_35c773aaf66f_6 (e : Evidence) :
    review check_35c773aaf66f_6 e = finding check_35c773aaf66f_6.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_6.office check_35c773aaf66f_6.remit = .yes :=
  seen_iff check_35c773aaf66f_6 e
example : tests check_35c773aaf66f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第七条（节选）　县级以上人民政府应当加强粮食安全科技创新和信息化建设，支持粮食领域基础研究、关键技术研发和标准化工作，加大粮食生产、储备、流通、加工等领域的科技投入。
机构身份与应办事项记录
-/
def check_35c773aaf66f_7 : Rule :=
  ⟨"县级以上人民政府", "加强粮食安全科技创新和信息化建设，支持粮食领域基础研究、关键技术研发和标准化工作，加大粮食生产、储备、流通、加工等领域的科技投入", .duty⟩
theorem rule_35c773aaf66f_7 (e : Evidence) :
    review check_35c773aaf66f_7 e = finding check_35c773aaf66f_7.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_7.office check_35c773aaf66f_7.remit = .yes :=
  seen_iff check_35c773aaf66f_7 e
example : tests check_35c773aaf66f_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第九条（节选）　县级以上人民政府应当根据粮食和重要农产品保供目标任务，加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构。
机构身份与应办事项记录
-/
def check_35c773aaf66f_9 : Rule :=
  ⟨"县级以上人民政府", "根据粮食和重要农产品保供目标任务，加强耕地种植用途管控，落实耕地利用优先序，调整优化种植结构", .duty⟩
theorem rule_35c773aaf66f_9 (e : Evidence) :
    review check_35c773aaf66f_9 e = finding check_35c773aaf66f_9.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_9.office check_35c773aaf66f_9.remit = .yes :=
  seen_iff check_35c773aaf66f_9 e
example : tests check_35c773aaf66f_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十一条（节选）　县级以上人民政府应当采取措施稳定粮食播种面积，统筹安排各类涉农奖补资金，重点保障粮食生产合理用水需求，加大对粮食生产的扶持力度。
机构身份与应办事项记录
-/
def check_35c773aaf66f_11 : Rule :=
  ⟨"县级以上人民政府", "采取措施稳定粮食播种面积，统筹安排各类涉农奖补资金，重点保障粮食生产合理用水需求，加大对粮食生产的扶持力度", .duty⟩
theorem rule_35c773aaf66f_11 (e : Evidence) :
    review check_35c773aaf66f_11 e = finding check_35c773aaf66f_11.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_11.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_11.office check_35c773aaf66f_11.remit = .yes :=
  seen_iff check_35c773aaf66f_11 e
example : tests check_35c773aaf66f_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b30ce7a416200
原文节选
第十六条（节选）　承储自治区级政府粮食储备的企业应当按照公益性定位要求，剥离商业性经营业务。
机构身份与应办事项记录
-/
def check_35c773aaf66f_16 : Rule :=
  ⟨"承储自治区级政府粮食储备的企业", "按照公益性定位要求，剥离商业性经营业务", .duty⟩
theorem rule_35c773aaf66f_16 (e : Evidence) :
    review check_35c773aaf66f_16 e = finding check_35c773aaf66f_16.role true ↔ e.sameCase = true ∧
    e.identity check_35c773aaf66f_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_35c773aaf66f_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_35c773aaf66f_16.office check_35c773aaf66f_16.remit = .yes :=
  seen_iff check_35c773aaf66f_16 e
example : tests check_35c773aaf66f_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第二十七条（节选）　市、区人民政府及其有关部门应当建立健全应急供应链智慧分级响应和联防联控机制，建设应急用工、物流与供应链协同调度平台，根据应急响应级别、国内国际市场动态和本行政区域产业结构优化升级需要，为市场主体提供人力资源、设施设备、供给需求、知识产权保护和政策信息等服务。
层级履行核对
-/
def check_0b518ae15e59_27 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "建立健全应急供应链智慧分级响应和联防联控机制，建设应急用工、物流与供应链协同调度平台，根据应急响应级别、国内国际市场动态和本行政区域产业结构优化升级需要，为市场主体提供人力资源、设施设备、供给需求、知识产权保护和政策信息等服务"⟩
theorem rule_0b518ae15e59_27 (e : Evidence) :
    review check_0b518ae15e59_27 e = .differentLevel ↔
    (e check_0b518ae15e59_27).area = .yes ∧ ∃ k, (e check_0b518ae15e59_27).category = some k ∧
      k ∉ check_0b518ae15e59_27.named := other_level_iff check_0b518ae15e59_27 e
example : tests check_0b518ae15e59_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十八条（节选）　市、区人民政府应当完善交通基础设施布局，推动区域交通一体化，健全立体式综合交通网络，优化城市交通出行结构，推动绿色交通发展，逐步分区域试行自动驾驶商业化出行服务，提升交通运输质量、效率、安全度、便捷度。
层级履行核对
-/
def check_0b518ae15e59_58 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "完善交通基础设施布局，推动区域交通一体化，健全立体式综合交通网络，优化城市交通出行结构，推动绿色交通发展，逐步分区域试行自动驾驶商业化出行服务，提升交通运输质量、效率、安全度、便捷度"⟩
theorem rule_0b518ae15e59_58 (e : Evidence) :
    review check_0b518ae15e59_58 e = .differentLevel ↔
    (e check_0b518ae15e59_58).area = .yes ∧ ∃ k, (e check_0b518ae15e59_58).category = some k ∧
      k ∉ check_0b518ae15e59_58.named := other_level_iff check_0b518ae15e59_58 e
example : tests check_0b518ae15e59_58 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十二条（节选）　市、区人民政府应当深化综合行政执法体制改革，推进相对集中行使行政处罚权，减少执法主体和执法层级；
层级履行核对
-/
def check_0b518ae15e59_72 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "深化综合行政执法体制改革，推进相对集中行使行政处罚权，减少执法主体和执法层级"⟩
theorem rule_0b518ae15e59_72 (e : Evidence) :
    review check_0b518ae15e59_72 e = .differentLevel ↔
    (e check_0b518ae15e59_72).area = .yes ∧ ∃ k, (e check_0b518ae15e59_72).category = some k ∧
      k ∉ check_0b518ae15e59_72.named := other_level_iff check_0b518ae15e59_72 e
example : tests check_0b518ae15e59_72 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第七十八条（节选）　市、区人民政府及其有关部门应当依托优化营商环境法治联合体，加强优化营商环境法治保障，提升制度供给水平，增进政府与市场主体的沟通，破解市场主体在营商环境法治保障方面反映集中的问题。
层级履行核对
-/
def check_0b518ae15e59_78 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "依托优化营商环境法治联合体，加强优化营商环境法治保障，提升制度供给水平，增进政府与市场主体的沟通，破解市场主体在营商环境法治保障方面反映集中的问题"⟩
theorem rule_0b518ae15e59_78 (e : Evidence) :
    review check_0b518ae15e59_78 e = .differentLevel ↔
    (e check_0b518ae15e59_78).area = .yes ∧ ∃ k, (e check_0b518ae15e59_78).category = some k ∧
      k ∉ check_0b518ae15e59_78.named := other_level_iff check_0b518ae15e59_78 e
example : tests check_0b518ae15e59_78 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四条（节选）　市人民政府负责全市的依法行政工作，并对其行政管理部门和下级人民政府的依法行政工作实施监督。
层级职责核对
-/
def check_d6ee9170b8fc_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "全市的依法行政工作，并对其行政管理部门和下级人民政府的依法行政工作实施监督"⟩
theorem rule_d6ee9170b8fc_4 (e : Evidence) :
    review check_d6ee9170b8fc_4 e = .differentLevel ↔
    (e check_d6ee9170b8fc_4).area = .yes ∧ ∃ k, (e check_d6ee9170b8fc_4).category = some k ∧
      k ∉ check_d6ee9170b8fc_4.named := other_level_iff check_d6ee9170b8fc_4 e
example : tests check_d6ee9170b8fc_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十三条（节选）　市、区人民政府应当实行行政许可目录化、编码化、标准化管理，优化行政许可流程，建立综合受理、分类审批、统一出件、限时办结的行政许可管理模式，推行行政许可网上办理。
层级履行核对
-/
def check_d6ee9170b8fc_43 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "实行行政许可目录化、编码化、标准化管理，优化行政许可流程，建立综合受理、分类审批、统一出件、限时办结的行政许可管理模式，推行行政许可网上办理"⟩
theorem rule_d6ee9170b8fc_43 (e : Evidence) :
    review check_d6ee9170b8fc_43 e = .differentLevel ↔
    (e check_d6ee9170b8fc_43).area = .yes ∧ ∃ k, (e check_d6ee9170b8fc_43).category = some k ∧
      k ∉ check_d6ee9170b8fc_43.named := other_level_iff check_d6ee9170b8fc_43 e
example : tests check_d6ee9170b8fc_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四条（节选）　市、区人民政府体育主管部门负责本行政区域内的全民健身工作，其他相关行政管理部门在各自职责范围内，负责有关的全民健身工作。
层级职责核对
-/
def check_f8e710213dd4_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "体育主管部门"), false, .assignment, "本行政区域内的全民健身工作，其他相关行政管理部门在各自职责范围内，负责有关的全民健身工作"⟩
theorem rule_f8e710213dd4_4 (e : Evidence) :
    review check_f8e710213dd4_4 e = .differentLevel ↔
    (e check_f8e710213dd4_4).area = .yes ∧ ∃ k, (e check_f8e710213dd4_4).category = some k ∧
      k ∉ check_f8e710213dd4_4.named := other_level_iff check_f8e710213dd4_4 e
example : tests check_f8e710213dd4_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第五条（节选）　市、区人民政府应当将公共图书馆事业纳入国民经济和社会发展规划和年度计划、所需经费列入本级财政预算，使财政投入与经济社会发展和公共图书馆的服务人口、服务范围、服务需求、服务功能等相适应。
层级履行核对
-/
def check_c0555304d246_5 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将公共图书馆事业纳入国民经济和社会发展规划和年度计划、所需经费列入本级财政预算，使财政投入与经济社会发展和公共图书馆的服务人口、服务范围、服务需求、服务功能等相适应"⟩
theorem rule_c0555304d246_5 (e : Evidence) :
    review check_c0555304d246_5 e = .differentLevel ↔
    (e check_c0555304d246_5).area = .yes ∧ ∃ k, (e check_c0555304d246_5).category = some k ∧
      k ∉ check_c0555304d246_5.named := other_level_iff check_c0555304d246_5 e
example : tests check_c0555304d246_5 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第十二条（节选）　市、区人民政府应当设立本级公共图书馆。
层级履行核对
-/
def check_c0555304d246_12 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "设立本级公共图书馆"⟩
theorem rule_c0555304d246_12 (e : Evidence) :
    review check_c0555304d246_12 e = .differentLevel ↔
    (e check_c0555304d246_12).area = .yes ∧ ∃ k, (e check_c0555304d246_12).category = some k ∧
      k ∉ check_c0555304d246_12.named := other_level_iff check_c0555304d246_12 e
example : tests check_c0555304d246_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第六十条（节选）　市、区人民政府及其有关部门应当落实国家和省、市的税费优惠政策，对养老服务组织用水、用电、用气以及安装固定电话、有线（数字）电视、宽带互联网，按照规定减免收费。
层级履行核对
-/
def check_9082bdd79955_60 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "落实国家和省、市的税费优惠政策，对养老服务组织用水、用电、用气以及安装固定电话、有线（数字）电视、宽带互联网，按照规定减免收费"⟩
theorem rule_9082bdd79955_60 (e : Evidence) :
    review check_9082bdd79955_60 e = .differentLevel ↔
    (e check_9082bdd79955_60).area = .yes ∧ ∃ k, (e check_9082bdd79955_60).category = some k ∧
      k ∉ check_9082bdd79955_60.named := other_level_iff check_9082bdd79955_60 e
example : tests check_9082bdd79955_60 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第四条（节选）　市、区人民政府负责本行政区域内历史文化名城的保护和监督管理工作，完善体制机制和政策保障，将历史文化名城保护工作纳入本级国民经济和社会发展规划，保障资金需求，将所需经费列入本级财政预算。
层级职责核对
-/
def check_f9130055c8cc_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .assignment, "本行政区域内历史文化名城的保护和监督管理工作，完善体制机制和政策保障，将历史文化名城保护工作纳入本级国民经济和社会发展规划，保障资金需求，将所需经费列入本级财政预算"⟩
theorem rule_f9130055c8cc_4 (e : Evidence) :
    review check_f9130055c8cc_4 e = .differentLevel ↔
    (e check_f9130055c8cc_4).area = .yes ∧ ∃ k, (e check_f9130055c8cc_4).category = some k ∧
      k ∉ check_f9130055c8cc_4.named := other_level_iff check_f9130055c8cc_4 e
example : tests check_f9130055c8cc_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第七条（节选）　市、区人民政府应当按照国家和省的有关规定，通过颁发荣誉证书、通报表扬、给予奖励等方式，鼓励单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等多种方式，依法参与历史文化名城保护工作。
层级履行核对
-/
def check_f9130055c8cc_7 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照国家和省的有关规定，通过颁发荣誉证书、通报表扬、给予奖励等方式，鼓励单位和个人通过捐赠、资助、投资、成立公益性组织、提供技术或者志愿服务等多种方式，依法参与历史文化名城保护工作"⟩
theorem rule_f9130055c8cc_7 (e : Evidence) :
    review check_f9130055c8cc_7 e = .differentLevel ↔
    (e check_f9130055c8cc_7).area = .yes ∧ ∃ k, (e check_f9130055c8cc_7).category = some k ∧
      k ∉ check_f9130055c8cc_7.named := other_level_iff check_f9130055c8cc_7 e
example : tests check_f9130055c8cc_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十一条（节选）　市、区人民政府应当分层次、分类别串联各类历史文化遗产，构建融入生产生活的历史文化展示线路、廊道和网络，系统完整展示广州历史文化。
层级履行核对
-/
def check_f9130055c8cc_51 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "分层次、分类别串联各类历史文化遗产，构建融入生产生活的历史文化展示线路、廊道和网络，系统完整展示广州历史文化"⟩
theorem rule_f9130055c8cc_51 (e : Evidence) :
    review check_f9130055c8cc_51 e = .differentLevel ↔
    (e check_f9130055c8cc_51).area = .yes ∧ ∃ k, (e check_f9130055c8cc_51).category = some k ∧
      k ∉ check_f9130055c8cc_51.named := other_level_iff check_f9130055c8cc_51 e
example : tests check_f9130055c8cc_51 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第五十一条（节选）　市人民政府可以根据需要，对全市或者一定区域范围内的房屋土地进行房地产总登记。
层级权限核对
-/
def check_05334fdfe300_51 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据需要，对全市或者一定区域范围内的房屋土地进行房地产总登记"⟩
theorem rule_05334fdfe300_51 (e : Evidence) :
    review check_05334fdfe300_51 e = .differentLevel ↔
    (e check_05334fdfe300_51).area = .yes ∧ ∃ k, (e check_05334fdfe300_51).category = some k ∧
      k ∉ check_05334fdfe300_51.named := other_level_iff check_05334fdfe300_51 e
example : tests check_05334fdfe300_51 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第九条（节选）　市、区人民政府应当保障公办学校安全工作所需经费，将学校安全管理经费纳入同级财政预算。
层级履行核对
-/
def check_ae4730b3c2da_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "保障公办学校安全工作所需经费，将学校安全管理经费纳入同级财政预算"⟩
theorem rule_ae4730b3c2da_9 (e : Evidence) :
    review check_ae4730b3c2da_9 e = .differentLevel ↔
    (e check_ae4730b3c2da_9).area = .yes ∧ ∃ k, (e check_ae4730b3c2da_9).category = some k ∧
      k ∉ check_ae4730b3c2da_9.named := other_level_iff check_ae4730b3c2da_9 e
example : tests check_ae4730b3c2da_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第十八条（节选）　市、区人民政府应当保障幼儿教育经费，合理安排相关财政预算，新增财政性教育经费优先向幼儿教育倾斜。
层级履行核对
-/
def check_9d783a2744d0_18 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "保障幼儿教育经费，合理安排相关财政预算，新增财政性教育经费优先向幼儿教育倾斜"⟩
theorem rule_9d783a2744d0_18 (e : Evidence) :
    review check_9d783a2744d0_18 e = .differentLevel ↔
    (e check_9d783a2744d0_18).area = .yes ∧ ∃ k, (e check_9d783a2744d0_18).category = some k ∧
      k ∉ check_9d783a2744d0_18.named := other_level_iff check_9d783a2744d0_18 e
example : tests check_9d783a2744d0_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第二十九条（节选）　市、区人民政府应当出台政策支持以循环产业园等方式建设大型综合利用项目，支持社会投资建设和经营建筑废弃物消纳场、综合利用项目。
层级履行核对
-/
def check_a50098e4f01b_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "出台政策支持以循环产业园等方式建设大型综合利用项目，支持社会投资建设和经营建筑废弃物消纳场、综合利用项目"⟩
theorem rule_a50098e4f01b_29 (e : Evidence) :
    review check_a50098e4f01b_29 e = .differentLevel ↔
    (e check_a50098e4f01b_29).area = .yes ∧ ∃ k, (e check_a50098e4f01b_29).category = some k ∧
      k ∉ check_a50098e4f01b_29.named := other_level_iff check_a50098e4f01b_29 e
example : tests check_a50098e4f01b_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第三条（节选）　市、区人民政府应当创造良好的快递业营商环境，建立健全快递业促进政策，推动快递业与本市经济社会协调发展。
层级履行核对
-/
def check_66dcc5a3f5d9_3 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "创造良好的快递业营商环境，建立健全快递业促进政策，推动快递业与本市经济社会协调发展"⟩
theorem rule_66dcc5a3f5d9_3 (e : Evidence) :
    review check_66dcc5a3f5d9_3 e = .differentLevel ↔
    (e check_66dcc5a3f5d9_3).area = .yes ∧ ∃ k, (e check_66dcc5a3f5d9_3).category = some k ∧
      k ∉ check_66dcc5a3f5d9_3.named := other_level_iff check_66dcc5a3f5d9_3 e
example : tests check_66dcc5a3f5d9_3 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十一条（节选）　市、区人民政府及其有关部门应当完善民营经济组织科技创新成果转化应用政策，结合产业发展实际制定首台（套）、首版次等创新产品奖励、补助等扶持政策，探索首台（套）产品保险补偿机制。
层级履行核对
-/
def check_74a02a9f1691_21 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "完善民营经济组织科技创新成果转化应用政策，结合产业发展实际制定首台（套）、首版次等创新产品奖励、补助等扶持政策，探索首台（套）产品保险补偿机制"⟩
theorem rule_74a02a9f1691_21 (e : Evidence) :
    review check_74a02a9f1691_21 e = .differentLevel ↔
    (e check_74a02a9f1691_21).area = .yes ∧ ∃ k, (e check_74a02a9f1691_21).category = some k ∧
      k ∉ check_74a02a9f1691_21.named := other_level_iff check_74a02a9f1691_21 e
example : tests check_74a02a9f1691_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市支持民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d23804775b7
原文节选
第二十五条（节选）　市、区人民政府及其有关部门应当搭建市、区政企沟通服务平台，建立市、区人民政府主要负责人与民营经济组织、行业协会、商会座谈恳谈会制度，建立健全沟通成果督办和反馈机制。
层级履行核对
-/
def check_74a02a9f1691_25 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "搭建市、区政企沟通服务平台，建立市、区人民政府主要负责人与民营经济组织、行业协会、商会座谈恳谈会制度，建立健全沟通成果督办和反馈机制"⟩
theorem rule_74a02a9f1691_25 (e : Evidence) :
    review check_74a02a9f1691_25 e = .differentLevel ↔
    (e check_74a02a9f1691_25).area = .yes ∧ ∃ k, (e check_74a02a9f1691_25).category = some k ∧
      k ∉ check_74a02a9f1691_25.named := other_level_iff check_74a02a9f1691_25 e
example : tests check_74a02a9f1691_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四条（节选）　市、区人民政府及其有关部门应当依法保护自然人对其个人信息数据享有的人格权益，以及自然人、法人和非法人组织在数据处理活动中形成的法定或者约定的财产权益。
层级履行核对
-/
def check_97846c2bffa8_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "依法保护自然人对其个人信息数据享有的人格权益，以及自然人、法人和非法人组织在数据处理活动中形成的法定或者约定的财产权益"⟩
theorem rule_97846c2bffa8_4 (e : Evidence) :
    review check_97846c2bffa8_4 e = .differentLevel ↔
    (e check_97846c2bffa8_4).area = .yes ∧ ∃ k, (e check_97846c2bffa8_4).category = some k ∧
      k ∉ check_97846c2bffa8_4.named := other_level_iff check_97846c2bffa8_4 e
example : tests check_97846c2bffa8_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第十五条（节选）　市、区人民政府及其有关部门应当通过制定产业政策、引入社会资本、创新应用模式、强化合作交流等方式，引导自然人、法人和非法人组织依法开放、开发利用自有数据资源。
层级履行核对
-/
def check_97846c2bffa8_15 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "通过制定产业政策、引入社会资本、创新应用模式、强化合作交流等方式，引导自然人、法人和非法人组织依法开放、开发利用自有数据资源"⟩
theorem rule_97846c2bffa8_15 (e : Evidence) :
    review check_97846c2bffa8_15 e = .differentLevel ↔
    (e check_97846c2bffa8_15).area = .yes ∧ ∃ k, (e check_97846c2bffa8_15).category = some k ∧
      k ∉ check_97846c2bffa8_15.named := other_level_iff check_97846c2bffa8_15 e
example : tests check_97846c2bffa8_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第六条（节选）　市、区人民政府应当将不可移动文物管理纳入日常工作计划，建立目标管理责任制。
层级履行核对
-/
def check_e055e87aa3da_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "将不可移动文物管理纳入日常工作计划，建立目标管理责任制"⟩
theorem rule_e055e87aa3da_6 (e : Evidence) :
    review check_e055e87aa3da_6 e = .differentLevel ↔
    (e check_e055e87aa3da_6).area = .yes ∧ ∃ k, (e check_e055e87aa3da_6).category = some k ∧
      k ∉ check_e055e87aa3da_6.named := other_level_iff check_e055e87aa3da_6 e
example : tests check_e055e87aa3da_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第八条（节选）　市、区人民政府应当设立文物保护专项资金。
层级履行核对
-/
def check_e055e87aa3da_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "设立文物保护专项资金"⟩
theorem rule_e055e87aa3da_8 (e : Evidence) :
    review check_e055e87aa3da_8 e = .differentLevel ↔
    (e check_e055e87aa3da_8).area = .yes ∧ ∃ k, (e check_e055e87aa3da_8).category = some k ∧
      k ∉ check_e055e87aa3da_8.named := other_level_iff check_e055e87aa3da_8 e
example : tests check_e055e87aa3da_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第二十二条（节选）　市、区人民政府应当建设消防科普基地和场所、消防体验馆和消防主题公园等公益性消防宣传教育培训场所。
层级履行核对
-/
def check_6ed59a425910_22 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "建设消防科普基地和场所、消防体验馆和消防主题公园等公益性消防宣传教育培训场所"⟩
theorem rule_6ed59a425910_22 (e : Evidence) :
    review check_6ed59a425910_22 e = .differentLevel ↔
    (e check_6ed59a425910_22).area = .yes ∧ ∃ k, (e check_6ed59a425910_22).category = some k ∧
      k ∉ check_6ed59a425910_22.named := other_level_iff check_6ed59a425910_22 e
example : tests check_6ed59a425910_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第六条（节选）　市、区人民政府应当对生猪屠宰和生猪产品流通管理经费予以保障。
层级履行核对
-/
def check_03f283a6cda7_6 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "对生猪屠宰和生猪产品流通管理经费予以保障"⟩
theorem rule_03f283a6cda7_6 (e : Evidence) :
    review check_03f283a6cda7_6 e = .differentLevel ↔
    (e check_03f283a6cda7_6).area = .yes ∧ ∃ k, (e check_03f283a6cda7_6).category = some k ∧
      k ∉ check_03f283a6cda7_6.named := other_level_iff check_03f283a6cda7_6 e
example : tests check_03f283a6cda7_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第三十六条（节选）　市、区人民政府应当按照国家、省的相关规定在教育培训、专业督导、补贴奖励等方面给予必要的资金支持，推动社会工作服务发展。
层级履行核对
-/
def check_6b7cfa451e48_36 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "按照国家、省的相关规定在教育培训、专业督导、补贴奖励等方面给予必要的资金支持，推动社会工作服务发展"⟩
theorem rule_6b7cfa451e48_36 (e : Evidence) :
    review check_6b7cfa451e48_36 e = .differentLevel ↔
    (e check_6b7cfa451e48_36).area = .yes ∧ ∃ k, (e check_6b7cfa451e48_36).category = some k ∧
      k ∉ check_6b7cfa451e48_36.named := other_level_iff check_6b7cfa451e48_36 e
example : tests check_6b7cfa451e48_36 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市禁止滥食野生动物条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
原文节选
第八条（节选）　市、区人民政府应当加强禁止滥食野生动物工作的统筹领导，督促有关部门依法履行监督管理职责，加强部门协调配合，加大监督检查和责任追究力度。
层级履行核对
-/
def check_3a5b581ffc8d_8 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "加强禁止滥食野生动物工作的统筹领导，督促有关部门依法履行监督管理职责，加强部门协调配合，加大监督检查和责任追究力度"⟩
theorem rule_3a5b581ffc8d_8 (e : Evidence) :
    review check_3a5b581ffc8d_8 e = .differentLevel ↔
    (e check_3a5b581ffc8d_8).area = .yes ∧ ∃ k, (e check_3a5b581ffc8d_8).category = some k ∧
      k ∉ check_3a5b581ffc8d_8.named := other_level_iff check_3a5b581ffc8d_8 e
example : tests check_3a5b581ffc8d_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第十七条（节选）　市、区人民政府应当保障科普工作的财政支出，将自然科学普及经费和社会科学普及经费纳入本级财政年度预算，并编入部门预算。
层级履行核对
-/
def check_4b067e99f7ea_17 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "保障科普工作的财政支出，将自然科学普及经费和社会科学普及经费纳入本级财政年度预算，并编入部门预算"⟩
theorem rule_4b067e99f7ea_17 (e : Evidence) :
    review check_4b067e99f7ea_17 e = .differentLevel ↔
    (e check_4b067e99f7ea_17).area = .yes ∧ ∃ k, (e check_4b067e99f7ea_17).category = some k ∧
      k ∉ check_4b067e99f7ea_17.named := other_level_iff check_4b067e99f7ea_17 e
example : tests check_4b067e99f7ea_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第二十九条（节选）　市、区人民政府应当为公众参观科普场馆、科普基地、社会科学普及基地提供便利，根据需要完善公共交通设施；
层级履行核对
-/
def check_4b067e99f7ea_29 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "为公众参观科普场馆、科普基地、社会科学普及基地提供便利，根据需要完善公共交通设施"⟩
theorem rule_4b067e99f7ea_29 (e : Evidence) :
    review check_4b067e99f7ea_29 e = .differentLevel ↔
    (e check_4b067e99f7ea_29).area = .yes ∧ ∃ k, (e check_4b067e99f7ea_29).category = some k ∧
      k ∉ check_4b067e99f7ea_29.named := other_level_iff check_4b067e99f7ea_29 e
example : tests check_4b067e99f7ea_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第十八条（节选）　市、区人民政府应当在技术创新中发挥组织、协调、引导作用，支持技术创新平台建设和企业开展技术创新活动。
层级履行核对
-/
def check_ff3556877d73_18 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "在技术创新中发挥组织、协调、引导作用，支持技术创新平台建设和企业开展技术创新活动"⟩
theorem rule_ff3556877d73_18 (e : Evidence) :
    review check_ff3556877d73_18 e = .differentLevel ↔
    (e check_ff3556877d73_18).area = .yes ∧ ∃ k, (e check_ff3556877d73_18).category = some k ∧
      k ∉ check_ff3556877d73_18.named := other_level_iff check_ff3556877d73_18 e
example : tests check_ff3556877d73_18 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第三十五条（节选）　市、区人民政府可以通过奖励、科技金融等方式，支持企业加大关键核心技术的研发经费投入，建立企业研发机构，加强技术创新能力建设，发展成为具有自主知识产权、自主品牌和持续创新能力的创新型企业。
层级权限核对
-/
def check_ff3556877d73_35 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .power, "通过奖励、科技金融等方式，支持企业加大关键核心技术的研发经费投入，建立企业研发机构，加强技术创新能力建设，发展成为具有自主知识产权、自主品牌和持续创新能力的创新型企业"⟩
theorem rule_ff3556877d73_35 (e : Evidence) :
    review check_ff3556877d73_35 e = .differentLevel ↔
    (e check_ff3556877d73_35).area = .yes ∧ ∃ k, (e check_ff3556877d73_35).category = some k ∧
      k ∉ check_ff3556877d73_35.named := other_level_iff check_ff3556877d73_35 e
example : tests check_ff3556877d73_35 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第七十三条（节选）　市、区人民政府应当根据国家和省的战略规划和要求，结合本市产业发展实际情况，大力培育和发展战略性支柱产业集群和战略性新兴产业集群，加快建立具有国际竞争力的现代化产业体系。
层级履行核对
-/
def check_ff3556877d73_73 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "根据国家和省的战略规划和要求，结合本市产业发展实际情况，大力培育和发展战略性支柱产业集群和战略性新兴产业集群，加快建立具有国际竞争力的现代化产业体系"⟩
theorem rule_ff3556877d73_73 (e : Evidence) :
    review check_ff3556877d73_73 e = .differentLevel ↔
    (e check_ff3556877d73_73).area = .yes ∧ ∃ k, (e check_ff3556877d73_73).category = some k ∧
      k ∉ check_ff3556877d73_73.named := other_level_iff check_ff3556877d73_73 e
example : tests check_ff3556877d73_73 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市绣花式城市治理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193045a87916fa8
原文节选
第三条（节选）　市人民政府负责统筹全市绣花式城市治理工作，建立健全运行有效的工作机制，推动落实绣花式城市治理各项工作，并对市人民政府工作部门和区人民政府落实情况进行督促检查。
层级职责核对
-/
def check_7daeeaac5c0a_3 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "统筹全市绣花式城市治理工作，建立健全运行有效的工作机制，推动落实绣花式城市治理各项工作，并对市人民政府工作部门和区人民政府落实情况进行督促检查"⟩
theorem rule_7daeeaac5c0a_3 (e : Evidence) :
    review check_7daeeaac5c0a_3 e = .differentLevel ↔
    (e check_7daeeaac5c0a_3).area = .yes ∧ ∃ k, (e check_7daeeaac5c0a_3).category = some k ∧
      k ∉ check_7daeeaac5c0a_3.named := other_level_iff check_7daeeaac5c0a_3 e
example : tests check_7daeeaac5c0a_3 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第十三条（节选）　市、区人民政府应当因地制宜、统筹推进职业教育与普通教育协调发展，推动职业学校与普通高等学校之间开展贯通培养，建立健全中等职业学校教育和专科、本科、研究生层次高等职业学校教育一体化培养机制。
层级履行核对
-/
def check_3b41dc34f9c9_13 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "因地制宜、统筹推进职业教育与普通教育协调发展，推动职业学校与普通高等学校之间开展贯通培养，建立健全中等职业学校教育和专科、本科、研究生层次高等职业学校教育一体化培养机制"⟩
theorem rule_3b41dc34f9c9_13 (e : Evidence) :
    review check_3b41dc34f9c9_13 e = .differentLevel ↔
    (e check_3b41dc34f9c9_13).area = .yes ∧ ∃ k, (e check_3b41dc34f9c9_13).category = some k ∧
      k ∉ check_3b41dc34f9c9_13.named := other_level_iff check_3b41dc34f9c9_13 e
example : tests check_3b41dc34f9c9_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三十四条（节选）　市人民政府可以根据城市交通发展状况和环境保护实际情况，对特定种类的非机动车和摩托车依法采取限制通行、总量控制或者淘汰的措施。
层级权限核对
-/
def check_670724c0a563_34 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据城市交通发展状况和环境保护实际情况，对特定种类的非机动车和摩托车依法采取限制通行、总量控制或者淘汰的措施"⟩
theorem rule_670724c0a563_34 (e : Evidence) :
    review check_670724c0a563_34 e = .differentLevel ↔
    (e check_670724c0a563_34).area = .yes ∧ ∃ k, (e check_670724c0a563_34).category = some k ∧
      k ∉ check_670724c0a563_34.named := other_level_iff check_670724c0a563_34 e
example : tests check_670724c0a563_34 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

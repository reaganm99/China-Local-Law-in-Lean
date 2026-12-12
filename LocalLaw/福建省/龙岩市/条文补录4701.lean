import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第十二条（节选）　市、县两级人民政府应当建立客家文化保护名录（以下简称保护名录），将本行政区域内具有历史、文学、艺术、科学价值的客家文化表现形式及其载体列入名录予以保护。
层级履行核对
-/
def check_c731c0733e39_12 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "建立客家文化保护名录（以下简称保护名录），将本行政区域内具有历史、文学、艺术、科学价值的客家文化表现形式及其载体列入名录予以保护"⟩
theorem rule_c731c0733e39_12 (e : Evidence) :
    review check_c731c0733e39_12 e = .differentLevel ↔
    (e check_c731c0733e39_12).area = .yes ∧ ∃ k, (e check_c731c0733e39_12).category = some k ∧
      k ∉ check_c731c0733e39_12.named := other_level_iff check_c731c0733e39_12 e
example : tests check_c731c0733e39_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《龙岩市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7785174df1
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当依照有关规定，对见义勇为人员予以表彰、奖励，并给予其本人或者遗属相关保障待遇。
层级履行核对
-/
def check_6e514d429798_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依照有关规定，对见义勇为人员予以表彰、奖励，并给予其本人或者遗属相关保障待遇"⟩
theorem rule_6e514d429798_21 (e : Evidence) :
    review check_6e514d429798_21 e = .differentLevel ↔
    (e check_6e514d429798_21).area = .yes ∧ ∃ k, (e check_6e514d429798_21).category = some k ∧
      k ∉ check_6e514d429798_21.named := other_level_iff check_6e514d429798_21 e
example : tests check_6e514d429798_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第四条（节选）　市、县（市、区）人民政府负责暴雨灾害预警与响应工作的组织、领导和协调，将暴雨灾害预警与响应工作纳入本级国民经济和社会发展相关专项规划，所需经费纳入本级财政预算。
层级职责核对
-/
def check_26d719a891ec_4 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "暴雨灾害预警与响应工作的组织、领导和协调，将暴雨灾害预警与响应工作纳入本级国民经济和社会发展相关专项规划，所需经费纳入本级财政预算"⟩
theorem rule_26d719a891ec_4 (e : Evidence) :
    review check_26d719a891ec_4 e = .differentLevel ↔
    (e check_26d719a891ec_4).area = .yes ∧ ∃ k, (e check_26d719a891ec_4).category = some k ∧
      k ∉ check_26d719a891ec_4.named := other_level_iff check_26d719a891ec_4 e
example : tests check_26d719a891ec_4 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第十一条（节选）　市、县（市、区）人民政府应当完善突发事件预警信息发布系统建设，实现暴雨灾害预警信息的快速发布。
层级履行核对
-/
def check_26d719a891ec_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "完善突发事件预警信息发布系统建设，实现暴雨灾害预警信息的快速发布"⟩
theorem rule_26d719a891ec_11 (e : Evidence) :
    review check_26d719a891ec_11 e = .differentLevel ↔
    (e check_26d719a891ec_11).area = .yes ∧ ∃ k, (e check_26d719a891ec_11).category = some k ∧
      k ∉ check_26d719a891ec_11.named := other_level_iff check_26d719a891ec_11 e
example : tests check_26d719a891ec_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当组织有关部门，结合自然灾害综合风险普查成果，对本行政区域内发生的暴雨灾害的次数、强度、造成的损失以及灾害的起因、性质、影响等进行调查、分析和评估，建立灾害数据库，推进各部门、各行业与智慧气象对接，并根据灾害分布情况和评估结果，划定暴雨灾害风险区域等级。
层级履行核对
-/
def check_26d719a891ec_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，结合自然灾害综合风险普查成果，对本行政区域内发生的暴雨灾害的次数、强度、造成的损失以及灾害的起因、性质、影响等进行调查、分析和评估，建立灾害数据库，推进各部门、各行业与智慧气象对接，并根据灾害分布情况和评估结果，划定暴雨灾害风险区域等级"⟩
theorem rule_26d719a891ec_36 (e : Evidence) :
    review check_26d719a891ec_36 e = .differentLevel ↔
    (e check_26d719a891ec_36).area = .yes ∧ ∃ k, (e check_26d719a891ec_36).category = some k ∧
      k ∉ check_26d719a891ec_36.named := other_level_iff check_26d719a891ec_36 e
example : tests check_26d719a891ec_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十五条（节选）　县级人民政府负责本行政区域内不可移动红色文化遗存的公共安全防护设施建设，定期组织有关部门对红色文化遗存的用水、用电、用气以及防火、防盗等管理情况开展检查。
层级职责核对
-/
def check_099bab24fe28_25 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内不可移动红色文化遗存的公共安全防护设施建设，定期组织有关部门对红色文化遗存的用水、用电、用气以及防火、防盗等管理情况开展检查"⟩
theorem rule_099bab24fe28_25 (e : Evidence) :
    review check_099bab24fe28_25 e = .differentLevel ↔
    (e check_099bab24fe28_25).area = .yes ∧ ∃ k, (e check_099bab24fe28_25).category = some k ∧
      k ∉ check_099bab24fe28_25.named := other_level_iff check_099bab24fe28_25 e
example : tests check_099bab24fe28_25 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第三十四条（节选）　市、县两级人民政府应当立足红色文化遗存资源，打造红色文化品牌，开展对外交流与合作，推动红色文化的保护、传承和弘扬。
层级履行核对
-/
def check_099bab24fe28_34 : Rule :=
  ⟨"市、县两级人民政府", [.city, .county], none, false, .duty, "立足红色文化遗存资源，打造红色文化品牌，开展对外交流与合作，推动红色文化的保护、传承和弘扬"⟩
theorem rule_099bab24fe28_34 (e : Evidence) :
    review check_099bab24fe28_34 e = .differentLevel ↔
    (e check_099bab24fe28_34).area = .yes ∧ ∃ k, (e check_099bab24fe28_34).category = some k ∧
      k ∉ check_099bab24fe28_34.named := other_level_iff check_099bab24fe28_34 e
example : tests check_099bab24fe28_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第十条（节选）　市、县（市、区）人民政府应当依照法律、法规的规定，根据本行政区域经济社会发展需要、水资源开发利用现状和规划，将符合饮用水水质标准，水量能够满足当地饮用水需求的水体确定为饮用水水源，并定期对饮用水水源保护状况进行评估，根据评估结果确定或者调整饮用水水源。
层级履行核对
-/
def check_c2062644816b_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依照法律、法规的规定，根据本行政区域经济社会发展需要、水资源开发利用现状和规划，将符合饮用水水质标准，水量能够满足当地饮用水需求的水体确定为饮用水水源，并定期对饮用水水源保护状况进行评估，根据评估结果确定或者调整饮用水水源"⟩
theorem rule_c2062644816b_10 (e : Evidence) :
    review check_c2062644816b_10 e = .differentLevel ↔
    (e check_c2062644816b_10).area = .yes ∧ ∃ k, (e check_c2062644816b_10).category = some k ∧
      k ∉ check_c2062644816b_10.named := other_level_iff check_c2062644816b_10 e
example : tests check_c2062644816b_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

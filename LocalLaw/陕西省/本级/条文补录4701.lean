import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第五条（节选）　县级以上人民政府管理专利工作的部门负责本行政区域内的专利工作，其他有关部门在各自职责范围内，做好与专利相关的工作。
层级职责核对
-/
def check_f7f5119d8a14_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "管理专利工作的部门"), false, .assignment, "本行政区域内的专利工作，其他有关部门在各自职责范围内，做好与专利相关的工作"⟩
theorem rule_f7f5119d8a14_5 (e : Evidence) :
    review check_f7f5119d8a14_5 e = .differentLevel ↔
    (e check_f7f5119d8a14_5).area = .yes ∧ ∃ k, (e check_f7f5119d8a14_5).category = some k ∧
      k ∉ check_f7f5119d8a14_5.named := other_level_iff check_f7f5119d8a14_5 e
example : tests check_f7f5119d8a14_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门可以将外包的专利服务发包给专利中介服务机构或者专业服务企业，实现服务提供主体和提供方式多元化。
层级权限核对
-/
def check_f7f5119d8a14_43 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .power, "将外包的专利服务发包给专利中介服务机构或者专业服务企业，实现服务提供主体和提供方式多元化"⟩
theorem rule_f7f5119d8a14_43 (e : Evidence) :
    review check_f7f5119d8a14_43 e = .differentLevel ↔
    (e check_f7f5119d8a14_43).area = .yes ∧ ∃ k, (e check_f7f5119d8a14_43).category = some k ∧
      k ∉ check_f7f5119d8a14_43.named := other_level_iff check_f7f5119d8a14_43 e
example : tests check_f7f5119d8a14_43 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .empowered, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第六条（节选）　县级以上人民政府劳动行政主管部门负责协调集体协商，审查和管理集体合同。
层级职责核对
-/
def check_2ad3164c83ee_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "劳动行政主管部门"), false, .assignment, "协调集体协商，审查和管理集体合同"⟩
theorem rule_2ad3164c83ee_6 (e : Evidence) :
    review check_2ad3164c83ee_6 e = .differentLevel ↔
    (e check_2ad3164c83ee_6).area = .yes ∧ ∃ k, (e check_2ad3164c83ee_6).category = some k ∧
      k ∉ check_2ad3164c83ee_6.named := other_level_iff check_2ad3164c83ee_6 e
example : tests check_2ad3164c83ee_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第五十九条（节选）　县级人民政府负责本行政区域内农村公路事业发展，组织协调有关部门做好农村公路的规划、建设、养护和管理等相关工作。
层级职责核对
-/
def check_d932bb9df816_59 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内农村公路事业发展，组织协调有关部门做好农村公路的规划、建设、养护和管理等相关工作"⟩
theorem rule_d932bb9df816_59 (e : Evidence) :
    review check_d932bb9df816_59 e = .differentLevel ↔
    (e check_d932bb9df816_59).area = .yes ∧ ∃ k, (e check_d932bb9df816_59).category = some k ∧
      k ∉ check_d932bb9df816_59.named := other_level_iff check_d932bb9df816_59 e
example : tests check_d932bb9df816_59 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内历史文化名城、名镇、名村的保护利用与管理工作，加强统筹协调，完善相关工作机制，协调解决工作中的重大问题，并将保护利用工作纳入国民经济和社会发展规划，所需资金列入本级财政预算。
层级职责核对
-/
def check_d3e0ed22b841_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内历史文化名城、名镇、名村的保护利用与管理工作，加强统筹协调，完善相关工作机制，协调解决工作中的重大问题，并将保护利用工作纳入国民经济和社会发展规划，所需资金列入本级财政预算"⟩
theorem rule_d3e0ed22b841_4 (e : Evidence) :
    review check_d3e0ed22b841_4 e = .differentLevel ↔
    (e check_d3e0ed22b841_4).area = .yes ∧ ∃ k, (e check_d3e0ed22b841_4).category = some k ∧
      k ∉ check_d3e0ed22b841_4.named := other_level_iff check_d3e0ed22b841_4 e
example : tests check_d3e0ed22b841_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第四十七条（节选）　市、县人民政府应当制定历史文化名城、名镇、名村，利用实施方案，加强科学保护与合理利用，充分展示历史文化特色，发挥使用价值，传承历史文化。
层级履行核对
-/
def check_d3e0ed22b841_47 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "制定历史文化名城、名镇、名村，利用实施方案，加强科学保护与合理利用，充分展示历史文化特色，发挥使用价值，传承历史文化"⟩
theorem rule_d3e0ed22b841_47 (e : Evidence) :
    review check_d3e0ed22b841_47 e = .differentLevel ↔
    (e check_d3e0ed22b841_47).area = .yes ∧ ∃ k, (e check_d3e0ed22b841_47).category = some k ∧
      k ∉ check_d3e0ed22b841_47.named := other_level_iff check_d3e0ed22b841_47 e
example : tests check_d3e0ed22b841_47 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十二条（节选）　市、县人民政府应当制定历史文化名城、名镇、名村，以及历史文化街区、历史地段、历史建筑和传统村落保护利用正面清单和负面清单，定期评估并动态调整。
层级履行核对
-/
def check_d3e0ed22b841_52 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "制定历史文化名城、名镇、名村，以及历史文化街区、历史地段、历史建筑和传统村落保护利用正面清单和负面清单，定期评估并动态调整"⟩
theorem rule_d3e0ed22b841_52 (e : Evidence) :
    review check_d3e0ed22b841_52 e = .differentLevel ↔
    (e check_d3e0ed22b841_52).area = .yes ∧ ∃ k, (e check_d3e0ed22b841_52).category = some k ∧
      k ∉ check_d3e0ed22b841_52.named := other_level_iff check_d3e0ed22b841_52 e
example : tests check_d3e0ed22b841_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第五十四条（节选）　县级以上人民政府及其有关部门应当加快推动关键数字技术与各领域融合应用，引导和支持高等院校、科研机构和其他企事业单位开展关键数字技术研发，鼓励行业企业、平台企业和数字技术服务企业跨界创新，增强关键技术创新能力；
层级履行核对
-/
def check_81c10b79a073_54 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加快推动关键数字技术与各领域融合应用，引导和支持高等院校、科研机构和其他企事业单位开展关键数字技术研发，鼓励行业企业、平台企业和数字技术服务企业跨界创新，增强关键技术创新能力"⟩
theorem rule_81c10b79a073_54 (e : Evidence) :
    review check_81c10b79a073_54 e = .differentLevel ↔
    (e check_81c10b79a073_54).area = .yes ∧ ∃ k, (e check_81c10b79a073_54).category = some k ∧
      k ∉ check_81c10b79a073_54.named := other_level_iff check_81c10b79a073_54 e
example : tests check_81c10b79a073_54 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第五十条（节选）　省人民政府可以根据当地实际情况，依法决定将基层管理迫切需要而且易发现易处置、专业要求适宜的安全生产行政处罚权交由能够有效承接的乡镇人民政府、街道办事处行使，并定期组织评估。
层级权限核对
-/
def check_a97f9804cb12_50 : Rule :=
  ⟨"省人民政府", [.province], none, false, .power, "根据当地实际情况，依法决定将基层管理迫切需要而且易发现易处置、专业要求适宜的安全生产行政处罚权交由能够有效承接的乡镇人民政府、街道办事处行使，并定期组织评估"⟩
theorem rule_a97f9804cb12_50 (e : Evidence) :
    review check_a97f9804cb12_50 e = .differentLevel ↔
    (e check_a97f9804cb12_50).area = .yes ∧ ∃ k, (e check_a97f9804cb12_50).category = some k ∧
      k ∉ check_a97f9804cb12_50.named := other_level_iff check_a97f9804cb12_50 e
example : tests check_a97f9804cb12_50 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五条（节选）　县级以上人民政府负责中小企业促进工作综合管理的部门组织实施促进中小企业发展政策，对中小企业发展促进工作进行宏观指导、综合协调和监督检查。
层级职责核对
-/
def check_4bdb5d66fb2b_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "中小企业促进工作综合管理的部门组织实施促进中小企业发展政策，对中小企业发展促进工作进行宏观指导、综合协调和监督检查"⟩
theorem rule_4bdb5d66fb2b_5 (e : Evidence) :
    review check_4bdb5d66fb2b_5 e = .differentLevel ↔
    (e check_4bdb5d66fb2b_5).area = .yes ∧ ∃ k, (e check_4bdb5d66fb2b_5).category = some k ∧
      k ∉ check_4bdb5d66fb2b_5.named := other_level_iff check_4bdb5d66fb2b_5 e
example : tests check_4bdb5d66fb2b_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十一条（节选）　县（市、区）人民政府应当保障适龄儿童、少年在户籍所在地就近入学。
层级履行核对
-/
def check_d267e6151080_11 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "保障适龄儿童、少年在户籍所在地就近入学"⟩
theorem rule_d267e6151080_11 (e : Evidence) :
    review check_d267e6151080_11 e = .differentLevel ↔
    (e check_d267e6151080_11).area = .yes ∧ ∃ k, (e check_d267e6151080_11).category = some k ∧
      k ∉ check_d267e6151080_11.named := other_level_iff check_d267e6151080_11 e
example : tests check_d267e6151080_11 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十二条（节选）　县（市、区）人民政府应当为跟随父母或者其他法定监护人在非户籍所在地居住的适龄儿童、少年，提供平等接受义务教育的条件。
层级履行核对
-/
def check_d267e6151080_12 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "为跟随父母或者其他法定监护人在非户籍所在地居住的适龄儿童、少年，提供平等接受义务教育的条件"⟩
theorem rule_d267e6151080_12 (e : Evidence) :
    review check_d267e6151080_12 e = .differentLevel ↔
    (e check_d267e6151080_12).area = .yes ∧ ∃ k, (e check_d267e6151080_12).category = some k ∧
      k ∉ check_d267e6151080_12.named := other_level_iff check_d267e6151080_12 e
example : tests check_d267e6151080_12 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第六条（节选）　县级以上人民政府负责妇女儿童工作的机构，负责组织、协调、指导、督促相关单位依法履行反家庭暴力工作职责，推动反家庭暴力多部门合作，研究解决反家庭暴力工作的重大问题和事项。
层级职责核对
-/
def check_9820746e7b81_6 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "妇女儿童工作的机构，负责组织、协调、指导、督促相关单位依法履行反家庭暴力工作职责，推动反家庭暴力多部门合作，研究解决反家庭暴力工作的重大问题和事项"⟩
theorem rule_9820746e7b81_6 (e : Evidence) :
    review check_9820746e7b81_6 e = .differentLevel ↔
    (e check_9820746e7b81_6).area = .yes ∧ ∃ k, (e check_9820746e7b81_6).category = some k ∧
      k ∉ check_9820746e7b81_6.named := other_level_iff check_9820746e7b81_6 e
example : tests check_9820746e7b81_6 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第三十九条（节选）　省人民政府应当依法制定公布全省区片综合地价最低标准，并至少每三年调整或者重新公布一次。
层级履行核对
-/
def check_1882bff3fd14_39 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "依法制定公布全省区片综合地价最低标准，并至少每三年调整或者重新公布一次"⟩
theorem rule_1882bff3fd14_39 (e : Evidence) :
    review check_1882bff3fd14_39 e = .differentLevel ↔
    (e check_1882bff3fd14_39).area = .yes ∧ ∃ k, (e check_1882bff3fd14_39).category = some k ∧
      k ∉ check_1882bff3fd14_39.named := other_level_iff check_1882bff3fd14_39 e
example : tests check_1882bff3fd14_39 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十四条（节选）　省、设区的市人民政府应当办好师范教育，优先保证师范教育的投入。
层级履行核对
-/
def check_e0bc554e1d1d_14 : Rule :=
  ⟨"省、设区的市人民政府", [.province, .dividedCity], none, false, .duty, "办好师范教育，优先保证师范教育的投入"⟩
theorem rule_e0bc554e1d1d_14 (e : Evidence) :
    review check_e0bc554e1d1d_14 e = .differentLevel ↔
    (e check_e0bc554e1d1d_14).area = .yes ∧ ∃ k, (e check_e0bc554e1d1d_14).category = some k ∧
      k ∉ check_e0bc554e1d1d_14.named := other_level_iff check_e0bc554e1d1d_14 e
example : tests check_e0bc554e1d1d_14 =
    [.fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二十条（节选）　县（市、区）人民政府应当采取普通学校附设特殊教育班或者合作建校等形式，保证适龄残疾人就学。
层级履行核对
-/
def check_bed25dc007e5_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "采取普通学校附设特殊教育班或者合作建校等形式，保证适龄残疾人就学"⟩
theorem rule_bed25dc007e5_20 (e : Evidence) :
    review check_bed25dc007e5_20 e = .differentLevel ↔
    (e check_bed25dc007e5_20).area = .yes ∧ ∃ k, (e check_bed25dc007e5_20).category = some k ∧
      k ∉ check_bed25dc007e5_20.named := other_level_iff check_bed25dc007e5_20 e
example : tests check_bed25dc007e5_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内循环经济发展的统筹规划，制定产业政策，调整产业结构，落实部门责任，建立和完善考核制度。
层级职责核对
-/
def check_3d8e0b707c23_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内循环经济发展的统筹规划，制定产业政策，调整产业结构，落实部门责任，建立和完善考核制度"⟩
theorem rule_3d8e0b707c23_4 (e : Evidence) :
    review check_3d8e0b707c23_4 e = .differentLevel ↔
    (e check_3d8e0b707c23_4).area = .yes ∧ ∃ k, (e check_3d8e0b707c23_4).category = some k ∧
      k ∉ check_3d8e0b707c23_4.named := other_level_iff check_3d8e0b707c23_4 e
example : tests check_3d8e0b707c23_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划，将消防事业经费纳入本级财政预算，保障消防工作与经济社会发展相适应，完善消防工作协调机制，研究解决消防工作中的重大问题。
层级职责核对
-/
def check_a983eb2c3aed_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的消防工作，将消防工作纳入国民经济和社会发展规划，将消防事业经费纳入本级财政预算，保障消防工作与经济社会发展相适应，完善消防工作协调机制，研究解决消防工作中的重大问题"⟩
theorem rule_a983eb2c3aed_4 (e : Evidence) :
    review check_a983eb2c3aed_4 e = .differentLevel ↔
    (e check_a983eb2c3aed_4).area = .yes ∧ ∃ k, (e check_a983eb2c3aed_4).category = some k ∧
      k ∉ check_a983eb2c3aed_4.named := other_level_iff check_a983eb2c3aed_4 e
example : tests check_a983eb2c3aed_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《陕西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b5a76c50f37
原文节选
第四条（节选）　县级以上人民政府负责本行政区域行政执法监督工作，建立和完善行政执法监督工作体系，充分发挥行政执法监督统筹协调、规范保障、督促指导作用，提升行政执法质量和效能。
层级职责核对
-/
def check_7a14496b584e_4 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域行政执法监督工作，建立和完善行政执法监督工作体系，充分发挥行政执法监督统筹协调、规范保障、督促指导作用，提升行政执法质量和效能"⟩
theorem rule_7a14496b584e_4 (e : Evidence) :
    review check_7a14496b584e_4 e = .differentLevel ↔
    (e check_7a14496b584e_4).area = .yes ∧ ∃ k, (e check_7a14496b584e_4).category = some k ∧
      k ∉ check_7a14496b584e_4.named := other_level_iff check_7a14496b584e_4 e
example : tests check_7a14496b584e_4 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

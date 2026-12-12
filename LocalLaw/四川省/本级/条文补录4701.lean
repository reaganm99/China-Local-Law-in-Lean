import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《四川省《中华人民共和国公路法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a91065ca
原文节选
第二十条（节选）　省人民政府交通行政主管部门负责制定全省公路养护维修工程费和小修保养的定额标准，并根据市场情况定期进行调整。
层级职责核对
-/
def check_2767d51d3de0_20 : Rule :=
  ⟨"省人民政府", [.province], (some "交通行政主管部门"), false, .assignment, "制定全省公路养护维修工程费和小修保养的定额标准，并根据市场情况定期进行调整"⟩
theorem rule_2767d51d3de0_20 (e : Evidence) :
    review check_2767d51d3de0_20 e = .differentLevel ↔
    (e check_2767d51d3de0_20).area = .yes ∧ ∃ k, (e check_2767d51d3de0_20).category = some k ∧
      k ∉ check_2767d51d3de0_20.named := other_level_iff check_2767d51d3de0_20 e
example : tests check_2767d51d3de0_20 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第九条（节选）　县级人民政府农业技术推广部门负责乡（镇）农业技术推广机构的政策、业务指导和人员、资产、财务管理，在征求乡（镇）人民政府意见后按规定程序任免其主要负责人。
层级职责核对
-/
def check_ad07597c7608_9 : Rule :=
  ⟨"县级人民政府", [.countyCity, .county, .district], (some "农业技术推广部门"), false, .assignment, "乡（镇）农业技术推广机构的政策、业务指导和人员、资产、财务管理，在征求乡（镇）人民政府意见后按规定程序任免其主要负责人"⟩
theorem rule_ad07597c7608_9 (e : Evidence) :
    review check_ad07597c7608_9 e = .differentLevel ↔
    (e check_ad07597c7608_9).area = .yes ∧ ∃ k, (e check_ad07597c7608_9).category = some k ∧
      k ∉ check_ad07597c7608_9.named := other_level_iff check_ad07597c7608_9 e
example : tests check_ad07597c7608_9 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第三十九条（节选）　县级以上地方人民政府节能主管部门负责本行政区域内的节能监督检查工作，有关部门在各自职责范围内负责节能监督检查工作。
层级职责核对
-/
def check_085d916a94dc_39 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "节能主管部门"), false, .assignment, "本行政区域内的节能监督检查工作，有关部门在各自职责范围内负责节能监督检查工作"⟩
theorem rule_085d916a94dc_39 (e : Evidence) :
    review check_085d916a94dc_39 e = .differentLevel ↔
    (e check_085d916a94dc_39).area = .yes ∧ ∃ k, (e check_085d916a94dc_39).category = some k ∧
      k ∉ check_085d916a94dc_39.named := other_level_iff check_085d916a94dc_39 e
example : tests check_085d916a94dc_39 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第三条（节选）　乡（镇）人民政府应当加强对草原保护、修复和利用情况的监督检查，根据需要设专职或者兼职人员负责具体监督检查工作。
层级履行核对
-/
def check_ab01a316147c_3 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .duty, "加强对草原保护、修复和利用情况的监督检查，根据需要设专职或者兼职人员负责具体监督检查工作"⟩
theorem rule_ab01a316147c_3 (e : Evidence) :
    review check_ab01a316147c_3 e = .differentLevel ↔
    (e check_ab01a316147c_3).area = .yes ∧ ∃ k, (e check_ab01a316147c_3).category = some k ∧
      k ∉ check_ab01a316147c_3.named := other_level_iff check_ab01a316147c_3 e
example : tests check_ab01a316147c_3 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三条（节选）　县级以上地方人民政府负责本行政区域内野生动物保护工作，制定野生动物及其栖息地相关保护规划和措施，健全保护管理体系，落实保护责任，将野生动物保护经费纳入同级预算。
层级职责核对
-/
def check_03e2e02345c9_3 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内野生动物保护工作，制定野生动物及其栖息地相关保护规划和措施，健全保护管理体系，落实保护责任，将野生动物保护经费纳入同级预算"⟩
theorem rule_03e2e02345c9_3 (e : Evidence) :
    review check_03e2e02345c9_3 e = .differentLevel ↔
    (e check_03e2e02345c9_3).area = .yes ∧ ∃ k, (e check_03e2e02345c9_3).category = some k ∧
      k ∉ check_03e2e02345c9_3.named := other_level_iff check_03e2e02345c9_3 e
example : tests check_03e2e02345c9_3 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第五条（节选）　县级以上地方人民政府负责继续教育的统一规划和统筹协调，使继续教育事业与经济发展和社会进步相适应。
层级职责核对
-/
def check_0330694142d5_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "继续教育的统一规划和统筹协调，使继续教育事业与经济发展和社会进步相适应"⟩
theorem rule_0330694142d5_5 (e : Evidence) :
    review check_0330694142d5_5 e = .differentLevel ↔
    (e check_0330694142d5_5).area = .yes ∧ ∃ k, (e check_0330694142d5_5).category = some k ∧
      k ∉ check_0330694142d5_5.named := other_level_iff check_0330694142d5_5 e
example : tests check_0330694142d5_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第十二条（节选）　县级以上地方人民政府应当结合不同区域特点分类区推进乡村振兴；
层级履行核对
-/
def check_4f55605d201f_12 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "结合不同区域特点分类区推进乡村振兴"⟩
theorem rule_4f55605d201f_12 (e : Evidence) :
    review check_4f55605d201f_12 e = .differentLevel ↔
    (e check_4f55605d201f_12).area = .yes ∧ ∃ k, (e check_4f55605d201f_12).category = some k ∧
      k ∉ check_4f55605d201f_12.named := other_level_iff check_4f55605d201f_12 e
example : tests check_4f55605d201f_12 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第五十五条（节选）　县级以上地方人民政府及其有关部门应当加快完成农村各类产权确权和登记颁证；
层级履行核对
-/
def check_4f55605d201f_55 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "有关部门"), true, .duty, "加快完成农村各类产权确权和登记颁证"⟩
theorem rule_4f55605d201f_55 (e : Evidence) :
    review check_4f55605d201f_55 e = .differentLevel ↔
    (e check_4f55605d201f_55).area = .yes ∧ ∃ k, (e check_4f55605d201f_55).category = some k ∧
      k ∉ check_4f55605d201f_55.named := other_level_iff check_4f55605d201f_55 e
example : tests check_4f55605d201f_55 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第五条（节选）　省人民政府交通运输主管部门负责全省交通运输综合行政执法工作的统筹协调和监督指导，其交通运输综合行政执法机构承担省级交通运输综合行政执法职责，负责交通运输领域重大案件查处、跨区域执法的组织协调以及全省高速公路交通运输综合行政执法，参与指导市（州）、县（市、区）交通运输综合行政执法工作。
层级职责核对
-/
def check_97e1d47f77c0_5 : Rule :=
  ⟨"省人民政府", [.province], (some "交通运输主管部门"), false, .assignment, "全省交通运输综合行政执法工作的统筹协调和监督指导，其交通运输综合行政执法机构承担省级交通运输综合行政执法职责，负责交通运输领域重大案件查处、跨区域执法的组织协调以及全省高速公路交通运输综合行政执法，参与指导市（州）、县（市、区）交通运输综合行政执法工作"⟩
theorem rule_97e1d47f77c0_5 (e : Evidence) :
    review check_97e1d47f77c0_5 e = .differentLevel ↔
    (e check_97e1d47f77c0_5).area = .yes ∧ ∃ k, (e check_97e1d47f77c0_5).category = some k ∧
      k ∉ check_97e1d47f77c0_5.named := other_level_iff check_97e1d47f77c0_5 e
example : tests check_97e1d47f77c0_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第二十条（节选）　县（市、区）人民政府应当对传统村落开展详细调查，按照一村一档的要求，制作传统村落档案，建立传统村落保护管理信息系统。
层级履行核对
-/
def check_2faf9ab3acd2_20 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对传统村落开展详细调查，按照一村一档的要求，制作传统村落档案，建立传统村落保护管理信息系统"⟩
theorem rule_2faf9ab3acd2_20 (e : Evidence) :
    review check_2faf9ab3acd2_20 e = .differentLevel ↔
    (e check_2faf9ab3acd2_20).area = .yes ∧ ∃ k, (e check_2faf9ab3acd2_20).category = some k ∧
      k ∉ check_2faf9ab3acd2_20.named := other_level_iff check_2faf9ab3acd2_20 e
example : tests check_2faf9ab3acd2_20 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第三十条（节选）　县（市、区）人民政府交通运输主管部门负责县道的管理工作，指导和监督乡（镇）人民政府做好本行政区域内乡道、村道的管理工作。
层级职责核对
-/
def check_a98e25c936a4_30 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "交通运输主管部门"), false, .assignment, "县道的管理工作，指导和监督乡（镇）人民政府做好本行政区域内乡道、村道的管理工作"⟩
theorem rule_a98e25c936a4_30 (e : Evidence) :
    review check_a98e25c936a4_30 e = .differentLevel ↔
    (e check_a98e25c936a4_30).area = .yes ∧ ∃ k, (e check_a98e25c936a4_30).category = some k ∧
      k ∉ check_a98e25c936a4_30.named := other_level_iff check_a98e25c936a4_30 e
example : tests check_a98e25c936a4_30 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第七条（节选）　县级以上地方人民政府农业农村主管部门负责本行政区域内农村集体经济组织的指导和监督工作，发展改革、财政、自然资源、水利、市场监管、乡村振兴、林草、税务等有关部门按照各自职责做好相关工作。
层级职责核对
-/
def check_54a20cbc41e7_7 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "本行政区域内农村集体经济组织的指导和监督工作，发展改革、财政、自然资源、水利、市场监管、乡村振兴、林草、税务等有关部门按照各自职责做好相关工作"⟩
theorem rule_54a20cbc41e7_7 (e : Evidence) :
    review check_54a20cbc41e7_7 e = .differentLevel ↔
    (e check_54a20cbc41e7_7).area = .yes ∧ ∃ k, (e check_54a20cbc41e7_7).category = some k ∧
      k ∉ check_54a20cbc41e7_7.named := other_level_iff check_54a20cbc41e7_7 e
example : tests check_54a20cbc41e7_7 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十条（节选）　县（市、区）人民政府应当每十年至少组织开展一次对本行政区域内古树名木的普查工作，全面掌握其种类、数量、分布、生存环境、保护现状等情况。
层级履行核对
-/
def check_b4d576b45b1a_10 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "每十年至少组织开展一次对本行政区域内古树名木的普查工作，全面掌握其种类、数量、分布、生存环境、保护现状等情况"⟩
theorem rule_b4d576b45b1a_10 (e : Evidence) :
    review check_b4d576b45b1a_10 e = .differentLevel ↔
    (e check_b4d576b45b1a_10).area = .yes ∧ ∃ k, (e check_b4d576b45b1a_10).category = some k ∧
      k ∉ check_b4d576b45b1a_10.named := other_level_iff check_b4d576b45b1a_10 e
example : tests check_b4d576b45b1a_10 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十七条（节选）　县（市、区）人民政府古树名木主管部门可以结合古树名木资源普查情况，确定树龄在八十年以上不满一百年的树木作为古树后续资源，参照三级古树实施保护。
层级权限核对
-/
def check_b4d576b45b1a_17 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "古树名木主管部门"), false, .power, "结合古树名木资源普查情况，确定树龄在八十年以上不满一百年的树木作为古树后续资源，参照三级古树实施保护"⟩
theorem rule_b4d576b45b1a_17 (e : Evidence) :
    review check_b4d576b45b1a_17 e = .differentLevel ↔
    (e check_b4d576b45b1a_17).area = .yes ∧ ∃ k, (e check_b4d576b45b1a_17).category = some k ∧
      k ∉ check_b4d576b45b1a_17.named := other_level_iff check_b4d576b45b1a_17 e
example : tests check_b4d576b45b1a_17 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十二条（节选）　县级以上地方人民政府农业农村主管部门负责指导农业固体废物回收利用体系建设，推动农业固体废物的资源化利用、无害化处置，加强监督管理，防止污染环境。
层级职责核对
-/
def check_4c3f3d7c25e8_32 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "农业农村主管部门"), false, .assignment, "指导农业固体废物回收利用体系建设，推动农业固体废物的资源化利用、无害化处置，加强监督管理，防止污染环境"⟩
theorem rule_4c3f3d7c25e8_32 (e : Evidence) :
    review check_4c3f3d7c25e8_32 e = .differentLevel ↔
    (e check_4c3f3d7c25e8_32).area = .yes ∧ ∃ k, (e check_4c3f3d7c25e8_32).category = some k ∧
      k ∉ check_4c3f3d7c25e8_32.named := other_level_iff check_4c3f3d7c25e8_32 e
example : tests check_4c3f3d7c25e8_32 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第十四条（节选）　省人民政府可以根据土壤环境质量改善目标的需要和经济、技术条件，对土壤污染严重或者需要特别保护的区域，采取执行重点污染物特别排放限值的措施。
层级权限核对
-/
def check_bc2c28dcaf05_14 : Rule :=
  ⟨"省人民政府", [.province], none, false, .power, "根据土壤环境质量改善目标的需要和经济、技术条件，对土壤污染严重或者需要特别保护的区域，采取执行重点污染物特别排放限值的措施"⟩
theorem rule_bc2c28dcaf05_14 (e : Evidence) :
    review check_bc2c28dcaf05_14 e = .differentLevel ↔
    (e check_bc2c28dcaf05_14).area = .yes ∧ ∃ k, (e check_bc2c28dcaf05_14).category = some k ∧
      k ∉ check_bc2c28dcaf05_14.named := other_level_iff check_bc2c28dcaf05_14 e
example : tests check_bc2c28dcaf05_14 =
    [.empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第二十七条（节选）　省人民政府应当组织生态环境及有关部门、重点区域内有关市（州）人民政府，建立大气环境资源承载能力监测预警机制，根据重点区域内经济社会发展和大气环境承载力，制定重点区域的大气污染联合防治行动计划，明确控制目标，优化区域经济布局，统筹交通管理，发展清洁低碳能源，提出重点防治任务和综合措施。
层级履行核对
-/
def check_f8489137bad8_27 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "组织生态环境及有关部门、重点区域内有关市（州）人民政府，建立大气环境资源承载能力监测预警机制，根据重点区域内经济社会发展和大气环境承载力，制定重点区域的大气污染联合防治行动计划，明确控制目标，优化区域经济布局，统筹交通管理，发展清洁低碳能源，提出重点防治任务和综合措施"⟩
theorem rule_f8489137bad8_27 (e : Evidence) :
    review check_f8489137bad8_27 e = .differentLevel ↔
    (e check_f8489137bad8_27).area = .yes ∧ ∃ k, (e check_f8489137bad8_27).category = some k ∧
      k ∉ check_f8489137bad8_27.named := other_level_iff check_f8489137bad8_27 e
example : tests check_f8489137bad8_27 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十一条（节选）　县级以上地方人民政府可以根据大气环境质量状况划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_f8489137bad8_31 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据大气环境质量状况划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_f8489137bad8_31 (e : Evidence) :
    review check_f8489137bad8_31 e = .differentLevel ↔
    (e check_f8489137bad8_31).area = .yes ∧ ∃ k, (e check_f8489137bad8_31).category = some k ∧
      k ∉ check_f8489137bad8_31.named := other_level_iff check_f8489137bad8_31 e
example : tests check_f8489137bad8_31 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十三条（节选）　省人民政府应当组织有关部门，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务。
层级履行核对
-/
def check_d190300b76ac_13 : Rule :=
  ⟨"省人民政府", [.province], none, false, .duty, "组织有关部门，统筹建设家庭教育信息化共享服务平台，开设公益性网上家长学校和网络课程，开通服务热线，提供线上家庭教育指导服务"⟩
theorem rule_d190300b76ac_13 (e : Evidence) :
    review check_d190300b76ac_13 e = .differentLevel ↔
    (e check_d190300b76ac_13).area = .yes ∧ ∃ k, (e check_d190300b76ac_13).category = some k ∧
      k ∉ check_d190300b76ac_13.named := other_level_iff check_d190300b76ac_13 e
example : tests check_d190300b76ac_13 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第六条（节选）　乡（镇）人民政府负责指导村民委员会完善村务公开规章制度，督查村民委员会履行村务公开职责情况，对村民委员会成员、村务公开监督小组成员进行村务公开业务培训，指导解决村务公开有关异议。
层级职责核对
-/
def check_818dbe345820_6 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .assignment, "指导村民委员会完善村务公开规章制度，督查村民委员会履行村务公开职责情况，对村民委员会成员、村务公开监督小组成员进行村务公开业务培训，指导解决村务公开有关异议"⟩
theorem rule_818dbe345820_6 (e : Evidence) :
    review check_818dbe345820_6 e = .differentLevel ↔
    (e check_818dbe345820_6).area = .yes ∧ ∃ k, (e check_818dbe345820_6).category = some k ∧
      k ∉ check_818dbe345820_6.named := other_level_iff check_818dbe345820_6 e
example : tests check_818dbe345820_6 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十三条（节选）　省人民政府林业草原主管部门应当设立由专业人员组成的省林木品种审定委员会，负责主要林木品种的省级审定工作。
层级履行核对
-/
def check_87c33af3c91a_13 : Rule :=
  ⟨"省人民政府", [.province], (some "林业草原主管部门"), false, .duty, "设立由专业人员组成的省林木品种审定委员会，负责主要林木品种的省级审定工作"⟩
theorem rule_87c33af3c91a_13 (e : Evidence) :
    review check_87c33af3c91a_13 e = .differentLevel ↔
    (e check_87c33af3c91a_13).area = .yes ∧ ∃ k, (e check_87c33af3c91a_13).category = some k ∧
      k ∉ check_87c33af3c91a_13.named := other_level_iff check_87c33af3c91a_13 e
example : tests check_87c33af3c91a_13 =
    [.fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十四条（节选）　省人民政府民族工作部门负责制定民族团结进步创建工作的各项制度措施，完善创建工作的测评指标体系，组织对全省民族团结进步示范区示范单位的考核验收和互观互检活动。
层级职责核对
-/
def check_3442ad3a94db_54 : Rule :=
  ⟨"省人民政府", [.province], (some "民族工作部门"), false, .assignment, "制定民族团结进步创建工作的各项制度措施，完善创建工作的测评指标体系，组织对全省民族团结进步示范区示范单位的考核验收和互观互检活动"⟩
theorem rule_3442ad3a94db_54 (e : Evidence) :
    review check_3442ad3a94db_54 e = .differentLevel ↔
    (e check_3442ad3a94db_54).area = .yes ∧ ∃ k, (e check_3442ad3a94db_54).category = some k ∧
      k ∉ check_3442ad3a94db_54.named := other_level_iff check_3442ad3a94db_54 e
example : tests check_3442ad3a94db_54 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第五条（节选）　县级以上地方人民政府水行政主管部门负责本行政区域内水利工程的管理、监督和指导工作，加强水生态保护和修复。
层级职责核对
-/
def check_1ef748246169_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内水利工程的管理、监督和指导工作，加强水生态保护和修复"⟩
theorem rule_1ef748246169_5 (e : Evidence) :
    review check_1ef748246169_5 e = .differentLevel ↔
    (e check_1ef748246169_5).area = .yes ∧ ∃ k, (e check_1ef748246169_5).category = some k ∧
      k ∉ check_1ef748246169_5.named := other_level_iff check_1ef748246169_5 e
example : tests check_1ef748246169_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第三十六条（节选）　县级以上地方人民政府可以根据沱江流域水生态环境监测预警情况或者应急调控需要，组织生态环境等主管部门制定水污染物排放企业错峰生产方案并予以实施，保障沱江流域水生态环境安全。
层级权限核对
-/
def check_faf4e3e98b56_36 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .power, "根据沱江流域水生态环境监测预警情况或者应急调控需要，组织生态环境等主管部门制定水污染物排放企业错峰生产方案并予以实施，保障沱江流域水生态环境安全"⟩
theorem rule_faf4e3e98b56_36 (e : Evidence) :
    review check_faf4e3e98b56_36 e = .differentLevel ↔
    (e check_faf4e3e98b56_36).area = .yes ∧ ∃ k, (e check_faf4e3e98b56_36).category = some k ∧
      k ∉ check_faf4e3e98b56_36.named := other_level_iff check_faf4e3e98b56_36 e
example : tests check_faf4e3e98b56_36 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《四川省涉案财物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288518ed3d0a
原文节选
第五条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格鉴证工作的监督管理，其设立的价格鉴证机构是办理办案机关涉案财物价格鉴证的专门机构。
层级职责核对
-/
def check_c5d6f5f885ee_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "价格主管部门"), false, .assignment, "本行政区域内涉案财物价格鉴证工作的监督管理，其设立的价格鉴证机构是办理办案机关涉案财物价格鉴证的专门机构"⟩
theorem rule_c5d6f5f885ee_5 (e : Evidence) :
    review check_c5d6f5f885ee_5 e = .differentLevel ↔
    (e check_c5d6f5f885ee_5).area = .yes ∧ ∃ k, (e check_c5d6f5f885ee_5).category = some k ∧
      k ∉ check_c5d6f5f885ee_5.named := other_level_iff check_c5d6f5f885ee_5 e
example : tests check_c5d6f5f885ee_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第四十六条（节选）　县级以上地方人民政府林业草原主管部门可以依法委托符合法定条件的自然保护地管理机构，在其管辖范围内对破坏湿地的行为实施行政处罚。
层级权限核对
-/
def check_885e8e373a45_46 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "林业草原主管部门"), false, .power, "依法委托符合法定条件的自然保护地管理机构，在其管辖范围内对破坏湿地的行为实施行政处罚"⟩
theorem rule_885e8e373a45_46 (e : Evidence) :
    review check_885e8e373a45_46 e = .differentLevel ↔
    (e check_885e8e373a45_46).area = .yes ∧ ∃ k, (e check_885e8e373a45_46).category = some k ∧
      k ∉ check_885e8e373a45_46.named := other_level_iff check_885e8e373a45_46 e
example : tests check_885e8e373a45_46 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第七条（节选）　省人民政府科学技术行政主管部门负责制定科普工作规划、指导协调开展科普工作。
层级职责核对
-/
def check_25cf2ed37aa3_7 : Rule :=
  ⟨"省人民政府", [.province], (some "科学技术行政主管部门"), false, .assignment, "制定科普工作规划、指导协调开展科普工作"⟩
theorem rule_25cf2ed37aa3_7 (e : Evidence) :
    review check_25cf2ed37aa3_7 e = .differentLevel ↔
    (e check_25cf2ed37aa3_7).area = .yes ∧ ∃ k, (e check_25cf2ed37aa3_7).category = some k ∧
      k ∉ check_25cf2ed37aa3_7.named := other_level_iff check_25cf2ed37aa3_7 e
example : tests check_25cf2ed37aa3_7 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第五条（节选）　县级以上地方人民政府负责本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级预算。
层级职责核对
-/
def check_0896c3aaf8a9_5 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内红色资源保护传承工作，将红色资源保护传承纳入国民经济和社会发展规划、国土空间规划，所需经费列入本级预算"⟩
theorem rule_0896c3aaf8a9_5 (e : Evidence) :
    review check_0896c3aaf8a9_5 e = .differentLevel ↔
    (e check_0896c3aaf8a9_5).area = .yes ∧ ∃ k, (e check_0896c3aaf8a9_5).category = some k ∧
      k ∉ check_0896c3aaf8a9_5.named := other_level_iff check_0896c3aaf8a9_5 e
example : tests check_0896c3aaf8a9_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第十条（节选）　县级以上地方人民政府负责本行政区域内的行政执法监督工作，司法行政部门承担同级人民政府行政执法监督具体工作。
层级职责核对
-/
def check_1f564556526d_10 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的行政执法监督工作，司法行政部门承担同级人民政府行政执法监督具体工作"⟩
theorem rule_1f564556526d_10 (e : Evidence) :
    review check_1f564556526d_10 e = .differentLevel ↔
    (e check_1f564556526d_10).area = .yes ∧ ∃ k, (e check_1f564556526d_10).category = some k ∧
      k ∉ check_1f564556526d_10.named := other_level_iff check_1f564556526d_10 e
example : tests check_1f564556526d_10 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第五条（节选）　省人民政府水行政主管部门负责都江堰水利工程的统一管理，其设立的省都江堰水利工程管理单位，具体承担渠首枢纽、干渠（河）、分干渠（河）、各支渠（河）分水枢纽及跨设区的市支渠（河）等水利工程的管理维护工作。
层级职责核对
-/
def check_5cd03b01ac95_5 : Rule :=
  ⟨"省人民政府", [.province], (some "水行政主管部门"), false, .assignment, "都江堰水利工程的统一管理，其设立的省都江堰水利工程管理单位，具体承担渠首枢纽、干渠（河）、分干渠（河）、各支渠（河）分水枢纽及跨设区的市支渠（河）等水利工程的管理维护工作"⟩
theorem rule_5cd03b01ac95_5 (e : Evidence) :
    review check_5cd03b01ac95_5 e = .differentLevel ↔
    (e check_5cd03b01ac95_5).area = .yes ∧ ∃ k, (e check_5cd03b01ac95_5).category = some k ∧
      k ∉ check_5cd03b01ac95_5.named := other_level_iff check_5cd03b01ac95_5 e
example : tests check_5cd03b01ac95_5 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第十七条（节选）　县级以上地方人民政府文化主管部门可以从调查或者其他途径发现的非物质文化遗产中，遴选拟列入本级代表性项目名录的项目。
层级权限核对
-/
def check_250e377c926c_17 : Rule :=
  ⟨"县级以上地方人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "文化主管部门"), false, .power, "从调查或者其他途径发现的非物质文化遗产中，遴选拟列入本级代表性项目名录的项目"⟩
theorem rule_250e377c926c_17 (e : Evidence) :
    review check_250e377c926c_17 e = .differentLevel ↔
    (e check_250e377c926c_17).area = .yes ∧ ∃ k, (e check_250e377c926c_17).category = some k ∧
      k ∉ check_250e377c926c_17.named := other_level_iff check_250e377c926c_17 e
example : tests check_250e377c926c_17 =
    [.empowered, .empowered, .empowered, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .empowered, .differentBody] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第二十八条（节选）　省人民政府财政部门负责制定全省财政票据管理制度和政策，统一设计、印制全省财政票据，指导全省财政部门的财政票据管理工作。
层级职责核对
-/
def check_9285a0a8458d_28 : Rule :=
  ⟨"省人民政府", [.province], (some "财政部门"), false, .assignment, "制定全省财政票据管理制度和政策，统一设计、印制全省财政票据，指导全省财政部门的财政票据管理工作"⟩
theorem rule_9285a0a8458d_28 (e : Evidence) :
    review check_9285a0a8458d_28 e = .differentLevel ↔
    (e check_9285a0a8458d_28).area = .yes ∧ ∃ k, (e check_9285a0a8458d_28).category = some k ∧
      k ∉ check_9285a0a8458d_28.named := other_level_iff check_9285a0a8458d_28 e
example : tests check_9285a0a8458d_28 =
    [.assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement

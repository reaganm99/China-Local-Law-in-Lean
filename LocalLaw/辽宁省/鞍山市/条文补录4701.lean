import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六条（节选）　市、县人民政府应当将优化营商环境工作纳入政府绩效考核，建立优化营商环境工作激励机制，对在优化营商环境工作中做出显著成绩的单位和个人，依照国家、省和市有关规定给予表彰或者奖励。
层级履行核对
-/
def check_0935029951d5_6 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "将优化营商环境工作纳入政府绩效考核，建立优化营商环境工作激励机制，对在优化营商环境工作中做出显著成绩的单位和个人，依照国家、省和市有关规定给予表彰或者奖励"⟩
theorem rule_0935029951d5_6 (e : Evidence) :
    review check_0935029951d5_6 e = .differentLevel ↔
    (e check_0935029951d5_6).area = .yes ∧ ∃ k, (e check_0935029951d5_6).category = some k ∧
      k ∉ check_0935029951d5_6.named := other_level_iff check_0935029951d5_6 e
example : tests check_0935029951d5_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第三条（节选）　市、县（市）区人民政府应当坚持积极扶持、加强引导、完善服务、依法规范、保障权益的方针，根据法律、法规和国家有关政策，结合本地实际，将中小企业发展纳入本地区国民经济和社会发展规划，确定扶持重点，制定相应政策措施，为中小企业的创办和发展创造有利条件。
层级履行核对
-/
def check_0463d0d9bf6c_3 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持积极扶持、加强引导、完善服务、依法规范、保障权益的方针，根据法律、法规和国家有关政策，结合本地实际，将中小企业发展纳入本地区国民经济和社会发展规划，确定扶持重点，制定相应政策措施，为中小企业的创办和发展创造有利条件"⟩
theorem rule_0463d0d9bf6c_3 (e : Evidence) :
    review check_0463d0d9bf6c_3 e = .differentLevel ↔
    (e check_0463d0d9bf6c_3).area = .yes ∧ ∃ k, (e check_0463d0d9bf6c_3).category = some k ∧
      k ∉ check_0463d0d9bf6c_3.named := other_level_iff check_0463d0d9bf6c_3 e
example : tests check_0463d0d9bf6c_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第七条（节选）　县（市）区人民政府应当根据实际情况，在本级财政预算中安排中小企业发展专项资金。
层级履行核对
-/
def check_0463d0d9bf6c_7 : Rule :=
  ⟨"县（市）区人民政府", [.countyCity, .county, .district], none, false, .duty, "根据实际情况，在本级财政预算中安排中小企业发展专项资金"⟩
theorem rule_0463d0d9bf6c_7 (e : Evidence) :
    review check_0463d0d9bf6c_7 e = .differentLevel ↔
    (e check_0463d0d9bf6c_7).area = .yes ∧ ∃ k, (e check_0463d0d9bf6c_7).category = some k ∧
      k ∉ check_0463d0d9bf6c_7.named := other_level_iff check_0463d0d9bf6c_7 e
example : tests check_0463d0d9bf6c_7 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8cec2552329
原文节选
第二十四条（节选）　市、县（市）区人民政府及其有关部门应当引导中小企业与国内外大企业协作配套，通过建立专业化分工协作关系和产业技术联盟，促进中小企业的产品进入国内外大企业的产业链或者采购系统。
层级履行核对
-/
def check_0463d0d9bf6c_24 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "引导中小企业与国内外大企业协作配套，通过建立专业化分工协作关系和产业技术联盟，促进中小企业的产品进入国内外大企业的产业链或者采购系统"⟩
theorem rule_0463d0d9bf6c_24 (e : Evidence) :
    review check_0463d0d9bf6c_24 e = .differentLevel ↔
    (e check_0463d0d9bf6c_24).area = .yes ∧ ∃ k, (e check_0463d0d9bf6c_24).category = some k ∧
      k ∉ check_0463d0d9bf6c_24.named := other_level_iff check_0463d0d9bf6c_24 e
example : tests check_0463d0d9bf6c_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第六条（节选）　市、县（市）人民政府应当为贫困镇（乡）编制城乡规划提供适当的财力支持。
层级履行核对
-/
def check_57c46b0142f8_6 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "为贫困镇（乡）编制城乡规划提供适当的财力支持"⟩
theorem rule_57c46b0142f8_6 (e : Evidence) :
    review check_57c46b0142f8_6 e = .differentLevel ↔
    (e check_57c46b0142f8_6).area = .yes ∧ ∃ k, (e check_57c46b0142f8_6).category = some k ∧
      k ∉ check_57c46b0142f8_6.named := other_level_iff check_57c46b0142f8_6 e
example : tests check_57c46b0142f8_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十六条（节选）　市、县（市）人民政府应当依法向下一级人民政府派驻城乡规划督察员。
层级履行核对
-/
def check_57c46b0142f8_46 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "依法向下一级人民政府派驻城乡规划督察员"⟩
theorem rule_57c46b0142f8_46 (e : Evidence) :
    review check_57c46b0142f8_46 e = .differentLevel ↔
    (e check_57c46b0142f8_46).area = .yes ∧ ∃ k, (e check_57c46b0142f8_46).category = some k ∧
      k ∉ check_57c46b0142f8_46.named := other_level_iff check_57c46b0142f8_46 e
example : tests check_57c46b0142f8_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十一条（节选）　市、县（市）区人民政府应当结合当地山水文化特色，建设以林荫路为主的，连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道。
层级履行核对
-/
def check_b6151985deb4_21 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合当地山水文化特色，建设以林荫路为主的，连接公园、街头绿地、风景名胜地、历史古迹的绿色廊道"⟩
theorem rule_b6151985deb4_21 (e : Evidence) :
    review check_b6151985deb4_21 e = .differentLevel ↔
    (e check_b6151985deb4_21).area = .yes ∧ ∃ k, (e check_b6151985deb4_21).category = some k ∧
      k ∉ check_b6151985deb4_21.named := other_level_iff check_b6151985deb4_21 e
example : tests check_b6151985deb4_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第十一条（节选）　市人民政府应当将省人民政府下达的大气污染物排放总量控制指标逐级分解落实到县（市）区人民政府。
层级履行核对
-/
def check_61235a447140_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "将省人民政府下达的大气污染物排放总量控制指标逐级分解落实到县（市）区人民政府"⟩
theorem rule_61235a447140_11 (e : Evidence) :
    review check_61235a447140_11 e = .differentLevel ↔
    (e check_61235a447140_11).area = .yes ∧ ∃ k, (e check_61235a447140_11).category = some k ∧
      k ∉ check_61235a447140_11.named := other_level_iff check_61235a447140_11 e
example : tests check_61235a447140_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十条（节选）　市、县（市）人民政府应当推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、物流配送、机场铁路通勤等行业用车和公务用车使用新能源汽车。
层级履行核对
-/
def check_61235a447140_30 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、物流配送、机场铁路通勤等行业用车和公务用车使用新能源汽车"⟩
theorem rule_61235a447140_30 (e : Evidence) :
    review check_61235a447140_30 e = .differentLevel ↔
    (e check_61235a447140_30).area = .yes ∧ ∃ k, (e check_61235a447140_30).category = some k ∧
      k ∉ check_61235a447140_30.named := other_level_iff check_61235a447140_30 e
example : tests check_61235a447140_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第三十五条（节选）　县（市）区人民政府应当根据大气污染防治的需要划定区域，禁止在区域内露天烧烤食品或者为露天烧烤食品提供场地。
层级履行核对
-/
def check_61235a447140_35 : Rule :=
  ⟨"县（市）区人民政府", [.countyCity, .county, .district], none, false, .duty, "根据大气污染防治的需要划定区域，禁止在区域内露天烧烤食品或者为露天烧烤食品提供场地"⟩
theorem rule_61235a447140_35 (e : Evidence) :
    review check_61235a447140_35 e = .differentLevel ↔
    (e check_61235a447140_35).area = .yes ∧ ∃ k, (e check_61235a447140_35).category = some k ∧
      k ∉ check_61235a447140_35.named := other_level_iff check_61235a447140_35 e
example : tests check_61235a447140_35 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第二十八条（节选）　市、县（市）区人民政府应当综合运用行政、经济、法律等手段，制定财政、融资、土地、职工安置等政策，引导工业遗产保护责任人进行综合开发利用。
层级履行核对
-/
def check_217b2e9e0490_28 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "综合运用行政、经济、法律等手段，制定财政、融资、土地、职工安置等政策，引导工业遗产保护责任人进行综合开发利用"⟩
theorem rule_217b2e9e0490_28 (e : Evidence) :
    review check_217b2e9e0490_28 e = .differentLevel ↔
    (e check_217b2e9e0490_28).area = .yes ∧ ∃ k, (e check_217b2e9e0490_28).category = some k ∧
      k ∉ check_217b2e9e0490_28.named := other_level_iff check_217b2e9e0490_28 e
example : tests check_217b2e9e0490_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第五条（节选）　市、县（市）区人民政府负责本辖区的扬尘污染防治工作，其主要负责人对实现扬尘污染防治责任目标负主要责任。
层级职责核对
-/
def check_d40a66d9fc36_5 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本辖区的扬尘污染防治工作，其主要负责人对实现扬尘污染防治责任目标负主要责任"⟩
theorem rule_d40a66d9fc36_5 (e : Evidence) :
    review check_d40a66d9fc36_5 e = .differentLevel ↔
    (e check_d40a66d9fc36_5).area = .yes ∧ ∃ k, (e check_d40a66d9fc36_5).category = some k ∧
      k ∉ check_d40a66d9fc36_5.named := other_level_iff check_d40a66d9fc36_5 e
example : tests check_d40a66d9fc36_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第四条（节选）　市人民政府负责统筹开展本行政区域内热线工作，建立健全热线工作协调机制，协调解决热线工作中的重大事项和重点难点问题。
层级职责核对
-/
def check_91d11344c4e4_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "统筹开展本行政区域内热线工作，建立健全热线工作协调机制，协调解决热线工作中的重大事项和重点难点问题"⟩
theorem rule_91d11344c4e4_4 (e : Evidence) :
    review check_91d11344c4e4_4 e = .differentLevel ↔
    (e check_91d11344c4e4_4).area = .yes ∧ ∃ k, (e check_91d11344c4e4_4).category = some k ∧
      k ∉ check_91d11344c4e4_4.named := other_level_iff check_91d11344c4e4_4 e
example : tests check_91d11344c4e4_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第九条（节选）　市、县（市）区人民政府应当组织有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点和风险评估结果，编制本行政区域气象灾害防御规划。
层级履行核对
-/
def check_7edc535ebdf6_9 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织有关部门，根据上一级人民政府的气象灾害防御规划，结合本地气象灾害特点和风险评估结果，编制本行政区域气象灾害防御规划"⟩
theorem rule_7edc535ebdf6_9 (e : Evidence) :
    review check_7edc535ebdf6_9 e = .differentLevel ↔
    (e check_7edc535ebdf6_9).area = .yes ∧ ∃ k, (e check_7edc535ebdf6_9).category = some k ∧
      k ∉ check_7edc535ebdf6_9.named := other_level_iff check_7edc535ebdf6_9 e
example : tests check_7edc535ebdf6_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十二条（节选）　市、县（市）区人民政府矿产资源行政主管部门应当在征求有关部门和当地村民委员会的意见后，会同同级生态环境主管部门组织专家对已完成恢复治理或者已分期、分区完成恢复治理的工程进行验收，同时吸纳公众参与。
层级履行核对
-/
def check_4e0bb8463de4_22 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], (some "矿产资源行政主管部门"), false, .duty, "在征求有关部门和当地村民委员会的意见后，会同同级生态环境主管部门组织专家对已完成恢复治理或者已分期、分区完成恢复治理的工程进行验收，同时吸纳公众参与"⟩
theorem rule_4e0bb8463de4_22 (e : Evidence) :
    review check_4e0bb8463de4_22 e = .differentLevel ↔
    (e check_4e0bb8463de4_22).area = .yes ∧ ∃ k, (e check_4e0bb8463de4_22).category = some k ∧
      k ∉ check_4e0bb8463de4_22.named := other_level_iff check_4e0bb8463de4_22 e
example : tests check_4e0bb8463de4_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第六条（节选）　市、县（市）区人民政府应当营造尊重知识产权的社会环境，依法保护知识产权，激励自主创新。
层级履行核对
-/
def check_fa3276c16b72_6 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "营造尊重知识产权的社会环境，依法保护知识产权，激励自主创新"⟩
theorem rule_fa3276c16b72_6 (e : Evidence) :
    review check_fa3276c16b72_6 e = .differentLevel ↔
    (e check_fa3276c16b72_6).area = .yes ∧ ∃ k, (e check_fa3276c16b72_6).category = some k ∧
      k ∉ check_fa3276c16b72_6.named := other_level_iff check_fa3276c16b72_6 e
example : tests check_fa3276c16b72_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第十二条（节选）　市、县（市）区人民政府应当鼓励和引导高新技术企业建立符合国际规范的管理制度，生产符合国际标准的高新技术产品，参与国际市场竞争，推进高新技术产业的国际化。
层级履行核对
-/
def check_fa3276c16b72_12 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和引导高新技术企业建立符合国际规范的管理制度，生产符合国际标准的高新技术产品，参与国际市场竞争，推进高新技术产业的国际化"⟩
theorem rule_fa3276c16b72_12 (e : Evidence) :
    review check_fa3276c16b72_12 e = .differentLevel ↔
    (e check_fa3276c16b72_12).area = .yes ∧ ∃ k, (e check_fa3276c16b72_12).category = some k ∧
      k ∉ check_fa3276c16b72_12.named := other_level_iff check_fa3276c16b72_12 e
example : tests check_fa3276c16b72_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第三十九条（节选）　市、县（市）区人民政府应当将组织或者个人获得的专利等自主知识产权方面的业绩，作为科学技术奖励、科学技术立项、科学技术成果评定以及科学技术人员职称评定的重要条件。
层级履行核对
-/
def check_fa3276c16b72_39 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将组织或者个人获得的专利等自主知识产权方面的业绩，作为科学技术奖励、科学技术立项、科学技术成果评定以及科学技术人员职称评定的重要条件"⟩
theorem rule_fa3276c16b72_39 (e : Evidence) :
    review check_fa3276c16b72_39 e = .differentLevel ↔
    (e check_fa3276c16b72_39).area = .yes ∧ ∃ k, (e check_fa3276c16b72_39).category = some k ∧
      k ∉ check_fa3276c16b72_39.named := other_level_iff check_fa3276c16b72_39 e
example : tests check_fa3276c16b72_39 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十二条（节选）　市、县（市）区人民政府应当通过多种途径增加对科学技术进步的资金投入，建立以政府投入为引导，以企业投入、市场融资、外资引进等多渠道社会投入为主体的科学技术经费投入体制。
层级履行核对
-/
def check_fa3276c16b72_42 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过多种途径增加对科学技术进步的资金投入，建立以政府投入为引导，以企业投入、市场融资、外资引进等多渠道社会投入为主体的科学技术经费投入体制"⟩
theorem rule_fa3276c16b72_42 (e : Evidence) :
    review check_fa3276c16b72_42 e = .differentLevel ↔
    (e check_fa3276c16b72_42).area = .yes ∧ ∃ k, (e check_fa3276c16b72_42).category = some k ∧
      k ∉ check_fa3276c16b72_42.named := other_level_iff check_fa3276c16b72_42 e
example : tests check_fa3276c16b72_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《鞍山市节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280752464923
原文节选
第二十四条（节选）　市、县人民政府应当根据当地水资源状况和经济发展水平，按照补偿成本、合理收益、优质优价、公平负担的原则，建立激励节约用水的水价机制，实行分类定价、阶梯式水价。
层级履行核对
-/
def check_28f13bc2917b_24 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "根据当地水资源状况和经济发展水平，按照补偿成本、合理收益、优质优价、公平负担的原则，建立激励节约用水的水价机制，实行分类定价、阶梯式水价"⟩
theorem rule_28f13bc2917b_24 (e : Evidence) :
    review check_28f13bc2917b_24 e = .differentLevel ↔
    (e check_28f13bc2917b_24).area = .yes ∧ ∃ k, (e check_28f13bc2917b_24).category = some k ∧
      k ∉ check_28f13bc2917b_24.named := other_level_iff check_28f13bc2917b_24 e
example : tests check_28f13bc2917b_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement

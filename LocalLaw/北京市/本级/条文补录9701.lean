import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十六条（节选）　对本市财政资金支持的科技项目，政府有关行政管理部门应当与示范区内承担项目的高等院校、科研院所、企业等组织就项目形成的科技成果约定知识产权目标和实施转化期限，在项目验收时对知识产权目标完成情况进行考核评价。
应为事项正反记录核对
-/
def check_735b9808b856_26 : Rule :=
  ⟨"对本市财政资金支持的科技项目，政府有关行政管理部门", .duty, "与示范区内承担项目的高等院校、科研院所、企业等组织就项目形成的科技成果约定知识产权目标和实施转化期限，在项目验收时对知识产权目标完成情况进行考核评价"⟩
theorem rule_735b9808b856_26 (e : Evidence) :
    (review check_735b9808b856_26 e = present check_735b9808b856_26.mode ↔ eligible check_735b9808b856_26 e ∧
      e.confirms check_735b9808b856_26.conduct = .yes ∧ e.refutes check_735b9808b856_26.conduct = .no) ∧
    (review check_735b9808b856_26 e = absent check_735b9808b856_26.mode ↔ eligible check_735b9808b856_26 e ∧
      e.confirms check_735b9808b856_26.conduct = .no ∧ e.refutes check_735b9808b856_26.conduct = .yes) ∧
    (review check_735b9808b856_26 e = .conflict ↔ eligible check_735b9808b856_26 e ∧
      e.confirms check_735b9808b856_26.conduct = .yes ∧ e.refutes check_735b9808b856_26.conduct = .yes) :=
  outcomes check_735b9808b856_26 e
example : tests check_735b9808b856_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第二十六条（节选）　北京历史文化名城保护规划应当包括保护范围、总体目标、保护内容、保护要求、保障措施等。
应为事项正反记录核对
-/
def check_dfbd274d6aa0_26 : Rule :=
  ⟨"北京历史文化名城保护规划", .duty, "包括保护范围、总体目标、保护内容、保护要求、保障措施等"⟩
theorem rule_dfbd274d6aa0_26 (e : Evidence) :
    (review check_dfbd274d6aa0_26 e = present check_dfbd274d6aa0_26.mode ↔ eligible check_dfbd274d6aa0_26 e ∧
      e.confirms check_dfbd274d6aa0_26.conduct = .yes ∧ e.refutes check_dfbd274d6aa0_26.conduct = .no) ∧
    (review check_dfbd274d6aa0_26 e = absent check_dfbd274d6aa0_26.mode ↔ eligible check_dfbd274d6aa0_26 e ∧
      e.confirms check_dfbd274d6aa0_26.conduct = .no ∧ e.refutes check_dfbd274d6aa0_26.conduct = .yes) ∧
    (review check_dfbd274d6aa0_26 e = .conflict ↔ eligible check_dfbd274d6aa0_26 e ∧
      e.confirms check_dfbd274d6aa0_26.conduct = .yes ∧ e.refutes check_dfbd274d6aa0_26.conduct = .yes) :=
  outcomes check_dfbd274d6aa0_26 e
example : tests check_dfbd274d6aa0_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第十八条（节选）　在仲裁程序开始前，为了保障仲裁程序开展、争议事实查明或者裁决执行，当事人可以依法向人民法院申请采取财产保全、证据保全、行为保全等措施。
可选事项正反记录核对
-/
def check_fa5052356a3c_18 : Rule :=
  ⟨"在仲裁程序开始前，为了保障仲裁程序开展、争议事实查明或者裁决执行，当事人", .choice, "依法向人民法院申请采取财产保全、证据保全、行为保全等措施"⟩
theorem rule_fa5052356a3c_18 (e : Evidence) :
    (review check_fa5052356a3c_18 e = present check_fa5052356a3c_18.mode ↔ eligible check_fa5052356a3c_18 e ∧
      e.confirms check_fa5052356a3c_18.conduct = .yes ∧ e.refutes check_fa5052356a3c_18.conduct = .no) ∧
    (review check_fa5052356a3c_18 e = absent check_fa5052356a3c_18.mode ↔ eligible check_fa5052356a3c_18 e ∧
      e.confirms check_fa5052356a3c_18.conduct = .no ∧ e.refutes check_fa5052356a3c_18.conduct = .yes) ∧
    (review check_fa5052356a3c_18 e = .conflict ↔ eligible check_fa5052356a3c_18 e ∧
      e.confirms check_fa5052356a3c_18.conduct = .yes ∧ e.refutes check_fa5052356a3c_18.conduct = .yes) :=
  outcomes check_fa5052356a3c_18 e
example : tests check_fa5052356a3c_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二条（节选）　北京国际科技创新中心建设应当坚持党的领导，坚持创新在现代化建设全局中的核心地位，坚持服务科教兴国战略、人才强国战略、创新驱动发展战略，服从国家重大战略需要，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康。
应为事项正反记录核对
-/
def check_a06ed38236a5_2 : Rule :=
  ⟨"北京国际科技创新中心建设", .duty, "坚持党的领导，坚持创新在现代化建设全局中的核心地位，坚持服务科教兴国战略、人才强国战略、创新驱动发展战略，服从国家重大战略需要，坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康"⟩
theorem rule_a06ed38236a5_2 (e : Evidence) :
    (review check_a06ed38236a5_2 e = present check_a06ed38236a5_2.mode ↔ eligible check_a06ed38236a5_2 e ∧
      e.confirms check_a06ed38236a5_2.conduct = .yes ∧ e.refutes check_a06ed38236a5_2.conduct = .no) ∧
    (review check_a06ed38236a5_2 e = absent check_a06ed38236a5_2.mode ↔ eligible check_a06ed38236a5_2 e ∧
      e.confirms check_a06ed38236a5_2.conduct = .no ∧ e.refutes check_a06ed38236a5_2.conduct = .yes) ∧
    (review check_a06ed38236a5_2 e = .conflict ↔ eligible check_a06ed38236a5_2 e ∧
      e.confirms check_a06ed38236a5_2.conduct = .yes ∧ e.refutes check_a06ed38236a5_2.conduct = .yes) :=
  outcomes check_a06ed38236a5_2 e
example : tests check_a06ed38236a5_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第三条（节选）　继续教育应当坚持为社会主义现代化建设服务，面向国内外科学技术发展新水平，与专业技术工作需要相结合，促进科学技术进步与经济和社会发展。
应为事项正反记录核对
-/
def check_fb856ee4d24c_3 : Rule :=
  ⟨"继续教育", .duty, "坚持为社会主义现代化建设服务，面向国内外科学技术发展新水平，与专业技术工作需要相结合，促进科学技术进步与经济和社会发展"⟩
theorem rule_fb856ee4d24c_3 (e : Evidence) :
    (review check_fb856ee4d24c_3 e = present check_fb856ee4d24c_3.mode ↔ eligible check_fb856ee4d24c_3 e ∧
      e.confirms check_fb856ee4d24c_3.conduct = .yes ∧ e.refutes check_fb856ee4d24c_3.conduct = .no) ∧
    (review check_fb856ee4d24c_3 e = absent check_fb856ee4d24c_3.mode ↔ eligible check_fb856ee4d24c_3 e ∧
      e.confirms check_fb856ee4d24c_3.conduct = .no ∧ e.refutes check_fb856ee4d24c_3.conduct = .yes) ∧
    (review check_fb856ee4d24c_3 e = .conflict ↔ eligible check_fb856ee4d24c_3 e ∧
      e.confirms check_fb856ee4d24c_3.conduct = .yes ∧ e.refutes check_fb856ee4d24c_3.conduct = .yes) :=
  outcomes check_fb856ee4d24c_3 e
example : tests check_fb856ee4d24c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市专业技术人员继续教育规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f50832d77
原文节选
第十三条（节选）　从事继续教育的教学人员应当由具有与教学内容相适应的理论水平、实践经验的高、中级专业技术人员担任。
应为事项正反记录核对
-/
def check_fb856ee4d24c_13 : Rule :=
  ⟨"从事继续教育的教学人员", .duty, "由具有与教学内容相适应的理论水平、实践经验的高、中级专业技术人员担任"⟩
theorem rule_fb856ee4d24c_13 (e : Evidence) :
    (review check_fb856ee4d24c_13 e = present check_fb856ee4d24c_13.mode ↔ eligible check_fb856ee4d24c_13 e ∧
      e.confirms check_fb856ee4d24c_13.conduct = .yes ∧ e.refutes check_fb856ee4d24c_13.conduct = .no) ∧
    (review check_fb856ee4d24c_13 e = absent check_fb856ee4d24c_13.mode ↔ eligible check_fb856ee4d24c_13 e ∧
      e.confirms check_fb856ee4d24c_13.conduct = .no ∧ e.refutes check_fb856ee4d24c_13.conduct = .yes) ∧
    (review check_fb856ee4d24c_13 e = .conflict ↔ eligible check_fb856ee4d24c_13 e ∧
      e.confirms check_fb856ee4d24c_13.conduct = .yes ∧ e.refutes check_fb856ee4d24c_13.conduct = .yes) :=
  outcomes check_fb856ee4d24c_13 e
example : tests check_fb856ee4d24c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十九条（节选）　专利奖资金应当用于奖励发明人、设计人以及对专利的实施、转让、许可做出实质贡献的专利管理、技术转移人员。
应为事项正反记录核对
-/
def check_a8bf81800eda_29 : Rule :=
  ⟨"专利奖资金", .duty, "用于奖励发明人、设计人以及对专利的实施、转让、许可做出实质贡献的专利管理、技术转移人员"⟩
theorem rule_a8bf81800eda_29 (e : Evidence) :
    (review check_a8bf81800eda_29 e = present check_a8bf81800eda_29.mode ↔ eligible check_a8bf81800eda_29 e ∧
      e.confirms check_a8bf81800eda_29.conduct = .yes ∧ e.refutes check_a8bf81800eda_29.conduct = .no) ∧
    (review check_a8bf81800eda_29 e = absent check_a8bf81800eda_29.mode ↔ eligible check_a8bf81800eda_29 e ∧
      e.confirms check_a8bf81800eda_29.conduct = .no ∧ e.refutes check_a8bf81800eda_29.conduct = .yes) ∧
    (review check_a8bf81800eda_29 e = .conflict ↔ eligible check_a8bf81800eda_29 e ∧
      e.confirms check_a8bf81800eda_29.conduct = .yes ∧ e.refutes check_a8bf81800eda_29.conduct = .yes) :=
  outcomes check_a8bf81800eda_29 e
example : tests check_a8bf81800eda_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第四十四条（节选）　乡、民族乡、镇人民代表大会代表应当学习贯彻中国共产党的理论和路线、方针、政策，熟悉宪法和人民代表大会制度，掌握履职所需的法律知识和其他专业知识，了解本区域基本情况，积极参加本级人民代表大会主席团和上级人民代表大会常务委员会组织的履职学习培训。
应为事项正反记录核对
-/
def check_e99c62bae113_44 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", .duty, "学习贯彻中国共产党的理论和路线、方针、政策，熟悉宪法和人民代表大会制度，掌握履职所需的法律知识和其他专业知识，了解本区域基本情况，积极参加本级人民代表大会主席团和上级人民代表大会常务委员会组织的履职学习培训"⟩
theorem rule_e99c62bae113_44 (e : Evidence) :
    (review check_e99c62bae113_44 e = present check_e99c62bae113_44.mode ↔ eligible check_e99c62bae113_44 e ∧
      e.confirms check_e99c62bae113_44.conduct = .yes ∧ e.refutes check_e99c62bae113_44.conduct = .no) ∧
    (review check_e99c62bae113_44 e = absent check_e99c62bae113_44.mode ↔ eligible check_e99c62bae113_44 e ∧
      e.confirms check_e99c62bae113_44.conduct = .no ∧ e.refutes check_e99c62bae113_44.conduct = .yes) ∧
    (review check_e99c62bae113_44 e = .conflict ↔ eligible check_e99c62bae113_44 e ∧
      e.confirms check_e99c62bae113_44.conduct = .yes ∧ e.refutes check_e99c62bae113_44.conduct = .yes) :=
  outcomes check_e99c62bae113_44 e
example : tests check_e99c62bae113_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四条（节选）　本市乡村振兴促进工作应当立足首都城市战略定位，坚持大城市带动大京郊、大京郊服务大城市，促进城乡融合发展，发挥乡村在保护利用农业资源、供给重要农产品、构建首都生态屏障、传承京韵农味乡村文化等方面的特有功能，实现农业高质高效、乡村宜居宜业、农民富裕富足。
应为事项正反记录核对
-/
def check_9233738b5baf_4 : Rule :=
  ⟨"本市乡村振兴促进工作", .duty, "立足首都城市战略定位，坚持大城市带动大京郊、大京郊服务大城市，促进城乡融合发展，发挥乡村在保护利用农业资源、供给重要农产品、构建首都生态屏障、传承京韵农味乡村文化等方面的特有功能，实现农业高质高效、乡村宜居宜业、农民富裕富足"⟩
theorem rule_9233738b5baf_4 (e : Evidence) :
    (review check_9233738b5baf_4 e = present check_9233738b5baf_4.mode ↔ eligible check_9233738b5baf_4 e ∧
      e.confirms check_9233738b5baf_4.conduct = .yes ∧ e.refutes check_9233738b5baf_4.conduct = .no) ∧
    (review check_9233738b5baf_4 e = absent check_9233738b5baf_4.mode ↔ eligible check_9233738b5baf_4 e ∧
      e.confirms check_9233738b5baf_4.conduct = .no ∧ e.refutes check_9233738b5baf_4.conduct = .yes) ∧
    (review check_9233738b5baf_4 e = .conflict ↔ eligible check_9233738b5baf_4 e ∧
      e.confirms check_9233738b5baf_4.conduct = .yes ∧ e.refutes check_9233738b5baf_4.conduct = .yes) :=
  outcomes check_9233738b5baf_4 e
example : tests check_9233738b5baf_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十二条（节选）　有关机关、组织及其承办单位应当主动与代表沟通联系，说明有关工作情况，并做好记录。
应为事项正反记录核对
-/
def check_c744bcdb48a6_22 : Rule :=
  ⟨"有关机关、组织及其承办单位", .duty, "主动与代表沟通联系，说明有关工作情况，并做好记录"⟩
theorem rule_c744bcdb48a6_22 (e : Evidence) :
    (review check_c744bcdb48a6_22 e = present check_c744bcdb48a6_22.mode ↔ eligible check_c744bcdb48a6_22 e ∧
      e.confirms check_c744bcdb48a6_22.conduct = .yes ∧ e.refutes check_c744bcdb48a6_22.conduct = .no) ∧
    (review check_c744bcdb48a6_22 e = absent check_c744bcdb48a6_22.mode ↔ eligible check_c744bcdb48a6_22 e ∧
      e.confirms check_c744bcdb48a6_22.conduct = .no ∧ e.refutes check_c744bcdb48a6_22.conduct = .yes) ∧
    (review check_c744bcdb48a6_22 e = .conflict ↔ eligible check_c744bcdb48a6_22 e ∧
      e.confirms check_c744bcdb48a6_22.conduct = .yes ∧ e.refutes check_c744bcdb48a6_22.conduct = .yes) :=
  outcomes check_c744bcdb48a6_22 e
example : tests check_c744bcdb48a6_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第三十三条（节选）　常务委员会会议审议议案或者报告的时候，市人民政府或者其有关部门、市监察委员会、市高级人民法院、市人民检察院应当派有关负责人到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_69b9fa6a7fff_33 : Rule :=
  ⟨"常务委员会会议审议议案或者报告的时候，市人民政府或者其有关部门、市监察委员会、市高级人民法院、市人民检察院", .duty, "派有关负责人到会，听取意见，回答询问"⟩
theorem rule_69b9fa6a7fff_33 (e : Evidence) :
    (review check_69b9fa6a7fff_33 e = present check_69b9fa6a7fff_33.mode ↔ eligible check_69b9fa6a7fff_33 e ∧
      e.confirms check_69b9fa6a7fff_33.conduct = .yes ∧ e.refutes check_69b9fa6a7fff_33.conduct = .no) ∧
    (review check_69b9fa6a7fff_33 e = absent check_69b9fa6a7fff_33.mode ↔ eligible check_69b9fa6a7fff_33 e ∧
      e.confirms check_69b9fa6a7fff_33.conduct = .no ∧ e.refutes check_69b9fa6a7fff_33.conduct = .yes) ∧
    (review check_69b9fa6a7fff_33 e = .conflict ↔ eligible check_69b9fa6a7fff_33 e ∧
      e.confirms check_69b9fa6a7fff_33.conduct = .yes ∧ e.refutes check_69b9fa6a7fff_33.conduct = .yes) :=
  outcomes check_69b9fa6a7fff_33 e
example : tests check_69b9fa6a7fff_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第四十七条（节选）　财政经济委员会应当向常务委员会会议作发展规划、计划、预算调整方案的审查结果报告，供审议时参考。
应为事项正反记录核对
-/
def check_c1a93b6a9d2c_47 : Rule :=
  ⟨"财政经济委员会", .duty, "向常务委员会会议作发展规划、计划、预算调整方案的审查结果报告，供审议时参考"⟩
theorem rule_c1a93b6a9d2c_47 (e : Evidence) :
    (review check_c1a93b6a9d2c_47 e = present check_c1a93b6a9d2c_47.mode ↔ eligible check_c1a93b6a9d2c_47 e ∧
      e.confirms check_c1a93b6a9d2c_47.conduct = .yes ∧ e.refutes check_c1a93b6a9d2c_47.conduct = .no) ∧
    (review check_c1a93b6a9d2c_47 e = absent check_c1a93b6a9d2c_47.mode ↔ eligible check_c1a93b6a9d2c_47 e ∧
      e.confirms check_c1a93b6a9d2c_47.conduct = .no ∧ e.refutes check_c1a93b6a9d2c_47.conduct = .yes) ∧
    (review check_c1a93b6a9d2c_47 e = .conflict ↔ eligible check_c1a93b6a9d2c_47 e ∧
      e.confirms check_c1a93b6a9d2c_47.conduct = .yes ∧ e.refutes check_c1a93b6a9d2c_47.conduct = .yes) :=
  outcomes check_c1a93b6a9d2c_47 e
example : tests check_c1a93b6a9d2c_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三条（节选）　经营主体应当遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_00d0640f5c72_3 : Rule :=
  ⟨"经营主体", .duty, "遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、环境保护、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_00d0640f5c72_3 (e : Evidence) :
    (review check_00d0640f5c72_3 e = present check_00d0640f5c72_3.mode ↔ eligible check_00d0640f5c72_3 e ∧
      e.confirms check_00d0640f5c72_3.conduct = .yes ∧ e.refutes check_00d0640f5c72_3.conduct = .no) ∧
    (review check_00d0640f5c72_3 e = absent check_00d0640f5c72_3.mode ↔ eligible check_00d0640f5c72_3 e ∧
      e.confirms check_00d0640f5c72_3.conduct = .no ∧ e.refutes check_00d0640f5c72_3.conduct = .yes) ∧
    (review check_00d0640f5c72_3 e = .conflict ↔ eligible check_00d0640f5c72_3 e ∧
      e.confirms check_00d0640f5c72_3.conduct = .yes ∧ e.refutes check_00d0640f5c72_3.conduct = .yes) :=
  outcomes check_00d0640f5c72_3 e
example : tests check_00d0640f5c72_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十九条（节选）　动产担保双方当事人可以约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产。
可选事项正反记录核对
-/
def check_00d0640f5c72_19 : Rule :=
  ⟨"动产担保双方当事人", .choice, "约定担保权益涵盖担保物本身及其将来产生的产品、收益、替代品等资产"⟩
theorem rule_00d0640f5c72_19 (e : Evidence) :
    (review check_00d0640f5c72_19 e = present check_00d0640f5c72_19.mode ↔ eligible check_00d0640f5c72_19 e ∧
      e.confirms check_00d0640f5c72_19.conduct = .yes ∧ e.refutes check_00d0640f5c72_19.conduct = .no) ∧
    (review check_00d0640f5c72_19 e = absent check_00d0640f5c72_19.mode ↔ eligible check_00d0640f5c72_19 e ∧
      e.confirms check_00d0640f5c72_19.conduct = .no ∧ e.refutes check_00d0640f5c72_19.conduct = .yes) ∧
    (review check_00d0640f5c72_19 e = .conflict ↔ eligible check_00d0640f5c72_19 e ∧
      e.confirms check_00d0640f5c72_19.conduct = .yes ∧ e.refutes check_00d0640f5c72_19.conduct = .yes) :=
  outcomes check_00d0640f5c72_19 e
example : tests check_00d0640f5c72_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十四条（节选）　本市在民用和低风险工业建筑工程领域推行建筑师负责制，注册建筑师为核心的设计团队、注册建筑师所属的设计企业可以为建筑工程提供全周期设计、咨询、管理等服务。
可选事项正反记录核对
-/
def check_00d0640f5c72_44 : Rule :=
  ⟨"本市在民用和低风险工业建筑工程领域推行建筑师负责制，注册建筑师为核心的设计团队、注册建筑师所属的设计企业", .choice, "为建筑工程提供全周期设计、咨询、管理等服务"⟩
theorem rule_00d0640f5c72_44 (e : Evidence) :
    (review check_00d0640f5c72_44 e = present check_00d0640f5c72_44.mode ↔ eligible check_00d0640f5c72_44 e ∧
      e.confirms check_00d0640f5c72_44.conduct = .yes ∧ e.refutes check_00d0640f5c72_44.conduct = .no) ∧
    (review check_00d0640f5c72_44 e = absent check_00d0640f5c72_44.mode ↔ eligible check_00d0640f5c72_44 e ∧
      e.confirms check_00d0640f5c72_44.conduct = .no ∧ e.refutes check_00d0640f5c72_44.conduct = .yes) ∧
    (review check_00d0640f5c72_44 e = .conflict ↔ eligible check_00d0640f5c72_44 e ∧
      e.confirms check_00d0640f5c72_44.conduct = .yes ∧ e.refutes check_00d0640f5c72_44.conduct = .yes) :=
  outcomes check_00d0640f5c72_44 e
example : tests check_00d0640f5c72_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十一条（节选）　经营主体可以通过国家有关信用平台网站等网上或者现场渠道获取专用信用报告。
可选事项正反记录核对
-/
def check_00d0640f5c72_61 : Rule :=
  ⟨"经营主体", .choice, "通过国家有关信用平台网站等网上或者现场渠道获取专用信用报告"⟩
theorem rule_00d0640f5c72_61 (e : Evidence) :
    (review check_00d0640f5c72_61 e = present check_00d0640f5c72_61.mode ↔ eligible check_00d0640f5c72_61 e ∧
      e.confirms check_00d0640f5c72_61.conduct = .yes ∧ e.refutes check_00d0640f5c72_61.conduct = .no) ∧
    (review check_00d0640f5c72_61 e = absent check_00d0640f5c72_61.mode ↔ eligible check_00d0640f5c72_61 e ∧
      e.confirms check_00d0640f5c72_61.conduct = .no ∧ e.refutes check_00d0640f5c72_61.conduct = .yes) ∧
    (review check_00d0640f5c72_61 e = .conflict ↔ eligible check_00d0640f5c72_61 e ∧
      e.confirms check_00d0640f5c72_61.conduct = .yes ∧ e.refutes check_00d0640f5c72_61.conduct = .yes) :=
  outcomes check_00d0640f5c72_61 e
example : tests check_00d0640f5c72_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第十七条（节选）　政府设立的研发机构、高等院校可以将其持有的科技成果转移到本单位设立的科技成果转化机构实施转化。
可选事项正反记录核对
-/
def check_832c2986d018_17 : Rule :=
  ⟨"政府设立的研发机构、高等院校", .choice, "将其持有的科技成果转移到本单位设立的科技成果转化机构实施转化"⟩
theorem rule_832c2986d018_17 (e : Evidence) :
    (review check_832c2986d018_17 e = present check_832c2986d018_17.mode ↔ eligible check_832c2986d018_17 e ∧
      e.confirms check_832c2986d018_17.conduct = .yes ∧ e.refutes check_832c2986d018_17.conduct = .no) ∧
    (review check_832c2986d018_17 e = absent check_832c2986d018_17.mode ↔ eligible check_832c2986d018_17 e ∧
      e.confirms check_832c2986d018_17.conduct = .no ∧ e.refutes check_832c2986d018_17.conduct = .yes) ∧
    (review check_832c2986d018_17 e = .conflict ↔ eligible check_832c2986d018_17 e ∧
      e.confirms check_832c2986d018_17.conduct = .yes ∧ e.refutes check_832c2986d018_17.conduct = .yes) :=
  outcomes check_832c2986d018_17 e
example : tests check_832c2986d018_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第十二条（节选）　本市社会团体、企业事业单位应当兼顾单位利益、职工利益和社会公共利益，主动排查、妥善处理本单位导致信访事项的矛盾和纠纷，积极协助国家机关做好涉及本单位的信访工作，共同维护社会稳定。
应为事项正反记录核对
-/
def check_dc11849470fc_12 : Rule :=
  ⟨"本市社会团体、企业事业单位", .duty, "兼顾单位利益、职工利益和社会公共利益，主动排查、妥善处理本单位导致信访事项的矛盾和纠纷，积极协助国家机关做好涉及本单位的信访工作，共同维护社会稳定"⟩
theorem rule_dc11849470fc_12 (e : Evidence) :
    (review check_dc11849470fc_12 e = present check_dc11849470fc_12.mode ↔ eligible check_dc11849470fc_12 e ∧
      e.confirms check_dc11849470fc_12.conduct = .yes ∧ e.refutes check_dc11849470fc_12.conduct = .no) ∧
    (review check_dc11849470fc_12 e = absent check_dc11849470fc_12.mode ↔ eligible check_dc11849470fc_12 e ∧
      e.confirms check_dc11849470fc_12.conduct = .no ∧ e.refutes check_dc11849470fc_12.conduct = .yes) ∧
    (review check_dc11849470fc_12 e = .conflict ↔ eligible check_dc11849470fc_12 e ∧
      e.confirms check_dc11849470fc_12.conduct = .yes ∧ e.refutes check_dc11849470fc_12.conduct = .yes) :=
  outcomes check_dc11849470fc_12 e
example : tests check_dc11849470fc_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十二条（节选）　历史名园内文物建筑的维护、修缮等工作应当按照国家和本市有关文物保护的法律、法规进行。
应为事项正反记录核对
-/
def check_ddf273c16e37_32 : Rule :=
  ⟨"历史名园内文物建筑的维护、修缮等工作", .duty, "按照国家和本市有关文物保护的法律、法规进行"⟩
theorem rule_ddf273c16e37_32 (e : Evidence) :
    (review check_ddf273c16e37_32 e = present check_ddf273c16e37_32.mode ↔ eligible check_ddf273c16e37_32 e ∧
      e.confirms check_ddf273c16e37_32.conduct = .yes ∧ e.refutes check_ddf273c16e37_32.conduct = .no) ∧
    (review check_ddf273c16e37_32 e = absent check_ddf273c16e37_32.mode ↔ eligible check_ddf273c16e37_32 e ∧
      e.confirms check_ddf273c16e37_32.conduct = .no ∧ e.refutes check_ddf273c16e37_32.conduct = .yes) ∧
    (review check_ddf273c16e37_32 e = .conflict ↔ eligible check_ddf273c16e37_32 e ∧
      e.confirms check_ddf273c16e37_32.conduct = .yes ∧ e.refutes check_ddf273c16e37_32.conduct = .yes) :=
  outcomes check_ddf273c16e37_32 e
example : tests check_ddf273c16e37_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十九条（节选）　过往车辆和行人对公路养护车辆和人员应当注意避让。
应为事项正反记录核对
-/
def check_45c91a7b44e6_19 : Rule :=
  ⟨"过往车辆和行人对公路养护车辆和人员", .duty, "注意避让"⟩
theorem rule_45c91a7b44e6_19 (e : Evidence) :
    (review check_45c91a7b44e6_19 e = present check_45c91a7b44e6_19.mode ↔ eligible check_45c91a7b44e6_19 e ∧
      e.confirms check_45c91a7b44e6_19.conduct = .yes ∧ e.refutes check_45c91a7b44e6_19.conduct = .no) ∧
    (review check_45c91a7b44e6_19 e = absent check_45c91a7b44e6_19.mode ↔ eligible check_45c91a7b44e6_19 e ∧
      e.confirms check_45c91a7b44e6_19.conduct = .no ∧ e.refutes check_45c91a7b44e6_19.conduct = .yes) ∧
    (review check_45c91a7b44e6_19 e = .conflict ↔ eligible check_45c91a7b44e6_19 e ∧
      e.confirms check_45c91a7b44e6_19.conduct = .yes ∧ e.refutes check_45c91a7b44e6_19.conduct = .yes) :=
  outcomes check_45c91a7b44e6_19 e
example : tests check_45c91a7b44e6_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第三十二条（节选）　负有养犬管理职责的行政部门和城市管理综合执法组织及其工作人员，应当实行执法责任制，依照法定程序积极履行管理职责，文明执法。
应为事项正反记录核对
-/
def check_c6ae6edc5ea8_32 : Rule :=
  ⟨"负有养犬管理职责的行政部门和城市管理综合执法组织及其工作人员，", .duty, "实行执法责任制，依照法定程序积极履行管理职责，文明执法"⟩
theorem rule_c6ae6edc5ea8_32 (e : Evidence) :
    (review check_c6ae6edc5ea8_32 e = present check_c6ae6edc5ea8_32.mode ↔ eligible check_c6ae6edc5ea8_32 e ∧
      e.confirms check_c6ae6edc5ea8_32.conduct = .yes ∧ e.refutes check_c6ae6edc5ea8_32.conduct = .no) ∧
    (review check_c6ae6edc5ea8_32 e = absent check_c6ae6edc5ea8_32.mode ↔ eligible check_c6ae6edc5ea8_32 e ∧
      e.confirms check_c6ae6edc5ea8_32.conduct = .no ∧ e.refutes check_c6ae6edc5ea8_32.conduct = .yes) ∧
    (review check_c6ae6edc5ea8_32 e = .conflict ↔ eligible check_c6ae6edc5ea8_32 e ∧
      e.confirms check_c6ae6edc5ea8_32.conduct = .yes ∧ e.refutes check_c6ae6edc5ea8_32.conduct = .yes) :=
  outcomes check_c6ae6edc5ea8_32 e
example : tests check_c6ae6edc5ea8_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第六十条（节选）　市、区人民政府应当制定并动态调整监管责任清单。
应为事项正反记录核对
-/
def check_a5d1e412c3da_60 : Rule :=
  ⟨"市、区人民政府", .duty, "制定并动态调整监管责任清单"⟩
theorem rule_a5d1e412c3da_60 (e : Evidence) :
    (review check_a5d1e412c3da_60 e = present check_a5d1e412c3da_60.mode ↔ eligible check_a5d1e412c3da_60 e ∧
      e.confirms check_a5d1e412c3da_60.conduct = .yes ∧ e.refutes check_a5d1e412c3da_60.conduct = .no) ∧
    (review check_a5d1e412c3da_60 e = absent check_a5d1e412c3da_60.mode ↔ eligible check_a5d1e412c3da_60 e ∧
      e.confirms check_a5d1e412c3da_60.conduct = .no ∧ e.refutes check_a5d1e412c3da_60.conduct = .yes) ∧
    (review check_a5d1e412c3da_60 e = .conflict ↔ eligible check_a5d1e412c3da_60 e ∧
      e.confirms check_a5d1e412c3da_60.conduct = .yes ∧ e.refutes check_a5d1e412c3da_60.conduct = .yes) :=
  outcomes check_a5d1e412c3da_60 e
example : tests check_a5d1e412c3da_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十五条（节选）　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出。
可选事项正反记录核对
-/
def check_8d2ac0144783_25 : Rule :=
  ⟨"向市人民代表大会提出的法规案，在市人民代表大会闭会期间，", .choice, "先向常务委员会提出"⟩
theorem rule_8d2ac0144783_25 (e : Evidence) :
    (review check_8d2ac0144783_25 e = present check_8d2ac0144783_25.mode ↔ eligible check_8d2ac0144783_25 e ∧
      e.confirms check_8d2ac0144783_25.conduct = .yes ∧ e.refutes check_8d2ac0144783_25.conduct = .no) ∧
    (review check_8d2ac0144783_25 e = absent check_8d2ac0144783_25.mode ↔ eligible check_8d2ac0144783_25 e ∧
      e.confirms check_8d2ac0144783_25.conduct = .no ∧ e.refutes check_8d2ac0144783_25.conduct = .yes) ∧
    (review check_8d2ac0144783_25 e = .conflict ↔ eligible check_8d2ac0144783_25 e ∧
      e.confirms check_8d2ac0144783_25.conduct = .yes ∧ e.refutes check_8d2ac0144783_25.conduct = .yes) :=
  outcomes check_8d2ac0144783_25 e
example : tests check_8d2ac0144783_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十五条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_8d2ac0144783_65 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_8d2ac0144783_65 (e : Evidence) :
    (review check_8d2ac0144783_65 e = present check_8d2ac0144783_65.mode ↔ eligible check_8d2ac0144783_65 e ∧
      e.confirms check_8d2ac0144783_65.conduct = .yes ∧ e.refutes check_8d2ac0144783_65.conduct = .no) ∧
    (review check_8d2ac0144783_65 e = absent check_8d2ac0144783_65.mode ↔ eligible check_8d2ac0144783_65 e ∧
      e.confirms check_8d2ac0144783_65.conduct = .no ∧ e.refutes check_8d2ac0144783_65.conduct = .yes) ∧
    (review check_8d2ac0144783_65 e = .conflict ↔ eligible check_8d2ac0144783_65 e ∧
      e.confirms check_8d2ac0144783_65.conduct = .yes ∧ e.refutes check_8d2ac0144783_65.conduct = .yes) :=
  outcomes check_8d2ac0144783_65 e
example : tests check_8d2ac0144783_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第五十五条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_ca5e1d356da0_55 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_ca5e1d356da0_55 (e : Evidence) :
    (review check_ca5e1d356da0_55 e = present check_ca5e1d356da0_55.mode ↔ eligible check_ca5e1d356da0_55 e ∧
      e.confirms check_ca5e1d356da0_55.conduct = .yes ∧ e.refutes check_ca5e1d356da0_55.conduct = .no) ∧
    (review check_ca5e1d356da0_55 e = absent check_ca5e1d356da0_55.mode ↔ eligible check_ca5e1d356da0_55 e ∧
      e.confirms check_ca5e1d356da0_55.conduct = .no ∧ e.refutes check_ca5e1d356da0_55.conduct = .yes) ∧
    (review check_ca5e1d356da0_55 e = .conflict ↔ eligible check_ca5e1d356da0_55 e ∧
      e.confirms check_ca5e1d356da0_55.conduct = .yes ∧ e.refutes check_ca5e1d356da0_55.conduct = .yes) :=
  outcomes check_ca5e1d356da0_55 e
example : tests check_ca5e1d356da0_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第十四条（节选）　预付卡设定有效期限、预收金额较大等对消费者有重大利害关系的内容，经营者应当在书面合同中向消费者作出风险提示。
应为事项正反记录核对
-/
def check_490acade2619_14 : Rule :=
  ⟨"预付卡设定有效期限、预收金额较大等对消费者有重大利害关系的内容，经营者", .duty, "在书面合同中向消费者作出风险提示"⟩
theorem rule_490acade2619_14 (e : Evidence) :
    (review check_490acade2619_14 e = present check_490acade2619_14.mode ↔ eligible check_490acade2619_14 e ∧
      e.confirms check_490acade2619_14.conduct = .yes ∧ e.refutes check_490acade2619_14.conduct = .no) ∧
    (review check_490acade2619_14 e = absent check_490acade2619_14.mode ↔ eligible check_490acade2619_14 e ∧
      e.confirms check_490acade2619_14.conduct = .no ∧ e.refutes check_490acade2619_14.conduct = .yes) ∧
    (review check_490acade2619_14 e = .conflict ↔ eligible check_490acade2619_14 e ∧
      e.confirms check_490acade2619_14.conduct = .yes ∧ e.refutes check_490acade2619_14.conduct = .yes) :=
  outcomes check_490acade2619_14 e
example : tests check_490acade2619_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第二十二条（节选）　纳入存管管理的经营者应当在存管银行开立预付卡预收资金专用存管账户，将符合规定要求的预收资金存入专用存管账户并按照规定方式支取。
应为事项正反记录核对
-/
def check_490acade2619_22 : Rule :=
  ⟨"纳入存管管理的经营者", .duty, "在存管银行开立预付卡预收资金专用存管账户，将符合规定要求的预收资金存入专用存管账户并按照规定方式支取"⟩
theorem rule_490acade2619_22 (e : Evidence) :
    (review check_490acade2619_22 e = present check_490acade2619_22.mode ↔ eligible check_490acade2619_22 e ∧
      e.confirms check_490acade2619_22.conduct = .yes ∧ e.refutes check_490acade2619_22.conduct = .no) ∧
    (review check_490acade2619_22 e = absent check_490acade2619_22.mode ↔ eligible check_490acade2619_22 e ∧
      e.confirms check_490acade2619_22.conduct = .no ∧ e.refutes check_490acade2619_22.conduct = .yes) ∧
    (review check_490acade2619_22 e = .conflict ↔ eligible check_490acade2619_22 e ∧
      e.confirms check_490acade2619_22.conduct = .yes ∧ e.refutes check_490acade2619_22.conduct = .yes) :=
  outcomes check_490acade2619_22 e
example : tests check_490acade2619_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee4e64d706bf
原文节选
第九条（节选）　变更古树名木管护责任单位或者个人，应当到园林绿化部门办理管护责任转移手续。
应为事项正反记录核对
-/
def check_f821c3e47422_9 : Rule :=
  ⟨"变更古树名木管护责任单位或者个人，", .duty, "到园林绿化部门办理管护责任转移手续"⟩
theorem rule_f821c3e47422_9 (e : Evidence) :
    (review check_f821c3e47422_9 e = present check_f821c3e47422_9.mode ↔ eligible check_f821c3e47422_9 e ∧
      e.confirms check_f821c3e47422_9.conduct = .yes ∧ e.refutes check_f821c3e47422_9.conduct = .no) ∧
    (review check_f821c3e47422_9 e = absent check_f821c3e47422_9.mode ↔ eligible check_f821c3e47422_9 e ∧
      e.confirms check_f821c3e47422_9.conduct = .no ∧ e.refutes check_f821c3e47422_9.conduct = .yes) ∧
    (review check_f821c3e47422_9 e = .conflict ↔ eligible check_f821c3e47422_9 e ∧
      e.confirms check_f821c3e47422_9.conduct = .yes ∧ e.refutes check_f821c3e47422_9.conduct = .yes) :=
  outcomes check_f821c3e47422_9 e
example : tests check_f821c3e47422_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十一条（节选）　常务委员会认为必要时，可以对专项工作报告作出决议。
可选事项正反记录核对
-/
def check_40a96db71e92_21 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对专项工作报告作出决议"⟩
theorem rule_40a96db71e92_21 (e : Evidence) :
    (review check_40a96db71e92_21 e = present check_40a96db71e92_21.mode ↔ eligible check_40a96db71e92_21 e ∧
      e.confirms check_40a96db71e92_21.conduct = .yes ∧ e.refutes check_40a96db71e92_21.conduct = .no) ∧
    (review check_40a96db71e92_21 e = absent check_40a96db71e92_21.mode ↔ eligible check_40a96db71e92_21 e ∧
      e.confirms check_40a96db71e92_21.conduct = .no ∧ e.refutes check_40a96db71e92_21.conduct = .yes) ∧
    (review check_40a96db71e92_21 e = .conflict ↔ eligible check_40a96db71e92_21 e ∧
      e.confirms check_40a96db71e92_21.conduct = .yes ∧ e.refutes check_40a96db71e92_21.conduct = .yes) :=
  outcomes check_40a96db71e92_21 e
example : tests check_40a96db71e92_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三十二条（节选）　常务委员会认为必要时，可以对审计工作报告、审计查出问题整改情况报告作出决议。
可选事项正反记录核对
-/
def check_40a96db71e92_32 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对审计工作报告、审计查出问题整改情况报告作出决议"⟩
theorem rule_40a96db71e92_32 (e : Evidence) :
    (review check_40a96db71e92_32 e = present check_40a96db71e92_32.mode ↔ eligible check_40a96db71e92_32 e ∧
      e.confirms check_40a96db71e92_32.conduct = .yes ∧ e.refutes check_40a96db71e92_32.conduct = .no) ∧
    (review check_40a96db71e92_32 e = absent check_40a96db71e92_32.mode ↔ eligible check_40a96db71e92_32 e ∧
      e.confirms check_40a96db71e92_32.conduct = .no ∧ e.refutes check_40a96db71e92_32.conduct = .yes) ∧
    (review check_40a96db71e92_32 e = .conflict ↔ eligible check_40a96db71e92_32 e ∧
      e.confirms check_40a96db71e92_32.conduct = .yes ∧ e.refutes check_40a96db71e92_32.conduct = .yes) :=
  outcomes check_40a96db71e92_32 e
example : tests check_40a96db71e92_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第四十四条（节选）　常务委员会认为必要时，可以对执法检查报告作出决议。
可选事项正反记录核对
-/
def check_40a96db71e92_44 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对执法检查报告作出决议"⟩
theorem rule_40a96db71e92_44 (e : Evidence) :
    (review check_40a96db71e92_44 e = present check_40a96db71e92_44.mode ↔ eligible check_40a96db71e92_44 e ∧
      e.confirms check_40a96db71e92_44.conduct = .yes ∧ e.refutes check_40a96db71e92_44.conduct = .no) ∧
    (review check_40a96db71e92_44 e = absent check_40a96db71e92_44.mode ↔ eligible check_40a96db71e92_44 e ∧
      e.confirms check_40a96db71e92_44.conduct = .no ∧ e.refutes check_40a96db71e92_44.conduct = .yes) ∧
    (review check_40a96db71e92_44 e = .conflict ↔ eligible check_40a96db71e92_44 e ∧
      e.confirms check_40a96db71e92_44.conduct = .yes ∧ e.refutes check_40a96db71e92_44.conduct = .yes) :=
  outcomes check_40a96db71e92_44 e
example : tests check_40a96db71e92_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市国际交往语言环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017db81482cd49eb
原文节选
第十七条（节选）　其他公共场所的经营管理者，可以根据对外交往和服务的需要设置、使用外语标识。
可选事项正反记录核对
-/
def check_e7e0c051a5c6_17 : Rule :=
  ⟨"其他公共场所的经营管理者，", .choice, "根据对外交往和服务的需要设置、使用外语标识"⟩
theorem rule_e7e0c051a5c6_17 (e : Evidence) :
    (review check_e7e0c051a5c6_17 e = present check_e7e0c051a5c6_17.mode ↔ eligible check_e7e0c051a5c6_17 e ∧
      e.confirms check_e7e0c051a5c6_17.conduct = .yes ∧ e.refutes check_e7e0c051a5c6_17.conduct = .no) ∧
    (review check_e7e0c051a5c6_17 e = absent check_e7e0c051a5c6_17.mode ↔ eligible check_e7e0c051a5c6_17 e ∧
      e.confirms check_e7e0c051a5c6_17.conduct = .no ∧ e.refutes check_e7e0c051a5c6_17.conduct = .yes) ∧
    (review check_e7e0c051a5c6_17 e = .conflict ↔ eligible check_e7e0c051a5c6_17 e ∧
      e.confirms check_e7e0c051a5c6_17.conduct = .yes ∧ e.refutes check_e7e0c051a5c6_17.conduct = .yes) :=
  outcomes check_e7e0c051a5c6_17 e
example : tests check_e7e0c051a5c6_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十一条（节选）　文献信息资源建设应当统一规划，合理布局，分工协作，共建共享。
应为事项正反记录核对
-/
def check_f4d13b260f20_31 : Rule :=
  ⟨"文献信息资源建设", .duty, "统一规划，合理布局，分工协作，共建共享"⟩
theorem rule_f4d13b260f20_31 (e : Evidence) :
    (review check_f4d13b260f20_31 e = present check_f4d13b260f20_31.mode ↔ eligible check_f4d13b260f20_31 e ∧
      e.confirms check_f4d13b260f20_31.conduct = .yes ∧ e.refutes check_f4d13b260f20_31.conduct = .no) ∧
    (review check_f4d13b260f20_31 e = absent check_f4d13b260f20_31.mode ↔ eligible check_f4d13b260f20_31 e ∧
      e.confirms check_f4d13b260f20_31.conduct = .no ∧ e.refutes check_f4d13b260f20_31.conduct = .yes) ∧
    (review check_f4d13b260f20_31 e = .conflict ↔ eligible check_f4d13b260f20_31 e ∧
      e.confirms check_f4d13b260f20_31.conduct = .yes ∧ e.refutes check_f4d13b260f20_31.conduct = .yes) :=
  outcomes check_f4d13b260f20_31 e
example : tests check_f4d13b260f20_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十二条（节选）　本市的图书馆文献信息资源建设应当以首都图书馆为依托，逐步构建现代化的图书文献信息资源收集、加工整序体系和服务体系。
应为事项正反记录核对
-/
def check_f4d13b260f20_32 : Rule :=
  ⟨"本市的图书馆文献信息资源建设", .duty, "以首都图书馆为依托，逐步构建现代化的图书文献信息资源收集、加工整序体系和服务体系"⟩
theorem rule_f4d13b260f20_32 (e : Evidence) :
    (review check_f4d13b260f20_32 e = present check_f4d13b260f20_32.mode ↔ eligible check_f4d13b260f20_32 e ∧
      e.confirms check_f4d13b260f20_32.conduct = .yes ∧ e.refutes check_f4d13b260f20_32.conduct = .no) ∧
    (review check_f4d13b260f20_32 e = absent check_f4d13b260f20_32.mode ↔ eligible check_f4d13b260f20_32 e ∧
      e.confirms check_f4d13b260f20_32.conduct = .no ∧ e.refutes check_f4d13b260f20_32.conduct = .yes) ∧
    (review check_f4d13b260f20_32 e = .conflict ↔ eligible check_f4d13b260f20_32 e ∧
      e.confirms check_f4d13b260f20_32.conduct = .yes ∧ e.refutes check_f4d13b260f20_32.conduct = .yes) :=
  outcomes check_f4d13b260f20_32 e
example : tests check_f4d13b260f20_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十五条（节选）　入藏文献信息资料应当兼顾纸质文献、电子文献和其他载体文献，兼顾文献载体和使用权的购买。
应为事项正反记录核对
-/
def check_f4d13b260f20_35 : Rule :=
  ⟨"入藏文献信息资料", .duty, "兼顾纸质文献、电子文献和其他载体文献，兼顾文献载体和使用权的购买"⟩
theorem rule_f4d13b260f20_35 (e : Evidence) :
    (review check_f4d13b260f20_35 e = present check_f4d13b260f20_35.mode ↔ eligible check_f4d13b260f20_35 e ∧
      e.confirms check_f4d13b260f20_35.conduct = .yes ∧ e.refutes check_f4d13b260f20_35.conduct = .no) ∧
    (review check_f4d13b260f20_35 e = absent check_f4d13b260f20_35.mode ↔ eligible check_f4d13b260f20_35 e ∧
      e.confirms check_f4d13b260f20_35.conduct = .no ∧ e.refutes check_f4d13b260f20_35.conduct = .yes) ∧
    (review check_f4d13b260f20_35 e = .conflict ↔ eligible check_f4d13b260f20_35 e ∧
      e.confirms check_f4d13b260f20_35.conduct = .yes ∧ e.refutes check_f4d13b260f20_35.conduct = .yes) :=
  outcomes check_f4d13b260f20_35 e
example : tests check_f4d13b260f20_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十九条（节选）　纳入建设用地土壤污染风险管控和修复名录的地块，土壤污染责任人应当结合土地用地规划、用地功能和建设内容，编制风险管控、修复方案，向所在地的区生态环境部门备案并实施。
应为事项正反记录核对
-/
def check_d51425112e1d_39 : Rule :=
  ⟨"纳入建设用地土壤污染风险管控和修复名录的地块，土壤污染责任人", .duty, "结合土地用地规划、用地功能和建设内容，编制风险管控、修复方案，向所在地的区生态环境部门备案并实施"⟩
theorem rule_d51425112e1d_39 (e : Evidence) :
    (review check_d51425112e1d_39 e = present check_d51425112e1d_39.mode ↔ eligible check_d51425112e1d_39 e ∧
      e.confirms check_d51425112e1d_39.conduct = .yes ∧ e.refutes check_d51425112e1d_39.conduct = .no) ∧
    (review check_d51425112e1d_39 e = absent check_d51425112e1d_39.mode ↔ eligible check_d51425112e1d_39 e ∧
      e.confirms check_d51425112e1d_39.conduct = .no ∧ e.refutes check_d51425112e1d_39.conduct = .yes) ∧
    (review check_d51425112e1d_39 e = .conflict ↔ eligible check_d51425112e1d_39 e ∧
      e.confirms check_d51425112e1d_39.conduct = .yes ∧ e.refutes check_d51425112e1d_39.conduct = .yes) :=
  outcomes check_d51425112e1d_39 e
example : tests check_d51425112e1d_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第十四条（节选）　依据特许经营协议需要成立项目公司的，特许经营者应当在规定的期限内注册成立项目公司，并由实施机关确认其承担特许经营者的权利和义务。
应为事项正反记录核对
-/
def check_fa34ceb6e8d4_14 : Rule :=
  ⟨"依据特许经营协议需要成立项目公司的，特许经营者", .duty, "在规定的期限内注册成立项目公司，并由实施机关确认其承担特许经营者的权利和义务"⟩
theorem rule_fa34ceb6e8d4_14 (e : Evidence) :
    (review check_fa34ceb6e8d4_14 e = present check_fa34ceb6e8d4_14.mode ↔ eligible check_fa34ceb6e8d4_14 e ∧
      e.confirms check_fa34ceb6e8d4_14.conduct = .yes ∧ e.refutes check_fa34ceb6e8d4_14.conduct = .no) ∧
    (review check_fa34ceb6e8d4_14 e = absent check_fa34ceb6e8d4_14.mode ↔ eligible check_fa34ceb6e8d4_14 e ∧
      e.confirms check_fa34ceb6e8d4_14.conduct = .no ∧ e.refutes check_fa34ceb6e8d4_14.conduct = .yes) ∧
    (review check_fa34ceb6e8d4_14 e = .conflict ↔ eligible check_fa34ceb6e8d4_14 e ∧
      e.confirms check_fa34ceb6e8d4_14.conduct = .yes ∧ e.refutes check_fa34ceb6e8d4_14.conduct = .yes) :=
  outcomes check_fa34ceb6e8d4_14 e
example : tests check_fa34ceb6e8d4_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十条（节选）　确定实施主体应当充分征询利害关系人意见，并通过城市更新信息系统公示。
应为事项正反记录核对
-/
def check_491eeed24ef3_20 : Rule :=
  ⟨"确定实施主体", .duty, "充分征询利害关系人意见，并通过城市更新信息系统公示"⟩
theorem rule_491eeed24ef3_20 (e : Evidence) :
    (review check_491eeed24ef3_20 e = present check_491eeed24ef3_20.mode ↔ eligible check_491eeed24ef3_20 e ∧
      e.confirms check_491eeed24ef3_20.conduct = .yes ∧ e.refutes check_491eeed24ef3_20.conduct = .no) ∧
    (review check_491eeed24ef3_20 e = absent check_491eeed24ef3_20.mode ↔ eligible check_491eeed24ef3_20 e ∧
      e.confirms check_491eeed24ef3_20.conduct = .no ∧ e.refutes check_491eeed24ef3_20.conduct = .yes) ∧
    (review check_491eeed24ef3_20 e = .conflict ↔ eligible check_491eeed24ef3_20 e ∧
      e.confirms check_491eeed24ef3_20.conduct = .yes ∧ e.refutes check_491eeed24ef3_20.conduct = .yes) :=
  outcomes check_491eeed24ef3_20 e
example : tests check_491eeed24ef3_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十三条（节选）　具备规划设计、改造施工、物业管理、后期运营等能力的市场主体，可以作为实施主体依法参与城市更新活动。
可选事项正反记录核对
-/
def check_491eeed24ef3_23 : Rule :=
  ⟨"具备规划设计、改造施工、物业管理、后期运营等能力的市场主体，", .choice, "作为实施主体依法参与城市更新活动"⟩
theorem rule_491eeed24ef3_23 (e : Evidence) :
    (review check_491eeed24ef3_23 e = present check_491eeed24ef3_23.mode ↔ eligible check_491eeed24ef3_23 e ∧
      e.confirms check_491eeed24ef3_23.conduct = .yes ∧ e.refutes check_491eeed24ef3_23.conduct = .no) ∧
    (review check_491eeed24ef3_23 e = absent check_491eeed24ef3_23.mode ↔ eligible check_491eeed24ef3_23 e ∧
      e.confirms check_491eeed24ef3_23.conduct = .no ∧ e.refutes check_491eeed24ef3_23.conduct = .yes) ∧
    (review check_491eeed24ef3_23 e = .conflict ↔ eligible check_491eeed24ef3_23 e ∧
      e.confirms check_491eeed24ef3_23.conduct = .yes ∧ e.refutes check_491eeed24ef3_23.conduct = .yes) :=
  outcomes check_491eeed24ef3_23 e
example : tests check_491eeed24ef3_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十一条（节选）　实施危旧楼房和简易楼改建的，建立物业权利人出资、社会筹资参与、政府支持的资金筹集模式，物业权利人可以提取住房公积金或者利用公积金贷款用于支付改建成本费用。
可选事项正反记录核对
-/
def check_491eeed24ef3_31 : Rule :=
  ⟨"实施危旧楼房和简易楼改建的，建立物业权利人出资、社会筹资参与、政府支持的资金筹集模式，物业权利人", .choice, "提取住房公积金或者利用公积金贷款用于支付改建成本费用"⟩
theorem rule_491eeed24ef3_31 (e : Evidence) :
    (review check_491eeed24ef3_31 e = present check_491eeed24ef3_31.mode ↔ eligible check_491eeed24ef3_31 e ∧
      e.confirms check_491eeed24ef3_31.conduct = .yes ∧ e.refutes check_491eeed24ef3_31.conduct = .no) ∧
    (review check_491eeed24ef3_31 e = absent check_491eeed24ef3_31.mode ↔ eligible check_491eeed24ef3_31 e ∧
      e.confirms check_491eeed24ef3_31.conduct = .no ∧ e.refutes check_491eeed24ef3_31.conduct = .yes) ∧
    (review check_491eeed24ef3_31 e = .conflict ↔ eligible check_491eeed24ef3_31 e ∧
      e.confirms check_491eeed24ef3_31.conduct = .yes ∧ e.refutes check_491eeed24ef3_31.conduct = .yes) :=
  outcomes check_491eeed24ef3_31 e
example : tests check_491eeed24ef3_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第四条（节选）　大气污染防治应当坚持规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构，综合运用法律、经济、科技、行政和宣传教育等措施。
应为事项正反记录核对
-/
def check_070b03337fb1_4 : Rule :=
  ⟨"大气污染防治", .duty, "坚持规划先行，转变经济发展方式，优化产业结构和布局，调整能源结构，综合运用法律、经济、科技、行政和宣传教育等措施"⟩
theorem rule_070b03337fb1_4 (e : Evidence) :
    (review check_070b03337fb1_4 e = present check_070b03337fb1_4.mode ↔ eligible check_070b03337fb1_4 e ∧
      e.confirms check_070b03337fb1_4.conduct = .yes ∧ e.refutes check_070b03337fb1_4.conduct = .no) ∧
    (review check_070b03337fb1_4 e = absent check_070b03337fb1_4.mode ↔ eligible check_070b03337fb1_4 e ∧
      e.confirms check_070b03337fb1_4.conduct = .no ∧ e.refutes check_070b03337fb1_4.conduct = .yes) ∧
    (review check_070b03337fb1_4 e = .conflict ↔ eligible check_070b03337fb1_4 e ∧
      e.confirms check_070b03337fb1_4.conduct = .yes ∧ e.refutes check_070b03337fb1_4.conduct = .yes) :=
  outcomes check_070b03337fb1_4 e
example : tests check_070b03337fb1_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第五条（节选）　残疾儿童的学前教育应当从婴幼儿开始，与康复、训练结合进行。
应为事项正反记录核对
-/
def check_6d5ae69b36cc_5 : Rule :=
  ⟨"残疾儿童的学前教育", .duty, "从婴幼儿开始，与康复、训练结合进行"⟩
theorem rule_6d5ae69b36cc_5 (e : Evidence) :
    (review check_6d5ae69b36cc_5 e = present check_6d5ae69b36cc_5.mode ↔ eligible check_6d5ae69b36cc_5 e ∧
      e.confirms check_6d5ae69b36cc_5.conduct = .yes ∧ e.refutes check_6d5ae69b36cc_5.conduct = .no) ∧
    (review check_6d5ae69b36cc_5 e = absent check_6d5ae69b36cc_5.mode ↔ eligible check_6d5ae69b36cc_5 e ∧
      e.confirms check_6d5ae69b36cc_5.conduct = .no ∧ e.refutes check_6d5ae69b36cc_5.conduct = .yes) ∧
    (review check_6d5ae69b36cc_5 e = .conflict ↔ eligible check_6d5ae69b36cc_5 e ∧
      e.confirms check_6d5ae69b36cc_5.conduct = .yes ∧ e.refutes check_6d5ae69b36cc_5.conduct = .yes) :=
  outcomes check_6d5ae69b36cc_5 e
example : tests check_6d5ae69b36cc_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十二条（节选）　对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，执行机关应当保证其继续接受义务教育，义务教育的教学工作由教育行政部门负责组织实施，所需经费由市人民政府予以保障。
应为事项正反记录核对
-/
def check_92bcc0147d61_22 : Rule :=
  ⟨"对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，执行机关", .duty, "保证其继续接受义务教育，义务教育的教学工作由教育行政部门负责组织实施，所需经费由市人民政府予以保障"⟩
theorem rule_92bcc0147d61_22 (e : Evidence) :
    (review check_92bcc0147d61_22 e = present check_92bcc0147d61_22.mode ↔ eligible check_92bcc0147d61_22 e ∧
      e.confirms check_92bcc0147d61_22.conduct = .yes ∧ e.refutes check_92bcc0147d61_22.conduct = .no) ∧
    (review check_92bcc0147d61_22 e = absent check_92bcc0147d61_22.mode ↔ eligible check_92bcc0147d61_22 e ∧
      e.confirms check_92bcc0147d61_22.conduct = .no ∧ e.refutes check_92bcc0147d61_22.conduct = .yes) ∧
    (review check_92bcc0147d61_22 e = .conflict ↔ eligible check_92bcc0147d61_22 e ∧
      e.confirms check_92bcc0147d61_22.conduct = .yes ∧ e.refutes check_92bcc0147d61_22.conduct = .yes) :=
  outcomes check_92bcc0147d61_22 e
example : tests check_92bcc0147d61_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十三条（节选）　市和区、县人民政府应当缩小区县之间、学校之间教师收入差距，保障教师的平均工资水平不低于当地公务员平均工资水平。
应为事项正反记录核对
-/
def check_92bcc0147d61_33 : Rule :=
  ⟨"市和区、县人民政府", .duty, "缩小区县之间、学校之间教师收入差距，保障教师的平均工资水平不低于当地公务员平均工资水平"⟩
theorem rule_92bcc0147d61_33 (e : Evidence) :
    (review check_92bcc0147d61_33 e = present check_92bcc0147d61_33.mode ↔ eligible check_92bcc0147d61_33 e ∧
      e.confirms check_92bcc0147d61_33.conduct = .yes ∧ e.refutes check_92bcc0147d61_33.conduct = .no) ∧
    (review check_92bcc0147d61_33 e = absent check_92bcc0147d61_33.mode ↔ eligible check_92bcc0147d61_33 e ∧
      e.confirms check_92bcc0147d61_33.conduct = .no ∧ e.refutes check_92bcc0147d61_33.conduct = .yes) ∧
    (review check_92bcc0147d61_33 e = .conflict ↔ eligible check_92bcc0147d61_33 e ∧
      e.confirms check_92bcc0147d61_33.conduct = .yes ∧ e.refutes check_92bcc0147d61_33.conduct = .yes) :=
  outcomes check_92bcc0147d61_33 e
example : tests check_92bcc0147d61_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第二十五条（节选）　被约见的有关国家机关负责人或者由他委托的负责人员应当听取代表的建议、批评和意见。
应为事项正反记录核对
-/
def check_c2c574d595ee_25 : Rule :=
  ⟨"被约见的有关国家机关负责人或者由他委托的负责人员", .duty, "听取代表的建议、批评和意见"⟩
theorem rule_c2c574d595ee_25 (e : Evidence) :
    (review check_c2c574d595ee_25 e = present check_c2c574d595ee_25.mode ↔ eligible check_c2c574d595ee_25 e ∧
      e.confirms check_c2c574d595ee_25.conduct = .yes ∧ e.refutes check_c2c574d595ee_25.conduct = .no) ∧
    (review check_c2c574d595ee_25 e = absent check_c2c574d595ee_25.mode ↔ eligible check_c2c574d595ee_25 e ∧
      e.confirms check_c2c574d595ee_25.conduct = .no ∧ e.refutes check_c2c574d595ee_25.conduct = .yes) ∧
    (review check_c2c574d595ee_25 e = .conflict ↔ eligible check_c2c574d595ee_25 e ∧
      e.confirms check_c2c574d595ee_25.conduct = .yes ∧ e.refutes check_c2c574d595ee_25.conduct = .yes) :=
  outcomes check_c2c574d595ee_25 e
example : tests check_c2c574d595ee_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
原文节选
第十九条（节选）　农业技术推广机构、农业科研单位、有关学校以及其他组织，应当提取不超过农业技术性收入的百分之五十，奖励直接参加科技研究、开发、咨询和服务的人员。
应为事项正反记录核对
-/
def check_d0c79d6bb059_19 : Rule :=
  ⟨"农业技术推广机构、农业科研单位、有关学校以及其他组织，", .duty, "提取不超过农业技术性收入的百分之五十，奖励直接参加科技研究、开发、咨询和服务的人员"⟩
theorem rule_d0c79d6bb059_19 (e : Evidence) :
    (review check_d0c79d6bb059_19 e = present check_d0c79d6bb059_19.mode ↔ eligible check_d0c79d6bb059_19 e ∧
      e.confirms check_d0c79d6bb059_19.conduct = .yes ∧ e.refutes check_d0c79d6bb059_19.conduct = .no) ∧
    (review check_d0c79d6bb059_19 e = absent check_d0c79d6bb059_19.mode ↔ eligible check_d0c79d6bb059_19 e ∧
      e.confirms check_d0c79d6bb059_19.conduct = .no ∧ e.refutes check_d0c79d6bb059_19.conduct = .yes) ∧
    (review check_d0c79d6bb059_19 e = .conflict ↔ eligible check_d0c79d6bb059_19 e ∧
      e.confirms check_d0c79d6bb059_19.conduct = .yes ∧ e.refutes check_d0c79d6bb059_19.conduct = .yes) :=
  outcomes check_d0c79d6bb059_19 e
example : tests check_d0c79d6bb059_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
原文节选
第二条（节选）　普通话和规范汉字的使用应当依据国家颁布的国家通用语言文字的规范和标准。
应为事项正反记录核对
-/
def check_99d9be40e227_2 : Rule :=
  ⟨"普通话和规范汉字的使用", .duty, "依据国家颁布的国家通用语言文字的规范和标准"⟩
theorem rule_99d9be40e227_2 (e : Evidence) :
    (review check_99d9be40e227_2 e = present check_99d9be40e227_2.mode ↔ eligible check_99d9be40e227_2 e ∧
      e.confirms check_99d9be40e227_2.conduct = .yes ∧ e.refutes check_99d9be40e227_2.conduct = .no) ∧
    (review check_99d9be40e227_2 e = absent check_99d9be40e227_2.mode ↔ eligible check_99d9be40e227_2 e ∧
      e.confirms check_99d9be40e227_2.conduct = .no ∧ e.refutes check_99d9be40e227_2.conduct = .yes) ∧
    (review check_99d9be40e227_2 e = .conflict ↔ eligible check_99d9be40e227_2 e ∧
      e.confirms check_99d9be40e227_2.conduct = .yes ∧ e.refutes check_99d9be40e227_2.conduct = .yes) :=
  outcomes check_99d9be40e227_2 e
example : tests check_99d9be40e227_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第八条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_d951e40849cc_8 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_d951e40849cc_8 (e : Evidence) :
    (review check_d951e40849cc_8 e = present check_d951e40849cc_8.mode ↔ eligible check_d951e40849cc_8 e ∧
      e.confirms check_d951e40849cc_8.conduct = .yes ∧ e.refutes check_d951e40849cc_8.conduct = .no) ∧
    (review check_d951e40849cc_8 e = absent check_d951e40849cc_8.mode ↔ eligible check_d951e40849cc_8 e ∧
      e.confirms check_d951e40849cc_8.conduct = .no ∧ e.refutes check_d951e40849cc_8.conduct = .yes) ∧
    (review check_d951e40849cc_8 e = .conflict ↔ eligible check_d951e40849cc_8 e ∧
      e.confirms check_d951e40849cc_8.conduct = .yes ∧ e.refutes check_d951e40849cc_8.conduct = .yes) :=
  outcomes check_d951e40849cc_8 e
example : tests check_d951e40849cc_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十六条（节选）　男方处置登记在其名下的夫妻共有财产时，应当征得女方同意。
应为事项正反记录核对
-/
def check_608c67bfe4b5_36 : Rule :=
  ⟨"男方处置登记在其名下的夫妻共有财产时，", .duty, "征得女方同意"⟩
theorem rule_608c67bfe4b5_36 (e : Evidence) :
    (review check_608c67bfe4b5_36 e = present check_608c67bfe4b5_36.mode ↔ eligible check_608c67bfe4b5_36 e ∧
      e.confirms check_608c67bfe4b5_36.conduct = .yes ∧ e.refutes check_608c67bfe4b5_36.conduct = .no) ∧
    (review check_608c67bfe4b5_36 e = absent check_608c67bfe4b5_36.mode ↔ eligible check_608c67bfe4b5_36 e ∧
      e.confirms check_608c67bfe4b5_36.conduct = .no ∧ e.refutes check_608c67bfe4b5_36.conduct = .yes) ∧
    (review check_608c67bfe4b5_36 e = .conflict ↔ eligible check_608c67bfe4b5_36 e ∧
      e.confirms check_608c67bfe4b5_36.conduct = .yes ∧ e.refutes check_608c67bfe4b5_36.conduct = .yes) :=
  outcomes check_608c67bfe4b5_36 e
example : tests check_608c67bfe4b5_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第四十条（节选）　对有经济困难需要法律援助或者司法救助的妇女，法律援助机构或者人民法院应当给予帮助，依法为其提供法律援助或者司法救助。
应为事项正反记录核对
-/
def check_608c67bfe4b5_40 : Rule :=
  ⟨"对有经济困难需要法律援助或者司法救助的妇女，法律援助机构或者人民法院", .duty, "给予帮助，依法为其提供法律援助或者司法救助"⟩
theorem rule_608c67bfe4b5_40 (e : Evidence) :
    (review check_608c67bfe4b5_40 e = present check_608c67bfe4b5_40.mode ↔ eligible check_608c67bfe4b5_40 e ∧
      e.confirms check_608c67bfe4b5_40.conduct = .yes ∧ e.refutes check_608c67bfe4b5_40.conduct = .no) ∧
    (review check_608c67bfe4b5_40 e = absent check_608c67bfe4b5_40.mode ↔ eligible check_608c67bfe4b5_40 e ∧
      e.confirms check_608c67bfe4b5_40.conduct = .no ∧ e.refutes check_608c67bfe4b5_40.conduct = .yes) ∧
    (review check_608c67bfe4b5_40 e = .conflict ↔ eligible check_608c67bfe4b5_40 e ∧
      e.confirms check_608c67bfe4b5_40.conduct = .yes ∧ e.refutes check_608c67bfe4b5_40.conduct = .yes) :=
  outcomes check_608c67bfe4b5_40 e
example : tests check_608c67bfe4b5_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十九条（节选）　本市各级人民政府和用人单位，应当为工会办公、开展活动提供必要的设施、活动场所及其建设维护费用等。
应为事项正反记录核对
-/
def check_b6dee3f2f244_49 : Rule :=
  ⟨"本市各级人民政府和用人单位，", .duty, "为工会办公、开展活动提供必要的设施、活动场所及其建设维护费用等"⟩
theorem rule_b6dee3f2f244_49 (e : Evidence) :
    (review check_b6dee3f2f244_49 e = present check_b6dee3f2f244_49.mode ↔ eligible check_b6dee3f2f244_49 e ∧
      e.confirms check_b6dee3f2f244_49.conduct = .yes ∧ e.refutes check_b6dee3f2f244_49.conduct = .no) ∧
    (review check_b6dee3f2f244_49 e = absent check_b6dee3f2f244_49.mode ↔ eligible check_b6dee3f2f244_49 e ∧
      e.confirms check_b6dee3f2f244_49.conduct = .no ∧ e.refutes check_b6dee3f2f244_49.conduct = .yes) ∧
    (review check_b6dee3f2f244_49 e = .conflict ↔ eligible check_b6dee3f2f244_49 e ∧
      e.confirms check_b6dee3f2f244_49.conduct = .yes ∧ e.refutes check_b6dee3f2f244_49.conduct = .yes) :=
  outcomes check_b6dee3f2f244_49 e
example : tests check_b6dee3f2f244_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第五条（节选）　市人民代表大会和归侨、侨眷人数较多的区、县的人民代表大会应当有适当名额的归侨、侨眷代表。
应为事项正反记录核对
-/
def check_5a30ec14cc75_5 : Rule :=
  ⟨"市人民代表大会和归侨、侨眷人数较多的区、县的人民代表大会", .duty, "有适当名额的归侨、侨眷代表"⟩
theorem rule_5a30ec14cc75_5 (e : Evidence) :
    (review check_5a30ec14cc75_5 e = present check_5a30ec14cc75_5.mode ↔ eligible check_5a30ec14cc75_5 e ∧
      e.confirms check_5a30ec14cc75_5.conduct = .yes ∧ e.refutes check_5a30ec14cc75_5.conduct = .no) ∧
    (review check_5a30ec14cc75_5 e = absent check_5a30ec14cc75_5.mode ↔ eligible check_5a30ec14cc75_5 e ∧
      e.confirms check_5a30ec14cc75_5.conduct = .no ∧ e.refutes check_5a30ec14cc75_5.conduct = .yes) ∧
    (review check_5a30ec14cc75_5 e = .conflict ↔ eligible check_5a30ec14cc75_5 e ∧
      e.confirms check_5a30ec14cc75_5.conduct = .yes ∧ e.refutes check_5a30ec14cc75_5.conduct = .yes) :=
  outcomes check_5a30ec14cc75_5 e
example : tests check_5a30ec14cc75_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第三条（节选）　本市气象工作应当坚持公共气象、安全气象和资源气象的发展方向，为首都经济建设、社会发展、人民生活和国际交往以及重大活动提供气象服务。
应为事项正反记录核对
-/
def check_de0bb4aa3ade_3 : Rule :=
  ⟨"本市气象工作", .duty, "坚持公共气象、安全气象和资源气象的发展方向，为首都经济建设、社会发展、人民生活和国际交往以及重大活动提供气象服务"⟩
theorem rule_de0bb4aa3ade_3 (e : Evidence) :
    (review check_de0bb4aa3ade_3 e = present check_de0bb4aa3ade_3.mode ↔ eligible check_de0bb4aa3ade_3 e ∧
      e.confirms check_de0bb4aa3ade_3.conduct = .yes ∧ e.refutes check_de0bb4aa3ade_3.conduct = .no) ∧
    (review check_de0bb4aa3ade_3 e = absent check_de0bb4aa3ade_3.mode ↔ eligible check_de0bb4aa3ade_3 e ∧
      e.confirms check_de0bb4aa3ade_3.conduct = .no ∧ e.refutes check_de0bb4aa3ade_3.conduct = .yes) ∧
    (review check_de0bb4aa3ade_3 e = .conflict ↔ eligible check_de0bb4aa3ade_3 e ∧
      e.confirms check_de0bb4aa3ade_3.conduct = .yes ∧ e.refutes check_de0bb4aa3ade_3.conduct = .yes) :=
  outcomes check_de0bb4aa3ade_3 e
example : tests check_de0bb4aa3ade_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
原文节选
第二十九条（节选）　审计机关执行年度审计项目计划所必需的条件，政府及其有关部门应当予以保障。
应为事项正反记录核对
-/
def check_acffbde165ae_29 : Rule :=
  ⟨"审计机关执行年度审计项目计划所必需的条件，政府及其有关部门", .duty, "予以保障"⟩
theorem rule_acffbde165ae_29 (e : Evidence) :
    (review check_acffbde165ae_29 e = present check_acffbde165ae_29.mode ↔ eligible check_acffbde165ae_29 e ∧
      e.confirms check_acffbde165ae_29.conduct = .yes ∧ e.refutes check_acffbde165ae_29.conduct = .no) ∧
    (review check_acffbde165ae_29 e = absent check_acffbde165ae_29.mode ↔ eligible check_acffbde165ae_29 e ∧
      e.confirms check_acffbde165ae_29.conduct = .no ∧ e.refutes check_acffbde165ae_29.conduct = .yes) ∧
    (review check_acffbde165ae_29 e = .conflict ↔ eligible check_acffbde165ae_29 e ∧
      e.confirms check_acffbde165ae_29.conduct = .yes ∧ e.refutes check_acffbde165ae_29.conduct = .yes) :=
  outcomes check_acffbde165ae_29 e
example : tests check_acffbde165ae_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十九条（节选）　本市市容环境卫生设施建设应当以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资机制，并依法保障投资者的合法权益。
应为事项正反记录核对
-/
def check_eece1816ecf7_19 : Rule :=
  ⟨"本市市容环境卫生设施建设", .duty, "以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资机制，并依法保障投资者的合法权益"⟩
theorem rule_eece1816ecf7_19 (e : Evidence) :
    (review check_eece1816ecf7_19 e = present check_eece1816ecf7_19.mode ↔ eligible check_eece1816ecf7_19 e ∧
      e.confirms check_eece1816ecf7_19.conduct = .yes ∧ e.refutes check_eece1816ecf7_19.conduct = .no) ∧
    (review check_eece1816ecf7_19 e = absent check_eece1816ecf7_19.mode ↔ eligible check_eece1816ecf7_19 e ∧
      e.confirms check_eece1816ecf7_19.conduct = .no ∧ e.refutes check_eece1816ecf7_19.conduct = .yes) ∧
    (review check_eece1816ecf7_19 e = .conflict ↔ eligible check_eece1816ecf7_19 e ∧
      e.confirms check_eece1816ecf7_19.conduct = .yes ∧ e.refutes check_eece1816ecf7_19.conduct = .yes) :=
  outcomes check_eece1816ecf7_19 e
example : tests check_eece1816ecf7_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十条（节选）　从事工程建设活动的专业技术人员应当在注册许可范围和聘用单位业务范围内从业，对签署技术文件的真实性和准确性负责，依法承担质量责任。
应为事项正反记录核对
-/
def check_635dcb8af2d1_20 : Rule :=
  ⟨"从事工程建设活动的专业技术人员", .duty, "在注册许可范围和聘用单位业务范围内从业，对签署技术文件的真实性和准确性负责，依法承担质量责任"⟩
theorem rule_635dcb8af2d1_20 (e : Evidence) :
    (review check_635dcb8af2d1_20 e = present check_635dcb8af2d1_20.mode ↔ eligible check_635dcb8af2d1_20 e ∧
      e.confirms check_635dcb8af2d1_20.conduct = .yes ∧ e.refutes check_635dcb8af2d1_20.conduct = .no) ∧
    (review check_635dcb8af2d1_20 e = absent check_635dcb8af2d1_20.mode ↔ eligible check_635dcb8af2d1_20 e ∧
      e.confirms check_635dcb8af2d1_20.conduct = .no ∧ e.refutes check_635dcb8af2d1_20.conduct = .yes) ∧
    (review check_635dcb8af2d1_20 e = .conflict ↔ eligible check_635dcb8af2d1_20 e ∧
      e.confirms check_635dcb8af2d1_20.conduct = .yes ∧ e.refutes check_635dcb8af2d1_20.conduct = .yes) :=
  outcomes check_635dcb8af2d1_20 e
example : tests check_635dcb8af2d1_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第四十九条（节选）　轨道交通工程验收包括单位工程验收、项目工程验收和工程竣工验收三个阶段，建设单位应当制定各阶段验收方案。
应为事项正反记录核对
-/
def check_635dcb8af2d1_49 : Rule :=
  ⟨"轨道交通工程验收包括单位工程验收、项目工程验收和工程竣工验收三个阶段，建设单位", .duty, "制定各阶段验收方案"⟩
theorem rule_635dcb8af2d1_49 (e : Evidence) :
    (review check_635dcb8af2d1_49 e = present check_635dcb8af2d1_49.mode ↔ eligible check_635dcb8af2d1_49 e ∧
      e.confirms check_635dcb8af2d1_49.conduct = .yes ∧ e.refutes check_635dcb8af2d1_49.conduct = .no) ∧
    (review check_635dcb8af2d1_49 e = absent check_635dcb8af2d1_49.mode ↔ eligible check_635dcb8af2d1_49 e ∧
      e.confirms check_635dcb8af2d1_49.conduct = .no ∧ e.refutes check_635dcb8af2d1_49.conduct = .yes) ∧
    (review check_635dcb8af2d1_49 e = .conflict ↔ eligible check_635dcb8af2d1_49 e ∧
      e.confirms check_635dcb8af2d1_49.conduct = .yes ∧ e.refutes check_635dcb8af2d1_49.conduct = .yes) :=
  outcomes check_635dcb8af2d1_49 e
example : tests check_635dcb8af2d1_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第十三条（节选）　注册制度应当包括注册所需志愿者个人信息范围、志愿者权利和义务告知、注册申请确认时限、注册结果反馈、志愿服务意愿与志愿服务项目匹配规则等事项。
应为事项正反记录核对
-/
def check_1c2eccfbe339_13 : Rule :=
  ⟨"注册制度", .duty, "包括注册所需志愿者个人信息范围、志愿者权利和义务告知、注册申请确认时限、注册结果反馈、志愿服务意愿与志愿服务项目匹配规则等事项"⟩
theorem rule_1c2eccfbe339_13 (e : Evidence) :
    (review check_1c2eccfbe339_13 e = present check_1c2eccfbe339_13.mode ↔ eligible check_1c2eccfbe339_13 e ∧
      e.confirms check_1c2eccfbe339_13.conduct = .yes ∧ e.refutes check_1c2eccfbe339_13.conduct = .no) ∧
    (review check_1c2eccfbe339_13 e = absent check_1c2eccfbe339_13.mode ↔ eligible check_1c2eccfbe339_13 e ∧
      e.confirms check_1c2eccfbe339_13.conduct = .no ∧ e.refutes check_1c2eccfbe339_13.conduct = .yes) ∧
    (review check_1c2eccfbe339_13 e = .conflict ↔ eligible check_1c2eccfbe339_13 e ∧
      e.confirms check_1c2eccfbe339_13.conduct = .yes ∧ e.refutes check_1c2eccfbe339_13.conduct = .yes) :=
  outcomes check_1c2eccfbe339_13 e
example : tests check_1c2eccfbe339_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第七条（节选）　市市场监督管理、商务、财政、发展改革、统计、审计、知识产权等部门，应当依据国家有关法律、法规和本条例的规定，按照各自的职责协同做好技术市场管理工作，在财政、税收等方面扶持技术市场的发展。
应为事项正反记录核对
-/
def check_c045ca4c6261_7 : Rule :=
  ⟨"市市场监督管理、商务、财政、发展改革、统计、审计、知识产权等部门，", .duty, "依据国家有关法律、法规和本条例的规定，按照各自的职责协同做好技术市场管理工作，在财政、税收等方面扶持技术市场的发展"⟩
theorem rule_c045ca4c6261_7 (e : Evidence) :
    (review check_c045ca4c6261_7 e = present check_c045ca4c6261_7.mode ↔ eligible check_c045ca4c6261_7 e ∧
      e.confirms check_c045ca4c6261_7.conduct = .yes ∧ e.refutes check_c045ca4c6261_7.conduct = .no) ∧
    (review check_c045ca4c6261_7 e = absent check_c045ca4c6261_7.mode ↔ eligible check_c045ca4c6261_7 e ∧
      e.confirms check_c045ca4c6261_7.conduct = .no ∧ e.refutes check_c045ca4c6261_7.conduct = .yes) ∧
    (review check_c045ca4c6261_7 e = .conflict ↔ eligible check_c045ca4c6261_7 e ∧
      e.confirms check_c045ca4c6261_7.conduct = .yes ∧ e.refutes check_c045ca4c6261_7.conduct = .yes) :=
  outcomes check_c045ca4c6261_7 e
example : tests check_c045ca4c6261_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第十八条（节选）　政府投资和政府融资项目的招标人，应当严格按照批准的初步设计方案和投资总额编制招标文件。
应为事项正反记录核对
-/
def check_2acedd4bc502_18 : Rule :=
  ⟨"政府投资和政府融资项目的招标人，", .duty, "严格按照批准的初步设计方案和投资总额编制招标文件"⟩
theorem rule_2acedd4bc502_18 (e : Evidence) :
    (review check_2acedd4bc502_18 e = present check_2acedd4bc502_18.mode ↔ eligible check_2acedd4bc502_18 e ∧
      e.confirms check_2acedd4bc502_18.conduct = .yes ∧ e.refutes check_2acedd4bc502_18.conduct = .no) ∧
    (review check_2acedd4bc502_18 e = absent check_2acedd4bc502_18.mode ↔ eligible check_2acedd4bc502_18 e ∧
      e.confirms check_2acedd4bc502_18.conduct = .no ∧ e.refutes check_2acedd4bc502_18.conduct = .yes) ∧
    (review check_2acedd4bc502_18 e = .conflict ↔ eligible check_2acedd4bc502_18 e ∧
      e.confirms check_2acedd4bc502_18.conduct = .yes ∧ e.refutes check_2acedd4bc502_18.conduct = .yes) :=
  outcomes check_2acedd4bc502_18 e
example : tests check_2acedd4bc502_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十三条（节选）　诉求办理时限期满，市民热线服务工作机构应当通过电话、短信、网络等方式对诉求人进行回访，了解诉求办理情况。
应为事项正反记录核对
-/
def check_d0b8878945dc_23 : Rule :=
  ⟨"诉求办理时限期满，市民热线服务工作机构", .duty, "通过电话、短信、网络等方式对诉求人进行回访，了解诉求办理情况"⟩
theorem rule_d0b8878945dc_23 (e : Evidence) :
    (review check_d0b8878945dc_23 e = present check_d0b8878945dc_23.mode ↔ eligible check_d0b8878945dc_23 e ∧
      e.confirms check_d0b8878945dc_23.conduct = .yes ∧ e.refutes check_d0b8878945dc_23.conduct = .no) ∧
    (review check_d0b8878945dc_23 e = absent check_d0b8878945dc_23.mode ↔ eligible check_d0b8878945dc_23 e ∧
      e.confirms check_d0b8878945dc_23.conduct = .no ∧ e.refutes check_d0b8878945dc_23.conduct = .yes) ∧
    (review check_d0b8878945dc_23 e = .conflict ↔ eligible check_d0b8878945dc_23 e ∧
      e.confirms check_d0b8878945dc_23.conduct = .yes ∧ e.refutes check_d0b8878945dc_23.conduct = .yes) :=
  outcomes check_d0b8878945dc_23 e
example : tests check_d0b8878945dc_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第十六条（节选）　京津冀一卡通应用场所应当考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务。
应为事项正反记录核对
-/
def check_45d8995b8dcc_16 : Rule :=
  ⟨"京津冀一卡通应用场所", .duty, "考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务"⟩
theorem rule_45d8995b8dcc_16 (e : Evidence) :
    (review check_45d8995b8dcc_16 e = present check_45d8995b8dcc_16.mode ↔ eligible check_45d8995b8dcc_16 e ∧
      e.confirms check_45d8995b8dcc_16.conduct = .yes ∧ e.refutes check_45d8995b8dcc_16.conduct = .no) ∧
    (review check_45d8995b8dcc_16 e = absent check_45d8995b8dcc_16.mode ↔ eligible check_45d8995b8dcc_16 e ∧
      e.confirms check_45d8995b8dcc_16.conduct = .no ∧ e.refutes check_45d8995b8dcc_16.conduct = .yes) ∧
    (review check_45d8995b8dcc_16 e = .conflict ↔ eligible check_45d8995b8dcc_16 e ∧
      e.confirms check_45d8995b8dcc_16.conduct = .yes ∧ e.refutes check_45d8995b8dcc_16.conduct = .yes) :=
  outcomes check_45d8995b8dcc_16 e
example : tests check_45d8995b8dcc_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第十条（节选）　信息网络基础设施建设应当重点支持新一代高速固定宽带和移动通信网络、卫星互联网、量子通信等，形成高速泛在、天地一体、云网融合、安全可控的网络服务体系。
应为事项正反记录核对
-/
def check_38d40b066a52_10 : Rule :=
  ⟨"信息网络基础设施建设", .duty, "重点支持新一代高速固定宽带和移动通信网络、卫星互联网、量子通信等，形成高速泛在、天地一体、云网融合、安全可控的网络服务体系"⟩
theorem rule_38d40b066a52_10 (e : Evidence) :
    (review check_38d40b066a52_10 e = present check_38d40b066a52_10.mode ↔ eligible check_38d40b066a52_10 e ∧
      e.confirms check_38d40b066a52_10.conduct = .yes ∧ e.refutes check_38d40b066a52_10.conduct = .no) ∧
    (review check_38d40b066a52_10 e = absent check_38d40b066a52_10.mode ↔ eligible check_38d40b066a52_10 e ∧
      e.confirms check_38d40b066a52_10.conduct = .no ∧ e.refutes check_38d40b066a52_10.conduct = .yes) ∧
    (review check_38d40b066a52_10 e = .conflict ↔ eligible check_38d40b066a52_10 e ∧
      e.confirms check_38d40b066a52_10.conduct = .yes ∧ e.refutes check_38d40b066a52_10.conduct = .yes) :=
  outcomes check_38d40b066a52_10 e
example : tests check_38d40b066a52_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第三十二条（节选）　经济和信息化部门应当会同通信管理部门健全工业互联网标识解析体系和新型工业网络部署，支持工业企业实施数字化改造，加快建设智能工厂、智能车间，培育推广智能化生产、网络化协同、个性化定制等新模式。
应为事项正反记录核对
-/
def check_38d40b066a52_32 : Rule :=
  ⟨"经济和信息化部门", .duty, "会同通信管理部门健全工业互联网标识解析体系和新型工业网络部署，支持工业企业实施数字化改造，加快建设智能工厂、智能车间，培育推广智能化生产、网络化协同、个性化定制等新模式"⟩
theorem rule_38d40b066a52_32 (e : Evidence) :
    (review check_38d40b066a52_32 e = present check_38d40b066a52_32.mode ↔ eligible check_38d40b066a52_32 e ∧
      e.confirms check_38d40b066a52_32.conduct = .yes ∧ e.refutes check_38d40b066a52_32.conduct = .no) ∧
    (review check_38d40b066a52_32 e = absent check_38d40b066a52_32.mode ↔ eligible check_38d40b066a52_32 e ∧
      e.confirms check_38d40b066a52_32.conduct = .no ∧ e.refutes check_38d40b066a52_32.conduct = .yes) ∧
    (review check_38d40b066a52_32 e = .conflict ↔ eligible check_38d40b066a52_32 e ∧
      e.confirms check_38d40b066a52_32.conduct = .yes ∧ e.refutes check_38d40b066a52_32.conduct = .yes) :=
  outcomes check_38d40b066a52_32 e
example : tests check_38d40b066a52_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第四十四条（节选）　接待团队旅游的购物场所、另行付费旅游项目经营场所应当同时向其他社会公众开放。
应为事项正反记录核对
-/
def check_4c578a87a59e_44 : Rule :=
  ⟨"接待团队旅游的购物场所、另行付费旅游项目经营场所", .duty, "同时向其他社会公众开放"⟩
theorem rule_4c578a87a59e_44 (e : Evidence) :
    (review check_4c578a87a59e_44 e = present check_4c578a87a59e_44.mode ↔ eligible check_4c578a87a59e_44 e ∧
      e.confirms check_4c578a87a59e_44.conduct = .yes ∧ e.refutes check_4c578a87a59e_44.conduct = .no) ∧
    (review check_4c578a87a59e_44 e = absent check_4c578a87a59e_44.mode ↔ eligible check_4c578a87a59e_44 e ∧
      e.confirms check_4c578a87a59e_44.conduct = .no ∧ e.refutes check_4c578a87a59e_44.conduct = .yes) ∧
    (review check_4c578a87a59e_44 e = .conflict ↔ eligible check_4c578a87a59e_44 e ∧
      e.confirms check_4c578a87a59e_44.conduct = .yes ∧ e.refutes check_4c578a87a59e_44.conduct = .yes) :=
  outcomes check_4c578a87a59e_44 e
example : tests check_4c578a87a59e_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十三条（节选）　生产企业应当将有关情况报送市生态环境部门。
应为事项正反记录核对
-/
def check_bb673a918136_13 : Rule :=
  ⟨"生产企业", .duty, "将有关情况报送市生态环境部门"⟩
theorem rule_bb673a918136_13 (e : Evidence) :
    (review check_bb673a918136_13 e = present check_bb673a918136_13.mode ↔ eligible check_bb673a918136_13 e ∧
      e.confirms check_bb673a918136_13.conduct = .yes ∧ e.refutes check_bb673a918136_13.conduct = .no) ∧
    (review check_bb673a918136_13 e = absent check_bb673a918136_13.mode ↔ eligible check_bb673a918136_13 e ∧
      e.confirms check_bb673a918136_13.conduct = .no ∧ e.refutes check_bb673a918136_13.conduct = .yes) ∧
    (review check_bb673a918136_13 e = .conflict ↔ eligible check_bb673a918136_13 e ∧
      e.confirms check_bb673a918136_13.conduct = .yes ∧ e.refutes check_bb673a918136_13.conduct = .yes) :=
  outcomes check_bb673a918136_13 e
example : tests check_bb673a918136_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三条（节选）　永定河保护应当坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动、绿色、清洁、安全的河。
应为事项正反记录核对
-/
def check_a1d28a3cc3d7_3 : Rule :=
  ⟨"永定河保护", .duty, "坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动、绿色、清洁、安全的河"⟩
theorem rule_a1d28a3cc3d7_3 (e : Evidence) :
    (review check_a1d28a3cc3d7_3 e = present check_a1d28a3cc3d7_3.mode ↔ eligible check_a1d28a3cc3d7_3 e ∧
      e.confirms check_a1d28a3cc3d7_3.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_3.conduct = .no) ∧
    (review check_a1d28a3cc3d7_3 e = absent check_a1d28a3cc3d7_3.mode ↔ eligible check_a1d28a3cc3d7_3 e ∧
      e.confirms check_a1d28a3cc3d7_3.conduct = .no ∧ e.refutes check_a1d28a3cc3d7_3.conduct = .yes) ∧
    (review check_a1d28a3cc3d7_3 e = .conflict ↔ eligible check_a1d28a3cc3d7_3 e ∧
      e.confirms check_a1d28a3cc3d7_3.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_3.conduct = .yes) :=
  outcomes check_a1d28a3cc3d7_3 e
example : tests check_a1d28a3cc3d7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十六条（节选）　市、有关区人民政府应当在满足防洪要求、岸线保护前提下，科学布局流域滨水空间基础设施、公共服务设施和商业配套设施建设，系统构建公园、绿地、绿道、水域等公共空间，强化水岸慢行系统联通和绿化美化，促进滨水空间开放共享和水岸经济融合发展。
应为事项正反记录核对
-/
def check_a1d28a3cc3d7_16 : Rule :=
  ⟨"市、有关区人民政府", .duty, "在满足防洪要求、岸线保护前提下，科学布局流域滨水空间基础设施、公共服务设施和商业配套设施建设，系统构建公园、绿地、绿道、水域等公共空间，强化水岸慢行系统联通和绿化美化，促进滨水空间开放共享和水岸经济融合发展"⟩
theorem rule_a1d28a3cc3d7_16 (e : Evidence) :
    (review check_a1d28a3cc3d7_16 e = present check_a1d28a3cc3d7_16.mode ↔ eligible check_a1d28a3cc3d7_16 e ∧
      e.confirms check_a1d28a3cc3d7_16.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_16.conduct = .no) ∧
    (review check_a1d28a3cc3d7_16 e = absent check_a1d28a3cc3d7_16.mode ↔ eligible check_a1d28a3cc3d7_16 e ∧
      e.confirms check_a1d28a3cc3d7_16.conduct = .no ∧ e.refutes check_a1d28a3cc3d7_16.conduct = .yes) ∧
    (review check_a1d28a3cc3d7_16 e = .conflict ↔ eligible check_a1d28a3cc3d7_16 e ∧
      e.confirms check_a1d28a3cc3d7_16.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_16.conduct = .yes) :=
  outcomes check_a1d28a3cc3d7_16 e
example : tests check_a1d28a3cc3d7_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十五条（节选）　市、有关区人民政府及其有关部门应当按照本市有关规划的要求，在永定河流域采取封育保护、自然修复、水土流失综合治理、生态清洁小流域建设等措施，涵养水源，预防和减轻水土流失。
应为事项正反记录核对
-/
def check_a1d28a3cc3d7_35 : Rule :=
  ⟨"市、有关区人民政府及其有关部门", .duty, "按照本市有关规划的要求，在永定河流域采取封育保护、自然修复、水土流失综合治理、生态清洁小流域建设等措施，涵养水源，预防和减轻水土流失"⟩
theorem rule_a1d28a3cc3d7_35 (e : Evidence) :
    (review check_a1d28a3cc3d7_35 e = present check_a1d28a3cc3d7_35.mode ↔ eligible check_a1d28a3cc3d7_35 e ∧
      e.confirms check_a1d28a3cc3d7_35.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_35.conduct = .no) ∧
    (review check_a1d28a3cc3d7_35 e = absent check_a1d28a3cc3d7_35.mode ↔ eligible check_a1d28a3cc3d7_35 e ∧
      e.confirms check_a1d28a3cc3d7_35.conduct = .no ∧ e.refutes check_a1d28a3cc3d7_35.conduct = .yes) ∧
    (review check_a1d28a3cc3d7_35 e = .conflict ↔ eligible check_a1d28a3cc3d7_35 e ∧
      e.confirms check_a1d28a3cc3d7_35.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_35.conduct = .yes) :=
  outcomes check_a1d28a3cc3d7_35 e
example : tests check_a1d28a3cc3d7_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十七条（节选）　市、有关区人民政府及其有关部门应当结合西山永定河文化带建设，对永定河流域的历史文化资源加强保护和利用，统筹推进流域环境整治、设施建设、产业发展与遗产保护、文化挖掘、文脉传承。
应为事项正反记录核对
-/
def check_a1d28a3cc3d7_47 : Rule :=
  ⟨"市、有关区人民政府及其有关部门", .duty, "结合西山永定河文化带建设，对永定河流域的历史文化资源加强保护和利用，统筹推进流域环境整治、设施建设、产业发展与遗产保护、文化挖掘、文脉传承"⟩
theorem rule_a1d28a3cc3d7_47 (e : Evidence) :
    (review check_a1d28a3cc3d7_47 e = present check_a1d28a3cc3d7_47.mode ↔ eligible check_a1d28a3cc3d7_47 e ∧
      e.confirms check_a1d28a3cc3d7_47.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_47.conduct = .no) ∧
    (review check_a1d28a3cc3d7_47 e = absent check_a1d28a3cc3d7_47.mode ↔ eligible check_a1d28a3cc3d7_47 e ∧
      e.confirms check_a1d28a3cc3d7_47.conduct = .no ∧ e.refutes check_a1d28a3cc3d7_47.conduct = .yes) ∧
    (review check_a1d28a3cc3d7_47 e = .conflict ↔ eligible check_a1d28a3cc3d7_47 e ∧
      e.confirms check_a1d28a3cc3d7_47.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_47.conduct = .yes) :=
  outcomes check_a1d28a3cc3d7_47 e
example : tests check_a1d28a3cc3d7_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十五条（节选）　有关区人民政府及其部门应当与毗邻行政区域就防洪减灾、水生态保护、行政执法、产业协同等事项加强沟通协商。
应为事项正反记录核对
-/
def check_a1d28a3cc3d7_55 : Rule :=
  ⟨"有关区人民政府及其部门", .duty, "与毗邻行政区域就防洪减灾、水生态保护、行政执法、产业协同等事项加强沟通协商"⟩
theorem rule_a1d28a3cc3d7_55 (e : Evidence) :
    (review check_a1d28a3cc3d7_55 e = present check_a1d28a3cc3d7_55.mode ↔ eligible check_a1d28a3cc3d7_55 e ∧
      e.confirms check_a1d28a3cc3d7_55.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_55.conduct = .no) ∧
    (review check_a1d28a3cc3d7_55 e = absent check_a1d28a3cc3d7_55.mode ↔ eligible check_a1d28a3cc3d7_55 e ∧
      e.confirms check_a1d28a3cc3d7_55.conduct = .no ∧ e.refutes check_a1d28a3cc3d7_55.conduct = .yes) ∧
    (review check_a1d28a3cc3d7_55 e = .conflict ↔ eligible check_a1d28a3cc3d7_55 e ∧
      e.confirms check_a1d28a3cc3d7_55.conduct = .yes ∧ e.refutes check_a1d28a3cc3d7_55.conduct = .yes) :=
  outcomes check_a1d28a3cc3d7_55 e
example : tests check_a1d28a3cc3d7_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十八条（节选）　测绘单位不得将承包的测绘项目转包。
禁止事项正反记录核对
-/
def check_c48ba73bd3a9_28 : Rule :=
  ⟨"测绘单位", .ban, "将承包的测绘项目转包"⟩
theorem rule_c48ba73bd3a9_28 (e : Evidence) :
    (review check_c48ba73bd3a9_28 e = present check_c48ba73bd3a9_28.mode ↔ eligible check_c48ba73bd3a9_28 e ∧
      e.confirms check_c48ba73bd3a9_28.conduct = .yes ∧ e.refutes check_c48ba73bd3a9_28.conduct = .no) ∧
    (review check_c48ba73bd3a9_28 e = absent check_c48ba73bd3a9_28.mode ↔ eligible check_c48ba73bd3a9_28 e ∧
      e.confirms check_c48ba73bd3a9_28.conduct = .no ∧ e.refutes check_c48ba73bd3a9_28.conduct = .yes) ∧
    (review check_c48ba73bd3a9_28 e = .conflict ↔ eligible check_c48ba73bd3a9_28 e ∧
      e.confirms check_c48ba73bd3a9_28.conduct = .yes ∧ e.refutes check_c48ba73bd3a9_28.conduct = .yes) :=
  outcomes check_c48ba73bd3a9_28 e
example : tests check_c48ba73bd3a9_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第二十九条（节选）　在本市行政区域内完成的测绘项目，测绘项目出资人或者承担各级财政投资的测绘项目的单位，应当限期向市测绘行政主管部门汇交测绘成果资料。
应为事项正反记录核对
-/
def check_c48ba73bd3a9_29 : Rule :=
  ⟨"在本市行政区域内完成的测绘项目，测绘项目出资人或者承担各级财政投资的测绘项目的单位，", .duty, "限期向市测绘行政主管部门汇交测绘成果资料"⟩
theorem rule_c48ba73bd3a9_29 (e : Evidence) :
    (review check_c48ba73bd3a9_29 e = present check_c48ba73bd3a9_29.mode ↔ eligible check_c48ba73bd3a9_29 e ∧
      e.confirms check_c48ba73bd3a9_29.conduct = .yes ∧ e.refutes check_c48ba73bd3a9_29.conduct = .no) ∧
    (review check_c48ba73bd3a9_29 e = absent check_c48ba73bd3a9_29.mode ↔ eligible check_c48ba73bd3a9_29 e ∧
      e.confirms check_c48ba73bd3a9_29.conduct = .no ∧ e.refutes check_c48ba73bd3a9_29.conduct = .yes) ∧
    (review check_c48ba73bd3a9_29 e = .conflict ↔ eligible check_c48ba73bd3a9_29 e ∧
      e.confirms check_c48ba73bd3a9_29.conduct = .yes ∧ e.refutes check_c48ba73bd3a9_29.conduct = .yes) :=
  outcomes check_c48ba73bd3a9_29 e
example : tests check_c48ba73bd3a9_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十二条（节选）　市、有关区人民政府应当采取措施发展壮大农村集体经济，建立现代农业产业体系、生产体系和经营体系，培育新型农业经营主体，实现农户生产和现代农业发展有机衔接，促进农村一二三产业融合发展。
应为事项正反记录核对
-/
def check_3c0366df0d92_32 : Rule :=
  ⟨"市、有关区人民政府", .duty, "采取措施发展壮大农村集体经济，建立现代农业产业体系、生产体系和经营体系，培育新型农业经营主体，实现农户生产和现代农业发展有机衔接，促进农村一二三产业融合发展"⟩
theorem rule_3c0366df0d92_32 (e : Evidence) :
    (review check_3c0366df0d92_32 e = present check_3c0366df0d92_32.mode ↔ eligible check_3c0366df0d92_32 e ∧
      e.confirms check_3c0366df0d92_32.conduct = .yes ∧ e.refutes check_3c0366df0d92_32.conduct = .no) ∧
    (review check_3c0366df0d92_32 e = absent check_3c0366df0d92_32.mode ↔ eligible check_3c0366df0d92_32 e ∧
      e.confirms check_3c0366df0d92_32.conduct = .no ∧ e.refutes check_3c0366df0d92_32.conduct = .yes) ∧
    (review check_3c0366df0d92_32 e = .conflict ↔ eligible check_3c0366df0d92_32 e ∧
      e.confirms check_3c0366df0d92_32.conduct = .yes ∧ e.refutes check_3c0366df0d92_32.conduct = .yes) :=
  outcomes check_3c0366df0d92_32 e
example : tests check_3c0366df0d92_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第五十一条（节选）　对突破生态保护红线、挤占生态空间、解决突出环境问题不力的责任人员，有关部门应当严肃问责、终身追责。
应为事项正反记录核对
-/
def check_3c0366df0d92_51 : Rule :=
  ⟨"对突破生态保护红线、挤占生态空间、解决突出环境问题不力的责任人员，有关部门", .duty, "严肃问责、终身追责"⟩
theorem rule_3c0366df0d92_51 (e : Evidence) :
    (review check_3c0366df0d92_51 e = present check_3c0366df0d92_51.mode ↔ eligible check_3c0366df0d92_51 e ∧
      e.confirms check_3c0366df0d92_51.conduct = .yes ∧ e.refutes check_3c0366df0d92_51.conduct = .no) ∧
    (review check_3c0366df0d92_51 e = absent check_3c0366df0d92_51.mode ↔ eligible check_3c0366df0d92_51 e ∧
      e.confirms check_3c0366df0d92_51.conduct = .no ∧ e.refutes check_3c0366df0d92_51.conduct = .yes) ∧
    (review check_3c0366df0d92_51 e = .conflict ↔ eligible check_3c0366df0d92_51 e ∧
      e.confirms check_3c0366df0d92_51.conduct = .yes ∧ e.refutes check_3c0366df0d92_51.conduct = .yes) :=
  outcomes check_3c0366df0d92_51 e
example : tests check_3c0366df0d92_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f009362fd5
原文节选
第十八条（节选）　卫生计生行政部门接到报告后，应当及时调查处理。
应为事项正反记录核对
-/
def check_9760137ced04_18 : Rule :=
  ⟨"卫生计生行政部门接到报告后，", .duty, "及时调查处理"⟩
theorem rule_9760137ced04_18 (e : Evidence) :
    (review check_9760137ced04_18 e = present check_9760137ced04_18.mode ↔ eligible check_9760137ced04_18 e ∧
      e.confirms check_9760137ced04_18.conduct = .yes ∧ e.refutes check_9760137ced04_18.conduct = .no) ∧
    (review check_9760137ced04_18 e = absent check_9760137ced04_18.mode ↔ eligible check_9760137ced04_18 e ∧
      e.confirms check_9760137ced04_18.conduct = .no ∧ e.refutes check_9760137ced04_18.conduct = .yes) ∧
    (review check_9760137ced04_18 e = .conflict ↔ eligible check_9760137ced04_18 e ∧
      e.confirms check_9760137ced04_18.conduct = .yes ∧ e.refutes check_9760137ced04_18.conduct = .yes) :=
  outcomes check_9760137ced04_18 e
example : tests check_9760137ced04_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第四条（节选）　科普活动应当坚持经常性和群众性的原则，结合首都经济、社会发展的需要以及群众工作、生活的实际，充分利用各种现代化手段，通过多种渠道、多种形式、多个层次开展。
应为事项正反记录核对
-/
def check_d02355c26278_4 : Rule :=
  ⟨"科普活动", .duty, "坚持经常性和群众性的原则，结合首都经济、社会发展的需要以及群众工作、生活的实际，充分利用各种现代化手段，通过多种渠道、多种形式、多个层次开展"⟩
theorem rule_d02355c26278_4 (e : Evidence) :
    (review check_d02355c26278_4 e = present check_d02355c26278_4.mode ↔ eligible check_d02355c26278_4 e ∧
      e.confirms check_d02355c26278_4.conduct = .yes ∧ e.refutes check_d02355c26278_4.conduct = .no) ∧
    (review check_d02355c26278_4 e = absent check_d02355c26278_4.mode ↔ eligible check_d02355c26278_4 e ∧
      e.confirms check_d02355c26278_4.conduct = .no ∧ e.refutes check_d02355c26278_4.conduct = .yes) ∧
    (review check_d02355c26278_4 e = .conflict ↔ eligible check_d02355c26278_4 e ∧
      e.confirms check_d02355c26278_4.conduct = .yes ∧ e.refutes check_d02355c26278_4.conduct = .yes) :=
  outcomes check_d02355c26278_4 e
example : tests check_d02355c26278_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十四条（节选）　本市各级机关、国有企业、事业单位、人民团体和群众团体应当按照统一部署，组织职工参加突发公共卫生事件应对工作。
应为事项正反记录核对
-/
def check_d0d3c410d074_54 : Rule :=
  ⟨"本市各级机关、国有企业、事业单位、人民团体和群众团体", .duty, "按照统一部署，组织职工参加突发公共卫生事件应对工作"⟩
theorem rule_d0d3c410d074_54 (e : Evidence) :
    (review check_d0d3c410d074_54 e = present check_d0d3c410d074_54.mode ↔ eligible check_d0d3c410d074_54 e ∧
      e.confirms check_d0d3c410d074_54.conduct = .yes ∧ e.refutes check_d0d3c410d074_54.conduct = .no) ∧
    (review check_d0d3c410d074_54 e = absent check_d0d3c410d074_54.mode ↔ eligible check_d0d3c410d074_54 e ∧
      e.confirms check_d0d3c410d074_54.conduct = .no ∧ e.refutes check_d0d3c410d074_54.conduct = .yes) ∧
    (review check_d0d3c410d074_54 e = .conflict ↔ eligible check_d0d3c410d074_54 e ∧
      e.confirms check_d0d3c410d074_54.conduct = .yes ∧ e.refutes check_d0d3c410d074_54.conduct = .yes) :=
  outcomes check_d0d3c410d074_54 e
example : tests check_d0d3c410d074_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第二十一条（节选）　国家机关、社会团体、企业事业单位及其他组织应当关心职工的精神健康，普及精神卫生知识，创造有利于职工身心健康的工作环境，提高职工的精神健康水平。
应为事项正反记录核对
-/
def check_20a816d10e6c_21 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位及其他组织", .duty, "关心职工的精神健康，普及精神卫生知识，创造有利于职工身心健康的工作环境，提高职工的精神健康水平"⟩
theorem rule_20a816d10e6c_21 (e : Evidence) :
    (review check_20a816d10e6c_21 e = present check_20a816d10e6c_21.mode ↔ eligible check_20a816d10e6c_21 e ∧
      e.confirms check_20a816d10e6c_21.conduct = .yes ∧ e.refutes check_20a816d10e6c_21.conduct = .no) ∧
    (review check_20a816d10e6c_21 e = absent check_20a816d10e6c_21.mode ↔ eligible check_20a816d10e6c_21 e ∧
      e.confirms check_20a816d10e6c_21.conduct = .no ∧ e.refutes check_20a816d10e6c_21.conduct = .yes) ∧
    (review check_20a816d10e6c_21 e = .conflict ↔ eligible check_20a816d10e6c_21 e ∧
      e.confirms check_20a816d10e6c_21.conduct = .yes ∧ e.refutes check_20a816d10e6c_21.conduct = .yes) :=
  outcomes check_20a816d10e6c_21 e
example : tests check_20a816d10e6c_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十七条（节选）　市和区、县人民政府统计机构应当根据本市经济社会发展和城市建设管理的需要，加强统计分析和统计资料的利用。
应为事项正反记录核对
-/
def check_a87a2afb3323_27 : Rule :=
  ⟨"市和区、县人民政府统计机构", .duty, "根据本市经济社会发展和城市建设管理的需要，加强统计分析和统计资料的利用"⟩
theorem rule_a87a2afb3323_27 (e : Evidence) :
    (review check_a87a2afb3323_27 e = present check_a87a2afb3323_27.mode ↔ eligible check_a87a2afb3323_27 e ∧
      e.confirms check_a87a2afb3323_27.conduct = .yes ∧ e.refutes check_a87a2afb3323_27.conduct = .no) ∧
    (review check_a87a2afb3323_27 e = absent check_a87a2afb3323_27.mode ↔ eligible check_a87a2afb3323_27 e ∧
      e.confirms check_a87a2afb3323_27.conduct = .no ∧ e.refutes check_a87a2afb3323_27.conduct = .yes) ∧
    (review check_a87a2afb3323_27 e = .conflict ↔ eligible check_a87a2afb3323_27 e ∧
      e.confirms check_a87a2afb3323_27.conduct = .yes ∧ e.refutes check_a87a2afb3323_27.conduct = .yes) :=
  outcomes check_a87a2afb3323_27 e
example : tests check_a87a2afb3323_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十三条（节选）　影响管道、线路、交通等公共设施使用和安全的树木，管护单位应当按照树木修剪规范及时修剪。
应为事项正反记录核对
-/
def check_0073d439641f_43 : Rule :=
  ⟨"影响管道、线路、交通等公共设施使用和安全的树木，管护单位", .duty, "按照树木修剪规范及时修剪"⟩
theorem rule_0073d439641f_43 (e : Evidence) :
    (review check_0073d439641f_43 e = present check_0073d439641f_43.mode ↔ eligible check_0073d439641f_43 e ∧
      e.confirms check_0073d439641f_43.conduct = .yes ∧ e.refutes check_0073d439641f_43.conduct = .no) ∧
    (review check_0073d439641f_43 e = absent check_0073d439641f_43.mode ↔ eligible check_0073d439641f_43 e ∧
      e.confirms check_0073d439641f_43.conduct = .no ∧ e.refutes check_0073d439641f_43.conduct = .yes) ∧
    (review check_0073d439641f_43 e = .conflict ↔ eligible check_0073d439641f_43 e ∧
      e.confirms check_0073d439641f_43.conduct = .yes ∧ e.refutes check_0073d439641f_43.conduct = .yes) :=
  outcomes check_0073d439641f_43 e
example : tests check_0073d439641f_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第十四条（节选）　街道办事处应当根据辖区基本公共服务需求，按照市、区人民政府基本公共服务规划和服务标准，推进基本公共服务均等化，统筹基层服务资源，引导社会力量参与。
应为事项正反记录核对
-/
def check_bb64a57ec8c1_14 : Rule :=
  ⟨"街道办事处", .duty, "根据辖区基本公共服务需求，按照市、区人民政府基本公共服务规划和服务标准，推进基本公共服务均等化，统筹基层服务资源，引导社会力量参与"⟩
theorem rule_bb64a57ec8c1_14 (e : Evidence) :
    (review check_bb64a57ec8c1_14 e = present check_bb64a57ec8c1_14.mode ↔ eligible check_bb64a57ec8c1_14 e ∧
      e.confirms check_bb64a57ec8c1_14.conduct = .yes ∧ e.refutes check_bb64a57ec8c1_14.conduct = .no) ∧
    (review check_bb64a57ec8c1_14 e = absent check_bb64a57ec8c1_14.mode ↔ eligible check_bb64a57ec8c1_14 e ∧
      e.confirms check_bb64a57ec8c1_14.conduct = .no ∧ e.refutes check_bb64a57ec8c1_14.conduct = .yes) ∧
    (review check_bb64a57ec8c1_14 e = .conflict ↔ eligible check_bb64a57ec8c1_14 e ∧
      e.confirms check_bb64a57ec8c1_14.conduct = .yes ∧ e.refutes check_bb64a57ec8c1_14.conduct = .yes) :=
  outcomes check_bb64a57ec8c1_14 e
example : tests check_bb64a57ec8c1_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第四十四条（节选）　街道办事处应当按照区人民政府规定，邀请辖区单位、居民代表、人大代表和政协委员对区人民政府工作部门进行评价，评价结果作为年度绩效考评和提出人事任免意见建议的重要参考依据。
应为事项正反记录核对
-/
def check_bb64a57ec8c1_44 : Rule :=
  ⟨"街道办事处", .duty, "按照区人民政府规定，邀请辖区单位、居民代表、人大代表和政协委员对区人民政府工作部门进行评价，评价结果作为年度绩效考评和提出人事任免意见建议的重要参考依据"⟩
theorem rule_bb64a57ec8c1_44 (e : Evidence) :
    (review check_bb64a57ec8c1_44 e = present check_bb64a57ec8c1_44.mode ↔ eligible check_bb64a57ec8c1_44 e ∧
      e.confirms check_bb64a57ec8c1_44.conduct = .yes ∧ e.refutes check_bb64a57ec8c1_44.conduct = .no) ∧
    (review check_bb64a57ec8c1_44 e = absent check_bb64a57ec8c1_44.mode ↔ eligible check_bb64a57ec8c1_44 e ∧
      e.confirms check_bb64a57ec8c1_44.conduct = .no ∧ e.refutes check_bb64a57ec8c1_44.conduct = .yes) ∧
    (review check_bb64a57ec8c1_44 e = .conflict ↔ eligible check_bb64a57ec8c1_44 e ∧
      e.confirms check_bb64a57ec8c1_44.conduct = .yes ∧ e.refutes check_bb64a57ec8c1_44.conduct = .yes) :=
  outcomes check_bb64a57ec8c1_44 e
example : tests check_bb64a57ec8c1_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第五条（节选）　本市道路运输管理应当依法、公开、公平、公正、高效、便民。
应为事项正反记录核对
-/
def check_80728dd05c7f_5 : Rule :=
  ⟨"本市道路运输管理", .duty, "依法、公开、公平、公正、高效、便民"⟩
theorem rule_80728dd05c7f_5 (e : Evidence) :
    (review check_80728dd05c7f_5 e = present check_80728dd05c7f_5.mode ↔ eligible check_80728dd05c7f_5 e ∧
      e.confirms check_80728dd05c7f_5.conduct = .yes ∧ e.refutes check_80728dd05c7f_5.conduct = .no) ∧
    (review check_80728dd05c7f_5 e = absent check_80728dd05c7f_5.mode ↔ eligible check_80728dd05c7f_5 e ∧
      e.confirms check_80728dd05c7f_5.conduct = .no ∧ e.refutes check_80728dd05c7f_5.conduct = .yes) ∧
    (review check_80728dd05c7f_5 e = .conflict ↔ eligible check_80728dd05c7f_5 e ∧
      e.confirms check_80728dd05c7f_5.conduct = .yes ∧ e.refutes check_80728dd05c7f_5.conduct = .yes) :=
  outcomes check_80728dd05c7f_5 e
example : tests check_80728dd05c7f_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十二条（节选）　市、有关区文化和旅游部门应当会同相关部门整合长城沿线文旅资源，创新景区联动机制，设计培育长城主题线路，完善旅游服务设施，促进农文旅融合发展。
应为事项正反记录核对
-/
def check_d89de885c8e2_32 : Rule :=
  ⟨"市、有关区文化和旅游部门", .duty, "会同相关部门整合长城沿线文旅资源，创新景区联动机制，设计培育长城主题线路，完善旅游服务设施，促进农文旅融合发展"⟩
theorem rule_d89de885c8e2_32 (e : Evidence) :
    (review check_d89de885c8e2_32 e = present check_d89de885c8e2_32.mode ↔ eligible check_d89de885c8e2_32 e ∧
      e.confirms check_d89de885c8e2_32.conduct = .yes ∧ e.refutes check_d89de885c8e2_32.conduct = .no) ∧
    (review check_d89de885c8e2_32 e = absent check_d89de885c8e2_32.mode ↔ eligible check_d89de885c8e2_32 e ∧
      e.confirms check_d89de885c8e2_32.conduct = .no ∧ e.refutes check_d89de885c8e2_32.conduct = .yes) ∧
    (review check_d89de885c8e2_32 e = .conflict ↔ eligible check_d89de885c8e2_32 e ∧
      e.confirms check_d89de885c8e2_32.conduct = .yes ∧ e.refutes check_d89de885c8e2_32.conduct = .yes) :=
  outcomes check_d89de885c8e2_32 e
example : tests check_d89de885c8e2_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第十四条（节选）　协商代表应当保守在集体协商过程中知悉的用人单位的商业秘密。
应为事项正反记录核对
-/
def check_6c4a53bd9021_14 : Rule :=
  ⟨"协商代表", .duty, "保守在集体协商过程中知悉的用人单位的商业秘密"⟩
theorem rule_6c4a53bd9021_14 (e : Evidence) :
    (review check_6c4a53bd9021_14 e = present check_6c4a53bd9021_14.mode ↔ eligible check_6c4a53bd9021_14 e ∧
      e.confirms check_6c4a53bd9021_14.conduct = .yes ∧ e.refutes check_6c4a53bd9021_14.conduct = .no) ∧
    (review check_6c4a53bd9021_14 e = absent check_6c4a53bd9021_14.mode ↔ eligible check_6c4a53bd9021_14 e ∧
      e.confirms check_6c4a53bd9021_14.conduct = .no ∧ e.refutes check_6c4a53bd9021_14.conduct = .yes) ∧
    (review check_6c4a53bd9021_14 e = .conflict ↔ eligible check_6c4a53bd9021_14 e ∧
      e.confirms check_6c4a53bd9021_14.conduct = .yes ∧ e.refutes check_6c4a53bd9021_14.conduct = .yes) :=
  outcomes check_6c4a53bd9021_14 e
example : tests check_6c4a53bd9021_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第三十七条（节选）　市、区文化和旅游主管部门应当会同经济信息化、财政等部门，根据历史文化名城保护的需要，将具有历史传承和地方特色、与古都文化和京味文化联系紧密的传统工艺代表性项目列入传统工艺振兴目录，在扩大传承人队伍、提高产品整体品质、拓宽销售渠道等方面予以重点支持。
应为事项正反记录核对
-/
def check_b5d83e6244aa_37 : Rule :=
  ⟨"市、区文化和旅游主管部门", .duty, "会同经济信息化、财政等部门，根据历史文化名城保护的需要，将具有历史传承和地方特色、与古都文化和京味文化联系紧密的传统工艺代表性项目列入传统工艺振兴目录，在扩大传承人队伍、提高产品整体品质、拓宽销售渠道等方面予以重点支持"⟩
theorem rule_b5d83e6244aa_37 (e : Evidence) :
    (review check_b5d83e6244aa_37 e = present check_b5d83e6244aa_37.mode ↔ eligible check_b5d83e6244aa_37 e ∧
      e.confirms check_b5d83e6244aa_37.conduct = .yes ∧ e.refutes check_b5d83e6244aa_37.conduct = .no) ∧
    (review check_b5d83e6244aa_37 e = absent check_b5d83e6244aa_37.mode ↔ eligible check_b5d83e6244aa_37 e ∧
      e.confirms check_b5d83e6244aa_37.conduct = .no ∧ e.refutes check_b5d83e6244aa_37.conduct = .yes) ∧
    (review check_b5d83e6244aa_37 e = .conflict ↔ eligible check_b5d83e6244aa_37 e ∧
      e.confirms check_b5d83e6244aa_37.conduct = .yes ∧ e.refutes check_b5d83e6244aa_37.conduct = .yes) :=
  outcomes check_b5d83e6244aa_37 e
example : tests check_b5d83e6244aa_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

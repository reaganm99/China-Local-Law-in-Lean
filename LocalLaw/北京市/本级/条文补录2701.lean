import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十二条（节选）　市和区人民政府及有关部门依法设立的创业投资引导资金和基金，应当采取阶段参股、跟进投资、风险补助等多种方式，支持专利产业化和商用化。
明示途径核对
-/
def check_a8bf81800eda_42 : Rule := ⟨"市和区人民政府及有关部门依法设立的创业投资引导资金和基金，", .means, "采取", "阶段参股、跟进投资、风险补助等多种方式", "支持专利产业化和商用化"⟩
theorem rule_a8bf81800eda_42 (e : Evidence) :
    review check_a8bf81800eda_42 e = .met ↔ fulfilled check_a8bf81800eda_42 e :=
  met_iff check_a8bf81800eda_42 e
example : tests check_a8bf81800eda_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十七条（节选）　市、涉农区人民政府应当立足乡村区位条件、资源禀赋、产业基础，引导符合北京城市功能定位的产业在乡村布局，
结合情形核对
-/
def check_9233738b5baf_17 : Rule := ⟨"市、涉农区人民政府", .circumstance, "立足", "乡村区位条件、资源禀赋、产业基础", "引导符合北京城市功能定位的产业在乡村布局"⟩
theorem rule_9233738b5baf_17 (e : Evidence) :
    review check_9233738b5baf_17 e = .met ↔ fulfilled check_9233738b5baf_17 e :=
  met_iff check_9233738b5baf_17 e
example : tests check_9233738b5baf_17 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第十条（节选）　市人民政府应当依照有关法律法规规定，将预算决算、税收、政府债务等财政预算事项报常务委员会备案。
遵照依据核对
-/
def check_c1a93b6a9d2c_10 : Rule := ⟨"市人民政府", .source, "依照", "有关法律法规规定", "将预算决算、税收、政府债务等财政预算事项报常务委员会备案"⟩
theorem rule_c1a93b6a9d2c_10 (e : Evidence) :
    review check_c1a93b6a9d2c_10 e = .met ↔ fulfilled check_c1a93b6a9d2c_10 e :=
  met_iff check_c1a93b6a9d2c_10 e
example : tests check_c1a93b6a9d2c_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十一条（节选）　报表应当根据各类国有资产的性质和特点，反映国有资产价值和实物等方面的存量和变动情况。
遵照依据核对
-/
def check_c1a93b6a9d2c_61 : Rule := ⟨"报表", .source, "根据", "各类国有资产的性质和特点", "反映国有资产价值和实物等方面的存量和变动情况"⟩
theorem rule_c1a93b6a9d2c_61 (e : Evidence) :
    review check_c1a93b6a9d2c_61 e = .met ↔ fulfilled check_c1a93b6a9d2c_61 e :=
  met_iff check_c1a93b6a9d2c_61 e
example : tests check_c1a93b6a9d2c_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十三条（节选）　私营个体经济协会是依法登记的社会团体，应当依照章程开展活动，
遵照依据核对
-/
def check_30c186e41709_33 : Rule := ⟨"私营个体经济协会是依法登记的社会团体，", .source, "依照", "章程", "开展活动"⟩
theorem rule_30c186e41709_33 (e : Evidence) :
    review check_30c186e41709_33 e = .met ↔ fulfilled check_30c186e41709_33 e :=
  met_iff check_30c186e41709_33 e
example : tests check_30c186e41709_33 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第七条（节选）　市、区人民政府应当按照国家和本市有关规定，对在科技成果转化活动中做出突出贡献的组织和个人予以表彰和奖励。
遵照依据核对
-/
def check_832c2986d018_7 : Rule := ⟨"市、区人民政府", .source, "按照", "国家和本市有关规定", "对在科技成果转化活动中做出突出贡献的组织和个人予以表彰和奖励"⟩
theorem rule_832c2986d018_7 (e : Evidence) :
    review check_832c2986d018_7 e = .met ↔ fulfilled check_832c2986d018_7 e :=
  met_iff check_832c2986d018_7 e
example : tests check_832c2986d018_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十三条（节选）　对依法应当通过诉讼、仲裁、行政复议等法定途径解决的信访请求，
明示途径核对
-/
def check_dc11849470fc_23 : Rule := ⟨"对依法", .means, "通过", "诉讼、仲裁、行政复议等法定途径", "解决的信访请求"⟩
theorem rule_dc11849470fc_23 (e : Evidence) :
    review check_dc11849470fc_23 e = .met ↔ fulfilled check_dc11849470fc_23 e :=
  met_iff check_dc11849470fc_23 e
example : tests check_dc11849470fc_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第三十四条（节选）　单位和个人举办、参加全民健身活动，应当按照小型多样、因地制宜、科学文明的原则，遵守健身活动场所的规章制度，
遵照依据核对
-/
def check_a0ef8dd9b933_34 : Rule := ⟨"单位和个人举办、参加全民健身活动，", .source, "按照", "小型多样、因地制宜、科学文明的原则", "遵守健身活动场所的规章制度"⟩
theorem rule_a0ef8dd9b933_34 (e : Evidence) :
    review check_a0ef8dd9b933_34 e = .met ↔ fulfilled check_a0ef8dd9b933_34 e :=
  met_iff check_a0ef8dd9b933_34 e
example : tests check_a0ef8dd9b933_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三条（节选）　本市应当按照保护历史文化名城和建设现代化国际大都市的要求，规划、建设、管理公园，
遵照依据核对
-/
def check_ddf273c16e37_3 : Rule := ⟨"本市", .source, "按照", "保护历史文化名城和建设现代化国际大都市的要求", "规划、建设、管理公园"⟩
theorem rule_ddf273c16e37_3 (e : Evidence) :
    review check_ddf273c16e37_3 e = .met ↔ fulfilled check_ddf273c16e37_3 e :=
  met_iff check_ddf273c16e37_3 e
example : tests check_ddf273c16e37_3 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十七条（节选）　公园周边建设工程应当与公园景观相协调。
协调关系核对
-/
def check_ddf273c16e37_27 : Rule := ⟨"公园周边建设工程", .relation, "与", "公园景观", "相协调"⟩
theorem rule_ddf273c16e37_27 (e : Evidence) :
    review check_ddf273c16e37_27 e = .met ↔ fulfilled check_ddf273c16e37_27 e :=
  met_iff check_ddf273c16e37_27 e
example : tests check_ddf273c16e37_27 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十九条（节选）　历史名园周边建设控制地带内的建筑高度、形式、体量、色彩必须与公园景观相协调。
协调关系核对
-/
def check_ddf273c16e37_29 : Rule := ⟨"历史名园周边建设控制地带内的建筑高度、形式、体量、色彩", .relation, "与", "公园景观", "相协调"⟩
theorem rule_ddf273c16e37_29 (e : Evidence) :
    review check_ddf273c16e37_29 e = .met ↔ fulfilled check_ddf273c16e37_29 e :=
  met_iff check_ddf273c16e37_29 e
example : tests check_ddf273c16e37_29 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十三条（节选）　交通标志、标线等公路交通安全设施，应当按照国家和本市有关标准设置，
遵照依据核对
-/
def check_45c91a7b44e6_13 : Rule := ⟨"交通标志、标线等公路交通安全设施，", .source, "按照", "国家和本市有关标准", "设置"⟩
theorem rule_45c91a7b44e6_13 (e : Evidence) :
    review check_45c91a7b44e6_13 e = .met ↔ fulfilled check_45c91a7b44e6_13 e :=
  met_iff check_45c91a7b44e6_13 e
example : tests check_45c91a7b44e6_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十六条（节选）　公路养护大修工程、中修工程应当通过招标方式确定养护作业单位；
明示途径核对
-/
def check_45c91a7b44e6_16 : Rule := ⟨"公路养护大修工程、中修工程", .means, "通过", "招标方式", "确定养护作业单位"⟩
theorem rule_45c91a7b44e6_16 (e : Evidence) :
    review check_45c91a7b44e6_16 e = .met ↔ fulfilled check_45c91a7b44e6_16 e :=
  met_iff check_45c91a7b44e6_16 e
example : tests check_45c91a7b44e6_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第十三条（节选）　编制立法规划和立法计划，应当与国家的立法规划、立法计划相协调，
协调关系核对
-/
def check_8d2ac0144783_13 : Rule := ⟨"编制立法规划和立法计划，", .relation, "与", "国家的立法规划、立法计划", "相协调"⟩
theorem rule_8d2ac0144783_13 (e : Evidence) :
    review check_8d2ac0144783_13 e = .met ↔ fulfilled check_8d2ac0144783_13 e :=
  met_iff check_8d2ac0144783_13 e
example : tests check_8d2ac0144783_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十条（节选）　图书馆应当根据图书馆事业发展和自身业务要求，定期对业务人员进行培训。
遵照依据核对
-/
def check_f4d13b260f20_20 : Rule := ⟨"图书馆", .source, "根据", "图书馆事业发展和自身业务要求", "定期对业务人员进行培训"⟩
theorem rule_f4d13b260f20_20 (e : Evidence) :
    review check_f4d13b260f20_20 e = .met ↔ fulfilled check_f4d13b260f20_20 e :=
  met_iff check_f4d13b260f20_20 e
example : tests check_f4d13b260f20_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四条（节选）　城市总体规划实施遇有重大事项，应当依照相关规定经首都规划建设委员会审议，
遵照依据核对
-/
def check_6265f046b122_4 : Rule := ⟨"城市总体规划实施遇有重大事项，", .source, "依照", "相关规定经首都规划", "建设委员会审议"⟩
theorem rule_6265f046b122_4 (e : Evidence) :
    review check_6265f046b122_4 e = .met ↔ fulfilled check_6265f046b122_4 e :=
  met_iff check_6265f046b122_4 e
example : tests check_6265f046b122_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第六条（节选）　明确具体部门主管本区城市更新工作，其他各有关部门应当按照职能分工推进实施城市更新工作。
遵照依据核对
-/
def check_491eeed24ef3_6 : Rule := ⟨"明确具体部门主管本区城市更新工作，其他各有关部门", .source, "按照", "职能分工", "推进实施城市更新工作"⟩
theorem rule_491eeed24ef3_6 (e : Evidence) :
    review check_491eeed24ef3_6 e = .met ↔ fulfilled check_491eeed24ef3_6 e :=
  met_iff check_491eeed24ef3_6 e
example : tests check_491eeed24ef3_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第七条（节选）　基本农田划定方案应当根据国务院批准的北京城市总体规划制定，
遵照依据核对
-/
def check_afff081e271e_7 : Rule := ⟨"基本农田划定方案", .source, "根据", "国务院批准的北京城市总体规划", "制定"⟩
theorem rule_afff081e271e_7 (e : Evidence) :
    review check_afff081e271e_7 e = .met ↔ fulfilled check_afff081e271e_7 e :=
  met_iff check_afff081e271e_7 e
example : tests check_afff081e271e_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第七十九条（节选）　进行房屋建筑、市政基础设施施工、河道整治、建筑物拆除、物料运输和堆放、园林绿化等活动，应当采取措施，防止产生扬尘污染。
明示途径核对
-/
def check_070b03337fb1_79 : Rule := ⟨"进行房屋建筑、市政基础设施施工、河道整治、建筑物拆除、物料运输和堆放、园林绿化等活动，", .means, "采取", "措施", "防止产生扬尘污染"⟩
theorem rule_070b03337fb1_79 (e : Evidence) :
    review check_070b03337fb1_79 e = .met ↔ fulfilled check_070b03337fb1_79 e :=
  met_iff check_070b03337fb1_79 e
example : tests check_070b03337fb1_79 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第四十四条（节选）　相关重点行业、领域、区域生产经营单位在重要会议、重大活动、应对重大突发事件以及国家法定节假日期间，应当采取措施，加强隐患排查治理、应急值守、物资储备等。
明示途径核对
-/
def check_714a6aeecc12_44 : Rule := ⟨"相关重点行业、领域、区域生产经营单位在重要会议、重大活动、应对重大突发事件以及国家法定节假日期间，", .means, "采取", "措施", "加强隐患排查治理、应急值守、物资储备等"⟩
theorem rule_714a6aeecc12_44 (e : Evidence) :
    review check_714a6aeecc12_44 e = .met ↔ fulfilled check_714a6aeecc12_44 e :=
  met_iff check_714a6aeecc12_44 e
example : tests check_714a6aeecc12_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
原文节选
第五十条（节选）　常务委员会和乡、民族乡、镇的人民代表大会主席团，应当通过多种方式宣传代表依法履职、发挥作用的典型事迹，
明示途径核对
-/
def check_c2c574d595ee_50 : Rule := ⟨"常务委员会和乡、民族乡、镇的人民代表大会主席团，", .means, "通过", "多种方式", "宣传代表依法履职、发挥作用的典型事迹"⟩
theorem rule_c2c574d595ee_50 (e : Evidence) :
    review check_c2c574d595ee_50 e = .met ↔ fulfilled check_c2c574d595ee_50 e :=
  met_iff check_c2c574d595ee_50 e
example : tests check_c2c574d595ee_50 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第二十八条（节选）　市和区市场监督管理、财政、发展改革、商务、税务、科学技术、规划和自然资源、生态环境、交通、园林绿化、水务、文化和旅游、知识产权等行政管理部门应当依据各自职责，对农民专业合作社建设和发展给予指导、扶持和服务。
遵照依据核对
-/
def check_964a54902e2e_28 : Rule := ⟨"市和区市场监督管理、财政、发展改革、商务、税务、科学技术、规划和自然资源、生态环境、交通、园林绿化、水务、文化和旅游、知识产权等行政管理部门", .source, "依据", "各自职责", "对农民专业合作社建设和发展给予指导、扶持和服务"⟩
theorem rule_964a54902e2e_28 (e : Evidence) :
    review check_964a54902e2e_28 e = .met ↔ fulfilled check_964a54902e2e_28 e :=
  met_iff check_964a54902e2e_28 e
example : tests check_964a54902e2e_28 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第八条（节选）　负有国防教育职责的部门在全民国防教育日，应当采取多种形式组织开展国防教育活动。
明示途径核对
-/
def check_18b6bf551313_8 : Rule := ⟨"负有国防教育职责的部门在全民国防教育日，", .means, "采取", "多种形式", "组织开展国防教育活动"⟩
theorem rule_18b6bf551313_8 (e : Evidence) :
    review check_18b6bf551313_8 e = .met ↔ fulfilled check_18b6bf551313_8 e :=
  met_iff check_18b6bf551313_8 e
example : tests check_18b6bf551313_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十二条（节选）　各单位职工代表大会中女代表的比例应当与本单位女职工占职工总人数的比例相适应。
适应关系核对
-/
def check_608c67bfe4b5_12 : Rule := ⟨"各单位职工代表大会中女代表的比例", .relation, "与", "本单位女职工占职工总人数的比例", "相适应"⟩
theorem rule_608c67bfe4b5_12 (e : Evidence) :
    review check_608c67bfe4b5_12 e = .met ↔ fulfilled check_608c67bfe4b5_12 e :=
  met_iff check_608c67bfe4b5_12 e
example : tests check_608c67bfe4b5_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第八条（节选）　气象设施建设规划应当与城乡规划相衔接。
衔接关系核对
-/
def check_de0bb4aa3ade_8 : Rule := ⟨"气象设施建设规划", .relation, "与", "城乡规划", "相衔接"⟩
theorem rule_de0bb4aa3ade_8 (e : Evidence) :
    review check_de0bb4aa3ade_8 e = .met ↔ fulfilled check_de0bb4aa3ade_8 e :=
  met_iff check_de0bb4aa3ade_8 e
example : tests check_de0bb4aa3ade_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
原文节选
第三条（节选）　根据节约水资源、促进首都高质量发展的要求，北京城市总体规划、国民经济和社会发展规划和计划应当与水资源条件相适应，
适应关系核对
-/
def check_2799126a165f_3 : Rule := ⟨"根据节约水资源、促进首都高质量发展的要求，北京城市总体规划、国民经济和社会发展规划和计划", .relation, "与", "水资源条件", "相适应"⟩
theorem rule_2799126a165f_3 (e : Evidence) :
    review check_2799126a165f_3 e = .met ↔ fulfilled check_2799126a165f_3 e :=
  met_iff check_2799126a165f_3 e
example : tests check_2799126a165f_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十二条（节选）　矿山开采必须按照《矿山安全法》和《实施条例》的规定，具备保障安全生产的条件。
遵照依据核对
-/
def check_290ebfbcc630_12 : Rule := ⟨"矿山开采", .source, "按照", "《矿山安全法》和《实施条例》的规定", "具备保障安全生产的条件"⟩
theorem rule_290ebfbcc630_12 (e : Evidence) :
    review check_290ebfbcc630_12 e = .met ↔ fulfilled check_290ebfbcc630_12 e :=
  met_iff check_290ebfbcc630_12 e
example : tests check_290ebfbcc630_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十一条（节选）　有关通信运营单位应当采取措施，确保应急指挥通信畅通。
明示途径核对
-/
def check_c747a087ce4a_51 : Rule := ⟨"有关通信运营单位", .means, "采取", "措施", "确保应急指挥通信畅通"⟩
theorem rule_c747a087ce4a_51 (e : Evidence) :
    review check_c747a087ce4a_51 e = .met ↔ fulfilled check_c747a087ce4a_51 e :=
  met_iff check_c747a087ce4a_51 e
example : tests check_c747a087ce4a_51 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第六十一条（节选）　市和区、县人民政府应当根据损失评估情况和有关规定，对受突发事件影响较大的地区和行业给予费用减免、贷款贴息、财政资助等政策扶持，
遵照依据核对
-/
def check_c747a087ce4a_61 : Rule := ⟨"市和区、县人民政府", .source, "根据", "损失评估情况和有关规定", "对受突发事件影响较大的地区和行业给予费用减免、贷款贴息、财政资助等政策扶持"⟩
theorem rule_c747a087ce4a_61 (e : Evidence) :
    review check_c747a087ce4a_61 e = .met ↔ fulfilled check_c747a087ce4a_61 e :=
  met_iff check_c747a087ce4a_61 e
example : tests check_c747a087ce4a_61 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十条（节选）　节能目标、节能考核评价标准应当结合各区发展水平、区域功能定位和各类能耗所占比重等因素，科学合理地制定。
结合情形核对
-/
def check_5f0023bddd78_10 : Rule := ⟨"节能目标、节能考核评价标准", .circumstance, "结合", "各区发展水平、区域功能定位和各类能耗所占比重等因素", "科学合理地制定"⟩
theorem rule_5f0023bddd78_10 (e : Evidence) :
    review check_5f0023bddd78_10 e = .met ↔ fulfilled check_5f0023bddd78_10 e :=
  met_iff check_5f0023bddd78_10 e
example : tests check_5f0023bddd78_10 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第十三条（节选）　固定资产投资项目的施工单位、监理单位和建设单位，应当按照审查合格的施工图设计文件进行施工、监理和竣工验收。
遵照依据核对
-/
def check_5f0023bddd78_13 : Rule := ⟨"固定资产投资项目的施工单位、监理单位和建设单位，", .source, "按照", "审查合格的施工图设计文件", "进行施工、监理和竣工验收"⟩
theorem rule_5f0023bddd78_13 (e : Evidence) :
    review check_5f0023bddd78_13 e = .met ↔ fulfilled check_5f0023bddd78_13 e :=
  met_iff check_5f0023bddd78_13 e
example : tests check_5f0023bddd78_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四条（节选）　本市道路交通安全管理工作应当与经济建设和社会发展、城市布局和交通需求相适应。
适应关系核对
-/
def check_b63be49b9f98_4 : Rule := ⟨"本市道路交通安全管理工作", .relation, "与", "经济建设和社会发展、城市布局和交通需求", "相适应"⟩
theorem rule_b63be49b9f98_4 (e : Evidence) :
    review check_b63be49b9f98_4 e = .met ↔ fulfilled check_b63be49b9f98_4 e :=
  met_iff check_b63be49b9f98_4 e
example : tests check_b63be49b9f98_4 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十六条（节选）　机动车所有人、管理人和驾驶人应当按照机动车国家安全技术标准和本市有关规定，对车辆进行维修和保养，
遵照依据核对
-/
def check_b63be49b9f98_16 : Rule := ⟨"机动车所有人、管理人和驾驶人", .source, "按照", "机动车国家安全技术标准和本市有关规定", "对车辆进行维修和保养"⟩
theorem rule_b63be49b9f98_16 (e : Evidence) :
    review check_b63be49b9f98_16 e = .met ↔ fulfilled check_b63be49b9f98_16 e :=
  met_iff check_b63be49b9f98_16 e
example : tests check_b63be49b9f98_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十三条（节选）　新建小区和其他新建、改建、扩建的建设项目，建设单位应当采取滞洪、蓄洪措施，严格控制入河排水量。
明示途径核对
-/
def check_48a8b1488034_23 : Rule := ⟨"新建小区和其他新建、改建、扩建的建设项目，建设单位", .means, "采取", "滞洪、蓄洪措施", "严格控制入河排水量"⟩
theorem rule_48a8b1488034_23 (e : Evidence) :
    review check_48a8b1488034_23 e = .met ↔ fulfilled check_48a8b1488034_23 e :=
  met_iff check_48a8b1488034_23 e
example : tests check_48a8b1488034_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十条（节选）　新建、扩建、改建建设工程应当按照国家和本市规定的抗震设防要求进行建设。
遵照依据核对
-/
def check_a031177a6e8e_10 : Rule := ⟨"新建、扩建、改建建设工程", .source, "按照", "国家和本市规定的抗震设防要求", "进行建设"⟩
theorem rule_a031177a6e8e_10 (e : Evidence) :
    review check_a031177a6e8e_10 e = .met ↔ fulfilled check_a031177a6e8e_10 e :=
  met_iff check_a031177a6e8e_10 e
example : tests check_a031177a6e8e_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第十六条（节选）　本市各级人民政府对人均收入低于所在区农村人均收入水平的民族乡、村，应当采取措施予以扶持。
明示途径核对
-/
def check_3a418b23f3a3_16 : Rule := ⟨"本市各级人民政府对人均收入低于所在区农村人均收入水平的民族乡、村，", .means, "采取", "措施", "予以扶持"⟩
theorem rule_3a418b23f3a3_16 (e : Evidence) :
    review check_3a418b23f3a3_16 e = .met ↔ fulfilled check_3a418b23f3a3_16 e :=
  met_iff check_3a418b23f3a3_16 e
example : tests check_3a418b23f3a3_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a7e65224
原文节选
第二十一条（节选）　本市中等学校、高等院校应当按照国家和本市有关规定，对少数民族考生在录取标准和条件方面给予适当照顾。
遵照依据核对
-/
def check_3a418b23f3a3_21 : Rule := ⟨"本市中等学校、高等院校", .source, "按照", "国家和本市有关规定", "对少数民族考生在录取标准和条件方面给予适当照顾"⟩
theorem rule_3a418b23f3a3_21 (e : Evidence) :
    review check_3a418b23f3a3_21 e = .met ↔ fulfilled check_3a418b23f3a3_21 e :=
  met_iff check_3a418b23f3a3_21 e
example : tests check_3a418b23f3a3_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十条（节选）　建设单位应当按照建设工程质量要求、技术标准，工程造价管理规定和工程计价依据，
遵照依据核对
-/
def check_635dcb8af2d1_60 : Rule := ⟨"建设单位", .source, "按照", "建设工程质量要求、技术标准", "工程造价管理规定和工程计价依据"⟩
theorem rule_635dcb8af2d1_60 (e : Evidence) :
    review check_635dcb8af2d1_60 e = .met ↔ fulfilled check_635dcb8af2d1_60 e :=
  met_iff check_635dcb8af2d1_60 e
example : tests check_635dcb8af2d1_60 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c8313ebbb3884
原文节选
第三十九条（节选）　中标人应当按照合同约定履行义务，
遵照依据核对
-/
def check_2acedd4bc502_39 : Rule := ⟨"中标人", .source, "按照", "合同约定", "履行义务"⟩
theorem rule_2acedd4bc502_39 (e : Evidence) :
    review check_2acedd4bc502_39 e = .met ↔ fulfilled check_2acedd4bc502_39 e :=
  met_iff check_2acedd4bc502_39 e
example : tests check_2acedd4bc502_39 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第三条（节选）　文明行为促进工作应当与首都城市战略定位相符合，
符合关系核对
-/
def check_f169fc7964b5_3 : Rule := ⟨"文明行为促进工作", .relation, "与", "首都城市战略定位", "相符合"⟩
theorem rule_f169fc7964b5_3 (e : Evidence) :
    review check_f169fc7964b5_3 e = .met ↔ fulfilled check_f169fc7964b5_3 e :=
  met_iff check_f169fc7964b5_3 e
example : tests check_f169fc7964b5_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第二十四条（节选）　举办有视力、听力残疾人参加的会议和公共活动，举办单位应当根据需要提供实时字幕、手语、解说等服务。
遵照依据核对
-/
def check_79c697495497_24 : Rule := ⟨"举办有视力、听力残疾人参加的会议和公共活动，举办单位", .source, "根据", "需要", "提供实时字幕、手语、解说等服务"⟩
theorem rule_79c697495497_24 (e : Evidence) :
    review check_79c697495497_24 e = .met ↔ fulfilled check_79c697495497_24 e :=
  met_iff check_79c697495497_24 e
example : tests check_79c697495497_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第十一条（节选）　在本市注册登记的重型柴油车、重型燃气车和在用的非道路移动机械，以及长期在本市行政区域内行驶的外埠重型柴油车、重型燃气车，应当按照规定安装远程排放管理车载终端，
遵照依据核对
-/
def check_bb673a918136_11 : Rule := ⟨"在本市注册登记的重型柴油车、重型燃气车和在用的非道路移动机械，以及长期在本市行政区域内行驶的外埠重型柴油车、重型燃气车，", .source, "按照", "规定", "安装远程排放管理车载终端"⟩
theorem rule_bb673a918136_11 (e : Evidence) :
    review check_bb673a918136_11 e = .met ↔ fulfilled check_bb673a918136_11 e :=
  met_iff check_bb673a918136_11 e
example : tests check_bb673a918136_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第七条（节选）　市人民政府应当根据本市水环境保护目标制定考核评价指标，
遵照依据核对
-/
def check_c07088b7d566_7 : Rule := ⟨"市人民政府", .source, "根据", "本市水环境", "保护目标制定考核评价指标"⟩
theorem rule_c07088b7d566_7 (e : Evidence) :
    review check_c07088b7d566_7 e = .met ↔ fulfilled check_c07088b7d566_7 e :=
  met_iff check_c07088b7d566_7 e
example : tests check_c07088b7d566_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第十条（节选）　新闻媒体应当采取多种形式加强永定河保护的宣传，
明示途径核对
-/
def check_a1d28a3cc3d7_10 : Rule := ⟨"新闻媒体", .means, "采取", "多种形式", "加强永定河保护的宣传"⟩
theorem rule_a1d28a3cc3d7_10 (e : Evidence) :
    review check_a1d28a3cc3d7_10 e = .met ↔ fulfilled check_a1d28a3cc3d7_10 e :=
  met_iff check_a1d28a3cc3d7_10 e
example : tests check_a1d28a3cc3d7_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第十六条（节选）　市测绘行政主管部门应当根据本市实际情况确定基本比例尺地形图更新周期。
遵照依据核对
-/
def check_c48ba73bd3a9_16 : Rule := ⟨"市测绘行政主管部门", .source, "根据", "本市实际情况", "确定基本比例尺地形图更新周期"⟩
theorem rule_c48ba73bd3a9_16 (e : Evidence) :
    review check_c48ba73bd3a9_16 e = .met ↔ fulfilled check_c48ba73bd3a9_16 e :=
  met_iff check_c48ba73bd3a9_16 e
example : tests check_c48ba73bd3a9_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第二十五条（节选）　公园、广场、景区、交通枢纽等公共场所应当结合自身实际，为献血宣传活动提供便利。
结合情形核对
-/
def check_04091771d681_25 : Rule := ⟨"公园、广场、景区、交通枢纽等公共场所", .circumstance, "结合", "自身实际", "为献血宣传活动提供便利"⟩
theorem rule_04091771d681_25 (e : Evidence) :
    review check_04091771d681_25 e = .met ↔ fulfilled check_04091771d681_25 e :=
  met_iff check_04091771d681_25 e
example : tests check_04091771d681_25 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第二十八条（节选）　报刊、广播、电视、互联网等媒体应当通过专题专栏、公益广告、科普节目等方式开展献血公益宣传，
明示途径核对
-/
def check_04091771d681_28 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .means, "通过", "专题专栏、公益广告、科普节目等方式", "开展献血公益宣传"⟩
theorem rule_04091771d681_28 (e : Evidence) :
    review check_04091771d681_28 e = .met ↔ fulfilled check_04091771d681_28 e :=
  met_iff check_04091771d681_28 e
example : tests check_04091771d681_28 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第二十二条（节选）　在生态涵养区从事开发土地、筑坝、修路、建设等活动的，应当采取措施保护生态环境，
明示途径核对
-/
def check_3c0366df0d92_22 : Rule := ⟨"在生态涵养区从事开发土地、筑坝、修路、建设等活动的，", .means, "采取", "措施", "保护生态环境"⟩
theorem rule_3c0366df0d92_22 (e : Evidence) :
    review check_3c0366df0d92_22 e = .met ↔ fulfilled check_3c0366df0d92_22 e :=
  met_iff check_3c0366df0d92_22 e
example : tests check_3c0366df0d92_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第五条（节选）　其他部门应当按照各自职责，相互协调配合，
遵照依据核对
-/
def check_1cbc7a1b3f49_5 : Rule := ⟨"其他部门", .source, "按照", "各自职责", "相互协调配合"⟩
theorem rule_1cbc7a1b3f49_5 (e : Evidence) :
    review check_1cbc7a1b3f49_5 e = .met ↔ fulfilled check_1cbc7a1b3f49_5 e :=
  met_iff check_1cbc7a1b3f49_5 e
example : tests check_1cbc7a1b3f49_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第十条（节选）　市、区人民政府及有关部门应当采取多种形式开展禁毒宣传教育，
明示途径核对
-/
def check_ea0d759128f0_10 : Rule := ⟨"市、区人民政府及有关部门", .means, "采取", "多种形式", "开展禁毒宣传教育"⟩
theorem rule_ea0d759128f0_10 (e : Evidence) :
    review check_ea0d759128f0_10 e = .met ↔ fulfilled check_ea0d759128f0_10 e :=
  met_iff check_ea0d759128f0_10 e
example : tests check_ea0d759128f0_10 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第十七条（节选）　农村地区应当根据当地经济与社会发展的需要，围绕科学生产、文明生活，
遵照依据核对
-/
def check_d02355c26278_17 : Rule := ⟨"农村地区", .source, "根据", "当地经济与社会发展的需要", "围绕科学生产、文明生活"⟩
theorem rule_d02355c26278_17 (e : Evidence) :
    review check_d02355c26278_17 e = .met ↔ fulfilled check_d02355c26278_17 e :=
  met_iff check_d02355c26278_17 e
example : tests check_d02355c26278_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第十三条（节选）　市、区人民政府应当按照国家和本市有关规定，对在突发公共卫生事件应急工作中作出突出贡献的单位和个人给予表彰和奖励。
遵照依据核对
-/
def check_d0d3c410d074_13 : Rule := ⟨"市、区人民政府", .source, "按照", "国家和本市有关规定", "对在突发公共卫生事件应急工作中作出突出贡献的单位和个人给予表彰和奖励"⟩
theorem rule_d0d3c410d074_13 (e : Evidence) :
    review check_d0d3c410d074_13 e = .met ↔ fulfilled check_d0d3c410d074_13 e :=
  met_iff check_d0d3c410d074_13 e
example : tests check_d0d3c410d074_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十六条（节选）　本市各有关单位应当按照国家规定，对参加突发公共卫生事件应急处置的医疗卫生人员和其他相关人员给予补助、补贴，
遵照依据核对
-/
def check_d0d3c410d074_56 : Rule := ⟨"本市各有关单位", .source, "按照", "国家规定", "对参加突发公共卫生事件应急处置的医疗卫生人员和其他相关人员给予补助、补贴"⟩
theorem rule_d0d3c410d074_56 (e : Evidence) :
    review check_d0d3c410d074_56 e = .met ↔ fulfilled check_d0d3c410d074_56 e :=
  met_iff check_d0d3c410d074_56 e
example : tests check_d0d3c410d074_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十五条（节选）　区、县人民政府应当根据本辖区的实际需要，规划和建设社会福利性质的社区康复机构，
遵照依据核对
-/
def check_20a816d10e6c_35 : Rule := ⟨"区、县人民政府", .source, "根据", "本辖区的实际需要", "规划和建设社会福利性质的社区康复机构"⟩
theorem rule_20a816d10e6c_35 (e : Evidence) :
    review check_20a816d10e6c_35 e = .met ↔ fulfilled check_20a816d10e6c_35 e :=
  met_iff check_20a816d10e6c_35 e
example : tests check_20a816d10e6c_35 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十八条（节选）　各级人民政府、各单位应当根据义务植树规划和年度计划，每年安排一定资金用于开展义务植树活动。
遵照依据核对
-/
def check_0073d439641f_38 : Rule := ⟨"各级人民政府、各单位", .source, "根据", "义务植树规划和年度计划", "每年安排一定资金用于开展义务植树活动"⟩
theorem rule_0073d439641f_38 (e : Evidence) :
    review check_0073d439641f_38 e = .met ↔ fulfilled check_0073d439641f_38 e :=
  met_iff check_0073d439641f_38 e
example : tests check_0073d439641f_38 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第六条（节选）　街道办事处应当按照民有所呼、我有所应的要求，细化、落实、创新接诉即办机制，
遵照依据核对
-/
def check_bb64a57ec8c1_6 : Rule := ⟨"街道办事处", .source, "按照", "民有所呼、我有所应的要求", "细化、落实、创新接诉即办机制"⟩
theorem rule_bb64a57ec8c1_6 (e : Evidence) :
    review check_bb64a57ec8c1_6 e = .met ↔ fulfilled check_bb64a57ec8c1_6 e :=
  met_iff check_bb64a57ec8c1_6 e
example : tests check_bb64a57ec8c1_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第七条（节选）　在作出涉及辖区的重大事项、重大决策，以及实施文化服务、便民服务设施等相关规划过程中，应当采取多种形式，听取辖区居民和单位的意见、建议。
明示途径核对
-/
def check_bb64a57ec8c1_7 : Rule := ⟨"在作出涉及辖区的重大事项、重大决策，以及实施文化服务、便民服务设施等相关规划过程中，", .means, "采取", "多种形式", "听取辖区居民和单位的意见、建议"⟩
theorem rule_bb64a57ec8c1_7 (e : Evidence) :
    review check_bb64a57ec8c1_7 e = .met ↔ fulfilled check_bb64a57ec8c1_7 e :=
  met_iff check_bb64a57ec8c1_7 e
example : tests check_bb64a57ec8c1_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第二十九条（节选）　街道办事处应当按照党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系要求，转变治理理念，
遵照依据核对
-/
def check_bb64a57ec8c1_29 : Rule := ⟨"街道办事处", .source, "按照", "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系要求", "转变治理理念"⟩
theorem rule_bb64a57ec8c1_29 (e : Evidence) :
    review check_bb64a57ec8c1_29 e = .met ↔ fulfilled check_bb64a57ec8c1_29 e :=
  met_iff check_bb64a57ec8c1_29 e
example : tests check_bb64a57ec8c1_29 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第十七条（节选）　市、区人民政府及其园林绿化、农业农村、生态环境、卫生健康等有关部门应当采取措施，预防、控制野生动物可能造成的危害，
明示途径核对
-/
def check_57c160480a31_17 : Rule := ⟨"市、区人民政府及其园林绿化、农业农村、生态环境、卫生健康等有关部门", .means, "采取", "措施", "预防、控制野生动物可能造成的危害"⟩
theorem rule_57c160480a31_17 (e : Evidence) :
    review check_57c160480a31_17 e = .met ↔ fulfilled check_57c160480a31_17 e :=
  met_iff check_57c160480a31_17 e
example : tests check_57c160480a31_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第三十五条（节选）　市文物部门应当结合长城点段特色，组织核定解说、标识系统的内容，
结合情形核对
-/
def check_d89de885c8e2_35 : Rule := ⟨"市文物部门", .circumstance, "结合", "长城点段特色", "组织核定解说、标识系统的内容"⟩
theorem rule_d89de885c8e2_35 (e : Evidence) :
    review check_d89de885c8e2_35 e = .met ↔ fulfilled check_d89de885c8e2_35 e :=
  met_iff check_d89de885c8e2_35 e
example : tests check_d89de885c8e2_35 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第十五条（节选）　协商代表的更换应当按照代表产生的程序进行。
遵照依据核对
-/
def check_6c4a53bd9021_15 : Rule := ⟨"协商代表的更换", .source, "按照", "代表产生的程序", "进行"⟩
theorem rule_6c4a53bd9021_15 (e : Evidence) :
    review check_6c4a53bd9021_15 e = .met ↔ fulfilled check_6c4a53bd9021_15 e :=
  met_iff check_6c4a53bd9021_15 e
example : tests check_6c4a53bd9021_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十三条（节选）　非物质文化遗产保护机构、研究机构，文化馆、博物馆、图书馆、科技馆等公共文化设施的运营管理单位，应当根据各自的业务范围，有计划地开展代表性项目的宣传、展示、研究、交流等活动。
遵照依据核对
-/
def check_b5d83e6244aa_43 : Rule := ⟨"非物质文化遗产保护机构、研究机构，文化馆、博物馆、图书馆、科技馆等公共文化设施的运营管理单位，", .source, "根据", "各自的业务范围", "有计划地开展代表性项目的宣传、展示、研究、交流等活动"⟩
theorem rule_b5d83e6244aa_43 (e : Evidence) :
    review check_b5d83e6244aa_43 e = .met ↔ fulfilled check_b5d83e6244aa_43 e :=
  met_iff check_b5d83e6244aa_43 e
example : tests check_b5d83e6244aa_43 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
原文节选
第四十四条（节选）　报刊、广播、电视和互联网媒体等应当通过专题专栏、公益广告等形式，宣传代表性项目，
明示途径核对
-/
def check_b5d83e6244aa_44 : Rule := ⟨"报刊、广播、电视和互联网媒体等", .means, "通过", "专题专栏、公益广告等形式", "宣传代表性项目"⟩
theorem rule_b5d83e6244aa_44 (e : Evidence) :
    review check_b5d83e6244aa_44 e = .met ↔ fulfilled check_b5d83e6244aa_44 e :=
  met_iff check_b5d83e6244aa_44 e
example : tests check_b5d83e6244aa_44 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

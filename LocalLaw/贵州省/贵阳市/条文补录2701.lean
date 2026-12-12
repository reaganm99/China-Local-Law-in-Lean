import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第七条（节选）　教育用地使用权的转让、出租、抵押，应当依照法律规定办理。
遵照依据核对
-/
def check_787828abf0e3_7 : Rule := ⟨"教育用地使用权的转让、出租、抵押，", .source, "依照", "法律规定", "办理"⟩
theorem rule_787828abf0e3_7 (e : Evidence) :
    review check_787828abf0e3_7 e = .met ↔ fulfilled check_787828abf0e3_7 e :=
  met_iff check_787828abf0e3_7 e
example : tests check_787828abf0e3_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第十二条（节选）　卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业应当按照谁主管谁负责、谁提供谁负责、谁运营谁负责的原则，对健康医疗数据进行更新，
遵照依据核对
-/
def check_704c7a13bc7c_12 : Rule := ⟨"卫生健康等有关主管部门、卫生健康机构和健康医疗服务企业", .source, "按照", "谁主管谁负责、谁提供谁负责、谁运营谁负责的原则", "对健康医疗数据进行更新"⟩
theorem rule_704c7a13bc7c_12 (e : Evidence) :
    review check_704c7a13bc7c_12 e = .met ↔ fulfilled check_704c7a13bc7c_12 e :=
  met_iff check_704c7a13bc7c_12 e
example : tests check_704c7a13bc7c_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十七条（节选）　维护管理责任人应当按照有关法律、法规规定和合同约定承担相应维护管理责任，保障建（构）筑物和设施完好有效。
遵照依据核对
-/
def check_6af9e89ced0c_27 : Rule := ⟨"维护管理责任人", .source, "按照", "有关法律、法规规定和合同约定承担相应维护管理责任", "保障建（构）筑物和设施完好有效"⟩
theorem rule_6af9e89ced0c_27 (e : Evidence) :
    review check_6af9e89ced0c_27 e = .met ↔ fulfilled check_6af9e89ced0c_27 e :=
  met_iff check_6af9e89ced0c_27 e
example : tests check_6af9e89ced0c_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第十条（节选）　城市轨道交通规划应当依据本市国民经济和社会发展规划、国土空间总体规划、城市综合交通体系规划和生态环境保护规划等编制，
遵照依据核对
-/
def check_eb030e4753ed_10 : Rule := ⟨"城市轨道交通规划", .source, "依据", "本市国民经济和社会发展规划、国土空间总体规划、城市综合交通体系规划和生态环境", "保护规划等编制"⟩
theorem rule_eb030e4753ed_10 (e : Evidence) :
    review check_eb030e4753ed_10 e = .met ↔ fulfilled check_eb030e4753ed_10 e :=
  met_iff check_eb030e4753ed_10 e
example : tests check_eb030e4753ed_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十四条（节选）　市容环境卫生、发展改革、商务、工业和信息化、住房城乡建设、市场监管、文化和旅游、农业农村、邮政管理等主管部门和机关事务、供销合作等单位，应当结合其服务管理的行业特点，组织实施促进生活垃圾源头减量和资源化利用的政策措施。
结合情形核对
-/
def check_2e9920133357_14 : Rule := ⟨"市容环境卫生、发展改革、商务、工业和信息化、住房城乡建设、市场监管、文化和旅游、农业农村、邮政管理等主管部门和机关事务、供销合作等单位，", .circumstance, "结合", "其服务管理的行业特点", "组织实施促进生活垃圾源头减量和资源化利用的政策措施"⟩
theorem rule_2e9920133357_14 (e : Evidence) :
    review check_2e9920133357_14 e = .met ↔ fulfilled check_2e9920133357_14 e :=
  met_iff check_2e9920133357_14 e
example : tests check_2e9920133357_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市大数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d46ced7a0a
原文节选
第十条（节选）　安全责任单位应当根据数据的生命周期、规模、重要性和本单位的性质、类别、规模等因素，建立安全管理内控制度和支撑保障机制，
遵照依据核对
-/
def check_ff4c707c008f_10 : Rule := ⟨"安全责任单位", .source, "根据", "数据的生命周期、规模、重要性和本单位的性质、类别、规模等因素", "建立安全管理内控制度和支撑保障机制"⟩
theorem rule_ff4c707c008f_10 (e : Evidence) :
    review check_ff4c707c008f_10 e = .met ↔ fulfilled check_ff4c707c008f_10 e :=
  met_iff check_ff4c707c008f_10 e
example : tests check_ff4c707c008f_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第二十一条（节选）　其他区域内，鼓励使用燃气锅炉、电锅炉等清洁能源锅炉，新建燃煤锅炉应当按照国家、省的相关标准执行，
遵照依据核对
-/
def check_660c78b131a2_21 : Rule := ⟨"其他区域内，鼓励使用燃气锅炉、电锅炉等清洁能源锅炉，新建燃煤锅炉", .source, "按照", "国家、省的相关标准", "执行"⟩
theorem rule_660c78b131a2_21 (e : Evidence) :
    review check_660c78b131a2_21 e = .met ↔ fulfilled check_660c78b131a2_21 e :=
  met_iff check_660c78b131a2_21 e
example : tests check_660c78b131a2_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第十四条（节选）　新建、扩建和改建建设工程，设计单位应当按照抗震设防要求以及建筑抗震设计规范、抗震勘察成果文件进行抗震设计。
遵照依据核对
-/
def check_d8e6ea65a6e3_14 : Rule := ⟨"新建、扩建和改建建设工程，设计单位", .source, "按照", "抗震设防要求以及建筑抗震设计", "规范、抗震勘察成果文件进行抗震设计"⟩
theorem rule_d8e6ea65a6e3_14 (e : Evidence) :
    review check_d8e6ea65a6e3_14 e = .met ↔ fulfilled check_d8e6ea65a6e3_14 e :=
  met_iff check_d8e6ea65a6e3_14 e
example : tests check_d8e6ea65a6e3_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a17eb5b0c
原文节选
第十条（节选）　项目建议书、可行性研究报告，应当按照国家规定的格式、内容进行编制。
遵照依据核对
-/
def check_de214a59729b_10 : Rule := ⟨"项目建议书、可行性研究报告，", .source, "按照", "国家规定的格式、内容", "进行编制"⟩
theorem rule_de214a59729b_10 (e : Evidence) :
    review check_de214a59729b_10 e = .met ↔ fulfilled check_de214a59729b_10 e :=
  met_iff check_de214a59729b_10 e
example : tests check_de214a59729b_10 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第十一条（节选）　行政机关应当依照国家、贵州省的政务信息资源目录编制指南以及标准，
遵照依据核对
-/
def check_d1a988b059d1_11 : Rule := ⟨"行政机关", .source, "依照", "国家、贵州省的政务信息资源目录", "编制指南以及标准"⟩
theorem rule_d1a988b059d1_11 (e : Evidence) :
    review check_d1a988b059d1_11 e = .met ↔ fulfilled check_d1a988b059d1_11 e :=
  met_iff check_d1a988b059d1_11 e
example : tests check_d1a988b059d1_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第七条（节选）　有关部门和单位，报刊、广播电视、网络等媒体应当采取多种形式，积极宣传殡葬改革，
明示途径核对
-/
def check_db227fe0cec8_7 : Rule := ⟨"有关部门和单位，报刊、广播电视、网络等媒体", .means, "采取", "多种形式", "积极宣传殡葬改革"⟩
theorem rule_db227fe0cec8_7 (e : Evidence) :
    review check_db227fe0cec8_7 e = .met ↔ fulfilled check_db227fe0cec8_7 e :=
  met_iff check_db227fe0cec8_7 e
example : tests check_db227fe0cec8_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第五条（节选）　房地产行政主管部门，应当根据物业的共用设施设备、建筑物规模、社区建设等情况，划分物业管理区域。
遵照依据核对
-/
def check_749d199b07f2_5 : Rule := ⟨"房地产行政主管部门，", .source, "根据", "物业的共用设施设备、建筑物规模、社区建设等情况", "划分物业管理区域"⟩
theorem rule_749d199b07f2_5 (e : Evidence) :
    review check_749d199b07f2_5 e = .met ↔ fulfilled check_749d199b07f2_5 e :=
  met_iff check_749d199b07f2_5 e
example : tests check_749d199b07f2_5 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第二条（节选）　环城林带建设、保护，应当按照规划进行，
遵照依据核对
-/
def check_3fda07564dcd_2 : Rule := ⟨"环城林带建设、保护，", .source, "按照", "规划", "进行"⟩
theorem rule_3fda07564dcd_2 (e : Evidence) :
    review check_3fda07564dcd_2 e = .met ↔ fulfilled check_3fda07564dcd_2 e :=
  met_iff check_3fda07564dcd_2 e
example : tests check_3fda07564dcd_2 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第二十一条（节选）　医疗卫生机构、公园、商场、机场、车站、影剧院、体育场馆、旅游景点等公共场所的经营管理单位，应当采用科普橱窗、科普画廊、科普宣传手册、多媒体等方式，开展科普宣传活动。
明示途径核对
-/
def check_c61c8de13d92_21 : Rule := ⟨"医疗卫生机构、公园、商场、机场、车站、影剧院、体育场馆、旅游景点等公共场所的经营管理单位，", .means, "采用", "科普橱窗、科普画廊、科普宣传手册、多媒体等方式", "开展科普宣传活动"⟩
theorem rule_c61c8de13d92_21 (e : Evidence) :
    review check_c61c8de13d92_21 e = .met ↔ fulfilled check_c61c8de13d92_21 e :=
  met_iff check_c61c8de13d92_21 e
example : tests check_c61c8de13d92_21 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第十五条（节选）　划定的生态保护区范围应当与规划蓝线、生态保护红线等国土空间规划管控范围相衔接，
衔接关系核对
-/
def check_97601d8be6a2_15 : Rule := ⟨"划定的生态保护区范围", .relation, "与", "规划蓝线、生态保护红线等国土空间规划管控范围", "相衔接"⟩
theorem rule_97601d8be6a2_15 (e : Evidence) :
    review check_97601d8be6a2_15 e = .met ↔ fulfilled check_97601d8be6a2_15 e :=
  met_iff check_97601d8be6a2_15 e
example : tests check_97601d8be6a2_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

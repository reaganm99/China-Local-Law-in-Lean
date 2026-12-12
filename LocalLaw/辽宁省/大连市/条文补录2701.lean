import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第七条（节选）　发展规划应当与本市综合交通运输、口岸、服务业、制造业、对外经贸与商贸流通、农业农村经济社会发展等专项规划相衔接。
衔接关系核对
-/
def check_a847682e649c_7 : Rule := ⟨"发展规划", .relation, "与", "本市综合交通运输、口岸、服务业、制造业、对外经贸与商贸流通、农业农村经济社会发展等专项规划", "相衔接"⟩
theorem rule_a847682e649c_7 (e : Evidence) :
    review check_a847682e649c_7 e = .met ↔ fulfilled check_a847682e649c_7 e :=
  met_iff check_a847682e649c_7 e
example : tests check_a847682e649c_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连东北亚国际物流中心建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c61d82e672869
原文节选
第八条（节选）　市人民政府发展改革、交通运输、商务等主管部门以及市邮政管理部门应当采取措施，推动运输、仓储、邮政等行业物流基础设施建设的改造升级和联动发展，
明示途径核对
-/
def check_a847682e649c_8 : Rule := ⟨"市人民政府发展改革、交通运输、商务等主管部门以及市邮政管理部门", .means, "采取", "措施", "推动运输、仓储、邮政等行业物流基础设施建设的改造升级和联动发展"⟩
theorem rule_a847682e649c_8 (e : Evidence) :
    review check_a847682e649c_8 e = .met ↔ fulfilled check_a847682e649c_8 e :=
  met_iff check_a847682e649c_8 e
example : tests check_a847682e649c_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连保税区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5875bc1351e
原文节选
第十六条（节选）　管委会应当采用现代信息技术手段，配合有关部门优化监管措施，
明示途径核对
-/
def check_4b01f9299330_16 : Rule := ⟨"管委会", .means, "采用", "现代信息技术手段", "配合有关部门优化监管措施"⟩
theorem rule_4b01f9299330_16 (e : Evidence) :
    review check_4b01f9299330_16 e = .met ↔ fulfilled check_4b01f9299330_16 e :=
  met_iff check_4b01f9299330_16 e
example : tests check_4b01f9299330_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第五十六条（节选）　法制委员会、有关专门委员会和常务委员会工作机构、办事机构，应当根据地方性法规草案的内容，将草案发送相关领域的市人大代表、区（市）县人民代表大会常务委员会、基层立法联系点、地方立法专家顾问、地方立法研究机构以及有关机关、组织征求意见。
遵照依据核对
-/
def check_36c6976a8d08_56 : Rule := ⟨"法制委员会、有关专门委员会和常务委员会工作机构、办事机构，", .source, "根据", "地方性法规草案的内容", "将草案发送相关领域的市人大代表、区（市）县人民代表大会常务委员会、基层立法联系点、地方立法专家顾问、地方立法研究机构以及有关机关、组织征求意见"⟩
theorem rule_36c6976a8d08_56 (e : Evidence) :
    review check_36c6976a8d08_56 e = .met ↔ fulfilled check_36c6976a8d08_56 e :=
  met_iff check_36c6976a8d08_56 e
example : tests check_36c6976a8d08_56 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106875295799d
原文节选
第十四条（节选）　市人大常委会讨论、决定重大事项，应当同审议代表议案、办理代表建议、组织开展代表活动相结合，
结合关系核对
-/
def check_99d4e1d7223e_14 : Rule := ⟨"市人大常委会讨论、决定重大事项，", .relation, "同", "审议代表议案、办理代表建议、组织开展代表活动", "相结合"⟩
theorem rule_99d4e1d7223e_14 (e : Evidence) :
    review check_99d4e1d7223e_14 e = .met ↔ fulfilled check_99d4e1d7223e_14 e :=
  met_iff check_99d4e1d7223e_14 e
example : tests check_99d4e1d7223e_14 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十五条（节选）　华侨子女参加中考、高考，教育主管部门应当按照有关规定执行。
遵照依据核对
-/
def check_54ae7fbd9045_15 : Rule := ⟨"华侨子女参加中考、高考，教育主管部门", .source, "按照", "有关规定", "执行"⟩
theorem rule_54ae7fbd9045_15 (e : Evidence) :
    review check_54ae7fbd9045_15 e = .met ↔ fulfilled check_54ae7fbd9045_15 e :=
  met_iff check_54ae7fbd9045_15 e
example : tests check_54ae7fbd9045_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第十九条（节选）　历史文化风貌区、历史建筑保护规划应当与相对应的详细规划相衔接。
衔接关系核对
-/
def check_2028b2c6187d_19 : Rule := ⟨"历史文化风貌区、历史建筑保护规划", .relation, "与", "相对应的详细规划", "相衔接"⟩
theorem rule_2028b2c6187d_19 (e : Evidence) :
    review check_2028b2c6187d_19 e = .met ↔ fulfilled check_2028b2c6187d_19 e :=
  met_iff check_2028b2c6187d_19 e
example : tests check_2028b2c6187d_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第三十五条（节选）　新建、改建、扩建建筑的高度、体量、色彩等应当与整体风貌相协调。
协调关系核对
-/
def check_2028b2c6187d_35 : Rule := ⟨"新建、改建、扩建建筑的高度、体量、色彩等", .relation, "与", "整体风貌", "相协调"⟩
theorem rule_2028b2c6187d_35 (e : Evidence) :
    review check_2028b2c6187d_35 e = .met ↔ fulfilled check_2028b2c6187d_35 e :=
  met_iff check_2028b2c6187d_35 e
example : tests check_2028b2c6187d_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第二十三条（节选）　分区规划应当依据批准的市级国土空间总体规划进行编制，
遵照依据核对
-/
def check_a10de80f26eb_23 : Rule := ⟨"分区规划", .source, "依据", "批准的市级国土空间总体规划", "进行编制"⟩
theorem rule_a10de80f26eb_23 (e : Evidence) :
    review check_a10de80f26eb_23 e = .met ↔ fulfilled check_a10de80f26eb_23 e :=
  met_iff check_a10de80f26eb_23 e
example : tests check_a10de80f26eb_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第三十二条（节选）　市及区（市）县人民政府应当依据国土空间规划以及国家和省有关规定，对各类自然保护地划定核心保护区和一般控制区。
遵照依据核对
-/
def check_a10de80f26eb_32 : Rule := ⟨"市及区（市）县人民政府", .source, "依据", "国土空间规划以及国家和省有关规定", "对各类自然保护地划定核心保护区和一般控制区"⟩
theorem rule_a10de80f26eb_32 (e : Evidence) :
    review check_a10de80f26eb_32 e = .met ↔ fulfilled check_a10de80f26eb_32 e :=
  met_iff check_a10de80f26eb_32 e
example : tests check_a10de80f26eb_32 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第十三条（节选）　实施行政处罚，应当按照《中华人民共和国行政处罚法》规定的程序执行；
遵照依据核对
-/
def check_fbce7f0e6a3a_13 : Rule := ⟨"实施行政处罚，", .source, "按照", "《中华人民共和国行政处罚法》规定的程序", "执行"⟩
theorem rule_fbce7f0e6a3a_13 (e : Evidence) :
    review check_fbce7f0e6a3a_13 e = .met ↔ fulfilled check_fbce7f0e6a3a_13 e :=
  met_iff check_fbce7f0e6a3a_13 e
example : tests check_fbce7f0e6a3a_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e145f617cf8
原文节选
第二十六条（节选）　施工现场应当采取降尘措施处理，
明示途径核对
-/
def check_9298c057eda6_26 : Rule := ⟨"施工现场", .means, "采取", "降尘措施", "处理"⟩
theorem rule_9298c057eda6_26 (e : Evidence) :
    review check_9298c057eda6_26 e = .met ↔ fulfilled check_9298c057eda6_26 e :=
  met_iff check_9298c057eda6_26 e
example : tests check_9298c057eda6_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第十七条（节选）　从事车辆清洗和修理、废品收购以及水产品经营等易对环境卫生产生影响的活动，应当采取措施防止污水外流和垃圾向外散落，
明示途径核对
-/
def check_48e1b85af5a7_17 : Rule := ⟨"从事车辆清洗和修理、废品收购以及水产品经营等易对环境卫生产生影响的活动，", .means, "采取", "措施", "防止污水外流和垃圾向外散落"⟩
theorem rule_48e1b85af5a7_17 (e : Evidence) :
    review check_48e1b85af5a7_17 e = .met ↔ fulfilled check_48e1b85af5a7_17 e :=
  met_iff check_48e1b85af5a7_17 e
example : tests check_48e1b85af5a7_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8c6cea7ecc
原文节选
第六条（节选）　城市绿化规划，应当根据当地特点，利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件，
遵照依据核对
-/
def check_a3e1d093d421_6 : Rule := ⟨"城市绿化规划，", .source, "根据", "当地特点", "利用原有地形、地貌、水体、植被和历史文化遗址等自然、人文条件"⟩
theorem rule_a3e1d093d421_6 (e : Evidence) :
    review check_a3e1d093d421_6 e = .met ↔ fulfilled check_a3e1d093d421_6 e :=
  met_iff check_a3e1d093d421_6 e
example : tests check_a3e1d093d421_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第三十九条（节选）　新闻媒体应当通过多种形式开展安全生产公益性宣传，
明示途径核对
-/
def check_a35407d43299_39 : Rule := ⟨"新闻媒体", .means, "通过", "多种形式", "开展安全生产公益性宣传"⟩
theorem rule_a35407d43299_39 (e : Evidence) :
    review check_a35407d43299_39 e = .met ↔ fulfilled check_a35407d43299_39 e :=
  met_iff check_a35407d43299_39 e
example : tests check_a35407d43299_39 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8ec69a7f6e
原文节选
第六条（节选）　各级科技计划项目均可进入技术市场公开招标，招标应当按照平等、择优、公正的原则进行。
遵照依据核对
-/
def check_24e467591258_6 : Rule := ⟨"各级科技计划项目均可进入技术市场公开招标，招标", .source, "按照", "平等、择优、公正的原则", "进行"⟩
theorem rule_24e467591258_6 (e : Evidence) :
    review check_24e467591258_6 e = .met ↔ fulfilled check_24e467591258_6 e :=
  met_iff check_24e467591258_6 e
example : tests check_24e467591258_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市推进东北亚国际航运中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b9761740a54
原文节选
第八条（节选）　大连东北亚国际航运中心建设规划应当与国土空间规划相衔接，
衔接关系核对
-/
def check_701ef0267459_8 : Rule := ⟨"大连东北亚国际航运中心建设规划", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_701ef0267459_8 (e : Evidence) :
    review check_701ef0267459_8 e = .met ↔ fulfilled check_701ef0267459_8 e :=
  met_iff check_701ef0267459_8 e
example : tests check_701ef0267459_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第十二条（节选）　市及区（市）县人民政府及其教育主管部门和义务教育学校，应当采取措施解决残疾儿童、少年就学存在的实际困难，
明示途径核对
-/
def check_074fdcd7c4ad_12 : Rule := ⟨"市及区（市）县人民政府及其教育主管部门和义务教育学校，", .means, "采取", "措施", "解决残疾儿童、少年就学存在的实际困难"⟩
theorem rule_074fdcd7c4ad_12 (e : Evidence) :
    review check_074fdcd7c4ad_12 e = .met ↔ fulfilled check_074fdcd7c4ad_12 e :=
  met_iff check_074fdcd7c4ad_12 e
example : tests check_074fdcd7c4ad_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第十一条（节选）　编制区域、流域建设开发利用规划，以及工业、农业、林业、水利、交通、旅游、电力、海洋与渔业等专项规划，应当与气象灾害防御规划相衔接。
衔接关系核对
-/
def check_d349e684a890_11 : Rule := ⟨"编制区域、流域建设开发利用规划，以及工业、农业、林业、水利、交通、旅游、电力、海洋与渔业等专项规划，", .relation, "与", "气象灾害防御规划", "相衔接"⟩
theorem rule_d349e684a890_11 (e : Evidence) :
    review check_d349e684a890_11 e = .met ↔ fulfilled check_d349e684a890_11 e :=
  met_iff check_d349e684a890_11 e
example : tests check_d349e684a890_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十一条（节选）　开办扰动地表、损坏和影响地貌植被等可能造成水土流失的生产建设项目，生产建设单位应当按照水土保持技术规范和标准依法编制水土保持方案，报水行政主管部门审批。
遵照依据核对
-/
def check_fe93f5db987d_21 : Rule := ⟨"开办扰动地表、损坏和影响地貌植被等可能造成水土流失的生产建设项目，生产建设单位", .source, "按照", "水土保持技术规范和标准依法编制水土保持方案", "报水行政主管部门审批"⟩
theorem rule_fe93f5db987d_21 (e : Evidence) :
    review check_fe93f5db987d_21 e = .met ↔ fulfilled check_fe93f5db987d_21 e :=
  met_iff check_fe93f5db987d_21 e
example : tests check_fe93f5db987d_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十二条（节选）　城市市区应当采取植树、种草、固坡和雨水蓄渗、雨水洪水利用等措施，恢复和提高生态系统功能，
明示途径核对
-/
def check_fe93f5db987d_32 : Rule := ⟨"城市市区", .means, "采取", "植树、种草、固坡和雨水蓄渗、雨水洪水利用等措施", "恢复和提高生态系统功能"⟩
theorem rule_fe93f5db987d_32 (e : Evidence) :
    review check_fe93f5db987d_32 e = .met ↔ fulfilled check_fe93f5db987d_32 e :=
  met_iff check_fe93f5db987d_32 e
example : tests check_fe93f5db987d_32 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第十一条（节选）　本市国民经济和社会发展规划以及城市总体规划的编制、重大建设项目布局，应当与当地水资源条件相适应，
适应关系核对
-/
def check_0e48293ea89e_11 : Rule := ⟨"本市国民经济和社会发展规划以及城市总体规划的编制、重大建设项目布局，", .relation, "与", "当地水资源条件", "相适应"⟩
theorem rule_0e48293ea89e_11 (e : Evidence) :
    review check_0e48293ea89e_11 e = .met ↔ fulfilled check_0e48293ea89e_11 e :=
  met_iff check_0e48293ea89e_11 e
example : tests check_0e48293ea89e_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第二十一条（节选）　市、区（市）县及乡（镇）人民政府应当结合本地区海洋自然环境的状况和特点，对受到破坏的具有重要经济、社会价值的海洋生态进行整治和恢复。
结合情形核对
-/
def check_5dad91f0e2d5_21 : Rule := ⟨"市、区（市）县及乡（镇）人民政府", .circumstance, "结合", "本地区海洋自然环境的状况和特点", "对受到破坏的具有重要经济、社会价值的海洋生态进行整治和恢复"⟩
theorem rule_5dad91f0e2d5_21 (e : Evidence) :
    review check_5dad91f0e2d5_21 e = .met ↔ fulfilled check_5dad91f0e2d5_21 e :=
  met_iff check_5dad91f0e2d5_21 e
example : tests check_5dad91f0e2d5_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第九条（节选）　编制湿地保护规划应当与生态环境保护规划、海岸带综合保护与利用总体规划等规划相衔接。
衔接关系核对
-/
def check_417873be954a_9 : Rule := ⟨"编制湿地保护规划", .relation, "与", "生态环境保护规划、海岸带综合保护与利用总体规划等规划", "相衔接"⟩
theorem rule_417873be954a_9 (e : Evidence) :
    review check_417873be954a_9 e = .met ↔ fulfilled check_417873be954a_9 e :=
  met_iff check_417873be954a_9 e
example : tests check_417873be954a_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第三十条（节选）　行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等对社会信用主体实施信用惩戒措施，应当与其违法、违约行为的性质、情节和社会危害程度相适应。
适应关系核对
-/
def check_d15e3820234d_30 : Rule := ⟨"行政机关、法律法规授权的具有管理公共事务职能的组织以及群团组织等对社会信用主体实施信用惩戒措施，", .relation, "与", "其违法、违约行为的性质、情节和社会危害程度", "相适应"⟩
theorem rule_d15e3820234d_30 (e : Evidence) :
    review check_d15e3820234d_30 e = .met ↔ fulfilled check_d15e3820234d_30 e :=
  met_iff check_d15e3820234d_30 e
example : tests check_d15e3820234d_30 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市经营主体服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943f6ebda35ef0
原文节选
第十八条（节选）　市、区（市）县人民政府及其有关部门应当按照构建亲清统一的新型政商关系的要求，畅通政企沟通和联系渠道，
遵照依据核对
-/
def check_7ac28435bc4a_18 : Rule := ⟨"市、区（市）县人民政府及其有关部门", .source, "按照", "构建亲清统一的新型政商关系的要求", "畅通政企沟通和联系渠道"⟩
theorem rule_7ac28435bc4a_18 (e : Evidence) :
    review check_7ac28435bc4a_18 e = .met ↔ fulfilled check_7ac28435bc4a_18 e :=
  met_iff check_7ac28435bc4a_18 e
example : tests check_7ac28435bc4a_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十二条（节选）　邮政企业应当按照国家规定的标准和城市规划的要求设置邮政营业场所、邮政报刊亭、邮筒等邮政设施，
遵照依据核对
-/
def check_282d85aeb833_12 : Rule := ⟨"邮政企业", .source, "按照", "国家规定的标准和城市规划的要求", "设置邮政营业场所、邮政报刊亭、邮筒等邮政设施"⟩
theorem rule_282d85aeb833_12 (e : Evidence) :
    review check_282d85aeb833_12 e = .met ↔ fulfilled check_282d85aeb833_12 e :=
  met_iff check_282d85aeb833_12 e
example : tests check_282d85aeb833_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文节选
第二十五条（节选）　地震灾害发生后，市及区(市)县人民政府应当按照分级响应的原则，启动地震应急预案，
遵照依据核对
-/
def check_ed5be2a05b62_25 : Rule := ⟨"地震灾害发生后，市及区(市)县人民政府", .source, "按照", "分级响应的原则", "启动地震应急预案"⟩
theorem rule_ed5be2a05b62_25 (e : Evidence) :
    review check_ed5be2a05b62_25 e = .met ↔ fulfilled check_ed5be2a05b62_25 e :=
  met_iff check_ed5be2a05b62_25 e
example : tests check_ed5be2a05b62_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

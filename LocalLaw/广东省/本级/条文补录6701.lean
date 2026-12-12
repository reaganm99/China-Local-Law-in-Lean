import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三十八条（节选）　自贸试验区应当开展泛珠三角区域的经贸合作，
同一记录办理事项核对
-/
def check_15853e7aa7af_38 : Rule :=
  ⟨"自贸试验区应当", false, .actCarryOut, "泛珠三角区域的经贸合作"⟩
theorem rule_15853e7aa7af_38 (e : Evidence) :
    review check_15853e7aa7af_38 e = .matched ↔ backed check_15853e7aa7af_38 e :=
  matched_iff check_15853e7aa7af_38 e
example : tests check_15853e7aa7af_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《南沙深化面向世界的粤港澳全面合作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d731aa7db1341
原文节选
第五十一条（节选）　省人民政府、广州市人民政府应当建立有利于南沙深化与港澳合作发展的财政保障体制，
同一记录办理事项核对
-/
def check_c761efce7b55_51 : Rule :=
  ⟨"省人民政府、广州市人民政府应当", false, .actBuild, "有利于南沙深化与港澳合作发展的财政保障体制"⟩
theorem rule_c761efce7b55_51 (e : Evidence) :
    review check_c761efce7b55_51 e = .matched ↔ backed check_c761efce7b55_51 e :=
  matched_iff check_c761efce7b55_51 e
example : tests check_c761efce7b55_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第十一条（节选）　也可以邀请代表，
同一记录可选事项核对
-/
def check_7fc7232fd51f_11 : Rule :=
  ⟨"也可以", true, .actInvite, "代表"⟩
theorem rule_7fc7232fd51f_11 (e : Evidence) :
    review check_7fc7232fd51f_11 e = .matched ↔ backed check_7fc7232fd51f_11 e :=
  matched_iff check_7fc7232fd51f_11 e
example : tests check_7fc7232fd51f_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第九条（节选）　人才培养开发应当遵循人才成长规律，
同一记录办理事项核对
-/
def check_e065a9c9c60c_9 : Rule :=
  ⟨"人才培养开发应当", false, .actFollow, "人才成长规律"⟩
theorem rule_e065a9c9c60c_9 (e : Evidence) :
    review check_e065a9c9c60c_9 e = .matched ↔ backed check_e065a9c9c60c_9 e :=
  matched_iff check_e065a9c9c60c_9 e
example : tests check_e065a9c9c60c_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第二十条（节选）　县级以上人民政府实施的各类人才工程应当安排一定比例名额，
同一记录办理事项核对
-/
def check_e065a9c9c60c_20 : Rule :=
  ⟨"县级以上人民政府实施的各类人才工程应当", false, .actArrange, "一定比例名额"⟩
theorem rule_e065a9c9c60c_20 (e : Evidence) :
    review check_e065a9c9c60c_20 e = .matched ↔ backed check_e065a9c9c60c_20 e :=
  matched_iff check_e065a9c9c60c_20 e
example : tests check_e065a9c9c60c_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十二条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、提议案人或者常务委员会的有关工作部门应当提供有关资料。
同一记录办理事项核对
-/
def check_b244498400a5_22 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、提议案人或者常务委员会的有关工作部门应当", false, .actSupply, "有关资料"⟩
theorem rule_b244498400a5_22 (e : Evidence) :
    review check_b244498400a5_22 e = .matched ↔ backed check_b244498400a5_22 e :=
  matched_iff check_b244498400a5_22 e
example : tests check_b244498400a5_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十九条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构的主管部门以及财政、科学技术等相关部门应当建立有利于促进科技成果转化的绩效考核评价体系和责任追究制度，
同一记录办理事项核对
-/
def check_2f3252d08cc9_19 : Rule :=
  ⟨"利用本省财政性资金设立的高等院校、科学技术研究开发机构的主管部门以及财政、科学技术等相关部门应当", false, .actBuild, "有利于促进科技成果转化的绩效考核评价体系和责任追究制度"⟩
theorem rule_2f3252d08cc9_19 (e : Evidence) :
    review check_2f3252d08cc9_19 e = .matched ↔ backed check_2f3252d08cc9_19 e :=
  matched_iff check_2f3252d08cc9_19 e
example : tests check_2f3252d08cc9_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第十四条（节选）　公共文化设施管理单位应当建立服务公示制度，
同一记录办理事项核对
-/
def check_984b277318d8_14 : Rule :=
  ⟨"公共文化设施管理单位应当", false, .actBuild, "服务公示制度"⟩
theorem rule_984b277318d8_14 (e : Evidence) :
    review check_984b277318d8_14 e = .matched ↔ backed check_984b277318d8_14 e :=
  matched_iff check_984b277318d8_14 e
example : tests check_984b277318d8_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb33e523466
原文节选
第三十七条（节选）　公共图书馆、博物馆、文化馆、美术馆、广播电视传输覆盖网运营单位等公共文化设施管理单位应当建立健全法人治理结构，
同一记录办理事项核对
-/
def check_984b277318d8_37 : Rule :=
  ⟨"公共图书馆、博物馆、文化馆、美术馆、广播电视传输覆盖网运营单位等公共文化设施管理单位应当", false, .actBuildAndImprove, "法人治理结构"⟩
theorem rule_984b277318d8_37 (e : Evidence) :
    review check_984b277318d8_37 e = .matched ↔ backed check_984b277318d8_37 e :=
  matched_iff check_984b277318d8_37 e
example : tests check_984b277318d8_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第三十一条（节选）　有关单位和个人应当配合检查，
同一记录办理事项核对
-/
def check_941dbcbe1aaf_31 : Rule :=
  ⟨"有关单位和个人应当", false, .actAssist, "检查"⟩
theorem rule_941dbcbe1aaf_31 (e : Evidence) :
    review check_941dbcbe1aaf_31 e = .matched ↔ backed check_941dbcbe1aaf_31 e :=
  matched_iff check_941dbcbe1aaf_31 e
example : tests check_941dbcbe1aaf_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第三十条（节选）　紧急抢修的农村公路养护工程可以采取指定施工单位的方式实施。
同一记录可选事项核对
-/
def check_03304b9e1c24_30 : Rule :=
  ⟨"紧急抢修的农村公路养护工程可以", true, .actTake, "指定施工单位的方式实施"⟩
theorem rule_03304b9e1c24_30 (e : Evidence) :
    review check_03304b9e1c24_30 e = .matched ↔ backed check_03304b9e1c24_30 e :=
  matched_iff check_03304b9e1c24_30 e
example : tests check_03304b9e1c24_30 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c9938da466568
原文节选
第二十二条（节选）　经营者对消费者提出的有关商品质量和使用方法等问题，应当作出明确、真实的答复。
同一记录办理事项核对
-/
def check_a240eddbb710_22 : Rule :=
  ⟨"经营者对消费者提出的有关商品质量和使用方法等问题，应当", false, .actRender, "明确、真实的答复"⟩
theorem rule_a240eddbb710_22 (e : Evidence) :
    review check_a240eddbb710_22 e = .matched ↔ backed check_a240eddbb710_22 e :=
  matched_iff check_a240eddbb710_22 e
example : tests check_a240eddbb710_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f8502a3c2a
原文节选
第二十四条（节选）　城镇污水处理设施维护运营单位或者污泥处理处置单位应当建立污泥管理台账，
同一记录办理事项核对
-/
def check_1a1749b365d1_24 : Rule :=
  ⟨"城镇污水处理设施维护运营单位或者污泥处理处置单位应当", false, .actBuild, "污泥管理台账"⟩
theorem rule_1a1749b365d1_24 (e : Evidence) :
    review check_1a1749b365d1_24 e = .matched ↔ backed check_1a1749b365d1_24 e :=
  matched_iff check_1a1749b365d1_24 e
example : tests check_1a1749b365d1_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十九条（节选）　行政区域界位、路、街、巷、住宅区、楼、门、村、交通道路、桥梁、纪念地、文物古迹、风景名胜、台、站、港口、码头、广场、体育场馆和重要自然地理实体等地方应当设置地名标志。
同一记录办理事项核对
-/
def check_de589094c9ee_29 : Rule :=
  ⟨"行政区域界位、路、街、巷、住宅区、楼、门、村、交通道路、桥梁、纪念地、文物古迹、风景名胜、台、站、港口、码头、广场、体育场馆和重要自然地理实体等地方应当", false, .actSetUp, "地名标志"⟩
theorem rule_de589094c9ee_29 (e : Evidence) :
    review check_de589094c9ee_29 e = .matched ↔ backed check_de589094c9ee_29 e :=
  matched_iff check_de589094c9ee_29 e
example : tests check_de589094c9ee_29 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十一条（节选）　有权提出地方性法规案的机关或者人员可以组织起草地方性法规草案。
同一记录可选事项核对
-/
def check_a9ef6a47ad76_21 : Rule :=
  ⟨"有权提出地方性法规案的机关或者人员可以", true, .actOrganize, "起草地方性法规草案"⟩
theorem rule_a9ef6a47ad76_21 (e : Evidence) :
    review check_a9ef6a47ad76_21 e = .matched ↔ backed check_a9ef6a47ad76_21 e :=
  matched_iff check_a9ef6a47ad76_21 e
example : tests check_a9ef6a47ad76_21 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十五条（节选）　专门委员会审议地方性法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_a9ef6a47ad76_55 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_a9ef6a47ad76_55 (e : Evidence) :
    review check_a9ef6a47ad76_55 e = .matched ↔ backed check_a9ef6a47ad76_55 e :=
  matched_iff check_a9ef6a47ad76_55 e
example : tests check_a9ef6a47ad76_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十二条（节选）　法规应当明确规定实施日期。
同一记录办理事项核对
-/
def check_a9ef6a47ad76_112 : Rule :=
  ⟨"法规应当", false, .actSpecify, "规定实施日期"⟩
theorem rule_a9ef6a47ad76_112 (e : Evidence) :
    review check_a9ef6a47ad76_112 e = .matched ↔ backed check_a9ef6a47ad76_112 e :=
  matched_iff check_a9ef6a47ad76_112 e
example : tests check_a9ef6a47ad76_112 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十九条（节选）　城市、县人民政府城乡规划主管部门和镇人民政府应当组织编制重要地块的修建性详细规划，
同一记录办理事项核对
-/
def check_af315c3996bd_19 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门和镇人民政府应当", false, .actOrganize, "编制重要地块的修建性详细规划"⟩
theorem rule_af315c3996bd_19 (e : Evidence) :
    review check_af315c3996bd_19 e = .matched ↔ backed check_af315c3996bd_19 e :=
  matched_iff check_af315c3996bd_19 e
example : tests check_af315c3996bd_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第五十七条（节选）　对纳入保护名录的历史建筑，城市、县人民政府城乡规划主管部门应当划定核心保护范围，
同一记录办理事项核对
-/
def check_af315c3996bd_57 : Rule :=
  ⟨"对纳入保护名录的历史建筑，城市、县人民政府城乡规划主管部门应当", false, .actDemarcate, "核心保护范围"⟩
theorem rule_af315c3996bd_57 (e : Evidence) :
    review check_af315c3996bd_57 e = .matched ↔ backed check_af315c3996bd_57 e :=
  matched_iff check_af315c3996bd_57 e
example : tests check_af315c3996bd_57 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d21c55931da
原文节选
第二十二条（节选）　有条件的地方可以建立健全本地特色风貌林荫路的保护管理制度。
同一记录可选事项核对
-/
def check_1048d414593e_22 : Rule :=
  ⟨"有条件的地方可以", true, .actBuildAndImprove, "本地特色风貌林荫路的保护管理制度"⟩
theorem rule_1048d414593e_22 (e : Evidence) :
    review check_1048d414593e_22 e = .matched ↔ backed check_1048d414593e_22 e :=
  matched_iff check_1048d414593e_22 e
example : tests check_1048d414593e_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第七条（节选）　各级人民政府及其有关部门和社会团体、学校、新闻媒体、基层群众性自治组织等应当开展大气污染防治法律、法规的宣传教育，
同一记录办理事项核对
-/
def check_2365ca7868c5_7 : Rule :=
  ⟨"各级人民政府及其有关部门和社会团体、学校、新闻媒体、基层群众性自治组织等应当", false, .actCarryOut, "大气污染防治法律、法规的宣传教育"⟩
theorem rule_2365ca7868c5_7 (e : Evidence) :
    review check_2365ca7868c5_7 e = .matched ↔ backed check_2365ca7868c5_7 e :=
  matched_iff check_2365ca7868c5_7 e
example : tests check_2365ca7868c5_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第三条（节选）　人民调解应当遵循自愿平等、及时便民、尊重当事人权利以及不违背法律、法规和国家政策的原则。
同一记录办理事项核对
-/
def check_7bba3c8420ee_3 : Rule :=
  ⟨"人民调解应当", false, .actFollow, "自愿平等、及时便民、尊重当事人权利以及不违背法律、法规和国家政策的原则"⟩
theorem rule_7bba3c8420ee_3 (e : Evidence) :
    review check_7bba3c8420ee_3 e = .matched ↔ backed check_7bba3c8420ee_3 e :=
  matched_iff check_7bba3c8420ee_3 e
example : tests check_7bba3c8420ee_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第七条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_50cc24033005_7 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_50cc24033005_7 (e : Evidence) :
    review check_50cc24033005_7 e = .matched ↔ backed check_50cc24033005_7 e :=
  matched_iff check_50cc24033005_7 e
example : tests check_50cc24033005_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十六条（节选）　监督检查部门在监督检查不正当竞争行为时，发现与不正当竞争有关的财物有可能被转移、隐匿、销毁的，经县级以上监督检查部门负责人批准，可予以封存、扣留，并可以通知仓储、运输等有关单位依法协助办理。
同一记录可选事项核对
-/
def check_1cd413525f61_16 : Rule :=
  ⟨"监督检查部门在监督检查不正当竞争行为时，发现与不正当竞争有关的财物有可能被转移、隐匿、销毁的，经县级以上监督检查部门负责人批准，可予以封存、扣留，并可以", true, .actNotify, "仓储、运输等有关单位依法协助办理"⟩
theorem rule_1cd413525f61_16 (e : Evidence) :
    review check_1cd413525f61_16 e = .matched ↔ backed check_1cd413525f61_16 e :=
  matched_iff check_1cd413525f61_16 e
example : tests check_1cd413525f61_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128371c4876a1
原文节选
第八条（节选）　居民委员会办理本地区的公益事业，可以接受居民和辖区内的机关、团体、企事业等单位的捐助、赞助。
同一记录可选事项核对
-/
def check_abc328e3d9af_8 : Rule :=
  ⟨"居民委员会办理本地区的公益事业，可以", true, .actUndergo, "居民和辖区内的机关、团体、企事业等单位的捐助、赞助"⟩
theorem rule_abc328e3d9af_8 (e : Evidence) :
    review check_abc328e3d9af_8 e = .matched ↔ backed check_abc328e3d9af_8 e :=
  matched_iff check_abc328e3d9af_8 e
example : tests check_abc328e3d9af_8 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第十三条（节选）　女职工十人以上的单位，可以建立工会女职工委员会，
同一记录可选事项核对
-/
def check_9aa041a76dfb_13 : Rule :=
  ⟨"女职工十人以上的单位，可以", true, .actBuild, "工会女职工委员会"⟩
theorem rule_9aa041a76dfb_13 (e : Evidence) :
    review check_9aa041a76dfb_13 e = .matched ↔ backed check_9aa041a76dfb_13 e :=
  matched_iff check_9aa041a76dfb_13 e
example : tests check_9aa041a76dfb_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十六条（节选）　城乡居民应当遵守生活垃圾分类管理规定，
同一记录办理事项核对
-/
def check_c16cb11b4deb_36 : Rule :=
  ⟨"城乡居民应当", false, .actObserve, "生活垃圾分类管理规定"⟩
theorem rule_c16cb11b4deb_36 (e : Evidence) :
    review check_c16cb11b4deb_36 e = .matched ↔ backed check_c16cb11b4deb_36 e :=
  matched_iff check_c16cb11b4deb_36 e
example : tests check_c16cb11b4deb_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e112bb1ff4
原文节选
第三十八条（节选）　城市道路、机场、码头、车站、公园、宾馆、商场、体育场馆、图书馆、博物馆等公共场所，其经营、管理单位应当设置生活垃圾收集器具，
同一记录办理事项核对
-/
def check_c16cb11b4deb_38 : Rule :=
  ⟨"城市道路、机场、码头、车站、公园、宾馆、商场、体育场馆、图书馆、博物馆等公共场所，其经营、管理单位应当", false, .actSetUp, "生活垃圾收集器具"⟩
theorem rule_c16cb11b4deb_38 (e : Evidence) :
    review check_c16cb11b4deb_38 e = .matched ↔ backed check_c16cb11b4deb_38 e :=
  matched_iff check_c16cb11b4deb_38 e
example : tests check_c16cb11b4deb_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第十四条（节选）　学校行政领导应当接受教师和教职工代表大会的监督，
同一记录办理事项核对
-/
def check_af53c6979373_14 : Rule :=
  ⟨"学校行政领导应当", false, .actUndergo, "教师和教职工代表大会的监督"⟩
theorem rule_af53c6979373_14 (e : Evidence) :
    review check_af53c6979373_14 e = .matched ↔ backed check_af53c6979373_14 e :=
  matched_iff check_af53c6979373_14 e
example : tests check_af53c6979373_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第四条（节选）　残疾人人数较多的乡镇（街道）、社区应当采取政府购买公益性岗位的方式配备残疾人专职委员，
同一记录办理事项核对
-/
def check_effc2d126e0f_4 : Rule :=
  ⟨"残疾人人数较多的乡镇（街道）、社区应当", false, .actTake, "政府购买公益性岗位的方式配备残疾人专职委员"⟩
theorem rule_effc2d126e0f_4 (e : Evidence) :
    review check_effc2d126e0f_4 e = .matched ↔ backed check_effc2d126e0f_4 e :=
  matched_iff check_effc2d126e0f_4 e
example : tests check_effc2d126e0f_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第十条（节选）　编制水资源规划、拟订用水定额、调整水价，应当采取论证会、听证会，
同一记录办理事项核对
-/
def check_f60d1610963a_10 : Rule :=
  ⟨"编制水资源规划、拟订用水定额、调整水价，应当", false, .actTake, "论证会、听证会"⟩
theorem rule_f60d1610963a_10 (e : Evidence) :
    review check_f60d1610963a_10 e = .matched ↔ backed check_f60d1610963a_10 e :=
  matched_iff check_f60d1610963a_10 e
example : tests check_f60d1610963a_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第六条（节选）　经营者与消费者进行交易，必须遵循自愿、平等、公平、诚实信用的原则。
同一记录办理事项核对
-/
def check_4b7ae1f89117_6 : Rule :=
  ⟨"经营者与消费者进行交易，必须", false, .actFollow, "自愿、平等、公平、诚实信用的原则"⟩
theorem rule_4b7ae1f89117_6 (e : Evidence) :
    review check_4b7ae1f89117_6 e = .matched ↔ backed check_4b7ae1f89117_6 e :=
  matched_iff check_4b7ae1f89117_6 e
example : tests check_4b7ae1f89117_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二条（节选）　本省行政区域内的矿山设计、建设、施工、生产、管理和监督，必须遵守《[矿山安全法](javascript:go(1,151,0))》和本办法。
同一记录办理事项核对
-/
def check_0450a1482a92_2 : Rule :=
  ⟨"本省行政区域内的矿山设计、建设、施工、生产、管理和监督，必须", false, .actObserve, "《[矿山安全法](javascript:go(1,151,0))》和本办法"⟩
theorem rule_0450a1482a92_2 (e : Evidence) :
    review check_0450a1482a92_2 e = .matched ↔ backed check_0450a1482a92_2 e :=
  matched_iff check_0450a1482a92_2 e
example : tests check_0450a1482a92_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十九条（节选）　省人民政府或者有条件的地级以上市人民政府应当组织教育行政、民政、卫生健康等部门和妇女联合会、工会、共产主义青年团、关心下一代工作委员会，
同一记录办理事项核对
-/
def check_b7f049e921a7_19 : Rule :=
  ⟨"省人民政府或者有条件的地级以上市人民政府应当", false, .actOrganize, "教育行政、民政、卫生健康等部门和妇女联合会、工会、共产主义青年团、关心下一代工作委员会"⟩
theorem rule_b7f049e921a7_19 (e : Evidence) :
    review check_b7f049e921a7_19 e = .matched ↔ backed check_b7f049e921a7_19 e :=
  matched_iff check_b7f049e921a7_19 e
example : tests check_b7f049e921a7_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十八条（节选）　中小学校、幼儿园应当建立家校合作机制，
同一记录办理事项核对
-/
def check_b7f049e921a7_28 : Rule :=
  ⟨"中小学校、幼儿园应当", false, .actBuild, "家校合作机制"⟩
theorem rule_b7f049e921a7_28 (e : Evidence) :
    review check_b7f049e921a7_28 e = .matched ↔ backed check_b7f049e921a7_28 e :=
  matched_iff check_b7f049e921a7_28 e
example : tests check_b7f049e921a7_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省市场监管条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5d4e60c08c6
原文节选
第二十六条（节选）　各级人民政府及其监管部门应当健全跨部门随机抽查事项清单，
同一记录办理事项核对
-/
def check_4dc9ee201108_26 : Rule :=
  ⟨"各级人民政府及其监管部门应当", false, .actStrengthen, "跨部门随机抽查事项清单"⟩
theorem rule_4dc9ee201108_26 (e : Evidence) :
    review check_4dc9ee201108_26 e = .matched ↔ backed check_4dc9ee201108_26 e :=
  matched_iff check_4dc9ee201108_26 e
example : tests check_4dc9ee201108_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十二条（节选）　建设工程勘察、设计单位应当建立健全质量保证制度和责任追究制度。
同一记录办理事项核对
-/
def check_7dc95508f848_22 : Rule :=
  ⟨"建设工程勘察、设计单位应当", false, .actBuildAndImprove, "质量保证制度和责任追究制度"⟩
theorem rule_7dc95508f848_22 (e : Evidence) :
    review check_7dc95508f848_22 e = .matched ↔ backed check_7dc95508f848_22 e :=
  matched_iff check_7dc95508f848_22 e
example : tests check_7dc95508f848_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第三条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_2965f1952397_3 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_2965f1952397_3 (e : Evidence) :
    review check_2965f1952397_3 e = .matched ↔ backed check_2965f1952397_3 e :=
  matched_iff check_2965f1952397_3 e
example : tests check_2965f1952397_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省快递条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd217590b65d4
原文节选
第三十七条（节选）　快递经营企业、寄件人应当遵守国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定，
同一记录办理事项核对
-/
def check_cddbaa8c4725_37 : Rule :=
  ⟨"快递经营企业、寄件人应当", false, .actObserve, "国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品的规定"⟩
theorem rule_cddbaa8c4725_37 (e : Evidence) :
    review check_cddbaa8c4725_37 e = .matched ↔ backed check_cddbaa8c4725_37 e :=
  matched_iff check_cddbaa8c4725_37 e
example : tests check_cddbaa8c4725_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第六条（节选）　各级人民政府民族事务行政主管部门的工作人员中，应当配备有适当数量的少数民族干部。
同一记录办理事项核对
-/
def check_6476eff2df5f_6 : Rule :=
  ⟨"各级人民政府民族事务行政主管部门的工作人员中，应当", false, .actEquip, "有适当数量的少数民族干部"⟩
theorem rule_6476eff2df5f_6 (e : Evidence) :
    review check_6476eff2df5f_6 e = .matched ↔ backed check_6476eff2df5f_6 e :=
  matched_iff check_6476eff2df5f_6 e
example : tests check_6476eff2df5f_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b770ee7ce1e77
原文节选
第六十五条（节选）　县级以上人民政府及网信、应急管理、政务服务数据管理、通信管理等有关部门，企业、平台等处理数据的主体应当落实数字经济发展过程中的安全保障责任，
同一记录办理事项核对
-/
def check_d52d99da2583_65 : Rule :=
  ⟨"县级以上人民政府及网信、应急管理、政务服务数据管理、通信管理等有关部门，企业、平台等处理数据的主体应当", false, .actImplement, "数字经济发展过程中的安全保障责任"⟩
theorem rule_d52d99da2583_65 (e : Evidence) :
    review check_d52d99da2583_65 e = .matched ↔ backed check_d52d99da2583_65 e :=
  matched_iff check_d52d99da2583_65 e
example : tests check_d52d99da2583_65 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十一条（节选）　在本省行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当遵守各类文明行为规范，
同一记录办理事项核对
-/
def check_74e9b18dd9da_11 : Rule :=
  ⟨"在本省行政区域内居住、工作、生活、学习、旅游及从事其他活动的个人，应当", false, .actObserve, "各类文明行为规范"⟩
theorem rule_74e9b18dd9da_11 (e : Evidence) :
    review check_74e9b18dd9da_11 e = .matched ↔ backed check_74e9b18dd9da_11 e :=
  matched_iff check_74e9b18dd9da_11 e
example : tests check_74e9b18dd9da_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第三条（节选）　本省发展旅游业，应当遵循社会效益、经济效益和生态效益相统一的原则，
同一记录办理事项核对
-/
def check_42272f657f0e_3 : Rule :=
  ⟨"本省发展旅游业，应当", false, .actFollow, "社会效益、经济效益和生态效益相统一的原则"⟩
theorem rule_42272f657f0e_3 (e : Evidence) :
    review check_42272f657f0e_3 e = .matched ↔ backed check_42272f657f0e_3 e :=
  matched_iff check_42272f657f0e_3 e
example : tests check_42272f657f0e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第九条（节选）　父母或者其他监护人应当接受学校和家庭教育机构的指导，
同一记录办理事项核对
-/
def check_a2efe1393b67_9 : Rule :=
  ⟨"父母或者其他监护人应当", false, .actUndergo, "学校和家庭教育机构的指导"⟩
theorem rule_a2efe1393b67_9 (e : Evidence) :
    review check_a2efe1393b67_9 e = .matched ↔ backed check_a2efe1393b67_9 e :=
  matched_iff check_a2efe1393b67_9 e
example : tests check_a2efe1393b67_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第三条（节选）　林权争议的调处，应当遵循属地管理、分级负责，
同一记录办理事项核对
-/
def check_49b213a3db02_3 : Rule :=
  ⟨"林权争议的调处，应当", false, .actFollow, "属地管理、分级负责"⟩
theorem rule_49b213a3db02_3 (e : Evidence) :
    review check_49b213a3db02_3 e = .matched ↔ backed check_49b213a3db02_3 e :=
  matched_iff check_49b213a3db02_3 e
example : tests check_49b213a3db02_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第四十条（节选）　对生产、销售假冒伪劣商品违法活动情况严重而又屡禁不止的地区，县级以上人民政府应当明确提出整治期限和要求，
同一记录办理事项核对
-/
def check_cc1bc7fc310f_40 : Rule :=
  ⟨"对生产、销售假冒伪劣商品违法活动情况严重而又屡禁不止的地区，县级以上人民政府应当", false, .actSpecify, "提出整治期限和要求"⟩
theorem rule_cc1bc7fc310f_40 (e : Evidence) :
    review check_cc1bc7fc310f_40 e = .matched ↔ backed check_cc1bc7fc310f_40 e :=
  matched_iff check_cc1bc7fc310f_40 e
example : tests check_cc1bc7fc310f_40 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三条（节选）　档案工作应当遵循统一领导、分级管理，
同一记录办理事项核对
-/
def check_a0809deadbb0_3 : Rule :=
  ⟨"档案工作应当", false, .actFollow, "统一领导、分级管理"⟩
theorem rule_a0809deadbb0_3 (e : Evidence) :
    review check_a0809deadbb0_3 e = .matched ↔ backed check_a0809deadbb0_3 e :=
  matched_iff check_a0809deadbb0_3 e
example : tests check_a0809deadbb0_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第八条（节选）　大中型和重要的小型水利工程应当设置专门管理单位，
同一记录办理事项核对
-/
def check_986893156eb5_8 : Rule :=
  ⟨"大中型和重要的小型水利工程应当", false, .actSetUp, "专门管理单位"⟩
theorem rule_986893156eb5_8 (e : Evidence) :
    review check_986893156eb5_8 e = .matched ↔ backed check_986893156eb5_8 e :=
  matched_iff check_986893156eb5_8 e
example : tests check_986893156eb5_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第十六条（节选）　在林区采伐林木应当遵守森林采伐作业规程，
同一记录办理事项核对
-/
def check_ffbf3ebc24fb_16 : Rule :=
  ⟨"在林区采伐林木应当", false, .actObserve, "森林采伐作业规程"⟩
theorem rule_ffbf3ebc24fb_16 (e : Evidence) :
    review check_ffbf3ebc24fb_16 e = .matched ↔ backed check_ffbf3ebc24fb_16 e :=
  matched_iff check_ffbf3ebc24fb_16 e
example : tests check_ffbf3ebc24fb_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac79d494030
原文节选
第四条（节选）　省、市、县、镇级应当设立总河长，
同一记录办理事项核对
-/
def check_acca8ae37184_4 : Rule :=
  ⟨"省、市、县、镇级应当", false, .actCreate, "总河长"⟩
theorem rule_acca8ae37184_4 (e : Evidence) :
    review check_acca8ae37184_4 e = .matched ↔ backed check_acca8ae37184_4 e :=
  matched_iff check_acca8ae37184_4 e
example : tests check_acca8ae37184_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第十八条（节选）　经业主委员会决定，或者百分之二十以上的业主提议，业主委员会应当组织召开业主大会临时会议。
同一记录办理事项核对
-/
def check_ed8512bba398_18 : Rule :=
  ⟨"经业主委员会决定，或者百分之二十以上的业主提议，业主委员会应当", false, .actOrganize, "召开业主大会临时会议"⟩
theorem rule_ed8512bba398_18 (e : Evidence) :
    review check_ed8512bba398_18 e = .matched ↔ backed check_ed8512bba398_18 e :=
  matched_iff check_ed8512bba398_18 e
example : tests check_ed8512bba398_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省盐业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285727161677
原文节选
第二十二条（节选）　中外合资经营企业、中外合作经营企业、外资企业有权自行决定在中国或者向国外购买生产所需用盐，在中国购买的，应当遵守盐业法规的有关规定。
同一记录办理事项核对
-/
def check_c7a0b5ac66f3_22 : Rule :=
  ⟨"中外合资经营企业、中外合作经营企业、外资企业有权自行决定在中国或者向国外购买生产所需用盐，在中国购买的，应当", false, .actObserve, "盐业法规的有关规定"⟩
theorem rule_c7a0b5ac66f3_22 (e : Evidence) :
    review check_c7a0b5ac66f3_22 e = .matched ↔ backed check_c7a0b5ac66f3_22 e :=
  matched_iff check_c7a0b5ac66f3_22 e
example : tests check_c7a0b5ac66f3_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十三条（节选）　开展社会保险基金监督，可以邀请社会人士担任社会保险基金社会监督员。
同一记录可选事项核对
-/
def check_1f31acfacfe0_43 : Rule :=
  ⟨"开展社会保险基金监督，可以", true, .actInvite, "社会人士担任社会保险基金社会监督员"⟩
theorem rule_1f31acfacfe0_43 (e : Evidence) :
    review check_1f31acfacfe0_43 e = .matched ↔ backed check_1f31acfacfe0_43 e :=
  matched_iff check_1f31acfacfe0_43 e
example : tests check_1f31acfacfe0_43 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第四十五条（节选）　新闻媒体应当开展社会保险法律、法规、政策以及社会保险知识的公益宣传，
同一记录办理事项核对
-/
def check_1f31acfacfe0_45 : Rule :=
  ⟨"新闻媒体应当", false, .actCarryOut, "社会保险法律、法规、政策以及社会保险知识的公益宣传"⟩
theorem rule_1f31acfacfe0_45 (e : Evidence) :
    review check_1f31acfacfe0_45 e = .matched ↔ backed check_1f31acfacfe0_45 e :=
  matched_iff check_1f31acfacfe0_45 e
example : tests check_1f31acfacfe0_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第四条（节选）　社会力量参与救灾，应当遵循以人为本、自愿参与、社会互助、协调配合、规范有序的原则。
同一记录办理事项核对
-/
def check_2602c837660d_4 : Rule :=
  ⟨"社会力量参与救灾，应当", false, .actFollow, "以人为本、自愿参与、社会互助、协调配合、规范有序的原则"⟩
theorem rule_2602c837660d_4 (e : Evidence) :
    review check_2602c837660d_4 e = .matched ↔ backed check_2602c837660d_4 e :=
  matched_iff check_2602c837660d_4 e
example : tests check_2602c837660d_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第四十七条（节选）　县级人民政府住房保障主管部门应当建立城镇住房救助对象资格复核制度，
同一记录办理事项核对
-/
def check_8df9b92c80c1_47 : Rule :=
  ⟨"县级人民政府住房保障主管部门应当", false, .actBuild, "城镇住房救助对象资格复核制度"⟩
theorem rule_8df9b92c80c1_47 (e : Evidence) :
    review check_8df9b92c80c1_47 e = .matched ↔ backed check_8df9b92c80c1_47 e :=
  matched_iff check_8df9b92c80c1_47 e
example : tests check_8df9b92c80c1_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十条（节选）　县级以上人民政府及其社会救助管理部门应当建立健全社会救助诚信制度，
同一记录办理事项核对
-/
def check_8df9b92c80c1_80 : Rule :=
  ⟨"县级以上人民政府及其社会救助管理部门应当", false, .actBuildAndImprove, "社会救助诚信制度"⟩
theorem rule_8df9b92c80c1_80 (e : Evidence) :
    review check_8df9b92c80c1_80 e = .matched ↔ backed check_8df9b92c80c1_80 e :=
  matched_iff check_8df9b92c80c1_80 e
example : tests check_8df9b92c80c1_80 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第八十二条（节选）　乡镇人民政府、街道办事处应当建立统一的社会救助工作窗口，
同一记录办理事项核对
-/
def check_8df9b92c80c1_82 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当", false, .actBuild, "统一的社会救助工作窗口"⟩
theorem rule_8df9b92c80c1_82 (e : Evidence) :
    review check_8df9b92c80c1_82 e = .matched ↔ backed check_8df9b92c80c1_82 e :=
  matched_iff check_8df9b92c80c1_82 e
example : tests check_8df9b92c80c1_82 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第四十九条（节选）　履行统一领导职责或者组织处置突发事件的人民政府，应当建立协调机制，
同一记录办理事项核对
-/
def check_200647ffa78f_49 : Rule :=
  ⟨"履行统一领导职责或者组织处置突发事件的人民政府，应当", false, .actBuild, "协调机制"⟩
theorem rule_200647ffa78f_49 (e : Evidence) :
    review check_200647ffa78f_49 e = .matched ↔ backed check_200647ffa78f_49 e :=
  matched_iff check_200647ffa78f_49 e
example : tests check_200647ffa78f_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第十八条（节选）　县级以上卫生行政主管部门和有关部门、企业事业单位、社会团体，应当开展健康教育和突发事件应急知识的教育，
同一记录办理事项核对
-/
def check_e2a7e3873933_18 : Rule :=
  ⟨"县级以上卫生行政主管部门和有关部门、企业事业单位、社会团体，应当", false, .actCarryOut, "健康教育和突发事件应急知识的教育"⟩
theorem rule_e2a7e3873933_18 (e : Evidence) :
    review check_e2a7e3873933_18 e = .matched ↔ backed check_e2a7e3873933_18 e :=
  matched_iff check_e2a7e3873933_18 e
example : tests check_e2a7e3873933_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a48ec3178034d
原文节选
第二十六条（节选）　承储政府粮食储备的企业或者其他组织应当健全财务制度，
同一记录办理事项核对
-/
def check_456221371312_26 : Rule :=
  ⟨"承储政府粮食储备的企业或者其他组织应当", false, .actStrengthen, "财务制度"⟩
theorem rule_456221371312_26 (e : Evidence) :
    review check_456221371312_26 e = .matched ↔ backed check_456221371312_26 e :=
  matched_iff check_456221371312_26 e
example : tests check_456221371312_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第二十条（节选）　新建立的工业园区和产业转移园区，应当制定节能规划，
同一记录办理事项核对
-/
def check_50409fafc431_20 : Rule :=
  ⟨"新建立的工业园区和产业转移园区，应当", false, .actMake, "节能规划"⟩
theorem rule_50409fafc431_20 (e : Evidence) :
    review check_50409fafc431_20 e = .matched ↔ backed check_50409fafc431_20 e :=
  matched_iff check_50409fafc431_20 e
example : tests check_50409fafc431_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第十一条（节选）　省人民政府价格主管部门会同省人民政府财政部门审核或者批准收费标准具体方案，应当开展成本审核。
同一记录办理事项核对
-/
def check_89d8cbfbea7f_11 : Rule :=
  ⟨"省人民政府价格主管部门会同省人民政府财政部门审核或者批准收费标准具体方案，应当", false, .actCarryOut, "成本审核"⟩
theorem rule_89d8cbfbea7f_11 (e : Evidence) :
    review check_89d8cbfbea7f_11 e = .matched ↔ backed check_89d8cbfbea7f_11 e :=
  matched_iff check_89d8cbfbea7f_11 e
example : tests check_89d8cbfbea7f_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cd1920b95
原文节选
第九条（节选）　行政执法主体应当接受国家权力机关、司法机关依法对行政执法进行的监督。
同一记录办理事项核对
-/
def check_c63a87e21e80_9 : Rule :=
  ⟨"行政执法主体应当", false, .actUndergo, "国家权力机关、司法机关依法对行政执法进行的监督"⟩
theorem rule_c63a87e21e80_9 (e : Evidence) :
    review check_c63a87e21e80_9 e = .matched ↔ backed check_c63a87e21e80_9 e :=
  matched_iff check_c63a87e21e80_9 e
example : tests check_c63a87e21e80_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第八条（节选）　各级人民政府及其所属部门建立和推行行政执法责任制工作，应当接受同级人民代表大会及其常务委员会的监督。
同一记录办理事项核对
-/
def check_42a641fe546f_8 : Rule :=
  ⟨"各级人民政府及其所属部门建立和推行行政执法责任制工作，应当", false, .actUndergo, "同级人民代表大会及其常务委员会的监督"⟩
theorem rule_42a641fe546f_8 (e : Evidence) :
    review check_42a641fe546f_8 e = .matched ↔ backed check_42a641fe546f_8 e :=
  matched_iff check_42a641fe546f_8 e
example : tests check_42a641fe546f_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十二条（节选）　行政执法主体应当执行罚款决定与罚款收缴分离制度、收支两条线制度和罚没物品处理制度，
同一记录办理事项核对
-/
def check_42a641fe546f_22 : Rule :=
  ⟨"行政执法主体应当", false, .actExecute, "罚款决定与罚款收缴分离制度、收支两条线制度和罚没物品处理制度"⟩
theorem rule_42a641fe546f_22 (e : Evidence) :
    review check_42a641fe546f_22 e = .matched ↔ backed check_42a641fe546f_22 e :=
  matched_iff check_42a641fe546f_22 e
example : tests check_42a641fe546f_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第三十二条（节选）　行政执法主体应当建立行政执法监督制度，
同一记录办理事项核对
-/
def check_42a641fe546f_32 : Rule :=
  ⟨"行政执法主体应当", false, .actBuild, "行政执法监督制度"⟩
theorem rule_42a641fe546f_32 (e : Evidence) :
    review check_42a641fe546f_32 e = .matched ↔ backed check_42a641fe546f_32 e :=
  matched_iff check_42a641fe546f_32 e
example : tests check_42a641fe546f_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第四十八条（节选）　港口、码头、工厂、矿山、商业企业等货物装载源头应当采取技术、管理措施，
同一记录办理事项核对
-/
def check_853061e5b1f4_48 : Rule :=
  ⟨"港口、码头、工厂、矿山、商业企业等货物装载源头应当", false, .actTake, "技术、管理措施"⟩
theorem rule_853061e5b1f4_48 (e : Evidence) :
    review check_853061e5b1f4_48 e = .matched ↔ backed check_853061e5b1f4_48 e :=
  matched_iff check_853061e5b1f4_48 e
example : tests check_853061e5b1f4_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

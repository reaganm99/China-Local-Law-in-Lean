import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十七条（节选）　片区管理机构和有关部门应当及时主动提供信息，
及时办理
-/
def check_8238a70eabf2_47 : Rule := ⟨.time, "片区管理机构和有关部门", "及时", "主动提供信息"⟩
theorem rule_8238a70eabf2_47 (e : Evidence) :
    review check_8238a70eabf2_47 e = .complete ↔ fulfilled check_8238a70eabf2_47 e :=
  complete_iff check_8238a70eabf2_47 e
example : tests check_8238a70eabf2_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第五十九条（节选）　自贸试验区改革创新需要暂时调整或停止适用有关法律、行政法规、部门规章的部分规定的，有关部门应当及时提出意见，
及时办理
-/
def check_8238a70eabf2_59 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或停止适用有关法律、行政法规、部门规章的部分规定的，有关部门", "及时", "提出意见"⟩
theorem rule_8238a70eabf2_59 (e : Evidence) :
    review check_8238a70eabf2_59 e = .complete ↔ fulfilled check_8238a70eabf2_59 e :=
  complete_iff check_8238a70eabf2_59 e
example : tests check_8238a70eabf2_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十二条（节选）　养老服务设施专项规划应当及时纳入详细规划予以保障。
及时办理
-/
def check_d74f3835b931_12 : Rule := ⟨.time, "养老服务设施专项规划", "及时", "纳入详细规划予以保障"⟩
theorem rule_d74f3835b931_12 (e : Evidence) :
    review check_d74f3835b931_12 e = .complete ↔ fulfilled check_d74f3835b931_12 e :=
  complete_iff check_d74f3835b931_12 e
example : tests check_d74f3835b931_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十一条（节选）　县级人民政府及其文物行政主管部门应当及时组织修缮，
及时办理
-/
def check_1a48c0d79d73_21 : Rule := ⟨.time, "县级人民政府及其文物行政主管部门", "及时", "组织修缮"⟩
theorem rule_1a48c0d79d73_21 (e : Evidence) :
    review check_1a48c0d79d73_21 e = .complete ↔ fulfilled check_1a48c0d79d73_21 e :=
  complete_iff check_1a48c0d79d73_21 e
example : tests check_1a48c0d79d73_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十三条（节选）　建设单位在开工前，应当按照国家有关规定办理工程质量监督手续，
依指定依据办理
-/
def check_88fe87251209_13 : Rule := ⟨.basis, "建设单位在开工前，", "按照国家有关规定", "办理工程质量监督手续"⟩
theorem rule_88fe87251209_13 (e : Evidence) :
    review check_88fe87251209_13 e = .complete ↔ fulfilled check_88fe87251209_13 e :=
  complete_iff check_88fe87251209_13 e
example : tests check_88fe87251209_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十六条（节选）　设计单位应当按照有关规定对桥梁、隧道、高边坡等技术难度较大、施工工艺复杂以及危险性较大的工程开展安全风险评估，
依指定依据办理
-/
def check_88fe87251209_16 : Rule := ⟨.basis, "设计单位", "按照有关规定", "对桥梁、隧道、高边坡等技术难度较大、施工工艺复杂以及危险性较大的工程开展安全风险评估"⟩
theorem rule_88fe87251209_16 (e : Evidence) :
    review check_88fe87251209_16 e = .complete ↔ fulfilled check_88fe87251209_16 e :=
  complete_iff check_88fe87251209_16 e
example : tests check_88fe87251209_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第二十六条（节选）　经营性人力资源服务机构从事职业中介活动的，还应当按照国家和省人民政府人力资源社会保障行政部门有关规定执行并诚信经营。
依指定依据办理
-/
def check_863a85107256_26 : Rule := ⟨.basis, "经营性人力资源服务机构从事职业中介活动的，还", "按照国家和省人民政府人力资源社会保障行政部门有关规定", "执行并诚信经营"⟩
theorem rule_863a85107256_26 (e : Evidence) :
    review check_863a85107256_26 e = .complete ↔ fulfilled check_863a85107256_26 e :=
  complete_iff check_863a85107256_26 e
example : tests check_863a85107256_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十九条（节选）　作业地气象台站应当及时无偿提供实施人工影响天气作业所需的气象探测资料、情报和预报，
及时办理
-/
def check_a6343aa00a7a_19 : Rule := ⟨.time, "作业地气象台站", "及时", "无偿提供实施人工影响天气作业所需的气象探测资料、情报和预报"⟩
theorem rule_a6343aa00a7a_19 (e : Evidence) :
    review check_a6343aa00a7a_19 e = .complete ↔ fulfilled check_a6343aa00a7a_19 e :=
  complete_iff check_a6343aa00a7a_19 e
example : tests check_a6343aa00a7a_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十七条（节选）　法规公布后，法规文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和福建人大网、福建日报等刊载。
及时办理
-/
def check_a8dc95d80edd_57 : Rule := ⟨.time, "法规公布后，法规文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和福建人大网、福建日报等刊载"⟩
theorem rule_a8dc95d80edd_57 (e : Evidence) :
    review check_a8dc95d80edd_57 e = .complete ↔ fulfilled check_a8dc95d80edd_57 e :=
  complete_iff check_a8dc95d80edd_57 e
example : tests check_a8dc95d80edd_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_4a0f2003a56d_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_4a0f2003a56d_13 (e : Evidence) :
    review check_4a0f2003a56d_13 e = .complete ↔ fulfilled check_4a0f2003a56d_13 e :=
  complete_iff check_4a0f2003a56d_13 e
example : tests check_4a0f2003a56d_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十七条（节选）　常务委员会会议结束后，常务委员会办公厅应当及时提出下一次常务委员会会议的建议议题和日期，
及时办理
-/
def check_4a0f2003a56d_17 : Rule := ⟨.time, "常务委员会会议结束后，常务委员会办公厅", "及时", "提出下一次常务委员会会议的建议议题和日期"⟩
theorem rule_4a0f2003a56d_17 (e : Evidence) :
    review check_4a0f2003a56d_17 e = .complete ↔ fulfilled check_4a0f2003a56d_17 e :=
  complete_iff check_4a0f2003a56d_17 e
example : tests check_4a0f2003a56d_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第三十六条（节选）　列入常务委员会会议议程的各项报告的报告人因特殊原因不能到会时，有关机关或者部门应当及时向常务委员会秘书长报告，
及时办理
-/
def check_4a0f2003a56d_36 : Rule := ⟨.time, "列入常务委员会会议议程的各项报告的报告人因特殊原因不能到会时，有关机关或者部门", "及时", "向常务委员会秘书长报告"⟩
theorem rule_4a0f2003a56d_36 (e : Evidence) :
    review check_4a0f2003a56d_36 e = .complete ↔ fulfilled check_4a0f2003a56d_36 e :=
  complete_iff check_4a0f2003a56d_36 e
example : tests check_4a0f2003a56d_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第四十一条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_4a0f2003a56d_41 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_4a0f2003a56d_41 (e : Evidence) :
    review check_4a0f2003a56d_41 e = .complete ↔ fulfilled check_4a0f2003a56d_41 e :=
  complete_iff check_4a0f2003a56d_41 e
example : tests check_4a0f2003a56d_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第五十四条（节选）　常务委员会会议通过的地方性法规及其草案的说明、审议结果报告等，应当及时在常务委员会公报和福建人大网、福建日报等刊载。
及时办理
-/
def check_4a0f2003a56d_54 : Rule := ⟨.time, "常务委员会会议通过的地方性法规及其草案的说明、审议结果报告等，", "及时", "在常务委员会公报和福建人大网、福建日报等刊载"⟩
theorem rule_4a0f2003a56d_54 (e : Evidence) :
    review check_4a0f2003a56d_54 e = .complete ↔ fulfilled check_4a0f2003a56d_54 e :=
  complete_iff check_4a0f2003a56d_54 e
example : tests check_4a0f2003a56d_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第六十七条（节选）　省人民代表大会通过的报告、地方性法规、决议、决定以及选举结果等，应当及时在常务委员会公报、福建人大网和福建日报等主要媒体上刊载。
及时办理
-/
def check_5c39907991c8_67 : Rule := ⟨.time, "省人民代表大会通过的报告、地方性法规、决议、决定以及选举结果等，", "及时", "在常务委员会公报、福建人大网和福建日报等主要媒体上刊载"⟩
theorem rule_5c39907991c8_67 (e : Evidence) :
    review check_5c39907991c8_67 e = .complete ↔ fulfilled check_5c39907991c8_67 e :=
  complete_iff check_5c39907991c8_67 e
example : tests check_5c39907991c8_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第二十七条（节选）　企业工会主席或者企业法定代表人应当定期向职工代表大会或者全体职工大会报告集体合同的履行情况。
周期办理
-/
def check_4f4d54f4ee91_27 : Rule := ⟨.period, "企业工会主席或者企业法定代表人", "定期", "向职工代表大会或者全体职工大会报告集体合同的履行情况"⟩
theorem rule_4f4d54f4ee91_27 (e : Evidence) :
    review check_4f4d54f4ee91_27 e = .complete ↔ fulfilled check_4f4d54f4ee91_27 e :=
  complete_iff check_4f4d54f4ee91_27 e
example : tests check_4f4d54f4ee91_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第三十七条（节选）　对保护不力或者决策失误，导致已公布的传统风貌建筑受到严重破坏的，上级人民政府传统风貌建筑主管部门应当及时提出整改意见，
及时办理
-/
def check_541ff0189d65_37 : Rule := ⟨.time, "对保护不力或者决策失误，导致已公布的传统风貌建筑受到严重破坏的，上级人民政府传统风貌建筑主管部门", "及时", "提出整改意见"⟩
theorem rule_541ff0189d65_37 (e : Evidence) :
    review check_541ff0189d65_37 e = .complete ↔ fulfilled check_541ff0189d65_37 e :=
  complete_iff check_541ff0189d65_37 e
example : tests check_541ff0189d65_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017187223ff96413
原文节选
第十六条（节选）　经营者提供的场所、设施、设备、器材等出现缺陷的，应当立即采取措施，
立即办理
-/
def check_a3a2749317dd_16 : Rule := ⟨.time, "经营者提供的场所、设施、设备、器材等出现缺陷的，", "立即", "采取措施"⟩
theorem rule_a3a2749317dd_16 (e : Evidence) :
    review check_a3a2749317dd_16 e = .complete ↔ fulfilled check_a3a2749317dd_16 e :=
  complete_iff check_a3a2749317dd_16 e
example : tests check_a3a2749317dd_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十八条（节选）　水泥、预拌混凝土和预拌砂浆及水泥制品生产企业，应当定期向当地的散装水泥管理机构报送生产量和销售量的统计报表。
周期办理
-/
def check_c40d9fef15ef_18 : Rule := ⟨.period, "水泥、预拌混凝土和预拌砂浆及水泥制品生产企业，", "定期", "向当地的散装水泥管理机构报送生产量和销售量的统计报表"⟩
theorem rule_c40d9fef15ef_18 (e : Evidence) :
    review check_c40d9fef15ef_18 e = .complete ↔ fulfilled check_c40d9fef15ef_18 e :=
  complete_iff check_c40d9fef15ef_18 e
example : tests check_c40d9fef15ef_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第六条（节选）　对在科技成果转化工作中做出突出贡献的单位和个人，县级以上地方人民政府应当按照有关规定给予表彰和奖励。
依指定依据办理
-/
def check_36b1793e431f_6 : Rule := ⟨.basis, "对在科技成果转化工作中做出突出贡献的单位和个人，县级以上地方人民政府", "按照有关规定", "给予表彰和奖励"⟩
theorem rule_36b1793e431f_6 (e : Evidence) :
    review check_36b1793e431f_6 e = .complete ↔ fulfilled check_36b1793e431f_6 e :=
  complete_iff check_36b1793e431f_6 e
example : tests check_36b1793e431f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第二十六条（节选）　省人民政府农业农村行政管理部门应当会同有关部门制定生态茶园和茶园示范区建设的相关标准，
会同办理
-/
def check_f3dcf22360fa_26 : Rule := ⟨.joint, "省人民政府农业农村行政管理部门", "会同有关部门", "制定生态茶园和茶园示范区建设的相关标准"⟩
theorem rule_f3dcf22360fa_26 (e : Evidence) :
    review check_f3dcf22360fa_26 e = .complete ↔ fulfilled check_f3dcf22360fa_26 e :=
  complete_iff check_f3dcf22360fa_26 e
example : tests check_f3dcf22360fa_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第十二条（节选）　县级以上地方人民政府体育、教育、农业农村等主管部门以及工会、残疾人联合会等群团组织，老年人体育协会、农民体育协会等体育社会组织，应当定期举办学生、老年人、职工、残疾人、农民等群体的综合性运动会或者其他形式的全民健身活动，
周期办理
-/
def check_5c63d7728e3c_12 : Rule := ⟨.period, "县级以上地方人民政府体育、教育、农业农村等主管部门以及工会、残疾人联合会等群团组织，老年人体育协会、农民体育协会等体育社会组织，", "定期", "举办学生、老年人、职工、残疾人、农民等群体的综合性运动会或者其他形式的全民健身活动"⟩
theorem rule_5c63d7728e3c_12 (e : Evidence) :
    review check_5c63d7728e3c_12 e = .complete ↔ fulfilled check_5c63d7728e3c_12 e :=
  complete_iff check_5c63d7728e3c_12 e
example : tests check_5c63d7728e3c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第十二条（节选）　公安机关交通管理部门在处理车辆违章或者交通事故时，对涉及公路路产损坏的，应当及时通知交通主管部门协同处理。
及时办理
-/
def check_aafcd7199ffd_12 : Rule := ⟨.time, "公安机关交通管理部门在处理车辆违章或者交通事故时，对涉及公路路产损坏的，", "及时", "通知交通主管部门协同处理"⟩
theorem rule_aafcd7199ffd_12 (e : Evidence) :
    review check_aafcd7199ffd_12 e = .complete ↔ fulfilled check_aafcd7199ffd_12 e :=
  complete_iff check_aafcd7199ffd_12 e
example : tests check_aafcd7199ffd_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db4bcf5aa3556
原文节选
第二十四条（节选）　对可能危及军用管线安全的，施工单位应当会同军用管线管理单位制定保护方案并采取技术防范措施，
会同办理
-/
def check_491f1fac0240_24 : Rule := ⟨.joint, "对可能危及军用管线安全的，施工单位", "会同军用管线管理单位", "制定保护方案并采取技术防范措施"⟩
theorem rule_491f1fac0240_24 (e : Evidence) :
    review check_491f1fac0240_24 e = .complete ↔ fulfilled check_491f1fac0240_24 e :=
  complete_iff check_491f1fac0240_24 e
example : tests check_491f1fac0240_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十六条（节选）　在基本农田保护区内使用不易降解的农用薄膜，必须及时清除、回收残膜。
及时办理
-/
def check_c793095b1b84_16 : Rule := ⟨.time, "在基本农田保护区内使用不易降解的农用薄膜，", "及时", "清除、回收残膜"⟩
theorem rule_c793095b1b84_16 (e : Evidence) :
    review check_c793095b1b84_16 e = .complete ↔ fulfilled check_c793095b1b84_16 e :=
  complete_iff check_c793095b1b84_16 e
example : tests check_c793095b1b84_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第十八条（节选）　对从事农村生产、生活垃圾综合利用的单位和个人，政府有关部门应当依照国家有关规定予以扶持。
依指定依据办理
-/
def check_c793095b1b84_18 : Rule := ⟨.basis, "对从事农村生产、生活垃圾综合利用的单位和个人，政府有关部门", "依照国家有关规定", "予以扶持"⟩
theorem rule_c793095b1b84_18 (e : Evidence) :
    review check_c793095b1b84_18 e = .complete ↔ fulfilled check_c793095b1b84_18 e :=
  complete_iff check_c793095b1b84_18 e
example : tests check_c793095b1b84_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十八条（节选）　发生事故时，必须立即采取措施减轻或者消除危害，
立即办理
-/
def check_c793095b1b84_28 : Rule := ⟨.time, "发生事故时，", "立即", "采取措施减轻或者消除危害"⟩
theorem rule_c793095b1b84_28 (e : Evidence) :
    review check_c793095b1b84_28 e = .complete ↔ fulfilled check_c793095b1b84_28 e :=
  complete_iff check_c793095b1b84_28 e
example : tests check_c793095b1b84_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十二条（节选）　农民专业合作社应当每年定期向登记机关报送农民专业合作社年度报告书，
逐年办理
-/
def check_a8884e08eb54_12 : Rule := ⟨.period, "农民专业合作社", "每年", "定期向登记机关报送农民专业合作社年度报告书"⟩
theorem rule_a8884e08eb54_12 (e : Evidence) :
    review check_a8884e08eb54_12 e = .complete ↔ fulfilled check_a8884e08eb54_12 e :=
  complete_iff check_a8884e08eb54_12 e
example : tests check_a8884e08eb54_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十三条（节选）　相关部门查处涉嫌走私或者经营无合法来源证明进口货物、物品案件时，发现不属于本部门管辖的，应当及时移送负有监管职责的其他部门，
及时办理
-/
def check_3f50f37c1f6e_23 : Rule := ⟨.time, "相关部门查处涉嫌走私或者经营无合法来源证明进口货物、物品案件时，发现不属于本部门管辖的，", "及时", "移送负有监管职责的其他部门"⟩
theorem rule_3f50f37c1f6e_23 (e : Evidence) :
    review check_3f50f37c1f6e_23 e = .complete ↔ fulfilled check_3f50f37c1f6e_23 e :=
  complete_iff check_3f50f37c1f6e_23 e
example : tests check_3f50f37c1f6e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十四条（节选）　网信部门和有关主管部门在履行监管职责中，发现数据出境活动可能涉及间谍行为或者发生数据安全事件的，应当及时通报国家安全机关。
及时办理
-/
def check_d97fede34703_24 : Rule := ⟨.time, "网信部门和有关主管部门在履行监管职责中，发现数据出境活动可能涉及间谍行为或者发生数据安全事件的，", "及时", "通报国家安全机关"⟩
theorem rule_d97fede34703_24 (e : Evidence) :
    review check_d97fede34703_24 e = .complete ↔ fulfilled check_d97fede34703_24 e :=
  complete_iff check_d97fede34703_24 e
example : tests check_d97fede34703_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6f35b6c25bc
原文节选
第二十六条（节选）　对明显违反法律、法规规定的，有关单位应当立即停止执行该规范性文件，
立即办理
-/
def check_74d45ed4ac3e_26 : Rule := ⟨.time, "对明显违反法律、法规规定的，有关单位", "立即", "停止执行该规范性文件"⟩
theorem rule_74d45ed4ac3e_26 (e : Evidence) :
    review check_74d45ed4ac3e_26 e = .complete ↔ fulfilled check_74d45ed4ac3e_26 e :=
  complete_iff check_74d45ed4ac3e_26 e
example : tests check_74d45ed4ac3e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第十六条（节选）　人大常委会讨论、决定重大事项的情况，应当每年向本级人民代表大会报告，
逐年办理
-/
def check_08c489470381_16 : Rule := ⟨.period, "人大常委会讨论、决定重大事项的情况，", "每年", "向本级人民代表大会报告"⟩
theorem rule_08c489470381_16 (e : Evidence) :
    review check_08c489470381_16 e = .complete ↔ fulfilled check_08c489470381_16 e :=
  complete_iff check_08c489470381_16 e
example : tests check_08c489470381_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第十二条（节选）　列入污染源自动监控管理的固体废物集中利用、处置单位，应当按照国家和本省有关规定建设、安装污染物排放自动监测设备及其配套设施，
依指定依据办理
-/
def check_6ab292aad60d_12 : Rule := ⟨.basis, "列入污染源自动监控管理的固体废物集中利用、处置单位，", "按照国家和本省有关规定", "建设、安装污染物排放自动监测设备及其配套设施"⟩
theorem rule_6ab292aad60d_12 (e : Evidence) :
    review check_6ab292aad60d_12 e = .complete ↔ fulfilled check_6ab292aad60d_12 e :=
  complete_iff check_6ab292aad60d_12 e
example : tests check_6ab292aad60d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第十八条（节选）　国防动员潜力统计调查人员，应当如实收集、报送统计调查资料，
如实提供
-/
def check_d3a595e3c30e_18 : Rule := ⟨.truthful, "国防动员潜力统计调查人员，", "如实", "收集、报送统计调查资料"⟩
theorem rule_d3a595e3c30e_18 (e : Evidence) :
    review check_d3a595e3c30e_18 e = .complete ↔ fulfilled check_d3a595e3c30e_18 e :=
  complete_iff check_d3a595e3c30e_18 e
example : tests check_d3a595e3c30e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十三条（节选）　临时用地的使用者应当按照《土地复垦条例》的规定编制土地复垦方案；
依指定依据办理
-/
def check_a6764ba02342_33 : Rule := ⟨.basis, "临时用地的使用者", "按照《土地复垦条例》的规定", "编制土地复垦方案"⟩
theorem rule_a6764ba02342_33 (e : Evidence) :
    review check_a6764ba02342_33 e = .complete ↔ fulfilled check_a6764ba02342_33 e :=
  complete_iff check_a6764ba02342_33 e
example : tests check_a6764ba02342_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第五条（节选）　省、设区的市人民政府生态环境主管部门应当会同其他有关部门推进土壤、大气、水、固体废物污染治理的监督管理工作，
会同办理
-/
def check_6460a94dc013_5 : Rule := ⟨.joint, "省、设区的市人民政府生态环境主管部门", "会同其他有关部门", "推进土壤、大气、水、固体废物污染治理的监督管理工作"⟩
theorem rule_6460a94dc013_5 (e : Evidence) :
    review check_6460a94dc013_5 e = .complete ↔ fulfilled check_6460a94dc013_5 e :=
  complete_iff check_6460a94dc013_5 e
example : tests check_6460a94dc013_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十三条（节选）　省、设区的市人民政府生态环境主管部门应当会同农业农村、自然资源、住房和城乡建设、水利、卫生健康、林业等主管部门完善土壤环境监测网络，
会同办理
-/
def check_6460a94dc013_13 : Rule := ⟨.joint, "省、设区的市人民政府生态环境主管部门", "会同农业农村、自然资源、住房和城乡建设、水利、卫生健康、林业等主管部门", "完善土壤环境监测网络"⟩
theorem rule_6460a94dc013_13 (e : Evidence) :
    review check_6460a94dc013_13 e = .complete ↔ fulfilled check_6460a94dc013_13 e :=
  complete_iff check_6460a94dc013_13 e
example : tests check_6460a94dc013_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十九条（节选）　省、设区的市人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边的土壤、地下水进行监测，
周期办理
-/
def check_6460a94dc013_19 : Rule := ⟨.period, "省、设区的市人民政府生态环境主管部门", "定期", "对土壤污染重点监管单位周边的土壤、地下水进行监测"⟩
theorem rule_6460a94dc013_19 (e : Evidence) :
    review check_6460a94dc013_19 e = .complete ↔ fulfilled check_6460a94dc013_19 e :=
  complete_iff check_6460a94dc013_19 e
example : tests check_6460a94dc013_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第二十八条（节选）　未利用地拟开发为建设用地的，生态环境主管部门应当会同自然资源主管部门开展土壤污染状况调查，
会同办理
-/
def check_6460a94dc013_28 : Rule := ⟨.joint, "未利用地拟开发为建设用地的，生态环境主管部门", "会同自然资源主管部门", "开展土壤污染状况调查"⟩
theorem rule_6460a94dc013_28 (e : Evidence) :
    review check_6460a94dc013_28 e = .complete ↔ fulfilled check_6460a94dc013_28 e :=
  complete_iff check_6460a94dc013_28 e
example : tests check_6460a94dc013_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十九条（节选）　注册水表存在故障的，用户应当及时告知供水单位，
及时办理
-/
def check_0188c5294eeb_59 : Rule := ⟨.time, "注册水表存在故障的，用户", "及时", "告知供水单位"⟩
theorem rule_0188c5294eeb_59 (e : Evidence) :
    review check_0188c5294eeb_59 e = .complete ↔ fulfilled check_0188c5294eeb_59 e :=
  complete_iff check_0188c5294eeb_59 e
example : tests check_0188c5294eeb_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第五十一条（节选）　设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门应当会同有关部门建立生活垃圾分类激励机制，
会同办理
-/
def check_d29a035b8004_51 : Rule := ⟨.joint, "设区的市、县（市、区）人民政府城乡生活垃圾监督管理部门", "会同有关部门", "建立生活垃圾分类激励机制"⟩
theorem rule_d29a035b8004_51 (e : Evidence) :
    review check_d29a035b8004_51 e = .complete ↔ fulfilled check_d29a035b8004_51 e :=
  complete_iff check_d29a035b8004_51 e
example : tests check_d29a035b8004_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十一条（节选）　已经在乡镇（街道）、村（居）建立的多元化解工作平台，应当及时就地化解纠纷。
及时办理
-/
def check_9f21feb486e4_51 : Rule := ⟨.time, "已经在乡镇（街道）、村（居）建立的多元化解工作平台，", "及时", "就地化解纠纷"⟩
theorem rule_9f21feb486e4_51 (e : Evidence) :
    review check_9f21feb486e4_51 e = .complete ↔ fulfilled check_9f21feb486e4_51 e :=
  complete_iff check_9f21feb486e4_51 e
example : tests check_9f21feb486e4_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十一条（节选）　石油、化工企业应当定期开展泄漏检测与修复。
周期办理
-/
def check_451fcd34a361_41 : Rule := ⟨.period, "石油、化工企业", "定期", "开展泄漏检测与修复"⟩
theorem rule_451fcd34a361_41 (e : Evidence) :
    review check_451fcd34a361_41 e = .complete ↔ fulfilled check_451fcd34a361_41 e :=
  complete_iff check_451fcd34a361_41 e
example : tests check_451fcd34a361_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第四十五条（节选）　物料堆放场所经营管理者应当及时清扫和冲洗出口处道路。
及时办理
-/
def check_451fcd34a361_45 : Rule := ⟨.time, "物料堆放场所经营管理者", "及时", "清扫和冲洗出口处道路"⟩
theorem rule_451fcd34a361_45 (e : Evidence) :
    review check_451fcd34a361_45 e = .complete ↔ fulfilled check_451fcd34a361_45 e :=
  complete_iff check_451fcd34a361_45 e
example : tests check_451fcd34a361_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十一条（节选）　绿化施工结束后应当及时清理现场。
及时办理
-/
def check_451fcd34a361_51 : Rule := ⟨.time, "绿化施工结束后", "及时", "清理现场"⟩
theorem rule_451fcd34a361_51 (e : Evidence) :
    review check_451fcd34a361_51 e = .complete ↔ fulfilled check_451fcd34a361_51 e :=
  complete_iff check_451fcd34a361_51 e
example : tests check_451fcd34a361_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第十二条（节选）　任何单位和个人，对正在实施见义勇为的人员，应当及时予以援助和保护；
及时办理
-/
def check_0f8ef197873c_12 : Rule := ⟨.time, "任何单位和个人，对正在实施见义勇为的人员，", "及时", "予以援助和保护"⟩
theorem rule_0f8ef197873c_12 (e : Evidence) :
    review check_0f8ef197873c_12 e = .complete ↔ fulfilled check_0f8ef197873c_12 e :=
  complete_iff check_0f8ef197873c_12 e
example : tests check_0f8ef197873c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第七条（节选）　对从事接触职业病危害作业的女职工，用人单位应当按照有关法律、法规规定组织上岗前、在岗期间和离岗时职业健康检查，
依指定依据办理
-/
def check_6c1afcf18f76_7 : Rule := ⟨.basis, "对从事接触职业病危害作业的女职工，用人单位", "按照有关法律、法规规定", "组织上岗前、在岗期间和离岗时职业健康检查"⟩
theorem rule_6c1afcf18f76_7 (e : Evidence) :
    review check_6c1afcf18f76_7 e = .complete ↔ fulfilled check_6c1afcf18f76_7 e :=
  complete_iff check_6c1afcf18f76_7 e
example : tests check_6c1afcf18f76_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十条（节选）　学校应当每年定期对在职教职工进行违法犯罪信息查询，
逐年办理
-/
def check_b5496b09eb24_20 : Rule := ⟨.period, "学校", "每年", "定期对在职教职工进行违法犯罪信息查询"⟩
theorem rule_b5496b09eb24_20 (e : Evidence) :
    review check_b5496b09eb24_20 e = .complete ↔ fulfilled check_b5496b09eb24_20 e :=
  complete_iff check_b5496b09eb24_20 e
example : tests check_b5496b09eb24_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第二十一条（节选）　法治副校长因工作变动等原因不宜或者不能继续履职的，应当及时告知学校，
及时办理
-/
def check_b5496b09eb24_21 : Rule := ⟨.time, "法治副校长因工作变动等原因不宜或者不能继续履职的，", "及时", "告知学校"⟩
theorem rule_b5496b09eb24_21 (e : Evidence) :
    review check_b5496b09eb24_21 e = .complete ↔ fulfilled check_b5496b09eb24_21 e :=
  complete_iff check_b5496b09eb24_21 e
example : tests check_b5496b09eb24_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十七条（节选）　发现学生遭受或者疑似遭受家庭暴力、虐待、遗弃等不法侵害，或者存在长期无人照料等情形的，学校应当及时向公安、教育、民政等有关行政部门报告。
及时办理
-/
def check_b5496b09eb24_37 : Rule := ⟨.time, "发现学生遭受或者疑似遭受家庭暴力、虐待、遗弃等不法侵害，或者存在长期无人照料等情形的，学校", "及时", "向公安、教育、民政等有关行政部门报告"⟩
theorem rule_b5496b09eb24_37 (e : Evidence) :
    review check_b5496b09eb24_37 e = .complete ↔ fulfilled check_b5496b09eb24_37 e :=
  complete_iff check_b5496b09eb24_37 e
example : tests check_b5496b09eb24_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第五十八条（节选）　生产安全事故造成人员伤害需要抢救治疗的，生产经营单位应当及时组织抢救治疗并支付医疗救治费，
及时办理
-/
def check_9fd29a9da5cc_58 : Rule := ⟨.time, "生产安全事故造成人员伤害需要抢救治疗的，生产经营单位", "及时", "组织抢救治疗并支付医疗救治费"⟩
theorem rule_9fd29a9da5cc_58 (e : Evidence) :
    review check_9fd29a9da5cc_58 e = .complete ↔ fulfilled check_9fd29a9da5cc_58 e :=
  complete_iff check_9fd29a9da5cc_58 e
example : tests check_9fd29a9da5cc_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第四十六条（节选）　从事互联网宗教信息服务，应当按照国家有关规定办理许可、备案等相关手续。
依指定依据办理
-/
def check_ac423f2b220e_46 : Rule := ⟨.basis, "从事互联网宗教信息服务，", "按照国家有关规定", "办理许可、备案等相关手续"⟩
theorem rule_ac423f2b220e_46 (e : Evidence) :
    review check_ac423f2b220e_46 e = .complete ↔ fulfilled check_ac423f2b220e_46 e :=
  complete_iff check_ac423f2b220e_46 e
example : tests check_ac423f2b220e_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第五十六条（节选）　宗教团体、宗教院校、宗教活动场所应当定期以适当方式公布财务收支情况和接受、使用捐赠情况，
周期办理
-/
def check_ac423f2b220e_56 : Rule := ⟨.period, "宗教团体、宗教院校、宗教活动场所", "定期", "以适当方式公布财务收支情况和接受、使用捐赠情况"⟩
theorem rule_ac423f2b220e_56 (e : Evidence) :
    review check_ac423f2b220e_56 e = .complete ↔ fulfilled check_ac423f2b220e_56 e :=
  complete_iff check_ac423f2b220e_56 e
example : tests check_ac423f2b220e_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者常务委员会书面报告。
立即办理
-/
def check_79188b42c64e_30 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者常务委员会书面报告"⟩
theorem rule_79188b42c64e_30 (e : Evidence) :
    review check_79188b42c64e_30 e = .complete ↔ fulfilled check_79188b42c64e_30 e :=
  complete_iff check_79188b42c64e_30 e
example : tests check_79188b42c64e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182d99d7d0182eddbfa372c72
原文节选
第二十八条（节选）　发现涉嫌违法犯罪人员，应当立即向公安机关报告。
立即办理
-/
def check_9a3a72d2880f_28 : Rule := ⟨.time, "发现涉嫌违法犯罪人员，", "立即", "向公安机关报告"⟩
theorem rule_9a3a72d2880f_28 (e : Evidence) :
    review check_9a3a72d2880f_28 e = .complete ↔ fulfilled check_9a3a72d2880f_28 e :=
  complete_iff check_9a3a72d2880f_28 e
example : tests check_9a3a72d2880f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第三十七条（节选）　受委托的执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_0b08bedcdc43_37 : Rule := ⟨.time, "受委托的执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_0b08bedcdc43_37 (e : Evidence) :
    review check_0b08bedcdc43_37 e = .complete ↔ fulfilled check_0b08bedcdc43_37 e :=
  complete_iff check_0b08bedcdc43_37 e
example : tests check_0b08bedcdc43_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十一条（节选）　常务委员会办事机构应当及时将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员。
及时办理
-/
def check_0b08bedcdc43_41 : Rule := ⟨.time, "常务委员会办事机构", "及时", "将有关专题调查研究报告和汇总的有关方面意见发给常务委员会组成人员"⟩
theorem rule_0b08bedcdc43_41 (e : Evidence) :
    review check_0b08bedcdc43_41 e = .complete ↔ fulfilled check_0b08bedcdc43_41 e :=
  complete_iff check_0b08bedcdc43_41 e
example : tests check_0b08bedcdc43_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第四十二条（节选）　专题询问中提出的意见交由有关国家机关研究处理，有关国家机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_0b08bedcdc43_42 : Rule := ⟨.time, "专题询问中提出的意见交由有关国家机关研究处理，有关国家机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_0b08bedcdc43_42 (e : Evidence) :
    review check_0b08bedcdc43_42 e = .complete ↔ fulfilled check_0b08bedcdc43_42 e :=
  complete_iff check_0b08bedcdc43_42 e
example : tests check_0b08bedcdc43_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第六十条（节选）　有关专门委员会或者常务委员会有关工作机构应当及时了解掌握审议意见和决议的办理情况，
及时办理
-/
def check_0b08bedcdc43_60 : Rule := ⟨.time, "有关专门委员会或者常务委员会有关工作机构", "及时", "了解掌握审议意见和决议的办理情况"⟩
theorem rule_0b08bedcdc43_60 (e : Evidence) :
    review check_0b08bedcdc43_60 e = .complete ↔ fulfilled check_0b08bedcdc43_60 e :=
  complete_iff check_0b08bedcdc43_60 e
example : tests check_0b08bedcdc43_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第七条（节选）　经依法批准的城乡规划，应当及时通过当地政府网站或者其他形式公布。
及时办理
-/
def check_8bb9819fece5_7 : Rule := ⟨.time, "经依法批准的城乡规划，", "及时", "通过当地政府网站或者其他形式公布"⟩
theorem rule_8bb9819fece5_7 (e : Evidence) :
    review check_8bb9819fece5_7 e = .complete ↔ fulfilled check_8bb9819fece5_7 e :=
  complete_iff check_8bb9819fece5_7 e
example : tests check_8bb9819fece5_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第四十六条（节选）　建设单位或者个人应当按照建设工程规划许可证、乡村建设规划许可证的规定进行建设。
依指定依据办理
-/
def check_8bb9819fece5_46 : Rule := ⟨.basis, "建设单位或者个人", "按照建设工程规划许可证、乡村建设规划许可证的规定", "进行建设"⟩
theorem rule_8bb9819fece5_46 (e : Evidence) :
    review check_8bb9819fece5_46 e = .complete ↔ fulfilled check_8bb9819fece5_46 e :=
  complete_iff check_8bb9819fece5_46 e
example : tests check_8bb9819fece5_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第四十七条（节选）　各级工会经费收支和资产管理情况应当定期向会员（代表）大会和上一级工会报告，
周期办理
-/
def check_e6a3cf3b0c02_47 : Rule := ⟨.period, "各级工会经费收支和资产管理情况", "定期", "向会员（代表）大会和上一级工会报告"⟩
theorem rule_e6a3cf3b0c02_47 (e : Evidence) :
    review check_e6a3cf3b0c02_47 e = .complete ↔ fulfilled check_e6a3cf3b0c02_47 e :=
  complete_iff check_e6a3cf3b0c02_47 e
example : tests check_e6a3cf3b0c02_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第二十四条（节选）　对协商确定的事项，应当及时组织实施或者监督落实。
及时办理
-/
def check_e013f4ca8f2e_24 : Rule := ⟨.time, "对协商确定的事项，", "及时", "组织实施或者监督落实"⟩
theorem rule_e013f4ca8f2e_24 (e : Evidence) :
    review check_e013f4ca8f2e_24 e = .complete ↔ fulfilled check_e013f4ca8f2e_24 e :=
  complete_iff check_e013f4ca8f2e_24 e
example : tests check_e013f4ca8f2e_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第四十二条（节选）　省、设区的市和有条件的县(市、区)电视台应当定期播出手语和配有字幕的节目。
周期办理
-/
def check_1b7ae0a399a8_42 : Rule := ⟨.period, "省、设区的市和有条件的县(市、区)电视台", "定期", "播出手语和配有字幕的节目"⟩
theorem rule_1b7ae0a399a8_42 (e : Evidence) :
    review check_1b7ae0a399a8_42 e = .complete ↔ fulfilled check_1b7ae0a399a8_42 e :=
  complete_iff check_1b7ae0a399a8_42 e
example : tests check_1b7ae0a399a8_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六条（节选）　上道路行驶的汽车应当按照国家规定配备灭火器、三角警告牌。
依指定依据办理
-/
def check_cfc84faa2a5f_6 : Rule := ⟨.basis, "上道路行驶的汽车", "按照国家规定", "配备灭火器、三角警告牌"⟩
theorem rule_cfc84faa2a5f_6 (e : Evidence) :
    review check_cfc84faa2a5f_6 e = .complete ↔ fulfilled check_cfc84faa2a5f_6 e :=
  complete_iff check_cfc84faa2a5f_6 e
example : tests check_cfc84faa2a5f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十三条（节选）　交通事故发生后，当事人依法自行协商解决的，应当及时向保险公司报案，
及时办理
-/
def check_cfc84faa2a5f_53 : Rule := ⟨.time, "交通事故发生后，当事人依法自行协商解决的，", "及时", "向保险公司报案"⟩
theorem rule_cfc84faa2a5f_53 (e : Evidence) :
    review check_cfc84faa2a5f_53 e = .complete ↔ fulfilled check_cfc84faa2a5f_53 e :=
  complete_iff check_cfc84faa2a5f_53 e
example : tests check_cfc84faa2a5f_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十二条（节选）　有关机关或者单位应当按时将协商结果告知主管机关。
按时办理
-/
def check_1f0192212018_12 : Rule := ⟨.time, "有关机关或者单位", "按时", "将协商结果告知主管机关"⟩
theorem rule_1f0192212018_12 (e : Evidence) :
    review check_1f0192212018_12 e = .complete ↔ fulfilled check_1f0192212018_12 e :=
  complete_iff check_1f0192212018_12 e
example : tests check_1f0192212018_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第四条（节选）　居民委员会每届任期五年，届满应当及时举行换届选举，
及时办理
-/
def check_0e1c11fbaba7_4 : Rule := ⟨.time, "居民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_0e1c11fbaba7_4 (e : Evidence) :
    review check_0e1c11fbaba7_4 e = .complete ↔ fulfilled check_0e1c11fbaba7_4 e :=
  complete_iff check_0e1c11fbaba7_4 e
example : tests check_0e1c11fbaba7_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第四条（节选）　广播电视行政管理部门应当会同城乡规划、建设行政管理部门编制广播电视设施发展专项规划，
会同办理
-/
def check_568a48b678f6_4 : Rule := ⟨.joint, "广播电视行政管理部门", "会同城乡规划、建设行政管理部门", "编制广播电视设施发展专项规划"⟩
theorem rule_568a48b678f6_4 (e : Evidence) :
    review check_568a48b678f6_4 e = .complete ↔ fulfilled check_568a48b678f6_4 e :=
  complete_iff check_568a48b678f6_4 e
example : tests check_568a48b678f6_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十六条（节选）　建设单位或者使用单位应当书面通知施工单位，
书面方式
-/
def check_e9cdd2da3691_36 : Rule := ⟨.written, "建设单位或者使用单位", "书面", "通知施工单位"⟩
theorem rule_e9cdd2da3691_36 (e : Evidence) :
    review check_e9cdd2da3691_36 e = .complete ↔ fulfilled check_e9cdd2da3691_36 e :=
  complete_iff check_e9cdd2da3691_36 e
example : tests check_e9cdd2da3691_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十六条（节选）　发现房屋安全隐患的，应当立即告知房屋使用安全责任人，
立即办理
-/
def check_acc8978a5a84_16 : Rule := ⟨.time, "发现房屋安全隐患的，", "立即", "告知房屋使用安全责任人"⟩
theorem rule_acc8978a5a84_16 (e : Evidence) :
    review check_acc8978a5a84_16 e = .complete ↔ fulfilled check_acc8978a5a84_16 e :=
  complete_iff check_acc8978a5a84_16 e
example : tests check_acc8978a5a84_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十八条（节选）　学校、医院、交通场站、商场、宾馆、饭店、体育场馆、文化娱乐场所等人员密集公共建筑的房屋使用安全责任人，应当每年对房屋的使用安全进行检查，
逐年办理
-/
def check_acc8978a5a84_18 : Rule := ⟨.period, "学校、医院、交通场站、商场、宾馆、饭店、体育场馆、文化娱乐场所等人员密集公共建筑的房屋使用安全责任人，", "每年", "对房屋的使用安全进行检查"⟩
theorem rule_acc8978a5a84_18 (e : Evidence) :
    review check_acc8978a5a84_18 e = .complete ↔ fulfilled check_acc8978a5a84_18 e :=
  complete_iff check_acc8978a5a84_18 e
example : tests check_acc8978a5a84_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十九条（节选）　房屋的勘察、设计、施工、监理等单位应当按照与建设单位签订的合同和有关法律、法规、规章规定承担相应责任。
依指定依据办理
-/
def check_acc8978a5a84_19 : Rule := ⟨.basis, "房屋的勘察、设计、施工、监理等单位", "按照与建设单位签订的合同和有关法律、法规、规章规定", "承担相应责任"⟩
theorem rule_acc8978a5a84_19 (e : Evidence) :
    review check_acc8978a5a84_19 e = .complete ↔ fulfilled check_acc8978a5a84_19 e :=
  complete_iff check_acc8978a5a84_19 e
example : tests check_acc8978a5a84_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十三条（节选）　危险房屋治理通知书要求立即停止使用的，应当及时撤离或者组织人员撤离，
及时办理
-/
def check_acc8978a5a84_43 : Rule := ⟨.time, "危险房屋治理通知书要求立即停止使用的，", "及时", "撤离或者组织人员撤离"⟩
theorem rule_acc8978a5a84_43 (e : Evidence) :
    review check_acc8978a5a84_43 e = .complete ↔ fulfilled check_acc8978a5a84_43 e :=
  complete_iff check_acc8978a5a84_43 e
example : tests check_acc8978a5a84_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第四十九条（节选）　房屋存在局部坍塌、随时有坍塌危险或者其他可能严重危及公共安全、人身安全情形的，乡（镇）人民政府、街道办事处或者住房和城乡建设主管部门、相关行业主管部门应当立即责令停止使用、及时撤离或者组织人员撤离；
立即办理
-/
def check_acc8978a5a84_49 : Rule := ⟨.time, "房屋存在局部坍塌、随时有坍塌危险或者其他可能严重危及公共安全、人身安全情形的，乡（镇）人民政府、街道办事处或者住房和城乡建设主管部门、相关行业主管部门", "立即", "责令停止使用、及时撤离或者组织人员撤离"⟩
theorem rule_acc8978a5a84_49 (e : Evidence) :
    review check_acc8978a5a84_49 e = .complete ↔ fulfilled check_acc8978a5a84_49 e :=
  complete_iff check_acc8978a5a84_49 e
example : tests check_acc8978a5a84_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十六条（节选）　县级人民政府教育行政部门对本行政区域内军人子女接受学前教育、义务教育，应当按照国家和本省有关规定安排到公办幼儿园和中小学校就读。
依指定依据办理
-/
def check_e28281b09d7b_36 : Rule := ⟨.basis, "县级人民政府教育行政部门对本行政区域内军人子女接受学前教育、义务教育，", "按照国家和本省有关规定", "安排到公办幼儿园和中小学校就读"⟩
theorem rule_e28281b09d7b_36 (e : Evidence) :
    review check_e28281b09d7b_36 e = .complete ↔ fulfilled check_e28281b09d7b_36 e :=
  complete_iff check_e28281b09d7b_36 e
example : tests check_e28281b09d7b_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827b3386a77
原文节选
第二十五条（节选）　经常性督导结束，督学应当及时向教育督导机构提交教育督导报告。
及时办理
-/
def check_96bc2f7f8a28_25 : Rule := ⟨.time, "经常性督导结束，督学", "及时", "向教育督导机构提交教育督导报告"⟩
theorem rule_96bc2f7f8a28_25 (e : Evidence) :
    review check_96bc2f7f8a28_25 e = .complete ↔ fulfilled check_96bc2f7f8a28_25 e :=
  complete_iff check_96bc2f7f8a28_25 e
example : tests check_96bc2f7f8a28_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十二条（节选）　确因文物保护、科学研究需要，对馆藏文物取样的，应当按照国家规定报省人民政府文物行政主管部门批准。
依指定依据办理
-/
def check_a0463a945a8f_42 : Rule := ⟨.basis, "确因文物保护、科学研究需要，对馆藏文物取样的，", "按照国家规定", "报省人民政府文物行政主管部门批准"⟩
theorem rule_a0463a945a8f_42 (e : Evidence) :
    review check_a0463a945a8f_42 e = .complete ↔ fulfilled check_a0463a945a8f_42 e :=
  complete_iff check_a0463a945a8f_42 e
example : tests check_a0463a945a8f_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十一条（节选）　无线电监测机构在无线电监测中发现有害干扰，或者收到举报、投诉的，应当及时查找干扰源；
及时办理
-/
def check_e46d7b36361b_21 : Rule := ⟨.time, "无线电监测机构在无线电监测中发现有害干扰，或者收到举报、投诉的，", "及时", "查找干扰源"⟩
theorem rule_e46d7b36361b_21 (e : Evidence) :
    review check_e46d7b36361b_21 e = .complete ↔ fulfilled check_e46d7b36361b_21 e :=
  complete_iff check_e46d7b36361b_21 e
example : tests check_e46d7b36361b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第二十四条（节选）　对性侵害、性骚扰未成年人等违法犯罪行为，学校、幼儿园应当立即向公安、教育部门报告，
立即办理
-/
def check_db4030f7699c_24 : Rule := ⟨.time, "对性侵害、性骚扰未成年人等违法犯罪行为，学校、幼儿园", "立即", "向公安、教育部门报告"⟩
theorem rule_db4030f7699c_24 (e : Evidence) :
    review check_db4030f7699c_24 e = .complete ↔ fulfilled check_db4030f7699c_24 e :=
  complete_iff check_db4030f7699c_24 e
example : tests check_db4030f7699c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十四条（节选）　机关效能建设工作机构应当按照有关规定对机关及其工作人员履行职责的效能情况进行督查，
依指定依据办理
-/
def check_711703063382_24 : Rule := ⟨.basis, "机关效能建设工作机构", "按照有关规定", "对机关及其工作人员履行职责的效能情况进行督查"⟩
theorem rule_711703063382_24 (e : Evidence) :
    review check_711703063382_24 e = .complete ↔ fulfilled check_711703063382_24 e :=
  complete_iff check_711703063382_24 e
example : tests check_711703063382_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省村镇建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b7fe1919
原文节选
第十一条（节选）　地处洪涝、滑坡、地震等自然灾害易发地区的村庄和集镇，应当按照国家和地方的有关规定编制防灾规划。
依指定依据办理
-/
def check_75a7ddc08d4e_11 : Rule := ⟨.basis, "地处洪涝、滑坡、地震等自然灾害易发地区的村庄和集镇，", "按照国家和地方的有关规定", "编制防灾规划"⟩
theorem rule_75a7ddc08d4e_11 (e : Evidence) :
    review check_75a7ddc08d4e_11 e = .complete ↔ fulfilled check_75a7ddc08d4e_11 e :=
  complete_iff check_75a7ddc08d4e_11 e
example : tests check_75a7ddc08d4e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十五条（节选）　村集体应当及时催收、清理各项应收款项。
及时办理
-/
def check_a4e5b9f52cc8_15 : Rule := ⟨.time, "村集体", "及时", "催收、清理各项应收款项"⟩
theorem rule_a4e5b9f52cc8_15 (e : Evidence) :
    review check_a4e5b9f52cc8_15 e = .complete ↔ fulfilled check_a4e5b9f52cc8_15 e :=
  complete_iff check_a4e5b9f52cc8_15 e
example : tests check_a4e5b9f52cc8_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a1f369c6645
原文节选
第十六条（节选）　固定资产的存量、增减变动情况，应当及时准确登记，
及时办理
-/
def check_a4e5b9f52cc8_16 : Rule := ⟨.time, "固定资产的存量、增减变动情况，", "及时", "准确登记"⟩
theorem rule_a4e5b9f52cc8_16 (e : Evidence) :
    review check_a4e5b9f52cc8_16 e = .complete ↔ fulfilled check_a4e5b9f52cc8_16 e :=
  complete_iff check_a4e5b9f52cc8_16 e
example : tests check_a4e5b9f52cc8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十六条（节选）　对幼龄林和中龄林应当及时进行抚育管理，
及时办理
-/
def check_cdf282c000bd_16 : Rule := ⟨.time, "对幼龄林和中龄林", "及时", "进行抚育管理"⟩
theorem rule_cdf282c000bd_16 (e : Evidence) :
    review check_cdf282c000bd_16 e = .complete ↔ fulfilled check_cdf282c000bd_16 e :=
  complete_iff check_cdf282c000bd_16 e
example : tests check_cdf282c000bd_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十六条（节选）　被调查的单位或者个人应当如实提供有关材料。
如实提供
-/
def check_4d05489d519a_26 : Rule := ⟨.truthful, "被调查的单位或者个人", "如实", "提供有关材料"⟩
theorem rule_4d05489d519a_26 (e : Evidence) :
    review check_4d05489d519a_26 e = .complete ↔ fulfilled check_4d05489d519a_26 e :=
  complete_iff check_4d05489d519a_26 e
example : tests check_4d05489d519a_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第五条（节选）　境外申请人委托他人代理的，其授权委托书应当按照国家规定办理公证、认证。
依指定依据办理
-/
def check_b1c0ba6a5e92_5 : Rule := ⟨.basis, "境外申请人委托他人代理的，其授权委托书", "按照国家规定", "办理公证、认证"⟩
theorem rule_b1c0ba6a5e92_5 (e : Evidence) :
    review check_b1c0ba6a5e92_5 e = .complete ↔ fulfilled check_b1c0ba6a5e92_5 e :=
  complete_iff check_b1c0ba6a5e92_5 e
example : tests check_b1c0ba6a5e92_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十条（节选）　重点建设项目的建设单位和重大科研项目的承担单位应当及时建立档案，
及时办理
-/
def check_e1e500a7f7be_10 : Rule := ⟨.time, "重点建设项目的建设单位和重大科研项目的承担单位", "及时", "建立档案"⟩
theorem rule_e1e500a7f7be_10 (e : Evidence) :
    review check_e1e500a7f7be_10 e = .complete ↔ fulfilled check_e1e500a7f7be_10 e :=
  complete_iff check_e1e500a7f7be_10 e
example : tests check_e1e500a7f7be_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc623d3d61
原文节选
第十三条（节选）　机关、团体、企业事业单位和其他组织应当按照有关规定定期向同级国家综合档案馆报送本单位保存的档案资料的计算机目录信息。
依指定依据办理
-/
def check_e1e500a7f7be_13 : Rule := ⟨.basis, "机关、团体、企业事业单位和其他组织", "按照有关规定", "定期向同级国家综合档案馆报送本单位保存的档案资料的计算机目录信息"⟩
theorem rule_e1e500a7f7be_13 (e : Evidence) :
    review check_e1e500a7f7be_13 e = .complete ↔ fulfilled check_e1e500a7f7be_13 e :=
  complete_iff check_e1e500a7f7be_13 e
example : tests check_e1e500a7f7be_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十三条（节选）　竣工后，必须及时清理场地、进行绿化，
及时办理
-/
def check_0bc4ca759e9e_13 : Rule := ⟨.time, "竣工后，", "及时", "清理场地、进行绿化"⟩
theorem rule_0bc4ca759e9e_13 (e : Evidence) :
    review check_0bc4ca759e9e_13 e = .complete ↔ fulfilled check_0bc4ca759e9e_13 e :=
  complete_iff check_0bc4ca759e9e_13 e
example : tests check_0bc4ca759e9e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十三条（节选）　施工结束后，应当及时清理场地，
及时办理
-/
def check_3111ea86d4ef_13 : Rule := ⟨.time, "施工结束后，", "及时", "清理场地"⟩
theorem rule_3111ea86d4ef_13 (e : Evidence) :
    review check_3111ea86d4ef_13 e = .complete ↔ fulfilled check_3111ea86d4ef_13 e :=
  complete_iff check_3111ea86d4ef_13 e
example : tests check_3111ea86d4ef_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第三十八条（节选）　省知识产权管理部门应当会同有关部门建立海外知识产权纠纷应对指导机制，
会同办理
-/
def check_7598e0f34fdd_38 : Rule := ⟨.joint, "省知识产权管理部门", "会同有关部门", "建立海外知识产权纠纷应对指导机制"⟩
theorem rule_7598e0f34fdd_38 (e : Evidence) :
    review check_7598e0f34fdd_38 e = .complete ↔ fulfilled check_7598e0f34fdd_38 e :=
  complete_iff check_7598e0f34fdd_38 e
example : tests check_7598e0f34fdd_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第十二条（节选）　从事气候资源探测活动的气象台站、其他组织和个人，应当按照国家有关规定向省气象主管机构汇交气候资源探测资料。
依指定依据办理
-/
def check_2f2ccac6d2cf_12 : Rule := ⟨.basis, "从事气候资源探测活动的气象台站、其他组织和个人，", "按照国家有关规定", "向省气象主管机构汇交气候资源探测资料"⟩
theorem rule_2f2ccac6d2cf_12 (e : Evidence) :
    review check_2f2ccac6d2cf_12 e = .complete ↔ fulfilled check_2f2ccac6d2cf_12 e :=
  complete_iff check_2f2ccac6d2cf_12 e
example : tests check_2f2ccac6d2cf_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第十四条（节选）　水利工程所有者或者管理者应当按照有关规定开展安全鉴定，
依指定依据办理
-/
def check_9d12f80c5e90_14 : Rule := ⟨.basis, "水利工程所有者或者管理者", "按照有关规定", "开展安全鉴定"⟩
theorem rule_9d12f80c5e90_14 (e : Evidence) :
    review check_9d12f80c5e90_14 e = .complete ↔ fulfilled check_9d12f80c5e90_14 e :=
  complete_iff check_9d12f80c5e90_14 e
example : tests check_9d12f80c5e90_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十二条（节选）　对正在进行的水事违法行为，水行政主管部门应当及时发出《责令停止水事违法行为通知书》，
及时办理
-/
def check_5bae0adced72_12 : Rule := ⟨.time, "对正在进行的水事违法行为，水行政主管部门", "及时", "发出《责令停止水事违法行为通知书》"⟩
theorem rule_5bae0adced72_12 (e : Evidence) :
    review check_5bae0adced72_12 e = .complete ↔ fulfilled check_5bae0adced72_12 e :=
  complete_iff check_5bae0adced72_12 e
example : tests check_5bae0adced72_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十六条（节选）　省、设区的市人民政府生态环境主管部门及其派出机构应当定期发布本行政区域水环境质量状况信息，
周期办理
-/
def check_b68f96ee18c7_16 : Rule := ⟨.period, "省、设区的市人民政府生态环境主管部门及其派出机构", "定期", "发布本行政区域水环境质量状况信息"⟩
theorem rule_b68f96ee18c7_16 (e : Evidence) :
    review check_b68f96ee18c7_16 e = .complete ↔ fulfilled check_b68f96ee18c7_16 e :=
  complete_iff check_b68f96ee18c7_16 e
example : tests check_b68f96ee18c7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第三十条（节选）　技术监控使用的称重用计量器具，应当定期维护、保养、检测，
周期办理
-/
def check_a068e8f87dec_30 : Rule := ⟨.period, "技术监控使用的称重用计量器具，", "定期", "维护、保养、检测"⟩
theorem rule_a068e8f87dec_30 (e : Evidence) :
    review check_a068e8f87dec_30 e = .complete ↔ fulfilled check_a068e8f87dec_30 e :=
  complete_iff check_a068e8f87dec_30 e
example : tests check_a068e8f87dec_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第九条（节选）　经调整或者修改后的布局规划应当及时公布实施。
及时办理
-/
def check_c9b5488f0aca_9 : Rule := ⟨.time, "经调整或者修改后的布局规划", "及时", "公布实施"⟩
theorem rule_c9b5488f0aca_9 (e : Evidence) :
    review check_c9b5488f0aca_9 e = .complete ↔ fulfilled check_c9b5488f0aca_9 e :=
  complete_iff check_c9b5488f0aca_9 e
example : tests check_c9b5488f0aca_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省浅海滩涂水产增养殖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c62af26b15
原文节选
第二十三条（节选）　从事浅海、滩涂水产增养殖的单位和个人，对增养殖场所内发生的疫病，应当及时向渔业行政主管部门报告，
及时办理
-/
def check_c9b5488f0aca_23 : Rule := ⟨.time, "从事浅海、滩涂水产增养殖的单位和个人，对增养殖场所内发生的疫病，", "及时", "向渔业行政主管部门报告"⟩
theorem rule_c9b5488f0aca_23 (e : Evidence) :
    review check_c9b5488f0aca_23 e = .complete ↔ fulfilled check_c9b5488f0aca_23 e :=
  complete_iff check_c9b5488f0aca_23 e
example : tests check_c9b5488f0aca_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第十条（节选）　测制和更新属于设区的市、县（市、区）基础测绘的国家基本比例尺地图、影像图及其数字化产品，应当按照设区的市、县（市、区）人民政府测绘地理信息主管部门的规定进行统一分幅及编号。
依指定依据办理
-/
def check_5ca802163610_10 : Rule := ⟨.basis, "测制和更新属于设区的市、县（市、区）基础测绘的国家基本比例尺地图、影像图及其数字化产品，", "按照设区的市、县（市、区）人民政府测绘地理信息主管部门的规定", "进行统一分幅及编号"⟩
theorem rule_5ca802163610_10 (e : Evidence) :
    review check_5ca802163610_10 e = .complete ↔ fulfilled check_5ca802163610_10 e :=
  complete_iff check_5ca802163610_10 e
example : tests check_5ca802163610_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十五条（节选）　省人民政府测绘地理信息主管部门应当及时将备案信息向测绘地理信息活动所在地设区的市、县（市、区）人民政府测绘地理信息主管部门通报。
及时办理
-/
def check_5ca802163610_25 : Rule := ⟨.time, "省人民政府测绘地理信息主管部门", "及时", "将备案信息向测绘地理信息活动所在地设区的市、县（市、区）人民政府测绘地理信息主管部门通报"⟩
theorem rule_5ca802163610_25 (e : Evidence) :
    review check_5ca802163610_25 e = .complete ↔ fulfilled check_5ca802163610_25 e :=
  complete_iff check_5ca802163610_25 e
example : tests check_5ca802163610_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十六条（节选）　使用智能网联汽车以及其他安装或者集成空间位置传感器的智能设备，对自然地理要素或者地表人工设施的空间坐标等地理信息数据进行采集、存储、传输和处理行为，应当依照法律、法规和国家有关规定进行规范和管理。
依指定依据办理
-/
def check_5ca802163610_26 : Rule := ⟨.basis, "使用智能网联汽车以及其他安装或者集成空间位置传感器的智能设备，对自然地理要素或者地表人工设施的空间坐标等地理信息数据进行采集、存储、传输和处理行为，", "依照法律、法规和国家有关规定", "进行规范和管理"⟩
theorem rule_5ca802163610_26 (e : Evidence) :
    review check_5ca802163610_26 e = .complete ↔ fulfilled check_5ca802163610_26 e :=
  complete_iff check_5ca802163610_26 e
example : tests check_5ca802163610_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十六条（节选）　海上搜救中心应当及时向参加搜救的船舶、海上设施、航空器及人员通报海上搜寻救助行动中止、恢复和终止的决定，
及时办理
-/
def check_f310a655a25c_26 : Rule := ⟨.time, "海上搜救中心", "及时", "向参加搜救的船舶、海上设施、航空器及人员通报海上搜寻救助行动中止、恢复和终止的决定"⟩
theorem rule_f310a655a25c_26 (e : Evidence) :
    review check_f310a655a25c_26 e = .complete ↔ fulfilled check_f310a655a25c_26 e :=
  complete_iff check_f310a655a25c_26 e
example : tests check_f310a655a25c_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第三十八条（节选）　海上搜救中心应当定期组织开展应对不同险情的海上搜寻救助训练或者演习。
周期办理
-/
def check_f310a655a25c_38 : Rule := ⟨.period, "海上搜救中心", "定期", "组织开展应对不同险情的海上搜寻救助训练或者演习"⟩
theorem rule_f310a655a25c_38 (e : Evidence) :
    review check_f310a655a25c_38 e = .complete ↔ fulfilled check_f310a655a25c_38 e :=
  complete_iff check_f310a655a25c_38 e
example : tests check_f310a655a25c_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十九条（节选）　沿海县级以上地方人民政府海洋行政主管部门应当定期公示项目用海审批事项的依据、条件、程序、期限以及需要提交的材料目录、申请书示范文本等；
周期办理
-/
def check_5d90097a694d_19 : Rule := ⟨.period, "沿海县级以上地方人民政府海洋行政主管部门", "定期", "公示项目用海审批事项的依据、条件、程序、期限以及需要提交的材料目录、申请书示范文本等"⟩
theorem rule_5d90097a694d_19 (e : Evidence) :
    review check_5d90097a694d_19 e = .complete ↔ fulfilled check_5d90097a694d_19 e :=
  complete_iff check_5d90097a694d_19 e
example : tests check_5d90097a694d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第二十七条（节选）　省人民政府环境保护行政主管部门应当会同海洋与渔业行政主管部门建立入海排污口信息系统，
会同办理
-/
def check_f2574a4b8563_27 : Rule := ⟨.joint, "省人民政府环境保护行政主管部门", "会同海洋与渔业行政主管部门", "建立入海排污口信息系统"⟩
theorem rule_f2574a4b8563_27 (e : Evidence) :
    review check_f2574a4b8563_27 e = .complete ↔ fulfilled check_f2574a4b8563_27 e :=
  complete_iff check_f2574a4b8563_27 e
example : tests check_f2574a4b8563_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十一条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_827a225daf50_11 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_827a225daf50_11 (e : Evidence) :
    review check_827a225daf50_11 e = .complete ↔ fulfilled check_827a225daf50_11 e :=
  complete_iff check_827a225daf50_11 e
example : tests check_827a225daf50_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十二条（节选）　发生海洋环境污染事故时，责任人必须立即采取处理措施，
立即办理
-/
def check_827a225daf50_12 : Rule := ⟨.time, "发生海洋环境污染事故时，责任人", "立即", "采取处理措施"⟩
theorem rule_827a225daf50_12 (e : Evidence) :
    review check_827a225daf50_12 e = .complete ↔ fulfilled check_827a225daf50_12 e :=
  complete_iff check_827a225daf50_12 e
example : tests check_827a225daf50_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十四条（节选）　沿海县级以上地方人民政府海洋行政主管部门应当定期对上述保护区内海洋环境质量进行监测。
周期办理
-/
def check_827a225daf50_14 : Rule := ⟨.period, "沿海县级以上地方人民政府海洋行政主管部门", "定期", "对上述保护区内海洋环境质量进行监测"⟩
theorem rule_827a225daf50_14 (e : Evidence) :
    review check_827a225daf50_14 e = .complete ↔ fulfilled check_827a225daf50_14 e :=
  complete_iff check_827a225daf50_14 e
example : tests check_827a225daf50_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十三条（节选）　海洋工程建设单位或者使用者，应当及时拆除可能污染海洋环境或者影响海上交通安全的废弃的构筑物和附属设施。
及时办理
-/
def check_827a225daf50_23 : Rule := ⟨.time, "海洋工程建设单位或者使用者，", "及时", "拆除可能污染海洋环境或者影响海上交通安全的废弃的构筑物和附属设施"⟩
theorem rule_827a225daf50_23 (e : Evidence) :
    review check_827a225daf50_23 e = .complete ↔ fulfilled check_827a225daf50_23 e :=
  complete_iff check_827a225daf50_23 e
example : tests check_827a225daf50_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十一条（节选）　对较大以上火灾事故整改措施落实情况，由县级以上地方人民政府组织有关部门进行评估，评估结果应当及时向社会公开。
及时办理
-/
def check_ef8e53219b83_51 : Rule := ⟨.time, "对较大以上火灾事故整改措施落实情况，由县级以上地方人民政府组织有关部门进行评估，评估结果", "及时", "向社会公开"⟩
theorem rule_ef8e53219b83_51 (e : Evidence) :
    review check_ef8e53219b83_51 e = .complete ↔ fulfilled check_ef8e53219b83_51 e :=
  complete_iff check_ef8e53219b83_51 e
example : tests check_ef8e53219b83_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第五十九条（节选）　依法从事建设工程消防设计审查验收、消防设施维护保养检测、消防安全评估等消防技术服务机构，应当按照法律法规、消防技术标准和有关规定提供服务，
依指定依据办理
-/
def check_ef8e53219b83_59 : Rule := ⟨.basis, "依法从事建设工程消防设计审查验收、消防设施维护保养检测、消防安全评估等消防技术服务机构，", "按照法律法规、消防技术标准和有关规定", "提供服务"⟩
theorem rule_ef8e53219b83_59 (e : Evidence) :
    review check_ef8e53219b83_59 e = .complete ↔ fulfilled check_ef8e53219b83_59 e :=
  complete_iff check_ef8e53219b83_59 e
example : tests check_ef8e53219b83_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第二十条（节选）　船舶进出渔港，应当按照国家有关规定办理签证，
依指定依据办理
-/
def check_e15f6fdb746a_20 : Rule := ⟨.basis, "船舶进出渔港，", "按照国家有关规定", "办理签证"⟩
theorem rule_e15f6fdb746a_20 (e : Evidence) :
    review check_e15f6fdb746a_20 e = .complete ↔ fulfilled check_e15f6fdb746a_20 e :=
  complete_iff check_e15f6fdb746a_20 e
example : tests check_e15f6fdb746a_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十五条（节选）　沿海渔业无线电岸台（站）应当及时掌握和传递海上灾害性气候信息和渔情信息，
及时办理
-/
def check_e15f6fdb746a_35 : Rule := ⟨.time, "沿海渔业无线电岸台（站）", "及时", "掌握和传递海上灾害性气候信息和渔情信息"⟩
theorem rule_e15f6fdb746a_35 (e : Evidence) :
    review check_e15f6fdb746a_35 e = .complete ↔ fulfilled check_e15f6fdb746a_35 e :=
  complete_iff check_e15f6fdb746a_35 e
example : tests check_e15f6fdb746a_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第十六条（节选）　港口岸线使用人依法转让港口岸线使用权或者终止使用港口岸线的，应当书面报告所在地港口管理部门，
书面方式
-/
def check_5ab1fd097ab2_16 : Rule := ⟨.written, "港口岸线使用人依法转让港口岸线使用权或者终止使用港口岸线的，", "书面", "报告所在地港口管理部门"⟩
theorem rule_5ab1fd097ab2_16 (e : Evidence) :
    review check_5ab1fd097ab2_16 e = .complete ↔ fulfilled check_5ab1fd097ab2_16 e :=
  complete_iff check_5ab1fd097ab2_16 e
example : tests check_5ab1fd097ab2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第三十六条（节选）　港口行政管理部门应当及时采取有效措施进行处理。
及时办理
-/
def check_5ab1fd097ab2_36 : Rule := ⟨.time, "港口行政管理部门", "及时", "采取有效措施进行处理"⟩
theorem rule_5ab1fd097ab2_36 (e : Evidence) :
    review check_5ab1fd097ab2_36 e = .complete ↔ fulfilled check_5ab1fd097ab2_36 e :=
  complete_iff check_5ab1fd097ab2_36 e
example : tests check_5ab1fd097ab2_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第三十七条（节选）　阻塞港口情况严重，调配港口内资源无法解决的，港口行政管理部门应当及时报告港口所在地人民政府，
及时办理
-/
def check_5ab1fd097ab2_37 : Rule := ⟨.time, "阻塞港口情况严重，调配港口内资源无法解决的，港口行政管理部门", "及时", "报告港口所在地人民政府"⟩
theorem rule_5ab1fd097ab2_37 (e : Evidence) :
    review check_5ab1fd097ab2_37 e = .complete ↔ fulfilled check_5ab1fd097ab2_37 e :=
  complete_iff check_5ab1fd097ab2_37 e
example : tests check_5ab1fd097ab2_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十七条（节选）　对农用薄膜、农药包装物、捕捞网具等不可降解或者难以腐烂的废弃物，使用者应当及时清除或者回收。
及时办理
-/
def check_34bc449f8e32_27 : Rule := ⟨.time, "对农用薄膜、农药包装物、捕捞网具等不可降解或者难以腐烂的废弃物，使用者", "及时", "清除或者回收"⟩
theorem rule_34bc449f8e32_27 (e : Evidence) :
    review check_34bc449f8e32_27 e = .complete ↔ fulfilled check_34bc449f8e32_27 e :=
  complete_iff check_34bc449f8e32_27 e
example : tests check_34bc449f8e32_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十二条（节选）　施工单位、作业者在施工过程中发现地下有不明燃气管线，或者燃气管线实际走向、位置与地下燃气管线资料不符的，应当立即停止施工，
立即办理
-/
def check_1289ae3a3fe4_52 : Rule := ⟨.time, "施工单位、作业者在施工过程中发现地下有不明燃气管线，或者燃气管线实际走向、位置与地下燃气管线资料不符的，", "立即", "停止施工"⟩
theorem rule_1289ae3a3fe4_52 (e : Evidence) :
    review check_1289ae3a3fe4_52 e = .complete ↔ fulfilled check_1289ae3a3fe4_52 e :=
  complete_iff check_1289ae3a3fe4_52 e
example : tests check_1289ae3a3fe4_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处和村民委员会、居民委员会应当定期组织开展灭除老鼠、苍蝇、蚊子和蟑螂等病媒生物体及消除其孳生场所的活动；
周期办理
-/
def check_25d68d00f837_15 : Rule := ⟨.period, "乡（镇）人民政府、街道办事处和村民委员会、居民委员会", "定期", "组织开展灭除老鼠、苍蝇、蚊子和蟑螂等病媒生物体及消除其孳生场所的活动"⟩
theorem rule_25d68d00f837_15 (e : Evidence) :
    review check_25d68d00f837_15 e = .complete ↔ fulfilled check_25d68d00f837_15 e :=
  complete_iff check_25d68d00f837_15 e
example : tests check_25d68d00f837_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第十六条（节选）　经占总人数百分之二十以上业主提议，或者有业主大会议事规则、管理规约、业主委员会章程规定的其他情形，业主委员会应当及时组织召开业主大会临时会议。
及时办理
-/
def check_52156570acf2_16 : Rule := ⟨.time, "经占总人数百分之二十以上业主提议，或者有业主大会议事规则、管理规约、业主委员会章程规定的其他情形，业主委员会", "及时", "组织召开业主大会临时会议"⟩
theorem rule_52156570acf2_16 (e : Evidence) :
    review check_52156570acf2_16 e = .complete ↔ fulfilled check_52156570acf2_16 e :=
  complete_iff check_52156570acf2_16 e
example : tests check_52156570acf2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第二十九条（节选）　业主大会和业主委员会工作经费的使用情况、上一年度本区域物业共有部位经营所得收益收支明细情况应当定期在物业服务区域内醒目位置公布，
周期办理
-/
def check_52156570acf2_29 : Rule := ⟨.period, "业主大会和业主委员会工作经费的使用情况、上一年度本区域物业共有部位经营所得收益收支明细情况", "定期", "在物业服务区域内醒目位置公布"⟩
theorem rule_52156570acf2_29 (e : Evidence) :
    review check_52156570acf2_29 e = .complete ↔ fulfilled check_52156570acf2_29 e :=
  complete_iff check_52156570acf2_29 e
example : tests check_52156570acf2_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第七条（节选）　报刊、广播、电视、网络等应当定期刊播献血公益广告，
周期办理
-/
def check_87af5dab2e76_7 : Rule := ⟨.period, "报刊、广播、电视、网络等", "定期", "刊播献血公益广告"⟩
theorem rule_87af5dab2e76_7 (e : Evidence) :
    review check_87af5dab2e76_7 e = .complete ↔ fulfilled check_87af5dab2e76_7 e :=
  complete_iff check_87af5dab2e76_7 e
example : tests check_87af5dab2e76_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第十九条（节选）　生态环境网格员巡查发现本辖区内环境违法行为，应当立即提醒、劝阻、告诫，
立即办理
-/
def check_476cf185ee3b_19 : Rule := ⟨.time, "生态环境网格员巡查发现本辖区内环境违法行为，", "立即", "提醒、劝阻、告诫"⟩
theorem rule_476cf185ee3b_19 (e : Evidence) :
    review check_476cf185ee3b_19 e = .complete ↔ fulfilled check_476cf185ee3b_19 e :=
  complete_iff check_476cf185ee3b_19 e
example : tests check_476cf185ee3b_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十一条（节选）　突发环境事件发生后，地方各级人民政府应当立即启动应急预案，
立即办理
-/
def check_476cf185ee3b_51 : Rule := ⟨.time, "突发环境事件发生后，地方各级人民政府", "立即", "启动应急预案"⟩
theorem rule_476cf185ee3b_51 (e : Evidence) :
    review check_476cf185ee3b_51 e = .complete ↔ fulfilled check_476cf185ee3b_51 e :=
  complete_iff check_476cf185ee3b_51 e
example : tests check_476cf185ee3b_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第五十六条（节选）　省人民政府生态环境主管部门应当定期统一发布本省环境质量状况公报。
周期办理
-/
def check_476cf185ee3b_56 : Rule := ⟨.period, "省人民政府生态环境主管部门", "定期", "统一发布本省环境质量状况公报"⟩
theorem rule_476cf185ee3b_56 (e : Evidence) :
    review check_476cf185ee3b_56 e = .complete ↔ fulfilled check_476cf185ee3b_56 e :=
  complete_iff check_476cf185ee3b_56 e
example : tests check_476cf185ee3b_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第四十六条（节选）　对完成信用修复的信用主体，社会信用综合管理部门和行业领域信用管理部门应当及时更新信用评价结果，
及时办理
-/
def check_57dff31da651_46 : Rule := ⟨.time, "对完成信用修复的信用主体，社会信用综合管理部门和行业领域信用管理部门", "及时", "更新信用评价结果"⟩
theorem rule_57dff31da651_46 (e : Evidence) :
    review check_57dff31da651_46 e = .complete ↔ fulfilled check_57dff31da651_46 e :=
  complete_iff check_57dff31da651_46 e
example : tests check_57dff31da651_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省种子条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ebdf05a1094
原文节选
第七条（节选）　省人民政府农业农村、林业等有关主管部门应当按照国家有关规定开展种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用,确定并公布本省重点保护和利用的种质资源名录。
依指定依据办理
-/
def check_8bdf4ba8a836_7 : Rule := ⟨.basis, "省人民政府农业农村、林业等有关主管部门", "按照国家有关规定", "开展种质资源的普查、收集、整理、鉴定、登记、保存、交流和利用,确定并公布本省重点保护和利用的种质资源名录"⟩
theorem rule_8bdf4ba8a836_7 (e : Evidence) :
    review check_8bdf4ba8a836_7 e = .complete ↔ fulfilled check_8bdf4ba8a836_7 e :=
  complete_iff check_8bdf4ba8a836_7 e
example : tests check_8bdf4ba8a836_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四十六条（节选）　粮食生产经营者发现进入批发、零售市场作为食用用途的粮食不符合食品安全标准或者有证据证明可能危害人体健康的，应当立即停止生产经营，
立即办理
-/
def check_3eec6a90b5bc_46 : Rule := ⟨.time, "粮食生产经营者发现进入批发、零售市场作为食用用途的粮食不符合食品安全标准或者有证据证明可能危害人体健康的，", "立即", "停止生产经营"⟩
theorem rule_3eec6a90b5bc_46 (e : Evidence) :
    review check_3eec6a90b5bc_46 e = .complete ↔ fulfilled check_3eec6a90b5bc_46 e :=
  complete_iff check_3eec6a90b5bc_46 e
example : tests check_3eec6a90b5bc_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十三条（节选）　县级以上地方红十字会应当每年向社会公开经审计的捐赠收支情况报告，
逐年办理
-/
def check_73a95ddf73e6_23 : Rule := ⟨.period, "县级以上地方红十字会", "每年", "向社会公开经审计的捐赠收支情况报告"⟩
theorem rule_73a95ddf73e6_23 (e : Evidence) :
    review check_73a95ddf73e6_23 e = .complete ↔ fulfilled check_73a95ddf73e6_23 e :=
  complete_iff check_73a95ddf73e6_23 e
example : tests check_73a95ddf73e6_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第八条（节选）　设区的市、县级人民政府住房和城乡建设主管部门应当会同自然资源等有关部门组织编制本行政区域绿色建筑专项规划，
会同办理
-/
def check_86fe564a3c5e_8 : Rule := ⟨.joint, "设区的市、县级人民政府住房和城乡建设主管部门", "会同自然资源等有关部门", "组织编制本行政区域绿色建筑专项规划"⟩
theorem rule_86fe564a3c5e_8 (e : Evidence) :
    review check_86fe564a3c5e_8 e = .complete ↔ fulfilled check_86fe564a3c5e_8 e :=
  complete_iff check_86fe564a3c5e_8 e
example : tests check_86fe564a3c5e_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十九条（节选）　在通航水域发生沉船、沉物的当事人应当立即采取措施，
立即办理
-/
def check_8279be21f511_29 : Rule := ⟨.time, "在通航水域发生沉船、沉物的当事人", "立即", "采取措施"⟩
theorem rule_8279be21f511_29 (e : Evidence) :
    review check_8279be21f511_29 e = .complete ↔ fulfilled check_8279be21f511_29 e :=
  complete_iff check_8279be21f511_29 e
example : tests check_8279be21f511_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十五条（节选）　有关单位或者个人应当如实反映情况，
如实提供
-/
def check_8279be21f511_35 : Rule := ⟨.truthful, "有关单位或者个人", "如实", "反映情况"⟩
theorem rule_8279be21f511_35 (e : Evidence) :
    review check_8279be21f511_35 e = .complete ↔ fulfilled check_8279be21f511_35 e :=
  complete_iff check_8279be21f511_35 e
example : tests check_8279be21f511_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第三十二条（节选）　重点用能单位应当每年第一季度前向县级以上地方人民政府节能主管部门报送上年度的能源利用状况报告。
逐年办理
-/
def check_d3d7983851b4_32 : Rule := ⟨.period, "重点用能单位", "每年", "第一季度前向县级以上地方人民政府节能主管部门报送上年度的能源利用状况报告"⟩
theorem rule_d3d7983851b4_32 (e : Evidence) :
    review check_d3d7983851b4_32 e = .complete ↔ fulfilled check_d3d7983851b4_32 e :=
  complete_iff check_d3d7983851b4_32 e
example : tests check_d3d7983851b4_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十一条（节选）　利用可再生资源生产的电量，电网企业应当按照国家及本省的有关规定予以收购、全额上网。
依指定依据办理
-/
def check_d3d7983851b4_41 : Rule := ⟨.basis, "利用可再生资源生产的电量，电网企业", "按照国家及本省的有关规定", "予以收购、全额上网"⟩
theorem rule_d3d7983851b4_41 (e : Evidence) :
    review check_d3d7983851b4_41 e = .complete ↔ fulfilled check_d3d7983851b4_41 e :=
  complete_iff check_d3d7983851b4_41 e
example : tests check_d3d7983851b4_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf633aae4ea1
原文节选
第四十二条（节选）　省人民政府财政部门应当会同同级节能主管部门制定并公布节能产品政府采购清单，
会同办理
-/
def check_d3d7983851b4_42 : Rule := ⟨.joint, "省人民政府财政部门", "会同同级节能主管部门", "制定并公布节能产品政府采购清单"⟩
theorem rule_d3d7983851b4_42 (e : Evidence) :
    review check_d3d7983851b4_42 e = .complete ↔ fulfilled check_d3d7983851b4_42 e :=
  complete_iff check_d3d7983851b4_42 e
example : tests check_d3d7983851b4_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十七条（节选）　省人民政府财政主管部门应当会同价格主管部门编制全省行政事业性收费目录清单，
会同办理
-/
def check_f3d71c1a3787_17 : Rule := ⟨.joint, "省人民政府财政主管部门", "会同价格主管部门", "编制全省行政事业性收费目录清单"⟩
theorem rule_f3d71c1a3787_17 (e : Evidence) :
    review check_f3d71c1a3787_17 e = .complete ↔ fulfilled check_f3d71c1a3787_17 e :=
  complete_iff check_f3d71c1a3787_17 e
example : tests check_f3d71c1a3787_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第四十三条（节选）　行政执法机关在随机抽查后应当及时依法向社会公布抽查情况及查处结果。
及时办理
-/
def check_10af3cef6da8_43 : Rule := ⟨.time, "行政执法机关在随机抽查后", "及时", "依法向社会公布抽查情况及查处结果"⟩
theorem rule_10af3cef6da8_43 (e : Evidence) :
    review check_10af3cef6da8_43 e = .complete ↔ fulfilled check_10af3cef6da8_43 e :=
  complete_iff check_10af3cef6da8_43 e
example : tests check_10af3cef6da8_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e13e492026
原文节选
第十四条（节选）　财政资金的征收、分配和使用单位应当按照国家规定设置财政资金账户。
依指定依据办理
-/
def check_69957600e75c_14 : Rule := ⟨.basis, "财政资金的征收、分配和使用单位", "按照国家规定", "设置财政资金账户"⟩
theorem rule_69957600e75c_14 (e : Evidence) :
    review check_69957600e75c_14 e = .complete ↔ fulfilled check_69957600e75c_14 e :=
  complete_iff check_69957600e75c_14 e
example : tests check_69957600e75c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十四条（节选）　违法建设处置部门和乡（镇）人民政府应当及时将违法建设处置决定及其执行情况告知国土资源、林业、质量监督、工商、卫生、食品药品监督、文化体育、公安、消防、税务等部门和供水、供电、供气等单位。
及时办理
-/
def check_bb9214469b24_24 : Rule := ⟨.time, "违法建设处置部门和乡（镇）人民政府", "及时", "将违法建设处置决定及其执行情况告知国土资源、林业、质量监督、工商、卫生、食品药品监督、文化体育、公安、消防、税务等部门和供水、供电、供气等单位"⟩
theorem rule_bb9214469b24_24 (e : Evidence) :
    review check_bb9214469b24_24 e = .complete ↔ fulfilled check_bb9214469b24_24 e :=
  complete_iff check_bb9214469b24_24 e
example : tests check_bb9214469b24_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

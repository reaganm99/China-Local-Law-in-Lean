import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第六十七条（节选）　本市依托12345市民服务热线建立未成年人保护热线，相关部门应当及时受理、转介侵犯未成年人合法权益的投诉、举报，
及时办理
-/
def check_c997d5bb5253_67 : Rule := ⟨.time, "本市依托12345市民服务热线建立未成年人保护热线，相关部门", "及时", "受理、转介侵犯未成年人合法权益的投诉、举报"⟩
theorem rule_c997d5bb5253_67 (e : Evidence) :
    review check_c997d5bb5253_67 e = .complete ↔ fulfilled check_c997d5bb5253_67 e :=
  complete_iff check_c997d5bb5253_67 e
example : tests check_c997d5bb5253_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十二条（节选）　民政部门应当会同相关部门加强对丧失父母的孤儿的保障，
会同办理
-/
def check_c997d5bb5253_82 : Rule := ⟨.joint, "民政部门", "会同相关部门", "加强对丧失父母的孤儿的保障"⟩
theorem rule_c997d5bb5253_82 (e : Evidence) :
    review check_c997d5bb5253_82 e = .complete ↔ fulfilled check_c997d5bb5253_82 e :=
  complete_iff check_c997d5bb5253_82 e
example : tests check_c997d5bb5253_82 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十九条（节选）　机关事务管理、发展改革、财政部门应当会同有关部门编制本级机关办公用房配置保障规划，
会同办理
-/
def check_374ee63cd649_19 : Rule := ⟨.joint, "机关事务管理、发展改革、财政部门", "会同有关部门", "编制本级机关办公用房配置保障规划"⟩
theorem rule_374ee63cd649_19 (e : Evidence) :
    review check_374ee63cd649_19 e = .complete ↔ fulfilled check_374ee63cd649_19 e :=
  complete_iff check_374ee63cd649_19 e
example : tests check_374ee63cd649_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十二条（节选）　机关事务管理部门应当会同发展改革等部门组织编制并实施本级机关资源节约和循环经济发展规划、年度工作计划、能源消耗定额标准等。
会同办理
-/
def check_374ee63cd649_32 : Rule := ⟨.joint, "机关事务管理部门", "会同发展改革等部门", "组织编制并实施本级机关资源节约和循环经济发展规划、年度工作计划、能源消耗定额标准等"⟩
theorem rule_374ee63cd649_32 (e : Evidence) :
    review check_374ee63cd649_32 e = .complete ↔ fulfilled check_374ee63cd649_32 e :=
  complete_iff check_374ee63cd649_32 e
example : tests check_374ee63cd649_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第十八条（节选）　投票结束后，投票站的选举工作人员应当立即将投票箱集中到选举会场统一启封，
立即办理
-/
def check_c9dfe2428413_18 : Rule := ⟨.time, "投票结束后，投票站的选举工作人员", "立即", "将投票箱集中到选举会场统一启封"⟩
theorem rule_c9dfe2428413_18 (e : Evidence) :
    review check_c9dfe2428413_18 e = .complete ↔ fulfilled check_c9dfe2428413_18 e :=
  complete_iff check_c9dfe2428413_18 e
example : tests check_c9dfe2428413_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第二十七条（节选）　市标准化行政主管部门应当会同有关行政管理部门完善本市国际标准化工作机制，
会同办理
-/
def check_d4b3f4024383_27 : Rule := ⟨.joint, "市标准化行政主管部门", "会同有关行政管理部门", "完善本市国际标准化工作机制"⟩
theorem rule_d4b3f4024383_27 (e : Evidence) :
    review check_d4b3f4024383_27 e = .complete ↔ fulfilled check_d4b3f4024383_27 e :=
  complete_iff check_d4b3f4024383_27 e
example : tests check_d4b3f4024383_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第五十二条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理，
及时办理
-/
def check_d5645e67f5b6_52 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "依法处理"⟩
theorem rule_d5645e67f5b6_52 (e : Evidence) :
    review check_d5645e67f5b6_52 e = .complete ↔ fulfilled check_d5645e67f5b6_52 e :=
  complete_iff check_d5645e67f5b6_52 e
example : tests check_d5645e67f5b6_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第十三条（节选）　检验检测机构在从事检验检测活动中发现被检对象不符合法定要求或者强制性标准，可能存在严重危害环境或者公共安全情形的，应当立即向检验检测监督管理部门报告。
立即办理
-/
def check_7efc45a17005_13 : Rule := ⟨.time, "检验检测机构在从事检验检测活动中发现被检对象不符合法定要求或者强制性标准，可能存在严重危害环境或者公共安全情形的，", "立即", "向检验检测监督管理部门报告"⟩
theorem rule_7efc45a17005_13 (e : Evidence) :
    review check_7efc45a17005_13 e = .complete ↔ fulfilled check_7efc45a17005_13 e :=
  complete_iff check_7efc45a17005_13 e
example : tests check_7efc45a17005_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第二十九条（节选）　市市场监管部门应当会同其他资质许可部门公布取得资质许可的检验检测机构名录及其项目范围，
会同办理
-/
def check_7efc45a17005_29 : Rule := ⟨.joint, "市市场监管部门", "会同其他资质许可部门", "公布取得资质许可的检验检测机构名录及其项目范围"⟩
theorem rule_7efc45a17005_29 (e : Evidence) :
    review check_7efc45a17005_29 e = .complete ↔ fulfilled check_7efc45a17005_29 e :=
  complete_iff check_7efc45a17005_29 e
example : tests check_7efc45a17005_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第九条（节选）　经批准设立的殡葬服务单位，应当按照有关规定向其他行政管理部门办理相应的审批、登记手续。
依指定依据办理
-/
def check_39929d89fc2b_9 : Rule := ⟨.basis, "经批准设立的殡葬服务单位，", "按照有关规定", "向其他行政管理部门办理相应的审批、登记手续"⟩
theorem rule_39929d89fc2b_9 (e : Evidence) :
    review check_39929d89fc2b_9 e = .complete ↔ fulfilled check_39929d89fc2b_9 e :=
  complete_iff check_39929d89fc2b_9 e
example : tests check_39929d89fc2b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十六条（节选）　民政部门应当会同发展改革、公安、市场监管、卫生健康、规划资源等部门建立联合监管机制，
会同办理
-/
def check_39929d89fc2b_16 : Rule := ⟨.joint, "民政部门", "会同发展改革、公安、市场监管、卫生健康、规划资源等部门", "建立联合监管机制"⟩
theorem rule_39929d89fc2b_16 (e : Evidence) :
    review check_39929d89fc2b_16 e = .complete ↔ fulfilled check_39929d89fc2b_16 e :=
  complete_iff check_39929d89fc2b_16 e
example : tests check_39929d89fc2b_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十七条（节选）　对继续妊娠可能危及其健康的，医师应当及时提出终止妊娠的医学意见。
及时办理
-/
def check_014077948906_27 : Rule := ⟨.time, "对继续妊娠可能危及其健康的，医师", "及时", "提出终止妊娠的医学意见"⟩
theorem rule_014077948906_27 (e : Evidence) :
    review check_014077948906_27 e = .complete ↔ fulfilled check_014077948906_27 e :=
  complete_iff check_014077948906_27 e
example : tests check_014077948906_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十九条（节选）　经产前诊断，确定胎儿有严重遗传性疾病或者严重缺陷的，医师应当及时提出终止妊娠的医学意见。
及时办理
-/
def check_014077948906_29 : Rule := ⟨.time, "经产前诊断，确定胎儿有严重遗传性疾病或者严重缺陷的，医师", "及时", "提出终止妊娠的医学意见"⟩
theorem rule_014077948906_29 (e : Evidence) :
    review check_014077948906_29 e = .complete ↔ fulfilled check_014077948906_29 e :=
  complete_iff check_014077948906_29 e
example : tests check_014077948906_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第七条（节选）　机场地区土地应当根据国家和本市的有关规定实行有偿使用。
依指定依据办理
-/
def check_a263785f8cf4_7 : Rule := ⟨.basis, "机场地区土地", "根据国家和本市的有关规定", "实行有偿使用"⟩
theorem rule_a263785f8cf4_7 (e : Evidence) :
    review check_a263785f8cf4_7 e = .complete ↔ fulfilled check_a263785f8cf4_7 e :=
  complete_iff check_a263785f8cf4_7 e
example : tests check_a263785f8cf4_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第四十八条（节选）　机场管理机构应当会同有关行政管理部门组织、协调全市性重大或者重要涉外活动在机场地区内的接待工作，
会同办理
-/
def check_a263785f8cf4_48 : Rule := ⟨.joint, "机场管理机构", "会同有关行政管理部门", "组织、协调全市性重大或者重要涉外活动在机场地区内的接待工作"⟩
theorem rule_a263785f8cf4_48 (e : Evidence) :
    review check_a263785f8cf4_48 e = .complete ↔ fulfilled check_a263785f8cf4_48 e :=
  complete_iff check_a263785f8cf4_48 e
example : tests check_a263785f8cf4_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十条（节选）　对评价中发现的问题，机场管理机构应当及时处理和改进，
及时办理
-/
def check_a263785f8cf4_50 : Rule := ⟨.time, "对评价中发现的问题，机场管理机构", "及时", "处理和改进"⟩
theorem rule_a263785f8cf4_50 (e : Evidence) :
    review check_a263785f8cf4_50 e = .complete ↔ fulfilled check_a263785f8cf4_50 e :=
  complete_iff check_a263785f8cf4_50 e
example : tests check_a263785f8cf4_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第十二条（节选）　市场监管部门应当向社会公布举报方式，
社会公开
-/
def check_c452535b2b0c_12 : Rule := ⟨.publicNotice, "市场监管部门", "向社会", "公布举报方式"⟩
theorem rule_c452535b2b0c_12 (e : Evidence) :
    review check_c452535b2b0c_12 e = .complete ↔ fulfilled check_c452535b2b0c_12 e :=
  complete_iff check_c452535b2b0c_12 e
example : tests check_c452535b2b0c_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十五条（节选）　水务（海洋）、生态环境、农业农村和民航等行业主管部门所属的气象台站及其他从事气象探测的组织和个人，应当按照国家规定开展气象探测活动，
依指定依据办理
-/
def check_3d1bc764b829_15 : Rule := ⟨.basis, "水务（海洋）、生态环境、农业农村和民航等行业主管部门所属的气象台站及其他从事气象探测的组织和个人，", "按照国家规定", "开展气象探测活动"⟩
theorem rule_3d1bc764b829_15 (e : Evidence) :
    review check_3d1bc764b829_15 e = .complete ↔ fulfilled check_3d1bc764b829_15 e :=
  complete_iff check_3d1bc764b829_15 e
example : tests check_3d1bc764b829_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十九条（节选）　利用广播、电视、报纸、互联网、电信、公共显示屏等传播公众气象预报、灾害性天气警报或者气象灾害预警信号，应当按照国家规定使用气象主管机构所属气象台站提供的适时气象信息，
依指定依据办理
-/
def check_3d1bc764b829_19 : Rule := ⟨.basis, "利用广播、电视、报纸、互联网、电信、公共显示屏等传播公众气象预报、灾害性天气警报或者气象灾害预警信号，", "按照国家规定", "使用气象主管机构所属气象台站提供的适时气象信息"⟩
theorem rule_3d1bc764b829_19 (e : Evidence) :
    review check_3d1bc764b829_19 e = .complete ↔ fulfilled check_3d1bc764b829_19 e :=
  complete_iff check_3d1bc764b829_19 e
example : tests check_3d1bc764b829_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十二条（节选）　市、区人民政府应当定期组织应急管理部门、气象主管机构及其他有关部门，
周期办理
-/
def check_3d1bc764b829_22 : Rule := ⟨.period, "市、区人民政府", "定期", "组织应急管理部门、气象主管机构及其他有关部门"⟩
theorem rule_3d1bc764b829_22 (e : Evidence) :
    review check_3d1bc764b829_22 e = .complete ↔ fulfilled check_3d1bc764b829_22 e :=
  complete_iff check_3d1bc764b829_22 e
example : tests check_3d1bc764b829_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第二十九条（节选）　建筑物、构筑物、树木的所有人或者管理人，户外招牌、户外广告设施的设置人，应当定期开展防风避险巡查，
周期办理
-/
def check_3d1bc764b829_29 : Rule := ⟨.period, "建筑物、构筑物、树木的所有人或者管理人，户外招牌、户外广告设施的设置人，", "定期", "开展防风避险巡查"⟩
theorem rule_3d1bc764b829_29 (e : Evidence) :
    review check_3d1bc764b829_29 e = .complete ↔ fulfilled check_3d1bc764b829_29 e :=
  complete_iff check_3d1bc764b829_29 e
example : tests check_3d1bc764b829_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十七条（节选）　搜救中心、搜救分中心接到水上险情报告后，应当立即进行核实，
立即办理
-/
def check_c2f81e80b2e6_27 : Rule := ⟨.time, "搜救中心、搜救分中心接到水上险情报告后，", "立即", "进行核实"⟩
theorem rule_c2f81e80b2e6_27 (e : Evidence) :
    review check_c2f81e80b2e6_27 e = .complete ↔ fulfilled check_c2f81e80b2e6_27 e :=
  complete_iff check_c2f81e80b2e6_27 e
example : tests check_c2f81e80b2e6_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十条（节选）　在保证堤防安全需要限制航速的河段，河道行政主管部门应当会同航道行政管理部门设立限制航速标志。
会同办理
-/
def check_b15b03ef2e8b_30 : Rule := ⟨.joint, "在保证堤防安全需要限制航速的河段，河道行政主管部门", "会同航道行政管理部门", "设立限制航速标志"⟩
theorem rule_b15b03ef2e8b_30 (e : Evidence) :
    review check_b15b03ef2e8b_30 e = .complete ↔ fulfilled check_b15b03ef2e8b_30 e :=
  complete_iff check_b15b03ef2e8b_30 e
example : tests check_b15b03ef2e8b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十三条（节选）　保管单位或者保管人员应当定期向市测绘管理部门报告保管情况。
周期办理
-/
def check_8babb139263a_33 : Rule := ⟨.period, "保管单位或者保管人员", "定期", "向市测绘管理部门报告保管情况"⟩
theorem rule_8babb139263a_33 (e : Evidence) :
    review check_8babb139263a_33 e = .complete ↔ fulfilled check_8babb139263a_33 e :=
  complete_iff check_8babb139263a_33 e
example : tests check_8babb139263a_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第三十七条（节选）　市测绘管理部门批准拆迁永久性测量标志后，应当会同原建造单位对迁建工作作出安排，
会同办理
-/
def check_8babb139263a_37 : Rule := ⟨.joint, "市测绘管理部门批准拆迁永久性测量标志后，", "会同原建造单位", "对迁建工作作出安排"⟩
theorem rule_8babb139263a_37 (e : Evidence) :
    review check_8babb139263a_37 e = .complete ↔ fulfilled check_8babb139263a_37 e :=
  complete_iff check_8babb139263a_37 e
example : tests check_8babb139263a_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十一条（节选）　在发生或者可能发生信息泄露、丢失的情况时，经营者应当立即采取补救措施，
立即办理
-/
def check_f4f5dee5a30b_21 : Rule := ⟨.time, "在发生或者可能发生信息泄露、丢失的情况时，经营者", "立即", "采取补救措施"⟩
theorem rule_f4f5dee5a30b_21 (e : Evidence) :
    review check_f4f5dee5a30b_21 e = .complete ↔ fulfilled check_f4f5dee5a30b_21 e :=
  complete_iff check_f4f5dee5a30b_21 e
example : tests check_f4f5dee5a30b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十一条（节选）　经营者发现其提供的商品或者服务存在缺陷，危及人身、财产安全的，应当立即向有关行政管理部门报告和告知消费者，
立即办理
-/
def check_f4f5dee5a30b_31 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，危及人身、财产安全的，", "立即", "向有关行政管理部门报告和告知消费者"⟩
theorem rule_f4f5dee5a30b_31 (e : Evidence) :
    review check_f4f5dee5a30b_31 e = .complete ↔ fulfilled check_f4f5dee5a30b_31 e :=
  complete_iff check_f4f5dee5a30b_31 e
example : tests check_f4f5dee5a30b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十六条（节选）　有关行政管理部门、行业组织应当及时将涉及消费者合法权益的信息告知消保委。
及时办理
-/
def check_f4f5dee5a30b_56 : Rule := ⟨.time, "有关行政管理部门、行业组织", "及时", "将涉及消费者合法权益的信息告知消保委"⟩
theorem rule_f4f5dee5a30b_56 (e : Evidence) :
    review check_f4f5dee5a30b_56 e = .complete ↔ fulfilled check_f4f5dee5a30b_56 e :=
  complete_iff check_f4f5dee5a30b_56 e
example : tests check_f4f5dee5a30b_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第十六条（节选）　市住房城乡建设管理部门应当会同有关部门编制燃气调度预案，
会同办理
-/
def check_177d5a71248a_16 : Rule := ⟨.joint, "市住房城乡建设管理部门", "会同有关部门", "编制燃气调度预案"⟩
theorem rule_177d5a71248a_16 (e : Evidence) :
    review check_177d5a71248a_16 e = .complete ↔ fulfilled check_177d5a71248a_16 e :=
  complete_iff check_177d5a71248a_16 e
example : tests check_177d5a71248a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十七条（节选）　对燃气泄漏的报修，应当立即告知燃气用户须采取的应急措施，
立即办理
-/
def check_177d5a71248a_27 : Rule := ⟨.time, "对燃气泄漏的报修，", "立即", "告知燃气用户须采取的应急措施"⟩
theorem rule_177d5a71248a_27 (e : Evidence) :
    review check_177d5a71248a_27 e = .complete ↔ fulfilled check_177d5a71248a_27 e :=
  complete_iff check_177d5a71248a_27 e
example : tests check_177d5a71248a_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第五十三条（节选）　住房城乡建设管理部门应当会同有关部门建立健全燃气安全事故统计分析制度，
会同办理
-/
def check_177d5a71248a_53 : Rule := ⟨.joint, "住房城乡建设管理部门", "会同有关部门", "建立健全燃气安全事故统计分析制度"⟩
theorem rule_177d5a71248a_53 (e : Evidence) :
    review check_177d5a71248a_53 e = .complete ↔ fulfilled check_177d5a71248a_53 e :=
  complete_iff check_177d5a71248a_53 e
example : tests check_177d5a71248a_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十六条（节选）　市、区绿化市容部门应当向社会公开选聘生活垃圾管理社会监督员，
社会公开
-/
def check_247de5fb2342_46 : Rule := ⟨.publicNotice, "市、区绿化市容部门", "向社会", "公开选聘生活垃圾管理社会监督员"⟩
theorem rule_247de5fb2342_46 (e : Evidence) :
    review check_247de5fb2342_46 e = .complete ↔ fulfilled check_247de5fb2342_46 e :=
  complete_iff check_247de5fb2342_46 e
example : tests check_247de5fb2342_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第四十八条（节选）　本市建立生活垃圾源头减量、全程分类、资源化利用、无害化处置的监督检查制度，有关部门应当及时向社会公开检查情况和处理结果，
及时办理
-/
def check_247de5fb2342_48 : Rule := ⟨.time, "本市建立生活垃圾源头减量、全程分类、资源化利用、无害化处置的监督检查制度，有关部门", "及时", "向社会公开检查情况和处理结果"⟩
theorem rule_247de5fb2342_48 (e : Evidence) :
    review check_247de5fb2342_48 e = .complete ↔ fulfilled check_247de5fb2342_48 e :=
  complete_iff check_247de5fb2342_48 e
example : tests check_247de5fb2342_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第五十条（节选）　市、区绿化市容部门应当会同商务、生态环境、市场监管、城管执法等部门建立生活垃圾全过程管理信息系统。
会同办理
-/
def check_247de5fb2342_50 : Rule := ⟨.joint, "市、区绿化市容部门", "会同商务、生态环境、市场监管、城管执法等部门", "建立生活垃圾全过程管理信息系统"⟩
theorem rule_247de5fb2342_50 (e : Evidence) :
    review check_247de5fb2342_50 e = .complete ↔ fulfilled check_247de5fb2342_50 e :=
  complete_iff check_247de5fb2342_50 e
example : tests check_247de5fb2342_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第二十七条（节选）　知识产权相关管理部门应当及时将处理结果告知投诉、举报人；
及时办理
-/
def check_e20ebd3c05f8_27 : Rule := ⟨.time, "知识产权相关管理部门", "及时", "将处理结果告知投诉、举报人"⟩
theorem rule_e20ebd3c05f8_27 (e : Evidence) :
    review check_e20ebd3c05f8_27 e = .complete ↔ fulfilled check_e20ebd3c05f8_27 e :=
  complete_iff check_e20ebd3c05f8_27 e
example : tests check_e20ebd3c05f8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十二条（节选）　申请或者已经获得社会救助的家庭，应当如实申报家庭人口、收入、财产、支出等状况；
如实提供
-/
def check_f63336d1b683_32 : Rule := ⟨.truthful, "申请或者已经获得社会救助的家庭，", "如实", "申报家庭人口、收入、财产、支出等状况"⟩
theorem rule_f63336d1b683_32 (e : Evidence) :
    review check_f63336d1b683_32 e = .complete ↔ fulfilled check_f63336d1b683_32 e :=
  complete_iff check_f63336d1b683_32 e
example : tests check_f63336d1b683_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第五十条（节选）　对接到的投诉、举报，应当及时核实、处理，
及时办理
-/
def check_f63336d1b683_50 : Rule := ⟨.time, "对接到的投诉、举报，", "及时", "核实、处理"⟩
theorem rule_f63336d1b683_50 (e : Evidence) :
    review check_f63336d1b683_50 e = .complete ↔ fulfilled check_f63336d1b683_50 e :=
  complete_iff check_f63336d1b683_50 e
example : tests check_f63336d1b683_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十三条（节选）　市和区综治委的成员单位应当定期向同级综治委报告有关社会治安综合治理工作信息；
周期办理
-/
def check_b665fd80fd95_23 : Rule := ⟨.period, "市和区综治委的成员单位", "定期", "向同级综治委报告有关社会治安综合治理工作信息"⟩
theorem rule_b665fd80fd95_23 (e : Evidence) :
    review check_b665fd80fd95_23 e = .complete ↔ fulfilled check_b665fd80fd95_23 e :=
  complete_iff check_b665fd80fd95_23 e
example : tests check_b665fd80fd95_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十四条（节选）　人民法院、人民检察院对在办理案件中发现的社会治安隐患和问题，应当及时向有关部门或者单位提出司法建议、检察建议。
及时办理
-/
def check_b665fd80fd95_24 : Rule := ⟨.time, "人民法院、人民检察院对在办理案件中发现的社会治安隐患和问题，", "及时", "向有关部门或者单位提出司法建议、检察建议"⟩
theorem rule_b665fd80fd95_24 (e : Evidence) :
    review check_b665fd80fd95_24 e = .complete ↔ fulfilled check_b665fd80fd95_24 e :=
  complete_iff check_b665fd80fd95_24 e
example : tests check_b665fd80fd95_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第二十五条（节选）　各级信访工作机构在受理来信来访中，发现可能影响社会治安的信访事项，应当及时向相关部门和单位反馈，
及时办理
-/
def check_b665fd80fd95_25 : Rule := ⟨.time, "各级信访工作机构在受理来信来访中，发现可能影响社会治安的信访事项，", "及时", "向相关部门和单位反馈"⟩
theorem rule_b665fd80fd95_25 (e : Evidence) :
    review check_b665fd80fd95_25 e = .complete ↔ fulfilled check_b665fd80fd95_25 e :=
  complete_iff check_b665fd80fd95_25 e
example : tests check_b665fd80fd95_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbeb25742f3c
原文节选
第三十五条（节选）　对为了国家利益、公共利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关惩治违法犯罪活动等见义勇为行为，应当按照市人民政府的有关规定予以奖励和保护。
依指定依据办理
-/
def check_b665fd80fd95_35 : Rule := ⟨.basis, "对为了国家利益、公共利益或者他人的人身、财产安全，制止违法犯罪、协助有关机关惩治违法犯罪活动等见义勇为行为，", "按照市人民政府的有关规定", "予以奖励和保护"⟩
theorem rule_b665fd80fd95_35 (e : Evidence) :
    review check_b665fd80fd95_35 e = .complete ↔ fulfilled check_b665fd80fd95_35 e :=
  complete_iff check_b665fd80fd95_35 e
example : tests check_b665fd80fd95_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十二条（节选）　市和区、县文化行政部门应当定期通过报刊、网站等媒体，
周期办理
-/
def check_4634fbdddd88_22 : Rule := ⟨.period, "市和区、县文化行政部门", "定期", "通过报刊、网站等媒体"⟩
theorem rule_4634fbdddd88_22 (e : Evidence) :
    review check_4634fbdddd88_22 e = .complete ↔ fulfilled check_4634fbdddd88_22 e :=
  complete_iff check_4634fbdddd88_22 e
example : tests check_4634fbdddd88_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第二十四条（节选）　邮政、交通、海关等部门应当会同公安机关对邮政、物流寄递行业的有关人员进行禁毒知识、相关寄递规范等培训；
会同办理
-/
def check_65323869b786_24 : Rule := ⟨.joint, "邮政、交通、海关等部门", "会同公安机关", "对邮政、物流寄递行业的有关人员进行禁毒知识、相关寄递规范等培训"⟩
theorem rule_65323869b786_24 (e : Evidence) :
    review check_65323869b786_24 e = .complete ↔ fulfilled check_65323869b786_24 e :=
  complete_iff check_65323869b786_24 e
example : tests check_65323869b786_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十九条（节选）　市禁毒委员会办公室应当会同公安、司法行政、卫生健康等部门建立健全所外就医标准等制度。
会同办理
-/
def check_65323869b786_39 : Rule := ⟨.joint, "市禁毒委员会办公室", "会同公安、司法行政、卫生健康等部门", "建立健全所外就医标准等制度"⟩
theorem rule_65323869b786_39 (e : Evidence) :
    review check_65323869b786_39 e = .complete ↔ fulfilled check_65323869b786_39 e :=
  complete_iff check_65323869b786_39 e
example : tests check_65323869b786_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第七条（节选）　对储备的种子应当定期检验和更新。
周期办理
-/
def check_9e25e61ea8fc_7 : Rule := ⟨.period, "对储备的种子", "定期", "检验和更新"⟩
theorem rule_9e25e61ea8fc_7 (e : Evidence) :
    review check_9e25e61ea8fc_7 e = .complete ↔ fulfilled check_9e25e61ea8fc_7 e :=
  complete_iff check_9e25e61ea8fc_7 e
example : tests check_9e25e61ea8fc_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第八条（节选）　本市转基因植物品种的选育、试验、审定和推广应当依照国家规定进行安全性评价，
依指定依据办理
-/
def check_9e25e61ea8fc_8 : Rule := ⟨.basis, "本市转基因植物品种的选育、试验、审定和推广", "依照国家规定", "进行安全性评价"⟩
theorem rule_9e25e61ea8fc_8 (e : Evidence) :
    review check_9e25e61ea8fc_8 e = .complete ↔ fulfilled check_9e25e61ea8fc_8 e :=
  complete_iff check_9e25e61ea8fc_8 e
example : tests check_9e25e61ea8fc_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十七条（节选）　对于高等院校、科研机构、种子企业和技术推广部门引进国内外高层次和急需紧缺种业人才，本市应当按照相关规定提供政策支持和保障。
依指定依据办理
-/
def check_9e25e61ea8fc_37 : Rule := ⟨.basis, "对于高等院校、科研机构、种子企业和技术推广部门引进国内外高层次和急需紧缺种业人才，本市", "按照相关规定", "提供政策支持和保障"⟩
theorem rule_9e25e61ea8fc_37 (e : Evidence) :
    review check_9e25e61ea8fc_37 e = .complete ↔ fulfilled check_9e25e61ea8fc_37 e :=
  complete_iff check_9e25e61ea8fc_37 e
example : tests check_9e25e61ea8fc_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第十条（节选）　新闻媒体应当定期发布一定数量和时段的科普公益广告，
周期办理
-/
def check_0001d21d3106_10 : Rule := ⟨.period, "新闻媒体", "定期", "发布一定数量和时段的科普公益广告"⟩
theorem rule_0001d21d3106_10 (e : Evidence) :
    review check_0001d21d3106_10 e = .complete ↔ fulfilled check_0001d21d3106_10 e :=
  complete_iff check_0001d21d3106_10 e
example : tests check_0001d21d3106_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十条（节选）　经认定的上海市科普基地应当及时向社会公布开放时间、活动内容、优惠措施、接待制度等信息，
及时办理
-/
def check_0001d21d3106_30 : Rule := ⟨.time, "经认定的上海市科普基地", "及时", "向社会公布开放时间、活动内容、优惠措施、接待制度等信息"⟩
theorem rule_0001d21d3106_30 (e : Evidence) :
    review check_0001d21d3106_30 e = .complete ↔ fulfilled check_0001d21d3106_30 e :=
  complete_iff check_0001d21d3106_30 e
example : tests check_0001d21d3106_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183edbc027831bc
原文节选
第三十四条（节选）　市科技部门应当会同相关部门完善科普培训体系，
会同办理
-/
def check_0001d21d3106_34 : Rule := ⟨.joint, "市科技部门", "会同相关部门", "完善科普培训体系"⟩
theorem rule_0001d21d3106_34 (e : Evidence) :
    review check_0001d21d3106_34 e = .complete ↔ fulfilled check_0001d21d3106_34 e :=
  complete_iff check_0001d21d3106_34 e
example : tests check_0001d21d3106_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第十五条（节选）　市科技行政部门应当会同相关部门完善技术要素市场化配置体系，
会同办理
-/
def check_c4b09f2502ad_15 : Rule := ⟨.joint, "市科技行政部门", "会同相关部门", "完善技术要素市场化配置体系"⟩
theorem rule_c4b09f2502ad_15 (e : Evidence) :
    review check_c4b09f2502ad_15 e = .complete ↔ fulfilled check_c4b09f2502ad_15 e :=
  complete_iff check_c4b09f2502ad_15 e
example : tests check_c4b09f2502ad_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff21429323081
原文节选
第三十七条（节选）　市经济信息化部门应当会同相关部门编制创新产品推荐目录，
会同办理
-/
def check_c4b09f2502ad_37 : Rule := ⟨.joint, "市经济信息化部门", "会同相关部门", "编制创新产品推荐目录"⟩
theorem rule_c4b09f2502ad_37 (e : Evidence) :
    review check_c4b09f2502ad_37 e = .complete ↔ fulfilled check_c4b09f2502ad_37 e :=
  complete_iff check_c4b09f2502ad_37 e
example : tests check_c4b09f2502ad_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六条（节选）　发展改革、粮食物资储备部门应当会同农业农村、财政等有关部门根据本市粮食安全保障目标、任务等实际情况，
会同办理
-/
def check_184b7bdb6999_6 : Rule := ⟨.joint, "发展改革、粮食物资储备部门", "会同农业农村、财政等有关部门", "根据本市粮食安全保障目标、任务等实际情况"⟩
theorem rule_184b7bdb6999_6 (e : Evidence) :
    review check_184b7bdb6999_6 e = .complete ↔ fulfilled check_184b7bdb6999_6 e :=
  complete_iff check_184b7bdb6999_6 e
example : tests check_184b7bdb6999_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第十条（节选）　市农业农村部门应当会同市发展改革、粮食物资储备等部门加强与域外农场属地相关部门协同，
会同办理
-/
def check_184b7bdb6999_10 : Rule := ⟨.joint, "市农业农村部门", "会同市发展改革、粮食物资储备等部门", "加强与域外农场属地相关部门协同"⟩
theorem rule_184b7bdb6999_10 (e : Evidence) :
    review check_184b7bdb6999_10 e = .complete ↔ fulfilled check_184b7bdb6999_10 e :=
  complete_iff check_184b7bdb6999_10 e
example : tests check_184b7bdb6999_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十五条（节选）　粮食物资储备部门应当会同财政部门根据品种特点、储存品质指标、储存年限等，
会同办理
-/
def check_184b7bdb6999_25 : Rule := ⟨.joint, "粮食物资储备部门", "会同财政部门", "根据品种特点、储存品质指标、储存年限等"⟩
theorem rule_184b7bdb6999_25 (e : Evidence) :
    review check_184b7bdb6999_25 e = .complete ↔ fulfilled check_184b7bdb6999_25 e :=
  complete_iff check_184b7bdb6999_25 e
example : tests check_184b7bdb6999_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第五十八条（节选）　市、区人民政府应当定期对本行政区域耕地保护和粮食安全责任制落实情况开展监督检查，
周期办理
-/
def check_184b7bdb6999_58 : Rule := ⟨.period, "市、区人民政府", "定期", "对本行政区域耕地保护和粮食安全责任制落实情况开展监督检查"⟩
theorem rule_184b7bdb6999_58 (e : Evidence) :
    review check_184b7bdb6999_58 e = .complete ↔ fulfilled check_184b7bdb6999_58 e :=
  complete_iff check_184b7bdb6999_58 e
example : tests check_184b7bdb6999_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十四条（节选）　市卫生计生部门应当会同市公安等行政部门制定定期门诊和社区随访的工作规范。
会同办理
-/
def check_fa1fa3a5574d_44 : Rule := ⟨.joint, "市卫生计生部门", "会同市公安等行政部门", "制定定期门诊和社区随访的工作规范"⟩
theorem rule_fa1fa3a5574d_44 (e : Evidence) :
    review check_fa1fa3a5574d_44 e = .complete ↔ fulfilled check_fa1fa3a5574d_44 e :=
  complete_iff check_fa1fa3a5574d_44 e
example : tests check_fa1fa3a5574d_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十六条（节选）　红十字会应当及时聘请依法设立的独立第三方机构，
及时办理
-/
def check_ed8919f13dc8_36 : Rule := ⟨.time, "红十字会", "及时", "聘请依法设立的独立第三方机构"⟩
theorem rule_ed8919f13dc8_36 (e : Evidence) :
    review check_ed8919f13dc8_36 e = .complete ↔ fulfilled check_ed8919f13dc8_36 e :=
  complete_iff check_ed8919f13dc8_36 e
example : tests check_ed8919f13dc8_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十六条（节选）　因突发事件造成或者可能造成红色资源重大损失时，保护责任人应当立即采取保护措施，
立即办理
-/
def check_37432314a98e_36 : Rule := ⟨.time, "因突发事件造成或者可能造成红色资源重大损失时，保护责任人", "立即", "采取保护措施"⟩
theorem rule_37432314a98e_36 (e : Evidence) :
    review check_37432314a98e_36 e = .complete ↔ fulfilled check_37432314a98e_36 e :=
  complete_iff check_37432314a98e_36 e
example : tests check_37432314a98e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f72b1837a2
原文节选
第十六条（节选）　委托方应当按照统计调查制度的规定报送统计资料，
依指定依据办理
-/
def check_09241ef1afe9_16 : Rule := ⟨.basis, "委托方", "按照统计调查制度的规定", "报送统计资料"⟩
theorem rule_09241ef1afe9_16 (e : Evidence) :
    review check_09241ef1afe9_16 e = .complete ↔ fulfilled check_09241ef1afe9_16 e :=
  complete_iff check_09241ef1afe9_16 e
example : tests check_09241ef1afe9_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第八条（节选）　市住房城乡建设管理部门应当会同相关部门根据国家和本市有关规定，
会同办理
-/
def check_83b95ecc25f1_8 : Rule := ⟨.joint, "市住房城乡建设管理部门", "会同相关部门", "根据国家和本市有关规定"⟩
theorem rule_83b95ecc25f1_8 (e : Evidence) :
    review check_83b95ecc25f1_8 e = .complete ↔ fulfilled check_83b95ecc25f1_8 e :=
  complete_iff check_83b95ecc25f1_8 e
example : tests check_83b95ecc25f1_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十五条（节选）　获得绿色建筑标识的绿色建筑，市住房城乡建设管理部门应当及时向社会公布。
及时办理
-/
def check_83b95ecc25f1_25 : Rule := ⟨.time, "获得绿色建筑标识的绿色建筑，市住房城乡建设管理部门", "及时", "向社会公布"⟩
theorem rule_83b95ecc25f1_25 (e : Evidence) :
    review check_83b95ecc25f1_25 e = .complete ↔ fulfilled check_83b95ecc25f1_25 e :=
  complete_iff check_83b95ecc25f1_25 e
example : tests check_83b95ecc25f1_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十六条（节选）　发生职业病的单位，应当立即向所在地的区、县卫生行政管理部门和其他有关部门报告，
立即办理
-/
def check_7e65e32e17f3_16 : Rule := ⟨.time, "发生职业病的单位，", "立即", "向所在地的区、县卫生行政管理部门和其他有关部门报告"⟩
theorem rule_7e65e32e17f3_16 (e : Evidence) :
    review check_7e65e32e17f3_16 e = .complete ↔ fulfilled check_7e65e32e17f3_16 e :=
  complete_iff check_7e65e32e17f3_16 e
example : tests check_7e65e32e17f3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十三条（节选）　从事职业病诊断的医疗卫生机构应当按照国家和本市的有关规定进行职业病报告。
依指定依据办理
-/
def check_7e65e32e17f3_33 : Rule := ⟨.basis, "从事职业病诊断的医疗卫生机构", "按照国家和本市的有关规定", "进行职业病报告"⟩
theorem rule_7e65e32e17f3_33 (e : Evidence) :
    review check_7e65e32e17f3_33 e = .complete ↔ fulfilled check_7e65e32e17f3_33 e :=
  complete_iff check_7e65e32e17f3_33 e
example : tests check_7e65e32e17f3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十四条（节选）　单位对被确诊患有职业病的劳动者，应当及时安排治疗或者疗养，
及时办理
-/
def check_7e65e32e17f3_34 : Rule := ⟨.time, "单位对被确诊患有职业病的劳动者，", "及时", "安排治疗或者疗养"⟩
theorem rule_7e65e32e17f3_34 (e : Evidence) :
    review check_7e65e32e17f3_34 e = .complete ↔ fulfilled check_7e65e32e17f3_34 e :=
  complete_iff check_7e65e32e17f3_34 e
example : tests check_7e65e32e17f3_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十三条（节选）　船舶、设施或者其他物体在航道水域中沉没，影响航道畅通和通航安全的，有关责任人应当立即向市、区交通行政管理部门和国家海事管理机构报告，
立即办理
-/
def check_3b2b686147cd_23 : Rule := ⟨.time, "船舶、设施或者其他物体在航道水域中沉没，影响航道畅通和通航安全的，有关责任人", "立即", "向市、区交通行政管理部门和国家海事管理机构报告"⟩
theorem rule_3b2b686147cd_23 (e : Evidence) :
    review check_3b2b686147cd_23 e = .complete ↔ fulfilled check_3b2b686147cd_23 e :=
  complete_iff check_3b2b686147cd_23 e
example : tests check_3b2b686147cd_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十九条（节选）　接到船舶污染事故报告，船舶污染防治主管部门应当立即核实有关情况，
立即办理
-/
def check_9a97b3fe4cc8_39 : Rule := ⟨.time, "接到船舶污染事故报告，船舶污染防治主管部门", "立即", "核实有关情况"⟩
theorem rule_9a97b3fe4cc8_39 (e : Evidence) :
    review check_9a97b3fe4cc8_39 e = .complete ↔ fulfilled check_9a97b3fe4cc8_39 e :=
  complete_iff check_9a97b3fe4cc8_39 e
example : tests check_9a97b3fe4cc8_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十九条（节选）　对国家规定淘汰期限的用能产品、设备、生产工艺，市经济信息化行政管理部门应当会同相关部门制定淘汰计划，
会同办理
-/
def check_0ed908e1adff_19 : Rule := ⟨.joint, "对国家规定淘汰期限的用能产品、设备、生产工艺，市经济信息化行政管理部门", "会同相关部门", "制定淘汰计划"⟩
theorem rule_0ed908e1adff_19 (e : Evidence) :
    review check_0ed908e1adff_19 e = .complete ↔ fulfilled check_0ed908e1adff_19 e :=
  complete_iff check_0ed908e1adff_19 e
example : tests check_0ed908e1adff_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十八条（节选）　市住房城乡建设行政管理部门应当会同市发展改革、房屋管理等行政管理部门根据建筑节能规划，
会同办理
-/
def check_0ed908e1adff_38 : Rule := ⟨.joint, "市住房城乡建设行政管理部门", "会同市发展改革、房屋管理等行政管理部门", "根据建筑节能规划"⟩
theorem rule_0ed908e1adff_38 (e : Evidence) :
    review check_0ed908e1adff_38 e = .complete ↔ fulfilled check_0ed908e1adff_38 e :=
  complete_iff check_0ed908e1adff_38 e
example : tests check_0ed908e1adff_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第五十八条（节选）　市发展改革行政管理部门应当会同相关部门对专项资金支持项目的节能情况进行定期监督、检查，
会同办理
-/
def check_0ed908e1adff_58 : Rule := ⟨.joint, "市发展改革行政管理部门", "会同相关部门", "对专项资金支持项目的节能情况进行定期监督、检查"⟩
theorem rule_0ed908e1adff_58 (e : Evidence) :
    review check_0ed908e1adff_58 e = .complete ↔ fulfilled check_0ed908e1adff_58 e :=
  complete_iff check_0ed908e1adff_58 e
example : tests check_0ed908e1adff_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十二条（节选）　本市经营处方药、甲类非处方药的药品零售企业应当按照国家和本市有关规定配备执业药师，
依指定依据办理
-/
def check_0b9a2e7e1cb4_32 : Rule := ⟨.basis, "本市经营处方药、甲类非处方药的药品零售企业", "按照国家和本市有关规定", "配备执业药师"⟩
theorem rule_0b9a2e7e1cb4_32 (e : Evidence) :
    review check_0b9a2e7e1cb4_32 e = .complete ↔ fulfilled check_0b9a2e7e1cb4_32 e :=
  complete_iff check_0b9a2e7e1cb4_32 e
example : tests check_0b9a2e7e1cb4_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第三十四条（节选）　从事医疗器械融资租赁活动的，应当按照国家规定办理医疗器械经营许可证，
依指定依据办理
-/
def check_0b9a2e7e1cb4_34 : Rule := ⟨.basis, "从事医疗器械融资租赁活动的，", "按照国家规定", "办理医疗器械经营许可证"⟩
theorem rule_0b9a2e7e1cb4_34 (e : Evidence) :
    review check_0b9a2e7e1cb4_34 e = .complete ↔ fulfilled check_0b9a2e7e1cb4_34 e :=
  complete_iff check_0b9a2e7e1cb4_34 e
example : tests check_0b9a2e7e1cb4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第四十五条（节选）　行业协会商会应当向社会公开登记事项、章程、组织机构、信用承诺、接受政府委托事项、可提供服务事项等信息，
社会公开
-/
def check_3795c534d58a_45 : Rule := ⟨.publicNotice, "行业协会商会", "向社会", "公开登记事项、章程、组织机构、信用承诺、接受政府委托事项、可提供服务事项等信息"⟩
theorem rule_3795c534d58a_45 (e : Evidence) :
    review check_3795c534d58a_45 e = .complete ↔ fulfilled check_3795c534d58a_45 e :=
  complete_iff check_3795c534d58a_45 e
example : tests check_3795c534d58a_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十三条（节选）　街道办事处所属的城市运行综合管理平台对巡查发现的辖区内城市管理、市场监管、街面治安等问题，应当及时派单调度、督办核查，
及时办理
-/
def check_bc3d8a37042e_13 : Rule := ⟨.time, "街道办事处所属的城市运行综合管理平台对巡查发现的辖区内城市管理、市场监管、街面治安等问题，", "及时", "派单调度、督办核查"⟩
theorem rule_bc3d8a37042e_13 (e : Evidence) :
    review check_bc3d8a37042e_13 e = .complete ↔ fulfilled check_bc3d8a37042e_13 e :=
  complete_iff check_bc3d8a37042e_13 e
example : tests check_bc3d8a37042e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第十六条（节选）　对经协调未能解决或者不属于街道办事处统筹协调职责的事项，应当及时向区人民政府反映。
及时办理
-/
def check_bc3d8a37042e_16 : Rule := ⟨.time, "对经协调未能解决或者不属于街道办事处统筹协调职责的事项，", "及时", "向区人民政府反映"⟩
theorem rule_bc3d8a37042e_16 (e : Evidence) :
    review check_bc3d8a37042e_16 e = .complete ↔ fulfilled check_bc3d8a37042e_16 e :=
  complete_iff check_bc3d8a37042e_16 e
example : tests check_bc3d8a37042e_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第十一条（节选）　社会公用计量标准器具应当按照国家有关规定进行考核。
依指定依据办理
-/
def check_65e3201e740e_11 : Rule := ⟨.basis, "社会公用计量标准器具", "按照国家有关规定", "进行考核"⟩
theorem rule_65e3201e740e_11 (e : Evidence) :
    review check_65e3201e740e_11 e = .complete ↔ fulfilled check_65e3201e740e_11 e :=
  complete_iff check_65e3201e740e_11 e
example : tests check_65e3201e740e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十五条（节选）　轨道交通企业应当定期对广告设施、商业网点进行安全检查。
周期办理
-/
def check_a0188ff8101d_25 : Rule := ⟨.period, "轨道交通企业", "定期", "对广告设施、商业网点进行安全检查"⟩
theorem rule_a0188ff8101d_25 (e : Evidence) :
    review check_a0188ff8101d_25 e = .complete ↔ fulfilled check_a0188ff8101d_25 e :=
  complete_iff check_a0188ff8101d_25 e
example : tests check_a0188ff8101d_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第四十六条（节选）　轨道交通运营中发生人身伤害事故，轨道交通企业应当及时抢救人员，
及时办理
-/
def check_a0188ff8101d_46 : Rule := ⟨.time, "轨道交通运营中发生人身伤害事故，轨道交通企业", "及时", "抢救人员"⟩
theorem rule_a0188ff8101d_46 (e : Evidence) :
    review check_a0188ff8101d_46 e = .complete ↔ fulfilled check_a0188ff8101d_46 e :=
  complete_iff check_a0188ff8101d_46 e
example : tests check_a0188ff8101d_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第十六条（节选）　对配时不合理的交通信号灯或者容易造成辨认错误的交通标志、标线，交通行政管理部门、公安机关应当及时进行科学合理的调整。
及时办理
-/
def check_6554fedcb342_16 : Rule := ⟨.time, "对配时不合理的交通信号灯或者容易造成辨认错误的交通标志、标线，交通行政管理部门、公安机关", "及时", "进行科学合理的调整"⟩
theorem rule_6554fedcb342_16 (e : Evidence) :
    review check_6554fedcb342_16 e = .complete ↔ fulfilled check_6554fedcb342_16 e :=
  complete_iff check_6554fedcb342_16 e
example : tests check_6554fedcb342_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第六十七条（节选）　市交通行政管理部门应当会同市公安机关建立道路交通通行状况实时监测机制，
会同办理
-/
def check_6554fedcb342_67 : Rule := ⟨.joint, "市交通行政管理部门", "会同市公安机关", "建立道路交通通行状况实时监测机制"⟩
theorem rule_6554fedcb342_67 (e : Evidence) :
    review check_6554fedcb342_67 e = .complete ↔ fulfilled check_6554fedcb342_67 e :=
  complete_iff check_6554fedcb342_67 e
example : tests check_6554fedcb342_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第十七条（节选）　因特殊情况发生旅客严重滞留的情况，市运输管理处应当及时采取有效措施，
及时办理
-/
def check_2306ce51d710_17 : Rule := ⟨.time, "因特殊情况发生旅客严重滞留的情况，市运输管理处", "及时", "采取有效措施"⟩
theorem rule_2306ce51d710_17 (e : Evidence) :
    review check_2306ce51d710_17 e = .complete ↔ fulfilled check_2306ce51d710_17 e :=
  complete_iff check_2306ce51d710_17 e
example : tests check_2306ce51d710_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十条（节选）　客运经营者、货运经营者应当按照国家和本市的规定定期对营运车辆进行维护和检测。
依指定依据办理
-/
def check_2306ce51d710_20 : Rule := ⟨.basis, "客运经营者、货运经营者", "按照国家和本市的规定", "定期对营运车辆进行维护和检测"⟩
theorem rule_2306ce51d710_20 (e : Evidence) :
    review check_2306ce51d710_20 e = .complete ↔ fulfilled check_2306ce51d710_20 e :=
  complete_iff check_2306ce51d710_20 e
example : tests check_2306ce51d710_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6ca9016369f
原文节选
第二十八条（节选）　用于机动车维修质量检验、营运车辆技术等级评定等的检测、计量仪器设备，应当按照国家和本市的规定进行强制周期检定。
依指定依据办理
-/
def check_2306ce51d710_28 : Rule := ⟨.basis, "用于机动车维修质量检验、营运车辆技术等级评定等的检测、计量仪器设备，", "按照国家和本市的规定", "进行强制周期检定"⟩
theorem rule_2306ce51d710_28 (e : Evidence) :
    review check_2306ce51d710_28 e = .complete ↔ fulfilled check_2306ce51d710_28 e :=
  complete_iff check_2306ce51d710_28 e
example : tests check_2306ce51d710_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十一条（节选）　市红十字会应当向社会公布各登记机构的名称、地址、电话和工作时间。
社会公开
-/
def check_ab8a3b0368e8_11 : Rule := ⟨.publicNotice, "市红十字会", "向社会", "公布各登记机构的名称、地址、电话和工作时间"⟩
theorem rule_ab8a3b0368e8_11 (e : Evidence) :
    review check_ab8a3b0368e8_11 e = .complete ↔ fulfilled check_ab8a3b0368e8_11 e :=
  complete_iff check_ab8a3b0368e8_11 e
example : tests check_ab8a3b0368e8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a3808c7b707e3
原文节选
第十九条（节选）　接受单位接受遗体后，应当及时书面通知原登记机构，
及时办理
-/
def check_ab8a3b0368e8_19 : Rule := ⟨.time, "接受单位接受遗体后，", "及时", "书面通知原登记机构"⟩
theorem rule_ab8a3b0368e8_19 (e : Evidence) :
    review check_ab8a3b0368e8_19 e = .complete ↔ fulfilled check_ab8a3b0368e8_19 e :=
  complete_iff check_ab8a3b0368e8_19 e
example : tests check_ab8a3b0368e8_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第十五条（节选）　市野生动物保护主管部门应当定期组织对市野生动物栖息地状况进行评估，
周期办理
-/
def check_60f84f94d5f0_15 : Rule := ⟨.period, "市野生动物保护主管部门", "定期", "组织对市野生动物栖息地状况进行评估"⟩
theorem rule_60f84f94d5f0_15 (e : Evidence) :
    review check_60f84f94d5f0_15 e = .complete ↔ fulfilled check_60f84f94d5f0_15 e :=
  complete_iff check_60f84f94d5f0_15 e
example : tests check_60f84f94d5f0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第二十七条（节选）　野生动物保护主管部门应当会同有关部门加强对放生野生动物活动的规范和引导。
会同办理
-/
def check_60f84f94d5f0_27 : Rule := ⟨.joint, "野生动物保护主管部门", "会同有关部门", "加强对放生野生动物活动的规范和引导"⟩
theorem rule_60f84f94d5f0_27 (e : Evidence) :
    review check_60f84f94d5f0_27 e = .complete ↔ fulfilled check_60f84f94d5f0_27 e :=
  complete_iff check_60f84f94d5f0_27 e
example : tests check_60f84f94d5f0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第二十条（节选）　水行政主管部门应当会同同级规划行政管理部门提出关于防汛工程设施的管理、保护范围的方案，
会同办理
-/
def check_80cb2a349fed_20 : Rule := ⟨.joint, "水行政主管部门", "会同同级规划行政管理部门", "提出关于防汛工程设施的管理、保护范围的方案"⟩
theorem rule_80cb2a349fed_20 (e : Evidence) :
    review check_80cb2a349fed_20 e = .complete ↔ fulfilled check_80cb2a349fed_20 e :=
  complete_iff check_80cb2a349fed_20 e
example : tests check_80cb2a349fed_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十条（节选）　市防汛指挥机构发布防汛预警时，有关部门应当立即启动防汛预案，
立即办理
-/
def check_80cb2a349fed_30 : Rule := ⟨.time, "市防汛指挥机构发布防汛预警时，有关部门", "立即", "启动防汛预案"⟩
theorem rule_80cb2a349fed_30 (e : Evidence) :
    review check_80cb2a349fed_30 e = .complete ↔ fulfilled check_80cb2a349fed_30 e :=
  complete_iff check_80cb2a349fed_30 e
example : tests check_80cb2a349fed_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十条（节选）　气象、水文、海洋等部门应当及时准确地向防汛指挥机构提供天气、水文等实时信息和风暴潮预报；
及时办理
-/
def check_80cb2a349fed_40 : Rule := ⟨.time, "气象、水文、海洋等部门", "及时", "准确地向防汛指挥机构提供天气、水文等实时信息和风暴潮预报"⟩
theorem rule_80cb2a349fed_40 (e : Evidence) :
    review check_80cb2a349fed_40 e = .complete ↔ fulfilled check_80cb2a349fed_40 e :=
  complete_iff check_80cb2a349fed_40 e
example : tests check_80cb2a349fed_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第四十二条（节选）　海事管理部门应当会同相关管理部门按照各自职责，
会同办理
-/
def check_80cb2a349fed_42 : Rule := ⟨.joint, "海事管理部门", "会同相关管理部门", "按照各自职责"⟩
theorem rule_80cb2a349fed_42 (e : Evidence) :
    review check_80cb2a349fed_42 e = .complete ↔ fulfilled check_80cb2a349fed_42 e :=
  complete_iff check_80cb2a349fed_42 e
example : tests check_80cb2a349fed_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第二十五条（节选）　进口用于出版的音像制品，以及进口用于批发、零售、出租等的音像制品成品，应当按照国家有关规定进行内容审查。
依指定依据办理
-/
def check_1b77d9107148_25 : Rule := ⟨.basis, "进口用于出版的音像制品，以及进口用于批发、零售、出租等的音像制品成品，", "按照国家有关规定", "进行内容审查"⟩
theorem rule_1b77d9107148_25 (e : Evidence) :
    review check_1b77d9107148_25 e = .complete ↔ fulfilled check_1b77d9107148_25 e :=
  complete_iff check_1b77d9107148_25 e
example : tests check_1b77d9107148_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第三十一条（节选）　举办音像制品展销等临时性经营活动的，举办者应当按照国家有关规定办理相关手续。
依指定依据办理
-/
def check_1b77d9107148_31 : Rule := ⟨.basis, "举办音像制品展销等临时性经营活动的，举办者", "按照国家有关规定", "办理相关手续"⟩
theorem rule_1b77d9107148_31 (e : Evidence) :
    review check_1b77d9107148_31 e = .complete ↔ fulfilled check_1b77d9107148_31 e :=
  complete_iff check_1b77d9107148_31 e
example : tests check_1b77d9107148_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十一条（节选）　对人大代表提出的意见，应当及时予以反馈。
及时办理
-/
def check_9b22b1f1488f_31 : Rule := ⟨.time, "对人大代表提出的意见，", "及时", "予以反馈"⟩
theorem rule_9b22b1f1488f_31 (e : Evidence) :
    review check_9b22b1f1488f_31 e = .complete ↔ fulfilled check_9b22b1f1488f_31 e :=
  complete_iff check_9b22b1f1488f_31 e
example : tests check_9b22b1f1488f_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十条（节选）　市、区政府财政部门应当及时向本级人大财经委、人大常委会预算工委通报预算调整初步方案的有关情况。
及时办理
-/
def check_9b22b1f1488f_40 : Rule := ⟨.time, "市、区政府财政部门", "及时", "向本级人大财经委、人大常委会预算工委通报预算调整初步方案的有关情况"⟩
theorem rule_9b22b1f1488f_40 (e : Evidence) :
    review check_9b22b1f1488f_40 e = .complete ↔ fulfilled check_9b22b1f1488f_40 e :=
  complete_iff check_9b22b1f1488f_40 e
example : tests check_9b22b1f1488f_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第四十四条（节选）　预算执行中出台重要的增加财政收入、支出的政策措施，或者预算收支结构发生重要变化的情况，市、区政府财政部门应当及时向本级人大常委会预算工委通报。
及时办理
-/
def check_9b22b1f1488f_44 : Rule := ⟨.time, "预算执行中出台重要的增加财政收入、支出的政策措施，或者预算收支结构发生重要变化的情况，市、区政府财政部门", "及时", "向本级人大常委会预算工委通报"⟩
theorem rule_9b22b1f1488f_44 (e : Evidence) :
    review check_9b22b1f1488f_44 e = .complete ↔ fulfilled check_9b22b1f1488f_44 e :=
  complete_iff check_9b22b1f1488f_44 e
example : tests check_9b22b1f1488f_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第十二条（节选）　市青少年服务和权益保护办公室应当每年发布本市预防未成年人犯罪相关情况的报告。
逐年办理
-/
def check_861079669184_12 : Rule := ⟨.period, "市青少年服务和权益保护办公室", "每年", "发布本市预防未成年人犯罪相关情况的报告"⟩
theorem rule_861079669184_12 (e : Evidence) :
    review check_861079669184_12 e = .complete ↔ fulfilled check_861079669184_12 e :=
  complete_iff check_861079669184_12 e
example : tests check_861079669184_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十五条（节选）　公安机关对实施不良行为的未成年人，应当及时制止、对其进行法治教育，
及时办理
-/
def check_861079669184_35 : Rule := ⟨.time, "公安机关对实施不良行为的未成年人，", "及时", "制止、对其进行法治教育"⟩
theorem rule_861079669184_35 (e : Evidence) :
    review check_861079669184_35 e = .complete ↔ fulfilled check_861079669184_35 e :=
  complete_iff check_861079669184_35 e
example : tests check_861079669184_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十七条（节选）　居民委员会、村民委员会发现本辖区内未成年人存在监护缺失、监护不当，或者可能实施不良行为、严重不良行为等情形的，应当及时采取上门家访等方式督促未成年人的父母或者其他监护人依法履行监护职责，
及时办理
-/
def check_861079669184_37 : Rule := ⟨.time, "居民委员会、村民委员会发现本辖区内未成年人存在监护缺失、监护不当，或者可能实施不良行为、严重不良行为等情形的，", "及时", "采取上门家访等方式督促未成年人的父母或者其他监护人依法履行监护职责"⟩
theorem rule_861079669184_37 (e : Evidence) :
    review check_861079669184_37 e = .complete ↔ fulfilled check_861079669184_37 e :=
  complete_iff check_861079669184_37 e
example : tests check_861079669184_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十四条（节选）　市、区人民政府应当根据国家和本市有关规定设置专门学校，
依指定依据办理
-/
def check_861079669184_44 : Rule := ⟨.basis, "市、区人民政府", "根据国家和本市有关规定", "设置专门学校"⟩
theorem rule_861079669184_44 (e : Evidence) :
    review check_861079669184_44 e = .complete ↔ fulfilled check_861079669184_44 e :=
  complete_iff check_861079669184_44 e
example : tests check_861079669184_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十五条（节选）　食品相关产品应当按照法律、法规、规章和食品安全标准的规定进行包装，
依指定依据办理
-/
def check_aabc3adf7d85_25 : Rule := ⟨.basis, "食品相关产品", "按照法律、法规、规章和食品安全标准的规定", "进行包装"⟩
theorem rule_aabc3adf7d85_25 (e : Evidence) :
    review check_aabc3adf7d85_25 e = .complete ↔ fulfilled check_aabc3adf7d85_25 e :=
  complete_iff check_aabc3adf7d85_25 e
example : tests check_aabc3adf7d85_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第四十三条（节选）　农村集体聚餐发生食品安全事故的，举办者和承办者应当及时向所在地的区市场监督管理部门报告。
及时办理
-/
def check_aabc3adf7d85_43 : Rule := ⟨.time, "农村集体聚餐发生食品安全事故的，举办者和承办者", "及时", "向所在地的区市场监督管理部门报告"⟩
theorem rule_aabc3adf7d85_43 (e : Evidence) :
    review check_aabc3adf7d85_43 e = .complete ↔ fulfilled check_aabc3adf7d85_43 e :=
  complete_iff check_aabc3adf7d85_43 e
example : tests check_aabc3adf7d85_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第六十二条（节选）　食品生产加工小作坊应当如实记录购进食品原料、食品添加剂、食品相关产品的名称、规格、数量、生产批号、生产日期、保质期、供货者名称及联系方式、进货日期等内容，
如实提供
-/
def check_aabc3adf7d85_62 : Rule := ⟨.truthful, "食品生产加工小作坊", "如实", "记录购进食品原料、食品添加剂、食品相关产品的名称、规格、数量、生产批号、生产日期、保质期、供货者名称及联系方式、进货日期等内容"⟩
theorem rule_aabc3adf7d85_62 (e : Evidence) :
    review check_aabc3adf7d85_62 e = .complete ↔ fulfilled check_aabc3adf7d85_62 e :=
  complete_iff check_aabc3adf7d85_62 e
example : tests check_aabc3adf7d85_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十二条（节选）　食品检验机构接受生产经营者委托对食品、食品相关产品进行检验时，发现存在添加违禁物质、关键性指标异常等重大食品安全问题时，应当及时向市市场监督管理部门报告。
及时办理
-/
def check_aabc3adf7d85_72 : Rule := ⟨.time, "食品检验机构接受生产经营者委托对食品、食品相关产品进行检验时，发现存在添加违禁物质、关键性指标异常等重大食品安全问题时，", "及时", "向市市场监督管理部门报告"⟩
theorem rule_aabc3adf7d85_72 (e : Evidence) :
    review check_aabc3adf7d85_72 e = .complete ↔ fulfilled check_aabc3adf7d85_72 e :=
  complete_iff check_aabc3adf7d85_72 e
example : tests check_aabc3adf7d85_72 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十五条（节选）　市场监督管理部门接到食品安全事故报告后，应当立即会同卫生健康、农业农村等部门进行调查处理，
立即办理
-/
def check_aabc3adf7d85_75 : Rule := ⟨.time, "市场监督管理部门接到食品安全事故报告后，", "立即", "会同卫生健康、农业农村等部门进行调查处理"⟩
theorem rule_aabc3adf7d85_75 (e : Evidence) :
    review check_aabc3adf7d85_75 e = .complete ↔ fulfilled check_aabc3adf7d85_75 e :=
  complete_iff check_aabc3adf7d85_75 e
example : tests check_aabc3adf7d85_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第七十六条（节选）　对经检测不符合食品安全标准和要求，可能对人体健康造成较大危害的食品，市市场监督管理、农业农村、商务等部门应当按照有关法律、法规、规章的规定予以处理。
依指定依据办理
-/
def check_aabc3adf7d85_76 : Rule := ⟨.basis, "对经检测不符合食品安全标准和要求，可能对人体健康造成较大危害的食品，市市场监督管理、农业农村、商务等部门", "按照有关法律、法规、规章的规定", "予以处理"⟩
theorem rule_aabc3adf7d85_76 (e : Evidence) :
    review check_aabc3adf7d85_76 e = .complete ↔ fulfilled check_aabc3adf7d85_76 e :=
  complete_iff check_aabc3adf7d85_76 e
example : tests check_aabc3adf7d85_76 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第八十八条（节选）　市食品药品安全委员会应当及时确定需要公布的食品安全信息，
及时办理
-/
def check_aabc3adf7d85_88 : Rule := ⟨.time, "市食品药品安全委员会", "及时", "确定需要公布的食品安全信息"⟩
theorem rule_aabc3adf7d85_88 (e : Evidence) :
    review check_aabc3adf7d85_88 e = .complete ↔ fulfilled check_aabc3adf7d85_88 e :=
  complete_iff check_aabc3adf7d85_88 e
example : tests check_aabc3adf7d85_88 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第二十四条（节选）　饮用水水源污染事故发生后，市应急联动机构或者市生态环境部门应当及时向受影响地区发布饮用水水源污染事故警报，
及时办理
-/
def check_7cffcf441d6c_24 : Rule := ⟨.time, "饮用水水源污染事故发生后，市应急联动机构或者市生态环境部门", "及时", "向受影响地区发布饮用水水源污染事故警报"⟩
theorem rule_7cffcf441d6c_24 (e : Evidence) :
    review check_7cffcf441d6c_24 e = .complete ↔ fulfilled check_7cffcf441d6c_24 e :=
  complete_iff check_7cffcf441d6c_24 e
example : tests check_7cffcf441d6c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第二十七条（节选）　市港口行政管理部门应当按照有关法律、法规的规定做好港口的统计工作，
依指定依据办理
-/
def check_f3a39d0f87f2_27 : Rule := ⟨.basis, "市港口行政管理部门", "按照有关法律、法规的规定", "做好港口的统计工作"⟩
theorem rule_f3a39d0f87f2_27 (e : Evidence) :
    review check_f3a39d0f87f2_27 e = .complete ↔ fulfilled check_f3a39d0f87f2_27 e :=
  complete_iff check_f3a39d0f87f2_27 e
example : tests check_f3a39d0f87f2_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《上海港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863accc22b2
原文节选
第三十四条（节选）　接到港口经营人的上述报告，港口行政管理部门应当及时提出处理意见，
及时办理
-/
def check_f3a39d0f87f2_34 : Rule := ⟨.time, "接到港口经营人的上述报告，港口行政管理部门", "及时", "提出处理意见"⟩
theorem rule_f3a39d0f87f2_34 (e : Evidence) :
    review check_f3a39d0f87f2_34 e = .complete ↔ fulfilled check_f3a39d0f87f2_34 e :=
  complete_iff check_f3a39d0f87f2_34 e
example : tests check_f3a39d0f87f2_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第十三条（节选）　自贸试验区应当为中央驻冀单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助，并创造条件使自贸试验区成为中央驻冀单位推进改革试验的重要平台。
同案两步履行核对
-/
def check_655c23a0381a_13 : Rule :=
  ⟨"自贸试验区应当", "为中央驻冀单位履行职责和落实国家支持自贸试验区先行先试政策提供便利和协助", "并", "创造条件使自贸试验区成为中央驻冀单位推进改革试验的重要平台", .must⟩
theorem rule_655c23a0381a_13 (e : Evidence) :
    review check_655c23a0381a_13 e = .met ↔ complete check_655c23a0381a_13 e :=
  met_iff check_655c23a0381a_13 e
example : tests check_655c23a0381a_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第二十一条（节选）　防火专用车辆执行扑救森林草原火灾任务时,在确保安全的前提下,不受行驶路线、行驶方向、行驶速度和信号灯的限制,其他车辆和行人应当让行，不得穿插超越。
同案履行及禁止核对
-/
def check_53829ec33b70_21 : Rule :=
  ⟨"防火专用车辆执行扑救森林草原火灾任务时,在确保安全的前提下,不受行驶路线、行驶方向、行驶速度和信号灯的限制,其他车辆和行人应当", "让行", "不得", "穿插超越", .mustNot⟩
theorem rule_53829ec33b70_21 (e : Evidence) :
    review check_53829ec33b70_21 e = .met ↔ complete check_53829ec33b70_21 e :=
  met_iff check_53829ec33b70_21 e
example : tests check_53829ec33b70_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十八条（节选）　人力资源服务机构接受用人单位委托招聘人员，应当要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明，并对所提供材料的真实性、合法性进行审查。
同案两步履行核对
-/
def check_5e84e09d7002_38 : Rule :=
  ⟨"人力资源服务机构接受用人单位委托招聘人员，应当", "要求用人单位提供招聘简章、营业执照或者有关部门批准设立的文件、经办人的身份证件、用人单位的委托证明", "并", "对所提供材料的真实性、合法性进行审查", .must⟩
theorem rule_5e84e09d7002_38 (e : Evidence) :
    review check_5e84e09d7002_38 e = .met ↔ complete check_5e84e09d7002_38 e :=
  met_iff check_5e84e09d7002_38 e
example : tests check_5e84e09d7002_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第十三条（节选）　新建居民住宅区应当依照法律法规和国家规定的标准配套建设全民健身设施，并与主体工程同步设计、同步施工、同步投入使用。
同案两步履行核对
-/
def check_0ddd2fef7141_13 : Rule :=
  ⟨"新建居民住宅区应当", "依照法律法规和国家规定的标准配套建设全民健身设施", "并", "与主体工程同步设计、同步施工、同步投入使用", .must⟩
theorem rule_0ddd2fef7141_13 (e : Evidence) :
    review check_0ddd2fef7141_13 e = .met ↔ complete check_0ddd2fef7141_13 e :=
  met_iff check_0ddd2fef7141_13 e
example : tests check_0ddd2fef7141_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869a565283b
原文节选
第二十一条（节选）　固定资产折旧费和荒山、荒地、荒滩、水面、小型水利工程使用权转让收入等专项资金应当专款专用，不得挪用。
同案履行及禁止核对
-/
def check_42084d06dd79_21 : Rule :=
  ⟨"固定资产折旧费和荒山、荒地、荒滩、水面、小型水利工程使用权转让收入等专项资金应当", "专款专用", "不得", "挪用", .mustNot⟩
theorem rule_42084d06dd79_21 (e : Evidence) :
    review check_42084d06dd79_21 e = .met ↔ complete check_42084d06dd79_21 e :=
  met_iff check_42084d06dd79_21 e
example : tests check_42084d06dd79_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第四条（节选）　经营者在市场竞争中应当遵循自愿、平等、公平、诚实信用的原则，遵守公认的商业道德。
并列行动分别核对
-/
def check_6cd6b81ec9d7_4 : Rule :=
  ⟨"经营者在市场竞争中应当", "遵循自愿、平等、公平、诚实信用的原则", "", "遵守公认的商业道德", .must⟩
theorem rule_6cd6b81ec9d7_4 (e : Evidence) :
    review check_6cd6b81ec9d7_4 e = .met ↔ complete check_6cd6b81ec9d7_4 e :=
  met_iff check_6cd6b81ec9d7_4 e
example : tests check_6cd6b81ec9d7_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第四条（节选）　发展循环经济，应当落实创新、协调、绿色、开放、共享的理念，遵循政府推动、市场引导、企业实施、公众参与的原则。
并列行动分别核对
-/
def check_7403c2f65118_4 : Rule :=
  ⟨"发展循环经济，应当", "落实创新、协调、绿色、开放、共享的理念", "", "遵循政府推动、市场引导、企业实施、公众参与的原则", .must⟩
theorem rule_7403c2f65118_4 (e : Evidence) :
    review check_7403c2f65118_4 e = .met ↔ complete check_7403c2f65118_4 e :=
  met_iff check_7403c2f65118_4 e
example : tests check_7403c2f65118_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十五条（节选）　经批准取用地下水的单位或者个人，应当按照取水申请批准文件确定的井位、取水层位开凿取水井，并加强施工工程安全管理。
同案两步履行核对
-/
def check_128de23a49b2_25 : Rule :=
  ⟨"经批准取用地下水的单位或者个人，应当", "按照取水申请批准文件确定的井位、取水层位开凿取水井", "并", "加强施工工程安全管理", .must⟩
theorem rule_128de23a49b2_25 (e : Evidence) :
    review check_128de23a49b2_25 e = .met ↔ complete check_128de23a49b2_25 e :=
  met_iff check_128de23a49b2_25 e
example : tests check_128de23a49b2_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第二十九条（节选）　地方铁路建设和运输营业应当执行《中华人民共和国安全生产法》、《铁路运输安全保护条例》和其他有关安全生产的法律、法规，执行保障安全生产的国家标准和省安全生产监督管理部门、省铁路管理机构制定的有关安全规定。
并列行动分别核对
-/
def check_7f664a7cd69b_29 : Rule :=
  ⟨"地方铁路建设和运输营业应当", "执行《中华人民共和国安全生产法》、《铁路运输安全保护条例》和其他有关安全生产的法律、法规", "", "执行保障安全生产的国家标准和省安全生产监督管理部门、省铁路管理机构制定的有关安全规定", .must⟩
theorem rule_7f664a7cd69b_29 (e : Evidence) :
    review check_7f664a7cd69b_29 e = .met ↔ complete check_7f664a7cd69b_29 e :=
  met_iff check_7f664a7cd69b_29 e
example : tests check_7f664a7cd69b_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十六条（节选）　开采利用地热资源，采矿权人应当对热水型地热资源的水位、温度、流量和水质等情况进行动态监测，并按期将监测资料和实际开采量报地质矿产行政主管部门和水行政主管部门备案。
同案两步履行核对
-/
def check_a3371e1abf57_16 : Rule :=
  ⟨"开采利用地热资源，采矿权人应当", "对热水型地热资源的水位、温度、流量和水质等情况进行动态监测", "并", "按期将监测资料和实际开采量报地质矿产行政主管部门和水行政主管部门备案", .must⟩
theorem rule_a3371e1abf57_16 (e : Evidence) :
    review check_a3371e1abf57_16 e = .met ↔ complete check_a3371e1abf57_16 e :=
  met_iff check_a3371e1abf57_16 e
example : tests check_a3371e1abf57_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第十九条（节选）　勘查、开采地热资源时发现有利用价值的其他矿产资源，或者勘查、开采其他矿产资源时发现有利用价值的地热资源的，探矿权人、采矿权人应当采取保护措施，并向当地人民政府地质矿产行政主管部门报告。
同案两步履行核对
-/
def check_a3371e1abf57_19 : Rule :=
  ⟨"勘查、开采地热资源时发现有利用价值的其他矿产资源，或者勘查、开采其他矿产资源时发现有利用价值的地热资源的，探矿权人、采矿权人应当", "采取保护措施", "并", "向当地人民政府地质矿产行政主管部门报告", .must⟩
theorem rule_a3371e1abf57_19 (e : Evidence) :
    review check_a3371e1abf57_19 e = .met ↔ complete check_a3371e1abf57_19 e :=
  met_iff check_a3371e1abf57_19 e
example : tests check_a3371e1abf57_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十三条（节选）　城镇体系规划、城市总体规划、镇总体规划的组织编制机关，应当组织有关专家对规划实施情况进行定期评估，并采取论证会、听证会或者在网站、报刊公开等方式征求公众意见。
同案两步履行核对
-/
def check_0713ee63705a_63 : Rule :=
  ⟨"城镇体系规划、城市总体规划、镇总体规划的组织编制机关，应当", "组织有关专家对规划实施情况进行定期评估", "并", "采取论证会、听证会或者在网站、报刊公开等方式征求公众意见", .must⟩
theorem rule_0713ee63705a_63 (e : Evidence) :
    review check_0713ee63705a_63 e = .met ↔ complete check_0713ee63705a_63 e :=
  met_iff check_0713ee63705a_63 e
example : tests check_0713ee63705a_63 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第二十五条（节选）　敷设燃气、热力、高压电缆等高危地下管线、以非开挖方式敷设地下管线或者位于道路用地红线范围及其建筑控制区内的地下管线，应当在地面设置相应安全警示标识，并采取防护措施。
同案两步履行核对
-/
def check_18369956bb4f_25 : Rule :=
  ⟨"敷设燃气、热力、高压电缆等高危地下管线、以非开挖方式敷设地下管线或者位于道路用地红线范围及其建筑控制区内的地下管线，应当", "在地面设置相应安全警示标识", "并", "采取防护措施", .must⟩
theorem rule_18369956bb4f_25 (e : Evidence) :
    review check_18369956bb4f_25 e = .met ↔ complete check_18369956bb4f_25 e :=
  met_iff check_18369956bb4f_25 e
example : tests check_18369956bb4f_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第四十一条（节选）　高等学校、中等职业学校组织学生校外实习，应当按照规定与实习单位签订包括学生安全保障措施、安全责任等内容的实习协议，并为学生办理实习责任保险。
同案两步履行核对
-/
def check_e731cc5329d4_41 : Rule :=
  ⟨"高等学校、中等职业学校组织学生校外实习，应当", "按照规定与实习单位签订包括学生安全保障措施、安全责任等内容的实习协议", "并", "为学生办理实习责任保险", .must⟩
theorem rule_e731cc5329d4_41 (e : Evidence) :
    review check_e731cc5329d4_41 e = .met ↔ complete check_e731cc5329d4_41 e :=
  met_iff check_e731cc5329d4_41 e
example : tests check_e731cc5329d4_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十八条（节选）　宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_111af4b3a8ea_48 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_111af4b3a8ea_48 (e : Evidence) :
    review check_111af4b3a8ea_48 e = .met ↔ complete check_111af4b3a8ea_48 e :=
  met_iff check_111af4b3a8ea_48 e
example : tests check_111af4b3a8ea_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第五十五条（节选）　宗教团体、宗教院校、宗教活动场所应当在银行开立单位银行结算账户，不得将宗教团体、宗教院校、宗教活动场所资金存入个人银行结算账户。
同案履行及禁止核对
-/
def check_111af4b3a8ea_55 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所应当", "在银行开立单位银行结算账户", "不得", "将宗教团体、宗教院校、宗教活动场所资金存入个人银行结算账户", .mustNot⟩
theorem rule_111af4b3a8ea_55 (e : Evidence) :
    review check_111af4b3a8ea_55 e = .met ↔ complete check_111af4b3a8ea_55 e :=
  met_iff check_111af4b3a8ea_55 e
example : tests check_111af4b3a8ea_55 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第二十二条（节选）　不设区的市、市辖区人民政府所属各工作部门，需要居民委员会或者它的下属委员会协助进行工作时，应当经不设区的市、市辖区人民政府或者它的派出机关同意并统一安排，不得直接给居民委员会布置工作。
同案履行及禁止核对
-/
def check_a2f8cfbacd3c_22 : Rule :=
  ⟨"不设区的市、市辖区人民政府所属各工作部门，需要居民委员会或者它的下属委员会协助进行工作时，应当", "经不设区的市、市辖区人民政府或者它的派出机关同意并统一安排", "不得", "直接给居民委员会布置工作", .mustNot⟩
theorem rule_a2f8cfbacd3c_22 (e : Evidence) :
    review check_a2f8cfbacd3c_22 e = .met ↔ complete check_a2f8cfbacd3c_22 e :=
  met_iff check_a2f8cfbacd3c_22 e
example : tests check_a2f8cfbacd3c_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第十条（节选）　省、有关设区的市和自治县财政应当设立少数民族发展资金、民族乡补助金以及少数民族工作特需经费、民族事业费，并随着经济发展和财政收入的增长逐步增加。
同案两步履行核对
-/
def check_5756c71ddf44_10 : Rule :=
  ⟨"省、有关设区的市和自治县财政应当", "设立少数民族发展资金、民族乡补助金以及少数民族工作特需经费、民族事业费", "并", "随着经济发展和财政收入的增长逐步增加", .must⟩
theorem rule_5756c71ddf44_10 (e : Evidence) :
    review check_5756c71ddf44_10 e = .met ↔ complete check_5756c71ddf44_10 e :=
  met_iff check_5756c71ddf44_10 e
example : tests check_5756c71ddf44_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第六条（节选）　国家机关、人民团体、企业事业单位和其他组织应当落实平安建设责任，共同做好平安建设工作。
并列行动分别核对
-/
def check_64f30e7d3c81_6 : Rule :=
  ⟨"国家机关、人民团体、企业事业单位和其他组织应当", "落实平安建设责任", "", "共同做好平安建设工作", .must⟩
theorem rule_64f30e7d3c81_6 (e : Evidence) :
    review check_64f30e7d3c81_6 e = .met ↔ complete check_64f30e7d3c81_6 e :=
  met_iff check_64f30e7d3c81_6 e
example : tests check_64f30e7d3c81_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第七条（节选）　从事建筑及其中介服务活动的专业技术人员、特殊工种作业人员，应当依法分别取得相应的执业资格证书或者岗位资格证书，并在资格证书规定的业务范围内从事建筑和中介服务活动。
同案两步履行核对
-/
def check_71241f330ea1_7 : Rule :=
  ⟨"从事建筑及其中介服务活动的专业技术人员、特殊工种作业人员，应当", "依法分别取得相应的执业资格证书或者岗位资格证书", "并", "在资格证书规定的业务范围内从事建筑和中介服务活动", .must⟩
theorem rule_71241f330ea1_7 (e : Evidence) :
    review check_71241f330ea1_7 e = .met ↔ complete check_71241f330ea1_7 e :=
  met_iff check_71241f330ea1_7 e
example : tests check_71241f330ea1_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十四条（节选）　律师依法提交的案件材料，办案机关和仲裁机构应当办理接收手续，出具签收证明。
并列行动分别核对
-/
def check_bc4e25ffa328_24 : Rule :=
  ⟨"律师依法提交的案件材料，办案机关和仲裁机构应当", "办理接收手续", "", "出具签收证明", .must⟩
theorem rule_bc4e25ffa328_24 (e : Evidence) :
    review check_bc4e25ffa328_24 e = .met ↔ complete check_bc4e25ffa328_24 e :=
  met_iff check_bc4e25ffa328_24 e
example : tests check_bc4e25ffa328_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第七条（节选）　国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当尊重志愿者和志愿服务组织，支持志愿服务活动。
并列行动分别核对
-/
def check_7e0768fe959d_7 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、基层群众性自治组织、其他组织和个人，应当", "尊重志愿者和志愿服务组织", "", "支持志愿服务活动", .must⟩
theorem rule_7e0768fe959d_7 (e : Evidence) :
    review check_7e0768fe959d_7 e = .met ↔ complete check_7e0768fe959d_7 e :=
  met_iff check_7e0768fe959d_7 e
example : tests check_7e0768fe959d_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第二十八条（节选）　自发开展突发事件志愿服务的志愿者或者志愿服务组织，应当及时与突发事件发生地人民政府或者其委托的志愿服务组织联系，并接受突发事件发生地人民政府的统一指挥、安排和管理。
同案两步履行核对
-/
def check_7e0768fe959d_28 : Rule :=
  ⟨"自发开展突发事件志愿服务的志愿者或者志愿服务组织，应当", "及时与突发事件发生地人民政府或者其委托的志愿服务组织联系", "并", "接受突发事件发生地人民政府的统一指挥、安排和管理", .must⟩
theorem rule_7e0768fe959d_28 (e : Evidence) :
    review check_7e0768fe959d_28 e = .met ↔ complete check_7e0768fe959d_28 e :=
  met_iff check_7e0768fe959d_28 e
example : tests check_7e0768fe959d_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十五条（节选）　志愿服务经费的筹集、使用和管理应当公开，并依法接受有关部门、志愿者、捐赠人和社会的监督。
同案两步履行核对
-/
def check_7e0768fe959d_45 : Rule :=
  ⟨"志愿服务经费的筹集、使用和管理应当", "公开", "并", "依法接受有关部门、志愿者、捐赠人和社会的监督", .must⟩
theorem rule_7e0768fe959d_45 (e : Evidence) :
    review check_7e0768fe959d_45 e = .met ↔ complete check_7e0768fe959d_45 e :=
  met_iff check_7e0768fe959d_45 e
example : tests check_7e0768fe959d_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第八条（节选）　公民、法人或者其他组织应当支持新闻工作，并对新闻工作进行监督。
同案两步履行核对
-/
def check_8a75f6250797_8 : Rule :=
  ⟨"公民、法人或者其他组织应当", "支持新闻工作", "并", "对新闻工作进行监督", .must⟩
theorem rule_8a75f6250797_8 (e : Evidence) :
    review check_8a75f6250797_8 e = .met ↔ complete check_8a75f6250797_8 e :=
  met_iff check_8a75f6250797_8 e
example : tests check_8a75f6250797_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第十六条（节选）　新闻单位撤销记者站，应当报告省新闻出版行政管理部门，办理注销登记手续。
并列行动分别核对
-/
def check_8a75f6250797_16 : Rule :=
  ⟨"新闻单位撤销记者站，应当", "报告省新闻出版行政管理部门", "", "办理注销登记手续", .must⟩
theorem rule_8a75f6250797_16 (e : Evidence) :
    review check_8a75f6250797_16 e = .met ↔ complete check_8a75f6250797_16 e :=
  met_iff check_8a75f6250797_16 e
example : tests check_8a75f6250797_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第三十七条（节选）　罢免村民委员会成员，应当有选民过半数投票，并经投票的选民过半数通过。
同案两步履行核对
-/
def check_861609c9625e_37 : Rule :=
  ⟨"罢免村民委员会成员，应当", "有选民过半数投票", "并", "经投票的选民过半数通过", .must⟩
theorem rule_861609c9625e_37 (e : Evidence) :
    review check_861609c9625e_37 e = .met ↔ complete check_861609c9625e_37 e :=
  met_iff check_861609c9625e_37 e
example : tests check_861609c9625e_37 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十七条（节选）　村集体经济组织或者村民委员会的财会人员，应当接受财政部门委托的农经管理机构的管理、培训和考核，实行持证上岗。
并列行动分别核对
-/
def check_59bcded3f42a_27 : Rule :=
  ⟨"村集体经济组织或者村民委员会的财会人员，应当", "接受财政部门委托的农经管理机构的管理、培训和考核", "", "实行持证上岗", .must⟩
theorem rule_59bcded3f42a_27 (e : Evidence) :
    review check_59bcded3f42a_27 e = .met ↔ complete check_59bcded3f42a_27 e :=
  met_iff check_59bcded3f42a_27 e
example : tests check_59bcded3f42a_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第十二条（节选）　限额以下的公共建筑和非住宅类居住建筑装饰装修，确需变动房屋基础、梁、柱、楼板、承重墙等建筑主体或者承重结构，或者超过原设计标准增加房屋使用荷载的，装修人应当委托原设计单位或者具有相应资质的设计单位出具变动工程设计方案及图纸，并委托具有相应资质的施工单位施工。
同案两步履行核对
-/
def check_a922e41480ae_12 : Rule :=
  ⟨"限额以下的公共建筑和非住宅类居住建筑装饰装修，确需变动房屋基础、梁、柱、楼板、承重墙等建筑主体或者承重结构，或者超过原设计标准增加房屋使用荷载的，装修人应当", "委托原设计单位或者具有相应资质的设计单位出具变动工程设计方案及图纸", "并", "委托具有相应资质的施工单位施工", .must⟩
theorem rule_a922e41480ae_12 (e : Evidence) :
    review check_a922e41480ae_12 e = .met ↔ complete check_a922e41480ae_12 e :=
  met_iff check_a922e41480ae_12 e
example : tests check_a922e41480ae_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三十条（节选）　广播、电视、报纸、电信、网络等信息传播单位，应当及时、准确向社会播发或者刊登当地气象主管机构所属的气象台站提供的气象灾害预警信息，不得拒绝、延误传播或者擅自更改气象灾害预警信息。
同案履行及禁止核对
-/
def check_4f4e48859405_30 : Rule :=
  ⟨"广播、电视、报纸、电信、网络等信息传播单位，应当", "及时、准确向社会播发或者刊登当地气象主管机构所属的气象台站提供的气象灾害预警信息", "不得", "拒绝、延误传播或者擅自更改气象灾害预警信息", .mustNot⟩
theorem rule_4f4e48859405_30 (e : Evidence) :
    review check_4f4e48859405_30 e = .met ↔ complete check_4f4e48859405_30 e :=
  met_iff check_4f4e48859405_30 e
example : tests check_4f4e48859405_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三十七条（节选）　水污染防治设施应当正常运行，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_6f3c9167d9fc_37 : Rule :=
  ⟨"水污染防治设施应当", "正常运行", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_6f3c9167d9fc_37 (e : Evidence) :
    review check_6f3c9167d9fc_37 e = .met ↔ complete check_6f3c9167d9fc_37 e :=
  met_iff check_6f3c9167d9fc_37 e
example : tests check_6f3c9167d9fc_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第三十六条（节选）　港口、码头、船舶修造拆解企业以及海上旅游、养殖、矿产资源开采等项目的用海单位或者个人，应当采取防止污染海域的措施，并按有关规定负责清除所使用海域内的废弃物和闲置、废弃的用海设施及构筑物。
同案两步履行核对
-/
def check_67c069c82dd8_36 : Rule :=
  ⟨"港口、码头、船舶修造拆解企业以及海上旅游、养殖、矿产资源开采等项目的用海单位或者个人，应当", "采取防止污染海域的措施", "并", "按有关规定负责清除所使用海域内的废弃物和闲置、废弃的用海设施及构筑物", .must⟩
theorem rule_67c069c82dd8_36 (e : Evidence) :
    review check_67c069c82dd8_36 e = .met ↔ complete check_67c069c82dd8_36 e :=
  met_iff check_67c069c82dd8_36 e
example : tests check_67c069c82dd8_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十条（节选）　取得预售许可或者销售现房的商品房经营者，应当在销售前一次性公开全部销售房源，并对每套商品房进行明码标价。
同案两步履行核对
-/
def check_e832468b6ebf_30 : Rule :=
  ⟨"取得预售许可或者销售现房的商品房经营者，应当", "在销售前一次性公开全部销售房源", "并", "对每套商品房进行明码标价", .must⟩
theorem rule_e832468b6ebf_30 (e : Evidence) :
    review check_e832468b6ebf_30 e = .met ↔ complete check_e832468b6ebf_30 e :=
  met_iff check_e832468b6ebf_30 e
example : tests check_e832468b6ebf_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第五十二条（节选）　专职消防队的建立或者撤销，应当符合国家有关规定，并报县级以上人民政府消防救援机构验收或者备案。
同案两步履行核对
-/
def check_7f6d626aee9b_52 : Rule :=
  ⟨"专职消防队的建立或者撤销，应当", "符合国家有关规定", "并", "报县级以上人民政府消防救援机构验收或者备案", .must⟩
theorem rule_7f6d626aee9b_52 (e : Evidence) :
    review check_7f6d626aee9b_52 e = .met ↔ complete check_7f6d626aee9b_52 e :=
  met_iff check_7f6d626aee9b_52 e
example : tests check_7f6d626aee9b_52 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01915918609e13bc
原文节选
第十九条（节选）　需要对涉案财物进行财务审核，或者对技术、质量、真伪等进行检测、鉴定的，提出机关应当委托有关专业机构进行审核、检测和鉴定，并提供有效的审核、检测、鉴定报告或者意见。
同案两步履行核对
-/
def check_a2ba1dbb9968_19 : Rule :=
  ⟨"需要对涉案财物进行财务审核，或者对技术、质量、真伪等进行检测、鉴定的，提出机关应当", "委托有关专业机构进行审核、检测和鉴定", "并", "提供有效的审核、检测、鉴定报告或者意见", .must⟩
theorem rule_a2ba1dbb9968_19 (e : Evidence) :
    review check_a2ba1dbb9968_19 e = .met ↔ complete check_a2ba1dbb9968_19 e :=
  met_iff check_a2ba1dbb9968_19 e
example : tests check_a2ba1dbb9968_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
原文节选
第十六条（节选）　有清真饮食习惯少数民族较多地方的城乡集贸市场，应当设有销售清真食品的地段或摊位，并与有清真饮食习惯少数民族禁食食品的摊位隔离设置。
同案两步履行核对
-/
def check_68f1d18be020_16 : Rule :=
  ⟨"有清真饮食习惯少数民族较多地方的城乡集贸市场，应当", "设有销售清真食品的地段或摊位", "并", "与有清真饮食习惯少数民族禁食食品的摊位隔离设置", .must⟩
theorem rule_68f1d18be020_16 (e : Evidence) :
    review check_68f1d18be020_16 e = .met ↔ complete check_68f1d18be020_16 e :=
  met_iff check_68f1d18be020_16 e
example : tests check_68f1d18be020_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第二十三条（节选）　经肉品品质检验合格的畜禽产品，畜禽定点屠宰厂（点）应当加盖肉品品质检验合格验讫印章或者加施肉品品质检验合格标志，并附具肉品品质检验合格证。
同案两步履行核对
-/
def check_66b50374a6d6_23 : Rule :=
  ⟨"经肉品品质检验合格的畜禽产品，畜禽定点屠宰厂（点）应当", "加盖肉品品质检验合格验讫印章或者加施肉品品质检验合格标志", "并", "附具肉品品质检验合格证", .must⟩
theorem rule_66b50374a6d6_23 (e : Evidence) :
    review check_66b50374a6d6_23 e = .met ↔ complete check_66b50374a6d6_23 e :=
  met_iff check_66b50374a6d6_23 e
example : tests check_66b50374a6d6_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45e0a7900cf8
原文节选
第三十一条（节选）　运输畜禽产品应当使用符合国家规定的运载工具，并具备产品运输质量安全需要的温度等条件。
同案两步履行核对
-/
def check_66b50374a6d6_31 : Rule :=
  ⟨"运输畜禽产品应当", "使用符合国家规定的运载工具", "并", "具备产品运输质量安全需要的温度等条件", .must⟩
theorem rule_66b50374a6d6_31 (e : Evidence) :
    review check_66b50374a6d6_31 e = .met ↔ complete check_66b50374a6d6_31 e :=
  met_iff check_66b50374a6d6_31 e
example : tests check_66b50374a6d6_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十一条（节选）　各级旅游、文物行政主管部门应当利用人文景观、自然景区、旅游设施，加强科普宣传；
并列行动分别核对
-/
def check_a84fe293e96d_11 : Rule :=
  ⟨"各级旅游、文物行政主管部门应当", "利用人文景观、自然景区、旅游设施", "", "加强科普宣传", .must⟩
theorem rule_a84fe293e96d_11 (e : Evidence) :
    review check_a84fe293e96d_11 e = .met ↔ complete check_a84fe293e96d_11 e :=
  met_iff check_a84fe293e96d_11 e
example : tests check_a84fe293e96d_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十三条（节选）　担负着科普工作的全省性、地方性科学技术社会团体和科技馆、科学宫、青少年科技中心、青少年宫等公益性科普事业单位，以及乡镇科普协会、厂矿企业科学技术协会与职工技术协会和农村专业技术研究会等基层科学技术群众组织，应当加强组织建设，建设一支稳定的、素质较高的科普工作队伍。
并列行动分别核对
-/
def check_a84fe293e96d_23 : Rule :=
  ⟨"担负着科普工作的全省性、地方性科学技术社会团体和科技馆、科学宫、青少年科技中心、青少年宫等公益性科普事业单位，以及乡镇科普协会、厂矿企业科学技术协会与职工技术协会和农村专业技术研究会等基层科学技术群众组织，应当", "加强组织建设", "", "建设一支稳定的、素质较高的科普工作队伍", .must⟩
theorem rule_a84fe293e96d_23 (e : Evidence) :
    review check_a84fe293e96d_23 e = .met ↔ complete check_a84fe293e96d_23 e :=
  met_iff check_a84fe293e96d_23 e
example : tests check_a84fe293e96d_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第三十条（节选）　报送、报告突发事件信息，应当及时、客观、真实，不得迟报、谎报、瞒报、漏报。
同案履行及禁止核对
-/
def check_1479882e7e1d_30 : Rule :=
  ⟨"报送、报告突发事件信息，应当", "及时、客观、真实", "不得", "迟报、谎报、瞒报、漏报", .mustNot⟩
theorem rule_1479882e7e1d_30 (e : Evidence) :
    review check_1479882e7e1d_30 e = .met ↔ complete check_1479882e7e1d_30 e :=
  met_iff check_1479882e7e1d_30 e
example : tests check_1479882e7e1d_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第十二条（节选）　从事道路运输经营的从业人员，应当依法取得相应从业资格，并随身携带相关证件。
同案两步履行核对
-/
def check_58bf283e4050_12 : Rule :=
  ⟨"从事道路运输经营的从业人员，应当", "依法取得相应从业资格", "并", "随身携带相关证件", .must⟩
theorem rule_58bf283e4050_12 (e : Evidence) :
    review check_58bf283e4050_12 e = .met ↔ complete check_58bf283e4050_12 e :=
  met_iff check_58bf283e4050_12 e
example : tests check_58bf283e4050_12 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十四条（节选）　勘查矿产资源，应当保护矿山地质环境，依法做好水土保持、植被恢复和土地复垦工作。
并列行动分别核对
-/
def check_7508e01623e8_14 : Rule :=
  ⟨"勘查矿产资源，应当", "保护矿山地质环境", "", "依法做好水土保持、植被恢复和土地复垦工作", .must⟩
theorem rule_7508e01623e8_14 (e : Evidence) :
    review check_7508e01623e8_14 e = .met ↔ complete check_7508e01623e8_14 e :=
  met_iff check_7508e01623e8_14 e
example : tests check_7508e01623e8_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e6aee97648a
原文节选
第三十三条（节选）　决算草案应当与预算相对应，并按预算数、调整预算数以及决算数分别列出。
同案两步履行核对
-/
def check_7de628630cf4_33 : Rule :=
  ⟨"决算草案应当", "与预算相对应", "并", "按预算数、调整预算数以及决算数分别列出", .must⟩
theorem rule_7de628630cf4_33 (e : Evidence) :
    review check_7de628630cf4_33 e = .met ↔ complete check_7de628630cf4_33 e :=
  met_iff check_7de628630cf4_33 e
example : tests check_7de628630cf4_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三条（节选）　开展预防未成年人犯罪工作，应当尊重未成年人人格尊严，保护未成年人的名誉权、隐私权和个人信息等合法权益。
并列行动分别核对
-/
def check_b7359f663cf3_3 : Rule :=
  ⟨"开展预防未成年人犯罪工作，应当", "尊重未成年人人格尊严", "", "保护未成年人的名誉权、隐私权和个人信息等合法权益", .must⟩
theorem rule_b7359f663cf3_3 (e : Evidence) :
    review check_b7359f663cf3_3 e = .met ↔ complete check_b7359f663cf3_3 e :=
  met_iff check_b7359f663cf3_3 e
example : tests check_b7359f663cf3_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十条（节选）　碘盐包装应当有明显标志，并附有碘盐加工企业名称、地址、含碘量、批号、生产日期及保管使用方法等说明。
同案两步履行核对
-/
def check_47ccbc2a936c_10 : Rule :=
  ⟨"碘盐包装应当", "有明显标志", "并", "附有碘盐加工企业名称、地址、含碘量、批号、生产日期及保管使用方法等说明", .must⟩
theorem rule_47ccbc2a936c_10 (e : Evidence) :
    review check_47ccbc2a936c_10 e = .met ↔ complete check_47ccbc2a936c_10 e :=
  met_iff check_47ccbc2a936c_10 e
example : tests check_47ccbc2a936c_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十四条（节选）　雄安新区应当开展生态文明建设目标评价考核，建立健全生态环境保护责任清单、环保信用评价、信息强制性披露、生态环境损害责任终身追究等制度。
并列行动分别核对
-/
def check_c3cbbfd622d8_54 : Rule :=
  ⟨"雄安新区应当", "开展生态文明建设目标评价考核", "", "建立健全生态环境保护责任清单、环保信用评价、信息强制性披露、生态环境损害责任终身追究等制度", .must⟩
theorem rule_c3cbbfd622d8_54 (e : Evidence) :
    review check_c3cbbfd622d8_54 e = .met ↔ complete check_c3cbbfd622d8_54 e :=
  met_iff check_c3cbbfd622d8_54 e
example : tests check_c3cbbfd622d8_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

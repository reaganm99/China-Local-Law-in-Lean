import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十四条（节选）　申请不动产抵押权首次登记应当提交本条例第十二条规定的材料，并提交抵押合同、抵押担保的主合同；
同案两步履行核对
-/
def check_33d26e8efb13_54 : Rule :=
  ⟨"申请不动产抵押权首次登记应当", "提交本条例第十二条规定的材料", "并", "提交抵押合同、抵押担保的主合同", .must⟩
theorem rule_33d26e8efb13_54 (e : Evidence) :
    review check_33d26e8efb13_54 e = .met ↔ complete check_33d26e8efb13_54 e :=
  met_iff check_33d26e8efb13_54 e
example : tests check_33d26e8efb13_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第四条（节选）　工资集体协商应当遵循合法、公开、平等、协商一致、兼顾企业和职工双方利益的原则，保障职工实际工资水平与企业劳动生产率、经济效益及社会经济发展水平相适应。
并列行动分别核对
-/
def check_47fa301e08d2_4 : Rule :=
  ⟨"工资集体协商应当", "遵循合法、公开、平等、协商一致、兼顾企业和职工双方利益的原则", "", "保障职工实际工资水平与企业劳动生产率、经济效益及社会经济发展水平相适应", .must⟩
theorem rule_47fa301e08d2_4 (e : Evidence) :
    review check_47fa301e08d2_4 e = .met ↔ complete check_47fa301e08d2_4 e :=
  met_iff check_47fa301e08d2_4 e
example : tests check_47fa301e08d2_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第二十二条（节选）　市住房公积金管理中心应当为缴存住房公积金的职工设立职工个人住房公积金明细账，并发放缴存住房公积金的有效凭证。
同案两步履行核对
-/
def check_545467a8a381_22 : Rule :=
  ⟨"市住房公积金管理中心应当", "为缴存住房公积金的职工设立职工个人住房公积金明细账", "并", "发放缴存住房公积金的有效凭证", .must⟩
theorem rule_545467a8a381_22 (e : Evidence) :
    review check_545467a8a381_22 e = .met ↔ complete check_545467a8a381_22 e :=
  met_iff check_545467a8a381_22 e
example : tests check_545467a8a381_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十三条（节选）　职工申请住房公积金贷款，应当与受委托银行签订借款合同，并提供担保。
同案两步履行核对
-/
def check_545467a8a381_33 : Rule :=
  ⟨"职工申请住房公积金贷款，应当", "与受委托银行签订借款合同", "并", "提供担保", .must⟩
theorem rule_545467a8a381_33 (e : Evidence) :
    review check_545467a8a381_33 e = .met ↔ complete check_545467a8a381_33 e :=
  met_iff check_545467a8a381_33 e
example : tests check_545467a8a381_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ee680a6e49d3
原文节选
第十三条（节选）　新建跨部门、跨系统或者跨层级共享的业务信息系统，应当通过共享平台实施数据共享，不得新建孤立的信息平台和信息系统。
同案履行及禁止核对
-/
def check_2523c83fab3b_13 : Rule :=
  ⟨"新建跨部门、跨系统或者跨层级共享的业务信息系统，应当", "通过共享平台实施数据共享", "不得", "新建孤立的信息平台和信息系统", .mustNot⟩
theorem rule_2523c83fab3b_13 (e : Evidence) :
    review check_2523c83fab3b_13 e = .met ↔ complete check_2523c83fab3b_13 e :=
  met_iff check_2523c83fab3b_13 e
example : tests check_2523c83fab3b_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第二十条（节选）　幼儿园应当开展符合学前儿童特点的体育活动，培养学前儿童的体育兴趣爱好。
并列行动分别核对
-/
def check_ccea61a72eec_20 : Rule :=
  ⟨"幼儿园应当", "开展符合学前儿童特点的体育活动", "", "培养学前儿童的体育兴趣爱好", .must⟩
theorem rule_ccea61a72eec_20 (e : Evidence) :
    review check_ccea61a72eec_20 e = .met ↔ complete check_ccea61a72eec_20 e :=
  met_iff check_ccea61a72eec_20 e
example : tests check_ccea61a72eec_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市公共电信基础设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f2b2c729c
原文节选
第十一条（节选）　建筑物内的电信管线、机房、配线设施等电信设施以及建设项目用地范围内的电信管线、桥架等线缆通道，应当纳入建设项目的设计文件，并随建设项目主体工程同时施工与验收。
同案两步履行核对
-/
def check_ee90328799ee_11 : Rule :=
  ⟨"建筑物内的电信管线、机房、配线设施等电信设施以及建设项目用地范围内的电信管线、桥架等线缆通道，应当", "纳入建设项目的设计文件", "并", "随建设项目主体工程同时施工与验收", .must⟩
theorem rule_ee90328799ee_11 (e : Evidence) :
    review check_ee90328799ee_11 e = .met ↔ complete check_ee90328799ee_11 e :=
  met_iff check_ee90328799ee_11 e
example : tests check_ee90328799ee_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十七条（节选）　政府投资兴办的养老机构，应当保证收住无劳动能力、无生活来源、无赡养人和扶养人或者其赡养人和扶养人确无赡养和扶养能力的老年人，并提供无偿的供养、护理服务。
同案两步履行核对
-/
def check_c1f051990a50_27 : Rule :=
  ⟨"政府投资兴办的养老机构，应当", "保证收住无劳动能力、无生活来源、无赡养人和扶养人或者其赡养人和扶养人确无赡养和扶养能力的老年人", "并", "提供无偿的供养、护理服务", .must⟩
theorem rule_c1f051990a50_27 (e : Evidence) :
    review check_c1f051990a50_27 e = .met ↔ complete check_c1f051990a50_27 e :=
  met_iff check_c1f051990a50_27 e
example : tests check_c1f051990a50_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十九条（节选）　迁移、拆除历史风貌建筑，建设单位应当做好建筑的详细测绘、信息记录和档案资料保存，并及时报送市房地产行政管理部门。
同案两步履行核对
-/
def check_69180cb24895_29 : Rule :=
  ⟨"迁移、拆除历史风貌建筑，建设单位应当", "做好建筑的详细测绘、信息记录和档案资料保存", "并", "及时报送市房地产行政管理部门", .must⟩
theorem rule_69180cb24895_29 (e : Evidence) :
    review check_69180cb24895_29 e = .met ↔ complete check_69180cb24895_29 e :=
  met_iff check_69180cb24895_29 e
example : tests check_69180cb24895_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第三条（节选）　从事图书、报刊出版经营活动，必须遵守宪法和法律、法规，不得损害国家和人民的利益。
同案履行及禁止核对
-/
def check_b45572ad6059_3 : Rule :=
  ⟨"从事图书、报刊出版经营活动，必须", "遵守宪法和法律、法规", "不得", "损害国家和人民的利益", .mustNot⟩
theorem rule_b45572ad6059_3 (e : Evidence) :
    review check_b45572ad6059_3 e = .met ↔ complete check_b45572ad6059_3 e :=
  met_iff check_b45572ad6059_3 e
example : tests check_b45572ad6059_3 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十九条（节选）　设立图书、报刊零售企业或者其他单位和个人申请从事图书、报刊零售业务，应当符合我市出版物发行网点设置规划，并有确定的名称、经营范围和固定的经营场所。
同案两步履行核对
-/
def check_b45572ad6059_29 : Rule :=
  ⟨"设立图书、报刊零售企业或者其他单位和个人申请从事图书、报刊零售业务，应当", "符合我市出版物发行网点设置规划", "并", "有确定的名称、经营范围和固定的经营场所", .must⟩
theorem rule_b45572ad6059_29 (e : Evidence) :
    review check_b45572ad6059_29 e = .met ↔ complete check_b45572ad6059_29 e :=
  met_iff check_b45572ad6059_29 e
example : tests check_b45572ad6059_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第十一条（节选）　土地所有人或者使用人应当配合调查，并提供有关资料。
同案两步履行核对
-/
def check_a4b35057b5bb_11 : Rule :=
  ⟨"土地所有人或者使用人应当", "配合调查", "并", "提供有关资料", .must⟩
theorem rule_a4b35057b5bb_11 (e : Evidence) :
    review check_a4b35057b5bb_11 e = .met ↔ complete check_a4b35057b5bb_11 e :=
  met_iff check_a4b35057b5bb_11 e
example : tests check_a4b35057b5bb_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十一条（节选）　征收土地应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的征地补偿费用，并安排被征地农民的社会保障费用。
同案两步履行核对
-/
def check_a4b35057b5bb_41 : Rule :=
  ⟨"征收土地应当", "依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的征地补偿费用", "并", "安排被征地农民的社会保障费用", .must⟩
theorem rule_a4b35057b5bb_41 (e : Evidence) :
    review check_a4b35057b5bb_41 e = .met ↔ complete check_a4b35057b5bb_41 e :=
  met_iff check_a4b35057b5bb_41 e
example : tests check_a4b35057b5bb_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十一条（节选）　地下建设项目应当在地下空间规划确定的层次空间进行建设，不得占用其他层次空间进行建设。
同案履行及禁止核对
-/
def check_d03b7849f840_21 : Rule :=
  ⟨"地下建设项目应当", "在地下空间规划确定的层次空间进行建设", "不得", "占用其他层次空间进行建设", .mustNot⟩
theorem rule_d03b7849f840_21 (e : Evidence) :
    review check_d03b7849f840_21 e = .met ↔ complete check_d03b7849f840_21 e :=
  met_iff check_d03b7849f840_21 e
example : tests check_d03b7849f840_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十一条（节选）　地下建设项目的建设单位，应当采取防护措施，不得对已建成的地表或者地下建筑物、构筑物的安全使用造成影响。
同案履行及禁止核对
-/
def check_d03b7849f840_41 : Rule :=
  ⟨"地下建设项目的建设单位，应当", "采取防护措施", "不得", "对已建成的地表或者地下建筑物、构筑物的安全使用造成影响", .mustNot⟩
theorem rule_d03b7849f840_41 (e : Evidence) :
    review check_d03b7849f840_41 e = .met ↔ complete check_d03b7849f840_41 e :=
  met_iff check_d03b7849f840_41 e
example : tests check_d03b7849f840_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十五条（节选）　城市道路管理部门所收占路费应当用于城市道路的养护维修和管理，不得挪作他用。
同案履行及禁止核对
-/
def check_8bb03f697d33_25 : Rule :=
  ⟨"城市道路管理部门所收占路费应当", "用于城市道路的养护维修和管理", "不得", "挪作他用", .mustNot⟩
theorem rule_8bb03f697d33_25 (e : Evidence) :
    review check_8bb03f697d33_25 e = .met ↔ complete check_8bb03f697d33_25 e :=
  met_iff check_8bb03f697d33_25 e
example : tests check_8bb03f697d33_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第四十条（节选）　机动车所有者或者使用者应当正常使用机动车，不得拆除、停用、擅自改装排气污染防治设施。
同案履行及禁止核对
-/
def check_9a0d228dba15_40 : Rule :=
  ⟨"机动车所有者或者使用者应当", "正常使用机动车", "不得", "拆除、停用、擅自改装排气污染防治设施", .mustNot⟩
theorem rule_9a0d228dba15_40 (e : Evidence) :
    review check_9a0d228dba15_40 e = .met ↔ complete check_9a0d228dba15_40 e :=
  met_iff check_9a0d228dba15_40 e
example : tests check_9a0d228dba15_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十八条（节选）　用人单位在晋职、晋级、评聘专业技术职称和职务、培训等方面，应当坚持男女平等的原则，不得歧视妇女。
同案履行及禁止核对
-/
def check_a245b9d067f2_38 : Rule :=
  ⟨"用人单位在晋职、晋级、评聘专业技术职称和职务、培训等方面，应当", "坚持男女平等的原则", "不得", "歧视妇女", .mustNot⟩
theorem rule_a245b9d067f2_38 (e : Evidence) :
    review check_a245b9d067f2_38 e = .met ↔ complete check_a245b9d067f2_38 e :=
  met_iff check_a245b9d067f2_38 e
example : tests check_a245b9d067f2_38 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四十八条（节选）　征收补偿安置或者征用补偿协议应当将享有相关权益的妇女列入，并记载权益内容。
同案两步履行核对
-/
def check_a245b9d067f2_48 : Rule :=
  ⟨"征收补偿安置或者征用补偿协议应当", "将享有相关权益的妇女列入", "并", "记载权益内容", .must⟩
theorem rule_a245b9d067f2_48 (e : Evidence) :
    review check_a245b9d067f2_48 e = .met ↔ complete check_a245b9d067f2_48 e :=
  met_iff check_a245b9d067f2_48 e
example : tests check_a245b9d067f2_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十一条（节选）　宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当用于与其宗旨相符的活动以及公益慈善事业，不得用于分配。
同案履行及禁止核对
-/
def check_8b3b780d39d7_41 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所是非营利性组织，其财产和收入应当", "用于与其宗旨相符的活动以及公益慈善事业", "不得", "用于分配", .mustNot⟩
theorem rule_8b3b780d39d7_41 (e : Evidence) :
    review check_8b3b780d39d7_41 e = .met ↔ complete check_8b3b780d39d7_41 e :=
  met_iff check_8b3b780d39d7_41 e
example : tests check_8b3b780d39d7_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十五条（节选）　各级国家农业技术推广机构新聘用的专业技术人员，应当具有全日制大学本科以上相关专业学历，并通过市或者区人民政府有关部门组织的专业技术水平考核。
同案两步履行核对
-/
def check_dbe5e9489fa4_15 : Rule :=
  ⟨"各级国家农业技术推广机构新聘用的专业技术人员，应当", "具有全日制大学本科以上相关专业学历", "并", "通过市或者区人民政府有关部门组织的专业技术水平考核", .must⟩
theorem rule_dbe5e9489fa4_15 (e : Evidence) :
    review check_dbe5e9489fa4_15 e = .met ↔ complete check_dbe5e9489fa4_15 e :=
  met_iff check_dbe5e9489fa4_15 e
example : tests check_dbe5e9489fa4_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十七条（节选）　市和区县人民政府有关部门，应当建立健全列入目录的重要建设项目和重要产品的监督、检查、验收等制度，督促有关单位落实。
并列行动分别核对
-/
def check_3a0d0d1d67c3_17 : Rule :=
  ⟨"市和区县人民政府有关部门，应当", "建立健全列入目录的重要建设项目和重要产品的监督、检查、验收等制度", "", "督促有关单位落实", .must⟩
theorem rule_3a0d0d1d67c3_17 (e : Evidence) :
    review check_3a0d0d1d67c3_17 e = .met ↔ complete check_3a0d0d1d67c3_17 e :=
  met_iff check_3a0d0d1d67c3_17 e
example : tests check_3a0d0d1d67c3_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第六条（节选）　要求居民委员会协助工作的部门应当提供必要的费用，并根据工作需要派出相应的工作人员。
同案两步履行核对
-/
def check_20c636b1e497_6 : Rule :=
  ⟨"要求居民委员会协助工作的部门应当", "提供必要的费用", "并", "根据工作需要派出相应的工作人员", .must⟩
theorem rule_20c636b1e497_6 (e : Evidence) :
    review check_20c636b1e497_6 e = .met ↔ complete check_20c636b1e497_6 e :=
  met_iff check_20c636b1e497_6 e
example : tests check_20c636b1e497_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十二条（节选）　工会应当维护董事会、监事会中职工代表的合法权益，支持其履行职责。
并列行动分别核对
-/
def check_e3ecc4fc9aeb_32 : Rule :=
  ⟨"工会应当", "维护董事会、监事会中职工代表的合法权益", "", "支持其履行职责", .must⟩
theorem rule_e3ecc4fc9aeb_32 (e : Evidence) :
    review check_e3ecc4fc9aeb_32 e = .met ↔ complete check_e3ecc4fc9aeb_32 e :=
  met_iff check_e3ecc4fc9aeb_32 e
example : tests check_e3ecc4fc9aeb_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第四十一条（节选）　森林生态效益补偿基金必须专款专用，不得挪作他用。
同案履行及禁止核对
-/
def check_2e2c415bb730_41 : Rule :=
  ⟨"森林生态效益补偿基金必须", "专款专用", "不得", "挪作他用", .mustNot⟩
theorem rule_2e2c415bb730_41 (e : Evidence) :
    review check_2e2c415bb730_41 e = .met ↔ complete check_2e2c415bb730_41 e :=
  met_iff check_2e2c415bb730_41 e
example : tests check_2e2c415bb730_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十五条（节选）　在水土流失重点预防区和水土流失重点治理区采伐林木的，采伐方案中应当有水土保持措施，并在采伐后及时更新造林；
同案两步履行核对
-/
def check_7f837aac0764_15 : Rule :=
  ⟨"在水土流失重点预防区和水土流失重点治理区采伐林木的，采伐方案中应当", "有水土保持措施", "并", "在采伐后及时更新造林", .must⟩
theorem rule_7f837aac0764_15 (e : Evidence) :
    review check_7f837aac0764_15 e = .met ↔ complete check_7f837aac0764_15 e :=
  met_iff check_7f837aac0764_15 e
example : tests check_7f837aac0764_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十六条（节选）　使用水工程供应的水，用水户应当与供水单位签订供用水合同，并缴纳水费。
同案两步履行核对
-/
def check_47bcc89184c6_26 : Rule :=
  ⟨"使用水工程供应的水，用水户应当", "与供水单位签订供用水合同", "并", "缴纳水费", .must⟩
theorem rule_47bcc89184c6_26 (e : Evidence) :
    review check_47bcc89184c6_26 e = .met ↔ complete check_47bcc89184c6_26 e :=
  met_iff check_47bcc89184c6_26 e
example : tests check_47bcc89184c6_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第二十条（节选）　有关部门对侵害老年人合法权益行为的申诉、控告和检举，应当及时处理，不得推诿、拖延。
同案履行及禁止核对
-/
def check_cfb3ec064d78_20 : Rule :=
  ⟨"有关部门对侵害老年人合法权益行为的申诉、控告和检举，应当", "及时处理", "不得", "推诿、拖延", .mustNot⟩
theorem rule_cfb3ec064d78_20 (e : Evidence) :
    review check_cfb3ec064d78_20 e = .met ↔ complete check_cfb3ec064d78_20 e :=
  met_iff check_cfb3ec064d78_20 e
example : tests check_cfb3ec064d78_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十五条（节选）　审计机关对被审计单位的电子数据系统进行检查时，被审计单位应当提供便利条件和技术支持，保障审计机关依法履行审计监督职责。
并列行动分别核对
-/
def check_6a4c89ac941f_15 : Rule :=
  ⟨"审计机关对被审计单位的电子数据系统进行检查时，被审计单位应当", "提供便利条件和技术支持", "", "保障审计机关依法履行审计监督职责", .must⟩
theorem rule_6a4c89ac941f_15 (e : Evidence) :
    review check_6a4c89ac941f_15 e = .met ↔ complete check_6a4c89ac941f_15 e :=
  met_iff check_6a4c89ac941f_15 e
example : tests check_6a4c89ac941f_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第二十一条（节选）　遇有抢险、救援、外事、突发公共事件和大型社会活动等特殊任务时，客运出租汽车经营者及其从业人员应当服从交通运输管理部门的统一调度，执行有关应急措施和决定。
并列行动分别核对
-/
def check_1dfc1a041c05_21 : Rule :=
  ⟨"遇有抢险、救援、外事、突发公共事件和大型社会活动等特殊任务时，客运出租汽车经营者及其从业人员应当", "服从交通运输管理部门的统一调度", "", "执行有关应急措施和决定", .must⟩
theorem rule_1dfc1a041c05_21 (e : Evidence) :
    review check_1dfc1a041c05_21 e = .met ↔ complete check_1dfc1a041c05_21 e :=
  met_iff check_1dfc1a041c05_21 e
example : tests check_1dfc1a041c05_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十九条（节选）　施工单位的项目施工安全管理资料应当与建设工程进度同步记录，并保证真实、准确和完整。
同案两步履行核对
-/
def check_a0e88c5e36be_19 : Rule :=
  ⟨"施工单位的项目施工安全管理资料应当", "与建设工程进度同步记录", "并", "保证真实、准确和完整", .must⟩
theorem rule_a0e88c5e36be_19 (e : Evidence) :
    review check_a0e88c5e36be_19 e = .met ↔ complete check_a0e88c5e36be_19 e :=
  met_iff check_a0e88c5e36be_19 e
example : tests check_a0e88c5e36be_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第十七条（节选）　施工单位的建设工程质量控制资料应当与建设工程进度同步记录，并保证真实、准确和完整。
同案两步履行核对
-/
def check_300eb0c46c61_17 : Rule :=
  ⟨"施工单位的建设工程质量控制资料应当", "与建设工程进度同步记录", "并", "保证真实、准确和完整", .must⟩
theorem rule_300eb0c46c61_17 (e : Evidence) :
    review check_300eb0c46c61_17 e = .met ↔ complete check_300eb0c46c61_17 e :=
  met_iff check_300eb0c46c61_17 e
example : tests check_300eb0c46c61_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十七条（节选）　学校、幼儿园应当建立健全卫生保健制度和措施，协助卫生健康部门做好在校、在园未成年人的卫生保健工作。
并列行动分别核对
-/
def check_e3984df81cb9_27 : Rule :=
  ⟨"学校、幼儿园应当", "建立健全卫生保健制度和措施", "", "协助卫生健康部门做好在校、在园未成年人的卫生保健工作", .must⟩
theorem rule_e3984df81cb9_27 (e : Evidence) :
    review check_e3984df81cb9_27 e = .met ↔ complete check_e3984df81cb9_27 e :=
  met_iff check_e3984df81cb9_27 e
example : tests check_e3984df81cb9_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十一条（节选）　国家档案馆应当按照有关规定分期分批向社会开放档案，并同时公布开放档案的目录。
同案两步履行核对
-/
def check_a01d2347a516_31 : Rule :=
  ⟨"国家档案馆应当", "按照有关规定分期分批向社会开放档案", "并", "同时公布开放档案的目录", .must⟩
theorem rule_a01d2347a516_31 (e : Evidence) :
    review check_a01d2347a516_31 e = .met ↔ complete check_a01d2347a516_31 e :=
  met_iff check_a01d2347a516_31 e
example : tests check_a01d2347a516_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十九条（节选）　排放水污染物的企业事业单位和其他生产经营者，应当建立并实施水污染防治和污染物排放管理责任制度，明确负责人和相关人员的责任。
并列行动分别核对
-/
def check_6796228f520e_19 : Rule :=
  ⟨"排放水污染物的企业事业单位和其他生产经营者，应当", "建立并实施水污染防治和污染物排放管理责任制度", "", "明确负责人和相关人员的责任", .must⟩
theorem rule_6796228f520e_19 (e : Evidence) :
    review check_6796228f520e_19 e = .met ↔ complete check_6796228f520e_19 e :=
  met_iff check_6796228f520e_19 e
example : tests check_6796228f520e_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十三条（节选）　建设工业园区，应当同步配套建设污水集中处理设施，并安装自动在线监控设施。
同案两步履行核对
-/
def check_6796228f520e_43 : Rule :=
  ⟨"建设工业园区，应当", "同步配套建设污水集中处理设施", "并", "安装自动在线监控设施", .must⟩
theorem rule_6796228f520e_43 (e : Evidence) :
    review check_6796228f520e_43 e = .met ↔ complete check_6796228f520e_43 e :=
  met_iff check_6796228f520e_43 e
example : tests check_6796228f520e_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第五十一条（节选）　城镇用水单位和个人按照国家和本市有关规定缴纳的污水处理费，应当用于城镇污水集中处理设施的建设、运行和污泥处理处置，不得挪作他用。
同案履行及禁止核对
-/
def check_6796228f520e_51 : Rule :=
  ⟨"城镇用水单位和个人按照国家和本市有关规定缴纳的污水处理费，应当", "用于城镇污水集中处理设施的建设、运行和污泥处理处置", "不得", "挪作他用", .mustNot⟩
theorem rule_6796228f520e_51 (e : Evidence) :
    review check_6796228f520e_51 e = .met ↔ complete check_6796228f520e_51 e :=
  met_iff check_6796228f520e_51 e
example : tests check_6796228f520e_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十三条（节选）　河道管理应当设定管理范围，并根据堤防的重要程度、堤基地质条件等实际情况设定保护范围。
同案两步履行核对
-/
def check_f3f9cd133403_13 : Rule :=
  ⟨"河道管理应当", "设定管理范围", "并", "根据堤防的重要程度、堤基地质条件等实际情况设定保护范围", .must⟩
theorem rule_f3f9cd133403_13 (e : Evidence) :
    review check_f3f9cd133403_13 e = .met ↔ complete check_f3f9cd133403_13 e :=
  met_iff check_f3f9cd133403_13 e
example : tests check_f3f9cd133403_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十三条（节选）　涉河建设工程、河道整治、提升改造河道景观等建设项目，应当严格按照国家规定的标准设计和施工，不得降低堤防高度和防洪标准。
同案履行及禁止核对
-/
def check_f3f9cd133403_23 : Rule :=
  ⟨"涉河建设工程、河道整治、提升改造河道景观等建设项目，应当", "严格按照国家规定的标准设计和施工", "不得", "降低堤防高度和防洪标准", .mustNot⟩
theorem rule_f3f9cd133403_23 (e : Evidence) :
    review check_f3f9cd133403_23 e = .met ↔ complete check_f3f9cd133403_23 e :=
  met_iff check_f3f9cd133403_23 e
example : tests check_f3f9cd133403_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c484fd055c
原文节选
第十九条（节选）　出海船舶所有人、船长应当保持船名、船号、船籍港字迹清晰，不得遮盖、涂改、伪造、冒用船名、船号、船籍港。
同案履行及禁止核对
-/
def check_93b9635b56c0_19 : Rule :=
  ⟨"出海船舶所有人、船长应当", "保持船名、船号、船籍港字迹清晰", "不得", "遮盖、涂改、伪造、冒用船名、船号、船籍港", .mustNot⟩
theorem rule_93b9635b56c0_19 (e : Evidence) :
    review check_93b9635b56c0_19 e = .met ↔ complete check_93b9635b56c0_19 e :=
  met_iff check_93b9635b56c0_19 e
example : tests check_93b9635b56c0_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十五条（节选）　经营者介绍商品和服务，应当使用清晰明确的语言文字，并就消费者的询问作出真实的答复。
同案两步履行核对
-/
def check_25aa9dd86caf_15 : Rule :=
  ⟨"经营者介绍商品和服务，应当", "使用清晰明确的语言文字", "并", "就消费者的询问作出真实的答复", .must⟩
theorem rule_25aa9dd86caf_15 (e : Evidence) :
    review check_25aa9dd86caf_15 e = .met ↔ complete check_25aa9dd86caf_15 e :=
  met_iff check_25aa9dd86caf_15 e
example : tests check_25aa9dd86caf_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十二条（节选）　经营者提供的商品质量不符合国家规定或者双方约定标准，消费者要求退货的，经营者应当按照该商品的原价格退还货款，不得向消费者收取折旧费；
同案履行及禁止核对
-/
def check_25aa9dd86caf_22 : Rule :=
  ⟨"经营者提供的商品质量不符合国家规定或者双方约定标准，消费者要求退货的，经营者应当", "按照该商品的原价格退还货款", "不得", "向消费者收取折旧费", .mustNot⟩
theorem rule_25aa9dd86caf_22 (e : Evidence) :
    review check_25aa9dd86caf_22 e = .met ↔ complete check_25aa9dd86caf_22 e :=
  met_iff check_25aa9dd86caf_22 e
example : tests check_25aa9dd86caf_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十四条（节选）　经营者应当保证生产和销售的食品符合国家规定的质量标准和卫生安全要求，不得损害消费者人身健康。
同案履行及禁止核对
-/
def check_25aa9dd86caf_24 : Rule :=
  ⟨"经营者应当", "保证生产和销售的食品符合国家规定的质量标准和卫生安全要求", "不得", "损害消费者人身健康", .mustNot⟩
theorem rule_25aa9dd86caf_24 (e : Evidence) :
    review check_25aa9dd86caf_24 e = .met ↔ complete check_25aa9dd86caf_24 e :=
  met_iff check_25aa9dd86caf_24 e
example : tests check_25aa9dd86caf_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十七条（节选）　检测、鉴定的机构对消费者委托进行的商品或者服务质量检测、鉴定，具备检测、鉴定条件的，应当受理，不得拒绝。
同案履行及禁止核对
-/
def check_25aa9dd86caf_47 : Rule :=
  ⟨"检测、鉴定的机构对消费者委托进行的商品或者服务质量检测、鉴定，具备检测、鉴定条件的，应当", "受理", "不得", "拒绝", .mustNot⟩
theorem rule_25aa9dd86caf_47 (e : Evidence) :
    review check_25aa9dd86caf_47 e = .met ↔ complete check_25aa9dd86caf_47 e :=
  met_iff check_25aa9dd86caf_47 e
example : tests check_25aa9dd86caf_47 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十八条（节选）　特种设备安全监督管理部门在依法履职过程中，发现特种设备存在严重事故隐患的，应当责令有关单位立即停止使用该特种设备、采取措施消除事故隐患，并及时向上级特种设备安全监督管理部门报告。
同案两步履行核对
-/
def check_d171608ee244_48 : Rule :=
  ⟨"特种设备安全监督管理部门在依法履职过程中，发现特种设备存在严重事故隐患的，应当", "责令有关单位立即停止使用该特种设备、采取措施消除事故隐患", "并", "及时向上级特种设备安全监督管理部门报告", .must⟩
theorem rule_d171608ee244_48 (e : Evidence) :
    review check_d171608ee244_48 e = .met ↔ complete check_d171608ee244_48 e :=
  met_iff check_d171608ee244_48 e
example : tests check_d171608ee244_48 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第五十六条（节选）　产生固体废物的单位和个人，应当采取措施,防止或者减少固体废物对生态环境的污染，不得擅自倾倒、堆放、丢弃、遗撒固体废物。
同案履行及禁止核对
-/
def check_bff3b40f8659_56 : Rule :=
  ⟨"产生固体废物的单位和个人，应当", "采取措施,防止或者减少固体废物对生态环境的污染", "不得", "擅自倾倒、堆放、丢弃、遗撒固体废物", .mustNot⟩
theorem rule_bff3b40f8659_56 (e : Evidence) :
    review check_bff3b40f8659_56 e = .met ↔ complete check_bff3b40f8659_56 e :=
  met_iff check_bff3b40f8659_56 e
example : tests check_bff3b40f8659_56 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第三十二条（节选）　法人、非法人组织被列入失信联合惩戒对象名单的，还应当依法对其法定代表人或者主要负责人、实际控制人采取失信惩戒，并将相关失信行为记入其个人信用记录。
同案两步履行核对
-/
def check_3f085cebdfae_32 : Rule :=
  ⟨"法人、非法人组织被列入失信联合惩戒对象名单的，还应当", "依法对其法定代表人或者主要负责人、实际控制人采取失信惩戒", "并", "将相关失信行为记入其个人信用记录", .must⟩
theorem rule_3f085cebdfae_32 (e : Evidence) :
    review check_3f085cebdfae_32 e = .met ↔ complete check_3f085cebdfae_32 e :=
  met_iff check_3f085cebdfae_32 e
example : tests check_3f085cebdfae_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第四十五条（节选）　具备条件的，应当进行网络直报或者自动速报，同时向当地驻军和可能受到危害的毗邻或者相关地区的人民政府通报。
同案两步履行核对
-/
def check_17aebc376d83_45 : Rule :=
  ⟨"具备条件的，应当", "进行网络直报或者自动速报", "同时", "向当地驻军和可能受到危害的毗邻或者相关地区的人民政府通报", .must⟩
theorem rule_17aebc376d83_45 (e : Evidence) :
    review check_17aebc376d83_45 e = .met ↔ complete check_17aebc376d83_45 e :=
  met_iff check_17aebc376d83_45 e
example : tests check_17aebc376d83_45 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第四十三条（节选）　迁移城市树木的单位或者个人应当落实迁移地点，并保证树木成活。
同案两步履行核对
-/
def check_99faa2112e8c_43 : Rule :=
  ⟨"迁移城市树木的单位或者个人应当", "落实迁移地点", "并", "保证树木成活", .must⟩
theorem rule_99faa2112e8c_43 (e : Evidence) :
    review check_99faa2112e8c_43 e = .met ↔ complete check_99faa2112e8c_43 e :=
  met_iff check_99faa2112e8c_43 e
example : tests check_99faa2112e8c_43 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十六条（节选）　市和相关区人民政府及有关部门在绿色生态屏障管控地区内组织开展生态旅游、文化创意、会展商务、科普教育等活动，应当遵守有关规定，不得破坏生态环境。
同案履行及禁止核对
-/
def check_61ba3e15cbbf_16 : Rule :=
  ⟨"市和相关区人民政府及有关部门在绿色生态屏障管控地区内组织开展生态旅游、文化创意、会展商务、科普教育等活动，应当", "遵守有关规定", "不得", "破坏生态环境", .mustNot⟩
theorem rule_61ba3e15cbbf_16 (e : Evidence) :
    review check_61ba3e15cbbf_16 e = .met ↔ complete check_61ba3e15cbbf_16 e :=
  met_iff check_61ba3e15cbbf_16 e
example : tests check_61ba3e15cbbf_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十九条（节选）　市和相关区人民政府有关部门应当利用绿色生态屏障管控地区综合监管平台，加强对绿色生态屏障管控地区建设、保护、利用等活动的动态监测和日常监管。
并列行动分别核对
-/
def check_61ba3e15cbbf_19 : Rule :=
  ⟨"市和相关区人民政府有关部门应当", "利用绿色生态屏障管控地区综合监管平台", "", "加强对绿色生态屏障管控地区建设、保护、利用等活动的动态监测和日常监管", .must⟩
theorem rule_61ba3e15cbbf_19 (e : Evidence) :
    review check_61ba3e15cbbf_19 e = .met ↔ complete check_61ba3e15cbbf_19 e :=
  met_iff check_61ba3e15cbbf_19 e
example : tests check_61ba3e15cbbf_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十六条（节选）　洗浴业、水上娱乐业、游泳场馆、人工滑雪场和高尔夫球场等应当建有并使用节水设施，并办理取用水手续。
同案两步履行核对
-/
def check_4d01c3ceb63c_26 : Rule :=
  ⟨"洗浴业、水上娱乐业、游泳场馆、人工滑雪场和高尔夫球场等应当", "建有并使用节水设施", "并", "办理取用水手续", .must⟩
theorem rule_4d01c3ceb63c_26 (e : Evidence) :
    review check_4d01c3ceb63c_26 e = .met ↔ complete check_4d01c3ceb63c_26 e :=
  met_iff check_4d01c3ceb63c_26 e
example : tests check_4d01c3ceb63c_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第四十九条（节选）　超计划加价收取的水费、水资源费，应当用于实施节水措施、科研培训及节水管理、宣传、奖励方面的开支，不得挪作他用。
同案履行及禁止核对
-/
def check_4d01c3ceb63c_49 : Rule :=
  ⟨"超计划加价收取的水费、水资源费，应当", "用于实施节水措施、科研培训及节水管理、宣传、奖励方面的开支", "不得", "挪作他用", .mustNot⟩
theorem rule_4d01c3ceb63c_49 (e : Evidence) :
    review check_4d01c3ceb63c_49 e = .met ↔ complete check_4d01c3ceb63c_49 e :=
  met_iff check_4d01c3ceb63c_49 e
example : tests check_4d01c3ceb63c_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三十三条（节选）　计量监督执法人员对被检查者制造、销售、使用的计量器具或者经营的定量包装商品的计量准确性进行监督检查时，被检查者应当给予配合，并按照规定提供被检查的计量器具或者定量包装商品。
同案两步履行核对
-/
def check_7a93d9ae69e7_33 : Rule :=
  ⟨"计量监督执法人员对被检查者制造、销售、使用的计量器具或者经营的定量包装商品的计量准确性进行监督检查时，被检查者应当", "给予配合", "并", "按照规定提供被检查的计量器具或者定量包装商品", .must⟩
theorem rule_7a93d9ae69e7_33 (e : Evidence) :
    review check_7a93d9ae69e7_33 e = .met ↔ complete check_7a93d9ae69e7_33 e :=
  met_iff check_7a93d9ae69e7_33 e
example : tests check_7a93d9ae69e7_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三十六条（节选）　通过网络交易平台销售食用农产品的农产品生产企业、农民专业合作社以及农产品收购者应当按照规定开具承诺达标合格证，并主动在网络交易平台展示。
同案两步履行核对
-/
def check_19272fb95564_36 : Rule :=
  ⟨"通过网络交易平台销售食用农产品的农产品生产企业、农民专业合作社以及农产品收购者应当", "按照规定开具承诺达标合格证", "并", "主动在网络交易平台展示", .must⟩
theorem rule_19272fb95564_36 (e : Evidence) :
    review check_19272fb95564_36 e = .met ↔ complete check_19272fb95564_36 e :=
  met_iff check_19272fb95564_36 e
example : tests check_19272fb95564_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

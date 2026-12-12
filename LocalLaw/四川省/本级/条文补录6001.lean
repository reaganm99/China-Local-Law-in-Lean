import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十六条（节选）　自贸试验区应当培育和规范人力资源市场，建立高层次人才认定、引进、使用和激励机制。
并列行动分别核对
-/
def check_ad3144615eaa_16 : Rule :=
  ⟨"自贸试验区应当", "培育和规范人力资源市场", "", "建立高层次人才认定、引进、使用和激励机制", .must⟩
theorem rule_ad3144615eaa_16 (e : Evidence) :
    review check_ad3144615eaa_16 e = .met ↔ complete check_ad3144615eaa_16 e :=
  met_iff check_ad3144615eaa_16 e
example : tests check_ad3144615eaa_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十八条（节选）　常务委员会举行会议的七日前，常务委员会有关办事机构应当将专项工作报告、视察或者专题调研报告发给常务委员会组成人员，并抄送有关专门委员会或者常务委员会有关工作机构。
同案两步履行核对
-/
def check_c8f68368cb0a_18 : Rule :=
  ⟨"常务委员会举行会议的七日前，常务委员会有关办事机构应当", "将专项工作报告、视察或者专题调研报告发给常务委员会组成人员", "并", "抄送有关专门委员会或者常务委员会有关工作机构", .must⟩
theorem rule_c8f68368cb0a_18 (e : Evidence) :
    review check_c8f68368cb0a_18 e = .met ↔ complete check_c8f68368cb0a_18 e :=
  met_iff check_c8f68368cb0a_18 e
example : tests check_c8f68368cb0a_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十条（节选）　文物保护单位的保护规划应当纳入当地的国民经济和社会发展计划、城乡建设发展规划，并与相关的环境治理、土地利用等专业规划相衔接。
同案两步履行核对
-/
def check_3c5f79f45f1b_10 : Rule :=
  ⟨"文物保护单位的保护规划应当", "纳入当地的国民经济和社会发展计划、城乡建设发展规划", "并", "与相关的环境治理、土地利用等专业规划相衔接", .must⟩
theorem rule_3c5f79f45f1b_10 (e : Evidence) :
    review check_3c5f79f45f1b_10 e = .met ↔ complete check_3c5f79f45f1b_10 e :=
  met_iff check_3c5f79f45f1b_10 e
example : tests check_3c5f79f45f1b_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十四条（节选）　公共交通站（场）和公共交通工具应当配置无障碍设备，设置残疾人专用座椅。
并列行动分别核对
-/
def check_37f5db8a9828_44 : Rule :=
  ⟨"公共交通站（场）和公共交通工具应当", "配置无障碍设备", "", "设置残疾人专用座椅", .must⟩
theorem rule_37f5db8a9828_44 (e : Evidence) :
    review check_37f5db8a9828_44 e = .met ↔ complete check_37f5db8a9828_44 e :=
  met_iff check_37f5db8a9828_44 e
example : tests check_37f5db8a9828_44 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第二十一条（节选）　举办者投入民办学校的资产应当与举办者的其他资产相分离，并于学校登记设立之日起1年内办理财产转移、土地使用权过户手续。
同案两步履行核对
-/
def check_2d6dc5288e99_21 : Rule :=
  ⟨"举办者投入民办学校的资产应当", "与举办者的其他资产相分离", "并", "于学校登记设立之日起1年内办理财产转移、土地使用权过户手续", .must⟩
theorem rule_2d6dc5288e99_21 (e : Evidence) :
    review check_2d6dc5288e99_21 e = .met ↔ complete check_2d6dc5288e99_21 e :=
  met_iff check_2d6dc5288e99_21 e
example : tests check_2d6dc5288e99_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十四条（节选）　广播、电视、报刊、电信、互联网等媒体向社会传播的气象预报和灾害性天气警报，必须使用气象主管机构所属的气象台站直接提供的适时气象信息，并与气象台站签订供用协议。
同案两步履行核对
-/
def check_d23a15aa40df_14 : Rule :=
  ⟨"广播、电视、报刊、电信、互联网等媒体向社会传播的气象预报和灾害性天气警报，必须", "使用气象主管机构所属的气象台站直接提供的适时气象信息", "并", "与气象台站签订供用协议", .must⟩
theorem rule_d23a15aa40df_14 (e : Evidence) :
    review check_d23a15aa40df_14 e = .met ↔ complete check_d23a15aa40df_14 e :=
  met_iff check_d23a15aa40df_14 e
example : tests check_d23a15aa40df_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十八条（节选）　工业园区、经济开发区、高新技术开发区等产业园区应当开展节能改造，发展集中供能和能源梯级利用。
并列行动分别核对
-/
def check_085d916a94dc_18 : Rule :=
  ⟨"工业园区、经济开发区、高新技术开发区等产业园区应当", "开展节能改造", "", "发展集中供能和能源梯级利用", .must⟩
theorem rule_085d916a94dc_18 (e : Evidence) :
    review check_085d916a94dc_18 e = .met ↔ complete check_085d916a94dc_18 e :=
  met_iff check_085d916a94dc_18 e
example : tests check_085d916a94dc_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十二条（节选）　非机动车登记，应当提交车辆所有人身份证明、车辆来历证明和车辆合格证明，并交验非机动车。
同案两步履行核对
-/
def check_89eb25c392be_22 : Rule :=
  ⟨"非机动车登记，应当", "提交车辆所有人身份证明、车辆来历证明和车辆合格证明", "并", "交验非机动车", .must⟩
theorem rule_89eb25c392be_22 (e : Evidence) :
    review check_89eb25c392be_22 e = .met ↔ complete check_89eb25c392be_22 e :=
  met_iff check_89eb25c392be_22 e
example : tests check_89eb25c392be_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十七条（节选）　任何组织或者个人在三星堆遗址保护区域内发现文物，应当保护好现场，并立即报告文物主管部门或者三星堆遗址保护管理机构。
同案两步履行核对
-/
def check_510d09dfe268_27 : Rule :=
  ⟨"任何组织或者个人在三星堆遗址保护区域内发现文物，应当", "保护好现场", "并", "立即报告文物主管部门或者三星堆遗址保护管理机构", .must⟩
theorem rule_510d09dfe268_27 (e : Evidence) :
    review check_510d09dfe268_27 e = .met ↔ complete check_510d09dfe268_27 e :=
  met_iff check_510d09dfe268_27 e
example : tests check_510d09dfe268_27 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十八条（节选）　提请省人民代表大会常务委员会审议的地方性法规案，应当于常务委员会会议举行十五日前报送省人民代表大会常务委员会，并附法规草案文本、说明以及论证情况、听证情况等有关资料。
同案两步履行核对
-/
def check_1760ab9b4aa8_38 : Rule :=
  ⟨"提请省人民代表大会常务委员会审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送省人民代表大会常务委员会", "并", "附法规草案文本、说明以及论证情况、听证情况等有关资料", .must⟩
theorem rule_1760ab9b4aa8_38 (e : Evidence) :
    review check_1760ab9b4aa8_38 e = .met ↔ complete check_1760ab9b4aa8_38 e :=
  met_iff check_1760ab9b4aa8_38 e
example : tests check_1760ab9b4aa8_38 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第六十条（节选）　报请批准地方性法规，设区的市和自治州人民代表大会常务委员会应当在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案，并附地方性法规的文本、说明以及论证情况、听证情况等有关资料。
同案两步履行核对
-/
def check_1760ab9b4aa8_60 : Rule :=
  ⟨"报请批准地方性法规，设区的市和自治州人民代表大会常务委员会应当", "在省人民代表大会常务委员会会议举行一个月前向省人民代表大会常务委员会提出报请批准的议案", "并", "附地方性法规的文本、说明以及论证情况、听证情况等有关资料", .must⟩
theorem rule_1760ab9b4aa8_60 (e : Evidence) :
    review check_1760ab9b4aa8_60 e = .met ↔ complete check_1760ab9b4aa8_60 e :=
  met_iff check_1760ab9b4aa8_60 e
example : tests check_1760ab9b4aa8_60 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288359213bdf
原文节选
第二十四条（节选）　加强收费管理，收费收入必须严格按照规定范围开支，不得挪用。
同案履行及禁止核对
-/
def check_b18bf3acba7a_24 : Rule :=
  ⟨"加强收费管理，收费收入必须", "严格按照规定范围开支", "不得", "挪用", .mustNot⟩
theorem rule_b18bf3acba7a_24 (e : Evidence) :
    review check_b18bf3acba7a_24 e = .met ↔ complete check_b18bf3acba7a_24 e :=
  met_iff check_b18bf3acba7a_24 e
example : tests check_b18bf3acba7a_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十九条（节选）　涉及市场主体权利义务的地方性法规、政府规章及其他规范性文件，应当通过便于公众知晓的方式及时公布，并通过多种途径和方式同步进行宣传解读。
同案两步履行核对
-/
def check_09cb5b8524e2_59 : Rule :=
  ⟨"涉及市场主体权利义务的地方性法规、政府规章及其他规范性文件，应当", "通过便于公众知晓的方式及时公布", "并", "通过多种途径和方式同步进行宣传解读", .must⟩
theorem rule_09cb5b8524e2_59 (e : Evidence) :
    review check_09cb5b8524e2_59 e = .met ↔ complete check_09cb5b8524e2_59 e :=
  met_iff check_09cb5b8524e2_59 e
example : tests check_09cb5b8524e2_59 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第七十四条（节选）　政府及其有关部门应当接受监督员的监督，及时整改查实的问题。
并列行动分别核对
-/
def check_09cb5b8524e2_74 : Rule :=
  ⟨"政府及其有关部门应当", "接受监督员的监督", "", "及时整改查实的问题", .must⟩
theorem rule_09cb5b8524e2_74 (e : Evidence) :
    review check_09cb5b8524e2_74 e = .met ↔ complete check_09cb5b8524e2_74 e :=
  met_iff check_09cb5b8524e2_74 e
example : tests check_09cb5b8524e2_74 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第二十八条（节选）　公共体育设施向社会开放取得的收入，应当用于公共体育设施的维护、管理和事业发展，不得挪作他用。
同案履行及禁止核对
-/
def check_b9927828a38e_28 : Rule :=
  ⟨"公共体育设施向社会开放取得的收入，应当", "用于公共体育设施的维护、管理和事业发展", "不得", "挪作他用", .mustNot⟩
theorem rule_b9927828a38e_28 (e : Evidence) :
    review check_b9927828a38e_28 e = .met ↔ complete check_b9927828a38e_28 e :=
  met_iff check_b9927828a38e_28 e
example : tests check_b9927828a38e_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第三十六条（节选）　广播、电视、报刊、互联网等新闻媒体应当开展对全民健身活动的宣传，普及科学、文明、健康的全民健身知识。
并列行动分别核对
-/
def check_b9927828a38e_36 : Rule :=
  ⟨"广播、电视、报刊、互联网等新闻媒体应当", "开展对全民健身活动的宣传", "", "普及科学、文明、健康的全民健身知识", .must⟩
theorem rule_b9927828a38e_36 (e : Evidence) :
    review check_b9927828a38e_36 e = .met ↔ complete check_b9927828a38e_36 e :=
  met_iff check_b9927828a38e_36 e
example : tests check_b9927828a38e_36 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十九条（节选）　公共图书馆应当妥善保护读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息，不得出售或者以其他方式非法向他人提供。
同案履行及禁止核对
-/
def check_34b61cae5968_49 : Rule :=
  ⟨"公共图书馆应当", "妥善保护读者的个人信息、借阅信息以及其他可能涉及读者隐私的信息", "不得", "出售或者以其他方式非法向他人提供", .mustNot⟩
theorem rule_34b61cae5968_49 (e : Evidence) :
    review check_34b61cae5968_49 e = .met ↔ complete check_34b61cae5968_49 e :=
  met_iff check_34b61cae5968_49 e
example : tests check_34b61cae5968_49 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第四十一条（节选）　扶贫开发项目实施单位和扶贫对象应当履行实施扶贫开发项目的义务，不得弄虚作假、骗取农村扶贫开发项目和资金。
同案履行及禁止核对
-/
def check_e3cbfb10407a_41 : Rule :=
  ⟨"扶贫开发项目实施单位和扶贫对象应当", "履行实施扶贫开发项目的义务", "不得", "弄虚作假、骗取农村扶贫开发项目和资金", .mustNot⟩
theorem rule_e3cbfb10407a_41 (e : Evidence) :
    review check_e3cbfb10407a_41 e = .met ↔ complete check_e3cbfb10407a_41 e :=
  met_iff check_e3cbfb10407a_41 e
example : tests check_e3cbfb10407a_41 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第五条（节选）　村民委员会应当尊重并支持农村集体经济组织依法独立进行经济活动的自主权，保障农村集体经济组织的合法财产权和其他合法权益。
并列行动分别核对
-/
def check_54a20cbc41e7_5 : Rule :=
  ⟨"村民委员会应当", "尊重并支持农村集体经济组织依法独立进行经济活动的自主权", "", "保障农村集体经济组织的合法财产权和其他合法权益", .must⟩
theorem rule_54a20cbc41e7_5 (e : Evidence) :
    review check_54a20cbc41e7_5 e = .met ↔ complete check_54a20cbc41e7_5 e :=
  met_iff check_54a20cbc41e7_5 e
example : tests check_54a20cbc41e7_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第二十三条（节选）　对属性不明、无法判定危害特性或者因原料、工艺改变可能导致属性发生变化的固体废物，固体废物产生单位应当委托有关技术鉴定机构进行鉴别，并根据鉴别结论实施分类管理。
同案两步履行核对
-/
def check_4c3f3d7c25e8_23 : Rule :=
  ⟨"对属性不明、无法判定危害特性或者因原料、工艺改变可能导致属性发生变化的固体废物，固体废物产生单位应当", "委托有关技术鉴定机构进行鉴别", "并", "根据鉴别结论实施分类管理", .must⟩
theorem rule_4c3f3d7c25e8_23 (e : Evidence) :
    review check_4c3f3d7c25e8_23 e = .met ↔ complete check_4c3f3d7c25e8_23 e :=
  met_iff check_4c3f3d7c25e8_23 e
example : tests check_4c3f3d7c25e8_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十三条（节选）　开标过程应当记录，并存档备查。
同案两步履行核对
-/
def check_14484e8f536d_23 : Rule :=
  ⟨"开标过程应当", "记录", "并", "存档备查", .must⟩
theorem rule_14484e8f536d_23 (e : Evidence) :
    review check_14484e8f536d_23 e = .met ↔ complete check_14484e8f536d_23 e :=
  met_iff check_14484e8f536d_23 e
example : tests check_14484e8f536d_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第二十六条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取密闭或者其他有效措施防止物料遗撒造成扬尘污染，并按照规定路线行驶。
同案两步履行核对
-/
def check_3b3cf57934b0_26 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", "采取密闭或者其他有效措施防止物料遗撒造成扬尘污染", "并", "按照规定路线行驶", .must⟩
theorem rule_3b3cf57934b0_26 (e : Evidence) :
    review check_3b3cf57934b0_26 e = .met ↔ complete check_3b3cf57934b0_26 e :=
  met_iff check_3b3cf57934b0_26 e
example : tests check_3b3cf57934b0_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十七条（节选）　城市人民政府园林绿化行政主管部门和权属单位收取的各项城市绿化费，应当专项用于城市园林绿化建设和管理，不得挪用。
同案履行及禁止核对
-/
def check_69c6da57150c_37 : Rule :=
  ⟨"城市人民政府园林绿化行政主管部门和权属单位收取的各项城市绿化费，应当", "专项用于城市园林绿化建设和管理", "不得", "挪用", .mustNot⟩
theorem rule_69c6da57150c_37 (e : Evidence) :
    review check_69c6da57150c_37 e = .met ↔ complete check_69c6da57150c_37 e :=
  met_iff check_69c6da57150c_37 e
example : tests check_69c6da57150c_37 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第二十五条（节选）　生产经营单位应当保障从业人员依法享有的安全生产权利，不得因从业人员对本单位安全生产工作提出批评、检举、控告或者拒绝违章指挥、强令冒险作业或者在紧急情况下停止作业、采取紧急撤离措施而降低其工资、福利等待遇或者解除劳动合同。
同案履行及禁止核对
-/
def check_57de30009e03_25 : Rule :=
  ⟨"生产经营单位应当", "保障从业人员依法享有的安全生产权利", "不得", "因从业人员对本单位安全生产工作提出批评、检举、控告或者拒绝违章指挥、强令冒险作业或者在紧急情况下停止作业、采取紧急撤离措施而降低其工资、福利等待遇或者解除劳动合同", .mustNot⟩
theorem rule_57de30009e03_25 (e : Evidence) :
    review check_57de30009e03_25 e = .met ↔ complete check_57de30009e03_25 e :=
  met_iff check_57de30009e03_25 e
example : tests check_57de30009e03_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十二条（节选）　自发开展突发事件志愿服务活动的志愿者应当及时与突发事件发生地的人民政府及其委托的志愿者组织联系，并接受突发事件发生地的人民政府的统一指挥、安排和管理。
同案两步履行核对
-/
def check_1daca8618902_22 : Rule :=
  ⟨"自发开展突发事件志愿服务活动的志愿者应当", "及时与突发事件发生地的人民政府及其委托的志愿者组织联系", "并", "接受突发事件发生地的人民政府的统一指挥、安排和管理", .must⟩
theorem rule_1daca8618902_22 (e : Evidence) :
    review check_1daca8618902_22 e = .met ↔ complete check_1daca8618902_22 e :=
  met_iff check_1daca8618902_22 e
example : tests check_1daca8618902_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三十条（节选）　被督导单位及其工作人员对教育督导机构依法实施的教育督导应当积极配合，不得拒绝和阻挠。
同案履行及禁止核对
-/
def check_caffaa55116a_30 : Rule :=
  ⟨"被督导单位及其工作人员对教育督导机构依法实施的教育督导应当", "积极配合", "不得", "拒绝和阻挠", .mustNot⟩
theorem rule_caffaa55116a_30 (e : Evidence) :
    review check_caffaa55116a_30 e = .met ↔ complete check_caffaa55116a_30 e :=
  met_iff check_caffaa55116a_30 e
example : tests check_caffaa55116a_30 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十条（节选）　广播、电视、报刊、互联网等新闻媒体应当开展数据领域相关的公益宣传，推动形成全社会共同维护数据安全和促进发展的良好环境。
并列行动分别核对
-/
def check_183c35c39f87_50 : Rule :=
  ⟨"广播、电视、报刊、互联网等新闻媒体应当", "开展数据领域相关的公益宣传", "", "推动形成全社会共同维护数据安全和促进发展的良好环境", .must⟩
theorem rule_183c35c39f87_50 (e : Evidence) :
    review check_183c35c39f87_50 e = .met ↔ complete check_183c35c39f87_50 e :=
  met_iff check_183c35c39f87_50 e
example : tests check_183c35c39f87_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十九条（节选）　旅游资源的开发和旅游项目、旅游设施的新建、改建和扩建，应当符合旅游发展等规划，并按照基本建设程序的有关规定办理审批、核准或者备案手续。
同案两步履行核对
-/
def check_c49cfdfca5ba_19 : Rule :=
  ⟨"旅游资源的开发和旅游项目、旅游设施的新建、改建和扩建，应当", "符合旅游发展等规划", "并", "按照基本建设程序的有关规定办理审批、核准或者备案手续", .must⟩
theorem rule_c49cfdfca5ba_19 (e : Evidence) :
    review check_c49cfdfca5ba_19 e = .met ↔ complete check_c49cfdfca5ba_19 e :=
  met_iff check_c49cfdfca5ba_19 e
example : tests check_c49cfdfca5ba_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十四条（节选）　从集镇收取的城市维护建设税，应当用于集镇公共设施的维护和建设，不得挪作他用。
同案履行及禁止核对
-/
def check_2ae89507143a_34 : Rule :=
  ⟨"从集镇收取的城市维护建设税，应当", "用于集镇公共设施的维护和建设", "不得", "挪作他用", .mustNot⟩
theorem rule_2ae89507143a_34 (e : Evidence) :
    review check_2ae89507143a_34 e = .met ↔ complete check_2ae89507143a_34 e :=
  met_iff check_2ae89507143a_34 e
example : tests check_2ae89507143a_34 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十一条（节选）　省人民政府及其有关部门（单位）应当健全完善差别化区域支持政策，建立民族自治地方高质量发展考核评价体系。
并列行动分别核对
-/
def check_3442ad3a94db_41 : Rule :=
  ⟨"省人民政府及其有关部门（单位）应当", "健全完善差别化区域支持政策", "", "建立民族自治地方高质量发展考核评价体系", .must⟩
theorem rule_3442ad3a94db_41 (e : Evidence) :
    review check_3442ad3a94db_41 e = .met ↔ complete check_3442ad3a94db_41 e :=
  met_iff check_3442ad3a94db_41 e
example : tests check_3442ad3a94db_41 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第五十条（节选）　船舶遇险或者发生水上交通事故，当事船舶的船长或者当班驾驶、值班人员应当采取有效措施组织自救，并按照规定向就近的航务海事管理机构报告。
同案两步履行核对
-/
def check_034771c40f9d_50 : Rule :=
  ⟨"船舶遇险或者发生水上交通事故，当事船舶的船长或者当班驾驶、值班人员应当", "采取有效措施组织自救", "并", "按照规定向就近的航务海事管理机构报告", .must⟩
theorem rule_034771c40f9d_50 (e : Evidence) :
    review check_034771c40f9d_50 e = .met ↔ complete check_034771c40f9d_50 e :=
  met_iff check_034771c40f9d_50 e
example : tests check_034771c40f9d_50 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第四十四条（节选）　涉及通航水域的，还应当取得航道、海事管理机构的同意，不得影响航道畅通和通航安全。
同案履行及禁止核对
-/
def check_1ef748246169_44 : Rule :=
  ⟨"涉及通航水域的，还应当", "取得航道、海事管理机构的同意", "不得", "影响航道畅通和通航安全", .mustNot⟩
theorem rule_1ef748246169_44 (e : Evidence) :
    review check_1ef748246169_44 e = .met ↔ complete check_1ef748246169_44 e :=
  met_iff check_1ef748246169_44 e
example : tests check_1ef748246169_44 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第七条（节选）　从事水路运输、水路运输服务业的单位或个人，应当依照国家和省人民政府规定的或省人民政府物价部门核准的标准计收运杂费、服务费，并使用国家统一的水路运输票据。
同案两步履行核对
-/
def check_5395ba9b949f_7 : Rule :=
  ⟨"从事水路运输、水路运输服务业的单位或个人，应当", "依照国家和省人民政府规定的或省人民政府物价部门核准的标准计收运杂费、服务费", "并", "使用国家统一的水路运输票据", .must⟩
theorem rule_5395ba9b949f_7 (e : Evidence) :
    review check_5395ba9b949f_7 e = .met ↔ complete check_5395ba9b949f_7 e :=
  met_iff check_5395ba9b949f_7 e
example : tests check_5395ba9b949f_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十条（节选）　在通航河流中建设桥梁、码头等建筑物、构筑物，铺设或架设过江（河）管道、电缆，从事水上水下施工、作业或开展水上文娱、体育活动，必须事先征得航务管理机构的同意，并按国家规定报河道主管部门批准。
同案两步履行核对
-/
def check_5395ba9b949f_20 : Rule :=
  ⟨"在通航河流中建设桥梁、码头等建筑物、构筑物，铺设或架设过江（河）管道、电缆，从事水上水下施工、作业或开展水上文娱、体育活动，必须", "事先征得航务管理机构的同意", "并", "按国家规定报河道主管部门批准", .must⟩
theorem rule_5395ba9b949f_20 (e : Evidence) :
    review check_5395ba9b949f_20 e = .met ↔ complete check_5395ba9b949f_20 e :=
  met_iff check_5395ba9b949f_20 e
example : tests check_5395ba9b949f_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第二十八条（节选）　凡进出港口的人员、车辆、船舶和在港区内从事生产、经营的单位或个人，应当遵守港口有关规定，服从管理人员的调度和管理。
并列行动分别核对
-/
def check_5395ba9b949f_28 : Rule :=
  ⟨"凡进出港口的人员、车辆、船舶和在港区内从事生产、经营的单位或个人，应当", "遵守港口有关规定", "", "服从管理人员的调度和管理", .must⟩
theorem rule_5395ba9b949f_28 (e : Evidence) :
    review check_5395ba9b949f_28 e = .met ↔ complete check_5395ba9b949f_28 e :=
  met_iff check_5395ba9b949f_28 e
example : tests check_5395ba9b949f_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第三十条（节选）　因自身过错致使所出具的检验、鉴定、测量结果不客观、不准确、不真实而造成消费者损失的，应当退还收取的全部费用，并赔偿由此导致的消费者直接经济损失。
同案两步履行核对
-/
def check_4ba3cd5029e6_30 : Rule :=
  ⟨"因自身过错致使所出具的检验、鉴定、测量结果不客观、不准确、不真实而造成消费者损失的，应当", "退还收取的全部费用", "并", "赔偿由此导致的消费者直接经济损失", .must⟩
theorem rule_4ba3cd5029e6_30 (e : Evidence) :
    review check_4ba3cd5029e6_30 e = .met ↔ complete check_4ba3cd5029e6_30 e :=
  met_iff check_4ba3cd5029e6_30 e
example : tests check_4ba3cd5029e6_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十九条（节选）　建设单位未按照本条例第二十五条规定报告设立业主大会前，物业共有部分需要维修、更新和改造的，建设单位应当承担物业维修、更新和改造责任，不得动用建筑物及其附属设施的维修资金。
同案履行及禁止核对
-/
def check_c3961b007c34_89 : Rule :=
  ⟨"建设单位未按照本条例第二十五条规定报告设立业主大会前，物业共有部分需要维修、更新和改造的，建设单位应当", "承担物业维修、更新和改造责任", "不得", "动用建筑物及其附属设施的维修资金", .mustNot⟩
theorem rule_c3961b007c34_89 (e : Evidence) :
    review check_c3961b007c34_89 e = .met ↔ complete check_c3961b007c34_89 e :=
  met_iff check_c3961b007c34_89 e
example : tests check_c3961b007c34_89 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十二条（节选）　县级以上地方人民政府环境保护主管部门及其委托的环境监察机构和其他负有环境保护监督管理职责的部门，对排放污染物的企业事业单位和其他生产经营者进行现场检查时，被检查者应当予以配合，不得拒绝、阻挠和拖延检查。
同案履行及禁止核对
-/
def check_e344322d1fe5_22 : Rule :=
  ⟨"县级以上地方人民政府环境保护主管部门及其委托的环境监察机构和其他负有环境保护监督管理职责的部门，对排放污染物的企业事业单位和其他生产经营者进行现场检查时，被检查者应当", "予以配合", "不得", "拒绝、阻挠和拖延检查", .mustNot⟩
theorem rule_e344322d1fe5_22 (e : Evidence) :
    review check_e344322d1fe5_22 e = .met ↔ complete check_e344322d1fe5_22 e :=
  met_iff check_e344322d1fe5_22 e
example : tests check_e344322d1fe5_22 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十五条（节选）　生态环境主管部门对涉及国家利益和公共利益的建设项目，在审查或者重新审核该建设项目的生态环境影响评价文件时，认为有必要征求有关部门、组织、专家和建设项目周围单位、个人意见的，应当举行听证会、论证会或者采取其他方式征求意见，并作为生态环境主管部门审批该项目生态环境影响评价文件的依据。
同案两步履行核对
-/
def check_138321ee86d2_25 : Rule :=
  ⟨"生态环境主管部门对涉及国家利益和公共利益的建设项目，在审查或者重新审核该建设项目的生态环境影响评价文件时，认为有必要征求有关部门、组织、专家和建设项目周围单位、个人意见的，应当", "举行听证会、论证会或者采取其他方式征求意见", "并", "作为生态环境主管部门审批该项目生态环境影响评价文件的依据", .must⟩
theorem rule_138321ee86d2_25 (e : Evidence) :
    review check_138321ee86d2_25 e = .met ↔ complete check_138321ee86d2_25 e :=
  met_iff check_138321ee86d2_25 e
example : tests check_138321ee86d2_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十七条（节选）　展会主办方或者承办方应当完整保存展会的知识产权纠纷信息与档案资料，并配合行政机关、司法机关以及公证机构、仲裁机构调取有关信息与资料。
同案两步履行核对
-/
def check_679f42f8e08b_47 : Rule :=
  ⟨"展会主办方或者承办方应当", "完整保存展会的知识产权纠纷信息与档案资料", "并", "配合行政机关、司法机关以及公证机构、仲裁机构调取有关信息与资料", .must⟩
theorem rule_679f42f8e08b_47 (e : Evidence) :
    review check_679f42f8e08b_47 e = .met ↔ complete check_679f42f8e08b_47 e :=
  met_iff check_679f42f8e08b_47 e
example : tests check_679f42f8e08b_47 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十六条（节选）　社会各界和全体公民都应当支持并积极参与科普活动，接受科普教育。
并列行动分别核对
-/
def check_25cf2ed37aa3_16 : Rule :=
  ⟨"社会各界和全体公民都应当", "支持并积极参与科普活动", "", "接受科普教育", .must⟩
theorem rule_25cf2ed37aa3_16 (e : Evidence) :
    review check_25cf2ed37aa3_16 e = .met ↔ complete check_25cf2ed37aa3_16 e :=
  met_iff check_25cf2ed37aa3_16 e
example : tests check_25cf2ed37aa3_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十二条（节选）　义务植树绿化费必须用于完成义务植树的任务，不得挪作它用。
同案履行及禁止核对
-/
def check_1da57659e7a6_42 : Rule :=
  ⟨"义务植树绿化费必须", "用于完成义务植树的任务", "不得", "挪作它用", .mustNot⟩
theorem rule_1da57659e7a6_42 (e : Evidence) :
    review check_1da57659e7a6_42 e = .met ↔ complete check_1da57659e7a6_42 e :=
  met_iff check_1da57659e7a6_42 e
example : tests check_1da57659e7a6_42 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十条（节选）　赡养人应当妥善安排老年人的住房，不得强迫老年人居住或者迁居条件低劣的房屋。
同案履行及禁止核对
-/
def check_8a406e4094cf_20 : Rule :=
  ⟨"赡养人应当", "妥善安排老年人的住房", "不得", "强迫老年人居住或者迁居条件低劣的房屋", .mustNot⟩
theorem rule_8a406e4094cf_20 (e : Evidence) :
    review check_8a406e4094cf_20 e = .met ↔ complete check_8a406e4094cf_20 e :=
  met_iff check_8a406e4094cf_20 e
example : tests check_8a406e4094cf_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第四十条（节选）　污染防治设施应当符合经批准的生态环境影响评价文件的要求，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_a693e8884dc3_40 : Rule :=
  ⟨"污染防治设施应当", "符合经批准的生态环境影响评价文件的要求", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_a693e8884dc3_40 (e : Evidence) :
    review check_a693e8884dc3_40 e = .met ↔ complete check_a693e8884dc3_40 e :=
  met_iff check_a693e8884dc3_40 e
example : tests check_a693e8884dc3_40 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第十一条（节选）　依法划拨的提供邮政普遍服务设施用地必须用于建设提供邮政普遍服务设施，不得改变土地使用性质。
同案履行及禁止核对
-/
def check_128215ca4c03_11 : Rule :=
  ⟨"依法划拨的提供邮政普遍服务设施用地必须", "用于建设提供邮政普遍服务设施", "不得", "改变土地使用性质", .mustNot⟩
theorem rule_128215ca4c03_11 (e : Evidence) :
    review check_128215ca4c03_11 e = .met ↔ complete check_128215ca4c03_11 e :=
  met_iff check_128215ca4c03_11 e
example : tests check_128215ca4c03_11 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第三十四条（节选）　水利工程管理单位和用水户，应当按规定设置水文测流断面或者量水设施，并按规范进行观测和资料整编。
同案两步履行核对
-/
def check_5cd03b01ac95_34 : Rule :=
  ⟨"水利工程管理单位和用水户，应当", "按规定设置水文测流断面或者量水设施", "并", "按规范进行观测和资料整编", .must⟩
theorem rule_5cd03b01ac95_34 (e : Evidence) :
    review check_5cd03b01ac95_34 e = .met ↔ complete check_5cd03b01ac95_34 e :=
  met_iff check_5cd03b01ac95_34 e
example : tests check_5cd03b01ac95_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第三十二条（节选）　县级以上地方人民政府食品安全监督管理部门和其他有关管理部门按照法定权限和程序履行酒类食品监督管理职责，应当加强协作，建立健全监督管理和执法信息的互通共享机制。
并列行动分别核对
-/
def check_c970b2b2d406_32 : Rule :=
  ⟨"县级以上地方人民政府食品安全监督管理部门和其他有关管理部门按照法定权限和程序履行酒类食品监督管理职责，应当", "加强协作", "", "建立健全监督管理和执法信息的互通共享机制", .must⟩
theorem rule_c970b2b2d406_32 (e : Evidence) :
    review check_c970b2b2d406_32 e = .met ↔ complete check_c970b2b2d406_32 e :=
  met_iff check_c970b2b2d406_32 e
example : tests check_c970b2b2d406_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十三条（节选）　解除集体合同，企业应当在合同解除七日前报告审查该集体合同的劳动保障部门，并提交书面说明。
同案两步履行核对
-/
def check_88b13df21348_33 : Rule :=
  ⟨"解除集体合同，企业应当", "在合同解除七日前报告审查该集体合同的劳动保障部门", "并", "提交书面说明", .must⟩
theorem rule_88b13df21348_33 (e : Evidence) :
    review check_88b13df21348_33 e = .met ↔ complete check_88b13df21348_33 e :=
  met_iff check_88b13df21348_33 e
example : tests check_88b13df21348_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十一条（节选）　利用代表性项目进行艺术创作、出版、旅游活动等，应当尊重其原真形式和文化内涵，不得歪曲、贬损、滥用和过度开发。
同案履行及禁止核对
-/
def check_250e377c926c_51 : Rule :=
  ⟨"利用代表性项目进行艺术创作、出版、旅游活动等，应当", "尊重其原真形式和文化内涵", "不得", "歪曲、贬损、滥用和过度开发", .mustNot⟩
theorem rule_250e377c926c_51 (e : Evidence) :
    review check_250e377c926c_51 e = .met ↔ complete check_250e377c926c_51 e :=
  met_iff check_250e377c926c_51 e
example : tests check_250e377c926c_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十四条（节选）　在整体保护区域内新建、改造或者修缮建（构）筑物，应当尊重该区域的传统文化和历史风貌，并与之相协调。
同案两步履行核对
-/
def check_250e377c926c_54 : Rule :=
  ⟨"在整体保护区域内新建、改造或者修缮建（构）筑物，应当", "尊重该区域的传统文化和历史风貌", "并", "与之相协调", .must⟩
theorem rule_250e377c926c_54 (e : Evidence) :
    review check_250e377c926c_54 e = .met ↔ complete check_250e377c926c_54 e :=
  met_iff check_250e377c926c_54 e
example : tests check_250e377c926c_54 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第八十四条（节选）　食品生产经营者、集中交易市场开办者、网络食品交易第三方平台提供者、食品检验机构以及提供食品贮存、运输服务的经营者等应当配合市场监督管理、农业农村等部门查阅、调取溯源信息，不得推诿拒绝。
同案履行及禁止核对
-/
def check_d040942681ff_84 : Rule :=
  ⟨"食品生产经营者、集中交易市场开办者、网络食品交易第三方平台提供者、食品检验机构以及提供食品贮存、运输服务的经营者等应当", "配合市场监督管理、农业农村等部门查阅、调取溯源信息", "不得", "推诿拒绝", .mustNot⟩
theorem rule_d040942681ff_84 (e : Evidence) :
    review check_d040942681ff_84 e = .met ↔ complete check_d040942681ff_84 e :=
  met_iff check_d040942681ff_84 e
example : tests check_d040942681ff_84 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第八十九条（节选）　县级以上地方人民政府市场监督管理部门对食品生产经营者开展首次现场监督检查，应当覆盖全部监督检查要点，并评定风险等级。
同案两步履行核对
-/
def check_d040942681ff_89 : Rule :=
  ⟨"县级以上地方人民政府市场监督管理部门对食品生产经营者开展首次现场监督检查，应当", "覆盖全部监督检查要点", "并", "评定风险等级", .must⟩
theorem rule_d040942681ff_89 (e : Evidence) :
    review check_d040942681ff_89 e = .met ↔ complete check_d040942681ff_89 e :=
  met_iff check_d040942681ff_89 e
example : tests check_d040942681ff_89 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十四条（节选）　高速公路建设应当遵循基本建设程序，执行国家和省有关工程勘察、设计、施工和监理规范以及技术标准。
并列行动分别核对
-/
def check_e5669cdbddaf_14 : Rule :=
  ⟨"高速公路建设应当", "遵循基本建设程序", "", "执行国家和省有关工程勘察、设计、施工和监理规范以及技术标准", .must⟩
theorem rule_e5669cdbddaf_14 (e : Evidence) :
    review check_e5669cdbddaf_14 e = .met ↔ complete check_e5669cdbddaf_14 e :=
  met_iff check_e5669cdbddaf_14 e
example : tests check_e5669cdbddaf_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第三十三条（节选）　东部新区应当完善金融服务，建立完善投资主体多元化、融资渠道多样化、资本管理市场化的投融资机制。
并列行动分别核对
-/
def check_422eb1c415b2_33 : Rule :=
  ⟨"东部新区应当", "完善金融服务", "", "建立完善投资主体多元化、融资渠道多样化、资本管理市场化的投融资机制", .must⟩
theorem rule_422eb1c415b2_33 (e : Evidence) :
    review check_422eb1c415b2_33 e = .met ↔ complete check_422eb1c415b2_33 e :=
  met_iff check_422eb1c415b2_33 e
example : tests check_422eb1c415b2_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

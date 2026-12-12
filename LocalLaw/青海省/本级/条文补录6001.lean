import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十条（节选）　已建成的不符合规划要求，破坏景观、污染环境、妨碍游览的建筑物、构筑物，景区管理局和青海湖景区所在地县级以上人民政府应当制定整改或者搬迁计划，并逐步实施。
同案两步履行核对
-/
def check_ca7e241896f9_20 : Rule :=
  ⟨"已建成的不符合规划要求，破坏景观、污染环境、妨碍游览的建筑物、构筑物，景区管理局和青海湖景区所在地县级以上人民政府应当", "制定整改或者搬迁计划", "并", "逐步实施", .must⟩
theorem rule_ca7e241896f9_20 (e : Evidence) :
    review check_ca7e241896f9_20 e = .met ↔ complete check_ca7e241896f9_20 e :=
  met_iff check_ca7e241896f9_20 e
example : tests check_ca7e241896f9_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十三条（节选）　对在人民调解委员会主持下达成的调解协议，一方当事人反悔而起诉到人民法院的民事案件，人民法院应当及时受理，并按照有关规定认定调解协议的性质和效力。
同案两步履行核对
-/
def check_b40bb51e2733_33 : Rule :=
  ⟨"对在人民调解委员会主持下达成的调解协议，一方当事人反悔而起诉到人民法院的民事案件，人民法院应当", "及时受理", "并", "按照有关规定认定调解协议的性质和效力", .must⟩
theorem rule_b40bb51e2733_33 (e : Evidence) :
    review check_b40bb51e2733_33 e = .met ↔ complete check_b40bb51e2733_33 e :=
  met_iff check_b40bb51e2733_33 e
example : tests check_b40bb51e2733_33 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800cc6a4233
原文节选
第十四条（节选）　协商代表出缺或者因故不能履行职责的，其所在方应当按照本条例规定及时补充，并书面通知对方。
同案两步履行核对
-/
def check_2e4dd505878b_14 : Rule :=
  ⟨"协商代表出缺或者因故不能履行职责的，其所在方应当", "按照本条例规定及时补充", "并", "书面通知对方", .must⟩
theorem rule_2e4dd505878b_14 (e : Evidence) :
    review check_2e4dd505878b_14 e = .met ↔ complete check_2e4dd505878b_14 e :=
  met_iff check_2e4dd505878b_14 e
example : tests check_2e4dd505878b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十九条（节选）　实行厂务公开应当遵守有关法律、法规，保守国家秘密和商业秘密。
并列行动分别核对
-/
def check_33061315807e_29 : Rule :=
  ⟨"实行厂务公开应当", "遵守有关法律、法规", "", "保守国家秘密和商业秘密", .must⟩
theorem rule_33061315807e_29 (e : Evidence) :
    review check_33061315807e_29 e = .met ↔ complete check_33061315807e_29 e :=
  met_iff check_33061315807e_29 e
example : tests check_33061315807e_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第四条（节选）　公共信用信息的归集、开放、使用及其管理活动，应当遵循合法、正当、必要、安全、及时的原则，保护国家秘密、商业秘密和个人隐私。
并列行动分别核对
-/
def check_5798ff94b3e4_4 : Rule :=
  ⟨"公共信用信息的归集、开放、使用及其管理活动，应当", "遵循合法、正当、必要、安全、及时的原则", "", "保护国家秘密、商业秘密和个人隐私", .must⟩
theorem rule_5798ff94b3e4_4 (e : Evidence) :
    review check_5798ff94b3e4_4 e = .met ↔ complete check_5798ff94b3e4_4 e :=
  met_iff check_5798ff94b3e4_4 e
example : tests check_5798ff94b3e4_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第十四条（节选）　凡被国家或者本省公布限期淘汰的严重污染大气环境的工艺和设备，从公布执行之日起，原使用单位必须严格按规定限期淘汰，不得转让。
同案履行及禁止核对
-/
def check_3bce4ed058a1_14 : Rule :=
  ⟨"凡被国家或者本省公布限期淘汰的严重污染大气环境的工艺和设备，从公布执行之日起，原使用单位必须", "严格按规定限期淘汰", "不得", "转让", .mustNot⟩
theorem rule_3bce4ed058a1_14 (e : Evidence) :
    review check_3bce4ed058a1_14 e = .met ↔ complete check_3bce4ed058a1_14 e :=
  met_iff check_3bce4ed058a1_14 e
example : tests check_3bce4ed058a1_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第二十条（节选）　村民小组应当接受村民委员会的指导和监督，落实村民会议、村民代表会议和村民委员会的决定。
并列行动分别核对
-/
def check_655de84c6799_20 : Rule :=
  ⟨"村民小组应当", "接受村民委员会的指导和监督", "", "落实村民会议、村民代表会议和村民委员会的决定", .must⟩
theorem rule_655de84c6799_20 (e : Evidence) :
    review check_655de84c6799_20 e = .met ↔ complete check_655de84c6799_20 e :=
  met_iff check_655de84c6799_20 e
example : tests check_655de84c6799_20 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十五条（节选）　县级以上红十字会应当建设国家通用语言版、当地通用少数民族语言版官方网站和捐赠信息发布平台，广泛宣传红十字事业基本知识及公益活动。
并列行动分别核对
-/
def check_47495c5b81e5_15 : Rule :=
  ⟨"县级以上红十字会应当", "建设国家通用语言版、当地通用少数民族语言版官方网站和捐赠信息发布平台", "", "广泛宣传红十字事业基本知识及公益活动", .must⟩
theorem rule_47495c5b81e5_15 (e : Evidence) :
    review check_47495c5b81e5_15 e = .met ↔ complete check_47495c5b81e5_15 e :=
  met_iff check_47495c5b81e5_15 e
example : tests check_47495c5b81e5_15 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第三十条（节选）　城区公共停车场（库）的设置应当纳入城市规划，并与城市建设和改造同步进行。
同案两步履行核对
-/
def check_066e86fbdc3a_30 : Rule :=
  ⟨"城区公共停车场（库）的设置应当", "纳入城市规划", "并", "与城市建设和改造同步进行", .must⟩
theorem rule_066e86fbdc3a_30 (e : Evidence) :
    review check_066e86fbdc3a_30 e = .met ↔ complete check_066e86fbdc3a_30 e :=
  met_iff check_066e86fbdc3a_30 e
example : tests check_066e86fbdc3a_30 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第十七条（节选）　持有特许猎捕证或者狩猎证的单位和个人，应当按规定进行猎捕，并接受狩猎所在地野生动物行政主管部门的监督检查。
同案两步履行核对
-/
def check_af9bf155eacf_17 : Rule :=
  ⟨"持有特许猎捕证或者狩猎证的单位和个人，应当", "按规定进行猎捕", "并", "接受狩猎所在地野生动物行政主管部门的监督检查", .must⟩
theorem rule_af9bf155eacf_17 (e : Evidence) :
    review check_af9bf155eacf_17 e = .met ↔ complete check_af9bf155eacf_17 e :=
  met_iff check_af9bf155eacf_17 e
example : tests check_af9bf155eacf_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第二十八条（节选）　旅游者应当履行法定和约定义务，遵守社会公德和旅游文明行为规范。
并列行动分别核对
-/
def check_6b7d01b36648_28 : Rule :=
  ⟨"旅游者应当", "履行法定和约定义务", "", "遵守社会公德和旅游文明行为规范", .must⟩
theorem rule_6b7d01b36648_28 (e : Evidence) :
    review check_6b7d01b36648_28 e = .met ↔ complete check_6b7d01b36648_28 e :=
  met_iff check_6b7d01b36648_28 e
example : tests check_6b7d01b36648_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第三十四条（节选）　县级以上公共图书馆应当设立盲人图书室，提供有声读物和盲文版书籍。
并列行动分别核对
-/
def check_73df013f4bfe_34 : Rule :=
  ⟨"县级以上公共图书馆应当", "设立盲人图书室", "", "提供有声读物和盲文版书籍", .must⟩
theorem rule_73df013f4bfe_34 (e : Evidence) :
    review check_73df013f4bfe_34 e = .met ↔ complete check_73df013f4bfe_34 e :=
  met_iff check_73df013f4bfe_34 e
example : tests check_73df013f4bfe_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802569143f4
原文节选
第四十条（节选）　残疾人持残疾人证在本省行政区域内乘坐公路客运车辆，应当半价收取车费，并免费携带随身必备的辅助器具。
同案两步履行核对
-/
def check_73df013f4bfe_40 : Rule :=
  ⟨"残疾人持残疾人证在本省行政区域内乘坐公路客运车辆，应当", "半价收取车费", "并", "免费携带随身必备的辅助器具", .must⟩
theorem rule_73df013f4bfe_40 (e : Evidence) :
    review check_73df013f4bfe_40 e = .met ↔ complete check_73df013f4bfe_40 e :=
  met_iff check_73df013f4bfe_40 e
example : tests check_73df013f4bfe_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第四十条（节选）　新建、扩建运输机场，机场所在地县级以上人民政府应当在主要媒体发布公告，并在拟新建、扩建机场周围地区张贴。
同案两步履行核对
-/
def check_a87929740bc3_40 : Rule :=
  ⟨"新建、扩建运输机场，机场所在地县级以上人民政府应当", "在主要媒体发布公告", "并", "在拟新建、扩建机场周围地区张贴", .must⟩
theorem rule_a87929740bc3_40 (e : Evidence) :
    review check_a87929740bc3_40 e = .met ↔ complete check_a87929740bc3_40 e :=
  met_iff check_a87929740bc3_40 e
example : tests check_a87929740bc3_40 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第十六条（节选）　气象主管机构及其所属的气象台站应当提高公众气象预报和灾害性天气警报的及时性、准确率和服务水平，并根据需要制作和发布农牧业气象预报、环境气象预报、火险气象等级预报和空气质量预报等专业气象预报。
同案两步履行核对
-/
def check_88d50fc3e043_16 : Rule :=
  ⟨"气象主管机构及其所属的气象台站应当", "提高公众气象预报和灾害性天气警报的及时性、准确率和服务水平", "并", "根据需要制作和发布农牧业气象预报、环境气象预报、火险气象等级预报和空气质量预报等专业气象预报", .must⟩
theorem rule_88d50fc3e043_16 (e : Evidence) :
    review check_88d50fc3e043_16 e = .met ↔ complete check_88d50fc3e043_16 e :=
  met_iff check_88d50fc3e043_16 e
example : tests check_88d50fc3e043_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第六十五条（节选）　业主、物业使用人对物业的使用和维护应当遵守法律、法规、管理规约及业主大会的决定，不得损害公共利益和他人合法权益。
同案履行及禁止核对
-/
def check_e5747f0801cf_65 : Rule :=
  ⟨"业主、物业使用人对物业的使用和维护应当", "遵守法律、法规、管理规约及业主大会的决定", "不得", "损害公共利益和他人合法权益", .mustNot⟩
theorem rule_e5747f0801cf_65 (e : Evidence) :
    review check_e5747f0801cf_65 e = .met ↔ complete check_e5747f0801cf_65 e :=
  met_iff check_e5747f0801cf_65 e
example : tests check_e5747f0801cf_65 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十二条（节选）　业主、物业使用人装饰装修房屋，应当遵守房屋装饰装修和房屋安全使用的规定以及管理规约，并告知物业服务企业。
同案两步履行核对
-/
def check_e5747f0801cf_72 : Rule :=
  ⟨"业主、物业使用人装饰装修房屋，应当", "遵守房屋装饰装修和房屋安全使用的规定以及管理规约", "并", "告知物业服务企业", .must⟩
theorem rule_e5747f0801cf_72 (e : Evidence) :
    review check_e5747f0801cf_72 e = .met ↔ complete check_e5747f0801cf_72 e :=
  met_iff check_e5747f0801cf_72 e
example : tests check_e5747f0801cf_72 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第二十六条（节选）　县级以上人民政府有关部门和社会科学界联合会应当利用教育、科技、文化等场馆、设施，推动社会科学普及教育基地建设。
并列行动分别核对
-/
def check_5d4de8d3b67a_26 : Rule :=
  ⟨"县级以上人民政府有关部门和社会科学界联合会应当", "利用教育、科技、文化等场馆、设施", "", "推动社会科学普及教育基地建设", .must⟩
theorem rule_5d4de8d3b67a_26 (e : Evidence) :
    review check_5d4de8d3b67a_26 e = .met ↔ complete check_5d4de8d3b67a_26 e :=
  met_iff check_5d4de8d3b67a_26 e
example : tests check_5d4de8d3b67a_26 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第十一条（节选）　人民政府编制国民经济和社会发展计划、制定科学技术发展规划、确定与实施重大建设项目，科协应当开展科学论证和决策咨询工作，提出意见和建议。
并列行动分别核对
-/
def check_9bed4676d564_11 : Rule :=
  ⟨"人民政府编制国民经济和社会发展计划、制定科学技术发展规划、确定与实施重大建设项目，科协应当", "开展科学论证和决策咨询工作", "", "提出意见和建议", .must⟩
theorem rule_9bed4676d564_11 (e : Evidence) :
    review check_9bed4676d564_11 e = .met ↔ complete check_9bed4676d564_11 e :=
  met_iff check_9bed4676d564_11 e
example : tests check_9bed4676d564_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第十五条（节选）　开展非物质文化遗产调查，应当客观真实记录非物质文化遗产的形态和传承脉络，不得编造、滥用、歪曲调查信息。
同案履行及禁止核对
-/
def check_5c83bb455641_15 : Rule :=
  ⟨"开展非物质文化遗产调查，应当", "客观真实记录非物质文化遗产的形态和传承脉络", "不得", "编造、滥用、歪曲调查信息", .mustNot⟩
theorem rule_5c83bb455641_15 (e : Evidence) :
    review check_5c83bb455641_15 e = .met ↔ complete check_5c83bb455641_15 e :=
  met_iff check_5c83bb455641_15 e
example : tests check_5c83bb455641_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第十九条（节选）　食品安全监管部门应当对召回食品的无害化处理或者销毁全过程进行现场监督，并详细记录相关情况。
同案两步履行核对
-/
def check_356f829d330f_19 : Rule :=
  ⟨"食品安全监管部门应当", "对召回食品的无害化处理或者销毁全过程进行现场监督", "并", "详细记录相关情况", .must⟩
theorem rule_356f829d330f_19 (e : Evidence) :
    review check_356f829d330f_19 e = .met ↔ complete check_356f829d330f_19 e :=
  met_iff check_356f829d330f_19 e
example : tests check_356f829d330f_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第二十五条（节选）　因规划变更或者城乡建设需要，划定的临时经营地点不再用于食品摊贩经营活动的，食品摊贩应当配合登记部门注销食品摊贩登记卡，并退出临时经营地点。
同案两步履行核对
-/
def check_356f829d330f_25 : Rule :=
  ⟨"因规划变更或者城乡建设需要，划定的临时经营地点不再用于食品摊贩经营活动的，食品摊贩应当", "配合登记部门注销食品摊贩登记卡", "并", "退出临时经营地点", .must⟩
theorem rule_356f829d330f_25 (e : Evidence) :
    review check_356f829d330f_25 e = .met ↔ complete check_356f829d330f_25 e :=
  met_iff check_356f829d330f_25 e
example : tests check_356f829d330f_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

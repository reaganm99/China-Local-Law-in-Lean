import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第二十五条（节选）　公共资源交易项目单位和公共资源交易竞得者，应当依法及时签订合同，不得另行签订背离合同实质性内容的其他协议。
同案履行及禁止核对
-/
def check_8d9ba4f5e1fb_25 : Rule :=
  ⟨"公共资源交易项目单位和公共资源交易竞得者，应当", "依法及时签订合同", "不得", "另行签订背离合同实质性内容的其他协议", .mustNot⟩
theorem rule_8d9ba4f5e1fb_25 (e : Evidence) :
    review check_8d9ba4f5e1fb_25 e = .met ↔ complete check_8d9ba4f5e1fb_25 e :=
  met_iff check_8d9ba4f5e1fb_25 e
example : tests check_8d9ba4f5e1fb_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十八条（节选）　提供外送服务的餐饮经营者，应当按照消费者的订单和食品安全的要求送餐，并使用环保、可降解包装。
同案两步履行核对
-/
def check_19c55b744c7d_18 : Rule :=
  ⟨"提供外送服务的餐饮经营者，应当", "按照消费者的订单和食品安全的要求送餐", "并", "使用环保、可降解包装", .must⟩
theorem rule_19c55b744c7d_18 (e : Evidence) :
    review check_19c55b744c7d_18 e = .met ↔ complete check_19c55b744c7d_18 e :=
  met_iff check_19c55b744c7d_18 e
example : tests check_19c55b744c7d_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十九条（节选）　城市更新范围内，无用地手续的建设用地，以及无审批手续、审批手续不全或者现状与原审批不符的建筑，县（市）区人民政府应当组织有关部门进行调查、认定，并依法予以处理。
同案两步履行核对
-/
def check_efbf6f3cbffc_39 : Rule :=
  ⟨"城市更新范围内，无用地手续的建设用地，以及无审批手续、审批手续不全或者现状与原审批不符的建筑，县（市）区人民政府应当", "组织有关部门进行调查、认定", "并", "依法予以处理", .must⟩
theorem rule_efbf6f3cbffc_39 (e : Evidence) :
    review check_efbf6f3cbffc_39 e = .met ↔ complete check_efbf6f3cbffc_39 e :=
  met_iff check_efbf6f3cbffc_39 e
example : tests check_efbf6f3cbffc_39 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第八条（节选）　城市轨道交通规划应当纳入城市国土空间规划，并与生态环境保护规划等其他规划相互协调。
同案两步履行核对
-/
def check_e1d4b77b5a38_8 : Rule :=
  ⟨"城市轨道交通规划应当", "纳入城市国土空间规划", "并", "与生态环境保护规划等其他规划相互协调", .must⟩
theorem rule_e1d4b77b5a38_8 (e : Evidence) :
    review check_e1d4b77b5a38_8 e = .met ↔ complete check_e1d4b77b5a38_8 e :=
  met_iff check_e1d4b77b5a38_8 e
example : tests check_e1d4b77b5a38_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第十八条（节选）　村庄集镇建设、农村基础设施和公益事业及其他建设项目，应当在土地利用总体规划确定的建设用地范围内进行，不得占用基本农田。
同案履行及禁止核对
-/
def check_3f953737490f_18 : Rule :=
  ⟨"村庄集镇建设、农村基础设施和公益事业及其他建设项目，应当", "在土地利用总体规划确定的建设用地范围内进行", "不得", "占用基本农田", .mustNot⟩
theorem rule_3f953737490f_18 (e : Evidence) :
    review check_3f953737490f_18 e = .met ↔ complete check_3f953737490f_18 e :=
  met_iff check_3f953737490f_18 e
example : tests check_3f953737490f_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第二十四条（节选）　机动车车主应当保证排气净化装置的正常使用，不得擅自拆除、闲置。
同案履行及禁止核对
-/
def check_efcd18cdaea5_24 : Rule :=
  ⟨"机动车车主应当", "保证排气净化装置的正常使用", "不得", "擅自拆除、闲置", .mustNot⟩
theorem rule_efcd18cdaea5_24 (e : Evidence) :
    review check_efcd18cdaea5_24 e = .met ↔ complete check_efcd18cdaea5_24 e :=
  met_iff check_efcd18cdaea5_24 e
example : tests check_efcd18cdaea5_24 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十五条（节选）　工会劳动法律监督员依法履行职责，用人单位应当予以配合，不得拒绝、妨碍、阻挠。
同案履行及禁止核对
-/
def check_d12ec12d1618_15 : Rule :=
  ⟨"工会劳动法律监督员依法履行职责，用人单位应当", "予以配合", "不得", "拒绝、妨碍、阻挠", .mustNot⟩
theorem rule_d12ec12d1618_15 (e : Evidence) :
    review check_d12ec12d1618_15 e = .met ↔ complete check_d12ec12d1618_15 e :=
  met_iff check_d12ec12d1618_15 e
example : tests check_d12ec12d1618_15 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127deee671dc0
原文节选
第十六条（节选）　工会劳动法律监督员在规定时间内依法履行职责，所在单位应当保证其工资、职务、职级等待遇不受影响，不得随意调整其工作岗位、解除其劳动合同。
同案履行及禁止核对
-/
def check_d12ec12d1618_16 : Rule :=
  ⟨"工会劳动法律监督员在规定时间内依法履行职责，所在单位应当", "保证其工资、职务、职级等待遇不受影响", "不得", "随意调整其工作岗位、解除其劳动合同", .mustNot⟩
theorem rule_d12ec12d1618_16 (e : Evidence) :
    review check_d12ec12d1618_16 e = .met ↔ complete check_d12ec12d1618_16 e :=
  met_iff check_d12ec12d1618_16 e
example : tests check_d12ec12d1618_16 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第十七条（节选）　主要道路两侧的建筑物，应当选用透景、半透景的围墙、栅栏或者花坛、草坪等作为分界，不得新建实体围墙。
同案履行及禁止核对
-/
def check_de04d8fbddfd_17 : Rule :=
  ⟨"主要道路两侧的建筑物，应当", "选用透景、半透景的围墙、栅栏或者花坛、草坪等作为分界", "不得", "新建实体围墙", .mustNot⟩
theorem rule_de04d8fbddfd_17 (e : Evidence) :
    review check_de04d8fbddfd_17 e = .met ↔ complete check_de04d8fbddfd_17 e :=
  met_iff check_de04d8fbddfd_17 e
example : tests check_de04d8fbddfd_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十九条（节选）　转任的公务员应当服从转任决定，按时办理工作交接手续并报到。
并列行动分别核对
-/
def check_0f53aeecd945_19 : Rule :=
  ⟨"转任的公务员应当", "服从转任决定", "", "按时办理工作交接手续并报到", .must⟩
theorem rule_0f53aeecd945_19 (e : Evidence) :
    review check_0f53aeecd945_19 e = .met ↔ complete check_0f53aeecd945_19 e :=
  met_iff check_0f53aeecd945_19 e
example : tests check_0f53aeecd945_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第十条（节选）　编制或者修订其他专业规划应当统筹考虑原有河道的保护和新河道的建设，并明确河道岸线利用的具体控制指标。
同案两步履行核对
-/
def check_537a7c9d3a5a_10 : Rule :=
  ⟨"编制或者修订其他专业规划应当", "统筹考虑原有河道的保护和新河道的建设", "并", "明确河道岸线利用的具体控制指标", .must⟩
theorem rule_537a7c9d3a5a_10 (e : Evidence) :
    review check_537a7c9d3a5a_10 e = .met ↔ complete check_537a7c9d3a5a_10 e :=
  met_iff check_537a7c9d3a5a_10 e
example : tests check_537a7c9d3a5a_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第三十四条（节选）　约谈人应当督促被约谈人落实整改措施和整改要求，并向社会公开整改情况。
同案两步履行核对
-/
def check_537a7c9d3a5a_34 : Rule :=
  ⟨"约谈人应当", "督促被约谈人落实整改措施和整改要求", "并", "向社会公开整改情况", .must⟩
theorem rule_537a7c9d3a5a_34 (e : Evidence) :
    review check_537a7c9d3a5a_34 e = .met ↔ complete check_537a7c9d3a5a_34 e :=
  met_iff check_537a7c9d3a5a_34 e
example : tests check_537a7c9d3a5a_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第四条（节选）　科普是全社会的共同责任，社会各界应当组织、参加、支持科普活动，引导社会力量按照市场运行机制兴办科普事业。
并列行动分别核对
-/
def check_b98b59b26b32_4 : Rule :=
  ⟨"科普是全社会的共同责任，社会各界应当", "组织、参加、支持科普活动", "", "引导社会力量按照市场运行机制兴办科普事业", .must⟩
theorem rule_b98b59b26b32_4 (e : Evidence) :
    review check_b98b59b26b32_4 e = .met ↔ complete check_b98b59b26b32_4 e :=
  met_iff check_b98b59b26b32_4 e
example : tests check_b98b59b26b32_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十条（节选）　公园、景区、影剧院、体育馆、机场、火车站、公交站点、客运码头、公路长途客运站、城市轨道交通站点等公共场所的经营管理单位，应当因地制宜开展科普活动，并重点围绕自然灾害防御、消防安全、节能环保、公共卫生、现场急救等方面开展科普活动。
同案两步履行核对
-/
def check_b98b59b26b32_10 : Rule :=
  ⟨"公园、景区、影剧院、体育馆、机场、火车站、公交站点、客运码头、公路长途客运站、城市轨道交通站点等公共场所的经营管理单位，应当", "因地制宜开展科普活动", "并", "重点围绕自然灾害防御、消防安全、节能环保、公共卫生、现场急救等方面开展科普活动", .must⟩
theorem rule_b98b59b26b32_10 (e : Evidence) :
    review check_b98b59b26b32_10 e = .met ↔ complete check_b98b59b26b32_10 e :=
  met_iff check_b98b59b26b32_10 e
example : tests check_b98b59b26b32_10 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十九条（节选）　市、县（区）人大常委会每年第三季度听取和审议本级人民政府关于上半年预算执行情况的报告，人民政府应当在人大常委会会议举行15日前提交上半年预算执行情况的报告，同时根据本条例第十八条的有关内容作出书面说明。
同案两步履行核对
-/
def check_b0a200cd1d0b_19 : Rule :=
  ⟨"市、县（区）人大常委会每年第三季度听取和审议本级人民政府关于上半年预算执行情况的报告，人民政府应当", "在人大常委会会议举行15日前提交上半年预算执行情况的报告", "同时", "根据本条例第十八条的有关内容作出书面说明", .must⟩
theorem rule_b0a200cd1d0b_19 (e : Evidence) :
    review check_b0a200cd1d0b_19 e = .met ↔ complete check_b0a200cd1d0b_19 e :=
  met_iff check_b0a200cd1d0b_19 e
example : tests check_b0a200cd1d0b_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

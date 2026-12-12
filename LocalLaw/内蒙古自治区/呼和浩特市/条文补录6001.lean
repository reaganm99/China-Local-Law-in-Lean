import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《呼和浩特市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d7268401887
原文节选
第十三条（节选）　承担供水工程及设施勘察、设计、施工、监理的单位，应当具有相应资质，并采用先进的工艺、技术和符合国家、行业和地方标准的设备、建筑材料。
同案两步履行核对
-/
def check_b3d531296679_13 : Rule :=
  ⟨"承担供水工程及设施勘察、设计、施工、监理的单位，应当", "具有相应资质", "并", "采用先进的工艺、技术和符合国家、行业和地方标准的设备、建筑材料", .must⟩
theorem rule_b3d531296679_13 (e : Evidence) :
    review check_b3d531296679_13 e = .met ↔ complete check_b3d531296679_13 e :=
  met_iff check_b3d531296679_13 e
example : tests check_b3d531296679_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第十九条（节选）　运营证和驾驶员客运服务资格证应当按规定使用，不得涂改、出租、出借或者转让。
同案履行及禁止核对
-/
def check_207b63113ee8_19 : Rule :=
  ⟨"运营证和驾驶员客运服务资格证应当", "按规定使用", "不得", "涂改、出租、出借或者转让", .mustNot⟩
theorem rule_207b63113ee8_19 (e : Evidence) :
    review check_207b63113ee8_19 e = .met ↔ complete check_207b63113ee8_19 e :=
  met_iff check_207b63113ee8_19 e
example : tests check_207b63113ee8_19 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128864b913dea
原文节选
第十一条（节选）　各开发区、住宅小区内的道路设施规划、建设应当与外部道路设施规划、建设衔接配套，并符合城市道路设施专业规划要求。
同案两步履行核对
-/
def check_096d2dc21377_11 : Rule :=
  ⟨"各开发区、住宅小区内的道路设施规划、建设应当", "与外部道路设施规划、建设衔接配套", "并", "符合城市道路设施专业规划要求", .must⟩
theorem rule_096d2dc21377_11 (e : Evidence) :
    review check_096d2dc21377_11 e = .met ↔ complete check_096d2dc21377_11 e :=
  met_iff check_096d2dc21377_11 e
example : tests check_096d2dc21377_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十九条（节选）　工会应当做好职工董事、职工监事的推荐、选举、培训等工作，支持职工董事、职工监事依法履行职责。
并列行动分别核对
-/
def check_267bdf562330_19 : Rule :=
  ⟨"工会应当", "做好职工董事、职工监事的推荐、选举、培训等工作", "", "支持职工董事、职工监事依法履行职责", .must⟩
theorem rule_267bdf562330_19 (e : Evidence) :
    review check_267bdf562330_19 e = .met ↔ complete check_267bdf562330_19 e :=
  met_iff check_267bdf562330_19 e
example : tests check_267bdf562330_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市村庄集镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891e7304888
原文节选
第十九条（节选）　乡（镇）人民政府因实施规划作出的拆除建筑物、构筑物和其他设施的决定，任何单位和个人必须服从，并按有关规定进行补偿和安置。
同案两步履行核对
-/
def check_5da3b8f500b4_19 : Rule :=
  ⟨"乡（镇）人民政府因实施规划作出的拆除建筑物、构筑物和其他设施的决定，任何单位和个人必须", "服从", "并", "按有关规定进行补偿和安置", .must⟩
theorem rule_5da3b8f500b4_19 (e : Evidence) :
    review check_5da3b8f500b4_19 e = .met ↔ complete check_5da3b8f500b4_19 e :=
  met_iff check_5da3b8f500b4_19 e
example : tests check_5da3b8f500b4_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位应当按照不低于千分之十五的比例安排残疾人就业，并为其选择适当的工种和岗位。
同案两步履行核对
-/
def check_b0f34160bb11_16 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位、民办非企业单位应当", "按照不低于千分之十五的比例安排残疾人就业", "并", "为其选择适当的工种和岗位", .must⟩
theorem rule_b0f34160bb11_16 (e : Evidence) :
    review check_b0f34160bb11_16 e = .met ↔ complete check_b0f34160bb11_16 e :=
  met_iff check_b0f34160bb11_16 e
example : tests check_b0f34160bb11_16 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第二十二条（节选）　市和旗县区残疾人联合会和盲人按摩指导中心应当对从事保健按摩的盲人按摩人员给予资金扶持，并将扶持经费纳入残疾人就业保障金的使用计划。
同案两步履行核对
-/
def check_b0f34160bb11_22 : Rule :=
  ⟨"市和旗县区残疾人联合会和盲人按摩指导中心应当", "对从事保健按摩的盲人按摩人员给予资金扶持", "并", "将扶持经费纳入残疾人就业保障金的使用计划", .must⟩
theorem rule_b0f34160bb11_22 (e : Evidence) :
    review check_b0f34160bb11_22 e = .met ↔ complete check_b0f34160bb11_22 e :=
  met_iff check_b0f34160bb11_22 e
example : tests check_b0f34160bb11_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当开展殡葬改革、移风易俗、生命文化等宣传教育，引导公民树立厚养薄葬、文明节俭、生态环保的殡葬理念。
并列行动分别核对
-/
def check_8804e5c6d0ff_8 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当", "开展殡葬改革、移风易俗、生命文化等宣传教育", "", "引导公民树立厚养薄葬、文明节俭、生态环保的殡葬理念", .must⟩
theorem rule_8804e5c6d0ff_8 (e : Evidence) :
    review check_8804e5c6d0ff_8 e = .met ↔ complete check_8804e5c6d0ff_8 e :=
  met_iff check_8804e5c6d0ff_8 e
example : tests check_8804e5c6d0ff_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第二十八条（节选）　对殡葬服务机构销售的骨灰盒、寿衣、花圈等殡葬用品，应当积极引入竞争机制，不得实施垄断经营。
同案履行及禁止核对
-/
def check_8804e5c6d0ff_28 : Rule :=
  ⟨"对殡葬服务机构销售的骨灰盒、寿衣、花圈等殡葬用品，应当", "积极引入竞争机制", "不得", "实施垄断经营", .mustNot⟩
theorem rule_8804e5c6d0ff_28 (e : Evidence) :
    review check_8804e5c6d0ff_28 e = .met ↔ complete check_8804e5c6d0ff_28 e :=
  met_iff check_8804e5c6d0ff_28 e
example : tests check_8804e5c6d0ff_28 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十三条（节选）　燃气工程设计前应当对用气场所进行勘察，不得为不符合用气条件的场所设计供气设施。
同案履行及禁止核对
-/
def check_88d370355f8e_13 : Rule :=
  ⟨"燃气工程设计前应当", "对用气场所进行勘察", "不得", "为不符合用气条件的场所设计供气设施", .mustNot⟩
theorem rule_88d370355f8e_13 (e : Evidence) :
    review check_88d370355f8e_13 e = .met ↔ complete check_88d370355f8e_13 e :=
  met_iff check_88d370355f8e_13 e
example : tests check_88d370355f8e_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第九条（节选）　社会治理应当尊重人民群众的主体地位，保障公众知情权、参与权、表达权、监督权。
并列行动分别核对
-/
def check_926fa9078f70_9 : Rule :=
  ⟨"社会治理应当", "尊重人民群众的主体地位", "", "保障公众知情权、参与权、表达权、监督权", .must⟩
theorem rule_926fa9078f70_9 (e : Evidence) :
    review check_926fa9078f70_9 e = .met ↔ complete check_926fa9078f70_9 e :=
  met_iff check_926fa9078f70_9 e
example : tests check_926fa9078f70_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ffee76185
原文节选
第二十三条（节选）　本市全社会科学技术研究开发经费应当占地区生产总值的百分之二以上，并逐年提高。
同案两步履行核对
-/
def check_adc4bb2b4d44_23 : Rule :=
  ⟨"本市全社会科学技术研究开发经费应当", "占地区生产总值的百分之二以上", "并", "逐年提高", .must⟩
theorem rule_adc4bb2b4d44_23 (e : Evidence) :
    review check_adc4bb2b4d44_23 e = .met ↔ complete check_adc4bb2b4d44_23 e :=
  met_iff check_adc4bb2b4d44_23 e
example : tests check_adc4bb2b4d44_23 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2d716f8d186f
原文节选
第二十一条（节选）　饮料和饮用水生产企业生产后的尾水应当回收利用，不得直接排放。
同案履行及禁止核对
-/
def check_f1a076bad943_21 : Rule :=
  ⟨"饮料和饮用水生产企业生产后的尾水应当", "回收利用", "不得", "直接排放", .mustNot⟩
theorem rule_f1a076bad943_21 (e : Evidence) :
    review check_f1a076bad943_21 e = .met ↔ complete check_f1a076bad943_21 e :=
  met_iff check_f1a076bad943_21 e
example : tests check_f1a076bad943_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第十七条（节选）　街道办事处应当落实国家和自治区、市有关就业促进的政策和措施，开展就业创业政策宣传、辖区劳动力资源信息采集、就业失业登记、职业培训意向收集、就业困难人员就业援助等公共就业服务。
并列行动分别核对
-/
def check_f0d140b1bfe4_17 : Rule :=
  ⟨"街道办事处应当", "落实国家和自治区、市有关就业促进的政策和措施", "", "开展就业创业政策宣传、辖区劳动力资源信息采集、就业失业登记、职业培训意向收集、就业困难人员就业援助等公共就业服务", .must⟩
theorem rule_f0d140b1bfe4_17 (e : Evidence) :
    review check_f0d140b1bfe4_17 e = .met ↔ complete check_f0d140b1bfe4_17 e :=
  met_iff check_f0d140b1bfe4_17 e
example : tests check_f0d140b1bfe4_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

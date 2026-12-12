import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《大连市促进科技中介服务发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b2530847f1ad3
原文节选
第七条（节选）　从事科技中介服务的单位和个人，应当进行执业登记，并到市科技行政部门备案。
同案两步履行核对
-/
def check_48f4f5e7cbf3_7 : Rule :=
  ⟨"从事科技中介服务的单位和个人，应当", "进行执业登记", "并", "到市科技行政部门备案", .must⟩
theorem rule_48f4f5e7cbf3_7 (e : Evidence) :
    review check_48f4f5e7cbf3_7 e = .met ↔ complete check_48f4f5e7cbf3_7 e :=
  met_iff check_48f4f5e7cbf3_7 e
example : tests check_48f4f5e7cbf3_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第六条（节选）　经依法批准并公布的国土空间规划是各类开发、保护、利用等活动的基本依据，任何单位和个人都应当遵守，并服从规划管理。
同案两步履行核对
-/
def check_a10de80f26eb_6 : Rule :=
  ⟨"经依法批准并公布的国土空间规划是各类开发、保护、利用等活动的基本依据，任何单位和个人都应当", "遵守", "并", "服从规划管理", .must⟩
theorem rule_a10de80f26eb_6 (e : Evidence) :
    review check_a10de80f26eb_6 e = .met ↔ complete check_a10de80f26eb_6 e :=
  met_iff check_a10de80f26eb_6 e
example : tests check_a10de80f26eb_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市城市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec01821a8a24957e31
原文节选
第八条（节选）　住宅小区的开发建设单位，应当按照市商业网点规划以及国家、省商业分类、分级标准配套建设商业网点，并接受商品流通管理部门的监督。
同案两步履行核对
-/
def check_fbce7f0e6a3a_8 : Rule :=
  ⟨"住宅小区的开发建设单位，应当", "按照市商业网点规划以及国家、省商业分类、分级标准配套建设商业网点", "并", "接受商品流通管理部门的监督", .must⟩
theorem rule_fbce7f0e6a3a_8 (e : Evidence) :
    review check_fbce7f0e6a3a_8 e = .met ↔ complete check_fbce7f0e6a3a_8 e :=
  met_iff check_fbce7f0e6a3a_8 e
example : tests check_fbce7f0e6a3a_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文节选
第二十四条（节选）　单位垃圾的储存、投放设施和工具应当密闭化，并与城市垃圾收集、运输模式相适应。
同案两步履行核对
-/
def check_48e1b85af5a7_24 : Rule :=
  ⟨"单位垃圾的储存、投放设施和工具应当", "密闭化", "并", "与城市垃圾收集、运输模式相适应", .must⟩
theorem rule_48e1b85af5a7_24 (e : Evidence) :
    review check_48e1b85af5a7_24 e = .met ↔ complete check_48e1b85af5a7_24 e :=
  met_iff check_48e1b85af5a7_24 e
example : tests check_48e1b85af5a7_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文节选
第九条（节选）　市、区（市）县人民政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、人力资源政策等方面，应当依法平等对待外商投资企业和内资企业，不得制定或者实施对外商投资企业的歧视性政策措施。
同案履行及禁止核对
-/
def check_f976b1814a85_9 : Rule :=
  ⟨"市、区（市）县人民政府及其有关部门在政府资金安排、土地供应、税费减免、资质许可、标准制定、项目申报、人力资源政策等方面，应当", "依法平等对待外商投资企业和内资企业", "不得", "制定或者实施对外商投资企业的歧视性政策措施", .mustNot⟩
theorem rule_f976b1814a85_9 (e : Evidence) :
    review check_f976b1814a85_9 e = .met ↔ complete check_f976b1814a85_9 e :=
  met_iff check_f976b1814a85_9 e
example : tests check_f976b1814a85_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第二十九条（节选）　生产经营单位发包生产经营设施设备维修、维护项目，应当对承包单位的维修、维护活动进行监督，不得发包给不具备安全生产条件或者相应资质的单位或者个人。
同案履行及禁止核对
-/
def check_a35407d43299_29 : Rule :=
  ⟨"生产经营单位发包生产经营设施设备维修、维护项目，应当", "对承包单位的维修、维护活动进行监督", "不得", "发包给不具备安全生产条件或者相应资质的单位或者个人", .mustNot⟩
theorem rule_a35407d43299_29 (e : Evidence) :
    review check_a35407d43299_29 e = .met ↔ complete check_a35407d43299_29 e :=
  met_iff check_a35407d43299_29 e
example : tests check_a35407d43299_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文节选
第三十四条（节选）　广播、电视、报刊、网站等媒体应当开展对志愿服务活动的公益性宣传，推广志愿服务理念。
并列行动分别核对
-/
def check_674908747713_34 : Rule :=
  ⟨"广播、电视、报刊、网站等媒体应当", "开展对志愿服务活动的公益性宣传", "", "推广志愿服务理念", .must⟩
theorem rule_674908747713_34 (e : Evidence) :
    review check_674908747713_34 e = .met ↔ complete check_674908747713_34 e :=
  met_iff check_674908747713_34 e
example : tests check_674908747713_34 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b481fa8b115e
原文节选
第二十三条（节选）　滨海湿地的开发利用活动应当符合本市湿地保护、海洋环境保护、海岸带保护与利用等相关规划，不得超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏野生动植物生存环境。
同案履行及禁止核对
-/
def check_417873be954a_23 : Rule :=
  ⟨"滨海湿地的开发利用活动应当", "符合本市湿地保护、海洋环境保护、海岸带保护与利用等相关规划", "不得", "超出滨海湿地承载能力、改变滨海湿地生态系统基本功能或者破坏野生动植物生存环境", .mustNot⟩
theorem rule_417873be954a_23 (e : Evidence) :
    review check_417873be954a_23 e = .met ↔ complete check_417873be954a_23 e :=
  met_iff check_417873be954a_23 e
example : tests check_417873be954a_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第三十五条（节选）　在轨道交通车厢、车辆段和车站范围内设置广告、商业店铺或者敷设管线，应当符合相关规定，不得影响轨道交通运营。
同案履行及禁止核对
-/
def check_146540e08c10_35 : Rule :=
  ⟨"在轨道交通车厢、车辆段和车站范围内设置广告、商业店铺或者敷设管线，应当", "符合相关规定", "不得", "影响轨道交通运营", .mustNot⟩
theorem rule_146540e08c10_35 (e : Evidence) :
    review check_146540e08c10_35 e = .met ↔ complete check_146540e08c10_35 e :=
  met_iff check_146540e08c10_35 e
example : tests check_146540e08c10_35 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文节选
第十八条（节选）　机关、企事业单位、住宅小区物业服务单位等应当为邮政企业投递提供便利，不得收取任何费用。
同案履行及禁止核对
-/
def check_282d85aeb833_18 : Rule :=
  ⟨"机关、企事业单位、住宅小区物业服务单位等应当", "为邮政企业投递提供便利", "不得", "收取任何费用", .mustNot⟩
theorem rule_282d85aeb833_18 (e : Evidence) :
    review check_282d85aeb833_18 e = .met ↔ complete check_282d85aeb833_18 e :=
  met_iff check_282d85aeb833_18 e
example : tests check_282d85aeb833_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第十八条（节选）　风景名胜区主管部门或者管理机构应当建立健全安全管理制度，制定突发事件应急预案；
并列行动分别核对
-/
def check_5dda7c4c56ac_18 : Rule :=
  ⟨"风景名胜区主管部门或者管理机构应当", "建立健全安全管理制度", "", "制定突发事件应急预案", .must⟩
theorem rule_5dda7c4c56ac_18 (e : Evidence) :
    review check_5dda7c4c56ac_18 e = .met ↔ complete check_5dda7c4c56ac_18 e :=
  met_iff check_5dda7c4c56ac_18 e
example : tests check_5dda7c4c56ac_18 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十八条（节选）　进行污染危害性货物装卸作业的码头、装卸站，应当具有相应安全装卸和污染物处理能力，并经有关机构公布。
同案两步履行核对
-/
def check_073d63c669fb_28 : Rule :=
  ⟨"进行污染危害性货物装卸作业的码头、装卸站，应当", "具有相应安全装卸和污染物处理能力", "并", "经有关机构公布", .must⟩
theorem rule_073d63c669fb_28 (e : Evidence) :
    review check_073d63c669fb_28 e = .met ↔ complete check_073d63c669fb_28 e :=
  met_iff check_073d63c669fb_28 e
example : tests check_073d63c669fb_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文节选
第二十九条（节选）　在港区内对堆存的货物实施卫生除害处理，应当在港口主管部门批准的专用场所实施，并在处理的二十四小时前向港口主管部门报告被处理货物的名称、数量和处理的原因、时间、地点、措施以及应急预案等事项。
同案两步履行核对
-/
def check_073d63c669fb_29 : Rule :=
  ⟨"在港区内对堆存的货物实施卫生除害处理，应当", "在港口主管部门批准的专用场所实施", "并", "在处理的二十四小时前向港口主管部门报告被处理货物的名称、数量和处理的原因、时间、地点、措施以及应急预案等事项", .must⟩
theorem rule_073d63c669fb_29 (e : Evidence) :
    review check_073d63c669fb_29 e = .met ↔ complete check_073d63c669fb_29 e :=
  met_iff check_073d63c669fb_29 e
example : tests check_073d63c669fb_29 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广东省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409eae6305139
原文节选
第五条（节选）　人大街道工委根据常务委员会的交办，做好下列工作：（一）组织听取街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构的专项工作报告；（二）组织听取街道办事处预算草案编制以及预算执行情况的报告，对街道预算进行监督；（三）组织对法律、法规在街道辖区内的实施情况开展执法检查；（四）组织对街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构的工作进行评议；（五）组织对街道落实民生实事等工作情况开展监督；（六）承担街道辖区内不设区的市、市辖区人民代表大会代表的选举、罢免、补选等有关工作；（七）围绕街道辖区内事关改革发展稳定全局的重大问题、人民群众普遍关注的热点难点问题，以及列入常务委员会会议审议的议题，开展调查研究，向常务委员会提出意见和建议；（八）其他有关工作。
按项核对列明工作
-/
def check_7fc7232fd51f_5 : Rule :=
  ⟨"人大街道工委根据常务委员会的交办，做好下列工作：", .task, ["组织听取街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构的专项工作报告", "组织听取街道办事处预算草案编制以及预算执行情况的报告，对街道预算进行监督", "组织对法律、法规在街道辖区内的实施情况开展执法检查", "组织对街道办事处和不设区的市、市辖区其他国家机关派驻街道工作机构的工作进行评议", "组织对街道落实民生实事等工作情况开展监督", "承担街道辖区内不设区的市、市辖区人民代表大会代表的选举、罢免、补选等有关工作", "围绕街道辖区内事关改革发展稳定全局的重大问题、人民群众普遍关注的热点难点问题，以及列入常务委员会会议审议的议题，开展调查研究，向常务委员会提出意见和建议", "其他有关工作"]⟩
theorem rule_7fc7232fd51f_5 (i : Nat) (e : Evidence) :
    review check_7fc7232fd51f_5 i e = positive check_7fc7232fd51f_5.mode ↔
    e.scope check_7fc7232fd51f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fc7232fd51f_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7fc7232fd51f_5 i e
example : tests check_7fc7232fd51f_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第十四条（节选）　专业技术人员可以通过下列方式接受继续教育：（一）参加培训班、研修班或者进修班；（二）到教学、科研、生产单位进行相关的继续教育实践活动；（三）参加学术会议、学术讲座、学术访问；（四）接受远程教育；（五）其他符合规定的继续教育方式。
按项核对可选方式
-/
def check_b2edb1bc5388_14 : Rule :=
  ⟨"专业技术人员可以通过下列方式接受继续教育：", .option, ["参加培训班、研修班或者进修班", "到教学、科研、生产单位进行相关的继续教育实践活动", "参加学术会议、学术讲座、学术访问", "接受远程教育", "其他符合规定的继续教育方式"]⟩
theorem rule_b2edb1bc5388_14 (i : Nat) (e : Evidence) :
    review check_b2edb1bc5388_14 i e = positive check_b2edb1bc5388_14.mode ↔
    e.scope check_b2edb1bc5388_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2edb1bc5388_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2edb1bc5388_14 i e
example : tests check_b2edb1bc5388_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十条（节选）　常务委员会召开全体会议，定期听取下列报告：（一）关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告；（二）审计工作报告、审计查出突出问题整改情况的报告；（三）省人民政府关于年度环境状况和环境保护目标完成情况的报告；（四）省人民政府关于国有资产管理情况的报告；（五）省人民政府关于地方政府债务管理情况的报告；（六）常务委员会执法检查组提出的执法检查报告；（七）常务委员会专题调研组提出的专题调研报告；（八）专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告；（九）常务委员会选举联络人事任免工作委员会关于省人民代表大会会议代表建议、批评和意见办理情况的报告；（十）常务委员会法制工作委员会关于备案审查工作情况的报告；（十一）其他报告。
按项核对审议与决定事项
-/
def check_b244498400a5_30 : Rule :=
  ⟨"常务委员会召开全体会议，定期听取下列报告：", .agenda, ["关于国民经济和社会发展计划、预算执行情况的报告，关于国民经济和社会发展五年规划纲要实施情况的中期评估报告", "审计工作报告、审计查出突出问题整改情况的报告", "省人民政府关于年度环境状况和环境保护目标完成情况的报告", "省人民政府关于国有资产管理情况的报告", "省人民政府关于地方政府债务管理情况的报告", "常务委员会执法检查组提出的执法检查报告", "常务委员会专题调研组提出的专题调研报告", "专门委员会关于省人民代表大会会议主席团交付审议的代表提出的议案审议结果的报告", "常务委员会选举联络人事任免工作委员会关于省人民代表大会会议代表建议、批评和意见办理情况的报告", "常务委员会法制工作委员会关于备案审查工作情况的报告", "其他报告"]⟩
theorem rule_b244498400a5_30 (i : Nat) (e : Evidence) :
    review check_b244498400a5_30 i e = positive check_b244498400a5_30.mode ↔
    e.scope check_b244498400a5_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b244498400a5_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b244498400a5_30 i e
example : tests check_b244498400a5_30 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第七条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出会议主席团和秘书长名单草案；（三）决定列席会议人员；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_716516e12e56_7 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出会议主席团和秘书长名单草案", "决定列席会议人员", "会议的其他准备事项"]⟩
theorem rule_716516e12e56_7 (i : Nat) (e : Evidence) :
    review check_716516e12e56_7 i e = positive check_716516e12e56_7.mode ↔
    e.scope check_716516e12e56_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_716516e12e56_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_716516e12e56_7 i e
example : tests check_716516e12e56_7 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十二条（节选）　主席团第一次会议决定下列事项：（一）副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_716516e12e56_12 : Rule :=
  ⟨"主席团第一次会议决定下列事项：", .agenda, ["副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_716516e12e56_12 (i : Nat) (e : Evidence) :
    review check_716516e12e56_12 i e = positive check_716516e12e56_12.mode ↔
    e.scope check_716516e12e56_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_716516e12e56_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_716516e12e56_12 i e
example : tests check_716516e12e56_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第十条（节选）　工资集体协商应当综合参考下列因素：（一）本企业劳动生产率和经济效益；（二）本企业上年度职工工资总额和职工平均工资水平；（三）当地人力资源社会保障行政部门发布的企业工资指导线、劳动力市场工资指导价位；（四）当地人民政府统计机构发布的本地区城镇居民消费价格指数；（五）当地最低工资标准和当地人民政府有关部门发布的地区、行业的职工工资平均增长率；（六）其他与工资集体协商有关的情况。
按项核对办理要求
-/
def check_bc12a371715c_10 : Rule :=
  ⟨"工资集体协商应当综合参考下列因素：", .duty, ["本企业劳动生产率和经济效益", "本企业上年度职工工资总额和职工平均工资水平", "当地人力资源社会保障行政部门发布的企业工资指导线、劳动力市场工资指导价位", "当地人民政府统计机构发布的本地区城镇居民消费价格指数", "当地最低工资标准和当地人民政府有关部门发布的地区、行业的职工工资平均增长率", "其他与工资集体协商有关的情况"]⟩
theorem rule_bc12a371715c_10 (i : Nat) (e : Evidence) :
    review check_bc12a371715c_10 i e = positive check_bc12a371715c_10.mode ↔
    e.scope check_bc12a371715c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc12a371715c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc12a371715c_10 i e
example : tests check_bc12a371715c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e825371e5
原文节选
第十九条（节选）　禁止下列危害变电站、开关站、换流站、串补站等变电设施及其辅助设施的行为：（一）破坏、哄抢、盗窃变电设施的器材或者损坏其建筑物、构筑物，或者扰乱其运行秩序；（二）擅自攀登、拆卸变压器及其附属设施；（三）利用变电设施的围墙搭建铁皮屋等建筑物、构筑物，或者挖掘沟渠危害其安全；（四）损坏、封堵变电设施的进站、检修道路，或者在其附近堆放、焚烧谷物、草料、稻草等物品；（五）法律、法规规定的其他危害变电设施及其辅助设施行为。
按项核对明列禁止
-/
def check_ee428110763c_19 : Rule :=
  ⟨"禁止下列危害变电站、开关站、换流站、串补站等变电设施及其辅助设施的行为：", .ban, ["破坏、哄抢、盗窃变电设施的器材或者损坏其建筑物、构筑物，或者扰乱其运行秩序", "擅自攀登、拆卸变压器及其附属设施", "利用变电设施的围墙搭建铁皮屋等建筑物、构筑物，或者挖掘沟渠危害其安全", "损坏、封堵变电设施的进站、检修道路，或者在其附近堆放、焚烧谷物、草料、稻草等物品", "法律、法规规定的其他危害变电设施及其辅助设施行为"]⟩
theorem rule_ee428110763c_19 (i : Nat) (e : Evidence) :
    review check_ee428110763c_19 i e = positive check_ee428110763c_19.mode ↔
    e.scope check_ee428110763c_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ee428110763c_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ee428110763c_19 i e
example : tests check_ee428110763c_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、地级以上市人民政府制定的规章；（二）县级以上人民政府及其办公厅（室）制定的规范性文件；（三）省、地级以上市和自治县人民政府等有关国家机关根据法定授权对地方性法规、自治县自治条例和单行条例执行中的具体问题所作的配套规定；（四）县级以上监察委员会制定或者会同有关国家机关制定的监察规范性文件；（五）各级人民法院、人民检察院制定或者会同有关国家机关制定的规范审判、检察工作的规范性文件；（六）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b392c501fc4c_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、地级以上市人民政府制定的规章", "县级以上人民政府及其办公厅（室）制定的规范性文件", "省、地级以上市和自治县人民政府等有关国家机关根据法定授权对地方性法规、自治县自治条例和单行条例执行中的具体问题所作的配套规定", "县级以上监察委员会制定或者会同有关国家机关制定的监察规范性文件", "各级人民法院、人民检察院制定或者会同有关国家机关制定的规范审判、检察工作的规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_b392c501fc4c_9 (i : Nat) (e : Evidence) :
    review check_b392c501fc4c_9 i e = positive check_b392c501fc4c_9.mode ↔
    e.scope check_b392c501fc4c_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b392c501fc4c_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b392c501fc4c_9 i e
example : tests check_b392c501fc4c_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）地级以上市、县（自治县、市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件；（二）地级以上市人民政府制定的规章；（三）乡、民族乡、镇人民代表大会作出的决议、决定等规范性文件；（四）依法应当报送备案的其他规范性文件。
按项核对办理要求
-/
def check_b392c501fc4c_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["地级以上市、县（自治县、市、区）人民代表大会及其常务委员会作出的决议、决定等规范性文件", "地级以上市人民政府制定的规章", "乡、民族乡、镇人民代表大会作出的决议、决定等规范性文件", "依法应当报送备案的其他规范性文件"]⟩
theorem rule_b392c501fc4c_10 (i : Nat) (e : Evidence) :
    review check_b392c501fc4c_10 i e = positive check_b392c501fc4c_10.mode ↔
    e.scope check_b392c501fc4c_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b392c501fc4c_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b392c501fc4c_10 i e
example : tests check_b392c501fc4c_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省土地权属纠纷处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73279469140e
原文节选
第八条（节选）　申请书应当载明下列事项，并按当事人另一方人数提交副本：（一）争议双方当事人的姓名、性别、年龄、职业、工作单位和住所，单位的名称、住所和法定代表人或者主要负责人的姓名、职务；（二）调处土地权属纠纷的请求和所根据的事实、理由；（三）证据和证据来源、证人姓名和住所。
按项核对办理要求
-/
def check_b7e614c390f1_8 : Rule :=
  ⟨"申请书应当载明下列事项，并按当事人另一方人数提交副本：", .duty, ["争议双方当事人的姓名、性别、年龄、职业、工作单位和住所，单位的名称、住所和法定代表人或者主要负责人的姓名、职务", "调处土地权属纠纷的请求和所根据的事实、理由", "证据和证据来源、证人姓名和住所"]⟩
theorem rule_b7e614c390f1_8 (i : Nat) (e : Evidence) :
    review check_b7e614c390f1_8 i e = positive check_b7e614c390f1_8.mode ↔
    e.scope check_b7e614c390f1_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7e614c390f1_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b7e614c390f1_8 i e
example : tests check_b7e614c390f1_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十七条（节选）　自然地理实体名称的命名、更名按照下列程序和权限实施许可：（一）国内著名的或者涉及省外的自然地理实体名称的命名、更名，由省地名主管部门提出申请，经省人民政府审核后，报国务院审批；（二）省内著名的或者涉及市与市之间的自然地理实体名称的命名、更名，由有关市人民政府提出申请，经省地名主管部门审核并征求相关市人民政府的意见后，报省人民政府审批；（三）地级以上市内著名的或者涉及市内县（市、区）之间的自然地理实体名称的命名、更名，由有关县（市、区）人民政府提出申请，经地级以上市地名主管部门审核并征求相关县（市、区）人民政府的意见后，报本级人民政府审批；（四）县级行政区域范围内的自然地理实体名称的命名、更名，由主管部门提出申请，经所在地地名主管部门审核后报本级人民政府审批。
按项核对办理规定
-/
def check_de589094c9ee_17 : Rule :=
  ⟨"自然地理实体名称的命名、更名按照下列程序和权限实施许可：", .standard, ["国内著名的或者涉及省外的自然地理实体名称的命名、更名，由省地名主管部门提出申请，经省人民政府审核后，报国务院审批", "省内著名的或者涉及市与市之间的自然地理实体名称的命名、更名，由有关市人民政府提出申请，经省地名主管部门审核并征求相关市人民政府的意见后，报省人民政府审批", "地级以上市内著名的或者涉及市内县（市、区）之间的自然地理实体名称的命名、更名，由有关县（市、区）人民政府提出申请，经地级以上市地名主管部门审核并征求相关县（市、区）人民政府的意见后，报本级人民政府审批", "县级行政区域范围内的自然地理实体名称的命名、更名，由主管部门提出申请，经所在地地名主管部门审核后报本级人民政府审批"]⟩
theorem rule_de589094c9ee_17 (i : Nat) (e : Evidence) :
    review check_de589094c9ee_17 i e = positive check_de589094c9ee_17.mode ↔
    e.scope check_de589094c9ee_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de589094c9ee_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de589094c9ee_17 i e
example : tests check_de589094c9ee_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十九条（节选）　居民地名称的命名、更名，按照下列程序和权限实施许可：（一）圩镇、自然村名称的命名、更名，由乡镇人民政府或者街道办事处提出申请，经县级地名主管部门审核后报本级人民政府审批；（二）村镇内的路、街、巷名称的命名、更名，由所在地乡镇人民政府提出申请，报县级以上地名主管部门审批；（三）城市内的路、街、巷名称的命名、更名，由规划部门提出申请，经所在地地名主管部门审核后，报市、县人民政府审批；（四）农林牧渔场、盐场、矿山名称的命名、更名，由有关单位向其专业主管部门提出申请，经征得所在地地名主管部门同意后，由专业主管部门审批。
按项核对办理规定
-/
def check_de589094c9ee_19 : Rule :=
  ⟨"居民地名称的命名、更名，按照下列程序和权限实施许可：", .standard, ["圩镇、自然村名称的命名、更名，由乡镇人民政府或者街道办事处提出申请，经县级地名主管部门审核后报本级人民政府审批", "村镇内的路、街、巷名称的命名、更名，由所在地乡镇人民政府提出申请，报县级以上地名主管部门审批", "城市内的路、街、巷名称的命名、更名，由规划部门提出申请，经所在地地名主管部门审核后，报市、县人民政府审批", "农林牧渔场、盐场、矿山名称的命名、更名，由有关单位向其专业主管部门提出申请，经征得所在地地名主管部门同意后，由专业主管部门审批"]⟩
theorem rule_de589094c9ee_19 (i : Nat) (e : Evidence) :
    review check_de589094c9ee_19 i e = positive check_de589094c9ee_19.mode ↔
    e.scope check_de589094c9ee_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de589094c9ee_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_de589094c9ee_19 i e
example : tests check_de589094c9ee_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十四条（节选）　下列事项由省人民代表大会制定地方性法规：（一）规定本省特别重大事项的；（二）规定省人民代表大会及其常务委员会立法程序的；（三）对省人民代表大会的法定职责、议事程序作出具体规定的；（四）其他必须由省人民代表大会制定地方性法规的。
按项核对地方立法事项
-/
def check_a9ef6a47ad76_24 : Rule :=
  ⟨"下列事项由省人民代表大会制定地方性法规：", .legislation, ["规定本省特别重大事项的", "规定省人民代表大会及其常务委员会立法程序的", "对省人民代表大会的法定职责、议事程序作出具体规定的", "其他必须由省人民代表大会制定地方性法规的"]⟩
theorem rule_a9ef6a47ad76_24 (i : Nat) (e : Evidence) :
    review check_a9ef6a47ad76_24 i e = positive check_a9ef6a47ad76_24.mode ↔
    e.scope check_a9ef6a47ad76_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9ef6a47ad76_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9ef6a47ad76_24 i e
example : tests check_a9ef6a47ad76_24 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第十九条（节选）　批准规划设计条件应当按照下列程序进行：（一）建设单位应当持经批准的项目建议书和项目可行性研究报告等相关材料，向城市规划行政主管部门提出规划申请；（二）城市规划行政主管部门根据城市总体规划或者分区规划提出规划设计条件，报城市规划委员会审议；（三）城市规划委员会审议通过；（四）同级人民政府批准。
按项核对办理要求
-/
def check_dca7ece526e2_19 : Rule :=
  ⟨"批准规划设计条件应当按照下列程序进行：", .duty, ["建设单位应当持经批准的项目建议书和项目可行性研究报告等相关材料，向城市规划行政主管部门提出规划申请", "城市规划行政主管部门根据城市总体规划或者分区规划提出规划设计条件，报城市规划委员会审议", "城市规划委员会审议通过", "同级人民政府批准"]⟩
theorem rule_dca7ece526e2_19 (i : Nat) (e : Evidence) :
    review check_dca7ece526e2_19 i e = positive check_dca7ece526e2_19.mode ↔
    e.scope check_dca7ece526e2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dca7ece526e2_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dca7ece526e2_19 i e
example : tests check_dca7ece526e2_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十一条（节选）　调解协议不得有下列内容：（一）违反法律、法规强制性规定的；（二）侵害国家利益、社会公共利益或者他人合法权益的；（三）违背公序良俗的。
按项核对明列禁止
-/
def check_7bba3c8420ee_41 : Rule :=
  ⟨"调解协议不得有下列内容：", .ban, ["违反法律、法规强制性规定的", "侵害国家利益、社会公共利益或者他人合法权益的", "违背公序良俗的"]⟩
theorem rule_7bba3c8420ee_41 (i : Nat) (e : Evidence) :
    review check_7bba3c8420ee_41 i e = positive check_7bba3c8420ee_41.mode ↔
    e.scope check_7bba3c8420ee_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bba3c8420ee_41 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7bba3c8420ee_41 i e
example : tests check_7bba3c8420ee_41 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第四十二条（节选）　当事人之间就调解协议的履行或者调解协议的内容发生争议的，人民调解委员会应当按照下列情形分别处理：（一）当事人无正当理由不履行调解协议的，应当做好当事人的工作，督促其履行；（二）当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当的，在征得双方当事人同意后，可以经再次调解变更原调解协议或者达成新的调解协议；（三）对经督促或者再次调解仍不能解决争议的，应当告知当事人可以通过其他法定途径处理。
按项核对办理要求
-/
def check_7bba3c8420ee_42 : Rule :=
  ⟨"当事人之间就调解协议的履行或者调解协议的内容发生争议的，人民调解委员会应当按照下列情形分别处理：", .duty, ["当事人无正当理由不履行调解协议的，应当做好当事人的工作，督促其履行", "当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当的，在征得双方当事人同意后，可以经再次调解变更原调解协议或者达成新的调解协议", "对经督促或者再次调解仍不能解决争议的，应当告知当事人可以通过其他法定途径处理"]⟩
theorem rule_7bba3c8420ee_42 (i : Nat) (e : Evidence) :
    review check_7bba3c8420ee_42 i e = positive check_7bba3c8420ee_42.mode ↔
    e.scope check_7bba3c8420ee_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bba3c8420ee_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7bba3c8420ee_42 i e
example : tests check_7bba3c8420ee_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69489f713855
原文节选
第十条（节选）　代表可以就下列事项提出议案：（一）制定、修改、废止或者解释地方性法规的事项；（二）需要由本级人民代表大会及其常务委员会决定的有关宪法、法律、法规贯彻实施中的重大问题；（三）贯彻实施上级和本级人民代表大会及其常务委员会决议、决定中的重大问题；（四）属于本级人民代表大会职权范围内的其他事项。
按项核对可选方式
-/
def check_50cc24033005_10 : Rule :=
  ⟨"代表可以就下列事项提出议案：", .option, ["制定、修改、废止或者解释地方性法规的事项", "需要由本级人民代表大会及其常务委员会决定的有关宪法、法律、法规贯彻实施中的重大问题", "贯彻实施上级和本级人民代表大会及其常务委员会决议、决定中的重大问题", "属于本级人民代表大会职权范围内的其他事项"]⟩
theorem rule_50cc24033005_10 (i : Nat) (e : Evidence) :
    review check_50cc24033005_10 i e = positive check_50cc24033005_10.mode ↔
    e.scope check_50cc24033005_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50cc24033005_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50cc24033005_10 i e
example : tests check_50cc24033005_10 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第五条（节选）　经营者不得擅自使用下列他人的知名商品特有的名称、包装、装潢：（一）按国家规定被认定为驰名商标或者著名商标的商品；（二）经省级以上行政部门同意参加的国际评奖活动中获奖的商品；（三）在本地区同类商品市场内为公众所知悉的商品。
按项核对明列禁止
-/
def check_1cd413525f61_5 : Rule :=
  ⟨"经营者不得擅自使用下列他人的知名商品特有的名称、包装、装潢：", .ban, ["按国家规定被认定为驰名商标或者著名商标的商品", "经省级以上行政部门同意参加的国际评奖活动中获奖的商品", "在本地区同类商品市场内为公众所知悉的商品"]⟩
theorem rule_1cd413525f61_5 (i : Nat) (e : Evidence) :
    review check_1cd413525f61_5 i e = positive check_1cd413525f61_5.mode ↔
    e.scope check_1cd413525f61_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd413525f61_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd413525f61_5 i e
example : tests check_1cd413525f61_5 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第九条（节选）　经营者不得采取下列手段，损害竞争对手的商业信誉和商品声誉：（一）刊登对比性或者声明性广告，贬低竞争对手；（二）利用商品说明书吹嘘其商品质量，贬低竞争对手；（三）在公开场合散发传单或者小册子，对竞争对手的生产、销售、服务、产品质量等进行诋毁；（四）自己或者唆使、雇佣他人，以客户或者消费者的名义向国家机关、新闻单位、行业协会、消费者组织等有关部门作虚假的投诉；（五）以其他公开或者非公开的形式向用户和消费者捏造事实、散布谣言，贬低竞争对手。
按项核对明列禁止
-/
def check_1cd413525f61_9 : Rule :=
  ⟨"经营者不得采取下列手段，损害竞争对手的商业信誉和商品声誉：", .ban, ["刊登对比性或者声明性广告，贬低竞争对手", "利用商品说明书吹嘘其商品质量，贬低竞争对手", "在公开场合散发传单或者小册子，对竞争对手的生产、销售、服务、产品质量等进行诋毁", "自己或者唆使、雇佣他人，以客户或者消费者的名义向国家机关、新闻单位、行业协会、消费者组织等有关部门作虚假的投诉", "以其他公开或者非公开的形式向用户和消费者捏造事实、散布谣言，贬低竞争对手"]⟩
theorem rule_1cd413525f61_9 (i : Nat) (e : Evidence) :
    review check_1cd413525f61_9 i e = positive check_1cd413525f61_9.mode ↔
    e.scope check_1cd413525f61_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd413525f61_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd413525f61_9 i e
example : tests check_1cd413525f61_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十条（节选）　投标人与招标人不得实施下列不正当竞争手段：（一）投标人之间串通，抬高或者压低投标报价，以及在类似招标项目中轮流以高价位或者低价位中标；（二）招标人在开标前开启投标人的投标书；（三）招标人在开标前将标底告知投标人；（四）招标人在评标定标时对不同的投标人实行不平等待遇；（五）招标人与投标人串通，在公开投标时抬高或者压低标价，中标后再给投标人或者招标人额外补偿。
按项核对明列禁止
-/
def check_1cd413525f61_10 : Rule :=
  ⟨"投标人与招标人不得实施下列不正当竞争手段：", .ban, ["投标人之间串通，抬高或者压低投标报价，以及在类似招标项目中轮流以高价位或者低价位中标", "招标人在开标前开启投标人的投标书", "招标人在开标前将标底告知投标人", "招标人在评标定标时对不同的投标人实行不平等待遇", "招标人与投标人串通，在公开投标时抬高或者压低标价，中标后再给投标人或者招标人额外补偿"]⟩
theorem rule_1cd413525f61_10 (i : Nat) (e : Evidence) :
    review check_1cd413525f61_10 i e = positive check_1cd413525f61_10.mode ↔
    e.scope check_1cd413525f61_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd413525f61_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd413525f61_10 i e
example : tests check_1cd413525f61_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128572f491681
原文节选
第十三条（节选）　经营者不得用下列欺行霸市手段操纵市场，妨碍公平竞争：（一）胁迫他人同自己交易；（二）迫使他人之间进行交易；（三）迫使竞争对手回避或者放弃与自己进行竞争；（四）阻碍他人之间建立正常的交易关系；（五）扰乱或者妨碍竞争对手正常的经营活动。
按项核对明列禁止
-/
def check_1cd413525f61_13 : Rule :=
  ⟨"经营者不得用下列欺行霸市手段操纵市场，妨碍公平竞争：", .ban, ["胁迫他人同自己交易", "迫使他人之间进行交易", "迫使竞争对手回避或者放弃与自己进行竞争", "阻碍他人之间建立正常的交易关系", "扰乱或者妨碍竞争对手正常的经营活动"]⟩
theorem rule_1cd413525f61_13 (i : Nat) (e : Evidence) :
    review check_1cd413525f61_13 i e = positive check_1cd413525f61_13.mode ↔
    e.scope check_1cd413525f61_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cd413525f61_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1cd413525f61_13 i e
example : tests check_1cd413525f61_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第七条（节选）　鼓励台湾同胞投资下列行业和项目：（一）基础工业、基础设施特别是交通、能源及紧缺的原材料工业项目；（二）农业基础设施和农业开发项目；（三）高新技术和先进技术项目；（四）老企业技术改造项目；（五）增加出口创汇项目；（六）资源综合利用和环境保护项目；（七）省人民政府鼓励投资的其他项目。
按项核对政策支持
-/
def check_96c1fcec6903_7 : Rule :=
  ⟨"鼓励台湾同胞投资下列行业和项目：", .support, ["基础工业、基础设施特别是交通、能源及紧缺的原材料工业项目", "农业基础设施和农业开发项目", "高新技术和先进技术项目", "老企业技术改造项目", "增加出口创汇项目", "资源综合利用和环境保护项目", "省人民政府鼓励投资的其他项目"]⟩
theorem rule_96c1fcec6903_7 (i : Nat) (e : Evidence) :
    review check_96c1fcec6903_7 i e = positive check_96c1fcec6903_7.mode ↔
    e.scope check_96c1fcec6903_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_96c1fcec6903_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_96c1fcec6903_7 i e
example : tests check_96c1fcec6903_7 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省实施珠江三角洲地区改革发展规划纲要保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f319f23300
原文节选
第二十九条（节选）　珠江三角洲地区各级人民政府的行政决策涉及下列事项的，决策机关应当依照相关法律、法规的要求采取听证会、论证会、座谈会、网上咨询等方式听取社会公众的意见，并将意见采纳情况向社会公布：（一）产业发展规划，城乡规划，土地利用总体规划，环境保护规划和区域、流域、海域建设规划的编制或者重大调整；（二）政府重大投资项目、重大市政基础设施建设项目、重大土地及矿产等自然资源和其他重要公共资源配置项目的立项审批；（三）土地征收计划项目，国有土地上房屋和集体土地的征收、征用及其补偿安置；（四）其他涉及经济社会发展全局、事关人民群众切身利益的重大行政决策事项。
按项核对办理要求
-/
def check_7ac62ae1d96d_29 : Rule :=
  ⟨"珠江三角洲地区各级人民政府的行政决策涉及下列事项的，决策机关应当依照相关法律、法规的要求采取听证会、论证会、座谈会、网上咨询等方式听取社会公众的意见，并将意见采纳情况向社会公布：", .duty, ["产业发展规划，城乡规划，土地利用总体规划，环境保护规划和区域、流域、海域建设规划的编制或者重大调整", "政府重大投资项目、重大市政基础设施建设项目、重大土地及矿产等自然资源和其他重要公共资源配置项目的立项审批", "土地征收计划项目，国有土地上房屋和集体土地的征收、征用及其补偿安置", "其他涉及经济社会发展全局、事关人民群众切身利益的重大行政决策事项"]⟩
theorem rule_7ac62ae1d96d_29 (i : Nat) (e : Evidence) :
    review check_7ac62ae1d96d_29 i e = positive check_7ac62ae1d96d_29.mode ↔
    e.scope check_7ac62ae1d96d_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ac62ae1d96d_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7ac62ae1d96d_29 i e
example : tests check_7ac62ae1d96d_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第九条（节选）　符合本条例第三条规定的下列林地应当纳入封山育林规划：（一）生态公益林地；（二）未列入生态公益林范围的国道、省道、高速公路、铁路两旁和江河两岸、城镇周边的第一重山，以及水源涵养区、水土流失区的林地；（三）连续两年荒芜的商品林采伐迹地、火烧迹地以及无林地。
按项核对办理要求
-/
def check_5507fd7bc510_9 : Rule :=
  ⟨"符合本条例第三条规定的下列林地应当纳入封山育林规划：", .duty, ["生态公益林地", "未列入生态公益林范围的国道、省道、高速公路、铁路两旁和江河两岸、城镇周边的第一重山，以及水源涵养区、水土流失区的林地", "连续两年荒芜的商品林采伐迹地、火烧迹地以及无林地"]⟩
theorem rule_5507fd7bc510_9 (i : Nat) (e : Evidence) :
    review check_5507fd7bc510_9 i e = positive check_5507fd7bc510_9.mode ↔
    e.scope check_5507fd7bc510_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5507fd7bc510_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5507fd7bc510_9 i e
example : tests check_5507fd7bc510_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十条（节选）　用人单位安排劳动者加班或者延长工作时间，应当按照下列标准支付劳动者加班或者延长工作时间的工资报酬：（一）工作日安排劳动者延长工作时间的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之一百五十的工资报酬；（二）休息日安排劳动者工作又不能安排补休的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之二百的工资报酬；（三）法定休假日安排劳动者工作的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之三百的工资报酬。
按项核对办理要求
-/
def check_f9550d03b971_20 : Rule :=
  ⟨"用人单位安排劳动者加班或者延长工作时间，应当按照下列标准支付劳动者加班或者延长工作时间的工资报酬：", .duty, ["工作日安排劳动者延长工作时间的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之一百五十的工资报酬", "休息日安排劳动者工作又不能安排补休的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之二百的工资报酬", "法定休假日安排劳动者工作的，支付不低于劳动者本人日或者小时正常工作时间工资的百分之三百的工资报酬"]⟩
theorem rule_f9550d03b971_20 (i : Nat) (e : Evidence) :
    review check_f9550d03b971_20 i e = positive check_f9550d03b971_20.mode ↔
    e.scope check_f9550d03b971_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9550d03b971_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9550d03b971_20 i e
example : tests check_f9550d03b971_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二十六条（节选）　劳动者在正常工作时间内依法参加下列社会活动的，用人单位应当支付正常工作时间工资：（一）依法行使选举权或者被选举权；（二）人大代表、政协委员依法履行职责；（三）当选代表出席乡（镇）以上政府、党派以及工会、共青团、妇联等组织召开的会议；（四）人民陪审员参加审判活动；（五）不脱产工会基层委员会委员依法参加工会活动；（六）职工代表参加集体合同协商活动；（七）法律、法规规定的其他情形。
按项核对办理要求
-/
def check_f9550d03b971_26 : Rule :=
  ⟨"劳动者在正常工作时间内依法参加下列社会活动的，用人单位应当支付正常工作时间工资：", .duty, ["依法行使选举权或者被选举权", "人大代表、政协委员依法履行职责", "当选代表出席乡（镇）以上政府、党派以及工会、共青团、妇联等组织召开的会议", "人民陪审员参加审判活动", "不脱产工会基层委员会委员依法参加工会活动", "职工代表参加集体合同协商活动", "法律、法规规定的其他情形"]⟩
theorem rule_f9550d03b971_26 (i : Nat) (e : Evidence) :
    review check_f9550d03b971_26 i e = positive check_f9550d03b971_26.mode ↔
    e.scope check_f9550d03b971_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9550d03b971_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f9550d03b971_26 i e
example : tests check_f9550d03b971_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第十五条（节选）　建设工程勘察、设计文件应当按照以下要求编制：（一）初步勘察文件应当满足建设工程项目的规划选址、可行性研究、初步设计文件编制的需要；（二）详细勘察文件应当满足岩土治理、施工图设计文件编制和工程施工的需要；（三）方案设计文件应当满足编制初步设计文件的需要；（四）初步设计文件应当满足编制施工图设计文件和施工招标文件以及主要设备材料订货的需要；（五）施工图设计文件应当满足设备材料采购、非标准设备制作、施工图预算编制和施工的需要，并注明建设工程合理使用年限。
按项核对办理要求
-/
def check_7dc95508f848_15 : Rule :=
  ⟨"建设工程勘察、设计文件应当按照以下要求编制：", .duty, ["初步勘察文件应当满足建设工程项目的规划选址、可行性研究、初步设计文件编制的需要", "详细勘察文件应当满足岩土治理、施工图设计文件编制和工程施工的需要", "方案设计文件应当满足编制初步设计文件的需要", "初步设计文件应当满足编制施工图设计文件和施工招标文件以及主要设备材料订货的需要", "施工图设计文件应当满足设备材料采购、非标准设备制作、施工图预算编制和施工的需要，并注明建设工程合理使用年限"]⟩
theorem rule_7dc95508f848_15 (i : Nat) (e : Evidence) :
    review check_7dc95508f848_15 i e = positive check_7dc95508f848_15.mode ↔
    e.scope check_7dc95508f848_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7dc95508f848_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7dc95508f848_15 i e
example : tests check_7dc95508f848_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8f87054e733a
原文节选
第三十七条（节选）　县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当对下列违法行为实施专项查处：（一）转包或者违法分包所承揽的勘察、设计、施工工程的；（二）转让所承揽的监理、施工图设计文件审查、检测、生产业务的；（三）围标、串标或者操纵招标投标的；（四）无资质或者超越资质等级和业务范围承揽业务的；（五）以其他单位的名义承揽业务或者允许其他单位、个人以本单位名义承揽业务的；（六）执业人员出租、出借执业证书和印章，从事非法执业活动的；（七）其他社会危害性较大的工程质量违法行为。
按项核对办理要求
-/
def check_fd2496bc8ea2_37 : Rule :=
  ⟨"县级以上人民政府住房城乡建设、交通运输、水行政等主管部门应当对下列违法行为实施专项查处：", .duty, ["转包或者违法分包所承揽的勘察、设计、施工工程的", "转让所承揽的监理、施工图设计文件审查、检测、生产业务的", "围标、串标或者操纵招标投标的", "无资质或者超越资质等级和业务范围承揽业务的", "以其他单位的名义承揽业务或者允许其他单位、个人以本单位名义承揽业务的", "执业人员出租、出借执业证书和印章，从事非法执业活动的", "其他社会危害性较大的工程质量违法行为"]⟩
theorem rule_fd2496bc8ea2_37 (i : Nat) (e : Evidence) :
    review check_fd2496bc8ea2_37 i e = positive check_fd2496bc8ea2_37.mode ↔
    e.scope check_fd2496bc8ea2_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fd2496bc8ea2_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fd2496bc8ea2_37 i e
example : tests check_fd2496bc8ea2_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省房地产评估条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aaf47e07e87
原文节选
第四条（节选）　下列房地产应当依照本条例进行评估：（一）因国家建设征收需要由政府给予当事人补偿的房地产；（二）司法机关依法罚没或者拍卖的房地产；（三）法律、法规规定应当进行评估的房地产。
按项核对办理要求
-/
def check_975a2db0da3d_4 : Rule :=
  ⟨"下列房地产应当依照本条例进行评估：", .duty, ["因国家建设征收需要由政府给予当事人补偿的房地产", "司法机关依法罚没或者拍卖的房地产", "法律、法规规定应当进行评估的房地产"]⟩
theorem rule_975a2db0da3d_4 (i : Nat) (e : Evidence) :
    review check_975a2db0da3d_4 i e = positive check_975a2db0da3d_4.mode ↔
    e.scope check_975a2db0da3d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_975a2db0da3d_4 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_975a2db0da3d_4 i e
example : tests check_975a2db0da3d_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十六条（节选）　在文明旅游方面，自觉遵守下列规定：（一）尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，赴境外旅游的还应当遵守旅游目的地国家和地区的法律和文明规范；（二）服从景区引导和管理，爱护景区公共设施，保护生态环境；（三）爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像；（四）旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游；（五）其他文明旅游行为规范。
按项核对办理规定
-/
def check_74e9b18dd9da_16 : Rule :=
  ⟨"在文明旅游方面，自觉遵守下列规定：", .standard, ["尊重当地历史文化传统、民族习俗、宗教信仰和礼仪禁忌，赴境外旅游的还应当遵守旅游目的地国家和地区的法律和文明规范", "服从景区引导和管理，爱护景区公共设施，保护生态环境", "爱护文物古迹以及其他重要历史文化遗产、风景名胜等文化旅游资源，不得在文物古迹上刻划、涂画、张贴，不得攀爬、损坏文物，不得违反规定拍照、录像", "旅行社和导游应当向旅游者告知旅游文明规范，讲解旅游目的地风俗习惯、宗教禁忌等注意事项，引导文明旅游", "其他文明旅游行为规范"]⟩
theorem rule_74e9b18dd9da_16 (i : Nat) (e : Evidence) :
    review check_74e9b18dd9da_16 i e = positive check_74e9b18dd9da_16.mode ↔
    e.scope check_74e9b18dd9da_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74e9b18dd9da_16 i e
example : tests check_74e9b18dd9da_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第十八条（节选）　在维护学校秩序方面，自觉遵守下列规定：（一）维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚；（二）教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严；（三）学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为；（四）其他校园文明行为规范。
按项核对办理规定
-/
def check_74e9b18dd9da_18 : Rule :=
  ⟨"在维护学校秩序方面，自觉遵守下列规定：", .standard, ["维护校园环境，爱护教学设施，遵守教学秩序，树立尊师重教的良好社会风尚", "教育工作者应当加强师德修养，文明教学，关爱学生，尊重学生人格尊严", "学生应当学习践行文明礼仪礼节，尊重教师，友爱同学，自觉抵制校园欺凌行为", "其他校园文明行为规范"]⟩
theorem rule_74e9b18dd9da_18 (i : Nat) (e : Evidence) :
    review check_74e9b18dd9da_18 i e = positive check_74e9b18dd9da_18.mode ↔
    e.scope check_74e9b18dd9da_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74e9b18dd9da_18 i e
example : tests check_74e9b18dd9da_18 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十条（节选）　在家庭文明建设方面，自觉遵守下列规定：（一）家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务；（二）尊敬长辈，关心照料老年人，给予老年人精神慰藉；（三）未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范；（四）其他家庭文明行为规范。
按项核对办理规定
-/
def check_74e9b18dd9da_20 : Rule :=
  ⟨"在家庭文明建设方面，自觉遵守下列规定：", .standard, ["家庭成员之间互相关爱、互相扶持，自觉履行抚养、赡养、扶养义务", "尊敬长辈，关心照料老年人，给予老年人精神慰藉", "未成年人的父母或者其他监护人教育和约束未成年人遵守法律法规和文明行为规范", "其他家庭文明行为规范"]⟩
theorem rule_74e9b18dd9da_20 (i : Nat) (e : Evidence) :
    review check_74e9b18dd9da_20 i e = positive check_74e9b18dd9da_20.mode ↔
    e.scope check_74e9b18dd9da_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74e9b18dd9da_20 i e
example : tests check_74e9b18dd9da_20 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b7720c3764621
原文节选
第二十二条（节选）　在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为：（一）节约水、电、气等资源；（二）优先选择乘坐、使用公共交通工具或者非机动车出行；（三）优先购买使用节能电器、节水器具等绿色产品；（四）优先使用可循环利用产品，减少使用一次性用品；（五）爱惜粮食，合理点餐，节约用餐，操办婚丧嫁娶等活动时，按照人数文明节俭安排餐饮，避免餐饮浪费；（六）践行绿色殡葬，采用符合节地生态要求的安葬方式；（七）国家机关带头采购节能、节水、环保、再生等绿色产品，推进无纸化办公；（八）其他文明健康绿色环保的生活方式和行为。
按项核对政策支持
-/
def check_74e9b18dd9da_22 : Rule :=
  ⟨"在践行绿色发展理念方面，倡导下列文明健康绿色环保的生活方式和行为：", .support, ["节约水、电、气等资源", "优先选择乘坐、使用公共交通工具或者非机动车出行", "优先购买使用节能电器、节水器具等绿色产品", "优先使用可循环利用产品，减少使用一次性用品", "爱惜粮食，合理点餐，节约用餐，操办婚丧嫁娶等活动时，按照人数文明节俭安排餐饮，避免餐饮浪费", "践行绿色殡葬，采用符合节地生态要求的安葬方式", "国家机关带头采购节能、节水、环保、再生等绿色产品，推进无纸化办公", "其他文明健康绿色环保的生活方式和行为"]⟩
theorem rule_74e9b18dd9da_22 (i : Nat) (e : Evidence) :
    review check_74e9b18dd9da_22 i e = positive check_74e9b18dd9da_22.mode ↔
    e.scope check_74e9b18dd9da_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_74e9b18dd9da_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_74e9b18dd9da_22 i e
example : tests check_74e9b18dd9da_22 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第十七条（节选）　机关、人民团体、国有企业事业单位和其他国有单位应当按照下列规定向档案馆移交档案：（一）列入省、地级以上市综合档案馆收集范围的档案，自形成之日起满二十年的，向省、地级以上市综合档案馆移交；（二）列入县、县级市、区综合档案馆收集范围的档案，自形成之日起满十年的，向县、县级市、区综合档案馆移交；（三）列入专门档案馆收集范围的档案，自形成之日起满六个月的，向专门档案馆移交；（四）列入部门档案馆收集范围的档案，于形成之日起的次年六月三十日前，向部门档案馆移交；（五）列入国有企业事业单位档案馆收集范围的档案的移交时间，由其主管部门会同同级档案行政管理部门确定。
按项核对办理要求
-/
def check_a0809deadbb0_17 : Rule :=
  ⟨"机关、人民团体、国有企业事业单位和其他国有单位应当按照下列规定向档案馆移交档案：", .duty, ["列入省、地级以上市综合档案馆收集范围的档案，自形成之日起满二十年的，向省、地级以上市综合档案馆移交", "列入县、县级市、区综合档案馆收集范围的档案，自形成之日起满十年的，向县、县级市、区综合档案馆移交", "列入专门档案馆收集范围的档案，自形成之日起满六个月的，向专门档案馆移交", "列入部门档案馆收集范围的档案，于形成之日起的次年六月三十日前，向部门档案馆移交", "列入国有企业事业单位档案馆收集范围的档案的移交时间，由其主管部门会同同级档案行政管理部门确定"]⟩
theorem rule_a0809deadbb0_17 (i : Nat) (e : Evidence) :
    review check_a0809deadbb0_17 i e = positive check_a0809deadbb0_17.mode ↔
    e.scope check_a0809deadbb0_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a0809deadbb0_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a0809deadbb0_17 i e
example : tests check_a0809deadbb0_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第三十条（节选）　法律援助机构应当根据下列条件，对法律援助申请进行审查：（一）申请人系公民或者符合法定条件的其他当事人且没有委托代理人或者辩护人；（二）因维护自身合法权益需要法律援助；（三）本机构对于申请事项有管辖权；（四）符合本省的法律援助经济困难标准，或者申请事项依法不受经济困难条件限制。
按项核对办理要求
-/
def check_722b769ff7dd_30 : Rule :=
  ⟨"法律援助机构应当根据下列条件，对法律援助申请进行审查：", .duty, ["申请人系公民或者符合法定条件的其他当事人且没有委托代理人或者辩护人", "因维护自身合法权益需要法律援助", "本机构对于申请事项有管辖权", "符合本省的法律援助经济困难标准，或者申请事项依法不受经济困难条件限制"]⟩
theorem rule_722b769ff7dd_30 (i : Nat) (e : Evidence) :
    review check_722b769ff7dd_30 i e = positive check_722b769ff7dd_30.mode ↔
    e.scope check_722b769ff7dd_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_722b769ff7dd_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_722b769ff7dd_30 i e
example : tests check_722b769ff7dd_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十二条（节选）　下列项目用海应当提交海域使用可行性论证报告书：（一）填海、围海；（二）建造港口码头、跨海桥梁、海上平台、铺设海底电缆管道等海洋构筑物；（三）开采海砂等海底矿产资源；（四）用海面积七百公顷以上不改变海域自然属性的项目；（五）其他改变海域自然属性或者可能严重影响海域生态环境的项目。
按项核对办理要求
-/
def check_fc170a2f30e4_12 : Rule :=
  ⟨"下列项目用海应当提交海域使用可行性论证报告书：", .duty, ["填海、围海", "建造港口码头、跨海桥梁、海上平台、铺设海底电缆管道等海洋构筑物", "开采海砂等海底矿产资源", "用海面积七百公顷以上不改变海域自然属性的项目", "其他改变海域自然属性或者可能严重影响海域生态环境的项目"]⟩
theorem rule_fc170a2f30e4_12 (i : Nat) (e : Evidence) :
    review check_fc170a2f30e4_12 i e = positive check_fc170a2f30e4_12.mode ↔
    e.scope check_fc170a2f30e4_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc170a2f30e4_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fc170a2f30e4_12 i e
example : tests check_fc170a2f30e4_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十七条（节选）　沿海县级以上人民政府应当按照下列条件审批用海项目：（一）符合海洋功能区划；（二）海域界址清楚、面积准确、权属明确；（三）符合海上交通安全和航道畅通的要求；（四）符合维护国家安全的需要；（五）经海域使用论证可行；（六）法律法规规定的其他条件。
按项核对办理要求
-/
def check_fc170a2f30e4_17 : Rule :=
  ⟨"沿海县级以上人民政府应当按照下列条件审批用海项目：", .duty, ["符合海洋功能区划", "海域界址清楚、面积准确、权属明确", "符合海上交通安全和航道畅通的要求", "符合维护国家安全的需要", "经海域使用论证可行", "法律法规规定的其他条件"]⟩
theorem rule_fc170a2f30e4_17 (i : Nat) (e : Evidence) :
    review check_fc170a2f30e4_17 i e = positive check_fc170a2f30e4_17.mode ↔
    e.scope check_fc170a2f30e4_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fc170a2f30e4_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fc170a2f30e4_17 i e
example : tests check_fc170a2f30e4_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第五十一条（节选）　物业服务企业退出时，应当向业主委员会移交其合法占有的下列资料和财物，并配合新的物业服务企业做好交接工作：（一）第四十二条规定的资料；（二）物业服务用房；（三）物业管理服务期间改造、维修、保养有关物业形成的技术资料；（四）物业管理服务期间配置的固定设施设备；（五）其他应当移交的财物、资料。
按项核对办理要求
-/
def check_ed8512bba398_51 : Rule :=
  ⟨"物业服务企业退出时，应当向业主委员会移交其合法占有的下列资料和财物，并配合新的物业服务企业做好交接工作：", .duty, ["第四十二条规定的资料", "物业服务用房", "物业管理服务期间改造、维修、保养有关物业形成的技术资料", "物业管理服务期间配置的固定设施设备", "其他应当移交的财物、资料"]⟩
theorem rule_ed8512bba398_51 (i : Nat) (e : Evidence) :
    review check_ed8512bba398_51 i e = positive check_ed8512bba398_51.mode ↔
    e.scope check_ed8512bba398_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed8512bba398_51 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed8512bba398_51 i e
example : tests check_ed8512bba398_51 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二十一条（节选）　特种设备投入使用前，应当按照下列规定明确使用管理人：（一）新安装特种设备未移交所有权人的，项目建设单位为使用管理人；（二）自行管理的，所有权人为使用管理人；（三）委托物业服务企业或者其他管理人管理的，受委托方为使用管理人；（四）出租配有特种设备的场所的，可以约定特种设备的使用管理人，没有约定的，按照第二项、第三项确定使用管理人。
按项核对办理要求
-/
def check_ecbb29321be5_21 : Rule :=
  ⟨"特种设备投入使用前，应当按照下列规定明确使用管理人：", .duty, ["新安装特种设备未移交所有权人的，项目建设单位为使用管理人", "自行管理的，所有权人为使用管理人", "委托物业服务企业或者其他管理人管理的，受委托方为使用管理人", "出租配有特种设备的场所的，可以约定特种设备的使用管理人，没有约定的，按照第二项、第三项确定使用管理人"]⟩
theorem rule_ecbb29321be5_21 (i : Nat) (e : Evidence) :
    review check_ecbb29321be5_21 i e = positive check_ecbb29321be5_21.mode ↔
    e.scope check_ecbb29321be5_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ecbb29321be5_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ecbb29321be5_21 i e
example : tests check_ecbb29321be5_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十四条（节选）　对社会保险行政部门的监督主要包括其履行下列职责的情况：（一）统筹建立覆盖城乡的社会保障体系；（二）拟订社会保险及其补充保险政策方案；（三）审核汇总社会保险基金预算、决算草案；（四）参与制定社会保险基金投资运营等保值增值计划；（五）组织实施社会保险及其补充保险基金管理和监督制度；（六）社会保险基金管理的其他事项。
按项核对明列职责
-/
def check_1f31acfacfe0_14 : Rule :=
  ⟨"对社会保险行政部门的监督主要包括其履行下列职责的情况：", .role, ["统筹建立覆盖城乡的社会保障体系", "拟订社会保险及其补充保险政策方案", "审核汇总社会保险基金预算、决算草案", "参与制定社会保险基金投资运营等保值增值计划", "组织实施社会保险及其补充保险基金管理和监督制度", "社会保险基金管理的其他事项"]⟩
theorem rule_1f31acfacfe0_14 (i : Nat) (e : Evidence) :
    review check_1f31acfacfe0_14 i e = positive check_1f31acfacfe0_14.mode ↔
    e.scope check_1f31acfacfe0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f31acfacfe0_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f31acfacfe0_14 i e
example : tests check_1f31acfacfe0_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十五条（节选）　对社会保险费征收机构的监督主要包括其履行下列职责的情况：（一）按时足额征收社会保险费；（二）对申报的缴费基数、人数与实际不符的用人单位开展实地核查；（三）对用人单位未按时足额缴纳社会保险费的行为进行查处；（四）按照规定将已征收的社会保险费及时存入社会保障基金财政专户；（五）向社会保险经办机构提供缴费单位和个人的缴费情况；（六）参与编制社会保险基金征收预算草案；（七）按照规定程序执行预算，并定期向同级社会保险行政部门和财政部门报告执行情况；（八）社会保险基金征收管理的其他事项。
按项核对明列职责
-/
def check_1f31acfacfe0_15 : Rule :=
  ⟨"对社会保险费征收机构的监督主要包括其履行下列职责的情况：", .role, ["按时足额征收社会保险费", "对申报的缴费基数、人数与实际不符的用人单位开展实地核查", "对用人单位未按时足额缴纳社会保险费的行为进行查处", "按照规定将已征收的社会保险费及时存入社会保障基金财政专户", "向社会保险经办机构提供缴费单位和个人的缴费情况", "参与编制社会保险基金征收预算草案", "按照规定程序执行预算，并定期向同级社会保险行政部门和财政部门报告执行情况", "社会保险基金征收管理的其他事项"]⟩
theorem rule_1f31acfacfe0_15 (i : Nat) (e : Evidence) :
    review check_1f31acfacfe0_15 i e = positive check_1f31acfacfe0_15.mode ↔
    e.scope check_1f31acfacfe0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f31acfacfe0_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f31acfacfe0_15 i e
example : tests check_1f31acfacfe0_15 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十六条（节选）　对财政部门的监督主要包括其履行下列职责的情况：（一）建立健全社会保险基金财务管理制度；（二）按照规定开设、管理社会保障基金财政专户，对社会保险基金按险种分别建账，分账核算，执行国家统一的会计制度；（三）组织编制社会保险基金预算，审核社会保险基金预算、决算草案；（四）依法审核社会保险经办机构的用款申请并按时拨付社会保险基金待遇用款；（五）按时足额将补助资金划转社会保障基金财政专户；（六）会同社会保险行政部门制定社会保险基金保值增值计划，并报本级人民政府批准；（七）按照国家要求做好社会保险基金投资运营工作；（八）按照规定存储社会保险基金、安排社会保险基金存款组合；（九）社会保险基金管理的其他事项。
按项核对明列职责
-/
def check_1f31acfacfe0_16 : Rule :=
  ⟨"对财政部门的监督主要包括其履行下列职责的情况：", .role, ["建立健全社会保险基金财务管理制度", "按照规定开设、管理社会保障基金财政专户，对社会保险基金按险种分别建账，分账核算，执行国家统一的会计制度", "组织编制社会保险基金预算，审核社会保险基金预算、决算草案", "依法审核社会保险经办机构的用款申请并按时拨付社会保险基金待遇用款", "按时足额将补助资金划转社会保障基金财政专户", "会同社会保险行政部门制定社会保险基金保值增值计划，并报本级人民政府批准", "按照国家要求做好社会保险基金投资运营工作", "按照规定存储社会保险基金、安排社会保险基金存款组合", "社会保险基金管理的其他事项"]⟩
theorem rule_1f31acfacfe0_16 (i : Nat) (e : Evidence) :
    review check_1f31acfacfe0_16 i e = positive check_1f31acfacfe0_16.mode ↔
    e.scope check_1f31acfacfe0_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f31acfacfe0_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f31acfacfe0_16 i e
example : tests check_1f31acfacfe0_16 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c46b30b12
原文节选
第十七条（节选）　对社会保险经办机构的监督主要包括其履行下列职责的情况：（一）建立健全业务、财务、安全和风险管理机制以及内部控制制度；（二）按照规定编制社会保险基金预算、决算草案，提出预算调整建议，并按照规定程序执行预算，定期向同级社会保险行政部门和财政部门报告执行情况；（三）及时、完整、准确地记录参加社会保险的个人缴费和用人单位为其缴费，以及享受社会保险待遇等个人权益记录；（四）建立健全社会保险待遇申领、审核制度，审核享受社会保险待遇人员的领取资格和标准，核定并按时足额支付社会保险待遇，按照规定及时调整社会保险待遇；（五）执行社会保险稽核制度，对社会保险待遇领取情况进行核查；（六）按照规定及时与社会保险服务机构结算费用，加强对社会保险服务机构从事社会保险服务工作的核查；（七）按照合同约定对承办社会保险业务的商业保险机构从事社会保险服务工作进行核查；（八）按照规定及时公开社会保险信息，提供社会保险咨询、查询等服务，根据参保人要求提供其本人个人权益记录单；（九）社会保险基金管理的其他事项。
按项核对明列职责
-/
def check_1f31acfacfe0_17 : Rule :=
  ⟨"对社会保险经办机构的监督主要包括其履行下列职责的情况：", .role, ["建立健全业务、财务、安全和风险管理机制以及内部控制制度", "按照规定编制社会保险基金预算、决算草案，提出预算调整建议，并按照规定程序执行预算，定期向同级社会保险行政部门和财政部门报告执行情况", "及时、完整、准确地记录参加社会保险的个人缴费和用人单位为其缴费，以及享受社会保险待遇等个人权益记录", "建立健全社会保险待遇申领、审核制度，审核享受社会保险待遇人员的领取资格和标准，核定并按时足额支付社会保险待遇，按照规定及时调整社会保险待遇", "执行社会保险稽核制度，对社会保险待遇领取情况进行核查", "按照规定及时与社会保险服务机构结算费用，加强对社会保险服务机构从事社会保险服务工作的核查", "按照合同约定对承办社会保险业务的商业保险机构从事社会保险服务工作进行核查", "按照规定及时公开社会保险信息，提供社会保险咨询、查询等服务，根据参保人要求提供其本人个人权益记录单", "社会保险基金管理的其他事项"]⟩
theorem rule_1f31acfacfe0_17 (i : Nat) (e : Evidence) :
    review check_1f31acfacfe0_17 i e = positive check_1f31acfacfe0_17.mode ↔
    e.scope check_1f31acfacfe0_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f31acfacfe0_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1f31acfacfe0_17 i e
example : tests check_1f31acfacfe0_17 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第五十四条（节选）　对符合条件的救助对象，可以采取以下方式救助：（一）发放救助金；（二）发放衣物、食品、饮用水，提供临时住所。
按项核对可选方式
-/
def check_8df9b92c80c1_54 : Rule :=
  ⟨"对符合条件的救助对象，可以采取以下方式救助：", .option, ["发放救助金", "发放衣物、食品、饮用水，提供临时住所"]⟩
theorem rule_8df9b92c80c1_54 (i : Nat) (e : Evidence) :
    review check_8df9b92c80c1_54 i e = positive check_8df9b92c80c1_54.mode ↔
    e.scope check_8df9b92c80c1_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8df9b92c80c1_54 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8df9b92c80c1_54 i e
example : tests check_8df9b92c80c1_54 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第二十一条（节选）　改组的股份合作企业中的集体所有资产和国有资产可以按以下方式处理:（一）由本企业职工一次性购买或者分期购买；（二）国有资产可以设为优先股或者由企业有偿使用，交纳占用费；（三）集体资产可以设为职工共有股份。
按项核对可选方式
-/
def check_6cddcc966663_21 : Rule :=
  ⟨"改组的股份合作企业中的集体所有资产和国有资产可以按以下方式处理:", .option, ["由本企业职工一次性购买或者分期购买", "国有资产可以设为优先股或者由企业有偿使用，交纳占用费", "集体资产可以设为职工共有股份"]⟩
theorem rule_6cddcc966663_21 (i : Nat) (e : Evidence) :
    review check_6cddcc966663_21 i e = positive check_6cddcc966663_21.mode ↔
    e.scope check_6cddcc966663_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cddcc966663_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cddcc966663_21 i e
example : tests check_6cddcc966663_21 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十六条（节选）　企业税后利润应当按照下列顺序分配:（一）弥补企业以前的亏损；（二）提取百分之十以上的公积金；（三）提取百分之五至百分之十的公益金；（四）按照约定支付优先股股息；（五）支付普通股股利。
按项核对办理要求
-/
def check_6cddcc966663_36 : Rule :=
  ⟨"企业税后利润应当按照下列顺序分配:", .duty, ["弥补企业以前的亏损", "提取百分之十以上的公积金", "提取百分之五至百分之十的公益金", "按照约定支付优先股股息", "支付普通股股利"]⟩
theorem rule_6cddcc966663_36 (i : Nat) (e : Evidence) :
    review check_6cddcc966663_36 i e = positive check_6cddcc966663_36.mode ↔
    e.scope check_6cddcc966663_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6cddcc966663_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6cddcc966663_36 i e
example : tests check_6cddcc966663_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第十三条（节选）　在通航水域修建下列设施，必须符合国家规定的通航标准和航道发展规划，建设单位和个人应征得航道部门同意后，方可办理其他报批、报建手续：（一）修建拦河闸坝、水电站；（二）修建和设置码头、驳岸、护坡、船坞、滑道、涵洞、排污口、抽水站、护岸矶头、渡口、锚地、趸船；（三）修建桥梁、栈桥、隧道、渡槽以及埋设或架设缆线、管道；（四）修建其他拦河、临河、跨（过）河建筑物或设施。
按项核对办理要求
-/
def check_07285a1726b2_13 : Rule :=
  ⟨"在通航水域修建下列设施，必须符合国家规定的通航标准和航道发展规划，建设单位和个人应征得航道部门同意后，方可办理其他报批、报建手续：", .duty, ["修建拦河闸坝、水电站", "修建和设置码头、驳岸、护坡、船坞、滑道、涵洞、排污口、抽水站、护岸矶头、渡口、锚地、趸船", "修建桥梁、栈桥、隧道、渡槽以及埋设或架设缆线、管道", "修建其他拦河、临河、跨（过）河建筑物或设施"]⟩
theorem rule_07285a1726b2_13 (i : Nat) (e : Evidence) :
    review check_07285a1726b2_13 i e = positive check_07285a1726b2_13.mode ↔
    e.scope check_07285a1726b2_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07285a1726b2_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_07285a1726b2_13 i e
example : tests check_07285a1726b2_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214b7eea190e
原文节选
第九条（节选）　行政事业性收费项目的设立依据未明确具体收费对象、收费范围和收费标准的，按照下列规定执行：（一）资源类收费、公共事业类收费以及对国民经济和社会发展有较大影响的收费，由地级以上市人民政府或者省行业主管部门提出具体方案，经省人民政府财政部门、价格主管部门审核后，报省人民政府批准；（二）列入《国家职业资格目录》，经财政部、国家发展改革委批准设立并按照行政事业性收费管理的职业资格考试，其实践操作科目，可以由省行业主管部门按照成本补偿原则确定具体考试费标准；（三）其他收费，由地级以上市人民政府或者省行业主管部门提出具体方案，报省人民政府财政部门、价格主管部门批准。
按项核对办理规定
-/
def check_89d8cbfbea7f_9 : Rule :=
  ⟨"行政事业性收费项目的设立依据未明确具体收费对象、收费范围和收费标准的，按照下列规定执行：", .standard, ["资源类收费、公共事业类收费以及对国民经济和社会发展有较大影响的收费，由地级以上市人民政府或者省行业主管部门提出具体方案，经省人民政府财政部门、价格主管部门审核后，报省人民政府批准", "列入《国家职业资格目录》，经财政部、国家发展改革委批准设立并按照行政事业性收费管理的职业资格考试，其实践操作科目，可以由省行业主管部门按照成本补偿原则确定具体考试费标准", "其他收费，由地级以上市人民政府或者省行业主管部门提出具体方案，报省人民政府财政部门、价格主管部门批准"]⟩
theorem rule_89d8cbfbea7f_9 (i : Nat) (e : Evidence) :
    review check_89d8cbfbea7f_9 i e = positive check_89d8cbfbea7f_9.mode ↔
    e.scope check_89d8cbfbea7f_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89d8cbfbea7f_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_89d8cbfbea7f_9 i e
example : tests check_89d8cbfbea7f_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十八条（节选）　非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：（一）开展传授、展示技艺、讲学以及文艺创作、学术研究等活动；（二）享受人民政府规定的传承人补助费；（三）开展传承活动有困难的，可以申请文化主管部门予以支持；（四）提出非物质文化遗产保护工作的意见、建议;（五）其他与非物质文化遗产保护相关的权利。
按项核对权利行使
-/
def check_f545c813c3d9_28 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当依法履行义务，并享有下列权利：", .right, ["开展传授、展示技艺、讲学以及文艺创作、学术研究等活动", "享受人民政府规定的传承人补助费", "开展传承活动有困难的，可以申请文化主管部门予以支持", "提出非物质文化遗产保护工作的意见、建议", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_f545c813c3d9_28 (i : Nat) (e : Evidence) :
    review check_f545c813c3d9_28 i e = positive check_f545c813c3d9_28.mode ↔
    e.scope check_f545c813c3d9_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f545c813c3d9_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f545c813c3d9_28 i e
example : tests check_f545c813c3d9_28 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .notMatched, .notMatched, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fb1209d017fb5c1d5af3670
原文节选
第七条（节选）　县级以上联席会议由宣传、文化和旅游主管部门共同召集，研究下列有关革命遗址保护的重要事项：（一）研究革命遗址保护工作的规划、政策和方案；（二）研究革命遗址保护名录；（三）统筹协调解决革命遗址保护工作中的重要问题；（四）督促、检查、评估革命遗址保护工作的情况；（五）其他重要事项。
按项核对审议与决定事项
-/
def check_7bb08f1a1c01_7 : Rule :=
  ⟨"县级以上联席会议由宣传、文化和旅游主管部门共同召集，研究下列有关革命遗址保护的重要事项：", .agenda, ["研究革命遗址保护工作的规划、政策和方案", "研究革命遗址保护名录", "统筹协调解决革命遗址保护工作中的重要问题", "督促、检查、评估革命遗址保护工作的情况", "其他重要事项"]⟩
theorem rule_7bb08f1a1c01_7 (i : Nat) (e : Evidence) :
    review check_7bb08f1a1c01_7 i e = positive check_7bb08f1a1c01_7.mode ↔
    e.scope check_7bb08f1a1c01_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7bb08f1a1c01_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7bb08f1a1c01_7 i e
example : tests check_7bb08f1a1c01_7 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十五条（节选）　食品摊贩不得经营下列食品：（一）冷荤凉菜、生食海产品、发酵酒以外的散装酒；（二）不经复热处理的改刀熟食、现制乳制品、冷加工食品；（三）国家和省规定的禁止生产经营的其他食品。
按项核对明列禁止
-/
def check_3a2b557dc59b_25 : Rule :=
  ⟨"食品摊贩不得经营下列食品：", .ban, ["冷荤凉菜、生食海产品、发酵酒以外的散装酒", "不经复热处理的改刀熟食、现制乳制品、冷加工食品", "国家和省规定的禁止生产经营的其他食品"]⟩
theorem rule_3a2b557dc59b_25 (i : Nat) (e : Evidence) :
    review check_3a2b557dc59b_25 i e = positive check_3a2b557dc59b_25.mode ↔
    e.scope check_3a2b557dc59b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a2b557dc59b_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a2b557dc59b_25 i e
example : tests check_3a2b557dc59b_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第九条（节选）　鼓励国内外的公司、企业和其他经济组织或个人在开发区投资兴办、经营以下实业和业务：（一）技术先进企业；（二）高新技术产业；（三）生产性外向型企业；（四）出口创汇型企业；（五）科技事业；（六）能源、交通、通讯和环保等项目；（七）信息、房地产开发、商业、旅游、服务业；（八）银行或其他金融机构；（九）国际劳务输出业务。
按项核对政策支持
-/
def check_9c7d64412b9d_9 : Rule :=
  ⟨"鼓励国内外的公司、企业和其他经济组织或个人在开发区投资兴办、经营以下实业和业务：", .support, ["技术先进企业", "高新技术产业", "生产性外向型企业", "出口创汇型企业", "科技事业", "能源、交通、通讯和环保等项目", "信息、房地产开发、商业、旅游、服务业", "银行或其他金融机构", "国际劳务输出业务"]⟩
theorem rule_9c7d64412b9d_9 (i : Nat) (e : Evidence) :
    review check_9c7d64412b9d_9 i e = positive check_9c7d64412b9d_9.mode ↔
    e.scope check_9c7d64412b9d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c7d64412b9d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9c7d64412b9d_9 i e
example : tests check_9c7d64412b9d_9 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第四十五条（节选）　有关部门应当严密监测资金走向，强化审计监督和跟踪问效，不得在途占压、截留挪用、虚支冒领、贪污侵占。
先义务后禁止分句核对
-/
def check_65b7053ef4fc_45 : Rule :=
  ⟨⟨"有关部门", .must, "严密监测资金走向，强化审计监督和跟踪问效"⟩, ⟨"有关部门", .mustNot, "在途占压、截留挪用、虚支冒领、贪污侵占"⟩⟩
theorem rule_65b7053ef4fc_45 (e : Evidence) :
    review check_65b7053ef4fc_45 e = (.satisfied, .satisfied) ↔
      (e.applies true check_65b7053ef4fc_45.first = .yes ∧ e.happened true check_65b7053ef4fc_45.first = desired .must) ∧
      (e.applies false check_65b7053ef4fc_45.second = .yes ∧ e.happened false check_65b7053ef4fc_45.second = desired .mustNot) :=
  both_iff check_65b7053ef4fc_45 e
example : tests check_65b7053ef4fc_45 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第四十二条（节选）　教师应当取得国家规定的教师资格。学校不得使用未取得教师资格的人员从事教育教学工作。
先义务后禁止分句核对
-/
def check_a3325c4dc336_42 : Rule :=
  ⟨⟨"教师", .must, "取得国家规定的教师资格"⟩, ⟨"学校", .mustNot, "使用未取得教师资格的人员从事教育教学工作"⟩⟩
theorem rule_a3325c4dc336_42 (e : Evidence) :
    review check_a3325c4dc336_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a3325c4dc336_42.first = .yes ∧ e.happened true check_a3325c4dc336_42.first = desired .must) ∧
      (e.applies false check_a3325c4dc336_42.second = .yes ∧ e.happened false check_a3325c4dc336_42.second = desired .mustNot) :=
  both_iff check_a3325c4dc336_42 e
example : tests check_a3325c4dc336_42 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十三条（节选）　勘察、设计单位应当在建设工程施工前进行施工图纸技术交底，在施工现场设立代表处或者派驻代表，及时处理施工中出现的与勘察、设计相关的技术问题，作好后期服务。勘察、设计单位应当在工程竣工验收时，对工程主要技术指标的完成情况是否满足勘察、设计要求提出评价意见。
两项义务分句核对
-/
def check_847767d81c15_23 : Rule :=
  ⟨⟨"勘察、设计单位", .must, "在建设工程施工前进行施工图纸技术交底，在施工现场设立代表处或者派驻代表，及时处理施工中出现的与勘察、设计相关的技术问题，作好后期服务"⟩, ⟨"勘察、设计单位", .must, "在工程竣工验收时，对工程主要技术指标的完成情况是否满足勘察、设计要求提出评价意见"⟩⟩
theorem rule_847767d81c15_23 (e : Evidence) :
    review check_847767d81c15_23 e = (.satisfied, .satisfied) ↔
      (e.applies true check_847767d81c15_23.first = .yes ∧ e.happened true check_847767d81c15_23.first = desired .must) ∧
      (e.applies false check_847767d81c15_23.second = .yes ∧ e.happened false check_847767d81c15_23.second = desired .must) :=
  both_iff check_847767d81c15_23 e
example : tests check_847767d81c15_23 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十一条（节选）　各级人民政府应当保障各类市场主体依法平等使用资金、技术、人力资源、数据资源、土地使用权、水电气网及其他自然资源等生产要素和公共服务资源，对各类市场主体平等适用国家和本省支持发展的政策，不得制定或者实施歧视性政策措施。
先义务后禁止分句核对
-/
def check_dfdc5c01499e_11 : Rule :=
  ⟨⟨"各级人民政府", .must, "保障各类市场主体依法平等使用资金、技术、人力资源、数据资源、土地使用权、水电气网及其他自然资源等生产要素和公共服务资源，对各类市场主体平等适用国家和本省支持发展的政策"⟩, ⟨"各级人民政府", .mustNot, "制定或者实施歧视性政策措施"⟩⟩
theorem rule_dfdc5c01499e_11 (e : Evidence) :
    review check_dfdc5c01499e_11 e = (.satisfied, .satisfied) ↔
      (e.applies true check_dfdc5c01499e_11.first = .yes ∧ e.happened true check_dfdc5c01499e_11.first = desired .must) ∧
      (e.applies false check_dfdc5c01499e_11.second = .yes ∧ e.happened false check_dfdc5c01499e_11.second = desired .mustNot) :=
  both_iff check_dfdc5c01499e_11 e
example : tests check_dfdc5c01499e_11 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第三十一条（节选）　城市公共交通车辆驾驶人应当持相应的从业资格证，并按照有关规定办理注册手续后方可驾驶城市公共交通车辆。市、州客运管理机构应当组织城市公共交通车辆驾驶人从业资格考试，考试内容包括城市公共交通法律法规、职业道德、安全运营、应急救护、交通路线。
两项义务分句核对
-/
def check_92abd2f60118_31 : Rule :=
  ⟨⟨"城市公共交通车辆驾驶人", .must, "持相应的从业资格证，并按照有关规定办理注册手续后方可驾驶城市公共交通车辆"⟩, ⟨"市、州客运管理机构", .must, "组织城市公共交通车辆驾驶人从业资格考试，考试内容包括城市公共交通法律法规、职业道德、安全运营、应急救护、交通路线"⟩⟩
theorem rule_92abd2f60118_31 (e : Evidence) :
    review check_92abd2f60118_31 e = (.satisfied, .satisfied) ↔
      (e.applies true check_92abd2f60118_31.first = .yes ∧ e.happened true check_92abd2f60118_31.first = desired .must) ∧
      (e.applies false check_92abd2f60118_31.second = .yes ∧ e.happened false check_92abd2f60118_31.second = desired .must) :=
  both_iff check_92abd2f60118_31 e
example : tests check_92abd2f60118_31 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十八条（节选）　学生应当遵守法律法规、学校的规章制度和纪律，服从学校的教育和管理，学习安全知识，增强自我保护意识，不得参加赌博、吸毒、酗酒、威胁勒索、打架斗殴等可能危及自身或者他人人身安全的活动。
先义务后禁止分句核对
-/
def check_df810be7c986_18 : Rule :=
  ⟨⟨"学生", .must, "遵守法律法规、学校的规章制度和纪律，服从学校的教育和管理，学习安全知识，增强自我保护意识"⟩, ⟨"学生", .mustNot, "参加赌博、吸毒、酗酒、威胁勒索、打架斗殴等可能危及自身或者他人人身安全的活动"⟩⟩
theorem rule_df810be7c986_18 (e : Evidence) :
    review check_df810be7c986_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_df810be7c986_18.first = .yes ∧ e.happened true check_df810be7c986_18.first = desired .must) ∧
      (e.applies false check_df810be7c986_18.second = .yes ∧ e.happened false check_df810be7c986_18.second = desired .mustNot) :=
  both_iff check_df810be7c986_18 e
example : tests check_df810be7c986_18 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第二十一条（节选）　归侨、侨眷职工所在单位应当依法为归侨、侨眷职工缴纳社会保险费；各级社会保险机构应当按照规定给归侨、侨眷职工兑现社会保险待遇。
两项义务分句核对
-/
def check_a0ab15c35129_21 : Rule :=
  ⟨⟨"归侨、侨眷职工所在单位", .must, "依法为归侨、侨眷职工缴纳社会保险费"⟩, ⟨"各级社会保险机构", .must, "按照规定给归侨、侨眷职工兑现社会保险待遇"⟩⟩
theorem rule_a0ab15c35129_21 (e : Evidence) :
    review check_a0ab15c35129_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_a0ab15c35129_21.first = .yes ∧ e.happened true check_a0ab15c35129_21.first = desired .must) ∧
      (e.applies false check_a0ab15c35129_21.second = .yes ∧ e.happened false check_a0ab15c35129_21.second = desired .must) :=
  both_iff check_a0ab15c35129_21 e
example : tests check_a0ab15c35129_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第二十七条（节选）　用人单位应当保障残疾职工的合法权益，根据残疾职工自身特点安排适当的工种和岗位，提供适应其身体状况的劳动条件和劳动保护，不得以职工身体残疾为由解除、终止劳动合同。
先义务后禁止分句核对
-/
def check_0cb752a9e8f6_27 : Rule :=
  ⟨⟨"用人单位", .must, "保障残疾职工的合法权益，根据残疾职工自身特点安排适当的工种和岗位，提供适应其身体状况的劳动条件和劳动保护"⟩, ⟨"用人单位", .mustNot, "以职工身体残疾为由解除、终止劳动合同"⟩⟩
theorem rule_0cb752a9e8f6_27 (e : Evidence) :
    review check_0cb752a9e8f6_27 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0cb752a9e8f6_27.first = .yes ∧ e.happened true check_0cb752a9e8f6_27.first = desired .must) ∧
      (e.applies false check_0cb752a9e8f6_27.second = .yes ∧ e.happened false check_0cb752a9e8f6_27.second = desired .mustNot) :=
  both_iff check_0cb752a9e8f6_27 e
example : tests check_0cb752a9e8f6_27 =
    [.satisfied, .forbidden, .missing, .satisfied, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第二十六条（节选）　电信业务经营者应当按照相关规定发送公益法治宣传信息。公共交通经营者应当利用相关信息平台开展法治宣传教育。
两项义务分句核对
-/
def check_5b26eb0e5cc7_26 : Rule :=
  ⟨⟨"电信业务经营者", .must, "按照相关规定发送公益法治宣传信息"⟩, ⟨"公共交通经营者", .must, "利用相关信息平台开展法治宣传教育"⟩⟩
theorem rule_5b26eb0e5cc7_26 (e : Evidence) :
    review check_5b26eb0e5cc7_26 e = (.satisfied, .satisfied) ↔
      (e.applies true check_5b26eb0e5cc7_26.first = .yes ∧ e.happened true check_5b26eb0e5cc7_26.first = desired .must) ∧
      (e.applies false check_5b26eb0e5cc7_26.second = .yes ∧ e.happened false check_5b26eb0e5cc7_26.second = desired .must) :=
  both_iff check_5b26eb0e5cc7_26 e
example : tests check_5b26eb0e5cc7_26 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第十八条（节选）　生态环境监测机构应当使用符合法律、行政法规规定和国家标准的监测设备，遵守监测规范。生态环境监测机构应当对原始监测记录和报告归档留存，保证其具有可追溯性。
两项义务分句核对
-/
def check_99ecb89ee271_18 : Rule :=
  ⟨⟨"生态环境监测机构", .must, "使用符合法律、行政法规规定和国家标准的监测设备，遵守监测规范"⟩, ⟨"生态环境监测机构", .must, "对原始监测记录和报告归档留存，保证其具有可追溯性"⟩⟩
theorem rule_99ecb89ee271_18 (e : Evidence) :
    review check_99ecb89ee271_18 e = (.satisfied, .satisfied) ↔
      (e.applies true check_99ecb89ee271_18.first = .yes ∧ e.happened true check_99ecb89ee271_18.first = desired .must) ∧
      (e.applies false check_99ecb89ee271_18.second = .yes ∧ e.happened false check_99ecb89ee271_18.second = desired .must) :=
  both_iff check_99ecb89ee271_18 e
example : tests check_99ecb89ee271_18 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第四十二条（节选）　实施电梯安装、改造或者重大修理的施工单位应当按照规定在履行告知后、开始施工前向检验检测机构申请监督检验；电梯使用单位应当在法律规定的时限内向检验检测机构申请定期检验。
两项义务分句核对
-/
def check_66b9ba44518c_42 : Rule :=
  ⟨⟨"实施电梯安装、改造或者重大修理的施工单位", .must, "按照规定在履行告知后、开始施工前向检验检测机构申请监督检验"⟩, ⟨"电梯使用单位", .must, "在法律规定的时限内向检验检测机构申请定期检验"⟩⟩
theorem rule_66b9ba44518c_42 (e : Evidence) :
    review check_66b9ba44518c_42 e = (.satisfied, .satisfied) ↔
      (e.applies true check_66b9ba44518c_42.first = .yes ∧ e.happened true check_66b9ba44518c_42.first = desired .must) ∧
      (e.applies false check_66b9ba44518c_42.second = .yes ∧ e.happened false check_66b9ba44518c_42.second = desired .must) :=
  both_iff check_66b9ba44518c_42 e
example : tests check_66b9ba44518c_42 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十八条（节选）　自然资源、住房城乡建设等部门应当为住房恢复重建或者修缮提供技术支持。应急部门应当核实本行政区域内受灾民房恢复重建的救助对象，根据救助对象的受灾情况分类救助。
两项义务分句核对
-/
def check_46c6e8b741f1_58 : Rule :=
  ⟨⟨"自然资源、住房城乡建设等部门", .must, "为住房恢复重建或者修缮提供技术支持"⟩, ⟨"应急部门", .must, "核实本行政区域内受灾民房恢复重建的救助对象，根据救助对象的受灾情况分类救助"⟩⟩
theorem rule_46c6e8b741f1_58 (e : Evidence) :
    review check_46c6e8b741f1_58 e = (.satisfied, .satisfied) ↔
      (e.applies true check_46c6e8b741f1_58.first = .yes ∧ e.happened true check_46c6e8b741f1_58.first = desired .must) ∧
      (e.applies false check_46c6e8b741f1_58.second = .yes ∧ e.happened false check_46c6e8b741f1_58.second = desired .must) :=
  both_iff check_46c6e8b741f1_58 e
example : tests check_46c6e8b741f1_58 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《贵州省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d071a1cbd
原文节选
第十四条（节选）　饮食或者服务业的经营者应当使用国家法定计量单位进行结算。饮食或者服务业的经营者应当明示主要食品原料或者服务内容的结算量值，并配备和使用与其经营项目相适应的计量器具。
两项义务分句核对
-/
def check_ecb8dece76b6_14 : Rule :=
  ⟨⟨"饮食或者服务业的经营者", .must, "使用国家法定计量单位进行结算"⟩, ⟨"饮食或者服务业的经营者", .must, "明示主要食品原料或者服务内容的结算量值，并配备和使用与其经营项目相适应的计量器具"⟩⟩
theorem rule_ecb8dece76b6_14 (e : Evidence) :
    review check_ecb8dece76b6_14 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ecb8dece76b6_14.first = .yes ∧ e.happened true check_ecb8dece76b6_14.first = desired .must) ∧
      (e.applies false check_ecb8dece76b6_14.second = .yes ∧ e.happened false check_ecb8dece76b6_14.second = desired .must) :=
  both_iff check_ecb8dece76b6_14 e
example : tests check_ecb8dece76b6_14 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第四十条（节选）　运营车辆已依法配备无线通讯调度设备的，经营者应当将无线通讯调度设备及其频率报公共客运管理机构登记备案，并保持设备处于良好的工作状态。
并列行为核对
-/
def check_186f49e2f736_40 : Rule := ⟨"运营车辆已依法配备无线通讯调度设备的，经营者", "将无线通讯调度设备及其频率报公共客运管理机构登记备案", .none, "保持设备处于良好的工作状态"⟩
theorem rule_186f49e2f736_40 (e : Evidence) :
    review check_186f49e2f736_40 e = .met ↔ fulfilled check_186f49e2f736_40 e :=
  met_iff check_186f49e2f736_40 e
example : tests check_186f49e2f736_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第十四条（节选）　在地下管线工程竣工验收前，市城市建设档案馆应当加强对地下管线工程档案收集、整理工作的业务指导，并对技术档案和施工管理资料的完整性出具书面意见，
并列行为核对
-/
def check_d5d0d0730aab_14 : Rule := ⟨"在地下管线工程竣工验收前，市城市建设档案馆", "加强对地下管线工程档案收集、整理工作的业务指导", .none, "对技术档案和施工管理资料的完整性出具书面意见"⟩
theorem rule_d5d0d0730aab_14 (e : Evidence) :
    review check_d5d0d0730aab_14 e = .met ↔ fulfilled check_d5d0d0730aab_14 e :=
  met_iff check_d5d0d0730aab_14 e
example : tests check_d5d0d0730aab_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
原文节选
第二十条（节选）　地下管线工程在覆土前，地下管线建设单位应当委托相应资质的测绘单位及时进行覆土前测量，形成准确、完整的测量数据文件和管线测量图，并记录地下管线类别、材质、管径等基本属性特征信息。
并列行为核对
-/
def check_526bc4b7236d_20 : Rule := ⟨"地下管线工程在覆土前，地下管线建设单位", "委托相应资质的测绘单位及时进行覆土前测量，形成准确、完整的测量数据文件和管线测量图", .none, "记录地下管线类别、材质、管径等基本属性特征信息"⟩
theorem rule_526bc4b7236d_20 (e : Evidence) :
    review check_526bc4b7236d_20 e = .met ↔ fulfilled check_526bc4b7236d_20 e :=
  met_iff check_526bc4b7236d_20 e
example : tests check_526bc4b7236d_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十条（节选）　市容环境卫生行政管理部门应当对市容环境卫生责任区进行日常检查，及时处理投拆和举报，并反馈处理情况。
并列行为核对
-/
def check_010ccf4d1ae8_10 : Rule := ⟨"市容环境卫生行政管理部门", "对市容环境卫生责任区进行日常检查，及时处理投拆和举报", .none, "反馈处理情况"⟩
theorem rule_010ccf4d1ae8_10 (e : Evidence) :
    review check_010ccf4d1ae8_10 e = .met ↔ fulfilled check_010ccf4d1ae8_10 e :=
  met_iff check_010ccf4d1ae8_10 e
example : tests check_010ccf4d1ae8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第十八条（节选）　工程建设项目应当按规定的绿地率安排配套绿化建设资金，并在工程建设项目投资中统一安排，
并列行为核对
-/
def check_d1bb891ad64f_18 : Rule := ⟨"工程建设项目", "按规定的绿地率安排配套绿化建设资金", .none, "在工程建设项目投资中统一安排"⟩
theorem rule_d1bb891ad64f_18 (e : Evidence) :
    review check_d1bb891ad64f_18 e = .met ↔ fulfilled check_d1bb891ad64f_18 e :=
  met_iff check_d1bb891ad64f_18 e
example : tests check_d1bb891ad64f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
原文节选
第八条（节选）　慈善公募募捐人应当建立募集财产管理和使用情况跟踪核查、评估、反馈等工作制度，并向社会公开。
并列公开核对
-/
def check_34afc8529bbb_8 : Rule := ⟨"慈善公募募捐人", "建立募集财产管理和使用情况跟踪核查、评估、反馈等工作制度", .audience "向社会", "公开"⟩
theorem rule_34afc8529bbb_8 (e : Evidence) :
    review check_34afc8529bbb_8 e = .met ↔ fulfilled check_34afc8529bbb_8 e :=
  met_iff check_34afc8529bbb_8 e
example : tests check_34afc8529bbb_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第五条（节选）　综合档案馆、专门档案馆应当依法向社会开放档案，并采取各种形式研究、开发档案资源，
并列行为核对
-/
def check_d59dc1d78fec_5 : Rule := ⟨"综合档案馆、专门档案馆", "依法向社会开放档案", .none, "采取各种形式研究、开发档案资源"⟩
theorem rule_d59dc1d78fec_5 (e : Evidence) :
    review check_d59dc1d78fec_5 e = .met ↔ fulfilled check_d59dc1d78fec_5 e :=
  met_iff check_d59dc1d78fec_5 e
example : tests check_d59dc1d78fec_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第十三条（节选）　新建、改建、扩建殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬设施，应当符合本市殡葬设施建设专项规划和法律法规规定的其他条件，并依法办理相关手续。
并列依据核对
-/
def check_7017398b2769_13 : Rule := ⟨"新建、改建、扩建殡仪馆、公墓、骨灰堂、殡仪服务站等殡葬设施，", "符合本市殡葬设施建设专项规划和法律法规规定的其他条件", .legalBasis "依法", "办理相关手续"⟩
theorem rule_7017398b2769_13 (e : Evidence) :
    review check_7017398b2769_13 e = .met ↔ fulfilled check_7017398b2769_13 e :=
  met_iff check_7017398b2769_13 e
example : tests check_7017398b2769_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第三十二条（节选）　沩山风景名胜区景区（景点）应当为景区内村（居）民的生产生活提供便利，并按照有关规定对老年人、现役军人、残疾人、在校学生等实行门票优惠。
并列行为核对
-/
def check_169b04385274_32 : Rule := ⟨"沩山风景名胜区景区（景点）", "为景区内村（居）民的生产生活提供便利", .none, "按照有关规定对老年人、现役军人、残疾人、在校学生等实行门票优惠"⟩
theorem rule_169b04385274_32 (e : Evidence) :
    review check_169b04385274_32 e = .met ↔ fulfilled check_169b04385274_32 e :=
  met_iff check_169b04385274_32 e
example : tests check_169b04385274_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
原文节选
第十条（节选）　灰汤地热资源探矿权人必须在勘查许可证规定的勘查范围内开展地热资源勘查活动，接受地质矿产主管部门的监督、检查，并如实提供相关资料。
并列方式核对
-/
def check_6e79316bbad8_10 : Rule := ⟨"灰汤地热资源探矿权人", "在勘查许可证规定的勘查范围内开展地热资源勘查活动，接受地质矿产主管部门的监督、检查", .form "如实", "提供相关资料"⟩
theorem rule_6e79316bbad8_10 (e : Evidence) :
    review check_6e79316bbad8_10 e = .met ↔ fulfilled check_6e79316bbad8_10 e :=
  met_iff check_6e79316bbad8_10 e
example : tests check_6e79316bbad8_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .detailMissing,
     .pending, .outside, .pending, .pending] := by rfl

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
原文节选
第七条（节选）　燃气专项规划应当对本行政区域内的燃气气源和种类、市政燃气管网、各类燃气场站设施布局、建设规模、建设时序、建设用地，燃气设施保护范围，燃气供应和安全保障措施等作出安排，并对瓶装液化石油气经营活动提出管理规范、供应要求和安全保障等专项措施。
并列行为核对
-/
def check_a17f0c8551a5_7 : Rule := ⟨"燃气专项规划", "对本行政区域内的燃气气源和种类、市政燃气管网、各类燃气场站设施布局、建设规模、建设时序、建设用地，燃气设施保护范围，燃气供应和安全保障措施等作出安排", .none, "对瓶装液化石油气经营活动提出管理规范、供应要求和安全保障等专项措施"⟩
theorem rule_a17f0c8551a5_7 (e : Evidence) :
    review check_a17f0c8551a5_7 e = .met ↔ fulfilled check_a17f0c8551a5_7 e :=
  met_iff check_a17f0c8551a5_7 e
example : tests check_a17f0c8551a5_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
原文节选
第二十二条（节选）　乘车人应当注意自动驾驶汽车车内安全提示，并遵守乘车安全规则。
并列行为核对
-/
def check_4f34282a3343_22 : Rule := ⟨"乘车人", "注意自动驾驶汽车车内安全提示", .none, "遵守乘车安全规则"⟩
theorem rule_4f34282a3343_22 (e : Evidence) :
    review check_4f34282a3343_22 e = .met ↔ fulfilled check_4f34282a3343_22 e :=
  met_iff check_4f34282a3343_22 e
example : tests check_4f34282a3343_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

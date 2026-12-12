import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第四条（节选）　县（市、区）人民政府应当明确街道办事处、乡镇人民政府承担指导和监督住宅物业管理活动的工作机构和人员，保障工作经费。
并列两项任务
-/
def check_704841aea4cf_4 : Rule := ⟨"县（市、区）人民政府", "明确街道办事处、乡镇人民政府承担指导和监督住宅物业管理活动的工作机构和人员", "保障工作经费", []⟩
theorem rule_704841aea4cf_4 (x : Record) :
    review check_704841aea4cf_4 x = .missing ↔ gap check_704841aea4cf_4 x :=
  missing_iff check_704841aea4cf_4 x
example : tests check_704841aea4cf_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb44c75012c0
原文节选
第五条（节选）　市政、规划、公安机关交通、行政审批、生态环境等管理部门应当建立联动机制，加强与城市燃气、供热、供电、供水、通信、有线电视、交通标志等管线单位的协调沟通，研究新建、改建、扩建城市道路管线的规划、设计、建设和年度挖掘计划的编制，协调解决城市道路挖掘中的重大问题。
并列四项任务
-/
def check_05e8330a2d58_5 : Rule := ⟨"市政、规划、公安机关交通、行政审批、生态环境等管理部门", "建立联动机制", "加强与城市燃气、供热、供电、供水、通信、有线电视、交通标志等管线单位的协调沟通", ["研究新建、改建、扩建城市道路管线的规划、设计、建设和年度挖掘计划的编制", "协调解决城市道路挖掘中的重大问题"]⟩
theorem rule_05e8330a2d58_5 (x : Record) :
    review check_05e8330a2d58_5 x = .missing ↔ gap check_05e8330a2d58_5 x :=
  missing_iff check_05e8330a2d58_5 x
example : tests check_05e8330a2d58_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十条（节选）　市人民政府应当建立大气污染物预警机制，完善应急预防措施；
并列两项任务
-/
def check_b0b99f4349c8_10 : Rule := ⟨"市人民政府", "建立大气污染物预警机制", "完善应急预防措施", []⟩
theorem rule_b0b99f4349c8_10 (x : Record) :
    review check_b0b99f4349c8_10 x = .missing ↔ gap check_b0b99f4349c8_10 x :=
  missing_iff check_b0b99f4349c8_10 x
example : tests check_b0b99f4349c8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第四条（节选）　市、县（市、区）精神文明建设指导委员会应当建立工作协调机制，统筹推进本行政区域内的文明行为促进工作；
并列两项任务
-/
def check_bc072e6bf9dd_4 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", "建立工作协调机制", "统筹推进本行政区域内的文明行为促进工作", []⟩
theorem rule_bc072e6bf9dd_4 (x : Record) :
    review check_bc072e6bf9dd_4 x = .missing ↔ gap check_bc072e6bf9dd_4 x :=
  missing_iff check_bc072e6bf9dd_4 x
example : tests check_bc072e6bf9dd_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十条（节选）　市、县（市、区）精神文明建设指导委员会应当定期组织开展文明指数测评和年度文明行为社会调查，做好民意征集和测评工作。
并列两项任务
-/
def check_bc072e6bf9dd_30 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", "定期组织开展文明指数测评和年度文明行为社会调查", "做好民意征集和测评工作", []⟩
theorem rule_bc072e6bf9dd_30 (x : Record) :
    review check_bc072e6bf9dd_30 x = .missing ↔ gap check_bc072e6bf9dd_30 x :=
  missing_iff check_bc072e6bf9dd_30 x
example : tests check_bc072e6bf9dd_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三十七条（节选）　有关部门应当建立健全联合执法机制，开展联合执法和重点整治。
并列两项任务
-/
def check_bc072e6bf9dd_37 : Rule := ⟨"有关部门", "建立健全联合执法机制", "开展联合执法和重点整治", []⟩
theorem rule_bc072e6bf9dd_37 (x : Record) :
    review check_bc072e6bf9dd_37 x = .missing ↔ gap check_bc072e6bf9dd_37 x :=
  missing_iff check_bc072e6bf9dd_37 x
example : tests check_bc072e6bf9dd_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市柳林泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e03f6baf
原文节选
第十六条（节选）　市、县（区）人民政府应当建立长效机制，采取水土保持、绿化造林、工程补水等措施涵养水源；
并列两项任务
-/
def check_df5ebb7a5476_16 : Rule := ⟨"市、县（区）人民政府", "建立长效机制", "采取水土保持、绿化造林、工程补水等措施涵养水源", []⟩
theorem rule_df5ebb7a5476_16 (x : Record) :
    review check_df5ebb7a5476_16 x = .missing ↔ gap check_df5ebb7a5476_16 x :=
  missing_iff check_df5ebb7a5476_16 x
example : tests check_df5ebb7a5476_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市横泉水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e013b5281666
原文节选
第四条（节选）　市人民政府应当履行水源保护和管理职责，建立完善水源保护责任体系和工作推进机制；
并列两项任务
-/
def check_d1f860fe7ac5_4 : Rule := ⟨"市人民政府", "履行水源保护和管理职责", "建立完善水源保护责任体系和工作推进机制", []⟩
theorem rule_d1f860fe7ac5_4 (x : Record) :
    review check_d1f860fe7ac5_4 x = .missing ↔ gap check_d1f860fe7ac5_4 x :=
  missing_iff check_d1f860fe7ac5_4 x
example : tests check_d1f860fe7ac5_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa01994c4d4bdf68f6
原文节选
第二十七条（节选）　市、县（市、区）人民政府水行政主管部门应当开展淤地坝风险隐患排查，组织实施病险淤地坝除险加固和老旧淤地坝提升改造工程。
并列两项任务
-/
def check_c433522ff25f_27 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", "开展淤地坝风险隐患排查", "组织实施病险淤地坝除险加固和老旧淤地坝提升改造工程", []⟩
theorem rule_c433522ff25f_27 (x : Record) :
    review check_c433522ff25f_27 x = .missing ↔ gap check_c433522ff25f_27 x :=
  missing_iff check_c433522ff25f_27 x
example : tests check_c433522ff25f_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门应当建立联席会议、信息共享、事情通报、联合惩戒等制度，建立健全水环境质量和水污染源监测预警机制，提高水污染防控能力。
并列三项任务
-/
def check_f9920f949fbf_12 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "建立联席会议、信息共享、事情通报、联合惩戒等制度", "建立健全水环境质量和水污染源监测预警机制", ["提高水污染防控能力"]⟩
theorem rule_f9920f949fbf_12 (x : Record) :
    review check_f9920f949fbf_12 x = .missing ↔ gap check_f9920f949fbf_12 x :=
  missing_iff check_f9920f949fbf_12 x
example : tests check_f9920f949fbf_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第九条（节选）　市、县（市、区）人民政府水行政主管部门应当建立河道监督管理制度，加强对河道的治理、保护、利用和管理情况的监督检查。
并列两项任务
-/
def check_18b4a453138b_9 : Rule := ⟨"市、县（市、区）人民政府水行政主管部门", "建立河道监督管理制度", "加强对河道的治理、保护、利用和管理情况的监督检查", []⟩
theorem rule_18b4a453138b_9 (x : Record) :
    review check_18b4a453138b_9 x = .missing ↔ gap check_18b4a453138b_9 x :=
  missing_iff check_18b4a453138b_9 x
example : tests check_18b4a453138b_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第十四条（节选）　市、县（市、区）人民政府应当加强河道流域生态环境综合治理，采取水土保持、绿化造林、生态修复等措施涵养水源；
并列两项任务
-/
def check_18b4a453138b_14 : Rule := ⟨"市、县（市、区）人民政府", "加强河道流域生态环境综合治理", "采取水土保持、绿化造林、生态修复等措施涵养水源", []⟩
theorem rule_18b4a453138b_14 (x : Record) :
    review check_18b4a453138b_14 x = .missing ↔ gap check_18b4a453138b_14 x :=
  missing_iff check_18b4a453138b_14 x
example : tests check_18b4a453138b_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三十一条（节选）　水行政、生态环境主管部门应当加强河道监测设施建设和管理维护，运用信息化手段开展河道水质、水量、水环境、水生态及涉河活动的监测监控。
并列两项任务
-/
def check_18b4a453138b_31 : Rule := ⟨"水行政、生态环境主管部门", "加强河道监测设施建设和管理维护", "运用信息化手段开展河道水质、水量、水环境、水生态及涉河活动的监测监控", []⟩
theorem rule_18b4a453138b_31 (x : Record) :
    review check_18b4a453138b_31 x = .missing ↔ gap check_18b4a453138b_31 x :=
  missing_iff check_18b4a453138b_31 x
example : tests check_18b4a453138b_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb3d1ae0129d
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立由公安机关交通管理、市场监督管理、城乡规划、住房与城乡建设、城市管理、交通运输、应急管理等部门共同参与的联席会议制度，协调解决电动自行车管理中的有关重大问题。
并列两项任务
-/
def check_a5576143d476_7 : Rule := ⟨"市、县（市、区）人民政府", "建立由公安机关交通管理、市场监督管理、城乡规划、住房与城乡建设、城市管理、交通运输、应急管理等部门共同参与的联席会议制度", "协调解决电动自行车管理中的有关重大问题", []⟩
theorem rule_a5576143d476_7 (x : Record) :
    review check_a5576143d476_7 x = .missing ↔ gap check_a5576143d476_7 x :=
  missing_iff check_a5576143d476_7 x
example : tests check_a5576143d476_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169faaa22156fcd
原文节选
第七条（节选）　电梯行业协会应当加强行业自律，推进诚信体系建设；
并列两项任务
-/
def check_b33ce7ed29b7_7 : Rule := ⟨"电梯行业协会", "加强行业自律", "推进诚信体系建设", []⟩
theorem rule_b33ce7ed29b7_7 (x : Record) :
    review check_b33ce7ed29b7_7 x = .missing ↔ gap check_b33ce7ed29b7_7 x :=
  missing_iff check_b33ce7ed29b7_7 x
example : tests check_b33ce7ed29b7_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第十二条（节选）　县人民政府应当公布分级保护范围，设立标志；
并列两项任务
-/
def check_f835dac31e6c_12 : Rule := ⟨"县人民政府", "公布分级保护范围", "设立标志", []⟩
theorem rule_f835dac31e6c_12 (x : Record) :
    review check_f835dac31e6c_12 x = .missing ↔ gap check_f835dac31e6c_12 x :=
  missing_iff check_f835dac31e6c_12 x
example : tests check_f835dac31e6c_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市碛口古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e0338a5016bc
原文节选
第二十一条（节选）　县人民政府应当建立古镇保护发展项目库，统筹开发利用已纳入本行政区域内的各类历史文化资源；
并列两项任务
-/
def check_f835dac31e6c_21 : Rule := ⟨"县人民政府", "建立古镇保护发展项目库", "统筹开发利用已纳入本行政区域内的各类历史文化资源", []⟩
theorem rule_f835dac31e6c_21 (x : Record) :
    review check_f835dac31e6c_21 x = .missing ↔ gap check_f835dac31e6c_21 x :=
  missing_iff check_f835dac31e6c_21 x
example : tests check_f835dac31e6c_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十五条（节选）　市、县（市、区）人民政府林草主管部门应当建立禁牧休牧巡查制度和情况通报制度，加强监督检查；
并列两项任务
-/
def check_8d38ffc76a67_15 : Rule := ⟨"市、县（市、区）人民政府林草主管部门", "建立禁牧休牧巡查制度和情况通报制度", "加强监督检查", []⟩
theorem rule_8d38ffc76a67_15 (x : Record) :
    review check_8d38ffc76a67_15 x = .missing ↔ gap check_8d38ffc76a67_15 x :=
  missing_iff check_8d38ffc76a67_15 x
example : tests check_8d38ffc76a67_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd3a4833559ad
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当加强禁牧休牧区域内农村产业结构调整，引导、扶持适宜当地发展的绿色产业，促进农民增收和当地经济发展。
并列三项任务
-/
def check_8d38ffc76a67_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "加强禁牧休牧区域内农村产业结构调整", "引导、扶持适宜当地发展的绿色产业", ["促进农民增收和当地经济发展"]⟩
theorem rule_8d38ffc76a67_17 (x : Record) :
    review check_8d38ffc76a67_17 x = .missing ↔ gap check_8d38ffc76a67_17 x :=
  missing_iff check_8d38ffc76a67_17 x
example : tests check_8d38ffc76a67_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《吕梁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828dd786bab
原文节选
第十条（节选）　市、县（市、区）文化主管部门应当加强对非物质文化遗产传承工作的监督检查，建立年度绩效考核机制以及项目保护单位、代表性传承人退出机制。
并列两项任务
-/
def check_ee9e0fdf7f8b_10 : Rule := ⟨"市、县（市、区）文化主管部门", "加强对非物质文化遗产传承工作的监督检查", "建立年度绩效考核机制以及项目保护单位、代表性传承人退出机制", []⟩
theorem rule_ee9e0fdf7f8b_10 (x : Record) :
    review check_ee9e0fdf7f8b_10 x = .missing ↔ gap check_ee9e0fdf7f8b_10 x :=
  missing_iff check_ee9e0fdf7f8b_10 x
example : tests check_ee9e0fdf7f8b_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

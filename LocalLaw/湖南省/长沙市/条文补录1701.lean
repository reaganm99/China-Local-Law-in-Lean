import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《长沙市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad87bed31c67
原文节选
第五十八条（节选）　常务委员会应当加强基层立法联系点建设，
加强工作
-/
def check_d3f3ca786257_58 : Rule := ⟨"常务委员会", .strengthen, "基层立法联系点建设"⟩
theorem rule_d3f3ca786257_58 (e : Evidence) :
    review check_d3f3ca786257_58 e = .missing ↔ gap check_d3f3ca786257_58 e :=
  gap_iff check_d3f3ca786257_58 e
example : tests check_d3f3ca786257_58 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第四条（节选）　市、区县（市）人民政府应当加强对村民住宅建设管理工作的领导，
加强工作
-/
def check_3b7e8ad42dc8_4 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对村民住宅建设管理工作的领导"⟩
theorem rule_3b7e8ad42dc8_4 (e : Evidence) :
    review check_3b7e8ad42dc8_4 e = .missing ↔ gap check_3b7e8ad42dc8_4 e :=
  gap_iff check_3b7e8ad42dc8_4 e
example : tests check_3b7e8ad42dc8_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
原文节选
第二十一条（节选）　市人民政府应当组织对龙伏镇新开村、榔梨镇、铜官镇、文家市镇等著名村镇的历史文化进行挖掘和整理，
组织活动
-/
def check_8cd18d6a2722_21 : Rule := ⟨"市人民政府", .organize, "对龙伏镇新开村、榔梨镇、铜官镇、文家市镇等著名村镇的历史文化进行挖掘和整理"⟩
theorem rule_8cd18d6a2722_21 (e : Evidence) :
    review check_8cd18d6a2722_21 e = .missing ↔ gap check_8cd18d6a2722_21 e :=
  gap_iff check_8cd18d6a2722_21 e
example : tests check_8cd18d6a2722_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
原文节选
第十二条（节选）　公共设施管理责任人应当加强对公共设施的日常巡查和清洁管理，
加强工作
-/
def check_010ccf4d1ae8_12 : Rule := ⟨"公共设施管理责任人", .strengthen, "对公共设施的日常巡查和清洁管理"⟩
theorem rule_010ccf4d1ae8_12 (e : Evidence) :
    review check_010ccf4d1ae8_12 e = .missing ↔ gap check_010ccf4d1ae8_12 e :=
  gap_iff check_010ccf4d1ae8_12 e
example : tests check_010ccf4d1ae8_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第四条（节选）　市、区人民政府应当加强对城市管理工作的领导，
加强工作
-/
def check_936d43f730bf_4 : Rule := ⟨"市、区人民政府", .strengthen, "对城市管理工作的领导"⟩
theorem rule_936d43f730bf_4 (e : Evidence) :
    review check_936d43f730bf_4 e = .missing ↔ gap check_936d43f730bf_4 e :=
  gap_iff check_936d43f730bf_4 e
example : tests check_936d43f730bf_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第三十二条（节选）　财政、审计等有关部门应当加强对公共绿地养护资金使用的监督和管理。
加强工作
-/
def check_d1bb891ad64f_32 : Rule := ⟨"财政、审计等有关部门", .strengthen, "对公共绿地养护资金使用的监督和管理"⟩
theorem rule_d1bb891ad64f_32 (e : Evidence) :
    review check_d1bb891ad64f_32 e = .missing ↔ gap check_d1bb891ad64f_32 e :=
  gap_iff check_d1bb891ad64f_32 e
example : tests check_d1bb891ad64f_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
原文节选
第三十六条（节选）　市、区县（市）人民政府应当加强对山坡林地、河湖水系、湿地等自然生态区域的保护和修复，
加强工作
-/
def check_d1bb891ad64f_36 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对山坡林地、河湖水系、湿地等自然生态区域的保护和修复"⟩
theorem rule_d1bb891ad64f_36 (e : Evidence) :
    review check_d1bb891ad64f_36 e = .missing ↔ gap check_d1bb891ad64f_36 e :=
  gap_iff check_d1bb891ad64f_36 e
example : tests check_d1bb891ad64f_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第四条（节选）　长沙市人民政府应当加强对大围山区域生态和人文资源保护工作的领导，
加强工作
-/
def check_23dc8af0ed94_4 : Rule := ⟨"长沙市人民政府", .strengthen, "对大围山区域生态和人文资源保护工作的领导"⟩
theorem rule_23dc8af0ed94_4 (e : Evidence) :
    review check_23dc8af0ed94_4 e = .missing ↔ gap check_23dc8af0ed94_4 e :=
  gap_iff check_23dc8af0ed94_4 e
example : tests check_23dc8af0ed94_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第九条（节选）　浏阳市人民政府、大围山区域管理机构应当加强大围山区域生态和人文资源保护的宣传，
加强工作
-/
def check_23dc8af0ed94_9 : Rule := ⟨"浏阳市人民政府、大围山区域管理机构", .strengthen, "大围山区域生态和人文资源保护的宣传"⟩
theorem rule_23dc8af0ed94_9 (e : Evidence) :
    review check_23dc8af0ed94_9 e = .missing ↔ gap check_23dc8af0ed94_9 e :=
  gap_iff check_23dc8af0ed94_9 e
example : tests check_23dc8af0ed94_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
原文节选
第二十三条（节选）　浏阳市生态环境、水行政主管部门应当加强对浏阳河源头水域以及大围山区域其他重要水体的水环境、水资源监测。
加强工作
-/
def check_23dc8af0ed94_23 : Rule := ⟨"浏阳市生态环境、水行政主管部门", .strengthen, "对浏阳河源头水域以及大围山区域其他重要水体的水环境、水资源监测"⟩
theorem rule_23dc8af0ed94_23 (e : Evidence) :
    review check_23dc8af0ed94_23 e = .missing ↔ gap check_23dc8af0ed94_23 e :=
  gap_iff check_23dc8af0ed94_23 e
example : tests check_23dc8af0ed94_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第十四条（节选）　主管部门应当加强对有关企业事业单位、社会组织的监督、指导。
加强工作
-/
def check_0031ec4127a1_14 : Rule := ⟨"主管部门", .strengthen, "对有关企业事业单位、社会组织的监督、指导"⟩
theorem rule_0031ec4127a1_14 (e : Evidence) :
    review check_0031ec4127a1_14 e = .missing ↔ gap check_0031ec4127a1_14 e :=
  gap_iff check_0031ec4127a1_14 e
example : tests check_0031ec4127a1_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十三条（节选）　司法行政、公安、卫生健康、民政等主管部门应当加强对社区矫正对象、刑满释放人员、吸毒人员、严重精神障碍患者、流浪乞讨人员等的管理与服务。
加强工作
-/
def check_0031ec4127a1_23 : Rule := ⟨"司法行政、公安、卫生健康、民政等主管部门", .strengthen, "对社区矫正对象、刑满释放人员、吸毒人员、严重精神障碍患者、流浪乞讨人员等的管理与服务"⟩
theorem rule_0031ec4127a1_23 (e : Evidence) :
    review check_0031ec4127a1_23 e = .missing ↔ gap check_0031ec4127a1_23 e :=
  gap_iff check_0031ec4127a1_23 e
example : tests check_0031ec4127a1_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
原文节选
第二十八条（节选）　公安、交通运输等部门应当加强交通安全隐患排查整治，
加强工作
-/
def check_0031ec4127a1_28 : Rule := ⟨"公安、交通运输等部门", .strengthen, "交通安全隐患排查整治"⟩
theorem rule_0031ec4127a1_28 (e : Evidence) :
    review check_0031ec4127a1_28 e = .missing ↔ gap check_0031ec4127a1_28 e :=
  gap_iff check_0031ec4127a1_28 e
example : tests check_0031ec4127a1_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第三条（节选）　市、县（市、区）人民政府应当组织自然资源和规划等部门、土地征收实施机构和乡（镇）人民政府、街道办事处按照规定程序和要求开展土地征收补偿安置工作。
组织活动
-/
def check_c5d8a3f74220_3 : Rule := ⟨"市、县（市、区）人民政府", .organize, "自然资源和规划等部门、土地征收实施机构和乡（镇）人民政府、街道办事处按照规定程序和要求开展土地征收补偿安置工作"⟩
theorem rule_c5d8a3f74220_3 (e : Evidence) :
    review check_c5d8a3f74220_3 e = .missing ↔ gap check_c5d8a3f74220_3 e :=
  gap_iff check_c5d8a3f74220_3 e
example : tests check_c5d8a3f74220_3 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
原文节选
第二十八条（节选）　工会、共青团、妇联等群团组织应当组织开展具有群体特色的文明行为促进活动。
组织开展活动
-/
def check_e183ce488332_28 : Rule := ⟨"工会、共青团、妇联等群团组织", .organizeConduct, "具有群体特色的文明行为促进活动"⟩
theorem rule_e183ce488332_28 (e : Evidence) :
    review check_e183ce488332_28 e = .missing ↔ gap check_e183ce488332_28 e :=
  gap_iff check_e183ce488332_28 e
example : tests check_e183ce488332_28 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长沙市档案管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ea78776d44
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强档案工作，
加强工作
-/
def check_d59dc1d78fec_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "档案工作"⟩
theorem rule_d59dc1d78fec_3 (e : Evidence) :
    review check_d59dc1d78fec_3 e = .missing ↔ gap check_d59dc1d78fec_3 e :=
  gap_iff check_d59dc1d78fec_3 e
example : tests check_d59dc1d78fec_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十二条（节选）　医疗卫生机构应当加强对太平间的管理，
加强工作
-/
def check_7017398b2769_22 : Rule := ⟨"医疗卫生机构", .strengthen, "对太平间的管理"⟩
theorem rule_7017398b2769_22 (e : Evidence) :
    review check_7017398b2769_22 e = .missing ↔ gap check_7017398b2769_22 e :=
  gap_iff check_7017398b2769_22 e
example : tests check_7017398b2769_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十三条（节选）　市、区、县（市）人民政府应当加强洪水监测和预警体系建设，
加强工作
-/
def check_93c037c72ffe_13 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "洪水监测和预警体系建设"⟩
theorem rule_93c037c72ffe_13 (e : Evidence) :
    review check_93c037c72ffe_13 e = .missing ↔ gap check_93c037c72ffe_13 e :=
  gap_iff check_93c037c72ffe_13 e
example : tests check_93c037c72ffe_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十四条（节选）　市、区、县（市）人民政府应当加强污水处理回用工程建设。
加强工作
-/
def check_93c037c72ffe_14 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "污水处理回用工程建设"⟩
theorem rule_93c037c72ffe_14 (e : Evidence) :
    review check_93c037c72ffe_14 e = .missing ↔ gap check_93c037c72ffe_14 e :=
  gap_iff check_93c037c72ffe_14 e
example : tests check_93c037c72ffe_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第十六条（节选）　市、区、县（市）人民政府应当加强水资源配置及水系连通工程建设，
加强工作
-/
def check_93c037c72ffe_16 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "水资源配置及水系连通工程建设"⟩
theorem rule_93c037c72ffe_16 (e : Evidence) :
    review check_93c037c72ffe_16 e = .missing ↔ gap check_93c037c72ffe_16 e :=
  gap_iff check_93c037c72ffe_16 e
example : tests check_93c037c72ffe_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
原文节选
第三十七条（节选）　市、区、县（市）人民政府应当组织对塘坝、沟渠进行综合整治，
组织活动
-/
def check_93c037c72ffe_37 : Rule := ⟨"市、区、县（市）人民政府", .organize, "对塘坝、沟渠进行综合整治"⟩
theorem rule_93c037c72ffe_37 (e : Evidence) :
    review check_93c037c72ffe_37 e = .missing ↔ gap check_93c037c72ffe_37 e :=
  gap_iff check_93c037c72ffe_37 e
example : tests check_93c037c72ffe_37 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强本行政区域内湿地保护工作的领导，
加强工作
-/
def check_b8f0e46ee953_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "本行政区域内湿地保护工作的领导"⟩
theorem rule_b8f0e46ee953_4 (e : Evidence) :
    review check_b8f0e46ee953_4 e = .missing ↔ gap check_b8f0e46ee953_4 e :=
  gap_iff check_b8f0e46ee953_4 e
example : tests check_b8f0e46ee953_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十条（节选）　长沙市人民政府、宁乡市人民政府应当组织建设遗址博物馆等设施，
组织活动
-/
def check_fe561022b93d_30 : Rule := ⟨"长沙市人民政府、宁乡市人民政府", .organize, "建设遗址博物馆等设施"⟩
theorem rule_fe561022b93d_30 (e : Evidence) :
    review check_fe561022b93d_30 e = .missing ↔ gap check_fe561022b93d_30 e :=
  gap_iff check_fe561022b93d_30 e
example : tests check_fe561022b93d_30 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《长沙市爱国卫生工作若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfce57d943e56
原文节选
第三条（节选）　市、区县（市）人民政府应当加强对爱国卫生工作的领导，
加强工作
-/
def check_372cb2d91895_3 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对爱国卫生工作的领导"⟩
theorem rule_372cb2d91895_3 (e : Evidence) :
    review check_372cb2d91895_3 e = .missing ↔ gap check_372cb2d91895_3 e :=
  gap_iff check_372cb2d91895_3 e
example : tests check_372cb2d91895_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
原文节选
第十八条（节选）　农业农村、商务、市场监督管理等部门应当加强对果蔬生产基地、超市、农贸市场、标准化菜场等的管理，
加强工作
-/
def check_9a13eacbc090_18 : Rule := ⟨"农业农村、商务、市场监督管理等部门", .strengthen, "对果蔬生产基地、超市、农贸市场、标准化菜场等的管理"⟩
theorem rule_9a13eacbc090_18 (e : Evidence) :
    review check_9a13eacbc090_18 e = .missing ↔ gap check_9a13eacbc090_18 e :=
  gap_iff check_9a13eacbc090_18 e
example : tests check_9a13eacbc090_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第二条（节选）　市、区县（市）人民政府应当加强对知识产权保护工作的领导，
加强工作
-/
def check_ca2a12bef409_2 : Rule := ⟨"市、区县（市）人民政府", .strengthen, "对知识产权保护工作的领导"⟩
theorem rule_ca2a12bef409_2 (e : Evidence) :
    review check_ca2a12bef409_2 e = .missing ↔ gap check_ca2a12bef409_2 e :=
  gap_iff check_ca2a12bef409_2 e
example : tests check_ca2a12bef409_2 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
原文节选
第十三条（节选）　仲裁机构应当加强知识产权纠纷仲裁服务能力建设，
加强工作
-/
def check_ca2a12bef409_13 : Rule := ⟨"仲裁机构", .strengthen, "知识产权纠纷仲裁服务能力建设"⟩
theorem rule_ca2a12bef409_13 (e : Evidence) :
    review check_ca2a12bef409_13 e = .missing ↔ gap check_ca2a12bef409_13 e :=
  gap_iff check_ca2a12bef409_13 e
example : tests check_ca2a12bef409_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
原文节选
第三条（节选）　市、区、县（市）人民政府应当加强对蔬菜基地管理工作的领导，
加强工作
-/
def check_3da03c6a3dc5_3 : Rule := ⟨"市、区、县（市）人民政府", .strengthen, "对蔬菜基地管理工作的领导"⟩
theorem rule_3da03c6a3dc5_3 (e : Evidence) :
    review check_3da03c6a3dc5_3 e = .missing ↔ gap check_3da03c6a3dc5_3 e :=
  gap_iff check_3da03c6a3dc5_3 e
example : tests check_3da03c6a3dc5_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

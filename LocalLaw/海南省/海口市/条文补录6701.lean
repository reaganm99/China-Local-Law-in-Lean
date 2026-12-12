import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第十条（节选）　代表团副团长协助团长工作，受团长委托可以履行团长职责。
同一记录可选事项核对
-/
def check_7088bbed4a44_10 : Rule :=
  ⟨"代表团副团长协助团长工作，受团长委托可以", true, .actFulfill, "团长职责"⟩
theorem rule_7088bbed4a44_10 (e : Evidence) :
    review check_7088bbed4a44_10 e = .matched ↔ backed check_7088bbed4a44_10 e :=
  matched_iff check_7088bbed4a44_10 e
example : tests check_7088bbed4a44_10 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《海口市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
原文节选
第三十三条（节选）　财政经济委员会进行初步审查时，应当邀请有关的代表、专门委员会、常务委员会工作机构参加，
同一记录办理事项核对
-/
def check_7088bbed4a44_33 : Rule :=
  ⟨"财政经济委员会进行初步审查时，应当", false, .actInvite, "有关的代表、专门委员会、常务委员会工作机构参加"⟩
theorem rule_7088bbed4a44_33 (e : Evidence) :
    review check_7088bbed4a44_33 e = .matched ↔ backed check_7088bbed4a44_33 e :=
  matched_iff check_7088bbed4a44_33 e
example : tests check_7088bbed4a44_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第十九条（节选）　在公园出入口、公园内主要道路、建筑物出入口及公共厕所等处应当设置无障碍设施。
同一记录办理事项核对
-/
def check_91a3e2e534f7_19 : Rule :=
  ⟨"在公园出入口、公园内主要道路、建筑物出入口及公共厕所等处应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_91a3e2e534f7_19 (e : Evidence) :
    review check_91a3e2e534f7_19 e = .matched ↔ backed check_91a3e2e534f7_19 e :=
  matched_iff check_91a3e2e534f7_19 e
example : tests check_91a3e2e534f7_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a
原文节选
第五十四条（节选）　本市占地五十公顷以上的公园可以制定具体的管理规定进行专门保护管理。
同一记录可选事项核对
-/
def check_91a3e2e534f7_54 : Rule :=
  ⟨"本市占地五十公顷以上的公园可以", true, .actMake, "具体的管理规定进行专门保护管理"⟩
theorem rule_91a3e2e534f7_54 (e : Evidence) :
    review check_91a3e2e534f7_54 e = .matched ↔ backed check_91a3e2e534f7_54 e :=
  matched_iff check_91a3e2e534f7_54 e
example : tests check_91a3e2e534f7_54 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .unused, .unused, .unused, .unused] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_8857ef91bd5b_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_8857ef91bd5b_3 (e : Evidence) :
    review check_8857ef91bd5b_3 e = .matched ↔ backed check_8857ef91bd5b_3 e :=
  matched_iff check_8857ef91bd5b_3 e
example : tests check_8857ef91bd5b_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282722bc69d4
原文节选
第十四条（节选）　对涉及专门技术或者其他专业性强的地方性法规草案，应当听取有关科研机构和专家学者的意见。
同一记录办理事项核对
-/
def check_8857ef91bd5b_14 : Rule :=
  ⟨"对涉及专门技术或者其他专业性强的地方性法规草案，应当", false, .actHear, "有关科研机构和专家学者的意见"⟩
theorem rule_8857ef91bd5b_14 (e : Evidence) :
    review check_8857ef91bd5b_14 e = .matched ↔ backed check_8857ef91bd5b_14 e :=
  matched_iff check_8857ef91bd5b_14 e
example : tests check_8857ef91bd5b_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十六条（节选）　使用不可移动文物，必须遵守不改变文物原状和最小干预的原则，
同一记录办理事项核对
-/
def check_606fdc3be4c2_36 : Rule :=
  ⟨"使用不可移动文物，必须", false, .actObserve, "不改变文物原状和最小干预的原则"⟩
theorem rule_606fdc3be4c2_36 (e : Evidence) :
    review check_606fdc3be4c2_36 e = .matched ↔ backed check_606fdc3be4c2_36 e :=
  matched_iff check_606fdc3be4c2_36 e
example : tests check_606fdc3be4c2_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第三十条（节选）　实施规划许可，应当遵循便民的原则，
同一记录办理事项核对
-/
def check_bfbbf9ab7d58_30 : Rule :=
  ⟨"实施规划许可，应当", false, .actFollow, "便民的原则"⟩
theorem rule_bfbbf9ab7d58_30 (e : Evidence) :
    review check_bfbbf9ab7d58_30 e = .matched ↔ backed check_bfbbf9ab7d58_30 e :=
  matched_iff check_bfbbf9ab7d58_30 e
example : tests check_bfbbf9ab7d58_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
原文节选
第三条（节选）　志愿服务应当遵循自愿、无偿、平等、诚信、公开、合法的原则，
同一记录办理事项核对
-/
def check_fd2b0c6a2d57_3 : Rule :=
  ⟨"志愿服务应当", false, .actFollow, "自愿、无偿、平等、诚信、公开、合法的原则"⟩
theorem rule_fd2b0c6a2d57_3 (e : Evidence) :
    review check_fd2b0c6a2d57_3 e = .matched ↔ backed check_fd2b0c6a2d57_3 e :=
  matched_iff check_fd2b0c6a2d57_3 e
example : tests check_fd2b0c6a2d57_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第十五条（节选）　物业服务企业应当配合相关行政管理部门及其工作人员作好房屋租赁的信息采集工作，
同一记录办理事项核对
-/
def check_817aa7a2d896_15 : Rule :=
  ⟨"物业服务企业应当", false, .actAssist, "相关行政管理部门及其工作人员作好房屋租赁的信息采集工作"⟩
theorem rule_817aa7a2d896_15 (e : Evidence) :
    review check_817aa7a2d896_15 e = .matched ↔ backed check_817aa7a2d896_15 e :=
  matched_iff check_817aa7a2d896_15 e
example : tests check_817aa7a2d896_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803a66ab424a23
原文节选
第十五条（节选）　混凝土路面切缝施工应当采取喷淋、洒水等防尘措施。
同一记录办理事项核对
-/
def check_11e05a88ce23_15 : Rule :=
  ⟨"混凝土路面切缝施工应当", false, .actTake, "喷淋、洒水等防尘措施"⟩
theorem rule_11e05a88ce23_15 (e : Evidence) :
    review check_11e05a88ce23_15 e = .matched ↔ backed check_11e05a88ce23_15 e :=
  matched_iff check_11e05a88ce23_15 e
example : tests check_11e05a88ce23_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e96635f344ad2
原文节选
第三十四条（节选）　市、区人民政府及有关单位应当完善相关政策措施，
同一记录办理事项核对
-/
def check_43fca26123dc_34 : Rule :=
  ⟨"市、区人民政府及有关单位应当", false, .actImprove, "相关政策措施"⟩
theorem rule_43fca26123dc_34 (e : Evidence) :
    review check_43fca26123dc_34 e = .matched ↔ backed check_43fca26123dc_34 e :=
  matched_iff check_43fca26123dc_34 e
example : tests check_43fca26123dc_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市湾长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dece86b434c0f
原文节选
第二十条（节选）　湾长或者有关单位应当受理投诉、举报并如实登记，
同一记录办理事项核对
-/
def check_cf4085c03796_20 : Rule :=
  ⟨"湾长或者有关单位应当", false, .actAccept, "投诉、举报并如实登记"⟩
theorem rule_cf4085c03796_20 (e : Evidence) :
    review check_cf4085c03796_20 e = .matched ↔ backed check_cf4085c03796_20 e :=
  matched_iff check_cf4085c03796_20 e
example : tests check_cf4085c03796_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十三条（节选）　市林业、海洋和渔业等行政管理部门、湿地保护管理机构或者湿地管护责任单位应当组织对市级湿地公园的环境容量、景区最大承载量等进行评估，
同一记录办理事项核对
-/
def check_0ce9a4b9a5e4_13 : Rule :=
  ⟨"市林业、海洋和渔业等行政管理部门、湿地保护管理机构或者湿地管护责任单位应当", false, .actOrganize, "对市级湿地公园的环境容量、景区最大承载量等进行评估"⟩
theorem rule_0ce9a4b9a5e4_13 (e : Evidence) :
    review check_0ce9a4b9a5e4_13 e = .matched ↔ backed check_0ce9a4b9a5e4_13 e :=
  matched_iff check_0ce9a4b9a5e4_13 e
example : tests check_0ce9a4b9a5e4_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十七条（节选）　镇、街道、居（村）委会应当建立科普活动站、城区科普宣传栏（廊）、电子科普宣传屏等科普设施。
同一记录办理事项核对
-/
def check_beea3571e9a6_37 : Rule :=
  ⟨"镇、街道、居（村）委会应当", false, .actBuild, "科普活动站、城区科普宣传栏（廊）、电子科普宣传屏等科普设施"⟩
theorem rule_beea3571e9a6_37 (e : Evidence) :
    review check_beea3571e9a6_37 e = .matched ↔ backed check_beea3571e9a6_37 e :=
  matched_iff check_beea3571e9a6_37 e
example : tests check_beea3571e9a6_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

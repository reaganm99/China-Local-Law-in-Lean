import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十八条（节选）　因采取的行政处罚和行政强制措施违法，给生产者、销售者造成直接经济损失的，由作出行政处罚和行政强制措施的部门依法承担赔偿责任。
办理管理主体
-/
def check_c211ec5f449d_38 : Rule := ⟨"因采取的行政处罚和行政强制措施违法，给生产者、销售者造成直接经济损失的，", "作出行政处罚和行政强制措施的部门", .administer, "承担赔偿责任", true, false⟩
theorem rule_c211ec5f449d_38 (e : Evidence) :
    review check_c211ec5f449d_38 e = .missing ↔ gap check_c211ec5f449d_38 e :=
  gap_iff check_c211ec5f449d_38 e
example : tests check_c211ec5f449d_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第三十二条（节选）　行业、区域职工方协商代表由行业、区域工会组织职工推选，
组织实施主体
-/
def check_6678eb062d16_32 : Rule := ⟨"行业、区域职工方协商代表", "行业、区域工会", .organize, "组织职工推选", false, false⟩
theorem rule_6678eb062d16_32 (e : Evidence) :
    review check_6678eb062d16_32 e = .missing ↔ gap check_6678eb062d16_32 e :=
  gap_iff check_6678eb062d16_32 e
example : tests check_6678eb062d16_32 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第七条（节选）　县道的养护由县级市、区交通运输主管部门所属的公路养护管理机构负责；
办理管理主体
-/
def check_583625fa1c80_7 : Rule := ⟨"县道的养护", "县级市、区交通运输主管部门所属的公路养护管理机构", .administer, "负责", false, false⟩
theorem rule_583625fa1c80_7 (e : Evidence) :
    review check_583625fa1c80_7 e = .missing ↔ gap check_583625fa1c80_7 e :=
  gap_iff check_583625fa1c80_7 e
example : tests check_583625fa1c80_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第十三条（节选）　乡道、村道规划由县级市、区交通运输主管部门指导并协助镇人民政府、街道办事处编制，
办理管理主体
-/
def check_583625fa1c80_13 : Rule := ⟨"乡道、村道规划", "县级市、区交通运输主管部门", .administer, "指导并协助镇人民政府、街道办事处编制", false, false⟩
theorem rule_583625fa1c80_13 (e : Evidence) :
    review check_583625fa1c80_13 e = .missing ↔ gap check_583625fa1c80_13 e :=
  gap_iff check_583625fa1c80_13 e
example : tests check_583625fa1c80_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第二十四条（节选）　县道、乡道建设用地纳入用地计划，由县级市、区人民政府依法统筹安排。
组织实施主体
-/
def check_583625fa1c80_24 : Rule := ⟨"县道、乡道建设用地纳入用地计划，", "县级市、区人民政府", .organize, "统筹安排", true, false⟩
theorem rule_583625fa1c80_24 (e : Evidence) :
    review check_583625fa1c80_24 e = .missing ↔ gap check_583625fa1c80_24 e :=
  gap_iff check_583625fa1c80_24 e
example : tests check_583625fa1c80_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第九条（节选）　客运出租汽车经营权使用期限和出让、转让的具体办法由市人民政府制定。
制定编制主体
-/
def check_75b813b18933_9 : Rule := ⟨"客运出租汽车经营权使用期限和出让、转让的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_75b813b18933_9 (e : Evidence) :
    review check_75b813b18933_9 e = .missing ↔ gap check_75b813b18933_9 e :=
  gap_iff check_75b813b18933_9 e
example : tests check_75b813b18933_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十条（节选）　市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，由主任会议决定列入会议议程。
决定审批主体
-/
def check_277a9dd402aa_20 : Rule := ⟨"市人民代表大会全体会议决定授权常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入会议议程", false, false⟩
theorem rule_277a9dd402aa_20 (e : Evidence) :
    review check_277a9dd402aa_20 e = .missing ↔ gap check_277a9dd402aa_20 e :=
  gap_iff check_277a9dd402aa_20 e
example : tests check_277a9dd402aa_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十九条（节选）　会议期间，由法制委员会提出审议结果报告和法规草案修改稿，
制定编制主体
-/
def check_277a9dd402aa_29 : Rule := ⟨"会议期间，", "法制委员会", .prepare, "提出审议结果报告和法规草案修改稿", false, false⟩
theorem rule_277a9dd402aa_29 (e : Evidence) :
    review check_277a9dd402aa_29 e = .missing ↔ gap check_277a9dd402aa_29 e :=
  gap_iff check_277a9dd402aa_29 e
example : tests check_277a9dd402aa_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十四条（节选）　重点专项规划由市、县级市、区人民政府组织有关部门与发展规划同步部署、同步研究、同步编制。
组织实施主体
-/
def check_f20523b276f8_14 : Rule := ⟨"重点专项规划", "市、县级市、区人民政府", .organize, "组织有关部门与发展规划同步部署、同步研究、同步编制", false, false⟩
theorem rule_f20523b276f8_14 (e : Evidence) :
    review check_f20523b276f8_14 e = .missing ↔ gap check_f20523b276f8_14 e :=
  gap_iff check_f20523b276f8_14 e
example : tests check_f20523b276f8_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第二十七条（节选）　经协调未能达成一致意见的，由本级人民政府协调。
组织实施主体
-/
def check_f20523b276f8_27 : Rule := ⟨"经协调未能达成一致意见的，", "本级人民政府", .organize, "协调", false, false⟩
theorem rule_f20523b276f8_27 (e : Evidence) :
    review check_f20523b276f8_27 e = .missing ↔ gap check_f20523b276f8_27 e :=
  gap_iff check_f20523b276f8_27 e
example : tests check_f20523b276f8_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十条（节选）　发展规划的中期评估、总结评估由发展改革部门具体实施并形成评估报告。
组织实施主体
-/
def check_f20523b276f8_30 : Rule := ⟨"发展规划的中期评估、总结评估", "发展改革部门", .organize, "具体实施并形成评估报告", false, false⟩
theorem rule_f20523b276f8_30 (e : Evidence) :
    review check_f20523b276f8_30 e = .missing ↔ gap check_f20523b276f8_30 e :=
  gap_iff check_f20523b276f8_30 e
example : tests check_f20523b276f8_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第五条（节选）　人大常委会监督司法工作，重大事项由人大常委会会议决定，
决定审批主体
-/
def check_1a3fe46da0c2_5 : Rule := ⟨"人大常委会监督司法工作，重大事项", "人大常委会会议", .decide, "决定", false, false⟩
theorem rule_1a3fe46da0c2_5 (e : Evidence) :
    review check_1a3fe46da0c2_5 e = .missing ↔ gap check_1a3fe46da0c2_5 e :=
  gap_iff check_1a3fe46da0c2_5 e
example : tests check_1a3fe46da0c2_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3fabcdf39f2
原文节选
第十八条（节选）　公共场所、文化体育设施名称，由市、县级市、区有关部门提出申请，
制定编制主体
-/
def check_38bfce2b8504_18 : Rule := ⟨"公共场所、文化体育设施名称，", "市、县级市、区有关部门", .prepare, "提出申请", false, false⟩
theorem rule_38bfce2b8504_18 (e : Evidence) :
    review check_38bfce2b8504_18 e = .missing ↔ gap check_38bfce2b8504_18 e :=
  gap_iff check_38bfce2b8504_18 e
example : tests check_38bfce2b8504_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第二十二条（节选）　城市照明设施运行、维护、管理费用的承担办法，由市、县级市、区人民政府制定。
制定编制主体
-/
def check_40e31bcb6950_22 : Rule := ⟨"城市照明设施运行、维护、管理费用的承担办法，", "市、县级市、区人民政府", .prepare, "制定", false, false⟩
theorem rule_40e31bcb6950_22 (e : Evidence) :
    review check_40e31bcb6950_22 e = .missing ↔ gap check_40e31bcb6950_22 e :=
  gap_iff check_40e31bcb6950_22 e
example : tests check_40e31bcb6950_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第二十三条（节选）　城市树木的移伐、截干和临时占用城市绿化用地的审批，由市人民政府制定具体办法。
制定编制主体
-/
def check_de93a6ce8d7a_23 : Rule := ⟨"城市树木的移伐、截干和临时占用城市绿化用地的审批，", "市人民政府", .prepare, "制定具体办法", false, false⟩
theorem rule_de93a6ce8d7a_23 (e : Evidence) :
    review check_de93a6ce8d7a_23 e = .missing ↔ gap check_de93a6ce8d7a_23 e :=
  gap_iff check_de93a6ce8d7a_23 e
example : tests check_de93a6ce8d7a_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第二十四条（节选）　本办法具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_f5dd9a29fb18_24 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_f5dd9a29fb18_24 (e : Evidence) :
    review check_f5dd9a29fb18_24 e = .missing ↔ gap check_f5dd9a29fb18_24 e :=
  gap_iff check_f5dd9a29fb18_24 e
example : tests check_f5dd9a29fb18_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第二条（节选）　具体范围由市、县级市人民政府向社会公布。
公告发布主体
-/
def check_c19bf90261c5_2 : Rule := ⟨"具体范围", "市、县级市人民政府", .publish, "向社会公布", false, false⟩
theorem rule_c19bf90261c5_2 (e : Evidence) :
    review check_c19bf90261c5_2 e = .missing ↔ gap check_c19bf90261c5_2 e :=
  gap_iff check_c19bf90261c5_2 e
example : tests check_c19bf90261c5_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第十七条（节选）　河道治理需要占用的土地，由当地人民政府协调解决，
组织实施主体
-/
def check_5aba2b9d4b26_17 : Rule := ⟨"河道治理需要占用的土地，", "当地人民政府", .organize, "协调解决", false, false⟩
theorem rule_5aba2b9d4b26_17 (e : Evidence) :
    review check_5aba2b9d4b26_17 e = .missing ↔ gap check_5aba2b9d4b26_17 e :=
  gap_iff check_5aba2b9d4b26_17 e
example : tests check_5aba2b9d4b26_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b30218130802
原文节选
第二十六条（节选）　河道水面、驳岸、护栏、岸坡以及河道管理范围内绿化、景观设施的巡查、保洁和维（养）护等日常管护，由河道管理单位组织实施，
组织实施主体
-/
def check_5aba2b9d4b26_26 : Rule := ⟨"河道水面、驳岸、护栏、岸坡以及河道管理范围内绿化、景观设施的巡查、保洁和维（养）护等日常管护，", "河道管理单位", .organize, "组织实施", false, false⟩
theorem rule_5aba2b9d4b26_26 (e : Evidence) :
    review check_5aba2b9d4b26_26 e = .missing ↔ gap check_5aba2b9d4b26_26 e :=
  gap_iff check_5aba2b9d4b26_26 e
example : tests check_5aba2b9d4b26_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第二十四条（节选）　小微湿地的保护范围、保护措施、保护标准由市湿地行政主管部门制定，
制定编制主体
-/
def check_11af47361a40_24 : Rule := ⟨"小微湿地的保护范围、保护措施、保护标准", "市湿地行政主管部门", .prepare, "制定", false, false⟩
theorem rule_11af47361a40_24 (e : Evidence) :
    review check_11af47361a40_24 e = .missing ↔ gap check_11af47361a40_24 e :=
  gap_iff check_11af47361a40_24 e
example : tests check_11af47361a40_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十九条（节选）　燃气经营许可证由燃气设施所在地的市、县级市、区燃气主管部门核发。
办理管理主体
-/
def check_4034f05c8b82_19 : Rule := ⟨"燃气经营许可证", "燃气设施所在地的市、县级市、区燃气主管部门", .administer, "核发", false, false⟩
theorem rule_4034f05c8b82_19 (e : Evidence) :
    review check_4034f05c8b82_19 e = .missing ↔ gap check_4034f05c8b82_19 e :=
  gap_iff check_4034f05c8b82_19 e
example : tests check_4034f05c8b82_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十四条（节选）　住宅专项维修资金未全部归集入户前，拆迁安置房小区的共有部分、共用设施设备需要维修、更新、改造的，由物业所在地的县级市、区人民政府组织落实。
组织实施主体
-/
def check_0ff0fc08b1af_64 : Rule := ⟨"住宅专项维修资金未全部归集入户前，拆迁安置房小区的共有部分、共用设施设备需要维修、更新、改造的，", "物业所在地的县级市、区人民政府", .organize, "组织落实", false, false⟩
theorem rule_0ff0fc08b1af_64 (e : Evidence) :
    review check_0ff0fc08b1af_64 e = .missing ↔ gap check_0ff0fc08b1af_64 e :=
  gap_iff check_0ff0fc08b1af_64 e
example : tests check_0ff0fc08b1af_64 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第九条（节选）　生态补偿区域的具体划定，由市、县级市、区自然资源、农业农村、生态环境等部门提出方案，
制定编制主体
-/
def check_1699a8a9a1bc_9 : Rule := ⟨"生态补偿区域的具体划定，", "市、县级市、区自然资源、农业农村、生态环境等部门", .prepare, "提出方案", false, false⟩
theorem rule_1699a8a9a1bc_9 (e : Evidence) :
    review check_1699a8a9a1bc_9 e = .missing ↔ gap check_1699a8a9a1bc_9 e :=
  gap_iff check_1699a8a9a1bc_9 e
example : tests check_1699a8a9a1bc_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十八条（节选）　智能网联汽车道路测试与示范应用管理办法由市人民政府另行制定。
制定编制主体
-/
def check_1449a441bb63_18 : Rule := ⟨"智能网联汽车道路测试与示范应用管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1449a441bb63_18 (e : Evidence) :
    review check_1449a441bb63_18 e = .missing ↔ gap check_1449a441bb63_18 e :=
  gap_iff check_1449a441bb63_18 e
example : tests check_1449a441bb63_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

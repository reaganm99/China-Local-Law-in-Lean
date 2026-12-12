import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第二十条（节选）　会议讨论情况和意见应当向主席团报告。
报告报送要求
-/
def check_7790d977aa8b_20 : Rule := ⟨"会议讨论情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_7790d977aa8b_20 (e : Evidence) :
    review check_7790d977aa8b_20 e = .missing ↔ gap check_7790d977aa8b_20 e :=
  gap_iff check_7790d977aa8b_20 e
example : tests check_7790d977aa8b_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第三十七条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当向会议提出工作报告；
报告报送要求
-/
def check_7790d977aa8b_37 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_7790d977aa8b_37 (e : Evidence) :
    review check_7790d977aa8b_37 e = .missing ↔ gap check_7790d977aa8b_37 e :=
  gap_iff check_7790d977aa8b_37 e
example : tests check_7790d977aa8b_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十七条（节选）　候选人的得票数，应当向大会公布。
公示公开要求
-/
def check_7790d977aa8b_47 : Rule := ⟨"候选人的得票数，", none, "向大会", none, .publish, "公布", ""⟩
theorem rule_7790d977aa8b_47 (e : Evidence) :
    review check_7790d977aa8b_47 e = .missing ↔ gap check_7790d977aa8b_47 e :=
  gap_iff check_7790d977aa8b_47 e
example : tests check_7790d977aa8b_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第五十条（节选）　罢免本市出席省人民代表大会代表的决议，应当报省人民代表大会常务委员会备案。
登记备案要求
-/
def check_7790d977aa8b_50 : Rule := ⟨"罢免本市出席省人民代表大会代表的决议，", none, "报省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_7790d977aa8b_50 (e : Evidence) :
    review check_7790d977aa8b_50 e = .missing ↔ gap check_7790d977aa8b_50 e :=
  gap_iff check_7790d977aa8b_50 e
example : tests check_7790d977aa8b_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c59d059b
原文节选
第二十一条（节选）　市、区人民政府应当向本级人民代表大会常务委员会报告履行出资人职责的情况和国有资产监督管理情况，
报告报送要求
-/
def check_7eb19cb50f17_21 : Rule := ⟨"市、区人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "履行出资人职责的情况和国有资产监督管理情况"⟩
theorem rule_7eb19cb50f17_21 (e : Evidence) :
    review check_7eb19cb50f17_21 e = .missing ↔ gap check_7eb19cb50f17_21 e :=
  gap_iff check_7eb19cb50f17_21 e
example : tests check_7eb19cb50f17_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第二十一条（节选）　业主委员会成员候选人名单和基本信息，应当在物业管理区域内显著位置公示。
公示公开要求
-/
def check_0d36b2fd5de1_21 : Rule := ⟨"业主委员会成员候选人名单和基本信息，", none, "在物业管理区域内显著位置", none, .publish, "公示", ""⟩
theorem rule_0d36b2fd5de1_21 (e : Evidence) :
    review check_0d36b2fd5de1_21 e = .missing ↔ gap check_0d36b2fd5de1_21 e :=
  gap_iff check_0d36b2fd5de1_21 e
example : tests check_0d36b2fd5de1_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十二条（节选）　业主大会会议表决结果应当向全体业主公示。
公示公开要求
-/
def check_0d36b2fd5de1_32 : Rule := ⟨"业主大会会议表决结果", none, "向全体业主", none, .publish, "公示", ""⟩
theorem rule_0d36b2fd5de1_32 (e : Evidence) :
    review check_0d36b2fd5de1_32 e = .missing ↔ gap check_0d36b2fd5de1_32 e :=
  gap_iff check_0d36b2fd5de1_32 e
example : tests check_0d36b2fd5de1_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第三十三条（节选）　管理中心应当在每年三月底前向财政部门和管委会报送上年度财务报告，
报告报送要求
-/
def check_3bb4f3e4859a_33 : Rule := ⟨"管理中心", none, "在每年三月底前向财政部门和管委会报送上年度财务", none, .report, "报告", ""⟩
theorem rule_3bb4f3e4859a_33 (e : Evidence) :
    review check_3bb4f3e4859a_33 e = .missing ↔ gap check_3bb4f3e4859a_33 e :=
  gap_iff check_3bb4f3e4859a_33 e
example : tests check_3bb4f3e4859a_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第九条（节选）　智慧养老服务平台的资源信息应当依法向社会公开，
公示公开要求
-/
def check_bec7f38206cb_9 : Rule := ⟨"智慧养老服务平台的资源信息", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_bec7f38206cb_9 (e : Evidence) :
    review check_bec7f38206cb_9 e = .missing ↔ gap check_bec7f38206cb_9 e :=
  gap_iff check_bec7f38206cb_9 e
example : tests check_bec7f38206cb_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十九条（节选）　专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，应当向主任会议报告，
报告报送要求
-/
def check_6e31a4b6b7a9_49 : Rule := ⟨"专门委员会、常务委员会工作机构之间对法规草案的重要问题意见不一致时，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_6e31a4b6b7a9_49 (e : Evidence) :
    review check_6e31a4b6b7a9_49 e = .missing ↔ gap check_6e31a4b6b7a9_49 e :=
  gap_iff check_6e31a4b6b7a9_49 e
example : tests check_6e31a4b6b7a9_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七十七条（节选）　延长授权期限应当向省人民代表大会常务委员会报告。
报告报送要求
-/
def check_6e31a4b6b7a9_77 : Rule := ⟨"延长授权期限", none, "向省人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_6e31a4b6b7a9_77 (e : Evidence) :
    review check_6e31a4b6b7a9_77 e = .missing ↔ gap check_6e31a4b6b7a9_77 e :=
  gap_iff check_6e31a4b6b7a9_77 e
example : tests check_6e31a4b6b7a9_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1db74e65971
原文节选
第十四条（节选）　市场开办者应当依法在市场监管行政主管部门注册登记，
登记备案要求
-/
def check_6b0c94a089c5_14 : Rule := ⟨"市场开办者", some "依法", "在市场监管行政主管部门注册", none, .register, "登记", ""⟩
theorem rule_6b0c94a089c5_14 (e : Evidence) :
    review check_6b0c94a089c5_14 e = .missing ↔ gap check_6b0c94a089c5_14 e :=
  gap_iff check_6b0c94a089c5_14 e
example : tests check_6b0c94a089c5_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第二十一条（节选）　市生态环境主管部门应当将间歇性排放恶臭气体和可视大气污染物的企业事业单位和其他生产经营者名单及排放规律向社会公开。
公示公开要求
-/
def check_7be9f2a3a457_21 : Rule := ⟨"市生态环境主管部门", none, "将间歇性排放恶臭气体和可视大气污染物的企业事业单位和其他生产经营者名单及排放规律", some "向社会", .publish, "公开", ""⟩
theorem rule_7be9f2a3a457_21 (e : Evidence) :
    review check_7be9f2a3a457_21 e = .missing ↔ gap check_7be9f2a3a457_21 e :=
  gap_iff check_7be9f2a3a457_21 e
example : tests check_7be9f2a3a457_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第十五条（节选）　非公有制经济组织和民办非企业单位的档案属于本单位所有，对有重要保存价值的档案应当向所在地档案行政管理部门报送目录。
报告报送要求
-/
def check_9e9aaedc9ae2_15 : Rule := ⟨"非公有制经济组织和民办非企业单位的档案属于本单位所有，对有重要保存价值的档案", none, "向所在地档案行政管理部门", none, .report, "报送", "目录"⟩
theorem rule_9e9aaedc9ae2_15 (e : Evidence) :
    review check_9e9aaedc9ae2_15 e = .missing ↔ gap check_9e9aaedc9ae2_15 e :=
  gap_iff check_9e9aaedc9ae2_15 e
example : tests check_9e9aaedc9ae2_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第三十一条（节选）　水行政主管部门应当将水库风景区向社会公布，
公示公开要求
-/
def check_92795730f937_31 : Rule := ⟨"水行政主管部门", none, "将水库风景区", some "向社会", .publish, "公布", ""⟩
theorem rule_92795730f937_31 (e : Evidence) :
    review check_92795730f937_31 e = .missing ↔ gap check_92795730f937_31 e :=
  gap_iff check_92795730f937_31 e
example : tests check_92795730f937_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0b3aa23007d
原文节选
第四十二条（节选）　社会监督员发现问题的，应当向城市管理行政主管部门报告，
报告报送要求
-/
def check_ed9d801dc2e4_42 : Rule := ⟨"社会监督员发现问题的，", none, "向城市管理行政主管部门", none, .report, "报告", ""⟩
theorem rule_ed9d801dc2e4_42 (e : Evidence) :
    review check_ed9d801dc2e4_42 e = .missing ↔ gap check_ed9d801dc2e4_42 e :=
  gap_iff check_ed9d801dc2e4_42 e
example : tests check_ed9d801dc2e4_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第四十一条（节选）　管线工程竣工验收后六个月内，建设单位应当向规划行政主管部门报送管线工程竣工验收资料。
报告报送要求
-/
def check_6713cf1183f8_41 : Rule := ⟨"管线工程竣工验收后六个月内，建设单位", none, "向规划行政主管部门", none, .report, "报送", "管线工程竣工验收资料"⟩
theorem rule_6713cf1183f8_41 (e : Evidence) :
    review check_6713cf1183f8_41 e = .missing ↔ gap check_6713cf1183f8_41 e :=
  gap_iff check_6713cf1183f8_41 e
example : tests check_6713cf1183f8_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第十六条（节选）　红色文化资源保护名录应当载明资源名称、类型、保护利用级别、文化内涵、历史价值、产权归属、保护责任人等内容。
登记备案要求
-/
def check_95c5d8b0a110_16 : Rule := ⟨"红色文化资源保护名录", none, "", none, .register, "载明", "资源名称、类型、保护利用级别、文化内涵、历史价值、产权归属、保护责任人等内容"⟩
theorem rule_95c5d8b0a110_16 (e : Evidence) :
    review check_95c5d8b0a110_16 e = .missing ↔ gap check_95c5d8b0a110_16 e :=
  gap_iff check_95c5d8b0a110_16 e
example : tests check_95c5d8b0a110_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十条（节选）　市红十字会应当将登记机构的名称、地址、联系方式和工作时间向社会公布。
公示公开要求
-/
def check_54df3155a453_10 : Rule := ⟨"市红十字会", none, "将登记机构的名称、地址、联系方式和工作时间", some "向社会", .publish, "公布", ""⟩
theorem rule_54df3155a453_10 (e : Evidence) :
    review check_54df3155a453_10 e = .missing ↔ gap check_54df3155a453_10 e :=
  gap_iff check_54df3155a453_10 e
example : tests check_54df3155a453_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《南京市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16e6e5404dd
原文节选
第八条（节选）　受捐赠单位应当将捐赠资金、物资的使用及审计结果等向社会公示，
公示公开要求
-/
def check_fffddb5d76b9_8 : Rule := ⟨"受捐赠单位", none, "将捐赠资金、物资的使用及审计结果等", some "向社会", .publish, "公示", ""⟩
theorem rule_fffddb5d76b9_8 (e : Evidence) :
    review check_fffddb5d76b9_8 e = .missing ↔ gap check_fffddb5d76b9_8 e :=
  gap_iff check_fffddb5d76b9_8 e
example : tests check_fffddb5d76b9_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当向代表反馈。
通知告知要求
-/
def check_2b47bed82cb9_30 : Rule := ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况", none, "向代表", none, .notify, "反馈", ""⟩
theorem rule_2b47bed82cb9_30 (e : Evidence) :
    review check_2b47bed82cb9_30 e = .missing ↔ gap check_2b47bed82cb9_30 e :=
  gap_iff check_2b47bed82cb9_30 e
example : tests check_2b47bed82cb9_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十八条（节选）　选民名单应在选举日的二十日以前公布，实行凭选民证参加投票选举的，并应当发给选民证。
文件送达要求
-/
def check_9dd5f7b353fc_28 : Rule := ⟨"选民名单应在选举日的二十日以前公布，实行凭选民证参加投票选举的，并", none, "", none, .deliver, "发给", "选民证"⟩
theorem rule_9dd5f7b353fc_28 (e : Evidence) :
    review check_9dd5f7b353fc_28 e = .missing ↔ gap check_9dd5f7b353fc_28 e :=
  gap_iff check_9dd5f7b353fc_28 e
example : tests check_9dd5f7b353fc_28 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十四条（节选）　正式代表候选人名单及代表候选人的基本情况应当在选举日的七日以前公布。
公示公开要求
-/
def check_9dd5f7b353fc_34 : Rule := ⟨"正式代表候选人名单及代表候选人的基本情况", none, "在选举日的七日以前", none, .publish, "公布", ""⟩
theorem rule_9dd5f7b353fc_34 (e : Evidence) :
    review check_9dd5f7b353fc_34 e = .missing ↔ gap check_9dd5f7b353fc_34 e :=
  gap_iff check_9dd5f7b353fc_34 e
example : tests check_9dd5f7b353fc_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_c8f68368cb0a_7 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_c8f68368cb0a_7 (e : Evidence) :
    review check_c8f68368cb0a_7 e = .missing ↔ gap check_c8f68368cb0a_7 e :=
  gap_iff check_c8f68368cb0a_7 e
example : tests check_c8f68368cb0a_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十条（节选）　提请常务委员会审查和批准决算草案，应当提交决算编制说明、预算收支决算表以及审查和批准决算草案所需要的其他材料。
报告报送要求
-/
def check_c8f68368cb0a_30 : Rule := ⟨"提请常务委员会审查和批准决算草案，", none, "", none, .report, "提交", "决算编制说明、预算收支决算表以及审查和批准决算草案所需要的其他材料"⟩
theorem rule_c8f68368cb0a_30 (e : Evidence) :
    review check_c8f68368cb0a_30 e = .missing ↔ gap check_c8f68368cb0a_30 e :=
  gap_iff check_c8f68368cb0a_30 e
example : tests check_c8f68368cb0a_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十三条（节选）　常务委员会举行会议听取和审议国民经济和社会发展计划、预算的执行情况报告，人民政府应当在二十日前提交书面报告。
报告报送要求
-/
def check_c8f68368cb0a_33 : Rule := ⟨"常务委员会举行会议听取和审议国民经济和社会发展计划、预算的执行情况报告，人民政府", none, "在二十日前提交", some "书面", .report, "报告", ""⟩
theorem rule_c8f68368cb0a_33 (e : Evidence) :
    review check_c8f68368cb0a_33 e = .missing ↔ gap check_c8f68368cb0a_33 e :=
  gap_iff check_c8f68368cb0a_33 e
example : tests check_c8f68368cb0a_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十七条（节选）　人民政府、监察委员会、人民法院、人民检察院应当向常务委员会报告决议、决定执行的情况。
报告报送要求
-/
def check_c8f68368cb0a_57 : Rule := ⟨"人民政府、监察委员会、人民法院、人民检察院", none, "向常务委员会", none, .report, "报告", "决议、决定执行的情况"⟩
theorem rule_c8f68368cb0a_57 (e : Evidence) :
    review check_c8f68368cb0a_57 e = .missing ↔ gap check_c8f68368cb0a_57 e :=
  gap_iff check_c8f68368cb0a_57 e
example : tests check_c8f68368cb0a_57 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第七十四条（节选）　受质询机关应当在本次常务委员会会议期间答复。
通知告知要求
-/
def check_c8f68368cb0a_74 : Rule := ⟨"受质询机关", none, "在本次常务委员会会议期间", none, .notify, "答复", ""⟩
theorem rule_c8f68368cb0a_74 (e : Evidence) :
    review check_c8f68368cb0a_74 e = .missing ↔ gap check_c8f68368cb0a_74 e :=
  gap_iff check_c8f68368cb0a_74 e
example : tests check_c8f68368cb0a_74 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第九十条（节选）　常务委员会作出的撤销职务的决定，应当通知提案人。
通知告知要求
-/
def check_c8f68368cb0a_90 : Rule := ⟨"常务委员会作出的撤销职务的决定，", none, "", none, .notify, "通知", "提案人"⟩
theorem rule_c8f68368cb0a_90 (e : Evidence) :
    review check_c8f68368cb0a_90 e = .missing ↔ gap check_c8f68368cb0a_90 e :=
  gap_iff check_c8f68368cb0a_90 e
example : tests check_c8f68368cb0a_90 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第七条（节选）　申请书中应当载明集会、游行、示威的目的、方式、标语、口号、人数、车辆数、使用音响设备的种类与数量、起止时间、地点（包括集合地和解散地）、路线和负责人的姓名、职业、住址，
登记备案要求
-/
def check_0e2e798f30d7_7 : Rule := ⟨"申请书中", none, "", none, .register, "载明", "集会、游行、示威的目的、方式、标语、口号、人数、车辆数、使用音响设备的种类与数量、起止时间、地点（包括集合地和解散地）、路线和负责人的姓名、职业、住址"⟩
theorem rule_0e2e798f30d7_7 (e : Evidence) :
    review check_0e2e798f30d7_7 e = .missing ↔ gap check_0e2e798f30d7_7 e :=
  gap_iff check_0e2e798f30d7_7 e
example : tests check_0e2e798f30d7_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十九条（节选）　三星堆遗址发掘出土的文物，应当登记建档、妥善保管并及时向社会公众展示。
登记备案要求
-/
def check_510d09dfe268_29 : Rule := ⟨"三星堆遗址发掘出土的文物，", none, "", none, .register, "登记", "建档、妥善保管并及时向社会公众展示"⟩
theorem rule_510d09dfe268_29 (e : Evidence) :
    review check_510d09dfe268_29 e = .missing ↔ gap check_510d09dfe268_29 e :=
  gap_iff check_510d09dfe268_29 e
example : tests check_510d09dfe268_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第十二条（节选）　上述机构以外的从事继续教育活动的单位，应当报人事行政部门备案。
登记备案要求
-/
def check_0330694142d5_12 : Rule := ⟨"上述机构以外的从事继续教育活动的单位，", none, "报人事行政部门", none, .register, "备案", ""⟩
theorem rule_0330694142d5_12 (e : Evidence) :
    review check_0330694142d5_12 e = .missing ↔ gap check_0330694142d5_12 e :=
  gap_iff check_0330694142d5_12 e
example : tests check_0330694142d5_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_bd567fc22f64_30 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_bd567fc22f64_30 (e : Evidence) :
    review check_bd567fc22f64_30 e = .missing ↔ gap check_bd567fc22f64_30 e :=
  gap_iff check_bd567fc22f64_30 e
example : tests check_bd567fc22f64_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十五条（节选）　立法规划和年度立法计划应当向社会公布。
公示公开要求
-/
def check_1760ab9b4aa8_15 : Rule := ⟨"立法规划和年度立法计划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_1760ab9b4aa8_15 (e : Evidence) :
    review check_1760ab9b4aa8_15 e = .missing ↔ gap check_1760ab9b4aa8_15 e :=
  gap_iff check_1760ab9b4aa8_15 e
example : tests check_1760ab9b4aa8_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十七条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会报送法规草案文本及相关资料。
报告报送要求
-/
def check_1760ab9b4aa8_37 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_1760ab9b4aa8_37 (e : Evidence) :
    review check_1760ab9b4aa8_37 e = .missing ↔ gap check_1760ab9b4aa8_37 e :=
  gap_iff check_1760ab9b4aa8_37 e
example : tests check_1760ab9b4aa8_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_1760ab9b4aa8_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_1760ab9b4aa8_48 (e : Evidence) :
    review check_1760ab9b4aa8_48 e = .missing ↔ gap check_1760ab9b4aa8_48 e :=
  gap_iff check_1760ab9b4aa8_48 e
example : tests check_1760ab9b4aa8_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十四条（节选）　在省人民代表大会闭会期间，省人民代表大会常务委员会认为省高级人民法院院长需要撤换的，应当报请全国人大常委会批准。
报告报送要求
-/
def check_18882679a19f_24 : Rule := ⟨"在省人民代表大会闭会期间，省人民代表大会常务委员会认为省高级人民法院院长需要撤换的，", none, "", none, .report, "报请", "全国人大常委会批准"⟩
theorem rule_18882679a19f_24 (e : Evidence) :
    review check_18882679a19f_24 e = .missing ↔ gap check_18882679a19f_24 e :=
  gap_iff check_18882679a19f_24 e
example : tests check_18882679a19f_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十九条（节选）　省人民代表大会常务委员会作出的撤销职务的决定，应当通知提案人。
通知告知要求
-/
def check_18882679a19f_29 : Rule := ⟨"省人民代表大会常务委员会作出的撤销职务的决定，", none, "", none, .notify, "通知", "提案人"⟩
theorem rule_18882679a19f_29 (e : Evidence) :
    review check_18882679a19f_29 e = .missing ↔ gap check_18882679a19f_29 e :=
  gap_iff check_18882679a19f_29 e
example : tests check_18882679a19f_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十四条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_9e9f764b8b56_14 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_9e9f764b8b56_14 (e : Evidence) :
    review check_9e9f764b8b56_14 e = .missing ↔ gap check_9e9f764b8b56_14 e :=
  gap_iff check_9e9f764b8b56_14 e
example : tests check_9e9f764b8b56_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十四条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_9e9f764b8b56_34 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_9e9f764b8b56_34 (e : Evidence) :
    review check_9e9f764b8b56_34 e = .missing ↔ gap check_9e9f764b8b56_34 e :=
  gap_iff check_9e9f764b8b56_34 e
example : tests check_9e9f764b8b56_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十四条（节选）　调查委员会应当向省人民代表大会提出调查报告，
报告报送要求
-/
def check_9e9f764b8b56_64 : Rule := ⟨"调查委员会", none, "向省人民代表大会提出调查", none, .report, "报告", ""⟩
theorem rule_9e9f764b8b56_64 (e : Evidence) :
    review check_9e9f764b8b56_64 e = .missing ↔ gap check_9e9f764b8b56_64 e :=
  gap_iff check_9e9f764b8b56_64 e
example : tests check_9e9f764b8b56_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第五条（节选）　人民调解委员会的设立应当向所在地县级司法行政部门备案。
登记备案要求
-/
def check_93e482a949c5_5 : Rule := ⟨"人民调解委员会的设立", none, "向所在地县级司法行政部门", none, .register, "备案", ""⟩
theorem rule_93e482a949c5_5 (e : Evidence) :
    review check_93e482a949c5_5 e = .missing ↔ gap check_93e482a949c5_5 e :=
  gap_iff check_93e482a949c5_5 e
example : tests check_93e482a949c5_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十八条（节选）　基层供销合作社章程应当载明基层供销合作社的名称和住所、业务范围、社员资格及权利义务、社员的出资方式和出资总额、社员入社和退社程序、组织机构及其产生办法和职权、章程修改程序等事项。
登记备案要求
-/
def check_cb02cc99a150_18 : Rule := ⟨"基层供销合作社章程", none, "", none, .register, "载明", "基层供销合作社的名称和住所、业务范围、社员资格及权利义务、社员的出资方式和出资总额、社员入社和退社程序、组织机构及其产生办法和职权、章程修改程序等事项"⟩
theorem rule_cb02cc99a150_18 (e : Evidence) :
    review check_cb02cc99a150_18 e = .missing ↔ gap check_cb02cc99a150_18 e :=
  gap_iff check_cb02cc99a150_18 e
example : tests check_cb02cc99a150_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第十九条（节选）　种子标签应当注明种子的实际质量指标和使用方法。
登记备案要求
-/
def check_8eec834cef52_19 : Rule := ⟨"种子标签", none, "", none, .register, "注明", "种子的实际质量指标和使用方法"⟩
theorem rule_8eec834cef52_19 (e : Evidence) :
    review check_8eec834cef52_19 e = .missing ↔ gap check_8eec834cef52_19 e :=
  gap_iff check_8eec834cef52_19 e
example : tests check_8eec834cef52_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第十条（节选）　县级人民政府应当将审定结果在贫困户所在乡（镇）、村公告，
公示公开要求
-/
def check_e3cbfb10407a_10 : Rule := ⟨"县级人民政府", none, "将审定结果在贫困户所在乡（镇）、村", none, .publish, "公告", ""⟩
theorem rule_e3cbfb10407a_10 (e : Evidence) :
    review check_e3cbfb10407a_10 e = .missing ↔ gap check_e3cbfb10407a_10 e :=
  gap_iff check_e3cbfb10407a_10 e
example : tests check_e3cbfb10407a_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第五十一条（节选）　社会捐赠资金的使用情况应当向捐赠者反馈，
通知告知要求
-/
def check_e3cbfb10407a_51 : Rule := ⟨"社会捐赠资金的使用情况", none, "向捐赠者", none, .notify, "反馈", ""⟩
theorem rule_e3cbfb10407a_51 (e : Evidence) :
    review check_e3cbfb10407a_51 e = .missing ↔ gap check_e3cbfb10407a_51 e :=
  gap_iff check_e3cbfb10407a_51 e
example : tests check_e3cbfb10407a_51 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第九条（节选）　项目竣工后，受赠人应当将工程建设情况向捐赠人书面通报。
通知告知要求
-/
def check_98f9dab39c31_9 : Rule := ⟨"项目竣工后，受赠人", none, "将工程建设情况向捐赠人", some "书面", .notify, "通报", ""⟩
theorem rule_98f9dab39c31_9 (e : Evidence) :
    review check_98f9dab39c31_9 e = .missing ↔ gap check_98f9dab39c31_9 e :=
  gap_iff check_98f9dab39c31_9 e
example : tests check_98f9dab39c31_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第十九条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_2776517efd7d_19 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_2776517efd7d_19 (e : Evidence) :
    review check_2776517efd7d_19 e = .missing ↔ gap check_2776517efd7d_19 e :=
  gap_iff check_2776517efd7d_19 e
example : tests check_2776517efd7d_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十五条（节选）　招标人对潜在投标人进行资格预审的，公开招标的应当在指定媒介发布资格预审公告，
公示公开要求
-/
def check_14484e8f536d_15 : Rule := ⟨"招标人对潜在投标人进行资格预审的，公开招标的", none, "在指定媒介发布资格预审", none, .publish, "公告", ""⟩
theorem rule_14484e8f536d_15 (e : Evidence) :
    review check_14484e8f536d_15 e = .missing ↔ gap check_14484e8f536d_15 e :=
  gap_iff check_14484e8f536d_15 e
example : tests check_14484e8f536d_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十六条（节选）　建设用地土壤污染风险管控和修复名录应当向社会公开。
公示公开要求
-/
def check_bc2c28dcaf05_46 : Rule := ⟨"建设用地土壤污染风险管控和修复名录", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_bc2c28dcaf05_46 (e : Evidence) :
    review check_bc2c28dcaf05_46 e = .missing ↔ gap check_bc2c28dcaf05_46 e :=
  gap_iff check_bc2c28dcaf05_46 e
example : tests check_bc2c28dcaf05_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第十六条（节选）　地方志书（包括纸质和电子文本）应当在出版后3个月内报送上级人民政府负责地方志工作的机构备案。
登记备案要求
-/
def check_aae3b2e48026_16 : Rule := ⟨"地方志书（包括纸质和电子文本）", none, "在出版后3个月内报送上级人民政府负责地方志工作的机构", none, .register, "备案", ""⟩
theorem rule_aae3b2e48026_16 (e : Evidence) :
    review check_aae3b2e48026_16 e = .missing ↔ gap check_aae3b2e48026_16 e :=
  gap_iff check_aae3b2e48026_16 e
example : tests check_aae3b2e48026_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第十八条（节选）　责任书应当载明责任区的具体范围和责任要求，
登记备案要求
-/
def check_3b3cf57934b0_18 : Rule := ⟨"责任书", none, "", none, .register, "载明", "责任区的具体范围和责任要求"⟩
theorem rule_3b3cf57934b0_18 (e : Evidence) :
    review check_3b3cf57934b0_18 e = .missing ↔ gap check_3b3cf57934b0_18 e :=
  gap_iff check_3b3cf57934b0_18 e
example : tests check_3b3cf57934b0_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十八条（节选）　城市、县人民政府城乡规划主管部门，应当将建设工程规划许可证和经审定的修建性详细规划、建设工程设计方案的总平面图予以公布。
公示公开要求
-/
def check_8797dac80494_48 : Rule := ⟨"城市、县人民政府城乡规划主管部门，", none, "将建设工程规划许可证和经审定的修建性详细规划、建设工程设计方案的总平面图", some "予以", .publish, "公布", ""⟩
theorem rule_8797dac80494_48 (e : Evidence) :
    review check_8797dac80494_48 e = .missing ↔ gap check_8797dac80494_48 e :=
  gap_iff check_8797dac80494_48 e
example : tests check_8797dac80494_48 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十四条（节选）　基层法律服务所应当公开业务范围、收费标准和工作守则，
公示公开要求
-/
def check_fa60f12b1b44_14 : Rule := ⟨"基层法律服务所", none, "", none, .publish, "公开", "业务范围、收费标准和工作守则"⟩
theorem rule_fa60f12b1b44_14 (e : Evidence) :
    review check_fa60f12b1b44_14 e = .missing ↔ gap check_fa60f12b1b44_14 e :=
  gap_iff check_fa60f12b1b44_14 e
example : tests check_fa60f12b1b44_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第五十条（节选）　县级以上地方人民政府及其移民管理机构，应当依法发布移民政策和移民安置相关信息。
公示公开要求
-/
def check_eec87d4dc73c_50 : Rule := ⟨"县级以上地方人民政府及其移民管理机构，", some "依法", "", none, .publish, "发布", "移民政策和移民安置相关信息"⟩
theorem rule_eec87d4dc73c_50 (e : Evidence) :
    review check_eec87d4dc73c_50 e = .missing ↔ gap check_eec87d4dc73c_50 e :=
  gap_iff check_eec87d4dc73c_50 e
example : tests check_eec87d4dc73c_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十七条（节选）　志愿者组织应当对是否提供志愿服务及时予以答复。
通知告知要求
-/
def check_1daca8618902_17 : Rule := ⟨"志愿者组织", none, "对是否提供志愿服务及时", some "予以", .notify, "答复", ""⟩
theorem rule_1daca8618902_17 (e : Evidence) :
    review check_1daca8618902_17 e = .missing ↔ gap check_1daca8618902_17 e :=
  gap_iff check_1daca8618902_17 e
example : tests check_1daca8618902_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281665c95722
原文节选
第十三条（节选）　申请国家税收优惠的技术交易应当经技术合同认定登记。
登记备案要求
-/
def check_fa9f1e9728de_13 : Rule := ⟨"申请国家税收优惠的技术交易", none, "经技术合同认定", none, .register, "登记", ""⟩
theorem rule_fa9f1e9728de_13 (e : Evidence) :
    review check_fa9f1e9728de_13 e = .missing ↔ gap check_fa9f1e9728de_13 e :=
  gap_iff check_fa9f1e9728de_13 e
example : tests check_fa9f1e9728de_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第十八条（节选）　申请人提出政务服务申请事项应当依法向政务服务部门提交相关材料和反映真实情况。
报告报送要求
-/
def check_30b9508c6962_18 : Rule := ⟨"申请人提出政务服务申请事项", some "依法", "向政务服务部门", none, .report, "提交", "相关材料和反映真实情况"⟩
theorem rule_30b9508c6962_18 (e : Evidence) :
    review check_30b9508c6962_18 e = .missing ↔ gap check_30b9508c6962_18 e :=
  gap_iff check_30b9508c6962_18 e
example : tests check_30b9508c6962_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第三十条（节选）　政务服务工作应当依法向社会公开，
公示公开要求
-/
def check_30b9508c6962_30 : Rule := ⟨"政务服务工作", some "依法", "向社会", none, .publish, "公开", ""⟩
theorem rule_30b9508c6962_30 (e : Evidence) :
    review check_30b9508c6962_30 e = .missing ↔ gap check_30b9508c6962_30 e :=
  gap_iff check_30b9508c6962_30 e
example : tests check_30b9508c6962_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第十条（节选）　及时公开的村务应当在公开事项发生之日起10日内公布；
公示公开要求
-/
def check_818dbe345820_10 : Rule := ⟨"及时公开的村务", none, "在公开事项发生之日起10日内", none, .publish, "公布", ""⟩
theorem rule_818dbe345820_10 (e : Evidence) :
    review check_818dbe345820_10 e = .missing ↔ gap check_818dbe345820_10 e :=
  gap_iff check_818dbe345820_10 e
example : tests check_818dbe345820_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十六条（节选）　引种其他省、自治区、直辖市通过审定的属于同一适宜生态区域的林木良种，引种者应当将引种的品种和区域报省人民政府林业草原主管部门备案，
登记备案要求
-/
def check_87c33af3c91a_16 : Rule := ⟨"引种其他省、自治区、直辖市通过审定的属于同一适宜生态区域的林木良种，引种者", none, "将引种的品种和区域报省人民政府林业草原主管部门", none, .register, "备案", ""⟩
theorem rule_87c33af3c91a_16 (e : Evidence) :
    review check_87c33af3c91a_16 e = .missing ↔ gap check_87c33af3c91a_16 e :=
  gap_iff check_87c33af3c91a_16 e
example : tests check_87c33af3c91a_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十一条（节选）　拥有船舶的单位或个人，应当依法向航务管理机构申请办理船舶登记。
登记备案要求
-/
def check_5395ba9b949f_31 : Rule := ⟨"拥有船舶的单位或个人，", some "依法", "向航务管理机构申请办理船舶", none, .register, "登记", ""⟩
theorem rule_5395ba9b949f_31 (e : Evidence) :
    review check_5395ba9b949f_31 e = .missing ↔ gap check_5395ba9b949f_31 e :=
  gap_iff check_5395ba9b949f_31 e
example : tests check_5395ba9b949f_31 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第十三条（节选）　湿地名录应当通过政府网站、报刊等媒体向社会发布。
公示公开要求
-/
def check_885e8e373a45_13 : Rule := ⟨"湿地名录", none, "通过政府网站、报刊等媒体", some "向社会", .publish, "发布", ""⟩
theorem rule_885e8e373a45_13 (e : Evidence) :
    review check_885e8e373a45_13 e = .missing ↔ gap check_885e8e373a45_13 e :=
  gap_iff check_885e8e373a45_13 e
example : tests check_885e8e373a45_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第十六条（节选）　地方环境质量标准和地方污染物排放标准应当报国务院环境保护主管部门备案。
登记备案要求
-/
def check_e344322d1fe5_16 : Rule := ⟨"地方环境质量标准和地方污染物排放标准", none, "报国务院环境保护主管部门", none, .register, "备案", ""⟩
theorem rule_e344322d1fe5_16 (e : Evidence) :
    review check_e344322d1fe5_16 e = .missing ↔ gap check_e344322d1fe5_16 e :=
  gap_iff check_e344322d1fe5_16 e
example : tests check_e344322d1fe5_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第十八条（节选）　电力设施建设项目取得建设工程规划许可后，电力建设单位应当告知电力管理部门，
通知告知要求
-/
def check_3d0f2a230e2c_18 : Rule := ⟨"电力设施建设项目取得建设工程规划许可后，电力建设单位", none, "", none, .notify, "告知", "电力管理部门"⟩
theorem rule_3d0f2a230e2c_18 (e : Evidence) :
    review check_3d0f2a230e2c_18 e = .missing ↔ gap check_3d0f2a230e2c_18 e :=
  gap_iff check_3d0f2a230e2c_18 e
example : tests check_3d0f2a230e2c_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十五条（节选）　县级以上地方人民政府人力资源社会保障部门应当主动公开社会保障卡的申领条件、办理网点、服务流程、办理时限等事项，
公示公开要求
-/
def check_8b2d32049fc0_15 : Rule := ⟨"县级以上地方人民政府人力资源社会保障部门", some "主动", "", none, .publish, "公开", "社会保障卡的申领条件、办理网点、服务流程、办理时限等事项"⟩
theorem rule_8b2d32049fc0_15 (e : Evidence) :
    review check_8b2d32049fc0_15 e = .missing ↔ gap check_8b2d32049fc0_15 e :=
  gap_iff check_8b2d32049fc0_15 e
example : tests check_8b2d32049fc0_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第十三条（节选）　地方各级人民政府及其工作人员在履行职责过程中的违法违规、失信违约信息应当依照规定纳入政务失信记录。
登记备案要求
-/
def check_cce8bf4aba01_13 : Rule := ⟨"地方各级人民政府及其工作人员在履行职责过程中的违法违规、失信违约信息", none, "依照规定纳入政务失信", none, .register, "记录", ""⟩
theorem rule_cce8bf4aba01_13 (e : Evidence) :
    review check_cce8bf4aba01_13 e = .missing ↔ gap check_cce8bf4aba01_13 e :=
  gap_iff check_cce8bf4aba01_13 e
example : tests check_cce8bf4aba01_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十四条（节选）　列入名录的可移动红色资源应当登记建档、妥善管理。
登记备案要求
-/
def check_0896c3aaf8a9_14 : Rule := ⟨"列入名录的可移动红色资源", none, "", none, .register, "登记", "建档、妥善管理"⟩
theorem rule_0896c3aaf8a9_14 (e : Evidence) :
    review check_0896c3aaf8a9_14 e = .missing ↔ gap check_0896c3aaf8a9_14 e :=
  gap_iff check_0896c3aaf8a9_14 e
example : tests check_0896c3aaf8a9_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十八条（节选）　电力、广播电视、移动通信营运单位，应当于每年1月31日前向负责生态环境影响报告书、生态环境影响报告表审批的生态环境主管部门报送上年度电磁环境保护报告。
报告报送要求
-/
def check_a693e8884dc3_38 : Rule := ⟨"电力、广播电视、移动通信营运单位，", none, "于每年1月31日前向负责生态环境影响报告书、生态环境影响报告表审批的生态环境主管部门报送上年度电磁环境保护", none, .report, "报告", ""⟩
theorem rule_a693e8884dc3_38 (e : Evidence) :
    review check_a693e8884dc3_38 e = .missing ↔ gap check_a693e8884dc3_38 e :=
  gap_iff check_a693e8884dc3_38 e
example : tests check_a693e8884dc3_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十六条（节选）　邮政管理部门对快递业务经营许可证的颁发、变更、年度报告、注销等事项应当向社会公告。
公示公开要求
-/
def check_128215ca4c03_36 : Rule := ⟨"邮政管理部门对快递业务经营许可证的颁发、变更、年度报告、注销等事项", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_128215ca4c03_36 (e : Evidence) :
    review check_128215ca4c03_36 e = .missing ↔ gap check_128215ca4c03_36 e :=
  gap_iff check_128215ca4c03_36 e
example : tests check_128215ca4c03_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十七条（节选）　标签、说明书应当载明原产地以及境内代理商的名称、地址、联系方式，
登记备案要求
-/
def check_c970b2b2d406_17 : Rule := ⟨"标签、说明书", none, "", none, .register, "载明", "原产地以及境内代理商的名称、地址、联系方式"⟩
theorem rule_c970b2b2d406_17 (e : Evidence) :
    review check_c970b2b2d406_17 e = .missing ↔ gap check_c970b2b2d406_17 e :=
  gap_iff check_c970b2b2d406_17 e
example : tests check_c970b2b2d406_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

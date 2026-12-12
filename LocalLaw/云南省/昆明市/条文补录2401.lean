import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《昆明市人民代表大会代表议案处理程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a58e26d40
原文节选
第十二条（节选）　工作机构研究代表议案的情况，应当向议案审查委员会报告，
报告报送要求
-/
def check_d6e0292b4402_12 : Rule := ⟨"工作机构研究代表议案的情况，", none, "向议案审查委员会", none, .report, "报告", ""⟩
theorem rule_d6e0292b4402_12 (e : Evidence) :
    review check_d6e0292b4402_12 e = .missing ↔ gap check_d6e0292b4402_12 e :=
  gap_iff check_d6e0292b4402_12 e
example : tests check_d6e0292b4402_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十一条（节选）　不能按时提出议案的，提案人应当向主任会议报告。
报告报送要求
-/
def check_ad2f08168a05_11 : Rule := ⟨"不能按时提出议案的，提案人", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_ad2f08168a05_11 (e : Evidence) :
    review check_ad2f08168a05_11 e = .missing ↔ gap check_ad2f08168a05_11 e :=
  gap_iff check_ad2f08168a05_11 e
example : tests check_ad2f08168a05_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十六条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_ad2f08168a05_26 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_ad2f08168a05_26 (e : Evidence) :
    review check_ad2f08168a05_26 e = .missing ↔ gap check_ad2f08168a05_26 e :=
  gap_iff check_ad2f08168a05_26 e
example : tests check_ad2f08168a05_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第四十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_ad2f08168a05_43 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ad2f08168a05_43 (e : Evidence) :
    review check_ad2f08168a05_43 e = .missing ↔ gap check_ad2f08168a05_43 e :=
  gap_iff check_ad2f08168a05_43 e
example : tests check_ad2f08168a05_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_ad2f08168a05_54 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_ad2f08168a05_54 (e : Evidence) :
    review check_ad2f08168a05_54 e = .missing ↔ gap check_ad2f08168a05_54 e :=
  gap_iff check_ad2f08168a05_54 e
example : tests check_ad2f08168a05_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_2a43a59234a9_20 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_2a43a59234a9_20 (e : Evidence) :
    review check_2a43a59234a9_20 e = .missing ↔ gap check_2a43a59234a9_20 e :=
  gap_iff check_2a43a59234a9_20 e
example : tests check_2a43a59234a9_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d897238bf3188
原文节选
第九条（节选）　调查评价成果应当依法向社会公布。
公示公开要求
-/
def check_f8648c4fb3c6_9 : Rule := ⟨"调查评价成果", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_f8648c4fb3c6_9 (e : Evidence) :
    review check_f8648c4fb3c6_9 e = .missing ↔ gap check_f8648c4fb3c6_9 e :=
  gap_iff check_f8648c4fb3c6_9 e
example : tests check_f8648c4fb3c6_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第十九条（节选）　城市地下管线与建设工程同步实施的，工程建设单位应当向城市地下管线的行政管理部门和管线权属、使用单位通报拟实施项目有关情况，
通知告知要求
-/
def check_7ada2b8e38d2_19 : Rule := ⟨"城市地下管线与建设工程同步实施的，工程建设单位", none, "向城市地下管线的行政管理部门和管线权属、使用单位", none, .notify, "通报", "拟实施项目有关情况"⟩
theorem rule_7ada2b8e38d2_19 (e : Evidence) :
    review check_7ada2b8e38d2_19 e = .missing ↔ gap check_7ada2b8e38d2_19 e :=
  gap_iff check_7ada2b8e38d2_19 e
example : tests check_7ada2b8e38d2_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第二十条（节选）　年设计用水量在3万立方米以上的新建、改建、扩建建设项目，应当在可行性研究阶段编制用水节水评估报告，
报告报送要求
-/
def check_07a174633bef_20 : Rule := ⟨"年设计用水量在3万立方米以上的新建、改建、扩建建设项目，", none, "在可行性研究阶段编制用水节水评估", none, .report, "报告", ""⟩
theorem rule_07a174633bef_20 (e : Evidence) :
    review check_07a174633bef_20 e = .missing ↔ gap check_07a174633bef_20 e :=
  gap_iff check_07a174633bef_20 e
example : tests check_07a174633bef_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二十一条（节选）　初期运营满一年，城市轨道交通建设经营单位应当向市交通运输行政管理部门报送初期运营报告，
报告报送要求
-/
def check_9fe057337e06_21 : Rule := ⟨"初期运营满一年，城市轨道交通建设经营单位", none, "向市交通运输行政管理部门", none, .report, "报送", "初期运营报告"⟩
theorem rule_9fe057337e06_21 (e : Evidence) :
    review check_9fe057337e06_21 e = .missing ↔ gap check_9fe057337e06_21 e :=
  gap_iff check_9fe057337e06_21 e
example : tests check_9fe057337e06_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第二十三条（节选）　运营组织方案及其调整应当报市交通运输行政管理部门备案。
登记备案要求
-/
def check_9fe057337e06_23 : Rule := ⟨"运营组织方案及其调整", none, "报市交通运输行政管理部门", none, .register, "备案", ""⟩
theorem rule_9fe057337e06_23 (e : Evidence) :
    review check_9fe057337e06_23 e = .missing ↔ gap check_9fe057337e06_23 e :=
  gap_iff check_9fe057337e06_23 e
example : tests check_9fe057337e06_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第十九条（节选）　旅行社使用的法人印章、合同专用章及电子签章应当向市旅游行政主管部门备案。
登记备案要求
-/
def check_16951e37d460_19 : Rule := ⟨"旅行社使用的法人印章、合同专用章及电子签章", none, "向市旅游行政主管部门", none, .register, "备案", ""⟩
theorem rule_16951e37d460_19 (e : Evidence) :
    review check_16951e37d460_19 e = .missing ↔ gap check_16951e37d460_19 e :=
  gap_iff check_16951e37d460_19 e
example : tests check_16951e37d460_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8447d173c
原文节选
第九条（节选）　本市各类专业、部门档案馆的设立，应当报所在地县级以上档案行政主管部门备案，
登记备案要求
-/
def check_89fe06818301_9 : Rule := ⟨"本市各类专业、部门档案馆的设立，", none, "报所在地县级以上档案行政主管部门", none, .register, "备案", ""⟩
theorem rule_89fe06818301_9 (e : Evidence) :
    review check_89fe06818301_9 e = .missing ↔ gap check_89fe06818301_9 e :=
  gap_iff check_89fe06818301_9 e
example : tests check_89fe06818301_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市清水海保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1d58d629c8
原文节选
第二十七条（节选）　清水海保护机构和嵩明县、盘龙区、官渡区清水海管理部门应当公布举报电话、通信地址，
公示公开要求
-/
def check_09c65fb6cccb_27 : Rule := ⟨"清水海保护机构和嵩明县、盘龙区、官渡区清水海管理部门", none, "", none, .publish, "公布", "举报电话、通信地址"⟩
theorem rule_09c65fb6cccb_27 (e : Evidence) :
    review check_09c65fb6cccb_27 e = .missing ↔ gap check_09c65fb6cccb_27 e :=
  gap_iff check_09c65fb6cccb_27 e
example : tests check_09c65fb6cccb_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第十六条（节选）　燃气经营者停业、歇业的，应当在90个工作日前向燃气管理部门提交书面报告，
报告报送要求
-/
def check_e1db376a4822_16 : Rule := ⟨"燃气经营者停业、歇业的，", none, "在90个工作日前向燃气管理部门提交", some "书面", .report, "报告", ""⟩
theorem rule_e1db376a4822_16 (e : Evidence) :
    review check_e1db376a4822_16 e = .missing ↔ gap check_e1db376a4822_16 e :=
  gap_iff check_e1db376a4822_16 e
example : tests check_e1db376a4822_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《昆明市石林风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d1a25f02f2c
原文节选
第八条（节选）　经批准的石林风景名胜区规划、石林风景名胜区保护范围内的乡规划、镇规划和村庄规划应当向社会公布。
公示公开要求
-/
def check_55771e4f3040_8 : Rule := ⟨"经批准的石林风景名胜区规划、石林风景名胜区保护范围内的乡规划、镇规划和村庄规划", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_55771e4f3040_8 (e : Evidence) :
    review check_55771e4f3040_8 e = .missing ↔ gap check_55771e4f3040_8 e :=
  gap_iff check_55771e4f3040_8 e
example : tests check_55771e4f3040_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第二十一条（节选）　每年应当将用于发展老龄事业、老年体育事业的彩票公益金使用情况向社会公布。
公示公开要求
-/
def check_5e3c948f57b0_21 : Rule := ⟨"每年", none, "将用于发展老龄事业、老年体育事业的彩票公益金使用情况", some "向社会", .publish, "公布", ""⟩
theorem rule_5e3c948f57b0_21 (e : Evidence) :
    review check_5e3c948f57b0_21 e = .missing ↔ gap check_5e3c948f57b0_21 e :=
  gap_iff check_5e3c948f57b0_21 e
example : tests check_5e3c948f57b0_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

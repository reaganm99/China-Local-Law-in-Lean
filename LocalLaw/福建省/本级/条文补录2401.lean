import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a8dc95d80edd_25 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a8dc95d80edd_25 (e : Evidence) :
    review check_a8dc95d80edd_25 e = .missing ↔ gap check_a8dc95d80edd_25 e :=
  gap_iff check_a8dc95d80edd_25 e
example : tests check_a8dc95d80edd_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第五十一条（节选）　申请列入年度立法计划的立法建议项目，提出项目的单位应当提交立项申请报告。
报告报送要求
-/
def check_a8dc95d80edd_51 : Rule := ⟨"申请列入年度立法计划的立法建议项目，提出项目的单位", none, "", none, .report, "提交", "立项申请报告"⟩
theorem rule_a8dc95d80edd_51 (e : Evidence) :
    review check_a8dc95d80edd_51 e = .missing ↔ gap check_a8dc95d80edd_51 e :=
  gap_iff check_a8dc95d80edd_51 e
example : tests check_a8dc95d80edd_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十四条（节选）　省人大常委会任命和决定任命的国家机关工作人员，在就职时应当公开进行宪法宣誓。
公示公开要求
-/
def check_810702b3ed5d_24 : Rule := ⟨"省人大常委会任命和决定任命的国家机关工作人员，在就职时", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_810702b3ed5d_24 (e : Evidence) :
    review check_810702b3ed5d_24 e = .missing ↔ gap check_810702b3ed5d_24 e :=
  gap_iff check_810702b3ed5d_24 e
example : tests check_810702b3ed5d_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十条（节选）　执法检查监督组应当在检查后写出执法检查监督报告。
报告报送要求
-/
def check_7567bd1001b7_10 : Rule := ⟨"执法检查监督组", none, "在检查后写出执法检查监督", none, .report, "报告", ""⟩
theorem rule_7567bd1001b7_10 (e : Evidence) :
    review check_7567bd1001b7_10 e = .missing ↔ gap check_7567bd1001b7_10 e :=
  gap_iff check_7567bd1001b7_10 e
example : tests check_7567bd1001b7_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第四十八条（节选）　决定代理省人民检察院检察长，应当报最高人民检察院和全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_5c39907991c8_48 : Rule := ⟨"决定代理省人民检察院检察长，", none, "报最高人民检察院和全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_5c39907991c8_48 (e : Evidence) :
    review check_5c39907991c8_48 e = .missing ↔ gap check_5c39907991c8_48 e :=
  gap_iff check_5c39907991c8_48 e
example : tests check_5c39907991c8_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十三条（节选）　罢免由本省选出的全国人民代表大会代表的决议，应当依法报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_5c39907991c8_53 : Rule := ⟨"罢免由本省选出的全国人民代表大会代表的决议，", some "依法", "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_5c39907991c8_53 (e : Evidence) :
    review check_5c39907991c8_53 e = .missing ↔ gap check_5c39907991c8_53 e :=
  gap_iff check_5c39907991c8_53 e
example : tests check_5c39907991c8_53 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第四十二条（节选）　港口、船代、理货等收费主体应当公开收费标准，
公示公开要求
-/
def check_4cd3ec951b68_42 : Rule := ⟨"港口、船代、理货等收费主体", none, "", none, .publish, "公开", "收费标准"⟩
theorem rule_4cd3ec951b68_42 (e : Evidence) :
    review check_4cd3ec951b68_42 e = .missing ↔ gap check_4cd3ec951b68_42 e :=
  gap_iff check_4cd3ec951b68_42 e
example : tests check_4cd3ec951b68_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a5546b73
原文节选
第十五条（节选）　研究开发机构、高等院校等事业单位应当按照规定报送本单位上一年度科技成果转化情况的年度报告。
报告报送要求
-/
def check_36b1793e431f_15 : Rule := ⟨"研究开发机构、高等院校等事业单位", none, "按照规定报送本单位上一年度科技成果转化情况的年度", none, .report, "报告", ""⟩
theorem rule_36b1793e431f_15 (e : Evidence) :
    review check_36b1793e431f_15 e = .missing ↔ gap check_36b1793e431f_15 e :=
  gap_iff check_36b1793e431f_15 e
example : tests check_36b1793e431f_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第十条（节选）　农民专业合作社章程应当载明成员的出资方式、出资额。
登记备案要求
-/
def check_a8884e08eb54_10 : Rule := ⟨"农民专业合作社章程", none, "", none, .register, "载明", "成员的出资方式、出资额"⟩
theorem rule_a8884e08eb54_10 (e : Evidence) :
    review check_a8884e08eb54_10 e = .missing ↔ gap check_a8884e08eb54_10 e :=
  gap_iff check_a8884e08eb54_10 e
example : tests check_a8884e08eb54_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第六条（节选）　受赠人应当公开受赠财产的使用、管理情况，
公示公开要求
-/
def check_6549541c9c36_6 : Rule := ⟨"受赠人", none, "", none, .publish, "公开", "受赠财产的使用、管理情况"⟩
theorem rule_6549541c9c36_6 (e : Evidence) :
    review check_6549541c9c36_6 e = .missing ↔ gap check_6549541c9c36_6 e :=
  gap_iff check_6549541c9c36_6 e
example : tests check_6549541c9c36_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第二十三条（节选）　捐建工程项目竣工验收后，受赠人应当将工程建设资金的使用和工程质量验收情况向捐赠人通报。
通知告知要求
-/
def check_6549541c9c36_23 : Rule := ⟨"捐建工程项目竣工验收后，受赠人", none, "将工程建设资金的使用和工程质量验收情况向捐赠人", none, .notify, "通报", ""⟩
theorem rule_6549541c9c36_23 (e : Evidence) :
    review check_6549541c9c36_23 e = .missing ↔ gap check_6549541c9c36_23 e :=
  gap_iff check_6549541c9c36_23 e
example : tests check_6549541c9c36_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十二条（节选）　申报省历史文化名城，还应当提交历史文化街区的清单和说明材料。
报告报送要求
-/
def check_87beb5c038b7_12 : Rule := ⟨"申报省历史文化名城，还", none, "", none, .report, "提交", "历史文化街区的清单和说明材料"⟩
theorem rule_87beb5c038b7_12 (e : Evidence) :
    review check_87beb5c038b7_12 e = .missing ↔ gap check_87beb5c038b7_12 e :=
  gap_iff check_87beb5c038b7_12 e
example : tests check_87beb5c038b7_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第五十七条（节选）　初步代表候选人名单应当于选举日的五日以前公布，
公示公开要求
-/
def check_27c48bbf3fdd_57 : Rule := ⟨"初步代表候选人名单", none, "于选举日的五日以前", none, .publish, "公布", ""⟩
theorem rule_27c48bbf3fdd_57 (e : Evidence) :
    review check_27c48bbf3fdd_57 e = .missing ↔ gap check_27c48bbf3fdd_57 e :=
  gap_iff check_27c48bbf3fdd_57 e
example : tests check_27c48bbf3fdd_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第三十七条（节选）　抵押登记，应当向登记部门提交抵押合同和土地使用权证书。
报告报送要求
-/
def check_2e6325da2d62_37 : Rule := ⟨"抵押登记，", none, "向登记部门", none, .report, "提交", "抵押合同和土地使用权证书"⟩
theorem rule_2e6325da2d62_37 (e : Evidence) :
    review check_2e6325da2d62_37 e = .missing ↔ gap check_2e6325da2d62_37 e :=
  gap_iff check_2e6325da2d62_37 e
example : tests check_2e6325da2d62_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第十条（节选）　经批准的专项规划，应当在同级人民政府网站和当地主要新闻媒体公布。
公示公开要求
-/
def check_d29a035b8004_10 : Rule := ⟨"经批准的专项规划，", none, "在同级人民政府网站和当地主要新闻媒体", none, .publish, "公布", ""⟩
theorem rule_d29a035b8004_10 (e : Evidence) :
    review check_d29a035b8004_10 e = .missing ↔ gap check_d29a035b8004_10 e :=
  gap_iff check_d29a035b8004_10 e
example : tests check_d29a035b8004_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第二十八条（节选）　城乡生活垃圾监督管理部门应当公布大件废弃家具收集、运输单位的名单和联系电话。
公示公开要求
-/
def check_d29a035b8004_28 : Rule := ⟨"城乡生活垃圾监督管理部门", none, "", none, .publish, "公布", "大件废弃家具收集、运输单位的名单和联系电话"⟩
theorem rule_d29a035b8004_28 (e : Evidence) :
    review check_d29a035b8004_28 e = .missing ↔ gap check_d29a035b8004_28 e :=
  gap_iff check_d29a035b8004_28 e
example : tests check_d29a035b8004_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第六条（节选）　省、设区的市人民政府语言文字工作委员会按照国家有关语言文字工作评估标准和评估办法，对本行政区域内国家通用语言文字的使用和管理实施评估，评估结果应当向社会公布。
公示公开要求
-/
def check_7c0a4edf3beb_6 : Rule := ⟨"省、设区的市人民政府语言文字工作委员会按照国家有关语言文字工作评估标准和评估办法，对本行政区域内国家通用语言文字的使用和管理实施评估，评估结果", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_7c0a4edf3beb_6 (e : Evidence) :
    review check_7c0a4edf3beb_6 e = .missing ↔ gap check_7c0a4edf3beb_6 e :=
  gap_iff check_7c0a4edf3beb_6 e
example : tests check_7c0a4edf3beb_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十三条（节选）　组织编制机关应当在规定的期限内将研究处理情况向本级人民代表大会常务委员会书面报告。
报告报送要求
-/
def check_8bb9819fece5_13 : Rule := ⟨"组织编制机关", none, "在规定的期限内将研究处理情况向本级人民代表大会常务委员会", some "书面", .report, "报告", ""⟩
theorem rule_8bb9819fece5_13 (e : Evidence) :
    review check_8bb9819fece5_13 e = .missing ↔ gap check_8bb9819fece5_13 e :=
  gap_iff check_8bb9819fece5_13 e
example : tests check_8bb9819fece5_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十六条（节选）　省人民政府城乡规划主管部门、文物主管部门应当公布需要保护的城市优秀近现代建筑。
公示公开要求
-/
def check_8bb9819fece5_26 : Rule := ⟨"省人民政府城乡规划主管部门、文物主管部门", none, "", none, .publish, "公布", "需要保护的城市优秀近现代建筑"⟩
theorem rule_8bb9819fece5_26 (e : Evidence) :
    review check_8bb9819fece5_26 e = .missing ↔ gap check_8bb9819fece5_26 e :=
  gap_iff check_8bb9819fece5_26 e
example : tests check_8bb9819fece5_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287bbd0e37c2
原文节选
第二十八条（节选）　受理部门对归侨、侨眷提出的投诉应当在法定期限内作出答复。
通知告知要求
-/
def check_1d876f5b6e0a_28 : Rule := ⟨"受理部门对归侨、侨眷提出的投诉", none, "在法定期限内作出", none, .notify, "答复", ""⟩
theorem rule_1d876f5b6e0a_28 (e : Evidence) :
    review check_1d876f5b6e0a_28 e = .missing ↔ gap check_1d876f5b6e0a_28 e :=
  gap_iff check_1d876f5b6e0a_28 e
example : tests check_1d876f5b6e0a_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第十三条（节选）　残疾人机动轮椅车实行登记的，还应当提交县级以上残疾人联合会出具的所有人下肢残疾证明。
报告报送要求
-/
def check_cfc84faa2a5f_13 : Rule := ⟨"残疾人机动轮椅车实行登记的，还", none, "", none, .report, "提交", "县级以上残疾人联合会出具的所有人下肢残疾证明"⟩
theorem rule_cfc84faa2a5f_13 (e : Evidence) :
    review check_cfc84faa2a5f_13 e = .missing ↔ gap check_cfc84faa2a5f_13 e :=
  gap_iff check_cfc84faa2a5f_13 e
example : tests check_cfc84faa2a5f_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第十九条（节选）　人工繁育省重点保护野生动物、三有保护野生动物，应当向县级人民政府野生动物保护主管部门备案。
登记备案要求
-/
def check_428e7be28098_19 : Rule := ⟨"人工繁育省重点保护野生动物、三有保护野生动物，", none, "向县级人民政府野生动物保护主管部门", none, .register, "备案", ""⟩
theorem rule_428e7be28098_19 (e : Evidence) :
    review check_428e7be28098_19 e = .missing ↔ gap check_428e7be28098_19 e :=
  gap_iff check_428e7be28098_19 e
example : tests check_428e7be28098_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7c3b0855c4
原文节选
第二十六条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_428e7be28098_26 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_428e7be28098_26 (e : Evidence) :
    review check_428e7be28098_26 e = .missing ↔ gap check_428e7be28098_26 e :=
  gap_iff check_428e7be28098_26 e
example : tests check_428e7be28098_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef05a52ed8
原文节选
第十六条（节选）　标志的样品，应当在举行集会、游行、示威的前一日送达主管机关备案。
登记备案要求
-/
def check_1f0192212018_16 : Rule := ⟨"标志的样品，", none, "在举行集会、游行、示威的前一日送达主管机关", none, .register, "备案", ""⟩
theorem rule_1f0192212018_16 (e : Evidence) :
    review check_1f0192212018_16 e = .missing ↔ gap check_1f0192212018_16 e :=
  gap_iff check_1f0192212018_16 e
example : tests check_1f0192212018_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第二十六条（节选）　工程监理单位应当在工程竣工后如实出具工程质量评估报告。
报告报送要求
-/
def check_e9cdd2da3691_26 : Rule := ⟨"工程监理单位", none, "在工程竣工后如实出具工程质量评估", none, .report, "报告", ""⟩
theorem rule_e9cdd2da3691_26 (e : Evidence) :
    review check_e9cdd2da3691_26 e = .missing ↔ gap check_e9cdd2da3691_26 e :=
  gap_iff check_e9cdd2da3691_26 e
example : tests check_e9cdd2da3691_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第二十六条（节选）　重大督查事项，应当报请本级机关效能建设领导机构主要负责人批准后实施。
报告报送要求
-/
def check_711703063382_26 : Rule := ⟨"重大督查事项，", none, "", none, .report, "报请", "本级机关效能建设领导机构主要负责人批准后实施"⟩
theorem rule_711703063382_26 (e : Evidence) :
    review check_711703063382_26 e = .missing ↔ gap check_711703063382_26 e :=
  gap_iff check_711703063382_26 e
example : tests check_711703063382_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十七条（节选）　海域使用权人应当自填海项目工程竣工验收合格之日起三个月内按规定申请国有土地使用权登记，
登记备案要求
-/
def check_5d90097a694d_27 : Rule := ⟨"海域使用权人", none, "自填海项目工程竣工验收合格之日起三个月内按规定申请国有土地使用权", none, .register, "登记", ""⟩
theorem rule_5d90097a694d_27 (e : Evidence) :
    review check_5d90097a694d_27 e = .missing ↔ gap check_5d90097a694d_27 e :=
  gap_iff check_5d90097a694d_27 e
example : tests check_5d90097a694d_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第五十三条（节选）　有停水、停电、停气等情形的，物业服务企业应当在物业服务区域内醒目位置公告，
公示公开要求
-/
def check_52156570acf2_53 : Rule := ⟨"有停水、停电、停气等情形的，物业服务企业", none, "在物业服务区域内醒目位置", none, .publish, "公告", ""⟩
theorem rule_52156570acf2_53 (e : Evidence) :
    review check_52156570acf2_53 e = .missing ↔ gap check_52156570acf2_53 e :=
  gap_iff check_52156570acf2_53 e
example : tests check_52156570acf2_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十七条（节选）　设区的市编制、更新公共信用信息补充目录，应当报省社会信用综合管理部门备案。
登记备案要求
-/
def check_57dff31da651_17 : Rule := ⟨"设区的市编制、更新公共信用信息补充目录，", none, "报省社会信用综合管理部门", none, .register, "备案", ""⟩
theorem rule_57dff31da651_17 (e : Evidence) :
    review check_57dff31da651_17 e = .missing ↔ gap check_57dff31da651_17 e :=
  gap_iff check_57dff31da651_17 e
example : tests check_57dff31da651_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十二条（节选）　设区的市制定、更新的失信惩戒措施补充清单，还应当报省社会信用综合管理部门备案。
登记备案要求
-/
def check_57dff31da651_32 : Rule := ⟨"设区的市制定、更新的失信惩戒措施补充清单，还", none, "报省社会信用综合管理部门", none, .register, "备案", ""⟩
theorem rule_57dff31da651_32 (e : Evidence) :
    review check_57dff31da651_32 e = .missing ↔ gap check_57dff31da651_32 e :=
  gap_iff check_57dff31da651_32 e
example : tests check_57dff31da651_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十九条（节选）　绿色建筑的物业服务合同应当载明符合绿色建筑运营要求的内容。
登记备案要求
-/
def check_86fe564a3c5e_19 : Rule := ⟨"绿色建筑的物业服务合同", none, "", none, .register, "载明", "符合绿色建筑运营要求的内容"⟩
theorem rule_86fe564a3c5e_19 (e : Evidence) :
    review check_86fe564a3c5e_19 e = .missing ↔ gap check_86fe564a3c5e_19 e :=
  gap_iff check_86fe564a3c5e_19 e
example : tests check_86fe564a3c5e_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十一条（节选）　公告应当载明实施强制拆除的时间、相关依据、财物搬离期限等内容。
登记备案要求
-/
def check_bb9214469b24_21 : Rule := ⟨"公告", none, "", none, .register, "载明", "实施强制拆除的时间、相关依据、财物搬离期限等内容"⟩
theorem rule_bb9214469b24_21 (e : Evidence) :
    review check_bb9214469b24_21 e = .missing ↔ gap check_bb9214469b24_21 e :=
  gap_iff check_bb9214469b24_21 e
example : tests check_bb9214469b24_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十七条（节选）　初步审查意见及其处理情况的报告应当印发本级人民代表大会代表。
文件送达要求
-/
def check_d4eef2272051_17 : Rule := ⟨"初步审查意见及其处理情况的报告", none, "", none, .deliver, "印发", "本级人民代表大会代表"⟩
theorem rule_d4eef2272051_17 (e : Evidence) :
    review check_d4eef2272051_17 e = .missing ↔ gap check_d4eef2272051_17 e :=
  gap_iff check_d4eef2272051_17 e
example : tests check_d4eef2272051_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十七条（节选）　政府应当依法将研究处理情况向本级人大常委会提出报告。
报告报送要求
-/
def check_d4eef2272051_27 : Rule := ⟨"政府", some "依法", "将研究处理情况向本级人大常委会提出", none, .report, "报告", ""⟩
theorem rule_d4eef2272051_27 (e : Evidence) :
    review check_d4eef2272051_27 e = .missing ↔ gap check_d4eef2272051_27 e :=
  gap_iff check_d4eef2272051_27 e
example : tests check_d4eef2272051_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第三十七条（节选）　相关部门、单位应当向人大常委会提交专项资金、重大项目资金绩效评价结果、审计结果报告。
报告报送要求
-/
def check_d4eef2272051_37 : Rule := ⟨"相关部门、单位", none, "向人大常委会", none, .report, "提交", "专项资金、重大项目资金绩效评价结果、审计结果报告"⟩
theorem rule_d4eef2272051_37 (e : Evidence) :
    review check_d4eef2272051_37 e = .missing ↔ gap check_d4eef2272051_37 e :=
  gap_iff check_d4eef2272051_37 e
example : tests check_d4eef2272051_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

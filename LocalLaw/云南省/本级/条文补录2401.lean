import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《云南省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838cb877848
原文节选
第十四条（节选）　经大会主席团通过的关于议案处理意见的报告，应当印发大会全体代表。
文件送达要求
-/
def check_e9109e2158a0_14 : Rule := ⟨"经大会主席团通过的关于议案处理意见的报告，", none, "", none, .deliver, "印发", "大会全体代表"⟩
theorem rule_e9109e2158a0_14 (e : Evidence) :
    review check_e9109e2158a0_14 e = .missing ↔ gap check_e9109e2158a0_14 e :=
  gap_iff check_e9109e2158a0_14 e
example : tests check_e9109e2158a0_14 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第三十条（节选）　提案人修改完善后再次向常务委员会提出的，有关委员会应当向主任会议报告，
报告报送要求
-/
def check_97c3cc85b930_30 : Rule := ⟨"提案人修改完善后再次向常务委员会提出的，有关委员会", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_97c3cc85b930_30 (e : Evidence) :
    review check_97c3cc85b930_30 e = .missing ↔ gap check_97c3cc85b930_30 e :=
  gap_iff check_97c3cc85b930_30 e
example : tests check_97c3cc85b930_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十一条（节选）　因故确需适当推迟提请决定任命的个别人员，提名人应当向省人大常委会主任会议报告。
报告报送要求
-/
def check_07c036b9f43e_21 : Rule := ⟨"因故确需适当推迟提请决定任命的个别人员，提名人", none, "向省人大常委会主任会议", none, .report, "报告", ""⟩
theorem rule_07c036b9f43e_21 (e : Evidence) :
    review check_07c036b9f43e_21 e = .missing ↔ gap check_07c036b9f43e_21 e :=
  gap_iff check_07c036b9f43e_21 e
example : tests check_07c036b9f43e_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01846c4ac27920bb
原文节选
第二十六条（节选）　省人民代表大会闭会期间，省人大常委会认为省高级人民法院院长需要撤换的，应当报请全国人民代表大会常务委员会批准。
报告报送要求
-/
def check_07c036b9f43e_26 : Rule := ⟨"省人民代表大会闭会期间，省人大常委会认为省高级人民法院院长需要撤换的，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_07c036b9f43e_26 (e : Evidence) :
    review check_07c036b9f43e_26 e = .missing ↔ gap check_07c036b9f43e_26 e :=
  gap_iff check_07c036b9f43e_26 e
example : tests check_07c036b9f43e_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会经济工作监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d230c6119b
原文节选
第十五条（节选）　省人民政府应当在3个月内将研究办理情况向省人大常委会书面报告。
报告报送要求
-/
def check_45e8c844b237_15 : Rule := ⟨"省人民政府", none, "在3个月内将研究办理情况向省人大常委会", some "书面", .report, "报告", ""⟩
theorem rule_45e8c844b237_15 (e : Evidence) :
    review check_45e8c844b237_15 e = .missing ↔ gap check_45e8c844b237_15 e :=
  gap_iff check_45e8c844b237_15 e
example : tests check_45e8c844b237_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第七条（节选）　省人大常委会通过的地方性法规和决议、决定，常委会的重要工作安排、重要活动情况，应当通过《云南省人民代表大会常务委员会公报》、《云南人大》、《人大要情通报》、云南人大网站等形式向省人大代表通报。
通知告知要求
-/
def check_801d57c97d13_7 : Rule := ⟨"省人大常委会通过的地方性法规和决议、决定，常委会的重要工作安排、重要活动情况，", none, "通过《云南省人民代表大会常务委员会公报》、《云南人大》、《人大要情通报》、云南人大网站等形式向省人大代表", none, .notify, "通报", ""⟩
theorem rule_801d57c97d13_7 (e : Evidence) :
    review check_801d57c97d13_7 e = .missing ↔ gap check_801d57c97d13_7 e :=
  gap_iff check_801d57c97d13_7 e
example : tests check_801d57c97d13_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十三条（节选）　常务委员会分组会议审议议案和有关报告时，应当通知有关部门派人到会，
通知告知要求
-/
def check_3160e2171dd0_33 : Rule := ⟨"常务委员会分组会议审议议案和有关报告时，", none, "", none, .notify, "通知", "有关部门派人到会"⟩
theorem rule_3160e2171dd0_33 (e : Evidence) :
    review check_3160e2171dd0_33 e = .missing ↔ gap check_3160e2171dd0_33 e :=
  gap_iff check_3160e2171dd0_33 e
example : tests check_3160e2171dd0_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十五条（节选）　在专门委员会会议上答复的，有关的委员会应当将答复质询的情况向主席团报告，
报告报送要求
-/
def check_b8a7c30951b7_65 : Rule := ⟨"在专门委员会会议上答复的，有关的委员会", none, "将答复质询的情况向主席团", none, .report, "报告", ""⟩
theorem rule_b8a7c30951b7_65 (e : Evidence) :
    review check_b8a7c30951b7_65 e = .missing ↔ gap check_b8a7c30951b7_65 e :=
  gap_iff check_b8a7c30951b7_65 e
example : tests check_b8a7c30951b7_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十七条（节选）　选举委员会汇总的代表候选人名单及代表候选人的基本情况，应当在选举日的15日以前按选区以姓名笔画顺序排列向选民公布，
公示公开要求
-/
def check_dbd3652ddcc7_37 : Rule := ⟨"选举委员会汇总的代表候选人名单及代表候选人的基本情况，", none, "在选举日的15日以前按选区以姓名笔画顺序排列向选民", none, .publish, "公布", ""⟩
theorem rule_dbd3652ddcc7_37 (e : Evidence) :
    review check_dbd3652ddcc7_37 e = .missing ↔ gap check_dbd3652ddcc7_37 e :=
  gap_iff check_dbd3652ddcc7_37 e
example : tests check_dbd3652ddcc7_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十八条（节选）　对代表提出的建议、批评和意见，承办单位应当自交办之日起3个月内答复。
通知告知要求
-/
def check_e934690c6559_18 : Rule := ⟨"对代表提出的建议、批评和意见，承办单位", none, "自交办之日起3个月内", none, .notify, "答复", ""⟩
theorem rule_e934690c6559_18 (e : Evidence) :
    review check_e934690c6559_18 e = .missing ↔ gap check_e934690c6559_18 e :=
  gap_iff check_e934690c6559_18 e
example : tests check_e934690c6559_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第二十条（节选）　承办单位对代表建议、批评和意见的答复，应当抄送代表工作机构；
报告报送要求
-/
def check_e934690c6559_20 : Rule := ⟨"承办单位对代表建议、批评和意见的答复，", none, "", none, .report, "抄送", "代表工作机构"⟩
theorem rule_e934690c6559_20 (e : Evidence) :
    review check_e934690c6559_20 e = .missing ↔ gap check_e934690c6559_20 e :=
  gap_iff check_e934690c6559_20 e
example : tests check_e934690c6559_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第三十条（节选）　人民政府、人民法院、人民检察院每年应当向本级人大常委会报告办理代表建议、批评和意见的情况，
报告报送要求
-/
def check_e934690c6559_30 : Rule := ⟨"人民政府、人民法院、人民检察院每年", none, "向本级人大常委会", none, .report, "报告", "办理代表建议、批评和意见的情况"⟩
theorem rule_e934690c6559_30 (e : Evidence) :
    review check_e934690c6559_30 e = .missing ↔ gap check_e934690c6559_30 e :=
  gap_iff check_e934690c6559_30 e
example : tests check_e934690c6559_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第十二条（节选）　有关国家机关和组织依照地方性法规、自治条例、单行条例（以下称法规）的明确要求对专门事项制定的配套规范性文件，应当报送法规制定机关备案；
登记备案要求
-/
def check_82e591382a37_12 : Rule := ⟨"有关国家机关和组织依照地方性法规、自治条例、单行条例（以下称法规）的明确要求对专门事项制定的配套规范性文件，", none, "报送法规制定机关", none, .register, "备案", ""⟩
theorem rule_82e591382a37_12 (e : Evidence) :
    review check_82e591382a37_12 e = .missing ↔ gap check_82e591382a37_12 e :=
  gap_iff check_82e591382a37_12 e
example : tests check_82e591382a37_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601927000f9555e45
原文节选
第五十条（节选）　提请人民代表大会审议的人民代表大会常务委员会工作报告应当报告开展备案审查工作的有关情况。
报告报送要求
-/
def check_82e591382a37_50 : Rule := ⟨"提请人民代表大会审议的人民代表大会常务委员会工作报告", none, "", none, .report, "报告", "开展备案审查工作的有关情况"⟩
theorem rule_82e591382a37_50 (e : Evidence) :
    review check_82e591382a37_50 e = .missing ↔ gap check_82e591382a37_50 e :=
  gap_iff check_82e591382a37_50 e
example : tests check_82e591382a37_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十四条（节选）　设区的市、县（市）人民政府自然资源主管部门应当将本级人民政府确定的建设用地年度供应计划在政府网站上向社会公布。
公示公开要求
-/
def check_05f6355fd45e_44 : Rule := ⟨"设区的市、县（市）人民政府自然资源主管部门", none, "将本级人民政府确定的建设用地年度供应计划在政府网站上", some "向社会", .publish, "公布", ""⟩
theorem rule_05f6355fd45e_44 (e : Evidence) :
    review check_05f6355fd45e_44 e = .missing ↔ gap check_05f6355fd45e_44 e :=
  gap_iff check_05f6355fd45e_44 e
example : tests check_05f6355fd45e_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第五十七条（节选）　集体经营性建设用地出让、出租等书面合同应当依法载明设区的市、县（市）人民政府自然资源主管部门提出的规划条件，
登记备案要求
-/
def check_05f6355fd45e_57 : Rule := ⟨"集体经营性建设用地出让、出租等书面合同", some "依法", "", none, .register, "载明", "设区的市、县（市）人民政府自然资源主管部门提出的规划条件"⟩
theorem rule_05f6355fd45e_57 (e : Evidence) :
    review check_05f6355fd45e_57 e = .missing ↔ gap check_05f6355fd45e_57 e :=
  gap_iff check_05f6355fd45e_57 e
example : tests check_05f6355fd45e_57 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十二条（节选）　地方土壤污染风险管控标准应当报国务院生态环境主管部门备案。
登记备案要求
-/
def check_ab2f3d2a2ddd_32 : Rule := ⟨"地方土壤污染风险管控标准", none, "报国务院生态环境主管部门", none, .register, "备案", ""⟩
theorem rule_ab2f3d2a2ddd_32 (e : Evidence) :
    review check_ab2f3d2a2ddd_32 e = .missing ↔ gap check_ab2f3d2a2ddd_32 e :=
  gap_iff check_ab2f3d2a2ddd_32 e
example : tests check_ab2f3d2a2ddd_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第十三条（节选）　以县级以上行政区域名称冠名的地方志应当在出版后3个月内报送上级人民政府负责地方志工作的机构备案。
登记备案要求
-/
def check_d100e2576239_13 : Rule := ⟨"以县级以上行政区域名称冠名的地方志", none, "在出版后3个月内报送上级人民政府负责地方志工作的机构", none, .register, "备案", ""⟩
theorem rule_d100e2576239_13 (e : Evidence) :
    review check_d100e2576239_13 e = .missing ↔ gap check_d100e2576239_13 e :=
  gap_iff check_d100e2576239_13 e
example : tests check_d100e2576239_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十一条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_7174976d2d29_11 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_7174976d2d29_11 (e : Evidence) :
    review check_7174976d2d29_11 e = .missing ↔ gap check_7174976d2d29_11 e :=
  gap_iff check_7174976d2d29_11 e
example : tests check_7174976d2d29_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第二十六条（节选）　宗教团体、宗教院校、宗教活动场所应当按照规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_e4e4c62831a2_26 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_e4e4c62831a2_26 (e : Evidence) :
    review check_e4e4c62831a2_26 e = .missing ↔ gap check_e4e4c62831a2_26 e :=
  gap_iff check_e4e4c62831a2_26 e
example : tests check_e4e4c62831a2_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第七条（节选）　常务委员会行使监督职权的情况，应当向本级人民代表大会报告，
报告报送要求
-/
def check_3bc990566fe4_7 : Rule := ⟨"常务委员会行使监督职权的情况，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_3bc990566fe4_7 (e : Evidence) :
    review check_3bc990566fe4_7 e = .missing ↔ gap check_3bc990566fe4_7 e :=
  gap_iff check_3bc990566fe4_7 e
example : tests check_3bc990566fe4_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十四条（节选）　质询应当在本次常务委员会会议期间答复；
通知告知要求
-/
def check_3bc990566fe4_54 : Rule := ⟨"质询", none, "在本次常务委员会会议期间", none, .notify, "答复", ""⟩
theorem rule_3bc990566fe4_54 (e : Evidence) :
    review check_3bc990566fe4_54 e = .missing ↔ gap check_3bc990566fe4_54 e :=
  gap_iff check_3bc990566fe4_54 e
example : tests check_3bc990566fe4_54 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第五十六条（节选）　受质询机关答复前，提质询案的常务委员会组成人员要求撤回的，应当向主任会议书面说明理由；
通知告知要求
-/
def check_3bc990566fe4_56 : Rule := ⟨"受质询机关答复前，提质询案的常务委员会组成人员要求撤回的，", none, "向主任会议", some "书面", .notify, "说明理由", ""⟩
theorem rule_3bc990566fe4_56 (e : Evidence) :
    review check_3bc990566fe4_56 e = .missing ↔ gap check_3bc990566fe4_56 e :=
  gap_iff check_3bc990566fe4_56 e
example : tests check_3bc990566fe4_56 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十条（节选）　纳入基本建设程序的建设工程，负责项目备案、核准、审批的县级以上发展改革、工业和信息化、建设、交通、水利、电力、铁路、民航等部门，应当将项目基本情况和抗震设防要求采用情况送同级地震工作主管部门备案。
登记备案要求
-/
def check_6f45621a6835_10 : Rule := ⟨"纳入基本建设程序的建设工程，负责项目备案、核准、审批的县级以上发展改革、工业和信息化、建设、交通、水利、电力、铁路、民航等部门，", none, "将项目基本情况和抗震设防要求采用情况送同级地震工作主管部门", none, .register, "备案", ""⟩
theorem rule_6f45621a6835_10 (e : Evidence) :
    review check_6f45621a6835_10 e = .missing ↔ gap check_6f45621a6835_10 e :=
  gap_iff check_6f45621a6835_10 e
example : tests check_6f45621a6835_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十九条（节选）　县级人民政府征兵办公室对批准入伍的应征公民名单，应当在机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处公示，
公示公开要求
-/
def check_4cf538d97d2c_29 : Rule := ⟨"县级人民政府征兵办公室对批准入伍的应征公民名单，", none, "在机关、团体、企业事业单位以及其他组织和乡（镇）人民政府、街道办事处", none, .publish, "公示", ""⟩
theorem rule_4cf538d97d2c_29 (e : Evidence) :
    review check_4cf538d97d2c_29 e = .missing ↔ gap check_4cf538d97d2c_29 e :=
  gap_iff check_4cf538d97d2c_29 e
example : tests check_4cf538d97d2c_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第九条（节选）　设置、使用无线电台，应当向无线电管理机构提交申请书、选址方案和无线电发射设备型号核准证。
报告报送要求
-/
def check_aeea00442006_9 : Rule := ⟨"设置、使用无线电台，", none, "向无线电管理机构", none, .report, "提交", "申请书、选址方案和无线电发射设备型号核准证"⟩
theorem rule_aeea00442006_9 (e : Evidence) :
    review check_aeea00442006_9 e = .missing ↔ gap check_aeea00442006_9 e :=
  gap_iff check_aeea00442006_9 e
example : tests check_aeea00442006_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十二条（节选）　在船舶、机车、航空器上的制式无线电台，申领无线电台执照后，应当报省无线电管理机构备案。
登记备案要求
-/
def check_aeea00442006_12 : Rule := ⟨"在船舶、机车、航空器上的制式无线电台，申领无线电台执照后，", none, "报省无线电管理机构", none, .register, "备案", ""⟩
theorem rule_aeea00442006_12 (e : Evidence) :
    review check_aeea00442006_12 e = .missing ↔ gap check_aeea00442006_12 e :=
  gap_iff check_aeea00442006_12 e
example : tests check_aeea00442006_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第十八条（节选）　使用国家无线电管理机构委托指配频率的管理部门，应当将指配频率报省无线电管理机构备案。
登记备案要求
-/
def check_aeea00442006_18 : Rule := ⟨"使用国家无线电管理机构委托指配频率的管理部门，", none, "将指配频率报省无线电管理机构", none, .register, "备案", ""⟩
theorem rule_aeea00442006_18 (e : Evidence) :
    review check_aeea00442006_18 e = .missing ↔ gap check_aeea00442006_18 e :=
  gap_iff check_aeea00442006_18 e
example : tests check_aeea00442006_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第六条（节选）　需要建立相对独立的平面坐标系统的单位，应当向省人民政府测绘地理信息主管部门提交申请书、论证报告、技术方案和与国家坐标系统相联系的方案。
报告报送要求
-/
def check_b472300564e1_6 : Rule := ⟨"需要建立相对独立的平面坐标系统的单位，", none, "向省人民政府测绘地理信息主管部门", none, .report, "提交", "申请书、论证报告、技术方案和与国家坐标系统相联系的方案"⟩
theorem rule_b472300564e1_6 (e : Evidence) :
    review check_b472300564e1_6 e = .missing ↔ gap check_b472300564e1_6 e :=
  gap_iff check_b472300564e1_6 e
example : tests check_b472300564e1_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第十条（节选）　审计机关依法对社会保险费的征缴和收支管理情况进行审计，审计结果应当向社会公告。
公示公开要求
-/
def check_86cf78450574_10 : Rule := ⟨"审计机关依法对社会保险费的征缴和收支管理情况进行审计，审计结果", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_86cf78450574_10 (e : Evidence) :
    review check_86cf78450574_10 e = .missing ↔ gap check_86cf78450574_10 e :=
  gap_iff check_86cf78450574_10 e
example : tests check_86cf78450574_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第十七条（节选）　每年应当将用于发展养老服务、老年体育事业的彩票公益金使用情况向社会公布。
公示公开要求
-/
def check_7f478852bd49_17 : Rule := ⟨"每年", none, "将用于发展养老服务、老年体育事业的彩票公益金使用情况", some "向社会", .publish, "公布", ""⟩
theorem rule_7f478852bd49_17 (e : Evidence) :
    review check_7f478852bd49_17 e = .missing ↔ gap check_7f478852bd49_17 e :=
  gap_iff check_7f478852bd49_17 e
example : tests check_7f478852bd49_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

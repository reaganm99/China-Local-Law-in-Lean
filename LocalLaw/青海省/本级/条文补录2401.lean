import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第十六条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_9b97a36c3f65_16 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_9b97a36c3f65_16 (e : Evidence) :
    review check_9b97a36c3f65_16 e = .missing ↔ gap check_9b97a36c3f65_16 e :=
  gap_iff check_9b97a36c3f65_16 e
example : tests check_9b97a36c3f65_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第二十七条（节选）　主席团在闭会期间的工作,应当向本级人民代表大会报告。
报告报送要求
-/
def check_9b97a36c3f65_27 : Rule := ⟨"主席团在闭会期间的工作,", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_9b97a36c3f65_27 (e : Evidence) :
    review check_9b97a36c3f65_27 e = .missing ↔ gap check_9b97a36c3f65_27 e :=
  gap_iff check_9b97a36c3f65_27 e
example : tests check_9b97a36c3f65_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第二十三条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_e847b4816944_23 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_e847b4816944_23 (e : Evidence) :
    review check_e847b4816944_23 e = .missing ↔ gap check_e847b4816944_23 e :=
  gap_iff check_e847b4816944_23 e
example : tests check_e847b4816944_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_e847b4816944_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e847b4816944_38 (e : Evidence) :
    review check_e847b4816944_38 e = .missing ↔ gap check_e847b4816944_38 e :=
  gap_iff check_e847b4816944_38 e
example : tests check_e847b4816944_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十一条（节选）　设区的市、自治州的人民代表大会及其常务委员会制定的地方性法规，自治州、自治县人民代表大会制定的自治条例、单行条例，应当报请省人民代表大会常务委员会审查批准。
报告报送要求
-/
def check_e847b4816944_51 : Rule := ⟨"设区的市、自治州的人民代表大会及其常务委员会制定的地方性法规，自治州、自治县人民代表大会制定的自治条例、单行条例，", none, "", none, .report, "报请", "省人民代表大会常务委员会审查批准"⟩
theorem rule_e847b4816944_51 (e : Evidence) :
    review check_e847b4816944_51 e = .missing ↔ gap check_e847b4816944_51 e :=
  gap_iff check_e847b4816944_51 e
example : tests check_e847b4816944_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第七条（节选）　常委会会议召开前，常委会办公厅应当提前发送有关会议材料，
文件送达要求
-/
def check_9617f1cc44be_7 : Rule := ⟨"常委会会议召开前，常委会办公厅", some "提前", "", none, .deliver, "发送", "有关会议材料"⟩
theorem rule_9617f1cc44be_7 (e : Evidence) :
    review check_9617f1cc44be_7 e = .missing ↔ gap check_9617f1cc44be_7 e :=
  gap_iff check_9617f1cc44be_7 e
example : tests check_9617f1cc44be_7 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第十四条（节选）　省人大常委会讨论、决定重大事项的有关情况，应当向省人大代表通报，
通知告知要求
-/
def check_cd7700c51e5c_14 : Rule := ⟨"省人大常委会讨论、决定重大事项的有关情况，", none, "向省人大代表", none, .notify, "通报", ""⟩
theorem rule_cd7700c51e5c_14 (e : Evidence) :
    review check_cd7700c51e5c_14 e = .missing ↔ gap check_cd7700c51e5c_14 e :=
  gap_iff check_cd7700c51e5c_14 e
example : tests check_cd7700c51e5c_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十三条（节选）　调查委员会应当向常务委员会提出调查报告。
报告报送要求
-/
def check_e2000a668a9f_33 : Rule := ⟨"调查委员会", none, "向常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_e2000a668a9f_33 (e : Evidence) :
    review check_e2000a668a9f_33 e = .missing ↔ gap check_e2000a668a9f_33 e :=
  gap_iff check_e2000a668a9f_33 e
example : tests check_e2000a668a9f_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十八条（节选）　有关机关应当在规定期限内将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_e2000a668a9f_38 : Rule := ⟨"有关机关", none, "在规定期限内将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_e2000a668a9f_38 (e : Evidence) :
    review check_e2000a668a9f_38 e = .missing ↔ gap check_e2000a668a9f_38 e :=
  gap_iff check_e2000a668a9f_38 e
example : tests check_e2000a668a9f_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第十六条（节选）　会议讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_b84ce2eb02a2_16 : Rule := ⟨"会议讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_b84ce2eb02a2_16 (e : Evidence) :
    review check_b84ce2eb02a2_16 e = .missing ↔ gap check_b84ce2eb02a2_16 e :=
  gap_iff check_b84ce2eb02a2_16 e
example : tests check_b84ce2eb02a2_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十八条（节选）　罢免全国人民代表大会代表，应当报全国人民代表大会常务委员会备案。
登记备案要求
-/
def check_b84ce2eb02a2_48 : Rule := ⟨"罢免全国人民代表大会代表，", none, "报全国人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_b84ce2eb02a2_48 (e : Evidence) :
    review check_b84ce2eb02a2_48 e = .missing ↔ gap check_b84ce2eb02a2_48 e :=
  gap_iff check_b84ce2eb02a2_48 e
example : tests check_b84ce2eb02a2_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第十二条（节选）　收费单位应当将收缴依据和标准在收费场所和单位门户网站进行公示。
公示公开要求
-/
def check_b0874dab98fa_12 : Rule := ⟨"收费单位", none, "将收缴依据和标准在收费场所和单位门户网站", some "进行", .publish, "公示", ""⟩
theorem rule_b0874dab98fa_12 (e : Evidence) :
    review check_b0874dab98fa_12 e = .missing ↔ gap check_b0874dab98fa_12 e :=
  gap_iff check_b0874dab98fa_12 e
example : tests check_b0874dab98fa_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十四条（节选）　对代表联名提出的建议，应当答复联名的每位代表，
通知告知要求
-/
def check_19b73bc83fbb_24 : Rule := ⟨"对代表联名提出的建议，", none, "", none, .notify, "答复", "联名的每位代表"⟩
theorem rule_19b73bc83fbb_24 (e : Evidence) :
    review check_19b73bc83fbb_24 e = .missing ↔ gap check_19b73bc83fbb_24 e :=
  gap_iff check_19b73bc83fbb_24 e
example : tests check_19b73bc83fbb_24 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第二十六条（节选）　代表建议办理完毕后，人民政府、人民法院、人民检察院及有关机关或组织，应当在接办后７个月内将办理情况向常务委员会提出书面报告，
报告报送要求
-/
def check_19b73bc83fbb_26 : Rule := ⟨"代表建议办理完毕后，人民政府、人民法院、人民检察院及有关机关或组织，", none, "在接办后７个月内将办理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_19b73bc83fbb_26 (e : Evidence) :
    review check_19b73bc83fbb_26 e = .missing ↔ gap check_19b73bc83fbb_26 e :=
  gap_iff check_19b73bc83fbb_26 e
example : tests check_19b73bc83fbb_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第十四条（节选）　约谈情况应当向社会公开。
公示公开要求
-/
def check_938f4dc14bcd_14 : Rule := ⟨"约谈情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_938f4dc14bcd_14 (e : Evidence) :
    review check_938f4dc14bcd_14 e = .missing ↔ gap check_938f4dc14bcd_14 e :=
  gap_iff check_938f4dc14bcd_14 e
example : tests check_938f4dc14bcd_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第四十一条（节选）　宗教团体、宗教院校、宗教活动场所应当按照有关规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_f3c20823b84a_41 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照有关规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_f3c20823b84a_41 (e : Evidence) :
    review check_f3c20823b84a_41 e = .missing ↔ gap check_f3c20823b84a_41 e :=
  gap_iff check_f3c20823b84a_41 e
example : tests check_f3c20823b84a_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十九条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当于一个月内书面向交办机构和代表反馈。
通知告知要求
-/
def check_934efe060df5_29 : Rule := ⟨"有关机关、组织对报告中提出的意见和建议的研究处理情况", none, "于一个月内书面向交办机构和代表", none, .notify, "反馈", ""⟩
theorem rule_934efe060df5_29 (e : Evidence) :
    review check_934efe060df5_29 e = .missing ↔ gap check_934efe060df5_29 e :=
  gap_iff check_934efe060df5_29 e
example : tests check_934efe060df5_29 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第四十七条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复。
通知告知要求
-/
def check_934efe060df5_47 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_934efe060df5_47 (e : Evidence) :
    review check_934efe060df5_47 e = .missing ↔ gap check_934efe060df5_47 e :=
  gap_iff check_934efe060df5_47 e
example : tests check_934efe060df5_47 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十三条（节选）　申请办理建设工程规划许可证，应当提交建设项目选址意见书，
报告报送要求
-/
def check_06da40a84176_33 : Rule := ⟨"申请办理建设工程规划许可证，", none, "", none, .report, "提交", "建设项目选址意见书"⟩
theorem rule_06da40a84176_33 (e : Evidence) :
    review check_06da40a84176_33 e = .missing ↔ gap check_06da40a84176_33 e :=
  gap_iff check_06da40a84176_33 e
example : tests check_06da40a84176_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第五十八条（节选）　县级以上人民政府城乡规划主管部门和乡、镇人民政府应当公布举报电话和电子邮箱，
公示公开要求
-/
def check_06da40a84176_58 : Rule := ⟨"县级以上人民政府城乡规划主管部门和乡、镇人民政府", none, "", none, .publish, "公布", "举报电话和电子邮箱"⟩
theorem rule_06da40a84176_58 (e : Evidence) :
    review check_06da40a84176_58 e = .missing ↔ gap check_06da40a84176_58 e :=
  gap_iff check_06da40a84176_58 e
example : tests check_06da40a84176_58 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7052379266f
原文节选
第十二条（节选）　涉及全体居民利益的重大事项，必须提交居民会议讨论决定。
报告报送要求
-/
def check_2e3d8934cd13_12 : Rule := ⟨"涉及全体居民利益的重大事项，", none, "", none, .report, "提交", "居民会议讨论决定"⟩
theorem rule_2e3d8934cd13_12 (e : Evidence) :
    review check_2e3d8934cd13_12 e = .missing ↔ gap check_2e3d8934cd13_12 e :=
  gap_iff check_2e3d8934cd13_12 e
example : tests check_2e3d8934cd13_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第二十二条（节选）　申请残疾人机动轮椅车登记的，还应当提交下肢残疾证明。
报告报送要求
-/
def check_066e86fbdc3a_22 : Rule := ⟨"申请残疾人机动轮椅车登记的，还", none, "", none, .report, "提交", "下肢残疾证明"⟩
theorem rule_066e86fbdc3a_22 (e : Evidence) :
    review check_066e86fbdc3a_22 e = .missing ↔ gap check_066e86fbdc3a_22 e :=
  gap_iff check_066e86fbdc3a_22 e
example : tests check_066e86fbdc3a_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第三十四条（节选）　旅游经营者应当公开服务项目、内容和收费标准，
公示公开要求
-/
def check_6b7d01b36648_34 : Rule := ⟨"旅游经营者", none, "", none, .publish, "公开", "服务项目、内容和收费标准"⟩
theorem rule_6b7d01b36648_34 (e : Evidence) :
    review check_6b7d01b36648_34 e = .missing ↔ gap check_6b7d01b36648_34 e :=
  gap_iff check_6b7d01b36648_34 e
example : tests check_6b7d01b36648_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第二十九条（节选）　物业管理委员会的人员组成，应当在物业管理区域内公告。
公示公开要求
-/
def check_e5747f0801cf_29 : Rule := ⟨"物业管理委员会的人员组成，", none, "在物业管理区域内", none, .publish, "公告", ""⟩
theorem rule_e5747f0801cf_29 (e : Evidence) :
    review check_e5747f0801cf_29 e = .missing ↔ gap check_e5747f0801cf_29 e :=
  gap_iff check_e5747f0801cf_29 e
example : tests check_e5747f0801cf_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第十条（节选）　行政许可事项清单实行动态管理，清单内容发生变化的，应当按照编制程序及时调整公布。
公示公开要求
-/
def check_3b67ee5ada2f_10 : Rule := ⟨"行政许可事项清单实行动态管理，清单内容发生变化的，", none, "按照编制程序及时调整", none, .publish, "公布", ""⟩
theorem rule_3b67ee5ada2f_10 (e : Evidence) :
    review check_3b67ee5ada2f_10 e = .missing ↔ gap check_3b67ee5ada2f_10 e :=
  gap_iff check_3b67ee5ada2f_10 e
example : tests check_3b67ee5ada2f_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc1ce114030c
原文节选
第五十四条（节选）　县级以上人民代表大会及其常务委员会批准的预算、预算调整方案、决算、审计工作报告、审计查出问题整改情况报告的决议决定，应当报送上一级人民代表大会常务委员会备案。
登记备案要求
-/
def check_0da8de37db15_54 : Rule := ⟨"县级以上人民代表大会及其常务委员会批准的预算、预算调整方案、决算、审计工作报告、审计查出问题整改情况报告的决议决定，", none, "报送上一级人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_0da8de37db15_54 (e : Evidence) :
    review check_0da8de37db15_54 e = .missing ↔ gap check_0da8de37db15_54 e :=
  gap_iff check_0da8de37db15_54 e
example : tests check_0da8de37db15_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《青海省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410a2027c633c
原文节选
第二十二条（节选）　食品摊贩登记卡应当载明食品摊贩的姓名、住址、联系方式、经营品种以及经营地点、时段等信息。
登记备案要求
-/
def check_356f829d330f_22 : Rule := ⟨"食品摊贩登记卡", none, "", none, .register, "载明", "食品摊贩的姓名、住址、联系方式、经营品种以及经营地点、时段等信息"⟩
theorem rule_356f829d330f_22 (e : Evidence) :
    review check_356f829d330f_22 e = .missing ↔ gap check_356f829d330f_22 e :=
  gap_iff check_356f829d330f_22 e
example : tests check_356f829d330f_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

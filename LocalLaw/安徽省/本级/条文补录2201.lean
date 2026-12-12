import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第八条（节选）　奖励办法由省人民政府制定。
制定编制主体
-/
def check_f5980266d9bc_8 : Rule := ⟨"奖励办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_f5980266d9bc_8 (e : Evidence) :
    review check_f5980266d9bc_8 e = .missing ↔ gap check_f5980266d9bc_8 e :=
  gap_iff check_f5980266d9bc_8 e
example : tests check_f5980266d9bc_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第三十二条（节选）　乡镇人民代表大会代表的资格，由乡镇人民代表大会代表资格审查委员会审查并提出报告，
决定审批主体
-/
def check_c2c6ff74b783_32 : Rule := ⟨"乡镇人民代表大会代表的资格，", "乡镇人民代表大会代表资格审查委员会", .decide, "审查并提出报告", false, false⟩
theorem rule_c2c6ff74b783_32 (e : Evidence) :
    review check_c2c6ff74b783_32 e = .missing ↔ gap check_c2c6ff74b783_32 e :=
  gap_iff check_c2c6ff74b783_32 e
example : tests check_c2c6ff74b783_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十七条（节选）　省人民代表大会通过的法规，由大会主席团发布公告，
公告发布主体
-/
def check_f6f074ff7291_17 : Rule := ⟨"省人民代表大会通过的法规，", "大会主席团", .publish, "发布公告", false, false⟩
theorem rule_f6f074ff7291_17 (e : Evidence) :
    review check_f6f074ff7291_17 e = .missing ↔ gap check_f6f074ff7291_17 e :=
  gap_iff check_f6f074ff7291_17 e
example : tests check_f6f074ff7291_17 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十条（节选）　常务委员会通过的法规，由常务委员会发布公告，
公告发布主体
-/
def check_f6f074ff7291_50 : Rule := ⟨"常务委员会通过的法规，", "常务委员会", .publish, "发布公告", false, false⟩
theorem rule_f6f074ff7291_50 (e : Evidence) :
    review check_f6f074ff7291_50 e = .missing ↔ gap check_f6f074ff7291_50 e :=
  gap_iff check_f6f074ff7291_50 e
example : tests check_f6f074ff7291_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第五十一条（节选）　报请批准的法规，由省人民代表大会常务委员会法制工作委员会承担审查具体工作，
办理管理主体
-/
def check_f6f074ff7291_51 : Rule := ⟨"报请批准的法规，", "省人民代表大会常务委员会法制工作委员会", .administer, "承担审查具体工作", false, false⟩
theorem rule_f6f074ff7291_51 (e : Evidence) :
    review check_f6f074ff7291_51 e = .missing ↔ gap check_f6f074ff7291_51 e :=
  gap_iff check_f6f074ff7291_51 e
example : tests check_f6f074ff7291_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第六十一条（节选）　省人民代表大会常务委员会工作委员会拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_f6f074ff7291_61 : Rule := ⟨"省人民代表大会常务委员会工作委员会拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_f6f074ff7291_61 (e : Evidence) :
    review check_f6f074ff7291_61 e = .missing ↔ gap check_f6f074ff7291_61 e :=
  gap_iff check_f6f074ff7291_61 e
example : tests check_f6f074ff7291_61 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会专题询问办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da35255c4921
原文节选
第五条（节选）　询问的议题需要调整的，由主任会议决定。
决定审批主体
-/
def check_02df75c25954_5 : Rule := ⟨"询问的议题需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_02df75c25954_5 (e : Evidence) :
    review check_02df75c25954_5 e = .missing ↔ gap check_02df75c25954_5 e :=
  gap_iff check_02df75c25954_5 e
example : tests check_02df75c25954_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第十四条（节选）　决定省人民检察院代理检察长之后，由省人民检察院报最高人民检察院和全国人民代表大会常务委员会备案。
办理管理主体
-/
def check_71f958398023_14 : Rule := ⟨"决定省人民检察院代理检察长之后，", "省人民检察院报最高人民检察院和全国人民代表大会常务委员会", .administer, "备案", false, false⟩
theorem rule_71f958398023_14 (e : Evidence) :
    review check_71f958398023_14 e = .missing ↔ gap check_71f958398023_14 e :=
  gap_iff check_71f958398023_14 e
example : tests check_71f958398023_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会关于省人民政府、省高级人民法院、省人民检察院工作人员任前审查和任后监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce9ff1bb0
原文节选
第十条（节选）　每年述职的具体人员由任免工作机构商省高级人民法院、省人民检察院有关工作机构确定。
决定审批主体
-/
def check_696ac2433f5d_10 : Rule := ⟨"每年述职的具体人员", "任免工作机构商省高级人民法院、省人民检察院有关工作机构", .decide, "确定", false, false⟩
theorem rule_696ac2433f5d_10 (e : Evidence) :
    review check_696ac2433f5d_10 e = .missing ↔ gap check_696ac2433f5d_10 e :=
  gap_iff check_696ac2433f5d_10 e
example : tests check_696ac2433f5d_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十一条（节选）　省人大常委会主任会议提出的重大事项的议案、报告，由省人大常委会会议审议。
决定审批主体
-/
def check_5e3c62c7c5ba_11 : Rule := ⟨"省人大常委会主任会议提出的重大事项的议案、报告，", "省人大常委会会议", .decide, "审议", false, false⟩
theorem rule_5e3c62c7c5ba_11 (e : Evidence) :
    review check_5e3c62c7c5ba_11 e = .missing ↔ gap check_5e3c62c7c5ba_11 e :=
  gap_iff check_5e3c62c7c5ba_11 e
example : tests check_5e3c62c7c5ba_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece74ff1903b0
原文节选
第十八条（节选）　督办情况的报告由主任会议决定印发常委会组成人员。
决定审批主体
-/
def check_5e3c62c7c5ba_18 : Rule := ⟨"督办情况的报告", "主任会议", .decide, "决定印发常委会组成人员", false, false⟩
theorem rule_5e3c62c7c5ba_18 (e : Evidence) :
    review check_5e3c62c7c5ba_18 e = .missing ↔ gap check_5e3c62c7c5ba_18 e :=
  gap_iff check_5e3c62c7c5ba_18 e
example : tests check_5e3c62c7c5ba_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第七条（节选）　常务委员会会议议程草案由主任会议拟定，
制定编制主体
-/
def check_2ae63ddb6c9a_7 : Rule := ⟨"常务委员会会议议程草案", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_2ae63ddb6c9a_7 (e : Evidence) :
    review check_2ae63ddb6c9a_7 e = .missing ↔ gap check_2ae63ddb6c9a_7 e :=
  gap_iff check_2ae63ddb6c9a_7 e
example : tests check_2ae63ddb6c9a_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十六条（节选）　省人民代表大会决定授权常务委员会审议的议案，由主任会议决定提请常务委员会会议审议；
决定审批主体
-/
def check_2ae63ddb6c9a_16 : Rule := ⟨"省人民代表大会决定授权常务委员会审议的议案，", "主任会议", .decide, "决定提请常务委员会会议审议", false, false⟩
theorem rule_2ae63ddb6c9a_16 (e : Evidence) :
    review check_2ae63ddb6c9a_16 e = .missing ↔ gap check_2ae63ddb6c9a_16 e :=
  gap_iff check_2ae63ddb6c9a_16 e
example : tests check_2ae63ddb6c9a_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七条（节选）　会议召开的时间由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_718df954bca4_7 : Rule := ⟨"会议召开的时间", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_718df954bca4_7 (e : Evidence) :
    review check_718df954bca4_7 e = .missing ↔ gap check_718df954bca4_7 e :=
  gap_iff check_718df954bca4_7 e
example : tests check_718df954bca4_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第五十六条（节选）　选举办法由省人民代表大会决定。
决定审批主体
-/
def check_718df954bca4_56 : Rule := ⟨"选举办法", "省人民代表大会", .decide, "决定", false, false⟩
theorem rule_718df954bca4_56 (e : Evidence) :
    review check_718df954bca4_56 e = .missing ↔ gap check_718df954bca4_56 e :=
  gap_iff check_718df954bca4_56 e
example : tests check_718df954bca4_56 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第七十九条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_718df954bca4_79 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_718df954bca4_79 (e : Evidence) :
    review check_718df954bca4_79 e = .missing ↔ gap check_718df954bca4_79 e :=
  gap_iff check_718df954bca4_79 e
example : tests check_718df954bca4_79 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第十一条（节选）　对公证机构和公证员按照国家和省规定实行执业年度考核，考核结果由省人民政府司法行政部门向社会公告，
公告发布主体
-/
def check_76c26e2caae5_11 : Rule := ⟨"对公证机构和公证员按照国家和省规定实行执业年度考核，考核结果", "省人民政府司法行政部门", .publish, "向社会公告", false, false⟩
theorem rule_76c26e2caae5_11 (e : Evidence) :
    review check_76c26e2caae5_11 e = .missing ↔ gap check_76c26e2caae5_11 e :=
  gap_iff check_76c26e2caae5_11 e
example : tests check_76c26e2caae5_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省公路安全保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301651226c0260037
原文节选
第二十五条（节选）　乡道、村道的养护由乡镇人民政府负责；
办理管理主体
-/
def check_1546c9175fe3_25 : Rule := ⟨"乡道、村道的养护", "乡镇人民政府", .administer, "负责", false, false⟩
theorem rule_1546c9175fe3_25 (e : Evidence) :
    review check_1546c9175fe3_25 e = .missing ↔ gap check_1546c9175fe3_25 e :=
  gap_iff check_1546c9175fe3_25 e
example : tests check_1546c9175fe3_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十一条（节选）　无公害农产品的生产技术规范由省农业行政主管部门组织制定，
组织实施主体
-/
def check_41386f0ad75b_11 : Rule := ⟨"无公害农产品的生产技术规范", "省农业行政主管部门", .organize, "组织制定", false, false⟩
theorem rule_41386f0ad75b_11 (e : Evidence) :
    review check_41386f0ad75b_11 e = .missing ↔ gap check_41386f0ad75b_11 e :=
  gap_iff check_41386f0ad75b_11 e
example : tests check_41386f0ad75b_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第九条（节选）　乡道、村道规划由县级人民政府交通运输行政主管部门协助乡镇人民政府编制，
制定编制主体
-/
def check_77511b143c63_9 : Rule := ⟨"乡道、村道规划", "县级人民政府交通运输行政主管部门协助乡镇人民政府", .prepare, "编制", false, false⟩
theorem rule_77511b143c63_9 (e : Evidence) :
    review check_77511b143c63_9 e = .missing ↔ gap check_77511b143c63_9 e :=
  gap_iff check_77511b143c63_9 e
example : tests check_77511b143c63_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十四条（节选）　二级以上农村公路和中型以上农村公路桥梁、隧道、渡口工程项目的设计，分初步设计和施工图设计两个阶段进行，其设计方案由设区的市人民政府交通运输行政主管部门审批；
决定审批主体
-/
def check_77511b143c63_14 : Rule := ⟨"二级以上农村公路和中型以上农村公路桥梁、隧道、渡口工程项目的设计，分初步设计和施工图设计两个阶段进行，其设计方案", "设区的市人民政府交通运输行政主管部门", .decide, "审批", false, false⟩
theorem rule_77511b143c63_14 (e : Evidence) :
    review check_77511b143c63_14 e = .missing ↔ gap check_77511b143c63_14 e :=
  gap_iff check_77511b143c63_14 e
example : tests check_77511b143c63_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecec82c190887
原文节选
第十六条（节选）　二级以上农村公路和中型以上农村公路桥梁、隧道、渡口工程项目的施工许可，由设区的市人民政府交通运输行政主管部门实施；
组织实施主体
-/
def check_77511b143c63_16 : Rule := ⟨"二级以上农村公路和中型以上农村公路桥梁、隧道、渡口工程项目的施工许可，", "设区的市人民政府交通运输行政主管部门", .organize, "实施", false, false⟩
theorem rule_77511b143c63_16 (e : Evidence) :
    review check_77511b143c63_16 e = .missing ↔ gap check_77511b143c63_16 e :=
  gap_iff check_77511b143c63_16 e
example : tests check_77511b143c63_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省办理人民代表大会代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b26a0b0a6c
原文节选
第六条（节选）　人大代表向本级人民代表大会及其常务委员会、乡镇人民代表大会主席团提出的建议、批评和意见，由本级人民代表大会常务委员会有关办事机构、乡镇人民代表大会主席团及时交有关机关、组织办理。
办理管理主体
-/
def check_ae8044a84025_6 : Rule := ⟨"人大代表向本级人民代表大会及其常务委员会、乡镇人民代表大会主席团提出的建议、批评和意见，", "本级人民代表大会常务委员会有关办事机构、乡镇人民代表大会主席团及时交有关机关、组织", .administer, "办理", false, false⟩
theorem rule_ae8044a84025_6 (e : Evidence) :
    review check_ae8044a84025_6 e = .missing ↔ gap check_ae8044a84025_6 e :=
  gap_iff check_ae8044a84025_6 e
example : tests check_ae8044a84025_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十三条（节选）　事故调查、处理费用，由责任单位承担。
办理管理主体
-/
def check_4c8391f57392_33 : Rule := ⟨"事故调查、处理费用，", "责任单位", .administer, "承担", false, false⟩
theorem rule_4c8391f57392_33 (e : Evidence) :
    review check_4c8391f57392_33 e = .missing ↔ gap check_4c8391f57392_33 e :=
  gap_iff check_4c8391f57392_33 e
example : tests check_4c8391f57392_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会执法检查工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0dcaaec25ee
原文节选
第十三条（节选）　执法检查报告由主任会议决定提请常务委员会审议。
决定审批主体
-/
def check_f14b4dd1680f_13 : Rule := ⟨"执法检查报告", "主任会议", .decide, "决定提请常务委员会审议", false, false⟩
theorem rule_f14b4dd1680f_13 (e : Evidence) :
    review check_f14b4dd1680f_13 e = .missing ↔ gap check_f14b4dd1680f_13 e :=
  gap_iff check_f14b4dd1680f_13 e
example : tests check_f14b4dd1680f_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941af7c8a264df
原文节选
第十条（节选）　两个以上制定机关联合制定的规范性文件，由主办机关负责报送备案。
办理管理主体
-/
def check_b59bc37483d7_10 : Rule := ⟨"两个以上制定机关联合制定的规范性文件，", "主办机关", .administer, "负责报送备案", false, false⟩
theorem rule_b59bc37483d7_10 (e : Evidence) :
    review check_b59bc37483d7_10 e = .missing ↔ gap check_b59bc37483d7_10 e :=
  gap_iff check_b59bc37483d7_10 e
example : tests check_b59bc37483d7_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第十四条（节选）　省人民代表大会代表的具体名额，由全国人民代表大会常务委员会确定。
决定审批主体
-/
def check_8238333422ae_14 : Rule := ⟨"省人民代表大会代表的具体名额，", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_8238333422ae_14 (e : Evidence) :
    review check_8238333422ae_14 e = .missing ↔ gap check_8238333422ae_14 e :=
  gap_iff check_8238333422ae_14 e
example : tests check_8238333422ae_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十条（节选）　农村个人之间、个人与农村集体所有制单位之间发生土地权属争议，由争议土地所在地乡（镇）人民政府处理。
办理管理主体
-/
def check_a790cf29f769_30 : Rule := ⟨"农村个人之间、个人与农村集体所有制单位之间发生土地权属争议，", "争议土地所在地乡（镇）人民政府", .administer, "处理", false, false⟩
theorem rule_a790cf29f769_30 (e : Evidence) :
    review check_a790cf29f769_30 e = .missing ↔ gap check_a790cf29f769_30 e :=
  gap_iff check_a790cf29f769_30 e
example : tests check_a790cf29f769_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十二条（节选）　省域城镇体系规划由省人民政府组织编制，
组织实施主体
-/
def check_c6e0413dde15_12 : Rule := ⟨"省域城镇体系规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_c6e0413dde15_12 (e : Evidence) :
    review check_c6e0413dde15_12 e = .missing ↔ gap check_c6e0413dde15_12 e :=
  gap_iff check_c6e0413dde15_12 e
example : tests check_c6e0413dde15_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第十三条（节选）　城市总体规划由城市人民政府组织编制，
组织实施主体
-/
def check_c6e0413dde15_13 : Rule := ⟨"城市总体规划", "城市人民政府", .organize, "组织编制", false, false⟩
theorem rule_c6e0413dde15_13 (e : Evidence) :
    review check_c6e0413dde15_13 e = .missing ↔ gap check_c6e0413dde15_13 e :=
  gap_iff check_c6e0413dde15_13 e
example : tests check_c6e0413dde15_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城市居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b3eafcf1006
原文节选
第二十五条（节选）　居民委员会选举结果由居民选举委员会按程序报街道办事处备案。
办理管理主体
-/
def check_3dc27f4d1066_25 : Rule := ⟨"居民委员会选举结果", "居民选举委员会按程序报街道办事处", .administer, "备案", false, false⟩
theorem rule_3dc27f4d1066_25 (e : Evidence) :
    review check_3dc27f4d1066_25 e = .missing ↔ gap check_3dc27f4d1066_25 e :=
  gap_iff check_3dc27f4d1066_25 e
example : tests check_3dc27f4d1066_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第二十五条（节选）　城市环境卫生的清扫时间、保洁标准和城市生活废弃物的倾倒地点、方式，由城市人民政府市容环境卫生行政主管部门规定。
制定编制主体
-/
def check_1c86b9f9bc44_25 : Rule := ⟨"城市环境卫生的清扫时间、保洁标准和城市生活废弃物的倾倒地点、方式，", "城市人民政府市容环境卫生行政主管部门", .prepare, "规定", false, false⟩
theorem rule_1c86b9f9bc44_25 (e : Evidence) :
    review check_1c86b9f9bc44_25 e = .missing ↔ gap check_1c86b9f9bc44_25 e :=
  gap_iff check_1c86b9f9bc44_25 e
example : tests check_1c86b9f9bc44_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十三条（节选）　城镇公共供水以总水表结算的，总水表及总水表水源侧的供水设施由供水单位负责管理和维护；
办理管理主体
-/
def check_d8df6690cc69_43 : Rule := ⟨"城镇公共供水以总水表结算的，总水表及总水表水源侧的供水设施", "供水单位", .administer, "负责管理和维护", false, false⟩
theorem rule_d8df6690cc69_43 (e : Evidence) :
    review check_d8df6690cc69_43 e = .missing ↔ gap check_d8df6690cc69_43 e :=
  gap_iff check_d8df6690cc69_43 e
example : tests check_d8df6690cc69_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十一条（节选）　基本农田保护区划定后，由县级人民政府的上一级人民政府组织有关部门按照划定基本农田保护区技术规程验收。
组织实施主体
-/
def check_65c0a827f5db_11 : Rule := ⟨"基本农田保护区划定后，", "县级人民政府的上一级人民政府", .organize, "组织有关部门按照划定基本农田保护区技术规程验收", false, false⟩
theorem rule_65c0a827f5db_11 (e : Evidence) :
    review check_65c0a827f5db_11 e = .missing ↔ gap check_65c0a827f5db_11 e :=
  gap_iff check_65c0a827f5db_11 e
example : tests check_65c0a827f5db_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十条（节选）　基本农田保护区耕地开垦费由县级以上人民政府土地管理部门负责征收，
办理管理主体
-/
def check_65c0a827f5db_20 : Rule := ⟨"基本农田保护区耕地开垦费", "县级以上人民政府土地管理部门", .administer, "负责征收", false, false⟩
theorem rule_65c0a827f5db_20 (e : Evidence) :
    review check_65c0a827f5db_20 e = .missing ↔ gap check_65c0a827f5db_20 e :=
  gap_iff check_65c0a827f5db_20 e
example : tests check_65c0a827f5db_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第三十条（节选）　行政调解的具体办法，由省人民政府制定。
制定编制主体
-/
def check_45e59abc919f_30 : Rule := ⟨"行政调解的具体办法，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_45e59abc919f_30 (e : Evidence) :
    review check_45e59abc919f_30 e = .missing ↔ gap check_45e59abc919f_30 e :=
  gap_iff check_45e59abc919f_30 e
example : tests check_45e59abc919f_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第五十条（节选）　在临时地点集体进行宗教活动时，由县级以上宗教事务主管部门管理。
办理管理主体
-/
def check_761811f510b9_50 : Rule := ⟨"在临时地点集体进行宗教活动时，", "县级以上宗教事务主管部门", .administer, "管理", false, false⟩
theorem rule_761811f510b9_50 (e : Evidence) :
    review check_761811f510b9_50 e = .missing ↔ gap check_761811f510b9_50 e :=
  gap_iff check_761811f510b9_50 e
example : tests check_761811f510b9_50 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第九条（节选）　其工作计划、推广资金、在编人员由县级人民政府农业技术推广部门安排管理。
办理管理主体
-/
def check_071f394fdd6b_9 : Rule := ⟨"其工作计划、推广资金、在编人员", "县级人民政府农业技术推广部门", .administer, "安排管理", false, false⟩
theorem rule_071f394fdd6b_9 (e : Evidence) :
    review check_071f394fdd6b_9 e = .missing ↔ gap check_071f394fdd6b_9 e :=
  gap_iff check_071f394fdd6b_9 e
example : tests check_071f394fdd6b_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十七条（节选）　评估的办法由省人民政府制定。
制定编制主体
-/
def check_b5b9dd7015e2_17 : Rule := ⟨"评估的办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_b5b9dd7015e2_17 (e : Evidence) :
    review check_b5b9dd7015e2_17 e = .missing ↔ gap check_b5b9dd7015e2_17 e :=
  gap_iff check_b5b9dd7015e2_17 e
example : tests check_b5b9dd7015e2_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第八条（节选）　省国土空间总体规划由省人民政府组织编制，
组织实施主体
-/
def check_9f8569187095_8 : Rule := ⟨"省国土空间总体规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_9f8569187095_8 (e : Evidence) :
    review check_9f8569187095_8 e = .missing ↔ gap check_9f8569187095_8 e :=
  gap_iff check_9f8569187095_8 e
example : tests check_9f8569187095_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第十条（节选）　城镇开发边界内的国土空间详细规划，由设区的市、县（市）人民政府自然资源主管部门组织编制，
组织实施主体
-/
def check_9f8569187095_10 : Rule := ⟨"城镇开发边界内的国土空间详细规划，", "设区的市、县（市）人民政府自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_9f8569187095_10 (e : Evidence) :
    review check_9f8569187095_10 e = .missing ↔ gap check_9f8569187095_10 e :=
  gap_iff check_9f8569187095_10 e
example : tests check_9f8569187095_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十二条（节选）　耕地开垦费标准由省人民政府发展改革、财政、自然资源等有关部门制定，
制定编制主体
-/
def check_9f8569187095_22 : Rule := ⟨"耕地开垦费标准", "省人民政府发展改革、财政、自然资源等有关部门", .prepare, "制定", false, false⟩
theorem rule_9f8569187095_22 (e : Evidence) :
    review check_9f8569187095_22 e = .missing ↔ gap check_9f8569187095_22 e :=
  gap_iff check_9f8569187095_22 e
example : tests check_9f8569187095_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第三十条（节选）　土地征收办法由省人民政府另行制定。
制定编制主体
-/
def check_9f8569187095_30 : Rule := ⟨"土地征收办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_9f8569187095_30 (e : Evidence) :
    review check_9f8569187095_30 e = .missing ↔ gap check_9f8569187095_30 e :=
  gap_iff check_9f8569187095_30 e
example : tests check_9f8569187095_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十二条（节选）　居民委员会的办公用房，由当地人民政府统筹解决。
组织实施主体
-/
def check_207c37535c43_22 : Rule := ⟨"居民委员会的办公用房，", "当地人民政府", .organize, "统筹解决", false, false⟩
theorem rule_207c37535c43_22 (e : Evidence) :
    review check_207c37535c43_22 e = .missing ↔ gap check_207c37535c43_22 e :=
  gap_iff check_207c37535c43_22 e
example : tests check_207c37535c43_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十七条（节选）　本办法具体应用中的问题，由省民政部门负责解释。
办理管理主体
-/
def check_207c37535c43_27 : Rule := ⟨"本办法具体应用中的问题，", "省民政部门", .administer, "负责解释", false, false⟩
theorem rule_207c37535c43_27 (e : Evidence) :
    review check_207c37535c43_27 e = .missing ↔ gap check_207c37535c43_27 e :=
  gap_iff check_207c37535c43_27 e
example : tests check_207c37535c43_27 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第三十二条（节选）　本办法应用中的具体问题，由省教育行政部门负责解释。
办理管理主体
-/
def check_1c27c6e89571_32 : Rule := ⟨"本办法应用中的具体问题，", "省教育行政部门", .administer, "负责解释", false, false⟩
theorem rule_1c27c6e89571_32 (e : Evidence) :
    review check_1c27c6e89571_32 e = .missing ↔ gap check_1c27c6e89571_32 e :=
  gap_iff check_1c27c6e89571_32 e
example : tests check_1c27c6e89571_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第七条（节选）　封山育林区由当地人民政府公布，
公告发布主体
-/
def check_772ad1cc7705_7 : Rule := ⟨"封山育林区", "当地人民政府", .publish, "公布", false, false⟩
theorem rule_772ad1cc7705_7 (e : Evidence) :
    review check_772ad1cc7705_7 e = .missing ↔ gap check_772ad1cc7705_7 e :=
  gap_iff check_772ad1cc7705_7 e
example : tests check_772ad1cc7705_7 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第九条（节选）　松材线虫病的防治办法由省人民政府制定。
制定编制主体
-/
def check_772ad1cc7705_9 : Rule := ⟨"松材线虫病的防治办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_772ad1cc7705_9 (e : Evidence) :
    review check_772ad1cc7705_9 e = .missing ↔ gap check_772ad1cc7705_9 e :=
  gap_iff check_772ad1cc7705_9 e
example : tests check_772ad1cc7705_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第三十三条（节选）　本办法应用中的具体问题，由省卫生健康主管部门负责解释。
办理管理主体
-/
def check_69b69d4a2061_33 : Rule := ⟨"本办法应用中的具体问题，", "省卫生健康主管部门", .administer, "负责解释", false, false⟩
theorem rule_69b69d4a2061_33 (e : Evidence) :
    review check_69b69d4a2061_33 e = .missing ↔ gap check_69b69d4a2061_33 e :=
  gap_iff check_69b69d4a2061_33 e
example : tests check_69b69d4a2061_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第五条（节选）　对增殖和保护渔业资源、发展渔业生产、进行渔业科研等方面取得显著成绩的单位和个人，由各级人民政府给予奖励。
办理管理主体
-/
def check_8d566647e2ed_5 : Rule := ⟨"对增殖和保护渔业资源、发展渔业生产、进行渔业科研等方面取得显著成绩的单位和个人，", "各级人民政府", .administer, "给予奖励", false, false⟩
theorem rule_8d566647e2ed_5 (e : Evidence) :
    review check_8d566647e2ed_5 e = .missing ↔ gap check_8d566647e2ed_5 e :=
  gap_iff check_8d566647e2ed_5 e
example : tests check_8d566647e2ed_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第三十三条（节选）　本行政区域的渔业，由本行政区域的渔业行政主管部门监督管理；
办理管理主体
-/
def check_8d566647e2ed_33 : Rule := ⟨"本行政区域的渔业，", "本行政区域的渔业行政主管部门", .administer, "监督管理", false, false⟩
theorem rule_8d566647e2ed_33 (e : Evidence) :
    review check_8d566647e2ed_33 e = .missing ↔ gap check_8d566647e2ed_33 e :=
  gap_iff check_8d566647e2ed_33 e
example : tests check_8d566647e2ed_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十五条（节选）　烟草专卖防伪标识由省烟草专卖行政主管部门统一管理。
办理管理主体
-/
def check_88171c16cdfe_15 : Rule := ⟨"烟草专卖防伪标识", "省烟草专卖行政主管部门", .administer, "统一管理", false, false⟩
theorem rule_88171c16cdfe_15 (e : Evidence) :
    review check_88171c16cdfe_15 e = .missing ↔ gap check_88171c16cdfe_15 e :=
  gap_iff check_88171c16cdfe_15 e
example : tests check_88171c16cdfe_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十条（节选）　需要在公共区域增加配电设施布点的，由供电企业报规划部门批准。
决定审批主体
-/
def check_b06286f3bb1d_50 : Rule := ⟨"需要在公共区域增加配电设施布点的，", "供电企业报规划部门", .decide, "批准", false, false⟩
theorem rule_b06286f3bb1d_50 (e : Evidence) :
    review check_b06286f3bb1d_50 e = .missing ↔ gap check_b06286f3bb1d_50 e :=
  gap_iff check_b06286f3bb1d_50 e
example : tests check_b06286f3bb1d_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四条（节选）　乡（镇）村集体矿山企业和个体采矿的安全工作，由矿山企业主管部门管理，
办理管理主体
-/
def check_f641ea2e23fc_4 : Rule := ⟨"乡（镇）村集体矿山企业和个体采矿的安全工作，", "矿山企业主管部门", .administer, "管理", false, false⟩
theorem rule_f641ea2e23fc_4 (e : Evidence) :
    review check_f641ea2e23fc_4 e = .missing ↔ gap check_f641ea2e23fc_4 e :=
  gap_iff check_f641ea2e23fc_4 e
example : tests check_f641ea2e23fc_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第五十五条（节选）　本办法应用中的具体问题，由省劳动行政主管部门负责解释。
办理管理主体
-/
def check_f641ea2e23fc_55 : Rule := ⟨"本办法应用中的具体问题，", "省劳动行政主管部门", .administer, "负责解释", false, false⟩
theorem rule_f641ea2e23fc_55 (e : Evidence) :
    review check_f641ea2e23fc_55 e = .missing ↔ gap check_f641ea2e23fc_55 e :=
  gap_iff check_f641ea2e23fc_55 e
example : tests check_f641ea2e23fc_55 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第二十四条（节选）　具体办法和发放标准由设区的市、县级人民政府制定。
制定编制主体
-/
def check_c7d8836680aa_24 : Rule := ⟨"具体办法和发放标准", "设区的市、县级人民政府", .prepare, "制定", false, false⟩
theorem rule_c7d8836680aa_24 (e : Evidence) :
    review check_c7d8836680aa_24 e = .missing ↔ gap check_c7d8836680aa_24 e :=
  gap_iff check_c7d8836680aa_24 e
example : tests check_c7d8836680aa_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第二十三条（节选）　桥区水上航标由有管辖权的交通运输主管部门负责维护。
办理管理主体
-/
def check_b3248b2e4633_23 : Rule := ⟨"桥区水上航标", "有管辖权的交通运输主管部门", .administer, "负责维护", false, false⟩
theorem rule_b3248b2e4633_23 (e : Evidence) :
    review check_b3248b2e4633_23 e = .missing ↔ gap check_b3248b2e4633_23 e :=
  gap_iff check_b3248b2e4633_23 e
example : tests check_b3248b2e4633_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十五条（节选）　电动自行车、残疾人机动轮椅车等非机动车的登记种类，由省人民政府规定。
制定编制主体
-/
def check_aef7a980b8d3_15 : Rule := ⟨"电动自行车、残疾人机动轮椅车等非机动车的登记种类，", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_aef7a980b8d3_15 (e : Evidence) :
    review check_aef7a980b8d3_15 e = .missing ↔ gap check_aef7a980b8d3_15 e :=
  gap_iff check_aef7a980b8d3_15 e
example : tests check_aef7a980b8d3_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第二十一条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_aef7a980b8d3_21 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_aef7a980b8d3_21 (e : Evidence) :
    review check_aef7a980b8d3_21 e = .missing ↔ gap check_aef7a980b8d3_21 e :=
  gap_iff check_aef7a980b8d3_21 e
example : tests check_aef7a980b8d3_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第三十四条（节选）　对进入商品交易市场、网络交易平台的野生动物及其制品，由市场监督管理部门监督管理，
办理管理主体
-/
def check_ef072dd92fd9_34 : Rule := ⟨"对进入商品交易市场、网络交易平台的野生动物及其制品，", "市场监督管理部门", .administer, "监督管理", false, false⟩
theorem rule_ef072dd92fd9_34 (e : Evidence) :
    review check_ef072dd92fd9_34 e = .missing ↔ gap check_ef072dd92fd9_34 e :=
  gap_iff check_ef072dd92fd9_34 e
example : tests check_ef072dd92fd9_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十九条（节选）　在堤防上修建的工程和工程所在堤段的维修、管理、防汛任务，在建设期间由建设单位负责；
办理管理主体
-/
def check_e15fc4cfeab0_19 : Rule := ⟨"在堤防上修建的工程和工程所在堤段的维修、管理、防汛任务，在建设期间", "建设单位", .administer, "负责", false, false⟩
theorem rule_e15fc4cfeab0_19 (e : Evidence) :
    review check_e15fc4cfeab0_19 e = .missing ↔ gap check_e15fc4cfeab0_19 e :=
  gap_iff check_e15fc4cfeab0_19 e
example : tests check_e15fc4cfeab0_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十九条（节选）　根据汛情、险情，地方需要请求部队支援抗洪抢险的，由县级以上人民政府防汛指挥机构提出请求，
制定编制主体
-/
def check_e15fc4cfeab0_39 : Rule := ⟨"根据汛情、险情，地方需要请求部队支援抗洪抢险的，", "县级以上人民政府防汛指挥机构", .prepare, "提出请求", false, false⟩
theorem rule_e15fc4cfeab0_39 (e : Evidence) :
    review check_e15fc4cfeab0_39 e = .missing ↔ gap check_e15fc4cfeab0_39 e :=
  gap_iff check_e15fc4cfeab0_39 e
example : tests check_e15fc4cfeab0_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十九条（节选）　引江济淮工程城乡生活用水和工业用水实行两部制水价，具体供水价格由省人民政府价格主管部门核定。
决定审批主体
-/
def check_69948308459d_29 : Rule := ⟨"引江济淮工程城乡生活用水和工业用水实行两部制水价，具体供水价格", "省人民政府价格主管部门", .decide, "核定", false, false⟩
theorem rule_69948308459d_29 (e : Evidence) :
    review check_69948308459d_29 e = .missing ↔ gap check_69948308459d_29 e :=
  gap_iff check_69948308459d_29 e
example : tests check_69948308459d_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第二十五条（节选）　村民委员会选举结果由村民选举委员会按程序报乡、民族乡、镇人民政府备案。
办理管理主体
-/
def check_c9e3feb27a86_25 : Rule := ⟨"村民委员会选举结果", "村民选举委员会按程序报乡、民族乡、镇人民政府", .administer, "备案", false, false⟩
theorem rule_c9e3feb27a86_25 (e : Evidence) :
    review check_c9e3feb27a86_25 e = .missing ↔ gap check_c9e3feb27a86_25 e :=
  gap_iff check_c9e3feb27a86_25 e
example : tests check_c9e3feb27a86_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省林权管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5034137d131c
原文节选
第四十条（节选）　协商不成的，由有林权争议处理权的人民政府确定。
决定审批主体
-/
def check_bad1e7055965_40 : Rule := ⟨"协商不成的，", "有林权争议处理权的人民政府", .decide, "确定", false, false⟩
theorem rule_bad1e7055965_40 (e : Evidence) :
    review check_bad1e7055965_40 e = .missing ↔ gap check_bad1e7055965_40 e :=
  gap_iff check_bad1e7055965_40 e
example : tests check_bad1e7055965_40 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第七条（节选）　在森林公园管理、保护等方面成绩显著的单位和个人，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_e7ee7db05ead_7 : Rule := ⟨"在森林公园管理、保护等方面成绩显著的单位和个人，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_e7ee7db05ead_7 (e : Evidence) :
    review check_e7ee7db05ead_7 e = .missing ↔ gap check_e7ee7db05ead_7 e :=
  gap_iff check_e7ee7db05ead_7 e
example : tests check_e7ee7db05ead_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十条（节选）　申请迁移大气本底站、国家基准气候站、国家基本气象站的，由受理申请的省气象主管机构签署意见并报送国务院气象主管机构审批；
决定审批主体
-/
def check_76b96af48ee4_10 : Rule := ⟨"申请迁移大气本底站、国家基准气候站、国家基本气象站的，", "受理申请的省气象主管机构签署意见并报送国务院气象主管机构", .decide, "审批", false, false⟩
theorem rule_76b96af48ee4_10 (e : Evidence) :
    review check_76b96af48ee4_10 e = .missing ↔ gap check_76b96af48ee4_10 e :=
  gap_iff check_76b96af48ee4_10 e
example : tests check_76b96af48ee4_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第七条（节选）　受益和保护范围在同一行政区域的国有水工程，由当地的水行政主管部门管理；
办理管理主体
-/
def check_8c4a1da34f05_7 : Rule := ⟨"受益和保护范围在同一行政区域的国有水工程，", "当地的水行政主管部门", .administer, "管理", false, false⟩
theorem rule_8c4a1da34f05_7 (e : Evidence) :
    review check_8c4a1da34f05_7 e = .missing ↔ gap check_8c4a1da34f05_7 e :=
  gap_iff check_8c4a1da34f05_7 e
example : tests check_8c4a1da34f05_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第十条（节选）　纯公益性水工程管理单位的工程运行维修养护经费，按照水工程隶属关系，由相应的地方财政承担，
办理管理主体
-/
def check_8c4a1da34f05_10 : Rule := ⟨"纯公益性水工程管理单位的工程运行维修养护经费，按照水工程隶属关系，", "相应的地方财政", .administer, "承担", false, false⟩
theorem rule_8c4a1da34f05_10 (e : Evidence) :
    review check_8c4a1da34f05_10 e = .missing ↔ gap check_8c4a1da34f05_10 e :=
  gap_iff check_8c4a1da34f05_10 e
example : tests check_8c4a1da34f05_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十一条（节选）　国家重要水文测站的设立和调整，由省人民政府水行政主管部门报国务院水行政主管部门直属水文机构批准。
决定审批主体
-/
def check_bca1ff00ceb9_11 : Rule := ⟨"国家重要水文测站的设立和调整，", "省人民政府水行政主管部门报国务院水行政主管部门直属水文机构", .decide, "批准", false, false⟩
theorem rule_bca1ff00ceb9_11 (e : Evidence) :
    review check_bca1ff00ceb9_11 e = .missing ↔ gap check_bca1ff00ceb9_11 e :=
  gap_iff check_bca1ff00ceb9_11 e
example : tests check_bca1ff00ceb9_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第十五条（节选）　申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
办理管理主体
-/
def check_fedb2f4f837a_15 : Rule := ⟨"申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_fedb2f4f837a_15 (e : Evidence) :
    review check_fedb2f4f837a_15 e = .missing ↔ gap check_fedb2f4f837a_15 e :=
  gap_iff check_fedb2f4f837a_15 e
example : tests check_fedb2f4f837a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十六条（节选）　其他测绘资质，由省人民政府自然资源主管部门审批。
决定审批主体
-/
def check_90df118e1e40_16 : Rule := ⟨"其他测绘资质，", "省人民政府自然资源主管部门", .decide, "审批", false, false⟩
theorem rule_90df118e1e40_16 (e : Evidence) :
    review check_90df118e1e40_16 e = .missing ↔ gap check_90df118e1e40_16 e :=
  gap_iff check_90df118e1e40_16 e
example : tests check_90df118e1e40_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第七条（节选）　对防治淮河流域水污染作出显著成绩的单位和个人，由县级以上人民政府及其有关部门给予奖励。
办理管理主体
-/
def check_4cf22a455649_7 : Rule := ⟨"对防治淮河流域水污染作出显著成绩的单位和个人，", "县级以上人民政府及其有关部门", .administer, "给予奖励", false, false⟩
theorem rule_4cf22a455649_7 (e : Evidence) :
    review check_4cf22a455649_7 e = .missing ↔ gap check_4cf22a455649_7 e :=
  gap_iff check_4cf22a455649_7 e
example : tests check_4cf22a455649_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第三十六条（节选）　协商不成的，由上一级人民政府处理。
办理管理主体
-/
def check_4cf22a455649_36 : Rule := ⟨"协商不成的，", "上一级人民政府", .administer, "处理", false, false⟩
theorem rule_4cf22a455649_36 (e : Evidence) :
    review check_4cf22a455649_36 e = .missing ↔ gap check_4cf22a455649_36 e :=
  gap_iff check_4cf22a455649_36 e
example : tests check_4cf22a455649_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第十三条（节选）　一个物业管理区域成立一个业主大会，由一个物业服务企业实施物业管理。
组织实施主体
-/
def check_4e5abe519af4_13 : Rule := ⟨"一个物业管理区域成立一个业主大会，", "一个物业服务企业", .organize, "实施物业管理", false, false⟩
theorem rule_4e5abe519af4_13 (e : Evidence) :
    review check_4e5abe519af4_13 e = .missing ↔ gap check_4e5abe519af4_13 e :=
  gap_iff check_4e5abe519af4_13 e
example : tests check_4e5abe519af4_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十六条（节选）　合理成本的确定由设区的市人民政府物业管理主管部门制定指导意见。
制定编制主体
-/
def check_4e5abe519af4_46 : Rule := ⟨"合理成本的确定", "设区的市人民政府物业管理主管部门", .prepare, "制定指导意见", false, false⟩
theorem rule_4e5abe519af4_46 (e : Evidence) :
    review check_4e5abe519af4_46 e = .missing ↔ gap check_4e5abe519af4_46 e :=
  gap_iff check_4e5abe519af4_46 e
example : tests check_4e5abe519af4_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第四十七条（节选）　物业管理区域内属业主共有的物业服务用房等配套建筑，由建设单位负责申请房屋权属登记。
办理管理主体
-/
def check_4e5abe519af4_47 : Rule := ⟨"物业管理区域内属业主共有的物业服务用房等配套建筑，", "建设单位", .administer, "负责申请房屋权属登记", false, false⟩
theorem rule_4e5abe519af4_47 (e : Evidence) :
    review check_4e5abe519af4_47 e = .missing ↔ gap check_4e5abe519af4_47 e :=
  gap_iff check_4e5abe519af4_47 e
example : tests check_4e5abe519af4_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第二十三条（节选）　管理自然保护区所需经费，由自然保护区所在地的县级以上人民政府安排。
办理管理主体
-/
def check_9818ce7a0287_23 : Rule := ⟨"管理自然保护区所需经费，", "自然保护区所在地的县级以上人民政府", .administer, "安排", false, false⟩
theorem rule_9818ce7a0287_23 (e : Evidence) :
    review check_9818ce7a0287_23 e = .missing ↔ gap check_9818ce7a0287_23 e :=
  gap_iff check_9818ce7a0287_23 e
example : tests check_9818ce7a0287_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第十九条（节选）　矿产储量规模的小型、小矿和零星资源的划分标准，由省矿产储量审批机构规定。
制定编制主体
-/
def check_a5e857bb1b65_19 : Rule := ⟨"矿产储量规模的小型、小矿和零星资源的划分标准，", "省矿产储量审批机构", .prepare, "规定", false, false⟩
theorem rule_a5e857bb1b65_19 (e : Evidence) :
    review check_a5e857bb1b65_19 e = .missing ↔ gap check_a5e857bb1b65_19 e :=
  gap_iff check_a5e857bb1b65_19 e
example : tests check_a5e857bb1b65_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第三十五条（节选）　正常消耗矿产储量的报销，由矿山企业（行业）主管部门审批；
决定审批主体
-/
def check_a5e857bb1b65_35 : Rule := ⟨"正常消耗矿产储量的报销，", "矿山企业（行业）主管部门", .decide, "审批", false, false⟩
theorem rule_a5e857bb1b65_35 (e : Evidence) :
    review check_a5e857bb1b65_35 e = .missing ↔ gap check_a5e857bb1b65_35 e :=
  gap_iff check_a5e857bb1b65_35 e
example : tests check_a5e857bb1b65_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十九条（节选）　本办法具体应用中的问题，由省人民政府地质矿产主管部门负责解释。
办理管理主体
-/
def check_a5e857bb1b65_49 : Rule := ⟨"本办法具体应用中的问题，", "省人民政府地质矿产主管部门", .administer, "负责解释", false, false⟩
theorem rule_a5e857bb1b65_49 (e : Evidence) :
    review check_a5e857bb1b65_49 e = .missing ↔ gap check_a5e857bb1b65_49 e :=
  gap_iff check_a5e857bb1b65_49 e
example : tests check_a5e857bb1b65_49 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十一条（节选）　对已列入名录的红色资源，由各级红色资源保护和传承联席会议提出建议，
制定编制主体
-/
def check_e62c607305a7_11 : Rule := ⟨"对已列入名录的红色资源，", "各级红色资源保护和传承联席会议", .prepare, "提出建议", false, false⟩
theorem rule_e62c607305a7_11 (e : Evidence) :
    review check_e62c607305a7_11 e = .missing ↔ gap check_e62c607305a7_11 e :=
  gap_iff check_e62c607305a7_11 e
example : tests check_e62c607305a7_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第九条（节选）　在自然保护区建设、管理和有关科学研究工作中做出显著成绩的自然人、法人和非法人组织，由县级以上人民政府给予奖励。
办理管理主体
-/
def check_49216ee8e179_9 : Rule := ⟨"在自然保护区建设、管理和有关科学研究工作中做出显著成绩的自然人、法人和非法人组织，", "县级以上人民政府", .administer, "给予奖励", false, false⟩
theorem rule_49216ee8e179_9 (e : Evidence) :
    review check_49216ee8e179_9 e = .missing ↔ gap check_49216ee8e179_9 e :=
  gap_iff check_49216ee8e179_9 e
example : tests check_49216ee8e179_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十三条（节选）　省级自然保护区的范围和界线由省人民政府确定，
决定审批主体
-/
def check_49216ee8e179_13 : Rule := ⟨"省级自然保护区的范围和界线", "省人民政府", .decide, "确定", false, false⟩
theorem rule_49216ee8e179_13 (e : Evidence) :
    review check_49216ee8e179_13 e = .missing ↔ gap check_49216ee8e179_13 e :=
  gap_iff check_49216ee8e179_13 e
example : tests check_49216ee8e179_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十七条（节选）　评审委员会日常工作由省人民政府林业主管部门承担。
办理管理主体
-/
def check_49216ee8e179_17 : Rule := ⟨"评审委员会日常工作", "省人民政府林业主管部门", .administer, "承担", false, false⟩
theorem rule_49216ee8e179_17 (e : Evidence) :
    review check_49216ee8e179_17 e = .missing ↔ gap check_49216ee8e179_17 e :=
  gap_iff check_49216ee8e179_17 e
example : tests check_49216ee8e179_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第二十一条（节选）　自然保护区的建设和管理经费，由县级以上人民政府安排。
办理管理主体
-/
def check_49216ee8e179_21 : Rule := ⟨"自然保护区的建设和管理经费，", "县级以上人民政府", .administer, "安排", false, false⟩
theorem rule_49216ee8e179_21 (e : Evidence) :
    review check_49216ee8e179_21 e = .missing ↔ gap check_49216ee8e179_21 e :=
  gap_iff check_49216ee8e179_21 e
example : tests check_49216ee8e179_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第十条（节选）　见义勇为由行为发生地县（市、区）平安建设工作机构确认。
决定审批主体
-/
def check_24a5bc6495e9_10 : Rule := ⟨"见义勇为", "行为发生地县（市、区）平安建设工作机构", .decide, "确认", false, false⟩
theorem rule_24a5bc6495e9_10 (e : Evidence) :
    review check_24a5bc6495e9_10 e = .missing ↔ gap check_24a5bc6495e9_10 e :=
  gap_iff check_24a5bc6495e9_10 e
example : tests check_24a5bc6495e9_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十六条（节选）　符合《伤残抚恤管理办法》规定的，由退役军人事务部门评定伤残等级并给予相应待遇。
决定审批主体
-/
def check_24a5bc6495e9_26 : Rule := ⟨"符合《伤残抚恤管理办法》规定的，", "退役军人事务部门", .decide, "评定伤残等级并给予相应待遇", false, false⟩
theorem rule_24a5bc6495e9_26 (e : Evidence) :
    review check_24a5bc6495e9_26 e = .missing ↔ gap check_24a5bc6495e9_26 e :=
  gap_iff check_24a5bc6495e9_26 e
example : tests check_24a5bc6495e9_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第二十四条（节选）　出租汽车客运经营管理的具体办法由省人民政府制定。
制定编制主体
-/
def check_36842c2a0965_24 : Rule := ⟨"出租汽车客运经营管理的具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_36842c2a0965_24 (e : Evidence) :
    review check_36842c2a0965_24 e = .missing ↔ gap check_36842c2a0965_24 e :=
  gap_iff check_36842c2a0965_24 e
example : tests check_36842c2a0965_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十二条（节选）　职工一方协商代表由区域性、行业性工会组织职工推选并经公示后产生。
组织实施主体
-/
def check_cd8f31594cfb_42 : Rule := ⟨"职工一方协商代表", "区域性、行业性工会", .organize, "组织职工推选并经公示后产生", false, false⟩
theorem rule_cd8f31594cfb_42 (e : Evidence) :
    review check_cd8f31594cfb_42 e = .missing ↔ gap check_cd8f31594cfb_42 e :=
  gap_iff check_cd8f31594cfb_42 e
example : tests check_cd8f31594cfb_42 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第七十三条（节选）　本省食品安全总体情况、食品安全风险警示信息、重大食品安全事故及其调查处理信息，由省人民政府食品安全监督管理部门依法统一公布。
公告发布主体
-/
def check_fc44524b33ec_73 : Rule := ⟨"本省食品安全总体情况、食品安全风险警示信息、重大食品安全事故及其调查处理信息，", "省人民政府食品安全监督管理部门", .publish, "统一公布", true, false⟩
theorem rule_fc44524b33ec_73 (e : Evidence) :
    review check_fc44524b33ec_73 e = .missing ↔ gap check_fc44524b33ec_73 e :=
  gap_iff check_fc44524b33ec_73 e
example : tests check_fc44524b33ec_73 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三条（节选）　巢湖流域水环境一、二、三级保护区的具体范围，由省人民政府确定并公布。
决定审批主体
-/
def check_f2a9deaf6849_3 : Rule := ⟨"巢湖流域水环境一、二、三级保护区的具体范围，", "省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_f2a9deaf6849_3 (e : Evidence) :
    review check_f2a9deaf6849_3 e = .missing ↔ gap check_f2a9deaf6849_3 e :=
  gap_iff check_f2a9deaf6849_3 e
example : tests check_f2a9deaf6849_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《黄山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01b99f76c5f
原文节选
第十条（节选）　其具体筹集办法和使用范围由省人民政府另行制定。
制定编制主体
-/
def check_f60178427837_10 : Rule := ⟨"其具体筹集办法和使用范围", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_f60178427837_10 (e : Evidence) :
    review check_f60178427837_10 e = .missing ↔ gap check_f60178427837_10 e :=
  gap_iff check_f60178427837_10 e
example : tests check_f60178427837_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

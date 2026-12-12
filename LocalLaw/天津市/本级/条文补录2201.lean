import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第十一条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_c412e2e5f2d1_11 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c412e2e5f2d1_11 (e : Evidence) :
    review check_c412e2e5f2d1_11 e = .missing ↔ gap check_c412e2e5f2d1_11 e :=
  gap_iff check_c412e2e5f2d1_11 e
example : tests check_c412e2e5f2d1_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第七条（节选）　通过新闻媒体公示的法规草案，由市人大常委会代表联络机构负责征集市人大代表的意见，
办理管理主体
-/
def check_732543c7aafd_7 : Rule := ⟨"通过新闻媒体公示的法规草案，", "市人大常委会代表联络机构", .administer, "负责征集市人大代表的意见", false, false⟩
theorem rule_732543c7aafd_7 (e : Evidence) :
    review check_732543c7aafd_7 e = .missing ↔ gap check_732543c7aafd_7 e :=
  gap_iff check_732543c7aafd_7 e
example : tests check_732543c7aafd_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十三条（节选）　执法检查报告由主任会议决定提请市人大常委会会议审议。
决定审批主体
-/
def check_9b878f7b56ad_23 : Rule := ⟨"执法检查报告", "主任会议", .decide, "决定提请市人大常委会会议审议", false, false⟩
theorem rule_9b878f7b56ad_23 (e : Evidence) :
    review check_9b878f7b56ad_23 e = .missing ↔ gap check_9b878f7b56ad_23 e :=
  gap_iff check_9b878f7b56ad_23 e
example : tests check_9b878f7b56ad_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第七条（节选）　市人大常委会主任会议向市人大常委会提出讨论、决定重大事项的议案，由常委会会议审议。
决定审批主体
-/
def check_d4c2df3fc5cd_7 : Rule := ⟨"市人大常委会主任会议向市人大常委会提出讨论、决定重大事项的议案，", "常委会会议", .decide, "审议", false, false⟩
theorem rule_d4c2df3fc5cd_7 (e : Evidence) :
    review check_d4c2df3fc5cd_7 e = .missing ↔ gap check_d4c2df3fc5cd_7 e :=
  gap_iff check_d4c2df3fc5cd_7 e
example : tests check_d4c2df3fc5cd_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六条（节选）　市人民代表大会会议于每年第一季度举行，会议召开的日期，由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_afc2181346ad_6 : Rule := ⟨"市人民代表大会会议于每年第一季度举行，会议召开的日期，", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_afc2181346ad_6 (e : Evidence) :
    review check_afc2181346ad_6 e = .missing ↔ gap check_afc2181346ad_6 e :=
  gap_iff check_afc2181346ad_6 e
example : tests check_afc2181346ad_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十一条（节选）　市人民代表大会其他各次会议举行前，由市人民代表大会常务委员会公布代表出缺和补选的情况。
公告发布主体
-/
def check_afc2181346ad_11 : Rule := ⟨"市人民代表大会其他各次会议举行前，", "市人民代表大会常务委员会", .publish, "公布代表出缺和补选的情况", false, false⟩
theorem rule_afc2181346ad_11 (e : Evidence) :
    review check_afc2181346ad_11 e = .missing ↔ gap check_afc2181346ad_11 e :=
  gap_iff check_afc2181346ad_11 e
example : tests check_afc2181346ad_11 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十五条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_afc2181346ad_25 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_afc2181346ad_25 (e : Evidence) :
    review check_afc2181346ad_25 e = .missing ↔ gap check_afc2181346ad_25 e :=
  gap_iff check_afc2181346ad_25 e
example : tests check_afc2181346ad_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十条（节选）　补选办法由市人民代表大会决定。
决定审批主体
-/
def check_afc2181346ad_50 : Rule := ⟨"补选办法", "市人民代表大会", .decide, "决定", false, false⟩
theorem rule_afc2181346ad_50 (e : Evidence) :
    review check_afc2181346ad_50 e = .missing ↔ gap check_afc2181346ad_50 e :=
  gap_iff check_afc2181346ad_50 e
example : tests check_afc2181346ad_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第五十一条（节选）　通过办法由市人民代表大会决定。
决定审批主体
-/
def check_afc2181346ad_51 : Rule := ⟨"通过办法", "市人民代表大会", .decide, "决定", false, false⟩
theorem rule_afc2181346ad_51 (e : Evidence) :
    review check_afc2181346ad_51 e = .missing ↔ gap check_afc2181346ad_51 e :=
  gap_iff check_afc2181346ad_51 e
example : tests check_afc2181346ad_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十八条（节选）　会议各项决议草案、决定草案，由主席团决定交各代表团审议。
决定审批主体
-/
def check_afc2181346ad_68 : Rule := ⟨"会议各项决议草案、决定草案，", "主席团决定交各代表团", .decide, "审议", false, false⟩
theorem rule_afc2181346ad_68 (e : Evidence) :
    review check_afc2181346ad_68 e = .missing ↔ gap check_afc2181346ad_68 e :=
  gap_iff check_afc2181346ad_68 e
example : tests check_afc2181346ad_68 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十一条（节选）　住房公积金贷款具体办法由市住房公积金管理委员会制定。
制定编制主体
-/
def check_545467a8a381_31 : Rule := ⟨"住房公积金贷款具体办法", "市住房公积金管理委员会", .prepare, "制定", false, false⟩
theorem rule_545467a8a381_31 (e : Evidence) :
    review check_545467a8a381_31 e = .missing ↔ gap check_545467a8a381_31 e :=
  gap_iff check_545467a8a381_31 e
example : tests check_545467a8a381_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十九条（节选）　住房公积金年度报告经市住房公积金管理委员会审议通过后，由市住房公积金管理中心向社会公布，
公告发布主体
-/
def check_545467a8a381_39 : Rule := ⟨"住房公积金年度报告经市住房公积金管理委员会审议通过后，", "市住房公积金管理中心", .publish, "向社会公布", false, false⟩
theorem rule_545467a8a381_39 (e : Evidence) :
    review check_545467a8a381_39 e = .missing ↔ gap check_545467a8a381_39 e :=
  gap_iff check_545467a8a381_39 e
example : tests check_545467a8a381_39 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_0ce0f903c0b2_20 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_0ce0f903c0b2_20 (e : Evidence) :
    review check_0ce0f903c0b2_20 e = .missing ↔ gap check_0ce0f903c0b2_20 e :=
  gap_iff check_0ce0f903c0b2_20 e
example : tests check_0ce0f903c0b2_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十八条（节选）　户外供热设施和户内的共用供热设施由供热单位负责维修、管理；
办理管理主体
-/
def check_0ce0f903c0b2_28 : Rule := ⟨"户外供热设施和户内的共用供热设施", "供热单位", .administer, "负责维修、管理", false, false⟩
theorem rule_0ce0f903c0b2_28 (e : Evidence) :
    review check_0ce0f903c0b2_28 e = .missing ↔ gap check_0ce0f903c0b2_28 e :=
  gap_iff check_0ce0f903c0b2_28 e
example : tests check_0ce0f903c0b2_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十五条（节选）　经检定异议成立的，检定费用由供电企业承担，
办理管理主体
-/
def check_1932c9dd51bc_25 : Rule := ⟨"经检定异议成立的，检定费用", "供电企业", .administer, "承担", false, false⟩
theorem rule_1932c9dd51bc_25 (e : Evidence) :
    review check_1932c9dd51bc_25 e = .missing ↔ gap check_1932c9dd51bc_25 e :=
  gap_iff check_1932c9dd51bc_25 e
example : tests check_1932c9dd51bc_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第三十八条（节选）　专项资金的具体管理办法，由市人民政府另行制定。
制定编制主体
-/
def check_1932c9dd51bc_38 : Rule := ⟨"专项资金的具体管理办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1932c9dd51bc_38 (e : Evidence) :
    review check_1932c9dd51bc_38 e = .missing ↔ gap check_1932c9dd51bc_38 e :=
  gap_iff check_1932c9dd51bc_38 e
example : tests check_1932c9dd51bc_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第五十一条（节选）　重要用户的范围由市电力行政主管部门确定。
决定审批主体
-/
def check_1932c9dd51bc_51 : Rule := ⟨"重要用户的范围", "市电力行政主管部门", .decide, "确定", false, false⟩
theorem rule_1932c9dd51bc_51 (e : Evidence) :
    review check_1932c9dd51bc_51 e = .missing ↔ gap check_1932c9dd51bc_51 e :=
  gap_iff check_1932c9dd51bc_51 e
example : tests check_1932c9dd51bc_51 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十三条（节选）　居民住宅区配建的室外消火栓，在保修期内的，由建设单位负责维护保养；
办理管理主体
-/
def check_dfe24e93943f_23 : Rule := ⟨"居民住宅区配建的室外消火栓，在保修期内的，", "建设单位", .administer, "负责维护保养", false, false⟩
theorem rule_dfe24e93943f_23 (e : Evidence) :
    review check_dfe24e93943f_23 e = .missing ↔ gap check_dfe24e93943f_23 e :=
  gap_iff check_dfe24e93943f_23 e
example : tests check_dfe24e93943f_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第二十八条（节选）　无物业服务企业管理的居民住宅区，由居（村）民委员会协助乡镇人民政府、街道办事处实施消防车通道管理。
组织实施主体
-/
def check_dfe24e93943f_28 : Rule := ⟨"无物业服务企业管理的居民住宅区，", "居（村）民委员会协助乡镇人民政府、街道办事处", .organize, "实施消防车通道管理", false, false⟩
theorem rule_dfe24e93943f_28 (e : Evidence) :
    review check_dfe24e93943f_28 e = .missing ↔ gap check_dfe24e93943f_28 e :=
  gap_iff check_dfe24e93943f_28 e
example : tests check_dfe24e93943f_28 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十二条（节选）　公路建设中的土地、房屋征收补偿安置工作，由公路沿线区人民政府负责组织实施。
办理管理主体
-/
def check_14204e7dde11_12 : Rule := ⟨"公路建设中的土地、房屋征收补偿安置工作，", "公路沿线区人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_14204e7dde11_12 (e : Evidence) :
    review check_14204e7dde11_12 e = .missing ↔ gap check_14204e7dde11_12 e :=
  gap_iff check_14204e7dde11_12 e
example : tests check_14204e7dde11_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第八条（节选）　听证人由听证机构确定。
决定审批主体
-/
def check_e57897d929e7_8 : Rule := ⟨"听证人", "听证机构", .decide, "确定", false, false⟩
theorem rule_e57897d929e7_8 (e : Evidence) :
    review check_e57897d929e7_8 e = .missing ↔ gap check_e57897d929e7_8 e :=
  gap_iff check_e57897d929e7_8 e
example : tests check_e57897d929e7_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第十八条（节选）　具体分配办法由市人民代表大会常务委员会规定。
制定编制主体
-/
def check_6c08b68ed8d9_18 : Rule := ⟨"具体分配办法", "市人民代表大会常务委员会", .prepare, "规定", false, false⟩
theorem rule_6c08b68ed8d9_18 (e : Evidence) :
    review check_6c08b68ed8d9_18 e = .missing ↔ gap check_6c08b68ed8d9_18 e :=
  gap_iff check_6c08b68ed8d9_18 e
example : tests check_6c08b68ed8d9_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十六条（节选）　申报历史文化街区，由区人民政府提出申请，
制定编制主体
-/
def check_cb0a147a2168_16 : Rule := ⟨"申报历史文化街区，", "区人民政府", .prepare, "提出申请", false, false⟩
theorem rule_cb0a147a2168_16 (e : Evidence) :
    review check_cb0a147a2168_16 e = .missing ↔ gap check_cb0a147a2168_16 e :=
  gap_iff check_cb0a147a2168_16 e
example : tests check_cb0a147a2168_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第十七条（节选）　历史建筑的认定、保护、利用及其管理要求，由市人民政府另行制定。
制定编制主体
-/
def check_cb0a147a2168_17 : Rule := ⟨"历史建筑的认定、保护、利用及其管理要求，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_cb0a147a2168_17 (e : Evidence) :
    review check_cb0a147a2168_17 e = .missing ↔ gap check_cb0a147a2168_17 e :=
  gap_iff check_cb0a147a2168_17 e
example : tests check_cb0a147a2168_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第六条（节选）　在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，由市和区人民政府给予奖励。
办理管理主体
-/
def check_a4b35057b5bb_6 : Rule := ⟨"在保护和开发土地资源、合理利用土地以及进行有关的科学研究等方面成绩显著的单位和个人，", "市和区人民政府", .administer, "给予奖励", false, false⟩
theorem rule_a4b35057b5bb_6 (e : Evidence) :
    review check_a4b35057b5bb_6 e = .missing ↔ gap check_a4b35057b5bb_6 e :=
  gap_iff check_a4b35057b5bb_6 e
example : tests check_a4b35057b5bb_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第八条（节选）　市国土空间总体规划由市人民政府组织编制，
组织实施主体
-/
def check_a4b35057b5bb_8 : Rule := ⟨"市国土空间总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_a4b35057b5bb_8 (e : Evidence) :
    review check_a4b35057b5bb_8 e = .missing ↔ gap check_a4b35057b5bb_8 e :=
  gap_iff check_a4b35057b5bb_8 e
example : tests check_a4b35057b5bb_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第四十六条（节选）　上述经营性土地位于中心城区等特定区域的，由市规划资源部门拟定土地出让方案，
制定编制主体
-/
def check_a4b35057b5bb_46 : Rule := ⟨"上述经营性土地位于中心城区等特定区域的，", "市规划资源部门", .prepare, "拟定土地出让方案", false, false⟩
theorem rule_a4b35057b5bb_46 (e : Evidence) :
    review check_a4b35057b5bb_46 e = .missing ↔ gap check_a4b35057b5bb_46 e :=
  gap_iff check_a4b35057b5bb_46 e
example : tests check_a4b35057b5bb_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第四十三条（节选）　严格管控类农用地转为建设用地的，由区人民政府负责组织开展土壤污染状况调查。
办理管理主体
-/
def check_3edf90c2581f_43 : Rule := ⟨"严格管控类农用地转为建设用地的，", "区人民政府", .administer, "负责组织开展土壤污染状况调查", false, false⟩
theorem rule_3edf90c2581f_43 (e : Evidence) :
    review check_3edf90c2581f_43 e = .missing ↔ gap check_3edf90c2581f_43 e :=
  gap_iff check_3edf90c2581f_43 e
example : tests check_3edf90c2581f_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第七条（节选）　本市地下空间总体规划，由市城乡规划主管部门依据本市城市总体规划组织有关部门编制，
制定编制主体
-/
def check_d03b7849f840_7 : Rule := ⟨"本市地下空间总体规划，", "市城乡规划主管部门依据本市城市总体规划组织有关部门", .prepare, "编制", false, false⟩
theorem rule_d03b7849f840_7 (e : Evidence) :
    review check_d03b7849f840_7 e = .missing ↔ gap check_d03b7849f840_7 e :=
  gap_iff check_d03b7849f840_7 e
example : tests check_d03b7849f840_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第十三条（节选）　地下空间的各项专业规划，由有关专业主管部门组织编制，
组织实施主体
-/
def check_d03b7849f840_13 : Rule := ⟨"地下空间的各项专业规划，", "有关专业主管部门", .organize, "组织编制", false, false⟩
theorem rule_d03b7849f840_13 (e : Evidence) :
    review check_d03b7849f840_13 e = .missing ↔ gap check_d03b7849f840_13 e :=
  gap_iff check_d03b7849f840_13 e
example : tests check_d03b7849f840_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十四条（节选）　工程管线综合管沟的建设、使用和管理，由市人民政府另行规定。
制定编制主体
-/
def check_d03b7849f840_34 : Rule := ⟨"工程管线综合管沟的建设、使用和管理，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_d03b7849f840_34 (e : Evidence) :
    review check_d03b7849f840_34 e = .missing ↔ gap check_d03b7849f840_34 e :=
  gap_iff check_d03b7849f840_34 e
example : tests check_d03b7849f840_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十四条（节选）　列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，由各代表团审议。
决定审批主体
-/
def check_2f5eb3d9452c_14 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，大会全体会议听取提案人的说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_2f5eb3d9452c_14 (e : Evidence) :
    review check_2f5eb3d9452c_14 e = .missing ↔ gap check_2f5eb3d9452c_14 e :=
  gap_iff check_2f5eb3d9452c_14 e
example : tests check_2f5eb3d9452c_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十六条（节选）　常务委员会会议对地方性法规案进行第一次审议时，在全体会议上听取提案人的说明，一般由分组会议审议。
决定审批主体
-/
def check_2f5eb3d9452c_26 : Rule := ⟨"常务委员会会议对地方性法规案进行第一次审议时，在全体会议上听取提案人的说明，一般", "分组会议", .decide, "审议", false, false⟩
theorem rule_2f5eb3d9452c_26 (e : Evidence) :
    review check_2f5eb3d9452c_26 e = .missing ↔ gap check_2f5eb3d9452c_26 e :=
  gap_iff check_2f5eb3d9452c_26 e
example : tests check_2f5eb3d9452c_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第二十九条（节选）　列入常务委员会会议议程的地方性法规案，由市人民代表大会有关专门委员会审议，
决定审批主体
-/
def check_2f5eb3d9452c_29 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，", "市人民代表大会有关专门委员会", .decide, "审议", false, false⟩
theorem rule_2f5eb3d9452c_29 (e : Evidence) :
    review check_2f5eb3d9452c_29 e = .missing ↔ gap check_2f5eb3d9452c_29 e :=
  gap_iff check_2f5eb3d9452c_29 e
example : tests check_2f5eb3d9452c_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十一条（节选）　常务委员会通过的地方性法规由常务委员会发布公告，
公告发布主体
-/
def check_2f5eb3d9452c_41 : Rule := ⟨"常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告", false, false⟩
theorem rule_2f5eb3d9452c_41 (e : Evidence) :
    review check_2f5eb3d9452c_41 e = .missing ↔ gap check_2f5eb3d9452c_41 e :=
  gap_iff check_2f5eb3d9452c_41 e
example : tests check_2f5eb3d9452c_41 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十八条（节选）　本市城市总体规划，由市人民政府组织编制，
组织实施主体
-/
def check_c2f1437f4504_18 : Rule := ⟨"本市城市总体规划，", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_c2f1437f4504_18 (e : Evidence) :
    review check_c2f1437f4504_18 e = .missing ↔ gap check_c2f1437f4504_18 e :=
  gap_iff check_c2f1437f4504_18 e
example : tests check_c2f1437f4504_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十条（节选）　市历史文化名城保护规划和历史文化街区保护规划，由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_c2f1437f4504_20 : Rule := ⟨"市历史文化名城保护规划和历史文化街区保护规划，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_c2f1437f4504_20 (e : Evidence) :
    review check_c2f1437f4504_20 e = .missing ↔ gap check_c2f1437f4504_20 e :=
  gap_iff check_c2f1437f4504_20 e
example : tests check_c2f1437f4504_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十一条（节选）　国家批准的功能区近期建设规划，由功能区管理机构负责组织编制，
办理管理主体
-/
def check_c2f1437f4504_21 : Rule := ⟨"国家批准的功能区近期建设规划，", "功能区管理机构", .administer, "负责组织编制", false, false⟩
theorem rule_c2f1437f4504_21 (e : Evidence) :
    review check_c2f1437f4504_21 e = .missing ↔ gap check_c2f1437f4504_21 e :=
  gap_iff check_c2f1437f4504_21 e
example : tests check_c2f1437f4504_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第二十二条（节选）　市级风景名胜区的详细规划，由风景名胜区所在地的区人民政府组织编制，
组织实施主体
-/
def check_c2f1437f4504_22 : Rule := ⟨"市级风景名胜区的详细规划，", "风景名胜区所在地的区人民政府", .organize, "组织编制", false, false⟩
theorem rule_c2f1437f4504_22 (e : Evidence) :
    review check_c2f1437f4504_22 e = .missing ↔ gap check_c2f1437f4504_22 e :=
  gap_iff check_c2f1437f4504_22 e
example : tests check_c2f1437f4504_22 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第四十九条（节选）　与建设项目用地相邻的界外处理土地，由城乡规划主管部门统筹安排规划用途。
组织实施主体
-/
def check_c2f1437f4504_49 : Rule := ⟨"与建设项目用地相邻的界外处理土地，", "城乡规划主管部门", .organize, "统筹安排规划用途", false, false⟩
theorem rule_c2f1437f4504_49 (e : Evidence) :
    review check_c2f1437f4504_49 e = .missing ↔ gap check_c2f1437f4504_49 e :=
  gap_iff check_c2f1437f4504_49 e
example : tests check_c2f1437f4504_49 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十九条（节选）　道路与铁路平交道口的养护管理，钢轨之间和距钢轨两米范围内的铺面部分，由铁路产权单位负责；
办理管理主体
-/
def check_8bb03f697d33_19 : Rule := ⟨"道路与铁路平交道口的养护管理，钢轨之间和距钢轨两米范围内的铺面部分，", "铁路产权单位", .administer, "负责", false, false⟩
theorem rule_8bb03f697d33_19 (e : Evidence) :
    review check_8bb03f697d33_19 e = .missing ↔ gap check_8bb03f697d33_19 e :=
  gap_iff check_8bb03f697d33_19 e
example : tests check_8bb03f697d33_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第五十条（节选）　道路设施和桥梁设施的损坏赔偿标准、超重车辆过桥损失补偿费、管线过桥损失补偿费、道路挖掘修复费的标准，由城市道路管理部门制定，
制定编制主体
-/
def check_8bb03f697d33_50 : Rule := ⟨"道路设施和桥梁设施的损坏赔偿标准、超重车辆过桥损失补偿费、管线过桥损失补偿费、道路挖掘修复费的标准，", "城市道路管理部门", .prepare, "制定", false, false⟩
theorem rule_8bb03f697d33_50 (e : Evidence) :
    review check_8bb03f697d33_50 e = .missing ↔ gap check_8bb03f697d33_50 e :=
  gap_iff check_8bb03f697d33_50 e
example : tests check_8bb03f697d33_50 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十七条（节选）　农村生活污水处理的具体管理办法由市人民政府另行制定，
制定编制主体
-/
def check_4973dc53ebc4_37 : Rule := ⟨"农村生活污水处理的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_4973dc53ebc4_37 (e : Evidence) :
    review check_4973dc53ebc4_37 e = .missing ↔ gap check_4973dc53ebc4_37 e :=
  gap_iff check_4973dc53ebc4_37 e
example : tests check_4973dc53ebc4_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十九条（节选）　耕地开垦费由市和区、县土地行政主管部门负责收取，
办理管理主体
-/
def check_b05ff8383ac8_19 : Rule := ⟨"耕地开垦费", "市和区、县土地行政主管部门", .administer, "负责收取", false, false⟩
theorem rule_b05ff8383ac8_19 (e : Evidence) :
    review check_b05ff8383ac8_19 e = .missing ↔ gap check_b05ff8383ac8_19 e :=
  gap_iff check_b05ff8383ac8_19 e
example : tests check_b05ff8383ac8_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第二十条（节选）　耕地开垦费的收取使用管理办法，由市人民政府制定。
制定编制主体
-/
def check_b05ff8383ac8_20 : Rule := ⟨"耕地开垦费的收取使用管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b05ff8383ac8_20 (e : Evidence) :
    review check_b05ff8383ac8_20 e = .missing ↔ gap check_b05ff8383ac8_20 e :=
  gap_iff check_b05ff8383ac8_20 e
example : tests check_b05ff8383ac8_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第八条（节选）　对保护和改善大气环境作出显著成绩的单位和个人，由市和区人民政府给予奖励。
办理管理主体
-/
def check_9a0d228dba15_8 : Rule := ⟨"对保护和改善大气环境作出显著成绩的单位和个人，", "市和区人民政府", .administer, "给予奖励", false, false⟩
theorem rule_9a0d228dba15_8 (e : Evidence) :
    review check_9a0d228dba15_8 e = .missing ↔ gap check_9a0d228dba15_8 e :=
  gap_iff check_9a0d228dba15_8 e
example : tests check_9a0d228dba15_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_9a0d228dba15_30 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9a0d228dba15_30 (e : Evidence) :
    review check_9a0d228dba15_30 e = .missing ↔ gap check_9a0d228dba15_30 e :=
  gap_iff check_9a0d228dba15_30 e
example : tests check_9a0d228dba15_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四十三条（节选）　经评估检查不合格的幼儿园，由区教育行政部门责令限期改正；
责令改正主体
-/
def check_14e681cbdce0_43 : Rule := ⟨"经评估检查不合格的幼儿园，", "区教育行政部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_14e681cbdce0_43 (e : Evidence) :
    review check_14e681cbdce0_43 e = .missing ↔ gap check_14e681cbdce0_43 e :=
  gap_iff check_14e681cbdce0_43 e
example : tests check_14e681cbdce0_43 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十一条（节选）　本市寺观教堂和其他固定宗教活动处所的区分标准，由市宗教事务部门制定，
制定编制主体
-/
def check_8b3b780d39d7_11 : Rule := ⟨"本市寺观教堂和其他固定宗教活动处所的区分标准，", "市宗教事务部门", .prepare, "制定", false, false⟩
theorem rule_8b3b780d39d7_11 (e : Evidence) :
    review check_8b3b780d39d7_11 e = .missing ↔ gap check_8b3b780d39d7_11 e :=
  gap_iff check_8b3b780d39d7_11 e
example : tests check_8b3b780d39d7_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十八条（节选）　预定的疏散地区，由市人民政府确定。
决定审批主体
-/
def check_c64f659481e4_28 : Rule := ⟨"预定的疏散地区，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_c64f659481e4_28 (e : Evidence) :
    review check_c64f659481e4_28 e = .missing ↔ gap check_c64f659481e4_28 e :=
  gap_iff check_c64f659481e4_28 e
example : tests check_c64f659481e4_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十九条（节选）　罢免案由大会主席团交各代表团审议，
决定审批主体
-/
def check_05ecc0f8c64e_19 : Rule := ⟨"罢免案", "大会主席团交各代表团", .decide, "审议", false, false⟩
theorem rule_05ecc0f8c64e_19 (e : Evidence) :
    review check_05ecc0f8c64e_19 e = .missing ↔ gap check_05ecc0f8c64e_19 e :=
  gap_iff check_05ecc0f8c64e_19 e
example : tests check_05ecc0f8c64e_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第二十一条（节选）　预备役人员在训练和执行任务时，由组织和执行任务的单位负责管理。
办理管理主体
-/
def check_3a0d0d1d67c3_21 : Rule := ⟨"预备役人员在训练和执行任务时，", "组织和执行任务的单位", .administer, "负责管理", false, false⟩
theorem rule_3a0d0d1d67c3_21 (e : Evidence) :
    review check_3a0d0d1d67c3_21 e = .missing ↔ gap check_3a0d0d1d67c3_21 e :=
  gap_iff check_3a0d0d1d67c3_21 e
example : tests check_3a0d0d1d67c3_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第三条（节选）　居民委员会建设的日常工作，由市和区民政行政主管部门负责。
办理管理主体
-/
def check_20c636b1e497_3 : Rule := ⟨"居民委员会建设的日常工作，", "市和区民政行政主管部门", .administer, "负责", false, false⟩
theorem rule_20c636b1e497_3 (e : Evidence) :
    review check_20c636b1e497_3 e = .missing ↔ gap check_20c636b1e497_3 e :=
  gap_iff check_20c636b1e497_3 e
example : tests check_20c636b1e497_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十三条（节选）　具体办法由居民会议决定。
决定审批主体
-/
def check_20c636b1e497_13 : Rule := ⟨"具体办法", "居民会议", .decide, "决定", false, false⟩
theorem rule_20c636b1e497_13 (e : Evidence) :
    review check_20c636b1e497_13 e = .missing ↔ gap check_20c636b1e497_13 e :=
  gap_iff check_20c636b1e497_13 e
example : tests check_20c636b1e497_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十四条（节选）　居民委员会的工作经费和来源，居民委员会成员生活补贴费的范围、标准和来源及拨付办法，由市人民政府规定。
制定编制主体
-/
def check_20c636b1e497_24 : Rule := ⟨"居民委员会的工作经费和来源，居民委员会成员生活补贴费的范围、标准和来源及拨付办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_20c636b1e497_24 (e : Evidence) :
    review check_20c636b1e497_24 e = .missing ↔ gap check_20c636b1e497_24 e :=
  gap_iff check_20c636b1e497_24 e
example : tests check_20c636b1e497_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十一条（节选）　确权发证的具体工作，由市和区、县林业行政主管部门负责。
办理管理主体
-/
def check_2e2c415bb730_11 : Rule := ⟨"确权发证的具体工作，", "市和区、县林业行政主管部门", .administer, "负责", false, false⟩
theorem rule_2e2c415bb730_11 (e : Evidence) :
    review check_2e2c415bb730_11 e = .missing ↔ gap check_2e2c415bb730_11 e :=
  gap_iff check_2e2c415bb730_11 e
example : tests check_2e2c415bb730_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第八条（节选）　渔业、内河航运、水上旅游、水污染防治、地下水普查勘探等专业规划，由市和区人民政府有关部门编制，
制定编制主体
-/
def check_47bcc89184c6_8 : Rule := ⟨"渔业、内河航运、水上旅游、水污染防治、地下水普查勘探等专业规划，", "市和区人民政府有关部门", .prepare, "编制", false, false⟩
theorem rule_47bcc89184c6_8 (e : Evidence) :
    review check_47bcc89184c6_8 e = .missing ↔ gap check_47bcc89184c6_8 e :=
  gap_iff check_47bcc89184c6_8 e
example : tests check_47bcc89184c6_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十七条（节选）　排灌站、排水闸涵等排水设施用于防洪、排涝等公益性排水的，其运行管理费用的筹集办法，由市人民政府制定。
制定编制主体
-/
def check_47bcc89184c6_27 : Rule := ⟨"排灌站、排水闸涵等排水设施用于防洪、排涝等公益性排水的，其运行管理费用的筹集办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_47bcc89184c6_27 (e : Evidence) :
    review check_47bcc89184c6_27 e = .missing ↔ gap check_47bcc89184c6_27 e :=
  gap_iff check_47bcc89184c6_27 e
example : tests check_47bcc89184c6_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第四十八条（节选）　本市城市供水河道、供水水库，经市人民政府确定后，由市水行政主管部门向社会公布。
公告发布主体
-/
def check_47bcc89184c6_48 : Rule := ⟨"本市城市供水河道、供水水库，经市人民政府确定后，", "市水行政主管部门", .publish, "向社会公布", false, false⟩
theorem rule_47bcc89184c6_48 (e : Evidence) :
    review check_47bcc89184c6_48 e = .missing ↔ gap check_47bcc89184c6_48 e :=
  gap_iff check_47bcc89184c6_48 e
example : tests check_47bcc89184c6_48 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第八条（节选）　具体标准由市人民政府规定。
制定编制主体
-/
def check_cfb3ec064d78_8 : Rule := ⟨"具体标准", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_cfb3ec064d78_8 (e : Evidence) :
    review check_cfb3ec064d78_8 e = .missing ↔ gap check_cfb3ec064d78_8 e :=
  gap_iff check_cfb3ec064d78_8 e
example : tests check_cfb3ec064d78_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十六条（节选）　具体标准由市人民政府规定。
制定编制主体
-/
def check_cfb3ec064d78_16 : Rule := ⟨"具体标准", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_cfb3ec064d78_16 (e : Evidence) :
    review check_cfb3ec064d78_16 e = .missing ↔ gap check_cfb3ec064d78_16 e :=
  gap_iff check_cfb3ec064d78_16 e
example : tests check_cfb3ec064d78_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第四条（节选）　宣誓仪式由人大常委会主任会议组织。
组织实施主体
-/
def check_f8f99820d071_4 : Rule := ⟨"宣誓仪式", "人大常委会主任会议", .organize, "组织", false, false⟩
theorem rule_f8f99820d071_4 (e : Evidence) :
    review check_f8f99820d071_4 e = .missing ↔ gap check_f8f99820d071_4 e :=
  gap_iff check_f8f99820d071_4 e
example : tests check_f8f99820d071_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第五条（节选）　宣誓仪式由人大常委会主任会议组织。
组织实施主体
-/
def check_f8f99820d071_5 : Rule := ⟨"宣誓仪式", "人大常委会主任会议", .organize, "组织", false, false⟩
theorem rule_f8f99820d071_5 (e : Evidence) :
    review check_f8f99820d071_5 e = .missing ↔ gap check_f8f99820d071_5 e :=
  gap_iff check_f8f99820d071_5 e
example : tests check_f8f99820d071_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第六条（节选）　宣誓仪式由人大常委会主任会议组织。
组织实施主体
-/
def check_f8f99820d071_6 : Rule := ⟨"宣誓仪式", "人大常委会主任会议", .organize, "组织", false, false⟩
theorem rule_f8f99820d071_6 (e : Evidence) :
    review check_f8f99820d071_6 e = .missing ↔ gap check_f8f99820d071_6 e :=
  gap_iff check_f8f99820d071_6 e
example : tests check_f8f99820d071_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第七条（节选）　在市人大常委会会议上当场接受任命书的人员，宣誓仪式由市人大常委会主任会议组织；
组织实施主体
-/
def check_f8f99820d071_7 : Rule := ⟨"在市人大常委会会议上当场接受任命书的人员，宣誓仪式", "市人大常委会主任会议", .organize, "组织", false, false⟩
theorem rule_f8f99820d071_7 (e : Evidence) :
    review check_f8f99820d071_7 e = .missing ↔ gap check_f8f99820d071_7 e :=
  gap_iff check_f8f99820d071_7 e
example : tests check_f8f99820d071_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630078beff3cc9
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_f8f99820d071_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_f8f99820d071_8 (e : Evidence) :
    review check_f8f99820d071_8 e = .missing ↔ gap check_f8f99820d071_8 e :=
  gap_iff check_f8f99820d071_8 e
example : tests check_f8f99820d071_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第十二条（节选）　市和区、县人民政府交办的特定审计事项，由审计机关提出专项预算，
制定编制主体
-/
def check_6a4c89ac941f_12 : Rule := ⟨"市和区、县人民政府交办的特定审计事项，", "审计机关", .prepare, "提出专项预算", false, false⟩
theorem rule_6a4c89ac941f_12 (e : Evidence) :
    review check_6a4c89ac941f_12 e = .missing ↔ gap check_6a4c89ac941f_12 e :=
  gap_iff check_6a4c89ac941f_12 e
example : tests check_6a4c89ac941f_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第二十九条（节选）　学校、幼儿园开展家庭教育指导课程的内容和课时等具体事项，由教育部门提出指导意见。
制定编制主体
-/
def check_c3fd5a83cc88_29 : Rule := ⟨"学校、幼儿园开展家庭教育指导课程的内容和课时等具体事项，", "教育部门", .prepare, "提出指导意见", false, false⟩
theorem rule_c3fd5a83cc88_29 (e : Evidence) :
    review check_c3fd5a83cc88_29 e = .missing ↔ gap check_c3fd5a83cc88_29 e :=
  gap_iff check_c3fd5a83cc88_29 e
example : tests check_c3fd5a83cc88_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第十四条（节选）　需要对道路两侧的建筑物、构筑物和其他设施进行街道综合整修的，由城市管理部门组织实施。
组织实施主体
-/
def check_d33e5e249ba3_14 : Rule := ⟨"需要对道路两侧的建筑物、构筑物和其他设施进行街道综合整修的，", "城市管理部门", .organize, "组织实施", false, false⟩
theorem rule_d33e5e249ba3_14 (e : Evidence) :
    review check_d33e5e249ba3_14 e = .missing ↔ gap check_d33e5e249ba3_14 e :=
  gap_iff check_d33e5e249ba3_14 e
example : tests check_d33e5e249ba3_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第二十九条（节选）　有偿出让的具体范围和办法由市人民政府制定，
制定编制主体
-/
def check_d33e5e249ba3_29 : Rule := ⟨"有偿出让的具体范围和办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d33e5e249ba3_29 (e : Evidence) :
    review check_d33e5e249ba3_29 e = .missing ↔ gap check_d33e5e249ba3_29 e :=
  gap_iff check_d33e5e249ba3_29 e
example : tests check_d33e5e249ba3_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十三条（节选）　建筑垃圾的具体管理办法，由市人民政府制定，
制定编制主体
-/
def check_d33e5e249ba3_43 : Rule := ⟨"建筑垃圾的具体管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d33e5e249ba3_43 (e : Evidence) :
    review check_d33e5e249ba3_43 e = .missing ↔ gap check_d33e5e249ba3_43 e :=
  gap_iff check_d33e5e249ba3_43 e
example : tests check_d33e5e249ba3_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第六十四条（节选）　尚未施工的，由建设单位负责；
办理管理主体
-/
def check_d33e5e249ba3_64 : Rule := ⟨"尚未施工的，", "建设单位", .administer, "负责", false, false⟩
theorem rule_d33e5e249ba3_64 (e : Evidence) :
    review check_d33e5e249ba3_64 e = .missing ↔ gap check_d33e5e249ba3_64 e :=
  gap_iff check_d33e5e249ba3_64 e
example : tests check_d33e5e249ba3_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十六条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_733c1a1fa6bb_26 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_733c1a1fa6bb_26 (e : Evidence) :
    review check_733c1a1fa6bb_26 e = .missing ↔ gap check_733c1a1fa6bb_26 e :=
  gap_iff check_733c1a1fa6bb_26 e
example : tests check_733c1a1fa6bb_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十六条（节选）　征兵体格检查由征集地的区人民政府征兵办公室统一组织，
组织实施主体
-/
def check_944667664713_16 : Rule := ⟨"征兵体格检查", "征集地的区人民政府征兵办公室", .organize, "统一组织", false, false⟩
theorem rule_944667664713_16 (e : Evidence) :
    review check_944667664713_16 e = .missing ↔ gap check_944667664713_16 e :=
  gap_iff check_944667664713_16 e
example : tests check_944667664713_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十八条（节选）　义务兵家庭优待金的标准由市人民政府制定。
制定编制主体
-/
def check_944667664713_28 : Rule := ⟨"义务兵家庭优待金的标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_944667664713_28 (e : Evidence) :
    review check_944667664713_28 e = .missing ↔ gap check_944667664713_28 e :=
  gap_iff check_944667664713_28 e
example : tests check_944667664713_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第七条（节选）　资金监管的具体办法由市人民政府规定。
制定编制主体
-/
def check_fd2c5a07b0f7_7 : Rule := ⟨"资金监管的具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_fd2c5a07b0f7_7 (e : Evidence) :
    review check_fd2c5a07b0f7_7 e = .missing ↔ gap check_fd2c5a07b0f7_7 e :=
  gap_iff check_fd2c5a07b0f7_7 e
example : tests check_fd2c5a07b0f7_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第五条（节选）　日常工作由市和区退役军人工作主管部门承担。
办理管理主体
-/
def check_aa359b6e4a3e_5 : Rule := ⟨"日常工作", "市和区退役军人工作主管部门", .administer, "承担", false, false⟩
theorem rule_aa359b6e4a3e_5 (e : Evidence) :
    review check_aa359b6e4a3e_5 e = .missing ↔ gap check_aa359b6e4a3e_5 e :=
  gap_iff check_aa359b6e4a3e_5 e
example : tests check_aa359b6e4a3e_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十七条（节选）　法律、法规、规章未明确安全监督管理部门的，由市人民政府确定。
决定审批主体
-/
def check_5945dc7423fb_47 : Rule := ⟨"法律、法规、规章未明确安全监督管理部门的，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_5945dc7423fb_47 (e : Evidence) :
    review check_5945dc7423fb_47 e = .missing ↔ gap check_5945dc7423fb_47 e :=
  gap_iff check_5945dc7423fb_47 e
example : tests check_5945dc7423fb_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五条（节选）　未成年人保护工作协调机制的具体工作，由民政部门承担。
办理管理主体
-/
def check_e3984df81cb9_5 : Rule := ⟨"未成年人保护工作协调机制的具体工作，", "民政部门", .administer, "承担", false, false⟩
theorem rule_e3984df81cb9_5 (e : Evidence) :
    review check_e3984df81cb9_5 e = .missing ↔ gap check_e3984df81cb9_5 e :=
  gap_iff check_e3984df81cb9_5 e
example : tests check_e3984df81cb9_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十五条（节选）　当选的村民委员会成员由区民政部门颁发当选证书。
办理管理主体
-/
def check_86e101a0c174_35 : Rule := ⟨"当选的村民委员会成员", "区民政部门", .administer, "颁发当选证书", false, false⟩
theorem rule_86e101a0c174_35 (e : Evidence) :
    review check_86e101a0c174_35 e = .missing ↔ gap check_86e101a0c174_35 e :=
  gap_iff check_86e101a0c174_35 e
example : tests check_86e101a0c174_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十一条（节选）　经批准建立的经营性公墓由市民政部门监督管理。
办理管理主体
-/
def check_64835e543afa_21 : Rule := ⟨"经批准建立的经营性公墓", "市民政部门", .administer, "监督管理", false, false⟩
theorem rule_64835e543afa_21 (e : Evidence) :
    review check_64835e543afa_21 e = .missing ↔ gap check_64835e543afa_21 e :=
  gap_iff check_64835e543afa_21 e
example : tests check_64835e543afa_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十三条（节选）　公墓维护管理费用的提取和使用，由市民政部门监督。
办理管理主体
-/
def check_64835e543afa_23 : Rule := ⟨"公墓维护管理费用的提取和使用，", "市民政部门", .administer, "监督", false, false⟩
theorem rule_64835e543afa_23 (e : Evidence) :
    review check_64835e543afa_23 e = .missing ↔ gap check_64835e543afa_23 e :=
  gap_iff check_64835e543afa_23 e
example : tests check_64835e543afa_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第八条（节选）　设立中等及中等以下民办学历教育学校、学前教育机构和有关教育培训机构，由区、县教育行政部门审批，
决定审批主体
-/
def check_34d0618c519f_8 : Rule := ⟨"设立中等及中等以下民办学历教育学校、学前教育机构和有关教育培训机构，", "区、县教育行政部门", .decide, "审批", false, false⟩
theorem rule_34d0618c519f_8 (e : Evidence) :
    review check_34d0618c519f_8 e = .missing ↔ gap check_34d0618c519f_8 e :=
  gap_iff check_34d0618c519f_8 e
example : tests check_34d0618c519f_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第三十条（节选）　学费监管的具体办法，由市人民政府规定。
制定编制主体
-/
def check_34d0618c519f_30 : Rule := ⟨"学费监管的具体办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_34d0618c519f_30 (e : Evidence) :
    review check_34d0618c519f_30 e = .missing ↔ gap check_34d0618c519f_30 e :=
  gap_iff check_34d0618c519f_30 e
example : tests check_34d0618c519f_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第三条（节选）　未设气象主管机构的区的气象工作由市气象主管机构负责。
办理管理主体
-/
def check_791c271d9640_3 : Rule := ⟨"未设气象主管机构的区的气象工作", "市气象主管机构", .administer, "负责", false, false⟩
theorem rule_791c271d9640_3 (e : Evidence) :
    review check_791c271d9640_3 e = .missing ↔ gap check_791c271d9640_3 e :=
  gap_iff check_791c271d9640_3 e
example : tests check_791c271d9640_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十二条（节选）　清淤等河道整治的弃土，由水行政主管部门负责管理、使用和处置，
办理管理主体
-/
def check_f3f9cd133403_12 : Rule := ⟨"清淤等河道整治的弃土，", "水行政主管部门", .administer, "负责管理、使用和处置", false, false⟩
theorem rule_f3f9cd133403_12 (e : Evidence) :
    review check_f3f9cd133403_12 e = .missing ↔ gap check_f3f9cd133403_12 e :=
  gap_iff check_f3f9cd133403_12 e
example : tests check_f3f9cd133403_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十四条（节选）　水库的管理范围和保护范围，由市和区人民政府另行规定。
制定编制主体
-/
def check_f3f9cd133403_14 : Rule := ⟨"水库的管理范围和保护范围，", "市和区人民政府", .prepare, "规定", false, true⟩
theorem rule_f3f9cd133403_14 (e : Evidence) :
    review check_f3f9cd133403_14 e = .missing ↔ gap check_f3f9cd133403_14 e :=
  gap_iff check_f3f9cd133403_14 e
example : tests check_f3f9cd133403_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十二条（节选）　填堵河道需要实施水系调整的，所需费用由建设单位承担。
办理管理主体
-/
def check_f3f9cd133403_22 : Rule := ⟨"填堵河道需要实施水系调整的，所需费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_f3f9cd133403_22 (e : Evidence) :
    review check_f3f9cd133403_22 e = .missing ↔ gap check_f3f9cd133403_22 e :=
  gap_iff check_f3f9cd133403_22 e
example : tests check_f3f9cd133403_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第二十二条（节选）　申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，由最先收到申请的法律援助机构受理。
办理管理主体
-/
def check_8a4910fa2c92_22 : Rule := ⟨"申请人就同一事项向两个以上有管辖权的法律援助机构提出申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_8a4910fa2c92_22 (e : Evidence) :
    review check_8a4910fa2c92_22 e = .missing ↔ gap check_8a4910fa2c92_22 e :=
  gap_iff check_8a4910fa2c92_22 e
example : tests check_8a4910fa2c92_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第十条（节选）　本市消防安全责任制的具体规定由市人民政府制定。
制定编制主体
-/
def check_cc42897975d9_10 : Rule := ⟨"本市消防安全责任制的具体规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cc42897975d9_10 (e : Evidence) :
    review check_cc42897975d9_10 e = .missing ↔ gap check_cc42897975d9_10 e :=
  gap_iff check_cc42897975d9_10 e
example : tests check_cc42897975d9_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十八条（节选）　专职消防队所需经费由组建单位承担。
办理管理主体
-/
def check_cc42897975d9_38 : Rule := ⟨"专职消防队所需经费", "组建单位", .administer, "承担", false, false⟩
theorem rule_cc42897975d9_38 (e : Evidence) :
    review check_cc42897975d9_38 e = .missing ↔ gap check_cc42897975d9_38 e :=
  gap_iff check_cc42897975d9_38 e
example : tests check_cc42897975d9_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十七条（节选）　近海机动渔船的捕捞许可证，由市渔业主管部门及所属渔政监督管理机构审批发放。
决定审批主体
-/
def check_d30e0f7c973c_17 : Rule := ⟨"近海机动渔船的捕捞许可证，", "市渔业主管部门及所属渔政监督管理机构", .decide, "审批发放", false, false⟩
theorem rule_d30e0f7c973c_17 (e : Evidence) :
    review check_d30e0f7c973c_17 e = .missing ↔ gap check_d30e0f7c973c_17 e :=
  gap_iff check_d30e0f7c973c_17 e
example : tests check_d30e0f7c973c_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十八条（节选）　对地方性渔业资源的保护品种和捕捞限额，由市渔业主管部门发放专项捕捞许可证。
办理管理主体
-/
def check_d30e0f7c973c_18 : Rule := ⟨"对地方性渔业资源的保护品种和捕捞限额，", "市渔业主管部门", .administer, "发放专项捕捞许可证", false, false⟩
theorem rule_d30e0f7c973c_18 (e : Evidence) :
    review check_d30e0f7c973c_18 e = .missing ↔ gap check_d30e0f7c973c_18 e :=
  gap_iff check_d30e0f7c973c_18 e
example : tests check_d30e0f7c973c_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十四条（节选）　专项维修资金的具体管理办法，由市人民政府规定。
制定编制主体
-/
def check_d020bc3e5b24_54 : Rule := ⟨"专项维修资金的具体管理办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_d020bc3e5b24_54 (e : Evidence) :
    review check_d020bc3e5b24_54 e = .missing ↔ gap check_d020bc3e5b24_54 e :=
  gap_iff check_d020bc3e5b24_54 e
example : tests check_d020bc3e5b24_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十条（节选）　普通住宅的物业管理服务费，由业主大会、开发建设单位与物业服务企业在政府指导价格范围内协商确定；
办理管理主体
-/
def check_d020bc3e5b24_60 : Rule := ⟨"普通住宅的物业管理服务费，", "业主大会、开发建设单位与物业服务企业在政府", .administer, "指导价格范围内协商确定", false, false⟩
theorem rule_d020bc3e5b24_60 (e : Evidence) :
    review check_d020bc3e5b24_60 e = .missing ↔ gap check_d020bc3e5b24_60 e :=
  gap_iff check_d020bc3e5b24_60 e
example : tests check_d020bc3e5b24_60 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十四条（节选）　物业竣工验收合格交付使用前发生的物业管理相关费用，由开发建设单位承担。
办理管理主体
-/
def check_d020bc3e5b24_64 : Rule := ⟨"物业竣工验收合格交付使用前发生的物业管理相关费用，", "开发建设单位", .administer, "承担", false, false⟩
theorem rule_d020bc3e5b24_64 (e : Evidence) :
    review check_d020bc3e5b24_64 e = .missing ↔ gap check_d020bc3e5b24_64 e :=
  gap_iff check_d020bc3e5b24_64 e
example : tests check_d020bc3e5b24_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第七十三条（节选）　管理规约和业主大会议事规则的示范文本，由市物业管理行政主管部门制定。
制定编制主体
-/
def check_d020bc3e5b24_73 : Rule := ⟨"管理规约和业主大会议事规则的示范文本，", "市物业管理行政主管部门", .prepare, "制定", false, false⟩
theorem rule_d020bc3e5b24_73 (e : Evidence) :
    review check_d020bc3e5b24_73 e = .missing ↔ gap check_d020bc3e5b24_73 e :=
  gap_iff check_d020bc3e5b24_73 e
example : tests check_d020bc3e5b24_73 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第四十八条（节选）　假冒授权品种的，由规划和自然资源、农业农村部门责令停止违法行为，
责令改正主体
-/
def check_9845eba9a994_48 : Rule := ⟨"假冒授权品种的，", "规划和自然资源、农业农村部门", .orderCorrection, "责令停止违法行为", false, false⟩
theorem rule_9845eba9a994_48 (e : Evidence) :
    review check_9845eba9a994_48 e = .missing ↔ gap check_9845eba9a994_48 e :=
  gap_iff check_9845eba9a994_48 e
example : tests check_9845eba9a994_48 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第十七条（节选）　矿产储量的小型规模和零星分散矿产资源的划分标准，由市地质矿产主管部门确定。
决定审批主体
-/
def check_f9fb3963a707_17 : Rule := ⟨"矿产储量的小型规模和零星分散矿产资源的划分标准，", "市地质矿产主管部门", .decide, "确定", false, false⟩
theorem rule_f9fb3963a707_17 (e : Evidence) :
    review check_f9fb3963a707_17 e = .missing ↔ gap check_f9fb3963a707_17 e :=
  gap_iff check_f9fb3963a707_17 e
example : tests check_f9fb3963a707_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第十二条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_31d3ab42cd18_12 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_31d3ab42cd18_12 (e : Evidence) :
    review check_31d3ab42cd18_12 e = .missing ↔ gap check_31d3ab42cd18_12 e :=
  gap_iff check_31d3ab42cd18_12 e
example : tests check_31d3ab42cd18_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第十二条（节选）　高等职业学校教育由专科、本科及以上教育层次的高等职业学校和普通高等学校实施。
组织实施主体
-/
def check_8b2b9d4ca953_12 : Rule := ⟨"高等职业学校教育", "专科、本科及以上教育层次的高等职业学校和普通高等学校", .organize, "实施", false, false⟩
theorem rule_8b2b9d4ca953_12 (e : Evidence) :
    review check_8b2b9d4ca953_12 e = .missing ↔ gap check_8b2b9d4ca953_12 e :=
  gap_iff check_8b2b9d4ca953_12 e
example : tests check_8b2b9d4ca953_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第三十五条（节选）　具体征收办法由市人民政府另行制定。
制定编制主体
-/
def check_4d01c3ceb63c_35 : Rule := ⟨"具体征收办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_4d01c3ceb63c_35 (e : Evidence) :
    review check_4d01c3ceb63c_35 e = .missing ↔ gap check_4d01c3ceb63c_35 e :=
  gap_iff check_4d01c3ceb63c_35 e
example : tests check_4d01c3ceb63c_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第三十九条（节选）　具体办法由市人民政府规定。
制定编制主体
-/
def check_4d01c3ceb63c_39 : Rule := ⟨"具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_4d01c3ceb63c_39 (e : Evidence) :
    review check_4d01c3ceb63c_39 e = .missing ↔ gap check_4d01c3ceb63c_39 e :=
  gap_iff check_4d01c3ceb63c_39 e
example : tests check_4d01c3ceb63c_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第三条（节选）　分滞洪命令，由市防汛指挥机关发布。
公告发布主体
-/
def check_0445e0254d69_3 : Rule := ⟨"分滞洪命令，", "市防汛指挥机关", .publish, "发布", false, false⟩
theorem rule_0445e0254d69_3 (e : Evidence) :
    review check_0445e0254d69_3 e = .missing ↔ gap check_0445e0254d69_3 e :=
  gap_iff check_0445e0254d69_3 e
example : tests check_0445e0254d69_3 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十四条（节选）　防汛专用无线通讯建设，由各级防汛机构负责组织实施。
办理管理主体
-/
def check_0445e0254d69_14 : Rule := ⟨"防汛专用无线通讯建设，", "各级防汛机构", .administer, "负责组织实施", false, false⟩
theorem rule_0445e0254d69_14 (e : Evidence) :
    review check_0445e0254d69_14 e = .missing ↔ gap check_0445e0254d69_14 e :=
  gap_iff check_0445e0254d69_14 e
example : tests check_0445e0254d69_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第二十条（节选）　防洪基金的筹集和使用管理具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_0445e0254d69_20 : Rule := ⟨"防洪基金的筹集和使用管理具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_0445e0254d69_20 (e : Evidence) :
    review check_0445e0254d69_20 e = .missing ↔ gap check_0445e0254d69_20 e :=
  gap_iff check_0445e0254d69_20 e
example : tests check_0445e0254d69_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十九条（节选）　医疗费用不足部分，由见义勇为行为发生地的区人民政府协调解决。
组织实施主体
-/
def check_43572fc1f7f1_19 : Rule := ⟨"医疗费用不足部分，", "见义勇为行为发生地的区人民政府", .organize, "协调解决", false, false⟩
theorem rule_43572fc1f7f1_19 (e : Evidence) :
    review check_43572fc1f7f1_19 e = .missing ↔ gap check_43572fc1f7f1_19 e :=
  gap_iff check_43572fc1f7f1_19 e
example : tests check_43572fc1f7f1_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十五条（节选）　具体管理规定由市人民政府制定，
制定编制主体
-/
def check_a97898b6f428_35 : Rule := ⟨"具体管理规定", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a97898b6f428_35 (e : Evidence) :
    review check_a97898b6f428_35 e = .missing ↔ gap check_a97898b6f428_35 e :=
  gap_iff check_a97898b6f428_35 e
example : tests check_a97898b6f428_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十二条（节选）　市重点保护野生动物名录由市人民政府组织科学论证评估，
组织实施主体
-/
def check_898ca07b41fa_12 : Rule := ⟨"市重点保护野生动物名录", "市人民政府", .organize, "组织科学论证评估", false, false⟩
theorem rule_898ca07b41fa_12 (e : Evidence) :
    review check_898ca07b41fa_12 e = .missing ↔ gap check_898ca07b41fa_12 e :=
  gap_iff check_898ca07b41fa_12 e
example : tests check_898ca07b41fa_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第十八条（节选）　市和区防汛抗旱指挥机构及其成员单位的职责分工由本级人民政府确定。
决定审批主体
-/
def check_9a1738c56eb8_18 : Rule := ⟨"市和区防汛抗旱指挥机构及其成员单位的职责分工", "本级人民政府", .decide, "确定", false, false⟩
theorem rule_9a1738c56eb8_18 (e : Evidence) :
    review check_9a1738c56eb8_18 e = .missing ↔ gap check_9a1738c56eb8_18 e :=
  gap_iff check_9a1738c56eb8_18 e
example : tests check_9a1738c56eb8_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第三十三条（节选）　旱情紧急情况下的跨流域调水预案，由市水行政主管部门编制，
制定编制主体
-/
def check_9a1738c56eb8_33 : Rule := ⟨"旱情紧急情况下的跨流域调水预案，", "市水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_9a1738c56eb8_33 (e : Evidence) :
    review check_9a1738c56eb8_33 e = .missing ↔ gap check_9a1738c56eb8_33 e :=
  gap_iff check_9a1738c56eb8_33 e
example : tests check_9a1738c56eb8_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十三条（节选）　其他行政管理事务由政策区所在地的区人民政府负责。
办理管理主体
-/
def check_680d457bf860_13 : Rule := ⟨"其他行政管理事务", "政策区所在地的区人民政府", .administer, "负责", false, false⟩
theorem rule_680d457bf860_13 (e : Evidence) :
    review check_680d457bf860_13 e = .missing ↔ gap check_680d457bf860_13 e :=
  gap_iff check_680d457bf860_13 e
example : tests check_680d457bf860_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十九条（节选）　在港口相关区域从事生产加工、装备制造、跨境电商、船舶修造、机动车检测维修整备以及新能源储存加注、充换电、风力发电、光伏发电等生产经营活动，由相关区人民政府和有关部门依法实施监督管理。
组织实施主体
-/
def check_82fe368a224f_19 : Rule := ⟨"在港口相关区域从事生产加工、装备制造、跨境电商、船舶修造、机动车检测维修整备以及新能源储存加注、充换电、风力发电、光伏发电等生产经营活动，", "相关区人民政府和有关部门", .organize, "实施监督管理", true, false⟩
theorem rule_82fe368a224f_19 (e : Evidence) :
    review check_82fe368a224f_19 e = .missing ↔ gap check_82fe368a224f_19 e :=
  gap_iff check_82fe368a224f_19 e
example : tests check_82fe368a224f_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

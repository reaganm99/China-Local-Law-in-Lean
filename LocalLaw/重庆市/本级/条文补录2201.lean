import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《重庆市义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281514db55c1
原文节选
第三十一条（节选）　本市实行校长交流制度，具体实施办法由市教育行政部门制定。
制定编制主体
-/
def check_309203bf7c3a_31 : Rule := ⟨"本市实行校长交流制度，具体实施办法", "市教育行政部门", .prepare, "制定", false, false⟩
theorem rule_309203bf7c3a_31 (e : Evidence) :
    review check_309203bf7c3a_31 e = .missing ↔ gap check_309203bf7c3a_31 e :=
  gap_iff check_309203bf7c3a_31 e
example : tests check_309203bf7c3a_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第二十八条（节选）　选举办法由本级人民代表大会决定。
决定审批主体
-/
def check_2469a33f4d6e_28 : Rule := ⟨"选举办法", "本级人民代表大会", .decide, "决定", false, false⟩
theorem rule_2469a33f4d6e_28 (e : Evidence) :
    review check_2469a33f4d6e_28 e = .missing ↔ gap check_2469a33f4d6e_28 e :=
  gap_iff check_2469a33f4d6e_28 e
example : tests check_2469a33f4d6e_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第二十三条（节选）　建立根据消费者、有关组织反映启动监督抽查程序制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_0dd2d8b7571c_23 : Rule := ⟨"建立根据消费者、有关组织反映启动监督抽查程序制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0dd2d8b7571c_23 (e : Evidence) :
    review check_0dd2d8b7571c_23 e = .missing ↔ gap check_0dd2d8b7571c_23 e :=
  gap_iff check_0dd2d8b7571c_23 e
example : tests check_0dd2d8b7571c_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第十四条（节选）　涉及特别重大事项的，由市人民政府办理。
办理管理主体
-/
def check_4dde4c1cf394_14 : Rule := ⟨"涉及特别重大事项的，", "市人民政府", .administer, "办理", false, false⟩
theorem rule_4dde4c1cf394_14 (e : Evidence) :
    review check_4dde4c1cf394_14 e = .missing ↔ gap check_4dde4c1cf394_14 e :=
  gap_iff check_4dde4c1cf394_14 e
example : tests check_4dde4c1cf394_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第九条（节选）　会议议程草案，由主任会议拟定，
制定编制主体
-/
def check_e4757f3902c2_9 : Rule := ⟨"会议议程草案，", "主任会议", .prepare, "拟定", false, false⟩
theorem rule_e4757f3902c2_9 (e : Evidence) :
    review check_e4757f3902c2_9 e = .missing ↔ gap check_e4757f3902c2_9 e :=
  gap_iff check_e4757f3902c2_9 e
example : tests check_e4757f3902c2_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十一条（节选）　代表团审议议案和有关报告，由代表团全体会议、代表小组会议审议。
决定审批主体
-/
def check_d51fe30272d4_11 : Rule := ⟨"代表团审议议案和有关报告，", "代表团全体会议、代表小组会议", .decide, "审议", false, false⟩
theorem rule_d51fe30272d4_11 (e : Evidence) :
    review check_d51fe30272d4_11 e = .missing ↔ gap check_d51fe30272d4_11 e :=
  gap_iff check_d51fe30272d4_11 e
example : tests check_d51fe30272d4_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十三条（节选）　旁听人员名单由市人大常委会决定。
决定审批主体
-/
def check_d51fe30272d4_23 : Rule := ⟨"旁听人员名单", "市人大常委会", .decide, "决定", false, false⟩
theorem rule_d51fe30272d4_23 (e : Evidence) :
    review check_d51fe30272d4_23 e = .missing ↔ gap check_d51fe30272d4_23 e :=
  gap_iff check_d51fe30272d4_23 e
example : tests check_d51fe30272d4_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十六条（节选）　市人民代表大会通过的地方性法规，由主席团发布市人民代表大会公告予以公布。
公告发布主体
-/
def check_d51fe30272d4_76 : Rule := ⟨"市人民代表大会通过的地方性法规，", "主席团发布市人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_d51fe30272d4_76 (e : Evidence) :
    review check_d51fe30272d4_76 e = .missing ↔ gap check_d51fe30272d4_76 e :=
  gap_iff check_d51fe30272d4_76 e
example : tests check_d51fe30272d4_76 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第十九条（节选）　具体收取办法和标准由市人民政府规定。
制定编制主体
-/
def check_5bd3ef40f0e4_19 : Rule := ⟨"具体收取办法和标准", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_5bd3ef40f0e4_19 (e : Evidence) :
    review check_5bd3ef40f0e4_19 e = .missing ↔ gap check_5bd3ef40f0e4_19 e :=
  gap_iff check_5bd3ef40f0e4_19 e
example : tests check_5bd3ef40f0e4_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第二十九条（节选）　鸣放前五日内由市人民政府发布公告。
公告发布主体
-/
def check_5bd3ef40f0e4_29 : Rule := ⟨"鸣放前五日内", "市人民政府", .publish, "发布公告", false, false⟩
theorem rule_5bd3ef40f0e4_29 (e : Evidence) :
    review check_5bd3ef40f0e4_29 e = .missing ↔ gap check_5bd3ef40f0e4_29 e :=
  gap_iff check_5bd3ef40f0e4_29 e
example : tests check_5bd3ef40f0e4_29 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286962b12800
原文节选
第三十八条（节选）　与本单位生产、工作结合使用的机具、器材，由组建单位保障。
办理管理主体
-/
def check_5bd3ef40f0e4_38 : Rule := ⟨"与本单位生产、工作结合使用的机具、器材，", "组建单位", .administer, "保障", false, false⟩
theorem rule_5bd3ef40f0e4_38 (e : Evidence) :
    review check_5bd3ef40f0e4_38 e = .missing ↔ gap check_5bd3ef40f0e4_38 e :=
  gap_iff check_5bd3ef40f0e4_38 e
example : tests check_5bd3ef40f0e4_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42bba343e
原文节选
第六十条（节选）　重要用电人是指一旦发生停电事故可能造成重大社会影响或他人人身财产损失的用电人，如医院、矿山、化工企业等，其范围由市电力行政主管部门确定。
决定审批主体
-/
def check_9b38fdc929af_60 : Rule := ⟨"重要用电人是指一旦发生停电事故可能造成重大社会影响或他人人身财产损失的用电人，如医院、矿山、化工企业等，其范围", "市电力行政主管部门", .decide, "确定", false, false⟩
theorem rule_9b38fdc929af_60 (e : Evidence) :
    review check_9b38fdc929af_60 e = .missing ↔ gap check_9b38fdc929af_60 e :=
  gap_iff check_9b38fdc929af_60 e
example : tests check_9b38fdc929af_60 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第十九条（节选）　对科技成果转化实施做出突出贡献的境外、市外人员，由市人民政府给予奖励并依法授予重庆市荣誉市民称号。
办理管理主体
-/
def check_a891e7501187_19 : Rule := ⟨"对科技成果转化实施做出突出贡献的境外、市外人员，", "市人民政府", .administer, "给予奖励并依法授予重庆市荣誉市民称号", false, false⟩
theorem rule_a891e7501187_19 (e : Evidence) :
    review check_a891e7501187_19 e = .missing ↔ gap check_a891e7501187_19 e :=
  gap_iff check_a891e7501187_19 e
example : tests check_a891e7501187_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第四十二条（节选）　没有共同的上一级国家机关的，由共同的信访工作联席会议协调处理。
组织实施主体
-/
def check_1c2cf33144fc_42 : Rule := ⟨"没有共同的上一级国家机关的，", "共同的信访工作联席会议", .organize, "协调处理", false, false⟩
theorem rule_1c2cf33144fc_42 (e : Evidence) :
    review check_1c2cf33144fc_42 e = .missing ↔ gap check_1c2cf33144fc_42 e :=
  gap_iff check_1c2cf33144fc_42 e
example : tests check_1c2cf33144fc_42 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abdff9f4d60
原文节选
第八条（节选）　全市的公园总体规划由市城市园林绿化主管部门组织编制。
组织实施主体
-/
def check_52d3e02b61e6_8 : Rule := ⟨"全市的公园总体规划", "市城市园林绿化主管部门", .organize, "组织编制", false, false⟩
theorem rule_52d3e02b61e6_8 (e : Evidence) :
    review check_52d3e02b61e6_8 e = .missing ↔ gap check_52d3e02b61e6_8 e :=
  gap_iff check_52d3e02b61e6_8 e
example : tests check_52d3e02b61e6_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abdb6a8116d
原文节选
第十三条（节选）　公路沿线边坡以及周边的地质灾害防治由公路管理机构负责，
办理管理主体
-/
def check_bd6e978d743a_13 : Rule := ⟨"公路沿线边坡以及周边的地质灾害防治", "公路管理机构", .administer, "负责", false, false⟩
theorem rule_bd6e978d743a_13 (e : Evidence) :
    review check_bd6e978d743a_13 e = .missing ↔ gap check_bd6e978d743a_13 e :=
  gap_iff check_bd6e978d743a_13 e
example : tests check_bd6e978d743a_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad51e5e5d57
原文节选
第四条（节选）　城市建成区的具体范围，由区县（自治县）人民政府确定并向社会公布。
决定审批主体
-/
def check_94ba3c592b64_4 : Rule := ⟨"城市建成区的具体范围，", "区县（自治县）人民政府", .decide, "确定并向社会公布", false, false⟩
theorem rule_94ba3c592b64_4 (e : Evidence) :
    review check_94ba3c592b64_4 e = .missing ↔ gap check_94ba3c592b64_4 e :=
  gap_iff check_94ba3c592b64_4 e
example : tests check_94ba3c592b64_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第四十三条（节选）　普惠支持型养老机构的支持办法，由市人民政府另行制定。
制定编制主体
-/
def check_d1e863f783fb_43 : Rule := ⟨"普惠支持型养老机构的支持办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_d1e863f783fb_43 (e : Evidence) :
    review check_d1e863f783fb_43 e = .missing ↔ gap check_d1e863f783fb_43 e :=
  gap_iff check_d1e863f783fb_43 e
example : tests check_d1e863f783fb_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第十条（节选）　乡道、村道规划由区县（自治县）交通运输主管部门协助乡（镇）人民政府、街道办事处编制，
制定编制主体
-/
def check_ad3359e67892_10 : Rule := ⟨"乡道、村道规划", "区县（自治县）交通运输主管部门协助乡（镇）人民政府、街道办事处", .prepare, "编制", false, false⟩
theorem rule_ad3359e67892_10 (e : Evidence) :
    review check_ad3359e67892_10 e = .missing ↔ gap check_ad3359e67892_10 e :=
  gap_iff check_ad3359e67892_10 e
example : tests check_ad3359e67892_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d751405a559c6
原文节选
第二十三条（节选）　县道和农村公路的桥梁、隧道的养护由区县（自治县）交通运输主管部门组织实施。
组织实施主体
-/
def check_ad3359e67892_23 : Rule := ⟨"县道和农村公路的桥梁、隧道的养护", "区县（自治县）交通运输主管部门", .organize, "组织实施", false, false⟩
theorem rule_ad3359e67892_23 (e : Evidence) :
    review check_ad3359e67892_23 e = .missing ↔ gap check_ad3359e67892_23 e :=
  gap_iff check_ad3359e67892_23 e
example : tests check_ad3359e67892_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市农村初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128184a6558f9
原文节选
第十条（节选）　村卫生室（所）由村民委员会或乡级医疗卫生机构管理，
办理管理主体
-/
def check_d6e6436cdffa_10 : Rule := ⟨"村卫生室（所）", "村民委员会或乡级医疗卫生机构", .administer, "管理", false, false⟩
theorem rule_d6e6436cdffa_10 (e : Evidence) :
    review check_d6e6436cdffa_10 e = .missing ↔ gap check_d6e6436cdffa_10 e :=
  gap_iff check_d6e6436cdffa_10 e
example : tests check_d6e6436cdffa_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十三条（节选）　劳动保障监察由人力资源社会保障主管部门所属的劳动保障监察机构具体实施。
组织实施主体
-/
def check_4a656ddb1a62_13 : Rule := ⟨"劳动保障监察", "人力资源社会保障主管部门所属的劳动保障监察机构", .organize, "具体实施", false, false⟩
theorem rule_4a656ddb1a62_13 (e : Evidence) :
    review check_4a656ddb1a62_13 e = .missing ↔ gap check_4a656ddb1a62_13 e :=
  gap_iff check_4a656ddb1a62_13 e
example : tests check_4a656ddb1a62_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第四条（节选）　重庆市历史文化名城保护委员会的具体工作，由市城乡规划主管部门承担。
办理管理主体
-/
def check_ddf2fb5a196c_4 : Rule := ⟨"重庆市历史文化名城保护委员会的具体工作，", "市城乡规划主管部门", .administer, "承担", false, false⟩
theorem rule_ddf2fb5a196c_4 (e : Evidence) :
    review check_ddf2fb5a196c_4 e = .missing ↔ gap check_ddf2fb5a196c_4 e :=
  gap_iff check_ddf2fb5a196c_4 e
example : tests check_ddf2fb5a196c_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第十二条（节选）　市级历史文化名城、名镇、名村、街区，传统风貌区和历史建筑，由区县（自治县）人民政府提出申请，
制定编制主体
-/
def check_ddf2fb5a196c_12 : Rule := ⟨"市级历史文化名城、名镇、名村、街区，传统风貌区和历史建筑，", "区县（自治县）人民政府", .prepare, "提出申请", false, false⟩
theorem rule_ddf2fb5a196c_12 (e : Evidence) :
    review check_ddf2fb5a196c_12 e = .missing ↔ gap check_ddf2fb5a196c_12 e :=
  gap_iff check_ddf2fb5a196c_12 e
example : tests check_ddf2fb5a196c_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第三十三条（节选）　保护修缮资金补助相关标准，由区县（自治县）人民政府另行制定。
制定编制主体
-/
def check_ddf2fb5a196c_33 : Rule := ⟨"保护修缮资金补助相关标准，", "区县（自治县）人民政府", .prepare, "制定", false, true⟩
theorem rule_ddf2fb5a196c_33 (e : Evidence) :
    review check_ddf2fb5a196c_33 e = .missing ↔ gap check_ddf2fb5a196c_33 e :=
  gap_iff check_ddf2fb5a196c_33 e
example : tests check_ddf2fb5a196c_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第七条（节选）　经本级人大常委会决定任免的行政机关的人员，由本级人民政府报上一级人民政府备案。
办理管理主体
-/
def check_d247b3f1c772_7 : Rule := ⟨"经本级人大常委会决定任免的行政机关的人员，", "本级人民政府报上一级人民政府", .administer, "备案", false, false⟩
theorem rule_d247b3f1c772_7 (e : Evidence) :
    review check_d247b3f1c772_7 e = .missing ↔ gap check_d247b3f1c772_7 e :=
  gap_iff check_d247b3f1c772_7 e
example : tests check_d247b3f1c772_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十三条（节选）　由人大常委会决定任命、任命、批准任命的国家机关工作人员，
决定审批主体
-/
def check_d247b3f1c772_13 : Rule := ⟨"", "人大常委会", .decide, "决定任命、任命、批准任命的国家机关工作人员", false, false⟩
theorem rule_d247b3f1c772_13 (e : Evidence) :
    review check_d247b3f1c772_13 e = .missing ↔ gap check_d247b3f1c772_13 e :=
  gap_iff check_d247b3f1c772_13 e
example : tests check_d247b3f1c772_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第二十三条（节选）　人大常委会决定任命、任命的国家机关工作人员，由人大常委会颁发任命书。
办理管理主体
-/
def check_d247b3f1c772_23 : Rule := ⟨"人大常委会决定任命、任命的国家机关工作人员，", "人大常委会", .administer, "颁发任命书", false, false⟩
theorem rule_d247b3f1c772_23 (e : Evidence) :
    review check_d247b3f1c772_23 e = .missing ↔ gap check_d247b3f1c772_23 e :=
  gap_iff check_d247b3f1c772_23 e
example : tests check_d247b3f1c772_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第三十六条（节选）　由人大常委会决定任命、任命、批准任命的国家机关工作人员，
决定审批主体
-/
def check_d247b3f1c772_36 : Rule := ⟨"", "人大常委会", .decide, "决定任命、任命、批准任命的国家机关工作人员", false, false⟩
theorem rule_d247b3f1c772_36 (e : Evidence) :
    review check_d247b3f1c772_36 e = .missing ↔ gap check_d247b3f1c772_36 e :=
  gap_iff check_d247b3f1c772_36 e
example : tests check_d247b3f1c772_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十条（节选）　对补偿安置对象有异议的，由区县（自治县）人民政府组织相关部门、乡（镇）人民政府、街道办事处、集体经济组织等审查后依法处理。
组织实施主体
-/
def check_22e4e7aa1373_40 : Rule := ⟨"对补偿安置对象有异议的，", "区县（自治县）人民政府", .organize, "组织相关部门、乡（镇）人民政府、街道办事处、集体经济组织等审查后依法处理", false, false⟩
theorem rule_22e4e7aa1373_40 (e : Evidence) :
    review check_22e4e7aa1373_40 e = .missing ↔ gap check_22e4e7aa1373_40 e :=
  gap_iff check_22e4e7aa1373_40 e
example : tests check_22e4e7aa1373_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第四十六条（节选）　以出让方式供应国有建设用地的，由规划自然资源主管部门拟订出让方案，
制定编制主体
-/
def check_22e4e7aa1373_46 : Rule := ⟨"以出让方式供应国有建设用地的，", "规划自然资源主管部门", .prepare, "拟订出让方案", false, false⟩
theorem rule_22e4e7aa1373_46 (e : Evidence) :
    review check_22e4e7aa1373_46 e = .missing ↔ gap check_22e4e7aa1373_46 e :=
  gap_iff check_22e4e7aa1373_46 e
example : tests check_22e4e7aa1373_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第六十条（节选）　具体标准由市人民政府制定。
制定编制主体
-/
def check_22e4e7aa1373_60 : Rule := ⟨"具体标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_22e4e7aa1373_60 (e : Evidence) :
    review check_22e4e7aa1373_60 e = .missing ↔ gap check_22e4e7aa1373_60 e :=
  gap_iff check_22e4e7aa1373_60 e
example : tests check_22e4e7aa1373_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第二十一条（节选）　标准地名出版物由民政部门负责汇集出版。
办理管理主体
-/
def check_57ba35863e8a_21 : Rule := ⟨"标准地名出版物", "民政部门", .administer, "负责汇集出版", false, false⟩
theorem rule_57ba35863e8a_21 (e : Evidence) :
    review check_57ba35863e8a_21 e = .missing ↔ gap check_57ba35863e8a_21 e :=
  gap_iff check_57ba35863e8a_21 e
example : tests check_57ba35863e8a_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十二条（节选）　法规立项的具体办法由主任会议制定。
制定编制主体
-/
def check_6e1533977beb_12 : Rule := ⟨"法规立项的具体办法", "主任会议", .prepare, "制定", false, false⟩
theorem rule_6e1533977beb_12 (e : Evidence) :
    review check_6e1533977beb_12 e = .missing ↔ gap check_6e1533977beb_12 e :=
  gap_iff check_6e1533977beb_12 e
example : tests check_6e1533977beb_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第八十四条（节选）　自治条例、单行条例案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国民族区域自治法》，由自治县人民代表大会规定。
制定编制主体
-/
def check_6e1533977beb_84 : Rule := ⟨"自治条例、单行条例案的提出、审议和表决程序，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《中华人民共和国民族区域自治法》，", "自治县人民代表大会", .prepare, "规定", false, false⟩
theorem rule_6e1533977beb_84 (e : Evidence) :
    review check_6e1533977beb_84 e = .missing ↔ gap check_6e1533977beb_84 e :=
  gap_iff check_6e1533977beb_84 e
example : tests check_6e1533977beb_84 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第四十一条（节选）　中型以下地质灾害，在区县（自治县）人民政府领导下，由区县（自治县）规划自然资源主管部门组织治理；
组织实施主体
-/
def check_f7dc296989df_41 : Rule := ⟨"中型以下地质灾害，在区县（自治县）人民政府领导下，", "区县（自治县）规划自然资源主管部门", .organize, "组织治理", false, false⟩
theorem rule_f7dc296989df_41 (e : Evidence) :
    review check_f7dc296989df_41 e = .missing ↔ gap check_f7dc296989df_41 e :=
  gap_iff check_f7dc296989df_41 e
example : tests check_f7dc296989df_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第七条（节选）　市规划委员会的日常工作由市城乡规划主管部门承担。
办理管理主体
-/
def check_be7bfb6ca5d0_7 : Rule := ⟨"市规划委员会的日常工作", "市城乡规划主管部门", .administer, "承担", false, false⟩
theorem rule_be7bfb6ca5d0_7 (e : Evidence) :
    review check_be7bfb6ca5d0_7 e = .missing ↔ gap check_be7bfb6ca5d0_7 e :=
  gap_iff check_be7bfb6ca5d0_7 e
example : tests check_be7bfb6ca5d0_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十三条（节选）　市城乡总体规划、主城区城市总体规划由市人民政府组织编制，
组织实施主体
-/
def check_be7bfb6ca5d0_13 : Rule := ⟨"市城乡总体规划、主城区城市总体规划", "市人民政府", .organize, "组织编制", false, false⟩
theorem rule_be7bfb6ca5d0_13 (e : Evidence) :
    review check_be7bfb6ca5d0_13 e = .missing ↔ gap check_be7bfb6ca5d0_13 e :=
  gap_iff check_be7bfb6ca5d0_13 e
example : tests check_be7bfb6ca5d0_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第十六条（节选）　乡规划由乡人民政府依据所在地的区县（自治县）城乡总体规划组织编制，
制定编制主体
-/
def check_be7bfb6ca5d0_16 : Rule := ⟨"乡规划", "乡人民政府依据所在地的区县（自治县）城乡总体规划组织", .prepare, "编制", false, false⟩
theorem rule_be7bfb6ca5d0_16 (e : Evidence) :
    review check_be7bfb6ca5d0_16 e = .missing ↔ gap check_be7bfb6ca5d0_16 e :=
  gap_iff check_be7bfb6ca5d0_16 e
example : tests check_be7bfb6ca5d0_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第三十九条（节选）　主城区的城市设计由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_be7bfb6ca5d0_39 : Rule := ⟨"主城区的城市设计", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_be7bfb6ca5d0_39 (e : Evidence) :
    review check_be7bfb6ca5d0_39 e = .missing ↔ gap check_be7bfb6ca5d0_39 e :=
  gap_iff check_be7bfb6ca5d0_39 e
example : tests check_be7bfb6ca5d0_39 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第四十条（节选）　主城区的城市更新规划由区人民政府组织编制，
组织实施主体
-/
def check_be7bfb6ca5d0_40 : Rule := ⟨"主城区的城市更新规划", "区人民政府", .organize, "组织编制", false, false⟩
theorem rule_be7bfb6ca5d0_40 (e : Evidence) :
    review check_be7bfb6ca5d0_40 e = .missing ↔ gap check_be7bfb6ca5d0_40 e :=
  gap_iff check_be7bfb6ca5d0_40 e
example : tests check_be7bfb6ca5d0_40 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第二十一条（节选）　建设项目附属绿地由建设单位负责建设。
办理管理主体
-/
def check_11d468cecb90_21 : Rule := ⟨"建设项目附属绿地", "建设单位", .administer, "负责建设", false, false⟩
theorem rule_11d468cecb90_21 (e : Evidence) :
    review check_11d468cecb90_21 e = .missing ↔ gap check_11d468cecb90_21 e :=
  gap_iff check_11d468cecb90_21 e
example : tests check_11d468cecb90_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第三十五条（节选）　主城区范围内，占用城市园林绿地两百平方米以上的，由市城市园林绿化主管部门审查，
决定审批主体
-/
def check_11d468cecb90_35 : Rule := ⟨"主城区范围内，占用城市园林绿地两百平方米以上的，", "市城市园林绿化主管部门", .decide, "审查", false, false⟩
theorem rule_11d468cecb90_35 (e : Evidence) :
    review check_11d468cecb90_35 e = .missing ↔ gap check_11d468cecb90_35 e :=
  gap_iff check_11d468cecb90_35 e
example : tests check_11d468cecb90_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab639165af4
原文节选
第三十五条（节选）　房地产开发企业不按照规定办理资质延续、变更手续的，由资质许可机关责令限期改正，
责令改正主体
-/
def check_3f74a22250d8_35 : Rule := ⟨"房地产开发企业不按照规定办理资质延续、变更手续的，", "资质许可机关", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_3f74a22250d8_35 (e : Evidence) :
    review check_3f74a22250d8_35 e = .missing ↔ gap check_3f74a22250d8_35 e :=
  gap_iff check_3f74a22250d8_35 e
example : tests check_3f74a22250d8_35 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第四条（节选）　区县（自治县）行政执法部门派驻乡镇人民政府、街道办事处的行政执法人员，由乡镇人民政府、街道办事处统筹使用和管理。
组织实施主体
-/
def check_e4b13ef22c8d_4 : Rule := ⟨"区县（自治县）行政执法部门派驻乡镇人民政府、街道办事处的行政执法人员，", "乡镇人民政府、街道办事处", .organize, "统筹使用和管理", false, false⟩
theorem rule_e4b13ef22c8d_4 (e : Evidence) :
    review check_e4b13ef22c8d_4 e = .missing ↔ gap check_e4b13ef22c8d_4 e :=
  gap_iff check_e4b13ef22c8d_4 e
example : tests check_e4b13ef22c8d_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第十五条（节选）　失业保险基金收支的预算、决算，由市失业保险经办机构编制，
制定编制主体
-/
def check_e06597f54209_15 : Rule := ⟨"失业保险基金收支的预算、决算，", "市失业保险经办机构", .prepare, "编制", false, false⟩
theorem rule_e06597f54209_15 (e : Evidence) :
    review check_e06597f54209_15 e = .missing ↔ gap check_e06597f54209_15 e :=
  gap_iff check_e06597f54209_15 e
example : tests check_e06597f54209_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第十五条（节选）　市人民代表大会代表的具体名额由全国人民代表大会常务委员会确定；
决定审批主体
-/
def check_2a1150c521ab_15 : Rule := ⟨"市人民代表大会代表的具体名额", "全国人民代表大会常务委员会", .decide, "确定", false, false⟩
theorem rule_2a1150c521ab_15 (e : Evidence) :
    review check_2a1150c521ab_15 e = .missing ↔ gap check_2a1150c521ab_15 e :=
  gap_iff check_2a1150c521ab_15 e
example : tests check_2a1150c521ab_15 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十九条（节选）　各选区在选举日内的投票选举时间，由选举委员会确定。
决定审批主体
-/
def check_2a1150c521ab_39 : Rule := ⟨"各选区在选举日内的投票选举时间，", "选举委员会", .decide, "确定", false, false⟩
theorem rule_2a1150c521ab_39 (e : Evidence) :
    review check_2a1150c521ab_39 e = .missing ↔ gap check_2a1150c521ab_39 e :=
  gap_iff check_2a1150c521ab_39 e
example : tests check_2a1150c521ab_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第五十二条（节选）　以返还财产方式承担赔偿责任的，财产尚未上缴财政的，由赔偿义务机关负责返还；
办理管理主体
-/
def check_c9128369c006_52 : Rule := ⟨"以返还财产方式承担赔偿责任的，财产尚未上缴财政的，", "赔偿义务机关", .administer, "负责返还", false, false⟩
theorem rule_c9128369c006_52 (e : Evidence) :
    review check_c9128369c006_52 e = .missing ↔ gap check_c9128369c006_52 e :=
  gap_iff check_c9128369c006_52 e
example : tests check_c9128369c006_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874543f323e
原文节选
第三条（节选）　归侨、侨眷的身份由县级以上人民政府侨务部门依法确认。
决定审批主体
-/
def check_9c2f813d52fd_3 : Rule := ⟨"归侨、侨眷的身份", "县级以上人民政府侨务部门", .decide, "确认", true, false⟩
theorem rule_9c2f813d52fd_3 (e : Evidence) :
    review check_9c2f813d52fd_3 e = .missing ↔ gap check_9c2f813d52fd_3 e :=
  gap_iff check_9c2f813d52fd_3 e
example : tests check_9c2f813d52fd_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第九条（节选）　三峡工程重庆库区搬迁后的不可移动文物，需重新确定文物保护单位级别的，应根据其原保护单位级别由市或区县（自治县）文物行政部门报同级人民政府核定公布；
决定审批主体
-/
def check_03ddb6e88d9a_9 : Rule := ⟨"三峡工程重庆库区搬迁后的不可移动文物，需重新确定文物保护单位级别的，应根据其原保护单位级别", "市或区县（自治县）文物行政部门报同级人民政府", .decide, "核定公布", false, false⟩
theorem rule_03ddb6e88d9a_9 (e : Evidence) :
    review check_03ddb6e88d9a_9 e = .missing ↔ gap check_03ddb6e88d9a_9 e :=
  gap_iff check_03ddb6e88d9a_9 e
example : tests check_03ddb6e88d9a_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc289d224ea
原文节选
第十条（节选）　尚未核定公布为文物保护单位的不可移动文物，由区县（自治县）文物行政部门组织调查，
组织实施主体
-/
def check_03ddb6e88d9a_10 : Rule := ⟨"尚未核定公布为文物保护单位的不可移动文物，", "区县（自治县）文物行政部门", .organize, "组织调查", false, false⟩
theorem rule_03ddb6e88d9a_10 (e : Evidence) :
    review check_03ddb6e88d9a_10 e = .missing ↔ gap check_03ddb6e88d9a_10 e :=
  gap_iff check_03ddb6e88d9a_10 e
example : tests check_03ddb6e88d9a_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
原文节选
第四十六条（节选）　本办法规定的母婴保健服务项目的收费标准，由重庆市人民政府制定。
制定编制主体
-/
def check_e957d3c4857e_46 : Rule := ⟨"本办法规定的母婴保健服务项目的收费标准，", "重庆市人民政府", .prepare, "制定", false, false⟩
theorem rule_e957d3c4857e_46 (e : Evidence) :
    review check_e957d3c4857e_46 e = .missing ↔ gap check_e957d3c4857e_46 e :=
  gap_iff check_e957d3c4857e_46 e
example : tests check_e957d3c4857e_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第二十条（节选）　江河、湖泊等水域的渔业，按照行政区划由区县（自治县）人民政府渔业行政主管部门监督管理；
办理管理主体
-/
def check_d8770e9b5b00_20 : Rule := ⟨"江河、湖泊等水域的渔业，按照行政区划", "区县（自治县）人民政府渔业行政主管部门", .administer, "监督管理", false, false⟩
theorem rule_d8770e9b5b00_20 (e : Evidence) :
    review check_d8770e9b5b00_20 e = .missing ↔ gap check_d8770e9b5b00_20 e :=
  gap_iff check_d8770e9b5b00_20 e
example : tests check_d8770e9b5b00_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019048a36de75b73
原文节选
第四十一条（节选）　本办法规定的行政处罚，由市和区县（自治县）渔业行政主管部门或其所属的渔政渔港监督管理机构决定。
决定审批主体
-/
def check_d8770e9b5b00_41 : Rule := ⟨"本办法规定的行政处罚，", "市和区县（自治县）渔业行政主管部门或其所属的渔政渔港监督管理机构", .decide, "决定", false, false⟩
theorem rule_d8770e9b5b00_41 (e : Evidence) :
    review check_d8770e9b5b00_41 e = .missing ↔ gap check_d8770e9b5b00_41 e :=
  gap_iff check_d8770e9b5b00_41 e
example : tests check_d8770e9b5b00_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第八条（节选）　农村移民外迁安置由区县（自治县）人民政府组织，
组织实施主体
-/
def check_540e00300e52_8 : Rule := ⟨"农村移民外迁安置", "区县（自治县）人民政府", .organize, "组织", false, false⟩
theorem rule_540e00300e52_8 (e : Evidence) :
    review check_540e00300e52_8 e = .missing ↔ gap check_540e00300e52_8 e :=
  gap_iff check_540e00300e52_8 e
example : tests check_540e00300e52_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第十七条（节选）　学校及医疗网点增容费由安置地乡（镇）人民政府或街道办事处统筹使用。
组织实施主体
-/
def check_540e00300e52_17 : Rule := ⟨"学校及医疗网点增容费", "安置地乡（镇）人民政府或街道办事处", .organize, "统筹使用", false, false⟩
theorem rule_540e00300e52_17 (e : Evidence) :
    review check_540e00300e52_17 e = .missing ↔ gap check_540e00300e52_17 e :=
  gap_iff check_540e00300e52_17 e
example : tests check_540e00300e52_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市实施《长江三峡工程建设移民条例》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862b44821be
原文节选
第四十八条（节选）　区县（自治县）和乡（镇）人民政府，设有移民行政部门或移民工作机构的，移民资金由移民行政部门或移民工作机构管理，
办理管理主体
-/
def check_540e00300e52_48 : Rule := ⟨"区县（自治县）和乡（镇）人民政府，设有移民行政部门或移民工作机构的，移民资金", "移民行政部门或移民工作机构", .administer, "管理", false, false⟩
theorem rule_540e00300e52_48 (e : Evidence) :
    review check_540e00300e52_48 e = .missing ↔ gap check_540e00300e52_48 e :=
  gap_iff check_540e00300e52_48 e
example : tests check_540e00300e52_48 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第四条（节选）　宣誓仪式由市人民代表大会会议主席团组织。
组织实施主体
-/
def check_72b4d846507d_4 : Rule := ⟨"宣誓仪式", "市人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_72b4d846507d_4 (e : Evidence) :
    review check_72b4d846507d_4 e = .missing ↔ gap check_72b4d846507d_4 e :=
  gap_iff check_72b4d846507d_4 e
example : tests check_72b4d846507d_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第五条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_72b4d846507d_5 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_72b4d846507d_5 (e : Evidence) :
    review check_72b4d846507d_5 e = .missing ↔ gap check_72b4d846507d_5 e :=
  gap_iff check_72b4d846507d_5 e
example : tests check_72b4d846507d_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第六条（节选）　宣誓仪式由市人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_72b4d846507d_6 : Rule := ⟨"宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_72b4d846507d_6 (e : Evidence) :
    review check_72b4d846507d_6 e = .missing ↔ gap check_72b4d846507d_6 e :=
  gap_iff check_72b4d846507d_6 e
example : tests check_72b4d846507d_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第七条（节选）　当场接受市人民代表大会常务委员会颁发任命书的人员，宣誓仪式由市人民代表大会常务委员会主任会议组织；
组织实施主体
-/
def check_72b4d846507d_7 : Rule := ⟨"当场接受市人民代表大会常务委员会颁发任命书的人员，宣誓仪式", "市人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_72b4d846507d_7 (e : Evidence) :
    review check_72b4d846507d_7 e = .missing ↔ gap check_72b4d846507d_7 e :=
  gap_iff check_72b4d846507d_7 e
example : tests check_72b4d846507d_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市宪法宣誓实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf7016699f10ca7064e
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_72b4d846507d_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_72b4d846507d_8 (e : Evidence) :
    review check_72b4d846507d_8 e = .missing ↔ gap check_72b4d846507d_8 e :=
  gap_iff check_72b4d846507d_8 e
example : tests check_72b4d846507d_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第九条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_2d3be3925d68_9 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_2d3be3925d68_9 (e : Evidence) :
    review check_2d3be3925d68_9 e = .missing ↔ gap check_2d3be3925d68_9 e :=
  gap_iff check_2d3be3925d68_9 e
example : tests check_2d3be3925d68_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第十一条（节选）　人行天桥、人行地下通道等市政设施由市政设施管理单位负责；
办理管理主体
-/
def check_2d3be3925d68_11 : Rule := ⟨"人行天桥、人行地下通道等市政设施", "市政设施管理单位", .administer, "负责", false, false⟩
theorem rule_2d3be3925d68_11 (e : Evidence) :
    review check_2d3be3925d68_11 e = .missing ↔ gap check_2d3be3925d68_11 e :=
  gap_iff check_2d3be3925d68_11 e
example : tests check_2d3be3925d68_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第六十四条（节选）　建设所需经费纳入建设工程概算，由建设单位负责。
办理管理主体
-/
def check_2d3be3925d68_64 : Rule := ⟨"建设所需经费纳入建设工程概算，", "建设单位", .administer, "负责", false, false⟩
theorem rule_2d3be3925d68_64 (e : Evidence) :
    review check_2d3be3925d68_64 e = .missing ↔ gap check_2d3be3925d68_64 e :=
  gap_iff check_2d3be3925d68_64 e
example : tests check_2d3be3925d68_64 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第十四条（节选）　社会单位投资建设的市政设施由建设单位负责移交前的养护维修。
办理管理主体
-/
def check_c13323a40263_14 : Rule := ⟨"社会单位投资建设的市政设施", "建设单位", .administer, "负责移交前的养护维修", false, false⟩
theorem rule_c13323a40263_14 (e : Evidence) :
    review check_c13323a40263_14 e = .missing ↔ gap check_c13323a40263_14 e :=
  gap_iff check_c13323a40263_14 e
example : tests check_c13323a40263_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第三十条（节选）　城市快速路的具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_c13323a40263_30 : Rule := ⟨"城市快速路的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c13323a40263_30 (e : Evidence) :
    review check_c13323a40263_30 e = .missing ↔ gap check_c13323a40263_30 e :=
  gap_iff check_c13323a40263_30 e
example : tests check_c13323a40263_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第四十八条（节选）　污水集中处理设施运营实行特许经营制度，具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_c13323a40263_48 : Rule := ⟨"污水集中处理设施运营实行特许经营制度，具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_c13323a40263_48 (e : Evidence) :
    review check_c13323a40263_48 e = .missing ↔ gap check_c13323a40263_48 e :=
  gap_iff check_c13323a40263_48 e
example : tests check_c13323a40263_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd22da1452bc
原文节选
第五十三条（节选）　联系方式由城市管理主管部门公告。
公告发布主体
-/
def check_c13323a40263_53 : Rule := ⟨"联系方式", "城市管理主管部门", .publish, "公告", false, false⟩
theorem rule_c13323a40263_53 (e : Evidence) :
    review check_c13323a40263_53 e = .missing ↔ gap check_c13323a40263_53 e :=
  gap_iff check_c13323a40263_53 e
example : tests check_c13323a40263_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199cd2195d04d61
原文节选
第五十八条（节选）　建筑工程在规定的保修期内，维修由建筑企业负责，
办理管理主体
-/
def check_9502480e74c6_58 : Rule := ⟨"建筑工程在规定的保修期内，维修", "建筑企业", .administer, "负责", false, false⟩
theorem rule_9502480e74c6_58 (e : Evidence) :
    review check_9502480e74c6_58 e = .missing ↔ gap check_9502480e74c6_58 e :=
  gap_iff check_9502480e74c6_58 e
example : tests check_9502480e74c6_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5ef9660565
原文节选
第四十五条（节选）　降低资质等级、吊销资质、资格证书的处罚，由发证部门决定；
决定审批主体
-/
def check_5bd4a108cdc1_45 : Rule := ⟨"降低资质等级、吊销资质、资格证书的处罚，", "发证部门", .decide, "决定", false, false⟩
theorem rule_5bd4a108cdc1_45 (e : Evidence) :
    review check_5bd4a108cdc1_45 e = .missing ↔ gap check_5bd4a108cdc1_45 e :=
  gap_iff check_5bd4a108cdc1_45 e
example : tests check_5bd4a108cdc1_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第二十四条（节选）　其他可能产生不良影响的户外广告的具体范围，由市市场监督管理部门另行规定并公布。
制定编制主体
-/
def check_48c03fe9e630_24 : Rule := ⟨"其他可能产生不良影响的户外广告的具体范围，", "市市场监督管理部门", .prepare, "规定并公布", false, true⟩
theorem rule_48c03fe9e630_24 (e : Evidence) :
    review check_48c03fe9e630_24 e = .missing ↔ gap check_48c03fe9e630_24 e :=
  gap_iff check_48c03fe9e630_24 e
example : tests check_48c03fe9e630_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十六条（节选）　乡镇、村户外广告设置的管理办法，由区县（自治县）人民政府制定。
制定编制主体
-/
def check_48c03fe9e630_36 : Rule := ⟨"乡镇、村户外广告设置的管理办法，", "区县（自治县）人民政府", .prepare, "制定", false, false⟩
theorem rule_48c03fe9e630_36 (e : Evidence) :
    review check_48c03fe9e630_36 e = .missing ↔ gap check_48c03fe9e630_36 e :=
  gap_iff check_48c03fe9e630_36 e
example : tests check_48c03fe9e630_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十七条（节选）　招牌标识管理办法，由市人民政府制定。
制定编制主体
-/
def check_48c03fe9e630_37 : Rule := ⟨"招牌标识管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_48c03fe9e630_37 (e : Evidence) :
    review check_48c03fe9e630_37 e = .missing ↔ gap check_48c03fe9e630_37 e :=
  gap_iff check_48c03fe9e630_37 e
example : tests check_48c03fe9e630_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第六十二条（节选）　市级审批、核准的以及上报国家审批、核准的项目，其招标投标活动由市发展改革部门实施监督。
组织实施主体
-/
def check_52e643524797_62 : Rule := ⟨"市级审批、核准的以及上报国家审批、核准的项目，其招标投标活动", "市发展改革部门", .organize, "实施监督", false, false⟩
theorem rule_52e643524797_62 (e : Evidence) :
    review check_52e643524797_62 e = .missing ↔ gap check_52e643524797_62 e :=
  gap_iff check_52e643524797_62 e
example : tests check_52e643524797_62 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fcba1503a
原文节选
第十六条（节选）　教育督导机构根据基础教育、高等教育和职业教育等各类教育的特点实施分类督导，具体办法由市人民政府教育督导机构制定。
制定编制主体
-/
def check_c2f43f6bf354_16 : Rule := ⟨"教育督导机构根据基础教育、高等教育和职业教育等各类教育的特点实施分类督导，具体办法", "市人民政府教育督导机构", .prepare, "制定", false, false⟩
theorem rule_c2f43f6bf354_16 (e : Evidence) :
    review check_c2f43f6bf354_16 e = .missing ↔ gap check_c2f43f6bf354_16 e :=
  gap_iff check_c2f43f6bf354_16 e
example : tests check_c2f43f6bf354_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
原文节选
第二十七条（节选）　具体工作由市、区县（自治县）精神文明建设委员会办事机构组织实施。
组织实施主体
-/
def check_5d1e7e210deb_27 : Rule := ⟨"具体工作", "市、区县（自治县）精神文明建设委员会办事机构", .organize, "组织实施", false, false⟩
theorem rule_5d1e7e210deb_27 (e : Evidence) :
    review check_5d1e7e210deb_27 e = .missing ↔ gap check_5d1e7e210deb_27 e :=
  gap_iff check_5d1e7e210deb_27 e
example : tests check_5d1e7e210deb_27 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第四十七条（节选）　市政消火栓由供水单位负责维护保养，
办理管理主体
-/
def check_c4c5ea623b58_47 : Rule := ⟨"市政消火栓", "供水单位", .administer, "负责维护保养", false, false⟩
theorem rule_c4c5ea623b58_47 (e : Evidence) :
    review check_c4c5ea623b58_47 e = .missing ↔ gap check_c4c5ea623b58_47 e :=
  gap_iff check_c4c5ea623b58_47 e
example : tests check_c4c5ea623b58_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f44bb2d6b
原文节选
第十二条（节选）　乡规划由乡人民政府组织编制，
组织实施主体
-/
def check_1130839cb8ba_12 : Rule := ⟨"乡规划", "乡人民政府", .organize, "组织编制", false, false⟩
theorem rule_1130839cb8ba_12 (e : Evidence) :
    review check_1130839cb8ba_12 e = .missing ↔ gap check_1130839cb8ba_12 e :=
  gap_iff check_1130839cb8ba_12 e
example : tests check_1130839cb8ba_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05acd887412ae
原文节选
第二十二条（节选）　森林经营单位在所经营的范围内修筑直接为林业生产服务的工程设施，需要征用国有林地的，由市人民政府林业主管部门批准；
决定审批主体
-/
def check_2e959ad86fb5_22 : Rule := ⟨"森林经营单位在所经营的范围内修筑直接为林业生产服务的工程设施，需要征用国有林地的，", "市人民政府林业主管部门", .decide, "批准", false, false⟩
theorem rule_2e959ad86fb5_22 (e : Evidence) :
    review check_2e959ad86fb5_22 e = .missing ↔ gap check_2e959ad86fb5_22 e :=
  gap_iff check_2e959ad86fb5_22 e
example : tests check_2e959ad86fb5_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d65dcda05a4
原文节选
第十八条（节选）　本市行政区域殡葬设施的数量、布局规划，由市民政部门提出方案，
制定编制主体
-/
def check_30103694f75a_18 : Rule := ⟨"本市行政区域殡葬设施的数量、布局规划，", "市民政部门", .prepare, "提出方案", false, false⟩
theorem rule_30103694f75a_18 (e : Evidence) :
    review check_30103694f75a_18 e = .missing ↔ gap check_30103694f75a_18 e :=
  gap_iff check_30103694f75a_18 e
example : tests check_30103694f75a_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb76ff3b109a
原文节选
第七条（节选）　因重点工程建设、城镇建设等确需迁移的，须经市以上气象主管部门批准，所需费用按重置价格由建设单位承担；
办理管理主体
-/
def check_bedca01ab4e9_7 : Rule := ⟨"因重点工程建设、城镇建设等确需迁移的，须经市以上气象主管部门批准，所需费用按重置价格", "建设单位", .administer, "承担", false, false⟩
theorem rule_bedca01ab4e9_7 (e : Evidence) :
    review check_bedca01ab4e9_7 e = .missing ↔ gap check_bedca01ab4e9_7 e :=
  gap_iff check_bedca01ab4e9_7 e
example : tests check_bedca01ab4e9_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bf199428d
原文节选
第二十四条（节选）　具体项目范围和管理办法，由市人民政府确定。
决定审批主体
-/
def check_655ed2704514_24 : Rule := ⟨"具体项目范围和管理办法，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_655ed2704514_24 (e : Evidence) :
    review check_655ed2704514_24 e = .missing ↔ gap check_655ed2704514_24 e :=
  gap_iff check_655ed2704514_24 e
example : tests check_655ed2704514_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3f0b670056
原文节选
第十一条（节选）　国家重要水文测站的设立和调整，由市水行政主管部门报国务院水行政主管部门直属水文机构批准；
决定审批主体
-/
def check_0a720ed8e961_11 : Rule := ⟨"国家重要水文测站的设立和调整，", "市水行政主管部门报国务院水行政主管部门直属水文机构", .decide, "批准", false, false⟩
theorem rule_0a720ed8e961_11 (e : Evidence) :
    review check_0a720ed8e961_11 e = .missing ↔ gap check_0a720ed8e961_11 e :=
  gap_iff check_0a720ed8e961_11 e
example : tests check_0a720ed8e961_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十一条（节选）　其他次级河流适用的水生态环境功能类别，由区县（自治县）生态环境主管部门提出方案，
制定编制主体
-/
def check_a2ce1adef102_11 : Rule := ⟨"其他次级河流适用的水生态环境功能类别，", "区县（自治县）生态环境主管部门", .prepare, "提出方案", false, false⟩
theorem rule_a2ce1adef102_11 (e : Evidence) :
    review check_a2ce1adef102_11 e = .missing ↔ gap check_a2ce1adef102_11 e :=
  gap_iff check_a2ce1adef102_11 e
example : tests check_a2ce1adef102_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187976d360f1b78
原文节选
第三十条（节选）　水资源费的征收、管理和使用办法，由市人民政府规定。
制定编制主体
-/
def check_53a67d8c3adb_30 : Rule := ⟨"水资源费的征收、管理和使用办法，", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_53a67d8c3adb_30 (e : Evidence) :
    review check_53a67d8c3adb_30 e = .missing ↔ gap check_53a67d8c3adb_30 e :=
  gap_iff check_53a67d8c3adb_30 e
example : tests check_53a67d8c3adb_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三十条（节选）　河道砂石资源出让收益的征收、使用管理办法由市人民政府制定。
制定编制主体
-/
def check_d67616795869_30 : Rule := ⟨"河道砂石资源出让收益的征收、使用管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d67616795869_30 (e : Evidence) :
    review check_d67616795869_30 e = .missing ↔ gap check_d67616795869_30 e :=
  gap_iff check_d67616795869_30 e
example : tests check_d67616795869_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d635b7c0681
原文节选
第三十四条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_d67616795869_34 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d67616795869_34 (e : Evidence) :
    review check_d67616795869_34 e = .missing ↔ gap check_d67616795869_34 e :=
  gap_iff check_d67616795869_34 e
example : tests check_d67616795869_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee5031602480
原文节选
第十一条（节选）　所需迁建、恢复费用由工程建设单位承担。
办理管理主体
-/
def check_df27ece25c7e_11 : Rule := ⟨"所需迁建、恢复费用", "工程建设单位", .administer, "承担", false, false⟩
theorem rule_df27ece25c7e_11 (e : Evidence) :
    review check_df27ece25c7e_11 e = .missing ↔ gap check_df27ece25c7e_11 e :=
  gap_iff check_df27ece25c7e_11 e
example : tests check_df27ece25c7e_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第六十条（节选）　火灾事故调查处理的具体办法，由市人民政府制定。
制定编制主体
-/
def check_e044c29a15fc_60 : Rule := ⟨"火灾事故调查处理的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e044c29a15fc_60 (e : Evidence) :
    review check_e044c29a15fc_60 e = .missing ↔ gap check_e044c29a15fc_60 e :=
  gap_iff check_e044c29a15fc_60 e
example : tests check_e044c29a15fc_60 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第七条（节选）　枢纽港区的港区控制性详细规划由市交通主管部门组织编制，
组织实施主体
-/
def check_cc0e1a55e400_7 : Rule := ⟨"枢纽港区的港区控制性详细规划", "市交通主管部门", .organize, "组织编制", false, false⟩
theorem rule_cc0e1a55e400_7 (e : Evidence) :
    review check_cc0e1a55e400_7 e = .missing ↔ gap check_cc0e1a55e400_7 e :=
  gap_iff check_cc0e1a55e400_7 e
example : tests check_cc0e1a55e400_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十一条（节选）　区县（自治县）批准的建设项目，由区县（自治县）交通主管部门组织有关部门验收。
组织实施主体
-/
def check_cc0e1a55e400_11 : Rule := ⟨"区县（自治县）批准的建设项目，", "区县（自治县）交通主管部门", .organize, "组织有关部门验收", false, false⟩
theorem rule_cc0e1a55e400_11 (e : Evidence) :
    review check_cc0e1a55e400_11 e = .missing ↔ gap check_cc0e1a55e400_11 e :=
  gap_iff check_cc0e1a55e400_11 e
example : tests check_cc0e1a55e400_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十七条（节选）　市、区县（自治县）港航管理机构对港口经营的许可权限，由市交通主管部门规定。
制定编制主体
-/
def check_cc0e1a55e400_17 : Rule := ⟨"市、区县（自治县）港航管理机构对港口经营的许可权限，", "市交通主管部门", .prepare, "规定", false, false⟩
theorem rule_cc0e1a55e400_17 (e : Evidence) :
    review check_cc0e1a55e400_17 e = .missing ↔ gap check_cc0e1a55e400_17 e :=
  gap_iff check_cc0e1a55e400_17 e
example : tests check_cc0e1a55e400_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第十八条（节选）　技术检测评估的具体办法，由市交通主管部门另行制定。
制定编制主体
-/
def check_cc0e1a55e400_18 : Rule := ⟨"技术检测评估的具体办法，", "市交通主管部门", .prepare, "制定", false, true⟩
theorem rule_cc0e1a55e400_18 (e : Evidence) :
    review check_cc0e1a55e400_18 e = .missing ↔ gap check_cc0e1a55e400_18 e :=
  gap_iff check_cc0e1a55e400_18 e
example : tests check_cc0e1a55e400_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第三十二条（节选）　携带犬、猫等宠物乘坐公共交通工具的，由交通行政部门责令改正，
责令改正主体
-/
def check_bd80839530a4_32 : Rule := ⟨"携带犬、猫等宠物乘坐公共交通工具的，", "交通行政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_bd80839530a4_32 (e : Evidence) :
    review check_bd80839530a4_32 e = .missing ↔ gap check_bd80839530a4_32 e :=
  gap_iff check_bd80839530a4_32 e
example : tests check_bd80839530a4_32 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第八十条（节选）　专业经营设施设备尚在质量保修期内的，其整改费用由建设单位承担。
办理管理主体
-/
def check_53b44a05d5c7_80 : Rule := ⟨"专业经营设施设备尚在质量保修期内的，其整改费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_53b44a05d5c7_80 (e : Evidence) :
    review check_53b44a05d5c7_80 e = .missing ↔ gap check_53b44a05d5c7_80 e :=
  gap_iff check_53b44a05d5c7_80 e
example : tests check_53b44a05d5c7_80 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第九十一条（节选）　物业专项维修资金的交存、使用、管理的具体办法，由市人民政府制定。
制定编制主体
-/
def check_53b44a05d5c7_91 : Rule := ⟨"物业专项维修资金的交存、使用、管理的具体办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_53b44a05d5c7_91 (e : Evidence) :
    review check_53b44a05d5c7_91 e = .missing ↔ gap check_53b44a05d5c7_91 e :=
  gap_iff check_53b44a05d5c7_91 e
example : tests check_53b44a05d5c7_91 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c8b1442fd
原文节选
第八条（节选）　本市对获得国家无偿献血表彰奖励的献血者给予特别激励，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_fb96d22bf72a_8 : Rule := ⟨"本市对获得国家无偿献血表彰奖励的献血者给予特别激励，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_fb96d22bf72a_8 (e : Evidence) :
    review check_fb96d22bf72a_8 e = .missing ↔ gap check_fb96d22bf72a_8 e :=
  gap_iff check_fb96d22bf72a_8 e
example : tests check_fb96d22bf72a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac7e19e123d
原文节选
第二十九条（节选）　排污权有偿使用和交易的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_35b3ceb95a12_29 : Rule := ⟨"排污权有偿使用和交易的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_35b3ceb95a12_29 (e : Evidence) :
    review check_35b3ceb95a12_29 e = .missing ↔ gap check_35b3ceb95a12_29 e :=
  gap_iff check_35b3ceb95a12_29 e
example : tests check_35b3ceb95a12_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第二十七条（节选）　跨行政区域的，由共同的上一级城市管理主管部门确定并向责任区域公示。
决定审批主体
-/
def check_087a2ec4ec71_27 : Rule := ⟨"跨行政区域的，", "共同的上一级城市管理主管部门", .decide, "确定并向责任区域公示", false, false⟩
theorem rule_087a2ec4ec71_27 (e : Evidence) :
    review check_087a2ec4ec71_27 e = .missing ↔ gap check_087a2ec4ec71_27 e :=
  gap_iff check_087a2ec4ec71_27 e
example : tests check_087a2ec4ec71_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172c116454706c3
原文节选
第五十三条（节选）　协商不成的，由市规划自然资源主管部门裁决。
决定审批主体
-/
def check_6a8481b08d26_53 : Rule := ⟨"协商不成的，", "市规划自然资源主管部门", .decide, "裁决", false, false⟩
theorem rule_6a8481b08d26_53 (e : Evidence) :
    review check_6a8481b08d26_53 e = .missing ↔ gap check_6a8481b08d26_53 e :=
  gap_iff check_6a8481b08d26_53 e
example : tests check_6a8481b08d26_53 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第二十九条（节选）　市场信用报告由市场信用服务机构提供，
办理管理主体
-/
def check_380fb232551f_29 : Rule := ⟨"市场信用报告", "市场信用服务机构", .administer, "提供", false, false⟩
theorem rule_380fb232551f_29 (e : Evidence) :
    review check_380fb232551f_29 e = .missing ↔ gap check_380fb232551f_29 e :=
  gap_iff check_380fb232551f_29 e
example : tests check_380fb232551f_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第十三条（节选）　对企业进行不定期产品质量监督抽查，由县级以上产品质量监督部门根据市产品质量监督部门的统一安排组织实施。
组织实施主体
-/
def check_e2af3ded93f5_13 : Rule := ⟨"对企业进行不定期产品质量监督抽查，", "县级以上产品质量监督部门根据市产品质量监督部门的统一安排组织", .organize, "实施", false, false⟩
theorem rule_e2af3ded93f5_13 (e : Evidence) :
    review check_e2af3ded93f5_13 e = .missing ↔ gap check_e2af3ded93f5_13 e :=
  gap_iff check_e2af3ded93f5_13 e
example : tests check_e2af3ded93f5_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市禁止非法增加企业负担条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871505d2f65
原文节选
第二十六条（节选）　对重大复杂的投诉、举报案件，由企业负担监督机构组织有关行政机关共同调查处理。
组织实施主体
-/
def check_e2af3ded93f5_26 : Rule := ⟨"对重大复杂的投诉、举报案件，", "企业负担监督机构", .organize, "组织有关行政机关共同调查处理", false, false⟩
theorem rule_e2af3ded93f5_26 (e : Evidence) :
    review check_e2af3ded93f5_26 e = .missing ↔ gap check_e2af3ded93f5_26 e :=
  gap_iff check_e2af3ded93f5_26 e
example : tests check_e2af3ded93f5_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十五条（节选）　城市规划区（不含林业用地）的绿化和管理，由园林主管部门负责。
办理管理主体
-/
def check_6a51f6bb66ea_15 : Rule := ⟨"城市规划区（不含林业用地）的绿化和管理，", "园林主管部门", .administer, "负责", false, false⟩
theorem rule_6a51f6bb66ea_15 (e : Evidence) :
    review check_6a51f6bb66ea_15 e = .missing ↔ gap check_6a51f6bb66ea_15 e :=
  gap_iff check_6a51f6bb66ea_15 e
example : tests check_6a51f6bb66ea_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第十六条（节选）　铁路沿线两侧的绿化，由铁道部门负责。
办理管理主体
-/
def check_6a51f6bb66ea_16 : Rule := ⟨"铁路沿线两侧的绿化，", "铁道部门", .administer, "负责", false, false⟩
theorem rule_6a51f6bb66ea_16 (e : Evidence) :
    review check_6a51f6bb66ea_16 e = .missing ↔ gap check_6a51f6bb66ea_16 e :=
  gap_iff check_6a51f6bb66ea_16 e
example : tests check_6a51f6bb66ea_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第三十一条（节选）　市重点保护的天然原生珍贵树木名录、古树名木的划分标准由市人民政府公布。
公告发布主体
-/
def check_6a51f6bb66ea_31 : Rule := ⟨"市重点保护的天然原生珍贵树木名录、古树名木的划分标准", "市人民政府", .publish, "公布", false, false⟩
theorem rule_6a51f6bb66ea_31 (e : Evidence) :
    review check_6a51f6bb66ea_31 e = .missing ↔ gap check_6a51f6bb66ea_31 e :=
  gap_iff check_6a51f6bb66ea_31 e
example : tests check_6a51f6bb66ea_31 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十二条（节选）　减免基本殡葬服务费的具体办法由市民政部门、市财政部门制定。
制定编制主体
-/
def check_829fc067c267_32 : Rule := ⟨"减免基本殡葬服务费的具体办法", "市民政部门、市财政部门", .prepare, "制定", false, false⟩
theorem rule_829fc067c267_32 (e : Evidence) :
    review check_829fc067c267_32 e = .missing ↔ gap check_829fc067c267_32 e :=
  gap_iff check_829fc067c267_32 e
example : tests check_829fc067c267_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十四条（节选）　其他区县（自治县）的养老服务设施布局专业规划由当地区县（自治县）人民政府负责编制并组织实施。
办理管理主体
-/
def check_829fc067c267_34 : Rule := ⟨"其他区县（自治县）的养老服务设施布局专业规划", "当地区县（自治县）人民政府", .administer, "负责编制并组织实施", false, false⟩
theorem rule_829fc067c267_34 (e : Evidence) :
    review check_829fc067c267_34 e = .missing ↔ gap check_829fc067c267_34 e :=
  gap_iff check_829fc067c267_34 e
example : tests check_829fc067c267_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第八条（节选）　航道现状技术等级的认定由市航道机构提出方案，
制定编制主体
-/
def check_01b1d183b832_8 : Rule := ⟨"航道现状技术等级的认定", "市航道机构", .prepare, "提出方案", false, false⟩
theorem rule_01b1d183b832_8 (e : Evidence) :
    review check_01b1d183b832_8 e = .missing ↔ gap check_01b1d183b832_8 e :=
  gap_iff check_01b1d183b832_8 e
example : tests check_01b1d183b832_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第七条（节选）　资金的使用由同级财政部门统筹安排并监督。
组织实施主体
-/
def check_c7cd60342733_7 : Rule := ⟨"资金的使用", "同级财政部门", .organize, "统筹安排并监督", false, false⟩
theorem rule_c7cd60342733_7 (e : Evidence) :
    review check_c7cd60342733_7 e = .missing ↔ gap check_c7cd60342733_7 e :=
  gap_iff check_c7cd60342733_7 e
example : tests check_c7cd60342733_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第十条（节选）　在全市范围内实施的行政事业性收费，由有关主管部门向市财政部门和市价格主管部门提出书面申请；
制定编制主体
-/
def check_c7cd60342733_10 : Rule := ⟨"在全市范围内实施的行政事业性收费，", "有关主管部门向市财政部门和市价格主管部门", .prepare, "提出书面申请", false, false⟩
theorem rule_c7cd60342733_10 (e : Evidence) :
    review check_c7cd60342733_10 e = .missing ↔ gap check_c7cd60342733_10 e :=
  gap_iff check_c7cd60342733_10 e
example : tests check_c7cd60342733_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178e92a539f2f61
原文节选
第二十五条（节选）　见义勇为基金使用的具体办法，由市、区县（自治县）见义勇为基金管理机构制定。
制定编制主体
-/
def check_96d0ed89e8f3_25 : Rule := ⟨"见义勇为基金使用的具体办法，", "市、区县（自治县）见义勇为基金管理机构", .prepare, "制定", false, false⟩
theorem rule_96d0ed89e8f3_25 (e : Evidence) :
    review check_96d0ed89e8f3_25 e = .missing ↔ gap check_96d0ed89e8f3_25 e :=
  gap_iff check_96d0ed89e8f3_25 e
example : tests check_96d0ed89e8f3_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第三十七条（节选）　轨道交通票价实行政府定价，由市发展改革部门依法制定，
制定编制主体
-/
def check_ffbbccced29c_37 : Rule := ⟨"轨道交通票价实行政府定价，", "市发展改革部门", .prepare, "制定", true, false⟩
theorem rule_ffbbccced29c_37 (e : Evidence) :
    review check_ffbbccced29c_37 e = .missing ↔ gap check_ffbbccced29c_37 e :=
  gap_iff check_ffbbccced29c_37 e
example : tests check_ffbbccced29c_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第八条（节选）　市重点保护的野生动物名录，由市人民政府组织科学论证评估，
组织实施主体
-/
def check_697194218e5e_8 : Rule := ⟨"市重点保护的野生动物名录，", "市人民政府", .organize, "组织科学论证评估", false, false⟩
theorem rule_697194218e5e_8 (e : Evidence) :
    review check_697194218e5e_8 e = .missing ↔ gap check_697194218e5e_8 e :=
  gap_iff check_697194218e5e_8 e
example : tests check_697194218e5e_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b498afd561f02
原文节选
第二十三条（节选）　列入财政预算的资金，由审计部门负责检查监督。
办理管理主体
-/
def check_57f5748c07d4_23 : Rule := ⟨"列入财政预算的资金，", "审计部门", .administer, "负责检查监督", false, false⟩
theorem rule_57f5748c07d4_23 (e : Evidence) :
    review check_57f5748c07d4_23 e = .missing ↔ gap check_57f5748c07d4_23 e :=
  gap_iff check_57f5748c07d4_23 e
example : tests check_57f5748c07d4_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第六条（节选）　抗震救灾指挥部的日常工作由地震工作主管部门承担。
办理管理主体
-/
def check_552d0ab6a9d8_6 : Rule := ⟨"抗震救灾指挥部的日常工作", "地震工作主管部门", .administer, "承担", false, false⟩
theorem rule_552d0ab6a9d8_6 (e : Evidence) :
    review check_552d0ab6a9d8_6 e = .missing ↔ gap check_552d0ab6a9d8_6 e :=
  gap_iff check_552d0ab6a9d8_6 e
example : tests check_552d0ab6a9d8_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128542d7b13b6
原文节选
第十八条（节选）　重大建设工程和可能发生严重次生灾害的建设工程进行地震安全性评价的具体范围由市人民政府另行制定。
制定编制主体
-/
def check_552d0ab6a9d8_18 : Rule := ⟨"重大建设工程和可能发生严重次生灾害的建设工程进行地震安全性评价的具体范围", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_552d0ab6a9d8_18 (e : Evidence) :
    review check_552d0ab6a9d8_18 e = .missing ↔ gap check_552d0ab6a9d8_18 e :=
  gap_iff check_552d0ab6a9d8_18 e
example : tests check_552d0ab6a9d8_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十三条（节选）　职工方协商代表由区域、产业（行业）工会组织职工推选产生，
组织实施主体
-/
def check_eb6d09f35f2d_43 : Rule := ⟨"职工方协商代表", "区域、产业（行业）工会", .organize, "组织职工推选产生", false, false⟩
theorem rule_eb6d09f35f2d_43 (e : Evidence) :
    review check_eb6d09f35f2d_43 e = .missing ↔ gap check_eb6d09f35f2d_43 e :=
  gap_iff check_eb6d09f35f2d_43 e
example : tests check_eb6d09f35f2d_43 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四条（节选）　市、区县（自治县）建立由平安建设统筹协调机构牵头，
组织实施主体
-/
def check_da9d7d22325c_4 : Rule := ⟨"市、区县（自治县）建立", "平安建设统筹协调机构", .organize, "牵头", false, false⟩
theorem rule_da9d7d22325c_4 (e : Evidence) :
    review check_da9d7d22325c_4 e = .missing ↔ gap check_da9d7d22325c_4 e :=
  gap_iff check_da9d7d22325c_4 e
example : tests check_da9d7d22325c_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十二条（节选）　设立风景名胜区，由区县（自治县）人民政府向市人民政府提出申请，
制定编制主体
-/
def check_582f013a7e63_12 : Rule := ⟨"设立风景名胜区，", "区县（自治县）人民政府向市人民政府", .prepare, "提出申请", false, false⟩
theorem rule_582f013a7e63_12 (e : Evidence) :
    review check_582f013a7e63_12 e = .missing ↔ gap check_582f013a7e63_12 e :=
  gap_iff check_582f013a7e63_12 e
example : tests check_582f013a7e63_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十三条（节选）　设立市级风景名胜区，由市人民政府批准公布。
决定审批主体
-/
def check_582f013a7e63_13 : Rule := ⟨"设立市级风景名胜区，", "市人民政府", .decide, "批准公布", false, false⟩
theorem rule_582f013a7e63_13 (e : Evidence) :
    review check_582f013a7e63_13 e = .missing ↔ gap check_582f013a7e63_13 e :=
  gap_iff check_582f013a7e63_13 e
example : tests check_582f013a7e63_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第十七条（节选）　国家级风景名胜区规划由市林业主管部门组织编制。
组织实施主体
-/
def check_582f013a7e63_17 : Rule := ⟨"国家级风景名胜区规划", "市林业主管部门", .organize, "组织编制", false, false⟩
theorem rule_582f013a7e63_17 (e : Evidence) :
    review check_582f013a7e63_17 e = .missing ↔ gap check_582f013a7e63_17 e :=
  gap_iff check_582f013a7e63_17 e
example : tests check_582f013a7e63_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第二十条（节选）　市级风景名胜区详细规划，由市林业主管部门审批。
决定审批主体
-/
def check_582f013a7e63_20 : Rule := ⟨"市级风景名胜区详细规划，", "市林业主管部门", .decide, "审批", false, false⟩
theorem rule_582f013a7e63_20 (e : Evidence) :
    review check_582f013a7e63_20 e = .missing ↔ gap check_582f013a7e63_20 e :=
  gap_iff check_582f013a7e63_20 e
example : tests check_582f013a7e63_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十四条（节选）　已设立的风景名胜区与自然保护区、森林公园、湿地公园、地质公园、水利公园等有重合或交叉，且存在两个以上管理机构的，由市或区县（自治县）人民政府确定一个机构负责统一管理，
决定审批主体
-/
def check_582f013a7e63_34 : Rule := ⟨"已设立的风景名胜区与自然保护区、森林公园、湿地公园、地质公园、水利公园等有重合或交叉，且存在两个以上管理机构的，", "市或区县（自治县）人民政府", .decide, "确定一个机构负责统一管理", false, false⟩
theorem rule_582f013a7e63_34 (e : Evidence) :
    review check_582f013a7e63_34 e = .missing ↔ gap check_582f013a7e63_34 e :=
  gap_iff check_582f013a7e63_34 e
example : tests check_582f013a7e63_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第三十七条（节选）　门票由风景名胜区管理机构负责出售。
办理管理主体
-/
def check_582f013a7e63_37 : Rule := ⟨"门票", "风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_582f013a7e63_37 (e : Evidence) :
    review check_582f013a7e63_37 e = .missing ↔ gap check_582f013a7e63_37 e :=
  gap_iff check_582f013a7e63_37 e
example : tests check_582f013a7e63_37 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

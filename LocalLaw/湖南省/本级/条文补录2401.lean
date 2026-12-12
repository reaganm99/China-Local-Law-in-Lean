import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十二条（节选）　遇有紧急情况，需要在其他水域停泊的，应当向海事管理机构报告。
报告报送要求
-/
def check_2916068213cd_22 : Rule := ⟨"遇有紧急情况，需要在其他水域停泊的，", none, "向海事管理机构", none, .report, "报告", ""⟩
theorem rule_2916068213cd_22 (e : Evidence) :
    review check_2916068213cd_22 e = .missing ↔ gap check_2916068213cd_22 e :=
  gap_iff check_2916068213cd_22 e
example : tests check_2916068213cd_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第十三条（节选）　本行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件的处置情况，乡镇人民政府应当向本级人民代表大会及主席团报告。
报告报送要求
-/
def check_42ec4a660a56_13 : Rule := ⟨"本行政区域关系人民群众切身利益、社会普遍关注的重要工作的推进情况、重大突发事件的处置情况，乡镇人民政府", none, "向本级人民代表大会及主席团", none, .report, "报告", ""⟩
theorem rule_42ec4a660a56_13 (e : Evidence) :
    review check_42ec4a660a56_13 e = .missing ↔ gap check_42ec4a660a56_13 e :=
  gap_iff check_42ec4a660a56_13 e
example : tests check_42ec4a660a56_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01851a52f15c5ce4
原文节选
第三十条（节选）　主席团在乡镇人民代表大会闭会期间的工作，应当向本级人民代表大会报告。
报告报送要求
-/
def check_42ec4a660a56_30 : Rule := ⟨"主席团在乡镇人民代表大会闭会期间的工作，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_42ec4a660a56_30 (e : Evidence) :
    review check_42ec4a660a56_30 e = .missing ↔ gap check_42ec4a660a56_30 e :=
  gap_iff check_42ec4a660a56_30 e
example : tests check_42ec4a660a56_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第二十八条（节选）　乡镇人民政府应当依法向本级人民代表大会报告预算执行和决算情况。
报告报送要求
-/
def check_a3165bd450e6_28 : Rule := ⟨"乡镇人民政府", some "依法", "向本级人民代表大会", none, .report, "报告", "预算执行和决算情况"⟩
theorem rule_a3165bd450e6_28 (e : Evidence) :
    review check_a3165bd450e6_28 e = .missing ↔ gap check_a3165bd450e6_28 e :=
  gap_iff check_a3165bd450e6_28 e
example : tests check_a3165bd450e6_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4bfed8a17f1
原文节选
第十四条（节选）　招聘简章应当载明用人单位基本情况、岗位名称、招用人数、工作内容、工作地点、录用条件、用工类型、劳动报酬、社会保险和福利、劳动保护和职业危害等情况。
登记备案要求
-/
def check_06004adb6b71_14 : Rule := ⟨"招聘简章", none, "", none, .register, "载明", "用人单位基本情况、岗位名称、招用人数、工作内容、工作地点、录用条件、用工类型、劳动报酬、社会保险和福利、劳动保护和职业危害等情况"⟩
theorem rule_06004adb6b71_14 (e : Evidence) :
    review check_06004adb6b71_14 e = .missing ↔ gap check_06004adb6b71_14 e :=
  gap_iff check_06004adb6b71_14 e
example : tests check_06004adb6b71_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十六条（节选）　对代表团提出的建议、批评和意见，应当答复相关市（州）人民代表大会常务委员会，
通知告知要求
-/
def check_78973d791531_16 : Rule := ⟨"对代表团提出的建议、批评和意见，", none, "", none, .notify, "答复", "相关市（州）人民代表大会常务委员会"⟩
theorem rule_78973d791531_16 (e : Evidence) :
    review check_78973d791531_16 e = .missing ↔ gap check_78973d791531_16 e :=
  gap_iff check_78973d791531_16 e
example : tests check_78973d791531_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十九条（节选）　每年九月底以前，办理单位应当向省人民代表大会常务委员会代表工作机构报送本年度代表建议、批评和意见办理工作情况报告。
报告报送要求
-/
def check_78973d791531_19 : Rule := ⟨"每年九月底以前，办理单位", none, "向省人民代表大会常务委员会代表工作机构", none, .report, "报送", "本年度代表建议、批评和意见办理工作情况报告"⟩
theorem rule_78973d791531_19 (e : Evidence) :
    review check_78973d791531_19 e = .missing ↔ gap check_78973d791531_19 e :=
  gap_iff check_78973d791531_19 e
example : tests check_78973d791531_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第七条（节选）　常务委员会认为省高级人民法院院长需要撤换，应当报请全国人民代表大会常务委员会批准。
报告报送要求
-/
def check_6b30b4b9e108_7 : Rule := ⟨"常务委员会认为省高级人民法院院长需要撤换，", none, "", none, .report, "报请", "全国人民代表大会常务委员会批准"⟩
theorem rule_6b30b4b9e108_7 (e : Evidence) :
    review check_6b30b4b9e108_7 e = .missing ↔ gap check_6b30b4b9e108_7 e :=
  gap_iff check_6b30b4b9e108_7 e
example : tests check_6b30b4b9e108_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第二十一条（节选）　常务委员会会议审议通过的代表议案审议结果报告，应当印发下一次代表大会会议。
文件送达要求
-/
def check_af71b7de1f3a_21 : Rule := ⟨"常务委员会会议审议通过的代表议案审议结果报告，", none, "", none, .deliver, "印发", "下一次代表大会会议"⟩
theorem rule_af71b7de1f3a_21 (e : Evidence) :
    review check_af71b7de1f3a_21 e = .missing ↔ gap check_af71b7de1f3a_21 e :=
  gap_iff check_af71b7de1f3a_21 e
example : tests check_af71b7de1f3a_21 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第三十条（节选）　财政经济委员会的初步审查意见和省人民政府发改、财政部门反馈的处理情况报告，应当印发省人民代表大会代表。
文件送达要求
-/
def check_af71b7de1f3a_30 : Rule := ⟨"财政经济委员会的初步审查意见和省人民政府发改、财政部门反馈的处理情况报告，", none, "", none, .deliver, "印发", "省人民代表大会代表"⟩
theorem rule_af71b7de1f3a_30 (e : Evidence) :
    review check_af71b7de1f3a_30 e = .missing ↔ gap check_af71b7de1f3a_30 e :=
  gap_iff check_af71b7de1f3a_30 e
example : tests check_af71b7de1f3a_30 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第六条（节选）　农业机械试验鉴定机构应当公布具有适用性、安全性和可靠性的农业机械产品的检测结果，
公示公开要求
-/
def check_45a90e957fdf_6 : Rule := ⟨"农业机械试验鉴定机构", none, "", none, .publish, "公布", "具有适用性、安全性和可靠性的农业机械产品的检测结果"⟩
theorem rule_45a90e957fdf_6 (e : Evidence) :
    review check_45a90e957fdf_6 e = .missing ↔ gap check_45a90e957fdf_6 e :=
  gap_iff check_45a90e957fdf_6 e
example : tests check_45a90e957fdf_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第二十一条（节选）　公益事业工程项目竣工后，受益人应当将工程项目建设、资金的管理和使用以及工程质量验收等情况向募捐人书面报告。
报告报送要求
-/
def check_34028403cd11_21 : Rule := ⟨"公益事业工程项目竣工后，受益人", none, "将工程项目建设、资金的管理和使用以及工程质量验收等情况向募捐人", some "书面", .report, "报告", ""⟩
theorem rule_34028403cd11_21 (e : Evidence) :
    review check_34028403cd11_21 e = .missing ↔ gap check_34028403cd11_21 e :=
  gap_iff check_34028403cd11_21 e
example : tests check_34028403cd11_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省募捐条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2640fa73acf
原文节选
第三十四条（节选）　县级以上人民政府审计部门依法对募捐财产的管理使用情况进行审计，审计结果应当向社会公告。
公示公开要求
-/
def check_34028403cd11_34 : Rule := ⟨"县级以上人民政府审计部门依法对募捐财产的管理使用情况进行审计，审计结果", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_34028403cd11_34 (e : Evidence) :
    review check_34028403cd11_34 e = .missing ↔ gap check_34028403cd11_34 e :=
  gap_iff check_34028403cd11_34 e
example : tests check_34028403cd11_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第八条（节选）　县级以上人民代表大会常务委员会行使监督职权的情况应当向本级人民代表大会报告，
报告报送要求
-/
def check_937e2cef25da_8 : Rule := ⟨"县级以上人民代表大会常务委员会行使监督职权的情况", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_937e2cef25da_8 (e : Evidence) :
    review check_937e2cef25da_8 e = .missing ↔ gap check_937e2cef25da_8 e :=
  gap_iff check_937e2cef25da_8 e
example : tests check_937e2cef25da_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第二十一条（节选）　生态环境主管部门和其他负有噪声污染防治监督管理职责的部门应当公布举报电话、电子邮箱等，
公示公开要求
-/
def check_6363cb16537e_21 : Rule := ⟨"生态环境主管部门和其他负有噪声污染防治监督管理职责的部门", none, "", none, .publish, "公布", "举报电话、电子邮箱等"⟩
theorem rule_6363cb16537e_21 (e : Evidence) :
    review check_6363cb16537e_21 e = .missing ↔ gap check_6363cb16537e_21 e :=
  gap_iff check_6363cb16537e_21 e
example : tests check_6363cb16537e_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十一条（节选）　经批准的土地权属调整方案，应当在项目所在地进行公告。
公示公开要求
-/
def check_1cfac0445d67_21 : Rule := ⟨"经批准的土地权属调整方案，", none, "在项目所在地", some "进行", .publish, "公告", ""⟩
theorem rule_1cfac0445d67_21 (e : Evidence) :
    review check_1cfac0445d67_21 e = .missing ↔ gap check_1cfac0445d67_21 e :=
  gap_iff check_1cfac0445d67_21 e
example : tests check_1cfac0445d67_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第二十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_fc8a9b27dd84_26 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_fc8a9b27dd84_26 (e : Evidence) :
    review check_fc8a9b27dd84_26 e = .missing ↔ gap check_fc8a9b27dd84_26 e :=
  gap_iff check_fc8a9b27dd84_26 e
example : tests check_fc8a9b27dd84_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第六十二条（节选）　省人民政府规章应当在公布后三十日内报国务院和省人民代表大会常务委员会备案。
登记备案要求
-/
def check_fc8a9b27dd84_62 : Rule := ⟨"省人民政府规章", none, "在公布后三十日内报国务院和省人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_fc8a9b27dd84_62 (e : Evidence) :
    review check_fc8a9b27dd84_62 e = .missing ↔ gap check_fc8a9b27dd84_62 e :=
  gap_iff check_fc8a9b27dd84_62 e
example : tests check_fc8a9b27dd84_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016836dcd7220982
原文节选
第三十六条（节选）　县级人民政府及其地质环境主管部门和乡（镇）人民政府、街道办事处应当公布举报电话，
公示公开要求
-/
def check_d18d4c4b1a83_36 : Rule := ⟨"县级人民政府及其地质环境主管部门和乡（镇）人民政府、街道办事处", none, "", none, .publish, "公布", "举报电话"⟩
theorem rule_d18d4c4b1a83_36 (e : Evidence) :
    review check_d18d4c4b1a83_36 e = .missing ↔ gap check_d18d4c4b1a83_36 e :=
  gap_iff check_d18d4c4b1a83_36 e
example : tests check_d18d4c4b1a83_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第二十一条（节选）　宗教活动场所应当将常住人员信息报县级人民政府宗教事务部门备案。
登记备案要求
-/
def check_39a4b2aab65b_21 : Rule := ⟨"宗教活动场所", none, "将常住人员信息报县级人民政府宗教事务部门", none, .register, "备案", ""⟩
theorem rule_39a4b2aab65b_21 (e : Evidence) :
    review check_39a4b2aab65b_21 e = .missing ↔ gap check_39a4b2aab65b_21 e :=
  gap_iff check_39a4b2aab65b_21 e
example : tests check_39a4b2aab65b_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第十六条（节选）　国家机关、国有企业、事业单位的会计机构负责人、会计主管人员的任免，应当报同级财政部门备案；
登记备案要求
-/
def check_a645d43621d8_16 : Rule := ⟨"国家机关、国有企业、事业单位的会计机构负责人、会计主管人员的任免，", none, "报同级财政部门", none, .register, "备案", ""⟩
theorem rule_a645d43621d8_16 (e : Evidence) :
    review check_a645d43621d8_16 e = .missing ↔ gap check_a645d43621d8_16 e :=
  gap_iff check_a645d43621d8_16 e
example : tests check_a645d43621d8_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第六条（节选）　普法责任清单应当向社会公布。
公示公开要求
-/
def check_2eaf0377d442_6 : Rule := ⟨"普法责任清单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_2eaf0377d442_6 (e : Evidence) :
    review check_2eaf0377d442_6 e = .missing ↔ gap check_2eaf0377d442_6 e :=
  gap_iff check_2eaf0377d442_6 e
example : tests check_2eaf0377d442_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第十九条（节选）　重伤事故的调查情况和处理结果，应当报矿山企业主管部门和矿山安全生产监督管理部门备案。
登记备案要求
-/
def check_fd41d37ee818_19 : Rule := ⟨"重伤事故的调查情况和处理结果，", none, "报矿山企业主管部门和矿山安全生产监督管理部门", none, .register, "备案", ""⟩
theorem rule_fd41d37ee818_19 (e : Evidence) :
    review check_fd41d37ee818_19 e = .missing ↔ gap check_fd41d37ee818_19 e :=
  gap_iff check_fd41d37ee818_19 e
example : tests check_fd41d37ee818_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十五条（节选）　下级人民政府的应急预案应当报上一级人民政府备案，
登记备案要求
-/
def check_29affa43c86a_15 : Rule := ⟨"下级人民政府的应急预案", none, "报上一级人民政府", none, .register, "备案", ""⟩
theorem rule_29affa43c86a_15 (e : Evidence) :
    review check_29affa43c86a_15 e = .missing ↔ gap check_29affa43c86a_15 e :=
  gap_iff check_29affa43c86a_15 e
example : tests check_29affa43c86a_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第二十一条（节选）　水泥、预拌混凝土、预拌砂浆、水泥制品生产企业，应当向所在地散装水泥管理机构报送有关统计报表。
报告报送要求
-/
def check_b23c350477b5_21 : Rule := ⟨"水泥、预拌混凝土、预拌砂浆、水泥制品生产企业，", none, "向所在地散装水泥管理机构", none, .report, "报送", "有关统计报表"⟩
theorem rule_b23c350477b5_21 (e : Evidence) :
    review check_b23c350477b5_21 e = .missing ↔ gap check_b23c350477b5_21 e :=
  gap_iff check_b23c350477b5_21 e
example : tests check_b23c350477b5_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十九条（节选）　县级以上人民代表大会常务委员会对预算执行情况报告的审议意见交由本级人民政府研究处理，人民政府应当将研究处理情况向本级人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_7f6c61f49d03_19 : Rule := ⟨"县级以上人民代表大会常务委员会对预算执行情况报告的审议意见交由本级人民政府研究处理，人民政府", none, "将研究处理情况向本级人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_7f6c61f49d03_19 (e : Evidence) :
    review check_7f6c61f49d03_19 e = .missing ↔ gap check_7f6c61f49d03_19 e :=
  gap_iff check_7f6c61f49d03_19 e
example : tests check_7f6c61f49d03_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十九条（节选）　政府采购和招标投标等公共资源交易活动，应当公开透明、公平公正，
公示公开要求
-/
def check_fdb5285a6d90_29 : Rule := ⟨"政府采购和招标投标等公共资源交易活动，", none, "", none, .publish, "公开", "透明、公平公正"⟩
theorem rule_fdb5285a6d90_29 (e : Evidence) :
    review check_fdb5285a6d90_29 e = .missing ↔ gap check_fdb5285a6d90_29 e :=
  gap_iff check_fdb5285a6d90_29 e
example : tests check_fdb5285a6d90_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第十四条（节选）　建设工程涉及公共交通设施的，建设单位在组织竣工验收时，应当通知市、县级市交通运输行政主管部门参加。
通知告知要求
-/
def check_2d1b19d5a5cd_14 : Rule := ⟨"建设工程涉及公共交通设施的，建设单位在组织竣工验收时，", none, "", none, .notify, "通知", "市、县级市交通运输行政主管部门参加"⟩
theorem rule_2d1b19d5a5cd_14 (e : Evidence) :
    review check_2d1b19d5a5cd_14 e = .missing ↔ gap check_2d1b19d5a5cd_14 e :=
  gap_iff check_2d1b19d5a5cd_14 e
example : tests check_2d1b19d5a5cd_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第二十二条（节选）　提出地方性法规修正案，还应当提交修改前后的对照文本。
报告报送要求
-/
def check_277a9dd402aa_22 : Rule := ⟨"提出地方性法规修正案，还", none, "", none, .report, "提交", "修改前后的对照文本"⟩
theorem rule_277a9dd402aa_22 (e : Evidence) :
    review check_277a9dd402aa_22 e = .missing ↔ gap check_277a9dd402aa_22 e :=
  gap_iff check_277a9dd402aa_22 e
example : tests check_277a9dd402aa_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第三十五条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_277a9dd402aa_35 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_277a9dd402aa_35 (e : Evidence) :
    review check_277a9dd402aa_35 e = .missing ↔ gap check_277a9dd402aa_35 e :=
  gap_iff check_277a9dd402aa_35 e
example : tests check_277a9dd402aa_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第四十二条（节选）　专门委员会、常务委员会工作机构之间对法规草案中的重要问题意见不一致的，应当向主任会议报告，
报告报送要求
-/
def check_277a9dd402aa_42 : Rule := ⟨"专门委员会、常务委员会工作机构之间对法规草案中的重要问题意见不一致的，", none, "向主任会议", none, .report, "报告", ""⟩
theorem rule_277a9dd402aa_42 (e : Evidence) :
    review check_277a9dd402aa_42 e = .missing ↔ gap check_277a9dd402aa_42 e :=
  gap_iff check_277a9dd402aa_42 e
example : tests check_277a9dd402aa_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第十九条（节选）　司法机关召开重要会议和组织重大活动，应当报告同级人大常委会。
报告报送要求
-/
def check_1a3fe46da0c2_19 : Rule := ⟨"司法机关召开重要会议和组织重大活动，", none, "", none, .report, "报告", "同级人大常委会"⟩
theorem rule_1a3fe46da0c2_19 (e : Evidence) :
    review check_1a3fe46da0c2_19 e = .missing ↔ gap check_1a3fe46da0c2_19 e :=
  gap_iff check_1a3fe46da0c2_19 e
example : tests check_1a3fe46da0c2_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第二十条（节选）　人民检察院在履行法律监督职责中，发现重大的违法事项，应当报告同级人大常委会。
报告报送要求
-/
def check_1a3fe46da0c2_20 : Rule := ⟨"人民检察院在履行法律监督职责中，发现重大的违法事项，", none, "", none, .report, "报告", "同级人大常委会"⟩
theorem rule_1a3fe46da0c2_20 (e : Evidence) :
    review check_1a3fe46da0c2_20 e = .missing ↔ gap check_1a3fe46da0c2_20 e :=
  gap_iff check_1a3fe46da0c2_20 e
example : tests check_1a3fe46da0c2_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
原文节选
第十五条（节选）　标志样品应当在举行集会、游行、示威的一日前送主管机关备案。
登记备案要求
-/
def check_f5dd9a29fb18_15 : Rule := ⟨"标志样品", none, "在举行集会、游行、示威的一日前送主管机关", none, .register, "备案", ""⟩
theorem rule_f5dd9a29fb18_15 (e : Evidence) :
    review check_f5dd9a29fb18_15 e = .missing ↔ gap check_f5dd9a29fb18_15 e :=
  gap_iff check_f5dd9a29fb18_15 e
example : tests check_f5dd9a29fb18_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第二十条（节选）　基本养老服务清单应当向社会公布。
公示公开要求
-/
def check_61d4f2868fa2_20 : Rule := ⟨"基本养老服务清单", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_61d4f2868fa2_20 (e : Evidence) :
    review check_61d4f2868fa2_20 e = .missing ↔ gap check_61d4f2868fa2_20 e :=
  gap_iff check_61d4f2868fa2_20 e
example : tests check_61d4f2868fa2_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十八条（节选）　市、县级市精神文明建设工作机构和有关部门应当对列入重点治理清单的不文明行为查处情况进行公开。
公示公开要求
-/
def check_f8e4ccbfedfb_28 : Rule := ⟨"市、县级市精神文明建设工作机构和有关部门", none, "对列入重点治理清单的不文明行为查处情况", some "进行", .publish, "公开", ""⟩
theorem rule_f8e4ccbfedfb_28 (e : Evidence) :
    review check_f8e4ccbfedfb_28 e = .missing ↔ gap check_f8e4ccbfedfb_28 e :=
  gap_iff check_f8e4ccbfedfb_28 e
example : tests check_f8e4ccbfedfb_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十四条（节选）　旅游主管部门应当将导游服务质量评价、游客满意度以及导游等级评定结果定期向社会公布。
公示公开要求
-/
def check_f83dc4fde213_44 : Rule := ⟨"旅游主管部门", none, "将导游服务质量评价、游客满意度以及导游等级评定结果定期", some "向社会", .publish, "公布", ""⟩
theorem rule_f83dc4fde213_44 (e : Evidence) :
    review check_f83dc4fde213_44 e = .missing ↔ gap check_f83dc4fde213_44 e :=
  gap_iff check_f83dc4fde213_44 e
example : tests check_f83dc4fde213_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第三十三条（节选）　物业服务人在派出项目经理后应当按照规定报物业所在地的物业管理机构备案。
登记备案要求
-/
def check_0ff0fc08b1af_33 : Rule := ⟨"物业服务人在派出项目经理后", none, "按照规定报物业所在地的物业管理机构", none, .register, "备案", ""⟩
theorem rule_0ff0fc08b1af_33 (e : Evidence) :
    review check_0ff0fc08b1af_33 e = .missing ↔ gap check_0ff0fc08b1af_33 e :=
  gap_iff check_0ff0fc08b1af_33 e
example : tests check_0ff0fc08b1af_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第五十四条（节选）　物业共有部分、共用设施设备的维修、更新和改造工程决算应当向全体业主公示；
公示公开要求
-/
def check_0ff0fc08b1af_54 : Rule := ⟨"物业共有部分、共用设施设备的维修、更新和改造工程决算", none, "向全体业主", none, .publish, "公示", ""⟩
theorem rule_0ff0fc08b1af_54 (e : Evidence) :
    review check_0ff0fc08b1af_54 e = .missing ↔ gap check_0ff0fc08b1af_54 e :=
  gap_iff check_0ff0fc08b1af_54 e
example : tests check_0ff0fc08b1af_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《无锡市蠡湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf3ae22844d4
原文节选
第十条（节选）　市风景名胜区管理机构办理审核的建设项目应当报省风景名胜区管理机构备案。
登记备案要求
-/
def check_1c39d13e45bf_10 : Rule := ⟨"市风景名胜区管理机构办理审核的建设项目", none, "报省风景名胜区管理机构", none, .register, "备案", ""⟩
theorem rule_1c39d13e45bf_10 (e : Evidence) :
    review check_1c39d13e45bf_10 e = .missing ↔ gap check_1c39d13e45bf_10 e :=
  gap_iff check_1c39d13e45bf_10 e
example : tests check_1c39d13e45bf_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《广东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284734dd064a
原文节选
第十五条（节选）　施教机构从事继续教育活动，应当向当地人力资源和社会保障主管部门备案，
登记备案要求
-/
def check_b2edb1bc5388_15 : Rule := ⟨"施教机构从事继续教育活动，", none, "向当地人力资源和社会保障主管部门", none, .register, "备案", ""⟩
theorem rule_b2edb1bc5388_15 (e : Evidence) :
    review check_b2edb1bc5388_15 e = .missing ↔ gap check_b2edb1bc5388_15 e :=
  gap_iff check_b2edb1bc5388_15 e
example : tests check_b2edb1bc5388_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第四十四条（节选）　政府投资立项的各类重大研究、开发和产业化项目的承担单位，在实行股份制改造、中外合资、中外合作中转让相关专利时，应当报当地项目管理部门和专利行政部门备案。
登记备案要求
-/
def check_507b1c70ffe5_44 : Rule := ⟨"政府投资立项的各类重大研究、开发和产业化项目的承担单位，在实行股份制改造、中外合资、中外合作中转让相关专利时，", none, "报当地项目管理部门和专利行政部门", none, .register, "备案", ""⟩
theorem rule_507b1c70ffe5_44 (e : Evidence) :
    review check_507b1c70ffe5_44 e = .missing ↔ gap check_507b1c70ffe5_44 e :=
  gap_iff check_507b1c70ffe5_44 e
example : tests check_507b1c70ffe5_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d8df970d1
原文节选
第二十一条（节选）　主席团在乡镇人民代表大会闭会期间的工作，应当向本级人民代表大会报告。
报告报送要求
-/
def check_771f7932214d_21 : Rule := ⟨"主席团在乡镇人民代表大会闭会期间的工作，", none, "向本级人民代表大会", none, .report, "报告", ""⟩
theorem rule_771f7932214d_21 (e : Evidence) :
    review check_771f7932214d_21 e = .missing ↔ gap check_771f7932214d_21 e :=
  gap_iff check_771f7932214d_21 e
example : tests check_771f7932214d_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第二十六条（节选）　现场笔录应当记载当事人的基本情况、主要违法事实、处罚内容，
登记备案要求
-/
def check_8eac5d407c67_26 : Rule := ⟨"现场笔录", none, "", none, .register, "记载", "当事人的基本情况、主要违法事实、处罚内容"⟩
theorem rule_8eac5d407c67_26 (e : Evidence) :
    review check_8eac5d407c67_26 e = .missing ↔ gap check_8eac5d407c67_26 e :=
  gap_iff check_8eac5d407c67_26 e
example : tests check_8eac5d407c67_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第三十五条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当按照规定时间向常务委员会提交研究处理情况报告。
报告报送要求
-/
def check_b244498400a5_35 : Rule := ⟨"专题询问中提出的意见交由有关机关研究处理，有关机关", none, "按照规定时间向常务委员会提交研究处理情况", none, .report, "报告", ""⟩
theorem rule_b244498400a5_35 (e : Evidence) :
    review check_b244498400a5_35 e = .missing ↔ gap check_b244498400a5_35 e :=
  gap_iff check_b244498400a5_35 e
example : tests check_b244498400a5_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十三条（节选）　讨论的情况和意见应当向主席团报告。
报告报送要求
-/
def check_716516e12e56_13 : Rule := ⟨"讨论的情况和意见", none, "向主席团", none, .report, "报告", ""⟩
theorem rule_716516e12e56_13 (e : Evidence) :
    review check_716516e12e56_13 e = .missing ↔ gap check_716516e12e56_13 e :=
  gap_iff check_716516e12e56_13 e
example : tests check_716516e12e56_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十三条（节选）　主席团通过的关于议案处理意见的报告应当印发会议。
文件送达要求
-/
def check_716516e12e56_23 : Rule := ⟨"主席团通过的关于议案处理意见的报告", none, "", none, .deliver, "印发", "会议"⟩
theorem rule_716516e12e56_23 (e : Evidence) :
    review check_716516e12e56_23 e = .missing ↔ gap check_716516e12e56_23 e :=
  gap_iff check_716516e12e56_23 e
example : tests check_716516e12e56_23 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四十二条（节选）　候选人的得票数，应当向代表公布。
公示公开要求
-/
def check_716516e12e56_42 : Rule := ⟨"候选人的得票数，", none, "向代表", none, .publish, "公布", ""⟩
theorem rule_716516e12e56_42 (e : Evidence) :
    review check_716516e12e56_42 e = .missing ↔ gap check_716516e12e56_42 e :=
  gap_iff check_716516e12e56_42 e
example : tests check_716516e12e56_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第十八条（节选）　利用本省财政性资金设立的高等院校、科学技术研究开发机构应当在每年第一季度向其主管部门提交上一年度科技成果转化情况报告，
报告报送要求
-/
def check_2f3252d08cc9_18 : Rule := ⟨"利用本省财政性资金设立的高等院校、科学技术研究开发机构", none, "在每年第一季度向其主管部门提交上一年度科技成果转化情况", none, .report, "报告", ""⟩
theorem rule_2f3252d08cc9_18 (e : Evidence) :
    review check_2f3252d08cc9_18 e = .missing ↔ gap check_2f3252d08cc9_18 e :=
  gap_iff check_2f3252d08cc9_18 e
example : tests check_2f3252d08cc9_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第三十六条（节选）　社会力量设立的经营性养老机构应当将养老服务收费项目和标准向社会公开，
公示公开要求
-/
def check_5097f06455cc_36 : Rule := ⟨"社会力量设立的经营性养老机构", none, "将养老服务收费项目和标准", some "向社会", .publish, "公开", ""⟩
theorem rule_5097f06455cc_36 (e : Evidence) :
    review check_5097f06455cc_36 e = .missing ↔ gap check_5097f06455cc_36 e :=
  gap_iff check_5097f06455cc_36 e
example : tests check_5097f06455cc_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第四十二条（节选）　人民代表大会常务委员会、乡镇人民代表大会主席团应当依法公开代表的建议、批评和意见及承办单位的办理答复意见。
公示公开要求
-/
def check_80a74871a5b7_42 : Rule := ⟨"人民代表大会常务委员会、乡镇人民代表大会主席团", some "依法", "", none, .publish, "公开", "代表的建议、批评和意见及承办单位的办理答复意见"⟩
theorem rule_80a74871a5b7_42 (e : Evidence) :
    review check_80a74871a5b7_42 e = .missing ↔ gap check_80a74871a5b7_42 e :=
  gap_iff check_80a74871a5b7_42 e
example : tests check_80a74871a5b7_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十一条（节选）　有关材料一般应当在人民代表大会常务委员会会议召开的十日前提交。
报告报送要求
-/
def check_a81b6e60a31f_11 : Rule := ⟨"有关材料一般", none, "在人民代表大会常务委员会会议召开的十日前", none, .report, "提交", ""⟩
theorem rule_a81b6e60a31f_11 (e : Evidence) :
    review check_a81b6e60a31f_11 e = .missing ↔ gap check_a81b6e60a31f_11 e :=
  gap_iff check_a81b6e60a31f_11 e
example : tests check_a81b6e60a31f_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十七条（节选）　人民代表大会闭会期间，人民代表大会常务委员会认为本级人民法院院长需要撤换的，应当报请上级人民代表大会常务委员会批准。
报告报送要求
-/
def check_a81b6e60a31f_17 : Rule := ⟨"人民代表大会闭会期间，人民代表大会常务委员会认为本级人民法院院长需要撤换的，", none, "", none, .report, "报请", "上级人民代表大会常务委员会批准"⟩
theorem rule_a81b6e60a31f_17 (e : Evidence) :
    review check_a81b6e60a31f_17 e = .missing ↔ gap check_a81b6e60a31f_17 e :=
  gap_iff check_a81b6e60a31f_17 e
example : tests check_a81b6e60a31f_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第六条（节选）　县级以上人民政府对事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大决策，应当依法在出台前向本级人大常委会报告。
报告报送要求
-/
def check_5feec32a7dcd_6 : Rule := ⟨"县级以上人民政府对事关本行政区域内经济社会发展全局、涉及人民群众切身利益的重大决策，", some "依法", "在出台前向本级人大常委会", none, .report, "报告", ""⟩
theorem rule_5feec32a7dcd_6 (e : Evidence) :
    review check_5feec32a7dcd_6 e = .missing ↔ gap check_5feec32a7dcd_6 e :=
  gap_iff check_5feec32a7dcd_6 e
example : tests check_5feec32a7dcd_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十六条（节选）　提出年度立法计划项目建议的，应当报送立法建议项目书，
报告报送要求
-/
def check_a9ef6a47ad76_16 : Rule := ⟨"提出年度立法计划项目建议的，", none, "", none, .report, "报送", "立法建议项目书"⟩
theorem rule_a9ef6a47ad76_16 (e : Evidence) :
    review check_a9ef6a47ad76_16 e = .missing ↔ gap check_a9ef6a47ad76_16 e :=
  gap_iff check_a9ef6a47ad76_16 e
example : tests check_a9ef6a47ad76_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a9ef6a47ad76_58 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a9ef6a47ad76_58 (e : Evidence) :
    review check_a9ef6a47ad76_58 e = .missing ↔ gap check_a9ef6a47ad76_58 e :=
  gap_iff check_a9ef6a47ad76_58 e
example : tests check_a9ef6a47ad76_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十九条（节选）　听证情况应当向常务委员会报告。
报告报送要求
-/
def check_a9ef6a47ad76_59 : Rule := ⟨"听证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a9ef6a47ad76_59 (e : Evidence) :
    review check_a9ef6a47ad76_59 e = .missing ↔ gap check_a9ef6a47ad76_59 e :=
  gap_iff check_a9ef6a47ad76_59 e
example : tests check_a9ef6a47ad76_59 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十九条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_a9ef6a47ad76_69 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a9ef6a47ad76_69 (e : Evidence) :
    review check_a9ef6a47ad76_69 e = .missing ↔ gap check_a9ef6a47ad76_69 e :=
  gap_iff check_a9ef6a47ad76_69 e
example : tests check_a9ef6a47ad76_69 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百一十三条（节选）　公布法规的公告应当载明该法规的制定机关、通过日期和实施日期。
登记备案要求
-/
def check_a9ef6a47ad76_113 : Rule := ⟨"公布法规的公告", none, "", none, .register, "载明", "该法规的制定机关、通过日期和实施日期"⟩
theorem rule_a9ef6a47ad76_113 (e : Evidence) :
    review check_a9ef6a47ad76_113 e = .missing ↔ gap check_a9ef6a47ad76_113 e :=
  gap_iff check_a9ef6a47ad76_113 e
example : tests check_a9ef6a47ad76_113 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十七条（节选）　使用集体土地的，还应当提交村民委员会出具的书面意见。
报告报送要求
-/
def check_af315c3996bd_37 : Rule := ⟨"使用集体土地的，还", none, "", none, .report, "提交", "村民委员会出具的书面意见"⟩
theorem rule_af315c3996bd_37 (e : Evidence) :
    review check_af315c3996bd_37 e = .missing ↔ gap check_af315c3996bd_37 e :=
  gap_iff check_af315c3996bd_37 e
example : tests check_af315c3996bd_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第五条（节选）　负有大气环境监督管理职责的部门应当依法公开大气环境质量状况信息，
公示公开要求
-/
def check_2365ca7868c5_5 : Rule := ⟨"负有大气环境监督管理职责的部门", some "依法", "", none, .publish, "公开", "大气环境质量状况信息"⟩
theorem rule_2365ca7868c5_5 (e : Evidence) :
    review check_2365ca7868c5_5 e = .missing ↔ gap check_2365ca7868c5_5 e :=
  gap_iff check_2365ca7868c5_5 e
example : tests check_2365ca7868c5_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第三十条（节选）　社会保险经办机构和公共就业服务机构应当公开失业保险的有关规定和办事制度，
公示公开要求
-/
def check_9a248f14b8e5_30 : Rule := ⟨"社会保险经办机构和公共就业服务机构", none, "", none, .publish, "公开", "失业保险的有关规定和办事制度"⟩
theorem rule_9a248f14b8e5_30 (e : Evidence) :
    review check_9a248f14b8e5_30 e = .missing ↔ gap check_9a248f14b8e5_30 e :=
  gap_iff check_9a248f14b8e5_30 e
example : tests check_9a248f14b8e5_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第二十五条（节选）　生产经营单位对重大危险源应当登记建档。
登记备案要求
-/
def check_030df7071791_25 : Rule := ⟨"生产经营单位对重大危险源", none, "", none, .register, "登记", "建档"⟩
theorem rule_030df7071791_25 (e : Evidence) :
    review check_030df7071791_25 e = .missing ↔ gap check_030df7071791_25 e :=
  gap_iff check_030df7071791_25 e
example : tests check_030df7071791_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第五十条（节选）　专家库的设立单位应当将专家的基本情况向社会公示。
公示公开要求
-/
def check_7bba3c8420ee_50 : Rule := ⟨"专家库的设立单位", none, "将专家的基本情况", some "向社会", .publish, "公示", ""⟩
theorem rule_7bba3c8420ee_50 (e : Evidence) :
    review check_7bba3c8420ee_50 e = .missing ↔ gap check_7bba3c8420ee_50 e :=
  gap_iff check_7bba3c8420ee_50 e
example : tests check_7bba3c8420ee_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第六条（节选）　经营者应当依法按照政府价格主管部门的规定实行明码标价和收费公示，
公示公开要求
-/
def check_a286ee24b324_6 : Rule := ⟨"经营者", some "依法", "按照政府价格主管部门的规定实行明码标价和收费", none, .publish, "公示", ""⟩
theorem rule_a286ee24b324_6 (e : Evidence) :
    review check_a286ee24b324_6 e = .missing ↔ gap check_a286ee24b324_6 e :=
  gap_iff check_a286ee24b324_6 e
example : tests check_a286ee24b324_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第十八条（节选）　制定、调整价格的决定应当向社会公告。
公示公开要求
-/
def check_a286ee24b324_18 : Rule := ⟨"制定、调整价格的决定", none, "向社会", none, .publish, "公告", ""⟩
theorem rule_a286ee24b324_18 (e : Evidence) :
    review check_a286ee24b324_18 e = .missing ↔ gap check_a286ee24b324_18 e :=
  gap_iff check_a286ee24b324_18 e
example : tests check_a286ee24b324_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国律师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f72b6bc9
原文节选
第三十四条（节选）　人民法院向被告人送达起诉书副本并告知被告人辩护权时，被告人已委托辩护律师且人民法院知悉的，人民法院应当将被告人已委托辩护律师的情况在送达回证上载明，
登记备案要求
-/
def check_3f7309f9e04f_34 : Rule := ⟨"人民法院向被告人送达起诉书副本并告知被告人辩护权时，被告人已委托辩护律师且人民法院知悉的，人民法院", none, "将被告人已委托辩护律师的情况在送达回证上", none, .register, "载明", ""⟩
theorem rule_3f7309f9e04f_34 (e : Evidence) :
    review check_3f7309f9e04f_34 e = .missing ↔ gap check_3f7309f9e04f_34 e :=
  gap_iff check_3f7309f9e04f_34 e
example : tests check_3f7309f9e04f_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第三十六条（节选）　各级编办、民政、人力资源社会保障、市场监管、统计等部门，应当向残疾人就业服务机构提供用人单位登记户及在职职工人数等有关数据信息。
登记备案要求
-/
def check_effc2d126e0f_36 : Rule := ⟨"各级编办、民政、人力资源社会保障、市场监管、统计等部门，", none, "向残疾人就业服务机构提供用人单位", none, .register, "登记", "户及在职职工人数等有关数据信息"⟩
theorem rule_effc2d126e0f_36 (e : Evidence) :
    review check_effc2d126e0f_36 e = .missing ↔ gap check_effc2d126e0f_36 e :=
  gap_iff check_effc2d126e0f_36 e
example : tests check_effc2d126e0f_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284164fc00e3
原文节选
第二十三条（节选）　民办学校应当在每个会计年度结束时制作财务会计报告，
报告报送要求
-/
def check_3af66db4b8d8_23 : Rule := ⟨"民办学校", none, "在每个会计年度结束时制作财务会计", none, .report, "报告", ""⟩
theorem rule_3af66db4b8d8_23 (e : Evidence) :
    review check_3af66db4b8d8_23 e = .missing ↔ gap check_3af66db4b8d8_23 e :=
  gap_iff check_3af66db4b8d8_23 e
example : tests check_3af66db4b8d8_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第十四条（节选）　委托双方应当将签订的委托合同报其所在地县（市、区）计量行政主管部门备案。
登记备案要求
-/
def check_ee598fe0c04e_14 : Rule := ⟨"委托双方", none, "将签订的委托合同报其所在地县（市、区）计量行政主管部门", none, .register, "备案", ""⟩
theorem rule_ee598fe0c04e_14 (e : Evidence) :
    review check_ee598fe0c04e_14 e = .missing ↔ gap check_ee598fe0c04e_14 e :=
  gap_iff check_ee598fe0c04e_14 e
example : tests check_ee598fe0c04e_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省实施《中华人民共和国计量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4fae32401
原文节选
第二十四条（节选）　对社会出具计量检定和校准数据的单位和个人，应当按照计量检定规程和国家计量校准规范出具计量检定和校准报告，
报告报送要求
-/
def check_ee598fe0c04e_24 : Rule := ⟨"对社会出具计量检定和校准数据的单位和个人，", none, "按照计量检定规程和国家计量校准规范出具计量检定和校准", none, .report, "报告", ""⟩
theorem rule_ee598fe0c04e_24 (e : Evidence) :
    review check_ee598fe0c04e_24 e = .missing ↔ gap check_ee598fe0c04e_24 e :=
  gap_iff check_ee598fe0c04e_24 e
example : tests check_ee598fe0c04e_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176609eff7276bf
原文节选
第二十二条（节选）　志愿服务经费的筹集、使用和管理，应当公开透明，
公示公开要求
-/
def check_2965f1952397_22 : Rule := ⟨"志愿服务经费的筹集、使用和管理，", none, "", none, .publish, "公开", "透明"⟩
theorem rule_2965f1952397_22 (e : Evidence) :
    review check_2965f1952397_22 e = .missing ↔ gap check_2965f1952397_22 e :=
  gap_iff check_2965f1952397_22 e
example : tests check_2965f1952397_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第三十九条（节选）　考核的标准、程序和结果应当向社会公开。
公示公开要求
-/
def check_cc1bc7fc310f_39 : Rule := ⟨"考核的标准、程序和结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_cc1bc7fc310f_39 (e : Evidence) :
    review check_cc1bc7fc310f_39 e = .missing ↔ gap check_cc1bc7fc310f_39 e :=
  gap_iff check_cc1bc7fc310f_39 e
example : tests check_cc1bc7fc310f_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第二十九条（节选）　企业执行自行制定的企业标准的，还应当公开产品、服务的功能指标和产品的性能指标。
公示公开要求
-/
def check_847b7b9ab5dc_29 : Rule := ⟨"企业执行自行制定的企业标准的，还", none, "", none, .publish, "公开", "产品、服务的功能指标和产品的性能指标"⟩
theorem rule_847b7b9ab5dc_29 (e : Evidence) :
    review check_847b7b9ab5dc_29 e = .missing ↔ gap check_847b7b9ab5dc_29 e :=
  gap_iff check_847b7b9ab5dc_29 e
example : tests check_847b7b9ab5dc_29 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省气瓶安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4b00127236d
原文节选
第三十条（节选）　特种设备安全监督管理部门和对瓶装气体实施安全监督管理的部门对气瓶和瓶装气体的安全实施监督抽查，监督抽查和查处的情况应当依法向社会公布。
公示公开要求
-/
def check_77abbe477540_30 : Rule := ⟨"特种设备安全监督管理部门和对瓶装气体实施安全监督管理的部门对气瓶和瓶装气体的安全实施监督抽查，监督抽查和查处的情况", some "依法", "向社会", none, .publish, "公布", ""⟩
theorem rule_77abbe477540_30 (e : Evidence) :
    review check_77abbe477540_30 e = .missing ↔ gap check_77abbe477540_30 e :=
  gap_iff check_77abbe477540_30 e
example : tests check_77abbe477540_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210ab6a8d3b46
原文节选
第九条（节选）　负有水污染防治监督管理职责的部门，应当依法公开水生态环境信息，
公示公开要求
-/
def check_fa0ffd2b5a0f_9 : Rule := ⟨"负有水污染防治监督管理职责的部门，", some "依法", "", none, .publish, "公开", "水生态环境信息"⟩
theorem rule_fa0ffd2b5a0f_9 (e : Evidence) :
    review check_fa0ffd2b5a0f_9 e = .missing ↔ gap check_fa0ffd2b5a0f_9 e :=
  gap_iff check_fa0ffd2b5a0f_9 e
example : tests check_fa0ffd2b5a0f_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6fa12540ed1
原文节选
第十一条（节选）　立项的工程建设项目需要使用海域的，还应当提交立项的批准材料。
报告报送要求
-/
def check_fc170a2f30e4_11 : Rule := ⟨"立项的工程建设项目需要使用海域的，还", none, "", none, .report, "提交", "立项的批准材料"⟩
theorem rule_fc170a2f30e4_11 (e : Evidence) :
    review check_fc170a2f30e4_11 e = .missing ↔ gap check_fc170a2f30e4_11 e :=
  gap_iff check_fc170a2f30e4_11 e
example : tests check_fc170a2f30e4_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第七条（节选）　合作区管委会及其工作机构在职权范围内以自己的名义行使职权并承担相应责任，其职权清单应当向社会公开。
公示公开要求
-/
def check_4b047e1ff6a9_7 : Rule := ⟨"合作区管委会及其工作机构在职权范围内以自己的名义行使职权并承担相应责任，其职权清单", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_4b047e1ff6a9_7 (e : Evidence) :
    review check_4b047e1ff6a9_7 e = .missing ↔ gap check_4b047e1ff6a9_7 e :=
  gap_iff check_4b047e1ff6a9_7 e
example : tests check_4b047e1ff6a9_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十条（节选）　查询日志应当记载查询主体、时间和内容等，
登记备案要求
-/
def check_f33edbcd2fa9_20 : Rule := ⟨"查询日志", none, "", none, .register, "记载", "查询主体、时间和内容等"⟩
theorem rule_f33edbcd2fa9_20 (e : Evidence) :
    review check_f33edbcd2fa9_20 e = .missing ↔ gap check_f33edbcd2fa9_20 e :=
  gap_iff check_f33edbcd2fa9_20 e
example : tests check_f33edbcd2fa9_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第三十四条（节选）　省严重失信主体名单认定标准应当向社会公开。
公示公开要求
-/
def check_f33edbcd2fa9_34 : Rule := ⟨"省严重失信主体名单认定标准", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_f33edbcd2fa9_34 (e : Evidence) :
    review check_f33edbcd2fa9_34 e = .missing ↔ gap check_f33edbcd2fa9_34 e :=
  gap_iff check_f33edbcd2fa9_34 e
example : tests check_f33edbcd2fa9_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第二十八条（节选）　行政执法评议考核机关对行政执法主体和行政执法人员进行评议考核的标准、过程和结果应当向社会公开。
公示公开要求
-/
def check_42a641fe546f_28 : Rule := ⟨"行政执法评议考核机关对行政执法主体和行政执法人员进行评议考核的标准、过程和结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_42a641fe546f_28 (e : Evidence) :
    review check_42a641fe546f_28 e = .missing ↔ gap check_42a641fe546f_28 e :=
  gap_iff check_42a641fe546f_28 e
example : tests check_42a641fe546f_28 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十八条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_325032f06bc0_38 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_325032f06bc0_38 (e : Evidence) :
    review check_325032f06bc0_38 e = .missing ↔ gap check_325032f06bc0_38 e :=
  gap_iff check_325032f06bc0_38 e
example : tests check_325032f06bc0_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第十二条（节选）　铁路运输企业应当公开涉及铁路安全相关工程建设业务的办理渠道、流程和期限。
公示公开要求
-/
def check_e0da50bc38ba_12 : Rule := ⟨"铁路运输企业", none, "", none, .publish, "公开", "涉及铁路安全相关工程建设业务的办理渠道、流程和期限"⟩
theorem rule_e0da50bc38ba_12 (e : Evidence) :
    review check_e0da50bc38ba_12 e = .missing ↔ gap check_e0da50bc38ba_12 e :=
  gap_iff check_e0da50bc38ba_12 e
example : tests check_e0da50bc38ba_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第二十条（节选）　市、县级非物质文化遗产代表性项目名录应当报上一级文化主管部门备案。
登记备案要求
-/
def check_f545c813c3d9_20 : Rule := ⟨"市、县级非物质文化遗产代表性项目名录", none, "报上一级文化主管部门", none, .register, "备案", ""⟩
theorem rule_f545c813c3d9_20 (e : Evidence) :
    review check_f545c813c3d9_20 e = .missing ↔ gap check_f545c813c3d9_20 e :=
  gap_iff check_f545c813c3d9_20 e
example : tests check_f545c813c3d9_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十条（节选）　各级人民政府在预算年度终结后应当向本级人民代表大会报告全年预算执行情况。
报告报送要求
-/
def check_591612901918_30 : Rule := ⟨"各级人民政府在预算年度终结后", none, "向本级人民代表大会", none, .report, "报告", "全年预算执行情况"⟩
theorem rule_591612901918_30 (e : Evidence) :
    review check_591612901918_30 e = .missing ↔ gap check_591612901918_30 e :=
  gap_iff check_591612901918_30 e
example : tests check_591612901918_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十一条（节选）　人民政府应当将研究处理情况向本级人民代表大会常务委员会提出书面报告。
报告报送要求
-/
def check_591612901918_31 : Rule := ⟨"人民政府", none, "将研究处理情况向本级人民代表大会常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_591612901918_31 (e : Evidence) :
    review check_591612901918_31 e = .missing ↔ gap check_591612901918_31 e :=
  gap_iff check_591612901918_31 e
example : tests check_591612901918_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十三条（节选）　初步审查意见、研究意见及其处理情况报告，应当印发本级人民代表大会常务委员会以及最近一次召开的本级人民代表大会会议。
文件送达要求
-/
def check_591612901918_43 : Rule := ⟨"初步审查意见、研究意见及其处理情况报告，", none, "", none, .deliver, "印发", "本级人民代表大会常务委员会以及最近一次召开的本级人民代表大会会议"⟩
theorem rule_591612901918_43 (e : Evidence) :
    review check_591612901918_43 e = .missing ↔ gap check_591612901918_43 e :=
  gap_iff check_591612901918_43 e
example : tests check_591612901918_43 =
    [.missing, .missing, .missing, .met, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第四十八条（节选）　人民政府应当将研究处理情况向常务委员会提出书面报告。
报告报送要求
-/
def check_591612901918_48 : Rule := ⟨"人民政府", none, "将研究处理情况向常务委员会提出", some "书面", .report, "报告", ""⟩
theorem rule_591612901918_48 (e : Evidence) :
    review check_591612901918_48 e = .missing ↔ gap check_591612901918_48 e :=
  gap_iff check_591612901918_48 e
example : tests check_591612901918_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十条（节选）　食品小作坊登记证应当载明食品小作坊名称、地址、经营者姓名、生产经营食品的种类等信息。
登记备案要求
-/
def check_3a2b557dc59b_10 : Rule := ⟨"食品小作坊登记证", none, "", none, .register, "载明", "食品小作坊名称、地址、经营者姓名、生产经营食品的种类等信息"⟩
theorem rule_3a2b557dc59b_10 (e : Evidence) :
    review check_3a2b557dc59b_10 e = .missing ↔ gap check_3a2b557dc59b_10 e :=
  gap_iff check_3a2b557dc59b_10 e
example : tests check_3a2b557dc59b_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

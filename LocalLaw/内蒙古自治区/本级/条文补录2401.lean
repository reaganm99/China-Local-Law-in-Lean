import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第十条（节选）　义务植树任务采用义务植树通知书的形式下达，并应当载明义务植树数量、品种、地点和完成时间以及其他要求。
登记备案要求
-/
def check_8070c128766c_10 : Rule := ⟨"义务植树任务采用义务植树通知书的形式下达，并", none, "", none, .register, "载明", "义务植树数量、品种、地点和完成时间以及其他要求"⟩
theorem rule_8070c128766c_10 (e : Evidence) :
    review check_8070c128766c_10 e = .missing ↔ gap check_8070c128766c_10 e :=
  gap_iff check_8070c128766c_10 e
example : tests check_8070c128766c_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f0f209a70ef
原文节选
第二十八条（节选）　实施机关应当在六个月内向常务委员会提出实施情况的报告。
报告报送要求
-/
def check_6e1a6b7767d7_28 : Rule := ⟨"实施机关", none, "在六个月内向常务委员会提出实施情况的", none, .report, "报告", ""⟩
theorem rule_6e1a6b7767d7_28 (e : Evidence) :
    review check_6e1a6b7767d7_28 e = .missing ↔ gap check_6e1a6b7767d7_28 e :=
  gap_iff check_6e1a6b7767d7_28 e
example : tests check_6e1a6b7767d7_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_da16ed88b4cb_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_da16ed88b4cb_40 (e : Evidence) :
    review check_da16ed88b4cb_40 e = .missing ↔ gap check_da16ed88b4cb_40 e :=
  gap_iff check_da16ed88b4cb_40 e
example : tests check_da16ed88b4cb_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d81ae3ea46bf7
原文节选
第六十二条（节选）　常务委员会关于批准地方性法规、自治条例和单行条例的决议，应当在《内蒙古自治区人民代表大会常务委员会公报》和《内蒙古日报》以及内蒙古人大网上以规范汉字、蒙古文两种文字公布。
公示公开要求
-/
def check_da16ed88b4cb_62 : Rule := ⟨"常务委员会关于批准地方性法规、自治条例和单行条例的决议，", none, "在《内蒙古自治区人民代表大会常务委员会公报》和《内蒙古日报》以及内蒙古人大网上以规范汉字、蒙古文两种文字", none, .publish, "公布", ""⟩
theorem rule_da16ed88b4cb_62 (e : Evidence) :
    review check_da16ed88b4cb_62 e = .missing ↔ gap check_da16ed88b4cb_62 e :=
  gap_iff check_da16ed88b4cb_62 e
example : tests check_da16ed88b4cb_62 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会任免工作办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299c090710d2
原文节选
第三十五条（节选）　常务委员会任命、决定任命、批准任命的人员，在就职时应当公开进行宪法宣誓。
公示公开要求
-/
def check_297a9f0ac344_35 : Rule := ⟨"常务委员会任命、决定任命、批准任命的人员，在就职时", none, "", none, .publish, "公开", "进行宪法宣誓"⟩
theorem rule_297a9f0ac344_35 (e : Evidence) :
    review check_297a9f0ac344_35 e = .missing ↔ gap check_297a9f0ac344_35 e :=
  gap_iff check_297a9f0ac344_35 e
example : tests check_297a9f0ac344_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c191737852
原文节选
第二十九条（节选）　调查委员会应当向本级人民代表大会常务委员会提出调查报告。
报告报送要求
-/
def check_3f6593e7d9cb_29 : Rule := ⟨"调查委员会", none, "向本级人民代表大会常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_3f6593e7d9cb_29 (e : Evidence) :
    review check_3f6593e7d9cb_29 e = .missing ↔ gap check_3f6593e7d9cb_29 e :=
  gap_iff check_3f6593e7d9cb_29 e
example : tests check_3f6593e7d9cb_29 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第六十五条（节选）　有关机关和组织应当将办理情况向自治区人民代表大会常务委员会报告，
报告报送要求
-/
def check_f3c0ede61e6b_65 : Rule := ⟨"有关机关和组织", none, "将办理情况向自治区人民代表大会常务委员会", none, .report, "报告", ""⟩
theorem rule_f3c0ede61e6b_65 (e : Evidence) :
    review check_f3c0ede61e6b_65 e = .missing ↔ gap check_f3c0ede61e6b_65 e :=
  gap_iff check_f3c0ede61e6b_65 e
example : tests check_f3c0ede61e6b_65 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第三十条（节选）　对提拔到企业总部领导岗位的子企业负责人的经济责任审计结果，应当报履行出资人职责的机构备案。
登记备案要求
-/
def check_f2e590ff8ada_30 : Rule := ⟨"对提拔到企业总部领导岗位的子企业负责人的经济责任审计结果，", none, "报履行出资人职责的机构", none, .register, "备案", ""⟩
theorem rule_f2e590ff8ada_30 (e : Evidence) :
    review check_f2e590ff8ada_30 e = .missing ↔ gap check_f2e590ff8ada_30 e :=
  gap_iff check_f2e590ff8ada_30 e
example : tests check_f2e590ff8ada_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22c33d901293
原文节选
第十条（节选）　经营高危险性体育项目，应当依法经登记机关核准登记，
登记备案要求
-/
def check_89fee36667d9_10 : Rule := ⟨"经营高危险性体育项目，", some "依法", "经登记机关核准", none, .register, "登记", ""⟩
theorem rule_89fee36667d9_10 (e : Evidence) :
    review check_89fee36667d9_10 e = .missing ↔ gap check_89fee36667d9_10 e :=
  gap_iff check_89fee36667d9_10 e
example : tests check_89fee36667d9_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ef07720d1284
原文节选
第十六条（节选）　研究开发机构、高等院校等事业单位应当按照规定报送本单位上一年度科技成果转化情况的年度报告。
报告报送要求
-/
def check_f430d07044b0_16 : Rule := ⟨"研究开发机构、高等院校等事业单位", none, "按照规定报送本单位上一年度科技成果转化情况的年度", none, .report, "报告", ""⟩
theorem rule_f430d07044b0_16 (e : Evidence) :
    review check_f430d07044b0_16 e = .missing ↔ gap check_f430d07044b0_16 e :=
  gap_iff check_f430d07044b0_16 e
example : tests check_f430d07044b0_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第三十条（节选）　旗县级以上人民政府规划行政部门应当向体育行政部门通报已审批的居住区配套体育设施建设项目情况；
通知告知要求
-/
def check_1ed447b22618_30 : Rule := ⟨"旗县级以上人民政府规划行政部门", none, "向体育行政部门", none, .notify, "通报", "已审批的居住区配套体育设施建设项目情况"⟩
theorem rule_1ed447b22618_30 (e : Evidence) :
    review check_1ed447b22618_30 e = .missing ↔ gap check_1ed447b22618_30 e :=
  gap_iff check_1ed447b22618_30 e
example : tests check_1ed447b22618_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b76fc4fed1e28
原文节选
第三十九条（节选）　旗县级以上人民政府公共信用信息主管部门、公共信用信息工作机构应当公布复核申请、异议申请和信用修复申请的受理电话、电子邮箱、网站等受理方式和受理途径。
公示公开要求
-/
def check_d3c87271b1e8_39 : Rule := ⟨"旗县级以上人民政府公共信用信息主管部门、公共信用信息工作机构", none, "", none, .publish, "公布", "复核申请、异议申请和信用修复申请的受理电话、电子邮箱、网站等受理方式和受理途径"⟩
theorem rule_d3c87271b1e8_39 (e : Evidence) :
    review check_d3c87271b1e8_39 e = .missing ↔ gap check_d3c87271b1e8_39 e :=
  gap_iff check_d3c87271b1e8_39 e
example : tests check_d3c87271b1e8_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十八条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_66d365ca3cf3_38 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_66d365ca3cf3_38 (e : Evidence) :
    review check_66d365ca3cf3_38 e = .missing ↔ gap check_66d365ca3cf3_38 e :=
  gap_iff check_66d365ca3cf3_38 e
example : tests check_66d365ca3cf3_38 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第二十一条（节选）　旗县级以上人民政府应当公布本行政区域内重污染天气期间停产、限产、限排生产企业清单，
公示公开要求
-/
def check_d4b55fb3a4a9_21 : Rule := ⟨"旗县级以上人民政府", none, "", none, .publish, "公布", "本行政区域内重污染天气期间停产、限产、限排生产企业清单"⟩
theorem rule_d4b55fb3a4a9_21 (e : Evidence) :
    review check_d4b55fb3a4a9_21 e = .missing ↔ gap check_d4b55fb3a4a9_21 e :=
  gap_iff check_d4b55fb3a4a9_21 e
example : tests check_d4b55fb3a4a9_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十条（节选）　宗教团体、宗教院校、宗教活动场所应当按照国家和自治区有关规定为宗教教职人员办理社会保险登记。
登记备案要求
-/
def check_2e018201071f_40 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, "按照国家和自治区有关规定为宗教教职人员办理社会保险", none, .register, "登记", ""⟩
theorem rule_2e018201071f_40 (e : Evidence) :
    review check_2e018201071f_40 e = .missing ↔ gap check_2e018201071f_40 e :=
  gap_iff check_2e018201071f_40 e
example : tests check_2e018201071f_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第十六条（节选）　不列入会议议程的议案，交由本级人民代表大会有关专门委员会在本级人民代表大会闭会后审议，有关专门委员会应当自交办之日起五个月内向本级人民代表大会常务委员会提出代表议案审议结果的报告。
报告报送要求
-/
def check_527de15b9cc5_16 : Rule := ⟨"不列入会议议程的议案，交由本级人民代表大会有关专门委员会在本级人民代表大会闭会后审议，有关专门委员会", none, "自交办之日起五个月内向本级人民代表大会常务委员会提出代表议案审议结果的", none, .report, "报告", ""⟩
theorem rule_527de15b9cc5_16 (e : Evidence) :
    review check_527de15b9cc5_16 e = .missing ↔ gap check_527de15b9cc5_16 e :=
  gap_iff check_527de15b9cc5_16 e
example : tests check_527de15b9cc5_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35b1dc051082
原文节选
第五十四条（节选）　涉及面广、处理难度大的建议、批评和意见，应当自交办之日起六个月内答复，
通知告知要求
-/
def check_527de15b9cc5_54 : Rule := ⟨"涉及面广、处理难度大的建议、批评和意见，", none, "自交办之日起六个月内", none, .notify, "答复", ""⟩
theorem rule_527de15b9cc5_54 (e : Evidence) :
    review check_527de15b9cc5_54 e = .missing ↔ gap check_527de15b9cc5_54 e :=
  gap_iff check_527de15b9cc5_54 e
example : tests check_527de15b9cc5_54 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第五条（节选）　各相关部门和单位应当主动向同级人民政府负责妇女儿童工作的机构报告家庭教育工作开展情况。
报告报送要求
-/
def check_96cd3e3aa08c_5 : Rule := ⟨"各相关部门和单位", some "主动", "向同级人民政府负责妇女儿童工作的机构", none, .report, "报告", "家庭教育工作开展情况"⟩
theorem rule_96cd3e3aa08c_5 (e : Evidence) :
    review check_96cd3e3aa08c_5 e = .missing ↔ gap check_96cd3e3aa08c_5 e :=
  gap_iff check_96cd3e3aa08c_5 e
example : tests check_96cd3e3aa08c_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第二十五条（节选）　如需变更已经批准的修缮计划和工程设计方案中的重要内容，应当报送原审批机关批准。
报告报送要求
-/
def check_7a8372014cb8_25 : Rule := ⟨"如需变更已经批准的修缮计划和工程设计方案中的重要内容，", none, "", none, .report, "报送", "原审批机关批准"⟩
theorem rule_7a8372014cb8_25 (e : Evidence) :
    review check_7a8372014cb8_25 e = .missing ↔ gap check_7a8372014cb8_25 e :=
  gap_iff check_7a8372014cb8_25 e
example : tests check_7a8372014cb8_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第二十条（节选）　调查委员会应当向本级人民代表大会常务委员会提出调查报告。
报告报送要求
-/
def check_875b7914b391_20 : Rule := ⟨"调查委员会", none, "向本级人民代表大会常务委员会提出调查", none, .report, "报告", ""⟩
theorem rule_875b7914b391_20 (e : Evidence) :
    review check_875b7914b391_20 e = .missing ↔ gap check_875b7914b391_20 e :=
  gap_iff check_875b7914b391_20 e
example : tests check_875b7914b391_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第十一条（节选）　设置组网无线电台(站)和大型无线电台(站)的，还应当提交网络设计文件、电磁环境测试报告等相关资料。
报告报送要求
-/
def check_d214ececace4_11 : Rule := ⟨"设置组网无线电台(站)和大型无线电台(站)的，还", none, "", none, .report, "提交", "网络设计文件、电磁环境测试报告等相关资料"⟩
theorem rule_d214ececace4_11 (e : Evidence) :
    review check_d214ececace4_11 e = .missing ↔ gap check_d214ececace4_11 e :=
  gap_iff check_d214ececace4_11 e
example : tests check_d214ececace4_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十四条（节选）　引种同一适宜生态区域的林木品种，属于自治区行政区域外的，引种者应当报自治区人民政府林业主管部门备案；
登记备案要求
-/
def check_740fc5c5dd7d_14 : Rule := ⟨"引种同一适宜生态区域的林木品种，属于自治区行政区域外的，引种者", none, "报自治区人民政府林业主管部门", none, .register, "备案", ""⟩
theorem rule_740fc5c5dd7d_14 (e : Evidence) :
    review check_740fc5c5dd7d_14 e = .missing ↔ gap check_740fc5c5dd7d_14 e :=
  gap_iff check_740fc5c5dd7d_14 e
example : tests check_740fc5c5dd7d_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十四条（节选）　组织实施测绘项目的单位，在实施测绘前应当向项目所在地的测绘行政主管部门备案。
登记备案要求
-/
def check_4b2772e0d3f8_24 : Rule := ⟨"组织实施测绘项目的单位，在实施测绘前", none, "向项目所在地的测绘行政主管部门", none, .register, "备案", ""⟩
theorem rule_4b2772e0d3f8_24 (e : Evidence) :
    review check_4b2772e0d3f8_24 e = .missing ↔ gap check_4b2772e0d3f8_24 e :=
  gap_iff check_4b2772e0d3f8_24 e
example : tests check_4b2772e0d3f8_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f148d217110
原文节选
第十五条（节选）　湿地名录应当载明湿地名称、行政区域、地理坐标、四至范围、湿地面积、湿地类型、保护方式、主要保护对象、责任主体等事项。
登记备案要求
-/
def check_a1bf5b9fc344_15 : Rule := ⟨"湿地名录", none, "", none, .register, "载明", "湿地名称、行政区域、地理坐标、四至范围、湿地面积、湿地类型、保护方式、主要保护对象、责任主体等事项"⟩
theorem rule_a1bf5b9fc344_15 (e : Evidence) :
    review check_a1bf5b9fc344_15 e = .missing ↔ gap check_a1bf5b9fc344_15 e :=
  gap_iff check_a1bf5b9fc344_15 e
example : tests check_a1bf5b9fc344_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第六十三条（节选）　约谈整改情况应当向社会公开。
公示公开要求
-/
def check_9dc84a2dd00b_63 : Rule := ⟨"约谈整改情况", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9dc84a2dd00b_63 (e : Evidence) :
    review check_9dc84a2dd00b_63 e = .missing ↔ gap check_9dc84a2dd00b_63 e :=
  gap_iff check_9dc84a2dd00b_63 e
example : tests check_9dc84a2dd00b_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第七条（节选）　旗县级以上人民政府每年应当向本级人民代表大会常务委员会报告本地区行政执法监督工作情况。
报告报送要求
-/
def check_b978bc9677f3_7 : Rule := ⟨"旗县级以上人民政府每年", none, "向本级人民代表大会常务委员会", none, .report, "报告", "本地区行政执法监督工作情况"⟩
theorem rule_b978bc9677f3_7 (e : Evidence) :
    review check_b978bc9677f3_7 e = .missing ↔ gap check_b978bc9677f3_7 e :=
  gap_iff check_b978bc9677f3_7 e
example : tests check_b978bc9677f3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《内蒙古自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b7b4861897b93
原文节选
第十八条（节选）　各级人民政府每年应当向上一级人民政府报告本地区依法行政和行政执法责任制情况；
报告报送要求
-/
def check_b978bc9677f3_18 : Rule := ⟨"各级人民政府每年", none, "向上一级人民政府", none, .report, "报告", "本地区依法行政和行政执法责任制情况"⟩
theorem rule_b978bc9677f3_18 (e : Evidence) :
    review check_b978bc9677f3_18 e = .missing ↔ gap check_b978bc9677f3_18 e :=
  gap_iff check_b978bc9677f3_18 e
example : tests check_b978bc9677f3_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

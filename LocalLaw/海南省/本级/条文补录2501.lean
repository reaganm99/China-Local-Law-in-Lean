import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ae9f2488
原文节选
第五条（节选）　常委会组成人员应当切实履行宪法、法律和法规赋予的职责，
办理程度核对
-/
def check_b046d4df3410_5 : Rule := ⟨"常委会组成人员", .quality, "切实", "履行宪法、法律和法规赋予的职责"⟩
theorem rule_b046d4df3410_5 (e : Evidence) :
    review check_b046d4df3410_5 e = .met ↔ fulfilled check_b046d4df3410_5 e :=
  met_iff check_b046d4df3410_5 e
example : tests check_b046d4df3410_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_03894ebd38e9_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_03894ebd38e9_5 (e : Evidence) :
    review check_03894ebd38e9_5 e = .met ↔ fulfilled check_03894ebd38e9_5 e :=
  met_iff check_03894ebd38e9_5 e
example : tests check_03894ebd38e9_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十三条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_0b5ffb63b6d9_23 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_0b5ffb63b6d9_23 (e : Evidence) :
    review check_0b5ffb63b6d9_23 e = .met ↔ fulfilled check_0b5ffb63b6d9_23 e :=
  met_iff check_0b5ffb63b6d9_23 e
example : tests check_0b5ffb63b6d9_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第五条（节选）　劳动争议仲裁机构、审判机关在审理劳动争议案件时，应当妥善处理维护企业正常生产经营和实现劳动者权益的关系，
办理程度核对
-/
def check_a1b660aa61e4_5 : Rule := ⟨"劳动争议仲裁机构、审判机关在审理劳动争议案件时，", .quality, "妥善", "处理维护企业正常生产经营和实现劳动者权益的关系"⟩
theorem rule_a1b660aa61e4_5 (e : Evidence) :
    review check_a1b660aa61e4_5 e = .met ↔ fulfilled check_a1b660aa61e4_5 e :=
  met_iff check_a1b660aa61e4_5 e
example : tests check_a1b660aa61e4_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第六条（节选）　工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会应当依法维护企业和企业经营者的权益，
行动合法性核对
-/
def check_a1b660aa61e4_6 : Rule := ⟨"工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会", .lawful, "依法", "维护企业和企业经营者的权益"⟩
theorem rule_a1b660aa61e4_6 (e : Evidence) :
    review check_a1b660aa61e4_6 e = .met ↔ fulfilled check_a1b660aa61e4_6 e :=
  met_iff check_a1b660aa61e4_6 e
example : tests check_a1b660aa61e4_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第七条（节选）　国有、集体企业及其控股企业应当依法建立职工代表大会制度。
行动合法性核对
-/
def check_3d9a3046d31d_7 : Rule := ⟨"国有、集体企业及其控股企业", .lawful, "依法", "建立职工代表大会制度"⟩
theorem rule_3d9a3046d31d_7 (e : Evidence) :
    review check_3d9a3046d31d_7 e = .met ↔ fulfilled check_3d9a3046d31d_7 e :=
  met_iff check_3d9a3046d31d_7 e
example : tests check_3d9a3046d31d_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第十三条（节选）　从事居家社区养老服务的机构，应当依法办理登记手续，
行动合法性核对
-/
def check_0fd56186d8c8_13 : Rule := ⟨"从事居家社区养老服务的机构，", .lawful, "依法", "办理登记手续"⟩
theorem rule_0fd56186d8c8_13 (e : Evidence) :
    review check_0fd56186d8c8_13 e = .met ↔ fulfilled check_0fd56186d8c8_13 e :=
  met_iff check_0fd56186d8c8_13 e
example : tests check_0fd56186d8c8_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十四条（节选）　实行牌证管理的拖拉机、联合收割机应当按规定的时间接受检验。
行动与明示依据核对
-/
def check_3f7d5215997a_24 : Rule := ⟨"实行牌证管理的拖拉机、联合收割机", .reference, "按规定的时间", "接受检验"⟩
theorem rule_3f7d5215997a_24 (e : Evidence) :
    review check_3f7d5215997a_24 e = .met ↔ fulfilled check_3f7d5215997a_24 e :=
  met_iff check_3f7d5215997a_24 e
example : tests check_3f7d5215997a_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第十一条（节选）　编制立法规划和立法计划，应当认真研究人大代表议案和建议，
办理程度核对
-/
def check_f96c7ddec92d_11 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究人大代表议案和建议"⟩
theorem rule_f96c7ddec92d_11 (e : Evidence) :
    review check_f96c7ddec92d_11 e = .met ↔ fulfilled check_f96c7ddec92d_11 e :=
  met_iff check_f96c7ddec92d_11 e
example : tests check_f96c7ddec92d_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十八条（节选）　华侨自建、购买、继承、接受赠与的房地产，符合法律法规规定条件的，不动产登记机构应当依法办理登记。
行动合法性核对
-/
def check_ce186ae79d0c_18 : Rule := ⟨"华侨自建、购买、继承、接受赠与的房地产，符合法律法规规定条件的，不动产登记机构", .lawful, "依法", "办理登记"⟩
theorem rule_ce186ae79d0c_18 (e : Evidence) :
    review check_ce186ae79d0c_18 e = .met ↔ fulfilled check_ce186ae79d0c_18 e :=
  met_iff check_ce186ae79d0c_18 e
example : tests check_ce186ae79d0c_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第二十一条（节选）　为了公共利益需要，征收华侨房屋等不动产的，应当按照法律法规给予补偿和安置。
行动与明示依据核对
-/
def check_ce186ae79d0c_21 : Rule := ⟨"为了公共利益需要，征收华侨房屋等不动产的，", .reference, "按照法律法规", "给予补偿和安置"⟩
theorem rule_ce186ae79d0c_21 (e : Evidence) :
    review check_ce186ae79d0c_21 e = .met ↔ fulfilled check_ce186ae79d0c_21 e :=
  met_iff check_ce186ae79d0c_21 e
example : tests check_ce186ae79d0c_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第九条（节选）　省人民政府及流域内市、县、自治县人民政府应当优先安排资金，
行动优先性核对
-/
def check_85a1932dad39_9 : Rule := ⟨"省人民政府及流域内市、县、自治县人民政府", .priority, "优先", "安排资金"⟩
theorem rule_85a1932dad39_9 (e : Evidence) :
    review check_85a1932dad39_9 e = .met ↔ fulfilled check_85a1932dad39_9 e :=
  met_iff check_85a1932dad39_9 e
example : tests check_85a1932dad39_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977da8bea65670
原文节选
第二条（节选）　反间谍工作应当严格遵守法定权限和程序，
办理程度核对
-/
def check_6023e6f6b01e_2 : Rule := ⟨"反间谍工作", .quality, "严格", "遵守法定权限和程序"⟩
theorem rule_6023e6f6b01e_2 (e : Evidence) :
    review check_6023e6f6b01e_2 e = .met ↔ fulfilled check_6023e6f6b01e_2 e :=
  met_iff check_6023e6f6b01e_2 e
example : tests check_6023e6f6b01e_2 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第二十三条（节选）　财政、审计、监察等部门及社会保险监督委员会应当依法对基本医疗保险基金征收、管理工作进行监督，
行动合法性核对
-/
def check_42f4603e0bfc_23 : Rule := ⟨"财政、审计、监察等部门及社会保险监督委员会", .lawful, "依法", "对基本医疗保险基金征收、管理工作进行监督"⟩
theorem rule_42f4603e0bfc_23 (e : Evidence) :
    review check_42f4603e0bfc_23 e = .met ↔ fulfilled check_42f4603e0bfc_23 e :=
  met_iff check_42f4603e0bfc_23 e
example : tests check_42f4603e0bfc_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第七条（节选）　单位和有劳动能力的适龄公民，应当积极参加全民义务植树活动。
办理程度核对
-/
def check_aeadc4615c3a_7 : Rule := ⟨"单位和有劳动能力的适龄公民，", .quality, "积极", "参加全民义务植树活动"⟩
theorem rule_aeadc4615c3a_7 (e : Evidence) :
    review check_aeadc4615c3a_7 e = .met ↔ fulfilled check_aeadc4615c3a_7 e :=
  met_iff check_aeadc4615c3a_7 e
example : tests check_aeadc4615c3a_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第十八条（节选）　绿地建设和养护责任单位应当按照城镇绿化建设和养护管理技术规范进行建设和养护管理。
行动与明示依据核对
-/
def check_aeadc4615c3a_18 : Rule := ⟨"绿地建设和养护责任单位", .reference, "按照城镇绿化建设和养护管理技术规范", "进行建设和养护管理"⟩
theorem rule_aeadc4615c3a_18 (e : Evidence) :
    review check_aeadc4615c3a_18 e = .met ↔ fulfilled check_aeadc4615c3a_18 e :=
  met_iff check_aeadc4615c3a_18 e
example : tests check_aeadc4615c3a_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第五条（节选）　国家机关、人民团体、企业事业单位、新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_efdd6ec6e3bf_5 : Rule := ⟨"国家机关、人民团体、企业事业单位、新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_efdd6ec6e3bf_5 (e : Evidence) :
    review check_efdd6ec6e3bf_5 e = .met ↔ fulfilled check_efdd6ec6e3bf_5 e :=
  met_iff check_efdd6ec6e3bf_5 e
example : tests check_efdd6ec6e3bf_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第十九条（节选）　从事数据采集、存储、清洗、开发、应用、交易、服务等大数据生产经营活动的单位（以下统称大数据生产经营单位）应当依法规范数据的采集、管理和使用，
行动合法性核对
-/
def check_9693e8ff41f2_19 : Rule := ⟨"从事数据采集、存储、清洗、开发、应用、交易、服务等大数据生产经营活动的单位（以下统称大数据生产经营单位）", .lawful, "依法", "规范数据的采集、管理和使用"⟩
theorem rule_9693e8ff41f2_19 (e : Evidence) :
    review check_9693e8ff41f2_19 e = .met ↔ fulfilled check_9693e8ff41f2_19 e :=
  met_iff check_9693e8ff41f2_19 e
example : tests check_9693e8ff41f2_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第三十一条（节选）　政务部门、大数据生产经营单位应当积极运用大数据等信息技术，
办理程度核对
-/
def check_9693e8ff41f2_31 : Rule := ⟨"政务部门、大数据生产经营单位", .quality, "积极", "运用大数据等信息技术"⟩
theorem rule_9693e8ff41f2_31 (e : Evidence) :
    review check_9693e8ff41f2_31 e = .met ↔ fulfilled check_9693e8ff41f2_31 e :=
  met_iff check_9693e8ff41f2_31 e
example : tests check_9693e8ff41f2_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第十条（节选）　未成年人的监护人应当依法对未成年人进行家庭美德和反家庭暴力教育。
行动合法性核对
-/
def check_e7f397a13336_10 : Rule := ⟨"未成年人的监护人", .lawful, "依法", "对未成年人进行家庭美德和反家庭暴力教育"⟩
theorem rule_e7f397a13336_10 (e : Evidence) :
    review check_e7f397a13336_10 e = .met ↔ fulfilled check_e7f397a13336_10 e :=
  met_iff check_e7f397a13336_10 e
example : tests check_e7f397a13336_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第二十条（节选）　学校、幼儿园、医院、养老院门前的道路及路口应当按照规范设置交通信号；
行动与明示依据核对
-/
def check_e83476478a4d_20 : Rule := ⟨"学校、幼儿园、医院、养老院门前的道路及路口", .reference, "按照规范", "设置交通信号"⟩
theorem rule_e83476478a4d_20 (e : Evidence) :
    review check_e83476478a4d_20 e = .met ↔ fulfilled check_e83476478a4d_20 e :=
  met_iff check_e83476478a4d_20 e
example : tests check_e83476478a4d_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省少数民族文化保护与开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806e79748a4
原文节选
第二十条（节选）　少数民族文化之乡和少数民族文化保护区应当积极开展少数民族文化艺术活动，
办理程度核对
-/
def check_a301548b3d4d_20 : Rule := ⟨"少数民族文化之乡和少数民族文化保护区", .quality, "积极", "开展少数民族文化艺术活动"⟩
theorem rule_a301548b3d4d_20 (e : Evidence) :
    review check_a301548b3d4d_20 e = .met ↔ fulfilled check_a301548b3d4d_20 e :=
  met_iff check_a301548b3d4d_20 e
example : tests check_a301548b3d4d_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811c69d5249
原文节选
第二十二条（节选）　体格检查的工作人员应当严格执行应征公民体格检查标准和检查办法，
办理程度核对
-/
def check_01ae8465a5f7_22 : Rule := ⟨"体格检查的工作人员", .quality, "严格", "执行应征公民体格检查标准和检查办法"⟩
theorem rule_01ae8465a5f7_22 (e : Evidence) :
    review check_01ae8465a5f7_22 e = .met ↔ fulfilled check_01ae8465a5f7_22 e :=
  met_iff check_01ae8465a5f7_22 e
example : tests check_01ae8465a5f7_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa57d63b1e
原文节选
第二十八条（节选）　在志愿服务中，因志愿服务活动组织者的过错给志愿者造成损害的，志愿服务活动的组织者应当依法承担损害赔偿责任。
行动合法性核对
-/
def check_6f1dcee04ca7_28 : Rule := ⟨"在志愿服务中，因志愿服务活动组织者的过错给志愿者造成损害的，志愿服务活动的组织者", .lawful, "依法", "承担损害赔偿责任"⟩
theorem rule_6f1dcee04ca7_28 (e : Evidence) :
    review check_6f1dcee04ca7_28 e = .met ↔ fulfilled check_6f1dcee04ca7_28 e :=
  met_iff check_6f1dcee04ca7_28 e
example : tests check_6f1dcee04ca7_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第七条（节选）　国家机关、企业事业单位、工会、共青团、妇联等人民团体、其他社会组织和公民，应当积极参与文明行为促进工作。
办理程度核对
-/
def check_d75aef215379_7 : Rule := ⟨"国家机关、企业事业单位、工会、共青团、妇联等人民团体、其他社会组织和公民，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_d75aef215379_7 (e : Evidence) :
    review check_d75aef215379_7 e = .met ↔ fulfilled check_d75aef215379_7 e :=
  met_iff check_d75aef215379_7 e
example : tests check_d75aef215379_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第二十九条（节选）　报刊、广播、电视、网络平台和手机客户端等大众传播媒体，应当积极宣传文明行为和文明行为促进工作，
办理程度核对
-/
def check_d75aef215379_29 : Rule := ⟨"报刊、广播、电视、网络平台和手机客户端等大众传播媒体，", .quality, "积极", "宣传文明行为和文明行为促进工作"⟩
theorem rule_d75aef215379_29 (e : Evidence) :
    review check_d75aef215379_29 e = .met ↔ fulfilled check_d75aef215379_29 e :=
  met_iff check_d75aef215379_29 e
example : tests check_d75aef215379_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第九条（节选）　旅游景区的开发建设，应当依法进行环境影响评价，
行动合法性核对
-/
def check_1b2cdf90fd3b_9 : Rule := ⟨"旅游景区的开发建设，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_1b2cdf90fd3b_9 (e : Evidence) :
    review check_1b2cdf90fd3b_9 e = .met ↔ fulfilled check_1b2cdf90fd3b_9 e :=
  met_iff check_1b2cdf90fd3b_9 e
example : tests check_1b2cdf90fd3b_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第十三条（节选）　旅游景区应当按照国家、行业和地方标准建设与其规模和接待能力相适应的游客中心、停车场、公共厕所、无障碍设施、应急救援等旅游配套服务和辅助设施，
行动与明示依据核对
-/
def check_1b2cdf90fd3b_13 : Rule := ⟨"旅游景区", .reference, "按照国家、行业和地方标准", "建设与其规模和接待能力相适应的游客中心、停车场、公共厕所、无障碍设施、应急救援等旅游配套服务和辅助设施"⟩
theorem rule_1b2cdf90fd3b_13 (e : Evidence) :
    review check_1b2cdf90fd3b_13 e = .met ↔ fulfilled check_1b2cdf90fd3b_13 e :=
  met_iff check_1b2cdf90fd3b_13 e
example : tests check_1b2cdf90fd3b_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省无障碍环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c02d3dec1b9a
原文节选
第十五条（节选）　公共服务场所的公共停车场应当按照无障碍设施工程建设标准设置无障碍停车位，
行动与明示依据核对
-/
def check_a5a87b670d7f_15 : Rule := ⟨"公共服务场所的公共停车场", .reference, "按照无障碍设施工程建设标准", "设置无障碍停车位"⟩
theorem rule_a5a87b670d7f_15 (e : Evidence) :
    review check_a5a87b670d7f_15 e = .met ↔ fulfilled check_a5a87b670d7f_15 e :=
  met_iff check_a5a87b670d7f_15 e
example : tests check_a5a87b670d7f_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省林长制规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c1c3578b679e
原文节选
第二十四条（节选）　有关部门对林长制办事机构转交的投诉、举报应当依法处理并及时反馈。
行动合法性核对
-/
def check_6da3d22aaf0e_24 : Rule := ⟨"有关部门对林长制办事机构转交的投诉、举报", .lawful, "依法", "处理并及时反馈"⟩
theorem rule_6da3d22aaf0e_24 (e : Evidence) :
    review check_6da3d22aaf0e_24 e = .met ↔ fulfilled check_6da3d22aaf0e_24 e :=
  met_iff check_6da3d22aaf0e_24 e
example : tests check_6da3d22aaf0e_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十八条（节选）　排污单位应当严格执行排污许可证的规定，
办理程度核对
-/
def check_92329498e39f_48 : Rule := ⟨"排污单位", .quality, "严格", "执行排污许可证的规定"⟩
theorem rule_92329498e39f_48 (e : Evidence) :
    review check_92329498e39f_48 e = .met ↔ fulfilled check_92329498e39f_48 e :=
  met_iff check_92329498e39f_48 e
example : tests check_92329498e39f_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省河长制湖长制规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af6005950846
原文节选
第十条（节选）　各级河长、湖长应当根据河湖管理保护方案列明的事项和要求，
行动与明示依据核对
-/
def check_74a952cfd2f9_10 : Rule := ⟨"各级河长、湖长", .reference, "根据河湖管理保护方案", "列明的事项和要求"⟩
theorem rule_74a952cfd2f9_10 (e : Evidence) :
    review check_74a952cfd2f9_10 e = .met ↔ fulfilled check_74a952cfd2f9_10 e :=
  met_iff check_74a952cfd2f9_10 e
example : tests check_74a952cfd2f9_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第七条（节选）　海上搜救机构成员单位应当按照职责做好海上搜救相关工作。
行动与明示依据核对
-/
def check_40a5c8f5e54a_7 : Rule := ⟨"海上搜救机构成员单位", .reference, "按照职责", "做好海上搜救相关工作"⟩
theorem rule_40a5c8f5e54a_7 (e : Evidence) :
    review check_40a5c8f5e54a_7 e = .met ↔ fulfilled check_40a5c8f5e54a_7 e :=
  met_iff check_40a5c8f5e54a_7 e
example : tests check_40a5c8f5e54a_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第二十三条（节选）　因重点工程建设确需开采的，应当依法进行专项环境影响评价，
行动合法性核对
-/
def check_cf28889c0d39_23 : Rule := ⟨"因重点工程建设确需开采的，", .lawful, "依法", "进行专项环境影响评价"⟩
theorem rule_cf28889c0d39_23 (e : Evidence) :
    review check_cf28889c0d39_23 e = .met ↔ fulfilled check_cf28889c0d39_23 e :=
  met_iff check_cf28889c0d39_23 e
example : tests check_cf28889c0d39_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第十二条（节选）　国家和本省规定列入生态保护补偿范围的重点领域，应当按照规定予以补偿。
行动与明示依据核对
-/
def check_edc8d98f497f_12 : Rule := ⟨"国家和本省规定列入生态保护补偿范围的重点领域，", .reference, "按照规定", "予以补偿"⟩
theorem rule_edc8d98f497f_12 (e : Evidence) :
    review check_edc8d98f497f_12 e = .met ↔ fulfilled check_edc8d98f497f_12 e :=
  met_iff check_edc8d98f497f_12 e
example : tests check_edc8d98f497f_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第十一条（节选）　县级以上人民政府人力资源社会保障等有关部门和单位的工作人员，在办理社会保障卡一卡通服务管理事项时，应当主动提供服务，
办理程度核对
-/
def check_9df6b84a995e_11 : Rule := ⟨"县级以上人民政府人力资源社会保障等有关部门和单位的工作人员，在办理社会保障卡一卡通服务管理事项时，", .quality, "主动", "提供服务"⟩
theorem rule_9df6b84a995e_11 (e : Evidence) :
    review check_9df6b84a995e_11 e = .met ↔ fulfilled check_9df6b84a995e_11 e :=
  met_iff check_9df6b84a995e_11 e
example : tests check_9df6b84a995e_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第十四条（节选）　设计、施工图审查、施工、监理等单位应当按照绿色专篇的要求开展相应活动。
行动与明示依据核对
-/
def check_6f95e019e52d_14 : Rule := ⟨"设计、施工图审查、施工、监理等单位", .reference, "按照绿色专篇的要求", "开展相应活动"⟩
theorem rule_6f95e019e52d_14 (e : Evidence) :
    review check_6f95e019e52d_14 e = .met ↔ fulfilled check_6f95e019e52d_14 e :=
  met_iff check_6f95e019e52d_14 e
example : tests check_6f95e019e52d_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十五条（节选）　从事商业贸易、服务的单位和个人，必须按配备规范配置能满足商业、贸易及服务要求的计量器具，
行动与明示依据核对
-/
def check_80853f44d315_15 : Rule := ⟨"从事商业贸易、服务的单位和个人，", .reference, "按配备规范", "配置能满足商业、贸易及服务要求的计量器具"⟩
theorem rule_80853f44d315_15 (e : Evidence) :
    review check_80853f44d315_15 e = .met ↔ fulfilled check_80853f44d315_15 e :=
  met_iff check_80853f44d315_15 e
example : tests check_80853f44d315_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

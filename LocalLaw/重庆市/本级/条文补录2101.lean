import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第二十五条（节选）　区县（自治县）人民政府可以建立外出本土人才信息库，打造返乡创业园，吸引外出人才返乡创新创业。
许可条件与完整事项
-/
def check_50f12768379e_25 : Rule := ⟨.may, none, some "区县（自治县）人民政府", .none, "建立外出本土人才信息库，打造返乡创业园，吸引外出人才返乡创新创业"⟩
theorem rule_50f12768379e_25 (e : Evidence) :
    review check_50f12768379e_25 e = .allowed ↔ established check_50f12768379e_25 e :=
  established_iff check_50f12768379e_25 e
example : tests check_50f12768379e_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第十五条（节选）　代表人数较多的，可以分组审议，再进行大会表决。
许可条件与完整事项
-/
def check_2469a33f4d6e_15 : Rule := ⟨.may, some "代表人数较多的", none, .none, "分组审议，再进行大会表决"⟩
theorem rule_2469a33f4d6e_15 (e : Evidence) :
    review check_2469a33f4d6e_15 e = .allowed ↔ established check_2469a33f4d6e_15 e :=
  established_iff check_2469a33f4d6e_15 e
example : tests check_2469a33f4d6e_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十二条（节选）　主席团可以作出是否接受其辞职的决定。
许可条件与完整事项
-/
def check_2469a33f4d6e_32 : Rule := ⟨.may, none, some "主席团", .none, "作出是否接受其辞职的决定"⟩
theorem rule_2469a33f4d6e_32 (e : Evidence) :
    review check_2469a33f4d6e_32 e = .allowed ↔ established check_2469a33f4d6e_32 e :=
  established_iff check_2469a33f4d6e_32 e
example : tests check_2469a33f4d6e_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会代表建议批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820c870626c
原文节选
第三十二条（节选）　市人民代表大会常务委员会主任会议可以每年选取若干事关改革发展稳定和人民群众普遍关心的重大问题、代表反映比较集中的建议、批评和意见，决定进行重点督办。
许可条件与完整事项
-/
def check_4dde4c1cf394_32 : Rule := ⟨.may, none, some "市人民代表大会常务委员会主任会议", .none, "每年选取若干事关改革发展稳定和人民群众普遍关心的重大问题、代表反映比较集中的建议、批评和意见，决定进行重点督办"⟩
theorem rule_4dde4c1cf394_32 (e : Evidence) :
    review check_4dde4c1cf394_32 e = .allowed ↔ established check_4dde4c1cf394_32 e :=
  established_iff check_4dde4c1cf394_32 e
example : tests check_4dde4c1cf394_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第七条（节选）　主任会议在通过年度重大事项议题计划前，可以采取公开征集议题等形式，广泛听取人大代表、社会各界和广大市民的意见。
许可条件与方式
-/
def check_2fd623423ffc_7 : Rule := ⟨.may, some "主任会议在通过年度重大事项议题计划前", none, .method "采取公开征集议题等形式", "广泛听取人大代表、社会各界和广大市民的意见"⟩
theorem rule_2fd623423ffc_7 (e : Evidence) :
    review check_2fd623423ffc_7 e = .allowed ↔ established check_2fd623423ffc_7 e :=
  established_iff check_2fd623423ffc_7 e
example : tests check_2fd623423ffc_7 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第二十四条（节选）　主任会议根据工作需要，可以委托常委会的工作机构、办事机构起草议案草案，并向常委会会议作说明。
许可条件与完整事项
-/
def check_e4757f3902c2_24 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常委会的工作机构、办事机构起草议案草案，并向常委会会议作说明"⟩
theorem rule_e4757f3902c2_24 (e : Evidence) :
    review check_e4757f3902c2_24 e = .allowed ↔ established check_e4757f3902c2_24 e :=
  established_iff check_e4757f3902c2_24 e
example : tests check_e4757f3902c2_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十条（节选）　常委会可以组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议或决定。
许可条件与完整事项
-/
def check_e4757f3902c2_30 : Rule := ⟨.may, none, some "常委会", .none, "组织关于特定问题的调查委员会，并根据调查委员会的报告，作出相应的决议或决定"⟩
theorem rule_e4757f3902c2_30 (e : Evidence) :
    review check_e4757f3902c2_30 e = .allowed ↔ established check_e4757f3902c2_30 e :=
  established_iff check_e4757f3902c2_30 e
example : tests check_e4757f3902c2_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十三条（节选）　主任会议可以决定对履职情况等报告开展满意度测评。
许可条件与完整事项
-/
def check_e4757f3902c2_33 : Rule := ⟨.may, none, some "主任会议", .none, "决定对履职情况等报告开展满意度测评"⟩
theorem rule_e4757f3902c2_33 (e : Evidence) :
    review check_e4757f3902c2_33 e = .allowed ↔ established check_e4757f3902c2_33 e :=
  established_iff check_e4757f3902c2_33 e
example : tests check_e4757f3902c2_33 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第三十六条（节选）　常委会可以围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，召开联组会议、分组会议，进行专题询问。
许可条件与完整事项
-/
def check_e4757f3902c2_36 : Rule := ⟨.may, none, some "常委会", .none, "围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，召开联组会议、分组会议，进行专题询问"⟩
theorem rule_e4757f3902c2_36 (e : Evidence) :
    review check_e4757f3902c2_36 e = .allowed ↔ established check_e4757f3902c2_36 e :=
  established_iff check_e4757f3902c2_36 e
example : tests check_e4757f3902c2_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第十条（节选）　代表团可以分设若干代表小组，小组召集人由代表小组会议推选。
许可条件与完整事项
-/
def check_d51fe30272d4_10 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，小组召集人由代表小组会议推选"⟩
theorem rule_d51fe30272d4_10 (e : Evidence) :
    review check_d51fe30272d4_10 e = .allowed ↔ established check_d51fe30272d4_10 e :=
  established_iff check_d51fe30272d4_10 e
example : tests check_d51fe30272d4_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第二十四条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_d51fe30272d4_24 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_d51fe30272d4_24 (e : Evidence) :
    review check_d51fe30272d4_24 e = .allowed ↔ established check_d51fe30272d4_24 e :=
  established_iff check_d51fe30272d4_24 e
example : tests check_d51fe30272d4_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第三十四条（节选）　提出议案的代表半数以上对议案审议意见的报告有异议的，可以在主席团最后一次会议召开的两小时前，向主席团书面提出复议要求。
许可条件与完整事项
-/
def check_d51fe30272d4_34 : Rule := ⟨.may, some "提出议案的代表半数以上对议案审议意见的报告有异议的", none, .none, "在主席团最后一次会议召开的两小时前，向主席团书面提出复议要求"⟩
theorem rule_d51fe30272d4_34 (e : Evidence) :
    review check_d51fe30272d4_34 e = .allowed ↔ established check_d51fe30272d4_34 e :=
  established_iff check_d51fe30272d4_34 e
example : tests check_d51fe30272d4_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第四十条（节选）　市人民政府根据工作的实际情况，可以建议市人大常委会将市人民政府其他重要专项工作报告列入市人民代表大会会议议程草案，提请市人民代表大会会议审议。
许可条件与完整事项
-/
def check_d51fe30272d4_40 : Rule := ⟨.may, some "市人民政府根据工作的实际情况", none, .none, "建议市人大常委会将市人民政府其他重要专项工作报告列入市人民代表大会会议议程草案，提请市人民代表大会会议审议"⟩
theorem rule_d51fe30272d4_40 (e : Evidence) :
    review check_d51fe30272d4_40 e = .allowed ↔ established check_d51fe30272d4_40 e :=
  established_iff check_d51fe30272d4_40 e
example : tests check_d51fe30272d4_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十六条（节选）　企业可以通过国家企业信用信息公示系统进行公告，公告时限为二十日。
许可条件与完整事项
-/
def check_f5a18c8da102_36 : Rule := ⟨.may, none, some "企业", .none, "通过国家企业信用信息公示系统进行公告，公告时限为二十日"⟩
theorem rule_f5a18c8da102_36 (e : Evidence) :
    review check_f5a18c8da102_36 e = .allowed ↔ established check_f5a18c8da102_36 e :=
  established_iff check_f5a18c8da102_36 e
example : tests check_f5a18c8da102_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第七十七条（节选）　市、区县（自治县）人民政府可以建立优化营商环境监督员制度，邀请企业经营者、人大代表、政协委员、专家学者和群众代表等担任监督员，对营商环境进行社会监督。
许可条件与完整事项
-/
def check_f5a18c8da102_77 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .none, "建立优化营商环境监督员制度，邀请企业经营者、人大代表、政协委员、专家学者和群众代表等担任监督员，对营商环境进行社会监督"⟩
theorem rule_f5a18c8da102_77 (e : Evidence) :
    review check_f5a18c8da102_77 e = .allowed ↔ established check_f5a18c8da102_77 e :=
  established_iff check_f5a18c8da102_77 e
example : tests check_f5a18c8da102_77 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市促进开放条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128063ca947ee
原文节选
第七条（节选）　市、区县（自治县）人民政府可以根据需要，确定相关工作机构，履行开放工作综合协调和监督职能。
许可条件与完整事项
-/
def check_6021afe05ab6_7 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .none, "根据需要，确定相关工作机构，履行开放工作综合协调和监督职能"⟩
theorem rule_6021afe05ab6_7 (e : Evidence) :
    review check_6021afe05ab6_7 e = .allowed ↔ established check_6021afe05ab6_7 e :=
  established_iff check_6021afe05ab6_7 e
example : tests check_6021afe05ab6_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市信访条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172ca6ee70f0a57
原文节选
第九条（节选）　国家机关根据工作需要，可以邀请人大代表、政协委员，组织相关社会团体、专家、学者、律师和法律服务工作者、心理咨询师、社会志愿者等参与信访工作，为信访人提供专业咨询服务。
许可条件与完整事项
-/
def check_1c2cf33144fc_9 : Rule := ⟨.may, some "国家机关根据工作需要", none, .none, "邀请人大代表、政协委员，组织相关社会团体、专家、学者、律师和法律服务工作者、心理咨询师、社会志愿者等参与信访工作，为信访人提供专业咨询服务"⟩
theorem rule_1c2cf33144fc_9 (e : Evidence) :
    review check_1c2cf33144fc_9 e = .allowed ↔ established check_1c2cf33144fc_9 e :=
  established_iff check_1c2cf33144fc_9 e
example : tests check_1c2cf33144fc_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1380a4fe0148
原文节选
第十七条（节选）　市、区县（自治县）人民政府可以根据实际情况，建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点，加快农业机械化新机具、新技术的引进、试验、示范和推广。
许可条件与依据
-/
def check_546193f402a3_17 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "根据实际情况", "建立农业机械化示范基地，并鼓励农业机械生产者、经营者等建立农业机械示范点，加快农业机械化新机具、新技术的引进、试验、示范和推广"⟩
theorem rule_546193f402a3_17 (e : Evidence) :
    review check_546193f402a3_17 e = .allowed ↔ established check_546193f402a3_17 e :=
  established_iff check_546193f402a3_17 e
example : tests check_546193f402a3_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4ab61f7e43e2
原文节选
第二十条（节选）　司法鉴定机构可以根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人在相应司法鉴定业务范围内开展工作。
许可条件与完整事项
-/
def check_7ec003e486ca_20 : Rule := ⟨.may, none, some "司法鉴定机构", .none, "根据司法鉴定业务需要聘用司法鉴定人助理，辅助司法鉴定人在相应司法鉴定业务范围内开展工作"⟩
theorem rule_7ec003e486ca_20 (e : Evidence) :
    review check_7ec003e486ca_20 e = .allowed ↔ established check_7ec003e486ca_20 e :=
  established_iff check_7ec003e486ca_20 e
example : tests check_7ec003e486ca_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181ad5a94a56962
原文节选
第十九条（节选）　根据需要，可以安排有关被提名人员在人大常委会的全体会议上作任前表态发言。
许可条件与完整事项
-/
def check_d247b3f1c772_19 : Rule := ⟨.may, some "根据需要", none, .none, "安排有关被提名人员在人大常委会的全体会议上作任前表态发言"⟩
theorem rule_d247b3f1c772_19 (e : Evidence) :
    review check_d247b3f1c772_19 e = .allowed ↔ established check_d247b3f1c772_19 e :=
  established_iff check_d247b3f1c772_19 e
example : tests check_d247b3f1c772_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第二十二条（节选）　根据工作需要，可以对规范性文件进行联合审查。
许可条件与完整事项
-/
def check_db50c4654fe3_22 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件进行联合审查"⟩
theorem rule_db50c4654fe3_22 (e : Evidence) :
    review check_db50c4654fe3_22 e = .allowed ↔ established check_db50c4654fe3_22 e :=
  established_iff check_db50c4654fe3_22 e
example : tests check_db50c4654fe3_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第四十九条（节选）　人大常委会可以采取成立备案审查工作领导小组、召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作，加强工作联系和指导。
许可条件与方式
-/
def check_db50c4654fe3_49 : Rule := ⟨.may, none, some "人大常委会", .method "采取成立备案审查工作领导小组、召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式", "定期研究和部署备案审查工作，加强工作联系和指导"⟩
theorem rule_db50c4654fe3_49 (e : Evidence) :
    review check_db50c4654fe3_49 e = .allowed ↔ established check_db50c4654fe3_49 e :=
  established_iff check_db50c4654fe3_49 e
example : tests check_db50c4654fe3_49 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5ccf3403752
原文节选
第五十七条（节选）　监察委员会、人民法院、人民检察院在办理案件中认为有关规范性文件不合法的，可以向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会。
许可条件与完整事项
-/
def check_db50c4654fe3_57 : Rule := ⟨.may, some "监察委员会、人民法院、人民检察院在办理案件中认为有关规范性文件不合法的", none, .none, "向制定机关提出监察建议、司法建议、检察建议，并抄送接受规范性文件备案的人大常委会"⟩
theorem rule_db50c4654fe3_57 (e : Evidence) :
    review check_db50c4654fe3_57 e = .allowed ↔ established check_db50c4654fe3_57 e :=
  established_iff check_db50c4654fe3_57 e
example : tests check_db50c4654fe3_57 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五条（节选）　区县（自治县）房屋征收部门可以委托房屋征收实施单位承担房屋征收与补偿的具体工作，对其在委托范围内实施的行为后果依法承担法律责任。
许可条件与完整事项
-/
def check_5ece454ddfa6_5 : Rule := ⟨.may, none, some "区县（自治县）房屋征收部门", .none, "委托房屋征收实施单位承担房屋征收与补偿的具体工作，对其在委托范围内实施的行为后果依法承担法律责任"⟩
theorem rule_5ece454ddfa6_5 (e : Evidence) :
    review check_5ece454ddfa6_5 e = .allowed ↔ established check_5ece454ddfa6_5 e :=
  established_iff check_5ece454ddfa6_5 e
example : tests check_5ece454ddfa6_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501918c7f30217e34
原文节选
第十二条（节选）　市、区县（自治县）人民政府在编制国土空间规划时，可以统筹城市园林绿地、山体、水系、林地、耕地、园地、草地、湿地等自然资源，按照区位和需求合理规划布局一定的应急避险、文教体育、休闲游憩、公共卫生、生态康养等功能设施，构建有机融合、一体化的绿色空间。
许可条件与完整事项
-/
def check_22e4e7aa1373_12 : Rule := ⟨.may, some "市、区县（自治县）人民政府在编制国土空间规划时", none, .none, "统筹城市园林绿地、山体、水系、林地、耕地、园地、草地、湿地等自然资源，按照区位和需求合理规划布局一定的应急避险、文教体育、休闲游憩、公共卫生、生态康养等功能设施，构建有机融合、一体化的绿色空间"⟩
theorem rule_22e4e7aa1373_12 (e : Evidence) :
    review check_22e4e7aa1373_12 e = .allowed ↔ established check_22e4e7aa1373_12 e :=
  established_iff check_22e4e7aa1373_12 e
example : tests check_22e4e7aa1373_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第十一条（节选）　立法规划和年度立法计划制定后，主任会议可以根据各方面的意见进行部分调整并向社会公布。
许可条件与完整事项
-/
def check_6e1533977beb_11 : Rule := ⟨.may, some "立法规划和年度立法计划制定后", some "主任会议", .none, "根据各方面的意见进行部分调整并向社会公布"⟩
theorem rule_6e1533977beb_11 (e : Evidence) :
    review check_6e1533977beb_11 e = .allowed ↔ established check_6e1533977beb_11 e :=
  established_iff check_6e1533977beb_11 e
example : tests check_6e1533977beb_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第二十七条（节选）　市人民代表大会专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_6e1533977beb_27 : Rule := ⟨.may, some "市人民代表大会专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_6e1533977beb_27 (e : Evidence) :
    review check_6e1533977beb_27 e = .allowed ↔ established check_6e1533977beb_27 e :=
  established_iff check_6e1533977beb_27 e
example : tests check_6e1533977beb_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68fdd1964c30
原文节选
第七十八条（节选）　自治县人民代表大会根据区域协调发展的需要，可以与有关民族自治地方的人民代表大会建立协同立法工作机制。
许可条件与完整事项
-/
def check_6e1533977beb_78 : Rule := ⟨.may, some "自治县人民代表大会根据区域协调发展的需要", none, .none, "与有关民族自治地方的人民代表大会建立协同立法工作机制"⟩
theorem rule_6e1533977beb_78 (e : Evidence) :
    review check_6e1533977beb_78 e = .allowed ↔ established check_6e1533977beb_78 e :=
  established_iff check_6e1533977beb_78 e
example : tests check_6e1533977beb_78 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba31a0406238
原文节选
第七十四条（节选）　设立了综合执法机构的，可以由综合执法机构统一查处。
许可条件与完整事项
-/
def check_be7bfb6ca5d0_74 : Rule := ⟨.may, some "设立了综合执法机构的", none, .none, "由综合执法机构统一查处"⟩
theorem rule_be7bfb6ca5d0_74 (e : Evidence) :
    review check_be7bfb6ca5d0_74 e = .allowed ↔ established check_be7bfb6ca5d0_74 e :=
  established_iff check_be7bfb6ca5d0_74 e
example : tests check_be7bfb6ca5d0_74 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十八条（节选）　受委托的基层法律服务工作者自案件被受理之日起，有权查阅、摘抄和复制与案件有关的材料。
行使条件与完整事项
-/
def check_6ddbca4bca15_18 : Rule := ⟨.right, some "受委托的基层法律服务工作者自案件被受理之日起", none, .none, "查阅、摘抄和复制与案件有关的材料"⟩
theorem rule_6ddbca4bca15_18 (e : Evidence) :
    review check_6ddbca4bca15_18 e = .entitled ↔ established check_6ddbca4bca15_18 e :=
  established_iff check_6ddbca4bca15_18 e
example : tests check_6ddbca4bca15_18 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第九条（节选）　市人民政府根据大气环境质量标准和本市经济、技术条件，可以制定大气污染物排放标准。
许可条件与完整事项
-/
def check_01c5111672d9_9 : Rule := ⟨.may, some "市人民政府根据大气环境质量标准和本市经济、技术条件", none, .none, "制定大气污染物排放标准"⟩
theorem rule_01c5111672d9_9 (e : Evidence) :
    review check_01c5111672d9_9 e = .allowed ↔ established check_01c5111672d9_9 e :=
  established_iff check_01c5111672d9_9 e
example : tests check_01c5111672d9_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市大综合一体化行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193999e47e526e1
原文节选
第十六条（节选）　多个行政执法机关对同类市场主体实施监管的，可以创新执法方式，对执法事项、监管规则等进行综合集成，提高执法效能。
许可条件与完整事项
-/
def check_e4b13ef22c8d_16 : Rule := ⟨.may, some "多个行政执法机关对同类市场主体实施监管的", none, .none, "创新执法方式，对执法事项、监管规则等进行综合集成，提高执法效能"⟩
theorem rule_e4b13ef22c8d_16 (e : Evidence) :
    review check_e4b13ef22c8d_16 e = .allowed ↔ established check_e4b13ef22c8d_16 e :=
  established_iff check_e4b13ef22c8d_16 e
example : tests check_e4b13ef22c8d_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第二十九条（节选）　代表可以根据安排，按照地域、领域以及便于组织和开展活动的原则等组成代表小组。
许可条件与完整事项
-/
def check_a75e051f3c19_29 : Rule := ⟨.may, none, some "代表", .none, "根据安排，按照地域、领域以及便于组织和开展活动的原则等组成代表小组"⟩
theorem rule_a75e051f3c19_29 (e : Evidence) :
    review check_a75e051f3c19_29 e = .allowed ↔ established check_a75e051f3c19_29 e :=
  established_iff check_a75e051f3c19_29 e
example : tests check_a75e051f3c19_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第六十四条（节选）　市、区县（自治县）人民代表大会常务委员会主任会议可以围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见。
许可条件与完整事项
-/
def check_a75e051f3c19_64 : Rule := ⟨.may, none, some "市、区县（自治县）人民代表大会常务委员会主任会议", .none, "围绕经济社会发展和关系人民群众切身利益、社会普遍关注的问题，确定重点督促办理的代表建议、批评和意见"⟩
theorem rule_a75e051f3c19_64 (e : Evidence) :
    review check_a75e051f3c19_64 e = .allowed ↔ established check_a75e051f3c19_64 e :=
  established_iff check_a75e051f3c19_64 e
example : tests check_a75e051f3c19_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第三十条（节选）　新迁入而未在其他地方登记过的，可以进行选民登记，补发选民证，参加本选区选举。
许可条件与完整事项
-/
def check_2a1150c521ab_30 : Rule := ⟨.may, some "新迁入而未在其他地方登记过的", none, .none, "进行选民登记，补发选民证，参加本选区选举"⟩
theorem rule_2a1150c521ab_30 (e : Evidence) :
    review check_2a1150c521ab_30 e = .allowed ↔ established check_2a1150c521ab_30 e :=
  established_iff check_2a1150c521ab_30 e
example : tests check_2a1150c521ab_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca0a1ebc7ee7
原文节选
第六十一条（节选）　市和区县（自治县）人民代表大会闭会期间，可以由本级人民代表大会常务委员会补选上一级人民代表大会代表。
许可条件与完整事项
-/
def check_2a1150c521ab_61 : Rule := ⟨.may, some "市和区县（自治县）人民代表大会闭会期间", none, .none, "由本级人民代表大会常务委员会补选上一级人民代表大会代表"⟩
theorem rule_2a1150c521ab_61 (e : Evidence) :
    review check_2a1150c521ab_61 e = .allowed ↔ established check_2a1150c521ab_61 e :=
  established_iff check_2a1150c521ab_61 e
example : tests check_2a1150c521ab_61 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第十八条（节选）　公共文化设施管理单位可以根据设施的功能、用途，制定高于基本服务规范的服务标准并向社会公布，接受社会监督。
许可条件与完整事项
-/
def check_e5e70d0fa486_18 : Rule := ⟨.may, none, some "公共文化设施管理单位", .none, "根据设施的功能、用途，制定高于基本服务规范的服务标准并向社会公布，接受社会监督"⟩
theorem rule_e5e70d0fa486_18 (e : Evidence) :
    review check_e5e70d0fa486_18 e = .allowed ↔ established check_e5e70d0fa486_18 e :=
  established_iff check_e5e70d0fa486_18 e
example : tests check_e5e70d0fa486_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第二十一条（节选）　主任会议可以决定在人大常委会举行会议前将报告交人大有关专门委员会审议。
许可条件与完整事项
-/
def check_5da8a2c44507_21 : Rule := ⟨.may, none, some "主任会议", .none, "决定在人大常委会举行会议前将报告交人大有关专门委员会审议"⟩
theorem rule_5da8a2c44507_21 (e : Evidence) :
    review check_5da8a2c44507_21 e = .allowed ↔ established check_5da8a2c44507_21 e :=
  established_iff check_5da8a2c44507_21 e
example : tests check_5da8a2c44507_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第三十三条（节选）　市人大常委会根据需要，可以与区县（自治县）人大常委会联动开展执法检查。
许可条件与完整事项
-/
def check_5da8a2c44507_33 : Rule := ⟨.may, some "市人大常委会根据需要", none, .none, "与区县（自治县）人大常委会联动开展执法检查"⟩
theorem rule_5da8a2c44507_33 (e : Evidence) :
    review check_5da8a2c44507_33 e = .allowed ↔ established check_5da8a2c44507_33 e :=
  established_iff check_5da8a2c44507_33 e
example : tests check_5da8a2c44507_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十六条（节选）　主任会议可以向本级人大常委会提议组织关于特定问题的调查委员会，提请人大常委会审议。
许可条件与完整事项
-/
def check_5da8a2c44507_56 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人大常委会提议组织关于特定问题的调查委员会，提请人大常委会审议"⟩
theorem rule_5da8a2c44507_56 (e : Evidence) :
    review check_5da8a2c44507_56 e = .allowed ↔ established check_5da8a2c44507_56 e :=
  established_iff check_5da8a2c44507_56 e
example : tests check_5da8a2c44507_56 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第五十九条（节选）　特定问题调查委员会可以听取有关单位负责人的汇报，调阅有关案卷和材料，询问有关人员，组织听证、论证和必要的技术鉴定等。
许可条件与完整事项
-/
def check_5da8a2c44507_59 : Rule := ⟨.may, none, some "特定问题调查委员会", .none, "听取有关单位负责人的汇报，调阅有关案卷和材料，询问有关人员，组织听证、论证和必要的技术鉴定等"⟩
theorem rule_5da8a2c44507_59 (e : Evidence) :
    review check_5da8a2c44507_59 e = .allowed ↔ established check_5da8a2c44507_59 e :=
  established_iff check_5da8a2c44507_59 e
example : tests check_5da8a2c44507_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d752818ee5b63
原文节选
第六十六条（节选）　主任会议可以向人大常委会提出对本办法第六十四条所列国家机关工作人员的撤职案，提请人大常委会会议审议。
许可条件与完整事项
-/
def check_5da8a2c44507_66 : Rule := ⟨.may, none, some "主任会议", .none, "向人大常委会提出对本办法第六十四条所列国家机关工作人员的撤职案，提请人大常委会会议审议"⟩
theorem rule_5da8a2c44507_66 (e : Evidence) :
    review check_5da8a2c44507_66 e = .allowed ↔ established check_5da8a2c44507_66 e :=
  established_iff check_5da8a2c44507_66 e
example : tests check_5da8a2c44507_66 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市实施《中华人民共和国国家赔偿法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285868bc17bd
原文节选
第三十二条（节选）　人民法院受理行政赔偿案件后，可以根据赔偿请求人的请求，责令赔偿义务机关先行垫付必需的医药费、丧葬费。
许可条件与完整事项
-/
def check_c9128369c006_32 : Rule := ⟨.may, some "人民法院受理行政赔偿案件后", none, .none, "根据赔偿请求人的请求，责令赔偿义务机关先行垫付必需的医药费、丧葬费"⟩
theorem rule_c9128369c006_32 (e : Evidence) :
    review check_c9128369c006_32 e = .allowed ↔ established check_c9128369c006_32 e :=
  established_iff check_c9128369c006_32 e
example : tests check_c9128369c006_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第十四条（节选）　审计机关根据工作需要，可以聘请具有与审计事项相关专业知识的人员参加审计工作，加强对被聘请人员的业务指导和管理，并对其工作结果负责。
许可条件与完整事项
-/
def check_81c1be8200d1_14 : Rule := ⟨.may, some "审计机关根据工作需要", none, .none, "聘请具有与审计事项相关专业知识的人员参加审计工作，加强对被聘请人员的业务指导和管理，并对其工作结果负责"⟩
theorem rule_81c1be8200d1_14 (e : Evidence) :
    review check_81c1be8200d1_14 e = .allowed ↔ established check_81c1be8200d1_14 e :=
  established_iff check_81c1be8200d1_14 e
example : tests check_81c1be8200d1_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b47344b4f79d7
原文节选
第二十七条（节选）　审计机关根据工作需要，可以要求有关部门、单位协同开展数据归集和整理。
许可条件与完整事项
-/
def check_81c1be8200d1_27 : Rule := ⟨.may, some "审计机关根据工作需要", none, .none, "要求有关部门、单位协同开展数据归集和整理"⟩
theorem rule_81c1be8200d1_27 (e : Evidence) :
    review check_81c1be8200d1_27 e = .allowed ↔ established check_81c1be8200d1_27 e :=
  established_iff check_81c1be8200d1_27 e
example : tests check_81c1be8200d1_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十条（节选）　区域、行业工会组织可以代表职工与相应的企业代表组织进行平等协商，签订区域、行业集体合同。
许可条件与完整事项
-/
def check_bbaa37f8d789_20 : Rule := ⟨.may, none, some "区域、行业工会组织", .none, "代表职工与相应的企业代表组织进行平等协商，签订区域、行业集体合同"⟩
theorem rule_bbaa37f8d789_20 (e : Evidence) :
    review check_bbaa37f8d789_20 e = .allowed ↔ established check_bbaa37f8d789_20 e :=
  established_iff check_bbaa37f8d789_20 e
example : tests check_bbaa37f8d789_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
原文节选
第二十七条（节选）　对处理不当的，工会有权要求重新处理。
行使条件与完整事项
-/
def check_bbaa37f8d789_27 : Rule := ⟨.right, some "对处理不当的", some "工会", .none, "要求重新处理"⟩
theorem rule_bbaa37f8d789_27 (e : Evidence) :
    review check_bbaa37f8d789_27 e = .entitled ↔ established check_bbaa37f8d789_27 e :=
  established_iff check_bbaa37f8d789_27 e
example : tests check_bbaa37f8d789_27 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第四十条（节选）　市、区县（自治县）人民政府可以按照产业集群、优势互补、协作联动、市场导向、利益共享的原则，与其他地区人民政府共建跨区域合作平台。
许可条件与依据
-/
def check_319d75fe0530_40 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "按照产业集群、优势互补、协作联动、市场导向、利益共享的原则", "与其他地区人民政府共建跨区域合作平台"⟩
theorem rule_319d75fe0530_40 (e : Evidence) :
    review check_319d75fe0530_40 e = .allowed ↔ established check_319d75fe0530_40 e :=
  established_iff check_319d75fe0530_40 e
example : tests check_319d75fe0530_40 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第十八条（节选）　志愿服务组织可以根据自身条件和实际需要，为志愿者办理相应的保险。
许可条件与依据
-/
def check_b0e86174e2ee_18 : Rule := ⟨.may, none, some "志愿服务组织", .basis "根据自身条件和实际需要", "为志愿者办理相应的保险"⟩
theorem rule_b0e86174e2ee_18 (e : Evidence) :
    review check_b0e86174e2ee_18 e = .allowed ↔ established check_b0e86174e2ee_18 e :=
  established_iff check_b0e86174e2ee_18 e
example : tests check_b0e86174e2ee_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第二十七条（节选）　各级人民政府可以通过购买公共服务的方式，支持志愿服务组织开展志愿服务活动。
许可条件与方式
-/
def check_b0e86174e2ee_27 : Rule := ⟨.may, none, some "各级人民政府", .method "通过购买公共服务的方式", "支持志愿服务组织开展志愿服务活动"⟩
theorem rule_b0e86174e2ee_27 (e : Evidence) :
    review check_b0e86174e2ee_27 e = .allowed ↔ established check_b0e86174e2ee_27 e :=
  established_iff check_b0e86174e2ee_27 e
example : tests check_b0e86174e2ee_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市慈善条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018281baf9452d84
原文节选
第二十六条（节选）　慈善组织可以采取发放捐赠证书、纪念徽标、纪念牌匾等方式，对参与慈善活动的自然人、法人和非法人组织给予褒扬。
许可条件与方式
-/
def check_ebebb7db639a_26 : Rule := ⟨.may, none, some "慈善组织", .method "采取发放捐赠证书、纪念徽标、纪念牌匾等方式", "对参与慈善活动的自然人、法人和非法人组织给予褒扬"⟩
theorem rule_ebebb7db639a_26 (e : Evidence) :
    review check_ebebb7db639a_26 e = .allowed ↔ established check_ebebb7db639a_26 e :=
  established_iff check_ebebb7db639a_26 e
example : tests check_ebebb7db639a_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十八条（节选）　招标人可以发布一定时期内的招标计划，供潜在投标人知悉和进行投标准备。
许可条件与完整事项
-/
def check_52e643524797_18 : Rule := ⟨.may, none, some "招标人", .none, "发布一定时期内的招标计划，供潜在投标人知悉和进行投标准备"⟩
theorem rule_52e643524797_18 (e : Evidence) :
    review check_52e643524797_18 e = .allowed ↔ established check_52e643524797_18 e :=
  established_iff check_52e643524797_18 e
example : tests check_52e643524797_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de117b05b2b21
原文节选
第四条（节选）　区县（自治县）人民政府可以根据工作需要，建立标准化协调机制，统筹协调本行政区域内标准化工作重大事项。
许可条件与依据
-/
def check_3439c55e06f6_4 : Rule := ⟨.may, none, some "区县（自治县）人民政府", .basis "根据工作需要", "建立标准化协调机制，统筹协调本行政区域内标准化工作重大事项"⟩
theorem rule_3439c55e06f6_4 (e : Evidence) :
    review check_3439c55e06f6_4 e = .allowed ↔ established check_3439c55e06f6_4 e :=
  established_iff check_3439c55e06f6_4 e
example : tests check_3439c55e06f6_4 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb72cee30f00
原文节选
第三十二条（节选）　区县（自治县）人民政府可以发布命令，划定森林高火险区。
许可条件与完整事项
-/
def check_d4537728a74d_32 : Rule := ⟨.may, none, some "区县（自治县）人民政府", .none, "发布命令，划定森林高火险区"⟩
theorem rule_d4537728a74d_32 (e : Evidence) :
    review check_d4537728a74d_32 e = .allowed ↔ established check_d4537728a74d_32 e :=
  established_iff check_d4537728a74d_32 e
example : tests check_d4537728a74d_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad4cadc5d4e
原文节选
第十二条（节选）　市、区县（自治县）人民政府可以根据依法批准的江河湖库的流域水生态环境保护规划，制定本行政区域的水生态环境保护规划并组织实施。
许可条件与依据
-/
def check_a2ce1adef102_12 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "根据依法批准的江河湖库的流域水生态环境保护规划", "制定本行政区域的水生态环境保护规划并组织实施"⟩
theorem rule_a2ce1adef102_12 (e : Evidence) :
    review check_a2ce1adef102_12 e = .allowed ↔ established check_a2ce1adef102_12 e :=
  established_iff check_a2ce1adef102_12 e
example : tests check_a2ce1adef102_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十条（节选）　水路运输经营者可以委托船舶代理、水路旅客运输代理、水路货物运输代理业务的经营者，代办船舶进出港手续等港口业务，代为签订运输合同，代办旅客、货物承揽业务以及其他水路运输代理业务。
许可条件与完整事项
-/
def check_fe14586dbbc0_30 : Rule := ⟨.may, none, some "水路运输经营者", .none, "委托船舶代理、水路旅客运输代理、水路货物运输代理业务的经营者，代办船舶进出港手续等港口业务，代为签订运输合同，代办旅客、货物承揽业务以及其他水路运输代理业务"⟩
theorem rule_fe14586dbbc0_30 (e : Evidence) :
    review check_fe14586dbbc0_30 e = .allowed ↔ established check_fe14586dbbc0_30 e :=
  established_iff check_fe14586dbbc0_30 e
example : tests check_fe14586dbbc0_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b20616af124e
原文节选
第十七条（节选）　申请人可以通过线上渠道提出法律援助申请，查询办理情况，进行满意度评价。
许可条件与完整事项
-/
def check_f6e3715d753a_17 : Rule := ⟨.may, none, some "申请人", .none, "通过线上渠道提出法律援助申请，查询办理情况，进行满意度评价"⟩
theorem rule_f6e3715d753a_17 (e : Evidence) :
    review check_f6e3715d753a_17 e = .allowed ↔ established check_f6e3715d753a_17 e :=
  established_iff check_f6e3715d753a_17 e
example : tests check_f6e3715d753a_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第九条（节选）　消费者有权对侵害消费者合法权益的行为和国家机关及其工作人员在保护消费者合法权益工作中的违法失职行为，向有关部门申诉、检举和控告。
行使条件与完整事项
-/
def check_04601ef9c3f2_9 : Rule := ⟨.right, none, some "消费者", .none, "对侵害消费者合法权益的行为和国家机关及其工作人员在保护消费者合法权益工作中的违法失职行为，向有关部门申诉、检举和控告"⟩
theorem rule_04601ef9c3f2_9 (e : Evidence) :
    review check_04601ef9c3f2_9 e = .entitled ↔ established check_04601ef9c3f2_9 e :=
  established_iff check_04601ef9c3f2_9 e
example : tests check_04601ef9c3f2_9 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十一条（节选）　市、区县（自治县）人民政府可以根据经济发展和公共消防安全需要，合理规划建设小型消防站。
许可条件与依据
-/
def check_e044c29a15fc_51 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "根据经济发展和公共消防安全需要", "合理规划建设小型消防站"⟩
theorem rule_e044c29a15fc_51 (e : Evidence) :
    review check_e044c29a15fc_51 e = .allowed ↔ established check_e044c29a15fc_51 e :=
  established_iff check_e044c29a15fc_51 e
example : tests check_e044c29a15fc_51 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4c662602f52
原文节选
第五十九条（节选）　消防救援机构有权根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失。
行使条件与完整事项
-/
def check_e044c29a15fc_59 : Rule := ⟨.right, none, some "消防救援机构", .none, "根据需要封闭火灾现场，负责调查火灾原因，统计火灾损失"⟩
theorem rule_e044c29a15fc_59 (e : Evidence) :
    review check_e044c29a15fc_59 e = .entitled ↔ established check_e044c29a15fc_59 e :=
  established_iff check_e044c29a15fc_59 e
example : tests check_e044c29a15fc_59 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第十一条（节选）　市特种设备安全监督管理部门根据需要，可以委托特种设备施工所在地的区县（自治县）特种设备安全监督管理部门接受告知。
许可条件与完整事项
-/
def check_27101f8a98b3_11 : Rule := ⟨.may, some "市特种设备安全监督管理部门根据需要", none, .none, "委托特种设备施工所在地的区县（自治县）特种设备安全监督管理部门接受告知"⟩
theorem rule_27101f8a98b3_11 (e : Evidence) :
    review check_27101f8a98b3_11 e = .allowed ↔ established check_27101f8a98b3_11 e :=
  established_iff check_27101f8a98b3_11 e
example : tests check_27101f8a98b3_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十三条（节选）　经当事人同意，可以组织召开听证会，邀请相关组织和人员参与，促成和解。
许可条件与完整事项
-/
def check_1200e13e8daf_33 : Rule := ⟨.may, some "经当事人同意", none, .none, "组织召开听证会，邀请相关组织和人员参与，促成和解"⟩
theorem rule_1200e13e8daf_33 (e : Evidence) :
    review check_1200e13e8daf_33 e = .allowed ↔ established check_1200e13e8daf_33 e :=
  established_iff check_1200e13e8daf_33 e
example : tests check_1200e13e8daf_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929d1c99785736
原文节选
第十八条（节选）　本市区县（自治县）人民政府可以与四川省的市（州）、县（市、区）人民政府协同推进区域内社会保障卡一卡通工作，创新拓展社会保障卡一卡通应用领域、应用事项，并统筹纳入川渝社会保障卡一卡通协同应用事项清单。
许可条件与完整事项
-/
def check_c0ee4c4494de_18 : Rule := ⟨.may, none, some "本市区县（自治县）人民政府", .none, "与四川省的市（州）、县（市、区）人民政府协同推进区域内社会保障卡一卡通工作，创新拓展社会保障卡一卡通应用领域、应用事项，并统筹纳入川渝社会保障卡一卡通协同应用事项清单"⟩
theorem rule_c0ee4c4494de_18 (e : Evidence) :
    review check_c0ee4c4494de_18 e = .allowed ↔ established check_c0ee4c4494de_18 e :=
  established_iff check_c0ee4c4494de_18 e
example : tests check_c0ee4c4494de_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第三十二条（节选）　企业事业单位和其他组织等统计调查对象根据统计任务的需要，可以委托统计代理机构完成本单位的统计工作。
许可条件与完整事项
-/
def check_842985b7e795_32 : Rule := ⟨.may, some "企业事业单位和其他组织等统计调查对象根据统计任务的需要", none, .none, "委托统计代理机构完成本单位的统计工作"⟩
theorem rule_842985b7e795_32 (e : Evidence) :
    review check_842985b7e795_32 e = .allowed ↔ established check_842985b7e795_32 e :=
  established_iff check_842985b7e795_32 e
example : tests check_842985b7e795_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbaf9c5820a5
原文节选
第四十一条（节选）　根据工作需要，政府统计机构可以设置专门的统计执法检查机构。
许可条件与完整事项
-/
def check_842985b7e795_41 : Rule := ⟨.may, some "根据工作需要", some "政府统计机构", .none, "设置专门的统计执法检查机构"⟩
theorem rule_842985b7e795_41 (e : Evidence) :
    review check_842985b7e795_41 e = .allowed ↔ established check_842985b7e795_41 e :=
  established_iff check_842985b7e795_41 e
example : tests check_842985b7e795_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f0d16a7e4151
原文节选
第三十一条（节选）　区县（自治县）人民政府可以根据本地区经济社会发展水平，对具有本地户籍的八十周岁以上低收入老年人发放高龄津贴。
许可条件与依据
-/
def check_829fc067c267_31 : Rule := ⟨.may, none, some "区县（自治县）人民政府", .basis "根据本地区经济社会发展水平", "对具有本地户籍的八十周岁以上低收入老年人发放高龄津贴"⟩
theorem rule_829fc067c267_31 (e : Evidence) :
    review check_829fc067c267_31 e = .allowed ↔ established check_829fc067c267_31 e :=
  established_iff check_829fc067c267_31 e
example : tests check_829fc067c267_31 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市职工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d4e953205e5
原文节选
第五十三条（节选）　用人单位不缴或不足额缴纳社会保险费的，职工可以依法申请调解、仲裁，提起诉讼。
许可条件与完整事项
-/
def check_a8a6f7291199_53 : Rule := ⟨.may, some "用人单位不缴或不足额缴纳社会保险费的", some "职工", .none, "依法申请调解、仲裁，提起诉讼"⟩
theorem rule_a8a6f7291199_53 (e : Evidence) :
    review check_a8a6f7291199_53 e = .allowed ↔ established check_a8a6f7291199_53 e :=
  established_iff check_a8a6f7291199_53 e
example : tests check_a8a6f7291199_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875e49733c7
原文节选
第十四条（节选）　行政执法监督机构履行监督职责时，可以对被监督事项进行调查，调阅行政执法案卷和其他有关材料；
许可条件与完整事项
-/
def check_aef139b56dc8_14 : Rule := ⟨.may, some "行政执法监督机构履行监督职责时", none, .none, "对被监督事项进行调查，调阅行政执法案卷和其他有关材料"⟩
theorem rule_aef139b56dc8_14 (e : Evidence) :
    review check_aef139b56dc8_14 e = .allowed ↔ established check_aef139b56dc8_14 e :=
  established_iff check_aef139b56dc8_14 e
example : tests check_aef139b56dc8_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十条（节选）　市、区县（自治县）人民政府可以根据经济社会发展需要，对网络预约出租汽车数量实施调控。
许可条件与依据
-/
def check_054a00526d21_20 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "根据经济社会发展需要", "对网络预约出租汽车数量实施调控"⟩
theorem rule_054a00526d21_20 (e : Evidence) :
    review check_054a00526d21_20 e = .allowed ↔ established check_054a00526d21_20 e :=
  established_iff check_054a00526d21_20 e
example : tests check_054a00526d21_20 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第二十五条（节选）　出租汽车在营运过程中，可以在城市非禁停路段及禁停路段的临时停靠点即停即走，上下乘客。
许可条件与完整事项
-/
def check_054a00526d21_25 : Rule := ⟨.may, some "出租汽车在营运过程中", none, .none, "在城市非禁停路段及禁停路段的临时停靠点即停即走，上下乘客"⟩
theorem rule_054a00526d21_25 (e : Evidence) :
    review check_054a00526d21_25 e = .allowed ↔ established check_054a00526d21_25 e :=
  established_iff check_054a00526d21_25 e
example : tests check_054a00526d21_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第五十一条（节选）　邮政管理部门根据履行监督管理职责的需要，可以要求邮政企业报告有关补贴资金使用计划和使用情况。
许可条件与完整事项
-/
def check_579a902cfc87_51 : Rule := ⟨.may, some "邮政管理部门根据履行监督管理职责的需要", none, .none, "要求邮政企业报告有关补贴资金使用计划和使用情况"⟩
theorem rule_579a902cfc87_51 (e : Evidence) :
    review check_579a902cfc87_51 e = .allowed ↔ established check_579a902cfc87_51 e :=
  established_iff check_579a902cfc87_51 e
example : tests check_579a902cfc87_51 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcd599484874
原文节选
第五十二条（节选）　邮政管理部门根据履行监督管理职责的需要，可以要求邮政企业、快递企业通过定期报送相关经营数据、报表等方式报告经营情况。
许可条件与完整事项
-/
def check_579a902cfc87_52 : Rule := ⟨.may, some "邮政管理部门根据履行监督管理职责的需要", none, .none, "要求邮政企业、快递企业通过定期报送相关经营数据、报表等方式报告经营情况"⟩
theorem rule_579a902cfc87_52 (e : Evidence) :
    review check_579a902cfc87_52 e = .allowed ↔ established check_579a902cfc87_52 e :=
  established_iff check_579a902cfc87_52 e
example : tests check_579a902cfc87_52 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128552fd01498
原文节选
第四十二条（节选）　区域工会和产业（行业）工会可以组织职工代表与本区域、本行业内企业代表组织进行集体协商，订立区域性、行业性集体合同。
许可条件与完整事项
-/
def check_eb6d09f35f2d_42 : Rule := ⟨.may, none, some "区域工会和产业（行业）工会", .none, "组织职工代表与本区域、本行业内企业代表组织进行集体协商，订立区域性、行业性集体合同"⟩
theorem rule_eb6d09f35f2d_42 (e : Evidence) :
    review check_eb6d09f35f2d_42 e = .allowed ↔ established check_eb6d09f35f2d_42 e :=
  established_iff check_eb6d09f35f2d_42 e
example : tests check_eb6d09f35f2d_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1df4431ad
原文节选
第二十一条（节选）　市、区县（自治县）人大常委会可以对专题报告进行审议，并进行满意度测评。
许可条件与完整事项
-/
def check_cba3fcc5f6a4_21 : Rule := ⟨.may, none, some "市、区县（自治县）人大常委会", .none, "对专题报告进行审议，并进行满意度测评"⟩
theorem rule_cba3fcc5f6a4_21 (e : Evidence) :
    review check_cba3fcc5f6a4_21 e = .allowed ↔ established check_cba3fcc5f6a4_21 e :=
  established_iff check_cba3fcc5f6a4_21 e
example : tests check_cba3fcc5f6a4_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十七条（节选）　市、区县（自治县）人民政府可以结合当地实际情况和需要，通过多种途径和方式确定家庭教育指导机构，推动覆盖城乡的家庭教育指导服务体系建设。
许可条件与依据
-/
def check_da9d7d22325c_47 : Rule := ⟨.may, none, some "市、区县（自治县）人民政府", .basis "结合当地实际情况和需要", "通过多种途径和方式确定家庭教育指导机构，推动覆盖城乡的家庭教育指导服务体系建设"⟩
theorem rule_da9d7d22325c_47 (e : Evidence) :
    review check_da9d7d22325c_47 e = .allowed ↔ established check_da9d7d22325c_47 e :=
  established_iff check_da9d7d22325c_47 e
example : tests check_da9d7d22325c_47 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第四十九条（节选）　有关部门和单位根据工作需要，可以通过政府购买服务等方式，委托社会工作服务机构开展预防未成年人犯罪的宣传教育、家庭教育指导、心理辅导和司法社会服务等工作，并加强对受托方的监督。
许可条件与方式
-/
def check_da9d7d22325c_49 : Rule := ⟨.may, some "有关部门和单位根据工作需要", none, .method "通过政府购买服务等方式", "委托社会工作服务机构开展预防未成年人犯罪的宣传教育、家庭教育指导、心理辅导和司法社会服务等工作，并加强对受托方的监督"⟩
theorem rule_da9d7d22325c_49 (e : Evidence) :
    review check_da9d7d22325c_49 e = .allowed ↔ established check_da9d7d22325c_49 e :=
  established_iff check_da9d7d22325c_49 e
example : tests check_da9d7d22325c_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《重庆市食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb49cf3c37
原文节选
第二十三条（节选）　区县（自治县）人民政府及其有关部门可以按照促进经济发展和社会就业的原则，统筹规划，建设、改造适宜食品小作坊生产经营的集中场所，并完善基础设施及配套设施。
许可条件与依据
-/
def check_979be1d2888f_23 : Rule := ⟨.may, none, some "区县（自治县）人民政府及其有关部门", .basis "按照促进经济发展和社会就业的原则", "统筹规划，建设、改造适宜食品小作坊生产经营的集中场所，并完善基础设施及配套设施"⟩
theorem rule_979be1d2888f_23 (e : Evidence) :
    review check_979be1d2888f_23 e = .allowed ↔ established check_979be1d2888f_23 e :=
  established_iff check_979be1d2888f_23 e
example : tests check_979be1d2888f_23 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第十一条（节选）　本市仲裁机构组成人员包括主任、副主任、委员，由市人民政府依照法律、法规和有关规定聘任。
按明文援引核对办理
-/
def check_30f6a0731878_11 : Rule :=
  ⟨"本市仲裁机构组成人员包括主任、副主任、委员，由市人民政府", "依照", "法律、法规和有关规定", "聘任", .direct⟩
theorem rule_30f6a0731878_11 (e : Evidence) :
    review check_30f6a0731878_11 e = success check_30f6a0731878_11.mode ↔
    e.scope check_30f6a0731878_11.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_30f6a0731878_11.authority = .yes ∧ e.version check_30f6a0731878_11.authority = .yes ∧
    route check_30f6a0731878_11 e = .yes ∧ e.performed check_30f6a0731878_11.act = .yes ∧
    e.conformity check_30f6a0731878_11.authority check_30f6a0731878_11.act = .yes :=
  success_iff check_30f6a0731878_11 e
example : tests check_30f6a0731878_11 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第二十五条（节选）　来本市参加仲裁活动或者参加仲裁相关会议、访问、交流等的境外人员，可以凭开庭通知等符合规定的文书或者邀请函等资料，按照有关规定办理口岸签证和停留延期。
按明文援引核对办理
-/
def check_30f6a0731878_25 : Rule :=
  ⟨"来本市参加仲裁活动或者参加仲裁相关会议、访问、交流等的境外人员，可以凭开庭通知等符合规定的文书或者邀请函等资料，", "按照", "有关规定", "办理口岸签证和停留延期", .direct⟩
theorem rule_30f6a0731878_25 (e : Evidence) :
    review check_30f6a0731878_25 e = success check_30f6a0731878_25.mode ↔
    e.scope check_30f6a0731878_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_30f6a0731878_25.authority = .yes ∧ e.version check_30f6a0731878_25.authority = .yes ∧
    route check_30f6a0731878_25 e = .yes ∧ e.performed check_30f6a0731878_25.act = .yes ∧
    e.conformity check_30f6a0731878_25.authority check_30f6a0731878_25.act = .yes :=
  success_iff check_30f6a0731878_25 e
example : tests check_30f6a0731878_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十五条（节选）　列入代表大会会议议程的代表议案，在交付代表大会表决前，提案代表要求撤回的，依照《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关撤回代表议案的规定办理。
按明文援引核对办理
-/
def check_9fcdfb0695fa_15 : Rule :=
  ⟨"列入代表大会会议议程的代表议案，在交付代表大会表决前，提案代表要求撤回的，", "依照", "《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》有关撤回代表议案的规定", "办理", .direct⟩
theorem rule_9fcdfb0695fa_15 (e : Evidence) :
    review check_9fcdfb0695fa_15 e = success check_9fcdfb0695fa_15.mode ↔
    e.scope check_9fcdfb0695fa_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_9fcdfb0695fa_15.authority = .yes ∧ e.version check_9fcdfb0695fa_15.authority = .yes ∧
    route check_9fcdfb0695fa_15 e = .yes ∧ e.performed check_9fcdfb0695fa_15.act = .yes ∧
    e.conformity check_9fcdfb0695fa_15.authority check_9fcdfb0695fa_15.act = .yes :=
  success_iff check_9fcdfb0695fa_15 e
example : tests check_9fcdfb0695fa_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第四十九条（节选）　不动产登记机构应当按照国家和本市不动产登记资料查询的相关规定，为单位和个人提供网上和现场查询服务。
按明文援引核对办理
-/
def check_0b518ae15e59_49 : Rule :=
  ⟨"不动产登记机构应当", "按照", "国家和本市不动产登记资料查询的相关规定", "为单位和个人提供网上和现场查询服务", .direct⟩
theorem rule_0b518ae15e59_49 (e : Evidence) :
    review check_0b518ae15e59_49 e = success check_0b518ae15e59_49.mode ↔
    e.scope check_0b518ae15e59_49.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_0b518ae15e59_49.authority = .yes ∧ e.version check_0b518ae15e59_49.authority = .yes ∧
    route check_0b518ae15e59_49 e = .yes ∧ e.performed check_0b518ae15e59_49.act = .yes ∧
    e.conformity check_0b518ae15e59_49.authority check_0b518ae15e59_49.act = .yes :=
  success_iff check_0b518ae15e59_49 e
example : tests check_0b518ae15e59_49 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十一条（节选）　重大行政决策依法需要作出重大调整的，应当依照规定履行法定程序。
按明文援引核对办理
-/
def check_d6ee9170b8fc_31 : Rule :=
  ⟨"重大行政决策依法需要作出重大调整的，应当", "依照", "规定", "履行法定程序", .direct⟩
theorem rule_d6ee9170b8fc_31 (e : Evidence) :
    review check_d6ee9170b8fc_31 e = success check_d6ee9170b8fc_31.mode ↔
    e.scope check_d6ee9170b8fc_31.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d6ee9170b8fc_31.authority = .yes ∧ e.version check_d6ee9170b8fc_31.authority = .yes ∧
    route check_d6ee9170b8fc_31 e = .yes ∧ e.performed check_d6ee9170b8fc_31.act = .yes ∧
    e.conformity check_d6ee9170b8fc_31.authority check_d6ee9170b8fc_31.act = .yes :=
  success_iff check_d6ee9170b8fc_31 e
example : tests check_d6ee9170b8fc_31 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二条（节选）　南沙新区的范围按照《广州南沙新区发展规划》的规定确定。
按明文援引核对办理
-/
def check_2779f59e98d6_2 : Rule :=
  ⟨"南沙新区的范围", "按照", "《广州南沙新区发展规划》的规定", "确定", .direct⟩
theorem rule_2779f59e98d6_2 (e : Evidence) :
    review check_2779f59e98d6_2 e = success check_2779f59e98d6_2.mode ↔
    e.scope check_2779f59e98d6_2.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_2779f59e98d6_2.authority = .yes ∧ e.version check_2779f59e98d6_2.authority = .yes ∧
    route check_2779f59e98d6_2 e = .yes ∧ e.performed check_2779f59e98d6_2.act = .yes ∧
    e.conformity check_2779f59e98d6_2.authority check_2779f59e98d6_2.act = .yes :=
  success_iff check_2779f59e98d6_2 e
example : tests check_2779f59e98d6_2 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第二十八条（节选）　市人大代表联名提出的地方性法规案，主席团决定交由有关专门委员会提出是否列入会议议程意见的，按照《广州市人民代表大会代表议案条例》的有关规定处理。
按明文援引核对办理
-/
def check_c864b564e634_28 : Rule :=
  ⟨"市人大代表联名提出的地方性法规案，主席团决定交由有关专门委员会提出是否列入会议议程意见的，", "按照", "《广州市人民代表大会代表议案条例》的有关规定", "处理", .direct⟩
theorem rule_c864b564e634_28 (e : Evidence) :
    review check_c864b564e634_28 e = success check_c864b564e634_28.mode ↔
    e.scope check_c864b564e634_28.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c864b564e634_28.authority = .yes ∧ e.version check_c864b564e634_28.authority = .yes ∧
    route check_c864b564e634_28 e = .yes ∧ e.performed check_c864b564e634_28.act = .yes ∧
    e.conformity check_c864b564e634_28.authority check_c864b564e634_28.act = .yes :=
  success_iff check_c864b564e634_28 e
example : tests check_c864b564e634_28 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第三条（节选）　相关行政管理部门控制吸烟工作的具体职责分工，由市人民政府根据前款规定予以明确后向社会公布。
按明文援引核对办理
-/
def check_6da637f67460_3 : Rule :=
  ⟨"相关行政管理部门控制吸烟工作的具体职责分工，由市人民政府", "根据", "前款规定", "予以明确后向社会公布", .direct⟩
theorem rule_6da637f67460_3 (e : Evidence) :
    review check_6da637f67460_3 e = success check_6da637f67460_3.mode ↔
    e.scope check_6da637f67460_3.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6da637f67460_3.authority = .yes ∧ e.version check_6da637f67460_3.authority = .yes ∧
    route check_6da637f67460_3 e = .yes ∧ e.performed check_6da637f67460_3.act = .yes ∧
    e.conformity check_6da637f67460_3.authority check_6da637f67460_3.act = .yes :=
  success_iff check_6da637f67460_3 e
example : tests check_6da637f67460_3 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第四条（节选）　市级行政机关和法律法规规章授权具有管理公共事务职能的组织应当按照国家、省、市有关规定编制和管理本行业、本系统政务服务事项基本目录。
按明文援引核对办理
-/
def check_8965c6c24b5d_4 : Rule :=
  ⟨"市级行政机关和法律法规规章授权具有管理公共事务职能的组织应当", "按照", "国家、省、市有关规定", "编制和管理本行业、本系统政务服务事项基本目录", .direct⟩
theorem rule_8965c6c24b5d_4 (e : Evidence) :
    review check_8965c6c24b5d_4 e = success check_8965c6c24b5d_4.mode ↔
    e.scope check_8965c6c24b5d_4.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8965c6c24b5d_4.authority = .yes ∧ e.version check_8965c6c24b5d_4.authority = .yes ∧
    route check_8965c6c24b5d_4 e = .yes ∧ e.performed check_8965c6c24b5d_4.act = .yes ∧
    e.conformity check_8965c6c24b5d_4.authority check_8965c6c24b5d_4.act = .yes :=
  success_iff check_8965c6c24b5d_4 e
example : tests check_8965c6c24b5d_4 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第十二条（节选）　持有市残疾人联合会核发的残疾人证的残疾人，依照本条例的规定享受本市对残疾人的各项优惠待遇。
按明文援引核对办理
-/
def check_44d37c6babfb_12 : Rule :=
  ⟨"持有市残疾人联合会核发的残疾人证的残疾人，", "依照", "本条例的规定", "享受本市对残疾人的各项优惠待遇", .direct⟩
theorem rule_44d37c6babfb_12 (e : Evidence) :
    review check_44d37c6babfb_12 e = success check_44d37c6babfb_12.mode ↔
    e.scope check_44d37c6babfb_12.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_44d37c6babfb_12.authority = .yes ∧ e.version check_44d37c6babfb_12.authority = .yes ∧
    route check_44d37c6babfb_12 e = .yes ∧ e.performed check_44d37c6babfb_12.act = .yes ∧
    e.conformity check_44d37c6babfb_12.authority check_44d37c6babfb_12.act = .yes :=
  success_iff check_44d37c6babfb_12 e
example : tests check_44d37c6babfb_12 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第二十六条（节选）　前款规定的残疾人福利企业、盲人按摩机构及其他福利性单位根据《残疾人就业条例》的规定，在税收、政府采购、产品生产等方面享受扶持待遇。
按明文援引核对办理
-/
def check_44d37c6babfb_26 : Rule :=
  ⟨"前款规定的残疾人福利企业、盲人按摩机构及其他福利性单位", "根据", "《残疾人就业条例》的规定", "在税收、政府采购、产品生产等方面享受扶持待遇", .direct⟩
theorem rule_44d37c6babfb_26 (e : Evidence) :
    review check_44d37c6babfb_26 e = success check_44d37c6babfb_26.mode ↔
    e.scope check_44d37c6babfb_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_44d37c6babfb_26.authority = .yes ∧ e.version check_44d37c6babfb_26.authority = .yes ∧
    route check_44d37c6babfb_26 e = .yes ∧ e.performed check_44d37c6babfb_26.act = .yes ∧
    e.conformity check_44d37c6babfb_26.authority check_44d37c6babfb_26.act = .yes :=
  success_iff check_44d37c6babfb_26 e
example : tests check_44d37c6babfb_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第六十条（节选）　非本市户籍的残疾人可以按照本条例第三十一条第一款、第三十八条和第四十五条的规定享受优惠待遇。
按明文援引核对办理
-/
def check_44d37c6babfb_60 : Rule :=
  ⟨"非本市户籍的残疾人可以", "按照", "本条例第三十一条第一款、第三十八条和第四十五条的规定", "享受优惠待遇", .direct⟩
theorem rule_44d37c6babfb_60 (e : Evidence) :
    review check_44d37c6babfb_60 e = success check_44d37c6babfb_60.mode ↔
    e.scope check_44d37c6babfb_60.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_44d37c6babfb_60.authority = .yes ∧ e.version check_44d37c6babfb_60.authority = .yes ∧
    route check_44d37c6babfb_60 e = .yes ∧ e.performed check_44d37c6babfb_60.act = .yes ∧
    e.conformity check_44d37c6babfb_60.authority check_44d37c6babfb_60.act = .yes :=
  success_iff check_44d37c6babfb_60 e
example : tests check_44d37c6babfb_60 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十六条（节选）　本条例所称流溪河流域支流河道管理范围按照《广州市水务管理条例》的有关规定划定。
按明文援引核对办理
-/
def check_d74ff28c1361_66 : Rule :=
  ⟨"本条例所称流溪河流域支流河道管理范围", "按照", "《广州市水务管理条例》的有关规定", "划定", .direct⟩
theorem rule_d74ff28c1361_66 (e : Evidence) :
    review check_d74ff28c1361_66 e = success check_d74ff28c1361_66.mode ↔
    e.scope check_d74ff28c1361_66.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d74ff28c1361_66.authority = .yes ∧ e.version check_d74ff28c1361_66.authority = .yes ∧
    route check_d74ff28c1361_66 e = .yes ∧ e.performed check_d74ff28c1361_66.act = .yes ∧
    e.conformity check_d74ff28c1361_66.authority check_d74ff28c1361_66.act = .yes :=
  success_iff check_d74ff28c1361_66 e
example : tests check_d74ff28c1361_66 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十四条（节选）　区人民政府可以参照本条例有关规定划定区级生态公益林。
按参照援引核对办理
-/
def check_94541b94951b_34 : Rule :=
  ⟨"区人民政府可以", "参照", "本条例有关规定", "划定区级生态公益林", .analogous⟩
theorem rule_94541b94951b_34 (e : Evidence) :
    review check_94541b94951b_34 e = success check_94541b94951b_34.mode ↔
    e.scope check_94541b94951b_34.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_94541b94951b_34.authority = .yes ∧ e.version check_94541b94951b_34.authority = .yes ∧
    route check_94541b94951b_34 e = .yes ∧ e.performed check_94541b94951b_34.act = .yes ∧
    e.conformity check_94541b94951b_34.authority check_94541b94951b_34.act = .yes :=
  success_iff check_94541b94951b_34 e
example : tests check_94541b94951b_34 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第八条（节选）　市社会科学界联合会协助市人民政府推动社会科学知识普及工作，并依照有关法律、法规、章程的规定，组织开展社会科学普及活动。
按明文援引核对办理
-/
def check_4b067e99f7ea_8 : Rule :=
  ⟨"市社会科学界联合会协助市人民政府推动社会科学知识普及工作，并", "依照", "有关法律、法规、章程的规定", "组织开展社会科学普及活动", .direct⟩
theorem rule_4b067e99f7ea_8 (e : Evidence) :
    review check_4b067e99f7ea_8 e = success check_4b067e99f7ea_8.mode ↔
    e.scope check_4b067e99f7ea_8.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_4b067e99f7ea_8.authority = .yes ∧ e.version check_4b067e99f7ea_8.authority = .yes ∧
    route check_4b067e99f7ea_8 e = .yes ∧ e.performed check_4b067e99f7ea_8.act = .yes ∧
    e.conformity check_4b067e99f7ea_8.authority check_4b067e99f7ea_8.act = .yes :=
  success_iff check_4b067e99f7ea_8 e
example : tests check_4b067e99f7ea_8 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第二十五条（节选）　开发区支持外国专利代理机构按照国家规定在开发区设立常驻代表机构开展业务。
按明文援引核对办理
-/
def check_fcb849798720_25 : Rule :=
  ⟨"开发区支持外国专利代理机构", "按照", "国家规定", "在开发区设立常驻代表机构开展业务", .direct⟩
theorem rule_fcb849798720_25 (e : Evidence) :
    review check_fcb849798720_25 e = success check_fcb849798720_25.mode ↔
    e.scope check_fcb849798720_25.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_fcb849798720_25.authority = .yes ∧ e.version check_fcb849798720_25.authority = .yes ∧
    route check_fcb849798720_25 e = .yes ∧ e.performed check_fcb849798720_25.act = .yes ∧
    e.conformity check_fcb849798720_25.authority check_fcb849798720_25.act = .yes :=
  success_iff check_fcb849798720_25 e
example : tests check_fcb849798720_25 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

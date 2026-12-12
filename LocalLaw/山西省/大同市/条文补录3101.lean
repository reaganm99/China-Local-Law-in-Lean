import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十四条（节选）　在本行政区域内的上级人民代表大会代表可以列席会议，
可选议事与提交程序
-/
def check_5b8472ceeae1_14 : Rule := ⟨"在本行政区域内的上级人民代表大会代表", none, none, .convene, "列席", "会议"⟩
theorem rule_5b8472ceeae1_14 (e : Evidence) (c : Claim) :
    review check_5b8472ceeae1_14 e c = .supported ↔ supported check_5b8472ceeae1_14 e c :=
  supported_iff check_5b8472ceeae1_14 e c
example : tests check_5b8472ceeae1_14 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第十五条（节选）　乡、镇人民代表大会举行会议的时候，主席团和乡、镇人民政府可以提出属于乡、镇人民代表大会职权范围内的议案，
可选申请及提议
-/
def check_5b8472ceeae1_15 : Rule := ⟨"乡、镇人民代表大会举行会议的时候，主席团和乡、镇人民政府", none, none, .request, "提出", "属于乡、镇人民代表大会职权范围内的议案"⟩
theorem rule_5b8472ceeae1_15 (e : Evidence) (c : Claim) :
    review check_5b8472ceeae1_15 e c = .supported ↔ supported check_5b8472ceeae1_15 e c :=
  supported_iff check_5b8472ceeae1_15 e c
example : tests check_5b8472ceeae1_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十一条（节选）　市人大常委会组成人员五人以上联名，可以提出撤销由市人大常委会决定任命、任命、批准任命的地方国家机关工作人员职务的议案，
可选申请及提议
-/
def check_9fe493ce44e8_31 : Rule := ⟨"市人大常委会组成人员五人以上联名，", none, none, .request, "提出", "撤销由市人大常委会决定任命、任命、批准任命的地方国家机关工作人员职务的议案"⟩
theorem rule_9fe493ce44e8_31 (e : Evidence) (c : Claim) :
    review check_9fe493ce44e8_31 e c = .supported ↔ supported check_9fe493ce44e8_31 e c :=
  supported_iff check_9fe493ce44e8_31 e c
example : tests check_9fe493ce44e8_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a62003711
原文节选
第十一条（节选）　市人大常委会讨论决定重大事项可以组织特定问题调查委员会，
可选组织及规划
-/
def check_3a216cf20964_11 : Rule := ⟨"市人大常委会讨论决定重大事项", none, none, .organization, "组织", "特定问题调查委员会"⟩
theorem rule_3a216cf20964_11 (e : Evidence) (c : Claim) :
    review check_3a216cf20964_11 e c = .supported ↔ supported check_3a216cf20964_11 e c :=
  supported_iff check_3a216cf20964_11 e c
example : tests check_3a216cf20964_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第五条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_37b178b023ed_5 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_37b178b023ed_5 (e : Evidence) (c : Claim) :
    review check_37b178b023ed_5 e c = .supported ↔ supported check_37b178b023ed_5 e c :=
  supported_iff check_37b178b023ed_5 e c
example : tests check_37b178b023ed_5 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第二十五条（节选）　常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，可以召开联组会议进行专题询问。
可选议事与提交程序
-/
def check_37b178b023ed_25 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "联组会议进行专题询问"⟩
theorem rule_37b178b023ed_25 (e : Evidence) (c : Claim) :
    review check_37b178b023ed_25 e c = .supported ↔ supported check_37b178b023ed_25 e c :=
  supported_iff check_37b178b023ed_25 e c
example : tests check_37b178b023ed_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十一条（节选）　主任会议可以决定将市人民政府、市监察委员会、市中级人民法院、市人民检察院的工作报告先交有关专门委员会审议或者常务委员会有关工作机构研究，
可选决策程序
-/
def check_37b178b023ed_31 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将市人民政府、市监察委员会、市中级人民法院、市人民检察院的工作报告先交有关专门委员会审议或者常务委员会有关工作机构研究"⟩
theorem rule_37b178b023ed_31 (e : Evidence) (c : Claim) :
    review check_37b178b023ed_31 e c = .supported ↔ supported check_37b178b023ed_31 e c :=
  supported_iff check_37b178b023ed_31 e c
example : tests check_37b178b023ed_31 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第三十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院向常务委员会全体会议报告工作的，由其负责人到会报告，市人民政府可以委托有关部门或者单位主要负责人到会报告。
可选委托、授权及邀请
-/
def check_37b178b023ed_32 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院向常务委员会全体会议报告工作的，由其负责人到会报告，市人民政府", none, none, .entrust, "委托", "有关部门或者单位主要负责人到会报告"⟩
theorem rule_37b178b023ed_32 (e : Evidence) (c : Claim) :
    review check_37b178b023ed_32 e c = .supported ↔ supported check_37b178b023ed_32 e c :=
  supported_iff check_37b178b023ed_32 e c
example : tests check_37b178b023ed_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第六条（节选）　遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。
可选决策程序
-/
def check_c1021ec9d121_6 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "提前或者推迟召开会议"⟩
theorem rule_c1021ec9d121_6 (e : Evidence) (c : Claim) :
    review check_c1021ec9d121_6 e c = .supported ↔ supported check_c1021ec9d121_6 e c :=
  supported_iff check_c1021ec9d121_6 e c
example : tests check_c1021ec9d121_6 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十七条（节选）　秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_c1021ec9d121_17 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_c1021ec9d121_17 (e : Evidence) (c : Claim) :
    review check_c1021ec9d121_17 e c = .supported ↔ supported check_c1021ec9d121_17 e c :=
  supported_iff check_c1021ec9d121_17 e c
example : tests check_c1021ec9d121_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第十九条（节选）　本市选举的省人民代表大会代表，可以列席代表大会会议；
可选议事与提交程序
-/
def check_c1021ec9d121_19 : Rule := ⟨"本市选举的省人民代表大会代表，", none, none, .convene, "列席", "代表大会会议"⟩
theorem rule_c1021ec9d121_19 (e : Evidence) (c : Claim) :
    review check_c1021ec9d121_19 e c = .supported ↔ supported check_c1021ec9d121_19 e c :=
  supported_iff check_c1021ec9d121_19 e c
example : tests check_c1021ec9d121_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十四条（节选）　市人民代表大会举行会议的时候，代表十人以上联名，可以提出对市人民政府及其部门、市中级人民法院和市人民检察院的书面质询案。
可选申请及提议
-/
def check_d7a4c312e6e7_24 : Rule := ⟨"市人民代表大会举行会议的时候，代表十人以上联名，", none, none, .request, "提出", "对市人民政府及其部门、市中级人民法院和市人民检察院的书面质询案"⟩
theorem rule_d7a4c312e6e7_24 (e : Evidence) (c : Claim) :
    review check_d7a4c312e6e7_24 e c = .supported ↔ supported check_d7a4c312e6e7_24 e c :=
  supported_iff check_d7a4c312e6e7_24 e c
example : tests check_d7a4c312e6e7_24 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第四十六条（节选）　对办理代表建议、批评和意见敷衍塞责、互相推诿、贻误工作的承办单位及其负责人，代表可以依法提出质询，
可选申请及提议
-/
def check_d7a4c312e6e7_46 : Rule := ⟨"对办理代表建议、批评和意见敷衍塞责、互相推诿、贻误工作的承办单位及其负责人，代表", none, some "依法", .request, "提出", "质询"⟩
theorem rule_d7a4c312e6e7_46 (e : Evidence) (c : Claim) :
    review check_d7a4c312e6e7_46 e c = .supported ↔ supported check_d7a4c312e6e7_46 e c :=
  supported_iff check_d7a4c312e6e7_46 e c
example : tests check_d7a4c312e6e7_46 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市促进博物馆发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5b563d63379e
原文节选
第十六条（节选）　国有博物馆之间可以依法通过交换、申请调拨等方式交流藏品，
可选办理方式
-/
def check_40e50f5f2d1b_16 : Rule := ⟨"国有博物馆之间", none, some "依法", .method, "通过", "交换、申请调拨等方式交流藏品"⟩
theorem rule_40e50f5f2d1b_16 (e : Evidence) (c : Claim) :
    review check_40e50f5f2d1b_16 e c = .supported ↔ supported check_40e50f5f2d1b_16 e c :=
  supported_iff check_40e50f5f2d1b_16 e c
example : tests check_40e50f5f2d1b_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第九条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_96651660d287_9 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_96651660d287_9 (e : Evidence) (c : Claim) :
    review check_96651660d287_9 e c = .supported ↔ supported check_96651660d287_9 e c :=
  supported_iff check_96651660d287_9 e c
example : tests check_96651660d287_9 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_96651660d287_16 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_96651660d287_16 (e : Evidence) (c : Claim) :
    review check_96651660d287_16 e c = .supported ↔ supported check_96651660d287_16 e c :=
  supported_iff check_96651660d287_16 e c
example : tests check_96651660d287_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_96651660d287_18 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_96651660d287_18 (e : Evidence) (c : Claim) :
    review check_96651660d287_18 e c = .supported ↔ supported check_96651660d287_18 e c :=
  supported_iff check_96651660d287_18 e c
example : tests check_96651660d287_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十四条（节选）　有关的专门委员会审议或者常务委员会有关工作机构研究地方性法规案时，可以邀请市人民代表大会代表参加会议，
可选委托、授权及邀请
-/
def check_96651660d287_24 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关工作机构研究地方性法规案时，", none, none, .entrust, "邀请", "市人民代表大会代表参加会议"⟩
theorem rule_96651660d287_24 (e : Evidence) (c : Claim) :
    review check_96651660d287_24 e c = .supported ↔ supported check_96651660d287_24 e c :=
  supported_iff check_96651660d287_24 e c
example : tests check_96651660d287_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十七条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议。
可选议事与提交程序
-/
def check_96651660d287_27 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_96651660d287_27 (e : Evidence) (c : Claim) :
    review check_96651660d287_27 e c = .supported ↔ supported check_96651660d287_27 e c :=
  supported_iff check_96651660d287_27 e c
example : tests check_96651660d287_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第二十九条（节选）　法制委员会审议地方性法规案时，可以邀请有关的专门委员会或者常务委员会工作机构的人员列席会议，
可选委托、授权及邀请
-/
def check_96651660d287_29 : Rule := ⟨"法制委员会审议地方性法规案时，", none, none, .entrust, "邀请", "有关的专门委员会或者常务委员会工作机构的人员列席会议"⟩
theorem rule_96651660d287_29 (e : Evidence) (c : Claim) :
    review check_96651660d287_29 e c = .supported ↔ supported check_96651660d287_29 e c :=
  supported_iff check_96651660d287_29 e c
example : tests check_96651660d287_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a4eb5d2a1913
原文节选
第九条（节选）　市政设施可以实行有偿使用。
可选办理方式
-/
def check_945a181b61ed_9 : Rule := ⟨"市政设施", none, none, .method, "实行", "有偿使用"⟩
theorem rule_945a181b61ed_9 (e : Evidence) (c : Claim) :
    review check_945a181b61ed_9 e c = .supported ↔ supported check_945a181b61ed_9 e c :=
  supported_iff check_945a181b61ed_9 e c
example : tests check_945a181b61ed_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市村务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744799ab360453
原文节选
第十七条（节选）　在村务公开中，可以设立村务公开监督小组，
可选组织及规划
-/
def check_6b9f14cb7402_17 : Rule := ⟨"在村务公开中，", none, none, .organization, "设立", "村务公开监督小组"⟩
theorem rule_6b9f14cb7402_17 (e : Evidence) (c : Claim) :
    review check_6b9f14cb7402_17 e c = .supported ↔ supported check_6b9f14cb7402_17 e c :=
  supported_iff check_6b9f14cb7402_17 e c
example : tests check_6b9f14cb7402_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第十一条（节选）　档案馆可以按照国家有关规定，通过接受捐献、购买、代存、交换等方式收集档案。
可选办理方式
-/
def check_ce4ce292a7cb_11 : Rule := ⟨"档案馆", none, some "按照国家有关规定", .method, "通过", "接受捐献、购买、代存、交换等方式收集档案"⟩
theorem rule_ce4ce292a7cb_11 (e : Evidence) (c : Claim) :
    review check_ce4ce292a7cb_11 e c = .supported ↔ supported check_ce4ce292a7cb_11 e c :=
  supported_iff check_ce4ce292a7cb_11 e c
example : tests check_ce4ce292a7cb_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bec30beed6404
原文节选
第十九条（节选）　政府投资建设的海绵城市设施由相关部门按照职责分工进行管理，可以委托管养单位运行维护。
可选委托、授权及邀请
-/
def check_f1fbfd5b9a98_19 : Rule := ⟨"政府投资建设的海绵城市设施由相关部门按照职责分工进行管理，", none, none, .entrust, "委托", "管养单位运行维护"⟩
theorem rule_f1fbfd5b9a98_19 (e : Evidence) (c : Claim) :
    review check_f1fbfd5b9a98_19 e c = .supported ↔ supported check_f1fbfd5b9a98_19 e c :=
  supported_iff check_f1fbfd5b9a98_19 e c
example : tests check_f1fbfd5b9a98_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大同市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
原文节选
第三十九条（节选）　新闻单位对行政执法机关实行执法责任制的情况可以进行新闻舆论监督。
可选办理方式
-/
def check_5fe93e8bc769_39 : Rule := ⟨"新闻单位对行政执法机关实行执法责任制的情况", none, none, .method, "进行", "新闻舆论监督"⟩
theorem rule_5fe93e8bc769_39 (e : Evidence) (c : Claim) :
    review check_5fe93e8bc769_39 e c = .supported ↔ supported check_5fe93e8bc769_39 e c :=
  supported_iff check_5fe93e8bc769_39 e c
example : tests check_5fe93e8bc769_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

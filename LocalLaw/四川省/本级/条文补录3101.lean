import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十五条（节选）　四川自贸办可以组织市场主体、专业机构对省人民政府相关部门、自贸试验区片区所在地的人民政府及相关部门支持自贸试验区改革创新工作进行评估。
可选组织及规划
-/
def check_ad3144615eaa_15 : Rule := ⟨"四川自贸办", none, none, .organization, "组织", "市场主体、专业机构对省人民政府相关部门、自贸试验区片区所在地的人民政府及相关部门支持自贸试验区改革创新工作进行评估"⟩
theorem rule_ad3144615eaa_15 (e : Evidence) (c : Claim) :
    review check_ad3144615eaa_15 e c = .supported ↔ supported check_ad3144615eaa_15 e c :=
  supported_iff check_ad3144615eaa_15 e c
example : tests check_ad3144615eaa_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十一条（节选）　自贸试验区创新海关税收担保模式，实行涉税担保信息化管理，符合法定条件的税收担保业务可以适用总担保制度。
可选办理方式
-/
def check_ad3144615eaa_31 : Rule := ⟨"自贸试验区创新海关税收担保模式，实行涉税担保信息化管理，符合法定条件的税收担保业务", none, none, .method, "适用", "总担保制度"⟩
theorem rule_ad3144615eaa_31 (e : Evidence) (c : Claim) :
    review check_ad3144615eaa_31 e c = .supported ↔ supported check_ad3144615eaa_31 e c :=
  supported_iff check_ad3144615eaa_31 e c
example : tests check_ad3144615eaa_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第三十四条（节选）　省、自治州、设区的市的人民代表大会代表可以列席原选举单位的人民代表大会会议，
可选议事与提交程序
-/
def check_2b47bed82cb9_34 : Rule := ⟨"省、自治州、设区的市的人民代表大会代表", none, none, .convene, "列席", "原选举单位的人民代表大会会议"⟩
theorem rule_2b47bed82cb9_34 (e : Evidence) (c : Claim) :
    review check_2b47bed82cb9_34 e c = .supported ↔ supported check_2b47bed82cb9_34 e c :=
  supported_iff check_2b47bed82cb9_34 e c
example : tests check_2b47bed82cb9_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十九条（节选）　新迁入而未在其他地方登记过的人员，可以进行选民登记，
可选办理方式
-/
def check_9dd5f7b353fc_29 : Rule := ⟨"新迁入而未在其他地方登记过的人员，", none, none, .method, "进行", "选民登记"⟩
theorem rule_9dd5f7b353fc_29 (e : Evidence) (c : Claim) :
    review check_9dd5f7b353fc_29 e c = .supported ↔ supported check_9dd5f7b353fc_29 e c :=
  supported_iff check_9dd5f7b353fc_29 e c
example : tests check_9dd5f7b353fc_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第三十一条（节选）　从事农业技术推广服务的，符合相关条件，可以享受国家规定的财政扶持、税收、信贷、保险等方面的优惠。
可选办理方式
-/
def check_ad07597c7608_31 : Rule := ⟨"从事农业技术推广服务的，符合相关条件，", none, none, .method, "享受", "国家规定的财政扶持、税收、信贷、保险等方面的优惠"⟩
theorem rule_ad07597c7608_31 (e : Evidence) (c : Claim) :
    review check_ad07597c7608_31 e c = .supported ↔ supported check_ad07597c7608_31 e c :=
  supported_iff check_ad07597c7608_31 e c
example : tests check_ad07597c7608_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第六条（节选）　台湾同胞在本省投资，可以按照国家和本省关于鼓励台湾同胞投资的有关规定给予鼓励或者适当放宽限制。
可选办理方式
-/
def check_831bb188b522_6 : Rule := ⟨"台湾同胞在本省投资，", none, some "按照国家和本省关于鼓励台湾同胞投资的有关规定", .method, "给予", "鼓励或者适当放宽限制"⟩
theorem rule_831bb188b522_6 (e : Evidence) (c : Claim) :
    review check_831bb188b522_6 e c = .supported ↔ supported check_831bb188b522_6 e c :=
  supported_iff check_831bb188b522_6 e c
example : tests check_831bb188b522_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十一条（节选）　台湾同胞投资者依照法律规定可以开展小额贷款公司、融资担保公司等地方金融组织相关业务，
可选组织及规划
-/
def check_831bb188b522_11 : Rule := ⟨"台湾同胞投资者依照法律规定", none, none, .organization, "开展", "小额贷款公司、融资担保公司等地方金融组织相关业务"⟩
theorem rule_831bb188b522_11 (e : Evidence) (c : Claim) :
    review check_831bb188b522_11 e c = .supported ↔ supported check_831bb188b522_11 e c :=
  supported_iff check_831bb188b522_11 e c
example : tests check_831bb188b522_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第十四条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和本级人民代表大会代表进行视察或者专题调查研究。
可选组织及规划
-/
def check_c8f68368cb0a_14 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和本级人民代表大会代表进行视察或者专题调查研究"⟩
theorem rule_c8f68368cb0a_14 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_14 e c = .supported ↔ supported check_c8f68368cb0a_14 e c :=
  supported_iff check_c8f68368cb0a_14 e c
example : tests check_c8f68368cb0a_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十条（节选）　常务委员会可以邀请参加视察或者专题调查研究的人民代表大会代表及有关专业人员列席会议，
可选委托、授权及邀请
-/
def check_c8f68368cb0a_20 : Rule := ⟨"常务委员会", none, none, .entrust, "邀请", "参加视察或者专题调查研究的人民代表大会代表及有关专业人员列席会议"⟩
theorem rule_c8f68368cb0a_20 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_20 e c = .supported ↔ supported check_c8f68368cb0a_20 e c :=
  supported_iff check_c8f68368cb0a_20 e c
example : tests check_c8f68368cb0a_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第三十六条（节选）　常务委员会对发现并需要审计机关审计的重大事项，可以要求本级人民政府责成审计机关进行专项审计，
可选申请及提议
-/
def check_c8f68368cb0a_36 : Rule := ⟨"常务委员会对发现并需要审计机关审计的重大事项，", none, none, .request, "要求", "本级人民政府责成审计机关进行专项审计"⟩
theorem rule_c8f68368cb0a_36 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_36 e c = .supported ↔ supported check_c8f68368cb0a_36 e c :=
  supported_iff check_c8f68368cb0a_36 e c
example : tests check_c8f68368cb0a_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十四条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议。
可选决策程序
-/
def check_c8f68368cb0a_44 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请常务委员会审议"⟩
theorem rule_c8f68368cb0a_44 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_44 e c = .supported ↔ supported check_c8f68368cb0a_44 e c :=
  supported_iff check_c8f68368cb0a_44 e c
example : tests check_c8f68368cb0a_44 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第四十九条（节选）　执法检查组成员，按照精干、效能的原则，从常务委员会组成人员、有关专门委员会组成人员或者常务委员会有关工作机构的人员中确定，可以根据有关规定邀请人民代表大会代表参加，
可选委托、授权及邀请
-/
def check_c8f68368cb0a_49 : Rule := ⟨"执法检查组成员，按照精干、效能的原则，从常务委员会组成人员、有关专门委员会组成人员或者常务委员会有关工作机构的人员中确定，", none, some "根据有关规定", .entrust, "邀请", "人民代表大会代表参加"⟩
theorem rule_c8f68368cb0a_49 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_49 e c = .supported ↔ supported check_c8f68368cb0a_49 e c :=
  supported_iff check_c8f68368cb0a_49 e c
example : tests check_c8f68368cb0a_49 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十一条（节选）　根据常务委员会的执法检查方案，常务委员会开展执法检查前可以召开执法检查动员会，
可选议事与提交程序
-/
def check_c8f68368cb0a_51 : Rule := ⟨"根据常务委员会的执法检查方案，常务委员会开展执法检查前", none, none, .convene, "召开", "执法检查动员会"⟩
theorem rule_c8f68368cb0a_51 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_51 e c = .supported ↔ supported check_c8f68368cb0a_51 e c :=
  supported_iff check_c8f68368cb0a_51 e c
example : tests check_c8f68368cb0a_51 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十八条（节选）　常务委员会会议审议执法检查报告审议意见研究处理情况或者决议执行情况的报告，主任会议可以决定提请常务委员会会议对报告机关、报告涉及单位的审议意见办理工作或者决议执行工作进行满意度测评。
可选决策程序
-/
def check_c8f68368cb0a_58 : Rule := ⟨"常务委员会会议审议执法检查报告审议意见研究处理情况或者决议执行情况的报告，主任会议", none, none, .decision, "决定", "提请常务委员会会议对报告机关、报告涉及单位的审议意见办理工作或者决议执行工作进行满意度测评"⟩
theorem rule_c8f68368cb0a_58 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_58 e c = .supported ↔ supported check_c8f68368cb0a_58 e c :=
  supported_iff check_c8f68368cb0a_58 e c
example : tests check_c8f68368cb0a_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第五十九条（节选）　对执法检查中发现的特别重大问题，或者执法中存在的普遍性、倾向性问题，可以依法开展询问、专题询问或者质询。
可选组织及规划
-/
def check_c8f68368cb0a_59 : Rule := ⟨"对执法检查中发现的特别重大问题，或者执法中存在的普遍性、倾向性问题，", none, some "依法", .organization, "开展", "询问、专题询问或者质询"⟩
theorem rule_c8f68368cb0a_59 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_59 e c = .supported ↔ supported check_c8f68368cb0a_59 e c :=
  supported_iff check_c8f68368cb0a_59 e c
example : tests check_c8f68368cb0a_59 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十七条（节选）　常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，可以召开全体会议、联组会议或者分组会议，
可选议事与提交程序
-/
def check_c8f68368cb0a_67 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "全体会议、联组会议或者分组会议"⟩
theorem rule_c8f68368cb0a_67 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_67 e c = .supported ↔ supported check_c8f68368cb0a_67 e c :=
  supported_iff check_c8f68368cb0a_67 e c
example : tests check_c8f68368cb0a_67 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第八十四条（节选）　常务委员会根据调查报告，可以作出相应的决议、决定。
可选决策程序
-/
def check_c8f68368cb0a_84 : Rule := ⟨"常务委员会根据调查报告，", none, none, .decision, "作出", "相应的决议、决定"⟩
theorem rule_c8f68368cb0a_84 (e : Evidence) (c : Claim) :
    review check_c8f68368cb0a_84 e c = .supported ↔ supported check_c8f68368cb0a_84 e c :=
  supported_iff check_c8f68368cb0a_84 e c
example : tests check_c8f68368cb0a_84 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第八条（节选）　乡镇、街道、开发区（工业园区）、职工人数较多的社区可以建立与其相适应的工会组织。
可选组织及规划
-/
def check_77dc3832dd4d_8 : Rule := ⟨"乡镇、街道、开发区（工业园区）、职工人数较多的社区", none, none, .organization, "建立", "与其相适应的工会组织"⟩
theorem rule_77dc3832dd4d_8 (e : Evidence) (c : Claim) :
    review check_77dc3832dd4d_8 e c = .supported ↔ supported check_77dc3832dd4d_8 e c :=
  supported_iff check_77dc3832dd4d_8 e c
example : tests check_77dc3832dd4d_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第二十五条（节选）　仲裁庭审理劳动争议案件，可以邀请工会代表或者工会兼职劳动争议仲裁员参加仲裁。
可选委托、授权及邀请
-/
def check_77dc3832dd4d_25 : Rule := ⟨"仲裁庭审理劳动争议案件，", none, none, .entrust, "邀请", "工会代表或者工会兼职劳动争议仲裁员参加仲裁"⟩
theorem rule_77dc3832dd4d_25 (e : Evidence) (c : Claim) :
    review check_77dc3832dd4d_25 e c = .supported ↔ supported check_77dc3832dd4d_25 e c :=
  supported_iff check_77dc3832dd4d_25 e c
example : tests check_77dc3832dd4d_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十四条（节选）　工会监督用人单位按照政府有关规定为职工缴纳各项社会保险金，协助用人单位共同做好社会保险工作，工会可以组织职工开展互助互济活动。
可选组织及规划
-/
def check_77dc3832dd4d_34 : Rule := ⟨"工会监督用人单位按照政府有关规定为职工缴纳各项社会保险金，协助用人单位共同做好社会保险工作，工会", none, none, .organization, "组织", "职工开展互助互济活动"⟩
theorem rule_77dc3832dd4d_34 (e : Evidence) (c : Claim) :
    review check_77dc3832dd4d_34 e c = .supported ↔ supported check_77dc3832dd4d_34 e c :=
  supported_iff check_77dc3832dd4d_34 e c
example : tests check_77dc3832dd4d_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十五条（节选）　县级以上地方总工会、省级产业工会可以建立法律服务或者法律援助组织，
可选组织及规划
-/
def check_77dc3832dd4d_35 : Rule := ⟨"县级以上地方总工会、省级产业工会", none, none, .organization, "建立", "法律服务或者法律援助组织"⟩
theorem rule_77dc3832dd4d_35 (e : Evidence) (c : Claim) :
    review check_77dc3832dd4d_35 e c = .supported ↔ supported check_77dc3832dd4d_35 e c :=
  supported_iff check_77dc3832dd4d_35 e c
example : tests check_77dc3832dd4d_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第十五条（节选）　人数较多或居住分散的村可以设立村民代表会议。
可选组织及规划
-/
def check_e485c6895669_15 : Rule := ⟨"人数较多或居住分散的村", none, none, .organization, "设立", "村民代表会议"⟩
theorem rule_e485c6895669_15 (e : Evidence) (c : Claim) :
    review check_e485c6895669_15 e c = .supported ↔ supported check_e485c6895669_15 e c :=
  supported_iff check_e485c6895669_15 e c
example : tests check_e485c6895669_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国民办教育促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406ffb8b325be
原文节选
第三十三条（节选）　营利性民办学校的举办者可以取得办学收益，
可选办理方式
-/
def check_2d6dc5288e99_33 : Rule := ⟨"营利性民办学校的举办者", none, none, .method, "取得", "办学收益"⟩
theorem rule_2d6dc5288e99_33 (e : Evidence) (c : Claim) :
    review check_2d6dc5288e99_33 e c = .supported ↔ supported check_2d6dc5288e99_33 e c :=
  supported_iff check_2d6dc5288e99_33 e c
example : tests check_2d6dc5288e99_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十六条（节选）　在特殊情况下，省防汛指挥机构可以决定提前或者延长汛期。
可选决策程序
-/
def check_45377f78dd0a_16 : Rule := ⟨"在特殊情况下，省防汛指挥机构", none, none, .decision, "决定", "提前或者延长汛期"⟩
theorem rule_45377f78dd0a_16 (e : Evidence) (c : Claim) :
    review check_45377f78dd0a_16 e c = .supported ↔ supported check_45377f78dd0a_16 e c :=
  supported_iff check_45377f78dd0a_16 e c
example : tests check_45377f78dd0a_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三十一条（节选）　未经专利权人许可，对其专利实施的侵权行为，专利权人或者利害关系人可以请求管理专利工作的部门处理，
可选申请及提议
-/
def check_f1f6318e690d_31 : Rule := ⟨"未经专利权人许可，对其专利实施的侵权行为，专利权人或者利害关系人", none, none, .request, "请求", "管理专利工作的部门处理"⟩
theorem rule_f1f6318e690d_31 (e : Evidence) (c : Claim) :
    review check_f1f6318e690d_31 e c = .supported ↔ supported check_f1f6318e690d_31 e c :=
  supported_iff check_f1f6318e690d_31 e c
example : tests check_f1f6318e690d_31 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第九条（节选）　必要时，可以临时召集主席团会议。
可选议事与提交程序
-/
def check_f551fca05c1d_9 : Rule := ⟨"必要时，", some "必要时", some "临时", .convene, "召集", "主席团会议"⟩
theorem rule_f551fca05c1d_9 (e : Evidence) (c : Claim) :
    review check_f551fca05c1d_9 e c = .supported ↔ supported check_f551fca05c1d_9 e c :=
  supported_iff check_f551fca05c1d_9 e c
example : tests check_f551fca05c1d_9 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_1760ab9b4aa8_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_1760ab9b4aa8_25 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_25 e c = .supported ↔ supported check_1760ab9b4aa8_25 e c :=
  supported_iff check_1760ab9b4aa8_25 e c
example : tests check_1760ab9b4aa8_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第二十九条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_1760ab9b4aa8_29 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_1760ab9b4aa8_29 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_29 e c = .supported ↔ supported check_1760ab9b4aa8_29 e c :=
  supported_iff check_1760ab9b4aa8_29 e c
example : tests check_1760ab9b4aa8_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1760ab9b4aa8_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1760ab9b4aa8_31 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_31 e c = .supported ↔ supported check_1760ab9b4aa8_31 e c :=
  supported_iff check_1760ab9b4aa8_31 e c
example : tests check_1760ab9b4aa8_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1760ab9b4aa8_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1760ab9b4aa8_53 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_53 e c = .supported ↔ supported check_1760ab9b4aa8_53 e c :=
  supported_iff check_1760ab9b4aa8_53 e c
example : tests check_1760ab9b4aa8_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第五十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1760ab9b4aa8_56 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1760ab9b4aa8_56 (e : Evidence) (c : Claim) :
    review check_1760ab9b4aa8_56 e c = .supported ↔ supported check_1760ab9b4aa8_56 e c :=
  supported_iff check_1760ab9b4aa8_56 e c
example : tests check_1760ab9b4aa8_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第十八条（节选）　主任会议可以作出决定，
可选决策程序
-/
def check_18882679a19f_18 : Rule := ⟨"主任会议", none, none, .decision, "作出", "决定"⟩
theorem rule_18882679a19f_18 (e : Evidence) (c : Claim) :
    review check_18882679a19f_18 e c = .supported ↔ supported check_18882679a19f_18 e c :=
  supported_iff check_18882679a19f_18 e c
example : tests check_18882679a19f_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十一条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_ccd1be703674_11 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_ccd1be703674_11 (e : Evidence) (c : Claim) :
    review check_ccd1be703674_11 e c = .supported ↔ supported check_ccd1be703674_11 e c :=
  supported_iff check_ccd1be703674_11 e c
example : tests check_ccd1be703674_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第十四条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_ccd1be703674_14 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_ccd1be703674_14 (e : Evidence) (c : Claim) :
    review check_ccd1be703674_14 e c = .supported ↔ supported check_ccd1be703674_14 e c :=
  supported_iff check_ccd1be703674_14 e c
example : tests check_ccd1be703674_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十条（节选）　主任会议根据工作需要，可以委托常务委员会的有关办事机构或者工作机构起草议案草案，
可选委托、授权及邀请
-/
def check_ccd1be703674_20 : Rule := ⟨"主任会议根据工作需要，", none, none, .entrust, "委托", "常务委员会的有关办事机构或者工作机构起草议案草案"⟩
theorem rule_ccd1be703674_20 (e : Evidence) (c : Claim) :
    review check_ccd1be703674_20 e c = .supported ↔ supported check_ccd1be703674_20 e c :=
  supported_iff check_ccd1be703674_20 e c
example : tests check_ccd1be703674_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第二十二条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_ccd1be703674_22 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_ccd1be703674_22 (e : Evidence) (c : Claim) :
    review check_ccd1be703674_22 e c = .supported ↔ supported check_ccd1be703674_22 e c :=
  supported_iff check_ccd1be703674_22 e c
example : tests check_ccd1be703674_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十七条（节选）　主任会议可以根据工作报告中的建议、常务委员会组成人员的审议意见，提出有关法规问题或者重大问题的决定的议案，
可选申请及提议
-/
def check_ccd1be703674_37 : Rule := ⟨"主任会议", none, some "根据工作报告中的建议、常务委员会组成人员的审议意见", .request, "提出", "有关法规问题或者重大问题的决定的议案"⟩
theorem rule_ccd1be703674_37 (e : Evidence) (c : Claim) :
    review check_ccd1be703674_37 e c = .supported ↔ supported check_ccd1be703674_37 e c :=
  supported_iff check_ccd1be703674_37 e c
example : tests check_ccd1be703674_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十二条（节选）　主席团认为必要时，可以召开大会全体会议就某些议案和有关报告进行讨论、审议。
可选议事与提交程序
-/
def check_9e9f764b8b56_12 : Rule := ⟨"主席团认为必要时，", none, none, .convene, "召开", "大会全体会议就某些议案和有关报告进行讨论、审议"⟩
theorem rule_9e9f764b8b56_12 (e : Evidence) (c : Claim) :
    review check_9e9f764b8b56_12 e c = .supported ↔ supported check_9e9f764b8b56_12 e c :=
  supported_iff check_9e9f764b8b56_12 e c
example : tests check_9e9f764b8b56_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十七条（节选）　省人民代表大会常务委员会办事机构和工作机构的负责人、参加省政协会议的人员、其他有关机关和团体的负责人、全国人民代表大会代表，经省人民代表大会常务委员会决定，可以列席省人民代表大会会议。
可选议事与提交程序
-/
def check_9e9f764b8b56_17 : Rule := ⟨"省人民代表大会常务委员会办事机构和工作机构的负责人、参加省政协会议的人员、其他有关机关和团体的负责人、全国人民代表大会代表，经省人民代表大会常务委员会决定，", some "经省人民代表大会常务委员会决定", none, .convene, "列席", "省人民代表大会会议"⟩
theorem rule_9e9f764b8b56_17 (e : Evidence) (c : Claim) :
    review check_9e9f764b8b56_17 e c = .supported ↔ supported check_9e9f764b8b56_17 e c :=
  supported_iff check_9e9f764b8b56_17 e c
example : tests check_9e9f764b8b56_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第三十三条（节选）　常务委员会进一步审议时，根据情况，可以作出相应的决议。
可选决策程序
-/
def check_9e9f764b8b56_33 : Rule := ⟨"常务委员会进一步审议时，根据情况，", none, none, .decision, "作出", "相应的决议"⟩
theorem rule_9e9f764b8b56_33 (e : Evidence) (c : Claim) :
    review check_9e9f764b8b56_33 e c = .supported ↔ supported check_9e9f764b8b56_33 e c :=
  supported_iff check_9e9f764b8b56_33 e c
example : tests check_9e9f764b8b56_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第九条（节选）　人民调解委员会根据需要可以聘任人民调解员。
可选办理方式
-/
def check_93e482a949c5_9 : Rule := ⟨"人民调解委员会根据需要", none, none, .method, "聘任", "人民调解员"⟩
theorem rule_93e482a949c5_9 (e : Evidence) (c : Claim) :
    review check_93e482a949c5_9 e c = .supported ↔ supported check_93e482a949c5_9 e c :=
  supported_iff check_93e482a949c5_9 e c
example : tests check_93e482a949c5_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十九条（节选）　人民调解委员会调解矛盾纠纷可以邀请有关单位和个人参加，
可选委托、授权及邀请
-/
def check_93e482a949c5_19 : Rule := ⟨"人民调解委员会调解矛盾纠纷", none, none, .entrust, "邀请", "有关单位和个人参加"⟩
theorem rule_93e482a949c5_19 (e : Evidence) (c : Claim) :
    review check_93e482a949c5_19 e c = .supported ↔ supported check_93e482a949c5_19 e c :=
  supported_iff check_93e482a949c5_19 e c
example : tests check_93e482a949c5_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十六条（节选）　鼓励合理开发利用传统村落内的历史文化资源，在不破坏基本建筑结构的前提下，可以利用传统建筑作为村史馆、博物馆、传习所、社区书屋、文化站等场所，
可选办理方式
-/
def check_2faf9ab3acd2_36 : Rule := ⟨"鼓励合理开发利用传统村落内的历史文化资源，在不破坏基本建筑结构的前提下，", none, none, .method, "利用", "传统建筑作为村史馆、博物馆、传习所、社区书屋、文化站等场所"⟩
theorem rule_2faf9ab3acd2_36 (e : Evidence) (c : Claim) :
    review check_2faf9ab3acd2_36 e c = .supported ↔ supported check_2faf9ab3acd2_36 e c :=
  supported_iff check_2faf9ab3acd2_36 e c
example : tests check_2faf9ab3acd2_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十一条（节选）　出资额或者与本社交易量（额）较大的成员，按照章程规定可以享有附加表决权。
可选办理方式
-/
def check_cb02cc99a150_11 : Rule := ⟨"出资额或者与本社交易量（额）较大的成员，按照章程规定", none, none, .method, "享有", "附加表决权"⟩
theorem rule_cb02cc99a150_11 (e : Evidence) (c : Claim) :
    review check_cb02cc99a150_11 e c = .supported ↔ supported check_cb02cc99a150_11 e c :=
  supported_iff check_cb02cc99a150_11 e c
example : tests check_cb02cc99a150_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十三条（节选）　供销合作社可以设立社有资本投资公司或者运营公司。
可选组织及规划
-/
def check_cb02cc99a150_33 : Rule := ⟨"供销合作社", none, none, .organization, "设立", "社有资本投资公司或者运营公司"⟩
theorem rule_cb02cc99a150_33 (e : Evidence) (c : Claim) :
    review check_cb02cc99a150_33 e c = .supported ↔ supported check_cb02cc99a150_33 e c :=
  supported_iff check_cb02cc99a150_33 e c
example : tests check_cb02cc99a150_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十三条（节选）　研究开发机构、高等院校可以设立科技成果转化工作机构，
可选组织及规划
-/
def check_f0cd6d75015f_23 : Rule := ⟨"研究开发机构、高等院校", none, none, .organization, "设立", "科技成果转化工作机构"⟩
theorem rule_f0cd6d75015f_23 (e : Evidence) (c : Claim) :
    review check_f0cd6d75015f_23 e c = .supported ↔ supported check_f0cd6d75015f_23 e c :=
  supported_iff check_f0cd6d75015f_23 e c
example : tests check_f0cd6d75015f_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十六条（节选）　利用本省财政资金设立的研究开发机构、高等院校在科技成果完成人提出签订科技成果转化协议之日起超过三个月无正当理由不与其签订科技成果转化协议的，经其主管部门备案后，科技成果完成人可以自行组织实施转化。
可选组织及规划
-/
def check_f0cd6d75015f_26 : Rule := ⟨"利用本省财政资金设立的研究开发机构、高等院校在科技成果完成人提出签订科技成果转化协议之日起超过三个月无正当理由不与其签订科技成果转化协议的，经其主管部门备案后，科技成果完成人", none, some "自行", .organization, "组织实施", "转化"⟩
theorem rule_f0cd6d75015f_26 (e : Evidence) (c : Claim) :
    review check_f0cd6d75015f_26 e c = .supported ↔ supported check_f0cd6d75015f_26 e c :=
  supported_iff check_f0cd6d75015f_26 e c
example : tests check_f0cd6d75015f_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十一条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，可以采取股权奖励和现金奖励等方式激励科技人员开展科技成果转化。
可选办理方式
-/
def check_f0cd6d75015f_31 : Rule := ⟨"鼓励企业建立健全科技成果转化的激励分配机制，", none, none, .method, "采取", "股权奖励和现金奖励等方式激励科技人员开展科技成果转化"⟩
theorem rule_f0cd6d75015f_31 (e : Evidence) (c : Claim) :
    review check_f0cd6d75015f_31 e c = .supported ↔ supported check_f0cd6d75015f_31 e c :=
  supported_iff check_f0cd6d75015f_31 e c
example : tests check_f0cd6d75015f_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第二十条（节选）　见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人可以给予适当补偿。
可选办理方式
-/
def check_4596a561c399_20 : Rule := ⟨"见义勇为人员因保护他人民事权益使自己受到损害的，由侵权人承担民事责任，受益人", none, none, .method, "给予", "适当补偿"⟩
theorem rule_4596a561c399_20 (e : Evidence) (c : Claim) :
    review check_4596a561c399_20 e c = .supported ↔ supported check_4596a561c399_20 e c :=
  supported_iff check_4596a561c399_20 e c
example : tests check_4596a561c399_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第三十一条（节选）　有条件的公共法律服务中心，可以提供律师远程视频会见服务。
可选办理方式
-/
def check_711c07427cd1_31 : Rule := ⟨"有条件的公共法律服务中心，", none, none, .method, "提供", "律师远程视频会见服务"⟩
theorem rule_711c07427cd1_31 (e : Evidence) (c : Claim) :
    review check_711c07427cd1_31 e c = .supported ↔ supported check_711c07427cd1_31 e c :=
  supported_iff check_711c07427cd1_31 e c
example : tests check_711c07427cd1_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第十条（节选）　省人民代表大会常务委员会办公厅可以根据会议情况邀请有关公民旁听会议。
可选委托、授权及邀请
-/
def check_b5e5433c1ca5_10 : Rule := ⟨"省人民代表大会常务委员会办公厅", none, some "根据会议情况", .entrust, "邀请", "有关公民旁听会议"⟩
theorem rule_b5e5433c1ca5_10 (e : Evidence) (c : Claim) :
    review check_b5e5433c1ca5_10 e c = .supported ↔ supported check_b5e5433c1ca5_10 e c :=
  supported_iff check_b5e5433c1ca5_10 e c
example : tests check_b5e5433c1ca5_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省公民献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288228a73b41
原文节选
第十条（节选）　无偿献血的公民，发给国务院卫生行政部门制作的无偿献血证书，有关单位可以给予适当补贴。
可选办理方式
-/
def check_ca6aba71fa52_10 : Rule := ⟨"无偿献血的公民，发给国务院卫生行政部门制作的无偿献血证书，有关单位", none, none, .method, "给予", "适当补贴"⟩
theorem rule_ca6aba71fa52_10 (e : Evidence) (c : Claim) :
    review check_ca6aba71fa52_10 e c = .supported ↔ supported check_ca6aba71fa52_10 e c :=
  supported_iff check_ca6aba71fa52_10 e c
example : tests check_ca6aba71fa52_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第四十五条（节选）　养老服务机构吸纳高校毕业生、就业困难人员等就业，可以按照规定享受社会保险补贴、就业见习补贴等政策。
可选办理方式
-/
def check_45cf83735c66_45 : Rule := ⟨"养老服务机构吸纳高校毕业生、就业困难人员等就业，", none, some "按照规定", .method, "享受", "社会保险补贴、就业见习补贴等政策"⟩
theorem rule_45cf83735c66_45 (e : Evidence) (c : Claim) :
    review check_45cf83735c66_45 e c = .supported ↔ supported check_45cf83735c66_45 e c :=
  supported_iff check_45cf83735c66_45 e c
example : tests check_45cf83735c66_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第十九条（节选）　纳入农村公路项目库的一般农村公路建设项目可以直接进行施工图设计。
可选办理方式
-/
def check_a98e25c936a4_19 : Rule := ⟨"纳入农村公路项目库的一般农村公路建设项目", none, some "直接", .method, "进行", "施工图设计"⟩
theorem rule_a98e25c936a4_19 (e : Evidence) (c : Claim) :
    review check_a98e25c936a4_19 e c = .supported ↔ supported check_a98e25c936a4_19 e c :=
  supported_iff check_a98e25c936a4_19 e c
example : tests check_a98e25c936a4_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三十五条（节选）　国家投资的贫困村小型公共基础设施项目的建设管理，可以采取村民自建方式组织实施，
可选办理方式
-/
def check_e3cbfb10407a_35 : Rule := ⟨"国家投资的贫困村小型公共基础设施项目的建设管理，", none, none, .method, "采取", "村民自建方式组织实施"⟩
theorem rule_e3cbfb10407a_35 (e : Evidence) (c : Claim) :
    review check_e3cbfb10407a_35 e c = .supported ↔ supported check_e3cbfb10407a_35 e c :=
  supported_iff check_e3cbfb10407a_35 e c
example : tests check_e3cbfb10407a_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第二十一条（节选）　对捐赠人可以给予鼓励和表彰；
可选办理方式
-/
def check_98f9dab39c31_21 : Rule := ⟨"对捐赠人", none, none, .method, "给予", "鼓励和表彰"⟩
theorem rule_98f9dab39c31_21 (e : Evidence) (c : Claim) :
    review check_98f9dab39c31_21 e c = .supported ↔ supported check_98f9dab39c31_21 e c :=
  supported_iff check_98f9dab39c31_21 e c
example : tests check_98f9dab39c31_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十八条（节选）　经审查并沟通，不能取得一致意见的，备案审查工作机构可以提出建议修改或者废止规范性文件的书面审查意见，
可选申请及提议
-/
def check_7247cfc6f78e_38 : Rule := ⟨"经审查并沟通，不能取得一致意见的，备案审查工作机构", none, none, .request, "提出", "建议修改或者废止规范性文件的书面审查意见"⟩
theorem rule_7247cfc6f78e_38 (e : Evidence) (c : Claim) :
    review check_7247cfc6f78e_38 e c = .supported ↔ supported check_7247cfc6f78e_38 e c :=
  supported_iff check_7247cfc6f78e_38 e c
example : tests check_7247cfc6f78e_38 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十四条（节选）　选择房屋产权调换的，产权调换房屋交付前，被征收人可以选择临时安置补偿，
可选办理方式
-/
def check_22082081f069_34 : Rule := ⟨"选择房屋产权调换的，产权调换房屋交付前，被征收人", none, none, .method, "选择", "临时安置补偿"⟩
theorem rule_22082081f069_34 (e : Evidence) (c : Claim) :
    review check_22082081f069_34 e c = .supported ↔ supported check_22082081f069_34 e c :=
  supported_iff check_22082081f069_34 e c
example : tests check_22082081f069_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第十七条（节选）　融资租赁公司依照有关规定可以采取直接租赁、转租赁、委托租赁、联合租赁等形式开展融资租赁业务，
可选办理方式
-/
def check_11fdf6b33132_17 : Rule := ⟨"融资租赁公司依照有关规定", none, none, .method, "采取", "直接租赁、转租赁、委托租赁、联合租赁等形式开展融资租赁业务"⟩
theorem rule_11fdf6b33132_17 (e : Evidence) (c : Claim) :
    review check_11fdf6b33132_17 e c = .supported ↔ supported check_11fdf6b33132_17 e c :=
  supported_iff check_11fdf6b33132_17 e c
example : tests check_11fdf6b33132_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四十一条（节选）　在当地环境容量范围内，可以选择经济、适用、安全的处理、处置技术，
可选办理方式
-/
def check_3b3cf57934b0_41 : Rule := ⟨"在当地环境容量范围内，", none, none, .method, "选择", "经济、适用、安全的处理、处置技术"⟩
theorem rule_3b3cf57934b0_41 (e : Evidence) (c : Claim) :
    review check_3b3cf57934b0_41 e c = .supported ↔ supported check_3b3cf57934b0_41 e c :=
  supported_iff check_3b3cf57934b0_41 e c
example : tests check_3b3cf57934b0_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第十二条（节选）　居民选举委员会成员的分工可以通过内部协商或者投票决定，
可选办理方式
-/
def check_460ad363fe79_12 : Rule := ⟨"居民选举委员会成员的分工", none, none, .method, "通过", "内部协商或者投票决定"⟩
theorem rule_460ad363fe79_12 (e : Evidence) (c : Claim) :
    review check_460ad363fe79_12 e c = .supported ↔ supported check_460ad363fe79_12 e c :=
  supported_iff check_460ad363fe79_12 e c
example : tests check_460ad363fe79_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第十条（节选）　基层法律服务所和基层法律服务工作者可以依法成立基层法律服务行业组织，
可选组织及规划
-/
def check_fa60f12b1b44_10 : Rule := ⟨"基层法律服务所和基层法律服务工作者", none, some "依法", .organization, "成立", "基层法律服务行业组织"⟩
theorem rule_fa60f12b1b44_10 (e : Evidence) (c : Claim) :
    review check_fa60f12b1b44_10 e c = .supported ↔ supported check_fa60f12b1b44_10 e c :=
  supported_iff check_fa60f12b1b44_10 e c
example : tests check_fa60f12b1b44_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三十二条（节选）　农村集中安置点基础设施、城（集）镇、工矿企业、水利、交通、电力和电信等移民工程项目，按照国家和省有关规定可以实行代建。
可选办理方式
-/
def check_eec87d4dc73c_32 : Rule := ⟨"农村集中安置点基础设施、城（集）镇、工矿企业、水利、交通、电力和电信等移民工程项目，按照国家和省有关规定", none, none, .method, "实行", "代建"⟩
theorem rule_eec87d4dc73c_32 (e : Evidence) (c : Claim) :
    review check_eec87d4dc73c_32 e c = .supported ↔ supported check_eec87d4dc73c_32 e c :=
  supported_iff check_eec87d4dc73c_32 e c
example : tests check_eec87d4dc73c_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第九条（节选）　省人民政府根据大气环境质量状况和经济、技术条件，可以制定严于国家标准的大气环境质量标准和大气污染物排放标准，
可选组织及规划
-/
def check_f8489137bad8_9 : Rule := ⟨"省人民政府根据大气环境质量状况和经济、技术条件，", none, none, .organization, "制定", "严于国家标准的大气环境质量标准和大气污染物排放标准"⟩
theorem rule_f8489137bad8_9 (e : Evidence) (c : Claim) :
    review check_f8489137bad8_9 e c = .supported ↔ supported check_f8489137bad8_9 e c :=
  supported_iff check_f8489137bad8_9 e c
example : tests check_f8489137bad8_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六十一条（节选）　宗教团体、宗教院校、宗教活动场所对其管理、使用的其他房屋、土地，按照国家有关规定办理许可后，可以依法开展以自养为目的的经营活动。
可选组织及规划
-/
def check_41b71eea06fb_61 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所对其管理、使用的其他房屋、土地，按照国家有关规定办理许可后，", none, some "依法", .organization, "开展", "以自养为目的的经营活动"⟩
theorem rule_41b71eea06fb_61 (e : Evidence) (c : Claim) :
    review check_41b71eea06fb_61 e c = .supported ↔ supported check_41b71eea06fb_61 e c :=
  supported_iff check_41b71eea06fb_61 e c
example : tests check_41b71eea06fb_61 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第八条（节选）　家庭农场依法依规可以享受财政的直接补助和项目支持，
可选办理方式
-/
def check_bbe9936eb733_8 : Rule := ⟨"家庭农场依法依规", none, none, .method, "享受", "财政的直接补助和项目支持"⟩
theorem rule_bbe9936eb733_8 (e : Evidence) (c : Claim) :
    review check_bbe9936eb733_8 e c = .supported ↔ supported check_bbe9936eb733_8 e c :=
  supported_iff check_bbe9936eb733_8 e c
example : tests check_bbe9936eb733_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第五条（节选）　人大街道工委每三个月至少召开一次会议，根据工作需要可以临时召开会议。
可选议事与提交程序
-/
def check_ea068b789041_5 : Rule := ⟨"人大街道工委每三个月至少召开一次会议，根据工作需要", some "根据工作需要", some "临时", .convene, "召开", "会议"⟩
theorem rule_ea068b789041_5 (e : Evidence) (c : Claim) :
    review check_ea068b789041_5 e c = .supported ↔ supported check_ea068b789041_5 e c :=
  supported_iff check_ea068b789041_5 e c
example : tests check_ea068b789041_5 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十条（节选）　人大街道工委可以组织街道辖区内人民代表大会代表、居民代表、街道办事处和有关单位以及社会有关方面，
可选组织及规划
-/
def check_ea068b789041_10 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "街道辖区内人民代表大会代表、居民代表、街道办事处和有关单位以及社会有关方面"⟩
theorem rule_ea068b789041_10 (e : Evidence) (c : Claim) :
    review check_ea068b789041_10 e c = .supported ↔ supported check_ea068b789041_10 e c :=
  supported_iff check_ea068b789041_10 e c
example : tests check_ea068b789041_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第七条（节选）　县级以上地方行政区域可以依法设立志愿者联合会，
可选组织及规划
-/
def check_1daca8618902_7 : Rule := ⟨"县级以上地方行政区域", none, some "依法", .organization, "设立", "志愿者联合会"⟩
theorem rule_1daca8618902_7 (e : Evidence) (c : Claim) :
    review check_1daca8618902_7 e c = .supported ↔ supported check_1daca8618902_7 e c :=
  supported_iff check_1daca8618902_7 e c
example : tests check_1daca8618902_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二十三条（节选）　志愿服务活动的组织者、志愿者、接受志愿服务的单位或者个人可以签订书面协议，
可选办理方式
-/
def check_1daca8618902_23 : Rule := ⟨"志愿服务活动的组织者、志愿者、接受志愿服务的单位或者个人", none, none, .method, "签订", "书面协议"⟩
theorem rule_1daca8618902_23 (e : Evidence) (c : Claim) :
    review check_1daca8618902_23 e c = .supported ↔ supported check_1daca8618902_23 e c :=
  supported_iff check_1daca8618902_23 e c
example : tests check_1daca8618902_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第三十九条（节选）　在志愿服务活动中发生争议的，当事人可以协商解决，
可选办理方式
-/
def check_1daca8618902_39 : Rule := ⟨"在志愿服务活动中发生争议的，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_1daca8618902_39 (e : Evidence) (c : Claim) :
    review check_1daca8618902_39 e c = .supported ↔ supported check_1daca8618902_39 e c :=
  supported_iff check_1daca8618902_39 e c
example : tests check_1daca8618902_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第二十六条（节选）　需由上级政务服务部门复审和终审的审批事项，政务服务部门可以实行上下级联网审批。
可选办理方式
-/
def check_30b9508c6962_26 : Rule := ⟨"需由上级政务服务部门复审和终审的审批事项，政务服务部门", none, none, .method, "实行", "上下级联网审批"⟩
theorem rule_30b9508c6962_26 (e : Evidence) (c : Claim) :
    review check_30b9508c6962_26 e c = .supported ↔ supported check_30b9508c6962_26 e c :=
  supported_iff check_30b9508c6962_26 e c
example : tests check_30b9508c6962_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第二十条（节选）　对政府投资建设领域的特定事项，可以进行专项审计或者审计调查。
可选办理方式
-/
def check_cf9894ad5548_20 : Rule := ⟨"对政府投资建设领域的特定事项，", none, none, .method, "进行", "专项审计或者审计调查"⟩
theorem rule_cf9894ad5548_20 (e : Evidence) (c : Claim) :
    review check_cf9894ad5548_20 e c = .supported ↔ supported check_cf9894ad5548_20 e c :=
  supported_iff check_cf9894ad5548_20 e c
example : tests check_cf9894ad5548_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第十五条（节选）　根据旅游发展规划，县级以上地方人民政府可以编制重点旅游资源开发利用的专项规划，
可选组织及规划
-/
def check_c49cfdfca5ba_15 : Rule := ⟨"根据旅游发展规划，县级以上地方人民政府", none, none, .organization, "编制", "重点旅游资源开发利用的专项规划"⟩
theorem rule_c49cfdfca5ba_15 (e : Evidence) (c : Claim) :
    review check_c49cfdfca5ba_15 e c = .supported ↔ supported check_c49cfdfca5ba_15 e c :=
  supported_iff check_c49cfdfca5ba_15 e c
example : tests check_c49cfdfca5ba_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十一条（节选）　城镇和乡村居民可以利用自有住宅或者其他条件依法从事旅游经营，
可选办理方式
-/
def check_c49cfdfca5ba_51 : Rule := ⟨"城镇和乡村居民", none, none, .method, "利用", "自有住宅或者其他条件依法从事旅游经营"⟩
theorem rule_c49cfdfca5ba_51 (e : Evidence) (c : Claim) :
    review check_c49cfdfca5ba_51 e c = .supported ↔ supported check_c49cfdfca5ba_51 e c :=
  supported_iff check_c49cfdfca5ba_51 e c
example : tests check_c49cfdfca5ba_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e4f8660b
原文节选
第七条（节选）　村务公开同时可以通过会议、宣传单、广播或者网络等方式公开村务。
可选办理方式
-/
def check_818dbe345820_7 : Rule := ⟨"村务公开同时", none, none, .method, "通过", "会议、宣传单、广播或者网络等方式公开村务"⟩
theorem rule_818dbe345820_7 (e : Evidence) (c : Claim) :
    review check_818dbe345820_7 e c = .supported ↔ supported check_818dbe345820_7 e c :=
  supported_iff check_818dbe345820_7 e c
example : tests check_818dbe345820_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第十二条（节选）　村民选举委员会成员的分工可以通过内部协商或者投票决定，
可选办理方式
-/
def check_68b2532774be_12 : Rule := ⟨"村民选举委员会成员的分工", none, none, .method, "通过", "内部协商或者投票决定"⟩
theorem rule_68b2532774be_12 (e : Evidence) (c : Claim) :
    review check_68b2532774be_12 e c = .supported ↔ supported check_68b2532774be_12 e c :=
  supported_iff check_68b2532774be_12 e c
example : tests check_68b2532774be_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十三条（节选）　单位和个人持有合法证明，可以利用已经开放的档案。
可选办理方式
-/
def check_0228fd29d47e_23 : Rule := ⟨"单位和个人持有合法证明，", none, none, .method, "利用", "已经开放的档案"⟩
theorem rule_0228fd29d47e_23 (e : Evidence) (c : Claim) :
    review check_0228fd29d47e_23 e c = .supported ↔ supported check_0228fd29d47e_23 e c :=
  supported_iff check_0228fd29d47e_23 e c
example : tests check_0228fd29d47e_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十二条（节选）　必要时，县级以上地方人民政府可以发布禁火令，
可选办理方式
-/
def check_b96fa3783d71_22 : Rule := ⟨"必要时，县级以上地方人民政府", some "必要时", none, .method, "发布", "禁火令"⟩
theorem rule_b96fa3783d71_22 (e : Evidence) (c : Claim) :
    review check_b96fa3783d71_22 e c = .supported ↔ supported check_b96fa3783d71_22 e c :=
  supported_iff check_b96fa3783d71_22 e c
example : tests check_b96fa3783d71_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十八条（节选）　县级以上地方人民政府可以结合本地实际，延长本行政区域内的森林防火期和森林高火险期，
可选决策程序
-/
def check_b96fa3783d71_28 : Rule := ⟨"县级以上地方人民政府", none, some "结合本地实际", .decision, "延长", "本行政区域内的森林防火期和森林高火险期"⟩
theorem rule_b96fa3783d71_28 (e : Evidence) (c : Claim) :
    review check_b96fa3783d71_28 e c = .supported ↔ supported check_b96fa3783d71_28 e c :=
  supported_iff check_b96fa3783d71_28 e c
example : tests check_b96fa3783d71_28 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十二条（节选）　利用共有部分开展经营活动，经业主共同决定，可以授权业主委员会管理，
可选委托、授权及邀请
-/
def check_c3961b007c34_82 : Rule := ⟨"利用共有部分开展经营活动，经业主共同决定，", some "经业主共同决定", none, .entrust, "授权", "业主委员会管理"⟩
theorem rule_c3961b007c34_82 (e : Evidence) (c : Claim) :
    review check_c3961b007c34_82 e c = .supported ↔ supported check_c3961b007c34_82 e c :=
  supported_iff check_c3961b007c34_82 e c
example : tests check_c3961b007c34_82 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第九十五条（节选）　业主、业主大会、建设单位、物业服务人等可以委托评估机构对物业承接和查验、物业服务标准和费用测算、物业服务质量等进行评估，
可选委托、授权及邀请
-/
def check_c3961b007c34_95 : Rule := ⟨"业主、业主大会、建设单位、物业服务人等", none, none, .entrust, "委托", "评估机构对物业承接和查验、物业服务标准和费用测算、物业服务质量等进行评估"⟩
theorem rule_c3961b007c34_95 (e : Evidence) (c : Claim) :
    review check_c3961b007c34_95 e c = .supported ↔ supported check_c3961b007c34_95 e c :=
  supported_iff check_c3961b007c34_95 e c
example : tests check_c3961b007c34_95 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第十八条（节选）　农户可以书面委托农村集体经济组织与现代农业园区内其他经营主体协商，
可选委托、授权及邀请
-/
def check_2bb447e90871_18 : Rule := ⟨"农户", none, some "书面", .entrust, "委托", "农村集体经济组织与现代农业园区内其他经营主体协商"⟩
theorem rule_2bb447e90871_18 (e : Evidence) (c : Claim) :
    review check_2bb447e90871_18 e c = .supported ↔ supported check_2bb447e90871_18 e c :=
  supported_iff check_2bb447e90871_18 e c
example : tests check_2bb447e90871_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十七条（节选）　负责知识产权管理的部门在查处知识产权案件过程中，需要技术支持的，可以邀请行业协会、公证机构、知识产权服务机构、知识产权鉴定机构、检验检测机构等派员协助调查取证。
可选委托、授权及邀请
-/
def check_679f42f8e08b_37 : Rule := ⟨"负责知识产权管理的部门在查处知识产权案件过程中，需要技术支持的，", none, none, .entrust, "邀请", "行业协会、公证机构、知识产权服务机构、知识产权鉴定机构、检验检测机构等派员协助调查取证"⟩
theorem rule_679f42f8e08b_37 (e : Evidence) (c : Claim) :
    review check_679f42f8e08b_37 e c = .supported ↔ supported check_679f42f8e08b_37 e c :=
  supported_iff check_679f42f8e08b_37 e c
example : tests check_679f42f8e08b_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第九条（节选）　持卡人凭社会保障卡可以办理就业创业、人才人事、劳动关系、社会保险等人力资源和社会保障业务。
可选组织及规划
-/
def check_8b2d32049fc0_9 : Rule := ⟨"持卡人凭社会保障卡", none, none, .organization, "办理", "就业创业、人才人事、劳动关系、社会保险等人力资源和社会保障业务"⟩
theorem rule_8b2d32049fc0_9 (e : Evidence) (c : Claim) :
    review check_8b2d32049fc0_9 e c = .supported ↔ supported check_8b2d32049fc0_9 e c :=
  supported_iff check_8b2d32049fc0_9 e c
example : tests check_8b2d32049fc0_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十条（节选）　持卡人持社会保障卡可以按照规定办理挂号、就医、购药、医保费用结算等医疗健康与医疗保障业务。
可选组织及规划
-/
def check_8b2d32049fc0_10 : Rule := ⟨"持卡人持社会保障卡", none, some "按照规定", .organization, "办理", "挂号、就医、购药、医保费用结算等医疗健康与医疗保障业务"⟩
theorem rule_8b2d32049fc0_10 (e : Evidence) (c : Claim) :
    review check_8b2d32049fc0_10 e c = .supported ↔ supported check_8b2d32049fc0_10 e c :=
  supported_iff check_8b2d32049fc0_10 e c
example : tests check_8b2d32049fc0_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二十一条（节选）　省、市（州）、县（市、区）人民调解协会可以依法设立综合性或者行业性、专业性人民调解组织，
可选组织及规划
-/
def check_626c251a338b_21 : Rule := ⟨"省、市（州）、县（市、区）人民调解协会", none, some "依法", .organization, "设立", "综合性或者行业性、专业性人民调解组织"⟩
theorem rule_626c251a338b_21 (e : Evidence) (c : Claim) :
    review check_626c251a338b_21 e c = .supported ↔ supported check_626c251a338b_21 e c :=
  supported_iff check_626c251a338b_21 e c
example : tests check_626c251a338b_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十九条（节选）　调解过程中，可以根据实际需要，邀请与纠纷有一定关联的组织或者个人协助调解，
可选委托、授权及邀请
-/
def check_626c251a338b_39 : Rule := ⟨"调解过程中，", none, some "根据实际需要", .entrust, "邀请", "与纠纷有一定关联的组织或者个人协助调解"⟩
theorem rule_626c251a338b_39 (e : Evidence) (c : Claim) :
    review check_626c251a338b_39 e c = .supported ↔ supported check_626c251a338b_39 e c :=
  supported_iff check_626c251a338b_39 e c
example : tests check_626c251a338b_39 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第二十八条（节选）　县级以上地方红十字会可以根据当地人道需求制定接受捐赠目录，
可选组织及规划
-/
def check_1228c84fcc44_28 : Rule := ⟨"县级以上地方红十字会", none, some "根据当地人道需求", .organization, "制定", "接受捐赠目录"⟩
theorem rule_1228c84fcc44_28 (e : Evidence) (c : Claim) :
    review check_1228c84fcc44_28 e c = .supported ↔ supported check_1228c84fcc44_28 e c :=
  supported_iff check_1228c84fcc44_28 e c
example : tests check_1228c84fcc44_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十二条（节选）　职工代表大会可以根据工作需要设立专门委员会或者专门工作小组，
可选组织及规划
-/
def check_74559b725473_22 : Rule := ⟨"职工代表大会", none, some "根据工作需要", .organization, "设立", "专门委员会或者专门工作小组"⟩
theorem rule_74559b725473_22 (e : Evidence) (c : Claim) :
    review check_74559b725473_22 e c = .supported ↔ supported check_74559b725473_22 e c :=
  supported_iff check_74559b725473_22 e c
example : tests check_74559b725473_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十九条（节选）　航道机构按照养护计划具体实施航道养护，无航道机构或者航道机构不具备养护工作能力的，县级以上地方人民政府交通运输主管部门可以通过招标等方式组织实施航道养护。
可选办理方式
-/
def check_ffaa3a4b6ce0_19 : Rule := ⟨"航道机构按照养护计划具体实施航道养护，无航道机构或者航道机构不具备养护工作能力的，县级以上地方人民政府交通运输主管部门", none, none, .method, "通过", "招标等方式组织实施航道养护"⟩
theorem rule_ffaa3a4b6ce0_19 (e : Evidence) (c : Claim) :
    review check_ffaa3a4b6ce0_19 e c = .supported ↔ supported check_ffaa3a4b6ce0_19 e c :=
  supported_iff check_ffaa3a4b6ce0_19 e c
example : tests check_ffaa3a4b6ce0_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十二条（节选）　审计机关在办理上述审计事项的过程中，可以要求本级国家税务机关提供涉及地方的共享税征管情况和有关资料，
可选申请及提议
-/
def check_1efee7485f97_22 : Rule := ⟨"审计机关在办理上述审计事项的过程中，", none, none, .request, "要求", "本级国家税务机关提供涉及地方的共享税征管情况和有关资料"⟩
theorem rule_1efee7485f97_22 (e : Evidence) (c : Claim) :
    review check_1efee7485f97_22 e c = .supported ↔ supported check_1efee7485f97_22 e c :=
  supported_iff check_1efee7485f97_22 e c
example : tests check_1efee7485f97_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第十一条（节选）　县级以上地方人民政府或者省人民政府水行政主管部门对在都江堰水利工程建设、管理和保护工作中做出显著成绩的单位和个人，可以按照国家有关规定给予表彰和奖励。
可选办理方式
-/
def check_5cd03b01ac95_11 : Rule := ⟨"县级以上地方人民政府或者省人民政府水行政主管部门对在都江堰水利工程建设、管理和保护工作中做出显著成绩的单位和个人，", none, some "按照国家有关规定", .method, "给予", "表彰和奖励"⟩
theorem rule_5cd03b01ac95_11 (e : Evidence) (c : Claim) :
    review check_5cd03b01ac95_11 e c = .supported ↔ supported check_5cd03b01ac95_11 e c :=
  supported_iff check_5cd03b01ac95_11 e c
example : tests check_5cd03b01ac95_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第三十六条（节选）　达到生长成熟期或者已逐步丧失防护功能的防护林，可以实行抚育或更新性质的采伐。
可选办理方式
-/
def check_e5ac3e7d973e_36 : Rule := ⟨"达到生长成熟期或者已逐步丧失防护功能的防护林，", none, none, .method, "实行", "抚育或更新性质的采伐"⟩
theorem rule_e5ac3e7d973e_36 (e : Evidence) (c : Claim) :
    review check_e5ac3e7d973e_36 e c = .supported ↔ supported check_e5ac3e7d973e_36 e c :=
  supported_iff check_e5ac3e7d973e_36 e c
example : tests check_e5ac3e7d973e_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十一条（节选）　职工一方与企业可以按照本条例第十条规定的一项或者多项劳动标准签订集体合同。
可选办理方式
-/
def check_88b13df21348_11 : Rule := ⟨"职工一方与企业", none, some "按照本条例第十条规定的一项或者多项劳动标准", .method, "签订", "集体合同"⟩
theorem rule_88b13df21348_11 (e : Evidence) (c : Claim) :
    review check_88b13df21348_11 e c = .supported ↔ supported check_88b13df21348_11 e c :=
  supported_iff check_88b13df21348_11 e c
example : tests check_88b13df21348_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第三十七条（节选）　因履行集体合同发生争议，双方协商解决不成的，可以依照法定程序申请仲裁、提起诉讼。
可选申请及提议
-/
def check_88b13df21348_37 : Rule := ⟨"因履行集体合同发生争议，双方协商解决不成的，", none, some "依照法定程序", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_88b13df21348_37 (e : Evidence) (c : Claim) :
    review check_88b13df21348_37 e c = .supported ↔ supported check_88b13df21348_37 e c :=
  supported_iff check_88b13df21348_37 e c
example : tests check_88b13df21348_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

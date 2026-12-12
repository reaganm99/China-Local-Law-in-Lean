import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研和论证，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_deea71102baa_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研和论证，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_deea71102baa_19 (e : Evidence) (c : Claim) :
    review check_deea71102baa_19 e c = .supported ↔ supported check_deea71102baa_19 e c :=
  supported_iff check_deea71102baa_19 e c
example : tests check_deea71102baa_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_deea71102baa_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_deea71102baa_26 (e : Evidence) (c : Claim) :
    review check_deea71102baa_26 e c = .supported ↔ supported check_deea71102baa_26 e c :=
  supported_iff check_deea71102baa_26 e c
example : tests check_deea71102baa_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第二十七条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_deea71102baa_27 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_deea71102baa_27 (e : Evidence) (c : Claim) :
    review check_deea71102baa_27 e c = .supported ↔ supported check_deea71102baa_27 e c :=
  supported_iff check_deea71102baa_27 e c
example : tests check_deea71102baa_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第三十七条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_deea71102baa_37 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_deea71102baa_37 (e : Evidence) (c : Claim) :
    review check_deea71102baa_37 e c = .supported ↔ supported check_deea71102baa_37 e c :=
  supported_iff check_deea71102baa_37 e c
example : tests check_deea71102baa_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十七条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_deea71102baa_47 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_deea71102baa_47 (e : Evidence) (c : Claim) :
    review check_deea71102baa_47 e c = .supported ↔ supported check_deea71102baa_47 e c :=
  supported_iff check_deea71102baa_47 e c
example : tests check_deea71102baa_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四十八条（节选）　列入常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者暂不交付表决经过两年没有再列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_deea71102baa_48 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者暂不交付表决经过两年没有再列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_deea71102baa_48 (e : Evidence) (c : Claim) :
    review check_deea71102baa_48 e c = .supported ↔ supported check_deea71102baa_48 e c :=
  supported_iff check_deea71102baa_48 e c
example : tests check_deea71102baa_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
原文节选
第十条（节选）　任何单位和个人都有依法保护大汶口文化遗址的义务，对破坏大汶口文化遗址的行为可以进行劝阻、举报。
可选办理方式
-/
def check_99aad82d84eb_10 : Rule := ⟨"任何单位和个人都有依法保护大汶口文化遗址的义务，对破坏大汶口文化遗址的行为", none, none, .method, "进行", "劝阻、举报"⟩
theorem rule_99aad82d84eb_10 (e : Evidence) (c : Claim) :
    review check_99aad82d84eb_10 e c = .supported ↔ supported check_99aad82d84eb_10 e c :=
  supported_iff check_99aad82d84eb_10 e c
example : tests check_99aad82d84eb_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
原文节选
第三十一条（节选）　遇有暴雨危及安全的突发情况，城市公共交通驾驶员、车站行车人员、地下空间管理人员、道路运输人员等可以先行采取停止运行、疏散人员等紧急安全防护措施，
可选办理方式
-/
def check_64e73dee8304_31 : Rule := ⟨"遇有暴雨危及安全的突发情况，城市公共交通驾驶员、车站行车人员、地下空间管理人员、道路运输人员等", none, some "先行", .method, "采取", "停止运行、疏散人员等紧急安全防护措施"⟩
theorem rule_64e73dee8304_31 (e : Evidence) (c : Claim) :
    review check_64e73dee8304_31 e c = .supported ↔ supported check_64e73dee8304_31 e c :=
  supported_iff check_64e73dee8304_31 e c
example : tests check_64e73dee8304_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
原文节选
第十八条（节选）　取用水单位或者个人书面承诺按照要求建设取水工程或者设施的，市、县（市、区）人民政府有审批权限的部门可以先行作出取水许可的决定，
可选决策程序
-/
def check_f8bb4b746ed3_18 : Rule := ⟨"取用水单位或者个人书面承诺按照要求建设取水工程或者设施的，市、县（市、区）人民政府有审批权限的部门", none, some "先行", .decision, "作出", "取水许可的决定"⟩
theorem rule_f8bb4b746ed3_18 (e : Evidence) (c : Claim) :
    review check_f8bb4b746ed3_18 e c = .supported ↔ supported check_f8bb4b746ed3_18 e c :=
  supported_iff check_f8bb4b746ed3_18 e c
example : tests check_f8bb4b746ed3_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
原文节选
第四条（节选）　既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄可以延长至六十周岁。
可选决策程序
-/
def check_9d554cd35a04_4 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_9d554cd35a04_4 (e : Evidence) (c : Claim) :
    review check_9d554cd35a04_4 e c = .supported ↔ supported check_9d554cd35a04_4 e c :=
  supported_iff check_9d554cd35a04_4 e c
example : tests check_9d554cd35a04_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

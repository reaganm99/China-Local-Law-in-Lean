import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《朔州市人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ae9dfd212c4
原文节选
第十九条（节选）　市人民代表大会有关专门委员会审议或者市人大常委会相关工作机构研究列入代表大会会议议程的代表议案时，可以邀请提议案代表和有关专业人员列席会议，
可选委托、授权及邀请
-/
def check_14f0b318237e_19 : Rule := ⟨"市人民代表大会有关专门委员会审议或者市人大常委会相关工作机构研究列入代表大会会议议程的代表议案时，", none, none, .entrust, "邀请", "提议案代表和有关专业人员列席会议"⟩
theorem rule_14f0b318237e_19 (e : Evidence) (c : Claim) :
    review check_14f0b318237e_19 e c = .supported ↔ supported check_14f0b318237e_19 e c :=
  supported_iff check_14f0b318237e_19 e c
example : tests check_14f0b318237e_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十二条（节选）　常务委员会会议审议议案时，提案人可以提出对议案的修正案。
可选申请及提议
-/
def check_75b84e53d7f9_22 : Rule := ⟨"常务委员会会议审议议案时，提案人", none, none, .request, "提出", "对议案的修正案"⟩
theorem rule_75b84e53d7f9_22 (e : Evidence) (c : Claim) :
    review check_75b84e53d7f9_22 e c = .supported ↔ supported check_75b84e53d7f9_22 e c :=
  supported_iff check_75b84e53d7f9_22 e c
example : tests check_75b84e53d7f9_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十八条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员和部分市人大代表进行会前视察或者专题调查研究，
可选组织及规划
-/
def check_75b84e53d7f9_28 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员和部分市人大代表进行会前视察或者专题调查研究"⟩
theorem rule_75b84e53d7f9_28 (e : Evidence) (c : Claim) :
    review check_75b84e53d7f9_28 e c = .supported ↔ supported check_75b84e53d7f9_28 e c :=
  supported_iff check_75b84e53d7f9_28 e c
example : tests check_75b84e53d7f9_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十九条（节选）　因特殊情况，主要负责人可以委托其他负责人到会报告；
可选委托、授权及邀请
-/
def check_75b84e53d7f9_29 : Rule := ⟨"因特殊情况，主要负责人", none, none, .entrust, "委托", "其他负责人到会报告"⟩
theorem rule_75b84e53d7f9_29 (e : Evidence) (c : Claim) :
    review check_75b84e53d7f9_29 e c = .supported ↔ supported check_75b84e53d7f9_29 e c :=
  supported_iff check_75b84e53d7f9_29 e c
example : tests check_75b84e53d7f9_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第三十二条（节选）　常务委员会听取和审议有关报告认为必要时，可以作出决议。
可选决策程序
-/
def check_75b84e53d7f9_32 : Rule := ⟨"常务委员会听取和审议有关报告认为必要时，", none, none, .decision, "作出", "决议"⟩
theorem rule_75b84e53d7f9_32 (e : Evidence) (c : Claim) :
    review check_75b84e53d7f9_32 e c = .supported ↔ supported check_75b84e53d7f9_32 e c :=
  supported_iff check_75b84e53d7f9_32 e c
example : tests check_75b84e53d7f9_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第十九条（节选）　主任不能召集会议的时候，可以委托一名副主任召集。
可选委托、授权及邀请
-/
def check_6dfd6f3d15ff_19 : Rule := ⟨"主任不能召集会议的时候，", none, none, .entrust, "委托", "一名副主任召集"⟩
theorem rule_6dfd6f3d15ff_19 (e : Evidence) (c : Claim) :
    review check_6dfd6f3d15ff_19 e c = .supported ↔ supported check_6dfd6f3d15ff_19 e c :=
  supported_iff check_6dfd6f3d15ff_19 e c
example : tests check_6dfd6f3d15ff_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十二条（节选）　市人民代表大会专门委员会（以下简称专门委员会）、议案审查委员会审议或审查议案、地方性法规案和有关报告，涉及专门性问题的时候，可以邀请有关方面的代表和专家、学者列席会议，
可选委托、授权及邀请
-/
def check_6dfd6f3d15ff_32 : Rule := ⟨"市人民代表大会专门委员会（以下简称专门委员会）、议案审查委员会审议或审查议案、地方性法规案和有关报告，涉及专门性问题的时候，", none, none, .entrust, "邀请", "有关方面的代表和专家、学者列席会议"⟩
theorem rule_6dfd6f3d15ff_32 (e : Evidence) (c : Claim) :
    review check_6dfd6f3d15ff_32 e c = .supported ↔ supported check_6dfd6f3d15ff_32 e c :=
  supported_iff check_6dfd6f3d15ff_32 e c
example : tests check_6dfd6f3d15ff_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第二十一条（节选）　划分为一个物业管理区域的分期开发的建设项目，先期开发部分符合条件的，可以成立业主大会，
可选组织及规划
-/
def check_038f39fadb8d_21 : Rule := ⟨"划分为一个物业管理区域的分期开发的建设项目，先期开发部分符合条件的，", none, none, .organization, "成立", "业主大会"⟩
theorem rule_038f39fadb8d_21 (e : Evidence) (c : Claim) :
    review check_038f39fadb8d_21 e c = .supported ↔ supported check_038f39fadb8d_21 e c :=
  supported_iff check_038f39fadb8d_21 e c
example : tests check_038f39fadb8d_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第三十七条（节选）　尚不具备设立业主大会的物业管理区域，物业所在地的街道办事处、乡（镇）人民政府可以组建物业管理委员会，
可选组织及规划
-/
def check_038f39fadb8d_37 : Rule := ⟨"尚不具备设立业主大会的物业管理区域，物业所在地的街道办事处、乡（镇）人民政府", none, none, .organization, "组建", "物业管理委员会"⟩
theorem rule_038f39fadb8d_37 (e : Evidence) (c : Claim) :
    review check_038f39fadb8d_37 e c = .supported ↔ supported check_038f39fadb8d_37 e c :=
  supported_iff check_038f39fadb8d_37 e c
example : tests check_038f39fadb8d_37 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十三条（节选）　法规草案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c616770fb9e7_33 : Rule := ⟨"法规草案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_c616770fb9e7_33 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_33 e c = .supported ↔ supported check_c616770fb9e7_33 e c :=
  supported_iff check_c616770fb9e7_33 e c
example : tests check_c616770fb9e7_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十五条（节选）　如果主任会议认为法规案有重大问题需进一步研究，可以建议提案人修改完善后再向常务委员会提出。
可选申请及提议
-/
def check_c616770fb9e7_35 : Rule := ⟨"如果主任会议认为法规案有重大问题需进一步研究，", none, none, .request, "建议", "提案人修改完善后再向常务委员会提出"⟩
theorem rule_c616770fb9e7_35 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_35 e c = .supported ↔ supported check_c616770fb9e7_35 e c :=
  supported_iff check_c616770fb9e7_35 e c
example : tests check_c616770fb9e7_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第四十条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，根据需要，可以要求有关机关、组织负责人说明情况。
可选申请及提议
-/
def check_c616770fb9e7_40 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织负责人说明情况"⟩
theorem rule_c616770fb9e7_40 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_40 e c = .supported ↔ supported check_c616770fb9e7_40 e c :=
  supported_iff check_c616770fb9e7_40 e c
example : tests check_c616770fb9e7_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五十二条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议的审议情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_c616770fb9e7_52 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议的审议情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_c616770fb9e7_52 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_52 e c = .supported ↔ supported check_c616770fb9e7_52 e c :=
  supported_iff check_c616770fb9e7_52 e c
example : tests check_c616770fb9e7_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747ad8ed8b1278
原文节选
第二十条（节选）　市、县（市、区）人民政府根据大气环境质量状况，可以制定重型柴油车辆禁行限行管控方案，
可选组织及规划
-/
def check_65fbfef5b1cd_20 : Rule := ⟨"市、县（市、区）人民政府根据大气环境质量状况，", none, none, .organization, "制定", "重型柴油车辆禁行限行管控方案"⟩
theorem rule_65fbfef5b1cd_20 (e : Evidence) (c : Claim) :
    review check_65fbfef5b1cd_20 e c = .supported ↔ supported check_65fbfef5b1cd_20 e c :=
  supported_iff check_65fbfef5b1cd_20 e c
example : tests check_65fbfef5b1cd_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第十二条（节选）　地处偏远、没有利用单位的长城段落，所在地县（市、区）人民政府或者其文物主管部门可以聘请保护员，
可选委托、授权及邀请
-/
def check_daef48505913_12 : Rule := ⟨"地处偏远、没有利用单位的长城段落，所在地县（市、区）人民政府或者其文物主管部门", none, none, .entrust, "聘请", "保护员"⟩
theorem rule_daef48505913_12 (e : Evidence) (c : Claim) :
    review check_daef48505913_12 e c = .supported ↔ supported check_daef48505913_12 e c :=
  supported_iff check_daef48505913_12 e c
example : tests check_daef48505913_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

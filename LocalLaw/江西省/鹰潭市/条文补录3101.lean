import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第十九条（节选）　加强对大黄花虾脊兰、南方红豆杉、长序榆等珍稀、濒危野生植物，阳际峰景天、阳际峰马铃苣苔、溪水景天、东南卷柏、短芒复叶耳蕨等特有物种及其生长环境的保护，可以设立保护标志或者采取特定保护措施，
可选组织及规划
-/
def check_af16bb8c4a13_19 : Rule := ⟨"加强对大黄花虾脊兰、南方红豆杉、长序榆等珍稀、濒危野生植物，阳际峰景天、阳际峰马铃苣苔、溪水景天、东南卷柏、短芒复叶耳蕨等特有物种及其生长环境的保护，", none, none, .organization, "设立", "保护标志或者采取特定保护措施"⟩
theorem rule_af16bb8c4a13_19 (e : Evidence) (c : Claim) :
    review check_af16bb8c4a13_19 e c = .supported ↔ supported check_af16bb8c4a13_19 e c :=
  supported_iff check_af16bb8c4a13_19 e c
example : tests check_af16bb8c4a13_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第十条（节选）　对污染信江饮用水水源的行为，法律规定的机关和有关组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_b61346a612a5_10 : Rule := ⟨"对污染信江饮用水水源的行为，法律规定的机关和有关组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_b61346a612a5_10 (e : Evidence) (c : Claim) :
    review check_b61346a612a5_10 e c = .supported ↔ supported check_b61346a612a5_10 e c :=
  supported_iff check_b61346a612a5_10 e c
example : tests check_b61346a612a5_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第二十条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_ac889c8e4b5b_20 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_ac889c8e4b5b_20 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_20 e c = .supported ↔ supported check_ac889c8e4b5b_20 e c :=
  supported_iff check_ac889c8e4b5b_20 e c
example : tests check_ac889c8e4b5b_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第二十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ac889c8e4b5b_21 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ac889c8e4b5b_21 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_21 e c = .supported ↔ supported check_ac889c8e4b5b_21 e c :=
  supported_iff check_ac889c8e4b5b_21 e c
example : tests check_ac889c8e4b5b_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ac889c8e4b5b_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ac889c8e4b5b_26 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_26 e c = .supported ↔ supported check_ac889c8e4b5b_26 e c :=
  supported_iff check_ac889c8e4b5b_26 e c
example : tests check_ac889c8e4b5b_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ac889c8e4b5b_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ac889c8e4b5b_28 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_28 e c = .supported ↔ supported check_ac889c8e4b5b_28 e c :=
  supported_iff check_ac889c8e4b5b_28 e c
example : tests check_ac889c8e4b5b_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十五条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_ac889c8e4b5b_45 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_ac889c8e4b5b_45 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_45 e c = .supported ↔ supported check_ac889c8e4b5b_45 e c :=
  supported_iff check_ac889c8e4b5b_45 e c
example : tests check_ac889c8e4b5b_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第四十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ac889c8e4b5b_46 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ac889c8e4b5b_46 (e : Evidence) (c : Claim) :
    review check_ac889c8e4b5b_46 e c = .supported ↔ supported check_ac889c8e4b5b_46 e c :=
  supported_iff check_ac889c8e4b5b_46 e c
example : tests check_ac889c8e4b5b_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十五条（节选）　有关专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_e170ceb835b4_25 : Rule := ⟨"有关专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_e170ceb835b4_25 (e : Evidence) (c : Claim) :
    review check_e170ceb835b4_25 e c = .supported ↔ supported check_e170ceb835b4_25 e c :=
  supported_iff check_e170ceb835b4_25 e c
example : tests check_e170ceb835b4_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十条（节选）　列入自治州人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e170ceb835b4_30 : Rule := ⟨"列入自治州人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e170ceb835b4_30 (e : Evidence) (c : Claim) :
    review check_e170ceb835b4_30 e c = .supported ↔ supported check_e170ceb835b4_30 e c :=
  supported_iff check_e170ceb835b4_30 e c
example : tests check_e170ceb835b4_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第三十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e170ceb835b4_32 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e170ceb835b4_32 (e : Evidence) (c : Claim) :
    review check_e170ceb835b4_32 e c = .supported ↔ supported check_e170ceb835b4_32 e c :=
  supported_iff check_e170ceb835b4_32 e c
example : tests check_e170ceb835b4_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十三条（节选）　法规草案表决稿交付表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_e170ceb835b4_43 : Rule := ⟨"法规草案表决稿交付表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_e170ceb835b4_43 (e : Evidence) (c : Claim) :
    review check_e170ceb835b4_43 e c = .supported ↔ supported check_e170ceb835b4_43 e c :=
  supported_iff check_e170ceb835b4_43 e c
example : tests check_e170ceb835b4_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

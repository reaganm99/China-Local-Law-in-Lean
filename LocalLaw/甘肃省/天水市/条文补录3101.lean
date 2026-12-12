import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展需要，决定就特定事项在规定期限和范围内暂时调整或者暂时停止适用本级地方性法规的部分规定。
可选决策程序
-/
def check_ff11cf0aafc1_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展需要", .decision, "决定", "就特定事项在规定期限和范围内暂时调整或者暂时停止适用本级地方性法规的部分规定"⟩
theorem rule_ff11cf0aafc1_9 (e : Evidence) (c : Claim) :
    review check_ff11cf0aafc1_9 e c = .supported ↔ supported check_ff11cf0aafc1_9 e c :=
  supported_iff check_ff11cf0aafc1_9 e c
example : tests check_ff11cf0aafc1_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_ff11cf0aafc1_31 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_ff11cf0aafc1_31 (e : Evidence) (c : Claim) :
    review check_ff11cf0aafc1_31 e c = .supported ↔ supported check_ff11cf0aafc1_31 e c :=
  supported_iff check_ff11cf0aafc1_31 e c
example : tests check_ff11cf0aafc1_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第三十五条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ff11cf0aafc1_35 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ff11cf0aafc1_35 (e : Evidence) (c : Claim) :
    review check_ff11cf0aafc1_35 e c = .supported ↔ supported check_ff11cf0aafc1_35 e c :=
  supported_iff check_ff11cf0aafc1_35 e c
example : tests check_ff11cf0aafc1_35 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第四十九条（节选）　列入市人民代表大会及其常务委员会会议议程的地方性法规草案表决稿，在交付全体会议表决前，主席团会议或者主任会议根据会议审议的情况，可以决定将个别意见分歧较大的重要条款提请全体会议单独表决。
可选决策程序
-/
def check_ff11cf0aafc1_49 : Rule := ⟨"列入市人民代表大会及其常务委员会会议议程的地方性法规草案表决稿，在交付全体会议表决前，主席团会议或者主任会议根据会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请全体会议单独表决"⟩
theorem rule_ff11cf0aafc1_49 (e : Evidence) (c : Claim) :
    review check_ff11cf0aafc1_49 e c = .supported ↔ supported check_ff11cf0aafc1_49 e c :=
  supported_iff check_ff11cf0aafc1_49 e c
example : tests check_ff11cf0aafc1_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第五十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主席团会议或者主任会议决定，可以合并表决，
可选办理方式
-/
def check_ff11cf0aafc1_50 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主席团会议或者主任会议决定，", none, none, .method, "合并", "表决"⟩
theorem rule_ff11cf0aafc1_50 (e : Evidence) (c : Claim) :
    review check_ff11cf0aafc1_50 e c = .supported ↔ supported check_ff11cf0aafc1_50 e c :=
  supported_iff check_ff11cf0aafc1_50 e c
example : tests check_ff11cf0aafc1_50 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

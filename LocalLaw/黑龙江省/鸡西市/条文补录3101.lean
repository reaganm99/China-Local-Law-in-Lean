import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十四条（节选）　开展立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_e95efa563557_24 : Rule := ⟨"开展立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_e95efa563557_24 (e : Evidence) (c : Claim) :
    review check_e95efa563557_24 e c = .supported ↔ supported check_e95efa563557_24 e c :=
  supported_iff check_e95efa563557_24 e c
example : tests check_e95efa563557_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e95efa563557_29 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e95efa563557_29 (e : Evidence) (c : Claim) :
    review check_e95efa563557_29 e c = .supported ↔ supported check_e95efa563557_29 e c :=
  supported_iff check_e95efa563557_29 e c
example : tests check_e95efa563557_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e95efa563557_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e95efa563557_30 (e : Evidence) (c : Claim) :
    review check_e95efa563557_30 e c = .supported ↔ supported check_e95efa563557_30 e c :=
  supported_iff check_e95efa563557_30 e c
example : tests check_e95efa563557_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三十五条（节选）　主任会议认为地方性法规案需要进一步研究，可以建议提案人修改完善后再向常务委员会提出。
可选申请及提议
-/
def check_e95efa563557_35 : Rule := ⟨"主任会议认为地方性法规案需要进一步研究，", none, none, .request, "建议", "提案人修改完善后再向常务委员会提出"⟩
theorem rule_e95efa563557_35 (e : Evidence) (c : Claim) :
    review check_e95efa563557_35 e c = .supported ↔ supported check_e95efa563557_35 e c :=
  supported_iff check_e95efa563557_35 e c
example : tests check_e95efa563557_35 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第三十九条（节选）　有关专门委员会审议地方性法规案时，根据需要，可以要求有关机关、组织安排人员说明情况。
可选申请及提议
-/
def check_e95efa563557_39 : Rule := ⟨"有关专门委员会审议地方性法规案时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织安排人员说明情况"⟩
theorem rule_e95efa563557_39 (e : Evidence) (c : Claim) :
    review check_e95efa563557_39 e c = .supported ↔ supported check_e95efa563557_39 e c :=
  supported_iff check_e95efa563557_39 e c
example : tests check_e95efa563557_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鸡西市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3543bac279e
原文节选
第四十九条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_e95efa563557_49 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_e95efa563557_49 (e : Evidence) (c : Claim) :
    review check_e95efa563557_49 e c = .supported ↔ supported check_e95efa563557_49 e c :=
  supported_iff check_e95efa563557_49 e c
example : tests check_e95efa563557_49 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十四条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人大代表参加。
可选委托、授权及邀请
-/
def check_b6c931c2d55c_24 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表参加"⟩
theorem rule_b6c931c2d55c_24 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_24 e c = .supported ↔ supported check_b6c931c2d55c_24 e c :=
  supported_iff check_b6c931c2d55c_24 e c
example : tests check_b6c931c2d55c_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b6c931c2d55c_28 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b6c931c2d55c_28 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_28 e c = .supported ↔ supported check_b6c931c2d55c_28 e c :=
  supported_iff check_b6c931c2d55c_28 e c
example : tests check_b6c931c2d55c_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b6c931c2d55c_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b6c931c2d55c_30 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_30 e c = .supported ↔ supported check_b6c931c2d55c_30 e c :=
  supported_iff check_b6c931c2d55c_30 e c
example : tests check_b6c931c2d55c_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十六条（节选）　地方性法规案搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b6c931c2d55c_46 : Rule := ⟨"地方性法规案搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b6c931c2d55c_46 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_46 e c = .supported ↔ supported check_b6c931c2d55c_46 e c :=
  supported_iff check_b6c931c2d55c_46 e c
example : tests check_b6c931c2d55c_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十七条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b6c931c2d55c_47 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b6c931c2d55c_47 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_47 e c = .supported ↔ supported check_b6c931c2d55c_47 e c :=
  supported_iff check_b6c931c2d55c_47 e c
example : tests check_b6c931c2d55c_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第四十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b6c931c2d55c_48 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b6c931c2d55c_48 (e : Evidence) (c : Claim) :
    review check_b6c931c2d55c_48 e c = .supported ↔ supported check_b6c931c2d55c_48 e c :=
  supported_iff check_b6c931c2d55c_48 e c
example : tests check_b6c931c2d55c_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

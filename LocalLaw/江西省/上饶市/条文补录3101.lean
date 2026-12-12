import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十九条（节选）　市人民代表大会专门委员会和市人民代表大会常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_fd807b6b9127_19 : Rule := ⟨"市人民代表大会专门委员会和市人民代表大会常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_fd807b6b9127_19 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_19 e c = .supported ↔ supported check_fd807b6b9127_19 e c :=
  supported_iff check_fd807b6b9127_19 e c
example : tests check_fd807b6b9127_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_fd807b6b9127_23 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_fd807b6b9127_23 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_23 e c = .supported ↔ supported check_fd807b6b9127_23 e c :=
  supported_iff check_fd807b6b9127_23 e c
example : tests check_fd807b6b9127_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第二十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fd807b6b9127_25 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_fd807b6b9127_25 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_25 e c = .supported ↔ supported check_fd807b6b9127_25 e c :=
  supported_iff check_fd807b6b9127_25 e c
example : tests check_fd807b6b9127_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第三十三条（节选）　市人民代表大会常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_fd807b6b9127_33 : Rule := ⟨"市人民代表大会常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_fd807b6b9127_33 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_33 e c = .supported ↔ supported check_fd807b6b9127_33 e c :=
  supported_iff check_fd807b6b9127_33 e c
example : tests check_fd807b6b9127_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十六条（节选）　法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决。
可选决策程序
-/
def check_fd807b6b9127_46 : Rule := ⟨"法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决"⟩
theorem rule_fd807b6b9127_46 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_46 e c = .supported ↔ supported check_fd807b6b9127_46 e c :=
  supported_iff check_fd807b6b9127_46 e c
example : tests check_fd807b6b9127_46 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_fd807b6b9127_49 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_fd807b6b9127_49 (e : Evidence) (c : Claim) :
    review check_fd807b6b9127_49 e c = .supported ↔ supported check_fd807b6b9127_49 e c :=
  supported_iff check_fd807b6b9127_49 e c
example : tests check_fd807b6b9127_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

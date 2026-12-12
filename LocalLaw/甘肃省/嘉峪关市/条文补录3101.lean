import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_212ad163d4c3_19 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_212ad163d4c3_19 (e : Evidence) (c : Claim) :
    review check_212ad163d4c3_19 e c = .supported ↔ supported check_212ad163d4c3_19 e c :=
  supported_iff check_212ad163d4c3_19 e c
example : tests check_212ad163d4c3_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_212ad163d4c3_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_212ad163d4c3_21 (e : Evidence) (c : Claim) :
    review check_212ad163d4c3_21 e c = .supported ↔ supported check_212ad163d4c3_21 e c :=
  supported_iff check_212ad163d4c3_21 e c
example : tests check_212ad163d4c3_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第二十八条（节选）　主任会议向常务委员会提出地方性法规案，可以委托常务委员会有关的工作机构作说明。
可选委托、授权及邀请
-/
def check_212ad163d4c3_28 : Rule := ⟨"主任会议向常务委员会提出地方性法规案，", none, none, .entrust, "委托", "常务委员会有关的工作机构作说明"⟩
theorem rule_212ad163d4c3_28 (e : Evidence) (c : Claim) :
    review check_212ad163d4c3_28 e c = .supported ↔ supported check_212ad163d4c3_28 e c :=
  supported_iff check_212ad163d4c3_28 e c
example : tests check_212ad163d4c3_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第三十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_212ad163d4c3_38 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_212ad163d4c3_38 (e : Evidence) (c : Claim) :
    review check_212ad163d4c3_38 e c = .supported ↔ supported check_212ad163d4c3_38 e c :=
  supported_iff check_212ad163d4c3_38 e c
example : tests check_212ad163d4c3_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文节选
第四十条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_212ad163d4c3_40 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_212ad163d4c3_40 (e : Evidence) (c : Claim) :
    review check_212ad163d4c3_40 e c = .supported ↔ supported check_212ad163d4c3_40 e c :=
  supported_iff check_212ad163d4c3_40 e c
example : tests check_212ad163d4c3_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《嘉峪关市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0ad80d444c
原文节选
第八条（节选）　对在绿化工作中成绩显著的单位和个人，市人民政府可以按照有关规定给予表彰和奖励。
可选办理方式
-/
def check_8abb29f24d27_8 : Rule := ⟨"对在绿化工作中成绩显著的单位和个人，市人民政府", none, some "按照有关规定", .method, "给予", "表彰和奖励"⟩
theorem rule_8abb29f24d27_8 (e : Evidence) (c : Claim) :
    review check_8abb29f24d27_8 e c = .supported ↔ supported check_8abb29f24d27_8 e c :=
  supported_iff check_8abb29f24d27_8 e c
example : tests check_8abb29f24d27_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

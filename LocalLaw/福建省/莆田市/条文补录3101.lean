import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2653133ec44d_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2653133ec44d_24 (e : Evidence) (c : Claim) :
    review check_2653133ec44d_24 e c = .supported ↔ supported check_2653133ec44d_24 e c :=
  supported_iff check_2653133ec44d_24 e c
example : tests check_2653133ec44d_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2653133ec44d_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2653133ec44d_26 (e : Evidence) (c : Claim) :
    review check_2653133ec44d_26 e c = .supported ↔ supported check_2653133ec44d_26 e c :=
  supported_iff check_2653133ec44d_26 e c
example : tests check_2653133ec44d_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二十九条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_2653133ec44d_29 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_2653133ec44d_29 (e : Evidence) (c : Claim) :
    review check_2653133ec44d_29 e c = .supported ↔ supported check_2653133ec44d_29 e c :=
  supported_iff check_2653133ec44d_29 e c
example : tests check_2653133ec44d_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十七条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_2653133ec44d_37 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_2653133ec44d_37 (e : Evidence) (c : Claim) :
    review check_2653133ec44d_37 e c = .supported ↔ supported check_2653133ec44d_37 e c :=
  supported_iff check_2653133ec44d_37 e c
example : tests check_2653133ec44d_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第三十九条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_2653133ec44d_39 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_2653133ec44d_39 (e : Evidence) (c : Claim) :
    review check_2653133ec44d_39 e c = .supported ↔ supported check_2653133ec44d_39 e c :=
  supported_iff check_2653133ec44d_39 e c
example : tests check_2653133ec44d_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b43f8bc5f4977
原文节选
第十二条（节选）　因保护等级、类型发生变化等事由需要对保护名录进行调整的，保护对象主管部门可以提出调整方案，
可选申请及提议
-/
def check_13d559671429_12 : Rule := ⟨"因保护等级、类型发生变化等事由需要对保护名录进行调整的，保护对象主管部门", none, none, .request, "提出", "调整方案"⟩
theorem rule_13d559671429_12 (e : Evidence) (c : Claim) :
    review check_13d559671429_12 e c = .supported ↔ supported check_13d559671429_12 e c :=
  supported_iff check_13d559671429_12 e c
example : tests check_13d559671429_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《莆田市城市生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05584cde834b7
原文节选
第九条（节选）　在引导建设区内，可以根据绿心发展需要进行项目建设。
可选办理方式
-/
def check_f705b891eeef_9 : Rule := ⟨"在引导建设区内，", none, some "根据绿心发展需要", .method, "进行", "项目建设"⟩
theorem rule_f705b891eeef_9 (e : Evidence) (c : Claim) :
    review check_f705b891eeef_9 e c = .supported ↔ supported check_f705b891eeef_9 e c :=
  supported_iff check_f705b891eeef_9 e c
example : tests check_f705b891eeef_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

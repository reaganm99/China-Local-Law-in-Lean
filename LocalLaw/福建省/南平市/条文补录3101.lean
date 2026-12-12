import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十九条（节选）　法制委员会审议法规案，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_650a97aa7304_19 : Rule := ⟨"法制委员会审议法规案，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_650a97aa7304_19 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_19 e c = .supported ↔ supported check_650a97aa7304_19 e c :=
  supported_iff check_650a97aa7304_19 e c
example : tests check_650a97aa7304_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_650a97aa7304_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_650a97aa7304_28 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_28 e c = .supported ↔ supported check_650a97aa7304_28 e c :=
  supported_iff check_650a97aa7304_28 e c
example : tests check_650a97aa7304_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第二十九条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_650a97aa7304_29 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_650a97aa7304_29 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_29 e c = .supported ↔ supported check_650a97aa7304_29 e c :=
  supported_iff check_650a97aa7304_29 e c
example : tests check_650a97aa7304_29 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十六条（节选）　法制委员会等有关专门委员会审议或者常务委员会有关工作机构审查法规案时，可以邀请有关专门委员会成员、常务委员会有关工作机构负责人列席会议，
可选委托、授权及邀请
-/
def check_650a97aa7304_36 : Rule := ⟨"法制委员会等有关专门委员会审议或者常务委员会有关工作机构审查法规案时，", none, none, .entrust, "邀请", "有关专门委员会成员、常务委员会有关工作机构负责人列席会议"⟩
theorem rule_650a97aa7304_36 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_36 e c = .supported ↔ supported check_650a97aa7304_36 e c :=
  supported_iff check_650a97aa7304_36 e c
example : tests check_650a97aa7304_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四十一条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_650a97aa7304_41 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_650a97aa7304_41 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_41 e c = .supported ↔ supported check_650a97aa7304_41 e c :=
  supported_iff check_650a97aa7304_41 e c
example : tests check_650a97aa7304_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第四十二条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_650a97aa7304_42 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_650a97aa7304_42 (e : Evidence) (c : Claim) :
    review check_650a97aa7304_42 e c = .supported ↔ supported check_650a97aa7304_42 e c :=
  supported_iff check_650a97aa7304_42 e c
example : tests check_650a97aa7304_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十二条（节选）　市、县级人民政府依法保护和合理利用河岸生态地的景观资源，可以根据河岸生态地功能、规模、景观情况，建设具有生态保护、科普教育和休闲旅游功能的景观带。
可选组织及规划
-/
def check_bbaf48241c89_12 : Rule := ⟨"市、县级人民政府依法保护和合理利用河岸生态地的景观资源，", none, some "根据河岸生态地功能、规模、景观情况", .organization, "建设", "具有生态保护、科普教育和休闲旅游功能的景观带"⟩
theorem rule_bbaf48241c89_12 (e : Evidence) (c : Claim) :
    review check_bbaf48241c89_12 e c = .supported ↔ supported check_bbaf48241c89_12 e c :=
  supported_iff check_bbaf48241c89_12 e c
example : tests check_bbaf48241c89_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

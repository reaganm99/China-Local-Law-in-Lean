import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议后作出决定，
可选委托、授权及邀请
-/
def check_a7ab5fc4ae73_25 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议后作出决定"⟩
theorem rule_a7ab5fc4ae73_25 (e : Evidence) (c : Claim) :
    review check_a7ab5fc4ae73_25 e c = .supported ↔ supported check_a7ab5fc4ae73_25 e c :=
  supported_iff check_a7ab5fc4ae73_25 e c
example : tests check_a7ab5fc4ae73_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a7ab5fc4ae73_29 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a7ab5fc4ae73_29 (e : Evidence) (c : Claim) :
    review check_a7ab5fc4ae73_29 e c = .supported ↔ supported check_a7ab5fc4ae73_29 e c :=
  supported_iff check_a7ab5fc4ae73_29 e c
example : tests check_a7ab5fc4ae73_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十一条（节选）　列入市人民代表大会及其常务委员会会议议程的法规草案表决稿，在交付全体会议表决前，主席团会议或者主任会议根据会议审议的情况，可以决定将个别意见分歧较大的重要条款提请全体会议单独表决。
可选决策程序
-/
def check_a7ab5fc4ae73_41 : Rule := ⟨"列入市人民代表大会及其常务委员会会议议程的法规草案表决稿，在交付全体会议表决前，主席团会议或者主任会议根据会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请全体会议单独表决"⟩
theorem rule_a7ab5fc4ae73_41 (e : Evidence) (c : Claim) :
    review check_a7ab5fc4ae73_41 e c = .supported ↔ supported check_a7ab5fc4ae73_41 e c :=
  supported_iff check_a7ab5fc4ae73_41 e c
example : tests check_a7ab5fc4ae73_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第四十二条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主席团会议或者主任会议决定，可以合并表决，
可选办理方式
-/
def check_a7ab5fc4ae73_42 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主席团会议或者主任会议决定，", none, none, .method, "合并", "表决"⟩
theorem rule_a7ab5fc4ae73_42 (e : Evidence) (c : Claim) :
    review check_a7ab5fc4ae73_42 e c = .supported ↔ supported check_a7ab5fc4ae73_42 e c :=
  supported_iff check_a7ab5fc4ae73_42 e c
example : tests check_a7ab5fc4ae73_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
原文节选
第五十八条（节选）　对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，可以采用审议修正案并表决通过修改决定的形式进行修正。
可选办理方式
-/
def check_a7ab5fc4ae73_58 : Rule := ⟨"对地方性法规只作局部内容修改或者对个别条款文字表述进行修改，且法规变动条款数量不多的，", none, none, .method, "采用", "审议修正案并表决通过修改决定的形式进行修正"⟩
theorem rule_a7ab5fc4ae73_58 (e : Evidence) (c : Claim) :
    review check_a7ab5fc4ae73_58 e c = .supported ↔ supported check_a7ab5fc4ae73_58 e c :=
  supported_iff check_a7ab5fc4ae73_58 e c
example : tests check_a7ab5fc4ae73_58 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第二十条（节选）　需要进一步核实或者有其他特殊情况的，可以延长办理登记时间，
可选决策程序
-/
def check_2f4a81e183ee_20 : Rule := ⟨"需要进一步核实或者有其他特殊情况的，", none, none, .decision, "延长", "办理登记时间"⟩
theorem rule_2f4a81e183ee_20 (e : Evidence) (c : Claim) :
    review check_2f4a81e183ee_20 e c = .supported ↔ supported check_2f4a81e183ee_20 e c :=
  supported_iff check_2f4a81e183ee_20 e c
example : tests check_2f4a81e183ee_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十四条（节选）　村（居）民委员会和其他单位，可以组织制定文明行为公约，
可选组织及规划
-/
def check_50a9c0b106b1_34 : Rule := ⟨"村（居）民委员会和其他单位，", none, none, .organization, "组织", "制定文明行为公约"⟩
theorem rule_50a9c0b106b1_34 (e : Evidence) (c : Claim) :
    review check_50a9c0b106b1_34 e c = .supported ↔ supported check_50a9c0b106b1_34 e c :=
  supported_iff check_50a9c0b106b1_34 e c
example : tests check_50a9c0b106b1_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

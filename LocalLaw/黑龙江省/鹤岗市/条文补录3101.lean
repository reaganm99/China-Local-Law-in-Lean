import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_b2cfa1cf6481_13 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_b2cfa1cf6481_13 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_13 e c = .supported ↔ supported check_b2cfa1cf6481_13 e c :=
  supported_iff check_b2cfa1cf6481_13 e c
example : tests check_b2cfa1cf6481_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十二条（节选）　有关专门委员会和常务委员会工作机构进行立法调研，可以邀请相关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b2cfa1cf6481_32 : Rule := ⟨"有关专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "相关的市人民代表大会代表参加"⟩
theorem rule_b2cfa1cf6481_32 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_32 e c = .supported ↔ supported check_b2cfa1cf6481_32 e c :=
  supported_iff check_b2cfa1cf6481_32 e c
example : tests check_b2cfa1cf6481_32 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b2cfa1cf6481_37 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b2cfa1cf6481_37 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_37 e c = .supported ↔ supported check_b2cfa1cf6481_37 e c :=
  supported_iff check_b2cfa1cf6481_37 e c
example : tests check_b2cfa1cf6481_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第三十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议作出决定，
可选委托、授权及邀请
-/
def check_b2cfa1cf6481_38 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议作出决定"⟩
theorem rule_b2cfa1cf6481_38 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_38 e c = .supported ↔ supported check_b2cfa1cf6481_38 e c :=
  supported_iff check_b2cfa1cf6481_38 e c
example : tests check_b2cfa1cf6481_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b2cfa1cf6481_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b2cfa1cf6481_53 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_53 e c = .supported ↔ supported check_b2cfa1cf6481_53 e c :=
  supported_iff check_b2cfa1cf6481_53 e c
example : tests check_b2cfa1cf6481_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十六条（节选）　法制委员会和有关专门委员会审议法规案时，可以组织听证会或者论证会，
可选组织及规划
-/
def check_b2cfa1cf6481_56 : Rule := ⟨"法制委员会和有关专门委员会审议法规案时，", none, none, .organization, "组织", "听证会或者论证会"⟩
theorem rule_b2cfa1cf6481_56 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_56 e c = .supported ↔ supported check_b2cfa1cf6481_56 e c :=
  supported_iff check_b2cfa1cf6481_56 e c
example : tests check_b2cfa1cf6481_56 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第五十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b2cfa1cf6481_58 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b2cfa1cf6481_58 (e : Evidence) (c : Claim) :
    review check_b2cfa1cf6481_58 e c = .supported ↔ supported check_b2cfa1cf6481_58 e c :=
  supported_iff check_b2cfa1cf6481_58 e c
example : tests check_b2cfa1cf6481_58 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

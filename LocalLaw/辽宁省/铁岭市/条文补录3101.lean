import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十五条（节选）　必要时，可以组织专家对立法规划草案和立法计划草案进行论证；
可选组织及规划
-/
def check_7ec78885903d_15 : Rule := ⟨"必要时，", some "必要时", none, .organization, "组织", "专家对立法规划草案和立法计划草案进行论证"⟩
theorem rule_7ec78885903d_15 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_15 e c = .supported ↔ supported check_7ec78885903d_15 e c :=
  supported_iff check_7ec78885903d_15 e c
example : tests check_7ec78885903d_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十五条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_7ec78885903d_25 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_7ec78885903d_25 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_25 e c = .supported ↔ supported check_7ec78885903d_25 e c :=
  supported_iff check_7ec78885903d_25 e c
example : tests check_7ec78885903d_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_7ec78885903d_26 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_7ec78885903d_26 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_26 e c = .supported ↔ supported check_7ec78885903d_26 e c :=
  supported_iff check_7ec78885903d_26 e c
example : tests check_7ec78885903d_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_7ec78885903d_31 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_7ec78885903d_31 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_31 e c = .supported ↔ supported check_7ec78885903d_31 e c :=
  supported_iff check_7ec78885903d_31 e c
example : tests check_7ec78885903d_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_7ec78885903d_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_7ec78885903d_33 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_33 e c = .supported ↔ supported check_7ec78885903d_33 e c :=
  supported_iff check_7ec78885903d_33 e c
example : tests check_7ec78885903d_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十四条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_7ec78885903d_44 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_7ec78885903d_44 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_44 e c = .supported ↔ supported check_7ec78885903d_44 e c :=
  supported_iff check_7ec78885903d_44 e c
example : tests check_7ec78885903d_44 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_7ec78885903d_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_7ec78885903d_56 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_56 e c = .supported ↔ supported check_7ec78885903d_56 e c :=
  supported_iff check_7ec78885903d_56 e c
example : tests check_7ec78885903d_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第五十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_7ec78885903d_57 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_7ec78885903d_57 (e : Evidence) (c : Claim) :
    review check_7ec78885903d_57 e c = .supported ↔ supported check_7ec78885903d_57 e c :=
  supported_iff check_7ec78885903d_57 e c
example : tests check_7ec78885903d_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《铁岭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0d833ba8a7ee4
原文节选
第二十八条（节选）　市和县（市、区）人民政府有关主管部门，可以聘请文明行为协管员、监督员，
可选委托、授权及邀请
-/
def check_e609d94b809c_28 : Rule := ⟨"市和县（市、区）人民政府有关主管部门，", none, none, .entrust, "聘请", "文明行为协管员、监督员"⟩
theorem rule_e609d94b809c_28 (e : Evidence) (c : Claim) :
    review check_e609d94b809c_28 e c = .supported ↔ supported check_e609d94b809c_28 e c :=
  supported_iff check_e609d94b809c_28 e c
example : tests check_e609d94b809c_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十二条（节选）　专业性较强的法规草案，可以邀请相关领域的专家参与起草工作，
可选委托、授权及邀请
-/
def check_0230585ca992_12 : Rule := ⟨"专业性较强的法规草案，", none, none, .entrust, "邀请", "相关领域的专家参与起草工作"⟩
theorem rule_0230585ca992_12 (e : Evidence) (c : Claim) :
    review check_0230585ca992_12 e c = .supported ↔ supported check_0230585ca992_12 e c :=
  supported_iff check_0230585ca992_12 e c
example : tests check_0230585ca992_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第十七条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_0230585ca992_17 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_0230585ca992_17 (e : Evidence) (c : Claim) :
    review check_0230585ca992_17 e c = .supported ↔ supported check_0230585ca992_17 e c :=
  supported_iff check_0230585ca992_17 e c
example : tests check_0230585ca992_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第二十五条（节选）　必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_0230585ca992_25 : Rule := ⟨"必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_0230585ca992_25 (e : Evidence) (c : Claim) :
    review check_0230585ca992_25 e c = .supported ↔ supported check_0230585ca992_25 e c :=
  supported_iff check_0230585ca992_25 e c
example : tests check_0230585ca992_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_0230585ca992_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_0230585ca992_28 (e : Evidence) (c : Claim) :
    review check_0230585ca992_28 e c = .supported ↔ supported check_0230585ca992_28 e c :=
  supported_iff check_0230585ca992_28 e c
example : tests check_0230585ca992_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十条（节选）　法规案经两次常务委员会会议审议后，仍存在较大意见分歧的，经主任会议决定，可以提交常务委员会会议第三次审议后再交付表决。
可选议事与提交程序
-/
def check_0230585ca992_30 : Rule := ⟨"法规案经两次常务委员会会议审议后，仍存在较大意见分歧的，经主任会议决定，", some "经主任会议决定", none, .convene, "提交", "常务委员会会议第三次审议后再交付表决"⟩
theorem rule_0230585ca992_30 (e : Evidence) (c : Claim) :
    review check_0230585ca992_30 e c = .supported ↔ supported check_0230585ca992_30 e c :=
  supported_iff check_0230585ca992_30 e c
example : tests check_0230585ca992_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_0230585ca992_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_0230585ca992_31 (e : Evidence) (c : Claim) :
    review check_0230585ca992_31 e c = .supported ↔ supported check_0230585ca992_31 e c :=
  supported_iff check_0230585ca992_31 e c
example : tests check_0230585ca992_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十八条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_0230585ca992_38 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_0230585ca992_38 (e : Evidence) (c : Claim) :
    review check_0230585ca992_38 e c = .supported ↔ supported check_0230585ca992_38 e c :=
  supported_iff check_0230585ca992_38 e c
example : tests check_0230585ca992_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
原文节选
第三十九条（节选）　列入常务委员会会议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_0230585ca992_39 : Rule := ⟨"列入常务委员会会议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_0230585ca992_39 (e : Evidence) (c : Claim) :
    review check_0230585ca992_39 e c = .supported ↔ supported check_0230585ca992_39 e c :=
  supported_iff check_0230585ca992_39 e c
example : tests check_0230585ca992_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十三条（节选）　已建住宅小区内，经业主大会或者业主大会授权的业主委员会同意，可以通过改造、加装等方式建设车辆充电设施，
可选办理方式
-/
def check_e18d872fbe8c_53 : Rule := ⟨"已建住宅小区内，经业主大会或者业主大会授权的业主委员会同意，", none, none, .method, "通过", "改造、加装等方式建设车辆充电设施"⟩
theorem rule_e18d872fbe8c_53 (e : Evidence) (c : Claim) :
    review check_e18d872fbe8c_53 e c = .supported ↔ supported check_e18d872fbe8c_53 e c :=
  supported_iff check_e18d872fbe8c_53 e c
example : tests check_e18d872fbe8c_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

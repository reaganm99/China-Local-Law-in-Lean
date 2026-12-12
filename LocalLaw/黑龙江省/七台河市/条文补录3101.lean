import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十条（节选）　起草地方性法规草案，可以根据需要征求基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_d623301e6458_30 : Rule := ⟨"起草地方性法规草案，", none, some "根据需要", .method, "征求", "基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_d623301e6458_30 (e : Evidence) (c : Claim) :
    review check_d623301e6458_30 e c = .supported ↔ supported check_d623301e6458_30 e c :=
  supported_iff check_d623301e6458_30 e c
example : tests check_d623301e6458_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十四条（节选）　市人民代表大会有关专门委员会和常务委员会工作机构进行立法调研，可以邀请有关代表参加。
可选委托、授权及邀请
-/
def check_d623301e6458_34 : Rule := ⟨"市人民代表大会有关专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关代表参加"⟩
theorem rule_d623301e6458_34 (e : Evidence) (c : Claim) :
    review check_d623301e6458_34 e c = .supported ↔ supported check_d623301e6458_34 e c :=
  supported_iff check_d623301e6458_34 e c
example : tests check_d623301e6458_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第三十九条（节选）　市人民代表大会会议审议地方性法规案时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_d623301e6458_39 : Rule := ⟨"市人民代表大会会议审议地方性法规案时，主席团常务主席", none, none, .convene, "召开", "代表团团长会议"⟩
theorem rule_d623301e6458_39 (e : Evidence) (c : Claim) :
    review check_d623301e6458_39 e c = .supported ↔ supported check_d623301e6458_39 e c :=
  supported_iff check_d623301e6458_39 e c
example : tests check_d623301e6458_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第四十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d623301e6458_40 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d623301e6458_40 (e : Evidence) (c : Claim) :
    review check_d623301e6458_40 e c = .supported ↔ supported check_d623301e6458_40 e c :=
  supported_iff check_d623301e6458_40 e c
example : tests check_d623301e6458_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第五十六条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_d623301e6458_56 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d623301e6458_56 (e : Evidence) (c : Claim) :
    review check_d623301e6458_56 e c = .supported ↔ supported check_d623301e6458_56 e c :=
  supported_iff check_d623301e6458_56 e c
example : tests check_d623301e6458_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十七条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_d623301e6458_67 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_d623301e6458_67 (e : Evidence) (c : Claim) :
    review check_d623301e6458_67 e c = .supported ↔ supported check_d623301e6458_67 e c :=
  supported_iff check_d623301e6458_67 e c
example : tests check_d623301e6458_67 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第六十八条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d623301e6458_68 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d623301e6458_68 (e : Evidence) (c : Claim) :
    review check_d623301e6458_68 e c = .supported ↔ supported check_d623301e6458_68 e c :=
  supported_iff check_d623301e6458_68 e c
example : tests check_d623301e6458_68 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

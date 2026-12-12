import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第九条（节选）　自治州人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用其制定的地方性法规、自治条例和单行条例的部分规定。
可选决策程序
-/
def check_1d541eeecafa_9 : Rule := ⟨"自治州人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用其制定的地方性法规、自治条例和单行条例的部分规定"⟩
theorem rule_1d541eeecafa_9 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_9 e c = .supported ↔ supported check_1d541eeecafa_9 e c :=
  supported_iff check_1d541eeecafa_9 e c
example : tests check_1d541eeecafa_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第十九条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_1d541eeecafa_19 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治州人民代表大会代表参加"⟩
theorem rule_1d541eeecafa_19 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_19 e c = .supported ↔ supported check_1d541eeecafa_19 e c :=
  supported_iff check_1d541eeecafa_19 e c
example : tests check_1d541eeecafa_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第二十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_1d541eeecafa_25 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_1d541eeecafa_25 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_25 e c = .supported ↔ supported check_1d541eeecafa_25 e c :=
  supported_iff check_1d541eeecafa_25 e c
example : tests check_1d541eeecafa_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第三十四条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_1d541eeecafa_34 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_1d541eeecafa_34 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_34 e c = .supported ↔ supported check_1d541eeecafa_34 e c :=
  supported_iff check_1d541eeecafa_34 e c
example : tests check_1d541eeecafa_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四十二条（节选）　列入常务委员会会议审议的法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_1d541eeecafa_42 : Rule := ⟨"列入常务委员会会议审议的法规案，因存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_1d541eeecafa_42 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_42 e c = .supported ↔ supported check_1d541eeecafa_42 e c :=
  supported_iff check_1d541eeecafa_42 e c
example : tests check_1d541eeecafa_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四十三条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_1d541eeecafa_43 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_1d541eeecafa_43 (e : Evidence) (c : Claim) :
    review check_1d541eeecafa_43 e c = .supported ↔ supported check_1d541eeecafa_43 e c :=
  supported_iff check_1d541eeecafa_43 e c
example : tests check_1d541eeecafa_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《博尔塔拉蒙古自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd405e5060806
原文节选
第三十六条（节选）　承担文明行为促进工作职责的有关部门、单位，可以组织文明行为义务劝导员，
可选组织及规划
-/
def check_2c428dda46f2_36 : Rule := ⟨"承担文明行为促进工作职责的有关部门、单位，", none, none, .organization, "组织", "文明行为义务劝导员"⟩
theorem rule_2c428dda46f2_36 (e : Evidence) (c : Claim) :
    review check_2c428dda46f2_36 e c = .supported ↔ supported check_2c428dda46f2_36 e c :=
  supported_iff check_2c428dda46f2_36 e c
example : tests check_2c428dda46f2_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

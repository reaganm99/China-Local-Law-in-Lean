import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十七条（节选）　提案人可以邀请市人民代表大会代表、法律工作者和专家学者等方面人员参与法规草案起草工作。
可选委托、授权及邀请
-/
def check_b49fe23c210b_27 : Rule := ⟨"提案人", none, none, .entrust, "邀请", "市人民代表大会代表、法律工作者和专家学者等方面人员参与法规草案起草工作"⟩
theorem rule_b49fe23c210b_27 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_27 e c = .supported ↔ supported check_b49fe23c210b_27 e c :=
  supported_iff check_b49fe23c210b_27 e c
example : tests check_b49fe23c210b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十九条（节选）　起草法规草案，可以根据需要征求立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_b49fe23c210b_29 : Rule := ⟨"起草法规草案，", none, some "根据需要", .method, "征求", "立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_b49fe23c210b_29 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_29 e c = .supported ↔ supported check_b49fe23c210b_29 e c :=
  supported_iff check_b49fe23c210b_29 e c
example : tests check_b49fe23c210b_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十四条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b49fe23c210b_34 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b49fe23c210b_34 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_34 e c = .supported ↔ supported check_b49fe23c210b_34 e c :=
  supported_iff check_b49fe23c210b_34 e c
example : tests check_b49fe23c210b_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第三十九条（节选）　列入市人民代表大会会议议程的法规案，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b49fe23c210b_39 : Rule := ⟨"列入市人民代表大会会议议程的法规案，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b49fe23c210b_39 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_39 e c = .supported ↔ supported check_b49fe23c210b_39 e c :=
  supported_iff check_b49fe23c210b_39 e c
example : tests check_b49fe23c210b_39 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第四十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b49fe23c210b_40 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b49fe23c210b_40 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_40 e c = .supported ↔ supported check_b49fe23c210b_40 e c :=
  supported_iff check_b49fe23c210b_40 e c
example : tests check_b49fe23c210b_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十五条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b49fe23c210b_55 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b49fe23c210b_55 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_55 e c = .supported ↔ supported check_b49fe23c210b_55 e c :=
  supported_iff check_b49fe23c210b_55 e c
example : tests check_b49fe23c210b_55 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第五十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b49fe23c210b_57 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b49fe23c210b_57 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_57 e c = .supported ↔ supported check_b49fe23c210b_57 e c :=
  supported_iff check_b49fe23c210b_57 e c
example : tests check_b49fe23c210b_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市的地方性法规的部分规定，
可选决策程序
-/
def check_b49fe23c210b_66 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市的地方性法规的部分规定"⟩
theorem rule_b49fe23c210b_66 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_66 e c = .supported ↔ supported check_b49fe23c210b_66 e c :=
  supported_iff check_b49fe23c210b_66 e c
example : tests check_b49fe23c210b_66 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第七十条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构根据需要可以组织对有关地方性法规进行立法后评估，
可选组织及规划
-/
def check_b49fe23c210b_70 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构根据需要", none, none, .organization, "组织", "对有关地方性法规进行立法后评估"⟩
theorem rule_b49fe23c210b_70 (e : Evidence) (c : Claim) :
    review check_b49fe23c210b_70 e c = .supported ↔ supported check_b49fe23c210b_70 e c :=
  supported_iff check_b49fe23c210b_70 e c
example : tests check_b49fe23c210b_70 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

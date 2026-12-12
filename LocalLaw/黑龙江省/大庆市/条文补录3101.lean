import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第十九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市人民代表大会及其常务委员会制定的地方性法规的部分规定。
可选决策程序
-/
def check_11d725c005da_19 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市人民代表大会及其常务委员会制定的地方性法规的部分规定"⟩
theorem rule_11d725c005da_19 (e : Evidence) (c : Claim) :
    review check_11d725c005da_19 e c = .supported ↔ supported check_11d725c005da_19 e c :=
  supported_iff check_11d725c005da_19 e c
example : tests check_11d725c005da_19 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十三条（节选）　起草地方性法规草案，可以根据需要征求立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_11d725c005da_33 : Rule := ⟨"起草地方性法规草案，", none, some "根据需要", .method, "征求", "立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_11d725c005da_33 (e : Evidence) (c : Claim) :
    review check_11d725c005da_33 e c = .supported ↔ supported check_11d725c005da_33 e c :=
  supported_iff check_11d725c005da_33 e c
example : tests check_11d725c005da_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第三十六条（节选）　市人民代表大会有关的专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_11d725c005da_36 : Rule := ⟨"市人民代表大会有关的专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_11d725c005da_36 (e : Evidence) (c : Claim) :
    review check_11d725c005da_36 e c = .supported ↔ supported check_11d725c005da_36 e c :=
  supported_iff check_11d725c005da_36 e c
example : tests check_11d725c005da_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开代表团团长会议，
可选议事与提交程序
-/
def check_11d725c005da_41 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "代表团团长会议"⟩
theorem rule_11d725c005da_41 (e : Evidence) (c : Claim) :
    review check_11d725c005da_41 e c = .supported ↔ supported check_11d725c005da_41 e c :=
  supported_iff check_11d725c005da_41 e c
example : tests check_11d725c005da_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_11d725c005da_43 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_11d725c005da_43 (e : Evidence) (c : Claim) :
    review check_11d725c005da_43 e c = .supported ↔ supported check_11d725c005da_43 e c :=
  supported_iff check_11d725c005da_43 e c
example : tests check_11d725c005da_43 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十一条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_11d725c005da_61 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_11d725c005da_61 (e : Evidence) (c : Claim) :
    review check_11d725c005da_61 e c = .supported ↔ supported check_11d725c005da_61 e c :=
  supported_iff check_11d725c005da_61 e c
example : tests check_11d725c005da_61 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第六十七条（节选）　拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构可以组织对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_11d725c005da_67 : Rule := ⟨"拟提请常务委员会会议审议表决的地方性法规案，在法制委员会提出审议结果的报告前，常务委员会法制工作机构", none, none, .organization, "组织", "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_11d725c005da_67 (e : Evidence) (c : Claim) :
    review check_11d725c005da_67 e c = .supported ↔ supported check_11d725c005da_67 e c :=
  supported_iff check_11d725c005da_67 e c
example : tests check_11d725c005da_67 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十二条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_11d725c005da_72 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_11d725c005da_72 (e : Evidence) (c : Claim) :
    review check_11d725c005da_72 e c = .supported ↔ supported check_11d725c005da_72 e c :=
  supported_iff check_11d725c005da_72 e c
example : tests check_11d725c005da_72 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第七十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_11d725c005da_73 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_11d725c005da_73 (e : Evidence) (c : Claim) :
    review check_11d725c005da_73 e c = .supported ↔ supported check_11d725c005da_73 e c :=
  supported_iff check_11d725c005da_73 e c
example : tests check_11d725c005da_73 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《大庆市安肇新河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e873012194cc7
原文节选
第三十四条（节选）　法律规定的机关和组织对流域内污染环境、破坏生态等损害社会公共利益的行为可以依法提起公益诉讼。
可选申请及提议
-/
def check_f29a83a2fd30_34 : Rule := ⟨"法律规定的机关和组织对流域内污染环境、破坏生态等损害社会公共利益的行为", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_f29a83a2fd30_34 (e : Evidence) (c : Claim) :
    review check_f29a83a2fd30_34 e c = .supported ↔ supported check_f29a83a2fd30_34 e c :=
  supported_iff check_f29a83a2fd30_34 e c
example : tests check_f29a83a2fd30_34 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

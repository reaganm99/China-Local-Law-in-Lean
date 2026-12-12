import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第二十七条（节选）　具备条件的地方，可以实行清扫保洁市场化、社会化、专业化服务。
可选办理方式
-/
def check_d3b3ec594ca7_27 : Rule := ⟨"具备条件的地方，", none, none, .method, "实行", "清扫保洁市场化、社会化、专业化服务"⟩
theorem rule_d3b3ec594ca7_27 (e : Evidence) (c : Claim) :
    review check_d3b3ec594ca7_27 e c = .supported ↔ supported check_d3b3ec594ca7_27 e c :=
  supported_iff check_d3b3ec594ca7_27 e c
example : tests check_d3b3ec594ca7_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第二十七条（节选）　专门委员会和常务委员会工作机构开展立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a86a5b2b49ea_27 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_a86a5b2b49ea_27 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_27 e c = .supported ↔ supported check_a86a5b2b49ea_27 e c :=
  supported_iff check_a86a5b2b49ea_27 e c
example : tests check_a86a5b2b49ea_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a86a5b2b49ea_31 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a86a5b2b49ea_31 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_31 e c = .supported ↔ supported check_a86a5b2b49ea_31 e c :=
  supported_iff check_a86a5b2b49ea_31 e c
example : tests check_a86a5b2b49ea_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a86a5b2b49ea_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a86a5b2b49ea_33 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_33 e c = .supported ↔ supported check_a86a5b2b49ea_33 e c :=
  supported_iff check_a86a5b2b49ea_33 e c
example : tests check_a86a5b2b49ea_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a86a5b2b49ea_40 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a86a5b2b49ea_40 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_40 e c = .supported ↔ supported check_a86a5b2b49ea_40 e c :=
  supported_iff check_a86a5b2b49ea_40 e c
example : tests check_a86a5b2b49ea_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十六条（节选）　专门委员会或者常务委员会工作机构审议、审查地方性法规案时，可以邀请其他专门委员会成员、常务委员会工作机构负责人和市人民代表大会代表列席会议、发表意见，
可选委托、授权及邀请
-/
def check_a86a5b2b49ea_46 : Rule := ⟨"专门委员会或者常务委员会工作机构审议、审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会成员、常务委员会工作机构负责人和市人民代表大会代表列席会议、发表意见"⟩
theorem rule_a86a5b2b49ea_46 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_46 e c = .supported ↔ supported check_a86a5b2b49ea_46 e c :=
  supported_iff check_a86a5b2b49ea_46 e c
example : tests check_a86a5b2b49ea_46 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十三条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a86a5b2b49ea_53 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a86a5b2b49ea_53 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_53 e c = .supported ↔ supported check_a86a5b2b49ea_53 e c :=
  supported_iff check_a86a5b2b49ea_53 e c
example : tests check_a86a5b2b49ea_53 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a86a5b2b49ea_56 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a86a5b2b49ea_56 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_56 e c = .supported ↔ supported check_a86a5b2b49ea_56 e c :=
  supported_iff check_a86a5b2b49ea_56 e c
example : tests check_a86a5b2b49ea_56 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以组织市人民代表大会代表、专家学者、执法部门或者委托第三方专业机构对地方性法规或者法规中的重要制度开展立法后评估，
可选组织及规划
-/
def check_a86a5b2b49ea_64 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", none, none, .organization, "组织", "市人民代表大会代表、专家学者、执法部门或者委托第三方专业机构对地方性法规或者法规中的重要制度开展立法后评估"⟩
theorem rule_a86a5b2b49ea_64 (e : Evidence) (c : Claim) :
    review check_a86a5b2b49ea_64 e c = .supported ↔ supported check_a86a5b2b49ea_64 e c :=
  supported_iff check_a86a5b2b49ea_64 e c
example : tests check_a86a5b2b49ea_64 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

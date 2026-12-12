import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十二条（节选）　专业性较强的法规草案，可以邀请相关领域的专家参与起草工作，
可选委托、授权及邀请
-/
def check_14fac2b78656_12 : Rule := ⟨"专业性较强的法规草案，", none, none, .entrust, "邀请", "相关领域的专家参与起草工作"⟩
theorem rule_14fac2b78656_12 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_12 e c = .supported ↔ supported check_14fac2b78656_12 e c :=
  supported_iff check_14fac2b78656_12 e c
example : tests check_14fac2b78656_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第十七条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_14fac2b78656_17 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_14fac2b78656_17 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_17 e c = .supported ↔ supported check_14fac2b78656_17 e c :=
  supported_iff check_14fac2b78656_17 e c
example : tests check_14fac2b78656_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第二十五条（节选）　必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_14fac2b78656_25 : Rule := ⟨"必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_14fac2b78656_25 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_25 e c = .supported ↔ supported check_14fac2b78656_25 e c :=
  supported_iff check_14fac2b78656_25 e c
example : tests check_14fac2b78656_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第二十八条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_14fac2b78656_28 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_14fac2b78656_28 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_28 e c = .supported ↔ supported check_14fac2b78656_28 e c :=
  supported_iff check_14fac2b78656_28 e c
example : tests check_14fac2b78656_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十条（节选）　法规案经两次常务委员会会议审议后，仍存在较大意见分歧的，经主任会议决定，可以提交常务委员会会议第三次审议后再交付表决。
可选议事与提交程序
-/
def check_14fac2b78656_30 : Rule := ⟨"法规案经两次常务委员会会议审议后，仍存在较大意见分歧的，经主任会议决定，", some "经主任会议决定", none, .convene, "提交", "常务委员会会议第三次审议后再交付表决"⟩
theorem rule_14fac2b78656_30 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_30 e c = .supported ↔ supported check_14fac2b78656_30 e c :=
  supported_iff check_14fac2b78656_30 e c
example : tests check_14fac2b78656_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_14fac2b78656_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_14fac2b78656_31 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_31 e c = .supported ↔ supported check_14fac2b78656_31 e c :=
  supported_iff check_14fac2b78656_31 e c
example : tests check_14fac2b78656_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十八条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_14fac2b78656_38 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_14fac2b78656_38 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_38 e c = .supported ↔ supported check_14fac2b78656_38 e c :=
  supported_iff check_14fac2b78656_38 e c
example : tests check_14fac2b78656_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第三十九条（节选）　列入常务委员会会议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_14fac2b78656_39 : Rule := ⟨"列入常务委员会会议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_14fac2b78656_39 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_39 e c = .supported ↔ supported check_14fac2b78656_39 e c :=
  supported_iff check_14fac2b78656_39 e c
example : tests check_14fac2b78656_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第五十条（节选）　编制立法规划、立法计划，起草、审查、修改法律关系复杂、意见分歧较大的法规草案，可以开展立法协商。
可选组织及规划
-/
def check_14fac2b78656_50 : Rule := ⟨"编制立法规划、立法计划，起草、审查、修改法律关系复杂、意见分歧较大的法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_14fac2b78656_50 (e : Evidence) (c : Claim) :
    review check_14fac2b78656_50 e c = .supported ↔ supported check_14fac2b78656_50 e c :=
  supported_iff check_14fac2b78656_50 e c
example : tests check_14fac2b78656_50 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

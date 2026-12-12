import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第十六条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_f8464127ec6a_16 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治州人民代表大会代表参加"⟩
theorem rule_f8464127ec6a_16 (e : Evidence) (c : Claim) :
    review check_f8464127ec6a_16 e c = .supported ↔ supported check_f8464127ec6a_16 e c :=
  supported_iff check_f8464127ec6a_16 e c
example : tests check_f8464127ec6a_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第二十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f8464127ec6a_22 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f8464127ec6a_22 (e : Evidence) (c : Claim) :
    review check_f8464127ec6a_22 e c = .supported ↔ supported check_f8464127ec6a_22 e c :=
  supported_iff check_f8464127ec6a_22 e c
example : tests check_f8464127ec6a_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第三十九条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_f8464127ec6a_39 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_f8464127ec6a_39 (e : Evidence) (c : Claim) :
    review check_f8464127ec6a_39 e c = .supported ↔ supported check_f8464127ec6a_39 e c :=
  supported_iff check_f8464127ec6a_39 e c
example : tests check_f8464127ec6a_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十条（节选）　列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_f8464127ec6a_40 : Rule := ⟨"列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_f8464127ec6a_40 (e : Evidence) (c : Claim) :
    review check_f8464127ec6a_40 e c = .supported ↔ supported check_f8464127ec6a_40 e c :=
  supported_iff check_f8464127ec6a_40 e c
example : tests check_f8464127ec6a_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
原文节选
第四十一条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f8464127ec6a_41 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f8464127ec6a_41 (e : Evidence) (c : Claim) :
    review check_f8464127ec6a_41 e c = .supported ↔ supported check_f8464127ec6a_41 e c :=
  supported_iff check_f8464127ec6a_41 e c
example : tests check_f8464127ec6a_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第二十七条（节选）　自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_073362df1073_27 : Rule := ⟨"自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_073362df1073_27 (e : Evidence) (c : Claim) :
    review check_073362df1073_27 e c = .supported ↔ supported check_073362df1073_27 e c :=
  supported_iff check_073362df1073_27 e c
example : tests check_073362df1073_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

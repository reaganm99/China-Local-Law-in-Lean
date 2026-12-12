import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的自治州人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_de809fdb6188_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的自治州人民代表大会代表参加"⟩
theorem rule_de809fdb6188_15 (e : Evidence) (c : Claim) :
    review check_de809fdb6188_15 e c = .supported ↔ supported check_de809fdb6188_15 e c :=
  supported_iff check_de809fdb6188_15 e c
example : tests check_de809fdb6188_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第二十一条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权自治州人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_de809fdb6188_21 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "自治州人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_de809fdb6188_21 (e : Evidence) (c : Claim) :
    review check_de809fdb6188_21 e c = .supported ↔ supported check_de809fdb6188_21 e c :=
  supported_iff check_de809fdb6188_21 e c
example : tests check_de809fdb6188_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
原文节选
第三十条（节选）　列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_de809fdb6188_30 : Rule := ⟨"列入常务委员会会议审议的法规案，因存在较大意见分歧搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_de809fdb6188_30 (e : Evidence) (c : Claim) :
    review check_de809fdb6188_30 e c = .supported ↔ supported check_de809fdb6188_30 e c :=
  supported_iff check_de809fdb6188_30 e c
example : tests check_de809fdb6188_30 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《伊犁哈萨克自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914bb5fafe7eb3
原文节选
第二十八条（节选）　自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，可以邀请有关方面的代表和专家列席会议，
可选委托、授权及邀请
-/
def check_e565cc57b887_28 : Rule := ⟨"自治州人民代表大会专门委员会审议议案和有关报告，涉及专门性问题时，", none, none, .entrust, "邀请", "有关方面的代表和专家列席会议"⟩
theorem rule_e565cc57b887_28 (e : Evidence) (c : Claim) :
    review check_e565cc57b887_28 e c = .supported ↔ supported check_e565cc57b887_28 e c :=
  supported_iff check_e565cc57b887_28 e c
example : tests check_e565cc57b887_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十三条（节选）　常务委员会主任会议提出的法规案，可以委托常务委员会有关办事工作机构组织起草。
可选委托、授权及邀请
-/
def check_c870e5fa9ef4_13 : Rule := ⟨"常务委员会主任会议提出的法规案，", none, none, .entrust, "委托", "常务委员会有关办事工作机构组织起草"⟩
theorem rule_c870e5fa9ef4_13 (e : Evidence) (c : Claim) :
    review check_c870e5fa9ef4_13 e c = .supported ↔ supported check_c870e5fa9ef4_13 e c :=
  supported_iff check_c870e5fa9ef4_13 e c
example : tests check_c870e5fa9ef4_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的人大代表参加。
可选委托、授权及邀请
-/
def check_c870e5fa9ef4_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的人大代表参加"⟩
theorem rule_c870e5fa9ef4_18 (e : Evidence) (c : Claim) :
    review check_c870e5fa9ef4_18 e c = .supported ↔ supported check_c870e5fa9ef4_18 e c :=
  supported_iff check_c870e5fa9ef4_18 e c
example : tests check_c870e5fa9ef4_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十条（节选）　必要时，代表大会主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_c870e5fa9ef4_20 : Rule := ⟨"必要时，代表大会主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_c870e5fa9ef4_20 (e : Evidence) (c : Claim) :
    review check_c870e5fa9ef4_20 e c = .supported ↔ supported check_c870e5fa9ef4_20 e c :=
  supported_iff check_c870e5fa9ef4_20 e c
example : tests check_c870e5fa9ef4_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第二十二条（节选）　法规案在审议中有重大问题需要进一步研究的，经代表大会主席团提出，由代表大会全体会议决定，可以授权常务委员会根据人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_c870e5fa9ef4_22 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经代表大会主席团提出，由代表大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据人大代表的意见进一步审议"⟩
theorem rule_c870e5fa9ef4_22 (e : Evidence) (c : Claim) :
    review check_c870e5fa9ef4_22 e c = .supported ↔ supported check_c870e5fa9ef4_22 e c :=
  supported_iff check_c870e5fa9ef4_22 e c
example : tests check_c870e5fa9ef4_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
原文节选
第三十条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_c870e5fa9ef4_30 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_c870e5fa9ef4_30 (e : Evidence) (c : Claim) :
    review check_c870e5fa9ef4_30 e c = .supported ↔ supported check_c870e5fa9ef4_30 e c :=
  supported_iff check_c870e5fa9ef4_30 e c
example : tests check_c870e5fa9ef4_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
